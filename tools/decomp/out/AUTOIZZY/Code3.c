// Decompiled by Ghidra from AUTOIZZY.EXE, block Code3

// ==== 1010:0114  FUN_1010_0114 ====

void __cdecl16far FUN_1010_0114(void)

{
  FUN_1008_06f4(0x117c,0x10a,0x1038);
  return;
}



// ==== 1010:0130  FUN_1010_0130 ====

undefined4 __stdcall16far FUN_1010_0130(void)

{
  FUN_1028_6e40();
  return 0x1038010a;
}



// ==== 1010:0184  FUN_1010_0184 ====

undefined2 * __stdcall16far FUN_1010_0184(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xaba4;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[2] = 0;
  ((undefined2 *)param_1)[3] = 0;
  ((undefined2 *)param_1)[6] = 0;
  ((undefined2 *)param_1)[5] = 0;
  ((undefined2 *)param_1)[4] = 0;
  return param_1;
}



// ==== 1010:01e2  FUN_1010_01e2 ====

void __stdcall16far FUN_1010_01e2(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xaba4;
  puVar1[1] = 0x1028;
  FUN_1008_0388(0x35,0xc,(undefined2 *)&DAT_1038_1010,puVar1,uVar2);
  FUN_1008_094c(puVar1[2],puVar1[3]);
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1010:0246  FUN_1010_0246 ====

/* WARNING: Removing unreachable block (ram,0x1010040f) */
/* WARNING: Removing unreachable block (ram,0x10100311) */

void __stdcall16far FUN_1010_0246(undefined4 param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  int iVar2;
  int extraout_DX;
  int iVar3;
  int extraout_DX_00;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x3c,0xc,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_3 < 0) {
    FUN_1000_3dd2(0x3d,0xc,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 != -1) {
    *(int *)((int)param_1 + 0xc) = param_2;
  }
  if (param_3 == 0) {
    FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6));
    *(undefined2 *)((int)param_1 + 4) = 0;
    *(undefined2 *)((int)param_1 + 6) = 0;
    *(undefined2 *)((int)param_1 + 10) = 0;
    *(undefined2 *)((int)param_1 + 8) = 0;
  }
  else if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    iVar2 = param_3 >> 0xf;
    if (param_3 < 0 && -1 < iVar2) {
      FUN_1000_3dd2(0x4d,0xc,(undefined2 *)&DAT_1038_1010);
      iVar2 = extraout_DX;
    }
    uVar1 = FUN_1008_08c4(param_3,0xc,(undefined2 *)&DAT_1038_1010,0x4f);
    *(undefined2 *)((int)param_1 + 4) = uVar1;
    *(int *)((int)param_1 + 6) = iVar2;
    FUN_1028_9c4e(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6),0,param_3);
    *(int *)((int)param_1 + 10) = param_3;
    *(int *)((int)param_1 + 8) = param_3;
  }
  else if (*(int *)((int)param_1 + 10) < param_3) {
    if (param_3 < *(int *)((int)param_1 + 10) + *(int *)((int)param_1 + 0xc)) {
      iVar2 = *(int *)((int)param_1 + 10) + *(int *)((int)param_1 + 0xc);
    }
    else {
      iVar2 = param_3;
    }
    iVar3 = iVar2 >> 0xf;
    if (iVar2 < 0 && -1 < iVar3) {
      FUN_1000_3dd2(0x6c,0xc,(undefined2 *)&DAT_1038_1010);
      iVar3 = extraout_DX_00;
    }
    FUN_1008_08c4((undefined2 *)&DAT_1038_1010,0xc,(undefined2 *)&DAT_1038_1010,0x6e);
    FUN_1028_9bf0(*(undefined2 *)((int)param_1 + 8),iVar3,*(undefined2 *)((int)param_1 + 4),
                  *(undefined2 *)((int)param_1 + 6));
    if (param_3 <= *(int *)((int)param_1 + 8)) {
      FUN_1000_3dd2(0x74,0xc,(undefined2 *)&DAT_1038_1010);
    }
    FUN_1028_9c4e((param_3 - *(int *)((int)param_1 + 8)) + *(int *)((int)param_1 + 8),iVar3,0);
    uVar1 = *(undefined2 *)((int)param_1 + 4);
    uVar4 = *(undefined2 *)((int)param_1 + 6);
    FUN_1008_094c();
    *(undefined2 *)((int)param_1 + 4) = uVar4;
    *(int *)((int)param_1 + 6) = iVar3;
    *(int *)((int)param_1 + 8) = param_3;
    *(undefined2 *)((int)param_1 + 10) = uVar1;
  }
  else {
    if (*(int *)((int)param_1 + 8) < param_3) {
      FUN_1028_9c4e(*(int *)((int)param_1 + 4) + *(int *)((int)param_1 + 8),
                    *(undefined2 *)((int)param_1 + 6),0,param_3 - *(int *)((int)param_1 + 8));
    }
    *(int *)((int)param_1 + 8) = param_3;
  }
  return;
}



// ==== 1010:0680  FUN_1010_0680 ====

void __stdcall16far FUN_1010_0680(undefined4 param_1,int param_2,undefined1 param_3,int param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xa8,0xc,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_4 < 0) {
    FUN_1000_3dd2(0xa9,0xc,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 < 1) {
    FUN_1000_3dd2(0xaa,0xc,(undefined2 *)&DAT_1038_1010);
  }
  if (param_4 < *(int *)((int)param_1 + 8)) {
    iVar1 = *(int *)((int)param_1 + 8);
    FUN_1010_0246((int)param_1,param_1._2_2_,0xffff,*(int *)((int)param_1 + 8) + param_2);
    FUN_1028_9b26(*(int *)((int)param_1 + 4) + param_4 + param_2,*(undefined2 *)((int)param_1 + 6),
                  *(int *)((int)param_1 + 4) + param_4,*(undefined2 *)((int)param_1 + 6),
                  iVar1 - param_4);
    FUN_1028_9c4e(*(int *)((int)param_1 + 4) + param_4,*(undefined2 *)((int)param_1 + 6),0,param_2);
  }
  else {
    FUN_1010_0246((int)param_1,param_1._2_2_,0xffff,param_4 + param_2);
  }
  if (*(int *)((int)param_1 + 8) < param_4 + param_2) {
    FUN_1000_3dd2(0xc1,0xc,(undefined2 *)&DAT_1038_1010);
  }
  while (param_2 != 0) {
    *(undefined1 *)(*(int *)((int)param_1 + 4) + param_4) = param_3;
    param_2 = param_2 + -1;
    param_4 = param_4 + 1;
  }
  return;
}



// ==== 1010:07d6  FUN_1010_07d6 ====

void __stdcall16far FUN_1010_07d6(undefined4 param_1,int param_2,int param_3)

{
  int iVar1;
  
  FUN_1028_6e40();
  FUN_1008_0388(200,0xc,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_3 < 0) {
    FUN_1000_3dd2(0xc9,0xc,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 < 0) {
    FUN_1000_3dd2(0xca,0xc,(undefined2 *)&DAT_1038_1010);
  }
  if (*(int *)((int)param_1 + 8) < param_3 + param_2) {
    FUN_1000_3dd2(0xcb,0xc,(undefined2 *)&DAT_1038_1010);
  }
  iVar1 = *(int *)((int)param_1 + 8) - (param_3 + param_2);
  if (iVar1 != 0) {
    FUN_1028_9bf0(*(int *)((int)param_1 + 4) + param_3,*(undefined2 *)((int)param_1 + 6),
                  *(int *)((int)param_1 + 4) + param_3 + param_2,*(undefined2 *)((int)param_1 + 6),
                  iVar1);
  }
  *(int *)((int)param_1 + 8) = *(int *)((int)param_1 + 8) - param_2;
  return;
}



// ==== 1010:08b8  FUN_1010_08b8 ====

void __stdcall16far
FUN_1010_08b8(undefined2 param_1,undefined2 param_2,int param_3,int param_4,int param_5)

{
  undefined1 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  int iVar5;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xd8,0xc,(undefined2 *)&DAT_1038_1010,param_1,param_2);
  if ((param_3 == 0) && (param_4 == 0)) {
    FUN_1000_3dd2(0xd9,0xc,(undefined2 *)&DAT_1038_1010);
  }
  iVar2 = FUN_1008_0282(param_3,param_4,0x10a,0x1038);
  if (iVar2 == 0) {
    FUN_1000_3dd2(0xda,0xc,(undefined2 *)&DAT_1038_1010);
  }
  FUN_1008_0388(0xdb,0xc,(undefined2 *)&DAT_1038_1010,param_3,param_4);
  if (param_5 < 0) {
    FUN_1000_3dd2(0xdc,0xc,(undefined2 *)&DAT_1038_1010);
  }
  iVar2 = FUN_1000_57bc(param_3,param_4);
  if (0 < iVar2) {
    iVar2 = param_5;
    uVar3 = FUN_1000_5820(param_3,param_4,0);
    uVar3 = uVar3 & 0xff;
    uVar4 = FUN_1000_57bc(param_3,param_4);
    FUN_1010_0680(param_1,param_2,uVar4,uVar3,iVar2);
    for (iVar2 = 0; iVar5 = FUN_1000_57bc(param_3,param_4), iVar2 < iVar5; iVar2 = iVar2 + 1) {
      iVar5 = param_5 + iVar2;
      uVar1 = FUN_1000_5820(param_3,param_4,iVar2);
      FUN_1000_5876(param_1,param_2,uVar1,iVar5);
    }
  }
  return;
}



// ==== 1010:0af0  FUN_1010_0af0 ====

void __stdcall16far FUN_1010_0af0(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  uint uVar2;
  undefined4 uVar3;
  undefined2 uVar4;
  int iVar5;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x107,0xc,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  uVar4 = *(undefined2 *)((int)param_1 + 8);
  uVar3 = FUN_1000_388c(param_2,param_3,0xc04,0x1000);
  FUN_1000_3b24(uVar3,uVar4);
  FUN_1000_388c(param_2,param_3,0xc18,0x1000);
  iVar1 = FUN_1000_574e(param_2,param_3);
  if (0 < iVar1) {
    FUN_1000_388c(param_2,param_3,0xc22,0x1000);
    for (iVar1 = 0; iVar1 < *(int *)((int)param_1 + 8); iVar1 = iVar1 + 1) {
      iVar5 = iVar1;
      uVar3 = FUN_1000_388c(param_2,param_3,0xc24,0x1000);
      FUN_1000_3b24(uVar3,iVar5);
      uVar2 = (uint)*(byte *)(*(int *)((int)param_1 + 4) + iVar1);
      uVar3 = FUN_1000_388c(param_2,param_3,0xc28,0x1000);
      FUN_1000_39ba(uVar3,uVar2);
    }
  }
  return;
}



// ==== 1010:0bd8  FUN_1010_0bd8 ====

undefined2 __stdcall16far FUN_1010_0bd8(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_049a((int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    if (*(int *)((int)param_1 + 8) != 0) {
      FUN_1000_3dd2(0x11d,0xc,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) == 0) {
      uVar2 = 0;
    }
    else {
      uVar2 = FUN_1000_3dd2(0x11e,0xc,(undefined2 *)&DAT_1038_1010);
    }
  }
  else {
    if (*(int *)((int)param_1 + 8) < 0) {
      FUN_1000_3dd2(0x122,0xc,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) < 0) {
      FUN_1000_3dd2(0x123,0xc,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) < *(int *)((int)param_1 + 8)) {
      FUN_1000_3dd2(0x124,0xc,(undefined2 *)&DAT_1038_1010);
    }
    iVar1 = FUN_1010_7506(1,*(undefined2 *)((int)param_1 + 10),*(undefined2 *)((int)param_1 + 4),
                          *(undefined2 *)((int)param_1 + 6));
    if (iVar1 == 0) {
      uVar2 = FUN_1000_3dd2(0x125,0xc,(undefined2 *)&DAT_1038_1010);
    }
    else {
      uVar2 = 0;
    }
  }
  return uVar2;
}



// ==== 1010:0cf4  FUN_1010_0cf4 ====

void __cdecl16far FUN_1010_0cf4(void)

{
  FUN_1010_0114();
  return;
}



// ==== 1010:0d06  FUN_1010_0d06 ====

undefined4 __stdcall16far FUN_1010_0d06(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1010_01e2(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1010:0d98  FUN_1010_0d98 ====

void __cdecl16far FUN_1010_0d98(void)

{
  FUN_1008_06f4(0x117e,0x11e,0x1038);
  return;
}



// ==== 1010:0db4  FUN_1010_0db4 ====

undefined4 __stdcall16far FUN_1010_0db4(void)

{
  FUN_1028_6e40();
  return 0x1038011e;
}



// ==== 1010:0e08  FUN_1010_0e08 ====

undefined2 * __stdcall16far FUN_1010_0e08(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xabb8;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[2] = 0;
  ((undefined2 *)param_1)[3] = 0;
  ((undefined2 *)param_1)[6] = 0;
  ((undefined2 *)param_1)[5] = 0;
  ((undefined2 *)param_1)[4] = 0;
  return param_1;
}



// ==== 1010:0e66  FUN_1010_0e66 ====

void __stdcall16far FUN_1010_0e66(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xabb8;
  puVar1[1] = 0x1028;
  FUN_1008_0388(0x35,0x24,(undefined2 *)&DAT_1038_1010,puVar1,uVar2);
  FUN_1008_094c(puVar1[2],puVar1[3]);
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1010:0eca  FUN_1010_0eca ====

/* WARNING: Removing unreachable block (ram,0x101010b3) */
/* WARNING: Removing unreachable block (ram,0x10100f9d) */

void __stdcall16far FUN_1010_0eca(undefined4 param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  int extraout_DX;
  int iVar2;
  int extraout_DX_00;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x3c,0x24,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_3 < 0) {
    FUN_1000_3dd2(0x3d,0x24,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 != -1) {
    *(int *)((int)param_1 + 0xc) = param_2;
  }
  if (param_3 == 0) {
    FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6));
    *(undefined2 *)((int)param_1 + 4) = 0;
    *(undefined2 *)((int)param_1 + 6) = 0;
    *(undefined2 *)((int)param_1 + 10) = 0;
    *(undefined2 *)((int)param_1 + 8) = 0;
  }
  else if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    iVar2 = param_3 >> 0xf;
    FUN_1028_a0f0();
    if (0 < iVar2) {
      FUN_1000_3dd2(0x4d,0x24,(undefined2 *)&DAT_1038_1010);
      iVar2 = extraout_DX;
    }
    uVar1 = FUN_1008_08c4(param_3 << 2,0x24,(undefined2 *)&DAT_1038_1010,0x4f);
    *(undefined2 *)((int)param_1 + 4) = uVar1;
    *(int *)((int)param_1 + 6) = iVar2;
    FUN_1028_9c4e(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6),0,param_3 << 2
                 );
    *(int *)((int)param_1 + 10) = param_3;
    *(int *)((int)param_1 + 8) = param_3;
  }
  else if (*(int *)((int)param_1 + 10) < param_3) {
    if (param_3 < *(int *)((int)param_1 + 10) + *(int *)((int)param_1 + 0xc)) {
      iVar2 = *(int *)((int)param_1 + 10) + *(int *)((int)param_1 + 0xc);
    }
    else {
      iVar2 = param_3;
    }
    iVar2 = iVar2 >> 0xf;
    FUN_1028_a0f0();
    if (0 < iVar2) {
      FUN_1000_3dd2(0x6c,0x24,(undefined2 *)&DAT_1038_1010);
      iVar2 = extraout_DX_00;
    }
    FUN_1008_08c4(0x4040,0x24,(undefined2 *)&DAT_1038_1010,0x6e);
    FUN_1028_9bf0(*(int *)((int)param_1 + 8) << 2,iVar2,*(undefined2 *)((int)param_1 + 4),
                  *(undefined2 *)((int)param_1 + 6));
    if (param_3 <= *(int *)((int)param_1 + 8)) {
      FUN_1000_3dd2(0x74,0x24,(undefined2 *)&DAT_1038_1010);
    }
    FUN_1028_9c4e((param_3 - *(int *)((int)param_1 + 8)) * 4 + *(int *)((int)param_1 + 8) * 4,iVar2,
                  0);
    uVar1 = *(undefined2 *)((int)param_1 + 4);
    uVar3 = *(undefined2 *)((int)param_1 + 6);
    FUN_1008_094c();
    *(undefined2 *)((int)param_1 + 4) = uVar3;
    *(int *)((int)param_1 + 6) = iVar2;
    *(int *)((int)param_1 + 8) = param_3;
    *(undefined2 *)((int)param_1 + 10) = uVar1;
  }
  else {
    if (*(int *)((int)param_1 + 8) < param_3) {
      FUN_1028_9c4e(*(int *)((int)param_1 + 4) + *(int *)((int)param_1 + 8) * 4,
                    *(undefined2 *)((int)param_1 + 6),0,(param_3 - *(int *)((int)param_1 + 8)) * 4);
    }
    *(int *)((int)param_1 + 8) = param_3;
  }
  return;
}



// ==== 1010:1350  FUN_1010_1350 ====

void __stdcall16far
FUN_1010_1350(undefined4 param_1,int param_2,undefined2 param_3,undefined2 param_4,int param_5)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 *puVar3;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xa8,0x24,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_5 < 0) {
    FUN_1000_3dd2(0xa9,0x24,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 < 1) {
    FUN_1000_3dd2(0xaa,0x24,(undefined2 *)&DAT_1038_1010);
  }
  if (param_5 < *(int *)((int)param_1 + 8)) {
    iVar1 = *(int *)((int)param_1 + 8);
    FUN_1010_0eca((int)param_1,param_1._2_2_,0xffff,*(int *)((int)param_1 + 8) + param_2);
    FUN_1028_9b26(*(int *)((int)param_1 + 4) + (param_5 + param_2) * 4,
                  *(undefined2 *)((int)param_1 + 6),*(int *)((int)param_1 + 4) + param_5 * 4,
                  *(undefined2 *)((int)param_1 + 6),(iVar1 - param_5) * 4);
    FUN_1028_9c4e(*(int *)((int)param_1 + 4) + param_5 * 4,*(undefined2 *)((int)param_1 + 6),0,
                  param_2 << 2);
  }
  else {
    FUN_1010_0eca((int)param_1,param_1._2_2_,0xffff,param_5 + param_2);
  }
  if (*(int *)((int)param_1 + 8) < param_5 + param_2) {
    FUN_1000_3dd2(0xc1,0x24,(undefined2 *)&DAT_1038_1010);
  }
  while (param_2 != 0) {
    uVar2 = *(undefined2 *)((int)param_1 + 6);
    puVar3 = (undefined2 *)(*(int *)((int)param_1 + 4) + param_5 * 4);
    *puVar3 = param_3;
    puVar3[1] = param_4;
    param_2 = param_2 + -1;
    param_5 = param_5 + 1;
  }
  return;
}



// ==== 1010:15b4  FUN_1010_15b4 ====

void __stdcall16far
FUN_1010_15b4(undefined2 param_1,undefined2 param_2,int param_3,int param_4,int param_5)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  undefined4 uVar4;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xd8,0x24,(undefined2 *)&DAT_1038_1010,param_1,param_2);
  if ((param_3 == 0) && (param_4 == 0)) {
    FUN_1000_3dd2(0xd9,0x24,(undefined2 *)&DAT_1038_1010);
  }
  iVar1 = FUN_1008_0282(param_3,param_4,0x11e,0x1038);
  if (iVar1 == 0) {
    FUN_1000_3dd2(0xda,0x24,(undefined2 *)&DAT_1038_1010);
  }
  FUN_1008_0388(0xdb,0x24,(undefined2 *)&DAT_1038_1010,param_3,param_4);
  if (param_5 < 0) {
    FUN_1000_3dd2(0xdc,0x24,(undefined2 *)&DAT_1038_1010);
  }
  iVar1 = FUN_1000_5b92(param_3,param_4);
  if (0 < iVar1) {
    iVar1 = param_5;
    uVar4 = FUN_1000_5bf6(param_3,param_4,0);
    uVar2 = FUN_1000_5b92(param_3,param_4);
    FUN_1010_1350(param_1,param_2,uVar2,uVar4,iVar1);
    for (iVar1 = 0; iVar3 = FUN_1000_5b92(param_3,param_4), iVar1 < iVar3; iVar1 = iVar1 + 1) {
      iVar3 = param_5 + iVar1;
      uVar4 = FUN_1000_5bf6(param_3,param_4,iVar1);
      FUN_1000_5c54(param_1,param_2,uVar4,iVar3);
    }
  }
  return;
}



// ==== 1010:17f0  FUN_1010_17f0 ====

void __stdcall16far FUN_1010_17f0(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 *puVar2;
  undefined4 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int iVar6;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x107,0x24,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  uVar5 = *(undefined2 *)((int)param_1 + 8);
  uVar3 = FUN_1000_388c(param_2,param_3,0xc2e,0x1000);
  FUN_1000_3b24(uVar3,uVar5);
  FUN_1000_388c(param_2,param_3,0xc42,0x1000);
  iVar1 = FUN_1000_574e(param_2,param_3);
  if (0 < iVar1) {
    FUN_1000_388c(param_2,param_3,0xc4c,0x1000);
    for (iVar1 = 0; iVar1 < *(int *)((int)param_1 + 8); iVar1 = iVar1 + 1) {
      iVar6 = iVar1;
      uVar3 = FUN_1000_388c(param_2,param_3,0xc4e,0x1000);
      FUN_1000_3b24(uVar3,iVar6);
      puVar2 = (undefined2 *)(*(int *)((int)param_1 + 4) + iVar1 * 4);
      uVar5 = puVar2[1];
      uVar4 = *puVar2;
      uVar3 = FUN_1000_388c(param_2,param_3,0xc52,0x1000);
      FUN_1000_3ada(uVar3,uVar4,uVar5);
    }
  }
  return;
}



// ==== 1010:18dc  FUN_1010_18dc ====

undefined2 __stdcall16far FUN_1010_18dc(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_049a((int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    if (*(int *)((int)param_1 + 8) != 0) {
      FUN_1000_3dd2(0x11d,0x24,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) == 0) {
      uVar2 = 0;
    }
    else {
      uVar2 = FUN_1000_3dd2(0x11e,0x24,(undefined2 *)&DAT_1038_1010);
    }
  }
  else {
    if (*(int *)((int)param_1 + 8) < 0) {
      FUN_1000_3dd2(0x122,0x24,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) < 0) {
      FUN_1000_3dd2(0x123,0x24,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) < *(int *)((int)param_1 + 8)) {
      FUN_1000_3dd2(0x124,0x24,(undefined2 *)&DAT_1038_1010);
    }
    iVar1 = FUN_1010_7506(1,*(int *)((int)param_1 + 10) << 2,*(undefined2 *)((int)param_1 + 4),
                          *(undefined2 *)((int)param_1 + 6));
    if (iVar1 == 0) {
      uVar2 = FUN_1000_3dd2(0x125,0x24,(undefined2 *)&DAT_1038_1010);
    }
    else {
      uVar2 = 0;
    }
  }
  return uVar2;
}



// ==== 1010:19fc  FUN_1010_19fc ====

void __cdecl16far FUN_1010_19fc(void)

{
  FUN_1010_0d98();
  return;
}



// ==== 1010:1a0e  FUN_1010_1a0e ====

undefined4 __stdcall16far FUN_1010_1a0e(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1010_0e66(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1010:1a52  FUN_1010_1a52 ====

void __cdecl16far FUN_1010_1a52(void)

{
  FUN_1008_06f4(0x1180,0x132,0x1038);
  return;
}



// ==== 1010:1a6e  FUN_1010_1a6e ====

undefined4 __stdcall16far FUN_1010_1a6e(void)

{
  FUN_1028_6e40();
  return 0x10380132;
}



// ==== 1010:1a8a  FUN_1010_1a8a ====

undefined2 * __stdcall16far FUN_1010_1a8a(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xabcc;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[2] = 0;
  ((undefined2 *)param_1)[3] = 0;
  ((undefined2 *)param_1)[6] = 0;
  ((undefined2 *)param_1)[5] = 0;
  ((undefined2 *)param_1)[4] = 0;
  return param_1;
}



// ==== 1010:1ae8  FUN_1010_1ae8 ====

void __stdcall16far FUN_1010_1ae8(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xabcc;
  puVar1[1] = 0x1028;
  FUN_1008_0388(0x35,0x3a,(undefined2 *)&DAT_1038_1010,puVar1,uVar2);
  FUN_1008_094c(puVar1[2],puVar1[3]);
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1010:1b4c  FUN_1010_1b4c ====

/* WARNING: Removing unreachable block (ram,0x10101d35) */
/* WARNING: Removing unreachable block (ram,0x10101c1f) */

void __stdcall16far FUN_1010_1b4c(undefined4 param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  int extraout_DX;
  int iVar2;
  int extraout_DX_00;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x3c,0x3a,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_3 < 0) {
    FUN_1000_3dd2(0x3d,0x3a,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 != -1) {
    *(int *)((int)param_1 + 0xc) = param_2;
  }
  if (param_3 == 0) {
    FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6));
    *(undefined2 *)((int)param_1 + 4) = 0;
    *(undefined2 *)((int)param_1 + 6) = 0;
    *(undefined2 *)((int)param_1 + 10) = 0;
    *(undefined2 *)((int)param_1 + 8) = 0;
  }
  else if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    iVar2 = param_3 >> 0xf;
    FUN_1028_a0f0();
    if (0 < iVar2) {
      FUN_1000_3dd2(0x4d,0x3a,(undefined2 *)&DAT_1038_1010);
      iVar2 = extraout_DX;
    }
    uVar1 = FUN_1008_08c4(param_3 << 2,0x3a,(undefined2 *)&DAT_1038_1010,0x4f);
    *(undefined2 *)((int)param_1 + 4) = uVar1;
    *(int *)((int)param_1 + 6) = iVar2;
    FUN_1028_9c4e(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6),0,param_3 << 2
                 );
    *(int *)((int)param_1 + 10) = param_3;
    *(int *)((int)param_1 + 8) = param_3;
  }
  else if (*(int *)((int)param_1 + 10) < param_3) {
    if (param_3 < *(int *)((int)param_1 + 10) + *(int *)((int)param_1 + 0xc)) {
      iVar2 = *(int *)((int)param_1 + 10) + *(int *)((int)param_1 + 0xc);
    }
    else {
      iVar2 = param_3;
    }
    iVar2 = iVar2 >> 0xf;
    FUN_1028_a0f0();
    if (0 < iVar2) {
      FUN_1000_3dd2(0x6c,0x3a,(undefined2 *)&DAT_1038_1010);
      iVar2 = extraout_DX_00;
    }
    FUN_1008_08c4(0x4040,0x3a,(undefined2 *)&DAT_1038_1010,0x6e);
    FUN_1028_9bf0(*(int *)((int)param_1 + 8) << 2,iVar2,*(undefined2 *)((int)param_1 + 4),
                  *(undefined2 *)((int)param_1 + 6));
    if (param_3 <= *(int *)((int)param_1 + 8)) {
      FUN_1000_3dd2(0x74,0x3a,(undefined2 *)&DAT_1038_1010);
    }
    FUN_1028_9c4e((param_3 - *(int *)((int)param_1 + 8)) * 4 + *(int *)((int)param_1 + 8) * 4,iVar2,
                  0);
    uVar1 = *(undefined2 *)((int)param_1 + 4);
    uVar3 = *(undefined2 *)((int)param_1 + 6);
    FUN_1008_094c();
    *(undefined2 *)((int)param_1 + 4) = uVar3;
    *(int *)((int)param_1 + 6) = iVar2;
    *(int *)((int)param_1 + 8) = param_3;
    *(undefined2 *)((int)param_1 + 10) = uVar1;
  }
  else {
    if (*(int *)((int)param_1 + 8) < param_3) {
      FUN_1028_9c4e(*(int *)((int)param_1 + 4) + *(int *)((int)param_1 + 8) * 4,
                    *(undefined2 *)((int)param_1 + 6),0,(param_3 - *(int *)((int)param_1 + 8)) * 4);
    }
    *(int *)((int)param_1 + 8) = param_3;
  }
  return;
}



// ==== 1010:1f44  FUN_1010_1f44 ====

void __stdcall16far
FUN_1010_1f44(undefined4 param_1,undefined2 param_2,undefined2 param_3,int param_4)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x9e,0x3a,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_4 < 0) {
    FUN_1000_3dd2(0x9f,0x3a,(undefined2 *)&DAT_1038_1010);
  }
  if (*(int *)((int)param_1 + 8) <= param_4) {
    FUN_1010_1b4c((int)param_1,param_1._2_2_,0xffff,param_4 + 1);
  }
  uVar1 = *(undefined2 *)((int)param_1 + 6);
  puVar2 = (undefined2 *)(*(int *)((int)param_1 + 4) + param_4 * 4);
  *puVar2 = param_2;
  puVar2[1] = param_3;
  return;
}



// ==== 1010:1fd2  FUN_1010_1fd2 ====

void __stdcall16far
FUN_1010_1fd2(undefined4 param_1,int param_2,undefined2 param_3,undefined2 param_4,int param_5)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 *puVar3;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xa8,0x3a,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_5 < 0) {
    FUN_1000_3dd2(0xa9,0x3a,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 < 1) {
    FUN_1000_3dd2(0xaa,0x3a,(undefined2 *)&DAT_1038_1010);
  }
  if (param_5 < *(int *)((int)param_1 + 8)) {
    iVar1 = *(int *)((int)param_1 + 8);
    FUN_1010_1b4c((int)param_1,param_1._2_2_,0xffff,*(int *)((int)param_1 + 8) + param_2);
    FUN_1028_9b26(*(int *)((int)param_1 + 4) + (param_5 + param_2) * 4,
                  *(undefined2 *)((int)param_1 + 6),*(int *)((int)param_1 + 4) + param_5 * 4,
                  *(undefined2 *)((int)param_1 + 6),(iVar1 - param_5) * 4);
    FUN_1028_9c4e(*(int *)((int)param_1 + 4) + param_5 * 4,*(undefined2 *)((int)param_1 + 6),0,
                  param_2 << 2);
  }
  else {
    FUN_1010_1b4c((int)param_1,param_1._2_2_,0xffff,param_5 + param_2);
  }
  if (*(int *)((int)param_1 + 8) < param_5 + param_2) {
    FUN_1000_3dd2(0xc1,0x3a,(undefined2 *)&DAT_1038_1010);
  }
  while (param_2 != 0) {
    uVar2 = *(undefined2 *)((int)param_1 + 6);
    puVar3 = (undefined2 *)(*(int *)((int)param_1 + 4) + param_5 * 4);
    *puVar3 = param_3;
    puVar3[1] = param_4;
    param_2 = param_2 + -1;
    param_5 = param_5 + 1;
  }
  return;
}



// ==== 1010:2236  FUN_1010_2236 ====

void __stdcall16far
FUN_1010_2236(undefined2 param_1,undefined2 param_2,int param_3,int param_4,int param_5)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  undefined4 uVar4;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xd8,0x3a,(undefined2 *)&DAT_1038_1010,param_1,param_2);
  if ((param_3 == 0) && (param_4 == 0)) {
    FUN_1000_3dd2(0xd9,0x3a,(undefined2 *)&DAT_1038_1010);
  }
  iVar1 = FUN_1008_0282(param_3,param_4,0x132,0x1038);
  if (iVar1 == 0) {
    FUN_1000_3dd2(0xda,0x3a,(undefined2 *)&DAT_1038_1010);
  }
  FUN_1008_0388(0xdb,0x3a,(undefined2 *)&DAT_1038_1010,param_3,param_4);
  if (param_5 < 0) {
    FUN_1000_3dd2(0xdc,0x3a,(undefined2 *)&DAT_1038_1010);
  }
  iVar1 = FUN_1000_5f86(param_3,param_4);
  if (0 < iVar1) {
    iVar1 = param_5;
    uVar4 = FUN_1000_5fea(param_3,param_4,0);
    uVar2 = FUN_1000_5f86(param_3,param_4);
    FUN_1010_1fd2(param_1,param_2,uVar2,uVar4,iVar1);
    for (iVar1 = 0; iVar3 = FUN_1000_5f86(param_3,param_4), iVar1 < iVar3; iVar1 = iVar1 + 1) {
      iVar3 = param_5 + iVar1;
      uVar4 = FUN_1000_5fea(param_3,param_4,iVar1);
      FUN_1000_604a(param_1,param_2,uVar4,iVar3);
    }
  }
  return;
}



// ==== 1010:2452  FUN_1010_2452 ====

undefined2 __stdcall16far FUN_1010_2452(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_049a((int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    if (*(int *)((int)param_1 + 8) != 0) {
      FUN_1000_3dd2(0x106,0x3a,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) == 0) {
      uVar2 = 0;
    }
    else {
      uVar2 = FUN_1000_3dd2(0x107,0x3a,(undefined2 *)&DAT_1038_1010);
    }
  }
  else {
    if (*(int *)((int)param_1 + 8) < 0) {
      FUN_1000_3dd2(0x10b,0x3a,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) < 0) {
      FUN_1000_3dd2(0x10c,0x3a,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) < *(int *)((int)param_1 + 8)) {
      FUN_1000_3dd2(0x10d,0x3a,(undefined2 *)&DAT_1038_1010);
    }
    iVar1 = FUN_1010_7506(1,*(int *)((int)param_1 + 10) << 2,*(undefined2 *)((int)param_1 + 4),
                          *(undefined2 *)((int)param_1 + 6));
    if (iVar1 == 0) {
      uVar2 = FUN_1000_3dd2(0x10e,0x3a,(undefined2 *)&DAT_1038_1010);
    }
    else {
      uVar2 = 0;
    }
  }
  return uVar2;
}



// ==== 1010:2572  FUN_1010_2572 ====

void __cdecl16far FUN_1010_2572(void)

{
  FUN_1010_1a52();
  return;
}



// ==== 1010:2584  FUN_1010_2584 ====

undefined4 __stdcall16far FUN_1010_2584(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1010_1ae8(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1010:2616  FUN_1010_2616 ====

void __cdecl16far FUN_1010_2616(void)

{
  FUN_1008_06f4(0x1182,0x146,0x1038);
  return;
}



// ==== 1010:2632  FUN_1010_2632 ====

undefined4 __stdcall16far FUN_1010_2632(void)

{
  FUN_1028_6e40();
  return 0x10380146;
}



// ==== 1010:2686  FUN_1010_2686 ====

undefined2 * __stdcall16far FUN_1010_2686(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 44000;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[2] = 0;
  ((undefined2 *)param_1)[3] = 0;
  ((undefined2 *)param_1)[6] = 0;
  ((undefined2 *)param_1)[5] = 0;
  ((undefined2 *)param_1)[4] = 0;
  return param_1;
}



// ==== 1010:26e4  FUN_1010_26e4 ====

void __stdcall16far FUN_1010_26e4(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 44000;
  puVar1[1] = 0x1028;
  FUN_1008_0388(0x35,0x50,(undefined2 *)&DAT_1038_1010,puVar1,uVar2);
  FUN_1008_094c(puVar1[2],puVar1[3]);
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1010:2748  FUN_1010_2748 ====

/* WARNING: Removing unreachable block (ram,0x10102931) */
/* WARNING: Removing unreachable block (ram,0x1010281b) */

void __stdcall16far FUN_1010_2748(undefined4 param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  int extraout_DX;
  int iVar2;
  int extraout_DX_00;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x3c,0x50,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_3 < 0) {
    FUN_1000_3dd2(0x3d,0x50,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 != -1) {
    *(int *)((int)param_1 + 0xc) = param_2;
  }
  if (param_3 == 0) {
    FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6));
    *(undefined2 *)((int)param_1 + 4) = 0;
    *(undefined2 *)((int)param_1 + 6) = 0;
    *(undefined2 *)((int)param_1 + 10) = 0;
    *(undefined2 *)((int)param_1 + 8) = 0;
  }
  else if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    iVar2 = param_3 >> 0xf;
    FUN_1028_a0f0();
    if (0 < iVar2) {
      FUN_1000_3dd2(0x4d,0x50,(undefined2 *)&DAT_1038_1010);
      iVar2 = extraout_DX;
    }
    uVar1 = FUN_1008_08c4(param_3 << 2,0x50,(undefined2 *)&DAT_1038_1010,0x4f);
    *(undefined2 *)((int)param_1 + 4) = uVar1;
    *(int *)((int)param_1 + 6) = iVar2;
    FUN_1028_9c4e(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6),0,param_3 << 2
                 );
    *(int *)((int)param_1 + 10) = param_3;
    *(int *)((int)param_1 + 8) = param_3;
  }
  else if (*(int *)((int)param_1 + 10) < param_3) {
    if (param_3 < *(int *)((int)param_1 + 10) + *(int *)((int)param_1 + 0xc)) {
      iVar2 = *(int *)((int)param_1 + 10) + *(int *)((int)param_1 + 0xc);
    }
    else {
      iVar2 = param_3;
    }
    iVar2 = iVar2 >> 0xf;
    FUN_1028_a0f0();
    if (0 < iVar2) {
      FUN_1000_3dd2(0x6c,0x50,(undefined2 *)&DAT_1038_1010);
      iVar2 = extraout_DX_00;
    }
    FUN_1008_08c4(0x4040,0x50,(undefined2 *)&DAT_1038_1010,0x6e);
    FUN_1028_9bf0(*(int *)((int)param_1 + 8) << 2,iVar2,*(undefined2 *)((int)param_1 + 4),
                  *(undefined2 *)((int)param_1 + 6));
    if (param_3 <= *(int *)((int)param_1 + 8)) {
      FUN_1000_3dd2(0x74,0x50,(undefined2 *)&DAT_1038_1010);
    }
    FUN_1028_9c4e((param_3 - *(int *)((int)param_1 + 8)) * 4 + *(int *)((int)param_1 + 8) * 4,iVar2,
                  0);
    uVar1 = *(undefined2 *)((int)param_1 + 4);
    uVar3 = *(undefined2 *)((int)param_1 + 6);
    FUN_1008_094c();
    *(undefined2 *)((int)param_1 + 4) = uVar3;
    *(int *)((int)param_1 + 6) = iVar2;
    *(int *)((int)param_1 + 8) = param_3;
    *(undefined2 *)((int)param_1 + 10) = uVar1;
  }
  else {
    if (*(int *)((int)param_1 + 8) < param_3) {
      FUN_1028_9c4e(*(int *)((int)param_1 + 4) + *(int *)((int)param_1 + 8) * 4,
                    *(undefined2 *)((int)param_1 + 6),0,(param_3 - *(int *)((int)param_1 + 8)) * 4);
    }
    *(int *)((int)param_1 + 8) = param_3;
  }
  return;
}



// ==== 1010:2b40  FUN_1010_2b40 ====

void __stdcall16far
FUN_1010_2b40(undefined4 param_1,undefined2 param_2,undefined2 param_3,int param_4)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x9e,0x50,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_4 < 0) {
    FUN_1000_3dd2(0x9f,0x50,(undefined2 *)&DAT_1038_1010);
  }
  if (*(int *)((int)param_1 + 8) <= param_4) {
    FUN_1010_2748((int)param_1,param_1._2_2_,0xffff,param_4 + 1);
  }
  uVar1 = *(undefined2 *)((int)param_1 + 6);
  puVar2 = (undefined2 *)(*(int *)((int)param_1 + 4) + param_4 * 4);
  *puVar2 = param_2;
  puVar2[1] = param_3;
  return;
}



// ==== 1010:2bce  FUN_1010_2bce ====

void __stdcall16far
FUN_1010_2bce(undefined4 param_1,int param_2,undefined2 param_3,undefined2 param_4,int param_5)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 *puVar3;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xa8,0x50,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_5 < 0) {
    FUN_1000_3dd2(0xa9,0x50,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 < 1) {
    FUN_1000_3dd2(0xaa,0x50,(undefined2 *)&DAT_1038_1010);
  }
  if (param_5 < *(int *)((int)param_1 + 8)) {
    iVar1 = *(int *)((int)param_1 + 8);
    FUN_1010_2748((int)param_1,param_1._2_2_,0xffff,*(int *)((int)param_1 + 8) + param_2);
    FUN_1028_9b26(*(int *)((int)param_1 + 4) + (param_5 + param_2) * 4,
                  *(undefined2 *)((int)param_1 + 6),*(int *)((int)param_1 + 4) + param_5 * 4,
                  *(undefined2 *)((int)param_1 + 6),(iVar1 - param_5) * 4);
    FUN_1028_9c4e(*(int *)((int)param_1 + 4) + param_5 * 4,*(undefined2 *)((int)param_1 + 6),0,
                  param_2 << 2);
  }
  else {
    FUN_1010_2748((int)param_1,param_1._2_2_,0xffff,param_5 + param_2);
  }
  if (*(int *)((int)param_1 + 8) < param_5 + param_2) {
    FUN_1000_3dd2(0xc1,0x50,(undefined2 *)&DAT_1038_1010);
  }
  while (param_2 != 0) {
    uVar2 = *(undefined2 *)((int)param_1 + 6);
    puVar3 = (undefined2 *)(*(int *)((int)param_1 + 4) + param_5 * 4);
    *puVar3 = param_3;
    puVar3[1] = param_4;
    param_2 = param_2 + -1;
    param_5 = param_5 + 1;
  }
  return;
}



// ==== 1010:2e32  FUN_1010_2e32 ====

void __stdcall16far
FUN_1010_2e32(undefined2 param_1,undefined2 param_2,int param_3,int param_4,int param_5)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  undefined4 uVar4;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xd8,0x50,(undefined2 *)&DAT_1038_1010,param_1,param_2);
  if ((param_3 == 0) && (param_4 == 0)) {
    FUN_1000_3dd2(0xd9,0x50,(undefined2 *)&DAT_1038_1010);
  }
  iVar1 = FUN_1008_0282(param_3,param_4,0x146,0x1038);
  if (iVar1 == 0) {
    FUN_1000_3dd2(0xda,0x50,(undefined2 *)&DAT_1038_1010);
  }
  FUN_1008_0388(0xdb,0x50,(undefined2 *)&DAT_1038_1010,param_3,param_4);
  if (param_5 < 0) {
    FUN_1000_3dd2(0xdc,0x50,(undefined2 *)&DAT_1038_1010);
  }
  iVar1 = FUN_1000_618e(param_3,param_4);
  if (0 < iVar1) {
    iVar1 = param_5;
    uVar4 = FUN_1000_61f2(param_3,param_4,0);
    uVar2 = FUN_1000_618e(param_3,param_4);
    FUN_1010_2bce(param_1,param_2,uVar2,uVar4,iVar1);
    for (iVar1 = 0; iVar3 = FUN_1000_618e(param_3,param_4), iVar1 < iVar3; iVar1 = iVar1 + 1) {
      iVar3 = param_5 + iVar1;
      uVar4 = FUN_1000_61f2(param_3,param_4,iVar1);
      FUN_1000_6252(param_1,param_2,uVar4,iVar3);
    }
  }
  return;
}



// ==== 1010:306e  FUN_1010_306e ====

void __stdcall16far FUN_1010_306e(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 *puVar2;
  undefined4 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int iVar6;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x107,0x50,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  uVar5 = *(undefined2 *)((int)param_1 + 8);
  uVar3 = FUN_1000_388c(param_2,param_3,0xc80,0x1000);
  FUN_1000_3b24(uVar3,uVar5);
  FUN_1000_388c(param_2,param_3,0xc92,0x1000);
  iVar1 = FUN_1000_574e(param_2,param_3);
  if (0 < iVar1) {
    FUN_1000_388c(param_2,param_3,0xc9c,0x1000);
    for (iVar1 = 0; iVar1 < *(int *)((int)param_1 + 8); iVar1 = iVar1 + 1) {
      iVar6 = iVar1;
      uVar3 = FUN_1000_388c(param_2,param_3,0xc9e,0x1000);
      FUN_1000_3b24(uVar3,iVar6);
      puVar2 = (undefined2 *)(*(int *)((int)param_1 + 4) + iVar1 * 4);
      uVar5 = puVar2[1];
      uVar4 = *puVar2;
      uVar3 = FUN_1000_388c(param_2,param_3,0xca2,0x1000);
      FUN_1000_3b6a(uVar3,uVar4,uVar5);
    }
  }
  return;
}



// ==== 1010:315a  FUN_1010_315a ====

undefined2 __stdcall16far FUN_1010_315a(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_049a((int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    if (*(int *)((int)param_1 + 8) != 0) {
      FUN_1000_3dd2(0x11d,0x50,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) == 0) {
      uVar2 = 0;
    }
    else {
      uVar2 = FUN_1000_3dd2(0x11e,0x50,(undefined2 *)&DAT_1038_1010);
    }
  }
  else {
    if (*(int *)((int)param_1 + 8) < 0) {
      FUN_1000_3dd2(0x122,0x50,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) < 0) {
      FUN_1000_3dd2(0x123,0x50,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) < *(int *)((int)param_1 + 8)) {
      FUN_1000_3dd2(0x124,0x50,(undefined2 *)&DAT_1038_1010);
    }
    iVar1 = FUN_1010_7506(1,*(int *)((int)param_1 + 10) << 2,*(undefined2 *)((int)param_1 + 4),
                          *(undefined2 *)((int)param_1 + 6));
    if (iVar1 == 0) {
      uVar2 = FUN_1000_3dd2(0x125,0x50,(undefined2 *)&DAT_1038_1010);
    }
    else {
      uVar2 = 0;
    }
  }
  return uVar2;
}



// ==== 1010:327a  FUN_1010_327a ====

void __cdecl16far FUN_1010_327a(void)

{
  FUN_1010_2616();
  return;
}



// ==== 1010:328c  FUN_1010_328c ====

undefined4 __stdcall16far FUN_1010_328c(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1010_26e4(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1010:331e  FUN_1010_331e ====

void __cdecl16far FUN_1010_331e(void)

{
  FUN_1008_06f4(0x1184,0x15a,0x1038);
  return;
}



// ==== 1010:333a  FUN_1010_333a ====

undefined4 __stdcall16far FUN_1010_333a(void)

{
  FUN_1028_6e40();
  return 0x1038015a;
}



// ==== 1010:338e  FUN_1010_338e ====

void __cdecl16near FUN_1010_338e(int param_1,undefined2 param_2,int param_3)

{
  FUN_1028_6e40();
  if (param_3 < 0) {
    FUN_1000_3dd2(0x2f,0x6a,(undefined2 *)&DAT_1038_1010);
  }
  while (param_3 != 0) {
    FUN_1010_40f8(param_1,param_2);
    param_1 = param_1 + 8;
    param_3 = param_3 + -1;
  }
  return;
}



// ==== 1010:33e2  FUN_1010_33e2 ====

void __cdecl16near FUN_1010_33e2(int param_1,undefined2 param_2,int param_3)

{
  FUN_1028_6e40();
  if (param_3 < 0) {
    FUN_1000_3dd2(0x3a,0x6a,(undefined2 *)&DAT_1038_1010);
  }
  while (param_3 != 0) {
    FUN_1008_2cb4(param_1,param_2);
    param_1 = param_1 + 8;
    param_3 = param_3 + -1;
  }
  return;
}



// ==== 1010:3492  FUN_1010_3492 ====

void __stdcall16far FUN_1010_3492(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xabf4;
  puVar1[1] = 0x1028;
  FUN_1008_0388(0x4d,0x6a,(undefined2 *)&DAT_1038_1010,puVar1,uVar2);
  FUN_1010_33e2(puVar1[2],puVar1[3],puVar1[4]);
  FUN_1008_094c(puVar1[2],puVar1[3]);
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1010:350e  FUN_1010_350e ====

/* WARNING: Removing unreachable block (ram,0x1010373d) */
/* WARNING: Removing unreachable block (ram,0x101035f9) */

void __stdcall16far FUN_1010_350e(undefined4 param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  int iVar2;
  int extraout_DX;
  int iVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x56,0x6a,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_3 < 0) {
    FUN_1000_3dd2(0x57,0x6a,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 != -1) {
    *(int *)((int)param_1 + 0xc) = param_2;
  }
  if (param_3 == 0) {
    FUN_1010_33e2(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6),
                  *(undefined2 *)((int)param_1 + 8));
    FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6));
    *(undefined2 *)((int)param_1 + 4) = 0;
    *(undefined2 *)((int)param_1 + 6) = 0;
    *(undefined2 *)((int)param_1 + 10) = 0;
    *(undefined2 *)((int)param_1 + 8) = 0;
  }
  else if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    iVar2 = param_3 >> 0xf;
    FUN_1028_a0f0();
    if (0 < iVar2) {
      FUN_1000_3dd2(0x69,0x6a,(undefined2 *)&DAT_1038_1010);
      iVar2 = extraout_DX;
    }
    uVar1 = FUN_1008_08c4(param_3 << 3,0x6a,(undefined2 *)&DAT_1038_1010,0x6b);
    *(undefined2 *)((int)param_1 + 4) = uVar1;
    *(int *)((int)param_1 + 6) = iVar2;
    FUN_1010_338e(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6),param_3);
    *(int *)((int)param_1 + 10) = param_3;
    *(int *)((int)param_1 + 8) = param_3;
  }
  else if (*(int *)((int)param_1 + 10) < param_3) {
    if (param_3 < *(int *)((int)param_1 + 10) + *(int *)((int)param_1 + 0xc)) {
      iVar2 = *(int *)((int)param_1 + 10) + *(int *)((int)param_1 + 0xc);
    }
    else {
      iVar2 = param_3;
    }
    iVar3 = iVar2 >> 0xf;
    FUN_1028_a0f0();
    if (0 < iVar3) {
      FUN_1000_3dd2(0x8b,0x6a,(undefined2 *)&DAT_1038_1010);
    }
    FUN_1008_08c4(iVar2 << 3,0x6a,(undefined2 *)&DAT_1038_1010,0x8d);
    iVar3 = *(int *)((int)param_1 + 6);
    FUN_1028_9bf0(iVar3,*(int *)((int)param_1 + 8) << 3,*(undefined2 *)((int)param_1 + 4));
    if (param_3 <= *(int *)((int)param_1 + 8)) {
      iVar3 = 0x6a;
      FUN_1000_3dd2(0x93,0x6a,(undefined2 *)&DAT_1038_1010);
    }
    FUN_1010_338e(iVar3 + *(int *)((int)param_1 + 8) * 8,param_3 - *(int *)((int)param_1 + 8));
    uVar1 = *(undefined2 *)((int)param_1 + 4);
    uVar4 = *(undefined2 *)((int)param_1 + 6);
    FUN_1008_094c();
    *(undefined2 *)((int)param_1 + 4) = uVar1;
    *(undefined2 *)((int)param_1 + 6) = uVar4;
    *(int *)((int)param_1 + 8) = param_3;
    *(int *)((int)param_1 + 10) = iVar2;
  }
  else {
    if (*(int *)((int)param_1 + 8) < param_3) {
      FUN_1010_338e(*(int *)((int)param_1 + 4) + *(int *)((int)param_1 + 8) * 8,
                    *(undefined2 *)((int)param_1 + 6),param_3 - *(int *)((int)param_1 + 8));
    }
    else if (param_3 < *(int *)((int)param_1 + 8)) {
      FUN_1010_33e2(*(int *)((int)param_1 + 4) + param_3 * 8,*(undefined2 *)((int)param_1 + 6),
                    *(int *)((int)param_1 + 8) - param_3);
    }
    *(int *)((int)param_1 + 8) = param_3;
  }
  return;
}



// ==== 1010:3836  FUN_1010_3836 ====

/* WARNING: Removing unreachable block (ram,0x1010388c) */

void __stdcall16far FUN_1010_3836(undefined4 param_1)

{
  int iVar1;
  int extraout_DX;
  undefined2 uVar2;
  int iVar3;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xa2,0x6a,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 8) != *(int *)((int)param_1 + 10)) {
    iVar1 = *(int *)((int)param_1 + 8) >> 0xf;
    FUN_1028_a0f0();
    if (0 < iVar1) {
      FUN_1000_3dd2(0xa8,0x6a,(undefined2 *)&DAT_1038_1010);
      iVar1 = extraout_DX;
    }
    iVar3 = 0;
    if (*(int *)((int)param_1 + 8) != 0) {
      FUN_1008_08c4(*(int *)((int)param_1 + 8) << 3,0x6a,(undefined2 *)&DAT_1038_1010,0xad);
      FUN_1028_9bf0(*(int *)((int)param_1 + 8) << 3,iVar1,*(undefined2 *)((int)param_1 + 4),
                    *(undefined2 *)((int)param_1 + 6));
      iVar3 = iVar1;
    }
    uVar2 = *(undefined2 *)((int)param_1 + 6);
    FUN_1008_094c(*(undefined2 *)((int)param_1 + 4));
    *(undefined2 *)((int)param_1 + 4) = uVar2;
    *(int *)((int)param_1 + 6) = iVar3;
    *(undefined2 *)((int)param_1 + 10) = *(undefined2 *)((int)param_1 + 8);
  }
  return;
}



// ==== 1010:3950  FUN_1010_3950 ====

void __stdcall16far
FUN_1010_3950(undefined4 param_1,undefined2 param_2,undefined2 param_3,int param_4)

{
  FUN_1028_6e40();
  FUN_1008_0388(0xbd,0x6a,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_4 < 0) {
    FUN_1000_3dd2(0xbe,0x6a,(undefined2 *)&DAT_1038_1010);
  }
  if (*(int *)((int)param_1 + 8) <= param_4) {
    FUN_1010_350e((int)param_1,param_1._2_2_,0xffff,param_4 + 1);
  }
  FUN_1008_2f16(*(int *)((int)param_1 + 4) + param_4 * 8,*(undefined2 *)((int)param_1 + 6),param_2,
                param_3);
  return;
}



// ==== 1010:3b52  FUN_1010_3b52 ====

void __stdcall16far FUN_1010_3b52(undefined4 param_1,int param_2,int param_3)

{
  int iVar1;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xe7,0x6a,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_3 < 0) {
    FUN_1000_3dd2(0xe8,0x6a,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 < 0) {
    FUN_1000_3dd2(0xe9,0x6a,(undefined2 *)&DAT_1038_1010);
  }
  if (*(int *)((int)param_1 + 8) < param_3 + param_2) {
    FUN_1000_3dd2(0xea,0x6a,(undefined2 *)&DAT_1038_1010);
  }
  iVar1 = *(int *)((int)param_1 + 8) - (param_3 + param_2);
  FUN_1010_33e2(*(int *)((int)param_1 + 4) + param_3 * 8,*(undefined2 *)((int)param_1 + 6),param_2);
  if (iVar1 != 0) {
    FUN_1028_9bf0(*(int *)((int)param_1 + 4) + param_3 * 8,*(undefined2 *)((int)param_1 + 6),
                  *(int *)((int)param_1 + 4) + (param_3 + param_2) * 8,
                  *(undefined2 *)((int)param_1 + 6),iVar1 * 8);
  }
  *(int *)((int)param_1 + 8) = *(int *)((int)param_1 + 8) - param_2;
  return;
}



// ==== 1010:40e6  FUN_1010_40e6 ====

void __cdecl16far FUN_1010_40e6(void)

{
  FUN_1010_331e();
  return;
}



// ==== 1010:40f8  FUN_1010_40f8 ====

void __cdecl16far FUN_1010_40f8(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1028_9bf0(param_1,param_2,0x119a,0x1038,8);
  return;
}



// ==== 1010:4168  FUN_1010_4168 ====

void __cdecl16far FUN_1010_4168(void)

{
  FUN_1008_06f4(0x1186,0x16e,0x1038);
  return;
}



// ==== 1010:4184  FUN_1010_4184 ====

undefined4 __stdcall16far FUN_1010_4184(void)

{
  FUN_1028_6e40();
  return 0x1038016e;
}



// ==== 1010:41fe  FUN_1010_41fe ====

void __stdcall16far FUN_1010_41fe(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xac08;
  puVar1[1] = 0x1028;
  FUN_1008_0388(0x35,0x82,(undefined2 *)&DAT_1038_1010,puVar1,uVar2);
  FUN_1008_094c(puVar1[2],puVar1[3]);
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1010:4262  FUN_1010_4262 ====

/* WARNING: Removing unreachable block (ram,0x10104443) */
/* WARNING: Removing unreachable block (ram,0x10104335) */

void __stdcall16far FUN_1010_4262(undefined4 param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  int extraout_DX;
  int iVar2;
  int extraout_DX_00;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x3c,0x82,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_3 < 0) {
    FUN_1000_3dd2(0x3d,0x82,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 != -1) {
    *(int *)((int)param_1 + 0xc) = param_2;
  }
  if (param_3 == 0) {
    FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6));
    *(undefined2 *)((int)param_1 + 4) = 0;
    *(undefined2 *)((int)param_1 + 6) = 0;
    *(undefined2 *)((int)param_1 + 10) = 0;
    *(undefined2 *)((int)param_1 + 8) = 0;
  }
  else if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    iVar2 = param_3 >> 0xf;
    FUN_1028_a0f0();
    if (0 < iVar2) {
      FUN_1000_3dd2(0x4d,0x82,(undefined2 *)&DAT_1038_1010);
      iVar2 = extraout_DX;
    }
    uVar1 = FUN_1008_08c4(param_3 << 1,0x82,(undefined2 *)&DAT_1038_1010,0x4f);
    *(undefined2 *)((int)param_1 + 4) = uVar1;
    *(int *)((int)param_1 + 6) = iVar2;
    FUN_1028_9c4e(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6),0,param_3 << 1
                 );
    *(int *)((int)param_1 + 10) = param_3;
    *(int *)((int)param_1 + 8) = param_3;
  }
  else if (*(int *)((int)param_1 + 10) < param_3) {
    if (param_3 < *(int *)((int)param_1 + 10) + *(int *)((int)param_1 + 0xc)) {
      iVar2 = *(int *)((int)param_1 + 10) + *(int *)((int)param_1 + 0xc);
    }
    else {
      iVar2 = param_3;
    }
    iVar2 = iVar2 >> 0xf;
    FUN_1028_a0f0();
    if (0 < iVar2) {
      FUN_1000_3dd2(0x6c,0x82,(undefined2 *)&DAT_1038_1010);
      iVar2 = extraout_DX_00;
    }
    FUN_1008_08c4(0x2020,0x82,(undefined2 *)&DAT_1038_1010,0x6e);
    FUN_1028_9bf0(*(int *)((int)param_1 + 8) << 1,iVar2,*(undefined2 *)((int)param_1 + 4),
                  *(undefined2 *)((int)param_1 + 6));
    if (param_3 <= *(int *)((int)param_1 + 8)) {
      FUN_1000_3dd2(0x74,0x82,(undefined2 *)&DAT_1038_1010);
    }
    FUN_1028_9c4e((param_3 - *(int *)((int)param_1 + 8)) * 2 + *(int *)((int)param_1 + 8) * 2,iVar2,
                  0);
    uVar1 = *(undefined2 *)((int)param_1 + 4);
    uVar3 = *(undefined2 *)((int)param_1 + 6);
    FUN_1008_094c();
    *(undefined2 *)((int)param_1 + 4) = uVar3;
    *(int *)((int)param_1 + 6) = iVar2;
    *(int *)((int)param_1 + 8) = param_3;
    *(undefined2 *)((int)param_1 + 10) = uVar1;
  }
  else {
    if (*(int *)((int)param_1 + 8) < param_3) {
      FUN_1028_9c4e(*(int *)((int)param_1 + 4) + *(int *)((int)param_1 + 8) * 2,
                    *(undefined2 *)((int)param_1 + 6),0,(param_3 - *(int *)((int)param_1 + 8)) * 2);
    }
    *(int *)((int)param_1 + 8) = param_3;
  }
  return;
}



// ==== 1010:46ca  FUN_1010_46ca ====

void __stdcall16far FUN_1010_46ca(undefined4 param_1,int param_2,undefined2 param_3,int param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xa8,0x82,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_4 < 0) {
    FUN_1000_3dd2(0xa9,0x82,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 < 1) {
    FUN_1000_3dd2(0xaa,0x82,(undefined2 *)&DAT_1038_1010);
  }
  if (param_4 < *(int *)((int)param_1 + 8)) {
    iVar1 = *(int *)((int)param_1 + 8);
    FUN_1010_4262((int)param_1,param_1._2_2_,0xffff,*(int *)((int)param_1 + 8) + param_2);
    FUN_1028_9b26(*(int *)((int)param_1 + 4) + (param_4 + param_2) * 2,
                  *(undefined2 *)((int)param_1 + 6),*(int *)((int)param_1 + 4) + param_4 * 2,
                  *(undefined2 *)((int)param_1 + 6),(iVar1 - param_4) * 2);
    FUN_1028_9c4e(*(int *)((int)param_1 + 4) + param_4 * 2,*(undefined2 *)((int)param_1 + 6),0,
                  param_2 << 1);
  }
  else {
    FUN_1010_4262((int)param_1,param_1._2_2_,0xffff,param_4 + param_2);
  }
  if (*(int *)((int)param_1 + 8) < param_4 + param_2) {
    FUN_1000_3dd2(0xc1,0x82,(undefined2 *)&DAT_1038_1010);
  }
  while (param_2 != 0) {
    *(undefined2 *)(*(int *)((int)param_1 + 4) + param_4 * 2) = param_3;
    param_2 = param_2 + -1;
    param_4 = param_4 + 1;
  }
  return;
}



// ==== 1010:482c  FUN_1010_482c ====

void __stdcall16far FUN_1010_482c(undefined4 param_1,int param_2,int param_3)

{
  int iVar1;
  
  FUN_1028_6e40();
  FUN_1008_0388(200,0x82,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_3 < 0) {
    FUN_1000_3dd2(0xc9,0x82,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 < 0) {
    FUN_1000_3dd2(0xca,0x82,(undefined2 *)&DAT_1038_1010);
  }
  if (*(int *)((int)param_1 + 8) < param_3 + param_2) {
    FUN_1000_3dd2(0xcb,0x82,(undefined2 *)&DAT_1038_1010);
  }
  iVar1 = *(int *)((int)param_1 + 8) - (param_3 + param_2);
  if (iVar1 != 0) {
    FUN_1028_9bf0(*(int *)((int)param_1 + 4) + param_3 * 2,*(undefined2 *)((int)param_1 + 6),
                  *(int *)((int)param_1 + 4) + (param_3 + param_2) * 2,
                  *(undefined2 *)((int)param_1 + 6),iVar1 * 2);
  }
  *(int *)((int)param_1 + 8) = *(int *)((int)param_1 + 8) - param_2;
  return;
}



// ==== 1010:4914  FUN_1010_4914 ====

void __stdcall16far
FUN_1010_4914(undefined2 param_1,undefined2 param_2,int param_3,int param_4,int param_5)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  int iVar4;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xd8,0x82,(undefined2 *)&DAT_1038_1010,param_1,param_2);
  if ((param_3 == 0) && (param_4 == 0)) {
    FUN_1000_3dd2(0xd9,0x82,(undefined2 *)&DAT_1038_1010);
  }
  iVar1 = FUN_1008_0282(param_3,param_4,0x16e,0x1038);
  if (iVar1 == 0) {
    FUN_1000_3dd2(0xda,0x82,(undefined2 *)&DAT_1038_1010);
  }
  FUN_1008_0388(0xdb,0x82,(undefined2 *)&DAT_1038_1010,param_3,param_4);
  if (param_5 < 0) {
    FUN_1000_3dd2(0xdc,0x82,(undefined2 *)&DAT_1038_1010);
  }
  iVar1 = FUN_1000_5d96(param_3,param_4);
  if (0 < iVar1) {
    iVar1 = param_5;
    uVar2 = FUN_1000_5dfa(param_3,param_4,0);
    uVar3 = FUN_1000_5d96(param_3,param_4);
    FUN_1010_46ca(param_1,param_2,uVar3,uVar2,iVar1);
    for (iVar1 = 0; iVar4 = FUN_1000_5d96(param_3,param_4), iVar1 < iVar4; iVar1 = iVar1 + 1) {
      iVar4 = param_5 + iVar1;
      uVar2 = FUN_1000_5dfa(param_3,param_4,iVar1);
      FUN_1000_5e52(param_1,param_2,uVar2,iVar4);
    }
  }
  return;
}



// ==== 1010:4b28  FUN_1010_4b28 ====

undefined2 __stdcall16far FUN_1010_4b28(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_049a((int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    if (*(int *)((int)param_1 + 8) != 0) {
      FUN_1000_3dd2(0x106,0x82,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) == 0) {
      uVar2 = 0;
    }
    else {
      uVar2 = FUN_1000_3dd2(0x107,0x82,(undefined2 *)&DAT_1038_1010);
    }
  }
  else {
    if (*(int *)((int)param_1 + 8) < 0) {
      FUN_1000_3dd2(0x10b,0x82,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) < 0) {
      FUN_1000_3dd2(0x10c,0x82,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) < *(int *)((int)param_1 + 8)) {
      FUN_1000_3dd2(0x10d,0x82,(undefined2 *)&DAT_1038_1010);
    }
    iVar1 = FUN_1010_7506(1,*(int *)((int)param_1 + 10) << 1,*(undefined2 *)((int)param_1 + 4),
                          *(undefined2 *)((int)param_1 + 6));
    if (iVar1 == 0) {
      uVar2 = FUN_1000_3dd2(0x10e,0x82,(undefined2 *)&DAT_1038_1010);
    }
    else {
      uVar2 = 0;
    }
  }
  return uVar2;
}



// ==== 1010:4c46  FUN_1010_4c46 ====

void __cdecl16far FUN_1010_4c46(void)

{
  FUN_1010_4168();
  return;
}



// ==== 1010:4c58  FUN_1010_4c58 ====

undefined4 __stdcall16far FUN_1010_4c58(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1010_41fe(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1010:4cea  FUN_1010_4cea ====

void __cdecl16far FUN_1010_4cea(void)

{
  FUN_1008_06f4(0x1188,0x182,0x1038);
  return;
}



// ==== 1010:4d06  FUN_1010_4d06 ====

undefined4 __stdcall16far FUN_1010_4d06(void)

{
  FUN_1028_6e40();
  return 0x10380182;
}



// ==== 1010:4d5a  FUN_1010_4d5a ====

undefined2 * __stdcall16far FUN_1010_4d5a(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xac1c;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[2] = 0;
  ((undefined2 *)param_1)[3] = 0;
  ((undefined2 *)param_1)[6] = 0;
  ((undefined2 *)param_1)[5] = 0;
  ((undefined2 *)param_1)[4] = 0;
  return param_1;
}



// ==== 1010:4db8  FUN_1010_4db8 ====

void __stdcall16far FUN_1010_4db8(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xac1c;
  puVar1[1] = 0x1028;
  FUN_1008_0388(0x35,0x9a,(undefined2 *)&DAT_1038_1010,puVar1,uVar2);
  FUN_1008_094c(puVar1[2],puVar1[3]);
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1010:4e1c  FUN_1010_4e1c ====

/* WARNING: Removing unreachable block (ram,0x10104ffd) */
/* WARNING: Removing unreachable block (ram,0x10104eef) */

void __stdcall16far FUN_1010_4e1c(undefined4 param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  int extraout_DX;
  int iVar2;
  int extraout_DX_00;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x3c,0x9a,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_3 < 0) {
    FUN_1000_3dd2(0x3d,0x9a,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 != -1) {
    *(int *)((int)param_1 + 0xc) = param_2;
  }
  if (param_3 == 0) {
    FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6));
    *(undefined2 *)((int)param_1 + 4) = 0;
    *(undefined2 *)((int)param_1 + 6) = 0;
    *(undefined2 *)((int)param_1 + 10) = 0;
    *(undefined2 *)((int)param_1 + 8) = 0;
  }
  else if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    iVar2 = param_3 >> 0xf;
    FUN_1028_a0f0();
    if (0 < iVar2) {
      FUN_1000_3dd2(0x4d,0x9a,(undefined2 *)&DAT_1038_1010);
      iVar2 = extraout_DX;
    }
    uVar1 = FUN_1008_08c4(param_3 << 1,0x9a,(undefined2 *)&DAT_1038_1010,0x4f);
    *(undefined2 *)((int)param_1 + 4) = uVar1;
    *(int *)((int)param_1 + 6) = iVar2;
    FUN_1028_9c4e(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6),0,param_3 << 1
                 );
    *(int *)((int)param_1 + 10) = param_3;
    *(int *)((int)param_1 + 8) = param_3;
  }
  else if (*(int *)((int)param_1 + 10) < param_3) {
    if (param_3 < *(int *)((int)param_1 + 10) + *(int *)((int)param_1 + 0xc)) {
      iVar2 = *(int *)((int)param_1 + 10) + *(int *)((int)param_1 + 0xc);
    }
    else {
      iVar2 = param_3;
    }
    iVar2 = iVar2 >> 0xf;
    FUN_1028_a0f0();
    if (0 < iVar2) {
      FUN_1000_3dd2(0x6c,0x9a,(undefined2 *)&DAT_1038_1010);
      iVar2 = extraout_DX_00;
    }
    FUN_1008_08c4(0x2020,0x9a,(undefined2 *)&DAT_1038_1010,0x6e);
    FUN_1028_9bf0(*(int *)((int)param_1 + 8) << 1,iVar2,*(undefined2 *)((int)param_1 + 4),
                  *(undefined2 *)((int)param_1 + 6));
    if (param_3 <= *(int *)((int)param_1 + 8)) {
      FUN_1000_3dd2(0x74,0x9a,(undefined2 *)&DAT_1038_1010);
    }
    FUN_1028_9c4e((param_3 - *(int *)((int)param_1 + 8)) * 2 + *(int *)((int)param_1 + 8) * 2,iVar2,
                  0);
    uVar1 = *(undefined2 *)((int)param_1 + 4);
    uVar3 = *(undefined2 *)((int)param_1 + 6);
    FUN_1008_094c();
    *(undefined2 *)((int)param_1 + 4) = uVar3;
    *(int *)((int)param_1 + 6) = iVar2;
    *(int *)((int)param_1 + 8) = param_3;
    *(undefined2 *)((int)param_1 + 10) = uVar1;
  }
  else {
    if (*(int *)((int)param_1 + 8) < param_3) {
      FUN_1028_9c4e(*(int *)((int)param_1 + 4) + *(int *)((int)param_1 + 8) * 2,
                    *(undefined2 *)((int)param_1 + 6),0,(param_3 - *(int *)((int)param_1 + 8)) * 2);
    }
    *(int *)((int)param_1 + 8) = param_3;
  }
  return;
}



// ==== 1010:5284  FUN_1010_5284 ====

void __stdcall16far FUN_1010_5284(undefined4 param_1,int param_2,undefined2 param_3,int param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xa8,0x9a,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_4 < 0) {
    FUN_1000_3dd2(0xa9,0x9a,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 < 1) {
    FUN_1000_3dd2(0xaa,0x9a,(undefined2 *)&DAT_1038_1010);
  }
  if (param_4 < *(int *)((int)param_1 + 8)) {
    iVar1 = *(int *)((int)param_1 + 8);
    FUN_1010_4e1c((int)param_1,param_1._2_2_,0xffff,*(int *)((int)param_1 + 8) + param_2);
    FUN_1028_9b26(*(int *)((int)param_1 + 4) + (param_4 + param_2) * 2,
                  *(undefined2 *)((int)param_1 + 6),*(int *)((int)param_1 + 4) + param_4 * 2,
                  *(undefined2 *)((int)param_1 + 6),(iVar1 - param_4) * 2);
    FUN_1028_9c4e(*(int *)((int)param_1 + 4) + param_4 * 2,*(undefined2 *)((int)param_1 + 6),0,
                  param_2 << 1);
  }
  else {
    FUN_1010_4e1c((int)param_1,param_1._2_2_,0xffff,param_4 + param_2);
  }
  if (*(int *)((int)param_1 + 8) < param_4 + param_2) {
    FUN_1000_3dd2(0xc1,0x9a,(undefined2 *)&DAT_1038_1010);
  }
  while (param_2 != 0) {
    *(undefined2 *)(*(int *)((int)param_1 + 4) + param_4 * 2) = param_3;
    param_2 = param_2 + -1;
    param_4 = param_4 + 1;
  }
  return;
}



// ==== 1010:53e6  FUN_1010_53e6 ====

void __stdcall16far FUN_1010_53e6(undefined4 param_1,int param_2,int param_3)

{
  int iVar1;
  
  FUN_1028_6e40();
  FUN_1008_0388(200,0x9a,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (param_3 < 0) {
    FUN_1000_3dd2(0xc9,0x9a,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 < 0) {
    FUN_1000_3dd2(0xca,0x9a,(undefined2 *)&DAT_1038_1010);
  }
  if (*(int *)((int)param_1 + 8) < param_3 + param_2) {
    FUN_1000_3dd2(0xcb,0x9a,(undefined2 *)&DAT_1038_1010);
  }
  iVar1 = *(int *)((int)param_1 + 8) - (param_3 + param_2);
  if (iVar1 != 0) {
    FUN_1028_9bf0(*(int *)((int)param_1 + 4) + param_3 * 2,*(undefined2 *)((int)param_1 + 6),
                  *(int *)((int)param_1 + 4) + (param_3 + param_2) * 2,
                  *(undefined2 *)((int)param_1 + 6),iVar1 * 2);
  }
  *(int *)((int)param_1 + 8) = *(int *)((int)param_1 + 8) - param_2;
  return;
}



// ==== 1010:54ce  FUN_1010_54ce ====

void __stdcall16far
FUN_1010_54ce(undefined2 param_1,undefined2 param_2,int param_3,int param_4,int param_5)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  int iVar4;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xd8,0x9a,(undefined2 *)&DAT_1038_1010,param_1,param_2);
  if ((param_3 == 0) && (param_4 == 0)) {
    FUN_1000_3dd2(0xd9,0x9a,(undefined2 *)&DAT_1038_1010);
  }
  iVar1 = FUN_1008_0282(param_3,param_4,0x182,0x1038);
  if (iVar1 == 0) {
    FUN_1000_3dd2(0xda,0x9a,(undefined2 *)&DAT_1038_1010);
  }
  FUN_1008_0388(0xdb,0x9a,(undefined2 *)&DAT_1038_1010,param_3,param_4);
  if (param_5 < 0) {
    FUN_1000_3dd2(0xdc,0x9a,(undefined2 *)&DAT_1038_1010);
  }
  iVar1 = FUN_1000_59a2(param_3,param_4);
  if (0 < iVar1) {
    iVar1 = param_5;
    uVar2 = FUN_1000_5a06(param_3,param_4,0);
    uVar3 = FUN_1000_59a2(param_3,param_4);
    FUN_1010_5284(param_1,param_2,uVar3,uVar2,iVar1);
    for (iVar1 = 0; iVar4 = FUN_1000_59a2(param_3,param_4), iVar1 < iVar4; iVar1 = iVar1 + 1) {
      iVar4 = param_5 + iVar1;
      uVar2 = FUN_1000_5a06(param_3,param_4,iVar1);
      FUN_1000_5a5e(param_1,param_2,uVar2,iVar4);
    }
  }
  return;
}



// ==== 1010:5700  FUN_1010_5700 ====

void __stdcall16far FUN_1010_5700(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x107,0x9a,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  uVar3 = *(undefined2 *)((int)param_1 + 8);
  uVar2 = FUN_1000_388c(param_2,param_3,0xcfe,0x1000);
  FUN_1000_3b24(uVar2,uVar3);
  FUN_1000_388c(param_2,param_3,0xd12,0x1000);
  iVar1 = FUN_1000_574e(param_2,param_3);
  if (0 < iVar1) {
    FUN_1000_388c(param_2,param_3,0xd1c,0x1000);
    for (iVar1 = 0; iVar1 < *(int *)((int)param_1 + 8); iVar1 = iVar1 + 1) {
      iVar4 = iVar1;
      uVar2 = FUN_1000_388c(param_2,param_3,0xd1e,0x1000);
      FUN_1000_3b24(uVar2,iVar4);
      uVar3 = *(undefined2 *)(*(int *)((int)param_1 + 4) + iVar1 * 2);
      uVar2 = FUN_1000_388c(param_2,param_3,0xd22,0x1000);
      FUN_1000_3a04(uVar2,uVar3);
    }
  }
  return;
}



// ==== 1010:57e6  FUN_1010_57e6 ====

undefined2 __stdcall16far FUN_1010_57e6(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_049a((int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    if (*(int *)((int)param_1 + 8) != 0) {
      FUN_1000_3dd2(0x11d,0x9a,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) == 0) {
      uVar2 = 0;
    }
    else {
      uVar2 = FUN_1000_3dd2(0x11e,0x9a,(undefined2 *)&DAT_1038_1010);
    }
  }
  else {
    if (*(int *)((int)param_1 + 8) < 0) {
      FUN_1000_3dd2(0x122,0x9a,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) < 0) {
      FUN_1000_3dd2(0x123,0x9a,(undefined2 *)&DAT_1038_1010);
    }
    if (*(int *)((int)param_1 + 10) < *(int *)((int)param_1 + 8)) {
      FUN_1000_3dd2(0x124,0x9a,(undefined2 *)&DAT_1038_1010);
    }
    iVar1 = FUN_1010_7506(1,*(int *)((int)param_1 + 10) << 1,*(undefined2 *)((int)param_1 + 4),
                          *(undefined2 *)((int)param_1 + 6));
    if (iVar1 == 0) {
      uVar2 = FUN_1000_3dd2(0x125,0x9a,(undefined2 *)&DAT_1038_1010);
    }
    else {
      uVar2 = 0;
    }
  }
  return uVar2;
}



// ==== 1010:5904  FUN_1010_5904 ====

void __cdecl16far FUN_1010_5904(void)

{
  FUN_1010_4cea();
  return;
}



// ==== 1010:5916  FUN_1010_5916 ====

undefined4 __stdcall16far FUN_1010_5916(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1010_4db8(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1010:5976  FUN_1010_5976 ====

undefined4 __stdcall16far FUN_1010_5976(void)

{
  FUN_1028_6e40();
  return 0x10380196;
}



// ==== 1010:5992  FUN_1010_5992 ====

undefined2 * __stdcall16far FUN_1010_5992(undefined2 *param_1,int param_2)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xac30;
  ((undefined2 *)param_1)[1] = 0x1028;
  if (param_2 < 1) {
    FUN_1000_3dd2(0x27,0xb0,(undefined2 *)&DAT_1038_1010);
  }
  ((undefined2 *)param_1)[6] = 0;
  ((undefined2 *)param_1)[7] = 0;
  ((undefined2 *)param_1)[8] = 0;
  ((undefined2 *)param_1)[4] = 0;
  ((undefined2 *)param_1)[5] = 0;
  ((undefined2 *)param_1)[2] = 0;
  ((undefined2 *)param_1)[3] = 0;
  ((undefined2 *)param_1)[9] = 0;
  ((undefined2 *)param_1)[10] = 0;
  ((undefined2 *)param_1)[0xb] = param_2;
  return param_1;
}



// ==== 1010:5a30  FUN_1010_5a30 ====

void __stdcall16far FUN_1010_5a30(undefined4 param_1)

{
  FUN_1028_6e40();
  FUN_1008_0388(0x31,0xb0,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  *(undefined2 *)((int)param_1 + 0xc) = 0;
  *(undefined2 *)((int)param_1 + 0xe) = 0;
  *(undefined2 *)((int)param_1 + 0x10) = 0;
  *(undefined2 *)((int)param_1 + 8) = 0;
  *(undefined2 *)((int)param_1 + 10) = 0;
  *(undefined2 *)((int)param_1 + 4) = 0;
  *(undefined2 *)((int)param_1 + 6) = 0;
  FUN_1010_6ac2(*(undefined2 *)((int)param_1 + 0x12),*(undefined2 *)((int)param_1 + 0x14));
  *(undefined2 *)((int)param_1 + 0x12) = 0;
  *(undefined2 *)((int)param_1 + 0x14) = 0;
  return;
}



// ==== 1010:5aac  FUN_1010_5aac ====

void __stdcall16far FUN_1010_5aac(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xac30;
  puVar1[1] = 0x1028;
  FUN_1010_5a30(puVar1,uVar2);
  if (puVar1[6] != 0) {
    FUN_1000_3dd2(0x3f,0xb0,(undefined2 *)&DAT_1038_1010);
  }
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1010:5b06  FUN_1010_5b06 ====

undefined4 __stdcall16far
FUN_1010_5b06(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  uint uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined4 uVar6;
  undefined2 *puVar7;
  int iVar8;
  undefined2 *puVar9;
  undefined2 uVar10;
  
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if ((*(int *)(iVar2 + 0xe) == 0) && (*(int *)(iVar2 + 0x10) == 0)) {
    uVar6 = FUN_1010_6a2a(0xc,*(undefined2 *)(iVar2 + 0x16),iVar2 + 0x12,uVar4);
    uVar6 = FUN_1010_69c2(uVar6);
    puVar7 = (undefined2 *)
             CONCAT22((int)((ulong)uVar6 >> 0x10),
                      (undefined2 *)((int)uVar6 + (*(int *)(iVar2 + 0x16) + -1) * 0xc));
    iVar8 = *(int *)(iVar2 + 0x16);
    while (iVar8 = iVar8 + -1, -1 < iVar8) {
      uVar10 = *(undefined2 *)(iVar2 + 0x10);
      uVar5 = (undefined2)((ulong)puVar7 >> 0x10);
      puVar3 = (undefined2 *)puVar7;
      *puVar7 = *(undefined2 *)(iVar2 + 0xe);
      puVar3[1] = uVar10;
      *(undefined2 *)(iVar2 + 0xe) = puVar3;
      *(undefined2 *)(iVar2 + 0x10) = uVar5;
      puVar7 = (undefined2 *)CONCAT22(uVar5,puVar3 + -6);
    }
  }
  if ((*(int *)(iVar2 + 0xe) == 0) && (*(int *)(iVar2 + 0x10) == 0)) {
    FUN_1000_3dd2();
  }
  puVar3 = (undefined2 *)*(int *)(iVar2 + 0xe);
  uVar1 = *(uint *)(iVar2 + 0x10);
  puVar9 = (undefined2 *)CONCAT22(uVar1,puVar3);
  puVar7 = (undefined2 *)*(undefined4 *)(iVar2 + 0xe);
  uVar10 = ((undefined2 *)puVar7)[1];
  *(undefined2 *)(iVar2 + 0xe) = *puVar7;
  *(undefined2 *)(iVar2 + 0x10) = uVar10;
  puVar3[2] = param_4;
  puVar3[3] = param_5;
  *puVar9 = param_2;
  puVar3[1] = param_3;
  *(int *)(iVar2 + 0xc) = *(int *)(iVar2 + 0xc) + 1;
  if (*(int *)(iVar2 + 0xc) < 1) {
    puVar9 = (undefined2 *)((ulong)uVar1 << 0x10);
    FUN_1000_3dd2();
  }
  uVar10 = (undefined2)((ulong)puVar9 >> 0x10);
  uVar4 = 4;
  FUN_1028_9c4e(0xc,uVar10,0);
  return CONCAT22(uVar10,uVar4);
}



// ==== 1010:5c88  FUN_1010_5c88 ====

undefined2 __stdcall16far FUN_1010_5c88(undefined4 param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  uVar1 = *(undefined2 *)(iVar2 + 0x10);
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = *(undefined2 *)(iVar2 + 0xe);
  ((undefined2 *)param_2)[1] = uVar1;
  *(undefined2 *)(iVar2 + 0xe) = (undefined2 *)param_2;
  *(undefined2 *)(iVar2 + 0x10) = uVar4;
  *(int *)(iVar2 + 0xc) = *(int *)(iVar2 + 0xc) + -1;
  if (*(int *)(iVar2 + 0xc) < 0) {
    uVar1 = FUN_1000_3dd2(0x79,0xb0,(undefined2 *)&DAT_1038_1010);
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1010:5cec  FUN_1010_5cec ====

undefined4 __stdcall16far FUN_1010_5cec(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined4 uVar5;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x80,0xb0,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  uVar5 = FUN_1010_5b06((int)param_1,param_1._2_2_,*(undefined2 *)((int)param_1 + 4),
                        *(undefined2 *)((int)param_1 + 6),0,0);
  uVar2 = (undefined2)((ulong)uVar5 >> 0x10);
  iVar1 = (int)uVar5;
  *(undefined2 *)(iVar1 + 8) = param_2;
  *(undefined2 *)(iVar1 + 10) = param_3;
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    *(int *)((int)param_1 + 8) = iVar1;
    *(undefined2 *)((int)param_1 + 10) = uVar2;
  }
  else {
    uVar4 = (undefined2)((ulong)*(undefined4 *)((int)param_1 + 4) >> 0x10);
    iVar3 = (int)*(undefined4 *)((int)param_1 + 4);
    *(int *)(iVar3 + 4) = iVar1;
    *(undefined2 *)(iVar3 + 6) = uVar2;
  }
  *(int *)((int)param_1 + 4) = iVar1;
  *(undefined2 *)((int)param_1 + 6) = uVar2;
  return uVar5;
}



// ==== 1010:5d9e  FUN_1010_5d9e ====

undefined4 __stdcall16far FUN_1010_5d9e(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x8e,0xb0,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  uVar4 = FUN_1010_5b06((int)param_1,param_1._2_2_,0,0,*(undefined2 *)((int)param_1 + 8),
                        *(undefined2 *)((int)param_1 + 10));
  iVar3 = (int)((ulong)uVar4 >> 0x10);
  iVar2 = (int)uVar4;
  *(undefined2 *)(iVar2 + 8) = param_2;
  *(undefined2 *)(iVar2 + 10) = param_3;
  if ((*(int *)((int)param_1 + 8) == 0) && (*(int *)((int)param_1 + 10) == 0)) {
    *(int *)((int)param_1 + 4) = iVar2;
    *(int *)((int)param_1 + 6) = iVar3;
  }
  else {
    piVar1 = (int *)*(undefined4 *)((int)param_1 + 8);
    *piVar1 = iVar2;
    ((int *)piVar1)[1] = iVar3;
  }
  *(int *)((int)param_1 + 8) = iVar2;
  *(int *)((int)param_1 + 10) = iVar3;
  return uVar4;
}



// ==== 1010:5f30  FUN_1010_5f30 ====

void __stdcall16far FUN_1010_5f30(undefined2 param_1,undefined2 param_2,int param_3,int param_4)

{
  int iVar1;
  undefined4 uVar2;
  undefined2 *puVar3;
  undefined1 auStackY_90 [128];
  
  FUN_1028_6e40();
  FUN_1008_0388(0xaa,0xb0,(undefined2 *)&DAT_1038_1010,param_1);
  if ((param_3 == 0) && (param_4 == 0)) {
    FUN_1000_3dd2(0xab,0xb0);
  }
  iVar1 = FUN_1008_0282(param_3,param_4,0x196);
  if (iVar1 == 0) {
    FUN_1000_3dd2(0xac,0xb0);
  }
  FUN_1008_0388(0xad,0xb0,(undefined2 *)&DAT_1038_1010,param_3);
  uVar2 = FUN_1000_6746(param_3);
  iVar1 = (int)uVar2;
  while ((iVar1 != 0 || ((int)((ulong)uVar2 >> 0x10) != 0))) {
    puVar3 = (undefined2 *)FUN_1000_678a(param_3,param_4,auStackY_90 + 0x88);
    iVar1 = ((undefined2 *)puVar3)[1];
    FUN_1010_5d9e(param_1,param_2,*puVar3);
  }
  return;
}



// ==== 1010:6010  FUN_1010_6010 ====

undefined4 __stdcall16far FUN_1010_6010(undefined4 param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xb7,0xb0,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    FUN_1000_3dd2(0xb8,0xb0,(undefined2 *)&DAT_1038_1010);
  }
  iVar3 = FUN_1010_7506(1,0xc,*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6));
  if (iVar3 == 0) {
    FUN_1000_3dd2(0xb9,0xb0,(undefined2 *)&DAT_1038_1010);
  }
  puVar1 = (undefined2 *)*(int *)((int)param_1 + 4);
  uVar5 = *(undefined2 *)((int)param_1 + 6);
  uVar2 = puVar1[5];
  uVar4 = puVar1[1];
  *(undefined2 *)((int)param_1 + 4) = *(undefined2 *)CONCAT22(uVar5,puVar1);
  *(undefined2 *)((int)param_1 + 6) = uVar4;
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    *(undefined2 *)((int)param_1 + 8) = 0;
    *(undefined2 *)((int)param_1 + 10) = 0;
  }
  else {
    uVar4 = (undefined2)((ulong)*(undefined4 *)((int)param_1 + 4) >> 0x10);
    iVar3 = (int)*(undefined4 *)((int)param_1 + 4);
    *(undefined2 *)(iVar3 + 4) = 0;
    *(undefined2 *)(iVar3 + 6) = 0;
  }
  FUN_1010_5c88((int)param_1,param_1._2_2_,puVar1,uVar5);
  return CONCAT22(uVar2,uVar5);
}



// ==== 1010:6374  FUN_1010_6374 ====

int __stdcall16far
FUN_1010_6374(undefined4 param_1,undefined2 param_2,undefined2 param_3,int param_4,int *param_5)

{
  int iVar1;
  int *piVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  undefined2 uVar5;
  int iVar6;
  int *piVar7;
  int *piVar8;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xf5,0xb0,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if ((param_4 == 0) && (param_5 == (int *)0x0)) {
    iVar1 = FUN_1010_5d9e((int)param_1,param_1._2_2_,param_2,param_3);
  }
  else {
    iVar1 = FUN_1010_7506(1,0xc,param_5,param_5);
    if (iVar1 == 0) {
      FUN_1000_3dd2(0xfc,0xb0,(undefined2 *)&DAT_1038_1010);
    }
    piVar7 = (int *)CONCAT22(param_5,param_5);
    uVar4 = FUN_1010_5b06((int)param_1,param_1._2_2_,*piVar7,param_5[1],param_5,param_5);
    uVar5 = (undefined2)((ulong)uVar4 >> 0x10);
    *(undefined2 *)((int)uVar4 + 8) = param_2;
    *(undefined2 *)((int)uVar4 + 10) = param_3;
    iVar1 = (int)((ulong)piVar7 >> 0x10);
    piVar2 = (int *)piVar7;
    if ((*piVar7 == 0) && (piVar2[1] == 0)) {
      if ((piVar2 != (int *)*(undefined2 *)((int)param_1 + 8)) ||
         (iVar1 != *(int *)((int)param_1 + 10))) {
        piVar7 = (int *)CONCAT22(iVar1,(int *)&DAT_1038_1010);
        uVar5 = 0x107;
        uVar3 = 0xb0;
        FUN_1000_3dd2(0x107,0xb0,(undefined2 *)&DAT_1038_1010);
        uVar4 = CONCAT22(uVar3,uVar5);
      }
      *(undefined2 *)((int)param_1 + 8) = (int)uVar4;
      *(undefined2 *)((int)param_1 + 10) = (int)((ulong)uVar4 >> 0x10);
    }
    else {
      piVar8 = (int *)CONCAT22(iVar1,(int *)piVar2[1]);
      iVar6 = *piVar7;
      uVar5 = 0xc;
      iVar1 = FUN_1010_7506(1,0xc,iVar6,(int *)piVar2[1]);
      piVar7 = piVar8;
      if (iVar1 == 0) {
        piVar7 = (int *)CONCAT22((int)((ulong)piVar8 >> 0x10),(int *)&DAT_1038_1010);
        uVar5 = 0x102;
        iVar6 = 0xb0;
        FUN_1000_3dd2(0x102,0xb0,(undefined2 *)&DAT_1038_1010);
      }
      uVar4 = CONCAT22(iVar6,uVar5);
      uVar3 = (undefined2)((ulong)*(undefined4 *)piVar7 >> 0x10);
      iVar1 = (int)*(undefined4 *)piVar7;
      *(undefined2 *)(iVar1 + 4) = uVar5;
      *(int *)(iVar1 + 6) = iVar6;
    }
    iVar1 = (int)uVar4;
    *piVar7 = iVar1;
    ((int *)piVar7)[1] = (int)((ulong)uVar4 >> 0x10);
  }
  return iVar1;
}



// ==== 1010:670e  FUN_1010_670e ====

undefined2 * __stdcall16far
FUN_1010_670e(undefined4 param_1,int param_2,undefined2 *param_3,int param_4,int param_5)

{
  int iVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x142,0xb0,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if ((param_2 == 0) && (param_3 == (undefined2 *)0x0)) {
    puVar3 = (undefined2 *)
             CONCAT22(*(undefined2 *)((int)param_1 + 6),
                      (undefined2 *)*(undefined2 *)((int)param_1 + 4));
  }
  else {
    puVar3 = (undefined2 *)CONCAT22(param_3,param_3);
    iVar1 = FUN_1010_7506(1,0xc,param_3,param_3);
    if (iVar1 == 0) {
      puVar3 = (undefined2 *)CONCAT22((int)((ulong)puVar3 >> 0x10),(undefined2 *)&DAT_1038_1010);
      FUN_1000_3dd2(0x14b,0xb0,(undefined2 *)&DAT_1038_1010);
    }
    puVar3 = (undefined2 *)CONCAT22(((undefined2 *)puVar3)[1],(undefined2 *)*puVar3);
  }
  while( true ) {
    puVar2 = (undefined2 *)puVar3;
    iVar1 = (int)((ulong)puVar3 >> 0x10);
    if ((puVar2 == (undefined2 *)0x0) && (iVar1 == 0)) break;
    if ((puVar2[4] == param_4) && (puVar2[5] == param_5)) goto LAB_1010_67f1;
    puVar3 = (undefined2 *)CONCAT22(puVar2[1],(undefined2 *)*puVar3);
  }
  puVar2 = (undefined2 *)0x0;
  iVar1 = 0;
LAB_1010_67f1:
  return (undefined2 *)CONCAT22(iVar1,puVar2);
}



// ==== 1010:68c8  FUN_1010_68c8 ====

undefined2 __stdcall16far FUN_1010_68c8(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_049a((int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 0xc) == 0) {
    if ((*(int *)((int)param_1 + 4) != 0) || (*(int *)((int)param_1 + 6) != 0)) {
      FUN_1000_3dd2(0x176,0xb0,(undefined2 *)&DAT_1038_1010);
    }
    if ((*(int *)((int)param_1 + 8) == 0) && (*(int *)((int)param_1 + 10) == 0)) {
      uVar2 = 0;
    }
    else {
      uVar2 = FUN_1000_3dd2(0x177,0xb0,(undefined2 *)&DAT_1038_1010);
    }
  }
  else {
    iVar1 = FUN_1010_7506(1,0xc,*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6))
    ;
    if (iVar1 == 0) {
      FUN_1000_3dd2(0x17c,0xb0,(undefined2 *)&DAT_1038_1010);
    }
    iVar1 = FUN_1010_7506(1,0xc,*(undefined2 *)((int)param_1 + 8),*(undefined2 *)((int)param_1 + 10)
                         );
    if (iVar1 == 0) {
      uVar2 = FUN_1000_3dd2(0x17d,0xb0,(undefined2 *)&DAT_1038_1010);
    }
    else {
      uVar2 = 0;
    }
  }
  return uVar2;
}



// ==== 1010:69c2  FUN_1010_69c2 ====

undefined4 __stdcall16far FUN_1010_69c2(int param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  return CONCAT22(param_2,param_1 + 8);
}



// ==== 1010:6a2a  FUN_1010_6a2a ====

undefined2 * __stdcall16far FUN_1010_6a2a(int param_1,int param_2,undefined2 *param_3)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  if ((param_2 == 0) || (param_1 == 0)) {
    FUN_1000_3dd2(0x1c,0xbc,(undefined2 *)&DAT_1038_1010);
  }
  uVar3 = (undefined2)((ulong)((long)param_2 * (long)param_1) >> 0x10);
  puVar2 = (undefined2 *)
           FUN_1008_08c4((int)((long)param_2 * (long)param_1) + 8,0xbc,(undefined2 *)&DAT_1038_1010,
                         0x1d);
  puVar2[2] = param_2;
  puVar2[3] = 0;
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  uVar1 = ((undefined2 *)param_3)[1];
  *(undefined2 *)CONCAT22(uVar3,puVar2) = *param_3;
  puVar2[1] = uVar1;
  *param_3 = puVar2;
  ((undefined2 *)param_3)[1] = uVar3;
  return (undefined2 *)CONCAT22(uVar3,puVar2);
}



// ==== 1010:6ac2  FUN_1010_6ac2 ====

void __stdcall16far FUN_1010_6ac2(undefined2 *param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  int iVar3;
  
  FUN_1028_6e40();
  puVar2 = (undefined2 *)CONCAT22(param_2,param_1);
  while( true ) {
    iVar3 = (int)((ulong)puVar2 >> 0x10);
    if (((undefined2 *)puVar2 == (undefined2 *)0x0) && (iVar3 == 0)) break;
    puVar1 = (undefined2 *)*puVar2;
    FUN_1008_094c((undefined2 *)puVar2,iVar3);
    puVar2 = (undefined2 *)CONCAT22(0x6b13,puVar1);
  }
  return;
}



// ==== 1010:6e74  FUN_1010_6e74 ====

undefined4 __stdcall16far FUN_1010_6e74(void)

{
  FUN_1028_6e40();
  return 0x1038006c;
}



// ==== 1010:6e90  FUN_1010_6e90 ====

undefined2 * __stdcall16far FUN_1010_6e90(undefined2 *param_1)

{
  FUN_1028_6e40();
  param_1[4] = 0;
  param_1[1] = 0;
  param_1[2] = 0;
  param_1[3] = 0;
  *param_1 = DAT_1038_1150;
  DAT_1038_1150 = param_1;
  return param_1;
}



// ==== 1010:6ed8  FUN_1010_6ed8 ====

void __cdecl16far FUN_1010_6ed8(void)

{
  undefined4 *puVar1;
  char *pcVar2;
  undefined2 *puVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  undefined4 local_a;
  
  uVar5 = 0x1028;
  FUN_1028_6e40();
  puVar4 = DAT_1038_1150;
  local_a = (char *)&DAT_1038_1150;
  if (DAT_1038_1150 == (undefined2 *)0x0) {
    local_a = s_except_cpp_1010_6b3e;
    uVar5 = 0x1000;
    FUN_1000_3dd2();
  }
  if (((puVar4[1] != 0) || (puVar4[2] != 0)) && (puVar4[3] != 0)) {
    puVar1 = (undefined4 *)puVar4[1];
    pcVar2 = (char *)puVar4[2];
    if ((puVar1 != (undefined4 *)0x0) || (pcVar2 != (char *)0x0)) {
      local_a = (char *)CONCAT22(1,pcVar2);
      puVar3 = (undefined2 *)((int)*(undefined4 *)CONCAT22(pcVar2,puVar1) + 4);
      (*(code *)*puVar3)(uVar5,puVar1);
    }
  }
  *(undefined2 *)local_a = *puVar4;
  return;
}



// ==== 1010:6f8a  FUN_1010_6f8a ====

void __stdcall16far FUN_1010_6f8a(int param_1,int param_2)

{
  int iVar1;
  int *piVar2;
  
  FUN_1028_6e40();
  if ((param_1 == 0) && (param_2 == 0)) {
    FUN_1000_3dd2(0xa8,0x6b3e,(undefined2 *)&DAT_1038_1010);
  }
  piVar2 = &DAT_1038_1150;
  if (DAT_1038_1150 == 0) {
    piVar2 = (int *)&DAT_6b3e_00ab;
    FUN_1000_3dd2(0xab,0x6b3e,(undefined2 *)&DAT_1038_1010);
  }
  iVar1 = *(int *)(*piVar2 + 4);
  if ((*(int *)(*piVar2 + 2) == 0) && (iVar1 == 0)) {
    FUN_1000_3dd2(0xad,0x6b3e,(undefined2 *)&DAT_1038_1010);
  }
  FUN_1008_0282(param_2,iVar1,param_1,param_2);
  return;
}



// ==== 1010:703a  FUN_1010_703a ====

void __cdecl16far FUN_1010_703a(void)

{
  FUN_1028_6e40();
  FUN_1010_705a(0x1028,0,0,0);
  return;
}



// ==== 1010:705a  FUN_1010_705a ====

void FUN_1010_705a(undefined2 param_1,uint param_2,undefined4 *param_3)

{
  undefined4 *puVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  undefined2 *puVar4;
  int *piVar5;
  int iVar6;
  int *piVar7;
  
  FUN_1028_6e40();
  piVar7 = &DAT_1038_1150;
  if (((undefined4 *)param_3 == (undefined4 *)0x0) && (param_3._2_2_ == (int *)0x0)) {
    if (DAT_1038_1150 == 0) {
      piVar7 = &DAT_1038_1010;
      FUN_1000_3dd2();
    }
    param_3 = (undefined4 *)
              CONCAT22(*(undefined2 *)(*piVar7 + 4),(undefined4 *)*(undefined2 *)(*piVar7 + 2));
    param_2 = (uint)(*(int *)(*piVar7 + 6) == 0);
  }
  FUN_1008_0388(0xc4,0x6b3e,(undefined2 *)&DAT_1038_1010,(undefined4 *)param_3,param_3._2_2_);
  piVar7 = (int *)CONCAT22((int)((ulong)piVar7 >> 0x10),param_3._2_2_);
  puVar2 = (undefined2 *)*param_3;
  puVar4 = (undefined2 *)puVar2;
  puVar4 = (undefined2 *)(*(code *)*puVar4)();
  puVar3 = (undefined2 *)&DAT_1038_1010;
  FUN_1010_8ecc(0x6d6,0x1000,*puVar4,((undefined2 *)puVar4)[1],(int)((ulong)puVar2 >> 0x10));
  do {
    while( true ) {
      if (*piVar7 == 0) {
        puVar2 = (undefined2 *)*param_3;
        puVar4 = (undefined2 *)puVar2;
        puVar4 = (undefined2 *)(*(code *)*puVar4)(puVar3,(undefined4 *)param_3);
        FUN_1010_8ecc(0x702,0x1000,*puVar4,((undefined2 *)puVar4)[1],(int)((ulong)puVar2 >> 0x10));
        FUN_1010_7280();
        puVar3 = (undefined2 *)0x1000;
        FUN_1000_3dd2(0xd2,0x6b3e,(undefined2 *)&DAT_1038_1010);
      }
      if ((*(int *)(*piVar7 + 2) != 0) || (*(int *)(*piVar7 + 4) != 0)) break;
      iVar6 = *piVar7;
      if (*(int *)(iVar6 + 8) == 0) {
        *(undefined2 *)(iVar6 + 2) = (undefined4 *)param_3;
        *(undefined2 *)(iVar6 + 4) = param_3._2_2_;
        *(uint *)(iVar6 + 6) = (uint)(param_2 == 0);
        THROW(puVar3,1);
        puVar3 = (undefined2 *)0x1000;
        FUN_1000_3dd2(0xf3,0x6b3e,(undefined2 *)&DAT_1038_1010);
      }
      (*(code *)*(undefined2 *)(iVar6 + 10))(puVar3);
    }
    piVar5 = (int *)*piVar7;
    if ((((undefined4 *)piVar5[1] != (undefined4 *)param_3) || ((int *)piVar5[2] != param_3._2_2_))
       && (piVar5[3] != 0)) {
      puVar1 = (undefined4 *)piVar5[1];
      if ((puVar1 != (undefined4 *)0x0) || (piVar5[2] != 0)) {
        puVar4 = (undefined2 *)((int)*(undefined4 *)CONCAT22(1,puVar1) + 4);
        (*(code *)*puVar4)(puVar3,puVar1,1);
      }
    }
    piVar5[1] = 0;
    piVar5[2] = 0;
    *piVar7 = *piVar5;
    *piVar5 = 0;
  } while( true );
}



// ==== 1010:7280  FUN_1010_7280 ====

void __cdecl16far FUN_1010_7280(void)

{
  FUN_1028_6e40();
  FUN_1010_8ecc(0x724,0x1000);
  (*DAT_1038_0080)((undefined2 *)&DAT_1038_1010);
  return;
}



// ==== 1010:72a6  FUN_1010_72a6 ====

undefined4 __stdcall16far FUN_1010_72a6(undefined2 param_1,undefined2 param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = DAT_1038_0082;
  uVar1 = DAT_1038_0080;
  DAT_1038_0080 = param_1;
  DAT_1038_0082 = param_2;
  return CONCAT22(uVar2,uVar1);
}



// ==== 1010:72dc  FUN_1010_72dc ====

void __cdecl16far FUN_1010_72dc(void)

{
  FUN_1008_06f4(0x1152,0x84,0x1038);
  return;
}



// ==== 1010:72f8  FUN_1010_72f8 ====

undefined4 __stdcall16far FUN_1010_72f8(void)

{
  FUN_1028_6e40();
  return 0x10380084;
}



// ==== 1010:732e  FUN_1010_732e ====

void __cdecl16far FUN_1010_732e(void)

{
  FUN_1028_6e40();
  FUN_1010_705a(0x1028,1,0x1154,0x1038);
  return;
}



// ==== 1010:7350  FUN_1010_7350 ====

void __cdecl16far FUN_1010_7350(void)

{
  FUN_1008_06f4(0x1158,0x98,0x1038);
  return;
}



// ==== 1010:736c  FUN_1010_736c ====

undefined4 __stdcall16far FUN_1010_736c(void)

{
  FUN_1028_6e40();
  return 0x10380098;
}



// ==== 1010:73a2  FUN_1010_73a2 ====

void __cdecl16far FUN_1010_73a2(void)

{
  FUN_1028_6e40();
  FUN_1010_705a(0x1028,1,0x115a,0x1038);
  return;
}



// ==== 1010:73c4  FUN_1010_73c4 ====

void __cdecl16far FUN_1010_73c4(void)

{
  FUN_1010_7454(0x115a,0x1038);
  FUN_1010_7432(0x1154,0x1038);
  return;
}



// ==== 1010:7432  FUN_1010_7432 ====

void __stdcall16far FUN_1010_7432(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1010_7476(param_1,param_2);
  return;
}



// ==== 1010:7454  FUN_1010_7454 ====

void __stdcall16far FUN_1010_7454(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1010_7476(param_1,param_2);
  return;
}



// ==== 1010:7476  FUN_1010_7476 ====

void __stdcall16far FUN_1010_7476(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1000_3ef8(param_1,param_2);
  return;
}



// ==== 1010:7498  FUN_1010_7498 ====

uint __stdcall16far FUN_1010_7498(undefined2 param_1,int param_2,int param_3)

{
  int iVar1;
  uint uVar2;
  
  FUN_1028_6e40();
  if ((param_2 == 0) && (param_3 == 0)) {
    uVar2 = 0;
  }
  else if (DAT_1038_1bfa == 0) {
    uVar2 = FUN_1010_7506(0,1,param_2,param_3);
  }
  else {
    iVar1 = ISBADSTRINGPTR(0x1028,param_1,param_2);
    uVar2 = (uint)(iVar1 == 0);
  }
  return uVar2;
}



// ==== 1010:7506  FUN_1010_7506 ====

undefined2 __stdcall16far FUN_1010_7506(int param_1,int param_2,uint param_3,uint param_4)

{
  undefined3 uVar1;
  uint uVar2;
  bool bVar3;
  
  FUN_1028_6e40();
  uVar2 = GETWINFLAGS();
  if ((uVar2 & 2) != 0) {
    if (param_4 == 0) {
      return 0x1028;
    }
    if ((param_4 & 0x8000) != 0) {
      if ((param_1 != 0) && (bVar3 = (bool)verw(), !bVar3)) {
        return 0x1028;
      }
      uVar1 = SegmentLimit(param_4);
      if (!(bool)((byte)((uint3)uVar1 >> 0x10) & 1)) {
        return 0x1028;
      }
      if (param_2 != 0) {
        if ((uint)uVar1 < param_3) {
          return 0x1028;
        }
        if (CARRY2(param_3,param_2 - 1U)) {
          return 0x1028;
        }
        if ((uint)uVar1 < param_3 + (param_2 - 1U)) {
          return 0x1028;
        }
      }
    }
    return 0x1029;
  }
  if (param_4 == 0) {
    return 0x1028;
  }
  if ((param_4 & 0x8000) != 0) {
    if ((param_1 != 0) && (bVar3 = (bool)verw(), !bVar3)) {
      return 0x1028;
    }
    uVar1 = SegmentLimit((ulong)param_4);
    if (!(bool)((byte)((uint3)uVar1 >> 0x10) & 1)) {
      return 0x1028;
    }
    if (param_2 != 0) {
      if ((uint)uVar1 < param_3) {
        return 0x1028;
      }
      if (CARRY2(param_3,param_2 - 1U)) {
        return 0x1028;
      }
      if ((uint)uVar1 < param_3 + (param_2 - 1U)) {
        return 0x1028;
      }
    }
  }
  return 0x1029;
}



// ==== 1010:75d0  FUN_1010_75d0 ====

undefined4 __stdcall16far FUN_1010_75d0(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  if ((int)puVar1[2] < 0xff) {
    FUN_1000_513a(param_2,param_3,puVar1[2] & 0xff);
  }
  else {
    FUN_1000_513a(param_2,param_3,0xff);
    FUN_1000_5192(param_2,param_3,puVar1[2]);
  }
  FUN_1010_7f1e(param_2,param_3,puVar1[2],*param_1,puVar1[1]);
  return CONCAT22(param_3,param_2);
}



// ==== 1010:7652  FUN_1010_7652 ====

undefined4 __stdcall16far FUN_1010_7652(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  int iVar2;
  byte unaff_DI;
  uint unaff_SS;
  undefined1 auStackY_90 [128];
  
  FUN_1028_6e40();
  FUN_1008_2cb4((undefined2 *)param_1);
  FUN_1000_5380(param_2,param_3,auStackY_90 + 0x8a);
  if (unaff_DI == 0xff) {
    FUN_1000_53fa(param_2,param_3,auStackY_90 + 0x88);
  }
  else {
    unaff_SS = (uint)unaff_DI;
  }
  if (unaff_SS != 0) {
    FUN_1008_2c04((undefined2 *)param_1,param_1._2_2_);
    iVar1 = ((undefined2 *)param_1)[1];
    iVar2 = FUN_1010_7c00(param_2,param_3,iVar1,*param_1);
    if (iVar2 != iVar1) {
      FUN_1010_8d58();
    }
  }
  return CONCAT22(param_3,param_2);
}



// ==== 1010:76f6  FUN_1010_76f6 ====

undefined2 * __stdcall16far
FUN_1010_76f6(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  undefined2 *unaff_SS;
  uint local_4a;
  undefined1 local_48 [50];
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined2 uStack_12;
  undefined2 *puStack_10;
  undefined4 uStack_e;
  uint *puStack_a;
  
  FUN_1028_6e40();
  puStack_a = &local_4a;
  uStack_e._2_2_ = param_2;
  uStack_e._0_2_ = param_1;
  puStack_10 = (undefined2 *)param_4;
  uStack_12 = param_3;
  uStack_14 = 0x1028;
  uStack_16 = 0x771b;
  uStack_e = FUN_1000_53fa();
  puStack_10 = (undefined2 *)0x1000;
  uStack_12 = 0x7722;
  FUN_1000_53fa();
  if (local_4a < 0x40) {
    puStack_a = (uint *)local_48;
    uStack_e._2_2_ = local_4a;
    uStack_e._0_2_ = param_4;
    puStack_10 = (undefined2 *)param_3;
    uStack_12 = 0x1000;
    uStack_14 = 0x7740;
    uVar1 = FUN_1010_7c00();
    if (uVar1 == local_4a) {
      local_48[local_4a] = 0;
      puStack_10 = (undefined2 *)&DAT_1038_1010;
      iVar2 = DAT_1038_0068;
      for (iVar3 = DAT_1038_006a; (iVar2 != 0 || (iVar3 != 0)); iVar3 = unaff_SS[9]) {
        puStack_a = (uint *)local_48;
        uStack_e._2_2_ = unaff_SS[1];
        uStack_e._0_2_ = *(undefined2 *)CONCAT22(iVar3,unaff_SS);
        uStack_12 = 0x77a5;
        iVar2 = LSTRCMP();
        if (iVar2 == 0) goto LAB_1010_77c2;
        iVar2 = unaff_SS[8];
        puStack_10 = (undefined2 *)0x1080;
      }
      unaff_SS = (undefined2 *)0x0;
      iVar3 = 0;
      goto LAB_1010_77c2;
    }
  }
  unaff_SS = (undefined2 *)0x0;
  iVar3 = 0;
LAB_1010_77c2:
  return (undefined2 *)CONCAT22(iVar3,unaff_SS);
}



// ==== 1010:77c8  FUN_1010_77c8 ====

void __stdcall16far FUN_1010_77c8(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined4 uVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = LSTRLEN(0x1028,*param_1);
  uVar4 = uVar1;
  uVar3 = FUN_1000_5192(param_2,param_3,((undefined2 *)param_1)[3]);
  FUN_1000_5192(uVar3,uVar4);
  FUN_1010_7f1e(param_2,param_3,uVar1,*param_1,((undefined2 *)param_1)[1]);
  return;
}



// ==== 1010:7824  FUN_1010_7824 ====

undefined2 * __stdcall16far
FUN_1010_7824(undefined2 *param_1,undefined2 param_2,undefined2 param_3,int param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x8b,0x6b80,(undefined2 *)&DAT_1038_1010,param_6,param_7);
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined2 *)param_1;
  puVar4[3] = param_5;
  puVar4[0xc] = param_2;
  puVar4[0xd] = param_3;
  if (param_4 < 0x80) {
    puVar4[5] = 0x80;
    puVar4[0xc] = 0;
    puVar4[0xd] = 0;
  }
  else {
    puVar4[5] = param_4;
  }
  if ((puVar4[0xc] == 0) && (puVar4[0xd] == 0)) {
    uVar1 = FUN_1028_7e41(puVar4[5]);
    puVar4[0xc] = uVar1;
    puVar4[0xd] = param_3;
    puVar4[4] = 0;
  }
  else {
    puVar4[4] = 1;
  }
  if ((puVar4[0xc] == 0) && (puVar4[0xd] == 0)) {
    FUN_1000_3dd2(0xa3,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  iVar2 = FUN_1010_7506(1,puVar4[5],puVar4[0xc],puVar4[0xd]);
  if (iVar2 == 0) {
    FUN_1000_3dd2(0xa4,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  uVar1 = puVar4[0xd];
  puVar4[10] = puVar4[0xc] + puVar4[5];
  puVar4[0xb] = uVar1;
  iVar2 = FUN_1000_50b4(puVar4,uVar5);
  if (iVar2 == 0) {
    uVar1 = puVar4[0xc];
    uVar3 = puVar4[0xd];
  }
  else {
    uVar1 = puVar4[10];
    uVar3 = puVar4[0xb];
  }
  puVar4[8] = uVar1;
  puVar4[9] = uVar3;
  puVar4[6] = param_6;
  puVar4[7] = param_7;
  puVar4[0xf] = 0;
  puVar4[0x10] = 0;
  *param_1 = 0;
  puVar4[1] = 0;
  puVar4[2] = 1;
  if ((puVar4[0xf] != 0) || (puVar4[0x10] != 0)) {
    FUN_1000_3dd2(0xad,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  return param_1;
}



// ==== 1010:79fe  FUN_1010_79fe ====

void __stdcall16far FUN_1010_79fe(undefined4 param_1)

{
  undefined2 *puVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 *puVar5;
  
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  iVar2 = FUN_1010_7506(1,*(int *)(iVar3 + 0x14) - *(int *)(iVar3 + 0x18),
                        *(undefined2 *)(iVar3 + 0x18),*(undefined2 *)(iVar3 + 0x1a));
  if (iVar2 == 0) {
    FUN_1000_3dd2(0xb2,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  puVar5 = (undefined2 *)&DAT_1038_1010;
  iVar2 = FUN_1010_7506(1,*(int *)(iVar3 + 0x14) - *(int *)(iVar3 + 0x10),
                        *(undefined2 *)(iVar3 + 0x10),*(undefined2 *)(iVar3 + 0x12));
  if (iVar2 == 0) {
    puVar5 = (undefined2 *)0x1000;
    FUN_1000_3dd2(0xb3,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  if ((*(int *)(iVar3 + 0x18) == 0) && (*(int *)(iVar3 + 0x1a) == 0)) {
    puVar5 = (undefined2 *)0x1000;
    FUN_1000_3dd2(0xb4,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  if (((*(int *)(iVar3 + 0xc) != 0) || (*(int *)(iVar3 + 0xe) != 0)) &&
     ((*(uint *)(iVar3 + 6) & 2) == 0)) {
    puVar5 = (undefined2 *)&DAT_1038_1010;
    FUN_1010_7bb6(iVar3,uVar4);
  }
  if (*(int *)(iVar3 + 8) == 0) {
    puVar5 = (undefined2 *)0x1028;
    FUN_1028_7e20(*(undefined2 *)(iVar3 + 0x18),*(undefined2 *)(iVar3 + 0x1a));
    *(undefined2 *)(iVar3 + 0x18) = 0;
    *(undefined2 *)(iVar3 + 0x1a) = 0;
  }
  if ((*(int *)(iVar3 + 0x1e) != *(int *)(iVar3 + 0x1e)) ||
     (*(int *)(iVar3 + 0x20) != *(int *)(iVar3 + 0x20))) {
    puVar5 = (undefined2 *)0x1000;
    FUN_1000_3dd2(0xc2,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  iVar2 = *(int *)(iVar3 + 0x20);
  if ((*(int *)(iVar3 + 0x1e) != 0) || (iVar2 != 0)) {
    puVar1 = (undefined2 *)((int)*(undefined4 *)CONCAT22(iVar2,(undefined4 *)0x1) + 4);
    (*(code *)*puVar1)(puVar5,1,iVar2);
  }
  *(undefined2 *)(iVar3 + 0x1e) = 0;
  *(undefined2 *)(iVar3 + 0x20) = 0;
  return;
}



// ==== 1010:7bb6  FUN_1010_7bb6 ====

void __stdcall16far FUN_1010_7bb6(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  FUN_1008_0388(0xc9,0x6b80,(undefined2 *)&DAT_1038_1010,*(undefined2 *)(iVar1 + 0xc),
                *(undefined2 *)(iVar1 + 0xe));
  FUN_1010_818a(iVar1,uVar2);
  *(undefined2 *)(iVar1 + 0xc) = 0;
  *(undefined2 *)(iVar1 + 0xe) = 0;
  return;
}



// ==== 1010:7c00  FUN_1010_7c00 ====

int __stdcall16far FUN_1010_7c00(undefined4 param_1,uint param_2,int param_3,int param_4)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 *puVar7;
  undefined2 *puVar8;
  undefined1 local_24 [2];
  int local_22;
  undefined2 local_20;
  undefined1 local_1a [4];
  undefined2 uStack_16;
  undefined2 *puStack_14;
  int iStack_12;
  undefined2 *puStack_10;
  undefined2 *puStack_e;
  undefined2 *puStack_c;
  undefined2 *local_a;
  
  FUN_1028_6e40();
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  local_a = (undefined2 *)*(undefined2 *)(iVar4 + 0xc);
  puStack_c = (undefined2 *)&DAT_1038_1010;
  puStack_e = (undefined2 *)0x6b80;
  puStack_10 = (undefined2 *)0xd1;
  iStack_12 = 0x1028;
  uVar6 = 0x1008;
  puStack_14 = (undefined2 *)0x7c26;
  FUN_1008_0388();
  if ((param_3 == 0) && (param_4 == 0)) {
    local_a = (undefined2 *)0x6b80;
    puStack_c = (undefined2 *)0xd2;
    puStack_e = (undefined2 *)0x1008;
    uVar6 = 0x1000;
    puStack_10 = (undefined2 *)0x7c4c;
    FUN_1000_3dd2();
  }
  if ((*(int *)(iVar4 + 0x18) == 0) && (*(int *)(iVar4 + 0x1a) == 0)) {
    local_a = (undefined2 *)0x6b80;
    puStack_c = (undefined2 *)0xd3;
    puStack_10 = (undefined2 *)0x7c77;
    puStack_e = (undefined2 *)uVar6;
    FUN_1000_3dd2();
    uVar6 = 0x1000;
  }
  if ((*(int *)(iVar4 + 0x10) == 0) && (*(int *)(iVar4 + 0x12) == 0)) {
    local_a = (undefined2 *)0x6b80;
    puStack_c = (undefined2 *)0xd4;
    puStack_10 = (undefined2 *)0x7ca2;
    puStack_e = (undefined2 *)uVar6;
    FUN_1000_3dd2();
    uVar6 = 0x1000;
  }
  local_a = (undefined2 *)param_3;
  puStack_c = (undefined2 *)param_2;
  puStack_e = (undefined2 *)0x1;
  puVar7 = (undefined2 *)&DAT_1038_1010;
  iStack_12 = 0x7cb2;
  puStack_10 = (undefined2 *)uVar6;
  iVar1 = FUN_1010_7506();
  if (iVar1 == 0) {
    local_a = (undefined2 *)0x6b80;
    puStack_c = (undefined2 *)0xd5;
    puStack_e = (undefined2 *)&DAT_1038_1010;
    puVar7 = (undefined2 *)0x1000;
    puStack_10 = (undefined2 *)0x7cce;
    FUN_1000_3dd2();
  }
  local_a = (undefined2 *)*(undefined2 *)(iVar4 + 0x18);
  puStack_c = (undefined2 *)(*(int *)(iVar4 + 0x14) - *(int *)(iVar4 + 0x18));
  puStack_e = (undefined2 *)0x1;
  puVar8 = (undefined2 *)&DAT_1038_1010;
  iStack_12 = 0x7cf9;
  puStack_10 = puVar7;
  iVar1 = FUN_1010_7506();
  if (iVar1 == 0) {
    local_a = (undefined2 *)0x6b80;
    puStack_c = (undefined2 *)0xd6;
    puStack_e = (undefined2 *)&DAT_1038_1010;
    puVar8 = (undefined2 *)0x1000;
    puStack_10 = (undefined2 *)0x7d15;
    FUN_1000_3dd2();
  }
  local_a = (undefined2 *)*(undefined2 *)(iVar4 + 0x10);
  puStack_c = (undefined2 *)(*(int *)(iVar4 + 0x14) - *(int *)(iVar4 + 0x10));
  puStack_e = (undefined2 *)0x1;
  puVar7 = (undefined2 *)&DAT_1038_1010;
  iStack_12 = 0x7d40;
  puStack_10 = puVar8;
  iVar1 = FUN_1010_7506();
  if (iVar1 == 0) {
    local_a = (undefined2 *)0x6b80;
    puStack_c = (undefined2 *)0xd7;
    puStack_e = (undefined2 *)&DAT_1038_1010;
    puVar7 = (undefined2 *)0x1000;
    puStack_10 = (undefined2 *)0x7d5c;
    FUN_1000_3dd2();
  }
  puStack_e = (undefined2 *)0x7d67;
  puStack_c = puVar7;
  local_a = (undefined2 *)iVar4;
  iVar1 = FUN_1000_50b4();
  if (iVar1 == 0) {
    local_a = (undefined2 *)0x6b80;
    puStack_c = (undefined2 *)0xd8;
    puStack_e = (undefined2 *)0x1000;
    puStack_10 = (undefined2 *)0x7d83;
    FUN_1000_3dd2();
  }
  if (param_2 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = 0;
    uVar6 = 0x1000;
    while (param_2 != 0) {
      if (param_2 < (uint)(*(int *)(iVar4 + 0x14) - *(int *)(iVar4 + 0x10))) {
        uVar2 = param_2;
      }
      else {
        uVar2 = *(int *)(iVar4 + 0x14) - *(int *)(iVar4 + 0x10);
      }
      local_a = (undefined2 *)*(undefined2 *)(iVar4 + 0x12);
      puStack_c = (undefined2 *)*(undefined2 *)(iVar4 + 0x10);
      puStack_e = (undefined2 *)param_4;
      puStack_10 = (undefined2 *)param_3;
      puStack_14 = (undefined2 *)0x7dfc;
      iStack_12 = uVar6;
      FUN_1028_a164();
      *(int *)(iVar4 + 0x10) = *(int *)(iVar4 + 0x10) + uVar2;
      param_3 = param_3 + uVar2;
      param_2 = param_2 - uVar2;
      iVar1 = iVar1 + uVar2;
      uVar6 = 0x1028;
      if (param_2 != 0) {
        local_a = (undefined2 *)0x1028;
        puStack_c = (undefined2 *)0x7e38;
        FUN_1010_6e90();
        local_a = (undefined2 *)local_1a;
        puStack_c = (undefined2 *)&DAT_1038_1010;
        puStack_e = (undefined2 *)0x7e44;
        iVar3 = CATCH();
        if (iVar3 == 0) {
          if (param_2 < *(uint *)(iVar4 + 10)) {
            local_a = (undefined2 *)param_2;
          }
          else {
            local_a = (undefined2 *)*(uint *)(iVar4 + 10);
          }
          puStack_10 = (undefined2 *)0x1080;
          iStack_12 = 0x7e74;
          puStack_e = (undefined2 *)iVar4;
          puStack_c = (undefined2 *)uVar5;
          FUN_1010_83d0();
        }
        else {
          local_a = (undefined2 *)0x1038;
          puStack_c = (undefined2 *)0xac;
          puStack_e = (undefined2 *)0x1080;
          puStack_10 = (undefined2 *)0x7e83;
          iVar3 = FUN_1010_6f8a();
          if (iVar3 != 0) {
            if (*(int *)(local_22 + 4) != 3) {
              local_a = (undefined2 *)&DAT_1038_1010;
              puStack_c = (undefined2 *)0x7ea9;
              FUN_1010_703a();
            }
            iVar3 = *(int *)(iVar4 + 0x14) - *(int *)(iVar4 + 0x18);
            puStack_c = (undefined2 *)*(undefined2 *)(iVar4 + 0x12);
            puStack_e = (undefined2 *)*(undefined2 *)(iVar4 + 0x10);
            puStack_10 = (undefined2 *)param_4;
            puStack_14 = (undefined2 *)&DAT_1038_1010;
            uStack_16 = 0x7edd;
            iStack_12 = param_3;
            local_a = (undefined2 *)iVar3;
            FUN_1028_a164();
            local_a = (undefined2 *)local_24;
            puStack_c = (undefined2 *)0x1028;
            puStack_e = (undefined2 *)0x7ef2;
            FUN_1000_057a();
            return iVar1 + iVar3;
          }
          local_a = (undefined2 *)&DAT_1038_1010;
          puStack_c = (undefined2 *)0x7f00;
          FUN_1010_703a();
        }
        local_a = (undefined2 *)local_24;
        puStack_c = (undefined2 *)&DAT_1038_1010;
        puStack_e = (undefined2 *)0x7f09;
        FUN_1000_057a();
        uVar6 = 0x1000;
      }
    }
  }
  return iVar1;
}



// ==== 1010:7f1e  FUN_1010_7f1e ====

uint __stdcall16far FUN_1010_7f1e(undefined4 param_1,uint param_2,int param_3,undefined2 param_4)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined4 *puVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  undefined2 uVar7;
  
  FUN_1028_6e40();
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  FUN_1008_0388(0xff,0x6b80,(undefined2 *)&DAT_1038_1010,*(undefined2 *)(iVar6 + 0xc),
                *(undefined2 *)(iVar6 + 0xe));
  if ((*(int *)(iVar6 + 0x18) == 0) && (*(int *)(iVar6 + 0x1a) == 0)) {
    FUN_1000_3dd2(0x100,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  if ((*(int *)(iVar6 + 0x10) == 0) && (*(int *)(iVar6 + 0x12) == 0)) {
    FUN_1000_3dd2(0x101,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  iVar4 = FUN_1010_7506(0,param_2,param_3,param_4);
  if (iVar4 == 0) {
    FUN_1000_3dd2(0x102,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  iVar4 = FUN_1010_7506(1,*(int *)(iVar6 + 0x14) - *(int *)(iVar6 + 0x18),
                        *(undefined2 *)(iVar6 + 0x18),*(undefined2 *)(iVar6 + 0x1a));
  if (iVar4 == 0) {
    FUN_1000_3dd2(0x103,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  iVar4 = FUN_1010_7506(1,*(int *)(iVar6 + 0x14) - *(int *)(iVar6 + 0x10),
                        *(undefined2 *)(iVar6 + 0x10),*(undefined2 *)(iVar6 + 0x12));
  if (iVar4 == 0) {
    FUN_1000_3dd2(0x104,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  iVar4 = FUN_1000_50e6(iVar6,uVar7);
  if (iVar4 == 0) {
    uVar5 = FUN_1000_3dd2(0x105,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  else {
    uVar5 = 0;
  }
  while (param_2 != 0) {
    if (param_2 < (uint)(*(int *)(iVar6 + 0x14) - *(int *)(iVar6 + 0x10))) {
      uVar5 = param_2;
    }
    else {
      uVar5 = *(int *)(iVar6 + 0x14) - *(int *)(iVar6 + 0x10);
    }
    FUN_1028_a164(*(undefined2 *)(iVar6 + 0x10),*(undefined2 *)(iVar6 + 0x12),param_3,param_4,uVar5)
    ;
    *(int *)(iVar6 + 0x10) = *(int *)(iVar6 + 0x10) + uVar5;
    param_3 = param_3 + uVar5;
    param_2 = param_2 - uVar5;
    if (param_2 != 0) {
      if ((*(int *)(iVar6 + 0x10) != *(int *)(iVar6 + 0x18)) ||
         (*(int *)(iVar6 + 0x12) != *(int *)(iVar6 + 0x1a))) {
        puVar3 = (undefined4 *)*(undefined4 *)(iVar6 + 0xc);
        puVar2 = (undefined2 *)((int)*puVar3 + 0x30);
        (*(code *)*puVar2)(0x1028,(undefined4 *)puVar3,(int)((ulong)puVar3 >> 0x10),
                           *(int *)(iVar6 + 0x10) - *(int *)(iVar6 + 0x18),
                           *(undefined2 *)(iVar6 + 0x18),*(undefined2 *)(iVar6 + 0x1a));
      }
      uVar5 = *(uint *)(iVar6 + 0x18);
      uVar1 = *(undefined2 *)(iVar6 + 0x1a);
      *(uint *)(iVar6 + 0x10) = uVar5;
      *(undefined2 *)(iVar6 + 0x12) = uVar1;
    }
  }
  return uVar5;
}



// ==== 1010:818a  FUN_1010_818a ====

void __stdcall16far FUN_1010_818a(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined4 *puVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  
  FUN_1028_6e40();
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  if ((*(int *)(iVar5 + 0x18) == 0) && (*(int *)(iVar5 + 0x1a) == 0)) {
    FUN_1000_3dd2(0x11c,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  if ((*(int *)(iVar5 + 0x10) == 0) && (*(int *)(iVar5 + 0x12) == 0)) {
    FUN_1000_3dd2(0x11d,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  FUN_1008_0388(0x11e,0x6b80,(undefined2 *)&DAT_1038_1010,*(undefined2 *)(iVar5 + 0xc),
                *(undefined2 *)(iVar5 + 0xe));
  if ((*(int *)(iVar5 + 0x18) == 0) && (*(int *)(iVar5 + 0x1a) == 0)) {
    FUN_1000_3dd2(0x11f,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  if ((*(int *)(iVar5 + 0x10) == 0) && (*(int *)(iVar5 + 0x12) == 0)) {
    FUN_1000_3dd2(0x120,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  iVar4 = FUN_1010_7506(1,*(int *)(iVar5 + 0x14) - *(int *)(iVar5 + 0x18),
                        *(undefined2 *)(iVar5 + 0x18),*(undefined2 *)(iVar5 + 0x1a));
  if (iVar4 == 0) {
    FUN_1000_3dd2(0x121,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  iVar4 = FUN_1010_7506(1,*(int *)(iVar5 + 0x14) - *(int *)(iVar5 + 0x10),
                        *(undefined2 *)(iVar5 + 0x10),*(undefined2 *)(iVar5 + 0x12));
  if (iVar4 == 0) {
    FUN_1000_3dd2(0x122,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  iVar4 = FUN_1000_50b4(iVar5,uVar6);
  if (iVar4 == 0) {
    if ((*(int *)(iVar5 + 0x10) != *(int *)(iVar5 + 0x18)) ||
       (*(int *)(iVar5 + 0x12) != *(int *)(iVar5 + 0x1a))) {
      puVar3 = (undefined4 *)*(undefined4 *)(iVar5 + 0xc);
      puVar2 = (undefined2 *)((int)*puVar3 + 0x30);
      (*(code *)*puVar2)(0x1000,(undefined4 *)puVar3,(int)((ulong)puVar3 >> 0x10),
                         *(int *)(iVar5 + 0x10) - *(int *)(iVar5 + 0x18),
                         *(undefined2 *)(iVar5 + 0x18),*(undefined2 *)(iVar5 + 0x1a));
      puVar3 = (undefined4 *)*(undefined4 *)(iVar5 + 0xc);
      puVar2 = (undefined2 *)((int)*puVar3 + 0x40);
      (*(code *)*puVar2)(0x1000,(undefined4 *)puVar3,(int)((ulong)puVar3 >> 0x10));
    }
    uVar1 = *(undefined2 *)(iVar5 + 0x1a);
    *(undefined2 *)(iVar5 + 0x10) = *(undefined2 *)(iVar5 + 0x18);
    *(undefined2 *)(iVar5 + 0x12) = uVar1;
  }
  else {
    iVar4 = -(*(int *)(iVar5 + 0x14) - *(int *)(iVar5 + 0x10));
    puVar3 = (undefined4 *)*(undefined4 *)(iVar5 + 0xc);
    puVar2 = (undefined2 *)((int)*puVar3 + 0x20);
    (*(code *)*puVar2)(0x1000,(undefined4 *)puVar3,(int)((ulong)puVar3 >> 0x10),1,iVar4,iVar4 >> 0xf
                      );
    uVar1 = *(undefined2 *)(iVar5 + 0x16);
    *(undefined2 *)(iVar5 + 0x10) = *(undefined2 *)(iVar5 + 0x14);
    *(undefined2 *)(iVar5 + 0x12) = uVar1;
  }
  return;
}



// ==== 1010:83d0  FUN_1010_83d0 ====

void __stdcall16far FUN_1010_83d0(undefined4 param_1,uint param_2)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined4 *puVar3;
  int iVar4;
  uint uVar5;
  undefined2 *puVar6;
  int iVar7;
  
  FUN_1028_6e40();
  iVar4 = FUN_1000_50b4((int)param_1,param_1._2_2_);
  if (iVar4 == 0) {
    FUN_1000_3dd2(0x13a,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  FUN_1008_0388(0x13b,0x6b80,(undefined2 *)&DAT_1038_1010,*(undefined2 *)((int)param_1 + 0xc),
                *(undefined2 *)((int)param_1 + 0xe));
  if ((*(int *)((int)param_1 + 0x18) == 0) && (*(int *)((int)param_1 + 0x1a) == 0)) {
    FUN_1000_3dd2(0x13c,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  if ((*(int *)((int)param_1 + 0x10) == 0) && (*(int *)((int)param_1 + 0x12) == 0)) {
    FUN_1000_3dd2(0x13d,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 == 0) {
    FUN_1000_3dd2(0x13e,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  iVar4 = FUN_1010_7506(1,*(int *)((int)param_1 + 0x14) - *(int *)((int)param_1 + 0x18),
                        *(undefined2 *)((int)param_1 + 0x18),*(undefined2 *)((int)param_1 + 0x1a));
  if (iVar4 == 0) {
    FUN_1000_3dd2(0x13f,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  puVar6 = (undefined2 *)&DAT_1038_1010;
  iVar4 = FUN_1010_7506(1,*(int *)((int)param_1 + 0x14) - *(int *)((int)param_1 + 0x10),
                        *(undefined2 *)((int)param_1 + 0x10),*(undefined2 *)((int)param_1 + 0x12));
  if (iVar4 == 0) {
    puVar6 = (undefined2 *)0x1000;
    FUN_1000_3dd2(0x140,0x6b80,(undefined2 *)&DAT_1038_1010);
  }
  if (*(uint *)((int)param_1 + 0x18) < *(uint *)((int)param_1 + 0x10)) {
    iVar4 = *(int *)((int)param_1 + 0x14) - *(int *)((int)param_1 + 0x10);
    if (0 < iVar4) {
      iVar4 = *(int *)((int)param_1 + 0x14) - *(int *)((int)param_1 + 0x10);
      puVar6 = (undefined2 *)0x1028;
      FUN_1028_a164(*(undefined2 *)((int)param_1 + 0x18),*(undefined2 *)((int)param_1 + 0x1a),
                    *(undefined2 *)((int)param_1 + 0x10),*(undefined2 *)((int)param_1 + 0x12),iVar4,
                    0);
    }
    iVar7 = *(int *)((int)param_1 + 0x1a);
    puVar3 = (undefined4 *)*(undefined4 *)((int)param_1 + 0xc);
    puVar2 = (undefined2 *)((int)*puVar3 + 0x2c);
    uVar5 = (*(code *)*puVar2)(puVar6,(undefined4 *)puVar3,(int)((ulong)puVar3 >> 0x10),
                               *(int *)((int)param_1 + 10) - iVar7,
                               *(int *)((int)param_1 + 0x18) + iVar4);
    uVar1 = *(undefined2 *)((int)param_1 + 0x1a);
    *(undefined2 *)((int)param_1 + 0x10) = *(undefined2 *)((int)param_1 + 0x18);
    *(undefined2 *)((int)param_1 + 0x12) = uVar1;
    uVar1 = *(undefined2 *)((int)param_1 + 0x1a);
    *(int *)((int)param_1 + 0x14) = *(int *)((int)param_1 + 0x18) + iVar7 + uVar5;
    *(undefined2 *)((int)param_1 + 0x16) = uVar1;
    if (uVar5 < param_2) {
      FUN_1010_8d58(3);
    }
  }
  return;
}



// ==== 1010:861a  FUN_1010_861a ====

void __stdcall16far FUN_1010_861a(undefined4 param_1,undefined4 *param_2)

{
  int iVar1;
  int iVar2;
  int extraout_DX;
  int extraout_DX_00;
  int extraout_DX_01;
  undefined2 extraout_DX_02;
  undefined2 *puVar3;
  undefined4 uVar4;
  int *piVar5;
  uint *puVar6;
  undefined2 *puVar7;
  undefined2 uVar8;
  undefined4 *puVar9;
  
  FUN_1028_6e40();
  uVar4 = FUN_1000_50e6((int)param_1,param_1._2_2_);
  iVar2 = (int)((ulong)uVar4 >> 0x10);
  if ((int)uVar4 == 0) {
    FUN_1000_3dd2(0x2b,0x6b8c,(undefined2 *)&DAT_1038_1010);
    iVar2 = extraout_DX;
  }
  if ((*(int *)((int)param_1 + 0x18) == 0) && (*(int *)((int)param_1 + 0x1a) == 0)) {
    FUN_1000_3dd2(0x2c,0x6b8c,(undefined2 *)&DAT_1038_1010);
    iVar2 = extraout_DX_00;
  }
  if ((*(int *)((int)param_1 + 0x10) == 0) && (*(int *)((int)param_1 + 0x12) == 0)) {
    FUN_1000_3dd2(0x2d,0x6b8c,(undefined2 *)&DAT_1038_1010);
    iVar2 = extraout_DX_01;
  }
  if ((*(int *)((int)param_1 + 0x1e) == 0) && (*(int *)((int)param_1 + 0x20) == 0)) {
    iVar1 = FUN_1008_0a1e(0x16,0x6b8c,(undefined2 *)&DAT_1038_1010,0x32);
    if ((iVar1 == 0) && (iVar2 == 0)) {
      uVar4 = 0;
    }
    else {
      uVar4 = FUN_1018_865a(10,10,10);
    }
    *(undefined2 *)((int)param_1 + 0x1e) = (int)uVar4;
    *(undefined2 *)((int)param_1 + 0x20) = (int)((ulong)uVar4 >> 0x10);
    FUN_1018_86f4(*(undefined2 *)((int)param_1 + 0x1e),*(undefined2 *)((int)param_1 + 0x20),0x43);
    FUN_1000_753a(*(undefined2 *)((int)param_1 + 0x1e),*(undefined2 *)((int)param_1 + 0x20),0,0,0);
    *(undefined2 *)((int)param_1 + 0x1c) = 1;
  }
  if (((undefined4 *)param_2 == (undefined4 *)0x0) && (param_2._2_2_ == 0)) {
    FUN_1000_5192((int)param_1,param_1._2_2_,0);
  }
  else {
    iVar2 = FUN_1008_06b6((undefined4 *)param_2,param_2._2_2_);
    if (iVar2 == 0) {
      FUN_1010_73a2();
    }
    else {
      piVar5 = (int *)FUN_1018_8bdc(*(undefined2 *)((int)param_1 + 0x1e),
                                    *(undefined2 *)((int)param_1 + 0x20),(undefined4 *)param_2,
                                    param_2._2_2_);
      if (*piVar5 == 0) {
        (*(code *)*(undefined2 *)(undefined2 *)*param_2)(0x1018,(undefined4 *)param_2,param_2._2_2_)
        ;
        uVar8 = extraout_DX_02;
        puVar6 = (uint *)FUN_1018_8bdc(*(undefined2 *)((int)param_1 + 0x1e),
                                       *(undefined2 *)((int)param_1 + 0x20),extraout_DX_02,
                                       extraout_DX_02);
        if (*puVar6 == 0) {
          FUN_1000_5192((int)param_1,param_1._2_2_,0xffff);
          FUN_1010_77c8(param_1._2_2_,uVar8,(int)param_1,param_1._2_2_);
          *(int *)((int)param_1 + 0x1c) = *(int *)((int)param_1 + 0x1c) + 1;
          puVar7 = (undefined2 *)
                   FUN_1018_8bdc(*(undefined2 *)((int)param_1 + 0x1e),
                                 *(undefined2 *)((int)param_1 + 0x20),uVar8,uVar8);
          *puVar7 = uVar8;
          if (0x7ffe < *(uint *)((int)param_1 + 0x1c)) {
            FUN_1010_8d58(5);
          }
        }
        else {
          FUN_1000_5192((int)param_1,param_1._2_2_,*puVar6 | 0x8000);
        }
        *(int *)((int)param_1 + 0x1c) = *(int *)((int)param_1 + 0x1c) + 1;
        puVar3 = (undefined2 *)0x1018;
        puVar9 = (undefined4 *)param_2;
        puVar7 = (undefined2 *)
                 FUN_1018_8bdc(*(undefined2 *)((int)param_1 + 0x1e),
                               *(undefined2 *)((int)param_1 + 0x20),(undefined4 *)param_2,
                               param_2._2_2_);
        *puVar7 = puVar9;
        if (0x7ffe < *(uint *)((int)param_1 + 0x1c)) {
          puVar3 = (undefined2 *)&DAT_1038_1010;
          FUN_1010_8d58(5);
        }
        puVar7 = (undefined2 *)((int)*param_2 + 8);
        (*(code *)*puVar7)(puVar3,(undefined4 *)param_2,param_2._2_2_,(int)param_1,param_1._2_2_);
      }
      else {
        FUN_1000_5192((int)param_1,param_1._2_2_,*piVar5);
      }
    }
  }
  return;
}



// ==== 1010:88b6  FUN_1010_88b6 ====

/* WARNING: Removing unreachable block (ram,0x10108ba3) */

undefined4 * __stdcall16far FUN_1010_88b6(undefined4 *param_1,undefined4 param_2)

{
  undefined2 *puVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  int extraout_DX;
  int extraout_DX_00;
  int extraout_DX_01;
  int unaff_DI;
  undefined4 uVar6;
  undefined4 *puVar7;
  long lVar8;
  undefined4 *puVar9;
  undefined2 uVar10;
  
  FUN_1028_6e40();
  if ((((int)param_2 != 0) || (param_2._2_2_ != 0)) && (iVar2 = FUN_1010_7506(), iVar2 == 0)) {
    FUN_1000_3dd2();
  }
  uVar6 = FUN_1000_50b4();
  iVar2 = (int)((ulong)uVar6 >> 0x10);
  if ((int)uVar6 == 0) {
    FUN_1000_3dd2();
    iVar2 = extraout_DX;
  }
  if ((*(int *)((undefined4 *)param_1 + 6) == 0) &&
     (*(int *)((int)(undefined4 *)param_1 + 0x1a) == 0)) {
    FUN_1000_3dd2();
    iVar2 = extraout_DX_00;
  }
  if ((*(int *)((undefined4 *)param_1 + 4) == 0) &&
     (*(int *)((int)(undefined4 *)param_1 + 0x12) == 0)) {
    FUN_1000_3dd2();
    iVar2 = extraout_DX_01;
  }
  if ((((int)param_2 != 0) || (param_2._2_2_ != 0)) && (*(int *)((int)param_2 + 6) == -1)) {
    FUN_1010_73a2();
  }
  if ((*(int *)((int)(undefined4 *)param_1 + 0x1e) == 0) &&
     (*(int *)((undefined4 *)param_1 + 8) == 0)) {
    iVar3 = FUN_1008_0a1e();
    if ((iVar3 == 0) && (iVar2 == 0)) {
      uVar6 = 0;
    }
    else {
      uVar6 = FUN_1010_1a8a();
    }
    *(undefined2 *)((int)(undefined4 *)param_1 + 0x1e) = (int)uVar6;
    *(int *)((undefined4 *)param_1 + 8) = (int)((ulong)uVar6 >> 0x10);
    FUN_1010_1b4c();
    FUN_1000_604a(*(undefined2 *)((int)(undefined4 *)param_1 + 0x1e),
                  *(undefined2 *)((undefined4 *)param_1 + 8));
    *(undefined2 *)((undefined4 *)param_1 + 7) = 1;
  }
  FUN_1000_53fa();
  if (-1 < (long)param_1) {
    uVar4 = FUN_1000_5fa4();
    if (uVar4 < 0x1000) {
      FUN_1010_8d58();
    }
    puVar7 = (undefined4 *)FUN_1000_5fea();
    puVar9 = (undefined4 *)puVar7;
    if (puVar7 == (undefined4 *)0x0) {
      return (undefined4 *)0x0;
    }
    if (((int)param_2 == 0) && (param_2._2_2_ == 0)) {
      return puVar7;
    }
    uVar10 = 0x8ab8;
    iVar2 = FUN_1008_0282();
    if (iVar2 == 0) {
      FUN_1010_8d58();
      return (undefined4 *)CONCAT22(uVar10,puVar9);
    }
    return (undefined4 *)CONCAT22(uVar10,puVar9);
  }
  if (param_1._2_2_ == 0xffff) {
    if (0x7ffe < *(uint *)((undefined4 *)param_1 + 7)) {
      FUN_1010_8d58();
    }
    lVar8 = FUN_1010_76f6();
    if (lVar8 == 0) {
      FUN_1010_8d58();
      return (undefined4 *)0x0;
    }
    if (*(int *)((int)lVar8 + 6) != unaff_DI) {
      FUN_1010_8d58();
      return (undefined4 *)0x0;
    }
    *(int *)((undefined4 *)param_1 + 7) = *(int *)((undefined4 *)param_1 + 7) + 1;
    FUN_1010_1fd2(*(undefined2 *)((int)(undefined4 *)param_1 + 0x1e),
                  *(undefined2 *)((undefined4 *)param_1 + 8),1);
    if (0x7ffe < *(uint *)((undefined4 *)param_1 + 7)) {
      FUN_1000_3dd2();
    }
  }
  else {
    uVar4 = param_1._2_2_ & 0x7fff;
    uVar5 = FUN_1000_5fa4();
    if (uVar5 < uVar4) {
      FUN_1010_8d58();
    }
    FUN_1000_5fea();
  }
  lVar8 = FUN_1008_0550();
  if (lVar8 == 0) {
    FUN_1010_732e();
  }
  *(int *)((undefined4 *)param_1 + 7) = *(int *)((undefined4 *)param_1 + 7) + 1;
  FUN_1010_1fd2(*(undefined2 *)((int)(undefined4 *)param_1 + 0x1e),
                *(undefined2 *)((undefined4 *)param_1 + 8),1);
  puVar1 = (undefined2 *)((int)*param_1 + 8);
  (*(code *)*puVar1)((undefined2 *)&DAT_1038_1010,(undefined4 *)param_1);
  if ((((int)param_2 != 0) || (param_2._2_2_ != 0)) &&
     (iVar2 = FUN_1008_0282(param_1,(int)param_2,param_2._2_2_), iVar2 == 0)) {
    FUN_1010_8d58(6);
  }
  FUN_1008_0388(0xcd,0x6b8c,(undefined2 *)&DAT_1038_1010,param_1);
  return param_1;
}



// ==== 1010:8c94  FUN_1010_8c94 ====

void __cdecl16far FUN_1010_8c94(void)

{
  FUN_1008_06f4(0x115e,0xac,0x1038);
  return;
}



// ==== 1010:8cb0  FUN_1010_8cb0 ====

undefined4 __stdcall16far FUN_1010_8cb0(void)

{
  FUN_1028_6e40();
  return 0x103800ac;
}



// ==== 1010:8d58  FUN_1010_8d58 ====

void __stdcall16far FUN_1010_8d58(uint param_1)

{
  int iVar1;
  undefined2 *in_DX;
  undefined2 uVar2;
  undefined4 uVar3;
  undefined2 *puVar4;
  
  FUN_1028_6e40();
  if (((int)param_1 < 0) || (7 < param_1)) {
    puVar4 = (undefined2 *)&DAT_1038_1010;
  }
  else {
    in_DX = (undefined2 *)*(undefined2 *)(param_1 * 4 + 0x6bee);
    puVar4 = in_DX;
  }
  FUN_1010_8ecc(0x754,0x1000,puVar4);
  uVar2 = 0x1008;
  iVar1 = FUN_1008_0a1e(6,0x6b98,(undefined2 *)&DAT_1038_1010,0x59);
  if ((iVar1 == 0) && (in_DX == (undefined2 *)0x0)) {
    uVar3 = 0;
  }
  else {
    uVar2 = 0x1000;
    uVar3 = FUN_1000_3fb8(iVar1,in_DX,param_1);
  }
  FUN_1010_705a(uVar2,0,uVar3);
  return;
}



// ==== 1010:8e04  FUN_1010_8e04 ====

void __cdecl16far FUN_1010_8e04(void)

{
  FUN_1010_8c94();
  return;
}



// ==== 1010:8e16  FUN_1010_8e16 ====

void __cdecl16far FUN_1010_8e16(void)

{
  FUN_1000_37f4(0x1164,0x1038,0,0);
  DAT_1038_1160 = 0x1164;
  DAT_1038_1162 = 0x1038;
  return;
}



// ==== 1010:8e40  FUN_1010_8e40 ====

undefined2 __cdecl16far FUN_1010_8e40(void)

{
  FUN_1028_6e40();
  DAT_1038_00c0 =
       GETPRIVATEPROFILEINT
                 (0x1028,0x6c26,(undefined2 *)&DAT_1038_1010,0,0x6c3a,(undefined2 *)&DAT_1038_1010,
                  0x6c2e);
  DAT_1038_00c2 =
       GETPRIVATEPROFILEINT
                 (0x1080,0x6c26,(undefined2 *)&DAT_1038_1010,0,0x6c48,(undefined2 *)&DAT_1038_1010,
                  0x6c2e);
  return 1;
}



// ==== 1010:8ea2  FUN_1010_8ea2 ====

void __stdcall16far FUN_1010_8ea2(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1000_3b6a(DAT_1038_1160,DAT_1038_1162,param_1,param_2);
  return;
}



// ==== 1010:8ecc  FUN_1010_8ecc ====

void __cdecl16far FUN_1010_8ecc(void)

{
  uint uVar1;
  int iVar2;
  int extraout_DX;
  int unaff_SS;
  undefined1 local_20a [500];
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined1 *puStack_12;
  
  FUN_1028_6e40();
  if (DAT_1038_00c0 != 0) {
    puStack_12 = local_20a;
    uStack_14 = 0x1028;
    uStack_16 = 0x8f1f;
    uVar1 = FUN_1028_84b6();
    if (0x1ff < uVar1) {
      FUN_1000_3dd2();
      unaff_SS = extraout_DX;
    }
    if (((DAT_1038_00c2 & 1) != 0) && ((iVar2 = FUN_1018_0018(), iVar2 != 0 || (unaff_SS != 0)))) {
      FUN_1018_0018();
      puStack_12 = (undefined1 *)DAT_1038_1160;
      uStack_14 = 0x1018;
      uStack_16 = 0x8f8a;
      FUN_1000_388c();
      puStack_12 = (undefined1 *)0x8f91;
      FUN_1000_388c();
    }
    puStack_12 = (undefined1 *)0x8fa6;
    FUN_1000_388c();
  }
  return;
}



// ==== 1010:8fae  FUN_1010_8fae ====

void __cdecl16far FUN_1010_8fae(void)

{
  FUN_1028_6e40();
  FUN_1010_8ecc(0xb6c,0x1000);
  FUN_1010_da7c();
  FUN_1028_832a();
  return;
}



// ==== 1010:8fda  FUN_1010_8fda ====

/* WARNING: Removing unreachable block (ram,0x10109031) */

uint __cdecl16far FUN_1010_8fda(uint param_1,uint param_2,int param_3)

{
  uint local_8;
  uint uVar1;
  
  FUN_1028_6e40();
  local_8 = -param_3;
  uVar1 = (uint)(param_3 == 0);
  if ((param_2 <= uVar1) && ((param_2 < uVar1 || (param_1 < local_8)))) {
    local_8 = param_1;
    uVar1 = param_2;
  }
  if ((uVar1 != 0) || (0x4000 < local_8)) {
    local_8 = 0x4000;
  }
  return local_8;
}



// ==== 1010:9056  FUN_1010_9056 ====

/* WARNING: Removing unreachable block (ram,0x10109138) */

undefined2 * __stdcall16far
FUN_1010_9056(undefined4 *param_1,undefined2 *param_2,int param_3,uint param_4,undefined2 *param_5)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  uint uVar4;
  bool bVar5;
  undefined2 *puVar6;
  int iVar7;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x26,0x6c54,(undefined2 *)&DAT_1038_1010,(undefined4 *)param_1,param_1._2_2_);
  puVar6 = param_2;
  iVar7 = param_3;
  while( true ) {
    if ((iVar7 == 0) && (puVar6 == (undefined2 *)0x0)) goto LAB_1010_914d;
    puVar2 = (undefined2 *)FUN_1010_8fda(param_5,iVar7,param_4);
    puVar1 = (undefined2 *)((int)*param_1 + 0x2c);
    puVar6 = param_5;
    puVar3 = (undefined2 *)
             (*(code *)*puVar1)((undefined2 *)&DAT_1038_1010,(undefined4 *)param_1,param_1._2_2_,
                                puVar2,param_4);
    if (puVar3 < puVar2) break;
    if (puVar3 != puVar2) {
      puVar6 = (undefined2 *)&DAT_1038_1010;
      puVar2 = (undefined2 *)0x2f;
      FUN_1000_3dd2(0x2f,0x6c54,(undefined2 *)&DAT_1038_1010);
    }
    iVar7 = iVar7 - (uint)(puVar6 < puVar2);
    bVar5 = CARRY2((uint)puVar2,param_4);
    param_4 = (int)puVar2 + param_4;
    param_5 = param_5 + (uint)bVar5 * 8;
    puVar6 = (undefined2 *)((int)puVar6 - (int)puVar2);
  }
  bVar5 = param_2 < puVar6;
  uVar4 = (int)param_2 - (int)puVar6;
  param_2 = (undefined2 *)(uVar4 + (int)puVar3);
  param_3 = ((param_3 - iVar7) - (uint)bVar5) + (uint)CARRY2(uVar4,(uint)puVar3);
LAB_1010_914d:
  return (undefined2 *)CONCAT22(param_3,param_2);
}



// ==== 1010:91fa  FUN_1010_91fa ====

void __cdecl16far FUN_1010_91fa(void)

{
  FUN_1008_06f4(0x117a,0xf6,0x1038);
  return;
}



// ==== 1010:9216  FUN_1010_9216 ====

undefined4 __stdcall16far FUN_1010_9216(void)

{
  FUN_1028_6e40();
  return 0x103800f6;
}



// ==== 1010:9232  FUN_1010_9232 ====

void __stdcall16far FUN_1010_9232(int param_1,int param_2)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if ((param_1 != 0) || (param_2 != 0)) {
    uVar1 = FUN_1010_94a6(param_1,param_2);
    FUN_1010_9356(param_1,param_2,uVar1);
  }
  return;
}



// ==== 1010:9356  FUN_1010_9356 ====

void __stdcall16far FUN_1010_9356(undefined2 param_1,undefined2 param_2,uint param_3)

{
  int iVar1;
  undefined2 *in_DX;
  undefined2 uVar2;
  undefined4 uVar3;
  undefined2 *puVar4;
  
  FUN_1028_6e40();
  if (((int)param_3 < 0) || (0xe < param_3)) {
    puVar4 = (undefined2 *)&DAT_1038_1010;
  }
  else {
    in_DX = (undefined2 *)*(undefined2 *)(param_3 * 4 + 0x6d14);
    puVar4 = in_DX;
  }
  FUN_1010_8ecc(0xbd2,0x1000,param_2,puVar4,param_1);
  uVar2 = 0x1008;
  iVar1 = FUN_1008_099a(10);
  if ((iVar1 == 0) && (in_DX == (undefined2 *)0x0)) {
    uVar3 = 0;
  }
  else {
    uVar2 = 0x1000;
    uVar3 = FUN_1000_3ff8(param_1,param_2,param_1,param_2,param_3);
  }
  FUN_1010_705a(uVar2,0,uVar3);
  return;
}



// ==== 1010:9406  FUN_1010_9406 ====

undefined2 __stdcall16far FUN_1010_9406(int param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if (param_1 == 1) {
LAB_1010_9419:
    uVar1 = 5;
  }
  else {
    if (param_1 == 2) {
      return 2;
    }
    if (param_1 != 5) {
      if (param_1 == 9) {
        return 6;
      }
      if (param_1 == 0xd) goto LAB_1010_9419;
      if (param_1 != 0x16) {
        if (param_1 == 0x17) {
          return 2;
        }
        if (param_1 == 0x18) {
          return 4;
        }
        if (param_1 == 0x1c) {
          return 0xd;
        }
        if (param_1 == 0x24) {
          return 0xb;
        }
        return 1;
      }
    }
    uVar1 = 10;
  }
  return uVar1;
}



// ==== 1010:94a6  FUN_1010_94a6 ====

undefined4 __stdcall16far FUN_1010_94a6(int param_1,undefined2 param_2)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if (param_1 == 1) {
    uVar1 = 1;
  }
  else if (param_1 == 2) {
    uVar1 = 2;
  }
  else if (param_1 == 3) {
    uVar1 = 3;
  }
  else if (param_1 == 4) {
    uVar1 = 4;
  }
  else if (param_1 == 5) {
    uVar1 = 5;
  }
  else if (param_1 == 6) {
    uVar1 = 6;
  }
  else if (param_1 == 0xf) {
    uVar1 = 3;
  }
  else if (param_1 == 0x10) {
    uVar1 = 7;
  }
  else if (param_1 == 0x12) {
    uVar1 = 8;
  }
  else if (param_1 == 0x19) {
    uVar1 = 9;
  }
  else if (param_1 == 0x1d) {
    uVar1 = 10;
  }
  else if (param_1 == 0x1e) {
    uVar1 = 10;
  }
  else if (param_1 == 0x1f) {
    uVar1 = 10;
  }
  else if (param_1 == 0x20) {
    uVar1 = 0xb;
  }
  else if (param_1 == 0x21) {
    uVar1 = 0xc;
  }
  else if (param_1 == 0x23) {
    uVar1 = 4;
  }
  else if (param_1 == 0x24) {
    uVar1 = 0xb;
  }
  else if (param_1 == 0x41) {
    uVar1 = 5;
  }
  else if (param_1 == 0x43) {
    uVar1 = 2;
  }
  else if (param_1 == 0x52) {
    uVar1 = 5;
  }
  else if (param_1 == 0x58) {
    uVar1 = 10;
  }
  else {
    uVar1 = 1;
  }
  return CONCAT22(param_2,uVar1);
}



// ==== 1010:95f4  FUN_1010_95f4 ====

void __cdecl16far FUN_1010_95f4(void)

{
  FUN_1010_91fa();
  return;
}



// ==== 1010:9606  FUN_1010_9606 ====

void __stdcall16far FUN_1010_9606(int *param_1,undefined2 param_2,undefined2 param_3,int param_4)

{
  int iVar1;
  int *piVar2;
  undefined2 uVar3;
  int iVar4;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  piVar2 = (int *)param_1;
  if (piVar2[3] < piVar2[2] + param_4) {
    iVar1 = piVar2[1];
    iVar4 = piVar2[2];
    FUN_1008_2f52(piVar2,uVar3,param_2,param_3,param_4,iVar4,iVar1,iVar4);
    if ((iVar4 == 0) && (iVar1 == 0)) {
      FUN_1000_3dd2(0x27,0x6d66,(undefined2 *)&DAT_1038_1010);
    }
    FUN_1008_2b5e(iVar1);
  }
  else {
    FUN_1028_9bf0(*param_1 + piVar2[2],piVar2[1],param_2,param_3,param_4);
    piVar2[2] = piVar2[2] + param_4;
  }
  if (piVar2[3] < piVar2[2]) {
    FUN_1000_3dd2(0x30,0x6d66,(undefined2 *)&DAT_1038_1010);
  }
  *(undefined1 *)(*param_1 + piVar2[2]) = 0;
  return;
}



// ==== 1010:970a  FUN_1010_970a ====

undefined4 __stdcall16far
FUN_1010_970a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1000_411e(param_3,param_4);
  FUN_1010_9606(param_1,param_2,param_3,param_4,uVar1);
  return CONCAT22(param_2,param_1);
}



// ==== 1010:9746  FUN_1010_9746 ====

undefined4 __stdcall16far FUN_1010_9746(undefined2 param_1,undefined2 param_2,undefined1 param_3)

{
  undefined2 unaff_SS;
  
  FUN_1028_6e40();
  FUN_1010_9606(param_1,param_2,&param_3,unaff_SS,1);
  return CONCAT22(param_2,param_1);
}



// ==== 1010:9776  FUN_1010_9776 ====

undefined4 __stdcall16far FUN_1010_9776(undefined2 param_1,undefined2 param_2,undefined2 *param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_3 >> 0x10);
  FUN_1010_9606(param_1,param_2,*param_3,((undefined2 *)param_3)[1],((undefined2 *)param_3)[2]);
  return CONCAT22(param_2,param_1);
}



// ==== 1010:97ae  FUN_1010_97ae ====

undefined2 * __stdcall16far FUN_1010_97ae(undefined2 *param_1,int param_2,char param_3)

{
  int iVar1;
  
  FUN_1028_6e40();
  iVar1 = FUN_1008_8b26(param_3);
  if (iVar1 != 0) {
    FUN_1000_3dd2(0x20,0x6d74,(undefined2 *)&DAT_1038_1010);
  }
  if (param_2 < 1) {
    FUN_1008_2b26((undefined2 *)param_1,param_1._2_2_);
  }
  else {
    FUN_1008_2c04((undefined2 *)param_1,param_1._2_2_,param_2);
    FUN_1028_9c4e(*param_1,((undefined2 *)param_1)[1],(int)param_3,param_2);
  }
  return param_1;
}



// ==== 1010:98b4  FUN_1010_98b4 ====

undefined4 __stdcall16far FUN_1010_98b4(undefined2 param_1,undefined2 param_2,undefined1 param_3)

{
  int iVar1;
  undefined2 unaff_SS;
  
  FUN_1028_6e40();
  iVar1 = FUN_1008_8b26(param_3);
  if (iVar1 != 0) {
    FUN_1000_3dd2(0x4f,0x6d74,(undefined2 *)&DAT_1038_1010);
  }
  FUN_1008_2e5c(param_1,param_2,&param_3,unaff_SS,1);
  return CONCAT22(param_2,param_1);
}



// ==== 1010:9978  FUN_1010_9978 ====

undefined4 __stdcall16far
FUN_1010_9978(undefined2 *param_1,undefined1 param_2,undefined2 param_3,undefined1 *param_4)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  undefined1 *local_c;
  
  FUN_1028_6e40();
  local_c = (undefined1 *)0x1028;
  FUN_1008_2ba4();
  local_c = &param_2;
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  FUN_1008_2f52(&local_c,unaff_SS,*param_1,((undefined2 *)param_1)[1],((undefined2 *)param_1)[2]);
  local_c = param_4;
  FUN_1008_2bcc(param_3);
  local_c = (undefined1 *)0x1008;
  FUN_1008_2d28();
  return CONCAT22(param_4,param_3);
}



// ==== 1010:99e4  FUN_1010_99e4 ====

undefined4 __stdcall16far
FUN_1010_99e4(undefined4 param_1,int param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  FUN_1010_9a20((int)param_1,uVar1,*(int *)((int)param_1 + 4) - param_2,param_2,param_3,param_4);
  return CONCAT22(param_4,param_3);
}



// ==== 1010:9a20  FUN_1010_9a20 ====

undefined4 __stdcall16far
FUN_1010_9a20(undefined4 param_1,int param_2,int param_3,undefined2 param_4,int param_5)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  int local_c;
  int *piStack_a;
  
  iVar3 = 0x1028;
  FUN_1028_6e40();
  if (param_3 < 0) {
    piStack_a = (int *)0x6d74;
    local_c = 0x70;
    iVar3 = 0x1000;
    FUN_1000_3dd2();
  }
  if (param_2 < 0) {
    piStack_a = (int *)0x6d74;
    local_c = 0x71;
    iVar3 = 0x1000;
    FUN_1000_3dd2();
  }
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) < param_3 + param_2) {
    param_2 = *(int *)(iVar1 + 4) - param_3;
  }
  if (*(int *)(iVar1 + 4) < param_3) {
    param_2 = 0;
  }
  piStack_a = &local_c;
  local_c = iVar3;
  FUN_1008_2ba4();
  piStack_a = &local_c;
  local_c = param_2;
  FUN_1008_2d50(iVar1,uVar2,0,param_3);
  piStack_a = &local_c;
  local_c = param_5;
  FUN_1008_2bcc(param_4);
  piStack_a = &local_c;
  local_c = 0x1008;
  FUN_1008_2d28();
  return CONCAT22(param_5,param_4);
}



// ==== 1010:9b8a  FUN_1010_9b8a ====

undefined4 __stdcall16far
FUN_1010_9b8a(undefined4 param_1,int param_2,undefined2 param_3,int param_4)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  int local_c;
  int *piStack_a;
  
  iVar3 = 0x1028;
  FUN_1028_6e40();
  if (param_2 < 0) {
    piStack_a = (int *)0x6d74;
    local_c = 0x8c;
    iVar3 = 0x1000;
    FUN_1000_3dd2();
  }
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) < param_2) {
    param_2 = *(int *)(iVar1 + 4);
  }
  piStack_a = &local_c;
  local_c = iVar3;
  FUN_1008_2ba4();
  piStack_a = &local_c;
  local_c = param_2;
  FUN_1008_2d50(iVar1,uVar2,0,0);
  piStack_a = &local_c;
  local_c = param_4;
  FUN_1008_2bcc(param_3);
  piStack_a = &local_c;
  local_c = 0x1008;
  FUN_1008_2d28();
  return CONCAT22(param_4,param_3);
}



// ==== 1010:9c8c  FUN_1010_9c8c ====

undefined4 __stdcall16far
FUN_1010_9c8c(undefined2 *param_1,int param_2,int param_3,undefined2 param_4,undefined2 param_5)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  if ((param_2 == 0) && (param_3 == 0)) {
    FUN_1000_3dd2(0xa0,0x6d74,(undefined2 *)&DAT_1038_1010);
  }
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  uVar3 = param_4;
  uVar4 = param_5;
  uVar1 = FUN_1028_995e(*param_1,((undefined2 *)param_1)[1],param_2,param_3,param_4,param_5);
  FUN_1010_9b8a((undefined2 *)param_1,uVar2,uVar1,uVar3,uVar4);
  return CONCAT22(param_5,param_4);
}



// ==== 1010:9cf8  FUN_1010_9cf8 ====

int __stdcall16far FUN_1010_9cf8(int *param_1,char param_2)

{
  int iVar1;
  int in_DX;
  undefined2 uVar2;
  int iVar3;
  char *pcVar4;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if (DAT_1038_1bfc == 0) {
    iVar1 = FUN_1028_98ec(*param_1,((int *)param_1)[1],(int)param_2);
  }
  else {
    iVar1 = 0;
    in_DX = 0;
    pcVar4 = (char *)CONCAT22(((int *)param_1)[1],(char *)*param_1);
    iVar3 = 0x1028;
    while (*pcVar4 != '\0') {
      in_DX = (int)((ulong)pcVar4 >> 0x10);
      iVar1 = iVar3;
      pcVar4 = (char *)ANSINEXT(iVar3,in_DX);
      iVar3 = 0x1080;
    }
  }
  if ((iVar1 == 0) && (in_DX == 0)) {
    iVar1 = -1;
  }
  else {
    iVar1 = iVar1 - *param_1;
  }
  return iVar1;
}



// ==== 1010:a010  FUN_1010_a010 ====

int * __stdcall16far FUN_1010_a010(int *param_1,uint param_2,uint param_3)

{
  int iVar1;
  undefined2 uVar2;
  int unaff_SS;
  int local_16;
  uint local_14;
  uint local_12;
  uint local_10;
  undefined2 local_e;
  undefined2 local_c;
  int *piStack_a;
  
  FUN_1028_6e40();
  local_16 = (param_2 & 0x1f) << 1;
  local_14 = (param_2 & 0x7ff) >> 5;
  local_12 = param_2 >> 0xb;
  local_10 = param_3 & 0x1f;
  piStack_a = &local_16;
  local_c = 0x1028;
  local_e = 0xa072;
  iVar1 = FUN_1028_8e6a();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = iVar1;
  ((int *)param_1)[1] = unaff_SS;
  if ((*param_1 == -1) && (((int *)param_1)[1] == -1)) {
    piStack_a = (int *)0x6d7e;
    local_c = 0x3a;
    local_e = 0x1028;
    local_10 = 0xa0a8;
    FUN_1000_3dd2();
  }
  return param_1;
}



// ==== 1010:a156  FUN_1010_a156 ====

undefined2 * __stdcall16far FUN_1010_a156(undefined2 param_1,undefined2 param_2,undefined2 *param_3)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  int iVar4;
  int in_DX;
  undefined2 *puVar5;
  
  FUN_1028_6e40();
  if (((undefined2 *)param_3 == (undefined2 *)0x0) && (param_3._2_2_ == 0)) {
    param_3._0_2_ = (undefined2 *)FUN_1028_896e(param_1,param_2);
  }
  else {
    puVar3 = (undefined2 *)FUN_1028_896e(param_1,param_2);
    if ((puVar3 == (undefined2 *)0x0) && (in_DX == 0)) {
      param_3._0_2_ = (undefined2 *)0x0;
    }
    else {
      puVar5 = (undefined2 *)param_3;
      for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar2 = puVar5;
        puVar5 = puVar5 + 1;
        puVar1 = puVar3;
        puVar3 = puVar3 + 1;
        *puVar2 = *puVar1;
      }
    }
  }
  return (undefined2 *)param_3;
}



// ==== 1010:a290  FUN_1010_a290 ====

void __stdcall16far
FUN_1010_a290(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  FUN_1000_524a(param_3,param_4,param_1,param_2);
  return;
}



// ==== 1010:a38e  FUN_1010_a38e ====

void __stdcall16far
FUN_1010_a38e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  FUN_1000_524a(param_3,param_4,param_1,param_2);
  return;
}



// ==== 1010:a5b4  FUN_1010_a5b4 ====

undefined4 __stdcall16far FUN_1010_a5b4(void)

{
  int iVar1;
  int in_DX;
  undefined2 uVar2;
  undefined2 in_stack_0000000c;
  undefined2 in_stack_0000000e;
  undefined1 local_84 [108];
  undefined2 uStack_18;
  undefined2 uStack_16;
  undefined1 *puStack_14;
  
  FUN_1028_6e40();
  uVar2 = 0x1028;
  iVar1 = FUN_1028_896e();
  if ((iVar1 == 0) && (in_DX == 0)) {
    uVar2 = 0x1000;
    FUN_1000_3dd2();
  }
  puStack_14 = local_84;
  uStack_18 = 0xa61d;
  uStack_16 = uVar2;
  iVar1 = FUN_1028_91b6();
  if (iVar1 == 0) {
    local_84[0] = 0;
  }
  FUN_1008_2dbc();
  return CONCAT22(in_stack_0000000e,in_stack_0000000c);
}



// ==== 1010:a6d2  FUN_1010_a6d2 ====

undefined4 __stdcall16far FUN_1010_a6d2(void)

{
  FUN_1028_6e40();
  return 0x1038038c;
}



// ==== 1010:a6ee  FUN_1010_a6ee ====

undefined2 __stdcall16far
FUN_1010_a6ee(int param_1,undefined2 param_2,int param_3,int param_4,int param_5,int param_6,
             int param_7,int param_8,undefined2 param_9,undefined2 param_10)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1028_2b0e(param_1 + 0x1c,param_2);
  FUN_1028_2b0e(param_1 + 0x22,param_2);
  FUN_1028_2b0e(param_1 + 0x28,param_2);
  FUN_1028_2b0e(param_1 + 0x2e,param_2);
  iVar1 = FUN_1018_156a(param_1 + 0x1c,param_2,param_9,param_10);
  if (iVar1 == 0) {
    FUN_1010_8ecc(0x199e,0x1000);
    uVar2 = 0;
  }
  else {
    uVar2 = 1;
    if (((param_7 != 0) || (param_8 != 0)) &&
       (iVar1 = FUN_1018_156a(param_1 + 0x22,param_2,param_7,param_8), iVar1 == 0)) {
      FUN_1010_8ecc(0x19c6,0x1000);
      uVar2 = 0;
    }
    if (((param_5 != 0) || (param_6 != 0)) &&
       (iVar1 = FUN_1018_156a(param_1 + 0x28,param_2,param_5,param_6), iVar1 == 0)) {
      uVar2 = 0;
    }
    if (((param_3 != 0) || (param_4 != 0)) &&
       (iVar1 = FUN_1018_156a(param_1 + 0x2e,param_2,param_3,param_4), iVar1 == 0)) {
      uVar2 = 0;
    }
  }
  return uVar2;
}



// ==== 1010:a83c  FUN_1010_a83c ====

undefined2 __stdcall16far FUN_1010_a83c(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 local_12;
  int local_10;
  undefined2 local_e;
  undefined2 *puStack_c;
  
  uVar4 = 0x1028;
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(int *)(iVar2 + 0x20) == 0) {
    puStack_c = (undefined2 *)0x47;
    local_e = 0x1028;
    uVar4 = 0x1000;
    local_10 = 0xa869;
    FUN_1000_3dd2();
  }
  local_e = 0xa875;
  puStack_c = (undefined2 *)uVar4;
  FUN_1018_0196();
  puStack_c = &local_12;
  local_10 = iVar2 + 0x1c;
  local_12 = 0x1018;
  local_e = uVar3;
  iVar1 = FUN_1018_10de();
  if (iVar1 != 0xe) {
    puStack_c = (undefined2 *)0x4a;
    local_e = 0x1018;
    local_10 = -0x5755;
    FUN_1000_3dd2();
  }
  puStack_c = (undefined2 *)0xffff;
  local_e = 0xffff;
  local_12 = 0xffff;
  iVar2 = FUN_1018_3d9a(iVar2);
  if (iVar2 == 0) {
    puStack_c = (undefined2 *)0x4c;
    local_e = 0x1018;
    local_10 = 0xa8e1;
    uVar3 = FUN_1000_3dd2();
  }
  else {
    uVar3 = 0;
  }
  return uVar3;
}



// ==== 1010:a8ea  FUN_1010_a8ea ====

undefined2 __stdcall16far FUN_1010_a8ea(undefined4 param_1)

{
  int iVar1;
  undefined2 local_e;
  
  FUN_1028_6e40();
  iVar1 = FUN_1020_5c46();
  if (iVar1 == 0) {
    local_e = 0;
  }
  else {
    FUN_1008_2ba4();
    FUN_1018_3b30();
    iVar1 = FUN_1000_40d4();
    if (iVar1 != 0) {
      FUN_1000_3dd2();
    }
    FUN_1008_3032();
    FUN_1000_4100();
    FUN_1008_3032();
    FUN_1000_4100();
    FUN_1008_3032();
    FUN_1000_4100();
    FUN_1008_3032();
    FUN_1000_4100();
    FUN_1010_a6ee();
    FUN_1008_2d28();
    FUN_1008_2d28();
    FUN_1008_2d28();
    FUN_1008_2d28();
    if (*(int *)((int)param_1 + 0x20) == 0) {
      local_e = 0xaa4b;
      FUN_1008_2d28();
    }
    else {
      FUN_1010_a83c();
      local_e = 0xaa6d;
      FUN_1008_2d28();
    }
  }
  return local_e;
}



// ==== 1010:ad7e  FUN_1010_ad7e ====

void __cdecl16far FUN_1010_ad7e(void)

{
  undefined2 unaff_CS;
  
  DAT_1038_1b00 = REGISTERWINDOWMESSAGE(unaff_CS,0x6db2);
  DAT_1038_1b02 = REGISTERWINDOWMESSAGE(0x1080,0x6dce);
  DAT_1038_1b04 = REGISTERWINDOWMESSAGE(0x1080,0x6de6);
  DAT_1038_1b06 = REGISTERWINDOWMESSAGE(0x1080,0x6dfa);
  DAT_1038_1afe = REGISTERWINDOWMESSAGE(0x1080,0x6e0a);
  return;
}



// ==== 1010:b072  FUN_1010_b072 ====

undefined4 __stdcall16far FUN_1010_b072(void)

{
  FUN_1028_6e40();
  return 0x103803a0;
}



// ==== 1010:b08e  FUN_1010_b08e ====

undefined2 * __stdcall16far
FUN_1010_b08e(undefined2 *param_1,undefined2 param_2,undefined2 param_3,int param_4,int param_5,
             uint param_6,uint param_7,int param_8,int param_9,undefined2 param_10,
             undefined2 param_11,int param_12)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 extraout_DX;
  undefined1 *puVar4;
  
  FUN_1028_6e40();
  FUN_1008_7d88((undefined2 *)param_1,param_1._2_2_,param_2,param_3,0);
  FUN_1008_2ba4((undefined2 *)param_1 + 0x39,param_1._2_2_);
  *param_1 = 0xb14c;
  ((undefined2 *)param_1)[1] = 0x1028;
  FUN_1028_9c4e((undefined2 *)param_1 + 0x14,param_1._2_2_,0,0x48);
  *(undefined1 *)((undefined2 *)param_1 + 0x5d) = 0;
  *(undefined1 *)((undefined2 *)param_1 + 0x3d) = 0;
  ((undefined2 *)param_1)[0x38] = param_12;
  if (param_12 == 0) {
    uVar1 = 0x7005;
  }
  else {
    uVar1 = 0x7004;
  }
  ((undefined2 *)param_1)[0xe] = uVar1;
  ((undefined2 *)param_1)[0x14] = 0x48;
  ((undefined2 *)param_1)[0x15] = 0;
  ((undefined2 *)param_1)[0x20] = (undefined2 *)param_1 + 0x5d;
  ((undefined2 *)param_1)[0x21] = param_1._2_2_;
  ((undefined2 *)param_1)[0x22] = 0x104;
  ((undefined2 *)param_1)[0x23] = 0;
  ((undefined2 *)param_1)[0x30] = param_10;
  ((undefined2 *)param_1)[0x31] = param_11;
  ((undefined2 *)param_1)[0x24] = (undefined2 *)param_1 + 0x3d;
  ((undefined2 *)param_1)[0x25] = param_1._2_2_;
  ((undefined2 *)param_1)[0x26] = 0x40;
  ((undefined2 *)param_1)[0x27] = 0;
  ((undefined2 *)param_1)[0x2c] = ((undefined2 *)param_1)[0x2c] | param_6 | 0x20;
  ((undefined2 *)param_1)[0x2d] = ((undefined2 *)param_1)[0x2d] | param_7;
  iVar2 = FUN_1008_7fe0();
  if (iVar2 != 0) {
    ((undefined2 *)param_1)[0x2c] = ((undefined2 *)param_1)[0x2c] | 0x10;
    ((undefined2 *)param_1)[0x2d] = ((undefined2 *)param_1)[0x2d];
  }
  ((undefined2 *)param_1)[0x34] = 0xadd2;
  ((undefined2 *)param_1)[0x35] = (undefined2 *)&DAT_1038_1010;
  if ((param_8 != 0) || (param_9 != 0)) {
    FUN_1028_3760(0x104,param_8,param_9,(undefined2 *)param_1 + 0x5d,param_1._2_2_);
  }
  if ((param_4 != 0) || (param_5 != 0)) {
    FUN_1008_2f16((undefined2 *)param_1 + 0x39,param_1._2_2_,param_4,param_5);
    FUN_1008_3122((undefined2 *)param_1 + 0x39,param_1._2_2_,0);
    uVar1 = extraout_DX;
    while( true ) {
      puVar4 = (undefined1 *)FUN_1008_3530(0x7c,uVar1,uVar1);
      uVar1 = (undefined2)((ulong)puVar4 >> 0x10);
      if (puVar4 == (undefined1 *)0x0) break;
      *puVar4 = 0;
    }
    uVar1 = param_1._2_2_;
    uVar3 = FUN_1000_4100((undefined2 *)param_1 + 0x39,param_1._2_2_);
    ((undefined2 *)param_1)[0x18] = uVar3;
    ((undefined2 *)param_1)[0x19] = uVar1;
  }
  return param_1;
}



// ==== 1010:b29a  FUN_1010_b29a ====

undefined2 __stdcall16far FUN_1010_b29a(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x94,0x6da6,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if ((*(uint *)((int)param_1 + 0x58) & 0x20) == 0) {
    FUN_1000_3dd2(0x95,0x6da6,(undefined2 *)&DAT_1038_1010);
  }
  if ((*(int *)((int)param_1 + 0x68) == 0) && (*(int *)((int)param_1 + 0x6a) == 0)) {
    FUN_1000_3dd2(0x96,0x6da6,(undefined2 *)&DAT_1038_1010);
  }
  uVar1 = FUN_1008_7e78((int)param_1,param_1._2_2_);
  *(undefined2 *)((int)param_1 + 0x2c) = uVar1;
  if (*(int *)((int)param_1 + 0x70) == 0) {
    iVar2 = GETSAVEFILENAME(0x1008,(int)param_1 + 0x28);
  }
  else {
    iVar2 = GETOPENFILENAME(0x1008,(int)param_1 + 0x28);
  }
  FUN_1008_7ede((int)param_1,param_1._2_2_);
  if (iVar2 == 0) {
    uVar1 = 2;
  }
  else {
    uVar1 = 1;
  }
  return uVar1;
}



// ==== 1010:b510  FUN_1010_b510 ====

void __stdcall16far FUN_1010_b510(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_0388(0xd0,0x6da6,(undefined2 *)&DAT_1038_1010,param_1,param_2);
  FUN_1008_38ee(param_1,param_2);
  return;
}



// ==== 1010:b936  FUN_1010_b936 ====

void __stdcall16far FUN_1010_b936(int param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_2d28(param_1 + 0x72,param_2);
  FUN_1008_79d0(param_1,param_2);
  return;
}



// ==== 1010:b986  FUN_1010_b986 ====

undefined4 __stdcall16far FUN_1010_b986(void)

{
  FUN_1028_6e40();
  return 0x103803b4;
}



// ==== 1010:baa8  FUN_1010_baa8 ====

undefined2 __stdcall16far FUN_1010_baa8(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x3e,0x6e2a,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if ((*(uint *)((int)param_1 + 0x38) & 0x10) == 0) {
    FUN_1000_3dd2(0x3f,0x6e2a,(undefined2 *)&DAT_1038_1010);
  }
  if ((*(int *)((int)param_1 + 0x40) == 0) && (*(int *)((int)param_1 + 0x42) == 0)) {
    FUN_1000_3dd2(0x40,0x6e2a,(undefined2 *)&DAT_1038_1010);
  }
  uVar1 = FUN_1008_7e78((int)param_1,param_1._2_2_);
  *(undefined2 *)((int)param_1 + 0x2c) = uVar1;
  iVar2 = CHOOSECOLOR(0x1008,(int)param_1 + 0x28);
  FUN_1008_7ede((int)param_1,param_1._2_2_);
  if (iVar2 == 0) {
    uVar1 = 2;
  }
  else {
    uVar1 = 1;
  }
  return uVar1;
}



// ==== 1010:bba0  FUN_1010_bba0 ====

void __stdcall16far FUN_1010_bba0(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  FUN_1008_0388(0x52,0x6e2a,(undefined2 *)&DAT_1038_1010,(int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 0x14) == 0) {
    FUN_1000_3dd2(0x53,0x6e2a,(undefined2 *)&DAT_1038_1010);
  }
  FUN_1018_3a5e((int)param_1,param_1._2_2_,param_2,param_3,0,DAT_1038_1afe);
  return;
}



// ==== 1010:bc02  FUN_1010_bc02 ====

void __stdcall16far FUN_1010_bc02(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_0388(0x5b,0x6e2a,(undefined2 *)&DAT_1038_1010,param_1,param_2);
  FUN_1008_38ee(param_1,param_2);
  return;
}



// ==== 1010:bc36  FUN_1010_bc36 ====

void __stdcall16far FUN_1010_bc36(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_0388(99,0x6e2a,(undefined2 *)&DAT_1038_1010,param_1,param_2);
  FUN_1008_38ee(param_1,param_2);
  return;
}



// ==== 1010:bc6a  FUN_1010_bc6a ====

void __stdcall16far FUN_1010_bc6a(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_38ee(param_1,param_2);
  return;
}



// ==== 1010:bdde  FUN_1010_bdde ====

undefined4 __stdcall16far FUN_1010_bdde(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1010_be22(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1010:be22  FUN_1010_be22 ====

void __stdcall16far FUN_1010_be22(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_79d0(param_1,param_2);
  return;
}



// ==== 1010:bebe  _AFX_VERSION ====

undefined2 __cdecl16far _AFX_VERSION(void)

{
  FUN_1028_6e40(0x1038);
  return 0x250;
}



// ==== 1010:bede  FUN_1010_bede ====

undefined2 * __stdcall16far FUN_1010_bede(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1008_3670((undefined2 *)param_1,param_1._2_2_);
  FUN_1018_0196((undefined2 *)param_1 + 0x13,param_1._2_2_);
  *param_1 = 0xae7a;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[0x13] = 0x7fff;
  ((undefined2 *)param_1)[0x14] = 0x7fff;
  ((undefined2 *)param_1)[0x15] = 0;
  ((undefined2 *)param_1)[0x16] = 0;
  ((undefined2 *)param_1)[0x17] = 0;
  ((undefined2 *)param_1)[0xf] = 8;
  ((undefined2 *)param_1)[0x12] = 2;
  ((undefined2 *)param_1)[0x11] = 1;
  ((undefined2 *)param_1)[0x10] = 1;
  ((undefined2 *)param_1)[0xe] = 0;
  ((undefined2 *)param_1)[0xb] = 0;
  ((undefined2 *)param_1)[0x18] = 0;
  return param_1;
}



// ==== 1010:bf90  FUN_1010_bf90 ====

undefined2 __stdcall16far FUN_1010_bf90(undefined4 param_1,int param_2,int param_3)

{
  int iVar1;
  undefined2 uVar2;
  int extraout_DX;
  int extraout_DX_00;
  int extraout_DX_01;
  int iVar3;
  int extraout_DX_02;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x4e,0x6266,0x1020,(int)param_1,param_1._2_2_);
  if ((param_3 < 1) || (iVar3 = extraout_DX, param_2 < 1)) {
    FUN_1000_3dd2(0x4f,0x6266,0x1020);
    iVar3 = extraout_DX_00;
  }
  if ((*(int *)((int)param_1 + 0x2c) == 0) && (*(int *)((int)param_1 + 0x2e) == 0)) {
    if (*(int *)((int)param_1 + 0x2a) != 0) {
      FUN_1000_3dd2(0x58,0x6266,0x1020);
      iVar3 = extraout_DX_02;
    }
  }
  else {
    if (*(int *)((int)param_1 + 0x2a) == 0) {
      FUN_1000_3dd2(0x52,0x6266,0x1020);
      iVar3 = extraout_DX_01;
    }
    FUN_1028_7e20(*(undefined2 *)((int)param_1 + 0x2c),*(undefined2 *)((int)param_1 + 0x2e));
  }
  iVar1 = FUN_1028_864e(param_3,param_2);
  *(int *)((int)param_1 + 0x2c) = iVar1;
  *(int *)((int)param_1 + 0x2e) = iVar3;
  if ((iVar1 == 0) && (iVar3 == 0)) {
    uVar2 = 0;
  }
  else {
    *(int *)((int)param_1 + 0x2a) = param_3;
    uVar2 = 1;
  }
  return uVar2;
}



// ==== 1010:c282  FUN_1010_c282 ====

/* WARNING: Removing unreachable block (ram,0x1010c4c7) */

undefined2 __stdcall16far FUN_1010_c282(undefined4 param_1,int param_2,int *param_3,int param_4)

{
  int iVar1;
  int *piVar2;
  int iVar3;
  undefined2 uVar4;
  int unaff_SS;
  int *piVar5;
  undefined1 local_1e [6];
  undefined2 uStack_18;
  undefined2 uStack_16;
  undefined1 *puStack_14;
  undefined2 uVar6;
  
  FUN_1028_6e40();
  puStack_14 = (undefined1 *)0xc2a3;
  FUN_1008_0388();
  if (param_2 < 1) {
    FUN_1000_3dd2();
  }
  if (((param_3 != (int *)0x0) || (param_4 != 0)) && (iVar1 = FUN_1010_7506(), iVar1 == 0)) {
    FUN_1000_3dd2();
  }
  iVar1 = FUN_1010_bf90();
  if (iVar1 == 0) {
    uVar6 = 0;
  }
  else {
    if (param_2 != *(int *)((int)param_1 + 0x2a)) {
      FUN_1000_3dd2();
    }
    uVar6 = 1;
    if ((param_3 != (int *)0x0) || (param_4 != 0)) {
      if (*(int *)((int)param_1 + 0x32) == 0) {
        FUN_1000_3dd2();
      }
      FUN_1008_2ba4();
      FUN_1028_2472();
      FUN_1018_1e66();
      for (iVar1 = 0; iVar1 < param_2; iVar1 = iVar1 + 1) {
        piVar5 = (int *)FUN_1020_83c8();
        uVar4 = (undefined2)((ulong)piVar5 >> 0x10);
        piVar2 = (int *)piVar5;
        iVar1 = *param_3;
        *piVar5 = iVar1;
        if (iVar1 == 0) {
          iVar1 = 0;
          iVar3 = GETSYSTEMMETRICS();
          piVar2[2] = iVar3 / 4;
          piVar2[1] = piVar2[1] | 0x900;
        }
        else {
          iVar1 = FUN_1008_88b2();
          if (iVar1 == 0) {
            FUN_1010_8ecc();
            uVar6 = 0;
            break;
          }
          FUN_1000_4100();
          puStack_14 = (undefined1 *)0x1000;
          uStack_16 = 0xc43d;
          FUN_1000_4098();
          puStack_14 = local_1e;
          uStack_16 = 0x1000;
          uStack_18 = 0xc44a;
          piVar5 = (int *)FUN_1018_2c42();
          piVar2[2] = *piVar5;
          iVar1 = unaff_SS;
          if (piVar2[2] < 0) {
            FUN_1000_3dd2();
            iVar1 = 0x1020;
          }
          FUN_1000_4100();
          puStack_14 = (undefined1 *)0x1000;
          uStack_16 = 0xc49a;
          iVar3 = FUN_1020_75e0();
          if (iVar3 == 0) {
            uVar6 = 0;
            break;
          }
        }
        param_3 = param_3 + 1;
      }
      FUN_1018_1e66();
      FUN_1028_24d8();
      FUN_1008_2d28();
    }
  }
  return uVar6;
}



// ==== 1010:c6ee  FUN_1010_c6ee ====

void __stdcall16far FUN_1010_c6ee(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xaf7a;
  puVar1[1] = 0x1028;
  if (puVar1[0x1d] != 0) {
    DELETEOBJECT(0x1028,puVar1[0x1d]);
  }
  FUN_1020_63e4(puVar1,uVar2);
  return;
}



// ==== 1010:c736  FUN_1010_c736 ====

undefined2 __stdcall16far
FUN_1010_c736(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             int param_5,int param_6)

{
  int iVar1;
  undefined2 uVar2;
  undefined1 auStack_10 [4];
  undefined2 local_c;
  undefined2 *puStack_a;
  
  uVar2 = 0x1028;
  FUN_1028_6e40();
  if ((param_5 != 0) || (param_6 != 0)) {
    puStack_a = (undefined2 *)param_5;
    local_c = 0x1020;
    uVar2 = 0x1008;
    FUN_1008_0388();
  }
  puStack_a = &local_c;
  local_c = uVar2;
  FUN_1018_06ec();
  puStack_a = &local_c;
  local_c = 0x1018;
  FUN_1018_09ba();
  puStack_a = (undefined2 *)0x84;
  local_c = 0;
  iVar1 = FUN_1008_406c((int)param_1,param_1._2_2_,0,0,param_2,param_5,param_6,&local_c);
  if (iVar1 == 0) {
    uVar2 = 0;
  }
  else {
    puStack_a = (undefined2 *)(auStack_10 + -4);
    local_c = 0x1008;
    FUN_1018_06ec();
    puStack_a = (undefined2 *)(auStack_10 + -4);
    local_c = 0x1018;
    FUN_1018_09ba();
    puStack_a = (undefined2 *)(auStack_10 + -4);
    local_c = param_1._2_2_;
    FUN_1020_6eca();
    puStack_a = (undefined2 *)(auStack_10 + -4);
    local_c = 0x1020;
    iVar1 = FUN_1018_0810();
    *(int *)((int)param_1 + 0x28) = *(int *)((int)param_1 + 0x34) - iVar1;
    if (*(int *)((int)param_1 + 0x26) != 0x7fff) {
      puStack_a = (undefined2 *)0x630a;
      local_c = 0x1ca;
      FUN_1000_3dd2();
    }
    uVar2 = 1;
  }
  return uVar2;
}



// ==== 1010:cb2e  FUN_1010_cb2e ====

undefined2 __stdcall16far FUN_1010_cb2e(undefined4 param_1,int param_2,int *param_3,int param_4)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  int *piVar4;
  char *pcVar5;
  int iVar6;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x208,0x630a,0x1020,(int)param_1,param_1._2_2_);
  if (param_2 < 1) {
    FUN_1000_3dd2(0x209,0x630a,0x1020);
  }
  if (((param_3 != (int *)0x0) || (param_4 != 0)) &&
     (iVar2 = FUN_1010_7506(0,param_2 << 1,param_3,param_4), iVar2 == 0)) {
    FUN_1000_3dd2(0x20b,0x630a,0x1020);
  }
  iVar2 = FUN_1010_bf90((int)param_1,param_1._2_2_,6,param_2);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    if (param_2 != *(int *)((int)param_1 + 0x2a)) {
      FUN_1000_3dd2(0x210,0x630a,0x1020);
    }
    if ((param_3 != (int *)0x0) || (param_4 != 0)) {
      iVar6 = 0;
      pcVar5 = (char *)CONCAT22(*(undefined2 *)((int)param_1 + 0x2e),
                                (int *)*(undefined2 *)((int)param_1 + 0x2c));
      for (iVar2 = 0; iVar2 < param_2; iVar2 = iVar2 + 1) {
        if (((int *)pcVar5 == (int *)0x0) && ((int)((ulong)pcVar5 >> 0x10) == 0)) {
          pcVar5 = s_bartool_cpp_1020_630a;
          iVar2 = 0x219;
          FUN_1000_3dd2(0x219,0x630a,0x1020);
        }
        iVar1 = *param_3;
        *(int *)pcVar5 = iVar1;
        piVar4 = (int *)pcVar5;
        uVar3 = (undefined2)((ulong)pcVar5 >> 0x10);
        if (iVar1 == 0) {
          piVar4[1] = 1;
          piVar4[2] = *(int *)((int)param_1 + 0x24) + 2;
        }
        else {
          piVar4[1] = 0;
          piVar4[2] = iVar6;
          iVar6 = iVar6 + 1;
        }
        pcVar5 = (char *)CONCAT22(uVar3,piVar4 + 3);
        param_3 = param_3 + 1;
      }
    }
    uVar3 = 1;
  }
  return uVar3;
}



// ==== 1010:ccc0  FUN_1010_ccc0 ====

void __cdecl16far FUN_1010_ccc0(void)

{
  FUN_1010_ccd6(0x1bc0);
  return;
}



// ==== 1010:ccd6  FUN_1010_ccd6 ====

undefined2 * __stdcall16far FUN_1010_ccd6(undefined2 *param_1)

{
  int iVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  
  FUN_1028_6e40();
  uVar3 = 0x1080;
  iVar1 = GETDC(0x1028,0);
  if (iVar1 == 0) {
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x21,0xbe52,(undefined2 *)&DAT_1038_1010);
  }
  uVar3 = GETSYSTEMMETRICS(uVar3,2);
  *param_1 = uVar3;
  uVar3 = GETSYSTEMMETRICS(0x1080,3);
  param_1[1] = uVar3;
  uVar3 = GETSYSTEMMETRICS(0x1080,0xb);
  param_1[2] = uVar3;
  uVar3 = GETSYSTEMMETRICS(0x1080,0xc);
  param_1[3] = uVar3;
  iVar9 = iVar1;
  uVar3 = GETDEVICECAPS(0x1080,0x58);
  param_1[4] = uVar3;
  iVar8 = iVar1;
  uVar3 = GETDEVICECAPS(0x1080,0x5a);
  param_1[5] = uVar3;
  iVar7 = iVar1;
  GETTEXTEXTENT(0x1080,1,0xb46a,0x1028);
  uVar3 = FUN_1028_a0fc(iVar7,iVar8,iVar9);
  param_1[6] = uVar3;
  RELEASEDC(0x1028,iVar1);
  uVar3 = CREATESOLIDBRUSH(0x1080,0xc0c0);
  param_1[7] = uVar3;
  uVar3 = CREATESOLIDBRUSH(0x1080,0x8080);
  param_1[8] = uVar3;
  if (param_1[7] == 0) {
    FUN_1000_3dd2(0x33,0xbe52,(undefined2 *)&DAT_1038_1010);
  }
  if (param_1[8] == 0) {
    FUN_1000_3dd2(0x34,0xbe52,(undefined2 *)&DAT_1038_1010);
  }
  param_1[10] = 0;
  param_1[0xb] = 0;
  param_1[9] = 0;
  FUN_1010_cf0e(param_1);
  uVar6 = 0;
  uVar3 = LOADCURSOR((undefined2 *)&DAT_1038_1010,0x7f02,0);
  param_1[0x16] = uVar3;
  uVar5 = 0;
  uVar4 = 0x1080;
  uVar3 = LOADCURSOR(0x1080,0x7f00,0);
  param_1[0x17] = uVar3;
  if (param_1[0x16] == 0) {
    uVar4 = 0x1000;
    FUN_1000_3dd2(0x3f,0xbe52,(undefined2 *)&DAT_1038_1010);
  }
  if (param_1[0x17] == 0) {
    uVar4 = 0x1000;
    FUN_1000_3dd2(0x40,0xbe52,(undefined2 *)&DAT_1038_1010);
  }
  param_1[0x18] = 0;
  uVar2 = GETVERSION(uVar4,uVar5,uVar6);
  param_1[0x1d] = (uint)(0x309 < (int)(uVar2 * 0x100 + (uVar2 >> 8)));
  uVar3 = GETSYSTEMMETRICS(0x1080,0x2a);
  param_1[0x1e] = uVar3;
  param_1[0x19] = 0;
  param_1[0x1a] = 0;
  param_1[0x1b] = 0;
  param_1[0x1c] = 0;
  return param_1;
}



// ==== 1010:ce9e  FUN_1010_ce9e ====

void __stdcall16far FUN_1010_ce9e(int param_1)

{
  FUN_1028_6e40();
  FUN_1010_d030(*(undefined2 *)(param_1 + 0xe));
  FUN_1010_d030(*(undefined2 *)(param_1 + 0x10));
  FUN_1010_d030(*(undefined2 *)(param_1 + 0x14));
  FUN_1010_d030(*(undefined2 *)(param_1 + 0x16));
  FUN_1010_d030(*(undefined2 *)(param_1 + 0x12));
  FUN_1010_d030(DAT_1038_05b2);
  FUN_1010_d030(*(undefined2 *)(param_1 + 0x32));
  FUN_1010_d030(*(undefined2 *)(param_1 + 0x34));
  if ((*(int *)(param_1 + 0x36) != 0) || (*(int *)(param_1 + 0x38) != 0)) {
    (*(code *)*(undefined2 *)(param_1 + 0x36))((undefined2 *)&DAT_1038_1010);
  }
  return;
}



// ==== 1010:cf0e  FUN_1010_cf0e ====

undefined2 __stdcall16far FUN_1010_cf0e(int param_1)

{
  undefined4 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar1 = GETSYSCOLOR(0x1028,0xf);
  *(undefined2 *)(param_1 + 0x18) = (int)uVar1;
  *(undefined2 *)(param_1 + 0x1a) = (int)((ulong)uVar1 >> 0x10);
  uVar1 = GETSYSCOLOR(0x1080,0x10);
  *(undefined2 *)(param_1 + 0x1c) = (int)uVar1;
  *(undefined2 *)(param_1 + 0x1e) = (int)((ulong)uVar1 >> 0x10);
  if (*(int *)(param_1 + 0x3a) == 0) {
    *(undefined2 *)(param_1 + 0x20) = 0xffff;
    *(undefined2 *)(param_1 + 0x22) = 0xff;
  }
  else {
    uVar1 = GETSYSCOLOR(0x1080,0x14);
    *(undefined2 *)(param_1 + 0x20) = (int)uVar1;
    *(undefined2 *)(param_1 + 0x22) = (int)((ulong)uVar1 >> 0x10);
  }
  uVar1 = GETSYSCOLOR(0x1080,0x12);
  *(undefined2 *)(param_1 + 0x24) = (int)uVar1;
  *(undefined2 *)(param_1 + 0x26) = (int)((ulong)uVar1 >> 0x10);
  uVar2 = 0xcf6f;
  uVar1 = GETSYSCOLOR(0x1080,6);
  *(undefined2 *)(param_1 + 0x28) = (int)uVar1;
  *(undefined2 *)(param_1 + 0x2a) = (int)((ulong)uVar1 >> 0x10);
  if (*(int *)(param_1 + 0x14) != 0) {
    uVar2 = *(undefined2 *)(param_1 + 0x14);
    DELETEOBJECT(0x1080,uVar2);
  }
  if (*(int *)(param_1 + 0x16) != 0) {
    DELETEOBJECT(0x1080,*(undefined2 *)(param_1 + 0x16),uVar2);
  }
  if (*(int *)(param_1 + 0x12) != 0) {
    DELETEOBJECT(0x1080,*(undefined2 *)(param_1 + 0x12),uVar2);
  }
  uVar2 = CREATESOLIDBRUSH(0x1080,*(undefined2 *)(param_1 + 0x18));
  *(undefined2 *)(param_1 + 0x14) = uVar2;
  uVar2 = CREATESOLIDBRUSH(0x1080,*(undefined2 *)(param_1 + 0x1c));
  *(undefined2 *)(param_1 + 0x16) = uVar2;
  uVar2 = CREATESOLIDBRUSH(0x1080,*(undefined2 *)(param_1 + 0x20));
  *(undefined2 *)(param_1 + 0x12) = uVar2;
  if (*(int *)(param_1 + 0x14) == 0) {
    FUN_1000_3dd2(0x73,0xbe52,(undefined2 *)&DAT_1038_1010);
  }
  if (*(int *)(param_1 + 0x16) == 0) {
    FUN_1000_3dd2(0x74,0xbe52,(undefined2 *)&DAT_1038_1010);
  }
  if (*(int *)(param_1 + 0x12) == 0) {
    uVar2 = FUN_1000_3dd2(0x75,0xbe52,(undefined2 *)&DAT_1038_1010);
  }
  else {
    uVar2 = 0;
  }
  return uVar2;
}



// ==== 1010:d030  FUN_1010_d030 ====

void __stdcall16far FUN_1010_d030(int param_1)

{
  FUN_1028_6e40();
  if (param_1 != 0) {
    DELETEOBJECT(0x1028,param_1);
  }
  return;
}



// ==== 1010:d05a  FUN_1010_d05a ====

void __cdecl16far FUN_1010_d05a(void)

{
  FUN_1010_ce9e(0x1bc0);
  return;
}



// ==== 1010:d232  FUN_1010_d232 ====

void __stdcall16far
FUN_1010_d232(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  FUN_1008_04d6(param_1,param_2,param_3,param_4);
  return;
}



// ==== 1010:d28e  FUN_1010_d28e ====

undefined4 __stdcall16far FUN_1010_d28e(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1008_8f96(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1010:d2d2  FUN_1010_d2d2 ====

void __stdcall16far FUN_1010_d2d2(undefined2 *param_1)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 *puVar5;
  undefined4 *puVar6;
  
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined2 *)param_1;
  *param_1 = 0xb59c;
  puVar3[1] = 0x1028;
  while (iVar2 = FUN_1000_65d6(puVar3 + 0x3b,uVar4), iVar2 == 0) {
    puVar6 = (undefined4 *)FUN_1010_6010(puVar3 + 0x3b,uVar4);
    if (puVar6 != (undefined4 *)0x0) {
      puVar1 = (undefined2 *)((int)*(undefined4 *)CONCAT22(1,(undefined4 *)puVar6) + 4);
      (*(code *)*puVar1)((undefined2 *)&DAT_1038_1010,(undefined4 *)puVar6);
    }
  }
  puVar5 = (undefined2 *)&DAT_1038_1010;
  FUN_1010_5a30(puVar3 + 0x3b,uVar4);
  for (iVar2 = 0; iVar2 < 4; iVar2 = iVar2 + 1) {
    puVar5 = (undefined2 *)0x1008;
    FUN_1008_2cb4(puVar3 + iVar2 * 4 + 0x2b,uVar4);
  }
  if (puVar3[0x25] != 0) {
    GLOBALFREE(puVar5,puVar3[0x25]);
    puVar5 = (undefined2 *)0x1080;
  }
  if (puVar3[0x26] != 0) {
    GLOBALFREE(puVar5,puVar3[0x26]);
    puVar5 = (undefined2 *)0x1080;
  }
  if (puVar3[0x47] != 0) {
    GLOBALDELETEATOM(puVar5,puVar3[0x47]);
    puVar5 = (undefined2 *)0x1080;
  }
  if (puVar3[0x48] != 0) {
    GLOBALDELETEATOM(puVar5,puVar3[0x48]);
  }
  FUN_1010_5aac(puVar3 + 0x3b,uVar4);
  FUN_1028_a254(0x2d28,0x1008,4,8,puVar3 + 0x2b,uVar4);
  FUN_1008_8f96(puVar3,uVar4);
  return;
}



// ==== 1010:d46a  FUN_1010_d46a ====

void FUN_1010_d46a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  iVar3 = (int)param_4;
  *(undefined2 *)(iVar3 + 0x16) = param_2;
  *(undefined2 *)(iVar3 + 0x18) = param_3;
  FUN_1018_0068();
  iVar1 = LOADICON(0x1018,param_1,0);
  *(int *)(iVar3 + 0xc) = iVar1;
  if (iVar1 == 0) {
    uVar2 = LOADICON(0x1080,0x7f00,0);
    *(undefined2 *)(iVar3 + 0xc) = uVar2;
  }
  REGISTERCLASS(0x1080,iVar3);
  return;
}



// ==== 1010:d4dc  FUN_1010_d4dc ====

/* WARNING: Removing unreachable block (ram,0x1010d50a) */

undefined2 __stdcall16far
FUN_1010_d4dc(undefined2 param_1,undefined2 param_2,undefined2 param_3,int param_4,
             undefined2 param_5)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  code *pcVar4;
  undefined2 local_26;
  undefined2 local_24;
  undefined2 local_22;
  undefined2 uStack_20;
  undefined2 uStack_1e;
  undefined2 *local_1c;
  
  FUN_1028_6e40();
  do {
    iVar1 = SETMESSAGEQUEUE();
  } while (iVar1 == 0);
  uVar3 = GETSYSTEMMETRICS();
  pcVar4 = (code *)CONCAT22((int)((ulong)uVar3 >> 0x10),DAT_1038_1c08);
  if ((int)uVar3 != 0) {
    pcVar4 = (code *)GETPROCADDRESS();
    DAT_1038_1c0a = (int)((ulong)pcVar4 >> 0x10);
  }
  iVar2 = (int)((ulong)pcVar4 >> 0x10);
  DAT_1038_1c08 = (code *)pcVar4;
  iVar1 = FUN_1018_0018();
  if ((iVar1 != 0) || (iVar2 != 0)) {
    *(undefined2 *)(iVar1 + 0x14) = param_5;
    *(int *)(iVar1 + 0x16) = param_4;
    *(undefined2 *)(iVar1 + 0x18) = param_2;
    *(undefined2 *)(iVar1 + 0x1a) = param_3;
    *(undefined2 *)(iVar1 + 0x1c) = param_1;
    FUN_1010_d6ec();
  }
  if (DAT_1038_1bfa == 0) {
    uVar3 = SETWINDOWSHOOK();
  }
  else {
    FUN_1018_0034();
    local_1c = (undefined2 *)0xd5cc;
    GETMODULEHANDLE();
    local_1c = (undefined2 *)0xd5d2;
    local_1c = (undefined2 *)GETCURRENTTASK();
    uStack_1e = 0x1080;
    uStack_20 = 0xd5d8;
    uVar3 = SETWINDOWSHOOKEX();
  }
  DAT_1038_0594 = (undefined2)((ulong)uVar3 >> 0x10);
  DAT_1038_0592 = (undefined2)uVar3;
  if (param_4 == 0) {
    local_1c = &local_26;
    uStack_1e = 0x1080;
    uStack_20 = 0xd5f8;
    FUN_1028_9c4e();
    local_24 = 0x3af2;
    local_22 = 0x1008;
    local_26 = 0xb;
    local_1c = (undefined2 *)0xd62c;
    iVar1 = REGISTERCLASS();
    if (iVar1 == 0) {
      return 0;
    }
    local_26 = 0;
    local_1c = (undefined2 *)0x1080;
    uStack_1e = 0xd65a;
    iVar1 = REGISTERCLASS();
    if (iVar1 == 0) {
      return 0;
    }
    local_26 = 8;
    local_1c = &local_26;
    uStack_1e = 0x1008;
    uStack_20 = 0x92;
    local_22 = 1;
    local_24 = 0xd684;
    iVar1 = FUN_1010_d46a();
    if (iVar1 == 0) {
      return 0;
    }
    local_26 = 0xb;
    local_1c = &local_26;
    uStack_1e = 0x1008;
    uStack_20 = 0x9e;
    local_22 = 2;
    local_24 = 0xd6ae;
    iVar1 = FUN_1010_d46a();
    uVar3 = CONCAT22(DAT_1038_0594,DAT_1038_0592);
    if (iVar1 == 0) {
      return 0;
    }
  }
  DAT_1038_0594 = (undefined2)((ulong)uVar3 >> 0x10);
  DAT_1038_0592 = (undefined2)uVar3;
  if ((DAT_1038_1c08 != (code *)0x0) || (DAT_1038_1c0a != 0)) {
    local_1c = (undefined2 *)0xd6d8;
    (*DAT_1038_1c08)();
    uVar3 = CONCAT22(DAT_1038_0594,DAT_1038_0592);
  }
  DAT_1038_0594 = (undefined2)((ulong)uVar3 >> 0x10);
  DAT_1038_0592 = (undefined2)uVar3;
  SETERRORMODE();
  return 1;
}



// ==== 1010:d6ec  FUN_1010_d6ec ====

undefined2 __stdcall16far FUN_1010_d6ec(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined4 uVar5;
  undefined1 local_310 [254];
  char acStack_212 [2];
  int local_210;
  undefined1 local_20e [502];
  undefined2 uStack_18;
  undefined2 uStack_16;
  undefined1 *puStack_14;
  
  FUN_1028_6e40();
  if (((int)param_1 != DAT_1038_05a2) || (param_1._2_2_ != DAT_1038_05a4)) {
    FUN_1000_3dd2();
  }
  if (DAT_1038_05a6 != 0) {
    FUN_1000_3dd2();
  }
  if (DAT_1038_05a8 != 0) {
    FUN_1000_3dd2();
  }
  if ((DAT_1038_05aa != 0) || (DAT_1038_05ac != 0)) {
    FUN_1000_3dd2();
  }
  DAT_1038_05a6 = *(undefined2 *)((int)param_1 + 0x14);
  DAT_1038_05a8 = *(undefined2 *)((int)param_1 + 0x14);
  iVar1 = GETMODULEFILENAME();
  if (iVar1 == 0) {
    FUN_1000_3dd2();
  }
  uVar3 = 0x1028;
  local_210 = FUN_1028_8234();
  if ((local_210 < 5) || (acStack_212[local_210] != '.')) {
    uVar3 = 0x1000;
    FUN_1000_3dd2();
  }
  iVar1 = local_210 + -4;
  acStack_212[local_210] = '\0';
  local_210 = iVar1;
  if ((*(int *)((int)param_1 + 0x30) == 0) && (*(int *)((int)param_1 + 0x32) == 0)) {
    puStack_14 = (undefined1 *)0xd855;
    LSTRCAT();
    uVar3 = 0x1028;
    uVar4 = unaff_SS;
    uVar2 = FUN_1028_98a6();
    *(undefined2 *)((int)param_1 + 0x30) = uVar2;
    *(undefined2 *)((int)param_1 + 0x32) = uVar4;
    local_20e[local_210] = 0;
  }
  puStack_14 = (undefined1 *)0x104;
  uVar4 = 0x1080;
  uStack_18 = 0xd895;
  uStack_16 = uVar3;
  iVar1 = GETFILETITLE();
  if (iVar1 != 0) {
    puStack_14 = (undefined1 *)0x1080;
    uVar4 = 0x1000;
    uStack_16 = 0xd8b1;
    FUN_1000_3dd2();
  }
  if ((*(int *)((int)param_1 + 0x2c) == 0) && (*(int *)((int)param_1 + 0x2e) == 0)) {
    uVar4 = 0x1028;
    puStack_14 = (undefined1 *)0xd8d5;
    uVar3 = unaff_SS;
    uVar2 = FUN_1028_98a6();
    *(undefined2 *)((int)param_1 + 0x2c) = uVar2;
    *(undefined2 *)((int)param_1 + 0x2e) = uVar3;
  }
  if ((*(int *)((int)param_1 + 0x34) == 0) && (*(int *)((int)param_1 + 0x36) == 0)) {
    puStack_14 = (undefined1 *)0xbe7a;
    uStack_18 = 0xd90d;
    uStack_16 = uVar4;
    LSTRCAT();
    puStack_14 = (undefined1 *)0x1080;
    uVar4 = 0x1028;
    uStack_16 = 0xd91a;
    uVar3 = unaff_SS;
    uVar2 = FUN_1028_98a6();
    *(undefined2 *)((int)param_1 + 0x34) = uVar2;
    *(undefined2 *)((int)param_1 + 0x36) = uVar3;
  }
  if ((*(int *)((int)param_1 + 0x26) == 0) && (*(int *)((int)param_1 + 0x28) == 0)) {
    puStack_14 = local_310;
    uStack_18 = 0xd94f;
    uStack_16 = uVar4;
    uVar5 = FUN_1008_898a();
    uVar3 = (undefined2)((ulong)uVar5 >> 0x10);
    if ((int)uVar5 == 0) {
      puStack_14 = (undefined1 *)0x1008;
      uVar4 = 0x1028;
      uStack_16 = 0xd985;
      uVar2 = FUN_1028_98a6();
      *(undefined2 *)((int)param_1 + 0x26) = uVar2;
      *(undefined2 *)((int)param_1 + 0x28) = uVar3;
    }
    else {
      puStack_14 = (undefined1 *)0x1008;
      uVar4 = 0x1028;
      uStack_16 = 0xd964;
      uVar3 = FUN_1028_98a6();
      *(undefined2 *)((int)param_1 + 0x26) = uVar3;
      *(undefined2 *)((int)param_1 + 0x28) = unaff_SS;
    }
  }
  DAT_1038_05aa = *(int *)((int)param_1 + 0x26);
  DAT_1038_05ac = *(int *)((int)param_1 + 0x28);
  if ((DAT_1038_05aa == 0) && (DAT_1038_05ac == 0)) {
    puStack_14 = (undefined1 *)0xda;
    uStack_18 = 0xd9cd;
    uStack_16 = uVar4;
    uVar3 = FUN_1000_3dd2();
  }
  else {
    uVar3 = 0;
  }
  return uVar3;
}



// ==== 1010:d9d6  FUN_1010_d9d6 ====

void __stdcall16far FUN_1010_d9d6(undefined2 param_1,undefined2 param_2,int param_3,int param_4)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined2 unaff_SS;
  
  FUN_1028_6e40(0x1038);
  if (param_4 < 0) {
    if (*(int *)&DAT_1038_1bfa == 0) {
      DEFHOOKPROC(0x1028,0x592,unaff_SS,param_1,param_2,param_3);
    }
    else {
      CALLNEXTHOOKEX(0x1028,param_1,param_2,param_3,param_4,*(undefined2 *)&DAT_1038_0592);
    }
  }
  else {
    if (param_3 != 0) {
      FUN_1000_3dd2(0x40,0xbe80,(undefined2 *)&DAT_1038_1010);
    }
    puVar2 = (undefined4 *)FUN_1018_0018(param_1,param_2,param_4);
    puVar1 = (undefined2 *)((int)*puVar2 + 0x58);
    (*(code *)*puVar1)(0x1018,puVar2,param_2);
  }
  return;
}



// ==== 1010:da7c  FUN_1010_da7c ====

void __cdecl16far FUN_1010_da7c(void)

{
  int iVar1;
  int in_DX;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = FUN_1018_0018();
  if (((iVar1 != 0) || (in_DX != 0)) &&
     ((iVar1 = FUN_1018_0018(), *(int *)(iVar1 + 0xa6) != 0 || (*(int *)(iVar1 + 0xa8) != 0)))) {
    iVar1 = FUN_1018_0018();
    (*(code *)*(undefined2 *)(iVar1 + 0xa6))(0x1018);
  }
  uVar2 = 0x1018;
  if ((DAT_1038_1c08 != (code *)0x0) || (DAT_1038_1c0a != 0)) {
    (*DAT_1038_1c08)(0x1018,0,1);
    DAT_1038_1c08 = (code *)0x0;
    DAT_1038_1c0a = 0;
  }
  if (DAT_1038_05b2 != 0) {
    uVar2 = 0x1080;
    DELETEOBJECT(0x1018,DAT_1038_05b2);
    DAT_1038_05b2 = 0;
  }
  if ((DAT_1038_0592 != 0) || (DAT_1038_0594 != 0)) {
    if (DAT_1038_1bfa == 0) {
      UNHOOKWINDOWSHOOK(uVar2,0xd9d6,(undefined2 *)&DAT_1038_1010);
    }
    else {
      UNHOOKWINDOWSHOOKEX(uVar2,DAT_1038_0592,DAT_1038_0594);
    }
    uVar2 = 0x1080;
    DAT_1038_0592 = 0;
    DAT_1038_0594 = 0;
  }
  if ((DAT_1038_058e != 0) || (DAT_1038_0590 != 0)) {
    if (DAT_1038_1bfa == 0) {
      uVar2 = 0x1000;
      FUN_1000_3dd2(0x6c,0xbe80,(undefined2 *)&DAT_1038_1010);
    }
    UNHOOKWINDOWSHOOKEX(uVar2,DAT_1038_058e,DAT_1038_0590);
    DAT_1038_058e = 0;
    DAT_1038_0590 = 0;
  }
  return;
}



// ==== 1010:dba4  FUN_1010_dba4 ====

void __stdcall16far FUN_1010_dba4(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 local_16;
  int iStack_14;
  undefined2 uStack_12;
  undefined2 *puStack_10;
  int iVar4;
  
  FUN_1028_6e40();
  puStack_10 = (undefined2 *)0x1cc;
  uStack_12 = 0x1028;
  uVar3 = 0x1008;
  iStack_14 = 0xdbc5;
  FUN_1008_0388();
  for (iVar4 = 0; iVar4 < 4; iVar4 = iVar4 + 1) {
    uVar3 = 0x1000;
    iVar1 = FUN_1000_40d4();
    if (iVar1 != 0) break;
    puStack_10 = &local_16;
    uStack_12 = 0x1000;
    iStack_14 = 0xdc0e;
    _WSPRINTF();
    puStack_10 = &local_16;
    iStack_14 = (int)param_1 + 0x56 + iVar4 * 8;
    uStack_12 = param_1._2_2_;
    local_16 = 0x1080;
    uVar2 = param_1._2_2_;
    iStack_14 = FUN_1000_4100();
    local_16 = *(undefined2 *)((int)param_1 + 0x36);
    uVar3 = 0x1080;
    uStack_12 = uVar2;
    WRITEPRIVATEPROFILESTRING(0x1000,*(undefined2 *)((int)param_1 + 0x34));
  }
  if (*(int *)((int)param_1 + 0x92) != 0) {
    puStack_10 = (undefined2 *)*(undefined2 *)((int)param_1 + 0x92);
    local_16 = uVar3;
    iStack_14 = (int)param_1;
    uStack_12 = param_1._2_2_;
    FUN_1020_b5b8();
  }
  return;
}


