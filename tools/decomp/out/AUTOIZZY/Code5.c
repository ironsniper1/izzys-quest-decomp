// Decompiled by Ghidra from AUTOIZZY.EXE, block Code5

// ==== 1020:0310  FUN_1020_0310 ====

void __cdecl16far FUN_1020_0310(void)

{
  FUN_1008_06f4(0x1a9a,0x264,0x1038);
  return;
}



// ==== 1020:032c  FUN_1020_032c ====

undefined4 __stdcall16far FUN_1020_032c(void)

{
  FUN_1028_6e40();
  return 0x10380264;
}



// ==== 1020:0364  FUN_1020_0364 ====

undefined4 __stdcall16far FUN_1020_0364(void)

{
  FUN_1028_6e40();
  return 0x10380278;
}



// ==== 1020:039c  FUN_1020_039c ====

undefined4 __stdcall16far FUN_1020_039c(void)

{
  FUN_1028_6e40();
  return 0x1038028c;
}



// ==== 1020:051a  FUN_1020_051a ====

void __stdcall16far FUN_1020_051a(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xadb6;
  puVar1[1] = 0x1028;
  FUN_1008_2d28(puVar1 + 0x28,uVar2);
  FUN_1008_4144(puVar1,uVar2);
  return;
}



// ==== 1020:0670  FUN_1020_0670 ====

bool __stdcall16far FUN_1020_0670(undefined4 param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(int *)(iVar2 + 0x22) != 0) {
    FUN_1000_3dd2(0x97,0,0x1020);
  }
  if ((param_2 == 0) && (param_3 == 0)) {
    FUN_1000_3dd2(0x98,0,0x1020);
  }
  FUN_1018_0068();
  uVar1 = LOADACCELERATORS(0x1018,param_2,param_3);
  *(undefined2 *)(iVar2 + 0x22) = uVar1;
  return *(int *)(iVar2 + 0x22) != 0;
}



// ==== 1020:0700  FUN_1020_0700 ====

undefined2 __stdcall16far FUN_1020_0700(undefined4 *param_1,undefined2 *param_2)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  int iVar6;
  undefined4 *puVar7;
  
  FUN_1028_6e40();
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  puVar3 = (undefined2 *)param_2;
  if ((puVar3[1] == 0x201) || (puVar3[1] == 0xa1)) {
    FUN_1028_3942(*param_2);
  }
  iVar6 = (int)((ulong)param_1 >> 0x10);
  puVar4 = (undefined4 *)param_1;
  if ((*(int *)((int)puVar4 + 0x36) != 0) || (*(int *)(puVar4 + 0xe) != 0)) {
    puVar7 = (undefined4 *)*(undefined4 *)((int)puVar4 + 0x36);
    puVar1 = (undefined2 *)((int)*puVar7 + 0x34);
    iVar2 = (*(code *)*puVar1)(0x1028,(undefined4 *)puVar7,(int)((ulong)puVar7 >> 0x10),puVar3,uVar5
                              );
    if (iVar2 != 0) {
      return 1;
    }
  }
  if (((uint)puVar3[1] < 0x100) || (0x108 < (uint)puVar3[1])) {
    uVar5 = 0;
  }
  else {
    puVar1 = (undefined2 *)((int)*param_1 + 0x70);
    puVar7 = (undefined4 *)(*(code *)*puVar1)(0x1028);
    if ((puVar7 != (undefined4 *)0x0) &&
       (puVar1 = (undefined2 *)((int)*puVar7 + 0x68), iVar2 = (*(code *)*puVar1)(0x1028,puVar7),
       iVar2 != 0)) {
      iVar6 = iVar2;
    }
    if ((iVar6 == 0) || (iVar6 = TRANSLATEACCELERATOR(0x1028,puVar3,uVar5,iVar6), iVar6 == 0)) {
      uVar5 = 0;
    }
    else {
      uVar5 = 1;
    }
  }
  return uVar5;
}



// ==== 1020:0814  FUN_1020_0814 ====

void __stdcall16far FUN_1020_0814(int param_1,int param_2)

{
  undefined2 *puVar1;
  undefined4 *local_8;
  
  FUN_1028_6e40();
  if ((param_1 != 0) || (param_2 != 0)) {
    _local_8 = (undefined4 *)CONCAT22(param_2,(undefined4 *)0x1);
    puVar1 = (undefined2 *)((int)*_local_8 + 4);
    (*(code *)*puVar1)(0x1028,1,param_2);
  }
  return;
}



// ==== 1020:0f50  FUN_1020_0f50 ====

/* WARNING: Removing unreachable block (ram,0x10200fca) */
/* WARNING: Removing unreachable block (ram,0x10200ffe) */

void __stdcall16far FUN_1020_0f50(undefined4 param_1,int param_2)

{
  int iVar1;
  int iVar2;
  uint extraout_DX;
  undefined2 uVar3;
  long lVar4;
  
  FUN_1028_6e40();
  GETDESKTOPWINDOW(0x1028);
  iVar1 = GETWINDOW(0x1080,5);
  while (iVar1 != 0) {
    uVar3 = 0x1008;
    iVar2 = FUN_1008_59d2(iVar1,*(undefined2 *)((int)param_1 + 0x14));
    if (iVar2 != 0) {
      uVar3 = 0x1008;
      lVar4 = FUN_1008_39be(iVar1);
      if (lVar4 != 0) {
        uVar3 = 0x1080;
        GETWINDOWLONG(0x1008,0xfff0);
        if ((param_2 == 0) && ((extraout_DX & 0x1800) == 0x1000)) {
          uVar3 = 0x1080;
          SHOWWINDOW(0x1080,0);
        }
        else if ((param_2 != 0) && ((extraout_DX & 0x1000) == 0)) {
          uVar3 = 0x1080;
          SHOWWINDOW(0x1080,4);
        }
      }
    }
    iVar1 = GETWINDOW(uVar3,2);
  }
  return;
}



// ==== 1020:1032  FUN_1020_1032 ====

undefined2 __stdcall16far FUN_1020_1032(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  iVar1 = (int)param_3;
  if ((*(int *)(iVar1 + 0x1a) == 0) && (*(int *)(iVar1 + 0x1c) == 0)) {
    *(undefined2 *)(iVar1 + 0x1a) = 0x9e;
    *(undefined2 *)(iVar1 + 0x1c) = 0x1008;
  }
  return 1;
}



// ==== 1020:1072  FUN_1020_1072 ====

bool __stdcall16far
FUN_1020_1072(undefined4 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,int param_6,int param_7,int param_8,int param_9,int *param_10,
             undefined2 param_11,undefined2 param_12,undefined2 param_13,undefined2 param_14,
             undefined2 param_15,undefined2 param_16)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  undefined2 in_DX;
  undefined4 *puVar5;
  int *piVar6;
  undefined2 uVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  
  FUN_1028_6e40();
  if ((param_8 == 0) && (param_9 == 0)) {
    iVar10 = FUN_1018_0018();
    param_8 = *(int *)(iVar10 + 0x1e);
    param_9 = *(int *)(iVar10 + 0x20);
  }
  iVar10 = 0;
  puVar5 = (undefined4 *)param_1;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_6 != 0) || (param_7 != 0)) {
    uVar2 = FUN_1018_0068(0);
    iVar10 = LOADMENU(0x1018,param_6,param_7);
    if (iVar10 == 0) {
      FUN_1010_8ecc(0x10c4,0x1000,uVar2,0);
      puVar1 = (undefined2 *)((int)*param_1 + 0x60);
      (*(code *)*puVar1)((undefined2 *)&DAT_1038_1010,puVar5,uVar7);
      return false;
    }
  }
  FUN_1008_2f16(puVar5 + 0x14,uVar7,param_13,param_14);
  iVar9 = *param_10;
  uVar2 = (undefined2)((ulong)param_10 >> 0x10);
  piVar6 = (int *)param_10;
  iVar8 = piVar6[1];
  iVar3 = piVar6[2] - *param_10;
  iVar4 = piVar6[3] - piVar6[1];
  uVar2 = FUN_1018_3966(param_8,param_9);
  iVar10 = FUN_1008_3eb4(puVar5,uVar7,param_2,param_3,iVar10,uVar2,iVar4,iVar3,iVar8,iVar9,param_11,
                         param_12,param_13,param_14,param_15,param_16,param_4,param_5);
  if (iVar10 == 0) {
    FUN_1010_8ecc(0x10f0,0x1000);
  }
  return iVar10 != 0;
}



// ==== 1020:11a2  FUN_1020_11a2 ====

undefined2 __stdcall16far FUN_1020_11a2(undefined2 param_1,undefined2 param_2,int *param_3)

{
  undefined2 *puVar1;
  int iVar2;
  uint uVar3;
  undefined2 unaff_DI;
  undefined2 unaff_SS;
  long lVar4;
  undefined4 uVar5;
  undefined2 uVar6;
  undefined2 local_10;
  undefined2 *puStack_e;
  uint uStack_c;
  int iStack_a;
  int local_8;
  
  _local_8 = (undefined4 *)CONCAT22(0x11ad,local_8);
  FUN_1028_6e40();
  if ((((int *)param_3 != (int *)0x0) || (param_3._2_2_ != 0)) &&
     ((*param_3 != 0 || (((int *)param_3)[1] != 0)))) {
    _local_8 = (undefined4 *)CONCAT22(unaff_DI,((int *)param_3)[1]);
    iStack_a = *param_3;
    uStack_c = 0x1028;
    puStack_e = (undefined2 *)&DAT_1038_11e6;
    lVar4 = FUN_1008_0550();
    uVar3 = (uint)((ulong)lVar4 >> 0x10);
    if (lVar4 == 0) {
      puVar1 = *(undefined2 **)param_3;
      _local_8 = (undefined4 *)(ulong)(uint)((undefined2 *)puVar1)[1];
      iStack_a = *puVar1;
      uStack_c = 0x1000;
      puStack_e = (undefined2 *)0x1116;
      local_10 = 0x1008;
      FUN_1010_8ecc();
      return 0;
    }
    local_8 = 0x1038;
    iStack_a = 0x248;
    puStack_e = (undefined2 *)0x1038;
    local_10 = 0x1008;
    uStack_c = uVar3;
    iVar2 = FUN_1008_0282();
    if (iVar2 == 0) {
      local_8 = 0x1020;
      iStack_a = 0;
      uStack_c = 0x1bb;
      puStack_e = (undefined2 *)0x1008;
      local_10 = 0x124d;
      FUN_1000_3dd2();
    }
    _local_8 = (undefined4 *)((ulong)uVar3 << 0x10);
    iStack_a = 0;
    uStack_c = 0;
    puStack_e = (undefined2 *)0x0;
    local_10 = 0x5080;
    uVar6 = 0;
    uVar5 = FUN_1018_0708(&local_10,unaff_SS,0,0,0,0);
    puVar1 = (undefined2 *)((int)*_local_8 + 0x30);
    iVar2 = (*(code *)*puVar1)(0x1018,(undefined4 *)_local_8,(int)((ulong)_local_8 >> 0x10),
                               (int *)param_3,param_3._2_2_,0xe900,param_1,param_2,uVar5,uVar6);
    if (iVar2 == 0) {
      FUN_1010_8ecc(0x1148,0x1000);
      return 0;
    }
  }
  return 1;
}



// ==== 1020:1382  FUN_1020_1382 ====

undefined2 __stdcall16far FUN_1020_1382(undefined4 *param_1,uint param_2)

{
  undefined2 *puVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  int local_2a;
  int local_28;
  undefined1 local_22 [4];
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  undefined1 *puStack_1a;
  
  FUN_1028_6e40();
  if ((param_2 == 0) || (0x7fff < param_2)) {
    FUN_1000_3dd2();
  }
  FUN_1018_0068();
  iVar2 = LOADICON();
  if (iVar2 != 0) {
    FUN_1028_9c4e();
    puVar1 = (undefined2 *)((int)*param_1 + 0x38);
    (*(code *)*puVar1)();
    if ((local_2a != 0) || (local_28 != 0)) {
      FUN_1018_0034();
      puStack_1a = local_22;
      uStack_1c = 0x1018;
      uStack_1e = 0x143c;
      iVar3 = GETCLASSINFO();
      if ((iVar3 != 0) && (local_2a != iVar2)) {
        uStack_1c = 0x1080;
        uStack_1e = 0x1460;
        puStack_1a = (undefined1 *)iVar2;
        uVar4 = FUN_1008_4c9e();
        return uVar4;
      }
    }
  }
  return 0;
}



// ==== 1020:1472  FUN_1020_1472 ====

undefined2 __stdcall16far
FUN_1020_1472(undefined4 param_1,int param_2,int param_3,undefined2 param_4,undefined2 param_5,
             undefined2 param_6,undefined2 param_7,uint param_8)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined1 auStackY_aa [128];
  
  FUN_1028_6e40();
  if ((param_8 == 0) || (0x7fff < param_8)) {
    FUN_1000_3dd2();
  }
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if ((*(int *)(iVar3 + 0x3a) != 0) && (*(uint *)(iVar3 + 0x3a) != param_8)) {
    FUN_1000_3dd2();
  }
  *(uint *)(iVar3 + 0x3a) = param_8;
  FUN_1008_2ba4();
  iVar1 = FUN_1008_88b2();
  if (iVar1 != 0) {
    uVar2 = FUN_1000_4100(auStackY_aa + 0x9e);
    FUN_1008_8a18(10,0,uVar2);
  }
  FUN_1020_1382(iVar3,uVar4);
  uVar2 = FUN_1000_4100(iVar3 + 0x50);
  iVar1 = FUN_1020_1072(iVar3,uVar4,param_2,param_3,0,0,param_8,0,param_4,param_5,0x1a9e,0x1038,
                        param_6,param_7,uVar2);
  if (iVar1 == 0) {
    uVar2 = 0x15a6;
    FUN_1008_2d28();
  }
  else {
    if (*(int *)(iVar3 + 0x14) == 0) {
      FUN_1000_3dd2();
    }
    uVar2 = GETMENU();
    *(undefined2 *)(iVar3 + 0x20) = uVar2;
    uVar2 = 0x1020;
    FUN_1020_0670(iVar3,uVar4);
    if ((param_2 == 0) && (param_3 == 0)) {
      uVar2 = 0x1018;
      FUN_1018_42c6(iVar3,uVar4,1,1,0,0);
    }
    FUN_1008_2d28();
  }
  return uVar2;
}



// ==== 1020:1640  FUN_1020_1640 ====

void __stdcall16far FUN_1020_1640(undefined4 *param_1,int param_2)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  undefined4 *puVar3;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 == 0) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x70);
    puVar3 = (undefined4 *)(*(code *)*puVar1)(0x1028,(undefined4 *)param_1,uVar2);
    if (puVar3 != (undefined4 *)0x0) {
      puVar1 = (undefined2 *)((int)*puVar3 + 100);
      param_2 = (*(code *)*puVar1)(0x1028,puVar3);
    }
    if (param_2 == 0) {
      param_2 = *(int *)((undefined4 *)param_1 + 8);
    }
  }
  SETMENU(0x1028,param_2);
  return;
}



// ==== 1020:16b4  FUN_1020_16b4 ====

void __stdcall16far FUN_1020_16b4(undefined4 *param_1)

{
  undefined2 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 extraout_DX;
  undefined2 extraout_DX_00;
  undefined4 *puVar6;
  int iVar7;
  undefined4 *puVar8;
  undefined4 uVar9;
  undefined2 uVar10;
  
  FUN_1028_6e40();
  iVar7 = (int)((ulong)param_1 >> 0x10);
  puVar6 = (undefined4 *)param_1;
  if (((*(int *)(puVar6 + 0x11) != 0) || (*(int *)((int)puVar6 + 0x46) != 0)) &&
     (iVar2 = (**(code **)(puVar6 + 0x11))(0x1028,puVar6,iVar7), iVar2 == 0)) {
    return;
  }
  puVar1 = (undefined2 *)((int)*param_1 + 0x70);
  puVar8 = (undefined4 *)(*(code *)*puVar1)(0x1028,puVar6,iVar7);
  if (puVar8 == (undefined4 *)0x0) {
    uVar5 = 0;
  }
  else {
    puVar1 = (undefined2 *)((int)*puVar8 + 0x5c);
    uVar9 = (*(code *)*puVar1)(0x1028,puVar8,puVar6,iVar7);
    uVar5 = (undefined2)((ulong)uVar9 >> 0x10);
    if ((int)uVar9 == 0) {
      return;
    }
  }
  iVar2 = FUN_1018_0018();
  if (((undefined4 *)*(int *)(iVar2 + 0x1e) == puVar6) && (*(int *)(iVar2 + 0x20) == iVar7)) {
    if (((undefined4 *)puVar8 == (undefined4 *)0x0) && ((int)((ulong)puVar8 >> 0x10) == 0)) {
      puVar3 = (undefined4 *)FUN_1018_0018();
      puVar1 = (undefined2 *)((int)*puVar3 + 0x4c);
      uVar9 = (*(code *)*puVar1)(0x1018,puVar3,uVar5);
      uVar5 = (undefined2)((ulong)uVar9 >> 0x10);
      if ((int)uVar9 == 0) {
        return;
      }
    }
    uVar4 = FUN_1018_0018();
    FUN_1020_a9d4(uVar4,uVar5);
    uVar10 = 0;
    uVar5 = extraout_DX;
    uVar4 = FUN_1018_0018(0);
    FUN_1020_a92a(uVar4,uVar5,uVar10);
    uVar5 = extraout_DX_00;
    iVar2 = FUN_1020_611a();
    if (iVar2 == 0) {
      FUN_1020_614c(0);
      return;
    }
    iVar2 = FUN_1018_0018();
    if ((*(int *)(iVar2 + 0x1e) == 0) && (*(int *)(iVar2 + 0x20) == 0)) {
      POSTQUITMESSAGE(0x1018,0);
      return;
    }
  }
  iVar2 = (int)((ulong)puVar8 >> 0x10);
  if (((undefined4 *)puVar8 != (undefined4 *)0x0) || (iVar2 != 0)) {
    puVar1 = (undefined2 *)((int)*puVar8 + 0x6c);
    (*(code *)*puVar1)(0x1018,(undefined4 *)puVar8,iVar2,puVar6,iVar7);
  }
  puVar1 = (undefined2 *)((int)*param_1 + 0x34);
  (*(code *)*puVar1)(0x1018,puVar6,iVar7);
  return;
}



// ==== 1020:1812  FUN_1020_1812 ====

void __stdcall16far FUN_1020_1812(undefined4 param_1)

{
  int iVar1;
  undefined2 in_DX;
  undefined2 extraout_DX;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  undefined2 uVar5;
  
  FUN_1028_6e40();
  iVar3 = (int)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(int *)(iVar2 + 0x20) != 0) {
    uVar4 = GETMENU(0x1028,*(undefined2 *)(iVar2 + 0x14));
    in_DX = (undefined2)((ulong)uVar4 >> 0x10);
    if ((int)uVar4 != *(int *)(iVar2 + 0x20)) {
      uVar5 = *(undefined2 *)(iVar2 + 0x14);
      SETMENU(0x1080,*(undefined2 *)(iVar2 + 0x20));
      uVar4 = GETMENU(0x1080,*(undefined2 *)(iVar2 + 0x14),uVar5);
      in_DX = (undefined2)((ulong)uVar4 >> 0x10);
      if ((int)uVar4 != *(int *)(iVar2 + 0x20)) {
        FUN_1000_3dd2(0x26f,0,0x1020);
        in_DX = extraout_DX;
      }
    }
  }
  iVar1 = FUN_1018_0018();
  if ((*(int *)(iVar1 + 0x1e) == iVar2) && (*(int *)(iVar1 + 0x20) == iVar3)) {
    WINHELP(0x1018,0,0,2,0,0);
  }
  FUN_1018_4d8e(iVar2,iVar3);
  return;
}



// ==== 1020:18ce  FUN_1020_18ce ====

void __stdcall16far FUN_1020_18ce(int param_1,int param_2)

{
  int iVar1;
  undefined2 in_DX;
  
  FUN_1028_6e40();
  iVar1 = FUN_1018_0018();
  if (((*(int *)(iVar1 + 0x1e) == param_1) && (*(int *)(iVar1 + 0x20) == param_2)) &&
     (iVar1 = FUN_1020_611a(), iVar1 != 0)) {
    POSTQUITMESSAGE(0x1020,0);
  }
  FUN_1008_41fc(param_1,param_2);
  return;
}



// ==== 1020:1924  FUN_1020_1924 ====

undefined2 __stdcall16far
FUN_1020_1924(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined4 *param_6,undefined2 param_7,undefined4 *param_8)

{
  undefined2 *puVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  long lVar5;
  undefined4 uVar6;
  
  FUN_1028_6e40();
  lVar5 = FUN_1020_2120();
  uVar4 = (undefined2)((ulong)lVar5 >> 0x10);
  if ((lVar5 == 0) ||
     (puVar1 = (undefined2 *)((int)*(undefined4 *)CONCAT22(uVar4,param_8) + 0x14),
     iVar2 = (*(code *)*puVar1)(0x1020,param_8,uVar4,param_3,param_4,param_5,param_6), iVar2 == 0))
  {
    uVar6 = FUN_1008_9290(param_1,param_2,param_3,param_4,param_5,param_6,param_7,param_8);
    iVar2 = (int)((ulong)uVar6 >> 0x10);
    if ((int)uVar6 == 0) {
      iVar3 = FUN_1018_0018();
      if (((iVar3 == 0) && (iVar2 == 0)) ||
         (puVar1 = (undefined2 *)((int)*(undefined4 *)CONCAT22(param_7,param_6) + 0x14),
         iVar2 = (*(code *)*puVar1)(0x1018,param_6,param_7,param_3,param_4,param_5,param_6,param_7,
                                    param_8), iVar2 == 0)) {
        uVar4 = 0;
      }
      else {
        uVar4 = 1;
      }
    }
    else {
      uVar4 = 1;
    }
  }
  else {
    uVar4 = 1;
  }
  return uVar4;
}



// ==== 1020:1a00  FUN_1020_1a00 ====

void __stdcall16far FUN_1020_1a00(void)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  long lVar4;
  
  FUN_1028_6e40();
  lVar4 = FUN_1020_2120();
  uVar2 = (undefined2)((ulong)lVar4 >> 0x10);
  if (lVar4 != 0) {
    uVar3 = uVar2;
    iVar1 = FUN_1008_38b6();
    uVar3 = *(undefined2 *)(iVar1 + 4);
    FUN_1018_3a5e(0x114,uVar2,*(undefined2 *)(iVar1 + 6),*(undefined2 *)(iVar1 + 8),uVar3,0x114);
  }
  return;
}



// ==== 1020:1a64  FUN_1020_1a64 ====

void __stdcall16far FUN_1020_1a64(void)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  long lVar4;
  
  FUN_1028_6e40();
  lVar4 = FUN_1020_2120();
  uVar2 = (undefined2)((ulong)lVar4 >> 0x10);
  if (lVar4 != 0) {
    uVar3 = uVar2;
    iVar1 = FUN_1008_38b6();
    uVar3 = *(undefined2 *)(iVar1 + 4);
    FUN_1018_3a5e(0x115,uVar2,*(undefined2 *)(iVar1 + 6),*(undefined2 *)(iVar1 + 8),uVar3,0x115);
  }
  return;
}



// ==== 1020:1ac8  FUN_1020_1ac8 ====

void __stdcall16far
FUN_1020_1ac8(undefined4 *param_1,int param_2,undefined2 param_3,undefined2 param_4,int param_5)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  int iVar7;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined4 *)param_1;
  puVar1 = (undefined2 *)((int)*param_1 + 0x74);
  uVar4 = (*(code *)*puVar1)(0x1028,puVar2,uVar3);
  FUN_1008_0388(0x2bd,0,0x1020,uVar4);
  puVar5 = (undefined4 *)FUN_1020_2120(puVar2,uVar3);
  if (puVar5 == (undefined4 *)0x0) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x74);
    uVar4 = (*(code *)*puVar1)(0x1020,puVar2,uVar3);
    puVar5 = (undefined4 *)FUN_1020_2120(uVar4);
  }
  if ((param_5 != 0) && (param_2 == 0)) {
    puVar6 = (undefined4 *)puVar5;
    iVar7 = (int)((ulong)puVar5 >> 0x10);
    if ((puVar6 != (undefined4 *)0x0) || (iVar7 != 0)) {
      puVar1 = (undefined2 *)((int)*puVar5 + 0x90);
      (*(code *)*puVar1)(0x1020,puVar6,iVar7,puVar6,iVar7,puVar6,iVar7,1);
    }
  }
  iVar7 = (int)((ulong)puVar5 >> 0x10);
  if (((undefined4 *)puVar5 != (undefined4 *)0x0) || (iVar7 != 0)) {
    puVar1 = (undefined2 *)((int)*puVar5 + 0xb0);
    (*(code *)*puVar1)(0x1020,(undefined4 *)puVar5,iVar7,puVar2,uVar3,param_5);
  }
  FUN_1018_4cc2(puVar2,uVar3,param_2,param_3,param_4,param_5);
  return;
}



// ==== 1020:1bb4  FUN_1020_1bb4 ====

void __stdcall16far FUN_1020_1bb4(undefined4 *param_1,undefined2 param_2,int param_3)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  int iVar3;
  undefined2 extraout_DX;
  undefined2 uVar4;
  uint uVar5;
  undefined4 *puVar6;
  int iVar7;
  undefined4 uVar8;
  long lVar9;
  
  FUN_1028_6e40();
  iVar7 = (int)((ulong)param_1 >> 0x10);
  puVar6 = (undefined4 *)param_1;
  if ((*(int *)((int)puVar6 + 0x36) != 0) || (*(int *)(puVar6 + 0xe) != 0)) {
    puVar2 = (undefined4 *)*(undefined4 *)((int)puVar6 + 0x36);
    puVar1 = (undefined2 *)((int)*puVar2 + 0x38);
    (*(code *)*puVar1)(0x1028,(undefined4 *)puVar2,(int)((ulong)puVar2 >> 0x10),param_3);
  }
  if (param_3 == 0) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x9c);
    (*(code *)*puVar1)(0x1028,puVar6,iVar7);
    uVar4 = extraout_DX;
    iVar3 = FUN_1018_0018();
    if (((undefined4 *)*(int *)(iVar3 + 0x1e) == puVar6) && (*(int *)(iVar3 + 0x20) == iVar7)) {
      puVar1 = (undefined2 *)((int)*param_1 + 0x74);
      uVar8 = (*(code *)*puVar1)(0x1018,puVar6,iVar7);
      lVar9 = FUN_1020_2120(uVar8);
      uVar5 = (uint)((ulong)lVar9 >> 0x10);
      if (lVar9 != 0) {
        puVar1 = (undefined2 *)((int)*(undefined4 *)((ulong)uVar5 << 0x10) + 0x90);
        (*(code *)*puVar1)(0x1020,0,uVar5,0,uVar5,0,uVar5);
      }
    }
  }
  FUN_1018_4ce4(puVar6,iVar7,param_2,param_3);
  return;
}



// ==== 1020:1c82  FUN_1020_1c82 ====

void __stdcall16far
FUN_1020_1c82(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             uint param_5)

{
  uint uVar1;
  undefined4 uVar2;
  long lVar3;
  
  FUN_1028_6e40();
  uVar2 = FUN_1008_5b72(param_1,param_2);
  FUN_1008_0388(0x2ed,0,0x1020,uVar2);
  uVar2 = FUN_1008_5b72(param_1,param_2);
  if (*(int *)((int)uVar2 + 0x28) == 0) {
    FUN_1018_52bc(param_1,param_2,param_3,param_4,param_5);
  }
  else {
    uVar1 = param_5 & 0xfff0;
    if ((((((uVar1 == 0xf000) || (uVar1 == 0xf010)) || (uVar1 == 0xf020)) ||
         ((uVar1 == 0xf030 || (uVar1 == 0xf040)))) ||
        ((uVar1 == 0xf050 || ((uVar1 == 0xf060 || (uVar1 == 0xf120)))))) || (uVar1 == 0xf130)) {
      lVar3 = FUN_1018_3a5e(param_1,param_2,((param_5 & 0xff0) >> 4) + 0xef00,1,0,0x365);
      if (lVar3 == 0) {
        FUN_1018_3a5e(param_1,param_2,0,0,0xe146,0x111);
      }
    }
    else {
      FUN_1018_52bc(param_1,param_2,param_3,param_4,param_5);
    }
  }
  return;
}



// ==== 1020:2120  FUN_1020_2120 ====

undefined4 __stdcall16far FUN_1020_2120(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (((*(int *)(iVar2 + 0x40) != 0) || (*(int *)(iVar2 + 0x42) != 0)) &&
     (iVar1 = FUN_1008_0282(*(undefined2 *)(iVar2 + 0x40),*(undefined2 *)(iVar2 + 0x42),0x278,0x1038
                           ), iVar1 == 0)) {
    FUN_1000_3dd2(0x36a,0,0x1020);
  }
  return CONCAT22(*(undefined2 *)(iVar2 + 0x42),*(undefined2 *)(iVar2 + 0x40));
}



// ==== 1020:22d6  FUN_1020_22d6 ====

void __stdcall16far FUN_1020_22d6(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(int *)(iVar1 + 0x40) == 0) && (*(int *)(iVar1 + 0x42) == 0)) {
    FUN_1018_4fae(iVar1,uVar2,param_2,param_3);
  }
  else {
    FUN_1018_452a(*(undefined2 *)(iVar1 + 0x40),*(undefined2 *)(iVar1 + 0x42));
  }
  return;
}



// ==== 1020:27ae  FUN_1020_27ae ====

undefined2 __stdcall16far FUN_1020_27ae(undefined4 *param_1,int param_2,int param_3,int param_4)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  undefined2 *puVar6;
  long lVar7;
  undefined1 local_10e [248];
  undefined2 uStack_16;
  undefined2 *puStack_14;
  undefined4 uStack_12;
  
  puVar6 = (undefined2 *)0x1028;
  FUN_1028_6e40();
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined4 *)param_1;
  puVar2 = (undefined2 *)((int)*param_1 + 0x88);
  lVar7 = (*(code *)*puVar2)();
  if (lVar7 != 0) {
    if ((param_2 == 0) && (param_3 == 0)) {
      if (param_4 != 0) {
        uStack_12._2_2_ = local_10e;
        uStack_12._0_2_ = 0x1028;
        puVar6 = (undefined2 *)0x1008;
        puStack_14 = (undefined2 *)0x2841;
        iVar3 = FUN_1008_898a();
        if (iVar3 == 0) {
          uStack_12._2_2_ = (undefined1 *)0x11cc;
          uStack_12._0_2_ = 0x1008;
          puVar6 = (undefined2 *)&DAT_1038_1010;
          puStack_14 = (undefined2 *)0x2866;
          FUN_1010_8ecc();
        }
      }
    }
    else if (param_4 != 0) {
      uStack_12._2_2_ = (undefined1 *)0x425;
      uStack_12._0_2_ = 0x1028;
      puVar6 = (undefined2 *)0x1000;
      puStack_14 = (undefined2 *)0x2819;
      FUN_1000_3dd2();
    }
    uStack_16 = 0x287a;
    puStack_14 = puVar6;
    uStack_12 = lVar7;
    FUN_1018_3aba();
  }
  uVar1 = *(undefined2 *)((int)puVar4 + 0x3e);
  *(int *)((int)puVar4 + 0x3e) = param_4;
  *(int *)(puVar4 + 0xf) = param_4;
  return uVar1;
}



// ==== 1020:28ce  FUN_1020_28ce ====

int __stdcall16far
FUN_1020_28ce(undefined4 param_1,undefined2 param_2,undefined2 param_3,int param_4)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  iVar1 = FUN_1028_6e40();
  if (param_4 == 2) {
    uVar3 = (undefined2)((ulong)param_1 >> 0x10);
    iVar2 = (int)param_1;
    iVar1 = *(int *)(iVar2 + 0x3e);
    if (*(int *)(iVar2 + 0x3c) != iVar1) {
      FUN_1018_3a5e(iVar2,uVar3,0,0,*(undefined2 *)(iVar2 + 0x3c),0x362);
      if (*(int *)(iVar2 + 0x3c) == *(int *)(iVar2 + 0x3e)) {
        iVar1 = 0;
      }
      else {
        iVar1 = FUN_1000_3dd2(0x447,0,0x1020);
      }
    }
  }
  return iVar1;
}



// ==== 1020:2b62  FUN_1020_2b62 ====

/* WARNING: Removing unreachable block (ram,0x10202b8d) */

void __stdcall16far FUN_1020_2b62(undefined4 *param_1,int param_2)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  long lVar7;
  undefined4 uVar8;
  
  FUN_1028_6e40();
  uVar3 = FUN_1018_399c((undefined4 *)param_1,param_1._2_2_);
  if ((uVar3 & 0x8000) != 0) {
    if ((*(int *)((int)(undefined4 *)param_1 + 0x36) != 0) ||
       (*(int *)((undefined4 *)param_1 + 0xe) != 0)) {
      puVar2 = (undefined4 *)*(undefined4 *)((int)(undefined4 *)param_1 + 0x36);
      puVar1 = (undefined2 *)((int)*puVar2 + 0x48);
      iVar4 = (*(code *)*puVar1)(0x1018,(undefined4 *)puVar2,(int)((ulong)puVar2 >> 0x10));
      if (iVar4 != 0) {
        return;
      }
    }
    puVar1 = (undefined2 *)((int)*param_1 + 0x70);
    lVar7 = (*(code *)*puVar1)(0x1018,(undefined4 *)param_1,param_1._2_2_);
    if ((param_2 == 0) || (lVar7 == 0)) {
      FUN_1020_2c30((undefined4 *)param_1,param_1._2_2_,0,0);
    }
    else {
      uVar8 = FUN_1018_758a(lVar7);
      uVar6 = (undefined2)((ulong)uVar8 >> 0x10);
      uVar5 = FUN_1000_4100(uVar8);
      FUN_1020_2c30((undefined4 *)param_1,param_1._2_2_,uVar5,uVar6);
    }
  }
  return;
}



// ==== 1020:2c30  FUN_1020_2c30 ====

void __stdcall16far FUN_1020_2c30(undefined4 param_1,int param_2,int param_3)

{
  int iVar1;
  undefined1 local_204 [256];
  undefined1 local_104 [230];
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  int iStack_1a;
  undefined1 *puStack_18;
  
  FUN_1028_6e40();
  FUN_1018_3ae2();
  FUN_1000_4100();
  LSTRCPY();
  if ((param_2 != 0) || (param_3 != 0)) {
    LSTRCAT();
    LSTRCAT();
    if (0 < *(int *)((int)param_1 + 0x1e)) {
      puStack_18 = (undefined1 *)0x1080;
      iStack_1a = 0x2cd6;
      iVar1 = LSTRLEN();
      puStack_18 = local_204 + iVar1;
      iStack_1a = 0x1080;
      uStack_1c = 0x2ce5;
      _WSPRINTF();
    }
  }
  puStack_18 = local_104;
  iStack_1a = 0x1080;
  uStack_1c = 0x2cfd;
  iVar1 = LSTRCMP();
  if (iVar1 != 0) {
    puStack_18 = (undefined1 *)param_1._2_2_;
    iStack_1a = (int)param_1;
    uStack_1c = 0x1080;
    uStack_1e = 0x2d18;
    FUN_1018_3aba();
  }
  return;
}



// ==== 1020:3116  FUN_1020_3116 ====

undefined4 __stdcall16far FUN_1020_3116(undefined4 *param_1)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined4 *)param_1;
  if ((*(uint *)(puVar2 + 0x16) & 1) != 0) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x90);
    (*(code *)*puVar1)(0x1028,puVar2,uVar3,*(undefined2 *)((int)puVar2 + 0x4e));
  }
  if ((*(uint *)(puVar2 + 0x16) & 2) != 0) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x8c);
    (*(code *)*puVar1)(0x1028,puVar2,uVar3,1);
  }
  if ((*(uint *)(puVar2 + 0x16) & 8) != 0) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x78);
    (*(code *)*puVar1)(0x1028,puVar2,uVar3,*(uint *)(puVar2 + 0x16) & 4);
    FUN_1018_40ce(puVar2,uVar3);
  }
  if ((*(int *)(puVar2 + 0xf) != *(int *)((int)puVar2 + 0x3e)) &&
     (FUN_1018_3a5e(puVar2,uVar3,0,0,*(undefined2 *)(puVar2 + 0xf),0x362),
     *(int *)(puVar2 + 0xf) != *(int *)((int)puVar2 + 0x3e))) {
    FUN_1000_3dd2(0x54e,0,0x1020);
  }
  *(undefined2 *)(puVar2 + 0x16) = 0;
  return 0;
}



// ==== 1020:3226  FUN_1020_3226 ====

void __stdcall16far FUN_1020_3226(undefined4 param_1,int param_2)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  int iVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  iVar3 = (int)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_2 != 0) && ((*(int *)(iVar3 + 0x36) != 0 || (*(int *)(iVar3 + 0x38) != 0)))) {
    puVar2 = (undefined4 *)*(undefined4 *)(iVar3 + 0x36);
    puVar1 = (undefined2 *)((int)*puVar2 + 0x30);
    (*(code *)*puVar1)(0x1028,(undefined4 *)puVar2,(int)((ulong)puVar2 >> 0x10));
  }
  FUN_1008_6060(iVar3,uVar4,0,0,iVar3 + 0x2e,uVar4,2,0xe900,0xffff,0);
  return;
}



// ==== 1020:3502  FUN_1020_3502 ====

/* WARNING: Removing unreachable block (ram,0x102035a5) */

void __stdcall16far FUN_1020_3502(undefined4 param_1,int param_2)

{
  int iVar1;
  uint extraout_DX;
  
  FUN_1028_6e40();
  iVar1 = FUN_1018_427e((int)param_1,param_1._2_2_);
  if (iVar1 == 0) {
    if (param_2 == -1) {
      param_2 = 5;
    }
    FUN_1018_4258((int)param_1,param_1._2_2_,param_2);
  }
  else {
    iVar1 = FUN_1018_3cd4((int)param_1,param_1._2_2_);
    if (iVar1 == 0) {
      if (param_2 == 0) {
        FUN_1018_4258((int)param_1,param_1._2_2_,0);
      }
    }
    else {
      if (param_2 == -1) {
        param_2 = 9;
      }
      FUN_1018_4258((int)param_1,param_1._2_2_,param_2);
    }
  }
  FUN_1018_399c((int)param_1,param_1._2_2_);
  if ((extraout_DX & 0x1000) != 0) {
    FUN_1018_3dfa((int)param_1,param_1._2_2_);
    iVar1 = GETLASTACTIVEPOPUP(0x1018,*(undefined2 *)((int)param_1 + 0x14));
    if ((iVar1 != 0) && (iVar1 != *(int *)((int)param_1 + 0x14))) {
      BRINGWINDOWTOTOP(0x1080,iVar1);
    }
  }
  return;
}



// ==== 1020:3a3c  FUN_1020_3a3c ====

undefined2 __stdcall16far FUN_1020_3a3c(undefined4 param_1,undefined4 *param_2)

{
  undefined2 *puVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  long lVar8;
  long lVar9;
  long lVar10;
  undefined1 local_1a [4];
  int local_16;
  undefined1 *local_14;
  
  FUN_1028_6e40();
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  puVar5 = (undefined4 *)param_2;
  puVar1 = (undefined2 *)((int)*param_2 + 0x24);
  iVar2 = (*(code *)*puVar1)();
  if (iVar2 == 0) {
    local_14 = (undefined1 *)0x3a77;
    FUN_1000_3dd2();
  }
  puVar1 = (undefined2 *)((int)*param_2 + 0x3c);
  local_14 = (undefined1 *)0x3a85;
  (*(code *)*puVar1)();
  local_14 = local_1a + -4;
  local_16 = 0;
  puVar1 = (undefined2 *)((int)*param_2 + 0x40);
  (*(code *)*puVar1)();
  FUN_1028_167a(puVar5,uVar6,0);
  local_16 = *(int *)((int)param_1 + 6);
  local_14 = (undefined1 *)*(int *)((int)param_1 + 8);
  iVar2 = *(int *)((int)param_1 + 0xc);
  uVar7 = 0x1020;
  FUN_1020_609c();
  lVar8 = 0;
  lVar9 = 0;
  if ((*(uint *)((int)param_1 + 4) & 3) != 0) {
    if ((*(uint *)((int)param_1 + 4) & 2) == 0) {
      puVar1 = (undefined2 *)((int)*param_2 + 0x2c);
      lVar8 = (*(code *)*puVar1)(0x1020);
    }
    else {
      FUN_1018_1162();
      uVar7 = 0x1028;
      lVar8 = FUN_1028_0cc2(puVar5);
    }
    puVar1 = (undefined2 *)((int)*param_2 + 0x2c);
    lVar9 = (*(code *)*puVar1)(uVar7);
    FUN_1028_10f6();
    FUN_1018_0a2c(&local_16);
    FUN_1018_2852(puVar5,uVar6,iVar2);
    uVar7 = 0x1028;
    FUN_1028_10f6();
  }
  if ((*(uint *)((int)param_1 + 4) & 0x24) != 0) {
    uVar7 = 0x1080;
    UNREALIZEOBJECT();
  }
  if ((*(uint *)((int)param_1 + 4) & 0x20) != 0) {
    puVar1 = (undefined2 *)((int)*param_2 + 0x2c);
    lVar10 = (*(code *)*puVar1)(uVar7);
    if (lVar8 == 0) {
      lVar8 = lVar10;
    }
    FUN_1018_1218();
    lVar10 = FUN_1028_0d58(puVar5);
    if (lVar9 == 0) {
      lVar9 = lVar10;
    }
    FUN_1028_0ffa();
    FUN_1028_10f6();
    FUN_1018_2852(puVar5,uVar6,iVar2);
    uVar7 = 0x1028;
    FUN_1028_10f6();
  }
  if ((*(uint *)((int)param_1 + 4) & 4) != 0) {
    FUN_1018_1218();
    lVar10 = FUN_1028_0d58(puVar5);
    if (lVar9 == 0) {
      lVar9 = lVar10;
    }
    FUN_1028_0ffa();
    FUN_1018_06ec();
    FUN_1020_44e0((int)param_1);
    FUN_1018_07ec(local_1a + -8);
    FUN_1018_2936(puVar5,uVar6,1,0xf,(int)local_14 - (int)(local_1a + -8));
    FUN_1018_07ec(local_1a + -8);
    FUN_1018_2936(puVar5,uVar6,1,0xf,(int)puVar5 - iVar2);
    uVar7 = FUN_1018_0810(&local_16,unaff_SS);
    FUN_1018_2936(puVar5,uVar6,1,0xf,uVar7);
    uVar4 = FUN_1018_0810(&local_16,unaff_SS);
    uVar7 = 0x1018;
    FUN_1018_2936(puVar5,uVar6,1,0xf,uVar4);
  }
  if ((*(uint *)((int)param_1 + 4) & 0x18) != 0) {
    uVar7 = 0x1020;
    uVar3 = FUN_1020_50aa();
    for (iVar2 = 0; iVar2 < 8; iVar2 = iVar2 + 1) {
      if ((1 << ((byte)iVar2 & 0x1f) & uVar3) != 0) {
        FUN_1020_45cc((int)param_1,param_1._2_2_);
        iVar2 = local_16;
        FUN_1018_07ec(&local_16);
        uVar4 = FUN_1018_0810(&local_16,unaff_SS);
        uVar7 = 0x1018;
        FUN_1018_2936(puVar5,uVar6,0x42,0,uVar4);
      }
    }
  }
  if (lVar8 != 0) {
    uVar7 = 0x1028;
    FUN_1028_0cc2(puVar5);
  }
  if (lVar9 != 0) {
    uVar7 = 0x1028;
    FUN_1028_0d58(puVar5);
  }
  puVar1 = (undefined2 *)((int)*param_2 + 0x28);
  iVar2 = (*(code *)*puVar1)(uVar7);
  if (iVar2 == 0) {
    uVar6 = FUN_1000_3dd2(0x114,0x186,0x1020);
  }
  else {
    uVar6 = 0;
  }
  return uVar6;
}



// ==== 1020:4072  FUN_1020_4072 ====

int __stdcall16far FUN_1020_4072(int param_1,int param_2,int param_3)

{
  int iVar1;
  int iVar2;
  
  FUN_1028_6e40();
  if ((8 < param_3) || (param_3 < -1)) {
    FUN_1000_3dd2(0x14c,0x186,0x1020);
  }
  if ((param_3 != 8) && (param_3 != -1)) {
    iVar2 = param_2;
    iVar1 = FUN_1018_07ec(param_1 + 6,param_2);
    if (iVar1 < 0) {
      param_3 = *(int *)(iVar2 + 0xc);
    }
    iVar2 = FUN_1018_0810(param_1 + 6,param_2);
    if (iVar2 < 0) {
      param_3 = *(int *)(param_2 + 0xe);
    }
  }
  return param_3;
}



// ==== 1020:428c  FUN_1020_428c ====

/* WARNING: Removing unreachable block (ram,0x10204305) */
/* WARNING: Removing unreachable block (ram,0x10204311) */
/* WARNING: Removing unreachable block (ram,0x10204320) */
/* WARNING: Removing unreachable block (ram,0x10204329) */
/* WARNING: Removing unreachable block (ram,0x10204326) */
/* WARNING: Removing unreachable block (ram,0x10204336) */
/* WARNING: Removing unreachable block (ram,0x10204356) */
/* WARNING: Removing unreachable block (ram,0x10204353) */
/* WARNING: Removing unreachable block (ram,0x1020436a) */
/* WARNING: Removing unreachable block (ram,0x1020431d) */

void __stdcall16far
FUN_1020_428c(undefined4 param_1,undefined2 param_2,undefined2 param_3,int param_4)

{
  int *piVar1;
  int *piVar2;
  int iVar3;
  int unaff_DI;
  int *local_c;
  int *local_8;
  
  FUN_1028_6e40();
  if (param_4 != 8) {
    FUN_1020_4ef6((int)param_1,param_1._2_2_,0,0);
    FUN_1018_07ec();
    if (*(int *)((int)param_1 + 0x14) != 0) {
      FUN_1028_9cfa();
    }
    piVar1 = (int *)FUN_1018_0810();
    if (*(int *)((int)param_1 + 0x14) == 0) {
      piVar2 = piVar1;
      local_c = piVar1;
      piVar1 = param_1._2_2_;
    }
    else {
      local_c = (int *)0x43fa;
      piVar2 = (int *)FUN_1028_9cfa();
    }
    _local_8 = (int *)CONCAT22(unaff_DI,piVar1);
    if (((piVar1 != (int *)0x0) || (unaff_DI != 0)) && ((int)piVar2 < *(int *)((int)param_1 + 0x10))
       ) {
      if (piVar2 == (int *)0x0) {
        local_c = (int *)0x1;
      }
      else {
        local_c = (int *)((int)local_c / (int)piVar2);
      }
      if (3 < (uint)((int)piVar1 - ((int)param_1 + 6) >> 1)) {
        _local_8 = (int *)CONCAT22(unaff_DI,(int *)0x1020);
        local_c = (int *)0x1a2;
        FUN_1000_3dd2();
      }
      iVar3 = ((int)local_8 - ((int)param_1 + 6) >> 1) * 4;
      *_local_8 = (int)local_c * *(int *)((int)param_1 + 0x10) * -*(int *)(iVar3 + 0x216) +
                  *(int *)((int)param_1 + 6 + *(int *)CONCAT22(0x1020,(int *)(iVar3 + 0x214)));
    }
  }
  return;
}



// ==== 1020:44e0  FUN_1020_44e0 ====

int * __stdcall16far FUN_1020_44e0(undefined4 param_1,int *param_2)

{
  int iVar1;
  int unaff_SS;
  undefined2 ****local_e;
  
  FUN_1028_6e40();
  local_e = (undefined2 ****)0x1;
  iVar1 = FUN_1010_7506();
  if (iVar1 == 0) {
    local_e = (undefined2 ****)&DAT_1038_1010;
    FUN_1000_3dd2();
  }
  iVar1 = *(int *)((int)param_1 + 10);
  local_e = (undefined2 ****)0x4544;
  FUN_1020_609c();
  if ((*(uint *)((int)param_1 + 4) & 0x14) != 0) {
    local_e = (undefined2 ****)0x4566;
    FUN_1020_4786();
  }
  local_e = &local_e;
  FUN_1018_0a2c();
  *param_2 = (int)local_e;
  ((int *)param_2)[1] = unaff_SS;
  ((int *)param_2)[2] = iVar1;
  ((int *)param_2)[3] = (int)&local_e;
  return param_2;
}



// ==== 1020:45cc  FUN_1020_45cc ====

int * __stdcall16far FUN_1020_45cc(undefined4 param_1,int *param_2,int param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  undefined2 uVar5;
  undefined2 ***pppuVar6;
  undefined2 unaff_SS;
  undefined4 local_14;
  int local_10;
  undefined2 ****local_e;
  
  FUN_1028_6e40();
  if (7 < param_3) {
    local_e = (undefined2 ****)0x1028;
    FUN_1000_3dd2();
  }
  pppuVar6 = (undefined2 ***)0x1020;
  local_e = (undefined2 ****)0x4622;
  FUN_1020_609c();
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  if ((*(uint *)((int)param_1 + 4) & 3) != 0) {
    local_e = &local_e;
    pppuVar6 = (undefined2 ***)0x1018;
    FUN_1018_0a2c();
  }
  local_e = (undefined2 ****)pppuVar6;
  iVar1 = FUN_1020_4072();
  local_e = (undefined2 ****)0x4660;
  local_10 = FUN_1020_4786();
  if ((*(uint *)((int)param_1 + 4) & 0x10) != 0) {
    local_e = &local_e;
    local_10 = 0x1020;
    FUN_1018_0a2c();
  }
  local_e = (undefined2 ****)0x469b;
  iVar2 = FUN_1018_07ec();
  local_e = (undefined2 ****)0x46aa;
  iVar3 = FUN_1018_0810();
  local_e = (undefined2 ****)0x46b9;
  FUN_1018_06ec();
  iVar1 = iVar1 * 0x10;
  local_14 = (int *)CONCAT22(0x1020,(int *)(iVar1 + 0x194));
  iVar2 = *(int *)((int)&local_e + *local_14) + local_10 * *(int *)(iVar1 + 0x19c) +
          ((iVar2 - local_10) * *(int *)(iVar1 + 0x198)) / 2;
  iVar1 = *(int *)((int)&local_e + *(int *)(iVar1 + 0x196)) + local_10 * *(int *)(iVar1 + 0x19e) +
          ((iVar3 - local_10) * *(int *)(iVar1 + 0x19a)) / 2;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  piVar4 = (int *)param_2;
  *param_2 = iVar2;
  piVar4[1] = iVar1;
  piVar4[2] = iVar2 + local_10;
  piVar4[3] = iVar1 + local_10;
  return param_2;
}



// ==== 1020:4786  FUN_1020_4786 ====

int __stdcall16far FUN_1020_4786(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  
  FUN_1028_6e40();
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  iVar3 = *(int *)(iVar4 + 0x12);
  if ((*(uint *)(iVar4 + 4) & 0x10) == 0) {
    uVar1 = FUN_1018_07ec(iVar4 + 6,uVar5);
    FUN_1028_9cfa(uVar1);
    uVar1 = FUN_1018_0810(iVar4 + 6,uVar5);
    iVar6 = 0x1018;
    iVar2 = FUN_1028_9cfa(uVar1);
    if (iVar6 < iVar2) {
      uVar5 = FUN_1018_07ec(iVar4 + 6,uVar5);
      iVar4 = FUN_1028_9cfa(uVar5);
    }
    else {
      uVar5 = FUN_1018_0810(iVar4 + 6,uVar5);
      iVar4 = FUN_1028_9cfa(uVar5);
    }
    if (iVar4 < iVar3 * 2) {
      iVar3 = iVar4 / 2;
    }
  }
  return iVar3;
}



// ==== 1020:4ef6  FUN_1020_4ef6 ====

void __stdcall16far
FUN_1020_4ef6(undefined4 param_1,int *param_2,int *param_3,int *param_4,int *param_5,int param_6)

{
  int *piVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int *piVar5;
  
  FUN_1028_6e40();
  if (param_6 < 0) {
    FUN_1000_3dd2(0x299,0x186,0x1020);
  }
  if (8 < param_6) {
    FUN_1000_3dd2(0x29a,0x186,0x1020);
  }
  if (param_6 == 8) {
    param_6 = 0;
  }
  uVar3 = (undefined2)((ulong)param_5 >> 0x10);
  *param_5 = 0;
  ((int *)param_5)[1] = 0;
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  *param_4 = 0;
  ((int *)param_4)[1] = 0;
  piVar5 = (int *)CONCAT22(0x1020,(int *)(param_6 * 0x10 + 0x194));
  if (*(int *)(param_6 * 0x10 + 0x1a0) == param_6) {
    if (((int *)param_3 != (int *)0x0) || (param_3._2_2_ != 0)) {
      piVar1 = (int *)FUN_1018_07ec((int)param_1 + 6,param_1._2_2_);
      piVar5 = (int *)CONCAT22(0x1020,piVar1);
      iVar2 = FUN_1028_9cfa();
      *param_3 = iVar2 / 2 + *(int *)((int)param_1 + 6);
    }
  }
  else {
    *param_5 = (int)param_1 + 6 + *piVar5;
    ((int *)param_5)[1] = param_1._2_2_;
    if (((int *)param_3 != (int *)0x0) || (param_3._2_2_ != 0)) {
      *param_3 = **(int **)param_5;
    }
  }
  uVar3 = (undefined2)((ulong)piVar5 >> 0x10);
  if (((int *)piVar5)[7] == param_6) {
    if (((int *)param_2 != (int *)0x0) || (param_2._2_2_ != 0)) {
      uVar3 = FUN_1018_0810((int)param_1 + 6,param_1._2_2_);
      iVar2 = FUN_1028_9cfa(uVar3);
      *param_2 = iVar2 / 2 + *(int *)((int)param_1 + 8);
    }
  }
  else {
    *param_4 = (int)param_1 + 6 + ((int *)piVar5)[1];
    ((int *)param_4)[1] = param_1._2_2_;
    if (((int *)param_2 != (int *)0x0) || (param_2._2_2_ != 0)) {
      *param_2 = **(int **)param_4;
    }
  }
  return;
}



// ==== 1020:50aa  FUN_1020_50aa ====

uint __stdcall16far FUN_1020_50aa(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  
  FUN_1028_6e40();
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  iVar1 = *(int *)(iVar4 + 0x12);
  uVar2 = FUN_1018_07ec(iVar4 + 6,uVar5);
  FUN_1028_9cfa(uVar2);
  uVar3 = FUN_1018_0810(iVar4 + 6,uVar5);
  iVar4 = FUN_1028_9cfa();
  if (4 < iVar4 + iVar1 * -3) {
    uVar3 = uVar3 | 0xa0;
  }
  return uVar3;
}



// ==== 1020:5128  FUN_1020_5128 ====

void __cdecl16far FUN_1020_5128(void)

{
  FUN_1020_5176(0x1ace,0x1038);
  return;
}



// ==== 1020:5176  FUN_1020_5176 ====

void __stdcall16far FUN_1020_5176(void)

{
  FUN_1028_6e40();
  FUN_1010_d030(DAT_1038_1ac6);
  FUN_1010_d030(DAT_1038_1ac8);
  FUN_1010_d030(DAT_1038_1aca);
  return;
}



// ==== 1020:51c4  FUN_1020_51c4 ====

undefined4 __stdcall16far FUN_1020_51c4(void)

{
  FUN_1028_6e40();
  return 0x10380314;
}



// ==== 1020:5242  FUN_1020_5242 ====

void __stdcall16far FUN_1020_5242(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xa8b0;
  puVar1[1] = 0x1028;
  FUN_1008_4704(puVar1,uVar2);
  FUN_1008_4144(puVar1,uVar2);
  return;
}



// ==== 1020:527c  FUN_1020_527c ====

void __cdecl16far FUN_1020_527c(void)

{
  FUN_1008_06f4(0x1af8,0x328,0x1038);
  return;
}



// ==== 1020:5298  FUN_1020_5298 ====

undefined4 __stdcall16far FUN_1020_5298(void)

{
  FUN_1028_6e40();
  return 0x10380328;
}



// ==== 1020:5316  FUN_1020_5316 ====

void __stdcall16far FUN_1020_5316(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xa91c;
  puVar1[1] = 0x1028;
  FUN_1008_4704(puVar1,uVar2);
  FUN_1008_4144(puVar1,uVar2);
  return;
}



// ==== 1020:5350  FUN_1020_5350 ====

int __stdcall16far FUN_1020_5350(undefined2 param_1,undefined2 param_2,int param_3,int param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  while( true ) {
    if (param_3 < param_4) {
      return 0;
    }
    iVar1 = FUN_1018_476e(param_1,param_2,param_4);
    if (iVar1 != 0) break;
    param_4 = param_4 + 1;
  }
  return param_4;
}



// ==== 1020:5440  FUN_1020_5440 ====

undefined4 __stdcall16far FUN_1020_5440(void)

{
  FUN_1028_6e40();
  return 0x1038033c;
}



// ==== 1020:54bc  FUN_1020_54bc ====

void __stdcall16far FUN_1020_54bc(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xa98c;
  puVar1[1] = 0x1028;
  FUN_1008_4704(puVar1,uVar2);
  FUN_1008_4144(puVar1,uVar2);
  return;
}



// ==== 1020:54f6  FUN_1020_54f6 ====

void __stdcall16far FUN_1020_54f6(void)

{
  FUN_1028_6e40();
  FUN_1000_3dd2(0x79,0x242,0x1020);
  return;
}



// ==== 1020:5564  FUN_1020_5564 ====

void __stdcall16far FUN_1020_5564(void)

{
  FUN_1028_6e40();
  return;
}



// ==== 1020:557a  FUN_1020_557a ====

undefined2 __stdcall16far
FUN_1020_557a(undefined4 *param_1,int *param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,int param_6)

{
  undefined2 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar5 = 0x1028;
  FUN_1028_6e40();
  puVar3 = (undefined4 *)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_6 == 0x2b) {
    if (((int *)param_2 != (int *)0x0) || (param_2._2_2_ != 0)) {
      uVar5 = 0x1000;
      FUN_1000_3dd2(0x87,0x242,0x1020);
    }
    puVar1 = (undefined2 *)((int)*param_1 + 0x6c);
    (*(code *)*puVar1)(uVar5,puVar3,uVar4,param_3,param_4);
  }
  else if (param_6 == 0x2c) {
    if (((int *)param_2 != (int *)0x0) || (param_2._2_2_ != 0)) {
      uVar5 = 0x1000;
      FUN_1000_3dd2(0x8b,0x242,0x1020);
    }
    puVar1 = (undefined2 *)((int)*param_1 + 0x70);
    (*(code *)*puVar1)(uVar5,puVar3,uVar4,param_3,param_4);
  }
  else if (param_6 == 0x2d) {
    if (((int *)param_2 != (int *)0x0) || (param_2._2_2_ != 0)) {
      uVar5 = 0x1000;
      FUN_1000_3dd2(0x93,0x242,0x1020);
    }
    puVar1 = (undefined2 *)((int)*param_1 + 0x78);
    (*(code *)*puVar1)(uVar5,puVar3,uVar4,param_3,param_4);
  }
  else {
    if (param_6 != 0x39) {
      return 0;
    }
    if (((int *)param_2 == (int *)0x0) && (param_2._2_2_ == 0)) {
      uVar5 = 0x1000;
      FUN_1000_3dd2(0x8f,0x242,0x1020);
    }
    puVar1 = (undefined2 *)((int)*param_1 + 0x74);
    iVar2 = (*(code *)*puVar1)(uVar5,puVar3,uVar4,param_3,param_4);
    *param_2 = iVar2;
    ((int *)param_2)[1] = iVar2 >> 0xf;
  }
  return 1;
}



// ==== 1020:56ca  FUN_1020_56ca ====

void __cdecl16far FUN_1020_56ca(void)

{
  FUN_1008_06f4(0x1ae0,0x350,0x1038);
  return;
}



// ==== 1020:56e6  FUN_1020_56e6 ====

undefined4 __stdcall16far FUN_1020_56e6(void)

{
  FUN_1028_6e40();
  return 0x10380350;
}



// ==== 1020:5762  FUN_1020_5762 ====

void __stdcall16far FUN_1020_5762(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xaa08;
  puVar1[1] = 0x1028;
  FUN_1008_4704(puVar1,uVar2);
  FUN_1008_4144(puVar1,uVar2);
  return;
}



// ==== 1020:579c  FUN_1020_579c ====

void __stdcall16far FUN_1020_579c(void)

{
  FUN_1028_6e40();
  FUN_1000_3dd2(0xb6,0x242,0x1020);
  return;
}



// ==== 1020:57c0  FUN_1020_57c0 ====

void __stdcall16far FUN_1020_57c0(void)

{
  FUN_1028_6e40();
  FUN_1000_3dd2(0xb8,0x242,0x1020);
  return;
}



// ==== 1020:57e4  FUN_1020_57e4 ====

undefined2 __stdcall16far FUN_1020_57e4(void)

{
  FUN_1028_6e40();
  FUN_1000_3dd2(0xba,0x242,0x1020);
  return 0;
}



// ==== 1020:5822  FUN_1020_5822 ====

undefined2 __stdcall16far
FUN_1020_5822(undefined4 *param_1,int *param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,int param_6)

{
  undefined2 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar5 = 0x1028;
  FUN_1028_6e40();
  puVar3 = (undefined4 *)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_6 == 0x2b) {
    if (((int *)param_2 != (int *)0x0) || (param_2._2_2_ != 0)) {
      uVar5 = 0x1000;
      FUN_1000_3dd2(0xc4,0x242,0x1020);
    }
    puVar1 = (undefined2 *)((int)*param_1 + 0x6c);
    (*(code *)*puVar1)(uVar5,puVar3,uVar4,param_3,param_4);
  }
  else if (param_6 == 0x2c) {
    if (((int *)param_2 != (int *)0x0) || (param_2._2_2_ != 0)) {
      uVar5 = 0x1000;
      FUN_1000_3dd2(200,0x242,0x1020);
    }
    puVar1 = (undefined2 *)((int)*param_1 + 0x70);
    (*(code *)*puVar1)(uVar5,puVar3,uVar4,param_3,param_4);
  }
  else if (param_6 == 0x2d) {
    if (((int *)param_2 != (int *)0x0) || (param_2._2_2_ != 0)) {
      uVar5 = 0x1000;
      FUN_1000_3dd2(0xd0,0x242,0x1020);
    }
    puVar1 = (undefined2 *)((int)*param_1 + 0x78);
    (*(code *)*puVar1)(uVar5,puVar3,uVar4,param_3,param_4);
  }
  else {
    if (param_6 != 0x39) {
      return 0;
    }
    if (((int *)param_2 == (int *)0x0) && (param_2._2_2_ == 0)) {
      uVar5 = 0x1000;
      FUN_1000_3dd2(0xcc,0x242,0x1020);
    }
    puVar1 = (undefined2 *)((int)*param_1 + 0x74);
    iVar2 = (*(code *)*puVar1)(uVar5,puVar3,uVar4,param_3,param_4);
    *param_2 = iVar2;
    ((int *)param_2)[1] = iVar2 >> 0xf;
  }
  return 1;
}



// ==== 1020:5972  FUN_1020_5972 ====

void __cdecl16far FUN_1020_5972(void)

{
  FUN_1008_06f4(0x1ae6,0x364,0x1038);
  return;
}



// ==== 1020:598e  FUN_1020_598e ====

undefined4 __stdcall16far FUN_1020_598e(void)

{
  FUN_1028_6e40();
  return 0x10380364;
}



// ==== 1020:5a0a  FUN_1020_5a0a ====

void __stdcall16far FUN_1020_5a0a(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xaa84;
  puVar1[1] = 0x1028;
  FUN_1008_4704(puVar1,uVar2);
  FUN_1008_4144(puVar1,uVar2);
  return;
}



// ==== 1020:5a44  FUN_1020_5a44 ====

void __cdecl16far FUN_1020_5a44(void)

{
  FUN_1008_06f4(0x1aec,0x378,0x1038);
  return;
}



// ==== 1020:5a60  FUN_1020_5a60 ====

undefined4 __stdcall16far FUN_1020_5a60(void)

{
  FUN_1028_6e40();
  return 0x10380378;
}



// ==== 1020:5adc  FUN_1020_5adc ====

void __stdcall16far FUN_1020_5adc(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xaaf0;
  puVar1[1] = 0x1028;
  FUN_1008_4704(puVar1,uVar2);
  FUN_1008_4144(puVar1,uVar2);
  return;
}



// ==== 1020:5b16  FUN_1020_5b16 ====

undefined2 __stdcall16far FUN_1020_5b16(undefined4 *param_1,int *param_2)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 extraout_DX;
  int *piVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  undefined *puVar6;
  undefined2 *puVar7;
  int *piVar8;
  undefined *puVar9;
  
  FUN_1028_6e40();
  iVar2 = FUN_1008_3a20((undefined4 *)param_1,param_1._2_2_,param_2);
  if (iVar2 == 0) {
    uVar5 = 0;
  }
  else {
    puVar1 = (undefined2 *)((int)*param_1 + 0x4c);
    (*(code *)*puVar1)(0x1008,(undefined4 *)param_1,param_1._2_2_);
    piVar8 = (int *)CONCAT22(extraout_DX,param_2);
    puVar6 = (undefined *)SETWINDOWLONG(0x1008,0x3af2,0x1008,0xfffc);
    iVar2 = (int)((ulong)puVar6 >> 0x10);
    puVar9 = (undefined *)puVar6;
    if (puVar6 == &UNK_1008_3af2) {
      FUN_1000_3dd2(0x110,0x242,0x1020);
    }
    uVar5 = (undefined2)((ulong)piVar8 >> 0x10);
    piVar3 = (int *)piVar8;
    if ((*piVar8 == 0) && (piVar3[1] == 0)) {
      *piVar8 = (int)puVar9;
      piVar3[1] = iVar2;
    }
    else if (((undefined *)*piVar8 != puVar9) || (piVar3[1] != iVar2)) {
      FUN_1010_8ecc(0x192c,0x1000);
      puVar1 = (undefined2 *)*param_1;
      puVar4 = (undefined2 *)puVar1;
      puVar7 = (undefined2 *)
               (*(code *)*puVar4)((undefined2 *)&DAT_1038_1010,(undefined4 *)param_1,param_1._2_2_);
      uVar5 = GETDLGCTRLID((undefined2 *)&DAT_1038_1010,param_2,*puVar7,((undefined2 *)puVar7)[1],
                           puVar4,(int)((ulong)puVar1 >> 0x10));
      FUN_1010_8ecc(0x1974,0x1000,param_2,uVar5);
      FUN_1000_3dd2(0x11c,0x242,0x1020);
      SETWINDOWLONG(0x1000,puVar9,iVar2,0xfffc);
    }
    uVar5 = 1;
  }
  return uVar5;
}



// ==== 1020:5c46  FUN_1020_5c46 ====

undefined2 __stdcall16far
FUN_1020_5c46(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined2 param_4)

{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = 0x1028;
  FUN_1028_6e40();
  if (((int)param_3 == 0) && (param_3._2_2_ == 0)) {
    uVar2 = 0x1000;
    FUN_1000_3dd2(0x127,0x242,0x1020);
  }
  if (*(int *)((int)param_3 + 0x14) == 0) {
    uVar2 = 0x1000;
    FUN_1000_3dd2(0x128,0x242,0x1020);
  }
  iVar1 = GETDLGITEM(uVar2,param_4);
  if (iVar1 == 0) {
    uVar2 = 0;
  }
  else {
    uVar2 = FUN_1020_5b16(param_1,param_2,iVar1);
  }
  return uVar2;
}



// ==== 1020:5e6c  FUN_1020_5e6c ====

void __stdcall16far FUN_1020_5e6c(undefined4 *param_1,undefined2 *param_2)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 *puVar5;
  
  FUN_1028_6e40();
  puVar5 = (undefined2 *)&DAT_1038_1010;
  iVar2 = FUN_1010_7506(1,4,(undefined2 *)param_2,param_2._2_2_);
  if (iVar2 == 0) {
    puVar5 = (undefined2 *)0x1000;
    FUN_1000_3dd2(0x42,0x284,0x1020);
  }
  if (((undefined4 *)param_1 != (undefined4 *)0x0) || (param_1._2_2_ != 0)) {
    puVar5 = (undefined2 *)0x1018;
    iVar2 = FUN_1018_1ffa((undefined4 *)param_1,param_1._2_2_);
    if ((iVar2 < 7) && (iVar2 != 1)) {
      puVar1 = (undefined2 *)((int)*param_1 + 0x3c);
      (*(code *)*puVar1)(0x1018,(undefined4 *)param_1,param_1._2_2_,3);
      FUN_1028_21b8((undefined4 *)param_1,param_1._2_2_,(undefined2 *)param_2,param_2._2_2_);
      puVar1 = (undefined2 *)((int)*param_1 + 0x3c);
      (*(code *)*puVar1)(0x1028,(undefined4 *)param_1,param_1._2_2_,iVar2);
      return;
    }
  }
  if (((undefined4 *)param_1 == (undefined4 *)0x0) && (param_1._2_2_ == 0)) {
    param_1._2_2_ = DAT_1038_1bc8;
    iVar2 = DAT_1038_1bca;
  }
  else {
    FUN_1008_0388(0x53,0x284,0x1020,(undefined4 *)param_1,param_1._2_2_);
    if (*(int *)((undefined4 *)param_1 + 1) == 0) {
      FUN_1000_3dd2(0x54,0x284,0x1020);
    }
    FUN_1018_1d32((undefined4 *)param_1,param_1._2_2_,0x58);
    puVar5 = (undefined2 *)0x1018;
    iVar2 = FUN_1018_1d32((undefined4 *)param_1,param_1._2_2_,0x5a);
  }
  if ((param_1._2_2_ == 0) || (iVar2 == 0)) {
    param_1._2_2_ = 0x284;
    puVar5 = (undefined2 *)0x1000;
    FUN_1000_3dd2(0x5d,0x284,0x1020);
  }
  uVar4 = *param_2;
  uVar3 = MULDIV(puVar5,0x9ec,param_1._2_2_);
  *param_2 = uVar3;
  uVar4 = MULDIV(0x1080,0x9ec,uVar4);
  ((undefined2 *)param_2)[1] = uVar4;
  return;
}



// ==== 1020:603a  FUN_1020_603a ====

void __stdcall16far
FUN_1020_603a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  
  FUN_1028_6e40();
  iVar1 = FUN_1010_7506(1,4,param_3,param_4);
  if (iVar1 == 0) {
    FUN_1000_3dd2(0x6d,0x284,0x1020);
  }
  FUN_1020_5e6c(param_1,param_2,param_3,param_4);
  FUN_1028_2272(param_1,param_2,param_3,param_4);
  return;
}



// ==== 1020:609c  FUN_1020_609c ====

void __stdcall16far FUN_1020_609c(int *param_1)

{
  int iVar1;
  int *piVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  piVar2 = (int *)param_1;
  if (piVar2[2] < *param_1) {
    iVar1 = *param_1;
    *param_1 = piVar2[2];
    piVar2[2] = iVar1;
  }
  if (piVar2[3] < piVar2[1]) {
    iVar1 = piVar2[1];
    piVar2[1] = piVar2[3];
    piVar2[3] = iVar1;
  }
  return;
}



// ==== 1020:611a  FUN_1020_611a ====

undefined2 __cdecl16far FUN_1020_611a(void)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if ((DAT_1038_1c0c == 0) && (DAT_1038_1c0e == 0)) {
    uVar1 = 1;
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1020:614c  FUN_1020_614c ====

void __stdcall16far FUN_1020_614c(int param_1)

{
  int iVar1;
  undefined2 in_DX;
  
  FUN_1028_6e40();
  if ((param_1 != 0) && (DAT_1038_1c10 == 0)) {
    iVar1 = FUN_1018_0018();
    if ((*(int *)(iVar1 + 0x1e) != 0) || (*(int *)(iVar1 + 0x20) != 0)) {
      iVar1 = FUN_1018_0018();
      iVar1 = FUN_1018_427e(*(undefined2 *)(iVar1 + 0x1e),*(undefined2 *)(iVar1 + 0x20));
      if (iVar1 != 0) {
        DAT_1038_1c10 = param_1;
        return;
      }
    }
    FUN_1010_8ecc(0x3740,0x1000);
  }
  DAT_1038_1c10 = param_1;
  return;
}



// ==== 1020:61c4  FUN_1020_61c4 ====

undefined2 __cdecl16far FUN_1020_61c4(void)

{
  FUN_1028_6e40();
  return DAT_1038_1c10;
}



// ==== 1020:63e4  FUN_1020_63e4 ====

void __stdcall16far FUN_1020_63e4(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xae7a;
  puVar1[1] = 0x1028;
  FUN_1008_0388(0x67,0x6266,0x1020,puVar1,uVar2);
  FUN_1008_4704(puVar1,uVar2);
  if ((puVar1[0x16] != 0) || (puVar1[0x17] != 0)) {
    if (puVar1[0x15] == 0) {
      FUN_1000_3dd2(0x6c,0x6266,0x1020);
    }
    FUN_1028_7e20(puVar1[0x16],puVar1[0x17]);
  }
  FUN_1008_4144(puVar1,uVar2);
  return;
}



// ==== 1020:64dc  FUN_1020_64dc ====

undefined2 __stdcall16far FUN_1020_64dc(undefined4 param_1,undefined4 param_2)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 uVar3;
  long lVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x7d,0x6266,0x1020,(int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 0x14) == 0) {
    FUN_1000_3dd2(0x7f,0x6266,0x1020);
  }
  lVar4 = FUN_1008_5b72();
  if ((lVar4 != 0) && (*(int *)((int)lVar4 + 0x28) != 0)) {
    return 0;
  }
  uVar3 = 0x1018;
  puVar5 = (undefined4 *)FUN_1018_39e4();
  puVar6 = (undefined4 *)puVar5;
  if (puVar5 == (undefined4 *)0x0) {
    uVar3 = 0x1008;
    puVar5 = (undefined4 *)FUN_1008_5a58();
    puVar6 = (undefined4 *)puVar5;
    if (puVar5 == (undefined4 *)0x0) goto LAB_1020_65f7;
  }
  puVar1 = (undefined2 *)((int)*(undefined4 *)CONCAT22((int)param_2,puVar6) + 0x54);
  iVar2 = (*(code *)*puVar1)(uVar3,puVar6,(int)param_2,(int)param_2,param_2._2_2_);
  if (iVar2 != 0) {
    return 1;
  }
  puVar5 = (undefined4 *)FUN_1008_5a58();
  if ((puVar5 != (undefined4 *)0x0) &&
     (puVar1 = (undefined2 *)
               ((int)*(undefined4 *)CONCAT22((int)param_2,(undefined4 *)puVar5) + 0x54),
     iVar2 = (*(code *)*puVar1)(0x1008,(undefined4 *)puVar5,(int)param_2,(int)param_2,param_2._2_2_)
     , iVar2 != 0)) {
    return 1;
  }
LAB_1020_65f7:
  if ((*(uint *)((int)param_2 + 2) < 0x100) || (0x108 < *(uint *)((int)param_2 + 2))) {
    uVar3 = 0;
  }
  else {
    uVar3 = ISDIALOGMESSAGE(0x1008,(int)param_2,param_2._2_2_);
  }
  return uVar3;
}



// ==== 1020:6634  FUN_1020_6634 ====

void __stdcall16far
FUN_1020_6634(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,int param_6)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x9c,0x6266,0x1020,param_1,param_2);
  if (((((param_6 == 0x2b) || (param_6 == 0x2c)) || (param_6 == 0x2d)) ||
      ((param_6 == 0x2e || (param_6 == 0x2f)))) ||
     ((param_6 == 0x39 || ((param_6 == 0x111 || (param_6 == 0x360)))))) {
    uVar1 = FUN_1018_39e4(param_1,param_2);
    FUN_1018_3a5e(uVar1,param_3,param_4,param_5,param_6);
  }
  else {
    FUN_1008_502e(param_1,param_2,param_3,param_4,param_5,param_6);
  }
  return;
}



// ==== 1020:66e2  FUN_1020_66e2 ====

undefined4 __stdcall16far FUN_1020_66e2(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xb0,0x6266,0x1020,(int)param_1,param_1._2_2_);
  iVar1 = GETDLGCTRLID(0x1008,*(undefined2 *)((int)param_1 + 0x14));
  if (iVar1 == 0) {
    iVar1 = 0;
    uVar2 = 0;
  }
  else {
    uVar2 = 5;
  }
  return CONCAT22(uVar2,iVar1);
}



// ==== 1020:673c  FUN_1020_673c ====

void __stdcall16far FUN_1020_673c(undefined4 *param_1)

{
  undefined2 *puVar1;
  undefined1 local_30 [26];
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined1 *puStack_12;
  
  FUN_1028_6e40();
  puStack_12 = (undefined1 *)0x675b;
  FUN_1028_27a4();
  puVar1 = (undefined2 *)((int)*param_1 + 0x78);
  puStack_12 = (undefined1 *)0x676e;
  (*(code *)*puVar1)();
  puStack_12 = local_30;
  uStack_14 = 0x1028;
  uStack_16 = 0x677a;
  FUN_1028_2828();
  return;
}



// ==== 1020:67fe  FUN_1020_67fe ====

/* WARNING: Removing unreachable block (ram,0x10206822) */

undefined4 __stdcall16far
FUN_1020_67fe(undefined4 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 *puVar1;
  int iVar2;
  uint extraout_DX;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined4 *puVar5;
  long lVar6;
  undefined2 uVar7;
  
  FUN_1028_6e40();
  FUN_1018_399c((undefined4 *)param_1,param_1._2_2_);
  if ((extraout_DX & 0x1000) == 0) {
    return 0;
  }
  uVar4 = 0x1018;
  puVar5 = (undefined4 *)FUN_1018_39e4((undefined4 *)param_1,param_1._2_2_);
  uVar3 = (undefined2)((ulong)puVar5 >> 0x10);
  if (puVar5 != (undefined4 *)0x0) {
    puVar1 = (undefined2 *)((int)*puVar5 + 0x68);
    uVar7 = uVar3;
    iVar2 = (*(code *)*puVar1)(0x1018,(undefined4 *)puVar5);
    lVar6 = CONCAT22(uVar3,uVar7);
    if (iVar2 != 0) goto LAB_1020_6875;
  }
  uVar4 = 0x1008;
  lVar6 = FUN_1008_5a58((undefined4 *)param_1,param_1._2_2_);
LAB_1020_6875:
  if (lVar6 != 0) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x7c);
    (*(code *)*puVar1)(uVar4,(undefined4 *)param_1,param_1._2_2_,param_4,(int)((ulong)lVar6 >> 0x10)
                      );
  }
  return 0;
}



// ==== 1020:68ac  FUN_1020_68ac ====

void __stdcall16far FUN_1020_68ac(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1020_67fe(param_1,param_2,0,0,1);
  return;
}



// ==== 1020:6c46  FUN_1020_6c46 ====

/* WARNING: Removing unreachable block (ram,0x10206c72) */

void __stdcall16far FUN_1020_6c46(undefined4 param_1)

{
  uint extraout_DX;
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  *(uint *)(iVar1 + 0x30) = *(uint *)(iVar1 + 0x30) & 0xfffc;
  FUN_1018_399c(iVar1,uVar2);
  if ((extraout_DX & 0x1000) == 0) {
    *(uint *)(iVar1 + 0x30) = *(uint *)(iVar1 + 0x30) | 2;
  }
  return;
}



// ==== 1020:6c8e  FUN_1020_6c8e ====

/* WARNING: Removing unreachable block (ram,0x10206cdc) */

undefined2 __stdcall16far FUN_1020_6c8e(undefined4 param_1)

{
  uint extraout_DX;
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(uint *)(iVar1 + 0x30) & 1) == 0) {
    if (((*(uint *)(iVar1 + 0x30) & 2) == 0) &&
       (FUN_1018_399c(iVar1,uVar2), (extraout_DX & 0x1000) == 0)) {
      uVar2 = 0;
    }
    else {
      uVar2 = 1;
    }
  }
  else {
    uVar2 = 0;
  }
  return uVar2;
}



// ==== 1020:6eca  FUN_1020_6eca ====

void __stdcall16far FUN_1020_6eca(undefined4 param_1,int *param_2)

{
  uint uVar1;
  int *piVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x186,0x6266,0x1020,(int)param_1,param_1._2_2_);
  uVar1 = FUN_1018_399c((int)param_1,param_1._2_2_);
  if ((uVar1 & 0x100) != 0) {
    *param_2 = *param_2 + 1;
  }
  piVar2 = (int *)param_2;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  if ((uVar1 & 0x200) != 0) {
    piVar2[1] = piVar2[1] + 1;
  }
  if ((uVar1 & 0x400) != 0) {
    piVar2[2] = piVar2[2] + -1;
  }
  if ((uVar1 & 0x800) != 0) {
    piVar2[3] = piVar2[3] + -1;
  }
  *param_2 = *param_2 + *(int *)((int)param_1 + 0x1e);
  piVar2[1] = piVar2[1] + *(int *)((int)param_1 + 0x20);
  piVar2[3] = piVar2[3] - *(int *)((int)param_1 + 0x22);
  return;
}



// ==== 1020:6fbe  FUN_1020_6fbe ====

undefined2 __stdcall16far FUN_1020_6fbe(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  FUN_1008_434c((int)param_1,param_1._2_2_);
  if (((*(int *)((int)param_1 + 0x2a) == 0) || (*(int *)((int)param_1 + 0x2c) != 0)) ||
     (*(int *)((int)param_1 + 0x2e) != 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_1000_3dd2(0x19e,0x6266,0x1020);
  }
  return uVar1;
}



// ==== 1020:711c  FUN_1020_711c ====

void __cdecl16far FUN_1020_711c(void)

{
  FUN_1008_06f4(0x1aa6,0x2ac,0x1038);
  return;
}



// ==== 1020:7138  FUN_1020_7138 ====

undefined4 __stdcall16far FUN_1020_7138(void)

{
  FUN_1028_6e40();
  return 0x103802ac;
}



// ==== 1020:7216  FUN_1020_7216 ====

int * __stdcall16far FUN_1020_7216(undefined2 *param_1,int *param_2,int param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 *puVar3;
  int local_16;
  int local_14;
  int local_12;
  undefined2 uStack_10;
  undefined2 *local_e;
  undefined2 *puStack_c;
  undefined2 **local_a;
  
  FUN_1028_6e40();
  local_a = (undefined2 **)(undefined2 *)param_1;
  puStack_c = (undefined2 *)0x1020;
  local_e = (undefined2 *)0x6266;
  FUN_1008_0388();
  local_a = (undefined2 **)(int *)param_2;
  puStack_c = (undefined2 *)0x8;
  local_e = (undefined2 *)0x1;
  puVar3 = (undefined2 *)&DAT_1038_1010;
  iVar1 = FUN_1010_7506();
  if (iVar1 == 0) {
    local_a = (undefined2 **)0x6266;
    puStack_c = (undefined2 *)0x250;
    local_e = (undefined2 *)&DAT_1038_1010;
    puVar3 = (undefined2 *)0x1000;
    FUN_1000_3dd2();
  }
  if ((param_3 < 0) || ((int)((undefined2 *)param_1)[0x15] <= param_3)) {
    local_a = (undefined2 **)0x6266;
    puStack_c = (undefined2 *)0x253;
    local_e = puVar3;
    FUN_1000_3dd2();
    puVar3 = (undefined2 *)0x1000;
  }
  local_a = &local_e;
  local_e = (undefined2 *)0x729a;
  puStack_c = puVar3;
  FUN_1018_06ec();
  local_a = &local_e;
  puStack_c = (undefined2 *)0x1018;
  local_e = (undefined2 *)0x72a6;
  local_a = (undefined2 **)FUN_1018_08b8();
  puStack_c = (undefined2 *)param_1._2_2_;
  local_e = (undefined2 *)param_1;
  FUN_1018_3e44();
  local_a = &local_e;
  puStack_c = (undefined2 *)param_1._2_2_;
  local_e = (undefined2 *)param_1;
  FUN_1020_6eca();
  local_a = &local_e;
  puStack_c = (undefined2 *)0x1020;
  puVar3 = (undefined2 *)0x1018;
  local_e = (undefined2 *)0x72d1;
  iVar1 = FUN_1018_07ec();
  local_14 = (iVar1 - ((undefined2 *)param_1)[0x1a]) + ((undefined2 *)param_1)[0x12];
  local_12 = ((undefined2 *)param_1)[0x16];
  for (iVar1 = 0; iVar1 < (int)((undefined2 *)param_1)[0x15]; iVar1 = iVar1 + 1) {
    local_14 = local_14 - (*(int *)(local_12 + 4) + 4 + ((undefined2 *)param_1)[0x12]);
    local_12 = local_12 + 10;
  }
  local_12 = ((undefined2 *)param_1)[0x16];
  uStack_10 = ((undefined2 *)param_1)[0x17];
  for (iVar1 = 0; iVar1 < (int)((undefined2 *)param_1)[0x15]; iVar1 = iVar1 + 1) {
    if (*(int *)(local_12 + 4) < 0) {
      local_a = (undefined2 **)0x6266;
      puStack_c = (undefined2 *)0x263;
      uStack_10 = 0x7390;
      local_e = puVar3;
      FUN_1000_3dd2();
      puVar3 = (undefined2 *)0x1000;
    }
    local_16 = *(int *)(local_12 + 4);
    if (((*(uint *)(local_12 + 2) & 0x800) != 0) && (0 < local_14)) {
      local_16 = local_16 + local_14;
      local_14 = 0;
    }
    if (iVar1 == param_3) break;
    local_e = (undefined2 *)((int)local_e + ((undefined2 *)param_1)[0x12] + local_16 + 4);
    local_12 = local_12 + 10;
  }
  if (iVar1 != param_3) {
    local_a = (undefined2 **)0x6266;
    puStack_c = (undefined2 *)0x26f;
    local_e = puVar3;
    FUN_1000_3dd2();
  }
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = (int)local_e;
  ((int *)param_2)[1] = (int)puStack_c;
  ((int *)param_2)[2] = 0x1038;
  ((int *)param_2)[3] = (int)&local_e;
  return param_2;
}



// ==== 1020:742a  FUN_1020_742a ====

void __stdcall16far FUN_1020_742a(undefined2 param_1,undefined2 param_2,int param_3)

{
  undefined2 uVar1;
  undefined4 uVar2;
  undefined2 local_10;
  undefined2 uStack_e;
  undefined2 *puStack_c;
  
  FUN_1028_6e40();
  puStack_c = (undefined2 *)param_1;
  uStack_e = 0x1028;
  local_10 = 0x7445;
  uVar2 = FUN_1020_83c8();
  uVar1 = (undefined2)((ulong)uVar2 >> 0x10);
  if (*(int *)((int)uVar2 + 2) != param_3) {
    *(int *)((int)uVar2 + 2) = param_3;
    puStack_c = (undefined2 *)0x1020;
    uStack_e = 0x7470;
    FUN_1018_06ec();
    puStack_c = &local_10;
    uStack_e = param_2;
    local_10 = param_1;
    FUN_1020_7216();
    puStack_c = (undefined2 *)0x1020;
    uStack_e = 0x7491;
    FUN_1018_08d4();
    puStack_c = (undefined2 *)0x1;
    uStack_e = param_2;
    local_10 = param_1;
    FUN_1018_41a4();
  }
  return;
}



// ==== 1020:750e  FUN_1020_750e ====

void __stdcall16far
FUN_1020_750e(undefined2 param_1,undefined2 param_2,int param_3,undefined2 param_4,
             undefined2 param_5,int param_6)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x292,0x6266,0x1020,param_1,param_2);
  puVar2 = (undefined2 *)FUN_1020_83c8(param_1,param_2,param_6);
  uVar1 = (undefined2)((ulong)puVar2 >> 0x10);
  *puVar2 = param_5;
  FUN_1020_742a(param_1,param_2,param_4,param_6);
  if (param_3 != *(int *)(param_6 + 4)) {
    *(int *)(param_6 + 4) = param_3;
    FUN_1018_417a(param_1,param_2,1);
  }
  return;
}



// ==== 1020:758c  FUN_1020_758c ====

void __stdcall16far
FUN_1020_758c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  undefined2 uVar1;
  undefined4 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x2a1,0x6266,0x1020,param_1,param_2);
  uVar2 = FUN_1020_83c8(param_1,param_2,param_5);
  uVar1 = (undefined2)((ulong)uVar2 >> 0x10);
  FUN_1008_2f16(param_3,param_4,*(undefined2 *)((int)uVar2 + 6),*(undefined2 *)((int)uVar2 + 8));
  return;
}



// ==== 1020:75e0  FUN_1020_75e0 ====

undefined2 __stdcall16far
FUN_1020_75e0(undefined2 param_1,undefined2 param_2,int param_3,char *param_4)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  long lVar4;
  undefined4 uVar5;
  undefined2 local_12;
  undefined2 *puStack_10;
  undefined2 uStack_8;
  undefined2 uVar6;
  
  FUN_1028_6e40();
  puStack_10 = (undefined2 *)0x2a9;
  local_12 = 0x1028;
  FUN_1008_0388();
  puStack_10 = (undefined2 *)0x760f;
  lVar4 = FUN_1020_83c8();
  uVar3 = (undefined2)((ulong)lVar4 >> 0x10);
  iVar1 = (int)lVar4;
  if (lVar4 == 0) {
    uVar6 = 0;
  }
  else {
    if ((*(int *)(iVar1 + 6) != 0) || (*(int *)(iVar1 + 8) != 0)) {
      if (((char *)param_4 != (char *)0x0) || (param_4._2_2_ != 0)) {
        lVar4 = CONCAT22(*(undefined2 *)(iVar1 + 8),*(undefined2 *)(iVar1 + 6));
        puStack_10 = (undefined2 *)0x1020;
        local_12 = 0x766c;
        uVar5 = LSTRCMP();
        uVar3 = (undefined2)((ulong)uVar5 >> 0x10);
        if ((int)uVar5 == 0) {
          return 1;
        }
      }
      uStack_8 = (undefined2)((ulong)lVar4 >> 0x10);
      lVar4 = CONCAT22(uStack_8,*(undefined2 *)((int)lVar4 + 8));
      puStack_10 = (undefined2 *)0x768a;
      FUN_1028_7e20();
    }
    uStack_8 = (undefined2)((ulong)lVar4 >> 0x10);
    uVar6 = 1;
    if ((((char *)param_4 == (char *)0x0) && (param_4._2_2_ == 0)) || (*param_4 == '\0')) {
      *(undefined2 *)((int)lVar4 + 6) = 0;
      *(undefined2 *)((int)lVar4 + 8) = 0;
    }
    else {
      puStack_10 = (undefined2 *)0x76d0;
      uVar2 = FUN_1028_9ae0();
      *(undefined2 *)(param_4._2_2_ + 6) = uVar2;
      *(undefined2 *)(param_4._2_2_ + 8) = uVar3;
      if ((*(int *)(param_4._2_2_ + 6) == 0) && (*(int *)(param_4._2_2_ + 8) == 0)) {
        uVar6 = 0;
      }
    }
    if (param_3 != 0) {
      puStack_10 = (undefined2 *)0x770f;
      FUN_1018_06ec();
      puStack_10 = (undefined2 *)param_2;
      local_12 = param_1;
      FUN_1020_7216();
      puStack_10 = &local_12;
      local_12 = 0x1020;
      FUN_1018_0a2c();
      puStack_10 = (undefined2 *)0x7740;
      FUN_1018_08d4();
      puStack_10 = (undefined2 *)param_2;
      local_12 = param_1;
      FUN_1018_41a4();
    }
  }
  return uVar6;
}



// ==== 1020:7d34  FUN_1020_7d34 ====

void __stdcall16far
FUN_1020_7d34(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  FUN_1020_75e0(param_1,param_2,1,param_3,param_4,0);
  return;
}



// ==== 1020:7d74  FUN_1020_7d74 ====

undefined4 __stdcall16far
FUN_1020_7d74(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             int param_5)

{
  undefined2 *puVar1;
  int iVar2;
  int iVar3;
  long lVar4;
  int local_10;
  int iVar5;
  undefined2 uVar6;
  
  FUN_1028_6e40();
  if (param_5 == 0) {
    iVar2 = 0;
    iVar3 = 0;
  }
  else {
    lVar4 = FUN_1020_83c8(param_1,param_2,0);
    uVar6 = (undefined2)((ulong)lVar4 >> 0x10);
    iVar2 = (int)lVar4;
    if ((lVar4 == 0) || ((*(int *)(iVar2 + 6) == 0 && (*(int *)(iVar2 + 8) == 0)))) {
      local_10 = 0;
    }
    else {
      puVar1 = (undefined2 *)(iVar2 + 6);
      uVar6 = *(undefined2 *)(iVar2 + 8);
      local_10 = LSTRLEN(0x1020,*puVar1);
    }
    if (param_5 < local_10) {
      local_10 = param_5 + -1;
    }
    iVar2 = *(int *)(local_10 + 8);
    iVar3 = *(int *)(local_10 + 6);
    iVar5 = iVar2;
    FUN_1028_a164(iVar3);
    *(undefined1 *)(iVar3 + iVar2) = 0;
    iVar2 = iVar2 + 1;
    iVar3 = iVar2 >> 0xf;
  }
  return CONCAT22(iVar3,iVar2);
}



// ==== 1020:7e4c  FUN_1020_7e4c ====

void __stdcall16far FUN_1020_7e4c(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  undefined2 uVar2;
  long lVar3;
  
  FUN_1028_6e40();
  lVar3 = FUN_1020_83c8(param_1,param_2,0);
  uVar2 = (undefined2)((ulong)lVar3 >> 0x10);
  iVar1 = (int)lVar3;
  if ((lVar3 != 0) && ((*(int *)(iVar1 + 6) != 0 || (*(int *)(iVar1 + 8) != 0)))) {
    LSTRLEN(0x1020,*(undefined2 *)(iVar1 + 6));
  }
  return;
}



// ==== 1020:7eb6  FUN_1020_7eb6 ====

void __stdcall16far FUN_1020_7eb6(undefined4 param_1,int param_2)

{
  undefined2 uVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  
  FUN_1028_6e40();
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  *(undefined2 *)(iVar4 + 0x14) = 1;
  if ((*(int *)(iVar4 + 0x10) == 0) && (*(int *)(iVar4 + 0x12) == 0)) {
    FUN_1000_3dd2(0x3a0,0x6266,0x1020);
  }
  iVar2 = FUN_1008_0282(0x2ac,0x1038,0x2ac,0x1038);
  if (iVar2 == 0) {
    FUN_1000_3dd2(0x3a1,0x6266,0x1020);
  }
  if (*(uint *)(iVar4 + 0x18) <= *(uint *)(iVar4 + 6)) {
    FUN_1000_3dd2(0x3a2,0x6266,0x1020);
  }
  uVar1 = *(undefined2 *)(iVar4 + 6);
  uVar3 = FUN_1020_844e(uVar1,uVar1,uVar1);
  uVar3 = uVar3 & 0xfbff;
  if (param_2 == 0) {
    uVar3 = uVar3 | 0x400;
  }
  FUN_1020_742a(uVar3,*(undefined2 *)(iVar4 + 6),uVar3,*(undefined2 *)(iVar4 + 6));
  return;
}



// ==== 1020:7f9e  FUN_1020_7f9e ====

void __stdcall16far FUN_1020_7f9e(undefined4 param_1,int param_2)

{
  undefined2 uVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  
  FUN_1028_6e40();
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  if ((*(int *)(iVar4 + 0x10) == 0) && (*(int *)(iVar4 + 0x12) == 0)) {
    FUN_1000_3dd2(0x3ad,0x6266,0x1020);
  }
  iVar2 = FUN_1008_0282(0x2ac,0x1038,0x2ac,0x1038);
  if (iVar2 == 0) {
    FUN_1000_3dd2(0x3ae,0x6266,0x1020);
  }
  if (*(uint *)(iVar4 + 0x18) <= *(uint *)(iVar4 + 6)) {
    FUN_1000_3dd2(0x3af,0x6266,0x1020);
  }
  uVar1 = *(undefined2 *)(iVar4 + 6);
  uVar3 = FUN_1020_844e(uVar1,uVar1,uVar1);
  uVar3 = uVar3 & 0xfdff;
  if (param_2 != 0) {
    uVar3 = uVar3 | 0x200;
  }
  FUN_1020_742a(uVar3,*(undefined2 *)(iVar4 + 6),uVar3,*(undefined2 *)(iVar4 + 6));
  return;
}



// ==== 1020:81ce  FUN_1020_81ce ====

void __stdcall16far FUN_1020_81ce(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1020_6fbe(param_1,param_2);
  return;
}



// ==== 1020:8392  FUN_1020_8392 ====

undefined2 * __stdcall16far FUN_1020_8392(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1008_9678((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xae6a;
  ((undefined2 *)param_1)[1] = 0x1028;
  return param_1;
}



// ==== 1020:83c8  FUN_1020_83c8 ====

undefined4 __stdcall16far FUN_1020_83c8(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_2 < 0) || (*(int *)(iVar1 + 0x2a) <= param_2)) {
    FUN_1000_3dd2(0x1be,0x6266,0x1020);
  }
  if ((*(int *)(iVar1 + 0x2c) == 0) && (*(int *)(iVar1 + 0x2e) == 0)) {
    FUN_1000_3dd2(0x1bf,0x6266,0x1020);
  }
  return CONCAT22(*(undefined2 *)(iVar1 + 0x2e),*(int *)(iVar1 + 0x2c) + param_2 * 10);
}



// ==== 1020:844e  FUN_1020_844e ====

undefined2 __stdcall16far FUN_1020_844e(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1020_83c8(param_1,param_2,param_3);
  return *(undefined2 *)((int)uVar1 + 2);
}



// ==== 1020:847a  FUN_1020_847a ====

undefined4 __stdcall16far FUN_1020_847a(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1020_63e4(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1020:8502  FUN_1020_8502 ====

void FUN_1020_8502(int param_1,undefined2 param_2,int param_3,int param_4,int param_5,int param_6,
                  undefined2 param_7)

{
  undefined2 unaff_SS;
  int local_c;
  int iStack_a;
  undefined2 uStack_8;
  
  FUN_1028_6e40();
  uStack_8 = param_7;
  iStack_a = param_2;
  local_c = param_1;
  SETBKCOLOR(0x1028);
  iStack_a = param_6;
  local_c = param_5;
  FUN_1018_0708(&local_c,unaff_SS,param_5 + param_3,param_6 + param_4);
  iStack_a = param_7;
  local_c = 0;
  EXTTEXTOUT(0x1018,0,0,0,0,0,&local_c,unaff_SS,2,0);
  return;
}



// ==== 1020:8566  FUN_1020_8566 ====

undefined2 __cdecl16far FUN_1020_8566(void)

{
  undefined2 uVar1;
  undefined2 uVar2;
  uint local_96;
  undefined2 local_90;
  undefined2 local_8c [16];
  undefined2 local_6c;
  undefined2 local_6a;
  undefined2 local_68;
  undefined2 local_66;
  undefined2 local_64;
  undefined2 local_62;
  undefined2 local_60;
  undefined2 local_5e;
  undefined2 local_5c;
  undefined2 local_5a;
  undefined1 local_44;
  undefined1 local_43;
  undefined1 local_42;
  undefined1 local_40;
  undefined1 local_3f;
  undefined1 local_3e;
  undefined2 uStack_28;
  undefined2 uStack_26;
  undefined2 uStack_24;
  undefined2 *puStack_22;
  
  FUN_1028_6e40();
  FUN_1028_9c4e();
  local_6c = 0x28;
  local_6a = 0;
  local_68 = 8;
  local_66 = 0;
  local_64 = 8;
  local_62 = 0;
  local_60 = 1;
  local_5e = 1;
  local_5c = 0;
  local_5a = 0;
  uVar1 = GETSYSCOLOR();
  local_44 = FUN_1028_a0fc();
  local_43 = (undefined1)((uint)uVar1 >> 8);
  local_42 = (undefined1)uVar1;
  if (DAT_1038_1bfa == 0) {
    local_90 = 0xffff;
  }
  else {
    local_90 = GETSYSCOLOR();
  }
  local_40 = FUN_1028_a0fc();
  local_3f = (undefined1)((uint)local_90 >> 8);
  local_3e = (undefined1)local_90;
  for (local_96 = 0; (int)local_96 < 8; local_96 = local_96 + 1) {
    if ((local_96 & 1) == 0) {
      uVar1 = 0xaaaa;
      uVar2 = 0x5555;
    }
    else {
      uVar1 = 0x5555;
      uVar2 = 0xaaaa;
    }
    local_8c[local_96 * 2] = uVar1;
    local_8c[local_96 * 2 + 1] = uVar2;
  }
  GETDC();
  puStack_22 = &local_6c;
  uStack_24 = 0;
  uStack_26 = 0x1080;
  uStack_28 = 0x86c0;
  uVar1 = CREATEDIBITMAP();
  RELEASEDC();
  return uVar1;
}



// ==== 1020:86da  FUN_1020_86da ====

void __stdcall16far
FUN_1020_86da(undefined4 param_1,int param_2,int param_3,undefined2 param_4,undefined2 param_5,
             int param_6)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  PATBLT(0x1028,0x62,0xff,*(int *)(iVar1 + 0x34) + -2,*(int *)(iVar1 + 0x32) + -2,0,0);
  SETBKCOLOR(0x1080,DAT_1038_1bd8,DAT_1038_1bda);
  BITBLT(0x1080,0x20,0xcc,0,param_6 * *(int *)(iVar1 + 0x36),DAT_1038_02c6,
         *(undefined2 *)(iVar1 + 0x38),*(undefined2 *)(iVar1 + 0x36),param_5,param_4);
  if (param_3 != 0) {
    SETBKCOLOR(0x1080,DAT_1038_1be0,DAT_1038_1be2);
    BITBLT(0x1080,0x86,0xee,0,param_6 * *(int *)(iVar1 + 0x36),DAT_1038_02c6,
           *(undefined2 *)(iVar1 + 0x38),*(undefined2 *)(iVar1 + 0x36),param_5,param_4);
    if (param_2 != 0) {
      BITBLT(0x1080,0xc6,0x88,0,0,DAT_1038_02c8,*(int *)(iVar1 + 0x34) + -3,
             *(int *)(iVar1 + 0x32) + -3,1,1);
    }
  }
  return;
}



// ==== 1020:87e4  FUN_1020_87e4 ====

undefined2 __stdcall16far
FUN_1020_87e4(undefined4 param_1,uint param_2,undefined2 ******param_3,int param_4,
             undefined2 ******param_5,undefined2 ******param_6)

{
  undefined2 ******ppppppuVar1;
  int iVar2;
  undefined2 ******ppppppuVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 ******ppppppuVar8;
  undefined2 *******local_a;
  undefined2 ******ppppppuVar9;
  
  FUN_1028_6e40();
  if (param_6 == (undefined2 ******)0x0) {
    local_a = (undefined2 *******)0x630a;
    FUN_1000_3dd2(0xa2);
  }
  ppppppuVar3 = (undefined2 ******)((int)param_5 + 1);
  ppppppuVar8 = (undefined2 ******)(param_4 + 1);
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  iVar4 = *(int *)(iVar5 + 0x34);
  ppppppuVar1 = (undefined2 ******)(iVar4 + -2);
  local_a = (undefined2 *******)ppppppuVar3;
  FUN_1020_8502(DAT_1038_1be8,DAT_1038_1bea,1,param_4,param_4);
  local_a = (undefined2 *******)ppppppuVar3;
  FUN_1020_8502(DAT_1038_1be8,DAT_1038_1bea,1,(int)ppppppuVar8 + (int)ppppppuVar1,
                (int)ppppppuVar8 + (int)ppppppuVar1);
  local_a = (undefined2 *******)param_5;
  ppppppuVar9 = ppppppuVar8;
  FUN_1020_8502(DAT_1038_1be8,DAT_1038_1bea,ppppppuVar1,1,ppppppuVar8);
  local_a = (undefined2 *******)((int)ppppppuVar3 + (int)ppppppuVar9);
  FUN_1020_8502(DAT_1038_1be8,DAT_1038_1bea,ppppppuVar1,1,ppppppuVar8);
  local_a = (undefined2 *******)ppppppuVar3;
  FUN_1020_8502(DAT_1038_1bd8,DAT_1038_1bda,ppppppuVar1,ppppppuVar8,ppppppuVar8);
  local_a = &local_a;
  uVar7 = 0x1018;
  FUN_1018_03e4();
  if ((param_2 & 0x900) == 0) {
    local_a = (undefined2 *******)ppppppuVar3;
    FUN_1020_8502(DAT_1038_1be0,DAT_1038_1be2,iVar4 + -3,1,ppppppuVar8);
    ppppppuVar9 = ppppppuVar8;
    local_a = (undefined2 *******)ppppppuVar3;
    FUN_1020_8502(DAT_1038_1be0,DAT_1038_1be2,1,param_4,ppppppuVar8);
    local_a = (undefined2 *******)((int)ppppppuVar3 + (int)ppppppuVar9 + -1);
    FUN_1020_8502(DAT_1038_1bdc,DAT_1038_1bde,ppppppuVar1,1,ppppppuVar8);
    iVar2 = (int)ppppppuVar8 + (int)ppppppuVar1 + -1;
    local_a = (undefined2 *******)ppppppuVar3;
    FUN_1020_8502(DAT_1038_1bdc,DAT_1038_1bde,1,iVar2,iVar2);
    local_a = (undefined2 *******)((int)ppppppuVar3 + iVar2 + -2);
    FUN_1020_8502(DAT_1038_1bdc,DAT_1038_1bde,iVar4 + -4,1,param_4 + 2);
    local_a = (undefined2 *******)(param_5 + 1);
    FUN_1020_8502(DAT_1038_1bdc,DAT_1038_1bde,1,(int)ppppppuVar8 + (int)ppppppuVar1 + -4,
                  (int)ppppppuVar8 + (int)ppppppuVar1 + -2);
    ppppppuVar9 = param_6;
  }
  else {
    local_a = (undefined2 *******)ppppppuVar3;
    FUN_1020_8502(DAT_1038_1bdc,DAT_1038_1bde,ppppppuVar1,1,ppppppuVar8);
    local_a = (undefined2 *******)ppppppuVar3;
    FUN_1020_8502(DAT_1038_1bdc,DAT_1038_1bde,1,ppppppuVar8,ppppppuVar8);
    local_a = (undefined2 *******)((int)local_a + 1);
    ppppppuVar9 = (undefined2 ******)((int)param_6 + 1);
  }
  if (((param_2 & 0x800) != 0) || ((param_2 & 0x400) == 0)) {
    local_a = (undefined2 *******)((int)ppppppuVar3 + (int)local_a);
    uVar7 = 0x1080;
    BITBLT(0x1018,0x20,0xcc,0,(int)param_3 * *(int *)(iVar5 + 0x36),DAT_1038_02c6,
           *(undefined2 *)(iVar5 + 0x38),*(undefined2 *)(iVar5 + 0x36),
           (int)ppppppuVar8 + (int)param_6);
    ppppppuVar9 = param_6;
    if ((param_2 & 0x800) != 0) {
      return 1;
    }
  }
  if ((param_2 & 0x600) != 0) {
    local_a = (undefined2 *******)param_3;
    FUN_1020_86da(iVar5,uVar6,0,1,param_3,ppppppuVar9);
    local_a = (undefined2 *******)param_6;
    SETTEXTCOLOR(0x1020,0,0);
    SETBKCOLOR(0x1080,0xffff,0xff);
    if (((param_2 & 0x400) != 0) && (iVar4 = SELECTOBJECT(0x1080,DAT_1038_1bd2), iVar4 != 0)) {
      BITBLT(0x1080,0x74a,0xb8,0,0,DAT_1038_02c8,*(int *)(iVar5 + 0x34) + -2,
             *(int *)(iVar5 + 0x32) + -2,param_4 + 2,param_5 + 1);
      SELECTOBJECT(0x1080,iVar4);
    }
    ppppppuVar1 = DAT_1038_1bd6;
    ppppppuVar9 = (undefined2 ******)0x1080;
    uVar7 = 0x1080;
    local_a = (undefined2 *******)0x8b23;
    iVar4 = SELECTOBJECT();
    if (iVar4 != 0) {
      ppppppuVar3 = (undefined2 ******)(*(int *)(iVar5 + 0x34) + -2);
      local_a = (undefined2 *******)ppppppuVar8;
      BITBLT(0x1080,0x74a,0xb8,0,0,DAT_1038_02c8,ppppppuVar3,*(int *)(iVar5 + 0x32) + -2);
      uVar7 = 0x1080;
      local_a = (undefined2 *******)ppppppuVar3;
      SELECTOBJECT(0x1080);
      ppppppuVar9 = param_6;
      ppppppuVar1 = param_6;
    }
  }
  if ((param_2 & 0x300) != 0) {
    local_a = (undefined2 *******)param_6;
    iVar4 = SELECTOBJECT(uVar7,DAT_1038_02ca);
    if (iVar4 != 0) {
      local_a = (undefined2 *******)((int)local_a + -1);
      FUN_1020_86da(iVar5,uVar6,param_2 & 0x400,~(param_2 & 0x200),local_a,(int)ppppppuVar9 + -1,
                    param_3);
      ppppppuVar8 = param_6;
      SETTEXTCOLOR(0x1020,0,0);
      ppppppuVar3 = param_6;
      SETBKCOLOR(0x1080,0xffff,0xff);
      BITBLT(0x1080,0x746,0xe2,0,0,DAT_1038_02c8,(int)ppppppuVar1 - (int)param_6,
             (int)ppppppuVar8 - (int)param_6,param_4 + 2,param_5 + 1);
      SELECTOBJECT(0x1080,ppppppuVar3);
    }
  }
  return 1;
}



// ==== 1020:8c3a  FUN_1020_8c3a ====

undefined2 __stdcall16far FUN_1020_8c3a(undefined4 param_1,int *param_2)

{
  int iVar1;
  int iVar2;
  int *piVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar5 = 0x1028;
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(int *)(iVar2 + 0x3a) == 0) {
    uVar5 = 0x1000;
    FUN_1000_3dd2(0x117,0x630a,0x1020);
  }
  if ((*(int *)(iVar2 + 0x32) < 3) || (*(int *)(iVar2 + 0x34) < 3)) {
    uVar5 = 0x1000;
    FUN_1000_3dd2(0x118,0x630a,0x1020);
  }
  uVar6 = DAT_1038_02c6;
  iVar1 = SELECTOBJECT(uVar5,*(undefined2 *)(iVar2 + 0x3a));
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  piVar3 = (int *)param_2;
  piVar3[2] = iVar1;
  iVar1 = *(int *)(iVar2 + 0x32) + -2;
  iVar2 = CREATEBITMAP(0x1080,0,0,1,1,*(int *)(iVar2 + 0x34) + -2);
  *param_2 = iVar2;
  uVar4 = DAT_1038_02c8;
  iVar2 = SELECTOBJECT(0x1080,*param_2);
  piVar3[1] = iVar2;
  if (((piVar3[2] == 0) || (*param_2 == 0)) || (piVar3[1] == 0)) {
    FUN_1010_8ecc(0x14b4,0x1000,uVar4,iVar1,uVar6);
    if (*param_2 != 0) {
      DELETEOBJECT((undefined2 *)&DAT_1038_1010,*param_2);
    }
    uVar4 = 0;
  }
  else {
    uVar4 = 1;
  }
  return uVar4;
}



// ==== 1020:8d8c  FUN_1020_8d8c ====

int __stdcall16far FUN_1020_8d8c(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 extraout_DX;
  undefined2 uVar7;
  int *piVar8;
  undefined2 *puVar9;
  int *piVar10;
  int local_5e;
  int local_52;
  undefined1 local_4c [22];
  undefined2 uStack_36;
  undefined2 uStack_34;
  undefined2 uStack_32;
  undefined2 uStack_30;
  undefined2 uStack_2e;
  undefined4 uStack_2c;
  int *piStack_28;
  undefined2 uStack_26;
  int iStack_24;
  undefined2 uStack_22;
  int iStack_20;
  undefined2 uStack_1e;
  undefined1 *puStack_1c;
  
  FUN_1028_6e40();
  if (DAT_1038_1bfa == 0) {
    iVar2 = 3;
  }
  else {
    iVar2 = 4;
  }
  iVar3 = LOADRESOURCE();
  if (iVar3 == 0) {
    iVar2 = 0;
  }
  else {
    piVar10 = (int *)LOCKRESOURCE();
    uVar6 = (undefined2)((ulong)piVar10 >> 0x10);
    piVar4 = (int *)piVar10;
    if (piVar10 == (int *)0x0) {
      iVar2 = 0;
    }
    else {
      iVar3 = (int)piVar4 + *piVar10;
      FUN_1028_a164();
      for (local_52 = 0; local_52 < 0x10; local_52 = local_52 + 1) {
        for (local_5e = 0; local_5e < iVar2; local_5e = local_5e + 1) {
          piVar8 = (int *)(iVar3 + local_52 * 4);
          if ((*piVar8 == *(int *)(local_5e * 6 + 0x6316)) &&
             (piVar8[1] == *(int *)(local_5e * 6 + 0x6318))) {
            GETSYSCOLOR();
            uVar7 = extraout_DX;
            uVar5 = FUN_1020_a2ce();
            puVar9 = (undefined2 *)(iVar3 + local_52 * 4);
            *puVar9 = uVar5;
            puVar9[1] = uVar7;
            break;
          }
        }
      }
      iVar1 = piVar4[4];
      GETDC();
      iVar2 = CREATECOMPATIBLEBITMAP();
      RELEASEDC();
      if (iVar2 != 0) {
        SELECTOBJECT();
        piStack_28 = piVar4 + (1 << ((byte)piVar4[7] & 0x1f)) * 2 + 0x14;
        uStack_1e = 0;
        iStack_20 = 0;
        uStack_22 = 0;
        uStack_2e = 0;
        uStack_30 = 0xcc;
        uStack_32 = 0x20;
        uStack_34 = 0x1080;
        uStack_36 = 0x8f74;
        uStack_26 = uVar6;
        iStack_24 = iVar1;
        puStack_1c = (undefined1 *)iVar1;
        uStack_2c = piVar10;
        STRETCHDIBITS();
        puStack_1c = (undefined1 *)0x8f80;
        SELECTOBJECT();
      }
      puStack_1c = local_4c;
      uStack_22 = 0x1080;
      iStack_24 = 0x8f94;
      iStack_20 = iVar3;
      uStack_1e = uVar6;
      FUN_1028_a164();
      puStack_1c = (undefined1 *)0x8f9f;
      GLOBALUNLOCK();
      puStack_1c = (undefined1 *)0x1080;
      uStack_1e = 0x8fa7;
      FREERESOURCE();
    }
  }
  return iVar2;
}



// ==== 1020:8fb4  FUN_1020_8fb4 ====

void __cdecl16far FUN_1020_8fb4(void)

{
  FUN_1008_06f4(0x1aa8,0x2cc,0x1038);
  return;
}



// ==== 1020:8fd0  FUN_1020_8fd0 ====

undefined4 __stdcall16far FUN_1020_8fd0(void)

{
  FUN_1028_6e40();
  return 0x103802cc;
}



// ==== 1020:9286  FUN_1020_9286 ====

void __stdcall16far
FUN_1020_9286(undefined2 param_1,undefined2 param_2,int param_3,undefined2 param_4)

{
  undefined2 uVar1;
  undefined4 uVar2;
  
  FUN_1028_6e40();
  uVar2 = FUN_1020_a248(param_1,param_2,param_4);
  uVar1 = (undefined2)((ulong)uVar2 >> 0x10);
  if (*(int *)((int)uVar2 + 2) != param_3) {
    *(int *)((int)uVar2 + 2) = param_3;
    FUN_1020_9546(param_1,param_2,param_4);
  }
  return;
}



// ==== 1020:933c  FUN_1020_933c ====

void __stdcall16far
FUN_1020_933c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x27c,0x630a,0x1020,param_1,param_2);
  puVar2 = (undefined2 *)FUN_1020_a248(param_1,param_2,param_6);
  uVar1 = (undefined2)((ulong)puVar2 >> 0x10);
  *puVar2 = param_5;
  ((undefined2 *)puVar2)[2] = param_3;
  ((undefined2 *)puVar2)[1] = param_4;
  FUN_1020_9546(param_1,param_2,param_6);
  return;
}



// ==== 1020:9546  FUN_1020_9546 ====

void __stdcall16far FUN_1020_9546(undefined4 *param_1)

{
  undefined2 *puVar1;
  undefined2 unaff_SS;
  undefined4 uVar2;
  undefined2 ***local_c;
  
  FUN_1028_6e40();
  local_c = (undefined2 ***)0x1020;
  FUN_1008_0388(0x2af,0x630a);
  local_c = (undefined2 ***)0x1008;
  FUN_1018_06ec();
  local_c = &local_c;
  puVar1 = (undefined2 *)((int)*param_1 + 0x80);
  (*(code *)*puVar1)(0x1018,(undefined4 *)param_1,param_1._2_2_);
  uVar2 = FUN_1018_08d4(&local_c,unaff_SS);
  FUN_1018_41a4((undefined4 *)param_1,param_1._2_2_,0,uVar2);
  return;
}



// ==== 1020:95ae  FUN_1020_95ae ====

int __stdcall16far FUN_1020_95ae(undefined4 param_1,int param_2,int param_3)

{
  int iVar1;
  int local_12;
  int iStack_10;
  int local_e;
  int local_c;
  int *piStack_a;
  int iVar2;
  
  FUN_1028_6e40();
  piStack_a = &local_e;
  local_c = 0x1028;
  local_e = -0x6a39;
  FUN_1018_06ec();
  piStack_a = &local_e;
  local_c = 0x1018;
  local_e = -0x6a2d;
  FUN_1018_09ba();
  piStack_a = &local_e;
  local_c = param_1._2_2_;
  local_e = (int)param_1;
  FUN_1020_6eca();
  if ((local_c <= param_3) && (param_3 < local_c + *(int *)((int)param_1 + 0x34))) {
    local_12 = *(int *)((int)param_1 + 0x2c);
    iStack_10 = *(int *)((int)param_1 + 0x2e);
    if ((local_12 == 0) && (iStack_10 == 0)) {
      piStack_a = (int *)0x630a;
      local_c = 0x2c0;
      local_e = 0x1020;
      iStack_10 = -0x69c1;
      FUN_1000_3dd2();
    }
    iVar2 = 0;
    while ((iVar2 < *(int *)((int)param_1 + 0x2a) && (local_e <= param_2))) {
      if ((*(uint *)(local_12 + 2) & 1) == 0) {
        iVar1 = *(int *)((int)param_1 + 0x32);
      }
      else {
        iVar1 = *(int *)(local_12 + 4);
      }
      local_e = local_e + iVar1 + -1;
      if ((param_2 <= local_e) && ((*(uint *)(local_12 + 2) & 1) == 0)) {
        return iVar2;
      }
      iVar2 = iVar2 + 1;
      local_12 = local_12 + 6;
    }
  }
  return -1;
}



// ==== 1020:9978  FUN_1020_9978 ====

void __stdcall16far FUN_1020_9978(undefined4 *param_1,uint param_2,undefined2 param_3)

{
  undefined2 *puVar1;
  uint uVar2;
  undefined4 *puVar3;
  undefined2 extraout_DX;
  undefined4 *puVar4;
  int iVar5;
  undefined4 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  int iVar9;
  int iVar10;
  
  FUN_1028_6e40();
  iVar5 = (int)((ulong)param_1 >> 0x10);
  puVar4 = (undefined4 *)param_1;
  if (-1 < *(int *)(puVar4 + 0xf)) {
    uVar6 = FUN_1020_a248(puVar4,iVar5,*(undefined2 *)(puVar4 + 0xf));
    uVar7 = (undefined2)((ulong)uVar6 >> 0x10);
    if ((*(uint *)((int)uVar6 + 2) & 1) != 0) {
      uVar8 = 0x1020;
      FUN_1000_3dd2(0x31b,0x630a,0x1020);
      uVar6 = CONCAT22(extraout_DX,uVar8);
    }
    iVar9 = (int)((ulong)uVar6 >> 0x10);
    uVar2 = *(uint *)((int)uVar6 + 2) & 0xf7ff;
    puVar3 = (undefined4 *)FUN_1018_44c2();
    if ((puVar3 == puVar4) && (iVar9 == iVar5)) {
      iVar10 = 0x1018;
      RELEASECAPTURE();
      puVar1 = (undefined2 *)((int)*param_1 + 0x84);
      iVar9 = (*(code *)*puVar1)(0x1080,puVar4,iVar5,param_2,param_3);
      uVar2 = param_2;
      if ((iVar9 == *(int *)(puVar4 + 0xf)) &&
         (((*(uint *)(iVar10 + 2) & 0x400) == 0 && ((*(uint *)(iVar10 + 2) & 2) != 0)))) {
        if ((param_2 & 0x200) != 0) {
          param_2 = param_2 & 0xfdff;
        }
        uVar2 = param_2 ^ 0x100;
      }
    }
    FUN_1020_9286(puVar4,iVar5,uVar2,*(undefined2 *)(puVar4 + 0xf));
    *(undefined2 *)(puVar4 + 0xf) = 0xffff;
    FUN_1018_40ce(puVar4,iVar5);
    iVar9 = -0x1fff;
    uVar8 = 0;
    uVar7 = 0;
    uVar6 = FUN_1018_39e4(puVar4,iVar5);
    FUN_1018_3a5e(uVar6,uVar7,uVar8,iVar9);
    if (iVar9 != 0) {
      uVar8 = 0;
      uVar7 = 0;
      uVar6 = FUN_1018_39e4(puVar4,iVar5);
      FUN_1018_3a5e(uVar6,uVar7,uVar8,iVar9);
    }
  }
  return;
}



// ==== 1020:9adc  FUN_1020_9adc ====

void __stdcall16far FUN_1020_9adc(undefined4 param_1)

{
  int iVar1;
  int extraout_DX;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  
  FUN_1028_6e40();
  iVar4 = (int)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if (-1 < *(int *)(iVar3 + 0x3c)) {
    uVar5 = FUN_1020_a248(iVar3,iVar4,*(undefined2 *)(iVar3 + 0x3c));
    iVar2 = (int)((ulong)uVar5 >> 0x10);
    if ((*(uint *)((int)uVar5 + 2) & 1) != 0) {
      FUN_1000_3dd2(0x345,0x630a,0x1020);
      iVar2 = extraout_DX;
    }
    iVar1 = FUN_1018_44c2();
    if ((iVar1 == iVar3) && (iVar2 == iVar4)) {
      RELEASECAPTURE(0x1018);
    }
    FUN_1020_9286(iVar3,iVar4,*(undefined2 *)(iVar3 + 0x3c),*(undefined2 *)(iVar3 + 0x3c));
    *(undefined2 *)(iVar3 + 0x3c) = 0xffff;
    FUN_1018_40ce(iVar3,iVar4);
    uVar9 = 0x362;
    uVar8 = 0xe001;
    uVar7 = 0;
    uVar6 = 0;
    uVar5 = FUN_1018_39e4(iVar3,iVar4);
    FUN_1018_3a5e(uVar5,uVar6,uVar7,uVar8,uVar9);
  }
  return;
}



// ==== 1020:9bac  FUN_1020_9bac ====

void __stdcall16far FUN_1020_9bac(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  iVar1 = FUN_1020_8566();
  if (iVar1 != 0) {
    iVar2 = CREATEPATTERNBRUSH(0x1020,iVar1);
    if (iVar2 != 0) {
      if (DAT_1038_02ca != 0) {
        DELETEOBJECT(0x1080,DAT_1038_02ca);
      }
      DAT_1038_02ca = iVar2;
    }
    DELETEOBJECT(0x1080,iVar1);
  }
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(int *)(iVar1 + 0x3a) != 0) &&
     (iVar2 = FUN_1020_8d8c(*(undefined2 *)(iVar1 + 0x3e),*(undefined2 *)(iVar1 + 0x40)), iVar2 != 0
     )) {
    DELETEOBJECT(0x1020,*(undefined2 *)(iVar1 + 0x3a));
    *(int *)(iVar1 + 0x3a) = iVar2;
  }
  return;
}



// ==== 1020:9c4a  FUN_1020_9c4a ====

void __stdcall16far FUN_1020_9c4a(undefined4 param_1,int param_2)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  
  FUN_1028_6e40();
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  *(undefined2 *)(iVar4 + 0x14) = 1;
  iVar1 = *(int *)(iVar4 + 0x12);
  if ((*(int *)(iVar4 + 0x10) == 0) && (iVar1 == 0)) {
    FUN_1000_3dd2(0x37b,0x630a,0x1020);
  }
  iVar2 = FUN_1008_0282(0x1038,iVar1,0x2cc,0x1038);
  if (iVar2 == 0) {
    FUN_1000_3dd2(0x37c,0x630a,0x1020);
  }
  if (*(uint *)(iVar4 + 0x18) <= *(uint *)(iVar4 + 6)) {
    FUN_1000_3dd2(0x37d,0x630a,0x1020);
  }
  uVar3 = FUN_1020_a334(*(undefined2 *)(iVar4 + 6),iVar1,*(undefined2 *)(iVar4 + 6));
  uVar3 = uVar3 & 0xfbff;
  if (param_2 == 0) {
    uVar3 = uVar3 | 0x400;
  }
  if ((uVar3 & 1) != 0) {
    uVar3 = 0x630a;
    FUN_1000_3dd2(0x382,0x630a,0x1020);
  }
  FUN_1020_9286(*(undefined2 *)(iVar4 + 6),iVar1,uVar3,*(undefined2 *)(iVar4 + 6));
  return;
}



// ==== 1020:9d54  FUN_1020_9d54 ====

void __stdcall16far FUN_1020_9d54(undefined4 param_1,int param_2)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  
  FUN_1028_6e40();
  if ((param_2 < 0) || (2 < param_2)) {
    FUN_1000_3dd2(0x388,0x630a,0x1020);
  }
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  iVar1 = *(int *)(iVar4 + 0x12);
  if ((*(int *)(iVar4 + 0x10) == 0) && (iVar1 == 0)) {
    FUN_1000_3dd2(0x38a,0x630a,0x1020);
  }
  iVar2 = FUN_1008_0282(0x1038,iVar1,0x2cc,0x1038);
  if (iVar2 == 0) {
    FUN_1000_3dd2(0x38b,0x630a,0x1020);
  }
  if (*(uint *)(iVar4 + 0x18) <= *(uint *)(iVar4 + 6)) {
    FUN_1000_3dd2(0x38c,0x630a,0x1020);
  }
  uVar3 = FUN_1020_a334(*(undefined2 *)(iVar4 + 6),iVar1,*(undefined2 *)(iVar4 + 6));
  uVar3 = uVar3 & 0xfcff;
  if (param_2 == 1) {
    uVar3 = uVar3 | 0x100;
  }
  else if (param_2 == 2) {
    uVar3 = uVar3 | 0x200;
  }
  if ((uVar3 & 1) != 0) {
    uVar3 = 0x630a;
    FUN_1000_3dd2(0x394,0x630a,0x1020);
  }
  FUN_1020_9286(*(undefined2 *)(iVar4 + 6),iVar1,uVar3 | 2,*(undefined2 *)(iVar4 + 6));
  return;
}



// ==== 1020:9e90  FUN_1020_9e90 ====

void __stdcall16far FUN_1020_9e90(void)

{
  FUN_1028_6e40();
  return;
}



// ==== 1020:9ea6  FUN_1020_9ea6 ====

void __stdcall16far FUN_1020_9ea6(undefined4 param_1,undefined2 param_2,uint param_3)

{
  uint uVar1;
  undefined2 uVar2;
  undefined2 *puVar3;
  undefined1 local_22 [4];
  undefined2 local_1e;
  uint local_1c;
  undefined2 uStack_14;
  int local_12;
  undefined1 *local_10;
  uint local_a;
  
  FUN_1028_6e40();
  uVar2 = 0x1020;
  FUN_1020_a212();
  local_12 = (int)param_1;
  uVar1 = (uint)((ulong)param_1 >> 0x10);
  local_a = *(uint *)((int)param_1 + 0x2a);
  for (local_1c = 0; local_1c < local_a; local_1c = local_1c + 1) {
    uVar2 = 0x1020;
    local_10 = (undefined1 *)0x9efb;
    puVar3 = (undefined2 *)FUN_1020_a248();
    local_1e = *puVar3;
    local_a = uVar1;
    if ((((undefined2 *)puVar3)[1] & 0x801) == 0) {
      local_a = param_3;
      local_10 = local_22;
      local_12 = 0x1020;
      uVar2 = 0x1008;
      uStack_14 = 0x9f31;
      FUN_1008_9b56();
    }
  }
  local_10 = (undefined1 *)(int)param_1;
  uStack_14 = 0x9f48;
  local_12 = uVar2;
  FUN_1008_6a20();
  return;
}



// ==== 1020:a200  FUN_1020_a200 ====

void __cdecl16far FUN_1020_a200(void)

{
  FUN_1020_8fb4();
  return;
}



// ==== 1020:a212  FUN_1020_a212 ====

undefined2 * __stdcall16far FUN_1020_a212(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1008_9678((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xb002;
  ((undefined2 *)param_1)[1] = 0x1028;
  return param_1;
}



// ==== 1020:a248  FUN_1020_a248 ====

undefined4 __stdcall16far FUN_1020_a248(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_2 < 0) || (*(int *)(iVar1 + 0x2a) <= param_2)) {
    FUN_1000_3dd2(0x13d,0x630a,0x1020);
  }
  if ((*(int *)(iVar1 + 0x2c) == 0) && (*(int *)(iVar1 + 0x2e) == 0)) {
    FUN_1000_3dd2(0x13e,0x630a,0x1020);
  }
  return CONCAT22(*(undefined2 *)(iVar1 + 0x2e),*(int *)(iVar1 + 0x2c) + param_2 * 6);
}



// ==== 1020:a2ce  FUN_1020_a2ce ====

uint __cdecl16far FUN_1020_a2ce(void)

{
  uint uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = 0;
  FUN_1028_a0f0();
  uVar1 = FUN_1028_a0fc(uVar2);
  return uVar1 & 0xff | 0xb33f;
}



// ==== 1020:a334  FUN_1020_a334 ====

undefined2 __stdcall16far FUN_1020_a334(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1020_a248(param_1,param_2,param_3);
  return *(undefined2 *)((int)uVar1 + 2);
}



// ==== 1020:a360  FUN_1020_a360 ====

undefined4 __stdcall16far FUN_1020_a360(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1010_c6ee(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1020:a3c0  FUN_1020_a3c0 ====

undefined4 __stdcall16far FUN_1020_a3c0(void)

{
  FUN_1028_6e40();
  return 0x103802e6;
}



// ==== 1020:a412  FUN_1020_a412 ====

void __stdcall16far FUN_1020_a412(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xb012;
  puVar1[1] = 0x1028;
  FUN_1008_4704(puVar1,uVar2);
  FUN_1020_63e4(puVar1,uVar2);
  return;
}



// ==== 1020:a44c  FUN_1020_a44c ====

undefined2 __stdcall16far
FUN_1020_a44c(undefined4 ****param_1,undefined4 *****param_2,undefined2 param_3,int param_4,
             undefined4 *****param_5,int param_6,undefined4 *****param_7)

{
  int iVar1;
  undefined4 ***pppuVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined4 ****ppppuVar5;
  undefined4 *****pppppuVar6;
  undefined2 *puVar7;
  undefined4 ****local_14;
  undefined4 ******local_12;
  undefined4 ******local_e;
  
  pppppuVar6 = (undefined4 *****)0x1028;
  FUN_1028_6e40();
  if ((param_6 == 0) && (param_7 == (undefined4 *****)0x0)) {
    local_e = (undefined4 ******)0x1028;
    pppppuVar6 = (undefined4 *****)0x1000;
    FUN_1000_3dd2();
  }
  if ((param_4 == 0) && (param_5 == (undefined4 *****)0x0)) {
    local_e = (undefined4 ******)pppppuVar6;
    FUN_1000_3dd2();
    pppppuVar6 = (undefined4 *****)0x1000;
  }
  local_e = (undefined4 ******)pppppuVar6;
  iVar1 = FUN_1008_8670();
  ppppuVar5 = (undefined4 ****)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if (iVar1 == 0) {
    local_e = (undefined4 ******)0x1008;
    FUN_1000_3dd2();
    puVar7 = (undefined2 *)((int)*(undefined4 *)param_1 + 0x60);
    local_e = (undefined4 ******)0xa4d1;
    (*(code *)*puVar7)();
    uVar4 = 0;
  }
  else {
    FUN_1018_0068();
    local_e = (undefined4 ******)0xa4ea;
    FUN_1008_3d6c();
    local_e = (undefined4 ******)param_7;
    local_12 = (undefined4 ******)0x1008;
    local_14 = (undefined4 ****)0xa4fe;
    local_e = (undefined4 ******)FUN_1018_3966();
    local_12 = (undefined4 ******)0x0;
    local_14 = (undefined4 ****)0x1018;
    pppuVar2 = (undefined4 ***)CREATEDIALOG();
    iVar1 = FUN_1008_3e50();
    if (iVar1 == 0) {
      puVar7 = (undefined2 *)((int)*(undefined4 *)param_1 + 0x60);
      local_e = (undefined4 ******)0x1008;
      pppuVar2 = (undefined4 ***)0xa524;
      (*(code *)*puVar7)();
    }
    if (pppuVar2 == (undefined4 ***)0x0) {
      uVar4 = 0;
    }
    else {
      if (pppuVar2 != ppppuVar5[10]) {
        local_e = (undefined4 ******)0x3c;
        local_12 = (undefined4 ******)0xa555;
        FUN_1000_3dd2();
      }
      local_e = (undefined4 ******)param_2;
      local_12 = (undefined4 ******)0xa566;
      SETWINDOWWORD();
      local_e = (undefined4 ******)&local_e;
      local_12 = (undefined4 ******)0xa572;
      FUN_1018_06ec();
      local_e = (undefined4 ******)&local_e;
      local_14 = (undefined4 ****)0x1018;
      local_12 = (undefined4 ******)ppppuVar5;
      FUN_1018_3e1c();
      local_e = (undefined4 ******)&local_14;
      local_12 = (undefined4 ******)&local_e;
      local_14 = (undefined4 ****)0x1018;
      puVar7 = (undefined2 *)FUN_1018_0834();
      pppuVar2 = (undefined4 ***)((undefined2 *)puVar7)[1];
      ppppuVar5[0x13] = (undefined4 ***)*puVar7;
      ppppuVar5[0x14] = pppuVar2;
      local_e = (undefined4 ******)0xfff0;
      local_14 = (undefined4 ****)0x1018;
      local_12 = (undefined4 ******)ppppuVar5;
      uVar3 = FUN_1018_399c();
      local_12 = (undefined4 ******)(uVar3 | (uint)local_14);
      local_14 = (undefined4 ****)0x1018;
      SETWINDOWLONG();
      local_e = (undefined4 ******)param_5;
      local_14 = ppppuVar5;
      local_12 = (undefined4 ******)uVar4;
      iVar1 = FUN_1008_6824();
      if (iVar1 == 0) {
        uVar4 = 0;
      }
      else {
        local_e = (undefined4 ******)0x0;
        local_12 = (undefined4 ******)0x0;
        local_14 = (undefined4 ****)0x0;
        FUN_1018_3d9a(ppppuVar5,uVar4,0x54,0,0);
        uVar4 = 1;
      }
    }
  }
  return uVar4;
}



// ==== 1020:a670  FUN_1020_a670 ====

void __stdcall16far FUN_1020_a670(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1020_6fbe(param_1,param_2);
  return;
}



// ==== 1020:a6cc  FUN_1020_a6cc ====

undefined4 __stdcall16far FUN_1020_a6cc(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1020_a412(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1020:a872  FUN_1020_a872 ====

undefined2 __stdcall16far FUN_1020_a872(int param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  undefined1 auStackY_8e [128];
  undefined4 *puVar5;
  
  FUN_1028_6e40();
  uVar4 = FUN_1000_6746();
  iVar2 = (int)uVar4;
  do {
    if ((iVar2 == 0) && ((int)((ulong)uVar4 >> 0x10) == 0)) {
      return 1;
    }
    FUN_1000_678a(param_1 + 0x76,param_2,auStackY_8e + 0x86);
    puVar5 = (undefined4 *)&DAT_055e_055e;
    iVar2 = FUN_1008_0282(0x55e,0x55e,0x55e);
    if (iVar2 == 0) {
      puVar5 = (undefined4 *)&DAT_00fa_00b7;
      FUN_1000_3dd2(0xb7,0xfa);
    }
    iVar2 = (int)((ulong)puVar5 >> 0x10);
    puVar1 = (undefined2 *)((int)*puVar5 + 0x54);
    iVar3 = (*(code *)*puVar1)();
  } while (iVar3 != 0);
  return 0;
}



// ==== 1020:a92a  FUN_1020_a92a ====

void __stdcall16far FUN_1020_a92a(int param_1,undefined2 param_2,int param_3)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  undefined1 auStackY_8e [128];
  undefined4 *puVar5;
  
  FUN_1028_6e40();
  uVar4 = FUN_1000_6746();
  iVar2 = (int)uVar4;
  while ((iVar2 != 0 || ((int)((ulong)uVar4 >> 0x10) != 0))) {
    FUN_1000_678a(param_1 + 0x76,param_2,auStackY_8e + 0x86);
    puVar5 = (undefined4 *)&DAT_055e_055e;
    uVar3 = 0x1008;
    iVar2 = FUN_1008_0282(0x55e,0x55e,0x55e);
    if (iVar2 == 0) {
      puVar5 = (undefined4 *)&DAT_00fa_00c4;
      uVar3 = 0x1000;
      FUN_1000_3dd2(0xc4,0xfa);
    }
    puVar1 = (undefined2 *)((int)*puVar5 + 0x58);
    (*(code *)*puVar1)(uVar3);
    iVar2 = param_3;
  }
  return;
}



// ==== 1020:a9d4  FUN_1020_a9d4 ====

void __stdcall16far FUN_1020_a9d4(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  FUN_1008_0388(0xcb,0xfa,0x1028,*(undefined2 *)(iVar1 + 0x1e),*(undefined2 *)(iVar1 + 0x20));
  FUN_1018_4258(*(undefined2 *)(iVar1 + 0x1e),*(undefined2 *)(iVar1 + 0x20),0);
  FUN_1018_42a0(*(undefined2 *)(iVar1 + 0x1e),*(undefined2 *)(iVar1 + 0x20),0);
  FUN_1018_3d9a(*(undefined2 *)(iVar1 + 0x1e),*(undefined2 *)(iVar1 + 0x20),0x13,0,0,0,0,0x1a44,
                0x1038);
  return;
}



// ==== 1020:aa48  FUN_1020_aa48 ====

void __stdcall16far FUN_1020_aa48(undefined4 param_1,int param_2)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar4 = 0x1028;
  FUN_1028_6e40();
  if (((param_2 != 0) && (param_2 != 1)) && (param_2 != -1)) {
    uVar4 = 0x1000;
    FUN_1000_3dd2(0xd9,0xfa,0x1028);
  }
  if (DAT_1038_1bec == 0) {
    uVar4 = 0x1000;
    FUN_1000_3dd2(0xda,0xfa,0x1028);
  }
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  *(int *)(iVar2 + 0x52) = *(int *)(iVar2 + 0x52) + param_2;
  if (*(int *)(iVar2 + 0x52) < 1) {
    *(undefined2 *)(iVar2 + 0x52) = 0;
    SETCURSOR(uVar4,*(undefined2 *)(iVar2 + 0x54));
  }
  else {
    iVar1 = SETCURSOR(uVar4,DAT_1038_1bec);
    if ((iVar1 != 0) && (iVar1 != DAT_1038_1bec)) {
      *(int *)(iVar2 + 0x54) = iVar1;
    }
  }
  return;
}



// ==== 1020:ab04  FUN_1020_ab04 ====

undefined2 __stdcall16far FUN_1020_ab04(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  int in_DX;
  undefined4 uVar3;
  
  FUN_1028_6e40();
  if (((int)param_1 == 0) && (param_1._2_2_ == 0)) {
    iVar1 = FUN_1018_0116();
    if (((iVar1 == 0) && (in_DX == 0)) || (*(int *)(iVar1 + 0x14) == 0)) {
      uVar2 = 0;
    }
    else {
      FUN_1008_0388(0xf8,0xfa,0x1028,iVar1,in_DX);
      uVar3 = FUN_1008_5af2(iVar1,in_DX);
      uVar2 = GETLASTACTIVEPOPUP(0x1008,*(undefined2 *)((int)uVar3 + 0x14));
    }
  }
  else {
    FUN_1008_0388(0xf1,0xfa,0x1028,(int)param_1,param_1._2_2_);
    uVar2 = *(undefined2 *)((int)param_1 + 0x14);
  }
  return uVar2;
}



// ==== 1020:aba6  FUN_1020_aba6 ====

void __stdcall16far FUN_1020_aba6(undefined4 *param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 uVar3;
  undefined4 *puVar4;
  int iVar5;
  int iVar6;
  
  FUN_1028_6e40();
  puVar1 = (undefined2 *)((int)*param_1 + 0x6c);
  puVar4 = (undefined4 *)
           (*(code *)*puVar1)(0x1028,(undefined4 *)param_1,(int)((ulong)param_1 >> 0x10));
  iVar5 = (int)((ulong)puVar4 >> 0x10);
  if ((puVar4 != (undefined4 *)0x0) &&
     (puVar1 = (undefined2 *)((int)*puVar4 + 0x68), iVar6 = iVar5,
     iVar2 = (*(code *)*puVar1)(0x1028,(undefined4 *)puVar4), iVar2 != 0)) {
    uVar3 = 0x1008;
    iVar2 = FUN_1008_0282(iVar5,iVar6,0x264,0x1038);
    if (iVar2 == 0) {
      uVar3 = 0x1000;
      FUN_1000_3dd2(0x104,0xfa,0x1028);
    }
    if ((*(int *)(iVar5 + 0x36) != 0) || (*(int *)(iVar5 + 0x38) != 0)) {
      puVar4 = (undefined4 *)*(undefined4 *)(iVar5 + 0x36);
      puVar1 = (undefined2 *)((int)*puVar4 + 0x44);
      (*(code *)*puVar1)(uVar3,(undefined4 *)puVar4,(int)((ulong)puVar4 >> 0x10),param_2);
    }
  }
  return;
}



// ==== 1020:ac5e  FUN_1020_ac5e ====

undefined2 __stdcall16far
FUN_1020_ac5e(undefined4 param_1,int param_2,undefined2 *param_3,undefined2 param_4)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  undefined4 *puVar4;
  int iVar5;
  undefined2 uVar6;
  undefined4 local_16;
  undefined4 local_12;
  undefined4 *puVar7;
  int iVar8;
  
  FUN_1028_6e40();
  FUN_1008_0388();
  uVar3 = FUN_1020_ab04(0,0);
  FUN_1008_395c(uVar3);
  iVar8 = 0;
  iVar5 = param_1._2_2_;
  FUN_1020_aba6((int)param_1,param_1._2_2_,0);
  local_12 = (int *)CONCAT22(param_1._2_2_,(int *)((int)param_1 + 0x4e));
  if ((iVar5 == 0) && (iVar8 == 0)) {
    puVar7 = (undefined4 *)0x0;
    uVar3 = 0;
  }
  else {
    FUN_1008_0388();
    puVar4 = (undefined4 *)FUN_1008_5af2(iVar5,iVar8);
    local_12 = (int *)&DAT_0118_1008;
    local_16 = (undefined4 *)CONCAT22(0xacfd,puVar4);
    FUN_1008_0388();
    uVar3 = 0xacfd;
    puVar2 = (undefined2 *)((int)*local_16 + 0x68);
    puVar7 = puVar4;
    iVar5 = (*(code *)*puVar2)(0x1008,puVar4,0xacfd);
    if (iVar5 != 0) {
      local_12 = (int *)CONCAT22(0xacfd,puVar4 + 9);
    }
  }
  if (((int *)local_12 == (int *)0x0) && (local_12._2_2_ == 0)) {
    uVar3 = 0x1028;
    puVar7 = (undefined4 *)0xfa;
    local_12 = (int *)0xad480000;
    FUN_1000_3dd2(0x11d,0xfa,0x1028);
  }
  if (param_2 != 0) {
    *local_12 = param_2;
    ((int *)local_12)[1] = 3;
  }
  if (((uint)param_3 & 0xf0) == 0) {
    switch((uint)param_3 & 0xf) {
    case 0:
    case 1:
      param_3 = (undefined2 *)((uint)param_3 | 0x30);
      break;
    case 2:
    case 5:
      break;
    case 3:
    case 4:
      param_3 = (undefined2 *)((uint)param_3 | 0x20);
    }
  }
  if (((uint)param_3 & 0xf0) == 0) {
    uVar3 = 0x1000;
    puVar7 = (undefined4 *)0x35fc;
    FUN_1010_8ecc(0x35fc,0x1000);
  }
  FUN_1018_3966(puVar7,uVar3);
  uVar3 = *(undefined2 *)((int)param_1 + 0x28);
  uVar1 = *(undefined2 *)((int)param_1 + 0x26);
  local_12 = (int *)CONCAT22(uVar1,param_3);
  uVar6 = MESSAGEBOX();
  *local_12 = uVar3;
  param_3[1] = param_4;
  FUN_1020_aba6((int)param_1,param_1._2_2_,1);
  return uVar6;
}



// ==== 1020:ae2c  FUN_1020_ae2c ====

void __stdcall16far
FUN_1020_ae2c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined2 in_DX;
  
  FUN_1028_6e40();
  puVar2 = (undefined4 *)FUN_1018_0018(param_1,param_2,param_3,param_4);
  puVar1 = (undefined2 *)((int)*puVar2 + 0x54);
  (*(code *)*puVar1)(0x1018,puVar2,in_DX);
  return;
}



// ==== 1020:ae60  FUN_1020_ae60 ====

undefined2 __stdcall16far FUN_1020_ae60(int param_1,undefined2 **param_2,int param_3)

{
  undefined2 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined2 **ppuVar5;
  undefined2 unaff_SS;
  undefined2 ***local_c;
  
  FUN_1028_6e40();
  local_c = (undefined2 ***)0x1028;
  FUN_1008_2ba4();
  local_c = &local_c;
  ppuVar5 = (undefined2 **)0x1008;
  iVar2 = FUN_1008_88b2();
  if (iVar2 == 0) {
    local_c = (undefined2 ***)0x362a;
    FUN_1010_8ecc();
    local_c = (undefined2 ***)0x150;
    ppuVar5 = (undefined2 **)0x1000;
    FUN_1000_3dd2();
  }
  if (param_1 == -1) {
    param_1 = param_3;
  }
  uVar4 = unaff_SS;
  local_c = (undefined2 ***)ppuVar5;
  FUN_1000_4100();
  local_c = (undefined2 ***)param_2;
  puVar3 = (undefined4 *)FUN_1018_0018(param_1);
  puVar1 = (undefined2 *)((int)*puVar3 + 0x54);
  uVar4 = (*(code *)*puVar1)(0x1018,puVar3,uVar4);
  FUN_1008_2d28(&local_c,unaff_SS);
  return uVar4;
}



// ==== 1020:af08  FUN_1020_af08 ====

void __stdcall16far
FUN_1020_af08(undefined2 param_1,undefined2 param_2,undefined2 param_3,int param_4,int param_5,
             undefined2 param_6,undefined2 param_7)

{
  int in_DX;
  
  FUN_1028_6e40();
  if ((param_4 == 0) && (param_5 == 0)) {
    param_4 = FUN_1018_00d4();
    param_5 = in_DX;
  }
  FUN_1018_3966(param_1,param_2);
  MESSAGEBOX(0x1018,param_3,param_4,param_5,param_6,param_7);
  return;
}



// ==== 1020:b06c  FUN_1020_b06c ====

void __stdcall16far FUN_1020_b06c(int param_1,int param_2,int param_3,int param_4)

{
  int iVar1;
  int iVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x174,0xfa,0x1028,param_1,param_2);
  if ((param_3 == 0) && (param_4 == 0)) {
    FUN_1000_3dd2(0x175,0xfa,0x1028);
  }
  iVar1 = FUN_1010_7498(0xffff,param_3,param_4);
  if (iVar1 == 0) {
    FUN_1000_3dd2(0x176,0xfa,0x1028);
  }
  for (iVar1 = 0; iVar1 < 3; iVar1 = iVar1 + 1) {
    iVar2 = iVar1 * 8;
    iVar1 = param_2;
    iVar2 = FUN_1000_431c(param_3,param_4,param_1 + 0x56 + iVar2,param_2);
    if (iVar2 != 0) break;
  }
  for (; 0 < iVar1; iVar1 = iVar1 + -1) {
    if (iVar1 < 1) {
      FUN_1000_3dd2(0x186,0xfa,0x1028);
    }
    if (3 < iVar1) {
      FUN_1000_3dd2(0x187,0xfa,0x1028);
    }
    FUN_1008_2ede(param_1 + 0x56 + iVar1 * 8,param_2,param_1 + 0x56 + (iVar1 + -1) * 8,param_2);
  }
  FUN_1008_2f16(param_1 + 0x56,param_2,param_3,param_4);
  return;
}



// ==== 1020:b1c8  FUN_1020_b1c8 ====

void __stdcall16far FUN_1020_b1c8(undefined2 param_1,undefined2 param_2,undefined4 *param_3)

{
  int iVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined1 auStack_211 [257];
  undefined1 *local_110;
  int local_10c;
  undefined1 local_108 [240];
  undefined2 uStack_18;
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined1 *puStack_12;
  
  FUN_1028_6e40();
  puStack_12 = (undefined1 *)0x1028;
  uStack_14 = 0xb1e9;
  FUN_1008_0388();
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  puVar2 = (undefined4 *)param_3;
  if ((*(int *)(puVar2 + 2) == 0) && (*(int *)((int)puVar2 + 10) == 0)) {
    FUN_1000_3dd2();
  }
  iVar1 = FUN_1000_40d4();
  if (iVar1 == 0) {
    if (*(int *)(puVar2 + 1) != -0x1ef0) {
      FUN_1000_3dd2();
    }
    for (local_10c = 0; local_10c < 4; local_10c = local_10c + 1) {
      puStack_12 = (undefined1 *)0xb287;
      FUN_1018_3204();
    }
    puStack_12 = (undefined1 *)0xb2a9;
    FUN_1028_36a4();
    FUN_1028_8234();
    local_10c = 0;
    while ((local_10c < 4 && (iVar1 = FUN_1000_40d4(), iVar1 == 0))) {
      local_110 = auStack_211;
      puStack_12 = (undefined1 *)0xb35f;
      FUN_1000_4100();
      puStack_12 = (undefined1 *)0xb369;
      LSTRCPY();
      puStack_12 = (undefined1 *)0xb38c;
      FUN_1000_4100();
      puStack_12 = local_108;
      uStack_14 = 0x1000;
      uVar4 = 0x1028;
      uStack_16 = 0xb39e;
      iVar1 = FUN_1028_a108();
      if (iVar1 == 0) {
        puStack_12 = (undefined1 *)0x1028;
        uVar4 = 0x1080;
        uStack_14 = 0xb3c6;
        LSTRCPY();
      }
      *(int *)((int)puVar2 + 6) = *(int *)((int)puVar2 + 6) + 1;
      *(int *)(puVar2 + 1) = *(int *)(puVar2 + 1) + 1;
      puStack_12 = (undefined1 *)*(undefined2 *)((int)puVar2 + 10);
      uStack_14 = *(undefined2 *)(puVar2 + 2);
      uStack_18 = 0xb3fb;
      uStack_16 = uVar4;
      FUN_1018_33ba();
      local_10c = local_10c + 1;
    }
    *(int *)((int)puVar2 + 6) = *(int *)((int)puVar2 + 6) + -1;
    uVar4 = FUN_1018_32ec();
    *(undefined2 *)(puVar2 + 6) = uVar4;
    *(undefined2 *)(puVar2 + 5) = 1;
  }
  else {
    (*(code *)*(undefined2 *)(undefined2 *)*param_3)();
  }
  return;
}



// ==== 1020:b5b8  FUN_1020_b5b8 ====

void __stdcall16far
FUN_1020_b5b8(undefined4 param_1,undefined2 param_2,int param_3,int param_4,int param_5,int param_6)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 ****local_14;
  
  FUN_1028_6e40();
  if ((param_5 == 0) && (param_6 == 0)) {
    FUN_1000_3dd2();
  }
  if ((param_3 == 0) && (param_4 == 0)) {
    FUN_1000_3dd2();
  }
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(int *)(iVar1 + 0x34) == 0) && (*(int *)(iVar1 + 0x36) == 0)) {
    FUN_1000_3dd2();
  }
  local_14 = (undefined2 ****)0xb651;
  _WSPRINTF();
  local_14 = &local_14;
  WRITEPRIVATEPROFILESTRING(0x1080,*(undefined2 *)(iVar1 + 0x34),*(undefined2 *)(iVar1 + 0x36));
  return;
}



// ==== 1020:b680  FUN_1020_b680 ====

undefined4 __stdcall16far
FUN_1020_b680(undefined4 param_1,undefined2 param_2,undefined2 param_3,int param_4,int param_5,
             int param_6,int param_7,undefined2 param_8,undefined2 param_9)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined1 local_108 [232];
  undefined2 uStack_20;
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  undefined2 uStack_1a;
  undefined2 uStack_18;
  undefined1 *puStack_16;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  if ((param_6 == 0) && (param_7 == 0)) {
    uVar3 = 0x1000;
    FUN_1000_3dd2();
  }
  if ((param_4 == 0) && (param_5 == 0)) {
    uVar3 = 0x1000;
    FUN_1000_3dd2();
  }
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(int *)(iVar1 + 0x34) == 0) && (*(int *)(iVar1 + 0x36) == 0)) {
    uVar3 = 0x1000;
    FUN_1000_3dd2();
  }
  puStack_16 = local_108;
  uStack_18 = 0x104;
  uStack_1a = *(undefined2 *)(iVar1 + 0x36);
  uStack_1c = *(undefined2 *)(iVar1 + 0x34);
  uStack_20 = 0xb74d;
  uStack_1e = uVar3;
  GETPRIVATEPROFILESTRING();
  FUN_1008_2dbc();
  return CONCAT22(param_9,param_8);
}



// ==== 1020:ba84  FUN_1020_ba84 ====

void __stdcall16far FUN_1020_ba84(undefined4 param_1)

{
  int iVar1;
  long lVar2;
  undefined4 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  FUN_1028_6e40();
  lVar2 = FUN_1018_4682((int)param_1,param_1._2_2_,100);
  if (lVar2 == 0) {
    uVar5 = 0x1020;
    uVar4 = 0x639e;
    FUN_1000_3dd2(0x74,0x639e,0x1020);
    lVar2 = CONCAT22(uVar5,uVar4);
  }
  iVar1 = FUN_1018_5d22(lVar2);
  if (iVar1 == -1) {
    *(undefined2 *)((int)param_1 + 0x2c) = 0;
    *(undefined2 *)((int)param_1 + 0x2e) = 0;
  }
  else {
    uVar3 = FUN_1018_5eee(iVar1,iVar1,iVar1);
    *(undefined2 *)((int)param_1 + 0x2c) = (int)uVar3;
    *(undefined2 *)((int)param_1 + 0x2e) = (int)((ulong)uVar3 >> 0x10);
    FUN_1008_0388(0x7f,0x639e,0x1020,*(undefined2 *)((int)param_1 + 0x2c),
                  *(undefined2 *)((int)param_1 + 0x2e));
    iVar1 = FUN_1008_0282(*(undefined2 *)((int)param_1 + 0x2c),*(undefined2 *)((int)param_1 + 0x2e),
                          0x55e,0x1038);
    if (iVar1 == 0) {
      FUN_1000_3dd2(0x80,0x639e,0x1020);
    }
  }
  FUN_1008_8130((int)param_1,param_1._2_2_);
  return;
}



// ==== 1020:bcae  FUN_1020_bcae ====

void __stdcall16far FUN_1020_bcae(undefined4 *param_1)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 unaff_SS;
  undefined2 local_c;
  undefined2 *puStack_a;
  
  FUN_1028_6e40();
  puStack_a = &local_c;
  local_c = 0x1028;
  FUN_1008_2ba4();
  puStack_a = &local_c;
  local_c = 0xf000;
  iVar2 = FUN_1020_bf3e((undefined4 *)param_1,param_1._2_2_,0,0,1,0x1004,0);
  if (iVar2 == 0) {
    puStack_a = &local_c;
    local_c = 0x1020;
    FUN_1008_2d28();
  }
  else {
    puStack_a = &local_c;
    local_c = 0x1020;
    puStack_a = (undefined2 *)FUN_1000_4100();
    local_c = param_1._2_2_;
    puVar1 = (undefined2 *)((int)*param_1 + 0x30);
    (*(code *)*puVar1)(0x1000,(undefined4 *)param_1);
    FUN_1008_2d28(&local_c,unaff_SS);
  }
  return;
}



// ==== 1020:bd30  FUN_1020_bd30 ====

void __cdecl16far
FUN_1020_bd30(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 *param_4,
             int param_5,int param_6)

{
  uint *puVar1;
  uint uVar2;
  undefined2 *puVar3;
  char cVar4;
  int iVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 extraout_DX;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined1 auStack_18 [4];
  undefined2 local_c;
  undefined4 *puStack_a;
  
  FUN_1028_6e40();
  puStack_a = (undefined4 *)param_4;
  local_c = 0x1020;
  FUN_1008_0388();
  puStack_a = (undefined4 *)0x55e;
  local_c = param_4._2_2_;
  uVar9 = 0x1008;
  iVar5 = FUN_1008_0282();
  if (iVar5 == 0) {
    puStack_a = (undefined4 *)0x639e;
    local_c = 0xb2;
    uVar9 = 0x1000;
    FUN_1000_3dd2();
  }
  puStack_a = (undefined4 *)&local_c;
  local_c = uVar9;
  FUN_1008_2ba4();
  puStack_a = (undefined4 *)(auStack_18 + 4);
  local_c = 0x1008;
  FUN_1008_2ba4();
  puStack_a = (undefined4 *)&local_c;
  local_c = 4;
  puVar3 = (undefined2 *)((int)*param_4 + 0x40);
  iVar5 = (*(code *)*puVar3)();
  if ((((iVar5 != 0) && (iVar5 = FUN_1000_40d4(), iVar5 == 0)) &&
      (puVar3 = (undefined2 *)((int)*param_4 + 0x40), iVar5 = (*(code *)*puVar3)(), iVar5 != 0)) &&
     (iVar5 = FUN_1000_40d4(), iVar5 == 0)) {
    cVar4 = FUN_1000_41e8();
    if (cVar4 != '.') {
      FUN_1000_3dd2();
    }
    iVar5 = (int)param_3;
    uVar9 = (undefined2)((ulong)param_3 >> 0x10);
    if ((param_5 != 0) || (param_6 != 0)) {
      FUN_1000_4100();
      FUN_1008_2f16();
      uVar8 = extraout_DX;
      uVar6 = FUN_1000_4100();
      *(undefined2 *)(iVar5 + 0x38) = uVar6;
      *(undefined2 *)(iVar5 + 0x3a) = uVar8;
      uVar2 = *(uint *)(iVar5 + 0x10);
      iVar7 = *(int *)(iVar5 + 0x12);
      *(int *)(iVar5 + 0x14) = uVar2 + 1;
      *(int *)(iVar5 + 0x16) = iVar7 + (uint)(0xfffe < uVar2);
    }
    FUN_1010_9776();
    iVar7 = FUN_1000_40d4();
    if (iVar7 != 0) {
      FUN_1000_3dd2();
    }
    FUN_1010_9746();
    FUN_1008_30aa();
    FUN_1010_9776();
    FUN_1008_2d28();
    FUN_1010_9746();
    puVar1 = (uint *)(iVar5 + 0x10);
    uVar2 = *puVar1;
    *puVar1 = *puVar1 + 1;
    *(int *)(iVar5 + 0x12) = *(int *)(iVar5 + 0x12) + (uint)(0xfffe < uVar2);
  }
  FUN_1008_2d28();
  FUN_1008_2d28();
  return;
}



// ==== 1020:bf3e  FUN_1020_bf3e ====

bool __stdcall16far
FUN_1020_bf3e(undefined2 param_1,undefined2 param_2,int param_3,int param_4,undefined2 param_5,
             uint param_6,uint param_7)

{
  int iVar1;
  bool bVar2;
  long lVar3;
  undefined1 local_1e4 [44];
  undefined2 local_1b8;
  undefined2 local_1b4;
  uint local_1ac;
  int local_1aa;
  undefined4 local_1a4;
  undefined2 local_190;
  uint local_18c;
  uint local_18a;
  undefined2 uStack_24;
  undefined2 uStack_22;
  undefined1 *puStack_20;
  
  FUN_1028_6e40();
  puStack_20 = local_1e4;
  uStack_22 = 0x1028;
  uStack_24 = 0xbf6f;
  FUN_1010_b08e();
  FUN_1008_2ba4();
  iVar1 = FUN_1008_88b2();
  if (iVar1 == 0) {
    FUN_1000_3dd2();
  }
  local_18c = local_18c | param_6;
  local_18a = local_18a | param_7;
  FUN_1008_2ba4();
  FUN_1008_2ba4();
  if ((param_3 == 0) && (param_4 == 0)) {
    lVar3 = FUN_1000_6746();
    while (lVar3 != 0) {
      FUN_1000_678a();
      FUN_1020_bd30();
    }
  }
  else {
    FUN_1008_0388();
    FUN_1020_bd30();
  }
  FUN_1008_2ba4();
  iVar1 = FUN_1008_88b2();
  if (iVar1 == 0) {
    FUN_1000_3dd2();
  }
  FUN_1010_9776();
  FUN_1010_9746();
  FUN_1010_970a();
  FUN_1010_9746();
  bVar2 = 0xfffe < local_1ac;
  local_1ac = local_1ac + 1;
  local_1aa = local_1aa + (uint)bVar2;
  local_1b4 = FUN_1000_4100();
  FUN_1018_0116();
  local_1b8 = FUN_1018_3966();
  local_190 = FUN_1000_4100();
  local_1a4 = FUN_1008_3122();
  iVar1 = FUN_1010_b29a();
  FUN_1008_320e();
  FUN_1008_2d28();
  FUN_1008_2d28();
  FUN_1008_2d28();
  FUN_1008_2d28();
  FUN_1010_b936();
  return iVar1 == 1;
}



// ==== 1020:c1e0  FUN_1020_c1e0 ====

void __stdcall16far FUN_1020_c1e0(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_79d0(param_1,param_2);
  return;
}



// ==== 1020:c25e  FUN_1020_c25e ====

undefined4 __stdcall16far FUN_1020_c25e(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1020_c1e0(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1020:c31e  FUN_1020_c31e ====

void __stdcall16far
FUN_1020_c31e(int param_1,int param_2,undefined2 param_3,char *param_4,undefined2 param_5,
             undefined2 param_6,undefined2 param_7)

{
  ulong uVar1;
  char *pcVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  char *pcVar6;
  undefined2 *puVar7;
  undefined2 *puVar8;
  char *pcVar9;
  char *pcVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  int iVar13;
  char *local_8;
  
  FUN_1028_6e40();
  iVar3 = LSTRLEN(0x1028,param_4);
  for (iVar13 = 0; iVar13 < param_1; iVar13 = iVar13 + 1) {
    piVar5 = (int *)(param_2 + iVar13 * 4);
    if ((*piVar5 != 0) || (piVar5[1] != 0)) {
      piVar5 = (int *)(param_2 + iVar13 * 4);
      iVar13 = piVar5[1];
      iVar3 = *piVar5;
      iVar4 = LSTRLEN(0x1080,iVar3);
      iVar3 = iVar3 + iVar4;
    }
  }
  _local_8 = (char *)CONCAT22(param_5,param_4);
  pcVar9 = (char *)FUN_1008_3122(param_6,param_7,iVar3 + 1);
  puVar8 = (undefined2 *)0x1008;
  while( true ) {
    pcVar2 = _local_8;
    pcVar10 = (char *)pcVar9;
    if (*_local_8 == '\0') break;
    pcVar6 = (char *)_local_8;
    uVar11 = (undefined2)((ulong)_local_8 >> 0x10);
    if (((*_local_8 == '%') && ('0' < pcVar6[1])) && (pcVar6[1] < ':')) {
      iVar3 = pcVar6[1] + -0x31;
      _local_8 = (char *)CONCAT22(uVar11,pcVar6 + 2);
      if (iVar3 < param_1) {
        piVar5 = (int *)(param_2 + iVar3 * 4);
        if ((*piVar5 != 0) || (piVar5[1] != 0)) {
          puVar7 = (undefined2 *)(param_2 + (int)((ulong)pcVar9 >> 0x10) * 4);
          uVar11 = puVar7[1];
          uVar12 = *puVar7;
          LSTRCPY(puVar8,uVar12,uVar11,pcVar10);
          iVar13 = 0x1080;
          iVar3 = FUN_1028_8234(uVar12,uVar11);
          pcVar9 = (char *)CONCAT22(uVar12,(char *)(iVar13 + iVar3));
          puVar8 = (undefined2 *)0x1028;
        }
      }
      else {
        uVar11 = 0x3716;
        FUN_1010_8ecc(0x3716,0x1000,iVar3);
        pcVar9 = (char *)CONCAT22(uVar11,(char *)((int)puVar8 + 1));
        *(undefined1 *)puVar8 = 0x3f;
        puVar8 = (undefined2 *)&DAT_1038_1010;
      }
    }
    else {
      uVar12 = 0xc49f;
      iVar3 = FUN_1008_8b26(*_local_8);
      if (iVar3 != 0) {
        _local_8 = (char *)CONCAT22(uVar11,pcVar6 + 1);
        *pcVar10 = *pcVar2;
        pcVar10 = pcVar10 + 1;
      }
      pcVar2 = _local_8;
      uVar1 = (ulong)_local_8 >> 0x10;
      _local_8 = (char *)CONCAT22((int)uVar1,local_8 + 1);
      pcVar9 = (char *)CONCAT22(uVar12,pcVar10 + 1);
      *pcVar10 = *pcVar2;
      puVar8 = (undefined2 *)0x1008;
    }
  }
  iVar13 = -0x3b17;
  iVar3 = FUN_1000_4100(param_6,param_7);
  FUN_1008_320e(param_6,param_7,iVar13 - iVar3);
  return;
}


