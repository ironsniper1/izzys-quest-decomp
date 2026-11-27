// Decompiled by Ghidra from AUTOIZZY.EXE, block Code1

// ==== 1000:0000  FUN_1000_0000 ====

/* Title:  Uninstall Utility Helper
   Format: New Executable (NE) Windows
   CRC:    00000000
   
   Program Entry Point (CS:IP):   0006:6b4e
   Initial Stack Pointer (SS:SP): 0008:0000
   Auto Data Segment Index:       0008
   Initial Heap Size:             0400
   Initial Stack Size:            2800
   Minimum Code Swap Size:        0000
   
   Linker Version:  5.60
   Target OS:       Windows
   Windows Version: 3.10
   
   Program Flags:     02
           Multi Data
   Application Flags: 03
           Windows P.M. API
   Other Flags:       08
           Gangload Area
    */

void __cdecl16far FUN_1000_0000(void)

{
                    /* Segment:    1
                       Offset:     00000260
                       Length:     8c0b
                       Min Alloc:  8c0b
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_0286(0,0x1030);
  FUN_1028_a454(0x28,0x1030);
  return;
}



// ==== 1000:0024  FUN_1000_0024 ====

undefined2 __stdcall16far FUN_1000_0024(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  DAT_1038_0d04 = *(undefined2 *)(iVar2 + 0x14);
  DAT_1038_0f0c = iVar2;
  DAT_1038_0f0e = uVar3;
  iVar1 = FUN_1008_7f12(0,0x1030);
  if (iVar1 != 2) {
    uVar4 = *(undefined2 *)(iVar2 + 0x14);
    GETMODULEFILENAME(0x1008,0x100,0xd06,0x1038);
    DAT_1038_0f06 = 0;
    for (DAT_1038_0f08 = 0; *(char *)(DAT_1038_0f08 + 0xd06) != '\0';
        DAT_1038_0f08 = DAT_1038_0f08 + 1) {
      if (*(char *)(DAT_1038_0f08 + 0xd06) == '\\') {
        DAT_1038_0f06 = DAT_1038_0f08;
      }
    }
    *(undefined1 *)(DAT_1038_0f06 + 0xd06) = 0;
    FUN_1028_81a4(0xd06,0x1038,0x1f,0x1038,uVar4);
    DAT_1038_0d02 = FUN_1000_018a(iVar2,uVar3,0xd06,0x1038);
  }
  return 0;
}



// ==== 1000:018a  FUN_1000_018a ====

void __stdcall16far FUN_1000_018a(void)

{
  FUN_1028_6e40();
  FUN_1028_9c4e();
  LOADMODULE();
  return;
}



// ==== 1000:01ea  FUN_1000_01ea ====

void __stdcall16far FUN_1000_01ea(undefined2 param_1,undefined2 param_2,int param_3)

{
  int iVar1;
  undefined2 local_40;
  undefined2 local_3e;
  int local_38;
  undefined2 uStack_1a;
  int local_18;
  undefined2 local_16;
  undefined2 uStack_14;
  undefined2 uStack_12;
  undefined2 uStack_10;
  undefined2 *puStack_e;
  
  FUN_1028_6e40();
  local_18 = 1;
  puStack_e = &local_40;
  uStack_10 = 0x1028;
  uStack_12 = 0x20c;
  FUN_1028_9c4e();
  local_40 = 0x28;
  local_3e = 0;
  puStack_e = (undefined2 *)0x225;
  TASKFIRST();
  do {
    if (local_38 == param_3) break;
    puStack_e = (undefined2 *)0x1080;
    uStack_10 = 0x23c;
    local_18 = TASKNEXT();
  } while (local_18 != 0);
  if (local_18 != 0) {
    while( true ) {
      puStack_e = (undefined2 *)0x25e;
      iVar1 = ISTASK();
      if (iVar1 == 0) break;
      puStack_e = &local_16;
      uStack_10 = 0;
      uStack_12 = 0;
      uStack_14 = 0;
      local_16 = 0;
      local_18 = 0x1080;
      uStack_1a = 0x27a;
      PEEKMESSAGE();
    }
  }
  return;
}



// ==== 1000:0286  FUN_1000_0286 ====

undefined2 * __stdcall16far FUN_1000_0286(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1008_7d88((undefined2 *)param_1,param_1._2_2_,0,0,0x65);
  *param_1 = 0xa4fe;
  ((undefined2 *)param_1)[1] = 0x1028;
  return param_1;
}



// ==== 1000:02c2  FUN_1000_02c2 ====

void __stdcall16far FUN_1000_02c2(void)

{
  FUN_1028_6e40();
  return;
}



// ==== 1000:02d8  FUN_1000_02d8 ====

undefined2 __stdcall16far FUN_1000_02d8(void)

{
  FUN_1028_6e40();
  return 0x38;
}



// ==== 1000:03c0  FUN_1000_03c0 ====

void __stdcall16far FUN_1000_03c0(void)

{
  undefined2 uVar1;
  undefined1 local_30 [12];
  undefined2 uStack_24;
  undefined2 uStack_22;
  undefined2 uStack_20;
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  undefined2 uStack_1a;
  undefined1 *puStack_18;
  
  FUN_1028_6e40();
  FUN_1028_27a4();
  LOADBITMAP();
  uVar1 = CREATECOMPATIBLEDC();
  SELECTOBJECT();
  uStack_1a = 0;
  uStack_1c = 0;
  uStack_1e = 0xcc;
  uStack_20 = 0x20;
  uStack_22 = 0x1080;
  uStack_24 = 0x42c;
  puStack_18 = (undefined1 *)uVar1;
  BITBLT();
  SELECTOBJECT();
  DELETEOBJECT();
  puStack_18 = (undefined1 *)0x447;
  DELETEDC();
  puStack_18 = local_30;
  uStack_1a = 0x1080;
  uStack_1c = 0x453;
  FUN_1028_2828();
  return;
}



// ==== 1000:045c  FUN_1000_045c ====

void __stdcall16far FUN_1000_045c(void)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = DAT_1038_0d04;
  GETMODULEFILENAME(0x1028,0x100,0xd06,0x1038);
  DAT_1038_0f06 = 0;
  for (DAT_1038_0f08 = 0; *(char *)(DAT_1038_0f08 + 0xd06) != '\0';
      DAT_1038_0f08 = DAT_1038_0f08 + 1) {
    if (*(char *)(DAT_1038_0f08 + 0xd06) == '\\') {
      DAT_1038_0f06 = DAT_1038_0f08;
    }
  }
  *(undefined1 *)(DAT_1038_0f06 + 0xd06) = 0;
  FUN_1028_81a4(0xd06,0x1038,0x3e,0x1038,uVar1);
  FUN_1028_9d5a(0x1028,0xd06,0x1038);
  FUN_1028_9dea(((int)DAT_1038_0d06 & 0xdfU) - 0x40);
  DAT_1038_0d02 = FUN_1000_018a(DAT_1038_0f0c,DAT_1038_0f0e,0xd06,0x1038);
  return;
}



// ==== 1000:0522  FUN_1000_0522 ====

void __cdecl16far FUN_1000_0522(void)

{
  FUN_1028_a432(0x28,0x1030);
  FUN_1028_a410(0,0x1030);
  return;
}



// ==== 1000:0546  FUN_1000_0546 ====

void __cdecl16far FUN_1000_0546(void)

{
  FUN_1028_a3d2(0x522,0x1000);
  return;
}



// ==== 1000:0562  FUN_1000_0562 ====

void __cdecl16far FUN_1000_0562(void)

{
  FUN_1000_0000();
  FUN_1000_0546();
  return;
}



// ==== 1000:057a  FUN_1000_057a ====

void __stdcall16far FUN_1000_057a(void)

{
  FUN_1028_6e40();
  FUN_1010_6ed8();
  return;
}



// ==== 1000:378a  FUN_1000_378a ====

void __stdcall16far FUN_1000_378a(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  FUN_1028_6e40();
  if (DAT_1038_00c0 != 0) {
    uVar5 = (undefined2)((ulong)param_1 >> 0x10);
    iVar4 = (int)param_1;
    if ((*(int *)(iVar4 + 2) == 0) && (*(int *)(iVar4 + 4) == 0)) {
      OUTPUTDEBUGSTRING(0x1028,param_2);
    }
    else {
      uVar6 = param_3;
      uVar3 = LSTRLEN(0x1028,param_2);
      puVar2 = (undefined4 *)*(undefined4 *)(iVar4 + 2);
      puVar1 = (undefined2 *)((int)*puVar2 + 0x30);
      (*(code *)*puVar1)(0x1080,(undefined4 *)puVar2,(int)((ulong)puVar2 >> 0x10),uVar3,param_3,
                         param_2,uVar6);
    }
  }
  return;
}



// ==== 1000:37f4  FUN_1000_37f4 ====

undefined2 * __stdcall16far FUN_1000_37f4(undefined2 *param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if ((param_2 != 0) || (param_3 != 0)) {
    FUN_1008_0388(0x2b,0x73a,0x1000,param_2,param_3);
  }
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  ((undefined2 *)param_1)[1] = param_2;
  ((undefined2 *)param_1)[2] = param_3;
  *param_1 = 0;
  return param_1;
}



// ==== 1000:384e  FUN_1000_384e ====

void __stdcall16far FUN_1000_384e(undefined4 param_1)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  int iVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if ((*(int *)(iVar3 + 2) != 0) || (*(int *)(iVar3 + 4) != 0)) {
    puVar2 = (undefined4 *)*(undefined4 *)(iVar3 + 2);
    puVar1 = (undefined2 *)((int)*puVar2 + 0x40);
    (*(code *)*puVar1)(0x1028,(undefined4 *)puVar2,(int)((ulong)puVar2 >> 0x10));
  }
  return;
}



// ==== 1000:388c  FUN_1000_388c ====

undefined4 __stdcall16far FUN_1000_388c(undefined4 param_1,char *param_2)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  char *pcVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  char local_208 [498];
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined4 *puStack_12;
  undefined2 uStack_10;
  char *pcStack_e;
  undefined2 uStack_c;
  char *pcStack_a;
  char *pcVar5;
  char *pcVar6;
  
  uVar4 = 0x1028;
  FUN_1028_6e40();
  if ((((char *)param_2 != (char *)0x0) || (param_2._2_2_ != 0)) && (DAT_1038_00c0 != 0)) {
    if ((*(int *)((int)param_1 + 2) == 0) && (*(int *)((int)param_1 + 4) == 0)) {
      pcVar6 = (char *)CONCAT22(unaff_SS,local_208);
      while (pcVar3 = param_2, uStack_10 = uVar4, *param_2 != '\0') {
        pcVar5 = pcVar6;
        if ((char *)((int)&uStack_c + 1) < (char *)pcVar6) {
          *pcVar6 = '\0';
          pcStack_a = local_208;
          uStack_c = param_1._2_2_;
          pcStack_e = (char *)(int)param_1;
          puStack_12 = (undefined4 *)0x3920;
          FUN_1000_378a();
          uVar4 = 0x1000;
          pcVar5 = (char *)CONCAT22(unaff_SS,local_208);
        }
        if (*param_2 == '\n') {
          *pcVar5 = '\r';
          pcVar5 = (char *)CONCAT22((int)((ulong)pcVar5 >> 0x10),(char *)pcVar5 + 1);
        }
        param_2 = (char *)CONCAT22(param_2._2_2_,(char *)param_2 + 1);
        pcVar6 = (char *)CONCAT22((int)((ulong)pcVar5 >> 0x10),(char *)pcVar5 + 1);
        *pcVar5 = *pcVar3;
      }
      *pcVar6 = '\0';
      pcStack_a = local_208;
      uStack_c = param_1._2_2_;
      pcStack_e = (char *)(int)param_1;
      puStack_12 = (undefined4 *)0x3980;
      FUN_1000_378a();
    }
    else {
      pcStack_a = (char *)param_2;
      uStack_c = param_2._2_2_;
      pcStack_e = (char *)param_2;
      uStack_10 = 0x1028;
      puStack_12 = (undefined4 *)0x399a;
      pcStack_e = (char *)LSTRLEN();
      puVar2 = (undefined4 *)*(undefined4 *)((int)param_1 + 2);
      uStack_10 = (undefined2)((ulong)puVar2 >> 0x10);
      puStack_12 = (undefined4 *)puVar2;
      puVar1 = (undefined2 *)((int)*puVar2 + 0x30);
      uStack_14 = 0x1080;
      uStack_16 = 0x39ab;
      (*(code *)*puVar1)();
    }
  }
  return param_1;
}



// ==== 1000:39ba  FUN_1000_39ba ====

undefined4 __stdcall16far FUN_1000_39ba(undefined2 param_1,undefined2 param_2)

{
  undefined1 local_24 [16];
  undefined2 uStack_14;
  undefined2 uStack_12;
  undefined1 *puStack_10;
  
  FUN_1028_6e40();
  puStack_10 = local_24;
  uStack_12 = 0x1028;
  uStack_14 = 0x39e0;
  FUN_1028_8448();
  puStack_10 = (undefined1 *)0x1028;
  uStack_12 = 0x39f5;
  FUN_1000_378a();
  return CONCAT22(param_2,param_1);
}



// ==== 1000:3a04  FUN_1000_3a04 ====

undefined4 __stdcall16far FUN_1000_3a04(undefined2 param_1,undefined2 param_2)

{
  undefined1 local_24 [16];
  undefined2 uStack_14;
  undefined2 uStack_12;
  undefined1 *puStack_10;
  
  FUN_1028_6e40();
  puStack_10 = local_24;
  uStack_12 = 0x1028;
  uStack_14 = 0x3a26;
  FUN_1028_8448();
  puStack_10 = (undefined1 *)0x1028;
  uStack_12 = 0x3a3b;
  FUN_1000_378a();
  return CONCAT22(param_2,param_1);
}



// ==== 1000:3a4a  FUN_1000_3a4a ====

undefined4 __stdcall16far FUN_1000_3a4a(undefined2 param_1,undefined2 param_2)

{
  undefined1 local_24 [16];
  undefined2 uStack_14;
  undefined2 uStack_12;
  undefined1 *puStack_10;
  
  FUN_1028_6e40();
  puStack_10 = local_24;
  uStack_12 = 0x1028;
  uStack_14 = 0x3a6c;
  FUN_1028_8448();
  puStack_10 = (undefined1 *)0x1028;
  uStack_12 = 0x3a81;
  FUN_1000_378a();
  return CONCAT22(param_2,param_1);
}



// ==== 1000:3a90  FUN_1000_3a90 ====

undefined4 __stdcall16far FUN_1000_3a90(undefined2 param_1,undefined2 param_2)

{
  undefined1 local_24 [14];
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined1 *puStack_12;
  
  FUN_1028_6e40();
  puStack_12 = local_24;
  uStack_14 = 0x1028;
  uStack_16 = 0x3ab5;
  FUN_1028_8448();
  puStack_12 = (undefined1 *)0x3aca;
  FUN_1000_378a();
  return CONCAT22(param_2,param_1);
}



// ==== 1000:3ada  FUN_1000_3ada ====

undefined4 __stdcall16far FUN_1000_3ada(undefined2 param_1,undefined2 param_2)

{
  undefined1 local_24 [14];
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined1 *puStack_12;
  
  FUN_1028_6e40();
  puStack_12 = local_24;
  uStack_14 = 0x1028;
  uStack_16 = 0x3aff;
  FUN_1028_8448();
  puStack_12 = (undefined1 *)0x3b14;
  FUN_1000_378a();
  return CONCAT22(param_2,param_1);
}



// ==== 1000:3b24  FUN_1000_3b24 ====

undefined4 __stdcall16far FUN_1000_3b24(undefined2 param_1,undefined2 param_2)

{
  undefined1 local_24 [16];
  undefined2 uStack_14;
  undefined2 uStack_12;
  undefined1 *puStack_10;
  
  FUN_1028_6e40();
  puStack_10 = local_24;
  uStack_12 = 0x1028;
  uStack_14 = 0x3b46;
  FUN_1028_8448();
  puStack_10 = (undefined1 *)0x1028;
  uStack_12 = 0x3b5b;
  FUN_1000_378a();
  return CONCAT22(param_2,param_1);
}



// ==== 1000:3b6a  FUN_1000_3b6a ====

undefined4 __stdcall16far FUN_1000_3b6a(undefined2 param_1,undefined2 param_2,undefined4 *param_3)

{
  undefined2 *puVar1;
  
  FUN_1028_6e40();
  if (DAT_1038_00c0 != 0) {
    if (((undefined4 *)param_3 == (undefined4 *)0x0) && (param_3._2_2_ == 0)) {
      FUN_1000_388c(param_1,param_2,0xa61c,0x1028);
    }
    else {
      FUN_1008_0388(0xa8,0x73a,0x1000,(undefined4 *)param_3,param_3._2_2_);
      puVar1 = (undefined2 *)((int)*param_3 + 0x10);
      (*(code *)*puVar1)(0x1008,(undefined4 *)param_3,param_3._2_2_,param_1,param_2);
    }
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1000:3c0e  FUN_1000_3c0e ====

undefined4 __stdcall16far FUN_1000_3c0e(undefined2 param_1,undefined2 param_2)

{
  undefined1 local_24 [14];
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined1 *puStack_12;
  
  FUN_1028_6e40();
  puStack_12 = local_24;
  uStack_14 = 0x1028;
  uStack_16 = 0x3c35;
  FUN_1028_8448();
  puStack_12 = (undefined1 *)0x3c4a;
  FUN_1000_378a();
  return CONCAT22(param_2,param_1);
}



// ==== 1000:3dd2  FUN_1000_3dd2 ====

void __stdcall16far FUN_1000_3dd2(void)

{
  code *pcVar1;
  int iVar2;
  undefined1 local_104 [228];
  undefined2 uStack_20;
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  undefined2 uStack_1a;
  undefined1 *puStack_18;
  
  FUN_1028_6e40();
  if (DAT_1038_00c4 < 1) {
    puStack_18 = local_104;
    uStack_1a = 0x1028;
    uStack_1c = 0x3e43;
    _WSPRINTF();
    if (DAT_1038_00c0 != 0) {
      OUTPUTDEBUGSTRING();
      OUTPUTDEBUGSTRING();
      OUTPUTDEBUGSTRING();
      OUTPUTDEBUGSTRING();
    }
    puStack_18 = (undefined1 *)0x3e87;
    FUN_1020_ab04();
    puStack_18 = (undefined1 *)0x1000;
    uStack_1a = 0x77c;
    uStack_1c = 0x1012;
    uStack_1e = 0x1020;
    uStack_20 = 0x3e9e;
    iVar2 = MESSAGEBOX();
    if (iVar2 != 5) {
      if (iVar2 == 4) {
        pcVar1 = (code *)swi(3);
        (*pcVar1)();
        return;
      }
      FUN_1010_8fae();
    }
  }
  else {
    DAT_1038_00c4 = DAT_1038_00c4 + -1;
  }
  return;
}



// ==== 1000:3ece  FUN_1000_3ece ====

undefined2 * __stdcall16far FUN_1000_3ece(undefined2 *param_1)

{
  FUN_1028_6e40();
  *param_1 = 0xa6f8;
  ((undefined2 *)param_1)[1] = 0x1028;
  return param_1;
}



// ==== 1000:3ef8  FUN_1000_3ef8 ====

void __stdcall16far FUN_1000_3ef8(undefined2 *param_1)

{
  FUN_1028_6e40();
  *param_1 = 0xa6f8;
  ((undefined2 *)param_1)[1] = 0x1028;
  return;
}



// ==== 1000:3f1c  FUN_1000_3f1c ====

void __stdcall16far FUN_1000_3f1c(void)

{
  FUN_1028_6e40();
  return;
}



// ==== 1000:3f32  FUN_1000_3f32 ====

undefined2 __cdecl16far FUN_1000_3f32(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  return param_2;
}



// ==== 1000:3f4c  FUN_1000_3f4c ====

undefined2 * __stdcall16far FUN_1000_3f4c(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1000_84a6((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xa720;
  ((undefined2 *)param_1)[1] = 0x1028;
  return param_1;
}



// ==== 1000:3fb8  FUN_1000_3fb8 ====

undefined2 * __stdcall16far FUN_1000_3fb8(undefined2 *param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1000_84a6((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xa748;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[2] = param_2;
  return param_1;
}



// ==== 1000:3ff8  FUN_1000_3ff8 ====

undefined2 * __stdcall16far
FUN_1000_3ff8(undefined2 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  FUN_1000_84a6((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xa75c;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[2] = param_4;
  ((undefined2 *)param_1)[3] = param_2;
  ((undefined2 *)param_1)[4] = param_3;
  return param_1;
}



// ==== 1000:4048  FUN_1000_4048 ====

void __stdcall16far FUN_1000_4048(undefined4 *param_1)

{
  undefined2 *puVar1;
  
  FUN_1028_6e40();
  puVar1 = (undefined2 *)((int)*param_1 + 0x20);
  (*(code *)*puVar1)(0x1028,(undefined4 *)param_1,(int)((ulong)param_1 >> 0x10),2,0,0);
  return;
}



// ==== 1000:4070  FUN_1000_4070 ====

void __stdcall16far FUN_1000_4070(undefined4 *param_1)

{
  undefined2 *puVar1;
  
  FUN_1028_6e40();
  puVar1 = (undefined2 *)((int)*param_1 + 0x20);
  (*(code *)*puVar1)(0x1028,(undefined4 *)param_1,(int)((ulong)param_1 >> 0x10),0,0,0);
  return;
}



// ==== 1000:4098  FUN_1000_4098 ====

undefined2 __stdcall16far FUN_1000_4098(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 4);
}



// ==== 1000:40d4  FUN_1000_40d4 ====

bool __stdcall16far FUN_1000_40d4(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(int *)((int)param_1 + 4) == 0;
}



// ==== 1000:4100  FUN_1000_4100 ====

undefined2 __cdecl16far FUN_1000_4100(undefined2 *param_1)

{
  FUN_1028_6e40();
  return *param_1;
}



// ==== 1000:411e  FUN_1000_411e ====

undefined2 __cdecl16far FUN_1000_411e(int param_1,int param_2)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if ((param_1 == 0) && (param_2 == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_1028_8234(param_1,param_2);
  }
  return uVar1;
}



// ==== 1000:4158  FUN_1000_4158 ====

void __stdcall16far FUN_1000_4158(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1028_9920(*param_1,((undefined2 *)param_1)[1]);
  return;
}



// ==== 1000:4180  FUN_1000_4180 ====

undefined1 __stdcall16far FUN_1000_4180(int *param_1,int param_2)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if (param_2 < 0) {
    FUN_1000_3dd2(0x53,0xb7e,0x1000);
  }
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  if (((int *)param_1)[2] <= param_2) {
    FUN_1000_3dd2(0x54,0xb7e,0x1000);
  }
  return *(undefined1 *)(*param_1 + param_2);
}



// ==== 1000:41e8  FUN_1000_41e8 ====

undefined1 __stdcall16far FUN_1000_41e8(int *param_1,int param_2)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if (param_2 < 0) {
    FUN_1000_3dd2(0x5c,0xb7e,0x1000);
  }
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  if (((int *)param_1)[2] <= param_2) {
    FUN_1000_3dd2(0x5d,0xb7e,0x1000);
  }
  return *(undefined1 *)(*param_1 + param_2);
}



// ==== 1000:4250  FUN_1000_4250 ====

void __stdcall16far FUN_1000_4250(int *param_1,char param_2,int param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if (param_3 < 0) {
    FUN_1000_3dd2(99,0xb7e,0x1000);
  }
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  if (((int *)param_1)[2] <= param_3) {
    FUN_1000_3dd2(100,0xb7e,0x1000);
  }
  if (param_2 == '\0') {
    FUN_1000_3dd2(0x65,0xb7e,0x1000);
  }
  *(char *)(*param_1 + param_3) = param_2;
  return;
}



// ==== 1000:42da  FUN_1000_42da ====

bool __stdcall16far
FUN_1000_42da(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 in_DX;
  
  FUN_1028_6e40();
  uVar1 = FUN_1000_4100(param_1,param_2);
  iVar2 = FUN_1018_0f9a(param_3,param_4,uVar1,in_DX);
  return iVar2 == 0;
}



// ==== 1000:431c  FUN_1000_431c ====

bool __stdcall16far
FUN_1000_431c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  iVar1 = FUN_1018_0f9a(param_3,param_4,param_1,param_2);
  return iVar1 == 0;
}



// ==== 1000:4354  FUN_1000_4354 ====

bool __stdcall16far
FUN_1000_4354(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  iVar1 = FUN_1018_0f9a(param_1,param_2,param_3,param_4);
  return iVar1 == 0;
}



// ==== 1000:438c  FUN_1000_438c ====

bool __stdcall16far
FUN_1000_438c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 in_DX;
  
  FUN_1028_6e40();
  uVar1 = FUN_1000_4100(param_1,param_2);
  iVar2 = FUN_1018_0f9a(param_3,param_4,uVar1,in_DX);
  return iVar2 != 0;
}



// ==== 1000:43ce  FUN_1000_43ce ====

bool __stdcall16far
FUN_1000_43ce(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  iVar1 = FUN_1018_0f9a(param_3,param_4,param_1,param_2);
  return iVar1 != 0;
}



// ==== 1000:4406  FUN_1000_4406 ====

bool __stdcall16far
FUN_1000_4406(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  iVar1 = FUN_1018_0f9a(param_1,param_2,param_3,param_4);
  return iVar1 != 0;
}



// ==== 1000:443e  FUN_1000_443e ====

bool __stdcall16far
FUN_1000_443e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 in_DX;
  
  FUN_1028_6e40();
  uVar1 = FUN_1000_4100(param_1,param_2);
  iVar2 = FUN_1018_0f9a(param_3,param_4,uVar1,in_DX);
  return iVar2 < 0;
}



// ==== 1000:4480  FUN_1000_4480 ====

bool __stdcall16far
FUN_1000_4480(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  iVar1 = FUN_1018_0f9a(param_3,param_4,param_1,param_2);
  return iVar1 < 0;
}



// ==== 1000:44b8  FUN_1000_44b8 ====

bool __stdcall16far
FUN_1000_44b8(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  iVar1 = FUN_1018_0f9a(param_1,param_2,param_3,param_4);
  return 0 < iVar1;
}



// ==== 1000:44f0  FUN_1000_44f0 ====

bool __stdcall16far
FUN_1000_44f0(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 in_DX;
  
  FUN_1028_6e40();
  uVar1 = FUN_1000_4100(param_1,param_2);
  iVar2 = FUN_1018_0f9a(param_3,param_4,uVar1,in_DX);
  return 0 < iVar2;
}



// ==== 1000:4532  FUN_1000_4532 ====

bool __stdcall16far
FUN_1000_4532(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  iVar1 = FUN_1018_0f9a(param_3,param_4,param_1,param_2);
  return 0 < iVar1;
}



// ==== 1000:456a  FUN_1000_456a ====

bool __stdcall16far
FUN_1000_456a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  iVar1 = FUN_1018_0f9a(param_1,param_2,param_3,param_4);
  return iVar1 < 0;
}



// ==== 1000:45a2  FUN_1000_45a2 ====

bool __stdcall16far
FUN_1000_45a2(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 in_DX;
  
  FUN_1028_6e40();
  uVar1 = FUN_1000_4100(param_1,param_2);
  iVar2 = FUN_1018_0f9a(param_3,param_4,uVar1,in_DX);
  return iVar2 < 1;
}



// ==== 1000:45e4  FUN_1000_45e4 ====

bool __stdcall16far
FUN_1000_45e4(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  iVar1 = FUN_1018_0f9a(param_3,param_4,param_1,param_2);
  return iVar1 < 1;
}



// ==== 1000:461c  FUN_1000_461c ====

bool __stdcall16far
FUN_1000_461c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  iVar1 = FUN_1018_0f9a(param_1,param_2,param_3,param_4);
  return -1 < iVar1;
}



// ==== 1000:4654  FUN_1000_4654 ====

bool __stdcall16far
FUN_1000_4654(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 in_DX;
  
  FUN_1028_6e40();
  uVar1 = FUN_1000_4100(param_1,param_2);
  iVar2 = FUN_1018_0f9a(param_3,param_4,uVar1,in_DX);
  return -1 < iVar2;
}



// ==== 1000:4696  FUN_1000_4696 ====

bool __stdcall16far
FUN_1000_4696(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  iVar1 = FUN_1018_0f9a(param_3,param_4,param_1,param_2);
  return -1 < iVar1;
}



// ==== 1000:46ce  FUN_1000_46ce ====

bool __stdcall16far
FUN_1000_46ce(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  iVar1 = FUN_1018_0f9a(param_1,param_2,param_3,param_4);
  return iVar1 < 1;
}



// ==== 1000:4706  FUN_1000_4706 ====

undefined4 __stdcall16far FUN_1000_4706(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  return CONCAT22(param_2,param_1);
}



// ==== 1000:4722  FUN_1000_4722 ====

undefined2 * __stdcall16far FUN_1000_4722(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  *param_1 = param_2;
  ((undefined2 *)param_1)[1] = param_3;
  return param_1;
}



// ==== 1000:474e  FUN_1000_474e ====

int * __stdcall16far
FUN_1000_474e(int *param_1,uint param_2,uint param_3,uint param_4,undefined2 param_5,
             undefined2 param_6)

{
  int iVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  uint uVar5;
  
  FUN_1028_6e40();
  uVar4 = 0;
  uVar3 = 0x3c;
  uVar2 = FUN_1028_a01e(param_5,param_6,0x18,0);
  uVar5 = (uint)uVar2;
  uVar2 = FUN_1028_a01e(param_4 + uVar5,
                        ((int)param_4 >> 0xf) + (int)((ulong)uVar2 >> 0x10) +
                        (uint)CARRY2(param_4,uVar5),uVar3,uVar4);
  iVar1 = (int)((ulong)uVar2 >> 0x10);
  uVar2 = FUN_1028_a01e(param_3 + (uint)uVar2,
                        ((int)param_3 >> 0xf) + iVar1 + (uint)CARRY2(param_3,(uint)uVar2),iVar1,
                        uVar5);
  *param_1 = param_2 + (uint)uVar2;
  ((int *)param_1)[1] =
       ((int)param_2 >> 0xf) + (int)((ulong)uVar2 >> 0x10) + (uint)CARRY2(param_2,(uint)uVar2);
  return param_1;
}



// ==== 1000:4812  FUN_1000_4812 ====

undefined2 * __stdcall16far FUN_1000_4812(undefined2 *param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = ((undefined2 *)param_2)[1];
  *param_1 = *param_2;
  ((undefined2 *)param_1)[1] = uVar1;
  return param_1;
}



// ==== 1000:4842  FUN_1000_4842 ====

void __stdcall16far FUN_1000_4842(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1028_9f84(*param_1,((undefined2 *)param_1)[1],0x5180,1);
  return;
}



// ==== 1000:48ea  FUN_1000_48ea ====

void __stdcall16far FUN_1000_48ea(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1028_9f84(*param_1,((undefined2 *)param_1)[1],0x3c,0);
  return;
}



// ==== 1000:4964  FUN_1000_4964 ====

undefined4 __stdcall16far FUN_1000_4964(undefined2 *param_1)

{
  FUN_1028_6e40();
  return CONCAT22(((undefined2 *)param_1)[1],*param_1);
}



// ==== 1000:4984  FUN_1000_4984 ====

long __stdcall16far FUN_1000_4984(undefined2 param_1,undefined2 param_2)

{
  undefined2 extraout_DX;
  undefined4 uVar1;
  long lVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  uVar4 = 0;
  uVar3 = 0x3c;
  uVar1 = FUN_1000_48ea(param_1,param_2);
  FUN_1028_a01e(uVar1,uVar3,uVar4);
  lVar2 = FUN_1000_4964(param_1,param_2);
  return lVar2 - CONCAT22(extraout_DX,param_2);
}



// ==== 1000:4a70  FUN_1000_4a70 ====

uint * __stdcall16far FUN_1000_4a70(uint *param_1,uint param_2,int param_3)

{
  uint uVar1;
  
  FUN_1028_6e40();
  uVar1 = *param_1;
  *param_1 = *param_1 - param_2;
  ((uint *)param_1)[1] = (((uint *)param_1)[1] - param_3) - (uint)(uVar1 < param_2);
  return param_1;
}



// ==== 1000:4a9c  FUN_1000_4a9c ====

undefined2 __stdcall16far FUN_1000_4a9c(int *param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if ((*param_1 == param_2) && (((int *)param_1)[1] == param_3)) {
    uVar1 = 1;
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1000:4b4e  FUN_1000_4b4e ====

undefined2 __stdcall16far FUN_1000_4b4e(uint *param_1,uint param_2,int param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if (((int)((uint *)param_1)[1] < param_3) ||
     (((int)((uint *)param_1)[1] <= param_3 && (*param_1 <= param_2)))) {
    uVar1 = 0;
  }
  else {
    uVar1 = 1;
  }
  return uVar1;
}



// ==== 1000:4b8c  FUN_1000_4b8c ====

undefined2 __stdcall16far FUN_1000_4b8c(uint *param_1,uint param_2,int param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if ((param_3 < (int)((uint *)param_1)[1]) ||
     ((param_3 <= (int)((uint *)param_1)[1] && (param_2 < *param_1)))) {
    uVar1 = 0;
  }
  else {
    uVar1 = 1;
  }
  return uVar1;
}



// ==== 1000:4bca  FUN_1000_4bca ====

undefined2 __stdcall16far FUN_1000_4bca(uint *param_1,uint param_2,int param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if (((int)((uint *)param_1)[1] < param_3) ||
     (((int)((uint *)param_1)[1] <= param_3 && (*param_1 < param_2)))) {
    uVar1 = 0;
  }
  else {
    uVar1 = 1;
  }
  return uVar1;
}



// ==== 1000:4c08  FUN_1000_4c08 ====

undefined4 __stdcall16far FUN_1000_4c08(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  return CONCAT22(param_2,param_1);
}



// ==== 1000:4c24  FUN_1000_4c24 ====

undefined2 * __stdcall16far FUN_1000_4c24(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  *param_1 = param_2;
  ((undefined2 *)param_1)[1] = param_3;
  return param_1;
}



// ==== 1000:4c50  FUN_1000_4c50 ====

undefined2 * __stdcall16far FUN_1000_4c50(undefined2 *param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = ((undefined2 *)param_2)[1];
  *param_1 = *param_2;
  ((undefined2 *)param_1)[1] = uVar1;
  return param_1;
}



// ==== 1000:4c80  FUN_1000_4c80 ====

undefined2 * __stdcall16far FUN_1000_4c80(undefined2 *param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = ((undefined2 *)param_2)[1];
  *param_1 = *param_2;
  ((undefined2 *)param_1)[1] = uVar1;
  return param_1;
}



// ==== 1000:4cb0  FUN_1000_4cb0 ====

undefined2 * __stdcall16far FUN_1000_4cb0(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  *param_1 = param_2;
  ((undefined2 *)param_1)[1] = param_3;
  return param_1;
}



// ==== 1000:4cdc  FUN_1000_4cdc ====

undefined4 __stdcall16far FUN_1000_4cdc(undefined2 *param_1)

{
  FUN_1028_6e40();
  return CONCAT22(((undefined2 *)param_1)[1],*param_1);
}



// ==== 1000:4cfc  FUN_1000_4cfc ====

int __stdcall16far FUN_1000_4cfc(undefined2 param_1,undefined2 param_2)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1010_a156(param_1,param_2,0,0);
  return *(int *)((int)uVar1 + 10) + 0x76c;
}



// ==== 1000:4d2c  FUN_1000_4d2c ====

int __stdcall16far FUN_1000_4d2c(undefined2 param_1,undefined2 param_2)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1010_a156(param_1,param_2,0,0);
  return *(int *)((int)uVar1 + 8) + 1;
}



// ==== 1000:4d5c  FUN_1000_4d5c ====

undefined2 __stdcall16far FUN_1000_4d5c(undefined2 param_1,undefined2 param_2)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1010_a156(param_1,param_2,0,0);
  return *(undefined2 *)((int)uVar1 + 6);
}



// ==== 1000:4e12  FUN_1000_4e12 ====

int __stdcall16far FUN_1000_4e12(undefined2 param_1,undefined2 param_2)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1010_a156(param_1,param_2,0,0);
  return *(int *)((int)uVar1 + 0xc) + 1;
}



// ==== 1000:4e42  FUN_1000_4e42 ====

undefined4 __stdcall16far
FUN_1000_4e42(uint *param_1,uint param_2,int param_3,undefined2 param_4,undefined2 param_5)

{
  FUN_1028_6e40();
  FUN_1000_4722(param_4,param_5,*param_1 - param_2,
                (((uint *)param_1)[1] - param_3) - (uint)(*param_1 < param_2));
  return CONCAT22(param_5,param_4);
}



// ==== 1000:4f1c  FUN_1000_4f1c ====

uint * __stdcall16far FUN_1000_4f1c(uint *param_1,uint param_2,int param_3)

{
  uint uVar1;
  
  FUN_1028_6e40();
  uVar1 = *param_1;
  *param_1 = *param_1 - param_2;
  ((uint *)param_1)[1] = (((uint *)param_1)[1] - param_3) - (uint)(uVar1 < param_2);
  return param_1;
}



// ==== 1000:4f48  FUN_1000_4f48 ====

undefined2 __stdcall16far FUN_1000_4f48(int *param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if ((*param_1 == param_2) && (((int *)param_1)[1] == param_3)) {
    uVar1 = 1;
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1000:4ffa  FUN_1000_4ffa ====

undefined2 __stdcall16far FUN_1000_4ffa(uint *param_1,uint param_2,int param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if (((int)((uint *)param_1)[1] < param_3) ||
     (((int)((uint *)param_1)[1] <= param_3 && (*param_1 <= param_2)))) {
    uVar1 = 0;
  }
  else {
    uVar1 = 1;
  }
  return uVar1;
}



// ==== 1000:5038  FUN_1000_5038 ====

undefined2 __stdcall16far FUN_1000_5038(uint *param_1,uint param_2,int param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if ((param_3 < (int)((uint *)param_1)[1]) ||
     ((param_3 <= (int)((uint *)param_1)[1] && (param_2 < *param_1)))) {
    uVar1 = 0;
  }
  else {
    uVar1 = 1;
  }
  return uVar1;
}



// ==== 1000:5076  FUN_1000_5076 ====

undefined2 __stdcall16far FUN_1000_5076(uint *param_1,uint param_2,int param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if (((int)((uint *)param_1)[1] < param_3) ||
     (((int)((uint *)param_1)[1] <= param_3 && (*param_1 < param_2)))) {
    uVar1 = 0;
  }
  else {
    uVar1 = 1;
  }
  return uVar1;
}



// ==== 1000:50b4  FUN_1000_50b4 ====

bool __stdcall16far FUN_1000_50b4(undefined4 param_1)

{
  FUN_1028_6e40();
  return (*(uint *)((int)param_1 + 6) & 1) != 0;
}



// ==== 1000:50e6  FUN_1000_50e6 ====

bool __stdcall16far FUN_1000_50e6(undefined4 param_1)

{
  FUN_1028_6e40();
  return (*(uint *)((int)param_1 + 6) & 1) == 0;
}



// ==== 1000:513a  FUN_1000_513a ====

undefined4 __stdcall16far FUN_1000_513a(undefined4 param_1,undefined1 param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(uint *)(iVar1 + 0x14) < *(int *)(iVar1 + 0x10) + 1U) {
    FUN_1010_818a(iVar1,uVar2);
  }
  *(undefined1 *)*(undefined4 *)(iVar1 + 0x10) = param_2;
  *(int *)(iVar1 + 0x10) = *(int *)(iVar1 + 0x10) + 1;
  return param_1;
}



// ==== 1000:5192  FUN_1000_5192 ====

undefined4 __stdcall16far FUN_1000_5192(undefined4 param_1,undefined2 param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(uint *)(iVar1 + 0x14) < *(int *)(iVar1 + 0x10) + 2U) {
    FUN_1010_818a(iVar1,uVar2);
  }
  *(undefined2 *)*(undefined4 *)(iVar1 + 0x10) = param_2;
  *(int *)(iVar1 + 0x10) = *(int *)(iVar1 + 0x10) + 2;
  return param_1;
}



// ==== 1000:51ea  FUN_1000_51ea ====

undefined4 __stdcall16far FUN_1000_51ea(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(uint *)(iVar2 + 0x14) < *(int *)(iVar2 + 0x10) + 4U) {
    FUN_1010_818a(iVar2,uVar3);
  }
  puVar1 = (undefined2 *)*(undefined4 *)(iVar2 + 0x10);
  *puVar1 = param_2;
  ((undefined2 *)puVar1)[1] = param_3;
  *(int *)(iVar2 + 0x10) = *(int *)(iVar2 + 0x10) + 4;
  return param_1;
}



// ==== 1000:524a  FUN_1000_524a ====

undefined4 __stdcall16far FUN_1000_524a(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(uint *)(iVar2 + 0x14) < *(int *)(iVar2 + 0x10) + 4U) {
    FUN_1010_818a(iVar2,uVar3);
  }
  puVar1 = (undefined2 *)*(undefined4 *)(iVar2 + 0x10);
  *puVar1 = param_2;
  ((undefined2 *)puVar1)[1] = param_3;
  *(int *)(iVar2 + 0x10) = *(int *)(iVar2 + 0x10) + 4;
  return param_1;
}



// ==== 1000:5380  FUN_1000_5380 ====

undefined4 __stdcall16far FUN_1000_5380(undefined4 param_1,undefined1 *param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(uint *)(iVar1 + 0x14) < *(int *)(iVar1 + 0x10) + 1U) {
    FUN_1010_83d0(iVar1,uVar2,1 - (*(int *)(iVar1 + 0x14) - *(int *)(iVar1 + 0x10)));
  }
  *param_2 = *(undefined1 *)*(undefined4 *)(iVar1 + 0x10);
  *(int *)(iVar1 + 0x10) = *(int *)(iVar1 + 0x10) + 1;
  return param_1;
}



// ==== 1000:53fa  FUN_1000_53fa ====

undefined4 __stdcall16far FUN_1000_53fa(undefined4 param_1,undefined2 *param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(uint *)(iVar1 + 0x14) < *(int *)(iVar1 + 0x10) + 2U) {
    FUN_1010_83d0(iVar1,uVar2,2 - (*(int *)(iVar1 + 0x14) - *(int *)(iVar1 + 0x10)));
  }
  *param_2 = *(undefined2 *)*(undefined4 *)(iVar1 + 0x10);
  *(int *)(iVar1 + 0x10) = *(int *)(iVar1 + 0x10) + 2;
  return param_1;
}



// ==== 1000:569e  FUN_1000_569e ====

void __stdcall16far FUN_1000_569e(void)

{
  FUN_1028_6e40();
  return;
}



// ==== 1000:56b4  FUN_1000_56b4 ====

undefined4 __stdcall16far
FUN_1000_56b4(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  FUN_1010_861a(param_3,param_4,param_1,param_2);
  return CONCAT22(param_4,param_3);
}



// ==== 1000:56e2  FUN_1000_56e2 ====

undefined4 __stdcall16far FUN_1000_56e2(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1010_88b6(param_2,param_3,0,0);
  *param_1 = (int)uVar1;
  ((undefined2 *)param_1)[1] = (int)((ulong)uVar1 >> 0x10);
  return CONCAT22(param_3,param_2);
}



// ==== 1000:574e  FUN_1000_574e ====

undefined2 __stdcall16far FUN_1000_574e(undefined2 *param_1)

{
  FUN_1028_6e40();
  return *param_1;
}



// ==== 1000:576a  FUN_1000_576a ====

void __stdcall16far FUN_1000_576a(undefined2 *param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  *param_1 = param_2;
  return;
}



// ==== 1000:57a6  FUN_1000_57a6 ====

void __stdcall16far FUN_1000_57a6(void)

{
  FUN_1028_6e40();
  return;
}



// ==== 1000:57bc  FUN_1000_57bc ====

undefined2 __stdcall16far FUN_1000_57bc(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 8);
}



// ==== 1000:57fa  FUN_1000_57fa ====

void __stdcall16far FUN_1000_57fa(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1010_0246(param_1,param_2,0xffff,0);
  return;
}



// ==== 1000:5820  FUN_1000_5820 ====

undefined1 __stdcall16far FUN_1000_5820(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_2 < 0) || (*(int *)(iVar1 + 8) <= param_2)) {
    FUN_1000_3dd2(0x18,0xb86,0x1000);
  }
  return *(undefined1 *)(*(int *)(iVar1 + 4) + param_2);
}



// ==== 1000:5876  FUN_1000_5876 ====

void __stdcall16far FUN_1000_5876(undefined4 param_1,undefined1 param_2,int param_3)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_3 < 0) || (*(int *)(iVar1 + 8) <= param_3)) {
    FUN_1000_3dd2(0x1b,0xb86,0x1000);
  }
  *(undefined1 *)(*(int *)(iVar1 + 4) + param_3) = param_2;
  return;
}



// ==== 1000:58d0  FUN_1000_58d0 ====

undefined4 __stdcall16far FUN_1000_58d0(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_2 < 0) || (*(int *)(iVar1 + 8) <= param_2)) {
    FUN_1000_3dd2(0x1e,0xb86,0x1000);
  }
  return CONCAT22(*(undefined2 *)(iVar1 + 6),*(int *)(iVar1 + 4) + param_2);
}



// ==== 1000:595a  FUN_1000_595a ====

void __stdcall16far FUN_1000_595a(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  FUN_1000_5820(param_1,param_2,param_3);
  return;
}



// ==== 1000:597e  FUN_1000_597e ====

void __stdcall16far FUN_1000_597e(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  FUN_1000_58d0(param_1,param_2,param_3);
  return;
}



// ==== 1000:59a2  FUN_1000_59a2 ====

undefined2 __stdcall16far FUN_1000_59a2(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 8);
}



// ==== 1000:59e0  FUN_1000_59e0 ====

void __stdcall16far FUN_1000_59e0(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1010_4e1c(param_1,param_2,0xffff,0);
  return;
}



// ==== 1000:5a06  FUN_1000_5a06 ====

undefined2 __stdcall16far FUN_1000_5a06(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_2 < 0) || (*(int *)(iVar1 + 8) <= param_2)) {
    FUN_1000_3dd2(0x33,0xb86,0x1000);
  }
  return *(undefined2 *)(*(int *)(iVar1 + 4) + param_2 * 2);
}



// ==== 1000:5a5e  FUN_1000_5a5e ====

void __stdcall16far FUN_1000_5a5e(undefined4 param_1,undefined2 param_2,int param_3)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_3 < 0) || (*(int *)(iVar1 + 8) <= param_3)) {
    FUN_1000_3dd2(0x36,0xb86,0x1000);
  }
  *(undefined2 *)(*(int *)(iVar1 + 4) + param_3 * 2) = param_2;
  return;
}



// ==== 1000:5aba  FUN_1000_5aba ====

undefined4 __stdcall16far FUN_1000_5aba(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_2 < 0) || (*(int *)(iVar1 + 8) <= param_2)) {
    FUN_1000_3dd2(0x39,0xb86,0x1000);
  }
  return CONCAT22(*(undefined2 *)(iVar1 + 6),*(int *)(iVar1 + 4) + param_2 * 2);
}



// ==== 1000:5b4a  FUN_1000_5b4a ====

void __stdcall16far FUN_1000_5b4a(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  FUN_1000_5a06(param_1,param_2,param_3);
  return;
}



// ==== 1000:5b6e  FUN_1000_5b6e ====

void __stdcall16far FUN_1000_5b6e(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  FUN_1000_5aba(param_1,param_2,param_3);
  return;
}



// ==== 1000:5b92  FUN_1000_5b92 ====

undefined2 __stdcall16far FUN_1000_5b92(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 8);
}



// ==== 1000:5bd0  FUN_1000_5bd0 ====

void __stdcall16far FUN_1000_5bd0(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1010_0eca(param_1,param_2,0xffff,0);
  return;
}



// ==== 1000:5bf6  FUN_1000_5bf6 ====

undefined4 __stdcall16far FUN_1000_5bf6(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_2 < 0) || (*(int *)(iVar1 + 8) <= param_2)) {
    FUN_1000_3dd2(0x4e,0xb86,0x1000);
  }
  puVar2 = (undefined2 *)(*(int *)(iVar1 + 4) + param_2 * 4);
  return CONCAT22(puVar2[1],*puVar2);
}



// ==== 1000:5c54  FUN_1000_5c54 ====

void __stdcall16far
FUN_1000_5c54(undefined4 param_1,undefined2 param_2,undefined2 param_3,int param_4)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  iVar2 = (int)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_4 < 0) || (*(int *)(iVar2 + 8) <= param_4)) {
    FUN_1000_3dd2(0x51,0xb86,0x1000);
  }
  uVar1 = *(undefined2 *)(iVar2 + 6);
  puVar3 = (undefined2 *)(*(int *)(iVar2 + 4) + param_4 * 4);
  *puVar3 = param_2;
  puVar3[1] = param_3;
  return;
}



// ==== 1000:5cb8  FUN_1000_5cb8 ====

undefined4 __stdcall16far FUN_1000_5cb8(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_2 < 0) || (*(int *)(iVar1 + 8) <= param_2)) {
    FUN_1000_3dd2(0x54,0xb86,0x1000);
  }
  return CONCAT22(*(undefined2 *)(iVar1 + 6),*(int *)(iVar1 + 4) + param_2 * 4);
}



// ==== 1000:5d72  FUN_1000_5d72 ====

void __stdcall16far FUN_1000_5d72(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  FUN_1000_5cb8(param_1,param_2,param_3);
  return;
}



// ==== 1000:5d96  FUN_1000_5d96 ====

undefined2 __stdcall16far FUN_1000_5d96(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 8);
}



// ==== 1000:5dd4  FUN_1000_5dd4 ====

void __stdcall16far FUN_1000_5dd4(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1010_4262(param_1,param_2,0xffff,0);
  return;
}



// ==== 1000:5dfa  FUN_1000_5dfa ====

undefined2 __stdcall16far FUN_1000_5dfa(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_2 < 0) || (*(int *)(iVar1 + 8) <= param_2)) {
    FUN_1000_3dd2(0x69,0xb86,0x1000);
  }
  return *(undefined2 *)(*(int *)(iVar1 + 4) + param_2 * 2);
}



// ==== 1000:5e52  FUN_1000_5e52 ====

void __stdcall16far FUN_1000_5e52(undefined4 param_1,undefined2 param_2,int param_3)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_3 < 0) || (*(int *)(iVar1 + 8) <= param_3)) {
    FUN_1000_3dd2(0x6c,0xb86,0x1000);
  }
  *(undefined2 *)(*(int *)(iVar1 + 4) + param_3 * 2) = param_2;
  return;
}



// ==== 1000:5eae  FUN_1000_5eae ====

undefined4 __stdcall16far FUN_1000_5eae(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_2 < 0) || (*(int *)(iVar1 + 8) <= param_2)) {
    FUN_1000_3dd2(0x6f,0xb86,0x1000);
  }
  return CONCAT22(*(undefined2 *)(iVar1 + 6),*(int *)(iVar1 + 4) + param_2 * 2);
}



// ==== 1000:5f3e  FUN_1000_5f3e ====

void __stdcall16far FUN_1000_5f3e(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  FUN_1000_5dfa(param_1,param_2,param_3);
  return;
}



// ==== 1000:5f62  FUN_1000_5f62 ====

void __stdcall16far FUN_1000_5f62(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  FUN_1000_5eae(param_1,param_2,param_3);
  return;
}



// ==== 1000:5f86  FUN_1000_5f86 ====

undefined2 __stdcall16far FUN_1000_5f86(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 8);
}



// ==== 1000:5fa4  FUN_1000_5fa4 ====

int __stdcall16far FUN_1000_5fa4(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(int *)((int)param_1 + 8) + -1;
}



// ==== 1000:5fc4  FUN_1000_5fc4 ====

void __stdcall16far FUN_1000_5fc4(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1010_1b4c(param_1,param_2,0xffff,0);
  return;
}



// ==== 1000:5fea  FUN_1000_5fea ====

undefined4 __stdcall16far FUN_1000_5fea(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_2 < 0) || (*(int *)(iVar1 + 8) <= param_2)) {
    FUN_1000_3dd2(0x84,0xb86,0x1000);
  }
  puVar2 = (undefined2 *)(*(int *)(iVar1 + 4) + param_2 * 4);
  return CONCAT22(puVar2[1],*puVar2);
}



// ==== 1000:604a  FUN_1000_604a ====

void __stdcall16far
FUN_1000_604a(undefined4 param_1,undefined2 param_2,undefined2 param_3,int param_4)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  iVar2 = (int)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_4 < 0) || (*(int *)(iVar2 + 8) <= param_4)) {
    FUN_1000_3dd2(0x87,0xb86,0x1000);
  }
  uVar1 = *(undefined2 *)(iVar2 + 6);
  puVar3 = (undefined2 *)(*(int *)(iVar2 + 4) + param_4 * 4);
  *puVar3 = param_2;
  puVar3[1] = param_3;
  return;
}



// ==== 1000:60b0  FUN_1000_60b0 ====

undefined4 __stdcall16far FUN_1000_60b0(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_2 < 0) || (*(int *)(iVar1 + 8) <= param_2)) {
    FUN_1000_3dd2(0x8a,0xb86,0x1000);
  }
  return CONCAT22(*(undefined2 *)(iVar1 + 6),*(int *)(iVar1 + 4) + param_2 * 4);
}



// ==== 1000:610e  FUN_1000_610e ====

undefined2 __stdcall16far FUN_1000_610e(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = *(undefined2 *)((int)param_1 + 8);
  FUN_1010_1f44((int)param_1,uVar2,param_2,param_3,uVar1);
  return uVar1;
}



// ==== 1000:616a  FUN_1000_616a ====

void __stdcall16far FUN_1000_616a(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  FUN_1000_60b0(param_1,param_2,param_3);
  return;
}



// ==== 1000:618e  FUN_1000_618e ====

undefined2 __stdcall16far FUN_1000_618e(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 8);
}



// ==== 1000:61cc  FUN_1000_61cc ====

void __stdcall16far FUN_1000_61cc(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1010_2748(param_1,param_2,0xffff,0);
  return;
}



// ==== 1000:61f2  FUN_1000_61f2 ====

undefined4 __stdcall16far FUN_1000_61f2(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_2 < 0) || (*(int *)(iVar1 + 8) <= param_2)) {
    FUN_1000_3dd2(0x9f,0xb86,0x1000);
  }
  puVar2 = (undefined2 *)(*(int *)(iVar1 + 4) + param_2 * 4);
  return CONCAT22(puVar2[1],*puVar2);
}



// ==== 1000:6252  FUN_1000_6252 ====

void __stdcall16far
FUN_1000_6252(undefined4 param_1,undefined2 param_2,undefined2 param_3,int param_4)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  iVar2 = (int)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_4 < 0) || (*(int *)(iVar2 + 8) <= param_4)) {
    FUN_1000_3dd2(0xa2,0xb86,0x1000);
  }
  uVar1 = *(undefined2 *)(iVar2 + 6);
  puVar3 = (undefined2 *)(*(int *)(iVar2 + 4) + param_4 * 4);
  *puVar3 = param_2;
  puVar3[1] = param_3;
  return;
}



// ==== 1000:62b8  FUN_1000_62b8 ====

undefined4 __stdcall16far FUN_1000_62b8(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_2 < 0) || (*(int *)(iVar1 + 8) <= param_2)) {
    FUN_1000_3dd2(0xa5,0xb86,0x1000);
  }
  return CONCAT22(*(undefined2 *)(iVar1 + 6),*(int *)(iVar1 + 4) + param_2 * 4);
}



// ==== 1000:6316  FUN_1000_6316 ====

undefined2 __stdcall16far FUN_1000_6316(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = *(undefined2 *)((int)param_1 + 8);
  FUN_1010_2b40((int)param_1,uVar2,param_2,param_3,uVar1);
  return uVar1;
}



// ==== 1000:6372  FUN_1000_6372 ====

void __stdcall16far FUN_1000_6372(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  FUN_1000_62b8(param_1,param_2,param_3);
  return;
}



// ==== 1000:6396  FUN_1000_6396 ====

undefined2 __stdcall16far FUN_1000_6396(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 8);
}



// ==== 1000:63d4  FUN_1000_63d4 ====

void __stdcall16far FUN_1000_63d4(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1010_350e(param_1,param_2,0xffff,0);
  return;
}



// ==== 1000:64cc  FUN_1000_64cc ====

undefined4 __stdcall16far FUN_1000_64cc(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_2 < 0) || (*(int *)(iVar1 + 8) <= param_2)) {
    FUN_1000_3dd2(0xc0,0xb86,0x1000);
  }
  return CONCAT22(*(undefined2 *)(iVar1 + 6),*(int *)(iVar1 + 4) + param_2 * 8);
}



// ==== 1000:652c  FUN_1000_652c ====

undefined2 __stdcall16far FUN_1000_652c(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = *(undefined2 *)((int)param_1 + 8);
  FUN_1010_3950((int)param_1,uVar2,param_2,param_3,uVar1);
  return uVar1;
}



// ==== 1000:6594  FUN_1000_6594 ====

void __stdcall16far FUN_1000_6594(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  FUN_1000_64cc(param_1,param_2,param_3);
  return;
}



// ==== 1000:65b8  FUN_1000_65b8 ====

undefined2 __stdcall16far FUN_1000_65b8(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 0xc);
}



// ==== 1000:65d6  FUN_1000_65d6 ====

bool __stdcall16far FUN_1000_65d6(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(int *)((int)param_1 + 0xc) == 0;
}



// ==== 1000:6602  FUN_1000_6602 ====

undefined4 __stdcall16far FUN_1000_6602(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(int *)(iVar1 + 4) == 0) && (*(int *)(iVar1 + 6) == 0)) {
    FUN_1000_3dd2(0xd3,0xb86,0x1000);
  }
  return CONCAT22(*(undefined2 *)(iVar1 + 6),*(int *)(iVar1 + 4) + 8);
}



// ==== 1000:66a4  FUN_1000_66a4 ====

undefined4 __stdcall16far FUN_1000_66a4(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(int *)(iVar1 + 8) == 0) && (*(int *)(iVar1 + 10) == 0)) {
    FUN_1000_3dd2(0xd9,0xb86,0x1000);
  }
  return CONCAT22(*(undefined2 *)(iVar1 + 10),*(int *)(iVar1 + 8) + 8);
}



// ==== 1000:6746  FUN_1000_6746 ====

undefined4 __stdcall16far FUN_1000_6746(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  return CONCAT22(*(undefined2 *)((int)param_1 + 6),*(undefined2 *)((int)param_1 + 4));
}



// ==== 1000:678a  FUN_1000_678a ====

undefined2 * __stdcall16far FUN_1000_678a(undefined2 param_1,undefined2 param_2,undefined2 *param_3)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 *puVar6;
  
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  puVar1 = (undefined2 *)((undefined2 *)param_3)[1];
  puVar6 = (undefined2 *)CONCAT22(puVar1,puVar1);
  iVar3 = FUN_1010_7506(1,0xc,puVar1,puVar1);
  if (iVar3 == 0) {
    puVar6 = (undefined2 *)CONCAT22((int)((ulong)puVar6 >> 0x10),(undefined2 *)0x1000);
    FUN_1000_3dd2(0xe4,0xb86,0x1000);
  }
  uVar5 = (undefined2)((ulong)puVar6 >> 0x10);
  uVar2 = ((undefined2 *)puVar6)[1];
  *param_3 = *puVar6;
  ((undefined2 *)param_3)[1] = uVar2;
  return (undefined2 *)CONCAT22(uVar5,(undefined2 *)puVar6 + 4);
}



// ==== 1000:67fc  FUN_1000_67fc ====

undefined4 __stdcall16far FUN_1000_67fc(undefined2 param_1,undefined2 param_2,undefined2 *param_3)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 *puVar6;
  
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  puVar3 = (undefined2 *)((undefined2 *)param_3)[1];
  puVar6 = (undefined2 *)CONCAT22(puVar3,puVar3);
  iVar2 = FUN_1010_7506(1,0xc,puVar3,puVar3);
  if (iVar2 == 0) {
    puVar6 = (undefined2 *)CONCAT22((int)((ulong)puVar6 >> 0x10),(undefined2 *)0x1000);
    FUN_1000_3dd2(0xe9,0xb86,0x1000);
  }
  uVar5 = (undefined2)((ulong)puVar6 >> 0x10);
  puVar3 = (undefined2 *)puVar6;
  uVar1 = puVar3[1];
  *param_3 = *puVar6;
  ((undefined2 *)param_3)[1] = uVar1;
  return CONCAT22(puVar3[5],puVar3[4]);
}



// ==== 1000:686c  FUN_1000_686c ====

undefined4 __stdcall16far FUN_1000_686c(undefined2 param_1,undefined2 param_2,undefined2 *param_3)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  iVar1 = ((undefined2 *)param_3)[1];
  iVar5 = iVar1;
  iVar3 = FUN_1010_7506(1,0xc,iVar1,iVar1);
  if (iVar3 == 0) {
    iVar5 = 0x1000;
    FUN_1000_3dd2(0xee,0xb86,0x1000);
  }
  uVar2 = *(undefined2 *)(iVar5 + 6);
  *param_3 = *(undefined2 *)(iVar5 + 4);
  ((undefined2 *)param_3)[1] = uVar2;
  return CONCAT22(iVar1,iVar5 + 8);
}



// ==== 1000:69ac  FUN_1000_69ac ====

undefined4 __stdcall16far FUN_1000_69ac(void)

{
  int iVar1;
  int in_stack_0000000a;
  int iVar2;
  
  FUN_1028_6e40();
  iVar2 = in_stack_0000000a;
  iVar1 = FUN_1010_7506(1,0xc,in_stack_0000000a,in_stack_0000000a);
  if (iVar1 == 0) {
    iVar2 = 0x1000;
    FUN_1000_3dd2(0xfc,0xb86,0x1000);
  }
  return CONCAT22(*(undefined2 *)(iVar2 + 10),*(undefined2 *)(iVar2 + 8));
}



// ==== 1000:6a04  FUN_1000_6a04 ====

void __stdcall16far
FUN_1000_6a04(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,int param_6)

{
  int iVar1;
  int iVar2;
  
  FUN_1028_6e40();
  iVar2 = param_6;
  iVar1 = FUN_1010_7506(1,0xc,param_6,param_6);
  if (iVar1 == 0) {
    iVar2 = 0x1000;
    FUN_1000_3dd2(0x100,0xb86,0x1000);
  }
  *(undefined2 *)(iVar2 + 8) = param_3;
  *(undefined2 *)(iVar2 + 10) = param_4;
  return;
}



// ==== 1000:6a62  FUN_1000_6a62 ====

undefined2 __stdcall16far FUN_1000_6a62(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 0xc);
}



// ==== 1000:6aac  FUN_1000_6aac ====

undefined4 __stdcall16far FUN_1000_6aac(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(int *)(iVar1 + 4) == 0) && (*(int *)(iVar1 + 6) == 0)) {
    FUN_1000_3dd2(0x10b,0xb86,0x1000);
  }
  return CONCAT22(*(undefined2 *)(iVar1 + 6),*(int *)(iVar1 + 4) + 8);
}



// ==== 1000:6b4e  FUN_1000_6b4e ====

undefined4 __stdcall16far FUN_1000_6b4e(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(int *)(iVar1 + 8) == 0) && (*(int *)(iVar1 + 10) == 0)) {
    FUN_1000_3dd2(0x111,0xb86,0x1000);
  }
  return CONCAT22(*(undefined2 *)(iVar1 + 10),*(int *)(iVar1 + 8) + 8);
}



// ==== 1000:6bf0  FUN_1000_6bf0 ====

undefined4 __stdcall16far FUN_1000_6bf0(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  return CONCAT22(*(undefined2 *)((int)param_1 + 6),*(undefined2 *)((int)param_1 + 4));
}



// ==== 1000:6ca6  FUN_1000_6ca6 ====

undefined4 __stdcall16far FUN_1000_6ca6(undefined2 param_1,undefined2 param_2,undefined2 *param_3)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 *puVar6;
  
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  puVar3 = (undefined2 *)((undefined2 *)param_3)[1];
  puVar6 = (undefined2 *)CONCAT22(puVar3,puVar3);
  iVar2 = FUN_1010_7506(1,0xc,puVar3,puVar3);
  if (iVar2 == 0) {
    puVar6 = (undefined2 *)CONCAT22((int)((ulong)puVar6 >> 0x10),(undefined2 *)0x1000);
    FUN_1000_3dd2(0x121,0xb86,0x1000);
  }
  uVar5 = (undefined2)((ulong)puVar6 >> 0x10);
  puVar3 = (undefined2 *)puVar6;
  uVar1 = puVar3[1];
  *param_3 = *puVar6;
  ((undefined2 *)param_3)[1] = uVar1;
  return CONCAT22(puVar3[5],puVar3[4]);
}



// ==== 1000:6d16  FUN_1000_6d16 ====

undefined4 __stdcall16far FUN_1000_6d16(undefined2 param_1,undefined2 param_2,undefined2 *param_3)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  iVar1 = ((undefined2 *)param_3)[1];
  iVar5 = iVar1;
  iVar3 = FUN_1010_7506(1,0xc,iVar1,iVar1);
  if (iVar3 == 0) {
    iVar5 = 0x1000;
    FUN_1000_3dd2(0x126,0xb86,0x1000);
  }
  uVar2 = *(undefined2 *)(iVar5 + 6);
  *param_3 = *(undefined2 *)(iVar5 + 4);
  ((undefined2 *)param_3)[1] = uVar2;
  return CONCAT22(iVar1,iVar5 + 8);
}



// ==== 1000:6e56  FUN_1000_6e56 ====

undefined4 __stdcall16far FUN_1000_6e56(void)

{
  int iVar1;
  int in_stack_0000000a;
  int iVar2;
  
  FUN_1028_6e40();
  iVar2 = in_stack_0000000a;
  iVar1 = FUN_1010_7506(1,0xc,in_stack_0000000a,in_stack_0000000a);
  if (iVar1 == 0) {
    iVar2 = 0x1000;
    FUN_1000_3dd2(0x134,0xb86,0x1000);
  }
  return CONCAT22(*(undefined2 *)(iVar2 + 10),*(undefined2 *)(iVar2 + 8));
}



// ==== 1000:6eae  FUN_1000_6eae ====

void __stdcall16far
FUN_1000_6eae(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,int param_6)

{
  int iVar1;
  int iVar2;
  
  FUN_1028_6e40();
  iVar2 = param_6;
  iVar1 = FUN_1010_7506(1,0xc,param_6,param_6);
  if (iVar1 == 0) {
    iVar2 = 0x1000;
    FUN_1000_3dd2(0x138,0xb86,0x1000);
  }
  *(undefined2 *)(iVar2 + 8) = param_3;
  *(undefined2 *)(iVar2 + 10) = param_4;
  return;
}



// ==== 1000:6f0c  FUN_1000_6f0c ====

undefined2 __stdcall16far FUN_1000_6f0c(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 0xc);
}



// ==== 1000:6f56  FUN_1000_6f56 ====

undefined4 __stdcall16far FUN_1000_6f56(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(int *)(iVar1 + 4) == 0) && (*(int *)(iVar1 + 6) == 0)) {
    FUN_1000_3dd2(0x143,0xb86,0x1000);
  }
  return CONCAT22(*(undefined2 *)(iVar1 + 6),*(int *)(iVar1 + 4) + 8);
}



// ==== 1000:700c  FUN_1000_700c ====

undefined4 __stdcall16far FUN_1000_700c(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(int *)(iVar1 + 8) == 0) && (*(int *)(iVar1 + 10) == 0)) {
    FUN_1000_3dd2(0x149,0xb86,0x1000);
  }
  return CONCAT22(*(undefined2 *)(iVar1 + 10),*(int *)(iVar1 + 8) + 8);
}



// ==== 1000:70c2  FUN_1000_70c2 ====

undefined4 __stdcall16far FUN_1000_70c2(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  return CONCAT22(*(undefined2 *)((int)param_1 + 6),*(undefined2 *)((int)param_1 + 4));
}



// ==== 1000:7178  FUN_1000_7178 ====

undefined4 __stdcall16far
FUN_1000_7178(undefined2 param_1,undefined2 param_2,undefined2 *param_3,undefined2 param_4,
             undefined2 param_5)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 *puVar6;
  
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  puVar1 = (undefined2 *)((undefined2 *)param_3)[1];
  puVar6 = (undefined2 *)CONCAT22(puVar1,puVar1);
  iVar3 = FUN_1010_7506(1,0x10,puVar1,puVar1);
  if (iVar3 == 0) {
    puVar6 = (undefined2 *)CONCAT22((int)((ulong)puVar6 >> 0x10),(undefined2 *)0x1000);
    FUN_1000_3dd2(0x159,0xb86,0x1000);
  }
  uVar5 = (undefined2)((ulong)puVar6 >> 0x10);
  uVar2 = ((undefined2 *)puVar6)[1];
  *param_3 = *puVar6;
  ((undefined2 *)param_3)[1] = uVar2;
  FUN_1008_2bcc(param_4,param_5,(undefined2 *)puVar6 + 4,uVar5);
  return CONCAT22(param_5,param_4);
}



// ==== 1000:72f4  FUN_1000_72f4 ====

undefined4 __stdcall16far FUN_1000_72f4(void)

{
  int iVar1;
  int in_stack_0000000a;
  int iVar2;
  
  FUN_1028_6e40();
  iVar2 = in_stack_0000000a;
  iVar1 = FUN_1010_7506(1,0x10,in_stack_0000000a,in_stack_0000000a);
  if (iVar1 == 0) {
    iVar2 = 0x1000;
    FUN_1000_3dd2(0x168,0xb86,0x1000);
  }
  return CONCAT22(in_stack_0000000a,iVar2 + 8);
}



// ==== 1000:734e  FUN_1000_734e ====

undefined4 __stdcall16far FUN_1000_734e(void)

{
  int iVar1;
  int in_stack_0000000a;
  undefined2 in_stack_0000000c;
  undefined2 in_stack_0000000e;
  int iVar2;
  
  FUN_1028_6e40();
  iVar2 = in_stack_0000000a;
  iVar1 = FUN_1010_7506(1,0x10,in_stack_0000000a,in_stack_0000000a);
  if (iVar1 == 0) {
    iVar2 = 0x1000;
    FUN_1000_3dd2(0x16c,0xb86,0x1000);
  }
  FUN_1008_2bcc(in_stack_0000000c,in_stack_0000000e,iVar2 + 8,in_stack_0000000a);
  return CONCAT22(in_stack_0000000e,in_stack_0000000c);
}



// ==== 1000:746a  FUN_1000_746a ====

void __stdcall16far
FUN_1000_746a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  undefined2 *puVar1;
  
  FUN_1028_6e40();
  puVar1 = (undefined2 *)FUN_1018_d07e(param_1,param_2,param_5);
  *puVar1 = param_3;
  ((undefined2 *)puVar1)[1] = param_4;
  return;
}



// ==== 1000:74a0  FUN_1000_74a0 ====

undefined4 __stdcall16far FUN_1000_74a0(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  if (*(int *)((int)param_1 + 10) == 0) {
    uVar1 = 0;
    uVar2 = 0;
  }
  else {
    uVar1 = 0xffff;
    uVar2 = 0xffff;
  }
  return CONCAT22(uVar2,uVar1);
}



// ==== 1000:74d2  FUN_1000_74d2 ====

undefined2 __stdcall16far FUN_1000_74d2(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 8);
}



// ==== 1000:753a  FUN_1000_753a ====

void __stdcall16far
FUN_1000_753a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  undefined2 *puVar1;
  
  FUN_1028_6e40();
  puVar1 = (undefined2 *)FUN_1018_8bdc(param_1,param_2,param_4,param_5);
  *puVar1 = param_3;
  return;
}



// ==== 1000:756c  FUN_1000_756c ====

undefined4 __stdcall16far FUN_1000_756c(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  if (*(int *)((int)param_1 + 10) == 0) {
    uVar1 = 0;
    uVar2 = 0;
  }
  else {
    uVar1 = 0xffff;
    uVar2 = 0xffff;
  }
  return CONCAT22(uVar2,uVar1);
}



// ==== 1000:759e  FUN_1000_759e ====

undefined2 __stdcall16far FUN_1000_759e(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 8);
}



// ==== 1000:7606  FUN_1000_7606 ====

void __stdcall16far
FUN_1000_7606(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  undefined2 *puVar1;
  
  FUN_1028_6e40();
  puVar1 = (undefined2 *)FUN_1018_8028(param_1,param_2,param_5,param_6);
  *puVar1 = param_3;
  ((undefined2 *)puVar1)[1] = param_4;
  return;
}



// ==== 1000:763e  FUN_1000_763e ====

undefined4 __stdcall16far FUN_1000_763e(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  if (*(int *)((int)param_1 + 10) == 0) {
    uVar1 = 0;
    uVar2 = 0;
  }
  else {
    uVar1 = 0xffff;
    uVar2 = 0xffff;
  }
  return CONCAT22(uVar2,uVar1);
}



// ==== 1000:7670  FUN_1000_7670 ====

undefined2 __stdcall16far FUN_1000_7670(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 8);
}



// ==== 1000:76d8  FUN_1000_76d8 ====

void __stdcall16far
FUN_1000_76d8(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  undefined2 *puVar1;
  
  FUN_1028_6e40();
  puVar1 = (undefined2 *)FUN_1018_c36a(param_1,param_2,param_5);
  *puVar1 = param_3;
  ((undefined2 *)puVar1)[1] = param_4;
  return;
}



// ==== 1000:770e  FUN_1000_770e ====

undefined4 __stdcall16far FUN_1000_770e(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  if (*(int *)((int)param_1 + 10) == 0) {
    uVar1 = 0;
    uVar2 = 0;
  }
  else {
    uVar1 = 0xffff;
    uVar2 = 0xffff;
  }
  return CONCAT22(uVar2,uVar1);
}



// ==== 1000:7740  FUN_1000_7740 ====

undefined2 __stdcall16far FUN_1000_7740(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 8);
}



// ==== 1000:77a8  FUN_1000_77a8 ====

void __stdcall16far
FUN_1000_77a8(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  undefined2 *puVar1;
  
  FUN_1028_6e40();
  puVar1 = (undefined2 *)FUN_1018_a738(param_1,param_2,param_5,param_6);
  *puVar1 = param_3;
  ((undefined2 *)puVar1)[1] = param_4;
  return;
}



// ==== 1000:77e0  FUN_1000_77e0 ====

undefined4 __stdcall16far FUN_1000_77e0(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  if (*(int *)((int)param_1 + 10) == 0) {
    uVar1 = 0;
    uVar2 = 0;
  }
  else {
    uVar1 = 0xffff;
    uVar2 = 0xffff;
  }
  return CONCAT22(uVar2,uVar1);
}



// ==== 1000:7812  FUN_1000_7812 ====

undefined2 __stdcall16far FUN_1000_7812(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 8);
}



// ==== 1000:787a  FUN_1000_787a ====

void __stdcall16far
FUN_1000_787a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  undefined2 *puVar1;
  
  FUN_1028_6e40();
  puVar1 = (undefined2 *)FUN_1018_98c6(param_1,param_2,param_5,param_6);
  *puVar1 = param_3;
  ((undefined2 *)puVar1)[1] = param_4;
  return;
}



// ==== 1000:78b2  FUN_1000_78b2 ====

undefined4 __stdcall16far FUN_1000_78b2(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  if (*(int *)((int)param_1 + 10) == 0) {
    uVar1 = 0;
    uVar2 = 0;
  }
  else {
    uVar1 = 0xffff;
    uVar2 = 0xffff;
  }
  return CONCAT22(uVar2,uVar1);
}



// ==== 1000:78e4  FUN_1000_78e4 ====

undefined2 __stdcall16far FUN_1000_78e4(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 8);
}



// ==== 1000:794c  FUN_1000_794c ====

void __stdcall16far
FUN_1000_794c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_b4a4(param_1,param_2,param_5,param_6);
  FUN_1008_2f16(uVar1,param_3,param_4);
  return;
}



// ==== 1000:7980  FUN_1000_7980 ====

undefined4 __stdcall16far FUN_1000_7980(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  if (*(int *)((int)param_1 + 10) == 0) {
    uVar1 = 0;
    uVar2 = 0;
  }
  else {
    uVar1 = 0xffff;
    uVar2 = 0xffff;
  }
  return CONCAT22(uVar2,uVar1);
}



// ==== 1000:79b2  FUN_1000_79b2 ====

undefined2 __stdcall16far FUN_1000_79b2(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 8);
}



// ==== 1000:7a02  FUN_1000_7a02 ====

undefined4 __stdcall16far FUN_1000_7a02(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 0x5e) == 0) {
    FUN_1010_97ae(param_2,param_3,1,0);
  }
  else {
    FUN_1008_2dbc(param_2,param_3,*(int *)(iVar1 + 0x40) + *(int *)(iVar1 + 0x5e),
                  *(undefined2 *)(iVar1 + 0x42));
  }
  return CONCAT22(param_3,param_2);
}



// ==== 1000:7a9a  FUN_1000_7a9a ====

bool __stdcall16far FUN_1000_7a9a(undefined4 param_1)

{
  FUN_1028_6e40();
  return (*(uint *)((int)param_1 + 0x58) & 1) != 0;
}



// ==== 1000:7ada  FUN_1000_7ada ====

void __stdcall16far FUN_1000_7ada(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(int *)((int)param_1 + 0x14) == 0) {
    FUN_1000_3dd2(0x1b,0xb92,0x1000);
  }
  FUN_1018_3a5e((int)param_1,uVar1,param_2,param_3,0,0x401);
  return;
}



// ==== 1000:7b28  FUN_1000_7b28 ====

undefined4 __stdcall16far FUN_1000_7b28(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  FUN_1008_2dbc(param_2,param_3,*(int *)((int)param_1 + 0x30) + 0x12,
                *(undefined2 *)((int)param_1 + 0x32));
  return CONCAT22(param_3,param_2);
}



// ==== 1000:7b94  FUN_1000_7b94 ====

undefined2 __stdcall16far FUN_1000_7b94(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 0x34);
}



// ==== 1000:7d24  FUN_1000_7d24 ====

bool __stdcall16far FUN_1000_7d24(undefined4 param_1)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = *(undefined4 *)((int)param_1 + 0x28);
  return (*(uint *)((int)uVar1 + 0xc) & 1) != 0;
}



// ==== 1000:7d68  FUN_1000_7d68 ====

bool __stdcall16far FUN_1000_7d68(undefined4 param_1)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = *(undefined4 *)((int)param_1 + 0x28);
  return (*(uint *)((int)uVar1 + 0xc) & 2) != 0;
}



// ==== 1000:7dac  FUN_1000_7dac ====

undefined2 __stdcall16far FUN_1000_7dac(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = FUN_1000_7d68(param_1,param_2);
  if ((iVar1 == 0) && (iVar1 = FUN_1000_7d24(param_1,param_2), iVar1 == 0)) {
    uVar2 = 1;
  }
  else {
    uVar2 = 0;
  }
  return uVar2;
}



// ==== 1000:7e36  FUN_1000_7e36 ====

undefined2 __stdcall16far FUN_1000_7e36(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = FUN_1000_7d68((int)param_1,param_1._2_2_);
  if (iVar1 == 0) {
    uVar2 = 0xffff;
  }
  else {
    uVar2 = *(undefined2 *)((int)*(undefined4 *)((int)param_1 + 0x28) + 0x10);
  }
  return uVar2;
}



// ==== 1000:7e70  FUN_1000_7e70 ====

undefined2 __stdcall16far FUN_1000_7e70(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = FUN_1000_7d68((int)param_1,param_1._2_2_);
  if (iVar1 == 0) {
    uVar2 = 0xffff;
  }
  else {
    uVar2 = *(undefined2 *)((int)*(undefined4 *)((int)param_1 + 0x28) + 0x12);
  }
  return uVar2;
}



// ==== 1000:7eaa  FUN_1000_7eaa ====

void __stdcall16far FUN_1000_7eaa(undefined4 param_1)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = *(undefined4 *)((int)param_1 + 0x28);
  GLOBALLOCK(0x1028,*(undefined2 *)((int)uVar1 + 6));
  return;
}



// ==== 1000:7ed0  FUN_1000_7ed0 ====

undefined4 __stdcall16far FUN_1000_7ed0(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 uVar1;
  int *piVar2;
  
  FUN_1028_6e40();
  uVar1 = *(undefined4 *)((int)param_1 + 0x28);
  piVar2 = (int *)GLOBALLOCK(0x1028,*(undefined2 *)((int)uVar1 + 8));
  FUN_1008_2dbc(param_2,param_3,(int)(int *)piVar2 + *piVar2,(int)((ulong)piVar2 >> 0x10));
  return CONCAT22(param_3,param_2);
}



// ==== 1000:7f6c  FUN_1000_7f6c ====

undefined4 __stdcall16far FUN_1000_7f6c(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  undefined4 uVar2;
  
  FUN_1028_6e40();
  uVar2 = *(undefined4 *)((int)param_1 + 0x28);
  uVar2 = GLOBALLOCK(0x1028,*(undefined2 *)((int)uVar2 + 8));
  uVar1 = (undefined2)((ulong)uVar2 >> 0x10);
  FUN_1008_2dbc(param_2,param_3,(int)uVar2 + *(int *)((int)uVar2 + 4),uVar1);
  return CONCAT22(param_3,param_2);
}



// ==== 1000:7fba  FUN_1000_7fba ====

bool __stdcall16far FUN_1000_7fba(undefined4 param_1)

{
  FUN_1028_6e40();
  return (*(uint *)((int)param_1 + 0x30) & 0x40) != 0;
}



// ==== 1000:7ffa  FUN_1000_7ffa ====

undefined4 __stdcall16far FUN_1000_7ffa(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  FUN_1008_2dbc(param_2,param_3,*(undefined2 *)((int)param_1 + 0x38),
                *(undefined2 *)((int)param_1 + 0x3a));
  return CONCAT22(param_3,param_2);
}



// ==== 1000:802c  FUN_1000_802c ====

undefined4 __stdcall16far FUN_1000_802c(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  FUN_1008_2dbc(param_2,param_3,*(undefined2 *)((int)param_1 + 0x34),
                *(undefined2 *)((int)param_1 + 0x36));
  return CONCAT22(param_3,param_2);
}



// ==== 1000:805e  FUN_1000_805e ====

bool __stdcall16far FUN_1000_805e(undefined4 param_1)

{
  FUN_1028_6e40();
  return (*(uint *)((int)param_1 + 0x30) & 1) != 0;
}



// ==== 1000:809e  FUN_1000_809e ====

bool __stdcall16far FUN_1000_809e(undefined4 param_1)

{
  FUN_1028_6e40();
  return (*(uint *)((int)param_1 + 0x30) & 8) != 0;
}



// ==== 1000:80de  FUN_1000_80de ====

bool __stdcall16far FUN_1000_80de(undefined4 param_1)

{
  FUN_1028_6e40();
  return (*(uint *)((int)param_1 + 0x30) & 4) != 0;
}



// ==== 1000:811e  FUN_1000_811e ====

bool __stdcall16far FUN_1000_811e(undefined4 param_1)

{
  FUN_1028_6e40();
  return (*(uint *)((int)param_1 + 0x30) & 2) != 0;
}



// ==== 1000:815e  FUN_1000_815e ====

bool __stdcall16far FUN_1000_815e(undefined4 param_1)

{
  FUN_1028_6e40();
  return (*(uint *)((int)param_1 + 0x30) & 0x10) != 0;
}



// ==== 1000:819e  FUN_1000_819e ====

bool __stdcall16far FUN_1000_819e(undefined4 param_1)

{
  FUN_1028_6e40();
  return (*(uint *)((int)param_1 + 0x30) & 0x20) != 0;
}



// ==== 1000:81de  FUN_1000_81de ====

undefined4 __stdcall16far FUN_1000_81de(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1028_9c4e(param_1,param_2,0,0x14);
  return CONCAT22(param_2,param_1);
}



// ==== 1000:820c  FUN_1000_820c ====

undefined2 __stdcall16far FUN_1000_820c(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 0x28);
}



// ==== 1000:841e  FUN_1000_841e ====

undefined2 __stdcall16far FUN_1000_841e(undefined4 *param_1)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = *(undefined4 *)((int)*param_1 + 0x28);
  return *(undefined2 *)((int)uVar1 + 0x16);
}



// ==== 1000:8442  FUN_1000_8442 ====

undefined2 __stdcall16far FUN_1000_8442(undefined4 *param_1)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = *(undefined4 *)((int)*param_1 + 0x28);
  return *(undefined2 *)((int)uVar1 + 0x10);
}



// ==== 1000:8466  FUN_1000_8466 ====

undefined2 __stdcall16far FUN_1000_8466(undefined4 *param_1)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = *(undefined4 *)((int)*param_1 + 0x28);
  return *(undefined2 *)((int)uVar1 + 0x12);
}



// ==== 1000:848a  FUN_1000_848a ====

undefined4 __stdcall16far FUN_1000_848a(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  return CONCAT22(param_2,param_1);
}



// ==== 1000:84a6  FUN_1000_84a6 ====

undefined2 * __stdcall16far FUN_1000_84a6(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xa70c;
  ((undefined2 *)param_1)[1] = 0x1028;
  return param_1;
}



// ==== 1000:871e  FUN_1000_871e ====

void __stdcall16far FUN_1000_871e(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1010_7476(param_1,param_2);
  return;
}



// ==== 1000:87cc  FUN_1000_87cc ====

void __stdcall16far FUN_1000_87cc(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  long lVar5;
  undefined1 local_54 [50];
  undefined2 uStack_22;
  undefined2 uStack_20;
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  undefined2 uStack_1a;
  undefined2 uStack_18;
  undefined1 *puStack_16;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(int *)(iVar2 + 2) == 1000) {
    iVar2 = FUN_1028_a0fc();
    if (iVar2 == 0) {
      FUN_1000_3dd2();
    }
    uVar3 = 0x1080;
    lVar5 = GLOBALLOCK();
    if (lVar5 == 0) {
      uVar3 = 0x1000;
      FUN_1000_3dd2();
    }
    uStack_18 = 0x8869;
    puStack_16 = (undefined1 *)uVar3;
    FUN_1010_8ecc();
    GLOBALUNLOCK();
  }
  else if (*(int *)(iVar2 + 2) == 0x3e2) {
    iVar1 = FUN_1028_a0fc();
    iVar2 = *(int *)(iVar2 + 6);
    if (iVar1 == 0) {
      FUN_1000_3dd2();
    }
    if (iVar2 == 0) {
      FUN_1000_3dd2();
    }
    uVar4 = 0x1080;
    lVar5 = GLOBALLOCK();
    uVar3 = (undefined2)((ulong)lVar5 >> 0x10);
    if (lVar5 == 0) {
      uVar4 = 0x1000;
      FUN_1000_3dd2();
    }
    local_54[0] = 0;
    if (iVar1 != 0) {
      uVar4 = 0x1080;
      GLOBALGETATOMNAME();
    }
    if ((-0x4001 < *(int *)((int)lVar5 + 2)) && (*(int *)((int)lVar5 + 2) < 0)) {
      uVar4 = 0x1080;
      puStack_16 = (undefined1 *)0x8970;
      GETCLIPBOARDFORMATNAME();
    }
    puStack_16 = local_54;
    uStack_18 = param_3;
    uStack_1a = param_2;
    uStack_1c = 0x1000;
    uStack_1e = 0x2bea;
    uStack_22 = 0x89aa;
    uStack_20 = uVar4;
    FUN_1010_8ecc();
    GLOBALUNLOCK();
  }
  return;
}



// ==== 1000:89be  FUN_1000_89be ====

undefined2 __stdcall16far FUN_1000_89be(undefined2 *param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  int unaff_SS;
  int *local_5c;
  undefined1 local_58 [58];
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  undefined2 uStack_1a;
  undefined2 uStack_18;
  int iStack_16;
  int iStack_14;
  int iStack_12;
  undefined2 *puStack_10;
  undefined1 *local_8;
  int iVar4;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  if ((param_2 == 0) && (param_3 == 0)) {
    uVar3 = 0x1000;
    puStack_10 = (undefined2 *)0x89f0;
    FUN_1000_3dd2();
  }
  if (((undefined2 *)param_1 == (undefined2 *)0x0) && (param_1._2_2_ == 0)) {
    uVar3 = 0x1000;
    puStack_10 = (undefined2 *)0x8a15;
    uVar1 = FUN_1000_3dd2();
  }
  else {
    uVar1 = 0;
  }
  if (((((((undefined2 *)param_1)[1] != 0x200) && (((undefined2 *)param_1)[1] != 0xa0)) &&
       (((undefined2 *)param_1)[1] != 0x84)) &&
      ((((undefined2 *)param_1)[1] != 0x20 && (((undefined2 *)param_1)[1] != 0x19)))) &&
     ((((undefined2 *)param_1)[1] != 0x121 && (((undefined2 *)param_1)[1] != 0x1f)))) {
    local_8 = (undefined1 *)0x0;
    iVar4 = 0;
    if ((uint)((undefined2 *)param_1)[1] < 0xc000) {
      if ((uint)((undefined2 *)param_1)[1] < 0x400) {
        local_5c = &DAT_1000_2864;
        while (*local_5c != 0) {
          if (*local_5c == ((undefined2 *)param_1)[1]) {
            iVar4 = ((int)((int *)local_5c + -0x1432) >> 1) * 4;
            local_8 = (undefined1 *)*(undefined2 *)(iVar4 + 0x298a);
            iVar4 = *(int *)(iVar4 + 0x298c);
            break;
          }
          local_5c = (int *)CONCAT22(local_5c._2_2_,(int *)local_5c + 1);
        }
      }
      else {
        puStack_10 = (undefined2 *)local_58;
        iStack_14 = 0x8ae5;
        iStack_12 = uVar3;
        FUN_1028_8448();
        local_8 = local_58;
        uVar3 = 0x1028;
        iVar4 = unaff_SS;
      }
    }
    else {
      local_8 = (undefined1 *)((undefined2 *)param_1)[1];
      iStack_12 = 0x8aa4;
      puStack_10 = (undefined2 *)uVar3;
      iVar2 = GETCLIPBOARDFORMATNAME();
      uVar3 = 0x1080;
      if (iVar2 != 0) {
        local_8 = local_58;
        iVar4 = unaff_SS;
      }
    }
    if ((local_8 == (undefined1 *)0x0) && (iVar4 == 0)) {
      puStack_10 = (undefined2 *)*param_1;
      iStack_12 = param_3;
      iStack_14 = param_2;
      iStack_16 = 0x1000;
      uStack_18 = 0x2c58;
      uStack_1c = 0x8bd2;
      uStack_1a = uVar3;
      uVar1 = FUN_1010_8ecc();
    }
    else {
      puStack_10 = (undefined2 *)((undefined2 *)param_1)[4];
      iStack_12 = *param_1;
      iStack_14 = param_3;
      iStack_16 = param_2;
      uStack_18 = 0x1000;
      uStack_1a = 0x2c28;
      uStack_1e = 0x8b9b;
      uStack_1c = uVar3;
      uVar1 = FUN_1010_8ecc();
    }
    if ((0x3df < (uint)((undefined2 *)param_1)[1]) && ((uint)((undefined2 *)param_1)[1] < 0x3e9)) {
      puStack_10 = (undefined2 *)&DAT_1038_1010;
      iStack_12 = 0x8c02;
      uVar1 = FUN_1000_87cc();
    }
  }
  return uVar1;
}


