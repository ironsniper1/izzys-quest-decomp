// Decompiled by Ghidra from AUTOIZZY.EXE, block Code6

// ==== 1028:0184  FUN_1028_0184 ====

undefined4 __stdcall16far FUN_1028_0184(void)

{
  FUN_1028_6e40();
  return 0x1038040e;
}



// ==== 1028:01ba  FUN_1028_01ba ====

void __cdecl16far FUN_1028_01ba(void)

{
  FUN_1028_6e40();
  FUN_1010_705a(0x1028,1,0x1b0c,0x1038);
  return;
}



// ==== 1028:01dc  FUN_1028_01dc ====

void __cdecl16far FUN_1028_01dc(void)

{
  FUN_1008_06f4(0x1b10,0x422,0x1038);
  return;
}



// ==== 1028:01f8  FUN_1028_01f8 ====

undefined4 __stdcall16far FUN_1028_01f8(void)

{
  FUN_1028_6e40();
  return 0x10380422;
}



// ==== 1028:0250  FUN_1028_0250 ====

void __stdcall16far
FUN_1028_0250(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined4 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  FUN_1028_6e40();
  uVar5 = 0x1028;
  uVar4 = 0xace0;
  uVar3 = 0x1028;
  uVar2 = 0xb450;
  uVar1 = FUN_1000_388c(param_3,param_4,0xb44e,0x1028);
  uVar1 = FUN_1000_3b24(uVar1,param_1);
  uVar1 = FUN_1000_388c(uVar1,uVar2,uVar3);
  uVar1 = FUN_1000_3b24(uVar1,param_2);
  FUN_1000_388c(uVar1,uVar4,uVar5);
  return;
}



// ==== 1028:02a6  FUN_1028_02a6 ====

void __stdcall16far
FUN_1028_02a6(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined4 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  FUN_1028_6e40();
  uVar5 = 0x1028;
  uVar4 = 0xace0;
  uVar3 = 0x1028;
  uVar2 = 0xa640;
  uVar1 = FUN_1000_388c(param_3,param_4,0xb44e,0x1028);
  uVar1 = FUN_1000_3b24(uVar1,param_1);
  uVar1 = FUN_1000_388c(uVar1,uVar2,uVar3);
  uVar1 = FUN_1000_3b24(uVar1,param_2);
  FUN_1000_388c(uVar1,uVar4,uVar5);
  return;
}



// ==== 1028:038e  FUN_1028_038e ====

void __stdcall16far FUN_1028_038e(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  int in_DX;
  
  FUN_1028_6e40();
  iVar1 = FUN_1000_3f32(10,param_1,param_2);
  if ((iVar1 != 0) || (in_DX != 0)) {
    FUN_1028_0414(in_DX,in_DX);
  }
  return;
}



// ==== 1028:03dc  FUN_1028_03dc ====

void __cdecl16far FUN_1028_03dc(void)

{
  FUN_1008_06f4(0x1b17,0x436,0x1038);
  return;
}



// ==== 1028:03f8  FUN_1028_03f8 ====

undefined4 __stdcall16far FUN_1028_03f8(void)

{
  FUN_1028_6e40();
  return 0x10380436;
}



// ==== 1028:0414  FUN_1028_0414 ====

undefined2 * __stdcall16far FUN_1028_0414(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xb25e;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[2] = 0;
  ((undefined2 *)param_1)[3] = 0;
  ((undefined2 *)param_1)[4] = 0;
  return param_1;
}



// ==== 1028:0464  FUN_1028_0464 ====

void __stdcall16far FUN_1028_0464(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_049a(param_1,param_2);
  return;
}



// ==== 1028:0486  FUN_1028_0486 ====

void __stdcall16far FUN_1028_0486(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_04d6((int)param_1,param_1._2_2_,param_2,param_3);
  uVar2 = *(undefined2 *)((int)param_1 + 4);
  uVar1 = FUN_1000_388c(param_2,param_3,0x1cd4,0x1000);
  FUN_1000_3a4a(uVar1,uVar2);
  uVar2 = *(undefined2 *)((int)param_1 + 6);
  uVar1 = FUN_1000_388c(param_2,param_3,0x1cde,0x1000);
  FUN_1000_3a4a(uVar1,uVar2);
  uVar2 = *(undefined2 *)((int)param_1 + 8);
  uVar1 = FUN_1000_388c(param_2,param_3,0x1cee,0x1000);
  FUN_1000_3b24(uVar1,uVar2);
  return;
}



// ==== 1028:050c  FUN_1028_050c ====

void __cdecl16far FUN_1028_050c(void)

{
  FUN_1008_6f68(0x1b50,2,4,0x436,0x1038);
  return;
}



// ==== 1028:052c  FUN_1028_052c ====

void __cdecl16far FUN_1028_052c(void)

{
  FUN_1028_6e40();
  FUN_1008_730c(0x1b50);
  return;
}



// ==== 1028:0548  FUN_1028_0548 ====

undefined4 __stdcall16far FUN_1028_0548(int param_1)

{
  undefined2 uVar1;
  long lVar2;
  int iVar3;
  
  FUN_1028_6e40();
  lVar2 = FUN_1008_700e(0x1b50,param_1);
  uVar1 = (undefined2)((ulong)lVar2 >> 0x10);
  iVar3 = (int)lVar2;
  if ((lVar2 != 0) && (*(int *)(iVar3 + 4) != param_1)) {
    iVar3 = 0x1028;
    FUN_1000_3dd2(0x67,0,0x1028);
  }
  return CONCAT22(uVar1,iVar3);
}



// ==== 1028:05aa  FUN_1028_05aa ====

bool __stdcall16far FUN_1028_05aa(undefined4 *param_1,int param_2)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined4 *)param_1;
  if (*(int *)(puVar2 + 1) != 0) {
    FUN_1000_3dd2(0x6d,0,0x1028);
  }
  if (*(int *)((int)puVar2 + 6) != 0) {
    FUN_1000_3dd2(0x6e,0,0x1028);
  }
  if (param_2 != 0) {
    *(int *)(puVar2 + 1) = param_2;
    FUN_1008_719e(0x1b50,puVar2,uVar3,param_2);
    puVar1 = (undefined2 *)((int)*param_1 + 0x14);
    (*(code *)*puVar1)(0x1008,puVar2,uVar3,*(undefined2 *)(puVar2 + 1));
  }
  return param_2 != 0;
}



// ==== 1028:063e  FUN_1028_063e ====

int __stdcall16far FUN_1028_063e(undefined4 *param_1)

{
  int iVar1;
  undefined2 *puVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar5 = 0x1028;
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  iVar1 = *(int *)(puVar3 + 1);
  if (iVar1 != 0) {
    uVar5 = 0x1008;
    FUN_1008_7216(0x1b50,*(undefined2 *)(puVar3 + 1));
  }
  puVar2 = (undefined2 *)((int)*param_1 + 0x1c);
  (*(code *)*puVar2)(uVar5,puVar3,uVar4);
  *(undefined2 *)(puVar3 + 1) = 0;
  return iVar1;
}



// ==== 1028:06c8  FUN_1028_06c8 ====

void __stdcall16far FUN_1028_06c8(undefined2 *param_1)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined2 *)param_1;
  *param_1 = 0xb25e;
  puVar2[1] = 0x1028;
  if (puVar2[2] != 0) {
    uVar1 = FUN_1028_063e(puVar2,uVar3);
    DELETEDC(0x1028,uVar1);
  }
  FUN_1000_3ef8(puVar2,uVar3);
  return;
}



// ==== 1028:0736  FUN_1028_0736 ====

void __stdcall16far FUN_1028_0736(undefined4 param_1,undefined2 param_2)

{
  int iVar1;
  int iVar2;
  int unaff_DI;
  int iVar3;
  undefined2 unaff_SS;
  int local_8;
  
  FUN_1028_6e40();
  iVar3 = (int)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  local_8 = *(int *)(iVar2 + 4);
  iVar1 = FUN_1008_6c6c(0x1b50,&local_8,unaff_SS);
  if (((iVar1 != 0) && (local_8 == iVar2)) && (unaff_DI == iVar3)) {
    local_8 = 0x1000;
    FUN_1010_8ecc(0x1cfe);
    local_8 = 0x1028;
    FUN_1000_3dd2(0x9e,0);
  }
  *(undefined2 *)(iVar2 + 4) = param_2;
  return;
}



// ==== 1028:07a6  FUN_1028_07a6 ====

void __stdcall16far FUN_1028_07a6(undefined4 param_1)

{
  FUN_1028_6e40();
  *(undefined2 *)((int)param_1 + 6) = 0;
  return;
}



// ==== 1028:09b8  FUN_1028_09b8 ====

void __stdcall16far
FUN_1028_09b8(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  if (DAT_1038_1bfa == 0) {
    ESCAPE(0x1028,0,0,param_3,param_4,0,9);
  }
  else {
    SETABORTPROC(0x1028,param_3,param_4);
  }
  return;
}



// ==== 1028:0a0a  FUN_1028_0a0a ====

void __stdcall16far FUN_1028_0a0a(undefined4 param_1)

{
  FUN_1028_6e40();
  if (DAT_1038_1bfa == 0) {
    ESCAPE(0x1028,0,0,0,0,0,2);
  }
  else {
    ABORTDOC(0x1028,*(undefined2 *)((int)param_1 + 4));
  }
  return;
}



// ==== 1028:0a54  FUN_1028_0a54 ====

void __stdcall16far FUN_1028_0a54(undefined4 param_1)

{
  FUN_1028_6e40();
  if (DAT_1038_1bfa == 0) {
    ESCAPE(0x1028,0,0,0,0,0,0xb);
  }
  else {
    ENDDOC(0x1028,*(undefined2 *)((int)param_1 + 4));
  }
  return;
}



// ==== 1028:0a9e  FUN_1028_0a9e ====

undefined2 __stdcall16far FUN_1028_0a9e(undefined4 param_1)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    uVar3 = 0x1000;
    FUN_1000_3dd2(0xfe,0,0x1028);
  }
  if (*(int *)(iVar1 + 6) != 0) {
    unaff_DI = SAVEDC(uVar3,*(undefined2 *)(iVar1 + 6));
    uVar3 = 0x1080;
  }
  if ((*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) &&
     (iVar1 = SAVEDC(uVar3,*(undefined2 *)(iVar1 + 4)), iVar1 != 0)) {
    unaff_DI = 0xffff;
  }
  return unaff_DI;
}



// ==== 1028:0b20  FUN_1028_0b20 ====

int __stdcall16far FUN_1028_0b20(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  int iVar4;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x10a,0,0x1028);
  }
  if ((*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) && (param_2 != -1)) {
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x10b,0,0x1028);
  }
  iVar4 = 1;
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    iVar4 = RESTOREDC(uVar3,param_2);
    uVar3 = 0x1080;
  }
  if (*(int *)(iVar1 + 6) != 0) {
    if ((iVar4 == 0) || (iVar1 = RESTOREDC(uVar3,param_2), iVar1 == 0)) {
      iVar4 = 0;
    }
    else {
      iVar4 = 1;
    }
  }
  return iVar4;
}



// ==== 1028:0cc2  FUN_1028_0cc2 ====

void __stdcall16far FUN_1028_0cc2(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 unaff_DI;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(int *)(iVar2 + 4) == 0) {
    FUN_1000_3dd2(299,0,0x1028);
  }
  if (*(int *)(iVar2 + 4) != *(int *)(iVar2 + 6)) {
    uVar1 = FUN_1018_106a(param_2,param_3);
    unaff_DI = SELECTOBJECT(0x1018,uVar1);
  }
  if (*(int *)(iVar2 + 6) != 0) {
    uVar3 = FUN_1018_106a(param_2,param_3);
    unaff_DI = SELECTOBJECT(0x1018,uVar3);
  }
  FUN_1028_2a06(unaff_DI);
  return;
}



// ==== 1028:0d58  FUN_1028_0d58 ====

void __stdcall16far FUN_1028_0d58(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 unaff_DI;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(int *)(iVar2 + 4) == 0) {
    FUN_1000_3dd2(0x136,0,0x1028);
  }
  if (*(int *)(iVar2 + 4) != *(int *)(iVar2 + 6)) {
    uVar1 = FUN_1018_106a(param_2,param_3);
    unaff_DI = SELECTOBJECT(0x1018,uVar1);
  }
  if (*(int *)(iVar2 + 6) != 0) {
    uVar3 = FUN_1018_106a(param_2,param_3);
    unaff_DI = SELECTOBJECT(0x1018,uVar3);
  }
  FUN_1028_2a06(unaff_DI);
  return;
}



// ==== 1028:0f14  FUN_1028_0f14 ====

void __stdcall16far
FUN_1028_0f14(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if (*(int *)((int)param_1 + 4) == 0) {
    FUN_1000_3dd2(0x157,0,0x1028);
  }
  uVar1 = FUN_1018_106a(param_3,param_4);
  uVar1 = SELECTPALETTE(0x1018,param_2,uVar1);
  FUN_1028_2a06(uVar1);
  return;
}



// ==== 1028:0f6c  FUN_1028_0f6c ====

undefined4 __stdcall16far FUN_1028_0f6c(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  undefined2 in_stack_0000fff8;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    in_stack_0000fff8 = 0x1028;
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x15f,0,0x1028);
  }
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    uVar4 = SETBKCOLOR(uVar3,param_2,param_3);
    unaff_DI = (undefined2)((ulong)uVar4 >> 0x10);
    in_stack_0000fff8 = (undefined2)uVar4;
    uVar3 = 0x1080;
  }
  uVar4 = CONCAT22(unaff_DI,in_stack_0000fff8);
  if (*(int *)(iVar1 + 6) != 0) {
    uVar4 = SETBKCOLOR(uVar3,param_2,param_3);
  }
  return uVar4;
}



// ==== 1028:0ffa  FUN_1028_0ffa ====

undefined2 __stdcall16far FUN_1028_0ffa(undefined4 param_1,undefined2 param_2)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x16a,0,0x1028);
  }
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    unaff_DI = SETBKMODE(uVar3,param_2);
    uVar3 = 0x1080;
  }
  if (*(int *)(iVar1 + 6) != 0) {
    unaff_DI = SETBKMODE(uVar3,param_2);
  }
  return unaff_DI;
}



// ==== 1028:1078  FUN_1028_1078 ====

undefined2 __stdcall16far FUN_1028_1078(undefined4 param_1,undefined2 param_2)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x175,0,0x1028);
  }
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    unaff_DI = SETPOLYFILLMODE(uVar3,param_2);
    uVar3 = 0x1080;
  }
  if (*(int *)(iVar1 + 6) != 0) {
    unaff_DI = SETPOLYFILLMODE(uVar3,param_2);
  }
  return unaff_DI;
}



// ==== 1028:10f6  FUN_1028_10f6 ====

undefined2 __stdcall16far FUN_1028_10f6(undefined4 param_1,undefined2 param_2)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x180,0,0x1028);
  }
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    unaff_DI = SETROP2(uVar3,param_2);
    uVar3 = 0x1080;
  }
  if (*(int *)(iVar1 + 6) != 0) {
    unaff_DI = SETROP2(uVar3,param_2);
  }
  return unaff_DI;
}



// ==== 1028:1174  FUN_1028_1174 ====

undefined2 __stdcall16far FUN_1028_1174(undefined4 param_1,undefined2 param_2)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x18b,0,0x1028);
  }
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    unaff_DI = SETSTRETCHBLTMODE(uVar3,param_2);
    uVar3 = 0x1080;
  }
  if (*(int *)(iVar1 + 6) != 0) {
    unaff_DI = SETSTRETCHBLTMODE(uVar3,param_2);
  }
  return unaff_DI;
}



// ==== 1028:11f2  FUN_1028_11f2 ====

undefined4 __stdcall16far FUN_1028_11f2(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  undefined2 in_stack_0000fff8;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    in_stack_0000fff8 = 0x1028;
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x196,0,0x1028);
  }
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    uVar4 = SETTEXTCOLOR(uVar3,param_2,param_3);
    unaff_DI = (undefined2)((ulong)uVar4 >> 0x10);
    in_stack_0000fff8 = (undefined2)uVar4;
    uVar3 = 0x1080;
  }
  uVar4 = CONCAT22(unaff_DI,in_stack_0000fff8);
  if (*(int *)(iVar1 + 6) != 0) {
    uVar4 = SETTEXTCOLOR(uVar3,param_2,param_3);
  }
  return uVar4;
}



// ==== 1028:12fe  FUN_1028_12fe ====

undefined2 * __stdcall16far
FUN_1028_12fe(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 *param_4)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined4 uVar4;
  undefined2 *puVar5;
  undefined4 local_c;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    local_c._2_2_ = 0;
    local_c._0_2_ = 0x1ac;
    uVar3 = 0x1000;
    FUN_1000_3dd2();
  }
  local_c._2_2_ = (int)register0x00000010 + -8;
  local_c._0_2_ = uVar3;
  FUN_1018_03e4();
  uVar3 = unaff_SS;
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    local_c._2_2_ = param_3;
    local_c._0_2_ = param_2;
    local_c = SETVIEWPORTORG(0x1018);
    puVar5 = (undefined2 *)FUN_1018_0488(&local_c,unaff_SS);
    unaff_DI = ((undefined2 *)puVar5)[1];
    uVar3 = *puVar5;
  }
  if (*(int *)(iVar1 + 6) != 0) {
    local_c._2_2_ = *(undefined2 *)(iVar1 + 6);
    local_c._0_2_ = param_3;
    uVar4 = SETVIEWPORTORG(0x1018,param_2);
    local_c._0_2_ = (undefined2)((ulong)uVar4 >> 0x10);
    puVar5 = (undefined2 *)FUN_1018_0488(&local_c,unaff_SS,(int)uVar4);
    uVar3 = *puVar5;
    unaff_DI = ((undefined2 *)puVar5)[1];
  }
  *param_4 = uVar3;
  ((undefined2 *)param_4)[1] = unaff_DI;
  return param_4;
}



// ==== 1028:167a  FUN_1028_167a ====

undefined2 * __stdcall16far
FUN_1028_167a(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 *param_4)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined4 uVar4;
  undefined2 *puVar5;
  undefined4 local_c;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    local_c._2_2_ = 0;
    local_c._0_2_ = 0x1d8;
    uVar3 = 0x1000;
    FUN_1000_3dd2();
  }
  local_c._2_2_ = (int)register0x00000010 + -8;
  local_c._0_2_ = uVar3;
  FUN_1018_03e4();
  uVar3 = unaff_SS;
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    local_c._2_2_ = param_3;
    local_c._0_2_ = param_2;
    local_c = SETWINDOWORG(0x1018);
    puVar5 = (undefined2 *)FUN_1018_0488(&local_c,unaff_SS);
    unaff_DI = ((undefined2 *)puVar5)[1];
    uVar3 = *puVar5;
  }
  if (*(int *)(iVar1 + 6) != 0) {
    local_c._2_2_ = *(undefined2 *)(iVar1 + 6);
    local_c._0_2_ = param_3;
    uVar4 = SETWINDOWORG(0x1018,param_2);
    local_c._0_2_ = (undefined2)((ulong)uVar4 >> 0x10);
    puVar5 = (undefined2 *)FUN_1018_0488(&local_c,unaff_SS,(int)uVar4);
    uVar3 = *puVar5;
    unaff_DI = ((undefined2 *)puVar5)[1];
  }
  *param_4 = uVar3;
  ((undefined2 *)param_4)[1] = unaff_DI;
  return param_4;
}



// ==== 1028:1ad0  FUN_1028_1ad0 ====

undefined2 __stdcall16far
FUN_1028_1ad0(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x216,0,0x1028);
  }
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    unaff_DI = EXCLUDECLIPRECT(uVar3,param_2,param_3,param_4,param_5);
    uVar3 = 0x1080;
  }
  if (*(int *)(iVar1 + 6) != 0) {
    unaff_DI = EXCLUDECLIPRECT(uVar3,param_2,param_3,param_4,param_5);
  }
  return unaff_DI;
}



// ==== 1028:1b60  FUN_1028_1b60 ====

undefined2 __stdcall16far FUN_1028_1b60(undefined4 param_1,undefined2 *param_2)

{
  int iVar1;
  undefined2 *puVar2;
  undefined2 unaff_DI;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar5 = 0x1028;
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    uVar5 = 0x1000;
    FUN_1000_3dd2(0x221,0,0x1028);
  }
  puVar2 = (undefined2 *)param_2;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    unaff_DI = EXCLUDECLIPRECT(uVar5,puVar2[3],puVar2[2],puVar2[1],*param_2);
    uVar5 = 0x1080;
  }
  if (*(int *)(iVar1 + 6) != 0) {
    unaff_DI = EXCLUDECLIPRECT(uVar5,puVar2[3],puVar2[2],puVar2[1],*param_2);
  }
  return unaff_DI;
}



// ==== 1028:1c0e  FUN_1028_1c0e ====

undefined2 __stdcall16far
FUN_1028_1c0e(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x22e,0,0x1028);
  }
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    unaff_DI = INTERSECTCLIPRECT(uVar3,param_2,param_3,param_4,param_5);
    uVar3 = 0x1080;
  }
  if (*(int *)(iVar1 + 6) != 0) {
    unaff_DI = INTERSECTCLIPRECT(uVar3,param_2,param_3,param_4,param_5);
  }
  return unaff_DI;
}



// ==== 1028:1c9e  FUN_1028_1c9e ====

undefined2 __stdcall16far FUN_1028_1c9e(undefined4 param_1,undefined2 *param_2)

{
  int iVar1;
  undefined2 *puVar2;
  undefined2 unaff_DI;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar5 = 0x1028;
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    uVar5 = 0x1000;
    FUN_1000_3dd2(0x239,0,0x1028);
  }
  puVar2 = (undefined2 *)param_2;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    unaff_DI = INTERSECTCLIPRECT(uVar5,puVar2[3],puVar2[2],puVar2[1],*param_2);
    uVar5 = 0x1080;
  }
  if (*(int *)(iVar1 + 6) != 0) {
    unaff_DI = INTERSECTCLIPRECT(uVar5,puVar2[3],puVar2[2],puVar2[1],*param_2);
  }
  return unaff_DI;
}



// ==== 1028:1d4c  FUN_1028_1d4c ====

undefined2 __stdcall16far FUN_1028_1d4c(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x246,0,0x1028);
  }
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    unaff_DI = OFFSETCLIPRGN(uVar3,param_2,param_3);
    uVar3 = 0x1080;
  }
  if (*(int *)(iVar1 + 6) != 0) {
    unaff_DI = OFFSETCLIPRGN(uVar3,param_2,param_3);
  }
  return unaff_DI;
}



// ==== 1028:1dd0  FUN_1028_1dd0 ====

undefined2 __stdcall16far FUN_1028_1dd0(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x251,0,0x1028);
  }
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    unaff_DI = OFFSETCLIPRGN(uVar3,param_3,param_2);
    uVar3 = 0x1080;
  }
  if (*(int *)(iVar1 + 6) != 0) {
    unaff_DI = OFFSETCLIPRGN(uVar3,param_3,param_2);
  }
  return unaff_DI;
}



// ==== 1028:1e54  FUN_1028_1e54 ====

undefined2 * __stdcall16far
FUN_1028_1e54(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 *param_4)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined4 uVar4;
  undefined2 *puVar5;
  undefined4 local_c;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    local_c._2_2_ = 0;
    local_c._0_2_ = 0x25d;
    uVar3 = 0x1000;
    FUN_1000_3dd2();
  }
  local_c._2_2_ = (int)register0x00000010 + -8;
  local_c._0_2_ = uVar3;
  FUN_1018_03e4();
  uVar3 = unaff_SS;
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    local_c._2_2_ = param_3;
    local_c._0_2_ = param_2;
    local_c = MOVETO(0x1018);
    puVar5 = (undefined2 *)FUN_1018_0488(&local_c,unaff_SS);
    unaff_DI = ((undefined2 *)puVar5)[1];
    uVar3 = *puVar5;
  }
  if (*(int *)(iVar1 + 6) != 0) {
    local_c._2_2_ = *(undefined2 *)(iVar1 + 6);
    local_c._0_2_ = param_3;
    uVar4 = MOVETO(0x1018,param_2);
    local_c._0_2_ = (undefined2)((ulong)uVar4 >> 0x10);
    puVar5 = (undefined2 *)FUN_1018_0488(&local_c,unaff_SS,(int)uVar4);
    uVar3 = *puVar5;
    unaff_DI = ((undefined2 *)puVar5)[1];
  }
  *param_4 = uVar3;
  ((undefined2 *)param_4)[1] = unaff_DI;
  return param_4;
}



// ==== 1028:20ac  FUN_1028_20ac ====

undefined2 __stdcall16far FUN_1028_20ac(undefined4 param_1,undefined2 param_2)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x287,0,0x1028);
  }
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    unaff_DI = SETTEXTCHARACTEREXTRA(uVar3,param_2);
    uVar3 = 0x1080;
  }
  if (*(int *)(iVar1 + 6) != 0) {
    unaff_DI = SETTEXTCHARACTEREXTRA(uVar3,param_2);
  }
  return unaff_DI;
}



// ==== 1028:212a  FUN_1028_212a ====

undefined4 __stdcall16far FUN_1028_212a(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  undefined2 in_stack_0000fff8;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) == 0) {
    in_stack_0000fff8 = 0x1028;
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x292,0,0x1028);
  }
  if (*(int *)(iVar1 + 4) != *(int *)(iVar1 + 6)) {
    uVar4 = SETMAPPERFLAGS(uVar3,param_2,param_3);
    unaff_DI = (undefined2)((ulong)uVar4 >> 0x10);
    in_stack_0000fff8 = (undefined2)uVar4;
    uVar3 = 0x1080;
  }
  uVar4 = CONCAT22(unaff_DI,in_stack_0000fff8);
  if (*(int *)(iVar1 + 6) != 0) {
    uVar4 = SETMAPPERFLAGS(uVar3,param_2,param_3);
  }
  return uVar4;
}



// ==== 1028:21b8  FUN_1028_21b8 ====

void __stdcall16far FUN_1028_21b8(undefined2 param_1,undefined2 param_2,undefined2 *param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 local_c;
  undefined2 local_a;
  
  FUN_1028_6e40();
  local_a = (undefined2 *)param_3;
  local_c = 4;
  iVar1 = FUN_1010_7506(1);
  if (iVar1 == 0) {
    local_a = (undefined2 *)0x0;
    local_c = 0x2a0;
    FUN_1000_3dd2();
  }
  local_a = &local_c;
  local_c = param_2;
  FUN_1018_20be(param_1);
  local_a = (undefined2 *)((int)register0x00000010 + -8);
  local_c = param_2;
  FUN_1018_2052(param_1);
  local_a = (undefined2 *)*param_3;
  local_c = 0x1018;
  local_a = (undefined2 *)FUN_1028_9cfa();
  local_c = FUN_1028_9cfa();
  uVar2 = MULDIV(0x1028);
  *param_3 = uVar2;
  local_a = (undefined2 *)((undefined2 *)param_3)[1];
  local_c = FUN_1028_9cfa();
  uVar2 = FUN_1028_9cfa(local_a);
  uVar2 = MULDIV(0x1028,uVar2);
  ((undefined2 *)param_3)[1] = uVar2;
  return;
}



// ==== 1028:2272  FUN_1028_2272 ====

void __stdcall16far FUN_1028_2272(undefined2 param_1,undefined2 param_2,undefined2 *param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_DI;
  undefined2 local_c;
  undefined2 local_a;
  
  FUN_1028_6e40();
  local_a = (undefined2 *)param_3;
  local_c = 4;
  iVar1 = FUN_1010_7506(1);
  if (iVar1 == 0) {
    local_a = (undefined2 *)0x0;
    local_c = 0x2aa;
    FUN_1000_3dd2();
  }
  local_a = &local_c;
  local_c = param_2;
  FUN_1018_20be(param_1);
  local_a = (undefined2 *)((int)register0x00000010 + -8);
  local_c = param_2;
  FUN_1018_2052(param_1);
  uVar2 = *param_3;
  local_a = (undefined2 *)local_c;
  local_c = 0x1018;
  local_a = (undefined2 *)FUN_1028_9cfa();
  local_c = uVar2;
  local_c = FUN_1028_9cfa();
  uVar2 = MULDIV(0x1028);
  *param_3 = uVar2;
  local_c = ((undefined2 *)param_3)[1];
  local_a = (undefined2 *)local_c;
  local_c = FUN_1028_9cfa();
  uVar2 = FUN_1028_9cfa(unaff_DI);
  uVar2 = MULDIV(0x1028,uVar2);
  ((undefined2 *)param_3)[1] = uVar2;
  return;
}



// ==== 1028:2348  FUN_1028_2348 ====

undefined4 __stdcall16far FUN_1028_2348(void)

{
  FUN_1028_6e40();
  return 0x1038044a;
}



// ==== 1028:2380  FUN_1028_2380 ====

undefined4 __stdcall16far FUN_1028_2380(void)

{
  FUN_1028_6e40();
  return 0x1038045e;
}



// ==== 1028:23b8  FUN_1028_23b8 ====

undefined4 __stdcall16far FUN_1028_23b8(void)

{
  FUN_1028_6e40();
  return 0x10380472;
}



// ==== 1028:242a  FUN_1028_242a ====

void __stdcall16far FUN_1028_242a(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1028_0486((int)param_1,param_1._2_2_,param_2,param_3);
  uVar2 = *(undefined2 *)((int)param_1 + 10);
  uVar1 = FUN_1000_388c(param_2,param_3,0x1d52,0x1000);
  FUN_1000_3a4a(uVar1,uVar2);
  return;
}



// ==== 1028:2472  FUN_1028_2472 ====

undefined2 * __stdcall16far FUN_1028_2472(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  int iVar2;
  
  FUN_1028_6e40();
  FUN_1028_0414((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xb2da;
  ((undefined2 *)param_1)[1] = 0x1028;
  uVar1 = FUN_1018_3966(param_2,param_3);
  ((undefined2 *)param_1)[5] = uVar1;
  uVar1 = GETDC(0x1018,uVar1);
  iVar2 = FUN_1028_05aa((undefined2 *)param_1,param_1._2_2_,uVar1);
  if (iVar2 == 0) {
    FUN_1028_01ba();
  }
  return param_1;
}



// ==== 1028:24d8  FUN_1028_24d8 ====

void __stdcall16far FUN_1028_24d8(undefined2 *param_1)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined2 *)param_1;
  *param_1 = 0xb2da;
  puVar2[1] = 0x1028;
  if (puVar2[2] == 0) {
    FUN_1000_3dd2(0x2cf,0,0x1028);
  }
  uVar1 = FUN_1028_063e(puVar2,uVar3);
  RELEASEDC(0x1028,uVar1);
  FUN_1028_06c8(puVar2,uVar3);
  return;
}



// ==== 1028:2540  FUN_1028_2540 ====

undefined2 __stdcall16far FUN_1028_2540(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1028_0464((int)param_1,param_1._2_2_);
  iVar1 = ISWINDOW(0x1028,*(undefined2 *)((int)param_1 + 10));
  if (iVar1 == 0) {
    uVar2 = FUN_1000_3dd2(0x2d8,0,0x1028);
  }
  else {
    uVar2 = 0;
  }
  return uVar2;
}



// ==== 1028:2638  FUN_1028_2638 ====

void __stdcall16far FUN_1028_2638(undefined2 *param_1)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined2 *)param_1;
  *param_1 = 0xb356;
  puVar2[1] = 0x1028;
  if (puVar2[2] == 0) {
    FUN_1000_3dd2(0x2ea,0,0x1028);
  }
  uVar1 = FUN_1028_063e(puVar2,uVar3);
  RELEASEDC(0x1028,uVar1);
  FUN_1028_06c8(puVar2,uVar3);
  return;
}



// ==== 1028:26a0  FUN_1028_26a0 ====

undefined2 __stdcall16far FUN_1028_26a0(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1028_0464((int)param_1,param_1._2_2_);
  iVar1 = ISWINDOW(0x1028,*(undefined2 *)((int)param_1 + 10));
  if (iVar1 == 0) {
    uVar2 = FUN_1000_3dd2(0x2f2,0,0x1028);
  }
  else {
    uVar2 = 0;
  }
  return uVar2;
}



// ==== 1028:27a4  FUN_1028_27a4 ====

undefined2 * __stdcall16far FUN_1028_27a4(undefined2 *param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  
  FUN_1028_6e40();
  FUN_1028_0414((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xb3d2;
  ((undefined2 *)param_1)[1] = 0x1028;
  FUN_1008_0388(0x301,0,0x1028,(int)param_2,param_2._2_2_);
  uVar1 = *(undefined2 *)((int)param_2 + 0x14);
  ((undefined2 *)param_1)[5] = uVar1;
  uVar1 = BEGINPAINT(0x1008,(undefined2 *)param_1 + 6,param_1._2_2_,uVar1);
  iVar2 = FUN_1028_05aa((undefined2 *)param_1,param_1._2_2_,uVar1);
  if (iVar2 == 0) {
    FUN_1028_01ba();
  }
  return param_1;
}



// ==== 1028:2828  FUN_1028_2828 ====

void __stdcall16far FUN_1028_2828(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xb3d2;
  puVar1[1] = 0x1028;
  if (puVar1[2] == 0) {
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x309,0,0x1028);
  }
  ENDPAINT(uVar3,puVar1 + 6,uVar2);
  FUN_1028_063e(puVar1,uVar2);
  FUN_1028_06c8(puVar1,uVar2);
  return;
}



// ==== 1028:289c  FUN_1028_289c ====

void __stdcall16far FUN_1028_289c(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  int in_DX;
  
  FUN_1028_6e40();
  iVar1 = FUN_1000_3f32(6,param_1,param_2);
  if ((iVar1 != 0) || (in_DX != 0)) {
    FUN_1018_10a0(in_DX,in_DX);
  }
  return;
}



// ==== 1028:28ea  FUN_1028_28ea ====

void __cdecl16far FUN_1028_28ea(void)

{
  FUN_1008_06f4(0x1b16,0x486,0x1038);
  return;
}



// ==== 1028:2906  FUN_1028_2906 ====

undefined4 __stdcall16far FUN_1028_2906(void)

{
  FUN_1028_6e40();
  return 0x10380486;
}



// ==== 1028:2922  FUN_1028_2922 ====

void __stdcall16far FUN_1028_2922(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_04d6((int)param_1,param_1._2_2_,param_2,param_3);
  uVar2 = *(undefined2 *)((int)param_1 + 4);
  uVar1 = FUN_1000_388c(param_2,param_3,0x1da6,0x1000);
  FUN_1000_3a4a(uVar1,uVar2);
  return;
}



// ==== 1028:29ca  FUN_1028_29ca ====

void __cdecl16far FUN_1028_29ca(void)

{
  FUN_1008_6f68(0x1b18,1,4,0x486,0x1038);
  return;
}



// ==== 1028:29ea  FUN_1028_29ea ====

void __cdecl16far FUN_1028_29ea(void)

{
  FUN_1028_6e40();
  FUN_1008_730c(0x1b18);
  return;
}



// ==== 1028:2a06  FUN_1028_2a06 ====

undefined4 __stdcall16far FUN_1028_2a06(int param_1)

{
  undefined2 uVar1;
  long lVar2;
  int iVar3;
  
  FUN_1028_6e40();
  lVar2 = FUN_1008_700e(0x1b18,param_1);
  uVar1 = (undefined2)((ulong)lVar2 >> 0x10);
  iVar3 = (int)lVar2;
  if ((lVar2 != 0) && (*(int *)(iVar3 + 4) != param_1)) {
    iVar3 = 0x1028;
    FUN_1000_3dd2(0x334,0,0x1028);
  }
  return CONCAT22(uVar1,iVar3);
}



// ==== 1028:2a68  FUN_1028_2a68 ====

bool __stdcall16far FUN_1028_2a68(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) != 0) {
    FUN_1000_3dd2(0x33a,0,0x1028);
  }
  if (param_2 != 0) {
    *(int *)(iVar1 + 4) = param_2;
    FUN_1008_719e(0x1b18,iVar1,uVar2,param_2);
  }
  return param_2 != 0;
}



// ==== 1028:2aca  FUN_1028_2aca ====

int __stdcall16far FUN_1028_2aca(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar1 = *(int *)(iVar2 + 4);
  if (iVar1 != 0) {
    FUN_1008_7216(0x1b18,*(undefined2 *)(iVar2 + 4));
  }
  *(undefined2 *)(iVar2 + 4) = 0;
  return iVar1;
}



// ==== 1028:2b0e  FUN_1028_2b0e ====

undefined2 __stdcall16far FUN_1028_2b0e(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(int *)((int)param_1 + 4) == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_1028_2aca((int)param_1,uVar1);
    uVar1 = DELETEOBJECT(0x1028,uVar1);
  }
  return uVar1;
}



// ==== 1028:2b48  FUN_1028_2b48 ====

void __stdcall16far FUN_1028_2b48(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xa808;
  puVar1[1] = 0x1028;
  FUN_1028_2b0e(puVar1,uVar2);
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1028:2b82  FUN_1028_2b82 ====

void __cdecl16far FUN_1028_2b82(void)

{
  FUN_1008_06f4(0x1b4c,0x49a,0x1038);
  return;
}



// ==== 1028:2b9e  FUN_1028_2b9e ====

undefined4 __stdcall16far FUN_1028_2b9e(void)

{
  FUN_1028_6e40();
  return 0x1038049a;
}



// ==== 1028:2bd6  FUN_1028_2bd6 ====

undefined4 __stdcall16far FUN_1028_2bd6(void)

{
  FUN_1028_6e40();
  return 0x103804ae;
}



// ==== 1028:2c0e  FUN_1028_2c0e ====

undefined4 __stdcall16far FUN_1028_2c0e(void)

{
  FUN_1028_6e40();
  return 0x103804c2;
}



// ==== 1028:2c46  FUN_1028_2c46 ====

undefined4 __stdcall16far FUN_1028_2c46(void)

{
  FUN_1028_6e40();
  return 0x103804d6;
}



// ==== 1028:2c7e  FUN_1028_2c7e ====

undefined4 __stdcall16far FUN_1028_2c7e(void)

{
  FUN_1028_6e40();
  return 0x103804ea;
}



// ==== 1028:2cb6  FUN_1028_2cb6 ====

undefined4 __stdcall16far FUN_1028_2cb6(void)

{
  FUN_1028_6e40();
  return 0x103804fe;
}



// ==== 1028:2ed8  FUN_1028_2ed8 ====

undefined2 * __stdcall16far FUN_1028_2ed8(undefined2 *param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  
  FUN_1028_6e40();
  FUN_1018_10a0((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xa830;
  ((undefined2 *)param_1)[1] = 0x1028;
  FUN_1008_0388(0x395,0,0x1028,(int)param_2,param_2._2_2_);
  uVar1 = CREATEPATTERNBRUSH(0x1008,*(undefined2 *)((int)param_2 + 4));
  iVar2 = FUN_1028_2a68((undefined2 *)param_1,param_1._2_2_,uVar1);
  if (iVar2 == 0) {
    FUN_1028_01ba();
  }
  return param_1;
}



// ==== 1028:2f46  FUN_1028_2f46 ====

void __stdcall16far FUN_1028_2f46(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 unaff_SS;
  undefined4 uVar2;
  undefined2 uVar3;
  undefined2 local_c;
  undefined2 local_a;
  undefined2 local_8;
  
  FUN_1028_6e40();
  local_8 = param_3;
  local_a = param_2;
  local_c = param_1._2_2_;
  FUN_1028_2922((int)param_1);
  if (*(int *)((int)param_1 + 4) != 0) {
    if (DAT_1038_1bfa != 0) {
      local_8 = *(undefined2 *)((int)param_1 + 4);
      local_a = 0x1028;
      local_c = 0x2f8a;
      iVar1 = ISGDIOBJECT();
      if (iVar1 == 0) {
        local_c = 0x1000;
        FUN_1000_388c(param_2,param_3,0x1e0a);
        return;
      }
    }
    local_c = 8;
    iVar1 = FUN_1018_10de((int)param_1,param_1._2_2_,&local_c,unaff_SS);
    if (iVar1 == 0) {
      local_c = 0x1028;
      FUN_1000_3dd2(0x3ac,0);
    }
    uVar2 = FUN_1000_388c(param_2,param_3,0x1e1c,0x1000);
    FUN_1000_3a4a(uVar2);
    uVar2 = FUN_1000_388c(param_2,param_3,0x1e2c,0x1000);
    FUN_1000_3b24(uVar2);
    local_c = local_8;
    uVar3 = local_a;
    uVar2 = FUN_1000_388c(param_2,param_3,0x1e3c,0x1000);
    FUN_1000_3c0e(uVar2,uVar3);
  }
  return;
}



// ==== 1028:35e0  FUN_1028_35e0 ====

void __stdcall16far FUN_1028_35e0(undefined2 param_1)

{
  FUN_1028_6e40();
  LOCALFREE(0x1028,param_1,0x1038);
  return;
}



// ==== 1028:36a4  FUN_1028_36a4 ====

bool __stdcall16far
FUN_1028_36a4(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  undefined2 *puVar2;
  undefined1 local_8c [116];
  undefined2 uStack_18;
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined2 *puStack_12;
  undefined2 uStack_10;
  undefined2 *puStack_e;
  
  FUN_1028_6e40();
  puStack_e = (undefined2 *)0x1;
  uStack_10 = 0x1028;
  puVar2 = (undefined2 *)&DAT_1038_1010;
  puStack_12 = (undefined2 *)0x36c1;
  iVar1 = FUN_1010_7506();
  if (iVar1 == 0) {
    puStack_e = (undefined2 *)&DAT_1038_1010;
    puVar2 = (undefined2 *)0x1000;
    uStack_10 = 0x36dc;
    FUN_1000_3dd2();
  }
  puStack_e = (undefined2 *)local_8c;
  uStack_10 = 0x100;
  uStack_14 = 0x36f2;
  puStack_12 = puVar2;
  iVar1 = OPENFILE();
  if (iVar1 != -1) {
    puStack_e = (undefined2 *)param_4;
    uStack_10 = param_3;
    puStack_12 = (undefined2 *)0x1080;
    uStack_14 = 0x370f;
    Ordinal_6();
    puStack_12 = (undefined2 *)param_4;
    uStack_14 = param_3;
    uStack_16 = 0x1080;
    uStack_18 = 0x371a;
    ANSIUPPER();
  }
  else {
    puStack_e = (undefined2 *)0x1000;
    uStack_10 = 0x2c8a;
    puStack_12 = (undefined2 *)0x1080;
    uStack_14 = 0x3734;
    FUN_1010_8ecc();
    puStack_e = (undefined2 *)param_2;
    uStack_10 = param_1;
    puStack_12 = (undefined2 *)&DAT_1038_1010;
    uStack_14 = 0x3748;
    LSTRCPY();
    puStack_e = (undefined2 *)param_3;
    uStack_10 = 0x1080;
    puStack_12 = (undefined2 *)0x3753;
    ANSIUPPER();
  }
  return iVar1 != -1;
}



// ==== 1028:3760  FUN_1028_3760 ====

void __stdcall16far
FUN_1028_3760(int param_1,undefined2 param_2,undefined2 param_3,int param_4,undefined2 param_5)

{
  int iVar1;
  uint uVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  puVar3 = (undefined2 *)&DAT_1038_1010;
  iVar1 = FUN_1010_7506(1,param_1,param_4,param_5);
  if (iVar1 == 0) {
    puVar3 = (undefined2 *)0x1000;
    FUN_1000_3dd2(0x8f,0x8a,0x1028);
  }
  uVar4 = param_3;
  uVar2 = LSTRLEN(puVar3,param_2);
  if (param_1 - 1U < uVar2) {
    uVar2 = param_1 - 1;
    FUN_1010_8ecc(0x2cb2,0x1000,param_2,param_3,uVar2,uVar4);
  }
  FUN_1028_a164(param_4,param_5,param_2,param_3,uVar2);
  *(undefined1 *)(param_4 + uVar2) = 0;
  return;
}



// ==== 1028:3806  FUN_1028_3806 ====

bool __stdcall16far FUN_1028_3806(uint param_1,int param_2)

{
  uint uVar1;
  int iVar2;
  bool bVar3;
  undefined2 ****local_e;
  
  FUN_1028_6e40();
  if (param_2 == 0) {
    bVar3 = false;
  }
  else {
    local_e = (undefined2 ****)0x382c;
    uVar1 = GETWINDOWLONG();
    if ((uVar1 & 0xf) == param_1) {
      local_e = &local_e;
      GETCLASSNAME(0x1080,10);
      local_e = &local_e;
      iVar2 = LSTRCMPI(0x1080,0x96,0x1028);
      bVar3 = iVar2 == 0;
    }
    else {
      bVar3 = false;
    }
  }
  return bVar3;
}



// ==== 1028:387e  FUN_1028_387e ====

void __stdcall16far FUN_1028_387e(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  undefined1 local_44 [38];
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  undefined2 uStack_1a;
  undefined2 uStack_18;
  undefined1 *puStack_16;
  
  FUN_1028_6e40();
  uVar1 = LSTRLEN();
  if ((uVar1 < 0x41) && (uVar2 = GETWINDOWTEXT(), uVar2 == uVar1)) {
    puStack_16 = local_44;
    uStack_18 = param_2;
    uStack_1a = param_1;
    uStack_1c = 0x1080;
    uStack_1e = 0x38cf;
    iVar3 = LSTRCMP();
    if (iVar3 == 0) {
      return;
    }
  }
  puStack_16 = (undefined1 *)param_3;
  uStack_18 = param_2;
  uStack_1a = param_1;
  uStack_1c = 0x1080;
  uStack_1e = 0x38e5;
  SETWINDOWTEXT();
  return;
}



// ==== 1028:38ee  FUN_1028_38ee ====

void __stdcall16far FUN_1028_38ee(undefined2 param_1)

{
  undefined2 uVar1;
  long lVar2;
  undefined4 uVar3;
  
  FUN_1028_6e40();
  lVar2 = FUN_1008_39be(param_1);
  uVar1 = (undefined2)((ulong)lVar2 >> 0x10);
  if (lVar2 == 0) {
    GETPARENT(0x1008,param_1);
  }
  else {
    uVar3 = FUN_1018_39e4(uVar1,uVar1);
    FUN_1018_3966(uVar3);
  }
  return;
}



// ==== 1028:3942  FUN_1028_3942 ====

/* WARNING: Removing unreachable block (ram,0x102839d0) */

void __stdcall16far FUN_1028_3942(int param_1)

{
  int iVar1;
  int iVar2;
  uint extraout_DX;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  iVar1 = GETFOCUS(0x1028);
  if (((iVar1 != 0) && (iVar1 != param_1)) &&
     ((iVar2 = FUN_1028_3806(3,iVar1), iVar2 != 0 ||
      ((iVar1 = GETPARENT(0x1028,iVar1), iVar1 != param_1 &&
       (iVar1 = FUN_1028_3806(2,iVar1), iVar1 != 0)))))) {
    uVar3 = 0x1028;
    if (param_1 != 0) {
      uVar3 = 0x1080;
      iVar1 = param_1;
      GETWINDOWLONG(0x1028,0xfff0);
      if ((extraout_DX & 0x4000) != 0) {
        iVar1 = GETPARENT(0x1080,param_1,iVar1);
        uVar3 = 0x1080;
        iVar2 = GETDESKTOPWINDOW(0x1080);
        if (iVar1 == iVar2) {
          return;
        }
      }
    }
    SENDMESSAGE(uVar3,0,0,0,0x40f);
  }
  return;
}



// ==== 1028:3a12  FUN_1028_3a12 ====

undefined2 __cdecl16far FUN_1028_3a12(int param_1)

{
  int iVar1;
  uint uVar2;
  undefined2 uVar3;
  int in_DX;
  int iVar4;
  
  FUN_1028_6e40();
  FUN_1010_8ecc(0x2ce6,0x1000);
  iVar1 = FUN_1018_0018();
  if (((iVar1 == 0) && (in_DX == 0)) ||
     ((*(int *)(iVar1 + 0x96) == 0 && (*(int *)(iVar1 + 0x98) == 0)))) {
    FUN_1010_8ecc(0x2d96,0x1000);
    FUN_1010_732e();
    uVar3 = 0;
  }
  else {
    uVar2 = FUN_1028_a28a(*(undefined2 *)(iVar1 + 0x96),*(undefined2 *)(iVar1 + 0x98));
    if (param_1 + 4U < uVar2) {
      iVar1 = uVar2 - (param_1 + 4);
      FUN_1028_a2a6(*(undefined2 *)(iVar1 + 0x96),*(undefined2 *)(iVar1 + 0x98));
      uVar3 = FUN_1028_a28a(*(undefined2 *)(param_1 + 0x96),*(undefined2 *)(param_1 + 0x98));
      FUN_1010_8ecc(0x2d48,0x1000,uVar3);
    }
    else {
      iVar4 = 0x1000;
      FUN_1010_8ecc(0x2d14);
      iVar1 = *(int *)(iVar4 + 0x98);
      FUN_1028_7e20(*(undefined2 *)(iVar4 + 0x96));
      *(undefined2 *)(iVar1 + 0x96) = 0;
      *(undefined2 *)(iVar1 + 0x98) = 0;
    }
    uVar3 = 1;
  }
  return uVar3;
}



// ==== 1028:3b2e  FUN_1028_3b2e ====

void __cdecl16far FUN_1028_3b2e(void)

{
  FUN_1008_06f4(0x1c00,0x544,0x1038);
  return;
}



// ==== 1028:3b4a  FUN_1028_3b4a ====

undefined4 __stdcall16far FUN_1028_3b4a(void)

{
  FUN_1028_6e40();
  return 0x10380544;
}



// ==== 1028:3c3c  FUN_1028_3c3c ====

void __stdcall16far FUN_1028_3c3c(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  
  FUN_1028_6e40();
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined2 *)param_1;
  *param_1 = 0xb4bc;
  puVar4[1] = 0x1028;
  iVar3 = FUN_1018_75f4(puVar4,uVar5);
  if (iVar3 != 0) {
    FUN_1010_8ecc(0x2ea6,0x1000);
  }
  FUN_1028_3d88(puVar4,uVar5);
  iVar3 = FUN_1000_65d6(puVar4 + 0x14,uVar5);
  if (iVar3 == 0) {
    FUN_1000_3dd2(0x3a,0xa0,0x1028);
  }
  if ((puVar4[0x12] != 0) || (puVar4[0x13] != 0)) {
    puVar2 = *(undefined4 **)(puVar4 + 0x12);
    puVar1 = (undefined2 *)((int)*puVar2 + 0x3c);
    (*(code *)*puVar1)(0x1000,(undefined4 *)puVar2,(int)((ulong)puVar2 >> 0x10),puVar4,uVar5);
  }
  if ((puVar4[0x12] != 0) || (puVar4[0x13] != 0)) {
    FUN_1000_3dd2(0x3e,0xa0,0x1028);
  }
  FUN_1010_5aac(puVar4 + 0x14,uVar5);
  FUN_1008_2d28(puVar4 + 0xe,uVar5);
  FUN_1008_2d28(puVar4 + 10,uVar5);
  FUN_1008_8f96(puVar4,uVar5);
  return;
}



// ==== 1028:3d88  FUN_1028_3d88 ====

void __stdcall16far FUN_1028_3d88(int param_1,undefined2 param_2)

{
  int iVar1;
  undefined2 extraout_DX;
  int iVar2;
  
  FUN_1028_6e40();
  while (iVar1 = FUN_1000_65d6(param_1 + 0x28,param_2), iVar1 == 0) {
    FUN_1010_6010(param_1 + 0x28,param_2);
    FUN_1008_0388(0x4d,0xa0,0x1028,extraout_DX,extraout_DX);
    iVar2 = 0x1038;
    iVar1 = FUN_1008_0282(0x1038,extraout_DX,0x278,0x1038);
    if (iVar1 == 0) {
      iVar2 = 0x1028;
      FUN_1000_3dd2(0x4e,0xa0,0x1028);
    }
    *(undefined2 *)(iVar2 + 0x1c) = 0;
    *(undefined2 *)(iVar2 + 0x1e) = 0;
  }
  return;
}



// ==== 1028:3e22  FUN_1028_3e22 ====

void __stdcall16far
FUN_1028_3e22(int param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  FUN_1008_2f16(param_1 + 0x14,param_2,param_3,param_4);
  FUN_1028_3eca(param_1,param_2);
  return;
}



// ==== 1028:3e72  FUN_1028_3e72 ====

void __stdcall16far FUN_1028_3e72(undefined4 *param_1)

{
  undefined2 *puVar1;
  int iVar2;
  
  FUN_1028_6e40();
  iVar2 = FUN_1000_65d6((undefined4 *)param_1 + 10,param_1._2_2_);
  if ((iVar2 == 0) || (*(int *)((int)(undefined4 *)param_1 + 0x42) == 0)) {
    FUN_1028_3eca((undefined4 *)param_1,param_1._2_2_);
  }
  else {
    puVar1 = (undefined2 *)((int)*param_1 + 0x54);
    (*(code *)*puVar1)(0x1000,(undefined4 *)param_1,param_1._2_2_);
  }
  return;
}



// ==== 1028:3eca  FUN_1028_3eca ====

undefined2 __stdcall16far FUN_1028_3eca(undefined4 *param_1)

{
  undefined2 *puVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined2 extraout_DX;
  undefined4 *puVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined4 uVar9;
  long lVar10;
  int iVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined4 local_a;
  
  uVar8 = 0x1028;
  FUN_1028_6e40();
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined4 *)param_1;
  puVar1 = (undefined2 *)((int)*param_1 + 0x38);
  local_a._0_2_ = puVar6;
  local_a._2_2_ = uVar7;
  local_a = (*(code *)*puVar1)(0x1028);
  while (local_a != 0) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x3c);
    uVar9 = (*(code *)*puVar1)(uVar8,puVar6,uVar7,&local_a);
    uVar14 = (undefined2)uVar9;
    uVar12 = 0x1028;
    FUN_1008_0388(0x79,0xa0,0x1028,uVar9);
    uVar13 = 0x1008;
    uVar8 = 0x1018;
    iVar2 = FUN_1018_427e(uVar12,uVar14);
    if (iVar2 != 0) {
      uVar8 = 0x1008;
      lVar10 = FUN_1008_5a58(uVar13,uVar12);
      iVar2 = (int)lVar10;
      if (lVar10 != 0) {
        uVar8 = 0x1018;
        uVar14 = 0x3f59;
        uVar3 = FUN_1018_399c(lVar10);
        if ((uVar3 & 0x8000) != 0) {
          *(undefined2 *)(iVar2 + 0x1e) = 0xffff;
        }
      }
    }
  }
  iVar2 = 0;
  puVar1 = (undefined2 *)((int)*param_1 + 0x38);
  lVar10 = (*(code *)*puVar1)(uVar8,puVar6,uVar7);
  local_a = lVar10;
  while (local_a != 0) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x3c);
    (*(code *)*puVar1)(uVar8,puVar6,uVar7);
    FUN_1008_0388(0x88,0xa0,0x1028,extraout_DX,extraout_DX);
    uVar8 = 0x1018;
    iVar4 = FUN_1018_427e();
    if (iVar4 != 0) {
      uVar8 = 0x1008;
      lVar10 = FUN_1008_5a58();
      uVar14 = (undefined2)lVar10;
      if (lVar10 != 0) {
        iVar4 = 0x1008;
        uVar8 = 0x1018;
        uVar3 = FUN_1018_399c();
        if (((uVar3 & 0x8000) != 0) && (*(int *)(iVar4 + 0x1e) == -1)) {
          iVar5 = 0x1028;
          uVar8 = 0x1008;
          FUN_1008_0388(0x8f,0xa0,0x1028,iVar4,uVar14);
          iVar2 = iVar2 + 1;
          *(int *)(iVar5 + 0x1e) = iVar2;
        }
      }
    }
  }
  iVar4 = 1;
  puVar1 = (undefined2 *)((int)*param_1 + 0x38);
  lVar10 = (*(code *)*puVar1)(uVar8,puVar6,uVar7);
  local_a = lVar10;
  while (local_a != 0) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x3c);
    uVar9 = (*(code *)*puVar1)(uVar8,puVar6,uVar7,&local_a);
    FUN_1008_0388(0x9d,0xa0,0x1028,uVar9);
    uVar8 = 0x1018;
    iVar5 = FUN_1018_427e(uVar9);
    if (iVar5 != 0) {
      uVar8 = 0x1008;
      lVar10 = FUN_1008_5a58(uVar9);
      iVar5 = (int)((ulong)lVar10 >> 0x10);
      if (lVar10 != 0) {
        uVar8 = 0x1018;
        iVar11 = iVar5;
        uVar3 = FUN_1018_399c(iVar5,iVar5);
        if (((uVar3 & 0x8000) != 0) && (*(int *)(iVar5 + 0x1e) == iVar4)) {
          uVar8 = 0x1008;
          iVar5 = iVar11;
          FUN_1008_0388(0xa4,0xa0,0x1028,iVar11,iVar11);
          if (iVar2 == 1) {
            *(undefined2 *)(iVar11 + 0x1e) = 0;
          }
          puVar1 = (undefined2 *)((int)*(undefined4 *)CONCAT22(iVar5,(undefined4 *)0x1) + 0x8c);
          (*(code *)*puVar1)(0x1008,1,iVar5);
          iVar4 = iVar4 + 1;
        }
      }
    }
  }
  if (iVar4 == iVar2 + 1) {
    uVar7 = 0;
  }
  else {
    uVar7 = FUN_1000_3dd2(0xac,0xa0,0x1028);
  }
  return uVar7;
}



// ==== 1028:418c  FUN_1028_418c ====

undefined2 __stdcall16far FUN_1028_418c(undefined4 *param_1,undefined2 param_2,int param_3)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  long lVar6;
  undefined2 uVar7;
  int iVar8;
  int iVar9;
  int local_8;
  
  FUN_1028_6e40();
  local_8 = param_3;
  FUN_1008_0388(0xb3,0xa0,0x1028,param_2);
  iVar3 = (int)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)((int)*param_1 + 0x38);
  local_8 = iVar3;
  uVar4 = (*(code *)*puVar1)(0x1008);
  local_8 = (int)uVar4;
  do {
    if ((local_8 == 0) && ((int)((ulong)uVar4 >> 0x10) == 0)) {
      puVar1 = (undefined2 *)((int)*param_1 + 0x60);
      uVar2 = (*(code *)*puVar1)(0x1008,(undefined4 *)param_1,iVar3);
      return uVar2;
    }
    puVar1 = (undefined2 *)((int)*param_1 + 0x3c);
    uVar5 = (*(code *)*puVar1)(0x1008,(undefined4 *)param_1,iVar3,&local_8);
    uVar2 = (undefined2)uVar5;
    uVar7 = 0x1028;
    FUN_1008_0388(0xb9,0xa0,0x1028,uVar5);
    lVar6 = FUN_1008_5a58(uVar7,uVar2);
    iVar8 = (int)((ulong)lVar6 >> 0x10);
  } while ((lVar6 == 0) ||
          (iVar9 = iVar8, FUN_1008_0388(0xbf,0xa0,0x1028,iVar8,iVar8), *(int *)(iVar8 + 0x1e) < 1));
  return 1;
}



// ==== 1028:4260  FUN_1028_4260 ====

void __stdcall16far FUN_1028_4260(void)

{
  FUN_1028_6e40();
  return;
}



// ==== 1028:4276  FUN_1028_4276 ====

void __stdcall16far FUN_1028_4276(undefined4 *param_1,int param_2)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 extraout_DX;
  undefined2 uVar3;
  undefined4 uVar4;
  undefined1 local_104 [238];
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined4 *puStack_12;
  undefined4 *puStack_10;
  undefined4 *puStack_e;
  
  FUN_1028_6e40();
  puStack_e = (undefined4 *)param_1 + 7;
  puStack_10 = (undefined4 *)0x1028;
  puStack_12 = (undefined4 *)0x429b;
  FUN_1008_2f16();
  puStack_e = (undefined4 *)0x42ad;
  iVar2 = FUN_1000_40d4();
  if (iVar2 != 0) {
    puStack_e = (undefined4 *)0x1000;
    puStack_10 = (undefined4 *)0x42c9;
    FUN_1000_3dd2();
  }
  puStack_e = (undefined4 *)0x42db;
  FUN_1000_4100();
  puStack_e = (undefined4 *)local_104;
  puStack_10 = (undefined4 *)0x100;
  puStack_12 = (undefined4 *)0x1000;
  uStack_14 = 0x42f0;
  uVar4 = GETFILETITLE();
  uVar3 = (undefined2)((ulong)uVar4 >> 0x10);
  if ((int)uVar4 == 0) {
    puStack_e = (undefined4 *)0x1080;
    puStack_10 = (undefined4 *)0x4305;
    ANSIUPPER();
    puStack_e = (undefined4 *)local_104;
    puStack_10 = (undefined4 *)param_1._2_2_;
    puStack_12 = (undefined4 *)param_1;
    puVar1 = (undefined2 *)((int)*param_1 + 0x30);
    uStack_14 = 0x1080;
    uStack_16 = 0x4319;
    (*(code *)*puVar1)();
    uVar3 = extraout_DX;
  }
  if (param_2 != 0) {
    puStack_e = (undefined4 *)0x1080;
    puStack_10 = (undefined4 *)0x432d;
    puStack_10 = (undefined4 *)FUN_1018_0018();
    puVar1 = (undefined2 *)((int)*puStack_10 + 0x34);
    puStack_12 = (undefined4 *)0x1018;
    uStack_14 = 0x433a;
    puStack_e = (undefined4 *)uVar3;
    (*(code *)*puVar1)();
  }
  return;
}



// ==== 1028:491c  FUN_1028_491c ====

undefined2 __stdcall16far FUN_1028_491c(void)

{
  FUN_1028_6e40();
  return 0;
}



// ==== 1028:4aee  FUN_1028_4aee ====

undefined2 __stdcall16far FUN_1028_4aee(undefined4 *param_1)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 *puVar3;
  
  FUN_1028_6e40();
  puVar3 = (undefined2 *)0x1018;
  iVar2 = FUN_1018_75f4((undefined4 *)param_1,param_1._2_2_);
  if (iVar2 != 0) {
    puVar3 = (undefined2 *)&DAT_1038_1010;
    FUN_1010_8ecc(0x2fa8,0x1000);
  }
  puVar1 = (undefined2 *)((int)*param_1 + 0x44);
  (*(code *)*puVar1)(puVar3,(undefined4 *)param_1,param_1._2_2_);
  FUN_1008_2cb4((undefined4 *)param_1 + 7,param_1._2_2_);
  FUN_1018_7612((undefined4 *)param_1,param_1._2_2_,0);
  return 1;
}



// ==== 1028:4da0  FUN_1028_4da0 ====

undefined2 __stdcall16far FUN_1028_4da0(undefined4 **param_1)

{
  undefined2 *puVar1;
  int iVar2;
  undefined4 **ppuVar3;
  undefined2 local_5a;
  undefined2 local_3a;
  undefined4 **local_38;
  undefined2 local_36;
  undefined2 local_34;
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  undefined4 ***pppuStack_1a;
  undefined4 **local_16;
  
  FUN_1028_6e40();
  FUN_1008_1e4c();
  FUN_1000_3ff8();
  local_16 = (undefined4 **)0x1000;
  iVar2 = FUN_1008_20ba();
  ppuVar3 = (undefined4 **)param_1;
  if (iVar2 == 0) {
    puVar1 = (undefined2 *)((int)*(undefined4 *)param_1 + 0x58);
    pppuStack_1a = (undefined4 ***)0x4e0d;
    local_16 = ppuVar3;
    (*(code *)*puVar1)();
    local_3a = 0;
    pppuStack_1a = (undefined4 ***)((int)register0x00000010 + -0xe);
    uStack_1c = 0x1008;
    uStack_1e = 0x4e1e;
    FUN_1000_871e();
    pppuStack_1a = &local_16;
    uStack_1c = 0x1000;
    uStack_1e = 0x4e2a;
    FUN_1008_1f8a();
    local_5a = local_3a;
  }
  else {
    local_16 = (undefined4 **)&local_38;
    pppuStack_1a = (undefined4 ***)0x4e4c;
    FUN_1010_7824();
    local_34 = 0;
    local_38 = ppuVar3;
    local_36 = (int)((ulong)param_1 >> 0x10);
    FUN_1010_6e90();
    iVar2 = CATCH();
    if (iVar2 == 0) {
      FUN_1008_94d8();
      puVar1 = (undefined2 *)((int)*(undefined4 *)param_1 + 8);
      (*(code *)*puVar1)();
      local_16 = (undefined4 **)0x1008;
      FUN_1010_7bb6();
      local_16 = (undefined4 **)&DAT_1038_1010;
      FUN_1008_265e();
      local_16 = (undefined4 **)0x4f5a;
      FUN_1000_057a();
      local_16 = (undefined4 **)0x1000;
      FUN_1008_9502();
      pppuStack_1a = (undefined4 ***)0x4f72;
      local_16 = ppuVar3;
      FUN_1018_7612();
      local_3a = 1;
      local_16 = (undefined4 **)0x1018;
      FUN_1010_79fe();
      local_16 = (undefined4 **)&DAT_1038_1010;
      FUN_1000_871e();
      local_16 = (undefined4 **)0x1000;
      FUN_1008_1f8a();
      local_5a = local_3a;
    }
    else {
      FUN_1008_26f6();
      FUN_1008_9502();
      FUN_1010_6e90();
      iVar2 = CATCH();
      if (iVar2 == 0) {
        local_16 = (undefined4 **)0xf102;
        puVar1 = (undefined2 *)((int)*(undefined4 *)param_1 + 0x58);
        uStack_1c = 0x1080;
        uStack_1e = 0x4f10;
        pppuStack_1a = (undefined4 ***)ppuVar3;
        (*(code *)*puVar1)();
      }
      FUN_1000_057a();
      local_5a = 0;
      FUN_1000_057a();
      FUN_1010_79fe();
      FUN_1000_871e();
      FUN_1008_1f8a();
    }
  }
  return local_5a;
}



// ==== 1028:50c8  FUN_1028_50c8 ====

void __stdcall16far FUN_1028_50c8(void)

{
  FUN_1028_6e40();
  return;
}



// ==== 1028:50de  FUN_1028_50de ====

void __stdcall16far FUN_1028_50de(undefined4 *param_1,undefined4 param_2)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  long lVar3;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x247,0xa0,0x1028,(int)param_2,param_2._2_2_);
  if ((*(int *)((int)param_2 + 0x1c) != 0) || (*(int *)((int)param_2 + 0x1e) != 0)) {
    FUN_1000_3dd2(0x248,0xa0,0x1028);
  }
  lVar3 = FUN_1010_670e((undefined4 *)param_1 + 10,param_1._2_2_,0,0,(int)param_2,param_2._2_2_);
  if (lVar3 != 0) {
    FUN_1000_3dd2(0x249,0xa0,0x1028);
  }
  puVar2 = (undefined2 *)&DAT_1038_1010;
  FUN_1010_5d9e((undefined4 *)param_1 + 10,param_1._2_2_,(int)param_2,param_2._2_2_);
  if ((*(int *)((int)param_2 + 0x1c) != 0) || (*(int *)((int)param_2 + 0x1e) != 0)) {
    puVar2 = (undefined2 *)0x1000;
    FUN_1000_3dd2(0x24c,0xa0,0x1028);
  }
  *(undefined2 *)((int)param_2 + 0x1c) = (undefined4 *)param_1;
  *(undefined2 *)((int)param_2 + 0x1e) = param_1._2_2_;
  puVar1 = (undefined2 *)((int)*param_1 + 0x40);
  (*(code *)*puVar1)(puVar2,(undefined4 *)param_1,param_1._2_2_);
  return;
}



// ==== 1028:5278  FUN_1028_5278 ====

void __stdcall16far FUN_1028_5278(int param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1000_6746(param_1 + 0x28,param_2);
  return;
}



// ==== 1028:52a0  FUN_1028_52a0 ====

undefined4 __stdcall16far FUN_1028_52a0(int param_1,undefined2 param_2,int *param_3)

{
  int iVar1;
  undefined2 extraout_DX;
  int *piVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  piVar2 = (int *)param_3;
  if ((*param_3 == -1) && (piVar2[1] == -1)) {
    FUN_1000_3dd2(0x264,0xa0,0x1028);
  }
  if ((*param_3 == 0) && (piVar2[1] == 0)) {
    uVar4 = 0;
    uVar3 = 0;
  }
  else {
    FUN_1000_67fc(param_1 + 0x28,param_2,piVar2,uVar3);
    uVar4 = 0x1038;
    iVar1 = FUN_1008_0282(0x1038,extraout_DX,0x278,0x1038);
    if (iVar1 == 0) {
      uVar4 = 0x1028;
      FUN_1000_3dd2(0x269,0xa0,0x1028);
    }
    uVar3 = extraout_DX;
  }
  return CONCAT22(uVar3,uVar4);
}



// ==== 1028:566e  FUN_1028_566e ====

void __stdcall16far FUN_1028_566e(undefined4 *param_1)

{
  undefined2 *puVar1;
  undefined2 extraout_DX;
  undefined4 uVar2;
  int local_8;
  
  FUN_1028_6e40();
  local_8 = param_1._2_2_;
  FUN_1008_049a((undefined4 *)param_1);
  local_8 = param_1._2_2_;
  puVar1 = (undefined2 *)((int)*param_1 + 0x38);
  uVar2 = (*(code *)*puVar1)(0x1008,(undefined4 *)param_1);
  local_8 = (int)uVar2;
  while ((local_8 != 0 || ((int)((ulong)uVar2 >> 0x10) != 0))) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x3c);
    (*(code *)*puVar1)(0x1008,(undefined4 *)param_1,param_1._2_2_,&local_8);
    FUN_1008_0388(0x2ba,0xa0,0x1028,extraout_DX,extraout_DX);
  }
  return;
}



// ==== 1028:56f6  FUN_1028_56f6 ====

undefined4 __stdcall16far FUN_1028_56f6(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1028_3c3c(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1028:5756  FUN_1028_5756 ====

undefined4 __stdcall16far FUN_1028_5756(void)

{
  FUN_1028_6e40();
  return 0x1038055e;
}



// ==== 1028:58d6  FUN_1028_58d6 ====

void __stdcall16far
FUN_1028_58d6(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,int param_6,int param_7)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  iVar2 = (int)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_7 != 0) {
    FUN_1018_0068();
    uVar1 = LOADMENU(0x1018,param_7,0);
    *(undefined2 *)(iVar2 + 0x1c) = uVar1;
    uVar1 = LOADACCELERATORS(0x1080,param_7,0);
    *(undefined2 *)(iVar2 + 0x1e) = uVar1;
  }
  if (param_6 != 0) {
    FUN_1018_0068();
    uVar1 = LOADMENU(0x1018,param_6,0);
    *(undefined2 *)(iVar2 + 0x20) = uVar1;
    uVar1 = LOADACCELERATORS(0x1080,param_6,0);
    *(undefined2 *)(iVar2 + 0x22) = uVar1;
  }
  *(undefined2 *)(iVar2 + 0x34) = param_4;
  *(undefined2 *)(iVar2 + 0x36) = param_5;
  *(undefined2 *)(iVar2 + 0x38) = param_2;
  *(undefined2 *)(iVar2 + 0x3a) = param_3;
  *(int *)(iVar2 + 0x26) = param_6;
  return;
}



// ==== 1028:59ae  FUN_1028_59ae ====

void __stdcall16far FUN_1028_59ae(undefined4 param_1,int param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  if (param_2 == 0) {
    FUN_1000_3dd2(0x57,0xde,0x1028);
  }
  FUN_1018_0068();
  uVar1 = LOADMENU(0x1018,param_2,0);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  *(undefined2 *)((int)param_1 + 0x18) = uVar1;
  uVar1 = LOADACCELERATORS(0x1080,param_2,0);
  *(undefined2 *)((int)param_1 + 0x1a) = uVar1;
  return;
}



// ==== 1028:5a22  FUN_1028_5a22 ====

void __stdcall16far FUN_1028_5a22(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xb538;
  puVar1[1] = 0x1028;
  if (puVar1[0xc] != 0) {
    uVar3 = 0x1080;
    DESTROYMENU(0x1028,puVar1[0xc]);
  }
  if (puVar1[0xd] != 0) {
    FREERESOURCE(uVar3,puVar1[0xd]);
    uVar3 = 0x1080;
  }
  if (puVar1[0xe] != 0) {
    DESTROYMENU(uVar3,puVar1[0xe]);
    uVar3 = 0x1080;
  }
  if (puVar1[0xf] != 0) {
    FREERESOURCE(uVar3,puVar1[0xf]);
    uVar3 = 0x1080;
  }
  if (puVar1[0x10] != 0) {
    DESTROYMENU(uVar3,puVar1[0x10]);
    uVar3 = 0x1080;
  }
  if (puVar1[0x11] != 0) {
    FREERESOURCE(uVar3,puVar1[0x11]);
  }
  FUN_1008_2d28(puVar1 + 0x1e,uVar2);
  FUN_1008_8f96(puVar1,uVar2);
  return;
}



// ==== 1028:5b9e  FUN_1028_5b9e ====

undefined2 __stdcall16far FUN_1028_5b9e(int param_1,int param_2,undefined4 param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x87,0xde,0x1028,(int)param_3,param_3._2_2_);
  if ((*(int *)((int)param_3 + 0x24) == param_1) && (*(int *)((int)param_3 + 0x26) == param_2)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_1000_3dd2(0x88,0xde,0x1028);
  }
  *(undefined2 *)((int)param_3 + 0x24) = 0;
  *(undefined2 *)((int)param_3 + 0x26) = 0;
  return uVar1;
}



// ==== 1028:5c06  FUN_1028_5c06 ====

int __stdcall16far FUN_1028_5c06(undefined4 *param_1,undefined2 *param_2,int param_3,int param_4)

{
  undefined2 *puVar1;
  char cVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  int unaff_SS;
  long lVar6;
  undefined2 ******local_1e;
  int local_10;
  undefined2 local_e;
  
  iVar5 = 0x1028;
  FUN_1028_6e40();
  if ((param_3 == 0) && (param_4 == 0)) {
    local_e = (int *)0x1028;
    iVar5 = 0x1000;
    local_10 = 0x5c39;
    FUN_1000_3dd2();
  }
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = 0;
  ((undefined2 *)param_2)[1] = 0;
  puVar1 = (undefined2 *)((int)*param_1 + 0x30);
  local_e = (int *)0x5c53;
  lVar6 = (*(code *)*puVar1)();
  while (lVar6 != 0) {
    local_e = &local_10;
    puVar1 = (undefined2 *)((int)*param_1 + 0x34);
    local_10 = (int)((ulong)param_1 >> 0x10);
    local_e = (int *)(*(code *)*puVar1)();
    local_10 = iVar5;
    local_e = (int *)FUN_1018_75ae();
    local_10 = param_4;
    iVar5 = 0x1000;
    iVar3 = FUN_1000_431c();
    lVar6 = CONCAT22(local_e,local_10);
    if (iVar3 != 0) {
      *param_2 = 0x1018;
      ((undefined2 *)param_2)[1] = param_3;
      return 5;
    }
  }
  local_e = (int *)((int)register0x00000010 + -0xc);
  local_10 = iVar5;
  FUN_1008_2ba4();
  local_e = (int *)((int)register0x00000010 + -0xc);
  local_10 = 4;
  puVar1 = (undefined2 *)((int)*param_1 + 0x40);
  iVar5 = (*(code *)*puVar1)();
  if ((iVar5 != 0) && (iVar5 = FUN_1000_40d4(), iVar5 == 0)) {
    local_1e = (undefined2 ******)0x5d08;
    cVar2 = FUN_1000_41e8();
    if (cVar2 != '.') {
      local_1e = (undefined2 ******)0x5d25;
      FUN_1000_3dd2();
    }
    local_1e = &local_1e;
    FUN_1008_2dbc();
    local_1e = (undefined2 ******)0x5d40;
    FUN_1010_9cf8();
    FUN_1008_2d28();
    if (-1 < unaff_SS) {
      local_1e = (undefined2 ******)0x1008;
      FUN_1000_4100();
      local_1e = (undefined2 ******)0x1000;
      iVar5 = LSTRCMPI();
      if (iVar5 == 0) {
        local_1e = (undefined2 ******)0x5db9;
        FUN_1008_2d28();
        return unaff_SS;
      }
    }
  }
  FUN_1008_2d28();
  return 3;
}



// ==== 1028:5ddc  FUN_1028_5ddc ====

undefined4 __stdcall16far FUN_1028_5ddc(undefined4 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  long lVar8;
  
  FUN_1028_6e40();
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  puVar5 = (undefined4 *)param_1;
  if ((*(int *)(puVar5 + 10) == 0) && (*(int *)((int)puVar5 + 0x2a) == 0)) {
    FUN_1010_8ecc(0x309e,0x1000);
    FUN_1000_3dd2(0xb7,0xde,0x1028);
    uVar2 = 0;
    uVar4 = 0;
  }
  else {
    lVar8 = FUN_1008_0550(*(undefined2 *)(puVar5 + 10),*(undefined2 *)((int)puVar5 + 0x2a));
    uVar4 = (undefined2)((ulong)lVar8 >> 0x10);
    if (lVar8 == 0) {
      puVar1 = (undefined2 *)puVar5[10];
      FUN_1010_8ecc(0x30d8,0x1000,*puVar1,((undefined2 *)puVar1)[1]);
      uVar2 = 0;
      uVar4 = 0;
    }
    else {
      uVar7 = 0x1008;
      iVar3 = FUN_1008_0282(0x1038,uVar4,0x544,0x1038);
      if (iVar3 == 0) {
        uVar7 = 0x1000;
        FUN_1000_3dd2(0xc1,0xde,0x1028);
      }
      puVar1 = (undefined2 *)((int)*param_1 + 0x38);
      uVar2 = uVar4;
      (*(code *)*puVar1)(uVar7,puVar5,uVar6,uVar4);
    }
  }
  return CONCAT22(uVar4,uVar2);
}



// ==== 1028:6080  FUN_1028_6080 ====

undefined4 __stdcall16far FUN_1028_6080(undefined4 param_1,int param_2,undefined2 param_3)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined4 *puVar5;
  undefined4 uVar6;
  undefined4 local_18;
  undefined4 *local_14;
  
  FUN_1028_6e40();
  FUN_1000_81de();
  local_14 = (undefined4 *)param_3;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 == 0) {
    local_18._0_2_ = (undefined4 *)0x0;
    local_18._2_2_ = 0;
  }
  else {
    local_18._0_2_ = (undefined4 *)*(undefined2 *)((int)param_1 + 0x38);
    local_18._2_2_ = *(undefined2 *)((int)param_1 + 0x3a);
  }
  if ((*(int *)((int)param_1 + 0x34) == 0) && (*(int *)((int)param_1 + 0x36) == 0)) {
    FUN_1010_8ecc();
    uVar3 = 0;
    uVar4 = 0;
  }
  else {
    if (*(int *)((int)param_1 + 0x26) == 0) {
      FUN_1000_3dd2();
    }
    puVar5 = (undefined4 *)FUN_1008_0550();
    if (puVar5 == (undefined4 *)0x0) {
      FUN_1010_8ecc();
      uVar3 = 0;
      uVar4 = 0;
    }
    else {
      local_14 = &local_18;
      puVar1 = (undefined2 *)((int)*puVar5 + 0x6c);
      uVar6 = 0x1008619f;
      local_18 = puVar5;
      iVar2 = (*(code *)*puVar1)();
      if (iVar2 == 0) {
        FUN_1010_8ecc(0x326e,0x1000);
        uVar3 = 0;
        uVar4 = 0;
      }
      else {
        uVar3 = (undefined2)uVar6;
        uVar4 = (undefined2)((ulong)uVar6 >> 0x10);
      }
    }
  }
  return CONCAT22(uVar4,uVar3);
}



// ==== 1028:6386  FUN_1028_6386 ====

undefined2 __stdcall16far FUN_1028_6386(undefined4 *param_1)

{
  undefined2 *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 *puVar5;
  int local_8;
  
  FUN_1028_6e40();
  iVar3 = (int)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)((int)*param_1 + 0x30);
  local_8 = iVar3;
  uVar4 = (*(code *)*puVar1)(0x1028);
  local_8 = (int)uVar4;
  while ((local_8 != 0 || ((int)((ulong)uVar4 >> 0x10) != 0))) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x34);
    puVar5 = (undefined4 *)(*(code *)*puVar1)(0x1028,(undefined4 *)param_1,iVar3,&local_8);
    puVar1 = (undefined2 *)((int)*puVar5 + 0x60);
    iVar2 = (*(code *)*puVar1)(0x1028,puVar5);
    if (iVar2 == 0) {
      return 0;
    }
  }
  return 1;
}



// ==== 1028:6470  FUN_1028_6470 ====

void __stdcall16far FUN_1028_6470(undefined4 *param_1)

{
  undefined2 *puVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined4 uVar5;
  undefined4 *puVar6;
  int local_8;
  
  uVar4 = 0x1028;
  FUN_1028_6e40();
  iVar3 = (int)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)((int)*param_1 + 0x30);
  local_8 = iVar3;
  uVar5 = (*(code *)*puVar1)(0x1028);
  local_8 = (int)uVar5;
  while ((local_8 != 0 || ((int)((ulong)uVar5 >> 0x10) != 0))) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x34);
    puVar6 = (undefined4 *)(*(code *)*puVar1)(uVar4,(undefined4 *)param_1,iVar3,&local_8);
    FUN_1008_0388(0x16a,0xde,0x1028,puVar6);
    uVar4 = 0x1008;
    iVar2 = FUN_1008_0282(puVar6,0x544,0x1038);
    if (iVar2 == 0) {
      uVar4 = 0x1000;
      FUN_1000_3dd2(0x16b,0xde,0x1028);
    }
    puVar1 = (undefined2 *)((int)*puVar6 + 0x70);
    (*(code *)*puVar1)(uVar4,puVar6);
  }
  return;
}



// ==== 1028:6514  FUN_1028_6514 ====

void __stdcall16far FUN_1028_6514(undefined4 *param_1,undefined2 param_2,int param_3)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 extraout_DX;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int local_8;
  
  FUN_1028_6e40();
  local_8 = param_3;
  FUN_1010_d232((undefined4 *)param_1,param_1._2_2_,param_2);
  local_8 = *(int *)((undefined4 *)param_1 + 9);
  uVar3 = FUN_1000_388c(param_2,param_3,0x32a4,0x1000);
  FUN_1000_3a4a(uVar3);
  local_8 = 0x1000;
  uVar3 = FUN_1000_388c(param_2,param_3,0x32b6);
  local_8 = (int)((ulong)uVar3 >> 0x10);
  FUN_1008_2e2a((undefined4 *)param_1 + 0xf,param_1._2_2_,(int)uVar3);
  if ((*(int *)((undefined4 *)param_1 + 10) == 0) &&
     (*(int *)((int)(undefined4 *)param_1 + 0x2a) == 0)) {
    local_8 = 0x1000;
    FUN_1000_388c(param_2,param_3,0x32da);
  }
  else {
    puVar1 = (undefined2 *)((undefined4 *)param_1)[10];
    local_8 = ((undefined2 *)puVar1)[1];
    uVar5 = *puVar1;
    uVar3 = FUN_1000_388c(param_2,param_3,0x32ca,0x1000);
    FUN_1000_388c(uVar3,uVar5);
  }
  local_8 = param_3;
  iVar2 = FUN_1000_574e(param_2);
  if (0 < iVar2) {
    local_8 = 0x1000;
    FUN_1000_388c(param_2,param_3,0x32ee);
    local_8 = param_1._2_2_;
    puVar1 = (undefined2 *)((int)*param_1 + 0x30);
    uVar3 = (*(code *)*puVar1)(0x1000,(undefined4 *)param_1);
    local_8 = (int)uVar3;
    while ((local_8 != 0 || ((int)((ulong)uVar3 >> 0x10) != 0))) {
      puVar1 = (undefined2 *)((int)*param_1 + 0x34);
      (*(code *)*puVar1)(0x1000,(undefined4 *)param_1,param_1._2_2_,&local_8);
      uVar5 = extraout_DX;
      uVar6 = extraout_DX;
      uVar4 = FUN_1000_388c(param_2,param_3,0x3302,0x1000);
      FUN_1000_3b6a(uVar4,uVar5,uVar6);
    }
    FUN_1000_388c(param_2,param_3,0x330e,0x1000);
  }
  return;
}



// ==== 1028:66ec  FUN_1028_66ec ====

undefined4 __stdcall16far FUN_1028_66ec(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1028_5a22(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1028:67a2  FUN_1028_67a2 ====

undefined4 * __stdcall16far FUN_1028_67a2(int param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 *puVar1;
  int iVar2;
  undefined2 extraout_DX;
  undefined2 uVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  undefined2 *puVar6;
  undefined4 uVar7;
  undefined4 *puVar8;
  undefined4 local_126;
  undefined4 local_11a;
  undefined4 local_116;
  long local_112;
  int local_10e;
  undefined4 local_10c;
  undefined2 uStack_20;
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  undefined4 *puStack_1a;
  undefined1 auStack_18 [4];
  undefined2 *puStack_14;
  undefined4 *puStack_12;
  undefined4 *puStack_10;
  undefined4 *puStack_e;
  
  FUN_1028_6e40();
  puStack_e = (undefined4 *)0x67c1;
  local_112 = FUN_1000_6746();
  local_10e = 0;
  local_10c = (undefined4 *)0x0;
  local_116 = (undefined4 *)0x0;
  puStack_e = (undefined4 *)param_3;
  puStack_10 = (undefined4 *)0x1000;
  uVar3 = 0x1028;
  puStack_12 = (undefined4 *)0x67fa;
  FUN_1028_36a4();
  do {
    if (local_112 == 0) break;
    puStack_e = (undefined4 *)(param_1 + 0x76);
    puStack_12 = (undefined4 *)0x6817;
    puStack_10 = (undefined4 *)uVar3;
    puVar6 = (undefined2 *)FUN_1000_678a();
    puStack_e = (undefined4 *)*puVar6;
    local_11a = (undefined4 *)CONCAT22(((undefined2 *)puVar6)[1],puStack_e);
    puStack_10 = (undefined4 *)0x1000;
    uVar3 = 0x1008;
    puStack_12 = (undefined4 *)0x683e;
    iVar2 = FUN_1008_0282();
    if (iVar2 == 0) {
      puStack_e = (undefined4 *)0x1008;
      uVar3 = 0x1000;
      puStack_10 = (undefined4 *)0x6859;
      FUN_1000_3dd2();
    }
    if (((undefined4 *)local_116 != (undefined4 *)0x0) || (local_116._2_2_ != 0)) {
      puStack_10 = (undefined4 *)0x6880;
      puStack_e = (undefined4 *)uVar3;
      FUN_1000_3dd2();
      uVar3 = 0x1000;
    }
    puStack_e = &local_116;
    puStack_10 = (undefined4 *)((ulong)local_11a >> 0x10);
    puStack_12 = (undefined4 *)local_11a;
    puVar6 = (undefined2 *)((int)*local_11a + 0x44);
    auStack_18._2_2_ = 0x689d;
    puStack_14 = (undefined2 *)uVar3;
    iVar2 = (*(code *)*puVar6)();
    if (local_10e < iVar2) {
      local_10c = local_11a;
      local_10e = iVar2;
    }
  } while (iVar2 != 5);
  if (((undefined4 *)local_116 == (undefined4 *)0x0) && (local_116._2_2_ == 0)) {
    if (((undefined4 *)local_10c == (undefined4 *)0x0) && (local_10c._2_2_ == 0)) {
      puStack_e = (undefined4 *)0x6a43;
      FUN_1010_8ecc();
      local_116._0_2_ = (undefined4 *)0x0;
    }
    else {
      puStack_e = (undefined4 *)local_10c._2_2_;
      puStack_10 = (undefined4 *)local_10c;
      puVar6 = (undefined2 *)((int)*local_10c + 0x5c);
      puStack_14 = (undefined2 *)0x6a66;
      puStack_12 = (undefined4 *)uVar3;
      local_116._0_2_ = (undefined4 *)(*(code *)*puVar6)();
    }
  }
  else {
    puVar6 = (undefined2 *)((int)*local_116 + 0x38);
    puStack_e = (undefined4 *)0x6908;
    local_11a = (undefined4 *)(*(code *)*puVar6)();
    if (local_11a == (undefined4 *)0x0) {
      puStack_e = (undefined4 *)0x35ac;
      puStack_12 = (undefined4 *)0x6a16;
      puStack_10 = (undefined4 *)uVar3;
      FUN_1010_8ecc();
    }
    else {
      puStack_e = &local_11a;
      puStack_10 = (undefined4 *)((ulong)local_116 >> 0x10);
      puStack_12 = (undefined4 *)local_116;
      puVar6 = (undefined2 *)((int)*local_116 + 0x3c);
      auStack_18._2_2_ = 0x6939;
      puStack_14 = (undefined2 *)uVar3;
      uVar7 = (*(code *)*puVar6)();
      auStack_18._0_2_ = 0x1028;
      puStack_1a = (undefined4 *)0xfa;
      uStack_1c = 0x54;
      uStack_20 = 0x6956;
      uStack_1e = uVar3;
      unique0x10000225 = uVar7;
      FUN_1008_0388();
      auStack_18._0_2_ = 0x1008;
      puVar4 = (undefined2 *)0x1008;
      puStack_1a = (undefined4 *)0x6963;
      unique0x10000229 = uVar7;
      puVar8 = (undefined4 *)FUN_1008_5a58();
      uVar3 = (undefined2)((ulong)puVar8 >> 0x10);
      if (puVar8 == (undefined4 *)0x0) {
        puStack_14 = (undefined2 *)0x1000;
        auStack_18._2_2_ = 0x3576;
        auStack_18._0_2_ = (undefined4 *)0x1008;
        puVar4 = (undefined2 *)&DAT_1038_1010;
        puStack_1a = (undefined4 *)0x699c;
        FUN_1010_8ecc();
      }
      else {
        puStack_14 = (undefined2 *)0xffff;
        puVar6 = (undefined2 *)((int)*puVar8 + 0x7c);
        puStack_1a = (undefined4 *)0x1008;
        uStack_1c = 0x698e;
        auStack_18 = (undefined1  [4])puVar8;
        (*(code *)*puVar6)();
        uVar3 = extraout_DX;
      }
      auStack_18._2_2_ = 0x69a4;
      puStack_14 = puVar4;
      iVar2 = FUN_1018_0018();
      puVar1 = (undefined4 *)*(undefined2 *)(iVar2 + 0x1e);
      uVar3 = *(undefined2 *)(iVar2 + 0x20);
      local_126 = (undefined4 *)CONCAT22(uVar3,puVar1);
      if (puVar8 != local_126) {
        puStack_14 = (undefined2 *)0x1038;
        auStack_18._2_2_ = 0x264;
        uStack_1c = 0x1018;
        uVar5 = 0x1008;
        uStack_1e = 0x69de;
        puStack_1a = puVar1;
        auStack_18._0_2_ = uVar3;
        iVar2 = FUN_1008_0282();
        if (iVar2 == 0) {
          puStack_14 = (undefined2 *)0x1028;
          auStack_18._2_2_ = 0xfa;
          auStack_18._0_2_ = 0x5d;
          puStack_1a = (undefined4 *)0x1008;
          uVar5 = 0x1000;
          uStack_1c = 0x69f9;
          FUN_1000_3dd2();
        }
        puStack_14 = (undefined2 *)0xffff;
        puVar6 = (undefined2 *)((int)*local_126 + 0x7c);
        uStack_1c = 0x6a08;
        puStack_1a = (undefined4 *)uVar5;
        auStack_18._0_2_ = puVar1;
        auStack_18._2_2_ = uVar3;
        (*(code *)*puVar6)();
      }
    }
  }
  return (undefined4 *)local_116;
}



// ==== 1028:6b4e  entry ====

/* WARNING: Removing unreachable block (ram,0x10286b9a) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void entry(void)

{
  code *pcVar1;
  undefined2 uVar2;
  int iVar3;
  uint in_CX;
  undefined2 in_BX;
  undefined2 unaff_SI;
  undefined2 unaff_DI;
  undefined2 unaff_ES;
  undefined2 unaff_CS;
  bool bVar4;
  undefined4 uVar5;
  undefined2 uVar6;
  
  do {
    uVar5 = INITTASK(unaff_CS,0);
    iVar3 = (int)uVar5;
    if ((iVar3 != 0) &&
       (bVar4 = in_CX < 0xff00, in_CX = in_CX + 0x100, DAT_1038_05ee = unaff_ES, bVar4)) {
      DAT_1038_05b8 = in_CX;
      DAT_1038_05ba = unaff_SI;
      DAT_1038_05bc = unaff_DI;
      DAT_1038_05be = in_BX;
      DAT_1038_05c0 = unaff_ES;
      DAT_1038_05c2 = (int)((ulong)uVar5 >> 0x10);
      LOCKSEGMENT(0x1080,0xffff);
      uVar6 = 0x6b8a;
      uVar2 = GETVERSION(0x1080);
      DAT_1038_05f0 = CONCAT11((char)uVar2,(char)((uint)uVar2 >> 8));
      pcVar1 = (code *)swi(0x21);
      DAT_1038_05f4 = (*pcVar1)();
      _DAT_1038_05f2 = CONCAT11((char)DAT_1038_05f4,(char)((uint)DAT_1038_05f4 >> 8));
      DAT_1038_05f7 = 0;
      WAITEVENT(0x1028,0,uVar6);
      iVar3 = INITAPP(0x1080,DAT_1038_05bc);
      if (iVar3 != 0) {
        FUN_1028_6c38();
        FUN_1028_6e7a(0x1028);
        FUN_1028_7024();
        FUN_1028_a27e();
        uVar2 = FUN_1028_6c0c(DAT_1038_0628,DAT_1038_062a,DAT_1038_062c,DAT_1038_062e,DAT_1038_0630)
        ;
        FUN_1028_6d1b(0x1028,uVar2);
        FUN_1028_70e8();
        return;
      }
      iVar3 = 0;
    }
    unaff_CS = 0x1028;
    FUN_1028_6d29(0x1080,CONCAT11((char)((uint)iVar3 >> 8),0xff));
  } while( true );
}



// ==== 1028:6c0c  FUN_1028_6c0c ====

void __cdecl16far FUN_1028_6c0c(void)

{
  FUN_1008_7458(DAT_1038_05c2,DAT_1038_05be,DAT_1038_05c0,DAT_1038_05ba,DAT_1038_05bc);
  return;
}



// ==== 1028:6c38  FUN_1028_6c38 ====

/* WARNING: Removing unreachable block (ram,0x10286c4e) */
/* WARNING: Removing unreachable block (ram,0x10286c70) */

void __cdecl16far FUN_1028_6c38(void)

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
  uVar6 = 0x1028;
  pcVar5 = (code *)swi(0x21);
  DAT_1038_05da._0_2_ = in_BX;
  DAT_1038_05da._2_2_ = unaff_ES;
  (*pcVar5)();
  uVar6 = FUN_1028_722a(uVar6);
  if (*(int *)&DAT_1038_0960 != 0) {
    bVar10 = false;
    (*(code *)*(undefined2 *)&DAT_1038_095e)(0x1028);
    if (bVar10) {
      FUN_1028_6e1a();
      return;
    }
    (*(code *)*(undefined2 *)&DAT_1038_095e)(0x1028);
  }
  iVar4 = *(int *)((char *)s_READIZZY_DOC_1038_0029 + 3);
  if (iVar4 != 0) {
    pbVar9 = (byte *)0x0;
    do {
      if (*pbVar9 == 0) break;
      iVar7 = 0xd;
      pbVar8 = (byte *)s__C_FILE_INFO__1038_05cc;
      bVar10 = false;
      do {
        if (iVar7 == 0) break;
        iVar7 = iVar7 + -1;
        pbVar3 = pbVar9;
        pbVar9 = pbVar9 + 1;
        pbVar1 = pbVar8;
        pbVar8 = pbVar8 + 1;
        bVar10 = *pbVar1 == *pbVar3;
      } while (bVar10);
      if (bVar10) {
        pbVar8 = (byte *)0x600;
        goto LAB_1028_6ce3;
      }
      iVar7 = 0x7fff;
      bVar10 = true;
      do {
        if (iVar7 == 0) break;
        iVar7 = iVar7 + -1;
        pbVar1 = pbVar9;
        pbVar9 = pbVar9 + 1;
        bVar10 = *pbVar1 == 0;
      } while (!bVar10);
    } while (bVar10);
  }
LAB_1028_6cf7:
  FUN_1028_6de2();
  FUN_1028_6de2();
  FUN_1028_6de2();
  return;
LAB_1028_6ce3:
  pbVar1 = pbVar9;
  pbVar2 = pbVar9 + 1;
  if (*pbVar1 < 0x41) goto LAB_1028_6cf7;
  pbVar9 = pbVar9 + 2;
  if (*pbVar2 < 0x41) goto LAB_1028_6cf7;
  pbVar3 = pbVar8;
  pbVar8 = pbVar8 + 1;
  *pbVar3 = *pbVar2 + 0xbf | (*pbVar1 + 0xbf) * '\x10';
  goto LAB_1028_6ce3;
}



// ==== 1028:6d1b  FUN_1028_6d1b ====

void FUN_1028_6d1b(void)

{
  FUN_1028_6d58();
  return;
}



// ==== 1028:6d29  FUN_1028_6d29 ====

void FUN_1028_6d29(void)

{
  FUN_1028_6d58();
  return;
}



// ==== 1028:6d58  FUN_1028_6d58 ====

/* WARNING: Removing unreachable block (ram,0x10286da5) */

void __cdecl16far FUN_1028_6d58(void)

{
  code *pcVar1;
  undefined2 in_CX;
  int unaff_BP;
  undefined2 unaff_SS;
  char cVar2;
  
  DAT_1038_0639 = (undefined1)((uint)in_CX >> 8);
  if ((char)in_CX == '\0') {
    FUN_1028_6de2();
    FUN_1028_6de2();
    FUN_1028_a27e(*(undefined2 *)(unaff_BP + 6));
  }
  cVar2 = (char)((uint)in_CX >> 8);
  FUN_1028_6de2();
  FUN_1028_6de2();
  FUN_1028_6db9();
  if (cVar2 == '\0') {
    pcVar1 = (code *)swi(0x21);
    (*pcVar1)();
  }
  return;
}



// ==== 1028:6db9  FUN_1028_6db9 ====

/* WARNING: Removing unreachable block (ram,0x10286dd7) */

void __cdecl16near FUN_1028_6db9(void)

{
  code *pcVar1;
  
  if (DAT_1038_0960 != 0) {
    (*DAT_1038_095e)();
  }
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  return;
}



// ==== 1028:6de2  FUN_1028_6de2 ====

void __cdecl16near FUN_1028_6de2(void)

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



// ==== 1028:6df6  FUN_1028_6df6 ====

void __cdecl16far FUN_1028_6df6(void)

{
  FUN_1028_7161(0xfc);
  FUN_1028_7161(0xff);
  return;
}



// ==== 1028:6e1a  FUN_1028_6e1a ====

void FUN_1028_6e1a(void)

{
  FUN_1028_70e8();
  return;
}



// ==== 1028:6e40  FUN_1028_6e40 ====

/* WARNING (jumptable): Unable to track spacebase fully for stack */
/* WARNING: Unable to track spacebase fully for stack */

void __cdecl16far FUN_1028_6e40(undefined1 param_1)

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
    uVar3 = FUN_1028_722a();
    if (*(int *)0x63e == -1) {
      FUN_1028_70e8();
      return;
    }
                    /* WARNING: Could not recover jumptable at 0x10286e70. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*(code *)(ulong)*(uint *)0x63e)();
    return;
  }
  if (uVar2 < *(uint *)0xc) {
    *(uint *)0xc = uVar2;
  }
  *(undefined2 *)(uVar2 - 2) = in_stack_00000002;
  *(undefined2 *)(uVar2 - 4) = in_stack_00000000;
  return;
}



// ==== 1028:6e7a  FUN_1028_6e7a ====

/* WARNING (jumptable): Unable to track spacebase fully for stack */
/* WARNING: Unable to track spacebase fully for stack */
/* WARNING: Restarted to delay deadcode elimination for space: ram */

void FUN_1028_6e7a(int param_1,undefined1 param_2,undefined1 param_3)

{
  char *pcVar1;
  char cVar2;
  int iVar3;
  undefined2 uVar4;
  uint uVar5;
  uint uVar6;
  undefined2 *puVar7;
  char *pcVar8;
  char *pcVar9;
  int iVar10;
  char *pcVar11;
  undefined2 uVar12;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined2 in_stack_00000000;
  int aiStack_4 [2];
  
  DAT_1038_0644 = param_1;
  param_1 = 0x6e8b;
  DAT_1038_0642 = in_stack_00000000;
  DAT_1038_0632 = FUN_1028_719e();
  param_1 = (int)((ulong)DAT_1038_0632 >> 0x10);
  uVar4 = (undefined2)DAT_1038_0632;
  aiStack_4[1] = DAT_1038_05bc;
  aiStack_4[0] = param_1;
  iVar3 = GETMODULEFILENAME(unaff_CS,0x104,uVar4);
  *(undefined1 *)(aiStack_4[1] + iVar3) = 0;
  iVar3 = 1;
  DAT_1038_0628 = 1;
  pcVar8 = (char *)((int)(undefined2 *)&DAT_1038_0080 + 1);
LAB_1028_6eba:
  do {
    do {
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 1;
      cVar2 = *pcVar1;
    } while (cVar2 == ' ');
  } while (cVar2 == '\t');
  if ((cVar2 != '\r') && (cVar2 != '\0')) {
    DAT_1038_0628 = DAT_1038_0628 + 1;
    do {
      pcVar8 = pcVar8 + -1;
LAB_1028_6ecd:
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 1;
      cVar2 = *pcVar1;
      if ((cVar2 == ' ') || (cVar2 == '\t')) goto LAB_1028_6eba;
      if ((cVar2 == '\r') || (cVar2 == '\0')) break;
      if (cVar2 == '\"') {
LAB_1028_6f06:
        do {
          while( true ) {
            while( true ) {
              pcVar1 = pcVar8;
              pcVar8 = pcVar8 + 1;
              cVar2 = *pcVar1;
              if ((cVar2 == '\r') || (cVar2 == '\0')) goto LAB_1028_6f36;
              if (cVar2 == '\"') goto LAB_1028_6ecd;
              if (cVar2 == '\\') break;
              iVar3 = iVar3 + 1;
            }
            uVar5 = 0;
            do {
              pcVar11 = pcVar8;
              uVar5 = uVar5 + 1;
              pcVar8 = pcVar11 + 1;
            } while (*pcVar11 == '\\');
            if (*pcVar11 == '\"') break;
            iVar3 = iVar3 + uVar5;
            pcVar8 = pcVar11;
          }
          iVar3 = iVar3 + (uVar5 >> 1) + (uint)((uVar5 & 1) != 0);
        } while ((uVar5 & 1) != 0);
        goto LAB_1028_6ecd;
      }
      if (cVar2 != '\\') {
        iVar3 = iVar3 + 1;
        goto LAB_1028_6ecd;
      }
      uVar5 = 0;
      do {
        uVar5 = uVar5 + 1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
      } while (*pcVar1 == '\\');
      if (*pcVar1 == '\"') {
        iVar3 = iVar3 + (uVar5 >> 1) + (uint)((uVar5 & 1) != 0);
        if ((uVar5 & 1) == 0) goto LAB_1028_6f06;
        goto LAB_1028_6ecd;
      }
      iVar3 = iVar3 + uVar5;
    } while( true );
  }
LAB_1028_6f36:
  iVar10 = (DAT_1038_0628 + 1) * 4;
  iVar3 = -(iVar3 + DAT_1038_0628 + iVar10 + 1U & 0xfffe);
  DAT_1038_062a = (undefined1 *)((int)&param_1 + iVar3);
  pcVar11 = (char *)((int)&param_1 + iVar10 + iVar3);
  DAT_1038_062c = unaff_SS;
  *(undefined2 *)((int)register0x00000010 + iVar3) = unaff_SS;
  uVar4 = DAT_1038_0632._2_2_;
  uVar12 = *(undefined2 *)((int)register0x00000010 + iVar3);
  *(undefined2 *)((int)&param_1 + iVar3) = (undefined2)DAT_1038_0632;
  *(undefined2 *)(&param_2 + iVar3) = uVar4;
  puVar7 = (undefined2 *)(&param_3 + iVar3);
  *(int *)((int)register0x00000010 + iVar3) = (int)&param_1 + iVar3;
  *(undefined2 *)((int)aiStack_4 + iVar3 + 2) = 0x1080;
  *(undefined2 *)((int)aiStack_4 + iVar3) = 0x6f6d;
  uVar4 = FUN_1028_722a();
  uVar4 = *(undefined2 *)&DAT_1038_05ee;
  pcVar8 = (char *)((int)(undefined2 *)&DAT_1038_0080 + 1);
LAB_1028_6f7c:
  do {
    do {
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 1;
      cVar2 = *pcVar1;
    } while (cVar2 == ' ');
  } while (cVar2 == '\t');
  if ((cVar2 == '\r') || (cVar2 == '\0')) {
LAB_1028_700f:
    *(undefined2 *)((int)register0x00000010 + iVar3) = 0x1080;
    *(undefined2 *)((int)aiStack_4 + iVar3 + 2) = 0x7013;
    uVar4 = FUN_1028_722a();
    *puVar7 = 0;
    puVar7[1] = 0;
                    /* WARNING: Could not recover jumptable at 0x10287020. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*(code *)(ulong)*(uint *)&DAT_1038_0642)();
    return;
  }
  *puVar7 = pcVar11;
  puVar7[1] = unaff_SS;
  puVar7 = puVar7 + 2;
  do {
    pcVar8 = pcVar8 + -1;
LAB_1028_6f9d:
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 1;
    cVar2 = *pcVar1;
    if ((cVar2 == ' ') || (cVar2 == '\t')) {
      pcVar1 = pcVar11;
      pcVar11 = pcVar11 + 1;
      *pcVar1 = '\0';
      goto LAB_1028_6f7c;
    }
    if ((cVar2 == '\r') || (cVar2 == '\0')) {
LAB_1028_700c:
      *pcVar11 = '\0';
      goto LAB_1028_700f;
    }
    if (cVar2 == '\"') {
LAB_1028_6fd9:
      while( true ) {
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
        cVar2 = *pcVar1;
        if ((cVar2 == '\r') || (cVar2 == '\0')) goto LAB_1028_700c;
        if (cVar2 == '\"') break;
        if (cVar2 == '\\') {
          uVar5 = 0;
          do {
            pcVar9 = pcVar8;
            uVar5 = uVar5 + 1;
            pcVar8 = pcVar9 + 1;
          } while (*pcVar9 == '\\');
          if (*pcVar9 == '\"') {
            for (uVar6 = uVar5 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
              pcVar1 = pcVar11;
              pcVar11 = pcVar11 + 1;
              *pcVar1 = '\\';
            }
            if ((uVar5 & 1) == 0) break;
            pcVar1 = pcVar11;
            pcVar11 = pcVar11 + 1;
            *pcVar1 = '\"';
          }
          else {
            for (; uVar5 != 0; uVar5 = uVar5 - 1) {
              pcVar1 = pcVar11;
              pcVar11 = pcVar11 + 1;
              *pcVar1 = '\\';
            }
            pcVar8 = pcVar9;
          }
        }
        else {
          pcVar1 = pcVar11;
          pcVar11 = pcVar11 + 1;
          *pcVar1 = cVar2;
        }
      }
      goto LAB_1028_6f9d;
    }
    if (cVar2 != '\\') {
      pcVar1 = pcVar11;
      pcVar11 = pcVar11 + 1;
      *pcVar1 = cVar2;
      goto LAB_1028_6f9d;
    }
    uVar5 = 0;
    do {
      uVar5 = uVar5 + 1;
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 1;
    } while (*pcVar1 == '\\');
    if (*pcVar1 == '\"') {
      for (uVar6 = uVar5 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
        pcVar1 = pcVar11;
        pcVar11 = pcVar11 + 1;
        *pcVar1 = '\\';
      }
      if ((uVar5 & 1) == 0) goto LAB_1028_6fd9;
      pcVar1 = pcVar11;
      pcVar11 = pcVar11 + 1;
      *pcVar1 = '\"';
      goto LAB_1028_6f9d;
    }
    for (; uVar5 != 0; uVar5 = uVar5 - 1) {
      pcVar1 = pcVar11;
      pcVar11 = pcVar11 + 1;
      *pcVar1 = '\\';
    }
  } while( true );
}



// ==== 1028:7024  FUN_1028_7024 ====

void __cdecl16far FUN_1028_7024(void)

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
  pcVar16 = (char *)FUN_1028_719e();
  uVar7 = (undefined2)((ulong)pcVar16 >> 0x10);
  pcVar12 = (char *)pcVar16;
  puVar17 = (undefined2 *)FUN_1028_719e();
  uVar8 = (undefined2)((ulong)puVar17 >> 0x10);
  DAT_1038_062e = (undefined2 *)puVar17;
  piVar10 = (int *)0x0;
  do {
    DAT_1038_0630 = (undefined2)((ulong)puVar17 >> 0x10);
    puVar4 = (undefined2 *)puVar17;
    if (iVar9 == 0) {
      *puVar4 = 0;
      puVar4[1] = 0;
      return;
    }
    bVar14 = *piVar10 == s__C_FILE_INFO__1038_05cc._0_2_;
    if (bVar14) {
      piVar13 = (int *)s__C_FILE_INFO__1038_05cc;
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
      if (!bVar14) goto LAB_1028_70b5;
    }
    else {
LAB_1028_70b5:
      *puVar4 = pcVar12;
      puVar4[1] = uVar7;
      puVar17 = (undefined2 *)CONCAT22(DAT_1038_0630,puVar4 + 2);
    }
    do {
      DAT_1038_0630 = (undefined2)((ulong)puVar17 >> 0x10);
      piVar1 = piVar10;
      piVar10 = (int *)((int)piVar10 + 1);
      iVar5 = *piVar1;
      pcVar16 = pcVar12;
      pcVar12 = pcVar12 + 1;
      *pcVar16 = (char)iVar5;
      puVar17 = (undefined2 *)CONCAT22(DAT_1038_0630,(undefined2 *)puVar17);
    } while ((char)iVar5 != '\0');
    iVar9 = iVar9 + -1;
  } while( true );
}



// ==== 1028:70e8  FUN_1028_70e8 ====

int * FUN_1028_70e8(void)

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
  FUN_1028_6df6();
  FUN_1028_7161(in_AX);
  pcVar3 = (char *)FUN_1028_712a(uVar8);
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
  FATALAPPEXIT(unaff_CS,pcVar3,0x1038);
  FATALEXIT(0x1080,0xff,uVar8);
  piVar5 = (int *)&DAT_1038_0b60;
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



// ==== 1028:712a  FUN_1028_712a ====

int * __stdcall16far FUN_1028_712a(int param_1)

{
  int *piVar1;
  int iVar2;
  int *piVar3;
  int *piVar4;
  
  piVar3 = (int *)&DAT_1038_0b60;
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



// ==== 1028:7161  FUN_1028_7161 ====

void __stdcall16far FUN_1028_7161(undefined2 param_1)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  undefined2 unaff_ES;
  
  if (DAT_1038_08ac != 0) {
    pcVar2 = (char *)FUN_1028_712a(param_1);
    if (pcVar2 != (char *)0x0) {
      iVar3 = -1;
      do {
        if (iVar3 == 0) break;
        iVar3 = iVar3 + -1;
        pcVar1 = pcVar2;
        pcVar2 = pcVar2 + 1;
      } while (*pcVar1 != '\0');
      FUN_1028_a283();
    }
  }
  return;
}



// ==== 1028:719e  FUN_1028_719e ====

void __cdecl16near FUN_1028_719e(void)

{
  undefined2 uVar1;
  int iVar2;
  int in_DX;
  
  uVar1 = DAT_1038_06d8;
  LOCK();
  DAT_1038_06d8 = 0x1000;
  UNLOCK();
  iVar2 = FUN_1028_7e41();
  DAT_1038_06d8 = uVar1;
  if (in_DX == 0 && iVar2 == 0) {
    FUN_1028_70e8();
    return;
  }
  return;
}



// ==== 1028:71cc  FUN_1028_71cc ====

undefined2 __cdecl16far FUN_1028_71cc(void)

{
  bool in_CF;
  
  if (in_CF) {
    FUN_1028_7203();
    return 0xffff;
  }
  return 0;
}



// ==== 1028:71d9  FUN_1028_71d9 ====

undefined1 __cdecl16far FUN_1028_71d9(void)

{
  undefined1 in_AL;
  bool in_CF;
  
  if (in_CF) {
    FUN_1028_7203();
    return in_AL;
  }
  return 0;
}



// ==== 1028:71eb  FUN_1028_71eb ====

void __cdecl16far FUN_1028_71eb(void)

{
  bool in_CF;
  
  if (in_CF) {
    FUN_1028_7203();
  }
  return;
}



// ==== 1028:7203  FUN_1028_7203 ====

void __cdecl16near FUN_1028_7203(void)

{
  char cVar1;
  uint in_AX;
  
  DAT_1038_05f8._0_1_ = (byte)in_AX;
  cVar1 = (char)(in_AX >> 8);
  if (cVar1 != '\0') goto LAB_1028_7220;
  if ((byte)DAT_1038_05f8 < 0x22) {
    if ((byte)DAT_1038_05f8 < 0x20) {
      if (0x13 < (byte)DAT_1038_05f8) goto LAB_1028_721a;
    }
    else {
      in_AX = 5;
    }
  }
  else {
LAB_1028_721a:
    in_AX = 0x13;
  }
  cVar1 = *(char *)(ulong)((in_AX & 0xff) + 0x646);
LAB_1028_7220:
  DAT_1038_05e8 = (int)cVar1;
  return;
}



// ==== 1028:722a  FUN_1028_722a ====

undefined2 __cdecl16far FUN_1028_722a(void)

{
  undefined2 unaff_SS;
  
  if (___EXPORTEDSTUB == (code)0xb8) {
    return ___EXPORTEDSTUB;
  }
  return unaff_SS;
}



// ==== 1028:723a  ___EXPORTEDSTUB ====

undefined2 __cdecl16far ___EXPORTEDSTUB(void)

{
  return 0;
}



// ==== 1028:724e  FUN_1028_724e ====

undefined2 __cdecl16far FUN_1028_724e(int param_1)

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
  local_4 = 0x1038;
  uVar3 = 0xffff;
  if ((*(byte *)(param_1 + 10) & 0x40) != 0) {
    *(undefined1 *)(param_1 + 10) = 0;
    return 0xffff;
  }
  if ((*(byte *)(param_1 + 10) & 0x83) == 0) goto LAB_1028_7340;
  uVar3 = FUN_1028_7540(param_1,0x1038);
  local_6 = *(int *)(param_1 + 0xf4);
  FUN_1028_7460(param_1,0x1038);
  if (DAT_1038_05fa < (int)(uint)*(byte *)(param_1 + 0xb)) {
    iVar2 = FUN_1028_a283();
    if (iVar2 < 0) goto LAB_1028_72b8;
LAB_1028_72d0:
    bVar1 = false;
  }
  else {
    iVar2 = FUN_1028_7b46();
    if (-1 < iVar2) goto LAB_1028_72d0;
LAB_1028_72b8:
    bVar1 = true;
  }
  if (!bVar1) {
    if (local_6 == 0) goto LAB_1028_7340;
    FUN_1028_81f8(&local_10);
    local_14 = local_e;
    if (local_10 == '\\') {
      local_14 = &uStack_f;
    }
    else {
      FUN_1028_81a4(&local_10);
    }
    FUN_1028_830e(0x1028,local_6,local_14,unaff_SS,10);
    iVar2 = FUN_1028_9e34(0x1028,&local_10);
    if (iVar2 == 0) goto LAB_1028_7340;
  }
  uVar3 = 0xffff;
LAB_1028_7340:
  *(undefined1 *)(param_1 + 10) = 0;
  return uVar3;
}



// ==== 1028:7350  FUN_1028_7350 ====

void __cdecl16far FUN_1028_7350(void)

{
  FUN_1028_75c0();
  if (DAT_1038_0639 != '\0') {
    FUN_1028_8408();
  }
  return;
}



// ==== 1028:7366  FUN_1028_7366 ====

uint __cdecl16far FUN_1028_7366(byte param_1,int *param_2)

{
  byte bVar1;
  byte bVar2;
  int iVar3;
  int iVar4;
  
  bVar2 = *(byte *)(param_2 + 5);
  if (((bVar2 & 0x82) != 0) && ((bVar2 & 0x40) == 0)) {
    param_2[2] = 0;
    if ((bVar2 & 1) != 0) {
      if ((bVar2 & 0x10) == 0) goto LAB_1028_73e7;
      *param_2 = param_2[3];
      bVar2 = bVar2 & 0xfe;
    }
    *(byte *)(param_2 + 5) = bVar2 & 0xef | 2;
    bVar1 = *(byte *)((int)param_2 + 0xb);
    if (((bVar2 & 8) == 0) &&
       (((bVar2 & 4) != 0 ||
        (((*(byte *)(param_2 + 0x78) & 1) == 0 &&
         (((DAT_1038_08ac != 0 &&
           (((param_2 == (int *)0x97a || (param_2 == (int *)0x986)) &&
            ((*(byte *)(bVar1 + 0x600) & 0x40) != 0)))) ||
          (FUN_1028_7498(param_2,0x1038), (*(byte *)(param_2 + 5) & 8) == 0)))))))) {
      iVar3 = FUN_1028_7c52();
      iVar4 = 1;
    }
    else {
      iVar4 = *param_2 - param_2[3];
      *param_2 = param_2[3] + 1;
      param_2[2] = param_2[0x79] + -1;
      if (iVar4 == 0) {
        iVar3 = 0;
        if ((*(byte *)(bVar1 + 0x600) & 0x20) != 0) {
          FUN_1028_7b7e();
          iVar3 = 0;
          iVar4 = 0;
        }
      }
      else {
        iVar3 = FUN_1028_7c52();
      }
      **(byte **)(param_2 + 3) = param_1;
    }
    if (iVar3 == iVar4) {
      return (uint)param_1;
    }
  }
LAB_1028_73e7:
  *(byte *)(param_2 + 5) = *(byte *)(param_2 + 5) | 0x20;
  return 0xffff;
}



// ==== 1028:7460  FUN_1028_7460 ====

void __cdecl16near FUN_1028_7460(undefined2 *param_1)

{
  if (((*(byte *)(param_1 + 5) & 0x83) != 0) && ((*(byte *)(param_1 + 5) & 8) != 0)) {
    FUN_1028_7e20(param_1[3],param_1[4]);
    *(byte *)(param_1 + 5) = *(byte *)(param_1 + 5) & 0xf7;
    param_1[3] = 0;
    param_1[4] = 0;
    *param_1 = 0;
    param_1[1] = 0;
    param_1[2] = 0;
  }
  return;
}



// ==== 1028:7498  FUN_1028_7498 ====

void __cdecl16near FUN_1028_7498(int *param_1)

{
  int iVar1;
  int in_DX;
  
  iVar1 = FUN_1028_7e41(0x200);
  if (in_DX == 0) {
    *(byte *)(param_1 + 5) = *(byte *)(param_1 + 5) | 4;
    param_1[0x79] = 1;
    in_DX = 0x1038;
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



// ==== 1028:74e4  FUN_1028_74e4 ====

int __cdecl16far FUN_1028_74e4(undefined4 param_1)

{
  int iVar1;
  
  if (param_1._2_2_ == 0 && (int)param_1 == 0) {
    iVar1 = FUN_1028_75d4(0);
  }
  else {
    iVar1 = FUN_1028_7540((int)param_1,param_1._2_2_);
    if (iVar1 == 0) {
      iVar1 = 0;
      if ((*(byte *)((int)param_1 + 0xf0) & 0x40) != 0) {
        iVar1 = FUN_1028_8522(*(undefined1 *)((int)param_1 + 0xb));
        iVar1 = -(uint)(iVar1 != 0);
      }
    }
    else {
      iVar1 = -1;
    }
  }
  return iVar1;
}



// ==== 1028:7540  FUN_1028_7540 ====

undefined2 __cdecl16near FUN_1028_7540(int *param_1)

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
      iVar3 = FUN_1028_7c52();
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



// ==== 1028:75c0  FUN_1028_75c0 ====

void __cdecl16far FUN_1028_75c0(void)

{
  int unaff_BP;
  
  FUN_1028_75d4(1,0x1038,unaff_BP + 1);
  return;
}



// ==== 1028:75d4  FUN_1028_75d4 ====

int FUN_1028_75d4(int param_1)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  int local_4;
  
  iVar3 = 0;
  local_4 = 0;
  for (uVar2 = 0x96e; uVar2 <= DAT_1038_0660; uVar2 = uVar2 + 0xc) {
    if ((param_1 == 1) && ((*(byte *)(uVar2 + 10) & 0x83) != 0)) {
      iVar1 = FUN_1028_74e4(uVar2,0x1038);
      if (iVar1 != -1) {
        iVar3 = iVar3 + 1;
      }
    }
    else if (((param_1 == 0) && ((*(byte *)(uVar2 + 10) & 2) != 0)) &&
            (iVar1 = FUN_1028_74e4(uVar2,0x1038), iVar1 == -1)) {
      local_4 = -1;
    }
  }
  if (param_1 == 1) {
    local_4 = iVar3;
  }
  return local_4;
}



// ==== 1028:7650  FUN_1028_7650 ====

/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

char * __stdcall16far FUN_1028_7650(undefined4 *param_1,byte *param_2,char *param_3)

{
  byte bVar1;
  long lVar2;
  char cVar3;
  byte bVar4;
  int iVar5;
  char *pcVar6;
  uint uVar7;
  char *pcVar8;
  int in_DX;
  int extraout_DX;
  int extraout_DX_00;
  int extraout_DX_01;
  int extraout_DX_02;
  undefined4 *puVar9;
  undefined2 unaff_SI;
  byte *pbVar10;
  byte *pbVar11;
  char *unaff_DI;
  int iVar12;
  undefined2 uVar13;
  uint unaff_SS;
  bool bVar14;
  undefined2 *puVar15;
  char *pcVar16;
  undefined4 uVar17;
  ulong uVar18;
  long lVar19;
  long lVar20;
  char local_218;
  char acStack_217 [3];
  undefined1 local_214;
  undefined2 uStack_2c;
  undefined2 uStack_2a;
  undefined2 uStack_26;
  undefined2 uStack_24;
  undefined2 uStack_20;
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  undefined2 local_1a;
  undefined1 *puStack_18;
  int in_stack_0000ffec;
  uint in_stack_0000fff0;
  char *in_stack_0000fff2;
  undefined2 uVar21;
  undefined1 uVar22;
  undefined3 uVar23;
  undefined2 uVar26;
  undefined3 uVar25;
  char *pcVar24;
  undefined1 auStack_2 [2];
  
  FUN_1028_6e40();
  uVar21 = 0;
  uVar7 = 0;
  pcVar16 = (char *)CONCAT22(unaff_SI,unaff_DI);
LAB_1028_766b:
  do {
    pcVar6 = unaff_DI;
    iVar12 = (int)((ulong)param_2 >> 0x10);
    pbVar10 = (byte *)param_2;
    pbVar11 = pbVar10 + 1;
    bVar1 = *param_2;
    param_2 = (byte *)CONCAT22(iVar12,pbVar11);
    pcVar8 = (char *)pcVar16;
    uVar23 = CONCAT12(bVar1,pcVar8);
    pcVar24 = (char *)CONCAT13((char)((ulong)pcVar16 >> 0x18),uVar23);
    if (bVar1 == 0) {
      pcVar6 = (char *)FUN_1028_7b3b();
      return pcVar6;
    }
    if ((byte)(bVar1 - 0x20) < 0x59) {
      bVar4 = *(byte *)(ulong)((byte)(bVar1 - 0x20) + 0x662) & 0xf;
    }
    else {
      bVar4 = 0;
    }
    bVar4 = *(byte *)(ulong)((byte)(bVar4 * '\b' + (char)(uVar7 >> 8)) + 0x662) >> 4;
    uVar7 = (uint)bVar4 << 8;
    uVar22 = SUB41(pcVar16,0);
    uVar26 = (undefined2)((ulong)pcVar24 >> 0x10);
    puVar9 = (undefined4 *)param_1;
    uVar13 = (undefined2)((ulong)param_1 >> 0x10);
    uVar25 = (undefined3)((ulong)pcVar24 >> 8);
    unaff_DI = pcVar6;
    switch(bVar4) {
    case 0:
      uVar7 = 0x76b8;
      FUN_1028_7aee();
      in_DX = extraout_DX;
      pcVar16 = pcVar24;
      goto LAB_1028_766b;
    case 1:
      in_stack_0000ffec = 0;
      in_stack_0000fff2 = (char *)0x0;
      in_stack_0000fff0 = 0xffff;
      pcVar16 = (char *)CONCAT22(uVar26,(char *)0x20);
      goto LAB_1028_766b;
    case 2:
      if (bVar1 == 0x2d) {
        pcVar16 = (char *)(CONCAT31(uVar25,uVar22) | 4);
      }
      else if (bVar1 == 0x2b) {
        pcVar16 = (char *)(CONCAT31(uVar25,uVar22) | 1);
      }
      else if (bVar1 == 0x20) {
        pcVar16 = (char *)(CONCAT31(uVar25,uVar22) | 2);
      }
      else if (bVar1 == 0x23) {
        pcVar16 = (char *)(CONCAT31(uVar25,uVar22) | 0x80);
      }
      else {
        pcVar16 = (char *)(CONCAT31(uVar25,uVar22) | 8);
      }
      goto LAB_1028_766b;
    case 3:
      if (bVar1 == 0x2a) {
        uVar7 = 0x770f;
        pcVar16 = (char *)FUN_1028_7a6b();
        if ((int)(char *)pcVar16 < 0) {
          pcVar16 = (char *)CONCAT22((int)((ulong)pcVar16 >> 0x10),(char *)-(int)(char *)pcVar16);
          pcVar24 = (char *)(CONCAT31(uVar25,uVar22) | 4);
        }
      }
      else {
        pcVar16 = (char *)CONCAT22((int)(ZEXT24(in_stack_0000fff2) * 10 >> 0x10),
                                   (char *)((int)(ZEXT24(in_stack_0000fff2) * 10) +
                                           (uint)(byte)(bVar1 - 0x30)));
      }
      in_DX = (int)((ulong)pcVar16 >> 0x10);
      in_stack_0000fff2 = (char *)pcVar16;
      pcVar16 = pcVar24;
      goto LAB_1028_766b;
    case 4:
      in_stack_0000fff0 = 0;
      pcVar16 = pcVar24;
      goto LAB_1028_766b;
    case 5:
      if (bVar1 == 0x2a) {
        uVar7 = 0x7743;
        uVar17 = FUN_1028_7a6b();
        if ((int)uVar17 < 0) {
          uVar17 = CONCAT22((int)((ulong)uVar17 >> 0x10),0xffff);
        }
      }
      else {
        uVar17 = CONCAT22((int)((ulong)in_stack_0000fff0 * 10 >> 0x10),
                          (int)((ulong)in_stack_0000fff0 * 10) + (uint)(byte)(bVar1 - 0x30));
      }
      in_DX = (int)((ulong)uVar17 >> 0x10);
      in_stack_0000fff0 = (uint)uVar17;
      pcVar16 = pcVar24;
      goto LAB_1028_766b;
    case 6:
      if (bVar1 == 0x6c) {
        pcVar16 = (char *)(CONCAT31(uVar25,uVar22) | 0x10);
      }
      else if (bVar1 == 0x46) {
        pcVar16 = (char *)(CONCAT31(uVar25,uVar22) | 0x20);
      }
      else if (bVar1 == 0x4e) {
        pcVar16 = (char *)((ulong)CONCAT22(uVar26,pcVar8) | 0x1000);
      }
      else if (bVar1 == 0x4c) {
        pcVar16 = (char *)((ulong)CONCAT22(uVar26,pcVar8) | 0x400);
      }
      else {
        pcVar16 = (char *)((ulong)CONCAT22(uVar26,pcVar8) | 0x800);
      }
      goto LAB_1028_766b;
    case 8:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 9:
      pcVar6[-0x17ba] = pcVar6[-0x17ba] + '\x04';
      iVar5 = FUN_1000_40d4();
      if (iVar5 == 0) {
        cVar3 = FUN_1000_41e8();
        if (cVar3 != '.') {
          FUN_1000_3dd2();
        }
        FUN_1010_9776();
      }
      FUN_1008_2d28();
      puStack_18 = (undefined1 *)0x0;
      local_1a = (undefined4 *)0x1008;
      uStack_1c = 0x461b;
      uStack_1c = FUN_1018_0018();
      uStack_1e = 0x1018;
      uStack_20 = 0x4622;
      local_1a = (undefined4 *)unaff_SS;
      iVar5 = FUN_1020_bf3e();
      if (iVar5 == 0) {
        pcVar6 = (char *)0x0;
        FUN_1008_2d28();
      }
      else {
        FUN_1008_94d8();
        FUN_1000_4100();
        puVar15 = (undefined2 *)((int)*param_1 + 0x50);
        iVar5 = (*(code *)*puVar15)();
        if (iVar5 == 0) {
          if ((iVar12 == 0) && ((char *)param_3 == (char *)0x0)) {
            FUN_1010_6e90();
            puStack_18 = (undefined1 *)0x4698;
            iVar12 = CATCH();
            if (iVar12 == 0) {
              puStack_18 = (undefined1 *)0x1080;
              local_1a = (undefined4 *)0x46ac;
              FUN_1000_4100();
              puStack_18 = (undefined1 *)0x1000;
              local_1a = (undefined4 *)0x46b6;
              FUN_1008_29e8();
            }
            else {
              uStack_2c = uStack_26;
              uStack_2a = uStack_24;
              puStack_18 = (undefined1 *)0x1080;
              local_1a = (undefined4 *)0x46d0;
              FUN_1010_8ecc();
            }
            puStack_18 = (undefined1 *)0x46dc;
            FUN_1000_057a();
          }
          puStack_18 = (undefined1 *)0x46e7;
          FUN_1008_9502();
          pcVar6 = (char *)0x0;
          puStack_18 = (undefined1 *)0x46f8;
          FUN_1008_2d28();
        }
        else {
          if (pbVar11 != (byte *)0x0) {
            puStack_18 = (undefined1 *)0x4713;
            FUN_1000_4100();
            puVar15 = (undefined2 *)((int)*param_1 + 0x34);
            uStack_1c = 0x1000;
            uStack_1e = 0x4726;
            local_1a = puVar9;
            puStack_18 = (undefined1 *)uVar13;
            (*(code *)*puVar15)();
            puStack_18 = auStack_2 + -10;
            local_1a = (undefined4 *)0x1000;
            uStack_1c = 0x473f;
            iVar12 = FUN_1000_42da();
            if (iVar12 == 0) {
              puStack_18 = (undefined1 *)0x1000;
              local_1a = (undefined4 *)0x475b;
              FUN_1000_3dd2();
            }
          }
          puStack_18 = (undefined1 *)0x4766;
          FUN_1008_9502();
          pcVar6 = (char *)0x1;
          puStack_18 = (undefined1 *)0x4777;
          FUN_1008_2d28();
        }
      }
      return pcVar6;
    case 10:
      pcVar6 = (char *)FUN_1028_834c();
      if ((in_DX != 0 || pcVar6 != (char *)0x0) && (*(char *)CONCAT22(in_DX,pcVar6) != '\0')) {
        FUN_1028_824e();
        pcVar16 = (char *)CONCAT22(in_DX,pcVar6 + 3);
        if (*pcVar16 == '-') {
          pbVar11 = pbVar10 + 2;
          pcVar16 = (char *)CONCAT22(in_DX,pcVar6 + 4);
        }
        thunk_FUN_1028_82b8();
        lVar19 = FUN_1028_a01e();
        DAT_1038_0784 = (int)((ulong)lVar19 >> 0x10);
        DAT_1038_0782 = (uint)lVar19;
        while( true ) {
          uVar21 = (undefined2)((ulong)pcVar16 >> 0x10);
          if ((*pcVar16 != '+') && ((*pcVar16 < '0' || ('9' < *pcVar16)))) break;
          pcVar16 = (char *)CONCAT22(uVar21,(char *)pcVar16 + 1);
        }
        if (*pcVar16 == ':') {
          pcVar16 = (char *)CONCAT22(uVar21,(char *)pcVar16 + 1);
          thunk_FUN_1028_82b8();
          lVar20 = FUN_1028_a01e();
          lVar19 = CONCAT22(DAT_1038_0784,DAT_1038_0782);
          iVar12 = (int)((ulong)lVar20 >> 0x10);
          lVar2 = lVar20 + lVar19;
          DAT_1038_0782 = (uint)lVar2;
          DAT_1038_0784 = (int)((ulong)lVar2 >> 0x10);
          while( true ) {
            uVar21 = (undefined2)((ulong)pcVar16 >> 0x10);
            if ((*pcVar16 < '0') || ('9' < *pcVar16)) break;
            pcVar16 = (char *)CONCAT22(uVar21,(char *)pcVar16 + 1);
          }
          lVar19 = lVar20 + lVar19;
          if (*pcVar16 == ':') {
            uVar7 = thunk_FUN_1028_82b8();
            iVar12 = DAT_1038_0784 + iVar12 + (uint)CARRY2(DAT_1038_0782,uVar7);
            for (pcVar16 = (char *)CONCAT22(uVar21,(char *)pcVar16 + 1);
                (lVar19 = CONCAT22(iVar12,DAT_1038_0782 + uVar7), '/' < *pcVar16 &&
                (lVar19 = CONCAT22(iVar12,DAT_1038_0782 + uVar7), *pcVar16 < ':'));
                pcVar16 = (char *)CONCAT22((int)((ulong)pcVar16 >> 0x10),(char *)pcVar16 + 1)) {
            }
          }
        }
        DAT_1038_0784 = (int)((ulong)lVar19 >> 0x10);
        DAT_1038_0782 = (uint)lVar19;
        if (pbVar11 != (byte *)0x0) {
          lVar19 = CONCAT22(-(DAT_1038_0784 + (uint)(DAT_1038_0782 != 0)),-DAT_1038_0782);
        }
        DAT_1038_0784 = (int)((ulong)lVar19 >> 0x10);
        DAT_1038_0782 = (uint)lVar19;
        DAT_1038_0786 = (int)*pcVar16;
        if (DAT_1038_0786 == 0) {
          *_DAT_1038_0794 = 0;
          pcVar6 = (char *)0x0;
        }
        else {
          pcVar6 = (char *)FUN_1028_824e();
        }
      }
      return pcVar6;
    case 0xb:
      MOVETO();
      puVar15 = (undefined2 *)FUN_1018_0488();
      uVar21 = ((undefined2 *)puVar15)[1];
      *(undefined2 *)param_3 = *puVar15;
      *(undefined2 *)((char *)param_3 + 2) = uVar21;
      return (char *)param_3;
    case 0xc:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    case 0xd:
      in(in_DX);
      FUN_1028_6e40();
      if (*(int *)(puVar9 + 1) == 0) {
        FUN_1000_3dd2();
      }
      FUN_1018_0196();
      if (*(int *)(puVar9 + 1) != *(int *)((int)puVar9 + 6)) {
        SETVIEWPORTEXT();
        puStack_18 = (undefined1 *)0x1080;
        local_1a = (undefined4 *)0x1523;
        puVar15 = (undefined2 *)FUN_1018_023a();
        pcVar24 = (char *)CONCAT22(((undefined2 *)puVar15)[1],(char *)*puVar15);
      }
      if (*(int *)((int)puVar9 + 6) != 0) {
        puStack_18 = (undefined1 *)0x1553;
        SETVIEWPORTEXT();
        puStack_18 = auStack_2 + -10;
        local_1a = (undefined4 *)0x1080;
        uStack_1c = 0x1561;
        puVar15 = (undefined2 *)FUN_1018_023a();
        pcVar24 = (char *)CONCAT22(((undefined2 *)puVar15)[1],(char *)*puVar15);
      }
      *(char **)param_3 = (char *)pcVar24;
      *(int *)((char *)param_3 + 2) = (int)((ulong)pcVar24 >> 0x10);
      return (char *)param_3;
    case 0xe:
      pcVar6[3] = pcVar6[3] + (char)((uint)in_DX >> 8);
      FUN_1000_3dd2();
      if (*(int *)(puVar9 + 1) != *(int *)((int)puVar9 + 6)) {
        FUN_1018_106a();
        SELECTOBJECT();
      }
      if (*(int *)((int)puVar9 + 6) != 0) {
        FUN_1018_106a();
        SELECTOBJECT();
      }
      pcVar6 = (char *)FUN_1028_2a06();
      return pcVar6;
    case 0xf:
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    }
    if ((bVar1 == 100) || (bVar1 == 0x69)) {
      pcVar24 = (char *)(CONCAT31(uVar25,uVar22) | 0x40);
LAB_1028_7970:
      if (((ulong)pcVar24 & 0x10) == 0) {
        uVar7 = FUN_1028_7a6b();
        if (((ulong)pcVar24 & 0x40) == 0) {
          uVar18 = (ulong)uVar7;
        }
        else {
          uVar18 = (ulong)(int)uVar7;
        }
      }
      else {
        uVar18 = FUN_1028_7a74();
      }
      if ((((ulong)pcVar24 & 0x40) != 0) && ((long)uVar18 < 0)) {
        pcVar24 = (char *)((ulong)pcVar24 | 0x100);
        uVar18 = CONCAT22(-((int)(uVar18 >> 0x10) + (uint)((int)uVar18 != 0)),-(int)uVar18);
      }
      if (-1 < (int)in_stack_0000fff0) {
        pcVar24 = (char *)((ulong)pcVar24 & 0xfffffff7);
      }
      if (uVar18 == 0) {
        in_stack_0000ffec = 0;
      }
      pcVar6 = (char *)((int)&local_1a + 1);
      pcVar8 = (char *)(unaff_SS & 0xff);
      FUN_1028_7b0a();
      if ((((ulong)pcVar24 & 0x200) != 0) && ((pcVar8 == (char *)0x0 || (local_1a._1_1_ != '0')))) {
        pcVar6 = (char *)&local_1a;
        local_1a = (undefined4 *)CONCAT11(local_1a._1_1_,0x30);
        pcVar8 = pcVar8 + 1;
      }
    }
    else {
      if (bVar1 == 0x75) goto LAB_1028_7970;
      if (bVar1 == 0x58) {
        pcVar24 = (char *)CONCAT13(7,uVar23);
LAB_1028_7945:
        if (((ulong)pcVar24 & 0x80) != 0) {
          in_stack_0000ffec = 2;
        }
        goto LAB_1028_7970;
      }
      if (bVar1 == 0x78) {
        pcVar24 = (char *)CONCAT13(0x27,uVar23);
        goto LAB_1028_7945;
      }
      if (bVar1 == 0x6f) {
        if (((ulong)pcVar16 & 0x80) != 0) {
          pcVar24 = (char *)((ulong)CONCAT22(uVar26,pcVar8) | 0x200);
        }
        goto LAB_1028_7970;
      }
      if (bVar1 == 99) {
        local_218 = FUN_1028_7a6b();
        pcVar6 = &local_218;
        pcVar8 = (char *)0x1;
      }
      else if (bVar1 == 0x73) {
        FUN_1028_7a82();
        if ((pcVar6 == (char *)0x0) && (iVar12 == 0)) {
          pcVar6 = (char *)0x6bb;
          pcVar8 = DAT_1038_06c1;
        }
        else {
          pcVar8 = pcVar6;
          if (in_stack_0000fff0 != 0) {
            bVar14 = true;
            do {
              if (in_stack_0000fff0 == 0) break;
              in_stack_0000fff0 = in_stack_0000fff0 - 1;
              pcVar16 = pcVar8;
              pcVar8 = pcVar8 + 1;
              bVar14 = *pcVar16 == '\0';
            } while (!bVar14);
            if (bVar14) {
              pcVar8 = pcVar8 + -1;
            }
          }
          pcVar8 = pcVar8 + -(int)pcVar6;
        }
      }
      else {
        if (bVar1 == 0x6e) {
          uVar7 = 0x7820;
          FUN_1028_7a82();
          *(undefined2 *)pcVar6 = uVar21;
          uVar18 = (ulong)pcVar16 & 0x10;
          in_DX = extraout_DX_00;
          unaff_DI = pcVar6 + 2;
          pcVar16 = pcVar24;
          if (uVar18 != 0) {
            pcVar16 = pcVar6 + 2;
            pcVar16[0] = '\0';
            pcVar16[1] = '\0';
            unaff_DI = pcVar6 + 4;
            pcVar16 = pcVar24;
          }
          goto LAB_1028_766b;
        }
        if (bVar1 == 0x70) {
          if (((ulong)pcVar16 & 0x30) == 0) {
            FUN_1028_7a6b();
LAB_1028_7874:
            FUN_1028_7b0a();
            pcVar8 = (char *)0x4;
          }
          else {
            FUN_1028_7a74();
            if (((ulong)pcVar16 & 0x1800) != 0) goto LAB_1028_7874;
            FUN_1028_7b0a();
            FUN_1028_7b0a();
            local_214 = 0x3a;
            pcVar8 = (char *)0x9;
          }
          pcVar24 = (char *)CONCAT13(7,uVar23);
          pcVar6 = &local_218;
        }
        else {
          pcVar24 = (char *)(CONCAT31(uVar25,uVar22) | 0x40);
          pcVar8 = (char *)(int)(char)(bVar1 | 0x20);
          pcVar6 = &local_218;
          if (((ulong)pcVar16 & 0x400) == 0) {
            puStack_18 = (undefined1 *)0x1028;
            local_1a = (undefined4 *)0x78e2;
            (*DAT_1038_06da)();
            param_3._0_2_ = (char *)param_3 + 8;
          }
          else {
            puStack_18 = (undefined1 *)0x1028;
            local_1a = (undefined4 *)0x78d8;
            (*DAT_1038_06ee)();
            param_3._0_2_ = (char *)param_3 + 10;
          }
          in_stack_0000fff2 = pcVar8;
          if ((((ulong)pcVar16 & 0x80) != 0) && (unaff_SS == 0)) {
            in_stack_0000fff2 = (char *)0x1028;
            (*DAT_1038_06e6)();
          }
          if ((pcVar8 == (char *)0x67) && (((ulong)pcVar16 & 0x80) == 0)) {
            in_stack_0000fff2 = (char *)0x1028;
            (*DAT_1038_06e2)();
          }
          if (local_218 == '-') {
            pcVar6 = acStack_217;
            pcVar24 = (char *)(CONCAT22(uVar26,CONCAT11((char)((ulong)pcVar16 >> 8),(char)pcVar24))
                              | 0x100);
          }
          iVar12 = -1;
          pcVar8 = pcVar6;
          do {
            if (iVar12 == 0) break;
            iVar12 = iVar12 + -1;
            pcVar16 = pcVar8;
            pcVar8 = pcVar8 + 1;
          } while (*pcVar16 != '\0');
          pcVar8 = pcVar8 + (-1 - (int)pcVar6);
          in_stack_0000ffec = param_3._2_2_;
        }
      }
    }
    if (((ulong)pcVar24 & 0x40) != 0) {
      if (((ulong)pcVar24 & 0x100) == 0) {
        if (((ulong)pcVar24 & 1) == 0) {
          if (((ulong)pcVar24 & 2) != 0) {
            in_stack_0000ffec = 1;
          }
        }
        else {
          in_stack_0000ffec = 1;
        }
      }
      else {
        in_stack_0000ffec = 1;
      }
    }
    uVar7 = ((int)in_stack_0000fff2 - (int)pcVar8) - in_stack_0000ffec;
    if ((int)in_stack_0000fff2 - (int)pcVar8 < in_stack_0000ffec) {
      uVar7 = 0;
    }
    if (((ulong)pcVar24 & 0xc) == 0) {
      uVar7 = FUN_1028_7aee();
    }
    FUN_1028_7ad0();
    in_stack_0000fff0 = uVar7;
    if ((((ulong)pcVar24 & 8) != 0) && (((ulong)pcVar24 & 4) == 0)) {
      in_stack_0000fff0 = 0x7a53;
      uVar7 = FUN_1028_7aee();
    }
    uVar21 = 0x7a5a;
    FUN_1028_7ad0();
    in_DX = extraout_DX_01;
    if (((ulong)pcVar24 & 4) != 0) {
      uVar7 = 0x7a68;
      FUN_1028_7aee();
      in_DX = extraout_DX_02;
    }
    unaff_DI = pcVar6;
    in_stack_0000fff2 = pcVar8;
    pcVar16 = pcVar24;
  } while( true );
}



// ==== 1028:7a6b  FUN_1028_7a6b ====

undefined2 __cdecl16near FUN_1028_7a6b(void)

{
  undefined2 uVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  uVar1 = *(undefined2 *)*(undefined4 *)(unaff_BP + 0xe);
  *(int *)(unaff_BP + 0xe) = (int)((undefined2 *)(undefined2 *)*(undefined4 *)(unaff_BP + 0xe) + 1);
  return uVar1;
}



// ==== 1028:7a74  FUN_1028_7a74 ====

undefined4 __cdecl16near FUN_1028_7a74(void)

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



// ==== 1028:7a82  FUN_1028_7a82 ====

void __cdecl16near FUN_1028_7a82(void)

{
  int iVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  if ((*(byte *)(unaff_BP + -6) & 0x20) != 0) {
    FUN_1028_7a74();
    return;
  }
  iVar1 = FUN_1028_7a6b();
  if (iVar1 == 0) {
    return;
  }
  return;
}



// ==== 1028:7a9f  FUN_1028_7a9f ====

undefined2 __cdecl16near FUN_1028_7a9f(void)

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
    iVar4 = FUN_1028_7366((int)in_AL,piVar5,uVar6);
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



// ==== 1028:7ad0  FUN_1028_7ad0 ====

void __cdecl16near FUN_1028_7ad0(void)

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
      uVar1 = FUN_1028_7a9f();
      uVar2 = uVar2 | uVar1;
      in_CX = in_CX + -1;
    } while (in_CX != 0);
    if (uVar2 != 0) {
      *(undefined2 *)(unaff_BP + -10) = 0xffff;
    }
  }
  return;
}



// ==== 1028:7aee  FUN_1028_7aee ====

void __cdecl16near FUN_1028_7aee(void)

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
      uVar1 = FUN_1028_7a9f();
      uVar2 = uVar2 | uVar1;
      in_CX = in_CX + -1;
    } while (in_CX != 0);
    if (uVar2 != 0) {
      *(undefined2 *)(unaff_BP + -10) = 0xffff;
    }
  }
  return;
}



// ==== 1028:7b0a  FUN_1028_7b0a ====

void __cdecl16near FUN_1028_7b0a(void)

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



// ==== 1028:7b3b  FUN_1028_7b3b ====

void __cdecl16far FUN_1028_7b3b(void)

{
  return;
}



// ==== 1028:7b46  FUN_1028_7b46 ====

/* WARNING: Removing unreachable block (ram,0x10287b6a) */

void FUN_1028_7b46(undefined2 param_1,uint param_2)

{
  code *pcVar1;
  int unaff_BP;
  bool bVar2;
  
  if (param_2 < DAT_1038_05fa) {
    bVar2 = false;
    pcVar1 = (code *)swi(0x21);
    (*pcVar1)(unaff_BP + 1);
    if (!bVar2) {
      *(undefined1 *)(param_2 + 0x600) = 0;
    }
  }
  FUN_1028_71cc();
  return;
}



// ==== 1028:7b7e  FUN_1028_7b7e ====

/* WARNING: Removing unreachable block (ram,0x10287bfd) */
/* WARNING: Removing unreachable block (ram,0x10287bc9) */
/* WARNING: Removing unreachable block (ram,0x10287c3f) */
/* WARNING: Removing unreachable block (ram,0x10287c20) */

void FUN_1028_7b7e(undefined2 param_1,uint param_2,uint param_3,uint param_4,uint param_5)

{
  code *pcVar1;
  bool bVar2;
  undefined4 uVar3;
  
  if (((DAT_1038_05fa <= param_2) && (DAT_1038_08ac != 0)) && (param_2 < 3)) goto LAB_1028_7c4f;
  if ((DAT_1038_06c4 != 0) && ((param_4 & 0x8000) != 0)) {
    if (param_5 == 0) goto LAB_1028_7c4f;
    bVar2 = false;
    pcVar1 = (code *)swi(0x21);
    uVar3 = (*pcVar1)();
    if (bVar2) goto LAB_1028_7c4f;
    if ((param_5 & 2) == 0) {
      if ((int)((int)((ulong)uVar3 >> 0x10) + param_4 + (uint)CARRY2((uint)uVar3,param_3)) < 0)
      goto LAB_1028_7c4f;
    }
    else {
      pcVar1 = (code *)swi(0x21);
      uVar3 = (*pcVar1)(uVar3);
      if ((int)((int)((ulong)uVar3 >> 0x10) + param_4 + (uint)CARRY2((uint)uVar3,param_3)) < 0) {
        pcVar1 = (code *)swi(0x21);
        (*pcVar1)();
        goto LAB_1028_7c4f;
      }
    }
  }
  bVar2 = false;
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  if (!bVar2) {
    *(byte *)(param_2 + 0x600) = *(byte *)(param_2 + 0x600) & 0xfd;
  }
LAB_1028_7c4f:
  FUN_1028_71eb();
  return;
}



// ==== 1028:7c52  FUN_1028_7c52 ====

/* WARNING: Unable to track spacebase fully for stack */
/* WARNING: Removing unreachable block (ram,0x10287ca0) */
/* WARNING: Removing unreachable block (ram,0x10287d5e) */

uint FUN_1028_7c52(undefined2 param_1,uint param_2,char *param_3,int param_4)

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
  
  uVar6 = DAT_1038_05fa;
  uVar5 = DAT_1038_05fa;
  if ((DAT_1038_08ac != 0) && (uVar5 = DAT_1038_05fe, param_2 < 3)) {
    param_2 = DAT_1038_05fa;
  }
  if (uVar5 <= param_2) {
LAB_1028_7c86:
    uVar6 = FUN_1028_71eb();
    return uVar6;
  }
  uVar5 = param_2;
  if ((*(byte *)(param_2 + 0x600) & 0x20) != 0) {
    bVar13 = false;
    pcVar2 = (code *)swi(0x21);
    (*pcVar2)();
    unaff_CS = 0x1028;
    if (bVar13) goto LAB_1028_7c86;
  }
  if ((*(byte *)(uVar5 + 0x600) & 0x80) == 0) {
LAB_1028_7d2f:
    uVar6 = FUN_1028_7db9();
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
    if (!bVar13) goto LAB_1028_7d2f;
    uStack_16 = param_3._2_2_;
    pcVar10 = pcVar9;
    uStack_18 = unaff_CS;
    uVar7 = FUN_1028_7e0c();
    uVar3 = uStack_16;
    if (uVar7 < 0xa9) {
      uStack_18 = 0x1028;
      uStack_18 = FUN_1028_6e40();
      if (pcVar11 != pcVar10) {
        uVar14 = param_2 < uVar6;
        if ((bool)uVar14) {
          uVar14 = 0;
          pcVar2 = (code *)swi(0x21);
          uVar6 = (*pcVar2)(0x1038,iVar8);
        }
        else {
          in_stack_0000ffde = 0x7d51;
          uVar6 = FUN_1028_a283();
        }
        if (((bool)uVar14) || (uVar6 < in_stack_0000ffde)) goto LAB_1028_7dae;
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
          *(undefined2 *)((int)&uStack_18 + iVar8) = 0x7d1d;
          cVar4 = FUN_1028_7d39();
        }
        pcVar1 = pcVar10;
        pcVar10 = pcVar10 + 1;
        *pcVar1 = cVar4;
        cVar4 = '\n';
      }
      if (pcVar10 == pcVar11) {
        *(undefined2 *)((int)&uStack_18 + iVar8) = 0x7d28;
        cVar4 = FUN_1028_7d39();
      }
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 1;
      *pcVar1 = cVar4;
      param_4 = param_4 + -1;
    } while (param_4 != 0);
    *(undefined2 *)((int)&uStack_18 + iVar8) = 0x7d11;
    FUN_1028_7d39();
  }
LAB_1028_7dae:
  uVar6 = FUN_1028_71eb();
  return uVar6;
}



// ==== 1028:7d39  FUN_1028_7d39 ====

/* WARNING: Unable to track spacebase fully for stack */
/* WARNING: Removing unreachable block (ram,0x10287d5e) */

undefined2 __cdecl16near FUN_1028_7d39(void)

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
      uVar2 = (*pcVar1)(0x1038);
    }
    else {
      in_stack_0000fff4 = 0x7d51;
      uVar2 = FUN_1028_a283();
    }
    if (((bool)uVar4) ||
       (*(int *)(unaff_BP + -4) = *(int *)(unaff_BP + -4) + uVar2, uVar2 < in_stack_0000fff4)) {
      uVar3 = FUN_1028_71eb();
      return uVar3;
    }
  }
  return in_BX;
}



// ==== 1028:7db9  FUN_1028_7db9 ====

/* WARNING: Removing unreachable block (ram,0x10287dde) */

void FUN_1028_7db9(void)

{
  code *pcVar1;
  uint in_BX;
  int unaff_BP;
  undefined2 unaff_SS;
  
  if (*(int *)(unaff_BP + 0xc) == 0) {
    FUN_1028_71eb();
    return;
  }
  if (in_BX < *(uint *)(unaff_BP + -0xc)) {
    pcVar1 = (code *)swi(0x21);
    (*pcVar1)();
  }
  else {
    FUN_1028_a283();
  }
  FUN_1028_71eb();
  return;
}



// ==== 1028:7e0c  FUN_1028_7e0c ====

int __cdecl16far FUN_1028_7e0c(undefined1 param_1)

{
  int iVar1;
  
  if (DAT_1038_05b8 < &param_1) {
    iVar1 = -((int)DAT_1038_05b8 - (int)&param_1);
  }
  else {
    iVar1 = 0;
  }
  return iVar1;
}



// ==== 1028:7e20  FUN_1028_7e20 ====

undefined2 __cdecl16far FUN_1028_7e20(undefined4 param_1)

{
  byte *pbVar1;
  int iVar2;
  
  iVar2 = (int)((ulong)param_1 >> 0x10);
  if (iVar2 != 0) {
    pbVar1 = (byte *)((int)param_1 + -2);
    *pbVar1 = *pbVar1 | 1;
  }
  return 0x1038;
}



// ==== 1028:7e41  FUN_1028_7e41 ====

undefined2 __cdecl16far FUN_1028_7e41(uint param_1)

{
  undefined4 *puVar1;
  int iVar2;
  int in_BX;
  uint uVar3;
  code *pcVar4;
  undefined2 unaff_CS;
  undefined2 uVar5;
  uint uVar6;
  bool bVar7;
  bool bVar8;
  undefined4 uVar9;
  uint uVar10;
  
  uVar5 = 0x1038;
  do {
    if (param_1 < 0xffe7) {
      bVar7 = false;
      if (*(int *)((int)(undefined4 *)&DAT_1038_06ca + 2) != 0) {
        pcVar4 = (code *)0x7f52;
        while( true ) {
          uVar3 = *(uint *)&DAT_1038_06d4;
          uVar6 = (uint)((ulong)*(undefined4 *)&DAT_1038_06ce >> 0x10);
          in_BX = (int)*(undefined4 *)&DAT_1038_06ce;
          do {
            uVar10 = uVar6;
            do {
              unaff_CS = 0x1028;
              uVar9 = (*pcVar4)();
              if (!bVar7) {
                if (pcVar4 != (code *)0x7f52) goto LAB_1028_7eaf;
                goto LAB_1028_7eb2;
              }
              puVar1 = (undefined4 *)(in_BX + 0xe);
              in_BX = (int)*puVar1;
              bVar7 = uVar6 < uVar3;
              bVar8 = uVar6 != uVar3;
              uVar6 = (uint)((ulong)*puVar1 >> 0x10);
            } while (bVar8);
            uVar3 = *(uint *)((int)*(undefined4 *)&DAT_1038_06ce + 0x14);
            uVar6 = (uint)((ulong)*(undefined4 *)&DAT_1038_06ca >> 0x10);
            in_BX = (int)*(undefined4 *)&DAT_1038_06ca;
            bVar7 = uVar6 < uVar10;
          } while (uVar6 != uVar10);
          bVar7 = pcVar4 < (code *)0x7fce;
          if (pcVar4 == (code *)0x7fce) break;
          pcVar4 = (code *)0x7fce;
        }
      }
      FUN_1028_80e6();
      if (!bVar7) {
LAB_1028_7eaf:
        uVar9 = FUN_1028_7f52();
LAB_1028_7eb2:
        *(undefined2 *)((int)(undefined4 *)&DAT_1038_06ce + 2) = (int)((ulong)uVar9 >> 0x10);
        *(int *)&DAT_1038_06ce = in_BX;
        return (int)uVar9;
      }
    }
    if (*(int *)&DAT_1038_06c8 == 0 && *(int *)&DAT_1038_06c6 == 0) {
      return 0;
    }
    iVar2 = (*(code *)*(undefined2 *)&DAT_1038_06c6)(unaff_CS,param_1);
    if (iVar2 == 0) {
      return 0;
    }
  } while( true );
}



// ==== 1028:7ee8  FUN_1028_7ee8 ====

void __cdecl16near FUN_1028_7ee8(void)

{
  int *piVar1;
  int in_AX;
  undefined2 *in_BX;
  undefined2 *puVar2;
  
  in_BX[2] = in_AX + (int)in_BX;
  puVar2 = (undefined2 *)(in_AX + (int)in_BX + -2);
  piVar1 = in_BX + 0xb;
  *puVar2 = 0xfffe;
  in_BX[6] = puVar2;
  *piVar1 = in_AX + -0x19;
  *in_BX = 0x1038;
  in_BX[4] = piVar1;
  in_BX[5] = piVar1;
  in_BX[7] = 0;
  in_BX[8] = 0;
  in_BX[9] = 0;
  in_BX[10] = 0;
  return;
}



// ==== 1028:7f1c  FUN_1028_7f1c ====

void __cdecl16near FUN_1028_7f1c(void)

{
  int in_BX;
  int iVar1;
  int *unaff_DI;
  undefined2 unaff_ES;
  undefined2 uVar2;
  
  if (unaff_DI[1] == 0) {
    unaff_DI[1] = 0x1038;
    *unaff_DI = in_BX;
  }
  else {
    uVar2 = (undefined2)((ulong)*(undefined4 *)(unaff_DI + 4) >> 0x10);
    iVar1 = (int)*(undefined4 *)(unaff_DI + 4);
    *(undefined2 *)(iVar1 + 0x10) = 0x1038;
    *(int *)(iVar1 + 0xe) = in_BX;
    *(undefined2 *)(in_BX + 0x14) = uVar2;
    *(int *)(in_BX + 0x12) = iVar1;
  }
  unaff_DI[5] = 0x1038;
  unaff_DI[4] = in_BX;
  unaff_DI[3] = 0x1038;
  unaff_DI[2] = in_BX;
  return;
}



// ==== 1028:7f52  FUN_1028_7f52 ====

uint * __cdecl16near FUN_1028_7f52(void)

{
  uint *puVar1;
  uint uVar2;
  uint uVar3;
  int in_CX;
  uint uVar4;
  int in_BX;
  uint *puVar5;
  uint *puVar6;
  uint *puVar7;
  
  uVar4 = in_CX + 1U & 0xfffe;
  puVar7 = (uint *)*(undefined2 *)(in_BX + 10);
  puVar5 = (uint *)*(undefined2 *)(in_BX + 0xc);
  do {
    while( true ) {
      puVar1 = puVar7 + 1;
      uVar3 = *puVar7;
      puVar6 = puVar1;
      if ((uVar3 & 1) != 0) {
        while( true ) {
          uVar2 = uVar3 - 1;
          if (uVar4 <= uVar2) {
            *puVar7 = uVar4;
            puVar7 = puVar1;
            if (uVar2 != uVar4) {
              *(int *)((int)puVar1 + uVar4) = (uVar2 - uVar4) + -1;
              puVar7 = (uint *)((int)((int)puVar1 + uVar4) - uVar4);
            }
            *(int *)(in_BX + 10) = (int)puVar7 + uVar4;
            return puVar1;
          }
          if (CARRY2((uint)puVar1,uVar2)) goto LAB_1028_7fab;
          puVar6 = (uint *)((int)puVar1 + uVar2) + 1;
          uVar3 = *(uint *)((int)puVar1 + uVar2);
          if ((uVar3 & 1) == 0) break;
          uVar3 = uVar3 + uVar2 + 2;
          *puVar7 = uVar3;
        }
      }
      if (puVar6 + -1 < puVar5) break;
      if (((uint)puVar5 & 1) != 0) goto LAB_1028_7fab;
      puVar7 = (uint *)*(undefined2 *)(in_BX + 8);
      if ((uint *)*(undefined2 *)(in_BX + 10) == puVar7) goto LAB_1028_7fab;
      puVar5 = (uint *)((int)*(undefined2 *)(in_BX + 10) + -1);
    }
    puVar7 = (uint *)((int)puVar6 + uVar3);
  } while (!CARRY2((uint)puVar6,uVar3));
LAB_1028_7fab:
  puVar7 = (uint *)*(undefined2 *)(in_BX + 8);
  *(undefined2 *)(in_BX + 10) = puVar7;
  return puVar7;
}



// ==== 1028:7fce  FUN_1028_7fce ====

void __cdecl16near FUN_1028_7fce(void)

{
  int *piVar1;
  undefined2 uVar2;
  int iVar3;
  uint uVar4;
  int in_CX;
  uint uVar5;
  int iVar6;
  int in_BX;
  uint *unaff_SI;
  undefined2 *puVar7;
  bool bVar8;
  
  if ((*(byte *)(in_BX + 2) & 1) != 0) {
    FUN_1028_80c5();
    if ((*unaff_SI & 1) != 0) {
      in_CX = (in_CX - *unaff_SI) + -1;
    }
    uVar4 = *(uint *)(in_BX + 4);
    if (uVar4 != 0) {
      if (!CARRY2(in_CX + 2U,uVar4)) {
        uVar2 = FUN_1028_722a();
        uVar4 = *(uint *)&DAT_1038_06d8;
        if (uVar4 == 0x1000) goto LAB_1028_8020;
        uVar5 = 0x8000;
        while (uVar4 <= uVar5) {
          uVar5 = uVar5 >> 1;
          if (uVar5 == 0) goto LAB_1028_8039;
        }
        if (uVar5 < 8) goto LAB_1028_8039;
        uVar4 = uVar5 << 1;
        goto LAB_1028_8020;
      }
      uVar5 = 0xfff0;
      if (in_CX + 2U + uVar4 == 0) {
        while( true ) {
          bVar8 = false;
          iVar3 = FUN_1028_805f();
          if (!bVar8) break;
          if (uVar5 == 0xfff0) {
            return;
          }
LAB_1028_8039:
          uVar4 = 0x10;
LAB_1028_8020:
          uVar5 = ~(uVar4 - 1);
        }
        iVar6 = iVar3 - *(int *)(in_BX + 4);
        *(int *)(in_BX + 4) = iVar3;
        *(undefined2 *)(in_BX + 10) = unaff_SI;
        piVar1 = (int *)*(int *)(in_BX + 0xc);
        *piVar1 = iVar6 + -1;
        puVar7 = (undefined2 *)((int)piVar1 + iVar6);
        *puVar7 = 0xfffe;
        *(undefined2 *)(in_BX + 0xc) = puVar7;
      }
    }
  }
  return;
}



// ==== 1028:805f  FUN_1028_805f ====

void __cdecl16near FUN_1028_805f(void)

{
  int in_AX;
  int iVar1;
  int in_BX;
  long lVar2;
  int iVar3;
  int iVar4;
  
  if ((*(byte *)(in_BX + 2) & 4) != 0) {
LAB_1028_80ba:
    FUN_1028_70e8();
    return;
  }
  iVar3 = *(int *)(in_BX + 6);
  iVar4 = iVar3;
  iVar1 = GLOBALREALLOC(0x1028,0x20,in_AX,in_AX == 0);
  if (iVar1 != 0) {
    if ((iVar1 != iVar3) || (lVar2 = GLOBALSIZE(0x1080,iVar3,iVar4), lVar2 == 0))
    goto LAB_1028_80ba;
    if ((*(byte *)(iVar3 + 2) & 4) != 0) {
      *(int *)(iVar3 + -2) = in_BX + -1;
    }
  }
  return;
}



// ==== 1028:80c5  FUN_1028_80c5 ====

void __cdecl16near FUN_1028_80c5(void)

{
  int in_BX;
  uint *puVar1;
  
  puVar1 = (uint *)*(undefined2 *)(in_BX + 10);
  if (puVar1 == (uint *)*(undefined2 *)(in_BX + 0xc)) {
    puVar1 = (uint *)*(undefined2 *)(in_BX + 8);
  }
  while( true ) {
    if (*puVar1 == 0xfffe) break;
    puVar1 = (uint *)((int)puVar1 + (*puVar1 & 0xfffe) + 2);
  }
  return;
}



// ==== 1028:80e6  FUN_1028_80e6 ====

void __cdecl16near FUN_1028_80e6(void)

{
  int in_CX;
  uint uVar1;
  uint uVar2;
  int unaff_DI;
  undefined4 uVar3;
  long lVar4;
  uint uVar5;
  undefined2 uVar6;
  
  uVar2 = in_CX + 0x1019U & 0xf000;
  uVar1 = (uint)(uVar2 == 0);
  uVar6 = 0xa8;
  uVar5 = 0;
  uVar2 = GLOBALALLOC(0x1028,uVar2,uVar1);
  if (uVar2 != 0) {
    if ((uVar5 & 1) != 0) {
      uVar1 = uVar2;
      uVar3 = GLOBALLOCK(0x1080,uVar2,uVar2,uVar6);
      uVar2 = (uint)((ulong)uVar3 >> 0x10);
      if (((int)uVar3 != 0) || (uVar2 == 0)) goto LAB_1028_815d;
    }
    lVar4 = GLOBALSIZE(0x1080,uVar2);
    if (lVar4 == 0) {
LAB_1028_815d:
      FUN_1028_70e8();
      return;
    }
    *(uint *)0x6 = uVar1;
    *(undefined2 *)0x2 = *(undefined2 *)(unaff_DI + 0xc);
    FUN_1028_7ee8();
    FUN_1028_7f1c();
  }
  return;
}



// ==== 1028:8168  FUN_1028_8168 ====

undefined2 __cdecl16far FUN_1028_8168(undefined2 param_1,undefined2 param_2)

{
  undefined2 uVar1;
  
  uVar1 = DAT_1038_06c6;
  DAT_1038_06c6 = param_1;
  DAT_1038_06c8 = param_2;
  return uVar1;
}



// ==== 1028:8192  FUN_1028_8192 ====

void __cdecl16far FUN_1028_8192(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_8168(param_1,param_2);
  return;
}



// ==== 1028:81a4  FUN_1028_81a4 ====

char * __cdecl16far FUN_1028_81a4(char *param_1,char *param_2)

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



// ==== 1028:81f8  FUN_1028_81f8 ====

void __cdecl16far FUN_1028_81f8(char *param_1,char *param_2)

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



// ==== 1028:8234  FUN_1028_8234 ====

uint __cdecl16far FUN_1028_8234(char *param_1)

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



// ==== 1028:824e  FUN_1028_824e ====

char * __cdecl16far FUN_1028_824e(char *param_1,char *param_2,int param_3)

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



// ==== 1028:8278  FUN_1028_8278 ====

uint __cdecl16far FUN_1028_8278(char *param_1,char *param_2,int param_3)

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



// ==== 1028:82b8  FUN_1028_82b8 ====

int __cdecl16far FUN_1028_82b8(byte *param_1)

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
  if ((bVar2 != 0x2d) && (bVar3 = bVar2, bVar2 != 0x2b)) goto LAB_1028_82d9;
  while( true ) {
    pbVar1 = pbVar5;
    pbVar5 = pbVar5 + 1;
    bVar3 = *pbVar1;
LAB_1028_82d9:
    if ((0x39 < bVar3) || (bVar3 < 0x30)) break;
    iVar4 = iVar4 * 10 + (uint)(byte)(bVar3 - 0x30);
  }
  if (bVar2 == 0x2d) {
    iVar4 = -iVar4;
  }
  return iVar4;
}



// ==== 1028:830e  FUN_1028_830e ====

void FUN_1028_830e(void)

{
  FUN_1028_9ca3();
  return;
}



// ==== 1028:832a  FUN_1028_832a ====

void __cdecl16far FUN_1028_832a(void)

{
  undefined2 unaff_CS;
  
  FATALAPPEXIT(unaff_CS,0xca6,0x1038);
  return;
}



// ==== 1028:834c  FUN_1028_834c ====

int __cdecl16far FUN_1028_834c(int param_1,int param_2)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  int *piVar4;
  undefined2 uVar5;
  undefined4 local_8;
  
  local_8 = (int *)CONCAT22(DAT_1038_0630,DAT_1038_062e);
  if ((DAT_1038_0630 != 0 || DAT_1038_062e != (int *)0x0) && (param_2 != 0 || param_1 != 0)) {
    uVar1 = FUN_1028_8234(param_1,param_2);
    while( true ) {
      uVar5 = (undefined2)((ulong)local_8 >> 0x10);
      piVar4 = (int *)local_8;
      if (piVar4[1] == 0 && *local_8 == 0) break;
      uVar2 = FUN_1028_8234(*local_8,piVar4[1]);
      if (((uVar1 < uVar2) && (*(char *)((int)*(undefined4 *)local_8 + uVar1) == '=')) &&
         (iVar3 = FUN_1028_8278(*local_8,piVar4[1],param_1,param_2,uVar1), iVar3 == 0)) {
        return *local_8 + uVar1 + 1;
      }
      local_8 = (int *)CONCAT22(uVar5,piVar4 + 2);
    }
  }
  return 0;
}



// ==== 1028:83e8  FUN_1028_83e8 ====

undefined4 __stdcall16far FUN_1028_83e8(uint param_1,uint param_2,uint param_3,uint param_4)

{
  return CONCAT22(((param_2 >> 4) - (param_4 >> 4)) - (uint)(param_1 < param_3),param_1 - param_3);
}



// ==== 1028:8408  FUN_1028_8408 ====

int __cdecl16far FUN_1028_8408(void)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  
  iVar3 = 0;
  if (DAT_1038_08ac == 0) {
    uVar2 = 0x96e;
  }
  else {
    uVar2 = 0x992;
  }
  for (; uVar2 <= DAT_1038_0660; uVar2 = uVar2 + 0xc) {
    iVar1 = FUN_1028_724e(uVar2,0x1038);
    if (iVar1 != -1) {
      iVar3 = iVar3 + 1;
    }
  }
  return iVar3;
}



// ==== 1028:8448  FUN_1028_8448 ====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __cdecl16far
FUN_1028_8448(undefined1 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined1 *puVar1;
  undefined2 uVar2;
  int unaff_BP;
  int iVar3;
  undefined2 uVar4;
  
  iVar3 = unaff_BP + 1;
  uVar4 = 0x1038;
  DAT_1038_1c26 = 0x42;
  DAT_1038_1c22 = param_1;
  DAT_1038_1c24 = param_2;
  _DAT_1038_1c1c = (undefined1 *)CONCAT22(param_2,param_1);
  DAT_1038_1c20 = 0x7fff;
  uVar2 = FUN_1028_7650((undefined2 *)&DAT_1038_1c1c,0x1038,param_3,param_4);
  puVar1 = _DAT_1038_1c1c;
  DAT_1038_1c20 = DAT_1038_1c20 + -1;
  if (DAT_1038_1c20 < 0) {
    FUN_1028_7366(0,(undefined2 *)&DAT_1038_1c1c,0x1038,uVar4,iVar3);
  }
  else {
    _DAT_1038_1c1c = (undefined1 *)CONCAT22(_DAT_1038_1c1e,DAT_1038_1c1c + 1);
    *puVar1 = 0;
  }
  return uVar2;
}



// ==== 1028:84b6  FUN_1028_84b6 ====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __cdecl16far
FUN_1028_84b6(undefined1 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined1 *puVar1;
  undefined2 uVar2;
  
  DAT_1038_1c32 = 0x42;
  DAT_1038_1c2e = param_1;
  DAT_1038_1c30 = param_2;
  _DAT_1038_1c28 = (undefined1 *)CONCAT22(param_2,param_1);
  DAT_1038_1c2c = 0x7fff;
  uVar2 = FUN_1028_7650((undefined2 *)&DAT_1038_1c28,0x1038,param_3,param_4);
  puVar1 = _DAT_1038_1c28;
  DAT_1038_1c2c = DAT_1038_1c2c + -1;
  if (DAT_1038_1c2c < 0) {
    FUN_1028_7366(0,(undefined2 *)&DAT_1038_1c28,0x1038);
  }
  else {
    _DAT_1038_1c28 = (undefined1 *)CONCAT22(_DAT_1038_1c2a,DAT_1038_1c28 + 1);
    *puVar1 = 0;
  }
  return uVar2;
}



// ==== 1028:8522  FUN_1028_8522 ====

undefined2 __cdecl16far FUN_1028_8522(int param_1)

{
  int iVar1;
  
  if ((param_1 < 0) || (DAT_1038_05fe <= param_1)) {
    DAT_1038_05e8 = 9;
    return 0xffff;
  }
  if (((DAT_1038_08ac != 0) && ((DAT_1038_05fa <= param_1 || (param_1 < 3)))) ||
     (CONCAT11(DAT_1038_05f3,DAT_1038_05f2) < 0x31e)) {
    return 0;
  }
  if ((*(byte *)(param_1 + 0x600) & 1) != 0) {
    iVar1 = FUN_1028_9e7e();
    if (iVar1 == 0) {
      return 0;
    }
    DAT_1038_05f8 = iVar1;
  }
  DAT_1038_05e8 = 9;
  return 0xffff;
}



// ==== 1028:8592  FUN_1028_8592 ====

/* WARNING: Removing unreachable block (ram,0x102885c2) */
/* WARNING: Removing unreachable block (ram,0x102885e0) */

void FUN_1028_8592(undefined2 param_1,uint param_2)

{
  code *pcVar1;
  uint uVar2;
  int unaff_BP;
  bool bVar3;
  
  if (((DAT_1038_08ac == 0) || (2 < param_2)) && (param_2 < DAT_1038_05fa)) {
    bVar3 = false;
    pcVar1 = (code *)swi(0x21);
    uVar2 = (*pcVar1)(unaff_BP + 1);
    if (!bVar3) {
      if (uVar2 < DAT_1038_05fa) {
        *(undefined1 *)(uVar2 + 0x600) = *(undefined1 *)(param_2 + 0x600);
      }
      else {
        pcVar1 = (code *)swi(0x21);
        (*pcVar1)();
      }
    }
  }
  FUN_1028_71eb();
  return;
}



// ==== 1028:864e  FUN_1028_864e ====

undefined2 * __cdecl16far FUN_1028_864e(uint param_1,uint param_2)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  uint uVar3;
  int iVar4;
  undefined2 *puVar5;
  
  iVar4 = (int)((ulong)param_1 * (ulong)param_2 >> 0x10);
  if (iVar4 == 0) {
    puVar2 = (undefined2 *)FUN_1028_7e41();
    if (puVar2 != (undefined2 *)0x0 || iVar4 != 0) {
      puVar5 = puVar2;
      for (uVar3 = (int)((ulong)param_1 * (ulong)param_2) + 1U >> 1; uVar3 != 0; uVar3 = uVar3 - 1)
      {
        puVar1 = puVar5;
        puVar5 = puVar5 + 1;
        *puVar1 = 0;
      }
    }
  }
  else {
    puVar2 = (undefined2 *)0x0;
  }
  return puVar2;
}



// ==== 1028:868a  FUN_1028_868a ====

char * FUN_1028_868a(int param_1,char *param_2)

{
  *param_2 = (char)(param_1 / 10) + '0';
  param_2[1] = (char)(param_1 % 10) + '0';
  return param_2 + 2;
}



// ==== 1028:87c8  FUN_1028_87c8 ====

/* WARNING: Removing unreachable block (ram,0x10288833) */

undefined2 __cdecl16far FUN_1028_87c8(undefined2 *param_1)

{
  uint uVar1;
  uint uVar2;
  bool bVar3;
  undefined2 uVar4;
  int iVar5;
  uint uVar6;
  int iVar7;
  undefined2 uVar8;
  long lVar9;
  long lVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  int local_e;
  
  bVar3 = false;
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  uVar4 = *param_1;
  iVar7 = ((undefined2 *)param_1)[1];
  if (iVar7 < 0) {
    uVar4 = 0;
  }
  else {
    uVar12 = 0xf879;
    uVar11 = 0xe080;
    iVar5 = FUN_1028_9f84(uVar4,iVar7,0x1f80,0x786);
    lVar9 = FUN_1028_a01e(iVar5,iVar5 >> 0xf,uVar11,uVar12);
    lVar9 = lVar9 + CONCAT22(iVar7,uVar4);
    uVar1 = (uint)lVar9;
    iVar5 = iVar5 * 4;
    DAT_1038_0776 = iVar5 + 0x46;
    if (0x1e1337f < lVar9) {
      DAT_1038_0776 = iVar5 + 0x47;
      uVar2 = uVar1 + 0xcc80;
      iVar7 = ((int)((ulong)lVar9 >> 0x10) + -0x1e1) - (uint)(uVar1 < 0x3380);
      lVar9 = CONCAT22(iVar7,uVar2);
      if ((0x1e0 < iVar7) && ((0x1e1 < iVar7 || (lVar9 = CONCAT22(iVar7,uVar2), 0x337f < uVar2)))) {
        DAT_1038_0776 = iVar5 + 0x48;
        uVar6 = uVar1 + 0x9900;
        iVar7 = (iVar7 + -0x1e1) - (uint)(uVar2 < 0x3380);
        lVar9 = CONCAT22(iVar7,uVar6);
        if ((iVar7 < 0x1e2) || ((iVar7 < 0x1e3 && (uVar6 < 0x8500)))) {
          bVar3 = true;
        }
        else {
          DAT_1038_0776 = iVar5 + 0x49;
          lVar9 = CONCAT22((iVar7 + -0x1e2) - (uint)(uVar6 < 0x8500),uVar1 + 0x1400);
        }
      }
    }
    DAT_1038_077a = FUN_1028_9f84(lVar9,0x5180,1);
    lVar10 = FUN_1028_a01e(DAT_1038_077a,DAT_1038_077a >> 0xf,0xae80,0xfffe);
    if (bVar3) {
      local_e = 0x738;
    }
    else {
      local_e = 0x752;
    }
    iVar7 = 1;
    while (*(int *)(iVar7 * 2 + local_e) < DAT_1038_077a) {
      iVar7 = iVar7 + 1;
    }
    DAT_1038_0774 = iVar7 + -1;
    DAT_1038_0772 = DAT_1038_077a - *(int *)(DAT_1038_0774 * 2 + local_e);
    iVar7 = FUN_1028_9f84(*param_1,((undefined2 *)param_1)[1],0x5180,1);
    DAT_1038_0778 = (iVar7 + 4) % 7;
    DAT_1038_0770 = FUN_1028_9f84(lVar10 + lVar9,0xe10,0);
    lVar9 = (long)DAT_1038_0770 * -0xe10 + lVar9 + lVar10;
    DAT_1038_076e = FUN_1028_9f84(lVar9,0x3c,0);
    DAT_1038_076c = DAT_1038_076e * -0x3c + (int)lVar9;
    DAT_1038_077c = 0;
    uVar4 = 0x76c;
  }
  return uVar4;
}



// ==== 1028:896e  FUN_1028_896e ====

int __cdecl16far FUN_1028_896e(uint *param_1)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int unaff_BP;
  undefined2 uVar4;
  bool bVar5;
  int in_stack_0000fff4;
  uint local_8;
  int local_6;
  undefined2 local_4;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  local_4 = 0x1038;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if (-1 < (int)((uint *)param_1)[1]) {
    FUN_1028_8b2e();
    uVar1 = *param_1 - DAT_1038_0782;
    iVar3 = (((uint *)param_1)[1] - DAT_1038_0784) - (uint)(*param_1 < DAT_1038_0782);
    if (iVar3 < 0) {
      local_8 = uVar1 + 0x5180;
      iVar2 = iVar3 + 1 + (uint)(0xae7f < uVar1);
      if (iVar2 < 0) {
        local_8 = uVar1 + 0xae80;
        iVar3 = (iVar3 + -1) - (uint)(uVar1 < 0x5180);
        if (-1 < iVar3) {
          local_6 = iVar3;
          in_stack_0000fff4 = FUN_1028_87c8(&local_8);
          *(int *)(in_stack_0000fff4 + 6) = *(int *)(in_stack_0000fff4 + 6) + 1;
          *(int *)(in_stack_0000fff4 + 0xc) = *(int *)(in_stack_0000fff4 + 0xc) + 1;
          *(int *)(in_stack_0000fff4 + 0xe) = *(int *)(in_stack_0000fff4 + 0xe) + 1;
        }
      }
      else {
        local_6 = iVar2;
        in_stack_0000fff4 = FUN_1028_87c8(&local_8);
        *(undefined2 *)(in_stack_0000fff4 + 10) = 0x45;
        *(undefined2 *)(in_stack_0000fff4 + 8) = 0xb;
        *(undefined2 *)(in_stack_0000fff4 + 6) = 0x1f;
        *(undefined2 *)(in_stack_0000fff4 + 0xc) = 3;
        *(undefined2 *)(in_stack_0000fff4 + 0xe) = 0x16c;
      }
      goto LAB_1028_8a92;
    }
    local_8 = uVar1;
    local_6 = iVar3;
    in_stack_0000fff4 = FUN_1028_87c8(&local_8);
    if ((DAT_1038_0786 == 0) ||
       (iVar2 = FUN_1028_8c98(in_stack_0000fff4,iVar3,in_stack_0000fff4,iVar3), iVar2 == 0))
    goto LAB_1028_8a92;
    bVar5 = 0xf1ef < local_8;
    local_8 = local_8 + 0xe10;
    local_6 = local_6 + (uint)bVar5;
    if (-1 < local_6) {
      in_stack_0000fff4 = FUN_1028_87c8(&local_8);
      *(undefined2 *)(in_stack_0000fff4 + 0x10) = 1;
      goto LAB_1028_8a92;
    }
  }
  in_stack_0000fff4 = 0;
LAB_1028_8a92:
  return in_stack_0000fff4;
}



// ==== 1028:8a9a  FUN_1028_8a9a ====

/* WARNING: Removing unreachable block (ram,0x10288ac8) */
/* WARNING: Removing unreachable block (ram,0x10288ab0) */
/* WARNING: Removing unreachable block (ram,0x10288ae8) */

void __cdecl16far FUN_1028_8a9a(undefined2 *param_1)

{
  code *pcVar1;
  undefined2 uVar2;
  uint in_CX;
  uint uVar3;
  uint extraout_DX;
  undefined1 extraout_DH;
  uint extraout_DX_00;
  uint uVar4;
  uint uVar5;
  int unaff_BP;
  char in_stack_0000ffec;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)(0x1038,unaff_BP + 1);
  pcVar1 = (code *)swi(0x21);
  uVar3 = in_CX;
  uVar5 = extraout_DX;
  (*pcVar1)();
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)(uVar3 >> 8,uVar3 & 0xff,extraout_DH);
  uVar4 = extraout_DX_00;
  if ((uVar5 != extraout_DX_00) && (uVar4 = extraout_DX_00, in_stack_0000ffec == '\x17')) {
    uVar3 = in_CX;
    uVar4 = uVar5;
  }
  uVar2 = FUN_1028_8d6c(uVar3 - 0x7bc,uVar4 >> 8,uVar4 & 0xff);
  if (param_1._2_2_ != 0) {
    ((undefined2 *)param_1)[1] = uVar4;
    *param_1 = uVar2;
  }
  return;
}



// ==== 1028:8b2e  FUN_1028_8b2e ====

void __cdecl16far FUN_1028_8b2e(void)

{
  int unaff_BP;
  
  if (DAT_1038_1c4e == 0) {
    FUN_1028_8b4a(0x1038,unaff_BP + 1);
    DAT_1038_1c4e = DAT_1038_1c4e + 1;
  }
  return;
}



// ==== 1028:8b4a  FUN_1028_8b4a ====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl16far FUN_1028_8b4a(void)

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
  
  pcVar3 = (char *)FUN_1028_834c(0x77e,0x1038);
  local_8 = (char *)CONCAT22(in_DX,pcVar3);
  if ((in_DX != 0 || pcVar3 != (char *)0x0) && (*local_8 != '\0')) {
    FUN_1028_824e(DAT_1038_0790,DAT_1038_0792,pcVar3,in_DX,3);
    local_8 = (char *)CONCAT22(in_DX,pcVar3 + 3);
    cVar1 = *local_8;
    if (cVar1 == '-') {
      local_8 = (char *)CONCAT22(in_DX,pcVar3 + 4);
    }
    uVar6 = 0;
    uVar11 = 0;
    uVar10 = 0xe10;
    uVar4 = thunk_FUN_1028_82b8((char *)local_8,in_DX,0xe10,0);
    lVar8 = FUN_1028_a01e(uVar4,uVar6,uVar10,uVar11);
    DAT_1038_0784 = (int)((ulong)lVar8 >> 0x10);
    DAT_1038_0782 = (uint)lVar8;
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
      uVar4 = thunk_FUN_1028_82b8((char *)local_8,uVar4,0x3c,0);
      lVar9 = FUN_1028_a01e(uVar4,uVar6,uVar10,uVar11);
      lVar8 = CONCAT22(DAT_1038_0784,DAT_1038_0782);
      iVar7 = (int)((ulong)lVar9 >> 0x10);
      lVar2 = lVar9 + lVar8;
      DAT_1038_0782 = (uint)lVar2;
      DAT_1038_0784 = (int)((ulong)lVar2 >> 0x10);
      while( true ) {
        uVar4 = (undefined2)((ulong)local_8 >> 0x10);
        if ((*local_8 < '0') || ('9' < *local_8)) break;
        local_8 = (char *)CONCAT22(uVar4,(char *)local_8 + 1);
      }
      lVar8 = lVar9 + lVar8;
      if (*local_8 == ':') {
        local_8._0_2_ = (char *)local_8 + 1;
        local_8 = (char *)CONCAT22(uVar4,(char *)local_8);
        uVar5 = thunk_FUN_1028_82b8((char *)local_8,uVar4);
        iVar7 = DAT_1038_0784 + iVar7 + (uint)CARRY2(DAT_1038_0782,uVar5);
        while ((lVar8 = CONCAT22(iVar7,DAT_1038_0782 + uVar5), '/' < *local_8 &&
               (lVar8 = CONCAT22(iVar7,DAT_1038_0782 + uVar5), *local_8 < ':'))) {
          local_8 = (char *)CONCAT22(local_8._2_2_,(char *)local_8 + 1);
        }
      }
    }
    DAT_1038_0784 = (int)((ulong)lVar8 >> 0x10);
    DAT_1038_0782 = (uint)lVar8;
    if (cVar1 == '-') {
      lVar8 = CONCAT22(-(DAT_1038_0784 + (uint)(DAT_1038_0782 != 0)),-DAT_1038_0782);
    }
    DAT_1038_0784 = (int)((ulong)lVar8 >> 0x10);
    DAT_1038_0782 = (uint)lVar8;
    DAT_1038_0786 = (int)*local_8;
    if (DAT_1038_0786 == 0) {
      *_DAT_1038_0794 = 0;
    }
    else {
      FUN_1028_824e(DAT_1038_0794,DAT_1038_0796,(char *)local_8,(int)((ulong)local_8 >> 0x10),3);
    }
  }
  return;
}



// ==== 1028:8c98  FUN_1028_8c98 ====

undefined2 __cdecl16far FUN_1028_8c98(undefined4 param_1)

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
  goto LAB_1028_8d61;
  if ((*(int *)(iVar4 + 8) < 4) || (8 < *(int *)(iVar4 + 8))) {
    uVar1 = *(uint *)(iVar4 + 10);
    if (((int)uVar1 < 0x57) || (*(int *)(iVar4 + 8) != 3)) {
      local_6 = *(int *)(*(int *)(iVar4 + 8) * 2 + 0x754);
    }
    else {
      local_6 = *(int *)(*(int *)(iVar4 + 8) * 2 + 0x752) + 7;
    }
    if ((uVar1 & 3) == 0) {
      local_6 = local_6 + 1;
    }
    uVar1 = (uVar1 - 0x46) * 0x16d + ((int)(uVar1 - 1) >> 2) + local_6;
    iVar2 = FUN_1028_a050(uVar1 - 0xd,((int)uVar1 >> 0xf) - (uint)(uVar1 < 0xd),7,0);
    iVar3 = -(iVar2 - local_6);
    if (*(int *)(iVar4 + 8) == 3) {
      if ((iVar3 < *(int *)(iVar4 + 0xe)) ||
         ((-*(int *)(iVar4 + 0xe) == iVar2 - local_6 && (1 < *(int *)(iVar4 + 4)))))
      goto LAB_1028_8d4c;
    }
    else if ((*(int *)(iVar4 + 0xe) < iVar3) ||
            ((*(int *)(iVar4 + 0xe) == iVar3 && (*(int *)(iVar4 + 4) < 1)))) goto LAB_1028_8d4c;
LAB_1028_8d61:
    uVar5 = 0;
  }
  else {
LAB_1028_8d4c:
    uVar5 = 1;
  }
  return uVar5;
}



// ==== 1028:8d6c  FUN_1028_8d6c ====

int __cdecl16far
FUN_1028_8d6c(uint param_1,int param_2,uint param_3,uint param_4,uint param_5,int param_6)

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
  local_4 = 0x1038;
  iVar3 = *(int *)(param_2 * 2 + 0x750);
  if (((param_1 & 3) == 0) && (2 < param_2)) {
    iVar3 = iVar3 + 1;
  }
  FUN_1028_8b2e();
  uVar8 = 0;
  uVar7 = 0x3c;
  uVar6 = 0;
  uVar5 = 0x3c;
  uVar1 = (int)(param_1 + 3) >> 2;
  uVar4 = FUN_1028_a01e((long)(int)param_1 * 0x16d +
                        CONCAT22(((int)(param_1 + 3) >> 0xf) + ((int)param_3 >> 0xf) +
                                 (uint)CARRY2(uVar1,param_3),uVar1 + param_3) + (long)iVar3 + 0xe44,
                        0x18,0);
  uVar4 = FUN_1028_a01e((uint)uVar4 + param_4,
                        (int)((ulong)uVar4 >> 0x10) + ((int)param_4 >> 0xf) +
                        (uint)CARRY2((uint)uVar4,param_4),uVar5,uVar6);
  iVar2 = FUN_1028_a01e((uint)uVar4 + param_5,
                        (int)((ulong)uVar4 >> 0x10) + ((int)param_5 >> 0xf) +
                        (uint)CARRY2((uint)uVar4,param_5),uVar7,uVar8);
  local_1a = iVar2 + param_6 + DAT_1038_0782;
  local_8 = param_3 + iVar3;
  local_c = param_1 + 0x50;
  local_e = param_2 + -1;
  local_12 = param_4;
  if (DAT_1038_0786 != 0) {
    iVar3 = FUN_1028_8c98(local_16);
    if (iVar3 != 0) {
      local_1a = local_1a + -0xe10;
    }
  }
  return local_1a;
}



// ==== 1028:8e6a  FUN_1028_8e6a ====

uint __cdecl16far FUN_1028_8e6a(int *param_1)

{
  int *piVar1;
  int *piVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  int iVar6;
  int extraout_DX;
  int *piVar7;
  int unaff_BP;
  uint uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  bool bVar10;
  long lVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined4 local_18;
  long local_14;
  undefined4 local_10;
  undefined4 local_c;
  int *local_8;
  uint uStack_6;
  undefined2 local_4;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  local_4 = 0x1038;
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  piVar7 = (int *)param_1;
  uVar4 = piVar7[5];
  iVar6 = (int)uVar4 >> 0xf;
  if (((-1 < iVar6) && ((0 < iVar6 || (0x44 < uVar4)))) &&
     ((iVar6 < 0 || ((iVar6 < 1 && (uVar4 < 0x8c)))))) {
    uVar3 = piVar7[4] / 0xc;
    local_c._0_2_ = uVar4 + uVar3;
    local_c._2_2_ = iVar6 + ((int)uVar3 >> 0xf) + (uint)CARRY2(uVar4,uVar3);
    iVar6 = piVar7[4] % 0xc;
    piVar7[4] = iVar6;
    if (iVar6 < 0) {
      piVar7[4] = iVar6 + 0xc;
      bVar10 = (uint)local_c == 0;
      local_c._0_2_ = (uint)local_c - 1;
      local_c._2_2_ = local_c._2_2_ - (uint)bVar10;
    }
    if (((-1 < local_c._2_2_) && ((0 < local_c._2_2_ || (0x44 < (uint)local_c)))) &&
       ((local_c._2_2_ < 0 || ((local_c._2_2_ < 1 && ((uint)local_c < 0x8c)))))) {
      local_10._0_2_ = *(uint *)(piVar7[4] * 2 + 0x752);
      local_10._2_2_ = (int)(uint)local_10 >> 0xf;
      if ((((uint)local_c & 3) == 0) && (1 < piVar7[4])) {
        bVar10 = 0xfffe < (uint)local_10;
        local_10._0_2_ = (uint)local_10 + 1;
        local_10._2_2_ = local_10._2_2_ + (uint)bVar10;
      }
      FUN_1028_8b2e();
      local_14 = FUN_1028_a050(DAT_1038_0782,DAT_1038_0784,0xe10,0);
      uVar13 = 0;
      uVar12 = 0x3c;
      lVar11 = FUN_1028_a01e((uint)local_c,local_c._2_2_,0x16d,0);
      local_18 = FUN_1028_9f84(DAT_1038_0782,DAT_1038_0784,0xe10,0);
      lVar11 = lVar11 + piVar7[3] + CONCAT22(local_10._2_2_,(uint)local_10);
      uVar4 = (uint)lVar11;
      uVar3 = uVar4 + 0x9c21;
      uVar8 = (uint)local_c - 1 & 0xfffc;
      uVar5 = uVar3 * 4 + uVar8;
      iVar6 = ((((int)((ulong)lVar11 >> 0x10) - (uint)(uVar4 < 0x63df)) * 2 |
               (uint)CARRY2(uVar3,uVar3)) << 1 | (uint)CARRY2(uVar3 * 2,uVar3 * 2)) +
              (local_c._2_2_ - (uint)((uint)local_c == 0)) + (uint)CARRY2(uVar3 * 4,uVar8);
      uVar4 = piVar7[2];
      local_18 = local_18 +
                 CONCAT22((((iVar6 * 2 | (uint)CARRY2(uVar5,uVar5)) + iVar6 +
                           (uint)CARRY2(uVar5 * 2,uVar5)) * 2 | (uint)CARRY2(uVar5 * 3,uVar5 * 3)) +
                          ((int)uVar4 >> 0xf) + (uint)CARRY2(uVar5 * 6,uVar4),uVar5 * 6 + uVar4);
      local_c = FUN_1028_a01e(local_18,uVar12,uVar13);
      lVar11 = FUN_1028_9f84(local_c,local_18);
      if (lVar11 == 0x3c) {
        iVar6 = piVar7[1];
        local_10 = local_c + iVar6;
        if ((((local_c < 0) || (iVar6 < 0)) || (-1 < local_10)) &&
           (((-1 < local_c || (-1 < iVar6)) || (local_10 < 0)))) {
          lVar11 = FUN_1028_9f84(local_14,0x3c,0);
          local_18 = lVar11 + local_10;
          if (((local_10 < 0) || (lVar11 < 0)) || (-1 < local_18)) {
            if (local_10 < 0) {
              FUN_1028_9f84(local_14,0x3c,0);
              if ((extraout_DX < 0) && (-1 < local_18)) {
                return 0xffff;
              }
            }
            FUN_1028_9f62(&local_14,unaff_SS,0x3c,0);
            lVar11 = FUN_1028_a01e(local_18,0x3c,0);
            local_c = lVar11;
            lVar11 = FUN_1028_9f84(lVar11,local_18);
            if (lVar11 == 0x3c) {
              iVar6 = *param_1;
              local_10 = local_c + iVar6;
              if ((((local_c < 0) || (iVar6 < 0)) || (-1 < local_10)) &&
                 (((-1 < local_c || (-1 < iVar6)) || (local_10 < 0)))) {
                local_18 = local_14 + local_c + iVar6;
                uVar4 = (uint)((ulong)local_18 >> 0x10);
                if ((((local_10 < 0) || (local_14 < 0)) || (-1 < local_18)) &&
                   ((((-1 < local_10 || (-1 < local_14)) || (local_18 < 0)) && (-1 < local_18)))) {
                  local_8 = (int *)FUN_1028_896e(&local_18);
                  uVar3 = uVar4 | (uint)local_8;
                  if (uVar3 != 0) {
                    uStack_6 = uVar4;
                    if ((0 < piVar7[8]) || ((piVar7[8] < 0 && (0 < local_8[8])))) {
                      bVar10 = (uint)local_18 < 0xe10;
                      local_18._0_2_ = (uint)local_18 - 0xe10;
                      local_18._2_2_ = local_18._2_2_ - (uint)bVar10;
                      if (local_18._2_2_ < 0) {
                        return 0xffff;
                      }
                      local_8 = (int *)FUN_1028_896e(&local_18);
                      uStack_6 = uVar3;
                    }
                    for (iVar6 = 9; iVar6 != 0; iVar6 = iVar6 + -1) {
                      piVar2 = piVar7;
                      piVar7 = piVar7 + 1;
                      piVar1 = local_8;
                      local_8 = local_8 + 1;
                      *piVar2 = *piVar1;
                    }
                    return (uint)local_18;
                  }
                }
              }
            }
          }
        }
      }
    }
  }
  return 0xffff;
}



// ==== 1028:91b6  FUN_1028_91b6 ====

int __cdecl16far FUN_1028_91b6(char *param_1,uint param_2,char *param_3,undefined2 *param_4)

{
  byte bVar1;
  int iVar2;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined4 local_12;
  int local_e;
  int local_c;
  uint local_a;
  int local_8;
  undefined2 local_6;
  undefined2 local_4;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  local_4 = 0x1038;
  local_a = param_2;
  local_8 = DAT_1038_08a8;
  local_6 = DAT_1038_08aa;
LAB_1028_91d4:
  while( true ) {
    if ((local_a == 0) || (*param_3 == '\0')) {
      if (local_a == 0) {
        iVar2 = 0;
      }
      else {
        *param_1 = '\0';
        iVar2 = param_2 - local_a;
      }
      return iVar2;
    }
    if (*param_3 == '%') break;
    *param_1 = *param_3;
    param_3 = (char *)CONCAT22(param_3._2_2_,(char *)param_3 + 1);
    param_1 = (char *)CONCAT22(param_1._2_2_,(char *)param_1 + 1);
    local_a = local_a - 1;
  }
  local_12 = (byte *)CONCAT22(param_3._2_2_,(char *)param_3 + 1);
  param_3 = (char *)CONCAT22(param_3._2_2_,(char *)param_3 + 2);
  bVar1 = *local_12;
  if (bVar1 != 0x7a) goto LAB_1028_9570;
  goto LAB_1028_9526;
LAB_1028_9570:
  if (bVar1 < 0x7b) {
    if (bVar1 == 0x25) {
      *param_1 = '%';
      param_1 = (char *)CONCAT22(param_1._2_2_,(char *)param_1 + 1);
      local_a = local_a - 1;
    }
    else if (bVar1 == 0x41) {
      FUN_1028_9670(&local_a,unaff_SS,&param_1,unaff_SS,
                    ((undefined2 *)param_4)[6] * 10 + local_8 + 0x1c,local_6);
    }
    else if (bVar1 == 0x42) {
      FUN_1028_9670(&local_a,unaff_SS,&param_1,unaff_SS,
                    ((undefined2 *)param_4)[4] * 10 + local_8 + 0x92,local_6);
    }
    else if (bVar1 == 0x48) {
      FUN_1028_96b7(&local_a,unaff_SS,&param_1,unaff_SS,2,((undefined2 *)param_4)[2]);
    }
    else if (bVar1 == 0x49) {
      local_c = (int)((undefined2 *)param_4)[2] % 0xc;
      if (local_c == 0) {
        local_c = 0xc;
      }
      FUN_1028_96b7(&local_a,unaff_SS,&param_1,unaff_SS,2,local_c);
    }
    else if (bVar1 == 0x4d) {
      FUN_1028_96b7(&local_a,unaff_SS,&param_1,unaff_SS,2,((undefined2 *)param_4)[1]);
    }
    else if (bVar1 == 0x53) {
      FUN_1028_96b7(&local_a,unaff_SS,&param_1,unaff_SS,2,*param_4);
    }
    else {
      if (bVar1 == 0x55) {
        local_e = ((undefined2 *)param_4)[6];
      }
      else {
        if (bVar1 != 0x57) {
          if (bVar1 == 0x58) {
            FUN_1028_972e(&local_a,unaff_SS,&param_1,unaff_SS,(undefined2 *)param_4,param_4._2_2_);
          }
          else if (bVar1 == 0x59) {
            FUN_1028_96b7(&local_a,unaff_SS,&param_1,unaff_SS,4,
                          (int)((undefined2 *)param_4)[5] % 100 +
                          ((int)((undefined2 *)param_4)[5] / 100 + 0x13) * 100);
          }
          else if (bVar1 == 0x5a) {
LAB_1028_9526:
            FUN_1028_8b2e();
            iVar2 = (uint)(((undefined2 *)param_4)[8] != 0) * 4;
            FUN_1028_9670(&local_a,unaff_SS,&param_1,unaff_SS,*(undefined2 *)(iVar2 + 0x790),
                          *(undefined2 *)(iVar2 + 0x792));
          }
          else if (bVar1 == 0x61) {
            FUN_1028_9670(&local_a,unaff_SS,&param_1,unaff_SS,
                          ((undefined2 *)param_4)[6] * 4 + local_8,local_6);
          }
          else if (bVar1 == 0x62) {
            FUN_1028_9670(&local_a,unaff_SS,&param_1,unaff_SS,
                          ((undefined2 *)param_4)[4] * 4 + local_8 + 0x62,local_6);
          }
          else if (bVar1 == 99) {
            if (local_a < 0x12) {
              local_a = 0;
            }
            else {
              FUN_1028_97cc(&local_a,unaff_SS,&param_1,unaff_SS,(undefined2 *)param_4,param_4._2_2_)
              ;
              *param_1 = ' ';
              param_1 = (char *)CONCAT22(param_1._2_2_,(char *)param_1 + 1);
              local_a = local_a - 1;
              FUN_1028_972e(&local_a,unaff_SS,&param_1,unaff_SS,(undefined2 *)param_4,param_4._2_2_)
              ;
            }
          }
          else if (bVar1 == 100) {
            FUN_1028_96b7(&local_a,unaff_SS,&param_1,unaff_SS,2,((undefined2 *)param_4)[3]);
          }
          else if (bVar1 == 0x6a) {
            FUN_1028_96b7(&local_a,unaff_SS,&param_1,unaff_SS,3,((undefined2 *)param_4)[7] + 1);
          }
          else if (bVar1 == 0x6d) {
            FUN_1028_96b7(&local_a,unaff_SS,&param_1,unaff_SS,2,((undefined2 *)param_4)[4] + 1);
          }
          else if (bVar1 == 0x70) {
            if ((int)((undefined2 *)param_4)[2] < 0xc) {
              FUN_1028_9670(&local_a,unaff_SS,&param_1,unaff_SS,local_8 + 0x10a,local_6);
            }
            else {
              FUN_1028_9670(&local_a,unaff_SS,&param_1,unaff_SS,local_8 + 0x10d,local_6);
            }
          }
          else if (bVar1 == 0x77) {
            FUN_1028_96b7(&local_a,unaff_SS,&param_1,unaff_SS,1,((undefined2 *)param_4)[6]);
          }
          else if (bVar1 == 0x78) {
            FUN_1028_97cc(&local_a,unaff_SS,&param_1,unaff_SS,(undefined2 *)param_4,param_4._2_2_);
          }
          else if (bVar1 == 0x79) {
            FUN_1028_96b7(&local_a,unaff_SS,&param_1,unaff_SS,2,
                          (int)((undefined2 *)param_4)[5] % 100);
          }
          goto LAB_1028_91d4;
        }
        if (((undefined2 *)param_4)[6] == 0) {
          local_e = 6;
        }
        else {
          local_e = ((undefined2 *)param_4)[6] + -1;
        }
      }
      if ((int)((undefined2 *)param_4)[7] < local_e) {
        local_c = 0;
      }
      else {
        local_c = (int)((undefined2 *)param_4)[7] / 7;
        if (local_e <= (int)((undefined2 *)param_4)[7] % 7) {
          local_c = local_c + 1;
        }
      }
      FUN_1028_96b7(&local_a,unaff_SS,&param_1,unaff_SS,2,local_c);
    }
  }
  goto LAB_1028_91d4;
}



// ==== 1028:9670  FUN_1028_9670 ====

void FUN_1028_9670(int *param_1,int *param_2,char *param_3)

{
  while ((*param_1 != 0 && (*param_3 != '\0'))) {
    **(char **)param_2 = *param_3;
    param_3 = (char *)CONCAT22(param_3._2_2_,(char *)param_3 + 1);
    *param_2 = *param_2 + 1;
    *param_1 = *param_1 + -1;
  }
  return;
}



// ==== 1028:96b7  FUN_1028_96b7 ====

void FUN_1028_96b7(uint *param_1,int *param_2,uint param_3,int param_4)

{
  int local_4;
  
  local_4 = 0;
  if (param_3 < *param_1) {
    while (param_3 = param_3 - 1, param_3 != 0xffff) {
      *(char *)((int)*(undefined4 *)param_2 + param_3) = (char)(param_4 % 10) + '0';
      param_4 = param_4 / 10;
      local_4 = local_4 + 1;
    }
    *param_2 = *param_2 + local_4;
    *param_1 = *param_1 - local_4;
  }
  else {
    *param_1 = 0;
  }
  return;
}



// ==== 1028:972e  FUN_1028_972e ====

void FUN_1028_972e(uint *param_1,int *param_2,undefined2 *param_3)

{
  undefined1 *puVar1;
  undefined2 uVar2;
  
  if (*param_1 < 9) {
    *param_1 = 0;
  }
  else {
    uVar2 = (undefined2)((ulong)param_3 >> 0x10);
    FUN_1028_96b7((uint *)param_1,param_1._2_2_,(int *)param_2,param_2._2_2_,2,
                  ((undefined2 *)param_3)[2]);
    puVar1 = (undefined1 *)*param_2;
    *param_2 = *param_2 + 1;
    *puVar1 = 0x3a;
    FUN_1028_96b7((uint *)param_1,param_1._2_2_,(int *)param_2,param_2._2_2_,2,
                  ((undefined2 *)param_3)[1]);
    puVar1 = (undefined1 *)*param_2;
    *param_2 = *param_2 + 1;
    *puVar1 = 0x3a;
    FUN_1028_96b7((uint *)param_1,param_1._2_2_,(int *)param_2,param_2._2_2_,2,*param_3);
    *param_1 = *param_1 - 2;
  }
  return;
}



// ==== 1028:97cc  FUN_1028_97cc ====

void FUN_1028_97cc(uint *param_1,int *param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  int iVar2;
  undefined2 uVar3;
  
  if (*param_1 < 9) {
    *param_1 = 0;
  }
  else {
    uVar3 = (undefined2)((ulong)param_3 >> 0x10);
    iVar2 = (int)param_3;
    FUN_1028_96b7((uint *)param_1,param_1._2_2_,(int *)param_2,param_2._2_2_,2,
                  *(int *)(iVar2 + 8) + 1);
    puVar1 = (undefined1 *)*param_2;
    *param_2 = *param_2 + 1;
    *puVar1 = 0x2f;
    FUN_1028_96b7((uint *)param_1,param_1._2_2_,(int *)param_2,param_2._2_2_,2,
                  *(undefined2 *)(iVar2 + 6));
    puVar1 = (undefined1 *)*param_2;
    *param_2 = *param_2 + 1;
    *puVar1 = 0x2f;
    FUN_1028_96b7((uint *)param_1,param_1._2_2_,(int *)param_2,param_2._2_2_,2,
                  *(int *)(iVar2 + 10) % 100);
    *param_1 = *param_1 - 2;
  }
  return;
}



// ==== 1028:9874  FUN_1028_9874 ====

char * __cdecl16far FUN_1028_9874(char *param_1,char param_2)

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



// ==== 1028:98a6  FUN_1028_98a6 ====

void __cdecl16far FUN_1028_98a6(undefined4 param_1)

{
  int iVar1;
  int in_DX;
  
  iVar1 = FUN_1028_8234((int)param_1,(int)((ulong)param_1 >> 0x10));
  if ((iVar1 + 1 != 0) && (iVar1 = FUN_1028_7e41(iVar1 + 1), iVar1 != 0 || in_DX != 0)) {
    FUN_1028_81f8(iVar1,in_DX);
  }
  return;
}



// ==== 1028:98ec  FUN_1028_98ec ====

char * __cdecl16far FUN_1028_98ec(char *param_1,char param_2)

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



// ==== 1028:9920  FUN_1028_9920 ====

char * __cdecl16far FUN_1028_9920(char *param_1)

{
  char *pcVar1;
  char cVar2;
  int iVar3;
  char *pcVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  bool bVar8;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar5 = (char *)param_1;
  bVar8 = true;
  iVar3 = -1;
  pcVar6 = pcVar5;
  do {
    if (iVar3 == 0) break;
    iVar3 = iVar3 + -1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
    bVar8 = *pcVar1 == '\0';
  } while (!bVar8);
  pcVar4 = pcVar5;
  if (bVar8) {
    if (iVar3 == -2) {
      return pcVar5;
    }
    pcVar6 = pcVar6 + -2;
  }
  else {
    pcVar6 = pcVar6 + -1;
  }
  for (; pcVar4 < pcVar6; pcVar4 = pcVar4 + 1) {
    cVar2 = *pcVar4;
    *pcVar4 = *pcVar6;
    *pcVar6 = cVar2;
    pcVar6 = pcVar6 + -1;
  }
  return pcVar5;
}



// ==== 1028:995e  FUN_1028_995e ====

int __cdecl16far FUN_1028_995e(byte *param_1,byte *param_2)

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
  iVar3 = -1;
  do {
    iVar3 = iVar3 + 1;
    pbVar2 = pbVar5;
    pbVar5 = pbVar5 + 1;
    bVar1 = *pbVar2;
    if (bVar1 == 0) {
      return iVar3;
    }
  } while (('\x01' << (bVar1 & 7) & local_22[bVar1 >> 3]) == 0);
  return iVar3;
}



// ==== 1028:99ba  FUN_1028_99ba ====

byte * __cdecl16far FUN_1028_99ba(byte *param_1,byte *param_2)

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



// ==== 1028:9a18  FUN_1028_9a18 ====

int __cdecl16far FUN_1028_9a18(byte *param_1,byte *param_2)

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
  iVar3 = -1;
  do {
    iVar3 = iVar3 + 1;
    pbVar2 = pbVar5;
    pbVar5 = pbVar5 + 1;
    bVar1 = *pbVar2;
    if (bVar1 == 0) {
      return iVar3;
    }
  } while (('\x01' << (bVar1 & 7) & local_22[bVar1 >> 3]) != 0);
  return iVar3;
}



// ==== 1028:9a74  FUN_1028_9a74 ====

char * __cdecl16far FUN_1028_9a74(char *param_1,char *param_2)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  char *pcVar6;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  bool bVar10;
  
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  bVar10 = true;
  uVar3 = 0xffff;
  pcVar2 = (char *)param_2;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar2;
    pcVar2 = pcVar2 + 1;
    bVar10 = *pcVar1 == '\0';
  } while (!bVar10);
  uVar3 = ~uVar3;
  if (bVar10) {
    uVar3 = uVar3 - 1;
  }
  pcVar2 = (char *)param_1;
  if (uVar3 != 0) {
    uVar3 = uVar3 - 1;
    uVar9 = (undefined2)((ulong)param_1 >> 0x10);
    bVar10 = true;
    uVar4 = 0xffff;
    pcVar7 = pcVar2;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
      bVar10 = *pcVar1 == '\0';
    } while (!bVar10);
    uVar4 = ~uVar4;
    if (bVar10) {
      uVar4 = uVar4 - 1;
    }
    iVar5 = uVar4 - uVar3;
    bVar10 = iVar5 == 0;
    if (uVar4 < uVar3 || bVar10) {
LAB_1028_9ad5:
      pcVar2 = (char *)0x0;
    }
    else {
      do {
        do {
          if (iVar5 == 0) break;
          iVar5 = iVar5 + -1;
          pcVar1 = pcVar2;
          pcVar2 = pcVar2 + 1;
          bVar10 = *param_2 == *pcVar1;
        } while (!bVar10);
        if (!bVar10) goto LAB_1028_9ad5;
        uVar4 = uVar3;
        pcVar7 = pcVar2;
        pcVar6 = (char *)param_2;
        if (uVar3 == 0) break;
        do {
          pcVar6 = pcVar6 + 1;
          if (uVar4 == 0) break;
          uVar4 = uVar4 - 1;
          pcVar1 = pcVar7;
          pcVar7 = pcVar7 + 1;
          bVar10 = *pcVar6 == *pcVar1;
        } while (bVar10);
      } while (!bVar10);
      pcVar2 = pcVar2 + -1;
    }
  }
  return pcVar2;
}



// ==== 1028:9ae0  FUN_1028_9ae0 ====

void __cdecl16far FUN_1028_9ae0(undefined4 param_1)

{
  int iVar1;
  int in_DX;
  
  iVar1 = FUN_1028_a1fe((int)param_1,(int)((ulong)param_1 >> 0x10));
  if ((iVar1 + 1 != 0) && (iVar1 = FUN_1028_7e41(iVar1 + 1), iVar1 != 0 || in_DX != 0)) {
    FUN_1028_a218(iVar1,in_DX);
  }
  return;
}



// ==== 1028:9b26  FUN_1028_9b26 ====

undefined2 * __cdecl16far FUN_1028_9b26(undefined2 *param_1,undefined2 *param_2,uint param_3)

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
    lVar15 = FUN_1028_83e8(puVar10,iVar13,puVar8,iVar14);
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
          iVar14 = iVar14 + 0x88;
        }
        if (puVar12 == (undefined2 *)0x0) {
          iVar13 = iVar13 + 0x88;
        }
      }
    }
    else {
      uVar6 = param_3 - 1;
      puVar9 = (undefined1 *)((int)puVar8 + uVar6);
      if (CARRY2((uint)puVar8,uVar6)) {
        iVar14 = iVar14 + 0x88;
      }
      puVar11 = (undefined1 *)((int)puVar10 + uVar6);
      if (CARRY2((uint)puVar10,uVar6)) {
        iVar13 = iVar13 + 0x88;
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
          iVar14 = iVar14 + -0x88;
        }
        if (puVar11 == (undefined1 *)0xffff) {
          iVar13 = iVar13 + -0x88;
        }
      }
    }
  }
  return puVar10;
}



// ==== 1028:9bf0  FUN_1028_9bf0 ====

undefined2 * __cdecl16far FUN_1028_9bf0(undefined2 *param_1,undefined2 *param_2,int param_3)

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
        iVar8 = iVar8 + 0x88;
      }
      if (puVar6 == (undefined2 *)0x0) {
        iVar7 = iVar7 + 0x88;
      }
    }
  }
  return (undefined2 *)param_1;
}



// ==== 1028:9c4e  FUN_1028_9c4e ====

undefined2 * __cdecl16far FUN_1028_9c4e(undefined2 *param_1,undefined1 param_2,uint param_3)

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



// ==== 1028:9ca3  FUN_1028_9ca3 ====

byte * __cdecl16far FUN_1028_9ca3(void)

{
  ulong uVar1;
  char cVar3;
  byte bVar2;
  int in_AX;
  uint uVar4;
  uint in_CX;
  uint in_DX;
  uint uVar5;
  char in_BL;
  byte *pbVar6;
  byte *unaff_DI;
  byte *pbVar7;
  byte *pbVar8;
  bool bVar9;
  
  pbVar7 = unaff_DI;
  pbVar6 = unaff_DI;
  if (((in_BL != '\0') && (in_CX == 10)) && ((int)in_DX < 0)) {
    pbVar7 = unaff_DI + 1;
    *unaff_DI = 0x2d;
    bVar9 = in_AX != 0;
    in_AX = -in_AX;
    in_DX = -(in_DX + bVar9);
    pbVar6 = pbVar7;
  }
  do {
    uVar5 = 0;
    uVar4 = in_DX;
    if (in_DX != 0) {
      uVar4 = in_DX / in_CX;
      uVar5 = in_DX % in_CX;
    }
    uVar1 = CONCAT22(uVar5,in_AX);
    in_AX = (int)(uVar1 / in_CX);
    cVar3 = (char)(uVar1 % (ulong)in_CX);
    bVar2 = cVar3 + 0x30;
    if (0x39 < bVar2) {
      bVar2 = cVar3 + 0x57;
    }
    pbVar8 = pbVar7 + 1;
    *pbVar7 = bVar2;
    in_DX = uVar4;
    pbVar7 = pbVar8;
  } while (uVar4 != 0 || in_AX != 0);
  *pbVar8 = 0;
  do {
    pbVar8 = pbVar8 + -1;
    LOCK();
    bVar2 = *pbVar8;
    *pbVar8 = *pbVar6;
    UNLOCK();
    *pbVar6 = bVar2;
    pbVar7 = pbVar6 + 2;
    pbVar6 = pbVar6 + 1;
  } while (pbVar7 < pbVar8);
  return unaff_DI;
}



// ==== 1028:9cfa  FUN_1028_9cfa ====

int __cdecl16far FUN_1028_9cfa(uint param_1)

{
  return (param_1 ^ (int)param_1 >> 0xf) - ((int)param_1 >> 0xf);
}



// ==== 1028:9d5a  FUN_1028_9d5a ====

/* WARNING: Removing unreachable block (ram,0x10289d73) */

void FUN_1028_9d5a(void)

{
  code *pcVar1;
  int unaff_BP;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)(0x1038,unaff_BP + 1);
  FUN_1028_71cc();
  return;
}



// ==== 1028:9dea  FUN_1028_9dea ====

/* WARNING: Removing unreachable block (ram,0x10289e03) */
/* WARNING: Removing unreachable block (ram,0x10289e17) */

undefined2 __cdecl16far FUN_1028_9dea(char param_1)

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



// ==== 1028:9e34  FUN_1028_9e34 ====

/* WARNING: Removing unreachable block (ram,0x10289e4d) */

void FUN_1028_9e34(void)

{
  code *pcVar1;
  int unaff_BP;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)(0x1038,unaff_BP + 1);
  FUN_1028_71cc();
  return;
}



// ==== 1028:9e5a  FUN_1028_9e5a ====

/* WARNING: Removing unreachable block (ram,0x10289e72) */

void FUN_1028_9e5a(void)

{
  code *pcVar1;
  int unaff_BP;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)(unaff_BP + 1);
  FUN_1028_71d9();
  return;
}



// ==== 1028:9e7e  FUN_1028_9e7e ====

/* WARNING: Removing unreachable block (ram,0x10289e96) */

void FUN_1028_9e7e(void)

{
  code *pcVar1;
  int unaff_BP;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)(unaff_BP + 1);
  FUN_1028_71d9();
  return;
}



// ==== 1028:9eb0  FUN_1028_9eb0 ====

/* WARNING: Removing unreachable block (ram,0x10289ece) */

void FUN_1028_9eb0(void)

{
  code *pcVar1;
  undefined2 uVar2;
  int unaff_BP;
  bool bVar3;
  undefined2 *in_stack_0000000a;
  
  bVar3 = false;
  pcVar1 = (code *)swi(0x21);
  uVar2 = (*pcVar1)(0x1038,unaff_BP + 1);
  if (!bVar3) {
    *in_stack_0000000a = uVar2;
  }
  FUN_1028_71d9();
  return;
}



// ==== 1028:9eee  FUN_1028_9eee ====

/* WARNING: Removing unreachable block (ram,0x10289f0a) */

void FUN_1028_9eee(void)

{
  code *pcVar1;
  undefined2 uVar2;
  int unaff_BP;
  bool bVar3;
  undefined2 *in_stack_0000000a;
  
  bVar3 = false;
  pcVar1 = (code *)swi(0x21);
  uVar2 = (*pcVar1)(0x1038,unaff_BP + 1);
  if (!bVar3) {
    *in_stack_0000000a = uVar2;
  }
  FUN_1028_71d9();
  return;
}



// ==== 1028:9f20  FUN_1028_9f20 ====

/* WARNING: Removing unreachable block (ram,0x10289f4d) */

void FUN_1028_9f20(void)

{
  code *pcVar1;
  undefined2 uVar2;
  int unaff_BP;
  bool bVar3;
  undefined2 *in_stack_0000000c;
  
  bVar3 = false;
  pcVar1 = (code *)swi(0x21);
  uVar2 = (*pcVar1)(0x1038,unaff_BP + 1);
  if (!bVar3) {
    *in_stack_0000000c = uVar2;
  }
  FUN_1028_71d9();
  return;
}



// ==== 1028:9f62  FUN_1028_9f62 ====

void __stdcall16far FUN_1028_9f62(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  undefined4 uVar3;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  uVar3 = FUN_1028_a050(*param_1,puVar1[1],param_2,param_3);
  puVar1[1] = (int)((ulong)uVar3 >> 0x10);
  *puVar1 = (int)uVar3;
  return;
}



// ==== 1028:9f84  FUN_1028_9f84 ====

undefined4 __stdcall16far FUN_1028_9f84(uint param_1,uint param_2,uint param_3,uint param_4)

{
  ulong uVar1;
  long lVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  bool bVar9;
  char cVar10;
  
  cVar10 = (int)param_2 < 0;
  if ((bool)cVar10) {
    bVar9 = param_1 != 0;
    param_1 = -param_1;
    param_2 = -(uint)bVar9 - param_2;
  }
  if ((int)param_4 < 0) {
    cVar10 = cVar10 + '\x01';
    bVar9 = param_3 != 0;
    param_3 = -param_3;
    param_4 = -(uint)bVar9 - param_4;
  }
  if (param_4 == 0) {
    uVar4 = param_2 / param_3;
    iVar5 = (int)(((ulong)param_2 % (ulong)param_3 << 0x10 | (ulong)param_1) / (ulong)param_3);
  }
  else {
    uVar7 = param_1;
    uVar4 = param_3;
    uVar6 = param_2;
    uVar8 = param_4;
    do {
      uVar3 = uVar8 & 1;
      uVar8 = uVar8 >> 1;
      uVar4 = (uint)(CONCAT12(uVar3 != 0,uVar4) >> 1);
      uVar3 = uVar6 & 1;
      uVar6 = uVar6 >> 1;
      uVar7 = (uint)(CONCAT12(uVar3 != 0,uVar7) >> 1);
    } while (uVar8 != 0);
    uVar1 = CONCAT22(uVar6,uVar7) / (ulong)uVar4;
    iVar5 = (int)uVar1;
    lVar2 = (ulong)param_3 * (uVar1 & 0xffff);
    uVar4 = (uint)((ulong)lVar2 >> 0x10);
    uVar7 = uVar4 + iVar5 * param_4;
    if (((CARRY2(uVar4,iVar5 * param_4)) || (param_2 < uVar7)) ||
       ((param_2 <= uVar7 && (param_1 < (uint)lVar2)))) {
      iVar5 = iVar5 + -1;
    }
    uVar4 = 0;
  }
  if (cVar10 == '\x01') {
    bVar9 = iVar5 != 0;
    iVar5 = -iVar5;
    uVar4 = -(uint)bVar9 - uVar4;
  }
  return CONCAT22(uVar4,iVar5);
}



// ==== 1028:a01e  FUN_1028_a01e ====

long __stdcall16far FUN_1028_a01e(uint param_1,int param_2,uint param_3,int param_4)

{
  if (param_4 == 0 && param_2 == 0) {
    return (ulong)param_1 * (ulong)param_3;
  }
  return CONCAT22((int)((ulong)param_1 * (ulong)param_3 >> 0x10) +
                  param_2 * param_3 + param_1 * param_4,(int)((ulong)param_1 * (ulong)param_3));
}



// ==== 1028:a050  FUN_1028_a050 ====

undefined4 __stdcall16far FUN_1028_a050(uint param_1,uint param_2,uint param_3,uint param_4)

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
    if ((int)(uVar10 - 1) < 0) goto LAB_1028_a0ea;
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
    if (-1 < (int)(uVar10 - 1)) goto LAB_1028_a0ea;
  }
  bVar12 = iVar6 != 0;
  iVar6 = -iVar6;
  iVar7 = -(uint)bVar12 - iVar7;
LAB_1028_a0ea:
  return CONCAT22(iVar7,iVar6);
}



// ==== 1028:a0f0  FUN_1028_a0f0 ====

void __cdecl16far FUN_1028_a0f0(void)

{
  uint in_CX;
  uint uVar1;
  
  for (uVar1 = in_CX & 0xff; uVar1 != 0; uVar1 = uVar1 - 1) {
  }
  return;
}



// ==== 1028:a0fc  FUN_1028_a0fc ====

void __cdecl16far FUN_1028_a0fc(void)

{
  uint in_CX;
  uint uVar1;
  
  for (uVar1 = in_CX & 0xff; uVar1 != 0; uVar1 = uVar1 - 1) {
  }
  return;
}



// ==== 1028:a108  FUN_1028_a108 ====

uint __cdecl16far FUN_1028_a108(byte *param_1,byte *param_2,uint param_3)

{
  byte *pbVar1;
  byte *pbVar2;
  uint uVar3;
  uint uVar4;
  byte *pbVar5;
  byte *pbVar6;
  int iVar7;
  int iVar8;
  bool bVar9;
  bool bVar10;
  
  if (param_3 == 0) {
    return 0;
  }
  iVar8 = (int)((ulong)param_1 >> 0x10);
  pbVar5 = (byte *)param_1;
  iVar7 = (int)((ulong)param_2 >> 0x10);
  pbVar6 = (byte *)param_2;
  do {
    uVar3 = ~(uint)pbVar6;
    uVar3 = ((param_3 - 1) - uVar3 & -(uint)(param_3 - 1 < uVar3)) + uVar3;
    uVar4 = ~(uint)pbVar5;
    uVar3 = (uVar3 - uVar4 & -(uint)(uVar3 < uVar4)) + uVar4 + 1;
    bVar9 = param_3 < uVar3;
    param_3 = param_3 - uVar3;
    bVar10 = param_3 == 0;
    do {
      if (uVar3 == 0) break;
      uVar3 = uVar3 - 1;
      pbVar2 = pbVar6;
      pbVar6 = pbVar6 + 1;
      pbVar1 = pbVar5;
      pbVar5 = pbVar5 + 1;
      bVar9 = *pbVar1 < *pbVar2;
      bVar10 = *pbVar1 == *pbVar2;
    } while (bVar10);
    if (!bVar10) {
      return (1 - (uint)bVar9) - (uint)(bVar9 != 0);
    }
    if (param_3 == 0) {
      return uVar3;
    }
    if (pbVar5 == (byte *)0x0) {
      iVar8 = iVar8 + 0x88;
    }
    if (pbVar6 == (byte *)0x0) {
      iVar7 = iVar7 + 0x88;
    }
  } while( true );
}



// ==== 1028:a164  FUN_1028_a164 ====

undefined2 * __cdecl16far FUN_1028_a164(undefined2 *param_1,undefined2 *param_2,int param_3)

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
        iVar8 = iVar8 + 0x88;
      }
      if (puVar6 == (undefined2 *)0x0) {
        iVar7 = iVar7 + 0x88;
      }
    }
  }
  return (undefined2 *)param_1;
}



// ==== 1028:a1c2  FUN_1028_a1c2 ====

uint __cdecl16far FUN_1028_a1c2(char *param_1,char *param_2,int param_3)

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



// ==== 1028:a1fe  FUN_1028_a1fe ====

uint __cdecl16far FUN_1028_a1fe(char *param_1)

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



// ==== 1028:a218  FUN_1028_a218 ====

void __cdecl16far FUN_1028_a218(char *param_1,char *param_2)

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



// ==== 1028:a254  FUN_1028_a254 ====

void __stdcall16far
FUN_1028_a254(code *param_1,undefined2 param_2,int param_3,undefined2 param_4,undefined2 param_5,
             undefined2 param_6)

{
  int iVar1;
  
  iVar1 = param_3;
  while (iVar1 = iVar1 + -1, -1 < iVar1) {
    (*param_1)();
  }
  return;
}



// ==== 1028:a27e  FUN_1028_a27e ====

void __cdecl16near FUN_1028_a27e(void)

{
  return;
}



// ==== 1028:a283  FUN_1028_a283 ====

void FUN_1028_a283(void)

{
  FUN_1028_70e8();
  return;
}



// ==== 1028:a28a  FUN_1028_a28a ====

uint __cdecl16far FUN_1028_a28a(undefined4 param_1)

{
  return *(uint *)((int)param_1 + -2) & 0xfffe;
}



// ==== 1028:a2a6  FUN_1028_a2a6 ====

undefined2 __cdecl16far FUN_1028_a2a6(undefined2 param_1)

{
  undefined1 in_CF;
  
  FUN_1028_a3a8(0x1038);
  if (((bool)in_CF) || (FUN_1028_a2e0(), (bool)in_CF)) {
    param_1 = 0;
  }
  return param_1;
}



// ==== 1028:a2e0  FUN_1028_a2e0 ====

void __cdecl16near FUN_1028_a2e0(void)

{
  uint uVar1;
  bool bVar2;
  uint uVar3;
  uint in_CX;
  uint uVar4;
  int in_BX;
  uint *unaff_SI;
  uint *puVar5;
  uint *puVar6;
  uint *puVar7;
  bool bVar8;
  
  bVar2 = false;
  if (in_CX + 1 != 0) {
    in_CX = in_CX + 1 & 0xfffe;
  }
  puVar5 = unaff_SI + -1;
  uVar1 = *puVar5;
  uVar4 = uVar1 & 0xfffe;
  *puVar5 = uVar4;
  uVar3 = uVar4;
  puVar6 = unaff_SI;
LAB_1028_a303:
  do {
    if (in_CX <= uVar4) {
      if (uVar4 == in_CX) {
        puVar7 = (uint *)((int)unaff_SI + in_CX);
      }
      else {
        puVar7 = puVar5;
        if (!bVar2) {
          *puVar5 = in_CX;
          puVar7 = (uint *)((int)unaff_SI + in_CX);
          if (CARRY2((uint)unaff_SI,in_CX)) {
            return;
          }
          *puVar7 = (uVar4 - in_CX) - 1;
        }
      }
LAB_1028_a388:
      *puVar5 = *puVar5 & 0xfffe;
      *puVar5 = *puVar5 | uVar1 & 1;
      if ((puVar5 < (uint *)*(undefined2 *)(in_BX + 10)) &&
         ((uint *)*(undefined2 *)(in_BX + 10) < puVar7)) {
        *(undefined2 *)(in_BX + 10) = puVar5;
      }
      return;
    }
    puVar7 = (uint *)((int)puVar6 + uVar3);
    if (CARRY2((uint)puVar6,uVar3)) {
      return;
    }
    uVar3 = *puVar7;
    if ((uVar3 & 1) == 0) {
      if ((uVar3 != 0xfffe) || ((*(byte *)(in_BX + 2) & 1) == 0)) {
LAB_1028_a35e:
        goto LAB_1028_a388;
      }
      if (CARRY2((uint)(unaff_SI + 1),in_CX)) {
        bVar2 = true;
        in_CX = -(int)(unaff_SI + 1);
      }
      *puVar5 = *puVar5 + 1;
      bVar8 = puVar5 < (uint *)*(undefined2 *)(in_BX + 10);
      if (bVar8) {
        *(undefined2 *)(in_BX + 10) = puVar5;
      }
      while (FUN_1028_7fce(), bVar8) {
        bVar2 = true;
        if (in_CX < 0x10) goto LAB_1028_a35e;
        uVar3 = (uint)((in_CX & 1) != 0);
        bVar8 = CARRY2(in_CX >> 1,uVar3);
        in_CX = (in_CX >> 1) + uVar3;
      }
      *puVar5 = *puVar5 - 1;
      uVar3 = uVar4;
      puVar6 = unaff_SI;
      goto LAB_1028_a303;
    }
    uVar4 = uVar4 + uVar3 + 1;
    *puVar5 = uVar4;
    uVar3 = uVar3 - 1;
    puVar6 = puVar7 + 1;
  } while( true );
}



// ==== 1028:a3a8  FUN_1028_a3a8 ====

void __cdecl16near FUN_1028_a3a8(void)

{
  undefined4 *puVar1;
  int in_AX;
  undefined4 *in_BX;
  int iVar2;
  int iVar3;
  
  if ((in_AX != 0) && (in_AX != *(int *)((int)in_BX + 6))) {
    iVar2 = (int)*in_BX;
    for (iVar3 = (int)((ulong)*in_BX >> 0x10); (iVar3 != 0 && (in_AX != iVar3));
        iVar3 = (int)((ulong)*puVar1 >> 0x10)) {
      puVar1 = (undefined4 *)(iVar2 + 0xe);
      iVar2 = (int)*puVar1;
    }
  }
  return;
}



// ==== 1028:a3d2  FUN_1028_a3d2 ====

undefined2 __cdecl16far FUN_1028_a3d2(undefined2 param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  
  puVar2 = DAT_1038_08ae;
  uVar3 = 0xffff;
  if (DAT_1038_08ae != (undefined2 *)0x1cf4) {
    puVar1 = DAT_1038_08ae + 1;
    DAT_1038_08ae = DAT_1038_08ae + 2;
    *puVar1 = param_2;
    *puVar2 = param_1;
    uVar3 = 0;
  }
  return uVar3;
}



// ==== 1028:a410  FUN_1028_a410 ====

void __stdcall16far FUN_1028_a410(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_79d0(param_1,param_2);
  return;
}



// ==== 1028:a432  FUN_1028_a432 ====

void __stdcall16far FUN_1028_a432(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1010_d2d2(param_1,param_2);
  return;
}



// ==== 1028:a454  FUN_1028_a454 ====

undefined2 * __stdcall16far FUN_1028_a454(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1008_a1d0((undefined2 *)param_1,param_1._2_2_,0,0);
  *param_1 = 0xa48e;
  ((undefined2 *)param_1)[1] = 0x1028;
  return param_1;
}


