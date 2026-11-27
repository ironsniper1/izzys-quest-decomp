// Decompiled by Ghidra from IZZY.EXE, block Code1

// ==== 1000:0010  FUN_1000_0010 ====

void __cdecl16far FUN_1000_0010(undefined2 *param_1,undefined2 param_2,uint param_3)

{
  undefined2 *puVar1;
  
  for (param_3 = param_3 >> 1; param_3 != 0; param_3 = param_3 - 1) {
    puVar1 = param_1;
    param_1 = param_1 + 1;
    *puVar1 = 0;
  }
  return;
}



// ==== 1000:0038  audio_MixU8 ====

/* [audio] 386 asm: accumulate unsigned 8-bit samples into 16-bit mix buffer (mono/stereo) */

void __cdecl16far
audio_MixU8(byte *param_1,undefined2 param_2,int *param_3,undefined2 param_4,int param_5,int param_6
           )

{
  byte *pbVar1;
  uint uVar2;
  int iVar3;
  
  if (param_6 == 1) {
    do {
      pbVar1 = param_1;
      param_1 = param_1 + 1;
      iVar3 = (int)((uint)*pbVar1 << 8 ^ 0x8000) >> 7;
      *param_3 = *param_3 + iVar3;
      param_3[1] = param_3[1] + iVar3;
      param_3 = param_3 + 2;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 2) {
    do {
      pbVar1 = param_1;
      param_1 = param_1 + 1;
      iVar3 = (int)((uint)*pbVar1 << 8 ^ 0x8000) >> 6;
      *param_3 = *param_3 + iVar3;
      param_3[1] = param_3[1] + iVar3;
      param_3 = param_3 + 2;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 3) {
    do {
      pbVar1 = param_1;
      param_1 = param_1 + 1;
      iVar3 = (int)((uint)*pbVar1 << 8 ^ 0x8000) >> 5;
      *param_3 = *param_3 + iVar3;
      param_3[1] = param_3[1] + iVar3;
      param_3 = param_3 + 2;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 4) {
    do {
      pbVar1 = param_1;
      param_1 = param_1 + 1;
      iVar3 = (int)((uint)*pbVar1 << 8 ^ 0x8000) >> 4;
      *param_3 = *param_3 + iVar3;
      param_3[1] = param_3[1] + iVar3;
      param_3 = param_3 + 2;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 5) {
    do {
      pbVar1 = param_1;
      param_1 = param_1 + 1;
      iVar3 = (int)((uint)*pbVar1 << 8 ^ 0x8000) >> 3;
      *param_3 = *param_3 + iVar3;
      param_3[1] = param_3[1] + iVar3;
      param_3 = param_3 + 2;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 6) {
    do {
      pbVar1 = param_1;
      param_1 = param_1 + 1;
      iVar3 = (int)((uint)*pbVar1 << 8 ^ 0x8000) >> 2;
      *param_3 = *param_3 + iVar3;
      param_3[1] = param_3[1] + iVar3;
      param_3 = param_3 + 2;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 7) {
    do {
      pbVar1 = param_1;
      param_1 = param_1 + 1;
      iVar3 = (int)((uint)*pbVar1 << 8 ^ 0x8000) >> 1;
      *param_3 = *param_3 + iVar3;
      param_3[1] = param_3[1] + iVar3;
      param_3 = param_3 + 2;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else {
    do {
      pbVar1 = param_1;
      param_1 = param_1 + 1;
      uVar2 = (uint)*pbVar1 << 8 ^ 0x8000;
      *param_3 = *param_3 + uVar2;
      param_3[1] = param_3[1] + uVar2;
      param_3 = param_3 + 2;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  return;
}



// ==== 1000:0170  audio_MixS16 ====

/* [audio] 386 asm: accumulate 16-bit samples into mix buffer */

void __cdecl16far
audio_MixS16(uint *param_1,undefined2 param_2,int *param_3,undefined2 param_4,int param_5,
            int param_6)

{
  uint *puVar1;
  uint uVar2;
  
  param_5 = param_5 >> 1;
  if (param_6 == 1) {
    do {
      puVar1 = param_1;
      param_1 = param_1 + 1;
      uVar2 = *puVar1;
      *param_3 = *param_3 + ((int)(uVar2 << 8 ^ 0x8000) >> 7);
      param_3[1] = param_3[1] + ((int)(uVar2 & 0xff00 ^ 0x8000) >> 7);
      param_3 = param_3 + 2;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 2) {
    do {
      puVar1 = param_1;
      param_1 = param_1 + 1;
      uVar2 = *puVar1;
      *param_3 = *param_3 + ((int)(uVar2 << 8 ^ 0x8000) >> 6);
      param_3[1] = param_3[1] + ((int)(uVar2 & 0xff00 ^ 0x8000) >> 6);
      param_3 = param_3 + 2;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 3) {
    do {
      puVar1 = param_1;
      param_1 = param_1 + 1;
      uVar2 = *puVar1;
      *param_3 = *param_3 + ((int)(uVar2 << 8 ^ 0x8000) >> 5);
      param_3[1] = param_3[1] + ((int)(uVar2 & 0xff00 ^ 0x8000) >> 5);
      param_3 = param_3 + 2;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 4) {
    do {
      puVar1 = param_1;
      param_1 = param_1 + 1;
      uVar2 = *puVar1;
      *param_3 = *param_3 + ((int)(uVar2 << 8 ^ 0x8000) >> 4);
      param_3[1] = param_3[1] + ((int)(uVar2 & 0xff00 ^ 0x8000) >> 4);
      param_3 = param_3 + 2;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 5) {
    do {
      puVar1 = param_1;
      param_1 = param_1 + 1;
      uVar2 = *puVar1;
      *param_3 = *param_3 + ((int)(uVar2 << 8 ^ 0x8000) >> 3);
      param_3[1] = param_3[1] + ((int)(uVar2 & 0xff00 ^ 0x8000) >> 3);
      param_3 = param_3 + 2;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 6) {
    do {
      puVar1 = param_1;
      param_1 = param_1 + 1;
      uVar2 = *puVar1;
      *param_3 = *param_3 + ((int)(uVar2 << 8 ^ 0x8000) >> 2);
      param_3[1] = param_3[1] + ((int)(uVar2 & 0xff00 ^ 0x8000) >> 2);
      param_3 = param_3 + 2;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 7) {
    do {
      puVar1 = param_1;
      param_1 = param_1 + 1;
      uVar2 = *puVar1;
      *param_3 = *param_3 + ((int)(uVar2 << 8 ^ 0x8000) >> 1);
      param_3[1] = param_3[1] + ((int)(uVar2 & 0xff00 ^ 0x8000) >> 1);
      param_3 = param_3 + 2;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else {
    do {
      puVar1 = param_1;
      param_1 = param_1 + 1;
      uVar2 = *puVar1;
      *param_3 = *param_3 + (uVar2 << 8 ^ 0x8000);
      param_3[1] = param_3[1] + (uVar2 & 0xff00 ^ 0x8000);
      param_3 = param_3 + 2;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  return;
}



// ==== 1000:0308  FUN_1000_0308 ====

void __cdecl16far FUN_1000_0308(undefined2 *param_1,undefined2 param_2,uint param_3)

{
  undefined2 *puVar1;
  
  for (param_3 = param_3 >> 1; param_3 != 0; param_3 = param_3 - 1) {
    puVar1 = param_1;
    param_1 = param_1 + 1;
    *puVar1 = 0x8080;
  }
  return;
}



// ==== 1000:0330  audio_CopyU8 ====

/* [audio] 386 asm: 8-bit sample conversion/copy */

void __cdecl16far
audio_CopyU8(byte *param_1,undefined2 param_2,byte *param_3,undefined2 param_4,int param_5,
            int param_6)

{
  byte *pbVar1;
  
  if (param_6 == 1) {
    do {
      pbVar1 = param_1;
      param_1 = param_1 + 1;
      *param_3 = *pbVar1 >> 7;
      param_3 = param_3 + 1;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 2) {
    do {
      pbVar1 = param_1;
      param_1 = param_1 + 1;
      *param_3 = *pbVar1 >> 6;
      param_3 = param_3 + 1;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 3) {
    do {
      pbVar1 = param_1;
      param_1 = param_1 + 1;
      *param_3 = *pbVar1 >> 5;
      param_3 = param_3 + 1;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 4) {
    do {
      pbVar1 = param_1;
      param_1 = param_1 + 1;
      *param_3 = *pbVar1 >> 4;
      param_3 = param_3 + 1;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 5) {
    do {
      pbVar1 = param_1;
      param_1 = param_1 + 1;
      *param_3 = *pbVar1 >> 3;
      param_3 = param_3 + 1;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 6) {
    do {
      pbVar1 = param_1;
      param_1 = param_1 + 1;
      *param_3 = *pbVar1 >> 2;
      param_3 = param_3 + 1;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 7) {
    do {
      pbVar1 = param_1;
      param_1 = param_1 + 1;
      *param_3 = *pbVar1 >> 1;
      param_3 = param_3 + 1;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else {
    do {
      pbVar1 = param_1;
      param_1 = param_1 + 1;
      *param_3 = *pbVar1;
      param_3 = param_3 + 1;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  return;
}



// ==== 1000:03f8  audio_Convert16to8 ====

/* [audio] 386 asm: 16-bit -> 8-bit conversion */

void __cdecl16far
audio_Convert16to8(uint *param_1,undefined2 param_2,undefined1 *param_3,undefined2 param_4,
                  int param_5,int param_6)

{
  uint *puVar1;
  
  param_5 = param_5 >> 1;
  if (param_6 == 1) {
    do {
      puVar1 = param_1;
      param_1 = param_1 + 1;
      *param_3 = (char)((*puVar1 & 0xff) + (*puVar1 >> 8) >> 8);
      param_3 = param_3 + 1;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 2) {
    do {
      puVar1 = param_1;
      param_1 = param_1 + 1;
      *param_3 = (char)((*puVar1 & 0xff) + (*puVar1 >> 8) >> 7);
      param_3 = param_3 + 1;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 3) {
    do {
      puVar1 = param_1;
      param_1 = param_1 + 1;
      *param_3 = (char)((*puVar1 & 0xff) + (*puVar1 >> 8) >> 6);
      param_3 = param_3 + 1;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 4) {
    do {
      puVar1 = param_1;
      param_1 = param_1 + 1;
      *param_3 = (char)((*puVar1 & 0xff) + (*puVar1 >> 8) >> 5);
      param_3 = param_3 + 1;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 5) {
    do {
      puVar1 = param_1;
      param_1 = param_1 + 1;
      *param_3 = (char)((*puVar1 & 0xff) + (*puVar1 >> 8) >> 4);
      param_3 = param_3 + 1;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 6) {
    do {
      puVar1 = param_1;
      param_1 = param_1 + 1;
      *param_3 = (char)((*puVar1 & 0xff) + (*puVar1 >> 8) >> 3);
      param_3 = param_3 + 1;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else if (param_6 == 7) {
    do {
      puVar1 = param_1;
      param_1 = param_1 + 1;
      *param_3 = (char)((*puVar1 & 0xff) + (*puVar1 >> 8) >> 2);
      param_3 = param_3 + 1;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  else {
    do {
      puVar1 = param_1;
      param_1 = param_1 + 1;
      *param_3 = (char)((*puVar1 & 0xff) + (*puVar1 >> 8) >> 1);
      param_3 = param_3 + 1;
      param_5 = param_5 + -1;
    } while (param_5 != 0);
  }
  return;
}



// ==== 1000:05ea  _lseek ====

/* WARNING: Removing unreachable block (ram,0x10000669) */
/* WARNING: Removing unreachable block (ram,0x10000635) */
/* WARNING: Removing unreachable block (ram,0x100006ab) */
/* WARNING: Removing unreachable block (ram,0x1000068c) */
/* [crt] DOS int 21h seek */

void _lseek(undefined2 param_1,uint param_2,uint param_3,uint param_4,uint param_5)

{
  code *pcVar1;
  bool bVar2;
  undefined4 uVar3;
  
  if (((DAT_1030_0c10 <= param_2) && (DAT_1030_0de4 != 0)) && (param_2 < 3)) goto LAB_1000_06bb;
  if ((DAT_1030_0cce != 0) && ((param_4 & 0x8000) != 0)) {
    if (param_5 == 0) goto LAB_1000_06bb;
    bVar2 = false;
    pcVar1 = (code *)swi(0x21);
    uVar3 = (*pcVar1)();
    if (bVar2) goto LAB_1000_06bb;
    if ((param_5 & 2) == 0) {
      if ((int)((int)((ulong)uVar3 >> 0x10) + param_4 + (uint)CARRY2((uint)uVar3,param_3)) < 0)
      goto LAB_1000_06bb;
    }
    else {
      pcVar1 = (code *)swi(0x21);
      uVar3 = (*pcVar1)(uVar3);
      if ((int)((int)((ulong)uVar3 >> 0x10) + param_4 + (uint)CARRY2((uint)uVar3,param_3)) < 0) {
        pcVar1 = (code *)swi(0x21);
        (*pcVar1)();
        goto LAB_1000_06bb;
      }
    }
  }
  bVar2 = false;
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  if (!bVar2) {
    *(byte *)(param_2 + 0xc16) = *(byte *)(param_2 + 0xc16) & 0xfd;
  }
LAB_1000_06bb:
  __dosretax();
  return;
}



// ==== 1000:06c6  atof ====

/* [crt] returns pointer to static double at DAT_1030_2950 */

undefined2 * __cdecl16far atof(char *param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 in_DX;
  undefined2 uVar3;
  
  while (uVar3 = (undefined2)((ulong)param_1 >> 0x10), (*(byte *)(*param_1 + 0xa87) & 8) != 0) {
    param_1 = (char *)CONCAT22(uVar3,(char *)param_1 + 1);
  }
  uVar1 = _fstrlen((char *)param_1,uVar3,0,0);
  iVar2 = lib_crt_1000_4842((char *)param_1,uVar3,uVar1);
  DAT_1030_2950 = *(undefined2 *)(iVar2 + 8);
  DAT_1030_2952 = *(undefined2 *)(iVar2 + 10);
  DAT_1030_2954 = *(undefined2 *)(iVar2 + 0xc);
  DAT_1030_2956 = *(undefined2 *)(iVar2 + 0xe);
  return (undefined2 *)&DAT_1030_2950;
}



// ==== 1000:0724  FUN_1000_0724 ====

int __cdecl16far FUN_1000_0724(int param_1)

{
  return param_1 + 0x20;
}



// ==== 1000:0736  tolower ====

/* [crt] ctype table at DS:0x0a87 */

int __cdecl16far tolower(int param_1)

{
  if ((*(byte *)(param_1 + 0xa87) & 1) != 0) {
    param_1 = param_1 + 0x20;
  }
  return param_1;
}



// ==== 1000:0754  FUN_1000_0754 ====

int __cdecl16far FUN_1000_0754(int param_1)

{
  return param_1 + -0x20;
}



// ==== 1000:0766  FUN_1000_0766 ====

int __cdecl16far FUN_1000_0766(int param_1)

{
  if ((*(byte *)(param_1 + 0xa87) & 2) != 0) {
    param_1 = param_1 + -0x20;
  }
  return param_1;
}



// ==== 1000:0784  crt_abort ====

/* [crt] FatalAppExit ABNORMAL PROGRAM TERMINATION */

void __cdecl16far crt_abort(void)

{
  undefined2 unaff_CS;
  
  FATALAPPEXIT(unaff_CS,(char *)s_<<NMSG>>ABNORMAL_PROGRAM_TERMINA_1030_1146 + 8,0x1030);
  return;
}



// ==== 1000:07a6  __aFahdiff ====

/* [crt] huge pointer difference helper */

undefined4 __stdcall16far __aFahdiff(uint param_1,uint param_2,uint param_3,uint param_4)

{
  return CONCAT22(((param_2 >> 8) - (param_4 >> 8)) - (uint)(param_1 < param_3),param_1 - param_3);
}



// ==== 1000:07c6  sprintf ====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* [crt]  */

undefined2 __cdecl16far sprintf(undefined1 *param_1,undefined2 param_2)

{
  undefined1 *puVar1;
  undefined2 uVar2;
  
  DAT_1030_2842 = 0x42;
  DAT_1030_283e = param_1;
  DAT_1030_2840 = param_2;
  _DAT_1030_2838 = (undefined1 *)CONCAT22(param_2,param_1);
  DAT_1030_283c = 0x7fff;
  uVar2 = _output();
  puVar1 = _DAT_1030_2838;
  DAT_1030_283c = DAT_1030_283c + -1;
  if (DAT_1030_283c < 0) {
    _flsbuf(0,(undefined2 *)&DAT_1030_2838,0x1030);
  }
  else {
    _DAT_1030_2838 = (undefined1 *)CONCAT22(_DAT_1030_283a,DAT_1030_2838 + 1);
    *puVar1 = 0;
  }
  return uVar2;
}



// ==== 1000:0834  _filelength ====

/* [crt]  */

undefined2 __cdecl16far _filelength(int param_1)

{
  int iVar1;
  long lVar2;
  long lVar3;
  undefined2 local_8;
  
  if (-1 < param_1) {
    if (DAT_1030_0de4 == 0) {
      iVar1 = DAT_1030_0c10;
    }
    else {
      iVar1 = DAT_1030_0c14;
    }
    if (param_1 < iVar1) {
      lVar2 = _lseek();
      if (lVar2 == -1) {
        local_8 = 0xffff;
      }
      else {
        lVar3 = _lseek(0x1000,param_1,0,0,2);
        local_8 = (undefined2)lVar3;
        if (lVar3 != lVar2) {
          _lseek(0x1000,param_1,lVar2,0);
        }
      }
      return local_8;
    }
  }
  DAT_1030_0bfe = 9;
  return 0xffff;
}



// ==== 1000:08ce  lib_crt_1000_08ce ====

/* [lib] classified: no specific evidence */

char * __cdecl16far lib_crt_1000_08ce(char *param_1,char param_2)

{
  char *pcVar1;
  uint uVar2;
  char *pcVar3;
  char *pcVar4;
  undefined2 uVar5;
  bool bVar6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar3 = (char *)param_1;
  bVar6 = true;
  uVar2 = 0xffff;
  pcVar4 = pcVar3;
  do {
    if (uVar2 == 0) break;
    uVar2 = uVar2 - 1;
    pcVar1 = pcVar4;
    pcVar4 = pcVar4 + 1;
    bVar6 = *pcVar1 == '\0';
  } while (!bVar6);
  uVar2 = ~uVar2;
  do {
    if (uVar2 == 0) break;
    uVar2 = uVar2 - 1;
    pcVar1 = pcVar3;
    pcVar3 = pcVar3 + 1;
    bVar6 = param_2 == *pcVar1;
  } while (!bVar6);
  if (!bVar6) {
    if (param_2 != '\0') {
      return (char *)0x0;
    }
    pcVar3 = pcVar3 + 1;
  }
  return pcVar3 + -1;
}



// ==== 1000:0900  lib_crt_1000_0900 ====

/* [lib] classified: no specific evidence */

char * __cdecl16far lib_crt_1000_0900(char *param_1,char param_2)

{
  char *pcVar1;
  uint uVar2;
  char *pcVar3;
  char *pcVar4;
  undefined2 uVar5;
  bool bVar6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar3 = (char *)param_1;
  uVar2 = 0xffff;
  do {
    if (uVar2 == 0) break;
    uVar2 = uVar2 - 1;
    pcVar1 = pcVar3;
    pcVar3 = pcVar3 + 1;
  } while (*pcVar1 != '\0');
  uVar2 = ~uVar2;
  pcVar4 = pcVar3 + -1;
  bVar6 = param_2 == '\0';
  if (bVar6) {
    if (*pcVar4 == '\0') {
      pcVar4 = pcVar3 + -2;
    }
  }
  else {
    do {
      if (uVar2 == 0) break;
      uVar2 = uVar2 - 1;
      pcVar1 = pcVar4;
      pcVar4 = pcVar4 + -1;
      bVar6 = param_2 == *pcVar1;
    } while (!bVar6);
    if (!bVar6) {
      return (char *)0x0;
    }
  }
  return pcVar4 + 1;
}



// ==== 1000:0934  _fmemmove ====

/* [crt] overlap-safe far memmove */

undefined2 * __cdecl16far _fmemmove(undefined2 *param_1,undefined2 *param_2,uint param_3)

{
  undefined1 *puVar1;
  undefined2 *puVar2;
  undefined1 *puVar3;
  undefined2 *puVar4;
  undefined1 *puVar5;
  uint uVar6;
  uint uVar7;
  undefined2 *puVar8;
  undefined1 *puVar9;
  undefined2 *puVar10;
  undefined1 *puVar11;
  undefined2 *puVar12;
  int iVar13;
  int iVar14;
  long lVar15;
  
  puVar10 = (undefined2 *)param_1;
  if (param_3 != 0) {
    iVar14 = (int)((ulong)param_2 >> 0x10);
    puVar8 = (undefined2 *)param_2;
    iVar13 = (int)((ulong)param_1 >> 0x10);
    lVar15 = __aFahdiff(puVar10,iVar13,puVar8,iVar14);
    puVar12 = puVar10;
    if ((lVar15 < 0) || ((uint)((uint)lVar15 < param_3) <= (uint)((ulong)lVar15 >> 0x10))) {
      while( true ) {
        uVar6 = ~(uint)puVar12;
        uVar6 = ((param_3 - 1) - uVar6 & -(uint)(param_3 - 1 < uVar6)) + uVar6;
        uVar7 = ~(uint)puVar8;
        uVar6 = (uVar6 - uVar7 & -(uint)(uVar6 < uVar7)) + uVar7 + 1;
        param_3 = param_3 - uVar6;
        for (uVar7 = uVar6 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
          puVar4 = puVar12;
          puVar12 = puVar12 + 1;
          puVar2 = puVar8;
          puVar8 = puVar8 + 1;
          *puVar4 = *puVar2;
        }
        for (uVar6 = (uint)((uVar6 & 1) != 0); uVar6 != 0; uVar6 = uVar6 - 1) {
          puVar4 = puVar12;
          puVar12 = (undefined2 *)((int)puVar12 + 1);
          puVar2 = puVar8;
          puVar8 = (undefined2 *)((int)puVar8 + 1);
          *(undefined1 *)puVar4 = *(undefined1 *)puVar2;
        }
        if (param_3 == 0) break;
        if (puVar8 == (undefined2 *)0x0) {
          iVar14 = iVar14 + 0x6c;
        }
        if (puVar12 == (undefined2 *)0x0) {
          iVar13 = iVar13 + 0x6c;
        }
      }
    }
    else {
      uVar6 = param_3 - 1;
      puVar9 = (undefined1 *)((int)puVar8 + uVar6);
      if (CARRY2((uint)puVar8,uVar6)) {
        iVar14 = iVar14 + 0x6c;
      }
      puVar11 = (undefined1 *)((int)puVar10 + uVar6);
      if (CARRY2((uint)puVar10,uVar6)) {
        iVar13 = iVar13 + 0x6c;
      }
      while( true ) {
        puVar5 = puVar9 + ((int)(puVar11 +
                                ((int)(param_3 - 1) - (int)puVar11 &
                                -(uint)((undefined1 *)(param_3 - 1) < puVar11))) - (int)puVar9 &
                          -(uint)(puVar11 + ((int)(param_3 - 1) - (int)puVar11 &
                                            -(uint)((undefined1 *)(param_3 - 1) < puVar11)) < puVar9
                                 )) + 1;
        param_3 = param_3 - (int)puVar5;
        for (; puVar5 != (undefined1 *)0x0; puVar5 = puVar5 + -1) {
          puVar3 = puVar11;
          puVar11 = puVar11 + -1;
          puVar1 = puVar9;
          puVar9 = puVar9 + -1;
          *puVar3 = *puVar1;
        }
        if (param_3 == 0) break;
        if (puVar9 == (undefined1 *)0xffff) {
          iVar14 = iVar14 + -0x6c;
        }
        if (puVar11 == (undefined1 *)0xffff) {
          iVar13 = iVar13 + -0x6c;
        }
      }
    }
  }
  return puVar10;
}



// ==== 1000:09fe  __aFldiv ====

/* WARNING: Removing unreachable block (ram,0x10000a89) */
/* [crt] signed 32-bit divide */

undefined2 __cdecl16far __aFldiv(uint param_1,uint param_2,uint param_3,uint param_4)

{
  uint uVar1;
  ulong uVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  bool bVar6;
  bool bVar7;
  bool bVar8;
  ulong uVar9;
  
  bVar8 = (int)param_2 < 0;
  if (bVar8) {
    bVar6 = param_1 != 0;
    param_1 = -param_1;
    param_2 = -(uint)bVar6 - param_2;
  }
  uVar2 = CONCAT22(param_2,param_1);
  bVar6 = bVar8;
  if ((int)param_4 < 0) {
    bVar6 = !bVar8;
    bVar7 = param_3 != 0;
    param_3 = -param_3;
    param_4 = -(uint)bVar7 - param_4;
  }
  if (param_4 == 0) {
    DAT_1030_0b8a = param_2 / param_3;
    uVar9 = (ulong)param_2 % (ulong)param_3 << 0x10 | (ulong)param_1;
    iVar3 = (int)(uVar9 / param_3);
    uVar9 = uVar9 % (ulong)param_3;
  }
  else {
    uVar4 = param_3;
    uVar5 = param_4;
    do {
      uVar1 = uVar5 & 1;
      uVar5 = uVar5 >> 1;
      uVar4 = (uint)(CONCAT12(uVar1 != 0,uVar4) >> 1);
      uVar1 = param_2 & 1;
      param_2 = param_2 >> 1;
      param_1 = (uint)(CONCAT12(uVar1 != 0,param_1) >> 1);
    } while (uVar5 != 0);
    iVar3 = (int)(CONCAT22(param_2,param_1) / (ulong)uVar4);
    uVar9 = __aFlmul(param_3,param_4,iVar3,0);
    if (uVar2 < uVar9) {
      iVar3 = iVar3 + -1;
      uVar9 = uVar9 - CONCAT22(param_4,param_3);
    }
    uVar9 = uVar9 - uVar2;
    bVar8 = !bVar8;
    DAT_1030_0b8a = 0;
  }
  if (bVar8) {
    uVar9 = CONCAT22(-(uint)((int)uVar9 != 0) - (int)(uVar9 >> 0x10),-(int)uVar9);
  }
  if (bVar6) {
    bVar8 = iVar3 != 0;
    iVar3 = -iVar3;
    DAT_1030_0b8a = -(uint)bVar8 - DAT_1030_0b8a;
  }
  DAT_1030_0b8e = (int)(uVar9 >> 0x10);
  DAT_1030_0b8c = (int)uVar9;
  DAT_1030_0b88 = iVar3;
  return 0xb88;
}



// ==== 1000:0ad8  srand ====

/* [crt]  */

void __cdecl16far srand(undefined2 param_1)

{
  DAT_1030_0b90 = param_1;
  DAT_1030_0b92 = 0;
  return;
}



// ==== 1000:0af0  rand ====

/* [crt] LCG 0x343FD/0x269EC3 */

uint __cdecl16far rand(void)

{
  long lVar1;
  
  lVar1 = __aFlmul(DAT_1030_0b90,DAT_1030_0b92,0x43fd,3);
  DAT_1030_0b92 = (uint)((ulong)(lVar1 + 0x269ec3) >> 0x10);
  DAT_1030_0b90 = (int)(lVar1 + 0x269ec3);
  return DAT_1030_0b92 & 0x7fff;
}



// ==== 1000:0b24  _mkdir ====

/* WARNING: Removing unreachable block (ram,0x10000b4b) */
/* [crt] DOS 39h */

void _mkdir(void)

{
  code *pcVar1;
  int unaff_BP;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)(0x1030,unaff_BP + 1);
  __dosret0();
  return;
}



// ==== 1000:0b32  _chdir ====

/* WARNING: Removing unreachable block (ram,0x10000b4b) */
/* [crt] DOS 3Bh */

void _chdir(void)

{
  code *pcVar1;
  int unaff_BP;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)(0x1030,unaff_BP + 1);
  __dosret0();
  return;
}



// ==== 1000:0b58  FUN_1000_0b58 ====

/* WARNING: Removing unreachable block (ram,0x10000b71) */

void FUN_1000_0b58(undefined2 param_1,undefined4 param_2)

{
  char cVar1;
  code *pcVar2;
  char *pcVar3;
  int unaff_BP;
  bool bVar4;
  undefined4 uVar5;
  
  bVar4 = false;
  pcVar2 = (code *)swi(0x21);
  uVar5 = (*pcVar2)(0x1030,unaff_BP + 1);
  pcVar3 = (char *)((ulong)uVar5 >> 0x10);
  if ((bVar4) && ((int)uVar5 == 0x10)) {
    while( true ) {
      cVar1 = *pcVar3;
      pcVar3 = pcVar3 + 1;
      if (cVar1 == '\0') break;
      if ((cVar1 == '?') || (cVar1 == '*')) break;
    }
  }
  __dosret0();
  return;
}



// ==== 1000:0b98  _getdrive ====

/* WARNING: Removing unreachable block (ram,0x10000bad) */
/* [crt] DOS 19h */

int __cdecl16far _getdrive(void)

{
  code *pcVar1;
  byte bVar2;
  int unaff_BP;
  
  pcVar1 = (code *)swi(0x21);
  bVar2 = (*pcVar1)(unaff_BP + 1);
  return bVar2 + 1;
}



// ==== 1000:0bc2  _chdrive ====

/* WARNING: Removing unreachable block (ram,0x10000bdb) */
/* WARNING: Removing unreachable block (ram,0x10000bef) */
/* [crt] DOS 0Eh */

undefined2 __cdecl16far _chdrive(char param_1)

{
  code *pcVar1;
  char cVar2;
  undefined2 uVar3;
  int unaff_BP;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)(unaff_BP + 1);
  pcVar1 = (code *)swi(0x21);
  cVar2 = (*pcVar1)();
  uVar3 = 0xffff;
  if ((char)(cVar2 + '\x01') == param_1) {
    uVar3 = 0;
  }
  return uVar3;
}



// ==== 1000:0c0c  _fstat ====

/* [crt] uses IOCTL 4400h */

undefined2 __cdecl16far _fstat(uint param_1,uint *param_2)

{
  undefined2 uVar1;
  uint uVar2;
  uint in_DX;
  uint *puVar3;
  int unaff_BP;
  undefined4 uVar4;
  uint local_22;
  uint local_20;
  int local_1a;
  undefined2 local_18;
  uint local_16;
  uint local_a;
  undefined4 local_8;
  undefined2 local_4;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  local_4 = 0x1030;
  local_18 = 0x4400;
  local_16 = param_1;
  intdosx(&local_18);
  if (local_1a == 0) {
    local_a = local_20 & 0x80;
    uVar1 = (undefined2)((ulong)param_2 >> 0x10);
    puVar3 = (uint *)param_2;
    *param_2 = local_20 & 0x3f;
    puVar3[6] = local_20 & 0x3f;
    puVar3[2] = 0;
    puVar3[5] = 0;
    puVar3[4] = 0;
    puVar3[1] = param_1;
    puVar3[3] = 1;
    puVar3[2] = (-(uint)((*(byte *)(param_1 + 0xc16) & 0x10) == 0) & 0x92) + 0x124;
    local_18 = 0x5700;
    intdosx(&local_18);
    uVar2 = lib_crt_1000_398a(local_20 >> 9,(local_20 & 0x1e0) >> 5,local_20 & 0x1f,local_22 >> 0xb,
                              (local_22 & 0x7e0) >> 5,(local_22 & 0x1f) * 2);
    puVar3[0xd] = uVar2;
    puVar3[0xe] = in_DX;
    puVar3[0xb] = uVar2;
    puVar3[0xc] = in_DX;
    puVar3[9] = uVar2;
    puVar3[10] = in_DX;
    if (local_a == 0) {
      local_8 = _lseek(0x1000,param_1,0,0,1);
      uVar4 = _lseek(0x1000,param_1,0,0,2);
      puVar3[7] = (uint)uVar4;
      puVar3[8] = (uint)((ulong)uVar4 >> 0x10);
      _lseek(0x1000,param_1,local_8,0);
      *(byte *)((int)puVar3 + 5) = *(byte *)((int)puVar3 + 5) | 0x80;
    }
    else {
      puVar3[8] = 0;
      puVar3[7] = 0;
      *param_2 = param_1;
      puVar3[6] = param_1;
      *(byte *)((int)puVar3 + 5) = *(byte *)((int)puVar3 + 5) | 0x20;
    }
    uVar1 = 0;
  }
  else {
    uVar1 = 0xffff;
  }
  return uVar1;
}



// ==== 1000:0d6e  __dtoxmode ====

/* [crt] stat mode helper */

uint __cdecl16near __dtoxmode(byte param_1,char *param_2)

{
  char *pcVar1;
  int iVar2;
  int iVar3;
  int in_DX;
  char *pcVar4;
  uint uVar5;
  undefined2 uVar6;
  undefined4 local_8;
  
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  pcVar4 = (char *)param_2;
  pcVar1 = pcVar4;
  if (pcVar4[1] == ':') {
    pcVar1 = pcVar4 + 2;
  }
  local_8 = (char *)CONCAT22(uVar6,pcVar1);
  if ((((*local_8 == '\\') || (*local_8 == '/')) && (pcVar1[1] == '\0')) ||
     (((param_1 & 0x10) != 0 || (*local_8 == '\0')))) {
    uVar5 = 0x4040;
  }
  else {
    uVar5 = 0x8000;
  }
  uVar5 = uVar5 | CONCAT11(1,-((param_1 & 1) == 0) & 0x80);
  iVar2 = lib_crt_1000_0900(pcVar4,uVar6,0x2e);
  if (in_DX != 0 || iVar2 != 0) {
    iVar3 = lib_crt_1000_3a88(iVar2,in_DX,0xb94,0x1030);
    if (iVar3 != 0) {
      iVar3 = lib_crt_1000_3a88(iVar2,in_DX,0xb99,0x1030);
      if (iVar3 != 0) {
        iVar2 = lib_crt_1000_3a88(iVar2,in_DX,0xb9e,0x1030);
        if (iVar2 != 0) goto LAB_1000_0e34;
      }
    }
    uVar5 = uVar5 | 0x40;
  }
LAB_1000_0e34:
  return uVar5 | (uVar5 & 0x1c0) >> 3 | (uVar5 & 0x1c0) >> 6;
}



// ==== 1000:0e52  _stat ====

/* [crt] used by vet_NeedsRecompile */

undefined2 __cdecl16far _stat(char *param_1,int *param_2)

{
  int iVar1;
  undefined2 uVar2;
  int in_DX;
  uint uVar3;
  int *piVar4;
  int unaff_BP;
  undefined4 uVar5;
  undefined1 local_13a [260];
  int local_36;
  uint local_34;
  int local_32;
  undefined1 local_30 [21];
  char local_1b;
  uint local_1a;
  uint local_18;
  int local_16;
  int local_14;
  undefined2 local_4;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  local_4 = 0x1030;
  iVar1 = lib_crt_1000_3ace((char *)param_1,param_1._2_2_,0xba3,0x1030);
  if (in_DX == 0 && iVar1 == 0) {
    if (((char *)param_1)[1] == ':') {
      if ((*param_1 != '\0') && (((char *)param_1)[2] == '\0')) goto LAB_1000_0e78;
      if ((*(byte *)(*param_1 + 0xa87) & 1) == 0) {
        local_32 = (int)*param_1;
      }
      else {
        local_32 = *param_1 + 0x20;
      }
      local_32 = local_32 + -0x60;
    }
    else {
      local_32 = _getdrive();
    }
    uVar5 = _dos_findfirst(0x1000,(char *)param_1,param_1._2_2_,0x16,local_30);
    uVar3 = (uint)((ulong)uVar5 >> 0x10);
    if ((int)uVar5 != 0) {
      local_34 = lib_crt_1000_3ace((char *)param_1,param_1._2_2_,0xba6,0x1030);
      local_34 = uVar3 | local_34;
      if ((((local_34 == 0) ||
           (local_36 = lib_crt_1000_3b5e(local_13a), local_34 == 0 && local_36 == 0)) ||
          (iVar1 = _fstrlen(local_36,local_34), iVar1 != 3)) ||
         (iVar1 = _dos_drivevalid(local_32), iVar1 == 0)) goto LAB_1000_0e78;
      local_1b = '\x10';
      local_14 = 0;
      local_16 = 0;
      local_18 = 0x21;
      local_1a = 0;
    }
    uVar2 = (undefined2)((ulong)param_2 >> 0x10);
    piVar4 = (int *)param_2;
    piVar4[1] = 0;
    piVar4[5] = 0;
    piVar4[4] = 0;
    *param_2 = local_32 + -1;
    piVar4[6] = local_32 + -1;
    iVar1 = __dtoxmode((int)local_1b,(char *)param_1,param_1._2_2_);
    piVar4[2] = iVar1;
    piVar4[3] = 1;
    piVar4[7] = local_16;
    piVar4[8] = local_14;
    iVar1 = lib_crt_1000_398a(local_18 >> 9,(local_18 & 0x1e0) >> 5,local_18 & 0x1f,local_1a >> 0xb,
                              (local_1a & 0x7e0) >> 5,(local_1a & 0x1f) * 2);
    piVar4[0xd] = iVar1;
    piVar4[0xe] = local_14;
    piVar4[0xb] = iVar1;
    piVar4[0xc] = local_14;
    piVar4[9] = iVar1;
    piVar4[10] = local_14;
    uVar2 = 0;
  }
  else {
LAB_1000_0e78:
    DAT_1030_0bfe = 2;
    uVar2 = 0xffff;
  }
  return uVar2;
}



// ==== 1000:1000  _dos_drivevalid ====

/* [crt] DOS 1Ch via intdos */

bool __cdecl16near _dos_drivevalid(undefined1 param_1)

{
  char cVar1;
  undefined1 local_10;
  undefined1 local_f;
  undefined1 local_a;
  
  local_f = 0x1c;
  local_a = param_1;
  cVar1 = lib_dos_1000_390c(&local_10);
  return cVar1 != -1;
}



// ==== 1000:1042  _unlink ====

/* WARNING: Removing unreachable block (ram,0x1000105b) */
/* [crt] DOS 41h */

void _unlink(void)

{
  code *pcVar1;
  int unaff_BP;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)(0x1030,unaff_BP + 1);
  __dosret0();
  return;
}



// ==== 1000:1068  FUN_1000_1068 ====

/* WARNING: Removing unreachable block (ram,0x100010c7) */
/* WARNING: Removing unreachable block (ram,0x10001095) */
/* WARNING: Removing unreachable block (ram,0x100010a9) */
/* WARNING: Removing unreachable block (ram,0x100010e4) */

void FUN_1000_1068(void)

{
  code *pcVar1;
  undefined2 uVar2;
  int unaff_BP;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)(0x1030,unaff_BP + 1);
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  pcVar1 = (code *)swi(0x21);
  uVar2 = (*pcVar1)();
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)(uVar2);
  lib_crt_1000_2e73();
  return;
}



// ==== 1000:107a  _dos_findfirst ====

/* WARNING: Removing unreachable block (ram,0x100010c7) */
/* WARNING: Removing unreachable block (ram,0x10001095) */
/* WARNING: Removing unreachable block (ram,0x100010a9) */
/* WARNING: Removing unreachable block (ram,0x100010e4) */
/* [crt] DOS 2Fh/4Eh */

void _dos_findfirst(void)

{
  code *pcVar1;
  undefined2 uVar2;
  int unaff_BP;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)(0x1030,unaff_BP + 1);
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  pcVar1 = (code *)swi(0x21);
  uVar2 = (*pcVar1)();
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)(uVar2);
  lib_crt_1000_2e73();
  return;
}



// ==== 1000:118e  __aFlmul ====

/* [crt] 32-bit multiply helper */

long __stdcall16far __aFlmul(uint param_1,int param_2,uint param_3,int param_4)

{
  if (param_4 == 0 && param_2 == 0) {
    return (ulong)param_1 * (ulong)param_3;
  }
  return CONCAT22((int)((ulong)param_1 * (ulong)param_3 >> 0x10) +
                  param_2 * param_3 + param_1 * param_4,(int)((ulong)param_1 * (ulong)param_3));
}



// ==== 1000:11c0  __aFuldiv ====

/* [crt] unsigned 32-bit divide */

undefined4 __stdcall16far __aFuldiv(uint param_1,uint param_2,uint param_3,uint param_4)

{
  ulong uVar1;
  long lVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  
  if (param_4 == 0) {
    uVar4 = param_2 / param_3;
    iVar5 = (int)(((ulong)param_2 % (ulong)param_3 << 0x10 | (ulong)param_1) / (ulong)param_3);
  }
  else {
    uVar8 = param_1;
    uVar6 = param_4;
    uVar7 = param_2;
    uVar4 = param_3;
    do {
      uVar3 = uVar6 & 1;
      uVar6 = uVar6 >> 1;
      uVar4 = (uint)(CONCAT12(uVar3 != 0,uVar4) >> 1);
      uVar3 = uVar7 & 1;
      uVar7 = uVar7 >> 1;
      uVar8 = (uint)(CONCAT12(uVar3 != 0,uVar8) >> 1);
    } while (uVar6 != 0);
    uVar1 = CONCAT22(uVar7,uVar8) / (ulong)uVar4;
    iVar5 = (int)uVar1;
    lVar2 = (ulong)param_3 * (uVar1 & 0xffff);
    uVar4 = (uint)((ulong)lVar2 >> 0x10);
    uVar8 = uVar4 + iVar5 * param_4;
    if (((CARRY2(uVar4,iVar5 * param_4)) || (param_2 < uVar8)) ||
       ((param_2 <= uVar8 && (param_1 < (uint)lVar2)))) {
      iVar5 = iVar5 + -1;
    }
    uVar4 = 0;
  }
  return CONCAT22(uVar4,iVar5);
}



// ==== 1000:1220  lib_crt_1000_1220 ====

/* [lib] classified: no specific evidence */

char * __cdecl16far lib_crt_1000_1220(char *param_1,char param_2)

{
  char *pcVar1;
  uint uVar2;
  char *pcVar3;
  char *pcVar4;
  undefined2 uVar5;
  bool bVar6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar3 = (char *)param_1;
  bVar6 = true;
  uVar2 = 0xffff;
  pcVar4 = pcVar3;
  do {
    if (uVar2 == 0) break;
    uVar2 = uVar2 - 1;
    pcVar1 = pcVar4;
    pcVar4 = pcVar4 + 1;
    bVar6 = *pcVar1 == '\0';
  } while (!bVar6);
  uVar2 = ~uVar2;
  do {
    if (uVar2 == 0) break;
    uVar2 = uVar2 - 1;
    pcVar1 = pcVar3;
    pcVar3 = pcVar3 + 1;
    bVar6 = param_2 == *pcVar1;
  } while (!bVar6);
  if (!bVar6) {
    if (param_2 != '\0') {
      return (char *)0x0;
    }
    pcVar3 = pcVar3 + 1;
  }
  return pcVar3 + -1;
}



// ==== 1000:1252  _fstricmp ====

/* [crt]  */

int __cdecl16far _fstricmp(byte *param_1,byte *param_2)

{
  byte *pbVar1;
  byte bVar2;
  byte bVar3;
  char cVar4;
  byte *pbVar5;
  byte *pbVar6;
  
  pbVar6 = (byte *)param_2;
  pbVar5 = (byte *)param_1;
  bVar3 = 0xff;
  do {
    do {
      cVar4 = '\0';
      if (bVar3 == 0) goto LAB_1000_1291;
      pbVar1 = pbVar6;
      pbVar6 = pbVar6 + 1;
      bVar3 = *pbVar1;
      pbVar1 = pbVar5;
      pbVar5 = pbVar5 + 1;
    } while (*pbVar1 == bVar3);
    bVar2 = bVar3 + 0xbf + (-((byte)(bVar3 + 0xbf) < 0x1a) & 0x20U) + 0x41;
    bVar3 = *pbVar1 + 0xbf;
    bVar3 = bVar3 + (-(bVar3 < 0x1a) & 0x20U) + 0x41;
  } while (bVar3 == bVar2);
  cVar4 = (bVar3 < bVar2) * -2 + '\x01';
LAB_1000_1291:
  return (int)cVar4;
}



// ==== 1000:1298  _fstrncmp ====

/* [crt] used by anim_LoadCelPack to check "CELS" */

uint __cdecl16far _fstrncmp(char *param_1,char *param_2,int param_3)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar4 = 0;
  if (param_3 != 0) {
    uVar7 = (undefined2)((ulong)param_1 >> 0x10);
    pcVar6 = (char *)param_1;
    iVar3 = param_3;
    pcVar5 = pcVar6;
    do {
      if (iVar3 == 0) break;
      iVar3 = iVar3 + -1;
      pcVar1 = pcVar5;
      pcVar5 = pcVar5 + 1;
    } while (*pcVar1 != '\0');
    param_3 = param_3 - iVar3;
    uVar8 = (undefined2)((ulong)param_2 >> 0x10);
    pcVar5 = (char *)param_2;
    do {
      if (param_3 == 0) break;
      param_3 = param_3 + -1;
      pcVar2 = pcVar6;
      pcVar6 = pcVar6 + 1;
      pcVar1 = pcVar5;
      pcVar5 = pcVar5 + 1;
    } while (*pcVar1 == *pcVar2);
    uVar4 = 0;
    if ((byte)pcVar5[-1] <= (byte)pcVar6[-1]) {
      if (pcVar5[-1] == pcVar6[-1]) {
        return 0;
      }
      uVar4 = 0xfffe;
    }
    uVar4 = ~uVar4;
  }
  return uVar4;
}



// ==== 1000:12d4  FUN_1000_12d4 ====

char * __cdecl16far FUN_1000_12d4(char *param_1,char *param_2,int param_3)

{
  char *pcVar1;
  char *pcVar2;
  char *pcVar3;
  char *pcVar4;
  undefined2 uVar5;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar3 = (char *)param_2;
  pcVar4 = (char *)param_1;
  if (param_3 != 0) {
    do {
      pcVar1 = pcVar3;
      pcVar3 = pcVar3 + 1;
      if (*pcVar1 == '\0') break;
      pcVar2 = pcVar4;
      pcVar4 = pcVar4 + 1;
      *pcVar2 = *pcVar1;
      param_3 = param_3 + -1;
    } while (param_3 != 0);
    for (; param_3 != 0; param_3 = param_3 + -1) {
      pcVar1 = pcVar4;
      pcVar4 = pcVar4 + 1;
      *pcVar1 = '\0';
    }
  }
  return (char *)param_1;
}



// ==== 1000:12fe  _fstrrchr ====

/* [crt]  */

char * __cdecl16far _fstrrchr(char *param_1,char param_2)

{
  char *pcVar1;
  uint uVar2;
  char *pcVar3;
  char *pcVar4;
  undefined2 uVar5;
  bool bVar6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar3 = (char *)param_1;
  uVar2 = 0xffff;
  do {
    if (uVar2 == 0) break;
    uVar2 = uVar2 - 1;
    pcVar1 = pcVar3;
    pcVar3 = pcVar3 + 1;
  } while (*pcVar1 != '\0');
  uVar2 = ~uVar2;
  pcVar4 = pcVar3 + -1;
  bVar6 = param_2 == '\0';
  if (bVar6) {
    if (*pcVar4 == '\0') {
      pcVar4 = pcVar3 + -2;
    }
  }
  else {
    do {
      if (uVar2 == 0) break;
      uVar2 = uVar2 - 1;
      pcVar1 = pcVar4;
      pcVar4 = pcVar4 + -1;
      bVar6 = param_2 == *pcVar1;
    } while (!bVar6);
    if (!bVar6) {
      return (char *)0x0;
    }
  }
  return pcVar4 + 1;
}



// ==== 1000:1332  _fstrnicmp ====

/* [crt]  */

uint __cdecl16far _fstrnicmp(byte *param_1,byte *param_2,int param_3)

{
  byte bVar1;
  byte bVar2;
  uint uVar3;
  byte *pbVar4;
  byte *pbVar5;
  bool bVar6;
  
  pbVar4 = (byte *)param_1;
  pbVar5 = (byte *)param_2;
  uVar3 = 0;
  if (param_3 != 0) {
    do {
      bVar2 = *pbVar4;
      bVar1 = *pbVar5;
      if ((bVar2 == 0) || (bVar1 == 0)) break;
      pbVar4 = pbVar4 + 1;
      pbVar5 = pbVar5 + 1;
      if ((0x40 < bVar2) && (bVar2 < 0x5b)) {
        bVar2 = bVar2 + 0x20;
      }
      if ((0x40 < bVar1) && (bVar1 < 0x5b)) {
        bVar1 = bVar1 + 0x20;
      }
      bVar6 = bVar2 < bVar1;
      if (bVar2 != bVar1) goto LAB_1000_1378;
      param_3 = param_3 + -1;
    } while (param_3 != 0);
    uVar3 = 0;
    bVar6 = bVar2 < bVar1;
    if (bVar2 != bVar1) {
LAB_1000_1378:
      uVar3 = 0;
      if (!bVar6) {
        uVar3 = 0xfffe;
      }
      uVar3 = ~uVar3;
    }
  }
  return uVar3;
}



// ==== 1000:138a  __vec_ctor ====

/* [crt] vector constructor iterator */

void __stdcall16far
__vec_ctor(code *param_1,undefined2 param_2,int param_3,undefined2 param_4,undefined2 param_5,
          undefined2 param_6)

{
  int iVar1;
  
  iVar1 = param_3;
  while (iVar1 = iVar1 + -1, -1 < iVar1) {
    (*param_1)();
  }
  return;
}



// ==== 1000:13d0  crt_fp_thunk_a ====

/* [fp]  */

void crt_fp_thunk_a(void)

{
  lib_fp_1000_46ba();
  return;
}



// ==== 1000:13db  crt_fp_thunk_b ====

/* [fp]  */

void crt_fp_thunk_b(void)

{
  lib_fp_1000_46ba();
  return;
}



// ==== 1000:13e0  _ftol ====

/* [crt]  */

undefined2 __cdecl16far _ftol(void)

{
  longdouble in_ST0;
  undefined2 local_10;
  
  local_10 = (undefined2)(sqword)ROUND(in_ST0);
  return local_10;
}



// ==== 1000:1432  ios_ctor ====

/* [crt] iostreams ios::ios (vtable 1020:1a18; precision 6; fill ' ') */

undefined2 * __stdcall16far ios_ctor(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0x1a18;
  puVar1[1] = 0x1020;
  puVar1[3] = 0;
  puVar1[2] = 0;
  puVar1[4] = 4;
  puVar1[0xb] = 0;
  puVar1[10] = 0;
  puVar1[0xd] = 0;
  puVar1[0xc] = 0;
  puVar1[0xe] = 6;
  *(undefined1 *)(puVar1 + 0x10) = 0x20;
  puVar1[5] = 0;
  puVar1[6] = 0;
  puVar1[0xf] = 0;
  puVar1[9] = 0;
  return param_1;
}



// ==== 1000:1486  ios_ctor_streambuf ====

/* [crt]  */

undefined2 * __stdcall16far ios_ctor_streambuf(undefined2 *param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined2 *)param_1;
  *param_1 = 0x1a18;
  puVar2[1] = 0x1020;
  puVar2[2] = param_2;
  puVar2[3] = param_3;
  if (param_3 == 0 && param_2 == 0) {
    uVar1 = 4;
  }
  else {
    uVar1 = 0;
  }
  puVar2[4] = uVar1;
  puVar2[0xb] = 0;
  puVar2[10] = 0;
  puVar2[0xd] = 0;
  puVar2[0xc] = 0;
  puVar2[0xe] = 6;
  *(undefined1 *)(puVar2 + 0x10) = 0x20;
  puVar2[5] = 0;
  puVar2[6] = 0;
  puVar2[0xf] = 0;
  puVar2[9] = 0;
  return param_1;
}



// ==== 1000:14ea  ios_ctor_copy ====

/* [crt]  */

undefined2 * __stdcall16far ios_ctor_copy(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0x1a18;
  puVar1[1] = 0x1020;
  puVar1[3] = 0;
  puVar1[2] = 0;
  puVar1[9] = 0;
  ios_assign(puVar1,uVar2,param_2,param_3);
  return param_1;
}



// ==== 1000:1522  ios_dtor ====

/* [crt] iostreams ios::~ios */

void __stdcall16far ios_dtor(undefined2 *param_1)

{
  undefined4 *puVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined2 *)param_1;
  *param_1 = 0x1a18;
  puVar3[1] = 0x1020;
  if (puVar3[9] != 0) {
    puVar1 = (undefined4 *)puVar3[2];
    iVar2 = puVar3[3];
    if (iVar2 != 0 || puVar1 != (undefined4 *)0x0) {
      if (iVar2 != 0 || puVar1 != (undefined4 *)0x0) {
        (*(code *)*(undefined2 *)(undefined2 *)*puVar1)();
      }
    }
  }
  puVar3[3] = 0;
  puVar3[2] = 0;
  puVar3[4] = 4;
  return;
}



// ==== 1000:1590  ios_init ====

/* [crt] ios::init(streambuf*) */

void __stdcall16far ios_init(undefined4 param_1,int param_2,int param_3)

{
  undefined4 *puVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if (*(int *)(iVar3 + 0x12) != 0) {
    puVar1 = (undefined4 *)*(int *)(iVar3 + 4);
    iVar2 = *(int *)(iVar3 + 6);
    if (iVar2 != 0 || puVar1 != (undefined4 *)0x0) {
      if (iVar2 != 0 || puVar1 != (undefined4 *)0x0) {
        (*(code *)*(undefined2 *)(undefined2 *)*puVar1)();
      }
    }
  }
  *(int *)(iVar3 + 4) = param_2;
  *(int *)(iVar3 + 6) = param_3;
  if (param_3 == 0 && param_2 == 0) {
    *(byte *)(iVar3 + 8) = *(byte *)(iVar3 + 8) | 4;
  }
  else {
    *(byte *)(iVar3 + 8) = *(byte *)(iVar3 + 8) & 0xfb;
  }
  return;
}



// ==== 1000:1602  ios_assign ====

/* [crt] ios::operator= */

undefined4 __stdcall16far ios_assign(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  uVar1 = *(undefined2 *)(iVar2 + 0x16);
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  *(undefined2 *)(iVar3 + 0x14) = *(undefined2 *)(iVar2 + 0x14);
  *(undefined2 *)(iVar3 + 0x16) = uVar1;
  uVar1 = *(undefined2 *)(iVar2 + 0x1a);
  *(undefined2 *)(iVar3 + 0x18) = *(undefined2 *)(iVar2 + 0x18);
  *(undefined2 *)(iVar3 + 0x1a) = uVar1;
  *(int *)(iVar3 + 0x1c) = (int)*(char *)(iVar2 + 0x1c);
  *(undefined1 *)(iVar3 + 0x20) = *(undefined1 *)(iVar2 + 0x20);
  *(int *)(iVar3 + 0x1e) = (int)*(char *)(iVar2 + 0x1e);
  *(undefined2 *)(iVar3 + 8) = *(undefined2 *)(iVar2 + 8);
  if (*(int *)(iVar3 + 6) == 0 && *(int *)(iVar3 + 4) == 0) {
    *(byte *)(iVar3 + 8) = *(byte *)(iVar3 + 8) | 4;
  }
  return param_1;
}



// ==== 1000:1688  ios_xalloc ====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* [crt]  */

int __cdecl16far ios_xalloc(void)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  int in_DX;
  undefined2 uVar4;
  int local_8;
  
  iVar3 = operator_new((DAT_1030_0bd2 + 2) * 4);
  if (in_DX == 0 && iVar3 == 0) {
    iVar3 = -1;
  }
  else {
    for (local_8 = 0; local_8 <= DAT_1030_0bd2; local_8 = local_8 + 1) {
      iVar2 = local_8 * 4;
      uVar4 = (undefined2)((ulong)_DAT_1030_0bce >> 0x10);
      uVar1 = *(undefined2 *)(iVar2 + (int)_DAT_1030_0bce + 2);
      *(undefined2 *)(iVar2 + iVar3) = *(undefined2 *)(iVar2 + (int)_DAT_1030_0bce);
      *(undefined2 *)(iVar2 + iVar3 + 2) = uVar1;
    }
    DAT_1030_0bd2 = DAT_1030_0bd2 + 1;
    iVar2 = DAT_1030_0bd2 * 4;
    *(undefined2 *)(iVar2 + iVar3 + 2) = 0;
    *(undefined2 *)(iVar2 + iVar3) = 0;
    if (DAT_1030_0bd0 != 0 || DAT_1030_0bce != 0) {
      operator_delete(DAT_1030_0bce,DAT_1030_0bd0);
    }
    _DAT_1030_0bce = CONCAT22(in_DX,iVar3);
    iVar3 = DAT_1030_0bd2;
  }
  return iVar3;
}



// ==== 1000:1736  istream_get ====

/* [crt] istream::get() */

int __stdcall16far istream_get(undefined4 *param_1)

{
  byte *pbVar1;
  int iVar2;
  int iVar3;
  
  iVar3 = istream_ipfx((undefined4 *)param_1,param_1._2_2_,1);
  if (iVar3 == 0) {
    iVar3 = -1;
  }
  else {
    iVar2 = *(int *)((int)*param_1 + 2);
    iVar3 = lib_crt_1000_4e74(*(undefined2 *)((int)(undefined4 *)param_1 + iVar2 + 4),
                              *(undefined2 *)((int)(undefined4 *)param_1 + iVar2 + 6));
    if (iVar3 == -1) {
      pbVar1 = (byte *)((int)(undefined4 *)param_1 + iVar2 + 8);
      *pbVar1 = *pbVar1 | 1;
    }
    else {
      *(int *)((int)(undefined4 *)param_1 + 6) = *(int *)((int)(undefined4 *)param_1 + 6) + 1;
    }
  }
  return iVar3;
}



// ==== 1000:179a  istream_get_char ====

/* [crt] istream::get(char&) */

undefined4 * __stdcall16far istream_get_char(undefined4 *param_1,undefined1 *param_2)

{
  byte *pbVar1;
  int iVar2;
  int iVar3;
  undefined1 local_4;
  
  iVar2 = istream_ipfx((undefined4 *)param_1,param_1._2_2_,1);
  if (iVar2 != 0) {
    iVar2 = *(int *)((int)*param_1 + 2);
    iVar3 = lib_crt_1000_4e74(*(undefined2 *)((int)(undefined4 *)param_1 + iVar2 + 4),
                              *(undefined2 *)((int)(undefined4 *)param_1 + iVar2 + 6));
    if (iVar3 == -1) {
      pbVar1 = (byte *)((int)(undefined4 *)param_1 + iVar2 + 8);
      *pbVar1 = *pbVar1 | 3;
    }
    else {
      *(int *)((int)(undefined4 *)param_1 + 6) = *(int *)((int)(undefined4 *)param_1 + 6) + 1;
    }
    local_4 = (undefined1)iVar3;
    *param_2 = local_4;
  }
  return param_1;
}



// ==== 1000:1804  istream_read ====

/* [crt] istream::read via streambuf::xsgetn (used by vet_ReadCompiled) */

undefined4 * __stdcall16far
istream_read(undefined4 *param_1,uint param_2,undefined2 param_3,undefined2 param_4)

{
  byte *pbVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined2 uVar4;
  
  iVar3 = istream_ipfx((undefined4 *)param_1,param_1._2_2_,1);
  if (iVar3 != 0) {
    iVar3 = *(int *)((int)*param_1 + 2);
    puVar2 = (undefined2 *)
             ((int)*(undefined4 *)*(undefined4 *)((int)(undefined4 *)param_1 + iVar3 + 4) + 0x18);
    uVar4 = (*(code *)*puVar2)(0x1000,*(undefined2 *)((int)(undefined4 *)param_1 + iVar3 + 4),
                               *(undefined2 *)((int)(undefined4 *)param_1 + iVar3 + 6),param_2,
                               param_3,param_4);
    *(undefined2 *)((int)(undefined4 *)param_1 + 6) = uVar4;
    if (*(uint *)((int)(undefined4 *)param_1 + 6) < param_2) {
      pbVar1 = (byte *)((int)(undefined4 *)param_1 + *(int *)((int)*param_1 + 2) + 8);
      *pbVar1 = *pbVar1 | 3;
    }
  }
  return param_1;
}



// ==== 1000:1874  istream_getline ====

/* [crt] istream::get/getline(char*;int;char) */

undefined4 * __stdcall16far
istream_getline(undefined4 *param_1,byte param_2,int param_3,undefined4 param_4)

{
  byte *pbVar1;
  int iVar2;
  uint uVar3;
  uint local_6;
  undefined1 local_4;
  
  local_6 = 0;
  iVar2 = istream_ipfx((undefined4 *)param_1,param_1._2_2_,1);
  if ((iVar2 != 0) && (param_3 != 0)) {
    for (; local_6 < param_3 - 1U; local_6 = local_6 + 1) {
      iVar2 = *(int *)((int)*param_1 + 2);
      uVar3 = lib_crt_1000_4f22(*(undefined2 *)((int)(undefined4 *)param_1 + iVar2 + 4),
                                *(undefined2 *)((int)(undefined4 *)param_1 + iVar2 + 6));
      if (uVar3 == 0xffff) {
        pbVar1 = (byte *)((int)(undefined4 *)param_1 + iVar2 + 8);
        *pbVar1 = *pbVar1 | 1;
        if (local_6 == 0) {
          pbVar1 = (byte *)((int)(undefined4 *)param_1 + iVar2 + 8);
          *pbVar1 = *pbVar1 | 2;
        }
        break;
      }
      if (param_2 == uVar3) {
        if (*(int *)((undefined4 *)param_1 + 1) != 0) {
          *(int *)((int)(undefined4 *)param_1 + 6) = *(int *)((int)(undefined4 *)param_1 + 6) + 1;
          iVar2 = *(int *)((int)*param_1 + 2);
          lib_crt_1000_4ece(*(undefined2 *)((int)(undefined4 *)param_1 + iVar2 + 4),
                            *(undefined2 *)((int)(undefined4 *)param_1 + iVar2 + 6));
        }
        break;
      }
      if (param_4._2_2_ != 0 || (int)param_4 != 0) {
        local_4 = (undefined1)uVar3;
        *(undefined1 *)((int)param_4 + local_6) = local_4;
      }
      iVar2 = *(int *)((int)*param_1 + 2);
      lib_crt_1000_4ece(*(undefined2 *)((int)(undefined4 *)param_1 + iVar2 + 4),
                        *(undefined2 *)((int)(undefined4 *)param_1 + iVar2 + 6));
    }
    *(int *)((int)(undefined4 *)param_1 + 6) = *(int *)((int)(undefined4 *)param_1 + 6) + local_6;
  }
  if ((param_4._2_2_ != 0 || (int)param_4 != 0) && (param_3 != 0)) {
    *(undefined1 *)((int)param_4 + local_6) = 0;
  }
  *(undefined2 *)((undefined4 *)param_1 + 1) = 0;
  return param_1;
}



// ==== 1000:198e  ostream_put ====

/* [crt] ostream::put(char) */

undefined4 * __stdcall16far ostream_put(undefined4 *param_1,undefined1 param_2)

{
  byte *pbVar1;
  byte *pbVar2;
  undefined2 *puVar3;
  undefined4 uVar4;
  int iVar5;
  uint uVar6;
  int iVar7;
  undefined2 uVar8;
  
  iVar5 = ostream_opfx((undefined4 *)param_1,param_1._2_2_);
  if (iVar5 != 0) {
    iVar5 = *(int *)((int)*param_1 + 2);
    uVar4 = *(undefined4 *)((int)(undefined4 *)param_1 + iVar5 + 4);
    uVar8 = (undefined2)((ulong)uVar4 >> 0x10);
    iVar7 = (int)uVar4;
    if (*(uint *)(iVar7 + 0x16) < *(uint *)(iVar7 + 0x1a)) {
      iVar5 = *(int *)((int)*param_1 + 2);
      uVar4 = *(undefined4 *)((int)(undefined4 *)param_1 + iVar5 + 4);
      *(undefined1 *)*(undefined4 *)((int)uVar4 + 0x16) = param_2;
      uVar4 = *(undefined4 *)((int)(undefined4 *)param_1 + iVar5 + 4);
      uVar8 = (undefined2)((ulong)uVar4 >> 0x10);
      iVar5 = (int)uVar4;
      pbVar2 = (byte *)*(undefined2 *)(iVar5 + 0x16);
      *(int *)(iVar5 + 0x16) = *(int *)(iVar5 + 0x16) + 1;
      uVar6 = (uint)*pbVar2;
    }
    else {
      puVar3 = (undefined2 *)
               ((int)*(undefined4 *)*(undefined4 *)((int)(undefined4 *)param_1 + iVar5 + 4) + 0x1c);
      uVar6 = (*(code *)*puVar3)(0x1000,*(undefined2 *)((int)(undefined4 *)param_1 + iVar5 + 4),
                                 *(undefined2 *)((int)(undefined4 *)param_1 + iVar5 + 6),param_2);
    }
    if (uVar6 == 0xffff) {
      pbVar1 = (byte *)((int)(undefined4 *)param_1 + *(int *)((int)*param_1 + 2) + 8);
      *pbVar1 = *pbVar1 | 6;
    }
    ostream_osfx((undefined4 *)param_1,param_1._2_2_);
  }
  return param_1;
}



// ==== 1000:1a46  ostream_write ====

/* [crt] ostream::write via streambuf::xsputn */

undefined4 * __stdcall16far
ostream_write(undefined4 *param_1,int param_2,undefined2 param_3,undefined2 param_4)

{
  byte *pbVar1;
  undefined2 *puVar2;
  int iVar3;
  
  iVar3 = ostream_opfx((undefined4 *)param_1,param_1._2_2_);
  if (iVar3 != 0) {
    iVar3 = *(int *)((int)*param_1 + 2);
    puVar2 = (undefined2 *)
             ((int)*(undefined4 *)*(undefined4 *)((int)(undefined4 *)param_1 + iVar3 + 4) + 0x14);
    iVar3 = (*(code *)*puVar2)(0x1000,*(undefined2 *)((int)(undefined4 *)param_1 + iVar3 + 4),
                               *(undefined2 *)((int)(undefined4 *)param_1 + iVar3 + 6),param_2,
                               param_3,param_4);
    if (iVar3 != param_2) {
      pbVar1 = (byte *)((int)(undefined4 *)param_1 + *(int *)((int)*param_1 + 2) + 8);
      *pbVar1 = *pbVar1 | 6;
    }
    ostream_osfx((undefined4 *)param_1,param_1._2_2_);
  }
  return param_1;
}



// ==== 1000:1ab4  filebuf_ctor ====

/* [crt] fd=-1 at +0x2a; vtable 1020:1a1c */

undefined2 * __stdcall16far filebuf_ctor(undefined2 *param_1)

{
  streambuf_ctor((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0x1a1c;
  ((undefined2 *)param_1)[1] = 0x1020;
  ((undefined2 *)param_1)[0x16] = 0;
  ((undefined2 *)param_1)[0x15] = 0xffff;
  return param_1;
}



// ==== 1000:1ae6  filebuf_ctor_fd ====

/* [crt]  */

undefined2 * __stdcall16far filebuf_ctor_fd(undefined2 *param_1,undefined2 param_2)

{
  streambuf_ctor((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0x1a1c;
  ((undefined2 *)param_1)[1] = 0x1020;
  ((undefined2 *)param_1)[0x16] = 0;
  ((undefined2 *)param_1)[0x15] = param_2;
  return param_1;
}



// ==== 1000:1b1a  filebuf_ctor_fd_buf ====

/* [crt]  */

undefined2 * __stdcall16far
filebuf_ctor_fd_buf(undefined2 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
                   undefined2 param_5)

{
  streambuf_ctor((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0x1a1c;
  ((undefined2 *)param_1)[1] = 0x1020;
  lib_ios_1000_1fda((undefined2 *)param_1,param_1._2_2_,param_2,param_3,param_4);
  ((undefined2 *)param_1)[0x16] = 0;
  ((undefined2 *)param_1)[0x15] = param_5;
  return param_1;
}



// ==== 1000:1b60  filebuf_dtor ====

/* [crt]  */

void __stdcall16far filebuf_dtor(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0x1a1c;
  puVar1[1] = 0x1020;
  if (puVar1[0x16] == 0) {
    lib_crt_1000_1e42(puVar1,uVar2);
  }
  else {
    filebuf_close(puVar1,uVar2);
  }
  lib_ios_1000_49dc(puVar1,uVar2);
  return;
}



// ==== 1000:1b9a  filebuf_close ====

/* [crt]  */

undefined4 * __stdcall16far filebuf_close(undefined4 *param_1)

{
  undefined2 *puVar1;
  int iVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined4 *)param_1;
  if (*(int *)((int)puVar4 + 0x2a) != -1) {
    puVar1 = (undefined2 *)((int)*param_1 + 4);
    iVar2 = (*(code *)*puVar1)();
    iVar3 = _close();
    if ((iVar3 != -1) && (iVar2 != -1)) {
      *(undefined2 *)((int)puVar4 + 0x2a) = 0xffff;
      goto LAB_1000_1bed;
    }
  }
  puVar4 = (undefined4 *)0x0;
  uVar5 = 0;
LAB_1000_1bed:
  return (undefined4 *)CONCAT22(uVar5,puVar4);
}



// ==== 1000:1bf4  lib_crt_1000_1bf4 ====

/* [lib] classified: no specific evidence */

undefined2 __stdcall16far lib_crt_1000_1bf4(undefined4 *param_1,int param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined1 *puVar4;
  undefined2 *puVar5;
  int iVar6;
  undefined2 uVar7;
  undefined1 local_14;
  
  iVar6 = lib_crt_1000_4c14((undefined4 *)param_1,param_1._2_2_);
  if ((iVar6 == -1) || (iVar6 = lib_crt_1000_1e42((undefined4 *)param_1,param_1._2_2_), iVar6 == -1)
     ) {
LAB_1000_1c09:
    uVar7 = 0xffff;
  }
  else {
    if (*(int *)((int)(undefined4 *)param_1 + 6) == 0) {
      uVar7 = *(undefined2 *)((int)(undefined4 *)param_1 + 0xe);
      uVar1 = *(undefined2 *)((undefined4 *)param_1 + 4);
      uVar2 = *(undefined2 *)((int)(undefined4 *)param_1 + 10);
      uVar3 = *(undefined2 *)((undefined4 *)param_1 + 3);
      *(undefined2 *)((int)(undefined4 *)param_1 + 0x12) = uVar2;
      *(undefined2 *)((undefined4 *)param_1 + 5) = uVar3;
      *(undefined2 *)((int)(undefined4 *)param_1 + 0x16) = uVar2;
      *(undefined2 *)((undefined4 *)param_1 + 6) = uVar3;
      *(undefined2 *)((int)(undefined4 *)param_1 + 0x1a) = uVar7;
      *(undefined2 *)((undefined4 *)param_1 + 7) = uVar1;
    }
    if (param_2 != -1) {
      if ((*(int *)((int)(undefined4 *)param_1 + 6) == 0) &&
         (*(uint *)((int)(undefined4 *)param_1 + 0x16) <
          *(uint *)((int)(undefined4 *)param_1 + 0x1a))) {
        if (*(uint *)((int)(undefined4 *)param_1 + 0x16) <
            *(uint *)((int)(undefined4 *)param_1 + 0x1a)) {
          local_14 = (undefined1)param_2;
          puVar4 = (undefined1 *)*(undefined2 *)((int)(undefined4 *)param_1 + 0x16);
          *(int *)((int)(undefined4 *)param_1 + 0x16) =
               *(int *)((int)(undefined4 *)param_1 + 0x16) + 1;
          *puVar4 = local_14;
        }
        else {
          puVar5 = (undefined2 *)((int)*param_1 + 0x1c);
          (*(code *)*puVar5)(0x1000,(undefined4 *)param_1,param_1._2_2_,param_2);
        }
      }
      else {
        iVar6 = _write(0x1000,*(undefined2 *)((int)(undefined4 *)param_1 + 0x2a),&param_2);
        if (iVar6 != 1) goto LAB_1000_1c09;
      }
    }
    uVar7 = 1;
  }
  return uVar7;
}



// ==== 1000:1cdc  lib_crt_1000_1cdc ====

/* [lib] classified: no specific evidence */

uint __stdcall16far lib_crt_1000_1cdc(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined2 uVar6;
  int local_8;
  byte local_6 [4];
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  if (*(uint *)(iVar5 + 0x22) < *(uint *)(iVar5 + 0x26)) {
    local_8 = *(uint *)(iVar5 + 0x26) - *(int *)(iVar5 + 0x22);
  }
  else {
    local_8 = 0;
  }
  if (local_8 == 0) {
    iVar3 = lib_crt_1000_4c14(iVar5,uVar6);
    if ((iVar3 != -1) && (iVar3 = lib_crt_1000_1e42(iVar5,uVar6), iVar3 != -1)) {
      if (*(int *)(iVar5 + 6) == 0) {
        if (*(uint *)(iVar5 + 10) < *(uint *)(iVar5 + 0xe)) {
          iVar3 = *(uint *)(iVar5 + 0xe) - *(uint *)(iVar5 + 10);
        }
        else {
          iVar3 = 0;
        }
        iVar3 = lib_dos_1000_34fc(0x1000,*(undefined2 *)(iVar5 + 0x2a),*(undefined2 *)(iVar5 + 10),
                                  *(undefined2 *)(iVar5 + 0xc),iVar3);
        if (0 < iVar3) {
          iVar1 = *(int *)(iVar5 + 10);
          uVar2 = *(undefined2 *)(iVar5 + 0xc);
          *(int *)(iVar5 + 0x1e) = iVar1;
          *(undefined2 *)(iVar5 + 0x20) = uVar2;
          *(int *)(iVar5 + 0x22) = iVar1;
          *(undefined2 *)(iVar5 + 0x24) = uVar2;
          *(int *)(iVar5 + 0x26) = iVar1 + iVar3;
          *(undefined2 *)(iVar5 + 0x28) = uVar2;
          *(undefined2 *)(iVar5 + 8) = 0xffff;
          goto LAB_1000_1d03;
        }
      }
      else {
        iVar5 = lib_dos_1000_34fc(0x1000,*(undefined2 *)(iVar5 + 0x2a),local_6);
        if (0 < iVar5) goto LAB_1000_1d0a;
      }
    }
    uVar4 = 0xffff;
  }
  else {
LAB_1000_1d03:
    local_6[0] = *(byte *)*(undefined4 *)(iVar5 + 0x22);
LAB_1000_1d0a:
    uVar4 = (uint)local_6[0];
  }
  return uVar4;
}



// ==== 1000:1dda  lib_crt_1000_1dda ====

/* [lib] classified: no specific evidence */

void __stdcall16far
lib_crt_1000_1dda(undefined4 param_1,undefined2 param_2,int param_3,undefined2 param_4,
                 undefined2 param_5)

{
  int iVar1;
  undefined2 local_4;
  
  if (param_3 == 0) {
    local_4 = 0;
  }
  else if (param_3 == 1) {
    local_4 = 1;
  }
  else {
    if (param_3 != 2) {
      return;
    }
    local_4 = 2;
  }
  iVar1 = lib_crt_1000_1e42((int)param_1,param_1._2_2_);
  if (iVar1 != -1) {
    _lseek(0x1000,*(undefined2 *)((int)param_1 + 0x2a),param_4,param_5,local_4);
  }
  return;
}



// ==== 1000:1e42  lib_crt_1000_1e42 ====

/* [lib] classified: no specific evidence */

undefined2 __stdcall16far lib_crt_1000_1e42(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_CS;
  bool bVar5;
  long lVar6;
  uint local_2c;
  undefined4 local_e;
  uint local_6;
  int local_4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if (*(int *)(iVar3 + 0x2a) == -1) {
LAB_1000_1e52:
    uVar4 = 0xffff;
  }
  else {
    if (*(int *)(iVar3 + 6) == 0) {
      if (*(uint *)(iVar3 + 0x16) < *(uint *)(iVar3 + 0x12)) {
        iVar1 = 0;
      }
      else {
        iVar1 = *(uint *)(iVar3 + 0x16) - *(uint *)(iVar3 + 0x12);
      }
      if (iVar1 != 0) {
        unaff_CS = 0x1000;
        iVar2 = _write();
        if ((iVar2 != iVar1) || (iVar2 >> 0xf != iVar1 >> 0xf)) {
          if (*(int *)(iVar3 + 0x1c) != 0 || *(int *)(iVar3 + 0x1a) != 0) {
            *(int *)(iVar3 + 0x16) = *(int *)(iVar3 + 0x16) - iVar2;
          }
          _fmemmove(*(int *)(iVar3 + 0x12),*(undefined2 *)(iVar3 + 0x14),
                    *(int *)(iVar3 + 0x12) + iVar2,*(undefined2 *)(iVar3 + 0x14),iVar1 - iVar2);
          goto LAB_1000_1e52;
        }
      }
      *(undefined2 *)(iVar3 + 0x14) = 0;
      *(undefined2 *)(iVar3 + 0x12) = 0;
      *(undefined2 *)(iVar3 + 0x18) = 0;
      *(undefined2 *)(iVar3 + 0x16) = 0;
      *(undefined2 *)(iVar3 + 0x1c) = 0;
      *(undefined2 *)(iVar3 + 0x1a) = 0;
      if (*(uint *)(iVar3 + 0x22) < *(uint *)(iVar3 + 0x26)) {
        local_2c = *(uint *)(iVar3 + 0x26) - *(int *)(iVar3 + 0x22);
      }
      else {
        local_2c = 0;
      }
      local_4 = (int)local_2c >> 0xf;
      local_6 = local_2c;
      if ((-1 < local_4) && ((0 < local_4 || (local_2c != 0)))) {
        if ((*(byte *)(*(int *)(iVar3 + 0x2a) + 0xc16) & 0x80) != 0) {
          local_e = (char *)CONCAT22(*(undefined2 *)(iVar3 + 0x24),
                                     (char *)*(undefined2 *)(iVar3 + 0x22));
          while ((char *)local_e < (char *)*(undefined2 *)(iVar3 + 0x26)) {
            if (*local_e == '\n') {
              bVar5 = 0xfffe < local_6;
              local_6 = local_6 + 1;
              local_4 = local_4 + (uint)bVar5;
            }
            local_e = (char *)CONCAT22(local_e._2_2_,(char *)local_e + 1);
          }
          if ((*(byte *)(*(int *)(iVar3 + 0x2a) + 0xc16) & 2) != 0) {
            bVar5 = 0xfffe < local_6;
            local_6 = local_6 + 1;
            local_4 = local_4 + (uint)bVar5;
          }
        }
        lVar6 = _lseek(unaff_CS,*(undefined2 *)(iVar3 + 0x2a),-local_6,
                       -(local_4 + (uint)(local_6 != 0)),1);
        if (lVar6 == -1) goto LAB_1000_1e52;
      }
      *(undefined2 *)(iVar3 + 0x20) = 0;
      *(undefined2 *)(iVar3 + 0x1e) = 0;
      *(undefined2 *)(iVar3 + 0x24) = 0;
      *(undefined2 *)(iVar3 + 0x22) = 0;
      *(undefined2 *)(iVar3 + 0x28) = 0;
      *(undefined2 *)(iVar3 + 0x26) = 0;
      *(undefined2 *)(iVar3 + 8) = 0xffff;
    }
    uVar4 = 0;
  }
  return uVar4;
}



// ==== 1000:1fda  lib_ios_1000_1fda ====

/* [lib] classified: iostream vtables/calls */

undefined4 __stdcall16far lib_ios_1000_1fda(undefined4 param_1,int param_2,int param_3,int param_4)

{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(int *)(iVar1 + 0x2a) == -1) || (*(int *)(iVar1 + 0x10) == 0 && *(int *)(iVar1 + 0xe) == 0))
  {
    if ((param_4 == 0 && param_3 == 0) || (param_2 < 1)) {
      *(undefined2 *)(iVar1 + 6) = 1;
    }
    else {
      streambuf_setb(iVar1,uVar2,0,param_3 + param_2,param_4,param_3,param_4);
    }
  }
  else {
    iVar1 = 0;
    uVar2 = 0;
  }
  return CONCAT22(uVar2,iVar1);
}



// ==== 1000:2060  lib_ios_1000_2060 ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far lib_ios_1000_2060(undefined4 *param_1,int param_2)

{
  int iVar1;
  int in_DX;
  int extraout_DX;
  undefined4 *puVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  
  puVar2 = (undefined4 *)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1a4c;
    *(undefined2 *)((int)puVar2 + 2) = 0x1020;
    ios_ctor(puVar2 + 2,uVar3);
    in_DX = extraout_DX;
  }
  iVar1 = operator_new(0x2e);
  if (in_DX == 0 && iVar1 == 0) {
    uVar4 = 0;
  }
  else {
    uVar4 = filebuf_ctor(iVar1,in_DX);
  }
  istream_ctor(puVar2,uVar3,0,uVar4);
  iVar1 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar1 + (int)puVar2) = 0x1a48;
  *(undefined2 *)((int)puVar2 + iVar1 + 2) = 0x1020;
  *(undefined2 *)((int)puVar2 + iVar1 + 0x12) = 1;
  return param_1;
}



// ==== 1000:20ee  lib_ios_1000_20ee ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far
lib_ios_1000_20ee(undefined4 *param_1,int param_2,undefined2 param_3,uint param_4,undefined2 param_5
                 ,undefined2 param_6)

{
  byte *pbVar1;
  int iVar2;
  int in_DX;
  int extraout_DX;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined4 uVar5;
  long lVar6;
  
  puVar3 = (undefined4 *)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1a4c;
    *(undefined2 *)((int)puVar3 + 2) = 0x1020;
    ios_ctor(puVar3 + 2,uVar4);
    in_DX = extraout_DX;
  }
  iVar2 = operator_new(0x2e);
  if (in_DX == 0 && iVar2 == 0) {
    uVar5 = 0;
  }
  else {
    uVar5 = filebuf_ctor(iVar2,in_DX);
  }
  istream_ctor(puVar3,uVar4,0,uVar5);
  iVar2 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar2 + (int)puVar3) = 0x1a48;
  *(undefined2 *)((int)puVar3 + iVar2 + 2) = 0x1020;
  *(undefined2 *)((int)puVar3 + iVar2 + 0x12) = 1;
  iVar2 = *(int *)((int)*param_1 + 2);
  lVar6 = filebuf_open(*(undefined2 *)((int)puVar3 + iVar2 + 4),
                       *(undefined2 *)((int)puVar3 + iVar2 + 6),param_3,param_4 | 1,param_5,param_6)
  ;
  if (lVar6 == 0) {
    pbVar1 = (byte *)((int)puVar3 + *(int *)((int)*param_1 + 2) + 8);
    *pbVar1 = *pbVar1 | 2;
  }
  return param_1;
}



// ==== 1000:21bc  lib_ios_1000_21bc ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far lib_ios_1000_21bc(undefined4 *param_1,int param_2,undefined2 param_3)

{
  int iVar1;
  int in_DX;
  int extraout_DX;
  undefined4 *puVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  
  puVar2 = (undefined4 *)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1a4c;
    *(undefined2 *)((int)puVar2 + 2) = 0x1020;
    ios_ctor(puVar2 + 2,uVar3);
    in_DX = extraout_DX;
  }
  iVar1 = operator_new(0x2e);
  if (in_DX == 0 && iVar1 == 0) {
    uVar4 = 0;
  }
  else {
    uVar4 = filebuf_ctor_fd(iVar1,in_DX,param_3);
  }
  istream_ctor(puVar2,uVar3,0,uVar4);
  iVar1 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar1 + (int)puVar2) = 0x1a48;
  *(undefined2 *)((int)puVar2 + iVar1 + 2) = 0x1020;
  *(undefined2 *)((int)puVar2 + iVar1 + 0x12) = 1;
  return param_1;
}



// ==== 1000:224e  lib_ios_1000_224e ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far
lib_ios_1000_224e(undefined4 *param_1,int param_2,undefined2 param_3,undefined2 param_4,
                 undefined2 param_5,undefined2 param_6)

{
  int iVar1;
  int in_DX;
  int extraout_DX;
  undefined4 *puVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  
  puVar2 = (undefined4 *)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1a4c;
    *(undefined2 *)((int)puVar2 + 2) = 0x1020;
    ios_ctor(puVar2 + 2,uVar3);
    in_DX = extraout_DX;
  }
  iVar1 = operator_new(0x2e);
  if (in_DX == 0 && iVar1 == 0) {
    uVar4 = 0;
  }
  else {
    uVar4 = filebuf_ctor_fd_buf(iVar1,in_DX,param_3,param_4,param_5,param_6);
  }
  istream_ctor(puVar2,uVar3,0,uVar4);
  iVar1 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar1 + (int)puVar2) = 0x1a48;
  *(undefined2 *)((int)puVar2 + iVar1 + 2) = 0x1020;
  *(undefined2 *)((int)puVar2 + iVar1 + 0x12) = 1;
  return param_1;
}



// ==== 1000:22e8  ifstream_vbase_dtor ====

/* [crt]  */

void __stdcall16far ifstream_vbase_dtor(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar1 = *(int *)((int)*(undefined4 *)(iVar2 + -8) + 2);
  *(undefined2 *)(iVar2 + iVar1 + -8) = 0x1a48;
  *(undefined2 *)(iVar2 + iVar1 + -6) = 0x1020;
  istream_dtor(iVar2,uVar3);
  return;
}



// ==== 1000:2314  lib_crt_1000_2314 ====

/* [lib] classified: no specific evidence */

undefined4 __stdcall16far lib_crt_1000_2314(undefined4 *param_1)

{
  byte *pbVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined4 uVar4;
  undefined2 uVar5;
  undefined4 *puVar6;
  undefined2 uVar7;
  long lVar8;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined4 *)param_1;
  uVar4 = *(undefined4 *)((int)puVar6 + *(int *)((int)*param_1 + 2) + 4);
  if ((*(int *)((int)uVar4 + 0x2a) == -1) &&
     (iVar2 = *(int *)((int)*param_1 + 2),
     puVar3 = (undefined2 *)(*(int *)*(undefined2 *)((int)puVar6 + iVar2 + 4) + 8),
     lVar8 = (*(code *)*puVar3)(), lVar8 != 0)) {
    iVar2 = *(int *)((int)*param_1 + 2);
    uVar5 = *(undefined2 *)((int)puVar6 + iVar2 + 4);
    uVar7 = *(undefined2 *)((int)puVar6 + iVar2 + 6);
  }
  else {
    uVar5 = 0;
    pbVar1 = (byte *)((int)puVar6 + *(int *)((int)*param_1 + 2) + 8);
    *pbVar1 = *pbVar1 | 2;
    uVar7 = 0;
  }
  return CONCAT22(uVar7,uVar5);
}



// ==== 1000:23bc  lib_crt_1000_23bc ====

/* [lib] classified: no specific evidence */

void __stdcall16far lib_crt_1000_23bc(undefined4 *param_1,undefined2 param_2)

{
  byte *pbVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  long lVar5;
  
  iVar2 = *(int *)((int)*param_1 + 2);
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  lVar5 = lib_ios_1000_5e4e(*(undefined2 *)((int)puVar3 + iVar2 + 4),
                            *(undefined2 *)((int)puVar3 + iVar2 + 6),param_2);
  if (lVar5 == 0) {
    pbVar1 = (byte *)((int)puVar3 + *(int *)((int)*param_1 + 2) + 8);
    *pbVar1 = *pbVar1 | 2;
  }
  return;
}



// ==== 1000:23fe  lib_ios_1000_23fe ====

/* [lib] classified: iostream vtables/calls */

void __stdcall16far
lib_ios_1000_23fe(undefined4 *param_1,undefined2 param_2,uint param_3,undefined2 param_4,
                 undefined2 param_5)

{
  byte *pbVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  long lVar6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined4 *)param_1;
  uVar3 = *(undefined4 *)((int)puVar4 + *(int *)((int)*param_1 + 2) + 4);
  if ((*(int *)((int)uVar3 + 0x2a) != -1) ||
     (iVar2 = *(int *)((int)*param_1 + 2),
     lVar6 = filebuf_open(*(undefined2 *)((int)puVar4 + iVar2 + 4),
                          *(undefined2 *)((int)puVar4 + iVar2 + 6),param_2,param_3 | 1,param_4,
                          param_5), lVar6 == 0)) {
    pbVar1 = (byte *)((int)puVar4 + *(int *)((int)*param_1 + 2) + 8);
    *pbVar1 = *pbVar1 | 2;
  }
  return;
}



// ==== 1000:2476  lib_ios_1000_2476 ====

/* [lib] classified: iostream vtables/calls */

void __stdcall16far lib_ios_1000_2476(undefined4 *param_1)

{
  byte *pbVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  long lVar5;
  
  iVar2 = *(int *)((int)*param_1 + 2);
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  lVar5 = filebuf_close(*(undefined2 *)((int)puVar3 + iVar2 + 4),
                        *(undefined2 *)((int)puVar3 + iVar2 + 6));
  if (lVar5 == 0) {
    pbVar1 = (byte *)((int)puVar3 + *(int *)((int)*param_1 + 2) + 8);
    *pbVar1 = *pbVar1 | 2;
  }
  else {
    *(undefined2 *)((int)puVar3 + *(int *)((int)*param_1 + 2) + 8) = 0;
  }
  return;
}



// ==== 1000:24ca  lib_ios_1000_24ca ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far lib_ios_1000_24ca(undefined4 *param_1,int param_2)

{
  int iVar1;
  int in_DX;
  int extraout_DX;
  undefined4 *puVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  
  puVar2 = (undefined4 *)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1a54;
    *(undefined2 *)((int)puVar2 + 2) = 0x1020;
    ios_ctor((undefined2 *)((int)puVar2 + 6),uVar3);
    in_DX = extraout_DX;
  }
  iVar1 = operator_new(0x2e);
  if (in_DX == 0 && iVar1 == 0) {
    uVar4 = 0;
  }
  else {
    uVar4 = filebuf_ctor(iVar1,in_DX);
  }
  ostream_ctor(puVar2,uVar3,0,uVar4);
  iVar1 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar1 + (int)puVar2) = 0x1a50;
  *(undefined2 *)((int)puVar2 + iVar1 + 2) = 0x1020;
  *(undefined2 *)((int)puVar2 + iVar1 + 0x12) = 1;
  return param_1;
}



// ==== 1000:2558  lib_ios_1000_2558 ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far
lib_ios_1000_2558(undefined4 *param_1,int param_2,undefined2 param_3,uint param_4,undefined2 param_5
                 ,undefined2 param_6)

{
  byte *pbVar1;
  int iVar2;
  int in_DX;
  int extraout_DX;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined4 uVar5;
  long lVar6;
  
  puVar3 = (undefined4 *)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1a54;
    *(undefined2 *)((int)puVar3 + 2) = 0x1020;
    ios_ctor((undefined2 *)((int)puVar3 + 6),uVar4);
    in_DX = extraout_DX;
  }
  iVar2 = operator_new(0x2e);
  if (in_DX == 0 && iVar2 == 0) {
    uVar5 = 0;
  }
  else {
    uVar5 = filebuf_ctor(iVar2,in_DX);
  }
  ostream_ctor(puVar3,uVar4,0,uVar5);
  iVar2 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar2 + (int)puVar3) = 0x1a50;
  *(undefined2 *)((int)puVar3 + iVar2 + 2) = 0x1020;
  *(undefined2 *)((int)puVar3 + iVar2 + 0x12) = 1;
  iVar2 = *(int *)((int)*param_1 + 2);
  lVar6 = filebuf_open(*(undefined2 *)((int)puVar3 + iVar2 + 4),
                       *(undefined2 *)((int)puVar3 + iVar2 + 6),param_3,param_4 | 2,param_5,param_6)
  ;
  if (lVar6 == 0) {
    pbVar1 = (byte *)((int)puVar3 + *(int *)((int)*param_1 + 2) + 8);
    *pbVar1 = *pbVar1 | 2;
  }
  return param_1;
}



// ==== 1000:2626  lib_ios_1000_2626 ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far lib_ios_1000_2626(undefined4 *param_1,int param_2,undefined2 param_3)

{
  int iVar1;
  int in_DX;
  int extraout_DX;
  undefined4 *puVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  
  puVar2 = (undefined4 *)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1a54;
    *(undefined2 *)((int)puVar2 + 2) = 0x1020;
    ios_ctor((undefined2 *)((int)puVar2 + 6),uVar3);
    in_DX = extraout_DX;
  }
  iVar1 = operator_new(0x2e);
  if (in_DX == 0 && iVar1 == 0) {
    uVar4 = 0;
  }
  else {
    uVar4 = filebuf_ctor_fd(iVar1,in_DX,param_3);
  }
  ostream_ctor(puVar2,uVar3,0,uVar4);
  iVar1 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar1 + (int)puVar2) = 0x1a50;
  *(undefined2 *)((int)puVar2 + iVar1 + 2) = 0x1020;
  *(undefined2 *)((int)puVar2 + iVar1 + 0x12) = 1;
  return param_1;
}



// ==== 1000:26b8  lib_ios_1000_26b8 ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far
lib_ios_1000_26b8(undefined4 *param_1,int param_2,undefined2 param_3,undefined2 param_4,
                 undefined2 param_5,undefined2 param_6)

{
  int iVar1;
  int in_DX;
  int extraout_DX;
  undefined4 *puVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  
  puVar2 = (undefined4 *)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1a54;
    *(undefined2 *)((int)puVar2 + 2) = 0x1020;
    ios_ctor((undefined2 *)((int)puVar2 + 6),uVar3);
    in_DX = extraout_DX;
  }
  iVar1 = operator_new(0x2e);
  if (in_DX == 0 && iVar1 == 0) {
    uVar4 = 0;
  }
  else {
    uVar4 = filebuf_ctor_fd_buf(iVar1,in_DX,param_3,param_4,param_5,param_6);
  }
  ostream_ctor(puVar2,uVar3,0,uVar4);
  iVar1 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar1 + (int)puVar2) = 0x1a50;
  *(undefined2 *)((int)puVar2 + iVar1 + 2) = 0x1020;
  *(undefined2 *)((int)puVar2 + iVar1 + 0x12) = 1;
  return param_1;
}



// ==== 1000:2752  ofstream_vbase_dtor ====

/* [crt]  */

void __stdcall16far ofstream_vbase_dtor(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar1 = *(int *)((int)*(undefined4 *)(iVar2 + -6) + 2);
  *(undefined2 *)(iVar2 + iVar1 + -6) = 0x1a50;
  *(undefined2 *)(iVar2 + iVar1 + -4) = 0x1020;
  ostream_dtor(iVar2,uVar3);
  return;
}



// ==== 1000:277e  lib_crt_1000_277e ====

/* [lib] classified: no specific evidence */

undefined4 __stdcall16far lib_crt_1000_277e(undefined4 *param_1)

{
  byte *pbVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined4 uVar4;
  undefined2 uVar5;
  undefined4 *puVar6;
  undefined2 uVar7;
  long lVar8;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined4 *)param_1;
  uVar4 = *(undefined4 *)((int)puVar6 + *(int *)((int)*param_1 + 2) + 4);
  if ((*(int *)((int)uVar4 + 0x2a) == -1) &&
     (iVar2 = *(int *)((int)*param_1 + 2),
     puVar3 = (undefined2 *)(*(int *)*(undefined2 *)((int)puVar6 + iVar2 + 4) + 8),
     lVar8 = (*(code *)*puVar3)(), lVar8 != 0)) {
    iVar2 = *(int *)((int)*param_1 + 2);
    uVar5 = *(undefined2 *)((int)puVar6 + iVar2 + 4);
    uVar7 = *(undefined2 *)((int)puVar6 + iVar2 + 6);
  }
  else {
    uVar5 = 0;
    pbVar1 = (byte *)((int)puVar6 + *(int *)((int)*param_1 + 2) + 8);
    *pbVar1 = *pbVar1 | 2;
    uVar7 = 0;
  }
  return CONCAT22(uVar7,uVar5);
}



// ==== 1000:2826  lib_crt_1000_2826 ====

/* [lib] classified: no specific evidence */

void __stdcall16far lib_crt_1000_2826(undefined4 *param_1,undefined2 param_2)

{
  byte *pbVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  long lVar5;
  
  iVar2 = *(int *)((int)*param_1 + 2);
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  lVar5 = lib_ios_1000_5e4e(*(undefined2 *)((int)puVar3 + iVar2 + 4),
                            *(undefined2 *)((int)puVar3 + iVar2 + 6),param_2);
  if (lVar5 == 0) {
    pbVar1 = (byte *)((int)puVar3 + *(int *)((int)*param_1 + 2) + 8);
    *pbVar1 = *pbVar1 | 2;
  }
  return;
}



// ==== 1000:2868  lib_ios_1000_2868 ====

/* [lib] classified: iostream vtables/calls */

void __stdcall16far
lib_ios_1000_2868(undefined4 *param_1,undefined2 param_2,uint param_3,undefined2 param_4,
                 undefined2 param_5)

{
  byte *pbVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  long lVar6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined4 *)param_1;
  uVar3 = *(undefined4 *)((int)puVar4 + *(int *)((int)*param_1 + 2) + 4);
  if ((*(int *)((int)uVar3 + 0x2a) != -1) ||
     (iVar2 = *(int *)((int)*param_1 + 2),
     lVar6 = filebuf_open(*(undefined2 *)((int)puVar4 + iVar2 + 4),
                          *(undefined2 *)((int)puVar4 + iVar2 + 6),param_2,param_3 | 2,param_4,
                          param_5), lVar6 == 0)) {
    pbVar1 = (byte *)((int)puVar4 + *(int *)((int)*param_1 + 2) + 8);
    *pbVar1 = *pbVar1 | 2;
  }
  return;
}



// ==== 1000:28e0  lib_ios_1000_28e0 ====

/* [lib] classified: iostream vtables/calls */

void __stdcall16far lib_ios_1000_28e0(undefined4 *param_1)

{
  byte *pbVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  long lVar5;
  
  iVar2 = *(int *)((int)*param_1 + 2);
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  lVar5 = filebuf_close(*(undefined2 *)((int)puVar3 + iVar2 + 4),
                        *(undefined2 *)((int)puVar3 + iVar2 + 6));
  if (lVar5 == 0) {
    pbVar1 = (byte *)((int)puVar3 + *(int *)((int)*param_1 + 2) + 8);
    *pbVar1 = *pbVar1 | 2;
  }
  else {
    *(undefined2 *)((int)puVar3 + *(int *)((int)*param_1 + 2) + 8) = 0;
  }
  return;
}



// ==== 1000:2934  lib_crt_1000_2934 ====

/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_2934(void)

{
  app_CheckMemory();
  return;
}



// ==== 1000:2960  _dos_getvect ====

/* WARNING: Removing unreachable block (ram,0x10002976) */
/* WARNING: Removing unreachable block (ram,0x10002998) */
/* [crt] DOS 35h */

void __cdecl16far _dos_getvect(void)

{
  byte *pbVar1;
  byte *pbVar2;
  byte *pbVar3;
  int iVar4;
  code *pcVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 in_BX;
  int unaff_BP;
  byte *pbVar8;
  byte *pbVar9;
  undefined2 unaff_ES;
  bool bVar10;
  
  pcVar5 = (code *)swi(0x21);
  (*pcVar5)(unaff_BP + 1);
  uVar6 = 0x1000;
  pcVar5 = (code *)swi(0x21);
  DAT_1030_0bf0 = in_BX;
  DAT_1030_0bf2 = unaff_ES;
  (*pcVar5)();
  uVar6 = lib_crt_1000_6194(uVar6);
  if (*(int *)&DAT_1030_0ef6 != 0) {
    bVar10 = false;
    (*(code *)*(undefined2 *)&DAT_1030_0ef4)(0x1000);
    if (bVar10) {
      lib_crt_1000_6106();
      return;
    }
    (*(code *)*(undefined2 *)&DAT_1030_0ef4)(0x1000);
  }
  iVar4 = *(int *)&DAT_1030_002c;
  if (iVar4 != 0) {
    pbVar8 = (byte *)0x0;
    do {
      if (*pbVar8 == 0) break;
      iVar7 = 0xd;
      pbVar9 = (byte *)s___C_FILE_INFO__1030_0be1;
      bVar10 = false;
      do {
        pbVar9 = pbVar9 + 1;
        if (iVar7 == 0) break;
        iVar7 = iVar7 + -1;
        pbVar2 = pbVar8;
        pbVar8 = pbVar8 + 1;
        bVar10 = *pbVar9 == *pbVar2;
      } while (bVar10);
      if (bVar10) {
        pbVar9 = (byte *)0xc16;
        goto LAB_1000_2a0b;
      }
      iVar7 = 0x7fff;
      bVar10 = true;
      do {
        if (iVar7 == 0) break;
        iVar7 = iVar7 + -1;
        pbVar2 = pbVar8;
        pbVar8 = pbVar8 + 1;
        bVar10 = *pbVar2 == 0;
      } while (!bVar10);
    } while (bVar10);
  }
LAB_1000_2a1f:
  lib_crt_1000_2b0a();
  lib_crt_1000_2b0a();
  lib_crt_1000_2b0a();
  return;
LAB_1000_2a0b:
  pbVar2 = pbVar8;
  pbVar1 = pbVar8 + 1;
  if (*pbVar2 < 0x41) goto LAB_1000_2a1f;
  pbVar8 = pbVar8 + 2;
  if (*pbVar1 < 0x41) goto LAB_1000_2a1f;
  pbVar3 = pbVar9;
  pbVar9 = pbVar9 + 1;
  *pbVar3 = *pbVar1 + 0xbf | (*pbVar2 + 0xbf) * '\x10';
  goto LAB_1000_2a0b;
}



// ==== 1000:2a43  lib_dos_1000_2a43 ====

/* WARNING: Removing unreachable block (ram,0x10002acd) */
/* [lib] classified: DOS calls */

void __cdecl16far lib_dos_1000_2a43(undefined2 param_1)

{
  code *pcVar1;
  int unaff_BP;
  int iVar2;
  undefined2 uVar3;
  char cVar4;
  undefined2 uVar5;
  
  iVar2 = unaff_BP + 1;
  uVar5 = 0x1030;
  DAT_1030_0c4f = 0;
  uVar3 = 0;
  lib_crt_1000_2b0a(0,0x1030,iVar2);
  lib_crt_1000_2b0a();
  lib_crt_1000_60fa(param_1);
  lib_crt_1000_2b0a(uVar3,uVar5,iVar2);
  cVar4 = (char)((uint)uVar3 >> 8);
  lib_crt_1000_2b0a();
  lib_dos_1000_2ae1();
  if (cVar4 == '\0') {
    pcVar1 = (code *)swi(0x21);
    (*pcVar1)();
  }
  return;
}



// ==== 1000:2a51  FUN_1000_2a51 ====

/* WARNING: Removing unreachable block (ram,0x10002a89) */
/* WARNING: Removing unreachable block (ram,0x10002acd) */

void __cdecl16far FUN_1000_2a51(void)

{
  code *pcVar1;
  int unaff_BP;
  char cVar2;
  
  DAT_1030_0c4f = 0;
  cVar2 = '\0';
  lib_crt_1000_2b0a(1,0x1030,unaff_BP + 1);
  lib_crt_1000_2b0a();
  lib_dos_1000_2ae1();
  if (cVar2 == '\0') {
    pcVar1 = (code *)swi(0x21);
    (*pcVar1)();
  }
  return;
}



// ==== 1000:2a60  FUN_1000_2a60 ====

/* WARNING: Removing unreachable block (ram,0x10002acd) */

void __cdecl16far FUN_1000_2a60(undefined2 param_1)

{
  code *pcVar1;
  char cVar2;
  
  DAT_1030_0c4f = 1;
  cVar2 = '\x01';
  lib_crt_1000_2b0a();
  lib_crt_1000_2b0a();
  lib_crt_1000_60fa(param_1);
  lib_crt_1000_2b0a();
  lib_crt_1000_2b0a();
  lib_dos_1000_2ae1();
  if (cVar2 == '\0') {
    pcVar1 = (code *)swi(0x21);
    (*pcVar1)();
  }
  return;
}



// ==== 1000:2a71  FUN_1000_2a71 ====

/* WARNING: Removing unreachable block (ram,0x10002a89) */
/* WARNING: Removing unreachable block (ram,0x10002acd) */

void __cdecl16far FUN_1000_2a71(void)

{
  code *pcVar1;
  char cVar2;
  
  DAT_1030_0c4f = 1;
  cVar2 = '\x01';
  lib_crt_1000_2b0a();
  lib_crt_1000_2b0a();
  lib_dos_1000_2ae1();
  if (cVar2 == '\0') {
    pcVar1 = (code *)swi(0x21);
    (*pcVar1)();
  }
  return;
}



// ==== 1000:2ae1  lib_dos_1000_2ae1 ====

/* WARNING: Removing unreachable block (ram,0x10002aff) */
/* [lib] classified: DOS calls */

void __cdecl16near lib_dos_1000_2ae1(void)

{
  code *pcVar1;
  
  if (DAT_1030_0ef6 != 0) {
    (*DAT_1030_0ef4)();
  }
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  return;
}



// ==== 1000:2b0a  lib_crt_1000_2b0a ====

/* [lib] classified: no specific evidence */

void __cdecl16near lib_crt_1000_2b0a(void)

{
  int *piVar1;
  int *unaff_SI;
  int *unaff_DI;
  int *piVar2;
  
  while (unaff_SI < unaff_DI) {
    piVar2 = unaff_DI + -2;
    piVar1 = unaff_DI + -1;
    unaff_DI = piVar2;
    if (*piVar2 != 0 || *piVar1 != 0) {
      (*(code *)*piVar2)();
    }
  }
  return;
}



// ==== 1000:2b1e  lib_crt_1000_2b1e ====

/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_2b1e(void)

{
  lib_crt_1000_2e29(0xfc);
  lib_crt_1000_2e29(0xff);
  return;
}



// ==== 1000:2cec  FUN_1000_2cec ====

void __cdecl16far FUN_1000_2cec(void)

{
  int *piVar1;
  int *piVar2;
  char cVar3;
  undefined2 *puVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  int iVar9;
  int *piVar10;
  int *piVar11;
  char *pcVar12;
  int *piVar13;
  bool bVar14;
  undefined4 uVar15;
  char *pcVar16;
  undefined2 *puVar17;
  
  uVar15 = GETDOSENVIRONMENT();
  iVar6 = (int)((ulong)uVar15 >> 0x10);
  if ((int)uVar15 != 0) {
    iVar6 = 0;
  }
  iVar9 = 0;
  pcVar12 = (char *)0x0;
  iVar5 = -1;
  if (iVar6 != 0) {
    cVar3 = *(char *)0x0;
    while (cVar3 != '\0') {
      do {
        if (iVar5 == 0) break;
        iVar5 = iVar5 + -1;
        pcVar16 = pcVar12;
        pcVar12 = pcVar12 + 1;
      } while (*pcVar16 != '\0');
      iVar9 = iVar9 + 1;
      pcVar16 = pcVar12;
      pcVar12 = pcVar12 + 1;
      cVar3 = *pcVar16;
    }
  }
  pcVar16 = (char *)FUN_1000_6166();
  uVar7 = (undefined2)((ulong)pcVar16 >> 0x10);
  pcVar12 = (char *)pcVar16;
  puVar17 = (undefined2 *)FUN_1000_6166();
  uVar8 = (undefined2)((ulong)puVar17 >> 0x10);
  DAT_1030_0c44 = (undefined2 *)puVar17;
  piVar10 = (int *)0x0;
  do {
    DAT_1030_0c46 = (undefined2)((ulong)puVar17 >> 0x10);
    puVar4 = (undefined2 *)puVar17;
    if (iVar9 == 0) {
      *puVar4 = 0;
      puVar4[1] = 0;
      return;
    }
    bVar14 = *piVar10 == s___C_FILE_INFO__1030_0be1._1_2_;
    if (bVar14) {
      piVar13 = (int *)((char *)s___C_FILE_INFO__1030_0be1 + 1);
      iVar5 = 6;
      piVar11 = piVar10;
      do {
        if (iVar5 == 0) break;
        iVar5 = iVar5 + -1;
        piVar2 = piVar13;
        piVar13 = piVar13 + 1;
        piVar1 = piVar11;
        piVar11 = piVar11 + 1;
        bVar14 = *piVar1 == *piVar2;
      } while (bVar14);
      if (!bVar14) goto LAB_1000_2d7d;
    }
    else {
LAB_1000_2d7d:
      *puVar4 = pcVar12;
      puVar4[1] = uVar7;
      puVar17 = (undefined2 *)CONCAT22(DAT_1030_0c46,puVar4 + 2);
    }
    do {
      DAT_1030_0c46 = (undefined2)((ulong)puVar17 >> 0x10);
      piVar1 = piVar10;
      piVar10 = (int *)((int)piVar10 + 1);
      iVar5 = *piVar1;
      pcVar16 = pcVar12;
      pcVar12 = pcVar12 + 1;
      *pcVar16 = (char)iVar5;
      puVar17 = (undefined2 *)CONCAT22(DAT_1030_0c46,(undefined2 *)puVar17);
    } while ((char)iVar5 != '\0');
    iVar9 = iVar9 + -1;
  } while( true );
}



// ==== 1000:2db0  _amsg_exit ====

/* [crt] FatalAppExit with runtime error message */

int * _amsg_exit(void)

{
  int *piVar1;
  char *pcVar2;
  undefined2 in_AX;
  char *pcVar3;
  int iVar4;
  int *piVar5;
  int *piVar6;
  char *pcVar7;
  undefined2 unaff_CS;
  int in_stack_00000000;
  undefined2 uVar8;
  
  uVar8 = in_AX;
  lib_crt_1000_2b1e();
  lib_crt_1000_2e29(in_AX);
  pcVar3 = (char *)_NMSG_WRITE(uVar8);
  if (pcVar3 != (char *)0x0) {
    iVar4 = 9;
    if (*pcVar3 == 'M') {
      iVar4 = 0xf;
    }
    pcVar3 = pcVar3 + iVar4;
    iVar4 = 0x22;
    pcVar7 = pcVar3;
    do {
      if (iVar4 == 0) break;
      iVar4 = iVar4 + -1;
      pcVar2 = pcVar7;
      pcVar7 = pcVar7 + 1;
    } while (*pcVar2 != '\r');
    pcVar7[-1] = '\0';
  }
  uVar8 = 0;
  FATALAPPEXIT(unaff_CS,pcVar3,0x1030);
  FATALEXIT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0xff,uVar8);
  piVar5 = (int *)((char *)s_<<NMSG>>ABNORMAL_PROGRAM_TERMINA_1030_1146 + 8);
  do {
    piVar1 = piVar5;
    piVar5 = piVar5 + 1;
    piVar6 = piVar5;
    if ((*piVar1 == in_stack_00000000) || (piVar6 = (int *)0x0, *piVar1 == -1)) {
      return piVar6;
    }
    iVar4 = -1;
    do {
      if (iVar4 == 0) break;
      iVar4 = iVar4 + -1;
      piVar1 = piVar5;
      piVar5 = (int *)((int)piVar5 + 1);
    } while ((char)*piVar1 != '\0');
  } while( true );
}



// ==== 1000:2df2  _NMSG_WRITE ====

/* [crt]  */

int * __stdcall16far _NMSG_WRITE(int param_1)

{
  int *piVar1;
  int iVar2;
  int *piVar3;
  int *piVar4;
  
  piVar3 = (int *)((char *)s_<<NMSG>>ABNORMAL_PROGRAM_TERMINA_1030_1146 + 8);
  do {
    piVar1 = piVar3;
    piVar3 = piVar3 + 1;
    piVar4 = piVar3;
    if ((*piVar1 == param_1) || (piVar4 = (int *)0x0, *piVar1 == -1)) {
      return piVar4;
    }
    iVar2 = -1;
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      piVar1 = piVar3;
      piVar3 = (int *)((int)piVar3 + 1);
    } while ((char)*piVar1 != '\0');
  } while( true );
}



// ==== 1000:2e29  lib_crt_1000_2e29 ====

/* [lib] classified: no specific evidence */

void __stdcall16far lib_crt_1000_2e29(undefined2 param_1)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  undefined2 unaff_ES;
  
  if (DAT_1030_0de4 != 0) {
    pcVar2 = (char *)_NMSG_WRITE(param_1);
    if (pcVar2 != (char *)0x0) {
      iVar3 = -1;
      do {
        if (iVar3 == 0) break;
        iVar3 = iVar3 + -1;
        pcVar1 = pcVar2;
        pcVar2 = pcVar2 + 1;
      } while (*pcVar1 != '\0');
      crt_FatalThunk();
    }
  }
  return;
}



// ==== 1000:2e66  __dosret0 ====

/* [crt]  */

undefined2 __cdecl16far __dosret0(void)

{
  bool in_CF;
  
  if (in_CF) {
    __dosmaperr();
    return 0xffff;
  }
  return 0;
}



// ==== 1000:2e73  lib_crt_1000_2e73 ====

/* [lib] classified: no specific evidence */

undefined1 __cdecl16far lib_crt_1000_2e73(void)

{
  undefined1 in_AL;
  bool in_CF;
  
  if (in_CF) {
    __dosmaperr();
    return in_AL;
  }
  return 0;
}



// ==== 1000:2e85  __dosretax ====

/* [crt] CF set -> map DOS error */

void __cdecl16far __dosretax(void)

{
  bool in_CF;
  
  if (in_CF) {
    __dosmaperr();
  }
  return;
}



// ==== 1000:2e97  lib_crt_1000_2e97 ====

/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_2e97(void)

{
  __dosmaperr();
  return;
}



// ==== 1000:2e9d  __dosmaperr ====

/* [crt]  */

void __cdecl16near __dosmaperr(void)

{
  char cVar1;
  uint in_AX;
  
  DAT_1030_0c0e._0_1_ = (byte)in_AX;
  cVar1 = (char)(in_AX >> 8);
  if (cVar1 != '\0') goto LAB_1000_2eba;
  if ((byte)DAT_1030_0c0e < 0x22) {
    if ((byte)DAT_1030_0c0e < 0x20) {
      if (0x13 < (byte)DAT_1030_0c0e) goto LAB_1000_2eb4;
    }
    else {
      in_AX = 5;
    }
  }
  else {
LAB_1000_2eb4:
    in_AX = 0x13;
  }
  cVar1 = *(char *)(ulong)((in_AX & 0xff) + 0xc58);
LAB_1000_2eba:
  DAT_1030_0bfe = (int)cVar1;
  return;
}



// ==== 1000:2ec4  _flsbuf ====

/* [crt]  */

uint __cdecl16far _flsbuf(byte param_1,int *param_2)

{
  byte bVar1;
  byte bVar2;
  int iVar3;
  int iVar4;
  
  bVar2 = *(byte *)(param_2 + 5);
  if (((bVar2 & 0x82) != 0) && ((bVar2 & 0x40) == 0)) {
    param_2[2] = 0;
    if ((bVar2 & 1) != 0) {
      if ((bVar2 & 0x10) == 0) goto LAB_1000_2f45;
      *param_2 = param_2[3];
      bVar2 = bVar2 & 0xfe;
    }
    *(byte *)(param_2 + 5) = bVar2 & 0xef | 2;
    bVar1 = *(byte *)((int)param_2 + 0xb);
    if (((bVar2 & 8) == 0) &&
       (((bVar2 & 4) != 0 ||
        (((*(byte *)(param_2 + 0x78) & 1) == 0 &&
         (((DAT_1030_0de4 != 0 &&
           (((param_2 == (int *)0xf18 || (param_2 == (int *)0xf24)) &&
            ((*(byte *)(bVar1 + 0xc16) & 0x40) != 0)))) ||
          (lib_crt_1000_61a4(param_2,0x1030), (*(byte *)(param_2 + 5) & 8) == 0)))))))) {
      iVar3 = _write();
      iVar4 = 1;
    }
    else {
      iVar4 = *param_2 - param_2[3];
      *param_2 = param_2[3] + 1;
      param_2[2] = param_2[0x79] + -1;
      if (iVar4 == 0) {
        iVar3 = 0;
        if ((*(byte *)(bVar1 + 0xc16) & 0x20) != 0) {
          _lseek();
          iVar3 = 0;
          iVar4 = 0;
        }
      }
      else {
        iVar3 = _write();
      }
      **(byte **)(param_2 + 3) = param_1;
    }
    if (iVar3 == iVar4) {
      return (uint)param_1;
    }
  }
LAB_1000_2f45:
  *(byte *)(param_2 + 5) = *(byte *)(param_2 + 5) | 0x20;
  return 0xffff;
}



// ==== 1000:2fce  _output ====

/* WARNING: Control flow encountered bad instruction data */
/* [crt] printf formatting engine */

uint _output(undefined2 param_1,undefined4 *param_2,byte *param_3,int param_4,int param_5)

{
  uint *puVar1;
  byte bVar2;
  undefined2 *puVar3;
  byte bVar4;
  uint uVar5;
  int iVar6;
  uint uVar7;
  char *pcVar8;
  int in_DX;
  int extraout_DX;
  int extraout_DX_00;
  int extraout_DX_01;
  int extraout_DX_02;
  byte *pbVar9;
  undefined2 unaff_SI;
  uint *unaff_DI;
  uint *puVar10;
  uint *puVar11;
  int iVar12;
  undefined2 uVar13;
  uint unaff_SS;
  bool bVar14;
  long lVar15;
  char *pcVar16;
  undefined4 uVar17;
  ulong uVar18;
  char local_218;
  uint uStack_217;
  undefined1 local_214;
  int iStack_2c;
  undefined1 local_1a [2];
  undefined2 uStack_18;
  int local_16;
  undefined4 *local_14;
  uint in_stack_0000fff0;
  undefined4 local_e;
  undefined1 local_a;
  byte local_9;
  byte local_8;
  byte bStack_7;
  undefined1 local_5;
  
  lib_crt_1000_612c();
  local_5 = (undefined1)((uint)unaff_SI >> 8);
  local_8 = (byte)unaff_DI;
  bStack_7 = (byte)((uint)unaff_DI >> 8);
  local_e = (char *)ZEXT24((char *)local_e);
  local_9 = 0;
LAB_1000_2fe9:
  do {
    puVar10 = unaff_DI;
    iVar12 = (int)((ulong)param_3 >> 0x10);
    pbVar9 = (byte *)param_3 + 1;
    bVar2 = *param_3;
    param_3 = (byte *)CONCAT22(iVar12,pbVar9);
    if (bVar2 == 0) {
      uVar5 = lib_crt_1000_34b9();
      return uVar5;
    }
    if ((byte)(bVar2 - 0x20) < 0x59) {
      bVar4 = *(byte *)(ulong)((byte)(bVar2 - 0x20) + 0xc6c) & 0xf;
    }
    else {
      bVar4 = 0;
    }
    local_9 = *(byte *)(ulong)((byte)(bVar4 * '\b' + local_9) + 0xc6c) >> 4;
    iVar6 = (int)(char)local_9;
    uVar5 = iVar6 * 2;
    unaff_DI = puVar10;
    switch(local_9) {
    case 0:
      local_a = 0x36;
      local_9 = 0x30;
      lib_crt_1000_346c();
      in_DX = extraout_DX;
      goto LAB_1000_2fe9;
    case 1:
      local_14 = (undefined4 *)0x0;
      local_e = (char *)((ulong)local_e._2_2_ << 0x10);
      local_16 = 0;
      local_8 = 0x20;
      bStack_7 = 0;
      in_stack_0000fff0 = 0xffff;
      goto LAB_1000_2fe9;
    case 2:
      if (bVar2 == 0x2d) {
        local_8 = local_8 | 4;
      }
      else if (bVar2 == 0x2b) {
        local_8 = local_8 | 1;
      }
      else if (bVar2 == 0x20) {
        local_8 = local_8 | 2;
      }
      else if (bVar2 == 0x23) {
        local_8 = local_8 | 0x80;
      }
      else {
        local_8 = local_8 | 8;
      }
      goto LAB_1000_2fe9;
    case 3:
      if (bVar2 == 0x2a) {
        local_a = 0x8d;
        local_9 = 0x30;
        pcVar16 = (char *)lib_crt_1000_33e9();
        if ((int)(char *)pcVar16 < 0) {
          pcVar16 = (char *)CONCAT22((int)((ulong)pcVar16 >> 0x10),(char *)-(int)(char *)pcVar16);
          local_8 = local_8 | 4;
        }
      }
      else {
        lVar15 = ((ulong)local_e & 0xffff) * 10;
        pcVar16 = (char *)CONCAT22((int)((ulong)lVar15 >> 0x10),
                                   (char *)((int)lVar15 + (uint)(byte)(bVar2 - 0x30)));
      }
      in_DX = (int)((ulong)pcVar16 >> 0x10);
      local_e = (char *)CONCAT22(local_e._2_2_,(char *)pcVar16);
      goto LAB_1000_2fe9;
    case 4:
      in_stack_0000fff0 = 0;
      goto LAB_1000_2fe9;
    case 5:
      if (bVar2 == 0x2a) {
        local_a = 0xc1;
        local_9 = 0x30;
        uVar17 = lib_crt_1000_33e9();
        if ((int)uVar17 < 0) {
          uVar17 = CONCAT22((int)((ulong)uVar17 >> 0x10),0xffff);
        }
      }
      else {
        uVar17 = CONCAT22((int)((ulong)in_stack_0000fff0 * 10 >> 0x10),
                          (int)((ulong)in_stack_0000fff0 * 10) + (uint)(byte)(bVar2 - 0x30));
      }
      in_DX = (int)((ulong)uVar17 >> 0x10);
      in_stack_0000fff0 = (uint)uVar17;
      goto LAB_1000_2fe9;
    case 6:
      if (bVar2 == 0x6c) {
        local_8 = local_8 | 0x10;
      }
      else if (bVar2 == 0x46) {
        local_8 = local_8 | 0x20;
      }
      else if (bVar2 == 0x4e) {
        bStack_7 = bStack_7 | 0x10;
      }
      else if (bVar2 == 0x4c) {
        bStack_7 = bStack_7 | 4;
      }
      else {
        bStack_7 = bStack_7 | 8;
      }
      goto LAB_1000_2fe9;
    case 8:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 9:
      if (iVar6 < param_4) {
        iVar12 = CONCAT11(bStack_7,local_8);
        if (DAT_1030_0da2 != '\0') {
          do {
            iVar6 = iVar12;
            pcVar16 = (char *)CONCAT13(local_5,CONCAT12(bVar2,iVar6));
            iVar12 = iVar6 + 1;
          } while (*pcVar16 != '\0');
          *(undefined1 *)(iVar6 + -1) = 0;
        }
        local_14 = (undefined4 *)0x1000;
        local_16 = 0x45e0;
        uVar5 = lib_crt_1000_44d6();
      }
      else {
        local_14 = (undefined4 *)param_2;
        local_16 = 0x1000;
        uStack_18 = 0x45ad;
        uVar5 = lib_crt_1000_433c();
      }
      return uVar5;
    case 10:
      pbVar9[uVar5] = pbVar9[uVar5] + (char)in_DX;
      uVar7 = (int)(char)local_9 - CONCAT11(local_5,bVar2);
      iVar12 = CONCAT11(local_9,local_a);
      uVar13 = (undefined2)(CONCAT13(bStack_7,CONCAT12(local_8,iVar12)) >> 0x10);
      puVar1 = (uint *)(iVar12 + 0x1e);
      uVar5 = *puVar1;
      *puVar1 = *puVar1 + uVar7;
      *(int *)(iVar12 + 0x20) =
           *(int *)(iVar12 + 0x20) +
           ((in_DX + -0x1030) - (uint)((uint)(int)(char)local_9 < CONCAT11(local_5,bVar2))) +
           (uint)CARRY2(uVar5,uVar7);
      return 1;
    case 0xb:
      uVar13 = CONCAT11(uRam10304789,local_9);
      uRam10304789 = 0;
      *(undefined2 *)(uVar5 + 0x1c) = uVar13;
      *(undefined2 *)(uVar5 + 0x1a) = uVar13;
      if (*(uint *)(uVar5 + 0x22) < *(uint *)(uVar5 + 0x26)) {
        iStack_2c = *(uint *)(uVar5 + 0x26) - *(int *)(uVar5 + 0x22);
      }
      else {
        iStack_2c = 0;
      }
      if ((iStack_2c >> 0xf < 0) || ((iStack_2c >> 0xf < 1 && (iStack_2c == 0))))
      goto LAB_1000_1faf;
      if ((*(byte *)(*(int *)(uVar5 + 0x2a) + 0xc16) & 0x80) != 0) {
        for (uVar5 = *(uint *)((int)(undefined4 *)param_2 + 0x22);
            uVar5 < *(uint *)((int)(undefined4 *)param_2 + 0x26); uVar5 = uVar5 + 1) {
        }
      }
      local_14 = (undefined4 *)0x1000;
      local_16 = 0x1fa0;
      lVar15 = _lseek();
      if (lVar15 == -1) {
        uVar5 = 0xffff;
      }
      else {
LAB_1000_1faf:
        *(undefined2 *)((undefined4 *)param_2 + 8) = 0;
        *(undefined2 *)((int)(undefined4 *)param_2 + 0x1e) = 0;
        *(undefined2 *)((undefined4 *)param_2 + 9) = 0;
        *(undefined2 *)((int)(undefined4 *)param_2 + 0x22) = 0;
        *(undefined2 *)((undefined4 *)param_2 + 10) = 0;
        *(undefined2 *)((int)(undefined4 *)param_2 + 0x26) = 0;
        *(undefined2 *)((undefined4 *)param_2 + 2) = 0xffff;
        uVar5 = 0;
      }
      return uVar5;
    case 0xc:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0xd:
      *(int *)(uVar5 + 0x16) = iVar6;
      *(int *)(uVar5 + 0x14) = iVar6;
      *(int *)(uVar5 + 0x1a) = iVar6;
      *(int *)(uVar5 + 0x18) = iVar6;
      *(undefined2 *)(uVar5 + 0x1c) = 6;
      *(undefined1 *)(uVar5 + 0x20) = 0x20;
      *(int *)(uVar5 + 10) = iVar6;
      *(int *)(uVar5 + 0xc) = iVar6;
      *(int *)(uVar5 + 0x1e) = iVar6;
      *(int *)(uVar5 + 0x12) = iVar6;
      return uVar5;
    case 0xe:
      local_14 = (undefined4 *)0xe13;
      iVar12 = lib_crt_1000_3a88();
      if (iVar12 != 0) {
        local_14 = (undefined4 *)0xe2a;
        iVar12 = lib_crt_1000_3a88();
        if (iVar12 != 0) goto LAB_1000_0e34;
      }
      pbVar9 = (byte *)((uint)pbVar9 | 0x40);
LAB_1000_0e34:
      return (uint)pbVar9 | ((uint)pbVar9 & 0x1c0) >> 3 | ((uint)pbVar9 & 0x1c0) >> 6;
    case 0xf:
      if (*(int *)((int)(undefined4 *)param_2 + 6) == 0) {
        if ((*(int *)((undefined4 *)param_2 + 10) == 0 &&
             *(int *)((int)(undefined4 *)param_2 + 0x26) == 0) ||
           (*(uint *)((int)(undefined4 *)param_2 + 0x26) <=
            *(uint *)((int)(undefined4 *)param_2 + 0x22))) {
          puVar3 = (undefined2 *)((int)*param_2 + 0x20);
          (*(code *)*puVar3)();
        }
        *(int *)((int)(undefined4 *)param_2 + 0x22) =
             *(int *)((int)(undefined4 *)param_2 + 0x22) + 1;
        if (*(uint *)((int)(undefined4 *)param_2 + 0x22) <
            *(uint *)((int)(undefined4 *)param_2 + 0x26)) {
          uVar5 = (uint)*(byte *)*(undefined4 *)((int)(undefined4 *)param_2 + 0x22);
        }
        else {
          puVar3 = (undefined2 *)((int)*param_2 + 0x20);
          uVar5 = (*(code *)*puVar3)();
        }
      }
      else {
        if (*(int *)((undefined4 *)param_2 + 2) == -1) {
          puVar3 = (undefined2 *)((int)*param_2 + 0x20);
          (*(code *)*puVar3)();
        }
        puVar3 = (undefined2 *)((int)*param_2 + 0x20);
        uVar5 = (*(code *)*puVar3)();
        *(uint *)((undefined4 *)param_2 + 2) = uVar5;
      }
      return uVar5;
    }
    if ((bVar2 == 100) || (bVar2 == 0x69)) {
      local_8 = local_8 | 0x40;
LAB_1000_32ee:
      if ((local_8 & 0x10) == 0) {
        uVar5 = lib_crt_1000_33e9();
        if ((local_8 & 0x40) == 0) {
          uVar18 = (ulong)uVar5;
        }
        else {
          uVar18 = (ulong)(int)uVar5;
        }
      }
      else {
        uVar18 = lib_crt_1000_33f2();
      }
      if (((local_8 & 0x40) != 0) && ((long)uVar18 < 0)) {
        bStack_7 = bStack_7 | 1;
        uVar18 = CONCAT22(-((int)(uVar18 >> 0x10) + (uint)((int)uVar18 != 0)),-(int)uVar18);
      }
      if (-1 < (int)in_stack_0000fff0) {
        local_8 = local_8 & 0xf7;
      }
      if (uVar18 == 0) {
        local_14 = (undefined4 *)0x0;
      }
      puVar10 = (uint *)(local_1a + 1);
      pcVar8 = (char *)(unaff_SS & 0xff);
      lib_crt_1000_3488();
      if (((bStack_7 & 2) != 0) && ((pcVar8 == (char *)0x0 || (local_1a[1] != '0')))) {
        puVar10 = (uint *)local_1a;
        local_1a[0] = 0x30;
        pcVar8 = pcVar8 + 1;
      }
    }
    else {
      if (bVar2 == 0x75) goto LAB_1000_32ee;
      if (bVar2 == 0x58) {
        local_5 = 7;
LAB_1000_32c3:
        if ((local_8 & 0x80) != 0) {
          local_14 = (undefined4 *)0x2;
        }
        goto LAB_1000_32ee;
      }
      if (bVar2 == 0x78) {
        local_5 = 0x27;
        goto LAB_1000_32c3;
      }
      if (bVar2 == 0x6f) {
        if ((local_8 & 0x80) != 0) {
          bStack_7 = bStack_7 | 2;
        }
        goto LAB_1000_32ee;
      }
      if (bVar2 == 99) {
        local_218 = lib_crt_1000_33e9();
        puVar10 = (uint *)&local_218;
        pcVar8 = (char *)0x1;
      }
      else if (bVar2 == 0x73) {
        lib_crt_1000_3400();
        if ((puVar10 == (uint *)0x0) && (iVar12 == 0)) {
          puVar10 = (uint *)0xcc5;
          pcVar8 = DAT_1030_0ccb;
        }
        else {
          puVar11 = puVar10;
          if (in_stack_0000fff0 != 0) {
            bVar14 = true;
            do {
              if (in_stack_0000fff0 == 0) break;
              in_stack_0000fff0 = in_stack_0000fff0 - 1;
              puVar1 = puVar11;
              puVar11 = (uint *)((int)puVar11 + 1);
              bVar14 = (char)*puVar1 == '\0';
            } while (!bVar14);
            if (bVar14) {
              puVar11 = (uint *)((int)puVar11 + -1);
            }
          }
          pcVar8 = (char *)((int)puVar11 - (int)puVar10);
        }
      }
      else {
        if (bVar2 == 0x6e) {
          local_a = 0x9e;
          local_9 = 0x31;
          lib_crt_1000_3400();
          *puVar10 = local_e._2_2_;
          in_DX = extraout_DX_00;
          unaff_DI = puVar10 + 1;
          if ((local_8 & 0x10) != 0) {
            puVar10[1] = 0;
            unaff_DI = puVar10 + 2;
          }
          goto LAB_1000_2fe9;
        }
        if (bVar2 == 0x70) {
          if ((local_8 & 0x30) == 0) {
            lib_crt_1000_33e9();
LAB_1000_31f2:
            lib_crt_1000_3488();
            pcVar8 = (char *)0x4;
          }
          else {
            lib_crt_1000_33f2();
            if ((bStack_7 & 0x18) != 0) goto LAB_1000_31f2;
            local_e = (char *)CONCAT22(0x31d8,(char *)local_e);
            lib_crt_1000_3488();
            lib_crt_1000_3488();
            local_214 = 0x3a;
            pcVar8 = (char *)0x9;
          }
          local_5 = 7;
          puVar10 = (uint *)&local_218;
        }
        else {
          puVar10 = (uint *)&local_218;
          local_e = (char *)(ulong)(uint)(int)(char)(bVar2 | 0x20);
          local_14 = (undefined4 *)param_5;
          local_16 = param_4;
          if ((bStack_7 & 4) == 0) {
            uStack_18 = 0x1000;
            local_1a = (undefined1  [2])0x3260;
            (*DAT_1030_0cd0)();
            param_4 = param_4 + 8;
          }
          else {
            uStack_18 = 0x1000;
            local_1a = (undefined1  [2])0x3256;
            (*DAT_1030_0ce4)();
            param_4 = param_4 + 10;
          }
          if (((local_8 & 0x80) != 0) && (unaff_SS == 0)) {
            local_e = (char *)CONCAT22(puVar10,(char *)0x1000);
            (*DAT_1030_0cdc)();
          }
          if (((int)(char)(bVar2 | 0x20) == 0x67) && ((local_8 & 0x80) == 0)) {
            local_e = (char *)CONCAT22(puVar10,(char *)0x1000);
            (*DAT_1030_0cd8)();
          }
          if (local_218 == '-') {
            puVar10 = &uStack_217;
            bStack_7 = bStack_7 | 1;
          }
          iVar12 = -1;
          puVar11 = puVar10;
          do {
            if (iVar12 == 0) break;
            iVar12 = iVar12 + -1;
            puVar1 = puVar11;
            puVar11 = (uint *)((int)puVar11 + 1);
          } while ((char)*puVar1 != '\0');
          pcVar8 = (char *)((int)puVar11 + (-1 - (int)puVar10));
          local_8 = local_8 | 0x40;
        }
      }
    }
    if ((local_8 & 0x40) != 0) {
      if ((bStack_7 & 1) == 0) {
        if ((local_8 & 1) == 0) {
          if ((local_8 & 2) != 0) {
            local_14 = (undefined4 *)0x1;
          }
        }
        else {
          local_14 = (undefined4 *)0x1;
        }
      }
      else {
        local_14 = (undefined4 *)0x1;
      }
    }
    uVar5 = ((int)(char *)local_e - (int)pcVar8) - (int)local_14;
    if ((int)(char *)local_e - (int)pcVar8 < (int)local_14) {
      uVar5 = 0;
    }
    if ((local_8 & 0xc) == 0) {
      uVar5 = lib_crt_1000_346c();
    }
    lib_crt_1000_344e();
    in_stack_0000fff0 = uVar5;
    if (((local_8 & 8) != 0) && ((local_8 & 4) == 0)) {
      in_stack_0000fff0 = 0x33d1;
      uVar5 = lib_crt_1000_346c();
    }
    local_a = (undefined1)uVar5;
    local_9 = (byte)(uVar5 >> 8);
    local_e = (char *)CONCAT22(0x33d8,pcVar8);
    lib_crt_1000_344e();
    in_DX = extraout_DX_01;
    if ((local_8 & 4) != 0) {
      local_a = 0xe6;
      local_9 = 0x33;
      lib_crt_1000_346c();
      in_DX = extraout_DX_02;
    }
    unaff_DI = puVar10;
  } while( true );
}



// ==== 1000:33e9  lib_crt_1000_33e9 ====

/* [lib] classified: no specific evidence */

undefined2 __cdecl16near lib_crt_1000_33e9(void)

{
  undefined2 uVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  uVar1 = *(undefined2 *)*(undefined4 *)(unaff_BP + 0xe);
  *(int *)(unaff_BP + 0xe) = (int)((undefined2 *)(undefined2 *)*(undefined4 *)(unaff_BP + 0xe) + 1);
  return uVar1;
}



// ==== 1000:33f2  lib_crt_1000_33f2 ====

/* [lib] classified: no specific evidence */

undefined4 __cdecl16near lib_crt_1000_33f2(void)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 *puVar3;
  int unaff_BP;
  undefined2 unaff_SS;
  
  puVar3 = (undefined2 *)*(undefined4 *)(unaff_BP + 0xe);
  uVar1 = *puVar3;
  uVar2 = ((undefined2 *)puVar3)[1];
  *(int *)(unaff_BP + 0xe) = (int)((undefined2 *)puVar3 + 2);
  return CONCAT22(uVar2,uVar1);
}



// ==== 1000:3400  lib_crt_1000_3400 ====

/* [lib] classified: no specific evidence */

void __cdecl16near lib_crt_1000_3400(void)

{
  int iVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  if ((*(byte *)(unaff_BP + -6) & 0x20) != 0) {
    lib_crt_1000_33f2();
    return;
  }
  iVar1 = lib_crt_1000_33e9();
  if (iVar1 == 0) {
    return;
  }
  return;
}



// ==== 1000:341d  lib_crt_1000_341d ====

/* [lib] classified: no specific evidence */

undefined2 __cdecl16near lib_crt_1000_341d(void)

{
  int *piVar1;
  char *pcVar2;
  int *piVar3;
  char in_AL;
  int iVar4;
  int *piVar5;
  int unaff_BP;
  undefined2 uVar6;
  undefined2 unaff_SS;
  
  piVar3 = (int *)*(undefined4 *)(unaff_BP + 6);
  uVar6 = (undefined2)((ulong)piVar3 >> 0x10);
  piVar5 = (int *)piVar3;
  piVar1 = piVar5 + 2;
  *piVar1 = *piVar1 + -1;
  if (*piVar1 < 0) {
    iVar4 = _flsbuf((int)in_AL,piVar5,uVar6);
    if (iVar4 == -1) {
      return 0xffff;
    }
  }
  else {
    pcVar2 = (char *)*piVar3;
    *piVar3 = *piVar3 + 1;
    *pcVar2 = in_AL;
  }
  return 0;
}



// ==== 1000:344e  lib_crt_1000_344e ====

/* [lib] classified: no specific evidence */

void __cdecl16near lib_crt_1000_344e(void)

{
  uint uVar1;
  int in_CX;
  int unaff_BP;
  uint uVar2;
  undefined2 unaff_SS;
  
  if (in_CX != 0) {
    *(int *)(unaff_BP + -10) = *(int *)(unaff_BP + -10) + in_CX;
    uVar2 = 0;
    do {
      uVar1 = lib_crt_1000_341d();
      uVar2 = uVar2 | uVar1;
      in_CX = in_CX + -1;
    } while (in_CX != 0);
    if (uVar2 != 0) {
      *(undefined2 *)(unaff_BP + -10) = 0xffff;
    }
  }
  return;
}



// ==== 1000:346c  lib_crt_1000_346c ====

/* [lib] classified: no specific evidence */

void __cdecl16near lib_crt_1000_346c(void)

{
  uint uVar1;
  int in_CX;
  int unaff_BP;
  uint uVar2;
  undefined2 unaff_SS;
  
  if (in_CX != 0) {
    *(int *)(unaff_BP + -10) = *(int *)(unaff_BP + -10) + in_CX;
    uVar2 = 0;
    do {
      uVar1 = lib_crt_1000_341d();
      uVar2 = uVar2 | uVar1;
      in_CX = in_CX + -1;
    } while (in_CX != 0);
    if (uVar2 != 0) {
      *(undefined2 *)(unaff_BP + -10) = 0xffff;
    }
  }
  return;
}



// ==== 1000:3488  lib_crt_1000_3488 ====

/* [lib] classified: no specific evidence */

void __cdecl16near lib_crt_1000_3488(void)

{
  byte *pbVar1;
  ulong uVar2;
  byte bVar3;
  uint in_AX;
  uint in_CX;
  uint in_DX;
  int unaff_BP;
  int unaff_SI;
  byte *unaff_DI;
  undefined2 unaff_ES;
  undefined2 unaff_SS;
  
  while (((0 < unaff_SI || (in_AX != 0)) || (in_DX != 0))) {
    uVar2 = (ulong)in_DX;
    in_DX = in_DX / in_CX;
    uVar2 = uVar2 % (ulong)in_CX << 0x10 | (ulong)in_AX;
    in_AX = (uint)(uVar2 / in_CX);
    bVar3 = (char)(uVar2 % (ulong)in_CX) + 0x30;
    if (0x39 < bVar3) {
      bVar3 = bVar3 + *(char *)(unaff_BP + -3);
    }
    pbVar1 = unaff_DI;
    unaff_DI = unaff_DI + -1;
    *pbVar1 = bVar3;
    unaff_SI = unaff_SI + -1;
  }
  return;
}



// ==== 1000:34b9  lib_crt_1000_34b9 ====

/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_34b9(void)

{
  return;
}



// ==== 1000:34c4  _close ====

/* WARNING: Removing unreachable block (ram,0x100034e8) */
/* [crt]  */

void _close(undefined2 param_1,uint param_2)

{
  code *pcVar1;
  int unaff_BP;
  bool bVar2;
  
  if (param_2 < DAT_1030_0c10) {
    bVar2 = false;
    pcVar1 = (code *)swi(0x21);
    (*pcVar1)(unaff_BP + 1);
    if (!bVar2) {
      *(undefined1 *)(param_2 + 0xc16) = 0;
    }
  }
  __dosret0();
  return;
}



// ==== 1000:34fc  lib_dos_1000_34fc ====

/* WARNING: Removing unreachable block (ram,0x100035d9) */
/* WARNING: Removing unreachable block (ram,0x10003672) */
/* WARNING: Removing unreachable block (ram,0x10003558) */
/* WARNING: Removing unreachable block (ram,0x10003625) */
/* WARNING: Removing unreachable block (ram,0x1000364c) */
/* WARNING: Removing unreachable block (ram,0x10003600) */
/* WARNING: Removing unreachable block (ram,0x10003666) */
/* [lib] classified: DOS calls */

void lib_dos_1000_34fc(undefined2 param_1,uint param_2,undefined4 param_3,int param_4)

{
  char *pcVar1;
  char cVar2;
  code *pcVar3;
  uint uVar4;
  char cVar7;
  undefined2 uVar5;
  undefined1 extraout_AH;
  int iVar6;
  undefined1 uVar8;
  undefined1 extraout_AH_00;
  int iVar9;
  uint extraout_DX;
  int unaff_BP;
  int iVar10;
  char *pcVar11;
  char *pcVar12;
  undefined1 uVar13;
  bool bVar14;
  undefined4 uVar15;
  undefined2 in_stack_0000fff6;
  undefined2 uVar16;
  
  iVar10 = unaff_BP + 1;
  uVar16 = 0x1030;
  uVar4 = DAT_1030_0c10;
  if ((DAT_1030_0de4 != 0) && (uVar4 = DAT_1030_0c14, param_2 < 3)) {
    param_2 = DAT_1030_0c10;
  }
  if (((param_2 < uVar4) && (param_4 != 0)) && ((*(byte *)(param_2 + 0xc16) & 2) == 0)) {
    uVar13 = param_2 < DAT_1030_0c10;
    if ((bool)uVar13) {
      uVar13 = 0;
      pcVar3 = (code *)swi(0x21);
      uVar15 = (*pcVar3)();
    }
    else {
      in_stack_0000fff6 = 0x354b;
      uVar15 = crt_FatalThunk();
    }
    pcVar12 = (char *)((ulong)uVar15 >> 0x10);
    if ((!(bool)uVar13) && ((*(byte *)(param_2 + 0xc16) & 0x80) != 0)) {
      *(byte *)(param_2 + 0xc16) = *(byte *)(param_2 + 0xc16) & 0xfb;
      if ((int)uVar15 != 0) {
        uVar5 = 0xd00;
        if (*pcVar12 == '\n') {
          *(byte *)(param_2 + 0xc16) = *(byte *)(param_2 + 0xc16) | 4;
        }
        do {
          pcVar11 = (char *)((ulong)uVar15 >> 0x10);
          iVar9 = (int)uVar15;
          pcVar1 = pcVar11 + 1;
          cVar2 = *pcVar11;
          cVar7 = (char)((uint)uVar5 >> 8);
          uVar5 = CONCAT11(cVar7,cVar2);
          if (cVar2 == cVar7) {
            if (iVar9 == 1) {
              if ((*(byte *)(param_2 + 0xc16) & 0x40) == 0) {
                bVar14 = false;
                pcVar3 = (code *)swi(0x21);
                iVar6 = (*pcVar3)();
                uVar13 = true;
                if (!bVar14) {
                  uVar13 = 0;
                  if (iVar6 != 0) {
                    pcVar3 = (code *)swi(0x21);
                    (*pcVar3)();
                    iVar9 = 1;
                    uVar13 = extraout_AH_00;
                  }
                  uVar5 = CONCAT11(uVar13,0xd);
                  goto LAB_1000_35a2;
                }
LAB_1000_360a:
                uVar8 = (undefined1)((uint)iVar6 >> 8);
                if ((bool)uVar13) break;
              }
              else {
                uVar13 = param_2 < *(uint *)&DAT_1030_0c10;
                if (!(bool)uVar13) {
LAB_1000_35e8:
                  if ((bool)uVar13) {
                    uVar13 = 0;
                    pcVar3 = (code *)swi(0x21);
                    iVar6 = (*pcVar3)();
                  }
                  else {
                    iVar6 = crt_FatalThunk();
                  }
                  goto LAB_1000_360a;
                }
                pcVar3 = (code *)swi(0x21);
                (*pcVar3)();
                uVar13 = false;
                uVar8 = extraout_AH;
                if ((extraout_DX & 0x20) == 0) goto LAB_1000_35e8;
              }
              uVar5 = CONCAT11(uVar8,10);
              goto LAB_1000_35a2;
            }
            if (*pcVar1 != '\n') goto LAB_1000_35a2;
          }
          else {
            if (cVar2 == '\x1a') {
              *(byte *)(param_2 + 0xc16) = *(byte *)(param_2 + 0xc16) | 2;
              break;
            }
LAB_1000_35a2:
            *pcVar12 = (char)uVar5;
            pcVar12 = pcVar12 + 1;
          }
          uVar15 = CONCAT22(pcVar1,iVar9 + -1);
        } while (iVar9 + -1 != 0);
      }
    }
  }
  __dosretax(uVar16,iVar10);
  return;
}



// ==== 1000:3674  _write ====

/* WARNING: Unable to track spacebase fully for stack */
/* WARNING: Removing unreachable block (ram,0x100036c2) */
/* WARNING: Removing unreachable block (ram,0x10003780) */
/* [crt] text-mode translation via 375b/37db */

uint _write(undefined2 param_1,uint param_2,char *param_3,int param_4)

{
  char *pcVar1;
  code *pcVar2;
  undefined2 uVar3;
  char cVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  int iVar8;
  char *pcVar9;
  char *pcVar10;
  char *pcVar11;
  undefined2 uVar12;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  bool bVar13;
  undefined1 uVar14;
  uint in_stack_0000ffde;
  undefined2 uStack_18;
  undefined2 uStack_16;
  
  uVar6 = DAT_1030_0c10;
  uVar5 = DAT_1030_0c10;
  if ((DAT_1030_0de4 != 0) && (uVar5 = DAT_1030_0c14, param_2 < 3)) {
    param_2 = DAT_1030_0c10;
  }
  if (uVar5 <= param_2) {
LAB_1000_36a8:
    uVar6 = __dosretax();
    return uVar6;
  }
  uVar5 = param_2;
  if ((*(byte *)(param_2 + 0xc16) & 0x20) != 0) {
    bVar13 = false;
    pcVar2 = (code *)swi(0x21);
    (*pcVar2)();
    unaff_CS = 0x1000;
    if (bVar13) goto LAB_1000_36a8;
  }
  if ((*(byte *)(uVar5 + 0xc16) & 0x80) == 0) {
LAB_1000_3751:
    uVar6 = _write_raw();
    return uVar6;
  }
  pcVar9 = (char *)param_3;
  bVar13 = true;
  iVar8 = param_4;
  pcVar11 = pcVar9;
  if (param_4 != 0) {
    do {
      if (iVar8 == 0) break;
      iVar8 = iVar8 + -1;
      pcVar1 = pcVar11;
      pcVar11 = pcVar11 + 1;
      bVar13 = *pcVar1 == '\n';
    } while (!bVar13);
    if (!bVar13) goto LAB_1000_3751;
    uStack_16 = param_3._2_2_;
    pcVar10 = pcVar9;
    uStack_18 = unaff_CS;
    uVar7 = lib_crt_1000_6634();
    uVar3 = uStack_16;
    if (uVar7 < 0xa9) {
      uStack_18 = 0x1000;
      uStack_18 = lib_crt_1000_612c();
      if (pcVar11 != pcVar10) {
        uVar14 = param_2 < uVar6;
        if ((bool)uVar14) {
          uVar14 = 0;
          pcVar2 = (code *)swi(0x21);
          uVar6 = (*pcVar2)(0x1030,iVar8);
        }
        else {
          in_stack_0000ffde = 0x3773;
          uVar6 = crt_FatalThunk();
        }
        if (((bool)uVar14) || (uVar6 < in_stack_0000ffde)) goto LAB_1000_37d0;
      }
      return uVar5;
    }
    pcVar11 = (char *)&uStack_16;
    iVar8 = 0x200;
    if (uVar7 < 0x228) {
      iVar8 = 0x80;
    }
    iVar8 = -iVar8;
    pcVar10 = (char *)((int)&uStack_16 + iVar8);
    *(undefined2 *)((int)&uStack_18 + iVar8) = unaff_SS;
    uVar12 = *(undefined2 *)((int)&uStack_18 + iVar8);
    do {
      pcVar1 = pcVar9;
      pcVar9 = pcVar9 + 1;
      cVar4 = *pcVar1;
      if (cVar4 == '\n') {
        cVar4 = '\r';
        if (pcVar10 == pcVar11) {
          *(undefined2 *)((int)&uStack_18 + iVar8) = 0x373f;
          cVar4 = _write_flushlf();
        }
        pcVar1 = pcVar10;
        pcVar10 = pcVar10 + 1;
        *pcVar1 = cVar4;
        cVar4 = '\n';
      }
      if (pcVar10 == pcVar11) {
        *(undefined2 *)((int)&uStack_18 + iVar8) = 0x374a;
        cVar4 = _write_flushlf();
      }
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 1;
      *pcVar1 = cVar4;
      param_4 = param_4 + -1;
    } while (param_4 != 0);
    *(undefined2 *)((int)&uStack_18 + iVar8) = 0x3733;
    _write_flushlf();
  }
LAB_1000_37d0:
  uVar6 = __dosretax();
  return uVar6;
}



// ==== 1000:375b  _write_flushlf ====

/* WARNING: Unable to track spacebase fully for stack */
/* WARNING: Removing unreachable block (ram,0x10003780) */
/* [crt] internal of _write */

undefined2 __cdecl16near _write_flushlf(void)

{
  code *pcVar1;
  uint uVar2;
  undefined2 uVar3;
  int in_DX;
  undefined2 in_BX;
  int unaff_BP;
  int unaff_DI;
  undefined2 unaff_SS;
  undefined1 uVar4;
  uint in_stack_0000fff4;
  
  if (unaff_DI != in_DX) {
    uVar4 = *(uint *)(unaff_BP + 6) < *(uint *)(unaff_BP + -0xc);
    if ((bool)uVar4) {
      uVar4 = 0;
      pcVar1 = (code *)swi(0x21);
      uVar2 = (*pcVar1)(0x1030);
    }
    else {
      in_stack_0000fff4 = 0x3773;
      uVar2 = crt_FatalThunk();
    }
    if (((bool)uVar4) ||
       (*(int *)(unaff_BP + -4) = *(int *)(unaff_BP + -4) + uVar2, uVar2 < in_stack_0000fff4)) {
      uVar3 = __dosretax();
      return uVar3;
    }
  }
  return in_BX;
}



// ==== 1000:37db  _write_raw ====

/* WARNING: Removing unreachable block (ram,0x10003800) */
/* [crt] internal of _write */

void _write_raw(void)

{
  code *pcVar1;
  uint in_BX;
  int unaff_BP;
  undefined2 unaff_SS;
  
  if (*(int *)(unaff_BP + 0xc) == 0) {
    __dosretax();
    return;
  }
  if (in_BX < *(uint *)(unaff_BP + -0xc)) {
    pcVar1 = (code *)swi(0x21);
    (*pcVar1)();
  }
  else {
    crt_FatalThunk();
  }
  __dosretax();
  return;
}



// ==== 1000:382e  _fstrlen ====

/* [crt]  */

uint __cdecl16far _fstrlen(char *param_1)

{
  char *pcVar1;
  uint uVar2;
  char *pcVar3;
  bool bVar4;
  
  pcVar3 = (char *)param_1;
  bVar4 = true;
  uVar2 = 0xffff;
  do {
    if (uVar2 == 0) break;
    uVar2 = uVar2 - 1;
    pcVar1 = pcVar3;
    pcVar3 = pcVar3 + 1;
    bVar4 = *pcVar1 == '\0';
  } while (!bVar4);
  uVar2 = ~uVar2;
  if (bVar4) {
    uVar2 = uVar2 - 1;
  }
  return uVar2;
}



// ==== 1000:3848  lib_crt_1000_3848 ====

/* [lib] classified: no specific evidence */

int __cdecl16far lib_crt_1000_3848(byte *param_1)

{
  byte *pbVar1;
  byte bVar2;
  byte bVar3;
  int iVar4;
  byte *pbVar5;
  undefined2 uVar6;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  pbVar5 = (byte *)param_1;
  iVar4 = 0;
  do {
    do {
      pbVar1 = pbVar5;
      pbVar5 = pbVar5 + 1;
      bVar2 = *pbVar1;
    } while (bVar2 == 0x20);
  } while (bVar2 == 9);
  if ((bVar2 != 0x2d) && (bVar3 = bVar2, bVar2 != 0x2b)) goto LAB_1000_3869;
  while( true ) {
    pbVar1 = pbVar5;
    pbVar5 = pbVar5 + 1;
    bVar3 = *pbVar1;
LAB_1000_3869:
    if ((0x39 < bVar3) || (bVar3 < 0x30)) break;
    iVar4 = iVar4 * 10 + (uint)(byte)(bVar3 - 0x30);
  }
  if (bVar2 == 0x2d) {
    iVar4 = -iVar4;
  }
  return iVar4;
}



// ==== 1000:389e  intdosx ====

/* WARNING: Removing unreachable block (ram,0x100038c9) */
/* [crt]  */

undefined2 __cdecl16far intdosx(undefined4 param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  code *pcVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  bool bVar10;
  undefined4 uVar11;
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  uVar5 = *(undefined2 *)(iVar6 + 2);
  uVar4 = *(undefined2 *)(iVar6 + 4);
  uVar1 = *(undefined2 *)(iVar6 + 8);
  uVar8 = *(undefined2 *)(iVar6 + 10);
  bVar10 = false;
  pcVar2 = (code *)swi(0x21);
  uVar11 = (*pcVar2)();
  uVar3 = (undefined2)uVar11;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  puVar7 = (undefined2 *)param_2;
  *param_2 = uVar3;
  puVar7[1] = uVar5;
  puVar7[2] = uVar4;
  puVar7[3] = (int)((ulong)uVar11 >> 0x10);
  puVar7[4] = uVar1;
  puVar7[5] = uVar8;
  if (bVar10) {
    lib_crt_1000_2e97(0x1030);
    uVar3 = *param_2;
  }
  puVar7[6] = (uint)bVar10;
  return uVar3;
}



// ==== 1000:390c  lib_dos_1000_390c ====

/* WARNING: Removing unreachable block (ram,0x1000393f) */
/* [lib] classified: DOS calls */

undefined2 __cdecl16far
lib_dos_1000_390c(undefined4 param_1,undefined2 *param_2,undefined2 *param_3)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  code *pcVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  bool bVar12;
  undefined4 uVar13;
  undefined2 uVar14;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  iVar8 = (int)param_1;
  uVar7 = *(undefined2 *)(iVar8 + 2);
  uVar6 = *(undefined2 *)(iVar8 + 4);
  uVar2 = *(undefined2 *)(iVar8 + 8);
  uVar3 = *(undefined2 *)(iVar8 + 10);
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  uVar10 = *param_3;
  uVar1 = ((undefined2 *)param_3)[3];
  bVar12 = false;
  pcVar4 = (code *)swi(0x21);
  uVar14 = uVar3;
  uVar13 = (*pcVar4)();
  uVar5 = (undefined2)uVar13;
  *param_3 = uVar10;
  ((undefined2 *)param_3)[3] = uVar1;
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  puVar9 = (undefined2 *)param_2;
  *param_2 = uVar5;
  puVar9[1] = uVar7;
  puVar9[2] = uVar6;
  puVar9[3] = (int)((ulong)uVar13 >> 0x10);
  puVar9[4] = uVar2;
  puVar9[5] = uVar3;
  if (bVar12) {
    lib_crt_1000_2e97(uVar14);
    uVar5 = *param_2;
  }
  puVar9[6] = (uint)bVar12;
  return uVar5;
}



// ==== 1000:398a  lib_crt_1000_398a ====

/* [lib] classified: no specific evidence */

int __cdecl16far
lib_crt_1000_398a(uint param_1,int param_2,uint param_3,uint param_4,uint param_5,int param_6)

{
  uint uVar1;
  int iVar2;
  int unaff_BP;
  int iVar3;
  undefined4 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  int local_1a;
  undefined1 local_16 [4];
  uint local_12;
  int local_e;
  int local_c;
  int local_8;
  undefined2 local_4;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  local_4 = 0x1030;
  iVar3 = *(int *)(param_2 * 2 + 0xe04);
  if (((param_1 & 3) == 0) && (2 < param_2)) {
    iVar3 = iVar3 + 1;
  }
  lib_crt_1000_6776();
  uVar8 = 0;
  uVar7 = 0x3c;
  uVar6 = 0;
  uVar5 = 0x3c;
  uVar1 = (int)(param_1 + 3) >> 2;
  uVar4 = __aFlmul((long)(int)param_1 * 0x16d +
                   CONCAT22(((int)(param_1 + 3) >> 0xf) + ((int)param_3 >> 0xf) +
                            (uint)CARRY2(uVar1,param_3),uVar1 + param_3) + (long)iVar3 + 0xe44,0x18,
                   0);
  uVar4 = __aFlmul((uint)uVar4 + param_4,
                   (int)((ulong)uVar4 >> 0x10) + ((int)param_4 >> 0xf) +
                   (uint)CARRY2((uint)uVar4,param_4),uVar5,uVar6);
  iVar2 = __aFlmul((uint)uVar4 + param_5,
                   (int)((ulong)uVar4 >> 0x10) + ((int)param_5 >> 0xf) +
                   (uint)CARRY2((uint)uVar4,param_5),uVar7,uVar8);
  local_1a = iVar2 + param_6 + DAT_1030_0e24;
  local_8 = param_3 + iVar3;
  local_c = param_1 + 0x50;
  local_e = param_2 + -1;
  local_12 = param_4;
  if (DAT_1030_0e28 != 0) {
    iVar3 = lib_crt_1000_68e0(local_16);
    if (iVar3 != 0) {
      local_1a = local_1a + -0xe10;
    }
  }
  return local_1a;
}



// ==== 1000:3a88  lib_crt_1000_3a88 ====

/* [lib] classified: no specific evidence */

int __cdecl16far lib_crt_1000_3a88(byte *param_1,byte *param_2)

{
  byte *pbVar1;
  byte bVar2;
  byte bVar3;
  char cVar4;
  byte *pbVar5;
  byte *pbVar6;
  
  pbVar6 = (byte *)param_2;
  pbVar5 = (byte *)param_1;
  bVar3 = 0xff;
  do {
    do {
      cVar4 = '\0';
      if (bVar3 == 0) goto LAB_1000_3ac7;
      pbVar1 = pbVar6;
      pbVar6 = pbVar6 + 1;
      bVar3 = *pbVar1;
      pbVar1 = pbVar5;
      pbVar5 = pbVar5 + 1;
    } while (*pbVar1 == bVar3);
    bVar2 = bVar3 + 0xbf + (-((byte)(bVar3 + 0xbf) < 0x1a) & 0x20U) + 0x41;
    bVar3 = *pbVar1 + 0xbf;
    bVar3 = bVar3 + (-(bVar3 < 0x1a) & 0x20U) + 0x41;
  } while (bVar3 == bVar2);
  cVar4 = (bVar3 < bVar2) * -2 + '\x01';
LAB_1000_3ac7:
  return (int)cVar4;
}



// ==== 1000:3ace  lib_crt_1000_3ace ====

/* [lib] classified: no specific evidence */

byte * __cdecl16far lib_crt_1000_3ace(byte *param_1,byte *param_2)

{
  byte bVar1;
  byte *pbVar2;
  int iVar3;
  byte *pbVar4;
  byte *pbVar5;
  undefined2 unaff_SS;
  byte local_22 [32];
  
  pbVar4 = (byte *)param_2;
  pbVar5 = local_22;
  for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
    pbVar2 = pbVar5;
    pbVar5 = pbVar5 + 2;
    pbVar2[0] = 0;
    pbVar2[1] = 0;
  }
  while( true ) {
    pbVar2 = pbVar4;
    pbVar4 = pbVar4 + 1;
    bVar1 = *pbVar2;
    if (bVar1 == 0) break;
    local_22[bVar1 >> 3] = local_22[bVar1 >> 3] | '\x01' << (bVar1 & 7);
  }
  pbVar5 = (byte *)param_1;
  do {
    pbVar4 = pbVar5;
    bVar1 = *pbVar4;
    if (bVar1 == 0) {
      return (byte *)0x0;
    }
    pbVar5 = pbVar4 + 1;
  } while (('\x01' << (bVar1 & 7) & local_22[bVar1 >> 3]) == 0);
  return pbVar4;
}



// ==== 1000:3b2c  atexit ====

/* [crt] registers exit routine (table ends at 0x2946) */

undefined2 __cdecl16far atexit(undefined2 param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  
  puVar2 = DAT_1030_0cf2;
  uVar3 = 0xffff;
  if (DAT_1030_0cf2 != (undefined2 *)0x2946) {
    puVar1 = DAT_1030_0cf2 + 1;
    DAT_1030_0cf2 = DAT_1030_0cf2 + 2;
    *puVar1 = param_2;
    *puVar2 = param_1;
    uVar3 = 0;
  }
  return uVar3;
}



// ==== 1000:3b5e  lib_crt_1000_3b5e ====

/* [lib] classified: no specific evidence */

byte * __cdecl16far lib_crt_1000_3b5e(byte *param_1,int param_2,byte *param_3,uint param_4)

{
  byte *pbVar1;
  int iVar2;
  byte bVar3;
  char cVar4;
  byte *pbVar5;
  byte *pbVar6;
  int iVar7;
  int iVar8;
  int in_DX;
  byte *pbVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  int local_18;
  byte local_16;
  byte *local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  if ((param_3._2_2_ == 0 && (byte *)param_3 == (byte *)0x0) || (*param_3 == 0)) {
    pbVar5 = (byte *)lib_crt_1000_6a66(param_1,param_2,param_4);
    return pbVar5;
  }
  if (param_2 == 0 && param_1 == (byte *)0x0) {
    pbVar5 = (byte *)lib_shi_1000_99d4(0x104);
    local_c = (byte *)CONCAT22(in_DX,pbVar5);
    if (in_DX == 0 && pbVar5 == (byte *)0x0) {
      DAT_1030_0bfe = 0xc;
      return (byte *)0x0;
    }
    param_4 = 0x104;
  }
  else {
    if (param_4 < 4) {
      DAT_1030_0bfe = 0x22;
      return (byte *)0x0;
    }
    local_c = (byte *)CONCAT22(param_2,param_1);
    pbVar5 = param_1;
  }
  iVar2 = local_c._2_2_;
  local_8 = (byte *)CONCAT22(local_c._2_2_,pbVar5);
  pbVar6 = pbVar5 + (param_4 - 1);
  if (((((byte *)param_3)[1] == 0x5c) || (((byte *)param_3)[1] == 0x2f)) &&
     ((*param_3 == 0x5c || (*param_3 == 0x2f)))) {
    local_18 = 0;
    while( true ) {
      bVar3 = *param_3;
      local_10 = (byte *)local_c;
      if (bVar3 == 0) break;
      param_3 = (byte *)CONCAT22(param_3._2_2_,(byte *)param_3 + 1);
      *local_c = bVar3;
      if (pbVar6 <= local_10) goto LAB_1000_3c2b;
      if ((bVar3 == 0x5c) || (bVar3 == 0x2f)) {
        local_18 = local_18 + 1;
        *local_c = 0x5c;
        if ((local_18 == 2) && (*param_3 == 0)) {
          DAT_1030_0bfe = 0x16;
          goto LAB_1000_3c31;
        }
        if ((2 < local_18) && (local_10[-1] == 0x5c)) {
          DAT_1030_0bfe = 0x16;
          goto LAB_1000_3c31;
        }
        if (local_18 == 4) break;
      }
      local_c = (byte *)CONCAT22(local_c._2_2_,local_10 + 1);
    }
    *local_c = 0x5c;
  }
  else {
    if (((byte *)param_3)[1] == 0x3a) {
      bVar3 = *param_3;
      *local_c = bVar3;
      bVar3 = bVar3 & 0x1f;
      ((byte *)local_c)[1] = 0x3a;
      local_c = (byte *)CONCAT22(local_c._2_2_,(byte *)local_c + 2);
      param_3 = (byte *)CONCAT22(param_3._2_2_,(byte *)param_3 + 2);
    }
    else {
      bVar3 = 0;
    }
    uVar10 = (undefined2)((ulong)param_3 >> 0x10);
    if ((*param_3 == 0x5c) || (*param_3 == 0x2f)) {
      if (bVar3 == 0) {
        cVar4 = _getdrive();
        uVar11 = (undefined2)((ulong)local_c >> 0x10);
        pbVar9 = (byte *)local_c + 1;
        *local_c = cVar4 + 0x40;
        local_c = (byte *)CONCAT22(uVar11,(byte *)local_c + 2);
        *pbVar9 = 0x3a;
      }
      param_3 = (byte *)CONCAT22(uVar10,(byte *)param_3 + 1);
    }
    else {
      if (bVar3 != 0) {
        local_16 = ((byte *)param_3)[-2];
      }
      iVar8 = iVar2;
      iVar7 = lib_crt_1000_6a84(bVar3,pbVar5,iVar2,param_4);
      if (iVar8 == 0 && iVar7 == 0) goto LAB_1000_3c31;
      iVar8 = _fstrlen(pbVar5,iVar2);
      pbVar9 = pbVar5 + iVar8;
      local_c = (byte *)CONCAT22(iVar2,pbVar9);
      if (bVar3 != 0) {
        *local_8 = local_16;
      }
      if ((pbVar9[-1] == 0x5c) || (pbVar9[-1] == 0x2f)) {
        local_c = (byte *)CONCAT22(iVar2,pbVar9 + -1);
      }
    }
    *local_c = 0x5c;
    local_10 = pbVar5 + 2;
  }
LAB_1000_3e74:
  do {
    uVar10 = (undefined2)((ulong)param_3 >> 0x10);
    pbVar9 = (byte *)param_3;
    if (*param_3 == 0) {
      uVar10 = (undefined2)((ulong)local_c >> 0x10);
      if (((byte *)local_c)[-1] == 0x3a) {
        local_c = (byte *)ZEXT24((byte *)local_c + 1);
      }
      *(byte *)local_c = 0;
      return pbVar5;
    }
    if (((*param_3 == 0x2e) && (pbVar9[1] == 0x2e)) &&
       ((pbVar9[2] == 0x5c || ((pbVar9[2] == 0x2f || (pbVar9[2] == 0)))))) {
      while( true ) {
        pbVar1 = (byte *)local_c + -1;
        local_c = (byte *)CONCAT22(local_c._2_2_,pbVar1);
        if (*local_c == 0x5c) break;
        if ((*local_c == 0x2f) || (pbVar1 <= local_10)) break;
      }
      if (pbVar1 < local_10) {
        DAT_1030_0bfe = 0xd;
        goto LAB_1000_3c31;
      }
      pbVar9 = pbVar9 + 2;
    }
    else {
      if ((*param_3 != 0x2e) || (((pbVar9[1] != 0x5c && (pbVar9[1] != 0x2f)) && (pbVar9[1] != 0))))
      {
        while( true ) {
          if (((*param_3 == 0x5c) || (*param_3 == 0x2f)) ||
             ((*param_3 == 0 || (pbVar6 <= (byte *)local_c)))) break;
          bVar3 = *param_3;
          local_c = (byte *)CONCAT22(local_c._2_2_,(byte *)local_c + 1);
          param_3 = (byte *)CONCAT22(param_3._2_2_,(byte *)param_3 + 1);
          *local_c = bVar3;
        }
        if (pbVar6 <= (byte *)local_c) break;
        if (*local_c == 0x5c) {
          DAT_1030_0bfe = 0x16;
          goto LAB_1000_3c31;
        }
        local_c._0_2_ = (byte *)local_c + 1;
        *(byte *)local_c = 0x5c;
        if ((*param_3 == 0x5c) || (*param_3 == 0x2f)) {
          param_3 = (byte *)CONCAT22(param_3._2_2_,(byte *)param_3 + 1);
        }
        goto LAB_1000_3e74;
      }
      pbVar9 = pbVar9 + 1;
    }
    param_3 = (byte *)CONCAT22(uVar10,pbVar9);
    if (*pbVar9 != 0) {
      param_3 = (byte *)CONCAT22(uVar10,pbVar9 + 1);
    }
  } while( true );
LAB_1000_3c2b:
  DAT_1030_0bfe = 0x22;
LAB_1000_3c31:
  if (param_2 == 0 && param_1 == (byte *)0x0) {
    lib_shi_1000_9a04(pbVar5,iVar2);
  }
  return (byte *)0x0;
}



// ==== 1000:401a  lib_crt_1000_401a ====

/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_401a(char *param_1)

{
  char *pcVar1;
  char cVar2;
  int iVar3;
  undefined2 uVar4;
  char local_6;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if ((*(byte *)(*param_1 + 0xa87) & 1) == 0) {
    iVar3 = (int)*param_1;
  }
  else {
    iVar3 = *param_1 + 0x20;
  }
  if (iVar3 != 0x65) {
    do {
      pcVar1 = (char *)param_1 + 1;
      param_1 = (char *)ZEXT24(pcVar1);
    } while ((*(byte *)(*pcVar1 + 0xa87) & 4) != 0);
  }
  local_6 = *(char *)param_1;
  *(char *)param_1 = '.';
  do {
    param_1._0_2_ = (char *)param_1 + 1;
    cVar2 = *(char *)param_1;
    *(char *)param_1 = local_6;
    local_6 = cVar2;
  } while (*(char *)param_1 != '\0');
  return;
}



// ==== 1000:4090  lib_crt_1000_4090 ====

/* [lib] classified: no specific evidence */

undefined2 __cdecl16far lib_crt_1000_4090(char *param_1)

{
  char cVar1;
  char *pcVar2;
  char *pcVar3;
  char *pcVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined4 local_8;
  
  uVar6 = 0x1030;
  while( true ) {
    uVar5 = (undefined2)((ulong)param_1 >> 0x10);
    if ((*param_1 == '\0') || (*param_1 == '.')) break;
    param_1 = (char *)CONCAT22(uVar5,(char *)param_1 + 1);
  }
  if (*param_1 != '\0') {
    do {
      pcVar2 = (char *)param_1;
      param_1._0_2_ = pcVar2 + 1;
      pcVar3 = (char *)param_1;
      if ((*(char *)param_1 == '\0') || (*(char *)param_1 == 'e')) break;
    } while (*(char *)param_1 != 'E');
    param_1 = (char *)CONCAT22(uVar5,pcVar2);
    local_8 = (char *)CONCAT22(uVar5,pcVar3);
    while( true ) {
      if (*(char *)param_1 != '0') break;
      param_1 = (char *)CONCAT22(param_1._2_2_,(char *)param_1 + -1);
    }
    if (*(char *)param_1 == '.') {
      param_1 = (char *)CONCAT22(param_1._2_2_,(char *)param_1 + -1);
    }
    do {
      pcVar4 = local_8;
      local_8 = (char *)CONCAT22(local_8._2_2_,(char *)local_8 + 1);
      cVar1 = *pcVar4;
      param_1 = (char *)CONCAT22(param_1._2_2_,(char *)param_1 + 1);
      *param_1 = cVar1;
      uVar6 = CONCAT11((char)((uint)uVar6 >> 8),cVar1);
    } while (cVar1 != '\0');
  }
  return uVar6;
}



// ==== 1000:4114  lib_fp_1000_4114 ====

/* [lib] classified: x87 instructions */

bool __cdecl16far lib_fp_1000_4114(double *param_1)

{
  return DAT_1030_113e <= *param_1;
}



// ==== 1000:414c  lib_fp_1000_414c ====

/* [lib] classified: x87 instructions */

void __cdecl16far lib_fp_1000_414c(int param_1,float *param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 *puVar1;
  double *pdVar2;
  undefined2 in_DX;
  float *pfVar3;
  undefined2 uVar4;
  
  if (param_1 == 0) {
    pdVar2 = (double *)atof(param_3,param_4);
    *param_2 = (float)*pdVar2;
  }
  else {
    puVar1 = (undefined2 *)atof(param_3,param_4);
    uVar4 = (undefined2)((ulong)param_2 >> 0x10);
    pfVar3 = (float *)param_2;
    *(undefined2 *)param_2 = *puVar1;
    *(undefined2 *)((int)pfVar3 + 2) = puVar1[1];
    *(undefined2 *)(pfVar3 + 1) = puVar1[2];
    *(undefined2 *)((int)pfVar3 + 6) = puVar1[3];
  }
  return;
}



// ==== 1000:41a4  lib_crt_1000_41a4 ====

/* [lib] classified: no specific evidence */

undefined1 * __cdecl16far
lib_crt_1000_41a4(undefined2 *param_1,undefined1 *param_2,undefined2 param_3,int param_4,int param_5
                 )

{
  int *piVar1;
  undefined1 *puVar2;
  undefined2 in_DX;
  undefined2 *puVar3;
  int iVar4;
  undefined2 uVar5;
  undefined4 local_c;
  undefined4 local_8;
  
  if (DAT_1030_0d9e == '\0') {
    uVar5 = (undefined2)((ulong)param_1 >> 0x10);
    puVar3 = (undefined2 *)param_1;
    piVar1 = (int *)lib_crt_1000_6e7c(*param_1,puVar3[1],puVar3[2],puVar3[3]);
    local_8 = (int *)CONCAT22(in_DX,piVar1);
    lib_crt_1000_6648(param_2 + (uint)(0 < param_4) + (uint)(*local_8 == 0x2d),param_3,param_4 + 1,
                      piVar1,in_DX);
  }
  else {
    local_8 = (int *)CONCAT22(DAT_1030_2846,DAT_1030_2844);
    lib_crt_1000_4656(0 < param_4,param_2 + (*DAT_1030_2844 == 0x2d),param_3);
  }
  puVar2 = param_2;
  if (*local_8 == 0x2d) {
    *param_2 = 0x2d;
    puVar2 = param_2 + 1;
  }
  local_c = (char *)CONCAT22(param_3,puVar2);
  if (0 < param_4) {
    *local_c = puVar2[1];
    local_c = (char *)CONCAT22(param_3,puVar2 + 1);
    puVar2[1] = 0x2e;
  }
  puVar2 = (undefined1 *)
           lib_crt_1000_6bc6((undefined1 *)local_c + param_4 + (uint)(DAT_1030_0d9e == '\0'),
                             local_c._2_2_,0xda3,0x1030);
  local_c = (char *)CONCAT22(local_c._2_2_,puVar2);
  if (param_5 != 0) {
    *local_c = 0x45;
  }
  local_c = (char *)CONCAT22(local_c._2_2_,puVar2 + 1);
  uVar5 = (undefined2)((ulong)local_8 >> 0x10);
  if (**(char **)((int *)local_8 + 3) != '0') {
    iVar4 = ((int *)local_8)[1] + -1;
    if (iVar4 < 0) {
      iVar4 = -iVar4;
      *local_c = 0x2d;
    }
    local_c = (char *)CONCAT22(local_c._2_2_,puVar2 + 2);
    if (99 < iVar4) {
      *local_c = *local_c + (char)(iVar4 / 100);
      iVar4 = iVar4 % 100;
    }
    local_c = (char *)CONCAT22(local_c._2_2_,puVar2 + 3);
    if (9 < iVar4) {
      *local_c = *local_c + (char)(iVar4 / 10);
      iVar4 = iVar4 % 10;
    }
    local_c = (char *)CONCAT22(local_c._2_2_,puVar2 + 4);
    *local_c = *local_c + (char)iVar4;
  }
  return param_2;
}



// ==== 1000:433c  lib_crt_1000_433c ====

/* [lib] classified: no specific evidence */

void __cdecl16far
lib_crt_1000_433c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
                 undefined2 param_5,undefined2 param_6)

{
  DAT_1030_0d9e = 1;
  lib_crt_1000_41a4(param_1,param_2,param_3,param_4,param_5,param_6);
  DAT_1030_0d9e = 0;
  return;
}



// ==== 1000:4370  lib_crt_1000_4370 ====

/* [lib] classified: no specific evidence */

undefined1 * __cdecl16far
lib_crt_1000_4370(undefined2 *param_1,undefined1 *param_2,undefined2 param_3,int param_4)

{
  int iVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined2 in_DX;
  undefined2 *puVar4;
  int *piVar5;
  undefined2 uVar6;
  undefined4 local_c;
  undefined4 local_8;
  
  iVar3 = DAT_1030_0da0;
  if (DAT_1030_0d9e == '\0') {
    uVar6 = (undefined2)((ulong)param_1 >> 0x10);
    puVar4 = (undefined2 *)param_1;
    piVar5 = (int *)lib_crt_1000_6e7c(*param_1,puVar4[1],puVar4[2],puVar4[3]);
    local_8 = (int *)CONCAT22(in_DX,piVar5);
    lib_crt_1000_6648(param_2 + (*local_8 == 0x2d),param_3,piVar5[1] + param_4,piVar5,in_DX);
  }
  else {
    local_8 = (int *)CONCAT22(DAT_1030_2846,DAT_1030_2844);
    iVar1 = *DAT_1030_2844;
    if (param_4 == DAT_1030_0da0) {
      param_2[DAT_1030_0da0 + (uint)(iVar1 == 0x2d)] = 0x30;
      param_2[iVar3 + (uint)(iVar1 == 0x2d) + 1] = 0;
    }
  }
  puVar2 = param_2;
  if (*local_8 == 0x2d) {
    *param_2 = 0x2d;
    puVar2 = param_2 + 1;
  }
  local_c = (undefined1 *)CONCAT22(param_3,puVar2);
  uVar6 = (undefined2)((ulong)local_8 >> 0x10);
  piVar5 = (int *)local_8;
  if (piVar5[1] < 1) {
    lib_crt_1000_4656(1,puVar2,param_3);
    puVar2 = puVar2 + 1;
    *local_c = 0x30;
  }
  else {
    puVar2 = puVar2 + piVar5[1];
  }
  local_c = (undefined1 *)CONCAT22(param_3,puVar2);
  if (0 < param_4) {
    lib_crt_1000_4656(1,puVar2,param_3);
    *local_c = 0x2e;
    if (piVar5[1] < 0) {
      if (DAT_1030_0d9e == '\0') {
        iVar3 = -piVar5[1];
        if (-param_4 != piVar5[1] && param_4 <= iVar3) {
          iVar3 = param_4;
        }
      }
      else {
        iVar3 = -piVar5[1];
      }
      lib_crt_1000_4656(iVar3,puVar2 + 1,param_3);
      lib_crt_1000_6c02(puVar2 + 1,param_3,0x30,iVar3);
    }
  }
  return param_2;
}



// ==== 1000:44d6  lib_crt_1000_44d6 ====

/* [lib] classified: no specific evidence */

void __cdecl16far
lib_crt_1000_44d6(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
                 undefined2 param_5)

{
  DAT_1030_0d9e = 1;
  lib_crt_1000_4370(param_1,param_2,param_3,param_4,param_5);
  DAT_1030_0d9e = 0;
  return;
}



// ==== 1000:4508  lib_crt_1000_4508 ====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* [lib] classified: no specific evidence */

void __cdecl16far
lib_crt_1000_4508(undefined2 *param_1,int param_2,undefined2 param_3,int param_4,undefined2 param_5)

{
  char *pcVar1;
  int *piVar2;
  char *pcVar3;
  int iVar4;
  undefined2 in_DX;
  undefined2 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined4 local_8;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  puVar5 = (undefined2 *)param_1;
  piVar2 = (int *)lib_crt_1000_6e7c(*param_1,puVar5[1],puVar5[2],puVar5[3]);
  _DAT_1030_2844 = (int *)CONCAT22(in_DX,piVar2);
  DAT_1030_0da0 = piVar2[1] + -1;
  pcVar3 = (char *)((uint)(*_DAT_1030_2844 == 0x2d) + param_2);
  local_8 = (char *)CONCAT22(param_3,pcVar3);
  lib_crt_1000_6648(pcVar3,param_3,param_4,piVar2,in_DX);
  iVar4 = ((int *)_DAT_1030_2844)[1] + -1;
  DAT_1030_0da2 = DAT_1030_0da0 < iVar4;
  DAT_1030_0da0 = iVar4;
  if ((iVar4 < -4) || (param_4 <= iVar4)) {
    lib_crt_1000_433c(puVar5,uVar6,param_2,param_3,param_4,param_5);
  }
  else {
    if ((bool)DAT_1030_0da2) {
      do {
        pcVar1 = local_8;
        uVar7 = (undefined2)((ulong)local_8 >> 0x10);
        pcVar3 = (char *)local_8;
        local_8 = (char *)CONCAT22(uVar7,(char *)local_8 + 1);
      } while (*pcVar1 != '\0');
      pcVar3[-1] = '\0';
    }
    lib_crt_1000_44d6(puVar5,uVar6,param_2,param_3,param_4);
  }
  return;
}



// ==== 1000:45e8  lib_crt_1000_45e8 ====

/* [lib] classified: no specific evidence */

void __cdecl16far
lib_crt_1000_45e8(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
                 int param_5,undefined2 param_6,undefined2 param_7)

{
  int unaff_BP;
  
  if ((param_5 == 0x65) || (param_5 == 0x45)) {
    lib_crt_1000_41a4(param_1,param_2,param_3,param_4,param_6,param_7);
  }
  else if (param_5 == 0x66) {
    lib_crt_1000_4370(param_1,param_2,param_3,param_4,param_6);
  }
  else {
    lib_crt_1000_4508(param_1,param_2,param_3,param_4,param_6,param_7,0x1030,unaff_BP + 1);
  }
  return;
}



// ==== 1000:4656  lib_crt_1000_4656 ====

/* [lib] classified: no specific evidence */

void lib_crt_1000_4656(int param_1,int param_2,undefined2 param_3)

{
  int iVar1;
  
  if (param_1 != 0) {
    iVar1 = lib_crt_1000_6bac(param_2,param_3);
    lib_crt_1000_6c4a(param_2 + param_1,param_3,param_2,param_3,iVar1 + 1);
  }
  return;
}



// ==== 1000:468a  lib_fp_1000_468a ====

/* [lib] classified: x87 instructions */

void lib_fp_1000_468a(void)

{
  longdouble in_ST0;
  longdouble in_ST1;
  
  if (DAT_1030_0e98 == '\0') {
    DAT_1030_0db0 = (double)in_ST1;
    DAT_1030_0db8 = (double)in_ST0;
  }
  lib_fp_1000_6d56();
  DAT_1030_0de0 = 1;
  crt_math_exit();
  return;
}



// ==== 1000:46ba  lib_fp_1000_46ba ====

/* [lib] classified: x87 instructions */

void lib_fp_1000_46ba(void)

{
  longdouble in_ST0;
  
  if (DAT_1030_0e98 == '\0') {
    DAT_1030_0db0 = (double)in_ST0;
  }
  lib_fp_1000_6d14();
  DAT_1030_0de0 = 1;
  crt_math_exit();
  return;
}



// ==== 1000:46e6  crt_math_2arg_entry ====
// decompilation failed: Low-level Error: Bad instruction count exceeded:
    ...
    No pcode could be generated at address: r0x1000ff00

// ==== 1000:4700  FUN_1000_4700 ====
// decompilation failed: Low-level Error: Bad instruction count exceeded:
    ...
    No pcode could be generated at address: r0x1000ff00

// ==== 1000:4719  crt_math_exit ====
// decompilation failed: Low-level Error: Bad instruction count exceeded:
    ...
    No pcode could be generated at address: r0x1000ff00

// ==== 1000:4842  lib_crt_1000_4842 ====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* [lib] classified: no specific evidence */

undefined1 * __cdecl16far lib_crt_1000_4842(int param_1,undefined2 param_2)

{
  uint uVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  int local_8 [2];
  undefined2 local_4;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  local_4 = 0x1030;
  uVar1 = lib_fp_1000_6e14(0,param_1,param_2,local_8,unaff_SS,0x2850,0x1030);
  DAT_1030_284a = local_8[0] - param_1;
  DAT_1030_2849 = 0;
  if ((uVar1 & 4) != 0) {
    DAT_1030_2849 = 2;
  }
  if ((uVar1 & 1) != 0) {
    DAT_1030_2849 = DAT_1030_2849 | 1;
  }
  DAT_1030_2848 = (uVar1 & 2) != 0;
  return (undefined1 *)&DAT_1030_2848;
}



// ==== 1000:48a6  FUN_1000_48a6 ====

undefined2 __cdecl16far FUN_1000_48a6(void)

{
  uint in_AX;
  undefined2 unaff_ES;
  
  lib_crt_1000_6194((in_AX & 0xff) - 0x1c);
  _amsg_exit();
  return unaff_ES;
}



// ==== 1000:48ca  streambuf_ctor ====

/* [crt]  */

undefined2 * __stdcall16far streambuf_ctor(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0x1a58;
  puVar1[1] = 0x1020;
  puVar1[2] = 0;
  puVar1[3] = 0;
  puVar1[4] = 0xffff;
  puVar1[6] = 0;
  puVar1[5] = 0;
  puVar1[8] = 0;
  puVar1[7] = 0;
  puVar1[10] = 0;
  puVar1[9] = 0;
  puVar1[0xc] = 0;
  puVar1[0xb] = 0;
  puVar1[0xe] = 0;
  puVar1[0xd] = 0;
  puVar1[0x10] = 0;
  puVar1[0xf] = 0;
  puVar1[0x12] = 0;
  puVar1[0x11] = 0;
  puVar1[0x14] = 0;
  puVar1[0x13] = 0;
  return param_1;
}



// ==== 1000:4934  lib_ios_1000_4934 ====

/* [lib] classified: iostream vtables/calls */

undefined2 * __stdcall16far
lib_ios_1000_4934(undefined2 *param_1,int param_2,int param_3,int param_4)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0x1a58;
  puVar1[1] = 0x1020;
  puVar1[2] = 0;
  puVar1[3] = 0;
  puVar1[4] = 0xffff;
  puVar1[5] = param_3;
  puVar1[6] = param_4;
  puVar1[7] = param_3 + param_2;
  puVar1[8] = param_4;
  puVar1[10] = 0;
  puVar1[9] = 0;
  puVar1[0xc] = 0;
  puVar1[0xb] = 0;
  puVar1[0xe] = 0;
  puVar1[0xd] = 0;
  puVar1[0x10] = 0;
  puVar1[0xf] = 0;
  puVar1[0x12] = 0;
  puVar1[0x11] = 0;
  puVar1[0x14] = 0;
  puVar1[0x13] = 0;
  if ((param_4 == 0 && param_3 == 0) || (param_2 == 0)) {
    puVar1[3] = 1;
    puVar1[6] = 0;
    puVar1[5] = 0;
    puVar1[8] = 0;
    puVar1[7] = 0;
    return param_1;
  }
  return param_1;
}



// ==== 1000:49dc  lib_ios_1000_49dc ====

/* [lib] classified: iostream vtables/calls */

void __stdcall16far lib_ios_1000_49dc(undefined2 *param_1)

{
  int iVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined2 *)param_1;
  *param_1 = 0x1a58;
  puVar3[1] = 0x1020;
  lib_crt_1000_4bd8(puVar3,uVar4);
  if (puVar3[2] != 0) {
    iVar1 = puVar3[5];
    iVar2 = puVar3[6];
    if (iVar2 != 0 || iVar1 != 0) {
      operator_delete(iVar1,iVar2,iVar1,iVar2,iVar1,iVar2,iVar1,iVar2);
    }
  }
  return;
}



// ==== 1000:4a2e  lib_crt_1000_4a2e ====

/* [lib] classified: no specific evidence */

undefined4 __stdcall16far lib_crt_1000_4a2e(undefined4 param_1,int param_2,int param_3,int param_4)

{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 0xc) == 0 && *(int *)(iVar1 + 10) == 0) {
    if ((param_4 == 0 && param_3 == 0) || (param_2 == 0)) {
      *(undefined2 *)(iVar1 + 6) = 1;
    }
    else {
      *(int *)(iVar1 + 10) = param_3;
      *(int *)(iVar1 + 0xc) = param_4;
      *(int *)(iVar1 + 0xe) = param_3 + param_2;
      *(int *)(iVar1 + 0x10) = param_4;
      *(undefined2 *)(iVar1 + 6) = 0;
    }
  }
  else {
    iVar1 = 0;
    uVar2 = 0;
  }
  return CONCAT22(uVar2,iVar1);
}



// ==== 1000:4a96  lib_crt_1000_4a96 ====

/* [lib] classified: no specific evidence */

int __stdcall16far lib_crt_1000_4a96(undefined4 *param_1,int param_2,undefined1 *param_3)

{
  undefined1 uVar1;
  undefined1 *puVar2;
  undefined2 *puVar3;
  int iVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  int local_4;
  
  local_4 = 0;
  do {
    if (param_2 == 0) {
      return local_4;
    }
    uVar6 = (undefined2)((ulong)param_1 >> 0x10);
    puVar5 = (undefined4 *)param_1;
    if ((*(int *)((int)puVar5 + 6) == 0) &&
       (*(uint *)((int)puVar5 + 0x16) < *(uint *)((int)puVar5 + 0x1a))) {
      uVar1 = *param_3;
      puVar2 = (undefined1 *)*(undefined2 *)((int)puVar5 + 0x16);
      *(int *)((int)puVar5 + 0x16) = *(int *)((int)puVar5 + 0x16) + 1;
      *puVar2 = uVar1;
    }
    else {
      puVar3 = (undefined2 *)((int)*param_1 + 0x1c);
      iVar4 = (*(code *)*puVar3)();
      if (iVar4 == -1) {
        return local_4;
      }
    }
    param_3 = (undefined1 *)CONCAT22(param_3._2_2_,(undefined1 *)param_3 + 1);
    local_4 = local_4 + 1;
    param_2 = param_2 + -1;
  } while( true );
}



// ==== 1000:4b10  lib_crt_1000_4b10 ====

/* [lib] classified: no specific evidence */

int __stdcall16far lib_crt_1000_4b10(undefined4 *param_1,int param_2,undefined1 *param_3)

{
  undefined2 *puVar1;
  undefined1 *puVar2;
  undefined2 uVar3;
  int iVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  undefined2 unaff_CS;
  int local_6;
  
  local_6 = 0;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  puVar5 = (undefined4 *)param_1;
  if (*(int *)((int)puVar5 + 6) == 0) {
    while ((param_2 != 0 &&
           (puVar1 = (undefined2 *)((int)*param_1 + 0x20),
           iVar4 = (*(code *)*puVar1)(unaff_CS,puVar5,uVar6), iVar4 != -1))) {
      if (*(int *)((int)puVar5 + 0x26) - *(int *)((int)puVar5 + 0x22) < param_2) {
        iVar4 = *(int *)((int)puVar5 + 0x26) - *(int *)((int)puVar5 + 0x22);
      }
      else {
        iVar4 = param_2;
      }
      if (0 < iVar4) {
        unaff_CS = 0x1000;
        lib_crt_1000_69b4((undefined1 *)param_3,param_3._2_2_,*(undefined2 *)((int)puVar5 + 0x22),
                          *(undefined2 *)(puVar5 + 9),iVar4);
        param_3 = (undefined1 *)CONCAT22(param_3._2_2_,(undefined1 *)param_3 + iVar4);
        local_6 = local_6 + iVar4;
        *(int *)((int)puVar5 + 0x22) = *(int *)((int)puVar5 + 0x22) + iVar4;
        param_2 = param_2 - iVar4;
      }
    }
  }
  else {
    if (*(int *)(puVar5 + 2) != -1) goto LAB_1000_4b40;
    while( true ) {
      puVar1 = (undefined2 *)((int)*param_1 + 0x20);
      uVar3 = (*(code *)*puVar1)();
      *(undefined2 *)(puVar5 + 2) = uVar3;
LAB_1000_4b40:
      puVar2 = param_3;
      if ((param_2 == 0) || (*(int *)(puVar5 + 2) == -1)) break;
      param_3 = (undefined1 *)CONCAT22(param_3._2_2_,(undefined1 *)param_3 + 1);
      *puVar2 = *(undefined1 *)(puVar5 + 2);
      local_6 = local_6 + 1;
      param_2 = param_2 + -1;
    }
  }
  return local_6;
}



// ==== 1000:4bd8  lib_crt_1000_4bd8 ====

/* [lib] classified: no specific evidence */

undefined2 __stdcall16far lib_crt_1000_4bd8(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(uint *)(iVar1 + 0x22) < *(uint *)(iVar1 + 0x26)) ||
     (*(uint *)(iVar1 + 0x12) < *(uint *)(iVar1 + 0x16))) {
    uVar2 = 0xffff;
  }
  else {
    uVar2 = 0;
  }
  return uVar2;
}



// ==== 1000:4c14  lib_crt_1000_4c14 ====

/* [lib] classified: no specific evidence */

undefined2 __stdcall16far lib_crt_1000_4c14(undefined4 *param_1)

{
  undefined2 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  if ((*(int *)((int)puVar3 + 6) != 0) ||
     (*(int *)(puVar3 + 3) != 0 || *(int *)((int)puVar3 + 10) != 0)) {
    return 0;
  }
  puVar1 = (undefined2 *)((int)*param_1 + 0x28);
  iVar2 = (*(code *)*puVar1)();
  if (iVar2 == -1) {
    return 0xffff;
  }
  return 1;
}



// ==== 1000:4c5c  lib_ios_1000_4c5c ====

/* [lib] classified: iostream vtables/calls */

undefined2 __stdcall16far lib_ios_1000_4c5c(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  undefined2 uVar2;
  int in_DX;
  
  iVar1 = operator_new(0x200);
  if (in_DX == 0 && iVar1 == 0) {
    uVar2 = 0xffff;
  }
  else {
    streambuf_setb(param_1,param_2,1,CONCAT11((char)((uint)iVar1 >> 8) + '\x02',(char)iVar1),in_DX,
                   iVar1,in_DX);
    uVar2 = 1;
  }
  return uVar2;
}



// ==== 1000:4c9e  streambuf_setb ====

/* [crt] streambuf::setb(base */

void __stdcall16far
streambuf_setb(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
              undefined2 param_5,undefined2 param_6)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if (*(int *)(iVar3 + 4) != 0) {
    iVar1 = *(int *)(iVar3 + 10);
    iVar2 = *(int *)(iVar3 + 0xc);
    if (iVar2 != 0 || iVar1 != 0) {
      operator_delete(iVar1,iVar2,iVar1,iVar2,iVar1,iVar2,iVar1,iVar2);
    }
  }
  *(undefined2 *)(iVar3 + 10) = param_5;
  *(undefined2 *)(iVar3 + 0xc) = param_6;
  *(undefined2 *)(iVar3 + 4) = param_2;
  *(undefined2 *)(iVar3 + 0xe) = param_3;
  *(undefined2 *)(iVar3 + 0x10) = param_4;
  return;
}



// ==== 1000:4d0a  lib_crt_1000_4d0a ====

/* [lib] classified: no specific evidence */

void __stdcall16far lib_crt_1000_4d0a(undefined4 *param_1)

{
  undefined2 *puVar1;
  
  puVar1 = (undefined2 *)((int)*param_1 + 0xc);
  (*(code *)*puVar1)();
  return;
}



// ==== 1000:4d2c  lib_crt_1000_4d2c ====

/* [lib] classified: no specific evidence */

int __stdcall16far lib_crt_1000_4d2c(undefined4 *param_1,int param_2)

{
  undefined2 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  bool bVar5;
  undefined4 uVar6;
  undefined4 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  bVar5 = *(uint *)((int)puVar3 + 0x1e) < *(uint *)((int)puVar3 + 0x22);
  if (bVar5) {
    if (bVar5) {
      *(int *)((int)puVar3 + 0x22) = *(int *)((int)puVar3 + 0x22) + -1;
      *(char *)*(undefined4 *)((int)puVar3 + 0x22) = (char)param_2;
      iVar2 = (int)(char)param_2;
    }
    else {
      puVar1 = (undefined2 *)((int)*param_1 + 0x24);
      iVar2 = (*(code *)*puVar1)();
    }
  }
  else {
    uVar12 = 0xffff;
    uVar11 = 0xffff;
    uVar10 = 1;
    uVar9 = 1;
    puVar1 = (undefined2 *)((int)*param_1 + 0xc);
    puVar7 = puVar3;
    uVar8 = uVar4;
    uVar6 = (*(code *)*puVar1)();
    if (((int)uVar6 != -1) || (iVar2 = -1, (int)((ulong)uVar6 >> 0x10) != -1)) {
      if ((*(int *)((int)puVar3 + 6) == 0) &&
         (*(int *)(puVar3 + 10) != 0 || *(int *)((int)puVar3 + 0x26) != 0)) {
        _fmemmove(*(int *)((int)puVar3 + 0x22) + 1,*(undefined2 *)(puVar3 + 9),
                  *(int *)((int)puVar3 + 0x22),*(undefined2 *)(puVar3 + 9),
                  (*(int *)((int)puVar3 + 0x26) - *(int *)((int)puVar3 + 0x22)) + -1,puVar7,uVar8,
                  uVar9,uVar10,uVar11,uVar12);
        *(char *)*(undefined4 *)((int)puVar3 + 0x22) = (char)param_2;
      }
      iVar2 = param_2;
    }
  }
  return iVar2;
}



// ==== 1000:4de2  lib_crt_1000_4de2 ====

/* [lib] classified: no specific evidence */

uint __stdcall16far lib_crt_1000_4de2(undefined4 *param_1)

{
  undefined2 *puVar1;
  uint uVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  if (*(int *)((int)puVar3 + 6) == 0) {
    if ((*(int *)(puVar3 + 10) == 0 && *(int *)((int)puVar3 + 0x26) == 0) ||
       (*(uint *)((int)puVar3 + 0x26) <= *(uint *)((int)puVar3 + 0x22))) {
      puVar1 = (undefined2 *)((int)*param_1 + 0x20);
      (*(code *)*puVar1)();
    }
    *(int *)((int)puVar3 + 0x22) = *(int *)((int)puVar3 + 0x22) + 1;
    if (*(uint *)((int)puVar3 + 0x22) < *(uint *)((int)puVar3 + 0x26)) {
      uVar2 = (uint)*(byte *)*(undefined4 *)((int)puVar3 + 0x22);
    }
    else {
      puVar1 = (undefined2 *)((int)*param_1 + 0x20);
      uVar2 = (*(code *)*puVar1)();
    }
  }
  else {
    if (*(int *)(puVar3 + 2) == -1) {
      puVar1 = (undefined2 *)((int)*param_1 + 0x20);
      (*(code *)*puVar1)();
    }
    puVar1 = (undefined2 *)((int)*param_1 + 0x20);
    uVar2 = (*(code *)*puVar1)();
    *(uint *)(puVar3 + 2) = uVar2;
  }
  return uVar2;
}



// ==== 1000:4e74  lib_crt_1000_4e74 ====

/* [lib] classified: no specific evidence */

uint __stdcall16far lib_crt_1000_4e74(undefined4 *param_1)

{
  undefined2 *puVar1;
  uint uVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  if (*(int *)((int)puVar3 + 6) == 0) {
    if (*(uint *)((int)puVar3 + 0x22) < *(uint *)((int)puVar3 + 0x26)) {
      uVar2 = (uint)*(byte *)*(undefined4 *)((int)puVar3 + 0x22);
    }
    else {
      puVar1 = (undefined2 *)((int)*param_1 + 0x20);
      uVar2 = (*(code *)*puVar1)();
    }
    *(int *)((int)puVar3 + 0x22) = *(int *)((int)puVar3 + 0x22) + 1;
  }
  else if (*(int *)(puVar3 + 2) == -1) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x20);
    uVar2 = (*(code *)*puVar1)();
  }
  else {
    uVar2 = *(uint *)(puVar3 + 2);
    *(undefined2 *)(puVar3 + 2) = 0xffff;
  }
  return uVar2;
}



// ==== 1000:4ece  lib_crt_1000_4ece ====

/* [lib] classified: no specific evidence */

void __stdcall16far lib_crt_1000_4ece(undefined4 *param_1)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined4 *)param_1;
  if (*(int *)((int)puVar2 + 6) == 0) {
    if (*(uint *)((int)puVar2 + 0x26) <= *(uint *)((int)puVar2 + 0x22)) {
      puVar1 = (undefined2 *)((int)*param_1 + 0x20);
      (*(code *)*puVar1)();
    }
    if (*(uint *)((int)puVar2 + 0x22) < *(uint *)((int)puVar2 + 0x26)) {
      *(int *)((int)puVar2 + 0x22) = *(int *)((int)puVar2 + 0x22) + 1;
    }
  }
  else if (*(int *)(puVar2 + 2) == -1) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x20);
    (*(code *)*puVar1)();
  }
  else {
    *(undefined2 *)(puVar2 + 2) = 0xffff;
  }
  return;
}



// ==== 1000:4f22  lib_crt_1000_4f22 ====

/* [lib] classified: no specific evidence */

undefined2 __stdcall16far lib_crt_1000_4f22(undefined4 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  if (*(int *)((int)puVar3 + 6) == 0) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x20);
    uVar4 = (*(code *)*puVar1)();
  }
  else {
    if (*(int *)(puVar3 + 2) == -1) {
      puVar1 = (undefined2 *)((int)*param_1 + 0x20);
      uVar2 = (*(code *)*puVar1)();
      *(undefined2 *)(puVar3 + 2) = uVar2;
    }
    uVar4 = *(undefined2 *)(puVar3 + 2);
  }
  return uVar4;
}



// ==== 1000:4f5c  lib_ios_1000_4f5c ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far lib_ios_1000_4f5c(undefined4 *param_1,int param_2)

{
  byte *pbVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  
  puVar3 = (undefined4 *)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1a88;
    *(undefined2 *)((int)puVar3 + 2) = 0x1020;
    ios_ctor(puVar3 + 2,uVar4);
  }
  iVar2 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar2 + (int)puVar3) = 0x1a84;
  *(undefined2 *)((int)puVar3 + iVar2 + 2) = 0x1020;
  pbVar1 = (byte *)((int)puVar3 + iVar2 + 0x18);
  *pbVar1 = *pbVar1 | 1;
  *(undefined2 *)((int)puVar3 + 6) = 0;
  *(undefined2 *)(puVar3 + 1) = 0;
  return param_1;
}



// ==== 1000:4fb6  istream_ctor ====

/* [crt] istream::istream(streambuf*) (vtables 1a88/1a84) */

undefined4 * __stdcall16far
istream_ctor(undefined4 *param_1,int param_2,undefined2 param_3,undefined2 param_4)

{
  byte *pbVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  
  puVar3 = (undefined4 *)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1a88;
    *(undefined2 *)((int)puVar3 + 2) = 0x1020;
    ios_ctor(puVar3 + 2,uVar4);
  }
  iVar2 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar2 + (int)puVar3) = 0x1a84;
  *(undefined2 *)((int)puVar3 + iVar2 + 2) = 0x1020;
  ios_init(iVar2 + (int)puVar3,uVar4,param_3,param_4);
  pbVar1 = (byte *)(iVar2 + (int)puVar3 + 0x18);
  *pbVar1 = *pbVar1 | 1;
  *(undefined2 *)((int)puVar3 + 6) = 0;
  *(undefined2 *)(puVar3 + 1) = 0;
  return param_1;
}



// ==== 1000:502c  lib_ios_1000_502c ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far lib_ios_1000_502c(undefined4 *param_1,int param_2,undefined4 *param_3)

{
  byte *pbVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  puVar3 = (undefined4 *)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1a88;
    *(undefined2 *)((int)puVar3 + 2) = 0x1020;
    ios_ctor(puVar3 + 2,uVar4);
  }
  iVar2 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar2 + (int)puVar3) = 0x1a84;
  *(undefined2 *)((int)puVar3 + iVar2 + 2) = 0x1020;
  iVar2 = *(int *)((int)*param_3 + 2);
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  ios_init(*(int *)((int)*param_1 + 2) + (int)puVar3,uVar4,
           *(undefined2 *)((int)(undefined4 *)param_3 + iVar2 + 4),
           *(undefined2 *)((int)(undefined4 *)param_3 + iVar2 + 6));
  pbVar1 = (byte *)((int)puVar3 + *(int *)((int)*param_1 + 2) + 0x18);
  *pbVar1 = *pbVar1 | 1;
  *(undefined2 *)((int)puVar3 + 6) = 0;
  *(undefined2 *)(puVar3 + 1) = 0;
  return param_1;
}



// ==== 1000:50c0  istream_dtor ====

/* [crt]  */

void __stdcall16far istream_dtor(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar1 = *(int *)((int)*(undefined4 *)(iVar2 + -8) + 2);
  *(undefined2 *)(iVar2 + iVar1 + -8) = 0x1a84;
  *(undefined2 *)(iVar2 + iVar1 + -6) = 0x1020;
  return;
}



// ==== 1000:50e6  lib_ios_1000_50e6 ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far
lib_ios_1000_50e6(undefined4 *param_1,undefined2 param_2,undefined2 param_3)

{
  byte *pbVar1;
  undefined4 *puVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined4 uVar5;
  undefined1 local_36 [34];
  undefined4 *local_14;
  int local_12;
  undefined4 *local_c;
  int local_a;
  undefined4 *local_8;
  int local_6;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined4 *)param_1;
  if (*(int *)((int)puVar2 + *(int *)((int)*param_1 + 2) + 0x12) != 0) {
    iVar3 = *(int *)((int)*param_1 + 2);
    local_8 = (undefined4 *)*(int *)((int)puVar2 + iVar3 + 4);
    local_6 = *(int *)((int)puVar2 + iVar3 + 6);
    local_c = local_8;
    local_a = local_6;
    if (local_6 != 0 || local_8 != (undefined4 *)0x0) {
      iVar3 = *(int *)((int)*param_1 + 2);
      local_14 = (undefined4 *)*(int *)((int)puVar2 + iVar3 + 4);
      local_12 = *(int *)((int)puVar2 + iVar3 + 6);
      local_c = local_14;
      local_a = local_12;
      if (local_12 != 0 || local_14 != (undefined4 *)0x0) {
        (*(code *)*(undefined2 *)(undefined2 *)*local_14)();
      }
    }
  }
  iVar3 = *(int *)((int)*param_1 + 2) + (int)puVar2;
  *(undefined2 *)(iVar3 + 6) = 0;
  *(undefined2 *)(iVar3 + 4) = 0;
  uVar5 = ios_ctor(local_36,unaff_SS);
  ios_assign(iVar3,uVar4,uVar5);
  ios_dtor(local_36,unaff_SS);
  *(undefined2 *)(iVar3 + 0x12) = 0;
  iVar3 = *(int *)((int)*param_1 + 2) + (int)puVar2;
  ios_init(iVar3,uVar4,param_2,param_3);
  pbVar1 = (byte *)(iVar3 + 0x18);
  *pbVar1 = *pbVar1 | 1;
  *(undefined2 *)((int)puVar2 + 6) = 0;
  return param_1;
}



// ==== 1000:51d6  istream_ipfx ====

/* [crt] istream::ipfx (skip whitespace) */

undefined2 __stdcall16far istream_ipfx(undefined4 *param_1,int param_2)

{
  byte *pbVar1;
  undefined4 uVar2;
  bool bVar3;
  undefined4 *puVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  int local_c;
  
  puVar4 = (undefined4 *)param_1;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)((int)puVar4 + 6) = 0;
  }
  iVar5 = *(int *)((int)*param_1 + 2);
  if (*(int *)((int)puVar4 + iVar5 + 8) != 0) {
    pbVar1 = (byte *)((int)puVar4 + iVar5 + 8);
    *pbVar1 = *pbVar1 | 2;
    return 0;
  }
  iVar5 = *(int *)((int)*param_1 + 2);
  if (*(int *)((int)puVar4 + iVar5 + 0x16) == 0 && *(int *)((int)puVar4 + iVar5 + 0x14) == 0)
  goto LAB_1000_52ad;
  if (param_2 == 0) {
LAB_1000_5280:
    bVar3 = true;
  }
  else {
    uVar2 = *(undefined4 *)((int)puVar4 + *(int *)((int)*param_1 + 2) + 4);
    uVar7 = (undefined2)((ulong)uVar2 >> 0x10);
    iVar5 = (int)uVar2;
    if (*(uint *)(iVar5 + 0x22) < *(uint *)(iVar5 + 0x26)) {
      uVar2 = *(undefined4 *)((int)puVar4 + *(int *)((int)*param_1 + 2) + 4);
      uVar7 = (undefined2)((ulong)uVar2 >> 0x10);
      iVar5 = (int)uVar2;
      local_c = *(int *)(iVar5 + 0x26) - *(int *)(iVar5 + 0x22);
    }
    else {
      local_c = 0;
    }
    if (local_c < param_2) goto LAB_1000_5280;
    bVar3 = false;
  }
  if (bVar3) {
    iVar5 = *(int *)((int)*param_1 + 2);
    lib_crt_1000_57b4(*(undefined2 *)((int)puVar4 + iVar5 + 0x14),
                      *(undefined2 *)((int)puVar4 + iVar5 + 0x16));
  }
LAB_1000_52ad:
  if (((param_2 == 0) &&
      (iVar5 = *(int *)((int)*param_1 + 2), (*(byte *)((int)puVar4 + iVar5 + 0x18) & 1) != 0)) &&
     (lib_crt_1000_5538(puVar4,uVar6), *(int *)((int)puVar4 + iVar5 + 8) != 0)) {
    pbVar1 = (byte *)((int)puVar4 + iVar5 + 8);
    *pbVar1 = *pbVar1 | 2;
    return 0;
  }
  return 1;
}



// ==== 1000:5306  lib_ios_1000_5306 ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far lib_ios_1000_5306(undefined4 *param_1,undefined4 param_2)

{
  byte *pbVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  uint local_6;
  undefined1 local_4;
  
  iVar3 = istream_ipfx((undefined4 *)param_1,param_1._2_2_,0);
  if (iVar3 != 0) {
    iVar3 = *(int *)((int)*param_1 + 2);
    iVar2 = *(int *)((int)(undefined4 *)param_1 + iVar3 + 0x1e);
    *(undefined2 *)((int)(undefined4 *)param_1 + iVar3 + 0x1e) = 0;
    if (param_2._2_2_ == 0 && (int)param_2 == 0) {
      pbVar1 = (byte *)((int)(undefined4 *)param_1 + iVar3 + 8);
      *pbVar1 = *pbVar1 | 2;
    }
    else {
      for (local_6 = 0; local_6 < iVar2 - 1U; local_6 = local_6 + 1) {
        iVar3 = *(int *)((int)*param_1 + 2);
        iVar4 = lib_crt_1000_4f22(*(undefined2 *)((int)(undefined4 *)param_1 + iVar3 + 4),
                                  *(undefined2 *)((int)(undefined4 *)param_1 + iVar3 + 6));
        if (iVar4 == -1) {
          pbVar1 = (byte *)((int)(undefined4 *)param_1 + iVar3 + 8);
          *pbVar1 = *pbVar1 | 1;
          if (local_6 == 0) {
            pbVar1 = (byte *)((int)(undefined4 *)param_1 + iVar3 + 8);
            *pbVar1 = *pbVar1 | 6;
          }
          break;
        }
        if ((*(byte *)(iVar4 + 0xa87) & 8) != 0) break;
        local_4 = (undefined1)iVar4;
        *(undefined1 *)((int)param_2 + local_6) = local_4;
        iVar3 = *(int *)((int)*param_1 + 2);
        lib_crt_1000_4ece(*(undefined2 *)((int)(undefined4 *)param_1 + iVar3 + 4),
                          *(undefined2 *)((int)(undefined4 *)param_1 + iVar3 + 6));
      }
      if (local_6 == 0) {
        pbVar1 = (byte *)((int)(undefined4 *)param_1 + *(int *)((int)*param_1 + 2) + 8);
        *pbVar1 = *pbVar1 | 2;
      }
      else {
        *(undefined1 *)((int)param_2 + local_6) = 0;
      }
    }
  }
  return param_1;
}



// ==== 1000:5400  lib_ios_1000_5400 ====

/* [lib] classified: iostream vtables/calls */

undefined2 __stdcall16far lib_ios_1000_5400(undefined4 *param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  iVar1 = istream_ipfx((undefined4 *)param_1,param_1._2_2_,1);
  if (iVar1 == 0) {
    uVar2 = 0xffff;
  }
  else {
    iVar1 = *(int *)((int)*param_1 + 2);
    uVar2 = lib_crt_1000_4f22(*(undefined2 *)((int)(undefined4 *)param_1 + iVar1 + 4),
                              *(undefined2 *)((int)(undefined4 *)param_1 + iVar1 + 6));
  }
  return uVar2;
}



// ==== 1000:543e  lib_crt_1000_543e ====

/* [lib] classified: no specific evidence */

undefined4 * __stdcall16far lib_crt_1000_543e(undefined4 *param_1,undefined1 param_2)

{
  int *piVar1;
  byte *pbVar2;
  undefined2 *puVar3;
  undefined4 uVar4;
  int iVar5;
  undefined4 *puVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined4 *)param_1;
  if (*(int *)((int)puVar6 + *(int *)((int)*param_1 + 2) + 8) == 0) {
    iVar5 = *(int *)((int)*param_1 + 2);
    uVar4 = *(undefined4 *)((int)puVar6 + iVar5 + 4);
    uVar9 = (undefined2)((ulong)uVar4 >> 0x10);
    iVar7 = (int)uVar4;
    if (*(uint *)(iVar7 + 0x1e) < *(uint *)(iVar7 + 0x22)) {
      iVar5 = *(int *)((int)*param_1 + 2);
      uVar4 = *(undefined4 *)((int)puVar6 + iVar5 + 4);
      piVar1 = (int *)((int)uVar4 + 0x22);
      *piVar1 = *piVar1 + -1;
      uVar4 = *(undefined4 *)((int)puVar6 + iVar5 + 4);
      *(undefined1 *)*(undefined4 *)((int)uVar4 + 0x22) = param_2;
      uVar4 = *(undefined4 *)((int)puVar6 + iVar5 + 4);
      iVar5 = (int)*(char *)*(undefined4 *)((int)uVar4 + 0x22);
    }
    else {
      puVar3 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)puVar6 + iVar5 + 4) + 0x24);
      iVar5 = (*(code *)*puVar3)();
    }
    if (iVar5 == -1) {
      pbVar2 = (byte *)((int)puVar6 + *(int *)((int)*param_1 + 2) + 8);
      *pbVar2 = *pbVar2 | 2;
    }
  }
  return param_1;
}



// ==== 1000:54ee  lib_crt_1000_54ee ====

/* [lib] classified: no specific evidence */

int __stdcall16far lib_crt_1000_54ee(undefined4 *param_1)

{
  byte *pbVar1;
  int iVar2;
  undefined2 *puVar3;
  int iVar4;
  
  iVar2 = *(int *)((int)*param_1 + 2);
  puVar3 = (undefined2 *)
           ((int)*(undefined4 *)*(undefined4 *)((int)(undefined4 *)param_1 + iVar2 + 4) + 4);
  iVar4 = (*(code *)*puVar3)();
  if (iVar4 == -1) {
    pbVar1 = (byte *)((int)(undefined4 *)param_1 + iVar2 + 8);
    *pbVar1 = *pbVar1 | 6;
  }
  return iVar4;
}



// ==== 1000:5538  lib_crt_1000_5538 ====

/* [lib] classified: no specific evidence */

void __stdcall16far lib_crt_1000_5538(undefined4 *param_1)

{
  byte *pbVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  
  iVar2 = *(int *)((int)*param_1 + 2);
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  iVar2 = lib_crt_1000_4f22(*(undefined2 *)((int)puVar3 + iVar2 + 4),
                            *(undefined2 *)((int)puVar3 + iVar2 + 6));
  while( true ) {
    if (iVar2 == -1) {
      pbVar1 = (byte *)((int)puVar3 + *(int *)((int)*param_1 + 2) + 8);
      *pbVar1 = *pbVar1 | 1;
      return;
    }
    if ((*(byte *)(iVar2 + 0xa87) & 8) == 0) break;
    iVar2 = *(int *)((int)*param_1 + 2);
    iVar2 = lib_crt_1000_4de2(*(undefined2 *)((int)puVar3 + iVar2 + 4),
                              *(undefined2 *)((int)puVar3 + iVar2 + 6));
  }
  return;
}



// ==== 1000:55a0  lib_ios_1000_55a0 ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far lib_ios_1000_55a0(undefined4 *param_1,int param_2)

{
  int iVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  
  puVar2 = (undefined4 *)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1a90;
    *(undefined2 *)((int)puVar2 + 2) = 0x1020;
    ios_ctor(puVar2 + 2,uVar3);
  }
  lib_ios_1000_4f5c(puVar2,uVar3,0);
  iVar1 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar1 + (int)puVar2) = 0x1a8c;
  *(undefined2 *)((int)puVar2 + iVar1 + 2) = 0x1020;
  return param_1;
}



// ==== 1000:55f6  lib_ios_1000_55f6 ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far
lib_ios_1000_55f6(undefined4 *param_1,int param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  
  puVar2 = (undefined4 *)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1a90;
    *(undefined2 *)((int)puVar2 + 2) = 0x1020;
    ios_ctor(puVar2 + 2,uVar3);
  }
  istream_ctor(puVar2,uVar3,0,param_3,param_4);
  iVar1 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar1 + (int)puVar2) = 0x1a8c;
  *(undefined2 *)((int)puVar2 + iVar1 + 2) = 0x1020;
  return param_1;
}



// ==== 1000:5652  lib_ios_1000_5652 ====

/* [lib] classified: iostream vtables/calls */

void __stdcall16far lib_ios_1000_5652(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar1 = *(int *)((int)*(undefined4 *)(iVar2 + -8) + 2);
  *(undefined2 *)(iVar2 + iVar1 + -8) = 0x1a8c;
  *(undefined2 *)(iVar2 + iVar1 + -6) = 0x1020;
  istream_dtor(iVar2,uVar3);
  return;
}



// ==== 1000:567e  ostream_opfx ====

/* [crt]  */

undefined2 __stdcall16far ostream_opfx(undefined4 *param_1)

{
  byte *pbVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  
  iVar2 = *(int *)((int)*param_1 + 2);
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  if (*(int *)((int)puVar3 + iVar2 + 8) == 0) {
    iVar2 = *(int *)((int)*param_1 + 2);
    if (*(int *)((int)puVar3 + iVar2 + 0x16) != 0 || *(int *)((int)puVar3 + iVar2 + 0x14) != 0) {
      lib_crt_1000_57b4(*(undefined2 *)((int)puVar3 + iVar2 + 0x14),
                        *(undefined2 *)((int)puVar3 + iVar2 + 0x16));
    }
    uVar4 = 1;
  }
  else {
    pbVar1 = (byte *)((int)puVar3 + iVar2 + 8);
    *pbVar1 = *pbVar1 | 2;
    uVar4 = 0;
  }
  return uVar4;
}



// ==== 1000:56cc  ostream_osfx ====

/* [crt]  */

void __stdcall16far ostream_osfx(undefined4 *param_1)

{
  byte *pbVar1;
  undefined2 *puVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)((int)(undefined4 *)param_1 + iVar4 + 0x1e) = 0;
  if ((*(byte *)((int)(undefined4 *)param_1 + iVar4 + 0x19) & 0x20) != 0) {
    puVar2 = (undefined2 *)
             ((int)*(undefined4 *)*(undefined4 *)((int)(undefined4 *)param_1 + iVar4 + 4) + 4);
    iVar3 = (*(code *)*puVar2)();
    if (iVar3 == -1) {
      *(undefined2 *)((int)(undefined4 *)param_1 + iVar4 + 8) = 6;
    }
  }
  iVar4 = *(int *)((int)*param_1 + 2);
  if ((*(byte *)((int)(undefined4 *)param_1 + iVar4 + 0x19) & 0x40) != 0) {
    iVar3 = lib_crt_1000_61f0(0xf18,0x1030);
    if (iVar3 == -1) {
      pbVar1 = (byte *)((int)(undefined4 *)param_1 + iVar4 + 8);
      *pbVar1 = *pbVar1 | 2;
    }
    iVar4 = lib_crt_1000_61f0(0xf24,0x1030);
    if (iVar4 == -1) {
      pbVar1 = (byte *)((int)(undefined4 *)param_1 + *(int *)((int)*param_1 + 2) + 8);
      *pbVar1 = *pbVar1 | 2;
    }
  }
  return;
}



// ==== 1000:5774  lib_ios_1000_5774 ====

/* [lib] classified: iostream vtables/calls */

undefined4 __stdcall16far
lib_ios_1000_5774(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  
  iVar1 = ostream_opfx(param_1,param_2);
  if (iVar1 != 0) {
    lib_crt_1000_5b0e(param_1,param_2,param_3,param_4,0xde2,0x1030);
    ostream_osfx(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1000:57b4  lib_crt_1000_57b4 ====

/* [lib] classified: no specific evidence */

undefined4 * __stdcall16far lib_crt_1000_57b4(undefined4 *param_1)

{
  byte *pbVar1;
  int iVar2;
  undefined2 *puVar3;
  int iVar4;
  
  iVar2 = *(int *)((int)*param_1 + 2);
  puVar3 = (undefined2 *)
           ((int)*(undefined4 *)*(undefined4 *)((int)(undefined4 *)param_1 + iVar2 + 4) + 4);
  iVar4 = (*(code *)*puVar3)();
  if (iVar4 == -1) {
    pbVar1 = (byte *)((int)(undefined4 *)param_1 + iVar2 + 8);
    *pbVar1 = *pbVar1 | 2;
  }
  return param_1;
}



// ==== 1000:57fe  lib_ios_1000_57fe ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far lib_ios_1000_57fe(undefined4 *param_1,int param_2)

{
  int iVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  
  puVar2 = (undefined4 *)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1a98;
    *(undefined2 *)((int)puVar2 + 2) = 0x1020;
    ios_ctor((undefined2 *)((int)puVar2 + 6),uVar3);
  }
  iVar1 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar1 + (int)puVar2) = 0x1a94;
  *(undefined2 *)((int)puVar2 + iVar1 + 2) = 0x1020;
  *(undefined2 *)(puVar2 + 1) = 0;
  return param_1;
}



// ==== 1000:584c  ostream_ctor ====

/* [crt] ostream::ostream(streambuf*) with virtual base ios (vtables 1a98/1a94) */

undefined4 * __stdcall16far
ostream_ctor(undefined4 *param_1,int param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  
  puVar2 = (undefined4 *)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1a98;
    *(undefined2 *)((int)puVar2 + 2) = 0x1020;
    ios_ctor((undefined2 *)((int)puVar2 + 6),uVar3);
  }
  iVar1 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar1 + (int)puVar2) = 0x1a94;
  *(undefined2 *)((int)puVar2 + iVar1 + 2) = 0x1020;
  ios_init(iVar1 + (int)puVar2,uVar3,param_3,param_4);
  *(undefined2 *)(puVar2 + 1) = 0;
  return param_1;
}



// ==== 1000:58ac  lib_ios_1000_58ac ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far lib_ios_1000_58ac(undefined4 *param_1,int param_2,undefined4 *param_3)

{
  int iVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  puVar2 = (undefined4 *)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1a98;
    *(undefined2 *)((int)puVar2 + 2) = 0x1020;
    ios_ctor((undefined2 *)((int)puVar2 + 6),uVar3);
  }
  iVar1 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar1 + (int)puVar2) = 0x1a94;
  *(undefined2 *)((int)puVar2 + iVar1 + 2) = 0x1020;
  iVar1 = *(int *)((int)*param_3 + 2);
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  ios_init(*(int *)((int)*param_1 + 2) + (int)puVar2,uVar3,
           *(undefined2 *)((int)(undefined4 *)param_3 + iVar1 + 4),
           *(undefined2 *)((int)(undefined4 *)param_3 + iVar1 + 6));
  *(undefined2 *)(puVar2 + 1) = 0;
  return param_1;
}



// ==== 1000:592c  ostream_dtor ====

/* [crt]  */

void __stdcall16far ostream_dtor(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar1 = *(int *)((int)*(undefined4 *)(iVar2 + -6) + 2);
  *(undefined2 *)(iVar2 + iVar1 + -6) = 0x1a94;
  *(undefined2 *)(iVar2 + iVar1 + -4) = 0x1020;
  return;
}



// ==== 1000:5952  lib_ios_1000_5952 ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far
lib_ios_1000_5952(undefined4 *param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 *puVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined4 uVar4;
  undefined1 local_36 [34];
  undefined4 *local_14;
  int local_12;
  undefined4 *local_c;
  int local_a;
  undefined4 *local_8;
  int local_6;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined4 *)param_1;
  if (*(int *)((int)puVar1 + *(int *)((int)*param_1 + 2) + 0x12) != 0) {
    iVar2 = *(int *)((int)*param_1 + 2);
    local_8 = (undefined4 *)*(int *)((int)puVar1 + iVar2 + 4);
    local_6 = *(int *)((int)puVar1 + iVar2 + 6);
    local_c = local_8;
    local_a = local_6;
    if (local_6 != 0 || local_8 != (undefined4 *)0x0) {
      iVar2 = *(int *)((int)*param_1 + 2);
      local_14 = (undefined4 *)*(int *)((int)puVar1 + iVar2 + 4);
      local_12 = *(int *)((int)puVar1 + iVar2 + 6);
      local_c = local_14;
      local_a = local_12;
      if (local_12 != 0 || local_14 != (undefined4 *)0x0) {
        (*(code *)*(undefined2 *)(undefined2 *)*local_14)();
      }
    }
  }
  iVar2 = *(int *)((int)*param_1 + 2) + (int)puVar1;
  *(undefined2 *)(iVar2 + 6) = 0;
  *(undefined2 *)(iVar2 + 4) = 0;
  uVar4 = ios_ctor(local_36,unaff_SS);
  ios_assign(iVar2,uVar3,uVar4);
  ios_dtor(local_36,unaff_SS);
  *(undefined2 *)(iVar2 + 0x12) = 0;
  ios_init(*(int *)((int)*param_1 + 2) + (int)puVar1,uVar3,param_2,param_3);
  return param_1;
}



// ==== 1000:5a30  lib_ios_1000_5a30 ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far lib_ios_1000_5a30(undefined4 *param_1,int param_2)

{
  int iVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  
  puVar2 = (undefined4 *)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1aa0;
    *(undefined2 *)((int)puVar2 + 2) = 0x1020;
    ios_ctor((undefined2 *)((int)puVar2 + 6),uVar3);
  }
  lib_ios_1000_57fe(puVar2,uVar3,0);
  iVar1 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar1 + (int)puVar2) = 0x1a9c;
  *(undefined2 *)((int)puVar2 + iVar1 + 2) = 0x1020;
  return param_1;
}



// ==== 1000:5a86  lib_ios_1000_5a86 ====

/* [lib] classified: iostream vtables/calls */

undefined4 * __stdcall16far
lib_ios_1000_5a86(undefined4 *param_1,int param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  
  puVar2 = (undefined4 *)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 != 0) {
    *(undefined2 *)param_1 = 0x1aa0;
    *(undefined2 *)((int)puVar2 + 2) = 0x1020;
    ios_ctor((undefined2 *)((int)puVar2 + 6),uVar3);
  }
  ostream_ctor(puVar2,uVar3,0,param_3,param_4);
  iVar1 = *(int *)((int)*param_1 + 2);
  *(undefined2 *)(iVar1 + (int)puVar2) = 0x1a9c;
  *(undefined2 *)((int)puVar2 + iVar1 + 2) = 0x1020;
  return param_1;
}



// ==== 1000:5ae2  lib_ios_1000_5ae2 ====

/* [lib] classified: iostream vtables/calls */

void __stdcall16far lib_ios_1000_5ae2(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar1 = *(int *)((int)*(undefined4 *)(iVar2 + -6) + 2);
  *(undefined2 *)(iVar2 + iVar1 + -6) = 0x1a9c;
  *(undefined2 *)(iVar2 + iVar1 + -4) = 0x1020;
  ostream_dtor(iVar2,uVar3);
  return;
}



// ==== 1000:5b0e  lib_crt_1000_5b0e ====

/* [lib] classified: no specific evidence */

undefined4 * __stdcall16far
lib_crt_1000_5b0e(undefined4 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
                 undefined2 param_5)

{
  byte *pbVar1;
  undefined1 uVar2;
  byte *pbVar3;
  undefined2 *puVar4;
  undefined4 uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  undefined4 *puVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  int local_a;
  int local_8;
  
  iVar6 = _fstrlen(param_4,param_5);
  iVar7 = _fstrlen(param_2,param_3);
  iVar8 = *(int *)((int)*param_1 + 2);
  uVar14 = (undefined2)((ulong)param_1 >> 0x10);
  puVar10 = (undefined4 *)param_1;
  if ((uint)(iVar7 + iVar6) < *(uint *)((int)puVar10 + iVar8 + 0x1e)) {
    local_a = (*(int *)((int)puVar10 + iVar8 + 0x1e) - iVar7) - iVar6;
  }
  else {
    local_a = 0;
  }
  local_8 = 0;
  iVar8 = local_a;
  iVar13 = local_8;
  if ((*(byte *)((int)puVar10 + *(int *)((int)*param_1 + 2) + 0x18) & 10) == 0) {
    while( true ) {
      iVar8 = local_a + -1;
      iVar13 = local_8 - (uint)(local_a == 0);
      if ((local_8 < 0) || ((local_8 < 1 && (local_a == 0)))) break;
      iVar12 = *(int *)((int)*param_1 + 2);
      uVar2 = *(undefined1 *)((int)puVar10 + iVar12 + 0x20);
      uVar5 = *(undefined4 *)((int)puVar10 + iVar12 + 4);
      uVar15 = (undefined2)((ulong)uVar5 >> 0x10);
      iVar11 = (int)uVar5;
      if (*(uint *)(iVar11 + 0x16) < *(uint *)(iVar11 + 0x1a)) {
        iVar12 = *(int *)((int)*param_1 + 2);
        uVar5 = *(undefined4 *)((int)puVar10 + iVar12 + 4);
        *(undefined1 *)*(undefined4 *)((int)uVar5 + 0x16) = uVar2;
        uVar5 = *(undefined4 *)((int)puVar10 + iVar12 + 4);
        uVar15 = (undefined2)((ulong)uVar5 >> 0x10);
        iVar12 = (int)uVar5;
        pbVar3 = (byte *)*(undefined2 *)(iVar12 + 0x16);
        *(int *)(iVar12 + 0x16) = *(int *)(iVar12 + 0x16) + 1;
        uVar9 = (uint)*pbVar3;
      }
      else {
        puVar4 = (undefined2 *)
                 ((int)*(undefined4 *)*(undefined4 *)((int)puVar10 + iVar12 + 4) + 0x1c);
        uVar9 = (*(code *)*puVar4)(0x1000,*(undefined2 *)((int)puVar10 + iVar12 + 4),
                                   *(undefined2 *)((int)puVar10 + iVar12 + 6),uVar2);
      }
      local_a = iVar8;
      local_8 = iVar13;
      if (uVar9 == 0xffff) {
        pbVar1 = (byte *)((int)puVar10 + *(int *)((int)*param_1 + 2) + 8);
        *pbVar1 = *pbVar1 | 6;
      }
    }
  }
  local_8 = iVar13;
  local_a = iVar8;
  if (iVar6 != 0) {
    iVar8 = *(int *)((int)*param_1 + 2);
    puVar4 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)puVar10 + iVar8 + 4) + 0x14);
    iVar8 = (*(code *)*puVar4)(0x1000,*(undefined2 *)((int)puVar10 + iVar8 + 4),
                               *(undefined2 *)((int)puVar10 + iVar8 + 6),iVar6,param_4,param_5);
    if (iVar8 != iVar6) {
      pbVar1 = (byte *)((int)puVar10 + *(int *)((int)*param_1 + 2) + 8);
      *pbVar1 = *pbVar1 | 6;
    }
  }
  iVar8 = local_a;
  iVar6 = local_8;
  if ((*(byte *)((int)puVar10 + *(int *)((int)*param_1 + 2) + 0x18) & 8) != 0) {
    while( true ) {
      iVar8 = local_a + -1;
      iVar6 = local_8 - (uint)(local_a == 0);
      if ((local_8 < 0) || ((local_8 < 1 && (local_a == 0)))) break;
      iVar13 = *(int *)((int)*param_1 + 2);
      uVar2 = *(undefined1 *)((int)puVar10 + iVar13 + 0x20);
      uVar5 = *(undefined4 *)((int)puVar10 + iVar13 + 4);
      uVar15 = (undefined2)((ulong)uVar5 >> 0x10);
      iVar12 = (int)uVar5;
      if (*(uint *)(iVar12 + 0x16) < *(uint *)(iVar12 + 0x1a)) {
        iVar13 = *(int *)((int)*param_1 + 2);
        uVar5 = *(undefined4 *)((int)puVar10 + iVar13 + 4);
        *(undefined1 *)*(undefined4 *)((int)uVar5 + 0x16) = uVar2;
        uVar5 = *(undefined4 *)((int)puVar10 + iVar13 + 4);
        uVar15 = (undefined2)((ulong)uVar5 >> 0x10);
        iVar13 = (int)uVar5;
        pbVar3 = (byte *)*(undefined2 *)(iVar13 + 0x16);
        *(int *)(iVar13 + 0x16) = *(int *)(iVar13 + 0x16) + 1;
        uVar9 = (uint)*pbVar3;
      }
      else {
        puVar4 = (undefined2 *)
                 ((int)*(undefined4 *)*(undefined4 *)((int)puVar10 + iVar13 + 4) + 0x1c);
        uVar9 = (*(code *)*puVar4)(0x1000,*(undefined2 *)((int)puVar10 + iVar13 + 4),
                                   *(undefined2 *)((int)puVar10 + iVar13 + 6),uVar2);
      }
      local_a = iVar8;
      local_8 = iVar6;
      if (uVar9 == 0xffff) {
        pbVar1 = (byte *)((int)puVar10 + *(int *)((int)*param_1 + 2) + 8);
        *pbVar1 = *pbVar1 | 6;
      }
    }
  }
  local_8 = iVar6;
  local_a = iVar8;
  iVar8 = *(int *)((int)*param_1 + 2);
  puVar4 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)puVar10 + iVar8 + 4) + 0x14);
  iVar8 = (*(code *)*puVar4)(0x1000,*(undefined2 *)((int)puVar10 + iVar8 + 4),
                             *(undefined2 *)((int)puVar10 + iVar8 + 6),iVar7,param_2,param_3);
  if (iVar8 != iVar7) {
    pbVar1 = (byte *)((int)puVar10 + *(int *)((int)*param_1 + 2) + 8);
    *pbVar1 = *pbVar1 | 6;
  }
  if ((*(byte *)((int)puVar10 + *(int *)((int)*param_1 + 2) + 0x18) & 2) != 0) {
    while( true ) {
      iVar8 = local_a + -1;
      iVar6 = local_8 - (uint)(local_a == 0);
      if ((local_8 < 0) || ((local_8 < 1 && (local_a == 0)))) break;
      iVar7 = *(int *)((int)*param_1 + 2);
      uVar2 = *(undefined1 *)((int)puVar10 + iVar7 + 0x20);
      uVar5 = *(undefined4 *)((int)puVar10 + iVar7 + 4);
      uVar15 = (undefined2)((ulong)uVar5 >> 0x10);
      iVar13 = (int)uVar5;
      if (*(uint *)(iVar13 + 0x16) < *(uint *)(iVar13 + 0x1a)) {
        iVar7 = *(int *)((int)*param_1 + 2);
        uVar5 = *(undefined4 *)((int)puVar10 + iVar7 + 4);
        *(undefined1 *)*(undefined4 *)((int)uVar5 + 0x16) = uVar2;
        uVar5 = *(undefined4 *)((int)puVar10 + iVar7 + 4);
        uVar15 = (undefined2)((ulong)uVar5 >> 0x10);
        iVar7 = (int)uVar5;
        pbVar3 = (byte *)*(undefined2 *)(iVar7 + 0x16);
        *(int *)(iVar7 + 0x16) = *(int *)(iVar7 + 0x16) + 1;
        uVar9 = (uint)*pbVar3;
      }
      else {
        puVar4 = (undefined2 *)
                 ((int)*(undefined4 *)*(undefined4 *)((int)puVar10 + iVar7 + 4) + 0x1c);
        uVar9 = (*(code *)*puVar4)(0x1000,*(undefined2 *)((int)puVar10 + iVar7 + 4),
                                   *(undefined2 *)((int)puVar10 + iVar7 + 6),uVar2);
      }
      local_a = iVar8;
      local_8 = iVar6;
      if (uVar9 == 0xffff) {
        pbVar1 = (byte *)((int)puVar10 + *(int *)((int)*param_1 + 2) + 8);
        *pbVar1 = *pbVar1 | 6;
      }
    }
  }
  return param_1;
}



// ==== 1000:5e4e  lib_ios_1000_5e4e ====

/* [lib] classified: iostream vtables/calls */

undefined4 __stdcall16far lib_ios_1000_5e4e(undefined4 param_1,int param_2)

{
  int iVar1;
  int in_DX;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(int *)(iVar2 + 0x2a) == -1) {
    *(int *)(iVar2 + 0x2a) = param_2;
    if (((param_2 != -1) && (*(int *)(iVar2 + 6) == 0)) &&
       (*(int *)(iVar2 + 0x10) == 0 && *(int *)(iVar2 + 0xe) == 0)) {
      iVar1 = operator_new(0x200);
      if (in_DX == 0 && iVar1 == 0) {
        *(undefined2 *)(iVar2 + 6) = 1;
      }
      else {
        streambuf_setb(iVar2,uVar3,1,CONCAT11((char)((uint)iVar1 >> 8) + '\x02',(char)iVar1),in_DX,
                       iVar1,in_DX);
      }
    }
  }
  else {
    iVar2 = 0;
    uVar3 = 0;
  }
  return CONCAT22(uVar3,iVar2);
}



// ==== 1000:5eda  filebuf_open ====

/* [crt] filebuf::open(name; ios mode -> DOS open flags) */

undefined4 * __stdcall16far
filebuf_open(undefined4 *param_1,uint param_2,uint param_3,undefined2 param_4,undefined2 param_5)

{
  undefined2 *puVar1;
  byte bVar3;
  int iVar2;
  int in_DX;
  undefined4 *puVar4;
  undefined2 uVar5;
  long lVar6;
  undefined2 local_6;
  uint local_4;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined4 *)param_1;
  if (*(int *)((int)puVar4 + 0x2a) == -1) {
    bVar3 = ((byte)(-(uint)((param_3 & 0x80) == 0) >> 8) & 0xc0) + 0x80;
    local_4 = (uint)bVar3 << 8;
    if ((param_3 & 0x20) == 0) {
      local_4 = (uint)bVar3 << 8 | 0x100;
    }
    if ((param_3 & 0x40) != 0) {
      local_4 = local_4 | 0x400;
    }
    if ((param_3 & 8) != 0) {
      param_3 = param_3 | 2;
      local_4 = CONCAT11(local_4._1_1_,8);
    }
    if ((param_3 & 0x10) != 0) {
      param_3 = param_3 | 2;
      local_4 = local_4 | 0x200;
    }
    if ((param_3 & 2) == 0) {
      if ((param_3 & 1) == 0) goto LAB_1000_5eea;
    }
    else {
      if ((param_3 & 1) == 0) {
        local_4 = local_4 | 1;
      }
      else {
        local_4 = local_4 | 2;
      }
      if ((param_3 & 0xd) == 0) {
        param_3 = param_3 | 0x10;
        local_4 = local_4 | 0x200;
      }
    }
    if (DAT_1030_0c0c == '\x01') {
      local_6 = 0x40;
    }
    else {
      local_6 = 0;
    }
    param_2 = param_2 & (DAT_1030_0bdc | DAT_1030_0bda | DAT_1030_0bd8 | DAT_1030_0bd6);
    if (param_2 != 0) {
      if (param_2 == 0x600) {
        local_6 = 0;
      }
      else if (param_2 == 0x800) {
        local_6 = 0x10;
      }
      else if (param_2 == 0xa00) {
        local_6 = 0x20;
      }
      else if (param_2 == 0xc00) {
        local_6 = 0x30;
      }
      else if (param_2 == 0xe00) {
        local_6 = 0x40;
      }
    }
    iVar2 = lib_dos_1000_634c(param_4,param_5,local_4,local_6,0x180);
    *(int *)((int)puVar4 + 0x2a) = iVar2;
    if (iVar2 != -1) {
      *(undefined2 *)(puVar4 + 0xb) = 1;
      if ((*(int *)((int)puVar4 + 6) == 0) &&
         (*(int *)(puVar4 + 4) == 0 && *(int *)((int)puVar4 + 0xe) == 0)) {
        iVar2 = operator_new(0x200);
        if (in_DX == 0 && iVar2 == 0) {
          *(undefined2 *)((int)puVar4 + 6) = 1;
        }
        else {
          streambuf_setb(puVar4,uVar5,1,CONCAT11((char)((uint)iVar2 >> 8) + '\x02',(char)iVar2),
                         in_DX,iVar2,in_DX);
        }
      }
      if (((param_3 & 4) == 0) ||
         (puVar1 = (undefined2 *)((int)*param_1 + 0xc),
         lVar6 = (*(code *)*puVar1)(0x1000,puVar4,uVar5,param_3,2,0,0), lVar6 != -1))
      goto LAB_1000_6088;
      filebuf_close(puVar4,uVar5);
    }
  }
LAB_1000_5eea:
  puVar4 = (undefined4 *)0x0;
  uVar5 = 0;
LAB_1000_6088:
  return (undefined4 *)CONCAT22(uVar5,puVar4);
}



// ==== 1000:608e  lib_crt_1000_608e ====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* [lib] classified: no specific evidence */

undefined2 __stdcall16far lib_crt_1000_608e(undefined4 *param_1,int param_2)

{
  undefined2 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  
  if ((param_2 == DAT_1030_0bde) || (param_2 == _DAT_1030_0be0)) {
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    puVar3 = (undefined4 *)param_1;
    if (*(int *)((int)puVar3 + 0x2a) != -1) {
      puVar1 = (undefined2 *)((int)*param_1 + 4);
      puVar5 = puVar3;
      uVar6 = uVar4;
      iVar2 = (*(code *)*puVar1)();
      if (iVar2 != -1) {
        uVar4 = lib_crt_1000_66f6(*(undefined2 *)((int)puVar3 + 0x2a),param_2,puVar5,uVar6,0,
                                  iVar2 == -1);
        return uVar4;
      }
    }
  }
  return 0xffff;
}



// ==== 1000:60fa  lib_crt_1000_60fa ====

/* [lib] classified: no specific evidence */

void __cdecl16near lib_crt_1000_60fa(void)

{
  return;
}



// ==== 1000:60ff  crt_FatalThunk ====

/* [crt]  */

void crt_FatalThunk(void)

{
  _amsg_exit();
  return;
}



// ==== 1000:6106  lib_crt_1000_6106 ====

/* [lib] classified: no specific evidence */

void lib_crt_1000_6106(void)

{
  _amsg_exit();
  return;
}



// ==== 1000:612c  lib_crt_1000_612c ====

/* WARNING (jumptable): Unable to track spacebase fully for stack */
/* WARNING: Unable to track spacebase fully for stack */
/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_612c(undefined1 param_1)

{
  int in_AX;
  undefined1 *puVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined2 in_stack_00000000;
  undefined2 in_stack_00000002;
  
  puVar1 = (undefined1 *)(in_AX + 1U & 0xfffe);
  if ((&param_1 <= puVar1) || (uVar2 = -((int)puVar1 - (int)&param_1), uVar2 < *(uint *)0xa)) {
    uVar3 = lib_crt_1000_6194();
    if (*(int *)0xde6 == -1) {
      _amsg_exit();
      return;
    }
                    /* WARNING: Could not recover jumptable at 0x1000615c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*(code *)(ulong)*(uint *)0xde6)();
    return;
  }
  if (uVar2 < *(uint *)&DAT_1030_000c) {
    *(uint *)&DAT_1030_000c = uVar2;
  }
  *(undefined2 *)(uVar2 - 2) = in_stack_00000002;
  *(undefined2 *)(uVar2 - 4) = in_stack_00000000;
  return;
}



// ==== 1000:6166  FUN_1000_6166 ====

void __cdecl16near FUN_1000_6166(void)

{
  undefined2 uVar1;
  int iVar2;
  int in_DX;
  
  uVar1 = DAT_1030_0e9e;
  LOCK();
  DAT_1030_0e9e = 0x1000;
  UNLOCK();
  iVar2 = lib_shi_1000_99d4();
  DAT_1030_0e9e = uVar1;
  if (in_DX == 0 && iVar2 == 0) {
    _amsg_exit();
    return;
  }
  return;
}



// ==== 1000:6194  lib_crt_1000_6194 ====

/* [lib] classified: no specific evidence */

undefined2 __cdecl16far lib_crt_1000_6194(void)

{
  undefined2 unaff_SS;
  
  if (lib_crt_1000_6eec == (code)0xb8) {
    return lib_crt_1000_6eec;
  }
  return unaff_SS;
}



// ==== 1000:61a4  lib_crt_1000_61a4 ====

/* [lib] classified: no specific evidence */

void __cdecl16near lib_crt_1000_61a4(int *param_1)

{
  int iVar1;
  int in_DX;
  
  iVar1 = lib_shi_1000_99d4(0x200);
  if (in_DX == 0) {
    *(byte *)(param_1 + 5) = *(byte *)(param_1 + 5) | 4;
    param_1[0x79] = 1;
    in_DX = 0x1030;
    iVar1 = (int)param_1 + 0xf1;
  }
  else {
    *(byte *)(param_1 + 5) = *(byte *)(param_1 + 5) | 8;
    param_1[0x79] = 0x200;
  }
  param_1[1] = in_DX;
  *param_1 = iVar1;
  param_1[4] = in_DX;
  param_1[3] = iVar1;
  param_1[2] = 0;
  return;
}



// ==== 1000:61f0  lib_crt_1000_61f0 ====

/* [lib] classified: no specific evidence */

int __cdecl16far lib_crt_1000_61f0(undefined4 param_1)

{
  int iVar1;
  
  if (param_1._2_2_ == 0 && (int)param_1 == 0) {
    iVar1 = lib_crt_1000_62e0(0);
  }
  else {
    iVar1 = lib_crt_1000_624c((int)param_1,param_1._2_2_);
    if (iVar1 == 0) {
      iVar1 = 0;
      if ((*(byte *)((int)param_1 + 0xf0) & 0x40) != 0) {
        iVar1 = lib_crt_1000_7130(*(undefined1 *)((int)param_1 + 0xb));
        iVar1 = -(uint)(iVar1 != 0);
      }
    }
    else {
      iVar1 = -1;
    }
  }
  return iVar1;
}



// ==== 1000:624c  lib_crt_1000_624c ====

/* [lib] classified: no specific evidence */

undefined2 __cdecl16near lib_crt_1000_624c(int *param_1)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar4 = 0;
  if (((*(byte *)(param_1 + 5) & 3) == 2) &&
     (((*(byte *)(param_1 + 5) & 8) != 0 || ((*(byte *)(param_1 + 0x78) & 1) != 0)))) {
    iVar1 = *param_1;
    iVar2 = param_1[3];
    if (0 < iVar1 - iVar2) {
      iVar3 = _write();
      if (iVar3 == iVar1 - iVar2) {
        if ((*(byte *)(param_1 + 5) & 0x80) != 0) {
          *(byte *)(param_1 + 5) = *(byte *)(param_1 + 5) & 0xfd;
        }
      }
      else {
        *(byte *)(param_1 + 5) = *(byte *)(param_1 + 5) | 0x20;
        uVar4 = 0xffff;
      }
    }
  }
  iVar1 = param_1[4];
  *param_1 = param_1[3];
  param_1[1] = iVar1;
  param_1[2] = 0;
  return uVar4;
}



// ==== 1000:62cc  lib_crt_1000_62cc ====

/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_62cc(void)

{
  int unaff_BP;
  
  lib_crt_1000_62e0(1,0x1030,unaff_BP + 1);
  return;
}



// ==== 1000:62e0  lib_crt_1000_62e0 ====

/* [lib] classified: no specific evidence */

int lib_crt_1000_62e0(int param_1)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  int local_4;
  
  iVar3 = 0;
  local_4 = 0;
  for (uVar2 = 0xf0c; uVar2 <= DAT_1030_0dea; uVar2 = uVar2 + 0xc) {
    if ((param_1 == 1) && ((*(byte *)(uVar2 + 10) & 0x83) != 0)) {
      iVar1 = lib_crt_1000_61f0(uVar2,0x1030);
      if (iVar1 != -1) {
        iVar3 = iVar3 + 1;
      }
    }
    else if (((param_1 == 0) && ((*(byte *)(uVar2 + 10) & 2) != 0)) &&
            (iVar1 = lib_crt_1000_61f0(uVar2,0x1030), iVar1 == -1)) {
      local_4 = -1;
    }
  }
  if (param_1 == 1) {
    local_4 = iVar3;
  }
  return local_4;
}



// ==== 1000:634c  lib_dos_1000_634c ====

/* WARNING: Removing unreachable block (ram,0x100065fb) */
/* WARNING: Removing unreachable block (ram,0x100064fc) */
/* WARNING: Removing unreachable block (ram,0x100064cd) */
/* WARNING: Removing unreachable block (ram,0x1000648d) */
/* WARNING: Removing unreachable block (ram,0x1000657c) */
/* WARNING: Removing unreachable block (ram,0x10006534) */
/* WARNING: Removing unreachable block (ram,0x1000645e) */
/* WARNING: Removing unreachable block (ram,0x100063a7) */
/* WARNING: Removing unreachable block (ram,0x100063f9) */
/* WARNING: Removing unreachable block (ram,0x10006445) */
/* WARNING: Removing unreachable block (ram,0x1000655c) */
/* WARNING: Removing unreachable block (ram,0x100065a9) */
/* WARNING: Removing unreachable block (ram,0x100064a9) */
/* WARNING: Removing unreachable block (ram,0x100064e3) */
/* WARNING: Removing unreachable block (ram,0x100065cb) */
/* WARNING: Removing unreachable block (ram,0x100063db) */
/* WARNING: Removing unreachable block (ram,0x1000642e) */
/* [lib] classified: DOS calls */

uint __cdecl16far
lib_dos_1000_634c(undefined2 param_1,undefined2 param_2,uint param_3,char param_4,uint param_5)

{
  code *pcVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  byte bVar5;
  uint extraout_DX;
  int unaff_BP;
  undefined2 unaff_SS;
  bool bVar6;
  bool bVar7;
  undefined2 in_stack_0000ffec;
  undefined2 in_stack_0000ffee;
  undefined2 in_stack_0000fff2;
  undefined2 in_stack_0000fff4;
  byte bVar8;
  char cVar9;
  char local_5;
  
  cVar9 = param_4;
  _param_4 = param_5;
  bVar8 = 0;
  if (((param_3 & 0x8000) == 0) && (((param_3 & 0x4000) != 0 || ((DAT_1030_0e9d & 0x80) == 0)))) {
    bVar8 = 0x80;
  }
  bVar6 = false;
  pcVar1 = (code *)swi(0x21);
  uVar3 = param_3;
  uVar4 = (*pcVar1)(bVar8,cVar9,0x1030,unaff_BP + 1);
  if (bVar6) {
    if ((uVar4 != 2) || ((uVar3 & 0x100) == 0)) goto LAB_1000_63c1;
    bVar6 = false;
    lib_crt_1000_6623();
    _param_4 = param_5;
    in_stack_0000fff4 = in_stack_0000fff2;
    if ((cVar9 != '\0') || (uVar3 = param_5, (param_3 & 2) == 0)) {
      uVar3 = 0;
    }
LAB_1000_6525:
    bVar7 = false;
    pcVar1 = (code *)swi(0x21);
    uVar4 = (*pcVar1)();
    if (bVar7) {
LAB_1000_6540:
      uVar3 = __dosretax();
      return uVar3;
    }
    if ((cVar9 != '\0') || ((param_3 & 2) == 0)) {
      pcVar1 = (code *)swi(0x21);
      (*pcVar1)();
      bVar7 = false;
      pcVar1 = (code *)swi(0x21);
      in_stack_0000fff4 = in_stack_0000ffee;
      uVar4 = (*pcVar1)();
      if (bVar7) goto LAB_1000_6540;
      if ((!bVar6) && ((_param_4 & 1) != 0)) {
        uVar3 = (uint)(byte)((byte)uVar3 | 1);
        bVar6 = false;
        pcVar1 = (code *)swi(0x21);
        in_stack_0000fff4 = in_stack_0000ffec;
        (*pcVar1)();
        if (bVar6) goto LAB_1000_6540;
      }
    }
  }
  else {
    if ((uVar3 & 0x500) == 0x500) {
      pcVar1 = (code *)swi(0x21);
      (*pcVar1)();
      goto LAB_1000_63c1;
    }
    bVar6 = true;
    pcVar1 = (code *)swi(0x21);
    (*pcVar1)();
    if ((extraout_DX & 0x80) != 0) {
      bVar8 = bVar8 | 0x40;
    }
    if ((bVar8 & 0x40) == 0) {
      if ((param_3 & 0x200) == 0) {
        if (((bVar8 & 0x80) != 0) && ((param_3 & 2) != 0)) {
          pcVar1 = (code *)swi(0x21);
          (*pcVar1)();
          pcVar1 = (code *)swi(0x21);
          in_stack_0000fff4 = unaff_SS;
          iVar2 = (*pcVar1)();
          if ((iVar2 != 0) && (local_5 == '\x1a')) {
            pcVar1 = (code *)swi(0x21);
            (*pcVar1)();
            pcVar1 = (code *)swi(0x21);
            (*pcVar1)();
          }
          uVar3 = 0;
          pcVar1 = (code *)swi(0x21);
          (*pcVar1)();
        }
      }
      else {
        if ((param_3 & 3) == 0) {
          pcVar1 = (code *)swi(0x21);
          (*pcVar1)();
          pcVar1 = (code *)swi(0x21);
          (*pcVar1)();
          in_stack_0000fff4 = in_stack_0000fff2;
          goto LAB_1000_6525;
        }
        uVar3 = 0;
        pcVar1 = (code *)swi(0x21);
        (*pcVar1)();
      }
    }
  }
  if ((bVar8 & 0x40) == 0) {
    pcVar1 = (code *)swi(0x21);
    (*pcVar1)();
    bVar5 = 0;
    if ((uVar3 & 1) != 0) {
      bVar5 = 0x10;
    }
    if ((param_3 & 8) != 0) {
      bVar5 = bVar5 | 0x20;
    }
  }
  else {
    bVar5 = 0;
  }
  if (uVar4 < *(uint *)&DAT_1030_0c10) {
    *(byte *)(uVar4 + 0xc16) = bVar5 | bVar8 | 1;
    return uVar4;
  }
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
LAB_1000_63c1:
  uVar3 = __dosretax();
  return uVar3;
}



// ==== 1000:6364  FUN_1000_6364 ====

/* WARNING: Removing unreachable block (ram,0x100065fb) */
/* WARNING: Removing unreachable block (ram,0x100064fc) */
/* WARNING: Removing unreachable block (ram,0x100064cd) */
/* WARNING: Removing unreachable block (ram,0x1000648d) */
/* WARNING: Removing unreachable block (ram,0x1000657c) */
/* WARNING: Removing unreachable block (ram,0x10006534) */
/* WARNING: Removing unreachable block (ram,0x1000645e) */
/* WARNING: Removing unreachable block (ram,0x100063a7) */
/* WARNING: Removing unreachable block (ram,0x100063f9) */
/* WARNING: Removing unreachable block (ram,0x10006445) */
/* WARNING: Removing unreachable block (ram,0x1000655c) */
/* WARNING: Removing unreachable block (ram,0x100065a9) */
/* WARNING: Removing unreachable block (ram,0x100064a9) */
/* WARNING: Removing unreachable block (ram,0x100064e3) */
/* WARNING: Removing unreachable block (ram,0x100065cb) */
/* WARNING: Removing unreachable block (ram,0x100063db) */
/* WARNING: Removing unreachable block (ram,0x1000642e) */

uint __cdecl16far FUN_1000_6364(undefined2 param_1,undefined2 param_2,uint param_3,uint param_4)

{
  code *pcVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  byte bVar5;
  uint extraout_DX;
  int unaff_BP;
  undefined2 unaff_SS;
  bool bVar6;
  bool bVar7;
  undefined2 in_stack_0000ffec;
  undefined2 in_stack_0000ffee;
  undefined2 in_stack_0000fff2;
  undefined2 in_stack_0000fff4;
  byte bVar8;
  char cVar9;
  char local_5;
  
  cVar9 = '\0';
  bVar8 = 0;
  if (((param_3 & 0x8000) == 0) && (((param_3 & 0x4000) != 0 || ((DAT_1030_0e9d & 0x80) == 0)))) {
    bVar8 = 0x80;
  }
  bVar6 = false;
  pcVar1 = (code *)swi(0x21);
  uVar3 = param_3;
  uVar4 = (*pcVar1)(bVar8,0,0x1030,unaff_BP + 1);
  if (bVar6) {
    if ((uVar4 != 2) || ((uVar3 & 0x100) == 0)) goto LAB_1000_63c1;
    bVar6 = false;
    lib_crt_1000_6623();
    in_stack_0000fff4 = in_stack_0000fff2;
    if ((cVar9 != '\0') || (uVar3 = param_4, (param_3 & 2) == 0)) {
      uVar3 = 0;
    }
LAB_1000_6525:
    bVar7 = false;
    pcVar1 = (code *)swi(0x21);
    uVar4 = (*pcVar1)();
    if (bVar7) {
LAB_1000_6540:
      uVar3 = __dosretax();
      return uVar3;
    }
    if ((cVar9 != '\0') || ((param_3 & 2) == 0)) {
      pcVar1 = (code *)swi(0x21);
      (*pcVar1)();
      bVar7 = false;
      pcVar1 = (code *)swi(0x21);
      in_stack_0000fff4 = in_stack_0000ffee;
      uVar4 = (*pcVar1)();
      if (bVar7) goto LAB_1000_6540;
      if ((!bVar6) && ((param_4 & 1) != 0)) {
        uVar3 = (uint)(byte)((byte)uVar3 | 1);
        bVar6 = false;
        pcVar1 = (code *)swi(0x21);
        in_stack_0000fff4 = in_stack_0000ffec;
        (*pcVar1)();
        if (bVar6) goto LAB_1000_6540;
      }
    }
  }
  else {
    if ((uVar3 & 0x500) == 0x500) {
      pcVar1 = (code *)swi(0x21);
      (*pcVar1)();
      goto LAB_1000_63c1;
    }
    bVar6 = true;
    pcVar1 = (code *)swi(0x21);
    (*pcVar1)();
    if ((extraout_DX & 0x80) != 0) {
      bVar8 = bVar8 | 0x40;
    }
    if ((bVar8 & 0x40) == 0) {
      if ((param_3 & 0x200) == 0) {
        if (((bVar8 & 0x80) != 0) && ((param_3 & 2) != 0)) {
          pcVar1 = (code *)swi(0x21);
          (*pcVar1)();
          pcVar1 = (code *)swi(0x21);
          in_stack_0000fff4 = unaff_SS;
          iVar2 = (*pcVar1)();
          if ((iVar2 != 0) && (local_5 == '\x1a')) {
            pcVar1 = (code *)swi(0x21);
            (*pcVar1)();
            pcVar1 = (code *)swi(0x21);
            (*pcVar1)();
          }
          uVar3 = 0;
          pcVar1 = (code *)swi(0x21);
          (*pcVar1)();
        }
      }
      else {
        if ((param_3 & 3) == 0) {
          pcVar1 = (code *)swi(0x21);
          (*pcVar1)();
          pcVar1 = (code *)swi(0x21);
          (*pcVar1)();
          in_stack_0000fff4 = in_stack_0000fff2;
          goto LAB_1000_6525;
        }
        uVar3 = 0;
        pcVar1 = (code *)swi(0x21);
        (*pcVar1)();
      }
    }
  }
  if ((bVar8 & 0x40) == 0) {
    pcVar1 = (code *)swi(0x21);
    (*pcVar1)();
    bVar5 = 0;
    if ((uVar3 & 1) != 0) {
      bVar5 = 0x10;
    }
    if ((param_3 & 8) != 0) {
      bVar5 = bVar5 | 0x20;
    }
  }
  else {
    bVar5 = 0;
  }
  if (uVar4 < *(uint *)&DAT_1030_0c10) {
    *(byte *)(uVar4 + 0xc16) = bVar5 | bVar8 | 1;
    return uVar4;
  }
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
LAB_1000_63c1:
  uVar3 = __dosretax();
  return uVar3;
}



// ==== 1000:6623  lib_crt_1000_6623 ====

/* [lib] classified: no specific evidence */

void __cdecl16near lib_crt_1000_6623(void)

{
  return;
}



// ==== 1000:6634  lib_crt_1000_6634 ====

/* [lib] classified: no specific evidence */

int __cdecl16far lib_crt_1000_6634(undefined1 param_1)

{
  int iVar1;
  
  if (DAT_1030_0a72 < &param_1) {
    iVar1 = -((int)DAT_1030_0a72 - (int)&param_1);
  }
  else {
    iVar1 = 0;
  }
  return iVar1;
}



// ==== 1000:6648  lib_crt_1000_6648 ====

/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_6648(char *param_1,int param_2,undefined4 param_3)

{
  char cVar1;
  char *pcVar2;
  int iVar3;
  char *pcVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  local_c = (char *)CONCAT22(*(undefined2 *)(iVar3 + 8),(char *)*(undefined2 *)(iVar3 + 6));
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar4 = (char *)param_1;
  *param_1 = '0';
  local_8 = (char *)CONCAT22(uVar6,pcVar4 + 1);
  for (; pcVar2 = local_8, 0 < param_2; param_2 = param_2 + -1) {
    if (*local_c == '\0') {
      cVar1 = '0';
    }
    else {
      cVar1 = *local_c;
      local_c = (char *)CONCAT22(local_c._2_2_,(char *)local_c + 1);
    }
    local_8 = (char *)CONCAT22(local_8._2_2_,(char *)local_8 + 1);
    *pcVar2 = cVar1;
  }
  *local_8 = '\0';
  if ((-1 < param_2) && ('4' < *local_c)) {
    while( true ) {
      local_8 = (char *)CONCAT22(local_8._2_2_,(char *)local_8 + -1);
      if (*local_8 != '9') break;
      *local_8 = '0';
    }
    *local_8 = *local_8 + '\x01';
  }
  if (*param_1 == '1') {
    *(int *)(iVar3 + 2) = *(int *)(iVar3 + 2) + 1;
  }
  else {
    lib_crt_1000_6bc6(pcVar4,uVar6,pcVar4 + 1,uVar6);
  }
  return;
}



// ==== 1000:66f6  lib_crt_1000_66f6 ====

/* [lib] classified: no specific evidence */

int __cdecl16far lib_crt_1000_66f6(int param_1,int param_2)

{
  byte bVar1;
  int iVar2;
  
  if (-1 < param_1) {
    if (DAT_1030_0de4 == 0) {
      iVar2 = DAT_1030_0c10;
    }
    else {
      iVar2 = DAT_1030_0c14;
    }
    if (param_1 < iVar2) {
      if ((*(byte *)(param_1 + 0xc16) & 1) == 0) {
        DAT_1030_0bfe = 9;
        return -1;
      }
      bVar1 = *(byte *)(param_1 + 0xc16);
      if (param_2 == -0x8000) {
        *(byte *)(param_1 + 0xc16) = *(byte *)(param_1 + 0xc16) & 0x7f;
      }
      else {
        if (param_2 != 0x4000) {
          DAT_1030_0bfe = 0x16;
          return -1;
        }
        *(byte *)(param_1 + 0xc16) = *(byte *)(param_1 + 0xc16) | 0x80;
      }
      return (uint)(byte)(((byte)(-(uint)((bVar1 & 0x80) == 0) >> 8) & 0x40) + 0x40) << 8;
    }
  }
  DAT_1030_0bfe = 9;
  return -1;
}



// ==== 1000:6776  lib_crt_1000_6776 ====

/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_6776(void)

{
  int unaff_BP;
  
  if (DAT_1030_2858 == 0) {
    lib_crt_1000_6792(0x1030,unaff_BP + 1);
    DAT_1030_2858 = DAT_1030_2858 + 1;
  }
  return;
}



// ==== 1000:6792  lib_crt_1000_6792 ====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_6792(void)

{
  char cVar1;
  long lVar2;
  char *pcVar3;
  undefined2 uVar4;
  uint uVar5;
  int in_DX;
  undefined2 uVar6;
  int iVar7;
  long lVar8;
  long lVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined4 local_8;
  
  pcVar3 = (char *)lib_crt_1000_7094(0xe20,0x1030);
  local_8 = (char *)CONCAT22(in_DX,pcVar3);
  if ((in_DX != 0 || pcVar3 != (char *)0x0) && (*local_8 != '\0')) {
    lib_crt_1000_706a(DAT_1030_0e32,DAT_1030_0e34,pcVar3,in_DX,3);
    local_8 = (char *)CONCAT22(in_DX,pcVar3 + 3);
    cVar1 = *local_8;
    if (cVar1 == '-') {
      local_8 = (char *)CONCAT22(in_DX,pcVar3 + 4);
    }
    uVar6 = 0;
    uVar11 = 0;
    uVar10 = 0xe10;
    uVar4 = lib_crt_1000_3848((char *)local_8,in_DX,0xe10,0);
    lVar8 = __aFlmul(uVar4,uVar6,uVar10,uVar11);
    DAT_1030_0e26 = (int)((ulong)lVar8 >> 0x10);
    DAT_1030_0e24 = (uint)lVar8;
    while( true ) {
      uVar4 = (undefined2)((ulong)local_8 >> 0x10);
      if ((*local_8 != '+') && ((*local_8 < '0' || ('9' < *local_8)))) break;
      local_8 = (char *)CONCAT22(uVar4,(char *)local_8 + 1);
    }
    if (*local_8 == ':') {
      uVar6 = 0;
      uVar11 = 0;
      uVar10 = 0x3c;
      local_8._0_2_ = (char *)local_8 + 1;
      local_8 = (char *)CONCAT22(uVar4,(char *)local_8);
      uVar4 = lib_crt_1000_3848((char *)local_8,uVar4,0x3c,0);
      lVar9 = __aFlmul(uVar4,uVar6,uVar10,uVar11);
      lVar8 = CONCAT22(DAT_1030_0e26,DAT_1030_0e24);
      iVar7 = (int)((ulong)lVar9 >> 0x10);
      lVar2 = lVar9 + lVar8;
      DAT_1030_0e24 = (uint)lVar2;
      DAT_1030_0e26 = (int)((ulong)lVar2 >> 0x10);
      while( true ) {
        uVar4 = (undefined2)((ulong)local_8 >> 0x10);
        if ((*local_8 < '0') || ('9' < *local_8)) break;
        local_8 = (char *)CONCAT22(uVar4,(char *)local_8 + 1);
      }
      lVar8 = lVar9 + lVar8;
      if (*local_8 == ':') {
        local_8._0_2_ = (char *)local_8 + 1;
        local_8 = (char *)CONCAT22(uVar4,(char *)local_8);
        uVar5 = lib_crt_1000_3848((char *)local_8,uVar4);
        iVar7 = DAT_1030_0e26 + iVar7 + (uint)CARRY2(DAT_1030_0e24,uVar5);
        while ((lVar8 = CONCAT22(iVar7,DAT_1030_0e24 + uVar5), '/' < *local_8 &&
               (lVar8 = CONCAT22(iVar7,DAT_1030_0e24 + uVar5), *local_8 < ':'))) {
          local_8 = (char *)CONCAT22(local_8._2_2_,(char *)local_8 + 1);
        }
      }
    }
    DAT_1030_0e26 = (int)((ulong)lVar8 >> 0x10);
    DAT_1030_0e24 = (uint)lVar8;
    if (cVar1 == '-') {
      lVar8 = CONCAT22(-(DAT_1030_0e26 + (uint)(DAT_1030_0e24 != 0)),-DAT_1030_0e24);
    }
    DAT_1030_0e26 = (int)((ulong)lVar8 >> 0x10);
    DAT_1030_0e24 = (uint)lVar8;
    DAT_1030_0e28 = (int)*local_8;
    if (DAT_1030_0e28 == 0) {
      *_DAT_1030_0e36 = 0;
    }
    else {
      lib_crt_1000_706a(DAT_1030_0e36,DAT_1030_0e38,(char *)local_8,(int)((ulong)local_8 >> 0x10),3)
      ;
    }
  }
  return;
}



// ==== 1000:68e0  lib_crt_1000_68e0 ====

/* [lib] classified: no specific evidence */

undefined2 __cdecl16far lib_crt_1000_68e0(undefined4 param_1)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  int local_6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  if (((*(int *)(iVar4 + 10) < 0x43) || (*(int *)(iVar4 + 8) < 3)) || (9 < *(int *)(iVar4 + 8)))
  goto LAB_1000_69a9;
  if ((*(int *)(iVar4 + 8) < 4) || (8 < *(int *)(iVar4 + 8))) {
    uVar1 = *(uint *)(iVar4 + 10);
    if (((int)uVar1 < 0x57) || (*(int *)(iVar4 + 8) != 3)) {
      local_6 = *(int *)(*(int *)(iVar4 + 8) * 2 + 0xe08);
    }
    else {
      local_6 = *(int *)(*(int *)(iVar4 + 8) * 2 + 0xe06) + 7;
    }
    if ((uVar1 & 3) == 0) {
      local_6 = local_6 + 1;
    }
    uVar1 = (uVar1 - 0x46) * 0x16d + ((int)(uVar1 - 1) >> 2) + local_6;
    iVar2 = lib_crt_1000_71a0(uVar1 - 0xd,((int)uVar1 >> 0xf) - (uint)(uVar1 < 0xd),7,0);
    iVar3 = -(iVar2 - local_6);
    if (*(int *)(iVar4 + 8) == 3) {
      if ((iVar3 < *(int *)(iVar4 + 0xe)) ||
         ((-*(int *)(iVar4 + 0xe) == iVar2 - local_6 && (1 < *(int *)(iVar4 + 4)))))
      goto LAB_1000_6994;
    }
    else if ((*(int *)(iVar4 + 0xe) < iVar3) ||
            ((*(int *)(iVar4 + 0xe) == iVar3 && (*(int *)(iVar4 + 4) < 1)))) goto LAB_1000_6994;
LAB_1000_69a9:
    uVar5 = 0;
  }
  else {
LAB_1000_6994:
    uVar5 = 1;
  }
  return uVar5;
}



// ==== 1000:69b4  lib_crt_1000_69b4 ====

/* [lib] classified: no specific evidence */

undefined2 * __cdecl16far lib_crt_1000_69b4(undefined2 *param_1,undefined2 *param_2,int param_3)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  uint uVar3;
  uint uVar4;
  undefined2 *puVar5;
  undefined2 *puVar6;
  int iVar7;
  int iVar8;
  
  if (param_3 != 0) {
    iVar8 = (int)((ulong)param_2 >> 0x10);
    puVar5 = (undefined2 *)param_2;
    iVar7 = (int)((ulong)param_1 >> 0x10);
    puVar6 = (undefined2 *)param_1;
    while( true ) {
      uVar3 = ~(uint)puVar6;
      uVar3 = ((param_3 - 1U) - uVar3 & -(uint)(param_3 - 1U < uVar3)) + uVar3;
      uVar4 = ~(uint)puVar5;
      uVar3 = (uVar3 - uVar4 & -(uint)(uVar3 < uVar4)) + uVar4 + 1;
      param_3 = param_3 - uVar3;
      for (uVar4 = uVar3 >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
        puVar2 = puVar6;
        puVar6 = puVar6 + 1;
        puVar1 = puVar5;
        puVar5 = puVar5 + 1;
        *puVar2 = *puVar1;
      }
      for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
        puVar2 = puVar6;
        puVar6 = (undefined2 *)((int)puVar6 + 1);
        puVar1 = puVar5;
        puVar5 = (undefined2 *)((int)puVar5 + 1);
        *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
      }
      if (param_3 == 0) break;
      if (puVar5 == (undefined2 *)0x0) {
        iVar8 = iVar8 + 0x6c;
      }
      if (puVar6 == (undefined2 *)0x0) {
        iVar7 = iVar7 + 0x6c;
      }
    }
  }
  return (undefined2 *)param_1;
}



// ==== 1000:6a18  lib_dos_1000_6a18 ====

/* WARNING: Removing unreachable block (ram,0x10006a53) */
/* [lib] classified: DOS calls */

void __cdecl16far lib_dos_1000_6a18(void)

{
  code *pcVar1;
  undefined2 uVar2;
  int unaff_BP;
  
  uVar2 = lib_crt_1000_6194(0x1030,0x1030,unaff_BP + 1);
  if (*(int *)&DAT_1030_0de4 != 0) {
    if (*(int *)&DAT_1030_0c10 == 2) {
      pcVar1 = (code *)swi(0x21);
      (*pcVar1)();
    }
    else {
      crt_FatalThunk();
    }
  }
  return;
}



// ==== 1000:6a66  lib_crt_1000_6a66 ====

/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_6a66(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  int unaff_BP;
  
  lib_crt_1000_6a84(0,param_1,param_2,param_3,0x1030,unaff_BP + 1);
  return;
}



// ==== 1000:6a84  lib_crt_1000_6a84 ====

/* [lib] classified: no specific evidence */

uint __cdecl16far lib_crt_1000_6a84(int param_1,uint param_2,uint param_3,int param_4)

{
  int iVar1;
  uint uVar2;
  int unaff_BP;
  undefined2 unaff_SS;
  char *local_130;
  undefined2 local_124;
  int local_118;
  undefined1 local_116;
  undefined1 local_115;
  char local_110;
  char *local_10e;
  char local_108 [260];
  undefined2 local_4;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  local_4 = 0x1030;
  _local_130 = (char *)CONCAT22(unaff_SS,local_108);
  if (param_1 == 0) {
    param_1 = _getdrive();
  }
  *_local_130 = (char)param_1 + '@';
  local_108[1] = 0x3a;
  local_10e = local_108 + 3;
  local_108[2] = 0x5c;
  local_115 = 0x47;
  local_110 = (char)param_1;
  lib_dos_1000_390c(&local_116);
  if (local_118 == 0) {
    iVar1 = _fstrlen(local_108);
    iVar1 = iVar1 + 1;
    local_130 = (char *)param_2;
    param_2 = param_3 | param_2;
    uVar2 = param_3;
    if (param_2 == 0) {
      if (param_4 < iVar1) {
        param_4 = iVar1;
      }
      local_130 = (char *)lib_shi_1000_99d4(param_4);
      if (param_2 == 0 && local_130 == (char *)0x0) {
        DAT_1030_0bfe = 0xc;
        return (uint)local_130;
      }
      uVar2 = param_2;
    }
    if (iVar1 <= param_4) {
      uVar2 = lib_crt_1000_702e(local_130,uVar2,local_108);
      return uVar2;
    }
    DAT_1030_0bfe = 0x22;
  }
  else {
    DAT_1030_0bfe = 0xd;
    DAT_1030_0c0e = local_124;
  }
  return 0;
}



// ==== 1000:6bac  lib_crt_1000_6bac ====

/* [lib] classified: no specific evidence */

uint __cdecl16far lib_crt_1000_6bac(char *param_1)

{
  char *pcVar1;
  uint uVar2;
  char *pcVar3;
  bool bVar4;
  
  pcVar3 = (char *)param_1;
  bVar4 = true;
  uVar2 = 0xffff;
  do {
    if (uVar2 == 0) break;
    uVar2 = uVar2 - 1;
    pcVar1 = pcVar3;
    pcVar3 = pcVar3 + 1;
    bVar4 = *pcVar1 == '\0';
  } while (!bVar4);
  uVar2 = ~uVar2;
  if (bVar4) {
    uVar2 = uVar2 - 1;
  }
  return uVar2;
}



// ==== 1000:6bc6  lib_crt_1000_6bc6 ====

/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_6bc6(char *param_1,char *param_2)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  bool bVar9;
  
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  pcVar5 = (char *)param_2;
  bVar9 = true;
  uVar3 = 0xffff;
  pcVar6 = pcVar5;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
    bVar9 = *pcVar1 == '\0';
  } while (!bVar9);
  uVar3 = ~uVar3;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar6 = (char *)param_1;
  if (bVar9) {
    if (((ulong)param_1 & 1) != 0) {
      pcVar6 = pcVar6 + 1;
      pcVar5 = pcVar5 + 1;
      *param_1 = *param_2;
      uVar3 = uVar3 - 1;
    }
  }
  else {
    pcVar6 = pcVar6 + 2;
    pcVar5 = pcVar5 + 2;
    *(undefined2 *)param_1 = *(undefined2 *)param_2;
    uVar3 = uVar3 - 1;
  }
  for (uVar4 = uVar3 >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar6;
    pcVar6 = pcVar6 + 2;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
    pcVar2 = pcVar6;
    pcVar6 = pcVar6 + 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
    *pcVar2 = *pcVar1;
  }
  return;
}



// ==== 1000:6c02  lib_crt_1000_6c02 ====

/* [lib] classified: no specific evidence */

undefined2 * __cdecl16far lib_crt_1000_6c02(undefined2 *param_1,undefined1 param_2,uint param_3)

{
  undefined2 *puVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  undefined2 *puVar5;
  int iVar6;
  
  if (param_3 != 0) {
    iVar6 = (int)((ulong)param_1 >> 0x10);
    uVar2 = -(int)(undefined2 *)param_1;
    uVar4 = 0;
    uVar3 = param_3;
    if (uVar2 != 0) {
      uVar3 = (uVar2 - param_3 & -(uint)(uVar2 < param_3)) + param_3;
      uVar4 = param_3 - uVar3;
    }
    puVar5 = (undefined2 *)param_1;
    for (uVar2 = uVar3 >> 1; uVar2 != 0; uVar2 = uVar2 - 1) {
      puVar1 = puVar5;
      puVar5 = puVar5 + 1;
      *puVar1 = CONCAT11(param_2,param_2);
    }
    for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
      puVar1 = puVar5;
      puVar5 = (undefined2 *)((int)puVar5 + 1);
      *(undefined1 *)puVar1 = param_2;
    }
    if (uVar4 != 0) {
      for (uVar3 = uVar4 >> 1; uVar3 != 0; uVar3 = uVar3 - 1) {
        puVar1 = puVar5;
        puVar5 = puVar5 + 1;
        *puVar1 = CONCAT11(param_2,param_2);
      }
      for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
        puVar1 = puVar5;
        puVar5 = (undefined2 *)((int)puVar5 + 1);
        *(undefined1 *)puVar1 = param_2;
      }
    }
  }
  return (undefined2 *)param_1;
}



// ==== 1000:6c4a  lib_crt_1000_6c4a ====

/* [lib] classified: no specific evidence */

undefined2 * __cdecl16far lib_crt_1000_6c4a(undefined2 *param_1,undefined2 *param_2,uint param_3)

{
  undefined1 *puVar1;
  undefined2 *puVar2;
  undefined1 *puVar3;
  undefined2 *puVar4;
  undefined1 *puVar5;
  uint uVar6;
  uint uVar7;
  undefined2 *puVar8;
  undefined1 *puVar9;
  undefined2 *puVar10;
  undefined1 *puVar11;
  undefined2 *puVar12;
  int iVar13;
  int iVar14;
  long lVar15;
  
  puVar10 = (undefined2 *)param_1;
  if (param_3 != 0) {
    iVar14 = (int)((ulong)param_2 >> 0x10);
    puVar8 = (undefined2 *)param_2;
    iVar13 = (int)((ulong)param_1 >> 0x10);
    lVar15 = __aFahdiff(puVar10,iVar13,puVar8,iVar14);
    puVar12 = puVar10;
    if ((lVar15 < 0) || ((uint)((uint)lVar15 < param_3) <= (uint)((ulong)lVar15 >> 0x10))) {
      while( true ) {
        uVar6 = ~(uint)puVar12;
        uVar6 = ((param_3 - 1) - uVar6 & -(uint)(param_3 - 1 < uVar6)) + uVar6;
        uVar7 = ~(uint)puVar8;
        uVar6 = (uVar6 - uVar7 & -(uint)(uVar6 < uVar7)) + uVar7 + 1;
        param_3 = param_3 - uVar6;
        for (uVar7 = uVar6 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
          puVar4 = puVar12;
          puVar12 = puVar12 + 1;
          puVar2 = puVar8;
          puVar8 = puVar8 + 1;
          *puVar4 = *puVar2;
        }
        for (uVar6 = (uint)((uVar6 & 1) != 0); uVar6 != 0; uVar6 = uVar6 - 1) {
          puVar4 = puVar12;
          puVar12 = (undefined2 *)((int)puVar12 + 1);
          puVar2 = puVar8;
          puVar8 = (undefined2 *)((int)puVar8 + 1);
          *(undefined1 *)puVar4 = *(undefined1 *)puVar2;
        }
        if (param_3 == 0) break;
        if (puVar8 == (undefined2 *)0x0) {
          iVar14 = iVar14 + 0x6c;
        }
        if (puVar12 == (undefined2 *)0x0) {
          iVar13 = iVar13 + 0x6c;
        }
      }
    }
    else {
      uVar6 = param_3 - 1;
      puVar9 = (undefined1 *)((int)puVar8 + uVar6);
      if (CARRY2((uint)puVar8,uVar6)) {
        iVar14 = iVar14 + 0x6c;
      }
      puVar11 = (undefined1 *)((int)puVar10 + uVar6);
      if (CARRY2((uint)puVar10,uVar6)) {
        iVar13 = iVar13 + 0x6c;
      }
      while( true ) {
        puVar5 = puVar9 + ((int)(puVar11 +
                                ((int)(param_3 - 1) - (int)puVar11 &
                                -(uint)((undefined1 *)(param_3 - 1) < puVar11))) - (int)puVar9 &
                          -(uint)(puVar11 + ((int)(param_3 - 1) - (int)puVar11 &
                                            -(uint)((undefined1 *)(param_3 - 1) < puVar11)) < puVar9
                                 )) + 1;
        param_3 = param_3 - (int)puVar5;
        for (; puVar5 != (undefined1 *)0x0; puVar5 = puVar5 + -1) {
          puVar3 = puVar11;
          puVar11 = puVar11 + -1;
          puVar1 = puVar9;
          puVar9 = puVar9 + -1;
          *puVar3 = *puVar1;
        }
        if (param_3 == 0) break;
        if (puVar9 == (undefined1 *)0xffff) {
          iVar14 = iVar14 + -0x6c;
        }
        if (puVar11 == (undefined1 *)0xffff) {
          iVar13 = iVar13 + -0x6c;
        }
      }
    }
  }
  return puVar10;
}



// ==== 1000:6d14  lib_fp_1000_6d14 ====

/* [lib] classified: x87 instructions */

void lib_fp_1000_6d14(void)

{
  longdouble lVar1;
  byte bVar2;
  int in_DX;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined2 in_FPUControlWord;
  longdouble in_ST0;
  
  *(undefined2 *)(unaff_BP + -6) = in_FPUControlWord;
  *(undefined2 *)(unaff_BP + -8) = CONCAT11(0x13,*(byte *)(unaff_BP + -6) | 0x38);
  lVar1 = (longdouble)0;
  *(int *)(unaff_BP + -0x10) = in_DX;
  *(uint *)(unaff_BP + -10) =
       (uint)NAN(in_ST0) << 8 | (uint)(in_ST0 < lVar1) << 9 | (uint)(in_ST0 != lVar1) << 10 |
       (uint)(in_ST0 == lVar1) << 0xe;
  *(undefined1 *)(unaff_BP + -0x11) = 0;
  bVar2 = (char)(*(char *)(unaff_BP + -9) << 1) >> 1;
                    /* WARNING: Could not recover jumptable at 0x10006d54. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)*(undefined2 *)
             (in_DX + *(char *)(ulong)((byte)((bVar2 & 7) << 1 | (char)bVar2 < '\0') + 0xe4f) + 0x10
             ))();
  return;
}



// ==== 1000:6d56  lib_fp_1000_6d56 ====

/* [lib] classified: x87 instructions */

void lib_fp_1000_6d56(void)

{
  longdouble lVar1;
  char cVar2;
  byte bVar3;
  int in_DX;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined2 in_FPUControlWord;
  longdouble in_ST0;
  longdouble in_ST1;
  
  *(undefined2 *)(unaff_BP + -6) = in_FPUControlWord;
  *(undefined2 *)(unaff_BP + -8) = CONCAT11(0x13,*(byte *)(unaff_BP + -6) | 0x38);
  lVar1 = (longdouble)0;
  *(int *)(unaff_BP + -0x10) = in_DX;
  *(uint *)(unaff_BP + -10) =
       (uint)NAN(in_ST0) << 8 | (uint)(in_ST0 < lVar1) << 9 | (uint)(in_ST0 != lVar1) << 10 |
       (uint)(in_ST0 == lVar1) << 0xe;
  *(undefined1 *)(unaff_BP + -0x11) = 0;
  cVar2 = *(char *)(unaff_BP + -9);
  lVar1 = (longdouble)0;
  *(uint *)(unaff_BP + -10) =
       (uint)NAN(in_ST1) << 8 | (uint)(in_ST1 < lVar1) << 9 | (uint)(in_ST1 != lVar1) << 10 |
       (uint)(in_ST1 == lVar1) << 0xe;
  bVar3 = (char)(*(char *)(unaff_BP + -9) << 1) >> 1;
  cVar2 = (char)(cVar2 << 1) >> 1;
                    /* WARNING: Could not recover jumptable at 0x10006db7. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)*(undefined2 *)
             (in_DX + (char)(*(byte *)(ulong)(((byte)(cVar2 << 1 | cVar2 < '\0') & 0xf) + 0xe4f) |
                            *(char *)(ulong)((byte)((bVar3 & 7) << 1 | (char)bVar3 < '\0') + 0xe4f)
                            << 2) + 0x10))();
  return;
}



// ==== 1000:6e14  lib_fp_1000_6e14 ====

/* WARNING: Removing unreachable block (ram,0x10006e6a) */
/* WARNING: Removing unreachable block (ram,0x10006e73) */
/* [lib] classified: x87 instructions */

int lib_fp_1000_6e14(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
                    undefined2 param_5,double *param_6)

{
  int iVar1;
  undefined2 unaff_SS;
  longdouble local_c;
  
  iVar1 = lib_crt_1000_73d4(param_1,param_2,param_3,param_4,param_5,&local_c,unaff_SS);
  *param_6 = (double)local_c;
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  return iVar1;
}



// ==== 1000:6e7c  lib_crt_1000_6e7c ====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* [lib] classified: no specific evidence */

undefined2 __cdecl16far
lib_crt_1000_6e7c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  uint in_BX;
  int unaff_BP;
  undefined1 *puVar4;
  undefined1 *puVar5;
  undefined4 uVar6;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  _DAT_1030_0e74 = param_1;
  _DAT_1030_0e76 = param_2;
  DAT_1030_0e78 = param_3;
  DAT_1030_0e7a = param_4;
  uVar6 = lib_fp_1000_728e(&iStack_2);
  puVar5 = (undefined1 *)&DAT_1030_0e7c;
  puVar4 = (undefined1 *)&DAT_1030_0e75;
  for (iVar3 = (int)DAT_1030_0e74; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar2 = puVar5;
    puVar5 = puVar5 + 1;
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar2 = *puVar1;
  }
  *puVar5 = 0;
  DAT_1030_0e6a = in_BX & 0xff;
  DAT_1030_0e6c = (int)((ulong)uVar6 >> 0x10);
  DAT_1030_0e6e = (int)uVar6;
  DAT_1030_0e70 = 0xe7c;
  DAT_1030_0e72 = 0x1030;
  return 0xe6a;
}



// ==== 1000:6ed2  FUN_1000_6ed2 ====

undefined2 __cdecl16far FUN_1000_6ed2(void)

{
  return 0;
}



// ==== 1000:6eec  lib_crt_1000_6eec ====

/* [lib] classified: no specific evidence */

undefined2 __cdecl16far lib_crt_1000_6eec(void)

{
  return 0;
}



// ==== 1000:6f00  lib_crt_1000_6f00 ====

/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_6f00(void)

{
  lib_crt_1000_62cc();
  if (DAT_1030_0c4f != '\0') {
    lib_crt_1000_7678();
  }
  return;
}



// ==== 1000:702e  lib_crt_1000_702e ====

/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_702e(char *param_1,char *param_2)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  bool bVar9;
  
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  pcVar5 = (char *)param_2;
  bVar9 = true;
  uVar3 = 0xffff;
  pcVar6 = pcVar5;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
    bVar9 = *pcVar1 == '\0';
  } while (!bVar9);
  uVar3 = ~uVar3;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar6 = (char *)param_1;
  if (bVar9) {
    if (((ulong)param_1 & 1) != 0) {
      pcVar6 = pcVar6 + 1;
      pcVar5 = pcVar5 + 1;
      *param_1 = *param_2;
      uVar3 = uVar3 - 1;
    }
  }
  else {
    pcVar6 = pcVar6 + 2;
    pcVar5 = pcVar5 + 2;
    *(undefined2 *)param_1 = *(undefined2 *)param_2;
    uVar3 = uVar3 - 1;
  }
  for (uVar4 = uVar3 >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar6;
    pcVar6 = pcVar6 + 2;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
    pcVar2 = pcVar6;
    pcVar6 = pcVar6 + 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
    *pcVar2 = *pcVar1;
  }
  return;
}



// ==== 1000:706a  lib_crt_1000_706a ====

/* [lib] classified: no specific evidence */

char * __cdecl16far lib_crt_1000_706a(char *param_1,char *param_2,int param_3)

{
  char *pcVar1;
  char *pcVar2;
  char *pcVar3;
  char *pcVar4;
  undefined2 uVar5;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar3 = (char *)param_2;
  pcVar4 = (char *)param_1;
  if (param_3 != 0) {
    do {
      pcVar1 = pcVar3;
      pcVar3 = pcVar3 + 1;
      if (*pcVar1 == '\0') break;
      pcVar2 = pcVar4;
      pcVar4 = pcVar4 + 1;
      *pcVar2 = *pcVar1;
      param_3 = param_3 + -1;
    } while (param_3 != 0);
    for (; param_3 != 0; param_3 = param_3 + -1) {
      pcVar1 = pcVar4;
      pcVar4 = pcVar4 + 1;
      *pcVar1 = '\0';
    }
  }
  return (char *)param_1;
}



// ==== 1000:7094  lib_crt_1000_7094 ====

/* [lib] classified: no specific evidence */

int __cdecl16far lib_crt_1000_7094(int param_1,int param_2)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  int *piVar4;
  undefined2 uVar5;
  undefined4 local_8;
  
  local_8 = (int *)CONCAT22(DAT_1030_0c46,DAT_1030_0c44);
  if ((DAT_1030_0c46 != 0 || DAT_1030_0c44 != (int *)0x0) && (param_2 != 0 || param_1 != 0)) {
    uVar1 = _fstrlen(param_1,param_2);
    while( true ) {
      uVar5 = (undefined2)((ulong)local_8 >> 0x10);
      piVar4 = (int *)local_8;
      if (piVar4[1] == 0 && *local_8 == 0) break;
      uVar2 = _fstrlen(*local_8,piVar4[1]);
      if (((uVar1 < uVar2) && (*(char *)((int)*(undefined4 *)local_8 + uVar1) == '=')) &&
         (iVar3 = lib_crt_1000_763c(*local_8,piVar4[1],param_1,param_2,uVar1), iVar3 == 0)) {
        return *local_8 + uVar1 + 1;
      }
      local_8 = (int *)CONCAT22(uVar5,piVar4 + 2);
    }
  }
  return 0;
}



// ==== 1000:7130  lib_crt_1000_7130 ====

/* [lib] classified: no specific evidence */

undefined2 __cdecl16far lib_crt_1000_7130(int param_1)

{
  int iVar1;
  
  if ((param_1 < 0) || (DAT_1030_0c14 <= param_1)) {
    DAT_1030_0bfe = 9;
    return 0xffff;
  }
  if (((DAT_1030_0de4 != 0) && ((DAT_1030_0c10 <= param_1 || (param_1 < 3)))) ||
     (CONCAT11(DAT_1030_0c09,DAT_1030_0c08) < 0x31e)) {
    return 0;
  }
  if ((*(byte *)(param_1 + 0xc16) & 1) != 0) {
    iVar1 = lib_dos_1000_76b8();
    if (iVar1 == 0) {
      return 0;
    }
    DAT_1030_0c0e = iVar1;
  }
  DAT_1030_0bfe = 9;
  return 0xffff;
}



// ==== 1000:71a0  lib_crt_1000_71a0 ====

/* [lib] classified: no specific evidence */

undefined4 __stdcall16far lib_crt_1000_71a0(uint param_1,uint param_2,uint param_3,uint param_4)

{
  ulong uVar1;
  long lVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  bool bVar11;
  bool bVar12;
  
  bVar12 = (int)param_2 < 0;
  if (bVar12) {
    bVar11 = param_1 != 0;
    param_1 = -param_1;
    param_2 = -(uint)bVar11 - param_2;
  }
  uVar10 = (uint)bVar12;
  if ((int)param_4 < 0) {
    bVar12 = param_3 != 0;
    param_3 = -param_3;
    param_4 = -(uint)bVar12 - param_4;
  }
  if (param_4 == 0) {
    iVar6 = (int)(((ulong)param_2 % (ulong)param_3 << 0x10 | (ulong)param_1) % (ulong)param_3);
    iVar7 = 0;
    if ((int)(uVar10 - 1) < 0) goto LAB_1000_723a;
  }
  else {
    uVar5 = param_1;
    uVar4 = param_3;
    uVar8 = param_2;
    uVar9 = param_4;
    do {
      uVar3 = uVar9 & 1;
      uVar9 = uVar9 >> 1;
      uVar4 = (uint)(CONCAT12(uVar3 != 0,uVar4) >> 1);
      uVar3 = uVar8 & 1;
      uVar8 = uVar8 >> 1;
      uVar5 = (uint)(CONCAT12(uVar3 != 0,uVar5) >> 1);
    } while (uVar9 != 0);
    uVar1 = CONCAT22(uVar8,uVar5) / (ulong)uVar4;
    uVar4 = (int)uVar1 * param_4;
    lVar2 = (uVar1 & 0xffff) * (ulong)param_3;
    uVar8 = (uint)((ulong)lVar2 >> 0x10);
    uVar5 = (uint)lVar2;
    uVar9 = uVar8 + uVar4;
    if (((CARRY2(uVar8,uVar4)) || (param_2 < uVar9)) || ((param_2 <= uVar9 && (param_1 < uVar5)))) {
      bVar12 = uVar5 < param_3;
      uVar5 = uVar5 - param_3;
      uVar9 = (uVar9 - param_4) - (uint)bVar12;
    }
    iVar6 = uVar5 - param_1;
    iVar7 = (uVar9 - param_2) - (uint)(uVar5 < param_1);
    if (-1 < (int)(uVar10 - 1)) goto LAB_1000_723a;
  }
  bVar12 = iVar6 != 0;
  iVar6 = -iVar6;
  iVar7 = -(uint)bVar12 - iVar7;
LAB_1000_723a:
  return CONCAT22(iVar7,iVar6);
}



// ==== 1000:728e  lib_fp_1000_728e ====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* [lib] classified: x87 instructions */

undefined4 __cdecl16near lib_fp_1000_728e(void)

{
  undefined2 *puVar1;
  char *pcVar2;
  double *pdVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  ulong uVar8;
  ulong uVar9;
  ulong uVar10;
  ulong uVar11;
  long lVar12;
  bool bVar13;
  unkbyte10 Var14;
  unkbyte10 Var15;
  char *pcVar16;
  byte bVar17;
  int iVar18;
  uint uVar19;
  int iVar20;
  int iVar21;
  uint uVar22;
  uint uVar23;
  undefined2 uVar24;
  uint uVar25;
  uint uVar26;
  uint uVar27;
  undefined2 *unaff_SI;
  uint uVar28;
  uint uVar29;
  double *pdVar30;
  char *pcVar31;
  bool bVar32;
  bool bVar33;
  bool bVar34;
  undefined2 in_FPUControlWord;
  longdouble lVar35;
  
  pdVar30 = (double *)&DAT_1030_0ea0;
  for (iVar18 = 4; Var14 = _DAT_1030_0ea0, iVar18 != 0; iVar18 = iVar18 + -1) {
    pdVar3 = pdVar30;
    pdVar30 = (double *)((int)pdVar30 + 2);
    puVar1 = unaff_SI;
    unaff_SI = unaff_SI + 1;
    *(undefined2 *)pdVar3 = *puVar1;
  }
  uVar19 = DAT_1030_0ea0._6_2_;
  DAT_1030_0ea0._0_3_ = CONCAT12(DAT_1030_0ea0._7_1_,DAT_1030_0ea0._0_2_) & 0x7fffff;
  _DAT_1030_0ea0 = (longdouble)CONCAT23(DAT_1030_0ea8,DAT_1030_0ea0._0_3_);
  Var15 = _DAT_1030_0ea0;
  uVar24 = 0x20;
  DAT_1030_0ea0._2_2_ = SUB102(Var15,2);
  DAT_1030_0ea0._4_2_ = (uint)((unkuint10)Var14 >> 0x48);
  if ((DAT_1030_0ea0._0_2_ == 0 && DAT_1030_0ea0._2_2_ == 0) && DAT_1030_0ea0._4_2_ == 0) {
    DAT_1030_0eac = 0x3001;
    _DAT_1030_0ea0 = (longdouble)Var15;
    return 1;
  }
  if ((int)uVar19 < 0) {
    uVar24 = 0x2d;
  }
  if ((~uVar19 & 0x7ff0) == 0) {
    _DAT_1030_0ea0 = (longdouble)Var15;
    return 0x10000;
  }
  DAT_1030_0ed9 = (undefined1)in_FPUControlWord;
  DAT_1030_0edb._0_1_ = DAT_1030_0ed9;
  DAT_1030_0ea0 = (double)Var15;
  lVar35 = (longdouble)DAT_1030_0ea0;
  DAT_1030_0ea0._7_1_ = (byte)((unkuint10)lVar35 >> 0x38);
  DAT_1030_0ea8 = (uint)((unkuint10)lVar35 >> 0x40);
  lVar12 = (ulong)DAT_1030_0ea8 * 0x4d10 + (ulong)((DAT_1030_0ea8 >> 8) * 0x4d);
  uVar19 = (uint)lVar12;
  iVar18 = ((int)((ulong)lVar12 >> 0x10) + (uint)CARRY2(uVar19,(uint)DAT_1030_0ea0._7_1_ * 0x9a) +
           -0x1343) -
           (uint)((char *)(uVar19 + (uint)DAT_1030_0ea0._7_1_ * 0x9a) <
                 (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 0xc);
  _DAT_1030_0ea0 = lVar35;
  _DAT_1030_0ed9 = in_FPUControlWord;
  lib_fp_1000_7858(iVar18,uVar24);
  DAT_1030_0ed7 =
       (uint)(_DAT_1000_7240 < lVar35) << 8 | (uint)(NAN(_DAT_1000_7240) || NAN(lVar35)) << 10 |
       (uint)(_DAT_1000_7240 == lVar35) << 0xe;
  if (_DAT_1000_7240 < lVar35 || (_DAT_1000_7240 == lVar35) != 0) {
    iVar18 = iVar18 + 1;
    lVar35 = _DAT_1000_724a * lVar35;
  }
  DAT_1030_0ea0._0_2_ = SUB102(lVar35,0);
  DAT_1030_0ea0._2_2_ = (uint)((unkuint10)lVar35 >> 0x10);
  DAT_1030_0ea0._4_2_ = (uint)((unkuint10)lVar35 >> 0x20);
  DAT_1030_0ea0._6_2_ = (uint)((unkuint10)lVar35 >> 0x30);
  DAT_1030_0ea8 = (uint)((unkuint10)lVar35 >> 0x40);
  bVar32 = false;
  bVar17 = 0;
  for (iVar20 = -(DAT_1030_0ea8 + 0xc002); iVar20 != 0; iVar20 = iVar20 + -1) {
    uVar19 = DAT_1030_0ea0._6_2_ & 1;
    DAT_1030_0ea0._6_2_ = DAT_1030_0ea0._6_2_ >> 1;
    bVar32 = (bVar17 & 1) != 0;
    bVar17 = (byte)(CONCAT11((DAT_1030_0ea0._0_2_ & 1) != 0,bVar17) >> 1);
    DAT_1030_0ea0._0_2_ = (uint)(CONCAT12((DAT_1030_0ea0._2_2_ & 1) != 0,DAT_1030_0ea0._0_2_) >> 1);
    DAT_1030_0ea0._2_2_ = (uint)(CONCAT12((DAT_1030_0ea0._4_2_ & 1) != 0,DAT_1030_0ea0._2_2_) >> 1);
    DAT_1030_0ea0._4_2_ = (uint)(CONCAT12(uVar19 != 0,DAT_1030_0ea0._4_2_) >> 1);
  }
  uVar28 = DAT_1030_0ea0._0_2_ + 0x39a + (uint)bVar32;
  uVar19 = (uint)(0xfc65 < DAT_1030_0ea0._0_2_ || CARRY2(DAT_1030_0ea0._0_2_ + 0x39a,(uint)bVar32));
  uVar26 = DAT_1030_0ea0._2_2_ + uVar19;
  uVar19 = (uint)CARRY2(DAT_1030_0ea0._2_2_,uVar19);
  uVar22 = DAT_1030_0ea0._4_2_ + uVar19;
  uVar19 = DAT_1030_0ea0._6_2_ + CARRY2(DAT_1030_0ea0._4_2_,uVar19);
  iVar20 = 0x10;
  pcVar16 = (char *)((int)(undefined2 *)&DAT_1030_0eac + 1);
  _DAT_1030_0ea0 = lVar35;
  do {
    pcVar31 = pcVar16;
    iVar21 = iVar20;
    bVar33 = (int)((uint)bVar17 << 8) < 0;
    uVar8 = (ulong)CONCAT12(bVar33,uVar28) << 1;
    bVar32 = (uVar8 & 0x10000) != 0;
    uVar9 = (ulong)CONCAT12(bVar32,uVar26) << 1;
    bVar34 = (uVar9 & 0x10000) != 0;
    uVar10 = (ulong)CONCAT12(bVar34,uVar22) << 1;
    bVar13 = (uVar10 & 0x10000) != 0;
    uVar11 = (ulong)CONCAT12(bVar13,uVar19) << 1;
    uVar29 = (uint)((uVar8 & 0xffff | (ulong)bVar33) << 1) | (uint)((char)(bVar17 << 1) < '\0');
    uVar27 = (uint)((uVar9 & 0xffff | (ulong)bVar32) << 1) | (uint)((uVar8 & 0x8000) != 0);
    uVar23 = (uint)((uVar10 & 0xffff | (ulong)bVar34) << 1) | (uint)((uVar9 & 0x8000) != 0);
    uVar25 = (uint)((uVar11 & 0xffff | (ulong)bVar13) << 1) | (uint)((uVar10 & 0x8000) != 0);
    uVar4 = (uint)CARRY1(bVar17 * '\x04',bVar17);
    uVar5 = uVar29 + uVar28;
    uVar29 = (uint)(CARRY2(uVar29,uVar28) || CARRY2(uVar5,uVar4));
    uVar6 = uVar27 + uVar26;
    uVar27 = (uint)(CARRY2(uVar27,uVar26) || CARRY2(uVar6,uVar29));
    uVar7 = uVar23 + uVar22;
    uVar23 = (uint)(CARRY2(uVar23,uVar22) || CARRY2(uVar7,uVar27));
    bVar34 = CARRY2(uVar25,uVar19);
    uVar25 = uVar25 + uVar19;
    bVar32 = (char)(bVar17 * '\x05') < '\0';
    bVar17 = bVar17 * '\n';
    uVar8 = (ulong)CONCAT12(bVar32,uVar5 + uVar4) << 1;
    uVar28 = (uint)uVar8 | (uint)bVar32;
    bVar32 = (uVar8 & 0x10000) != 0;
    uVar8 = (ulong)CONCAT12(bVar32,uVar6 + uVar29) << 1;
    uVar26 = (uint)uVar8 | (uint)bVar32;
    bVar32 = (uVar8 & 0x10000) != 0;
    uVar8 = (ulong)CONCAT12(bVar32,uVar7 + uVar27) << 1;
    uVar22 = (uint)uVar8 | (uint)bVar32;
    bVar32 = (uVar8 & 0x10000) != 0;
    uVar8 = (ulong)CONCAT12(bVar32,uVar25 + uVar23) << 1;
    uVar19 = (uint)uVar8 | (uint)bVar32;
    *pcVar31 = (((((uVar11 & 0x10000) != 0) << 1 | (uVar11 & 0x8000) != 0) +
                (bVar34 || CARRY2(uVar25,uVar23))) * '\x02' | (uVar8 & 0x10000) != 0) + 0x30;
    iVar20 = iVar21 + -1;
    pcVar16 = pcVar31 + 1;
  } while (iVar20 != 0);
  iVar21 = iVar21 + -2;
  do {
    if (iVar21 == 0) break;
    iVar21 = iVar21 + -1;
    pcVar2 = pcVar31;
    pcVar31 = pcVar31 + -1;
  } while (*pcVar2 == '0');
  DAT_1030_0eac = CONCAT11(DAT_1030_0eac._1_1_,(char)iVar21 + '\x12');
  return CONCAT22(iVar18,1);
}



// ==== 1000:73d4  lib_crt_1000_73d4 ====

/* [lib] classified: no specific evidence */

uint lib_crt_1000_73d4(undefined2 param_1,byte *param_2,int *param_3,uint *param_4)

{
  byte *pbVar1;
  char *pcVar2;
  uint *puVar3;
  bool bVar4;
  int iVar5;
  byte bVar6;
  uint uVar7;
  uint uVar8;
  byte *pbVar9;
  char *pcVar10;
  byte *pbVar11;
  uint *puVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  int iVar14;
  bool bVar15;
  char local_36 [26];
  uint local_1c;
  uint local_1a;
  int local_18;
  uint local_16;
  byte *local_14;
  int local_12;
  uint local_10;
  uint local_e;
  uint local_c;
  uint local_a;
  uint local_8;
  uint local_6;
  uint local_4;
  
  iVar14 = (int)((ulong)param_2 >> 0x10);
  local_14 = (byte *)param_2;
  local_10 = 0;
  local_12 = iVar14;
  local_16 = 0;
  local_1a = 0;
  local_18 = 0;
  local_1c = 0x19;
  pcVar10 = local_36;
  pbVar11 = local_14;
  do {
    do {
      pbVar9 = pbVar11;
      pbVar11 = pbVar9 + 1;
      bVar6 = *pbVar9;
    } while (bVar6 == 0x20);
  } while (((bVar6 == 9) || (bVar6 == 10)) || (bVar6 == 0xd));
  puVar12 = (uint *)param_4;
  uVar13 = (undefined2)((ulong)param_4 >> 0x10);
  if (bVar6 != 0) {
    if (bVar6 == 0x2b) {
LAB_1000_7423:
      pbVar1 = pbVar11;
      pbVar11 = pbVar9 + 2;
      bVar6 = *pbVar1;
    }
    else if (bVar6 == 0x2d) {
      local_16 = 0x8000;
      goto LAB_1000_7423;
    }
    if ((0x2f < bVar6) && (bVar6 < 0x3a)) {
      while (bVar6 == 0x30) {
        pbVar1 = pbVar11;
        pbVar11 = pbVar11 + 1;
        bVar6 = *pbVar1;
      }
      if (bVar6 != 0) {
        iVar5 = local_18;
        if (bVar6 != 0x2e) {
          while ((0x2f < bVar6 && (bVar6 < 0x3a))) {
            pcVar2 = pcVar10;
            pcVar10 = pcVar10 + 1;
            *pcVar2 = bVar6 - 0x30;
            local_1c = local_1c + -1;
            iVar5 = local_18;
            if (local_1c == 0) goto LAB_1000_7471;
            pbVar1 = pbVar11;
            pbVar11 = pbVar11 + 1;
            bVar6 = *pbVar1;
          }
          if (bVar6 == 0x2e) {
            do {
              pbVar1 = pbVar11;
              pbVar11 = pbVar11 + 1;
              bVar6 = *pbVar1;
LAB_1000_748b:
              if ((bVar6 < 0x30) || (0x39 < bVar6)) goto LAB_1000_74a7;
              pcVar2 = pcVar10;
              pcVar10 = pcVar10 + 1;
              *pcVar2 = bVar6 - 0x30;
              local_18 = local_18 + -1;
              local_1c = local_1c + -1;
            } while (local_1c != 0);
            goto LAB_1000_749e;
          }
          goto LAB_1000_74a7;
        }
        do {
          local_18 = iVar5;
          bVar6 = *pbVar11;
LAB_1000_7450:
          pbVar11 = pbVar11 + 1;
          iVar5 = local_18 + -1;
        } while (bVar6 == 0x30);
        if (bVar6 != 0) goto LAB_1000_748b;
      }
      local_14 = pbVar11 + -1;
      goto LAB_1000_7609;
    }
    if ((bVar6 == 0x2e) && ((bVar6 = *pbVar11, 0x2f < bVar6 && (bVar6 < 0x3a)))) goto LAB_1000_7450;
  }
  local_10 = 4;
  goto LAB_1000_7609;
  while (iVar5 = local_18 + 1, bVar6 < 0x3a) {
LAB_1000_7471:
    local_18 = iVar5;
    pbVar1 = pbVar11;
    pbVar11 = pbVar11 + 1;
    bVar6 = *pbVar1;
    if (bVar6 < 0x30) break;
  }
  if (bVar6 == 0x2e) {
LAB_1000_749e:
    do {
      pbVar1 = pbVar11;
      pbVar11 = pbVar11 + 1;
      bVar6 = *pbVar1;
      if (bVar6 < 0x30) break;
    } while (bVar6 < 0x3a);
  }
LAB_1000_74a7:
  local_1c = 0x19 - local_1c;
  local_14 = pbVar11 + -1;
  if ((((bVar6 == 0x45) || (bVar6 == 0x65)) || (bVar6 == 0x44)) || (bVar6 == 100)) {
    pbVar9 = pbVar11 + 1;
    bVar6 = *pbVar11;
    if (bVar6 == 0x2b) {
LAB_1000_74d6:
      pbVar1 = pbVar9;
      pbVar9 = pbVar11 + 2;
      bVar6 = *pbVar1;
    }
    else if (bVar6 == 0x2d) {
      local_1a = 0xffff;
      goto LAB_1000_74d6;
    }
    if ((0x2f < bVar6) && (bVar6 < 0x3a)) {
      uVar7 = bVar6 - 0x30;
      uVar8 = uVar7;
      do {
        pbVar1 = pbVar9;
        pbVar9 = pbVar9 + 1;
        bVar6 = *pbVar1;
        if ((bVar6 < 0x30) || (0x39 < bVar6)) goto LAB_1000_750d;
        if (0x666 < uVar8) break;
        uVar7 = CONCAT11((char)(uVar7 >> 8),bVar6 - 0x30) + uVar8 * 2;
        uVar8 = uVar8 * 8 + uVar7;
      } while (-1 < (int)uVar8);
      uVar8 = 0x3fff;
      do {
        pbVar1 = pbVar9;
        pbVar9 = pbVar9 + 1;
        if (*pbVar1 < 0x30) break;
      } while (*pbVar1 < 0x3a);
LAB_1000_750d:
      local_18 = local_18 + ((uVar8 ^ local_1a) - local_1a);
      local_14 = pbVar9 + -1;
    }
  }
  if (local_1c != 0) {
    *pcVar10 = '\0';
    pbVar11 = (byte *)(pcVar10 + -1);
    if (local_1c < 0x19) {
      if (local_18 != 0) goto LAB_1000_7554;
    }
    else {
      bVar6 = *pbVar11;
      *pbVar11 = 0;
      local_1c = local_1c - 1;
      local_18 = local_18 + 1;
      pbVar11 = (byte *)(pcVar10 + -2);
      if (bVar6 < 5) {
LAB_1000_7554:
        for (; *pbVar11 == 0; pbVar11 = pbVar11 + -1) {
          local_1c = local_1c - 1;
          local_18 = local_18 + 1;
        }
      }
      else {
        *pbVar11 = *pbVar11 + 1;
      }
    }
    lib_crt_1000_7da8(&local_e,local_1c,local_36,unaff_SS);
    if (local_18 == 0) {
LAB_1000_758e:
      if ((0x7fff < local_e) && ((0x8000 < local_e || ((local_c & 1) != 0)))) {
        bVar15 = 0xfffe < local_c;
        local_c = local_c + 1;
        bVar4 = CARRY2(local_a,(uint)bVar15);
        local_a = local_a + bVar15;
        uVar8 = (uint)bVar4;
        bVar4 = CARRY2(local_8,uVar8);
        local_8 = local_8 + uVar8;
        uVar8 = (uint)bVar4;
        bVar4 = CARRY2(local_6,uVar8);
        local_6 = local_6 + uVar8;
        if (bVar4) {
          local_6 = local_6 | 0x8000;
          local_4 = local_4 + 1;
        }
      }
      if (local_4 < 0x7fff) {
        if ((local_4 != 0) || (((local_6 != 0 || local_8 != 0) || local_a != 0) || local_c != 0)) {
          puVar12[3] = local_6;
          puVar12[2] = local_8;
          puVar12[1] = local_a;
          *param_4 = local_c;
          puVar12[4] = local_4 | local_16;
          goto LAB_1000_75eb;
        }
LAB_1000_7615:
        local_10 = local_10 | 1;
        goto LAB_1000_7609;
      }
    }
    else if (local_18 < 0x1450) {
      if (-0x1450 < local_18) {
        lib_fp_1000_7b4e(param_1,local_18,&local_e,unaff_SS);
        goto LAB_1000_758e;
      }
      goto LAB_1000_7615;
    }
    local_10 = local_10 | 2;
    puVar12[4] = local_16 | 0x7fff;
    puVar12[3] = 0x8000;
    puVar12[2] = 0;
    puVar12[1] = 0;
    *param_4 = 0;
    goto LAB_1000_75eb;
  }
LAB_1000_7609:
  for (iVar14 = 5; iVar14 != 0; iVar14 = iVar14 + -1) {
    puVar3 = puVar12;
    puVar12 = puVar12 + 1;
    *puVar3 = 0;
  }
LAB_1000_75eb:
  *param_3 = (int)local_14;
  ((int *)param_3)[1] = local_12;
  return local_10;
}



// ==== 1000:763c  lib_crt_1000_763c ====

/* [lib] classified: no specific evidence */

uint __cdecl16far lib_crt_1000_763c(char *param_1,char *param_2,int param_3)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar4 = 0;
  if (param_3 != 0) {
    uVar7 = (undefined2)((ulong)param_1 >> 0x10);
    pcVar6 = (char *)param_1;
    iVar3 = param_3;
    pcVar5 = pcVar6;
    do {
      if (iVar3 == 0) break;
      iVar3 = iVar3 + -1;
      pcVar1 = pcVar5;
      pcVar5 = pcVar5 + 1;
    } while (*pcVar1 != '\0');
    param_3 = param_3 - iVar3;
    uVar8 = (undefined2)((ulong)param_2 >> 0x10);
    pcVar5 = (char *)param_2;
    do {
      if (param_3 == 0) break;
      param_3 = param_3 + -1;
      pcVar2 = pcVar6;
      pcVar6 = pcVar6 + 1;
      pcVar1 = pcVar5;
      pcVar5 = pcVar5 + 1;
    } while (*pcVar1 == *pcVar2);
    uVar4 = 0;
    if ((byte)pcVar5[-1] <= (byte)pcVar6[-1]) {
      if (pcVar5[-1] == pcVar6[-1]) {
        return 0;
      }
      uVar4 = 0xfffe;
    }
    uVar4 = ~uVar4;
  }
  return uVar4;
}



// ==== 1000:7678  lib_crt_1000_7678 ====

/* [lib] classified: no specific evidence */

int __cdecl16far lib_crt_1000_7678(void)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  
  iVar3 = 0;
  if (DAT_1030_0de4 == 0) {
    uVar2 = 0xf0c;
  }
  else {
    uVar2 = 0xf30;
  }
  for (; uVar2 <= DAT_1030_0dea; uVar2 = uVar2 + 0xc) {
    iVar1 = lib_crt_1000_7e62(uVar2,0x1030);
    if (iVar1 != -1) {
      iVar3 = iVar3 + 1;
    }
  }
  return iVar3;
}



// ==== 1000:76b8  lib_dos_1000_76b8 ====

/* WARNING: Removing unreachable block (ram,0x100076d0) */
/* [lib] classified: DOS calls */

void lib_dos_1000_76b8(void)

{
  code *pcVar1;
  int unaff_BP;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)(unaff_BP + 1);
  lib_crt_1000_2e73();
  return;
}



// ==== 1000:7858  lib_fp_1000_7858 ====

/* [lib] classified: x87 instructions */

void __cdecl16near lib_fp_1000_7858(void)

{
  uint uVar1;
  uint unaff_DI;
  uint uVar2;
  uint uStack_2;
  
  if ((int)unaff_DI < 0) {
    unaff_DI = -unaff_DI;
  }
  uStack_2 = unaff_DI;
  while( true ) {
    if (uStack_2 == 0) break;
    uVar2 = uStack_2 >> 3;
    uVar1 = uStack_2 & 7;
    uStack_2 = uVar2;
    if (uVar1 != 0) {
    }
  }
  return;
}



// ==== 1000:7b4e  lib_fp_1000_7b4e ====

/* [lib] classified: x87 instructions */

void lib_fp_1000_7b4e(int param_1,uint param_2,undefined2 *param_3)

{
  uint uVar1;
  undefined2 uVar2;
  unkbyte10 in_ST0;
  uint uStack_e;
  code *local_8;
  
  if (param_2 != 0) {
    if ((int)param_2 < 0) {
      param_2 = -param_2;
    }
    local_8 = (code *)0x7bec;
    uVar2 = (undefined2)((ulong)param_3 >> 0x10);
    if (param_1 == 0) {
      local_8 = (code *)0x7be2;
      in_ST0 = *(unkbyte10 *)((undefined2 *)param_3 + 1);
    }
    uStack_e = param_2;
    while( true ) {
      if (uStack_e == 0) break;
      uVar1 = uStack_e & 7;
      uStack_e = uStack_e >> 3;
      if (uVar1 != 0) {
                    /* WARNING: Could not recover jumptable at 0x10007bb8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        (*local_8)();
        return;
      }
    }
    if (param_1 == 0) {
      *(unkbyte10 *)((undefined2 *)param_3 + 1) = in_ST0;
      *param_3 = 0;
    }
  }
  return;
}



// ==== 1000:7da8  lib_crt_1000_7da8 ====

/* [lib] classified: no specific evidence */

uint * lib_crt_1000_7da8(uint *param_1,int param_2,byte *param_3)

{
  uint uVar1;
  ulong uVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  byte bVar7;
  byte bVar9;
  uint uVar8;
  uint uVar10;
  uint uVar11;
  byte *pbVar12;
  uint uVar13;
  uint uVar14;
  undefined2 unaff_SS;
  bool bVar15;
  bool bVar16;
  bool bVar17;
  undefined4 uVar18;
  int local_e;
  
  local_e = param_2;
  pbVar12 = (byte *)param_3;
  uVar3 = 0;
  uVar14 = 0;
  uVar10 = 0;
  uVar5 = 0;
  uVar8 = (uint)*param_3;
  while( true ) {
    pbVar12 = pbVar12 + 1;
    local_e = local_e + -1;
    if (local_e == 0) break;
    uVar13 = uVar5;
    uVar6 = uVar10;
    lib_crt_1000_7e56();
    uVar18 = lib_crt_1000_7e56();
    uVar8 = (uint)CARRY2((uint)((ulong)uVar18 >> 0x10),uVar8);
    uVar4 = uVar13 + uVar5 + uVar8;
    uVar13 = (uint)(CARRY2(uVar13,uVar5) || CARRY2(uVar13 + uVar5,uVar8));
    bVar17 = CARRY2(uVar6,uVar10);
    uVar6 = uVar6 + uVar10;
    uVar11 = uVar6 + uVar13;
    bVar15 = CARRY2((uint)uVar18,uVar3);
    uVar1 = (uint)uVar18 + uVar3;
    uVar18 = lib_crt_1000_7e56();
    bVar7 = (byte)((ulong)uVar18 >> 0x10);
    bVar16 = CARRY1(bVar7,*pbVar12);
    bVar9 = (byte)((ulong)uVar18 >> 0x18);
    uVar8 = CONCAT11(bVar9 + bVar16,bVar7 + *pbVar12);
    uVar10 = (uint)CARRY1(bVar9,bVar16);
    uVar5 = uVar4 + uVar10;
    uVar3 = (uint)CARRY2(uVar4,uVar10);
    uVar10 = uVar11 + uVar3;
    uVar4 = (uint)CARRY2(uVar11,uVar3);
    uVar3 = (uint)uVar18 + uVar4;
    uVar14 = uVar14 * 2 + (uint)(bVar15 || CARRY2(uVar1,(uint)(bVar17 || CARRY2(uVar6,uVar13)))) +
             (uint)CARRY2((uint)uVar18,uVar4);
  }
  uVar13 = 0x404e;
  while (uVar6 = uVar5, uVar4 = uVar3, uVar14 == 0) {
    uVar13 = uVar13 - 0x10;
    uVar3 = uVar10;
    uVar5 = uVar8;
    uVar8 = 0;
    uVar10 = uVar6;
    uVar14 = uVar4;
  }
  for (; -1 < (int)uVar14; uVar14 = uVar14 << 1 | (uint)((uVar2 & 0x10000) != 0)) {
    bVar17 = (int)uVar8 < 0;
    uVar8 = uVar8 << 1;
    uVar2 = (ulong)CONCAT12(bVar17,uVar6) << 1;
    uVar6 = (uint)uVar2 | (uint)bVar17;
    bVar17 = (uVar2 & 0x10000) != 0;
    uVar2 = (ulong)CONCAT12(bVar17,uVar10) << 1;
    uVar10 = (uint)uVar2 | (uint)bVar17;
    bVar17 = (uVar2 & 0x10000) != 0;
    uVar2 = (ulong)CONCAT12(bVar17,uVar4) << 1;
    uVar4 = (uint)uVar2 | (uint)bVar17;
    uVar13 = uVar13 - 1;
  }
  param_1[5] = uVar13;
  param_1[4] = uVar14;
  param_1[3] = uVar4;
  param_1[2] = uVar10;
  param_1[1] = uVar6;
  *param_1 = uVar8;
  return param_1;
}



// ==== 1000:7e56  lib_crt_1000_7e56 ====

/* [lib] classified: no specific evidence */

undefined4 __cdecl16near lib_crt_1000_7e56(void)

{
  int in_AX;
  int in_DX;
  uint in_BX;
  
  return CONCAT22(in_DX << 1,in_AX << 1 | (uint)((in_BX & 0x8000) != 0));
}



// ==== 1000:7e62  lib_crt_1000_7e62 ====

/* [lib] classified: no specific evidence */

undefined2 __cdecl16far lib_crt_1000_7e62(int param_1)

{
  bool bVar1;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 *local_14;
  char local_10;
  undefined1 uStack_f;
  undefined1 local_e [8];
  int local_6;
  undefined2 local_4;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  local_4 = 0x1030;
  uVar3 = 0xffff;
  if ((*(byte *)(param_1 + 10) & 0x40) != 0) {
    *(undefined1 *)(param_1 + 10) = 0;
    return 0xffff;
  }
  if ((*(byte *)(param_1 + 10) & 0x83) == 0) goto LAB_1000_7f54;
  uVar3 = lib_crt_1000_624c(param_1,0x1030);
  local_6 = *(int *)(param_1 + 0xf4);
  lib_crt_1000_7f64(param_1,0x1030);
  if (DAT_1030_0c10 < (int)(uint)*(byte *)(param_1 + 0xb)) {
    iVar2 = crt_FatalThunk();
    if (iVar2 < 0) goto LAB_1000_7ecc;
LAB_1000_7ee4:
    bVar1 = false;
  }
  else {
    iVar2 = _close();
    if (-1 < iVar2) goto LAB_1000_7ee4;
LAB_1000_7ecc:
    bVar1 = true;
  }
  if (!bVar1) {
    if (local_6 == 0) goto LAB_1000_7f54;
    lib_crt_1000_702e(&local_10);
    local_14 = local_e;
    if (local_10 == '\\') {
      local_14 = &uStack_f;
    }
    else {
      lib_crt_1000_7f9c(&local_10);
    }
    lib_crt_1000_7ff0(local_6,local_14,unaff_SS,10);
    iVar2 = _unlink(0x1000,&local_10);
    if (iVar2 == 0) goto LAB_1000_7f54;
  }
  uVar3 = 0xffff;
LAB_1000_7f54:
  *(undefined1 *)(param_1 + 10) = 0;
  return uVar3;
}



// ==== 1000:7f64  lib_crt_1000_7f64 ====

/* [lib] classified: no specific evidence */

void __cdecl16near lib_crt_1000_7f64(undefined2 *param_1)

{
  if (((*(byte *)(param_1 + 5) & 0x83) != 0) && ((*(byte *)(param_1 + 5) & 8) != 0)) {
    lib_shi_1000_9a04(param_1[3],param_1[4]);
    *(byte *)(param_1 + 5) = *(byte *)(param_1 + 5) & 0xf7;
    param_1[3] = 0;
    param_1[4] = 0;
    *param_1 = 0;
    param_1[1] = 0;
    param_1[2] = 0;
  }
  return;
}



// ==== 1000:7f9c  lib_crt_1000_7f9c ====

/* [lib] classified: no specific evidence */

char * __cdecl16far lib_crt_1000_7f9c(char *param_1,char *param_2)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  char *pcVar6;
  char *pcVar7;
  char *pcVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  bool bVar11;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  bVar11 = true;
  iVar3 = -1;
  pcVar6 = (char *)param_1;
  do {
    if (iVar3 == 0) break;
    iVar3 = iVar3 + -1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
    bVar11 = *pcVar1 == '\0';
  } while (!bVar11);
  pcVar8 = pcVar6 + -1;
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  pcVar7 = (char *)param_2;
  uVar4 = 0xffff;
  do {
    if (uVar4 == 0) break;
    uVar4 = uVar4 - 1;
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 1;
    bVar11 = *pcVar1 == '\0';
  } while (!bVar11);
  uVar4 = ~uVar4;
  if (!bVar11) {
    pcVar7 = pcVar7 + -uVar4;
    uVar4 = uVar4 + 1;
  }
  pcVar7 = pcVar7 + -uVar4;
  if (uVar4 == 0) {
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 2;
    *(undefined2 *)pcVar8 = *(undefined2 *)pcVar1;
    uVar4 = 0xfffe;
    pcVar8 = pcVar6 + 1;
  }
  else if (((uint)pcVar7 & 1) != 0) {
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 1;
    *pcVar8 = *pcVar1;
    uVar4 = uVar4 - 1;
    pcVar8 = pcVar6;
  }
  for (uVar5 = uVar4 >> 1; uVar5 != 0; uVar5 = uVar5 - 1) {
    pcVar2 = pcVar8;
    pcVar8 = pcVar8 + 2;
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar8;
    pcVar8 = pcVar8 + 1;
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 1;
    *pcVar2 = *pcVar1;
  }
  return (char *)param_1;
}



// ==== 1000:7ff0  lib_crt_1000_7ff0 ====

/* [lib] classified: no specific evidence */

byte * __cdecl16far lib_crt_1000_7ff0(int param_1,byte *param_2,uint param_3)

{
  ulong uVar1;
  char cVar3;
  byte bVar2;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  byte *pbVar7;
  byte *pbVar8;
  byte *pbVar9;
  byte *pbVar10;
  undefined2 uVar11;
  bool bVar12;
  
  uVar5 = 0;
  pbVar8 = (byte *)param_2;
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  pbVar9 = pbVar8;
  pbVar7 = pbVar8;
  if ((param_3 == 10) && (uVar5 = param_1 >> 0xf, (int)uVar5 < 0)) {
    pbVar9 = pbVar8 + 1;
    *param_2 = 0x2d;
    bVar12 = param_1 != 0;
    param_1 = -param_1;
    uVar5 = -(uVar5 + bVar12);
    pbVar7 = pbVar9;
  }
  do {
    uVar6 = 0;
    uVar4 = uVar5;
    if (uVar5 != 0) {
      uVar4 = uVar5 / param_3;
      uVar6 = uVar5 % param_3;
    }
    uVar1 = CONCAT22(uVar6,param_1);
    param_1 = (int)(uVar1 / param_3);
    cVar3 = (char)(uVar1 % (ulong)param_3);
    bVar2 = cVar3 + 0x30;
    if (0x39 < bVar2) {
      bVar2 = cVar3 + 0x57;
    }
    pbVar10 = pbVar9 + 1;
    *pbVar9 = bVar2;
    uVar5 = uVar4;
    pbVar9 = pbVar10;
  } while (uVar4 != 0 || param_1 != 0);
  *pbVar10 = 0;
  do {
    pbVar10 = pbVar10 + -1;
    LOCK();
    bVar2 = *pbVar10;
    *pbVar10 = *pbVar7;
    UNLOCK();
    *pbVar7 = bVar2;
    pbVar9 = pbVar7 + 2;
    pbVar7 = pbVar7 + 1;
  } while (pbVar9 < pbVar10);
  return pbVar8;
}



// ==== 1000:800c  lib_crt_1000_800c ====

/* [lib] classified: no specific evidence */

byte * __cdecl16far lib_crt_1000_800c(void)

{
  uint uVar1;
  ulong uVar2;
  byte *pbVar3;
  char cVar5;
  byte bVar4;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  char in_BL;
  int iVar9;
  int unaff_BP;
  byte *pbVar10;
  byte *pbVar11;
  byte *pbVar12;
  byte *pbVar13;
  undefined2 unaff_SS;
  undefined2 uVar14;
  bool bVar15;
  
  uVar1 = *(uint *)(unaff_BP + 0xe);
  iVar9 = *(int *)(unaff_BP + 6);
  uVar7 = *(uint *)(unaff_BP + 8);
  pbVar3 = (byte *)*(undefined4 *)(unaff_BP + 10);
  uVar14 = (undefined2)((ulong)pbVar3 >> 0x10);
  pbVar11 = (byte *)pbVar3;
  pbVar12 = pbVar11;
  pbVar10 = pbVar11;
  if (((in_BL != '\0') && (uVar1 == 10)) && ((int)uVar7 < 0)) {
    pbVar12 = pbVar11 + 1;
    *pbVar3 = 0x2d;
    bVar15 = iVar9 != 0;
    iVar9 = -iVar9;
    uVar7 = -(uVar7 + bVar15);
    pbVar10 = pbVar12;
  }
  do {
    uVar8 = 0;
    uVar6 = uVar7;
    if (uVar7 != 0) {
      uVar6 = uVar7 / uVar1;
      uVar8 = uVar7 % uVar1;
    }
    uVar2 = CONCAT22(uVar8,iVar9);
    iVar9 = (int)(uVar2 / uVar1);
    cVar5 = (char)(uVar2 % (ulong)uVar1);
    bVar4 = cVar5 + 0x30;
    if (0x39 < bVar4) {
      bVar4 = cVar5 + 0x57;
    }
    pbVar13 = pbVar12 + 1;
    *pbVar12 = bVar4;
    uVar7 = uVar6;
    pbVar12 = pbVar13;
  } while (uVar6 != 0 || iVar9 != 0);
  *pbVar13 = 0;
  do {
    pbVar13 = pbVar13 + -1;
    LOCK();
    bVar4 = *pbVar13;
    *pbVar13 = *pbVar10;
    UNLOCK();
    *pbVar10 = bVar4;
    pbVar12 = pbVar10 + 2;
    pbVar10 = pbVar10 + 1;
  } while (pbVar12 < pbVar13);
  return pbVar11;
}



// ==== 1000:8070  lib_crt_1000_8070 ====

/* [lib] classified: no specific evidence */

void lib_crt_1000_8070(void)

{
  lib_crt_1000_800c();
  return;
}



// ==== 1000:807a  lib_crt_1000_807a ====

/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_807a(void)

{
  _lseek();
  return;
}



// ==== 1000:8096  lib_crt_1000_8096 ====

/* [lib] classified: no specific evidence */

char * __cdecl16far lib_crt_1000_8096(char *param_1)

{
  char cVar1;
  char *pcVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  for (pcVar2 = (char *)param_1; cVar1 = *pcVar2, cVar1 != '\0'; pcVar2 = pcVar2 + 1) {
    if ((byte)(cVar1 + 0xbfU) < 0x1a) {
      *pcVar2 = cVar1 + ' ';
    }
  }
  return (char *)param_1;
}



// ==== 1000:80ba  lib_ios_1000_80ba ====

/* [lib] classified: iostream vtables/calls */

undefined4 __stdcall16far lib_ios_1000_80ba(undefined2 param_1,undefined2 param_2,byte param_3)

{
  ios_dtor(param_1,param_2);
  if ((param_3 & 1) != 0) {
    operator_delete(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1000:80e6  lib_crt_1000_80e6 ====

/* [lib] classified: no specific evidence */

undefined4 __stdcall16far lib_crt_1000_80e6(undefined2 param_1,undefined2 param_2,byte param_3)

{
  filebuf_dtor(param_1,param_2);
  if ((param_3 & 1) != 0) {
    operator_delete(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1000:8112  lib_ios_1000_8112 ====

/* [lib] classified: iostream vtables/calls */

undefined4 __stdcall16far lib_ios_1000_8112(int param_1,undefined2 param_2,byte param_3)

{
  ifstream_vbase_dtor(param_1,param_2);
  ios_dtor(param_1,param_2);
  if ((param_3 & 1) != 0) {
    operator_delete(param_1 + -8,param_2);
  }
  return CONCAT22(param_2,param_1 + -8);
}



// ==== 1000:8154  lib_ios_1000_8154 ====

/* [lib] classified: iostream vtables/calls */

undefined4 __stdcall16far lib_ios_1000_8154(int param_1,undefined2 param_2,byte param_3)

{
  ofstream_vbase_dtor(param_1,param_2);
  ios_dtor(param_1,param_2);
  if ((param_3 & 1) != 0) {
    operator_delete(param_1 + -6,param_2);
  }
  return CONCAT22(param_2,param_1 + -6);
}



// ==== 1000:8196  lib_crt_1000_8196 ====

/* [lib] classified: no specific evidence */

undefined4 __stdcall16far lib_crt_1000_8196(undefined2 param_1,undefined2 param_2,byte param_3)

{
  lib_ios_1000_49dc(param_1,param_2);
  if ((param_3 & 1) != 0) {
    operator_delete(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1000:81c2  lib_ios_1000_81c2 ====

/* [lib] classified: iostream vtables/calls */

undefined4 __stdcall16far lib_ios_1000_81c2(int param_1,undefined2 param_2,byte param_3)

{
  istream_dtor(param_1,param_2);
  ios_dtor(param_1,param_2);
  if ((param_3 & 1) != 0) {
    operator_delete(param_1 + -8,param_2);
  }
  return CONCAT22(param_2,param_1 + -8);
}



// ==== 1000:8204  FUN_1000_8204 ====

undefined4 __stdcall16far FUN_1000_8204(int param_1,undefined2 param_2,byte param_3)

{
  lib_ios_1000_5652(param_1,param_2);
  ios_dtor(param_1,param_2);
  if ((param_3 & 1) != 0) {
    operator_delete(param_1 + -8,param_2);
  }
  return CONCAT22(param_2,param_1 + -8);
}



// ==== 1000:8246  lib_ios_1000_8246 ====

/* [lib] classified: iostream vtables/calls */

undefined4 __stdcall16far lib_ios_1000_8246(int param_1,undefined2 param_2,byte param_3)

{
  ostream_dtor(param_1,param_2);
  ios_dtor(param_1,param_2);
  if ((param_3 & 1) != 0) {
    operator_delete(param_1 + -6,param_2);
  }
  return CONCAT22(param_2,param_1 + -6);
}



// ==== 1000:8288  FUN_1000_8288 ====

undefined4 __stdcall16far FUN_1000_8288(int param_1,undefined2 param_2,byte param_3)

{
  lib_ios_1000_5ae2(param_1,param_2);
  ios_dtor(param_1,param_2);
  if ((param_3 & 1) != 0) {
    operator_delete(param_1 + -6,param_2);
  }
  return CONCAT22(param_2,param_1 + -6);
}



// ==== 1000:82e2  lib_crt_1000_82e2 ====

/* [lib] classified: no specific evidence */

undefined2 __cdecl16far
lib_crt_1000_82e2(uint param_1,int param_2,uint param_3,int param_4,int param_5)

{
  int iVar1;
  undefined2 unaff_CS;
  bool bVar2;
  long lVar3;
  
  if (param_2 == 0 && param_1 == 0) {
    bVar2 = 0xfffe < param_1;
    param_1 = param_1 + 1;
    param_2 = param_2 + (uint)bVar2;
  }
LAB_1000_82fe:
  do {
    if (param_5 != 0 || param_4 != 0) {
      unaff_CS = 0x1000;
      lVar3 = lib_shi_1000_8d9e(param_3,param_1,param_2,param_4,param_5);
      if (lVar3 != 0) {
        return (int)lVar3;
      }
    }
    if (((param_3 & 0x8000) == 0) || (DAT_1030_0a44 == 0 && DAT_1030_0a42 == (code *)0x0)) {
      if (DAT_1030_0a40 == 0 && DAT_1030_0a3e == (code *)0x0) {
        if (DAT_1030_0a48 == 0 && DAT_1030_0a46 == (code *)0x0) {
          return 0;
        }
        (*DAT_1030_0a46)(unaff_CS);
        goto LAB_1000_82fe;
      }
      iVar1 = (*DAT_1030_0a3e)(unaff_CS,param_1);
    }
    else {
      iVar1 = (*DAT_1030_0a42)(unaff_CS,param_1,param_2,1);
    }
    if (iVar1 == 0) {
      return 0;
    }
  } while( true );
}



// ==== 1000:8376  operator_new ====

/* [crt] MSVC far operator new -> SmartHeap malloc (new_handler at DAT_1030_0a4c) */

void __cdecl16far operator_new(undefined2 param_1)

{
  int iVar1;
  int in_DX;
  
  if (DAT_1030_0a4e == 0 && DAT_1030_0a4c == 0) {
    iVar1 = shi_InitDefaultPool();
  }
  else {
    iVar1 = DAT_1030_0a4c;
    in_DX = DAT_1030_0a4e;
  }
  lib_crt_1000_82e2(param_1,0,0,iVar1,in_DX);
  return;
}



// ==== 1000:83a4  operator_delete ====

/* [crt] MSVC far operator delete -> SmartHeap free */

void __cdecl16far operator_delete(int param_1,int param_2)

{
  if (param_2 != 0 || param_1 != 0) {
    shi_free(param_1,param_2);
  }
  return;
}



// ==== 1000:83be  FUN_1000_83be ====

undefined2 __cdecl16far FUN_1000_83be(undefined2 param_1,undefined2 param_2)

{
  undefined2 uVar1;
  
  uVar1 = DAT_1030_0a3e;
  DAT_1030_0a3e = param_1;
  DAT_1030_0a40 = param_2;
  return uVar1;
}



// ==== 1000:83e2  lib_shi_1000_83e2 ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

undefined4 __stdcall16far lib_shi_1000_83e2(undefined4 param_1)

{
  undefined4 uVar1;
  
  if (*(int *)((int)param_1 + 0x14) == -0x4153) {
    uVar1 = lib_crt_1000_841e(0x1030);
    return uVar1;
  }
  shi_InvokeErrorHandler();
  return 0xffffffff;
}



// ==== 1000:841e  lib_crt_1000_841e ====

/* [lib] classified: no specific evidence */

undefined4 __cdecl16near lib_crt_1000_841e(void)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int in_BX;
  int local_e;
  int local_c;
  int local_a;
  uint local_8;
  
  uVar1 = *(uint *)(in_BX + 0x1e);
  iVar2 = *(int *)(in_BX + 0x20);
  local_8 = 0;
  do {
    local_a = *(int *)(local_8 * 2 + in_BX);
    if ((local_a != 0) && (local_8 != 3)) {
      local_e = 0;
      do {
        local_c = *(int *)(local_a + 8);
        if (*(int *)((int)*(undefined4 *)(local_a + 4) + 10) == 0) {
          iVar3 = lib_crt_1000_88dc();
          if (iVar3 == 0) goto LAB_1000_84c5;
          if (local_c == local_a) {
            local_c = 0;
          }
        }
        else if (local_e == 0) {
          local_e = local_a;
        }
        local_a = local_c;
      } while (local_c != local_e);
    }
    local_8 = local_8 + 1;
  } while (local_8 < 5);
  if (*(int *)(in_BX + 0x2a) != 0) {
    (*(code *)*(undefined2 *)(in_BX + 0x2a))();
  }
LAB_1000_84c5:
  return CONCAT22((iVar2 - *(int *)(in_BX + 0x20)) - (uint)(uVar1 < *(uint *)(in_BX + 0x1e)),
                  uVar1 - *(uint *)(in_BX + 0x1e));
}



// ==== 1000:84d8  lib_shi_1000_84d8 ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

undefined4 __stdcall16far
lib_shi_1000_84d8(int param_1,uint param_2,uint param_3,undefined4 param_4)

{
  uint uVar1;
  undefined2 uVar2;
  bool bVar3;
  long lVar4;
  uint local_8;
  uint local_6;
  
  local_6 = 0;
  local_8 = 0;
  uVar2 = (undefined2)((ulong)param_4 >> 0x10);
  if (*(int *)((int)param_4 + 0x14) != -0x4153) {
LAB_1000_84f3:
    shi_InvokeErrorHandler();
    return 0xffffffff;
  }
  DAT_1030_0a64 = 1;
  if (param_1 == 1) {
    if (*(int *)((int)param_4 + 0x18) == 0) goto LAB_1000_84f3;
  }
  else if ((param_1 != 2) && (param_1 != 4)) {
    DAT_1030_0a64 = 1;
    return 0xffffffff;
  }
  while ((local_6 <= param_3 &&
         (((local_6 < param_3 || (local_8 < param_2)) &&
          (lVar4 = shi_AllocPage(*(undefined2 *)((int)(undefined4 *)&DAT_1030_0018 + 2),0),
          lVar4 != 0))))) {
    uVar1 = *(uint *)((int)(undefined4 *)&DAT_1030_0018 + 2);
    bVar3 = CARRY2(local_8,uVar1);
    local_8 = local_8 + uVar1;
    local_6 = local_6 + bVar3;
  }
  return CONCAT22(local_6,local_8);
}



// ==== 1000:857c  lib_shi_1000_857c ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

bool __cdecl16near lib_shi_1000_857c(void)

{
  uint *puVar1;
  uint uVar2;
  int iVar3;
  int in_BX;
  uint uVar4;
  uint uVar5;
  ulong uVar6;
  ulong uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  uint local_e;
  uint local_c;
  int local_a;
  uint local_6;
  int local_4;
  
  local_e = 0;
  if (*(int *)(in_BX + 0x3c) == 0 && *(int *)(in_BX + 0x3a) == 0) {
    uVar4 = in_BX + 0x36;
    uVar6 = _fmsize(in_BX,0x1030);
    uVar7 = uVar6;
  }
  else {
    uVar7 = _fmsize(in_BX,0x1030);
    uVar4 = (uint)uVar7;
    if (((int)(uVar7 >> 0x10) != 0) || (0xffef < uVar4)) {
      shi_InvokeErrorHandler(0x1000,8);
      return false;
    }
    uVar6 = uVar7 & 0xffff;
    if (0x1fff < uVar4) {
      uVar4 = 0x2000;
      uVar6 = uVar7 & 0xffff;
    }
    while( true ) {
      local_4 = (int)(uVar6 >> 0x10);
      local_6 = (uint)uVar6;
      uVar2 = (uint)(uVar6 + uVar4);
      if (((int)(uVar6 + uVar4 >> 0x10) != 0) || (0xfff0 < uVar2)) {
        uVar2 = 0xfff0;
      }
      uVar7 = (ulong)uVar2;
      iVar3 = lib_crt_1000_98bc(*(uint *)(in_BX + 0x16) | 0x1000,uVar2,0,in_BX,0x1030);
      if (iVar3 != 0) break;
      uVar4 = uVar4 >> 1;
      if (uVar4 < 0xc) {
        uVar4 = uVar4 * 2;
        iVar3 = shi_InvokeErrorHandler(0x1000,2);
        if (iVar3 == 0) {
          return *(int *)(in_BX + 10) != 0;
        }
        uVar6 = _fmsize(in_BX,0x1030);
      }
    }
    iVar3 = __aFuldiv(local_6 - 0x42,local_4 - (uint)(local_6 < 0x42),0xc,0);
    uVar4 = iVar3 * 0xc + in_BX + 0x42;
  }
  puVar1 = (uint *)(in_BX + 0x1e);
  uVar2 = *puVar1;
  *puVar1 = *puVar1 - (uint)uVar6;
  *(int *)(in_BX + 0x20) =
       (*(int *)(in_BX + 0x20) - (int)(uVar6 >> 0x10)) - (uint)(uVar2 < (uint)uVar6);
  if (uVar4 != 0) {
    uVar9 = 0;
    uVar8 = 0xc;
    uVar7 = _fmsize(in_BX,0x1030);
    iVar3 = __aFuldiv((uint)uVar7 - 0x42,(int)(uVar7 >> 0x10) - (uint)((uint)uVar7 < 0x42),uVar8,
                      uVar9);
    local_e = iVar3 * 0xc + in_BX + 0x36;
  }
  local_a = (int)(uVar7 >> 0x10);
  local_c = (uint)uVar7;
  puVar1 = (uint *)(in_BX + 0x1e);
  uVar2 = *puVar1;
  *puVar1 = *puVar1 + local_c;
  *(int *)(in_BX + 0x20) = *(int *)(in_BX + 0x20) + local_a + (uint)CARRY2(uVar2,local_c);
  uVar2 = *(uint *)(in_BX + 10);
  do {
    uVar5 = uVar4;
    *(uint *)(uVar5 + 8) = uVar2;
    uVar2 = uVar5;
    uVar4 = uVar5 + 0xc;
  } while (uVar5 < local_e);
  *(uint *)(in_BX + 10) = uVar5;
  return true;
}



// ==== 1000:86d4  lib_crt_1000_86d4 ====

/* [lib] classified: no specific evidence */

int __cdecl16near lib_crt_1000_86d4(void)

{
  int iVar1;
  int in_AX;
  int iVar2;
  int in_BX;
  int *piVar3;
  
  if ((*(int *)(in_BX + 10) == 0) && (iVar2 = lib_shi_1000_857c(), iVar2 == 0)) {
    return 0;
  }
  iVar2 = *(int *)(in_BX + 10);
  *(undefined2 *)(in_BX + 10) = *(undefined2 *)(iVar2 + 8);
  piVar3 = (int *)(in_AX * 2 + in_BX);
  if (*piVar3 == 0) {
    *(int *)(iVar2 + 10) = iVar2;
    *(int *)(iVar2 + 8) = iVar2;
  }
  else {
    iVar1 = *piVar3;
    *(int *)(iVar2 + 10) = iVar1;
    *(undefined2 *)(iVar2 + 8) = *(undefined2 *)(iVar1 + 8);
    *(int *)(*(int *)(iVar1 + 8) + 10) = iVar2;
    *(int *)(iVar1 + 8) = iVar2;
  }
  *piVar3 = iVar2;
  return iVar2;
}



// ==== 1000:8734  lib_crt_1000_8734 ====

/* [lib] classified: no specific evidence */

void __cdecl16near lib_crt_1000_8734(void)

{
  int in_AX;
  int in_DX;
  int in_BX;
  int *piVar1;
  
  if (*(int *)(in_AX + 8) == in_AX) {
    *(undefined2 *)(in_BX + in_DX * 2) = 0;
  }
  else {
    *(undefined2 *)(*(int *)(in_AX + 10) + 8) = *(undefined2 *)(in_AX + 8);
    *(undefined2 *)(*(int *)(in_AX + 8) + 10) = *(undefined2 *)(in_AX + 10);
    piVar1 = (int *)(in_DX * 2 + in_BX);
    if (*piVar1 == in_AX) {
      *piVar1 = *(int *)(in_AX + 8);
    }
  }
  *(undefined2 *)(in_AX + 8) = *(undefined2 *)(in_BX + 10);
  *(int *)(in_BX + 10) = in_AX;
  return;
}



// ==== 1000:8792  shi_AllocPage ====

/* [smartheap]  */

long shi_AllocPage(uint param_1,int param_2)

{
  uint *puVar1;
  uint in_AX;
  uint uVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  byte in_DL;
  uint uVar5;
  int in_BX;
  long lVar6;
  undefined4 uVar7;
  undefined2 uVar8;
  uint local_14;
  
  uVar2 = param_1 + 0xfff & 0xf000;
  uVar5 = param_2 + (uint)(0xf000 < param_1) + *(int *)(in_BX + 0x20) +
          (uint)CARRY2(uVar2,*(uint *)(in_BX + 0x1e));
  if ((uVar5 < *(uint *)(in_BX + 0x28)) ||
     ((uVar5 <= *(uint *)(in_BX + 0x28) &&
      (uVar2 + *(uint *)(in_BX + 0x1e) <= *(uint *)(in_BX + 0x26))))) {
    puVar3 = (undefined2 *)lib_crt_1000_86d4();
    if (puVar3 != (undefined2 *)0x0) {
      if (in_AX == 3) {
        local_14 = (uint)((byte)(-(uint)((in_DL & 1) != 0) >> 8) & 1 | 0x20) << 8;
      }
      else {
        local_14 = 0x1000;
      }
      lVar6 = lib_shi_1000_96e2(*(uint *)(in_BX + 0x16) | local_14,param_1,param_2);
      uVar4 = (undefined2)((ulong)lVar6 >> 0x10);
      if (lVar6 != 0) {
        puVar3[2] = (int)lVar6;
        puVar3[3] = uVar4;
        uVar8 = 0x1030;
        *(uint *)&DAT_1030_000c = in_AX | 0xcad0;
        *(int *)0x0 = in_BX;
        *(undefined2 *)((int)(undefined4 *)&DAT_1030_0000 + 2) = 0x1030;
        *(int *)&DAT_1030_0004 = (int)puVar3;
        *(undefined2 *)((int)(undefined4 *)&DAT_1030_0004 + 2) = 0x1030;
        *(undefined2 *)0xa = 0;
        uVar7 = _fmsize(lVar6);
        if (in_AX == 1) {
          uVar4 = lib_crt_1000_8b7a(in_BX,0x1030);
        }
        else if (in_AX == 3) {
          uVar4 = lib_crt_1000_8980();
        }
        else {
          uVar4 = lib_crt_1000_8d20();
        }
        *puVar3 = uVar4;
        puVar3[1] = 0x8000;
        puVar1 = (uint *)(in_BX + 0x1e);
        uVar2 = *puVar1;
        *puVar1 = *puVar1 + (uint)uVar7;
        *(int *)(in_BX + 0x20) =
             *(int *)(in_BX + 0x20) + (int)((ulong)uVar7 >> 0x10) + (uint)CARRY2(uVar2,(uint)uVar7);
        return lVar6;
      }
      lib_crt_1000_8734();
    }
  }
  else {
    shi_InvokeErrorHandler();
  }
  return 0;
}



// ==== 1000:88dc  lib_crt_1000_88dc ====

/* [lib] classified: no specific evidence */

undefined2 __cdecl16near lib_crt_1000_88dc(void)

{
  uint *puVar1;
  int iVar2;
  int iVar3;
  bool bVar4;
  int in_AX;
  uint uVar5;
  int iVar6;
  uint uVar7;
  int *in_BX;
  undefined4 uVar8;
  undefined2 uVar9;
  
  iVar2 = *in_BX;
  iVar3 = in_BX[1];
  uVar8 = _fmsize(in_BX,0x1030);
  iVar6 = (int)((ulong)uVar8 >> 0x10);
  uVar5 = (uint)uVar8;
  uVar9 = 0x1030;
  if (in_AX != 0) {
    uVar7 = (*(int *)(iVar2 + 0x20) - iVar6) - (uint)(*(uint *)(iVar2 + 0x1e) < uVar5);
    if ((uVar7 <= *(uint *)(iVar2 + 0x24)) &&
       ((uVar7 < *(uint *)(iVar2 + 0x24) ||
        (*(uint *)(iVar2 + 0x1e) - uVar5 < *(uint *)(iVar2 + 0x22))))) {
      bVar4 = false;
      goto LAB_1000_8961;
    }
  }
  lib_crt_1000_8734();
  puVar1 = (uint *)((int)(undefined4 *)&DAT_1030_001c + 2);
  uVar7 = *puVar1;
  *puVar1 = *puVar1 - uVar5;
  *(int *)&DAT_1030_0020 = (*(int *)&DAT_1030_0020 - iVar6) - (uint)(uVar7 < uVar5);
  bVar4 = true;
LAB_1000_8961:
  if (bVar4) {
    in_BX[6] = 0;
    lib_crt_1000_9798(in_BX,uVar9);
    return 1;
  }
  return 0;
}



// ==== 1000:8980  lib_crt_1000_8980 ====

/* [lib] classified: no specific evidence */

void __cdecl16near lib_crt_1000_8980(void)

{
  byte in_AL;
  int in_BX;
  
  *(undefined2 *)(in_BX + 10) = 1;
  *(undefined2 *)(in_BX + 8) = 0x8a60;
  *(byte *)(in_BX + 0x13) = -((in_AL & 2) != 0) & 2;
  *(undefined2 *)(in_BX + 0x10) = 0;
  *(undefined2 *)(in_BX + 0xe) = 0;
  return;
}



// ==== 1000:89ae  lib_shi_1000_89ae ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

int lib_shi_1000_89ae(uint param_1,int param_2)

{
  uint uVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  uint uVar5;
  int in_BX;
  undefined2 unaff_CS;
  int unaff_SS;
  long lVar6;
  
  if (lib_crt_1000_a0a4 == -0x6f70) {
  }
  else {
    unaff_SS = lib_crt_1000_a0a4;
  }
  uVar1 = param_1 + 0x14 + *(uint *)0xa62;
  iVar2 = param_2 + (uint)(0xffeb < param_1) + (uint)CARRY2(param_1 + 0x14,*(uint *)0xa62);
  while( true ) {
    lVar6 = shi_AllocPage(uVar1,iVar2);
    if (lVar6 != 0) {
      return (int)lVar6 + 0x14;
    }
    lVar6 = lib_crt_1000_841e();
    uVar3 = uVar1 + 0xfff & 0xf000;
    uVar5 = iVar2 + (uint)(0xf000 < uVar1) + *(int *)(in_BX + 0x20) +
            (uint)CARRY2(uVar3,*(uint *)(in_BX + 0x1e));
    if (*(uint *)(in_BX + 0x28) < uVar5) break;
    if ((*(uint *)(in_BX + 0x28) <= uVar5) &&
       (*(uint *)(in_BX + 0x26) < uVar3 + *(uint *)(in_BX + 0x1e))) {
      return 0;
    }
    if (lVar6 == 0) {
      iVar4 = shi_InvokeErrorHandler(unaff_CS,2);
      unaff_CS = 0x1000;
      if (iVar4 == 0) {
        return 0;
      }
    }
  }
  return 0;
}



// ==== 1000:8a68  lib_shi_1000_8a68 ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

undefined2 lib_shi_1000_8a68(uint param_1,int *param_2)

{
  uint *puVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  uint in_AX;
  uint uVar6;
  int *piVar7;
  int iVar8;
  int iVar9;
  uint uVar10;
  int in_DX;
  int *in_BX;
  long lVar11;
  int *piVar12;
  long lVar13;
  int local_10;
  
  iVar2 = *in_BX;
  iVar3 = in_BX[1];
  lVar11 = _fmsize(in_BX,0x1030);
  iVar9 = in_DX + (uint)(0xffeb < in_AX);
  uVar6 = -(uint)((param_1 & 1) != 0) & 0x100 | *(uint *)(iVar2 + 0x16) |
          -(uint)((param_1 & 4) != 0) & 0x400;
  if (param_2._2_2_ == 0 && (int *)param_2 == (int *)0x0) {
    iVar9 = lib_crt_1000_98bc(uVar6 | 0x2000,in_AX + 0x14,iVar9,in_BX,0x1030);
    if (iVar9 == 0) {
      return 0;
    }
    local_10 = 0x1030;
  }
  else {
    iVar4 = in_BX[2];
    iVar5 = in_BX[3];
    do {
      piVar12 = (int *)lib_shi_1000_97d2(uVar6 | 0x2000,in_AX + 0x14,iVar9,in_BX,0x1030);
      local_10 = (int)((ulong)piVar12 >> 0x10);
      piVar7 = (int *)piVar12;
      if (piVar12 != (int *)0x0) break;
      iVar8 = shi_InvokeErrorHandler(0x1000,2,iVar2,iVar3);
    } while (iVar8 != 0);
    if (piVar12 == (int *)0x0) {
      ((int *)param_2)[1] = 0;
      *param_2 = 0;
      return 0;
    }
    *(undefined2 *)(iVar4 + 4) = piVar7;
    *(int *)(iVar4 + 6) = local_10;
    *param_2 = (int)(piVar7 + 10);
    ((int *)param_2)[1] = local_10;
    in_BX = piVar7;
  }
  lVar13 = _fmsize(in_BX,local_10);
  uVar10 = (uint)(lVar13 - lVar11);
  puVar1 = (uint *)(iVar2 + 0x1e);
  uVar6 = *puVar1;
  *puVar1 = *puVar1 + uVar10;
  *(int *)(iVar2 + 0x20) =
       *(int *)(iVar2 + 0x20) + (int)((ulong)(lVar13 - lVar11) >> 0x10) + (uint)CARRY2(uVar6,uVar10)
  ;
  return 1;
}



// ==== 1000:8b7a  lib_crt_1000_8b7a ====

/* [lib] classified: no specific evidence */

undefined2 lib_crt_1000_8b7a(void)

{
  int in_BX;
  
  *(undefined2 *)(in_BX + 0xe) = 0;
  *(int *)(in_BX + 0x10) = in_BX + 0x14;
  *(undefined2 *)(in_BX + 8) = 0x8cf6;
  lib_crt_1000_8ba4();
  return 1;
}



// ==== 1000:8ba4  lib_crt_1000_8ba4 ====

/* [lib] classified: no specific evidence */

void __cdecl16near lib_crt_1000_8ba4(void)

{
  uint in_AX;
  undefined2 *puVar1;
  int iVar2;
  undefined2 *puVar3;
  int in_DX;
  int in_BX;
  uint uVar4;
  undefined2 *puVar5;
  
  puVar1 = (undefined2 *)*(undefined2 *)(in_BX + 0x10);
  *(undefined2 *)(in_BX + 0xe) = puVar1;
  uVar4 = in_DX + (in_BX - (int)puVar1);
  iVar2 = (int)puVar1 + (uVar4 - uVar4 % in_AX);
  *(int *)(in_BX + 0x10) = iVar2;
  puVar3 = (undefined2 *)(iVar2 - in_AX);
  if (puVar1 < puVar3) {
    puVar5 = puVar1;
    do {
      puVar1 = (undefined2 *)((int)puVar5 + in_AX);
      *puVar5 = puVar1;
      puVar5 = puVar1;
    } while (puVar1 < puVar3);
  }
  *puVar1 = 0;
  return;
}



// ==== 1000:8bf4  lib_shi_1000_8bf4 ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

undefined2 * __cdecl16near lib_shi_1000_8bf4(void)

{
  undefined2 *puVar1;
  int iVar2;
  uint uVar3;
  int in_BX;
  int *piVar4;
  undefined2 unaff_CS;
  long lVar5;
  uint local_6;
  int *local_4;
  
  piVar4 = (int *)*(undefined2 *)(in_BX + 2);
  local_4 = piVar4;
  if (*(int *)(in_BX + 2) == 0) goto LAB_1000_8c17;
  do {
    do {
      if (*piVar4 != 0) {
        iVar2 = piVar4[3];
        puVar1 = (undefined2 *)*(int *)&DAT_1030_000e;
        if (puVar1 != (undefined2 *)0x0) {
          *(undefined2 *)&DAT_1030_000e = *puVar1;
          *(int *)0xa = *(int *)0xa + 1;
          *(undefined2 *)(in_BX + 2) = piVar4;
          return (undefined2 *)CONCAT22(iVar2,puVar1);
        }
        *piVar4 = 0;
      }
      piVar4 = (int *)piVar4[4];
    } while (piVar4 != local_4);
LAB_1000_8c17:
    if (*(int *)(in_BX + 0x18) == 0) {
      shi_InvokeErrorHandler(unaff_CS,4,in_BX,0x1030);
      return (undefined2 *)0x0;
    }
    local_6 = *(uint *)(in_BX + 0x1a);
    while (lVar5 = shi_AllocPage(local_6,0), lVar5 == 0) {
      uVar3 = *(int *)(in_BX + 0x20) + (uint)CARRY2(*(uint *)(in_BX + 0x1e),local_6);
      if (*(uint *)(in_BX + 0x28) <= uVar3) {
        if (*(uint *)(in_BX + 0x28) < uVar3) {
          return (undefined2 *)0x0;
        }
        if (*(uint *)(in_BX + 0x26) < *(uint *)(in_BX + 0x1e) + local_6) {
          return (undefined2 *)0x0;
        }
      }
      local_6 = local_6 >> 1;
      if (local_6 < *(int *)(in_BX + 0x18) + 0x14U) {
        local_6 = local_6 * 2;
        iVar2 = shi_InvokeErrorHandler(unaff_CS,2,in_BX,0x1030);
        unaff_CS = 0x1000;
        if (iVar2 == 0) {
          return (undefined2 *)0x0;
        }
      }
    }
    piVar4 = (int *)*(undefined2 *)(in_BX + 2);
    local_4 = (int *)piVar4[4];
  } while( true );
}



// ==== 1000:8d20  lib_crt_1000_8d20 ====

/* [lib] classified: no specific evidence */

uint __cdecl16near lib_crt_1000_8d20(void)

{
  uint *puVar1;
  int iVar2;
  int in_AX;
  undefined4 *in_BX;
  undefined2 *puVar3;
  
  puVar1 = (uint *)(in_BX + 5);
  puVar3 = (undefined2 *)(((int)in_BX + (in_AX - (int)puVar1) + -6 & 0xfffcU) + (int)puVar1);
  *puVar3 = 1;
  *(int *)((int)in_BX + 0xe) = (int)puVar1;
  puVar3[2] = puVar3;
  puVar3[1] = puVar3;
  *(undefined2 **)(in_BX + 4) = puVar3;
  if ((*(byte *)(in_BX + 3) & 7) == 2) {
    *(undefined2 *)((int)in_BX + 0x12) = 8;
  }
  else {
    iVar2 = *(int *)((int)*in_BX + 0x18);
    *(int *)((int)in_BX + 0x12) = (iVar2 - 5U & ~-(uint)(iVar2 + 3U < 8)) + 8;
  }
  puVar3[-1] = (int)puVar3 - (int)puVar1;
  *puVar1 = (int)puVar3 - (int)puVar1 | 2;
  *(undefined2 **)(in_BX + 6) = puVar3;
  *(undefined2 *)((int)in_BX + 0x16) = puVar3[1];
  *(int *)(puVar3[1] + 4) = (int)puVar1;
  puVar3[1] = puVar1;
  *(undefined2 *)(in_BX + 2) = 0x915e;
  return *puVar1 & 0xfffc;
}



// ==== 1000:8d9e  lib_shi_1000_8d9e ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

undefined2 * __stdcall16far
lib_shi_1000_8d9e(byte param_1,uint param_2,int param_3,undefined4 param_4)

{
  undefined2 *puVar1;
  uint uVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 *puVar5;
  undefined2 uVar6;
  undefined2 *puVar7;
  
  uVar6 = (undefined2)((ulong)param_4 >> 0x10);
  if (*(int *)((int)param_4 + 0x14) != -0x4153) {
    shi_InvokeErrorHandler();
    return (undefined2 *)0x0;
  }
  if ((param_3 == 0) && (param_2 <= *(uint *)&DAT_1030_0018)) {
    if (param_2 == 0) {
      shi_InvokeErrorHandler();
      puVar7 = (undefined2 *)0x0;
    }
    else {
      puVar7 = (undefined2 *)lib_shi_1000_8bf4();
      uVar4 = (undefined2)((ulong)puVar7 >> 0x10);
      puVar5 = (undefined2 *)puVar7;
      if ((puVar7 != (undefined2 *)0x0) && ((param_1 & 1) != 0)) {
        uVar2 = *(uint *)&DAT_1030_0018;
        for (uVar3 = uVar2 >> 1; uVar3 != 0; uVar3 = uVar3 - 1) {
          puVar1 = puVar5;
          puVar5 = puVar5 + 1;
          *puVar1 = 0;
        }
        if ((uVar2 & 1) != 0) {
          *(undefined1 *)puVar5 = 0;
        }
      }
    }
  }
  else if ((param_3 == 0) && (param_2 <= *(uint *)&DAT_1030_001c)) {
    puVar7 = (undefined2 *)lib_shi_1000_8e76(0x1030);
  }
  else {
    puVar7 = (undefined2 *)lib_shi_1000_89ae(param_2,param_3);
  }
  return puVar7;
}



// ==== 1000:8e76  lib_shi_1000_8e76 ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

undefined2 __cdecl16near lib_shi_1000_8e76(void)

{
  uint in_AX;
  uint uVar1;
  uint uVar2;
  undefined2 uVar3;
  uint uVar4;
  uint uVar5;
  int in_DX;
  int in_BX;
  uint *puVar6;
  long lVar7;
  uint local_14;
  uint *local_6;
  
  uVar3 = 0x1030;
  uVar1 = in_AX & 2;
  uVar4 = in_DX + 5U & 0xfffc;
  uVar4 = uVar4 - 8 & ~-(uint)(uVar4 < 8);
  uVar5 = uVar4 + 8;
  puVar6 = (uint *)*(uint *)(uVar1 * 2 + in_BX);
  local_14 = in_AX;
  if (puVar6 == (uint *)0x0) goto LAB_1000_8eba;
  local_6 = puVar6;
  do {
    do {
      if (uVar5 <= *puVar6) {
        lVar7 = lib_crt_1000_8f88();
        if (lVar7 != 0) {
          *(undefined2 *)(uVar1 * 2 + in_BX) = puVar6;
          return (int)lVar7;
        }
      }
      puVar6 = (uint *)puVar6[4];
    } while (puVar6 != local_6);
LAB_1000_8eba:
    if (((((local_14 & 2) == 0) || ((local_14 & 0x40) != 0)) || (*(int *)(in_BX + 0x2a) == 0)) ||
       (uVar2 = (*(code *)*(undefined2 *)(in_BX + 0x2a))(), uVar2 < uVar5)) {
      if (((local_14 & 0x10) != 0) ||
         (lVar7 = shi_AllocPage(*(undefined2 *)(in_BX + 0x1a),0), lVar7 == 0)) {
        if ((local_14 & 0x20) == 0) {
          uVar1 = uVar4 + 0x1007 & 0xf000;
          uVar4 = *(int *)(in_BX + 0x20) + (uint)CARRY2(uVar1,*(uint *)(in_BX + 0x1e));
          if ((uVar4 <= *(uint *)(in_BX + 0x28)) &&
             ((uVar4 < *(uint *)(in_BX + 0x28) ||
              (uVar1 + *(uint *)(in_BX + 0x1e) <= *(uint *)(in_BX + 0x26))))) {
            uVar3 = lib_shi_1000_89ae(uVar5,0);
            return uVar3;
          }
        }
        return 0;
      }
    }
    else {
      local_14 = local_14 | 0x40;
    }
    puVar6 = (uint *)*(undefined2 *)(uVar1 * 2 + in_BX);
    local_6 = (uint *)puVar6[4];
  } while( true );
}



// ==== 1000:8f88  lib_crt_1000_8f88 ====

/* [lib] classified: no specific evidence */

uint * __cdecl16near lib_crt_1000_8f88(void)

{
  byte *pbVar1;
  uint in_AX;
  uint uVar2;
  uint in_DX;
  undefined4 *in_BX;
  uint *puVar3;
  int iVar4;
  uint *puVar5;
  undefined2 uVar6;
  uint local_e;
  uint *local_8;
  uint local_6;
  
  puVar5 = (uint *)*(undefined2 *)((int)in_BX + 0xe);
  local_6 = 0;
  puVar3 = puVar5;
  while( true ) {
    do {
      uVar2 = *puVar3;
      if (in_AX <= uVar2) {
        uVar2 = (uVar2 & 0xfffc) - in_AX;
        local_8 = puVar3;
        if (uVar2 < *(uint *)((int)in_BX + 0x12)) {
          puVar5 = (uint *)puVar3[1];
          *(undefined2 *)(puVar3[2] + 2) = puVar5;
          *(uint *)(puVar3[1] + 4) = puVar3[2];
          *(byte *)puVar3 = (byte)*puVar3 | 1;
          local_e = *puVar3 & 0xfffc;
          *(uint *)((int)puVar3 + local_e) = *(uint *)((int)puVar3 + local_e) | 2;
        }
        else {
          local_e = in_AX;
          if ((in_DX & 6) == 0) {
            local_8 = (uint *)(uVar2 + (int)puVar3);
            local_8[-1] = uVar2;
            *puVar3 = uVar2 | 2;
            puVar5 = (uint *)puVar3[1];
            *(byte *)((int)local_8 + in_AX) = *(byte *)((int)local_8 + in_AX) | 2;
            *local_8 = in_AX | 1;
          }
          else {
            *puVar3 = CONCAT11((char)(in_AX >> 8),(byte)*puVar3 & 2 | (byte)in_AX) | 1;
            *(uint *)(puVar3[2] + 2) = puVar3[1];
            *(uint *)(puVar3[1] + 4) = puVar3[2];
            puVar5 = (uint *)((int)puVar3 + in_AX);
            *(uint *)((int)puVar5 + (uVar2 - 2)) = uVar2;
            *puVar5 = uVar2 | 2;
            uVar2 = *(uint *)(in_BX + 4);
            puVar5[2] = uVar2;
            puVar5[1] = *(uint *)(uVar2 + 2);
            *(undefined2 *)(*(int *)(uVar2 + 2) + 4) = puVar5;
            *(undefined2 *)(uVar2 + 2) = puVar5;
          }
        }
        *(undefined2 *)((int)in_BX + 0xe) = puVar5;
        if ((in_DX & 1) != 0) {
          puVar3 = local_8;
          for (uVar2 = local_e - 2 >> 1; puVar3 = puVar3 + 1, uVar2 != 0; uVar2 = uVar2 - 1) {
            *puVar3 = 0;
          }
          if ((local_e - 2 & 1) != 0) {
            *(byte *)puVar3 = 0;
          }
        }
        if (((in_DX & 2) != 0) && (puVar5[1] == puVar5[2])) {
          *(uint *)in_BX[1] = *(uint *)*(undefined2 *)(*(int *)(in_BX + 4) + 2) & 0xfffc;
          pbVar1 = (byte *)((int)in_BX[1] + 3);
          *pbVar1 = *pbVar1 | 0x80;
        }
        *(int *)((int)in_BX + 10) = *(int *)((int)in_BX + 10) + 1;
        return (uint *)CONCAT22(0x1030,local_8 + 1);
      }
      if (local_6 < uVar2) {
        local_6 = uVar2;
      }
      puVar3 = (uint *)puVar3[1];
    } while (puVar3 != puVar5);
    if (((in_DX & 2) == 0) || ((in_DX & 0x40) != 0)) break;
    uVar6 = (undefined2)((ulong)*in_BX >> 0x10);
    iVar4 = (int)*in_BX;
    if (*(int *)(iVar4 + 0x2c) == 0) break;
    local_6 = (*(code *)*(undefined2 *)(iVar4 + 0x2c))();
    if ((local_6 < in_AX) ||
       (puVar3 = (uint *)*(undefined2 *)((int)in_BX + 0xe), puVar3 == (uint *)0x0)) break;
  }
  *(uint *)in_BX[1] = local_6 & 0xfffc;
  return (uint *)0x0;
}



// ==== 1000:911c  shi_free ====

/* [smartheap] checks pool signature 0xCAD0 */

undefined2 __stdcall16far shi_free(undefined2 param_1,undefined2 param_2)

{
  if ((*(uint *)&DAT_1030_000c & 0xfff8) == 0xcad0) {
    (*(code *)*(undefined2 *)0x8)(0x1030);
    return 1;
  }
  shi_InvokeErrorHandler();
  return 0;
}



// ==== 1000:922a  lib_shi_1000_922a ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

undefined2 * __stdcall16far
lib_shi_1000_922a(uint param_1,int param_2,int param_3,undefined2 *param_4,undefined2 param_5)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  undefined2 *puVar4;
  uint uVar5;
  uint uVar6;
  undefined2 uVar7;
  undefined2 *puVar8;
  undefined2 unaff_SS;
  undefined2 *puVar9;
  
  if ((*(uint *)&DAT_1030_000c & 0xfff8) == 0xcad0) {
    uVar7 = *(undefined2 *)0x0;
    uVar3 = *(undefined2 *)((int)(undefined4 *)&DAT_1030_0000 + 2);
    if ((param_1 & 8) == 0) {
      puVar4 = &param_4;
    }
    else {
      puVar4 = (undefined2 *)0x0;
      unaff_SS = 0;
    }
    uVar5 = lib_shi_1000_930e(param_1,puVar4,unaff_SS);
    if (uVar5 == 0) {
      return (undefined2 *)CONCAT22(param_5,param_4);
    }
    if ((param_1 & 8) == 0) {
      puVar9 = (undefined2 *)lib_shi_1000_8d9e(param_1,param_2,param_3,uVar7,uVar3);
      uVar7 = (undefined2)((ulong)puVar9 >> 0x10);
      puVar4 = (undefined2 *)puVar9;
      if (puVar9 != (undefined2 *)0x0) {
        puVar8 = param_4;
        for (uVar6 = uVar5 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
          puVar2 = puVar4;
          puVar4 = puVar4 + 1;
          puVar1 = puVar8;
          puVar8 = puVar8 + 1;
          *puVar2 = *puVar1;
        }
        for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
          puVar2 = puVar4;
          puVar4 = (undefined2 *)((int)puVar4 + 1);
          puVar1 = puVar8;
          puVar8 = (undefined2 *)((int)puVar8 + 1);
          *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
        }
        shi_free(param_4,param_5);
      }
      return puVar9;
    }
    if (param_3 == 0 && param_2 == 0) {
      return (undefined2 *)0x0;
    }
  }
  shi_InvokeErrorHandler();
  return (undefined2 *)0x0;
}



// ==== 1000:930e  lib_shi_1000_930e ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

uint lib_shi_1000_930e(uint param_1,undefined2 *param_2,int param_3)

{
  undefined2 *puVar1;
  byte bVar2;
  uint in_AX;
  uint uVar3;
  int iVar4;
  uint uVar5;
  int in_DX;
  int in_BX;
  undefined2 *puVar6;
  undefined4 uVar7;
  uint local_4;
  
  if (in_DX == 0 && in_AX == 0) {
    shi_InvokeErrorHandler();
    if (param_3 == 0 && param_2 == (undefined2 *)0x0) {
      return 1;
    }
    param_2[1] = 0;
    *param_2 = 0;
    return 0;
  }
  bVar2 = DAT_1030_000c & 7;
  if ((DAT_1030_000c & 7) != 0) {
    if (bVar2 == 1) {
      uVar3 = *(uint *)((int)DAT_1030_0000 + 0x18);
      if (in_DX != 0) {
        return uVar3;
      }
      if (uVar3 < in_AX) {
        return uVar3;
      }
      return 0;
    }
    if (bVar2 != 2) {
      if (bVar2 != 3) {
        if (param_3 == 0 && param_2 == (undefined2 *)0x0) {
          return 1;
        }
        param_2[1] = 0;
        *param_2 = 0;
        return 0;
      }
      if (((param_3 != 0 || param_2 != (undefined2 *)0x0) && (in_DX == 0)) &&
         (in_AX <= *(uint *)((int)DAT_1030_0000 + 0x1c))) {
        uVar7 = lib_shi_1000_95da(in_BX,0x1030);
        if (((int)((ulong)uVar7 >> 0x10) == 0) && ((uint)uVar7 <= in_AX)) {
          return (uint)uVar7;
        }
        return in_AX;
      }
      iVar4 = lib_shi_1000_8a68(param_1,param_2,param_3);
      if (iVar4 != 0) {
        return 0;
      }
      if (param_3 == 0 && param_2 == (undefined2 *)0x0) {
        return 1;
      }
      return 0;
    }
  }
  uVar3 = *(uint *)(in_BX + -2) & 0x7ffc;
  local_4 = uVar3 - 2;
  if ((*(byte *)(in_BX + -1) & 0x80) != 0) {
    local_4 = uVar3 - 6;
  }
  if ((((in_DX != 0) || (local_4 < in_AX)) &&
      ((in_DX != 0 || (*(uint *)((int)DAT_1030_0000 + 0x1c) < in_AX)))) ||
     (iVar4 = lib_crt_1000_94b2(), iVar4 == 0)) {
    return local_4;
  }
  if (((param_1 & 1) != 0) &&
     ((uVar3 = (*(uint *)(in_BX + -2) & 0x7ffc) - 2, local_4 < in_AX ||
      (local_4 = in_AX, in_AX < uVar3)))) {
    puVar6 = (undefined2 *)(local_4 + in_BX);
    uVar3 = uVar3 - local_4;
    for (uVar5 = uVar3 >> 1; uVar5 != 0; uVar5 = uVar5 - 1) {
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar1 = 0;
    }
    if ((uVar3 & 1) != 0) {
      *(undefined1 *)puVar6 = 0;
    }
  }
  return 0;
}



// ==== 1000:94b2  lib_crt_1000_94b2 ====

/* [lib] classified: no specific evidence */

undefined2 __cdecl16near lib_crt_1000_94b2(void)

{
  byte *pbVar1;
  int in_AX;
  uint uVar2;
  uint uVar3;
  uint *in_BX;
  uint *puVar4;
  int iVar5;
  uint local_4;
  
  uVar2 = *in_BX & 0x7ffc;
  uVar3 = in_AX + 5U & 0xfffc;
  uVar3 = (uVar3 - 8 & ~-(uint)(uVar3 < 8)) + 8;
  if (uVar2 < uVar3) {
    puVar4 = (uint *)(uVar2 + (int)in_BX);
    if (((*puVar4 & 1) != 0) || ((*puVar4 & 0xfffc) + uVar2 < uVar3)) {
      return 0;
    }
    if (puVar4 == DAT_1030_000e) {
      DAT_1030_000e = (uint *)puVar4[1];
    }
    *(uint *)(puVar4[2] + 2) = puVar4[1];
    *(uint *)(puVar4[1] + 4) = puVar4[2];
    local_4 = ((*puVar4 & 0xfffc) + uVar2) - uVar3;
    if (local_4 < DAT_1030_0012) {
      *in_BX = *in_BX + (*puVar4 & 0xfffc);
      pbVar1 = (byte *)((int)puVar4 + (*puVar4 & 0xfffc));
      *pbVar1 = *pbVar1 | 2;
      return 1;
    }
  }
  else {
    local_4 = uVar2 - uVar3;
    if (local_4 < DAT_1030_0012) {
      return 1;
    }
    puVar4 = (uint *)(uVar2 + (int)in_BX);
    if ((*puVar4 & 1) == 0) {
      local_4 = local_4 + (*puVar4 & 0xfffc);
      if (puVar4 == DAT_1030_000e) {
        DAT_1030_000e = (uint *)puVar4[1];
      }
      *(uint *)(puVar4[2] + 2) = puVar4[1];
      *(uint *)(puVar4[1] + 4) = puVar4[2];
    }
    if (*DAT_1030_0004 < local_4) {
      *DAT_1030_0004 = local_4;
    }
  }
  *in_BX = *in_BX & 0x8003 | uVar3;
  *(uint *)(uVar3 + (int)in_BX) = local_4 | 2;
  iVar5 = uVar3 + (int)in_BX;
  *(int *)(iVar5 + 4) = DAT_1030_0010;
  *(undefined2 *)(iVar5 + 2) = *(undefined2 *)(DAT_1030_0010 + 2);
  *(int *)(*(int *)(DAT_1030_0010 + 2) + 4) = iVar5;
  *(int *)(DAT_1030_0010 + 2) = iVar5;
  *(uint *)((byte *)(iVar5 + local_4) + -2) = local_4;
  pbVar1 = (byte *)(iVar5 + local_4);
  *pbVar1 = *pbVar1 & 0xfd;
  return 1;
}



// ==== 1000:95da  lib_shi_1000_95da ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

ulong __stdcall16far lib_shi_1000_95da(undefined4 param_1)

{
  uint uVar1;
  byte bVar2;
  uint uVar3;
  bool bVar4;
  undefined4 uVar5;
  uint local_6;
  int local_4;
  
  if ((*(uint *)&DAT_1030_000c & 0xfff8) != 0xcad0) {
    shi_InvokeErrorHandler();
    return 0xffffffff;
  }
  bVar2 = *(byte *)&DAT_1030_000c & 7;
  if ((*(byte *)&DAT_1030_000c & 7) != 0) {
    if (bVar2 == 1) {
      return (ulong)*(uint *)((int)*(undefined4 *)0x0 + 0x18);
    }
    if (bVar2 != 2) {
      if (bVar2 == 3) {
        uVar5 = _fmsize(0,param_1._2_2_);
        return CONCAT22((int)((ulong)uVar5 >> 0x10) - (uint)((uint)uVar5 < 0x14),(uint)uVar5 - 0x14)
        ;
      }
      return 0xffffffff;
    }
  }
  uVar1 = *(uint *)((int)param_1 + -2);
  uVar3 = uVar1 & 0x7ffc;
  local_6 = uVar3 - 2;
  local_4 = 0;
  if ((uVar1 & 0x8000) != 0) {
    bVar4 = local_6 < 4;
    local_6 = uVar3 - 6;
    local_4 = -(uint)bVar4;
  }
  return CONCAT22(local_4,local_6);
}



// ==== 1000:9672  shi_InitDefaultPool ====

/* [smartheap]  */

undefined2 __cdecl16far shi_InitDefaultPool(void)

{
  int iVar1;
  long lVar2;
  
  iVar1 = lib_crt_1000_a330();
  lVar2 = CONCAT22(DAT_1030_0a4e,DAT_1030_0a4c);
  if (iVar1 == 0) {
    return 0;
  }
  if (DAT_1030_0a4e == 0 && DAT_1030_0a4c == 0) {
    DAT_1030_0a64 = 1;
    DAT_1030_0a66 = 1;
    lVar2 = lib_crt_1000_9afe(DAT_1030_0a6c);
    DAT_1030_0a4e = (int)((ulong)lVar2 >> 0x10);
    DAT_1030_0a4c = (int)lVar2;
    if (lVar2 != 0) {
      if (DAT_1030_0a68 != 0) {
        lib_shi_1000_9c6c(DAT_1030_0a68,lVar2);
        lVar2 = CONCAT22(DAT_1030_0a4e,DAT_1030_0a4c);
      }
      DAT_1030_0a4e = (int)((ulong)lVar2 >> 0x10);
      DAT_1030_0a4c = (int)lVar2;
      if (DAT_1030_0a6a != -1) {
        lib_shi_1000_9d16(DAT_1030_0a6a,lVar2);
        lVar2 = CONCAT22(DAT_1030_0a4e,DAT_1030_0a4c);
      }
    }
  }
  DAT_1030_0a4e = (int)((ulong)lVar2 >> 0x10);
  DAT_1030_0a4c = (int)lVar2;
  lib_crt_1000_a334();
  return DAT_1030_0a4c;
}



// ==== 1000:96e2  lib_shi_1000_96e2 ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

void __stdcall16far lib_shi_1000_96e2(uint param_1,uint param_2,int param_3)

{
  int iVar1;
  uint uVar2;
  char *unaff_CS;
  bool bVar3;
  undefined4 uVar4;
  uint uVar5;
  int local_6;
  
  uVar2 = 0x32;
  local_6 = 1;
  uVar4 = 0;
  if (((param_1 & 0x1000) != 0) && ((param_3 != 0 || (0xfff0 < param_2)))) {
    param_2 = 0xfff0;
    param_3 = 0;
  }
  if ((param_1 & 0x100) != 0) {
    uVar2 = 0x72;
  }
  if ((param_1 & 1) != 0) {
    uVar2 = uVar2 | 0x2000;
  }
  if ((param_1 & 4) != 0) {
    uVar2 = uVar2 & 0xfffd;
    uVar4 = lib_shi_1000_9922();
  }
  do {
    uVar5 = uVar2;
    iVar1 = GLOBALALLOC(unaff_CS,param_2,param_3);
    if (iVar1 != 0) break;
    uVar2 = uVar2 & 0xffcf;
    bVar3 = local_6 != 0;
    local_6 = local_6 + -1;
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
  } while (bVar3);
  if ((param_1 & 4) != 0) {
    if (iVar1 != 0) {
      GLOBALPAGELOCK((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar1,uVar5);
    }
    lib_crt_1000_9998(uVar4);
  }
  if (iVar1 == 0) {
    return;
  }
  GLOBALLOCK((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar1);
  return;
}



// ==== 1000:9798  lib_crt_1000_9798 ====

/* [lib] classified: no specific evidence */

bool __stdcall16far lib_crt_1000_9798(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  
  iVar1 = GLOBALHANDLE();
  if (iVar1 == 0) {
    return false;
  }
  iVar1 = GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar1,param_2);
  return iVar1 == 0;
}



// ==== 1000:97d2  lib_shi_1000_97d2 ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

void __stdcall16far
lib_shi_1000_97d2(uint param_1,uint param_2,int param_3,undefined2 param_4,undefined2 param_5)

{
  int iVar1;
  int iVar2;
  bool bVar3;
  int iVar4;
  int local_c;
  uint local_8;
  
  iVar1 = GLOBALHANDLE();
  local_8 = 0x32;
  local_c = 1;
  if (((param_1 & 0x1000) != 0) && ((param_3 != 0 || (0xfff0 < param_2)))) {
    param_2 = 0xfff0;
    param_3 = 0;
  }
  if ((param_1 & 0x100) != 0) {
    local_8 = 0x72;
  }
  if ((param_1 & 0x804) != 0) {
    local_8 = local_8 & 0xfffd;
  }
  if (iVar1 != 0) {
    if ((param_1 & 4) != 0) {
      GLOBALPAGEUNLOCK((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar1,param_5);
    }
    do {
      iVar4 = iVar1;
      iVar2 = GLOBALREALLOC((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_8,param_2
                            ,param_3);
      if (iVar2 != 0) break;
      local_8 = local_8 & 0xffcf;
      bVar3 = local_c != 0;
      local_c = local_c + -1;
    } while (bVar3);
    if ((iVar2 != 0) && ((param_1 & 4) != 0)) {
      GLOBALPAGELOCK((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar2,iVar4);
    }
    if (iVar2 != 0) {
      GLOBALLOCK((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar2);
      return;
    }
  }
  return;
}



// ==== 1000:98bc  lib_crt_1000_98bc ====

/* [lib] classified: no specific evidence */

undefined2 __stdcall16far
lib_crt_1000_98bc(uint param_1,uint param_2,int param_3,undefined2 param_4,undefined2 param_5)

{
  long lVar1;
  
  if (((param_1 & 0x1000) != 0) || ((param_3 == 0 && (param_2 < 0xfff1)))) {
    lVar1 = lib_shi_1000_97d2(param_1 & 0xfdff | 0x800,param_2,param_3,param_4,param_5);
    if (lVar1 != 0) {
      return 1;
    }
  }
  return 0;
}



// ==== 1000:98fc  _fmsize ====

/* [crt] GlobalHandle+GlobalSize */

void __stdcall16far _fmsize(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  
  iVar1 = GLOBALHANDLE();
  if (iVar1 == 0) {
    return;
  }
  GLOBALSIZE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar1,param_2);
  return;
}



// ==== 1000:9922  lib_shi_1000_9922 ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

long __cdecl16near lib_shi_1000_9922(void)

{
  uint in_AX;
  uint uVar1;
  uint in_DX;
  char *unaff_CS;
  char *pcVar2;
  uint local_c;
  uint local_a;
  uint local_8;
  
  local_c = 0;
  local_a = 0;
  local_8 = 8;
  if ((in_DX < 9) && ((in_DX < 8 || (in_AX == 0)))) {
    do {
      while( true ) {
        pcVar2 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        uVar1 = GLOBALDOSALLOC(unaff_CS,local_a);
        unaff_CS = pcVar2;
        if (uVar1 == 0) break;
        *(undefined2 *)0x0 = 0;
        *(uint *)((int)(undefined4 *)&DAT_1030_0000 + 2) = local_c;
        local_c = uVar1;
      }
      uVar1 = local_8 & 1;
      local_8 = local_8 >> 1;
      local_a = (uint)(CONCAT12(uVar1 != 0,local_a) >> 1);
    } while ((in_DX < local_8) || ((in_DX <= local_8 && (in_AX <= local_a))));
  }
  return (ulong)local_c << 0x10;
}



// ==== 1000:9998  lib_crt_1000_9998 ====

/* [lib] classified: no specific evidence */

void lib_crt_1000_9998(int *param_1,int param_2)

{
  int *piVar1;
  int iVar2;
  char *unaff_CS;
  int local_8;
  
  local_8 = param_2;
  if (param_2 != 0 || param_1 != (int *)0x0) {
    do {
      piVar1 = (int *)*param_1;
      iVar2 = param_1[1];
      GLOBALDOSFREE(unaff_CS,local_8);
      param_1 = piVar1;
      unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      local_8 = iVar2;
    } while (iVar2 != 0 || piVar1 != (int *)0x0);
  }
  return;
}



// ==== 1000:99d4  lib_shi_1000_99d4 ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

undefined2 __cdecl16far lib_shi_1000_99d4(undefined2 param_1)

{
  int iVar1;
  undefined2 uVar2;
  int in_DX;
  
  if (DAT_1030_0a4e == 0 && DAT_1030_0a4c == 0) {
    iVar1 = shi_InitDefaultPool();
    if (in_DX == 0 && iVar1 == 0) {
      return 0;
    }
  }
  uVar2 = lib_shi_1000_8d9e(0,param_1,0,DAT_1030_0a4c,DAT_1030_0a4e);
  return uVar2;
}



// ==== 1000:9a04  lib_shi_1000_9a04 ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

void __cdecl16far lib_shi_1000_9a04(int param_1,int param_2)

{
  if (param_2 != 0 || param_1 != 0) {
    shi_free(param_1,param_2);
  }
  return;
}



// ==== 1000:9a1e  lib_shi_1000_9a1e ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

undefined2 __cdecl16far lib_shi_1000_9a1e(undefined2 param_1)

{
  int iVar1;
  undefined2 uVar2;
  int in_DX;
  
  if (DAT_1030_0a4e == 0 && DAT_1030_0a4c == 0) {
    iVar1 = shi_InitDefaultPool();
    if (in_DX == 0 && iVar1 == 0) {
      return 0;
    }
  }
  uVar2 = lib_shi_1000_8d9e(0,param_1,0,DAT_1030_0a4c,DAT_1030_0a4e);
  return uVar2;
}



// ==== 1000:9a4e  lib_shi_1000_9a4e ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

undefined2 __cdecl16far lib_shi_1000_9a4e(uint param_1,uint param_2)

{
  undefined2 uVar1;
  int iVar2;
  
  iVar2 = 0;
  if ((int)((ulong)param_2 * (ulong)param_1 >> 0x10) != 0) {
    return 0;
  }
  if ((DAT_1030_0a4e == 0 && DAT_1030_0a4c == 0) &&
     (DAT_1030_0a4c = shi_InitDefaultPool(), DAT_1030_0a4e = iVar2, iVar2 == 0 && DAT_1030_0a4c == 0
     )) {
    return 0;
  }
  uVar1 = lib_shi_1000_8d9e(1,(int)((ulong)param_2 * (ulong)param_1),0,DAT_1030_0a4c,DAT_1030_0a4e);
  return uVar1;
}



// ==== 1000:9aa0  lib_crt_1000_9aa0 ====

/* [lib] classified: no specific evidence */

undefined2 __cdecl16far lib_crt_1000_9aa0(int param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  
  if (param_2 == 0 && param_1 == 0) {
    uVar1 = lib_shi_1000_9a1e(param_3);
    return uVar1;
  }
  if (param_3 == 0) {
    lib_shi_1000_9ae4(param_1,param_2);
    return 0;
  }
  uVar1 = lib_shi_1000_922a(0,param_3,0,param_1,param_2);
  return uVar1;
}



// ==== 1000:9ae4  lib_shi_1000_9ae4 ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

void __cdecl16far lib_shi_1000_9ae4(int param_1,int param_2)

{
  if (param_2 != 0 || param_1 != 0) {
    shi_free(param_1,param_2);
  }
  return;
}



// ==== 1000:9afe  lib_crt_1000_9afe ====

/* [lib] classified: no specific evidence */

void __stdcall16far lib_crt_1000_9afe(void)

{
  lib_shi_1000_9b1a(0,0,0,0,0,0);
  return;
}



// ==== 1000:9b1a  lib_shi_1000_9b1a ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

undefined2 * lib_shi_1000_9b1a(void)

{
  undefined2 in_AX;
  undefined2 *puVar1;
  int iVar2;
  uint in_DX;
  undefined2 uVar3;
  undefined2 *puVar4;
  undefined2 *puVar5;
  undefined4 uVar6;
  int in_stack_0000000a;
  int in_stack_0000000c;
  undefined2 *puVar7;
  uint local_8;
  
  local_8 = in_DX;
  if (((in_DX & 0x8000) != 0) && (lib_crt_1000_a0a4 != -0x6f70)) {
    local_8 = in_DX | 1;
  }
  do {
    puVar5 = (undefined2 *)lib_shi_1000_96e2(local_8 & 0xfffb | 0x1000,0x100,0);
    uVar3 = (undefined2)((ulong)puVar5 >> 0x10);
    puVar1 = (undefined2 *)puVar5;
    if (puVar5 != (undefined2 *)0x0) break;
    iVar2 = shi_InvokeErrorHandler(0x1000,2,0,0);
  } while (iVar2 != 0);
  if (puVar5 != (undefined2 *)0x0) {
    puVar4 = puVar1;
    for (iVar2 = 5; iVar2 != 0; iVar2 = iVar2 + -1) {
      puVar7 = puVar4;
      puVar4 = puVar4 + 1;
      *puVar7 = 0;
    }
    puVar1[5] = 0;
    puVar1[7] = 0;
    puVar1[6] = 0;
    puVar1[9] = 0;
    puVar1[8] = 0;
    puVar1[10] = 0xbead;
    puVar1[0xb] = local_8 & 0xfffd;
    puVar1[0xc] = 0;
    puVar1[0xd] = 0x2000;
    puVar1[0xe] = 0x800;
    uVar6 = _fmsize(puVar5);
    puVar1[0xf] = (int)uVar6;
    puVar1[0x10] = (int)((ulong)uVar6 >> 0x10);
    puVar1[0x12] = 0;
    puVar1[0x11] = 0;
    puVar1[0x13] = 0xfffe;
    puVar1[0x14] = 0xffff;
    puVar1[0x15] = 0;
    puVar1[0x16] = 0;
    puVar1[0x1e] = 0;
    puVar1[0x1d] = 0;
    puVar1[0x19] = 0xa54;
    puVar1[0x1a] = 0x1030;
    puVar1[0x17] = DAT_1030_0a58;
    puVar1[0x18] = DAT_1030_0a5a;
    DAT_1030_0a58 = puVar1;
    DAT_1030_0a5a = uVar3;
    iVar2 = lib_shi_1000_9d16(in_AX,puVar5);
    if (iVar2 != 0) {
      if (in_stack_0000000c != 0 || in_stack_0000000a != 0) {
        puVar7 = puVar5;
        uVar6 = __aFlmul(in_stack_0000000a,in_stack_0000000c,in_AX,0);
        lib_shi_1000_84d8(1,uVar6,puVar7);
      }
      return puVar5;
    }
    lib_crt_1000_9db2(0,puVar5);
  }
  return (undefined2 *)0x0;
}



// ==== 1000:9c6c  lib_shi_1000_9c6c ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

undefined2 __stdcall16far lib_shi_1000_9c6c(undefined2 param_1,int param_2,undefined2 param_3)

{
  uint uVar1;
  undefined2 uVar2;
  
  if (*(int *)(param_2 + 0x14) != -0x4153) {
    shi_InvokeErrorHandler();
    return 0;
  }
  uVar1 = lib_crt_1000_9cc8();
  if (uVar1 < *(int *)(param_2 + 0x18) + 0x14U) {
    uVar2 = 0;
  }
  else {
    uVar2 = *(undefined2 *)(param_2 + 0x1a);
    *(uint *)(param_2 + 0x1a) = uVar1;
    *(uint *)(param_2 + 0x1c) = uVar1 >> 2;
  }
  return uVar2;
}



// ==== 1000:9cc8  lib_crt_1000_9cc8 ====

/* [lib] classified: no specific evidence */

int __cdecl16near lib_crt_1000_9cc8(void)

{
  uint in_AX;
  uint uVar1;
  
  if (in_AX == 0x2000) {
    return 0x2000;
  }
  if (in_AX < 0xfff0) {
    if (in_AX < 0x1001) {
      return 0x1000;
    }
    uVar1 = 0x2000;
    if (in_AX < 0x2001) {
      do {
        uVar1 = uVar1 >> 1;
      } while (in_AX <= uVar1);
      return uVar1 * 2;
    }
    while (uVar1 = uVar1 * 2, uVar1 != 0) {
      if (in_AX <= uVar1) {
        return (uVar1 + 0x10 & -(uint)(uVar1 < 0xfff0)) - 0x10;
      }
    }
  }
  return -0x10;
}



// ==== 1000:9d16  lib_shi_1000_9d16 ====

/* [lib] classified: SmartHeap signature/Global memory APIs */

undefined2 __stdcall16far lib_shi_1000_9d16(uint param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  
  if (param_1 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = param_1 + 1 & 0xfffe;
  }
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  if (*(int *)(iVar2 + 0x14) != -0x4153) {
    shi_InvokeErrorHandler();
    return 0;
  }
  if ((uVar1 < param_1) || (*(int *)(iVar2 + 0x1a) - 0x14U < uVar1)) {
    shi_InvokeErrorHandler();
  }
  else if (*(int *)(iVar2 + 2) == 0) {
    *(uint *)(iVar2 + 0x18) = uVar1;
    return 1;
  }
  return 0;
}



// ==== 1000:9d80  FUN_1000_9d80 ====

undefined2 __stdcall16far FUN_1000_9d80(int param_1,undefined2 param_2)

{
  undefined2 uVar1;
  
  if (*(int *)(param_1 + 0x14) == -0x4153) {
    uVar1 = lib_crt_1000_9db2(0,param_1,param_2);
    return uVar1;
  }
  shi_InvokeErrorHandler();
  return 0;
}



// ==== 1000:9db2  lib_crt_1000_9db2 ====

/* [lib] classified: no specific evidence */

undefined2 __stdcall16far lib_crt_1000_9db2(undefined2 param_1,undefined4 param_2)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 *puVar3;
  int iVar4;
  undefined2 uVar5;
  undefined4 local_a;
  uint local_6;
  
  DAT_1030_0a50 = (int)param_2;
  DAT_1030_0a52 = param_2._2_2_;
  lib_crt_1000_a28e((int)param_2,param_2._2_2_);
  *(undefined2 *)((int)param_2 + 0x14) = 0;
  uVar5 = 0x1030;
  local_6 = 0;
  do {
    iVar4 = *(int *)(local_6 * 2);
    if (iVar4 != 0) {
      do {
        *(undefined2 *)((int)*(undefined4 *)(iVar4 + 4) + 0xc) = 0;
        lib_crt_1000_9798(*(undefined2 *)(iVar4 + 4),*(undefined2 *)(iVar4 + 6));
        iVar4 = *(int *)(iVar4 + 8);
      } while (*(int *)(local_6 * 2) != iVar4);
    }
    local_6 = local_6 + 1;
  } while (local_6 < 5);
  puVar3 = (undefined2 *)*(undefined2 *)((int)param_2 + 0x10);
  iVar4 = *(int *)((int)param_2 + 0x12);
  while (local_a = (undefined2 *)CONCAT22(iVar4,puVar3), iVar4 != 0 || puVar3 != (undefined2 *)0x0)
  {
    puVar1 = (undefined2 *)*local_a;
    iVar2 = puVar3[1];
    lib_crt_1000_9798(puVar3,iVar4);
    puVar3 = puVar1;
    iVar4 = iVar2;
  }
  *(undefined2 *)&DAT_1030_0a52 = 0;
  *(undefined2 *)&DAT_1030_0a50 = 0;
  lib_crt_1000_9798((int)param_2,param_2._2_2_);
  return 1;
}



// ==== 1000:a01c  lib_crt_1000_a01c ====

/* [lib] classified: no specific evidence */

undefined2 lib_crt_1000_a01c(int param_1,byte param_2,uint param_3,uint param_4)

{
  undefined3 uVar1;
  uint uVar2;
  
  if ((param_2 & 4) == 0) {
    uVar2 = (uint)(byte)(((byte)(-(uint)((param_2 & 2) == 0) >> 8) & 0xfe) + 0x92) << 8;
  }
  else {
    uVar2 = 0x1800;
  }
  if ((param_4 == 0) ||
     ((param_4 & 0xff00 &
      (uint)(byte)(((byte)(-(uint)((param_2 & 4) == 0) >> 8) & 0x82) + 0x18) << 8) != uVar2)) {
    return 1;
  }
  if (param_1 != 0) {
    uVar1 = SegmentLimit(param_4);
    if (CARRY2(param_3,param_1 - 1U)) {
      return 1;
    }
    if ((uint)uVar1 < param_3 + (param_1 - 1U)) {
      return 1;
    }
  }
  return 0;
}



// ==== 1000:a083  shi_InvokeErrorHandler ====

/* [smartheap] thunk to _SHI_INVOKEERRORHANDLER1 */

void shi_InvokeErrorHandler(void)

{
  lib_crt_1000_a0a4();
  return;
}



// ==== 1000:a0a4  lib_crt_1000_a0a4 ====

/* [lib] classified: no specific evidence */

undefined2 __stdcall16far
lib_crt_1000_a0a4(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_CS;
  undefined2 uVar3;
  undefined2 local_40;
  undefined2 local_3e;
  undefined2 local_3c;
  code *local_6;
  code *local_4;
  
  uVar3 = 0x1030;
  local_3e = param_2;
  local_3c = param_3;
  local_40 = param_1;
  local_4 = (code *)0x1030;
  local_6 = (code *)0xa54;
  if (DAT_1030_0a56 == 0 && DAT_1030_0a54 == (code *)0x0) {
    local_6 = (code *)0x0;
    local_4 = (code *)0x0;
  }
  else {
    unaff_CS = 0x1000;
    iVar1 = lib_crt_1000_a3a0(DAT_1030_0a54,DAT_1030_0a56);
    if (iVar1 == 0) {
      local_6 = (code *)0xa19c;
      local_4 = (code *)0x1000;
      DAT_1030_0a54 = (code *)0xa19c;
      DAT_1030_0a56 = 0x1000;
    }
    else {
      local_6 = DAT_1030_0a54;
      local_4 = (code *)DAT_1030_0a56;
    }
  }
  if (local_4 == (code *)0x0 && local_6 == (code *)0x0) {
    return 0;
  }
  iVar1 = lib_crt_1000_a148(0xa54,0x1030);
  if (iVar1 == 0) {
    uVar2 = (*local_6)(unaff_CS,&local_40);
  }
  else {
    uVar2 = 0;
  }
  lib_crt_1000_a186(uVar3);
  return uVar2;
}



// ==== 1000:a148  lib_crt_1000_a148 ====

/* [lib] classified: no specific evidence */

undefined2 lib_crt_1000_a148(undefined4 param_1)

{
  int *piVar1;
  int iVar2;
  int in_AX;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = *(int *)((int)param_1 + 0xc);
  piVar1 = (int *)((int)param_1 + 0xc);
  *piVar1 = *piVar1 + 1;
  if (in_AX - iVar2 == -1) {
    lib_crt_1000_a336(0x8000,0,0x19e4,0x1020);
  }
  if (in_AX < iVar2) {
    return 1;
  }
  return 0;
}



// ==== 1000:a186  lib_crt_1000_a186 ====

/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_a186(void)

{
  DAT_1030_0a60 = DAT_1030_0a60 + -1;
  if (DAT_1030_0a60 < 0) {
    DAT_1030_0a60 = 0;
  }
  return;
}



// ==== 1000:a19c  lib_crt_1000_a19c ====

/* WARNING: Removing unreachable block (ram,0x1000a1b0) */
/* [lib] classified: no specific evidence */

undefined2 __stdcall16far lib_crt_1000_a19c(uint *param_1)

{
  uint uVar1;
  char cVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  
  uVar1 = *param_1;
  if (uVar1 == 0xf) {
LAB_1000_a1d4:
    uVar3 = 1;
  }
  else {
    if (uVar1 < 0x10) {
      cVar2 = (char)uVar1;
      if (cVar2 == '\x02') goto LAB_1000_a1d4;
      if (('\0' < (char)(cVar2 + -2)) && (cVar2 == '\x0e' || (char)(cVar2 + -3) < '\v')) {
        uVar3 = 0;
        goto LAB_1000_a1dc;
      }
    }
    uVar3 = 0;
  }
LAB_1000_a1dc:
  uVar4 = lib_crt_1000_a1f0();
  uVar3 = lib_crt_1000_a336(0,uVar3,uVar4);
  return uVar3;
}



// ==== 1000:a1f0  lib_crt_1000_a1f0 ====

/* [lib] classified: no specific evidence */

undefined * __cdecl16near lib_crt_1000_a1f0(void)

{
  int in_AX;
  
  if (in_AX == 2) {
    return &UNK_1000_9e70;
  }
  return (undefined *)CONCAT22(0x1000,(undefined *)(in_AX * 0x17 + -0x6152));
}



// ==== 1000:a258  FUN_1000_a258 ====

undefined2 __stdcall16far FUN_1000_a258(int param_1,undefined2 param_2)

{
  int iVar1;
  
  iVar1 = FUN_1000_a3bc(0x102,0x42,0,param_1,param_2);
  if ((iVar1 == 0) || (*(int *)(param_1 + 0x14) != -0x4153)) {
    return 0;
  }
  return 1;
}



// ==== 1000:a28e  lib_crt_1000_a28e ====

/* [lib] classified: no specific evidence */

void __stdcall16far lib_crt_1000_a28e(int param_1,int param_2)

{
  int *piVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int local_8;
  int local_4;
  
  local_8 = 0;
  iVar2 = *(int *)(param_1 + 0x32);
  uVar3 = *(undefined2 *)(param_1 + 0x34);
  local_4 = *(int *)(iVar2 + 6);
  iVar5 = *(int *)(iVar2 + 4);
  iVar7 = 0;
  if (local_4 != 0 || *(int *)(iVar2 + 4) != 0) {
    while ((iVar6 = iVar5, iVar6 != param_1 || (local_4 != param_2))) {
      local_8 = local_4;
      piVar1 = (int *)(iVar6 + 0x2e);
      local_4 = *(int *)(iVar6 + 0x30);
      iVar5 = *piVar1;
      iVar7 = iVar6;
      if (local_4 == 0 && *piVar1 == 0) {
        return;
      }
    }
    if (local_8 != 0 || iVar7 != 0) {
      uVar3 = *(undefined2 *)(iVar6 + 0x30);
      *(undefined2 *)(iVar7 + 0x2e) = *(undefined2 *)(iVar6 + 0x2e);
      *(undefined2 *)(iVar7 + 0x30) = uVar3;
      return;
    }
    uVar4 = *(undefined2 *)(iVar6 + 0x30);
    *(undefined2 *)(iVar2 + 4) = *(undefined2 *)(iVar6 + 0x2e);
    *(undefined2 *)(iVar2 + 6) = uVar4;
  }
  return;
}



// ==== 1000:a330  lib_crt_1000_a330 ====

/* [lib] classified: no specific evidence */

undefined2 __cdecl16far lib_crt_1000_a330(void)

{
  return 1;
}



// ==== 1000:a334  lib_crt_1000_a334 ====

/* [lib] classified: no specific evidence */

void __cdecl16far lib_crt_1000_a334(void)

{
  return;
}



// ==== 1000:a336  lib_crt_1000_a336 ====

/* [lib] classified: no specific evidence */

undefined2 __stdcall16far
lib_crt_1000_a336(undefined2 param_1,int param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar2 = 2 - (param_2 == 0) | 0x2110;
  uVar4 = 0;
  MESSAGEBEEP();
  do {
    uVar3 = 0;
    iVar1 = MESSAGEBOX((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar2,0xa092,0x1000,
                       param_3,param_4);
    if (iVar1 == 1) {
      return 0;
    }
    if ((0 < iVar1 + -1) && (!SBORROW2(iVar1 + -1,1))) {
      if (iVar1 == 3 || iVar1 + -2 < 1) {
        crt_abort(uVar3,uVar4);
        return 0;
      }
      if (iVar1 == 4) {
        return 1;
      }
      if (iVar1 == 5) {
        return 0;
      }
    }
    if ((uVar2 & 0x2000) == 0) {
      return 0;
    }
    uVar2 = uVar2 & 0xdfef | 0x1010;
  } while( true );
}



// ==== 1000:a3a0  lib_crt_1000_a3a0 ====

/* [lib] classified: no specific evidence */

bool __stdcall16far lib_crt_1000_a3a0(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  
  iVar1 = lib_crt_1000_a01c(0,4,param_1,param_2);
  return iVar1 == 0;
}



// ==== 1000:a3bc  FUN_1000_a3bc ====

/* WARNING: Removing unreachable block (ram,0x1000a3c8) */

undefined2 __stdcall16far FUN_1000_a3bc(uint param_1,long param_2,uint param_3,uint param_4)

{
  undefined3 uVar1;
  int iVar2;
  
  iVar2 = lib_crt_1000_a01c(0,param_1,param_3,param_4);
  if (iVar2 == 0) {
    if ((param_1 & 4) == 0) {
      uVar1 = SegmentLimit((ulong)param_4);
      if ((bool)((byte)((uint3)uVar1 >> 0x10) & 1)) {
        if ((int)param_2 == 0) {
          return 1;
        }
        if ((!CARRY4((ulong)param_3,param_2 - 1U)) &&
           ((ulong)param_3 + (param_2 - 1U) <= (ulong)(uint)uVar1)) {
          return 1;
        }
      }
    }
    else {
      iVar2 = FUN_1000_a4aa(param_3,param_4);
      if (iVar2 != 0) {
        return 1;
      }
    }
  }
  return 0;
}



// ==== 1000:a42c  lib_crt_1000_a42c ====

/* [lib] classified: no specific evidence */

undefined4 lib_crt_1000_a42c(uint param_1,int param_2,uint param_3,int param_4)

{
  undefined2 in_AX;
  uint uVar1;
  code *in_BX;
  uint uVar2;
  bool bVar3;
  
  if (param_2 != 0 || param_1 != 0) {
    do {
      if (param_2 == 0) {
        uVar2 = param_1;
      }
      else {
        uVar2 = 0xffff;
      }
      if (CARRY2(param_3,uVar2)) {
        uVar2 = -param_3;
      }
      bVar3 = param_1 < uVar2;
      param_1 = param_1 - uVar2;
      param_2 = param_2 - (uint)bVar3;
      uVar1 = (*in_BX)(uVar2,in_AX,param_3,param_4);
      if (uVar1 != 0) {
        return CONCAT22(param_2 + (uint)CARRY2(uVar1,param_1),uVar1 + param_1);
      }
      bVar3 = CARRY2(param_3,uVar2);
      param_3 = param_3 + uVar2;
      param_4 = param_4 + (uint)bVar3 * 0x100;
    } while (param_2 != 0 || param_1 != 0);
  }
  return 0;
}



// ==== 1000:a4aa  FUN_1000_a4aa ====

undefined2 FUN_1000_a4aa(undefined2 param_1,undefined2 param_2)

{
  undefined2 in_AX;
  undefined2 in_DX;
  long lVar1;
  
  lVar1 = lib_crt_1000_a42c(in_AX,in_DX,param_1,param_2);
  if (lVar1 == 0) {
    return 1;
  }
  return 0;
}


