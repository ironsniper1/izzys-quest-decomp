
; ==== app_CheckMemory ====
1008:0000  c8d80000         ENTER 0xd8,0x0
1008:0004  57               PUSH EDI
1008:0005  56               PUSH ESI
1008:0006  c746fe270066c7   MOV dword ptr [ESI + -0x2],0xc7660027
1008:000d  8658ff           XCHG byte ptr [EAX + -0x1],BL
1008:0010  2a00             SUB AL,byte ptr [EAX]
1008:0012  0000             ADD byte ptr [EAX],AL
1008:0014  8d8658ff1650     LEA EAX,[ESI + 0x5016ff58]
1008:001a  9a2802f01266ff   CALLF 0xff66:0x12f00228
1008:0021  b664             MOV DH,0x64
1008:0023  ff6a00           JMPF [EDX]

; ==== ?MENUPROC@@ZCJIIIJ@Z ====
1008:0328  c80c0000         ENTER 0xc,0x0
1008:032c  56               PUSH SI
1008:032d  8b460c           MOV AX,word ptr [BP + 0xc]
1008:0330  2d0800           SUB AX,0x8
1008:0333  740f             JZ 0x1008:0344
1008:0335  2d7d00           SUB AX,0x7d
1008:0338  7462             JZ 0x1008:039c
1008:033a  2d8c00           SUB AX,0x8c
1008:033d  0f849500         JZ 0x1008:03d6
1008:0341  e9ec00           JMP 0x1008:0430
LAB_1008_0344:
1008:0344  c41e1c00         LES BX,[0x1c]
1008:0348  26c7471c0000     MOV word ptr ES:[BX + 0x1c],0x0
1008:034e  ff362200         PUSH word ptr [0x22]
1008:0352  6a00             PUSH 0x0
1008:0354  9a2401f012       CALLF 0x12f0:0124
1008:0359  ff362200         PUSH word ptr [0x22]
1008:035d  9a9c01f012       CALLF 0x12f0:019c
1008:0362  66833e1c0000     CMP dword ptr [0x1c],0x0
1008:0368  7428             JZ 0x1008:0392
1008:036a  8d46fc           LEA AX,[BP + -0x4]
1008:036d  16               PUSH SS
1008:036e  50               PUSH AX
1008:036f  9a0001f012       CALLF 0x12f0:0100
1008:0374  837efe1a         CMP word ptr [BP + -0x2],0x1a
1008:0378  7d05             JGE 0x1008:037f
1008:037a  c746fe1a00       MOV word ptr [BP + -0x2],0x1a
LAB_1008_037f:
1008:037f  ff76fc           PUSH word ptr [BP + -0x4]
1008:0382  ff76fe           PUSH word ptr [BP + -0x2]
1008:0385  c41e1c00         LES BX,[0x1c]
1008:0389  06               PUSH ES
1008:038a  53               PUSH BX
1008:038b  26c41f           LES BX,ES:[BX]
1008:038e  26ff5f14         CALLF [BX + 0x14]
LAB_1008_0392:
1008:0392  b80100           MOV AX,0x1
1008:0395  99               CWD
1008:0396  5e               POP SI
1008:0397  c9               LEAVE
1008:0398  ca0a00           RETF 0xa
LAB_1008_039c:
1008:039c  6a00             PUSH 0x0
1008:039e  9a3801f012       CALLF 0x12f0:0138
1008:03a3  8bf0             MOV SI,AX
1008:03a5  ff760e           PUSH word ptr [BP + 0xe]
1008:03a8  8d46f4           LEA AX,[BP + -0xc]
1008:03ab  16               PUSH SS
1008:03ac  50               PUSH AX
1008:03ad  9a0801f012       CALLF 0x12f0:0108
1008:03b2  ff46fa           INC word ptr [BP + -0x6]
1008:03b5  ff46f8           INC word ptr [BP + -0x8]
1008:03b8  56               PUSH SI
1008:03b9  8d46f4           LEA AX,[BP + -0xc]
1008:03bc  16               PUSH SS
1008:03bd  50               PUSH AX
1008:03be  6a04             PUSH 0x4
1008:03c0  9acc00f012       CALLF 0x12f0:00cc
1008:03c5  50               PUSH AX
1008:03c6  9a6001f012       CALLF 0x12f0:0160
1008:03cb  6a00             PUSH 0x0
1008:03cd  56               PUSH SI
1008:03ce  9a3c01f012       CALLF 0x12f0:013c
1008:03d3  eb5b             JMP 0x1008:0430
LAB_1008_03d6:
1008:03d6  c41e1c00         LES BX,[0x1c]
1008:03da  26c7471c0000     MOV word ptr ES:[BX + 0x1c],0x0
1008:03e0  c41e1c00         LES BX,[0x1c]
1008:03e4  26c7471e0000     MOV word ptr ES:[BX + 0x1e],0x0
1008:03ea  ff362200         PUSH word ptr [0x22]
1008:03ee  6a00             PUSH 0x0
1008:03f0  9a2401f012       CALLF 0x12f0:0124
1008:03f5  ff362200         PUSH word ptr [0x22]
1008:03f9  9a9c01f012       CALLF 0x12f0:019c
1008:03fe  ff362000         PUSH word ptr [0x20]
1008:0402  9a3401f012       CALLF 0x12f0:0134
1008:0407  ff362000         PUSH word ptr [0x20]
1008:040b  9a0401f012       CALLF 0x12f0:0104
1008:0410  ff362000         PUSH word ptr [0x20]
1008:0414  9a9c01f012       CALLF 0x12f0:019c
1008:0419  ff362000         PUSH word ptr [0x20]
1008:041d  681101           PUSH 0x111
1008:0420  66ff7608         PUSH dword ptr [BP + 0x8]
1008:0424  ff7606           PUSH word ptr [BP + 0x6]
1008:0427  9a9001f012       CALLF 0x12f0:0190
1008:042c  e963ff           JMP 0x1008:0392
LAB_1008_0430:
1008:0430  66ff760c         PUSH dword ptr [BP + 0xc]
1008:0434  66ff7608         PUSH dword ptr [BP + 0x8]
1008:0438  ff7606           PUSH word ptr [BP + 0x6]
1008:043b  9a8401f012       CALLF 0x12f0:0184
1008:0440  5e               POP SI
1008:0441  c9               LEAVE
1008:0442  ca0a00           RETF 0xa

; ==== ?MAINWNDPROC@@ZCJIIIJ@Z ====
1008:0446  c8c80100         ENTER 0x1c8,0x0
1008:044a  57               PUSH DI
1008:044b  56               PUSH SI
1008:044c  6a01             PUSH 0x1
1008:044e  8d46a4           LEA AX,[BP + -0x5c]
1008:0451  16               PUSH SS
1008:0452  50               PUSH AX
1008:0453  9a60200010       CALLF 0x1000:2060
1008:0458  6a01             PUSH 0x1
1008:045a  8d46ce           LEA AX,[BP + -0x32]
1008:045d  16               PUSH SS
1008:045e  50               PUSH AX
1008:045f  9aca240010       CALLF 0x1000:24ca
1008:0464  8b460c           MOV AX,word ptr [BP + 0xc]
1008:0467  3d1101           CMP AX,0x111
1008:046a  0f843a06         JZ 0x1008:0aa8
1008:046e  7740             JA 0x1008:04b0
1008:0470  3d0800           CMP AX,0x8
1008:0473  0f844f02         JZ 0x1008:06c6
1008:0477  7719             JA 0x1008:0492
1008:0479  3d0700           CMP AX,0x7
1008:047c  0f846a01         JZ 0x1008:05ea
1008:0480  0f876a06         JA 0x1008:0aee
1008:0484  fec8             DEC AL
1008:0486  7468             JZ 0x1008:04f0
1008:0488  fec8             DEC AL
1008:048a  0f84a800         JZ 0x1008:0536
1008:048e  e95d06           JMP 0x1008:0aee
LAB_1008_0492:
1008:0492  2d0f00           SUB AX,0xf
1008:0495  0f84cd02         JZ 0x1008:0766
1008:0499  48               DEC AX
1008:049a  0f84e202         JZ 0x1008:0780
1008:049e  2d1000           SUB AX,0x10
1008:04a1  0f84bf05         JZ 0x1008:0a64
1008:04a5  2de200           SUB AX,0xe2
1008:04a8  0f84da05         JZ 0x1008:0a86
1008:04ac  e93f06           JMP 0x1008:0aee
LAB_1008_04b0:
1008:04b0  3d1103           CMP AX,0x311
1008:04b3  0f84470f         JZ 0x1008:13fe
1008:04b7  771b             JA 0x1008:04d4
1008:04b9  2d1201           SUB AX,0x112
1008:04bc  0f84ac0e         JZ 0x1008:136c
1008:04c0  48               DEC AX
1008:04c1  0f843a12         JZ 0x1008:16ff
1008:04c5  2ded00           SUB AX,0xed
1008:04c8  0f84e80e         JZ 0x1008:13b4
1008:04cc  48               DEC AX
1008:04cd  0f84030f         JZ 0x1008:13d4
1008:04d1  e91a06           JMP 0x1008:0aee
LAB_1008_04d4:
1008:04d4  2db903           SUB AX,0x3b9
1008:04d7  0f847b0f         JZ 0x1008:1456
1008:04db  2d4800           SUB AX,0x48
1008:04de  0f84960f         JZ 0x1008:1478
1008:04e2  48               DEC AX
1008:04e3  0f84b50f         JZ 0x1008:149c
1008:04e7  48               DEC AX
1008:04e8  0f84b80f         JZ 0x1008:14a4
1008:04ec  e9ff05           JMP 0x1008:0aee
LAB_1008_04f0:
1008:04f0  ff760e           PUSH word ptr [BP + 0xe]
1008:04f3  9a201a0810       CALLF 0x1008:1a20
1008:04f8  83c402           ADD SP,0x2
1008:04fb  99               CWD
LAB_1008_04fc:
1008:04fc  8946fc           MOV word ptr [BP + -0x4],AX
1008:04ff  8956fe           MOV word ptr [BP + -0x2],DX
1008:0502  8d46d4           LEA AX,[BP + -0x2c]
1008:0505  16               PUSH SS
1008:0506  50               PUSH AX
1008:0507  9a52270010       CALLF 0x1000:2752
1008:050c  8d46d4           LEA AX,[BP + -0x2c]
1008:050f  16               PUSH SS
1008:0510  50               PUSH AX
1008:0511  9a22150010       CALLF 0x1000:1522
1008:0516  8d46ac           LEA AX,[BP + -0x54]
1008:0519  16               PUSH SS
1008:051a  50               PUSH AX
1008:051b  9ae8220010       CALLF 0x1000:22e8
1008:0520  8d46ac           LEA AX,[BP + -0x54]
1008:0523  16               PUSH SS
1008:0524  50               PUSH AX
1008:0525  9a22150010       CALLF 0x1000:1522
1008:052a  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:052d  8b56fe           MOV DX,word ptr [BP + -0x2]
1008:0530  5e               POP SI
1008:0531  5f               POP DI
1008:0532  c9               LEAVE
1008:0533  ca0a00           RETF 0xa
LAB_1008_0536:
1008:0536  66833e1c0000     CMP dword ptr [0x1c],0x0
1008:053c  7428             JZ 0x1008:0566
1008:053e  a11c00           MOV AX,[0x1c]
1008:0541  8b161e00         MOV DX,word ptr [0x1e]
1008:0545  8bf0             MOV SI,AX
1008:0547  8956fe           MOV word ptr [BP + -0x2],DX
1008:054a  0bd0             OR DX,AX
1008:054c  740f             JZ 0x1008:055d
1008:054e  6a01             PUSH 0x1
1008:0550  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:0553  50               PUSH AX
1008:0554  56               PUSH SI
1008:0555  8ec0             MOV ES,AX
1008:0557  26c41c           LES BX,ES:[SI]
1008:055a  26ff1f           CALLF [BX]
LAB_1008_055d:
1008:055d  66c7061c0000000000 MOV dword ptr [0x1c],0x0
LAB_1008_0566:
1008:0566  66833e180000     CMP dword ptr [0x18],0x0
1008:056c  7428             JZ 0x1008:0596
1008:056e  a11800           MOV AX,[0x18]
1008:0571  8b161a00         MOV DX,word ptr [0x1a]
1008:0575  8bf0             MOV SI,AX
1008:0577  8956fe           MOV word ptr [BP + -0x2],DX
1008:057a  0bd0             OR DX,AX
1008:057c  740f             JZ 0x1008:058d
1008:057e  6a01             PUSH 0x1
1008:0580  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:0583  50               PUSH AX
1008:0584  56               PUSH SI
1008:0585  8ec0             MOV ES,AX
1008:0587  26c41c           LES BX,ES:[SI]
1008:058a  26ff1f           CALLF [BX]
LAB_1008_058d:
1008:058d  66c706180000000000 MOV dword ptr [0x18],0x0
LAB_1008_0596:
1008:0596  833e2a1600       CMP word ptr [0x162a],0x0
1008:059b  740b             JZ 0x1008:05a8
1008:059d  ff362000         PUSH word ptr [0x20]
1008:05a1  6a05             PUSH 0x5
1008:05a3  9afc00f012       CALLF 0x12f0:00fc
LAB_1008_05a8:
1008:05a8  833e2e1a00       CMP word ptr [0x1a2e],0x0
1008:05ad  7409             JZ 0x1008:05b8
1008:05af  ff362e1a         PUSH word ptr [0x1a2e]
1008:05b3  9ac400f012       CALLF 0x12f0:00c4
LAB_1008_05b8:
1008:05b8  666a00           PUSH 0x0
1008:05bb  68007f           PUSH 0x7f00
1008:05be  9aac01f012       CALLF 0x12f0:01ac
1008:05c3  50               PUSH AX
1008:05c4  9a4001f012       CALLF 0x12f0:0140
1008:05c9  833e280000       CMP word ptr [0x28],0x0
1008:05ce  740f             JZ 0x1008:05df
1008:05d0  ff362800         PUSH word ptr [0x28]
1008:05d4  9a2c01f012       CALLF 0x12f0:012c
1008:05d9  c70628000000     MOV word ptr [0x28],0x0
LAB_1008_05df:
1008:05df  6a00             PUSH 0x0
1008:05e1  9af400f012       CALLF 0x12f0:00f4
1008:05e6  e91611           JMP 0x1008:16ff
LAB_1008_05ea:
1008:05ea  66833e1c0000     CMP dword ptr [0x1c],0x0
1008:05f0  0f840b11         JZ 0x1008:16ff
1008:05f4  c41e1c00         LES BX,[0x1c]
1008:05f8  26837f1a00       CMP word ptr ES:[BX + 0x1a],0x0
1008:05fd  0f85fe10         JNZ 0x1008:16ff
1008:0601  26837f2600       CMP word ptr ES:[BX + 0x26],0x0
1008:0606  750e             JNZ 0x1008:0616
1008:0608  26837f3400       CMP word ptr ES:[BX + 0x34],0x0
1008:060d  7507             JNZ 0x1008:0616
1008:060f  26837f5400       CMP word ptr ES:[BX + 0x54],0x0
1008:0614  7427             JZ 0x1008:063d
LAB_1008_0616:
1008:0616  ff362000         PUSH word ptr [0x20]
1008:061a  9a3801f012       CALLF 0x12f0:0138
1008:061f  8bf0             MOV SI,AX
1008:0621  50               PUSH AX
1008:0622  ff362e1a         PUSH word ptr [0x1a2e]
1008:0626  6a00             PUSH 0x0
1008:0628  9abc01f012       CALLF 0x12f0:01bc
1008:062d  56               PUSH SI
1008:062e  9ac001f012       CALLF 0x12f0:01c0
1008:0633  ff362000         PUSH word ptr [0x20]
1008:0637  56               PUSH SI
1008:0638  9a3c01f012       CALLF 0x12f0:013c
LAB_1008_063d:
1008:063d  a11a00           MOV AX,[0x1a]
1008:0640  0b061800         OR AX,word ptr [0x18]
1008:0644  742b             JZ 0x1008:0671
1008:0646  c41e1c00         LES BX,[0x1c]
1008:064a  26837f3401       CMP word ptr ES:[BX + 0x34],0x1
1008:064f  1bc0             SBB AX,AX
1008:0651  f7d8             NEG AX
1008:0653  26837f5401       CMP word ptr ES:[BX + 0x54],0x1
1008:0658  1bc9             SBB CX,CX
1008:065a  f7d9             NEG CX
1008:065c  85c1             TEST CX,AX
1008:065e  7411             JZ 0x1008:0671
1008:0660  26837f5600       CMP word ptr ES:[BX + 0x56],0x0
1008:0665  750a             JNZ 0x1008:0671
1008:0667  66ff361800       PUSH dword ptr [0x18]
1008:066c  9aac5d0810       CALLF 0x1008:5dac
LAB_1008_0671:
1008:0671  c41e1800         LES BX,[0x18]
1008:0675  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:067a  9a94540810       CALLF 0x1008:5494
1008:067f  c41e1c00         LES BX,[0x1c]
1008:0683  26c7471a0100     MOV word ptr ES:[BX + 0x1a],0x1
1008:0689  c41e1c00         LES BX,[0x1c]
1008:068d  06               PUSH ES
1008:068e  53               PUSH BX
1008:068f  26c41f           LES BX,ES:[BX]
1008:0692  26ff5f10         CALLF [BX + 0x10]
1008:0696  c41e1c00         LES BX,[0x1c]
1008:069a  06               PUSH ES
1008:069b  53               PUSH BX
1008:069c  26c41f           LES BX,ES:[BX]
1008:069f  26ff9fb800       CALLF [BX + 0xb8]
LAB_1008_06a4:
1008:06a4  c41e1c00         LES BX,[0x1c]
1008:06a8  26c747240000     MOV word ptr ES:[BX + 0x24],0x0
LAB_1008_06ae:
1008:06ae  c41e1c00         LES BX,[0x1c]
1008:06b2  26ff7730         PUSH word ptr ES:[BX + 0x30]
1008:06b6  26ff7732         PUSH word ptr ES:[BX + 0x32]
LAB_1008_06ba:
1008:06ba  06               PUSH ES
1008:06bb  53               PUSH BX
1008:06bc  26c41f           LES BX,ES:[BX]
1008:06bf  26ff5f14         CALLF [BX + 0x14]
1008:06c3  e93910           JMP 0x1008:16ff
LAB_1008_06c6:
1008:06c6  66833e1c0000     CMP dword ptr [0x1c],0x0
1008:06cc  0f848200         JZ 0x1008:0752
1008:06d0  c41e1c00         LES BX,[0x1c]
1008:06d4  26837f1a00       CMP word ptr ES:[BX + 0x1a],0x0
1008:06d9  7477             JZ 0x1008:0752
1008:06db  a12200           MOV AX,[0x22]
1008:06de  39460a           CMP word ptr [BP + 0xa],AX
1008:06e1  746f             JZ 0x1008:0752
1008:06e3  ff362000         PUSH word ptr [0x20]
1008:06e7  9a3801f012       CALLF 0x12f0:0138
1008:06ec  8bf0             MOV SI,AX
1008:06ee  c41e1c00         LES BX,[0x1c]
1008:06f2  26c7471a0000     MOV word ptr ES:[BX + 0x1a],0x0
1008:06f8  c41e1800         LES BX,[0x18]
1008:06fc  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:0701  9a94540810       CALLF 0x1008:5494
1008:0706  c41e1c00         LES BX,[0x1c]
1008:070a  26ff7730         PUSH word ptr ES:[BX + 0x30]
1008:070e  26ff7732         PUSH word ptr ES:[BX + 0x32]
1008:0712  06               PUSH ES
1008:0713  53               PUSH BX
1008:0714  26c41f           LES BX,ES:[BX]
1008:0717  26ff5f14         CALLF [BX + 0x14]
1008:071b  ff362000         PUSH word ptr [0x20]
1008:071f  56               PUSH SI
1008:0720  9a3c01f012       CALLF 0x12f0:013c
1008:0725  66833e180000     CMP dword ptr [0x18],0x0
1008:072b  740a             JZ 0x1008:0737
1008:072d  66ff361800       PUSH dword ptr [0x18]
1008:0732  9a145e0810       CALLF 0x1008:5e14
LAB_1008_0737:
1008:0737  c41e1c00         LES BX,[0x1c]
1008:073b  06               PUSH ES
1008:073c  53               PUSH BX
1008:073d  26c41f           LES BX,ES:[BX]
1008:0740  26ff9fb400       CALLF [BX + 0xb4]
1008:0745  c41e1c00         LES BX,[0x1c]
1008:0749  06               PUSH ES
1008:074a  53               PUSH BX
1008:074b  26c41f           LES BX,ES:[BX]
1008:074e  26ff5f10         CALLF [BX + 0x10]
LAB_1008_0752:
1008:0752  666a00           PUSH 0x0
1008:0755  68007f           PUSH 0x7f00
1008:0758  9aac01f012       CALLF 0x12f0:01ac
1008:075d  50               PUSH AX
1008:075e  9a4001f012       CALLF 0x12f0:0140
1008:0763  e9990f           JMP 0x1008:16ff
LAB_1008_0766:
1008:0766  66833e1c0000     CMP dword ptr [0x1c],0x0
1008:076c  0f848f0f         JZ 0x1008:16ff
1008:0770  c41e1c00         LES BX,[0x1c]
1008:0774  06               PUSH ES
1008:0775  53               PUSH BX
1008:0776  26c41f           LES BX,ES:[BX]
1008:0779  26ff5f10         CALLF [BX + 0x10]
1008:077d  e97f0f           JMP 0x1008:16ff
LAB_1008_0780:
1008:0780  833e2c0000       CMP word ptr [0x2c],0x0
1008:0785  7429             JZ 0x1008:07b0
LAB_1008_0787:
1008:0787  833e220000       CMP word ptr [0x22],0x0
1008:078c  7416             JZ 0x1008:07a4
1008:078e  ff362200         PUSH word ptr [0x22]
1008:0792  9a2c01f012       CALLF 0x12f0:012c
1008:0797  33c0             XOR AX,AX
1008:0799  a32200           MOV [0x22],AX
1008:079c  c41e1c00         LES BX,[0x1c]
1008:07a0  26894716         MOV word ptr ES:[BX + 0x16],AX
LAB_1008_07a4:
1008:07a4  ff362000         PUSH word ptr [0x20]
LAB_1008_07a8:
1008:07a8  9a2c01f012       CALLF 0x12f0:012c
1008:07ad  e94f0f           JMP 0x1008:16ff
LAB_1008_07b0:
1008:07b0  ff362000         PUSH word ptr [0x20]
1008:07b4  68591b           PUSH 0x1b59
1008:07b7  66ff361800       PUSH dword ptr [0x18]
1008:07bc  9ace5b0810       CALLF 0x1008:5bce
1008:07c1  52               PUSH DX
1008:07c2  50               PUSH AX
1008:07c3  b80636           MOV AX,0x3606
1008:07c6  b90810           MOV CX,0x1008
1008:07c9  898638fe         MOV word ptr [BP + 0xfe38],AX
1008:07cd  898e3afe         MOV word ptr [BP + 0xfe3a],CX
1008:07d1  51               PUSH CX
1008:07d2  50               PUSH AX
1008:07d3  6a34             PUSH 0x34
1008:07d5  9aec00f012       CALLF 0x12f0:00ec
1008:07da  3d0600           CMP AX,0x6
1008:07dd  0f851e0f         JNZ 0x1008:16ff
1008:07e1  c41e1c00         LES BX,[0x1c]
1008:07e5  06               PUSH ES
1008:07e6  53               PUSH BX
1008:07e7  26c41f           LES BX,ES:[BX]
1008:07ea  26ff9fb000       CALLF [BX + 0xb0]
1008:07ef  833ee60000       CMP word ptr [0xe6],0x0
1008:07f4  0f84d701         JZ 0x1008:09cf
1008:07f8  c41e1c00         LES BX,[0x1c]
1008:07fc  2683bf920100     CMP word ptr ES:[BX + 0x192],0x0
1008:0802  0f84bb01         JZ 0x1008:09c1
1008:0806  ff362000         PUSH word ptr [0x20]
1008:080a  685a1b           PUSH 0x1b5a
1008:080d  66ff361800       PUSH dword ptr [0x18]
1008:0812  9ace5b0810       CALLF 0x1008:5bce
1008:0817  52               PUSH DX
1008:0818  50               PUSH AX
1008:0819  66ffb638fe       PUSH dword ptr [BP + 0xfe38]
1008:081e  6a24             PUSH 0x24
1008:0820  9aec00f012       CALLF 0x12f0:00ec
1008:0825  3d0600           CMP AX,0x6
1008:0828  0f859501         JNZ 0x1008:09c1
LAB_1008_082c:
1008:082c  c746fe0100       MOV word ptr [BP + -0x2],0x1
1008:0831  ff36e800         PUSH word ptr [0xe8]
1008:0835  9ac20b0010       CALLF 0x1000:0bc2
1008:083a  83c402           ADD SP,0x2
1008:083d  1e               PUSH DS
1008:083e  68a615           PUSH 0x15a6
1008:0841  9a320b0010       CALLF 0x1000:0b32
1008:0846  83c404           ADD SP,0x4
1008:0849  6633c0           XOR EAX,EAX
1008:084c  a26200           MOV [0x62],AL
1008:084f  66b912000000     MOV ECX,0x12
1008:0855  8dbe5cff         LEA DI,[BP + 0xff5c]
1008:0859  16               PUSH SS
1008:085a  07               POP ES
1008:085b  f366ab           STOSD.REP ES:DI
1008:085e  c7865cff4800     MOV word ptr [BP + 0xff5c],0x48
1008:0864  89865eff         MOV word ptr [BP + 0xff5e],AX
1008:0868  8b0e2000         MOV CX,word ptr [0x20]
1008:086c  898e60ff         MOV word ptr [BP + 0xff60],CX
1008:0870  c78664ff7e38     MOV word ptr [BP + 0xff64],0x387e
1008:0876  c78666ff0810     MOV word ptr [BP + 0xff66],0x1008
1008:087c  b96200           MOV CX,0x62
1008:087f  898e74ff         MOV word ptr [BP + 0xff74],CX
1008:0883  8c9e76ff         MOV word ptr [BP + 0xff76],DS
1008:0887  c78678ff8400     MOV word ptr [BP + 0xff78],0x84
1008:088d  89867aff         MOV word ptr [BP + 0xff7a],AX
1008:0891  c74688b638       MOV word ptr [BP + -0x78],0x38b6
1008:0896  c7468a0810       MOV word ptr [BP + -0x76],0x1008
1008:089b  c7468c0200       MOV word ptr [BP + -0x74],0x2
1008:08a0  89468e           MOV word ptr [BP + -0x72],AX
1008:08a3  8d8e5cff         LEA CX,[BP + 0xff5c]
1008:08a7  16               PUSH SS
1008:08a8  51               PUSH CX
1008:08a9  9af001f012       CALLF 0x12f0:01f0
1008:08ae  0bc0             OR AX,AX
1008:08b0  7448             JZ 0x1008:08fa
1008:08b2  6a2e             PUSH 0x2e
1008:08b4  1e               PUSH DS
1008:08b5  686200           PUSH 0x62
1008:08b8  9ace080010       CALLF 0x1000:08ce
1008:08bd  83c406           ADD SP,0x6
1008:08c0  0bd0             OR DX,AX
1008:08c2  7530             JNZ 0x1008:08f4
1008:08c4  bbda38           MOV BX,0x38da
1008:08c7  b80810           MOV AX,0x1008
1008:08ca  8bfb             MOV DI,BX
1008:08cc  be6200           MOV SI,0x62
1008:08cf  8ec0             MOV ES,AX
1008:08d1  1e               PUSH DS
1008:08d2  b9ffff           MOV CX,0xffff
1008:08d5  33c0             XOR AX,AX
1008:08d7  f2ae             SCASB.REPNE ES:DI
1008:08d9  f7d1             NOT CX
1008:08db  2bf9             SUB DI,CX
1008:08dd  51               PUSH CX
1008:08de  87fe             XCHG SI,DI
1008:08e0  1e               PUSH DS
1008:08e1  06               PUSH ES
1008:08e2  1f               POP DS
1008:08e3  07               POP ES
1008:08e4  b9ffff           MOV CX,0xffff
1008:08e7  f2ae             SCASB.REPNE ES:DI
1008:08e9  4f               DEC DI
1008:08ea  59               POP CX
1008:08eb  d1e9             SHR CX,0x1
1008:08ed  f3a5             MOVSW.REP ES:DI,SI
1008:08ef  13c9             ADC CX,CX
1008:08f1  f3a4             MOVSB.REP ES:DI,SI
1008:08f3  1f               POP DS
LAB_1008_08f4:
1008:08f4  ba0100           MOV DX,0x1
1008:08f7  eb03             JMP 0x1008:08fc
LAB_1008_08fa:
1008:08fa  33d2             XOR DX,DX
LAB_1008_08fc:
1008:08fc  0bd2             OR DX,DX
1008:08fe  0f84ac00         JZ 0x1008:09ae
1008:0902  1e               PUSH DS
1008:0903  686200           PUSH 0x62
1008:0906  688200           PUSH 0x82
1008:0909  ff36d80b         PUSH word ptr [0xbd8]
1008:090d  8d46ce           LEA AX,[BP + -0x32]
1008:0910  16               PUSH SS
1008:0911  50               PUSH AX
1008:0912  9a68280010       CALLF 0x1000:2868
1008:0917  c45ece           LES BX,[BP + -0x32]
1008:091a  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1008:091e  c45ad2           LES BX,[BP + SI + -0x2e]
1008:0921  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1008:0926  7468             JZ 0x1008:0990
1008:0928  8d46ce           LEA AX,[BP + -0x32]
1008:092b  16               PUSH SS
1008:092c  50               PUSH AX
1008:092d  c41e1800         LES BX,[0x18]
1008:0931  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:0936  9abe691810       CALLF 0x1018:69be
1008:093b  8d46ce           LEA AX,[BP + -0x32]
1008:093e  16               PUSH SS
1008:093f  50               PUSH AX
1008:0940  c41e1c00         LES BX,[0x1c]
1008:0944  06               PUSH ES
1008:0945  53               PUSH BX
1008:0946  26c41f           LES BX,ES:[BX]
1008:0949  26ff9fcc00       CALLF [BX + 0xcc]
1008:094e  c45ece           LES BX,[BP + -0x32]
1008:0951  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1008:0955  837ad600         CMP word ptr [BP + SI + -0x2a],0x0
1008:0959  7428             JZ 0x1008:0983
1008:095b  ff760e           PUSH word ptr [BP + 0xe]
1008:095e  68621b           PUSH 0x1b62
1008:0961  66ff361800       PUSH dword ptr [0x18]
1008:0966  9ace5b0810       CALLF 0x1008:5bce
1008:096b  52               PUSH DX
1008:096c  50               PUSH AX
1008:096d  66ffb638fe       PUSH dword ptr [BP + 0xfe38]
1008:0972  6a05             PUSH 0x5
1008:0974  9aec00f012       CALLF 0x12f0:00ec
1008:0979  3d0400           CMP AX,0x4
1008:097c  7505             JNZ 0x1008:0983
1008:097e  c746fe0000       MOV word ptr [BP + -0x2],0x0
LAB_1008_0983:
1008:0983  8d46ce           LEA AX,[BP + -0x32]
1008:0986  16               PUSH SS
1008:0987  50               PUSH AX
1008:0988  9ae0280010       CALLF 0x1000:28e0
1008:098d  eb1f             JMP 0x1008:09ae
LAB_1008_0990:
1008:0990  ff760e           PUSH word ptr [BP + 0xe]
1008:0993  68631b           PUSH 0x1b63
1008:0996  66ff361800       PUSH dword ptr [0x18]
1008:099b  9ace5b0810       CALLF 0x1008:5bce
1008:09a0  52               PUSH DX
1008:09a1  50               PUSH AX
1008:09a2  66ffb638fe       PUSH dword ptr [BP + 0xfe38]
1008:09a7  6a30             PUSH 0x30
1008:09a9  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_09ae:
1008:09ae  837efe00         CMP word ptr [BP + -0x2],0x0
1008:09b2  0f8476fe         JZ 0x1008:082c
1008:09b6  c41e1c00         LES BX,[0x1c]
1008:09ba  26c78792010000   MOV word ptr ES:[BX + 0x192],0x0
LAB_1008_09c1:
1008:09c1  c41e1c00         LES BX,[0x1c]
1008:09c5  06               PUSH ES
1008:09c6  53               PUSH BX
1008:09c7  26c41f           LES BX,ES:[BX]
1008:09ca  26ff9fd800       CALLF [BX + 0xd8]
LAB_1008_09cf:
1008:09cf  6a0a             PUSH 0xa
1008:09d1  8d46f6           LEA AX,[BP + -0xa]
1008:09d4  16               PUSH SS
1008:09d5  50               PUSH AX
1008:09d6  ff36321a         PUSH word ptr [0x1a32]
1008:09da  9af07f0010       CALLF 0x1000:7ff0
1008:09df  83c408           ADD SP,0x8
1008:09e2  680810           PUSH 0x1008
1008:09e5  68f238           PUSH 0x38f2
1008:09e8  680810           PUSH 0x1008
1008:09eb  68ea38           PUSH 0x38ea
1008:09ee  8d46f6           LEA AX,[BP + -0xa]
1008:09f1  16               PUSH SS
1008:09f2  50               PUSH AX
1008:09f3  680810           PUSH 0x1008
1008:09f6  68e038           PUSH 0x38e0
1008:09f9  9a7400f012       CALLF 0x12f0:0074
1008:09fe  6a0a             PUSH 0xa
1008:0a00  8d46f6           LEA AX,[BP + -0xa]
1008:0a03  16               PUSH SS
1008:0a04  50               PUSH AX
1008:0a05  ff36341a         PUSH word ptr [0x1a34]
1008:0a09  9af07f0010       CALLF 0x1000:7ff0
1008:0a0e  83c408           ADD SP,0x8
1008:0a11  680810           PUSH 0x1008
1008:0a14  68f238           PUSH 0x38f2
1008:0a17  680810           PUSH 0x1008
1008:0a1a  68fa38           PUSH 0x38fa
1008:0a1d  8d46f6           LEA AX,[BP + -0xa]
1008:0a20  16               PUSH SS
1008:0a21  50               PUSH AX
1008:0a22  680810           PUSH 0x1008
1008:0a25  68e038           PUSH 0x38e0
1008:0a28  9a7400f012       CALLF 0x12f0:0074
1008:0a2d  833ee60000       CMP word ptr [0xe6],0x0
1008:0a32  7526             JNZ 0x1008:0a5a
1008:0a34  833e220000       CMP word ptr [0x22],0x0
1008:0a39  7416             JZ 0x1008:0a51
1008:0a3b  ff362200         PUSH word ptr [0x22]
1008:0a3f  9a2c01f012       CALLF 0x12f0:012c
1008:0a44  33c0             XOR AX,AX
1008:0a46  a32200           MOV [0x22],AX
1008:0a49  c41e1c00         LES BX,[0x1c]
1008:0a4d  26894716         MOV word ptr ES:[BX + 0x16],AX
LAB_1008_0a51:
1008:0a51  ff362000         PUSH word ptr [0x20]
1008:0a55  9a2c01f012       CALLF 0x12f0:012c
LAB_1008_0a5a:
1008:0a5a  c7062c000100     MOV word ptr [0x2c],0x1
1008:0a60  e99c0c           JMP 0x1008:16ff
LAB_1008_0a64:
1008:0a64  66833e1c0000     CMP dword ptr [0x1c],0x0
1008:0a6a  0f84910c         JZ 0x1008:16ff
1008:0a6e  a12000           MOV AX,[0x20]
1008:0a71  39460a           CMP word ptr [BP + 0xa],AX
1008:0a74  0f842cfc         JZ 0x1008:06a4
1008:0a78  c41e1c00         LES BX,[0x1c]
1008:0a7c  26c747240100     MOV word ptr ES:[BX + 0x24],0x1
1008:0a82  e929fc           JMP 0x1008:06ae
LAB_1008_0a86:
1008:0a86  ff760a           PUSH word ptr [BP + 0xa]
1008:0a89  9a98340810       CALLF 0x1008:3498
1008:0a8e  83c402           ADD SP,0x2
1008:0a91  66833e1c0000     CMP dword ptr [0x1c],0x0
1008:0a97  0f84640c         JZ 0x1008:16ff
1008:0a9b  c41e1c00         LES BX,[0x1c]
1008:0a9f  26c7475a0000     MOV word ptr ES:[BX + 0x5a],0x0
1008:0aa5  e9570c           JMP 0x1008:16ff
LAB_1008_0aa8:
1008:0aa8  ff362200         PUSH word ptr [0x22]
1008:0aac  6a00             PUSH 0x0
1008:0aae  9a2401f012       CALLF 0x12f0:0124
1008:0ab3  ff760e           PUSH word ptr [BP + 0xe]
1008:0ab6  9a0401f012       CALLF 0x12f0:0104
1008:0abb  ff760e           PUSH word ptr [BP + 0xe]
1008:0abe  9a9c01f012       CALLF 0x12f0:019c
1008:0ac3  8b460a           MOV AX,word ptr [BP + 0xa]
1008:0ac6  2d6500           SUB AX,0x65
1008:0ac9  3d0b00           CMP AX,0xb
1008:0acc  7720             JA 0x1008:0aee
1008:0ace  03c0             ADD AX,AX
1008:0ad0  93               XCHG AX,BX
switchD:
1008:0ad1  2effa7d60a       JMP word ptr CS:[BX + 0xad6]
caseD_66:
1008:0aee  66ff760c         PUSH dword ptr [BP + 0xc]
1008:0af2  ff760a           PUSH word ptr [BP + 0xa]
LAB_1008_0af5:
1008:0af5  66ff7606         PUSH dword ptr [BP + 0x6]
1008:0af9  9a8401f012       CALLF 0x12f0:0184
1008:0afe  e9fbf9           JMP 0x1008:04fc
caseD_65:
1008:0b02  66ff361800       PUSH dword ptr [0x18]
1008:0b07  9a145e0810       CALLF 0x1008:5e14
1008:0b0c  ff362000         PUSH word ptr [0x20]
1008:0b10  68661b           PUSH 0x1b66
1008:0b13  66ff361800       PUSH dword ptr [0x18]
1008:0b18  9ace5b0810       CALLF 0x1008:5bce
1008:0b1d  52               PUSH DX
1008:0b1e  50               PUSH AX
1008:0b1f  b80636           MOV AX,0x3606
1008:0b22  b90810           MOV CX,0x1008
1008:0b25  898638fe         MOV word ptr [BP + 0xfe38],AX
1008:0b29  898e3afe         MOV word ptr [BP + 0xfe3a],CX
1008:0b2d  51               PUSH CX
1008:0b2e  50               PUSH AX
1008:0b2f  6a24             PUSH 0x24
1008:0b31  9aec00f012       CALLF 0x12f0:00ec
1008:0b36  3d0700           CMP AX,0x7
1008:0b39  750d             JNZ 0x1008:0b48
LAB_1008_0b3b:
1008:0b3b  66ff361800       PUSH dword ptr [0x18]
1008:0b40  9aac5d0810       CALLF 0x1008:5dac
1008:0b45  e9b70b           JMP 0x1008:16ff
LAB_1008_0b48:
1008:0b48  33c0             XOR AX,AX
1008:0b4a  a32c00           MOV [0x2c],AX
1008:0b4d  c41e1c00         LES BX,[0x1c]
1008:0b51  26894750         MOV word ptr ES:[BX + 0x50],AX
1008:0b55  c41e1c00         LES BX,[0x1c]
1008:0b59  2639879201       CMP word ptr ES:[BX + 0x192],AX
1008:0b5e  0f84bf01         JZ 0x1008:0d21
1008:0b62  ff362000         PUSH word ptr [0x20]
1008:0b66  685a1b           PUSH 0x1b5a
1008:0b69  66ff361800       PUSH dword ptr [0x18]
1008:0b6e  9ace5b0810       CALLF 0x1008:5bce
1008:0b73  52               PUSH DX
1008:0b74  50               PUSH AX
1008:0b75  66ffb638fe       PUSH dword ptr [BP + 0xfe38]
1008:0b7a  6a24             PUSH 0x24
1008:0b7c  9aec00f012       CALLF 0x12f0:00ec
1008:0b81  3d0600           CMP AX,0x6
1008:0b84  0f859901         JNZ 0x1008:0d21
LAB_1008_0b88:
1008:0b88  c746fe0100       MOV word ptr [BP + -0x2],0x1
1008:0b8d  ff36e800         PUSH word ptr [0xe8]
1008:0b91  9ac20b0010       CALLF 0x1000:0bc2
1008:0b96  83c402           ADD SP,0x2
1008:0b99  1e               PUSH DS
1008:0b9a  68a615           PUSH 0x15a6
1008:0b9d  9a320b0010       CALLF 0x1000:0b32
1008:0ba2  83c404           ADD SP,0x4
1008:0ba5  6633c0           XOR EAX,EAX
1008:0ba8  a26200           MOV [0x62],AL
1008:0bab  66b912000000     MOV ECX,0x12
1008:0bb1  8dbe14ff         LEA DI,[BP + 0xff14]
1008:0bb5  16               PUSH SS
1008:0bb6  07               POP ES
1008:0bb7  f366ab           STOSD.REP ES:DI
1008:0bba  c78614ff4800     MOV word ptr [BP + 0xff14],0x48
1008:0bc0  898616ff         MOV word ptr [BP + 0xff16],AX
1008:0bc4  8b0e2000         MOV CX,word ptr [0x20]
1008:0bc8  898e18ff         MOV word ptr [BP + 0xff18],CX
1008:0bcc  c7861cff7e38     MOV word ptr [BP + 0xff1c],0x387e
1008:0bd2  c7861eff0810     MOV word ptr [BP + 0xff1e],0x1008
1008:0bd8  b96200           MOV CX,0x62
1008:0bdb  898e2cff         MOV word ptr [BP + 0xff2c],CX
1008:0bdf  8c9e2eff         MOV word ptr [BP + 0xff2e],DS
1008:0be3  c78630ff8400     MOV word ptr [BP + 0xff30],0x84
1008:0be9  898632ff         MOV word ptr [BP + 0xff32],AX
1008:0bed  c78640ffb638     MOV word ptr [BP + 0xff40],0x38b6
1008:0bf3  c78642ff0810     MOV word ptr [BP + 0xff42],0x1008
1008:0bf9  c78644ff0200     MOV word ptr [BP + 0xff44],0x2
1008:0bff  898646ff         MOV word ptr [BP + 0xff46],AX
1008:0c03  8d8e14ff         LEA CX,[BP + 0xff14]
1008:0c07  16               PUSH SS
1008:0c08  51               PUSH CX
1008:0c09  9af001f012       CALLF 0x12f0:01f0
1008:0c0e  0bc0             OR AX,AX
1008:0c10  7448             JZ 0x1008:0c5a
1008:0c12  6a2e             PUSH 0x2e
1008:0c14  1e               PUSH DS
1008:0c15  686200           PUSH 0x62
1008:0c18  9ace080010       CALLF 0x1000:08ce
1008:0c1d  83c406           ADD SP,0x6
1008:0c20  0bd0             OR DX,AX
1008:0c22  7530             JNZ 0x1008:0c54
1008:0c24  bbda38           MOV BX,0x38da
1008:0c27  b80810           MOV AX,0x1008
1008:0c2a  8bfb             MOV DI,BX
1008:0c2c  be6200           MOV SI,0x62
1008:0c2f  8ec0             MOV ES,AX
1008:0c31  1e               PUSH DS
1008:0c32  b9ffff           MOV CX,0xffff
1008:0c35  33c0             XOR AX,AX
1008:0c37  f2ae             SCASB.REPNE ES:DI
1008:0c39  f7d1             NOT CX
1008:0c3b  2bf9             SUB DI,CX
1008:0c3d  51               PUSH CX
1008:0c3e  87fe             XCHG SI,DI
1008:0c40  1e               PUSH DS
1008:0c41  06               PUSH ES
1008:0c42  1f               POP DS
1008:0c43  07               POP ES
1008:0c44  b9ffff           MOV CX,0xffff
1008:0c47  f2ae             SCASB.REPNE ES:DI
1008:0c49  4f               DEC DI
1008:0c4a  59               POP CX
1008:0c4b  d1e9             SHR CX,0x1
1008:0c4d  f3a5             MOVSW.REP ES:DI,SI
1008:0c4f  13c9             ADC CX,CX
1008:0c51  f3a4             MOVSB.REP ES:DI,SI
1008:0c53  1f               POP DS
LAB_1008_0c54:
1008:0c54  ba0100           MOV DX,0x1
1008:0c57  eb03             JMP 0x1008:0c5c
LAB_1008_0c5a:
1008:0c5a  33d2             XOR DX,DX
LAB_1008_0c5c:
1008:0c5c  0bd2             OR DX,DX
1008:0c5e  0f84ac00         JZ 0x1008:0d0e
1008:0c62  1e               PUSH DS
1008:0c63  686200           PUSH 0x62
1008:0c66  688200           PUSH 0x82
1008:0c69  ff36d80b         PUSH word ptr [0xbd8]
1008:0c6d  8d46ce           LEA AX,[BP + -0x32]
1008:0c70  16               PUSH SS
1008:0c71  50               PUSH AX
1008:0c72  9a68280010       CALLF 0x1000:2868
1008:0c77  c45ece           LES BX,[BP + -0x32]
1008:0c7a  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1008:0c7e  c45ad2           LES BX,[BP + SI + -0x2e]
1008:0c81  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1008:0c86  7468             JZ 0x1008:0cf0
1008:0c88  8d46ce           LEA AX,[BP + -0x32]
1008:0c8b  16               PUSH SS
1008:0c8c  50               PUSH AX
1008:0c8d  c41e1800         LES BX,[0x18]
1008:0c91  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:0c96  9abe691810       CALLF 0x1018:69be
1008:0c9b  8d46ce           LEA AX,[BP + -0x32]
1008:0c9e  16               PUSH SS
1008:0c9f  50               PUSH AX
1008:0ca0  c41e1c00         LES BX,[0x1c]
1008:0ca4  06               PUSH ES
1008:0ca5  53               PUSH BX
1008:0ca6  26c41f           LES BX,ES:[BX]
1008:0ca9  26ff9fcc00       CALLF [BX + 0xcc]
1008:0cae  c45ece           LES BX,[BP + -0x32]
1008:0cb1  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1008:0cb5  837ad600         CMP word ptr [BP + SI + -0x2a],0x0
1008:0cb9  7428             JZ 0x1008:0ce3
1008:0cbb  ff760e           PUSH word ptr [BP + 0xe]
1008:0cbe  68621b           PUSH 0x1b62
1008:0cc1  66ff361800       PUSH dword ptr [0x18]
1008:0cc6  9ace5b0810       CALLF 0x1008:5bce
1008:0ccb  52               PUSH DX
1008:0ccc  50               PUSH AX
1008:0ccd  66ffb638fe       PUSH dword ptr [BP + 0xfe38]
1008:0cd2  6a05             PUSH 0x5
1008:0cd4  9aec00f012       CALLF 0x12f0:00ec
1008:0cd9  3d0400           CMP AX,0x4
1008:0cdc  7505             JNZ 0x1008:0ce3
1008:0cde  c746fe0000       MOV word ptr [BP + -0x2],0x0
LAB_1008_0ce3:
1008:0ce3  8d46ce           LEA AX,[BP + -0x32]
1008:0ce6  16               PUSH SS
1008:0ce7  50               PUSH AX
1008:0ce8  9ae0280010       CALLF 0x1000:28e0
1008:0ced  eb1f             JMP 0x1008:0d0e
LAB_1008_0cf0:
1008:0cf0  ff760e           PUSH word ptr [BP + 0xe]
1008:0cf3  68631b           PUSH 0x1b63
1008:0cf6  66ff361800       PUSH dword ptr [0x18]
1008:0cfb  9ace5b0810       CALLF 0x1008:5bce
1008:0d00  52               PUSH DX
1008:0d01  50               PUSH AX
1008:0d02  66ffb638fe       PUSH dword ptr [BP + 0xfe38]
1008:0d07  6a30             PUSH 0x30
1008:0d09  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_0d0e:
1008:0d0e  837efe00         CMP word ptr [BP + -0x2],0x0
1008:0d12  0f8472fe         JZ 0x1008:0b88
1008:0d16  c41e1c00         LES BX,[0x1c]
1008:0d1a  26c78792010000   MOV word ptr ES:[BX + 0x192],0x0
LAB_1008_0d21:
1008:0d21  66ff361800       PUSH dword ptr [0x18]
1008:0d26  9aac5d0810       CALLF 0x1008:5dac
1008:0d2b  c41e1800         LES BX,[0x18]
1008:0d2f  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:0d34  9a92601810       CALLF 0x1018:6092
1008:0d39  c41e1c00         LES BX,[0x1c]
1008:0d3d  06               PUSH ES
1008:0d3e  53               PUSH BX
1008:0d3f  26c41f           LES BX,ES:[BX]
1008:0d42  26ff9fd400       CALLF [BX + 0xd4]
1008:0d47  c41e1c00         LES BX,[0x1c]
1008:0d4b  26c7475a0000     MOV word ptr ES:[BX + 0x5a],0x0
1008:0d51  c41e1c00         LES BX,[0x1c]
1008:0d55  26c7878c010000   MOV word ptr ES:[BX + 0x18c],0x0
1008:0d5c  c41e1c00         LES BX,[0x1c]
1008:0d60  26c7878e010000   MOV word ptr ES:[BX + 0x18e],0x0
1008:0d67  6a00             PUSH 0x0
1008:0d69  c41e1c00         LES BX,[0x1c]
1008:0d6d  06               PUSH ES
1008:0d6e  53               PUSH BX
1008:0d6f  26c41f           LES BX,ES:[BX]
1008:0d72  26ff5f44         CALLF [BX + 0x44]
1008:0d76  6a00             PUSH 0x0
1008:0d78  c41e1c00         LES BX,[0x1c]
1008:0d7c  06               PUSH ES
1008:0d7d  53               PUSH BX
1008:0d7e  26c41f           LES BX,ES:[BX]
1008:0d81  26ff5f48         CALLF [BX + 0x48]
1008:0d85  e9b3fd           JMP 0x1008:0b3b
caseD_67:
1008:0d88  66ff361800       PUSH dword ptr [0x18]
1008:0d8d  9a145e0810       CALLF 0x1008:5e14
1008:0d92  ff36e800         PUSH word ptr [0xe8]
1008:0d96  9ac20b0010       CALLF 0x1000:0bc2
1008:0d9b  83c402           ADD SP,0x2
1008:0d9e  1e               PUSH DS
1008:0d9f  68a615           PUSH 0x15a6
1008:0da2  9a320b0010       CALLF 0x1000:0b32
1008:0da7  83c404           ADD SP,0x4
1008:0daa  6633c0           XOR EAX,EAX
1008:0dad  a26200           MOV [0x62],AL
1008:0db0  66b912000000     MOV ECX,0x12
1008:0db6  8dbeccfe         LEA DI,[BP + 0xfecc]
1008:0dba  16               PUSH SS
1008:0dbb  07               POP ES
1008:0dbc  f366ab           STOSD.REP ES:DI
1008:0dbf  c786ccfe4800     MOV word ptr [BP + 0xfecc],0x48
1008:0dc5  8986cefe         MOV word ptr [BP + 0xfece],AX
1008:0dc9  8b0e2000         MOV CX,word ptr [0x20]
1008:0dcd  898ed0fe         MOV word ptr [BP + 0xfed0],CX
1008:0dd1  c786d4fe7e38     MOV word ptr [BP + 0xfed4],0x387e
1008:0dd7  c786d6fe0810     MOV word ptr [BP + 0xfed6],0x1008
1008:0ddd  b96200           MOV CX,0x62
1008:0de0  898ee4fe         MOV word ptr [BP + 0xfee4],CX
1008:0de4  8c9ee6fe         MOV word ptr [BP + 0xfee6],DS
1008:0de8  c786e8fe8400     MOV word ptr [BP + 0xfee8],0x84
1008:0dee  8986eafe         MOV word ptr [BP + 0xfeea],AX
1008:0df2  c786f8feb638     MOV word ptr [BP + 0xfef8],0x38b6
1008:0df8  c786fafe0810     MOV word ptr [BP + 0xfefa],0x1008
1008:0dfe  c786fcfe0200     MOV word ptr [BP + 0xfefc],0x2
1008:0e04  8986fefe         MOV word ptr [BP + 0xfefe],AX
1008:0e08  8d8eccfe         LEA CX,[BP + 0xfecc]
1008:0e0c  16               PUSH SS
1008:0e0d  51               PUSH CX
1008:0e0e  9af001f012       CALLF 0x12f0:01f0
1008:0e13  0bc0             OR AX,AX
1008:0e15  7447             JZ 0x1008:0e5e
1008:0e17  6a2e             PUSH 0x2e
1008:0e19  1e               PUSH DS
1008:0e1a  686200           PUSH 0x62
1008:0e1d  9ace080010       CALLF 0x1000:08ce
1008:0e22  83c406           ADD SP,0x6
1008:0e25  0bd0             OR DX,AX
1008:0e27  7530             JNZ 0x1008:0e59
1008:0e29  bbda38           MOV BX,0x38da
1008:0e2c  b80810           MOV AX,0x1008
1008:0e2f  8bfb             MOV DI,BX
1008:0e31  be6200           MOV SI,0x62
1008:0e34  8ec0             MOV ES,AX
1008:0e36  1e               PUSH DS
1008:0e37  b9ffff           MOV CX,0xffff
1008:0e3a  33c0             XOR AX,AX
1008:0e3c  f2ae             SCASB.REPNE ES:DI
1008:0e3e  f7d1             NOT CX
1008:0e40  2bf9             SUB DI,CX
1008:0e42  51               PUSH CX
1008:0e43  87fe             XCHG SI,DI
1008:0e45  1e               PUSH DS
1008:0e46  06               PUSH ES
1008:0e47  1f               POP DS
1008:0e48  07               POP ES
1008:0e49  b9ffff           MOV CX,0xffff
1008:0e4c  f2ae             SCASB.REPNE ES:DI
1008:0e4e  4f               DEC DI
1008:0e4f  59               POP CX
1008:0e50  d1e9             SHR CX,0x1
1008:0e52  f3a5             MOVSW.REP ES:DI,SI
1008:0e54  13c9             ADC CX,CX
1008:0e56  f3a4             MOVSB.REP ES:DI,SI
1008:0e58  1f               POP DS
LAB_1008_0e59:
1008:0e59  ba0100           MOV DX,0x1
1008:0e5c  eb02             JMP 0x1008:0e60
LAB_1008_0e5e:
1008:0e5e  33d2             XOR DX,DX
LAB_1008_0e60:
1008:0e60  0bd2             OR DX,DX
1008:0e62  0f84d5fc         JZ 0x1008:0b3b
1008:0e66  1e               PUSH DS
1008:0e67  686200           PUSH 0x62
1008:0e6a  688200           PUSH 0x82
1008:0e6d  ff36d80b         PUSH word ptr [0xbd8]
1008:0e71  8d46ce           LEA AX,[BP + -0x32]
1008:0e74  16               PUSH SS
1008:0e75  50               PUSH AX
1008:0e76  9a68280010       CALLF 0x1000:2868
1008:0e7b  c45ece           LES BX,[BP + -0x32]
1008:0e7e  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1008:0e82  c45ad2           LES BX,[BP + SI + -0x2e]
1008:0e85  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1008:0e8a  7460             JZ 0x1008:0eec
1008:0e8c  8d46ce           LEA AX,[BP + -0x32]
1008:0e8f  16               PUSH SS
1008:0e90  50               PUSH AX
1008:0e91  c41e1800         LES BX,[0x18]
1008:0e95  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:0e9a  9abe691810       CALLF 0x1018:69be
1008:0e9f  8d46ce           LEA AX,[BP + -0x32]
1008:0ea2  16               PUSH SS
1008:0ea3  50               PUSH AX
1008:0ea4  c41e1c00         LES BX,[0x1c]
1008:0ea8  06               PUSH ES
1008:0ea9  53               PUSH BX
1008:0eaa  26c41f           LES BX,ES:[BX]
1008:0ead  26ff9fcc00       CALLF [BX + 0xcc]
1008:0eb2  c45ece           LES BX,[BP + -0x32]
1008:0eb5  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1008:0eb9  837ad600         CMP word ptr [BP + SI + -0x2a],0x0
1008:0ebd  741f             JZ 0x1008:0ede
1008:0ebf  ff760e           PUSH word ptr [BP + 0xe]
1008:0ec2  68621b           PUSH 0x1b62
1008:0ec5  66ff361800       PUSH dword ptr [0x18]
1008:0eca  9ace5b0810       CALLF 0x1008:5bce
1008:0ecf  52               PUSH DX
1008:0ed0  50               PUSH AX
1008:0ed1  680810           PUSH 0x1008
1008:0ed4  680636           PUSH 0x3606
1008:0ed7  6a00             PUSH 0x0
1008:0ed9  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_0ede:
1008:0ede  8d46ce           LEA AX,[BP + -0x32]
1008:0ee1  16               PUSH SS
1008:0ee2  50               PUSH AX
1008:0ee3  9ae0280010       CALLF 0x1000:28e0
1008:0ee8  e95f03           JMP 0x1008:124a
LAB_1008_0eec:
1008:0eec  ff760e           PUSH word ptr [BP + 0xe]
1008:0eef  68631b           PUSH 0x1b63
LAB_1008_0ef2:
1008:0ef2  66ff361800       PUSH dword ptr [0x18]
1008:0ef7  9ace5b0810       CALLF 0x1008:5bce
1008:0efc  52               PUSH DX
1008:0efd  50               PUSH AX
1008:0efe  680810           PUSH 0x1008
1008:0f01  680636           PUSH 0x3606
1008:0f04  6a30             PUSH 0x30
1008:0f06  9aec00f012       CALLF 0x12f0:00ec
1008:0f0b  e92dfc           JMP 0x1008:0b3b
caseD_68:
1008:0f0e  66ff361800       PUSH dword ptr [0x18]
1008:0f13  9a145e0810       CALLF 0x1008:5e14
1008:0f18  c41e1c00         LES BX,[0x1c]
1008:0f1c  2683bf920100     CMP word ptr ES:[BX + 0x192],0x0
1008:0f22  0f84c901         JZ 0x1008:10ef
1008:0f26  ff362000         PUSH word ptr [0x20]
1008:0f2a  685a1b           PUSH 0x1b5a
1008:0f2d  66ff361800       PUSH dword ptr [0x18]
1008:0f32  9ace5b0810       CALLF 0x1008:5bce
1008:0f37  52               PUSH DX
1008:0f38  50               PUSH AX
1008:0f39  b80636           MOV AX,0x3606
1008:0f3c  b90810           MOV CX,0x1008
1008:0f3f  898638fe         MOV word ptr [BP + 0xfe38],AX
1008:0f43  898e3afe         MOV word ptr [BP + 0xfe3a],CX
1008:0f47  51               PUSH CX
1008:0f48  50               PUSH AX
1008:0f49  6a24             PUSH 0x24
1008:0f4b  9aec00f012       CALLF 0x12f0:00ec
1008:0f50  3d0600           CMP AX,0x6
1008:0f53  0f859801         JNZ 0x1008:10ef
LAB_1008_0f57:
1008:0f57  c746fe0100       MOV word ptr [BP + -0x2],0x1
1008:0f5c  ff36e800         PUSH word ptr [0xe8]
1008:0f60  9ac20b0010       CALLF 0x1000:0bc2
1008:0f65  83c402           ADD SP,0x2
1008:0f68  1e               PUSH DS
1008:0f69  68a615           PUSH 0x15a6
1008:0f6c  9a320b0010       CALLF 0x1000:0b32
1008:0f71  83c404           ADD SP,0x4
1008:0f74  6633c0           XOR EAX,EAX
1008:0f77  a26200           MOV [0x62],AL
1008:0f7a  66b912000000     MOV ECX,0x12
1008:0f80  8dbe84fe         LEA DI,[BP + 0xfe84]
1008:0f84  16               PUSH SS
1008:0f85  07               POP ES
1008:0f86  f366ab           STOSD.REP ES:DI
1008:0f89  c78684fe4800     MOV word ptr [BP + 0xfe84],0x48
1008:0f8f  898686fe         MOV word ptr [BP + 0xfe86],AX
1008:0f93  8b0e2000         MOV CX,word ptr [0x20]
1008:0f97  898e88fe         MOV word ptr [BP + 0xfe88],CX
1008:0f9b  c7868cfe7e38     MOV word ptr [BP + 0xfe8c],0x387e
1008:0fa1  c7868efe0810     MOV word ptr [BP + 0xfe8e],0x1008
1008:0fa7  b96200           MOV CX,0x62
1008:0faa  898e9cfe         MOV word ptr [BP + 0xfe9c],CX
1008:0fae  8c9e9efe         MOV word ptr [BP + 0xfe9e],DS
1008:0fb2  c786a0fe8400     MOV word ptr [BP + 0xfea0],0x84
1008:0fb8  8986a2fe         MOV word ptr [BP + 0xfea2],AX
1008:0fbc  c786b0feb638     MOV word ptr [BP + 0xfeb0],0x38b6
1008:0fc2  c786b2fe0810     MOV word ptr [BP + 0xfeb2],0x1008
1008:0fc8  c786b4fe0200     MOV word ptr [BP + 0xfeb4],0x2
1008:0fce  8986b6fe         MOV word ptr [BP + 0xfeb6],AX
1008:0fd2  8d8e84fe         LEA CX,[BP + 0xfe84]
1008:0fd6  16               PUSH SS
1008:0fd7  51               PUSH CX
1008:0fd8  9af001f012       CALLF 0x12f0:01f0
1008:0fdd  0bc0             OR AX,AX
1008:0fdf  7447             JZ 0x1008:1028
1008:0fe1  6a2e             PUSH 0x2e
1008:0fe3  1e               PUSH DS
1008:0fe4  686200           PUSH 0x62
1008:0fe7  9ace080010       CALLF 0x1000:08ce
1008:0fec  83c406           ADD SP,0x6
1008:0fef  0bd0             OR DX,AX
1008:0ff1  7530             JNZ 0x1008:1023
1008:0ff3  bbda38           MOV BX,0x38da
1008:0ff6  b80810           MOV AX,0x1008
1008:0ff9  8bfb             MOV DI,BX
1008:0ffb  be6200           MOV SI,0x62
1008:0ffe  8ec0             MOV ES,AX
1008:1000  1e               PUSH DS
1008:1001  b9ffff           MOV CX,0xffff
1008:1004  33c0             XOR AX,AX
1008:1006  f2ae             SCASB.REPNE ES:DI
1008:1008  f7d1             NOT CX
1008:100a  2bf9             SUB DI,CX
1008:100c  51               PUSH CX
1008:100d  87fe             XCHG SI,DI
1008:100f  1e               PUSH DS
1008:1010  06               PUSH ES
1008:1011  1f               POP DS
1008:1012  07               POP ES
1008:1013  b9ffff           MOV CX,0xffff
1008:1016  f2ae             SCASB.REPNE ES:DI
1008:1018  4f               DEC DI
1008:1019  59               POP CX
1008:101a  d1e9             SHR CX,0x1
1008:101c  f3a5             MOVSW.REP ES:DI,SI
1008:101e  13c9             ADC CX,CX
1008:1020  f3a4             MOVSB.REP ES:DI,SI
1008:1022  1f               POP DS
LAB_1008_1023:
1008:1023  ba0100           MOV DX,0x1
1008:1026  eb02             JMP 0x1008:102a
LAB_1008_1028:
1008:1028  33d2             XOR DX,DX
LAB_1008_102a:
1008:102a  0bd2             OR DX,DX
1008:102c  0f84ac00         JZ 0x1008:10dc
1008:1030  1e               PUSH DS
1008:1031  686200           PUSH 0x62
1008:1034  688200           PUSH 0x82
1008:1037  ff36d80b         PUSH word ptr [0xbd8]
1008:103b  8d46ce           LEA AX,[BP + -0x32]
1008:103e  16               PUSH SS
1008:103f  50               PUSH AX
1008:1040  9a68280010       CALLF 0x1000:2868
1008:1045  c45ece           LES BX,[BP + -0x32]
1008:1048  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1008:104c  c45ad2           LES BX,[BP + SI + -0x2e]
1008:104f  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1008:1054  7468             JZ 0x1008:10be
1008:1056  8d46ce           LEA AX,[BP + -0x32]
1008:1059  16               PUSH SS
1008:105a  50               PUSH AX
1008:105b  c41e1800         LES BX,[0x18]
1008:105f  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:1064  9abe691810       CALLF 0x1018:69be
1008:1069  8d46ce           LEA AX,[BP + -0x32]
1008:106c  16               PUSH SS
1008:106d  50               PUSH AX
1008:106e  c41e1c00         LES BX,[0x1c]
1008:1072  06               PUSH ES
1008:1073  53               PUSH BX
1008:1074  26c41f           LES BX,ES:[BX]
1008:1077  26ff9fcc00       CALLF [BX + 0xcc]
1008:107c  c45ece           LES BX,[BP + -0x32]
1008:107f  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1008:1083  837ad600         CMP word ptr [BP + SI + -0x2a],0x0
1008:1087  7428             JZ 0x1008:10b1
1008:1089  ff760e           PUSH word ptr [BP + 0xe]
1008:108c  68621b           PUSH 0x1b62
1008:108f  66ff361800       PUSH dword ptr [0x18]
1008:1094  9ace5b0810       CALLF 0x1008:5bce
1008:1099  52               PUSH DX
1008:109a  50               PUSH AX
1008:109b  66ffb638fe       PUSH dword ptr [BP + 0xfe38]
1008:10a0  6a05             PUSH 0x5
1008:10a2  9aec00f012       CALLF 0x12f0:00ec
1008:10a7  3d0400           CMP AX,0x4
1008:10aa  7505             JNZ 0x1008:10b1
1008:10ac  c746fe0000       MOV word ptr [BP + -0x2],0x0
LAB_1008_10b1:
1008:10b1  8d46ce           LEA AX,[BP + -0x32]
1008:10b4  16               PUSH SS
1008:10b5  50               PUSH AX
1008:10b6  9ae0280010       CALLF 0x1000:28e0
1008:10bb  eb1f             JMP 0x1008:10dc
LAB_1008_10be:
1008:10be  ff760e           PUSH word ptr [BP + 0xe]
1008:10c1  68631b           PUSH 0x1b63
1008:10c4  66ff361800       PUSH dword ptr [0x18]
1008:10c9  9ace5b0810       CALLF 0x1008:5bce
1008:10ce  52               PUSH DX
1008:10cf  50               PUSH AX
1008:10d0  66ffb638fe       PUSH dword ptr [BP + 0xfe38]
1008:10d5  6a30             PUSH 0x30
1008:10d7  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_10dc:
1008:10dc  837efe00         CMP word ptr [BP + -0x2],0x0
1008:10e0  0f8473fe         JZ 0x1008:0f57
1008:10e4  c41e1c00         LES BX,[0x1c]
1008:10e8  26c78792010000   MOV word ptr ES:[BX + 0x192],0x0
LAB_1008_10ef:
1008:10ef  ff36e800         PUSH word ptr [0xe8]
1008:10f3  9ac20b0010       CALLF 0x1000:0bc2
1008:10f8  83c402           ADD SP,0x2
1008:10fb  1e               PUSH DS
1008:10fc  68a615           PUSH 0x15a6
1008:10ff  9a320b0010       CALLF 0x1000:0b32
1008:1104  83c404           ADD SP,0x4
1008:1107  6633c0           XOR EAX,EAX
1008:110a  a26200           MOV [0x62],AL
1008:110d  66b912000000     MOV ECX,0x12
1008:1113  8dbeccfe         LEA DI,[BP + 0xfecc]
1008:1117  16               PUSH SS
1008:1118  07               POP ES
1008:1119  f366ab           STOSD.REP ES:DI
1008:111c  c786ccfe4800     MOV word ptr [BP + 0xfecc],0x48
1008:1122  8986cefe         MOV word ptr [BP + 0xfece],AX
1008:1126  8b0e2000         MOV CX,word ptr [0x20]
1008:112a  898ed0fe         MOV word ptr [BP + 0xfed0],CX
1008:112e  c786d4fe7e38     MOV word ptr [BP + 0xfed4],0x387e
1008:1134  c786d6fe0810     MOV word ptr [BP + 0xfed6],0x1008
1008:113a  b96200           MOV CX,0x62
1008:113d  898ee4fe         MOV word ptr [BP + 0xfee4],CX
1008:1141  8c9ee6fe         MOV word ptr [BP + 0xfee6],DS
1008:1145  c786e8fe8400     MOV word ptr [BP + 0xfee8],0x84
1008:114b  8986eafe         MOV word ptr [BP + 0xfeea],AX
1008:114f  c786f8fe9a38     MOV word ptr [BP + 0xfef8],0x389a
1008:1155  c786fafe0810     MOV word ptr [BP + 0xfefa],0x1008
1008:115b  c786fcfe0018     MOV word ptr [BP + 0xfefc],0x1800
1008:1161  8986fefe         MOV word ptr [BP + 0xfefe],AX
1008:1165  8d8eccfe         LEA CX,[BP + 0xfecc]
1008:1169  16               PUSH SS
1008:116a  51               PUSH CX
1008:116b  9aec01f012       CALLF 0x12f0:01ec
1008:1170  3d0100           CMP AX,0x1
1008:1173  1bf6             SBB SI,SI
1008:1175  46               INC SI
1008:1176  0f84c1f9         JZ 0x1008:0b3b
1008:117a  1e               PUSH DS
1008:117b  686200           PUSH 0x62
1008:117e  68a100           PUSH 0xa1
1008:1181  ff36d80b         PUSH word ptr [0xbd8]
1008:1185  8d46a4           LEA AX,[BP + -0x5c]
1008:1188  16               PUSH SS
1008:1189  50               PUSH AX
1008:118a  9afe230010       CALLF 0x1000:23fe
1008:118f  c45ea4           LES BX,[BP + -0x5c]
1008:1192  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1008:1196  c45aa8           LES BX,[BP + SI + -0x58]
1008:1199  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1008:119e  0f84b600         JZ 0x1008:1258
1008:11a2  33c0             XOR AX,AX
1008:11a4  a32c00           MOV [0x2c],AX
1008:11a7  c41e1c00         LES BX,[0x1c]
1008:11ab  26894750         MOV word ptr ES:[BX + 0x50],AX
1008:11af  c41e1c00         LES BX,[0x1c]
1008:11b3  2689475a         MOV word ptr ES:[BX + 0x5a],AX
1008:11b7  c41e1c00         LES BX,[0x1c]
1008:11bb  2689878c01       MOV word ptr ES:[BX + 0x18c],AX
1008:11c0  c41e1c00         LES BX,[0x1c]
1008:11c4  2689878e01       MOV word ptr ES:[BX + 0x18e],AX
1008:11c9  8d4ea4           LEA CX,[BP + -0x5c]
1008:11cc  16               PUSH SS
1008:11cd  51               PUSH CX
1008:11ce  c41e1800         LES BX,[0x18]
1008:11d2  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:11d7  9a446e1810       CALLF 0x1018:6e44
1008:11dc  c41e1c00         LES BX,[0x1c]
1008:11e0  06               PUSH ES
1008:11e1  53               PUSH BX
1008:11e2  26c41f           LES BX,ES:[BX]
1008:11e5  26ff9fd400       CALLF [BX + 0xd4]
1008:11ea  8d46a4           LEA AX,[BP + -0x5c]
1008:11ed  16               PUSH SS
1008:11ee  50               PUSH AX
1008:11ef  c41e1c00         LES BX,[0x1c]
1008:11f3  06               PUSH ES
1008:11f4  53               PUSH BX
1008:11f5  26c41f           LES BX,ES:[BX]
1008:11f8  26ff9fd000       CALLF [BX + 0xd0]
1008:11fd  c41e1c00         LES BX,[0x1c]
1008:1201  26c747580000     MOV word ptr ES:[BX + 0x58],0x0
1008:1207  c41e1c00         LES BX,[0x1c]
1008:120b  06               PUSH ES
1008:120c  53               PUSH BX
1008:120d  26c41f           LES BX,ES:[BX]
1008:1210  26ff5f10         CALLF [BX + 0x10]
1008:1214  c45ea4           LES BX,[BP + -0x5c]
1008:1217  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1008:121b  837aac00         CMP word ptr [BP + SI + -0x54],0x0
1008:121f  741f             JZ 0x1008:1240
1008:1221  ff760e           PUSH word ptr [BP + 0xe]
1008:1224  68641b           PUSH 0x1b64
1008:1227  66ff361800       PUSH dword ptr [0x18]
1008:122c  9ace5b0810       CALLF 0x1008:5bce
1008:1231  52               PUSH DX
1008:1232  50               PUSH AX
1008:1233  680810           PUSH 0x1008
1008:1236  680636           PUSH 0x3606
1008:1239  6a00             PUSH 0x0
1008:123b  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_1240:
1008:1240  8d46a4           LEA AX,[BP + -0x5c]
1008:1243  16               PUSH SS
1008:1244  50               PUSH AX
1008:1245  9a76240010       CALLF 0x1000:2476
LAB_1008_124a:
1008:124a  c41e1c00         LES BX,[0x1c]
1008:124e  26c78792010000   MOV word ptr ES:[BX + 0x192],0x0
1008:1255  e9e3f8           JMP 0x1008:0b3b
LAB_1008_1258:
1008:1258  ff760e           PUSH word ptr [BP + 0xe]
1008:125b  68651b           PUSH 0x1b65
1008:125e  e991fc           JMP 0x1008:0ef2
caseD_6a:
1008:1262  ff362000         PUSH word ptr [0x20]
1008:1266  666800001000     PUSH 0x100000
1008:126c  666a00           PUSH 0x0
1008:126f  9a9001f012       CALLF 0x12f0:0190
1008:1274  e98804           JMP 0x1008:16ff
caseD_6b:
1008:1278  ff362c1a         PUSH word ptr [0x1a2c]
1008:127c  666a67           PUSH 0x67
1008:127f  ff760e           PUSH word ptr [BP + 0xe]
1008:1282  680810           PUSH 0x1008
1008:1285  683a17           PUSH 0x173a
1008:1288  9a6401f012       CALLF 0x12f0:0164
1008:128d  e96f04           JMP 0x1008:16ff
caseD_6d:
1008:1290  ff362600         PUSH word ptr [0x26]
1008:1294  666800006f00     PUSH 0x6f0000
1008:129a  9aa401f012       CALLF 0x12f0:01a4
1008:129f  ff362600         PUSH word ptr [0x26]
1008:12a3  666800006e00     PUSH 0x6e0000
1008:12a9  9aa401f012       CALLF 0x12f0:01a4
1008:12ae  ff362600         PUSH word ptr [0x26]
1008:12b2  666808006d00     PUSH 0x6d0008
1008:12b8  9aa401f012       CALLF 0x12f0:01a4
1008:12bd  b8feff           MOV AX,0xfffe
LAB_1008_12c0:
1008:12c0  a3321a           MOV [0x1a32],AX
1008:12c3  c41e1800         LES BX,[0x18]
1008:12c7  26894730         MOV word ptr ES:[BX + 0x30],AX
1008:12cb  e93104           JMP 0x1008:16ff
caseD_6e:
1008:12ce  ff362600         PUSH word ptr [0x26]
1008:12d2  666800006f00     PUSH 0x6f0000
1008:12d8  9aa401f012       CALLF 0x12f0:01a4
1008:12dd  ff362600         PUSH word ptr [0x26]
1008:12e1  666808006e00     PUSH 0x6e0008
1008:12e7  9aa401f012       CALLF 0x12f0:01a4
1008:12ec  ff362600         PUSH word ptr [0x26]
1008:12f0  666800006d00     PUSH 0x6d0000
1008:12f6  9aa401f012       CALLF 0x12f0:01a4
1008:12fb  b8ffff           MOV AX,0xffff
1008:12fe  ebc0             JMP 0x1008:12c0
caseD_6f:
1008:1300  ff362600         PUSH word ptr [0x26]
1008:1304  666808006f00     PUSH 0x6f0008
1008:130a  9aa401f012       CALLF 0x12f0:01a4
1008:130f  ff362600         PUSH word ptr [0x26]
1008:1313  666800006e00     PUSH 0x6e0000
1008:1319  9aa401f012       CALLF 0x12f0:01a4
1008:131e  ff362600         PUSH word ptr [0x26]
1008:1322  666800006d00     PUSH 0x6d0000
1008:1328  9aa401f012       CALLF 0x12f0:01a4
1008:132d  33c0             XOR AX,AX
1008:132f  eb8f             JMP 0x1008:12c0
caseD_70:
1008:1332  833e341a01       CMP word ptr [0x1a34],0x1
1008:1337  1bc0             SBB AX,AX
1008:1339  f7d8             NEG AX
1008:133b  a3341a           MOV [0x1a34],AX
1008:133e  0bc0             OR AX,AX
1008:1340  740c             JZ 0x1008:134e
1008:1342  ff362600         PUSH word ptr [0x26]
1008:1346  666808007000     PUSH 0x700008
1008:134c  eb0a             JMP 0x1008:1358
LAB_1008_134e:
1008:134e  ff362600         PUSH word ptr [0x26]
1008:1352  666800007000     PUSH 0x700000
LAB_1008_1358:
1008:1358  9aa401f012       CALLF 0x12f0:01a4
1008:135d  a1341a           MOV AX,[0x1a34]
1008:1360  c41e1800         LES BX,[0x18]
1008:1364  26894732         MOV word ptr ES:[BX + 0x32],AX
1008:1368  e99403           JMP 0x1008:16ff
LAB_1008_136c:
1008:136c  8b4e0a           MOV CX,word ptr [BP + 0xa]
1008:136f  81f940f1         CMP CX,0xf140
1008:1373  7537             JNZ 0x1008:13ac
1008:1375  66c746fc01000000 MOV dword ptr [BP + -0x4],0x1
1008:137d  8d46d4           LEA AX,[BP + -0x2c]
1008:1380  16               PUSH SS
1008:1381  50               PUSH AX
1008:1382  9a52270010       CALLF 0x1000:2752
1008:1387  8d46d4           LEA AX,[BP + -0x2c]
1008:138a  16               PUSH SS
1008:138b  50               PUSH AX
1008:138c  9a22150010       CALLF 0x1000:1522
1008:1391  8d46ac           LEA AX,[BP + -0x54]
1008:1394  16               PUSH SS
1008:1395  50               PUSH AX
1008:1396  9ae8220010       CALLF 0x1000:22e8
1008:139b  8d46ac           LEA AX,[BP + -0x54]
1008:139e  16               PUSH SS
1008:139f  50               PUSH AX
1008:13a0  9a22150010       CALLF 0x1000:1522
1008:13a5  b80100           MOV AX,0x1
1008:13a8  e98603           JMP 0x1008:1731
LAB_1008_13ac:
1008:13ac  66ff760c         PUSH dword ptr [BP + 0xc]
1008:13b0  51               PUSH CX
1008:13b1  e941f7           JMP 0x1008:0af5
LAB_1008_13b4:
1008:13b4  833ee60000       CMP word ptr [0xe6],0x0
1008:13b9  0f844203         JZ 0x1008:16ff
1008:13bd  66833e1c0000     CMP dword ptr [0x1c],0x0
1008:13c3  0f843803         JZ 0x1008:16ff
1008:13c7  ff7606           PUSH word ptr [BP + 0x6]
1008:13ca  ff7608           PUSH word ptr [BP + 0x8]
1008:13cd  c41e1c00         LES BX,[0x1c]
1008:13d1  e9e6f2           JMP 0x1008:06ba
LAB_1008_13d4:
1008:13d4  833ee60000       CMP word ptr [0xe6],0x0
1008:13d9  0f842203         JZ 0x1008:16ff
1008:13dd  66833e1c0000     CMP dword ptr [0x1c],0x0
1008:13e3  0f841803         JZ 0x1008:16ff
1008:13e7  ff7606           PUSH word ptr [BP + 0x6]
1008:13ea  ff7608           PUSH word ptr [BP + 0x8]
1008:13ed  c41e1c00         LES BX,[0x1c]
1008:13f1  06               PUSH ES
1008:13f2  53               PUSH BX
1008:13f3  26c41f           LES BX,ES:[BX]
1008:13f6  26ff5f04         CALLF [BX + 0x4]
1008:13fa  e90203           JMP 0x1008:16ff
LAB_1008_13fe:
1008:13fe  a12000           MOV AX,[0x20]
1008:1401  39460a           CMP word ptr [BP + 0xa],AX
1008:1404  0f84f702         JZ 0x1008:16ff
1008:1408  50               PUSH AX
1008:1409  9a3801f012       CALLF 0x12f0:0138
1008:140e  8bf0             MOV SI,AX
1008:1410  8b3e2e1a         MOV DI,word ptr [0x1a2e]
1008:1414  833e2a0000       CMP word ptr [0x2a],0x0
1008:1419  741f             JZ 0x1008:143a
1008:141b  50               PUSH AX
1008:141c  57               PUSH DI
1008:141d  6a00             PUSH 0x0
1008:141f  9abc01f012       CALLF 0x12f0:01bc
1008:1424  56               PUSH SI
1008:1425  9ac001f012       CALLF 0x12f0:01c0
1008:142a  66681500ffff     PUSH 0xffff0015
1008:1430  666a00           PUSH 0x0
1008:1433  6a00             PUSH 0x0
1008:1435  9a9001f012       CALLF 0x12f0:0190
LAB_1008_143a:
1008:143a  ff362000         PUSH word ptr [0x20]
1008:143e  56               PUSH SI
1008:143f  9a3c01f012       CALLF 0x12f0:013c
1008:1444  ff362000         PUSH word ptr [0x20]
1008:1448  666a00           PUSH 0x0
1008:144b  6a00             PUSH 0x0
1008:144d  9aa001f012       CALLF 0x12f0:01a0
1008:1452  e9aa02           JMP 0x1008:16ff
LAB_1008_1456:
1008:1456  66833e1c0000     CMP dword ptr [0x1c],0x0
1008:145c  0f849f02         JZ 0x1008:16ff
1008:1460  66ff7608         PUSH dword ptr [BP + 0x8]
1008:1464  ff7606           PUSH word ptr [BP + 0x6]
1008:1467  c41e1c00         LES BX,[0x1c]
1008:146b  06               PUSH ES
1008:146c  53               PUSH BX
1008:146d  26c41f           LES BX,ES:[BX]
1008:1470  26ff9fa800       CALLF [BX + 0xa8]
1008:1475  e98702           JMP 0x1008:16ff
LAB_1008_1478:
1008:1478  833e220000       CMP word ptr [0x22],0x0
1008:147d  7416             JZ 0x1008:1495
1008:147f  ff362200         PUSH word ptr [0x22]
1008:1483  9a2c01f012       CALLF 0x12f0:012c
1008:1488  33c0             XOR AX,AX
1008:148a  a32200           MOV [0x22],AX
1008:148d  c41e1c00         LES BX,[0x1c]
1008:1491  26894716         MOV word ptr ES:[BX + 0x16],AX
LAB_1008_1495:
1008:1495  ff760e           PUSH word ptr [BP + 0xe]
1008:1498  e90df3           JMP 0x1008:07a8
LAB_1008_149c:
1008:149c  9a221e0810       CALLF 0x1008:1e22
1008:14a1  e95b02           JMP 0x1008:16ff
LAB_1008_14a4:
1008:14a4  833e2c0000       CMP word ptr [0x2c],0x0
1008:14a9  0f85daf2         JNZ 0x1008:0787
1008:14ad  c41e1c00         LES BX,[0x1c]
1008:14b1  06               PUSH ES
1008:14b2  53               PUSH BX
1008:14b3  26c41f           LES BX,ES:[BX]
1008:14b6  26ff9fb000       CALLF [BX + 0xb0]
1008:14bb  c41e1c00         LES BX,[0x1c]
1008:14bf  2683bf920100     CMP word ptr ES:[BX + 0x192],0x0
1008:14c5  0f84ca01         JZ 0x1008:1693
1008:14c9  ff362000         PUSH word ptr [0x20]
1008:14cd  685a1b           PUSH 0x1b5a
1008:14d0  66ff361800       PUSH dword ptr [0x18]
1008:14d5  9ace5b0810       CALLF 0x1008:5bce
1008:14da  52               PUSH DX
1008:14db  50               PUSH AX
1008:14dc  b80636           MOV AX,0x3606
1008:14df  b90810           MOV CX,0x1008
1008:14e2  898638fe         MOV word ptr [BP + 0xfe38],AX
1008:14e6  898e3afe         MOV word ptr [BP + 0xfe3a],CX
1008:14ea  51               PUSH CX
1008:14eb  50               PUSH AX
1008:14ec  6a24             PUSH 0x24
1008:14ee  9aec00f012       CALLF 0x12f0:00ec
1008:14f3  3d0600           CMP AX,0x6
1008:14f6  0f859901         JNZ 0x1008:1693
LAB_1008_14fa:
1008:14fa  c746fe0100       MOV word ptr [BP + -0x2],0x1
1008:14ff  ff36e800         PUSH word ptr [0xe8]
1008:1503  9ac20b0010       CALLF 0x1000:0bc2
1008:1508  83c402           ADD SP,0x2
1008:150b  1e               PUSH DS
1008:150c  68a615           PUSH 0x15a6
1008:150f  9a320b0010       CALLF 0x1000:0b32
1008:1514  83c404           ADD SP,0x4
1008:1517  6633c0           XOR EAX,EAX
1008:151a  a26200           MOV [0x62],AL
1008:151d  66b912000000     MOV ECX,0x12
1008:1523  8dbe3cfe         LEA DI,[BP + 0xfe3c]
1008:1527  16               PUSH SS
1008:1528  07               POP ES
1008:1529  f366ab           STOSD.REP ES:DI
1008:152c  c7863cfe4800     MOV word ptr [BP + 0xfe3c],0x48
1008:1532  89863efe         MOV word ptr [BP + 0xfe3e],AX
1008:1536  8b0e2000         MOV CX,word ptr [0x20]
1008:153a  898e40fe         MOV word ptr [BP + 0xfe40],CX
1008:153e  c78644fe7e38     MOV word ptr [BP + 0xfe44],0x387e
1008:1544  c78646fe0810     MOV word ptr [BP + 0xfe46],0x1008
1008:154a  b96200           MOV CX,0x62
1008:154d  898e54fe         MOV word ptr [BP + 0xfe54],CX
1008:1551  8c9e56fe         MOV word ptr [BP + 0xfe56],DS
1008:1555  c78658fe8400     MOV word ptr [BP + 0xfe58],0x84
1008:155b  89865afe         MOV word ptr [BP + 0xfe5a],AX
1008:155f  c78668feb638     MOV word ptr [BP + 0xfe68],0x38b6
1008:1565  c7866afe0810     MOV word ptr [BP + 0xfe6a],0x1008
1008:156b  c7866cfe0200     MOV word ptr [BP + 0xfe6c],0x2
1008:1571  89866efe         MOV word ptr [BP + 0xfe6e],AX
1008:1575  8d8e3cfe         LEA CX,[BP + 0xfe3c]
1008:1579  16               PUSH SS
1008:157a  51               PUSH CX
1008:157b  9af001f012       CALLF 0x12f0:01f0
1008:1580  0bc0             OR AX,AX
1008:1582  7448             JZ 0x1008:15cc
1008:1584  6a2e             PUSH 0x2e
1008:1586  1e               PUSH DS
1008:1587  686200           PUSH 0x62
1008:158a  9ace080010       CALLF 0x1000:08ce
1008:158f  83c406           ADD SP,0x6
1008:1592  0bd0             OR DX,AX
1008:1594  7530             JNZ 0x1008:15c6
1008:1596  bbda38           MOV BX,0x38da
1008:1599  b80810           MOV AX,0x1008
1008:159c  8bfb             MOV DI,BX
1008:159e  be6200           MOV SI,0x62
1008:15a1  8ec0             MOV ES,AX
1008:15a3  1e               PUSH DS
1008:15a4  b9ffff           MOV CX,0xffff
1008:15a7  33c0             XOR AX,AX
1008:15a9  f2ae             SCASB.REPNE ES:DI
1008:15ab  f7d1             NOT CX
1008:15ad  2bf9             SUB DI,CX
1008:15af  51               PUSH CX
1008:15b0  87fe             XCHG SI,DI
1008:15b2  1e               PUSH DS
1008:15b3  06               PUSH ES
1008:15b4  1f               POP DS
1008:15b5  07               POP ES
1008:15b6  b9ffff           MOV CX,0xffff
1008:15b9  f2ae             SCASB.REPNE ES:DI
1008:15bb  4f               DEC DI
1008:15bc  59               POP CX
1008:15bd  d1e9             SHR CX,0x1
1008:15bf  f3a5             MOVSW.REP ES:DI,SI
1008:15c1  13c9             ADC CX,CX
1008:15c3  f3a4             MOVSB.REP ES:DI,SI
1008:15c5  1f               POP DS
LAB_1008_15c6:
1008:15c6  ba0100           MOV DX,0x1
1008:15c9  eb03             JMP 0x1008:15ce
LAB_1008_15cc:
1008:15cc  33d2             XOR DX,DX
LAB_1008_15ce:
1008:15ce  0bd2             OR DX,DX
1008:15d0  0f84ac00         JZ 0x1008:1680
1008:15d4  1e               PUSH DS
1008:15d5  686200           PUSH 0x62
1008:15d8  688200           PUSH 0x82
1008:15db  ff36d80b         PUSH word ptr [0xbd8]
1008:15df  8d46ce           LEA AX,[BP + -0x32]
1008:15e2  16               PUSH SS
1008:15e3  50               PUSH AX
1008:15e4  9a68280010       CALLF 0x1000:2868
1008:15e9  c45ece           LES BX,[BP + -0x32]
1008:15ec  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1008:15f0  c45ad2           LES BX,[BP + SI + -0x2e]
1008:15f3  26837f2aff       CMP word ptr ES:[BX + 0x2a],-0x1
1008:15f8  7468             JZ 0x1008:1662
1008:15fa  8d46ce           LEA AX,[BP + -0x32]
1008:15fd  16               PUSH SS
1008:15fe  50               PUSH AX
1008:15ff  c41e1800         LES BX,[0x18]
1008:1603  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:1608  9abe691810       CALLF 0x1018:69be
1008:160d  8d46ce           LEA AX,[BP + -0x32]
1008:1610  16               PUSH SS
1008:1611  50               PUSH AX
1008:1612  c41e1c00         LES BX,[0x1c]
1008:1616  06               PUSH ES
1008:1617  53               PUSH BX
1008:1618  26c41f           LES BX,ES:[BX]
1008:161b  26ff9fcc00       CALLF [BX + 0xcc]
1008:1620  c45ece           LES BX,[BP + -0x32]
1008:1623  268b7702         MOV SI,word ptr ES:[BX + 0x2]
1008:1627  837ad600         CMP word ptr [BP + SI + -0x2a],0x0
1008:162b  7428             JZ 0x1008:1655
1008:162d  ff760e           PUSH word ptr [BP + 0xe]
1008:1630  68621b           PUSH 0x1b62
1008:1633  66ff361800       PUSH dword ptr [0x18]
1008:1638  9ace5b0810       CALLF 0x1008:5bce
1008:163d  52               PUSH DX
1008:163e  50               PUSH AX
1008:163f  66ffb638fe       PUSH dword ptr [BP + 0xfe38]
1008:1644  6a05             PUSH 0x5
1008:1646  9aec00f012       CALLF 0x12f0:00ec
1008:164b  3d0400           CMP AX,0x4
1008:164e  7505             JNZ 0x1008:1655
1008:1650  c746fe0000       MOV word ptr [BP + -0x2],0x0
LAB_1008_1655:
1008:1655  8d46ce           LEA AX,[BP + -0x32]
1008:1658  16               PUSH SS
1008:1659  50               PUSH AX
1008:165a  9ae0280010       CALLF 0x1000:28e0
1008:165f  eb1f             JMP 0x1008:1680
LAB_1008_1662:
1008:1662  ff760e           PUSH word ptr [BP + 0xe]
1008:1665  68631b           PUSH 0x1b63
1008:1668  66ff361800       PUSH dword ptr [0x18]
1008:166d  9ace5b0810       CALLF 0x1008:5bce
1008:1672  52               PUSH DX
1008:1673  50               PUSH AX
1008:1674  66ffb638fe       PUSH dword ptr [BP + 0xfe38]
1008:1679  6a30             PUSH 0x30
1008:167b  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_1680:
1008:1680  837efe00         CMP word ptr [BP + -0x2],0x0
1008:1684  0f8472fe         JZ 0x1008:14fa
1008:1688  c41e1c00         LES BX,[0x1c]
1008:168c  26c78792010000   MOV word ptr ES:[BX + 0x192],0x0
LAB_1008_1693:
1008:1693  c41e1c00         LES BX,[0x1c]
1008:1697  06               PUSH ES
1008:1698  53               PUSH BX
1008:1699  26c41f           LES BX,ES:[BX]
1008:169c  26ff9fd800       CALLF [BX + 0xd8]
1008:16a1  6a0a             PUSH 0xa
1008:16a3  8d46f6           LEA AX,[BP + -0xa]
1008:16a6  16               PUSH SS
1008:16a7  50               PUSH AX
1008:16a8  ff36321a         PUSH word ptr [0x1a32]
1008:16ac  9af07f0010       CALLF 0x1000:7ff0
1008:16b1  83c408           ADD SP,0x8
1008:16b4  680810           PUSH 0x1008
1008:16b7  68f238           PUSH 0x38f2
1008:16ba  680810           PUSH 0x1008
1008:16bd  68ea38           PUSH 0x38ea
1008:16c0  8d46f6           LEA AX,[BP + -0xa]
1008:16c3  16               PUSH SS
1008:16c4  50               PUSH AX
1008:16c5  680810           PUSH 0x1008
1008:16c8  68e038           PUSH 0x38e0
1008:16cb  9a7400f012       CALLF 0x12f0:0074
1008:16d0  6a0a             PUSH 0xa
1008:16d2  8d46f6           LEA AX,[BP + -0xa]
1008:16d5  16               PUSH SS
1008:16d6  50               PUSH AX
1008:16d7  ff36341a         PUSH word ptr [0x1a34]
1008:16db  9af07f0010       CALLF 0x1000:7ff0
1008:16e0  83c408           ADD SP,0x8
1008:16e3  680810           PUSH 0x1008
1008:16e6  68f238           PUSH 0x38f2
1008:16e9  680810           PUSH 0x1008
1008:16ec  68fa38           PUSH 0x38fa
1008:16ef  8d46f6           LEA AX,[BP + -0xa]
1008:16f2  16               PUSH SS
1008:16f3  50               PUSH AX
1008:16f4  680810           PUSH 0x1008
1008:16f7  68e038           PUSH 0x38e0
1008:16fa  9a7400f012       CALLF 0x12f0:0074
LAB_1008_16ff:
1008:16ff  66c746fc00000000 MOV dword ptr [BP + -0x4],0x0
1008:1707  8d46d4           LEA AX,[BP + -0x2c]
1008:170a  16               PUSH SS
1008:170b  50               PUSH AX
1008:170c  9a52270010       CALLF 0x1000:2752
1008:1711  8d46d4           LEA AX,[BP + -0x2c]
1008:1714  16               PUSH SS
1008:1715  50               PUSH AX
1008:1716  9a22150010       CALLF 0x1000:1522
1008:171b  8d46ac           LEA AX,[BP + -0x54]
1008:171e  16               PUSH SS
1008:171f  50               PUSH AX
1008:1720  9ae8220010       CALLF 0x1000:22e8
1008:1725  8d46ac           LEA AX,[BP + -0x54]
1008:1728  16               PUSH SS
1008:1729  50               PUSH AX
1008:172a  9a22150010       CALLF 0x1000:1522
1008:172f  33c0             XOR AX,AX
LAB_1008_1731:
1008:1731  33d2             XOR DX,DX
1008:1733  5e               POP SI
1008:1734  5f               POP DI
1008:1735  c9               LEAVE
1008:1736  ca0a00           RETF 0xa

; ==== ?ABOUT@@ZCHIIGJ@Z ====
1008:173a  55               PUSH BP
1008:173b  8bec             MOV BP,SP
1008:173d  56               PUSH SI
1008:173e  8b460c           MOV AX,word ptr [BP + 0xc]
1008:1741  2d1001           SUB AX,0x110
1008:1744  7406             JZ 0x1008:174c
1008:1746  48               DEC AX
1008:1747  7429             JZ 0x1008:1772
1008:1749  eb41             JMP 0x1008:178c
LAB_1008_174c:
1008:174c  8b760e           MOV SI,word ptr [BP + 0xe]
1008:174f  56               PUSH SI
1008:1750  9a0401f012       CALLF 0x12f0:0104
1008:1755  56               PUSH SI
1008:1756  680704           PUSH 0x407
1008:1759  9a7001f012       CALLF 0x12f0:0170
1008:175e  50               PUSH AX
1008:175f  680810           PUSH 0x1008
1008:1762  680039           PUSH 0x3900
1008:1765  9a1401f012       CALLF 0x12f0:0114
LAB_1008_176a:
1008:176a  b80100           MOV AX,0x1
1008:176d  5e               POP SI
1008:176e  c9               LEAVE
1008:176f  ca0a00           RETF 0xa
LAB_1008_1772:
1008:1772  8b460a           MOV AX,word ptr [BP + 0xa]
1008:1775  2d0100           SUB AX,0x1
1008:1778  7212             JC 0x1008:178c
1008:177a  2d0100           SUB AX,0x1
1008:177d  770d             JA 0x1008:178c
1008:177f  ff760e           PUSH word ptr [BP + 0xe]
1008:1782  6a01             PUSH 0x1
1008:1784  9a6801f012       CALLF 0x12f0:0168
1008:1789  ebdf             JMP 0x1008:176a
LAB_1008_178c:
1008:178c  33c0             XOR AX,AX
1008:178e  5e               POP SI
1008:178f  c9               LEAVE
1008:1790  ca0a00           RETF 0xa

; ==== ?STARTUP@@ZCHIIGJ@Z ====
1008:1794  c8080000         ENTER 0x8,0x0
1008:1798  57               PUSH DI
1008:1799  56               PUSH SI
1008:179a  8b460c           MOV AX,word ptr [BP + 0xc]
1008:179d  2d0f00           SUB AX,0xf
1008:17a0  740e             JZ 0x1008:17b0
1008:17a2  2d0101           SUB AX,0x101
1008:17a5  7475             JZ 0x1008:181c
1008:17a7  33c0             XOR AX,AX
1008:17a9  5e               POP SI
1008:17aa  5f               POP DI
1008:17ab  c9               LEAVE
1008:17ac  ca0a00           RETF 0xa
LAB_1008_17b0:
1008:17b0  ff760e           PUSH word ptr [BP + 0xe]
1008:17b3  9a3801f012       CALLF 0x12f0:0138
1008:17b8  8bf0             MOV SI,AX
1008:17ba  50               PUSH AX
1008:17bb  9ab400f012       CALLF 0x12f0:00b4
1008:17c0  8bf8             MOV DI,AX
1008:17c2  833e2a0000       CMP word ptr [0x2a],0x0
1008:17c7  7424             JZ 0x1008:17ed
1008:17c9  56               PUSH SI
1008:17ca  ff362e1a         PUSH word ptr [0x1a2e]
1008:17ce  6a01             PUSH 0x1
1008:17d0  9abc01f012       CALLF 0x12f0:01bc
1008:17d5  56               PUSH SI
1008:17d6  9ac001f012       CALLF 0x12f0:01c0
1008:17db  57               PUSH DI
1008:17dc  ff362e1a         PUSH word ptr [0x1a2e]
1008:17e0  6a01             PUSH 0x1
1008:17e2  9abc01f012       CALLF 0x12f0:01bc
1008:17e7  57               PUSH DI
1008:17e8  9ac001f012       CALLF 0x12f0:01c0
LAB_1008_17ed:
1008:17ed  ff760e           PUSH word ptr [BP + 0xe]
1008:17f0  8d46f8           LEA AX,[BP + -0x8]
1008:17f3  16               PUSH SS
1008:17f4  50               PUSH AX
1008:17f5  9a0c01f012       CALLF 0x12f0:010c
1008:17fa  56               PUSH SI
1008:17fb  8d46f8           LEA AX,[BP + -0x8]
1008:17fe  16               PUSH SS
1008:17ff  50               PUSH AX
1008:1800  6a00             PUSH 0x0
1008:1802  9acc00f012       CALLF 0x12f0:00cc
1008:1807  50               PUSH AX
1008:1808  9a6001f012       CALLF 0x12f0:0160
1008:180d  57               PUSH DI
1008:180e  9ac000f012       CALLF 0x12f0:00c0
1008:1813  ff760e           PUSH word ptr [BP + 0xe]
1008:1816  56               PUSH SI
1008:1817  9a3c01f012       CALLF 0x12f0:013c
LAB_1008_181c:
1008:181c  b80100           MOV AX,0x1
1008:181f  5e               POP SI
1008:1820  5f               POP DI
1008:1821  c9               LEAVE
1008:1822  ca0a00           RETF 0xa

; ==== app_LoadPaletteResource ====
1008:1826  c8160000         ENTER 0x16,0x0
1008:182a  57               PUSH DI
1008:182b  56               PUSH SI
1008:182c  ff362c1a         PUSH word ptr [0x1a2c]
1008:1830  8b4606           MOV AX,word ptr [BP + 0x6]
1008:1833  2bd2             SUB DX,DX
1008:1835  52               PUSH DX
1008:1836  50               PUSH AX
1008:1837  52               PUSH DX
1008:1838  6a02             PUSH 0x2
1008:183a  9a4000f012       CALLF 0x12f0:0040
1008:183f  8bf0             MOV SI,AX
1008:1841  0bf0             OR SI,AX
1008:1843  7523             JNZ 0x1008:1868
1008:1845  833e740200       CMP word ptr [0x274],0x0
1008:184a  7415             JZ 0x1008:1861
1008:184c  6a00             PUSH 0x0
1008:184e  680810           PUSH 0x1008
1008:1851  680c39           PUSH 0x390c
1008:1854  680810           PUSH 0x1008
1008:1857  680636           PUSH 0x3606
1008:185a  6a00             PUSH 0x0
LAB_1008_185c:
1008:185c  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_1861:
1008:1861  33c0             XOR AX,AX
1008:1863  5e               POP SI
1008:1864  5f               POP DI
1008:1865  c9               LEAVE
1008:1866  cb               RETF
LAB_1008_1868:
1008:1868  ff362c1a         PUSH word ptr [0x1a2c]
1008:186c  56               PUSH SI
1008:186d  9a4400f012       CALLF 0x12f0:0044
1008:1872  8946ec           MOV word ptr [BP + -0x14],AX
1008:1875  0bc0             OR AX,AX
1008:1877  7517             JNZ 0x1008:1890
1008:1879  39067402         CMP word ptr [0x274],AX
1008:187d  74e2             JZ 0x1008:1861
1008:187f  50               PUSH AX
1008:1880  680810           PUSH 0x1008
1008:1883  682239           PUSH 0x3922
1008:1886  680810           PUSH 0x1008
1008:1889  680636           PUSH 0x3606
1008:188c  50               PUSH AX
1008:188d  ebcd             JMP 0x1008:185c
LAB_1008_1890:
1008:1890  50               PUSH AX
1008:1891  9a4800f012       CALLF 0x12f0:0048
1008:1896  8ec2             MOV ES,DX
1008:1898  8bd8             MOV BX,AX
1008:189a  8946f4           MOV word ptr [BP + -0xc],AX
1008:189d  8c46f6           MOV word ptr [BP + -0xa],ES
1008:18a0  268b4720         MOV AX,word ptr ES:[BX + 0x20]
1008:18a4  8bf0             MOV SI,AX
1008:18a6  0bc0             OR AX,AX
1008:18a8  7503             JNZ 0x1008:18ad
1008:18aa  be0001           MOV SI,0x100
LAB_1008_18ad:
1008:18ad  666808044000     PUSH 0x400408
1008:18b3  9a0800f012       CALLF 0x12f0:0008
1008:18b8  8946ea           MOV word ptr [BP + -0x16],AX
1008:18bb  50               PUSH AX
1008:18bc  9a1000f012       CALLF 0x12f0:0010
1008:18c1  8cd9             MOV CX,DS
1008:18c3  8c5ef0           MOV word ptr [BP + -0x10],DS
1008:18c6  0bc8             OR CX,AX
1008:18c8  7530             JNZ 0x1008:18fa
1008:18ca  833e740200       CMP word ptr [0x274],0x0
1008:18cf  7415             JZ 0x1008:18e6
1008:18d1  6a00             PUSH 0x0
1008:18d3  680810           PUSH 0x1008
1008:18d6  683839           PUSH 0x3938
1008:18d9  680810           PUSH 0x1008
1008:18dc  680636           PUSH 0x3606
1008:18df  6a30             PUSH 0x30
1008:18e1  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_18e6:
1008:18e6  837eea00         CMP word ptr [BP + -0x16],0x0
1008:18ea  0f8473ff         JZ 0x1008:1861
1008:18ee  ff76ea           PUSH word ptr [BP + -0x16]
1008:18f1  9a0c00f012       CALLF 0x12f0:000c
1008:18f6  e968ff           JMP 0x1008:1861
LAB_1008_18fa:
1008:18fa  8946ee           MOV word ptr [BP + -0x12],AX
1008:18fd  8976f2           MOV word ptr [BP + -0xe],SI
1008:1900  8bf0             MOV SI,AX
1008:1902  8e46f0           MOV ES,word ptr [BP + -0x10]
1008:1905  26c744020001     MOV word ptr ES:[SI + 0x2],0x100
1008:190b  26c7040003       MOV word ptr ES:[SI],0x300
1008:1910  33c9             XOR CX,CX
1008:1912  bf2c16           MOV DI,0x162c
1008:1915  8d4404           LEA AX,[SI + 0x4]
1008:1918  8cc2             MOV DX,ES
1008:191a  8946fc           MOV word ptr [BP + -0x4],AX
1008:191d  8eda             MOV DS,DX
1008:191f  8b46f4           MOV AX,word ptr [BP + -0xc]
1008:1922  8b56f6           MOV DX,word ptr [BP + -0xa]
1008:1925  052a00           ADD AX,0x2a
1008:1928  8946f8           MOV word ptr [BP + -0x8],AX
1008:192b  8b76fc           MOV SI,word ptr [BP + -0x4]
1008:192e  8ec2             MOV ES,DX
LAB_1008_1930:
1008:1930  394ef2           CMP word ptr [BP + -0xe],CX
1008:1933  7e21             JLE 0x1008:1956
1008:1935  8b5ef8           MOV BX,word ptr [BP + -0x8]
1008:1938  268a07           MOV AL,byte ptr ES:[BX]
1008:193b  8804             MOV byte ptr [SI],AL
1008:193d  8b5ef8           MOV BX,word ptr [BP + -0x8]
1008:1940  4b               DEC BX
1008:1941  268a07           MOV AL,byte ptr ES:[BX]
1008:1944  884401           MOV byte ptr [SI + 0x1],AL
1008:1947  8b5ef8           MOV BX,word ptr [BP + -0x8]
1008:194a  83eb02           SUB BX,0x2
1008:194d  268a07           MOV AL,byte ptr ES:[BX]
1008:1950  884402           MOV byte ptr [SI + 0x2],AL
1008:1953  eb09             JMP 0x1008:195e
LAB_1008_1956:
1008:1956  880c             MOV byte ptr [SI],CL
1008:1958  884c01           MOV byte ptr [SI + 0x1],CL
1008:195b  884c02           MOV byte ptr [SI + 0x2],CL
LAB_1008_195e:
1008:195e  8a04             MOV AL,byte ptr [SI]
1008:1960  368805           MOV byte ptr SS:[DI],AL
1008:1963  8a4401           MOV AL,byte ptr [SI + 0x1]
1008:1966  36884501         MOV byte ptr SS:[DI + 0x1],AL
1008:196a  8a4402           MOV AL,byte ptr [SI + 0x2]
1008:196d  36884502         MOV byte ptr SS:[DI + 0x2],AL
1008:1971  32c0             XOR AL,AL
1008:1973  884403           MOV byte ptr [SI + 0x3],AL
1008:1976  36884503         MOV byte ptr SS:[DI + 0x3],AL
1008:197a  83c604           ADD SI,0x4
1008:197d  8346f804         ADD word ptr [BP + -0x8],0x4
1008:1981  41               INC CX
1008:1982  83c704           ADD DI,0x4
1008:1985  81ff2c1a         CMP DI,0x1a2c
1008:1989  72a5             JC 0x1008:1930
1008:198b  16               PUSH SS
1008:198c  1f               POP DS
1008:198d  8b4eee           MOV CX,word ptr [BP + -0x12]
1008:1990  8bc1             MOV AX,CX
1008:1992  050400           ADD AX,0x4
1008:1995  8b56f0           MOV DX,word ptr [BP + -0x10]
1008:1998  8bf8             MOV DI,AX
1008:199a  8ec2             MOV ES,DX
1008:199c  be2c16           MOV SI,0x162c
LAB_1008_199f:
1008:199f  32c0             XOR AL,AL
1008:19a1  8804             MOV byte ptr [SI],AL
1008:19a3  268805           MOV byte ptr ES:[DI],AL
1008:19a6  884401           MOV byte ptr [SI + 0x1],AL
1008:19a9  26884501         MOV byte ptr ES:[DI + 0x1],AL
1008:19ad  884402           MOV byte ptr [SI + 0x2],AL
1008:19b0  26884502         MOV byte ptr ES:[DI + 0x2],AL
1008:19b4  83c704           ADD DI,0x4
1008:19b7  83c604           ADD SI,0x4
1008:19ba  81fe3016         CMP SI,0x1630
1008:19be  72df             JC 0x1008:199f
1008:19c0  8bc1             MOV AX,CX
1008:19c2  05dc03           ADD AX,0x3dc
1008:19c5  8b56f0           MOV DX,word ptr [BP + -0x10]
1008:19c8  8bf8             MOV DI,AX
1008:19ca  8ec2             MOV ES,DX
1008:19cc  be041a           MOV SI,0x1a04
LAB_1008_19cf:
1008:19cf  32c0             XOR AL,AL
1008:19d1  8804             MOV byte ptr [SI],AL
1008:19d3  268805           MOV byte ptr ES:[DI],AL
1008:19d6  884401           MOV byte ptr [SI + 0x1],AL
1008:19d9  26884501         MOV byte ptr ES:[DI + 0x1],AL
1008:19dd  884402           MOV byte ptr [SI + 0x2],AL
1008:19e0  26884502         MOV byte ptr ES:[DI + 0x2],AL
1008:19e4  83c704           ADD DI,0x4
1008:19e7  83c604           ADD SI,0x4
1008:19ea  81fe2c1a         CMP SI,0x1a2c
1008:19ee  72df             JC 0x1008:19cf
1008:19f0  8b7eea           MOV DI,word ptr [BP + -0x16]
1008:19f3  66ff76ee         PUSH dword ptr [BP + -0x12]
1008:19f7  9ae000f012       CALLF 0x12f0:00e0
1008:19fc  8bf0             MOV SI,AX
1008:19fe  ff76ec           PUSH word ptr [BP + -0x14]
1008:1a01  9a2800f012       CALLF 0x12f0:0028
1008:1a06  ff76ec           PUSH word ptr [BP + -0x14]
1008:1a09  9a4c00f012       CALLF 0x12f0:004c
1008:1a0e  57               PUSH DI
1008:1a0f  9a1400f012       CALLF 0x12f0:0014
1008:1a14  57               PUSH DI
1008:1a15  9a0c00f012       CALLF 0x12f0:000c
1008:1a1a  8bc6             MOV AX,SI
1008:1a1c  5e               POP SI
1008:1a1d  5f               POP DI
1008:1a1e  c9               LEAVE
1008:1a1f  cb               RETF

; ==== app_InitInstance ====
1008:1a20  c82c0000         ENTER 0x2c,0x0
1008:1a24  57               PUSH DI
1008:1a25  56               PUSH SI
1008:1a26  666a05           PUSH 0x5
1008:1a29  66680000e803     PUSH 0x3e80000
1008:1a2f  6a00             PUSH 0x0
1008:1a31  9af800f012       CALLF 0x12f0:00f8
1008:1a36  a32a16           MOV [0x162a],AX
1008:1a39  0bc0             OR AX,AX
1008:1a3b  751b             JNZ 0x1008:1a58
1008:1a3d  ff362000         PUSH word ptr [0x20]
1008:1a41  680810           PUSH 0x1008
1008:1a44  685c39           PUSH 0x395c
1008:1a47  680810           PUSH 0x1008
1008:1a4a  680636           PUSH 0x3606
1008:1a4d  6a10             PUSH 0x10
1008:1a4f  9aec00f012       CALLF 0x12f0:00ec
1008:1a54  e9c303           JMP 0x1008:1e1a
LAB_1008_1a58:
1008:1a58  8b7606           MOV SI,word ptr [BP + 0x6]
1008:1a5b  6a00             PUSH 0x0
1008:1a5d  50               PUSH AX
1008:1a5e  9afc00f012       CALLF 0x12f0:00fc
1008:1a63  c7062a160000     MOV word ptr [0x162a],0x0
1008:1a69  666855010000     PUSH 0x155
1008:1a6f  9a26180810       CALLF 0x1008:1826
1008:1a74  83c404           ADD SP,0x4
1008:1a77  a32e1a           MOV [0x1a2e],AX
1008:1a7a  c7062a000100     MOV word ptr [0x2a],0x1
1008:1a80  56               PUSH SI
1008:1a81  9a3801f012       CALLF 0x12f0:0138
1008:1a86  8bf8             MOV DI,AX
1008:1a88  a12e1a           MOV AX,[0x1a2e]
1008:1a8b  8946fe           MOV word ptr [BP + -0x2],AX
1008:1a8e  833e2a0000       CMP word ptr [0x2a],0x0
1008:1a93  741f             JZ 0x1008:1ab4
1008:1a95  57               PUSH DI
1008:1a96  50               PUSH AX
1008:1a97  6a00             PUSH 0x0
1008:1a99  9abc01f012       CALLF 0x12f0:01bc
1008:1a9e  57               PUSH DI
1008:1a9f  9ac001f012       CALLF 0x12f0:01c0
1008:1aa4  66681500ffff     PUSH 0xffff0015
1008:1aaa  666a00           PUSH 0x0
1008:1aad  6a00             PUSH 0x0
1008:1aaf  9a9001f012       CALLF 0x12f0:0190
LAB_1008_1ab4:
1008:1ab4  56               PUSH SI
1008:1ab5  57               PUSH DI
1008:1ab6  9a3c01f012       CALLF 0x12f0:013c
1008:1abb  ff362c1a         PUSH word ptr [0x1a2c]
1008:1abf  666a7d           PUSH 0x7d
1008:1ac2  56               PUSH SI
1008:1ac3  680810           PUSH 0x1008
1008:1ac6  689417           PUSH 0x1794
1008:1ac9  9a6c01f012       CALLF 0x12f0:016c
1008:1ace  a32800           MOV [0x28],AX
1008:1ad1  6a00             PUSH 0x0
1008:1ad3  9a3801f012       CALLF 0x12f0:0138
1008:1ad8  8bf8             MOV DI,AX
1008:1ada  8d46ee           LEA AX,[BP + -0x12]
1008:1add  16               PUSH SS
1008:1ade  50               PUSH AX
1008:1adf  666a00           PUSH 0x0
1008:1ae2  ff361200         PUSH word ptr [0x12]
1008:1ae6  ff361000         PUSH word ptr [0x10]
1008:1aea  9a4401f012       CALLF 0x12f0:0144
1008:1aef  57               PUSH DI
1008:1af0  8d46ee           LEA AX,[BP + -0x12]
1008:1af3  16               PUSH SS
1008:1af4  50               PUSH AX
1008:1af5  6a04             PUSH 0x4
1008:1af7  9acc00f012       CALLF 0x12f0:00cc
1008:1afc  50               PUSH AX
1008:1afd  9a6001f012       CALLF 0x12f0:0160
1008:1b02  6a00             PUSH 0x0
1008:1b04  57               PUSH DI
1008:1b05  9a3c01f012       CALLF 0x12f0:013c
1008:1b0a  ff362800         PUSH word ptr [0x28]
1008:1b0e  666a00           PUSH 0x0
1008:1b11  6a00             PUSH 0x0
1008:1b13  9aa001f012       CALLF 0x12f0:01a0
1008:1b18  ff362800         PUSH word ptr [0x28]
1008:1b1c  9a9c01f012       CALLF 0x12f0:019c
1008:1b21  66833e180000     CMP dword ptr [0x18],0x0
1008:1b27  0f85ef02         JNZ 0x1008:1e1a
1008:1b2b  684a01           PUSH 0x14a
1008:1b2e  9a76830010       CALLF 0x1000:8376
1008:1b33  83c402           ADD SP,0x2
1008:1b36  8956fe           MOV word ptr [BP + -0x2],DX
1008:1b39  0bd0             OR DX,AX
1008:1b3b  741b             JZ 0x1008:1b58
1008:1b3d  ff362c1a         PUSH word ptr [0x1a2c]
1008:1b41  56               PUSH SI
1008:1b42  ff362e1a         PUSH word ptr [0x1a2e]
1008:1b46  ff76fe           PUSH word ptr [BP + -0x2]
1008:1b49  50               PUSH AX
1008:1b4a  9a4e570810       CALLF 0x1008:574e
1008:1b4f  a31800           MOV [0x18],AX
1008:1b52  89161a00         MOV word ptr [0x1a],DX
1008:1b56  eb09             JMP 0x1008:1b61
LAB_1008_1b58:
1008:1b58  66c706180000000000 MOV dword ptr [0x18],0x0
LAB_1008_1b61:
1008:1b61  66833e180000     CMP dword ptr [0x18],0x0
1008:1b67  0f84af02         JZ 0x1008:1e1a
1008:1b6b  c41e1800         LES BX,[0x18]
1008:1b6f  6626837f0400     CMP dword ptr ES:[BX + 0x4],0x0
1008:1b75  0f84a102         JZ 0x1008:1e1a
1008:1b79  6626837f0800     CMP dword ptr ES:[BX + 0x8],0x0
1008:1b7f  0f849702         JZ 0x1008:1e1a
1008:1b83  6626837f0c00     CMP dword ptr ES:[BX + 0xc],0x0
1008:1b89  0f848d02         JZ 0x1008:1e1a
1008:1b8d  6626837f1000     CMP dword ptr ES:[BX + 0x10],0x0
1008:1b93  0f848302         JZ 0x1008:1e1a
1008:1b97  68e433           PUSH 0x33e4
1008:1b9a  9a76830010       CALLF 0x1000:8376
1008:1b9f  83c402           ADD SP,0x2
1008:1ba2  8956fe           MOV word ptr [BP + -0x2],DX
1008:1ba5  0bd0             OR DX,AX
1008:1ba7  7421             JZ 0x1008:1bca
1008:1ba9  56               PUSH SI
1008:1baa  ff362c1a         PUSH word ptr [0x1a2c]
1008:1bae  ff362e1a         PUSH word ptr [0x1a2e]
1008:1bb2  66ff361800       PUSH dword ptr [0x18]
1008:1bb7  ff76fe           PUSH word ptr [BP + -0x2]
1008:1bba  50               PUSH AX
1008:1bbb  9ace5f0810       CALLF 0x1008:5fce
1008:1bc0  a31c00           MOV [0x1c],AX
1008:1bc3  89161e00         MOV word ptr [0x1e],DX
1008:1bc7  eb0a             JMP 0x1008:1bd3
LAB_1008_1bca:
1008:1bca  66c7061c0000000000 MOV dword ptr [0x1c],0x0
LAB_1008_1bd3:
1008:1bd3  66833e1c0000     CMP dword ptr [0x1c],0x0
1008:1bd9  0f843d02         JZ 0x1008:1e1a
1008:1bdd  66a11c00         MOV EAX,[0x1c]
1008:1be1  c41e1800         LES BX,[0x18]
1008:1be5  6626894714       MOV dword ptr ES:[BX + 0x14],EAX
1008:1bea  66a11800         MOV EAX,[0x18]
1008:1bee  c41e1c00         LES BX,[0x1c]
1008:1bf2  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1008:1bf7  a11400           MOV AX,[0x14]
1008:1bfa  c41e1c00         LES BX,[0x1c]
1008:1bfe  26894708         MOV word ptr ES:[BX + 0x8],AX
1008:1c02  a11600           MOV AX,[0x16]
1008:1c05  c41e1c00         LES BX,[0x1c]
1008:1c09  2689470a         MOV word ptr ES:[BX + 0xa],AX
1008:1c0d  a11200           MOV AX,[0x12]
1008:1c10  c41e1c00         LES BX,[0x1c]
1008:1c14  26894710         MOV word ptr ES:[BX + 0x10],AX
1008:1c18  a11000           MOV AX,[0x10]
1008:1c1b  c41e1c00         LES BX,[0x1c]
1008:1c1f  26894712         MOV word ptr ES:[BX + 0x12],AX
1008:1c23  c746d40020       MOV word ptr [BP + -0x2c],0x2000
1008:1c28  c746d62803       MOV word ptr [BP + -0x2a],0x328
1008:1c2d  c746d80810       MOV word ptr [BP + -0x28],0x1008
1008:1c32  33c0             XOR AX,AX
1008:1c34  8946da           MOV word ptr [BP + -0x26],AX
1008:1c37  8946dc           MOV word ptr [BP + -0x24],AX
1008:1c3a  8b0e2c1a         MOV CX,word ptr [0x1a2c]
1008:1c3e  894ede           MOV word ptr [BP + -0x22],CX
1008:1c41  33c9             XOR CX,CX
1008:1c43  894ee0           MOV word ptr [BP + -0x20],CX
1008:1c46  51               PUSH CX
1008:1c47  50               PUSH AX
1008:1c48  68007f           PUSH 0x7f00
1008:1c4b  9aac01f012       CALLF 0x12f0:01ac
1008:1c50  8946e2           MOV word ptr [BP + -0x1e],AX
1008:1c53  6a00             PUSH 0x0
1008:1c55  9acc00f012       CALLF 0x12f0:00cc
1008:1c5a  8946e4           MOV word ptr [BP + -0x1c],AX
1008:1c5d  66c746e67c000000 MOV dword ptr [BP + -0x1a],0x7c
1008:1c65  b86e38           MOV AX,0x386e
1008:1c68  b90810           MOV CX,0x1008
1008:1c6b  8946ea           MOV word ptr [BP + -0x16],AX
1008:1c6e  894eec           MOV word ptr [BP + -0x14],CX
1008:1c71  8d46d4           LEA AX,[BP + -0x2c]
1008:1c74  16               PUSH SS
1008:1c75  50               PUSH AX
1008:1c76  9a3001f012       CALLF 0x12f0:0130
1008:1c7b  0bc0             OR AX,AX
1008:1c7d  7434             JZ 0x1008:1cb3
1008:1c7f  680810           PUSH 0x1008
1008:1c82  686e38           PUSH 0x386e
1008:1c85  666a00           PUSH 0x0
1008:1c88  666800000080     PUSH 0x80000000
1008:1c8e  666a00           PUSH 0x0
1008:1c91  6a10             PUSH 0x10
1008:1c93  9ab801f012       CALLF 0x12f0:01b8
1008:1c98  50               PUSH AX
1008:1c99  6a0f             PUSH 0xf
1008:1c9b  9ab801f012       CALLF 0x12f0:01b8
1008:1ca0  50               PUSH AX
1008:1ca1  56               PUSH SI
1008:1ca2  6a00             PUSH 0x0
1008:1ca4  ff362c1a         PUSH word ptr [0x1a2c]
1008:1ca8  666a00           PUSH 0x0
1008:1cab  9a2001f012       CALLF 0x12f0:0120
1008:1cb0  a32200           MOV [0x22],AX
LAB_1008_1cb3:
1008:1cb3  a12200           MOV AX,[0x22]
1008:1cb6  c41e1c00         LES BX,[0x1c]
1008:1cba  26894716         MOV word ptr ES:[BX + 0x16],AX
1008:1cbe  680810           PUSH 0x1008
1008:1cc1  68f238           PUSH 0x38f2
1008:1cc4  680810           PUSH 0x1008
1008:1cc7  68ea38           PUSH 0x38ea
1008:1cca  680810           PUSH 0x1008
1008:1ccd  689a39           PUSH 0x399a
1008:1cd0  8d46f6           LEA AX,[BP + -0xa]
1008:1cd3  16               PUSH SS
1008:1cd4  50               PUSH AX
1008:1cd5  6a05             PUSH 0x5
1008:1cd7  680810           PUSH 0x1008
1008:1cda  68e038           PUSH 0x38e0
1008:1cdd  9a7000f012       CALLF 0x12f0:0070
1008:1ce2  8d46f6           LEA AX,[BP + -0xa]
1008:1ce5  16               PUSH SS
1008:1ce6  50               PUSH AX
1008:1ce7  9abe060010       CALLF 0x1000:06be
1008:1cec  83c404           ADD SP,0x4
1008:1cef  a3321a           MOV [0x1a32],AX
1008:1cf2  ff362200         PUSH word ptr [0x22]
1008:1cf6  9aa801f012       CALLF 0x12f0:01a8
1008:1cfb  a32600           MOV [0x26],AX
1008:1cfe  a1321a           MOV AX,[0x1a32]
1008:1d01  40               INC AX
1008:1d02  40               INC AX
1008:1d03  7439             JZ 0x1008:1d3e
1008:1d05  48               DEC AX
1008:1d06  7460             JZ 0x1008:1d68
1008:1d08  ff362600         PUSH word ptr [0x26]
1008:1d0c  666808006f00     PUSH 0x6f0008
1008:1d12  9aa401f012       CALLF 0x12f0:01a4
1008:1d17  ff362600         PUSH word ptr [0x26]
1008:1d1b  666800006e00     PUSH 0x6e0000
1008:1d21  9aa401f012       CALLF 0x12f0:01a4
1008:1d26  ff362600         PUSH word ptr [0x26]
1008:1d2a  666800006d00     PUSH 0x6d0000
1008:1d30  9aa401f012       CALLF 0x12f0:01a4
1008:1d35  c706321a0000     MOV word ptr [0x1a32],0x0
1008:1d3b  eb58             JMP 0x1008:1d95
LAB_1008_1d3e:
1008:1d3e  ff362600         PUSH word ptr [0x26]
1008:1d42  666800006f00     PUSH 0x6f0000
1008:1d48  9aa401f012       CALLF 0x12f0:01a4
1008:1d4d  ff362600         PUSH word ptr [0x26]
1008:1d51  666800006e00     PUSH 0x6e0000
1008:1d57  9aa401f012       CALLF 0x12f0:01a4
1008:1d5c  ff362600         PUSH word ptr [0x26]
1008:1d60  666808006d00     PUSH 0x6d0008
1008:1d66  eb28             JMP 0x1008:1d90
LAB_1008_1d68:
1008:1d68  ff362600         PUSH word ptr [0x26]
1008:1d6c  666800006f00     PUSH 0x6f0000
1008:1d72  9aa401f012       CALLF 0x12f0:01a4
1008:1d77  ff362600         PUSH word ptr [0x26]
1008:1d7b  666808006e00     PUSH 0x6e0008
1008:1d81  9aa401f012       CALLF 0x12f0:01a4
1008:1d86  ff362600         PUSH word ptr [0x26]
1008:1d8a  666800006d00     PUSH 0x6d0000
LAB_1008_1d90:
1008:1d90  9aa401f012       CALLF 0x12f0:01a4
LAB_1008_1d95:
1008:1d95  a1321a           MOV AX,[0x1a32]
1008:1d98  c41e1800         LES BX,[0x18]
1008:1d9c  26894730         MOV word ptr ES:[BX + 0x30],AX
1008:1da0  680810           PUSH 0x1008
1008:1da3  68f238           PUSH 0x38f2
1008:1da6  680810           PUSH 0x1008
1008:1da9  68fa38           PUSH 0x38fa
1008:1dac  680810           PUSH 0x1008
1008:1daf  689c39           PUSH 0x399c
1008:1db2  8d46f6           LEA AX,[BP + -0xa]
1008:1db5  16               PUSH SS
1008:1db6  50               PUSH AX
1008:1db7  6a05             PUSH 0x5
1008:1db9  680810           PUSH 0x1008
1008:1dbc  68e038           PUSH 0x38e0
1008:1dbf  9a7000f012       CALLF 0x12f0:0070
1008:1dc4  8d46f6           LEA AX,[BP + -0xa]
1008:1dc7  16               PUSH SS
1008:1dc8  50               PUSH AX
1008:1dc9  9abe060010       CALLF 0x1000:06be
1008:1dce  83c404           ADD SP,0x4
1008:1dd1  a3341a           MOV [0x1a34],AX
1008:1dd4  0bc0             OR AX,AX
1008:1dd6  740c             JZ 0x1008:1de4
1008:1dd8  ff362600         PUSH word ptr [0x26]
1008:1ddc  666808007000     PUSH 0x700008
1008:1de2  eb0a             JMP 0x1008:1dee
LAB_1008_1de4:
1008:1de4  ff362600         PUSH word ptr [0x26]
1008:1de8  666800007000     PUSH 0x700000
LAB_1008_1dee:
1008:1dee  9aa401f012       CALLF 0x12f0:01a4
1008:1df3  a1341a           MOV AX,[0x1a34]
1008:1df6  c41e1800         LES BX,[0x18]
1008:1dfa  26894732         MOV word ptr ES:[BX + 0x32],AX
1008:1dfe  833e760200       CMP word ptr [0x276],0x0
1008:1e03  750f             JNZ 0x1008:1e14
1008:1e05  56               PUSH SI
1008:1e06  666800000204     PUSH 0x4020000
1008:1e0c  666a00           PUSH 0x0
1008:1e0f  9a9001f012       CALLF 0x12f0:0190
LAB_1008_1e14:
1008:1e14  33c0             XOR AX,AX
1008:1e16  5e               POP SI
1008:1e17  5f               POP DI
1008:1e18  c9               LEAVE
1008:1e19  cb               RETF
LAB_1008_1e1a:
1008:1e1a  b8ffff           MOV AX,0xffff
1008:1e1d  5e               POP SI
1008:1e1e  5f               POP DI
1008:1e1f  c9               LEAVE
1008:1e20  cb               RETF

; ==== app_LocateGameFiles ====
1008:1e22  c8b20000         ENTER 0xb2,0x0
1008:1e26  57               PUSH DI
1008:1e27  56               PUSH SI
LAB_1008_1e28:
1008:1e28  66c746fa00000000 MOV dword ptr [BP + -0x6],0x0
1008:1e30  c746fe0200       MOV word ptr [BP + -0x2],0x2
LAB_1008_1e35:
1008:1e35  ff76fe           PUSH word ptr [BP + -0x2]
1008:1e38  9a7c00f012       CALLF 0x12f0:007c
1008:1e3d  8bf0             MOV SI,AX
1008:1e3f  83fe02           CMP SI,0x2
1008:1e42  7407             JZ 0x1008:1e4b
1008:1e44  83fe04           CMP SI,0x4
1008:1e47  0f85b200         JNZ 0x1008:1efd
LAB_1008_1e4b:
1008:1e4b  c746fa0100       MOV word ptr [BP + -0x6],0x1
1008:1e50  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:1e53  0441             ADD AL,0x41
1008:1e55  8846f0           MOV byte ptr [BP + -0x10],AL
1008:1e58  c646f100         MOV byte ptr [BP + -0xf],0x0
1008:1e5c  bb9e39           MOV BX,0x399e
1008:1e5f  b80810           MOV AX,0x1008
1008:1e62  8bfb             MOV DI,BX
1008:1e64  8d76f0           LEA SI,[BP + -0x10]
1008:1e67  8ec0             MOV ES,AX
1008:1e69  1e               PUSH DS
1008:1e6a  b9ffff           MOV CX,0xffff
1008:1e6d  33c0             XOR AX,AX
1008:1e6f  f2ae             SCASB.REPNE ES:DI
1008:1e71  f7d1             NOT CX
1008:1e73  2bf9             SUB DI,CX
1008:1e75  51               PUSH CX
1008:1e76  87fe             XCHG SI,DI
1008:1e78  1e               PUSH DS
1008:1e79  06               PUSH ES
1008:1e7a  1f               POP DS
1008:1e7b  07               POP ES
1008:1e7c  b9ffff           MOV CX,0xffff
1008:1e7f  f2ae             SCASB.REPNE ES:DI
1008:1e81  4f               DEC DI
1008:1e82  59               POP CX
1008:1e83  d1e9             SHR CX,0x1
1008:1e85  f3a5             MOVSW.REP ES:DI,SI
1008:1e87  13c9             ADC CX,CX
1008:1e89  f3a4             MOVSB.REP ES:DI,SI
1008:1e8b  1f               POP DS
1008:1e8c  8d7ef0           LEA DI,[BP + -0x10]
1008:1e8f  8db64eff         LEA SI,[BP + 0xff4e]
1008:1e93  8cd1             MOV CX,SS
1008:1e95  8ec1             MOV ES,CX
1008:1e97  1e               PUSH DS
1008:1e98  b9ffff           MOV CX,0xffff
1008:1e9b  f2ae             SCASB.REPNE ES:DI
1008:1e9d  f7d1             NOT CX
1008:1e9f  2bf9             SUB DI,CX
1008:1ea1  87fe             XCHG SI,DI
1008:1ea3  1e               PUSH DS
1008:1ea4  06               PUSH ES
1008:1ea5  1f               POP DS
1008:1ea6  07               POP ES
1008:1ea7  d1e9             SHR CX,0x1
1008:1ea9  f3a5             MOVSW.REP ES:DI,SI
1008:1eab  13c9             ADC CX,CX
1008:1ead  f3a4             MOVSB.REP ES:DI,SI
1008:1eaf  1f               POP DS
1008:1eb0  bba239           MOV BX,0x39a2
1008:1eb3  b80810           MOV AX,0x1008
1008:1eb6  8bfb             MOV DI,BX
1008:1eb8  8db64eff         LEA SI,[BP + 0xff4e]
1008:1ebc  8ec0             MOV ES,AX
1008:1ebe  1e               PUSH DS
1008:1ebf  b9ffff           MOV CX,0xffff
1008:1ec2  33c0             XOR AX,AX
1008:1ec4  f2ae             SCASB.REPNE ES:DI
1008:1ec6  f7d1             NOT CX
1008:1ec8  2bf9             SUB DI,CX
1008:1eca  51               PUSH CX
1008:1ecb  87fe             XCHG SI,DI
1008:1ecd  1e               PUSH DS
1008:1ece  06               PUSH ES
1008:1ecf  1f               POP DS
1008:1ed0  07               POP ES
1008:1ed1  b9ffff           MOV CX,0xffff
1008:1ed4  f2ae             SCASB.REPNE ES:DI
1008:1ed6  4f               DEC DI
1008:1ed7  59               POP CX
1008:1ed8  d1e9             SHR CX,0x1
1008:1eda  f3a5             MOVSW.REP ES:DI,SI
1008:1edc  13c9             ADC CX,CX
1008:1ede  f3a4             MOVSB.REP ES:DI,SI
1008:1ee0  1f               POP DS
1008:1ee1  8d46d2           LEA AX,[BP + -0x2e]
1008:1ee4  16               PUSH SS
1008:1ee5  50               PUSH AX
1008:1ee6  8d864eff         LEA AX,[BP + 0xff4e]
1008:1eea  16               PUSH SS
1008:1eeb  50               PUSH AX
1008:1eec  9a520e0010       CALLF 0x1000:0e52
1008:1ef1  83c408           ADD SP,0x8
1008:1ef4  0bc0             OR AX,AX
1008:1ef6  7505             JNZ 0x1008:1efd
1008:1ef8  c746fc0100       MOV word ptr [BP + -0x4],0x1
LAB_1008_1efd:
1008:1efd  ff46fe           INC word ptr [BP + -0x2]
1008:1f00  837efe1a         CMP word ptr [BP + -0x2],0x1a
1008:1f04  7d08             JGE 0x1008:1f0e
1008:1f06  837efc00         CMP word ptr [BP + -0x4],0x0
1008:1f0a  0f8427ff         JZ 0x1008:1e35
LAB_1008_1f0e:
1008:1f0e  837efa00         CMP word ptr [BP + -0x6],0x0
1008:1f12  0f84ea00         JZ 0x1008:2000
1008:1f16  837efc00         CMP word ptr [BP + -0x4],0x0
1008:1f1a  7528             JNZ 0x1008:1f44
1008:1f1c  ff362000         PUSH word ptr [0x20]
1008:1f20  68691b           PUSH 0x1b69
1008:1f23  66ff361800       PUSH dword ptr [0x18]
1008:1f28  9ace5b0810       CALLF 0x1008:5bce
1008:1f2d  52               PUSH DX
1008:1f2e  50               PUSH AX
1008:1f2f  680810           PUSH 0x1008
1008:1f32  680636           PUSH 0x3606
1008:1f35  680520           PUSH 0x2005
1008:1f38  9aec00f012       CALLF 0x12f0:00ec
1008:1f3d  3d0200           CMP AX,0x2
1008:1f40  0f84dd00         JZ 0x1008:2021
LAB_1008_1f44:
1008:1f44  837efc00         CMP word ptr [BP + -0x4],0x0
1008:1f48  0f84dcfe         JZ 0x1008:1e28
1008:1f4c  bfa615           MOV DI,0x15a6
1008:1f4f  8db64eff         LEA SI,[BP + 0xff4e]
1008:1f53  8cd9             MOV CX,DS
1008:1f55  8ec1             MOV ES,CX
1008:1f57  1e               PUSH DS
1008:1f58  b9ffff           MOV CX,0xffff
1008:1f5b  33c0             XOR AX,AX
1008:1f5d  f2ae             SCASB.REPNE ES:DI
1008:1f5f  f7d1             NOT CX
1008:1f61  2bf9             SUB DI,CX
1008:1f63  87fe             XCHG SI,DI
1008:1f65  1e               PUSH DS
1008:1f66  06               PUSH ES
1008:1f67  1f               POP DS
1008:1f68  07               POP ES
1008:1f69  d1e9             SHR CX,0x1
1008:1f6b  f3a5             MOVSW.REP ES:DI,SI
1008:1f6d  13c9             ADC CX,CX
1008:1f6f  f3a4             MOVSB.REP ES:DI,SI
1008:1f71  1f               POP DS
1008:1f72  bbac39           MOV BX,0x39ac
1008:1f75  b80810           MOV AX,0x1008
1008:1f78  8bfb             MOV DI,BX
1008:1f7a  8db64eff         LEA SI,[BP + 0xff4e]
1008:1f7e  8ec0             MOV ES,AX
1008:1f80  1e               PUSH DS
1008:1f81  b9ffff           MOV CX,0xffff
1008:1f84  33c0             XOR AX,AX
1008:1f86  f2ae             SCASB.REPNE ES:DI
1008:1f88  f7d1             NOT CX
1008:1f8a  2bf9             SUB DI,CX
1008:1f8c  51               PUSH CX
1008:1f8d  87fe             XCHG SI,DI
1008:1f8f  1e               PUSH DS
1008:1f90  06               PUSH ES
1008:1f91  1f               POP DS
1008:1f92  07               POP ES
1008:1f93  b9ffff           MOV CX,0xffff
1008:1f96  f2ae             SCASB.REPNE ES:DI
1008:1f98  4f               DEC DI
1008:1f99  59               POP CX
1008:1f9a  d1e9             SHR CX,0x1
1008:1f9c  f3a5             MOVSW.REP ES:DI,SI
1008:1f9e  13c9             ADC CX,CX
1008:1fa0  f3a4             MOVSB.REP ES:DI,SI
1008:1fa2  1f               POP DS
1008:1fa3  bbae39           MOV BX,0x39ae
1008:1fa6  b80810           MOV AX,0x1008
1008:1fa9  8bfb             MOV DI,BX
1008:1fab  8db64eff         LEA SI,[BP + 0xff4e]
1008:1faf  8ec0             MOV ES,AX
1008:1fb1  1e               PUSH DS
1008:1fb2  b9ffff           MOV CX,0xffff
1008:1fb5  33c0             XOR AX,AX
1008:1fb7  f2ae             SCASB.REPNE ES:DI
1008:1fb9  f7d1             NOT CX
1008:1fbb  2bf9             SUB DI,CX
1008:1fbd  51               PUSH CX
1008:1fbe  87fe             XCHG SI,DI
1008:1fc0  1e               PUSH DS
1008:1fc1  06               PUSH ES
1008:1fc2  1f               POP DS
1008:1fc3  07               POP ES
1008:1fc4  b9ffff           MOV CX,0xffff
1008:1fc7  f2ae             SCASB.REPNE ES:DI
1008:1fc9  4f               DEC DI
1008:1fca  59               POP CX
1008:1fcb  d1e9             SHR CX,0x1
1008:1fcd  f3a5             MOVSW.REP ES:DI,SI
1008:1fcf  13c9             ADC CX,CX
1008:1fd1  f3a4             MOVSB.REP ES:DI,SI
1008:1fd3  1f               POP DS
1008:1fd4  8d864eff         LEA AX,[BP + 0xff4e]
1008:1fd8  16               PUSH SS
1008:1fd9  50               PUSH AX
1008:1fda  c41e1800         LES BX,[0x18]
1008:1fde  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1008:1fe3  9aa2d00810       CALLF 0x1008:d0a2
1008:1fe8  0bc0             OR AX,AX
1008:1fea  7560             JNZ 0x1008:204c
1008:1fec  ff362000         PUSH word ptr [0x20]
1008:1ff0  680810           PUSH 0x1008
1008:1ff3  68b839           PUSH 0x39b8
1008:1ff6  680810           PUSH 0x1008
1008:1ff9  680636           PUSH 0x3606
1008:1ffc  50               PUSH AX
1008:1ffd  eb1d             JMP 0x1008:201c
LAB_1008_2000:
1008:2000  ff362000         PUSH word ptr [0x20]
1008:2004  68681b           PUSH 0x1b68
1008:2007  66ff361800       PUSH dword ptr [0x18]
1008:200c  9ace5b0810       CALLF 0x1008:5bce
1008:2011  52               PUSH DX
1008:2012  50               PUSH AX
1008:2013  680810           PUSH 0x1008
1008:2016  680636           PUSH 0x3606
1008:2019  680020           PUSH 0x2000
LAB_1008_201c:
1008:201c  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_2021:
1008:2021  833e220000       CMP word ptr [0x22],0x0
1008:2026  7416             JZ 0x1008:203e
1008:2028  ff362200         PUSH word ptr [0x22]
1008:202c  9a2c01f012       CALLF 0x12f0:012c
1008:2031  33c0             XOR AX,AX
1008:2033  a32200           MOV [0x22],AX
1008:2036  c41e1c00         LES BX,[0x1c]
1008:203a  26894716         MOV word ptr ES:[BX + 0x16],AX
LAB_1008_203e:
1008:203e  ff362000         PUSH word ptr [0x20]
1008:2042  9a2c01f012       CALLF 0x12f0:012c
1008:2047  5e               POP SI
1008:2048  5f               POP DI
1008:2049  c9               LEAVE
1008:204a  cb               RETF
LAB_1008_204c:
1008:204c  bbf839           MOV BX,0x39f8
1008:204f  b80810           MOV AX,0x1008
1008:2052  8bfb             MOV DI,BX
1008:2054  8db64eff         LEA SI,[BP + 0xff4e]
1008:2058  8ec0             MOV ES,AX
1008:205a  1e               PUSH DS
1008:205b  b9ffff           MOV CX,0xffff
1008:205e  33c0             XOR AX,AX
1008:2060  f2ae             SCASB.REPNE ES:DI
1008:2062  f7d1             NOT CX
1008:2064  2bf9             SUB DI,CX
1008:2066  87fe             XCHG SI,DI
1008:2068  1e               PUSH DS
1008:2069  06               PUSH ES
1008:206a  1f               POP DS
1008:206b  07               POP ES
1008:206c  d1e9             SHR CX,0x1
1008:206e  f3a5             MOVSW.REP ES:DI,SI
1008:2070  13c9             ADC CX,CX
1008:2072  f3a4             MOVSB.REP ES:DI,SI
1008:2074  1f               POP DS
1008:2075  8846f2           MOV byte ptr [BP + -0xe],AL
1008:2078  6a02             PUSH 0x2
1008:207a  c41e1800         LES BX,[0x18]
1008:207e  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1008:2083  9ab4231010       CALLF 0x1010:23b4
1008:2088  8d46f0           LEA AX,[BP + -0x10]
1008:208b  16               PUSH SS
1008:208c  50               PUSH AX
1008:208d  c41e1800         LES BX,[0x18]
1008:2091  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:2096  9a26321010       CALLF 0x1010:3226
1008:209b  8d864eff         LEA AX,[BP + 0xff4e]
1008:209f  16               PUSH SS
1008:20a0  50               PUSH AX
1008:20a1  c41e1800         LES BX,[0x18]
1008:20a5  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1008:20aa  9a849a1010       CALLF 0x1010:9a84
1008:20af  c706e6000100     MOV word ptr [0xe6],0x1
1008:20b5  5e               POP SI
1008:20b6  5f               POP DI
1008:20b7  c9               LEAVE
1008:20b8  cb               RETF

; ==== ?PATHDLG@@ZCHIIGJ@Z ====
1008:20ba  c8ea0000         ENTER 0xea,0x0
1008:20be  57               PUSH DI
1008:20bf  56               PUSH SI
1008:20c0  8b460c           MOV AX,word ptr [BP + 0xc]
1008:20c3  2d1001           SUB AX,0x110
1008:20c6  7408             JZ 0x1008:20d0
1008:20c8  48               DEC AX
1008:20c9  0f840b04         JZ 0x1008:24d8
1008:20cd  e99a0c           JMP 0x1008:2d6a
LAB_1008_20d0:
1008:20d0  8b460e           MOV AX,word ptr [BP + 0xe]
1008:20d3  a32400           MOV [0x24],AX
1008:20d6  32c9             XOR CL,CL
1008:20d8  880e461c         MOV byte ptr [0x1c46],CL
1008:20dc  880ec21b         MOV byte ptr [0x1bc2],CL
1008:20e0  880e3e1b         MOV byte ptr [0x1b3e],CL
1008:20e4  880eba1a         MOV byte ptr [0x1aba],CL
1008:20e8  880e361a         MOV byte ptr [0x1a36],CL
1008:20ec  884ef6           MOV byte ptr [BP + -0xa],CL
1008:20ef  880ed21d         MOV byte ptr [0x1dd2],CL
1008:20f3  880e4e1d         MOV byte ptr [0x1d4e],CL
1008:20f7  880eca1c         MOV byte ptr [0x1cca],CL
1008:20fb  680810           PUSH 0x1008
1008:20fe  68163a           PUSH 0x3a16
1008:2101  680810           PUSH 0x1008
1008:2104  68103a           PUSH 0x3a10
1008:2107  680810           PUSH 0x1008
1008:210a  68043a           PUSH 0x3a04
1008:210d  1e               PUSH DS
1008:210e  68361a           PUSH 0x1a36
1008:2111  688300           PUSH 0x83
1008:2114  680810           PUSH 0x1008
1008:2117  68e038           PUSH 0x38e0
1008:211a  9a7000f012       CALLF 0x12f0:0070
1008:211f  680810           PUSH 0x1008
1008:2122  68163a           PUSH 0x3a16
1008:2125  680810           PUSH 0x1008
1008:2128  681c3a           PUSH 0x3a1c
1008:212b  680810           PUSH 0x1008
1008:212e  68043a           PUSH 0x3a04
1008:2131  1e               PUSH DS
1008:2132  68ba1a           PUSH 0x1aba
1008:2135  688300           PUSH 0x83
1008:2138  680810           PUSH 0x1008
1008:213b  68e038           PUSH 0x38e0
1008:213e  9a7000f012       CALLF 0x12f0:0070
1008:2143  680810           PUSH 0x1008
1008:2146  68163a           PUSH 0x3a16
1008:2149  680810           PUSH 0x1008
1008:214c  68203a           PUSH 0x3a20
1008:214f  680810           PUSH 0x1008
1008:2152  68043a           PUSH 0x3a04
1008:2155  1e               PUSH DS
1008:2156  683e1b           PUSH 0x1b3e
1008:2159  688300           PUSH 0x83
1008:215c  680810           PUSH 0x1008
1008:215f  68e038           PUSH 0x38e0
1008:2162  9a7000f012       CALLF 0x12f0:0070
1008:2167  680810           PUSH 0x1008
1008:216a  68163a           PUSH 0x3a16
1008:216d  680810           PUSH 0x1008
1008:2170  68263a           PUSH 0x3a26
1008:2173  680810           PUSH 0x1008
1008:2176  68043a           PUSH 0x3a04
1008:2179  1e               PUSH DS
1008:217a  68c21b           PUSH 0x1bc2
1008:217d  688300           PUSH 0x83
1008:2180  680810           PUSH 0x1008
1008:2183  68e038           PUSH 0x38e0
1008:2186  9a7000f012       CALLF 0x12f0:0070
1008:218b  680810           PUSH 0x1008
1008:218e  68163a           PUSH 0x3a16
1008:2191  680810           PUSH 0x1008
1008:2194  682c3a           PUSH 0x3a2c
1008:2197  680810           PUSH 0x1008
1008:219a  68043a           PUSH 0x3a04
1008:219d  1e               PUSH DS
1008:219e  68461c           PUSH 0x1c46
1008:21a1  688300           PUSH 0x83
1008:21a4  680810           PUSH 0x1008
1008:21a7  68e038           PUSH 0x38e0
1008:21aa  9a7000f012       CALLF 0x12f0:0070
1008:21af  680810           PUSH 0x1008
1008:21b2  68163a           PUSH 0x3a16
1008:21b5  680810           PUSH 0x1008
1008:21b8  68303a           PUSH 0x3a30
1008:21bb  680810           PUSH 0x1008
1008:21be  68043a           PUSH 0x3a04
1008:21c1  1e               PUSH DS
1008:21c2  68ca1c           PUSH 0x1cca
1008:21c5  688300           PUSH 0x83
1008:21c8  680810           PUSH 0x1008
1008:21cb  68e038           PUSH 0x38e0
1008:21ce  9a7000f012       CALLF 0x12f0:0070
1008:21d3  680810           PUSH 0x1008
1008:21d6  68163a           PUSH 0x3a16
1008:21d9  680810           PUSH 0x1008
1008:21dc  68383a           PUSH 0x3a38
1008:21df  680810           PUSH 0x1008
1008:21e2  68043a           PUSH 0x3a04
1008:21e5  1e               PUSH DS
1008:21e6  684e1d           PUSH 0x1d4e
1008:21e9  688300           PUSH 0x83
1008:21ec  680810           PUSH 0x1008
1008:21ef  68e038           PUSH 0x38e0
1008:21f2  9a7000f012       CALLF 0x12f0:0070
1008:21f7  680810           PUSH 0x1008
1008:21fa  68163a           PUSH 0x3a16
1008:21fd  680810           PUSH 0x1008
1008:2200  68443a           PUSH 0x3a44
1008:2203  680810           PUSH 0x1008
1008:2206  68043a           PUSH 0x3a04
1008:2209  1e               PUSH DS
1008:220a  68d21d           PUSH 0x1dd2
1008:220d  688300           PUSH 0x83
1008:2210  680810           PUSH 0x1008
1008:2213  68e038           PUSH 0x38e0
1008:2216  9a7000f012       CALLF 0x12f0:0070
1008:221b  680810           PUSH 0x1008
1008:221e  68163a           PUSH 0x3a16
1008:2221  680810           PUSH 0x1008
1008:2224  684e3a           PUSH 0x3a4e
1008:2227  680810           PUSH 0x1008
1008:222a  689c39           PUSH 0x399c
1008:222d  8d46f6           LEA AX,[BP + -0xa]
1008:2230  16               PUSH SS
1008:2231  50               PUSH AX
1008:2232  688300           PUSH 0x83
1008:2235  680810           PUSH 0x1008
1008:2238  68e038           PUSH 0x38e0
1008:223b  9a7000f012       CALLF 0x12f0:0070
1008:2240  ff760e           PUSH word ptr [BP + 0xe]
1008:2243  68ed03           PUSH 0x3ed
1008:2246  9a7001f012       CALLF 0x12f0:0170
1008:224b  50               PUSH AX
1008:224c  1e               PUSH DS
1008:224d  68361a           PUSH 0x1a36
1008:2250  9a1401f012       CALLF 0x12f0:0114
1008:2255  ff760e           PUSH word ptr [BP + 0xe]
1008:2258  68ef03           PUSH 0x3ef
1008:225b  9a7001f012       CALLF 0x12f0:0170
1008:2260  50               PUSH AX
1008:2261  1e               PUSH DS
1008:2262  68ba1a           PUSH 0x1aba
1008:2265  9a1401f012       CALLF 0x12f0:0114
1008:226a  ff760e           PUSH word ptr [BP + 0xe]
1008:226d  68f103           PUSH 0x3f1
1008:2270  9a7001f012       CALLF 0x12f0:0170
1008:2275  50               PUSH AX
1008:2276  1e               PUSH DS
1008:2277  683e1b           PUSH 0x1b3e
1008:227a  9a1401f012       CALLF 0x12f0:0114
1008:227f  ff760e           PUSH word ptr [BP + 0xe]
1008:2282  68f303           PUSH 0x3f3
1008:2285  9a7001f012       CALLF 0x12f0:0170
1008:228a  50               PUSH AX
1008:228b  1e               PUSH DS
1008:228c  68c21b           PUSH 0x1bc2
1008:228f  9a1401f012       CALLF 0x12f0:0114
1008:2294  ff760e           PUSH word ptr [BP + 0xe]
1008:2297  68f503           PUSH 0x3f5
1008:229a  9a7001f012       CALLF 0x12f0:0170
1008:229f  50               PUSH AX
1008:22a0  1e               PUSH DS
1008:22a1  68461c           PUSH 0x1c46
1008:22a4  9a1401f012       CALLF 0x12f0:0114
1008:22a9  ff760e           PUSH word ptr [BP + 0xe]
1008:22ac  68fd03           PUSH 0x3fd
1008:22af  9a7001f012       CALLF 0x12f0:0170
1008:22b4  50               PUSH AX
1008:22b5  1e               PUSH DS
1008:22b6  68ca1c           PUSH 0x1cca
1008:22b9  9a1401f012       CALLF 0x12f0:0114
1008:22be  ff760e           PUSH word ptr [BP + 0xe]
1008:22c1  680004           PUSH 0x400
1008:22c4  9a7001f012       CALLF 0x12f0:0170
1008:22c9  50               PUSH AX
1008:22ca  1e               PUSH DS
1008:22cb  684e1d           PUSH 0x1d4e
1008:22ce  9a1401f012       CALLF 0x12f0:0114
1008:22d3  ff760e           PUSH word ptr [BP + 0xe]
1008:22d6  680304           PUSH 0x403
1008:22d9  9a7001f012       CALLF 0x12f0:0170
1008:22de  50               PUSH AX
1008:22df  1e               PUSH DS
1008:22e0  68d21d           PUSH 0x1dd2
1008:22e3  9a1401f012       CALLF 0x12f0:0114
1008:22e8  8d46f6           LEA AX,[BP + -0xa]
1008:22eb  16               PUSH SS
1008:22ec  50               PUSH AX
1008:22ed  9abe060010       CALLF 0x1000:06be
1008:22f2  83c404           ADD SP,0x4
1008:22f5  a3ea00           MOV [0xea],AX
1008:22f8  ff760e           PUSH word ptr [BP + 0xe]
1008:22fb  68fc03           PUSH 0x3fc
1008:22fe  50               PUSH AX
1008:22ff  9a7801f012       CALLF 0x12f0:0178
1008:2304  a0361a           MOV AL,[0x1a36]
1008:2307  98               CBW
1008:2308  2d4000           SUB AX,0x40
1008:230b  50               PUSH AX
1008:230c  9ac20b0010       CALLF 0x1000:0bc2
1008:2311  83c402           ADD SP,0x2
1008:2314  bf361a           MOV DI,0x1a36
1008:2317  8db616ff         LEA SI,[BP + 0xff16]
1008:231b  8cd9             MOV CX,DS
1008:231d  8ec1             MOV ES,CX
1008:231f  1e               PUSH DS
1008:2320  b9ffff           MOV CX,0xffff
1008:2323  33c0             XOR AX,AX
1008:2325  f2ae             SCASB.REPNE ES:DI
1008:2327  f7d1             NOT CX
1008:2329  2bf9             SUB DI,CX
1008:232b  87fe             XCHG SI,DI
1008:232d  1e               PUSH DS
1008:232e  06               PUSH ES
1008:232f  1f               POP DS
1008:2330  07               POP ES
1008:2331  d1e9             SHR CX,0x1
1008:2333  f3a5             MOVSW.REP ES:DI,SI
1008:2335  13c9             ADC CX,CX
1008:2337  f3a4             MOVSB.REP ES:DI,SI
1008:2339  1f               POP DS
1008:233a  6a5c             PUSH 0x5c
1008:233c  8d8616ff         LEA AX,[BP + 0xff16]
1008:2340  16               PUSH SS
1008:2341  50               PUSH AX
1008:2342  9a00090010       CALLF 0x1000:0900
1008:2347  83c406           ADD SP,0x6
1008:234a  8bd8             MOV BX,AX
1008:234c  8ec2             MOV ES,DX
1008:234e  26c60700         MOV byte ptr ES:[BX],0x0
1008:2352  8d8616ff         LEA AX,[BP + 0xff16]
1008:2356  16               PUSH SS
1008:2357  50               PUSH AX
1008:2358  9a320b0010       CALLF 0x1000:0b32
1008:235d  83c404           ADD SP,0x4
1008:2360  833eea0000       CMP word ptr [0xea],0x0
1008:2365  0f84b500         JZ 0x1008:241e
1008:2369  ff760e           PUSH word ptr [BP + 0xe]
1008:236c  68f503           PUSH 0x3f5
1008:236f  9a7001f012       CALLF 0x12f0:0170
1008:2374  50               PUSH AX
1008:2375  6a01             PUSH 0x1
1008:2377  9a1001f012       CALLF 0x12f0:0110
1008:237c  ff760e           PUSH word ptr [BP + 0xe]
1008:237f  68fb03           PUSH 0x3fb
1008:2382  9a7001f012       CALLF 0x12f0:0170
1008:2387  50               PUSH AX
1008:2388  6a01             PUSH 0x1
1008:238a  9a1001f012       CALLF 0x12f0:0110
1008:238f  ff760e           PUSH word ptr [BP + 0xe]
1008:2392  68f603           PUSH 0x3f6
1008:2395  9a7001f012       CALLF 0x12f0:0170
1008:239a  50               PUSH AX
1008:239b  6a01             PUSH 0x1
1008:239d  9a1001f012       CALLF 0x12f0:0110
1008:23a2  ff760e           PUSH word ptr [BP + 0xe]
1008:23a5  68fd03           PUSH 0x3fd
1008:23a8  9a7001f012       CALLF 0x12f0:0170
1008:23ad  50               PUSH AX
1008:23ae  6a01             PUSH 0x1
1008:23b0  9a1001f012       CALLF 0x12f0:0110
1008:23b5  ff760e           PUSH word ptr [BP + 0xe]
1008:23b8  68ff03           PUSH 0x3ff
1008:23bb  9a7001f012       CALLF 0x12f0:0170
1008:23c0  50               PUSH AX
1008:23c1  6a01             PUSH 0x1
1008:23c3  9a1001f012       CALLF 0x12f0:0110
1008:23c8  ff760e           PUSH word ptr [BP + 0xe]
1008:23cb  68fe03           PUSH 0x3fe
1008:23ce  9a7001f012       CALLF 0x12f0:0170
1008:23d3  50               PUSH AX
1008:23d4  6a01             PUSH 0x1
1008:23d6  9a1001f012       CALLF 0x12f0:0110
1008:23db  ff760e           PUSH word ptr [BP + 0xe]
1008:23de  680004           PUSH 0x400
1008:23e1  9a7001f012       CALLF 0x12f0:0170
1008:23e6  50               PUSH AX
1008:23e7  6a01             PUSH 0x1
1008:23e9  9a1001f012       CALLF 0x12f0:0110
1008:23ee  ff760e           PUSH word ptr [BP + 0xe]
1008:23f1  680104           PUSH 0x401
1008:23f4  9a7001f012       CALLF 0x12f0:0170
1008:23f9  50               PUSH AX
1008:23fa  6a01             PUSH 0x1
1008:23fc  9a1001f012       CALLF 0x12f0:0110
1008:2401  ff760e           PUSH word ptr [BP + 0xe]
1008:2404  680204           PUSH 0x402
1008:2407  9a7001f012       CALLF 0x12f0:0170
1008:240c  50               PUSH AX
1008:240d  6a01             PUSH 0x1
1008:240f  9a1001f012       CALLF 0x12f0:0110
1008:2414  c706ea000100     MOV word ptr [0xea],0x1
1008:241a  e9b200           JMP 0x1008:24cf
LAB_1008_241e:
1008:241e  ff760e           PUSH word ptr [BP + 0xe]
1008:2421  68f503           PUSH 0x3f5
1008:2424  9a7001f012       CALLF 0x12f0:0170
1008:2429  50               PUSH AX
1008:242a  6a00             PUSH 0x0
1008:242c  9a1001f012       CALLF 0x12f0:0110
1008:2431  ff760e           PUSH word ptr [BP + 0xe]
1008:2434  68fb03           PUSH 0x3fb
1008:2437  9a7001f012       CALLF 0x12f0:0170
1008:243c  50               PUSH AX
1008:243d  6a00             PUSH 0x0
1008:243f  9a1001f012       CALLF 0x12f0:0110
1008:2444  ff760e           PUSH word ptr [BP + 0xe]
1008:2447  68f603           PUSH 0x3f6
1008:244a  9a7001f012       CALLF 0x12f0:0170
1008:244f  50               PUSH AX
1008:2450  6a00             PUSH 0x0
1008:2452  9a1001f012       CALLF 0x12f0:0110
1008:2457  ff760e           PUSH word ptr [BP + 0xe]
1008:245a  68fd03           PUSH 0x3fd
1008:245d  9a7001f012       CALLF 0x12f0:0170
1008:2462  50               PUSH AX
1008:2463  6a00             PUSH 0x0
1008:2465  9a1001f012       CALLF 0x12f0:0110
1008:246a  ff760e           PUSH word ptr [BP + 0xe]
1008:246d  68ff03           PUSH 0x3ff
1008:2470  9a7001f012       CALLF 0x12f0:0170
1008:2475  50               PUSH AX
1008:2476  6a00             PUSH 0x0
1008:2478  9a1001f012       CALLF 0x12f0:0110
1008:247d  ff760e           PUSH word ptr [BP + 0xe]
1008:2480  68fe03           PUSH 0x3fe
1008:2483  9a7001f012       CALLF 0x12f0:0170
1008:2488  50               PUSH AX
1008:2489  6a00             PUSH 0x0
1008:248b  9a1001f012       CALLF 0x12f0:0110
1008:2490  ff760e           PUSH word ptr [BP + 0xe]
1008:2493  680004           PUSH 0x400
1008:2496  9a7001f012       CALLF 0x12f0:0170
1008:249b  50               PUSH AX
1008:249c  6a00             PUSH 0x0
1008:249e  9a1001f012       CALLF 0x12f0:0110
1008:24a3  ff760e           PUSH word ptr [BP + 0xe]
1008:24a6  680104           PUSH 0x401
1008:24a9  9a7001f012       CALLF 0x12f0:0170
1008:24ae  50               PUSH AX
1008:24af  6a00             PUSH 0x0
1008:24b1  9a1001f012       CALLF 0x12f0:0110
1008:24b6  ff760e           PUSH word ptr [BP + 0xe]
1008:24b9  680204           PUSH 0x402
1008:24bc  9a7001f012       CALLF 0x12f0:0170
1008:24c1  50               PUSH AX
1008:24c2  6a00             PUSH 0x0
1008:24c4  9a1001f012       CALLF 0x12f0:0110
1008:24c9  c706ea000000     MOV word ptr [0xea],0x0
LAB_1008_24cf:
1008:24cf  b80100           MOV AX,0x1
1008:24d2  5e               POP SI
1008:24d3  5f               POP DI
1008:24d4  c9               LEAVE
1008:24d5  ca0a00           RETF 0xa
LAB_1008_24d8:
1008:24d8  8b460a           MOV AX,word ptr [BP + 0xa]
1008:24db  3dfa03           CMP AX,0x3fa
1008:24de  0f84e804         JZ 0x1008:29ca
1008:24e2  771c             JA 0x1008:2500
1008:24e4  48               DEC AX
1008:24e5  743d             JZ 0x1008:2524
1008:24e7  48               DEC AX
1008:24e8  0f846e03         JZ 0x1008:285a
1008:24ec  2df503           SUB AX,0x3f5
1008:24ef  0f847b03         JZ 0x1008:286e
1008:24f3  48               DEC AX
1008:24f4  0f84ea03         JZ 0x1008:28e2
1008:24f8  48               DEC AX
1008:24f9  0f845904         JZ 0x1008:2956
1008:24fd  e96408           JMP 0x1008:2d64
LAB_1008_2500:
1008:2500  2dfb03           SUB AX,0x3fb
1008:2503  0f843705         JZ 0x1008:2a3e
1008:2507  48               DEC AX
1008:2508  0f84a605         JZ 0x1008:2ab2
1008:250c  2d0300           SUB AX,0x3
1008:250f  0f84f506         JZ 0x1008:2c08
1008:2513  48               DEC AX
1008:2514  48               DEC AX
1008:2515  0f846307         JZ 0x1008:2c7c
1008:2519  2d0300           SUB AX,0x3
1008:251c  0f84d007         JZ 0x1008:2cf0
1008:2520  e94108           JMP 0x1008:2d64
LAB_1008_2524:
1008:2524  833eea0000       CMP word ptr [0xea],0x0
1008:2529  7405             JZ 0x1008:2530
1008:252b  6a01             PUSH 0x1
1008:252d  eb03             JMP 0x1008:2532
LAB_1008_2530:
1008:2530  6a00             PUSH 0x0
LAB_1008_2532:
1008:2532  c41e1800         LES BX,[0x18]
1008:2536  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1008:253b  9ab4231010       CALLF 0x1010:23b4
1008:2540  1e               PUSH DS
1008:2541  68361a           PUSH 0x1a36
1008:2544  6a40             PUSH 0x40
1008:2546  9a5800f012       CALLF 0x12f0:0058
1008:254b  8bf0             MOV SI,AX
1008:254d  83feff           CMP SI,-0x1
1008:2550  751a             JNZ 0x1008:256c
1008:2552  ff760e           PUSH word ptr [BP + 0xe]
1008:2555  680810           PUSH 0x1008
1008:2558  68a83b           PUSH 0x3ba8
LAB_1008_255b:
1008:255b  680810           PUSH 0x1008
1008:255e  680636           PUSH 0x3606
1008:2561  6a00             PUSH 0x0
1008:2563  9aec00f012       CALLF 0x12f0:00ec
1008:2568  e964ff           JMP 0x1008:24cf
LAB_1008_256c:
1008:256c  50               PUSH AX
1008:256d  9a5400f012       CALLF 0x12f0:0054
1008:2572  833eea0000       CMP word ptr [0xea],0x0
1008:2577  7423             JZ 0x1008:259c
1008:2579  1e               PUSH DS
1008:257a  68461c           PUSH 0x1c46
1008:257d  6a40             PUSH 0x40
1008:257f  9a5800f012       CALLF 0x12f0:0058
1008:2584  8bf0             MOV SI,AX
1008:2586  83feff           CMP SI,-0x1
1008:2589  750b             JNZ 0x1008:2596
1008:258b  ff760e           PUSH word ptr [BP + 0xe]
1008:258e  680810           PUSH 0x1008
1008:2591  68e43b           PUSH 0x3be4
1008:2594  ebc5             JMP 0x1008:255b
LAB_1008_2596:
1008:2596  50               PUSH AX
1008:2597  9a5400f012       CALLF 0x12f0:0054
LAB_1008_259c:
1008:259c  ff760e           PUSH word ptr [BP + 0xe]
1008:259f  6a01             PUSH 0x1
1008:25a1  9a6801f012       CALLF 0x12f0:0168
1008:25a6  c70624000000     MOV word ptr [0x24],0x0
1008:25ac  680810           PUSH 0x1008
1008:25af  68163a           PUSH 0x3a16
1008:25b2  680810           PUSH 0x1008
1008:25b5  68103a           PUSH 0x3a10
1008:25b8  1e               PUSH DS
1008:25b9  68361a           PUSH 0x1a36
1008:25bc  680810           PUSH 0x1008
1008:25bf  68e038           PUSH 0x38e0
1008:25c2  9a7400f012       CALLF 0x12f0:0074
1008:25c7  680810           PUSH 0x1008
1008:25ca  68163a           PUSH 0x3a16
1008:25cd  680810           PUSH 0x1008
1008:25d0  681c3a           PUSH 0x3a1c
1008:25d3  1e               PUSH DS
1008:25d4  68ba1a           PUSH 0x1aba
1008:25d7  680810           PUSH 0x1008
1008:25da  68e038           PUSH 0x38e0
1008:25dd  9a7400f012       CALLF 0x12f0:0074
1008:25e2  680810           PUSH 0x1008
1008:25e5  68163a           PUSH 0x3a16
1008:25e8  680810           PUSH 0x1008
1008:25eb  68203a           PUSH 0x3a20
1008:25ee  1e               PUSH DS
1008:25ef  683e1b           PUSH 0x1b3e
1008:25f2  680810           PUSH 0x1008
1008:25f5  68e038           PUSH 0x38e0
1008:25f8  9a7400f012       CALLF 0x12f0:0074
1008:25fd  680810           PUSH 0x1008
1008:2600  68163a           PUSH 0x3a16
1008:2603  680810           PUSH 0x1008
1008:2606  68263a           PUSH 0x3a26
1008:2609  1e               PUSH DS
1008:260a  68c21b           PUSH 0x1bc2
1008:260d  680810           PUSH 0x1008
1008:2610  68e038           PUSH 0x38e0
1008:2613  9a7400f012       CALLF 0x12f0:0074
1008:2618  680810           PUSH 0x1008
1008:261b  68163a           PUSH 0x3a16
1008:261e  680810           PUSH 0x1008
1008:2621  682c3a           PUSH 0x3a2c
1008:2624  1e               PUSH DS
1008:2625  68461c           PUSH 0x1c46
1008:2628  680810           PUSH 0x1008
1008:262b  68e038           PUSH 0x38e0
1008:262e  9a7400f012       CALLF 0x12f0:0074
1008:2633  680810           PUSH 0x1008
1008:2636  68163a           PUSH 0x3a16
1008:2639  680810           PUSH 0x1008
1008:263c  68303a           PUSH 0x3a30
1008:263f  1e               PUSH DS
1008:2640  68ca1c           PUSH 0x1cca
1008:2643  680810           PUSH 0x1008
1008:2646  68e038           PUSH 0x38e0
1008:2649  9a7400f012       CALLF 0x12f0:0074
1008:264e  680810           PUSH 0x1008
1008:2651  68163a           PUSH 0x3a16
1008:2654  680810           PUSH 0x1008
1008:2657  68383a           PUSH 0x3a38
1008:265a  1e               PUSH DS
1008:265b  684e1d           PUSH 0x1d4e
1008:265e  680810           PUSH 0x1008
1008:2661  68e038           PUSH 0x38e0
1008:2664  9a7400f012       CALLF 0x12f0:0074
1008:2669  680810           PUSH 0x1008
1008:266c  68163a           PUSH 0x3a16
1008:266f  680810           PUSH 0x1008
1008:2672  68443a           PUSH 0x3a44
1008:2675  1e               PUSH DS
1008:2676  68d21d           PUSH 0x1dd2
1008:2679  680810           PUSH 0x1008
1008:267c  68e038           PUSH 0x38e0
1008:267f  9a7400f012       CALLF 0x12f0:0074
1008:2684  680810           PUSH 0x1008
1008:2687  68163a           PUSH 0x3a16
1008:268a  680810           PUSH 0x1008
1008:268d  684e3a           PUSH 0x3a4e
1008:2690  6a0a             PUSH 0xa
1008:2692  8d46f6           LEA AX,[BP + -0xa]
1008:2695  16               PUSH SS
1008:2696  50               PUSH AX
1008:2697  ff36ea00         PUSH word ptr [0xea]
1008:269b  9af07f0010       CALLF 0x1000:7ff0
1008:26a0  83c408           ADD SP,0x8
1008:26a3  52               PUSH DX
1008:26a4  50               PUSH AX
1008:26a5  680810           PUSH 0x1008
1008:26a8  68e038           PUSH 0x38e0
1008:26ab  9a7400f012       CALLF 0x12f0:0074
1008:26b0  6a5c             PUSH 0x5c
1008:26b2  1e               PUSH DS
1008:26b3  68361a           PUSH 0x1a36
1008:26b6  9afe120010       CALLF 0x1000:12fe
1008:26bb  83c406           ADD SP,0x6
1008:26be  8946fc           MOV word ptr [BP + -0x4],AX
1008:26c1  8956fe           MOV word ptr [BP + -0x2],DX
1008:26c4  0bd0             OR DX,AX
1008:26c6  7440             JZ 0x1008:2708
1008:26c8  8bd8             MOV BX,AX
1008:26ca  8b4efe           MOV CX,word ptr [BP + -0x2]
1008:26cd  43               INC BX
1008:26ce  8bfb             MOV DI,BX
1008:26d0  8d76e2           LEA SI,[BP + -0x1e]
1008:26d3  8ec1             MOV ES,CX
1008:26d5  1e               PUSH DS
1008:26d6  b9ffff           MOV CX,0xffff
1008:26d9  33c0             XOR AX,AX
1008:26db  f2ae             SCASB.REPNE ES:DI
1008:26dd  f7d1             NOT CX
1008:26df  2bf9             SUB DI,CX
1008:26e1  87fe             XCHG SI,DI
1008:26e3  1e               PUSH DS
1008:26e4  06               PUSH ES
1008:26e5  1f               POP DS
1008:26e6  07               POP ES
1008:26e7  d1e9             SHR CX,0x1
1008:26e9  f3a5             MOVSW.REP ES:DI,SI
1008:26eb  13c9             ADC CX,CX
1008:26ed  f3a4             MOVSB.REP ES:DI,SI
1008:26ef  1f               POP DS
1008:26f0  c45efc           LES BX,[BP + -0x4]
1008:26f3  268807           MOV byte ptr ES:[BX],AL
1008:26f6  1e               PUSH DS
1008:26f7  68361a           PUSH 0x1a36
1008:26fa  c41e1800         LES BX,[0x18]
1008:26fe  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:2703  9ad8311010       CALLF 0x1010:31d8
LAB_1008_2708:
1008:2708  6a5c             PUSH 0x5c
1008:270a  1e               PUSH DS
1008:270b  68ba1a           PUSH 0x1aba
1008:270e  9afe120010       CALLF 0x1000:12fe
1008:2713  83c406           ADD SP,0x6
1008:2716  8bf0             MOV SI,AX
1008:2718  8956fe           MOV word ptr [BP + -0x2],DX
1008:271b  0bd0             OR DX,AX
1008:271d  7419             JZ 0x1008:2738
1008:271f  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:2722  26c60400         MOV byte ptr ES:[SI],0x0
1008:2726  1e               PUSH DS
1008:2727  68ba1a           PUSH 0x1aba
1008:272a  c41e1800         LES BX,[0x18]
1008:272e  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:2733  9a8a311010       CALLF 0x1010:318a
LAB_1008_2738:
1008:2738  6a5c             PUSH 0x5c
1008:273a  1e               PUSH DS
1008:273b  683e1b           PUSH 0x1b3e
1008:273e  9afe120010       CALLF 0x1000:12fe
1008:2743  83c406           ADD SP,0x6
1008:2746  8bf0             MOV SI,AX
1008:2748  8956fe           MOV word ptr [BP + -0x2],DX
1008:274b  0bd0             OR DX,AX
1008:274d  7419             JZ 0x1008:2768
1008:274f  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:2752  26c60400         MOV byte ptr ES:[SI],0x0
1008:2756  1e               PUSH DS
1008:2757  683e1b           PUSH 0x1b3e
1008:275a  c41e1800         LES BX,[0x18]
1008:275e  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:2763  9abe311010       CALLF 0x1010:31be
LAB_1008_2768:
1008:2768  6a5c             PUSH 0x5c
1008:276a  1e               PUSH DS
1008:276b  68c21b           PUSH 0x1bc2
1008:276e  9afe120010       CALLF 0x1000:12fe
1008:2773  83c406           ADD SP,0x6
1008:2776  8bf0             MOV SI,AX
1008:2778  8956fe           MOV word ptr [BP + -0x2],DX
1008:277b  0bd0             OR DX,AX
1008:277d  7419             JZ 0x1008:2798
1008:277f  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:2782  26c60400         MOV byte ptr ES:[SI],0x0
1008:2786  1e               PUSH DS
1008:2787  68c21b           PUSH 0x1bc2
1008:278a  c41e1800         LES BX,[0x18]
1008:278e  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:2793  9a1e311010       CALLF 0x1010:311e
LAB_1008_2798:
1008:2798  6a5c             PUSH 0x5c
1008:279a  1e               PUSH DS
1008:279b  684e1d           PUSH 0x1d4e
1008:279e  9afe120010       CALLF 0x1000:12fe
1008:27a3  83c406           ADD SP,0x6
1008:27a6  8bf0             MOV SI,AX
1008:27a8  8956fe           MOV word ptr [BP + -0x2],DX
1008:27ab  0bd0             OR DX,AX
1008:27ad  7419             JZ 0x1008:27c8
1008:27af  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:27b2  26c60400         MOV byte ptr ES:[SI],0x0
1008:27b6  1e               PUSH DS
1008:27b7  684e1d           PUSH 0x1d4e
1008:27ba  c41e1800         LES BX,[0x18]
1008:27be  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:27c3  9a38311010       CALLF 0x1010:3138
LAB_1008_27c8:
1008:27c8  6a5c             PUSH 0x5c
1008:27ca  1e               PUSH DS
1008:27cb  68d21d           PUSH 0x1dd2
1008:27ce  9afe120010       CALLF 0x1000:12fe
1008:27d3  83c406           ADD SP,0x6
1008:27d6  8bf0             MOV SI,AX
1008:27d8  8956fe           MOV word ptr [BP + -0x2],DX
1008:27db  0bd0             OR DX,AX
1008:27dd  7419             JZ 0x1008:27f8
1008:27df  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:27e2  26c60400         MOV byte ptr ES:[SI],0x0
1008:27e6  1e               PUSH DS
1008:27e7  68d21d           PUSH 0x1dd2
1008:27ea  c41e1800         LES BX,[0x18]
1008:27ee  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:27f3  9a70311010       CALLF 0x1010:3170
LAB_1008_27f8:
1008:27f8  833eea0000       CMP word ptr [0xea],0x0
1008:27fd  7445             JZ 0x1008:2844
1008:27ff  6a5c             PUSH 0x5c
1008:2801  1e               PUSH DS
1008:2802  68ca1c           PUSH 0x1cca
1008:2805  9afe120010       CALLF 0x1000:12fe
1008:280a  83c406           ADD SP,0x6
1008:280d  8bf0             MOV SI,AX
1008:280f  8956fe           MOV word ptr [BP + -0x2],DX
1008:2812  0bd0             OR DX,AX
1008:2814  7419             JZ 0x1008:282f
1008:2816  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:2819  26c60400         MOV byte ptr ES:[SI],0x0
1008:281d  1e               PUSH DS
1008:281e  68ca1c           PUSH 0x1cca
1008:2821  c41e1800         LES BX,[0x18]
1008:2825  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:282a  9af2311010       CALLF 0x1010:31f2
LAB_1008_282f:
1008:282f  1e               PUSH DS
1008:2830  68461c           PUSH 0x1c46
1008:2833  c41e1800         LES BX,[0x18]
1008:2837  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1008:283c  9aa2d00810       CALLF 0x1008:d0a2
1008:2841  e98bfc           JMP 0x1008:24cf
LAB_1008_2844:
1008:2844  8d46e2           LEA AX,[BP + -0x1e]
1008:2847  16               PUSH SS
1008:2848  50               PUSH AX
1008:2849  c41e1800         LES BX,[0x18]
1008:284d  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1008:2852  9a8c1c1010       CALLF 0x1010:1c8c
1008:2857  e975fc           JMP 0x1008:24cf
LAB_1008_285a:
1008:285a  ff760e           PUSH word ptr [BP + 0xe]
1008:285d  6a00             PUSH 0x0
1008:285f  9a6801f012       CALLF 0x12f0:0168
1008:2864  c70624000000     MOV word ptr [0x24],0x0
1008:286a  e962fc           JMP 0x1008:24cf
LAB_1008_286e:
1008:286e  6633c0           XOR EAX,EAX
1008:2871  66b912000000     MOV ECX,0x12
1008:2877  8d7e9a           LEA DI,[BP + -0x66]
1008:287a  16               PUSH SS
1008:287b  07               POP ES
1008:287c  f366ab           STOSD.REP ES:DI
1008:287f  c7469a4800       MOV word ptr [BP + -0x66],0x48
1008:2884  89469c           MOV word ptr [BP + -0x64],AX
1008:2887  8b0e2400         MOV CX,word ptr [0x24]
1008:288b  894e9e           MOV word ptr [BP + -0x62],CX
1008:288e  c746a2543a       MOV word ptr [BP + -0x5e],0x3a54
1008:2893  c746a40810       MOV word ptr [BP + -0x5c],0x1008
1008:2898  b9361a           MOV CX,0x1a36
1008:289b  894eb2           MOV word ptr [BP + -0x4e],CX
1008:289e  8c5eb4           MOV word ptr [BP + -0x4c],DS
1008:28a1  c746b68300       MOV word ptr [BP + -0x4a],0x83
1008:28a6  8946b8           MOV word ptr [BP + -0x48],AX
1008:28a9  c746c6763a       MOV word ptr [BP + -0x3a],0x3a76
1008:28ae  c746c80810       MOV word ptr [BP + -0x38],0x1008
1008:28b3  c746ca0018       MOV word ptr [BP + -0x36],0x1800
1008:28b8  8946cc           MOV word ptr [BP + -0x34],AX
1008:28bb  8d4e9a           LEA CX,[BP + -0x66]
1008:28be  16               PUSH SS
1008:28bf  51               PUSH CX
1008:28c0  9aec01f012       CALLF 0x12f0:01ec
1008:28c5  3d0100           CMP AX,0x1
1008:28c8  1bf6             SBB SI,SI
1008:28ca  46               INC SI
1008:28cb  0f849504         JZ 0x1008:2d64
1008:28cf  ff760e           PUSH word ptr [BP + 0xe]
1008:28d2  68ed03           PUSH 0x3ed
1008:28d5  9a7001f012       CALLF 0x12f0:0170
1008:28da  50               PUSH AX
1008:28db  1e               PUSH DS
1008:28dc  68361a           PUSH 0x1a36
1008:28df  e97d04           JMP 0x1008:2d5f
LAB_1008_28e2:
1008:28e2  6633c0           XOR EAX,EAX
1008:28e5  66b912000000     MOV ECX,0x12
1008:28eb  8d7e9a           LEA DI,[BP + -0x66]
1008:28ee  16               PUSH SS
1008:28ef  07               POP ES
1008:28f0  f366ab           STOSD.REP ES:DI
1008:28f3  c7469a4800       MOV word ptr [BP + -0x66],0x48
1008:28f8  89469c           MOV word ptr [BP + -0x64],AX
1008:28fb  8b0e2400         MOV CX,word ptr [0x24]
1008:28ff  894e9e           MOV word ptr [BP + -0x62],CX
1008:2902  c746a2863a       MOV word ptr [BP + -0x5e],0x3a86
1008:2907  c746a40810       MOV word ptr [BP + -0x5c],0x1008
1008:290c  b9ba1a           MOV CX,0x1aba
1008:290f  894eb2           MOV word ptr [BP + -0x4e],CX
1008:2912  8c5eb4           MOV word ptr [BP + -0x4c],DS
1008:2915  c746b68300       MOV word ptr [BP + -0x4a],0x83
1008:291a  8946b8           MOV word ptr [BP + -0x48],AX
1008:291d  c746c6a23a       MOV word ptr [BP + -0x3a],0x3aa2
1008:2922  c746c80810       MOV word ptr [BP + -0x38],0x1008
1008:2927  c746ca0018       MOV word ptr [BP + -0x36],0x1800
1008:292c  8946cc           MOV word ptr [BP + -0x34],AX
1008:292f  8d4e9a           LEA CX,[BP + -0x66]
1008:2932  16               PUSH SS
1008:2933  51               PUSH CX
1008:2934  9aec01f012       CALLF 0x12f0:01ec
1008:2939  3d0100           CMP AX,0x1
1008:293c  1bf6             SBB SI,SI
1008:293e  46               INC SI
1008:293f  0f842104         JZ 0x1008:2d64
1008:2943  ff760e           PUSH word ptr [BP + 0xe]
1008:2946  68ef03           PUSH 0x3ef
1008:2949  9a7001f012       CALLF 0x12f0:0170
1008:294e  50               PUSH AX
1008:294f  1e               PUSH DS
1008:2950  68ba1a           PUSH 0x1aba
1008:2953  e90904           JMP 0x1008:2d5f
LAB_1008_2956:
1008:2956  6633c0           XOR EAX,EAX
1008:2959  66b912000000     MOV ECX,0x12
1008:295f  8d7e9a           LEA DI,[BP + -0x66]
1008:2962  16               PUSH SS
1008:2963  07               POP ES
1008:2964  f366ab           STOSD.REP ES:DI
1008:2967  c7469a4800       MOV word ptr [BP + -0x66],0x48
1008:296c  89469c           MOV word ptr [BP + -0x64],AX
1008:296f  8b0e2400         MOV CX,word ptr [0x24]
1008:2973  894e9e           MOV word ptr [BP + -0x62],CX
1008:2976  c746a2b63a       MOV word ptr [BP + -0x5e],0x3ab6
1008:297b  c746a40810       MOV word ptr [BP + -0x5c],0x1008
1008:2980  b93e1b           MOV CX,0x1b3e
1008:2983  894eb2           MOV word ptr [BP + -0x4e],CX
1008:2986  8c5eb4           MOV word ptr [BP + -0x4c],DS
1008:2989  c746b68300       MOV word ptr [BP + -0x4a],0x83
1008:298e  8946b8           MOV word ptr [BP + -0x48],AX
1008:2991  c746c6d43a       MOV word ptr [BP + -0x3a],0x3ad4
1008:2996  c746c80810       MOV word ptr [BP + -0x38],0x1008
1008:299b  c746ca0018       MOV word ptr [BP + -0x36],0x1800
1008:29a0  8946cc           MOV word ptr [BP + -0x34],AX
1008:29a3  8d4e9a           LEA CX,[BP + -0x66]
1008:29a6  16               PUSH SS
1008:29a7  51               PUSH CX
1008:29a8  9aec01f012       CALLF 0x12f0:01ec
1008:29ad  3d0100           CMP AX,0x1
1008:29b0  1bf6             SBB SI,SI
1008:29b2  46               INC SI
1008:29b3  0f84ad03         JZ 0x1008:2d64
1008:29b7  ff760e           PUSH word ptr [BP + 0xe]
1008:29ba  68f103           PUSH 0x3f1
1008:29bd  9a7001f012       CALLF 0x12f0:0170
1008:29c2  50               PUSH AX
1008:29c3  1e               PUSH DS
1008:29c4  683e1b           PUSH 0x1b3e
1008:29c7  e99503           JMP 0x1008:2d5f
LAB_1008_29ca:
1008:29ca  6633c0           XOR EAX,EAX
1008:29cd  66b912000000     MOV ECX,0x12
1008:29d3  8d7e9a           LEA DI,[BP + -0x66]
1008:29d6  16               PUSH SS
1008:29d7  07               POP ES
1008:29d8  f366ab           STOSD.REP ES:DI
1008:29db  c7469a4800       MOV word ptr [BP + -0x66],0x48
1008:29e0  89469c           MOV word ptr [BP + -0x64],AX
1008:29e3  8b0e2400         MOV CX,word ptr [0x24]
1008:29e7  894e9e           MOV word ptr [BP + -0x62],CX
1008:29ea  c746a2e63a       MOV word ptr [BP + -0x5e],0x3ae6
1008:29ef  c746a40810       MOV word ptr [BP + -0x5c],0x1008
1008:29f4  b9c21b           MOV CX,0x1bc2
1008:29f7  894eb2           MOV word ptr [BP + -0x4e],CX
1008:29fa  8c5eb4           MOV word ptr [BP + -0x4c],DS
1008:29fd  c746b68300       MOV word ptr [BP + -0x4a],0x83
1008:2a02  8946b8           MOV word ptr [BP + -0x48],AX
1008:2a05  c746c6023b       MOV word ptr [BP + -0x3a],0x3b02
1008:2a0a  c746c80810       MOV word ptr [BP + -0x38],0x1008
1008:2a0f  c746ca0018       MOV word ptr [BP + -0x36],0x1800
1008:2a14  8946cc           MOV word ptr [BP + -0x34],AX
1008:2a17  8d4e9a           LEA CX,[BP + -0x66]
1008:2a1a  16               PUSH SS
1008:2a1b  51               PUSH CX
1008:2a1c  9aec01f012       CALLF 0x12f0:01ec
1008:2a21  3d0100           CMP AX,0x1
1008:2a24  1bf6             SBB SI,SI
1008:2a26  46               INC SI
1008:2a27  0f843903         JZ 0x1008:2d64
1008:2a2b  ff760e           PUSH word ptr [BP + 0xe]
1008:2a2e  68f303           PUSH 0x3f3
1008:2a31  9a7001f012       CALLF 0x12f0:0170
1008:2a36  50               PUSH AX
1008:2a37  1e               PUSH DS
1008:2a38  68c21b           PUSH 0x1bc2
1008:2a3b  e92103           JMP 0x1008:2d5f
LAB_1008_2a3e:
1008:2a3e  6633c0           XOR EAX,EAX
1008:2a41  66b912000000     MOV ECX,0x12
1008:2a47  8d7e9a           LEA DI,[BP + -0x66]
1008:2a4a  16               PUSH SS
1008:2a4b  07               POP ES
1008:2a4c  f366ab           STOSD.REP ES:DI
1008:2a4f  c7469a4800       MOV word ptr [BP + -0x66],0x48
1008:2a54  89469c           MOV word ptr [BP + -0x64],AX
1008:2a57  8b0e2400         MOV CX,word ptr [0x24]
1008:2a5b  894e9e           MOV word ptr [BP + -0x62],CX
1008:2a5e  c746a2123b       MOV word ptr [BP + -0x5e],0x3b12
1008:2a63  c746a40810       MOV word ptr [BP + -0x5c],0x1008
1008:2a68  b9461c           MOV CX,0x1c46
1008:2a6b  894eb2           MOV word ptr [BP + -0x4e],CX
1008:2a6e  8c5eb4           MOV word ptr [BP + -0x4c],DS
1008:2a71  c746b68300       MOV word ptr [BP + -0x4a],0x83
1008:2a76  8946b8           MOV word ptr [BP + -0x48],AX
1008:2a79  c746c6323b       MOV word ptr [BP + -0x3a],0x3b32
1008:2a7e  c746c80810       MOV word ptr [BP + -0x38],0x1008
1008:2a83  c746ca0018       MOV word ptr [BP + -0x36],0x1800
1008:2a88  8946cc           MOV word ptr [BP + -0x34],AX
1008:2a8b  8d4e9a           LEA CX,[BP + -0x66]
1008:2a8e  16               PUSH SS
1008:2a8f  51               PUSH CX
1008:2a90  9aec01f012       CALLF 0x12f0:01ec
1008:2a95  3d0100           CMP AX,0x1
1008:2a98  1bf6             SBB SI,SI
1008:2a9a  46               INC SI
1008:2a9b  0f84c502         JZ 0x1008:2d64
1008:2a9f  ff760e           PUSH word ptr [BP + 0xe]
1008:2aa2  68f503           PUSH 0x3f5
1008:2aa5  9a7001f012       CALLF 0x12f0:0170
1008:2aaa  50               PUSH AX
1008:2aab  1e               PUSH DS
1008:2aac  68461c           PUSH 0x1c46
1008:2aaf  e9ad02           JMP 0x1008:2d5f
LAB_1008_2ab2:
1008:2ab2  8b760e           MOV SI,word ptr [BP + 0xe]
1008:2ab5  56               PUSH SI
1008:2ab6  68fc03           PUSH 0x3fc
1008:2ab9  9a7c01f012       CALLF 0x12f0:017c
1008:2abe  0bc0             OR AX,AX
1008:2ac0  0f84a200         JZ 0x1008:2b66
1008:2ac4  56               PUSH SI
1008:2ac5  68f503           PUSH 0x3f5
1008:2ac8  9a7001f012       CALLF 0x12f0:0170
1008:2acd  50               PUSH AX
1008:2ace  6a01             PUSH 0x1
1008:2ad0  9a1001f012       CALLF 0x12f0:0110
1008:2ad5  56               PUSH SI
1008:2ad6  68fb03           PUSH 0x3fb
1008:2ad9  9a7001f012       CALLF 0x12f0:0170
1008:2ade  50               PUSH AX
1008:2adf  6a01             PUSH 0x1
1008:2ae1  9a1001f012       CALLF 0x12f0:0110
1008:2ae6  56               PUSH SI
1008:2ae7  68f603           PUSH 0x3f6
1008:2aea  9a7001f012       CALLF 0x12f0:0170
1008:2aef  50               PUSH AX
1008:2af0  6a01             PUSH 0x1
1008:2af2  9a1001f012       CALLF 0x12f0:0110
1008:2af7  56               PUSH SI
1008:2af8  68fd03           PUSH 0x3fd
1008:2afb  9a7001f012       CALLF 0x12f0:0170
1008:2b00  50               PUSH AX
1008:2b01  6a01             PUSH 0x1
1008:2b03  9a1001f012       CALLF 0x12f0:0110
1008:2b08  56               PUSH SI
1008:2b09  68ff03           PUSH 0x3ff
1008:2b0c  9a7001f012       CALLF 0x12f0:0170
1008:2b11  50               PUSH AX
1008:2b12  6a01             PUSH 0x1
1008:2b14  9a1001f012       CALLF 0x12f0:0110
1008:2b19  56               PUSH SI
1008:2b1a  68fe03           PUSH 0x3fe
1008:2b1d  9a7001f012       CALLF 0x12f0:0170
1008:2b22  50               PUSH AX
1008:2b23  6a01             PUSH 0x1
1008:2b25  9a1001f012       CALLF 0x12f0:0110
1008:2b2a  56               PUSH SI
1008:2b2b  680004           PUSH 0x400
1008:2b2e  9a7001f012       CALLF 0x12f0:0170
1008:2b33  50               PUSH AX
1008:2b34  6a01             PUSH 0x1
1008:2b36  9a1001f012       CALLF 0x12f0:0110
1008:2b3b  56               PUSH SI
1008:2b3c  680104           PUSH 0x401
1008:2b3f  9a7001f012       CALLF 0x12f0:0170
1008:2b44  50               PUSH AX
1008:2b45  6a01             PUSH 0x1
1008:2b47  9a1001f012       CALLF 0x12f0:0110
1008:2b4c  56               PUSH SI
1008:2b4d  680204           PUSH 0x402
1008:2b50  9a7001f012       CALLF 0x12f0:0170
1008:2b55  50               PUSH AX
1008:2b56  6a01             PUSH 0x1
1008:2b58  9a1001f012       CALLF 0x12f0:0110
1008:2b5d  c706ea000100     MOV word ptr [0xea],0x1
1008:2b63  e9fe01           JMP 0x1008:2d64
LAB_1008_2b66:
1008:2b66  56               PUSH SI
1008:2b67  68f503           PUSH 0x3f5
1008:2b6a  9a7001f012       CALLF 0x12f0:0170
1008:2b6f  50               PUSH AX
1008:2b70  6a00             PUSH 0x0
1008:2b72  9a1001f012       CALLF 0x12f0:0110
1008:2b77  56               PUSH SI
1008:2b78  68fb03           PUSH 0x3fb
1008:2b7b  9a7001f012       CALLF 0x12f0:0170
1008:2b80  50               PUSH AX
1008:2b81  6a00             PUSH 0x0
1008:2b83  9a1001f012       CALLF 0x12f0:0110
1008:2b88  56               PUSH SI
1008:2b89  68f603           PUSH 0x3f6
1008:2b8c  9a7001f012       CALLF 0x12f0:0170
1008:2b91  50               PUSH AX
1008:2b92  6a00             PUSH 0x0
1008:2b94  9a1001f012       CALLF 0x12f0:0110
1008:2b99  56               PUSH SI
1008:2b9a  68fd03           PUSH 0x3fd
1008:2b9d  9a7001f012       CALLF 0x12f0:0170
1008:2ba2  50               PUSH AX
1008:2ba3  6a00             PUSH 0x0
1008:2ba5  9a1001f012       CALLF 0x12f0:0110
1008:2baa  56               PUSH SI
1008:2bab  68ff03           PUSH 0x3ff
1008:2bae  9a7001f012       CALLF 0x12f0:0170
1008:2bb3  50               PUSH AX
1008:2bb4  6a00             PUSH 0x0
1008:2bb6  9a1001f012       CALLF 0x12f0:0110
1008:2bbb  56               PUSH SI
1008:2bbc  68fe03           PUSH 0x3fe
1008:2bbf  9a7001f012       CALLF 0x12f0:0170
1008:2bc4  50               PUSH AX
1008:2bc5  6a00             PUSH 0x0
1008:2bc7  9a1001f012       CALLF 0x12f0:0110
1008:2bcc  56               PUSH SI
1008:2bcd  680004           PUSH 0x400
1008:2bd0  9a7001f012       CALLF 0x12f0:0170
1008:2bd5  50               PUSH AX
1008:2bd6  6a00             PUSH 0x0
1008:2bd8  9a1001f012       CALLF 0x12f0:0110
1008:2bdd  56               PUSH SI
1008:2bde  680104           PUSH 0x401
1008:2be1  9a7001f012       CALLF 0x12f0:0170
1008:2be6  50               PUSH AX
1008:2be7  6a00             PUSH 0x0
1008:2be9  9a1001f012       CALLF 0x12f0:0110
1008:2bee  56               PUSH SI
1008:2bef  680204           PUSH 0x402
1008:2bf2  9a7001f012       CALLF 0x12f0:0170
1008:2bf7  50               PUSH AX
1008:2bf8  6a00             PUSH 0x0
1008:2bfa  9a1001f012       CALLF 0x12f0:0110
1008:2bff  c706ea000000     MOV word ptr [0xea],0x0
1008:2c05  e95c01           JMP 0x1008:2d64
LAB_1008_2c08:
1008:2c08  6633c0           XOR EAX,EAX
1008:2c0b  66b912000000     MOV ECX,0x12
1008:2c11  8d7e9a           LEA DI,[BP + -0x66]
1008:2c14  16               PUSH SS
1008:2c15  07               POP ES
1008:2c16  f366ab           STOSD.REP ES:DI
1008:2c19  c7469a4800       MOV word ptr [BP + -0x66],0x48
1008:2c1e  89469c           MOV word ptr [BP + -0x64],AX
1008:2c21  8b0e2400         MOV CX,word ptr [0x24]
1008:2c25  894e9e           MOV word ptr [BP + -0x62],CX
1008:2c28  c746a2403b       MOV word ptr [BP + -0x5e],0x3b40
1008:2c2d  c746a40810       MOV word ptr [BP + -0x5c],0x1008
1008:2c32  b9ca1c           MOV CX,0x1cca
1008:2c35  894eb2           MOV word ptr [BP + -0x4e],CX
1008:2c38  8c5eb4           MOV word ptr [BP + -0x4c],DS
1008:2c3b  c746b68300       MOV word ptr [BP + -0x4a],0x83
1008:2c40  8946b8           MOV word ptr [BP + -0x48],AX
1008:2c43  c746c6503b       MOV word ptr [BP + -0x3a],0x3b50
1008:2c48  c746c80810       MOV word ptr [BP + -0x38],0x1008
1008:2c4d  c746ca0018       MOV word ptr [BP + -0x36],0x1800
1008:2c52  8946cc           MOV word ptr [BP + -0x34],AX
1008:2c55  8d4e9a           LEA CX,[BP + -0x66]
1008:2c58  16               PUSH SS
1008:2c59  51               PUSH CX
1008:2c5a  9aec01f012       CALLF 0x12f0:01ec
1008:2c5f  3d0100           CMP AX,0x1
1008:2c62  1bf6             SBB SI,SI
1008:2c64  46               INC SI
1008:2c65  0f84fb00         JZ 0x1008:2d64
1008:2c69  ff760e           PUSH word ptr [BP + 0xe]
1008:2c6c  68fd03           PUSH 0x3fd
1008:2c6f  9a7001f012       CALLF 0x12f0:0170
1008:2c74  50               PUSH AX
1008:2c75  1e               PUSH DS
1008:2c76  68ca1c           PUSH 0x1cca
1008:2c79  e9e300           JMP 0x1008:2d5f
LAB_1008_2c7c:
1008:2c7c  6633c0           XOR EAX,EAX
1008:2c7f  66b912000000     MOV ECX,0x12
1008:2c85  8d7e9a           LEA DI,[BP + -0x66]
1008:2c88  16               PUSH SS
1008:2c89  07               POP ES
1008:2c8a  f366ab           STOSD.REP ES:DI
1008:2c8d  c7469a4800       MOV word ptr [BP + -0x66],0x48
1008:2c92  89469c           MOV word ptr [BP + -0x64],AX
1008:2c95  8b0e2400         MOV CX,word ptr [0x24]
1008:2c99  894e9e           MOV word ptr [BP + -0x62],CX
1008:2c9c  c746a2e63a       MOV word ptr [BP + -0x5e],0x3ae6
1008:2ca1  c746a40810       MOV word ptr [BP + -0x5c],0x1008
1008:2ca6  b94e1d           MOV CX,0x1d4e
1008:2ca9  894eb2           MOV word ptr [BP + -0x4e],CX
1008:2cac  8c5eb4           MOV word ptr [BP + -0x4c],DS
1008:2caf  c746b68300       MOV word ptr [BP + -0x4a],0x83
1008:2cb4  8946b8           MOV word ptr [BP + -0x48],AX
1008:2cb7  c746c6623b       MOV word ptr [BP + -0x3a],0x3b62
1008:2cbc  c746c80810       MOV word ptr [BP + -0x38],0x1008
1008:2cc1  c746ca0018       MOV word ptr [BP + -0x36],0x1800
1008:2cc6  8946cc           MOV word ptr [BP + -0x34],AX
1008:2cc9  8d4e9a           LEA CX,[BP + -0x66]
1008:2ccc  16               PUSH SS
1008:2ccd  51               PUSH CX
1008:2cce  9aec01f012       CALLF 0x12f0:01ec
1008:2cd3  3d0100           CMP AX,0x1
1008:2cd6  1bf6             SBB SI,SI
1008:2cd8  46               INC SI
1008:2cd9  0f848700         JZ 0x1008:2d64
1008:2cdd  ff760e           PUSH word ptr [BP + 0xe]
1008:2ce0  680004           PUSH 0x400
1008:2ce3  9a7001f012       CALLF 0x12f0:0170
1008:2ce8  50               PUSH AX
1008:2ce9  1e               PUSH DS
1008:2cea  684e1d           PUSH 0x1d4e
1008:2ced  eb70             JMP 0x1008:2d5f
LAB_1008_2cf0:
1008:2cf0  6633c0           XOR EAX,EAX
1008:2cf3  66b912000000     MOV ECX,0x12
1008:2cf9  8d7e9a           LEA DI,[BP + -0x66]
1008:2cfc  16               PUSH SS
1008:2cfd  07               POP ES
1008:2cfe  f366ab           STOSD.REP ES:DI
1008:2d01  c7469a4800       MOV word ptr [BP + -0x66],0x48
1008:2d06  89469c           MOV word ptr [BP + -0x64],AX
1008:2d09  8b0e2400         MOV CX,word ptr [0x24]
1008:2d0d  894e9e           MOV word ptr [BP + -0x62],CX
1008:2d10  c746a2763b       MOV word ptr [BP + -0x5e],0x3b76
1008:2d15  c746a40810       MOV word ptr [BP + -0x5c],0x1008
1008:2d1a  b9d21d           MOV CX,0x1dd2
1008:2d1d  894eb2           MOV word ptr [BP + -0x4e],CX
1008:2d20  8c5eb4           MOV word ptr [BP + -0x4c],DS
1008:2d23  c746b68300       MOV word ptr [BP + -0x4a],0x83
1008:2d28  8946b8           MOV word ptr [BP + -0x48],AX
1008:2d2b  c746c6983b       MOV word ptr [BP + -0x3a],0x3b98
1008:2d30  c746c80810       MOV word ptr [BP + -0x38],0x1008
1008:2d35  c746ca0018       MOV word ptr [BP + -0x36],0x1800
1008:2d3a  8946cc           MOV word ptr [BP + -0x34],AX
1008:2d3d  8d4e9a           LEA CX,[BP + -0x66]
1008:2d40  16               PUSH SS
1008:2d41  51               PUSH CX
1008:2d42  9aec01f012       CALLF 0x12f0:01ec
1008:2d47  3d0100           CMP AX,0x1
1008:2d4a  1bf6             SBB SI,SI
1008:2d4c  46               INC SI
1008:2d4d  7415             JZ 0x1008:2d64
1008:2d4f  ff760e           PUSH word ptr [BP + 0xe]
1008:2d52  680304           PUSH 0x403
1008:2d55  9a7001f012       CALLF 0x12f0:0170
1008:2d5a  50               PUSH AX
1008:2d5b  1e               PUSH DS
1008:2d5c  68d21d           PUSH 0x1dd2
LAB_1008_2d5f:
1008:2d5f  9a1401f012       CALLF 0x12f0:0114
LAB_1008_2d64:
1008:2d64  c706e6000100     MOV word ptr [0xe6],0x1
LAB_1008_2d6a:
1008:2d6a  33c0             XOR AX,AX
1008:2d6c  5e               POP SI
1008:2d6d  5f               POP DI
1008:2d6e  c9               LEAVE
1008:2d6f  ca0a00           RETF 0xa

; ==== ?JUMPDLG@@ZCHIIGJ@Z ====
1008:2d72  c83c0000         ENTER 0x3c,0x0
1008:2d76  57               PUSH DI
1008:2d77  56               PUSH SI
1008:2d78  b80810           MOV AX,0x1008
1008:2d7b  1e               PUSH DS
1008:2d7c  8d7ec4           LEA DI,[BP + -0x3c]
1008:2d7f  be0436           MOV SI,0x3604
1008:2d82  16               PUSH SS
1008:2d83  07               POP ES
1008:2d84  8ed8             MOV DS,AX
1008:2d86  a4               MOVSB ES:DI,SI
1008:2d87  1f               POP DS
1008:2d88  6633c0           XOR EAX,EAX
1008:2d8b  66b90e000000     MOV ECX,0xe
1008:2d91  8d7ec5           LEA DI,[BP + -0x3b]
1008:2d94  f366ab           STOSD.REP ES:DI
1008:2d97  ab               STOSW ES:DI
1008:2d98  aa               STOSB ES:DI
1008:2d99  8b460c           MOV AX,word ptr [BP + 0xc]
1008:2d9c  2d1001           SUB AX,0x110
1008:2d9f  745f             JZ 0x1008:2e00
1008:2da1  48               DEC AX
1008:2da2  756e             JNZ 0x1008:2e12
1008:2da4  8b460a           MOV AX,word ptr [BP + 0xa]
1008:2da7  48               DEC AX
1008:2da8  7406             JZ 0x1008:2db0
1008:2daa  48               DEC AX
1008:2dab  745d             JZ 0x1008:2e0a
1008:2dad  eb63             JMP 0x1008:2e12
LAB_1008_2db0:
1008:2db0  8b760e           MOV SI,word ptr [BP + 0xe]
1008:2db3  66ff361800       PUSH dword ptr [0x18]
1008:2db8  9a145e0810       CALLF 0x1008:5e14
1008:2dbd  56               PUSH SI
1008:2dbe  680204           PUSH 0x402
1008:2dc1  8d46c4           LEA AX,[BP + -0x3c]
1008:2dc4  16               PUSH SS
1008:2dc5  50               PUSH AX
1008:2dc6  6a3c             PUSH 0x3c
1008:2dc8  9a7401f012       CALLF 0x12f0:0174
1008:2dcd  8d46c4           LEA AX,[BP + -0x3c]
1008:2dd0  16               PUSH SS
1008:2dd1  50               PUSH AX
1008:2dd2  c41e1800         LES BX,[0x18]
1008:2dd6  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:2ddb  9adce81010       CALLF 0x1010:e8dc
1008:2de0  c41e1800         LES BX,[0x18]
1008:2de4  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:2de9  9ac6601810       CALLF 0x1018:60c6
1008:2dee  66ff361800       PUSH dword ptr [0x18]
1008:2df3  9aac5d0810       CALLF 0x1008:5dac
1008:2df8  56               PUSH SI
1008:2df9  6a01             PUSH 0x1
LAB_1008_2dfb:
1008:2dfb  9a6801f012       CALLF 0x12f0:0168
LAB_1008_2e00:
1008:2e00  b80100           MOV AX,0x1
1008:2e03  5e               POP SI
1008:2e04  5f               POP DI
1008:2e05  c9               LEAVE
1008:2e06  ca0a00           RETF 0xa
LAB_1008_2e0a:
1008:2e0a  ff760e           PUSH word ptr [BP + 0xe]
1008:2e0d  6a00             PUSH 0x0
1008:2e0f  ebea             JMP 0x1008:2dfb
LAB_1008_2e12:
1008:2e12  33c0             XOR AX,AX
1008:2e14  5e               POP SI
1008:2e15  5f               POP DI
1008:2e16  c9               LEAVE
1008:2e17  ca0a00           RETF 0xa

; ==== ?GOBDLG@@ZCHIIGJ@Z ====
1008:2e1a  c80c0100         ENTER 0x10c,0x0
1008:2e1e  57               PUSH DI
1008:2e1f  56               PUSH SI
1008:2e20  b80810           MOV AX,0x1008
1008:2e23  1e               PUSH DS
1008:2e24  8d7ec0           LEA DI,[BP + -0x40]
1008:2e27  be0436           MOV SI,0x3604
1008:2e2a  16               PUSH SS
1008:2e2b  07               POP ES
1008:2e2c  8ed8             MOV DS,AX
1008:2e2e  a4               MOVSB ES:DI,SI
1008:2e2f  1f               POP DS
1008:2e30  6633c0           XOR EAX,EAX
1008:2e33  66b90e000000     MOV ECX,0xe
1008:2e39  8d7ec1           LEA DI,[BP + -0x3f]
1008:2e3c  f366ab           STOSD.REP ES:DI
1008:2e3f  ab               STOSW ES:DI
1008:2e40  aa               STOSB ES:DI
1008:2e41  8b460c           MOV AX,word ptr [BP + 0xc]
1008:2e44  2d1001           SUB AX,0x110
1008:2e47  7409             JZ 0x1008:2e52
1008:2e49  48               DEC AX
1008:2e4a  0f84be01         JZ 0x1008:300c
1008:2e4e  e98005           JMP 0x1008:33d1
LAB_1008_2e52:
1008:2e52  8b760e           MOV SI,word ptr [BP + 0xe]
1008:2e55  32c0             XOR AL,AL
1008:2e57  a2461c           MOV [0x1c46],AL
1008:2e5a  a2c21b           MOV [0x1bc2],AL
1008:2e5d  a23e1b           MOV [0x1b3e],AL
1008:2e60  a2ba1a           MOV [0x1aba],AL
1008:2e63  a2361a           MOV [0x1a36],AL
1008:2e66  a2da1e           MOV [0x1eda],AL
1008:2e69  a2561e           MOV [0x1e56],AL
1008:2e6c  a2d21d           MOV [0x1dd2],AL
1008:2e6f  a24e1d           MOV [0x1d4e],AL
1008:2e72  a2ca1c           MOV [0x1cca],AL
1008:2e75  680810           PUSH 0x1008
1008:2e78  68163a           PUSH 0x3a16
1008:2e7b  680810           PUSH 0x1008
1008:2e7e  68103a           PUSH 0x3a10
1008:2e81  680810           PUSH 0x1008
1008:2e84  68043a           PUSH 0x3a04
1008:2e87  1e               PUSH DS
1008:2e88  68361a           PUSH 0x1a36
1008:2e8b  688300           PUSH 0x83
1008:2e8e  680810           PUSH 0x1008
1008:2e91  68e038           PUSH 0x38e0
1008:2e94  9a7000f012       CALLF 0x12f0:0070
1008:2e99  680810           PUSH 0x1008
1008:2e9c  68163a           PUSH 0x3a16
1008:2e9f  680810           PUSH 0x1008
1008:2ea2  681c3a           PUSH 0x3a1c
1008:2ea5  680810           PUSH 0x1008
1008:2ea8  68043a           PUSH 0x3a04
1008:2eab  1e               PUSH DS
1008:2eac  68ba1a           PUSH 0x1aba
1008:2eaf  688300           PUSH 0x83
1008:2eb2  680810           PUSH 0x1008
1008:2eb5  68e038           PUSH 0x38e0
1008:2eb8  9a7000f012       CALLF 0x12f0:0070
1008:2ebd  680810           PUSH 0x1008
1008:2ec0  68163a           PUSH 0x3a16
1008:2ec3  680810           PUSH 0x1008
1008:2ec6  68203a           PUSH 0x3a20
1008:2ec9  680810           PUSH 0x1008
1008:2ecc  68043a           PUSH 0x3a04
1008:2ecf  1e               PUSH DS
1008:2ed0  683e1b           PUSH 0x1b3e
1008:2ed3  688300           PUSH 0x83
1008:2ed6  680810           PUSH 0x1008
1008:2ed9  68e038           PUSH 0x38e0
1008:2edc  9a7000f012       CALLF 0x12f0:0070
1008:2ee1  680810           PUSH 0x1008
1008:2ee4  68163a           PUSH 0x3a16
1008:2ee7  680810           PUSH 0x1008
1008:2eea  68263a           PUSH 0x3a26
1008:2eed  680810           PUSH 0x1008
1008:2ef0  68043a           PUSH 0x3a04
1008:2ef3  1e               PUSH DS
1008:2ef4  68c21b           PUSH 0x1bc2
1008:2ef7  688300           PUSH 0x83
1008:2efa  680810           PUSH 0x1008
1008:2efd  68e038           PUSH 0x38e0
1008:2f00  9a7000f012       CALLF 0x12f0:0070
1008:2f05  680810           PUSH 0x1008
1008:2f08  68163a           PUSH 0x3a16
1008:2f0b  680810           PUSH 0x1008
1008:2f0e  682c3a           PUSH 0x3a2c
1008:2f11  680810           PUSH 0x1008
1008:2f14  68043a           PUSH 0x3a04
1008:2f17  1e               PUSH DS
1008:2f18  68461c           PUSH 0x1c46
1008:2f1b  688300           PUSH 0x83
1008:2f1e  680810           PUSH 0x1008
1008:2f21  68e038           PUSH 0x38e0
1008:2f24  9a7000f012       CALLF 0x12f0:0070
1008:2f29  680810           PUSH 0x1008
1008:2f2c  68163a           PUSH 0x3a16
1008:2f2f  680810           PUSH 0x1008
1008:2f32  68303a           PUSH 0x3a30
1008:2f35  680810           PUSH 0x1008
1008:2f38  68043a           PUSH 0x3a04
1008:2f3b  1e               PUSH DS
1008:2f3c  68ca1c           PUSH 0x1cca
1008:2f3f  688300           PUSH 0x83
1008:2f42  680810           PUSH 0x1008
1008:2f45  68e038           PUSH 0x38e0
1008:2f48  9a7000f012       CALLF 0x12f0:0070
1008:2f4d  680810           PUSH 0x1008
1008:2f50  68163a           PUSH 0x3a16
1008:2f53  680810           PUSH 0x1008
1008:2f56  68383a           PUSH 0x3a38
1008:2f59  680810           PUSH 0x1008
1008:2f5c  68043a           PUSH 0x3a04
1008:2f5f  1e               PUSH DS
1008:2f60  684e1d           PUSH 0x1d4e
1008:2f63  688300           PUSH 0x83
1008:2f66  680810           PUSH 0x1008
1008:2f69  68e038           PUSH 0x38e0
1008:2f6c  9a7000f012       CALLF 0x12f0:0070
1008:2f71  680810           PUSH 0x1008
1008:2f74  68163a           PUSH 0x3a16
1008:2f77  680810           PUSH 0x1008
1008:2f7a  68443a           PUSH 0x3a44
1008:2f7d  680810           PUSH 0x1008
1008:2f80  68043a           PUSH 0x3a04
1008:2f83  1e               PUSH DS
1008:2f84  68d21d           PUSH 0x1dd2
1008:2f87  688300           PUSH 0x83
1008:2f8a  680810           PUSH 0x1008
1008:2f8d  68e038           PUSH 0x38e0
1008:2f90  9a7000f012       CALLF 0x12f0:0070
1008:2f95  680810           PUSH 0x1008
1008:2f98  68163a           PUSH 0x3a16
1008:2f9b  680810           PUSH 0x1008
1008:2f9e  681e3c           PUSH 0x3c1e
1008:2fa1  680810           PUSH 0x1008
1008:2fa4  68043a           PUSH 0x3a04
1008:2fa7  1e               PUSH DS
1008:2fa8  68561e           PUSH 0x1e56
1008:2fab  688300           PUSH 0x83
1008:2fae  680810           PUSH 0x1008
1008:2fb1  68e038           PUSH 0x38e0
1008:2fb4  9a7000f012       CALLF 0x12f0:0070
1008:2fb9  680810           PUSH 0x1008
1008:2fbc  68163a           PUSH 0x3a16
1008:2fbf  680810           PUSH 0x1008
1008:2fc2  68243c           PUSH 0x3c24
1008:2fc5  680810           PUSH 0x1008
1008:2fc8  68043a           PUSH 0x3a04
1008:2fcb  1e               PUSH DS
1008:2fcc  68da1e           PUSH 0x1eda
1008:2fcf  688300           PUSH 0x83
1008:2fd2  680810           PUSH 0x1008
1008:2fd5  68e038           PUSH 0x38e0
1008:2fd8  9a7000f012       CALLF 0x12f0:0070
1008:2fdd  56               PUSH SI
1008:2fde  680304           PUSH 0x403
1008:2fe1  9a7001f012       CALLF 0x12f0:0170
1008:2fe6  50               PUSH AX
1008:2fe7  1e               PUSH DS
1008:2fe8  68561e           PUSH 0x1e56
1008:2feb  9a1401f012       CALLF 0x12f0:0114
1008:2ff0  56               PUSH SI
1008:2ff1  680404           PUSH 0x404
1008:2ff4  9a7001f012       CALLF 0x12f0:0170
1008:2ff9  50               PUSH AX
1008:2ffa  1e               PUSH DS
1008:2ffb  68da1e           PUSH 0x1eda
1008:2ffe  9a1401f012       CALLF 0x12f0:0114
LAB_1008_3003:
1008:3003  b80100           MOV AX,0x1
1008:3006  5e               POP SI
1008:3007  5f               POP DI
1008:3008  c9               LEAVE
1008:3009  ca0a00           RETF 0xa
LAB_1008_300c:
1008:300c  8b460a           MOV AX,word ptr [BP + 0xa]
1008:300f  48               DEC AX
1008:3010  7414             JZ 0x1008:3026
1008:3012  48               DEC AX
1008:3013  0f84bf02         JZ 0x1008:32d6
1008:3017  2d0304           SUB AX,0x403
1008:301a  0f84c602         JZ 0x1008:32e4
1008:301e  48               DEC AX
1008:301f  0f843703         JZ 0x1008:335a
1008:3023  e9ab03           JMP 0x1008:33d1
LAB_1008_3026:
1008:3026  1e               PUSH DS
1008:3027  68561e           PUSH 0x1e56
1008:302a  6a40             PUSH 0x40
1008:302c  9a5800f012       CALLF 0x12f0:0058
1008:3031  8bf0             MOV SI,AX
1008:3033  83feff           CMP SI,-0x1
1008:3036  7518             JNZ 0x1008:3050
1008:3038  ff760e           PUSH word ptr [BP + 0xe]
1008:303b  680810           PUSH 0x1008
1008:303e  685c3c           PUSH 0x3c5c
LAB_1008_3041:
1008:3041  680810           PUSH 0x1008
1008:3044  680636           PUSH 0x3606
1008:3047  6a00             PUSH 0x0
1008:3049  9aec00f012       CALLF 0x12f0:00ec
1008:304e  ebb3             JMP 0x1008:3003
LAB_1008_3050:
1008:3050  50               PUSH AX
1008:3051  9a5400f012       CALLF 0x12f0:0054
1008:3056  1e               PUSH DS
1008:3057  68561e           PUSH 0x1e56
1008:305a  6a40             PUSH 0x40
1008:305c  9a5800f012       CALLF 0x12f0:0058
1008:3061  8bf0             MOV SI,AX
1008:3063  83feff           CMP SI,-0x1
1008:3066  750c             JNZ 0x1008:3074
1008:3068  ff760e           PUSH word ptr [BP + 0xe]
1008:306b  680810           PUSH 0x1008
1008:306e  68943c           PUSH 0x3c94
1008:3071  ebce             JMP 0x1008:3041
LAB_1008_3074:
1008:3074  50               PUSH AX
1008:3075  9a5400f012       CALLF 0x12f0:0054
1008:307a  ff760e           PUSH word ptr [BP + 0xe]
1008:307d  6a01             PUSH 0x1
1008:307f  9a6801f012       CALLF 0x12f0:0168
1008:3084  680810           PUSH 0x1008
1008:3087  68163a           PUSH 0x3a16
1008:308a  680810           PUSH 0x1008
1008:308d  681e3c           PUSH 0x3c1e
1008:3090  1e               PUSH DS
1008:3091  68561e           PUSH 0x1e56
1008:3094  680810           PUSH 0x1008
1008:3097  68e038           PUSH 0x38e0
1008:309a  9a7400f012       CALLF 0x12f0:0074
1008:309f  680810           PUSH 0x1008
1008:30a2  68163a           PUSH 0x3a16
1008:30a5  680810           PUSH 0x1008
1008:30a8  68243c           PUSH 0x3c24
1008:30ab  1e               PUSH DS
1008:30ac  68da1e           PUSH 0x1eda
1008:30af  680810           PUSH 0x1008
1008:30b2  68e038           PUSH 0x38e0
1008:30b5  9a7400f012       CALLF 0x12f0:0074
1008:30ba  6a5c             PUSH 0x5c
1008:30bc  1e               PUSH DS
1008:30bd  68361a           PUSH 0x1a36
1008:30c0  9afe120010       CALLF 0x1000:12fe
1008:30c5  83c406           ADD SP,0x6
1008:30c8  8946fc           MOV word ptr [BP + -0x4],AX
1008:30cb  8956fe           MOV word ptr [BP + -0x2],DX
1008:30ce  0bd0             OR DX,AX
1008:30d0  7419             JZ 0x1008:30eb
1008:30d2  c45efc           LES BX,[BP + -0x4]
1008:30d5  26c60700         MOV byte ptr ES:[BX],0x0
1008:30d9  1e               PUSH DS
1008:30da  68361a           PUSH 0x1a36
1008:30dd  c41e1800         LES BX,[0x18]
1008:30e1  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:30e6  9ad8311010       CALLF 0x1010:31d8
LAB_1008_30eb:
1008:30eb  6a5c             PUSH 0x5c
1008:30ed  1e               PUSH DS
1008:30ee  68ba1a           PUSH 0x1aba
1008:30f1  9afe120010       CALLF 0x1000:12fe
1008:30f6  83c406           ADD SP,0x6
1008:30f9  8bf0             MOV SI,AX
1008:30fb  8956fe           MOV word ptr [BP + -0x2],DX
1008:30fe  0bd0             OR DX,AX
1008:3100  7419             JZ 0x1008:311b
1008:3102  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:3105  26c60400         MOV byte ptr ES:[SI],0x0
1008:3109  1e               PUSH DS
1008:310a  68ba1a           PUSH 0x1aba
1008:310d  c41e1800         LES BX,[0x18]
1008:3111  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:3116  9a8a311010       CALLF 0x1010:318a
LAB_1008_311b:
1008:311b  6a5c             PUSH 0x5c
1008:311d  1e               PUSH DS
1008:311e  683e1b           PUSH 0x1b3e
1008:3121  9afe120010       CALLF 0x1000:12fe
1008:3126  83c406           ADD SP,0x6
1008:3129  8bf0             MOV SI,AX
1008:312b  8956fe           MOV word ptr [BP + -0x2],DX
1008:312e  0bd0             OR DX,AX
1008:3130  7419             JZ 0x1008:314b
1008:3132  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:3135  26c60400         MOV byte ptr ES:[SI],0x0
1008:3139  1e               PUSH DS
1008:313a  683e1b           PUSH 0x1b3e
1008:313d  c41e1800         LES BX,[0x18]
1008:3141  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:3146  9abe311010       CALLF 0x1010:31be
LAB_1008_314b:
1008:314b  6a5c             PUSH 0x5c
1008:314d  1e               PUSH DS
1008:314e  68c21b           PUSH 0x1bc2
1008:3151  9afe120010       CALLF 0x1000:12fe
1008:3156  83c406           ADD SP,0x6
1008:3159  8bf0             MOV SI,AX
1008:315b  8956fe           MOV word ptr [BP + -0x2],DX
1008:315e  0bd0             OR DX,AX
1008:3160  7419             JZ 0x1008:317b
1008:3162  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:3165  26c60400         MOV byte ptr ES:[SI],0x0
1008:3169  1e               PUSH DS
1008:316a  68c21b           PUSH 0x1bc2
1008:316d  c41e1800         LES BX,[0x18]
1008:3171  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:3176  9a1e311010       CALLF 0x1010:311e
LAB_1008_317b:
1008:317b  6a5c             PUSH 0x5c
1008:317d  1e               PUSH DS
1008:317e  684e1d           PUSH 0x1d4e
1008:3181  9afe120010       CALLF 0x1000:12fe
1008:3186  83c406           ADD SP,0x6
1008:3189  8bf0             MOV SI,AX
1008:318b  8956fe           MOV word ptr [BP + -0x2],DX
1008:318e  0bd0             OR DX,AX
1008:3190  7419             JZ 0x1008:31ab
1008:3192  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:3195  26c60400         MOV byte ptr ES:[SI],0x0
1008:3199  1e               PUSH DS
1008:319a  684e1d           PUSH 0x1d4e
1008:319d  c41e1800         LES BX,[0x18]
1008:31a1  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:31a6  9a38311010       CALLF 0x1010:3138
LAB_1008_31ab:
1008:31ab  6a5c             PUSH 0x5c
1008:31ad  1e               PUSH DS
1008:31ae  68d21d           PUSH 0x1dd2
1008:31b1  9afe120010       CALLF 0x1000:12fe
1008:31b6  83c406           ADD SP,0x6
1008:31b9  8bf0             MOV SI,AX
1008:31bb  8956fe           MOV word ptr [BP + -0x2],DX
1008:31be  0bd0             OR DX,AX
1008:31c0  7419             JZ 0x1008:31db
1008:31c2  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:31c5  26c60400         MOV byte ptr ES:[SI],0x0
1008:31c9  1e               PUSH DS
1008:31ca  68d21d           PUSH 0x1dd2
1008:31cd  c41e1800         LES BX,[0x18]
1008:31d1  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:31d6  9a70311010       CALLF 0x1010:3170
LAB_1008_31db:
1008:31db  6a02             PUSH 0x2
1008:31dd  c41e1800         LES BX,[0x18]
1008:31e1  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1008:31e6  9ab4231010       CALLF 0x1010:23b4
1008:31eb  6a5c             PUSH 0x5c
1008:31ed  1e               PUSH DS
1008:31ee  68ca1c           PUSH 0x1cca
1008:31f1  9afe120010       CALLF 0x1000:12fe
1008:31f6  83c406           ADD SP,0x6
1008:31f9  8bf0             MOV SI,AX
1008:31fb  8956fe           MOV word ptr [BP + -0x2],DX
1008:31fe  0bd0             OR DX,AX
1008:3200  7419             JZ 0x1008:321b
1008:3202  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:3205  26c60400         MOV byte ptr ES:[SI],0x0
1008:3209  1e               PUSH DS
1008:320a  68ca1c           PUSH 0x1cca
1008:320d  c41e1800         LES BX,[0x18]
1008:3211  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:3216  9af2311010       CALLF 0x1010:31f2
LAB_1008_321b:
1008:321b  1e               PUSH DS
1008:321c  68461c           PUSH 0x1c46
1008:321f  c41e1800         LES BX,[0x18]
1008:3223  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1008:3228  9aa2d00810       CALLF 0x1008:d0a2
1008:322d  6a5c             PUSH 0x5c
1008:322f  1e               PUSH DS
1008:3230  68561e           PUSH 0x1e56
1008:3233  9afe120010       CALLF 0x1000:12fe
1008:3238  83c406           ADD SP,0x6
1008:323b  8bf0             MOV SI,AX
1008:323d  8956fe           MOV word ptr [BP + -0x2],DX
1008:3240  0bd0             OR DX,AX
1008:3242  7419             JZ 0x1008:325d
1008:3244  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:3247  26c60400         MOV byte ptr ES:[SI],0x0
1008:324b  1e               PUSH DS
1008:324c  68561e           PUSH 0x1e56
1008:324f  c41e1800         LES BX,[0x18]
1008:3253  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:3258  9a0c321010       CALLF 0x1010:320c
LAB_1008_325d:
1008:325d  6a5c             PUSH 0x5c
1008:325f  1e               PUSH DS
1008:3260  68da1e           PUSH 0x1eda
1008:3263  9afe120010       CALLF 0x1000:12fe
1008:3268  83c406           ADD SP,0x6
1008:326b  8946fc           MOV word ptr [BP + -0x4],AX
1008:326e  8956fe           MOV word ptr [BP + -0x2],DX
1008:3271  0bd0             OR DX,AX
1008:3273  7455             JZ 0x1008:32ca
1008:3275  8bd8             MOV BX,AX
1008:3277  8b4efe           MOV CX,word ptr [BP + -0x2]
1008:327a  43               INC BX
1008:327b  8bfb             MOV DI,BX
1008:327d  8db6f4fe         LEA SI,[BP + 0xfef4]
1008:3281  8ec1             MOV ES,CX
1008:3283  1e               PUSH DS
1008:3284  b9ffff           MOV CX,0xffff
1008:3287  33c0             XOR AX,AX
1008:3289  f2ae             SCASB.REPNE ES:DI
1008:328b  f7d1             NOT CX
1008:328d  2bf9             SUB DI,CX
1008:328f  87fe             XCHG SI,DI
1008:3291  1e               PUSH DS
1008:3292  06               PUSH ES
1008:3293  1f               POP DS
1008:3294  07               POP ES
1008:3295  d1e9             SHR CX,0x1
1008:3297  f3a5             MOVSW.REP ES:DI,SI
1008:3299  13c9             ADC CX,CX
1008:329b  f3a4             MOVSB.REP ES:DI,SI
1008:329d  1f               POP DS
1008:329e  c45efc           LES BX,[BP + -0x4]
1008:32a1  268807           MOV byte ptr ES:[BX],AL
1008:32a4  1e               PUSH DS
1008:32a5  68da1e           PUSH 0x1eda
1008:32a8  c41e1800         LES BX,[0x18]
1008:32ac  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:32b1  9a26321010       CALLF 0x1010:3226
1008:32b6  8d86f4fe         LEA AX,[BP + 0xfef4]
1008:32ba  16               PUSH SS
1008:32bb  50               PUSH AX
1008:32bc  c41e1800         LES BX,[0x18]
1008:32c0  6626ff7718       PUSH dword ptr ES:[BX + 0x18]
1008:32c5  9a849a1010       CALLF 0x1010:9a84
LAB_1008_32ca:
1008:32ca  b80100           MOV AX,0x1
1008:32cd  a3e600           MOV [0xe6],AX
1008:32d0  5e               POP SI
1008:32d1  5f               POP DI
1008:32d2  c9               LEAVE
1008:32d3  ca0a00           RETF 0xa
LAB_1008_32d6:
1008:32d6  ff760e           PUSH word ptr [BP + 0xe]
1008:32d9  6a00             PUSH 0x0
1008:32db  9a6801f012       CALLF 0x12f0:0168
1008:32e0  e920fd           JMP 0x1008:3003
LAB_1008_32e4:
1008:32e4  6633c0           XOR EAX,EAX
1008:32e7  66b912000000     MOV ECX,0x12
1008:32ed  8dbe78ff         LEA DI,[BP + 0xff78]
1008:32f1  f366ab           STOSD.REP ES:DI
1008:32f4  c78678ff4800     MOV word ptr [BP + 0xff78],0x48
1008:32fa  89867aff         MOV word ptr [BP + 0xff7a],AX
1008:32fe  8b0e2400         MOV CX,word ptr [0x24]
1008:3302  898e7cff         MOV word ptr [BP + 0xff7c],CX
1008:3306  c746802a3c       MOV word ptr [BP + -0x80],0x3c2a
1008:330b  c746820810       MOV word ptr [BP + -0x7e],0x1008
1008:3310  b9561e           MOV CX,0x1e56
1008:3313  894e90           MOV word ptr [BP + -0x70],CX
1008:3316  8c5e92           MOV word ptr [BP + -0x6e],DS
1008:3319  c746948300       MOV word ptr [BP + -0x6c],0x83
1008:331e  894696           MOV word ptr [BP + -0x6a],AX
1008:3321  c746a4443c       MOV word ptr [BP + -0x5c],0x3c44
1008:3326  c746a60810       MOV word ptr [BP + -0x5a],0x1008
1008:332b  c746a80018       MOV word ptr [BP + -0x58],0x1800
1008:3330  8946aa           MOV word ptr [BP + -0x56],AX
1008:3333  8d8e78ff         LEA CX,[BP + 0xff78]
1008:3337  16               PUSH SS
1008:3338  51               PUSH CX
1008:3339  9aec01f012       CALLF 0x12f0:01ec
1008:333e  3d0100           CMP AX,0x1
1008:3341  1bf6             SBB SI,SI
1008:3343  46               INC SI
1008:3344  0f848900         JZ 0x1008:33d1
1008:3348  ff760e           PUSH word ptr [BP + 0xe]
1008:334b  680304           PUSH 0x403
1008:334e  9a7001f012       CALLF 0x12f0:0170
1008:3353  50               PUSH AX
1008:3354  1e               PUSH DS
1008:3355  68561e           PUSH 0x1e56
1008:3358  eb72             JMP 0x1008:33cc
LAB_1008_335a:
1008:335a  6633c0           XOR EAX,EAX
1008:335d  66b912000000     MOV ECX,0x12
1008:3363  8dbe78ff         LEA DI,[BP + 0xff78]
1008:3367  f366ab           STOSD.REP ES:DI
1008:336a  c78678ff4800     MOV word ptr [BP + 0xff78],0x48
1008:3370  89867aff         MOV word ptr [BP + 0xff7a],AX
1008:3374  8b0e2400         MOV CX,word ptr [0x24]
1008:3378  898e7cff         MOV word ptr [BP + 0xff7c],CX
1008:337c  c746802a3c       MOV word ptr [BP + -0x80],0x3c2a
1008:3381  c746820810       MOV word ptr [BP + -0x7e],0x1008
1008:3386  b9da1e           MOV CX,0x1eda
1008:3389  894e90           MOV word ptr [BP + -0x70],CX
1008:338c  8c5e92           MOV word ptr [BP + -0x6e],DS
1008:338f  c746948300       MOV word ptr [BP + -0x6c],0x83
1008:3394  894696           MOV word ptr [BP + -0x6a],AX
1008:3397  c746a4503c       MOV word ptr [BP + -0x5c],0x3c50
1008:339c  c746a60810       MOV word ptr [BP + -0x5a],0x1008
1008:33a1  c746a80018       MOV word ptr [BP + -0x58],0x1800
1008:33a6  8946aa           MOV word ptr [BP + -0x56],AX
1008:33a9  8d8e78ff         LEA CX,[BP + 0xff78]
1008:33ad  16               PUSH SS
1008:33ae  51               PUSH CX
1008:33af  9aec01f012       CALLF 0x12f0:01ec
1008:33b4  3d0100           CMP AX,0x1
1008:33b7  1bf6             SBB SI,SI
1008:33b9  46               INC SI
1008:33ba  7415             JZ 0x1008:33d1
1008:33bc  ff760e           PUSH word ptr [BP + 0xe]
1008:33bf  680404           PUSH 0x404
1008:33c2  9a7001f012       CALLF 0x12f0:0170
1008:33c7  50               PUSH AX
1008:33c8  1e               PUSH DS
1008:33c9  68da1e           PUSH 0x1eda
LAB_1008_33cc:
1008:33cc  9a1401f012       CALLF 0x12f0:0114
LAB_1008_33d1:
1008:33d1  33c0             XOR AX,AX
1008:33d3  5e               POP SI
1008:33d4  5f               POP DI
1008:33d5  c9               LEAVE
1008:33d6  ca0a00           RETF 0xa

; ==== ?VARDLG@@ZCHIIGJ@Z ====
1008:33da  c83c0000         ENTER 0x3c,0x0
1008:33de  57               PUSH DI
1008:33df  56               PUSH SI
1008:33e0  b80810           MOV AX,0x1008
1008:33e3  1e               PUSH DS
1008:33e4  8d7ec4           LEA DI,[BP + -0x3c]
1008:33e7  be0436           MOV SI,0x3604
1008:33ea  16               PUSH SS
1008:33eb  07               POP ES
1008:33ec  8ed8             MOV DS,AX
1008:33ee  a4               MOVSB ES:DI,SI
1008:33ef  1f               POP DS
1008:33f0  6633c0           XOR EAX,EAX
1008:33f3  66b90e000000     MOV ECX,0xe
1008:33f9  8d7ec5           LEA DI,[BP + -0x3b]
1008:33fc  f366ab           STOSD.REP ES:DI
1008:33ff  ab               STOSW ES:DI
1008:3400  aa               STOSB ES:DI
1008:3401  8b460c           MOV AX,word ptr [BP + 0xc]
1008:3404  2d1001           SUB AX,0x110
1008:3407  7475             JZ 0x1008:347e
1008:3409  48               DEC AX
1008:340a  0f858200         JNZ 0x1008:3490
1008:340e  8b460a           MOV AX,word ptr [BP + 0xa]
1008:3411  48               DEC AX
1008:3412  7406             JZ 0x1008:341a
1008:3414  48               DEC AX
1008:3415  7471             JZ 0x1008:3488
1008:3417  eb77             JMP 0x1008:3490
LAB_1008_341a:
1008:341a  8b7e0e           MOV DI,word ptr [BP + 0xe]
1008:341d  66ff361800       PUSH dword ptr [0x18]
1008:3422  9a145e0810       CALLF 0x1008:5e14
1008:3427  57               PUSH DI
1008:3428  680904           PUSH 0x409
1008:342b  8d46c4           LEA AX,[BP + -0x3c]
1008:342e  16               PUSH SS
1008:342f  50               PUSH AX
1008:3430  6a3c             PUSH 0x3c
1008:3432  9a7401f012       CALLF 0x12f0:0174
1008:3437  8d46c4           LEA AX,[BP + -0x3c]
1008:343a  16               PUSH SS
1008:343b  50               PUSH AX
1008:343c  9abe060010       CALLF 0x1000:06be
1008:3441  83c404           ADD SP,0x4
1008:3444  8bf0             MOV SI,AX
1008:3446  57               PUSH DI
1008:3447  680804           PUSH 0x408
1008:344a  8d46c4           LEA AX,[BP + -0x3c]
1008:344d  16               PUSH SS
1008:344e  50               PUSH AX
1008:344f  6a3c             PUSH 0x3c
1008:3451  9a7401f012       CALLF 0x12f0:0174
1008:3456  8d46c4           LEA AX,[BP + -0x3c]
1008:3459  16               PUSH SS
1008:345a  50               PUSH AX
1008:345b  56               PUSH SI
1008:345c  6a00             PUSH 0x0
1008:345e  c41e1800         LES BX,[0x18]
1008:3462  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:3467  9a705c1810       CALLF 0x1018:5c70
1008:346c  66ff361800       PUSH dword ptr [0x18]
1008:3471  9aac5d0810       CALLF 0x1008:5dac
1008:3476  57               PUSH DI
1008:3477  6a01             PUSH 0x1
LAB_1008_3479:
1008:3479  9a6801f012       CALLF 0x12f0:0168
LAB_1008_347e:
1008:347e  b80100           MOV AX,0x1
1008:3481  5e               POP SI
1008:3482  5f               POP DI
1008:3483  c9               LEAVE
1008:3484  ca0a00           RETF 0xa
LAB_1008_3488:
1008:3488  ff760e           PUSH word ptr [BP + 0xe]
1008:348b  6a00             PUSH 0x0
1008:348d  ebea             JMP 0x1008:3479
LAB_1008_3490:
1008:3490  33c0             XOR AX,AX
1008:3492  5e               POP SI
1008:3493  5f               POP DI
1008:3494  c9               LEAVE
1008:3495  ca0a00           RETF 0xa

; ==== app_RunDialog ====
1008:3498  55               PUSH BP
1008:3499  8bec             MOV BP,SP
1008:349b  57               PUSH DI
1008:349c  56               PUSH SI
1008:349d  33f6             XOR SI,SI
1008:349f  8b7e06           MOV DI,word ptr [BP + 0x6]
1008:34a2  66833e1c0000     CMP dword ptr [0x1c],0x0
1008:34a8  741c             JZ 0x1008:34c6
1008:34aa  57               PUSH DI
1008:34ab  c41e1c00         LES BX,[0x1c]
1008:34af  06               PUSH ES
1008:34b0  53               PUSH BX
1008:34b1  26c41f           LES BX,ES:[BX]
1008:34b4  26ff9fdc00       CALLF [BX + 0xdc]
1008:34b9  c41e1c00         LES BX,[0x1c]
1008:34bd  2639b78e01       CMP word ptr ES:[BX + 0x18e],SI
1008:34c2  0f853901         JNZ 0x1008:35ff
LAB_1008_34c6:
1008:34c6  8bc7             MOV AX,DI
1008:34c8  2d0d00           SUB AX,0xd
1008:34cb  7425             JZ 0x1008:34f2
1008:34cd  8bc7             MOV AX,DI
1008:34cf  257f00           AND AX,0x7f
1008:34d2  50               PUSH AX
1008:34d3  9a36070010       CALLF 0x1000:0736
1008:34d8  8b1e6000         MOV BX,word ptr [0x60]
1008:34dc  83c402           ADD SP,0x2
1008:34df  88872e00         MOV byte ptr [BX + 0x2e],AL
1008:34e3  ff066000         INC word ptr [0x60]
1008:34e7  8b1e6000         MOV BX,word ptr [0x60]
1008:34eb  c6872e0000       MOV byte ptr [BX + 0x2e],0x0
1008:34f0  eb03             JMP 0x1008:34f5
LAB_1008_34f2:
1008:34f2  be0100           MOV SI,0x1
LAB_1008_34f5:
1008:34f5  0bf6             OR SI,SI
1008:34f7  0f840401         JZ 0x1008:35ff
1008:34fb  833e760200       CMP word ptr [0x276],0x0
1008:3500  0f84f000         JZ 0x1008:35f4
1008:3504  bbcc3c           MOV BX,0x3ccc
1008:3507  b80810           MOV AX,0x1008
1008:350a  8bfb             MOV DI,BX
1008:350c  be2e00           MOV SI,0x2e
1008:350f  8ec0             MOV ES,AX
1008:3511  b9ffff           MOV CX,0xffff
1008:3514  33c0             XOR AX,AX
1008:3516  f2ae             SCASB.REPNE ES:DI
1008:3518  f7d1             NOT CX
1008:351a  2bf9             SUB DI,CX
1008:351c  f3a6             CMPSB.REPE ES:DI,SI
1008:351e  7405             JZ 0x1008:3525
1008:3520  1bc0             SBB AX,AX
1008:3522  1dffff           SBB AX,0xffff
LAB_1008_3525:
1008:3525  0bc0             OR AX,AX
1008:3527  7517             JNZ 0x1008:3540
1008:3529  ff362c1a         PUSH word ptr [0x1a2c]
1008:352d  50               PUSH AX
1008:352e  68bf00           PUSH 0xbf
1008:3531  ff362000         PUSH word ptr [0x20]
1008:3535  680810           PUSH 0x1008
1008:3538  68ba20           PUSH 0x20ba
1008:353b  9a6401f012       CALLF 0x12f0:0164
LAB_1008_3540:
1008:3540  bbd23c           MOV BX,0x3cd2
1008:3543  b80810           MOV AX,0x1008
1008:3546  8bfb             MOV DI,BX
1008:3548  be2e00           MOV SI,0x2e
1008:354b  8ec0             MOV ES,AX
1008:354d  b9ffff           MOV CX,0xffff
1008:3550  33c0             XOR AX,AX
1008:3552  f2ae             SCASB.REPNE ES:DI
1008:3554  f7d1             NOT CX
1008:3556  2bf9             SUB DI,CX
1008:3558  f3a6             CMPSB.REPE ES:DI,SI
1008:355a  7405             JZ 0x1008:3561
1008:355c  1bc0             SBB AX,AX
1008:355e  1dffff           SBB AX,0xffff
LAB_1008_3561:
1008:3561  0bc0             OR AX,AX
1008:3563  7517             JNZ 0x1008:357c
1008:3565  ff362c1a         PUSH word ptr [0x1a2c]
1008:3569  50               PUSH AX
1008:356a  683f01           PUSH 0x13f
1008:356d  ff362000         PUSH word ptr [0x20]
1008:3571  680810           PUSH 0x1008
1008:3574  68722d           PUSH 0x2d72
1008:3577  9a6401f012       CALLF 0x12f0:0164
LAB_1008_357c:
1008:357c  bbd83c           MOV BX,0x3cd8
1008:357f  b80810           MOV AX,0x1008
1008:3582  8bfb             MOV DI,BX
1008:3584  be2e00           MOV SI,0x2e
1008:3587  8ec0             MOV ES,AX
1008:3589  b9ffff           MOV CX,0xffff
1008:358c  33c0             XOR AX,AX
1008:358e  f2ae             SCASB.REPNE ES:DI
1008:3590  f7d1             NOT CX
1008:3592  2bf9             SUB DI,CX
1008:3594  f3a6             CMPSB.REPE ES:DI,SI
1008:3596  7405             JZ 0x1008:359d
1008:3598  1bc0             SBB AX,AX
1008:359a  1dffff           SBB AX,0xffff
LAB_1008_359d:
1008:359d  0bc0             OR AX,AX
1008:359f  7517             JNZ 0x1008:35b8
1008:35a1  ff362c1a         PUSH word ptr [0x1a2c]
1008:35a5  50               PUSH AX
1008:35a6  684001           PUSH 0x140
1008:35a9  ff362000         PUSH word ptr [0x20]
1008:35ad  680810           PUSH 0x1008
1008:35b0  681a2e           PUSH 0x2e1a
1008:35b3  9a6401f012       CALLF 0x12f0:0164
LAB_1008_35b8:
1008:35b8  bbdc3c           MOV BX,0x3cdc
1008:35bb  b80810           MOV AX,0x1008
1008:35be  8bfb             MOV DI,BX
1008:35c0  be2e00           MOV SI,0x2e
1008:35c3  8ec0             MOV ES,AX
1008:35c5  b9ffff           MOV CX,0xffff
1008:35c8  33c0             XOR AX,AX
1008:35ca  f2ae             SCASB.REPNE ES:DI
1008:35cc  f7d1             NOT CX
1008:35ce  2bf9             SUB DI,CX
1008:35d0  f3a6             CMPSB.REPE ES:DI,SI
1008:35d2  7405             JZ 0x1008:35d9
1008:35d4  1bc0             SBB AX,AX
1008:35d6  1dffff           SBB AX,0xffff
LAB_1008_35d9:
1008:35d9  0bc0             OR AX,AX
1008:35db  7517             JNZ 0x1008:35f4
1008:35dd  ff362c1a         PUSH word ptr [0x1a2c]
1008:35e1  50               PUSH AX
1008:35e2  684301           PUSH 0x143
1008:35e5  ff362000         PUSH word ptr [0x20]
1008:35e9  680810           PUSH 0x1008
1008:35ec  68da33           PUSH 0x33da
1008:35ef  9a6401f012       CALLF 0x12f0:0164
LAB_1008_35f4:
1008:35f4  c70660000000     MOV word ptr [0x60],0x0
1008:35fa  c6062e0000       MOV byte ptr [0x2e],0x0
LAB_1008_35ff:
1008:35ff  5e               POP SI
1008:3600  5f               POP DI
1008:3601  c9               LEAVE
1008:3602  cb               RETF

; ==== stage_Init ====
1008:3ce0  c8120000         ENTER 0x12,0x0
1008:3ce4  57               PUSH DI
1008:3ce5  56               PUSH SI
1008:3ce6  8b7e06           MOV DI,word ptr [BP + 0x6]
1008:3ce9  8e4608           MOV ES,word ptr [BP + 0x8]
1008:3cec  26c78504050100   MOV word ptr ES:[DI + 0x504],0x1
1008:3cf3  6626c785060500000000 MOV dword ptr ES:[DI + 0x506],0x0
1008:3cfd  b90100           MOV CX,0x1
1008:3d00  26898d0005       MOV word ptr ES:[DI + 0x500],CX
1008:3d05  26898d0205       MOV word ptr ES:[DI + 0x502],CX
1008:3d0a  668b4e0e         MOV ECX,dword ptr [BP + 0xe]
1008:3d0e  6626898d2804     MOV dword ptr ES:[DI + 0x428],ECX
1008:3d14  8b4e0c           MOV CX,word ptr [BP + 0xc]
1008:3d17  26898d2c04       MOV word ptr ES:[DI + 0x42c],CX
1008:3d1c  8b4e0a           MOV CX,word ptr [BP + 0xa]
1008:3d1f  26898d3004       MOV word ptr ES:[DI + 0x430],CX
1008:3d24  26ffb52c04       PUSH word ptr ES:[DI + 0x42c]
1008:3d29  9a3801f012       CALLF 0x12f0:0138
1008:3d2e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:3d31  2689852e04       MOV word ptr ES:[DI + 0x42e],AX
1008:3d36  33c0             XOR AX,AX
1008:3d38  2689856004       MOV word ptr ES:[DI + 0x460],AX
1008:3d3d  2689856204       MOV word ptr ES:[DI + 0x462],AX
1008:3d42  26ffb52e04       PUSH word ptr ES:[DI + 0x42e]
1008:3d47  6a0a             PUSH 0xa
1008:3d49  9ac800f012       CALLF 0x12f0:00c8
1008:3d4e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:3d51  2689856a04       MOV word ptr ES:[DI + 0x46a],AX
1008:3d56  26ffb52e04       PUSH word ptr ES:[DI + 0x42e]
1008:3d5b  6a08             PUSH 0x8
1008:3d5d  9ac800f012       CALLF 0x12f0:00c8
1008:3d62  8e4608           MOV ES,word ptr [BP + 0x8]
1008:3d65  2689856804       MOV word ptr ES:[DI + 0x468],AX
1008:3d6a  2d8002           SUB AX,0x280
1008:3d6d  99               CWD
1008:3d6e  2bc2             SUB AX,DX
1008:3d70  d1f8             SAR AX,0x1
1008:3d72  2689856404       MOV word ptr ES:[DI + 0x464],AX
1008:3d77  268b856a04       MOV AX,word ptr ES:[DI + 0x46a]
1008:3d7c  2de001           SUB AX,0x1e0
1008:3d7f  99               CWD
1008:3d80  2bc2             SUB AX,DX
1008:3d82  d1f8             SAR AX,0x1
1008:3d84  2689856604       MOV word ptr ES:[DI + 0x466],AX
1008:3d89  666a00           PUSH 0x0
1008:3d8c  666a00           PUSH 0x0
1008:3d8f  9abc00f012       CALLF 0x12f0:00bc
1008:3d94  8e4608           MOV ES,word ptr [BP + 0x8]
1008:3d97  2689853404       MOV word ptr ES:[DI + 0x434],AX
1008:3d9c  666a00           PUSH 0x0
1008:3d9f  666a00           PUSH 0x0
1008:3da2  9abc00f012       CALLF 0x12f0:00bc
1008:3da7  8e4608           MOV ES,word ptr [BP + 0x8]
1008:3daa  2689853604       MOV word ptr ES:[DI + 0x436],AX
1008:3daf  8d854004         LEA AX,[DI + 0x440]
1008:3db3  06               PUSH ES
1008:3db4  50               PUSH AX
1008:3db5  666a00           PUSH 0x0
1008:3db8  6668e0018002     PUSH 0x28001e0
1008:3dbe  9a4401f012       CALLF 0x12f0:0144
1008:3dc3  8bc7             MOV AX,DI
1008:3dc5  8b5608           MOV DX,word ptr [BP + 0x8]
1008:3dc8  053804           ADD AX,0x438
1008:3dcb  52               PUSH DX
1008:3dcc  50               PUSH AX
1008:3dcd  9a4801f012       CALLF 0x12f0:0148
1008:3dd2  8bc7             MOV AX,DI
1008:3dd4  8b5608           MOV DX,word ptr [BP + 0x8]
1008:3dd7  051605           ADD AX,0x516
1008:3dda  52               PUSH DX
1008:3ddb  50               PUSH AX
1008:3ddc  9a4801f012       CALLF 0x12f0:0148
1008:3de1  33c0             XOR AX,AX
1008:3de3  8e4608           MOV ES,word ptr [BP + 0x8]
1008:3de6  2689851405       MOV word ptr ES:[DI + 0x514],AX
1008:3deb  2689850c05       MOV word ptr ES:[DI + 0x50c],AX
1008:3df0  2689850a05       MOV word ptr ES:[DI + 0x50a],AX
1008:3df5  6626c7850e0500000000 MOV dword ptr ES:[DI + 0x50e],0x0
1008:3dff  2689851205       MOV word ptr ES:[DI + 0x512],AX
1008:3e04  2689851e29       MOV word ptr ES:[DI + 0x291e],AX
1008:3e09  2689852229       MOV word ptr ES:[DI + 0x2922],AX
1008:3e0e  2689852029       MOV word ptr ES:[DI + 0x2920],AX
1008:3e13  8946f2           MOV word ptr [BP + -0xe],AX
1008:3e16  8d85e851         LEA AX,[DI + 0x51e8]
1008:3e1a  8946fc           MOV word ptr [BP + -0x4],AX
1008:3e1d  8c46fe           MOV word ptr [BP + -0x2],ES
1008:3e20  8d85c856         LEA AX,[DI + 0x56c8]
1008:3e24  8946f8           MOV word ptr [BP + -0x8],AX
1008:3e27  8c46fa           MOV word ptr [BP + -0x6],ES
1008:3e2a  8d85e85e         LEA AX,[DI + 0x5ee8]
1008:3e2e  8946f4           MOV word ptr [BP + -0xc],AX
1008:3e31  8c46f6           MOV word ptr [BP + -0xa],ES
LAB_1008_3e34:
1008:3e34  c45efc           LES BX,[BP + -0x4]
1008:3e37  26c78720490000   MOV word ptr ES:[BX + 0x4920],0x0
1008:3e3e  c45ef8           LES BX,[BP + -0x8]
1008:3e41  662bc0           SUB EAX,EAX
1008:3e44  662689871045     MOV dword ptr ES:[BX + 0x4510],EAX
1008:3e4a  c45efc           LES BX,[BP + -0x4]
1008:3e4d  26898710f7       MOV word ptr ES:[BX + 0xf710],AX
1008:3e52  c45ef8           LES BX,[BP + -0x8]
1008:3e55  6626898700f3     MOV dword ptr ES:[BX + 0xf300],EAX
1008:3e5b  c45ef8           LES BX,[BP + -0x8]
1008:3e5e  66268987a0f4     MOV dword ptr ES:[BX + 0xf4a0],EAX
1008:3e64  c45ef8           LES BX,[BP + -0x8]
1008:3e67  6626898740f6     MOV dword ptr ES:[BX + 0xf640],EAX
1008:3e6d  99               CWD
1008:3e6e  c45ef8           LES BX,[BP + -0x8]
1008:3e71  268907           MOV word ptr ES:[BX],AX
1008:3e74  26895702         MOV word ptr ES:[BX + 0x2],DX
1008:3e78  c45ef8           LES BX,[BP + -0x8]
1008:3e7b  26898760fe       MOV word ptr ES:[BX + 0xfe60],AX
1008:3e80  26899762fe       MOV word ptr ES:[BX + 0xfe62],DX
1008:3e85  c45ef8           LES BX,[BP + -0x8]
1008:3e88  26c787a0010004   MOV word ptr ES:[BX + 0x1a0],0x400
1008:3e8f  268987a201       MOV word ptr ES:[BX + 0x1a2],AX
1008:3e94  bef410           MOV SI,0x10f4
1008:3e97  c47ef4           LES DI,[BP + -0xc]
1008:3e9a  66a5             MOVSD ES:DI,SI
1008:3e9c  66a5             MOVSD ES:DI,SI
1008:3e9e  8b46f4           MOV AX,word ptr [BP + -0xc]
1008:3ea1  8bd8             MOV BX,AX
1008:3ea3  8cc2             MOV DX,ES
1008:3ea5  1e               PUSH DS
1008:3ea6  8dbfc0fc         LEA DI,[BX + 0xfcc0]
1008:3eaa  8bf0             MOV SI,AX
1008:3eac  8eda             MOV DS,DX
1008:3eae  66a5             MOVSD ES:DI,SI
1008:3eb0  66a5             MOVSD ES:DI,SI
1008:3eb2  1f               POP DS
1008:3eb3  8bd8             MOV BX,AX
1008:3eb5  8dbf4003         LEA DI,[BX + 0x340]
1008:3eb9  befc10           MOV SI,0x10fc
1008:3ebc  66a5             MOVSD ES:DI,SI
1008:3ebe  66a5             MOVSD ES:DI,SI
1008:3ec0  66b800000000     MOV EAX,0x0
1008:3ec6  c45ef8           LES BX,[BP + -0x8]
1008:3ec9  662689874010     MOV dword ptr ES:[BX + 0x1040],EAX
1008:3ecf  c45ef8           LES BX,[BP + -0x8]
1008:3ed2  66268987a00e     MOV dword ptr ES:[BX + 0xea0],EAX
1008:3ed8  c45efc           LES BX,[BP + -0x4]
1008:3edb  268907           MOV word ptr ES:[BX],AX
1008:3ede  c45efc           LES BX,[BP + -0x4]
1008:3ee1  26898730ff       MOV word ptr ES:[BX + 0xff30],AX
1008:3ee6  c45efc           LES BX,[BP + -0x4]
1008:3ee9  2689877002       MOV word ptr ES:[BX + 0x270],AX
1008:3eee  c45efc           LES BX,[BP + -0x4]
1008:3ef1  268987a001       MOV word ptr ES:[BX + 0x1a0],AX
1008:3ef6  c45efc           LES BX,[BP + -0x4]
1008:3ef9  268987d000       MOV word ptr ES:[BX + 0xd0],AX
1008:3efe  99               CWD
1008:3eff  c45ef8           LES BX,[BP + -0x8]
1008:3f02  2689878013       MOV word ptr ES:[BX + 0x1380],AX
1008:3f07  2689978213       MOV word ptr ES:[BX + 0x1382],DX
1008:3f0c  c45ef8           LES BX,[BP + -0x8]
1008:3f0f  268987e011       MOV word ptr ES:[BX + 0x11e0],AX
1008:3f14  268997e211       MOV word ptr ES:[BX + 0x11e2],DX
1008:3f19  c45efc           LES BX,[BP + -0x4]
1008:3f1c  2689873040       MOV word ptr ES:[BX + 0x4030],AX
1008:3f21  c45efc           LES BX,[BP + -0x4]
1008:3f24  268987603f       MOV word ptr ES:[BX + 0x3f60],AX
1008:3f29  c45efc           LES BX,[BP + -0x4]
1008:3f2c  268987d041       MOV word ptr ES:[BX + 0x41d0],AX
1008:3f31  c45efc           LES BX,[BP + -0x4]
1008:3f34  2689870041       MOV word ptr ES:[BX + 0x4100],AX
1008:3f39  c45efc           LES BX,[BP + -0x4]
1008:3f3c  2689874044       MOV word ptr ES:[BX + 0x4440],AX
1008:3f41  c45efc           LES BX,[BP + -0x4]
1008:3f44  2689877043       MOV word ptr ES:[BX + 0x4370],AX
1008:3f49  c45efc           LES BX,[BP + -0x4]
1008:3f4c  268987a042       MOV word ptr ES:[BX + 0x42a0],AX
1008:3f51  c45efc           LES BX,[BP + -0x4]
1008:3f54  2689875048       MOV word ptr ES:[BX + 0x4850],AX
1008:3f59  c45efc           LES BX,[BP + -0x4]
1008:3f5c  268987e045       MOV word ptr ES:[BX + 0x45e0],AX
1008:3f61  c45efc           LES BX,[BP + -0x4]
1008:3f64  2689871045       MOV word ptr ES:[BX + 0x4510],AX
1008:3f69  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1008:3f6d  05c016           ADD AX,0x16c0
1008:3f70  6650             PUSH EAX
1008:3f72  9a4801f012       CALLF 0x12f0:0148
1008:3f77  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1008:3f7b  80c41a           ADD AH,0x1a
1008:3f7e  6650             PUSH EAX
1008:3f80  9a4801f012       CALLF 0x12f0:0148
1008:3f85  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1008:3f89  05401d           ADD AX,0x1d40
1008:3f8c  6650             PUSH EAX
1008:3f8e  9a4801f012       CALLF 0x12f0:0148
1008:3f93  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1008:3f97  058020           ADD AX,0x2080
1008:3f9a  6650             PUSH EAX
1008:3f9c  9a4801f012       CALLF 0x12f0:0148
1008:3fa1  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1008:3fa5  05c023           ADD AX,0x23c0
1008:3fa8  6650             PUSH EAX
1008:3faa  668b4606         MOV EAX,dword ptr [BP + 0x6]
1008:3fae  054004           ADD AX,0x440
1008:3fb1  6650             PUSH EAX
1008:3fb3  9a4c01f012       CALLF 0x12f0:014c
1008:3fb8  c45ef8           LES BX,[BP + -0x8]
1008:3fbb  6626c787d04100000000 MOV dword ptr ES:[BX + 0x41d0],0x0
1008:3fc5  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:3fc8  99               CWD
1008:3fc9  c45ef8           LES BX,[BP + -0x8]
1008:3fcc  2689874003       MOV word ptr ES:[BX + 0x340],AX
1008:3fd1  2689974203       MOV word ptr ES:[BX + 0x342],DX
1008:3fd6  c45ef8           LES BX,[BP + -0x8]
1008:3fd9  268987c016       MOV word ptr ES:[BX + 0x16c0],AX
1008:3fde  268997c216       MOV word ptr ES:[BX + 0x16c2],DX
1008:3fe3  c45ef8           LES BX,[BP + -0x8]
1008:3fe6  6626c787201500040000 MOV dword ptr ES:[BX + 0x1520],0x400
1008:3ff0  c45efc           LES BX,[BP + -0x4]
1008:3ff3  26c787c0fc0000   MOV word ptr ES:[BX + 0xfcc0],0x0
1008:3ffa  c45ef8           LES BX,[BP + -0x8]
1008:3ffd  6626c787b0f800000000 MOV dword ptr ES:[BX + 0xf8b0],0x0
1008:4007  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:400a  c45efc           LES BX,[BP + -0x4]
1008:400d  268987f022       MOV word ptr ES:[BX + 0x22f0],AX
1008:4012  c45ef8           LES BX,[BP + -0x8]
1008:4015  662bc0           SUB EAX,EAX
1008:4018  662689876018     MOV dword ptr ES:[BX + 0x1860],EAX
1008:401e  c45efc           LES BX,[BP + -0x4]
1008:4021  2689875021       MOV word ptr ES:[BX + 0x2150],AX
1008:4026  c45efc           LES BX,[BP + -0x4]
1008:4029  2689872022       MOV word ptr ES:[BX + 0x2220],AX
1008:402e  c45efc           LES BX,[BP + -0x4]
1008:4031  26898730d8       MOV word ptr ES:[BX + 0xd830],AX
1008:4036  c45efc           LES BX,[BP + -0x4]
1008:4039  26898740dc       MOV word ptr ES:[BX + 0xdc40],AX
1008:403e  c45efc           LES BX,[BP + -0x4]
1008:4041  26898770e8       MOV word ptr ES:[BX + 0xe870],AX
1008:4046  c45efc           LES BX,[BP + -0x4]
1008:4049  26898740e9       MOV word ptr ES:[BX + 0xe940],AX
1008:404e  c45ef8           LES BX,[BP + -0x8]
1008:4051  6626898750ed     MOV dword ptr ES:[BX + 0xed50],EAX
1008:4057  c45efc           LES BX,[BP + -0x4]
1008:405a  26898770db       MOV word ptr ES:[BX + 0xdb70],AX
1008:405f  c45efc           LES BX,[BP + -0x4]
1008:4062  26898710dd       MOV word ptr ES:[BX + 0xdd10],AX
1008:4067  c45efc           LES BX,[BP + -0x4]
1008:406a  26898720e1       MOV word ptr ES:[BX + 0xe120],AX
1008:406f  c45efc           LES BX,[BP + -0x4]
1008:4072  26898790e3       MOV word ptr ES:[BX + 0xe390],AX
1008:4077  c45efc           LES BX,[BP + -0x4]
1008:407a  26898700e6       MOV word ptr ES:[BX + 0xe600],AX
1008:407f  c45efc           LES BX,[BP + -0x4]
1008:4082  268987a0e7       MOV word ptr ES:[BX + 0xe7a0],AX
1008:4087  c45efc           LES BX,[BP + -0x4]
1008:408a  26898760d7       MOV word ptr ES:[BX + 0xd760],AX
1008:408f  c45efc           LES BX,[BP + -0x4]
1008:4092  26898700d9       MOV word ptr ES:[BX + 0xd900],AX
1008:4097  c45efc           LES BX,[BP + -0x4]
1008:409a  26898710ea       MOV word ptr ES:[BX + 0xea10],AX
1008:409f  c45efc           LES BX,[BP + -0x4]
1008:40a2  26898760f1       MOV word ptr ES:[BX + 0xf160],AX
1008:40a7  8346fc02         ADD word ptr [BP + -0x4],0x2
1008:40ab  8346f804         ADD word ptr [BP + -0x8],0x4
1008:40af  8346f408         ADD word ptr [BP + -0xc],0x8
1008:40b3  ff46f2           INC word ptr [BP + -0xe]
1008:40b6  837ef268         CMP word ptr [BP + -0xe],0x68
1008:40ba  0f8c76fd         JL 0x1008:3e34
1008:40be  c47e06           LES DI,[BP + 0x6]
1008:40c1  b80180           MOV AX,0x8001
1008:40c4  2689855854       MOV word ptr ES:[DI + 0x5458],AX
1008:40c9  baffff           MOV DX,0xffff
1008:40cc  268985085a       MOV word ptr ES:[DI + 0x5a08],AX
1008:40d1  2689950a5a       MOV word ptr ES:[DI + 0x5a0a],DX
1008:40d6  268985886d       MOV word ptr ES:[DI + 0x6d88],AX
1008:40db  2689958a6d       MOV word ptr ES:[DI + 0x6d8a],DX
1008:40e0  662bc0           SUB EAX,EAX
1008:40e3  66268985d404     MOV dword ptr ES:[DI + 0x4d4],EAX
1008:40e9  66268985d004     MOV dword ptr ES:[DI + 0x4d0],EAX
1008:40ef  268985d804       MOV word ptr ES:[DI + 0x4d8],AX
1008:40f4  268985da04       MOV word ptr ES:[DI + 0x4da],AX
1008:40f9  662bc9           SUB ECX,ECX
1008:40fc  6626898de004     MOV dword ptr ES:[DI + 0x4e0],ECX
1008:4102  6626898ddc04     MOV dword ptr ES:[DI + 0x4dc],ECX
1008:4108  6626898de404     MOV dword ptr ES:[DI + 0x4e4],ECX
1008:410e  268985ea04       MOV word ptr ES:[DI + 0x4ea],AX
1008:4113  268985e804       MOV word ptr ES:[DI + 0x4e8],AX
1008:4118  268985ec04       MOV word ptr ES:[DI + 0x4ec],AX
1008:411d  8d85200d         LEA AX,[DI + 0xd20]
1008:4121  8cc1             MOV CX,ES
1008:4123  8bf0             MOV SI,AX
1008:4125  8ed9             MOV DS,CX
1008:4127  b90001           MOV CX,0x100
LAB_1008_412a:
1008:412a  32c0             XOR AL,AL
1008:412c  8804             MOV byte ptr [SI],AL
1008:412e  8d5cff           LEA BX,[SI + -0x1]
1008:4131  8807             MOV byte ptr [BX],AL
1008:4133  8d5cfe           LEA BX,[SI + -0x2]
1008:4136  8807             MOV byte ptr [BX],AL
1008:4138  88840004         MOV byte ptr [SI + 0x400],AL
1008:413c  8884ff03         MOV byte ptr [SI + 0x3ff],AL
1008:4140  8884fe03         MOV byte ptr [SI + 0x3fe],AL
1008:4144  88840008         MOV byte ptr [SI + 0x800],AL
1008:4148  8884ff07         MOV byte ptr [SI + 0x7ff],AL
1008:414c  8884fe07         MOV byte ptr [SI + 0x7fe],AL
1008:4150  88840108         MOV byte ptr [SI + 0x801],AL
1008:4154  88840104         MOV byte ptr [SI + 0x401],AL
1008:4158  884401           MOV byte ptr [SI + 0x1],AL
1008:415b  83c604           ADD SI,0x4
1008:415e  49               DEC CX
1008:415f  75c9             JNZ 0x1008:412a
1008:4161  33ff             XOR DI,DI
1008:4163  8b4606           MOV AX,word ptr [BP + 0x6]
1008:4166  8b5608           MOV DX,word ptr [BP + 0x8]
1008:4169  051e1d           ADD AX,0x1d1e
1008:416c  8bd8             MOV BX,AX
1008:416e  8ec2             MOV ES,DX
LAB_1008_4170:
1008:4170  b8ffff           MOV AX,0xffff
1008:4173  268907           MOV word ptr ES:[BX],AX
1008:4176  8db700fe         LEA SI,[BX + 0xfe00]
1008:417a  268904           MOV word ptr ES:[SI],AX
1008:417d  8db700fc         LEA SI,[BX + 0xfc00]
1008:4181  268904           MOV word ptr ES:[SI],AX
1008:4184  8b4606           MOV AX,word ptr [BP + 0x6]
1008:4187  8b5608           MOV DX,word ptr [BP + 0x8]
1008:418a  03c7             ADD AX,DI
1008:418c  051e1f           ADD AX,0x1f1e
1008:418f  8946fc           MOV word ptr [BP + -0x4],AX
1008:4192  8eda             MOV DS,DX
1008:4194  c746fa0a00       MOV word ptr [BP + -0x6],0xa
1008:4199  895ef6           MOV word ptr [BP + -0xa],BX
1008:419c  8bd8             MOV BX,AX
1008:419e  8b4efa           MOV CX,word ptr [BP + -0x6]
1008:41a1  8c46f8           MOV word ptr [BP + -0x8],ES
1008:41a4  897ef2           MOV word ptr [BP + -0xe],DI
LAB_1008_41a7:
1008:41a7  8bc7             MOV AX,DI
1008:41a9  8807             MOV byte ptr [BX],AL
1008:41ab  80c701           ADD BH,0x1
1008:41ae  49               DEC CX
1008:41af  75f6             JNZ 0x1008:41a7
1008:41b1  16               PUSH SS
1008:41b2  1f               POP DS
1008:41b3  8b5ef6           MOV BX,word ptr [BP + -0xa]
1008:41b6  83c302           ADD BX,0x2
1008:41b9  47               INC DI
1008:41ba  81ff0001         CMP DI,0x100
1008:41be  7d06             JGE 0x1008:41c6
1008:41c0  8e46f8           MOV ES,word ptr [BP + -0x8]
1008:41c3  ebab             JMP 0x1008:4170
LAB_1008_41c6:
1008:41c6  8b7e06           MOV DI,word ptr [BP + 0x6]
1008:41c9  666800000a00     PUSH 0xa0000
1008:41cf  666800800700     PUSH 0x78000
1008:41d5  666a00           PUSH 0x0
1008:41d8  666800000a00     PUSH 0xa0000
1008:41de  666a00           PUSH 0x0
1008:41e1  666a00           PUSH 0x0
1008:41e4  666800000a00     PUSH 0xa0000
1008:41ea  666800800700     PUSH 0x78000
1008:41f0  666800040000     PUSH 0x400
1008:41f6  ff7608           PUSH word ptr [BP + 0x8]
1008:41f9  57               PUSH DI
1008:41fa  9a644c0810       CALLF 0x1008:4c64
1008:41ff  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4202  662bc0           SUB EAX,EAX
1008:4205  662689856865     MOV dword ptr ES:[DI + 0x6568],EAX
1008:420b  662689850867     MOV dword ptr ES:[DI + 0x6708],EAX
1008:4211  26c78518518002   MOV word ptr ES:[DI + 0x5118],0x280
1008:4218  8d85a875         LEA AX,[DI + 0x75a8]
1008:421c  06               PUSH ES
1008:421d  50               PUSH AX
1008:421e  666a00           PUSH 0x0
1008:4221  688002           PUSH 0x280
1008:4224  b8e001           MOV AX,0x1e0
1008:4227  268985e851       MOV word ptr ES:[DI + 0x51e8],AX
1008:422c  50               PUSH AX
1008:422d  9a4401f012       CALLF 0x12f0:0144
1008:4232  8bc7             MOV AX,DI
1008:4234  8b5608           MOV DX,word ptr [BP + 0x8]
1008:4237  05e878           ADD AX,0x78e8
1008:423a  52               PUSH DX
1008:423b  50               PUSH AX
1008:423c  666a00           PUSH 0x0
1008:423f  6668e0018002     PUSH 0x28001e0
1008:4245  9a4401f012       CALLF 0x12f0:0144
1008:424a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:424d  26c785a84e8b00   MOV word ptr ES:[DI + 0x4ea8],0x8b
1008:4254  666804004000     PUSH 0x400004
1008:425a  6800b0           PUSH -0x5000
1008:425d  9a1800f012       CALLF 0x12f0:0018
1008:4262  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4265  2689855004       MOV word ptr ES:[DI + 0x450],AX
1008:426a  50               PUSH AX
1008:426b  9a2400f012       CALLF 0x12f0:0024
1008:4270  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4273  2689855204       MOV word ptr ES:[DI + 0x452],AX
1008:4278  2689955404       MOV word ptr ES:[DI + 0x454],DX
1008:427d  6626c785560480020000 MOV dword ptr ES:[DI + 0x456],0x280
1008:4287  6626c70528000000 MOV dword ptr ES:[DI],0x28
1008:428f  6626c7450480020000 MOV dword ptr ES:[DI + 0x4],0x280
1008:4298  6626c74508e0010000 MOV dword ptr ES:[DI + 0x8],0x1e0
1008:42a1  6626c7450c01000800 MOV dword ptr ES:[DI + 0xc],0x80001
1008:42aa  662bc0           SUB EAX,EAX
1008:42ad  6626894510       MOV dword ptr ES:[DI + 0x10],EAX
1008:42b2  6626c7451400b00400 MOV dword ptr ES:[DI + 0x14],0x4b000
1008:42bb  6626894518       MOV dword ptr ES:[DI + 0x18],EAX
1008:42c0  662689451c       MOV dword ptr ES:[DI + 0x1c],EAX
1008:42c5  26c745200001     MOV word ptr ES:[DI + 0x20],0x100
1008:42cb  26894522         MOV word ptr ES:[DI + 0x22],AX
1008:42cf  6626894524       MOV dword ptr ES:[DI + 0x24],EAX
1008:42d4  8946f2           MOV word ptr [BP + -0xe],AX
1008:42d7  8d4528           LEA AX,[DI + 0x28]
1008:42da  8b4e08           MOV CX,word ptr [BP + 0x8]
1008:42dd  8bf0             MOV SI,AX
1008:42df  8ed9             MOV DS,CX
1008:42e1  c746fe0001       MOV word ptr [BP + -0x2],0x100
1008:42e6  8b4efe           MOV CX,word ptr [BP + -0x2]
LAB_1008_42e9:
1008:42e9  32c0             XOR AL,AL
1008:42eb  8804             MOV byte ptr [SI],AL
1008:42ed  884401           MOV byte ptr [SI + 0x1],AL
1008:42f0  884402           MOV byte ptr [SI + 0x2],AL
1008:42f3  884403           MOV byte ptr [SI + 0x3],AL
1008:42f6  83c604           ADD SI,0x4
1008:42f9  49               DEC CX
1008:42fa  75ed             JNZ 0x1008:42e9
1008:42fc  16               PUSH SS
1008:42fd  1f               POP DS
1008:42fe  8b7e06           MOV DI,word ptr [BP + 0x6]
1008:4301  666800004000     PUSH 0x400000
1008:4307  680010           PUSH 0x1000
1008:430a  9a1800f012       CALLF 0x12f0:0018
1008:430f  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4312  2689855a04       MOV word ptr ES:[DI + 0x45a],AX
1008:4317  50               PUSH AX
1008:4318  9a2400f012       CALLF 0x12f0:0024
1008:431d  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4320  2689855c04       MOV word ptr ES:[DI + 0x45c],AX
1008:4325  2689955e04       MOV word ptr ES:[DI + 0x45e],DX
1008:432a  06               PUSH ES
1008:432b  57               PUSH DI
1008:432c  9af6a11810       CALLF 0x1018:a1f6
1008:4331  6668f5000100     PUSH 0x100f5
1008:4337  ff7608           PUSH word ptr [BP + 0x8]
1008:433a  57               PUSH DI
1008:433b  9a3a9f1810       CALLF 0x1018:9f3a
1008:4340  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4343  6626c785ee0401000000 MOV dword ptr ES:[DI + 0x4ee],0x1
1008:434d  26c785f2040100   MOV word ptr ES:[DI + 0x4f2],0x1
1008:4354  6a00             PUSH 0x0
1008:4356  06               PUSH ES
1008:4357  57               PUSH DI
1008:4358  9adaa71810       CALLF 0x1018:a7da
1008:435d  6a00             PUSH 0x0
1008:435f  ff7608           PUSH word ptr [BP + 0x8]
1008:4362  57               PUSH DI
1008:4363  9a2ca71810       CALLF 0x1018:a72c
1008:4368  9acc01f012       CALLF 0x12f0:01cc
1008:436d  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4370  2689853204       MOV word ptr ES:[DI + 0x432],AX
1008:4375  50               PUSH AX
1008:4376  26ffb52e04       PUSH word ptr ES:[DI + 0x42e]
1008:437b  26ffb56404       PUSH word ptr ES:[DI + 0x464]
1008:4380  26ffb56604       PUSH word ptr ES:[DI + 0x466]
1008:4385  06               PUSH ES
1008:4386  57               PUSH DI
1008:4387  6668e0018002     PUSH 0x28001e0
1008:438d  6a00             PUSH 0x0
1008:438f  9ad401f012       CALLF 0x12f0:01d4
1008:4394  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4397  26ffb53204       PUSH word ptr ES:[DI + 0x432]
1008:439c  6668f5000100     PUSH 0x100f5
1008:43a2  8d852215         LEA AX,[DI + 0x1522]
1008:43a6  06               PUSH ES
1008:43a7  50               PUSH AX
1008:43a8  8946ee           MOV word ptr [BP + -0x12],AX
1008:43ab  8c46f0           MOV word ptr [BP + -0x10],ES
1008:43ae  9ae401f012       CALLF 0x12f0:01e4
1008:43b3  8e4608           MOV ES,word ptr [BP + 0x8]
1008:43b6  26ffb53204       PUSH word ptr ES:[DI + 0x432]
1008:43bb  26ffb52e04       PUSH word ptr ES:[DI + 0x42e]
1008:43c0  6a00             PUSH 0x0
1008:43c2  9ae801f012       CALLF 0x12f0:01e8
1008:43c7  8e4608           MOV ES,word ptr [BP + 0x8]
1008:43ca  26ffb53004       PUSH word ptr ES:[DI + 0x430]
1008:43cf  6668f5000100     PUSH 0x100f5
1008:43d5  66ff76ee         PUSH dword ptr [BP + -0x12]
1008:43d9  9ae800f012       CALLF 0x12f0:00e8
1008:43de  8e4608           MOV ES,word ptr [BP + 0x8]
1008:43e1  26ffb53204       PUSH word ptr ES:[DI + 0x432]
1008:43e6  26ffb52e04       PUSH word ptr ES:[DI + 0x42e]
1008:43eb  6a00             PUSH 0x0
1008:43ed  9ae801f012       CALLF 0x12f0:01e8
1008:43f2  ff7608           PUSH word ptr [BP + 0x8]
1008:43f5  57               PUSH DI
1008:43f6  9a6ab01810       CALLF 0x1018:b06a
1008:43fb  8e4608           MOV ES,word ptr [BP + 0x8]
1008:43fe  26ffb53204       PUSH word ptr ES:[DI + 0x432]
1008:4403  26ffb52e04       PUSH word ptr ES:[DI + 0x42e]
1008:4408  26ffb56404       PUSH word ptr ES:[DI + 0x464]
1008:440d  26ffb56604       PUSH word ptr ES:[DI + 0x466]
1008:4412  6668e0018002     PUSH 0x28001e0
1008:4418  06               PUSH ES
1008:4419  57               PUSH DI
1008:441a  6626ffb55204     PUSH dword ptr ES:[DI + 0x452]
1008:4420  666a00           PUSH 0x0
1008:4423  6668e0018002     PUSH 0x28001e0
1008:4429  6a00             PUSH 0x0
1008:442b  9adc01f012       CALLF 0x12f0:01dc
1008:4430  33c0             XOR AX,AX
1008:4432  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4435  268985f804       MOV word ptr ES:[DI + 0x4f8],AX
1008:443a  268985f604       MOV word ptr ES:[DI + 0x4f6],AX
1008:443f  268985f404       MOV word ptr ES:[DI + 0x4f4],AX
1008:4444  268985fe04       MOV word ptr ES:[DI + 0x4fe],AX
1008:4449  268985fa04       MOV word ptr ES:[DI + 0x4fa],AX
1008:444e  268985fc04       MOV word ptr ES:[DI + 0x4fc],AX
1008:4453  8bc7             MOV AX,DI
1008:4455  8cc2             MOV DX,ES
1008:4457  5e               POP SI
1008:4458  5f               POP DI
1008:4459  c9               LEAVE
1008:445a  ca0c00           RETF 0xc

; ==== stage_Shutdown ====
1008:445e  55               PUSH BP
1008:445f  8bec             MOV BP,SP
1008:4461  57               PUSH DI
1008:4462  56               PUSH SI
1008:4463  c47606           LES SI,[BP + 0x6]
1008:4466  268bbc3204       MOV DI,word ptr ES:[SI + 0x432]
1008:446b  0bff             OR DI,DI
1008:446d  7423             JZ 0x1008:4492
1008:446f  57               PUSH DI
1008:4470  9ad801f012       CALLF 0x12f0:01d8
1008:4475  57               PUSH DI
1008:4476  6a00             PUSH 0x0
1008:4478  9ae001f012       CALLF 0x12f0:01e0
1008:447d  57               PUSH DI
1008:447e  9ad001f012       CALLF 0x12f0:01d0
1008:4483  33ff             XOR DI,DI
1008:4485  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4488  2689bc3204       MOV word ptr ES:[SI + 0x432],DI
1008:448d  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4490  eb07             JMP 0x1008:4499
LAB_1008_4492:
1008:4492  8bde             MOV BX,SI
1008:4494  2689bf3204       MOV word ptr ES:[BX + 0x432],DI
LAB_1008_4499:
1008:4499  2683bc500400     CMP word ptr ES:[SI + 0x450],0x0
1008:449f  743d             JZ 0x1008:44de
1008:44a1  662683bc520400   CMP dword ptr ES:[SI + 0x452],0x0
1008:44a8  741a             JZ 0x1008:44c4
1008:44aa  8e4608           MOV ES,word ptr [BP + 0x8]
1008:44ad  26ffb45004       PUSH word ptr ES:[SI + 0x450]
1008:44b2  9a2800f012       CALLF 0x12f0:0028
1008:44b7  8e4608           MOV ES,word ptr [BP + 0x8]
1008:44ba  6626c784520400000000 MOV dword ptr ES:[SI + 0x452],0x0
LAB_1008_44c4:
1008:44c4  8e4608           MOV ES,word ptr [BP + 0x8]
1008:44c7  26ffb45004       PUSH word ptr ES:[SI + 0x450]
1008:44cc  9a2000f012       CALLF 0x12f0:0020
1008:44d1  8e4608           MOV ES,word ptr [BP + 0x8]
1008:44d4  26c78450040000   MOV word ptr ES:[SI + 0x450],0x0
1008:44db  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_44de:
1008:44de  2683bc5a0400     CMP word ptr ES:[SI + 0x45a],0x0
1008:44e4  743a             JZ 0x1008:4520
1008:44e6  662683bc5c0400   CMP dword ptr ES:[SI + 0x45c],0x0
1008:44ed  741a             JZ 0x1008:4509
1008:44ef  8e4608           MOV ES,word ptr [BP + 0x8]
1008:44f2  26ffb45a04       PUSH word ptr ES:[SI + 0x45a]
1008:44f7  9a2800f012       CALLF 0x12f0:0028
1008:44fc  8e4608           MOV ES,word ptr [BP + 0x8]
1008:44ff  6626c7845c0400000000 MOV dword ptr ES:[SI + 0x45c],0x0
LAB_1008_4509:
1008:4509  8e4608           MOV ES,word ptr [BP + 0x8]
1008:450c  26ffb45a04       PUSH word ptr ES:[SI + 0x45a]
1008:4511  9a2000f012       CALLF 0x12f0:0020
1008:4516  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4519  26c7845a040000   MOV word ptr ES:[SI + 0x45a],0x0
LAB_1008_4520:
1008:4520  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4523  2683bc360400     CMP word ptr ES:[SI + 0x436],0x0
1008:4529  7414             JZ 0x1008:453f
1008:452b  26ffb43604       PUSH word ptr ES:[SI + 0x436]
1008:4530  9ac400f012       CALLF 0x12f0:00c4
1008:4535  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4538  26c78436040000   MOV word ptr ES:[SI + 0x436],0x0
LAB_1008_453f:
1008:453f  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4542  2683bc340400     CMP word ptr ES:[SI + 0x434],0x0
1008:4548  7414             JZ 0x1008:455e
1008:454a  26ffb43404       PUSH word ptr ES:[SI + 0x434]
1008:454f  9ac400f012       CALLF 0x12f0:00c4
1008:4554  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4557  26c78434040000   MOV word ptr ES:[SI + 0x434],0x0
LAB_1008_455e:
1008:455e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4561  26ffb42c04       PUSH word ptr ES:[SI + 0x42c]
1008:4566  26ffb42e04       PUSH word ptr ES:[SI + 0x42e]
1008:456b  9a3c01f012       CALLF 0x12f0:013c
1008:4570  33c0             XOR AX,AX
1008:4572  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4575  2689840005       MOV word ptr ES:[SI + 0x500],AX
1008:457a  2689840405       MOV word ptr ES:[SI + 0x504],AX
1008:457f  5e               POP SI
1008:4580  5f               POP DI
1008:4581  c9               LEAVE
1008:4582  ca0400           RETF 0x4

; ==== take_ClearScene ====
1008:4586  55               PUSH BP
1008:4587  8bec             MOV BP,SP
1008:4589  57               PUSH DI
1008:458a  56               PUSH SI
1008:458b  c47606           LES SI,[BP + 0x6]
1008:458e  2683bc040500     CMP word ptr ES:[SI + 0x504],0x0
1008:4594  7508             JNZ 0x1008:459e
1008:4596  33c0             XOR AX,AX
1008:4598  5e               POP SI
1008:4599  5f               POP DI
1008:459a  c9               LEAVE
1008:459b  ca0400           RETF 0x4
LAB_1008_459e:
1008:459e  2683bc040500     CMP word ptr ES:[SI + 0x504],0x0
1008:45a4  746e             JZ 0x1008:4614
1008:45a6  2683bc1e2900     CMP word ptr ES:[SI + 0x291e],0x0
1008:45ac  7425             JZ 0x1008:45d3
1008:45ae  2683bc202900     CMP word ptr ES:[SI + 0x2920],0x0
1008:45b4  745e             JZ 0x1008:4614
1008:45b6  741b             JZ 0x1008:45d3
1008:45b8  6a01             PUSH 0x1
1008:45ba  26ffb42029       PUSH word ptr ES:[SI + 0x2920]
1008:45bf  6aff             PUSH -0x1
1008:45c1  26c49c2804       LES BX,ES:[SI + 0x428]
1008:45c6  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:45cb  9ae0611010       CALLF 0x1010:61e0
1008:45d0  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_45d3:
1008:45d3  26c78420290000   MOV word ptr ES:[SI + 0x2920],0x0
1008:45da  26c7841e290100   MOV word ptr ES:[SI + 0x291e],0x1
1008:45e1  2683bc202900     CMP word ptr ES:[SI + 0x2920],0x0
1008:45e7  742b             JZ 0x1008:4614
1008:45e9  2683bc040500     CMP word ptr ES:[SI + 0x504],0x0
1008:45ef  7423             JZ 0x1008:4614
1008:45f1  2683bc120500     CMP word ptr ES:[SI + 0x512],0x0
1008:45f7  741b             JZ 0x1008:4614
1008:45f9  8e4608           MOV ES,word ptr [BP + 0x8]
1008:45fc  26ffb41205       PUSH word ptr ES:[SI + 0x512]
1008:4601  6a00             PUSH 0x0
1008:4603  06               PUSH ES
1008:4604  56               PUSH SI
1008:4605  9a9c4b0810       CALLF 0x1008:4b9c
1008:460a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:460d  26c78412050000   MOV word ptr ES:[SI + 0x512],0x0
LAB_1008_4614:
1008:4614  bf0100           MOV DI,0x1
LAB_1008_4617:
1008:4617  57               PUSH DI
1008:4618  6a00             PUSH 0x0
1008:461a  ff7608           PUSH word ptr [BP + 0x8]
1008:461d  56               PUSH SI
1008:461e  9aae4d0810       CALLF 0x1008:4dae
1008:4623  47               INC DI
1008:4624  83ff20           CMP DI,0x20
1008:4627  7cee             JL 0x1008:4617
1008:4629  666800000a00     PUSH 0xa0000
1008:462f  666800800700     PUSH 0x78000
1008:4635  666a00           PUSH 0x0
1008:4638  666800000a00     PUSH 0xa0000
1008:463e  666a00           PUSH 0x0
1008:4641  666a00           PUSH 0x0
1008:4644  666800000a00     PUSH 0xa0000
1008:464a  666800800700     PUSH 0x78000
1008:4650  666800040000     PUSH 0x400
1008:4656  ff7608           PUSH word ptr [BP + 0x8]
1008:4659  56               PUSH SI
1008:465a  9a644c0810       CALLF 0x1008:4c64
1008:465f  b80100           MOV AX,0x1
1008:4662  5e               POP SI
1008:4663  5f               POP DI
1008:4664  c9               LEAVE
1008:4665  ca0400           RETF 0x4

; ==== stage_SetPaletteRangeTarget ====
1008:4668  c80e0000         ENTER 0xe,0x0
1008:466c  57               PUSH DI
1008:466d  56               PUSH SI
1008:466e  c45e06           LES BX,[BP + 0x6]
1008:4671  2683bf040500     CMP word ptr ES:[BX + 0x504],0x0
1008:4677  7509             JNZ 0x1008:4682
LAB_1008_4679:
1008:4679  33c0             XOR AX,AX
1008:467b  5e               POP SI
1008:467c  5f               POP DI
1008:467d  c9               LEAVE
1008:467e  ca0c00           RETF 0xc
LAB_1008_4682:
1008:4682  66837e0e00       CMP dword ptr [BP + 0xe],0x0
1008:4687  74f0             JZ 0x1008:4679
1008:4689  8b560c           MOV DX,word ptr [BP + 0xc]
1008:468c  8bda             MOV BX,DX
1008:468e  035e0a           ADD BX,word ptr [BP + 0xa]
1008:4691  0bd2             OR DX,DX
1008:4693  0f8cdf00         JL 0x1008:4776
1008:4697  81fb0001         CMP BX,0x100
1008:469b  0f8fd700         JG 0x1008:4776
1008:469f  3bda             CMP BX,DX
1008:46a1  0f8ed100         JLE 0x1008:4776
1008:46a5  81fbf600         CMP BX,0xf6
1008:46a9  7e03             JLE 0x1008:46ae
1008:46ab  bbf600           MOV BX,0xf6
LAB_1008_46ae:
1008:46ae  c746fe0000       MOV word ptr [BP + -0x2],0x0
1008:46b3  83fa01           CMP DX,0x1
1008:46b6  7d0b             JGE 0x1008:46c3
1008:46b8  b80100           MOV AX,0x1
1008:46bb  2bc2             SUB AX,DX
1008:46bd  8946fe           MOV word ptr [BP + -0x2],AX
1008:46c0  ba0100           MOV DX,0x1
LAB_1008_46c3:
1008:46c3  8bca             MOV CX,DX
1008:46c5  3bcb             CMP CX,BX
1008:46c7  7db0             JGE 0x1008:4679
1008:46c9  895ef6           MOV word ptr [BP + -0xa],BX
1008:46cc  8bc2             MOV AX,DX
1008:46ce  03c2             ADD AX,DX
1008:46d0  034606           ADD AX,word ptr [BP + 0x6]
1008:46d3  051e07           ADD AX,0x71e
1008:46d6  8bf0             MOV SI,AX
1008:46d8  8c46fc           MOV word ptr [BP + -0x4],ES
1008:46db  8b7efe           MOV DI,word ptr [BP + -0x2]
1008:46de  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1008_46e1:
1008:46e1  8bc7             MOV AX,DI
1008:46e3  99               CWD
1008:46e4  03c7             ADD AX,DI
1008:46e6  13d2             ADC DX,DX
1008:46e8  03c0             ADD AX,AX
1008:46ea  13d2             ADC DX,DX
1008:46ec  03460e           ADD AX,word ptr [BP + 0xe]
1008:46ef  83d200           ADC DX,0x0
1008:46f2  b96800           MOV CX,0x68
1008:46f5  d3e2             SHL DX,CL
1008:46f7  035610           ADD DX,word ptr [BP + 0x10]
1008:46fa  8ec2             MOV ES,DX
1008:46fc  8bd8             MOV BX,AX
1008:46fe  8946f2           MOV word ptr [BP + -0xe],AX
1008:4701  8c46f4           MOV word ptr [BP + -0xc],ES
1008:4704  268a07           MOV AL,byte ptr ES:[BX]
1008:4707  2ae4             SUB AH,AH
1008:4709  8e46fc           MOV ES,word ptr [BP + -0x4]
1008:470c  263b04           CMP AX,word ptr ES:[SI]
1008:470f  7405             JZ 0x1008:4716
1008:4711  b80100           MOV AX,0x1
1008:4714  eb02             JMP 0x1008:4718
LAB_1008_4716:
1008:4716  33c0             XOR AX,AX
LAB_1008_4718:
1008:4718  a8ff             TEST AL,0xff
1008:471a  7550             JNZ 0x1008:476c
1008:471c  c45ef2           LES BX,[BP + -0xe]
1008:471f  2ae4             SUB AH,AH
1008:4721  268a4701         MOV AL,byte ptr ES:[BX + 0x1]
1008:4725  8e46fc           MOV ES,word ptr [BP + -0x4]
1008:4728  263b840002       CMP AX,word ptr ES:[SI + 0x200]
1008:472d  7405             JZ 0x1008:4734
1008:472f  b80100           MOV AX,0x1
1008:4732  eb02             JMP 0x1008:4736
LAB_1008_4734:
1008:4734  33c0             XOR AX,AX
LAB_1008_4736:
1008:4736  a8ff             TEST AL,0xff
1008:4738  7532             JNZ 0x1008:476c
1008:473a  8e46f4           MOV ES,word ptr [BP + -0xc]
1008:473d  2ae4             SUB AH,AH
1008:473f  268a4702         MOV AL,byte ptr ES:[BX + 0x2]
1008:4743  8e46fc           MOV ES,word ptr [BP + -0x4]
1008:4746  263b840004       CMP AX,word ptr ES:[SI + 0x400]
1008:474b  7405             JZ 0x1008:4752
1008:474d  b80100           MOV AX,0x1
1008:4750  eb02             JMP 0x1008:4754
LAB_1008_4752:
1008:4752  33c0             XOR AX,AX
LAB_1008_4754:
1008:4754  a8ff             TEST AL,0xff
1008:4756  7514             JNZ 0x1008:476c
1008:4758  47               INC DI
1008:4759  83c602           ADD SI,0x2
1008:475c  8b46f6           MOV AX,word ptr [BP + -0xa]
1008:475f  ff46f8           INC word ptr [BP + -0x8]
1008:4762  3946f8           CMP word ptr [BP + -0x8],AX
1008:4765  0f8c78ff         JL 0x1008:46e1
1008:4769  e90dff           JMP 0x1008:4679
LAB_1008_476c:
1008:476c  b80100           MOV AX,0x1
1008:476f  5e               POP SI
1008:4770  5f               POP DI
1008:4771  c9               LEAVE
1008:4772  ca0c00           RETF 0xc
LAB_1008_4776:
1008:4776  b8ffff           MOV AX,0xffff
1008:4779  5e               POP SI
1008:477a  5f               POP DI
1008:477b  c9               LEAVE
1008:477c  ca0c00           RETF 0xc

; ==== stage_SetPaletteRangeNow ====
1008:4780  c8160000         ENTER 0x16,0x0
1008:4784  57               PUSH DI
1008:4785  56               PUSH SI
1008:4786  c45e06           LES BX,[BP + 0x6]
1008:4789  2683bf040500     CMP word ptr ES:[BX + 0x504],0x0
1008:478f  7509             JNZ 0x1008:479a
1008:4791  33c0             XOR AX,AX
1008:4793  5e               POP SI
1008:4794  5f               POP DI
1008:4795  c9               LEAVE
1008:4796  ca0c00           RETF 0xc
LAB_1008_479a:
1008:479a  66837e0e00       CMP dword ptr [BP + 0xe],0x0
1008:479f  0f848501         JZ 0x1008:4928
1008:47a3  8b7e0c           MOV DI,word ptr [BP + 0xc]
1008:47a6  8bcf             MOV CX,DI
1008:47a8  034e0a           ADD CX,word ptr [BP + 0xa]
1008:47ab  0bff             OR DI,DI
1008:47ad  0f8c7701         JL 0x1008:4928
1008:47b1  81f90001         CMP CX,0x100
1008:47b5  0f8f6f01         JG 0x1008:4928
1008:47b9  3bcf             CMP CX,DI
1008:47bb  0f8e6901         JLE 0x1008:4928
1008:47bf  894ef0           MOV word ptr [BP + -0x10],CX
1008:47c2  81f9f600         CMP CX,0xf6
1008:47c6  7f04             JG 0x1008:47cc
1008:47c8  8bf1             MOV SI,CX
1008:47ca  eb03             JMP 0x1008:47cf
LAB_1008_47cc:
1008:47cc  bef600           MOV SI,0xf6
LAB_1008_47cf:
1008:47cf  c746f60000       MOV word ptr [BP + -0xa],0x0
1008:47d4  83ff01           CMP DI,0x1
1008:47d7  7d0b             JGE 0x1008:47e4
1008:47d9  b80100           MOV AX,0x1
1008:47dc  2bc7             SUB AX,DI
1008:47de  8946f6           MOV word ptr [BP + -0xa],AX
1008:47e1  bf0100           MOV DI,0x1
LAB_1008_47e4:
1008:47e4  8976f0           MOV word ptr [BP + -0x10],SI
1008:47e7  8bcf             MOV CX,DI
1008:47e9  3bce             CMP CX,SI
1008:47eb  0f8df600         JGE 0x1008:48e5
1008:47ef  897eee           MOV word ptr [BP + -0x12],DI
1008:47f2  8bc7             MOV AX,DI
1008:47f4  c1e002           SHL AX,0x2
1008:47f7  03c3             ADD AX,BX
1008:47f9  051e0d           ADD AX,0xd1e
1008:47fc  8946fc           MOV word ptr [BP + -0x4],AX
1008:47ff  8c46fe           MOV word ptr [BP + -0x2],ES
1008:4802  8bc7             MOV AX,DI
1008:4804  03c7             ADD AX,DI
1008:4806  03c3             ADD AX,BX
1008:4808  051e07           ADD AX,0x71e
1008:480b  8946f8           MOV word ptr [BP + -0x8],AX
1008:480e  8c46fa           MOV word ptr [BP + -0x6],ES
1008:4811  8bc6             MOV AX,SI
1008:4813  2bc7             SUB AX,DI
1008:4815  8946f4           MOV word ptr [BP + -0xc],AX
1008:4818  8b76fc           MOV SI,word ptr [BP + -0x4]
1008:481b  8b7ef6           MOV DI,word ptr [BP + -0xa]
LAB_1008_481e:
1008:481e  8bc7             MOV AX,DI
1008:4820  99               CWD
1008:4821  03c7             ADD AX,DI
1008:4823  13d2             ADC DX,DX
1008:4825  03c0             ADD AX,AX
1008:4827  13d2             ADC DX,DX
1008:4829  03460e           ADD AX,word ptr [BP + 0xe]
1008:482c  83d200           ADC DX,0x0
1008:482f  b96800           MOV CX,0x68
1008:4832  d3e2             SHL DX,CL
1008:4834  035610           ADD DX,word ptr [BP + 0x10]
1008:4837  8ec2             MOV ES,DX
1008:4839  8bd8             MOV BX,AX
1008:483b  8946ea           MOV word ptr [BP + -0x16],AX
1008:483e  8c46ec           MOV word ptr [BP + -0x14],ES
1008:4841  268a07           MOV AL,byte ptr ES:[BX]
1008:4844  2ae4             SUB AH,AH
1008:4846  c45ef8           LES BX,[BP + -0x8]
1008:4849  268907           MOV word ptr ES:[BX],AX
1008:484c  c45eea           LES BX,[BP + -0x16]
1008:484f  268a4701         MOV AL,byte ptr ES:[BX + 0x1]
1008:4853  c45ef8           LES BX,[BP + -0x8]
1008:4856  2689870002       MOV word ptr ES:[BX + 0x200],AX
1008:485b  c45eea           LES BX,[BP + -0x16]
1008:485e  268a4702         MOV AL,byte ptr ES:[BX + 0x2]
1008:4862  c45ef8           LES BX,[BP + -0x8]
1008:4865  2689870004       MOV word ptr ES:[BX + 0x400],AX
1008:486a  c45e06           LES BX,[BP + 0x6]
1008:486d  2683bff20400     CMP word ptr ES:[BX + 0x4f2],0x0
1008:4873  745e             JZ 0x1008:48d3
1008:4875  c45eea           LES BX,[BP + -0x16]
1008:4878  268a07           MOV AL,byte ptr ES:[BX]
1008:487b  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:487e  268804           MOV byte ptr ES:[SI],AL
1008:4881  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:4884  2688840008       MOV byte ptr ES:[SI + 0x800],AL
1008:4889  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:488c  8d9c0cf3         LEA BX,[SI + 0xf30c]
1008:4890  268807           MOV byte ptr ES:[BX],AL
1008:4893  c45eea           LES BX,[BP + -0x16]
1008:4896  268a4701         MOV AL,byte ptr ES:[BX + 0x1]
1008:489a  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:489d  26884401         MOV byte ptr ES:[SI + 0x1],AL
1008:48a1  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:48a4  2688840108       MOV byte ptr ES:[SI + 0x801],AL
1008:48a9  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:48ac  8d9c0bf3         LEA BX,[SI + 0xf30b]
1008:48b0  268807           MOV byte ptr ES:[BX],AL
1008:48b3  c45eea           LES BX,[BP + -0x16]
1008:48b6  268a4702         MOV AL,byte ptr ES:[BX + 0x2]
1008:48ba  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:48bd  26884402         MOV byte ptr ES:[SI + 0x2],AL
1008:48c1  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:48c4  2688840208       MOV byte ptr ES:[SI + 0x802],AL
1008:48c9  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:48cc  8d9c0af3         LEA BX,[SI + 0xf30a]
1008:48d0  268807           MOV byte ptr ES:[BX],AL
LAB_1008_48d3:
1008:48d3  47               INC DI
1008:48d4  83c604           ADD SI,0x4
1008:48d7  8346f802         ADD word ptr [BP + -0x8],0x2
1008:48db  ff4ef4           DEC word ptr [BP + -0xc]
1008:48de  0f853cff         JNZ 0x1008:481e
1008:48e2  8b7eee           MOV DI,word ptr [BP + -0x12]
LAB_1008_48e5:
1008:48e5  c45e06           LES BX,[BP + 0x6]
1008:48e8  26c787f6040100   MOV word ptr ES:[BX + 0x4f6],0x1
1008:48ef  8b4ef0           MOV CX,word ptr [BP + -0x10]
1008:48f2  2683bff20400     CMP word ptr ES:[BX + 0x4f2],0x0
1008:48f8  7424             JZ 0x1008:491e
1008:48fa  83f901           CMP CX,0x1
1008:48fd  7e0d             JLE 0x1008:490c
1008:48ff  81fff500         CMP DI,0xf5
1008:4903  7f07             JG 0x1008:490c
1008:4905  26c787fc040100   MOV word ptr ES:[BX + 0x4fc],0x1
LAB_1008_490c:
1008:490c  83f901           CMP CX,0x1
1008:490f  7e0d             JLE 0x1008:491e
1008:4911  81fff500         CMP DI,0xf5
1008:4915  7f07             JG 0x1008:491e
1008:4917  26c787fa040100   MOV word ptr ES:[BX + 0x4fa],0x1
LAB_1008_491e:
1008:491e  b80100           MOV AX,0x1
1008:4921  5e               POP SI
1008:4922  5f               POP DI
1008:4923  c9               LEAVE
1008:4924  ca0c00           RETF 0xc
LAB_1008_4928:
1008:4928  b8ffff           MOV AX,0xffff
1008:492b  5e               POP SI
1008:492c  5f               POP DI
1008:492d  c9               LEAVE
1008:492e  ca0c00           RETF 0xc

; ==== take_Wait ====
1008:4932  55               PUSH BP
1008:4933  8bec             MOV BP,SP
1008:4935  c45e06           LES BX,[BP + 0x6]
1008:4938  2683bf040500     CMP word ptr ES:[BX + 0x504],0x0
1008:493e  7506             JNZ 0x1008:4946
1008:4940  33c0             XOR AX,AX
1008:4942  c9               LEAVE
1008:4943  ca0800           RETF 0x8
LAB_1008_4946:
1008:4946  66268b87d004     MOV EAX,dword ptr ES:[BX + 0x4d0]
1008:494c  66268987dc04     MOV dword ptr ES:[BX + 0x4dc],EAX
1008:4952  668b460a         MOV EAX,dword ptr [BP + 0xa]
1008:4956  66268987e404     MOV dword ptr ES:[BX + 0x4e4],EAX
1008:495c  6626c787e80401000000 MOV dword ptr ES:[BX + 0x4e8],0x1
1008:4966  b80100           MOV AX,0x1
1008:4969  c9               LEAVE
1008:496a  ca0800           RETF 0x8

; ==== take_Fade ====
1008:496e  55               PUSH BP
1008:496f  8bec             MOV BP,SP
1008:4971  57               PUSH DI
1008:4972  c45e06           LES BX,[BP + 0x6]
1008:4975  2683bf040500     CMP word ptr ES:[BX + 0x504],0x0
1008:497b  7505             JNZ 0x1008:4982
1008:497d  33c9             XOR CX,CX
1008:497f  eb52             JMP 0x1008:49d3
LAB_1008_4982:
1008:4982  8b4e0a           MOV CX,word ptr [BP + 0xa]
1008:4985  0bc9             OR CX,CX
1008:4987  7d02             JGE 0x1008:498b
1008:4989  33c9             XOR CX,CX
LAB_1008_498b:
1008:498b  26898fd804       MOV word ptr ES:[BX + 0x4d8],CX
1008:4990  83f97f           CMP CX,0x7f
1008:4993  7f05             JG 0x1008:499a
1008:4995  8bf9             MOV DI,CX
1008:4997  eb04             JMP 0x1008:499d
LAB_1008_499a:
1008:499a  bf7f00           MOV DI,0x7f
LAB_1008_499d:
1008:499d  2689bfda04       MOV word ptr ES:[BX + 0x4da],DI
1008:49a2  66268b87d004     MOV EAX,dword ptr ES:[BX + 0x4d0]
1008:49a8  66268987dc04     MOV dword ptr ES:[BX + 0x4dc],EAX
1008:49ae  668b460c         MOV EAX,dword ptr [BP + 0xc]
1008:49b2  66268987e404     MOV dword ptr ES:[BX + 0x4e4],EAX
1008:49b8  26c787ea040100   MOV word ptr ES:[BX + 0x4ea],0x1
1008:49bf  26c787e8040000   MOV word ptr ES:[BX + 0x4e8],0x0
1008:49c6  b90100           MOV CX,0x1
1008:49c9  26898fec04       MOV word ptr ES:[BX + 0x4ec],CX
1008:49ce  2689bfd804       MOV word ptr ES:[BX + 0x4d8],DI
LAB_1008_49d3:
1008:49d3  8bc1             MOV AX,CX
1008:49d5  5f               POP DI
1008:49d6  c9               LEAVE
1008:49d7  ca0a00           RETF 0xa

; ==== take_SetBackground ====
1008:49da  55               PUSH BP
1008:49db  8bec             MOV BP,SP
1008:49dd  57               PUSH DI
1008:49de  56               PUSH SI
1008:49df  c47606           LES SI,[BP + 0x6]
1008:49e2  2683bc040500     CMP word ptr ES:[SI + 0x504],0x0
1008:49e8  7508             JNZ 0x1008:49f2
1008:49ea  33c0             XOR AX,AX
1008:49ec  5e               POP SI
1008:49ed  5f               POP DI
1008:49ee  c9               LEAVE
1008:49ef  ca0600           RETF 0x6
LAB_1008_49f2:
1008:49f2  8b7e0a           MOV DI,word ptr [BP + 0xa]
1008:49f5  2683bc1e2900     CMP word ptr ES:[SI + 0x291e],0x0
1008:49fb  7427             JZ 0x1008:4a24
1008:49fd  2639bc2029       CMP word ptr ES:[SI + 0x2920],DI
1008:4a02  747d             JZ 0x1008:4a81
1008:4a04  2683bc202900     CMP word ptr ES:[SI + 0x2920],0x0
1008:4a0a  7418             JZ 0x1008:4a24
1008:4a0c  6a01             PUSH 0x1
1008:4a0e  26ffb42029       PUSH word ptr ES:[SI + 0x2920]
1008:4a13  6aff             PUSH -0x1
1008:4a15  26c49c2804       LES BX,ES:[SI + 0x428]
1008:4a1a  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:4a1f  9ae0611010       CALLF 0x1010:61e0
LAB_1008_4a24:
1008:4a24  0bff             OR DI,DI
1008:4a26  7417             JZ 0x1008:4a3f
1008:4a28  6a01             PUSH 0x1
1008:4a2a  57               PUSH DI
1008:4a2b  6a01             PUSH 0x1
1008:4a2d  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4a30  26c49c2804       LES BX,ES:[SI + 0x428]
1008:4a35  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:4a3a  9ae0611010       CALLF 0x1010:61e0
LAB_1008_4a3f:
1008:4a3f  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4a42  2689bc2029       MOV word ptr ES:[SI + 0x2920],DI
1008:4a47  26c7841e290100   MOV word ptr ES:[SI + 0x291e],0x1
1008:4a4e  2683bc202900     CMP word ptr ES:[SI + 0x2920],0x0
1008:4a54  742b             JZ 0x1008:4a81
1008:4a56  2683bc040500     CMP word ptr ES:[SI + 0x504],0x0
1008:4a5c  7423             JZ 0x1008:4a81
1008:4a5e  2683bc120500     CMP word ptr ES:[SI + 0x512],0x0
1008:4a64  741b             JZ 0x1008:4a81
1008:4a66  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4a69  26ffb41205       PUSH word ptr ES:[SI + 0x512]
1008:4a6e  6a00             PUSH 0x0
1008:4a70  06               PUSH ES
1008:4a71  56               PUSH SI
1008:4a72  9a9c4b0810       CALLF 0x1008:4b9c
1008:4a77  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4a7a  26c78412050000   MOV word ptr ES:[SI + 0x512],0x0
LAB_1008_4a81:
1008:4a81  b80100           MOV AX,0x1
1008:4a84  5e               POP SI
1008:4a85  5f               POP DI
1008:4a86  c9               LEAVE
1008:4a87  ca0600           RETF 0x6

; ==== take_ResetScene ====
1008:4a8a  55               PUSH BP
1008:4a8b  8bec             MOV BP,SP
1008:4a8d  57               PUSH DI
1008:4a8e  56               PUSH SI
1008:4a8f  c47e06           LES DI,[BP + 0x6]
1008:4a92  2683bd040500     CMP word ptr ES:[DI + 0x504],0x0
1008:4a98  7508             JNZ 0x1008:4aa2
1008:4a9a  33c0             XOR AX,AX
1008:4a9c  5e               POP SI
1008:4a9d  5f               POP DI
1008:4a9e  c9               LEAVE
1008:4a9f  ca0600           RETF 0x6
LAB_1008_4aa2:
1008:4aa2  837e0a00         CMP word ptr [BP + 0xa],0x0
1008:4aa6  0f84c800         JZ 0x1008:4b72
1008:4aaa  2683bd040500     CMP word ptr ES:[DI + 0x504],0x0
1008:4ab0  0f849b00         JZ 0x1008:4b4f
1008:4ab4  744e             JZ 0x1008:4b04
1008:4ab6  2683bd1e2900     CMP word ptr ES:[DI + 0x291e],0x0
1008:4abc  7425             JZ 0x1008:4ae3
1008:4abe  2683bd202900     CMP word ptr ES:[DI + 0x2920],0x0
1008:4ac4  743e             JZ 0x1008:4b04
1008:4ac6  741b             JZ 0x1008:4ae3
1008:4ac8  6a01             PUSH 0x1
1008:4aca  26ffb52029       PUSH word ptr ES:[DI + 0x2920]
1008:4acf  6aff             PUSH -0x1
1008:4ad1  26c49d2804       LES BX,ES:[DI + 0x428]
1008:4ad6  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:4adb  9ae0611010       CALLF 0x1010:61e0
1008:4ae0  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_4ae3:
1008:4ae3  26c78520290000   MOV word ptr ES:[DI + 0x2920],0x0
1008:4aea  26c7851e290100   MOV word ptr ES:[DI + 0x291e],0x1
1008:4af1  2683bd202900     CMP word ptr ES:[DI + 0x2920],0x0
1008:4af7  740b             JZ 0x1008:4b04
1008:4af9  6a00             PUSH 0x0
1008:4afb  ff7608           PUSH word ptr [BP + 0x8]
1008:4afe  57               PUSH DI
1008:4aff  9a8a4a0810       CALLF 0x1008:4a8a
LAB_1008_4b04:
1008:4b04  be0100           MOV SI,0x1
LAB_1008_4b07:
1008:4b07  56               PUSH SI
1008:4b08  6a00             PUSH 0x0
1008:4b0a  ff7608           PUSH word ptr [BP + 0x8]
1008:4b0d  57               PUSH DI
1008:4b0e  9aae4d0810       CALLF 0x1008:4dae
1008:4b13  46               INC SI
1008:4b14  83fe20           CMP SI,0x20
1008:4b17  7cee             JL 0x1008:4b07
1008:4b19  666800000a00     PUSH 0xa0000
1008:4b1f  666800800700     PUSH 0x78000
1008:4b25  666a00           PUSH 0x0
1008:4b28  666800000a00     PUSH 0xa0000
1008:4b2e  666a00           PUSH 0x0
1008:4b31  666a00           PUSH 0x0
1008:4b34  666800000a00     PUSH 0xa0000
1008:4b3a  666800800700     PUSH 0x78000
1008:4b40  666800040000     PUSH 0x400
1008:4b46  ff7608           PUSH word ptr [BP + 0x8]
1008:4b49  57               PUSH DI
1008:4b4a  9a644c0810       CALLF 0x1008:4c64
LAB_1008_4b4f:
1008:4b4f  b81f00           MOV AX,0x1f
1008:4b52  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4b55  2689851205       MOV word ptr ES:[DI + 0x512],AX
1008:4b5a  50               PUSH AX
1008:4b5b  ff760a           PUSH word ptr [BP + 0xa]
1008:4b5e  06               PUSH ES
1008:4b5f  57               PUSH DI
1008:4b60  9a9c4b0810       CALLF 0x1008:4b9c
1008:4b65  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4b68  26c78502050100   MOV word ptr ES:[DI + 0x502],0x1
1008:4b6f  eb21             JMP 0x1008:4b92
LAB_1008_4b72:
1008:4b72  2683bd120500     CMP word ptr ES:[DI + 0x512],0x0
1008:4b78  7418             JZ 0x1008:4b92
1008:4b7a  26ffb51205       PUSH word ptr ES:[DI + 0x512]
1008:4b7f  6a00             PUSH 0x0
1008:4b81  06               PUSH ES
1008:4b82  57               PUSH DI
1008:4b83  9a9c4b0810       CALLF 0x1008:4b9c
1008:4b88  8e4608           MOV ES,word ptr [BP + 0x8]
1008:4b8b  26c78512050000   MOV word ptr ES:[DI + 0x512],0x0
LAB_1008_4b92:
1008:4b92  b80100           MOV AX,0x1
1008:4b95  5e               POP SI
1008:4b96  5f               POP DI
1008:4b97  c9               LEAVE
1008:4b98  ca0600           RETF 0x6

; ==== take_SetBackgroundAsset ====
1008:4b9c  c8020000         ENTER 0x2,0x0
1008:4ba0  57               PUSH DI
1008:4ba1  56               PUSH SI
1008:4ba2  c47e06           LES DI,[BP + 0x6]
1008:4ba5  2683bd040500     CMP word ptr ES:[DI + 0x504],0x0
1008:4bab  0f84ad00         JZ 0x1008:4c5c
1008:4baf  8b760c           MOV SI,word ptr [BP + 0xc]
1008:4bb2  83fe01           CMP SI,0x1
1008:4bb5  0f8ca300         JL 0x1008:4c5c
1008:4bb9  83fe68           CMP SI,0x68
1008:4bbc  0f8d9c00         JGE 0x1008:4c5c
1008:4bc0  8bc6             MOV AX,SI
1008:4bc2  03c6             ADD AX,SI
1008:4bc4  8946fe           MOV word ptr [BP + -0x2],AX
1008:4bc7  8d9d582d         LEA BX,[DI + 0x2d58]
1008:4bcb  03d8             ADD BX,AX
1008:4bcd  26833f00         CMP word ptr ES:[BX],0x0
1008:4bd1  7449             JZ 0x1008:4c1c
1008:4bd3  8d9d282e         LEA BX,[DI + 0x2e28]
1008:4bd7  03d8             ADD BX,AX
1008:4bd9  8b460a           MOV AX,word ptr [BP + 0xa]
1008:4bdc  263907           CMP word ptr ES:[BX],AX
1008:4bdf  7509             JNZ 0x1008:4bea
1008:4be1  b80100           MOV AX,0x1
1008:4be4  5e               POP SI
1008:4be5  5f               POP DI
1008:4be6  c9               LEAVE
1008:4be7  ca0800           RETF 0x8
LAB_1008_4bea:
1008:4bea  8d9d282e         LEA BX,[DI + 0x2e28]
1008:4bee  035efe           ADD BX,word ptr [BP + -0x2]
1008:4bf1  26833f00         CMP word ptr ES:[BX],0x0
1008:4bf5  7425             JZ 0x1008:4c1c
1008:4bf7  83fe20           CMP SI,0x20
1008:4bfa  7d20             JGE 0x1008:4c1c
1008:4bfc  6a01             PUSH 0x1
1008:4bfe  8d9d282e         LEA BX,[DI + 0x2e28]
1008:4c02  035efe           ADD BX,word ptr [BP + -0x2]
1008:4c05  26ff37           PUSH word ptr ES:[BX]
1008:4c08  6aff             PUSH -0x1
1008:4c0a  26c49d2804       LES BX,ES:[DI + 0x428]
1008:4c0f  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:4c14  9ae0611010       CALLF 0x1010:61e0
1008:4c19  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_4c1c:
1008:4c1c  837e0a00         CMP word ptr [BP + 0xa],0x0
1008:4c20  741e             JZ 0x1008:4c40
1008:4c22  83fe20           CMP SI,0x20
1008:4c25  7d19             JGE 0x1008:4c40
1008:4c27  6a01             PUSH 0x1
1008:4c29  ff760a           PUSH word ptr [BP + 0xa]
1008:4c2c  6a01             PUSH 0x1
1008:4c2e  26c49d2804       LES BX,ES:[DI + 0x428]
1008:4c33  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:4c38  9ae0611010       CALLF 0x1010:61e0
1008:4c3d  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_4c40:
1008:4c40  8bdf             MOV BX,DI
1008:4c42  035efe           ADD BX,word ptr [BP + -0x2]
1008:4c45  8b460a           MOV AX,word ptr [BP + 0xa]
1008:4c48  268987282e       MOV word ptr ES:[BX + 0x2e28],AX
1008:4c4d  b80100           MOV AX,0x1
1008:4c50  268987582d       MOV word ptr ES:[BX + 0x2d58],AX
1008:4c55  5e               POP SI
1008:4c56  5f               POP DI
1008:4c57  c9               LEAVE
1008:4c58  ca0800           RETF 0x8
LAB_1008_4c5c:
1008:4c5c  33c0             XOR AX,AX
1008:4c5e  5e               POP SI
1008:4c5f  5f               POP DI
1008:4c60  c9               LEAVE
1008:4c61  ca0800           RETF 0x8

; ==== take_SetView ====
1008:4c64  55               PUSH BP
1008:4c65  8bec             MOV BP,SP
1008:4c67  b90100           MOV CX,0x1
1008:4c6a  837e2c00         CMP word ptr [BP + 0x2c],0x0
1008:4c6e  7f12             JG 0x1008:4c82
1008:4c70  7c05             JL 0x1008:4c77
1008:4c72  394e2a           CMP word ptr [BP + 0x2a],CX
1008:4c75  730b             JNC 0x1008:4c82
LAB_1008_4c77:
1008:4c77  894e2a           MOV word ptr [BP + 0x2a],CX
1008:4c7a  c7462c0000       MOV word ptr [BP + 0x2c],0x0
1008:4c7f  b9ffff           MOV CX,0xffff
LAB_1008_4c82:
1008:4c82  66837e2601       CMP dword ptr [BP + 0x26],0x1
1008:4c87  7d0b             JGE 0x1008:4c94
1008:4c89  66c7462601000000 MOV dword ptr [BP + 0x26],0x1
1008:4c91  b9ffff           MOV CX,0xffff
LAB_1008_4c94:
1008:4c94  668b4622         MOV EAX,dword ptr [BP + 0x22]
1008:4c98  8b5624           MOV DX,word ptr [BP + 0x24]
1008:4c9b  6639461e         CMP dword ptr [BP + 0x1e],EAX
1008:4c9f  7f0f             JG 0x1008:4cb0
1008:4ca1  050100           ADD AX,0x1
1008:4ca4  83d200           ADC DX,0x0
1008:4ca7  89461e           MOV word ptr [BP + 0x1e],AX
1008:4caa  895620           MOV word ptr [BP + 0x20],DX
1008:4cad  b9ffff           MOV CX,0xffff
LAB_1008_4cb0:
1008:4cb0  668b4616         MOV EAX,dword ptr [BP + 0x16]
1008:4cb4  8b5618           MOV DX,word ptr [BP + 0x18]
1008:4cb7  66394612         CMP dword ptr [BP + 0x12],EAX
1008:4cbb  7f0f             JG 0x1008:4ccc
1008:4cbd  050100           ADD AX,0x1
1008:4cc0  83d200           ADC DX,0x0
1008:4cc3  894612           MOV word ptr [BP + 0x12],AX
1008:4cc6  895614           MOV word ptr [BP + 0x14],DX
1008:4cc9  b9ffff           MOV CX,0xffff
LAB_1008_4ccc:
1008:4ccc  668b461a         MOV EAX,dword ptr [BP + 0x1a]
1008:4cd0  8b561c           MOV DX,word ptr [BP + 0x1c]
1008:4cd3  6639460e         CMP dword ptr [BP + 0xe],EAX
1008:4cd7  7f0f             JG 0x1008:4ce8
1008:4cd9  050100           ADD AX,0x1
1008:4cdc  83d200           ADC DX,0x0
1008:4cdf  89460e           MOV word ptr [BP + 0xe],AX
1008:4ce2  895610           MOV word ptr [BP + 0x10],DX
1008:4ce5  b9ffff           MOV CX,0xffff
LAB_1008_4ce8:
1008:4ce8  837e0c00         CMP word ptr [BP + 0xc],0x0
1008:4cec  7d0b             JGE 0x1008:4cf9
1008:4cee  66c7460a00000000 MOV dword ptr [BP + 0xa],0x0
1008:4cf6  b9ffff           MOV CX,0xffff
LAB_1008_4cf9:
1008:4cf9  66817e0aff0f0000 CMP dword ptr [BP + 0xa],0xfff
1008:4d01  7e0b             JLE 0x1008:4d0e
1008:4d03  66c7460aff0f0000 MOV dword ptr [BP + 0xa],0xfff
1008:4d0b  b9ffff           MOV CX,0xffff
LAB_1008_4d0e:
1008:4d0e  c55e06           LDS BX,[BP + 0x6]
1008:4d11  668b462a         MOV EAX,dword ptr [BP + 0x2a]
1008:4d15  6689872429       MOV dword ptr [BX + 0x2924],EAX
1008:4d1a  668b4626         MOV EAX,dword ptr [BP + 0x26]
1008:4d1e  6689872829       MOV dword ptr [BX + 0x2928],EAX
1008:4d23  668b4622         MOV EAX,dword ptr [BP + 0x22]
1008:4d27  6689872c29       MOV dword ptr [BX + 0x292c],EAX
1008:4d2c  668b461e         MOV EAX,dword ptr [BP + 0x1e]
1008:4d30  6689873029       MOV dword ptr [BX + 0x2930],EAX
1008:4d35  668b461a         MOV EAX,dword ptr [BP + 0x1a]
1008:4d39  6689873429       MOV dword ptr [BX + 0x2934],EAX
1008:4d3e  668b4616         MOV EAX,dword ptr [BP + 0x16]
1008:4d42  6689873829       MOV dword ptr [BX + 0x2938],EAX
1008:4d47  668b4612         MOV EAX,dword ptr [BP + 0x12]
1008:4d4b  6689873c29       MOV dword ptr [BX + 0x293c],EAX
1008:4d50  668b460e         MOV EAX,dword ptr [BP + 0xe]
1008:4d54  6689874029       MOV dword ptr [BX + 0x2940],EAX
1008:4d59  668b460a         MOV EAX,dword ptr [BP + 0xa]
1008:4d5d  6689874429       MOV dword ptr [BX + 0x2944],EAX
1008:4d62  c78722290100     MOV word ptr [BX + 0x2922],0x1
1008:4d68  8bc1             MOV AX,CX
1008:4d6a  16               PUSH SS
1008:4d6b  1f               POP DS
1008:4d6c  c9               LEAVE
1008:4d6d  ca2800           RETF 0x28

; ==== take_SetDefaultView ====
1008:4d70  55               PUSH BP
1008:4d71  8bec             MOV BP,SP
1008:4d73  666800000a00     PUSH 0xa0000
1008:4d79  666800800700     PUSH 0x78000
1008:4d7f  666a00           PUSH 0x0
1008:4d82  666800000a00     PUSH 0xa0000
1008:4d88  666a00           PUSH 0x0
1008:4d8b  666a00           PUSH 0x0
1008:4d8e  666800000a00     PUSH 0xa0000
1008:4d94  666800800700     PUSH 0x78000
1008:4d9a  666800040000     PUSH 0x400
1008:4da0  66ff7606         PUSH dword ptr [BP + 0x6]
1008:4da4  9a644c0810       CALLF 0x1008:4c64
1008:4da9  c9               LEAVE
1008:4daa  ca0400           RETF 0x4

; ==== take_SetSlotPack ====
1008:4dae  c8020000         ENTER 0x2,0x0
1008:4db2  57               PUSH DI
1008:4db3  56               PUSH SI
1008:4db4  c47e06           LES DI,[BP + 0x6]
1008:4db7  2683bd040500     CMP word ptr ES:[DI + 0x504],0x0
1008:4dbd  0f84ad00         JZ 0x1008:4e6e
1008:4dc1  8b760c           MOV SI,word ptr [BP + 0xc]
1008:4dc4  83fe01           CMP SI,0x1
1008:4dc7  0f8ca300         JL 0x1008:4e6e
1008:4dcb  83fe68           CMP SI,0x68
1008:4dce  0f8d9c00         JGE 0x1008:4e6e
1008:4dd2  8bc6             MOV AX,SI
1008:4dd4  03c6             ADD AX,SI
1008:4dd6  8946fe           MOV word ptr [BP + -0x2],AX
1008:4dd9  8d9d4829         LEA BX,[DI + 0x2948]
1008:4ddd  03d8             ADD BX,AX
1008:4ddf  26833f00         CMP word ptr ES:[BX],0x0
1008:4de3  7449             JZ 0x1008:4e2e
1008:4de5  8d9d182a         LEA BX,[DI + 0x2a18]
1008:4de9  03d8             ADD BX,AX
1008:4deb  8b460a           MOV AX,word ptr [BP + 0xa]
1008:4dee  263907           CMP word ptr ES:[BX],AX
1008:4df1  7509             JNZ 0x1008:4dfc
1008:4df3  b80100           MOV AX,0x1
1008:4df6  5e               POP SI
1008:4df7  5f               POP DI
1008:4df8  c9               LEAVE
1008:4df9  ca0800           RETF 0x8
LAB_1008_4dfc:
1008:4dfc  8d9d182a         LEA BX,[DI + 0x2a18]
1008:4e00  035efe           ADD BX,word ptr [BP + -0x2]
1008:4e03  26833f00         CMP word ptr ES:[BX],0x0
1008:4e07  7425             JZ 0x1008:4e2e
1008:4e09  83fe20           CMP SI,0x20
1008:4e0c  7d20             JGE 0x1008:4e2e
1008:4e0e  6a02             PUSH 0x2
1008:4e10  8d9d182a         LEA BX,[DI + 0x2a18]
1008:4e14  035efe           ADD BX,word ptr [BP + -0x2]
1008:4e17  26ff37           PUSH word ptr ES:[BX]
1008:4e1a  6aff             PUSH -0x1
1008:4e1c  26c49d2804       LES BX,ES:[DI + 0x428]
1008:4e21  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:4e26  9ae0611010       CALLF 0x1010:61e0
1008:4e2b  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_4e2e:
1008:4e2e  837e0a00         CMP word ptr [BP + 0xa],0x0
1008:4e32  741e             JZ 0x1008:4e52
1008:4e34  83fe20           CMP SI,0x20
1008:4e37  7d19             JGE 0x1008:4e52
1008:4e39  6a02             PUSH 0x2
1008:4e3b  ff760a           PUSH word ptr [BP + 0xa]
1008:4e3e  6a01             PUSH 0x1
1008:4e40  26c49d2804       LES BX,ES:[DI + 0x428]
1008:4e45  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:4e4a  9ae0611010       CALLF 0x1010:61e0
1008:4e4f  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_4e52:
1008:4e52  8bdf             MOV BX,DI
1008:4e54  035efe           ADD BX,word ptr [BP + -0x2]
1008:4e57  8b460a           MOV AX,word ptr [BP + 0xa]
1008:4e5a  268987182a       MOV word ptr ES:[BX + 0x2a18],AX
1008:4e5f  b80100           MOV AX,0x1
1008:4e62  2689874829       MOV word ptr ES:[BX + 0x2948],AX
1008:4e67  5e               POP SI
1008:4e68  5f               POP DI
1008:4e69  c9               LEAVE
1008:4e6a  ca0800           RETF 0x8
LAB_1008_4e6e:
1008:4e6e  33c0             XOR AX,AX
1008:4e70  5e               POP SI
1008:4e71  5f               POP DI
1008:4e72  c9               LEAVE
1008:4e73  ca0800           RETF 0x8

; ==== take_SetSpritePosition ====
1008:4e76  55               PUSH BP
1008:4e77  8bec             MOV BP,SP
1008:4e79  57               PUSH DI
1008:4e7a  56               PUSH SI
1008:4e7b  c45e06           LES BX,[BP + 0x6]
1008:4e7e  2683bf040500     CMP word ptr ES:[BX + 0x504],0x0
1008:4e84  7434             JZ 0x1008:4eba
1008:4e86  8b7e0e           MOV DI,word ptr [BP + 0xe]
1008:4e89  83ff01           CMP DI,0x1
1008:4e8c  7c2c             JL 0x1008:4eba
1008:4e8e  83ff68           CMP DI,0x68
1008:4e91  7d27             JGE 0x1008:4eba
1008:4e93  8bf3             MOV SI,BX
1008:4e95  8bc7             MOV AX,DI
1008:4e97  03c7             ADD AX,DI
1008:4e99  03f0             ADD SI,AX
1008:4e9b  8b460c           MOV AX,word ptr [BP + 0xc]
1008:4e9e  268984b82b       MOV word ptr ES:[SI + 0x2bb8],AX
1008:4ea3  8b460a           MOV AX,word ptr [BP + 0xa]
1008:4ea6  268984882c       MOV word ptr ES:[SI + 0x2c88],AX
1008:4eab  b80100           MOV AX,0x1
1008:4eae  268984e82a       MOV word ptr ES:[SI + 0x2ae8],AX
1008:4eb3  5e               POP SI
1008:4eb4  5f               POP DI
1008:4eb5  c9               LEAVE
1008:4eb6  ca0a00           RETF 0xa
LAB_1008_4eba:
1008:4eba  33c0             XOR AX,AX
1008:4ebc  5e               POP SI
1008:4ebd  5f               POP DI
1008:4ebe  c9               LEAVE
1008:4ebf  ca0a00           RETF 0xa

; ==== take_SetSpritePath ====
1008:4ec2  c8020000         ENTER 0x2,0x0
1008:4ec6  57               PUSH DI
1008:4ec7  56               PUSH SI
1008:4ec8  c47e06           LES DI,[BP + 0x6]
1008:4ecb  2683bd040500     CMP word ptr ES:[DI + 0x504],0x0
1008:4ed1  0f848701         JZ 0x1008:505c
1008:4ed5  8b5e1a           MOV BX,word ptr [BP + 0x1a]
1008:4ed8  0bdb             OR BX,BX
1008:4eda  0f8c7e01         JL 0x1008:505c
1008:4ede  83fb68           CMP BX,0x68
1008:4ee1  0f8d7701         JGE 0x1008:505c
1008:4ee5  66837e0c00       CMP dword ptr [BP + 0xc],0x0
1008:4eea  0f8f1601         JG 0x1008:5004
1008:4eee  2683bd040500     CMP word ptr ES:[DI + 0x504],0x0
1008:4ef4  7435             JZ 0x1008:4f2b
1008:4ef6  0bdb             OR BX,BX
1008:4ef8  7c31             JL 0x1008:4f2b
1008:4efa  83fb68           CMP BX,0x68
1008:4efd  7d2c             JGE 0x1008:4f2b
1008:4eff  8bf7             MOV SI,DI
1008:4f01  8bc3             MOV AX,BX
1008:4f03  c1e002           SHL AX,0x2
1008:4f06  03f0             ADD SI,AX
1008:4f08  668b4616         MOV EAX,dword ptr [BP + 0x16]
1008:4f0c  66268984c82f     MOV dword ptr ES:[SI + 0x2fc8],EAX
1008:4f12  668b4612         MOV EAX,dword ptr [BP + 0x12]
1008:4f16  662689846831     MOV dword ptr ES:[SI + 0x3168],EAX
1008:4f1c  8bf7             MOV SI,DI
1008:4f1e  8bc3             MOV AX,BX
1008:4f20  03c3             ADD AX,BX
1008:4f22  03f0             ADD SI,AX
1008:4f24  26c784f82e0100   MOV word ptr ES:[SI + 0x2ef8],0x1
LAB_1008_4f2b:
1008:4f2b  2683bd040500     CMP word ptr ES:[DI + 0x504],0x0
1008:4f31  7420             JZ 0x1008:4f53
1008:4f33  0bdb             OR BX,BX
1008:4f35  7c1c             JL 0x1008:4f53
1008:4f37  83fb68           CMP BX,0x68
1008:4f3a  7d17             JGE 0x1008:4f53
1008:4f3c  8bf7             MOV SI,DI
1008:4f3e  8bc3             MOV AX,BX
1008:4f40  03c3             ADD AX,BX
1008:4f42  03f0             ADD SI,AX
1008:4f44  8b4610           MOV AX,word ptr [BP + 0x10]
1008:4f47  268984b838       MOV word ptr ES:[SI + 0x38b8],AX
1008:4f4c  26c784e8370100   MOV word ptr ES:[SI + 0x37e8],0x1
LAB_1008_4f53:
1008:4f53  2683bd040500     CMP word ptr ES:[DI + 0x504],0x0
1008:4f59  744c             JZ 0x1008:4fa7
1008:4f5b  0bdb             OR BX,BX
1008:4f5d  7c48             JL 0x1008:4fa7
1008:4f5f  83fb68           CMP BX,0x68
1008:4f62  7d43             JGE 0x1008:4fa7
1008:4f64  8bc3             MOV AX,BX
1008:4f66  03c3             ADD AX,BX
1008:4f68  8946fe           MOV word ptr [BP + -0x2],AX
1008:4f6b  8db58839         LEA SI,[DI + 0x3988]
1008:4f6f  03f0             ADD SI,AX
1008:4f71  26833c00         CMP word ptr ES:[SI],0x0
1008:4f75  7512             JNZ 0x1008:4f89
1008:4f77  8bf7             MOV SI,DI
1008:4f79  03f0             ADD SI,AX
1008:4f7b  26c784583affff   MOV word ptr ES:[SI + 0x3a58],0xffff
1008:4f82  26c784283b0000   MOV word ptr ES:[SI + 0x3b28],0x0
LAB_1008_4f89:
1008:4f89  8db5583a         LEA SI,[DI + 0x3a58]
1008:4f8d  0376fe           ADD SI,word ptr [BP + -0x2]
1008:4f90  268b04           MOV AX,word ptr ES:[SI]
1008:4f93  80e40f           AND AH,0xf
1008:4f96  8bf7             MOV SI,DI
1008:4f98  0376fe           ADD SI,word ptr [BP + -0x2]
1008:4f9b  268984583a       MOV word ptr ES:[SI + 0x3a58],AX
1008:4fa0  26c78488390100   MOV word ptr ES:[SI + 0x3988],0x1
LAB_1008_4fa7:
1008:4fa7  2683bd040500     CMP word ptr ES:[DI + 0x504],0x0
1008:4fad  0f84a100         JZ 0x1008:5052
1008:4fb1  0bdb             OR BX,BX
1008:4fb3  0f8c9b00         JL 0x1008:5052
1008:4fb7  83fb68           CMP BX,0x68
1008:4fba  0f8d9400         JGE 0x1008:5052
1008:4fbe  8bc3             MOV AX,BX
1008:4fc0  03c3             ADD AX,BX
1008:4fc2  8946fe           MOV word ptr [BP + -0x2],AX
1008:4fc5  8db58839         LEA SI,[DI + 0x3988]
1008:4fc9  03f0             ADD SI,AX
1008:4fcb  26833c00         CMP word ptr ES:[SI],0x0
1008:4fcf  7512             JNZ 0x1008:4fe3
1008:4fd1  8bf7             MOV SI,DI
1008:4fd3  03f0             ADD SI,AX
1008:4fd5  26c784583affff   MOV word ptr ES:[SI + 0x3a58],0xffff
1008:4fdc  26c784283b0000   MOV word ptr ES:[SI + 0x3b28],0x0
LAB_1008_4fe3:
1008:4fe3  8db5283b         LEA SI,[DI + 0x3b28]
1008:4fe7  0376fe           ADD SI,word ptr [BP + -0x2]
1008:4fea  268b04           MOV AX,word ptr ES:[SI]
1008:4fed  0b460a           OR AX,word ptr [BP + 0xa]
1008:4ff0  8bf7             MOV SI,DI
1008:4ff2  0376fe           ADD SI,word ptr [BP + -0x2]
1008:4ff5  268984283b       MOV word ptr ES:[SI + 0x3b28],AX
1008:4ffa  26c78488390100   MOV word ptr ES:[SI + 0x3988],0x1
1008:5001  eb4f             JMP 0x1008:5052
LAB_1008_5004:
1008:5004  8bf7             MOV SI,DI
1008:5006  8bc3             MOV AX,BX
1008:5008  c1e002           SHL AX,0x2
1008:500b  03f0             ADD SI,AX
1008:500d  668b4616         MOV EAX,dword ptr [BP + 0x16]
1008:5011  66268984c83c     MOV dword ptr ES:[SI + 0x3cc8],EAX
1008:5017  668b4612         MOV EAX,dword ptr [BP + 0x12]
1008:501b  66268984683e     MOV dword ptr ES:[SI + 0x3e68],EAX
1008:5021  8bc6             MOV AX,SI
1008:5023  8bf7             MOV SI,DI
1008:5025  8bcb             MOV CX,BX
1008:5027  03cb             ADD CX,BX
1008:5029  03f1             ADD SI,CX
1008:502b  8b4e10           MOV CX,word ptr [BP + 0x10]
1008:502e  26898c0840       MOV word ptr ES:[SI + 0x4008],CX
1008:5033  8bce             MOV CX,SI
1008:5035  8bf0             MOV SI,AX
1008:5037  668b460c         MOV EAX,dword ptr [BP + 0xc]
1008:503b  66268984d840     MOV dword ptr ES:[SI + 0x40d8],EAX
1008:5041  8bf1             MOV SI,CX
1008:5043  8b460a           MOV AX,word ptr [BP + 0xa]
1008:5046  2689847842       MOV word ptr ES:[SI + 0x4278],AX
1008:504b  26c784f83b0100   MOV word ptr ES:[SI + 0x3bf8],0x1
LAB_1008_5052:
1008:5052  b80100           MOV AX,0x1
1008:5055  5e               POP SI
1008:5056  5f               POP DI
1008:5057  c9               LEAVE
1008:5058  ca1600           RETF 0x16
LAB_1008_505c:
1008:505c  33c0             XOR AX,AX
1008:505e  5e               POP SI
1008:505f  5f               POP DI
1008:5060  c9               LEAVE
1008:5061  ca1600           RETF 0x16

; ==== stage_SetSlotParamA ====
1008:5064  55               PUSH BP
1008:5065  8bec             MOV BP,SP
1008:5067  57               PUSH DI
1008:5068  56               PUSH SI
1008:5069  c47e06           LES DI,[BP + 0x6]
1008:506c  2683bd040500     CMP word ptr ES:[DI + 0x504],0x0
1008:5072  7440             JZ 0x1008:50b4
1008:5074  8b5e12           MOV BX,word ptr [BP + 0x12]
1008:5077  0bdb             OR BX,BX
1008:5079  7c39             JL 0x1008:50b4
1008:507b  83fb68           CMP BX,0x68
1008:507e  7d34             JGE 0x1008:50b4
1008:5080  8bf7             MOV SI,DI
1008:5082  8bc3             MOV AX,BX
1008:5084  c1e002           SHL AX,0x2
1008:5087  03f0             ADD SI,AX
1008:5089  668b460e         MOV EAX,dword ptr [BP + 0xe]
1008:508d  66268984c82f     MOV dword ptr ES:[SI + 0x2fc8],EAX
1008:5093  668b460a         MOV EAX,dword ptr [BP + 0xa]
1008:5097  662689846831     MOV dword ptr ES:[SI + 0x3168],EAX
1008:509d  8bf7             MOV SI,DI
1008:509f  8bc3             MOV AX,BX
1008:50a1  03c3             ADD AX,BX
1008:50a3  03f0             ADD SI,AX
1008:50a5  b80100           MOV AX,0x1
1008:50a8  268984f82e       MOV word ptr ES:[SI + 0x2ef8],AX
1008:50ad  5e               POP SI
1008:50ae  5f               POP DI
1008:50af  c9               LEAVE
1008:50b0  ca0e00           RETF 0xe
LAB_1008_50b4:
1008:50b4  33c0             XOR AX,AX
1008:50b6  5e               POP SI
1008:50b7  5f               POP DI
1008:50b8  c9               LEAVE
1008:50b9  ca0e00           RETF 0xe

; ==== stage_SetSlotParamB ====
1008:50bc  55               PUSH BP
1008:50bd  8bec             MOV BP,SP
1008:50bf  57               PUSH DI
1008:50c0  56               PUSH SI
1008:50c1  c47e06           LES DI,[BP + 0x6]
1008:50c4  2683bd040500     CMP word ptr ES:[DI + 0x504],0x0
1008:50ca  742a             JZ 0x1008:50f6
1008:50cc  8b5e0c           MOV BX,word ptr [BP + 0xc]
1008:50cf  0bdb             OR BX,BX
1008:50d1  7c23             JL 0x1008:50f6
1008:50d3  83fb68           CMP BX,0x68
1008:50d6  7d1e             JGE 0x1008:50f6
1008:50d8  8bf7             MOV SI,DI
1008:50da  8bc3             MOV AX,BX
1008:50dc  03c3             ADD AX,BX
1008:50de  03f0             ADD SI,AX
1008:50e0  8b460a           MOV AX,word ptr [BP + 0xa]
1008:50e3  268984b838       MOV word ptr ES:[SI + 0x38b8],AX
1008:50e8  b80100           MOV AX,0x1
1008:50eb  268984e837       MOV word ptr ES:[SI + 0x37e8],AX
1008:50f0  5e               POP SI
1008:50f1  5f               POP DI
1008:50f2  c9               LEAVE
1008:50f3  ca0800           RETF 0x8
LAB_1008_50f6:
1008:50f6  33c0             XOR AX,AX
1008:50f8  5e               POP SI
1008:50f9  5f               POP DI
1008:50fa  c9               LEAVE
1008:50fb  ca0800           RETF 0x8

; ==== stage_SetSlotSequence ====
1008:50fe  55               PUSH BP
1008:50ff  8bec             MOV BP,SP
1008:5101  57               PUSH DI
1008:5102  56               PUSH SI
1008:5103  c47e06           LES DI,[BP + 0x6]
1008:5106  2683bd040500     CMP word ptr ES:[DI + 0x504],0x0
1008:510c  7436             JZ 0x1008:5144
1008:510e  8b5e0e           MOV BX,word ptr [BP + 0xe]
1008:5111  0bdb             OR BX,BX
1008:5113  7c2f             JL 0x1008:5144
1008:5115  83fb68           CMP BX,0x68
1008:5118  7d2a             JGE 0x1008:5144
1008:511a  8bf7             MOV SI,DI
1008:511c  8bc3             MOV AX,BX
1008:511e  c1e002           SHL AX,0x2
1008:5121  03f0             ADD SI,AX
1008:5123  668b460a         MOV EAX,dword ptr [BP + 0xa]
1008:5127  66268984d833     MOV dword ptr ES:[SI + 0x33d8],EAX
1008:512d  8bf7             MOV SI,DI
1008:512f  8bc3             MOV AX,BX
1008:5131  03c3             ADD AX,BX
1008:5133  03f0             ADD SI,AX
1008:5135  b80100           MOV AX,0x1
1008:5138  2689840833       MOV word ptr ES:[SI + 0x3308],AX
1008:513d  5e               POP SI
1008:513e  5f               POP DI
1008:513f  c9               LEAVE
1008:5140  ca0a00           RETF 0xa
LAB_1008_5144:
1008:5144  33c0             XOR AX,AX
1008:5146  5e               POP SI
1008:5147  5f               POP DI
1008:5148  c9               LEAVE
1008:5149  ca0a00           RETF 0xa

; ==== stage_SetSlotParamC ====
1008:514c  c8020000         ENTER 0x2,0x0
1008:5150  57               PUSH DI
1008:5151  56               PUSH SI
1008:5152  c47e06           LES DI,[BP + 0x6]
1008:5155  2683bd040500     CMP word ptr ES:[DI + 0x504],0x0
1008:515b  747d             JZ 0x1008:51da
1008:515d  8b5e0e           MOV BX,word ptr [BP + 0xe]
1008:5160  0bdb             OR BX,BX
1008:5162  7c76             JL 0x1008:51da
1008:5164  83fb68           CMP BX,0x68
1008:5167  7d71             JGE 0x1008:51da
1008:5169  8bc3             MOV AX,BX
1008:516b  03c3             ADD AX,BX
1008:516d  8946fe           MOV word ptr [BP + -0x2],AX
1008:5170  8db58839         LEA SI,[DI + 0x3988]
1008:5174  03f0             ADD SI,AX
1008:5176  26833c00         CMP word ptr ES:[SI],0x0
1008:517a  7512             JNZ 0x1008:518e
1008:517c  8bf7             MOV SI,DI
1008:517e  03f0             ADD SI,AX
1008:5180  26c784583affff   MOV word ptr ES:[SI + 0x3a58],0xffff
1008:5187  26c784283b0000   MOV word ptr ES:[SI + 0x3b28],0x0
LAB_1008_518e:
1008:518e  837e0a00         CMP word ptr [BP + 0xa],0x0
1008:5192  741a             JZ 0x1008:51ae
1008:5194  8db5283b         LEA SI,[DI + 0x3b28]
1008:5198  0376fe           ADD SI,word ptr [BP + -0x2]
1008:519b  268b04           MOV AX,word ptr ES:[SI]
1008:519e  0b460c           OR AX,word ptr [BP + 0xc]
1008:51a1  8bf7             MOV SI,DI
1008:51a3  0376fe           ADD SI,word ptr [BP + -0x2]
1008:51a6  268984283b       MOV word ptr ES:[SI + 0x3b28],AX
1008:51ab  eb1a             JMP 0x1008:51c7
LAB_1008_51ae:
1008:51ae  8db5583a         LEA SI,[DI + 0x3a58]
1008:51b2  0376fe           ADD SI,word ptr [BP + -0x2]
1008:51b5  8b460c           MOV AX,word ptr [BP + 0xc]
1008:51b8  f7d0             NOT AX
1008:51ba  262304           AND AX,word ptr ES:[SI]
1008:51bd  8bf7             MOV SI,DI
1008:51bf  0376fe           ADD SI,word ptr [BP + -0x2]
1008:51c2  268984583a       MOV word ptr ES:[SI + 0x3a58],AX
LAB_1008_51c7:
1008:51c7  8bf7             MOV SI,DI
1008:51c9  0376fe           ADD SI,word ptr [BP + -0x2]
1008:51cc  b80100           MOV AX,0x1
1008:51cf  2689848839       MOV word ptr ES:[SI + 0x3988],AX
1008:51d4  5e               POP SI
1008:51d5  5f               POP DI
1008:51d6  c9               LEAVE
1008:51d7  ca0a00           RETF 0xa
LAB_1008_51da:
1008:51da  33c0             XOR AX,AX
1008:51dc  5e               POP SI
1008:51dd  5f               POP DI
1008:51de  c9               LEAVE
1008:51df  ca0a00           RETF 0xa

; ==== stage_SetSlotParamD ====
1008:51e2  55               PUSH BP
1008:51e3  8bec             MOV BP,SP
1008:51e5  57               PUSH DI
1008:51e6  56               PUSH SI
1008:51e7  c45e06           LES BX,[BP + 0x6]
1008:51ea  2683bf040500     CMP word ptr ES:[BX + 0x504],0x0
1008:51f0  7456             JZ 0x1008:5248
1008:51f2  8b7e16           MOV DI,word ptr [BP + 0x16]
1008:51f5  0bff             OR DI,DI
1008:51f7  7c4f             JL 0x1008:5248
1008:51f9  83ff68           CMP DI,0x68
1008:51fc  7d4a             JGE 0x1008:5248
1008:51fe  8bf3             MOV SI,BX
1008:5200  8bc7             MOV AX,DI
1008:5202  c1e002           SHL AX,0x2
1008:5205  03f0             ADD SI,AX
1008:5207  668b4612         MOV EAX,dword ptr [BP + 0x12]
1008:520b  662689841844     MOV dword ptr ES:[SI + 0x4418],EAX
1008:5211  8bf3             MOV SI,BX
1008:5213  8bc7             MOV AX,DI
1008:5215  03c7             ADD AX,DI
1008:5217  03f0             ADD SI,AX
1008:5219  8b4610           MOV AX,word ptr [BP + 0x10]
1008:521c  268984b845       MOV word ptr ES:[SI + 0x45b8],AX
1008:5221  8b460e           MOV AX,word ptr [BP + 0xe]
1008:5224  2689848846       MOV word ptr ES:[SI + 0x4688],AX
1008:5229  8b460c           MOV AX,word ptr [BP + 0xc]
1008:522c  2689845847       MOV word ptr ES:[SI + 0x4758],AX
1008:5231  8b460a           MOV AX,word ptr [BP + 0xa]
1008:5234  2689842848       MOV word ptr ES:[SI + 0x4828],AX
1008:5239  b80100           MOV AX,0x1
1008:523c  2689844843       MOV word ptr ES:[SI + 0x4348],AX
1008:5241  5e               POP SI
1008:5242  5f               POP DI
1008:5243  c9               LEAVE
1008:5244  ca1200           RETF 0x12
LAB_1008_5248:
1008:5248  33c0             XOR AX,AX
1008:524a  5e               POP SI
1008:524b  5f               POP DI
1008:524c  c9               LEAVE
1008:524d  ca1200           RETF 0x12

; ==== stage_SetSlotParamE ====
1008:5250  c8060000         ENTER 0x6,0x0
1008:5254  57               PUSH DI
1008:5255  56               PUSH SI
1008:5256  c57e06           LDS DI,[BP + 0x6]
1008:5259  b96700           MOV CX,0x67
1008:525c  8bc7             MOV AX,DI
1008:525e  8cda             MOV DX,DS
1008:5260  05a675           ADD AX,0x75a6
1008:5263  8946fc           MOV word ptr [BP + -0x4],AX
1008:5266  8ec2             MOV ES,DX
LAB_1008_5268:
1008:5268  8b5efc           MOV BX,word ptr [BP + -0x4]
1008:526b  268b1f           MOV BX,word ptr ES:[BX]
1008:526e  0bdb             OR BX,BX
1008:5270  7e66             JLE 0x1008:52d8
1008:5272  83fb65           CMP BX,0x65
1008:5275  7d61             JGE 0x1008:52d8
1008:5277  8bc3             MOV AX,BX
1008:5279  03c3             ADD AX,BX
1008:527b  8db5a84e         LEA SI,[DI + 0x4ea8]
1008:527f  03f0             ADD SI,AX
1008:5281  8b04             MOV AX,word ptr [SI]
1008:5283  8946fa           MOV word ptr [BP + -0x6],AX
1008:5286  a801             TEST AL,0x1
1008:5288  744e             JZ 0x1008:52d8
1008:528a  f646fa08         TEST byte ptr [BP + -0x6],0x8
1008:528e  7448             JZ 0x1008:52d8
1008:5290  8bf7             MOV SI,DI
1008:5292  8bc3             MOV AX,BX
1008:5294  c1e003           SHL AX,0x3
1008:5297  03f0             ADD SI,AX
1008:5299  8b460c           MOV AX,word ptr [BP + 0xc]
1008:529c  3984a875         CMP word ptr [SI + 0x75a8],AX
1008:52a0  7f36             JG 0x1008:52d8
1008:52a2  8bf7             MOV SI,DI
1008:52a4  8bc3             MOV AX,BX
1008:52a6  c1e003           SHL AX,0x3
1008:52a9  03f0             ADD SI,AX
1008:52ab  8b460c           MOV AX,word ptr [BP + 0xc]
1008:52ae  3984ac75         CMP word ptr [SI + 0x75ac],AX
1008:52b2  7e24             JLE 0x1008:52d8
1008:52b4  8bf7             MOV SI,DI
1008:52b6  8bc3             MOV AX,BX
1008:52b8  c1e003           SHL AX,0x3
1008:52bb  03f0             ADD SI,AX
1008:52bd  8b460a           MOV AX,word ptr [BP + 0xa]
1008:52c0  3984aa75         CMP word ptr [SI + 0x75aa],AX
1008:52c4  7f12             JG 0x1008:52d8
1008:52c6  8bf7             MOV SI,DI
1008:52c8  8bc3             MOV AX,BX
1008:52ca  c1e003           SHL AX,0x3
1008:52cd  03f0             ADD SI,AX
1008:52cf  8b460a           MOV AX,word ptr [BP + 0xa]
1008:52d2  3984ae75         CMP word ptr [SI + 0x75ae],AX
1008:52d6  7f0c             JG 0x1008:52e4
LAB_1008_52d8:
1008:52d8  836efc02         SUB word ptr [BP + -0x4],0x2
1008:52dc  49               DEC CX
1008:52dd  7989             JNS 0x1008:5268
1008:52df  16               PUSH SS
1008:52e0  1f               POP DS
1008:52e1  eb0b             JMP 0x1008:52ee
LAB_1008_52e4:
1008:52e4  16               PUSH SS
1008:52e5  1f               POP DS
1008:52e6  8bc3             MOV AX,BX
1008:52e8  5e               POP SI
1008:52e9  5f               POP DI
1008:52ea  c9               LEAVE
1008:52eb  ca0800           RETF 0x8
LAB_1008_52ee:
1008:52ee  33c0             XOR AX,AX
1008:52f0  5e               POP SI
1008:52f1  5f               POP DI
1008:52f2  c9               LEAVE
1008:52f3  ca0800           RETF 0x8

; ==== stage_PaintBlank ====
1008:52f6  c8080000         ENTER 0x8,0x0
1008:52fa  57               PUSH DI
1008:52fb  56               PUSH SI
1008:52fc  8b7606           MOV SI,word ptr [BP + 0x6]
1008:52ff  8b7e0a           MOV DI,word ptr [BP + 0xa]
1008:5302  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5305  2683bc660400     CMP word ptr ES:[SI + 0x466],0x0
1008:530b  7e26             JLE 0x1008:5333
1008:530d  8d46f8           LEA AX,[BP + -0x8]
1008:5310  16               PUSH SS
1008:5311  50               PUSH AX
1008:5312  666a00           PUSH 0x0
1008:5315  6626ffb46604     PUSH dword ptr ES:[SI + 0x466]
1008:531b  9a4401f012       CALLF 0x12f0:0144
1008:5320  57               PUSH DI
1008:5321  8d46f8           LEA AX,[BP + -0x8]
1008:5324  16               PUSH SS
1008:5325  50               PUSH AX
1008:5326  6a04             PUSH 0x4
1008:5328  9acc00f012       CALLF 0x12f0:00cc
1008:532d  50               PUSH AX
1008:532e  9a6001f012       CALLF 0x12f0:0160
LAB_1008_5333:
1008:5333  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5336  2683bc640400     CMP word ptr ES:[SI + 0x464],0x0
1008:533c  7e2e             JLE 0x1008:536c
1008:533e  8d46f8           LEA AX,[BP + -0x8]
1008:5341  16               PUSH SS
1008:5342  50               PUSH AX
1008:5343  6a00             PUSH 0x0
1008:5345  6626ffb46404     PUSH dword ptr ES:[SI + 0x464]
1008:534b  268b846604       MOV AX,word ptr ES:[SI + 0x466]
1008:5350  05e001           ADD AX,0x1e0
1008:5353  50               PUSH AX
1008:5354  9a4401f012       CALLF 0x12f0:0144
1008:5359  57               PUSH DI
1008:535a  8d46f8           LEA AX,[BP + -0x8]
1008:535d  16               PUSH SS
1008:535e  50               PUSH AX
1008:535f  6a04             PUSH 0x4
1008:5361  9acc00f012       CALLF 0x12f0:00cc
1008:5366  50               PUSH AX
1008:5367  9a6001f012       CALLF 0x12f0:0160
LAB_1008_536c:
1008:536c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:536f  2681bc68048002   CMP word ptr ES:[SI + 0x468],0x280
1008:5376  7e39             JLE 0x1008:53b1
1008:5378  8d46f8           LEA AX,[BP + -0x8]
1008:537b  16               PUSH SS
1008:537c  50               PUSH AX
1008:537d  268b846404       MOV AX,word ptr ES:[SI + 0x464]
1008:5382  058002           ADD AX,0x280
1008:5385  50               PUSH AX
1008:5386  26ffb46604       PUSH word ptr ES:[SI + 0x466]
1008:538b  26ffb46804       PUSH word ptr ES:[SI + 0x468]
1008:5390  268b846604       MOV AX,word ptr ES:[SI + 0x466]
1008:5395  05e001           ADD AX,0x1e0
1008:5398  50               PUSH AX
1008:5399  9a4401f012       CALLF 0x12f0:0144
1008:539e  57               PUSH DI
1008:539f  8d46f8           LEA AX,[BP + -0x8]
1008:53a2  16               PUSH SS
1008:53a3  50               PUSH AX
1008:53a4  6a04             PUSH 0x4
1008:53a6  9acc00f012       CALLF 0x12f0:00cc
1008:53ab  50               PUSH AX
1008:53ac  9a6001f012       CALLF 0x12f0:0160
LAB_1008_53b1:
1008:53b1  8e4608           MOV ES,word ptr [BP + 0x8]
1008:53b4  2681bc6a04e001   CMP word ptr ES:[SI + 0x46a],0x1e0
1008:53bb  7e32             JLE 0x1008:53ef
1008:53bd  8d46f8           LEA AX,[BP + -0x8]
1008:53c0  16               PUSH SS
1008:53c1  50               PUSH AX
1008:53c2  6a00             PUSH 0x0
1008:53c4  268b846604       MOV AX,word ptr ES:[SI + 0x466]
1008:53c9  05e001           ADD AX,0x1e0
1008:53cc  50               PUSH AX
1008:53cd  26ffb46804       PUSH word ptr ES:[SI + 0x468]
1008:53d2  26ffb46a04       PUSH word ptr ES:[SI + 0x46a]
1008:53d7  9a4401f012       CALLF 0x12f0:0144
1008:53dc  57               PUSH DI
1008:53dd  8d46f8           LEA AX,[BP + -0x8]
1008:53e0  16               PUSH SS
1008:53e1  50               PUSH AX
1008:53e2  6a04             PUSH 0x4
1008:53e4  9acc00f012       CALLF 0x12f0:00cc
1008:53e9  50               PUSH AX
1008:53ea  9a6001f012       CALLF 0x12f0:0160
LAB_1008_53ef:
1008:53ef  8e4608           MOV ES,word ptr [BP + 0x8]
1008:53f2  2683bc040500     CMP word ptr ES:[SI + 0x504],0x0
1008:53f8  7458             JZ 0x1008:5452
1008:53fa  2683bc000500     CMP word ptr ES:[SI + 0x500],0x0
1008:5400  7450             JZ 0x1008:5452
1008:5402  26ffb43204       PUSH word ptr ES:[SI + 0x432]
1008:5407  57               PUSH DI
1008:5408  26ffb46404       PUSH word ptr ES:[SI + 0x464]
1008:540d  26ffb46604       PUSH word ptr ES:[SI + 0x466]
1008:5412  666a00           PUSH 0x0
1008:5415  666a00           PUSH 0x0
1008:5418  666a00           PUSH 0x0
1008:541b  666a00           PUSH 0x0
1008:541e  666a00           PUSH 0x0
1008:5421  6a02             PUSH 0x2
1008:5423  9adc01f012       CALLF 0x12f0:01dc
1008:5428  8e4608           MOV ES,word ptr [BP + 0x8]
1008:542b  26ffb43204       PUSH word ptr ES:[SI + 0x432]
1008:5430  26ffb42e04       PUSH word ptr ES:[SI + 0x42e]
1008:5435  6a00             PUSH 0x0
1008:5437  9ae801f012       CALLF 0x12f0:01e8
1008:543c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:543f  26c78406050000   MOV word ptr ES:[SI + 0x506],0x0
1008:5446  6626c784f40401000100 MOV dword ptr ES:[SI + 0x4f4],0x10001
1008:5450  eb39             JMP 0x1008:548b
LAB_1008_5452:
1008:5452  8d46f8           LEA AX,[BP + -0x8]
1008:5455  16               PUSH SS
1008:5456  50               PUSH AX
1008:5457  26ffb46804       PUSH word ptr ES:[SI + 0x468]
1008:545c  26ffb46a04       PUSH word ptr ES:[SI + 0x46a]
1008:5461  268b846804       MOV AX,word ptr ES:[SI + 0x468]
1008:5466  058002           ADD AX,0x280
1008:5469  50               PUSH AX
1008:546a  268b846a04       MOV AX,word ptr ES:[SI + 0x46a]
1008:546f  05e001           ADD AX,0x1e0
1008:5472  50               PUSH AX
1008:5473  9a4401f012       CALLF 0x12f0:0144
1008:5478  57               PUSH DI
1008:5479  8d46f8           LEA AX,[BP + -0x8]
1008:547c  16               PUSH SS
1008:547d  50               PUSH AX
1008:547e  6a04             PUSH 0x4
1008:5480  9acc00f012       CALLF 0x12f0:00cc
1008:5485  50               PUSH AX
1008:5486  9a6001f012       CALLF 0x12f0:0160
LAB_1008_548b:
1008:548b  b80100           MOV AX,0x1
1008:548e  5e               POP SI
1008:548f  5f               POP DI
1008:5490  c9               LEAVE
1008:5491  ca0600           RETF 0x6

; ==== stage_ClearFlag506 ====
1008:5494  55               PUSH BP
1008:5495  8bec             MOV BP,SP
1008:5497  c45e06           LES BX,[BP + 0x6]
1008:549a  b80100           MOV AX,0x1
1008:549d  26c78706050000   MOV word ptr ES:[BX + 0x506],0x0
1008:54a4  c9               LEAVE
1008:54a5  ca0400           RETF 0x4

; ==== stage_SetRunning ====
1008:54a8  55               PUSH BP
1008:54a9  8bec             MOV BP,SP
1008:54ab  837e0a01         CMP word ptr [BP + 0xa],0x1
1008:54af  1bc0             SBB AX,AX
1008:54b1  24fe             AND AL,0xfe
1008:54b3  40               INC AX
1008:54b4  c45e06           LES BX,[BP + 0x6]
1008:54b7  2689870005       MOV word ptr ES:[BX + 0x500],AX
1008:54bc  b80100           MOV AX,0x1
1008:54bf  c9               LEAVE
1008:54c0  ca0600           RETF 0x6

; ==== take_SetAnimRunning ====
1008:54c4  55               PUSH BP
1008:54c5  8bec             MOV BP,SP
1008:54c7  c45e06           LES BX,[BP + 0x6]
1008:54ca  2683bf040500     CMP word ptr ES:[BX + 0x504],0x0
1008:54d0  741e             JZ 0x1008:54f0
1008:54d2  837e0a00         CMP word ptr [BP + 0xa],0x0
1008:54d6  740a             JZ 0x1008:54e2
1008:54d8  26c78702050100   MOV word ptr ES:[BX + 0x502],0x1
1008:54df  eb08             JMP 0x1008:54e9
LAB_1008_54e2:
1008:54e2  26c78702050000   MOV word ptr ES:[BX + 0x502],0x0
LAB_1008_54e9:
1008:54e9  b80100           MOV AX,0x1
1008:54ec  c9               LEAVE
1008:54ed  ca0600           RETF 0x6
LAB_1008_54f0:
1008:54f0  33c0             XOR AX,AX
1008:54f2  2689870205       MOV word ptr ES:[BX + 0x502],AX
1008:54f7  c9               LEAVE
1008:54f8  ca0600           RETF 0x6

; ==== FUN_1008_54fc ====
1008:54fc  c80c0000         ENTER 0xc,0x0
1008:5500  57               PUSH DI
1008:5501  56               PUSH SI
1008:5502  c47606           LES SI,[BP + 0x6]
1008:5505  2683bc000500     CMP word ptr ES:[SI + 0x500],0x0
1008:550b  0f84eb00         JZ 0x1008:55fa
1008:550f  2683bc040500     CMP word ptr ES:[SI + 0x504],0x0
1008:5515  0f84e100         JZ 0x1008:55fa
1008:5519  6a65             PUSH 0x65
1008:551b  06               PUSH ES
1008:551c  56               PUSH SI
1008:551d  9aec991810       CALLF 0x1018:99ec
1008:5522  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5525  26f684724f02     TEST byte ptr ES:[SI + 0x4f72],0x2
1008:552b  0f84c200         JZ 0x1008:55f1
1008:552f  33ff             XOR DI,DI
1008:5531  8d46f8           LEA AX,[BP + -0x8]
1008:5534  16               PUSH SS
1008:5535  50               PUSH AX
1008:5536  9a4801f012       CALLF 0x12f0:0148
1008:553b  8e4608           MOV ES,word ptr [BP + 0x8]
1008:553e  2639bc1405       CMP word ptr ES:[SI + 0x514],DI
1008:5543  741e             JZ 0x1008:5563
1008:5545  06               PUSH ES
1008:5546  56               PUSH SI
1008:5547  9a20162010       CALLF 0x1020:1620
1008:554c  8d46f8           LEA AX,[BP + -0x8]
1008:554f  16               PUSH SS
1008:5550  50               PUSH AX
1008:5551  8bc6             MOV AX,SI
1008:5553  8b5608           MOV DX,word ptr [BP + 0x8]
1008:5556  051605           ADD AX,0x516
1008:5559  52               PUSH DX
1008:555a  50               PUSH AX
1008:555b  9a4c01f012       CALLF 0x12f0:014c
1008:5560  bf0100           MOV DI,0x1
LAB_1008_5563:
1008:5563  ff7608           PUSH word ptr [BP + 0x8]
1008:5566  56               PUSH SI
1008:5567  9ab4172010       CALLF 0x1020:17b4
1008:556c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:556f  2683bc140500     CMP word ptr ES:[SI + 0x514],0x0
1008:5575  740a             JZ 0x1008:5581
1008:5577  06               PUSH ES
1008:5578  56               PUSH SI
1008:5579  9a72192010       CALLF 0x1020:1972
1008:557e  bf0100           MOV DI,0x1
LAB_1008_5581:
1008:5581  0bff             OR DI,DI
1008:5583  744e             JZ 0x1008:55d3
1008:5585  8bc6             MOV AX,SI
1008:5587  8b5608           MOV DX,word ptr [BP + 0x8]
1008:558a  053804           ADD AX,0x438
1008:558d  52               PUSH DX
1008:558e  50               PUSH AX
1008:558f  8d4ef8           LEA CX,[BP + -0x8]
1008:5592  16               PUSH SS
1008:5593  51               PUSH CX
1008:5594  8d8c1605         LEA CX,[SI + 0x516]
1008:5598  52               PUSH DX
1008:5599  51               PUSH CX
1008:559a  8946f4           MOV word ptr [BP + -0xc],AX
1008:559d  8956f6           MOV word ptr [BP + -0xa],DX
1008:55a0  9a5c01f012       CALLF 0x12f0:015c
1008:55a5  8e4608           MOV ES,word ptr [BP + 0x8]
1008:55a8  26ffb43404       PUSH word ptr ES:[SI + 0x434]
1008:55ad  c45ef4           LES BX,[BP + -0xc]
1008:55b0  26ff37           PUSH word ptr ES:[BX]
1008:55b3  8e4608           MOV ES,word ptr [BP + 0x8]
1008:55b6  26ffb43a04       PUSH word ptr ES:[SI + 0x43a]
1008:55bb  26ffb43c04       PUSH word ptr ES:[SI + 0x43c]
1008:55c0  26ffb43e04       PUSH word ptr ES:[SI + 0x43e]
1008:55c5  9adc00f012       CALLF 0x12f0:00dc
1008:55ca  ff7608           PUSH word ptr [BP + 0x8]
1008:55cd  56               PUSH SI
1008:55ce  9a34e91810       CALLF 0x1018:e934
LAB_1008_55d3:
1008:55d3  8bc6             MOV AX,SI
1008:55d5  8b5608           MOV DX,word ptr [BP + 0x8]
1008:55d8  05107c           ADD AX,0x7c10
1008:55db  52               PUSH DX
1008:55dc  50               PUSH AX
1008:55dd  8d84d078         LEA AX,[SI + 0x78d0]
1008:55e1  52               PUSH DX
1008:55e2  50               PUSH AX
1008:55e3  9a4c01f012       CALLF 0x12f0:014c
1008:55e8  8e4608           MOV ES,word ptr [BP + 0x8]
1008:55eb  2680a4724ffd     AND byte ptr ES:[SI + 0x4f72],0xfd
LAB_1008_55f1:
1008:55f1  b80100           MOV AX,0x1
1008:55f4  5e               POP SI
1008:55f5  5f               POP DI
1008:55f6  c9               LEAVE
1008:55f7  ca0400           RETF 0x4
LAB_1008_55fa:
1008:55fa  33c0             XOR AX,AX
1008:55fc  5e               POP SI
1008:55fd  5f               POP DI
1008:55fe  c9               LEAVE
1008:55ff  ca0400           RETF 0x4

; ==== engine_FrameUpdate ====
1008:5602  55               PUSH BP
1008:5603  8bec             MOV BP,SP
1008:5605  56               PUSH SI
1008:5606  c47606           LES SI,[BP + 0x6]
1008:5609  2683bc040500     CMP word ptr ES:[SI + 0x504],0x0
1008:560f  750d             JNZ 0x1008:561e
1008:5611  33c0             XOR AX,AX
1008:5613  2689840a05       MOV word ptr ES:[SI + 0x50a],AX
1008:5618  5e               POP SI
1008:5619  c9               LEAVE
1008:561a  ca0800           RETF 0x8
LAB_1008_561e:
1008:561e  2683bc000501     CMP word ptr ES:[SI + 0x500],0x1
1008:5624  751a             JNZ 0x1008:5640
1008:5626  668b460a         MOV EAX,dword ptr [BP + 0xa]
1008:562a  66262b84d404     SUB EAX,dword ptr ES:[SI + 0x4d4]
1008:5630  66260184d004     ADD dword ptr ES:[SI + 0x4d0],EAX
1008:5636  668b460a         MOV EAX,dword ptr [BP + 0xa]
1008:563a  66268984d404     MOV dword ptr ES:[SI + 0x4d4],EAX
LAB_1008_5640:
1008:5640  268b840a05       MOV AX,word ptr ES:[SI + 0x50a]
1008:5645  0bc0             OR AX,AX
1008:5647  7407             JZ 0x1008:5650
1008:5649  48               DEC AX
1008:564a  48               DEC AX
1008:564b  744d             JZ 0x1008:569a
1008:564d  e9ea00           JMP 0x1008:573a
LAB_1008_5650:
1008:5650  2683bc000500     CMP word ptr ES:[SI + 0x500],0x0
1008:5656  0f84e700         JZ 0x1008:5741
1008:565a  2683bc020501     CMP word ptr ES:[SI + 0x502],0x1
1008:5660  7509             JNZ 0x1008:566b
1008:5662  ff7608           PUSH word ptr [BP + 0x8]
1008:5665  56               PUSH SI
1008:5666  9ac29e1810       CALLF 0x1018:9ec2
LAB_1008_566b:
1008:566b  ff7608           PUSH word ptr [BP + 0x8]
1008:566e  56               PUSH SI
1008:566f  9aaaa21810       CALLF 0x1018:a2aa
1008:5674  ff7608           PUSH word ptr [BP + 0x8]
1008:5677  56               PUSH SI
1008:5678  9ad60d2010       CALLF 0x1020:0dd6
1008:567d  ff7608           PUSH word ptr [BP + 0x8]
1008:5680  56               PUSH SI
1008:5681  9a08142010       CALLF 0x1020:1408
1008:5686  0bc0             OR AX,AX
1008:5688  0f84b500         JZ 0x1008:5741
1008:568c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:568f  26c7840a050200   MOV word ptr ES:[SI + 0x50a],0x2
1008:5696  e9a800           JMP 0x1008:5741
LAB_1008_569a:
1008:569a  2683bcf80400     CMP word ptr ES:[SI + 0x4f8],0x0
1008:56a0  7415             JZ 0x1008:56b7
1008:56a2  6a00             PUSH 0x0
1008:56a4  ff7608           PUSH word ptr [BP + 0x8]
1008:56a7  56               PUSH SI
1008:56a8  9a2aa91810       CALLF 0x1018:a92a
1008:56ad  8e4608           MOV ES,word ptr [BP + 0x8]
1008:56b0  26c784f8040000   MOV word ptr ES:[SI + 0x4f8],0x0
LAB_1008_56b7:
1008:56b7  ff7608           PUSH word ptr [BP + 0x8]
1008:56ba  56               PUSH SI
1008:56bb  9a20162010       CALLF 0x1020:1620
1008:56c0  8bc6             MOV AX,SI
1008:56c2  8b5608           MOV DX,word ptr [BP + 0x8]
1008:56c5  054804           ADD AX,0x448
1008:56c8  52               PUSH DX
1008:56c9  50               PUSH AX
1008:56ca  9a5001f012       CALLF 0x12f0:0150
1008:56cf  0bc0             OR AX,AX
1008:56d1  7511             JNZ 0x1008:56e4
1008:56d3  8bc6             MOV AX,SI
1008:56d5  8b5608           MOV DX,word ptr [BP + 0x8]
1008:56d8  054804           ADD AX,0x448
1008:56db  52               PUSH DX
1008:56dc  50               PUSH AX
1008:56dd  52               PUSH DX
1008:56de  56               PUSH SI
1008:56df  9adab01810       CALLF 0x1018:b0da
LAB_1008_56e4:
1008:56e4  8e4608           MOV ES,word ptr [BP + 0x8]
1008:56e7  26c7840c050000   MOV word ptr ES:[SI + 0x50c],0x0
1008:56ee  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_56f1:
1008:56f1  268b9c0c05       MOV BX,word ptr ES:[SI + 0x50c]
1008:56f6  03db             ADD BX,BX
1008:56f8  268b88d874       MOV CX,word ptr ES:[BX + SI + 0x74d8]
1008:56fd  83f965           CMP CX,0x65
1008:5700  7d0d             JGE 0x1008:570f
1008:5702  51               PUSH CX
1008:5703  ff7608           PUSH word ptr [BP + 0x8]
1008:5706  56               PUSH SI
1008:5707  9af6e71810       CALLF 0x1018:e7f6
1008:570c  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_570f:
1008:570f  26ff840c05       INC word ptr ES:[SI + 0x50c]
1008:5714  2683bc0c0568     CMP word ptr ES:[SI + 0x50c],0x68
1008:571a  7cd5             JL 0x1008:56f1
1008:571c  ff7608           PUSH word ptr [BP + 0x8]
1008:571f  56               PUSH SI
1008:5720  9ab4172010       CALLF 0x1020:17b4
1008:5725  ff7608           PUSH word ptr [BP + 0x8]
1008:5728  56               PUSH SI
1008:5729  9a72192010       CALLF 0x1020:1972
1008:572e  ff7608           PUSH word ptr [BP + 0x8]
1008:5731  56               PUSH SI
1008:5732  9a34e91810       CALLF 0x1018:e934
1008:5737  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_573a:
1008:573a  26c7840a050000   MOV word ptr ES:[SI + 0x50a],0x0
LAB_1008_5741:
1008:5741  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5744  268b840a05       MOV AX,word ptr ES:[SI + 0x50a]
1008:5749  5e               POP SI
1008:574a  c9               LEAVE
1008:574b  ca0800           RETF 0x8

; ==== app_LoadSettings ====
1008:574e  c80e0000         ENTER 0xe,0x0
1008:5752  57               PUSH DI
1008:5753  56               PUSH SI
1008:5754  c45e06           LES BX,[BP + 0x6]
1008:5757  26c707ca5f       MOV word ptr ES:[BX],0x5fca
1008:575c  26c747020810     MOV word ptr ES:[BX + 0x2],0x1008
1008:5762  662bc0           SUB EAX,EAX
1008:5765  6626894738       MOV dword ptr ES:[BX + 0x38],EAX
1008:576a  662689473c       MOV dword ptr ES:[BX + 0x3c],EAX
1008:576f  6626894740       MOV dword ptr ES:[BX + 0x40],EAX
1008:5774  6626894744       MOV dword ptr ES:[BX + 0x44],EAX
1008:5779  26894748         MOV word ptr ES:[BX + 0x48],AX
1008:577d  26c747360100     MOV word ptr ES:[BX + 0x36],0x1
1008:5783  26894734         MOV word ptr ES:[BX + 0x34],AX
1008:5787  a37002           MOV [0x270],AX
1008:578a  a37202           MOV [0x272],AX
1008:578d  a37402           MOV [0x274],AX
1008:5790  a37602           MOV [0x276],AX
1008:5793  680810           PUSH 0x1008
1008:5796  68bc5f           PUSH 0x5fbc
1008:5799  680810           PUSH 0x1008
1008:579c  68ae5f           PUSH 0x5fae
1008:579f  680810           PUSH 0x1008
1008:57a2  68a85f           PUSH 0x5fa8
1008:57a5  8d4ef2           LEA CX,[BP + -0xe]
1008:57a8  16               PUSH SS
1008:57a9  51               PUSH CX
1008:57aa  6a0f             PUSH 0xf
1008:57ac  680810           PUSH 0x1008
1008:57af  68e038           PUSH 0x38e0
1008:57b2  9a7000f012       CALLF 0x12f0:0070
1008:57b7  8d46f2           LEA AX,[BP + -0xe]
1008:57ba  16               PUSH SS
1008:57bb  50               PUSH AX
1008:57bc  9a96800010       CALLF 0x1000:8096
1008:57c1  83c404           ADD SP,0x4
1008:57c4  bbc45f           MOV BX,0x5fc4
1008:57c7  b80810           MOV AX,0x1008
1008:57ca  8bfb             MOV DI,BX
1008:57cc  8d76f2           LEA SI,[BP + -0xe]
1008:57cf  8ec0             MOV ES,AX
1008:57d1  b9ffff           MOV CX,0xffff
1008:57d4  33c0             XOR AX,AX
1008:57d6  f2ae             SCASB.REPNE ES:DI
1008:57d8  f7d1             NOT CX
1008:57da  2bf9             SUB DI,CX
1008:57dc  f3a6             CMPSB.REPE ES:DI,SI
1008:57de  7405             JZ 0x1008:57e5
1008:57e0  1bc0             SBB AX,AX
1008:57e2  1dffff           SBB AX,0xffff
LAB_1008_57e5:
1008:57e5  0bc0             OR AX,AX
1008:57e7  7509             JNZ 0x1008:57f2
1008:57e9  c45e06           LES BX,[BP + 0x6]
1008:57ec  26c747340100     MOV word ptr ES:[BX + 0x34],0x1
LAB_1008_57f2:
1008:57f2  c45e06           LES BX,[BP + 0x6]
1008:57f5  33c0             XOR AX,AX
1008:57f7  26c7472e0200     MOV word ptr ES:[BX + 0x2e],0x2
1008:57fd  26894730         MOV word ptr ES:[BX + 0x30],AX
1008:5801  26894732         MOV word ptr ES:[BX + 0x32],AX
1008:5805  8b460e           MOV AX,word ptr [BP + 0xe]
1008:5808  26894728         MOV word ptr ES:[BX + 0x28],AX
1008:580c  8b460c           MOV AX,word ptr [BP + 0xc]
1008:580f  2689472a         MOV word ptr ES:[BX + 0x2a],AX
1008:5813  8b460a           MOV AX,word ptr [BP + 0xa]
1008:5816  2689472c         MOV word ptr ES:[BX + 0x2c],AX
1008:581a  662bc0           SUB EAX,EAX
1008:581d  6626894710       MOV dword ptr ES:[BX + 0x10],EAX
1008:5822  662689470c       MOV dword ptr ES:[BX + 0xc],EAX
1008:5827  6626894708       MOV dword ptr ES:[BX + 0x8],EAX
1008:582c  6626894704       MOV dword ptr ES:[BX + 0x4],EAX
1008:5831  682803           PUSH 0x328
1008:5834  9a76830010       CALLF 0x1000:8376
1008:5839  83c402           ADD SP,0x2
1008:583c  8946fc           MOV word ptr [BP + -0x4],AX
1008:583f  8956fe           MOV word ptr [BP + -0x2],DX
1008:5842  0bd0             OR DX,AX
1008:5844  741a             JZ 0x1008:5860
1008:5846  66ff7606         PUSH dword ptr [BP + 0x6]
1008:584a  ff76fe           PUSH word ptr [BP + -0x2]
1008:584d  50               PUSH AX
1008:584e  9a04121810       CALLF 0x1018:1204
1008:5853  c45e06           LES BX,[BP + 0x6]
1008:5856  26894720         MOV word ptr ES:[BX + 0x20],AX
1008:585a  26895722         MOV word ptr ES:[BX + 0x22],DX
1008:585e  eb0c             JMP 0x1008:586c
LAB_1008_5860:
1008:5860  c45e06           LES BX,[BP + 0x6]
1008:5863  6626c7472000000000 MOV dword ptr ES:[BX + 0x20],0x0
LAB_1008_586c:
1008:586c  6a08             PUSH 0x8
1008:586e  9a76830010       CALLF 0x1000:8376
1008:5873  83c402           ADD SP,0x2
1008:5876  8956fe           MOV word ptr [BP + -0x2],DX
1008:5879  0bd0             OR DX,AX
1008:587b  7417             JZ 0x1008:5894
1008:587d  ff76fe           PUSH word ptr [BP + -0x2]
1008:5880  50               PUSH AX
1008:5881  9a8a871010       CALLF 0x1010:878a
1008:5886  c45e06           LES BX,[BP + 0x6]
1008:5889  26894710         MOV word ptr ES:[BX + 0x10],AX
1008:588d  26895712         MOV word ptr ES:[BX + 0x12],DX
1008:5891  eb0d             JMP 0x1008:58a0
LAB_1008_5894:
1008:5894  c45e06           LES BX,[BP + 0x6]
1008:5897  6626c7471000000000 MOV dword ptr ES:[BX + 0x10],0x0
LAB_1008_58a0:
1008:58a0  68be03           PUSH 0x3be
1008:58a3  9a76830010       CALLF 0x1000:8376
1008:58a8  83c402           ADD SP,0x2
1008:58ab  8956fe           MOV word ptr [BP + -0x2],DX
1008:58ae  0bd0             OR DX,AX
1008:58b0  7420             JZ 0x1008:58d2
1008:58b2  c45e06           LES BX,[BP + 0x6]
1008:58b5  06               PUSH ES
1008:58b6  53               PUSH BX
1008:58b7  6626ff7710       PUSH dword ptr ES:[BX + 0x10]
1008:58bc  ff76fe           PUSH word ptr [BP + -0x2]
1008:58bf  50               PUSH AX
1008:58c0  9a1a2d1010       CALLF 0x1010:2d1a
1008:58c5  c45e06           LES BX,[BP + 0x6]
1008:58c8  2689470c         MOV word ptr ES:[BX + 0xc],AX
1008:58cc  2689570e         MOV word ptr ES:[BX + 0xe],DX
1008:58d0  eb0c             JMP 0x1008:58de
LAB_1008_58d2:
1008:58d2  c45e06           LES BX,[BP + 0x6]
1008:58d5  6626c7470c00000000 MOV dword ptr ES:[BX + 0xc],0x0
LAB_1008_58de:
1008:58de  688801           PUSH 0x188
1008:58e1  9a76830010       CALLF 0x1000:8376
1008:58e6  83c402           ADD SP,0x2
1008:58e9  8956fe           MOV word ptr [BP + -0x2],DX
1008:58ec  0bd0             OR DX,AX
1008:58ee  7426             JZ 0x1008:5916
1008:58f0  c45e06           LES BX,[BP + 0x6]
1008:58f3  06               PUSH ES
1008:58f4  53               PUSH BX
1008:58f5  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:58fa  6626ff7710       PUSH dword ptr ES:[BX + 0x10]
1008:58ff  ff76fe           PUSH word ptr [BP + -0x2]
1008:5902  50               PUSH AX
1008:5903  9ac8c90810       CALLF 0x1008:c9c8
1008:5908  c45e06           LES BX,[BP + 0x6]
1008:590b  26894708         MOV word ptr ES:[BX + 0x8],AX
1008:590f  2689570a         MOV word ptr ES:[BX + 0xa],DX
1008:5913  eb0d             JMP 0x1008:5922
LAB_1008_5916:
1008:5916  c45e06           LES BX,[BP + 0x6]
1008:5919  6626c7470800000000 MOV dword ptr ES:[BX + 0x8],0x0
LAB_1008_5922:
1008:5922  6818ac           PUSH -0x53e8
1008:5925  9a76830010       CALLF 0x1000:8376
1008:592a  83c402           ADD SP,0x2
1008:592d  8956fe           MOV word ptr [BP + -0x2],DX
1008:5930  0bd0             OR DX,AX
1008:5932  7424             JZ 0x1008:5958
1008:5934  c45e06           LES BX,[BP + 0x6]
1008:5937  06               PUSH ES
1008:5938  53               PUSH BX
1008:5939  26ff772a         PUSH word ptr ES:[BX + 0x2a]
1008:593d  26ff772c         PUSH word ptr ES:[BX + 0x2c]
1008:5941  ff76fe           PUSH word ptr [BP + -0x2]
1008:5944  50               PUSH AX
1008:5945  9ae03c0810       CALLF 0x1008:3ce0
1008:594a  c45e06           LES BX,[BP + 0x6]
1008:594d  26894704         MOV word ptr ES:[BX + 0x4],AX
1008:5951  26895706         MOV word ptr ES:[BX + 0x6],DX
1008:5955  eb0d             JMP 0x1008:5964
LAB_1008_5958:
1008:5958  c45e06           LES BX,[BP + 0x6]
1008:595b  6626c7470400000000 MOV dword ptr ES:[BX + 0x4],0x0
LAB_1008_5964:
1008:5964  685c01           PUSH 0x15c
1008:5967  9a76830010       CALLF 0x1000:8376
1008:596c  83c402           ADD SP,0x2
1008:596f  8956fe           MOV word ptr [BP + -0x2],DX
1008:5972  0bd0             OR DX,AX
1008:5974  741a             JZ 0x1008:5990
1008:5976  66ff7606         PUSH dword ptr [BP + 0x6]
1008:597a  ff76fe           PUSH word ptr [BP + -0x2]
1008:597d  50               PUSH AX
1008:597e  9ab0961010       CALLF 0x1010:96b0
1008:5983  c45e06           LES BX,[BP + 0x6]
1008:5986  26894718         MOV word ptr ES:[BX + 0x18],AX
1008:598a  2689571a         MOV word ptr ES:[BX + 0x1a],DX
1008:598e  eb0c             JMP 0x1008:599c
LAB_1008_5990:
1008:5990  c45e06           LES BX,[BP + 0x6]
1008:5993  6626c7471800000000 MOV dword ptr ES:[BX + 0x18],0x0
LAB_1008_599c:
1008:599c  689e10           PUSH 0x109e
1008:599f  9a76830010       CALLF 0x1000:8376
1008:59a4  83c402           ADD SP,0x2
1008:59a7  8956fe           MOV word ptr [BP + -0x2],DX
1008:59aa  0bd0             OR DX,AX
1008:59ac  741a             JZ 0x1008:59c8
1008:59ae  66ff7606         PUSH dword ptr [BP + 0x6]
1008:59b2  ff76fe           PUSH word ptr [BP + -0x2]
1008:59b5  50               PUSH AX
1008:59b6  9a42881010       CALLF 0x1010:8842
1008:59bb  c45e06           LES BX,[BP + 0x6]
1008:59be  2689471c         MOV word ptr ES:[BX + 0x1c],AX
1008:59c2  2689571e         MOV word ptr ES:[BX + 0x1e],DX
1008:59c6  eb0c             JMP 0x1008:59d4
LAB_1008_59c8:
1008:59c8  c45e06           LES BX,[BP + 0x6]
1008:59cb  6626c7471c00000000 MOV dword ptr ES:[BX + 0x1c],0x0
LAB_1008_59d4:
1008:59d4  c45e06           LES BX,[BP + 0x6]
1008:59d7  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1008:59db  260b4708         OR AX,word ptr ES:[BX + 0x8]
1008:59df  740f             JZ 0x1008:59f0
1008:59e1  268a472e         MOV AL,byte ptr ES:[BX + 0x2e]
1008:59e5  50               PUSH AX
1008:59e6  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1008:59eb  9a80d00810       CALLF 0x1008:d080
LAB_1008_59f0:
1008:59f0  8b4606           MOV AX,word ptr [BP + 0x6]
1008:59f3  8b5608           MOV DX,word ptr [BP + 0x8]
1008:59f6  5e               POP SI
1008:59f7  5f               POP DI
1008:59f8  c9               LEAVE
1008:59f9  ca0a00           RETF 0xa

; ==== app_Shutdown ====
1008:59fc  c8180000         ENTER 0x18,0x0
1008:5a00  57               PUSH DI
1008:5a01  56               PUSH SI
1008:5a02  8b7606           MOV SI,word ptr [BP + 0x6]
1008:5a05  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5a08  26c704ca5f       MOV word ptr ES:[SI],0x5fca
1008:5a0d  26c744020810     MOV word ptr ES:[SI + 0x2],0x1008
1008:5a13  6626c7441400000000 MOV dword ptr ES:[SI + 0x14],0x0
1008:5a1c  26c744480100     MOV word ptr ES:[SI + 0x48],0x1
1008:5a22  6626ff741c       PUSH dword ptr ES:[SI + 0x1c]
1008:5a27  9ace8b1010       CALLF 0x1010:8bce
1008:5a2c  6a00             PUSH 0x0
1008:5a2e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5a31  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1008:5a36  9aa8540810       CALLF 0x1008:54a8
1008:5a3b  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5a3e  6626837c1400     CMP dword ptr ES:[SI + 0x14],0x0
1008:5a44  7412             JZ 0x1008:5a58
1008:5a46  6a04             PUSH 0x4
1008:5a48  6626ff7414       PUSH dword ptr ES:[SI + 0x14]
1008:5a4d  26c45c14         LES BX,ES:[SI + 0x14]
1008:5a51  26c41f           LES BX,ES:[BX]
1008:5a54  26ff5f24         CALLF [BX + 0x24]
LAB_1008_5a58:
1008:5a58  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5a5b  6626837c1000     CMP dword ptr ES:[SI + 0x10],0x0
1008:5a61  7430             JZ 0x1008:5a93
1008:5a63  268b4410         MOV AX,word ptr ES:[SI + 0x10]
1008:5a67  268b5412         MOV DX,word ptr ES:[SI + 0x12]
1008:5a6b  8bf8             MOV DI,AX
1008:5a6d  8956fe           MOV word ptr [BP + -0x2],DX
1008:5a70  0bd0             OR DX,AX
1008:5a72  741f             JZ 0x1008:5a93
1008:5a74  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:5a77  50               PUSH AX
1008:5a78  57               PUSH DI
1008:5a79  897ef8           MOV word ptr [BP + -0x8],DI
1008:5a7c  8946fa           MOV word ptr [BP + -0x6],AX
1008:5a7f  9aa4871010       CALLF 0x1010:87a4
1008:5a84  66ff76f8         PUSH dword ptr [BP + -0x8]
1008:5a88  9aa4830010       CALLF 0x1000:83a4
1008:5a8d  83c404           ADD SP,0x4
1008:5a90  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_5a93:
1008:5a93  6626837c0800     CMP dword ptr ES:[SI + 0x8],0x0
1008:5a99  7430             JZ 0x1008:5acb
1008:5a9b  268b4408         MOV AX,word ptr ES:[SI + 0x8]
1008:5a9f  268b540a         MOV DX,word ptr ES:[SI + 0xa]
1008:5aa3  8bf8             MOV DI,AX
1008:5aa5  8956fe           MOV word ptr [BP + -0x2],DX
1008:5aa8  0bd0             OR DX,AX
1008:5aaa  741f             JZ 0x1008:5acb
1008:5aac  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:5aaf  50               PUSH AX
1008:5ab0  57               PUSH DI
1008:5ab1  897ef4           MOV word ptr [BP + -0xc],DI
1008:5ab4  8946f6           MOV word ptr [BP + -0xa],AX
1008:5ab7  9a80cb0810       CALLF 0x1008:cb80
1008:5abc  66ff76f4         PUSH dword ptr [BP + -0xc]
1008:5ac0  9aa4830010       CALLF 0x1000:83a4
1008:5ac5  83c404           ADD SP,0x4
1008:5ac8  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_5acb:
1008:5acb  6626837c0400     CMP dword ptr ES:[SI + 0x4],0x0
1008:5ad1  7430             JZ 0x1008:5b03
1008:5ad3  268b4404         MOV AX,word ptr ES:[SI + 0x4]
1008:5ad7  268b5406         MOV DX,word ptr ES:[SI + 0x6]
1008:5adb  8bf8             MOV DI,AX
1008:5add  8956fe           MOV word ptr [BP + -0x2],DX
1008:5ae0  0bd0             OR DX,AX
1008:5ae2  741f             JZ 0x1008:5b03
1008:5ae4  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:5ae7  50               PUSH AX
1008:5ae8  57               PUSH DI
1008:5ae9  897ef0           MOV word ptr [BP + -0x10],DI
1008:5aec  8946f2           MOV word ptr [BP + -0xe],AX
1008:5aef  9a5e440810       CALLF 0x1008:445e
1008:5af4  66ff76f0         PUSH dword ptr [BP + -0x10]
1008:5af8  9aa4830010       CALLF 0x1000:83a4
1008:5afd  83c404           ADD SP,0x4
1008:5b00  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_5b03:
1008:5b03  6626837c1800     CMP dword ptr ES:[SI + 0x18],0x0
1008:5b09  7430             JZ 0x1008:5b3b
1008:5b0b  268b4418         MOV AX,word ptr ES:[SI + 0x18]
1008:5b0f  268b541a         MOV DX,word ptr ES:[SI + 0x1a]
1008:5b13  8bf8             MOV DI,AX
1008:5b15  8956fe           MOV word ptr [BP + -0x2],DX
1008:5b18  0bd0             OR DX,AX
1008:5b1a  741f             JZ 0x1008:5b3b
1008:5b1c  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:5b1f  50               PUSH AX
1008:5b20  57               PUSH DI
1008:5b21  897eec           MOV word ptr [BP + -0x14],DI
1008:5b24  8946ee           MOV word ptr [BP + -0x12],AX
1008:5b27  9a46971010       CALLF 0x1010:9746
1008:5b2c  66ff76ec         PUSH dword ptr [BP + -0x14]
1008:5b30  9aa4830010       CALLF 0x1000:83a4
1008:5b35  83c404           ADD SP,0x4
1008:5b38  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_5b3b:
1008:5b3b  6626837c1c00     CMP dword ptr ES:[SI + 0x1c],0x0
1008:5b41  7430             JZ 0x1008:5b73
1008:5b43  268b441c         MOV AX,word ptr ES:[SI + 0x1c]
1008:5b47  268b541e         MOV DX,word ptr ES:[SI + 0x1e]
1008:5b4b  8bf8             MOV DI,AX
1008:5b4d  8956fe           MOV word ptr [BP + -0x2],DX
1008:5b50  0bd0             OR DX,AX
1008:5b52  741f             JZ 0x1008:5b73
1008:5b54  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:5b57  50               PUSH AX
1008:5b58  57               PUSH DI
1008:5b59  897ee8           MOV word ptr [BP + -0x18],DI
1008:5b5c  8946ea           MOV word ptr [BP + -0x16],AX
1008:5b5f  9a4e8a1010       CALLF 0x1010:8a4e
1008:5b64  66ff76e8         PUSH dword ptr [BP + -0x18]
1008:5b68  9aa4830010       CALLF 0x1000:83a4
1008:5b6d  83c404           ADD SP,0x4
1008:5b70  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_5b73:
1008:5b73  6626837c2000     CMP dword ptr ES:[SI + 0x20],0x0
1008:5b79  7423             JZ 0x1008:5b9e
1008:5b7b  268b4420         MOV AX,word ptr ES:[SI + 0x20]
1008:5b7f  268b5422         MOV DX,word ptr ES:[SI + 0x22]
1008:5b83  8bf8             MOV DI,AX
1008:5b85  8956fe           MOV word ptr [BP + -0x2],DX
1008:5b88  0bd0             OR DX,AX
1008:5b8a  7412             JZ 0x1008:5b9e
1008:5b8c  6a01             PUSH 0x1
1008:5b8e  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:5b91  50               PUSH AX
1008:5b92  57               PUSH DI
1008:5b93  8ec0             MOV ES,AX
1008:5b95  26c41d           LES BX,ES:[DI]
1008:5b98  26ff1f           CALLF [BX]
1008:5b9b  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_5b9e:
1008:5b9e  268b440e         MOV AX,word ptr ES:[SI + 0xe]
1008:5ba2  260b440c         OR AX,word ptr ES:[SI + 0xc]
1008:5ba6  7420             JZ 0x1008:5bc8
1008:5ba8  268b440c         MOV AX,word ptr ES:[SI + 0xc]
1008:5bac  268b540e         MOV DX,word ptr ES:[SI + 0xe]
1008:5bb0  8bf8             MOV DI,AX
1008:5bb2  8956fe           MOV word ptr [BP + -0x2],DX
1008:5bb5  0bd0             OR DX,AX
1008:5bb7  740f             JZ 0x1008:5bc8
1008:5bb9  6a01             PUSH 0x1
1008:5bbb  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:5bbe  50               PUSH AX
1008:5bbf  57               PUSH DI
1008:5bc0  8ec0             MOV ES,AX
1008:5bc2  26c41d           LES BX,ES:[DI]
1008:5bc5  26ff1f           CALLF [BX]
LAB_1008_5bc8:
1008:5bc8  5e               POP SI
1008:5bc9  5f               POP DI
1008:5bca  c9               LEAVE
1008:5bcb  ca0400           RETF 0x4

; ==== app_LoadString ====
1008:5bce  55               PUSH BP
1008:5bcf  8bec             MOV BP,SP
1008:5bd1  57               PUSH DI
1008:5bd2  56               PUSH SI
1008:5bd3  8b7606           MOV SI,word ptr [BP + 0x6]
1008:5bd6  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5bd9  26ff7428         PUSH word ptr ES:[SI + 0x28]
1008:5bdd  ff760a           PUSH word ptr [BP + 0xa]
1008:5be0  8d444a           LEA AX,[SI + 0x4a]
1008:5be3  06               PUSH ES
1008:5be4  50               PUSH AX
1008:5be5  680001           PUSH 0x100
1008:5be8  8bf0             MOV SI,AX
1008:5bea  8cc7             MOV DI,ES
1008:5bec  9ab401f012       CALLF 0x12f0:01b4
1008:5bf1  8bc6             MOV AX,SI
1008:5bf3  8bd7             MOV DX,DI
1008:5bf5  5e               POP SI
1008:5bf6  5f               POP DI
1008:5bf7  c9               LEAVE
1008:5bf8  ca0600           RETF 0x6

; ==== FUN_1008_5bfc ====
1008:5bfc  c8040000         ENTER 0x4,0x0
1008:5c00  57               PUSH DI
1008:5c01  56               PUSH SI
1008:5c02  8b7606           MOV SI,word ptr [BP + 0x6]
1008:5c05  9a1c02f012       CALLF 0x12f0:021c
1008:5c0a  8946fc           MOV word ptr [BP + -0x4],AX
1008:5c0d  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5c10  6626837c1400     CMP dword ptr ES:[SI + 0x14],0x0
1008:5c16  742e             JZ 0x1008:5c46
1008:5c18  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:5c1b  39167c02         CMP word ptr [0x27c],DX
1008:5c1f  7725             JA 0x1008:5c46
1008:5c21  7206             JC 0x1008:5c29
1008:5c23  39067a02         CMP word ptr [0x27a],AX
1008:5c27  771d             JA 0x1008:5c46
LAB_1008_5c29:
1008:5c29  05a700           ADD AX,0xa7
1008:5c2c  83d200           ADC DX,0x0
1008:5c2f  a37a02           MOV [0x27a],AX
1008:5c32  89167c02         MOV word ptr [0x27c],DX
1008:5c36  6626ff7414       PUSH dword ptr ES:[SI + 0x14]
1008:5c3b  26c45c14         LES BX,ES:[SI + 0x14]
1008:5c3f  26c41f           LES BX,ES:[BX]
1008:5c42  26ff5f50         CALLF [BX + 0x50]
LAB_1008_5c46:
1008:5c46  8bc6             MOV AX,SI
1008:5c48  8b5608           MOV DX,word ptr [BP + 0x8]
1008:5c4b  052400           ADD AX,0x24
1008:5c4e  52               PUSH DX
1008:5c4f  50               PUSH AX
1008:5c50  52               PUSH DX
1008:5c51  56               PUSH SI
1008:5c52  9a665e0810       CALLF 0x1008:5e66
1008:5c57  33ff             XOR DI,DI
1008:5c59  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5c5c  26397c48         CMP word ptr ES:[SI + 0x48],DI
1008:5c60  0f853201         JNZ 0x1008:5d96
1008:5c64  6626ff7424       PUSH dword ptr ES:[SI + 0x24]
1008:5c69  6626ff7408       PUSH dword ptr ES:[SI + 0x8]
1008:5c6e  9a86241010       CALLF 0x1010:2486
1008:5c73  0bc0             OR AX,AX
1008:5c75  7e03             JLE 0x1008:5c7a
1008:5c77  bf0100           MOV DI,0x1
LAB_1008_5c7a:
1008:5c7a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5c7d  6626ff7424       PUSH dword ptr ES:[SI + 0x24]
1008:5c82  6626ff740c       PUSH dword ptr ES:[SI + 0xc]
1008:5c87  9a8e681010       CALLF 0x1010:688e
1008:5c8c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5c8f  6626ff7424       PUSH dword ptr ES:[SI + 0x24]
1008:5c94  6626ff7418       PUSH dword ptr ES:[SI + 0x18]
1008:5c99  9aeea71010       CALLF 0x1010:a7ee
1008:5c9e  0bc0             OR AX,AX
1008:5ca0  7c10             JL 0x1008:5cb2
1008:5ca2  bf0100           MOV DI,0x1
1008:5ca5  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5ca8  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1008:5cad  9afc540810       CALLF 0x1008:54fc
LAB_1008_5cb2:
1008:5cb2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5cb5  6626ff7424       PUSH dword ptr ES:[SI + 0x24]
1008:5cba  6626ff741c       PUSH dword ptr ES:[SI + 0x1c]
1008:5cbf  9a4a921010       CALLF 0x1010:924a
1008:5cc4  0bc0             OR AX,AX
1008:5cc6  7dea             JGE 0x1008:5cb2
1008:5cc8  a17802           MOV AX,[0x278]
1008:5ccb  0bc0             OR AX,AX
1008:5ccd  7405             JZ 0x1008:5cd4
1008:5ccf  48               DEC AX
1008:5cd0  7420             JZ 0x1008:5cf2
1008:5cd2  eb55             JMP 0x1008:5d29
LAB_1008_5cd4:
1008:5cd4  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5cd7  6626ff7424       PUSH dword ptr ES:[SI + 0x24]
1008:5cdc  666800000600     PUSH 0x60000
1008:5ce2  6626ff7420       PUSH dword ptr ES:[SI + 0x20]
1008:5ce7  9a7a4d1810       CALLF 0x1018:4d7a
1008:5cec  ff067802         INC word ptr [0x278]
1008:5cf0  eb3d             JMP 0x1008:5d2f
LAB_1008_5cf2:
1008:5cf2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5cf5  6626ff7424       PUSH dword ptr ES:[SI + 0x24]
1008:5cfa  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1008:5cff  9a02560810       CALLF 0x1008:5602
1008:5d04  0bc0             OR AX,AX
1008:5d06  7e14             JLE 0x1008:5d1c
1008:5d08  bf0100           MOV DI,0x1
1008:5d0b  8bc6             MOV AX,SI
1008:5d0d  8b5608           MOV DX,word ptr [BP + 0x8]
1008:5d10  052400           ADD AX,0x24
1008:5d13  52               PUSH DX
1008:5d14  50               PUSH AX
1008:5d15  52               PUSH DX
1008:5d16  56               PUSH SI
1008:5d17  9a665e0810       CALLF 0x1008:5e66
LAB_1008_5d1c:
1008:5d1c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5d1f  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1008:5d24  9afc540810       CALLF 0x1008:54fc
LAB_1008_5d29:
1008:5d29  c70678020000     MOV word ptr [0x278],0x0
LAB_1008_5d2f:
1008:5d2f  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5d32  6626ff7424       PUSH dword ptr ES:[SI + 0x24]
1008:5d37  6626ff7418       PUSH dword ptr ES:[SI + 0x18]
1008:5d3c  9aeea71010       CALLF 0x1010:a7ee
1008:5d41  0bc0             OR AX,AX
1008:5d43  7c10             JL 0x1008:5d55
1008:5d45  bf0100           MOV DI,0x1
1008:5d48  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5d4b  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1008:5d50  9afc540810       CALLF 0x1008:54fc
LAB_1008_5d55:
1008:5d55  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5d58  6626ff7424       PUSH dword ptr ES:[SI + 0x24]
1008:5d5d  6626ff741c       PUSH dword ptr ES:[SI + 0x1c]
1008:5d62  9a4a921010       CALLF 0x1010:924a
1008:5d67  0bc0             OR AX,AX
1008:5d69  7dea             JGE 0x1008:5d55
1008:5d6b  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5d6e  0bff             OR DI,DI
1008:5d70  740c             JZ 0x1008:5d7e
1008:5d72  66268b4424       MOV EAX,dword ptr ES:[SI + 0x24]
1008:5d77  66a37e02         MOV [0x27e],EAX
1008:5d7b  eb27             JMP 0x1008:5da4
LAB_1008_5d7e:
1008:5d7e  66268b4424       MOV EAX,dword ptr ES:[SI + 0x24]
1008:5d83  662b067e02       SUB EAX,dword ptr [0x27e]
1008:5d88  663d1e000000     CMP EAX,0x1e
1008:5d8e  7314             JNC 0x1008:5da4
1008:5d90  bf0100           MOV DI,0x1
1008:5d93  eb0f             JMP 0x1008:5da4
LAB_1008_5d96:
1008:5d96  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1008:5d9b  9afc540810       CALLF 0x1008:54fc
1008:5da0  893e7802         MOV word ptr [0x278],DI
LAB_1008_5da4:
1008:5da4  8bc7             MOV AX,DI
1008:5da6  5e               POP SI
1008:5da7  5f               POP DI
1008:5da8  c9               LEAVE
1008:5da9  ca0400           RETF 0x4

; ==== timer_Resume ====
1008:5dac  55               PUSH BP
1008:5dad  8bec             MOV BP,SP
1008:5daf  56               PUSH SI
1008:5db0  8b7606           MOV SI,word ptr [BP + 0x6]
1008:5db3  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5db6  26c744480000     MOV word ptr ES:[SI + 0x48],0x0
1008:5dbc  6626ff741c       PUSH dword ptr ES:[SI + 0x1c]
1008:5dc1  9ace8c1010       CALLF 0x1010:8cce
1008:5dc6  6a01             PUSH 0x1
1008:5dc8  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5dcb  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1008:5dd0  9aa8540810       CALLF 0x1008:54a8
1008:5dd5  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5dd8  6626837c1400     CMP dword ptr ES:[SI + 0x14],0x0
1008:5dde  7412             JZ 0x1008:5df2
1008:5de0  6a05             PUSH 0x5
1008:5de2  6626ff7414       PUSH dword ptr ES:[SI + 0x14]
1008:5de7  26c45c14         LES BX,ES:[SI + 0x14]
1008:5deb  26c41f           LES BX,ES:[BX]
1008:5dee  26ff5f24         CALLF [BX + 0x24]
LAB_1008_5df2:
1008:5df2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5df5  26837c3600       CMP word ptr ES:[SI + 0x36],0x0
1008:5dfa  7510             JNZ 0x1008:5e0c
1008:5dfc  9a1c02f012       CALLF 0x12f0:021c
1008:5e01  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5e04  26894438         MOV word ptr ES:[SI + 0x38],AX
1008:5e08  2689543a         MOV word ptr ES:[SI + 0x3a],DX
LAB_1008_5e0c:
1008:5e0c  b80100           MOV AX,0x1
1008:5e0f  5e               POP SI
1008:5e10  c9               LEAVE
1008:5e11  ca0400           RETF 0x4

; ==== game_Pause ====
1008:5e14  c8040000         ENTER 0x4,0x0
1008:5e18  56               PUSH SI
1008:5e19  8b7606           MOV SI,word ptr [BP + 0x6]
1008:5e1c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5e1f  26c744480100     MOV word ptr ES:[SI + 0x48],0x1
1008:5e25  6626ff741c       PUSH dword ptr ES:[SI + 0x1c]
1008:5e2a  9ace8b1010       CALLF 0x1010:8bce
1008:5e2f  6a00             PUSH 0x0
1008:5e31  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5e34  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1008:5e39  9aa8540810       CALLF 0x1008:54a8
1008:5e3e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5e41  66268b4414       MOV EAX,dword ptr ES:[SI + 0x14]
1008:5e46  668946fc         MOV dword ptr [BP + -0x4],EAX
1008:5e4a  660bc0           OR EAX,EAX
1008:5e4d  740e             JZ 0x1008:5e5d
1008:5e4f  6a04             PUSH 0x4
1008:5e51  c45efc           LES BX,[BP + -0x4]
1008:5e54  06               PUSH ES
1008:5e55  50               PUSH AX
1008:5e56  26c41f           LES BX,ES:[BX]
1008:5e59  26ff5f24         CALLF [BX + 0x24]
LAB_1008_5e5d:
1008:5e5d  b80100           MOV AX,0x1
1008:5e60  5e               POP SI
1008:5e61  c9               LEAVE
1008:5e62  ca0400           RETF 0x4

; ==== timer_Update ====
1008:5e66  c8180000         ENTER 0x18,0x0
1008:5e6a  57               PUSH DI
1008:5e6b  56               PUSH SI
1008:5e6c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5e6f  8b5e06           MOV BX,word ptr [BP + 0x6]
1008:5e72  26837f3600       CMP word ptr ES:[BX + 0x36],0x0
1008:5e77  7406             JZ 0x1008:5e7f
1008:5e79  26c747360000     MOV word ptr ES:[BX + 0x36],0x0
LAB_1008_5e7f:
1008:5e7f  9a1c02f012       CALLF 0x12f0:021c
1008:5e84  8946fc           MOV word ptr [BP + -0x4],AX
1008:5e87  8956fe           MOV word ptr [BP + -0x2],DX
1008:5e8a  c45e06           LES BX,[BP + 0x6]
1008:5e8d  26394738         CMP word ptr ES:[BX + 0x38],AX
1008:5e91  7508             JNZ 0x1008:5e9b
1008:5e93  2639573a         CMP word ptr ES:[BX + 0x3a],DX
1008:5e97  0f84c600         JZ 0x1008:5f61
LAB_1008_5e9b:
1008:5e9b  262b4738         SUB AX,word ptr ES:[BX + 0x38]
1008:5e9f  261b573a         SBB DX,word ptr ES:[BX + 0x3a]
1008:5ea3  8946f8           MOV word ptr [BP + -0x8],AX
1008:5ea6  8956fa           MOV word ptr [BP + -0x6],DX
1008:5ea9  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1008:5ead  6626894738       MOV dword ptr ES:[BX + 0x38],EAX
1008:5eb2  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1008:5eb6  6626014740       ADD dword ptr ES:[BX + 0x40],EAX
1008:5ebb  6668e8030000     PUSH 0x3e8
1008:5ec1  6626ff7740       PUSH dword ptr ES:[BX + 0x40]
1008:5ec6  9afe090010       CALLF 0x1000:09fe
1008:5ecb  83c408           ADD SP,0x8
1008:5ece  1e               PUSH DS
1008:5ecf  8d7ee8           LEA DI,[BP + -0x18]
1008:5ed2  8bf0             MOV SI,AX
1008:5ed4  16               PUSH SS
1008:5ed5  07               POP ES
1008:5ed6  8eda             MOV DS,DX
1008:5ed8  66a5             MOVSD ES:DI,SI
1008:5eda  66a5             MOVSD ES:DI,SI
1008:5edc  1f               POP DS
1008:5edd  668b46e8         MOV EAX,dword ptr [BP + -0x18]
1008:5ee1  668946f0         MOV dword ptr [BP + -0x10],EAX
1008:5ee5  668b46ec         MOV EAX,dword ptr [BP + -0x14]
1008:5ee9  668946f4         MOV dword ptr [BP + -0xc],EAX
1008:5eed  668b46f0         MOV EAX,dword ptr [BP + -0x10]
1008:5ef1  c45e06           LES BX,[BP + 0x6]
1008:5ef4  662601473c       ADD dword ptr ES:[BX + 0x3c],EAX
1008:5ef9  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1008:5efd  6626894740       MOV dword ptr ES:[BX + 0x40],EAX
1008:5f02  66268b473c       MOV EAX,dword ptr ES:[BX + 0x3c]
1008:5f07  66b93c000000     MOV ECX,0x3c
1008:5f0d  66f7e1           MUL ECX
1008:5f10  c45e06           LES BX,[BP + 0x6]
1008:5f13  6626894744       MOV dword ptr ES:[BX + 0x44],EAX
1008:5f18  6668e8030000     PUSH 0x3e8
1008:5f1e  66268b4740       MOV EAX,dword ptr ES:[BX + 0x40]
1008:5f23  66b93c000000     MOV ECX,0x3c
1008:5f29  66f7e1           MUL ECX
1008:5f2c  6650             PUSH EAX
1008:5f2e  9afe090010       CALLF 0x1000:09fe
1008:5f33  83c408           ADD SP,0x8
1008:5f36  1e               PUSH DS
1008:5f37  8d7ee8           LEA DI,[BP + -0x18]
1008:5f3a  8bf0             MOV SI,AX
1008:5f3c  16               PUSH SS
1008:5f3d  07               POP ES
1008:5f3e  8eda             MOV DS,DX
1008:5f40  66a5             MOVSD ES:DI,SI
1008:5f42  66a5             MOVSD ES:DI,SI
1008:5f44  1f               POP DS
1008:5f45  668b46e8         MOV EAX,dword ptr [BP + -0x18]
1008:5f49  668946f0         MOV dword ptr [BP + -0x10],EAX
1008:5f4d  668b46ec         MOV EAX,dword ptr [BP + -0x14]
1008:5f51  668946f4         MOV dword ptr [BP + -0xc],EAX
1008:5f55  668b46f0         MOV EAX,dword ptr [BP + -0x10]
1008:5f59  c45e06           LES BX,[BP + 0x6]
1008:5f5c  6626014744       ADD dword ptr ES:[BX + 0x44],EAX
LAB_1008_5f61:
1008:5f61  c45e06           LES BX,[BP + 0x6]
1008:5f64  66268b4744       MOV EAX,dword ptr ES:[BX + 0x44]
1008:5f69  c45e0a           LES BX,[BP + 0xa]
1008:5f6c  66268907         MOV dword ptr ES:[BX],EAX
1008:5f70  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:5f73  8b56fe           MOV DX,word ptr [BP + -0x2]
1008:5f76  5e               POP SI
1008:5f77  5f               POP DI
1008:5f78  c9               LEAVE
1008:5f79  ca0800           RETF 0x8

; ==== Game_DeletingDtor ====
1008:5f7c  55               PUSH BP
1008:5f7d  8bec             MOV BP,SP
1008:5f7f  56               PUSH SI
1008:5f80  8b7606           MOV SI,word ptr [BP + 0x6]
1008:5f83  ff7608           PUSH word ptr [BP + 0x8]
1008:5f86  56               PUSH SI
1008:5f87  9afc590810       CALLF 0x1008:59fc
1008:5f8c  f6460a01         TEST byte ptr [BP + 0xa],0x1
1008:5f90  740c             JZ 0x1008:5f9e
1008:5f92  ff7608           PUSH word ptr [BP + 0x8]
1008:5f95  56               PUSH SI
1008:5f96  9aa4830010       CALLF 0x1000:83a4
1008:5f9b  83c404           ADD SP,0x4
LAB_1008_5f9e:
1008:5f9e  8bc6             MOV AX,SI
1008:5fa0  8b5608           MOV DX,word ptr [BP + 0x8]
1008:5fa3  5e               POP SI
1008:5fa4  c9               LEAVE
1008:5fa5  ca0600           RETF 0x6

; ==== ui_UpdateCursorAndControls ====
1008:5fce  c8340000         ENTER 0x34,0x0
1008:5fd2  57               PUSH DI
1008:5fd3  56               PUSH SI
1008:5fd4  8b7e06           MOV DI,word ptr [BP + 0x6]
1008:5fd7  8e4608           MOV ES,word ptr [BP + 0x8]
1008:5fda  26c7059cc8       MOV word ptr ES:[DI],0xc89c
1008:5fdf  26c745020810     MOV word ptr ES:[DI + 0x2],0x1008
1008:5fe5  8b4612           MOV AX,word ptr [BP + 0x12]
1008:5fe8  26894514         MOV word ptr ES:[DI + 0x14],AX
1008:5fec  a3a020           MOV [0x20a0],AX
1008:5fef  8b4610           MOV AX,word ptr [BP + 0x10]
1008:5ff2  26894518         MOV word ptr ES:[DI + 0x18],AX
1008:5ff6  893ea220         MOV word ptr [0x20a2],DI
1008:5ffa  8c06a420         MOV word ptr [0x20a4],ES
1008:5ffe  26c78594040000   MOV word ptr ES:[DI + 0x494],0x0
1008:6005  668b460a         MOV EAX,dword ptr [BP + 0xa]
1008:6009  6626894504       MOV dword ptr ES:[DI + 0x4],EAX
1008:600e  c706a6200000     MOV word ptr [0x20a6],0x0
1008:6014  8b460e           MOV AX,word ptr [BP + 0xe]
1008:6017  2689859e01       MOV word ptr ES:[DI + 0x19e],AX
1008:601c  33c0             XOR AX,AX
1008:601e  26894534         MOV word ptr ES:[DI + 0x34],AX
1008:6022  2689857a04       MOV word ptr ES:[DI + 0x47a],AX
1008:6027  2688859604       MOV byte ptr ES:[DI + 0x496],AL
1008:602c  26c7857c04ffff   MOV word ptr ES:[DI + 0x47c],0xffff
1008:6033  26894552         MOV word ptr ES:[DI + 0x52],AX
1008:6037  26894550         MOV word ptr ES:[DI + 0x50],AX
1008:603b  680810           PUSH 0x1008
1008:603e  68f238           PUSH 0x38f2
1008:6041  680810           PUSH 0x1008
1008:6044  6828c4           PUSH -0x3bd8
1008:6047  680810           PUSH 0x1008
1008:604a  689c39           PUSH 0x399c
1008:604d  8d4ed4           LEA CX,[BP + -0x2c]
1008:6050  16               PUSH SS
1008:6051  51               PUSH CX
1008:6052  6a0f             PUSH 0xf
1008:6054  b9e038           MOV CX,0x38e0
1008:6057  ba0810           MOV DX,0x1008
1008:605a  894ed0           MOV word ptr [BP + -0x30],CX
1008:605d  8956d2           MOV word ptr [BP + -0x2e],DX
1008:6060  52               PUSH DX
1008:6061  51               PUSH CX
1008:6062  9a7000f012       CALLF 0x12f0:0070
1008:6067  8d46d4           LEA AX,[BP + -0x2c]
1008:606a  16               PUSH SS
1008:606b  50               PUSH AX
1008:606c  9abe060010       CALLF 0x1000:06be
1008:6071  83c404           ADD SP,0x4
1008:6074  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6077  2689450c         MOV word ptr ES:[DI + 0xc],AX
1008:607b  26c785a0010000   MOV word ptr ES:[DI + 0x1a0],0x0
1008:6082  26c7451c0000     MOV word ptr ES:[DI + 0x1c],0x0
1008:6088  b80100           MOV AX,0x1
1008:608b  2689451a         MOV word ptr ES:[DI + 0x1a],AX
1008:608f  26894522         MOV word ptr ES:[DI + 0x22],AX
1008:6093  33c9             XOR CX,CX
1008:6095  26894d20         MOV word ptr ES:[DI + 0x20],CX
1008:6099  26898d5404       MOV word ptr ES:[DI + 0x454],CX
1008:609e  26898dac04       MOV word ptr ES:[DI + 0x4ac],CX
1008:60a3  2689455a         MOV word ptr ES:[DI + 0x5a],AX
1008:60a7  26894d24         MOV word ptr ES:[DI + 0x24],CX
1008:60ab  26894d54         MOV word ptr ES:[DI + 0x54],CX
1008:60af  26894d26         MOV word ptr ES:[DI + 0x26],CX
1008:60b3  26894d4c         MOV word ptr ES:[DI + 0x4c],CX
1008:60b7  26894d4a         MOV word ptr ES:[DI + 0x4a],CX
1008:60bb  26894d56         MOV word ptr ES:[DI + 0x56],CX
1008:60bf  26898d5c04       MOV word ptr ES:[DI + 0x45c],CX
1008:60c4  662bd2           SUB EDX,EDX
1008:60c7  662689955e04     MOV dword ptr ES:[DI + 0x45e],EDX
1008:60cd  662689956a04     MOV dword ptr ES:[DI + 0x46a],EDX
1008:60d3  26894d4e         MOV word ptr ES:[DI + 0x4e],CX
1008:60d7  26898da601       MOV word ptr ES:[DI + 0x1a6],CX
1008:60dc  26898d5804       MOV word ptr ES:[DI + 0x458],CX
1008:60e1  26898d9204       MOV word ptr ES:[DI + 0x492],CX
1008:60e6  26898d9004       MOV word ptr ES:[DI + 0x490],CX
1008:60eb  26894558         MOV word ptr ES:[DI + 0x58],AX
1008:60ef  8d856204         LEA AX,[DI + 0x462]
1008:60f3  06               PUSH ES
1008:60f4  50               PUSH AX
1008:60f5  9a4801f012       CALLF 0x12f0:0148
1008:60fa  8e4608           MOV ES,word ptr [BP + 0x8]
1008:60fd  33f6             XOR SI,SI
1008:60ff  2689b5a801       MOV word ptr ES:[DI + 0x1a8],SI
1008:6104  2689750e         MOV word ptr ES:[DI + 0xe],SI
1008:6108  8976fe           MOV word ptr [BP + -0x2],SI
1008:610b  8d859401         LEA AX,[DI + 0x194]
1008:610f  8946f6           MOV word ptr [BP + -0xa],AX
1008:6112  8c46f8           MOV word ptr [BP + -0x8],ES
1008:6115  c746fc9620       MOV word ptr [BP + -0x4],0x2096
1008:611a  c746faf61f       MOV word ptr [BP + -0x6],0x1ff6
1008:611f  8bce             MOV CX,SI
1008:6121  8bf8             MOV DI,AX
LAB_1008_6123:
1008:6123  8b5efa           MOV BX,word ptr [BP + -0x6]
1008:6126  33c0             XOR AX,AX
1008:6128  8807             MOV byte ptr [BX],AL
1008:612a  8b5efc           MOV BX,word ptr [BP + -0x4]
1008:612d  8907             MOV word ptr [BX],AX
1008:612f  268905           MOV word ptr ES:[DI],AX
1008:6132  66b8ffffffff     MOV EAX,0xffffffff
1008:6138  8bd9             MOV BX,CX
1008:613a  668987cc20       MOV dword ptr [BX + 0x20cc],EAX
1008:613f  668987e020       MOV dword ptr [BX + 0x20e0],EAX
1008:6144  668987f420       MOV dword ptr [BX + 0x20f4],EAX
1008:6149  8987b820         MOV word ptr [BX + 0x20b8],AX
1008:614d  8987ba20         MOV word ptr [BX + 0x20ba],AX
1008:6151  32c0             XOR AL,AL
1008:6153  88843821         MOV byte ptr [SI + 0x2138],AL
1008:6157  88848821         MOV byte ptr [SI + 0x2188],AL
1008:615b  8884d821         MOV byte ptr [SI + 0x21d8],AL
1008:615f  88842822         MOV byte ptr [SI + 0x2228],AL
1008:6163  83c610           ADD SI,0x10
1008:6166  83c104           ADD CX,0x4
1008:6169  83c702           ADD DI,0x2
1008:616c  8346fc02         ADD word ptr [BP + -0x4],0x2
1008:6170  8346fa20         ADD word ptr [BP + -0x6],0x20
1008:6174  817efa7620       CMP word ptr [BP + -0x6],0x2076
1008:6179  76a8             JBE 0x1008:6123
1008:617b  8b7e06           MOV DI,word ptr [BP + 0x6]
1008:617e  33c0             XOR AX,AX
1008:6180  a35204           MOV [0x452],AX
1008:6183  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6186  2689858c01       MOV word ptr ES:[DI + 0x18c],AX
1008:618b  2689858e01       MOV word ptr ES:[DI + 0x18e],AX
1008:6190  a3b420           MOV [0x20b4],AX
1008:6193  32c9             XOR CL,CL
1008:6195  880e0821         MOV byte ptr [0x2108],CL
1008:6199  880e1821         MOV byte ptr [0x2118],CL
1008:619d  880e2821         MOV byte ptr [0x2128],CL
1008:61a1  a3b620           MOV [0x20b6],AX
1008:61a4  a35804           MOV [0x458],AX
1008:61a7  a35a04           MOV [0x45a],AX
1008:61aa  a35c04           MOV [0x45c],AX
1008:61ad  2689859201       MOV word ptr ES:[DI + 0x192],AX
1008:61b2  26c78590010100   MOV word ptr ES:[DI + 0x190],0x1
1008:61b9  2689858a01       MOV word ptr ES:[DI + 0x18a],AX
1008:61be  268885b201       MOV byte ptr ES:[DI + 0x1b2],AL
1008:61c3  06               PUSH ES
1008:61c4  57               PUSH DI
1008:61c5  9aae980810       CALLF 0x1008:98ae
1008:61ca  8bc7             MOV AX,DI
1008:61cc  8b5608           MOV DX,word ptr [BP + 0x8]
1008:61cf  056e30           ADD AX,0x306e
1008:61d2  8bf0             MOV SI,AX
1008:61d4  8956fc           MOV word ptr [BP + -0x4],DX
1008:61d7  c746fe1e00       MOV word ptr [BP + -0x2],0x1e
1008:61dc  8b4efe           MOV CX,word ptr [BP + -0x2]
1008:61df  8eda             MOV DS,DX
LAB_1008_61e1:
1008:61e1  66c70400000000   MOV dword ptr [SI],0x0
1008:61e8  b81400           MOV AX,0x14
1008:61eb  894404           MOV word ptr [SI + 0x4],AX
1008:61ee  894406           MOV word ptr [SI + 0x6],AX
1008:61f1  c744080000       MOV word ptr [SI + 0x8],0x0
1008:61f6  83c60a           ADD SI,0xa
1008:61f9  49               DEC CX
1008:61fa  75e5             JNZ 0x1008:61e1
1008:61fc  16               PUSH SS
1008:61fd  1f               POP DS
1008:61fe  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6201  33c0             XOR AX,AX
1008:6203  268985d803       MOV word ptr ES:[DI + 0x3d8],AX
1008:6208  268985da03       MOV word ptr ES:[DI + 0x3da],AX
1008:620d  268985dc03       MOV word ptr ES:[DI + 0x3dc],AX
1008:6212  50               PUSH AX
1008:6213  50               PUSH AX
1008:6214  68007f           PUSH 0x7f00
1008:6217  9aac01f012       CALLF 0x12f0:01ac
1008:621c  a3ae20           MOV [0x20ae],AX
1008:621f  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6222  26ff7518         PUSH word ptr ES:[DI + 0x18]
1008:6226  666859010000     PUSH 0x159
1008:622c  9aac01f012       CALLF 0x12f0:01ac
1008:6231  a3b020           MOV [0x20b0],AX
1008:6234  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6237  26ff7518         PUSH word ptr ES:[DI + 0x18]
1008:623b  6668b4010000     PUSH 0x1b4
1008:6241  9aac01f012       CALLF 0x12f0:01ac
1008:6246  a3b220           MOV [0x20b2],AX
1008:6249  b83cc4           MOV AX,0xc43c
1008:624c  b90810           MOV CX,0x1008
1008:624f  8946cc           MOV word ptr [BP + -0x34],AX
1008:6252  894ece           MOV word ptr [BP + -0x32],CX
1008:6255  51               PUSH CX
1008:6256  50               PUSH AX
1008:6257  680810           PUSH 0x1008
1008:625a  6836c4           PUSH -0x3bca
1008:625d  680810           PUSH 0x1008
1008:6260  682ec4           PUSH -0x3bd2
1008:6263  1e               PUSH DS
1008:6264  687822           PUSH 0x2278
1008:6267  6a1f             PUSH 0x1f
1008:6269  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:626d  9a7000f012       CALLF 0x12f0:0070
1008:6272  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:6276  680810           PUSH 0x1008
1008:6279  684ac4           PUSH -0x3bb6
1008:627c  680810           PUSH 0x1008
1008:627f  6842c4           PUSH -0x3bbe
1008:6282  1e               PUSH DS
1008:6283  68b823           PUSH 0x23b8
1008:6286  6a09             PUSH 0x9
1008:6288  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:628c  9a7000f012       CALLF 0x12f0:0070
1008:6291  33f6             XOR SI,SI
1008:6293  8976fc           MOV word ptr [BP + -0x4],SI
1008:6296  8976fa           MOV word ptr [BP + -0x6],SI
1008:6299  8bfe             MOV DI,SI
LAB_1008_629b:
1008:629b  8a85b823         MOV AL,byte ptr [DI + 0x23b8]
1008:629f  8846ff           MOV byte ptr [BP + -0x1],AL
1008:62a2  47               INC DI
1008:62a3  3c2c             CMP AL,0x2c
1008:62a5  7405             JZ 0x1008:62ac
1008:62a7  8884b823         MOV byte ptr [SI + 0x23b8],AL
1008:62ab  46               INC SI
LAB_1008_62ac:
1008:62ac  807eff00         CMP byte ptr [BP + -0x1],0x0
1008:62b0  75e9             JNZ 0x1008:629b
1008:62b2  1e               PUSH DS
1008:62b3  68b823           PUSH 0x23b8
1008:62b6  9ac2060010       CALLF 0x1000:06c2
1008:62bb  83c404           ADD SP,0x4
1008:62be  a31c24           MOV [0x241c],AX
1008:62c1  89161e24         MOV word ptr [0x241e],DX
1008:62c5  b8b823           MOV AX,0x23b8
1008:62c8  8bf8             MOV DI,AX
1008:62ca  8cd8             MOV AX,DS
1008:62cc  8ec0             MOV ES,AX
1008:62ce  b9ffff           MOV CX,0xffff
1008:62d1  33c0             XOR AX,AX
1008:62d3  f2ae             SCASB.REPNE ES:DI
1008:62d5  f7d1             NOT CX
1008:62d7  49               DEC CX
1008:62d8  894efc           MOV word ptr [BP + -0x4],CX
1008:62db  0bc9             OR CX,CX
1008:62dd  7e5f             JLE 0x1008:633e
1008:62df  8bc1             MOV AX,CX
1008:62e1  48               DEC AX
1008:62e2  b90300           MOV CX,0x3
1008:62e5  99               CWD
1008:62e6  f7f9             IDIV CX
1008:62e8  8bf0             MOV SI,AX
1008:62ea  8946fe           MOV word ptr [BP + -0x2],AX
1008:62ed  0376fc           ADD SI,word ptr [BP + -0x4]
1008:62f0  0bc0             OR AX,AX
1008:62f2  744a             JZ 0x1008:633e
1008:62f4  83fe0a           CMP SI,0xa
1008:62f7  7d45             JGE 0x1008:633e
1008:62f9  88acb823         MOV byte ptr [SI + 0x23b8],CH
1008:62fd  4e               DEC SI
1008:62fe  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:6301  48               DEC AX
1008:6302  8bc8             MOV CX,AX
1008:6304  837efe00         CMP word ptr [BP + -0x2],0x0
1008:6308  7434             JZ 0x1008:633e
1008:630a  8b7efe           MOV DI,word ptr [BP + -0x2]
LAB_1008_630d:
1008:630d  8bd9             MOV BX,CX
1008:630f  8a87b823         MOV AL,byte ptr [BX + 0x23b8]
1008:6313  8884b823         MOV byte ptr [SI + 0x23b8],AL
1008:6317  49               DEC CX
1008:6318  8bd9             MOV BX,CX
1008:631a  4e               DEC SI
1008:631b  8a87b823         MOV AL,byte ptr [BX + 0x23b8]
1008:631f  8884b823         MOV byte ptr [SI + 0x23b8],AL
1008:6323  8d4fff           LEA CX,[BX + -0x1]
1008:6326  8bd9             MOV BX,CX
1008:6328  4e               DEC SI
1008:6329  8a87b823         MOV AL,byte ptr [BX + 0x23b8]
1008:632d  8884b823         MOV byte ptr [SI + 0x23b8],AL
1008:6331  8d4fff           LEA CX,[BX + -0x1]
1008:6334  4e               DEC SI
1008:6335  c684b8232c       MOV byte ptr [SI + 0x23b8],0x2c
1008:633a  4e               DEC SI
1008:633b  4f               DEC DI
1008:633c  75cf             JNZ 0x1008:630d
LAB_1008_633e:
1008:633e  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:6342  680810           PUSH 0x1008
1008:6345  6858c4           PUSH -0x3ba8
1008:6348  680810           PUSH 0x1008
1008:634b  6852c4           PUSH -0x3bae
1008:634e  1e               PUSH DS
1008:634f  689822           PUSH 0x2298
1008:6352  6a1f             PUSH 0x1f
1008:6354  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:6358  9a7000f012       CALLF 0x12f0:0070
1008:635d  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:6361  680810           PUSH 0x1008
1008:6364  6864c4           PUSH -0x3b9c
1008:6367  680810           PUSH 0x1008
1008:636a  685ec4           PUSH -0x3ba2
1008:636d  1e               PUSH DS
1008:636e  68c223           PUSH 0x23c2
1008:6371  6a09             PUSH 0x9
1008:6373  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:6377  9a7000f012       CALLF 0x12f0:0070
1008:637c  33f6             XOR SI,SI
1008:637e  8bfe             MOV DI,SI
LAB_1008_6380:
1008:6380  8a85c223         MOV AL,byte ptr [DI + 0x23c2]
1008:6384  8846ff           MOV byte ptr [BP + -0x1],AL
1008:6387  47               INC DI
1008:6388  3c2c             CMP AL,0x2c
1008:638a  7405             JZ 0x1008:6391
1008:638c  8884c223         MOV byte ptr [SI + 0x23c2],AL
1008:6390  46               INC SI
LAB_1008_6391:
1008:6391  807eff00         CMP byte ptr [BP + -0x1],0x0
1008:6395  75e9             JNZ 0x1008:6380
1008:6397  1e               PUSH DS
1008:6398  68c223           PUSH 0x23c2
1008:639b  9ac2060010       CALLF 0x1000:06c2
1008:63a0  83c404           ADD SP,0x4
1008:63a3  a32024           MOV [0x2420],AX
1008:63a6  89162224         MOV word ptr [0x2422],DX
1008:63aa  b8c223           MOV AX,0x23c2
1008:63ad  8bf8             MOV DI,AX
1008:63af  8cd8             MOV AX,DS
1008:63b1  8ec0             MOV ES,AX
1008:63b3  b9ffff           MOV CX,0xffff
1008:63b6  33c0             XOR AX,AX
1008:63b8  f2ae             SCASB.REPNE ES:DI
1008:63ba  f7d1             NOT CX
1008:63bc  49               DEC CX
1008:63bd  894efc           MOV word ptr [BP + -0x4],CX
1008:63c0  0bc9             OR CX,CX
1008:63c2  7e5f             JLE 0x1008:6423
1008:63c4  8bc1             MOV AX,CX
1008:63c6  48               DEC AX
1008:63c7  b90300           MOV CX,0x3
1008:63ca  99               CWD
1008:63cb  f7f9             IDIV CX
1008:63cd  8bf0             MOV SI,AX
1008:63cf  8946fe           MOV word ptr [BP + -0x2],AX
1008:63d2  0376fc           ADD SI,word ptr [BP + -0x4]
1008:63d5  0bc0             OR AX,AX
1008:63d7  744a             JZ 0x1008:6423
1008:63d9  83fe0a           CMP SI,0xa
1008:63dc  7d45             JGE 0x1008:6423
1008:63de  88acc223         MOV byte ptr [SI + 0x23c2],CH
1008:63e2  4e               DEC SI
1008:63e3  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:63e6  48               DEC AX
1008:63e7  8bc8             MOV CX,AX
1008:63e9  837efe00         CMP word ptr [BP + -0x2],0x0
1008:63ed  7434             JZ 0x1008:6423
1008:63ef  8b7efe           MOV DI,word ptr [BP + -0x2]
LAB_1008_63f2:
1008:63f2  8bd9             MOV BX,CX
1008:63f4  8a87c223         MOV AL,byte ptr [BX + 0x23c2]
1008:63f8  8884c223         MOV byte ptr [SI + 0x23c2],AL
1008:63fc  49               DEC CX
1008:63fd  8bd9             MOV BX,CX
1008:63ff  4e               DEC SI
1008:6400  8a87c223         MOV AL,byte ptr [BX + 0x23c2]
1008:6404  8884c223         MOV byte ptr [SI + 0x23c2],AL
1008:6408  8d4fff           LEA CX,[BX + -0x1]
1008:640b  8bd9             MOV BX,CX
1008:640d  4e               DEC SI
1008:640e  8a87c223         MOV AL,byte ptr [BX + 0x23c2]
1008:6412  8884c223         MOV byte ptr [SI + 0x23c2],AL
1008:6416  8d4fff           LEA CX,[BX + -0x1]
1008:6419  4e               DEC SI
1008:641a  c684c2232c       MOV byte ptr [SI + 0x23c2],0x2c
1008:641f  4e               DEC SI
1008:6420  4f               DEC DI
1008:6421  75cf             JNZ 0x1008:63f2
LAB_1008_6423:
1008:6423  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:6427  680810           PUSH 0x1008
1008:642a  6870c4           PUSH -0x3b90
1008:642d  680810           PUSH 0x1008
1008:6430  686cc4           PUSH -0x3b94
1008:6433  1e               PUSH DS
1008:6434  68b822           PUSH 0x22b8
1008:6437  6a1f             PUSH 0x1f
1008:6439  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:643d  9a7000f012       CALLF 0x12f0:0070
1008:6442  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:6446  680810           PUSH 0x1008
1008:6449  687cc4           PUSH -0x3b84
1008:644c  680810           PUSH 0x1008
1008:644f  6876c4           PUSH -0x3b8a
1008:6452  1e               PUSH DS
1008:6453  68cc23           PUSH 0x23cc
1008:6456  6a09             PUSH 0x9
1008:6458  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:645c  9a7000f012       CALLF 0x12f0:0070
1008:6461  33f6             XOR SI,SI
1008:6463  8bfe             MOV DI,SI
LAB_1008_6465:
1008:6465  8a85cc23         MOV AL,byte ptr [DI + 0x23cc]
1008:6469  8846ff           MOV byte ptr [BP + -0x1],AL
1008:646c  47               INC DI
1008:646d  3c2c             CMP AL,0x2c
1008:646f  7405             JZ 0x1008:6476
1008:6471  8884cc23         MOV byte ptr [SI + 0x23cc],AL
1008:6475  46               INC SI
LAB_1008_6476:
1008:6476  807eff00         CMP byte ptr [BP + -0x1],0x0
1008:647a  75e9             JNZ 0x1008:6465
1008:647c  1e               PUSH DS
1008:647d  68cc23           PUSH 0x23cc
1008:6480  9ac2060010       CALLF 0x1000:06c2
1008:6485  83c404           ADD SP,0x4
1008:6488  a32424           MOV [0x2424],AX
1008:648b  89162624         MOV word ptr [0x2426],DX
1008:648f  b8cc23           MOV AX,0x23cc
1008:6492  8bf8             MOV DI,AX
1008:6494  8cd8             MOV AX,DS
1008:6496  8ec0             MOV ES,AX
1008:6498  b9ffff           MOV CX,0xffff
1008:649b  33c0             XOR AX,AX
1008:649d  f2ae             SCASB.REPNE ES:DI
1008:649f  f7d1             NOT CX
1008:64a1  49               DEC CX
1008:64a2  894efc           MOV word ptr [BP + -0x4],CX
1008:64a5  0bc9             OR CX,CX
1008:64a7  7e5f             JLE 0x1008:6508
1008:64a9  8bc1             MOV AX,CX
1008:64ab  48               DEC AX
1008:64ac  b90300           MOV CX,0x3
1008:64af  99               CWD
1008:64b0  f7f9             IDIV CX
1008:64b2  8bf0             MOV SI,AX
1008:64b4  8946fe           MOV word ptr [BP + -0x2],AX
1008:64b7  0376fc           ADD SI,word ptr [BP + -0x4]
1008:64ba  0bc0             OR AX,AX
1008:64bc  744a             JZ 0x1008:6508
1008:64be  83fe0a           CMP SI,0xa
1008:64c1  7d45             JGE 0x1008:6508
1008:64c3  88accc23         MOV byte ptr [SI + 0x23cc],CH
1008:64c7  4e               DEC SI
1008:64c8  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:64cb  48               DEC AX
1008:64cc  8bc8             MOV CX,AX
1008:64ce  837efe00         CMP word ptr [BP + -0x2],0x0
1008:64d2  7434             JZ 0x1008:6508
1008:64d4  8b7efe           MOV DI,word ptr [BP + -0x2]
LAB_1008_64d7:
1008:64d7  8bd9             MOV BX,CX
1008:64d9  8a87cc23         MOV AL,byte ptr [BX + 0x23cc]
1008:64dd  8884cc23         MOV byte ptr [SI + 0x23cc],AL
1008:64e1  49               DEC CX
1008:64e2  8bd9             MOV BX,CX
1008:64e4  4e               DEC SI
1008:64e5  8a87cc23         MOV AL,byte ptr [BX + 0x23cc]
1008:64e9  8884cc23         MOV byte ptr [SI + 0x23cc],AL
1008:64ed  8d4fff           LEA CX,[BX + -0x1]
1008:64f0  8bd9             MOV BX,CX
1008:64f2  4e               DEC SI
1008:64f3  8a87cc23         MOV AL,byte ptr [BX + 0x23cc]
1008:64f7  8884cc23         MOV byte ptr [SI + 0x23cc],AL
1008:64fb  8d4fff           LEA CX,[BX + -0x1]
1008:64fe  4e               DEC SI
1008:64ff  c684cc232c       MOV byte ptr [SI + 0x23cc],0x2c
1008:6504  4e               DEC SI
1008:6505  4f               DEC DI
1008:6506  75cf             JNZ 0x1008:64d7
LAB_1008_6508:
1008:6508  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:650c  680810           PUSH 0x1008
1008:650f  688ac4           PUSH -0x3b76
1008:6512  680810           PUSH 0x1008
1008:6515  6884c4           PUSH -0x3b7c
1008:6518  1e               PUSH DS
1008:6519  68d822           PUSH 0x22d8
1008:651c  6a1f             PUSH 0x1f
1008:651e  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:6522  9a7000f012       CALLF 0x12f0:0070
1008:6527  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:652b  680810           PUSH 0x1008
1008:652e  6896c4           PUSH -0x3b6a
1008:6531  680810           PUSH 0x1008
1008:6534  6890c4           PUSH -0x3b70
1008:6537  1e               PUSH DS
1008:6538  68d623           PUSH 0x23d6
1008:653b  6a09             PUSH 0x9
1008:653d  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:6541  9a7000f012       CALLF 0x12f0:0070
1008:6546  33f6             XOR SI,SI
1008:6548  8bfe             MOV DI,SI
LAB_1008_654a:
1008:654a  8a85d623         MOV AL,byte ptr [DI + 0x23d6]
1008:654e  8846ff           MOV byte ptr [BP + -0x1],AL
1008:6551  47               INC DI
1008:6552  3c2c             CMP AL,0x2c
1008:6554  7405             JZ 0x1008:655b
1008:6556  8884d623         MOV byte ptr [SI + 0x23d6],AL
1008:655a  46               INC SI
LAB_1008_655b:
1008:655b  807eff00         CMP byte ptr [BP + -0x1],0x0
1008:655f  75e9             JNZ 0x1008:654a
1008:6561  1e               PUSH DS
1008:6562  68d623           PUSH 0x23d6
1008:6565  9ac2060010       CALLF 0x1000:06c2
1008:656a  83c404           ADD SP,0x4
1008:656d  a32824           MOV [0x2428],AX
1008:6570  89162a24         MOV word ptr [0x242a],DX
1008:6574  b8d623           MOV AX,0x23d6
1008:6577  8bf8             MOV DI,AX
1008:6579  8cd8             MOV AX,DS
1008:657b  8ec0             MOV ES,AX
1008:657d  b9ffff           MOV CX,0xffff
1008:6580  33c0             XOR AX,AX
1008:6582  f2ae             SCASB.REPNE ES:DI
1008:6584  f7d1             NOT CX
1008:6586  49               DEC CX
1008:6587  894efc           MOV word ptr [BP + -0x4],CX
1008:658a  0bc9             OR CX,CX
1008:658c  7e5f             JLE 0x1008:65ed
1008:658e  8bc1             MOV AX,CX
1008:6590  48               DEC AX
1008:6591  b90300           MOV CX,0x3
1008:6594  99               CWD
1008:6595  f7f9             IDIV CX
1008:6597  8bf0             MOV SI,AX
1008:6599  8946fe           MOV word ptr [BP + -0x2],AX
1008:659c  0376fc           ADD SI,word ptr [BP + -0x4]
1008:659f  0bc0             OR AX,AX
1008:65a1  744a             JZ 0x1008:65ed
1008:65a3  83fe0a           CMP SI,0xa
1008:65a6  7d45             JGE 0x1008:65ed
1008:65a8  88acd623         MOV byte ptr [SI + 0x23d6],CH
1008:65ac  4e               DEC SI
1008:65ad  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:65b0  48               DEC AX
1008:65b1  8bc8             MOV CX,AX
1008:65b3  837efe00         CMP word ptr [BP + -0x2],0x0
1008:65b7  7434             JZ 0x1008:65ed
1008:65b9  8b7efe           MOV DI,word ptr [BP + -0x2]
LAB_1008_65bc:
1008:65bc  8bd9             MOV BX,CX
1008:65be  8a87d623         MOV AL,byte ptr [BX + 0x23d6]
1008:65c2  8884d623         MOV byte ptr [SI + 0x23d6],AL
1008:65c6  49               DEC CX
1008:65c7  8bd9             MOV BX,CX
1008:65c9  4e               DEC SI
1008:65ca  8a87d623         MOV AL,byte ptr [BX + 0x23d6]
1008:65ce  8884d623         MOV byte ptr [SI + 0x23d6],AL
1008:65d2  8d4fff           LEA CX,[BX + -0x1]
1008:65d5  8bd9             MOV BX,CX
1008:65d7  4e               DEC SI
1008:65d8  8a87d623         MOV AL,byte ptr [BX + 0x23d6]
1008:65dc  8884d623         MOV byte ptr [SI + 0x23d6],AL
1008:65e0  8d4fff           LEA CX,[BX + -0x1]
1008:65e3  4e               DEC SI
1008:65e4  c684d6232c       MOV byte ptr [SI + 0x23d6],0x2c
1008:65e9  4e               DEC SI
1008:65ea  4f               DEC DI
1008:65eb  75cf             JNZ 0x1008:65bc
LAB_1008_65ed:
1008:65ed  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:65f1  680810           PUSH 0x1008
1008:65f4  68a4c4           PUSH -0x3b5c
1008:65f7  680810           PUSH 0x1008
1008:65fa  689ec4           PUSH -0x3b62
1008:65fd  1e               PUSH DS
1008:65fe  68f822           PUSH 0x22f8
1008:6601  6a1f             PUSH 0x1f
1008:6603  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:6607  9a7000f012       CALLF 0x12f0:0070
1008:660c  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:6610  680810           PUSH 0x1008
1008:6613  68b0c4           PUSH -0x3b50
1008:6616  680810           PUSH 0x1008
1008:6619  68aac4           PUSH -0x3b56
1008:661c  1e               PUSH DS
1008:661d  68e023           PUSH 0x23e0
1008:6620  6a09             PUSH 0x9
1008:6622  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:6626  9a7000f012       CALLF 0x12f0:0070
1008:662b  33f6             XOR SI,SI
1008:662d  8bfe             MOV DI,SI
LAB_1008_662f:
1008:662f  8a85e023         MOV AL,byte ptr [DI + 0x23e0]
1008:6633  8846ff           MOV byte ptr [BP + -0x1],AL
1008:6636  47               INC DI
1008:6637  3c2c             CMP AL,0x2c
1008:6639  7405             JZ 0x1008:6640
1008:663b  8884e023         MOV byte ptr [SI + 0x23e0],AL
1008:663f  46               INC SI
LAB_1008_6640:
1008:6640  807eff00         CMP byte ptr [BP + -0x1],0x0
1008:6644  75e9             JNZ 0x1008:662f
1008:6646  1e               PUSH DS
1008:6647  68e023           PUSH 0x23e0
1008:664a  9ac2060010       CALLF 0x1000:06c2
1008:664f  83c404           ADD SP,0x4
1008:6652  a32c24           MOV [0x242c],AX
1008:6655  89162e24         MOV word ptr [0x242e],DX
1008:6659  b8e023           MOV AX,0x23e0
1008:665c  8bf8             MOV DI,AX
1008:665e  8cd8             MOV AX,DS
1008:6660  8ec0             MOV ES,AX
1008:6662  b9ffff           MOV CX,0xffff
1008:6665  33c0             XOR AX,AX
1008:6667  f2ae             SCASB.REPNE ES:DI
1008:6669  f7d1             NOT CX
1008:666b  49               DEC CX
1008:666c  894efc           MOV word ptr [BP + -0x4],CX
1008:666f  0bc9             OR CX,CX
1008:6671  7e5f             JLE 0x1008:66d2
1008:6673  8bc1             MOV AX,CX
1008:6675  48               DEC AX
1008:6676  b90300           MOV CX,0x3
1008:6679  99               CWD
1008:667a  f7f9             IDIV CX
1008:667c  8bf0             MOV SI,AX
1008:667e  8946fe           MOV word ptr [BP + -0x2],AX
1008:6681  0376fc           ADD SI,word ptr [BP + -0x4]
1008:6684  0bc0             OR AX,AX
1008:6686  744a             JZ 0x1008:66d2
1008:6688  83fe0a           CMP SI,0xa
1008:668b  7d45             JGE 0x1008:66d2
1008:668d  88ace023         MOV byte ptr [SI + 0x23e0],CH
1008:6691  4e               DEC SI
1008:6692  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:6695  48               DEC AX
1008:6696  8bc8             MOV CX,AX
1008:6698  837efe00         CMP word ptr [BP + -0x2],0x0
1008:669c  7434             JZ 0x1008:66d2
1008:669e  8b7efe           MOV DI,word ptr [BP + -0x2]
LAB_1008_66a1:
1008:66a1  8bd9             MOV BX,CX
1008:66a3  8a87e023         MOV AL,byte ptr [BX + 0x23e0]
1008:66a7  8884e023         MOV byte ptr [SI + 0x23e0],AL
1008:66ab  49               DEC CX
1008:66ac  8bd9             MOV BX,CX
1008:66ae  4e               DEC SI
1008:66af  8a87e023         MOV AL,byte ptr [BX + 0x23e0]
1008:66b3  8884e023         MOV byte ptr [SI + 0x23e0],AL
1008:66b7  8d4fff           LEA CX,[BX + -0x1]
1008:66ba  8bd9             MOV BX,CX
1008:66bc  4e               DEC SI
1008:66bd  8a87e023         MOV AL,byte ptr [BX + 0x23e0]
1008:66c1  8884e023         MOV byte ptr [SI + 0x23e0],AL
1008:66c5  8d4fff           LEA CX,[BX + -0x1]
1008:66c8  4e               DEC SI
1008:66c9  c684e0232c       MOV byte ptr [SI + 0x23e0],0x2c
1008:66ce  4e               DEC SI
1008:66cf  4f               DEC DI
1008:66d0  75cf             JNZ 0x1008:66a1
LAB_1008_66d2:
1008:66d2  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:66d6  680810           PUSH 0x1008
1008:66d9  68c2c4           PUSH -0x3b3e
1008:66dc  680810           PUSH 0x1008
1008:66df  68b8c4           PUSH -0x3b48
1008:66e2  1e               PUSH DS
1008:66e3  681823           PUSH 0x2318
1008:66e6  6a1f             PUSH 0x1f
1008:66e8  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:66ec  9a7000f012       CALLF 0x12f0:0070
1008:66f1  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:66f5  680810           PUSH 0x1008
1008:66f8  68cec4           PUSH -0x3b32
1008:66fb  680810           PUSH 0x1008
1008:66fe  68c8c4           PUSH -0x3b38
1008:6701  1e               PUSH DS
1008:6702  68ea23           PUSH 0x23ea
1008:6705  6a09             PUSH 0x9
1008:6707  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:670b  9a7000f012       CALLF 0x12f0:0070
1008:6710  33f6             XOR SI,SI
1008:6712  8bfe             MOV DI,SI
LAB_1008_6714:
1008:6714  8a85ea23         MOV AL,byte ptr [DI + 0x23ea]
1008:6718  8846ff           MOV byte ptr [BP + -0x1],AL
1008:671b  47               INC DI
1008:671c  3c2c             CMP AL,0x2c
1008:671e  7405             JZ 0x1008:6725
1008:6720  8884ea23         MOV byte ptr [SI + 0x23ea],AL
1008:6724  46               INC SI
LAB_1008_6725:
1008:6725  807eff00         CMP byte ptr [BP + -0x1],0x0
1008:6729  75e9             JNZ 0x1008:6714
1008:672b  1e               PUSH DS
1008:672c  68ea23           PUSH 0x23ea
1008:672f  9ac2060010       CALLF 0x1000:06c2
1008:6734  83c404           ADD SP,0x4
1008:6737  a33024           MOV [0x2430],AX
1008:673a  89163224         MOV word ptr [0x2432],DX
1008:673e  b8ea23           MOV AX,0x23ea
1008:6741  8bf8             MOV DI,AX
1008:6743  8cd8             MOV AX,DS
1008:6745  8ec0             MOV ES,AX
1008:6747  b9ffff           MOV CX,0xffff
1008:674a  33c0             XOR AX,AX
1008:674c  f2ae             SCASB.REPNE ES:DI
1008:674e  f7d1             NOT CX
1008:6750  49               DEC CX
1008:6751  894efc           MOV word ptr [BP + -0x4],CX
1008:6754  0bc9             OR CX,CX
1008:6756  7e5f             JLE 0x1008:67b7
1008:6758  8bc1             MOV AX,CX
1008:675a  48               DEC AX
1008:675b  b90300           MOV CX,0x3
1008:675e  99               CWD
1008:675f  f7f9             IDIV CX
1008:6761  8bf0             MOV SI,AX
1008:6763  8946fe           MOV word ptr [BP + -0x2],AX
1008:6766  0376fc           ADD SI,word ptr [BP + -0x4]
1008:6769  0bc0             OR AX,AX
1008:676b  744a             JZ 0x1008:67b7
1008:676d  83fe0a           CMP SI,0xa
1008:6770  7d45             JGE 0x1008:67b7
1008:6772  88acea23         MOV byte ptr [SI + 0x23ea],CH
1008:6776  4e               DEC SI
1008:6777  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:677a  48               DEC AX
1008:677b  8bc8             MOV CX,AX
1008:677d  837efe00         CMP word ptr [BP + -0x2],0x0
1008:6781  7434             JZ 0x1008:67b7
1008:6783  8b7efe           MOV DI,word ptr [BP + -0x2]
LAB_1008_6786:
1008:6786  8bd9             MOV BX,CX
1008:6788  8a87ea23         MOV AL,byte ptr [BX + 0x23ea]
1008:678c  8884ea23         MOV byte ptr [SI + 0x23ea],AL
1008:6790  49               DEC CX
1008:6791  8bd9             MOV BX,CX
1008:6793  4e               DEC SI
1008:6794  8a87ea23         MOV AL,byte ptr [BX + 0x23ea]
1008:6798  8884ea23         MOV byte ptr [SI + 0x23ea],AL
1008:679c  8d4fff           LEA CX,[BX + -0x1]
1008:679f  8bd9             MOV BX,CX
1008:67a1  4e               DEC SI
1008:67a2  8a87ea23         MOV AL,byte ptr [BX + 0x23ea]
1008:67a6  8884ea23         MOV byte ptr [SI + 0x23ea],AL
1008:67aa  8d4fff           LEA CX,[BX + -0x1]
1008:67ad  4e               DEC SI
1008:67ae  c684ea232c       MOV byte ptr [SI + 0x23ea],0x2c
1008:67b3  4e               DEC SI
1008:67b4  4f               DEC DI
1008:67b5  75cf             JNZ 0x1008:6786
LAB_1008_67b7:
1008:67b7  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:67bb  680810           PUSH 0x1008
1008:67be  68dec4           PUSH -0x3b22
1008:67c1  680810           PUSH 0x1008
1008:67c4  68d6c4           PUSH -0x3b2a
1008:67c7  1e               PUSH DS
1008:67c8  683823           PUSH 0x2338
1008:67cb  6a1f             PUSH 0x1f
1008:67cd  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:67d1  9a7000f012       CALLF 0x12f0:0070
1008:67d6  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:67da  680810           PUSH 0x1008
1008:67dd  68eac4           PUSH -0x3b16
1008:67e0  680810           PUSH 0x1008
1008:67e3  68e4c4           PUSH -0x3b1c
1008:67e6  1e               PUSH DS
1008:67e7  68f423           PUSH 0x23f4
1008:67ea  6a09             PUSH 0x9
1008:67ec  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:67f0  9a7000f012       CALLF 0x12f0:0070
1008:67f5  33f6             XOR SI,SI
1008:67f7  8bfe             MOV DI,SI
LAB_1008_67f9:
1008:67f9  8a85f423         MOV AL,byte ptr [DI + 0x23f4]
1008:67fd  8846ff           MOV byte ptr [BP + -0x1],AL
1008:6800  47               INC DI
1008:6801  3c2c             CMP AL,0x2c
1008:6803  7405             JZ 0x1008:680a
1008:6805  8884f423         MOV byte ptr [SI + 0x23f4],AL
1008:6809  46               INC SI
LAB_1008_680a:
1008:680a  807eff00         CMP byte ptr [BP + -0x1],0x0
1008:680e  75e9             JNZ 0x1008:67f9
1008:6810  1e               PUSH DS
1008:6811  68f423           PUSH 0x23f4
1008:6814  9ac2060010       CALLF 0x1000:06c2
1008:6819  83c404           ADD SP,0x4
1008:681c  a33424           MOV [0x2434],AX
1008:681f  89163624         MOV word ptr [0x2436],DX
1008:6823  b8f423           MOV AX,0x23f4
1008:6826  8bf8             MOV DI,AX
1008:6828  8cd8             MOV AX,DS
1008:682a  8ec0             MOV ES,AX
1008:682c  b9ffff           MOV CX,0xffff
1008:682f  33c0             XOR AX,AX
1008:6831  f2ae             SCASB.REPNE ES:DI
1008:6833  f7d1             NOT CX
1008:6835  49               DEC CX
1008:6836  894efc           MOV word ptr [BP + -0x4],CX
1008:6839  0bc9             OR CX,CX
1008:683b  7e5f             JLE 0x1008:689c
1008:683d  8bc1             MOV AX,CX
1008:683f  48               DEC AX
1008:6840  b90300           MOV CX,0x3
1008:6843  99               CWD
1008:6844  f7f9             IDIV CX
1008:6846  8bf0             MOV SI,AX
1008:6848  8946fe           MOV word ptr [BP + -0x2],AX
1008:684b  0376fc           ADD SI,word ptr [BP + -0x4]
1008:684e  0bc0             OR AX,AX
1008:6850  744a             JZ 0x1008:689c
1008:6852  83fe0a           CMP SI,0xa
1008:6855  7d45             JGE 0x1008:689c
1008:6857  88acf423         MOV byte ptr [SI + 0x23f4],CH
1008:685b  4e               DEC SI
1008:685c  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:685f  48               DEC AX
1008:6860  8bc8             MOV CX,AX
1008:6862  837efe00         CMP word ptr [BP + -0x2],0x0
1008:6866  7434             JZ 0x1008:689c
1008:6868  8b7efe           MOV DI,word ptr [BP + -0x2]
LAB_1008_686b:
1008:686b  8bd9             MOV BX,CX
1008:686d  8a87f423         MOV AL,byte ptr [BX + 0x23f4]
1008:6871  8884f423         MOV byte ptr [SI + 0x23f4],AL
1008:6875  49               DEC CX
1008:6876  8bd9             MOV BX,CX
1008:6878  4e               DEC SI
1008:6879  8a87f423         MOV AL,byte ptr [BX + 0x23f4]
1008:687d  8884f423         MOV byte ptr [SI + 0x23f4],AL
1008:6881  8d4fff           LEA CX,[BX + -0x1]
1008:6884  8bd9             MOV BX,CX
1008:6886  4e               DEC SI
1008:6887  8a87f423         MOV AL,byte ptr [BX + 0x23f4]
1008:688b  8884f423         MOV byte ptr [SI + 0x23f4],AL
1008:688f  8d4fff           LEA CX,[BX + -0x1]
1008:6892  4e               DEC SI
1008:6893  c684f4232c       MOV byte ptr [SI + 0x23f4],0x2c
1008:6898  4e               DEC SI
1008:6899  4f               DEC DI
1008:689a  75cf             JNZ 0x1008:686b
LAB_1008_689c:
1008:689c  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:68a0  680810           PUSH 0x1008
1008:68a3  68fac4           PUSH -0x3b06
1008:68a6  680810           PUSH 0x1008
1008:68a9  68f2c4           PUSH -0x3b0e
1008:68ac  1e               PUSH DS
1008:68ad  685823           PUSH 0x2358
1008:68b0  6a1f             PUSH 0x1f
1008:68b2  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:68b6  9a7000f012       CALLF 0x12f0:0070
1008:68bb  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:68bf  680810           PUSH 0x1008
1008:68c2  6806c5           PUSH -0x3afa
1008:68c5  680810           PUSH 0x1008
1008:68c8  6800c5           PUSH -0x3b00
1008:68cb  1e               PUSH DS
1008:68cc  68fe23           PUSH 0x23fe
1008:68cf  6a09             PUSH 0x9
1008:68d1  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:68d5  9a7000f012       CALLF 0x12f0:0070
1008:68da  33f6             XOR SI,SI
1008:68dc  8bfe             MOV DI,SI
LAB_1008_68de:
1008:68de  8a85fe23         MOV AL,byte ptr [DI + 0x23fe]
1008:68e2  8846ff           MOV byte ptr [BP + -0x1],AL
1008:68e5  47               INC DI
1008:68e6  3c2c             CMP AL,0x2c
1008:68e8  7405             JZ 0x1008:68ef
1008:68ea  8884fe23         MOV byte ptr [SI + 0x23fe],AL
1008:68ee  46               INC SI
LAB_1008_68ef:
1008:68ef  807eff00         CMP byte ptr [BP + -0x1],0x0
1008:68f3  75e9             JNZ 0x1008:68de
1008:68f5  1e               PUSH DS
1008:68f6  68fe23           PUSH 0x23fe
1008:68f9  9ac2060010       CALLF 0x1000:06c2
1008:68fe  83c404           ADD SP,0x4
1008:6901  a33824           MOV [0x2438],AX
1008:6904  89163a24         MOV word ptr [0x243a],DX
1008:6908  b8fe23           MOV AX,0x23fe
1008:690b  8bf8             MOV DI,AX
1008:690d  8cd8             MOV AX,DS
1008:690f  8ec0             MOV ES,AX
1008:6911  b9ffff           MOV CX,0xffff
1008:6914  33c0             XOR AX,AX
1008:6916  f2ae             SCASB.REPNE ES:DI
1008:6918  f7d1             NOT CX
1008:691a  49               DEC CX
1008:691b  894efc           MOV word ptr [BP + -0x4],CX
1008:691e  0bc9             OR CX,CX
1008:6920  7e5f             JLE 0x1008:6981
1008:6922  8bc1             MOV AX,CX
1008:6924  48               DEC AX
1008:6925  b90300           MOV CX,0x3
1008:6928  99               CWD
1008:6929  f7f9             IDIV CX
1008:692b  8bf0             MOV SI,AX
1008:692d  8946fe           MOV word ptr [BP + -0x2],AX
1008:6930  0376fc           ADD SI,word ptr [BP + -0x4]
1008:6933  0bc0             OR AX,AX
1008:6935  744a             JZ 0x1008:6981
1008:6937  83fe0a           CMP SI,0xa
1008:693a  7d45             JGE 0x1008:6981
1008:693c  88acfe23         MOV byte ptr [SI + 0x23fe],CH
1008:6940  4e               DEC SI
1008:6941  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:6944  48               DEC AX
1008:6945  8bc8             MOV CX,AX
1008:6947  837efe00         CMP word ptr [BP + -0x2],0x0
1008:694b  7434             JZ 0x1008:6981
1008:694d  8b7efe           MOV DI,word ptr [BP + -0x2]
LAB_1008_6950:
1008:6950  8bd9             MOV BX,CX
1008:6952  8a87fe23         MOV AL,byte ptr [BX + 0x23fe]
1008:6956  8884fe23         MOV byte ptr [SI + 0x23fe],AL
1008:695a  49               DEC CX
1008:695b  8bd9             MOV BX,CX
1008:695d  4e               DEC SI
1008:695e  8a87fe23         MOV AL,byte ptr [BX + 0x23fe]
1008:6962  8884fe23         MOV byte ptr [SI + 0x23fe],AL
1008:6966  8d4fff           LEA CX,[BX + -0x1]
1008:6969  8bd9             MOV BX,CX
1008:696b  4e               DEC SI
1008:696c  8a87fe23         MOV AL,byte ptr [BX + 0x23fe]
1008:6970  8884fe23         MOV byte ptr [SI + 0x23fe],AL
1008:6974  8d4fff           LEA CX,[BX + -0x1]
1008:6977  4e               DEC SI
1008:6978  c684fe232c       MOV byte ptr [SI + 0x23fe],0x2c
1008:697d  4e               DEC SI
1008:697e  4f               DEC DI
1008:697f  75cf             JNZ 0x1008:6950
LAB_1008_6981:
1008:6981  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:6985  680810           PUSH 0x1008
1008:6988  6816c5           PUSH -0x3aea
1008:698b  680810           PUSH 0x1008
1008:698e  680ec5           PUSH -0x3af2
1008:6991  1e               PUSH DS
1008:6992  687823           PUSH 0x2378
1008:6995  6a1f             PUSH 0x1f
1008:6997  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:699b  9a7000f012       CALLF 0x12f0:0070
1008:69a0  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:69a4  680810           PUSH 0x1008
1008:69a7  6822c5           PUSH -0x3ade
1008:69aa  680810           PUSH 0x1008
1008:69ad  681cc5           PUSH -0x3ae4
1008:69b0  1e               PUSH DS
1008:69b1  680824           PUSH 0x2408
1008:69b4  6a09             PUSH 0x9
1008:69b6  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:69ba  9a7000f012       CALLF 0x12f0:0070
1008:69bf  33f6             XOR SI,SI
1008:69c1  8bfe             MOV DI,SI
LAB_1008_69c3:
1008:69c3  8a850824         MOV AL,byte ptr [DI + 0x2408]
1008:69c7  8846ff           MOV byte ptr [BP + -0x1],AL
1008:69ca  47               INC DI
1008:69cb  3c2c             CMP AL,0x2c
1008:69cd  7405             JZ 0x1008:69d4
1008:69cf  88840824         MOV byte ptr [SI + 0x2408],AL
1008:69d3  46               INC SI
LAB_1008_69d4:
1008:69d4  807eff00         CMP byte ptr [BP + -0x1],0x0
1008:69d8  75e9             JNZ 0x1008:69c3
1008:69da  1e               PUSH DS
1008:69db  680824           PUSH 0x2408
1008:69de  9ac2060010       CALLF 0x1000:06c2
1008:69e3  83c404           ADD SP,0x4
1008:69e6  a33c24           MOV [0x243c],AX
1008:69e9  89163e24         MOV word ptr [0x243e],DX
1008:69ed  b80824           MOV AX,0x2408
1008:69f0  8bf8             MOV DI,AX
1008:69f2  8cd8             MOV AX,DS
1008:69f4  8ec0             MOV ES,AX
1008:69f6  b9ffff           MOV CX,0xffff
1008:69f9  33c0             XOR AX,AX
1008:69fb  f2ae             SCASB.REPNE ES:DI
1008:69fd  f7d1             NOT CX
1008:69ff  49               DEC CX
1008:6a00  894efc           MOV word ptr [BP + -0x4],CX
1008:6a03  0bc9             OR CX,CX
1008:6a05  7e5f             JLE 0x1008:6a66
1008:6a07  8bc1             MOV AX,CX
1008:6a09  48               DEC AX
1008:6a0a  b90300           MOV CX,0x3
1008:6a0d  99               CWD
1008:6a0e  f7f9             IDIV CX
1008:6a10  8bf0             MOV SI,AX
1008:6a12  8946fe           MOV word ptr [BP + -0x2],AX
1008:6a15  0376fc           ADD SI,word ptr [BP + -0x4]
1008:6a18  0bc0             OR AX,AX
1008:6a1a  744a             JZ 0x1008:6a66
1008:6a1c  83fe0a           CMP SI,0xa
1008:6a1f  7d45             JGE 0x1008:6a66
1008:6a21  88ac0824         MOV byte ptr [SI + 0x2408],CH
1008:6a25  4e               DEC SI
1008:6a26  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:6a29  48               DEC AX
1008:6a2a  8bc8             MOV CX,AX
1008:6a2c  837efe00         CMP word ptr [BP + -0x2],0x0
1008:6a30  7434             JZ 0x1008:6a66
1008:6a32  8b7efe           MOV DI,word ptr [BP + -0x2]
LAB_1008_6a35:
1008:6a35  8bd9             MOV BX,CX
1008:6a37  8a870824         MOV AL,byte ptr [BX + 0x2408]
1008:6a3b  88840824         MOV byte ptr [SI + 0x2408],AL
1008:6a3f  49               DEC CX
1008:6a40  8bd9             MOV BX,CX
1008:6a42  4e               DEC SI
1008:6a43  8a870824         MOV AL,byte ptr [BX + 0x2408]
1008:6a47  88840824         MOV byte ptr [SI + 0x2408],AL
1008:6a4b  8d4fff           LEA CX,[BX + -0x1]
1008:6a4e  8bd9             MOV BX,CX
1008:6a50  4e               DEC SI
1008:6a51  8a870824         MOV AL,byte ptr [BX + 0x2408]
1008:6a55  88840824         MOV byte ptr [SI + 0x2408],AL
1008:6a59  8d4fff           LEA CX,[BX + -0x1]
1008:6a5c  4e               DEC SI
1008:6a5d  c68408242c       MOV byte ptr [SI + 0x2408],0x2c
1008:6a62  4e               DEC SI
1008:6a63  4f               DEC DI
1008:6a64  75cf             JNZ 0x1008:6a35
LAB_1008_6a66:
1008:6a66  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:6a6a  680810           PUSH 0x1008
1008:6a6d  6834c5           PUSH -0x3acc
1008:6a70  680810           PUSH 0x1008
1008:6a73  682ac5           PUSH -0x3ad6
1008:6a76  1e               PUSH DS
1008:6a77  689823           PUSH 0x2398
1008:6a7a  6a1f             PUSH 0x1f
1008:6a7c  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:6a80  9a7000f012       CALLF 0x12f0:0070
1008:6a85  66ff76cc         PUSH dword ptr [BP + -0x34]
1008:6a89  680810           PUSH 0x1008
1008:6a8c  6842c5           PUSH -0x3abe
1008:6a8f  680810           PUSH 0x1008
1008:6a92  683cc5           PUSH -0x3ac4
1008:6a95  1e               PUSH DS
1008:6a96  681224           PUSH 0x2412
1008:6a99  6a09             PUSH 0x9
1008:6a9b  66ff76d0         PUSH dword ptr [BP + -0x30]
1008:6a9f  9a7000f012       CALLF 0x12f0:0070
1008:6aa4  33f6             XOR SI,SI
1008:6aa6  8bfe             MOV DI,SI
LAB_1008_6aa8:
1008:6aa8  8a851224         MOV AL,byte ptr [DI + 0x2412]
1008:6aac  8846ff           MOV byte ptr [BP + -0x1],AL
1008:6aaf  47               INC DI
1008:6ab0  3c2c             CMP AL,0x2c
1008:6ab2  7405             JZ 0x1008:6ab9
1008:6ab4  88841224         MOV byte ptr [SI + 0x2412],AL
1008:6ab8  46               INC SI
LAB_1008_6ab9:
1008:6ab9  807eff00         CMP byte ptr [BP + -0x1],0x0
1008:6abd  75e9             JNZ 0x1008:6aa8
1008:6abf  1e               PUSH DS
1008:6ac0  681224           PUSH 0x2412
1008:6ac3  9ac2060010       CALLF 0x1000:06c2
1008:6ac8  83c404           ADD SP,0x4
1008:6acb  a34024           MOV [0x2440],AX
1008:6ace  89164224         MOV word ptr [0x2442],DX
1008:6ad2  b81224           MOV AX,0x2412
1008:6ad5  8bf8             MOV DI,AX
1008:6ad7  8cd8             MOV AX,DS
1008:6ad9  8ec0             MOV ES,AX
1008:6adb  b9ffff           MOV CX,0xffff
1008:6ade  33c0             XOR AX,AX
1008:6ae0  f2ae             SCASB.REPNE ES:DI
1008:6ae2  f7d1             NOT CX
1008:6ae4  49               DEC CX
1008:6ae5  894efc           MOV word ptr [BP + -0x4],CX
1008:6ae8  0bc9             OR CX,CX
1008:6aea  7e5f             JLE 0x1008:6b4b
1008:6aec  8bc1             MOV AX,CX
1008:6aee  48               DEC AX
1008:6aef  b90300           MOV CX,0x3
1008:6af2  99               CWD
1008:6af3  f7f9             IDIV CX
1008:6af5  8bf0             MOV SI,AX
1008:6af7  8946fe           MOV word ptr [BP + -0x2],AX
1008:6afa  0376fc           ADD SI,word ptr [BP + -0x4]
1008:6afd  0bc0             OR AX,AX
1008:6aff  744a             JZ 0x1008:6b4b
1008:6b01  83fe0a           CMP SI,0xa
1008:6b04  7d45             JGE 0x1008:6b4b
1008:6b06  88ac1224         MOV byte ptr [SI + 0x2412],CH
1008:6b0a  4e               DEC SI
1008:6b0b  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:6b0e  48               DEC AX
1008:6b0f  8bc8             MOV CX,AX
1008:6b11  837efe00         CMP word ptr [BP + -0x2],0x0
1008:6b15  7434             JZ 0x1008:6b4b
1008:6b17  8b7efe           MOV DI,word ptr [BP + -0x2]
LAB_1008_6b1a:
1008:6b1a  8bd9             MOV BX,CX
1008:6b1c  8a871224         MOV AL,byte ptr [BX + 0x2412]
1008:6b20  88841224         MOV byte ptr [SI + 0x2412],AL
1008:6b24  49               DEC CX
1008:6b25  8bd9             MOV BX,CX
1008:6b27  4e               DEC SI
1008:6b28  8a871224         MOV AL,byte ptr [BX + 0x2412]
1008:6b2c  88841224         MOV byte ptr [SI + 0x2412],AL
1008:6b30  8d4fff           LEA CX,[BX + -0x1]
1008:6b33  8bd9             MOV BX,CX
1008:6b35  4e               DEC SI
1008:6b36  8a871224         MOV AL,byte ptr [BX + 0x2412]
1008:6b3a  88841224         MOV byte ptr [SI + 0x2412],AL
1008:6b3e  8d4fff           LEA CX,[BX + -0x1]
1008:6b41  4e               DEC SI
1008:6b42  c68412242c       MOV byte ptr [SI + 0x2412],0x2c
1008:6b47  4e               DEC SI
1008:6b48  4f               DEC DI
1008:6b49  75cf             JNZ 0x1008:6b1a
LAB_1008_6b4b:
1008:6b4b  8b7e06           MOV DI,word ptr [BP + 0x6]
1008:6b4e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6b51  26c785dc330000   MOV word ptr ES:[DI + 0x33dc],0x0
1008:6b58  6633c0           XOR EAX,EAX
1008:6b5b  268985e233       MOV word ptr ES:[DI + 0x33e2],AX
1008:6b60  6626894536       MOV dword ptr ES:[DI + 0x36],EAX
1008:6b65  6626894546       MOV dword ptr ES:[DI + 0x46],EAX
1008:6b6a  6626894542       MOV dword ptr ES:[DI + 0x42],EAX
1008:6b6f  662689453e       MOV dword ptr ES:[DI + 0x3e],EAX
1008:6b74  662689453a       MOV dword ptr ES:[DI + 0x3a],EAX
1008:6b79  26894520         MOV word ptr ES:[DI + 0x20],AX
1008:6b7d  268985f403       MOV word ptr ES:[DI + 0x3f4],AX
1008:6b82  2689855004       MOV word ptr ES:[DI + 0x450],AX
1008:6b87  2689855404       MOV word ptr ES:[DI + 0x454],AX
1008:6b8c  2689855204       MOV word ptr ES:[DI + 0x452],AX
1008:6b91  2689855a04       MOV word ptr ES:[DI + 0x45a],AX
1008:6b96  2689451e         MOV word ptr ES:[DI + 0x1e],AX
1008:6b9a  8d859a31         LEA AX,[DI + 0x319a]
1008:6b9e  06               PUSH ES
1008:6b9f  50               PUSH AX
1008:6ba0  666aff           PUSH -0x1
1008:6ba3  666aff           PUSH -0x1
1008:6ba6  9a4401f012       CALLF 0x12f0:0144
1008:6bab  8bc7             MOV AX,DI
1008:6bad  8b5608           MOV DX,word ptr [BP + 0x8]
1008:6bb0  052800           ADD AX,0x28
1008:6bb3  52               PUSH DX
1008:6bb4  50               PUSH AX
1008:6bb5  9a4801f012       CALLF 0x12f0:0148
1008:6bba  8bc7             MOV AX,DI
1008:6bbc  8b5608           MOV DX,word ptr [BP + 0x8]
1008:6bbf  056632           ADD AX,0x3266
1008:6bc2  8bf0             MOV SI,AX
1008:6bc4  8956fc           MOV word ptr [BP + -0x4],DX
1008:6bc7  c746fe1100       MOV word ptr [BP + -0x2],0x11
1008:6bcc  8b4efe           MOV CX,word ptr [BP + -0x2]
1008:6bcf  8eda             MOV DS,DX
LAB_1008_6bd1:
1008:6bd1  b8ffff           MOV AX,0xffff
1008:6bd4  8904             MOV word ptr [SI],AX
1008:6bd6  894402           MOV word ptr [SI + 0x2],AX
1008:6bd9  668b04           MOV EAX,dword ptr [SI]
1008:6bdc  6689440c         MOV dword ptr [SI + 0xc],EAX
1008:6be0  66894408         MOV dword ptr [SI + 0x8],EAX
1008:6be4  66894404         MOV dword ptr [SI + 0x4],EAX
1008:6be8  6633c0           XOR EAX,EAX
1008:6beb  894410           MOV word ptr [SI + 0x10],AX
1008:6bee  66894412         MOV dword ptr [SI + 0x12],EAX
1008:6bf2  83c616           ADD SI,0x16
1008:6bf5  49               DEC CX
1008:6bf6  75d9             JNZ 0x1008:6bd1
1008:6bf8  16               PUSH SS
1008:6bf9  1f               POP DS
1008:6bfa  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6bfd  268985fa03       MOV word ptr ES:[DI + 0x3fa],AX
1008:6c02  268985ae01       MOV word ptr ES:[DI + 0x1ae],AX
1008:6c07  268985b001       MOV word ptr ES:[DI + 0x1b0],AX
1008:6c0c  268985fc03       MOV word ptr ES:[DI + 0x3fc],AX
1008:6c11  268985fe03       MOV word ptr ES:[DI + 0x3fe],AX
1008:6c16  268985ac01       MOV word ptr ES:[DI + 0x1ac],AX
1008:6c1b  268985f003       MOV word ptr ES:[DI + 0x3f0],AX
1008:6c20  268985e803       MOV word ptr ES:[DI + 0x3e8],AX
1008:6c25  2689858e04       MOV word ptr ES:[DI + 0x48e],AX
1008:6c2a  8d8d7e04         LEA CX,[DI + 0x47e]
1008:6c2e  06               PUSH ES
1008:6c2f  51               PUSH CX
1008:6c30  9a4801f012       CALLF 0x12f0:0148
1008:6c35  8bc7             MOV AX,DI
1008:6c37  8b5608           MOV DX,word ptr [BP + 0x8]
1008:6c3a  058604           ADD AX,0x486
1008:6c3d  52               PUSH DX
1008:6c3e  50               PUSH AX
1008:6c3f  9a4801f012       CALLF 0x12f0:0148
1008:6c44  33c0             XOR AX,AX
1008:6c46  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6c49  268985ea03       MOV word ptr ES:[DI + 0x3ea],AX
1008:6c4e  2689850004       MOV word ptr ES:[DI + 0x400],AX
1008:6c53  8d46f2           LEA AX,[BP + -0xe]
1008:6c56  16               PUSH SS
1008:6c57  50               PUSH AX
1008:6c58  9a0001f012       CALLF 0x12f0:0100
1008:6c5d  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:6c60  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6c63  26894530         MOV word ptr ES:[DI + 0x30],AX
1008:6c67  8b46f4           MOV AX,word ptr [BP + -0xc]
1008:6c6a  26894532         MOV word ptr ES:[DI + 0x32],AX
1008:6c6e  b8ffff           MOV AX,0xffff
1008:6c71  2689455c         MOV word ptr ES:[DI + 0x5c],AX
1008:6c75  2689455e         MOV word ptr ES:[DI + 0x5e],AX
1008:6c79  26894560         MOV word ptr ES:[DI + 0x60],AX
1008:6c7d  26894562         MOV word ptr ES:[DI + 0x62],AX
1008:6c81  26c745640000     MOV word ptr ES:[DI + 0x64],0x0
1008:6c87  26ff7530         PUSH word ptr ES:[DI + 0x30]
1008:6c8b  26ff7532         PUSH word ptr ES:[DI + 0x32]
1008:6c8f  06               PUSH ES
1008:6c90  57               PUSH DI
1008:6c91  9a607a0810       CALLF 0x1008:7a60
1008:6c96  8bc7             MOV AX,DI
1008:6c98  8b5608           MOV DX,word ptr [BP + 0x8]
1008:6c9b  5e               POP SI
1008:6c9c  5f               POP DI
1008:6c9d  c9               LEAVE
1008:6c9e  ca0e00           RETF 0xe

; ==== FUN_1008_6ca2 ====
1008:6ca2  c8020100         ENTER 0x102,0x0
1008:6ca6  57               PUSH DI
1008:6ca7  56               PUSH SI
1008:6ca8  c47e06           LES DI,[BP + 0x6]
1008:6cab  26c7059cc8       MOV word ptr ES:[DI],0xc89c
1008:6cb0  26c745020810     MOV word ptr ES:[DI + 0x2],0x1008
1008:6cb6  c746feff00       MOV word ptr [BP + -0x2],0xff
1008:6cbb  26837d2600       CMP word ptr ES:[DI + 0x26],0x0
1008:6cc0  0f848e00         JZ 0x1008:6d52
1008:6cc4  c686fefe00       MOV byte ptr [BP + 0xfefe],0x0
1008:6cc9  680810           PUSH 0x1008
1008:6ccc  6888c6           PUSH -0x3978
1008:6ccf  8d86fefe         LEA AX,[BP + 0xfefe]
1008:6cd3  16               PUSH SS
1008:6cd4  50               PUSH AX
1008:6cd5  68ff00           PUSH 0xff
1008:6cd8  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6cdb  26ff7514         PUSH word ptr ES:[DI + 0x14]
1008:6cdf  9a2002f012       CALLF 0x12f0:0220
1008:6ce4  c686fefe00       MOV byte ptr [BP + 0xfefe],0x0
1008:6ce9  680810           PUSH 0x1008
1008:6cec  6876c5           PUSH -0x3a8a
1008:6cef  8d86fefe         LEA AX,[BP + 0xfefe]
1008:6cf3  16               PUSH SS
1008:6cf4  50               PUSH AX
1008:6cf5  66680000ff00     PUSH 0xff0000
1008:6cfb  9a2002f012       CALLF 0x12f0:0220
1008:6d00  666800000200     PUSH 0x20000
1008:6d06  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6d09  26c45d04         LES BX,ES:[DI + 0x4]
1008:6d0d  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:6d12  9a52601810       CALLF 0x1018:6052
1008:6d17  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6d1a  26c745260000     MOV word ptr ES:[DI + 0x26],0x0
1008:6d20  6626837d0400     CMP dword ptr ES:[DI + 0x4],0x0
1008:6d26  7506             JNZ 0x1008:6d2e
LAB_1008_6d28:
1008:6d28  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6d2b  eb25             JMP 0x1008:6d52
LAB_1008_6d2e:
1008:6d2e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6d31  26c45d04         LES BX,ES:[DI + 0x4]
1008:6d35  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:6d3a  9a94540810       CALLF 0x1008:5494
1008:6d3f  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6d42  26c45d04         LES BX,ES:[DI + 0x4]
1008:6d46  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1008:6d4b  9ace8c1010       CALLF 0x1010:8cce
1008:6d50  ebd6             JMP 0x1008:6d28
LAB_1008_6d52:
1008:6d52  33c0             XOR AX,AX
1008:6d54  26894534         MOV word ptr ES:[DI + 0x34],AX
1008:6d58  a36a03           MOV [0x36a],AX
1008:6d5b  26394538         CMP word ptr ES:[DI + 0x38],AX
1008:6d5f  740f             JZ 0x1008:6d70
1008:6d61  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6d64  26ff7538         PUSH word ptr ES:[DI + 0x38]
1008:6d68  9a2c01f012       CALLF 0x12f0:012c
1008:6d6d  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_6d70:
1008:6d70  26c745380000     MOV word ptr ES:[DI + 0x38],0x0
1008:6d76  26837d3600       CMP word ptr ES:[DI + 0x36],0x0
1008:6d7b  740f             JZ 0x1008:6d8c
1008:6d7d  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6d80  26ff7536         PUSH word ptr ES:[DI + 0x36]
1008:6d84  9a2c01f012       CALLF 0x12f0:012c
1008:6d89  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_6d8c:
1008:6d8c  26c745360000     MOV word ptr ES:[DI + 0x36],0x0
1008:6d92  2683bddc3300     CMP word ptr ES:[DI + 0x33dc],0x0
1008:6d98  7410             JZ 0x1008:6daa
1008:6d9a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6d9d  26ffb5dc33       PUSH word ptr ES:[DI + 0x33dc]
1008:6da2  9a2000f012       CALLF 0x12f0:0020
1008:6da7  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_6daa:
1008:6daa  33c0             XOR AX,AX
1008:6dac  268985dc33       MOV word ptr ES:[DI + 0x33dc],AX
1008:6db1  268985e233       MOV word ptr ES:[DI + 0x33e2],AX
1008:6db6  a36c03           MOV [0x36c],AX
1008:6db9  50               PUSH AX
1008:6dba  ff7608           PUSH word ptr [BP + 0x8]
1008:6dbd  57               PUSH DI
1008:6dbe  9ae27f0810       CALLF 0x1008:7fe2
1008:6dc3  6a00             PUSH 0x0
1008:6dc5  ff7608           PUSH word ptr [BP + 0x8]
1008:6dc8  57               PUSH DI
1008:6dc9  9ac0b90810       CALLF 0x1008:b9c0
1008:6dce  c746fe0000       MOV word ptr [BP + -0x2],0x0
LAB_1008_6dd3:
1008:6dd3  33f6             XOR SI,SI
LAB_1008_6dd5:
1008:6dd5  ff76fe           PUSH word ptr [BP + -0x2]
1008:6dd8  56               PUSH SI
1008:6dd9  ff7608           PUSH word ptr [BP + 0x8]
1008:6ddc  57               PUSH DI
1008:6ddd  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6de0  26c41d           LES BX,ES:[DI]
1008:6de3  26ff5f60         CALLF [BX + 0x60]
1008:6de7  46               INC SI
1008:6de8  83fe05           CMP SI,0x5
1008:6deb  7ce8             JL 0x1008:6dd5
1008:6ded  ff46fe           INC word ptr [BP + -0x2]
1008:6df0  837efe46         CMP word ptr [BP + -0x2],0x46
1008:6df4  7cdd             JL 0x1008:6dd3
1008:6df6  33f6             XOR SI,SI
LAB_1008_6df8:
1008:6df8  56               PUSH SI
1008:6df9  ff7608           PUSH word ptr [BP + 0x8]
1008:6dfc  57               PUSH DI
1008:6dfd  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6e00  26c41d           LES BX,ES:[DI]
1008:6e03  26ff5f78         CALLF [BX + 0x78]
1008:6e07  46               INC SI
1008:6e08  83fe1e           CMP SI,0x1e
1008:6e0b  7ceb             JL 0x1008:6df8
1008:6e0d  5e               POP SI
1008:6e0e  5f               POP DI
1008:6e0f  c9               LEAVE
1008:6e10  ca0400           RETF 0x4

; ==== FUN_1008_6e14 ====
1008:6e14  c8040000         ENTER 0x4,0x0
1008:6e18  56               PUSH SI
1008:6e19  8b7606           MOV SI,word ptr [BP + 0x6]
1008:6e1c  ff7608           PUSH word ptr [BP + 0x8]
1008:6e1f  56               PUSH SI
1008:6e20  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6e23  26c41c           LES BX,ES:[SI]
1008:6e26  26ff9fb000       CALLF [BX + 0xb0]
1008:6e2b  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6e2e  26c744580100     MOV word ptr ES:[SI + 0x58],0x1
1008:6e34  662bc0           SUB EAX,EAX
1008:6e37  662689846a04     MOV dword ptr ES:[SI + 0x46a],EAX
1008:6e3d  2689444e         MOV word ptr ES:[SI + 0x4e],AX
1008:6e41  a28202           MOV [0x282],AL
1008:6e44  26c7445a0100     MOV word ptr ES:[SI + 0x5a],0x1
1008:6e4a  26894420         MOV word ptr ES:[SI + 0x20],AX
1008:6e4e  2689845404       MOV word ptr ES:[SI + 0x454],AX
1008:6e53  263984f403       CMP word ptr ES:[SI + 0x3f4],AX
1008:6e58  740a             JZ 0x1008:6e64
1008:6e5a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6e5d  26c78450040100   MOV word ptr ES:[SI + 0x450],0x1
LAB_1008_6e64:
1008:6e64  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6e67  26894434         MOV word ptr ES:[SI + 0x34],AX
1008:6e6b  06               PUSH ES
1008:6e6c  56               PUSH SI
1008:6e6d  26c41c           LES BX,ES:[SI]
1008:6e70  895efc           MOV word ptr [BP + -0x4],BX
1008:6e73  8c46fe           MOV word ptr [BP + -0x2],ES
1008:6e76  26ff9f0401       CALLF [BX + 0x104]
1008:6e7b  ff7608           PUSH word ptr [BP + 0x8]
1008:6e7e  56               PUSH SI
1008:6e7f  c45efc           LES BX,[BP + -0x4]
1008:6e82  26ff5f10         CALLF [BX + 0x10]
1008:6e86  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6e89  26c78452040000   MOV word ptr ES:[SI + 0x452],0x0
1008:6e90  26ff7430         PUSH word ptr ES:[SI + 0x30]
1008:6e94  26ff7432         PUSH word ptr ES:[SI + 0x32]
1008:6e98  06               PUSH ES
1008:6e99  56               PUSH SI
1008:6e9a  c45efc           LES BX,[BP + -0x4]
1008:6e9d  26ff5f14         CALLF [BX + 0x14]
1008:6ea1  33c0             XOR AX,AX
1008:6ea3  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6ea6  2689444c         MOV word ptr ES:[SI + 0x4c],AX
1008:6eaa  2689444a         MOV word ptr ES:[SI + 0x4a],AX
1008:6eae  26894456         MOV word ptr ES:[SI + 0x56],AX
1008:6eb2  2639845c04       CMP word ptr ES:[SI + 0x45c],AX
1008:6eb7  742e             JZ 0x1008:6ee7
1008:6eb9  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6ebc  26ffb45c04       PUSH word ptr ES:[SI + 0x45c]
1008:6ec1  9a2800f012       CALLF 0x12f0:0028
1008:6ec6  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6ec9  26ffb45c04       PUSH word ptr ES:[SI + 0x45c]
1008:6ece  9a2000f012       CALLF 0x12f0:0020
1008:6ed3  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6ed6  26c7845c040000   MOV word ptr ES:[SI + 0x45c],0x0
1008:6edd  6626c7845e0400000000 MOV dword ptr ES:[SI + 0x45e],0x0
LAB_1008_6ee7:
1008:6ee7  8e4608           MOV ES,word ptr [BP + 0x8]
1008:6eea  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1008:6eef  9aac5d0810       CALLF 0x1008:5dac
1008:6ef4  5e               POP SI
1008:6ef5  c9               LEAVE
1008:6ef6  ca0400           RETF 0x4

; ==== FUN_1008_6efa ====
1008:6efa  c8040000         ENTER 0x4,0x0
1008:6efe  57               PUSH DI
1008:6eff  56               PUSH SI
1008:6f00  8e5e0c           MOV DS,word ptr [BP + 0xc]
1008:6f03  8b460a           MOV AX,word ptr [BP + 0xa]
1008:6f06  8bf8             MOV DI,AX
1008:6f08  8cd8             MOV AX,DS
1008:6f0a  8ec0             MOV ES,AX
1008:6f0c  b9ffff           MOV CX,0xffff
1008:6f0f  33c0             XOR AX,AX
1008:6f11  f2ae             SCASB.REPNE ES:DI
1008:6f13  f7d1             NOT CX
1008:6f15  49               DEC CX
1008:6f16  894efc           MOV word ptr [BP + -0x4],CX
1008:6f19  0bc9             OR CX,CX
1008:6f1b  7e58             JLE 0x1008:6f75
1008:6f1d  8bc1             MOV AX,CX
1008:6f1f  48               DEC AX
1008:6f20  b90300           MOV CX,0x3
1008:6f23  99               CWD
1008:6f24  f7f9             IDIV CX
1008:6f26  8bf0             MOV SI,AX
1008:6f28  8946fe           MOV word ptr [BP + -0x2],AX
1008:6f2b  0376fc           ADD SI,word ptr [BP + -0x4]
1008:6f2e  0bc0             OR AX,AX
1008:6f30  7443             JZ 0x1008:6f75
1008:6f32  83fe0a           CMP SI,0xa
1008:6f35  7d3e             JGE 0x1008:6f75
1008:6f37  8b5e0a           MOV BX,word ptr [BP + 0xa]
1008:6f3a  8828             MOV byte ptr [BX + SI],CH
1008:6f3c  4e               DEC SI
1008:6f3d  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:6f40  48               DEC AX
1008:6f41  8bf8             MOV DI,AX
1008:6f43  837efe00         CMP word ptr [BP + -0x2],0x0
1008:6f47  742c             JZ 0x1008:6f75
1008:6f49  8b4e0a           MOV CX,word ptr [BP + 0xa]
LAB_1008_6f4c:
1008:6f4c  8bd9             MOV BX,CX
1008:6f4e  8a01             MOV AL,byte ptr [BX + DI]
1008:6f50  8800             MOV byte ptr [BX + SI],AL
1008:6f52  4f               DEC DI
1008:6f53  8a01             MOV AL,byte ptr [BX + DI]
1008:6f55  4e               DEC SI
1008:6f56  8800             MOV byte ptr [BX + SI],AL
1008:6f58  4f               DEC DI
1008:6f59  8bdf             MOV BX,DI
1008:6f5b  03d9             ADD BX,CX
1008:6f5d  4e               DEC SI
1008:6f5e  8a07             MOV AL,byte ptr [BX]
1008:6f60  8bde             MOV BX,SI
1008:6f62  03d9             ADD BX,CX
1008:6f64  8807             MOV byte ptr [BX],AL
1008:6f66  4f               DEC DI
1008:6f67  4e               DEC SI
1008:6f68  8bde             MOV BX,SI
1008:6f6a  03d9             ADD BX,CX
1008:6f6c  c6072c           MOV byte ptr [BX],0x2c
1008:6f6f  4e               DEC SI
1008:6f70  ff4efe           DEC word ptr [BP + -0x2]
1008:6f73  75d7             JNZ 0x1008:6f4c
LAB_1008_6f75:
1008:6f75  16               PUSH SS
1008:6f76  1f               POP DS
1008:6f77  5e               POP SI
1008:6f78  5f               POP DI
1008:6f79  c9               LEAVE
1008:6f7a  ca0800           RETF 0x8

; ==== FUN_1008_6f7e ====
1008:6f7e  c8020000         ENTER 0x2,0x0
1008:6f82  57               PUSH DI
1008:6f83  56               PUSH SI
1008:6f84  c54e0a           LDS CX,[BP + 0xa]
1008:6f87  33f6             XOR SI,SI
1008:6f89  8bfe             MOV DI,SI
LAB_1008_6f8b:
1008:6f8b  8bd9             MOV BX,CX
1008:6f8d  8a01             MOV AL,byte ptr [BX + DI]
1008:6f8f  8846ff           MOV byte ptr [BP + -0x1],AL
1008:6f92  47               INC DI
1008:6f93  3c2c             CMP AL,0x2c
1008:6f95  7403             JZ 0x1008:6f9a
1008:6f97  8800             MOV byte ptr [BX + SI],AL
1008:6f99  46               INC SI
LAB_1008_6f9a:
1008:6f9a  807eff00         CMP byte ptr [BP + -0x1],0x0
1008:6f9e  75eb             JNZ 0x1008:6f8b
1008:6fa0  16               PUSH SS
1008:6fa1  1f               POP DS
1008:6fa2  5e               POP SI
1008:6fa3  5f               POP DI
1008:6fa4  c9               LEAVE
1008:6fa5  ca0800           RETF 0x8

; ==== game_ParseResultsTable ====
1008:6fa8  c80e0000         ENTER 0xe,0x0
1008:6fac  57               PUSH DI
1008:6fad  56               PUSH SI
1008:6fae  b80a00           MOV AX,0xa
1008:6fb1  8946f4           MOV word ptr [BP + -0xc],AX
1008:6fb4  8946fa           MOV word ptr [BP + -0x6],AX
1008:6fb7  c746f60900       MOV word ptr [BP + -0xa],0x9
1008:6fbc  c746fe4024       MOV word ptr [BP + -0x2],0x2440
1008:6fc1  c746fc9823       MOV word ptr [BP + -0x4],0x2398
LAB_1008_6fc6:
1008:6fc6  8b5efc           MOV BX,word ptr [BP + -0x4]
1008:6fc9  8cda             MOV DX,DS
1008:6fcb  8bfb             MOV DI,BX
1008:6fcd  8ec2             MOV ES,DX
1008:6fcf  1e               PUSH DS
1008:6fd0  c5760e           LDS SI,[BP + 0xe]
1008:6fd3  b9ffff           MOV CX,0xffff
1008:6fd6  33c0             XOR AX,AX
1008:6fd8  f2ae             SCASB.REPNE ES:DI
1008:6fda  f7d1             NOT CX
1008:6fdc  2bf9             SUB DI,CX
1008:6fde  f3a6             CMPSB.REPE ES:DI,SI
1008:6fe0  7405             JZ 0x1008:6fe7
1008:6fe2  1bc0             SBB AX,AX
1008:6fe4  1dffff           SBB AX,0xffff
LAB_1008_6fe7:
1008:6fe7  1f               POP DS
1008:6fe8  0bc0             OR AX,AX
1008:6fea  7506             JNZ 0x1008:6ff2
1008:6fec  8b46f6           MOV AX,word ptr [BP + -0xa]
1008:6fef  8946fa           MOV word ptr [BP + -0x6],AX
LAB_1008_6ff2:
1008:6ff2  668b460a         MOV EAX,dword ptr [BP + 0xa]
1008:6ff6  8b5efe           MOV BX,word ptr [BP + -0x2]
1008:6ff9  663907           CMP dword ptr [BX],EAX
1008:6ffc  7f06             JG 0x1008:7004
1008:6ffe  8b46f6           MOV AX,word ptr [BP + -0xa]
1008:7001  8946f4           MOV word ptr [BP + -0xc],AX
LAB_1008_7004:
1008:7004  836efe04         SUB word ptr [BP + -0x2],0x4
1008:7008  ff4ef6           DEC word ptr [BP + -0xa]
1008:700b  836efc20         SUB word ptr [BP + -0x4],0x20
1008:700f  817efc7822       CMP word ptr [BP + -0x4],0x2278
1008:7014  73b0             JNC 0x1008:6fc6
1008:7016  8b7ef4           MOV DI,word ptr [BP + -0xc]
1008:7019  83ff0a           CMP DI,0xa
1008:701c  0f8d6801         JGE 0x1008:7188
1008:7020  8b56fa           MOV DX,word ptr [BP + -0x6]
1008:7023  3bfa             CMP DI,DX
1008:7025  7541             JNZ 0x1008:7068
1008:7027  8b7606           MOV SI,word ptr [BP + 0x6]
1008:702a  6a0a             PUSH 0xa
1008:702c  8bc7             MOV AX,DI
1008:702e  c1e002           SHL AX,0x2
1008:7031  03c7             ADD AX,DI
1008:7033  03c0             ADD AX,AX
1008:7035  05b823           ADD AX,0x23b8
1008:7038  1e               PUSH DS
1008:7039  50               PUSH AX
1008:703a  66ff760a         PUSH dword ptr [BP + 0xa]
1008:703e  8946f2           MOV word ptr [BP + -0xe],AX
1008:7041  9a70800010       CALLF 0x1000:8070
1008:7046  83c40a           ADD SP,0xa
1008:7049  1e               PUSH DS
1008:704a  ff76f2           PUSH word ptr [BP + -0xe]
1008:704d  8b4608           MOV AX,word ptr [BP + 0x8]
1008:7050  50               PUSH AX
1008:7051  56               PUSH SI
1008:7052  8ec0             MOV ES,AX
1008:7054  26c41c           LES BX,ES:[SI]
1008:7057  26ff9fbc00       CALLF [BX + 0xbc]
1008:705c  8b460a           MOV AX,word ptr [BP + 0xa]
1008:705f  8b560c           MOV DX,word ptr [BP + 0xc]
1008:7062  8bdf             MOV BX,DI
1008:7064  e91601           JMP 0x1008:717d
LAB_1008_7068:
1008:7068  3bfa             CMP DI,DX
1008:706a  0f8d1a01         JGE 0x1008:7188
1008:706e  8bda             MOV BX,DX
1008:7070  4b               DEC BX
1008:7071  83fb08           CMP BX,0x8
1008:7074  7e03             JLE 0x1008:7079
1008:7076  bb0800           MOV BX,0x8
LAB_1008_7079:
1008:7079  3bfb             CMP DI,BX
1008:707b  0f8f9b00         JG 0x1008:711a
1008:707f  8bc3             MOV AX,BX
1008:7081  c1e002           SHL AX,0x2
1008:7084  052024           ADD AX,0x2420
1008:7087  8946fe           MOV word ptr [BP + -0x2],AX
1008:708a  8bc3             MOV AX,BX
1008:708c  c1e002           SHL AX,0x2
1008:708f  03c3             ADD AX,BX
1008:7091  03c0             ADD AX,AX
1008:7093  05c223           ADD AX,0x23c2
1008:7096  8946fc           MOV word ptr [BP + -0x4],AX
1008:7099  8bc3             MOV AX,BX
1008:709b  c1e005           SHL AX,0x5
1008:709e  059822           ADD AX,0x2298
1008:70a1  8946fa           MOV word ptr [BP + -0x6],AX
1008:70a4  8bc3             MOV AX,BX
1008:70a6  2bc7             SUB AX,DI
1008:70a8  40               INC AX
1008:70a9  8946f8           MOV word ptr [BP + -0x8],AX
1008:70ac  895ef6           MOV word ptr [BP + -0xa],BX
LAB_1008_70af:
1008:70af  8b5efa           MOV BX,word ptr [BP + -0x6]
1008:70b2  8d77e0           LEA SI,[BX + -0x20]
1008:70b5  8cd9             MOV CX,DS
1008:70b7  8cda             MOV DX,DS
1008:70b9  1e               PUSH DS
1008:70ba  8bfe             MOV DI,SI
1008:70bc  8bf3             MOV SI,BX
1008:70be  8ec1             MOV ES,CX
1008:70c0  b9ffff           MOV CX,0xffff
1008:70c3  33c0             XOR AX,AX
1008:70c5  f2ae             SCASB.REPNE ES:DI
1008:70c7  f7d1             NOT CX
1008:70c9  2bf9             SUB DI,CX
1008:70cb  87fe             XCHG SI,DI
1008:70cd  1e               PUSH DS
1008:70ce  06               PUSH ES
1008:70cf  1f               POP DS
1008:70d0  07               POP ES
1008:70d1  d1e9             SHR CX,0x1
1008:70d3  f3a5             MOVSW.REP ES:DI,SI
1008:70d5  13c9             ADC CX,CX
1008:70d7  f3a4             MOVSB.REP ES:DI,SI
1008:70d9  1f               POP DS
1008:70da  8b76fc           MOV SI,word ptr [BP + -0x4]
1008:70dd  8bde             MOV BX,SI
1008:70df  83ee0a           SUB SI,0xa
1008:70e2  1e               PUSH DS
1008:70e3  8bfe             MOV DI,SI
1008:70e5  8bf3             MOV SI,BX
1008:70e7  8ec2             MOV ES,DX
1008:70e9  8eda             MOV DS,DX
1008:70eb  b9ffff           MOV CX,0xffff
1008:70ee  f2ae             SCASB.REPNE ES:DI
1008:70f0  f7d1             NOT CX
1008:70f2  2bf9             SUB DI,CX
1008:70f4  87fe             XCHG SI,DI
1008:70f6  d1e9             SHR CX,0x1
1008:70f8  f3a5             MOVSW.REP ES:DI,SI
1008:70fa  13c9             ADC CX,CX
1008:70fc  f3a4             MOVSB.REP ES:DI,SI
1008:70fe  1f               POP DS
1008:70ff  8b5efe           MOV BX,word ptr [BP + -0x2]
1008:7102  668b47fc         MOV EAX,dword ptr [BX + -0x4]
1008:7106  668907           MOV dword ptr [BX],EAX
1008:7109  836efe04         SUB word ptr [BP + -0x2],0x4
1008:710d  836efc0a         SUB word ptr [BP + -0x4],0xa
1008:7111  836efa20         SUB word ptr [BP + -0x6],0x20
1008:7115  ff4ef8           DEC word ptr [BP + -0x8]
1008:7118  7595             JNZ 0x1008:70af
LAB_1008_711a:
1008:711a  8b5ef4           MOV BX,word ptr [BP + -0xc]
1008:711d  c1e305           SHL BX,0x5
1008:7120  81c37822         ADD BX,0x2278
1008:7124  1e               PUSH DS
1008:7125  8bf3             MOV SI,BX
1008:7127  c47e0e           LES DI,[BP + 0xe]
1008:712a  b9ffff           MOV CX,0xffff
1008:712d  33c0             XOR AX,AX
1008:712f  f2ae             SCASB.REPNE ES:DI
1008:7131  f7d1             NOT CX
1008:7133  2bf9             SUB DI,CX
1008:7135  87fe             XCHG SI,DI
1008:7137  1e               PUSH DS
1008:7138  06               PUSH ES
1008:7139  1f               POP DS
1008:713a  07               POP ES
1008:713b  d1e9             SHR CX,0x1
1008:713d  f3a5             MOVSW.REP ES:DI,SI
1008:713f  13c9             ADC CX,CX
1008:7141  f3a4             MOVSB.REP ES:DI,SI
1008:7143  1f               POP DS
1008:7144  6a0a             PUSH 0xa
1008:7146  8b46f4           MOV AX,word ptr [BP + -0xc]
1008:7149  8bc8             MOV CX,AX
1008:714b  c1e002           SHL AX,0x2
1008:714e  03c1             ADD AX,CX
1008:7150  03c0             ADD AX,AX
1008:7152  05b823           ADD AX,0x23b8
1008:7155  1e               PUSH DS
1008:7156  50               PUSH AX
1008:7157  66ff760a         PUSH dword ptr [BP + 0xa]
1008:715b  8bf0             MOV SI,AX
1008:715d  9a70800010       CALLF 0x1000:8070
1008:7162  83c40a           ADD SP,0xa
1008:7165  1e               PUSH DS
1008:7166  56               PUSH SI
1008:7167  c45e06           LES BX,[BP + 0x6]
1008:716a  06               PUSH ES
1008:716b  53               PUSH BX
1008:716c  26c41f           LES BX,ES:[BX]
1008:716f  26ff9fbc00       CALLF [BX + 0xbc]
1008:7174  8b460a           MOV AX,word ptr [BP + 0xa]
1008:7177  8b560c           MOV DX,word ptr [BP + 0xc]
1008:717a  8b5ef4           MOV BX,word ptr [BP + -0xc]
LAB_1008_717d:
1008:717d  c1e302           SHL BX,0x2
1008:7180  89871c24         MOV word ptr [BX + 0x241c],AX
1008:7184  89971e24         MOV word ptr [BX + 0x241e],DX
LAB_1008_7188:
1008:7188  5e               POP SI
1008:7189  5f               POP DI
1008:718a  c9               LEAVE
1008:718b  ca0c00           RETF 0xc

; ==== FUN_1008_718e ====
1008:718e  c88e0000         ENTER 0x8e,0x0
1008:7192  57               PUSH DI
1008:7193  56               PUSH SI
1008:7194  b80810           MOV AX,0x1008
1008:7197  1e               PUSH DS
1008:7198  8dbe72ff         LEA DI,[BP + 0xff72]
1008:719c  be0436           MOV SI,0x3604
1008:719f  16               PUSH SS
1008:71a0  07               POP ES
1008:71a1  8ed8             MOV DS,AX
1008:71a3  a4               MOVSB ES:DI,SI
1008:71a4  1f               POP DS
1008:71a5  6633c0           XOR EAX,EAX
1008:71a8  66b918000000     MOV ECX,0x18
1008:71ae  8dbe73ff         LEA DI,[BP + 0xff73]
1008:71b2  f366ab           STOSD.REP ES:DI
1008:71b5  ab               STOSW ES:DI
1008:71b6  aa               STOSB ES:DI
1008:71b7  ba0810           MOV DX,0x1008
1008:71ba  1e               PUSH DS
1008:71bb  8d7ed6           LEA DI,[BP + -0x2a]
1008:71be  be0436           MOV SI,0x3604
1008:71c1  8eda             MOV DS,DX
1008:71c3  a4               MOVSB ES:DI,SI
1008:71c4  1f               POP DS
1008:71c5  b91100           MOV CX,0x11
1008:71c8  8d7ed7           LEA DI,[BP + -0x29]
1008:71cb  f3ab             STOSW.REP ES:DI
1008:71cd  bebc20           MOV SI,0x20bc
1008:71d0  c746fa1620       MOV word ptr [BP + -0x6],0x2016
1008:71d5  c746fe9820       MOV word ptr [BP + -0x2],0x2098
1008:71da  8b7efa           MOV DI,word ptr [BP + -0x6]
LAB_1008_71dd:
1008:71dd  8b5efe           MOV BX,word ptr [BP + -0x2]
1008:71e0  833f00           CMP word ptr [BX],0x0
1008:71e3  7412             JZ 0x1008:71f7
1008:71e5  1e               PUSH DS
1008:71e6  57               PUSH DI
1008:71e7  66ff34           PUSH dword ptr [SI]
1008:71ea  c45e06           LES BX,[BP + 0x6]
1008:71ed  06               PUSH ES
1008:71ee  53               PUSH BX
1008:71ef  26c41f           LES BX,ES:[BX]
1008:71f2  26ff9fc400       CALLF [BX + 0xc4]
LAB_1008_71f7:
1008:71f7  83c604           ADD SI,0x4
1008:71fa  83c720           ADD DI,0x20
1008:71fd  8346fe02         ADD word ptr [BP + -0x2],0x2
1008:7201  817efe9e20       CMP word ptr [BP + -0x2],0x209e
1008:7206  76d5             JBE 0x1008:71dd
1008:7208  33f6             XOR SI,SI
1008:720a  bfb823           MOV DI,0x23b8
1008:720d  c746fe7822       MOV word ptr [BP + -0x2],0x2278
LAB_1008_7212:
1008:7212  8d4401           LEA AX,[SI + 0x1]
1008:7215  50               PUSH AX
1008:7216  680810           PUSH 0x1008
1008:7219  684ac5           PUSH -0x3ab6
1008:721c  8d8e72ff         LEA CX,[BP + 0xff72]
1008:7220  16               PUSH SS
1008:7221  51               PUSH CX
1008:7222  9ac401f012       CALLF 0x12f0:01c4
1008:7227  83c40a           ADD SP,0xa
1008:722a  680810           PUSH 0x1008
1008:722d  683cc4           PUSH -0x3bc4
1008:7230  8d8672ff         LEA AX,[BP + 0xff72]
1008:7234  16               PUSH SS
1008:7235  50               PUSH AX
1008:7236  1e               PUSH DS
1008:7237  ff76fe           PUSH word ptr [BP + -0x2]
1008:723a  680810           PUSH 0x1008
1008:723d  68e038           PUSH 0x38e0
1008:7240  9a7400f012       CALLF 0x12f0:0074
1008:7245  8d4401           LEA AX,[SI + 0x1]
1008:7248  50               PUSH AX
1008:7249  680810           PUSH 0x1008
1008:724c  6852c5           PUSH -0x3aae
1008:724f  8d8e72ff         LEA CX,[BP + 0xff72]
1008:7253  16               PUSH SS
1008:7254  51               PUSH CX
1008:7255  9ac401f012       CALLF 0x12f0:01c4
1008:725a  83c40a           ADD SP,0xa
1008:725d  680810           PUSH 0x1008
1008:7260  683cc4           PUSH -0x3bc4
1008:7263  8d8672ff         LEA AX,[BP + 0xff72]
1008:7267  16               PUSH SS
1008:7268  50               PUSH AX
1008:7269  1e               PUSH DS
1008:726a  57               PUSH DI
1008:726b  680810           PUSH 0x1008
1008:726e  68e038           PUSH 0x38e0
1008:7271  9a7400f012       CALLF 0x12f0:0074
1008:7276  83c70a           ADD DI,0xa
1008:7279  8d4401           LEA AX,[SI + 0x1]
1008:727c  8bf0             MOV SI,AX
1008:727e  8346fe20         ADD word ptr [BP + -0x2],0x20
1008:7282  817efeb823       CMP word ptr [BP + -0x2],0x23b8
1008:7287  7289             JC 0x1008:7212
1008:7289  5e               POP SI
1008:728a  5f               POP DI
1008:728b  c9               LEAVE
1008:728c  ca0400           RETF 0x4

; ==== FUN_1008_7290 ====
1008:7290  c8040000         ENTER 0x4,0x0
1008:7294  57               PUSH DI
1008:7295  56               PUSH SI
1008:7296  8b7e0a           MOV DI,word ptr [BP + 0xa]
1008:7299  8b7606           MOV SI,word ptr [BP + 0x6]
1008:729c  8b4e08           MOV CX,word ptr [BP + 0x8]
1008:729f  8976fc           MOV word ptr [BP + -0x4],SI
1008:72a2  894efe           MOV word ptr [BP + -0x2],CX
1008:72a5  81c68401         ADD SI,0x184
1008:72a9  51               PUSH CX
1008:72aa  56               PUSH SI
1008:72ab  6a02             PUSH 0x2
1008:72ad  8b460c           MOV AX,word ptr [BP + 0xc]
1008:72b0  50               PUSH AX
1008:72b1  57               PUSH DI
1008:72b2  8bf0             MOV SI,AX
1008:72b4  9a461a0010       CALLF 0x1000:1a46
1008:72b9  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1008:72bd  058801           ADD AX,0x188
1008:72c0  6650             PUSH EAX
1008:72c2  6a02             PUSH 0x2
1008:72c4  56               PUSH SI
1008:72c5  57               PUSH DI
1008:72c6  9a461a0010       CALLF 0x1000:1a46
1008:72cb  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1008:72cf  058601           ADD AX,0x186
1008:72d2  6650             PUSH EAX
1008:72d4  6a02             PUSH 0x2
1008:72d6  56               PUSH SI
1008:72d7  57               PUSH DI
1008:72d8  9a461a0010       CALLF 0x1000:1a46
1008:72dd  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1008:72e1  05d603           ADD AX,0x3d6
1008:72e4  6650             PUSH EAX
1008:72e6  6a02             PUSH 0x2
1008:72e8  56               PUSH SI
1008:72e9  57               PUSH DI
1008:72ea  9a461a0010       CALLF 0x1000:1a46
1008:72ef  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1008:72f3  056a04           ADD AX,0x46a
1008:72f6  6650             PUSH EAX
1008:72f8  6a02             PUSH 0x2
1008:72fa  56               PUSH SI
1008:72fb  57               PUSH DI
1008:72fc  9a461a0010       CALLF 0x1000:1a46
1008:7301  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1008:7305  054e00           ADD AX,0x4e
1008:7308  6650             PUSH EAX
1008:730a  6a02             PUSH 0x2
1008:730c  56               PUSH SI
1008:730d  57               PUSH DI
1008:730e  9a461a0010       CALLF 0x1000:1a46
1008:7313  1e               PUSH DS
1008:7314  688202           PUSH 0x282
1008:7317  6a0f             PUSH 0xf
1008:7319  56               PUSH SI
1008:731a  57               PUSH DI
1008:731b  9a461a0010       CALLF 0x1000:1a46
1008:7320  c45efc           LES BX,[BP + -0x4]
1008:7323  06               PUSH ES
1008:7324  53               PUSH BX
1008:7325  26c41f           LES BX,ES:[BX]
1008:7328  26ff9fc800       CALLF [BX + 0xc8]
1008:732d  5e               POP SI
1008:732e  5f               POP DI
1008:732f  c9               LEAVE
1008:7330  ca0800           RETF 0x8

; ==== FUN_1008_7334 ====
1008:7334  c80a0000         ENTER 0xa,0x0
1008:7338  57               PUSH DI
1008:7339  56               PUSH SI
1008:733a  8b7e0a           MOV DI,word ptr [BP + 0xa]
1008:733d  8b7606           MOV SI,word ptr [BP + 0x6]
1008:7340  33c0             XOR AX,AX
1008:7342  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7345  26894458         MOV word ptr ES:[SI + 0x58],AX
1008:7349  2689445a         MOV word ptr ES:[SI + 0x5a],AX
1008:734d  2689848001       MOV word ptr ES:[SI + 0x180],AX
1008:7352  2689847e01       MOV word ptr ES:[SI + 0x17e],AX
1008:7357  8d46fe           LEA AX,[BP + -0x2]
1008:735a  16               PUSH SS
1008:735b  50               PUSH AX
1008:735c  6a02             PUSH 0x2
1008:735e  8b4e0c           MOV CX,word ptr [BP + 0xc]
1008:7361  51               PUSH CX
1008:7362  57               PUSH DI
1008:7363  897efa           MOV word ptr [BP + -0x6],DI
1008:7366  894efc           MOV word ptr [BP + -0x4],CX
1008:7369  8cc7             MOV DI,ES
1008:736b  9a04180010       CALLF 0x1000:1804
1008:7370  8d46fe           LEA AX,[BP + -0x2]
1008:7373  16               PUSH SS
1008:7374  50               PUSH AX
1008:7375  6a02             PUSH 0x2
1008:7377  66ff76fa         PUSH dword ptr [BP + -0x6]
1008:737b  9a04180010       CALLF 0x1000:1804
1008:7380  ff76fe           PUSH word ptr [BP + -0x2]
1008:7383  57               PUSH DI
1008:7384  56               PUSH SI
1008:7385  8ec7             MOV ES,DI
1008:7387  26c41c           LES BX,ES:[SI]
1008:738a  895ef6           MOV word ptr [BP + -0xa],BX
1008:738d  8c46f8           MOV word ptr [BP + -0x8],ES
1008:7390  26ff5f44         CALLF [BX + 0x44]
1008:7394  8d46fe           LEA AX,[BP + -0x2]
1008:7397  16               PUSH SS
1008:7398  50               PUSH AX
1008:7399  6a02             PUSH 0x2
1008:739b  66ff76fa         PUSH dword ptr [BP + -0x6]
1008:739f  9a04180010       CALLF 0x1000:1804
1008:73a4  8d46fe           LEA AX,[BP + -0x2]
1008:73a7  16               PUSH SS
1008:73a8  50               PUSH AX
1008:73a9  6a02             PUSH 0x2
1008:73ab  66ff76fa         PUSH dword ptr [BP + -0x6]
1008:73af  9a04180010       CALLF 0x1000:1804
1008:73b4  8d846a04         LEA AX,[SI + 0x46a]
1008:73b8  57               PUSH DI
1008:73b9  50               PUSH AX
1008:73ba  6a02             PUSH 0x2
1008:73bc  66ff76fa         PUSH dword ptr [BP + -0x6]
1008:73c0  9a04180010       CALLF 0x1000:1804
1008:73c5  8d444e           LEA AX,[SI + 0x4e]
1008:73c8  57               PUSH DI
1008:73c9  50               PUSH AX
1008:73ca  6a02             PUSH 0x2
1008:73cc  66ff76fa         PUSH dword ptr [BP + -0x6]
1008:73d0  9a04180010       CALLF 0x1000:1804
1008:73d5  1e               PUSH DS
1008:73d6  688202           PUSH 0x282
1008:73d9  6a0f             PUSH 0xf
1008:73db  66ff76fa         PUSH dword ptr [BP + -0x6]
1008:73df  9a04180010       CALLF 0x1000:1804
1008:73e4  6a01             PUSH 0x1
1008:73e6  57               PUSH DI
1008:73e7  56               PUSH SI
1008:73e8  c45ef6           LES BX,[BP + -0xa]
1008:73eb  26ff5f34         CALLF [BX + 0x34]
1008:73ef  57               PUSH DI
1008:73f0  56               PUSH SI
1008:73f1  c45ef6           LES BX,[BP + -0xa]
1008:73f4  26ff9f0801       CALLF [BX + 0x108]
1008:73f9  5e               POP SI
1008:73fa  5f               POP DI
1008:73fb  c9               LEAVE
1008:73fc  ca0800           RETF 0x8

; ==== FUN_1008_7408 ====
1008:7408  c8060000         ENTER 0x6,0x0
1008:740c  57               PUSH DI
1008:740d  56               PUSH SI
1008:740e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7411  8b5e06           MOV BX,word ptr [BP + 0x6]
1008:7414  2683bf8e0100     CMP word ptr ES:[BX + 0x18e],0x0
1008:741a  0f840401         JZ 0x1008:7522
1008:741e  268bbf8e01       MOV DI,word ptr ES:[BX + 0x18e]
1008:7423  268b9f8e01       MOV BX,word ptr ES:[BX + 0x18e]
1008:7428  03db             ADD BX,BX
1008:742a  8b4e0a           MOV CX,word ptr [BP + 0xa]
1008:742d  8bb79620         MOV SI,word ptr [BX + 0x2096]
1008:7431  8bc1             MOV AX,CX
1008:7433  2d0800           SUB AX,0x8
1008:7436  0f849800         JZ 0x1008:74d2
1008:743a  48               DEC AX
1008:743b  0f84a100         JZ 0x1008:74e0
1008:743f  2d0400           SUB AX,0x4
1008:7442  0f849a00         JZ 0x1008:74e0
1008:7446  884eff           MOV byte ptr [BP + -0x1],CL
1008:7449  80f920           CMP CL,0x20
1008:744c  0f8caa00         JL 0x1008:74fa
1008:7450  80f97f           CMP CL,0x7f
1008:7453  0f8da300         JGE 0x1008:74fa
1008:7457  83fe1f           CMP SI,0x1f
1008:745a  0f8d9c00         JGE 0x1008:74fa
1008:745e  0bf6             OR SI,SI
1008:7460  7f07             JG 0x1008:7469
1008:7462  80f920           CMP CL,0x20
1008:7465  0f8e9100         JLE 0x1008:74fa
LAB_1008_7469:
1008:7469  83fe01           CMP SI,0x1
1008:746c  7c0c             JL 0x1008:747a
1008:746e  8bdf             MOV BX,DI
1008:7470  c1e305           SHL BX,0x5
1008:7473  80b8f51f20       CMP byte ptr [BX + SI + 0x1ff5],0x20
1008:7478  7510             JNZ 0x1008:748a
LAB_1008_747a:
1008:747a  8a46ff           MOV AL,byte ptr [BP + -0x1]
1008:747d  98               CBW
1008:747e  50               PUSH AX
1008:747f  9a66070010       CALLF 0x1000:0766
1008:7484  83c402           ADD SP,0x2
1008:7487  8846ff           MOV byte ptr [BP + -0x1],AL
LAB_1008_748a:
1008:748a  8bdf             MOV BX,DI
1008:748c  c1e305           SHL BX,0x5
1008:748f  8a46ff           MOV AL,byte ptr [BP + -0x1]
1008:7492  8880f61f         MOV byte ptr [BX + SI + 0x1ff6],AL
1008:7496  8bc3             MOV AX,BX
1008:7498  8bdf             MOV BX,DI
1008:749a  03df             ADD BX,DI
1008:749c  81c39620         ADD BX,0x2096
1008:74a0  895efa           MOV word ptr [BP + -0x6],BX
1008:74a3  46               INC SI
1008:74a4  8937             MOV word ptr [BX],SI
1008:74a6  8bd8             MOV BX,AX
1008:74a8  c680f61f00       MOV byte ptr [BX + SI + 0x1ff6],0x0
1008:74ad  05f61f           ADD AX,0x1ff6
1008:74b0  1e               PUSH DS
1008:74b1  50               PUSH AX
1008:74b2  6a01             PUSH 0x1
1008:74b4  c45e06           LES BX,[BP + 0x6]
1008:74b7  26c45f04         LES BX,ES:[BX + 0x4]
1008:74bb  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:74c0  9a54e51810       CALLF 0x1018:e554
1008:74c5  3d8c00           CMP AX,0x8c
1008:74c8  7e30             JLE 0x1008:74fa
1008:74ca  8b5efa           MOV BX,word ptr [BP + -0x6]
1008:74cd  4e               DEC SI
1008:74ce  8937             MOV word ptr [BX],SI
1008:74d0  eb28             JMP 0x1008:74fa
LAB_1008_74d2:
1008:74d2  0bf6             OR SI,SI
1008:74d4  7e24             JLE 0x1008:74fa
1008:74d6  8bdf             MOV BX,DI
1008:74d8  4e               DEC SI
1008:74d9  89b19620         MOV word ptr [BX + DI + 0x2096],SI
1008:74dd  eb1b             JMP 0x1008:74fa
LAB_1008_74e0:
1008:74e0  83ff04           CMP DI,0x4
1008:74e3  7d07             JGE 0x1008:74ec
1008:74e5  8d4501           LEA AX,[DI + 0x1]
1008:74e8  50               PUSH AX
1008:74e9  eb03             JMP 0x1008:74ee
LAB_1008_74ec:
1008:74ec  6a01             PUSH 0x1
LAB_1008_74ee:
1008:74ee  06               PUSH ES
1008:74ef  8b5e06           MOV BX,word ptr [BP + 0x6]
1008:74f2  53               PUSH BX
1008:74f3  26c41f           LES BX,ES:[BX]
1008:74f6  26ff5f40         CALLF [BX + 0x40]
LAB_1008_74fa:
1008:74fa  83fe1f           CMP SI,0x1f
1008:74fd  0f8d9600         JGE 0x1008:7597
1008:7501  c1e705           SHL DI,0x5
1008:7504  03fe             ADD DI,SI
1008:7506  c685f61f5f       MOV byte ptr [DI + 0x1ff6],0x5f
1008:750b  c685f71f00       MOV byte ptr [DI + 0x1ff7],0x0
1008:7510  c706b4200100     MOV word ptr [0x20b4],0x1
1008:7516  c706b6200600     MOV word ptr [0x20b6],0x6
1008:751c  5e               POP SI
1008:751d  5f               POP DI
1008:751e  c9               LEAVE
1008:751f  ca0600           RETF 0x6
LAB_1008_7522:
1008:7522  833e8a0500       CMP word ptr [0x58a],0x0
1008:7527  746e             JZ 0x1008:7597
1008:7529  807e0a20         CMP byte ptr [BP + 0xa],0x20
1008:752d  7568             JNZ 0x1008:7597
1008:752f  9af00a0010       CALLF 0x1000:0af0
1008:7534  80e47f           AND AH,0x7f
1008:7537  99               CWD
1008:7538  ff368a05         PUSH word ptr [0x58a]
1008:753c  8bc8             MOV CX,AX
1008:753e  8bda             MOV BX,DX
1008:7540  03c0             ADD AX,AX
1008:7542  13d2             ADC DX,DX
1008:7544  03c1             ADD AX,CX
1008:7546  13d3             ADC DX,BX
1008:7548  03c0             ADD AX,AX
1008:754a  13d2             ADC DX,DX
1008:754c  03c0             ADD AX,AX
1008:754e  13d2             ADC DX,DX
1008:7550  03c1             ADD AX,CX
1008:7552  13d3             ADC DX,BX
1008:7554  8ac4             MOV AL,AH
1008:7556  8ae2             MOV AH,DL
1008:7558  8ad6             MOV DL,DH
1008:755a  02f6             ADD DH,DH
1008:755c  1af6             SBB DH,DH
1008:755e  d1fa             SAR DX,0x1
1008:7560  d1d8             RCR AX,0x1
1008:7562  d1fa             SAR DX,0x1
1008:7564  d1d8             RCR AX,0x1
1008:7566  d1fa             SAR DX,0x1
1008:7568  d1d8             RCR AX,0x1
1008:756a  d1fa             SAR DX,0x1
1008:756c  d1d8             RCR AX,0x1
1008:756e  d1fa             SAR DX,0x1
1008:7570  d1d8             RCR AX,0x1
1008:7572  d1fa             SAR DX,0x1
1008:7574  d1d8             RCR AX,0x1
1008:7576  d1fa             SAR DX,0x1
1008:7578  d1d8             RCR AX,0x1
1008:757a  050200           ADD AX,0x2
1008:757d  50               PUSH AX
1008:757e  6a00             PUSH 0x0
1008:7580  c45e06           LES BX,[BP + 0x6]
1008:7583  26c45f04         LES BX,ES:[BX + 0x4]
1008:7587  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:758c  9a645b1810       CALLF 0x1018:5b64
1008:7591  c7065e041e00     MOV word ptr [0x45e],0x1e
LAB_1008_7597:
1008:7597  5e               POP SI
1008:7598  5f               POP DI
1008:7599  c9               LEAVE
1008:759a  ca0600           RETF 0x6

; ==== FUN_1008_75a2 ====
1008:75a2  c8640000         ENTER 0x64,0x0
1008:75a6  57               PUSH DI
1008:75a7  56               PUSH SI
1008:75a8  b80810           MOV AX,0x1008
1008:75ab  1e               PUSH DS
1008:75ac  8d7e9c           LEA DI,[BP + -0x64]
1008:75af  be0436           MOV SI,0x3604
1008:75b2  16               PUSH SS
1008:75b3  07               POP ES
1008:75b4  8ed8             MOV DS,AX
1008:75b6  a4               MOVSB ES:DI,SI
1008:75b7  1f               POP DS
1008:75b8  6633c0           XOR EAX,EAX
1008:75bb  66b918000000     MOV ECX,0x18
1008:75c1  8d7e9d           LEA DI,[BP + -0x63]
1008:75c4  f366ab           STOSD.REP ES:DI
1008:75c7  ab               STOSW ES:DI
1008:75c8  aa               STOSB ES:DI
1008:75c9  3639068c05       CMP word ptr SS:[0x58c],AX
1008:75ce  7552             JNZ 0x1008:7622
1008:75d0  8e4608           MOV ES,word ptr [BP + 0x8]
1008:75d3  8b5e06           MOV BX,word ptr [BP + 0x6]
1008:75d6  26394726         CMP word ptr ES:[BX + 0x26],AX
1008:75da  7406             JZ 0x1008:75e2
1008:75dc  2639470c         CMP word ptr ES:[BX + 0xc],AX
1008:75e0  7540             JNZ 0x1008:7622
LAB_1008_75e2:
1008:75e2  16               PUSH SS
1008:75e3  1f               POP DS
1008:75e4  c7068c050100     MOV word ptr [0x58c],0x1
1008:75ea  2689475a         MOV word ptr ES:[BX + 0x5a],AX
1008:75ee  268b4708         MOV AX,word ptr ES:[BX + 0x8]
1008:75f2  29460c           SUB word ptr [BP + 0xc],AX
1008:75f5  268b470a         MOV AX,word ptr ES:[BX + 0xa]
1008:75f9  29460a           SUB word ptr [BP + 0xa],AX
1008:75fc  06               PUSH ES
1008:75fd  53               PUSH BX
1008:75fe  26c41f           LES BX,ES:[BX]
1008:7601  26ff9fe000       CALLF [BX + 0xe0]
1008:7606  c45e06           LES BX,[BP + 0x6]
1008:7609  26837f3400       CMP word ptr ES:[BX + 0x34],0x0
1008:760e  741a             JZ 0x1008:762a
1008:7610  26c747340000     MOV word ptr ES:[BX + 0x34],0x0
1008:7616  06               PUSH ES
1008:7617  53               PUSH BX
1008:7618  26c41f           LES BX,ES:[BX]
1008:761b  26ff9f0401       CALLF [BX + 0x104]
1008:7620  eb20             JMP 0x1008:7642
LAB_1008_7622:
1008:7622  16               PUSH SS
1008:7623  1f               POP DS
1008:7624  5e               POP SI
1008:7625  5f               POP DI
1008:7626  c9               LEAVE
1008:7627  ca0800           RETF 0x8
LAB_1008_762a:
1008:762a  26837f5400       CMP word ptr ES:[BX + 0x54],0x0
1008:762f  7421             JZ 0x1008:7652
1008:7631  33c0             XOR AX,AX
1008:7633  26894754         MOV word ptr ES:[BX + 0x54],AX
1008:7637  50               PUSH AX
1008:7638  06               PUSH ES
1008:7639  53               PUSH BX
1008:763a  26c41f           LES BX,ES:[BX]
1008:763d  26ff9f0c01       CALLF [BX + 0x10c]
LAB_1008_7642:
1008:7642  c45e06           LES BX,[BP + 0x6]
1008:7645  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:764a  9aac5d0810       CALLF 0x1008:5dac
1008:764f  eb41             JMP 0x1008:7692
LAB_1008_7652:
1008:7652  26837f5200       CMP word ptr ES:[BX + 0x52],0x0
1008:7657  7415             JZ 0x1008:766e
1008:7659  26ff7714         PUSH word ptr ES:[BX + 0x14]
1008:765d  666800000104     PUSH 0x4010000
1008:7663  666a00           PUSH 0x0
1008:7666  9a9001f012       CALLF 0x12f0:0190
1008:766b  eb25             JMP 0x1008:7692
LAB_1008_766e:
1008:766e  66ff760a         PUSH dword ptr [BP + 0xa]
1008:7672  06               PUSH ES
1008:7673  53               PUSH BX
1008:7674  26c41f           LES BX,ES:[BX]
1008:7677  8bf3             MOV SI,BX
1008:7679  8cc7             MOV DI,ES
1008:767b  26ff5f3c         CALLF [BX + 0x3c]
1008:767f  c45e06           LES BX,[BP + 0x6]
1008:7682  26ff7730         PUSH word ptr ES:[BX + 0x30]
1008:7686  26ff7732         PUSH word ptr ES:[BX + 0x32]
1008:768a  06               PUSH ES
1008:768b  53               PUSH BX
1008:768c  8ec7             MOV ES,DI
1008:768e  26ff5c14         CALLF [SI + 0x14]
LAB_1008_7692:
1008:7692  c7068c050000     MOV word ptr [0x58c],0x0
1008:7698  5e               POP SI
1008:7699  5f               POP DI
1008:769a  c9               LEAVE
1008:769b  ca0800           RETF 0x8

; ==== game_ResetCursorFlag ====
1008:769e  55               PUSH BP
1008:769f  8bec             MOV BP,SP
1008:76a1  c45e06           LES BX,[BP + 0x6]
1008:76a4  26837f5800       CMP word ptr ES:[BX + 0x58],0x0
1008:76a9  7507             JNZ 0x1008:76b2
1008:76ab  26c78750040000   MOV word ptr ES:[BX + 0x450],0x0
LAB_1008_76b2:
1008:76b2  c9               LEAVE
1008:76b3  ca0400           RETF 0x4

; ==== game_TryIdle ====
1008:76b6  55               PUSH BP
1008:76b7  8bec             MOV BP,SP
1008:76b9  56               PUSH SI
1008:76ba  c47606           LES SI,[BP + 0x6]
1008:76bd  26837c2600       CMP word ptr ES:[SI + 0x26],0x0
1008:76c2  7420             JZ 0x1008:76e4
1008:76c4  26837c5800       CMP word ptr ES:[SI + 0x58],0x0
1008:76c9  7519             JNZ 0x1008:76e4
1008:76cb  26837c0c00       CMP word ptr ES:[SI + 0xc],0x0
1008:76d0  7512             JNZ 0x1008:76e4
1008:76d2  06               PUSH ES
1008:76d3  56               PUSH SI
1008:76d4  26c41c           LES BX,ES:[SI]
1008:76d7  26ff9fb000       CALLF [BX + 0xb0]
1008:76dc  b80100           MOV AX,0x1
1008:76df  5e               POP SI
1008:76e0  c9               LEAVE
1008:76e1  ca0400           RETF 0x4
LAB_1008_76e4:
1008:76e4  33c0             XOR AX,AX
1008:76e6  5e               POP SI
1008:76e7  c9               LEAVE
1008:76e8  ca0400           RETF 0x4

; ==== FUN_1008_76f0 ====
1008:76f0  55               PUSH BP
1008:76f1  8bec             MOV BP,SP
1008:76f3  57               PUSH DI
1008:76f4  56               PUSH SI
1008:76f5  c45e06           LES BX,[BP + 0x6]
1008:76f8  26837f3400       CMP word ptr ES:[BX + 0x34],0x0
1008:76fd  741e             JZ 0x1008:771d
1008:76ff  26c747340000     MOV word ptr ES:[BX + 0x34],0x0
1008:7705  06               PUSH ES
1008:7706  53               PUSH BX
1008:7707  26c41f           LES BX,ES:[BX]
1008:770a  8bf3             MOV SI,BX
1008:770c  8cc7             MOV DI,ES
1008:770e  26ff9f0401       CALLF [BX + 0x104]
1008:7713  66ff7606         PUSH dword ptr [BP + 0x6]
1008:7717  8ec7             MOV ES,DI
1008:7719  26ff5c10         CALLF [SI + 0x10]
LAB_1008_771d:
1008:771d  c45e06           LES BX,[BP + 0x6]
1008:7720  26837f5400       CMP word ptr ES:[BX + 0x54],0x0
1008:7725  741e             JZ 0x1008:7745
1008:7727  26c747540000     MOV word ptr ES:[BX + 0x54],0x0
1008:772d  06               PUSH ES
1008:772e  53               PUSH BX
1008:772f  26c41f           LES BX,ES:[BX]
1008:7732  8bf3             MOV SI,BX
1008:7734  8cc7             MOV DI,ES
1008:7736  26ff9f0401       CALLF [BX + 0x104]
1008:773b  66ff7606         PUSH dword ptr [BP + 0x6]
1008:773f  8ec7             MOV ES,DI
1008:7741  26ff5c10         CALLF [SI + 0x10]
LAB_1008_7745:
1008:7745  c45e06           LES BX,[BP + 0x6]
1008:7748  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:774d  9a145e0810       CALLF 0x1008:5e14
1008:7752  6a03             PUSH 0x3
1008:7754  c45e06           LES BX,[BP + 0x6]
1008:7757  06               PUSH ES
1008:7758  53               PUSH BX
1008:7759  26c41f           LES BX,ES:[BX]
1008:775c  26ff5f24         CALLF [BX + 0x24]
1008:7760  c45e06           LES BX,[BP + 0x6]
1008:7763  26c45f04         LES BX,ES:[BX + 0x4]
1008:7767  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:776c  9a9ae81010       CALLF 0x1010:e89a
1008:7771  8b5e06           MOV BX,word ptr [BP + 0x6]
1008:7774  8b4e08           MOV CX,word ptr [BP + 0x8]
1008:7777  81c39604         ADD BX,0x496
1008:777b  1e               PUSH DS
1008:777c  51               PUSH CX
1008:777d  8bf8             MOV DI,AX
1008:777f  8bf3             MOV SI,BX
1008:7781  8ec2             MOV ES,DX
1008:7783  1f               POP DS
1008:7784  b9ffff           MOV CX,0xffff
1008:7787  33c0             XOR AX,AX
1008:7789  f2ae             SCASB.REPNE ES:DI
1008:778b  f7d1             NOT CX
1008:778d  2bf9             SUB DI,CX
1008:778f  87fe             XCHG SI,DI
1008:7791  1e               PUSH DS
1008:7792  52               PUSH DX
1008:7793  1f               POP DS
1008:7794  07               POP ES
1008:7795  d1e9             SHR CX,0x1
1008:7797  f3a5             MOVSW.REP ES:DI,SI
1008:7799  13c9             ADC CX,CX
1008:779b  f3a4             MOVSB.REP ES:DI,SI
1008:779d  1f               POP DS
1008:779e  680810           PUSH 0x1008
1008:77a1  685ac5           PUSH -0x3aa6
1008:77a4  c45e06           LES BX,[BP + 0x6]
1008:77a7  26c45f04         LES BX,ES:[BX + 0x4]
1008:77ab  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:77b0  9adce81010       CALLF 0x1010:e8dc
1008:77b5  c45e06           LES BX,[BP + 0x6]
1008:77b8  26c45f04         LES BX,ES:[BX + 0x4]
1008:77bc  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:77c1  9ac6601810       CALLF 0x1018:60c6
1008:77c6  c45e06           LES BX,[BP + 0x6]
1008:77c9  26c747500100     MOV word ptr ES:[BX + 0x50],0x1
1008:77cf  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:77d4  9aac5d0810       CALLF 0x1008:5dac
1008:77d9  5e               POP SI
1008:77da  5f               POP DI
1008:77db  c9               LEAVE
1008:77dc  ca0400           RETF 0x4

; ==== FUN_1008_77e4 ====
1008:77e4  55               PUSH BP
1008:77e5  8bec             MOV BP,SP
1008:77e7  57               PUSH DI
1008:77e8  56               PUSH SI
1008:77e9  8b7606           MOV SI,word ptr [BP + 0x6]
1008:77ec  8e4608           MOV ES,word ptr [BP + 0x8]
1008:77ef  26ffb4fc03       PUSH word ptr ES:[SI + 0x3fc]
1008:77f4  8cc7             MOV DI,ES
1008:77f6  9ac001f012       CALLF 0x12f0:01c0
1008:77fb  8ec7             MOV ES,DI
1008:77fd  26ffb4fe03       PUSH word ptr ES:[SI + 0x3fe]
1008:7802  9ac001f012       CALLF 0x12f0:01c0
1008:7807  b80100           MOV AX,0x1
1008:780a  5e               POP SI
1008:780b  5f               POP DI
1008:780c  c9               LEAVE
1008:780d  ca0400           RETF 0x4

; ==== ?EXITDLG@@ZCHIIGJ@Z ====
1008:7814  55               PUSH BP
1008:7815  8bec             MOV BP,SP
1008:7817  8b460c           MOV AX,word ptr [BP + 0xc]
1008:781a  2d1001           SUB AX,0x110
1008:781d  7405             JZ 0x1008:7824
1008:781f  48               DEC AX
1008:7820  7420             JZ 0x1008:7842
1008:7822  eb64             JMP 0x1008:7888
LAB_1008_7824:
1008:7824  ff760e           PUSH word ptr [BP + 0xe]
1008:7827  680c04           PUSH 0x40c
1008:782a  9a7001f012       CALLF 0x12f0:0170
1008:782f  50               PUSH AX
1008:7830  66ff36aa20       PUSH dword ptr [0x20aa]
1008:7835  9a1401f012       CALLF 0x12f0:0114
1008:783a  b80100           MOV AX,0x1
1008:783d  c9               LEAVE
1008:783e  ca0a00           RETF 0xa
LAB_1008_7842:
1008:7842  8b460a           MOV AX,word ptr [BP + 0xa]
1008:7845  48               DEC AX
1008:7846  48               DEC AX
1008:7847  7409             JZ 0x1008:7852
1008:7849  48               DEC AX
1008:784a  7418             JZ 0x1008:7864
1008:784c  48               DEC AX
1008:784d  7427             JZ 0x1008:7876
1008:784f  eb37             JMP 0x1008:7888
LAB_1008_7852:
1008:7852  ff760e           PUSH word ptr [BP + 0xe]
1008:7855  6a02             PUSH 0x2
1008:7857  9a6801f012       CALLF 0x12f0:0168
1008:785c  b80200           MOV AX,0x2
1008:785f  c9               LEAVE
1008:7860  ca0a00           RETF 0xa
LAB_1008_7864:
1008:7864  ff760e           PUSH word ptr [BP + 0xe]
1008:7867  6a03             PUSH 0x3
1008:7869  9a6801f012       CALLF 0x12f0:0168
1008:786e  b80300           MOV AX,0x3
1008:7871  c9               LEAVE
1008:7872  ca0a00           RETF 0xa
LAB_1008_7876:
1008:7876  ff760e           PUSH word ptr [BP + 0xe]
1008:7879  6a04             PUSH 0x4
1008:787b  9a6801f012       CALLF 0x12f0:0168
1008:7880  b80400           MOV AX,0x4
1008:7883  c9               LEAVE
1008:7884  ca0a00           RETF 0xa
LAB_1008_7888:
1008:7888  33c0             XOR AX,AX
1008:788a  c9               LEAVE
1008:788b  ca0a00           RETF 0xa

; ==== game_FatalMessage ====
1008:788e  55               PUSH BP
1008:788f  8bec             MOV BP,SP
1008:7891  57               PUSH DI
1008:7892  56               PUSH SI
1008:7893  8b7606           MOV SI,word ptr [BP + 0x6]
1008:7896  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7899  6626ff7404       PUSH dword ptr ES:[SI + 0x4]
1008:789e  8cc7             MOV DI,ES
1008:78a0  9a145e0810       CALLF 0x1008:5e14
1008:78a5  6a10             PUSH 0x10
1008:78a7  9a8001f012       CALLF 0x12f0:0180
1008:78ac  6a00             PUSH 0x0
1008:78ae  66ff760a         PUSH dword ptr [BP + 0xa]
1008:78b2  680810           PUSH 0x1008
1008:78b5  6862c5           PUSH -0x3a9e
1008:78b8  6a30             PUSH 0x30
1008:78ba  9aec00f012       CALLF 0x12f0:00ec
1008:78bf  8ec7             MOV ES,DI
1008:78c1  26ff7414         PUSH word ptr ES:[SI + 0x14]
1008:78c5  666800000104     PUSH 0x4010000
1008:78cb  666a00           PUSH 0x0
1008:78ce  9a9001f012       CALLF 0x12f0:0190
1008:78d3  b80300           MOV AX,0x3
1008:78d6  5e               POP SI
1008:78d7  5f               POP DI
1008:78d8  c9               LEAVE
1008:78d9  ca0800           RETF 0x8

; ==== game_AskExit ====
1008:78dc  c8040000         ENTER 0x4,0x0
1008:78e0  56               PUSH SI
1008:78e1  c45e06           LES BX,[BP + 0x6]
1008:78e4  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:78e9  9a145e0810       CALLF 0x1008:5e14
1008:78ee  668b460a         MOV EAX,dword ptr [BP + 0xa]
1008:78f2  66a3aa20         MOV [0x20aa],EAX
1008:78f6  6a10             PUSH 0x10
1008:78f8  9a8001f012       CALLF 0x12f0:0180
1008:78fd  c45e06           LES BX,[BP + 0x6]
1008:7900  26ff7718         PUSH word ptr ES:[BX + 0x18]
1008:7904  666847010000     PUSH 0x147
1008:790a  83c314           ADD BX,0x14
1008:790d  895efc           MOV word ptr [BP + -0x4],BX
1008:7910  8c46fe           MOV word ptr [BP + -0x2],ES
1008:7913  26ff37           PUSH word ptr ES:[BX]
1008:7916  680810           PUSH 0x1008
1008:7919  681478           PUSH 0x7814
1008:791c  9a6401f012       CALLF 0x12f0:0164
1008:7921  8bf0             MOV SI,AX
1008:7923  83fe04           CMP SI,0x4
1008:7926  7514             JNZ 0x1008:793c
1008:7928  c45e06           LES BX,[BP + 0x6]
1008:792b  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:7930  9aac5d0810       CALLF 0x1008:5dac
LAB_1008_7935:
1008:7935  8bc6             MOV AX,SI
1008:7937  5e               POP SI
1008:7938  c9               LEAVE
1008:7939  ca0800           RETF 0x8
LAB_1008_793c:
1008:793c  83fe03           CMP SI,0x3
1008:793f  7517             JNZ 0x1008:7958
LAB_1008_7941:
1008:7941  c45efc           LES BX,[BP + -0x4]
1008:7944  26ff37           PUSH word ptr ES:[BX]
1008:7947  666800000304     PUSH 0x4030000
1008:794d  666a00           PUSH 0x0
1008:7950  9a9001f012       CALLF 0x12f0:0190
1008:7955  ebde             JMP 0x1008:7935
LAB_1008_7958:
1008:7958  83fe02           CMP SI,0x2
1008:795b  74e4             JZ 0x1008:7941
1008:795d  33c0             XOR AX,AX
1008:795f  5e               POP SI
1008:7960  c9               LEAVE
1008:7961  ca0800           RETF 0x8

; ==== game_Nop ====
1008:7964  c8020000         ENTER 0x2,0x0
1008:7968  c45e06           LES BX,[BP + 0x6]
1008:796b  26c45f04         LES BX,ES:[BX + 0x4]
1008:796f  c9               LEAVE
1008:7970  ca0400           RETF 0x4

; ==== FUN_1008_7978 ====
1008:7978  c8280000         ENTER 0x28,0x0
1008:797c  57               PUSH DI
1008:797d  56               PUSH SI
1008:797e  8b7606           MOV SI,word ptr [BP + 0x6]
1008:7981  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7984  26ff7414         PUSH word ptr ES:[SI + 0x14]
1008:7988  8d46d8           LEA AX,[BP + -0x28]
1008:798b  16               PUSH SS
1008:798c  50               PUSH AX
1008:798d  9a1801f012       CALLF 0x12f0:0118
1008:7992  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7995  26ff7414         PUSH word ptr ES:[SI + 0x14]
1008:7999  8d46d8           LEA AX,[BP + -0x28]
1008:799c  16               PUSH SS
1008:799d  50               PUSH AX
1008:799e  9a1c01f012       CALLF 0x12f0:011c
1008:79a3  8e4608           MOV ES,word ptr [BP + 0x8]
1008:79a6  26837c3400       CMP word ptr ES:[SI + 0x34],0x0
1008:79ab  7429             JZ 0x1008:79d6
1008:79ad  06               PUSH ES
1008:79ae  56               PUSH SI
1008:79af  26c41c           LES BX,ES:[SI]
1008:79b2  26ff9f0401       CALLF [BX + 0x104]
1008:79b7  8e4608           MOV ES,word ptr [BP + 0x8]
1008:79ba  26837c0e00       CMP word ptr ES:[SI + 0xe],0x0
1008:79bf  0f848c00         JZ 0x1008:7a4f
1008:79c3  6a00             PUSH 0x0
1008:79c5  06               PUSH ES
1008:79c6  56               PUSH SI
1008:79c7  26c41c           LES BX,ES:[SI]
1008:79ca  26ff9fdc00       CALLF [BX + 0xdc]
1008:79cf  5e               POP SI
1008:79d0  5f               POP DI
1008:79d1  c9               LEAVE
1008:79d2  ca0400           RETF 0x4
LAB_1008_79d6:
1008:79d6  26837c5400       CMP word ptr ES:[SI + 0x54],0x0
1008:79db  740c             JZ 0x1008:79e9
1008:79dd  6a00             PUSH 0x0
1008:79df  06               PUSH ES
1008:79e0  56               PUSH SI
1008:79e1  26c41c           LES BX,ES:[SI]
1008:79e4  26ff9f0c01       CALLF [BX + 0x10c]
LAB_1008_79e9:
1008:79e9  8e4608           MOV ES,word ptr [BP + 0x8]
1008:79ec  26ff7414         PUSH word ptr ES:[SI + 0x14]
1008:79f0  9a3801f012       CALLF 0x12f0:0138
1008:79f5  8bf8             MOV DI,AX
1008:79f7  8e4608           MOV ES,word ptr [BP + 0x8]
1008:79fa  26837c5400       CMP word ptr ES:[SI + 0x54],0x0
1008:79ff  7541             JNZ 0x1008:7a42
1008:7a01  6626837c0400     CMP dword ptr ES:[SI + 0x4],0x0
1008:7a07  7411             JZ 0x1008:7a1a
1008:7a09  57               PUSH DI
1008:7a0a  26c45c04         LES BX,ES:[SI + 0x4]
1008:7a0e  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:7a13  9af6520810       CALLF 0x1008:52f6
1008:7a18  eb28             JMP 0x1008:7a42
LAB_1008_7a1a:
1008:7a1a  8d46f8           LEA AX,[BP + -0x8]
1008:7a1d  16               PUSH SS
1008:7a1e  50               PUSH AX
1008:7a1f  666a00           PUSH 0x0
1008:7a22  26ff7410         PUSH word ptr ES:[SI + 0x10]
1008:7a26  26ff7412         PUSH word ptr ES:[SI + 0x12]
1008:7a2a  9a4401f012       CALLF 0x12f0:0144
1008:7a2f  57               PUSH DI
1008:7a30  8d46f8           LEA AX,[BP + -0x8]
1008:7a33  16               PUSH SS
1008:7a34  50               PUSH AX
1008:7a35  6a04             PUSH 0x4
1008:7a37  9acc00f012       CALLF 0x12f0:00cc
1008:7a3c  50               PUSH AX
1008:7a3d  9a6001f012       CALLF 0x12f0:0160
LAB_1008_7a42:
1008:7a42  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7a45  26ff7414         PUSH word ptr ES:[SI + 0x14]
1008:7a49  57               PUSH DI
1008:7a4a  9a3c01f012       CALLF 0x12f0:013c
LAB_1008_7a4f:
1008:7a4f  5e               POP SI
1008:7a50  5f               POP DI
1008:7a51  c9               LEAVE
1008:7a52  ca0400           RETF 0x4

; ==== ui_SetCursor ====
1008:7a60  c8040000         ENTER 0x4,0x0
1008:7a64  57               PUSH DI
1008:7a65  56               PUSH SI
1008:7a66  833e8e0500       CMP word ptr [0x58e],0x0
1008:7a6b  0f85cc00         JNZ 0x1008:7b3b
1008:7a6f  c7068e050100     MOV word ptr [0x58e],0x1
1008:7a75  837e0a14         CMP word ptr [BP + 0xa],0x14
1008:7a79  7d1f             JGE 0x1008:7a9a
1008:7a7b  c47606           LES SI,[BP + 0x6]
1008:7a7e  26837c1e00       CMP word ptr ES:[SI + 0x1e],0x0
1008:7a83  751e             JNZ 0x1008:7aa3
1008:7a85  26c7441e0100     MOV word ptr ES:[SI + 0x1e],0x1
1008:7a8b  06               PUSH ES
1008:7a8c  56               PUSH SI
1008:7a8d  26c41c           LES BX,ES:[SI]
1008:7a90  26ff9fe000       CALLF [BX + 0xe0]
1008:7a95  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7a98  eb09             JMP 0x1008:7aa3
LAB_1008_7a9a:
1008:7a9a  c47606           LES SI,[BP + 0x6]
1008:7a9d  26c7441e0000     MOV word ptr ES:[SI + 0x1e],0x0
LAB_1008_7aa3:
1008:7aa3  8b460c           MOV AX,word ptr [BP + 0xc]
1008:7aa6  262b4408         SUB AX,word ptr ES:[SI + 0x8]
1008:7aaa  8946fe           MOV word ptr [BP + -0x2],AX
1008:7aad  8b460a           MOV AX,word ptr [BP + 0xa]
1008:7ab0  262b440a         SUB AX,word ptr ES:[SI + 0xa]
1008:7ab4  8946fc           MOV word ptr [BP + -0x4],AX
1008:7ab7  26837c1a00       CMP word ptr ES:[SI + 0x1a],0x0
1008:7abc  7466             JZ 0x1008:7b24
1008:7abe  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7ac1  26c7847a040000   MOV word ptr ES:[SI + 0x47a],0x0
1008:7ac8  66ff76fc         PUSH dword ptr [BP + -0x4]
1008:7acc  06               PUSH ES
1008:7acd  56               PUSH SI
1008:7ace  26c41c           LES BX,ES:[SI]
1008:7ad1  26ff9f1401       CALLF [BX + 0x114]
1008:7ad6  8bf8             MOV DI,AX
1008:7ad8  0bf8             OR DI,AX
1008:7ada  7e06             JLE 0x1008:7ae2
1008:7adc  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7adf  eb26             JMP 0x1008:7b07
LAB_1008_7ae2:
1008:7ae2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7ae5  0bff             OR DI,DI
1008:7ae7  7d25             JGE 0x1008:7b0e
1008:7ae9  b8ffff           MOV AX,0xffff
1008:7aec  2bc7             SUB AX,DI
1008:7aee  8bf8             MOV DI,AX
1008:7af0  6bdf16           IMUL BX,DI,0x16
1008:7af3  268b807a32       MOV AX,word ptr ES:[BX + SI + 0x327a]
1008:7af8  2689847a04       MOV word ptr ES:[SI + 0x47a],AX
1008:7afd  3d0100           CMP AX,0x1
1008:7b00  7c05             JL 0x1008:7b07
1008:7b02  3d0300           CMP AX,0x3
1008:7b05  7c07             JL 0x1008:7b0e
LAB_1008_7b07:
1008:7b07  26c7847a040100   MOV word ptr ES:[SI + 0x47a],0x1
LAB_1008_7b0e:
1008:7b0e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7b11  268b9c7a04       MOV BX,word ptr ES:[SI + 0x47a]
1008:7b16  03db             ADD BX,BX
1008:7b18  ffb7ae20         PUSH word ptr [BX + 0x20ae]
1008:7b1c  9a4001f012       CALLF 0x12f0:0140
1008:7b21  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_7b24:
1008:7b24  8b460c           MOV AX,word ptr [BP + 0xc]
1008:7b27  26894430         MOV word ptr ES:[SI + 0x30],AX
1008:7b2b  8b460a           MOV AX,word ptr [BP + 0xa]
1008:7b2e  26894432         MOV word ptr ES:[SI + 0x32],AX
1008:7b32  33c0             XOR AX,AX
1008:7b34  26894424         MOV word ptr ES:[SI + 0x24],AX
1008:7b38  a38e05           MOV [0x58e],AX
LAB_1008_7b3b:
1008:7b3b  5e               POP SI
1008:7b3c  5f               POP DI
1008:7b3d  c9               LEAVE
1008:7b3e  ca0800           RETF 0x8

; ==== FUN_1008_7b42 ====
1008:7b42  c8000100         ENTER 0x100,0x0
1008:7b46  57               PUSH DI
1008:7b47  56               PUSH SI
1008:7b48  8b460e           MOV AX,word ptr [BP + 0xe]
1008:7b4b  48               DEC AX
1008:7b4c  7405             JZ 0x1008:7b53
1008:7b4e  2d0700           SUB AX,0x7
1008:7b51  7552             JNZ 0x1008:7ba5
LAB_1008_7b53:
1008:7b53  8b7606           MOV SI,word ptr [BP + 0x6]
1008:7b56  c68600ff00       MOV byte ptr [BP + 0xff00],0x0
1008:7b5b  680810           PUSH 0x1008
1008:7b5e  6876c5           PUSH -0x3a8a
1008:7b61  8d8600ff         LEA AX,[BP + 0xff00]
1008:7b65  16               PUSH SS
1008:7b66  50               PUSH AX
1008:7b67  66680000ff00     PUSH 0xff0000
1008:7b6d  9a2002f012       CALLF 0x12f0:0220
1008:7b72  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7b75  8cc0             MOV AX,ES
1008:7b77  26c45c04         LES BX,ES:[SI + 0x4]
1008:7b7b  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1008:7b80  8bf8             MOV DI,AX
1008:7b82  9ace8c1010       CALLF 0x1010:8cce
1008:7b87  666800000200     PUSH 0x20000
1008:7b8d  8ec7             MOV ES,DI
1008:7b8f  26c45c04         LES BX,ES:[SI + 0x4]
1008:7b93  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:7b98  9a52601810       CALLF 0x1018:6052
1008:7b9d  8ec7             MOV ES,DI
1008:7b9f  26c744260000     MOV word ptr ES:[SI + 0x26],0x0
LAB_1008_7ba5:
1008:7ba5  b80100           MOV AX,0x1
1008:7ba8  5e               POP SI
1008:7ba9  5f               POP DI
1008:7baa  c9               LEAVE
1008:7bab  ca0a00           RETF 0xa

; ==== FUN_1008_7bae ====
1008:7bae  c88c0200         ENTER 0x28c,0x0
1008:7bb2  57               PUSH DI
1008:7bb3  56               PUSH SI
1008:7bb4  c47606           LES SI,[BP + 0x6]
1008:7bb7  c746feff00       MOV word ptr [BP + -0x2],0xff
1008:7bbc  26837c2600       CMP word ptr ES:[SI + 0x26],0x0
1008:7bc1  7409             JZ 0x1008:7bcc
LAB_1008_7bc3:
1008:7bc3  33c0             XOR AX,AX
1008:7bc5  5e               POP SI
1008:7bc6  5f               POP DI
1008:7bc7  c9               LEAVE
1008:7bc8  ca1000           RETF 0x10
LAB_1008_7bcc:
1008:7bcc  26837c5800       CMP word ptr ES:[SI + 0x58],0x0
1008:7bd1  7425             JZ 0x1008:7bf8
1008:7bd3  26c744580000     MOV word ptr ES:[SI + 0x58],0x0
1008:7bd9  6a01             PUSH 0x1
1008:7bdb  06               PUSH ES
1008:7bdc  56               PUSH SI
1008:7bdd  26c41c           LES BX,ES:[SI]
1008:7be0  899e74fd         MOV word ptr [BP + 0xfd74],BX
1008:7be4  8c8676fd         MOV word ptr [BP + 0xfd76],ES
1008:7be8  26ff5f28         CALLF [BX + 0x28]
1008:7bec  ff7608           PUSH word ptr [BP + 0x8]
1008:7bef  56               PUSH SI
1008:7bf0  c49e74fd         LES BX,[BP + 0xfd74]
1008:7bf4  26ff5f10         CALLF [BX + 0x10]
LAB_1008_7bf8:
1008:7bf8  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7bfb  26c45c04         LES BX,ES:[SI + 0x4]
1008:7bff  6626ff7724       PUSH dword ptr ES:[BX + 0x24]
1008:7c04  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:7c09  9a02560810       CALLF 0x1008:5602
1008:7c0e  0bc0             OR AX,AX
1008:7c10  75e6             JNZ 0x1008:7bf8
1008:7c12  c45e06           LES BX,[BP + 0x6]
1008:7c15  26c45f04         LES BX,ES:[BX + 0x4]
1008:7c19  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1008:7c1e  9ace8b1010       CALLF 0x1010:8bce
1008:7c23  c45e06           LES BX,[BP + 0x6]
1008:7c26  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:7c2b  9a145e0810       CALLF 0x1008:5e14
1008:7c30  833e900500       CMP word ptr [0x590],0x0
1008:7c35  7422             JZ 0x1008:7c59
1008:7c37  c68678fe00       MOV byte ptr [BP + 0xfe78],0x0
1008:7c3c  680810           PUSH 0x1008
1008:7c3f  6876c5           PUSH -0x3a8a
1008:7c42  8d8678fe         LEA AX,[BP + 0xfe78]
1008:7c46  16               PUSH SS
1008:7c47  50               PUSH AX
1008:7c48  66680000ff00     PUSH 0xff0000
1008:7c4e  9a2002f012       CALLF 0x12f0:0220
1008:7c53  c70690050000     MOV word ptr [0x590],0x0
LAB_1008_7c59:
1008:7c59  8db678ff         LEA SI,[BP + 0xff78]
1008:7c5d  1e               PUSH DS
1008:7c5e  c47e12           LES DI,[BP + 0x12]
1008:7c61  b9ffff           MOV CX,0xffff
1008:7c64  33c0             XOR AX,AX
1008:7c66  f2ae             SCASB.REPNE ES:DI
1008:7c68  f7d1             NOT CX
1008:7c6a  2bf9             SUB DI,CX
1008:7c6c  87fe             XCHG SI,DI
1008:7c6e  1e               PUSH DS
1008:7c6f  06               PUSH ES
1008:7c70  1f               POP DS
1008:7c71  07               POP ES
1008:7c72  d1e9             SHR CX,0x1
1008:7c74  f3a5             MOVSW.REP ES:DI,SI
1008:7c76  13c9             ADC CX,CX
1008:7c78  f3a4             MOVSB.REP ES:DI,SI
1008:7c7a  1f               POP DS
1008:7c7b  c45e06           LES BX,[BP + 0x6]
1008:7c7e  26ff7714         PUSH word ptr ES:[BX + 0x14]
1008:7c82  8d8678ff         LEA AX,[BP + 0xff78]
1008:7c86  16               PUSH SS
1008:7c87  50               PUSH AX
1008:7c88  680810           PUSH 0x1008
1008:7c8b  6882c5           PUSH -0x3a7e
1008:7c8e  8d8678fd         LEA AX,[BP + 0xfd78]
1008:7c92  16               PUSH SS
1008:7c93  50               PUSH AX
1008:7c94  9ac401f012       CALLF 0x12f0:01c4
1008:7c99  83c40e           ADD SP,0xe
1008:7c9c  c68678fe00       MOV byte ptr [BP + 0xfe78],0x0
1008:7ca1  8d8678fd         LEA AX,[BP + 0xfd78]
1008:7ca5  16               PUSH SS
1008:7ca6  50               PUSH AX
1008:7ca7  8d8678fe         LEA AX,[BP + 0xfe78]
1008:7cab  16               PUSH SS
1008:7cac  50               PUSH AX
1008:7cad  66680000ff00     PUSH 0xff0000
1008:7cb3  9a2002f012       CALLF 0x12f0:0220
1008:7cb8  8946fc           MOV word ptr [BP + -0x4],AX
1008:7cbb  8956fe           MOV word ptr [BP + -0x2],DX
1008:7cbe  0bd0             OR DX,AX
1008:7cc0  7506             JNZ 0x1008:7cc8
1008:7cc2  b80100           MOV AX,0x1
1008:7cc5  eb03             JMP 0x1008:7cca
LAB_1008_7cc8:
1008:7cc8  33c0             XOR AX,AX
LAB_1008_7cca:
1008:7cca  a39005           MOV [0x590],AX
1008:7ccd  66837efc00       CMP dword ptr [BP + -0x4],0x0
1008:7cd2  0f848c00         JZ 0x1008:7d62
1008:7cd6  c45e06           LES BX,[BP + 0x6]
1008:7cd9  26c45f04         LES BX,ES:[BX + 0x4]
1008:7cdd  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1008:7ce2  9ace8c1010       CALLF 0x1010:8cce
1008:7ce7  833e740200       CMP word ptr [0x274],0x0
1008:7cec  7434             JZ 0x1008:7d22
1008:7cee  8d8678ff         LEA AX,[BP + 0xff78]
1008:7cf2  16               PUSH SS
1008:7cf3  50               PUSH AX
1008:7cf4  680810           PUSH 0x1008
1008:7cf7  68bec5           PUSH -0x3a42
1008:7cfa  8d8678fd         LEA AX,[BP + 0xfd78]
1008:7cfe  16               PUSH SS
1008:7cff  50               PUSH AX
1008:7d00  9ac401f012       CALLF 0x12f0:01c4
1008:7d05  83c40c           ADD SP,0xc
1008:7d08  c45e06           LES BX,[BP + 0x6]
1008:7d0b  26ff7714         PUSH word ptr ES:[BX + 0x14]
1008:7d0f  8d8678fd         LEA AX,[BP + 0xfd78]
1008:7d13  16               PUSH SS
1008:7d14  50               PUSH AX
1008:7d15  680810           PUSH 0x1008
1008:7d18  68e0c5           PUSH -0x3a20
1008:7d1b  6a00             PUSH 0x0
1008:7d1d  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_7d22:
1008:7d22  66ff76fc         PUSH dword ptr [BP + -0x4]
1008:7d26  8d8678fe         LEA AX,[BP + 0xfe78]
1008:7d2a  16               PUSH SS
1008:7d2b  50               PUSH AX
1008:7d2c  68ff00           PUSH 0xff
1008:7d2f  9a2402f012       CALLF 0x12f0:0224
1008:7d34  0bc0             OR AX,AX
1008:7d36  741a             JZ 0x1008:7d52
1008:7d38  c45e06           LES BX,[BP + 0x6]
1008:7d3b  26ff7714         PUSH word ptr ES:[BX + 0x14]
1008:7d3f  8d8678fe         LEA AX,[BP + 0xfe78]
1008:7d43  16               PUSH SS
1008:7d44  50               PUSH AX
1008:7d45  680810           PUSH 0x1008
1008:7d48  68e6c5           PUSH -0x3a1a
LAB_1008_7d4b:
1008:7d4b  6a00             PUSH 0x0
1008:7d4d  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_7d52:
1008:7d52  c45e06           LES BX,[BP + 0x6]
1008:7d55  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:7d5a  9aac5d0810       CALLF 0x1008:5dac
1008:7d5f  e961fe           JMP 0x1008:7bc3
LAB_1008_7d62:
1008:7d62  8b7e10           MOV DI,word ptr [BP + 0x10]
1008:7d65  8b760e           MOV SI,word ptr [BP + 0xe]
1008:7d68  666801000200     PUSH 0x20001
1008:7d6e  c45e06           LES BX,[BP + 0x6]
1008:7d71  26c45f04         LES BX,ES:[BX + 0x4]
1008:7d75  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:7d7a  9a52601810       CALLF 0x1018:6052
1008:7d7f  c45e06           LES BX,[BP + 0x6]
1008:7d82  26c747260100     MOV word ptr ES:[BX + 0x26],0x1
1008:7d88  26ff7714         PUSH word ptr ES:[BX + 0x14]
1008:7d8c  680810           PUSH 0x1008
1008:7d8f  68f0c5           PUSH -0x3a10
1008:7d92  8d8678fd         LEA AX,[BP + 0xfd78]
1008:7d96  16               PUSH SS
1008:7d97  50               PUSH AX
1008:7d98  9ac401f012       CALLF 0x12f0:01c4
1008:7d9d  83c40a           ADD SP,0xa
1008:7da0  c68678fe00       MOV byte ptr [BP + 0xfe78],0x0
1008:7da5  8d8678fd         LEA AX,[BP + 0xfd78]
1008:7da9  16               PUSH SS
1008:7daa  50               PUSH AX
1008:7dab  8d8678fe         LEA AX,[BP + 0xfe78]
1008:7daf  16               PUSH SS
1008:7db0  50               PUSH AX
1008:7db1  66680000ff00     PUSH 0xff0000
1008:7db7  9a2002f012       CALLF 0x12f0:0220
1008:7dbc  ff760a           PUSH word ptr [BP + 0xa]
1008:7dbf  ff760c           PUSH word ptr [BP + 0xc]
1008:7dc2  c45e06           LES BX,[BP + 0x6]
1008:7dc5  8bc6             MOV AX,SI
1008:7dc7  2603770a         ADD SI,word ptr ES:[BX + 0xa]
1008:7dcb  56               PUSH SI
1008:7dcc  8bcf             MOV CX,DI
1008:7dce  26037f08         ADD DI,word ptr ES:[BX + 0x8]
1008:7dd2  57               PUSH DI
1008:7dd3  680810           PUSH 0x1008
1008:7dd6  680cc6           PUSH -0x39f4
1008:7dd9  8d9678fd         LEA DX,[BP + 0xfd78]
1008:7ddd  16               PUSH SS
1008:7dde  52               PUSH DX
1008:7ddf  8bf0             MOV SI,AX
1008:7de1  8bf9             MOV DI,CX
1008:7de3  9ac401f012       CALLF 0x12f0:01c4
1008:7de8  83c410           ADD SP,0x10
1008:7deb  668b4606         MOV EAX,dword ptr [BP + 0x6]
1008:7def  052800           ADD AX,0x28
1008:7df2  6650             PUSH EAX
1008:7df4  57               PUSH DI
1008:7df5  56               PUSH SI
1008:7df6  037e0c           ADD DI,word ptr [BP + 0xc]
1008:7df9  57               PUSH DI
1008:7dfa  03760a           ADD SI,word ptr [BP + 0xa]
1008:7dfd  56               PUSH SI
1008:7dfe  9a4401f012       CALLF 0x12f0:0144
1008:7e03  c68678fe00       MOV byte ptr [BP + 0xfe78],0x0
1008:7e08  8d8678fd         LEA AX,[BP + 0xfd78]
1008:7e0c  16               PUSH SS
1008:7e0d  50               PUSH AX
1008:7e0e  8d8678fe         LEA AX,[BP + 0xfe78]
1008:7e12  16               PUSH SS
1008:7e13  50               PUSH AX
1008:7e14  66680000ff00     PUSH 0xff0000
1008:7e1a  9a2002f012       CALLF 0x12f0:0220
1008:7e1f  0bd0             OR DX,AX
1008:7e21  7431             JZ 0x1008:7e54
1008:7e23  c45e06           LES BX,[BP + 0x6]
1008:7e26  26c45f04         LES BX,ES:[BX + 0x4]
1008:7e2a  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1008:7e2f  9ace8c1010       CALLF 0x1010:8cce
1008:7e34  833e740200       CMP word ptr [0x274],0x0
1008:7e39  0f8415ff         JZ 0x1008:7d52
1008:7e3d  c45e06           LES BX,[BP + 0x6]
1008:7e40  26ff7714         PUSH word ptr ES:[BX + 0x14]
1008:7e44  680810           PUSH 0x1008
1008:7e47  6836c6           PUSH -0x39ca
1008:7e4a  680810           PUSH 0x1008
1008:7e4d  68e0c5           PUSH -0x3a20
1008:7e50  e9f8fe           JMP 0x1008:7d4b
LAB_1008_7e54:
1008:7e54  c68678fe00       MOV byte ptr [BP + 0xfe78],0x0
1008:7e59  680810           PUSH 0x1008
1008:7e5c  6852c6           PUSH -0x39ae
1008:7e5f  8d8678fe         LEA AX,[BP + 0xfe78]
1008:7e63  16               PUSH SS
1008:7e64  50               PUSH AX
1008:7e65  66680000ff00     PUSH 0xff0000
1008:7e6b  9a2002f012       CALLF 0x12f0:0220
1008:7e70  c68678fe00       MOV byte ptr [BP + 0xfe78],0x0
1008:7e75  680810           PUSH 0x1008
1008:7e78  6870c6           PUSH -0x3990
1008:7e7b  8d8678fe         LEA AX,[BP + 0xfe78]
1008:7e7f  16               PUSH SS
1008:7e80  50               PUSH AX
1008:7e81  68ff00           PUSH 0xff
1008:7e84  c45e06           LES BX,[BP + 0x6]
1008:7e87  26ff7714         PUSH word ptr ES:[BX + 0x14]
1008:7e8b  9a2002f012       CALLF 0x12f0:0220
1008:7e90  c45e06           LES BX,[BP + 0x6]
1008:7e93  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:7e98  9aac5d0810       CALLF 0x1008:5dac
1008:7e9d  b80100           MOV AX,0x1
1008:7ea0  5e               POP SI
1008:7ea1  5f               POP DI
1008:7ea2  c9               LEAVE
1008:7ea3  ca1000           RETF 0x10

; ==== FUN_1008_7ea6 ====
1008:7ea6  c8020100         ENTER 0x102,0x0
1008:7eaa  56               PUSH SI
1008:7eab  8b7606           MOV SI,word ptr [BP + 0x6]
1008:7eae  c746feff00       MOV word ptr [BP + -0x2],0xff
1008:7eb3  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7eb6  26837c2600       CMP word ptr ES:[SI + 0x26],0x0
1008:7ebb  0f848300         JZ 0x1008:7f42
1008:7ebf  c686fefe00       MOV byte ptr [BP + 0xfefe],0x0
1008:7ec4  680810           PUSH 0x1008
1008:7ec7  6888c6           PUSH -0x3978
1008:7eca  8d86fefe         LEA AX,[BP + 0xfefe]
1008:7ece  16               PUSH SS
1008:7ecf  50               PUSH AX
1008:7ed0  68ff00           PUSH 0xff
1008:7ed3  26ff7414         PUSH word ptr ES:[SI + 0x14]
1008:7ed7  9a2002f012       CALLF 0x12f0:0220
1008:7edc  c686fefe00       MOV byte ptr [BP + 0xfefe],0x0
1008:7ee1  680810           PUSH 0x1008
1008:7ee4  6876c5           PUSH -0x3a8a
1008:7ee7  8d86fefe         LEA AX,[BP + 0xfefe]
1008:7eeb  16               PUSH SS
1008:7eec  50               PUSH AX
1008:7eed  66680000ff00     PUSH 0xff0000
1008:7ef3  9a2002f012       CALLF 0x12f0:0220
1008:7ef8  666800000200     PUSH 0x20000
1008:7efe  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7f01  26c45c04         LES BX,ES:[SI + 0x4]
1008:7f05  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:7f0a  9a52601810       CALLF 0x1018:6052
1008:7f0f  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7f12  26c744260000     MOV word ptr ES:[SI + 0x26],0x0
1008:7f18  6626837c0400     CMP dword ptr ES:[SI + 0x4],0x0
1008:7f1e  7422             JZ 0x1008:7f42
1008:7f20  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7f23  26c45c04         LES BX,ES:[SI + 0x4]
1008:7f27  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:7f2c  9a94540810       CALLF 0x1008:5494
1008:7f31  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7f34  26c45c04         LES BX,ES:[SI + 0x4]
1008:7f38  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1008:7f3d  9ace8c1010       CALLF 0x1010:8cce
LAB_1008_7f42:
1008:7f42  b80100           MOV AX,0x1
1008:7f45  5e               POP SI
1008:7f46  c9               LEAVE
1008:7f47  ca0400           RETF 0x4

; ==== FUN_1008_7f4a ====
1008:7f4a  c8020100         ENTER 0x102,0x0
1008:7f4e  56               PUSH SI
1008:7f4f  8b7606           MOV SI,word ptr [BP + 0x6]
1008:7f52  c746feff00       MOV word ptr [BP + -0x2],0xff
1008:7f57  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7f5a  26837c2600       CMP word ptr ES:[SI + 0x26],0x0
1008:7f5f  7507             JNZ 0x1008:7f68
1008:7f61  33c0             XOR AX,AX
1008:7f63  5e               POP SI
1008:7f64  c9               LEAVE
1008:7f65  ca0400           RETF 0x4
LAB_1008_7f68:
1008:7f68  26c45c04         LES BX,ES:[SI + 0x4]
1008:7f6c  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1008:7f71  9ace8b1010       CALLF 0x1010:8bce
1008:7f76  c686fefe00       MOV byte ptr [BP + 0xfefe],0x0
1008:7f7b  680810           PUSH 0x1008
1008:7f7e  6898c6           PUSH -0x3968
1008:7f81  8d86fefe         LEA AX,[BP + 0xfefe]
1008:7f85  16               PUSH SS
1008:7f86  50               PUSH AX
1008:7f87  68ff00           PUSH 0xff
1008:7f8a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7f8d  26ff7414         PUSH word ptr ES:[SI + 0x14]
1008:7f91  9a2002f012       CALLF 0x12f0:0220
1008:7f96  b80100           MOV AX,0x1
1008:7f99  5e               POP SI
1008:7f9a  c9               LEAVE
1008:7f9b  ca0400           RETF 0x4

; ==== FUN_1008_7f9e ====
1008:7f9e  c8020100         ENTER 0x102,0x0
1008:7fa2  56               PUSH SI
1008:7fa3  8b7606           MOV SI,word ptr [BP + 0x6]
1008:7fa6  c746feff00       MOV word ptr [BP + -0x2],0xff
1008:7fab  8e4608           MOV ES,word ptr [BP + 0x8]
1008:7fae  26837c2600       CMP word ptr ES:[SI + 0x26],0x0
1008:7fb3  7507             JNZ 0x1008:7fbc
1008:7fb5  33c0             XOR AX,AX
1008:7fb7  5e               POP SI
1008:7fb8  c9               LEAVE
1008:7fb9  ca0400           RETF 0x4
LAB_1008_7fbc:
1008:7fbc  c686fefe00       MOV byte ptr [BP + 0xfefe],0x0
1008:7fc1  680810           PUSH 0x1008
1008:7fc4  68a4c6           PUSH -0x395c
1008:7fc7  8d86fefe         LEA AX,[BP + 0xfefe]
1008:7fcb  16               PUSH SS
1008:7fcc  50               PUSH AX
1008:7fcd  68ff00           PUSH 0xff
1008:7fd0  26ff7414         PUSH word ptr ES:[SI + 0x14]
1008:7fd4  9a2002f012       CALLF 0x12f0:0220
1008:7fd9  b80100           MOV AX,0x1
1008:7fdc  5e               POP SI
1008:7fdd  c9               LEAVE
1008:7fde  ca0400           RETF 0x4

; ==== FUN_1008_7fe2 ====
1008:7fe2  c80c0000         ENTER 0xc,0x0
1008:7fe6  57               PUSH DI
1008:7fe7  56               PUSH SI
1008:7fe8  8b4606           MOV AX,word ptr [BP + 0x6]
1008:7feb  8b5608           MOV DX,word ptr [BP + 0x8]
1008:7fee  054a03           ADD AX,0x34a
1008:7ff1  8bd8             MOV BX,AX
1008:7ff3  8eda             MOV DS,DX
1008:7ff5  b94600           MOV CX,0x46
LAB_1008_7ff8:
1008:7ff8  8db7e8fe         LEA SI,[BX + 0xfee8]
1008:7ffc  8b04             MOV AX,word ptr [SI]
1008:7ffe  8907             MOV word ptr [BX],AX
1008:8000  83c302           ADD BX,0x2
1008:8003  49               DEC CX
1008:8004  75f2             JNZ 0x1008:7ff8
1008:8006  16               PUSH SS
1008:8007  1f               POP DS
1008:8008  8b7e0a           MOV DI,word ptr [BP + 0xa]
1008:800b  8b7606           MOV SI,word ptr [BP + 0x6]
1008:800e  ff7608           PUSH word ptr [BP + 0x8]
1008:8011  56               PUSH SI
1008:8012  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8015  26c41c           LES BX,ES:[SI]
1008:8018  26ff5f38         CALLF [BX + 0x38]
1008:801c  8bc7             MOV AX,DI
1008:801e  0bc7             OR AX,DI
1008:8020  741a             JZ 0x1008:803c
1008:8022  48               DEC AX
1008:8023  7423             JZ 0x1008:8048
1008:8025  2d0400           SUB AX,0x4
1008:8028  7462             JZ 0x1008:808c
1008:802a  48               DEC AX
1008:802b  7429             JZ 0x1008:8056
1008:802d  893e9205         MOV word ptr [0x592],DI
1008:8031  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8034  2689bcd603       MOV word ptr ES:[SI + 0x3d6],DI
1008:8039  eb51             JMP 0x1008:808c
LAB_1008_803c:
1008:803c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:803f  26c784d6030000   MOV word ptr ES:[SI + 0x3d6],0x0
1008:8046  eb44             JMP 0x1008:808c
LAB_1008_8048:
1008:8048  a19205           MOV AX,[0x592]
1008:804b  8e4608           MOV ES,word ptr [BP + 0x8]
1008:804e  268984d603       MOV word ptr ES:[SI + 0x3d6],AX
1008:8053  eb37             JMP 0x1008:808c
LAB_1008_8056:
1008:8056  8d844c03         LEA AX,[SI + 0x34c]
1008:805a  8b5608           MOV DX,word ptr [BP + 0x8]
1008:805d  8bc8             MOV CX,AX
1008:805f  8eda             MOV DS,DX
1008:8061  bf4300           MOV DI,0x43
1008:8064  897efc           MOV word ptr [BP + -0x4],DI
1008:8067  8bf7             MOV SI,DI
1008:8069  8b5efe           MOV BX,word ptr [BP + -0x2]
LAB_1008_806c:
1008:806c  8bf9             MOV DI,CX
1008:806e  833d04           CMP word ptr [DI],0x4
1008:8071  7504             JNZ 0x1008:8077
1008:8073  c7050200         MOV word ptr [DI],0x2
LAB_1008_8077:
1008:8077  83c102           ADD CX,0x2
1008:807a  4e               DEC SI
1008:807b  75ef             JNZ 0x1008:806c
1008:807d  16               PUSH SS
1008:807e  1f               POP DS
1008:807f  8b7606           MOV SI,word ptr [BP + 0x6]
1008:8082  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8085  26c78454040000   MOV word ptr ES:[SI + 0x454],0x0
LAB_1008_808c:
1008:808c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:808f  26c7848c010000   MOV word ptr ES:[SI + 0x18c],0x0
1008:8096  2683bc900100     CMP word ptr ES:[SI + 0x190],0x0
1008:809c  0f844403         JZ 0x1008:83e4
1008:80a0  8e4608           MOV ES,word ptr [BP + 0x8]
1008:80a3  268b84d603       MOV AX,word ptr ES:[SI + 0x3d6]
1008:80a8  48               DEC AX
1008:80a9  48               DEC AX
1008:80aa  3d0b00           CMP AX,0xb
1008:80ad  7721             JA 0x1008:80d0
1008:80af  03c0             ADD AX,AX
1008:80b1  93               XCHG AX,BX
switchD:
1008:80b2  2effa7b880       JMP word ptr CS:[BX + 0x80b8]
caseD_3:
1008:80d0  ff7608           PUSH word ptr [BP + 0x8]
1008:80d3  56               PUSH SI
1008:80d4  8e4608           MOV ES,word ptr [BP + 0x8]
1008:80d7  26c41c           LES BX,ES:[SI]
1008:80da  26ff5f30         CALLF [BX + 0x30]
1008:80de  e9f302           JMP 0x1008:83d4
caseD_2:
1008:80e2  06               PUSH ES
1008:80e3  56               PUSH SI
1008:80e4  26c41c           LES BX,ES:[SI]
1008:80e7  26ff5f2c         CALLF [BX + 0x2c]
1008:80eb  e9cf02           JMP 0x1008:83bd
caseD_4:
1008:80ee  06               PUSH ES
1008:80ef  56               PUSH SI
1008:80f0  26c41c           LES BX,ES:[SI]
1008:80f3  26ff5f2c         CALLF [BX + 0x2c]
1008:80f7  b80100           MOV AX,0x1
1008:80fa  e9a102           JMP 0x1008:839e
caseD_7:
1008:80fe  06               PUSH ES
1008:80ff  56               PUSH SI
1008:8100  26c41c           LES BX,ES:[SI]
1008:8103  26ff5f30         CALLF [BX + 0x30]
1008:8107  bf0c00           MOV DI,0xc
1008:810a  8bc6             MOV AX,SI
1008:810c  8b5608           MOV DX,word ptr [BP + 0x8]
1008:810f  056203           ADD AX,0x362
1008:8112  8956fc           MOV word ptr [BP + -0x4],DX
1008:8115  8bc8             MOV CX,AX
1008:8117  8eda             MOV DS,DX
1008:8119  8ec2             MOV ES,DX
LAB_1008_811b:
1008:811b  8d5df5           LEA BX,[DI + -0xb]
1008:811e  8bf1             MOV SI,CX
1008:8120  81ee5802         SUB SI,0x258
1008:8124  833c00           CMP word ptr [SI],0x0
1008:8127  7411             JZ 0x1008:813a
1008:8129  8bf1             MOV SI,CX
1008:812b  c7040400         MOV word ptr [SI],0x4
1008:812f  8b7606           MOV SI,word ptr [BP + 0x6]
1008:8132  26899c8c01       MOV word ptr ES:[SI + 0x18c],BX
1008:8137  eb14             JMP 0x1008:814d
LAB_1008_813a:
1008:813a  8bf3             MOV SI,BX
1008:813c  03f3             ADD SI,BX
1008:813e  3683bc962001     CMP word ptr SS:[SI + 0x2096],0x1
1008:8144  1bc0             SBB AX,AX
1008:8146  8bf1             MOV SI,CX
1008:8148  050300           ADD AX,0x3
1008:814b  8904             MOV word ptr [SI],AX
LAB_1008_814d:
1008:814d  83c102           ADD CX,0x2
1008:8150  47               INC DI
1008:8151  83ff0f           CMP DI,0xf
1008:8154  7ec5             JLE 0x1008:811b
LAB_1008_8156:
1008:8156  16               PUSH SS
1008:8157  1f               POP DS
LAB_1008_8158:
1008:8158  8b7606           MOV SI,word ptr [BP + 0x6]
1008:815b  e97602           JMP 0x1008:83d4
caseD_8:
1008:815e  06               PUSH ES
1008:815f  56               PUSH SI
1008:8160  26c41c           LES BX,ES:[SI]
1008:8163  26ff5f30         CALLF [BX + 0x30]
1008:8167  bf1000           MOV DI,0x10
1008:816a  8bf7             MOV SI,DI
1008:816c  c47e06           LES DI,[BP + 0x6]
LAB_1008_816f:
1008:816f  8d4cf0           LEA CX,[SI + -0x10]
1008:8172  b80100           MOV AX,0x1
1008:8175  d3e0             SHL AX,CL
1008:8177  2685858401       TEST word ptr ES:[DI + 0x184],AX
1008:817c  7412             JZ 0x1008:8190
1008:817e  8bdf             MOV BX,DI
1008:8180  8bc6             MOV AX,SI
1008:8182  03c6             ADD AX,SI
1008:8184  03d8             ADD BX,AX
1008:8186  26c7874a030300   MOV word ptr ES:[BX + 0x34a],0x3
1008:818d  eb10             JMP 0x1008:819f
LAB_1008_8190:
1008:8190  8bdf             MOV BX,DI
1008:8192  8bc6             MOV AX,SI
1008:8194  03c6             ADD AX,SI
1008:8196  03d8             ADD BX,AX
1008:8198  26c7874a030100   MOV word ptr ES:[BX + 0x34a],0x1
LAB_1008_819f:
1008:819f  46               INC SI
1008:81a0  83fe13           CMP SI,0x13
1008:81a3  7eca             JLE 0x1008:816f
1008:81a5  8b7606           MOV SI,word ptr [BP + 0x6]
1008:81a8  e9ff01           JMP 0x1008:83aa
caseD_9:
1008:81ac  06               PUSH ES
1008:81ad  8b5e06           MOV BX,word ptr [BP + 0x6]
1008:81b0  53               PUSH BX
1008:81b1  26c41f           LES BX,ES:[BX]
1008:81b4  26ff5f2c         CALLF [BX + 0x2c]
1008:81b8  b80300           MOV AX,0x3
1008:81bb  c45e06           LES BX,[BP + 0x6]
1008:81be  2689877203       MOV word ptr ES:[BX + 0x372],AX
1008:81c3  2689877403       MOV word ptr ES:[BX + 0x374],AX
1008:81c8  ff368605         PUSH word ptr [0x586]
1008:81cc  26c45f04         LES BX,ES:[BX + 0x4]
1008:81d0  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:81d5  9ab25d1810       CALLF 0x1018:5db2
1008:81da  a30e04           MOV [0x40e],AX
1008:81dd  3d0100           CMP AX,0x1
1008:81e0  7c34             JL 0x1008:8216
1008:81e2  3d0400           CMP AX,0x4
1008:81e5  7f2f             JG 0x1008:8216
1008:81e7  8bd8             MOV BX,AX
1008:81e9  c1e305           SHL BX,0x5
1008:81ec  81c3f61f         ADD BX,0x1ff6
1008:81f0  8cd8             MOV AX,DS
LAB_1008_81f2:
1008:81f2  8bfb             MOV DI,BX
1008:81f4  be1204           MOV SI,0x412
1008:81f7  8ec0             MOV ES,AX
1008:81f9  1e               PUSH DS
1008:81fa  b9ffff           MOV CX,0xffff
1008:81fd  33c0             XOR AX,AX
1008:81ff  f2ae             SCASB.REPNE ES:DI
1008:8201  f7d1             NOT CX
1008:8203  2bf9             SUB DI,CX
1008:8205  87fe             XCHG SI,DI
1008:8207  1e               PUSH DS
1008:8208  06               PUSH ES
1008:8209  1f               POP DS
1008:820a  07               POP ES
1008:820b  d1e9             SHR CX,0x1
1008:820d  f3a5             MOVSW.REP ES:DI,SI
1008:820f  13c9             ADC CX,CX
1008:8211  f3a4             MOVSB.REP ES:DI,SI
1008:8213  1f               POP DS
1008:8214  eb13             JMP 0x1008:8229
LAB_1008_8216:
1008:8216  3d0500           CMP AX,0x5
1008:8219  7509             JNZ 0x1008:8224
1008:821b  bbb4c6           MOV BX,0xc6b4
1008:821e  b80810           MOV AX,0x1008
1008:8221  ebcf             JMP 0x1008:81f2
LAB_1008_8224:
1008:8224  c606120400       MOV byte ptr [0x412],0x0
LAB_1008_8229:
1008:8229  ff368805         PUSH word ptr [0x588]
1008:822d  c45e06           LES BX,[BP + 0x6]
1008:8230  26c45f04         LES BX,ES:[BX + 0x4]
1008:8234  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8239  9ab25d1810       CALLF 0x1018:5db2
1008:823e  a31004           MOV [0x410],AX
1008:8241  3d0100           CMP AX,0x1
1008:8244  7c34             JL 0x1008:827a
1008:8246  3d0400           CMP AX,0x4
1008:8249  7f2f             JG 0x1008:827a
1008:824b  8bd8             MOV BX,AX
1008:824d  c1e305           SHL BX,0x5
1008:8250  81c3f61f         ADD BX,0x1ff6
1008:8254  8cd8             MOV AX,DS
LAB_1008_8256:
1008:8256  8bfb             MOV DI,BX
1008:8258  be3204           MOV SI,0x432
1008:825b  8ec0             MOV ES,AX
1008:825d  1e               PUSH DS
1008:825e  b9ffff           MOV CX,0xffff
1008:8261  33c0             XOR AX,AX
1008:8263  f2ae             SCASB.REPNE ES:DI
1008:8265  f7d1             NOT CX
1008:8267  2bf9             SUB DI,CX
1008:8269  87fe             XCHG SI,DI
1008:826b  1e               PUSH DS
1008:826c  06               PUSH ES
1008:826d  1f               POP DS
1008:826e  07               POP ES
1008:826f  d1e9             SHR CX,0x1
1008:8271  f3a5             MOVSW.REP ES:DI,SI
1008:8273  13c9             ADC CX,CX
1008:8275  f3a4             MOVSB.REP ES:DI,SI
1008:8277  1f               POP DS
1008:8278  eb13             JMP 0x1008:828d
LAB_1008_827a:
1008:827a  3d0500           CMP AX,0x5
1008:827d  7509             JNZ 0x1008:8288
1008:827f  bbb4c6           MOV BX,0xc6b4
1008:8282  b80810           MOV AX,0x1008
1008:8285  ebcf             JMP 0x1008:8256
LAB_1008_8288:
1008:8288  c606320400       MOV byte ptr [0x432],0x0
LAB_1008_828d:
1008:828d  833e540401       CMP word ptr [0x454],0x1
1008:8292  0f85c2fe         JNZ 0x1008:8158
1008:8296  b80100           MOV AX,0x1
1008:8299  c45e06           LES BX,[BP + 0x6]
1008:829c  268987a603       MOV word ptr ES:[BX + 0x3a6],AX
1008:82a1  268987a803       MOV word ptr ES:[BX + 0x3a8],AX
1008:82a6  e9affe           JMP 0x1008:8158
caseD_a:
1008:82aa  33c9             XOR CX,CX
1008:82ac  8b7e06           MOV DI,word ptr [BP + 0x6]
1008:82af  8d854a03         LEA AX,[DI + 0x34a]
1008:82b3  8cc2             MOV DX,ES
1008:82b5  8bd8             MOV BX,AX
1008:82b7  8eda             MOV DS,DX
LAB_1008_82b9:
1008:82b9  833f04           CMP word ptr [BX],0x4
1008:82bc  7d23             JGE 0x1008:82e1
1008:82be  c7070000         MOV word ptr [BX],0x0
1008:82c2  83f92a           CMP CX,0x2a
1008:82c5  7509             JNZ 0x1008:82d0
1008:82c7  2683bdf60000     CMP word ptr ES:[DI + 0xf6],0x0
1008:82cd  eb0c             JMP 0x1008:82db
LAB_1008_82d0:
1008:82d0  83f92b           CMP CX,0x2b
1008:82d3  750c             JNZ 0x1008:82e1
1008:82d5  2683bd080100     CMP word ptr ES:[DI + 0x108],0x0
LAB_1008_82db:
1008:82db  7404             JZ 0x1008:82e1
1008:82dd  c7070200         MOV word ptr [BX],0x2
LAB_1008_82e1:
1008:82e1  83c302           ADD BX,0x2
1008:82e4  41               INC CX
1008:82e5  83f943           CMP CX,0x43
1008:82e8  7ecf             JLE 0x1008:82b9
1008:82ea  bb3400           MOV BX,0x34
1008:82ed  8e5e08           MOV DS,word ptr [BP + 0x8]
LAB_1008_82f0:
1008:82f0  8d4fcc           LEA CX,[BX + -0x34]
1008:82f3  b80100           MOV AX,0x1
1008:82f6  d3e0             SHL AX,CL
1008:82f8  8946fc           MOV word ptr [BP + -0x4],AX
1008:82fb  36833e6a0300     CMP word ptr SS:[0x36a],0x0
1008:8301  7417             JZ 0x1008:831a
1008:8303  85858401         TEST word ptr [DI + 0x184],AX
1008:8307  7411             JZ 0x1008:831a
1008:8309  8bf7             MOV SI,DI
1008:830b  8bc3             MOV AX,BX
1008:830d  03c3             ADD AX,BX
1008:830f  03f0             ADD SI,AX
1008:8311  c7844a030200     MOV word ptr [SI + 0x34a],0x2
1008:8317  eb0f             JMP 0x1008:8328
LAB_1008_831a:
1008:831a  8bf7             MOV SI,DI
1008:831c  8bc3             MOV AX,BX
1008:831e  03c3             ADD AX,BX
1008:8320  03f0             ADD SI,AX
1008:8322  c7844a030000     MOV word ptr [SI + 0x34a],0x0
LAB_1008_8328:
1008:8328  43               INC BX
1008:8329  83fb43           CMP BX,0x43
1008:832c  7ec2             JLE 0x1008:82f0
1008:832e  8b7606           MOV SI,word ptr [BP + 0x6]
1008:8331  c78454030100     MOV word ptr [SI + 0x354],0x1
1008:8337  16               PUSH SS
1008:8338  1f               POP DS
1008:8339  e99800           JMP 0x1008:83d4
caseD_b:
1008:833c  33c9             XOR CX,CX
1008:833e  8b7e06           MOV DI,word ptr [BP + 0x6]
1008:8341  8d854a03         LEA AX,[DI + 0x34a]
1008:8345  8cc2             MOV DX,ES
1008:8347  8bd8             MOV BX,AX
1008:8349  8eda             MOV DS,DX
LAB_1008_834b:
1008:834b  833f04           CMP word ptr [BX],0x4
1008:834e  7d23             JGE 0x1008:8373
1008:8350  c7070000         MOV word ptr [BX],0x0
1008:8354  83f92c           CMP CX,0x2c
1008:8357  7509             JNZ 0x1008:8362
1008:8359  2683bdf60000     CMP word ptr ES:[DI + 0xf6],0x0
1008:835f  eb0c             JMP 0x1008:836d
LAB_1008_8362:
1008:8362  83f92d           CMP CX,0x2d
1008:8365  750c             JNZ 0x1008:8373
1008:8367  2683bd080100     CMP word ptr ES:[DI + 0x108],0x0
LAB_1008_836d:
1008:836d  7404             JZ 0x1008:8373
1008:836f  c7070200         MOV word ptr [BX],0x2
LAB_1008_8373:
1008:8373  83c302           ADD BX,0x2
1008:8376  41               INC CX
1008:8377  83f943           CMP CX,0x43
1008:837a  7ecf             JLE 0x1008:834b
1008:837c  e9d7fd           JMP 0x1008:8156
caseD_c:
1008:8380  06               PUSH ES
1008:8381  56               PUSH SI
1008:8382  26c41c           LES BX,ES:[SI]
1008:8385  895ef6           MOV word ptr [BP + -0xa],BX
1008:8388  8c46f8           MOV word ptr [BP + -0x8],ES
1008:838b  26ff9fc800       CALLF [BX + 0xc8]
1008:8390  ff7608           PUSH word ptr [BP + 0x8]
1008:8393  56               PUSH SI
1008:8394  c45ef6           LES BX,[BP + -0xa]
1008:8397  26ff5f2c         CALLF [BX + 0x2c]
1008:839b  b80200           MOV AX,0x2
LAB_1008_839e:
1008:839e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:83a1  b91400           MOV CX,0x14
1008:83a4  8dbc7603         LEA DI,[SI + 0x376]
1008:83a8  f3ab             STOSW.REP ES:DI
LAB_1008_83aa:
1008:83aa  833e540401       CMP word ptr [0x454],0x1
1008:83af  7523             JNZ 0x1008:83d4
1008:83b1  eb14             JMP 0x1008:83c7
caseD_d:
1008:83b4  06               PUSH ES
1008:83b5  56               PUSH SI
1008:83b6  26c41c           LES BX,ES:[SI]
1008:83b9  26ff5f30         CALLF [BX + 0x30]
LAB_1008_83bd:
1008:83bd  833e540401       CMP word ptr [0x454],0x1
1008:83c2  7510             JNZ 0x1008:83d4
1008:83c4  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_83c7:
1008:83c7  b80100           MOV AX,0x1
1008:83ca  268984a603       MOV word ptr ES:[SI + 0x3a6],AX
1008:83cf  268984a803       MOV word ptr ES:[SI + 0x3a8],AX
LAB_1008_83d4:
1008:83d4  6a00             PUSH 0x0
1008:83d6  ff7608           PUSH word ptr [BP + 0x8]
1008:83d9  56               PUSH SI
1008:83da  8e4608           MOV ES,word ptr [BP + 0x8]
1008:83dd  26c41c           LES BX,ES:[SI]
1008:83e0  26ff5f34         CALLF [BX + 0x34]
LAB_1008_83e4:
1008:83e4  8e4608           MOV ES,word ptr [BP + 0x8]
1008:83e7  b80200           MOV AX,0x2
1008:83ea  268984d203       MOV word ptr ES:[SI + 0x3d2],AX
1008:83ef  268984d403       MOV word ptr ES:[SI + 0x3d4],AX
1008:83f4  833e700200       CMP word ptr [0x270],0x0
1008:83f9  740f             JZ 0x1008:840a
1008:83fb  3826be03         CMP byte ptr [0x3be],AH
1008:83ff  7409             JZ 0x1008:840a
1008:8401  26c784aa030100   MOV word ptr ES:[SI + 0x3aa],0x1
1008:8408  eb07             JMP 0x1008:8411
LAB_1008_840a:
1008:840a  26c784aa030000   MOV word ptr ES:[SI + 0x3aa],0x0
LAB_1008_8411:
1008:8411  33ff             XOR DI,DI
1008:8413  8d844a03         LEA AX,[SI + 0x34a]
1008:8417  8c46fc           MOV word ptr [BP + -0x4],ES
1008:841a  8bf0             MOV SI,AX
LAB_1008_841c:
1008:841c  8e46fc           MOV ES,word ptr [BP + -0x4]
1008:841f  268b04           MOV AX,word ptr ES:[SI]
1008:8422  8d9ce8fe         LEA BX,[SI + 0xfee8]
1008:8426  263907           CMP word ptr ES:[BX],AX
1008:8429  740e             JZ 0x1008:8439
1008:842b  57               PUSH DI
1008:842c  50               PUSH AX
1008:842d  c45e06           LES BX,[BP + 0x6]
1008:8430  06               PUSH ES
1008:8431  53               PUSH BX
1008:8432  26c41f           LES BX,ES:[BX]
1008:8435  26ff5f58         CALLF [BX + 0x58]
LAB_1008_8439:
1008:8439  83c602           ADD SI,0x2
1008:843c  47               INC DI
1008:843d  83ff46           CMP DI,0x46
1008:8440  7cda             JL 0x1008:841c
1008:8442  5e               POP SI
1008:8443  5f               POP DI
1008:8444  c9               LEAVE
1008:8445  ca0600           RETF 0x6

; ==== game_RefreshHud ====
1008:8448  c8080000         ENTER 0x8,0x0
1008:844c  57               PUSH DI
1008:844d  56               PUSH SI
1008:844e  8b7e06           MOV DI,word ptr [BP + 0x6]
1008:8451  ff367405         PUSH word ptr [0x574]
1008:8455  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8458  26c45d04         LES BX,ES:[DI + 0x4]
1008:845c  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8461  9ab25d1810       CALLF 0x1018:5db2
1008:8466  8946f8           MOV word ptr [BP + -0x8],AX
1008:8469  8e4608           MOV ES,word ptr [BP + 0x8]
1008:846c  26c7854a030200   MOV word ptr ES:[DI + 0x34a],0x2
1008:8473  be0100           MOV SI,0x1
1008:8476  8d854c03         LEA AX,[DI + 0x34c]
1008:847a  8c46fc           MOV word ptr [BP + -0x4],ES
1008:847d  8976fe           MOV word ptr [BP + -0x2],SI
1008:8480  8bf0             MOV SI,AX
1008:8482  8b7efe           MOV DI,word ptr [BP + -0x2]
LAB_1008_8485:
1008:8485  8e46fc           MOV ES,word ptr [BP + -0x4]
1008:8488  26833c04         CMP word ptr ES:[SI],0x4
1008:848c  7d6b             JGE 0x1008:84f9
1008:848e  83ff03           CMP DI,0x3
1008:8491  7521             JNZ 0x1008:84b4
1008:8493  ff368005         PUSH word ptr [0x580]
1008:8497  ff76f8           PUSH word ptr [BP + -0x8]
1008:849a  c45e06           LES BX,[BP + 0x6]
1008:849d  26c45f04         LES BX,ES:[BX + 0x4]
1008:84a1  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:84a6  9a4e5d1810       CALLF 0x1018:5d4e
1008:84ab  0bc0             OR AX,AX
1008:84ad  7f32             JG 0x1008:84e1
LAB_1008_84af:
1008:84af  33c0             XOR AX,AX
1008:84b1  eb40             JMP 0x1008:84f3
LAB_1008_84b4:
1008:84b4  83ff06           CMP DI,0x6
1008:84b7  7507             JNZ 0x1008:84c0
1008:84b9  ff368205         PUSH word ptr [0x582]
1008:84bd  eb0a             JMP 0x1008:84c9
LAB_1008_84c0:
1008:84c0  83ff09           CMP DI,0x9
1008:84c3  7521             JNZ 0x1008:84e6
1008:84c5  ff368405         PUSH word ptr [0x584]
LAB_1008_84c9:
1008:84c9  ff76f8           PUSH word ptr [BP + -0x8]
1008:84cc  c45e06           LES BX,[BP + 0x6]
1008:84cf  26c45f04         LES BX,ES:[BX + 0x4]
1008:84d3  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:84d8  9a4e5d1810       CALLF 0x1018:5d4e
1008:84dd  0bc0             OR AX,AX
1008:84df  7ece             JLE 0x1008:84af
LAB_1008_84e1:
1008:84e1  b80200           MOV AX,0x2
1008:84e4  eb0d             JMP 0x1008:84f3
LAB_1008_84e6:
1008:84e6  8d9ca8fd         LEA BX,[SI + 0xfda8]
1008:84ea  26833f01         CMP word ptr ES:[BX],0x1
1008:84ee  1bc0             SBB AX,AX
1008:84f0  050200           ADD AX,0x2
LAB_1008_84f3:
1008:84f3  8e46fc           MOV ES,word ptr [BP + -0x4]
1008:84f6  268904           MOV word ptr ES:[SI],AX
LAB_1008_84f9:
1008:84f9  83c602           ADD SI,0x2
1008:84fc  47               INC DI
1008:84fd  83ff0b           CMP DI,0xb
1008:8500  7e83             JLE 0x1008:8485
1008:8502  8b7606           MOV SI,word ptr [BP + 0x6]
1008:8505  6633c0           XOR EAX,EAX
1008:8508  8e4608           MOV ES,word ptr [BP + 0x8]
1008:850b  66b902000000     MOV ECX,0x2
1008:8511  8dbc6203         LEA DI,[SI + 0x362]
1008:8515  f366ab           STOSD.REP ES:DI
1008:8518  b92100           MOV CX,0x21
1008:851b  8dbc6a03         LEA DI,[SI + 0x36a]
1008:851f  f3ab             STOSW.REP ES:DI
1008:8521  b93100           MOV CX,0x31
1008:8524  8bf1             MOV SI,CX
1008:8526  c57e06           LDS DI,[BP + 0x6]
LAB_1008_8529:
1008:8529  8bc6             MOV AX,SI
1008:852b  2b858a01         SUB AX,word ptr [DI + 0x18a]
1008:852f  3d3000           CMP AX,0x30
1008:8532  7510             JNZ 0x1008:8544
1008:8534  8bdf             MOV BX,DI
1008:8536  8bc6             MOV AX,SI
1008:8538  03c6             ADD AX,SI
1008:853a  03d8             ADD BX,AX
1008:853c  c7874a030100     MOV word ptr [BX + 0x34a],0x1
1008:8542  eb0e             JMP 0x1008:8552
LAB_1008_8544:
1008:8544  8bdf             MOV BX,DI
1008:8546  8bc6             MOV AX,SI
1008:8548  03c6             ADD AX,SI
1008:854a  03d8             ADD BX,AX
1008:854c  c7874a030000     MOV word ptr [BX + 0x34a],0x0
LAB_1008_8552:
1008:8552  46               INC SI
1008:8553  83fe32           CMP SI,0x32
1008:8556  7ed1             JLE 0x1008:8529
1008:8558  bb3400           MOV BX,0x34
LAB_1008_855b:
1008:855b  8d4fcc           LEA CX,[BX + -0x34]
1008:855e  b80100           MOV AX,0x1
1008:8561  d3e0             SHL AX,CL
1008:8563  8946fc           MOV word ptr [BP + -0x4],AX
1008:8566  36833e6a0300     CMP word ptr SS:[0x36a],0x0
1008:856c  7416             JZ 0x1008:8584
1008:856e  85858401         TEST word ptr [DI + 0x184],AX
1008:8572  7410             JZ 0x1008:8584
1008:8574  8bf7             MOV SI,DI
1008:8576  8bc3             MOV AX,BX
1008:8578  03c3             ADD AX,BX
1008:857a  03f0             ADD SI,AX
1008:857c  c7844a030200     MOV word ptr [SI + 0x34a],0x2
1008:8582  eb0e             JMP 0x1008:8592
LAB_1008_8584:
1008:8584  8bf7             MOV SI,DI
1008:8586  8bc3             MOV AX,BX
1008:8588  03c3             ADD AX,BX
1008:858a  03f0             ADD SI,AX
1008:858c  c7844a030000     MOV word ptr [SI + 0x34a],0x0
LAB_1008_8592:
1008:8592  43               INC BX
1008:8593  83fb43           CMP BX,0x43
1008:8596  7ec3             JLE 0x1008:855b
1008:8598  16               PUSH SS
1008:8599  1f               POP DS
1008:859a  5e               POP SI
1008:859b  5f               POP DI
1008:859c  c9               LEAVE
1008:859d  ca0400           RETF 0x4

; ==== game_ResetControlStates ====
1008:85a0  55               PUSH BP
1008:85a1  8bec             MOV BP,SP
1008:85a3  57               PUSH DI
1008:85a4  56               PUSH SI
1008:85a5  c47e06           LES DI,[BP + 0x6]
1008:85a8  33c9             XOR CX,CX
1008:85aa  8bc7             MOV AX,DI
1008:85ac  8cc2             MOV DX,ES
1008:85ae  054a03           ADD AX,0x34a
1008:85b1  8bd8             MOV BX,AX
1008:85b3  8eda             MOV DS,DX
LAB_1008_85b5:
1008:85b5  833f04           CMP word ptr [BX],0x4
1008:85b8  7d22             JGE 0x1008:85dc
1008:85ba  8db7a8fd         LEA SI,[BX + 0xfda8]
1008:85be  833c00           CMP word ptr [SI],0x0
1008:85c1  7415             JZ 0x1008:85d8
1008:85c3  83f903           CMP CX,0x3
1008:85c6  7410             JZ 0x1008:85d8
1008:85c8  83f906           CMP CX,0x6
1008:85cb  740b             JZ 0x1008:85d8
1008:85cd  83f909           CMP CX,0x9
1008:85d0  7406             JZ 0x1008:85d8
1008:85d2  c7070200         MOV word ptr [BX],0x2
1008:85d6  eb04             JMP 0x1008:85dc
LAB_1008_85d8:
1008:85d8  c7070000         MOV word ptr [BX],0x0
LAB_1008_85dc:
1008:85dc  83c302           ADD BX,0x2
1008:85df  41               INC CX
1008:85e0  83f943           CMP CX,0x43
1008:85e3  7ed0             JLE 0x1008:85b5
1008:85e5  16               PUSH SS
1008:85e6  1f               POP DS
1008:85e7  2683bd8a0100     CMP word ptr ES:[DI + 0x18a],0x0
1008:85ed  740e             JZ 0x1008:85fd
1008:85ef  268b9d8a01       MOV BX,word ptr ES:[DI + 0x18a]
1008:85f4  03db             ADD BX,BX
1008:85f6  26c781aa030100   MOV word ptr ES:[BX + DI + 0x3aa],0x1
LAB_1008_85fd:
1008:85fd  5e               POP SI
1008:85fe  5f               POP DI
1008:85ff  c9               LEAVE
1008:8600  ca0400           RETF 0x4

; ==== FUN_1008_8604 ====
1008:8604  c8220000         ENTER 0x22,0x0
1008:8608  57               PUSH DI
1008:8609  56               PUSH SI
1008:860a  833e740500       CMP word ptr [0x574],0x0
1008:860f  0f849605         JZ 0x1008:8ba9
1008:8613  ff367405         PUSH word ptr [0x574]
1008:8617  c45e06           LES BX,[BP + 0x6]
1008:861a  26c45f04         LES BX,ES:[BX + 0x4]
1008:861e  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8623  9ab25d1810       CALLF 0x1018:5db2
1008:8628  8bf0             MOV SI,AX
1008:862a  837e0a00         CMP word ptr [BP + 0xa],0x0
1008:862e  7506             JNZ 0x1008:8636
1008:8630  39065204         CMP word ptr [0x452],AX
1008:8634  7449             JZ 0x1008:867f
LAB_1008_8636:
1008:8636  a35204           MOV [0x452],AX
1008:8639  0bf0             OR SI,AX
1008:863b  7e31             JLE 0x1008:866e
1008:863d  83fe04           CMP SI,0x4
1008:8640  7f2c             JG 0x1008:866e
1008:8642  8bd8             MOV BX,AX
1008:8644  c1e305           SHL BX,0x5
1008:8647  81c3f61f         ADD BX,0x1ff6
1008:864b  8cda             MOV DX,DS
1008:864d  8bfb             MOV DI,BX
1008:864f  bef61f           MOV SI,0x1ff6
1008:8652  8ec2             MOV ES,DX
1008:8654  1e               PUSH DS
1008:8655  b9ffff           MOV CX,0xffff
1008:8658  33c0             XOR AX,AX
1008:865a  f2ae             SCASB.REPNE ES:DI
1008:865c  f7d1             NOT CX
1008:865e  2bf9             SUB DI,CX
1008:8660  87fe             XCHG SI,DI
1008:8662  d1e9             SHR CX,0x1
1008:8664  f3a5             MOVSW.REP ES:DI,SI
1008:8666  13c9             ADC CX,CX
1008:8668  f3a4             MOVSB.REP ES:DI,SI
1008:866a  1f               POP DS
1008:866b  eb06             JMP 0x1008:8673
LAB_1008_866e:
1008:866e  c606f61f00       MOV byte ptr [0x1ff6],0x0
LAB_1008_8673:
1008:8673  b8ffff           MOV AX,0xffff
1008:8676  a35804           MOV [0x458],AX
1008:8679  a35a04           MOV [0x45a],AX
1008:867c  a35c04           MOV [0x45c],AX
LAB_1008_867f:
1008:867f  ff368005         PUSH word ptr [0x580]
1008:8683  ff365204         PUSH word ptr [0x452]
1008:8687  c45e06           LES BX,[BP + 0x6]
1008:868a  26c45f04         LES BX,ES:[BX + 0x4]
1008:868e  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8693  9a4e5d1810       CALLF 0x1018:5d4e
1008:8698  8bf0             MOV SI,AX
1008:869a  837e0a00         CMP word ptr [BP + 0xa],0x0
1008:869e  7506             JNZ 0x1008:86a6
1008:86a0  39065804         CMP word ptr [0x458],AX
1008:86a4  7423             JZ 0x1008:86c9
LAB_1008_86a6:
1008:86a6  a35804           MOV [0x458],AX
1008:86a9  83fe01           CMP SI,0x1
1008:86ac  7e16             JLE 0x1008:86c4
1008:86ae  50               PUSH AX
1008:86af  680810           PUSH 0x1008
1008:86b2  68bac6           PUSH -0x3946
1008:86b5  1e               PUSH DS
1008:86b6  680821           PUSH 0x2108
1008:86b9  9ac6070010       CALLF 0x1000:07c6
1008:86be  83c40a           ADD SP,0xa
1008:86c1  eb06             JMP 0x1008:86c9
LAB_1008_86c4:
1008:86c4  c606082100       MOV byte ptr [0x2108],0x0
LAB_1008_86c9:
1008:86c9  ff368405         PUSH word ptr [0x584]
1008:86cd  ff365204         PUSH word ptr [0x452]
1008:86d1  c45e06           LES BX,[BP + 0x6]
1008:86d4  26c45f04         LES BX,ES:[BX + 0x4]
1008:86d8  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:86dd  9a4e5d1810       CALLF 0x1018:5d4e
1008:86e2  8bf0             MOV SI,AX
1008:86e4  837e0a00         CMP word ptr [BP + 0xa],0x0
1008:86e8  7506             JNZ 0x1008:86f0
1008:86ea  39065a04         CMP word ptr [0x45a],AX
1008:86ee  7423             JZ 0x1008:8713
LAB_1008_86f0:
1008:86f0  a35a04           MOV [0x45a],AX
1008:86f3  83fe01           CMP SI,0x1
1008:86f6  7e16             JLE 0x1008:870e
1008:86f8  50               PUSH AX
1008:86f9  680810           PUSH 0x1008
1008:86fc  68bac6           PUSH -0x3946
1008:86ff  1e               PUSH DS
1008:8700  681821           PUSH 0x2118
1008:8703  9ac6070010       CALLF 0x1000:07c6
1008:8708  83c40a           ADD SP,0xa
1008:870b  eb06             JMP 0x1008:8713
LAB_1008_870e:
1008:870e  c606182100       MOV byte ptr [0x2118],0x0
LAB_1008_8713:
1008:8713  ff368205         PUSH word ptr [0x582]
1008:8717  ff365204         PUSH word ptr [0x452]
1008:871b  c45e06           LES BX,[BP + 0x6]
1008:871e  26c45f04         LES BX,ES:[BX + 0x4]
1008:8722  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8727  9a4e5d1810       CALLF 0x1018:5d4e
1008:872c  8bf0             MOV SI,AX
1008:872e  837e0a00         CMP word ptr [BP + 0xa],0x0
1008:8732  7509             JNZ 0x1008:873d
1008:8734  8946e6           MOV word ptr [BP + -0x1a],AX
1008:8737  39065c04         CMP word ptr [0x45c],AX
1008:873b  7429             JZ 0x1008:8766
LAB_1008_873d:
1008:873d  a35c04           MOV [0x45c],AX
1008:8740  83fe01           CMP SI,0x1
1008:8743  7e19             JLE 0x1008:875e
1008:8745  8946e6           MOV word ptr [BP + -0x1a],AX
1008:8748  50               PUSH AX
1008:8749  680810           PUSH 0x1008
1008:874c  68bac6           PUSH -0x3946
1008:874f  1e               PUSH DS
1008:8750  682821           PUSH 0x2128
1008:8753  9ac6070010       CALLF 0x1000:07c6
1008:8758  83c40a           ADD SP,0xa
1008:875b  eb09             JMP 0x1008:8766
LAB_1008_875e:
1008:875e  8976e6           MOV word ptr [BP + -0x1a],SI
1008:8761  c606282100       MOV byte ptr [0x2128],0x0
LAB_1008_8766:
1008:8766  ff367005         PUSH word ptr [0x570]
1008:876a  c45e06           LES BX,[BP + 0x6]
1008:876d  26c45f04         LES BX,ES:[BX + 0x4]
1008:8771  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8776  9ab25d1810       CALLF 0x1018:5db2
1008:877b  a35404           MOV [0x454],AX
1008:877e  3d0100           CMP AX,0x1
1008:8781  7569             JNZ 0x1008:87ec
1008:8783  ff367205         PUSH word ptr [0x572]
1008:8787  c45e06           LES BX,[BP + 0x6]
1008:878a  26c45f04         LES BX,ES:[BX + 0x4]
1008:878e  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8793  9ab25d1810       CALLF 0x1018:5db2
1008:8798  8946e6           MOV word ptr [BP + -0x1a],AX
1008:879b  a15604           MOV AX,[0x456]
1008:879e  3946e6           CMP word ptr [BP + -0x1a],AX
1008:87a1  7449             JZ 0x1008:87ec
1008:87a3  8b46e6           MOV AX,word ptr [BP + -0x1a]
1008:87a6  a35604           MOV [0x456],AX
1008:87a9  48               DEC AX
1008:87aa  752a             JNZ 0x1008:87d6
1008:87ac  bbbec6           MOV BX,0xc6be
1008:87af  b80810           MOV AX,0x1008
1008:87b2  8bfb             MOV DI,BX
1008:87b4  be6005           MOV SI,0x560
1008:87b7  8ec0             MOV ES,AX
1008:87b9  1e               PUSH DS
1008:87ba  b9ffff           MOV CX,0xffff
1008:87bd  33c0             XOR AX,AX
1008:87bf  f2ae             SCASB.REPNE ES:DI
1008:87c1  f7d1             NOT CX
1008:87c3  2bf9             SUB DI,CX
1008:87c5  87fe             XCHG SI,DI
1008:87c7  1e               PUSH DS
1008:87c8  06               PUSH ES
1008:87c9  1f               POP DS
1008:87ca  07               POP ES
1008:87cb  d1e9             SHR CX,0x1
1008:87cd  f3a5             MOVSW.REP ES:DI,SI
1008:87cf  13c9             ADC CX,CX
1008:87d1  f3a4             MOVSB.REP ES:DI,SI
1008:87d3  1f               POP DS
1008:87d4  eb16             JMP 0x1008:87ec
LAB_1008_87d6:
1008:87d6  ff365604         PUSH word ptr [0x456]
1008:87da  680810           PUSH 0x1008
1008:87dd  68bac6           PUSH -0x3946
1008:87e0  1e               PUSH DS
1008:87e1  686005           PUSH 0x560
1008:87e4  9ac6070010       CALLF 0x1000:07c6
1008:87e9  83c40a           ADD SP,0xa
LAB_1008_87ec:
1008:87ec  66c746f001001000 MOV dword ptr [BP + -0x10],0x100001
1008:87f4  bf0400           MOV DI,0x4
1008:87f7  8b7606           MOV SI,word ptr [BP + 0x6]
LAB_1008_87fa:
1008:87fa  ff367605         PUSH word ptr [0x576]
1008:87fe  ff76f0           PUSH word ptr [BP + -0x10]
1008:8801  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8804  26c45c04         LES BX,ES:[SI + 0x4]
1008:8808  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:880d  9a4e5d1810       CALLF 0x1018:5d4e
1008:8812  b9e803           MOV CX,0x3e8
1008:8815  f7e9             IMUL CX
1008:8817  8946fc           MOV word ptr [BP + -0x4],AX
1008:881a  8956fe           MOV word ptr [BP + -0x2],DX
1008:881d  ff367805         PUSH word ptr [0x578]
1008:8821  ff76f0           PUSH word ptr [BP + -0x10]
1008:8824  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8827  26c45c04         LES BX,ES:[SI + 0x4]
1008:882b  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8830  9a4e5d1810       CALLF 0x1018:5d4e
1008:8835  b92c01           MOV CX,0x12c
1008:8838  f7e9             IMUL CX
1008:883a  8946f8           MOV word ptr [BP + -0x8],AX
1008:883d  8956fa           MOV word ptr [BP + -0x6],DX
1008:8840  ff367a05         PUSH word ptr [0x57a]
1008:8844  ff76f0           PUSH word ptr [BP + -0x10]
1008:8847  8e4608           MOV ES,word ptr [BP + 0x8]
1008:884a  26c45c04         LES BX,ES:[SI + 0x4]
1008:884e  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8853  9a4e5d1810       CALLF 0x1018:5d4e
1008:8858  b96400           MOV CX,0x64
1008:885b  f7e9             IMUL CX
1008:885d  8946f4           MOV word ptr [BP + -0xc],AX
1008:8860  8956f6           MOV word ptr [BP + -0xa],DX
1008:8863  ff367c05         PUSH word ptr [0x57c]
1008:8867  ff76f0           PUSH word ptr [BP + -0x10]
1008:886a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:886d  26c45c04         LES BX,ES:[SI + 0x4]
1008:8871  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8876  9a4e5d1810       CALLF 0x1018:5d4e
1008:887b  b96400           MOV CX,0x64
1008:887e  f7e9             IMUL CX
1008:8880  8946e8           MOV word ptr [BP + -0x18],AX
1008:8883  8956ea           MOV word ptr [BP + -0x16],DX
1008:8886  ff367e05         PUSH word ptr [0x57e]
1008:888a  ff76f0           PUSH word ptr [BP + -0x10]
1008:888d  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8890  26c45c04         LES BX,ES:[SI + 0x4]
1008:8894  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8899  9a4e5d1810       CALLF 0x1018:5d4e
1008:889e  b91027           MOV CX,0x2710
1008:88a1  f7e9             IMUL CX
1008:88a3  0346e8           ADD AX,word ptr [BP + -0x18]
1008:88a6  1356ea           ADC DX,word ptr [BP + -0x16]
1008:88a9  0346f4           ADD AX,word ptr [BP + -0xc]
1008:88ac  1356f6           ADC DX,word ptr [BP + -0xa]
1008:88af  0346f8           ADD AX,word ptr [BP + -0x8]
1008:88b2  1356fa           ADC DX,word ptr [BP + -0x6]
1008:88b5  0346fc           ADD AX,word ptr [BP + -0x4]
1008:88b8  1356fe           ADC DX,word ptr [BP + -0x2]
1008:88bb  8946ec           MOV word ptr [BP + -0x14],AX
1008:88be  8956ee           MOV word ptr [BP + -0x12],DX
1008:88c1  837e0a00         CMP word ptr [BP + 0xa],0x0
1008:88c5  750b             JNZ 0x1008:88d2
1008:88c7  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1008:88cb  663985cc20       CMP dword ptr [DI + 0x20cc],EAX
1008:88d0  7437             JZ 0x1008:8909
LAB_1008_88d2:
1008:88d2  668b46fc         MOV EAX,dword ptr [BP + -0x4]
1008:88d6  8b56fe           MOV DX,word ptr [BP + -0x2]
1008:88d9  668985cc20       MOV dword ptr [DI + 0x20cc],EAX
1008:88de  6a0a             PUSH 0xa
1008:88e0  8b4ef2           MOV CX,word ptr [BP + -0xe]
1008:88e3  81c13821         ADD CX,0x2138
1008:88e7  1e               PUSH DS
1008:88e8  51               PUSH CX
1008:88e9  52               PUSH DX
1008:88ea  50               PUSH AX
1008:88eb  894ee4           MOV word ptr [BP + -0x1c],CX
1008:88ee  9a70800010       CALLF 0x1000:8070
1008:88f3  83c40a           ADD SP,0xa
1008:88f6  1e               PUSH DS
1008:88f7  ff76e4           PUSH word ptr [BP + -0x1c]
1008:88fa  ff7608           PUSH word ptr [BP + 0x8]
1008:88fd  56               PUSH SI
1008:88fe  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8901  26c41c           LES BX,ES:[SI]
1008:8904  26ff9fbc00       CALLF [BX + 0xbc]
LAB_1008_8909:
1008:8909  837e0a00         CMP word ptr [BP + 0xa],0x0
1008:890d  750b             JNZ 0x1008:891a
1008:890f  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1008:8913  663985e020       CMP dword ptr [DI + 0x20e0],EAX
1008:8918  7437             JZ 0x1008:8951
LAB_1008_891a:
1008:891a  668b46f8         MOV EAX,dword ptr [BP + -0x8]
1008:891e  8b56fa           MOV DX,word ptr [BP + -0x6]
1008:8921  668985e020       MOV dword ptr [DI + 0x20e0],EAX
1008:8926  6a0a             PUSH 0xa
1008:8928  8b4ef2           MOV CX,word ptr [BP + -0xe]
1008:892b  81c18821         ADD CX,0x2188
1008:892f  1e               PUSH DS
1008:8930  51               PUSH CX
1008:8931  52               PUSH DX
1008:8932  50               PUSH AX
1008:8933  894ee2           MOV word ptr [BP + -0x1e],CX
1008:8936  9a70800010       CALLF 0x1000:8070
1008:893b  83c40a           ADD SP,0xa
1008:893e  1e               PUSH DS
1008:893f  ff76e2           PUSH word ptr [BP + -0x1e]
1008:8942  ff7608           PUSH word ptr [BP + 0x8]
1008:8945  56               PUSH SI
1008:8946  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8949  26c41c           LES BX,ES:[SI]
1008:894c  26ff9fbc00       CALLF [BX + 0xbc]
LAB_1008_8951:
1008:8951  837e0a00         CMP word ptr [BP + 0xa],0x0
1008:8955  750b             JNZ 0x1008:8962
1008:8957  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1008:895b  663985f420       CMP dword ptr [DI + 0x20f4],EAX
1008:8960  7437             JZ 0x1008:8999
LAB_1008_8962:
1008:8962  668b46f4         MOV EAX,dword ptr [BP + -0xc]
1008:8966  8b56f6           MOV DX,word ptr [BP + -0xa]
1008:8969  668985f420       MOV dword ptr [DI + 0x20f4],EAX
1008:896e  6a0a             PUSH 0xa
1008:8970  8b4ef2           MOV CX,word ptr [BP + -0xe]
1008:8973  81c1d821         ADD CX,0x21d8
1008:8977  1e               PUSH DS
1008:8978  51               PUSH CX
1008:8979  52               PUSH DX
1008:897a  50               PUSH AX
1008:897b  894ee0           MOV word ptr [BP + -0x20],CX
1008:897e  9a70800010       CALLF 0x1000:8070
1008:8983  83c40a           ADD SP,0xa
1008:8986  1e               PUSH DS
1008:8987  ff76e0           PUSH word ptr [BP + -0x20]
1008:898a  ff7608           PUSH word ptr [BP + 0x8]
1008:898d  56               PUSH SI
1008:898e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8991  26c41c           LES BX,ES:[SI]
1008:8994  26ff9fbc00       CALLF [BX + 0xbc]
LAB_1008_8999:
1008:8999  837e0a00         CMP word ptr [BP + 0xa],0x0
1008:899d  750b             JNZ 0x1008:89aa
1008:899f  668b46ec         MOV EAX,dword ptr [BP + -0x14]
1008:89a3  663985b820       CMP dword ptr [DI + 0x20b8],EAX
1008:89a8  7433             JZ 0x1008:89dd
LAB_1008_89aa:
1008:89aa  6a0a             PUSH 0xa
1008:89ac  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:89af  052822           ADD AX,0x2228
1008:89b2  1e               PUSH DS
1008:89b3  50               PUSH AX
1008:89b4  668b4eec         MOV ECX,dword ptr [BP + -0x14]
1008:89b8  66898db820       MOV dword ptr [DI + 0x20b8],ECX
1008:89bd  6651             PUSH ECX
1008:89bf  8946de           MOV word ptr [BP + -0x22],AX
1008:89c2  9a70800010       CALLF 0x1000:8070
1008:89c7  83c40a           ADD SP,0xa
1008:89ca  1e               PUSH DS
1008:89cb  ff76de           PUSH word ptr [BP + -0x22]
1008:89ce  ff7608           PUSH word ptr [BP + 0x8]
1008:89d1  56               PUSH SI
1008:89d2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:89d5  26c41c           LES BX,ES:[SI]
1008:89d8  26ff9fbc00       CALLF [BX + 0xbc]
LAB_1008_89dd:
1008:89dd  8346f210         ADD word ptr [BP + -0xe],0x10
1008:89e1  ff46f0           INC word ptr [BP + -0x10]
1008:89e4  83c704           ADD DI,0x4
1008:89e7  83ff10           CMP DI,0x10
1008:89ea  0f8e0cfe         JLE 0x1008:87fa
1008:89ee  8e4608           MOV ES,word ptr [BP + 0x8]
1008:89f1  837e0a00         CMP word ptr [BP + 0xa],0x0
1008:89f5  750d             JNZ 0x1008:8a04
1008:89f7  a19405           MOV AX,[0x594]
1008:89fa  8b5e06           MOV BX,word ptr [BP + 0x6]
1008:89fd  2639878a01       CMP word ptr ES:[BX + 0x18a],AX
1008:8a02  7418             JZ 0x1008:8a1c
LAB_1008_8a04:
1008:8a04  8b5e06           MOV BX,word ptr [BP + 0x6]
1008:8a07  268b878a01       MOV AX,word ptr ES:[BX + 0x18a]
1008:8a0c  48               DEC AX
1008:8a0d  0f84f500         JZ 0x1008:8b06
LAB_1008_8a11:
1008:8a11  8b5e06           MOV BX,word ptr [BP + 0x6]
1008:8a14  268b878a01       MOV AX,word ptr ES:[BX + 0x18a]
1008:8a19  a39405           MOV [0x594],AX
LAB_1008_8a1c:
1008:8a1c  268b878e01       MOV AX,word ptr ES:[BX + 0x18e]
1008:8a21  2639878c01       CMP word ptr ES:[BX + 0x18c],AX
1008:8a26  0f844201         JZ 0x1008:8b6c
1008:8a2a  8b76e6           MOV SI,word ptr [BP + -0x1a]
1008:8a2d  833eb42000       CMP word ptr [0x20b4],0x0
1008:8a32  7426             JZ 0x1008:8a5a
1008:8a34  268b9f8e01       MOV BX,word ptr ES:[BX + 0x18e]
1008:8a39  8bc3             MOV AX,BX
1008:8a3b  03db             ADD BX,BX
1008:8a3d  8bb79620         MOV SI,word ptr [BX + 0x2096]
1008:8a41  8bcb             MOV CX,BX
1008:8a43  8bd8             MOV BX,AX
1008:8a45  8bf9             MOV DI,CX
1008:8a47  c1e305           SHL BX,0x5
1008:8a4a  8bbd9620         MOV DI,word ptr [DI + 0x2096]
1008:8a4e  33c0             XOR AX,AX
1008:8a50  8881f61f         MOV byte ptr [BX + DI + 0x1ff6],AL
1008:8a54  a3b420           MOV [0x20b4],AX
1008:8a57  a3b620           MOV [0x20b6],AX
LAB_1008_8a5a:
1008:8a5a  0bf6             OR SI,SI
1008:8a5c  7e2e             JLE 0x1008:8a8c
1008:8a5e  8b5e06           MOV BX,word ptr [BP + 0x6]
1008:8a61  268b9f8e01       MOV BX,word ptr ES:[BX + 0x18e]
1008:8a66  c1e305           SHL BX,0x5
1008:8a69  80b8f51f5f       CMP byte ptr [BX + SI + 0x1ff5],0x5f
1008:8a6e  751c             JNZ 0x1008:8a8c
1008:8a70  8b5e06           MOV BX,word ptr [BP + 0x6]
1008:8a73  4e               DEC SI
1008:8a74  268bbf8e01       MOV DI,word ptr ES:[BX + 0x18e]
1008:8a79  03ff             ADD DI,DI
1008:8a7b  89b59620         MOV word ptr [DI + 0x2096],SI
1008:8a7f  268b9f8e01       MOV BX,word ptr ES:[BX + 0x18e]
1008:8a84  c1e305           SHL BX,0x5
1008:8a87  c680f61f00       MOV byte ptr [BX + SI + 0x1ff6],0x0
LAB_1008_8a8c:
1008:8a8c  0bf6             OR SI,SI
1008:8a8e  0f8ee000         JLE 0x1008:8b72
1008:8a92  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1008_8a95:
1008:8a95  268b9d8e01       MOV BX,word ptr ES:[DI + 0x18e]
1008:8a9a  c1e305           SHL BX,0x5
1008:8a9d  80b8f51f20       CMP byte ptr [BX + SI + 0x1ff5],0x20
1008:8aa2  751d             JNZ 0x1008:8ac1
1008:8aa4  4e               DEC SI
1008:8aa5  268b9d8e01       MOV BX,word ptr ES:[DI + 0x18e]
1008:8aaa  03db             ADD BX,BX
1008:8aac  89b79620         MOV word ptr [BX + 0x2096],SI
1008:8ab0  268b9d8e01       MOV BX,word ptr ES:[DI + 0x18e]
1008:8ab5  c1e305           SHL BX,0x5
1008:8ab8  c680f61f00       MOV byte ptr [BX + SI + 0x1ff6],0x0
1008:8abd  0bf6             OR SI,SI
1008:8abf  7fd4             JG 0x1008:8a95
LAB_1008_8ac1:
1008:8ac1  268b858c01       MOV AX,word ptr ES:[DI + 0x18c]
1008:8ac6  2689858e01       MOV word ptr ES:[DI + 0x18e],AX
LAB_1008_8acb:
1008:8acb  2683bd8e0101     CMP word ptr ES:[DI + 0x18e],0x1
1008:8ad1  1bc0             SBB AX,AX
1008:8ad3  40               INC AX
1008:8ad4  2689450e         MOV word ptr ES:[DI + 0xe],AX
1008:8ad8  2683bd8e0100     CMP word ptr ES:[DI + 0x18e],0x0
1008:8ade  0f84c700         JZ 0x1008:8ba9
1008:8ae2  268bb58e01       MOV SI,word ptr ES:[DI + 0x18e]
1008:8ae7  03f6             ADD SI,SI
1008:8ae9  8b9c9620         MOV BX,word ptr [SI + 0x2096]
1008:8aed  83fb1f           CMP BX,0x1f
1008:8af0  0f8db500         JGE 0x1008:8ba9
1008:8af4  833eb62000       CMP word ptr [0x20b6],0x0
1008:8af9  747d             JZ 0x1008:8b78
1008:8afb  ff0eb620         DEC word ptr [0x20b6]
1008:8aff  5e               POP SI
1008:8b00  5f               POP DI
1008:8b01  c9               LEAVE
1008:8b02  ca0600           RETF 0x6
LAB_1008_8b06:
1008:8b06  a15204           MOV AX,[0x452]
1008:8b09  39069605         CMP word ptr [0x596],AX
1008:8b0d  0f8400ff         JZ 0x1008:8a11
1008:8b11  a39605           MOV [0x596],AX
1008:8b14  c1e005           SHL AX,0x5
1008:8b17  05f61f           ADD AX,0x1ff6
1008:8b1a  8946fc           MOV word ptr [BP + -0x4],AX
1008:8b1d  8c5efe           MOV word ptr [BP + -0x2],DS
1008:8b20  c47efc           LES DI,[BP + -0x4]
1008:8b23  b9ffff           MOV CX,0xffff
1008:8b26  33c0             XOR AX,AX
1008:8b28  f2ae             SCASB.REPNE ES:DI
1008:8b2a  f7d1             NOT CX
1008:8b2c  49               DEC CX
1008:8b2d  8bf1             MOV SI,CX
1008:8b2f  894ee6           MOV word ptr [BP + -0x1a],CX
1008:8b32  8b5efc           MOV BX,word ptr [BP + -0x4]
1008:8b35  268078ff73       CMP byte ptr ES:[BX + SI + -0x1],0x73
1008:8b3a  7508             JNZ 0x1008:8b44
1008:8b3c  b8c8c6           MOV AX,0xc6c8
1008:8b3f  ba0810           MOV DX,0x1008
1008:8b42  eb06             JMP 0x1008:8b4a
LAB_1008_8b44:
1008:8b44  b8cac6           MOV AX,0xc6ca
1008:8b47  ba0810           MOV DX,0x1008
LAB_1008_8b4a:
1008:8b4a  8946f8           MOV word ptr [BP + -0x8],AX
1008:8b4d  8956fa           MOV word ptr [BP + -0x6],DX
1008:8b50  52               PUSH DX
1008:8b51  50               PUSH AX
1008:8b52  06               PUSH ES
1008:8b53  53               PUSH BX
1008:8b54  680810           PUSH 0x1008
1008:8b57  68cec6           PUSH -0x3932
1008:8b5a  1e               PUSH DS
1008:8b5b  686004           PUSH 0x460
1008:8b5e  9ac6070010       CALLF 0x1000:07c6
1008:8b63  83c410           ADD SP,0x10
1008:8b66  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8b69  e9a5fe           JMP 0x1008:8a11
LAB_1008_8b6c:
1008:8b6c  8bfb             MOV DI,BX
1008:8b6e  e95aff           JMP 0x1008:8acb
LAB_1008_8b72:
1008:8b72  8b7e06           MOV DI,word ptr [BP + 0x6]
1008:8b75  e949ff           JMP 0x1008:8ac1
LAB_1008_8b78:
1008:8b78  833eb42001       CMP word ptr [0x20b4],0x1
1008:8b7d  1bc0             SBB AX,AX
1008:8b7f  f7d8             NEG AX
1008:8b81  a3b420           MOV [0x20b4],AX
1008:8b84  0bc0             OR AX,AX
1008:8b86  740e             JZ 0x1008:8b96
1008:8b88  268bb58e01       MOV SI,word ptr ES:[DI + 0x18e]
1008:8b8d  c1e605           SHL SI,0x5
1008:8b90  c680f61f5f       MOV byte ptr [BX + SI + 0x1ff6],0x5f
1008:8b95  43               INC BX
LAB_1008_8b96:
1008:8b96  268bb58e01       MOV SI,word ptr ES:[DI + 0x18e]
1008:8b9b  c1e605           SHL SI,0x5
1008:8b9e  c680f61f00       MOV byte ptr [BX + SI + 0x1ff6],0x0
1008:8ba3  c706b6200300     MOV word ptr [0x20b6],0x3
LAB_1008_8ba9:
1008:8ba9  5e               POP SI
1008:8baa  5f               POP DI
1008:8bab  c9               LEAVE
1008:8bac  ca0600           RETF 0x6

; ==== FUN_1008_8bb0 ====
1008:8bb0  c8020000         ENTER 0x2,0x0
1008:8bb4  56               PUSH SI
1008:8bb5  8b7606           MOV SI,word ptr [BP + 0x6]
1008:8bb8  833e700500       CMP word ptr [0x570],0x0
1008:8bbd  7526             JNZ 0x1008:8be5
1008:8bbf  680810           PUSH 0x1008
1008:8bc2  68dec6           PUSH -0x3922
1008:8bc5  8d46fe           LEA AX,[BP + -0x2]
1008:8bc8  16               PUSH SS
1008:8bc9  50               PUSH AX
1008:8bca  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8bcd  26c45c04         LES BX,ES:[SI + 0x4]
1008:8bd1  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8bd6  9ae63b1810       CALLF 0x1018:3be6
1008:8bdb  0bc0             OR AX,AX
1008:8bdd  7406             JZ 0x1008:8be5
1008:8bdf  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:8be2  a37005           MOV [0x570],AX
LAB_1008_8be5:
1008:8be5  833e720500       CMP word ptr [0x572],0x0
1008:8bea  7526             JNZ 0x1008:8c12
1008:8bec  680810           PUSH 0x1008
1008:8bef  68e8c6           PUSH -0x3918
1008:8bf2  8d46fe           LEA AX,[BP + -0x2]
1008:8bf5  16               PUSH SS
1008:8bf6  50               PUSH AX
1008:8bf7  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8bfa  26c45c04         LES BX,ES:[SI + 0x4]
1008:8bfe  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8c03  9ae63b1810       CALLF 0x1018:3be6
1008:8c08  0bc0             OR AX,AX
1008:8c0a  7406             JZ 0x1008:8c12
1008:8c0c  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:8c0f  a37205           MOV [0x572],AX
LAB_1008_8c12:
1008:8c12  833e740500       CMP word ptr [0x574],0x0
1008:8c17  7526             JNZ 0x1008:8c3f
1008:8c19  680810           PUSH 0x1008
1008:8c1c  68f0c6           PUSH -0x3910
1008:8c1f  8d46fe           LEA AX,[BP + -0x2]
1008:8c22  16               PUSH SS
1008:8c23  50               PUSH AX
1008:8c24  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8c27  26c45c04         LES BX,ES:[SI + 0x4]
1008:8c2b  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8c30  9ae63b1810       CALLF 0x1018:3be6
1008:8c35  0bc0             OR AX,AX
1008:8c37  7406             JZ 0x1008:8c3f
1008:8c39  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:8c3c  a37405           MOV [0x574],AX
LAB_1008_8c3f:
1008:8c3f  833e760500       CMP word ptr [0x576],0x0
1008:8c44  7526             JNZ 0x1008:8c6c
1008:8c46  680810           PUSH 0x1008
1008:8c49  68f8c6           PUSH -0x3908
1008:8c4c  8d46fe           LEA AX,[BP + -0x2]
1008:8c4f  16               PUSH SS
1008:8c50  50               PUSH AX
1008:8c51  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8c54  26c45c04         LES BX,ES:[SI + 0x4]
1008:8c58  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8c5d  9ae63b1810       CALLF 0x1018:3be6
1008:8c62  0bc0             OR AX,AX
1008:8c64  7406             JZ 0x1008:8c6c
1008:8c66  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:8c69  a37605           MOV [0x576],AX
LAB_1008_8c6c:
1008:8c6c  833e780500       CMP word ptr [0x578],0x0
1008:8c71  7526             JNZ 0x1008:8c99
1008:8c73  680810           PUSH 0x1008
1008:8c76  68fec6           PUSH -0x3902
1008:8c79  8d46fe           LEA AX,[BP + -0x2]
1008:8c7c  16               PUSH SS
1008:8c7d  50               PUSH AX
1008:8c7e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8c81  26c45c04         LES BX,ES:[SI + 0x4]
1008:8c85  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8c8a  9ae63b1810       CALLF 0x1018:3be6
1008:8c8f  0bc0             OR AX,AX
1008:8c91  7406             JZ 0x1008:8c99
1008:8c93  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:8c96  a37805           MOV [0x578],AX
LAB_1008_8c99:
1008:8c99  833e7a0500       CMP word ptr [0x57a],0x0
1008:8c9e  7526             JNZ 0x1008:8cc6
1008:8ca0  680810           PUSH 0x1008
1008:8ca3  6806c7           PUSH -0x38fa
1008:8ca6  8d46fe           LEA AX,[BP + -0x2]
1008:8ca9  16               PUSH SS
1008:8caa  50               PUSH AX
1008:8cab  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8cae  26c45c04         LES BX,ES:[SI + 0x4]
1008:8cb2  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8cb7  9ae63b1810       CALLF 0x1018:3be6
1008:8cbc  0bc0             OR AX,AX
1008:8cbe  7406             JZ 0x1008:8cc6
1008:8cc0  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:8cc3  a37a05           MOV [0x57a],AX
LAB_1008_8cc6:
1008:8cc6  833e7c0500       CMP word ptr [0x57c],0x0
1008:8ccb  7526             JNZ 0x1008:8cf3
1008:8ccd  680810           PUSH 0x1008
1008:8cd0  680ec7           PUSH -0x38f2
1008:8cd3  8d46fe           LEA AX,[BP + -0x2]
1008:8cd6  16               PUSH SS
1008:8cd7  50               PUSH AX
1008:8cd8  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8cdb  26c45c04         LES BX,ES:[SI + 0x4]
1008:8cdf  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8ce4  9ae63b1810       CALLF 0x1018:3be6
1008:8ce9  0bc0             OR AX,AX
1008:8ceb  7406             JZ 0x1008:8cf3
1008:8ced  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:8cf0  a37c05           MOV [0x57c],AX
LAB_1008_8cf3:
1008:8cf3  833e7e0500       CMP word ptr [0x57e],0x0
1008:8cf8  7526             JNZ 0x1008:8d20
1008:8cfa  680810           PUSH 0x1008
1008:8cfd  6814c7           PUSH -0x38ec
1008:8d00  8d46fe           LEA AX,[BP + -0x2]
1008:8d03  16               PUSH SS
1008:8d04  50               PUSH AX
1008:8d05  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8d08  26c45c04         LES BX,ES:[SI + 0x4]
1008:8d0c  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8d11  9ae63b1810       CALLF 0x1018:3be6
1008:8d16  0bc0             OR AX,AX
1008:8d18  7406             JZ 0x1008:8d20
1008:8d1a  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:8d1d  a37e05           MOV [0x57e],AX
LAB_1008_8d20:
1008:8d20  833e800500       CMP word ptr [0x580],0x0
1008:8d25  7526             JNZ 0x1008:8d4d
1008:8d27  680810           PUSH 0x1008
1008:8d2a  6820c7           PUSH -0x38e0
1008:8d2d  8d46fe           LEA AX,[BP + -0x2]
1008:8d30  16               PUSH SS
1008:8d31  50               PUSH AX
1008:8d32  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8d35  26c45c04         LES BX,ES:[SI + 0x4]
1008:8d39  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8d3e  9ae63b1810       CALLF 0x1018:3be6
1008:8d43  0bc0             OR AX,AX
1008:8d45  7406             JZ 0x1008:8d4d
1008:8d47  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:8d4a  a38005           MOV [0x580],AX
LAB_1008_8d4d:
1008:8d4d  833e820500       CMP word ptr [0x582],0x0
1008:8d52  7526             JNZ 0x1008:8d7a
1008:8d54  680810           PUSH 0x1008
1008:8d57  682ec7           PUSH -0x38d2
1008:8d5a  8d46fe           LEA AX,[BP + -0x2]
1008:8d5d  16               PUSH SS
1008:8d5e  50               PUSH AX
1008:8d5f  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8d62  26c45c04         LES BX,ES:[SI + 0x4]
1008:8d66  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8d6b  9ae63b1810       CALLF 0x1018:3be6
1008:8d70  0bc0             OR AX,AX
1008:8d72  7406             JZ 0x1008:8d7a
1008:8d74  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:8d77  a38205           MOV [0x582],AX
LAB_1008_8d7a:
1008:8d7a  833e840500       CMP word ptr [0x584],0x0
1008:8d7f  7526             JNZ 0x1008:8da7
1008:8d81  680810           PUSH 0x1008
1008:8d84  683ac7           PUSH -0x38c6
1008:8d87  8d46fe           LEA AX,[BP + -0x2]
1008:8d8a  16               PUSH SS
1008:8d8b  50               PUSH AX
1008:8d8c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8d8f  26c45c04         LES BX,ES:[SI + 0x4]
1008:8d93  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8d98  9ae63b1810       CALLF 0x1018:3be6
1008:8d9d  0bc0             OR AX,AX
1008:8d9f  7406             JZ 0x1008:8da7
1008:8da1  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:8da4  a38405           MOV [0x584],AX
LAB_1008_8da7:
1008:8da7  833e860500       CMP word ptr [0x586],0x0
1008:8dac  7526             JNZ 0x1008:8dd4
1008:8dae  680810           PUSH 0x1008
1008:8db1  6846c7           PUSH -0x38ba
1008:8db4  8d46fe           LEA AX,[BP + -0x2]
1008:8db7  16               PUSH SS
1008:8db8  50               PUSH AX
1008:8db9  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8dbc  26c45c04         LES BX,ES:[SI + 0x4]
1008:8dc0  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8dc5  9ae63b1810       CALLF 0x1018:3be6
1008:8dca  0bc0             OR AX,AX
1008:8dcc  7406             JZ 0x1008:8dd4
1008:8dce  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:8dd1  a38605           MOV [0x586],AX
LAB_1008_8dd4:
1008:8dd4  833e880500       CMP word ptr [0x588],0x0
1008:8dd9  7526             JNZ 0x1008:8e01
1008:8ddb  680810           PUSH 0x1008
1008:8dde  6852c7           PUSH -0x38ae
1008:8de1  8d46fe           LEA AX,[BP + -0x2]
1008:8de4  16               PUSH SS
1008:8de5  50               PUSH AX
1008:8de6  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8de9  26c45c04         LES BX,ES:[SI + 0x4]
1008:8ded  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8df2  9ae63b1810       CALLF 0x1018:3be6
1008:8df7  0bc0             OR AX,AX
1008:8df9  7406             JZ 0x1008:8e01
1008:8dfb  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:8dfe  a38805           MOV [0x588],AX
LAB_1008_8e01:
1008:8e01  833e8a0500       CMP word ptr [0x58a],0x0
1008:8e06  7526             JNZ 0x1008:8e2e
1008:8e08  680810           PUSH 0x1008
1008:8e0b  6860c7           PUSH -0x38a0
1008:8e0e  8d46fe           LEA AX,[BP + -0x2]
1008:8e11  16               PUSH SS
1008:8e12  50               PUSH AX
1008:8e13  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8e16  26c45c04         LES BX,ES:[SI + 0x4]
1008:8e1a  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:8e1f  9ae63b1810       CALLF 0x1018:3be6
1008:8e24  0bc0             OR AX,AX
1008:8e26  7406             JZ 0x1008:8e2e
1008:8e28  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:8e2b  a38a05           MOV [0x58a],AX
LAB_1008_8e2e:
1008:8e2e  5e               POP SI
1008:8e2f  c9               LEAVE
1008:8e30  ca0400           RETF 0x4

; ==== FUN_1008_8e34 ====
1008:8e34  c8040200         ENTER 0x204,0x0
1008:8e38  57               PUSH DI
1008:8e39  56               PUSH SI
1008:8e3a  833e920200       CMP word ptr [0x292],0x0
1008:8e3f  7539             JNZ 0x1008:8e7a
1008:8e41  c686fcfe00       MOV byte ptr [BP + 0xfefc],0x0
1008:8e46  680810           PUSH 0x1008
1008:8e49  686cc7           PUSH -0x3894
1008:8e4c  8d86fcfe         LEA AX,[BP + 0xfefc]
1008:8e50  16               PUSH SS
1008:8e51  50               PUSH AX
1008:8e52  66680000ff00     PUSH 0xff0000
1008:8e58  9a2002f012       CALLF 0x12f0:0220
1008:8e5d  8d86fcfe         LEA AX,[BP + 0xfefc]
1008:8e61  16               PUSH SS
1008:8e62  50               PUSH AX
1008:8e63  9abe060010       CALLF 0x1000:06be
1008:8e68  83c404           ADD SP,0x4
1008:8e6b  0bc0             OR AX,AX
1008:8e6d  7e05             JLE 0x1008:8e74
1008:8e6f  b80100           MOV AX,0x1
1008:8e72  eb03             JMP 0x1008:8e77
LAB_1008_8e74:
1008:8e74  b8ffff           MOV AX,0xffff
LAB_1008_8e77:
1008:8e77  a39202           MOV [0x292],AX
LAB_1008_8e7a:
1008:8e7a  833e920201       CMP word ptr [0x292],0x1
1008:8e7f  0f85cf04         JNZ 0x1008:9352
1008:8e83  8b7606           MOV SI,word ptr [BP + 0x6]
1008:8e86  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8e89  26c45c04         LES BX,ES:[SI + 0x4]
1008:8e8d  26837f3200       CMP word ptr ES:[BX + 0x32],0x0
1008:8e92  7476             JZ 0x1008:8f0a
1008:8e94  8b7e0a           MOV DI,word ptr [BP + 0xa]
1008:8e97  83ff02           CMP DI,0x2
1008:8e9a  7571             JNZ 0x1008:8f0d
1008:8e9c  680810           PUSH 0x1008
1008:8e9f  688cc7           PUSH -0x3874
1008:8ea2  8bc6             MOV AX,SI
1008:8ea4  8b5608           MOV DX,word ptr [BP + 0x8]
1008:8ea7  05b201           ADD AX,0x1b2
1008:8eaa  52               PUSH DX
1008:8eab  50               PUSH AX
1008:8eac  9a52120010       CALLF 0x1000:1252
1008:8eb1  83c408           ADD SP,0x8
1008:8eb4  0bc0             OR AX,AX
1008:8eb6  750e             JNZ 0x1008:8ec6
1008:8eb8  bf0300           MOV DI,0x3
LAB_1008_8ebb:
1008:8ebb  8e4608           MOV ES,word ptr [BP + 0x8]
1008:8ebe  26c684b20100     MOV byte ptr ES:[SI + 0x1b2],0x0
1008:8ec4  eb47             JMP 0x1008:8f0d
LAB_1008_8ec6:
1008:8ec6  680810           PUSH 0x1008
1008:8ec9  6894c7           PUSH -0x386c
1008:8ecc  8bc6             MOV AX,SI
1008:8ece  8b5608           MOV DX,word ptr [BP + 0x8]
1008:8ed1  05b201           ADD AX,0x1b2
1008:8ed4  52               PUSH DX
1008:8ed5  50               PUSH AX
1008:8ed6  9a52120010       CALLF 0x1000:1252
1008:8edb  83c408           ADD SP,0x8
1008:8ede  0bc0             OR AX,AX
1008:8ee0  7506             JNZ 0x1008:8ee8
1008:8ee2  bf0400           MOV DI,0x4
1008:8ee5  ebd4             JMP 0x1008:8ebb
LAB_1008_8ee8:
1008:8ee8  680810           PUSH 0x1008
1008:8eeb  689ec7           PUSH -0x3862
1008:8eee  8bc6             MOV AX,SI
1008:8ef0  8b5608           MOV DX,word ptr [BP + 0x8]
1008:8ef3  05b201           ADD AX,0x1b2
1008:8ef6  52               PUSH DX
1008:8ef7  50               PUSH AX
1008:8ef8  9a52120010       CALLF 0x1000:1252
1008:8efd  83c408           ADD SP,0x8
1008:8f00  0bc0             OR AX,AX
1008:8f02  7509             JNZ 0x1008:8f0d
1008:8f04  bf0500           MOV DI,0x5
1008:8f07  ebb2             JMP 0x1008:8ebb
LAB_1008_8f0a:
1008:8f0a  bf0300           MOV DI,0x3
LAB_1008_8f0d:
1008:8f0d  66c746fc00000000 MOV dword ptr [BP + -0x4],0x0
1008:8f15  8bc7             MOV AX,DI
1008:8f17  48               DEC AX
1008:8f18  3d0600           CMP AX,0x6
1008:8f1b  0f87d503         JA 0x1008:92f4
1008:8f1f  03c0             ADD AX,AX
1008:8f21  93               XCHG AX,BX
switchD:
1008:8f22  2effa7288f       JMP word ptr CS:[BX + 0x8f28]
caseD_1:
1008:8f36  833e640300       CMP word ptr [0x364],0x0
1008:8f3b  0f84b503         JZ 0x1008:92f4
1008:8f3f  833e660300       CMP word ptr [0x366],0x0
1008:8f44  0f84ac03         JZ 0x1008:92f4
1008:8f48  833e680300       CMP word ptr [0x368],0x0
1008:8f4d  0f85a303         JNZ 0x1008:92f4
1008:8f51  c686fcfe00       MOV byte ptr [BP + 0xfefc],0x0
1008:8f56  680810           PUSH 0x1008
1008:8f59  68a6c7           PUSH -0x385a
1008:8f5c  8d86fcfe         LEA AX,[BP + 0xfefc]
1008:8f60  16               PUSH SS
1008:8f61  50               PUSH AX
1008:8f62  66680000ff00     PUSH 0xff0000
1008:8f68  9a2002f012       CALLF 0x12f0:0220
1008:8f6d  8946fc           MOV word ptr [BP + -0x4],AX
1008:8f70  8956fe           MOV word ptr [BP + -0x2],DX
1008:8f73  0bd0             OR DX,AX
1008:8f75  0f857b03         JNZ 0x1008:92f4
1008:8f79  80befcfe73       CMP byte ptr [BP + 0xfefc],0x73
1008:8f7e  0f857203         JNZ 0x1008:92f4
1008:8f82  80befdfe74       CMP byte ptr [BP + 0xfefd],0x74
1008:8f87  0f856903         JNZ 0x1008:92f4
1008:8f8b  c686fcfe00       MOV byte ptr [BP + 0xfefc],0x0
1008:8f90  680810           PUSH 0x1008
1008:8f93  68b8c7           PUSH -0x3848
1008:8f96  8d86fcfe         LEA AX,[BP + 0xfefc]
1008:8f9a  16               PUSH SS
1008:8f9b  50               PUSH AX
1008:8f9c  66680000ff00     PUSH 0xff0000
1008:8fa2  9a2002f012       CALLF 0x12f0:0220
1008:8fa7  e94a03           JMP 0x1008:92f4
caseD_2:
1008:8faa  c45e06           LES BX,[BP + 0x6]
1008:8fad  2680bfb20100     CMP byte ptr ES:[BX + 0x1b2],0x0
1008:8fb3  0f843d03         JZ 0x1008:92f4
1008:8fb7  833e640300       CMP word ptr [0x364],0x0
1008:8fbc  7478             JZ 0x1008:9036
1008:8fbe  81c3b201         ADD BX,0x1b2
1008:8fc2  8cc2             MOV DX,ES
1008:8fc4  1e               PUSH DS
1008:8fc5  bf9402           MOV DI,0x294
1008:8fc8  8bf3             MOV SI,BX
1008:8fca  8cd9             MOV CX,DS
1008:8fcc  8ec1             MOV ES,CX
1008:8fce  8eda             MOV DS,DX
1008:8fd0  b9ffff           MOV CX,0xffff
1008:8fd3  33c0             XOR AX,AX
1008:8fd5  f2ae             SCASB.REPNE ES:DI
1008:8fd7  f7d1             NOT CX
1008:8fd9  2bf9             SUB DI,CX
1008:8fdb  f3a6             CMPSB.REPE ES:DI,SI
1008:8fdd  7405             JZ 0x1008:8fe4
1008:8fdf  1bc0             SBB AX,AX
1008:8fe1  1dffff           SBB AX,0xffff
LAB_1008_8fe4:
1008:8fe4  1f               POP DS
1008:8fe5  0bc0             OR AX,AX
1008:8fe7  754d             JNZ 0x1008:9036
LAB_1008_8fe9:
1008:8fe9  833e680300       CMP word ptr [0x368],0x0
1008:8fee  0f840203         JZ 0x1008:92f4
1008:8ff2  1e               PUSH DS
1008:8ff3  681403           PUSH 0x314
1008:8ff6  680810           PUSH 0x1008
1008:8ff9  68cac7           PUSH -0x3836
1008:8ffc  8d86fcfd         LEA AX,[BP + 0xfdfc]
1008:9000  16               PUSH SS
1008:9001  50               PUSH AX
1008:9002  9ac6070010       CALLF 0x1000:07c6
1008:9007  83c40c           ADD SP,0xc
1008:900a  c686fcfe00       MOV byte ptr [BP + 0xfefc],0x0
1008:900f  8d86fcfd         LEA AX,[BP + 0xfdfc]
1008:9013  16               PUSH SS
1008:9014  50               PUSH AX
1008:9015  8d86fcfe         LEA AX,[BP + 0xfefc]
1008:9019  16               PUSH SS
1008:901a  50               PUSH AX
1008:901b  66680000ff00     PUSH 0xff0000
1008:9021  9a2002f012       CALLF 0x12f0:0220
1008:9026  8946fc           MOV word ptr [BP + -0x4],AX
1008:9029  8956fe           MOV word ptr [BP + -0x2],DX
1008:902c  c70668030000     MOV word ptr [0x368],0x0
1008:9032  e9bf02           JMP 0x1008:92f4
LAB_1008_9036:
1008:9036  833e640300       CMP word ptr [0x364],0x0
1008:903b  7438             JZ 0x1008:9075
1008:903d  c686fcfe00       MOV byte ptr [BP + 0xfefc],0x0
1008:9042  680810           PUSH 0x1008
1008:9045  68dec7           PUSH -0x3822
1008:9048  8d86fcfe         LEA AX,[BP + 0xfefc]
1008:904c  16               PUSH SS
1008:904d  50               PUSH AX
1008:904e  66680000ff00     PUSH 0xff0000
1008:9054  9a2002f012       CALLF 0x12f0:0220
1008:9059  c686fcfe00       MOV byte ptr [BP + 0xfefc],0x0
1008:905e  680810           PUSH 0x1008
1008:9061  68eac7           PUSH -0x3816
1008:9064  8d86fcfe         LEA AX,[BP + 0xfefc]
1008:9068  16               PUSH SS
1008:9069  50               PUSH AX
1008:906a  66680000ff00     PUSH 0xff0000
1008:9070  9a2002f012       CALLF 0x12f0:0220
LAB_1008_9075:
1008:9075  33c0             XOR AX,AX
1008:9077  a36803           MOV [0x368],AX
1008:907a  a36603           MOV [0x366],AX
1008:907d  a36403           MOV [0x364],AX
1008:9080  c45e06           LES BX,[BP + 0x6]
1008:9083  263887b201       CMP byte ptr ES:[BX + 0x1b2],AL
1008:9088  0f847301         JZ 0x1008:91ff
1008:908c  39067602         CMP word ptr [0x276],AX
1008:9090  741e             JZ 0x1008:90b0
1008:9092  8d86fcfe         LEA AX,[BP + 0xfefc]
1008:9096  16               PUSH SS
1008:9097  50               PUSH AX
1008:9098  8d87b201         LEA AX,[BX + 0x1b2]
1008:909c  06               PUSH ES
1008:909d  50               PUSH AX
1008:909e  26c45f04         LES BX,ES:[BX + 0x4]
1008:90a2  6626ff770c       PUSH dword ptr ES:[BX + 0xc]
1008:90a7  9a52311010       CALLF 0x1010:3152
1008:90ac  e98b00           JMP 0x1008:913a
LAB_1008_90b0:
1008:90b0  bfa615           MOV DI,0x15a6
1008:90b3  8db6fcfe         LEA SI,[BP + 0xfefc]
1008:90b7  8cd9             MOV CX,DS
1008:90b9  8ec1             MOV ES,CX
1008:90bb  1e               PUSH DS
1008:90bc  b9ffff           MOV CX,0xffff
1008:90bf  f2ae             SCASB.REPNE ES:DI
1008:90c1  f7d1             NOT CX
1008:90c3  2bf9             SUB DI,CX
1008:90c5  87fe             XCHG SI,DI
1008:90c7  1e               PUSH DS
1008:90c8  06               PUSH ES
1008:90c9  1f               POP DS
1008:90ca  07               POP ES
1008:90cb  d1e9             SHR CX,0x1
1008:90cd  f3a5             MOVSW.REP ES:DI,SI
1008:90cf  13c9             ADC CX,CX
1008:90d1  f3a4             MOVSB.REP ES:DI,SI
1008:90d3  1f               POP DS
1008:90d4  bbac39           MOV BX,0x39ac
1008:90d7  b80810           MOV AX,0x1008
1008:90da  8bfb             MOV DI,BX
1008:90dc  8db6fcfe         LEA SI,[BP + 0xfefc]
1008:90e0  8ec0             MOV ES,AX
1008:90e2  1e               PUSH DS
1008:90e3  b9ffff           MOV CX,0xffff
1008:90e6  33c0             XOR AX,AX
1008:90e8  f2ae             SCASB.REPNE ES:DI
1008:90ea  f7d1             NOT CX
1008:90ec  2bf9             SUB DI,CX
1008:90ee  51               PUSH CX
1008:90ef  87fe             XCHG SI,DI
1008:90f1  1e               PUSH DS
1008:90f2  06               PUSH ES
1008:90f3  1f               POP DS
1008:90f4  07               POP ES
1008:90f5  b9ffff           MOV CX,0xffff
1008:90f8  f2ae             SCASB.REPNE ES:DI
1008:90fa  4f               DEC DI
1008:90fb  59               POP CX
1008:90fc  d1e9             SHR CX,0x1
1008:90fe  f3a5             MOVSW.REP ES:DI,SI
1008:9100  13c9             ADC CX,CX
1008:9102  f3a4             MOVSB.REP ES:DI,SI
1008:9104  1f               POP DS
1008:9105  8b5e06           MOV BX,word ptr [BP + 0x6]
1008:9108  8b4e08           MOV CX,word ptr [BP + 0x8]
1008:910b  81c3b201         ADD BX,0x1b2
1008:910f  8bfb             MOV DI,BX
1008:9111  8db6fcfe         LEA SI,[BP + 0xfefc]
1008:9115  8ec1             MOV ES,CX
1008:9117  1e               PUSH DS
1008:9118  b9ffff           MOV CX,0xffff
1008:911b  f2ae             SCASB.REPNE ES:DI
1008:911d  f7d1             NOT CX
1008:911f  2bf9             SUB DI,CX
1008:9121  8bd9             MOV BX,CX
1008:9123  87fe             XCHG SI,DI
1008:9125  1e               PUSH DS
1008:9126  06               PUSH ES
1008:9127  1f               POP DS
1008:9128  07               POP ES
1008:9129  b9ffff           MOV CX,0xffff
1008:912c  f2ae             SCASB.REPNE ES:DI
1008:912e  4f               DEC DI
1008:912f  8bcb             MOV CX,BX
1008:9131  d1e9             SHR CX,0x1
1008:9133  f3a5             MOVSW.REP ES:DI,SI
1008:9135  13c9             ADC CX,CX
1008:9137  f3a4             MOVSB.REP ES:DI,SI
1008:9139  1f               POP DS
LAB_1008_913a:
1008:913a  8d8efcfe         LEA CX,[BP + 0xfefc]
1008:913e  16               PUSH SS
1008:913f  51               PUSH CX
1008:9140  680810           PUSH 0x1008
1008:9143  68fcc7           PUSH -0x3804
1008:9146  8d96fcfd         LEA DX,[BP + 0xfdfc]
1008:914a  16               PUSH SS
1008:914b  52               PUSH DX
1008:914c  9ac6070010       CALLF 0x1000:07c6
1008:9151  83c40c           ADD SP,0xc
1008:9154  c686fcfe00       MOV byte ptr [BP + 0xfefc],0x0
1008:9159  8d86fcfd         LEA AX,[BP + 0xfdfc]
1008:915d  16               PUSH SS
1008:915e  50               PUSH AX
1008:915f  8d86fcfe         LEA AX,[BP + 0xfefc]
1008:9163  16               PUSH SS
1008:9164  50               PUSH AX
1008:9165  66680000ff00     PUSH 0xff0000
1008:916b  9a2002f012       CALLF 0x12f0:0220
1008:9170  8946fc           MOV word ptr [BP + -0x4],AX
1008:9173  8956fe           MOV word ptr [BP + -0x2],DX
1008:9176  0bd0             OR DX,AX
1008:9178  7522             JNZ 0x1008:919c
1008:917a  c686fcfe00       MOV byte ptr [BP + 0xfefc],0x0
1008:917f  680810           PUSH 0x1008
1008:9182  6820c8           PUSH -0x37e0
1008:9185  8d86fcfe         LEA AX,[BP + 0xfefc]
1008:9189  16               PUSH SS
1008:918a  50               PUSH AX
1008:918b  66680000ff00     PUSH 0xff0000
1008:9191  9a2002f012       CALLF 0x12f0:0220
1008:9196  8946fc           MOV word ptr [BP + -0x4],AX
1008:9199  8956fe           MOV word ptr [BP + -0x2],DX
LAB_1008_919c:
1008:919c  66837efc00       CMP dword ptr [BP + -0x4],0x0
1008:91a1  755c             JNZ 0x1008:91ff
1008:91a3  c686fcfe00       MOV byte ptr [BP + 0xfefc],0x0
1008:91a8  680810           PUSH 0x1008
1008:91ab  68b8c7           PUSH -0x3848
1008:91ae  8d86fcfe         LEA AX,[BP + 0xfefc]
1008:91b2  16               PUSH SS
1008:91b3  50               PUSH AX
1008:91b4  66680000ff00     PUSH 0xff0000
1008:91ba  9a2002f012       CALLF 0x12f0:0220
1008:91bf  8946fc           MOV word ptr [BP + -0x4],AX
1008:91c2  8956fe           MOV word ptr [BP + -0x2],DX
1008:91c5  bb9a39           MOV BX,0x399a
1008:91c8  b80810           MOV AX,0x1008
1008:91cb  8bfb             MOV DI,BX
1008:91cd  be1403           MOV SI,0x314
1008:91d0  8ec0             MOV ES,AX
1008:91d2  1e               PUSH DS
1008:91d3  b9ffff           MOV CX,0xffff
1008:91d6  33c0             XOR AX,AX
1008:91d8  f2ae             SCASB.REPNE ES:DI
1008:91da  f7d1             NOT CX
1008:91dc  2bf9             SUB DI,CX
1008:91de  87fe             XCHG SI,DI
1008:91e0  1e               PUSH DS
1008:91e1  06               PUSH ES
1008:91e2  1f               POP DS
1008:91e3  07               POP ES
1008:91e4  d1e9             SHR CX,0x1
1008:91e6  f3a5             MOVSW.REP ES:DI,SI
1008:91e8  13c9             ADC CX,CX
1008:91ea  f3a4             MOVSB.REP ES:DI,SI
1008:91ec  1f               POP DS
1008:91ed  8bc2             MOV AX,DX
1008:91ef  0b46fc           OR AX,word ptr [BP + -0x4]
1008:91f2  7506             JNZ 0x1008:91fa
1008:91f4  b80100           MOV AX,0x1
1008:91f7  eb03             JMP 0x1008:91fc
LAB_1008_91fa:
1008:91fa  33c0             XOR AX,AX
LAB_1008_91fc:
1008:91fc  a36403           MOV [0x364],AX
LAB_1008_91ff:
1008:91ff  8b5e06           MOV BX,word ptr [BP + 0x6]
1008:9202  8b4e08           MOV CX,word ptr [BP + 0x8]
1008:9205  81c3b201         ADD BX,0x1b2
1008:9209  8bd1             MOV DX,CX
1008:920b  8bfb             MOV DI,BX
1008:920d  be9402           MOV SI,0x294
1008:9210  8ec1             MOV ES,CX
1008:9212  1e               PUSH DS
1008:9213  b9ffff           MOV CX,0xffff
1008:9216  33c0             XOR AX,AX
1008:9218  f2ae             SCASB.REPNE ES:DI
1008:921a  f7d1             NOT CX
1008:921c  2bf9             SUB DI,CX
1008:921e  87fe             XCHG SI,DI
1008:9220  1e               PUSH DS
1008:9221  06               PUSH ES
1008:9222  1f               POP DS
1008:9223  07               POP ES
1008:9224  d1e9             SHR CX,0x1
1008:9226  f3a5             MOVSW.REP ES:DI,SI
1008:9228  13c9             ADC CX,CX
1008:922a  f3a4             MOVSB.REP ES:DI,SI
1008:922c  1f               POP DS
1008:922d  8ec2             MOV ES,DX
1008:922f  268807           MOV byte ptr ES:[BX],AL
1008:9232  e9bf00           JMP 0x1008:92f4
caseD_3:
1008:9236  833e640300       CMP word ptr [0x364],0x0
1008:923b  0f84b500         JZ 0x1008:92f4
1008:923f  c686fcfe00       MOV byte ptr [BP + 0xfefc],0x0
1008:9244  680810           PUSH 0x1008
1008:9247  68dec7           PUSH -0x3822
1008:924a  8d86fcfe         LEA AX,[BP + 0xfefc]
1008:924e  16               PUSH SS
1008:924f  50               PUSH AX
1008:9250  66680000ff00     PUSH 0xff0000
1008:9256  9a2002f012       CALLF 0x12f0:0220
1008:925b  c686fcfe00       MOV byte ptr [BP + 0xfefc],0x0
1008:9260  680810           PUSH 0x1008
1008:9263  68eac7           PUSH -0x3816
1008:9266  8d86fcfe         LEA AX,[BP + 0xfefc]
1008:926a  16               PUSH SS
1008:926b  50               PUSH AX
1008:926c  66680000ff00     PUSH 0xff0000
1008:9272  9a2002f012       CALLF 0x12f0:0220
1008:9277  8946fc           MOV word ptr [BP + -0x4],AX
1008:927a  8956fe           MOV word ptr [BP + -0x2],DX
1008:927d  33c0             XOR AX,AX
1008:927f  a29402           MOV [0x294],AL
1008:9282  a36803           MOV [0x368],AX
1008:9285  a36403           MOV [0x364],AX
1008:9288  eb6a             JMP 0x1008:92f4
caseD_4:
1008:928a  833e640300       CMP word ptr [0x364],0x0
1008:928f  7463             JZ 0x1008:92f4
1008:9291  833e680300       CMP word ptr [0x368],0x0
1008:9296  755c             JNZ 0x1008:92f4
1008:9298  c606140300       MOV byte ptr [0x314],0x0
1008:929d  680810           PUSH 0x1008
1008:92a0  6840c8           PUSH -0x37c0
1008:92a3  1e               PUSH DS
1008:92a4  681403           PUSH 0x314
1008:92a7  666800004f00     PUSH 0x4f0000
1008:92ad  9a2002f012       CALLF 0x12f0:0220
1008:92b2  c686fcfe00       MOV byte ptr [BP + 0xfefc],0x0
1008:92b7  680810           PUSH 0x1008
1008:92ba  68dec7           PUSH -0x3822
1008:92bd  8d86fcfe         LEA AX,[BP + 0xfefc]
1008:92c1  16               PUSH SS
1008:92c2  50               PUSH AX
1008:92c3  66680000ff00     PUSH 0xff0000
1008:92c9  9a2002f012       CALLF 0x12f0:0220
1008:92ce  8946fc           MOV word ptr [BP + -0x4],AX
1008:92d1  8956fe           MOV word ptr [BP + -0x2],DX
1008:92d4  c70668030100     MOV word ptr [0x368],0x1
1008:92da  eb18             JMP 0x1008:92f4
caseD_5:
1008:92dc  833e640300       CMP word ptr [0x364],0x0
1008:92e1  7411             JZ 0x1008:92f4
1008:92e3  e903fd           JMP 0x1008:8fe9
caseD_6:
1008:92e6  c70666030100     MOV word ptr [0x366],0x1
1008:92ec  eb06             JMP 0x1008:92f4
caseD_7:
1008:92ee  c70666030000     MOV word ptr [0x366],0x0
default:
1008:92f4  66837efc00       CMP dword ptr [BP + -0x4],0x0
1008:92f9  7457             JZ 0x1008:9352
1008:92fb  833e740200       CMP word ptr [0x274],0x0
1008:9300  7450             JZ 0x1008:9352
1008:9302  bb56c8           MOV BX,0xc856
1008:9305  b80810           MOV AX,0x1008
1008:9308  8bfb             MOV DI,BX
1008:930a  8db6fcfd         LEA SI,[BP + 0xfdfc]
1008:930e  8ec0             MOV ES,AX
1008:9310  1e               PUSH DS
1008:9311  b9ffff           MOV CX,0xffff
1008:9314  33c0             XOR AX,AX
1008:9316  f2ae             SCASB.REPNE ES:DI
1008:9318  f7d1             NOT CX
1008:931a  2bf9             SUB DI,CX
1008:931c  87fe             XCHG SI,DI
1008:931e  1e               PUSH DS
1008:931f  06               PUSH ES
1008:9320  1f               POP DS
1008:9321  07               POP ES
1008:9322  d1e9             SHR CX,0x1
1008:9324  f3a5             MOVSW.REP ES:DI,SI
1008:9326  13c9             ADC CX,CX
1008:9328  f3a4             MOVSB.REP ES:DI,SI
1008:932a  1f               POP DS
1008:932b  66ff76fc         PUSH dword ptr [BP + -0x4]
1008:932f  8d86fcfd         LEA AX,[BP + 0xfdfc]
1008:9333  16               PUSH SS
1008:9334  50               PUSH AX
1008:9335  68ff00           PUSH 0xff
1008:9338  9a2402f012       CALLF 0x12f0:0224
1008:933d  6a00             PUSH 0x0
1008:933f  8d86fcfd         LEA AX,[BP + 0xfdfc]
1008:9343  16               PUSH SS
1008:9344  50               PUSH AX
1008:9345  680810           PUSH 0x1008
1008:9348  6866c8           PUSH -0x379a
1008:934b  6a00             PUSH 0x0
1008:934d  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_9352:
1008:9352  5e               POP SI
1008:9353  5f               POP DI
1008:9354  c9               LEAVE
1008:9355  ca0600           RETF 0x6

; ==== game_SetPlayerName ====
1008:9358  55               PUSH BP
1008:9359  8bec             MOV BP,SP
1008:935b  57               PUSH DI
1008:935c  56               PUSH SI
1008:935d  837e0e02         CMP word ptr [BP + 0xe],0x2
1008:9361  752c             JNZ 0x1008:938f
1008:9363  8b5e06           MOV BX,word ptr [BP + 0x6]
1008:9366  8b4e08           MOV CX,word ptr [BP + 0x8]
1008:9369  81c3b201         ADD BX,0x1b2
1008:936d  1e               PUSH DS
1008:936e  8bf3             MOV SI,BX
1008:9370  8ed9             MOV DS,CX
1008:9372  c47e0a           LES DI,[BP + 0xa]
1008:9375  b9ffff           MOV CX,0xffff
1008:9378  33c0             XOR AX,AX
1008:937a  f2ae             SCASB.REPNE ES:DI
1008:937c  f7d1             NOT CX
1008:937e  2bf9             SUB DI,CX
1008:9380  87fe             XCHG SI,DI
1008:9382  1e               PUSH DS
1008:9383  06               PUSH ES
1008:9384  1f               POP DS
1008:9385  07               POP ES
1008:9386  d1e9             SHR CX,0x1
1008:9388  f3a5             MOVSW.REP ES:DI,SI
1008:938a  13c9             ADC CX,CX
1008:938c  f3a4             MOVSB.REP ES:DI,SI
1008:938e  1f               POP DS
LAB_1008_938f:
1008:938f  ff760e           PUSH word ptr [BP + 0xe]
1008:9392  c45e06           LES BX,[BP + 0x6]
1008:9395  06               PUSH ES
1008:9396  53               PUSH BX
1008:9397  26c41f           LES BX,ES:[BX]
1008:939a  26ff5f24         CALLF [BX + 0x24]
1008:939e  5e               POP SI
1008:939f  5f               POP DI
1008:93a0  c9               LEAVE
1008:93a1  ca0a00           RETF 0xa

; ==== game_HitTestControl ====
1008:93a4  c8040000         ENTER 0x4,0x0
1008:93a8  57               PUSH DI
1008:93a9  56               PUSH SI
1008:93aa  c47e06           LES DI,[BP + 0x6]
1008:93ad  2683bdde0300     CMP word ptr ES:[DI + 0x3de],0x0
1008:93b3  0f85e100         JNZ 0x1008:9498
1008:93b7  2683bd7e0100     CMP word ptr ES:[DI + 0x17e],0x0
1008:93bd  0f85d700         JNZ 0x1008:9498
1008:93c1  2683bd800100     CMP word ptr ES:[DI + 0x180],0x0
1008:93c7  0f85cd00         JNZ 0x1008:9498
1008:93cb  66ff760a         PUSH dword ptr [BP + 0xa]
1008:93cf  26c45d04         LES BX,ES:[DI + 0x4]
1008:93d3  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:93d8  9a50520810       CALLF 0x1008:5250
1008:93dd  8bf0             MOV SI,AX
1008:93df  83fe20           CMP SI,0x20
1008:93e2  7e5a             JLE 0x1008:943e
1008:93e4  8e4608           MOV ES,word ptr [BP + 0x8]
1008:93e7  83fe65           CMP SI,0x65
1008:93ea  7d52             JGE 0x1008:943e
1008:93ec  8d4ce0           LEA CX,[SI + -0x20]
1008:93ef  8bd9             MOV BX,CX
1008:93f1  03d9             ADD BX,CX
1008:93f3  03df             ADD BX,DI
1008:93f5  2683bf320202     CMP word ptr ES:[BX + 0x232],0x2
1008:93fb  7c41             JL 0x1008:943e
1008:93fd  26898d8201       MOV word ptr ES:[DI + 0x182],CX
1008:9402  03c9             ADD CX,CX
1008:9404  8d9dbe02         LEA BX,[DI + 0x2be]
1008:9408  03d9             ADD BX,CX
1008:940a  268b1f           MOV BX,word ptr ES:[BX]
1008:940d  0bdb             OR BX,BX
1008:940f  7e19             JLE 0x1008:942a
1008:9411  8bc3             MOV AX,BX
1008:9413  03c3             ADD AX,BX
1008:9415  8db5f200         LEA SI,[DI + 0xf2]
1008:9419  03f0             ADD SI,AX
1008:941b  26833c00         CMP word ptr ES:[SI],0x0
LAB_1008_941f:
1008:941f  741d             JZ 0x1008:943e
1008:9421  8bc3             MOV AX,BX
1008:9423  5e               POP SI
1008:9424  5f               POP DI
1008:9425  c9               LEAVE
1008:9426  ca0800           RETF 0x8
LAB_1008_942a:
1008:942a  0bdb             OR BX,BX
1008:942c  7d10             JGE 0x1008:943e
1008:942e  b1ff             MOV CL,0xff
1008:9430  2acb             SUB CL,BL
1008:9432  b80100           MOV AX,0x1
1008:9435  d3e0             SHL AX,CL
1008:9437  2685858401       TEST word ptr ES:[DI + 0x184],AX
1008:943c  ebe1             JMP 0x1008:941f
LAB_1008_943e:
1008:943e  33f6             XOR SI,SI
1008:9440  8d857832         LEA AX,[DI + 0x3278]
1008:9444  8b4e08           MOV CX,word ptr [BP + 0x8]
1008:9447  8946fc           MOV word ptr [BP + -0x4],AX
1008:944a  894efe           MOV word ptr [BP + -0x2],CX
LAB_1008_944d:
1008:944d  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9450  8bce             MOV CX,SI
1008:9452  b80100           MOV AX,0x1
1008:9455  d3e0             SHL AX,CL
1008:9457  2685858401       TEST word ptr ES:[DI + 0x184],AX
1008:945c  7421             JZ 0x1008:947f
1008:945e  c45efc           LES BX,[BP + -0x4]
1008:9461  26833f00         CMP word ptr ES:[BX],0x0
1008:9465  7418             JZ 0x1008:947f
1008:9467  66ff760a         PUSH dword ptr [BP + 0xa]
1008:946b  56               PUSH SI
1008:946c  ff7608           PUSH word ptr [BP + 0x8]
1008:946f  57               PUSH DI
1008:9470  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9473  26c41d           LES BX,ES:[DI]
1008:9476  26ff9f1001       CALLF [BX + 0x110]
1008:947b  0bc0             OR AX,AX
1008:947d  750d             JNZ 0x1008:948c
LAB_1008_947f:
1008:947f  8346fc16         ADD word ptr [BP + -0x4],0x16
1008:9483  46               INC SI
1008:9484  83fe11           CMP SI,0x11
1008:9487  7cc4             JL 0x1008:944d
1008:9489  eb0d             JMP 0x1008:9498
LAB_1008_948c:
1008:948c  b8ffff           MOV AX,0xffff
1008:948f  2bc6             SUB AX,SI
1008:9491  5e               POP SI
1008:9492  5f               POP DI
1008:9493  c9               LEAVE
1008:9494  ca0800           RETF 0x8
LAB_1008_9498:
1008:9498  33c0             XOR AX,AX
1008:949a  5e               POP SI
1008:949b  5f               POP DI
1008:949c  c9               LEAVE
1008:949d  ca0800           RETF 0x8

; ==== game_HandleInput ====
1008:94a0  c8060000         ENTER 0x6,0x0
1008:94a4  56               PUSH SI
1008:94a5  8b7606           MOV SI,word ptr [BP + 0x6]
1008:94a8  66ff760a         PUSH dword ptr [BP + 0xa]
1008:94ac  ff7608           PUSH word ptr [BP + 0x8]
1008:94af  56               PUSH SI
1008:94b0  8e4608           MOV ES,word ptr [BP + 0x8]
1008:94b3  26c41c           LES BX,ES:[SI]
1008:94b6  26ff9f1401       CALLF [BX + 0x114]
1008:94bb  8946fe           MOV word ptr [BP + -0x2],AX
1008:94be  0bc0             OR AX,AX
1008:94c0  7459             JZ 0x1008:951b
1008:94c2  0bc0             OR AX,AX
1008:94c4  7e44             JLE 0x1008:950a
1008:94c6  8a4efe           MOV CL,byte ptr [BP + -0x2]
1008:94c9  b80100           MOV AX,0x1
1008:94cc  fec9             DEC CL
1008:94ce  d3e0             SHL AX,CL
1008:94d0  8e4608           MOV ES,word ptr [BP + 0x8]
1008:94d3  2689847e01       MOV word ptr ES:[SI + 0x17e],AX
1008:94d8  06               PUSH ES
1008:94d9  56               PUSH SI
1008:94da  26c41c           LES BX,ES:[SI]
1008:94dd  895efa           MOV word ptr [BP + -0x6],BX
1008:94e0  8c46fc           MOV word ptr [BP + -0x4],ES
1008:94e3  26ff5f4c         CALLF [BX + 0x4c]
1008:94e7  8e4608           MOV ES,word ptr [BP + 0x8]
1008:94ea  26ffb48201       PUSH word ptr ES:[SI + 0x182]
1008:94ef  6a04             PUSH 0x4
1008:94f1  06               PUSH ES
1008:94f2  56               PUSH SI
1008:94f3  c45efa           LES BX,[BP + -0x6]
1008:94f6  26ff5f58         CALLF [BX + 0x58]
1008:94fa  8e4608           MOV ES,word ptr [BP + 0x8]
1008:94fd  26c784de030500   MOV word ptr ES:[SI + 0x3de],0x5
1008:9504  5e               POP SI
1008:9505  c9               LEAVE
1008:9506  ca0800           RETF 0x8
LAB_1008_950a:
1008:950a  f7d8             NEG AX
1008:950c  50               PUSH AX
1008:950d  ff7608           PUSH word ptr [BP + 0x8]
1008:9510  56               PUSH SI
1008:9511  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9514  26c41c           LES BX,ES:[SI]
1008:9517  26ff5f40         CALLF [BX + 0x40]
LAB_1008_951b:
1008:951b  5e               POP SI
1008:951c  c9               LEAVE
1008:951d  ca0800           RETF 0x8

; ==== game_SelectChannel ====
1008:9520  55               PUSH BP
1008:9521  8bec             MOV BP,SP
1008:9523  57               PUSH DI
1008:9524  56               PUSH SI
1008:9525  8b760a           MOV SI,word ptr [BP + 0xa]
1008:9528  83fe01           CMP SI,0x1
1008:952b  7c27             JL 0x1008:9554
1008:952d  83fe11           CMP SI,0x11
1008:9530  7f22             JG 0x1008:9554
1008:9532  8b7e06           MOV DI,word ptr [BP + 0x6]
1008:9535  8d4cff           LEA CX,[SI + -0x1]
1008:9538  b80100           MOV AX,0x1
1008:953b  d3e0             SHL AX,CL
1008:953d  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9540  2689858001       MOV word ptr ES:[DI + 0x180],AX
1008:9545  56               PUSH SI
1008:9546  26c45d04         LES BX,ES:[DI + 0x4]
1008:954a  6626ff7708       PUSH dword ptr ES:[BX + 0x8]
1008:954f  9a540e1010       CALLF 0x1010:0e54
LAB_1008_9554:
1008:9554  5e               POP SI
1008:9555  5f               POP DI
1008:9556  c9               LEAVE
1008:9557  ca0600           RETF 0x6

; ==== game_SetControlMask ====
1008:955a  c8080000         ENTER 0x8,0x0
1008:955e  57               PUSH DI
1008:955f  56               PUSH SI
1008:9560  8b4e06           MOV CX,word ptr [BP + 0x6]
1008:9563  8b460a           MOV AX,word ptr [BP + 0xa]
1008:9566  8bd9             MOV BX,CX
1008:9568  8e4608           MOV ES,word ptr [BP + 0x8]
1008:956b  2689878801       MOV word ptr ES:[BX + 0x188],AX
1008:9570  bf0100           MOV DI,0x1
1008:9573  8d87f400         LEA AX,[BX + 0xf4]
1008:9577  8bf0             MOV SI,AX
1008:9579  c746f83300       MOV word ptr [BP + -0x8],0x33
LAB_1008_957e:
1008:957e  857e0a           TEST word ptr [BP + 0xa],DI
1008:9581  740f             JZ 0x1008:9592
1008:9583  b80100           MOV AX,0x1
1008:9586  268904           MOV word ptr ES:[SI],AX
1008:9589  8d9c74ff         LEA BX,[SI + 0xff74]
1008:958d  268907           MOV word ptr ES:[BX],AX
1008:9590  eb09             JMP 0x1008:959b
LAB_1008_9592:
1008:9592  8d9c74ff         LEA BX,[SI + 0xff74]
1008:9596  26c7070000       MOV word ptr ES:[BX],0x0
LAB_1008_959b:
1008:959b  03ff             ADD DI,DI
1008:959d  83c602           ADD SI,0x2
1008:95a0  ff4ef8           DEC word ptr [BP + -0x8]
1008:95a3  75d9             JNZ 0x1008:957e
1008:95a5  5e               POP SI
1008:95a6  5f               POP DI
1008:95a7  c9               LEAVE
1008:95a8  ca0600           RETF 0x6

; ==== FUN_1008_95ac ====
1008:95ac  c8080000         ENTER 0x8,0x0
1008:95b0  57               PUSH DI
1008:95b1  56               PUSH SI
1008:95b2  8b4e06           MOV CX,word ptr [BP + 0x6]
1008:95b5  8b460a           MOV AX,word ptr [BP + 0xa]
1008:95b8  8bd9             MOV BX,CX
1008:95ba  8e4608           MOV ES,word ptr [BP + 0x8]
1008:95bd  2689878601       MOV word ptr ES:[BX + 0x186],AX
1008:95c2  bf0100           MOV DI,0x1
1008:95c5  8d87f400         LEA AX,[BX + 0xf4]
1008:95c9  8bf0             MOV SI,AX
1008:95cb  c746f83300       MOV word ptr [BP + -0x8],0x33
LAB_1008_95d0:
1008:95d0  857e0a           TEST word ptr [BP + 0xa],DI
1008:95d3  7407             JZ 0x1008:95dc
1008:95d5  26c7040100       MOV word ptr ES:[SI],0x1
1008:95da  eb0a             JMP 0x1008:95e6
LAB_1008_95dc:
1008:95dc  8d9c74ff         LEA BX,[SI + 0xff74]
1008:95e0  268b07           MOV AX,word ptr ES:[BX]
1008:95e3  268904           MOV word ptr ES:[SI],AX
LAB_1008_95e6:
1008:95e6  03ff             ADD DI,DI
1008:95e8  83c602           ADD SI,0x2
1008:95eb  ff4ef8           DEC word ptr [BP + -0x8]
1008:95ee  75e0             JNZ 0x1008:95d0
1008:95f0  5e               POP SI
1008:95f1  5f               POP DI
1008:95f2  c9               LEAVE
1008:95f3  ca0600           RETF 0x6

; ==== game_ClearControlMask ====
1008:95f6  55               PUSH BP
1008:95f7  8bec             MOV BP,SP
1008:95f9  57               PUSH DI
1008:95fa  6633c0           XOR EAX,EAX
1008:95fd  c45e06           LES BX,[BP + 0x6]
1008:9600  66b919000000     MOV ECX,0x19
1008:9606  8dbff400         LEA DI,[BX + 0xf4]
1008:960a  f366ab           STOSD.REP ES:DI
1008:960d  ab               STOSW ES:DI
1008:960e  5f               POP DI
1008:960f  c9               LEAVE
1008:9610  ca0400           RETF 0x4

; ==== FUN_1008_9614 ====
1008:9614  55               PUSH BP
1008:9615  8bec             MOV BP,SP
1008:9617  56               PUSH SI
1008:9618  8b7606           MOV SI,word ptr [BP + 0x6]
1008:961b  6a01             PUSH 0x1
1008:961d  ff7608           PUSH word ptr [BP + 0x8]
1008:9620  56               PUSH SI
1008:9621  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9624  26c41c           LES BX,ES:[SI]
1008:9627  26ff5f24         CALLF [BX + 0x24]
1008:962b  833e8a0500       CMP word ptr [0x58a],0x0
1008:9630  7428             JZ 0x1008:965a
1008:9632  833e5e0400       CMP word ptr [0x45e],0x0
1008:9637  7e21             JLE 0x1008:965a
1008:9639  ff0e5e04         DEC word ptr [0x45e]
1008:963d  751b             JNZ 0x1008:965a
1008:963f  ff368a05         PUSH word ptr [0x58a]
1008:9643  666800000100     PUSH 0x10000
1008:9649  8e4608           MOV ES,word ptr [BP + 0x8]
1008:964c  26c45c04         LES BX,ES:[SI + 0x4]
1008:9650  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:9655  9a645b1810       CALLF 0x1018:5b64
LAB_1008_965a:
1008:965a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:965d  2683bcde0300     CMP word ptr ES:[SI + 0x3de],0x0
1008:9663  7e17             JLE 0x1008:967c
1008:9665  26ff8cde03       DEC word ptr ES:[SI + 0x3de]
1008:966a  7510             JNZ 0x1008:967c
1008:966c  6a06             PUSH 0x6
1008:966e  ff7608           PUSH word ptr [BP + 0x8]
1008:9671  56               PUSH SI
1008:9672  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9675  26c41c           LES BX,ES:[SI]
1008:9678  26ff5f28         CALLF [BX + 0x28]
LAB_1008_967c:
1008:967c  6a05             PUSH 0x5
1008:967e  ff7608           PUSH word ptr [BP + 0x8]
1008:9681  56               PUSH SI
1008:9682  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9685  26c41c           LES BX,ES:[SI]
1008:9688  26ff5f28         CALLF [BX + 0x28]
1008:968c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:968f  26837c1e00       CMP word ptr ES:[SI + 0x1e],0x0
1008:9694  7430             JZ 0x1008:96c6
1008:9696  26837c1c00       CMP word ptr ES:[SI + 0x1c],0x0
1008:969b  7555             JNZ 0x1008:96f2
1008:969d  26c7441c0100     MOV word ptr ES:[SI + 0x1c],0x1
1008:96a3  26837c1600       CMP word ptr ES:[SI + 0x16],0x0
1008:96a8  7448             JZ 0x1008:96f2
1008:96aa  8e4608           MOV ES,word ptr [BP + 0x8]
1008:96ad  26ff7416         PUSH word ptr ES:[SI + 0x16]
1008:96b1  6a05             PUSH 0x5
1008:96b3  9a2401f012       CALLF 0x12f0:0124
1008:96b8  8e4608           MOV ES,word ptr [BP + 0x8]
1008:96bb  26ff7416         PUSH word ptr ES:[SI + 0x16]
1008:96bf  9a9c01f012       CALLF 0x12f0:019c
1008:96c4  eb2c             JMP 0x1008:96f2
LAB_1008_96c6:
1008:96c6  26837c1c00       CMP word ptr ES:[SI + 0x1c],0x0
1008:96cb  7425             JZ 0x1008:96f2
1008:96cd  26c7441c0000     MOV word ptr ES:[SI + 0x1c],0x0
1008:96d3  26837c1600       CMP word ptr ES:[SI + 0x16],0x0
1008:96d8  740e             JZ 0x1008:96e8
1008:96da  8e4608           MOV ES,word ptr [BP + 0x8]
1008:96dd  26ff7416         PUSH word ptr ES:[SI + 0x16]
1008:96e1  6a00             PUSH 0x0
1008:96e3  9a2401f012       CALLF 0x12f0:0124
LAB_1008_96e8:
1008:96e8  8e4608           MOV ES,word ptr [BP + 0x8]
1008:96eb  26c7845a040000   MOV word ptr ES:[SI + 0x45a],0x0
LAB_1008_96f2:
1008:96f2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:96f5  26ff7430         PUSH word ptr ES:[SI + 0x30]
1008:96f9  26ff7432         PUSH word ptr ES:[SI + 0x32]
1008:96fd  06               PUSH ES
1008:96fe  56               PUSH SI
1008:96ff  26c41c           LES BX,ES:[SI]
1008:9702  26ff5f14         CALLF [BX + 0x14]
1008:9706  5e               POP SI
1008:9707  c9               LEAVE
1008:9708  ca0400           RETF 0x4

; ==== FUN_1008_970c ====
1008:970c  55               PUSH BP
1008:970d  8bec             MOV BP,SP
1008:970f  57               PUSH DI
1008:9710  c54e06           LDS CX,[BP + 0x6]
1008:9713  8b7e22           MOV DI,word ptr [BP + 0x22]
1008:9716  8b5e24           MOV BX,word ptr [BP + 0x24]
1008:9719  8d4720           LEA AX,[BX + 0x20]
1008:971c  8bd3             MOV DX,BX
1008:971e  c1e302           SHL BX,0x2
1008:9721  03da             ADD BX,DX
1008:9723  03df             ADD BX,DI
1008:9725  c1e305           SHL BX,0x5
1008:9728  03d9             ADD BX,CX
1008:972a  8987b204         MOV word ptr [BX + 0x4b2],AX
1008:972e  668b461e         MOV EAX,dword ptr [BP + 0x1e]
1008:9732  668987ae04       MOV dword ptr [BX + 0x4ae],EAX
1008:9737  8b461c           MOV AX,word ptr [BP + 0x1c]
1008:973a  8987b604         MOV word ptr [BX + 0x4b6],AX
1008:973e  8b461a           MOV AX,word ptr [BP + 0x1a]
1008:9741  8987b804         MOV word ptr [BX + 0x4b8],AX
1008:9745  8b4618           MOV AX,word ptr [BP + 0x18]
1008:9748  8987b404         MOV word ptr [BX + 0x4b4],AX
1008:974c  8b4616           MOV AX,word ptr [BP + 0x16]
1008:974f  8987c004         MOV word ptr [BX + 0x4c0],AX
1008:9753  668b4612         MOV EAX,dword ptr [BP + 0x12]
1008:9757  668987c204       MOV dword ptr [BX + 0x4c2],EAX
1008:975c  8b4610           MOV AX,word ptr [BP + 0x10]
1008:975f  8987c604         MOV word ptr [BX + 0x4c6],AX
1008:9763  8b460e           MOV AX,word ptr [BP + 0xe]
1008:9766  8987c804         MOV word ptr [BX + 0x4c8],AX
1008:976a  8b460c           MOV AX,word ptr [BP + 0xc]
1008:976d  8987ca04         MOV word ptr [BX + 0x4ca],AX
1008:9771  8b460a           MOV AX,word ptr [BP + 0xa]
1008:9774  8987cc04         MOV word ptr [BX + 0x4cc],AX
1008:9778  16               PUSH SS
1008:9779  1f               POP DS
1008:977a  5f               POP DI
1008:977b  c9               LEAVE
1008:977c  ca2000           RETF 0x20

; ==== FUN_1008_9780 ====
1008:9780  55               PUSH BP
1008:9781  8bec             MOV BP,SP
1008:9783  56               PUSH SI
1008:9784  8b7606           MOV SI,word ptr [BP + 0x6]
1008:9787  66ff7616         PUSH dword ptr [BP + 0x16]
1008:978b  66ff7612         PUSH dword ptr [BP + 0x12]
1008:978f  66ff760e         PUSH dword ptr [BP + 0xe]
1008:9793  66ff760a         PUSH dword ptr [BP + 0xa]
1008:9797  666a00           PUSH 0x0
1008:979a  666800000100     PUSH 0x10000
1008:97a0  666a00           PUSH 0x0
1008:97a3  8b4608           MOV AX,word ptr [BP + 0x8]
1008:97a6  50               PUSH AX
1008:97a7  56               PUSH SI
1008:97a8  8ec0             MOV ES,AX
1008:97aa  26c41c           LES BX,ES:[SI]
1008:97ad  26ff9f2001       CALLF [BX + 0x120]
1008:97b2  5e               POP SI
1008:97b3  c9               LEAVE
1008:97b4  ca1400           RETF 0x14

; ==== FUN_1008_97b8 ====
1008:97b8  55               PUSH BP
1008:97b9  8bec             MOV BP,SP
1008:97bb  66ff760e         PUSH dword ptr [BP + 0xe]
1008:97bf  66ff760a         PUSH dword ptr [BP + 0xa]
1008:97c3  666a00           PUSH 0x0
1008:97c6  66680000fd7f     PUSH 0x7ffd0000
1008:97cc  666a00           PUSH 0x0
1008:97cf  666800000100     PUSH 0x10000
1008:97d5  666a00           PUSH 0x0
1008:97d8  c45e06           LES BX,[BP + 0x6]
1008:97db  06               PUSH ES
1008:97dc  53               PUSH BX
1008:97dd  26c41f           LES BX,ES:[BX]
1008:97e0  26ff9f2001       CALLF [BX + 0x120]
1008:97e5  c9               LEAVE
1008:97e6  ca0c00           RETF 0xc

; ==== FUN_1008_97ea ====
1008:97ea  55               PUSH BP
1008:97eb  8bec             MOV BP,SP
1008:97ed  57               PUSH DI
1008:97ee  c54e06           LDS CX,[BP + 0x6]
1008:97f1  8b7e10           MOV DI,word ptr [BP + 0x10]
1008:97f4  8b5e12           MOV BX,word ptr [BP + 0x12]
1008:97f7  8b460e           MOV AX,word ptr [BP + 0xe]
1008:97fa  8bd3             MOV DX,BX
1008:97fc  c1e302           SHL BX,0x2
1008:97ff  03da             ADD BX,DX
1008:9801  03df             ADD BX,DI
1008:9803  c1e305           SHL BX,0x5
1008:9806  03d9             ADD BX,CX
1008:9808  8987b204         MOV word ptr [BX + 0x4b2],AX
1008:980c  668b460a         MOV EAX,dword ptr [BP + 0xa]
1008:9810  668987ae04       MOV dword ptr [BX + 0x4ae],EAX
1008:9815  33c0             XOR AX,AX
1008:9817  8987b604         MOV word ptr [BX + 0x4b6],AX
1008:981b  8987b804         MOV word ptr [BX + 0x4b8],AX
1008:981f  c787b404fd7f     MOV word ptr [BX + 0x4b4],0x7ffd
1008:9825  8987c004         MOV word ptr [BX + 0x4c0],AX
1008:9829  66c787c20400000000 MOV dword ptr [BX + 0x4c2],0x0
1008:9832  c787c6040100     MOV word ptr [BX + 0x4c6],0x1
1008:9838  8987c804         MOV word ptr [BX + 0x4c8],AX
1008:983c  8987ca04         MOV word ptr [BX + 0x4ca],AX
1008:9840  8987cc04         MOV word ptr [BX + 0x4cc],AX
1008:9844  16               PUSH SS
1008:9845  1f               POP DS
1008:9846  5f               POP DI
1008:9847  c9               LEAVE
1008:9848  ca0e00           RETF 0xe

; ==== FUN_1008_984c ====
1008:984c  55               PUSH BP
1008:984d  8bec             MOV BP,SP
1008:984f  57               PUSH DI
1008:9850  56               PUSH SI
1008:9851  8b4e0c           MOV CX,word ptr [BP + 0xc]
1008:9854  8b7e0a           MOV DI,word ptr [BP + 0xa]
1008:9857  c55e06           LDS BX,[BP + 0x6]
1008:985a  8bf1             MOV SI,CX
1008:985c  c1e602           SHL SI,0x2
1008:985f  03f1             ADD SI,CX
1008:9861  03f7             ADD SI,DI
1008:9863  c1e605           SHL SI,0x5
1008:9866  03f3             ADD SI,BX
1008:9868  662bc0           SUB EAX,EAX
1008:986b  8984b204         MOV word ptr [SI + 0x4b2],AX
1008:986f  668984ae04       MOV dword ptr [SI + 0x4ae],EAX
1008:9874  8984b604         MOV word ptr [SI + 0x4b6],AX
1008:9878  8984b804         MOV word ptr [SI + 0x4b8],AX
1008:987c  8984be04         MOV word ptr [SI + 0x4be],AX
1008:9880  c784b404fd7f     MOV word ptr [SI + 0x4b4],0x7ffd
1008:9886  8984c004         MOV word ptr [SI + 0x4c0],AX
1008:988a  66c784c20400000000 MOV dword ptr [SI + 0x4c2],0x0
1008:9893  c784c6040100     MOV word ptr [SI + 0x4c6],0x1
1008:9899  8984c804         MOV word ptr [SI + 0x4c8],AX
1008:989d  8984ca04         MOV word ptr [SI + 0x4ca],AX
1008:98a1  8984cc04         MOV word ptr [SI + 0x4cc],AX
1008:98a5  16               PUSH SS
1008:98a6  1f               POP DS
1008:98a7  5e               POP SI
1008:98a8  5f               POP DI
1008:98a9  c9               LEAVE
1008:98aa  ca0800           RETF 0x8

; ==== ui_HandleControlPanel ====
1008:98ae  c80a0000         ENTER 0xa,0x0
1008:98b2  57               PUSH DI
1008:98b3  56               PUSH SI
1008:98b4  8b7606           MOV SI,word ptr [BP + 0x6]
1008:98b7  33c0             XOR AX,AX
1008:98b9  8e4608           MOV ES,word ptr [BP + 0x8]
1008:98bc  268984de03       MOV word ptr ES:[SI + 0x3de],AX
1008:98c1  8946fe           MOV word ptr [BP + -0x2],AX
1008:98c4  8d843202         LEA AX,[SI + 0x232]
1008:98c8  8946fa           MOV word ptr [BP + -0x6],AX
1008:98cb  8c46fc           MOV word ptr [BP + -0x4],ES
LAB_1008_98ce:
1008:98ce  33ff             XOR DI,DI
LAB_1008_98d0:
1008:98d0  ff76fe           PUSH word ptr [BP + -0x2]
1008:98d3  57               PUSH DI
1008:98d4  ff7608           PUSH word ptr [BP + 0x8]
1008:98d7  56               PUSH SI
1008:98d8  8e4608           MOV ES,word ptr [BP + 0x8]
1008:98db  26c41c           LES BX,ES:[SI]
1008:98de  26ff9f2801       CALLF [BX + 0x128]
1008:98e3  47               INC DI
1008:98e4  83ff05           CMP DI,0x5
1008:98e7  7ce7             JL 0x1008:98d0
1008:98e9  c45efa           LES BX,[BP + -0x6]
1008:98ec  33c0             XOR AX,AX
1008:98ee  26c707ffff       MOV word ptr ES:[BX],0xffff
1008:98f3  2689878c00       MOV word ptr ES:[BX + 0x8c],AX
1008:98f8  8dbf34fe         LEA DI,[BX + 0xfe34]
1008:98fc  268905           MOV word ptr ES:[DI],AX
1008:98ff  8dbfc0fe         LEA DI,[BX + 0xfec0]
1008:9903  83c302           ADD BX,0x2
1008:9906  268905           MOV word ptr ES:[DI],AX
1008:9909  895efa           MOV word ptr [BP + -0x6],BX
1008:990c  ff46fe           INC word ptr [BP + -0x2]
1008:990f  837efe46         CMP word ptr [BP + -0x2],0x46
1008:9913  7cb9             JL 0x1008:98ce
1008:9915  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9918  2689847e01       MOV word ptr ES:[SI + 0x17e],AX
1008:991d  2689848001       MOV word ptr ES:[SI + 0x180],AX
1008:9922  2689848801       MOV word ptr ES:[SI + 0x188],AX
1008:9927  2689848601       MOV word ptr ES:[SI + 0x186],AX
1008:992c  2689848401       MOV word ptr ES:[SI + 0x184],AX
1008:9931  268984d603       MOV word ptr ES:[SI + 0x3d6],AX
1008:9936  50               PUSH AX
1008:9937  50               PUSH AX
1008:9938  50               PUSH AX
1008:9939  50               PUSH AX
1008:993a  06               PUSH ES
1008:993b  56               PUSH SI
1008:993c  26c41c           LES BX,ES:[SI]
1008:993f  895ef6           MOV word ptr [BP + -0xa],BX
1008:9942  8c46f8           MOV word ptr [BP + -0x8],ES
1008:9945  26ff9f1801       CALLF [BX + 0x118]
1008:994a  666a02           PUSH 0x2
1008:994d  666856010000     PUSH 0x156
1008:9953  666868010000     PUSH 0x168
1008:9959  66688000007d     PUSH 0x7d000080
1008:995f  ff7608           PUSH word ptr [BP + 0x8]
1008:9962  56               PUSH SI
1008:9963  c45ef6           LES BX,[BP + -0xa]
1008:9966  26ff9f1c01       CALLF [BX + 0x11c]
1008:996b  666800000100     PUSH 0x10000
1008:9971  666a00           PUSH 0x0
1008:9974  ff7608           PUSH word ptr [BP + 0x8]
1008:9977  56               PUSH SI
1008:9978  c45ef6           LES BX,[BP + -0xa]
1008:997b  26ff9f1801       CALLF [BX + 0x118]
1008:9980  666801000100     PUSH 0x10001
1008:9986  66686e010000     PUSH 0x16e
1008:998c  66688501c301     PUSH 0x1c30185
1008:9992  66688000147d     PUSH 0x7d140080
1008:9998  ff7608           PUSH word ptr [BP + 0x8]
1008:999b  56               PUSH SI
1008:999c  c45ef6           LES BX,[BP + -0xa]
1008:999f  26ff9f1c01       CALLF [BX + 0x11c]
1008:99a4  666802000100     PUSH 0x10002
1008:99aa  66685a010000     PUSH 0x15a
1008:99b0  66688501c301     PUSH 0x1c30185
1008:99b6  66688000147d     PUSH 0x7d140080
1008:99bc  ff7608           PUSH word ptr [BP + 0x8]
1008:99bf  56               PUSH SI
1008:99c0  c45ef6           LES BX,[BP + -0xa]
1008:99c3  26ff9f1c01       CALLF [BX + 0x11c]
1008:99c8  666804000100     PUSH 0x10004
1008:99ce  666864010000     PUSH 0x164
1008:99d4  66688501c301     PUSH 0x1c30185
1008:99da  66688000147d     PUSH 0x7d140080
1008:99e0  ff7608           PUSH word ptr [BP + 0x8]
1008:99e3  56               PUSH SI
1008:99e4  c45ef6           LES BX,[BP + -0xa]
1008:99e7  26ff9f1c01       CALLF [BX + 0x11c]
1008:99ec  8e4608           MOV ES,word ptr [BP + 0x8]
1008:99ef  26c784c0020100   MOV word ptr ES:[SI + 0x2c0],0x1
1008:99f6  666800000200     PUSH 0x20000
1008:99fc  666a00           PUSH 0x0
1008:99ff  06               PUSH ES
1008:9a00  56               PUSH SI
1008:9a01  c45ef6           LES BX,[BP + -0xa]
1008:9a04  26ff9f1801       CALLF [BX + 0x118]
1008:9a09  666801000200     PUSH 0x20001
1008:9a0f  66686f010000     PUSH 0x16f
1008:9a15  666892012400     PUSH 0x240192
1008:9a1b  66688000147d     PUSH 0x7d140080
1008:9a21  ff7608           PUSH word ptr [BP + 0x8]
1008:9a24  56               PUSH SI
1008:9a25  c45ef6           LES BX,[BP + -0xa]
1008:9a28  26ff9f1c01       CALLF [BX + 0x11c]
1008:9a2d  666802000200     PUSH 0x20002
1008:9a33  66685b010000     PUSH 0x15b
1008:9a39  666892012400     PUSH 0x240192
1008:9a3f  66688000147d     PUSH 0x7d140080
1008:9a45  ff7608           PUSH word ptr [BP + 0x8]
1008:9a48  56               PUSH SI
1008:9a49  c45ef6           LES BX,[BP + -0xa]
1008:9a4c  26ff9f1c01       CALLF [BX + 0x11c]
1008:9a51  666804000200     PUSH 0x20004
1008:9a57  666865010000     PUSH 0x165
1008:9a5d  666892012400     PUSH 0x240192
1008:9a63  66688000147d     PUSH 0x7d140080
1008:9a69  ff7608           PUSH word ptr [BP + 0x8]
1008:9a6c  56               PUSH SI
1008:9a6d  c45ef6           LES BX,[BP + -0xa]
1008:9a70  26ff9f1c01       CALLF [BX + 0x11c]
1008:9a75  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9a78  26c784c2020200   MOV word ptr ES:[SI + 0x2c2],0x2
1008:9a7f  666800000300     PUSH 0x30000
1008:9a85  666a00           PUSH 0x0
1008:9a88  06               PUSH ES
1008:9a89  56               PUSH SI
1008:9a8a  c45ef6           LES BX,[BP + -0xa]
1008:9a8d  26ff9f1801       CALLF [BX + 0x118]
1008:9a92  666801000300     PUSH 0x30001
1008:9a98  666870010000     PUSH 0x170
1008:9a9e  66688601d600     PUSH 0xd60186
1008:9aa4  66688000147d     PUSH 0x7d140080
1008:9aaa  1e               PUSH DS
1008:9aab  680821           PUSH 0x2108
1008:9aae  666805000200     PUSH 0x20005
1008:9ab4  666800003c00     PUSH 0x3c0000
1008:9aba  ff7608           PUSH word ptr [BP + 0x8]
1008:9abd  56               PUSH SI
1008:9abe  c45ef6           LES BX,[BP + -0xa]
1008:9ac1  26ff9f2001       CALLF [BX + 0x120]
1008:9ac6  666802000300     PUSH 0x30002
1008:9acc  66685c010000     PUSH 0x15c
1008:9ad2  66688601d600     PUSH 0xd60186
1008:9ad8  66688000147d     PUSH 0x7d140080
1008:9ade  1e               PUSH DS
1008:9adf  680821           PUSH 0x2108
1008:9ae2  666805000200     PUSH 0x20005
1008:9ae8  666800003c00     PUSH 0x3c0000
1008:9aee  ff7608           PUSH word ptr [BP + 0x8]
1008:9af1  56               PUSH SI
1008:9af2  c45ef6           LES BX,[BP + -0xa]
1008:9af5  26ff9f2001       CALLF [BX + 0x120]
1008:9afa  666804000300     PUSH 0x30004
1008:9b00  666866010000     PUSH 0x166
1008:9b06  66688601d600     PUSH 0xd60186
1008:9b0c  66688000147d     PUSH 0x7d140080
1008:9b12  1e               PUSH DS
1008:9b13  680821           PUSH 0x2108
1008:9b16  666805000200     PUSH 0x20005
1008:9b1c  666800003c00     PUSH 0x3c0000
1008:9b22  ff7608           PUSH word ptr [BP + 0x8]
1008:9b25  56               PUSH SI
1008:9b26  c45ef6           LES BX,[BP + -0xa]
1008:9b29  26ff9f2001       CALLF [BX + 0x120]
1008:9b2e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9b31  26c784c4020300   MOV word ptr ES:[SI + 0x2c4],0x3
1008:9b38  666800000400     PUSH 0x40000
1008:9b3e  666a00           PUSH 0x0
1008:9b41  06               PUSH ES
1008:9b42  56               PUSH SI
1008:9b43  c45ef6           LES BX,[BP + -0xa]
1008:9b46  26ff9f1801       CALLF [BX + 0x118]
1008:9b4b  666801000400     PUSH 0x40001
1008:9b51  666871010000     PUSH 0x171
1008:9b57  666885011102     PUSH 0x2110185
1008:9b5d  66688000147d     PUSH 0x7d140080
1008:9b63  ff7608           PUSH word ptr [BP + 0x8]
1008:9b66  56               PUSH SI
1008:9b67  c45ef6           LES BX,[BP + -0xa]
1008:9b6a  26ff9f1c01       CALLF [BX + 0x11c]
1008:9b6f  666802000400     PUSH 0x40002
1008:9b75  66685d010000     PUSH 0x15d
1008:9b7b  666885011102     PUSH 0x2110185
1008:9b81  66688000147d     PUSH 0x7d140080
1008:9b87  ff7608           PUSH word ptr [BP + 0x8]
1008:9b8a  56               PUSH SI
1008:9b8b  c45ef6           LES BX,[BP + -0xa]
1008:9b8e  26ff9f1c01       CALLF [BX + 0x11c]
1008:9b93  666804000400     PUSH 0x40004
1008:9b99  666867010000     PUSH 0x167
1008:9b9f  666885011102     PUSH 0x2110185
1008:9ba5  66688000147d     PUSH 0x7d140080
1008:9bab  ff7608           PUSH word ptr [BP + 0x8]
1008:9bae  56               PUSH SI
1008:9baf  c45ef6           LES BX,[BP + -0xa]
1008:9bb2  26ff9f1c01       CALLF [BX + 0x11c]
1008:9bb7  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9bba  26c784c6020400   MOV word ptr ES:[SI + 0x2c6],0x4
1008:9bc1  666800000900     PUSH 0x90000
1008:9bc7  666a00           PUSH 0x0
1008:9bca  06               PUSH ES
1008:9bcb  56               PUSH SI
1008:9bcc  c45ef6           LES BX,[BP + -0xa]
1008:9bcf  26ff9f1801       CALLF [BX + 0x118]
1008:9bd4  666801000900     PUSH 0x90001
1008:9bda  6668ac010000     PUSH 0x1ac
1008:9be0  666886011c01     PUSH 0x11c0186
1008:9be6  66688000147d     PUSH 0x7d140080
1008:9bec  1e               PUSH DS
1008:9bed  681821           PUSH 0x2118
1008:9bf0  666805000200     PUSH 0x20005
1008:9bf6  666800003c00     PUSH 0x3c0000
1008:9bfc  ff7608           PUSH word ptr [BP + 0x8]
1008:9bff  56               PUSH SI
1008:9c00  c45ef6           LES BX,[BP + -0xa]
1008:9c03  26ff9f2001       CALLF [BX + 0x120]
1008:9c08  666802000900     PUSH 0x90002
1008:9c0e  6668ab010000     PUSH 0x1ab
1008:9c14  666886011c01     PUSH 0x11c0186
1008:9c1a  66688000147d     PUSH 0x7d140080
1008:9c20  1e               PUSH DS
1008:9c21  681821           PUSH 0x2118
1008:9c24  666805000200     PUSH 0x20005
1008:9c2a  666800003c00     PUSH 0x3c0000
1008:9c30  ff7608           PUSH word ptr [BP + 0x8]
1008:9c33  56               PUSH SI
1008:9c34  c45ef6           LES BX,[BP + -0xa]
1008:9c37  26ff9f2001       CALLF [BX + 0x120]
1008:9c3c  666804000900     PUSH 0x90004
1008:9c42  6668ad010000     PUSH 0x1ad
1008:9c48  666886011c01     PUSH 0x11c0186
1008:9c4e  66688000147d     PUSH 0x7d140080
1008:9c54  1e               PUSH DS
1008:9c55  681821           PUSH 0x2118
1008:9c58  666805000200     PUSH 0x20005
1008:9c5e  666800003c00     PUSH 0x3c0000
1008:9c64  ff7608           PUSH word ptr [BP + 0x8]
1008:9c67  56               PUSH SI
1008:9c68  c45ef6           LES BX,[BP + -0xa]
1008:9c6b  26ff9f2001       CALLF [BX + 0x120]
1008:9c70  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9c73  26c784d0020900   MOV word ptr ES:[SI + 0x2d0],0x9
1008:9c7a  666800000500     PUSH 0x50000
1008:9c80  666a00           PUSH 0x0
1008:9c83  06               PUSH ES
1008:9c84  56               PUSH SI
1008:9c85  c45ef6           LES BX,[BP + -0xa]
1008:9c88  26ff9f1801       CALLF [BX + 0x118]
1008:9c8d  666801000500     PUSH 0x50001
1008:9c93  6668ae010000     PUSH 0x1ae
1008:9c99  66686e01ea00     PUSH 0xea016e
1008:9c9f  66688000147d     PUSH 0x7d140080
1008:9ca5  1e               PUSH DS
1008:9ca6  68f61f           PUSH 0x1ff6
1008:9ca9  666855000100     PUSH 0x10055
1008:9caf  666806000b00     PUSH 0xb0006
1008:9cb5  ff7608           PUSH word ptr [BP + 0x8]
1008:9cb8  56               PUSH SI
1008:9cb9  c45ef6           LES BX,[BP + -0xa]
1008:9cbc  26ff9f2001       CALLF [BX + 0x120]
1008:9cc1  666802000500     PUSH 0x50002
1008:9cc7  6668ae010000     PUSH 0x1ae
1008:9ccd  66686e01ea00     PUSH 0xea016e
1008:9cd3  66688000147d     PUSH 0x7d140080
1008:9cd9  1e               PUSH DS
1008:9cda  68f61f           PUSH 0x1ff6
1008:9cdd  666855000100     PUSH 0x10055
1008:9ce3  666806000b00     PUSH 0xb0006
1008:9ce9  ff7608           PUSH word ptr [BP + 0x8]
1008:9cec  56               PUSH SI
1008:9ced  c45ef6           LES BX,[BP + -0xa]
1008:9cf0  26ff9f2001       CALLF [BX + 0x120]
1008:9cf5  666804000500     PUSH 0x50004
1008:9cfb  6668ae010000     PUSH 0x1ae
1008:9d01  66686f01eb00     PUSH 0xeb016f
1008:9d07  66688000147d     PUSH 0x7d140080
1008:9d0d  1e               PUSH DS
1008:9d0e  68f61f           PUSH 0x1ff6
1008:9d11  666854000100     PUSH 0x10054
1008:9d17  666806000a00     PUSH 0xa0006
1008:9d1d  ff7608           PUSH word ptr [BP + 0x8]
1008:9d20  56               PUSH SI
1008:9d21  c45ef6           LES BX,[BP + -0xa]
1008:9d24  26ff9f2001       CALLF [BX + 0x120]
1008:9d29  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9d2c  26c784c8020500   MOV word ptr ES:[SI + 0x2c8],0x5
1008:9d33  666800000600     PUSH 0x60000
1008:9d39  666a00           PUSH 0x0
1008:9d3c  06               PUSH ES
1008:9d3d  56               PUSH SI
1008:9d3e  c45ef6           LES BX,[BP + -0xa]
1008:9d41  26ff9f1801       CALLF [BX + 0x118]
1008:9d46  666801000600     PUSH 0x60001
1008:9d4c  666873010000     PUSH 0x173
1008:9d52  666886016201     PUSH 0x1620186
1008:9d58  66688000147d     PUSH 0x7d140080
1008:9d5e  1e               PUSH DS
1008:9d5f  682821           PUSH 0x2128
1008:9d62  666805000200     PUSH 0x20005
1008:9d68  666800003c00     PUSH 0x3c0000
1008:9d6e  ff7608           PUSH word ptr [BP + 0x8]
1008:9d71  56               PUSH SI
1008:9d72  c45ef6           LES BX,[BP + -0xa]
1008:9d75  26ff9f2001       CALLF [BX + 0x120]
1008:9d7a  666802000600     PUSH 0x60002
1008:9d80  66685f010000     PUSH 0x15f
1008:9d86  666886016201     PUSH 0x1620186
1008:9d8c  66688000147d     PUSH 0x7d140080
1008:9d92  1e               PUSH DS
1008:9d93  682821           PUSH 0x2128
1008:9d96  666805000200     PUSH 0x20005
1008:9d9c  666800003c00     PUSH 0x3c0000
1008:9da2  ff7608           PUSH word ptr [BP + 0x8]
1008:9da5  56               PUSH SI
1008:9da6  c45ef6           LES BX,[BP + -0xa]
1008:9da9  26ff9f2001       CALLF [BX + 0x120]
1008:9dae  666804000600     PUSH 0x60004
1008:9db4  666869010000     PUSH 0x169
1008:9dba  666886016201     PUSH 0x1620186
1008:9dc0  66688000147d     PUSH 0x7d140080
1008:9dc6  1e               PUSH DS
1008:9dc7  682821           PUSH 0x2128
1008:9dca  666805000200     PUSH 0x20005
1008:9dd0  666800003c00     PUSH 0x3c0000
1008:9dd6  ff7608           PUSH word ptr [BP + 0x8]
1008:9dd9  56               PUSH SI
1008:9dda  c45ef6           LES BX,[BP + -0xa]
1008:9ddd  26ff9f2001       CALLF [BX + 0x120]
1008:9de2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9de5  26c784ca020600   MOV word ptr ES:[SI + 0x2ca],0x6
1008:9dec  666800000700     PUSH 0x70000
1008:9df2  666a00           PUSH 0x0
1008:9df5  06               PUSH ES
1008:9df6  56               PUSH SI
1008:9df7  c45ef6           LES BX,[BP + -0xa]
1008:9dfa  26ff9f1801       CALLF [BX + 0x118]
1008:9dff  666801000700     PUSH 0x70001
1008:9e05  666874010000     PUSH 0x174
1008:9e0b  666884017b00     PUSH 0x7b0184
1008:9e11  66688000147d     PUSH 0x7d140080
1008:9e17  ff7608           PUSH word ptr [BP + 0x8]
1008:9e1a  56               PUSH SI
1008:9e1b  c45ef6           LES BX,[BP + -0xa]
1008:9e1e  26ff9f1c01       CALLF [BX + 0x11c]
1008:9e23  666802000700     PUSH 0x70002
1008:9e29  666860010000     PUSH 0x160
1008:9e2f  666884017b00     PUSH 0x7b0184
1008:9e35  66688000147d     PUSH 0x7d140080
1008:9e3b  ff7608           PUSH word ptr [BP + 0x8]
1008:9e3e  56               PUSH SI
1008:9e3f  c45ef6           LES BX,[BP + -0xa]
1008:9e42  26ff9f1c01       CALLF [BX + 0x11c]
1008:9e47  666804000700     PUSH 0x70004
1008:9e4d  66686a010000     PUSH 0x16a
1008:9e53  666884017b00     PUSH 0x7b0184
1008:9e59  66688000147d     PUSH 0x7d140080
1008:9e5f  ff7608           PUSH word ptr [BP + 0x8]
1008:9e62  56               PUSH SI
1008:9e63  c45ef6           LES BX,[BP + -0xa]
1008:9e66  26ff9f1c01       CALLF [BX + 0x11c]
1008:9e6b  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9e6e  26c784cc020700   MOV word ptr ES:[SI + 0x2cc],0x7
1008:9e75  666800000800     PUSH 0x80000
1008:9e7b  666a00           PUSH 0x0
1008:9e7e  06               PUSH ES
1008:9e7f  56               PUSH SI
1008:9e80  c45ef6           LES BX,[BP + -0xa]
1008:9e83  26ff9f1801       CALLF [BX + 0x118]
1008:9e88  666802000800     PUSH 0x80002
1008:9e8e  6668b3010000     PUSH 0x1b3
1008:9e94  66684d010500     PUSH 0x5014d
1008:9e9a  66680000147d     PUSH 0x7d140000
1008:9ea0  ff7608           PUSH word ptr [BP + 0x8]
1008:9ea3  56               PUSH SI
1008:9ea4  c45ef6           LES BX,[BP + -0xa]
1008:9ea7  26ff9f1c01       CALLF [BX + 0x11c]
1008:9eac  666804000800     PUSH 0x80004
1008:9eb2  6668b2010000     PUSH 0x1b2
1008:9eb8  66684d010500     PUSH 0x5014d
1008:9ebe  66680000147d     PUSH 0x7d140000
1008:9ec4  ff7608           PUSH word ptr [BP + 0x8]
1008:9ec7  56               PUSH SI
1008:9ec8  c45ef6           LES BX,[BP + -0xa]
1008:9ecb  26ff9f1c01       CALLF [BX + 0x11c]
1008:9ed0  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9ed3  26c784ce020800   MOV word ptr ES:[SI + 0x2ce],0x8
1008:9eda  666800000a00     PUSH 0xa0000
1008:9ee0  666a00           PUSH 0x0
1008:9ee3  06               PUSH ES
1008:9ee4  56               PUSH SI
1008:9ee5  c45ef6           LES BX,[BP + -0xa]
1008:9ee8  26ff9f1801       CALLF [BX + 0x118]
1008:9eed  666801000a00     PUSH 0xa0001
1008:9ef3  666a00           PUSH 0x0
1008:9ef6  ff7608           PUSH word ptr [BP + 0x8]
1008:9ef9  56               PUSH SI
1008:9efa  c45ef6           LES BX,[BP + -0xa]
1008:9efd  26ff9f1801       CALLF [BX + 0x118]
1008:9f02  666802000a00     PUSH 0xa0002
1008:9f08  666887010000     PUSH 0x187
1008:9f0e  66684901ef00     PUSH 0xef0149
1008:9f14  66688000147d     PUSH 0x7d140080
1008:9f1a  ff7608           PUSH word ptr [BP + 0x8]
1008:9f1d  56               PUSH SI
1008:9f1e  c45ef6           LES BX,[BP + -0xa]
1008:9f21  26ff9f1c01       CALLF [BX + 0x11c]
1008:9f26  666804000a00     PUSH 0xa0004
1008:9f2c  666891010000     PUSH 0x191
1008:9f32  66684901ef00     PUSH 0xef0149
1008:9f38  66688000147d     PUSH 0x7d140080
1008:9f3e  ff7608           PUSH word ptr [BP + 0x8]
1008:9f41  56               PUSH SI
1008:9f42  c45ef6           LES BX,[BP + -0xa]
1008:9f45  26ff9f1c01       CALLF [BX + 0x11c]
1008:9f4a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9f4d  26c784d2020a00   MOV word ptr ES:[SI + 0x2d2],0xa
1008:9f54  666800000b00     PUSH 0xb0000
1008:9f5a  666a00           PUSH 0x0
1008:9f5d  06               PUSH ES
1008:9f5e  56               PUSH SI
1008:9f5f  c45ef6           LES BX,[BP + -0xa]
1008:9f62  26ff9f1801       CALLF [BX + 0x118]
1008:9f67  666802000b00     PUSH 0xb0002
1008:9f6d  666877010000     PUSH 0x177
1008:9f73  66684d013f02     PUSH 0x23f014d
1008:9f79  66680000147d     PUSH 0x7d140000
1008:9f7f  ff7608           PUSH word ptr [BP + 0x8]
1008:9f82  56               PUSH SI
1008:9f83  c45ef6           LES BX,[BP + -0xa]
1008:9f86  26ff9f1c01       CALLF [BX + 0x11c]
1008:9f8b  666804000b00     PUSH 0xb0004
1008:9f91  666878010000     PUSH 0x178
1008:9f97  66684d013f02     PUSH 0x23f014d
1008:9f9d  66680000147d     PUSH 0x7d140000
1008:9fa3  ff7608           PUSH word ptr [BP + 0x8]
1008:9fa6  56               PUSH SI
1008:9fa7  c45ef6           LES BX,[BP + -0xa]
1008:9faa  26ff9f1c01       CALLF [BX + 0x11c]
1008:9faf  8e4608           MOV ES,word ptr [BP + 0x8]
1008:9fb2  26c784d4020b00   MOV word ptr ES:[SI + 0x2d4],0xb
1008:9fb9  666800000c00     PUSH 0xc0000
1008:9fbf  666a00           PUSH 0x0
1008:9fc2  06               PUSH ES
1008:9fc3  56               PUSH SI
1008:9fc4  c45ef6           LES BX,[BP + -0xa]
1008:9fc7  26ff9f1801       CALLF [BX + 0x118]
1008:9fcc  666801000c00     PUSH 0xc0001
1008:9fd2  666895010000     PUSH 0x195
1008:9fd8  666832001f00     PUSH 0x1f0032
1008:9fde  66680000147d     PUSH 0x7d140000
1008:9fe4  1e               PUSH DS
1008:9fe5  681620           PUSH 0x2016
1008:9fe8  66684b000100     PUSH 0x1004b
1008:9fee  666802000300     PUSH 0x30002
1008:9ff4  ff7608           PUSH word ptr [BP + 0x8]
1008:9ff7  56               PUSH SI
1008:9ff8  c45ef6           LES BX,[BP + -0xa]
1008:9ffb  26ff9f2001       CALLF [BX + 0x120]
1008:a000  666802000c00     PUSH 0xc0002
1008:a006  666895010000     PUSH 0x195
1008:a00c  666832001f00     PUSH 0x1f0032
1008:a012  66680000147d     PUSH 0x7d140000
1008:a018  1e               PUSH DS
1008:a019  681620           PUSH 0x2016
1008:a01c  66684b000100     PUSH 0x1004b
1008:a022  666802000300     PUSH 0x30002
1008:a028  ff7608           PUSH word ptr [BP + 0x8]
1008:a02b  56               PUSH SI
1008:a02c  c45ef6           LES BX,[BP + -0xa]
1008:a02f  26ff9f2001       CALLF [BX + 0x120]
1008:a034  666803000c00     PUSH 0xc0003
1008:a03a  666894010000     PUSH 0x194
1008:a040  666832001f00     PUSH 0x1f0032
1008:a046  66680000147d     PUSH 0x7d140000
1008:a04c  1e               PUSH DS
1008:a04d  681620           PUSH 0x2016
1008:a050  66684b000100     PUSH 0x1004b
1008:a056  666802000300     PUSH 0x30002
1008:a05c  ff7608           PUSH word ptr [BP + 0x8]
1008:a05f  56               PUSH SI
1008:a060  c45ef6           LES BX,[BP + -0xa]
1008:a063  26ff9f2001       CALLF [BX + 0x120]
1008:a068  666804000c00     PUSH 0xc0004
1008:a06e  666896010000     PUSH 0x196
1008:a074  666832001f00     PUSH 0x1f0032
1008:a07a  66680000147d     PUSH 0x7d140000
1008:a080  1e               PUSH DS
1008:a081  681620           PUSH 0x2016
1008:a084  666804000100     PUSH 0x10004
1008:a08a  666800000300     PUSH 0x30000
1008:a090  ff7608           PUSH word ptr [BP + 0x8]
1008:a093  56               PUSH SI
1008:a094  c45ef6           LES BX,[BP + -0xa]
1008:a097  26ff9f2001       CALLF [BX + 0x120]
1008:a09c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:a09f  26c784d602ffff   MOV word ptr ES:[SI + 0x2d6],0xffff
1008:a0a6  666800000d00     PUSH 0xd0000
1008:a0ac  666a00           PUSH 0x0
1008:a0af  06               PUSH ES
1008:a0b0  56               PUSH SI
1008:a0b1  c45ef6           LES BX,[BP + -0xa]
1008:a0b4  26ff9f1801       CALLF [BX + 0x118]
1008:a0b9  666801000d00     PUSH 0xd0001
1008:a0bf  666895010000     PUSH 0x195
1008:a0c5  66683200cb01     PUSH 0x1cb0032
1008:a0cb  66680000147d     PUSH 0x7d140000
1008:a0d1  1e               PUSH DS
1008:a0d2  683620           PUSH 0x2036
1008:a0d5  66684b000100     PUSH 0x1004b
1008:a0db  666802000300     PUSH 0x30002
1008:a0e1  ff7608           PUSH word ptr [BP + 0x8]
1008:a0e4  56               PUSH SI
1008:a0e5  c45ef6           LES BX,[BP + -0xa]
1008:a0e8  26ff9f2001       CALLF [BX + 0x120]
1008:a0ed  666802000d00     PUSH 0xd0002
1008:a0f3  666895010000     PUSH 0x195
1008:a0f9  66683200cb01     PUSH 0x1cb0032
1008:a0ff  66680000147d     PUSH 0x7d140000
1008:a105  1e               PUSH DS
1008:a106  683620           PUSH 0x2036
1008:a109  66684b000100     PUSH 0x1004b
1008:a10f  666802000300     PUSH 0x30002
1008:a115  ff7608           PUSH word ptr [BP + 0x8]
1008:a118  56               PUSH SI
1008:a119  c45ef6           LES BX,[BP + -0xa]
1008:a11c  26ff9f2001       CALLF [BX + 0x120]
1008:a121  666803000d00     PUSH 0xd0003
1008:a127  666894010000     PUSH 0x194
1008:a12d  66683200cb01     PUSH 0x1cb0032
1008:a133  66680000147d     PUSH 0x7d140000
1008:a139  1e               PUSH DS
1008:a13a  683620           PUSH 0x2036
1008:a13d  66684b000100     PUSH 0x1004b
1008:a143  666802000300     PUSH 0x30002
1008:a149  ff7608           PUSH word ptr [BP + 0x8]
1008:a14c  56               PUSH SI
1008:a14d  c45ef6           LES BX,[BP + -0xa]
1008:a150  26ff9f2001       CALLF [BX + 0x120]
1008:a155  666804000d00     PUSH 0xd0004
1008:a15b  666896010000     PUSH 0x196
1008:a161  66683200cb01     PUSH 0x1cb0032
1008:a167  66680000147d     PUSH 0x7d140000
1008:a16d  1e               PUSH DS
1008:a16e  683620           PUSH 0x2036
1008:a171  666804000100     PUSH 0x10004
1008:a177  666800000300     PUSH 0x30000
1008:a17d  ff7608           PUSH word ptr [BP + 0x8]
1008:a180  56               PUSH SI
1008:a181  c45ef6           LES BX,[BP + -0xa]
1008:a184  26ff9f2001       CALLF [BX + 0x120]
1008:a189  8e4608           MOV ES,word ptr [BP + 0x8]
1008:a18c  26c784d802feff   MOV word ptr ES:[SI + 0x2d8],0xfffe
1008:a193  666800000e00     PUSH 0xe0000
1008:a199  666a00           PUSH 0x0
1008:a19c  06               PUSH ES
1008:a19d  56               PUSH SI
1008:a19e  c45ef6           LES BX,[BP + -0xa]
1008:a1a1  26ff9f1801       CALLF [BX + 0x118]
1008:a1a6  666801000e00     PUSH 0xe0001
1008:a1ac  666895010000     PUSH 0x195
1008:a1b2  6668a5011f00     PUSH 0x1f01a5
1008:a1b8  66680000147d     PUSH 0x7d140000
1008:a1be  1e               PUSH DS
1008:a1bf  685620           PUSH 0x2056
1008:a1c2  66684b000100     PUSH 0x1004b
1008:a1c8  666802000300     PUSH 0x30002
1008:a1ce  ff7608           PUSH word ptr [BP + 0x8]
1008:a1d1  56               PUSH SI
1008:a1d2  c45ef6           LES BX,[BP + -0xa]
1008:a1d5  26ff9f2001       CALLF [BX + 0x120]
1008:a1da  666802000e00     PUSH 0xe0002
1008:a1e0  666895010000     PUSH 0x195
1008:a1e6  6668a5011f00     PUSH 0x1f01a5
1008:a1ec  66680000147d     PUSH 0x7d140000
1008:a1f2  1e               PUSH DS
1008:a1f3  685620           PUSH 0x2056
1008:a1f6  66684b000100     PUSH 0x1004b
1008:a1fc  666802000300     PUSH 0x30002
1008:a202  ff7608           PUSH word ptr [BP + 0x8]
1008:a205  56               PUSH SI
1008:a206  c45ef6           LES BX,[BP + -0xa]
1008:a209  26ff9f2001       CALLF [BX + 0x120]
1008:a20e  666803000e00     PUSH 0xe0003
1008:a214  666894010000     PUSH 0x194
1008:a21a  6668a5011f00     PUSH 0x1f01a5
1008:a220  66680000147d     PUSH 0x7d140000
1008:a226  1e               PUSH DS
1008:a227  685620           PUSH 0x2056
1008:a22a  66684b000100     PUSH 0x1004b
1008:a230  666802000300     PUSH 0x30002
1008:a236  ff7608           PUSH word ptr [BP + 0x8]
1008:a239  56               PUSH SI
1008:a23a  c45ef6           LES BX,[BP + -0xa]
1008:a23d  26ff9f2001       CALLF [BX + 0x120]
1008:a242  666804000e00     PUSH 0xe0004
1008:a248  666896010000     PUSH 0x196
1008:a24e  6668a5011f00     PUSH 0x1f01a5
1008:a254  66680000147d     PUSH 0x7d140000
1008:a25a  1e               PUSH DS
1008:a25b  685620           PUSH 0x2056
1008:a25e  666804000100     PUSH 0x10004
1008:a264  666800000300     PUSH 0x30000
1008:a26a  ff7608           PUSH word ptr [BP + 0x8]
1008:a26d  56               PUSH SI
1008:a26e  c45ef6           LES BX,[BP + -0xa]
1008:a271  26ff9f2001       CALLF [BX + 0x120]
1008:a276  8e4608           MOV ES,word ptr [BP + 0x8]
1008:a279  26c784da02fdff   MOV word ptr ES:[SI + 0x2da],0xfffd
1008:a280  666800000f00     PUSH 0xf0000
1008:a286  666a00           PUSH 0x0
1008:a289  06               PUSH ES
1008:a28a  56               PUSH SI
1008:a28b  c45ef6           LES BX,[BP + -0xa]
1008:a28e  26ff9f1801       CALLF [BX + 0x118]
1008:a293  666801000f00     PUSH 0xf0001
1008:a299  666895010000     PUSH 0x195
1008:a29f  6668a501cb01     PUSH 0x1cb01a5
1008:a2a5  66680000147d     PUSH 0x7d140000
1008:a2ab  1e               PUSH DS
1008:a2ac  687620           PUSH 0x2076
1008:a2af  66684b000100     PUSH 0x1004b
1008:a2b5  666802000300     PUSH 0x30002
1008:a2bb  ff7608           PUSH word ptr [BP + 0x8]
1008:a2be  56               PUSH SI
1008:a2bf  c45ef6           LES BX,[BP + -0xa]
1008:a2c2  26ff9f2001       CALLF [BX + 0x120]
1008:a2c7  666802000f00     PUSH 0xf0002
1008:a2cd  666895010000     PUSH 0x195
1008:a2d3  6668a501cb01     PUSH 0x1cb01a5
1008:a2d9  66680000147d     PUSH 0x7d140000
1008:a2df  1e               PUSH DS
1008:a2e0  687620           PUSH 0x2076
1008:a2e3  66684b000100     PUSH 0x1004b
1008:a2e9  666802000300     PUSH 0x30002
1008:a2ef  ff7608           PUSH word ptr [BP + 0x8]
1008:a2f2  56               PUSH SI
1008:a2f3  c45ef6           LES BX,[BP + -0xa]
1008:a2f6  26ff9f2001       CALLF [BX + 0x120]
1008:a2fb  666803000f00     PUSH 0xf0003
1008:a301  666894010000     PUSH 0x194
1008:a307  6668a501cb01     PUSH 0x1cb01a5
1008:a30d  66680000147d     PUSH 0x7d140000
1008:a313  1e               PUSH DS
1008:a314  687620           PUSH 0x2076
1008:a317  66684b000100     PUSH 0x1004b
1008:a31d  666802000300     PUSH 0x30002
1008:a323  ff7608           PUSH word ptr [BP + 0x8]
1008:a326  56               PUSH SI
1008:a327  c45ef6           LES BX,[BP + -0xa]
1008:a32a  26ff9f2001       CALLF [BX + 0x120]
1008:a32f  666804000f00     PUSH 0xf0004
1008:a335  666896010000     PUSH 0x196
1008:a33b  6668a501cb01     PUSH 0x1cb01a5
1008:a341  66680000147d     PUSH 0x7d140000
1008:a347  1e               PUSH DS
1008:a348  687620           PUSH 0x2076
1008:a34b  666804000100     PUSH 0x10004
1008:a351  666800000300     PUSH 0x30000
1008:a357  ff7608           PUSH word ptr [BP + 0x8]
1008:a35a  56               PUSH SI
1008:a35b  c45ef6           LES BX,[BP + -0xa]
1008:a35e  26ff9f2001       CALLF [BX + 0x120]
1008:a363  8e4608           MOV ES,word ptr [BP + 0x8]
1008:a366  26c784dc02fcff   MOV word ptr ES:[SI + 0x2dc],0xfffc
1008:a36d  666800001000     PUSH 0x100000
1008:a373  666a00           PUSH 0x0
1008:a376  06               PUSH ES
1008:a377  56               PUSH SI
1008:a378  c45ef6           LES BX,[BP + -0xa]
1008:a37b  26ff9f1801       CALLF [BX + 0x118]
1008:a380  666801001000     PUSH 0x100001
1008:a386  666a00           PUSH 0x0
1008:a389  666a00           PUSH 0x0
1008:a38c  66680000147d     PUSH 0x7d140000
1008:a392  1e               PUSH DS
1008:a393  681620           PUSH 0x2016
1008:a396  66687e000100     PUSH 0x1007e
1008:a39c  666806009000     PUSH 0x900006
1008:a3a2  ff7608           PUSH word ptr [BP + 0x8]
1008:a3a5  56               PUSH SI
1008:a3a6  c45ef6           LES BX,[BP + -0xa]
1008:a3a9  26ff9f2001       CALLF [BX + 0x120]
1008:a3ae  666803001000     PUSH 0x100003
1008:a3b4  666a00           PUSH 0x0
1008:a3b7  666a00           PUSH 0x0
1008:a3ba  66680000147d     PUSH 0x7d140000
1008:a3c0  1e               PUSH DS
1008:a3c1  681620           PUSH 0x2016
1008:a3c4  66687e000200     PUSH 0x2007e
1008:a3ca  666806009000     PUSH 0x900006
1008:a3d0  ff7608           PUSH word ptr [BP + 0x8]
1008:a3d3  56               PUSH SI
1008:a3d4  c45ef6           LES BX,[BP + -0xa]
1008:a3d7  26ff9f2001       CALLF [BX + 0x120]
1008:a3dc  8e4608           MOV ES,word ptr [BP + 0x8]
1008:a3df  26c784de02ffff   MOV word ptr ES:[SI + 0x2de],0xffff
1008:a3e6  666800001100     PUSH 0x110000
1008:a3ec  666a00           PUSH 0x0
1008:a3ef  06               PUSH ES
1008:a3f0  56               PUSH SI
1008:a3f1  c45ef6           LES BX,[BP + -0xa]
1008:a3f4  26ff9f1801       CALLF [BX + 0x118]
1008:a3f9  666801001100     PUSH 0x110001
1008:a3ff  666a00           PUSH 0x0
1008:a402  666a00           PUSH 0x0
1008:a405  66680000147d     PUSH 0x7d140000
1008:a40b  1e               PUSH DS
1008:a40c  683620           PUSH 0x2036
1008:a40f  6668f7010100     PUSH 0x101f7
1008:a415  666806008b00     PUSH 0x8b0006
1008:a41b  ff7608           PUSH word ptr [BP + 0x8]
1008:a41e  56               PUSH SI
1008:a41f  c45ef6           LES BX,[BP + -0xa]
1008:a422  26ff9f2001       CALLF [BX + 0x120]
1008:a427  666803001100     PUSH 0x110003
1008:a42d  666a00           PUSH 0x0
1008:a430  666a00           PUSH 0x0
1008:a433  66680000147d     PUSH 0x7d140000
1008:a439  1e               PUSH DS
1008:a43a  683620           PUSH 0x2036
1008:a43d  6668f7010200     PUSH 0x201f7
1008:a443  666806008b00     PUSH 0x8b0006
1008:a449  ff7608           PUSH word ptr [BP + 0x8]
1008:a44c  56               PUSH SI
1008:a44d  c45ef6           LES BX,[BP + -0xa]
1008:a450  26ff9f2001       CALLF [BX + 0x120]
1008:a455  8e4608           MOV ES,word ptr [BP + 0x8]
1008:a458  26c784e002feff   MOV word ptr ES:[SI + 0x2e0],0xfffe
1008:a45f  666800001200     PUSH 0x120000
1008:a465  666a00           PUSH 0x0
1008:a468  06               PUSH ES
1008:a469  56               PUSH SI
1008:a46a  c45ef6           LES BX,[BP + -0xa]
1008:a46d  26ff9f1801       CALLF [BX + 0x118]
1008:a472  666801001200     PUSH 0x120001
1008:a478  666a00           PUSH 0x0
1008:a47b  666a00           PUSH 0x0
1008:a47e  66680000147d     PUSH 0x7d140000
1008:a484  1e               PUSH DS
1008:a485  685620           PUSH 0x2056
1008:a488  666886000100     PUSH 0x10086
1008:a48e  666806005701     PUSH 0x1570006
1008:a494  ff7608           PUSH word ptr [BP + 0x8]
1008:a497  56               PUSH SI
1008:a498  c45ef6           LES BX,[BP + -0xa]
1008:a49b  26ff9f2001       CALLF [BX + 0x120]
1008:a4a0  666803001200     PUSH 0x120003
1008:a4a6  666a00           PUSH 0x0
1008:a4a9  666a00           PUSH 0x0
1008:a4ac  66680000147d     PUSH 0x7d140000
1008:a4b2  1e               PUSH DS
1008:a4b3  685620           PUSH 0x2056
1008:a4b6  666886000200     PUSH 0x20086
1008:a4bc  666806005701     PUSH 0x1570006
1008:a4c2  ff7608           PUSH word ptr [BP + 0x8]
1008:a4c5  56               PUSH SI
1008:a4c6  c45ef6           LES BX,[BP + -0xa]
1008:a4c9  26ff9f2001       CALLF [BX + 0x120]
1008:a4ce  8e4608           MOV ES,word ptr [BP + 0x8]
1008:a4d1  26c784e202fdff   MOV word ptr ES:[SI + 0x2e2],0xfffd
1008:a4d8  666800001300     PUSH 0x130000
1008:a4de  666a00           PUSH 0x0
1008:a4e1  06               PUSH ES
1008:a4e2  56               PUSH SI
1008:a4e3  c45ef6           LES BX,[BP + -0xa]
1008:a4e6  26ff9f1801       CALLF [BX + 0x118]
1008:a4eb  666801001300     PUSH 0x130001
1008:a4f1  666a00           PUSH 0x0
1008:a4f4  666a00           PUSH 0x0
1008:a4f7  66680000147d     PUSH 0x7d140000
1008:a4fd  1e               PUSH DS
1008:a4fe  687620           PUSH 0x2076
1008:a501  6668fe010100     PUSH 0x101fe
1008:a507  666806005301     PUSH 0x1530006
1008:a50d  ff7608           PUSH word ptr [BP + 0x8]
1008:a510  56               PUSH SI
1008:a511  c45ef6           LES BX,[BP + -0xa]
1008:a514  26ff9f2001       CALLF [BX + 0x120]
1008:a519  666803001300     PUSH 0x130003
1008:a51f  666a00           PUSH 0x0
1008:a522  666a00           PUSH 0x0
1008:a525  66680000147d     PUSH 0x7d140000
1008:a52b  1e               PUSH DS
1008:a52c  687620           PUSH 0x2076
1008:a52f  6668fe010200     PUSH 0x201fe
1008:a535  666806005301     PUSH 0x1530006
1008:a53b  ff7608           PUSH word ptr [BP + 0x8]
1008:a53e  56               PUSH SI
1008:a53f  c45ef6           LES BX,[BP + -0xa]
1008:a542  26ff9f2001       CALLF [BX + 0x120]
1008:a547  8e4608           MOV ES,word ptr [BP + 0x8]
1008:a54a  26c784e402fcff   MOV word ptr ES:[SI + 0x2e4],0xfffc
1008:a551  666800001400     PUSH 0x140000
1008:a557  666a00           PUSH 0x0
1008:a55a  06               PUSH ES
1008:a55b  56               PUSH SI
1008:a55c  c45ef6           LES BX,[BP + -0xa]
1008:a55f  26ff9f1801       CALLF [BX + 0x118]
1008:a564  666802001400     PUSH 0x140002
1008:a56a  666a00           PUSH 0x0
1008:a56d  666a00           PUSH 0x0
1008:a570  66680000147d     PUSH 0x7d140000
1008:a576  1e               PUSH DS
1008:a577  681204           PUSH 0x412
1008:a57a  666858000100     PUSH 0x10058
1008:a580  666806005601     PUSH 0x1560006
1008:a586  ff7608           PUSH word ptr [BP + 0x8]
1008:a589  56               PUSH SI
1008:a58a  c45ef6           LES BX,[BP + -0xa]
1008:a58d  26ff9f2001       CALLF [BX + 0x120]
1008:a592  666803001400     PUSH 0x140003
1008:a598  666a00           PUSH 0x0
1008:a59b  666a00           PUSH 0x0
1008:a59e  66680000147d     PUSH 0x7d140000
1008:a5a4  1e               PUSH DS
1008:a5a5  681204           PUSH 0x412
1008:a5a8  666858000100     PUSH 0x10058
1008:a5ae  666806005601     PUSH 0x1560006
1008:a5b4  ff7608           PUSH word ptr [BP + 0x8]
1008:a5b7  56               PUSH SI
1008:a5b8  c45ef6           LES BX,[BP + -0xa]
1008:a5bb  26ff9f2001       CALLF [BX + 0x120]
1008:a5c0  8e4608           MOV ES,word ptr [BP + 0x8]
1008:a5c3  26c784e602ffff   MOV word ptr ES:[SI + 0x2e6],0xffff
1008:a5ca  666800001500     PUSH 0x150000
1008:a5d0  666a00           PUSH 0x0
1008:a5d3  06               PUSH ES
1008:a5d4  56               PUSH SI
1008:a5d5  c45ef6           LES BX,[BP + -0xa]
1008:a5d8  26ff9f1801       CALLF [BX + 0x118]
1008:a5dd  666802001500     PUSH 0x150002
1008:a5e3  666a00           PUSH 0x0
1008:a5e6  666a00           PUSH 0x0
1008:a5e9  66680000147d     PUSH 0x7d140000
1008:a5ef  1e               PUSH DS
1008:a5f0  683204           PUSH 0x432
1008:a5f3  666826020100     PUSH 0x10226
1008:a5f9  666806005601     PUSH 0x1560006
1008:a5ff  ff7608           PUSH word ptr [BP + 0x8]
1008:a602  56               PUSH SI
1008:a603  c45ef6           LES BX,[BP + -0xa]
1008:a606  26ff9f2001       CALLF [BX + 0x120]
1008:a60b  666803001500     PUSH 0x150003
1008:a611  666a00           PUSH 0x0
1008:a614  666a00           PUSH 0x0
1008:a617  66680000147d     PUSH 0x7d140000
1008:a61d  1e               PUSH DS
1008:a61e  683204           PUSH 0x432
1008:a621  666826020100     PUSH 0x10226
1008:a627  666806005601     PUSH 0x1560006
1008:a62d  ff7608           PUSH word ptr [BP + 0x8]
1008:a630  56               PUSH SI
1008:a631  c45ef6           LES BX,[BP + -0xa]
1008:a634  26ff9f2001       CALLF [BX + 0x120]
1008:a639  8e4608           MOV ES,word ptr [BP + 0x8]
1008:a63c  26c784e802feff   MOV word ptr ES:[SI + 0x2e8],0xfffe
1008:a643  666800001600     PUSH 0x160000
1008:a649  666a00           PUSH 0x0
1008:a64c  06               PUSH ES
1008:a64d  56               PUSH SI
1008:a64e  c45ef6           LES BX,[BP + -0xa]
1008:a651  26ff9f1801       CALLF [BX + 0x118]
1008:a656  666801001600     PUSH 0x160001
1008:a65c  666a00           PUSH 0x0
1008:a65f  666a00           PUSH 0x0
1008:a662  66680000e803     PUSH 0x3e80000
1008:a668  1e               PUSH DS
1008:a669  681620           PUSH 0x2016
1008:a66c  66685a000100     PUSH 0x1005a
1008:a672  666806009600     PUSH 0x960006
1008:a678  ff7608           PUSH word ptr [BP + 0x8]
1008:a67b  56               PUSH SI
1008:a67c  c45ef6           LES BX,[BP + -0xa]
1008:a67f  26ff9f2001       CALLF [BX + 0x120]
1008:a684  666800001700     PUSH 0x170000
1008:a68a  666a00           PUSH 0x0
1008:a68d  ff7608           PUSH word ptr [BP + 0x8]
1008:a690  56               PUSH SI
1008:a691  c45ef6           LES BX,[BP + -0xa]
1008:a694  26ff9f1801       CALLF [BX + 0x118]
1008:a699  666801001700     PUSH 0x170001
1008:a69f  666a00           PUSH 0x0
1008:a6a2  666a00           PUSH 0x0
1008:a6a5  66680000e803     PUSH 0x3e80000
1008:a6ab  1e               PUSH DS
1008:a6ac  684821           PUSH 0x2148
1008:a6af  6668dd000100     PUSH 0x100dd
1008:a6b5  66680c001c00     PUSH 0x1c000c
1008:a6bb  ff7608           PUSH word ptr [BP + 0x8]
1008:a6be  56               PUSH SI
1008:a6bf  c45ef6           LES BX,[BP + -0xa]
1008:a6c2  26ff9f2001       CALLF [BX + 0x120]
1008:a6c7  666800001800     PUSH 0x180000
1008:a6cd  666a00           PUSH 0x0
1008:a6d0  ff7608           PUSH word ptr [BP + 0x8]
1008:a6d3  56               PUSH SI
1008:a6d4  c45ef6           LES BX,[BP + -0xa]
1008:a6d7  26ff9f1801       CALLF [BX + 0x118]
1008:a6dc  666801001800     PUSH 0x180001
1008:a6e2  666a00           PUSH 0x0
1008:a6e5  666a00           PUSH 0x0
1008:a6e8  66680000e803     PUSH 0x3e80000
1008:a6ee  1e               PUSH DS
1008:a6ef  689821           PUSH 0x2198
1008:a6f2  6668dd000100     PUSH 0x100dd
1008:a6f8  66680c004700     PUSH 0x47000c
1008:a6fe  ff7608           PUSH word ptr [BP + 0x8]
1008:a701  56               PUSH SI
1008:a702  c45ef6           LES BX,[BP + -0xa]
1008:a705  26ff9f2001       CALLF [BX + 0x120]
1008:a70a  666800001900     PUSH 0x190000
1008:a710  666a00           PUSH 0x0
1008:a713  ff7608           PUSH word ptr [BP + 0x8]
1008:a716  56               PUSH SI
1008:a717  c45ef6           LES BX,[BP + -0xa]
1008:a71a  26ff9f1801       CALLF [BX + 0x118]
1008:a71f  666801001900     PUSH 0x190001
1008:a725  666a00           PUSH 0x0
1008:a728  666a00           PUSH 0x0
1008:a72b  66680000e803     PUSH 0x3e80000
1008:a731  1e               PUSH DS
1008:a732  68e821           PUSH 0x21e8
1008:a735  6668dd000100     PUSH 0x100dd
1008:a73b  66680c007200     PUSH 0x72000c
1008:a741  ff7608           PUSH word ptr [BP + 0x8]
1008:a744  56               PUSH SI
1008:a745  c45ef6           LES BX,[BP + -0xa]
1008:a748  26ff9f2001       CALLF [BX + 0x120]
1008:a74d  666800001a00     PUSH 0x1a0000
1008:a753  666a00           PUSH 0x0
1008:a756  ff7608           PUSH word ptr [BP + 0x8]
1008:a759  56               PUSH SI
1008:a75a  c45ef6           LES BX,[BP + -0xa]
1008:a75d  26ff9f1801       CALLF [BX + 0x118]
1008:a762  666801001a00     PUSH 0x1a0001
1008:a768  666a00           PUSH 0x0
1008:a76b  666a00           PUSH 0x0
1008:a76e  66680000e803     PUSH 0x3e80000
1008:a774  1e               PUSH DS
1008:a775  683822           PUSH 0x2238
1008:a778  6668dd000100     PUSH 0x100dd
1008:a77e  66680c009600     PUSH 0x96000c
1008:a784  ff7608           PUSH word ptr [BP + 0x8]
1008:a787  56               PUSH SI
1008:a788  c45ef6           LES BX,[BP + -0xa]
1008:a78b  26ff9f2001       CALLF [BX + 0x120]
1008:a790  666800001b00     PUSH 0x1b0000
1008:a796  666a00           PUSH 0x0
1008:a799  ff7608           PUSH word ptr [BP + 0x8]
1008:a79c  56               PUSH SI
1008:a79d  c45ef6           LES BX,[BP + -0xa]
1008:a7a0  26ff9f1801       CALLF [BX + 0x118]
1008:a7a5  666801001b00     PUSH 0x1b0001
1008:a7ab  666a00           PUSH 0x0
1008:a7ae  666a00           PUSH 0x0
1008:a7b1  66680000e803     PUSH 0x3e80000
1008:a7b7  1e               PUSH DS
1008:a7b8  683620           PUSH 0x2036
1008:a7bb  6668f1010100     PUSH 0x101f1
1008:a7c1  666806009600     PUSH 0x960006
1008:a7c7  ff7608           PUSH word ptr [BP + 0x8]
1008:a7ca  56               PUSH SI
1008:a7cb  c45ef6           LES BX,[BP + -0xa]
1008:a7ce  26ff9f2001       CALLF [BX + 0x120]
1008:a7d3  666800001c00     PUSH 0x1c0000
1008:a7d9  666a00           PUSH 0x0
1008:a7dc  ff7608           PUSH word ptr [BP + 0x8]
1008:a7df  56               PUSH SI
1008:a7e0  c45ef6           LES BX,[BP + -0xa]
1008:a7e3  26ff9f1801       CALLF [BX + 0x118]
1008:a7e8  666801001c00     PUSH 0x1c0001
1008:a7ee  666a00           PUSH 0x0
1008:a7f1  666a00           PUSH 0x0
1008:a7f4  66680000e803     PUSH 0x3e80000
1008:a7fa  1e               PUSH DS
1008:a7fb  685821           PUSH 0x2158
1008:a7fe  666874020100     PUSH 0x10274
1008:a804  66680c001c00     PUSH 0x1c000c
1008:a80a  ff7608           PUSH word ptr [BP + 0x8]
1008:a80d  56               PUSH SI
1008:a80e  c45ef6           LES BX,[BP + -0xa]
1008:a811  26ff9f2001       CALLF [BX + 0x120]
1008:a816  666800001d00     PUSH 0x1d0000
1008:a81c  666a00           PUSH 0x0
1008:a81f  ff7608           PUSH word ptr [BP + 0x8]
1008:a822  56               PUSH SI
1008:a823  c45ef6           LES BX,[BP + -0xa]
1008:a826  26ff9f1801       CALLF [BX + 0x118]
1008:a82b  666801001d00     PUSH 0x1d0001
1008:a831  666a00           PUSH 0x0
1008:a834  666a00           PUSH 0x0
1008:a837  66680000e803     PUSH 0x3e80000
1008:a83d  1e               PUSH DS
1008:a83e  68a821           PUSH 0x21a8
1008:a841  666874020100     PUSH 0x10274
1008:a847  66680c004700     PUSH 0x47000c
1008:a84d  ff7608           PUSH word ptr [BP + 0x8]
1008:a850  56               PUSH SI
1008:a851  c45ef6           LES BX,[BP + -0xa]
1008:a854  26ff9f2001       CALLF [BX + 0x120]
1008:a859  666800001e00     PUSH 0x1e0000
1008:a85f  666a00           PUSH 0x0
1008:a862  ff7608           PUSH word ptr [BP + 0x8]
1008:a865  56               PUSH SI
1008:a866  c45ef6           LES BX,[BP + -0xa]
1008:a869  26ff9f1801       CALLF [BX + 0x118]
1008:a86e  666801001e00     PUSH 0x1e0001
1008:a874  666a00           PUSH 0x0
1008:a877  666a00           PUSH 0x0
1008:a87a  66680000e803     PUSH 0x3e80000
1008:a880  1e               PUSH DS
1008:a881  68f821           PUSH 0x21f8
1008:a884  666874020100     PUSH 0x10274
1008:a88a  66680c007200     PUSH 0x72000c
1008:a890  ff7608           PUSH word ptr [BP + 0x8]
1008:a893  56               PUSH SI
1008:a894  c45ef6           LES BX,[BP + -0xa]
1008:a897  26ff9f2001       CALLF [BX + 0x120]
1008:a89c  666800001f00     PUSH 0x1f0000
1008:a8a2  666a00           PUSH 0x0
1008:a8a5  ff7608           PUSH word ptr [BP + 0x8]
1008:a8a8  56               PUSH SI
1008:a8a9  c45ef6           LES BX,[BP + -0xa]
1008:a8ac  26ff9f1801       CALLF [BX + 0x118]
1008:a8b1  666801001f00     PUSH 0x1f0001
1008:a8b7  666a00           PUSH 0x0
1008:a8ba  666a00           PUSH 0x0
1008:a8bd  66680000e803     PUSH 0x3e80000
1008:a8c3  1e               PUSH DS
1008:a8c4  684822           PUSH 0x2248
1008:a8c7  666874020100     PUSH 0x10274
1008:a8cd  66680c009600     PUSH 0x96000c
1008:a8d3  ff7608           PUSH word ptr [BP + 0x8]
1008:a8d6  56               PUSH SI
1008:a8d7  c45ef6           LES BX,[BP + -0xa]
1008:a8da  26ff9f2001       CALLF [BX + 0x120]
1008:a8df  666800002000     PUSH 0x200000
1008:a8e5  666a00           PUSH 0x0
1008:a8e8  ff7608           PUSH word ptr [BP + 0x8]
1008:a8eb  56               PUSH SI
1008:a8ec  c45ef6           LES BX,[BP + -0xa]
1008:a8ef  26ff9f1801       CALLF [BX + 0x118]
1008:a8f4  666801002000     PUSH 0x200001
1008:a8fa  666a00           PUSH 0x0
1008:a8fd  666a00           PUSH 0x0
1008:a900  66680000e803     PUSH 0x3e80000
1008:a906  1e               PUSH DS
1008:a907  685620           PUSH 0x2056
1008:a90a  66685a000100     PUSH 0x1005a
1008:a910  666806004b01     PUSH 0x14b0006
1008:a916  ff7608           PUSH word ptr [BP + 0x8]
1008:a919  56               PUSH SI
1008:a91a  c45ef6           LES BX,[BP + -0xa]
1008:a91d  26ff9f2001       CALLF [BX + 0x120]
1008:a922  666800002100     PUSH 0x210000
1008:a928  666a00           PUSH 0x0
1008:a92b  ff7608           PUSH word ptr [BP + 0x8]
1008:a92e  56               PUSH SI
1008:a92f  c45ef6           LES BX,[BP + -0xa]
1008:a932  26ff9f1801       CALLF [BX + 0x118]
1008:a937  666801002100     PUSH 0x210001
1008:a93d  666a00           PUSH 0x0
1008:a940  666a00           PUSH 0x0
1008:a943  66680000e803     PUSH 0x3e80000
1008:a949  1e               PUSH DS
1008:a94a  686821           PUSH 0x2168
1008:a94d  6668dd000100     PUSH 0x100dd
1008:a953  66680c00d100     PUSH 0xd1000c
1008:a959  ff7608           PUSH word ptr [BP + 0x8]
1008:a95c  56               PUSH SI
1008:a95d  c45ef6           LES BX,[BP + -0xa]
1008:a960  26ff9f2001       CALLF [BX + 0x120]
1008:a965  666800002200     PUSH 0x220000
1008:a96b  666a00           PUSH 0x0
1008:a96e  ff7608           PUSH word ptr [BP + 0x8]
1008:a971  56               PUSH SI
1008:a972  c45ef6           LES BX,[BP + -0xa]
1008:a975  26ff9f1801       CALLF [BX + 0x118]
1008:a97a  666801002200     PUSH 0x220001
1008:a980  666a00           PUSH 0x0
1008:a983  666a00           PUSH 0x0
1008:a986  66680000e803     PUSH 0x3e80000
1008:a98c  1e               PUSH DS
1008:a98d  68b821           PUSH 0x21b8
1008:a990  6668dd000100     PUSH 0x100dd
1008:a996  66680c00fc00     PUSH 0xfc000c
1008:a99c  ff7608           PUSH word ptr [BP + 0x8]
1008:a99f  56               PUSH SI
1008:a9a0  c45ef6           LES BX,[BP + -0xa]
1008:a9a3  26ff9f2001       CALLF [BX + 0x120]
1008:a9a8  666800002300     PUSH 0x230000
1008:a9ae  666a00           PUSH 0x0
1008:a9b1  ff7608           PUSH word ptr [BP + 0x8]
1008:a9b4  56               PUSH SI
1008:a9b5  c45ef6           LES BX,[BP + -0xa]
1008:a9b8  26ff9f1801       CALLF [BX + 0x118]
1008:a9bd  666801002300     PUSH 0x230001
1008:a9c3  666a00           PUSH 0x0
1008:a9c6  666a00           PUSH 0x0
1008:a9c9  66680000e803     PUSH 0x3e80000
1008:a9cf  1e               PUSH DS
1008:a9d0  680822           PUSH 0x2208
1008:a9d3  6668dd000100     PUSH 0x100dd
1008:a9d9  66680c002701     PUSH 0x127000c
1008:a9df  ff7608           PUSH word ptr [BP + 0x8]
1008:a9e2  56               PUSH SI
1008:a9e3  c45ef6           LES BX,[BP + -0xa]
1008:a9e6  26ff9f2001       CALLF [BX + 0x120]
1008:a9eb  666800002400     PUSH 0x240000
1008:a9f1  666a00           PUSH 0x0
1008:a9f4  ff7608           PUSH word ptr [BP + 0x8]
1008:a9f7  56               PUSH SI
1008:a9f8  c45ef6           LES BX,[BP + -0xa]
1008:a9fb  26ff9f1801       CALLF [BX + 0x118]
1008:aa00  666801002400     PUSH 0x240001
1008:aa06  666a00           PUSH 0x0
1008:aa09  666a00           PUSH 0x0
1008:aa0c  66680000e803     PUSH 0x3e80000
1008:aa12  1e               PUSH DS
1008:aa13  685822           PUSH 0x2258
1008:aa16  6668dd000100     PUSH 0x100dd
1008:aa1c  66680c004b01     PUSH 0x14b000c
1008:aa22  ff7608           PUSH word ptr [BP + 0x8]
1008:aa25  56               PUSH SI
1008:aa26  c45ef6           LES BX,[BP + -0xa]
1008:aa29  26ff9f2001       CALLF [BX + 0x120]
1008:aa2e  666800002500     PUSH 0x250000
1008:aa34  666a00           PUSH 0x0
1008:aa37  ff7608           PUSH word ptr [BP + 0x8]
1008:aa3a  56               PUSH SI
1008:aa3b  c45ef6           LES BX,[BP + -0xa]
1008:aa3e  26ff9f1801       CALLF [BX + 0x118]
1008:aa43  666801002500     PUSH 0x250001
1008:aa49  666a00           PUSH 0x0
1008:aa4c  666a00           PUSH 0x0
1008:aa4f  66680000e803     PUSH 0x3e80000
1008:aa55  1e               PUSH DS
1008:aa56  687620           PUSH 0x2076
1008:aa59  6668f1010100     PUSH 0x101f1
1008:aa5f  666806004b01     PUSH 0x14b0006
1008:aa65  ff7608           PUSH word ptr [BP + 0x8]
1008:aa68  56               PUSH SI
1008:aa69  c45ef6           LES BX,[BP + -0xa]
1008:aa6c  26ff9f2001       CALLF [BX + 0x120]
1008:aa71  666800002600     PUSH 0x260000
1008:aa77  666a00           PUSH 0x0
1008:aa7a  ff7608           PUSH word ptr [BP + 0x8]
1008:aa7d  56               PUSH SI
1008:aa7e  c45ef6           LES BX,[BP + -0xa]
1008:aa81  26ff9f1801       CALLF [BX + 0x118]
1008:aa86  666801002600     PUSH 0x260001
1008:aa8c  666a00           PUSH 0x0
1008:aa8f  666a00           PUSH 0x0
1008:aa92  66680000e803     PUSH 0x3e80000
1008:aa98  1e               PUSH DS
1008:aa99  687821           PUSH 0x2178
1008:aa9c  666874020100     PUSH 0x10274
1008:aaa2  66680c00d100     PUSH 0xd1000c
1008:aaa8  ff7608           PUSH word ptr [BP + 0x8]
1008:aaab  56               PUSH SI
1008:aaac  c45ef6           LES BX,[BP + -0xa]
1008:aaaf  26ff9f2001       CALLF [BX + 0x120]
1008:aab4  666800002700     PUSH 0x270000
1008:aaba  666a00           PUSH 0x0
1008:aabd  ff7608           PUSH word ptr [BP + 0x8]
1008:aac0  56               PUSH SI
1008:aac1  c45ef6           LES BX,[BP + -0xa]
1008:aac4  26ff9f1801       CALLF [BX + 0x118]
1008:aac9  666801002700     PUSH 0x270001
1008:aacf  666a00           PUSH 0x0
1008:aad2  666a00           PUSH 0x0
1008:aad5  66680000e803     PUSH 0x3e80000
1008:aadb  1e               PUSH DS
1008:aadc  68c821           PUSH 0x21c8
1008:aadf  666874020100     PUSH 0x10274
1008:aae5  66680c00fc00     PUSH 0xfc000c
1008:aaeb  ff7608           PUSH word ptr [BP + 0x8]
1008:aaee  56               PUSH SI
1008:aaef  c45ef6           LES BX,[BP + -0xa]
1008:aaf2  26ff9f2001       CALLF [BX + 0x120]
1008:aaf7  666800002800     PUSH 0x280000
1008:aafd  666a00           PUSH 0x0
1008:ab00  ff7608           PUSH word ptr [BP + 0x8]
1008:ab03  56               PUSH SI
1008:ab04  c45ef6           LES BX,[BP + -0xa]
1008:ab07  26ff9f1801       CALLF [BX + 0x118]
1008:ab0c  666801002800     PUSH 0x280001
1008:ab12  666a00           PUSH 0x0
1008:ab15  666a00           PUSH 0x0
1008:ab18  66680000e803     PUSH 0x3e80000
1008:ab1e  1e               PUSH DS
1008:ab1f  681822           PUSH 0x2218
1008:ab22  666874020100     PUSH 0x10274
1008:ab28  66680c002701     PUSH 0x127000c
1008:ab2e  ff7608           PUSH word ptr [BP + 0x8]
1008:ab31  56               PUSH SI
1008:ab32  c45ef6           LES BX,[BP + -0xa]
1008:ab35  26ff9f2001       CALLF [BX + 0x120]
1008:ab3a  666800002900     PUSH 0x290000
1008:ab40  666a00           PUSH 0x0
1008:ab43  ff7608           PUSH word ptr [BP + 0x8]
1008:ab46  56               PUSH SI
1008:ab47  c45ef6           LES BX,[BP + -0xa]
1008:ab4a  26ff9f1801       CALLF [BX + 0x118]
1008:ab4f  666801002900     PUSH 0x290001
1008:ab55  666a00           PUSH 0x0
1008:ab58  666a00           PUSH 0x0
1008:ab5b  66680000e803     PUSH 0x3e80000
1008:ab61  1e               PUSH DS
1008:ab62  686822           PUSH 0x2268
1008:ab65  666874020100     PUSH 0x10274
1008:ab6b  66680c004b01     PUSH 0x14b000c
1008:ab71  ff7608           PUSH word ptr [BP + 0x8]
1008:ab74  56               PUSH SI
1008:ab75  c45ef6           LES BX,[BP + -0xa]
1008:ab78  26ff9f2001       CALLF [BX + 0x120]
1008:ab7d  666802001600     PUSH 0x160002
1008:ab83  666a00           PUSH 0x0
1008:ab86  666a00           PUSH 0x0
1008:ab89  66680000147d     PUSH 0x7d140000
1008:ab8f  1e               PUSH DS
1008:ab90  687822           PUSH 0x2278
1008:ab93  6668c5000200     PUSH 0x200c5
1008:ab99  666804005200     PUSH 0x520004
1008:ab9f  ff7608           PUSH word ptr [BP + 0x8]
1008:aba2  56               PUSH SI
1008:aba3  c45ef6           LES BX,[BP + -0xa]
1008:aba6  26ff9f2001       CALLF [BX + 0x120]
1008:abab  666802001800     PUSH 0x180002
1008:abb1  666a00           PUSH 0x0
1008:abb4  666a00           PUSH 0x0
1008:abb7  66680000147d     PUSH 0x7d140000
1008:abbd  1e               PUSH DS
1008:abbe  689822           PUSH 0x2298
1008:abc1  6668c5000200     PUSH 0x200c5
1008:abc7  666804006f00     PUSH 0x6f0004
1008:abcd  ff7608           PUSH word ptr [BP + 0x8]
1008:abd0  56               PUSH SI
1008:abd1  c45ef6           LES BX,[BP + -0xa]
1008:abd4  26ff9f2001       CALLF [BX + 0x120]
1008:abd9  666802001a00     PUSH 0x1a0002
1008:abdf  666a00           PUSH 0x0
1008:abe2  666a00           PUSH 0x0
1008:abe5  66680000147d     PUSH 0x7d140000
1008:abeb  1e               PUSH DS
1008:abec  68b822           PUSH 0x22b8
1008:abef  6668c5000200     PUSH 0x200c5
1008:abf5  666804008c00     PUSH 0x8c0004
1008:abfb  ff7608           PUSH word ptr [BP + 0x8]
1008:abfe  56               PUSH SI
1008:abff  c45ef6           LES BX,[BP + -0xa]
1008:ac02  26ff9f2001       CALLF [BX + 0x120]
1008:ac07  666802001c00     PUSH 0x1c0002
1008:ac0d  666a00           PUSH 0x0
1008:ac10  666a00           PUSH 0x0
1008:ac13  66680000147d     PUSH 0x7d140000
1008:ac19  1e               PUSH DS
1008:ac1a  68d822           PUSH 0x22d8
1008:ac1d  6668c5000200     PUSH 0x200c5
1008:ac23  66680400a900     PUSH 0xa90004
1008:ac29  ff7608           PUSH word ptr [BP + 0x8]
1008:ac2c  56               PUSH SI
1008:ac2d  c45ef6           LES BX,[BP + -0xa]
1008:ac30  26ff9f2001       CALLF [BX + 0x120]
1008:ac35  666802001e00     PUSH 0x1e0002
1008:ac3b  666a00           PUSH 0x0
1008:ac3e  666a00           PUSH 0x0
1008:ac41  66680000147d     PUSH 0x7d140000
1008:ac47  1e               PUSH DS
1008:ac48  68f822           PUSH 0x22f8
1008:ac4b  6668c5000200     PUSH 0x200c5
1008:ac51  66680400c600     PUSH 0xc60004
1008:ac57  ff7608           PUSH word ptr [BP + 0x8]
1008:ac5a  56               PUSH SI
1008:ac5b  c45ef6           LES BX,[BP + -0xa]
1008:ac5e  26ff9f2001       CALLF [BX + 0x120]
1008:ac63  666802002000     PUSH 0x200002
1008:ac69  666a00           PUSH 0x0
1008:ac6c  666a00           PUSH 0x0
1008:ac6f  66680000147d     PUSH 0x7d140000
1008:ac75  1e               PUSH DS
1008:ac76  681823           PUSH 0x2318
1008:ac79  6668c5000200     PUSH 0x200c5
1008:ac7f  66680400e300     PUSH 0xe30004
1008:ac85  ff7608           PUSH word ptr [BP + 0x8]
1008:ac88  56               PUSH SI
1008:ac89  c45ef6           LES BX,[BP + -0xa]
1008:ac8c  26ff9f2001       CALLF [BX + 0x120]
1008:ac91  666802002200     PUSH 0x220002
1008:ac97  666a00           PUSH 0x0
1008:ac9a  666a00           PUSH 0x0
1008:ac9d  66680000147d     PUSH 0x7d140000
1008:aca3  1e               PUSH DS
1008:aca4  683823           PUSH 0x2338
1008:aca7  6668c5000200     PUSH 0x200c5
1008:acad  666804000001     PUSH 0x1000004
1008:acb3  ff7608           PUSH word ptr [BP + 0x8]
1008:acb6  56               PUSH SI
1008:acb7  c45ef6           LES BX,[BP + -0xa]
1008:acba  26ff9f2001       CALLF [BX + 0x120]
1008:acbf  666802002400     PUSH 0x240002
1008:acc5  666a00           PUSH 0x0
1008:acc8  666a00           PUSH 0x0
1008:accb  66680000147d     PUSH 0x7d140000
1008:acd1  1e               PUSH DS
1008:acd2  685823           PUSH 0x2358
1008:acd5  6668c5000200     PUSH 0x200c5
1008:acdb  666804001d01     PUSH 0x11d0004
1008:ace1  ff7608           PUSH word ptr [BP + 0x8]
1008:ace4  56               PUSH SI
1008:ace5  c45ef6           LES BX,[BP + -0xa]
1008:ace8  26ff9f2001       CALLF [BX + 0x120]
1008:aced  666802002600     PUSH 0x260002
1008:acf3  666a00           PUSH 0x0
1008:acf6  666a00           PUSH 0x0
1008:acf9  66680000147d     PUSH 0x7d140000
1008:acff  1e               PUSH DS
1008:ad00  687823           PUSH 0x2378
1008:ad03  6668c5000200     PUSH 0x200c5
1008:ad09  666804003a01     PUSH 0x13a0004
1008:ad0f  ff7608           PUSH word ptr [BP + 0x8]
1008:ad12  56               PUSH SI
1008:ad13  c45ef6           LES BX,[BP + -0xa]
1008:ad16  26ff9f2001       CALLF [BX + 0x120]
1008:ad1b  666802002800     PUSH 0x280002
1008:ad21  666a00           PUSH 0x0
1008:ad24  666a00           PUSH 0x0
1008:ad27  66680000147d     PUSH 0x7d140000
1008:ad2d  1e               PUSH DS
1008:ad2e  689823           PUSH 0x2398
1008:ad31  6668c5000200     PUSH 0x200c5
1008:ad37  666804005701     PUSH 0x1570004
1008:ad3d  ff7608           PUSH word ptr [BP + 0x8]
1008:ad40  56               PUSH SI
1008:ad41  c45ef6           LES BX,[BP + -0xa]
1008:ad44  26ff9f2001       CALLF [BX + 0x120]
1008:ad49  666802001700     PUSH 0x170002
1008:ad4f  666a00           PUSH 0x0
1008:ad52  666a00           PUSH 0x0
1008:ad55  66680000147d     PUSH 0x7d140000
1008:ad5b  1e               PUSH DS
1008:ad5c  68b823           PUSH 0x23b8
1008:ad5f  6668bc010200     PUSH 0x201bc
1008:ad65  66680c005200     PUSH 0x52000c
1008:ad6b  ff7608           PUSH word ptr [BP + 0x8]
1008:ad6e  56               PUSH SI
1008:ad6f  c45ef6           LES BX,[BP + -0xa]
1008:ad72  26ff9f2001       CALLF [BX + 0x120]
1008:ad77  666802001900     PUSH 0x190002
1008:ad7d  666a00           PUSH 0x0
1008:ad80  666a00           PUSH 0x0
1008:ad83  66680000147d     PUSH 0x7d140000
1008:ad89  1e               PUSH DS
1008:ad8a  68c223           PUSH 0x23c2
1008:ad8d  6668bc010200     PUSH 0x201bc
1008:ad93  66680c006f00     PUSH 0x6f000c
1008:ad99  ff7608           PUSH word ptr [BP + 0x8]
1008:ad9c  56               PUSH SI
1008:ad9d  c45ef6           LES BX,[BP + -0xa]
1008:ada0  26ff9f2001       CALLF [BX + 0x120]
1008:ada5  666802001b00     PUSH 0x1b0002
1008:adab  666a00           PUSH 0x0
1008:adae  666a00           PUSH 0x0
1008:adb1  66680000147d     PUSH 0x7d140000
1008:adb7  1e               PUSH DS
1008:adb8  68cc23           PUSH 0x23cc
1008:adbb  6668bc010200     PUSH 0x201bc
1008:adc1  66680c008c00     PUSH 0x8c000c
1008:adc7  ff7608           PUSH word ptr [BP + 0x8]
1008:adca  56               PUSH SI
1008:adcb  c45ef6           LES BX,[BP + -0xa]
1008:adce  26ff9f2001       CALLF [BX + 0x120]
1008:add3  666802001d00     PUSH 0x1d0002
1008:add9  666a00           PUSH 0x0
1008:addc  666a00           PUSH 0x0
1008:addf  66680000147d     PUSH 0x7d140000
1008:ade5  1e               PUSH DS
1008:ade6  68d623           PUSH 0x23d6
1008:ade9  6668bc010200     PUSH 0x201bc
1008:adef  66680c00a900     PUSH 0xa9000c
1008:adf5  ff7608           PUSH word ptr [BP + 0x8]
1008:adf8  56               PUSH SI
1008:adf9  c45ef6           LES BX,[BP + -0xa]
1008:adfc  26ff9f2001       CALLF [BX + 0x120]
1008:ae01  666802001f00     PUSH 0x1f0002
1008:ae07  666a00           PUSH 0x0
1008:ae0a  666a00           PUSH 0x0
1008:ae0d  66680000147d     PUSH 0x7d140000
1008:ae13  1e               PUSH DS
1008:ae14  68e023           PUSH 0x23e0
1008:ae17  6668bc010200     PUSH 0x201bc
1008:ae1d  66680c00c600     PUSH 0xc6000c
1008:ae23  ff7608           PUSH word ptr [BP + 0x8]
1008:ae26  56               PUSH SI
1008:ae27  c45ef6           LES BX,[BP + -0xa]
1008:ae2a  26ff9f2001       CALLF [BX + 0x120]
1008:ae2f  666802002100     PUSH 0x210002
1008:ae35  666a00           PUSH 0x0
1008:ae38  666a00           PUSH 0x0
1008:ae3b  66680000147d     PUSH 0x7d140000
1008:ae41  1e               PUSH DS
1008:ae42  68ea23           PUSH 0x23ea
1008:ae45  6668bc010200     PUSH 0x201bc
1008:ae4b  66680c00e300     PUSH 0xe3000c
1008:ae51  ff7608           PUSH word ptr [BP + 0x8]
1008:ae54  56               PUSH SI
1008:ae55  c45ef6           LES BX,[BP + -0xa]
1008:ae58  26ff9f2001       CALLF [BX + 0x120]
1008:ae5d  666802002300     PUSH 0x230002
1008:ae63  666a00           PUSH 0x0
1008:ae66  666a00           PUSH 0x0
1008:ae69  66680000147d     PUSH 0x7d140000
1008:ae6f  1e               PUSH DS
1008:ae70  68f423           PUSH 0x23f4
1008:ae73  6668bc010200     PUSH 0x201bc
1008:ae79  66680c000001     PUSH 0x100000c
1008:ae7f  ff7608           PUSH word ptr [BP + 0x8]
1008:ae82  56               PUSH SI
1008:ae83  c45ef6           LES BX,[BP + -0xa]
1008:ae86  26ff9f2001       CALLF [BX + 0x120]
1008:ae8b  666802002500     PUSH 0x250002
1008:ae91  666a00           PUSH 0x0
1008:ae94  666a00           PUSH 0x0
1008:ae97  66680000147d     PUSH 0x7d140000
1008:ae9d  1e               PUSH DS
1008:ae9e  68fe23           PUSH 0x23fe
1008:aea1  6668bc010200     PUSH 0x201bc
1008:aea7  66680c001d01     PUSH 0x11d000c
1008:aead  ff7608           PUSH word ptr [BP + 0x8]
1008:aeb0  56               PUSH SI
1008:aeb1  c45ef6           LES BX,[BP + -0xa]
1008:aeb4  26ff9f2001       CALLF [BX + 0x120]
1008:aeb9  666802002700     PUSH 0x270002
1008:aebf  666a00           PUSH 0x0
1008:aec2  666a00           PUSH 0x0
1008:aec5  66680000147d     PUSH 0x7d140000
1008:aecb  1e               PUSH DS
1008:aecc  680824           PUSH 0x2408
1008:aecf  6668bc010200     PUSH 0x201bc
1008:aed5  66680c003a01     PUSH 0x13a000c
1008:aedb  ff7608           PUSH word ptr [BP + 0x8]
1008:aede  56               PUSH SI
1008:aedf  c45ef6           LES BX,[BP + -0xa]
1008:aee2  26ff9f2001       CALLF [BX + 0x120]
1008:aee7  666802002900     PUSH 0x290002
1008:aeed  666a00           PUSH 0x0
1008:aef0  666a00           PUSH 0x0
1008:aef3  66680000147d     PUSH 0x7d140000
1008:aef9  1e               PUSH DS
1008:aefa  681224           PUSH 0x2412
1008:aefd  6668bc010200     PUSH 0x201bc
1008:af03  66680c005701     PUSH 0x157000c
1008:af09  ff7608           PUSH word ptr [BP + 0x8]
1008:af0c  56               PUSH SI
1008:af0d  c45ef6           LES BX,[BP + -0xa]
1008:af10  26ff9f2001       CALLF [BX + 0x120]
1008:af15  666800002a00     PUSH 0x2a0000
1008:af1b  666a00           PUSH 0x0
1008:af1e  ff7608           PUSH word ptr [BP + 0x8]
1008:af21  56               PUSH SI
1008:af22  c45ef6           LES BX,[BP + -0xa]
1008:af25  26ff9f1801       CALLF [BX + 0x118]
1008:af2a  666802002a00     PUSH 0x2a0002
1008:af30  6668be010000     PUSH 0x1be
1008:af36  666892015f00     PUSH 0x5f0192
1008:af3c  66688000147d     PUSH 0x7d140080
1008:af42  ff7608           PUSH word ptr [BP + 0x8]
1008:af45  56               PUSH SI
1008:af46  c45ef6           LES BX,[BP + -0xa]
1008:af49  26ff9f1c01       CALLF [BX + 0x11c]
1008:af4e  666804002a00     PUSH 0x2a0004
1008:af54  6668bd010000     PUSH 0x1bd
1008:af5a  666892015f00     PUSH 0x5f0192
1008:af60  66688000147d     PUSH 0x7d140080
1008:af66  ff7608           PUSH word ptr [BP + 0x8]
1008:af69  56               PUSH SI
1008:af6a  c45ef6           LES BX,[BP + -0xa]
1008:af6d  26ff9f1c01       CALLF [BX + 0x11c]
1008:af72  8e4608           MOV ES,word ptr [BP + 0x8]
1008:af75  26c78412030200   MOV word ptr ES:[SI + 0x312],0x2
1008:af7c  666800002b00     PUSH 0x2b0000
1008:af82  666a00           PUSH 0x0
1008:af85  06               PUSH ES
1008:af86  56               PUSH SI
1008:af87  c45ef6           LES BX,[BP + -0xa]
1008:af8a  26ff9f1801       CALLF [BX + 0x118]
1008:af8f  666802002b00     PUSH 0x2b0002
1008:af95  6668c0010000     PUSH 0x1c0
1008:af9b  66689101d001     PUSH 0x1d00191
1008:afa1  66680000147d     PUSH 0x7d140000
1008:afa7  ff7608           PUSH word ptr [BP + 0x8]
1008:afaa  56               PUSH SI
1008:afab  c45ef6           LES BX,[BP + -0xa]
1008:afae  26ff9f1c01       CALLF [BX + 0x11c]
1008:afb3  666804002b00     PUSH 0x2b0004
1008:afb9  6668bf010000     PUSH 0x1bf
1008:afbf  66689101d001     PUSH 0x1d00191
1008:afc5  66680000147d     PUSH 0x7d140000
1008:afcb  ff7608           PUSH word ptr [BP + 0x8]
1008:afce  56               PUSH SI
1008:afcf  c45ef6           LES BX,[BP + -0xa]
1008:afd2  26ff9f1c01       CALLF [BX + 0x11c]
1008:afd7  8e4608           MOV ES,word ptr [BP + 0x8]
1008:afda  26c78414030b00   MOV word ptr ES:[SI + 0x314],0xb
1008:afe1  666800002c00     PUSH 0x2c0000
1008:afe7  666a00           PUSH 0x0
1008:afea  06               PUSH ES
1008:afeb  56               PUSH SI
1008:afec  c45ef6           LES BX,[BP + -0xa]
1008:afef  26ff9f1801       CALLF [BX + 0x118]
1008:aff4  666802002c00     PUSH 0x2c0002
1008:affa  6668ba010000     PUSH 0x1ba
1008:b000  66688e018b01     PUSH 0x18b018e
1008:b006  66688000147d     PUSH 0x7d140080
1008:b00c  ff7608           PUSH word ptr [BP + 0x8]
1008:b00f  56               PUSH SI
1008:b010  c45ef6           LES BX,[BP + -0xa]
1008:b013  26ff9f1c01       CALLF [BX + 0x11c]
1008:b018  666804002c00     PUSH 0x2c0004
1008:b01e  6668b9010000     PUSH 0x1b9
1008:b024  66688e018b01     PUSH 0x18b018e
1008:b02a  66688000147d     PUSH 0x7d140080
1008:b030  ff7608           PUSH word ptr [BP + 0x8]
1008:b033  56               PUSH SI
1008:b034  c45ef6           LES BX,[BP + -0xa]
1008:b037  26ff9f1c01       CALLF [BX + 0x11c]
1008:b03c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b03f  26c78416030200   MOV word ptr ES:[SI + 0x316],0x2
1008:b046  666800002d00     PUSH 0x2d0000
1008:b04c  666a00           PUSH 0x0
1008:b04f  06               PUSH ES
1008:b050  56               PUSH SI
1008:b051  c45ef6           LES BX,[BP + -0xa]
1008:b054  26ff9f1801       CALLF [BX + 0x118]
1008:b059  666802002d00     PUSH 0x2d0002
1008:b05f  6668bc010000     PUSH 0x1bc
1008:b065  66688e01ff01     PUSH 0x1ff018e
1008:b06b  66680000147d     PUSH 0x7d140000
1008:b071  ff7608           PUSH word ptr [BP + 0x8]
1008:b074  56               PUSH SI
1008:b075  c45ef6           LES BX,[BP + -0xa]
1008:b078  26ff9f1c01       CALLF [BX + 0x11c]
1008:b07d  666804002d00     PUSH 0x2d0004
1008:b083  6668bb010000     PUSH 0x1bb
1008:b089  66688e01ff01     PUSH 0x1ff018e
1008:b08f  66680000147d     PUSH 0x7d140000
1008:b095  ff7608           PUSH word ptr [BP + 0x8]
1008:b098  56               PUSH SI
1008:b099  c45ef6           LES BX,[BP + -0xa]
1008:b09c  26ff9f1c01       CALLF [BX + 0x11c]
1008:b0a1  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b0a4  26c78418030b00   MOV word ptr ES:[SI + 0x318],0xb
1008:b0ab  666800002e00     PUSH 0x2e0000
1008:b0b1  666a00           PUSH 0x0
1008:b0b4  06               PUSH ES
1008:b0b5  56               PUSH SI
1008:b0b6  c45ef6           LES BX,[BP + -0xa]
1008:b0b9  26ff9f1801       CALLF [BX + 0x118]
1008:b0be  666801002e00     PUSH 0x2e0001
1008:b0c4  6668c1010000     PUSH 0x1c1
1008:b0ca  666800005b02     PUSH 0x25b0000
1008:b0d0  66680000147d     PUSH 0x7d140000
1008:b0d6  ff7608           PUSH word ptr [BP + 0x8]
1008:b0d9  56               PUSH SI
1008:b0da  c45ef6           LES BX,[BP + -0xa]
1008:b0dd  26ff9f1c01       CALLF [BX + 0x11c]
1008:b0e2  666800002f00     PUSH 0x2f0000
1008:b0e8  666a00           PUSH 0x0
1008:b0eb  ff7608           PUSH word ptr [BP + 0x8]
1008:b0ee  56               PUSH SI
1008:b0ef  c45ef6           LES BX,[BP + -0xa]
1008:b0f2  26ff9f1801       CALLF [BX + 0x118]
1008:b0f7  666801002f00     PUSH 0x2f0001
1008:b0fd  666a00           PUSH 0x0
1008:b100  666a00           PUSH 0x0
1008:b103  66680000147d     PUSH 0x7d140000
1008:b109  1e               PUSH DS
1008:b10a  686005           PUSH 0x560
1008:b10d  66685a020200     PUSH 0x2025a
1008:b113  666808000f00     PUSH 0xf0008
1008:b119  ff7608           PUSH word ptr [BP + 0x8]
1008:b11c  56               PUSH SI
1008:b11d  c45ef6           LES BX,[BP + -0xa]
1008:b120  26ff9f2001       CALLF [BX + 0x120]
1008:b125  666800003000     PUSH 0x300000
1008:b12b  666a00           PUSH 0x0
1008:b12e  ff7608           PUSH word ptr [BP + 0x8]
1008:b131  56               PUSH SI
1008:b132  c45ef6           LES BX,[BP + -0xa]
1008:b135  26ff9f1801       CALLF [BX + 0x118]
1008:b13a  666801003000     PUSH 0x300001
1008:b140  666895010000     PUSH 0x195
1008:b146  6668cb010000     PUSH 0x1cb
1008:b14c  66680000fd7f     PUSH 0x7ffd0000
1008:b152  1e               PUSH DS
1008:b153  68be03           PUSH 0x3be
1008:b156  66684b000200     PUSH 0x2004b
1008:b15c  666806000b00     PUSH 0xb0006
1008:b162  ff7608           PUSH word ptr [BP + 0x8]
1008:b165  56               PUSH SI
1008:b166  c45ef6           LES BX,[BP + -0xa]
1008:b169  26ff9f2001       CALLF [BX + 0x120]
1008:b16e  666800003100     PUSH 0x310000
1008:b174  666a00           PUSH 0x0
1008:b177  ff7608           PUSH word ptr [BP + 0x8]
1008:b17a  56               PUSH SI
1008:b17b  c45ef6           LES BX,[BP + -0xa]
1008:b17e  26ff9f1801       CALLF [BX + 0x118]
1008:b183  666801003100     PUSH 0x310001
1008:b189  666a00           PUSH 0x0
1008:b18c  666a00           PUSH 0x0
1008:b18f  666800000a7d     PUSH 0x7d0a0000
1008:b195  1e               PUSH DS
1008:b196  686004           PUSH 0x460
1008:b199  666840010200     PUSH 0x20140
1008:b19f  666802000200     PUSH 0x20002
1008:b1a5  ff7608           PUSH word ptr [BP + 0x8]
1008:b1a8  56               PUSH SI
1008:b1a9  c45ef6           LES BX,[BP + -0xa]
1008:b1ac  26ff9f2001       CALLF [BX + 0x120]
1008:b1b1  666800003200     PUSH 0x320000
1008:b1b7  666a00           PUSH 0x0
1008:b1ba  ff7608           PUSH word ptr [BP + 0x8]
1008:b1bd  56               PUSH SI
1008:b1be  c45ef6           LES BX,[BP + -0xa]
1008:b1c1  26ff9f1801       CALLF [BX + 0x118]
1008:b1c6  666801003200     PUSH 0x320001
1008:b1cc  666a00           PUSH 0x0
1008:b1cf  666a00           PUSH 0x0
1008:b1d2  666800000a7d     PUSH 0x7d0a0000
1008:b1d8  1e               PUSH DS
1008:b1d9  68e004           PUSH 0x4e0
1008:b1dc  666840010200     PUSH 0x20140
1008:b1e2  666802000200     PUSH 0x20002
1008:b1e8  ff7608           PUSH word ptr [BP + 0x8]
1008:b1eb  56               PUSH SI
1008:b1ec  c45ef6           LES BX,[BP + -0xa]
1008:b1ef  26ff9f2001       CALLF [BX + 0x120]
1008:b1f4  666800003400     PUSH 0x340000
1008:b1fa  666a00           PUSH 0x0
1008:b1fd  ff7608           PUSH word ptr [BP + 0x8]
1008:b200  56               PUSH SI
1008:b201  c45ef6           LES BX,[BP + -0xa]
1008:b204  26ff9f1801       CALLF [BX + 0x118]
1008:b209  666802003400     PUSH 0x340002
1008:b20f  66687b010000     PUSH 0x17b
1008:b215  66684b010600     PUSH 0x6014b
1008:b21b  66680000147d     PUSH 0x7d140000
1008:b221  ff7608           PUSH word ptr [BP + 0x8]
1008:b224  56               PUSH SI
1008:b225  c45ef6           LES BX,[BP + -0xa]
1008:b228  26ff9f1c01       CALLF [BX + 0x11c]
1008:b22d  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b230  26c7842603ffff   MOV word ptr ES:[SI + 0x326],0xffff
1008:b237  666800003500     PUSH 0x350000
1008:b23d  666a00           PUSH 0x0
1008:b240  06               PUSH ES
1008:b241  56               PUSH SI
1008:b242  c45ef6           LES BX,[BP + -0xa]
1008:b245  26ff9f1801       CALLF [BX + 0x118]
1008:b24a  666802003500     PUSH 0x350002
1008:b250  66687c010000     PUSH 0x17c
1008:b256  66684b016400     PUSH 0x64014b
1008:b25c  66680000147d     PUSH 0x7d140000
1008:b262  ff7608           PUSH word ptr [BP + 0x8]
1008:b265  56               PUSH SI
1008:b266  c45ef6           LES BX,[BP + -0xa]
1008:b269  26ff9f1c01       CALLF [BX + 0x11c]
1008:b26e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b271  26c7842803feff   MOV word ptr ES:[SI + 0x328],0xfffe
1008:b278  666800003600     PUSH 0x360000
1008:b27e  666a00           PUSH 0x0
1008:b281  06               PUSH ES
1008:b282  56               PUSH SI
1008:b283  c45ef6           LES BX,[BP + -0xa]
1008:b286  26ff9f1801       CALLF [BX + 0x118]
1008:b28b  666802003600     PUSH 0x360002
1008:b291  66687d010000     PUSH 0x17d
1008:b297  66684b018700     PUSH 0x87014b
1008:b29d  66680000147d     PUSH 0x7d140000
1008:b2a3  ff7608           PUSH word ptr [BP + 0x8]
1008:b2a6  56               PUSH SI
1008:b2a7  c45ef6           LES BX,[BP + -0xa]
1008:b2aa  26ff9f1c01       CALLF [BX + 0x11c]
1008:b2af  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b2b2  26c7842a03fdff   MOV word ptr ES:[SI + 0x32a],0xfffd
1008:b2b9  666800003700     PUSH 0x370000
1008:b2bf  666a00           PUSH 0x0
1008:b2c2  06               PUSH ES
1008:b2c3  56               PUSH SI
1008:b2c4  c45ef6           LES BX,[BP + -0xa]
1008:b2c7  26ff9f1801       CALLF [BX + 0x118]
1008:b2cc  666802003700     PUSH 0x370002
1008:b2d2  66687e010000     PUSH 0x17e
1008:b2d8  66684b01aa00     PUSH 0xaa014b
1008:b2de  66680000147d     PUSH 0x7d140000
1008:b2e4  ff7608           PUSH word ptr [BP + 0x8]
1008:b2e7  56               PUSH SI
1008:b2e8  c45ef6           LES BX,[BP + -0xa]
1008:b2eb  26ff9f1c01       CALLF [BX + 0x11c]
1008:b2f0  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b2f3  26c7842c03fcff   MOV word ptr ES:[SI + 0x32c],0xfffc
1008:b2fa  666800003800     PUSH 0x380000
1008:b300  666a00           PUSH 0x0
1008:b303  06               PUSH ES
1008:b304  56               PUSH SI
1008:b305  c45ef6           LES BX,[BP + -0xa]
1008:b308  26ff9f1801       CALLF [BX + 0x118]
1008:b30d  666802003800     PUSH 0x380002
1008:b313  66687f010000     PUSH 0x17f
1008:b319  66684b01cd00     PUSH 0xcd014b
1008:b31f  66680000147d     PUSH 0x7d140000
1008:b325  ff7608           PUSH word ptr [BP + 0x8]
1008:b328  56               PUSH SI
1008:b329  c45ef6           LES BX,[BP + -0xa]
1008:b32c  26ff9f1c01       CALLF [BX + 0x11c]
1008:b331  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b334  26c7842e03fbff   MOV word ptr ES:[SI + 0x32e],0xfffb
1008:b33b  666800003900     PUSH 0x390000
1008:b341  666a00           PUSH 0x0
1008:b344  06               PUSH ES
1008:b345  56               PUSH SI
1008:b346  c45ef6           LES BX,[BP + -0xa]
1008:b349  26ff9f1801       CALLF [BX + 0x118]
1008:b34e  666802003900     PUSH 0x390002
1008:b354  666880010000     PUSH 0x180
1008:b35a  66684b01f000     PUSH 0xf0014b
1008:b360  66680000147d     PUSH 0x7d140000
1008:b366  ff7608           PUSH word ptr [BP + 0x8]
1008:b369  56               PUSH SI
1008:b36a  c45ef6           LES BX,[BP + -0xa]
1008:b36d  26ff9f1c01       CALLF [BX + 0x11c]
1008:b372  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b375  26c7843003faff   MOV word ptr ES:[SI + 0x330],0xfffa
1008:b37c  666800003a00     PUSH 0x3a0000
1008:b382  666a00           PUSH 0x0
1008:b385  06               PUSH ES
1008:b386  56               PUSH SI
1008:b387  c45ef6           LES BX,[BP + -0xa]
1008:b38a  26ff9f1801       CALLF [BX + 0x118]
1008:b38f  666802003a00     PUSH 0x3a0002
1008:b395  666881010000     PUSH 0x181
1008:b39b  66684b011301     PUSH 0x113014b
1008:b3a1  66680000147d     PUSH 0x7d140000
1008:b3a7  ff7608           PUSH word ptr [BP + 0x8]
1008:b3aa  56               PUSH SI
1008:b3ab  c45ef6           LES BX,[BP + -0xa]
1008:b3ae  26ff9f1c01       CALLF [BX + 0x11c]
1008:b3b3  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b3b6  26c7843203f9ff   MOV word ptr ES:[SI + 0x332],0xfff9
1008:b3bd  666800003b00     PUSH 0x3b0000
1008:b3c3  666a00           PUSH 0x0
1008:b3c6  06               PUSH ES
1008:b3c7  56               PUSH SI
1008:b3c8  c45ef6           LES BX,[BP + -0xa]
1008:b3cb  26ff9f1801       CALLF [BX + 0x118]
1008:b3d0  666802003b00     PUSH 0x3b0002
1008:b3d6  666882010000     PUSH 0x182
1008:b3dc  66684b013601     PUSH 0x136014b
1008:b3e2  66680000147d     PUSH 0x7d140000
1008:b3e8  ff7608           PUSH word ptr [BP + 0x8]
1008:b3eb  56               PUSH SI
1008:b3ec  c45ef6           LES BX,[BP + -0xa]
1008:b3ef  26ff9f1c01       CALLF [BX + 0x11c]
1008:b3f4  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b3f7  26c7843403f8ff   MOV word ptr ES:[SI + 0x334],0xfff8
1008:b3fe  666800003c00     PUSH 0x3c0000
1008:b404  666a00           PUSH 0x0
1008:b407  06               PUSH ES
1008:b408  56               PUSH SI
1008:b409  c45ef6           LES BX,[BP + -0xa]
1008:b40c  26ff9f1801       CALLF [BX + 0x118]
1008:b411  666802003c00     PUSH 0x3c0002
1008:b417  666889010000     PUSH 0x189
1008:b41d  66684b015901     PUSH 0x159014b
1008:b423  66680000147d     PUSH 0x7d140000
1008:b429  ff7608           PUSH word ptr [BP + 0x8]
1008:b42c  56               PUSH SI
1008:b42d  c45ef6           LES BX,[BP + -0xa]
1008:b430  26ff9f1c01       CALLF [BX + 0x11c]
1008:b435  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b438  26c7843603f7ff   MOV word ptr ES:[SI + 0x336],0xfff7
1008:b43f  666800003d00     PUSH 0x3d0000
1008:b445  666a00           PUSH 0x0
1008:b448  06               PUSH ES
1008:b449  56               PUSH SI
1008:b44a  c45ef6           LES BX,[BP + -0xa]
1008:b44d  26ff9f1801       CALLF [BX + 0x118]
1008:b452  666802003d00     PUSH 0x3d0002
1008:b458  66688a010000     PUSH 0x18a
1008:b45e  66684b017c01     PUSH 0x17c014b
1008:b464  66680000147d     PUSH 0x7d140000
1008:b46a  ff7608           PUSH word ptr [BP + 0x8]
1008:b46d  56               PUSH SI
1008:b46e  c45ef6           LES BX,[BP + -0xa]
1008:b471  26ff9f1c01       CALLF [BX + 0x11c]
1008:b476  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b479  26c7843803f6ff   MOV word ptr ES:[SI + 0x338],0xfff6
1008:b480  666800003e00     PUSH 0x3e0000
1008:b486  666a00           PUSH 0x0
1008:b489  06               PUSH ES
1008:b48a  56               PUSH SI
1008:b48b  c45ef6           LES BX,[BP + -0xa]
1008:b48e  26ff9f1801       CALLF [BX + 0x118]
1008:b493  666802003e00     PUSH 0x3e0002
1008:b499  66688b010000     PUSH 0x18b
1008:b49f  66684b019f01     PUSH 0x19f014b
1008:b4a5  66680000147d     PUSH 0x7d140000
1008:b4ab  ff7608           PUSH word ptr [BP + 0x8]
1008:b4ae  56               PUSH SI
1008:b4af  c45ef6           LES BX,[BP + -0xa]
1008:b4b2  26ff9f1c01       CALLF [BX + 0x11c]
1008:b4b7  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b4ba  26c7843a03f5ff   MOV word ptr ES:[SI + 0x33a],0xfff5
1008:b4c1  666800003f00     PUSH 0x3f0000
1008:b4c7  666a00           PUSH 0x0
1008:b4ca  06               PUSH ES
1008:b4cb  56               PUSH SI
1008:b4cc  c45ef6           LES BX,[BP + -0xa]
1008:b4cf  26ff9f1801       CALLF [BX + 0x118]
1008:b4d4  666802003f00     PUSH 0x3f0002
1008:b4da  66688c010000     PUSH 0x18c
1008:b4e0  66684b01c201     PUSH 0x1c2014b
1008:b4e6  66680000147d     PUSH 0x7d140000
1008:b4ec  ff7608           PUSH word ptr [BP + 0x8]
1008:b4ef  56               PUSH SI
1008:b4f0  c45ef6           LES BX,[BP + -0xa]
1008:b4f3  26ff9f1c01       CALLF [BX + 0x11c]
1008:b4f8  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b4fb  26c7843c03f4ff   MOV word ptr ES:[SI + 0x33c],0xfff4
1008:b502  666800004000     PUSH 0x400000
1008:b508  666a00           PUSH 0x0
1008:b50b  06               PUSH ES
1008:b50c  56               PUSH SI
1008:b50d  c45ef6           LES BX,[BP + -0xa]
1008:b510  26ff9f1801       CALLF [BX + 0x118]
1008:b515  666802004000     PUSH 0x400002
1008:b51b  66688d010000     PUSH 0x18d
1008:b521  66684b01e501     PUSH 0x1e5014b
1008:b527  66680000147d     PUSH 0x7d140000
1008:b52d  ff7608           PUSH word ptr [BP + 0x8]
1008:b530  56               PUSH SI
1008:b531  c45ef6           LES BX,[BP + -0xa]
1008:b534  26ff9f1c01       CALLF [BX + 0x11c]
1008:b539  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b53c  26c7843e03f3ff   MOV word ptr ES:[SI + 0x33e],0xfff3
1008:b543  666800004100     PUSH 0x410000
1008:b549  666a00           PUSH 0x0
1008:b54c  06               PUSH ES
1008:b54d  56               PUSH SI
1008:b54e  c45ef6           LES BX,[BP + -0xa]
1008:b551  26ff9f1801       CALLF [BX + 0x118]
1008:b556  666802004100     PUSH 0x410002
1008:b55c  66688e010000     PUSH 0x18e
1008:b562  66684b010802     PUSH 0x208014b
1008:b568  66680000147d     PUSH 0x7d140000
1008:b56e  ff7608           PUSH word ptr [BP + 0x8]
1008:b571  56               PUSH SI
1008:b572  c45ef6           LES BX,[BP + -0xa]
1008:b575  26ff9f1c01       CALLF [BX + 0x11c]
1008:b57a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b57d  26c7844003f2ff   MOV word ptr ES:[SI + 0x340],0xfff2
1008:b584  666800004200     PUSH 0x420000
1008:b58a  666a00           PUSH 0x0
1008:b58d  06               PUSH ES
1008:b58e  56               PUSH SI
1008:b58f  c45ef6           LES BX,[BP + -0xa]
1008:b592  26ff9f1801       CALLF [BX + 0x118]
1008:b597  666802004200     PUSH 0x420002
1008:b59d  66688f010000     PUSH 0x18f
1008:b5a3  66684b012b02     PUSH 0x22b014b
1008:b5a9  66680000147d     PUSH 0x7d140000
1008:b5af  ff7608           PUSH word ptr [BP + 0x8]
1008:b5b2  56               PUSH SI
1008:b5b3  c45ef6           LES BX,[BP + -0xa]
1008:b5b6  26ff9f1c01       CALLF [BX + 0x11c]
1008:b5bb  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b5be  26c7844203f1ff   MOV word ptr ES:[SI + 0x342],0xfff1
1008:b5c5  666800004300     PUSH 0x430000
1008:b5cb  666a00           PUSH 0x0
1008:b5ce  06               PUSH ES
1008:b5cf  56               PUSH SI
1008:b5d0  c45ef6           LES BX,[BP + -0xa]
1008:b5d3  26ff9f1801       CALLF [BX + 0x118]
1008:b5d8  666802004300     PUSH 0x430002
1008:b5de  666890010000     PUSH 0x190
1008:b5e4  66684b014e02     PUSH 0x24e014b
1008:b5ea  66680000147d     PUSH 0x7d140000
1008:b5f0  ff7608           PUSH word ptr [BP + 0x8]
1008:b5f3  56               PUSH SI
1008:b5f4  c45ef6           LES BX,[BP + -0xa]
1008:b5f7  26ff9f1c01       CALLF [BX + 0x11c]
1008:b5fc  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b5ff  26c7844403f0ff   MOV word ptr ES:[SI + 0x344],0xfff0
1008:b606  666800004400     PUSH 0x440000
1008:b60c  666800006600     PUSH 0x660000
1008:b612  6a00             PUSH 0x0
1008:b614  06               PUSH ES
1008:b615  56               PUSH SI
1008:b616  c45ef6           LES BX,[BP + -0xa]
1008:b619  26ff9f2401       CALLF [BX + 0x124]
1008:b61e  666802004400     PUSH 0x440002
1008:b624  666800006600     PUSH 0x660000
1008:b62a  689201           PUSH 0x192
1008:b62d  ff7608           PUSH word ptr [BP + 0x8]
1008:b630  56               PUSH SI
1008:b631  c45ef6           LES BX,[BP + -0xa]
1008:b634  26ff9f2401       CALLF [BX + 0x124]
1008:b639  666800004500     PUSH 0x450000
1008:b63f  666800006700     PUSH 0x670000
1008:b645  6a00             PUSH 0x0
1008:b647  ff7608           PUSH word ptr [BP + 0x8]
1008:b64a  56               PUSH SI
1008:b64b  c45ef6           LES BX,[BP + -0xa]
1008:b64e  26ff9f2401       CALLF [BX + 0x124]
1008:b653  666802004500     PUSH 0x450002
1008:b659  666800006700     PUSH 0x670000
1008:b65f  689301           PUSH 0x193
1008:b662  ff7608           PUSH word ptr [BP + 0x8]
1008:b665  56               PUSH SI
1008:b666  c45ef6           LES BX,[BP + -0xa]
1008:b669  26ff9f2401       CALLF [BX + 0x124]
1008:b66e  5e               POP SI
1008:b66f  5f               POP DI
1008:b670  c9               LEAVE
1008:b671  ca0400           RETF 0x4

; ==== game_SetControlState ====
1008:b674  c8100000         ENTER 0x10,0x0
1008:b678  57               PUSH DI
1008:b679  56               PUSH SI
1008:b67a  8b760c           MOV SI,word ptr [BP + 0xc]
1008:b67d  c47e06           LES DI,[BP + 0x6]
1008:b680  c746fc0100       MOV word ptr [BP + -0x4],0x1
1008:b685  8b460a           MOV AX,word ptr [BP + 0xa]
1008:b688  8d9d3202         LEA BX,[DI + 0x232]
1008:b68c  8bce             MOV CX,SI
1008:b68e  03ce             ADD CX,SI
1008:b690  894ef0           MOV word ptr [BP + -0x10],CX
1008:b693  03d9             ADD BX,CX
1008:b695  263907           CMP word ptr ES:[BX],AX
1008:b698  750c             JNZ 0x1008:b6a6
1008:b69a  b80100           MOV AX,0x1
1008:b69d  16               PUSH SS
1008:b69e  1f               POP DS
1008:b69f  5e               POP SI
1008:b6a0  5f               POP DI
1008:b6a1  c9               LEAVE
1008:b6a2  ca0800           RETF 0x8
LAB_1008_b6a6:
1008:b6a6  8bdf             MOV BX,DI
1008:b6a8  03d9             ADD BX,CX
1008:b6aa  2689873202       MOV word ptr ES:[BX + 0x232],AX
1008:b6af  8d9d3202         LEA BX,[DI + 0x232]
1008:b6b3  035ef0           ADD BX,word ptr [BP + -0x10]
1008:b6b6  8bc6             MOV AX,SI
1008:b6b8  268b0f           MOV CX,word ptr ES:[BX]
1008:b6bb  c1e002           SHL AX,0x2
1008:b6be  03c6             ADD AX,SI
1008:b6c0  03c1             ADD AX,CX
1008:b6c2  c1e005           SHL AX,0x5
1008:b6c5  03c7             ADD AX,DI
1008:b6c7  8cc2             MOV DX,ES
1008:b6c9  05b204           ADD AX,0x4b2
1008:b6cc  8946fa           MOV word ptr [BP + -0x6],AX
1008:b6cf  8eda             MOV DS,DX
1008:b6d1  894efe           MOV word ptr [BP + -0x2],CX
1008:b6d4  8bf1             MOV SI,CX
1008:b6d6  8bd8             MOV BX,AX
LAB_1008_b6d8:
1008:b6d8  8b0f             MOV CX,word ptr [BX]
1008:b6da  0bc9             OR CX,CX
1008:b6dc  7504             JNZ 0x1008:b6e2
1008:b6de  83eb20           SUB BX,0x20
1008:b6e1  4e               DEC SI
LAB_1008_b6e2:
1008:b6e2  0bc9             OR CX,CX
1008:b6e4  7504             JNZ 0x1008:b6ea
1008:b6e6  0bf6             OR SI,SI
1008:b6e8  7dee             JGE 0x1008:b6d8
LAB_1008_b6ea:
1008:b6ea  894ef8           MOV word ptr [BP + -0x8],CX
1008:b6ed  8976fe           MOV word ptr [BP + -0x2],SI
1008:b6f0  16               PUSH SS
1008:b6f1  1f               POP DS
1008:b6f2  8b7e06           MOV DI,word ptr [BP + 0x6]
1008:b6f5  8b760c           MOV SI,word ptr [BP + 0xc]
1008:b6f8  0bc9             OR CX,CX
1008:b6fa  7e06             JLE 0x1008:b702
1008:b6fc  b80100           MOV AX,0x1
1008:b6ff  eb03             JMP 0x1008:b704
LAB_1008_b702:
1008:b702  33c0             XOR AX,AX
LAB_1008_b704:
1008:b704  8946fc           MOV word ptr [BP + -0x4],AX
1008:b707  0bc0             OR AX,AX
1008:b709  743c             JZ 0x1008:b747
1008:b70b  8bde             MOV BX,SI
1008:b70d  c1e302           SHL BX,0x2
1008:b710  03de             ADD BX,SI
1008:b712  035efe           ADD BX,word ptr [BP + -0x2]
1008:b715  c1e305           SHL BX,0x5
1008:b718  03df             ADD BX,DI
1008:b71a  268b87be04       MOV AX,word ptr ES:[BX + 0x4be]
1008:b71f  8946f6           MOV word ptr [BP + -0xa],AX
1008:b722  0bc0             OR AX,AX
1008:b724  7518             JNZ 0x1008:b73e
1008:b726  56               PUSH SI
1008:b727  ff76fe           PUSH word ptr [BP + -0x2]
1008:b72a  ff7608           PUSH word ptr [BP + 0x8]
1008:b72d  57               PUSH DI
1008:b72e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b731  26c41d           LES BX,ES:[DI]
1008:b734  26ff5f5c         CALLF [BX + 0x5c]
1008:b738  8946f6           MOV word ptr [BP + -0xa],AX
1008:b73b  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_b73e:
1008:b73e  3d0100           CMP AX,0x1
1008:b741  1bc0             SBB AX,AX
1008:b743  40               INC AX
1008:b744  8946fc           MOV word ptr [BP + -0x4],AX
LAB_1008_b747:
1008:b747  0bc0             OR AX,AX
1008:b749  0f84bb00         JZ 0x1008:b808
1008:b74d  8bde             MOV BX,SI
1008:b74f  c1e302           SHL BX,0x2
1008:b752  03de             ADD BX,SI
1008:b754  035efe           ADD BX,word ptr [BP + -0x2]
1008:b757  c1e305           SHL BX,0x5
1008:b75a  03df             ADD BX,DI
1008:b75c  268b87b604       MOV AX,word ptr ES:[BX + 0x4b6]
1008:b761  8946f4           MOV word ptr [BP + -0xc],AX
1008:b764  268b87b804       MOV AX,word ptr ES:[BX + 0x4b8]
1008:b769  8946fa           MOV word ptr [BP + -0x6],AX
1008:b76c  268b87b404       MOV AX,word ptr ES:[BX + 0x4b4]
1008:b771  8946f2           MOV word ptr [BP + -0xe],AX
1008:b774  83fe0b           CMP SI,0xb
1008:b777  7513             JNZ 0x1008:b78c
1008:b779  2683bd320200     CMP word ptr ES:[DI + 0x232],0x0
1008:b77f  750b             JNZ 0x1008:b78c
1008:b781  b8e001           MOV AX,0x1e0
1008:b784  262b85f804       SUB AX,word ptr ES:[DI + 0x4f8]
1008:b789  0146fa           ADD word ptr [BP + -0x6],AX
LAB_1008_b78c:
1008:b78c  66ff76f6         PUSH dword ptr [BP + -0xa]
1008:b790  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b793  26c45d04         LES BX,ES:[DI + 0x4]
1008:b797  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:b79c  9a9c4b0810       CALLF 0x1008:4b9c
1008:b7a1  ff76f8           PUSH word ptr [BP + -0x8]
1008:b7a4  660fbf46f4       MOVSX EAX,word ptr [BP + -0xc]
1008:b7a9  6650             PUSH EAX
1008:b7ab  660fbf46fa       MOVSX EAX,word ptr [BP + -0x6]
1008:b7b0  6650             PUSH EAX
1008:b7b2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b7b5  26c45d04         LES BX,ES:[DI + 0x4]
1008:b7b9  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:b7be  9a64500810       CALLF 0x1008:5064
1008:b7c3  ff76f8           PUSH word ptr [BP + -0x8]
1008:b7c6  ff76f2           PUSH word ptr [BP + -0xe]
1008:b7c9  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b7cc  26c45d04         LES BX,ES:[DI + 0x4]
1008:b7d0  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:b7d5  9abc500810       CALLF 0x1008:50bc
1008:b7da  ff76f8           PUSH word ptr [BP + -0x8]
1008:b7dd  8bde             MOV BX,SI
1008:b7df  c1e302           SHL BX,0x2
1008:b7e2  03de             ADD BX,SI
1008:b7e4  035efe           ADD BX,word ptr [BP + -0x2]
1008:b7e7  c1e305           SHL BX,0x5
1008:b7ea  8b4608           MOV AX,word ptr [BP + 0x8]
1008:b7ed  03df             ADD BX,DI
1008:b7ef  8ec0             MOV ES,AX
1008:b7f1  26ffb7c004       PUSH word ptr ES:[BX + 0x4c0]
1008:b7f6  6a01             PUSH 0x1
1008:b7f8  26c45d04         LES BX,ES:[DI + 0x4]
1008:b7fc  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:b801  9a4c510810       CALLF 0x1008:514c
1008:b806  eb1c             JMP 0x1008:b824
LAB_1008_b808:
1008:b808  837ef800         CMP word ptr [BP + -0x8],0x0
1008:b80c  7e16             JLE 0x1008:b824
1008:b80e  ff76f8           PUSH word ptr [BP + -0x8]
1008:b811  6a00             PUSH 0x0
1008:b813  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b816  26c45d04         LES BX,ES:[DI + 0x4]
1008:b81a  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:b81f  9a9c4b0810       CALLF 0x1008:4b9c
LAB_1008_b824:
1008:b824  ff76f8           PUSH word ptr [BP + -0x8]
1008:b827  8bde             MOV BX,SI
1008:b829  c1e302           SHL BX,0x2
1008:b82c  03de             ADD BX,SI
1008:b82e  035efe           ADD BX,word ptr [BP + -0x2]
1008:b831  c1e305           SHL BX,0x5
1008:b834  8b4608           MOV AX,word ptr [BP + 0x8]
1008:b837  03df             ADD BX,DI
1008:b839  8ec0             MOV ES,AX
1008:b83b  6626ffb7c204     PUSH dword ptr ES:[BX + 0x4c2]
1008:b841  26ffb7c604       PUSH word ptr ES:[BX + 0x4c6]
1008:b846  26ffb7c804       PUSH word ptr ES:[BX + 0x4c8]
1008:b84b  26ffb7ca04       PUSH word ptr ES:[BX + 0x4ca]
1008:b850  26ffb7cc04       PUSH word ptr ES:[BX + 0x4cc]
1008:b855  26c45d04         LES BX,ES:[DI + 0x4]
1008:b859  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:b85e  9ae2510810       CALLF 0x1008:51e2
1008:b863  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:b866  5e               POP SI
1008:b867  5f               POP DI
1008:b868  c9               LEAVE
1008:b869  ca0800           RETF 0x8

; ==== res_Lock ====
1008:b86c  c8060000         ENTER 0x6,0x0
1008:b870  57               PUSH DI
1008:b871  56               PUSH SI
1008:b872  c47e06           LES DI,[BP + 0x6]
1008:b875  8b5e0c           MOV BX,word ptr [BP + 0xc]
1008:b878  8bc3             MOV AX,BX
1008:b87a  c1e302           SHL BX,0x2
1008:b87d  03d8             ADD BX,AX
1008:b87f  035e0a           ADD BX,word ptr [BP + 0xa]
1008:b882  c1e305           SHL BX,0x5
1008:b885  03df             ADD BX,DI
1008:b887  268b87ae04       MOV AX,word ptr ES:[BX + 0x4ae]
1008:b88c  268b97b004       MOV DX,word ptr ES:[BX + 0x4b0]
1008:b891  8946fc           MOV word ptr [BP + -0x4],AX
1008:b894  268bb7be04       MOV SI,word ptr ES:[BX + 0x4be]
1008:b899  0bf6             OR SI,SI
1008:b89b  7553             JNZ 0x1008:b8f0
1008:b89d  8bc2             MOV AX,DX
1008:b89f  0b46fc           OR AX,word ptr [BP + -0x4]
1008:b8a2  744c             JZ 0x1008:b8f0
1008:b8a4  26ff7518         PUSH word ptr ES:[DI + 0x18]
1008:b8a8  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:b8ab  2bd2             SUB DX,DX
1008:b8ad  52               PUSH DX
1008:b8ae  50               PUSH AX
1008:b8af  52               PUSH DX
1008:b8b0  6a02             PUSH 0x2
1008:b8b2  9a4000f012       CALLF 0x12f0:0040
1008:b8b7  0bc0             OR AX,AX
1008:b8b9  7419             JZ 0x1008:b8d4
1008:b8bb  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b8be  26ff7518         PUSH word ptr ES:[DI + 0x18]
1008:b8c2  50               PUSH AX
1008:b8c3  9a4400f012       CALLF 0x12f0:0044
1008:b8c8  8bf0             MOV SI,AX
1008:b8ca  0bf0             OR SI,AX
1008:b8cc  7406             JZ 0x1008:b8d4
1008:b8ce  56               PUSH SI
1008:b8cf  9a4800f012       CALLF 0x12f0:0048
LAB_1008_b8d4:
1008:b8d4  8b5e0c           MOV BX,word ptr [BP + 0xc]
1008:b8d7  8bc3             MOV AX,BX
1008:b8d9  c1e302           SHL BX,0x2
1008:b8dc  03d8             ADD BX,AX
1008:b8de  035e0a           ADD BX,word ptr [BP + 0xa]
1008:b8e1  c1e305           SHL BX,0x5
1008:b8e4  8b4608           MOV AX,word ptr [BP + 0x8]
1008:b8e7  03df             ADD BX,DI
1008:b8e9  8ec0             MOV ES,AX
1008:b8eb  2689b7be04       MOV word ptr ES:[BX + 0x4be],SI
LAB_1008_b8f0:
1008:b8f0  8bc6             MOV AX,SI
1008:b8f2  5e               POP SI
1008:b8f3  5f               POP DI
1008:b8f4  c9               LEAVE
1008:b8f5  ca0800           RETF 0x8

; ==== res_Unlock ====
1008:b8f8  c8040000         ENTER 0x4,0x0
1008:b8fc  57               PUSH DI
1008:b8fd  56               PUSH SI
1008:b8fe  8b7e0c           MOV DI,word ptr [BP + 0xc]
1008:b901  8bdf             MOV BX,DI
1008:b903  c1e302           SHL BX,0x2
1008:b906  03df             ADD BX,DI
1008:b908  035e0a           ADD BX,word ptr [BP + 0xa]
1008:b90b  c1e305           SHL BX,0x5
1008:b90e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b911  035e06           ADD BX,word ptr [BP + 0x6]
1008:b914  81c3be04         ADD BX,0x4be
1008:b918  895efc           MOV word ptr [BP + -0x4],BX
1008:b91b  8c46fe           MOV word ptr [BP + -0x2],ES
1008:b91e  268b37           MOV SI,word ptr ES:[BX]
1008:b921  0bf6             OR SI,SI
1008:b923  7414             JZ 0x1008:b939
1008:b925  56               PUSH SI
1008:b926  9a2800f012       CALLF 0x12f0:0028
1008:b92b  56               PUSH SI
1008:b92c  9a4c00f012       CALLF 0x12f0:004c
1008:b931  c45efc           LES BX,[BP + -0x4]
1008:b934  26c7070000       MOV word ptr ES:[BX],0x0
LAB_1008_b939:
1008:b939  5e               POP SI
1008:b93a  5f               POP DI
1008:b93b  c9               LEAVE
1008:b93c  ca0800           RETF 0x8

; ==== FUN_1008_b940 ====
1008:b940  c8020000         ENTER 0x2,0x0
1008:b944  57               PUSH DI
1008:b945  56               PUSH SI
1008:b946  c746fe0000       MOV word ptr [BP + -0x2],0x0
1008:b94b  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1008_b94e:
1008:b94e  33f6             XOR SI,SI
LAB_1008_b950:
1008:b950  ff76fe           PUSH word ptr [BP + -0x2]
1008:b953  56               PUSH SI
1008:b954  ff7608           PUSH word ptr [BP + 0x8]
1008:b957  57               PUSH DI
1008:b958  8e4608           MOV ES,word ptr [BP + 0x8]
1008:b95b  26c41d           LES BX,ES:[DI]
1008:b95e  26ff5f60         CALLF [BX + 0x60]
1008:b962  46               INC SI
1008:b963  83fe05           CMP SI,0x5
1008:b966  7ce8             JL 0x1008:b950
1008:b968  ff46fe           INC word ptr [BP + -0x2]
1008:b96b  837efe46         CMP word ptr [BP + -0x2],0x46
1008:b96f  7cdd             JL 0x1008:b94e
1008:b971  5e               POP SI
1008:b972  5f               POP DI
1008:b973  c9               LEAVE
1008:b974  ca0400           RETF 0x4

; ==== FUN_1008_b978 ====
1008:b978  55               PUSH BP
1008:b979  8bec             MOV BP,SP
1008:b97b  57               PUSH DI
1008:b97c  c47e06           LES DI,[BP + 0x6]
1008:b97f  8d856e30         LEA AX,[DI + 0x306e]
1008:b983  8cc1             MOV CX,ES
1008:b985  8bd8             MOV BX,AX
1008:b987  8ed9             MOV DS,CX
1008:b989  b91e00           MOV CX,0x1e
LAB_1008_b98c:
1008:b98c  66c70700000000   MOV dword ptr [BX],0x0
1008:b993  b81400           MOV AX,0x14
1008:b996  894704           MOV word ptr [BX + 0x4],AX
1008:b999  894706           MOV word ptr [BX + 0x6],AX
1008:b99c  c747080000       MOV word ptr [BX + 0x8],0x0
1008:b9a1  83c30a           ADD BX,0xa
1008:b9a4  49               DEC CX
1008:b9a5  75e5             JNZ 0x1008:b98c
1008:b9a7  16               PUSH SS
1008:b9a8  1f               POP DS
1008:b9a9  33c0             XOR AX,AX
1008:b9ab  268985d803       MOV word ptr ES:[DI + 0x3d8],AX
1008:b9b0  268985da03       MOV word ptr ES:[DI + 0x3da],AX
1008:b9b5  268985dc03       MOV word ptr ES:[DI + 0x3dc],AX
1008:b9ba  5f               POP DI
1008:b9bb  c9               LEAVE
1008:b9bc  ca0400           RETF 0x4

; ==== FUN_1008_b9c0 ====
1008:b9c0  c8040000         ENTER 0x4,0x0
1008:b9c4  57               PUSH DI
1008:b9c5  56               PUSH SI
1008:b9c6  c47606           LES SI,[BP + 0x6]
1008:b9c9  8b460a           MOV AX,word ptr [BP + 0xa]
1008:b9cc  263984d803       CMP word ptr ES:[SI + 0x3d8],AX
1008:b9d1  7509             JNZ 0x1008:b9dc
1008:b9d3  b80100           MOV AX,0x1
1008:b9d6  5e               POP SI
1008:b9d7  5f               POP DI
1008:b9d8  c9               LEAVE
1008:b9d9  ca0600           RETF 0x6
LAB_1008_b9dc:
1008:b9dc  268984d803       MOV word ptr ES:[SI + 0x3d8],AX
1008:b9e1  8bd8             MOV BX,AX
1008:b9e3  c1e302           SHL BX,0x2
1008:b9e6  03d8             ADD BX,AX
1008:b9e8  03db             ADD BX,BX
1008:b9ea  03de             ADD BX,SI
1008:b9ec  662683bf6e3000   CMP dword ptr ES:[BX + 0x306e],0x0
1008:b9f3  7405             JZ 0x1008:b9fa
1008:b9f5  bf0100           MOV DI,0x1
1008:b9f8  eb02             JMP 0x1008:b9fc
LAB_1008_b9fa:
1008:b9fa  33ff             XOR DI,DI
LAB_1008_b9fc:
1008:b9fc  0bff             OR DI,DI
1008:b9fe  7432             JZ 0x1008:ba32
1008:ba00  8b5e0a           MOV BX,word ptr [BP + 0xa]
1008:ba03  8bc3             MOV AX,BX
1008:ba05  c1e302           SHL BX,0x2
1008:ba08  03d8             ADD BX,AX
1008:ba0a  03db             ADD BX,BX
1008:ba0c  03de             ADD BX,SI
1008:ba0e  268b877630       MOV AX,word ptr ES:[BX + 0x3076]
1008:ba13  8946fc           MOV word ptr [BP + -0x4],AX
1008:ba16  0bc0             OR AX,AX
1008:ba18  7512             JNZ 0x1008:ba2c
1008:ba1a  66ff7608         PUSH dword ptr [BP + 0x8]
1008:ba1e  56               PUSH SI
1008:ba1f  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ba22  26c41c           LES BX,ES:[SI]
1008:ba25  26ff5f74         CALLF [BX + 0x74]
1008:ba29  8946fc           MOV word ptr [BP + -0x4],AX
LAB_1008_ba2c:
1008:ba2c  3d0100           CMP AX,0x1
1008:ba2f  1bff             SBB DI,DI
1008:ba31  47               INC DI
LAB_1008_ba32:
1008:ba32  0bff             OR DI,DI
1008:ba34  746a             JZ 0x1008:baa0
1008:ba36  6a65             PUSH 0x65
1008:ba38  ff76fc           PUSH word ptr [BP + -0x4]
1008:ba3b  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ba3e  26c45c04         LES BX,ES:[SI + 0x4]
1008:ba42  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:ba47  9a9c4b0810       CALLF 0x1008:4b9c
1008:ba4c  6a65             PUSH 0x65
1008:ba4e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ba51  268b84da03       MOV AX,word ptr ES:[SI + 0x3da]
1008:ba56  268b9cd803       MOV BX,word ptr ES:[SI + 0x3d8]
1008:ba5b  8bcb             MOV CX,BX
1008:ba5d  c1e302           SHL BX,0x2
1008:ba60  03d9             ADD BX,CX
1008:ba62  03db             ADD BX,BX
1008:ba64  03de             ADD BX,SI
1008:ba66  262b877230       SUB AX,word ptr ES:[BX + 0x3072]
1008:ba6b  99               CWD
1008:ba6c  52               PUSH DX
1008:ba6d  50               PUSH AX
1008:ba6e  268b84dc03       MOV AX,word ptr ES:[SI + 0x3dc]
1008:ba73  262b877430       SUB AX,word ptr ES:[BX + 0x3074]
1008:ba78  99               CWD
1008:ba79  52               PUSH DX
1008:ba7a  50               PUSH AX
1008:ba7b  26c45c04         LES BX,ES:[SI + 0x4]
1008:ba7f  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:ba84  9a64500810       CALLF 0x1008:5064
1008:ba89  6668f87f6500     PUSH 0x657ff8
1008:ba8f  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ba92  26c45c04         LES BX,ES:[SI + 0x4]
1008:ba96  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:ba9b  9abc500810       CALLF 0x1008:50bc
LAB_1008_baa0:
1008:baa0  8bc7             MOV AX,DI
1008:baa2  5e               POP SI
1008:baa3  5f               POP DI
1008:baa4  c9               LEAVE
1008:baa5  ca0600           RETF 0x6

; ==== ui_MoveCursorSprite ====
1008:baa8  55               PUSH BP
1008:baa9  8bec             MOV BP,SP
1008:baab  56               PUSH SI
1008:baac  8e4608           MOV ES,word ptr [BP + 0x8]
1008:baaf  8b5e06           MOV BX,word ptr [BP + 0x6]
1008:bab2  2683bfd80300     CMP word ptr ES:[BX + 0x3d8],0x0
1008:bab8  7c6a             JL 0x1008:bb24
1008:baba  2683bfd8031e     CMP word ptr ES:[BX + 0x3d8],0x1e
1008:bac0  7d62             JGE 0x1008:bb24
1008:bac2  8b760c           MOV SI,word ptr [BP + 0xc]
1008:bac5  2639b7da03       CMP word ptr ES:[BX + 0x3da],SI
1008:baca  750a             JNZ 0x1008:bad6
1008:bacc  8b460a           MOV AX,word ptr [BP + 0xa]
1008:bacf  263987dc03       CMP word ptr ES:[BX + 0x3dc],AX
1008:bad4  7445             JZ 0x1008:bb1b
LAB_1008_bad6:
1008:bad6  2689b7da03       MOV word ptr ES:[BX + 0x3da],SI
1008:badb  8b460a           MOV AX,word ptr [BP + 0xa]
1008:bade  268987dc03       MOV word ptr ES:[BX + 0x3dc],AX
1008:bae3  6a65             PUSH 0x65
1008:bae5  268b87da03       MOV AX,word ptr ES:[BX + 0x3da]
1008:baea  268bb7d803       MOV SI,word ptr ES:[BX + 0x3d8]
1008:baef  8bce             MOV CX,SI
1008:baf1  c1e602           SHL SI,0x2
1008:baf4  03f1             ADD SI,CX
1008:baf6  03f6             ADD SI,SI
1008:baf8  03f3             ADD SI,BX
1008:bafa  262b847230       SUB AX,word ptr ES:[SI + 0x3072]
1008:baff  99               CWD
1008:bb00  52               PUSH DX
1008:bb01  50               PUSH AX
1008:bb02  8b460a           MOV AX,word ptr [BP + 0xa]
1008:bb05  262b847430       SUB AX,word ptr ES:[SI + 0x3074]
1008:bb0a  99               CWD
1008:bb0b  52               PUSH DX
1008:bb0c  50               PUSH AX
1008:bb0d  26c45f04         LES BX,ES:[BX + 0x4]
1008:bb11  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:bb16  9a64500810       CALLF 0x1008:5064
LAB_1008_bb1b:
1008:bb1b  b80100           MOV AX,0x1
1008:bb1e  5e               POP SI
1008:bb1f  c9               LEAVE
1008:bb20  ca0800           RETF 0x8
LAB_1008_bb24:
1008:bb24  33c0             XOR AX,AX
1008:bb26  5e               POP SI
1008:bb27  c9               LEAVE
1008:bb28  ca0800           RETF 0x8

; ==== FUN_1008_bb2c ====
1008:bb2c  c80a0000         ENTER 0xa,0x0
1008:bb30  57               PUSH DI
1008:bb31  56               PUSH SI
1008:bb32  8b7e06           MOV DI,word ptr [BP + 0x6]
1008:bb35  8bdf             MOV BX,DI
1008:bb37  8e4608           MOV ES,word ptr [BP + 0x8]
1008:bb3a  8b460a           MOV AX,word ptr [BP + 0xa]
1008:bb3d  8bc8             MOV CX,AX
1008:bb3f  c1e002           SHL AX,0x2
1008:bb42  03c1             ADD AX,CX
1008:bb44  03c0             ADD AX,AX
1008:bb46  03d8             ADD BX,AX
1008:bb48  895ef6           MOV word ptr [BP + -0xa],BX
1008:bb4b  8c46f8           MOV word ptr [BP + -0x8],ES
1008:bb4e  268bb77630       MOV SI,word ptr ES:[BX + 0x3076]
1008:bb53  0bf6             OR SI,SI
1008:bb55  753a             JNZ 0x1008:bb91
1008:bb57  268b876e30       MOV AX,word ptr ES:[BX + 0x306e]
1008:bb5c  26ff7518         PUSH word ptr ES:[DI + 0x18]
1008:bb60  2bd2             SUB DX,DX
1008:bb62  52               PUSH DX
1008:bb63  50               PUSH AX
1008:bb64  52               PUSH DX
1008:bb65  6a02             PUSH 0x2
1008:bb67  9a4000f012       CALLF 0x12f0:0040
1008:bb6c  0bc0             OR AX,AX
1008:bb6e  7419             JZ 0x1008:bb89
1008:bb70  8e4608           MOV ES,word ptr [BP + 0x8]
1008:bb73  26ff7518         PUSH word ptr ES:[DI + 0x18]
1008:bb77  50               PUSH AX
1008:bb78  9a4400f012       CALLF 0x12f0:0044
1008:bb7d  8bf0             MOV SI,AX
1008:bb7f  0bf0             OR SI,AX
1008:bb81  7406             JZ 0x1008:bb89
1008:bb83  56               PUSH SI
1008:bb84  9a4800f012       CALLF 0x12f0:0048
LAB_1008_bb89:
1008:bb89  c45ef6           LES BX,[BP + -0xa]
1008:bb8c  2689b77630       MOV word ptr ES:[BX + 0x3076],SI
LAB_1008_bb91:
1008:bb91  8bc6             MOV AX,SI
1008:bb93  5e               POP SI
1008:bb94  5f               POP DI
1008:bb95  c9               LEAVE
1008:bb96  ca0600           RETF 0x6

; ==== FUN_1008_bb9a ====
1008:bb9a  c8040000         ENTER 0x4,0x0
1008:bb9e  57               PUSH DI
1008:bb9f  56               PUSH SI
1008:bba0  8b7e0a           MOV DI,word ptr [BP + 0xa]
1008:bba3  8bdf             MOV BX,DI
1008:bba5  c1e302           SHL BX,0x2
1008:bba8  03df             ADD BX,DI
1008:bbaa  03db             ADD BX,BX
1008:bbac  8e4608           MOV ES,word ptr [BP + 0x8]
1008:bbaf  035e06           ADD BX,word ptr [BP + 0x6]
1008:bbb2  81c37630         ADD BX,0x3076
1008:bbb6  895efc           MOV word ptr [BP + -0x4],BX
1008:bbb9  8c46fe           MOV word ptr [BP + -0x2],ES
1008:bbbc  268b37           MOV SI,word ptr ES:[BX]
1008:bbbf  0bf6             OR SI,SI
1008:bbc1  7414             JZ 0x1008:bbd7
1008:bbc3  56               PUSH SI
1008:bbc4  9a2800f012       CALLF 0x12f0:0028
1008:bbc9  56               PUSH SI
1008:bbca  9a4c00f012       CALLF 0x12f0:004c
1008:bbcf  c45efc           LES BX,[BP + -0x4]
1008:bbd2  26c7070000       MOV word ptr ES:[BX],0x0
LAB_1008_bbd7:
1008:bbd7  5e               POP SI
1008:bbd8  5f               POP DI
1008:bbd9  c9               LEAVE
1008:bbda  ca0600           RETF 0x6

; ==== FUN_1008_bbde ====
1008:bbde  55               PUSH BP
1008:bbdf  8bec             MOV BP,SP
1008:bbe1  57               PUSH DI
1008:bbe2  56               PUSH SI
1008:bbe3  33f6             XOR SI,SI
1008:bbe5  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1008_bbe8:
1008:bbe8  56               PUSH SI
1008:bbe9  ff7608           PUSH word ptr [BP + 0x8]
1008:bbec  57               PUSH DI
1008:bbed  8e4608           MOV ES,word ptr [BP + 0x8]
1008:bbf0  26c41d           LES BX,ES:[DI]
1008:bbf3  26ff5f78         CALLF [BX + 0x78]
1008:bbf7  46               INC SI
1008:bbf8  83fe1e           CMP SI,0x1e
1008:bbfb  7ceb             JL 0x1008:bbe8
1008:bbfd  5e               POP SI
1008:bbfe  5f               POP DI
1008:bbff  c9               LEAVE
1008:bc00  ca0400           RETF 0x4

; ==== FUN_1008_bc0a ====
1008:bc0a  c8020000         ENTER 0x2,0x0
1008:bc0e  57               PUSH DI
1008:bc0f  56               PUSH SI
1008:bc10  33ff             XOR DI,DI
1008:bc12  897efe           MOV word ptr [BP + -0x2],DI
1008:bc15  8b4606           MOV AX,word ptr [BP + 0x6]
1008:bc18  8b5608           MOV DX,word ptr [BP + 0x8]
1008:bc1b  057832           ADD AX,0x3278
1008:bc1e  8bd8             MOV BX,AX
1008:bc20  8eda             MOV DS,DX
LAB_1008_bc22:
1008:bc22  833f00           CMP word ptr [BX],0x0
1008:bc25  7411             JZ 0x1008:bc38
1008:bc27  83c316           ADD BX,0x16
1008:bc2a  47               INC DI
1008:bc2b  83ff11           CMP DI,0x11
1008:bc2e  7cf2             JL 0x1008:bc22
1008:bc30  16               PUSH SS
1008:bc31  1f               POP DS
1008:bc32  8b7606           MOV SI,word ptr [BP + 0x6]
1008:bc35  eb67             JMP 0x1008:bc9e
LAB_1008_bc38:
1008:bc38  16               PUSH SS
1008:bc39  1f               POP DS
1008:bc3a  c47606           LES SI,[BP + 0x6]
1008:bc3d  6bdf16           IMUL BX,DI,0x16
1008:bc40  03de             ADD BX,SI
1008:bc42  26c78778320100   MOV word ptr ES:[BX + 0x3278],0x1
1008:bc49  8b461c           MOV AX,word ptr [BP + 0x1c]
1008:bc4c  2689877632       MOV word ptr ES:[BX + 0x3276],AX
1008:bc51  8b461a           MOV AX,word ptr [BP + 0x1a]
1008:bc54  2689877a32       MOV word ptr ES:[BX + 0x327a],AX
1008:bc59  8b4618           MOV AX,word ptr [BP + 0x18]
1008:bc5c  2689876632       MOV word ptr ES:[BX + 0x3266],AX
1008:bc61  8b4616           MOV AX,word ptr [BP + 0x16]
1008:bc64  2689876832       MOV word ptr ES:[BX + 0x3268],AX
1008:bc69  8b4614           MOV AX,word ptr [BP + 0x14]
1008:bc6c  2689876a32       MOV word ptr ES:[BX + 0x326a],AX
1008:bc71  8b4612           MOV AX,word ptr [BP + 0x12]
1008:bc74  2689876c32       MOV word ptr ES:[BX + 0x326c],AX
1008:bc79  8b4610           MOV AX,word ptr [BP + 0x10]
1008:bc7c  2689876e32       MOV word ptr ES:[BX + 0x326e],AX
1008:bc81  8b460e           MOV AX,word ptr [BP + 0xe]
1008:bc84  2689877032       MOV word ptr ES:[BX + 0x3270],AX
1008:bc89  8b460c           MOV AX,word ptr [BP + 0xc]
1008:bc8c  2689877232       MOV word ptr ES:[BX + 0x3272],AX
1008:bc91  8b460a           MOV AX,word ptr [BP + 0xa]
1008:bc94  2689877432       MOV word ptr ES:[BX + 0x3274],AX
1008:bc99  c746fe0100       MOV word ptr [BP + -0x2],0x1
LAB_1008_bc9e:
1008:bc9e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:bca1  26ff7430         PUSH word ptr ES:[SI + 0x30]
1008:bca5  26ff7432         PUSH word ptr ES:[SI + 0x32]
1008:bca9  06               PUSH ES
1008:bcaa  56               PUSH SI
1008:bcab  26c41c           LES BX,ES:[SI]
1008:bcae  26ff5f14         CALLF [BX + 0x14]
1008:bcb2  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:bcb5  5e               POP SI
1008:bcb6  5f               POP DI
1008:bcb7  c9               LEAVE
1008:bcb8  ca1800           RETF 0x18

; ==== FUN_1008_bcbc ====
1008:bcbc  c8040000         ENTER 0x4,0x0
1008:bcc0  57               PUSH DI
1008:bcc1  56               PUSH SI
1008:bcc2  c746fc0000       MOV word ptr [BP + -0x4],0x0
1008:bcc7  837e0a00         CMP word ptr [BP + 0xa],0x0
1008:bccb  753f             JNZ 0x1008:bd0c
1008:bccd  8b4606           MOV AX,word ptr [BP + 0x6]
1008:bcd0  8b5608           MOV DX,word ptr [BP + 0x8]
1008:bcd3  056632           ADD AX,0x3266
1008:bcd6  8bd8             MOV BX,AX
1008:bcd8  8eda             MOV DS,DX
1008:bcda  b91100           MOV CX,0x11
LAB_1008_bcdd:
1008:bcdd  b8ffff           MOV AX,0xffff
1008:bce0  8907             MOV word ptr [BX],AX
1008:bce2  894702           MOV word ptr [BX + 0x2],AX
1008:bce5  668b07           MOV EAX,dword ptr [BX]
1008:bce8  6689470c         MOV dword ptr [BX + 0xc],EAX
1008:bcec  66894708         MOV dword ptr [BX + 0x8],EAX
1008:bcf0  66894704         MOV dword ptr [BX + 0x4],EAX
1008:bcf4  6633c0           XOR EAX,EAX
1008:bcf7  894710           MOV word ptr [BX + 0x10],AX
1008:bcfa  66894712         MOV dword ptr [BX + 0x12],EAX
1008:bcfe  83c316           ADD BX,0x16
1008:bd01  49               DEC CX
1008:bd02  75d9             JNZ 0x1008:bcdd
1008:bd04  16               PUSH SS
1008:bd05  1f               POP DS
1008:bd06  bf0100           MOV DI,0x1
1008:bd09  eb54             JMP 0x1008:bd5f
LAB_1008_bd0c:
1008:bd0c  8b4606           MOV AX,word ptr [BP + 0x6]
1008:bd0f  8b5608           MOV DX,word ptr [BP + 0x8]
1008:bd12  057632           ADD AX,0x3276
1008:bd15  8bd8             MOV BX,AX
1008:bd17  8eda             MOV DS,DX
1008:bd19  b91100           MOV CX,0x11
1008:bd1c  8b7efc           MOV DI,word ptr [BP + -0x4]
LAB_1008_bd1f:
1008:bd1f  8b460a           MOV AX,word ptr [BP + 0xa]
1008:bd22  3907             CMP word ptr [BX],AX
1008:bd24  7531             JNZ 0x1008:bd57
1008:bd26  b8ffff           MOV AX,0xffff
1008:bd29  8d77f0           LEA SI,[BX + -0x10]
1008:bd2c  8904             MOV word ptr [SI],AX
1008:bd2e  8d77f2           LEA SI,[BX + -0xe]
1008:bd31  8904             MOV word ptr [SI],AX
1008:bd33  8d77f0           LEA SI,[BX + -0x10]
1008:bd36  668b04           MOV EAX,dword ptr [SI]
1008:bd39  8d77fc           LEA SI,[BX + -0x4]
1008:bd3c  668904           MOV dword ptr [SI],EAX
1008:bd3f  8d77f8           LEA SI,[BX + -0x8]
1008:bd42  668904           MOV dword ptr [SI],EAX
1008:bd45  8d77f4           LEA SI,[BX + -0xc]
1008:bd48  668904           MOV dword ptr [SI],EAX
1008:bd4b  6633c0           XOR EAX,EAX
1008:bd4e  8907             MOV word ptr [BX],AX
1008:bd50  66894702         MOV dword ptr [BX + 0x2],EAX
1008:bd54  bf0100           MOV DI,0x1
LAB_1008_bd57:
1008:bd57  83c316           ADD BX,0x16
1008:bd5a  49               DEC CX
1008:bd5b  75c2             JNZ 0x1008:bd1f
1008:bd5d  16               PUSH SS
1008:bd5e  1f               POP DS
LAB_1008_bd5f:
1008:bd5f  8bf7             MOV SI,DI
1008:bd61  c45e06           LES BX,[BP + 0x6]
1008:bd64  26ff7730         PUSH word ptr ES:[BX + 0x30]
1008:bd68  26ff7732         PUSH word ptr ES:[BX + 0x32]
1008:bd6c  06               PUSH ES
1008:bd6d  53               PUSH BX
1008:bd6e  26c41f           LES BX,ES:[BX]
1008:bd71  26ff5f14         CALLF [BX + 0x14]
1008:bd75  8bc6             MOV AX,SI
1008:bd77  5e               POP SI
1008:bd78  5f               POP DI
1008:bd79  c9               LEAVE
1008:bd7a  ca0600           RETF 0x6

; ==== FUN_1008_bd7e ====
1008:bd7e  c8160000         ENTER 0x16,0x0
1008:bd82  57               PUSH DI
1008:bd83  c47e06           LES DI,[BP + 0x6]
1008:bd86  8b5e0a           MOV BX,word ptr [BP + 0xa]
1008:bd89  c746fe0000       MOV word ptr [BP + -0x2],0x0
1008:bd8e  6bdb16           IMUL BX,BX,0x16
1008:bd91  03df             ADD BX,DI
1008:bd93  268b876632       MOV AX,word ptr ES:[BX + 0x3266]
1008:bd98  8946ea           MOV word ptr [BP + -0x16],AX
1008:bd9b  268b876832       MOV AX,word ptr ES:[BX + 0x3268]
1008:bda0  8946ec           MOV word ptr [BP + -0x14],AX
1008:bda3  268b876a32       MOV AX,word ptr ES:[BX + 0x326a]
1008:bda8  8946ee           MOV word ptr [BP + -0x12],AX
1008:bdab  268b876c32       MOV AX,word ptr ES:[BX + 0x326c]
1008:bdb0  8946f0           MOV word ptr [BP + -0x10],AX
1008:bdb3  268b877232       MOV AX,word ptr ES:[BX + 0x3272]
1008:bdb8  8946f2           MOV word ptr [BP + -0xe],AX
1008:bdbb  268b877432       MOV AX,word ptr ES:[BX + 0x3274]
1008:bdc0  8946f4           MOV word ptr [BP + -0xc],AX
1008:bdc3  268b876e32       MOV AX,word ptr ES:[BX + 0x326e]
1008:bdc8  8946f6           MOV word ptr [BP + -0xa],AX
1008:bdcb  268b877032       MOV AX,word ptr ES:[BX + 0x3270]
1008:bdd0  8946f8           MOV word ptr [BP + -0x8],AX
1008:bdd3  8b46ec           MOV AX,word ptr [BP + -0x14]
1008:bdd6  3946f0           CMP word ptr [BP + -0x10],AX
1008:bdd9  7539             JNZ 0x1008:be14
1008:bddb  8b46f8           MOV AX,word ptr [BP + -0x8]
1008:bdde  3946f4           CMP word ptr [BP + -0xc],AX
1008:bde1  7531             JNZ 0x1008:be14
1008:bde3  8b46ea           MOV AX,word ptr [BP + -0x16]
1008:bde6  3946f6           CMP word ptr [BP + -0xa],AX
1008:bde9  7529             JNZ 0x1008:be14
1008:bdeb  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:bdee  3946ee           CMP word ptr [BP + -0x12],AX
1008:bdf1  7521             JNZ 0x1008:be14
1008:bdf3  8b560e           MOV DX,word ptr [BP + 0xe]
1008:bdf6  3956ea           CMP word ptr [BP + -0x16],DX
1008:bdf9  7d42             JGE 0x1008:be3d
1008:bdfb  3bc2             CMP AX,DX
1008:bdfd  7e3e             JLE 0x1008:be3d
1008:bdff  8b560c           MOV DX,word ptr [BP + 0xc]
1008:be02  3956ec           CMP word ptr [BP + -0x14],DX
1008:be05  7d36             JGE 0x1008:be3d
1008:be07  3956f4           CMP word ptr [BP + -0xc],DX
1008:be0a  7e31             JLE 0x1008:be3d
1008:be0c  c746fe0100       MOV word ptr [BP + -0x2],0x1
1008:be11  eb2a             JMP 0x1008:be3d
LAB_1008_be14:
1008:be14  8d46ea           LEA AX,[BP + -0x16]
1008:be17  16               PUSH SS
1008:be18  50               PUSH AX
1008:be19  666801000400     PUSH 0x40001
1008:be1f  9ab800f012       CALLF 0x12f0:00b8
1008:be24  a3a820           MOV [0x20a8],AX
1008:be27  50               PUSH AX
1008:be28  66ff760c         PUSH dword ptr [BP + 0xc]
1008:be2c  9ad800f012       CALLF 0x12f0:00d8
1008:be31  8946fe           MOV word ptr [BP + -0x2],AX
1008:be34  ff36a820         PUSH word ptr [0x20a8]
1008:be38  9ac400f012       CALLF 0x12f0:00c4
LAB_1008_be3d:
1008:be3d  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:be40  5f               POP DI
1008:be41  c9               LEAVE
1008:be42  ca0a00           RETF 0xa

; ==== ?TEXTPROC@@ZCJIIIJ@Z ====
1008:be5a  55               PUSH BP
1008:be5b  8bec             MOV BP,SP
1008:be5d  8b460c           MOV AX,word ptr [BP + 0xc]
1008:be60  2d0700           SUB AX,0x7
1008:be63  740a             JZ 0x1008:be6f
1008:be65  2d0800           SUB AX,0x8
1008:be68  741e             JZ 0x1008:be88
1008:be6a  2df201           SUB AX,0x1f2
1008:be6d  7535             JNZ 0x1008:bea4
LAB_1008_be6f:
1008:be6f  ff36a020         PUSH word ptr [0x20a0]
1008:be73  9a3401f012       CALLF 0x12f0:0134
1008:be78  ff36a020         PUSH word ptr [0x20a0]
1008:be7c  9a0401f012       CALLF 0x12f0:0104
1008:be81  33c0             XOR AX,AX
1008:be83  99               CWD
1008:be84  c9               LEAVE
1008:be85  ca0a00           RETF 0xa
LAB_1008_be88:
1008:be88  66833ea22000     CMP dword ptr [0x20a2],0x0
1008:be8e  7414             JZ 0x1008:bea4
1008:be90  c41ea220         LES BX,[0x20a2]
1008:be94  26837f3800       CMP word ptr ES:[BX + 0x38],0x0
1008:be99  7409             JZ 0x1008:bea4
1008:be9b  26ff7738         PUSH word ptr ES:[BX + 0x38]
1008:be9f  9a9c01f012       CALLF 0x12f0:019c
LAB_1008_bea4:
1008:bea4  66ff760c         PUSH dword ptr [BP + 0xc]
1008:bea8  66ff7608         PUSH dword ptr [BP + 0x8]
1008:beac  ff7606           PUSH word ptr [BP + 0x6]
1008:beaf  9a8401f012       CALLF 0x12f0:0184
1008:beb4  c9               LEAVE
1008:beb5  ca0a00           RETF 0xa

; ==== ui_CreateTextWindow ====
1008:beb8  c81a0000         ENTER 0x1a,0x0
1008:bebc  56               PUSH SI
1008:bebd  8b7606           MOV SI,word ptr [BP + 0x6]
1008:bec0  c7066c030100     MOV word ptr [0x36c],0x1
1008:bec6  8e4608           MOV ES,word ptr [BP + 0x8]
1008:bec9  26837c3600       CMP word ptr ES:[SI + 0x36],0x0
1008:bece  0f851401         JNZ 0x1008:bfe6
1008:bed2  666800004200     PUSH 0x420000
1008:bed8  68983a           PUSH 0x3a98
1008:bedb  9a1800f012       CALLF 0x12f0:0018
1008:bee0  8e4608           MOV ES,word ptr [BP + 0x8]
1008:bee3  268984dc33       MOV word ptr ES:[SI + 0x33dc],AX
1008:bee8  0bc0             OR AX,AX
1008:beea  750c             JNZ 0x1008:bef8
LAB_1008_beec:
1008:beec  c7066c030000     MOV word ptr [0x36c],0x0
1008:bef2  5e               POP SI
1008:bef3  c9               LEAVE
1008:bef4  ca0400           RETF 0x4
LAB_1008_bef8:
1008:bef8  c746e60020       MOV word ptr [BP + -0x1a],0x2000
1008:befd  c746e85abe       MOV word ptr [BP + -0x18],0xbe5a
1008:bf02  c746ea0810       MOV word ptr [BP + -0x16],0x1008
1008:bf07  33c0             XOR AX,AX
1008:bf09  8946ec           MOV word ptr [BP + -0x14],AX
1008:bf0c  8946ee           MOV word ptr [BP + -0x12],AX
1008:bf0f  8e4608           MOV ES,word ptr [BP + 0x8]
1008:bf12  268b4c18         MOV CX,word ptr ES:[SI + 0x18]
1008:bf16  894ef0           MOV word ptr [BP + -0x10],CX
1008:bf19  33c9             XOR CX,CX
1008:bf1b  894ef2           MOV word ptr [BP + -0xe],CX
1008:bf1e  894ef4           MOV word ptr [BP + -0xc],CX
1008:bf21  50               PUSH AX
1008:bf22  9acc00f012       CALLF 0x12f0:00cc
1008:bf27  8946f6           MOV word ptr [BP + -0xa],AX
1008:bf2a  66c746f800000000 MOV dword ptr [BP + -0x8],0x0
1008:bf32  b87ac8           MOV AX,0xc87a
1008:bf35  b90810           MOV CX,0x1008
1008:bf38  8946fc           MOV word ptr [BP + -0x4],AX
1008:bf3b  894efe           MOV word ptr [BP + -0x2],CX
1008:bf3e  833ea62000       CMP word ptr [0x20a6],0x0
1008:bf43  750e             JNZ 0x1008:bf53
1008:bf45  8d46e6           LEA AX,[BP + -0x1a]
1008:bf48  16               PUSH SS
1008:bf49  50               PUSH AX
1008:bf4a  9a3001f012       CALLF 0x12f0:0130
1008:bf4f  0bc0             OR AX,AX
1008:bf51  7499             JZ 0x1008:beec
LAB_1008_bf53:
1008:bf53  c706a6200100     MOV word ptr [0x20a6],0x1
1008:bf59  8e4608           MOV ES,word ptr [BP + 0x8]
1008:bf5c  26837c3600       CMP word ptr ES:[SI + 0x36],0x0
1008:bf61  0f858100         JNZ 0x1008:bfe6
1008:bf65  680810           PUSH 0x1008
1008:bf68  687ac8           PUSH -0x3786
1008:bf6b  680810           PUSH 0x1008
1008:bf6e  6884c8           PUSH -0x377c
1008:bf71  66680000c450     PUSH 0x50c40000
1008:bf77  666a32           PUSH 0x32
1008:bf7a  66689600f401     PUSH 0x1f40096
1008:bf80  26ff7414         PUSH word ptr ES:[SI + 0x14]
1008:bf84  68f401           PUSH 0x1f4
1008:bf87  26ff7418         PUSH word ptr ES:[SI + 0x18]
1008:bf8b  666a00           PUSH 0x0
1008:bf8e  9a2001f012       CALLF 0x12f0:0120
1008:bf93  8e4608           MOV ES,word ptr [BP + 0x8]
1008:bf96  26894436         MOV word ptr ES:[SI + 0x36],AX
1008:bf9a  680810           PUSH 0x1008
1008:bf9d  6890c8           PUSH -0x3770
1008:bfa0  666a00           PUSH 0x0
1008:bfa3  666804083450     PUSH 0x50340804
1008:bfa9  666a00           PUSH 0x0
1008:bfac  66688c00e001     PUSH 0x1e0008c
1008:bfb2  50               PUSH AX
1008:bfb3  68f301           PUSH 0x1f3
1008:bfb6  26ff7418         PUSH word ptr ES:[SI + 0x18]
1008:bfba  666a00           PUSH 0x0
1008:bfbd  9a2001f012       CALLF 0x12f0:0120
1008:bfc2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:bfc5  26894438         MOV word ptr ES:[SI + 0x38],AX
1008:bfc9  26ff7436         PUSH word ptr ES:[SI + 0x36]
1008:bfcd  9a9c01f012       CALLF 0x12f0:019c
1008:bfd2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:bfd5  26c784e2330000   MOV word ptr ES:[SI + 0x33e2],0x0
1008:bfdc  06               PUSH ES
1008:bfdd  56               PUSH SI
1008:bfde  26c41c           LES BX,ES:[SI]
1008:bfe1  26ff9f9800       CALLF [BX + 0x98]
LAB_1008_bfe6:
1008:bfe6  5e               POP SI
1008:bfe7  c9               LEAVE
1008:bfe8  ca0400           RETF 0x4

; ==== FUN_1008_bfec ====
1008:bfec  55               PUSH BP
1008:bfed  8bec             MOV BP,SP
1008:bfef  56               PUSH SI
1008:bff0  c47606           LES SI,[BP + 0x6]
1008:bff3  268b4c38         MOV CX,word ptr ES:[SI + 0x38]
1008:bff7  0bc9             OR CX,CX
1008:bff9  7409             JZ 0x1008:c004
1008:bffb  51               PUSH CX
1008:bffc  9a2c01f012       CALLF 0x12f0:012c
1008:c001  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_c004:
1008:c004  26c744380000     MOV word ptr ES:[SI + 0x38],0x0
1008:c00a  26837c3600       CMP word ptr ES:[SI + 0x36],0x0
1008:c00f  740f             JZ 0x1008:c020
1008:c011  8e4608           MOV ES,word ptr [BP + 0x8]
1008:c014  26ff7436         PUSH word ptr ES:[SI + 0x36]
1008:c018  9a2c01f012       CALLF 0x12f0:012c
1008:c01d  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_c020:
1008:c020  26c744360000     MOV word ptr ES:[SI + 0x36],0x0
1008:c026  2683bcdc3300     CMP word ptr ES:[SI + 0x33dc],0x0
1008:c02c  7410             JZ 0x1008:c03e
1008:c02e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:c031  26ffb4dc33       PUSH word ptr ES:[SI + 0x33dc]
1008:c036  9a2000f012       CALLF 0x12f0:0020
1008:c03b  8e4608           MOV ES,word ptr [BP + 0x8]
LAB_1008_c03e:
1008:c03e  33c0             XOR AX,AX
1008:c040  268984dc33       MOV word ptr ES:[SI + 0x33dc],AX
1008:c045  268984e233       MOV word ptr ES:[SI + 0x33e2],AX
1008:c04a  a36c03           MOV [0x36c],AX
1008:c04d  5e               POP SI
1008:c04e  c9               LEAVE
1008:c04f  ca0400           RETF 0x4

; ==== ui_SetText ====
1008:c052  c8040000         ENTER 0x4,0x0
1008:c056  57               PUSH DI
1008:c057  56               PUSH SI
1008:c058  c47606           LES SI,[BP + 0x6]
1008:c05b  26837c3600       CMP word ptr ES:[SI + 0x36],0x0
1008:c060  7508             JNZ 0x1008:c06a
LAB_1008_c062:
1008:c062  33c0             XOR AX,AX
1008:c064  5e               POP SI
1008:c065  5f               POP DI
1008:c066  c9               LEAVE
1008:c067  ca0800           RETF 0x8
LAB_1008_c06a:
1008:c06a  2683bcdc3300     CMP word ptr ES:[SI + 0x33dc],0x0
1008:c070  74f0             JZ 0x1008:c062
1008:c072  66837e0a00       CMP dword ptr [BP + 0xa],0x0
1008:c077  74e9             JZ 0x1008:c062
1008:c079  26ffb4dc33       PUSH word ptr ES:[SI + 0x33dc]
1008:c07e  9a2400f012       CALLF 0x12f0:0024
1008:c083  8e4608           MOV ES,word ptr [BP + 0x8]
1008:c086  268984de33       MOV word ptr ES:[SI + 0x33de],AX
1008:c08b  268994e033       MOV word ptr ES:[SI + 0x33e0],DX
1008:c090  8bc2             MOV AX,DX
1008:c092  260b84de33       OR AX,word ptr ES:[SI + 0x33de]
1008:c097  74c9             JZ 0x1008:c062
1008:c099  8e4608           MOV ES,word ptr [BP + 0x8]
1008:c09c  06               PUSH ES
1008:c09d  c47e0a           LES DI,[BP + 0xa]
1008:c0a0  b9ffff           MOV CX,0xffff
1008:c0a3  33c0             XOR AX,AX
1008:c0a5  f2ae             SCASB.REPNE ES:DI
1008:c0a7  f7d1             NOT CX
1008:c0a9  49               DEC CX
1008:c0aa  07               POP ES
1008:c0ab  26038ce233       ADD CX,word ptr ES:[SI + 0x33e2]
1008:c0b0  81f9983a         CMP CX,0x3a98
1008:c0b4  73ac             JNC 0x1008:c062
1008:c0b6  c45e06           LES BX,[BP + 0x6]
1008:c0b9  66268b87de33     MOV EAX,dword ptr ES:[BX + 0x33de]
1008:c0bf  268b97e033       MOV DX,word ptr ES:[BX + 0x33e0]
1008:c0c4  668946fc         MOV dword ptr [BP + -0x4],EAX
1008:c0c8  8bf0             MOV SI,AX
1008:c0ca  1e               PUSH DS
1008:c0cb  8eda             MOV DS,DX
1008:c0cd  c47e0a           LES DI,[BP + 0xa]
1008:c0d0  b9ffff           MOV CX,0xffff
1008:c0d3  33c0             XOR AX,AX
1008:c0d5  f2ae             SCASB.REPNE ES:DI
1008:c0d7  f7d1             NOT CX
1008:c0d9  2bf9             SUB DI,CX
1008:c0db  8bd9             MOV BX,CX
1008:c0dd  87fe             XCHG SI,DI
1008:c0df  52               PUSH DX
1008:c0e0  06               PUSH ES
1008:c0e1  1f               POP DS
1008:c0e2  07               POP ES
1008:c0e3  b9ffff           MOV CX,0xffff
1008:c0e6  f2ae             SCASB.REPNE ES:DI
1008:c0e8  4f               DEC DI
1008:c0e9  8bcb             MOV CX,BX
1008:c0eb  d1e9             SHR CX,0x1
1008:c0ed  f3a5             MOVSW.REP ES:DI,SI
1008:c0ef  13c9             ADC CX,CX
1008:c0f1  f3a4             MOVSB.REP ES:DI,SI
1008:c0f3  1f               POP DS
1008:c0f4  c47e0a           LES DI,[BP + 0xa]
1008:c0f7  b9ffff           MOV CX,0xffff
1008:c0fa  f2ae             SCASB.REPNE ES:DI
1008:c0fc  f7d1             NOT CX
1008:c0fe  49               DEC CX
1008:c0ff  c45e06           LES BX,[BP + 0x6]
1008:c102  26018fe233       ADD word ptr ES:[BX + 0x33e2],CX
1008:c107  268b87e233       MOV AX,word ptr ES:[BX + 0x33e2]
1008:c10c  0146fc           ADD word ptr [BP + -0x4],AX
1008:c10f  be96c8           MOV SI,0xc896
1008:c112  b80810           MOV AX,0x1008
1008:c115  8bfe             MOV DI,SI
1008:c117  8ec0             MOV ES,AX
1008:c119  1e               PUSH DS
1008:c11a  c576fc           LDS SI,[BP + -0x4]
1008:c11d  b9ffff           MOV CX,0xffff
1008:c120  33c0             XOR AX,AX
1008:c122  f2ae             SCASB.REPNE ES:DI
1008:c124  f7d1             NOT CX
1008:c126  2bf9             SUB DI,CX
1008:c128  8bd9             MOV BX,CX
1008:c12a  87fe             XCHG SI,DI
1008:c12c  1e               PUSH DS
1008:c12d  06               PUSH ES
1008:c12e  1f               POP DS
1008:c12f  07               POP ES
1008:c130  b9ffff           MOV CX,0xffff
1008:c133  f2ae             SCASB.REPNE ES:DI
1008:c135  4f               DEC DI
1008:c136  8bcb             MOV CX,BX
1008:c138  d1e9             SHR CX,0x1
1008:c13a  f3a5             MOVSW.REP ES:DI,SI
1008:c13c  13c9             ADC CX,CX
1008:c13e  f3a4             MOVSB.REP ES:DI,SI
1008:c140  1f               POP DS
1008:c141  c45e06           LES BX,[BP + 0x6]
1008:c144  268387e23302     ADD word ptr ES:[BX + 0x33e2],0x2
1008:c14a  c45efc           LES BX,[BP + -0x4]
1008:c14d  26884702         MOV byte ptr ES:[BX + 0x2],AL
1008:c151  c45e06           LES BX,[BP + 0x6]
1008:c154  26ff7738         PUSH word ptr ES:[BX + 0x38]
1008:c158  6626ffb7de33     PUSH dword ptr ES:[BX + 0x33de]
1008:c15e  9a1401f012       CALLF 0x12f0:0114
1008:c163  c45e06           LES BX,[BP + 0x6]
1008:c166  26ffb7dc33       PUSH word ptr ES:[BX + 0x33dc]
1008:c16b  9a2800f012       CALLF 0x12f0:0028
1008:c170  c45e06           LES BX,[BP + 0x6]
1008:c173  26ff7738         PUSH word ptr ES:[BX + 0x38]
1008:c177  9a9c01f012       CALLF 0x12f0:019c
1008:c17c  b80100           MOV AX,0x1
1008:c17f  5e               POP SI
1008:c180  5f               POP DI
1008:c181  c9               LEAVE
1008:c182  ca0800           RETF 0x8

; ==== FUN_1008_c186 ====
1008:c186  55               PUSH BP
1008:c187  8bec             MOV BP,SP
1008:c189  56               PUSH SI
1008:c18a  c47606           LES SI,[BP + 0x6]
1008:c18d  26837c3600       CMP word ptr ES:[SI + 0x36],0x0
1008:c192  7508             JNZ 0x1008:c19c
LAB_1008_c194:
1008:c194  33c0             XOR AX,AX
1008:c196  5e               POP SI
1008:c197  c9               LEAVE
1008:c198  ca0400           RETF 0x4
LAB_1008_c19c:
1008:c19c  2683bcdc3300     CMP word ptr ES:[SI + 0x33dc],0x0
1008:c1a2  74f0             JZ 0x1008:c194
1008:c1a4  26ffb4dc33       PUSH word ptr ES:[SI + 0x33dc]
1008:c1a9  9a2400f012       CALLF 0x12f0:0024
1008:c1ae  8e4608           MOV ES,word ptr [BP + 0x8]
1008:c1b1  268984de33       MOV word ptr ES:[SI + 0x33de],AX
1008:c1b6  268994e033       MOV word ptr ES:[SI + 0x33e0],DX
1008:c1bb  8bc2             MOV AX,DX
1008:c1bd  260b84de33       OR AX,word ptr ES:[SI + 0x33de]
1008:c1c2  74d0             JZ 0x1008:c194
1008:c1c4  8e4608           MOV ES,word ptr [BP + 0x8]
1008:c1c7  26c49cde33       LES BX,ES:[SI + 0x33de]
1008:c1cc  26c60700         MOV byte ptr ES:[BX],0x0
1008:c1d0  8e4608           MOV ES,word ptr [BP + 0x8]
1008:c1d3  26c784e2330000   MOV word ptr ES:[SI + 0x33e2],0x0
1008:c1da  26ff7438         PUSH word ptr ES:[SI + 0x38]
1008:c1de  680810           PUSH 0x1008
1008:c1e1  689ac8           PUSH -0x3766
1008:c1e4  9a1401f012       CALLF 0x12f0:0114
1008:c1e9  8e4608           MOV ES,word ptr [BP + 0x8]
1008:c1ec  26ffb4dc33       PUSH word ptr ES:[SI + 0x33dc]
1008:c1f1  9a2800f012       CALLF 0x12f0:0028
1008:c1f6  b80100           MOV AX,0x1
1008:c1f9  5e               POP SI
1008:c1fa  c9               LEAVE
1008:c1fb  ca0400           RETF 0x4

; ==== game_UpdateDebugTitle ====
1008:c1fe  c8040000         ENTER 0x4,0x0
1008:c202  57               PUSH DI
1008:c203  56               PUSH SI
1008:c204  6a00             PUSH 0x0
1008:c206  c45e06           LES BX,[BP + 0x6]
1008:c209  06               PUSH ES
1008:c20a  53               PUSH BX
1008:c20b  26c41f           LES BX,ES:[BX]
1008:c20e  26ff5f1c         CALLF [BX + 0x1c]
1008:c212  833e720200       CMP word ptr [0x272],0x0
1008:c217  0f84b100         JZ 0x1008:c2cc
1008:c21b  c45e06           LES BX,[BP + 0x6]
1008:c21e  26c45f04         LES BX,ES:[BX + 0x4]
1008:c222  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:c227  9a9ae81010       CALLF 0x1010:e89a
1008:c22c  8946fc           MOV word ptr [BP + -0x4],AX
1008:c22f  8956fe           MOV word ptr [BP + -0x2],DX
1008:c232  833e6c0300       CMP word ptr [0x36c],0x0
1008:c237  741e             JZ 0x1008:c257
1008:c239  be6e03           MOV SI,0x36e
1008:c23c  c47efc           LES DI,[BP + -0x4]
1008:c23f  b9ffff           MOV CX,0xffff
1008:c242  33c0             XOR AX,AX
1008:c244  f2ae             SCASB.REPNE ES:DI
1008:c246  f7d1             NOT CX
1008:c248  2bf9             SUB DI,CX
1008:c24a  f3a6             CMPSB.REPE ES:DI,SI
1008:c24c  7405             JZ 0x1008:c253
1008:c24e  1bc0             SBB AX,AX
1008:c250  1dffff           SBB AX,0xffff
LAB_1008_c253:
1008:c253  0bc0             OR AX,AX
1008:c255  7475             JZ 0x1008:c2cc
LAB_1008_c257:
1008:c257  be6e03           MOV SI,0x36e
1008:c25a  1e               PUSH DS
1008:c25b  c47efc           LES DI,[BP + -0x4]
1008:c25e  b9ffff           MOV CX,0xffff
1008:c261  33c0             XOR AX,AX
1008:c263  f2ae             SCASB.REPNE ES:DI
1008:c265  f7d1             NOT CX
1008:c267  2bf9             SUB DI,CX
1008:c269  87fe             XCHG SI,DI
1008:c26b  1e               PUSH DS
1008:c26c  06               PUSH ES
1008:c26d  1f               POP DS
1008:c26e  07               POP ES
1008:c26f  d1e9             SHR CX,0x1
1008:c271  f3a5             MOVSW.REP ES:DI,SI
1008:c273  13c9             ADC CX,CX
1008:c275  f3a4             MOVSB.REP ES:DI,SI
1008:c277  1f               POP DS
1008:c278  c45e06           LES BX,[BP + 0x6]
1008:c27b  06               PUSH ES
1008:c27c  53               PUSH BX
1008:c27d  26c41f           LES BX,ES:[BX]
1008:c280  8bf3             MOV SI,BX
1008:c282  8cc7             MOV DI,ES
1008:c284  26ff9f8c00       CALLF [BX + 0x8c]
1008:c289  66ff7606         PUSH dword ptr [BP + 0x6]
1008:c28d  8ec7             MOV ES,DI
1008:c28f  26ff9c8800       CALLF [SI + 0x88]
1008:c294  66ff7606         PUSH dword ptr [BP + 0x6]
1008:c298  8ec7             MOV ES,DI
1008:c29a  26ff9c9800       CALLF [SI + 0x98]
1008:c29f  66ff76fc         PUSH dword ptr [BP + -0x4]
1008:c2a3  66ff7606         PUSH dword ptr [BP + 0x6]
1008:c2a7  8ec7             MOV ES,DI
1008:c2a9  26ff9c9400       CALLF [SI + 0x94]
1008:c2ae  c45e06           LES BX,[BP + 0x6]
1008:c2b1  26c45f04         LES BX,ES:[BX + 0x4]
1008:c2b5  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:c2ba  9ab0e81010       CALLF 0x1010:e8b0
1008:c2bf  52               PUSH DX
1008:c2c0  50               PUSH AX
1008:c2c1  66ff7606         PUSH dword ptr [BP + 0x6]
1008:c2c5  8ec7             MOV ES,DI
1008:c2c7  26ff9c9400       CALLF [SI + 0x94]
LAB_1008_c2cc:
1008:c2cc  b80100           MOV AX,0x1
1008:c2cf  5e               POP SI
1008:c2d0  5f               POP DI
1008:c2d1  c9               LEAVE
1008:c2d2  ca0400           RETF 0x4

; ==== FUN_1008_c2d6 ====
1008:c2d6  c8040000         ENTER 0x4,0x0
1008:c2da  57               PUSH DI
1008:c2db  56               PUSH SI
1008:c2dc  c45e06           LES BX,[BP + 0x6]
1008:c2df  26c78794040100   MOV word ptr ES:[BX + 0x494],0x1
1008:c2e6  26c45f04         LES BX,ES:[BX + 0x4]
1008:c2ea  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:c2ef  9a9ae81010       CALLF 0x1010:e89a
1008:c2f4  8946fc           MOV word ptr [BP + -0x4],AX
1008:c2f7  8956fe           MOV word ptr [BP + -0x2],DX
1008:c2fa  0bd0             OR DX,AX
1008:c2fc  7429             JZ 0x1008:c327
1008:c2fe  c45efc           LES BX,[BP + -0x4]
1008:c301  26803f00         CMP byte ptr ES:[BX],0x0
1008:c305  7420             JZ 0x1008:c327
1008:c307  be6e03           MOV SI,0x36e
1008:c30a  1e               PUSH DS
1008:c30b  8bf8             MOV DI,AX
1008:c30d  b9ffff           MOV CX,0xffff
1008:c310  33c0             XOR AX,AX
1008:c312  f2ae             SCASB.REPNE ES:DI
1008:c314  f7d1             NOT CX
1008:c316  2bf9             SUB DI,CX
1008:c318  87fe             XCHG SI,DI
1008:c31a  1e               PUSH DS
1008:c31b  06               PUSH ES
1008:c31c  1f               POP DS
1008:c31d  07               POP ES
1008:c31e  d1e9             SHR CX,0x1
1008:c320  f3a5             MOVSW.REP ES:DI,SI
1008:c322  13c9             ADC CX,CX
1008:c324  f3a4             MOVSB.REP ES:DI,SI
1008:c326  1f               POP DS
LAB_1008_c327:
1008:c327  c45e06           LES BX,[BP + 0x6]
1008:c32a  26c45f04         LES BX,ES:[BX + 0x4]
1008:c32e  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:c333  9ac6e81010       CALLF 0x1010:e8c6
1008:c338  8946fc           MOV word ptr [BP + -0x4],AX
1008:c33b  8956fe           MOV word ptr [BP + -0x2],DX
1008:c33e  0bd0             OR DX,AX
1008:c340  7429             JZ 0x1008:c36b
1008:c342  c45efc           LES BX,[BP + -0x4]
1008:c345  26803f00         CMP byte ptr ES:[BX],0x0
1008:c349  7420             JZ 0x1008:c36b
1008:c34b  bebe03           MOV SI,0x3be
1008:c34e  1e               PUSH DS
1008:c34f  8bf8             MOV DI,AX
1008:c351  b9ffff           MOV CX,0xffff
1008:c354  33c0             XOR AX,AX
1008:c356  f2ae             SCASB.REPNE ES:DI
1008:c358  f7d1             NOT CX
1008:c35a  2bf9             SUB DI,CX
1008:c35c  87fe             XCHG SI,DI
1008:c35e  1e               PUSH DS
1008:c35f  06               PUSH ES
1008:c360  1f               POP DS
1008:c361  07               POP ES
1008:c362  d1e9             SHR CX,0x1
1008:c364  f3a5             MOVSW.REP ES:DI,SI
1008:c366  13c9             ADC CX,CX
1008:c368  f3a4             MOVSB.REP ES:DI,SI
1008:c36a  1f               POP DS
LAB_1008_c36b:
1008:c36b  1e               PUSH DS
1008:c36c  68be03           PUSH 0x3be
1008:c36f  680810           PUSH 0x1008
1008:c372  685ac5           PUSH -0x3aa6
1008:c375  9a52120010       CALLF 0x1000:1252
1008:c37a  83c408           ADD SP,0x8
1008:c37d  0bc0             OR AX,AX
1008:c37f  7549             JNZ 0x1008:c3ca
1008:c381  8e4608           MOV ES,word ptr [BP + 0x8]
1008:c384  8b5e06           MOV BX,word ptr [BP + 0x6]
1008:c387  26394752         CMP word ptr ES:[BX + 0x52],AX
1008:c38b  7433             JZ 0x1008:c3c0
1008:c38d  26c45f04         LES BX,ES:[BX + 0x4]
1008:c391  6626ff771c       PUSH dword ptr ES:[BX + 0x1c]
1008:c396  9ac88a1010       CALLF 0x1010:8ac8
1008:c39b  c45e06           LES BX,[BP + 0x6]
1008:c39e  6626ff7704       PUSH dword ptr ES:[BX + 0x4]
1008:c3a3  9a145e0810       CALLF 0x1008:5e14
1008:c3a8  c45e06           LES BX,[BP + 0x6]
1008:c3ab  26ff7714         PUSH word ptr ES:[BX + 0x14]
1008:c3af  666800000104     PUSH 0x4010000
1008:c3b5  666a00           PUSH 0x0
1008:c3b8  9a9001f012       CALLF 0x12f0:0190
1008:c3bd  eb33             JMP 0x1008:c3f2
LAB_1008_c3c0:
1008:c3c0  26894716         MOV word ptr ES:[BX + 0x16],AX
1008:c3c4  26c747520100     MOV word ptr ES:[BX + 0x52],0x1
LAB_1008_c3ca:
1008:c3ca  6a00             PUSH 0x0
1008:c3cc  c45e06           LES BX,[BP + 0x6]
1008:c3cf  06               PUSH ES
1008:c3d0  53               PUSH BX
1008:c3d1  26c41f           LES BX,ES:[BX]
1008:c3d4  8bf3             MOV SI,BX
1008:c3d6  8cc7             MOV DI,ES
1008:c3d8  26ff5f1c         CALLF [BX + 0x1c]
1008:c3dc  66ff7606         PUSH dword ptr [BP + 0x6]
1008:c3e0  8ec7             MOV ES,DI
1008:c3e2  26ff9c9000       CALLF [SI + 0x90]
1008:c3e7  66ff7606         PUSH dword ptr [BP + 0x6]
1008:c3eb  8ec7             MOV ES,DI
1008:c3ed  26ff9c8400       CALLF [SI + 0x84]
LAB_1008_c3f2:
1008:c3f2  b80100           MOV AX,0x1
1008:c3f5  5e               POP SI
1008:c3f6  5f               POP DI
1008:c3f7  c9               LEAVE
1008:c3f8  ca0400           RETF 0x4

; ==== FUN_1008_c3fc ====
1008:c3fc  55               PUSH BP
1008:c3fd  8bec             MOV BP,SP
1008:c3ff  56               PUSH SI
1008:c400  8b7606           MOV SI,word ptr [BP + 0x6]
1008:c403  ff7608           PUSH word ptr [BP + 0x8]
1008:c406  56               PUSH SI
1008:c407  9aa26c0810       CALLF 0x1008:6ca2
1008:c40c  f6460a01         TEST byte ptr [BP + 0xa],0x1
1008:c410  740c             JZ 0x1008:c41e
1008:c412  ff7608           PUSH word ptr [BP + 0x8]
1008:c415  56               PUSH SI
1008:c416  9aa4830010       CALLF 0x1000:83a4
1008:c41b  83c404           ADD SP,0x4
LAB_1008_c41e:
1008:c41e  8bc6             MOV AX,SI
1008:c420  8b5608           MOV DX,word ptr [BP + 0x8]
1008:c423  5e               POP SI
1008:c424  c9               LEAVE
1008:c425  ca0600           RETF 0x6

; ==== app_ParseSettingsStream ====
1008:c9c8  c8040000         ENTER 0x4,0x0
1008:c9cc  57               PUSH DI
1008:c9cd  56               PUSH SI
1008:c9ce  8b7606           MOV SI,word ptr [BP + 0x6]
1008:c9d1  6a01             PUSH 0x1
1008:c9d3  ff7608           PUSH word ptr [BP + 0x8]
1008:c9d6  56               PUSH SI
1008:c9d7  9aca240010       CALLF 0x1000:24ca
1008:c9dc  8e4608           MOV ES,word ptr [BP + 0x8]
1008:c9df  26c78486010100   MOV word ptr ES:[SI + 0x186],0x1
1008:c9e6  26c744280000     MOV word ptr ES:[SI + 0x28],0x0
1008:c9ec  662bc0           SUB EAX,EAX
1008:c9ef  662689442a       MOV dword ptr ES:[SI + 0x2a],EAX
1008:c9f4  662689442e       MOV dword ptr ES:[SI + 0x2e],EAX
1008:c9f9  6626894432       MOV dword ptr ES:[SI + 0x32],EAX
1008:c9fe  26c744360100     MOV word ptr ES:[SI + 0x36],0x1
1008:ca04  2688445d         MOV byte ptr ES:[SI + 0x5d],AL
1008:ca08  26c6445c01       MOV byte ptr ES:[SI + 0x5c],0x1
1008:ca0d  2688847e01       MOV byte ptr ES:[SI + 0x17e],AL
1008:ca12  668b4612         MOV EAX,dword ptr [BP + 0x12]
1008:ca16  662689844c01     MOV dword ptr ES:[SI + 0x14c],EAX
1008:ca1c  668b460e         MOV EAX,dword ptr [BP + 0xe]
1008:ca20  662689845001     MOV dword ptr ES:[SI + 0x150],EAX
1008:ca26  668b460a         MOV EAX,dword ptr [BP + 0xa]
1008:ca2a  662689845401     MOV dword ptr ES:[SI + 0x154],EAX
1008:ca30  26c78480010000   MOV word ptr ES:[SI + 0x180],0x0
1008:ca37  26c684840102     MOV byte ptr ES:[SI + 0x184],0x2
1008:ca3d  6a08             PUSH 0x8
1008:ca3f  9a76830010       CALLF 0x1000:8376
1008:ca44  83c402           ADD SP,0x2
1008:ca47  8bf8             MOV DI,AX
1008:ca49  8956fe           MOV word ptr [BP + -0x2],DX
1008:ca4c  0bd0             OR DX,AX
1008:ca4e  742c             JZ 0x1008:ca7c
1008:ca50  8e46fe           MOV ES,word ptr [BP + -0x2]
1008:ca53  26c705122d       MOV word ptr ES:[DI],0x2d12
1008:ca58  26c745021010     MOV word ptr ES:[DI + 0x2],0x1010
1008:ca5e  26c705162d       MOV word ptr ES:[DI],0x2d16
1008:ca63  26c745021010     MOV word ptr ES:[DI + 0x2],0x1010
1008:ca69  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ca6c  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:ca6f  2689bc5801       MOV word ptr ES:[SI + 0x158],DI
1008:ca74  2689845a01       MOV word ptr ES:[SI + 0x15a],AX
1008:ca79  eb0e             JMP 0x1008:ca89
LAB_1008_ca7c:
1008:ca7c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ca7f  6626c784580100000000 MOV dword ptr ES:[SI + 0x158],0x0
LAB_1008_ca89:
1008:ca89  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ca8c  662683bc580100   CMP dword ptr ES:[SI + 0x158],0x0
1008:ca93  0f84a400         JZ 0x1008:cb3b
1008:ca97  8cc0             MOV AX,ES
1008:ca99  26c49c5801       LES BX,ES:[SI + 0x158]
1008:ca9e  26897704         MOV word ptr ES:[BX + 0x4],SI
1008:caa2  26894706         MOV word ptr ES:[BX + 0x6],AX
1008:caa6  8ec0             MOV ES,AX
1008:caa8  6626ffb45801     PUSH dword ptr ES:[SI + 0x158]
1008:caae  681010           PUSH 0x1010
1008:cab1  68d6b8           PUSH -0x472a
1008:cab4  26c49c4c01       LES BX,ES:[SI + 0x14c]
1008:cab9  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cabe  9a3c0f1810       CALLF 0x1018:0f3c
1008:cac3  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cac6  6626ffb45801     PUSH dword ptr ES:[SI + 0x158]
1008:cacc  681010           PUSH 0x1010
1008:cacf  68eeb8           PUSH -0x4712
1008:cad2  26c49c4c01       LES BX,ES:[SI + 0x14c]
1008:cad7  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cadc  9a880f1810       CALLF 0x1018:0f88
1008:cae1  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cae4  6626ffb45801     PUSH dword ptr ES:[SI + 0x158]
1008:caea  681010           PUSH 0x1010
1008:caed  6828b9           PUSH -0x46d8
1008:caf0  26c49c4c01       LES BX,ES:[SI + 0x14c]
1008:caf5  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cafa  9ad40f1810       CALLF 0x1018:0fd4
1008:caff  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cb02  6626ffb45801     PUSH dword ptr ES:[SI + 0x158]
1008:cb08  681010           PUSH 0x1010
1008:cb0b  6896b9           PUSH -0x466a
1008:cb0e  26c49c4c01       LES BX,ES:[SI + 0x14c]
1008:cb13  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cb18  9a20101810       CALLF 0x1018:1020
1008:cb1d  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cb20  6626ffb45801     PUSH dword ptr ES:[SI + 0x158]
1008:cb26  681010           PUSH 0x1010
1008:cb29  68e6b9           PUSH -0x461a
1008:cb2c  26c49c4c01       LES BX,ES:[SI + 0x14c]
1008:cb31  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cb36  9a6c101810       CALLF 0x1018:106c
LAB_1008_cb3b:
1008:cb3b  8d446c           LEA AX,[SI + 0x6c]
1008:cb3e  8b4e08           MOV CX,word ptr [BP + 0x8]
1008:cb41  8bd8             MOV BX,AX
1008:cb43  8ed9             MOV DS,CX
1008:cb45  b91000           MOV CX,0x10
LAB_1008_cb48:
1008:cb48  66c70702000100   MOV dword ptr [BX],0x10002
1008:cb4f  c747040000       MOV word ptr [BX + 0x4],0x0
1008:cb54  662bc0           SUB EAX,EAX
1008:cb57  66894706         MOV dword ptr [BX + 0x6],EAX
1008:cb5b  6689470a         MOV dword ptr [BX + 0xa],EAX
1008:cb5f  83c30e           ADD BX,0xe
1008:cb62  49               DEC CX
1008:cb63  75e3             JNZ 0x1008:cb48
1008:cb65  16               PUSH SS
1008:cb66  1f               POP DS
1008:cb67  8b7606           MOV SI,word ptr [BP + 0x6]
1008:cb6a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cb6d  b90f00           MOV CX,0xf
1008:cb70  8d7c38           LEA DI,[SI + 0x38]
1008:cb73  f3ab             STOSW.REP ES:DI
1008:cb75  8bc6             MOV AX,SI
1008:cb77  8cc2             MOV DX,ES
1008:cb79  5e               POP SI
1008:cb7a  5f               POP DI
1008:cb7b  c9               LEAVE
1008:cb7c  ca1000           RETF 0x10

; ==== app_CloseLogStream ====
1008:cb80  c8080000         ENTER 0x8,0x0
1008:cb84  57               PUSH DI
1008:cb85  56               PUSH SI
1008:cb86  c47606           LES SI,[BP + 0x6]
1008:cb89  662683bc580100   CMP dword ptr ES:[SI + 0x158],0x0
1008:cb90  7422             JZ 0x1008:cbb4
1008:cb92  268b845801       MOV AX,word ptr ES:[SI + 0x158]
1008:cb97  268b945a01       MOV DX,word ptr ES:[SI + 0x15a]
1008:cb9c  8bf8             MOV DI,AX
1008:cb9e  8956fe           MOV word ptr [BP + -0x2],DX
1008:cba1  0bd0             OR DX,AX
1008:cba3  740f             JZ 0x1008:cbb4
1008:cba5  6a01             PUSH 0x1
1008:cba7  8b46fe           MOV AX,word ptr [BP + -0x2]
1008:cbaa  50               PUSH AX
1008:cbab  57               PUSH DI
1008:cbac  8ec0             MOV ES,AX
1008:cbae  26c41d           LES BX,ES:[DI]
1008:cbb1  26ff1f           CALLF [BX]
LAB_1008_cbb4:
1008:cbb4  8bc6             MOV AX,SI
1008:cbb6  8b5608           MOV DX,word ptr [BP + 0x8]
1008:cbb9  050600           ADD AX,0x6
1008:cbbc  52               PUSH DX
1008:cbbd  50               PUSH AX
1008:cbbe  8946f8           MOV word ptr [BP + -0x8],AX
1008:cbc1  8956fa           MOV word ptr [BP + -0x6],DX
1008:cbc4  9a52270010       CALLF 0x1000:2752
1008:cbc9  66ff76f8         PUSH dword ptr [BP + -0x8]
1008:cbcd  9a22150010       CALLF 0x1000:1522
1008:cbd2  5e               POP SI
1008:cbd3  5f               POP DI
1008:cbd4  c9               LEAVE
1008:cbd5  ca0400           RETF 0x4

; ==== RegisterVepBuiltins ====
1008:cbd8  55               PUSH BP
1008:cbd9  8bec             MOV BP,SP
1008:cbdb  57               PUSH DI
1008:cbdc  56               PUSH SI
1008:cbdd  8b7e06           MOV DI,word ptr [BP + 0x6]
1008:cbe0  33f6             XOR SI,SI
1008:cbe2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cbe5  662683bd580100   CMP dword ptr ES:[DI + 0x158],0x0
1008:cbec  0f849c03         JZ 0x1008:cf8c
1008:cbf0  be0100           MOV SI,0x1
1008:cbf3  681010           PUSH 0x1010
1008:cbf6  68a626           PUSH 0x26a6
1008:cbf9  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:cbff  681010           PUSH 0x1010
1008:cc02  683aba           PUSH -0x45c6
1008:cc05  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:cc0a  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cc0f  9ab8101810       CALLF 0x1018:10b8
1008:cc14  0bc0             OR AX,AX
1008:cc16  7502             JNZ 0x1008:cc1a
1008:cc18  33f6             XOR SI,SI
LAB_1008_cc1a:
1008:cc1a  681010           PUSH 0x1010
1008:cc1d  68ac26           PUSH 0x26ac
1008:cc20  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cc23  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:cc29  681010           PUSH 0x1010
1008:cc2c  6864ba           PUSH -0x459c
1008:cc2f  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:cc34  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cc39  9ab8101810       CALLF 0x1018:10b8
1008:cc3e  0bc0             OR AX,AX
1008:cc40  7502             JNZ 0x1008:cc44
1008:cc42  33f6             XOR SI,SI
LAB_1008_cc44:
1008:cc44  681010           PUSH 0x1010
1008:cc47  68b426           PUSH 0x26b4
1008:cc4a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cc4d  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:cc53  681010           PUSH 0x1010
1008:cc56  68ccba           PUSH -0x4534
1008:cc59  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:cc5e  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cc63  9ab8101810       CALLF 0x1018:10b8
1008:cc68  0bc0             OR AX,AX
1008:cc6a  7502             JNZ 0x1008:cc6e
1008:cc6c  33f6             XOR SI,SI
LAB_1008_cc6e:
1008:cc6e  681010           PUSH 0x1010
1008:cc71  68bc26           PUSH 0x26bc
1008:cc74  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cc77  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:cc7d  681010           PUSH 0x1010
1008:cc80  6834bb           PUSH -0x44cc
1008:cc83  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:cc88  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cc8d  9ab8101810       CALLF 0x1018:10b8
1008:cc92  0bc0             OR AX,AX
1008:cc94  7502             JNZ 0x1008:cc98
1008:cc96  33f6             XOR SI,SI
LAB_1008_cc98:
1008:cc98  681010           PUSH 0x1010
1008:cc9b  68cc26           PUSH 0x26cc
1008:cc9e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cca1  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:cca7  681010           PUSH 0x1010
1008:ccaa  681cbf           PUSH -0x40e4
1008:ccad  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:ccb2  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:ccb7  9ab8101810       CALLF 0x1018:10b8
1008:ccbc  0bc0             OR AX,AX
1008:ccbe  7502             JNZ 0x1008:ccc2
1008:ccc0  33f6             XOR SI,SI
LAB_1008_ccc2:
1008:ccc2  681010           PUSH 0x1010
1008:ccc5  68dc26           PUSH 0x26dc
1008:ccc8  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cccb  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:ccd1  681010           PUSH 0x1010
1008:ccd4  6848bf           PUSH -0x40b8
1008:ccd7  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:ccdc  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cce1  9ab8101810       CALLF 0x1018:10b8
1008:cce6  0bc0             OR AX,AX
1008:cce8  7502             JNZ 0x1008:ccec
1008:ccea  33f6             XOR SI,SI
LAB_1008_ccec:
1008:ccec  681010           PUSH 0x1010
1008:ccef  68ee26           PUSH 0x26ee
1008:ccf2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ccf5  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:ccfb  681010           PUSH 0x1010
1008:ccfe  68a8c3           PUSH -0x3c58
1008:cd01  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:cd06  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cd0b  9ab8101810       CALLF 0x1018:10b8
1008:cd10  0bc0             OR AX,AX
1008:cd12  7502             JNZ 0x1008:cd16
1008:cd14  33f6             XOR SI,SI
LAB_1008_cd16:
1008:cd16  681010           PUSH 0x1010
1008:cd19  680027           PUSH 0x2700
1008:cd1c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cd1f  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:cd25  681010           PUSH 0x1010
1008:cd28  6860c4           PUSH -0x3ba0
1008:cd2b  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:cd30  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cd35  9ab8101810       CALLF 0x1018:10b8
1008:cd3a  0bc0             OR AX,AX
1008:cd3c  7502             JNZ 0x1008:cd40
1008:cd3e  33f6             XOR SI,SI
LAB_1008_cd40:
1008:cd40  681010           PUSH 0x1010
1008:cd43  680e27           PUSH 0x270e
1008:cd46  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cd49  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:cd4f  681010           PUSH 0x1010
1008:cd52  68bcc4           PUSH -0x3b44
1008:cd55  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:cd5a  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cd5f  9ab8101810       CALLF 0x1018:10b8
1008:cd64  0bc0             OR AX,AX
1008:cd66  7502             JNZ 0x1008:cd6a
1008:cd68  33f6             XOR SI,SI
LAB_1008_cd6a:
1008:cd6a  681010           PUSH 0x1010
1008:cd6d  682427           PUSH 0x2724
1008:cd70  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cd73  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:cd79  681010           PUSH 0x1010
1008:cd7c  6818c5           PUSH -0x3ae8
1008:cd7f  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:cd84  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cd89  9ab8101810       CALLF 0x1018:10b8
1008:cd8e  0bc0             OR AX,AX
1008:cd90  7502             JNZ 0x1008:cd94
1008:cd92  33f6             XOR SI,SI
LAB_1008_cd94:
1008:cd94  681010           PUSH 0x1010
1008:cd97  683227           PUSH 0x2732
1008:cd9a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cd9d  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:cda3  681010           PUSH 0x1010
1008:cda6  6856c5           PUSH -0x3aaa
1008:cda9  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:cdae  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cdb3  9ab8101810       CALLF 0x1018:10b8
1008:cdb8  0bc0             OR AX,AX
1008:cdba  7502             JNZ 0x1008:cdbe
1008:cdbc  33f6             XOR SI,SI
LAB_1008_cdbe:
1008:cdbe  681010           PUSH 0x1010
1008:cdc1  684027           PUSH 0x2740
1008:cdc4  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cdc7  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:cdcd  681010           PUSH 0x1010
1008:cdd0  6878c5           PUSH -0x3a88
1008:cdd3  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:cdd8  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cddd  9ab8101810       CALLF 0x1018:10b8
1008:cde2  0bc0             OR AX,AX
1008:cde4  7502             JNZ 0x1008:cde8
1008:cde6  33f6             XOR SI,SI
LAB_1008_cde8:
1008:cde8  681010           PUSH 0x1010
1008:cdeb  684c27           PUSH 0x274c
1008:cdee  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cdf1  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:cdf7  681010           PUSH 0x1010
1008:cdfa  68ecc5           PUSH -0x3a14
1008:cdfd  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:ce02  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:ce07  9ab8101810       CALLF 0x1018:10b8
1008:ce0c  0bc0             OR AX,AX
1008:ce0e  7502             JNZ 0x1008:ce12
1008:ce10  33f6             XOR SI,SI
LAB_1008_ce12:
1008:ce12  681010           PUSH 0x1010
1008:ce15  685627           PUSH 0x2756
1008:ce18  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ce1b  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:ce21  681010           PUSH 0x1010
1008:ce24  6842c7           PUSH -0x38be
1008:ce27  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:ce2c  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:ce31  9ab8101810       CALLF 0x1018:10b8
1008:ce36  0bc0             OR AX,AX
1008:ce38  7502             JNZ 0x1008:ce3c
1008:ce3a  33f6             XOR SI,SI
LAB_1008_ce3c:
1008:ce3c  681010           PUSH 0x1010
1008:ce3f  686227           PUSH 0x2762
1008:ce42  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ce45  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:ce4b  681010           PUSH 0x1010
1008:ce4e  686ec8           PUSH -0x3792
1008:ce51  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:ce56  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:ce5b  9ab8101810       CALLF 0x1018:10b8
1008:ce60  0bc0             OR AX,AX
1008:ce62  7502             JNZ 0x1008:ce66
1008:ce64  33f6             XOR SI,SI
LAB_1008_ce66:
1008:ce66  681010           PUSH 0x1010
1008:ce69  686e27           PUSH 0x276e
1008:ce6c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ce6f  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:ce75  681010           PUSH 0x1010
1008:ce78  681ac9           PUSH -0x36e6
1008:ce7b  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:ce80  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:ce85  9ab8101810       CALLF 0x1018:10b8
1008:ce8a  0bc0             OR AX,AX
1008:ce8c  7502             JNZ 0x1008:ce90
1008:ce8e  33f6             XOR SI,SI
LAB_1008_ce90:
1008:ce90  681010           PUSH 0x1010
1008:ce93  687c27           PUSH 0x277c
1008:ce96  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ce99  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:ce9f  681010           PUSH 0x1010
1008:cea2  6852ca           PUSH -0x35ae
1008:cea5  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:ceaa  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:ceaf  9ab8101810       CALLF 0x1018:10b8
1008:ceb4  0bc0             OR AX,AX
1008:ceb6  7502             JNZ 0x1008:ceba
1008:ceb8  33f6             XOR SI,SI
LAB_1008_ceba:
1008:ceba  681010           PUSH 0x1010
1008:cebd  688a27           PUSH 0x278a
1008:cec0  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cec3  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:cec9  681010           PUSH 0x1010
1008:cecc  6888cb           PUSH -0x3478
1008:cecf  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:ced4  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:ced9  9ab8101810       CALLF 0x1018:10b8
1008:cede  0bc0             OR AX,AX
1008:cee0  7502             JNZ 0x1008:cee4
1008:cee2  33f6             XOR SI,SI
LAB_1008_cee4:
1008:cee4  681010           PUSH 0x1010
1008:cee7  689627           PUSH 0x2796
1008:ceea  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ceed  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:cef3  681010           PUSH 0x1010
1008:cef6  686acc           PUSH -0x3396
1008:cef9  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:cefe  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cf03  9ab8101810       CALLF 0x1018:10b8
1008:cf08  0bc0             OR AX,AX
1008:cf0a  7502             JNZ 0x1008:cf0e
1008:cf0c  33f6             XOR SI,SI
LAB_1008_cf0e:
1008:cf0e  681010           PUSH 0x1010
1008:cf11  68a827           PUSH 0x27a8
1008:cf14  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cf17  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:cf1d  681010           PUSH 0x1010
1008:cf20  6882cd           PUSH -0x327e
1008:cf23  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:cf28  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cf2d  9ab8101810       CALLF 0x1018:10b8
1008:cf32  0bc0             OR AX,AX
1008:cf34  7502             JNZ 0x1008:cf38
1008:cf36  33f6             XOR SI,SI
LAB_1008_cf38:
1008:cf38  681010           PUSH 0x1010
1008:cf3b  68b627           PUSH 0x27b6
1008:cf3e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cf41  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:cf47  681010           PUSH 0x1010
1008:cf4a  6898cd           PUSH -0x3268
1008:cf4d  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:cf52  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cf57  9ab8101810       CALLF 0x1018:10b8
1008:cf5c  0bc0             OR AX,AX
1008:cf5e  7502             JNZ 0x1008:cf62
1008:cf60  33f6             XOR SI,SI
LAB_1008_cf62:
1008:cf62  681010           PUSH 0x1010
1008:cf65  68c427           PUSH 0x27c4
1008:cf68  8e4608           MOV ES,word ptr [BP + 0x8]
1008:cf6b  6626ffb55801     PUSH dword ptr ES:[DI + 0x158]
1008:cf71  681010           PUSH 0x1010
1008:cf74  68c4cd           PUSH -0x323c
1008:cf77  26c49d4c01       LES BX,ES:[DI + 0x14c]
1008:cf7c  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:cf81  9ab8101810       CALLF 0x1018:10b8
1008:cf86  0bc0             OR AX,AX
1008:cf88  7502             JNZ 0x1008:cf8c
1008:cf8a  33f6             XOR SI,SI
LAB_1008_cf8c:
1008:cf8c  8bc6             MOV AX,SI
1008:cf8e  5e               POP SI
1008:cf8f  5f               POP DI
1008:cf90  c9               LEAVE
1008:cf91  ca0400           RETF 0x4

; ==== take_OpenTakeFile ====
1008:cf94  c80e0000         ENTER 0xe,0x0
1008:cf98  57               PUSH DI
1008:cf99  56               PUSH SI
1008:cf9a  c746fa0000       MOV word ptr [BP + -0x6],0x0
1008:cf9f  833e740200       CMP word ptr [0x274],0x0
1008:cfa4  0f84cf00         JZ 0x1008:d077
1008:cfa8  6a2e             PUSH 0x2e
1008:cfaa  66ff760a         PUSH dword ptr [BP + 0xa]
1008:cfae  9afe120010       CALLF 0x1000:12fe
1008:cfb3  83c406           ADD SP,0x6
1008:cfb6  8946fc           MOV word ptr [BP + -0x4],AX
1008:cfb9  8956fe           MOV word ptr [BP + -0x2],DX
1008:cfbc  0bd0             OR DX,AX
1008:cfbe  7431             JZ 0x1008:cff1
1008:cfc0  681010           PUSH 0x1010
1008:cfc3  68c827           PUSH 0x27c8
1008:cfc6  ff76fe           PUSH word ptr [BP + -0x2]
1008:cfc9  50               PUSH AX
1008:cfca  9a52120010       CALLF 0x1000:1252
1008:cfcf  83c408           ADD SP,0x8
1008:cfd2  0bc0             OR AX,AX
1008:cfd4  7416             JZ 0x1008:cfec
1008:cfd6  681010           PUSH 0x1010
1008:cfd9  68ce27           PUSH 0x27ce
1008:cfdc  66ff76fc         PUSH dword ptr [BP + -0x4]
1008:cfe0  9a52120010       CALLF 0x1000:1252
1008:cfe5  83c408           ADD SP,0x8
1008:cfe8  0bc0             OR AX,AX
1008:cfea  7505             JNZ 0x1008:cff1
LAB_1008_cfec:
1008:cfec  c746fa0100       MOV word ptr [BP + -0x6],0x1
LAB_1008_cff1:
1008:cff1  c45e06           LES BX,[BP + 0x6]
1008:cff4  26ff7728         PUSH word ptr ES:[BX + 0x28]
1008:cff8  9a3801f012       CALLF 0x12f0:0138
1008:cffd  8bf0             MOV SI,AX
1008:cfff  0bf0             OR SI,AX
1008:d001  7474             JZ 0x1008:d077
1008:d003  6a01             PUSH 0x1
1008:d005  9ab801f012       CALLF 0x12f0:01b8
1008:d00a  8946fc           MOV word ptr [BP + -0x4],AX
1008:d00d  56               PUSH SI
1008:d00e  c47e0a           LES DI,[BP + 0xa]
1008:d011  06               PUSH ES
1008:d012  57               PUSH DI
1008:d013  b9ffff           MOV CX,0xffff
1008:d016  33c0             XOR AX,AX
1008:d018  f2ae             SCASB.REPNE ES:DI
1008:d01a  f7d1             NOT CX
1008:d01c  49               DEC CX
1008:d01d  51               PUSH CX
1008:d01e  9ad000f012       CALLF 0x12f0:00d0
1008:d023  8956f8           MOV word ptr [BP + -0x8],DX
1008:d026  2b56fc           SUB DX,word ptr [BP + -0x4]
1008:d029  f7da             NEG DX
1008:d02b  8956fe           MOV word ptr [BP + -0x2],DX
1008:d02e  837efa00         CMP word ptr [BP + -0x6],0x0
1008:d032  7406             JZ 0x1008:d03a
1008:d034  8b46f8           MOV AX,word ptr [BP + -0x8]
1008:d037  2946fe           SUB word ptr [BP + -0x2],AX
LAB_1008_d03a:
1008:d03a  56               PUSH SI
1008:d03b  666a00           PUSH 0x0
1008:d03e  9aa000f012       CALLF 0x12f0:00a0
1008:d043  56               PUSH SI
1008:d044  6668ffffff00     PUSH 0xffffff
1008:d04a  9aa400f012       CALLF 0x12f0:00a4
1008:d04f  56               PUSH SI
1008:d050  6a00             PUSH 0x0
1008:d052  ff76fe           PUSH word ptr [BP + -0x2]
1008:d055  c47e0a           LES DI,[BP + 0xa]
1008:d058  06               PUSH ES
1008:d059  57               PUSH DI
1008:d05a  b9ffff           MOV CX,0xffff
1008:d05d  33c0             XOR AX,AX
1008:d05f  f2ae             SCASB.REPNE ES:DI
1008:d061  f7d1             NOT CX
1008:d063  49               DEC CX
1008:d064  51               PUSH CX
1008:d065  9aa800f012       CALLF 0x12f0:00a8
1008:d06a  c45e06           LES BX,[BP + 0x6]
1008:d06d  26ff7728         PUSH word ptr ES:[BX + 0x28]
1008:d071  56               PUSH SI
1008:d072  9a3c01f012       CALLF 0x12f0:013c
LAB_1008_d077:
1008:d077  b80100           MOV AX,0x1
1008:d07a  5e               POP SI
1008:d07b  5f               POP DI
1008:d07c  c9               LEAVE
1008:d07d  ca0800           RETF 0x8

; ==== take_SetChannelFlag ====
1008:d080  55               PUSH BP
1008:d081  8bec             MOV BP,SP
1008:d083  8a460a           MOV AL,byte ptr [BP + 0xa]
1008:d086  c45e06           LES BX,[BP + 0x6]
1008:d089  2688878401       MOV byte ptr ES:[BX + 0x184],AL
1008:d08e  c9               LEAVE
1008:d08f  ca0600           RETF 0x6

; ==== take_GetChannelFlag ====
1008:d092  55               PUSH BP
1008:d093  8bec             MOV BP,SP
1008:d095  c45e06           LES BX,[BP + 0x6]
1008:d098  268a878401       MOV AL,byte ptr ES:[BX + 0x184]
1008:d09d  c9               LEAVE
1008:d09e  ca0400           RETF 0x4

; ==== game_ReloadVep ====
1008:d0a2  55               PUSH BP
1008:d0a3  8bec             MOV BP,SP
1008:d0a5  57               PUSH DI
1008:d0a6  56               PUSH SI
1008:d0a7  8b7606           MOV SI,word ptr [BP + 0x6]
1008:d0aa  66ff760a         PUSH dword ptr [BP + 0xa]
1008:d0ae  6a00             PUSH 0x0
1008:d0b0  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d0b3  8cc0             MOV AX,ES
1008:d0b5  26c49c4c01       LES BX,ES:[SI + 0x14c]
1008:d0ba  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:d0bf  8bf8             MOV DI,AX
1008:d0c1  9a96611810       CALLF 0x1018:6196
1008:d0c6  8ec7             MOV ES,DI
1008:d0c8  26c49c4c01       LES BX,ES:[SI + 0x14c]
1008:d0cd  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:d0d2  9a2e5f1810       CALLF 0x1018:5f2e
1008:d0d7  57               PUSH DI
1008:d0d8  56               PUSH SI
1008:d0d9  9ad8cb0810       CALLF 0x1008:cbd8
1008:d0de  b80100           MOV AX,0x1
1008:d0e1  5e               POP SI
1008:d0e2  5f               POP DI
1008:d0e3  c9               LEAVE
1008:d0e4  ca0800           RETF 0x8

; ==== take_TokenClass ====
1008:d0e8  55               PUSH BP
1008:d0e9  8bec             MOV BP,SP
1008:d0eb  807e0a81         CMP byte ptr [BP + 0xa],0x81
1008:d0ef  7206             JC 0x1008:d0f7
1008:d0f1  807e0a89         CMP byte ptr [BP + 0xa],0x89
1008:d0f5  7655             JBE 0x1008:d14c
LAB_1008_d0f7:
1008:d0f7  807e0a8a         CMP byte ptr [BP + 0xa],0x8a
1008:d0fb  744f             JZ 0x1008:d14c
1008:d0fd  807e0a8b         CMP byte ptr [BP + 0xa],0x8b
1008:d101  7449             JZ 0x1008:d14c
1008:d103  807e0a8d         CMP byte ptr [BP + 0xa],0x8d
1008:d107  7443             JZ 0x1008:d14c
1008:d109  807e0a91         CMP byte ptr [BP + 0xa],0x91
1008:d10d  7437             JZ 0x1008:d146
1008:d10f  807e0a92         CMP byte ptr [BP + 0xa],0x92
1008:d113  7431             JZ 0x1008:d146
1008:d115  807e0a9a         CMP byte ptr [BP + 0xa],0x9a
1008:d119  7507             JNZ 0x1008:d122
1008:d11b  b005             MOV AL,0x5
1008:d11d  c9               LEAVE
1008:d11e  ca0600           RETF 0x6
LAB_1008_d122:
1008:d122  807e0a9c         CMP byte ptr [BP + 0xa],0x9c
1008:d126  7424             JZ 0x1008:d14c
1008:d128  807e0a90         CMP byte ptr [BP + 0xa],0x90
1008:d12c  7506             JNZ 0x1008:d134
1008:d12e  b007             MOV AL,0x7
1008:d130  c9               LEAVE
1008:d131  ca0600           RETF 0x6
LAB_1008_d134:
1008:d134  807e0afe         CMP byte ptr [BP + 0xa],0xfe
1008:d138  7506             JNZ 0x1008:d140
1008:d13a  b001             MOV AL,0x1
1008:d13c  c9               LEAVE
1008:d13d  ca0600           RETF 0x6
LAB_1008_d140:
1008:d140  32c0             XOR AL,AL
1008:d142  c9               LEAVE
1008:d143  ca0600           RETF 0x6
LAB_1008_d146:
1008:d146  b004             MOV AL,0x4
1008:d148  c9               LEAVE
1008:d149  ca0600           RETF 0x6
LAB_1008_d14c:
1008:d14c  b003             MOV AL,0x3
1008:d14e  c9               LEAVE
1008:d14f  ca0600           RETF 0x6

; ==== take_ReadByteArgs ====
1008:d152  c8060000         ENTER 0x6,0x0
1008:d156  56               PUSH SI
1008:d157  8b7606           MOV SI,word ptr [BP + 0x6]
1008:d15a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d15d  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:d161  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:d165  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:d16a  7306             JNC 0x1008:d172
1008:d16c  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_d172:
1008:d172  8bd8             MOV BX,AX
1008:d174  8ec2             MOV ES,DX
1008:d176  268a07           MOV AL,byte ptr ES:[BX]
1008:d179  2ae4             SUB AH,AH
1008:d17b  8946fc           MOV word ptr [BP + -0x4],AX
1008:d17e  c746fe0000       MOV word ptr [BP + -0x2],0x0
1008:d183  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d186  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:d18a  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:d18e  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:d193  7306             JNC 0x1008:d19b
1008:d195  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_d19b:
1008:d19b  8bd8             MOV BX,AX
1008:d19d  8ec2             MOV ES,DX
1008:d19f  268a07           MOV AL,byte ptr ES:[BX]
1008:d1a2  8ae0             MOV AH,AL
1008:d1a4  2ac0             SUB AL,AL
1008:d1a6  0946fc           OR word ptr [BP + -0x4],AX
1008:d1a9  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d1ac  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:d1b0  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:d1b4  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:d1b9  7306             JNC 0x1008:d1c1
1008:d1bb  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_d1c1:
1008:d1c1  8bd8             MOV BX,AX
1008:d1c3  8ec2             MOV ES,DX
1008:d1c5  268a07           MOV AL,byte ptr ES:[BX]
1008:d1c8  2ae4             SUB AH,AH
1008:d1ca  2bc9             SUB CX,CX
1008:d1cc  0946fe           OR word ptr [BP + -0x2],AX
1008:d1cf  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d1d2  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:d1d6  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:d1da  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:d1df  7306             JNC 0x1008:d1e7
1008:d1e1  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_d1e7:
1008:d1e7  8bd8             MOV BX,AX
1008:d1e9  8ec2             MOV ES,DX
1008:d1eb  268a07           MOV AL,byte ptr ES:[BX]
1008:d1ee  8ae0             MOV AH,AL
1008:d1f0  2ac0             SUB AL,AL
1008:d1f2  8bd0             MOV DX,AX
1008:d1f4  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:d1f7  0b56fe           OR DX,word ptr [BP + -0x2]
1008:d1fa  5e               POP SI
1008:d1fb  c9               LEAVE
1008:d1fc  ca0400           RETF 0x4

; ==== take_ReadString ====
1008:d200  c8020000         ENTER 0x2,0x0
1008:d204  56               PUSH SI
1008:d205  8b7606           MOV SI,word ptr [BP + 0x6]
1008:d208  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d20b  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:d20f  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:d213  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:d218  7306             JNC 0x1008:d220
1008:d21a  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_d220:
1008:d220  8bd8             MOV BX,AX
1008:d222  8ec2             MOV ES,DX
1008:d224  268a07           MOV AL,byte ptr ES:[BX]
1008:d227  8846ff           MOV byte ptr [BP + -0x1],AL
1008:d22a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d22d  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:d231  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:d235  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:d23a  7306             JNC 0x1008:d242
1008:d23c  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_d242:
1008:d242  8ec2             MOV ES,DX
1008:d244  8bd8             MOV BX,AX
1008:d246  8a46ff           MOV AL,byte ptr [BP + -0x1]
1008:d249  268a27           MOV AH,byte ptr ES:[BX]
1008:d24c  c45e0a           LES BX,[BP + 0xa]
1008:d24f  268907           MOV word ptr ES:[BX],AX
1008:d252  b80100           MOV AX,0x1
1008:d255  5e               POP SI
1008:d256  c9               LEAVE
1008:d257  ca0800           RETF 0x8

; ==== take_ParseVepExpr ====
1008:d25a  c8340000         ENTER 0x34,0x0
1008:d25e  57               PUSH DI
1008:d25f  56               PUSH SI
1008:d260  33c0             XOR AX,AX
1008:d262  8846f4           MOV byte ptr [BP + -0xc],AL
1008:d265  b90300           MOV CX,0x3
1008:d268  8d7ef5           LEA DI,[BP + -0xb]
1008:d26b  16               PUSH SS
1008:d26c  07               POP ES
1008:d26d  f3ab             STOSW.REP ES:DI
1008:d26f  aa               STOSB ES:DI
1008:d270  8946fe           MOV word ptr [BP + -0x2],AX
1008:d273  c45e06           LES BX,[BP + 0x6]
1008:d276  268b472e         MOV AX,word ptr ES:[BX + 0x2e]
1008:d27a  268b5730         MOV DX,word ptr ES:[BX + 0x30]
1008:d27e  2683472e01       ADD word ptr ES:[BX + 0x2e],0x1
1008:d283  7306             JNC 0x1008:d28b
1008:d285  268147306c00     ADD word ptr ES:[BX + 0x30],0x6c
LAB_1008_d28b:
1008:d28b  8bd8             MOV BX,AX
1008:d28d  8ec2             MOV ES,DX
1008:d28f  268a07           MOV AL,byte ptr ES:[BX]
1008:d292  8846fd           MOV byte ptr [BP + -0x3],AL
1008:d295  3c9d             CMP AL,0x9d
1008:d297  0f84d100         JZ 0x1008:d36c
1008:d29b  8d76cc           LEA SI,[BP + -0x34]
1008:d29e  8b7efe           MOV DI,word ptr [BP + -0x2]
LAB_1008_d2a1:
1008:d2a1  807efd2b         CMP byte ptr [BP + -0x3],0x2b
1008:d2a5  742d             JZ 0x1008:d2d4
1008:d2a7  8a46fd           MOV AL,byte ptr [BP + -0x3]
1008:d2aa  8804             MOV byte ptr [SI],AL
1008:d2ac  46               INC SI
1008:d2ad  47               INC DI
1008:d2ae  c45e06           LES BX,[BP + 0x6]
1008:d2b1  268b472e         MOV AX,word ptr ES:[BX + 0x2e]
1008:d2b5  268b5730         MOV DX,word ptr ES:[BX + 0x30]
1008:d2b9  2683472e01       ADD word ptr ES:[BX + 0x2e],0x1
1008:d2be  7306             JNC 0x1008:d2c6
1008:d2c0  268147306c00     ADD word ptr ES:[BX + 0x30],0x6c
LAB_1008_d2c6:
1008:d2c6  8bd8             MOV BX,AX
1008:d2c8  8ec2             MOV ES,DX
1008:d2ca  268a07           MOV AL,byte ptr ES:[BX]
1008:d2cd  8846fd           MOV byte ptr [BP + -0x3],AL
1008:d2d0  3c9d             CMP AL,0x9d
1008:d2d2  75cd             JNZ 0x1008:d2a1
LAB_1008_d2d4:
1008:d2d4  c643cc00         MOV byte ptr [BP + DI + -0x34],0x0
1008:d2d8  807efd2b         CMP byte ptr [BP + -0x3],0x2b
1008:d2dc  0f859200         JNZ 0x1008:d372
1008:d2e0  33ff             XOR DI,DI
1008:d2e2  c45e06           LES BX,[BP + 0x6]
1008:d2e5  268b472e         MOV AX,word ptr ES:[BX + 0x2e]
1008:d2e9  268b5730         MOV DX,word ptr ES:[BX + 0x30]
1008:d2ed  2683472e01       ADD word ptr ES:[BX + 0x2e],0x1
1008:d2f2  7306             JNC 0x1008:d2fa
1008:d2f4  268147306c00     ADD word ptr ES:[BX + 0x30],0x6c
LAB_1008_d2fa:
1008:d2fa  8bd8             MOV BX,AX
1008:d2fc  8ec2             MOV ES,DX
1008:d2fe  268a07           MOV AL,byte ptr ES:[BX]
1008:d301  8846fd           MOV byte ptr [BP + -0x3],AL
1008:d304  3c9d             CMP AL,0x9d
1008:d306  7437             JZ 0x1008:d33f
1008:d308  8d76f4           LEA SI,[BP + -0xc]
LAB_1008_d30b:
1008:d30b  8d46fb           LEA AX,[BP + -0x5]
1008:d30e  3bf0             CMP SI,AX
1008:d310  732d             JNC 0x1008:d33f
1008:d312  8a46fd           MOV AL,byte ptr [BP + -0x3]
1008:d315  8804             MOV byte ptr [SI],AL
1008:d317  46               INC SI
1008:d318  47               INC DI
1008:d319  c45e06           LES BX,[BP + 0x6]
1008:d31c  268b472e         MOV AX,word ptr ES:[BX + 0x2e]
1008:d320  268b5730         MOV DX,word ptr ES:[BX + 0x30]
1008:d324  2683472e01       ADD word ptr ES:[BX + 0x2e],0x1
1008:d329  7306             JNC 0x1008:d331
1008:d32b  268147306c00     ADD word ptr ES:[BX + 0x30],0x6c
LAB_1008_d331:
1008:d331  8bd8             MOV BX,AX
1008:d333  8ec2             MOV ES,DX
1008:d335  268a07           MOV AL,byte ptr ES:[BX]
1008:d338  8846fd           MOV byte ptr [BP + -0x3],AL
1008:d33b  3c9d             CMP AL,0x9d
1008:d33d  75cc             JNZ 0x1008:d30b
LAB_1008_d33f:
1008:d33f  c643f400         MOV byte ptr [BP + DI + -0xc],0x0
1008:d343  807efd9d         CMP byte ptr [BP + -0x3],0x9d
1008:d347  7429             JZ 0x1008:d372
1008:d349  833e740200       CMP word ptr [0x274],0x0
1008:d34e  7413             JZ 0x1008:d363
1008:d350  6a00             PUSH 0x0
1008:d352  681010           PUSH 0x1010
1008:d355  68d427           PUSH 0x27d4
1008:d358  666a00           PUSH 0x0
1008:d35b  681020           PUSH 0x2010
1008:d35e  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_d363:
1008:d363  33c0             XOR AX,AX
1008:d365  5e               POP SI
1008:d366  5f               POP DI
1008:d367  c9               LEAVE
1008:d368  ca0800           RETF 0x8
LAB_1008_d36c:
1008:d36c  8b7efe           MOV DI,word ptr [BP + -0x2]
1008:d36f  e962ff           JMP 0x1008:d2d4
LAB_1008_d372:
1008:d372  8d46f4           LEA AX,[BP + -0xc]
1008:d375  16               PUSH SS
1008:d376  50               PUSH AX
1008:d377  9abe060010       CALLF 0x1000:06be
1008:d37c  83c404           ADD SP,0x4
1008:d37f  8d4ecc           LEA CX,[BP + -0x34]
1008:d382  16               PUSH SS
1008:d383  51               PUSH CX
1008:d384  c45e06           LES BX,[BP + 0x6]
1008:d387  26c49f4c01       LES BX,ES:[BX + 0x14c]
1008:d38c  6626ff7720       PUSH dword ptr ES:[BX + 0x20]
1008:d391  8bf0             MOV SI,AX
1008:d393  9a66681810       CALLF 0x1018:6866
1008:d398  03f0             ADD SI,AX
1008:d39a  c45e0a           LES BX,[BP + 0xa]
1008:d39d  b80100           MOV AX,0x1
1008:d3a0  268937           MOV word ptr ES:[BX],SI
1008:d3a3  5e               POP SI
1008:d3a4  5f               POP DI
1008:d3a5  c9               LEAVE
1008:d3a6  ca0800           RETF 0x8

; ==== LoadAudioCmnd ====
1008:d3aa  c80e0000         ENTER 0xe,0x0
1008:d3ae  57               PUSH DI
1008:d3af  56               PUSH SI
1008:d3b0  8b7606           MOV SI,word ptr [BP + 0x6]
1008:d3b3  6633c0           XOR EAX,EAX
1008:d3b6  8946fa           MOV word ptr [BP + -0x6],AX
1008:d3b9  8bde             MOV BX,SI
1008:d3bb  8b5608           MOV DX,word ptr [BP + 0x8]
1008:d3be  83c33e           ADD BX,0x3e
1008:d3c1  66b906000000     MOV ECX,0x6
1008:d3c7  8bfb             MOV DI,BX
1008:d3c9  8ec2             MOV ES,DX
1008:d3cb  f366ab           STOSD.REP ES:DI
1008:d3ce  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:d3d2  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:d3d6  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:d3db  7306             JNC 0x1008:d3e3
1008:d3dd  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_d3e3:
1008:d3e3  8bd8             MOV BX,AX
1008:d3e5  8ec2             MOV ES,DX
1008:d3e7  268a07           MOV AL,byte ptr ES:[BX]
1008:d3ea  8846ff           MOV byte ptr [BP + -0x1],AL
1008:d3ed  3cfe             CMP AL,0xfe
1008:d3ef  0f84ca03         JZ 0x1008:d7bd
1008:d3f3  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1008_d3f6:
1008:d3f6  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d3f9  807effff         CMP byte ptr [BP + -0x1],0xff
1008:d3fd  7421             JZ 0x1008:d420
1008:d3ff  6626ff752a       PUSH dword ptr ES:[DI + 0x2a]
1008:d404  6626ff752e       PUSH dword ptr ES:[DI + 0x2e]
1008:d409  9aa6070010       CALLF 0x1000:07a6
1008:d40e  263b5534         CMP DX,word ptr ES:[DI + 0x34]
1008:d412  770c             JA 0x1008:d420
1008:d414  7206             JC 0x1008:d41c
1008:d416  263b4532         CMP AX,word ptr ES:[DI + 0x32]
1008:d41a  7304             JNC 0x1008:d420
LAB_1008_d41c:
1008:d41c  33d2             XOR DX,DX
1008:d41e  eb03             JMP 0x1008:d423
LAB_1008_d420:
1008:d420  ba0100           MOV DX,0x1
LAB_1008_d423:
1008:d423  0bd2             OR DX,DX
1008:d425  0f859f03         JNZ 0x1008:d7c8
1008:d429  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:d42d  7233             JC 0x1008:d462
1008:d42f  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:d433  772d             JA 0x1008:d462
LAB_1008_d435:
1008:d435  c646fe03         MOV byte ptr [BP + -0x2],0x3
LAB_1008_d439:
1008:d439  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:d43c  2ae4             SUB AH,AH
1008:d43e  2d0300           SUB AX,0x3
1008:d441  7473             JZ 0x1008:d4b6
1008:d443  48               DEC AX
1008:d444  0f843602         JZ 0x1008:d67e
1008:d448  48               DEC AX
1008:d449  0f84c302         JZ 0x1008:d710
1008:d44d  833e740200       CMP word ptr [0x274],0x0
1008:d452  0f843c03         JZ 0x1008:d792
1008:d456  6a00             PUSH 0x0
1008:d458  681010           PUSH 0x1010
1008:d45b  683228           PUSH 0x2832
1008:d45e  e92603           JMP 0x1008:d787
LAB_1008_d462:
1008:d462  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:d466  74cd             JZ 0x1008:d435
1008:d468  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:d46c  74c7             JZ 0x1008:d435
1008:d46e  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:d472  74c1             JZ 0x1008:d435
1008:d474  807eff91         CMP byte ptr [BP + -0x1],0x91
1008:d478  7436             JZ 0x1008:d4b0
1008:d47a  807eff92         CMP byte ptr [BP + -0x1],0x92
1008:d47e  7430             JZ 0x1008:d4b0
1008:d480  807eff9a         CMP byte ptr [BP + -0x1],0x9a
1008:d484  7506             JNZ 0x1008:d48c
1008:d486  c646fe05         MOV byte ptr [BP + -0x2],0x5
1008:d48a  ebad             JMP 0x1008:d439
LAB_1008_d48c:
1008:d48c  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:d490  74a3             JZ 0x1008:d435
1008:d492  807eff90         CMP byte ptr [BP + -0x1],0x90
1008:d496  7506             JNZ 0x1008:d49e
1008:d498  c646fe07         MOV byte ptr [BP + -0x2],0x7
1008:d49c  eb9b             JMP 0x1008:d439
LAB_1008_d49e:
1008:d49e  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:d4a2  7504             JNZ 0x1008:d4a8
1008:d4a4  b001             MOV AL,0x1
1008:d4a6  eb02             JMP 0x1008:d4aa
LAB_1008_d4a8:
1008:d4a8  32c0             XOR AL,AL
LAB_1008_d4aa:
1008:d4aa  8846fe           MOV byte ptr [BP + -0x2],AL
1008:d4ad  eb8a             JMP 0x1008:d439
LAB_1008_d4b0:
1008:d4b0  c646fe04         MOV byte ptr [BP + -0x2],0x4
1008:d4b4  eb83             JMP 0x1008:d439
LAB_1008_d4b6:
1008:d4b6  837efa00         CMP word ptr [BP + -0x6],0x0
1008:d4ba  0f85d900         JNZ 0x1008:d597
1008:d4be  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:d4c2  7215             JC 0x1008:d4d9
1008:d4c4  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:d4c8  770f             JA 0x1008:d4d9
1008:d4ca  8a46ff           MOV AL,byte ptr [BP + -0x1]
1008:d4cd  2ae4             SUB AH,AH
1008:d4cf  2d8000           SUB AX,0x80
1008:d4d2  99               CWD
1008:d4d3  8946f2           MOV word ptr [BP + -0xe],AX
1008:d4d6  8956f4           MOV word ptr [BP + -0xc],DX
LAB_1008_d4d9:
1008:d4d9  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:d4dd  7529             JNZ 0x1008:d508
1008:d4df  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d4e2  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:d4e6  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:d4ea  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:d4ef  7306             JNC 0x1008:d4f7
1008:d4f1  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_d4f7:
1008:d4f7  8bd8             MOV BX,AX
1008:d4f9  8ec2             MOV ES,DX
1008:d4fb  268a07           MOV AL,byte ptr ES:[BX]
1008:d4fe  2ae4             SUB AH,AH
1008:d500  8946f2           MOV word ptr [BP + -0xe],AX
1008:d503  c746f40000       MOV word ptr [BP + -0xc],0x0
LAB_1008_d508:
1008:d508  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:d50c  754b             JNZ 0x1008:d559
1008:d50e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d511  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:d515  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:d519  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:d51e  7306             JNC 0x1008:d526
1008:d520  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_d526:
1008:d526  8bd8             MOV BX,AX
1008:d528  8ec2             MOV ES,DX
1008:d52a  268a07           MOV AL,byte ptr ES:[BX]
1008:d52d  8846fe           MOV byte ptr [BP + -0x2],AL
1008:d530  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d533  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:d537  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:d53b  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:d540  7306             JNC 0x1008:d548
1008:d542  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_d548:
1008:d548  8ec2             MOV ES,DX
1008:d54a  8bd8             MOV BX,AX
1008:d54c  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:d54f  268a27           MOV AH,byte ptr ES:[BX]
1008:d552  99               CWD
1008:d553  8946f2           MOV word ptr [BP + -0xe],AX
1008:d556  8956f4           MOV word ptr [BP + -0xc],DX
LAB_1008_d559:
1008:d559  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:d55d  750f             JNZ 0x1008:d56e
1008:d55f  ff7608           PUSH word ptr [BP + 0x8]
1008:d562  57               PUSH DI
1008:d563  9a52d10810       CALLF 0x1008:d152
1008:d568  8946f2           MOV word ptr [BP + -0xe],AX
1008:d56b  8956f4           MOV word ptr [BP + -0xc],DX
LAB_1008_d56e:
1008:d56e  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:d572  7519             JNZ 0x1008:d58d
1008:d574  8d46fc           LEA AX,[BP + -0x4]
1008:d577  16               PUSH SS
1008:d578  50               PUSH AX
1008:d579  ff7608           PUSH word ptr [BP + 0x8]
1008:d57c  57               PUSH DI
1008:d57d  9a5ad20810       CALLF 0x1008:d25a
1008:d582  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:d585  8946f2           MOV word ptr [BP + -0xe],AX
1008:d588  c746f40000       MOV word ptr [BP + -0xc],0x0
LAB_1008_d58d:
1008:d58d  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:d590  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d593  2689453e         MOV word ptr ES:[DI + 0x3e],AX
LAB_1008_d597:
1008:d597  837efa01         CMP word ptr [BP + -0x6],0x1
1008:d59b  0f85d900         JNZ 0x1008:d678
1008:d59f  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:d5a3  7215             JC 0x1008:d5ba
1008:d5a5  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:d5a9  770f             JA 0x1008:d5ba
1008:d5ab  8a46ff           MOV AL,byte ptr [BP + -0x1]
1008:d5ae  2ae4             SUB AH,AH
1008:d5b0  2d8000           SUB AX,0x80
1008:d5b3  99               CWD
1008:d5b4  8946f2           MOV word ptr [BP + -0xe],AX
1008:d5b7  8956f4           MOV word ptr [BP + -0xc],DX
LAB_1008_d5ba:
1008:d5ba  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:d5be  7529             JNZ 0x1008:d5e9
1008:d5c0  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d5c3  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:d5c7  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:d5cb  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:d5d0  7306             JNC 0x1008:d5d8
1008:d5d2  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_d5d8:
1008:d5d8  8bd8             MOV BX,AX
1008:d5da  8ec2             MOV ES,DX
1008:d5dc  268a07           MOV AL,byte ptr ES:[BX]
1008:d5df  2ae4             SUB AH,AH
1008:d5e1  8946f2           MOV word ptr [BP + -0xe],AX
1008:d5e4  c746f40000       MOV word ptr [BP + -0xc],0x0
LAB_1008_d5e9:
1008:d5e9  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:d5ed  754b             JNZ 0x1008:d63a
1008:d5ef  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d5f2  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:d5f6  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:d5fa  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:d5ff  7306             JNC 0x1008:d607
1008:d601  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_d607:
1008:d607  8bd8             MOV BX,AX
1008:d609  8ec2             MOV ES,DX
1008:d60b  268a07           MOV AL,byte ptr ES:[BX]
1008:d60e  8846fe           MOV byte ptr [BP + -0x2],AL
1008:d611  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d614  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:d618  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:d61c  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:d621  7306             JNC 0x1008:d629
1008:d623  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_d629:
1008:d629  8ec2             MOV ES,DX
1008:d62b  8bd8             MOV BX,AX
1008:d62d  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:d630  268a27           MOV AH,byte ptr ES:[BX]
1008:d633  99               CWD
1008:d634  8946f2           MOV word ptr [BP + -0xe],AX
1008:d637  8956f4           MOV word ptr [BP + -0xc],DX
LAB_1008_d63a:
1008:d63a  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:d63e  750f             JNZ 0x1008:d64f
1008:d640  ff7608           PUSH word ptr [BP + 0x8]
1008:d643  57               PUSH DI
1008:d644  9a52d10810       CALLF 0x1008:d152
1008:d649  8946f2           MOV word ptr [BP + -0xe],AX
1008:d64c  8956f4           MOV word ptr [BP + -0xc],DX
LAB_1008_d64f:
1008:d64f  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:d653  7519             JNZ 0x1008:d66e
1008:d655  8d46fc           LEA AX,[BP + -0x4]
1008:d658  16               PUSH SS
1008:d659  50               PUSH AX
1008:d65a  ff7608           PUSH word ptr [BP + 0x8]
1008:d65d  57               PUSH DI
1008:d65e  9a5ad20810       CALLF 0x1008:d25a
1008:d663  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:d666  8946f2           MOV word ptr [BP + -0xe],AX
1008:d669  c746f40000       MOV word ptr [BP + -0xc],0x0
LAB_1008_d66e:
1008:d66e  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:d671  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d674  2689454e         MOV word ptr ES:[DI + 0x4e],AX
LAB_1008_d678:
1008:d678  ff46fa           INC word ptr [BP + -0x6]
1008:d67b  e91401           JMP 0x1008:d792
LAB_1008_d67e:
1008:d67e  807eff91         CMP byte ptr [BP + -0x1],0x91
1008:d682  752a             JNZ 0x1008:d6ae
1008:d684  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d687  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:d68b  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:d68f  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:d694  7306             JNC 0x1008:d69c
1008:d696  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_d69c:
1008:d69c  8bd8             MOV BX,AX
1008:d69e  8ec2             MOV ES,DX
1008:d6a0  268a07           MOV AL,byte ptr ES:[BX]
1008:d6a3  8846fe           MOV byte ptr [BP + -0x2],AL
1008:d6a6  8846fd           MOV byte ptr [BP + -0x3],AL
1008:d6a9  2ae4             SUB AH,AH
1008:d6ab  8946f6           MOV word ptr [BP + -0xa],AX
LAB_1008_d6ae:
1008:d6ae  807eff92         CMP byte ptr [BP + -0x1],0x92
1008:d6b2  754f             JNZ 0x1008:d703
1008:d6b4  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d6b7  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:d6bb  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:d6bf  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:d6c4  7306             JNC 0x1008:d6cc
1008:d6c6  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_d6cc:
1008:d6cc  8bd8             MOV BX,AX
1008:d6ce  8ec2             MOV ES,DX
1008:d6d0  268a07           MOV AL,byte ptr ES:[BX]
1008:d6d3  8846ff           MOV byte ptr [BP + -0x1],AL
1008:d6d6  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d6d9  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:d6dd  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:d6e1  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:d6e6  7306             JNC 0x1008:d6ee
1008:d6e8  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_d6ee:
1008:d6ee  8bd8             MOV BX,AX
1008:d6f0  8ec2             MOV ES,DX
1008:d6f2  268a07           MOV AL,byte ptr ES:[BX]
1008:d6f5  8846fe           MOV byte ptr [BP + -0x2],AL
1008:d6f8  8a4eff           MOV CL,byte ptr [BP + -0x1]
1008:d6fb  8ae8             MOV CH,AL
1008:d6fd  894ef8           MOV word ptr [BP + -0x8],CX
1008:d700  894ef6           MOV word ptr [BP + -0xa],CX
LAB_1008_d703:
1008:d703  8b46f6           MOV AX,word ptr [BP + -0xa]
1008:d706  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d709  26894550         MOV word ptr ES:[DI + 0x50],AX
1008:d70d  e98200           JMP 0x1008:d792
LAB_1008_d710:
1008:d710  33f6             XOR SI,SI
1008:d712  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d715  26c45d2e         LES BX,ES:[DI + 0x2e]
1008:d719  26803f9b         CMP byte ptr ES:[BX],0x9b
1008:d71d  7431             JZ 0x1008:d750
LAB_1008_d71f:
1008:d71f  83fe0d           CMP SI,0xd
1008:d722  732c             JNC 0x1008:d750
1008:d724  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d727  26c45d2e         LES BX,ES:[DI + 0x2e]
1008:d72b  268a07           MOV AL,byte ptr ES:[BX]
1008:d72e  8bdf             MOV BX,DI
1008:d730  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d733  26884040         MOV byte ptr ES:[BX + SI + 0x40],AL
1008:d737  46               INC SI
1008:d738  2683472e01       ADD word ptr ES:[BX + 0x2e],0x1
1008:d73d  1bc0             SBB AX,AX
1008:d73f  256c00           AND AX,0x6c
1008:d742  26014730         ADD word ptr ES:[BX + 0x30],AX
1008:d746  26c45f2e         LES BX,ES:[BX + 0x2e]
1008:d74a  26803f9b         CMP byte ptr ES:[BX],0x9b
1008:d74e  75cf             JNZ 0x1008:d71f
LAB_1008_d750:
1008:d750  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d753  26c45d2e         LES BX,ES:[DI + 0x2e]
1008:d757  26803f9b         CMP byte ptr ES:[BX],0x9b
1008:d75b  751b             JNZ 0x1008:d778
1008:d75d  8bdf             MOV BX,DI
1008:d75f  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d762  26c6404000       MOV byte ptr ES:[BX + SI + 0x40],0x0
1008:d767  2683472e01       ADD word ptr ES:[BX + 0x2e],0x1
1008:d76c  1bc0             SBB AX,AX
1008:d76e  256c00           AND AX,0x6c
1008:d771  26014730         ADD word ptr ES:[BX + 0x30],AX
1008:d775  eb1b             JMP 0x1008:d792
LAB_1008_d778:
1008:d778  833e740200       CMP word ptr [0x274],0x0
1008:d77d  7413             JZ 0x1008:d792
1008:d77f  6a00             PUSH 0x0
1008:d781  681010           PUSH 0x1010
1008:d784  68ec27           PUSH 0x27ec
LAB_1008_d787:
1008:d787  666a00           PUSH 0x0
1008:d78a  681020           PUSH 0x2010
1008:d78d  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_d792:
1008:d792  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d795  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:d799  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:d79d  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:d7a2  7306             JNC 0x1008:d7aa
1008:d7a4  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_d7aa:
1008:d7aa  8bd8             MOV BX,AX
1008:d7ac  8ec2             MOV ES,DX
1008:d7ae  268a07           MOV AL,byte ptr ES:[BX]
1008:d7b1  8846fe           MOV byte ptr [BP + -0x2],AL
1008:d7b4  8846ff           MOV byte ptr [BP + -0x1],AL
1008:d7b7  3cfe             CMP AL,0xfe
1008:d7b9  0f8539fc         JNZ 0x1008:d3f6
LAB_1008_d7bd:
1008:d7bd  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:d7c1  7517             JNZ 0x1008:d7da
1008:d7c3  ba0100           MOV DX,0x1
1008:d7c6  eb14             JMP 0x1008:d7dc
LAB_1008_d7c8:
1008:d7c8  833e740200       CMP word ptr [0x274],0x0
1008:d7cd  7435             JZ 0x1008:d804
1008:d7cf  6a00             PUSH 0x0
1008:d7d1  681010           PUSH 0x1010
1008:d7d4  680e28           PUSH 0x280e
1008:d7d7  eb20             JMP 0x1008:d7f9
LAB_1008_d7da:
1008:d7da  33d2             XOR DX,DX
LAB_1008_d7dc:
1008:d7dc  0bd2             OR DX,DX
1008:d7de  740a             JZ 0x1008:d7ea
1008:d7e0  b80100           MOV AX,0x1
1008:d7e3  5e               POP SI
1008:d7e4  5f               POP DI
1008:d7e5  c9               LEAVE
1008:d7e6  ca0400           RETF 0x4
LAB_1008_d7ea:
1008:d7ea  833e740200       CMP word ptr [0x274],0x0
1008:d7ef  7413             JZ 0x1008:d804
1008:d7f1  6a00             PUSH 0x0
1008:d7f3  681010           PUSH 0x1010
1008:d7f6  683228           PUSH 0x2832
LAB_1008_d7f9:
1008:d7f9  666a00           PUSH 0x0
1008:d7fc  681020           PUSH 0x2010
1008:d7ff  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_d804:
1008:d804  33c0             XOR AX,AX
1008:d806  5e               POP SI
1008:d807  5f               POP DI
1008:d808  c9               LEAVE
1008:d809  ca0400           RETF 0x4

; ==== LoadsfxCmnd ====
1008:d80c  c80a0000         ENTER 0xa,0x0
1008:d810  57               PUSH DI
1008:d811  56               PUSH SI
1008:d812  8b7606           MOV SI,word ptr [BP + 0x6]
1008:d815  6633c0           XOR EAX,EAX
1008:d818  8946fc           MOV word ptr [BP + -0x4],AX
1008:d81b  8bde             MOV BX,SI
1008:d81d  8b5608           MOV DX,word ptr [BP + 0x8]
1008:d820  83c33e           ADD BX,0x3e
1008:d823  66b906000000     MOV ECX,0x6
1008:d829  8bfb             MOV DI,BX
1008:d82b  8ec2             MOV ES,DX
1008:d82d  f366ab           STOSD.REP ES:DI
1008:d830  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:d834  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:d838  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:d83d  7306             JNC 0x1008:d845
1008:d83f  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_d845:
1008:d845  8bd8             MOV BX,AX
1008:d847  8ec2             MOV ES,DX
1008:d849  268a07           MOV AL,byte ptr ES:[BX]
1008:d84c  8846ff           MOV byte ptr [BP + -0x1],AL
1008:d84f  3cfe             CMP AL,0xfe
1008:d851  0f843403         JZ 0x1008:db89
1008:d855  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1008_d858:
1008:d858  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d85b  807effff         CMP byte ptr [BP + -0x1],0xff
1008:d85f  7421             JZ 0x1008:d882
1008:d861  6626ff752a       PUSH dword ptr ES:[DI + 0x2a]
1008:d866  6626ff752e       PUSH dword ptr ES:[DI + 0x2e]
1008:d86b  9aa6070010       CALLF 0x1000:07a6
1008:d870  263b5534         CMP DX,word ptr ES:[DI + 0x34]
1008:d874  770c             JA 0x1008:d882
1008:d876  7206             JC 0x1008:d87e
1008:d878  263b4532         CMP AX,word ptr ES:[DI + 0x32]
1008:d87c  7304             JNC 0x1008:d882
LAB_1008_d87e:
1008:d87e  33d2             XOR DX,DX
1008:d880  eb03             JMP 0x1008:d885
LAB_1008_d882:
1008:d882  ba0100           MOV DX,0x1
LAB_1008_d885:
1008:d885  0bd2             OR DX,DX
1008:d887  0f850903         JNZ 0x1008:db94
1008:d88b  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:d88f  722f             JC 0x1008:d8c0
1008:d891  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:d895  7729             JA 0x1008:d8c0
LAB_1008_d897:
1008:d897  c646fe03         MOV byte ptr [BP + -0x2],0x3
LAB_1008_d89b:
1008:d89b  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:d89e  2ae4             SUB AH,AH
1008:d8a0  2d0300           SUB AX,0x3
1008:d8a3  746f             JZ 0x1008:d914
1008:d8a5  48               DEC AX
1008:d8a6  48               DEC AX
1008:d8a7  0f843102         JZ 0x1008:dadc
1008:d8ab  833e740200       CMP word ptr [0x274],0x0
1008:d8b0  0f84aa02         JZ 0x1008:db5e
1008:d8b4  6a00             PUSH 0x0
1008:d8b6  681010           PUSH 0x1010
1008:d8b9  687428           PUSH 0x2874
1008:d8bc  e99402           JMP 0x1008:db53
LAB_1008_d8c0:
1008:d8c0  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:d8c4  74d1             JZ 0x1008:d897
1008:d8c6  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:d8ca  74cb             JZ 0x1008:d897
1008:d8cc  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:d8d0  74c5             JZ 0x1008:d897
1008:d8d2  807eff91         CMP byte ptr [BP + -0x1],0x91
1008:d8d6  7436             JZ 0x1008:d90e
1008:d8d8  807eff92         CMP byte ptr [BP + -0x1],0x92
1008:d8dc  7430             JZ 0x1008:d90e
1008:d8de  807eff9a         CMP byte ptr [BP + -0x1],0x9a
1008:d8e2  7506             JNZ 0x1008:d8ea
1008:d8e4  c646fe05         MOV byte ptr [BP + -0x2],0x5
1008:d8e8  ebb1             JMP 0x1008:d89b
LAB_1008_d8ea:
1008:d8ea  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:d8ee  74a7             JZ 0x1008:d897
1008:d8f0  807eff90         CMP byte ptr [BP + -0x1],0x90
1008:d8f4  7506             JNZ 0x1008:d8fc
1008:d8f6  c646fe07         MOV byte ptr [BP + -0x2],0x7
1008:d8fa  eb9f             JMP 0x1008:d89b
LAB_1008_d8fc:
1008:d8fc  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:d900  7504             JNZ 0x1008:d906
1008:d902  b001             MOV AL,0x1
1008:d904  eb02             JMP 0x1008:d908
LAB_1008_d906:
1008:d906  32c0             XOR AL,AL
LAB_1008_d908:
1008:d908  8846fe           MOV byte ptr [BP + -0x2],AL
1008:d90b  eb8e             JMP 0x1008:d89b
LAB_1008_d90e:
1008:d90e  c646fe04         MOV byte ptr [BP + -0x2],0x4
1008:d912  eb87             JMP 0x1008:d89b
LAB_1008_d914:
1008:d914  837efc00         CMP word ptr [BP + -0x4],0x0
1008:d918  0f85d900         JNZ 0x1008:d9f5
1008:d91c  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:d920  7215             JC 0x1008:d937
1008:d922  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:d926  770f             JA 0x1008:d937
1008:d928  8a46ff           MOV AL,byte ptr [BP + -0x1]
1008:d92b  2ae4             SUB AH,AH
1008:d92d  2d8000           SUB AX,0x80
1008:d930  99               CWD
1008:d931  8946f6           MOV word ptr [BP + -0xa],AX
1008:d934  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1008_d937:
1008:d937  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:d93b  7529             JNZ 0x1008:d966
1008:d93d  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d940  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:d944  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:d948  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:d94d  7306             JNC 0x1008:d955
1008:d94f  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_d955:
1008:d955  8bd8             MOV BX,AX
1008:d957  8ec2             MOV ES,DX
1008:d959  268a07           MOV AL,byte ptr ES:[BX]
1008:d95c  2ae4             SUB AH,AH
1008:d95e  8946f6           MOV word ptr [BP + -0xa],AX
1008:d961  c746f80000       MOV word ptr [BP + -0x8],0x0
LAB_1008_d966:
1008:d966  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:d96a  754b             JNZ 0x1008:d9b7
1008:d96c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d96f  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:d973  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:d977  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:d97c  7306             JNC 0x1008:d984
1008:d97e  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_d984:
1008:d984  8bd8             MOV BX,AX
1008:d986  8ec2             MOV ES,DX
1008:d988  268a07           MOV AL,byte ptr ES:[BX]
1008:d98b  8846fe           MOV byte ptr [BP + -0x2],AL
1008:d98e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d991  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:d995  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:d999  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:d99e  7306             JNC 0x1008:d9a6
1008:d9a0  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_d9a6:
1008:d9a6  8ec2             MOV ES,DX
1008:d9a8  8bd8             MOV BX,AX
1008:d9aa  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:d9ad  268a27           MOV AH,byte ptr ES:[BX]
1008:d9b0  99               CWD
1008:d9b1  8946f6           MOV word ptr [BP + -0xa],AX
1008:d9b4  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1008_d9b7:
1008:d9b7  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:d9bb  750f             JNZ 0x1008:d9cc
1008:d9bd  ff7608           PUSH word ptr [BP + 0x8]
1008:d9c0  57               PUSH DI
1008:d9c1  9a52d10810       CALLF 0x1008:d152
1008:d9c6  8946f6           MOV word ptr [BP + -0xa],AX
1008:d9c9  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1008_d9cc:
1008:d9cc  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:d9d0  7519             JNZ 0x1008:d9eb
1008:d9d2  8d46fa           LEA AX,[BP + -0x6]
1008:d9d5  16               PUSH SS
1008:d9d6  50               PUSH AX
1008:d9d7  ff7608           PUSH word ptr [BP + 0x8]
1008:d9da  57               PUSH DI
1008:d9db  9a5ad20810       CALLF 0x1008:d25a
1008:d9e0  8b46fa           MOV AX,word ptr [BP + -0x6]
1008:d9e3  8946f6           MOV word ptr [BP + -0xa],AX
1008:d9e6  c746f80000       MOV word ptr [BP + -0x8],0x0
LAB_1008_d9eb:
1008:d9eb  8b46f6           MOV AX,word ptr [BP + -0xa]
1008:d9ee  8e4608           MOV ES,word ptr [BP + 0x8]
1008:d9f1  2689453e         MOV word ptr ES:[DI + 0x3e],AX
LAB_1008_d9f5:
1008:d9f5  837efc01         CMP word ptr [BP + -0x4],0x1
1008:d9f9  0f85d900         JNZ 0x1008:dad6
1008:d9fd  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:da01  7215             JC 0x1008:da18
1008:da03  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:da07  770f             JA 0x1008:da18
1008:da09  8a46ff           MOV AL,byte ptr [BP + -0x1]
1008:da0c  2ae4             SUB AH,AH
1008:da0e  2d8000           SUB AX,0x80
1008:da11  99               CWD
1008:da12  8946f6           MOV word ptr [BP + -0xa],AX
1008:da15  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1008_da18:
1008:da18  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:da1c  7529             JNZ 0x1008:da47
1008:da1e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:da21  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:da25  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:da29  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:da2e  7306             JNC 0x1008:da36
1008:da30  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_da36:
1008:da36  8bd8             MOV BX,AX
1008:da38  8ec2             MOV ES,DX
1008:da3a  268a07           MOV AL,byte ptr ES:[BX]
1008:da3d  2ae4             SUB AH,AH
1008:da3f  8946f6           MOV word ptr [BP + -0xa],AX
1008:da42  c746f80000       MOV word ptr [BP + -0x8],0x0
LAB_1008_da47:
1008:da47  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:da4b  754b             JNZ 0x1008:da98
1008:da4d  8e4608           MOV ES,word ptr [BP + 0x8]
1008:da50  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:da54  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:da58  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:da5d  7306             JNC 0x1008:da65
1008:da5f  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_da65:
1008:da65  8bd8             MOV BX,AX
1008:da67  8ec2             MOV ES,DX
1008:da69  268a07           MOV AL,byte ptr ES:[BX]
1008:da6c  8846fe           MOV byte ptr [BP + -0x2],AL
1008:da6f  8e4608           MOV ES,word ptr [BP + 0x8]
1008:da72  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:da76  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:da7a  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:da7f  7306             JNC 0x1008:da87
1008:da81  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_da87:
1008:da87  8ec2             MOV ES,DX
1008:da89  8bd8             MOV BX,AX
1008:da8b  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:da8e  268a27           MOV AH,byte ptr ES:[BX]
1008:da91  99               CWD
1008:da92  8946f6           MOV word ptr [BP + -0xa],AX
1008:da95  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1008_da98:
1008:da98  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:da9c  750f             JNZ 0x1008:daad
1008:da9e  ff7608           PUSH word ptr [BP + 0x8]
1008:daa1  57               PUSH DI
1008:daa2  9a52d10810       CALLF 0x1008:d152
1008:daa7  8946f6           MOV word ptr [BP + -0xa],AX
1008:daaa  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1008_daad:
1008:daad  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:dab1  7519             JNZ 0x1008:dacc
1008:dab3  8d46fa           LEA AX,[BP + -0x6]
1008:dab6  16               PUSH SS
1008:dab7  50               PUSH AX
1008:dab8  ff7608           PUSH word ptr [BP + 0x8]
1008:dabb  57               PUSH DI
1008:dabc  9a5ad20810       CALLF 0x1008:d25a
1008:dac1  8b46fa           MOV AX,word ptr [BP + -0x6]
1008:dac4  8946f6           MOV word ptr [BP + -0xa],AX
1008:dac7  c746f80000       MOV word ptr [BP + -0x8],0x0
LAB_1008_dacc:
1008:dacc  8b46f6           MOV AX,word ptr [BP + -0xa]
1008:dacf  8e4608           MOV ES,word ptr [BP + 0x8]
1008:dad2  2689454e         MOV word ptr ES:[DI + 0x4e],AX
LAB_1008_dad6:
1008:dad6  ff46fc           INC word ptr [BP + -0x4]
1008:dad9  e98200           JMP 0x1008:db5e
LAB_1008_dadc:
1008:dadc  33f6             XOR SI,SI
1008:dade  8e4608           MOV ES,word ptr [BP + 0x8]
1008:dae1  26c45d2e         LES BX,ES:[DI + 0x2e]
1008:dae5  26803f9b         CMP byte ptr ES:[BX],0x9b
1008:dae9  7431             JZ 0x1008:db1c
LAB_1008_daeb:
1008:daeb  83fe0d           CMP SI,0xd
1008:daee  732c             JNC 0x1008:db1c
1008:daf0  8e4608           MOV ES,word ptr [BP + 0x8]
1008:daf3  26c45d2e         LES BX,ES:[DI + 0x2e]
1008:daf7  268a07           MOV AL,byte ptr ES:[BX]
1008:dafa  8bdf             MOV BX,DI
1008:dafc  8e4608           MOV ES,word ptr [BP + 0x8]
1008:daff  26884040         MOV byte ptr ES:[BX + SI + 0x40],AL
1008:db03  46               INC SI
1008:db04  2683472e01       ADD word ptr ES:[BX + 0x2e],0x1
1008:db09  1bc0             SBB AX,AX
1008:db0b  256c00           AND AX,0x6c
1008:db0e  26014730         ADD word ptr ES:[BX + 0x30],AX
1008:db12  26c45f2e         LES BX,ES:[BX + 0x2e]
1008:db16  26803f9b         CMP byte ptr ES:[BX],0x9b
1008:db1a  75cf             JNZ 0x1008:daeb
LAB_1008_db1c:
1008:db1c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:db1f  26c45d2e         LES BX,ES:[DI + 0x2e]
1008:db23  26803f9b         CMP byte ptr ES:[BX],0x9b
1008:db27  751b             JNZ 0x1008:db44
1008:db29  8bdf             MOV BX,DI
1008:db2b  8e4608           MOV ES,word ptr [BP + 0x8]
1008:db2e  26c6404000       MOV byte ptr ES:[BX + SI + 0x40],0x0
1008:db33  2683472e01       ADD word ptr ES:[BX + 0x2e],0x1
1008:db38  1bc0             SBB AX,AX
1008:db3a  256c00           AND AX,0x6c
1008:db3d  26014730         ADD word ptr ES:[BX + 0x30],AX
1008:db41  eb1b             JMP 0x1008:db5e
LAB_1008_db44:
1008:db44  833e740200       CMP word ptr [0x274],0x0
1008:db49  7413             JZ 0x1008:db5e
1008:db4b  6a00             PUSH 0x0
1008:db4d  681010           PUSH 0x1010
1008:db50  68ec27           PUSH 0x27ec
LAB_1008_db53:
1008:db53  666a00           PUSH 0x0
1008:db56  681020           PUSH 0x2010
1008:db59  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_db5e:
1008:db5e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:db61  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:db65  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:db69  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:db6e  7306             JNC 0x1008:db76
1008:db70  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_db76:
1008:db76  8bd8             MOV BX,AX
1008:db78  8ec2             MOV ES,DX
1008:db7a  268a07           MOV AL,byte ptr ES:[BX]
1008:db7d  8846fe           MOV byte ptr [BP + -0x2],AL
1008:db80  8846ff           MOV byte ptr [BP + -0x1],AL
1008:db83  3cfe             CMP AL,0xfe
1008:db85  0f85cffc         JNZ 0x1008:d858
LAB_1008_db89:
1008:db89  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:db8d  7517             JNZ 0x1008:dba6
1008:db8f  ba0100           MOV DX,0x1
1008:db92  eb14             JMP 0x1008:dba8
LAB_1008_db94:
1008:db94  833e740200       CMP word ptr [0x274],0x0
1008:db99  7435             JZ 0x1008:dbd0
1008:db9b  6a00             PUSH 0x0
1008:db9d  681010           PUSH 0x1010
1008:dba0  685228           PUSH 0x2852
1008:dba3  eb20             JMP 0x1008:dbc5
LAB_1008_dba6:
1008:dba6  33d2             XOR DX,DX
LAB_1008_dba8:
1008:dba8  0bd2             OR DX,DX
1008:dbaa  740a             JZ 0x1008:dbb6
1008:dbac  b80100           MOV AX,0x1
1008:dbaf  5e               POP SI
1008:dbb0  5f               POP DI
1008:dbb1  c9               LEAVE
1008:dbb2  ca0400           RETF 0x4
LAB_1008_dbb6:
1008:dbb6  833e740200       CMP word ptr [0x274],0x0
1008:dbbb  7413             JZ 0x1008:dbd0
1008:dbbd  6a00             PUSH 0x0
1008:dbbf  681010           PUSH 0x1010
1008:dbc2  687428           PUSH 0x2874
LAB_1008_dbc5:
1008:dbc5  666a00           PUSH 0x0
1008:dbc8  681020           PUSH 0x2010
1008:dbcb  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_dbd0:
1008:dbd0  33c0             XOR AX,AX
1008:dbd2  5e               POP SI
1008:dbd3  5f               POP DI
1008:dbd4  c9               LEAVE
1008:dbd5  ca0400           RETF 0x4

; ==== LoadDropCmnd ====
1008:dbd8  c80a0000         ENTER 0xa,0x0
1008:dbdc  57               PUSH DI
1008:dbdd  56               PUSH SI
1008:dbde  8b7606           MOV SI,word ptr [BP + 0x6]
1008:dbe1  6633c0           XOR EAX,EAX
1008:dbe4  8bde             MOV BX,SI
1008:dbe6  8b5608           MOV DX,word ptr [BP + 0x8]
1008:dbe9  83c33e           ADD BX,0x3e
1008:dbec  66b906000000     MOV ECX,0x6
1008:dbf2  8bfb             MOV DI,BX
1008:dbf4  8ec2             MOV ES,DX
1008:dbf6  f366ab           STOSD.REP ES:DI
1008:dbf9  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:dbfd  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:dc01  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:dc06  7306             JNC 0x1008:dc0e
1008:dc08  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_dc0e:
1008:dc0e  8bd8             MOV BX,AX
1008:dc10  8ec2             MOV ES,DX
1008:dc12  268a07           MOV AL,byte ptr ES:[BX]
1008:dc15  8846ff           MOV byte ptr [BP + -0x1],AL
1008:dc18  3cfe             CMP AL,0xfe
1008:dc1a  0f841302         JZ 0x1008:de31
LAB_1008_dc1e:
1008:dc1e  807effff         CMP byte ptr [BP + -0x1],0xff
1008:dc22  7428             JZ 0x1008:dc4c
1008:dc24  8e4608           MOV ES,word ptr [BP + 0x8]
1008:dc27  6626ff742a       PUSH dword ptr ES:[SI + 0x2a]
1008:dc2c  6626ff742e       PUSH dword ptr ES:[SI + 0x2e]
1008:dc31  9aa6070010       CALLF 0x1000:07a6
1008:dc36  8e4608           MOV ES,word ptr [BP + 0x8]
1008:dc39  263b5434         CMP DX,word ptr ES:[SI + 0x34]
1008:dc3d  770d             JA 0x1008:dc4c
1008:dc3f  7206             JC 0x1008:dc47
1008:dc41  263b4432         CMP AX,word ptr ES:[SI + 0x32]
1008:dc45  7305             JNC 0x1008:dc4c
LAB_1008_dc47:
1008:dc47  33d2             XOR DX,DX
1008:dc49  eb04             JMP 0x1008:dc4f
LAB_1008_dc4c:
1008:dc4c  ba0100           MOV DX,0x1
LAB_1008_dc4f:
1008:dc4f  0bd2             OR DX,DX
1008:dc51  0f85e701         JNZ 0x1008:de3c
1008:dc55  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:dc59  721f             JC 0x1008:dc7a
1008:dc5b  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:dc5f  7719             JA 0x1008:dc7a
LAB_1008_dc61:
1008:dc61  c646fe03         MOV byte ptr [BP + -0x2],0x3
LAB_1008_dc65:
1008:dc65  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:dc68  2ae4             SUB AH,AH
1008:dc6a  2d0300           SUB AX,0x3
1008:dc6d  745f             JZ 0x1008:dcce
1008:dc6f  2d0400           SUB AX,0x4
1008:dc72  0f843401         JZ 0x1008:ddaa
1008:dc76  e9e501           JMP 0x1008:de5e
LAB_1008_dc7a:
1008:dc7a  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:dc7e  74e1             JZ 0x1008:dc61
1008:dc80  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:dc84  74db             JZ 0x1008:dc61
1008:dc86  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:dc8a  74d5             JZ 0x1008:dc61
1008:dc8c  807eff91         CMP byte ptr [BP + -0x1],0x91
1008:dc90  7436             JZ 0x1008:dcc8
1008:dc92  807eff92         CMP byte ptr [BP + -0x1],0x92
1008:dc96  7430             JZ 0x1008:dcc8
1008:dc98  807eff9a         CMP byte ptr [BP + -0x1],0x9a
1008:dc9c  7506             JNZ 0x1008:dca4
1008:dc9e  c646fe05         MOV byte ptr [BP + -0x2],0x5
1008:dca2  ebc1             JMP 0x1008:dc65
LAB_1008_dca4:
1008:dca4  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:dca8  74b7             JZ 0x1008:dc61
1008:dcaa  807eff90         CMP byte ptr [BP + -0x1],0x90
1008:dcae  7506             JNZ 0x1008:dcb6
1008:dcb0  c646fe07         MOV byte ptr [BP + -0x2],0x7
1008:dcb4  ebaf             JMP 0x1008:dc65
LAB_1008_dcb6:
1008:dcb6  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:dcba  7504             JNZ 0x1008:dcc0
1008:dcbc  b001             MOV AL,0x1
1008:dcbe  eb02             JMP 0x1008:dcc2
LAB_1008_dcc0:
1008:dcc0  32c0             XOR AL,AL
LAB_1008_dcc2:
1008:dcc2  8846fe           MOV byte ptr [BP + -0x2],AL
1008:dcc5  eb9e             JMP 0x1008:dc65
LAB_1008_dcc8:
1008:dcc8  c646fe04         MOV byte ptr [BP + -0x2],0x4
1008:dccc  eb97             JMP 0x1008:dc65
LAB_1008_dcce:
1008:dcce  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:dcd2  7215             JC 0x1008:dce9
1008:dcd4  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:dcd8  770f             JA 0x1008:dce9
1008:dcda  8a46ff           MOV AL,byte ptr [BP + -0x1]
1008:dcdd  2ae4             SUB AH,AH
1008:dcdf  2d8000           SUB AX,0x80
1008:dce2  99               CWD
1008:dce3  8946f6           MOV word ptr [BP + -0xa],AX
1008:dce6  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1008_dce9:
1008:dce9  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:dced  7529             JNZ 0x1008:dd18
1008:dcef  8e4608           MOV ES,word ptr [BP + 0x8]
1008:dcf2  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:dcf6  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:dcfa  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:dcff  7306             JNC 0x1008:dd07
1008:dd01  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_dd07:
1008:dd07  8bd8             MOV BX,AX
1008:dd09  8ec2             MOV ES,DX
1008:dd0b  268a07           MOV AL,byte ptr ES:[BX]
1008:dd0e  2ae4             SUB AH,AH
1008:dd10  8946f6           MOV word ptr [BP + -0xa],AX
1008:dd13  c746f80000       MOV word ptr [BP + -0x8],0x0
LAB_1008_dd18:
1008:dd18  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:dd1c  754b             JNZ 0x1008:dd69
1008:dd1e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:dd21  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:dd25  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:dd29  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:dd2e  7306             JNC 0x1008:dd36
1008:dd30  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_dd36:
1008:dd36  8bd8             MOV BX,AX
1008:dd38  8ec2             MOV ES,DX
1008:dd3a  268a07           MOV AL,byte ptr ES:[BX]
1008:dd3d  8846fe           MOV byte ptr [BP + -0x2],AL
1008:dd40  8e4608           MOV ES,word ptr [BP + 0x8]
1008:dd43  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:dd47  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:dd4b  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:dd50  7306             JNC 0x1008:dd58
1008:dd52  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_dd58:
1008:dd58  8ec2             MOV ES,DX
1008:dd5a  8bd8             MOV BX,AX
1008:dd5c  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:dd5f  268a27           MOV AH,byte ptr ES:[BX]
1008:dd62  99               CWD
1008:dd63  8946f6           MOV word ptr [BP + -0xa],AX
1008:dd66  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1008_dd69:
1008:dd69  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:dd6d  750f             JNZ 0x1008:dd7e
1008:dd6f  ff7608           PUSH word ptr [BP + 0x8]
1008:dd72  56               PUSH SI
1008:dd73  9a52d10810       CALLF 0x1008:d152
1008:dd78  8946f6           MOV word ptr [BP + -0xa],AX
1008:dd7b  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1008_dd7e:
1008:dd7e  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:dd82  7519             JNZ 0x1008:dd9d
1008:dd84  8d46fc           LEA AX,[BP + -0x4]
1008:dd87  16               PUSH SS
1008:dd88  50               PUSH AX
1008:dd89  ff7608           PUSH word ptr [BP + 0x8]
1008:dd8c  56               PUSH SI
1008:dd8d  9a5ad20810       CALLF 0x1008:d25a
1008:dd92  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:dd95  8946f6           MOV word ptr [BP + -0xa],AX
1008:dd98  c746f80000       MOV word ptr [BP + -0x8],0x0
LAB_1008_dd9d:
1008:dd9d  8b46f6           MOV AX,word ptr [BP + -0xa]
1008:dda0  8e4608           MOV ES,word ptr [BP + 0x8]
1008:dda3  2689443e         MOV word ptr ES:[SI + 0x3e],AX
1008:dda7  eb5d             JMP 0x1008:de06
LAB_1008_ddaa:
1008:ddaa  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ddad  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:ddb1  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:ddb5  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:ddba  7306             JNC 0x1008:ddc2
1008:ddbc  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_ddc2:
1008:ddc2  8bd8             MOV BX,AX
1008:ddc4  8ec2             MOV ES,DX
1008:ddc6  268a07           MOV AL,byte ptr ES:[BX]
1008:ddc9  8846ff           MOV byte ptr [BP + -0x1],AL
1008:ddcc  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ddcf  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:ddd3  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:ddd7  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:dddc  7306             JNC 0x1008:dde4
1008:ddde  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_dde4:
1008:dde4  8bd8             MOV BX,AX
1008:dde6  8ec2             MOV ES,DX
1008:dde8  268a07           MOV AL,byte ptr ES:[BX]
1008:ddeb  8846fe           MOV byte ptr [BP + -0x2],AL
1008:ddee  8a4eff           MOV CL,byte ptr [BP + -0x1]
1008:ddf1  8ae8             MOV CH,AL
1008:ddf3  894efc           MOV word ptr [BP + -0x4],CX
1008:ddf6  894efa           MOV word ptr [BP + -0x6],CX
1008:ddf9  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ddfc  26894c40         MOV word ptr ES:[SI + 0x40],CX
1008:de00  26c744420000     MOV word ptr ES:[SI + 0x42],0x0
LAB_1008_de06:
1008:de06  8e4608           MOV ES,word ptr [BP + 0x8]
1008:de09  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:de0d  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:de11  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:de16  7306             JNC 0x1008:de1e
1008:de18  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_de1e:
1008:de1e  8bd8             MOV BX,AX
1008:de20  8ec2             MOV ES,DX
1008:de22  268a07           MOV AL,byte ptr ES:[BX]
1008:de25  8846fe           MOV byte ptr [BP + -0x2],AL
1008:de28  8846ff           MOV byte ptr [BP + -0x1],AL
1008:de2b  3cfe             CMP AL,0xfe
1008:de2d  0f85edfd         JNZ 0x1008:dc1e
LAB_1008_de31:
1008:de31  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:de35  7517             JNZ 0x1008:de4e
1008:de37  ba0100           MOV DX,0x1
1008:de3a  eb14             JMP 0x1008:de50
LAB_1008_de3c:
1008:de3c  833e740200       CMP word ptr [0x274],0x0
1008:de41  7435             JZ 0x1008:de78
1008:de43  6a00             PUSH 0x0
1008:de45  681010           PUSH 0x1010
1008:de48  68d228           PUSH 0x28d2
1008:de4b  eb20             JMP 0x1008:de6d
LAB_1008_de4e:
1008:de4e  33d2             XOR DX,DX
LAB_1008_de50:
1008:de50  0bd2             OR DX,DX
1008:de52  740a             JZ 0x1008:de5e
1008:de54  b80100           MOV AX,0x1
1008:de57  5e               POP SI
1008:de58  5f               POP DI
1008:de59  c9               LEAVE
1008:de5a  ca0400           RETF 0x4
LAB_1008_de5e:
1008:de5e  833e740200       CMP word ptr [0x274],0x0
1008:de63  7413             JZ 0x1008:de78
1008:de65  6a00             PUSH 0x0
1008:de67  681010           PUSH 0x1010
1008:de6a  68f828           PUSH 0x28f8
LAB_1008_de6d:
1008:de6d  666a00           PUSH 0x0
1008:de70  681020           PUSH 0x2010
1008:de73  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_de78:
1008:de78  33c0             XOR AX,AX
1008:de7a  5e               POP SI
1008:de7b  5f               POP DI
1008:de7c  c9               LEAVE
1008:de7d  ca0400           RETF 0x4

; ==== LoadBackCmnd ====
1008:de80  c8020000         ENTER 0x2,0x0
1008:de84  57               PUSH DI
1008:de85  56               PUSH SI
1008:de86  8b7606           MOV SI,word ptr [BP + 0x6]
1008:de89  6633c0           XOR EAX,EAX
1008:de8c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:de8f  66b906000000     MOV ECX,0x6
1008:de95  8d7c3e           LEA DI,[SI + 0x3e]
1008:de98  f366ab           STOSD.REP ES:DI
1008:de9b  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:de9f  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:dea3  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:dea8  7306             JNC 0x1008:deb0
1008:deaa  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_deb0:
1008:deb0  8bd8             MOV BX,AX
1008:deb2  8ec2             MOV ES,DX
1008:deb4  268a07           MOV AL,byte ptr ES:[BX]
1008:deb7  8846ff           MOV byte ptr [BP + -0x1],AL
1008:deba  3cfe             CMP AL,0xfe
1008:debc  0f845701         JZ 0x1008:e017
1008:dec0  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1008_dec3:
1008:dec3  807effff         CMP byte ptr [BP + -0x1],0xff
1008:dec7  7427             JZ 0x1008:def0
1008:dec9  8e4608           MOV ES,word ptr [BP + 0x8]
1008:decc  6626ff752a       PUSH dword ptr ES:[DI + 0x2a]
1008:ded1  6626ff752e       PUSH dword ptr ES:[DI + 0x2e]
1008:ded6  9aa6070010       CALLF 0x1000:07a6
1008:dedb  8e4608           MOV ES,word ptr [BP + 0x8]
1008:dede  263b5534         CMP DX,word ptr ES:[DI + 0x34]
1008:dee2  770c             JA 0x1008:def0
1008:dee4  7206             JC 0x1008:deec
1008:dee6  263b4532         CMP AX,word ptr ES:[DI + 0x32]
1008:deea  7304             JNC 0x1008:def0
LAB_1008_deec:
1008:deec  33d2             XOR DX,DX
1008:deee  eb03             JMP 0x1008:def3
LAB_1008_def0:
1008:def0  ba0100           MOV DX,0x1
LAB_1008_def3:
1008:def3  0bd2             OR DX,DX
1008:def5  0f852901         JNZ 0x1008:e022
1008:def9  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:defd  7217             JC 0x1008:df16
1008:deff  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:df03  7711             JA 0x1008:df16
LAB_1008_df05:
1008:df05  c646fe03         MOV byte ptr [BP + -0x2],0x3
LAB_1008_df09:
1008:df09  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:df0c  2ae4             SUB AH,AH
1008:df0e  2d0500           SUB AX,0x5
1008:df11  7457             JZ 0x1008:df6a
1008:df13  e92c01           JMP 0x1008:e042
LAB_1008_df16:
1008:df16  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:df1a  74e9             JZ 0x1008:df05
1008:df1c  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:df20  74e3             JZ 0x1008:df05
1008:df22  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:df26  74dd             JZ 0x1008:df05
1008:df28  807eff91         CMP byte ptr [BP + -0x1],0x91
1008:df2c  7436             JZ 0x1008:df64
1008:df2e  807eff92         CMP byte ptr [BP + -0x1],0x92
1008:df32  7430             JZ 0x1008:df64
1008:df34  807eff9a         CMP byte ptr [BP + -0x1],0x9a
1008:df38  7506             JNZ 0x1008:df40
1008:df3a  c646fe05         MOV byte ptr [BP + -0x2],0x5
1008:df3e  ebc9             JMP 0x1008:df09
LAB_1008_df40:
1008:df40  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:df44  74bf             JZ 0x1008:df05
1008:df46  807eff90         CMP byte ptr [BP + -0x1],0x90
1008:df4a  7506             JNZ 0x1008:df52
1008:df4c  c646fe07         MOV byte ptr [BP + -0x2],0x7
1008:df50  ebb7             JMP 0x1008:df09
LAB_1008_df52:
1008:df52  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:df56  7504             JNZ 0x1008:df5c
1008:df58  b001             MOV AL,0x1
1008:df5a  eb02             JMP 0x1008:df5e
LAB_1008_df5c:
1008:df5c  32c0             XOR AL,AL
LAB_1008_df5e:
1008:df5e  8846fe           MOV byte ptr [BP + -0x2],AL
1008:df61  eba6             JMP 0x1008:df09
LAB_1008_df64:
1008:df64  c646fe04         MOV byte ptr [BP + -0x2],0x4
1008:df68  eb9f             JMP 0x1008:df09
LAB_1008_df6a:
1008:df6a  33f6             XOR SI,SI
1008:df6c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:df6f  26c45d2e         LES BX,ES:[DI + 0x2e]
1008:df73  26803f9b         CMP byte ptr ES:[BX],0x9b
1008:df77  7431             JZ 0x1008:dfaa
LAB_1008_df79:
1008:df79  83fe0d           CMP SI,0xd
1008:df7c  732c             JNC 0x1008:dfaa
1008:df7e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:df81  26c45d2e         LES BX,ES:[DI + 0x2e]
1008:df85  268a07           MOV AL,byte ptr ES:[BX]
1008:df88  8bdf             MOV BX,DI
1008:df8a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:df8d  2688403e         MOV byte ptr ES:[BX + SI + 0x3e],AL
1008:df91  46               INC SI
1008:df92  2683472e01       ADD word ptr ES:[BX + 0x2e],0x1
1008:df97  1bc0             SBB AX,AX
1008:df99  256c00           AND AX,0x6c
1008:df9c  26014730         ADD word ptr ES:[BX + 0x30],AX
1008:dfa0  26c45f2e         LES BX,ES:[BX + 0x2e]
1008:dfa4  26803f9b         CMP byte ptr ES:[BX],0x9b
1008:dfa8  75cf             JNZ 0x1008:df79
LAB_1008_dfaa:
1008:dfaa  8e4608           MOV ES,word ptr [BP + 0x8]
1008:dfad  26c45d2e         LES BX,ES:[DI + 0x2e]
1008:dfb1  26803f9b         CMP byte ptr ES:[BX],0x9b
1008:dfb5  751b             JNZ 0x1008:dfd2
1008:dfb7  8bdf             MOV BX,DI
1008:dfb9  8e4608           MOV ES,word ptr [BP + 0x8]
1008:dfbc  26c6403e00       MOV byte ptr ES:[BX + SI + 0x3e],0x0
1008:dfc1  2683472e01       ADD word ptr ES:[BX + 0x2e],0x1
1008:dfc6  1bc0             SBB AX,AX
1008:dfc8  256c00           AND AX,0x6c
1008:dfcb  26014730         ADD word ptr ES:[BX + 0x30],AX
1008:dfcf  eb1b             JMP 0x1008:dfec
LAB_1008_dfd2:
1008:dfd2  833e740200       CMP word ptr [0x274],0x0
1008:dfd7  7413             JZ 0x1008:dfec
1008:dfd9  6a00             PUSH 0x0
1008:dfdb  681010           PUSH 0x1010
1008:dfde  68ec27           PUSH 0x27ec
1008:dfe1  666a00           PUSH 0x0
1008:dfe4  681020           PUSH 0x2010
1008:dfe7  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_dfec:
1008:dfec  8e4608           MOV ES,word ptr [BP + 0x8]
1008:dfef  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:dff3  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:dff7  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:dffc  7306             JNC 0x1008:e004
1008:dffe  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_e004:
1008:e004  8bd8             MOV BX,AX
1008:e006  8ec2             MOV ES,DX
1008:e008  268a07           MOV AL,byte ptr ES:[BX]
1008:e00b  8846fe           MOV byte ptr [BP + -0x2],AL
1008:e00e  8846ff           MOV byte ptr [BP + -0x1],AL
1008:e011  3cfe             CMP AL,0xfe
1008:e013  0f85acfe         JNZ 0x1008:dec3
LAB_1008_e017:
1008:e017  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:e01b  7517             JNZ 0x1008:e034
1008:e01d  ba0100           MOV DX,0x1
1008:e020  eb14             JMP 0x1008:e036
LAB_1008_e022:
1008:e022  833e740200       CMP word ptr [0x274],0x0
1008:e027  7433             JZ 0x1008:e05c
1008:e029  6a00             PUSH 0x0
1008:e02b  681010           PUSH 0x1010
1008:e02e  681829           PUSH 0x2918
1008:e031  eb1e             JMP 0x1008:e051
LAB_1008_e034:
1008:e034  33d2             XOR DX,DX
LAB_1008_e036:
1008:e036  0bd2             OR DX,DX
1008:e038  7408             JZ 0x1008:e042
1008:e03a  b001             MOV AL,0x1
1008:e03c  5e               POP SI
1008:e03d  5f               POP DI
1008:e03e  c9               LEAVE
1008:e03f  ca0400           RETF 0x4
LAB_1008_e042:
1008:e042  833e740200       CMP word ptr [0x274],0x0
1008:e047  7413             JZ 0x1008:e05c
1008:e049  6a00             PUSH 0x0
1008:e04b  681010           PUSH 0x1010
1008:e04e  683a29           PUSH 0x293a
LAB_1008_e051:
1008:e051  666a00           PUSH 0x0
1008:e054  681020           PUSH 0x2010
1008:e057  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_e05c:
1008:e05c  32c0             XOR AL,AL
1008:e05e  5e               POP SI
1008:e05f  5f               POP DI
1008:e060  c9               LEAVE
1008:e061  ca0400           RETF 0x4

; ==== LoadShowCmnd ====
1008:e064  c8060000         ENTER 0x6,0x0
1008:e068  57               PUSH DI
1008:e069  56               PUSH SI
1008:e06a  8b7606           MOV SI,word ptr [BP + 0x6]
1008:e06d  6633c0           XOR EAX,EAX
1008:e070  8bde             MOV BX,SI
1008:e072  8b5608           MOV DX,word ptr [BP + 0x8]
1008:e075  83c33e           ADD BX,0x3e
1008:e078  66b906000000     MOV ECX,0x6
1008:e07e  8bfb             MOV DI,BX
1008:e080  8ec2             MOV ES,DX
1008:e082  f366ab           STOSD.REP ES:DI
1008:e085  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e089  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e08d  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e092  7306             JNC 0x1008:e09a
1008:e094  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e09a:
1008:e09a  8bd8             MOV BX,AX
1008:e09c  8ec2             MOV ES,DX
1008:e09e  268a07           MOV AL,byte ptr ES:[BX]
1008:e0a1  8846ff           MOV byte ptr [BP + -0x1],AL
1008:e0a4  3cfe             CMP AL,0xfe
1008:e0a6  0f842901         JZ 0x1008:e1d3
LAB_1008_e0aa:
1008:e0aa  807effff         CMP byte ptr [BP + -0x1],0xff
1008:e0ae  7428             JZ 0x1008:e0d8
1008:e0b0  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e0b3  6626ff742a       PUSH dword ptr ES:[SI + 0x2a]
1008:e0b8  6626ff742e       PUSH dword ptr ES:[SI + 0x2e]
1008:e0bd  9aa6070010       CALLF 0x1000:07a6
1008:e0c2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e0c5  263b5434         CMP DX,word ptr ES:[SI + 0x34]
1008:e0c9  770d             JA 0x1008:e0d8
1008:e0cb  7206             JC 0x1008:e0d3
1008:e0cd  263b4432         CMP AX,word ptr ES:[SI + 0x32]
1008:e0d1  7305             JNC 0x1008:e0d8
LAB_1008_e0d3:
1008:e0d3  33d2             XOR DX,DX
1008:e0d5  eb04             JMP 0x1008:e0db
LAB_1008_e0d8:
1008:e0d8  ba0100           MOV DX,0x1
LAB_1008_e0db:
1008:e0db  0bd2             OR DX,DX
1008:e0dd  0f85fd00         JNZ 0x1008:e1de
1008:e0e1  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:e0e5  7217             JC 0x1008:e0fe
1008:e0e7  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:e0eb  7711             JA 0x1008:e0fe
LAB_1008_e0ed:
1008:e0ed  c646fe03         MOV byte ptr [BP + -0x2],0x3
LAB_1008_e0f1:
1008:e0f1  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:e0f4  2ae4             SUB AH,AH
1008:e0f6  2d0700           SUB AX,0x7
1008:e0f9  7457             JZ 0x1008:e152
1008:e0fb  e90001           JMP 0x1008:e1fe
LAB_1008_e0fe:
1008:e0fe  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:e102  74e9             JZ 0x1008:e0ed
1008:e104  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:e108  74e3             JZ 0x1008:e0ed
1008:e10a  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:e10e  74dd             JZ 0x1008:e0ed
1008:e110  807eff91         CMP byte ptr [BP + -0x1],0x91
1008:e114  7436             JZ 0x1008:e14c
1008:e116  807eff92         CMP byte ptr [BP + -0x1],0x92
1008:e11a  7430             JZ 0x1008:e14c
1008:e11c  807eff9a         CMP byte ptr [BP + -0x1],0x9a
1008:e120  7506             JNZ 0x1008:e128
1008:e122  c646fe05         MOV byte ptr [BP + -0x2],0x5
1008:e126  ebc9             JMP 0x1008:e0f1
LAB_1008_e128:
1008:e128  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:e12c  74bf             JZ 0x1008:e0ed
1008:e12e  807eff90         CMP byte ptr [BP + -0x1],0x90
1008:e132  7506             JNZ 0x1008:e13a
1008:e134  c646fe07         MOV byte ptr [BP + -0x2],0x7
1008:e138  ebb7             JMP 0x1008:e0f1
LAB_1008_e13a:
1008:e13a  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:e13e  7504             JNZ 0x1008:e144
1008:e140  b001             MOV AL,0x1
1008:e142  eb02             JMP 0x1008:e146
LAB_1008_e144:
1008:e144  32c0             XOR AL,AL
LAB_1008_e146:
1008:e146  8846fe           MOV byte ptr [BP + -0x2],AL
1008:e149  eba6             JMP 0x1008:e0f1
LAB_1008_e14c:
1008:e14c  c646fe04         MOV byte ptr [BP + -0x2],0x4
1008:e150  eb9f             JMP 0x1008:e0f1
LAB_1008_e152:
1008:e152  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e155  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e159  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e15d  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e162  7306             JNC 0x1008:e16a
1008:e164  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e16a:
1008:e16a  8bd8             MOV BX,AX
1008:e16c  8ec2             MOV ES,DX
1008:e16e  268a07           MOV AL,byte ptr ES:[BX]
1008:e171  8846ff           MOV byte ptr [BP + -0x1],AL
1008:e174  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e177  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e17b  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e17f  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e184  7306             JNC 0x1008:e18c
1008:e186  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e18c:
1008:e18c  8bd8             MOV BX,AX
1008:e18e  8ec2             MOV ES,DX
1008:e190  268a07           MOV AL,byte ptr ES:[BX]
1008:e193  8846fe           MOV byte ptr [BP + -0x2],AL
1008:e196  8a4eff           MOV CL,byte ptr [BP + -0x1]
1008:e199  8ae8             MOV CH,AL
1008:e19b  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e19e  26894c3e         MOV word ptr ES:[SI + 0x3e],CX
1008:e1a2  26c744400000     MOV word ptr ES:[SI + 0x40],0x0
1008:e1a8  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e1ab  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e1af  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e1b3  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e1b8  7306             JNC 0x1008:e1c0
1008:e1ba  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e1c0:
1008:e1c0  8bd8             MOV BX,AX
1008:e1c2  8ec2             MOV ES,DX
1008:e1c4  268a07           MOV AL,byte ptr ES:[BX]
1008:e1c7  8846fe           MOV byte ptr [BP + -0x2],AL
1008:e1ca  8846ff           MOV byte ptr [BP + -0x1],AL
1008:e1cd  3cfe             CMP AL,0xfe
1008:e1cf  0f85d7fe         JNZ 0x1008:e0aa
LAB_1008_e1d3:
1008:e1d3  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:e1d7  7517             JNZ 0x1008:e1f0
1008:e1d9  ba0100           MOV DX,0x1
1008:e1dc  eb14             JMP 0x1008:e1f2
LAB_1008_e1de:
1008:e1de  833e740200       CMP word ptr [0x274],0x0
1008:e1e3  7433             JZ 0x1008:e218
1008:e1e5  6a00             PUSH 0x0
1008:e1e7  681010           PUSH 0x1010
1008:e1ea  685a29           PUSH 0x295a
1008:e1ed  eb1e             JMP 0x1008:e20d
LAB_1008_e1f0:
1008:e1f0  33d2             XOR DX,DX
LAB_1008_e1f2:
1008:e1f2  0bd2             OR DX,DX
1008:e1f4  7408             JZ 0x1008:e1fe
1008:e1f6  b001             MOV AL,0x1
1008:e1f8  5e               POP SI
1008:e1f9  5f               POP DI
1008:e1fa  c9               LEAVE
1008:e1fb  ca0400           RETF 0x4
LAB_1008_e1fe:
1008:e1fe  833e740200       CMP word ptr [0x274],0x0
1008:e203  7413             JZ 0x1008:e218
1008:e205  6a00             PUSH 0x0
1008:e207  681010           PUSH 0x1010
1008:e20a  687c29           PUSH 0x297c
LAB_1008_e20d:
1008:e20d  666a00           PUSH 0x0
1008:e210  681020           PUSH 0x2010
1008:e213  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_e218:
1008:e218  32c0             XOR AL,AL
1008:e21a  5e               POP SI
1008:e21b  5f               POP DI
1008:e21c  c9               LEAVE
1008:e21d  ca0400           RETF 0x4

; ==== LoadSpotCmnd ====
1008:e220  c80e0000         ENTER 0xe,0x0
1008:e224  57               PUSH DI
1008:e225  56               PUSH SI
1008:e226  8b7606           MOV SI,word ptr [BP + 0x6]
1008:e229  6633c0           XOR EAX,EAX
1008:e22c  8946fc           MOV word ptr [BP + -0x4],AX
1008:e22f  8bde             MOV BX,SI
1008:e231  8b5608           MOV DX,word ptr [BP + 0x8]
1008:e234  83c33e           ADD BX,0x3e
1008:e237  66b906000000     MOV ECX,0x6
1008:e23d  8bfb             MOV DI,BX
1008:e23f  8ec2             MOV ES,DX
1008:e241  f366ab           STOSD.REP ES:DI
1008:e244  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e248  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e24c  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e251  7306             JNC 0x1008:e259
1008:e253  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e259:
1008:e259  8bd8             MOV BX,AX
1008:e25b  8ec2             MOV ES,DX
1008:e25d  268a07           MOV AL,byte ptr ES:[BX]
1008:e260  8846ff           MOV byte ptr [BP + -0x1],AL
1008:e263  3cfe             CMP AL,0xfe
1008:e265  0f84d202         JZ 0x1008:e53b
1008:e269  8b7efc           MOV DI,word ptr [BP + -0x4]
LAB_1008_e26c:
1008:e26c  807effff         CMP byte ptr [BP + -0x1],0xff
1008:e270  7428             JZ 0x1008:e29a
1008:e272  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e275  6626ff742a       PUSH dword ptr ES:[SI + 0x2a]
1008:e27a  6626ff742e       PUSH dword ptr ES:[SI + 0x2e]
1008:e27f  9aa6070010       CALLF 0x1000:07a6
1008:e284  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e287  263b5434         CMP DX,word ptr ES:[SI + 0x34]
1008:e28b  770d             JA 0x1008:e29a
1008:e28d  7206             JC 0x1008:e295
1008:e28f  263b4432         CMP AX,word ptr ES:[SI + 0x32]
1008:e293  7305             JNC 0x1008:e29a
LAB_1008_e295:
1008:e295  33d2             XOR DX,DX
1008:e297  eb04             JMP 0x1008:e29d
LAB_1008_e29a:
1008:e29a  ba0100           MOV DX,0x1
LAB_1008_e29d:
1008:e29d  0bd2             OR DX,DX
1008:e29f  0f85a302         JNZ 0x1008:e546
1008:e2a3  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:e2a7  721d             JC 0x1008:e2c6
1008:e2a9  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:e2ad  7717             JA 0x1008:e2c6
LAB_1008_e2af:
1008:e2af  c646fe03         MOV byte ptr [BP + -0x2],0x3
LAB_1008_e2b3:
1008:e2b3  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:e2b6  2ae4             SUB AH,AH
1008:e2b8  2d0300           SUB AX,0x3
1008:e2bb  745d             JZ 0x1008:e31a
1008:e2bd  48               DEC AX
1008:e2be  0f84be01         JZ 0x1008:e480
1008:e2c2  e9a102           JMP 0x1008:e566
LAB_1008_e2c6:
1008:e2c6  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:e2ca  74e3             JZ 0x1008:e2af
1008:e2cc  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:e2d0  74dd             JZ 0x1008:e2af
1008:e2d2  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:e2d6  74d7             JZ 0x1008:e2af
1008:e2d8  807eff91         CMP byte ptr [BP + -0x1],0x91
1008:e2dc  7436             JZ 0x1008:e314
1008:e2de  807eff92         CMP byte ptr [BP + -0x1],0x92
1008:e2e2  7430             JZ 0x1008:e314
1008:e2e4  807eff9a         CMP byte ptr [BP + -0x1],0x9a
1008:e2e8  7506             JNZ 0x1008:e2f0
1008:e2ea  c646fe05         MOV byte ptr [BP + -0x2],0x5
1008:e2ee  ebc3             JMP 0x1008:e2b3
LAB_1008_e2f0:
1008:e2f0  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:e2f4  74b9             JZ 0x1008:e2af
1008:e2f6  807eff90         CMP byte ptr [BP + -0x1],0x90
1008:e2fa  7506             JNZ 0x1008:e302
1008:e2fc  c646fe07         MOV byte ptr [BP + -0x2],0x7
1008:e300  ebb1             JMP 0x1008:e2b3
LAB_1008_e302:
1008:e302  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:e306  7504             JNZ 0x1008:e30c
1008:e308  b001             MOV AL,0x1
1008:e30a  eb02             JMP 0x1008:e30e
LAB_1008_e30c:
1008:e30c  32c0             XOR AL,AL
LAB_1008_e30e:
1008:e30e  8846fe           MOV byte ptr [BP + -0x2],AL
1008:e311  eba0             JMP 0x1008:e2b3
LAB_1008_e314:
1008:e314  c646fe04         MOV byte ptr [BP + -0x2],0x4
1008:e318  eb99             JMP 0x1008:e2b3
LAB_1008_e31a:
1008:e31a  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:e31e  7215             JC 0x1008:e335
1008:e320  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:e324  770f             JA 0x1008:e335
1008:e326  8a46ff           MOV AL,byte ptr [BP + -0x1]
1008:e329  2ae4             SUB AH,AH
1008:e32b  2d8000           SUB AX,0x80
1008:e32e  99               CWD
1008:e32f  8946f2           MOV word ptr [BP + -0xe],AX
1008:e332  8956f4           MOV word ptr [BP + -0xc],DX
LAB_1008_e335:
1008:e335  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:e339  7529             JNZ 0x1008:e364
1008:e33b  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e33e  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e342  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e346  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e34b  7306             JNC 0x1008:e353
1008:e34d  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e353:
1008:e353  8bd8             MOV BX,AX
1008:e355  8ec2             MOV ES,DX
1008:e357  268a07           MOV AL,byte ptr ES:[BX]
1008:e35a  2ae4             SUB AH,AH
1008:e35c  8946f2           MOV word ptr [BP + -0xe],AX
1008:e35f  c746f40000       MOV word ptr [BP + -0xc],0x0
LAB_1008_e364:
1008:e364  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:e368  754b             JNZ 0x1008:e3b5
1008:e36a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e36d  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e371  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e375  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e37a  7306             JNC 0x1008:e382
1008:e37c  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e382:
1008:e382  8bd8             MOV BX,AX
1008:e384  8ec2             MOV ES,DX
1008:e386  268a07           MOV AL,byte ptr ES:[BX]
1008:e389  8846fe           MOV byte ptr [BP + -0x2],AL
1008:e38c  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e38f  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e393  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e397  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e39c  7306             JNC 0x1008:e3a4
1008:e39e  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e3a4:
1008:e3a4  8ec2             MOV ES,DX
1008:e3a6  8bd8             MOV BX,AX
1008:e3a8  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:e3ab  268a27           MOV AH,byte ptr ES:[BX]
1008:e3ae  99               CWD
1008:e3af  8946f2           MOV word ptr [BP + -0xe],AX
1008:e3b2  8956f4           MOV word ptr [BP + -0xc],DX
LAB_1008_e3b5:
1008:e3b5  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:e3b9  750f             JNZ 0x1008:e3ca
1008:e3bb  ff7608           PUSH word ptr [BP + 0x8]
1008:e3be  56               PUSH SI
1008:e3bf  9a52d10810       CALLF 0x1008:d152
1008:e3c4  8946f2           MOV word ptr [BP + -0xe],AX
1008:e3c7  8956f4           MOV word ptr [BP + -0xc],DX
LAB_1008_e3ca:
1008:e3ca  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:e3ce  7519             JNZ 0x1008:e3e9
1008:e3d0  8d46fa           LEA AX,[BP + -0x6]
1008:e3d3  16               PUSH SS
1008:e3d4  50               PUSH AX
1008:e3d5  ff7608           PUSH word ptr [BP + 0x8]
1008:e3d8  56               PUSH SI
1008:e3d9  9a5ad20810       CALLF 0x1008:d25a
1008:e3de  8b46fa           MOV AX,word ptr [BP + -0x6]
1008:e3e1  8946f2           MOV word ptr [BP + -0xe],AX
1008:e3e4  c746f40000       MOV word ptr [BP + -0xc],0x0
LAB_1008_e3e9:
1008:e3e9  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e3ec  0bff             OR DI,DI
1008:e3ee  7507             JNZ 0x1008:e3f7
1008:e3f0  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:e3f3  2689443e         MOV word ptr ES:[SI + 0x3e],AX
LAB_1008_e3f7:
1008:e3f7  83ff01           CMP DI,0x1
1008:e3fa  7507             JNZ 0x1008:e403
1008:e3fc  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:e3ff  26894440         MOV word ptr ES:[SI + 0x40],AX
LAB_1008_e403:
1008:e403  83ff02           CMP DI,0x2
1008:e406  7507             JNZ 0x1008:e40f
1008:e408  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:e40b  26894442         MOV word ptr ES:[SI + 0x42],AX
LAB_1008_e40f:
1008:e40f  83ff03           CMP DI,0x3
1008:e412  7507             JNZ 0x1008:e41b
1008:e414  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:e417  26894444         MOV word ptr ES:[SI + 0x44],AX
LAB_1008_e41b:
1008:e41b  83ff04           CMP DI,0x4
1008:e41e  7507             JNZ 0x1008:e427
1008:e420  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:e423  26894446         MOV word ptr ES:[SI + 0x46],AX
LAB_1008_e427:
1008:e427  83ff05           CMP DI,0x5
1008:e42a  7507             JNZ 0x1008:e433
1008:e42c  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:e42f  26894448         MOV word ptr ES:[SI + 0x48],AX
LAB_1008_e433:
1008:e433  83ff06           CMP DI,0x6
1008:e436  7507             JNZ 0x1008:e43f
1008:e438  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:e43b  2689444a         MOV word ptr ES:[SI + 0x4a],AX
LAB_1008_e43f:
1008:e43f  83ff07           CMP DI,0x7
1008:e442  7507             JNZ 0x1008:e44b
1008:e444  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:e447  2689444c         MOV word ptr ES:[SI + 0x4c],AX
LAB_1008_e44b:
1008:e44b  83ff08           CMP DI,0x8
1008:e44e  7507             JNZ 0x1008:e457
1008:e450  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:e453  2689444e         MOV word ptr ES:[SI + 0x4e],AX
LAB_1008_e457:
1008:e457  83ff09           CMP DI,0x9
1008:e45a  7507             JNZ 0x1008:e463
1008:e45c  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:e45f  26894450         MOV word ptr ES:[SI + 0x50],AX
LAB_1008_e463:
1008:e463  83ff0a           CMP DI,0xa
1008:e466  7507             JNZ 0x1008:e46f
1008:e468  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:e46b  26894452         MOV word ptr ES:[SI + 0x52],AX
LAB_1008_e46f:
1008:e46f  83ff0b           CMP DI,0xb
1008:e472  0f859900         JNZ 0x1008:e50f
1008:e476  8b46f2           MOV AX,word ptr [BP + -0xe]
1008:e479  26894454         MOV word ptr ES:[SI + 0x54],AX
1008:e47d  e98f00           JMP 0x1008:e50f
LAB_1008_e480:
1008:e480  807eff91         CMP byte ptr [BP + -0x1],0x91
1008:e484  752a             JNZ 0x1008:e4b0
1008:e486  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e489  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e48d  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e491  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e496  7306             JNC 0x1008:e49e
1008:e498  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e49e:
1008:e49e  8bd8             MOV BX,AX
1008:e4a0  8ec2             MOV ES,DX
1008:e4a2  268a07           MOV AL,byte ptr ES:[BX]
1008:e4a5  8846fe           MOV byte ptr [BP + -0x2],AL
1008:e4a8  8846fb           MOV byte ptr [BP + -0x5],AL
1008:e4ab  2ae4             SUB AH,AH
1008:e4ad  8946f6           MOV word ptr [BP + -0xa],AX
LAB_1008_e4b0:
1008:e4b0  807eff92         CMP byte ptr [BP + -0x1],0x92
1008:e4b4  754f             JNZ 0x1008:e505
1008:e4b6  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e4b9  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e4bd  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e4c1  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e4c6  7306             JNC 0x1008:e4ce
1008:e4c8  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e4ce:
1008:e4ce  8bd8             MOV BX,AX
1008:e4d0  8ec2             MOV ES,DX
1008:e4d2  268a07           MOV AL,byte ptr ES:[BX]
1008:e4d5  8846ff           MOV byte ptr [BP + -0x1],AL
1008:e4d8  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e4db  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e4df  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e4e3  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e4e8  7306             JNC 0x1008:e4f0
1008:e4ea  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e4f0:
1008:e4f0  8bd8             MOV BX,AX
1008:e4f2  8ec2             MOV ES,DX
1008:e4f4  268a07           MOV AL,byte ptr ES:[BX]
1008:e4f7  8846fe           MOV byte ptr [BP + -0x2],AL
1008:e4fa  8a4eff           MOV CL,byte ptr [BP + -0x1]
1008:e4fd  8ae8             MOV CH,AL
1008:e4ff  894ef8           MOV word ptr [BP + -0x8],CX
1008:e502  894ef6           MOV word ptr [BP + -0xa],CX
LAB_1008_e505:
1008:e505  8b46f6           MOV AX,word ptr [BP + -0xa]
1008:e508  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e50b  26894440         MOV word ptr ES:[SI + 0x40],AX
LAB_1008_e50f:
1008:e50f  47               INC DI
1008:e510  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e513  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e517  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e51b  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e520  7306             JNC 0x1008:e528
1008:e522  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e528:
1008:e528  8bd8             MOV BX,AX
1008:e52a  8ec2             MOV ES,DX
1008:e52c  268a07           MOV AL,byte ptr ES:[BX]
1008:e52f  8846fe           MOV byte ptr [BP + -0x2],AL
1008:e532  8846ff           MOV byte ptr [BP + -0x1],AL
1008:e535  3cfe             CMP AL,0xfe
1008:e537  0f8531fd         JNZ 0x1008:e26c
LAB_1008_e53b:
1008:e53b  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:e53f  7517             JNZ 0x1008:e558
1008:e541  ba0100           MOV DX,0x1
1008:e544  eb14             JMP 0x1008:e55a
LAB_1008_e546:
1008:e546  833e740200       CMP word ptr [0x274],0x0
1008:e54b  7433             JZ 0x1008:e580
1008:e54d  6a00             PUSH 0x0
1008:e54f  681010           PUSH 0x1010
1008:e552  68ba29           PUSH 0x29ba
1008:e555  eb1e             JMP 0x1008:e575
LAB_1008_e558:
1008:e558  33d2             XOR DX,DX
LAB_1008_e55a:
1008:e55a  0bd2             OR DX,DX
1008:e55c  7408             JZ 0x1008:e566
1008:e55e  b001             MOV AL,0x1
1008:e560  5e               POP SI
1008:e561  5f               POP DI
1008:e562  c9               LEAVE
1008:e563  ca0400           RETF 0x4
LAB_1008_e566:
1008:e566  833e740200       CMP word ptr [0x274],0x0
1008:e56b  7413             JZ 0x1008:e580
1008:e56d  6a00             PUSH 0x0
1008:e56f  681010           PUSH 0x1010
1008:e572  68dc29           PUSH 0x29dc
LAB_1008_e575:
1008:e575  666a00           PUSH 0x0
1008:e578  681020           PUSH 0x2010
1008:e57b  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_e580:
1008:e580  32c0             XOR AL,AL
1008:e582  5e               POP SI
1008:e583  5f               POP DI
1008:e584  c9               LEAVE
1008:e585  ca0400           RETF 0x4

; ==== LoadStarCmnd ====
1008:e588  c8080000         ENTER 0x8,0x0
1008:e58c  57               PUSH DI
1008:e58d  56               PUSH SI
1008:e58e  8b7606           MOV SI,word ptr [BP + 0x6]
1008:e591  6633c0           XOR EAX,EAX
1008:e594  8bde             MOV BX,SI
1008:e596  8b5608           MOV DX,word ptr [BP + 0x8]
1008:e599  83c33e           ADD BX,0x3e
1008:e59c  66b906000000     MOV ECX,0x6
1008:e5a2  8bfb             MOV DI,BX
1008:e5a4  8ec2             MOV ES,DX
1008:e5a6  f366ab           STOSD.REP ES:DI
1008:e5a9  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e5ad  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e5b1  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e5b6  7306             JNC 0x1008:e5be
1008:e5b8  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e5be:
1008:e5be  8bd8             MOV BX,AX
1008:e5c0  8ec2             MOV ES,DX
1008:e5c2  268a07           MOV AL,byte ptr ES:[BX]
1008:e5c5  8846ff           MOV byte ptr [BP + -0x1],AL
1008:e5c8  3cfe             CMP AL,0xfe
1008:e5ca  0f84ac01         JZ 0x1008:e77a
LAB_1008_e5ce:
1008:e5ce  807effff         CMP byte ptr [BP + -0x1],0xff
1008:e5d2  7428             JZ 0x1008:e5fc
1008:e5d4  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e5d7  6626ff742a       PUSH dword ptr ES:[SI + 0x2a]
1008:e5dc  6626ff742e       PUSH dword ptr ES:[SI + 0x2e]
1008:e5e1  9aa6070010       CALLF 0x1000:07a6
1008:e5e6  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e5e9  263b5434         CMP DX,word ptr ES:[SI + 0x34]
1008:e5ed  770d             JA 0x1008:e5fc
1008:e5ef  7206             JC 0x1008:e5f7
1008:e5f1  263b4432         CMP AX,word ptr ES:[SI + 0x32]
1008:e5f5  7305             JNC 0x1008:e5fc
LAB_1008_e5f7:
1008:e5f7  33d2             XOR DX,DX
1008:e5f9  eb04             JMP 0x1008:e5ff
LAB_1008_e5fc:
1008:e5fc  ba0100           MOV DX,0x1
LAB_1008_e5ff:
1008:e5ff  0bd2             OR DX,DX
1008:e601  0f858101         JNZ 0x1008:e786
1008:e605  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:e609  7217             JC 0x1008:e622
1008:e60b  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:e60f  7711             JA 0x1008:e622
LAB_1008_e611:
1008:e611  c646fe03         MOV byte ptr [BP + -0x2],0x3
LAB_1008_e615:
1008:e615  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:e618  2ae4             SUB AH,AH
1008:e61a  2d0300           SUB AX,0x3
1008:e61d  7457             JZ 0x1008:e676
1008:e61f  e98401           JMP 0x1008:e7a6
LAB_1008_e622:
1008:e622  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:e626  74e9             JZ 0x1008:e611
1008:e628  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:e62c  74e3             JZ 0x1008:e611
1008:e62e  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:e632  74dd             JZ 0x1008:e611
1008:e634  807eff91         CMP byte ptr [BP + -0x1],0x91
1008:e638  7436             JZ 0x1008:e670
1008:e63a  807eff92         CMP byte ptr [BP + -0x1],0x92
1008:e63e  7430             JZ 0x1008:e670
1008:e640  807eff9a         CMP byte ptr [BP + -0x1],0x9a
1008:e644  7506             JNZ 0x1008:e64c
1008:e646  c646fe05         MOV byte ptr [BP + -0x2],0x5
1008:e64a  ebc9             JMP 0x1008:e615
LAB_1008_e64c:
1008:e64c  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:e650  74bf             JZ 0x1008:e611
1008:e652  807eff90         CMP byte ptr [BP + -0x1],0x90
1008:e656  7506             JNZ 0x1008:e65e
1008:e658  c646fe07         MOV byte ptr [BP + -0x2],0x7
1008:e65c  ebb7             JMP 0x1008:e615
LAB_1008_e65e:
1008:e65e  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:e662  7504             JNZ 0x1008:e668
1008:e664  b001             MOV AL,0x1
1008:e666  eb02             JMP 0x1008:e66a
LAB_1008_e668:
1008:e668  32c0             XOR AL,AL
LAB_1008_e66a:
1008:e66a  8846fe           MOV byte ptr [BP + -0x2],AL
1008:e66d  eba6             JMP 0x1008:e615
LAB_1008_e670:
1008:e670  c646fe04         MOV byte ptr [BP + -0x2],0x4
1008:e674  eb9f             JMP 0x1008:e615
LAB_1008_e676:
1008:e676  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:e67a  7215             JC 0x1008:e691
1008:e67c  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:e680  770f             JA 0x1008:e691
1008:e682  8a46ff           MOV AL,byte ptr [BP + -0x1]
1008:e685  2ae4             SUB AH,AH
1008:e687  2d8000           SUB AX,0x80
1008:e68a  99               CWD
1008:e68b  8946f8           MOV word ptr [BP + -0x8],AX
1008:e68e  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1008_e691:
1008:e691  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:e695  7529             JNZ 0x1008:e6c0
1008:e697  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e69a  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e69e  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e6a2  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e6a7  7306             JNC 0x1008:e6af
1008:e6a9  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e6af:
1008:e6af  8bd8             MOV BX,AX
1008:e6b1  8ec2             MOV ES,DX
1008:e6b3  268a07           MOV AL,byte ptr ES:[BX]
1008:e6b6  2ae4             SUB AH,AH
1008:e6b8  8946f8           MOV word ptr [BP + -0x8],AX
1008:e6bb  c746fa0000       MOV word ptr [BP + -0x6],0x0
LAB_1008_e6c0:
1008:e6c0  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:e6c4  754b             JNZ 0x1008:e711
1008:e6c6  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e6c9  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e6cd  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e6d1  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e6d6  7306             JNC 0x1008:e6de
1008:e6d8  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e6de:
1008:e6de  8bd8             MOV BX,AX
1008:e6e0  8ec2             MOV ES,DX
1008:e6e2  268a07           MOV AL,byte ptr ES:[BX]
1008:e6e5  8846fe           MOV byte ptr [BP + -0x2],AL
1008:e6e8  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e6eb  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e6ef  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e6f3  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e6f8  7306             JNC 0x1008:e700
1008:e6fa  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e700:
1008:e700  8ec2             MOV ES,DX
1008:e702  8bd8             MOV BX,AX
1008:e704  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:e707  268a27           MOV AH,byte ptr ES:[BX]
1008:e70a  99               CWD
1008:e70b  8946f8           MOV word ptr [BP + -0x8],AX
1008:e70e  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1008_e711:
1008:e711  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:e715  750f             JNZ 0x1008:e726
1008:e717  ff7608           PUSH word ptr [BP + 0x8]
1008:e71a  56               PUSH SI
1008:e71b  9a52d10810       CALLF 0x1008:d152
1008:e720  8946f8           MOV word ptr [BP + -0x8],AX
1008:e723  8956fa           MOV word ptr [BP + -0x6],DX
LAB_1008_e726:
1008:e726  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:e72a  7519             JNZ 0x1008:e745
1008:e72c  8d46fc           LEA AX,[BP + -0x4]
1008:e72f  16               PUSH SS
1008:e730  50               PUSH AX
1008:e731  ff7608           PUSH word ptr [BP + 0x8]
1008:e734  56               PUSH SI
1008:e735  9a5ad20810       CALLF 0x1008:d25a
1008:e73a  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:e73d  8946f8           MOV word ptr [BP + -0x8],AX
1008:e740  c746fa0000       MOV word ptr [BP + -0x6],0x0
LAB_1008_e745:
1008:e745  8b46f8           MOV AX,word ptr [BP + -0x8]
1008:e748  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e74b  2689443e         MOV word ptr ES:[SI + 0x3e],AX
1008:e74f  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e752  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e756  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e75a  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e75f  7306             JNC 0x1008:e767
1008:e761  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e767:
1008:e767  8bd8             MOV BX,AX
1008:e769  8ec2             MOV ES,DX
1008:e76b  268a07           MOV AL,byte ptr ES:[BX]
1008:e76e  8846fe           MOV byte ptr [BP + -0x2],AL
1008:e771  8846ff           MOV byte ptr [BP + -0x1],AL
1008:e774  3cfe             CMP AL,0xfe
1008:e776  0f8554fe         JNZ 0x1008:e5ce
LAB_1008_e77a:
1008:e77a  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:e77e  7518             JNZ 0x1008:e798
1008:e780  ba0100           MOV DX,0x1
1008:e783  eb15             JMP 0x1008:e79a
LAB_1008_e786:
1008:e786  833e740200       CMP word ptr [0x274],0x0
1008:e78b  7433             JZ 0x1008:e7c0
1008:e78d  6a00             PUSH 0x0
1008:e78f  681010           PUSH 0x1010
1008:e792  681c2a           PUSH 0x2a1c
1008:e795  eb1e             JMP 0x1008:e7b5
LAB_1008_e798:
1008:e798  33d2             XOR DX,DX
LAB_1008_e79a:
1008:e79a  0bd2             OR DX,DX
1008:e79c  7408             JZ 0x1008:e7a6
1008:e79e  b001             MOV AL,0x1
1008:e7a0  5e               POP SI
1008:e7a1  5f               POP DI
1008:e7a2  c9               LEAVE
1008:e7a3  ca0400           RETF 0x4
LAB_1008_e7a6:
1008:e7a6  833e740200       CMP word ptr [0x274],0x0
1008:e7ab  7413             JZ 0x1008:e7c0
1008:e7ad  6a00             PUSH 0x0
1008:e7af  681010           PUSH 0x1010
1008:e7b2  683e2a           PUSH 0x2a3e
LAB_1008_e7b5:
1008:e7b5  666a00           PUSH 0x0
1008:e7b8  681020           PUSH 0x2010
1008:e7bb  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_e7c0:
1008:e7c0  32c0             XOR AL,AL
1008:e7c2  5e               POP SI
1008:e7c3  5f               POP DI
1008:e7c4  c9               LEAVE
1008:e7c5  ca0400           RETF 0x4

; ==== LoadFadeCmnd ====
1008:e7c8  c80a0000         ENTER 0xa,0x0
1008:e7cc  57               PUSH DI
1008:e7cd  56               PUSH SI
1008:e7ce  8b7606           MOV SI,word ptr [BP + 0x6]
1008:e7d1  6633c0           XOR EAX,EAX
1008:e7d4  8bde             MOV BX,SI
1008:e7d6  8b5608           MOV DX,word ptr [BP + 0x8]
1008:e7d9  83c33e           ADD BX,0x3e
1008:e7dc  66b906000000     MOV ECX,0x6
1008:e7e2  8bfb             MOV DI,BX
1008:e7e4  8ec2             MOV ES,DX
1008:e7e6  f366ab           STOSD.REP ES:DI
1008:e7e9  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e7ed  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e7f1  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e7f6  7306             JNC 0x1008:e7fe
1008:e7f8  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e7fe:
1008:e7fe  8bd8             MOV BX,AX
1008:e800  8ec2             MOV ES,DX
1008:e802  268a07           MOV AL,byte ptr ES:[BX]
1008:e805  8846ff           MOV byte ptr [BP + -0x1],AL
1008:e808  3cfe             CMP AL,0xfe
1008:e80a  0f841302         JZ 0x1008:ea21
LAB_1008_e80e:
1008:e80e  807effff         CMP byte ptr [BP + -0x1],0xff
1008:e812  7428             JZ 0x1008:e83c
1008:e814  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e817  6626ff742a       PUSH dword ptr ES:[SI + 0x2a]
1008:e81c  6626ff742e       PUSH dword ptr ES:[SI + 0x2e]
1008:e821  9aa6070010       CALLF 0x1000:07a6
1008:e826  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e829  263b5434         CMP DX,word ptr ES:[SI + 0x34]
1008:e82d  770d             JA 0x1008:e83c
1008:e82f  7206             JC 0x1008:e837
1008:e831  263b4432         CMP AX,word ptr ES:[SI + 0x32]
1008:e835  7305             JNC 0x1008:e83c
LAB_1008_e837:
1008:e837  33d2             XOR DX,DX
1008:e839  eb04             JMP 0x1008:e83f
LAB_1008_e83c:
1008:e83c  ba0100           MOV DX,0x1
LAB_1008_e83f:
1008:e83f  0bd2             OR DX,DX
1008:e841  0f85e701         JNZ 0x1008:ea2c
1008:e845  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:e849  721f             JC 0x1008:e86a
1008:e84b  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:e84f  7719             JA 0x1008:e86a
LAB_1008_e851:
1008:e851  c646fe03         MOV byte ptr [BP + -0x2],0x3
LAB_1008_e855:
1008:e855  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:e858  2ae4             SUB AH,AH
1008:e85a  2d0300           SUB AX,0x3
1008:e85d  745f             JZ 0x1008:e8be
1008:e85f  2d0400           SUB AX,0x4
1008:e862  0f843401         JZ 0x1008:e99a
1008:e866  e9e301           JMP 0x1008:ea4c
LAB_1008_e86a:
1008:e86a  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:e86e  74e1             JZ 0x1008:e851
1008:e870  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:e874  74db             JZ 0x1008:e851
1008:e876  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:e87a  74d5             JZ 0x1008:e851
1008:e87c  807eff91         CMP byte ptr [BP + -0x1],0x91
1008:e880  7436             JZ 0x1008:e8b8
1008:e882  807eff92         CMP byte ptr [BP + -0x1],0x92
1008:e886  7430             JZ 0x1008:e8b8
1008:e888  807eff9a         CMP byte ptr [BP + -0x1],0x9a
1008:e88c  7506             JNZ 0x1008:e894
1008:e88e  c646fe05         MOV byte ptr [BP + -0x2],0x5
1008:e892  ebc1             JMP 0x1008:e855
LAB_1008_e894:
1008:e894  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:e898  74b7             JZ 0x1008:e851
1008:e89a  807eff90         CMP byte ptr [BP + -0x1],0x90
1008:e89e  7506             JNZ 0x1008:e8a6
1008:e8a0  c646fe07         MOV byte ptr [BP + -0x2],0x7
1008:e8a4  ebaf             JMP 0x1008:e855
LAB_1008_e8a6:
1008:e8a6  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:e8aa  7504             JNZ 0x1008:e8b0
1008:e8ac  b001             MOV AL,0x1
1008:e8ae  eb02             JMP 0x1008:e8b2
LAB_1008_e8b0:
1008:e8b0  32c0             XOR AL,AL
LAB_1008_e8b2:
1008:e8b2  8846fe           MOV byte ptr [BP + -0x2],AL
1008:e8b5  eb9e             JMP 0x1008:e855
LAB_1008_e8b8:
1008:e8b8  c646fe04         MOV byte ptr [BP + -0x2],0x4
1008:e8bc  eb97             JMP 0x1008:e855
LAB_1008_e8be:
1008:e8be  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:e8c2  7215             JC 0x1008:e8d9
1008:e8c4  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:e8c8  770f             JA 0x1008:e8d9
1008:e8ca  8a46ff           MOV AL,byte ptr [BP + -0x1]
1008:e8cd  2ae4             SUB AH,AH
1008:e8cf  2d8000           SUB AX,0x80
1008:e8d2  99               CWD
1008:e8d3  8946f6           MOV word ptr [BP + -0xa],AX
1008:e8d6  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1008_e8d9:
1008:e8d9  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:e8dd  7529             JNZ 0x1008:e908
1008:e8df  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e8e2  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e8e6  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e8ea  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e8ef  7306             JNC 0x1008:e8f7
1008:e8f1  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e8f7:
1008:e8f7  8bd8             MOV BX,AX
1008:e8f9  8ec2             MOV ES,DX
1008:e8fb  268a07           MOV AL,byte ptr ES:[BX]
1008:e8fe  2ae4             SUB AH,AH
1008:e900  8946f6           MOV word ptr [BP + -0xa],AX
1008:e903  c746f80000       MOV word ptr [BP + -0x8],0x0
LAB_1008_e908:
1008:e908  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:e90c  754b             JNZ 0x1008:e959
1008:e90e  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e911  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e915  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e919  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e91e  7306             JNC 0x1008:e926
1008:e920  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e926:
1008:e926  8bd8             MOV BX,AX
1008:e928  8ec2             MOV ES,DX
1008:e92a  268a07           MOV AL,byte ptr ES:[BX]
1008:e92d  8846fe           MOV byte ptr [BP + -0x2],AL
1008:e930  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e933  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e937  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e93b  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e940  7306             JNC 0x1008:e948
1008:e942  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e948:
1008:e948  8ec2             MOV ES,DX
1008:e94a  8bd8             MOV BX,AX
1008:e94c  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:e94f  268a27           MOV AH,byte ptr ES:[BX]
1008:e952  99               CWD
1008:e953  8946f6           MOV word ptr [BP + -0xa],AX
1008:e956  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1008_e959:
1008:e959  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:e95d  750f             JNZ 0x1008:e96e
1008:e95f  ff7608           PUSH word ptr [BP + 0x8]
1008:e962  56               PUSH SI
1008:e963  9a52d10810       CALLF 0x1008:d152
1008:e968  8946f6           MOV word ptr [BP + -0xa],AX
1008:e96b  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1008_e96e:
1008:e96e  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:e972  7519             JNZ 0x1008:e98d
1008:e974  8d46fc           LEA AX,[BP + -0x4]
1008:e977  16               PUSH SS
1008:e978  50               PUSH AX
1008:e979  ff7608           PUSH word ptr [BP + 0x8]
1008:e97c  56               PUSH SI
1008:e97d  9a5ad20810       CALLF 0x1008:d25a
1008:e982  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:e985  8946f6           MOV word ptr [BP + -0xa],AX
1008:e988  c746f80000       MOV word ptr [BP + -0x8],0x0
LAB_1008_e98d:
1008:e98d  8b46f6           MOV AX,word ptr [BP + -0xa]
1008:e990  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e993  2689443e         MOV word ptr ES:[SI + 0x3e],AX
1008:e997  eb5d             JMP 0x1008:e9f6
LAB_1008_e99a:
1008:e99a  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e99d  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e9a1  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e9a5  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e9aa  7306             JNC 0x1008:e9b2
1008:e9ac  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e9b2:
1008:e9b2  8bd8             MOV BX,AX
1008:e9b4  8ec2             MOV ES,DX
1008:e9b6  268a07           MOV AL,byte ptr ES:[BX]
1008:e9b9  8846ff           MOV byte ptr [BP + -0x1],AL
1008:e9bc  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e9bf  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e9c3  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:e9c7  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:e9cc  7306             JNC 0x1008:e9d4
1008:e9ce  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_e9d4:
1008:e9d4  8bd8             MOV BX,AX
1008:e9d6  8ec2             MOV ES,DX
1008:e9d8  268a07           MOV AL,byte ptr ES:[BX]
1008:e9db  8846fe           MOV byte ptr [BP + -0x2],AL
1008:e9de  8a4eff           MOV CL,byte ptr [BP + -0x1]
1008:e9e1  8ae8             MOV CH,AL
1008:e9e3  894efc           MOV word ptr [BP + -0x4],CX
1008:e9e6  894efa           MOV word ptr [BP + -0x6],CX
1008:e9e9  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e9ec  26894c40         MOV word ptr ES:[SI + 0x40],CX
1008:e9f0  26c744420000     MOV word ptr ES:[SI + 0x42],0x0
LAB_1008_e9f6:
1008:e9f6  8e4608           MOV ES,word ptr [BP + 0x8]
1008:e9f9  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:e9fd  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:ea01  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:ea06  7306             JNC 0x1008:ea0e
1008:ea08  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_ea0e:
1008:ea0e  8bd8             MOV BX,AX
1008:ea10  8ec2             MOV ES,DX
1008:ea12  268a07           MOV AL,byte ptr ES:[BX]
1008:ea15  8846fe           MOV byte ptr [BP + -0x2],AL
1008:ea18  8846ff           MOV byte ptr [BP + -0x1],AL
1008:ea1b  3cfe             CMP AL,0xfe
1008:ea1d  0f85edfd         JNZ 0x1008:e80e
LAB_1008_ea21:
1008:ea21  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:ea25  7517             JNZ 0x1008:ea3e
1008:ea27  ba0100           MOV DX,0x1
1008:ea2a  eb14             JMP 0x1008:ea40
LAB_1008_ea2c:
1008:ea2c  833e740200       CMP word ptr [0x274],0x0
1008:ea31  7433             JZ 0x1008:ea66
1008:ea33  6a00             PUSH 0x0
1008:ea35  681010           PUSH 0x1010
1008:ea38  685e2a           PUSH 0x2a5e
1008:ea3b  eb1e             JMP 0x1008:ea5b
LAB_1008_ea3e:
1008:ea3e  33d2             XOR DX,DX
LAB_1008_ea40:
1008:ea40  0bd2             OR DX,DX
1008:ea42  7408             JZ 0x1008:ea4c
1008:ea44  b001             MOV AL,0x1
1008:ea46  5e               POP SI
1008:ea47  5f               POP DI
1008:ea48  c9               LEAVE
1008:ea49  ca0400           RETF 0x4
LAB_1008_ea4c:
1008:ea4c  833e740200       CMP word ptr [0x274],0x0
1008:ea51  7413             JZ 0x1008:ea66
1008:ea53  6a00             PUSH 0x0
1008:ea55  681010           PUSH 0x1010
1008:ea58  68802a           PUSH 0x2a80
LAB_1008_ea5b:
1008:ea5b  666a00           PUSH 0x0
1008:ea5e  681020           PUSH 0x2010
1008:ea61  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_ea66:
1008:ea66  32c0             XOR AL,AL
1008:ea68  5e               POP SI
1008:ea69  5f               POP DI
1008:ea6a  c9               LEAVE
1008:ea6b  ca0400           RETF 0x4

; ==== LoadAviCmnd ====
1008:ea6e  c80a0000         ENTER 0xa,0x0
1008:ea72  57               PUSH DI
1008:ea73  56               PUSH SI
1008:ea74  8b7606           MOV SI,word ptr [BP + 0x6]
1008:ea77  6633c0           XOR EAX,EAX
1008:ea7a  8946fa           MOV word ptr [BP + -0x6],AX
1008:ea7d  8bde             MOV BX,SI
1008:ea7f  8b5608           MOV DX,word ptr [BP + 0x8]
1008:ea82  83c33e           ADD BX,0x3e
1008:ea85  66b906000000     MOV ECX,0x6
1008:ea8b  8bfb             MOV DI,BX
1008:ea8d  8ec2             MOV ES,DX
1008:ea8f  f366ab           STOSD.REP ES:DI
1008:ea92  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:ea96  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:ea9a  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:ea9f  7306             JNC 0x1008:eaa7
1008:eaa1  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_eaa7:
1008:eaa7  8bd8             MOV BX,AX
1008:eaa9  8ec2             MOV ES,DX
1008:eaab  268a07           MOV AL,byte ptr ES:[BX]
1008:eaae  8846ff           MOV byte ptr [BP + -0x1],AL
1008:eab1  3cfe             CMP AL,0xfe
1008:eab3  0f849402         JZ 0x1008:ed4b
1008:eab7  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1008_eaba:
1008:eaba  807effff         CMP byte ptr [BP + -0x1],0xff
1008:eabe  7428             JZ 0x1008:eae8
1008:eac0  8e4608           MOV ES,word ptr [BP + 0x8]
1008:eac3  6626ff752a       PUSH dword ptr ES:[DI + 0x2a]
1008:eac8  6626ff752e       PUSH dword ptr ES:[DI + 0x2e]
1008:eacd  9aa6070010       CALLF 0x1000:07a6
1008:ead2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ead5  263b5534         CMP DX,word ptr ES:[DI + 0x34]
1008:ead9  770d             JA 0x1008:eae8
1008:eadb  7206             JC 0x1008:eae3
1008:eadd  263b4532         CMP AX,word ptr ES:[DI + 0x32]
1008:eae1  7305             JNC 0x1008:eae8
LAB_1008_eae3:
1008:eae3  33d2             XOR DX,DX
1008:eae5  eb04             JMP 0x1008:eaeb
LAB_1008_eae8:
1008:eae8  ba0100           MOV DX,0x1
LAB_1008_eaeb:
1008:eaeb  0bd2             OR DX,DX
1008:eaed  0f856502         JNZ 0x1008:ed56
1008:eaf1  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:eaf5  721d             JC 0x1008:eb14
1008:eaf7  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:eafb  7717             JA 0x1008:eb14
LAB_1008_eafd:
1008:eafd  c646fe03         MOV byte ptr [BP + -0x2],0x3
LAB_1008_eb01:
1008:eb01  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:eb04  2ae4             SUB AH,AH
1008:eb06  2d0300           SUB AX,0x3
1008:eb09  745d             JZ 0x1008:eb68
1008:eb0b  48               DEC AX
1008:eb0c  48               DEC AX
1008:eb0d  0f848101         JZ 0x1008:ec92
1008:eb11  e96202           JMP 0x1008:ed76
LAB_1008_eb14:
1008:eb14  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:eb18  74e3             JZ 0x1008:eafd
1008:eb1a  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:eb1e  74dd             JZ 0x1008:eafd
1008:eb20  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:eb24  74d7             JZ 0x1008:eafd
1008:eb26  807eff91         CMP byte ptr [BP + -0x1],0x91
1008:eb2a  7436             JZ 0x1008:eb62
1008:eb2c  807eff92         CMP byte ptr [BP + -0x1],0x92
1008:eb30  7430             JZ 0x1008:eb62
1008:eb32  807eff9a         CMP byte ptr [BP + -0x1],0x9a
1008:eb36  7506             JNZ 0x1008:eb3e
1008:eb38  c646fe05         MOV byte ptr [BP + -0x2],0x5
1008:eb3c  ebc3             JMP 0x1008:eb01
LAB_1008_eb3e:
1008:eb3e  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:eb42  74b9             JZ 0x1008:eafd
1008:eb44  807eff90         CMP byte ptr [BP + -0x1],0x90
1008:eb48  7506             JNZ 0x1008:eb50
1008:eb4a  c646fe07         MOV byte ptr [BP + -0x2],0x7
1008:eb4e  ebb1             JMP 0x1008:eb01
LAB_1008_eb50:
1008:eb50  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:eb54  7504             JNZ 0x1008:eb5a
1008:eb56  b001             MOV AL,0x1
1008:eb58  eb02             JMP 0x1008:eb5c
LAB_1008_eb5a:
1008:eb5a  32c0             XOR AL,AL
LAB_1008_eb5c:
1008:eb5c  8846fe           MOV byte ptr [BP + -0x2],AL
1008:eb5f  eba0             JMP 0x1008:eb01
LAB_1008_eb62:
1008:eb62  c646fe04         MOV byte ptr [BP + -0x2],0x4
1008:eb66  eb99             JMP 0x1008:eb01
LAB_1008_eb68:
1008:eb68  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:eb6c  7215             JC 0x1008:eb83
1008:eb6e  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:eb72  770f             JA 0x1008:eb83
1008:eb74  8a46ff           MOV AL,byte ptr [BP + -0x1]
1008:eb77  2ae4             SUB AH,AH
1008:eb79  2d8000           SUB AX,0x80
1008:eb7c  99               CWD
1008:eb7d  8946f6           MOV word ptr [BP + -0xa],AX
1008:eb80  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1008_eb83:
1008:eb83  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:eb87  7529             JNZ 0x1008:ebb2
1008:eb89  8e4608           MOV ES,word ptr [BP + 0x8]
1008:eb8c  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:eb90  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:eb94  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:eb99  7306             JNC 0x1008:eba1
1008:eb9b  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_eba1:
1008:eba1  8bd8             MOV BX,AX
1008:eba3  8ec2             MOV ES,DX
1008:eba5  268a07           MOV AL,byte ptr ES:[BX]
1008:eba8  2ae4             SUB AH,AH
1008:ebaa  8946f6           MOV word ptr [BP + -0xa],AX
1008:ebad  c746f80000       MOV word ptr [BP + -0x8],0x0
LAB_1008_ebb2:
1008:ebb2  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:ebb6  754b             JNZ 0x1008:ec03
1008:ebb8  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ebbb  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:ebbf  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:ebc3  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:ebc8  7306             JNC 0x1008:ebd0
1008:ebca  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_ebd0:
1008:ebd0  8bd8             MOV BX,AX
1008:ebd2  8ec2             MOV ES,DX
1008:ebd4  268a07           MOV AL,byte ptr ES:[BX]
1008:ebd7  8846fe           MOV byte ptr [BP + -0x2],AL
1008:ebda  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ebdd  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:ebe1  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:ebe5  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:ebea  7306             JNC 0x1008:ebf2
1008:ebec  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_ebf2:
1008:ebf2  8ec2             MOV ES,DX
1008:ebf4  8bd8             MOV BX,AX
1008:ebf6  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:ebf9  268a27           MOV AH,byte ptr ES:[BX]
1008:ebfc  99               CWD
1008:ebfd  8946f6           MOV word ptr [BP + -0xa],AX
1008:ec00  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1008_ec03:
1008:ec03  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:ec07  750f             JNZ 0x1008:ec18
1008:ec09  ff7608           PUSH word ptr [BP + 0x8]
1008:ec0c  57               PUSH DI
1008:ec0d  9a52d10810       CALLF 0x1008:d152
1008:ec12  8946f6           MOV word ptr [BP + -0xa],AX
1008:ec15  8956f8           MOV word ptr [BP + -0x8],DX
LAB_1008_ec18:
1008:ec18  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:ec1c  7519             JNZ 0x1008:ec37
1008:ec1e  8d46fc           LEA AX,[BP + -0x4]
1008:ec21  16               PUSH SS
1008:ec22  50               PUSH AX
1008:ec23  ff7608           PUSH word ptr [BP + 0x8]
1008:ec26  57               PUSH DI
1008:ec27  9a5ad20810       CALLF 0x1008:d25a
1008:ec2c  8b46fc           MOV AX,word ptr [BP + -0x4]
1008:ec2f  8946f6           MOV word ptr [BP + -0xa],AX
1008:ec32  c746f80000       MOV word ptr [BP + -0x8],0x0
LAB_1008_ec37:
1008:ec37  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ec3a  8b76fa           MOV SI,word ptr [BP + -0x6]
1008:ec3d  0bf6             OR SI,SI
1008:ec3f  7507             JNZ 0x1008:ec48
1008:ec41  8b46f6           MOV AX,word ptr [BP + -0xa]
1008:ec44  2689453e         MOV word ptr ES:[DI + 0x3e],AX
LAB_1008_ec48:
1008:ec48  83fe01           CMP SI,0x1
1008:ec4b  7507             JNZ 0x1008:ec54
1008:ec4d  8b46f6           MOV AX,word ptr [BP + -0xa]
1008:ec50  26894540         MOV word ptr ES:[DI + 0x40],AX
LAB_1008_ec54:
1008:ec54  83fe02           CMP SI,0x2
1008:ec57  7507             JNZ 0x1008:ec60
1008:ec59  8b46f6           MOV AX,word ptr [BP + -0xa]
1008:ec5c  26894542         MOV word ptr ES:[DI + 0x42],AX
LAB_1008_ec60:
1008:ec60  83fe03           CMP SI,0x3
1008:ec63  7507             JNZ 0x1008:ec6c
1008:ec65  8b46f6           MOV AX,word ptr [BP + -0xa]
1008:ec68  26894544         MOV word ptr ES:[DI + 0x44],AX
LAB_1008_ec6c:
1008:ec6c  83fe03           CMP SI,0x3
1008:ec6f  761a             JBE 0x1008:ec8b
1008:ec71  833e740200       CMP word ptr [0x274],0x0
1008:ec76  7413             JZ 0x1008:ec8b
1008:ec78  6a00             PUSH 0x0
1008:ec7a  681010           PUSH 0x1010
1008:ec7d  68c22a           PUSH 0x2ac2
1008:ec80  666a00           PUSH 0x0
1008:ec83  681020           PUSH 0x2010
1008:ec86  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_ec8b:
1008:ec8b  46               INC SI
1008:ec8c  8976fa           MOV word ptr [BP + -0x6],SI
1008:ec8f  e98e00           JMP 0x1008:ed20
LAB_1008_ec92:
1008:ec92  33c9             XOR CX,CX
1008:ec94  894efe           MOV word ptr [BP + -0x2],CX
1008:ec97  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ec9a  26c45d2e         LES BX,ES:[DI + 0x2e]
1008:ec9e  26803f9b         CMP byte ptr ES:[BX],0x9b
1008:eca2  7504             JNZ 0x1008:eca8
1008:eca4  8bf1             MOV SI,CX
1008:eca6  eb36             JMP 0x1008:ecde
LAB_1008_eca8:
1008:eca8  894efe           MOV word ptr [BP + -0x2],CX
1008:ecab  8bf1             MOV SI,CX
LAB_1008_ecad:
1008:ecad  83fe0d           CMP SI,0xd
1008:ecb0  732c             JNC 0x1008:ecde
1008:ecb2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ecb5  26c45d2e         LES BX,ES:[DI + 0x2e]
1008:ecb9  268a07           MOV AL,byte ptr ES:[BX]
1008:ecbc  8bdf             MOV BX,DI
1008:ecbe  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ecc1  26884046         MOV byte ptr ES:[BX + SI + 0x46],AL
1008:ecc5  46               INC SI
1008:ecc6  2683472e01       ADD word ptr ES:[BX + 0x2e],0x1
1008:eccb  1bc0             SBB AX,AX
1008:eccd  256c00           AND AX,0x6c
1008:ecd0  26014730         ADD word ptr ES:[BX + 0x30],AX
1008:ecd4  26c45f2e         LES BX,ES:[BX + 0x2e]
1008:ecd8  26803f9b         CMP byte ptr ES:[BX],0x9b
1008:ecdc  75cf             JNZ 0x1008:ecad
LAB_1008_ecde:
1008:ecde  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ece1  26c45d2e         LES BX,ES:[DI + 0x2e]
1008:ece5  26803f9b         CMP byte ptr ES:[BX],0x9b
1008:ece9  751b             JNZ 0x1008:ed06
1008:eceb  8bdf             MOV BX,DI
1008:eced  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ecf0  26c6404600       MOV byte ptr ES:[BX + SI + 0x46],0x0
1008:ecf5  2683472e01       ADD word ptr ES:[BX + 0x2e],0x1
1008:ecfa  1bc0             SBB AX,AX
1008:ecfc  256c00           AND AX,0x6c
1008:ecff  26014730         ADD word ptr ES:[BX + 0x30],AX
1008:ed03  eb1b             JMP 0x1008:ed20
LAB_1008_ed06:
1008:ed06  833e740200       CMP word ptr [0x274],0x0
1008:ed0b  7413             JZ 0x1008:ed20
1008:ed0d  6a00             PUSH 0x0
1008:ed0f  681010           PUSH 0x1010
1008:ed12  68ec27           PUSH 0x27ec
1008:ed15  666a00           PUSH 0x0
1008:ed18  681020           PUSH 0x2010
1008:ed1b  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_ed20:
1008:ed20  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ed23  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:ed27  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:ed2b  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:ed30  7306             JNC 0x1008:ed38
1008:ed32  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_ed38:
1008:ed38  8bd8             MOV BX,AX
1008:ed3a  8ec2             MOV ES,DX
1008:ed3c  268a07           MOV AL,byte ptr ES:[BX]
1008:ed3f  8846fe           MOV byte ptr [BP + -0x2],AL
1008:ed42  8846ff           MOV byte ptr [BP + -0x1],AL
1008:ed45  3cfe             CMP AL,0xfe
1008:ed47  0f856ffd         JNZ 0x1008:eaba
LAB_1008_ed4b:
1008:ed4b  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:ed4f  7517             JNZ 0x1008:ed68
1008:ed51  ba0100           MOV DX,0x1
1008:ed54  eb14             JMP 0x1008:ed6a
LAB_1008_ed56:
1008:ed56  833e740200       CMP word ptr [0x274],0x0
1008:ed5b  7433             JZ 0x1008:ed90
1008:ed5d  6a00             PUSH 0x0
1008:ed5f  681010           PUSH 0x1010
1008:ed62  68a02a           PUSH 0x2aa0
1008:ed65  eb1e             JMP 0x1008:ed85
LAB_1008_ed68:
1008:ed68  33d2             XOR DX,DX
LAB_1008_ed6a:
1008:ed6a  0bd2             OR DX,DX
1008:ed6c  7408             JZ 0x1008:ed76
1008:ed6e  b001             MOV AL,0x1
1008:ed70  5e               POP SI
1008:ed71  5f               POP DI
1008:ed72  c9               LEAVE
1008:ed73  ca0400           RETF 0x4
LAB_1008_ed76:
1008:ed76  833e740200       CMP word ptr [0x274],0x0
1008:ed7b  7413             JZ 0x1008:ed90
1008:ed7d  6a00             PUSH 0x0
1008:ed7f  681010           PUSH 0x1010
1008:ed82  68c22a           PUSH 0x2ac2
LAB_1008_ed85:
1008:ed85  666a00           PUSH 0x0
1008:ed88  681020           PUSH 0x2010
1008:ed8b  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_ed90:
1008:ed90  32c0             XOR AL,AL
1008:ed92  5e               POP SI
1008:ed93  5f               POP DI
1008:ed94  c9               LEAVE
1008:ed95  ca0400           RETF 0x4

; ==== LoadPalCmnd ====
1008:ed98  c8020000         ENTER 0x2,0x0
1008:ed9c  57               PUSH DI
1008:ed9d  56               PUSH SI
1008:ed9e  8b7606           MOV SI,word ptr [BP + 0x6]
1008:eda1  6633c0           XOR EAX,EAX
1008:eda4  8e4608           MOV ES,word ptr [BP + 0x8]
1008:eda7  66b906000000     MOV ECX,0x6
1008:edad  8d7c3e           LEA DI,[SI + 0x3e]
1008:edb0  f366ab           STOSD.REP ES:DI
1008:edb3  268b442e         MOV AX,word ptr ES:[SI + 0x2e]
1008:edb7  268b5430         MOV DX,word ptr ES:[SI + 0x30]
1008:edbb  2683442e01       ADD word ptr ES:[SI + 0x2e],0x1
1008:edc0  7306             JNC 0x1008:edc8
1008:edc2  268144306c00     ADD word ptr ES:[SI + 0x30],0x6c
LAB_1008_edc8:
1008:edc8  8bd8             MOV BX,AX
1008:edca  8ec2             MOV ES,DX
1008:edcc  268a07           MOV AL,byte ptr ES:[BX]
1008:edcf  8846ff           MOV byte ptr [BP + -0x1],AL
1008:edd2  3cfe             CMP AL,0xfe
1008:edd4  0f845701         JZ 0x1008:ef2f
1008:edd8  8b7e06           MOV DI,word ptr [BP + 0x6]
LAB_1008_eddb:
1008:eddb  807effff         CMP byte ptr [BP + -0x1],0xff
1008:eddf  7427             JZ 0x1008:ee08
1008:ede1  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ede4  6626ff752a       PUSH dword ptr ES:[DI + 0x2a]
1008:ede9  6626ff752e       PUSH dword ptr ES:[DI + 0x2e]
1008:edee  9aa6070010       CALLF 0x1000:07a6
1008:edf3  8e4608           MOV ES,word ptr [BP + 0x8]
1008:edf6  263b5534         CMP DX,word ptr ES:[DI + 0x34]
1008:edfa  770c             JA 0x1008:ee08
1008:edfc  7206             JC 0x1008:ee04
1008:edfe  263b4532         CMP AX,word ptr ES:[DI + 0x32]
1008:ee02  7304             JNC 0x1008:ee08
LAB_1008_ee04:
1008:ee04  33d2             XOR DX,DX
1008:ee06  eb03             JMP 0x1008:ee0b
LAB_1008_ee08:
1008:ee08  ba0100           MOV DX,0x1
LAB_1008_ee0b:
1008:ee0b  0bd2             OR DX,DX
1008:ee0d  0f852901         JNZ 0x1008:ef3a
1008:ee11  807eff81         CMP byte ptr [BP + -0x1],0x81
1008:ee15  7217             JC 0x1008:ee2e
1008:ee17  807eff89         CMP byte ptr [BP + -0x1],0x89
1008:ee1b  7711             JA 0x1008:ee2e
LAB_1008_ee1d:
1008:ee1d  c646fe03         MOV byte ptr [BP + -0x2],0x3
LAB_1008_ee21:
1008:ee21  8a46fe           MOV AL,byte ptr [BP + -0x2]
1008:ee24  2ae4             SUB AH,AH
1008:ee26  2d0500           SUB AX,0x5
1008:ee29  7457             JZ 0x1008:ee82
1008:ee2b  e92c01           JMP 0x1008:ef5a
LAB_1008_ee2e:
1008:ee2e  807eff8a         CMP byte ptr [BP + -0x1],0x8a
1008:ee32  74e9             JZ 0x1008:ee1d
1008:ee34  807eff8b         CMP byte ptr [BP + -0x1],0x8b
1008:ee38  74e3             JZ 0x1008:ee1d
1008:ee3a  807eff8d         CMP byte ptr [BP + -0x1],0x8d
1008:ee3e  74dd             JZ 0x1008:ee1d
1008:ee40  807eff91         CMP byte ptr [BP + -0x1],0x91
1008:ee44  7436             JZ 0x1008:ee7c
1008:ee46  807eff92         CMP byte ptr [BP + -0x1],0x92
1008:ee4a  7430             JZ 0x1008:ee7c
1008:ee4c  807eff9a         CMP byte ptr [BP + -0x1],0x9a
1008:ee50  7506             JNZ 0x1008:ee58
1008:ee52  c646fe05         MOV byte ptr [BP + -0x2],0x5
1008:ee56  ebc9             JMP 0x1008:ee21
LAB_1008_ee58:
1008:ee58  807eff9c         CMP byte ptr [BP + -0x1],0x9c
1008:ee5c  74bf             JZ 0x1008:ee1d
1008:ee5e  807eff90         CMP byte ptr [BP + -0x1],0x90
1008:ee62  7506             JNZ 0x1008:ee6a
1008:ee64  c646fe07         MOV byte ptr [BP + -0x2],0x7
1008:ee68  ebb7             JMP 0x1008:ee21
LAB_1008_ee6a:
1008:ee6a  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:ee6e  7504             JNZ 0x1008:ee74
1008:ee70  b001             MOV AL,0x1
1008:ee72  eb02             JMP 0x1008:ee76
LAB_1008_ee74:
1008:ee74  32c0             XOR AL,AL
LAB_1008_ee76:
1008:ee76  8846fe           MOV byte ptr [BP + -0x2],AL
1008:ee79  eba6             JMP 0x1008:ee21
LAB_1008_ee7c:
1008:ee7c  c646fe04         MOV byte ptr [BP + -0x2],0x4
1008:ee80  eb9f             JMP 0x1008:ee21
LAB_1008_ee82:
1008:ee82  33f6             XOR SI,SI
1008:ee84  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ee87  26c45d2e         LES BX,ES:[DI + 0x2e]
1008:ee8b  26803f9b         CMP byte ptr ES:[BX],0x9b
1008:ee8f  7431             JZ 0x1008:eec2
LAB_1008_ee91:
1008:ee91  83fe0d           CMP SI,0xd
1008:ee94  732c             JNC 0x1008:eec2
1008:ee96  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ee99  26c45d2e         LES BX,ES:[DI + 0x2e]
1008:ee9d  268a07           MOV AL,byte ptr ES:[BX]
1008:eea0  8bdf             MOV BX,DI
1008:eea2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:eea5  2688403e         MOV byte ptr ES:[BX + SI + 0x3e],AL
1008:eea9  46               INC SI
1008:eeaa  2683472e01       ADD word ptr ES:[BX + 0x2e],0x1
1008:eeaf  1bc0             SBB AX,AX
1008:eeb1  256c00           AND AX,0x6c
1008:eeb4  26014730         ADD word ptr ES:[BX + 0x30],AX
1008:eeb8  26c45f2e         LES BX,ES:[BX + 0x2e]
1008:eebc  26803f9b         CMP byte ptr ES:[BX],0x9b
1008:eec0  75cf             JNZ 0x1008:ee91
LAB_1008_eec2:
1008:eec2  8e4608           MOV ES,word ptr [BP + 0x8]
1008:eec5  26c45d2e         LES BX,ES:[DI + 0x2e]
1008:eec9  26803f9b         CMP byte ptr ES:[BX],0x9b
1008:eecd  751b             JNZ 0x1008:eeea
1008:eecf  8bdf             MOV BX,DI
1008:eed1  8e4608           MOV ES,word ptr [BP + 0x8]
1008:eed4  26c6403e00       MOV byte ptr ES:[BX + SI + 0x3e],0x0
1008:eed9  2683472e01       ADD word ptr ES:[BX + 0x2e],0x1
1008:eede  1bc0             SBB AX,AX
1008:eee0  256c00           AND AX,0x6c
1008:eee3  26014730         ADD word ptr ES:[BX + 0x30],AX
1008:eee7  eb1b             JMP 0x1008:ef04
LAB_1008_eeea:
1008:eeea  833e740200       CMP word ptr [0x274],0x0
1008:eeef  7413             JZ 0x1008:ef04
1008:eef1  6a00             PUSH 0x0
1008:eef3  681010           PUSH 0x1010
1008:eef6  68ec27           PUSH 0x27ec
1008:eef9  666a00           PUSH 0x0
1008:eefc  681020           PUSH 0x2010
1008:eeff  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_ef04:
1008:ef04  8e4608           MOV ES,word ptr [BP + 0x8]
1008:ef07  268b452e         MOV AX,word ptr ES:[DI + 0x2e]
1008:ef0b  268b5530         MOV DX,word ptr ES:[DI + 0x30]
1008:ef0f  2683452e01       ADD word ptr ES:[DI + 0x2e],0x1
1008:ef14  7306             JNC 0x1008:ef1c
1008:ef16  268145306c00     ADD word ptr ES:[DI + 0x30],0x6c
LAB_1008_ef1c:
1008:ef1c  8bd8             MOV BX,AX
1008:ef1e  8ec2             MOV ES,DX
1008:ef20  268a07           MOV AL,byte ptr ES:[BX]
1008:ef23  8846fe           MOV byte ptr [BP + -0x2],AL
1008:ef26  8846ff           MOV byte ptr [BP + -0x1],AL
1008:ef29  3cfe             CMP AL,0xfe
1008:ef2b  0f85acfe         JNZ 0x1008:eddb
LAB_1008_ef2f:
1008:ef2f  807efffe         CMP byte ptr [BP + -0x1],0xfe
1008:ef33  7517             JNZ 0x1008:ef4c
1008:ef35  ba0100           MOV DX,0x1
1008:ef38  eb14             JMP 0x1008:ef4e
LAB_1008_ef3a:
1008:ef3a  833e740200       CMP word ptr [0x274],0x0
1008:ef3f  7433             JZ 0x1008:ef74
1008:ef41  6a00             PUSH 0x0
1008:ef43  681010           PUSH 0x1010
1008:ef46  68e02a           PUSH 0x2ae0
1008:ef49  eb1e             JMP 0x1008:ef69
LAB_1008_ef4c:
1008:ef4c  33d2             XOR DX,DX
LAB_1008_ef4e:
1008:ef4e  0bd2             OR DX,DX
1008:ef50  7408             JZ 0x1008:ef5a
1008:ef52  b001             MOV AL,0x1
1008:ef54  5e               POP SI
1008:ef55  5f               POP DI
1008:ef56  c9               LEAVE
1008:ef57  ca0400           RETF 0x4
LAB_1008_ef5a:
1008:ef5a  833e740200       CMP word ptr [0x274],0x0
1008:ef5f  7413             JZ 0x1008:ef74
1008:ef61  6a00             PUSH 0x0
1008:ef63  681010           PUSH 0x1010
1008:ef66  68022b           PUSH 0x2b02
LAB_1008_ef69:
1008:ef69  666a00           PUSH 0x0
1008:ef6c  681020           PUSH 0x2010
1008:ef6f  9aec00f012       CALLF 0x12f0:00ec
LAB_1008_ef74:
1008:ef74  32c0             XOR AL,AL
1008:ef76  5e               POP SI
1008:ef77  5f               POP DI
1008:ef78  c9               LEAVE
1008:ef79  ca0400           RETF 0x4
