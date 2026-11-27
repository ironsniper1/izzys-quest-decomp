// Decompiled by Ghidra from AUTOIZZY.EXE, block Code2

// ==== 1008:0266  FUN_1008_0266 ====

undefined4 __stdcall16far FUN_1008_0266(void)

{
  FUN_1028_6e40();
  return 0x10380054;
}



// ==== 1008:0282  FUN_1008_0282 ====

undefined2 __stdcall16far FUN_1008_0282(undefined4 *param_1,int param_2,int param_3)

{
  int *piVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined4 uVar4;
  int iVar5;
  
  FUN_1028_6e40();
  if (((undefined4 *)param_1 == (undefined4 *)0x0) && (param_1._2_2_ == 0)) {
    FUN_1000_3dd2(0x26,0,0x1008);
  }
  puVar3 = (undefined2 *)&DAT_1038_1010;
  iVar2 = FUN_1010_7506(1,4,(undefined4 *)param_1,param_1._2_2_);
  if (iVar2 == 0) {
    puVar3 = (undefined2 *)0x1000;
    FUN_1000_3dd2(0x28,0,0x1008);
  }
  uVar4 = (*(code *)*(undefined2 *)(undefined2 *)*param_1)
                    (puVar3,(undefined4 *)param_1,param_1._2_2_);
  iVar2 = (int)((ulong)uVar4 >> 0x10);
  iVar5 = (int)uVar4;
  if ((param_2 == 0) && (param_3 == 0)) {
    FUN_1000_3dd2(0x2c,0,0x1008);
  }
  if ((iVar5 == 0) && (iVar2 == 0)) {
    FUN_1000_3dd2(0x2d,0,0x1008);
  }
  while( true ) {
    if ((iVar5 == 0) && (iVar2 == 0)) {
      return 0;
    }
    if ((iVar5 == param_2) && (iVar2 == param_3)) break;
    piVar1 = (int *)(iVar5 + 0xc);
    iVar2 = *(int *)(iVar5 + 0xe);
    iVar5 = *piVar1;
  }
  return 1;
}



// ==== 1008:0388  FUN_1008_0388 ====

void __stdcall16far
FUN_1008_0388(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined4 *param_4)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined4 uVar5;
  undefined4 *puVar6;
  undefined4 *puVar7;
  
  FUN_1028_6e40();
  if (((undefined4 *)param_4 == (undefined4 *)0x0) && (param_4._2_2_ == 0)) {
    FUN_1010_8ecc(0x5b4,0x1000);
    FUN_1000_3dd2(param_1,param_2,param_3);
  }
  else {
    iVar2 = FUN_1010_7506(1,4,(undefined4 *)param_4,param_4._2_2_);
    if (iVar2 == 0) {
      FUN_1010_8ecc(0x5da,0x1000);
      FUN_1000_3dd2(param_1,param_2,param_3);
    }
    else {
      iVar2 = FUN_1010_7506(0,4,*(undefined2 *)param_4,
                            *(undefined2 *)((int)(undefined4 *)param_4 + 2));
      if (iVar2 == 0) {
        FUN_1010_8ecc(0x604,0x1000);
        FUN_1000_3dd2(param_1,param_2,param_3);
      }
      else {
        uVar4 = (undefined2)((ulong)*param_4 >> 0x10);
        puVar3 = (undefined2 *)(undefined2 *)*param_4;
        puVar6 = (undefined4 *)param_4;
        iVar2 = param_4._2_2_;
        puVar7 = (undefined4 *)param_4;
        uVar5 = (*(code *)*puVar3)((undefined2 *)&DAT_1038_1010,(undefined4 *)param_4,param_4._2_2_,
                                   (undefined4 *)param_4,param_4._2_2_);
        iVar2 = FUN_1010_7506(1,*(undefined2 *)((int)uVar5 + 4),puVar6,iVar2);
        if (iVar2 == 0) {
          FUN_1010_8ecc(0x634,0x1000,puVar7,puVar3,uVar4);
          FUN_1000_3dd2(param_1,param_2,param_3);
        }
        else {
          puVar1 = (undefined2 *)((int)*param_4 + 0xc);
          (*(code *)*puVar1)((undefined2 *)&DAT_1038_1010,(undefined4 *)param_4,param_4._2_2_);
        }
      }
    }
  }
  return;
}



// ==== 1008:049a  FUN_1008_049a ====

undefined2 __stdcall16far FUN_1008_049a(int param_1,int param_2)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if ((param_1 == 0) && (param_2 == 0)) {
    uVar1 = FUN_1000_3dd2(99,0,0x1008);
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1008:04d6  FUN_1008_04d6 ====

void __stdcall16far FUN_1008_04d6(undefined4 *param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 *puVar1;
  undefined2 uVar2;
  undefined2 *puVar3;
  undefined4 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined4 *)param_1;
  puVar3 = (undefined2 *)(*(code *)*(undefined2 *)(undefined2 *)*param_1)(0x1028,puVar1,uVar2);
  uVar6 = ((undefined2 *)puVar3)[1];
  uVar5 = *puVar3;
  uVar4 = FUN_1000_388c(param_2,param_3,0x65e,0x1000);
  FUN_1000_388c(uVar4,uVar5,uVar6);
  uVar4 = FUN_1000_388c(param_2,param_3,0x662,0x1000);
  FUN_1000_3c0e(uVar4,puVar1,uVar2);
  FUN_1000_388c(param_2,param_3,0x668,0x1000);
  return;
}



// ==== 1008:0550  FUN_1008_0550 ====

undefined4 __stdcall16far FUN_1008_0550(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int unaff_SS;
  undefined4 uVar5;
  undefined1 local_24 [10];
  undefined1 local_1a [6];
  undefined2 uStack_14;
  undefined2 uStack_12;
  int iStack_10;
  undefined2 *puStack_e;
  undefined2 *puStack_c;
  undefined1 *puStack_a;
  int iVar6;
  
  FUN_1028_6e40();
  iVar6 = 0;
  puStack_a = (undefined1 *)0x1028;
  puStack_c = (undefined2 *)0x570;
  FUN_1010_6e90();
  puStack_a = local_1a;
  puStack_c = (undefined2 *)&DAT_1038_1010;
  uVar4 = 0x1080;
  puStack_e = (undefined2 *)0x57c;
  uVar5 = CATCH();
  iVar2 = (int)((ulong)uVar5 >> 0x10);
  if ((int)uVar5 == 0) {
    uVar3 = (undefined2)((ulong)param_1 >> 0x10);
    puStack_a = (undefined1 *)*(undefined2 *)((int)param_1 + 4);
    puStack_c = (undefined2 *)0x1080;
    puStack_e = (undefined2 *)0x591;
    unaff_SS = FUN_1008_099a();
    uStack_12 = 0x1008;
    uVar4 = 0x1008;
    uStack_14 = 0x5ab;
    iStack_10 = (int)param_1;
    puStack_e = (undefined2 *)uVar3;
    puStack_c = (undefined2 *)unaff_SS;
    puStack_a = (undefined1 *)iVar2;
    iVar1 = FUN_1008_0626();
    iVar6 = iVar2;
    if (iVar1 != 0) {
      puStack_a = local_24;
      puStack_c = (undefined2 *)0x1008;
      puStack_e = (undefined2 *)0x5c8;
      FUN_1000_057a();
      goto LAB_1008_0620;
    }
  }
  puStack_a = local_24;
  puStack_e = (undefined2 *)0x5e9;
  puStack_c = (undefined2 *)uVar4;
  FUN_1000_057a();
  puStack_a = (undefined1 *)0x1000;
  puStack_c = (undefined2 *)0x66a;
  puStack_e = (undefined2 *)0x1000;
  iStack_10 = 0x5f4;
  FUN_1010_8ecc();
  if ((unaff_SS != 0) || (iVar6 != 0)) {
    puStack_e = (undefined2 *)&DAT_1038_1010;
    iStack_10 = 0x614;
    puStack_c = (undefined2 *)unaff_SS;
    puStack_a = (undefined1 *)iVar6;
    FUN_1008_0aa6();
  }
  unaff_SS = 0;
  iVar2 = 0;
LAB_1008_0620:
  return CONCAT22(iVar2,unaff_SS);
}



// ==== 1008:0626  FUN_1008_0626 ====

undefined2 __stdcall16far FUN_1008_0626(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  undefined2 *puVar4;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined2 *)param_1;
  puVar4 = (undefined2 *)&DAT_1038_1010;
  iVar1 = FUN_1010_7506(1,puVar2[2],param_2,param_3);
  if (iVar1 == 0) {
    puVar4 = (undefined2 *)0x1000;
    FUN_1000_3dd2(0x8e,0,0x1008);
  }
  if ((puVar2[4] == 0) && (puVar2[5] == 0)) {
    FUN_1010_8ecc(0x698,0x1000,*param_1,puVar2[1]);
    uVar3 = 0;
  }
  else {
    (*(code *)puVar2[4])(puVar4,param_2,param_3);
    uVar3 = 1;
  }
  return uVar3;
}



// ==== 1008:06b6  FUN_1008_06b6 ====

bool __stdcall16far FUN_1008_06b6(undefined4 *param_1)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (*(code *)*(undefined2 *)(undefined2 *)*param_1)
                    (0x1028,(undefined4 *)param_1,(int)((ulong)param_1 >> 0x10));
  return *(int *)((int)uVar1 + 6) != -1;
}



// ==== 1008:06f4  FUN_1008_06f4 ====

undefined2 __stdcall16far FUN_1008_06f4(undefined2 param_1,undefined4 param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2;
  if ((*(int *)(iVar1 + 0x10) != 0) || (*(int *)(iVar1 + 0x12) != 0)) {
    FUN_1000_3dd2(0xb0,0,0x1008);
  }
  *(undefined2 *)(iVar1 + 0x10) = DAT_1038_0068;
  *(undefined2 *)(iVar1 + 0x12) = DAT_1038_006a;
  DAT_1038_0068 = iVar1;
  DAT_1038_006a = uVar2;
  return param_1;
}



// ==== 1008:07b8  FUN_1008_07b8 ====

undefined2 __cdecl16far FUN_1008_07b8(void)

{
  FUN_1028_6e40();
  FUN_1010_732e();
  return 0;
}



// ==== 1008:07d4  FUN_1008_07d4 ====

bool __cdecl16far FUN_1008_07d4(void)

{
  int iVar1;
  
  FUN_1028_6e40();
  _AFX_VERSION();
  iVar1 = FUN_1010_8e40();
  if (iVar1 != 0) {
    FUN_1028_8192(0x7b8,0x1008);
  }
  return iVar1 != 0;
}



// ==== 1008:08c4  FUN_1008_08c4 ====

undefined2 * __cdecl16far
FUN_1008_08c4(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  
  FUN_1028_6e40();
  if (((DAT_1038_00c6 & 4) != 0) && (iVar1 = FUN_1008_10c0(), iVar1 == 0)) {
    FUN_1000_3dd2(0x3d,0x14,0x1008);
  }
  puVar2 = (undefined2 *)FUN_1008_0c3c(param_4,param_2,param_3,0,param_1);
  puVar3 = (undefined2 *)puVar2;
  if (puVar2 == (undefined2 *)0x0) {
    FUN_1010_8ecc(0x7ea,0x1000,param_1);
    puVar3 = (undefined2 *)&DAT_1038_1010;
    FUN_1010_732e();
  }
  return puVar3;
}



// ==== 1008:094c  FUN_1008_094c ====

void __cdecl16far FUN_1008_094c(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  
  FUN_1028_6e40();
  if (((DAT_1038_00c6 & 4) != 0) && (iVar1 = FUN_1008_10c0(), iVar1 == 0)) {
    FUN_1000_3dd2(0x4e,0x14,0x1008);
  }
  FUN_1008_0eac(0,param_1,param_2);
  return;
}



// ==== 1008:099a  FUN_1008_099a ====

undefined2 * __cdecl16far FUN_1008_099a(undefined2 param_1)

{
  int iVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  
  FUN_1028_6e40();
  if (((DAT_1038_00c6 & 4) != 0) && (iVar1 = FUN_1008_10c0(), iVar1 == 0)) {
    FUN_1000_3dd2(0x57,0x14,0x1008);
  }
  puVar2 = (undefined2 *)FUN_1008_0c3c(0,0,0,1,param_1);
  puVar3 = (undefined2 *)puVar2;
  if (puVar2 == (undefined2 *)0x0) {
    FUN_1010_8ecc(0x81a,0x1000,param_1);
    puVar3 = (undefined2 *)&DAT_1038_1010;
    FUN_1010_732e();
  }
  return puVar3;
}



// ==== 1008:0a1e  FUN_1008_0a1e ====

undefined2 * __cdecl16far
FUN_1008_0a1e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  
  FUN_1028_6e40();
  if (((DAT_1038_00c6 & 4) != 0) && (iVar1 = FUN_1008_10c0(), iVar1 == 0)) {
    FUN_1000_3dd2(0x69,0x14,0x1008);
  }
  puVar2 = (undefined2 *)FUN_1008_0c3c(param_4,param_2,param_3,1,param_1);
  puVar3 = (undefined2 *)puVar2;
  if (puVar2 == (undefined2 *)0x0) {
    FUN_1010_8ecc(0x852,0x1000,param_1);
    puVar3 = (undefined2 *)&DAT_1038_1010;
    FUN_1010_732e();
  }
  return puVar3;
}



// ==== 1008:0aa6  FUN_1008_0aa6 ====

void __cdecl16far FUN_1008_0aa6(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  
  FUN_1028_6e40();
  if (((DAT_1038_00c6 & 4) != 0) && (iVar1 = FUN_1008_10c0(), iVar1 == 0)) {
    FUN_1000_3dd2(0x7a,0x14,0x1008);
  }
  FUN_1008_0eac(1,param_1,param_2);
  return;
}



// ==== 1008:0af4  FUN_1008_0af4 ====

undefined2 __stdcall16far FUN_1008_0af4(void)

{
  FUN_1028_6e40();
  return 1;
}



// ==== 1008:0b0e  FUN_1008_0b0e ====

undefined4 __stdcall16far FUN_1008_0b0e(undefined2 param_1,undefined2 param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = DAT_1038_00cc;
  uVar1 = DAT_1038_00ca;
  DAT_1038_00ca = param_1;
  DAT_1038_00cc = param_2;
  return CONCAT22(uVar2,uVar1);
}



// ==== 1008:0b44  FUN_1008_0b44 ====

undefined2 __stdcall16far FUN_1008_0b44(undefined2 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = DAT_1038_00c8;
  DAT_1038_00c8 = param_1;
  return uVar1;
}



// ==== 1008:0bf2  FUN_1008_0bf2 ====

void __stdcall16far FUN_1008_0bf2(undefined2 param_1,undefined2 param_2)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = CONCAT22(DAT_1038_00d4,DAT_1038_00d2);
  if ((DAT_1038_00d2 == 0) && (uVar1 = CONCAT22(DAT_1038_00d4,DAT_1038_00d2), DAT_1038_00d4 == 0)) {
    uVar1 = FUN_1008_0b0e(0xb9c,0x1008);
  }
  DAT_1038_00d4 = (int)((ulong)uVar1 >> 0x10);
  DAT_1038_00d2 = (int)uVar1;
  DAT_1038_00ce = param_1;
  DAT_1038_00d0 = param_2;
  return;
}



// ==== 1008:0c3c  FUN_1008_0c3c ====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2
FUN_1008_0c3c(undefined2 param_1,undefined2 param_2,undefined2 param_3,int param_4,uint param_5)

{
  code *pcVar1;
  undefined2 *puVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined2 *puVar6;
  int iVar7;
  undefined2 uVar8;
  bool bVar9;
  undefined4 uVar10;
  undefined2 uVar11;
  int iVar12;
  undefined2 *puVar13;
  
  uVar8 = 0x1028;
  FUN_1028_6e40();
  if (param_5 == 0) {
    uVar8 = 0x1000;
    FUN_1000_3dd2(0x115,0x14,0x1008);
  }
  if (DAT_1038_00c8 == 0) {
    uVar4 = 0;
    iVar7 = 0;
  }
  else {
    uVar4 = DAT_1038_00d6 + 1;
    iVar7 = DAT_1038_00d8 + (uint)(0xfffe < DAT_1038_00d6);
    DAT_1038_00d6 = uVar4;
    DAT_1038_00d8 = iVar7;
  }
  if ((uVar4 == DAT_1038_00de) && (iVar7 == DAT_1038_00e0)) {
    pcVar1 = (code *)swi(3);
    uVar8 = (*pcVar1)();
    return uVar8;
  }
  iVar7 = param_4;
  iVar12 = param_4;
  iVar5 = (*DAT_1038_00ca)(uVar8,param_4,param_4,param_4,param_5);
  if (iVar5 == 0) {
    FUN_1010_8ecc(0x8e0,0x1000,param_2,param_3,param_1);
    uVar8 = 0;
  }
  else if ((DAT_1038_00c6 & 1) == 0) {
    uVar8 = FUN_1028_7e41(param_5);
  }
  else {
    if (0xffe1 < param_5) {
      FUN_1010_8ecc(0x91a,0x1000,param_5);
      FUN_1010_8ecc(0x950,0x1000);
      FUN_1010_732e();
    }
    bVar9 = CARRY2(DAT_1038_116c,param_5);
    DAT_1038_116c = DAT_1038_116c + param_5;
    DAT_1038_116e = DAT_1038_116e + (uint)bVar9;
    bVar9 = CARRY2(DAT_1038_1170,param_5);
    DAT_1038_1170 = DAT_1038_1170 + param_5;
    DAT_1038_1172 = DAT_1038_1172 + (uint)bVar9;
    if ((DAT_1038_1176 <= DAT_1038_1172) &&
       ((DAT_1038_1176 < DAT_1038_1172 || (DAT_1038_1174 < DAT_1038_1170)))) {
      DAT_1038_1174 = DAT_1038_1170;
      DAT_1038_1176 = DAT_1038_1172;
    }
    iVar5 = DAT_1038_1176;
    puVar6 = (undefined2 *)FUN_1028_7e41(param_5 + 0x1e);
    puVar13 = (undefined2 *)CONCAT22(iVar5,puVar6);
    if ((puVar6 == (undefined2 *)0x0) && (iVar5 == 0)) {
      uVar8 = 0;
    }
    else {
      puVar2 = DAT_1038_00da;
      iVar3 = DAT_1038_00dc;
      if ((DAT_1038_00da != (undefined2 *)0x0) || (DAT_1038_00dc != 0)) {
        DAT_1038_00da[2] = puVar6;
        puVar2[3] = iVar5;
      }
      uVar8 = DAT_1038_00dc;
      *puVar13 = DAT_1038_00da;
      puVar6[1] = uVar8;
      puVar6[2] = 0;
      puVar6[3] = 0;
      puVar6[4] = param_2;
      puVar6[5] = param_3;
      puVar6[6] = param_1;
      puVar6[7] = param_5;
      if (param_4 == 0) {
        uVar8 = 2;
      }
      else {
        uVar8 = 1;
      }
      puVar6[8] = uVar8;
      puVar6[9] = iVar7;
      puVar6[10] = iVar12;
      FUN_1028_9c4e(puVar6 + 0xb,iVar5,0xfd,4);
      uVar11 = 4;
      uVar8 = 0xfd;
      uVar10 = FUN_1008_1d08((undefined2 *)puVar13,(int)((ulong)puVar13 >> 0x10));
      FUN_1028_9c4e((int)uVar10 + param_5,(int)((ulong)uVar10 >> 0x10),uVar8,uVar11);
      uVar8 = 0xcd;
      uVar10 = FUN_1008_1d08((undefined2 *)puVar13,(int)((ulong)puVar13 >> 0x10));
      FUN_1028_9c4e(uVar10,uVar8,param_5);
      _DAT_1038_00da = puVar13;
      uVar8 = FUN_1008_1d08((undefined2 *)_DAT_1038_00da,(int)((ulong)_DAT_1038_00da >> 0x10));
    }
  }
  return uVar8;
}



// ==== 1008:0eac  FUN_1008_0eac ====

void FUN_1008_0eac(int param_1,int param_2,int param_3)

{
  int iVar1;
  int *piVar2;
  int iVar3;
  int *piVar4;
  int iVar5;
  bool bVar6;
  undefined4 uVar7;
  undefined2 uVar8;
  int *piVar9;
  
  FUN_1028_6e40();
  if ((param_2 != 0) || (param_3 != 0)) {
    if ((DAT_1038_00c6 & 1) == 0) {
      FUN_1028_7e20(param_2,param_3);
    }
    else {
      piVar9 = (int *)CONCAT22(param_3,(int *)(param_2 + -0x1a));
      if (param_1 == 0) {
        iVar3 = 2;
      }
      else {
        iVar3 = 1;
      }
      if (*(int *)(param_2 + -10) != iVar3) {
        piVar9 = (int *)CONCAT22(param_3,(int *)0x1008);
        FUN_1000_3dd2(0x16b,0x14,0x1008);
      }
      iVar3 = (int)((ulong)piVar9 >> 0x10);
      piVar4 = (int *)piVar9;
      bVar6 = DAT_1038_1170 < (uint)piVar4[7];
      DAT_1038_1170 = DAT_1038_1170 - piVar4[7];
      DAT_1038_1172 = DAT_1038_1172 - (uint)bVar6;
      piVar4[8] = 0;
      if ((DAT_1038_00c6 & 2) == 0) {
        if ((*piVar9 != 0) || (piVar4[1] != 0)) {
          iVar1 = piVar4[3];
          uVar8 = (undefined2)((ulong)*(undefined4 *)piVar9 >> 0x10);
          iVar5 = (int)*(undefined4 *)piVar9;
          *(int *)(iVar5 + 4) = piVar4[2];
          *(int *)(iVar5 + 6) = iVar1;
        }
        if ((piVar4[2] == 0) && (piVar4[3] == 0)) {
          if ((DAT_1038_00da != piVar4) || (DAT_1038_00dc != iVar3)) {
            piVar9 = (int *)CONCAT22(iVar3,(int *)0x1008);
            FUN_1000_3dd2(0x17f,0x14,0x1008);
          }
          DAT_1038_00da = (int *)*piVar9;
          DAT_1038_00dc = ((int *)piVar9)[1];
        }
        else {
          iVar1 = piVar4[1];
          piVar2 = *(int **)(piVar4 + 2);
          *piVar2 = *piVar9;
          ((int *)piVar2)[1] = iVar1;
        }
        uVar8 = (undefined2)((ulong)piVar9 >> 0x10);
        FUN_1028_9c4e(((int *)piVar9)[7] + 0x1e,uVar8,0xdd);
        FUN_1028_7e20(uVar8);
      }
      else {
        uVar8 = 0xdd;
        uVar7 = FUN_1008_1d08(piVar4[7],iVar3);
        FUN_1028_9c4e(uVar7,uVar8);
      }
    }
  }
  return;
}



// ==== 1008:104c  FUN_1008_104c ====

undefined2 __cdecl16far FUN_1008_104c(byte *param_1,uint param_2,int param_3)

{
  int iVar1;
  byte *pbVar2;
  byte *pbVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  uVar4 = 1;
  while (pbVar3 = param_1, iVar1 = param_3 + -1, param_3 != 0) {
    pbVar2 = (byte *)param_1;
    param_1 = (byte *)CONCAT22(param_1._2_2_,(byte *)param_1 + 1);
    param_3 = iVar1;
    if (*pbVar3 != param_2) {
      FUN_1010_8ecc(0x976,0x1000,pbVar2,param_1._2_2_,*pbVar3,param_2);
      uVar4 = 0;
    }
  }
  return uVar4;
}



// ==== 1008:10c0  FUN_1008_10c0 ====

undefined2 __cdecl16far FUN_1008_10c0(void)

{
  int iVar1;
  int *piVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  int *piVar8;
  undefined2 uVar9;
  
  FUN_1028_6e40();
  if ((DAT_1038_00c6 & 1) == 0) {
    uVar7 = 1;
  }
  else {
    uVar7 = 1;
    iVar1 = DAT_1038_00da;
    iVar5 = DAT_1038_00dc;
    while ((iVar1 != 0 || (iVar5 != 0))) {
      iVar1 = FUN_1008_104c(0x1a,iVar5,0xfd);
      if (iVar1 == 0) {
        uVar3 = 0x1008;
        uVar7 = 0x1190;
        uVar4 = FUN_1008_1d08(iVar5,iVar5);
        FUN_1010_8ecc(0x9ae,0x1000,uVar7,uVar3,uVar4);
      }
      piVar8 = (int *)CONCAT22(iVar5,(int *)0x4);
      uVar7 = 0xfd;
      uVar4 = FUN_1008_1d08(4,iVar5);
      iVar5 = 0x1008;
      iVar1 = FUN_1008_104c((int)uVar4 + ((int *)piVar8)[7],(int)((ulong)uVar4 >> 0x10));
      if (iVar1 == 0) {
        uVar9 = (undefined2)((ulong)piVar8 >> 0x10);
        uVar6 = 0x1008;
        uVar3 = 0x11e1;
        uVar4 = FUN_1008_1d08(uVar9,uVar9);
        uVar7 = (undefined2)uVar4;
        piVar8 = (int *)CONCAT22(uVar9,(int *)((ulong)uVar4 >> 0x10));
        FUN_1010_8ecc(0x9d2,0x1000,uVar3,uVar6);
        iVar5 = 0;
      }
      uVar3 = (undefined2)((ulong)piVar8 >> 0x10);
      if (((int *)piVar8)[8] == 0) {
        piVar2 = (int *)((int *)piVar8)[7];
        piVar8 = (int *)CONCAT22(uVar3,piVar2);
        uVar7 = 0xdd;
        uVar4 = FUN_1008_1d08(piVar2,uVar3);
        iVar5 = 0x1008;
        iVar1 = FUN_1008_104c(uVar4);
        if (iVar1 == 0) {
          uVar3 = (undefined2)((ulong)piVar8 >> 0x10);
          uVar4 = FUN_1008_1d08(uVar3,uVar3);
          uVar7 = (undefined2)uVar4;
          piVar8 = (int *)CONCAT22(uVar3,(int *)((ulong)uVar4 >> 0x10));
          FUN_1010_8ecc(0x9f6,0x1000);
          iVar5 = 0;
        }
      }
      if (iVar5 == 0) {
        uVar7 = (undefined2)((ulong)piVar8 >> 0x10);
        piVar2 = (int *)piVar8;
        if ((piVar2[4] != 0) || (piVar2[5] != 0)) {
          piVar2 = (int *)piVar2[6];
          piVar8 = (int *)CONCAT22(uVar7,piVar2);
          iVar1 = piVar2[4];
          FUN_1010_8ecc(0xa1e,0x1000,iVar1,iVar1,iVar1,piVar2[5]);
        }
        uVar7 = (undefined2)((ulong)piVar8 >> 0x10);
        piVar2 = (int *)piVar8;
        piVar8 = (int *)CONCAT22(uVar7,(int *)piVar2[7]);
        uVar4 = FUN_1008_1d08((int *)piVar2[7],uVar7);
        FUN_1010_8ecc(0xa3e,0x1000,(int)uVar4,(int)uVar4,uVar4);
        uVar7 = 0;
      }
      iVar1 = *piVar8;
      iVar5 = ((int *)piVar8)[1];
    }
  }
  return uVar7;
}



// ==== 1008:12d0  FUN_1008_12d0 ====

undefined2 __stdcall16far
FUN_1008_12d0(undefined2 *param_1,int param_2,undefined2 param_3,int param_4)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  
  FUN_1028_6e40();
  if ((DAT_1038_00c6 & 1) == 0) {
    if (((undefined2 *)param_1 != (undefined2 *)0x0) || (param_1._2_2_ != 0)) {
      *param_1 = 0;
      ((undefined2 *)param_1)[1] = 0;
    }
    uVar2 = FUN_1010_7506(1,param_2,param_3,param_4);
  }
  else {
    iVar3 = param_4;
    iVar1 = FUN_1010_7506(1,0x1a,param_4,param_4);
    if ((iVar1 == 0) ||
       ((((*(int *)(iVar3 + 0x10) != 1 && (*(int *)(iVar3 + 0x10) != 2)) ||
         (iVar3 = param_4, iVar1 = FUN_1010_7506(1,param_2,param_3,param_4), iVar1 == 0)) ||
        (*(int *)(iVar3 + 0xe) != param_2)))) {
      uVar2 = 0;
    }
    else {
      if (((undefined2 *)param_1 != (undefined2 *)0x0) || (param_1._2_2_ != 0)) {
        uVar2 = *(undefined2 *)(iVar3 + 0x14);
        *param_1 = *(undefined2 *)(iVar3 + 0x12);
        ((undefined2 *)param_1)[1] = uVar2;
      }
      uVar2 = 1;
    }
  }
  return uVar2;
}



// ==== 1008:13c0  FUN_1008_13c0 ====

undefined2 * __stdcall16far FUN_1008_13c0(undefined2 *param_1)

{
  FUN_1028_6e40();
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  return param_1;
}



// ==== 1008:13ea  FUN_1008_13ea ====

undefined2 __stdcall16far FUN_1008_13ea(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  uint *puVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  int iVar6;
  uint *puVar7;
  int *piVar8;
  undefined2 local_8;
  int iVar9;
  
  FUN_1028_6e40();
  local_8 = 0;
  iVar9 = 0;
  while( true ) {
    if (2 < iVar9) break;
    puVar7 = (uint *)((int)param_2 + 0x10 + iVar9 * 4);
    uVar2 = *puVar7;
    uVar3 = puVar7[1];
    puVar7 = (uint *)((int)param_3 + 0x10 + iVar9 * 4);
    puVar1 = puVar7;
    uVar4 = *puVar1;
    uVar5 = puVar7[1];
    piVar8 = (int *)((int)param_1 + 0x10 + iVar9 * 4);
    *piVar8 = uVar2 - *puVar1;
    piVar8[1] = (uVar3 - uVar5) - (uint)(uVar2 < uVar4);
    puVar7 = (uint *)((int)param_2 + 4 + iVar9 * 4);
    uVar2 = *puVar7;
    uVar3 = puVar7[1];
    puVar7 = (uint *)((int)param_3 + 4 + iVar9 * 4);
    puVar1 = puVar7;
    uVar4 = *puVar1;
    uVar5 = puVar7[1];
    piVar8 = (int *)((int)param_1 + 4 + iVar9 * 4);
    *piVar8 = uVar2 - *puVar1;
    piVar8[1] = (uVar3 - uVar5) - (uint)(uVar2 < uVar4);
    piVar8 = (int *)((int)param_1 + 0x10 + iVar9 * 4);
    if (((((*piVar8 != 0) || (piVar8[1] != 0)) ||
         (piVar8 = (int *)((int)param_1 + 4 + iVar9 * 4), *piVar8 != 0)) || (piVar8[1] != 0)) &&
       (iVar9 != 0)) {
      local_8 = 1;
    }
    iVar9 = iVar9 + 1;
  }
  uVar2 = *(uint *)((int)param_2 + 0x1c);
  iVar9 = *(int *)((int)param_2 + 0x1e);
  uVar3 = *(uint *)((int)param_3 + 0x1c);
  iVar6 = *(int *)((int)param_3 + 0x1e);
  *(int *)((int)param_1 + 0x1c) = uVar2 - *(uint *)((int)param_3 + 0x1c);
  *(int *)((int)param_1 + 0x1e) = (iVar9 - iVar6) - (uint)(uVar2 < uVar3);
  uVar2 = *(uint *)((int)param_2 + 0x20);
  iVar9 = *(int *)((int)param_2 + 0x22);
  uVar3 = *(uint *)((int)param_3 + 0x20);
  iVar6 = *(int *)((int)param_3 + 0x22);
  *(int *)((int)param_1 + 0x20) = uVar2 - *(uint *)((int)param_3 + 0x20);
  *(int *)((int)param_1 + 0x22) = (iVar9 - iVar6) - (uint)(uVar2 < uVar3);
  return local_8;
}



// ==== 1008:1628  FUN_1008_1628 ====

void __stdcall16far FUN_1008_1628(undefined2 *param_1)

{
  uint *puVar1;
  uint uVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 *puVar5;
  undefined2 *puVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 *local_8;
  undefined2 *puVar9;
  
  FUN_1028_6e40();
  uVar4 = DAT_1038_00dc;
  if ((DAT_1038_00c6 & 1) != 0) {
    uVar7 = (undefined2)((ulong)param_1 >> 0x10);
    puVar6 = (undefined2 *)param_1;
    *param_1 = DAT_1038_00da;
    puVar6[1] = uVar4;
    for (iVar8 = 0; iVar8 < 3; iVar8 = iVar8 + 1) {
      puVar6[iVar8 * 2 + 8] = 0;
      (puVar6 + iVar8 * 2 + 8)[1] = 0;
      puVar6[iVar8 * 2 + 2] = 0;
      (puVar6 + iVar8 * 2 + 2)[1] = 0;
    }
    _local_8 = (undefined2 *)CONCAT22(DAT_1038_00dc,DAT_1038_00da);
    while( true ) {
      puVar5 = _local_8;
      uVar4 = DAT_1038_1176;
      puVar9 = (undefined2 *)((ulong)_local_8 >> 0x10);
      if ((local_8 == (undefined2 *)0x0) && (puVar9 == (undefined2 *)0x0)) break;
      if ((local_8[9] != 0) || (local_8[10] != 0)) {
        if (((int)local_8[8] < 0) || (2 < (int)local_8[8])) {
          _local_8 = (undefined2 *)CONCAT22(puVar9,puVar9);
          FUN_1010_8ecc(0xac2,0x1000,puVar9);
          puVar5 = _local_8;
        }
        else {
          iVar8 = local_8[8];
          puVar1 = puVar6 + iVar8 * 2 + 2;
          uVar2 = *puVar1;
          *puVar1 = *puVar1 + 1;
          puVar1 = puVar6 + iVar8 * 2 + 2 + 1;
          *puVar1 = *puVar1 + (uint)(0xfffe < uVar2);
          uVar3 = local_8[7];
          iVar8 = local_8[8];
          puVar1 = puVar6 + iVar8 * 2 + 8;
          uVar2 = *puVar1;
          *puVar1 = *puVar1 + uVar3;
          puVar1 = puVar6 + iVar8 * 2 + 8 + 1;
          *puVar1 = *puVar1 + (uint)CARRY2(uVar2,uVar3);
        }
      }
      _local_8 = puVar5;
      _local_8 = (undefined2 *)CONCAT22(((undefined2 *)_local_8)[1],(undefined2 *)*_local_8);
    }
    puVar6[0xe] = DAT_1038_1174;
    puVar6[0xf] = uVar4;
    uVar4 = DAT_1038_116e;
    puVar6[0x10] = DAT_1038_116c;
    puVar6[0x11] = uVar4;
  }
  return;
}



// ==== 1008:17c6  FUN_1008_17c6 ====

void __stdcall16far FUN_1008_17c6(undefined2 *param_1)

{
  int iVar1;
  undefined2 *unaff_SS;
  undefined4 *local_110;
  undefined1 local_10c [240];
  undefined2 uStack_1c;
  undefined2 uStack_1a;
  undefined1 *puStack_18;
  undefined2 *local_c;
  undefined1 *local_a;
  undefined2 *puVar2;
  undefined1 *puVar4;
  undefined2 *puVar3;
  
  FUN_1028_6e40();
  if ((DAT_1038_00c6 & 1) == 0) {
    FUN_1010_8ecc();
  }
  else {
    FUN_1010_8ecc();
    local_c = (undefined2 *)*param_1;
    local_a = (undefined1 *)((undefined2 *)param_1)[1];
    puVar3 = (undefined2 *)CONCAT22(DAT_1038_00dc,DAT_1038_00da);
    while( true ) {
      puVar2 = (undefined2 *)puVar3;
      puVar4 = (undefined1 *)((ulong)puVar3 >> 0x10);
      if (((puVar2 == (undefined2 *)0x0) && (puVar4 == (undefined1 *)0x0)) ||
         ((puVar2 == local_c && (puVar4 == local_a)))) break;
      if ((puVar2[9] != 0) || (puVar2[10] != 0)) {
        if (puVar2[8] == 1) {
          local_110 = (undefined4 *)FUN_1008_1d08();
          iVar1 = *(int *)(puVar4 + 0x14);
          FUN_1010_8ecc();
          if ((*(int *)(iVar1 + 8) != 0) || (*(int *)(iVar1 + 10) != 0)) {
            iVar1 = FUN_1010_7506();
            if (iVar1 == 0) {
              FUN_1028_8448();
            }
            else {
              puStack_18 = (undefined1 *)0x1923;
              FUN_1028_8448();
            }
            FUN_1000_388c();
          }
          iVar1 = FUN_1010_7506();
          if (iVar1 != 0) {
            (*(code *)*(undefined2 *)(undefined2 *)*local_110)();
            iVar1 = FUN_1010_7506();
            if (iVar1 != 0) {
              iVar1 = FUN_1000_574e();
              if (iVar1 < 1) {
                FUN_1008_1d08();
                (*(code *)*(undefined2 *)(undefined2 *)*local_110)();
                puStack_18 = local_10c;
                uStack_1a = 0x1008;
                uStack_1c = 0x1a53;
                FUN_1028_8448();
                local_a = local_10c;
                puVar3 = (undefined2 *)CONCAT22(puVar4,unaff_SS);
                local_c = DAT_1038_1162;
                FUN_1000_388c();
              }
              else {
                puVar3 = (undefined2 *)((int)*local_110 + 0x10);
                (*(code *)*puVar3)();
                puVar3 = (undefined2 *)CONCAT22(puVar4,(undefined2 *)0x1028);
                local_a = (undefined1 *)0xa62e;
                local_c = DAT_1038_1162;
                FUN_1000_388c();
              }
              goto LAB_1008_1820;
            }
          }
          FUN_1008_1d08();
          puStack_18 = (undefined1 *)0x19b2;
          FUN_1028_8448();
          local_a = local_10c;
          puVar3 = (undefined2 *)CONCAT22(puVar4,unaff_SS);
          local_c = DAT_1038_1162;
          FUN_1000_388c();
        }
        else if (puVar2[8] == 2) {
          iVar1 = puVar2[10];
          FUN_1010_8ecc();
          if ((*(int *)(iVar1 + 8) != 0) || (*(int *)(iVar1 + 10) != 0)) {
            iVar1 = FUN_1010_7506();
            if (iVar1 == 0) {
              FUN_1028_8448();
            }
            else {
              puStack_18 = (undefined1 *)0x1b0c;
              FUN_1028_8448();
            }
            FUN_1000_388c();
          }
          FUN_1008_1d08();
          puStack_18 = (undefined1 *)0x1b4b;
          FUN_1028_8448();
          local_a = local_10c;
          puVar3 = (undefined2 *)CONCAT22(puVar4,unaff_SS);
          local_c = DAT_1038_1162;
          FUN_1000_388c();
        }
      }
LAB_1008_1820:
      puVar3 = (undefined2 *)CONCAT22(((undefined2 *)puVar3)[1],(undefined2 *)*puVar3);
    }
    FUN_1010_8ecc();
  }
  return;
}



// ==== 1008:1c24  FUN_1008_1c24 ====

void __stdcall16far FUN_1008_1c24(void)

{
  undefined1 local_4c [36];
  undefined1 local_28 [8];
  int local_20;
  int local_1e;
  int local_1c;
  int local_1a;
  undefined2 uStack_10;
  undefined2 *puStack_e;
  undefined2 uStack_c;
  undefined1 *puStack_a;
  
  FUN_1028_6e40();
  puStack_a = local_28;
  uStack_c = 0x1028;
  puStack_e = (undefined2 *)0x1c3d;
  FUN_1008_13c0();
  puStack_a = local_28;
  uStack_c = 0x1008;
  puStack_e = (undefined2 *)0x1c49;
  FUN_1008_1628();
  if ((((local_20 != 0) || (local_1e != 0)) || (local_1c != 0)) || (local_1a != 0)) {
    puStack_a = (undefined1 *)0xb54;
    uStack_c = 0x1008;
    puStack_e = (undefined2 *)0x1c78;
    FUN_1010_8ecc();
    puStack_a = (undefined1 *)DAT_1038_1162;
    uStack_c = DAT_1038_1160;
    puStack_e = (undefined2 *)&DAT_1038_1010;
    uStack_10 = 0x1c8a;
    FUN_1000_576a();
    puStack_a = local_4c;
    uStack_c = 0x1000;
    puStack_e = (undefined2 *)0x1c96;
    FUN_1008_13c0();
    puStack_a = local_4c;
    uStack_c = 0x1008;
    puStack_e = (undefined2 *)0x1ca2;
    FUN_1008_17c6();
  }
  return;
}



// ==== 1008:1d08  FUN_1008_1d08 ====

undefined4 __stdcall16far FUN_1008_1d08(int param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  return CONCAT22(param_2,param_1 + 0x1a);
}



// ==== 1008:1d2c  FUN_1008_1d2c ====

undefined2 __stdcall16far FUN_1008_1d2c(undefined2 *param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined1 in_CF;
  undefined4 uVar3;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0xffff;
  ((undefined2 *)param_1)[1] = 0xffff;
  uVar3 = DOS3CALL(0x1028);
  uVar1 = (undefined2)uVar3;
  if (!(bool)in_CF) {
    *param_1 = uVar1;
    ((undefined2 *)param_1)[1] = (int)((ulong)uVar3 >> 0x10);
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1008:1daa  FUN_1008_1daa ====

undefined2 __stdcall16far FUN_1008_1daa(void)

{
  undefined2 uVar1;
  undefined1 in_CF;
  
  FUN_1028_6e40();
  uVar1 = DOS3CALL(0x1028);
  if (!(bool)in_CF) {
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1008:1dda  FUN_1008_1dda ====

undefined2 __stdcall16far FUN_1008_1dda(void)

{
  undefined2 uVar1;
  undefined1 in_CF;
  
  FUN_1028_6e40();
  uVar1 = DOS3CALL(0x1028);
  if (!(bool)in_CF) {
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1008:1e14  FUN_1008_1e14 ====

void __cdecl16far FUN_1008_1e14(void)

{
  FUN_1008_06f4(0x1178,0xe2,0x1038);
  return;
}



// ==== 1008:1e30  FUN_1008_1e30 ====

undefined4 __stdcall16far FUN_1008_1e30(void)

{
  FUN_1028_6e40();
  return 0x103800e2;
}



// ==== 1008:1e4c  FUN_1008_1e4c ====

undefined2 * __stdcall16far FUN_1008_1e4c(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xab5c;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[2] = 0xffff;
  ((undefined2 *)param_1)[3] = 0;
  return param_1;
}



// ==== 1008:1e94  FUN_1008_1e94 ====

undefined2 * __stdcall16far FUN_1008_1e94(undefined2 *param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xab5c;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[2] = param_2;
  ((undefined2 *)param_1)[3] = 0;
  return param_1;
}



// ==== 1008:1edc  FUN_1008_1edc ====

undefined2 * __stdcall16far FUN_1008_1edc(undefined2 *param_1)

{
  int iVar1;
  undefined1 local_a [2];
  
  FUN_1028_6e40();
  FUN_1000_3ece();
  *param_1 = 0xab5c;
  ((undefined2 *)param_1)[1] = 0x1028;
  iVar1 = FUN_1010_7498();
  if (iVar1 == 0) {
    FUN_1000_3dd2();
  }
  FUN_1000_3ff8(local_a + -4);
  iVar1 = FUN_1008_20ba((undefined2 *)param_1,param_1._2_2_,local_a + -4);
  if (iVar1 == 0) {
    FUN_1010_9356();
  }
  FUN_1000_871e();
  return param_1;
}



// ==== 1008:1f8a  FUN_1008_1f8a ====

void __stdcall16far FUN_1008_1f8a(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xab5c;
  puVar1[1] = 0x1028;
  if ((puVar1[2] != -1) && (puVar1[3] != 0)) {
    FUN_1008_265e(puVar1,uVar2);
  }
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1008:1fde  FUN_1008_1fde ====

undefined4 __stdcall16far FUN_1008_1fde(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  int extraout_DX;
  int extraout_DX_00;
  int iVar3;
  undefined2 extraout_DX_01;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x105,0x4e,0x1008,(int)param_1,param_1._2_2_);
  iVar3 = extraout_DX;
  if (*(int *)((int)param_1 + 4) == -1) {
    FUN_1000_3dd2(0x106,0x4e,0x1008);
    iVar3 = extraout_DX_00;
  }
  iVar1 = FUN_1008_0a1e(8,0x4e,0x1008,0x108);
  if ((iVar1 == 0) && (iVar3 == 0)) {
    uVar4 = 0;
  }
  else {
    FUN_1008_1e94(iVar1,iVar3,0xffff);
    uVar4 = extraout_DX_01;
  }
  iVar3 = *(int *)((int)param_1 + 4);
  uVar2 = FUN_1028_8592(0x1008);
  *(undefined2 *)(iVar3 + 4) = uVar2;
  if (*(int *)(iVar3 + 4) == -1) {
    FUN_1000_3dd2(0x10a,0x4e,0x1008);
  }
  *(undefined2 *)(iVar3 + 6) = *(undefined2 *)((int)param_1 + 6);
  return CONCAT22(uVar4,iVar3);
}



// ==== 1008:20ba  FUN_1008_20ba ====

undefined2 __stdcall16far FUN_1008_20ba(undefined4 param_1,undefined4 param_2,uint param_3)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined1 local_10a [238];
  undefined2 uStack_1c;
  undefined2 uStack_1a;
  undefined1 *puStack_18;
  
  FUN_1028_6e40();
  iVar1 = FUN_1010_7498();
  if (iVar1 == 0) {
    FUN_1000_3dd2();
  }
  if ((((int)param_2 != 0) || (param_2._2_2_ != 0)) && (iVar1 = FUN_1010_7506(), iVar1 == 0)) {
    FUN_1000_3dd2();
  }
  if ((param_3 & 0x4000) != 0) {
    FUN_1000_3dd2();
  }
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  *(undefined2 *)(iVar1 + 6) = 0;
  *(undefined2 *)(iVar1 + 4) = 0xffff;
  FUN_1008_0388();
  uVar4 = 0x1080;
  Ordinal_5();
  if ((param_3 & 0x1000) != 0) {
    puStack_18 = local_10a;
    uStack_1a = 0x1080;
    uStack_1c = 0x21b9;
    iVar2 = FUN_1028_9eb0();
    if ((iVar2 != 0) && (((int)param_2 != 0 || (param_2._2_2_ != 0)))) {
      *(int *)((int)param_2 + 6) = iVar2;
      *(undefined2 *)((int)param_2 + 8) = 0;
      puStack_18 = (undefined1 *)0x21f7;
      uVar3 = FUN_1010_94a6();
      *(undefined2 *)((int)param_2 + 4) = uVar3;
      return 0;
    }
    uVar4 = 0x1028;
    iVar2 = FUN_1028_9e5a();
    if (iVar2 != 0) {
      puStack_18 = (undefined1 *)0x1028;
      uStack_1a = 0x222c;
      FUN_1008_1daa();
      if (((int)param_2 != 0) || (param_2._2_2_ != 0)) {
        *(int *)((int)param_2 + 6) = iVar2;
        *(undefined2 *)((int)param_2 + 8) = 0;
        puStack_18 = (undefined1 *)0x1008;
        uStack_1a = 0x225c;
        uVar3 = FUN_1010_94a6();
        *(undefined2 *)((int)param_2 + 4) = uVar3;
      }
      return 0;
    }
  }
  puStack_18 = local_10a;
  uStack_1c = 0x228a;
  uStack_1a = uVar4;
  iVar2 = FUN_1028_9eee();
  if (iVar2 == 0) {
    *(undefined2 *)(iVar1 + 6) = 1;
    uVar3 = 1;
  }
  else {
    if (((int)param_2 != 0) || (param_2._2_2_ != 0)) {
      *(int *)((int)param_2 + 6) = iVar2;
      *(undefined2 *)((int)param_2 + 8) = 0;
      puStack_18 = (undefined1 *)0x22c8;
      uVar3 = FUN_1010_94a6();
      *(undefined2 *)((int)param_2 + 4) = uVar3;
    }
    uVar3 = 0;
  }
  return uVar3;
}



// ==== 1008:22ea  FUN_1008_22ea ====

undefined2 __stdcall16far
FUN_1008_22ea(undefined4 param_1,undefined2 param_2,int param_3,int param_4)

{
  int iVar1;
  undefined2 *puVar2;
  undefined1 auStackY_94 [128];
  
  FUN_1028_6e40();
  FUN_1008_0388(0x14c,0x4e,0x1008,(int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 4) == -1) {
    FUN_1000_3dd2(0x14d,0x4e,0x1008);
  }
  if ((param_3 == 0) && (param_4 == 0)) {
    FUN_1000_3dd2(0x14e,0x4e,0x1008);
  }
  puVar2 = (undefined2 *)&DAT_1038_1010;
  iVar1 = FUN_1010_7506(1,param_2,param_3,param_4);
  if (iVar1 == 0) {
    puVar2 = (undefined2 *)0x1000;
    FUN_1000_3dd2(0x14f,0x4e,0x1008);
  }
  iVar1 = FUN_1028_9f20(puVar2,*(undefined2 *)((int)param_1 + 4),param_3,param_4,param_2,
                        auStackY_94 + 0x8e);
  if (iVar1 != 0) {
    FUN_1010_9232(iVar1,0);
  }
  return 0;
}



// ==== 1008:24c4  FUN_1008_24c4 ====

undefined4 __stdcall16far
FUN_1008_24c4(undefined4 param_1,int param_2,undefined2 param_3,int param_4)

{
  int iVar1;
  undefined2 unaff_SS;
  int local_a;
  undefined2 local_8;
  
  FUN_1028_6e40();
  local_8 = param_1._2_2_;
  local_a = (int)param_1;
  FUN_1008_0388(0x170,0x4e,0x1008);
  if (*(int *)((int)param_1 + 4) == -1) {
    local_8 = 0x1008;
    local_a = 0x4e;
    FUN_1000_3dd2(0x171);
  }
  if (((param_2 != 0) && (param_2 != 2)) && (param_2 != 1)) {
    local_8 = 0x1008;
    local_a = 0x4e;
    FUN_1000_3dd2(0x172);
  }
  local_8 = *(undefined2 *)((int)param_1 + 4);
  local_a = param_4;
  iVar1 = FUN_1008_1d2c(&local_a,unaff_SS,param_2,param_3);
  if (iVar1 != 0) {
    local_8 = 0;
    local_a = iVar1;
    FUN_1010_9232();
  }
  return CONCAT22(local_8,local_a);
}



// ==== 1008:2578  FUN_1008_2578 ====

undefined4 __stdcall16far FUN_1008_2578(undefined4 param_1)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 unaff_SS;
  undefined2 local_8;
  
  FUN_1028_6e40();
  local_8 = param_1._2_2_;
  FUN_1008_0388(0x17f,0x4e,0x1008,(int)param_1);
  if (*(int *)((int)param_1 + 4) == -1) {
    local_8 = 0x1008;
    FUN_1000_3dd2(0x180,0x4e);
  }
  local_8 = *(undefined2 *)((int)param_1 + 4);
  iVar1 = FUN_1008_1d2c(&local_8,unaff_SS,1,0,0);
  if (iVar1 != 0) {
    local_8 = 0;
    FUN_1010_9232(iVar1);
  }
  return CONCAT22(unaff_DI,local_8);
}



// ==== 1008:25fa  FUN_1008_25fa ====

void __stdcall16far FUN_1008_25fa(undefined4 param_1)

{
  int iVar1;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x18e,0x4e,0x1008,(int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) != -1) &&
     (iVar1 = FUN_1028_9e7e(0x1008,*(undefined2 *)((int)param_1 + 4)), iVar1 != 0)) {
    FUN_1010_9232(iVar1,0);
  }
  return;
}



// ==== 1008:265e  FUN_1008_265e ====

int __stdcall16far FUN_1008_265e(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  
  FUN_1028_6e40();
  uVar2 = 0x1008;
  FUN_1008_0388(0x1a1,0x4e,0x1008,(int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 4) == -1) {
    uVar2 = 0x1000;
    iVar1 = FUN_1000_3dd2(0x1a2,0x4e,0x1008);
  }
  else {
    iVar1 = 0;
  }
  iVar3 = 0;
  if (*(int *)((int)param_1 + 4) != -1) {
    iVar1 = FUN_1028_9e5a(uVar2,*(undefined2 *)((int)param_1 + 4));
    iVar3 = iVar1;
  }
  *(undefined2 *)((int)param_1 + 4) = 0xffff;
  *(undefined2 *)((int)param_1 + 6) = 0;
  if (iVar3 != 0) {
    iVar1 = FUN_1010_9232(iVar3,0);
  }
  return iVar1;
}



// ==== 1008:26f6  FUN_1008_26f6 ====

void __stdcall16far FUN_1008_26f6(undefined4 param_1)

{
  FUN_1028_6e40();
  FUN_1008_0388(0x1b2,0x4e,0x1008,(int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 4) != -1) {
    FUN_1028_9e5a(0x1008,*(undefined2 *)((int)param_1 + 4));
    *(undefined2 *)((int)param_1 + 4) = 0xffff;
  }
  return;
}



// ==== 1008:2746  FUN_1008_2746 ====

void __stdcall16far
FUN_1008_2746(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  int iVar1;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x1bd,0x4e,0x1008,(int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 4) == -1) {
    FUN_1000_3dd2(0x1be,0x4e,0x1008);
  }
  iVar1 = FUN_1008_1dda(0,param_2,param_3,param_4,param_5,*(undefined2 *)((int)param_1 + 4));
  if (iVar1 != 0) {
    FUN_1010_9232(iVar1,0);
  }
  return;
}



// ==== 1008:29e8  FUN_1008_29e8 ====

void __stdcall16far FUN_1008_29e8(void)

{
  undefined1 local_108 [242];
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined1 *puStack_12;
  
  FUN_1028_6e40();
  puStack_12 = (undefined1 *)0x2a0a;
  Ordinal_5();
  puStack_12 = local_108;
  uStack_14 = 0x1080;
  uStack_16 = 0x2a17;
  puStack_12 = (undefined1 *)FUN_1008_1daa();
  if (puStack_12 != (undefined1 *)0x0) {
    uStack_14 = 0x1008;
    uStack_16 = 0x2a31;
    FUN_1010_9232();
  }
  return;
}



// ==== 1008:2a3a  FUN_1008_2a3a ====

void __stdcall16far FUN_1008_2a3a(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_049a(param_1,param_2);
  return;
}



// ==== 1008:2ab6  FUN_1008_2ab6 ====

void __cdecl16far FUN_1008_2ab6(void)

{
  FUN_1008_1e14();
  return;
}



// ==== 1008:2ac8  FUN_1008_2ac8 ====

undefined4 __stdcall16far FUN_1008_2ac8(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1008_1f8a(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1008:2b26  FUN_1008_2b26 ====

void __stdcall16far FUN_1008_2b26(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  puVar1[3] = 0;
  puVar1[2] = 0;
  *param_1 = 0x236;
  puVar1[1] = 0x1038;
  return;
}



// ==== 1008:2b5e  FUN_1008_2b5e ====

void __cdecl16far FUN_1008_2b5e(int param_1,int param_2)

{
  FUN_1028_6e40();
  if ((param_1 != 0x236) || (param_2 != 0x1038)) {
    FUN_1008_094c(param_1,param_2);
  }
  return;
}



// ==== 1008:2ba4  FUN_1008_2ba4 ====

undefined4 __stdcall16far FUN_1008_2ba4(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_2b26(param_1,param_2);
  return CONCAT22(param_2,param_1);
}



// ==== 1008:2bcc  FUN_1008_2bcc ====

undefined4 __stdcall16far FUN_1008_2bcc(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_3 >> 0x10);
  FUN_1008_2d50((int)param_3,uVar1,0,0,*(undefined2 *)((int)param_3 + 4),param_1,param_2);
  return CONCAT22(param_2,param_1);
}



// ==== 1008:2c04  FUN_1008_2c04 ====

void __stdcall16far FUN_1008_2c04(int *param_1,int param_2)

{
  int iVar1;
  int in_DX;
  int extraout_DX;
  int extraout_DX_00;
  
  FUN_1028_6e40();
  if (param_2 < 0) {
    FUN_1000_3dd2(0x49,0x62,0x1008);
    in_DX = extraout_DX;
  }
  if (0x7ffe < param_2) {
    FUN_1000_3dd2(0x4a,0x62,0x1008);
    in_DX = extraout_DX_00;
  }
  if (param_2 == 0) {
    FUN_1008_2b26((int *)param_1,param_1._2_2_);
  }
  else {
    iVar1 = FUN_1008_08c4(param_2 + 1,0x62,0x1008,0x52);
    *param_1 = iVar1;
    ((int *)param_1)[1] = in_DX;
    *(undefined1 *)(*param_1 + param_2) = 0;
    ((int *)param_1)[2] = param_2;
    ((int *)param_1)[3] = param_2;
  }
  return;
}



// ==== 1008:2cb4  FUN_1008_2cb4 ====

undefined2 __stdcall16far FUN_1008_2cb4(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  FUN_1008_2b5e(*param_1,puVar1[1]);
  FUN_1008_2b26(puVar1,uVar2);
  if (puVar1[2] != 0) {
    FUN_1000_3dd2(0x5d,0x62,0x1008);
  }
  if (puVar1[3] == 0) {
    uVar2 = 0;
  }
  else {
    uVar2 = FUN_1000_3dd2(0x5e,0x62,0x1008);
  }
  return uVar2;
}



// ==== 1008:2d28  FUN_1008_2d28 ====

void __stdcall16far FUN_1008_2d28(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1008_2b5e(*param_1,((undefined2 *)param_1)[1]);
  return;
}



// ==== 1008:2d50  FUN_1008_2d50 ====

void __stdcall16far
FUN_1008_2d50(int *param_1,int param_2,int param_3,int param_4,undefined2 *param_5)

{
  FUN_1028_6e40();
  if (param_4 + param_2 == 0) {
    FUN_1008_2b26((undefined2 *)param_5,param_5._2_2_);
  }
  else {
    FUN_1008_2c04((undefined2 *)param_5,param_5._2_2_,param_4 + param_2);
    FUN_1028_9bf0(*param_5,((undefined2 *)param_5)[1],*param_1 + param_3,((int *)param_1)[1],param_4
                 );
  }
  return;
}



// ==== 1008:2dbc  FUN_1008_2dbc ====

undefined2 * __stdcall16far FUN_1008_2dbc(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  
  FUN_1028_6e40();
  iVar1 = FUN_1000_411e(param_2,param_3);
  if (iVar1 == 0) {
    FUN_1008_2b26((undefined2 *)param_1,param_1._2_2_);
  }
  else {
    FUN_1008_2c04((undefined2 *)param_1,param_1._2_2_,iVar1);
    FUN_1028_9bf0(*param_1,((undefined2 *)param_1)[1],param_2,param_3,iVar1);
  }
  return param_1;
}



// ==== 1008:2e2a  FUN_1008_2e2a ====

undefined4 __stdcall16far FUN_1008_2e2a(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  FUN_1000_388c(param_2,param_3,*param_1,((undefined2 *)param_1)[1]);
  return CONCAT22(param_3,param_2);
}



// ==== 1008:2e5c  FUN_1008_2e5c ====

void __stdcall16far FUN_1008_2e5c(int *param_1,undefined2 param_2,undefined2 param_3,int param_4)

{
  int *piVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  piVar1 = (int *)param_1;
  if (piVar1[3] < param_4) {
    FUN_1008_2cb4(piVar1,uVar2);
    FUN_1008_2c04(piVar1,uVar2,param_4);
  }
  if (param_4 != 0) {
    FUN_1028_9bf0(*param_1,piVar1[1],param_2,param_3,param_4);
  }
  piVar1[2] = param_4;
  *(undefined1 *)(*param_1 + param_4) = 0;
  return;
}



// ==== 1008:2ede  FUN_1008_2ede ====

undefined4 __stdcall16far FUN_1008_2ede(undefined2 param_1,undefined2 param_2,undefined2 *param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_3 >> 0x10);
  FUN_1008_2e5c(param_1,param_2,*param_3,((undefined2 *)param_3)[1],((undefined2 *)param_3)[2]);
  return CONCAT22(param_2,param_1);
}



// ==== 1008:2f16  FUN_1008_2f16 ====

undefined4 __stdcall16far
FUN_1008_2f16(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1000_411e(param_3,param_4);
  FUN_1008_2e5c(param_1,param_2,param_3,param_4,uVar1);
  return CONCAT22(param_2,param_1);
}



// ==== 1008:2f52  FUN_1008_2f52 ====

void __stdcall16far
FUN_1008_2f52(int *param_1,undefined2 param_2,undefined2 param_3,int param_4,undefined2 param_5,
             undefined2 param_6,int param_7)

{
  FUN_1028_6e40();
  FUN_1008_2c04((int *)param_1,param_1._2_2_,param_7 + param_4);
  FUN_1028_9bf0(*param_1,((int *)param_1)[1],param_5,param_6,param_7);
  FUN_1028_9bf0(*param_1 + param_7,((int *)param_1)[1],param_2,param_3,param_4);
  return;
}



// ==== 1008:2fbe  FUN_1008_2fbe ====

undefined4 __stdcall16far
FUN_1008_2fbe(undefined2 *param_1,undefined2 *param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  undefined2 local_c;
  undefined2 *puStack_a;
  
  FUN_1028_6e40();
  puStack_a = &local_c;
  local_c = 0x1028;
  FUN_1008_2ba4();
  puStack_a = (undefined2 *)((undefined2 *)param_2)[1];
  local_c = *param_2;
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  FUN_1008_2f52(&local_c,unaff_SS,*param_1,((undefined2 *)param_1)[1],((undefined2 *)param_1)[2]);
  puStack_a = &local_c;
  local_c = param_4;
  FUN_1008_2bcc(param_3);
  puStack_a = &local_c;
  local_c = 0x1008;
  FUN_1008_2d28();
  return CONCAT22(param_4,param_3);
}



// ==== 1008:3032  FUN_1008_3032 ====

undefined4 __stdcall16far
FUN_1008_3032(undefined2 param_1,undefined2 param_2,undefined2 *param_3,undefined2 param_4,
             undefined2 param_5)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  undefined2 local_c;
  undefined2 *puStack_a;
  
  FUN_1028_6e40();
  puStack_a = &local_c;
  local_c = 0x1028;
  FUN_1008_2ba4();
  puStack_a = (undefined2 *)((undefined2 *)param_3)[1];
  local_c = *param_3;
  uVar1 = FUN_1000_411e(param_1,param_2);
  FUN_1008_2f52(&local_c,unaff_SS,param_1,param_2,uVar1);
  puStack_a = &local_c;
  local_c = param_5;
  FUN_1008_2bcc(param_4);
  puStack_a = &local_c;
  local_c = 0x1008;
  FUN_1008_2d28();
  return CONCAT22(param_5,param_4);
}



// ==== 1008:30aa  FUN_1008_30aa ====

undefined4 __stdcall16far
FUN_1008_30aa(undefined2 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  undefined2 local_c;
  undefined2 *puStack_a;
  
  FUN_1028_6e40();
  puStack_a = &local_c;
  local_c = 0x1028;
  FUN_1008_2ba4();
  puStack_a = (undefined2 *)param_2;
  local_c = 0x1008;
  FUN_1000_411e();
  puStack_a = (undefined2 *)param_3;
  local_c = param_2;
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  FUN_1008_2f52(&local_c,unaff_SS,*param_1,((undefined2 *)param_1)[1],((undefined2 *)param_1)[2]);
  puStack_a = &local_c;
  local_c = param_5;
  FUN_1008_2bcc(param_4);
  puStack_a = &local_c;
  local_c = 0x1008;
  FUN_1008_2d28();
  return CONCAT22(param_5,param_4);
}



// ==== 1008:3122  FUN_1008_3122 ====

undefined4 __stdcall16far FUN_1008_3122(int *param_1,int param_2)

{
  int iVar1;
  int *piVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  
  FUN_1028_6e40();
  if (param_2 < 0) {
    FUN_1000_3dd2(0xf3,0x62,0x1008);
  }
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  piVar2 = (int *)param_1;
  if (piVar2[3] < param_2) {
    iVar1 = piVar2[2];
    FUN_1008_2c04(piVar2,uVar3,param_2);
    iVar4 = iVar1;
    iVar5 = iVar1;
    FUN_1028_9bf0(*param_1,piVar2[1],iVar1);
    piVar2[2] = iVar1;
    *(undefined1 *)(*param_1 + piVar2[2]) = 0;
    FUN_1008_2b5e(iVar4,iVar5);
  }
  if ((*param_1 == 0) && (piVar2[1] == 0)) {
    FUN_1000_3dd2(0x104,0x62,0x1008);
  }
  return CONCAT22(piVar2[1],*param_1);
}



// ==== 1008:320e  FUN_1008_320e ====

void __stdcall16far FUN_1008_320e(int *param_1,int param_2)

{
  int *piVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  piVar1 = (int *)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 == -1) {
    param_2 = FUN_1028_8234(*param_1,piVar1[1]);
  }
  if (piVar1[3] < param_2) {
    FUN_1000_3dd2(0x10d,0x62,0x1008);
  }
  piVar1[2] = param_2;
  *(undefined1 *)(*param_1 + piVar1[2]) = 0;
  return;
}



// ==== 1008:3288  FUN_1008_3288 ====

undefined4 __stdcall16far FUN_1008_3288(int *param_1,int param_2)

{
  FUN_1028_6e40();
  if (param_2 < 0) {
    FUN_1000_3dd2(0x114,0x62,0x1008);
  }
  FUN_1008_3122((int *)param_1,param_1._2_2_,param_2);
  ((int *)param_1)[2] = param_2;
  *(undefined1 *)(*param_1 + ((int *)param_1)[2]) = 0;
  return CONCAT22(((int *)param_1)[1],*param_1);
}



// ==== 1008:32f6  FUN_1008_32f6 ====

int __stdcall16far FUN_1008_32f6(int *param_1,char param_2)

{
  int iVar1;
  int in_DX;
  undefined2 uVar2;
  long lVar3;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if (DAT_1038_1bfc == 0) {
    iVar1 = FUN_1028_9874(*param_1,((int *)param_1)[1],(int)param_2);
    if ((iVar1 == 0) && (in_DX == 0)) {
      iVar1 = -1;
    }
    else {
      iVar1 = iVar1 - *param_1;
    }
  }
  else {
    lVar3 = FUN_1008_3530((int)param_2,*param_1,((int *)param_1)[1]);
    if (lVar3 == 0) {
      iVar1 = -1;
    }
    else {
      iVar1 = (int)lVar3 - *param_1;
    }
  }
  return iVar1;
}



// ==== 1008:3530  FUN_1008_3530 ====

char * __stdcall16far FUN_1008_3530(char param_1,char *param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = 0x1008;
  iVar1 = FUN_1008_8b26(param_1);
  if (iVar1 != 0) {
    uVar2 = 0x1000;
    FUN_1000_3dd2(0x166,0x62,0x1008);
  }
  if (param_1 == '\0') {
    iVar1 = LSTRLEN(uVar2,(char *)param_2);
    param_2._0_2_ = (char *)param_2 + iVar1;
  }
  else {
    while (*param_2 != '\0') {
      if (*param_2 == param_1) goto LAB_1008_35d6;
      param_2 = (char *)ANSINEXT(uVar2,(char *)param_2);
      uVar2 = 0x1080;
    }
    param_2._0_2_ = (char *)0x0;
    param_2._2_2_ = 0;
  }
LAB_1008_35d6:
  return (char *)CONCAT22(param_2._2_2_,(char *)param_2);
}



// ==== 1008:35dc  FUN_1008_35dc ====

void __cdecl16far FUN_1008_35dc(void)

{
  FUN_1008_2d28(0x119a,0x1038);
  return;
}



// ==== 1008:3670  FUN_1008_3670 ====

undefined2 * __stdcall16far FUN_1008_3670(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1008_8f24((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xad2a;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[10] = 0;
  ((undefined2 *)param_1)[0xb] = 0;
  ((undefined2 *)param_1)[0xc] = 0;
  ((undefined2 *)param_1)[0xd] = 0;
  return param_1;
}



// ==== 1008:36c6  FUN_1008_36c6 ====

undefined2 * __stdcall16far FUN_1008_36c6(undefined2 *param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_8f24((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xad2a;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[10] = param_2;
  ((undefined2 *)param_1)[0xb] = 0;
  ((undefined2 *)param_1)[0xc] = 0;
  ((undefined2 *)param_1)[0xd] = 0;
  return param_1;
}



// ==== 1008:371e  FUN_1008_371e ====

bool __cdecl16far FUN_1008_371e(undefined1 *param_1)

{
  undefined2 unaff_SS;
  undefined1 auStack_86 [128];
  
  FUN_1028_6e40();
  return param_1 < auStack_86 + (0x80 - *(int *)0xa);
}



// ==== 1008:3754  FUN_1008_3754 ====

undefined4 __stdcall16far
FUN_1008_3754(undefined2 *param_1,undefined2 param_2,undefined2 param_3,int param_4,
             undefined2 param_5,undefined4 *param_6)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  undefined2 *puVar6;
  undefined2 unaff_SS;
  undefined4 uVar7;
  int local_38;
  undefined1 local_36 [2];
  undefined2 local_34;
  int local_32;
  undefined1 local_2c [12];
  undefined2 uStack_20;
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  undefined2 local_1a;
  undefined4 local_18;
  undefined4 *puStack_14;
  undefined2 uStack_12;
  undefined2 *puStack_10;
  undefined2 *puStack_e;
  undefined2 *puStack_c;
  undefined1 *puStack_a;
  
  uVar5 = 0x1028;
  FUN_1028_6e40();
  puVar4 = (undefined2 *)&DAT_1038_11d6;
  puVar6 = (undefined2 *)((int)&local_18 + 2);
  for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar2 = puVar6;
    puVar6 = puVar6 + 1;
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar2 = *puVar1;
  }
  DAT_1038_11d6 = param_5;
  DAT_1038_11d8 = param_4;
  DAT_1038_11da = param_3;
  DAT_1038_11dc = param_1;
  DAT_1038_11de = param_2;
  if ((DAT_1038_00c2 & 4) != 0) {
    puStack_a = (undefined1 *)0xad96;
    puStack_c = (undefined2 *)0x1038;
    puStack_e = (undefined2 *)&DAT_1038_11d6;
    puStack_10 = (undefined2 *)0x1028;
    uVar5 = 0x1000;
    uStack_12 = 0x37b0;
    FUN_1000_89be();
  }
  puStack_c = (undefined2 *)0x37b9;
  puStack_a = (undefined1 *)uVar5;
  FUN_1010_6e90();
  puStack_a = local_2c;
  puStack_c = (undefined2 *)&DAT_1038_1010;
  puStack_e = (undefined2 *)0x37c5;
  uVar7 = CATCH();
  uVar5 = (undefined2)((ulong)uVar7 >> 0x10);
  if ((int)uVar7 == 0) {
    puStack_a = (undefined1 *)0x1080;
    puStack_c = (undefined2 *)0x37d2;
    iVar3 = FUN_1018_0018();
    local_38 = *(int *)(iVar3 + 0x9c);
    if ((param_4 == 0x111) && (param_1 == (undefined2 *)0x0)) {
      puStack_a = (undefined1 *)0x1018;
      puStack_c = (undefined2 *)0x37fb;
      uVar5 = param_2;
      iVar3 = FUN_1018_0018();
      local_38 = *(int *)(iVar3 + 0x9a);
    }
    puVar6 = (undefined2 *)0x1018;
    if (local_38 != 0) {
      puStack_a = (undefined1 *)local_38;
      puStack_c = (undefined2 *)0x1018;
      puVar6 = (undefined2 *)0x1008;
      puStack_e = (undefined2 *)0x3818;
      iVar3 = FUN_1008_371e();
      if (iVar3 == 0) {
        puStack_a = (undefined1 *)0x1008;
        puVar6 = (undefined2 *)&DAT_1038_1010;
        puStack_c = (undefined2 *)0x3828;
        FUN_1010_732e();
      }
    }
    puStack_a = (undefined1 *)param_4;
    puStack_c = (undefined2 *)param_3;
    puStack_e = (undefined2 *)param_2;
    puStack_10 = param_1;
    uStack_12 = (undefined2)((ulong)param_6 >> 0x10);
    puStack_14 = (undefined4 *)param_6;
    puVar1 = (undefined2 *)((int)*param_6 + 0x58);
    local_18._0_2_ = (undefined2 *)0x3840;
    local_18._2_2_ = puVar6;
    (*(code *)*puVar1)();
  }
  else {
    puStack_a = (undefined1 *)local_32;
    puStack_c = (undefined2 *)local_34;
    uVar5 = 0x1038;
    puStack_e = (undefined2 *)0x1038;
    puStack_10 = (undefined2 *)&DAT_1038_11d6;
    uStack_12 = 0x1080;
    puStack_14 = (undefined4 *)0x3867;
    puStack_14 = (undefined4 *)FUN_1018_0018();
    puVar1 = (undefined2 *)((int)*puStack_14 + 0x5c);
    local_18._2_2_ = (undefined2 *)0x1018;
    local_18._0_2_ = (undefined2 *)0x3874;
    uStack_12 = uVar5;
    local_18 = (*(code *)*puVar1)();
    local_1a = 0x1000;
    uStack_1c = 0xe8e;
    uStack_1e = 0x1018;
    puVar6 = (undefined2 *)&DAT_1038_1010;
    uStack_20 = 0x388b;
    FUN_1010_8ecc();
  }
  local_18._2_2_ = (undefined2 *)local_36;
  local_1a = 0x3897;
  local_18._0_2_ = puVar6;
  FUN_1000_057a();
  puVar6 = (undefined2 *)((int)&local_18 + 2);
  puVar4 = (undefined2 *)&DAT_1038_11d6;
  local_18._2_2_ = (undefined2 *)0x1038;
  for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar2 = puVar4;
    puVar4 = puVar4 + 1;
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar2 = *puVar1;
  }
  return CONCAT22((undefined2 *)local_18,local_1a);
}



// ==== 1008:38b6  FUN_1008_38b6 ====

undefined2 * __cdecl16far FUN_1008_38b6(void)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETMESSAGETIME(0x1028);
  DAT_1038_11e2 = (undefined2)((ulong)uVar1 >> 0x10);
  DAT_1038_11e0 = (undefined2)uVar1;
  uVar1 = GETMESSAGEPOS(0x1080);
  DAT_1038_11e4 = (int)uVar1;
  DAT_1038_11e6 = (int)((ulong)uVar1 >> 0x10);
  return (undefined2 *)&DAT_1038_11d6;
}



// ==== 1008:38ee  FUN_1008_38ee ====

void __stdcall16far FUN_1008_38ee(undefined4 *param_1)

{
  undefined2 *puVar1;
  
  FUN_1028_6e40();
  puVar1 = (undefined2 *)((int)*param_1 + 0x5c);
  (*(code *)*puVar1)(0x1028,(undefined4 *)param_1,(int)((ulong)param_1 >> 0x10),DAT_1038_11dc,
                     DAT_1038_11de,DAT_1038_11da,DAT_1038_11d8);
  return;
}



// ==== 1008:3920  FUN_1008_3920 ====

void __cdecl16far FUN_1008_3920(void)

{
  FUN_1008_6f68(0x11a2,1,0x14,0x248,0x1038);
  return;
}



// ==== 1008:3940  FUN_1008_3940 ====

void __cdecl16far FUN_1008_3940(void)

{
  FUN_1028_6e40();
  FUN_1008_730c(0x11a2);
  return;
}



// ==== 1008:395c  FUN_1008_395c ====

undefined4 __stdcall16far FUN_1008_395c(int param_1)

{
  undefined2 uVar1;
  long lVar2;
  int iVar3;
  
  FUN_1028_6e40();
  lVar2 = FUN_1008_700e(0x11a2,param_1);
  uVar1 = (undefined2)((ulong)lVar2 >> 0x10);
  iVar3 = (int)lVar2;
  if ((lVar2 != 0) && (*(int *)(iVar3 + 0x14) != param_1)) {
    iVar3 = 0x1008;
    FUN_1000_3dd2(0xa5,0x70,0x1008);
  }
  return CONCAT22(uVar1,iVar3);
}



// ==== 1008:39be  FUN_1008_39be ====

undefined4 __stdcall16far FUN_1008_39be(int param_1)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 unaff_SS;
  int local_8;
  
  _local_8 = CONCAT22(0x39c9,local_8);
  FUN_1028_6e40();
  local_8 = param_1;
  iVar1 = FUN_1008_6c6c(0x11a2,&local_8,unaff_SS);
  if (iVar1 == 0) {
    local_8 = 0;
    unaff_DI = 0;
  }
  else if (*(int *)(local_8 + 0x14) != param_1) {
    local_8 = 0x1008;
    FUN_1000_3dd2(0xaf,0x70);
  }
  return CONCAT22(unaff_DI,local_8);
}



// ==== 1008:3a20  FUN_1008_3a20 ====

bool __stdcall16far FUN_1008_3a20(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  long lVar3;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 0x14) != 0) {
    FUN_1000_3dd2(0xb5,0x70,0x1008);
  }
  lVar3 = FUN_1008_39be(param_2);
  if (lVar3 != 0) {
    FUN_1000_3dd2(0xb6,0x70,0x1008);
  }
  if (param_2 != 0) {
    *(int *)(iVar1 + 0x14) = param_2;
    FUN_1008_719e(0x11a2,iVar1,uVar2,param_2);
  }
  return param_2 != 0;
}



// ==== 1008:3aae  FUN_1008_3aae ====

int __stdcall16far FUN_1008_3aae(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar1 = *(int *)(iVar2 + 0x14);
  if (iVar1 != 0) {
    FUN_1008_7216(0x11a2,*(undefined2 *)(iVar2 + 0x14));
  }
  *(undefined2 *)(iVar2 + 0x14) = 0;
  return iVar1;
}



// ==== 1008:3b8e  FUN_1008_3b8e ====

undefined2 __stdcall16far
FUN_1008_3b8e(int param_1,undefined2 param_2,undefined2 param_3,int param_4)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  long lVar3;
  undefined4 uVar4;
  undefined *puVar5;
  undefined2 *puVar6;
  
  uVar2 = 0x1028;
  FUN_1028_6e40(0x1038);
  if (param_4 < 0) {
    if (*(int *)&DAT_1038_1bfa == 0) {
      uVar2 = DEFHOOKPROC(0x1028,0x23c,unaff_SS,param_1,param_2,param_3);
    }
    else {
      if ((*(int *)&DAT_1038_023c == 0) && (*(int *)&DAT_1038_023e == 0)) {
        uVar2 = 0x1000;
        FUN_1000_3dd2(0xfa,0x70,0x1008);
      }
      uVar2 = CALLNEXTHOOKEX(uVar2,param_1,param_2,param_3,param_4,*(undefined2 *)&DAT_1038_023c);
    }
  }
  else {
    if ((*(int *)&DAT_1038_0238 == 0) && (*(int *)&DAT_1038_023a == 0)) {
      FUN_1000_3dd2(0xff,0x70,0x1008);
    }
    if ((*(int *)(param_1 + 6) == 0x24) || (*(int *)(param_1 + 6) == 0x81)) {
      uVar2 = 0x3c7f;
      lVar3 = FUN_1008_39be(*(undefined2 *)(param_1 + 8));
      if (lVar3 == 0) {
        FUN_1008_3a20(*(undefined2 *)&DAT_1038_0238,*(undefined2 *)&DAT_1038_023a,uVar2);
        puVar5 = (undefined *)SETWINDOWLONG(0x1008,0x3af2,0x1008,0xfffc);
        uVar2 = (undefined2)((ulong)puVar5 >> 0x10);
        if (puVar5 != &UNK_1008_3af2) {
          uVar1 = (undefined2)((ulong)*(undefined4 *)&DAT_1038_0238 >> 0x10);
          puVar6 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)&DAT_1038_0238 + 0x4c);
          puVar6 = (undefined2 *)(*(code *)*puVar6)();
          *puVar6 = uVar1;
          ((undefined2 *)puVar6)[1] = uVar2;
        }
        if (*(int *)&DAT_1038_1bfa == 0) {
          UNHOOKWINDOWSHOOK(0x1080,0x3b8e,0x1008);
        }
        else {
          UNHOOKWINDOWSHOOKEX();
        }
        *(undefined2 *)&DAT_1038_0238 = 0;
        *(undefined2 *)&DAT_1038_023a = 0;
        uVar2 = 0;
      }
      else {
        uVar4 = FUN_1008_39be(uVar2);
        if ((*(int *)&DAT_1038_0238 == (int)uVar4) &&
           (*(int *)&DAT_1038_023a == (int)((ulong)uVar4 >> 0x10))) {
          FUN_1000_3dd2(0x10d,0x70,0x1008);
        }
        uVar2 = 0;
      }
    }
    else {
      uVar2 = 0;
    }
  }
  return uVar2;
}



// ==== 1008:3d6c  FUN_1008_3d6c ====

void __stdcall16far FUN_1008_3d6c(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined4 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  FUN_1028_6e40();
  if (DAT_1038_1bfa == 0) {
    uVar3 = SETWINDOWSHOOK(0x1028,0x3b8e,0x1008);
  }
  else {
    uVar1 = FUN_1018_0034(0x3b8e,0x1008,4);
    uVar5 = 0;
    uVar1 = GETMODULEHANDLE(0x1018,uVar1);
    uVar4 = 0x1080;
    uVar2 = GETCURRENTTASK(0x1080,uVar1,uVar5);
    uVar3 = SETWINDOWSHOOKEX(0x1080,uVar2,uVar4,uVar1,uVar5);
  }
  DAT_1038_023e = (undefined2)((ulong)uVar3 >> 0x10);
  DAT_1038_023c = (undefined2)uVar3;
  if (((int)param_1 == 0) && (param_1._2_2_ == 0)) {
    FUN_1000_3dd2(0x13c,0x70,0x1008);
    uVar3 = CONCAT22(DAT_1038_023e,DAT_1038_023c);
  }
  DAT_1038_023e = (undefined2)((ulong)uVar3 >> 0x10);
  DAT_1038_023c = (undefined2)uVar3;
  if (*(int *)((int)param_1 + 0x14) != 0) {
    FUN_1000_3dd2(0x13d,0x70,0x1008);
    uVar3 = CONCAT22(DAT_1038_023e,DAT_1038_023c);
  }
  DAT_1038_023e = (undefined2)((ulong)uVar3 >> 0x10);
  DAT_1038_023c = (undefined2)uVar3;
  if ((DAT_1038_0238 != 0) || (DAT_1038_023a != 0)) {
    FUN_1000_3dd2(0x13f,0x70,0x1008);
    uVar3 = CONCAT22(DAT_1038_023e,DAT_1038_023c);
  }
  DAT_1038_023e = (undefined2)((ulong)uVar3 >> 0x10);
  DAT_1038_023c = (undefined2)uVar3;
  DAT_1038_0238 = (int)param_1;
  DAT_1038_023a = param_1._2_2_;
  return;
}



// ==== 1008:3e50  FUN_1008_3e50 ====

undefined2 __cdecl16far FUN_1008_3e50(void)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if ((DAT_1038_0238 == 0) && (DAT_1038_023a == 0)) {
    uVar1 = 1;
  }
  else {
    if (DAT_1038_1bfa == 0) {
      UNHOOKWINDOWSHOOK(0x1028,0x3b8e,0x1008);
    }
    else {
      UNHOOKWINDOWSHOOKEX(0x1028,DAT_1038_023c,DAT_1038_023e);
    }
    DAT_1038_0238 = 0;
    DAT_1038_023a = 0;
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1008:3eb4  FUN_1008_3eb4 ====

undefined2 __stdcall16far
FUN_1008_3eb4(undefined4 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8,
             undefined2 param_9,undefined2 param_10,undefined2 param_11,undefined2 param_12,
             undefined2 param_13,undefined2 param_14,undefined2 param_15)

{
  undefined2 *puVar1;
  int iVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined2 local_28;
  undefined4 *local_26;
  undefined2 local_24;
  undefined2 *local_22;
  undefined2 local_20;
  undefined4 *local_1e;
  undefined2 local_1c;
  undefined2 *local_1a;
  undefined2 local_18;
  undefined4 *local_16;
  undefined4 *local_14;
  undefined4 *local_12;
  undefined2 local_10;
  undefined4 *local_e;
  undefined2 local_c;
  undefined2 *local_a;
  
  FUN_1028_6e40();
  local_e = (undefined4 *)param_14;
  local_c = param_15;
  local_12 = (undefined4 *)param_12;
  local_10 = param_13;
  local_16 = (undefined4 *)param_10;
  local_14 = (undefined4 *)param_11;
  local_18 = param_9;
  local_1a = (undefined2 *)param_8;
  local_1c = param_7;
  local_1e = (undefined4 *)param_6;
  local_20 = param_5;
  local_22 = (undefined2 *)param_4;
  local_a = (undefined2 *)0x3f1a;
  local_24 = FUN_1018_0034();
  local_28 = param_2;
  local_26 = (undefined4 *)param_3;
  local_a = &local_28;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined4 *)param_1;
  puVar1 = (undefined2 *)((int)*param_1 + 0x38);
  local_10 = 0x1018;
  local_12 = (undefined4 *)0x3f3c;
  local_e = puVar4;
  local_c = uVar5;
  iVar2 = (*(code *)*puVar1)();
  local_12 = puVar4;
  local_10 = uVar5;
  if (iVar2 == 0) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x60);
    local_14 = (undefined4 *)0x1018;
    local_16 = (undefined4 *)0x3f50;
    (*(code *)*puVar1)();
    uVar5 = 0;
  }
  else {
    local_14 = (undefined4 *)0x1018;
    local_16 = (undefined4 *)0x3f61;
    FUN_1008_3d6c();
    local_12 = (undefined4 *)local_a;
    local_14 = (undefined4 *)local_c;
    local_16 = local_e;
    local_1a = local_a;
    local_1c = local_c;
    local_1e = local_e;
    local_22 = local_a;
    local_24 = local_c;
    local_26 = local_e;
    iVar2 = CREATEWINDOWEX(0x1008,unaff_SS,local_e,local_c,local_a);
    local_12 = (undefined4 *)0x1080;
    local_14 = (undefined4 *)0x3fa3;
    iVar3 = FUN_1008_3e50();
    if (iVar3 == 0) {
      puVar1 = (undefined2 *)((int)*param_1 + 0x60);
      local_16 = (undefined4 *)0x1008;
      local_18 = 0x3fb7;
      local_14 = puVar4;
      local_12 = (undefined4 *)uVar5;
      (*(code *)*puVar1)();
    }
    if (iVar2 == 0) {
      uVar5 = 0;
    }
    else {
      if (iVar2 != *(int *)(puVar4 + 5)) {
        local_12 = (undefined4 *)0x1008;
        local_14 = (undefined4 *)0x70;
        local_16 = (undefined4 *)0x176;
        local_18 = 0x1008;
        local_1a = (undefined2 *)0x3fe9;
        FUN_1000_3dd2();
      }
      uVar5 = 1;
    }
  }
  return uVar5;
}



// ==== 1008:406c  FUN_1008_406c ====

/* WARNING: Removing unreachable block (ram,0x100840b1) */

void __stdcall16far
FUN_1008_406c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,int param_6,int param_7,int *param_8,undefined2 param_9,
             uint param_10,undefined2 param_11,undefined2 param_12,undefined2 param_13,
             undefined2 param_14)

{
  int iVar1;
  int iVar2;
  int *piVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  FUN_1028_6e40();
  if ((param_6 == 0) && (param_7 == 0)) {
    FUN_1000_3dd2(0x18d,0x70,0x1008);
  }
  if ((param_10 & 0x8000) != 0) {
    FUN_1000_3dd2(0x18e,0x70,0x1008);
  }
  uVar8 = 0;
  uVar7 = 0;
  param_10 = param_10 | 0x4000;
  iVar6 = *param_8;
  uVar4 = (undefined2)((ulong)param_8 >> 0x10);
  piVar3 = (int *)param_8;
  iVar5 = piVar3[1];
  iVar1 = piVar3[2] - *param_8;
  iVar2 = piVar3[3] - piVar3[1];
  uVar4 = FUN_1018_3966(param_6,param_7);
  FUN_1008_3eb4(param_1,param_2,param_3,param_4,param_5,uVar4,iVar2,iVar1,iVar5,iVar6,param_9,
                param_10,param_11,param_12,param_13,param_14,uVar7,uVar8);
  return;
}



// ==== 1008:4144  FUN_1008_4144 ====

void __stdcall16far FUN_1008_4144(undefined2 *param_1)

{
  undefined2 *puVar1;
  int iVar2;
  
  FUN_1028_6e40();
  iVar2 = (int)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xad2a;
  puVar1[1] = 0x1028;
  if ((((puVar1[10] != 0) && ((puVar1 != (undefined2 *)0x1a28 || (iVar2 != 0x1038)))) &&
      ((puVar1 != (undefined2 *)0x1a44 || (iVar2 != 0x1038)))) &&
     (((puVar1 != (undefined2 *)0x1a60 || (iVar2 != 0x1038)) &&
      ((puVar1 != (undefined2 *)0x1a7c || (iVar2 != 0x1038)))))) {
    FUN_1010_8ecc(0xeca,0x1000);
    FUN_1010_8ecc(0xefa,0x1000);
    FUN_1008_4704(puVar1,iVar2);
  }
  FUN_1008_8f96(puVar1,iVar2);
  return;
}



// ==== 1008:41fc  FUN_1008_41fc ====

void __stdcall16far FUN_1008_41fc(undefined4 *param_1)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  int iVar3;
  undefined2 in_DX;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  iVar3 = FUN_1018_0018();
  if (((undefined4 *)*(int *)(iVar3 + 0x1e) == (undefined4 *)param_1) &&
     (*(int *)(iVar3 + 0x20) == param_1._2_2_)) {
    iVar3 = FUN_1018_0018();
    *(undefined2 *)(iVar3 + 0x1e) = 0;
    *(undefined2 *)(iVar3 + 0x20) = 0;
  }
  iVar3 = FUN_1018_0018();
  if (((undefined4 *)*(int *)(iVar3 + 0x22) == (undefined4 *)param_1) &&
     (*(int *)(iVar3 + 0x24) == param_1._2_2_)) {
    iVar3 = FUN_1018_0018();
    *(undefined2 *)(iVar3 + 0x22) = 0;
    *(undefined2 *)(iVar3 + 0x24) = 0;
  }
  if ((*(int *)((undefined4 *)param_1 + 6) != 0) ||
     (*(int *)((int)(undefined4 *)param_1 + 0x1a) != 0)) {
    puVar2 = (undefined4 *)((undefined4 *)param_1)[6];
    puVar1 = (undefined2 *)((int)*puVar2 + 0x30);
    (*(code *)*puVar1)(0x1018,(undefined4 *)puVar2,(int)((ulong)puVar2 >> 0x10));
    *(undefined2 *)((undefined4 *)param_1 + 6) = 0;
    *(undefined2 *)((int)(undefined4 *)param_1 + 0x1a) = 0;
  }
  FUN_1008_38ee((undefined4 *)param_1,param_1._2_2_);
  uVar4 = 0x1008;
  FUN_1008_3aae((undefined4 *)param_1,param_1._2_2_);
  if (*(int *)((undefined4 *)param_1 + 5) != 0) {
    uVar4 = 0x1000;
    FUN_1000_3dd2(0x1b4,0x70,0x1008);
  }
  puVar1 = (undefined2 *)((int)*param_1 + 0x60);
  (*(code *)*puVar1)(uVar4,(undefined4 *)param_1,param_1._2_2_);
  return;
}



// ==== 1008:430e  FUN_1008_430e ====

void __stdcall16far FUN_1008_430e(undefined4 *param_1)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined4 *)param_1;
  if (*(int *)(puVar2 + 5) == 0) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x60);
    (*(code *)*puVar1)(0x1028,puVar2,uVar3);
  }
  else {
    puVar1 = (undefined2 *)((int)*param_1 + 0x34);
    (*(code *)*puVar1)(0x1028,puVar2,uVar3);
  }
  return;
}



// ==== 1008:434c  FUN_1008_434c ====

undefined2 __stdcall16far FUN_1008_434c(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  int unaff_DI;
  int iVar4;
  undefined2 unaff_SS;
  int local_8;
  
  uVar1 = FUN_1028_6e40();
  iVar4 = (int)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if (*(int *)(iVar3 + 0x14) != 0) {
    if (*(int *)(iVar3 + 0x14) == 1) {
      if ((iVar3 == 0x1a44) && (iVar4 == 0x1038)) {
        uVar1 = 0;
      }
      else {
        local_8 = 0x1008;
        uVar1 = FUN_1000_3dd2(0x1cf,0x70);
      }
    }
    else if (*(int *)(iVar3 + 0x14) == -1) {
      if ((iVar3 == 0x1a60) && (iVar4 == 0x1038)) {
        uVar1 = 0;
      }
      else {
        local_8 = 0x1008;
        uVar1 = FUN_1000_3dd2(0x1d1,0x70);
      }
    }
    else if (*(int *)(iVar3 + 0x14) == -2) {
      if ((iVar3 == 0x1a7c) && (iVar4 == 0x1038)) {
        uVar1 = 0;
      }
      else {
        local_8 = 0x1008;
        uVar1 = FUN_1000_3dd2(0x1d3,0x70);
      }
    }
    else {
      local_8 = *(int *)(iVar3 + 0x14);
      iVar2 = ISWINDOW(0x1028);
      if (iVar2 == 0) {
        FUN_1000_3dd2(0x1d7,0x70,0x1008);
      }
      iVar2 = FUN_1008_6c6c(0x11a2,&local_8,unaff_SS,*(undefined2 *)(iVar3 + 0x14));
      if ((iVar2 == 0) &&
         (iVar2 = FUN_1008_6c9a(0x11a2,&local_8,unaff_SS,*(undefined2 *)(iVar3 + 0x14)), iVar2 == 0)
         ) {
        FUN_1000_3dd2(0x1db,0x70,0x1008);
      }
      if ((local_8 == iVar3) && (unaff_DI == iVar4)) {
        uVar1 = 0;
      }
      else {
        uVar1 = FUN_1000_3dd2(0x1dc,0x70,0x1008);
      }
    }
  }
  return uVar1;
}



// ==== 1008:4704  FUN_1008_4704 ====

int __stdcall16far FUN_1008_4704(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  int unaff_SS;
  int iVar3;
  int iVar4;
  undefined2 local_8;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 0x14) == 0) {
    unaff_SS = 0;
  }
  else {
    local_8 = *(undefined2 *)(iVar1 + 0x14);
    FUN_1008_6c6c(0x11a2,&local_8,unaff_SS);
    iVar3 = *(int *)(iVar1 + 0x14);
    local_8 = *(undefined2 *)(iVar1 + 0x14);
    iVar4 = 0x1008;
    DESTROYWINDOW();
    if (iVar4 == 0) {
      if (*(int *)(iVar1 + 0x14) != iVar3) {
        FUN_1000_3dd2(0x223,0x70,0x1008);
      }
      FUN_1008_3aae(iVar1,uVar2);
      unaff_SS = iVar1;
    }
    else {
      iVar1 = FUN_1008_6c6c(0x11a2,&local_8,unaff_SS,iVar3);
      if (iVar1 != 0) {
        unaff_SS = 0x70;
        FUN_1000_3dd2(0x21f,0x70,0x1008);
      }
    }
  }
  return unaff_SS;
}



// ==== 1008:47ca  FUN_1008_47ca ====

void __stdcall16far
FUN_1008_47ca(undefined4 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  int *piVar3;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)((int)*param_1 + 0x4c);
  piVar3 = (int *)(*(code *)*puVar1)(0x1028,(undefined4 *)param_1,uVar2);
  if ((*piVar3 == 0) && (((int *)piVar3)[1] == 0)) {
    DEFWINDOWPROC(0x1028,param_2,param_3,param_4,param_5);
  }
  else {
    CALLWINDOWPROC(0x1028,param_2,param_3,param_4,param_5,*(undefined2 *)((undefined4 *)param_1 + 5)
                   ,*piVar3);
  }
  return;
}



// ==== 1008:49be  FUN_1008_49be ====

void __stdcall16far FUN_1008_49be(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  int iVar1;
  long lVar2;
  
  FUN_1028_6e40();
  lVar2 = FUN_1008_39be(*(undefined2 *)((int)param_3 + 6));
  if ((lVar2 == 0) || (iVar1 = FUN_1008_64ea(0,(int)((ulong)lVar2 >> 0x10),0,0), iVar1 == 0)) {
    FUN_1008_38ee(param_1,param_2);
  }
  return;
}



// ==== 1008:4aac  FUN_1008_4aac ====

int __cdecl16far FUN_1008_4aac(int param_1,undefined2 param_2,int param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  long lVar4;
  int iVar5;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x296,0x70,0x1008,param_1,param_2);
  iVar1 = FUN_1018_32ec(param_1,param_2);
  iVar5 = 0;
  do {
    if (iVar1 <= iVar5) {
      return 0;
    }
    lVar4 = FUN_1018_338e(param_1,param_2,iVar5);
    iVar3 = (int)((ulong)lVar4 >> 0x10);
    if (lVar4 == 0) {
      iVar3 = FUN_1018_330e(param_1,param_2,iVar5);
      if (iVar3 == param_3) {
        return param_1;
      }
    }
    else {
      iVar5 = param_3;
      iVar2 = FUN_1008_4aac(lVar4);
      if ((iVar2 != 0) || (iVar3 != 0)) {
        return iVar2;
      }
    }
    iVar5 = iVar5 + 1;
  } while( true );
}



// ==== 1008:4b7c  FUN_1008_4b7c ====

void __stdcall16far FUN_1008_4b7c(undefined4 param_1,int *param_2)

{
  undefined2 *puVar1;
  int iVar2;
  int iVar3;
  int extraout_DX;
  int extraout_DX_00;
  int *piVar4;
  undefined4 *puVar5;
  long lVar6;
  
  FUN_1028_6e40();
  piVar4 = (int *)param_2;
  puVar5 = (undefined4 *)((ulong)param_2 >> 0x10);
  if (*param_2 == 1) {
    if (piVar4[1] != 0) {
      FUN_1000_3dd2(0x2b3,0x70,0x1008);
    }
    if (DAT_1038_0244 == *(int *)((int)param_1 + 0x14)) {
      FUN_1008_8bc8(DAT_1038_0246);
      iVar3 = extraout_DX;
    }
    else {
      FUN_1018_3bde((int)param_1,param_1._2_2_);
      iVar3 = extraout_DX_00;
    }
    iVar2 = FUN_1008_4aac(piVar4[2],iVar3);
    if ((iVar2 == 0) && (iVar3 == 0)) {
      FUN_1010_8ecc(0xfe0,0x1000,piVar4[2]);
    }
    else {
      puVar1 = (undefined2 *)((int)*(undefined4 *)CONCAT22(iVar3,puVar5) + 0x18);
      (*(code *)*puVar1)(0x1008,puVar5,iVar3,piVar4);
    }
  }
  else {
    lVar6 = FUN_1018_42fa((int)param_1,param_1._2_2_,1,piVar4[1]);
    if ((lVar6 != 0) && (iVar3 = FUN_1008_64ea(0,(int)((ulong)lVar6 >> 0x10),0,0), iVar3 != 0)) {
      return;
    }
  }
  FUN_1008_38ee((int)param_1,param_1._2_2_);
  return;
}



// ==== 1008:4c9e  FUN_1008_4c9e ====

undefined4 __stdcall16far FUN_1008_4c9e(int param_1,int param_2,int param_3,int param_4)

{
  int iVar1;
  int local_1e [6];
  int *local_12;
  
  FUN_1028_6e40();
  if (((param_3 == 0) && (param_2 == 0)) && (param_1 == 0)) {
    local_12 = (int *)0x1028;
    local_1e[5] = 0x4cdb;
    _WSPRINTF();
  }
  else {
    local_12 = (int *)0xada6;
    local_1e[5] = 0x1038;
    local_1e[4] = 0x19e8;
    local_1e[3] = 0x1028;
    local_1e[2] = 0x4d02;
    _WSPRINTF();
  }
  FUN_1018_0034();
  local_12 = local_1e;
  local_1e[5] = 0x1018;
  local_1e[4] = 0x4d1e;
  iVar1 = GETCLASSINFO();
  if (iVar1 == 0) {
    local_1e[0] = param_4;
    local_1e[1] = 0x3af2;
    local_1e[2] = 0x1008;
    local_1e[4] = 0;
    local_1e[3] = 0;
    local_1e[5] = FUN_1018_0034();
    local_12 = (int *)0x4da3;
    iVar1 = REGISTERCLASS();
    if (iVar1 == 0) {
      FUN_1028_01ba();
    }
  }
  else if (local_1e[0] != param_4) {
    local_12 = (int *)0x1080;
    local_1e[5] = 0x4d45;
    FUN_1000_3dd2();
  }
  return 0x103819e8;
}



// ==== 1008:4dbe  FUN_1008_4dbe ====

void __stdcall16far
FUN_1008_4dbe(undefined4 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 in_DX;
  undefined2 extraout_DX;
  undefined2 extraout_DX_00;
  undefined4 uVar4;
  ulong uVar5;
  undefined *puVar6;
  undefined4 *puVar7;
  
  FUN_1028_6e40();
  uVar2 = FUN_1018_0018();
  FUN_1008_0388(0x300,0x70,0x1008,uVar2,in_DX);
  uVar2 = extraout_DX;
  iVar3 = FUN_1018_0018();
  if ((*(int *)(iVar3 + 0x30) == 0) && (*(int *)(iVar3 + 0x32) == 0)) {
    FUN_1000_3dd2();
  }
  FUN_1008_94d8((undefined4 *)param_1,param_1._2_2_);
  puVar1 = (undefined2 *)((int)*param_1 + 0x68);
  puVar7 = param_1;
  iVar3 = (*(code *)*puVar1)();
  if (iVar3 != 0) {
    puVar1 = (undefined2 *)((int)*param_1 + 0x9c);
    (*(code *)*puVar1)(0x1008,(undefined4 *)param_1,param_1._2_2_,puVar7);
  }
  FUN_1018_3a5e((undefined4 *)param_1,param_1._2_2_,0,0,0,0x1f);
  FUN_1018_42c6((undefined4 *)param_1,param_1._2_2_,1,1,0,0,0,0x1f);
  uVar4 = FUN_1008_5af2((undefined4 *)param_1,param_1._2_2_);
  FUN_1018_3a5e(uVar4,0,0,0,0x1f);
  FUN_1018_42c6(uVar4,1,1,0,0,0,0x1f);
  puVar6 = &UNK_1018_4eb3;
  uVar5 = GETCAPTURE();
  uVar2 = (undefined2)(uVar5 >> 0x10);
  if ((int)uVar5 != 0) {
    puVar6 = (undefined *)(uVar5 & 0xffff);
    SENDMESSAGE(0x1080,0,0,0,0x1f);
    uVar2 = extraout_DX_00;
  }
  iVar3 = FUN_1018_0018(param_3,param_4,param_2,puVar6);
  FUN_1010_8ecc(0x101e,0x1000,*(undefined2 *)(iVar3 + 0x30),*(undefined2 *)(iVar3 + 0x32));
  iVar3 = FUN_1018_0018(*(undefined2 *)((int)uVar4 + 0x14));
  iVar3 = WINHELP(0x1018,param_3,param_4,param_2,*(undefined2 *)(iVar3 + 0x30),
                  *(undefined2 *)(iVar3 + 0x32));
  if (iVar3 == 0) {
    FUN_1020_ae60(0xffff,0,0xf107);
  }
  FUN_1008_9502((undefined4 *)param_1,param_1._2_2_);
  return;
}



// ==== 1008:4f94  FUN_1008_4f94 ====

void __cdecl16far FUN_1008_4f94(void)

{
  FUN_1008_06f4(0x1a98,0x248,0x1038);
  return;
}



// ==== 1008:4fb0  FUN_1008_4fb0 ====

undefined4 __stdcall16far FUN_1008_4fb0(void)

{
  FUN_1028_6e40();
  return 0x10380248;
}



// ==== 1008:4fe6  FUN_1008_4fe6 ====

int * __stdcall16far FUN_1008_4fe6(int param_1,int param_2,int *param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_3 >> 0x10);
  do {
    if (((int *)param_3)[2] == 0) {
      param_3._0_2_ = (int *)0x0;
      param_3._2_2_ = 0;
LAB_1008_501f:
      return (int *)CONCAT22(param_3._2_2_,(int *)param_3);
    }
    if ((param_2 == *(int *)param_3) && (param_1 == ((int *)param_3)[1])) {
      param_3._2_2_ = uVar1;
      goto LAB_1008_501f;
    }
    param_3._0_2_ = (int *)param_3 + 5;
  } while( true );
}



// ==== 1008:502e  FUN_1008_502e ====

undefined2 __stdcall16far
FUN_1008_502e(undefined4 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             uint param_5)

{
  uint *puVar1;
  code *pcVar2;
  undefined2 *puVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  long lVar7;
  undefined1 local_42 [4];
  undefined2 local_3e;
  undefined1 local_38 [20];
  undefined2 local_24;
  undefined2 uStack_20;
  undefined2 uStack_1e;
  undefined4 *local_1c;
  uint *local_12;
  uint *puStack_10;
  uint *local_e;
  uint *local_c;
  undefined2 uStack_a;
  undefined2 local_8;
  
  uVar6 = 0x1028;
  FUN_1028_6e40();
  local_1c = (undefined4 *)param_1;
  if (param_5 == 0x111) {
    puVar3 = (undefined2 *)((int)*param_1 + 0x48);
    iVar4 = (*(code *)*puVar3)();
    if (iVar4 == 0) {
      puVar3 = (undefined2 *)((int)*param_1 + 0x5c);
      uStack_1e = 0x1028;
      uStack_20 = 0x5086;
      uVar6 = (*(code *)*puVar3)();
    }
    else {
      uVar6 = 1;
    }
  }
  else {
    puVar3 = (undefined2 *)((int)*param_1 + 0x1c);
    local_e = (uint *)(*(code *)*puVar3)();
    iVar4 = (((uint)local_e ^ param_5) & 0xff) * 8;
    local_c = (uint *)CONCAT22(0x1038,(uint *)(iVar4 + 0x11e8));
    if ((param_5 == *local_c) && (local_e == (uint *)*(uint *)(iVar4 + 0x11ee))) {
      lVar7 = CONCAT22(*(int *)(iVar4 + 0x11ec),*(int *)(iVar4 + 0x11ea));
      if ((*(int *)(iVar4 + 0x11ea) == 0) && (*(int *)(iVar4 + 0x11ec) == 0)) {
        puVar3 = (undefined2 *)((int)*param_1 + 0x5c);
        uVar6 = (*(code *)*puVar3)();
      }
      else if (param_5 < 0xc000) {
LAB_1008_5274:
        if (0xbfff < param_5) {
          lVar7 = CONCAT22(0x40b,uVar6);
          FUN_1000_3dd2();
        }
        puStack_10 = (uint *)((ulong)lVar7 >> 0x10);
        local_12 = (uint *)lVar7;
        pcVar2 = (code *)*(undefined2 *)((int)local_12 + 6);
        switch(*(undefined2 *)((int)local_12 + 4)) {
        case 1:
          FUN_1028_0548();
          uVar6 = (*pcVar2)();
          break;
        case 2:
          uVar6 = (*pcVar2)();
          break;
        case 3:
          FUN_1008_395c();
          FUN_1028_a0fc();
          uVar6 = (*pcVar2)();
          break;
        case 4:
          FUN_1028_0414();
          FUN_1008_3670();
          local_3e = param_4;
          local_24 = param_2;
          local_1c = (undefined4 *)FUN_1028_a0fc();
          FUN_1008_39be();
          local_1c = (undefined4 *)0x53a3;
          uVar6 = (*pcVar2)();
          local_3e = 0;
          local_24 = 0;
          local_1c = (undefined4 *)local_38;
          uStack_1e = 0x1008;
          uStack_20 = 0x53c8;
          FUN_1008_4144();
          local_1c = (undefined4 *)local_42;
          uStack_1e = 0x1008;
          uStack_20 = 0x53d4;
          FUN_1028_06c8();
          break;
        case 5:
          FUN_1008_395c();
          FUN_1028_a0fc();
          uVar6 = (*pcVar2)();
          break;
        case 6:
          FUN_1008_395c();
          FUN_1028_a0fc();
          uVar6 = (*pcVar2)();
          break;
        case 7:
          uVar6 = (*pcVar2)();
          break;
        case 8:
          uVar6 = (*pcVar2)();
          break;
        case 9:
          FUN_1028_a0fc();
          FUN_1008_8bc8();
          uVar6 = (*pcVar2)();
          break;
        case 10:
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0xb:
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0xc:
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0xd:
          FUN_1028_a0fc();
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0xe:
          FUN_1028_a0fc();
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0xf:
          FUN_1028_a0fc();
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0x10:
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0x11:
          FUN_1008_395c();
          FUN_1028_a0fc();
          FUN_1008_395c();
          local_1c = (undefined4 *)0x55c5;
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0x12:
          FUN_1028_0548();
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0x13:
          FUN_1008_8bc8();
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0x14:
          FUN_1008_8bc8();
          FUN_1028_a0fc();
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0x15:
          FUN_1008_395c();
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0x16:
          FUN_1008_395c();
          FUN_1028_a0fc();
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0x17:
          FUN_1008_395c();
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0x18:
          FUN_1008_395c();
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0x19:
          FUN_1008_395c();
          FUN_1028_a0fc();
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0x1a:
          FUN_1028_a0fc();
          FUN_1008_395c();
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0x1b:
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0x1c:
          (*pcVar2)();
          uVar6 = 1;
          break;
        case 0x1d:
          uVar6 = (*pcVar2)();
          break;
        case 0x1e:
          uVar6 = (*pcVar2)();
          break;
        case 0x1f:
          uVar6 = (*pcVar2)();
          break;
        case 0x20:
          (*pcVar2)();
          uVar6 = 0;
          break;
        case 0x21:
          (*pcVar2)();
          uVar6 = 0;
          break;
        default:
          FUN_1000_3dd2();
          uVar6 = 0;
        }
      }
      else {
LAB_1008_5868:
        if (param_5 < 0xc000) {
          lVar7 = CONCAT22(0x4ae,uVar6);
          FUN_1000_3dd2();
        }
        puStack_10 = (uint *)((ulong)lVar7 >> 0x10);
        local_12 = (uint *)lVar7;
        uVar6 = (*(code *)*(undefined2 *)((int)local_12 + 6))();
      }
    }
    else {
      *local_c = param_5;
      *(uint *)(iVar4 + 0x11ee) = (uint)local_e;
      for (; local_e != (uint *)0x0; local_e = (uint *)*local_e) {
        if (param_5 < 0xc000) {
          puVar1 = (uint *)*(undefined2 *)((int)local_e + 4);
          local_c = (uint *)CONCAT22(uStack_a,puVar1);
          local_e = (uint *)*(int *)((int)local_e + 2);
          uVar6 = 0x1008;
          lVar7 = FUN_1008_4fe6();
          if (lVar7 != 0) {
            puVar1[1] = (uint)lVar7;
            puVar1[2] = (uint)((ulong)lVar7 >> 0x10);
            goto LAB_1008_5274;
          }
        }
        else {
          local_12 = (uint *)*(int *)((int)local_e + 2);
          puStack_10 = (uint *)*(int *)((int)local_e + 4);
          while( true ) {
            local_c = (uint *)CONCAT22(uStack_a,puStack_10);
            local_e = local_12;
            uVar6 = 0x1008;
            lVar7 = FUN_1008_4fe6();
            if (lVar7 == 0) break;
            puVar1 = (uint *)*(undefined2 *)((int)lVar7 + 4);
            if (*puVar1 < 0xc000) {
              local_c = (uint *)CONCAT22(uStack_a,(uint *)0x1008);
              lVar7 = 0x3f91008;
              uVar6 = 0x1000;
              FUN_1000_3dd2();
            }
            puStack_10 = (uint *)((ulong)lVar7 >> 0x10);
            local_12 = (uint *)lVar7;
            if (*puVar1 == param_5) {
              uVar5 = (undefined2)((ulong)local_c >> 0x10);
              ((uint *)local_c)[1] = (uint)local_12;
              ((uint *)local_c)[2] = (uint)puStack_10;
              goto LAB_1008_5868;
            }
            local_12 = (uint *)((int)local_12 + 10);
          }
        }
      }
      ((uint *)local_c)[1] = 0;
      ((uint *)local_c)[2] = 0;
      puVar3 = (undefined2 *)((int)*param_1 + 0x5c);
      uVar6 = (*(code *)*puVar3)();
    }
  }
  return uVar6;
}



// ==== 1008:58be  FUN_1008_58be ====

undefined2 __stdcall16far FUN_1008_58be(undefined4 *param_1,int param_2)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 *puVar4;
  long lVar5;
  int iVar6;
  int local_8;
  
  FUN_1028_6e40();
  puVar4 = (undefined2 *)0x1028;
  iVar6 = 0x58eb;
  FUN_1028_a0fc();
  if (iVar6 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = (undefined2)((ulong)param_1 >> 0x10);
    if (param_2 == 0) {
      local_8 = 0;
    }
    else {
      local_8 = param_2;
      iVar6 = 0x1028;
      iVar2 = ISWINDOW(0x1028);
      if (iVar2 == 0) {
        FUN_1000_3dd2(0x4cc,0x70,0x1008);
      }
      if (DAT_1038_0262 == *(int *)((undefined4 *)param_1 + 5)) {
        return 1;
      }
      puVar4 = (undefined2 *)0x1008;
      lVar5 = FUN_1008_39be(param_2);
      if (lVar5 != 0) {
        puVar4 = (undefined2 *)0x1008;
        iVar2 = FUN_1008_64ea(0,0,0,0);
        if (iVar2 != 0) {
          return 1;
        }
      }
    }
    if ((local_8 < 0) && (local_8 != -0x8000)) {
      puVar4 = (undefined2 *)&DAT_1038_1010;
      FUN_1010_8ecc(0x1058,0x1000,local_8);
    }
    puVar1 = (undefined2 *)((int)*param_1 + 0x14);
    uVar3 = (*(code *)*puVar1)(puVar4,(undefined4 *)param_1,uVar3,0,0,0,0,local_8,iVar6);
  }
  return uVar3;
}



// ==== 1008:59d2  FUN_1008_59d2 ====

undefined2 __stdcall16far FUN_1008_59d2(int param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = 0x1080;
  iVar1 = ISWINDOW(0x1028,param_2);
  if (iVar1 == 0) {
    uVar2 = 0x1000;
    FUN_1000_3dd2(0x4e8,0x70,0x1008);
  }
  iVar1 = ISWINDOW(uVar2,param_1);
  if (iVar1 == 0) {
    FUN_1000_3dd2(0x4e9,0x70,0x1008);
  }
  do {
    if (param_2 == param_1) {
      return 1;
    }
    param_1 = FUN_1028_38ee(param_1);
  } while (param_1 != 0);
  return 0;
}



// ==== 1008:5a58  FUN_1008_5a58 ====

undefined4 __stdcall16far FUN_1008_5a58(undefined4 param_1)

{
  undefined2 *puVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 *puVar5;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x4f8,0x70,0x1008,(int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 0x14) == 0) {
    iVar3 = 0;
    iVar4 = 0;
  }
  else {
    puVar5 = (undefined4 *)FUN_1018_39e4((int)param_1,param_1._2_2_);
    while( true ) {
      iVar4 = (int)((ulong)puVar5 >> 0x10);
      if (((undefined4 *)puVar5 == (undefined4 *)0x0) && (iVar4 == 0)) break;
      puVar1 = (undefined2 *)((int)*puVar5 + 0x68);
      iVar3 = iVar4;
      iVar2 = (*(code *)*puVar1)(0x1018,(undefined4 *)puVar5);
      if (iVar2 != 0) goto LAB_1008_5aec;
      puVar5 = (undefined4 *)FUN_1018_39e4(iVar4,iVar4);
    }
    iVar3 = 0;
    iVar4 = 0;
  }
LAB_1008_5aec:
  return CONCAT22(iVar4,iVar3);
}



// ==== 1008:5af2  FUN_1008_5af2 ====

undefined2 __stdcall16far FUN_1008_5af2(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  
  FUN_1028_6e40();
  if ((((int)param_1 == 0) && (param_1._2_2_ == 0)) || (*(int *)((int)param_1 + 0x14) == 0)) {
    uVar2 = 0;
  }
  else {
    FUN_1008_0388(0x50c,0x70,0x1008,(int)param_1,param_1._2_2_);
    iVar3 = *(int *)((int)param_1 + 0x14);
    while (iVar1 = FUN_1028_38ee(iVar3), iVar1 != 0) {
      iVar3 = iVar1;
    }
    uVar2 = FUN_1008_395c(iVar3);
  }
  return uVar2;
}



// ==== 1008:5b72  FUN_1008_5b72 ====

undefined2 __stdcall16far FUN_1008_5b72(undefined4 *param_1)

{
  undefined2 *puVar1;
  int iVar2;
  long lVar3;
  int iVar4;
  undefined2 uVar5;
  
  FUN_1028_6e40();
  if ((((undefined4 *)param_1 == (undefined4 *)0x0) && (param_1._2_2_ == 0)) ||
     (*(int *)((undefined4 *)param_1 + 5) == 0)) {
    uVar5 = 0;
  }
  else {
    FUN_1008_0388(0x51b,0x70,0x1008,(undefined4 *)param_1,param_1._2_2_);
    puVar1 = (undefined2 *)((int)*param_1 + 0x68);
    iVar4 = param_1._2_2_;
    iVar2 = (*(code *)*puVar1)(0x1008,(undefined4 *)param_1);
    lVar3 = CONCAT22(param_1._2_2_,iVar4);
    if (iVar2 == 0) {
      lVar3 = FUN_1008_5a58((undefined4 *)param_1,param_1._2_2_);
    }
    if (lVar3 == 0) {
      uVar5 = 0;
    }
    else {
      do {
        uVar5 = (undefined2)lVar3;
        lVar3 = FUN_1008_5a58(lVar3);
      } while (lVar3 != 0);
    }
  }
  return uVar5;
}



// ==== 1008:5c4a  FUN_1008_5c4a ====

undefined2 __stdcall16far FUN_1008_5c4a(int param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  long lVar5;
  
  FUN_1028_6e40();
  uVar4 = 0x1080;
  uVar3 = param_3;
  iVar1 = GETDLGITEM(0x1028,param_2);
  if (iVar1 != 0) {
    iVar2 = GETTOPWINDOW(0x1080,iVar1,uVar3);
    if (iVar2 != 0) {
      lVar5 = FUN_1008_5c4a(param_1,param_2,iVar1);
      if (lVar5 != 0) {
        return (int)lVar5;
      }
    }
    if (param_1 == 0) {
      uVar3 = FUN_1008_395c(iVar1);
      return uVar3;
    }
    uVar4 = 0x1008;
    lVar5 = FUN_1008_39be(iVar1);
    if (lVar5 != 0) {
      return (int)lVar5;
    }
  }
  iVar1 = GETTOPWINDOW(uVar4,param_3);
  while( true ) {
    if (iVar1 == 0) {
      return 0;
    }
    lVar5 = FUN_1008_5c4a(param_1,param_2,iVar1);
    if (lVar5 != 0) break;
    iVar1 = GETNEXTWINDOW(0x1008,2);
  }
  return (int)lVar5;
}



// ==== 1008:5d4e  FUN_1008_5d4e ====

void __stdcall16far
FUN_1008_5d4e(int param_1,int param_2,undefined2 param_3,undefined2 param_4,undefined2 param_5,
             undefined2 param_6)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  long lVar4;
  
  FUN_1028_6e40();
  iVar1 = GETTOPWINDOW(0x1028);
  while (iVar1 != 0) {
    if (param_1 == 0) {
      uVar3 = 0x1080;
      SENDMESSAGE(0x1080,param_3,param_4,param_5,param_6);
    }
    else {
      lVar4 = FUN_1008_39be(iVar1);
      iVar2 = (int)((ulong)lVar4 >> 0x10);
      if (lVar4 != 0) {
        FUN_1008_3754(param_3,param_4,param_5,param_6,*(undefined2 *)(iVar2 + 0x14),iVar2,iVar2);
      }
      uVar3 = 0x1008;
    }
    if (param_2 != 0) {
      iVar2 = GETTOPWINDOW(uVar3,iVar1);
      uVar3 = 0x1080;
      if (iVar2 != 0) {
        FUN_1008_5d4e(param_1,param_2,param_3,param_4,param_5,param_6,iVar1);
        uVar3 = 0x1008;
      }
    }
    iVar1 = GETNEXTWINDOW(uVar3,2);
  }
  return;
}



// ==== 1008:5e1c  FUN_1008_5e1c ====

undefined4 __stdcall16far FUN_1008_5e1c(void)

{
  FUN_1028_6e40();
  return 0;
}



// ==== 1008:5e38  FUN_1008_5e38 ====

void __stdcall16far
FUN_1008_5e38(undefined4 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 *puVar1;
  long lVar2;
  
  FUN_1028_6e40();
  puVar1 = (undefined2 *)((int)*param_1 + 0x40);
  lVar2 = (*(code *)*puVar1)(0x1028,(undefined4 *)param_1,(int)((ulong)param_1 >> 0x10),param_4);
  if (lVar2 == 0) {
    SETSCROLLPOS(0x1028,param_2,param_3,param_4);
  }
  else {
    FUN_1018_7160(lVar2,param_2,param_3);
  }
  return;
}



// ==== 1008:5f66  FUN_1008_5f66 ====

void __stdcall16far
FUN_1008_5f66(undefined4 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  undefined2 *puVar1;
  long lVar2;
  
  FUN_1028_6e40();
  puVar1 = (undefined2 *)((int)*param_1 + 0x40);
  lVar2 = (*(code *)*puVar1)(0x1028,(undefined4 *)param_1,(int)((ulong)param_1 >> 0x10),param_6);
  if (lVar2 == 0) {
    GETSCROLLRANGE(0x1028,param_2,param_3,param_4,param_5,param_6);
  }
  else {
    FUN_1018_718a(lVar2,param_2,param_3,param_4,param_5);
  }
  return;
}



// ==== 1008:5fd6  FUN_1008_5fd6 ====

void __stdcall16far FUN_1008_5fd6(undefined4 *param_1,undefined2 param_2,int param_3)

{
  undefined2 *puVar1;
  long lVar2;
  
  FUN_1028_6e40();
  if (param_3 == 3) {
    FUN_1008_5fd6((undefined4 *)param_1,param_1._2_2_,param_2,0);
    FUN_1008_5fd6((undefined4 *)param_1,param_1._2_2_,param_2,1);
  }
  else {
    puVar1 = (undefined2 *)((int)*param_1 + 0x40);
    lVar2 = (*(code *)*puVar1)(0x1028,(undefined4 *)param_1,param_1._2_2_,param_3);
    if (lVar2 == 0) {
      FUN_1018_489c((undefined4 *)param_1,param_1._2_2_,param_2,param_3);
    }
    else {
      FUN_1018_4454(lVar2,param_2);
    }
  }
  return;
}



// ==== 1008:6060  FUN_1008_6060 ====

/* WARNING: Removing unreachable block (ram,0x100862bf) */

void __stdcall16far
FUN_1008_6060(undefined2 param_1,undefined2 param_2,int param_3,int param_4,undefined4 param_5,
             int param_6,uint param_7,uint param_8,uint param_9)

{
  undefined2 *puVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 uVar5;
  long lVar6;
  undefined4 uVar7;
  undefined4 *puVar8;
  int iVar9;
  undefined2 uVar10;
  undefined2 local_e;
  
  uVar5 = 0x1038;
  FUN_1028_6e40();
  if (((param_6 != 0) && (param_6 != 1)) && (param_6 != 2)) {
    local_e = 0x1028;
    FUN_1000_3dd2();
  }
  iVar9 = 0;
  if ((param_3 == 0) && (param_4 == 0)) {
    local_e = param_1;
    iVar9 = 0x60de;
    FUN_1018_3e44();
  }
  else {
    uVar5 = *(undefined2 *)(param_3 + 4);
  }
  if (param_6 != 1) {
    BEGINDEFERWINDOWPOS();
  }
  local_e = 0x6105;
  iVar2 = GETTOPWINDOW();
  do {
    uVar4 = 0x1080;
    if (iVar2 == 0) {
      if (param_6 == 1) {
        if (((int)param_5 == 0) && (param_5._2_2_ == 0)) {
          local_e = 0x70;
          FUN_1000_3dd2(0x5e9);
        }
        local_e = (int)param_5;
        COPYRECT();
      }
      else {
        if ((param_7 != 0) && (iVar9 != 0)) {
          local_e = 0x1080;
          uVar4 = 0x1008;
          puVar8 = (undefined4 *)FUN_1008_395c();
          if ((param_6 == 2) && (((int)param_5 == 0 && (param_5._2_2_ == 0)))) {
            local_e = 0x70;
            uVar4 = 0x1000;
            puVar8 = (undefined4 *)CONCAT22(0x6238,(undefined4 *)puVar8);
            FUN_1000_3dd2(0x5f5);
          }
          local_e = (int)register0x00000010 + -0xc;
          puVar1 = (undefined2 *)((int)*puVar8 + 0x3c);
          (*(code *)*puVar1)(uVar4,(undefined4 *)puVar8,(int)((ulong)puVar8 >> 0x10),0);
          local_e = (int)register0x00000010 + -0xc;
          uVar4 = 0x1008;
          FUN_1008_62da();
        }
        local_e = uVar4;
        iVar9 = ENDDEFERWINDOWPOS();
        if ((iVar9 == 0) && (*(int *)&DAT_1038_1bfa != 0)) {
          local_e = 0x1080;
          uVar3 = GETWINFLAGS();
          if ((uVar3 & 0x4000) == 0) {
            FUN_1010_8ecc(0x108c,0x1000);
          }
        }
      }
      return;
    }
    local_e = 0x1080;
    uVar4 = 0x1080;
    iVar9 = 0x6129;
    uVar3 = GETDLGCTRLID();
    if (uVar3 != param_7) {
      iVar2 = iVar9;
      if ((param_9 <= uVar3) && (uVar3 <= param_8)) {
        iVar2 = 0x1080;
        uVar4 = 0x1008;
        local_e = iVar9;
        lVar6 = FUN_1008_39be();
        if (lVar6 != 0) {
          iVar9 = 0x361;
          local_e = iVar2;
          SENDMESSAGE(0x1008,&local_e,unaff_SS,0,0x361);
          goto LAB_1008_610b;
        }
      }
      iVar9 = -0x10;
      uVar10 = 0xfff0;
      local_e = iVar2;
      uVar7 = GETWINDOWLONG(uVar4,0xfff0);
      SETWINDOWLONG(0x1080,(int)uVar7,(uint)((ulong)uVar7 >> 0x10) | 0x400,uVar10);
    }
LAB_1008_610b:
    iVar2 = GETNEXTWINDOW(0x1080,2);
  } while( true );
}



// ==== 1008:62da  FUN_1008_62da ====

void __cdecl16far FUN_1008_62da(undefined2 *param_1,int param_2,int *param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined4 uVar3;
  
  FUN_1028_6e40();
  if (param_2 == 0) {
    FUN_1000_3dd2();
  }
  if (((int *)param_3 == (int *)0x0) && (param_3._2_2_ == 0)) {
    FUN_1000_3dd2();
  }
  iVar1 = GETPARENT();
  if (iVar1 == 0) {
    FUN_1000_3dd2(0x613);
  }
  FUN_1018_06ec();
  uVar2 = FUN_1018_08b8((int)register0x00000010 + -0xc);
  GETWINDOWRECT(0x1018,uVar2);
  uVar3 = FUN_1018_0878((int)register0x00000010 + -0xc,unaff_SS);
  SCREENTOCLIENT(0x1018,uVar3);
  uVar3 = FUN_1018_0894((int)register0x00000010 + -0xc,unaff_SS);
  SCREENTOCLIENT(0x1018,uVar3);
  iVar1 = FUN_1018_0a04((int)register0x00000010 + -0xc,unaff_SS,(int *)param_3,param_3._2_2_);
  if (iVar1 == 0) {
    if (((undefined2 *)param_1 == (undefined2 *)0x0) && (param_1._2_2_ == 0)) {
      SETWINDOWPOS(0x1018,0x14,((int *)param_3)[3] - ((int *)param_3)[1],
                   ((int *)param_3)[2] - *param_3,((int *)param_3)[1],*param_3,0);
    }
    else {
      uVar2 = DEFERWINDOWPOS(0x1018,0x14,((int *)param_3)[3] - ((int *)param_3)[1],
                             ((int *)param_3)[2] - *param_3,((int *)param_3)[1],*param_3,0,param_2);
      *param_1 = uVar2;
    }
  }
  return;
}



// ==== 1008:6482  FUN_1008_6482 ====

void __stdcall16far
FUN_1008_6482(undefined4 *param_1,undefined2 *param_2,undefined2 param_3,int param_4)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  undefined4 local_a;
  
  uVar2 = 0x1028;
  FUN_1028_6e40();
  if (param_4 == 0) {
    local_a = "wincore.cpp";
    uVar2 = 0x1000;
    FUN_1000_3dd2(0x630);
  }
  local_a = (char *)CONCAT22(param_3,param_2);
  local_a = (char *)CONCAT22(param_4,*(undefined2 *)local_a);
  puVar1 = (undefined2 *)((int)*param_1 + 0x14);
  (*(code *)*puVar1)(uVar2,(undefined4 *)param_1,(int)((ulong)param_1 >> 0x10),0,0,&local_a);
  return;
}



// ==== 1008:64ea  FUN_1008_64ea ====

void __stdcall16far FUN_1008_64ea(undefined4 *param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 *puVar1;
  
  FUN_1028_6e40();
  puVar1 = (undefined2 *)((int)*param_1 + 100);
  (*(code *)*puVar1)(0x1028,(undefined4 *)param_1,(int)((ulong)param_1 >> 0x10),param_2,param_3,
                     DAT_1038_11dc,DAT_1038_11de,DAT_1038_11da,DAT_1038_11d8);
  return;
}



// ==== 1008:6522  FUN_1008_6522 ====

undefined2 __stdcall16far FUN_1008_6522(void)

{
  FUN_1028_6e40();
  return 0;
}



// ==== 1008:66c2  FUN_1008_66c2 ====

int __stdcall16far FUN_1008_66c2(undefined4 *param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 *puVar5;
  undefined1 local_2e [10];
  undefined1 local_24 [18];
  int local_12;
  undefined2 *local_10;
  undefined2 **ppuStack_e;
  undefined2 *puStack_c;
  undefined2 **ppuStack_a;
  
  FUN_1028_6e40();
  ppuStack_a = (undefined2 **)(undefined4 *)param_1;
  puStack_c = (undefined2 *)param_2;
  ppuStack_e = &local_10;
  local_10 = (undefined2 *)0x1028;
  uVar4 = 0x1008;
  local_12 = 0x66e1;
  FUN_1008_67de();
  iVar2 = DAT_1038_0262;
  if (DAT_1038_0262 == *(int *)((undefined4 *)param_1 + 5)) {
    ppuStack_a = (undefined2 **)0x70;
    puStack_c = (undefined2 *)0x672;
    ppuStack_e = (undefined2 **)0x1008;
    uVar4 = 0x1000;
    local_10 = (undefined2 *)0x670a;
    FUN_1000_3dd2();
  }
  DAT_1038_0262 = *(int *)((undefined4 *)param_1 + 5);
  local_12 = 0;
  puStack_c = (undefined2 *)0x6722;
  ppuStack_a = (undefined2 **)uVar4;
  FUN_1010_6e90();
  ppuStack_a = (undefined2 **)local_24;
  puStack_c = (undefined2 *)&DAT_1038_1010;
  puVar5 = (undefined2 *)0x1080;
  ppuStack_e = (undefined2 **)0x672e;
  iVar3 = CATCH();
  if (iVar3 == 0) {
    ppuStack_a = &local_10;
    puStack_c = (undefined2 *)param_1._2_2_;
    ppuStack_e = (undefined2 **)(undefined4 *)param_1;
    puVar1 = (undefined2 *)((int)*param_1 + 0x50);
    local_10 = (undefined2 *)0x1080;
    local_12 = 0x6746;
    (*(code *)*puVar1)();
    local_12 = 1;
  }
  else {
    ppuStack_a = (undefined2 **)0x1038;
    puStack_c = (undefined2 *)0x422;
    ppuStack_e = (undefined2 **)0x1080;
    puVar5 = (undefined2 *)&DAT_1038_1010;
    local_10 = (undefined2 *)0x675a;
    iVar3 = FUN_1010_6f8a();
    if (iVar3 == 0) {
      ppuStack_a = (undefined2 **)0xf108;
      puStack_c = (undefined2 *)0x10;
      ppuStack_e = (undefined2 **)0xffff;
      local_10 = (undefined2 *)&DAT_1038_1010;
      puVar5 = (undefined2 *)0x1020;
      local_12 = 0x67a6;
      FUN_1020_ae60();
      if (local_12 != 0) {
        ppuStack_a = (undefined2 **)0x1008;
        puStack_c = (undefined2 *)0x70;
        ppuStack_e = (undefined2 **)0x684;
        local_10 = (undefined2 *)0x1020;
        puVar5 = (undefined2 *)0x1000;
        local_12 = 0x67c3;
        FUN_1000_3dd2();
      }
    }
    else if (local_12 != 0) {
      ppuStack_a = (undefined2 **)0x1008;
      puStack_c = (undefined2 *)0x70;
      ppuStack_e = (undefined2 **)0x67e;
      local_10 = (undefined2 *)&DAT_1038_1010;
      puVar5 = (undefined2 *)0x1000;
      local_12 = 0x678b;
      FUN_1000_3dd2();
    }
  }
  ppuStack_a = (undefined2 **)local_2e;
  ppuStack_e = (undefined2 **)0x67cc;
  puStack_c = puVar5;
  FUN_1000_057a();
  DAT_1038_0262 = iVar2;
  return local_12;
}



// ==== 1008:67de  FUN_1008_67de ====

undefined2 * __stdcall16far
FUN_1008_67de(undefined2 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  FUN_1008_0388(0x68e,0x70,0x1008,param_3,param_4);
  *param_1 = param_2;
  param_1[1] = param_3;
  param_1[2] = param_4;
  param_1[3] = 0;
  return param_1;
}



// ==== 1008:6824  FUN_1008_6824 ====

/* WARNING: Removing unreachable block (ram,0x100868f6) */
/* WARNING: Removing unreachable block (ram,0x10086936) */

int __stdcall16far FUN_1008_6824(undefined2 param_1,int param_2,int param_3,int param_4)

{
  int iVar1;
  int iVar2;
  long lVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int *piVar8;
  int *piVar9;
  undefined2 uVar11;
  char *pcVar10;
  int iVar12;
  
  FUN_1028_6e40();
  iVar12 = 1;
  if ((param_3 != 0) || (param_4 != 0)) {
    FUN_1018_0068();
    iVar1 = FINDRESOURCE(0x1018,0xf0,0,param_3,param_4);
    if ((iVar1 != 0) && (iVar1 = LOADRESOURCE(), iVar1 != 0)) {
      iVar2 = 0x1080;
      piVar9 = (int *)LOCKRESOURCE();
      while ((iVar12 != 0 && (*piVar9 != 0))) {
        piVar8 = (int *)piVar9;
        uVar11 = (undefined2)((ulong)piVar9 >> 0x10);
        iVar7 = *piVar9;
        iVar6 = piVar8[1];
        pcVar10 = (char *)CONCAT22(uVar11,piVar8 + 4);
        uVar4 = piVar8[2];
        if ((piVar8[3] != 0) || (0xfffd < uVar4)) {
          pcVar10 = "wincore.cpp";
          iVar7 = 0x6aa;
          iVar6 = iVar2;
          FUN_1000_3dd2(0x6aa,0x70,0x1008);
          iVar2 = 0x1000;
        }
        if ((CARRY2((uint)(int *)pcVar10,uVar4)) || (0xfffd < (int)(int *)pcVar10 + uVar4)) {
          pcVar10 = "wincore.cpp";
          iVar7 = 0x6ab;
          iVar6 = iVar2;
          FUN_1000_3dd2(0x6ab,0x70,0x1008);
          iVar2 = 0x1000;
        }
        if (((iVar6 == 0x401) || (iVar6 == 0x403)) &&
           (*(char *)((int)(int *)pcVar10 + (uVar4 - 1)) != '\0')) {
          iVar7 = 0x6b3;
          FUN_1000_3dd2(0x6b3,0x70,0x1008);
          iVar6 = iVar2;
        }
        iVar2 = 0x1018;
        iVar5 = param_2;
        lVar3 = FUN_1018_4794(param_1,param_2,iVar6,iVar7,0,iVar6,iVar7);
        if (lVar3 == -1) {
          iVar12 = 0;
        }
        piVar9 = (int *)CONCAT22(iVar7,(int *)(iVar6 + iVar5));
      }
      GLOBALUNLOCK(iVar2,iVar1,iVar1,param_4);
      FREERESOURCE(0x1080,iVar1);
    }
  }
  if (iVar12 != 0) {
    FUN_1018_42c6(param_1,param_2,0,0,0,0,0,0x364);
  }
  return iVar12;
}



// ==== 1008:6a20  FUN_1008_6a20 ====

/* WARNING: Removing unreachable block (ram,0x10086ac0) */

void __stdcall16far FUN_1008_6a20(undefined2 param_1,undefined2 param_2,int param_3)

{
  uint uVar1;
  undefined2 uVar2;
  int local_40;
  undefined1 local_3e [20];
  int local_2a;
  undefined2 local_1e;
  undefined2 uStack_1a;
  undefined2 uStack_18;
  undefined1 *puStack_16;
  
  FUN_1028_6e40();
  FUN_1008_9678();
  FUN_1008_3670();
  local_40 = GETTOPWINDOW();
  while (local_40 != 0) {
    local_2a = local_40;
    uVar2 = 0x1080;
    local_1e = GETDLGCTRLID();
    if (param_3 != 0) {
      puStack_16 = local_3e;
      uStack_18 = 0x1080;
      uVar2 = 0x1018;
      uStack_1a = 0x6aad;
      uVar1 = FUN_1018_3a5e();
      if ((uVar1 & 0x2000) != 0) {
        uVar2 = 0x1018;
        FUN_1018_399c();
      }
    }
    uStack_18 = 0x6b1e;
    puStack_16 = (undefined1 *)uVar2;
    FUN_1008_9b56();
    local_40 = GETNEXTWINDOW();
  }
  local_2a = 0;
  FUN_1008_4144();
  return;
}



// ==== 1008:6b70  FUN_1008_6b70 ====

undefined2 __stdcall16far FUN_1008_6b70(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (((*(int *)(iVar1 + 0x3c) == 0) || (*(int *)(iVar1 + 0x3c) == -0x1ffe)) ||
     (*(int *)(iVar1 + 0x3c) == -0x1fff)) {
    uVar2 = 0;
  }
  else {
    uVar2 = 1;
  }
  return uVar2;
}



// ==== 1008:6bb8  FUN_1008_6bb8 ====

void __cdecl16far FUN_1008_6bb8(void)

{
  FUN_1008_6c3c(0x11a2);
  FUN_1008_4144(0x1a7c,0x1038);
  FUN_1008_4144(0x1a60,0x1038);
  FUN_1008_4144(0x1a44,0x1038);
  FUN_1008_4144(0x1a28,0x1038);
  return;
}



// ==== 1008:6c3c  FUN_1008_6c3c ====

void __stdcall16far FUN_1008_6c3c(int param_1)

{
  FUN_1028_6e40();
  FUN_1018_cd0e(param_1 + 0x16,0x1038);
  FUN_1018_cd0e(param_1,0x1038);
  return;
}



// ==== 1008:6c6c  FUN_1008_6c6c ====

void __stdcall16far
FUN_1008_6c6c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  FUN_1018_d008(param_1,0x1038,param_2,param_3,param_4);
  return;
}



// ==== 1008:6c9a  FUN_1008_6c9a ====

void __stdcall16far
FUN_1008_6c9a(int param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  FUN_1018_d008(param_1 + 0x16,0x1038,param_2,param_3,param_4);
  return;
}



// ==== 1008:6d0e  FUN_1008_6d0e ====

undefined2 __cdecl16far FUN_1008_6d0e(void)

{
  undefined2 *puVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  uint uVar5;
  uint extraout_DX;
  uint extraout_DX_00;
  uint uVar6;
  undefined2 uVar7;
  bool bVar8;
  undefined2 local_e;
  undefined2 uVar9;
  int iVar10;
  long lVar11;
  
  FUN_1028_6e40();
  if ((DAT_1038_05ae == 0) && (DAT_1038_05b0 == 0)) {
    FUN_1010_8ecc(0x12e8,0x1000);
  }
  if ((DAT_1038_05ae != 0) || (DAT_1038_05b0 != 0)) {
    bVar8 = DAT_1038_05ae == 0;
    DAT_1038_05ae = DAT_1038_05ae + -1;
    uVar5 = DAT_1038_05b0 - bVar8;
    DAT_1038_05b0 = uVar5;
    if ((DAT_1038_05ae == 0) && (uVar5 == 0)) {
      iVar2 = FUN_1018_0018();
      uVar6 = uVar5;
      if ((iVar2 != 0) || (uVar5 != 0)) {
        if ((*(int *)(iVar2 + 0x9e) != 0) || (*(int *)(iVar2 + 0xa0) != 0)) {
          puVar1 = (undefined2 *)(iVar2 + 0x9e);
          iVar2 = 0x1018;
          (*(code *)*puVar1)();
          uVar6 = extraout_DX;
        }
        if ((*(int *)(iVar2 + 0xa2) != 0) || (*(int *)(iVar2 + 0xa4) != 0)) {
          (*(code *)*(undefined2 *)(iVar2 + 0xa2))(0x1018);
          uVar6 = extraout_DX_00;
        }
      }
      FUN_1028_29ea();
      FUN_1028_052c();
      FUN_1008_8bac();
      iVar2 = 0x1008;
      FUN_1008_3940();
      if ((iVar2 != 0) || (uVar5 != 0)) {
        if ((*(int *)(iVar2 + 0x96) != 0) || (*(int *)(iVar2 + 0x98) != 0)) {
          puVar1 = (undefined2 *)(iVar2 + 0x96);
          iVar2 = *(int *)(iVar2 + 0x98);
          uVar3 = FUN_1028_a28a(*puVar1);
          if (*(uint *)(iVar2 + 0x94) <= uVar3) goto LAB_1008_6f44;
        }
        if (*(int *)(iVar2 + 0x94) != 0) {
          if ((*(int *)(iVar2 + 0x96) != 0) || (*(int *)(iVar2 + 0x98) != 0)) {
            iVar10 = *(int *)(iVar2 + 0x98);
            FUN_1028_a28a(*(undefined2 *)(iVar2 + 0x96));
            FUN_1028_7e20(*(undefined2 *)(iVar10 + 0x96),*(undefined2 *)(iVar10 + 0x98));
          }
          lVar11 = (ulong)uVar5 << 0x10;
          local_e = FUN_1028_8192(0);
          uVar7 = (undefined2)((ulong)lVar11 >> 0x10);
          iVar2 = *(int *)((int)lVar11 + 0x94);
          uVar9 = 0x6eaa;
          uVar4 = FUN_1028_7e41();
          *(undefined2 *)(iVar2 + 0x96) = uVar4;
          *(uint *)(iVar2 + 0x98) = uVar6;
          if ((*(int *)(iVar2 + 0x96) == 0) && (*(int *)(iVar2 + 0x98) == 0)) {
            iVar10 = 0x1000;
            uVar9 = 0x1322;
            local_e = 0x1028;
            FUN_1010_8ecc(0x1322,0x1000,*(undefined2 *)(iVar2 + 0x94));
            if (iVar10 != 0) {
              uVar9 = 0x6efa;
              uVar4 = FUN_1028_7e41();
              *(undefined2 *)(iVar10 + 0x96) = uVar4;
              *(uint *)(iVar10 + 0x98) = uVar6;
              if ((*(int *)(iVar10 + 0x96) == 0) && (*(int *)(iVar10 + 0x98) == 0)) {
                uVar9 = 0x54;
                local_e = 0x1028;
                FUN_1000_3dd2(0x54,0x122,0x1008);
              }
            }
          }
          FUN_1028_8192(local_e,uVar9);
        }
      }
    }
  }
LAB_1008_6f44:
  if ((DAT_1038_05ae == 0) && (DAT_1038_05b0 == 0)) {
    uVar4 = 0;
  }
  else {
    uVar4 = 1;
  }
  return uVar4;
}



// ==== 1008:6f68  FUN_1008_6f68 ====

int __stdcall16far FUN_1008_6f68(int param_1,int param_2,undefined2 param_3,int param_4,int param_5)

{
  FUN_1028_6e40();
  FUN_1018_cb04(param_1,0x1038,10);
  FUN_1018_cb04(param_1 + 0x16,0x1038,4);
  if ((param_4 == 0) && (param_5 == 0)) {
    FUN_1000_3dd2(0x68,0x122,0x1008);
  }
  if ((param_2 != 1) && (param_2 != 2)) {
    FUN_1000_3dd2(0x69,0x122,0x1008);
  }
  FUN_1018_cb9e(param_1 + 0x16,0x1038,7);
  *(int *)(param_1 + 0x2c) = param_4;
  *(int *)(param_1 + 0x2e) = param_5;
  *(undefined2 *)(param_1 + 0x30) = param_3;
  *(int *)(param_1 + 0x32) = param_2;
  return param_1;
}



// ==== 1008:700e  FUN_1008_700e ====

undefined4 __stdcall16far FUN_1008_700e(int param_1,int param_2)

{
  undefined2 uVar1;
  int extraout_DX;
  int iVar2;
  undefined2 unaff_SS;
  undefined4 local_1a;
  int local_10;
  int local_e;
  int *local_c;
  int local_8;
  
  iVar2 = 0x1028;
  FUN_1028_6e40();
  if ((*(int *)(param_1 + 0x2c) == 0) && (*(int *)(param_1 + 0x2e) == 0)) {
    _local_c = (int *)0x1220077;
    local_e = 0x1028;
    iVar2 = 0x1000;
    local_10 = 0x7043;
    FUN_1000_3dd2();
  }
  if ((*(int *)(param_1 + 0x32) != 1) && (*(int *)(param_1 + 0x32) != 2)) {
    _local_c = (int *)0x1220078;
    local_10 = 0x7068;
    local_e = iVar2;
    FUN_1000_3dd2();
    iVar2 = 0x1000;
  }
  if (param_2 == 0) {
    local_8 = 0;
    local_e = 0;
  }
  else {
    _local_c = (int *)CONCAT22(unaff_SS,&local_10);
    local_e = param_1;
    local_10 = iVar2;
    iVar2 = FUN_1008_6c6c();
    if (iVar2 == 0) {
      _local_c = (int *)CONCAT22(unaff_SS,&local_10);
      local_e = param_1;
      local_10 = 0x1008;
      iVar2 = FUN_1008_6c9a();
      if (iVar2 == 0) {
        _local_c = (int *)0x1008710e;
        FUN_1008_0b44();
        _local_c = (int *)0x3a121008;
        local_e = 0x711c;
        uVar1 = FUN_1028_8192();
        _local_c = (int *)CONCAT22(*(undefined2 *)(param_1 + 0x2c),0x1028);
        local_e = 0x7130;
        FUN_1008_0550();
        _local_c = (int *)CONCAT22(extraout_DX,param_2);
        local_10 = param_1 + 0x16;
        local_e = 0x1038;
        FUN_1000_746a();
        _local_c = (int *)CONCAT22(uVar1,0x1000);
        local_e = 0x7157;
        FUN_1028_8192();
        local_8 = 0x1008;
        _local_c = (int *)0x10287162;
        FUN_1008_0b44();
        iVar2 = *(int *)(param_1 + 0x30);
        _local_c = (int *)CONCAT22(extraout_DX,(int *)(iVar2 + 0x1008));
        *_local_c = param_2;
        if (*(int *)(param_1 + 0x32) == 2) {
          *(int *)(iVar2 + 0x100a) = param_2;
        }
        local_e = extraout_DX;
      }
      else {
        local_1a = (int *)CONCAT22(local_e,(int *)(local_10 + *(int *)(param_1 + 0x30)));
        if ((*local_1a != 0) && (*local_1a != param_2)) {
          _local_c = (int *)0x1220083;
          local_e = 0x1008;
          local_10 = 0x70f5;
          FUN_1000_3dd2();
        }
        *local_1a = param_2;
        local_8 = local_10;
      }
    }
    else {
      local_8 = local_10;
    }
  }
  return CONCAT22(local_e,local_8);
}



// ==== 1008:719e  FUN_1008_719e ====

void __stdcall16far
FUN_1008_719e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  undefined2 unaff_SS;
  undefined2 *puVar2;
  undefined2 uVar3;
  undefined2 local_8;
  
  FUN_1028_6e40();
  local_8 = param_4;
  iVar1 = FUN_1008_6c6c(param_1,&local_8,unaff_SS);
  if (iVar1 != 0) {
    local_8 = 0x1008;
    FUN_1000_3dd2(0xa9,0x122);
  }
  local_8 = 0;
  FUN_1008_0b44();
  local_8 = param_4;
  uVar3 = 0x1038;
  puVar2 = (undefined2 *)FUN_1018_d07e(param_1,0x1038);
  *puVar2 = param_2;
  ((undefined2 *)puVar2)[1] = param_3;
  local_8 = uVar3;
  FUN_1008_0b44();
  return;
}



// ==== 1008:7216  FUN_1008_7216 ====

void __stdcall16far FUN_1008_7216(int param_1,int param_2)

{
  int iVar1;
  undefined2 unaff_DI;
  undefined2 unaff_SS;
  int *piVar2;
  int local_8;
  
  FUN_1028_6e40();
  local_8 = param_2;
  iVar1 = FUN_1008_6c9a(param_1,&local_8,unaff_SS);
  if (iVar1 != 0) {
    piVar2 = (int *)CONCAT22(unaff_DI,(int *)(local_8 + *(int *)(param_1 + 0x30)));
    if ((*piVar2 != param_2) && (*piVar2 != 0)) {
      local_8 = 0x1008;
      piVar2 = (int *)0x12200b9;
      FUN_1000_3dd2(0xb9,0x122);
    }
    if ((*(int *)(param_1 + 0x32) == 2) && (((int *)piVar2)[1] != param_2)) {
      local_8 = 0x1008;
      FUN_1000_3dd2(0xbb,0x122);
    }
  }
  local_8 = param_2;
  iVar1 = FUN_1008_6c6c(param_1,&local_8,unaff_SS);
  if ((iVar1 != 0) &&
     (*(int *)CONCAT22(unaff_DI,(int *)(local_8 + *(int *)(param_1 + 0x30))) != param_2)) {
    local_8 = 0x1008;
    FUN_1000_3dd2(0xc0,0x122);
  }
  local_8 = param_2;
  FUN_1018_d178(param_1,0x1038);
  return;
}



// ==== 1008:730c  FUN_1008_730c ====

void __stdcall16far FUN_1008_730c(int param_1)

{
  undefined2 *puVar1;
  int *piVar2;
  undefined2 *puVar3;
  undefined4 *unaff_SS;
  undefined4 *puVar4;
  int *piVar5;
  undefined2 local_e;
  undefined4 *puVar6;
  undefined2 local_a;
  undefined4 *puVar7;
  
  FUN_1028_6e40();
  local_e = (undefined2 *)0x7328;
  puVar4 = (undefined4 *)FUN_1000_74a0();
  puVar7 = (undefined4 *)puVar4;
  while ((puVar7 != (undefined4 *)0x0 || ((int)((ulong)puVar4 >> 0x10) != 0))) {
    local_a = (int)register0x00000010 + -8;
    local_e = &local_e;
    puVar3 = (undefined2 *)0x1018;
    FUN_1018_d26e(param_1 + 0x16,0x1038,(int)register0x00000010 + -0xc,unaff_SS);
    puVar6 = unaff_SS;
    puVar7 = unaff_SS;
    if ((*(int *)(param_1 + 0x32) != 1) && (*(int *)(param_1 + 0x32) != 2)) {
      local_a = 0x122;
      local_e = (undefined2 *)0x1018;
      puVar3 = (undefined2 *)0x1000;
      FUN_1000_3dd2();
      puVar6 = (undefined4 *)((int)(undefined2 *)&DAT_1038_00d2 + 1);
      puVar7 = (undefined4 *)0x1008;
    }
    piVar2 = (int *)((int)puVar6 + *(int *)(param_1 + 0x30));
    piVar5 = (int *)CONCAT22(local_a,piVar2);
    if (((undefined2 *)*piVar5 != local_e) && (*piVar5 != 0)) {
      puVar7 = (undefined4 *)0x1008;
      local_a = 0x122;
      puVar6 = (undefined4 *)((int)(undefined2 *)&DAT_1038_00d4 + 1);
      piVar5 = (int *)CONCAT22(0x73b7,piVar2);
      local_e = puVar3;
      FUN_1000_3dd2();
      puVar3 = (undefined2 *)0x1000;
    }
    *piVar5 = 0;
    if (*(int *)(param_1 + 0x32) == 2) {
      if ((undefined2 *)((int *)piVar5)[1] != local_e) {
        puVar7 = (undefined4 *)0x1008;
        local_a = 0x122;
        puVar6 = (undefined4 *)((int)(undefined2 *)&DAT_1038_00d8 + 1);
        piVar5 = (int *)CONCAT22(0x73eb,(int *)piVar5);
        local_e = puVar3;
        FUN_1000_3dd2();
        puVar3 = (undefined2 *)0x1000;
      }
      ((int *)piVar5)[1] = 0;
    }
    if ((puVar6 != (undefined4 *)0x0) || (local_a != 0)) {
      puVar7 = (undefined4 *)0x1;
      puVar1 = (undefined2 *)((int)*(undefined4 *)CONCAT22(local_a,puVar6) + 4);
      local_e = puVar3;
      (*(code *)*puVar1)();
    }
  }
  local_e = (undefined2 *)0x744f;
  FUN_1018_cc7e();
  return;
}



// ==== 1008:7458  FUN_1008_7458 ====

undefined2 __stdcall16far
FUN_1008_7458(undefined2 param_1,undefined2 param_2,undefined2 param_3,int param_4,
             undefined2 param_5)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  undefined2 extraout_DX;
  undefined4 uVar4;
  undefined2 uVar5;
  
  FUN_1028_6e40();
  uVar5 = 0xffff;
  uVar4 = FUN_1010_d4dc(param_1,param_2,param_3,param_4,param_5);
  uVar3 = (undefined2)((ulong)uVar4 >> 0x10);
  if ((int)uVar4 != 0) {
    if (param_4 == 0) {
      puVar2 = (undefined4 *)FUN_1018_0018();
      puVar1 = (undefined2 *)((int)*puVar2 + 0x38);
      uVar4 = (*(code *)*puVar1)(0x1018,puVar2,uVar3);
      uVar3 = (undefined2)((ulong)uVar4 >> 0x10);
      if ((int)uVar4 == 0) goto LAB_1008_7513;
    }
    puVar2 = (undefined4 *)FUN_1018_0018();
    puVar1 = (undefined2 *)((int)*puVar2 + 0x3c);
    uVar4 = (*(code *)*puVar1)(0x1018,puVar2,uVar3);
    uVar5 = (undefined2)((ulong)uVar4 >> 0x10);
    if ((int)uVar4 == 0) {
      puVar2 = (undefined4 *)FUN_1018_0018();
      puVar1 = (undefined2 *)((int)*puVar2 + 0x50);
      uVar5 = (*(code *)*puVar1)(0x1018,puVar2,uVar5);
    }
    else {
      uVar3 = FUN_1018_0018();
      FUN_1008_0388(0x2f,0xae5e,0x1028,uVar3,uVar5);
      uVar5 = extraout_DX;
      puVar2 = (undefined4 *)FUN_1018_0018();
      puVar1 = (undefined2 *)((int)*puVar2 + 0x40);
      uVar5 = (*(code *)*puVar1)(0x1018,puVar2,uVar5);
    }
  }
LAB_1008_7513:
  FUN_1010_da7c();
  return uVar5;
}



// ==== 1008:76a0  FUN_1008_76a0 ====

void __cdecl16far FUN_1008_76a0(void)

{
  FUN_1008_06f4(0x1ad4,0x2fa,0x1038);
  return;
}



// ==== 1008:76bc  FUN_1008_76bc ====

undefined4 __stdcall16far FUN_1008_76bc(void)

{
  FUN_1028_6e40();
  return 0x103802fa;
}



// ==== 1008:7792  FUN_1008_7792 ====

undefined4 __stdcall16far FUN_1008_7792(void)

{
  FUN_1028_6e40();
  return 0x10381ad0;
}



// ==== 1008:79d0  FUN_1008_79d0 ====

void __stdcall16far FUN_1008_79d0(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xb092;
  puVar1[1] = 0x1028;
  if (puVar1[10] != 0) {
    FUN_1010_8ecc(0x16a2,0x1000);
    FUN_1010_8ecc(0x16d8,0x1000);
    FUN_1008_4704(puVar1,uVar2);
  }
  FUN_1008_4144(puVar1,uVar2);
  return;
}



// ==== 1008:7a34  FUN_1008_7a34 ====

undefined2 __stdcall16far
FUN_1008_7a34(undefined4 *param_1,int param_2,int param_3,undefined2 param_4,int param_5)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int iVar5;
  int in_DX;
  int extraout_DX;
  undefined4 *puVar6;
  undefined2 uVar7;
  undefined4 uVar8;
  
  FUN_1028_6e40();
  if (param_5 != 0) {
    uVar8 = FUN_1010_7498(0xffff,param_4,param_5);
    in_DX = (int)((ulong)uVar8 >> 0x10);
    if ((int)uVar8 == 0) {
      FUN_1000_3dd2(0xbc,0x12e,0x1008);
      in_DX = extraout_DX;
    }
  }
  if ((param_2 == 0) && (param_3 == 0)) {
    param_2 = FUN_1018_0116();
    param_3 = in_DX;
  }
  if ((param_2 != 0) || (param_3 != 0)) {
    FUN_1008_0388(0xc2,0x12e,0x1008,param_2,param_3);
  }
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined4 *)param_1;
  *(undefined2 *)((int)puVar6 + 0x1e) = param_4;
  *(int *)(puVar6 + 8) = param_5;
  iVar2 = FUN_1028_a0fc();
  if ((iVar2 == 0) && (*(int *)(puVar6 + 7) == 0)) {
    *(undefined2 *)(puVar6 + 7) = *(undefined2 *)((int)puVar6 + 0x1e);
  }
  iVar2 = FUN_1008_8670(0,param_4,param_5);
  if (iVar2 == 0) {
    FUN_1000_3dd2(0xcb,0x12e,0x1008);
    puVar1 = (undefined2 *)((int)*param_1 + 0x60);
    (*(code *)*puVar1)(0x1000,puVar6,uVar7);
    uVar7 = 0;
  }
  else {
    uVar3 = FUN_1018_0068();
    FUN_1008_3d6c(puVar6,uVar7);
    uVar4 = FUN_1018_3966(param_2,param_3);
    iVar2 = CREATEDIALOG(0x1018,0x752e,0x1008,uVar4,param_4,param_5);
    iVar5 = FUN_1008_3e50(iVar2,uVar3);
    if (iVar5 == 0) {
      puVar1 = (undefined2 *)((int)*param_1 + 0x60);
      (*(code *)*puVar1)(0x1008,puVar6,uVar7);
    }
    if (iVar2 == 0) {
      uVar7 = 0;
    }
    else {
      if (iVar2 != *(int *)(puVar6 + 5)) {
        FUN_1000_3dd2(0xda,0x12e,0x1008);
      }
      uVar7 = 1;
    }
  }
  return uVar7;
}



// ==== 1008:7caa  FUN_1008_7caa ====

undefined2 * __stdcall16far
FUN_1008_7caa(undefined2 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             int param_5)

{
  int iVar1;
  
  FUN_1028_6e40();
  FUN_1008_3670((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xb092;
  ((undefined2 *)param_1)[1] = 0x1028;
  if ((param_5 != 0) && (iVar1 = FUN_1010_7498(0xffff,param_4,param_5), iVar1 == 0)) {
    FUN_1000_3dd2(0xfc,0x12e,0x1008);
  }
  FUN_1028_9c4e((undefined2 *)param_1 + 0xe,param_1._2_2_,0,0xc);
  ((undefined2 *)param_1)[0x12] = param_2;
  ((undefined2 *)param_1)[0x13] = param_3;
  ((undefined2 *)param_1)[0xf] = param_4;
  ((undefined2 *)param_1)[0x10] = param_5;
  iVar1 = FUN_1028_a0fc();
  if (iVar1 == 0) {
    ((undefined2 *)param_1)[0xe] = ((undefined2 *)param_1)[0xf];
  }
  return param_1;
}



// ==== 1008:7d88  FUN_1008_7d88 ====

undefined2 * __stdcall16far
FUN_1008_7d88(undefined2 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  FUN_1008_3670((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xb092;
  ((undefined2 *)param_1)[1] = 0x1028;
  FUN_1028_9c4e((undefined2 *)param_1 + 0xe,param_1._2_2_,0,0xc);
  ((undefined2 *)param_1)[0x12] = param_2;
  ((undefined2 *)param_1)[0x13] = param_3;
  ((undefined2 *)param_1)[0xf] = param_4;
  ((undefined2 *)param_1)[0x10] = 0;
  ((undefined2 *)param_1)[0xe] = param_4;
  return param_1;
}



// ==== 1008:7e08  FUN_1008_7e08 ====

undefined2 __stdcall16far FUN_1008_7e08(undefined4 param_1,undefined2 param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(int *)(iVar1 + 0x1e) != 0) || (*(int *)(iVar1 + 0x20) != 0)) {
    FUN_1000_3dd2(0x110,0x12e,0x1008);
  }
  if (*(int *)(iVar1 + 0x22) != 0) {
    FUN_1000_3dd2(0x111,0x12e,0x1008);
  }
  *(undefined2 *)(iVar1 + 0x22) = param_2;
  return 1;
}



// ==== 1008:7e78  FUN_1008_7e78 ====

undefined2 __stdcall16far FUN_1008_7e78(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 in_DX;
  undefined2 extraout_DX;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(int *)(iVar2 + 0x14) != 0) {
    FUN_1000_3dd2(0x11a,0x12e,0x1008);
    in_DX = extraout_DX;
  }
  uVar4 = 0;
  uVar1 = FUN_1018_0018(0);
  FUN_1020_aba6(uVar1,in_DX,uVar4);
  uVar1 = FUN_1020_ab04(*(undefined2 *)(iVar2 + 0x24),*(undefined2 *)(iVar2 + 0x26));
  FUN_1008_3d6c(iVar2,uVar3);
  return uVar1;
}



// ==== 1008:7ede  FUN_1008_7ede ====

void __stdcall16far FUN_1008_7ede(undefined2 param_1,undefined2 param_2)

{
  undefined2 uVar1;
  undefined2 extraout_DX;
  undefined2 uVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  FUN_1008_3e50();
  FUN_1008_3aae(param_1,param_2);
  uVar3 = 1;
  uVar2 = extraout_DX;
  uVar1 = FUN_1018_0018(1);
  FUN_1020_aba6(uVar1,uVar2,uVar3);
  return;
}



// ==== 1008:7f12  FUN_1008_7f12 ====

undefined2 __stdcall16far FUN_1008_7f12(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (((*(int *)(iVar2 + 0x1e) == 0) && (*(int *)(iVar2 + 0x20) == 0)) &&
     (*(int *)(iVar2 + 0x22) == 0)) {
    FUN_1000_3dd2(0x132,0x12e,0x1008);
  }
  FUN_1008_7e78(iVar2,uVar3);
  if ((*(int *)(iVar2 + 0x1e) == 0) && (*(int *)(iVar2 + 0x20) == 0)) {
    uVar1 = FUN_1018_0034();
    uVar1 = DIALOGBOXINDIRECT(0x1018,0x752e,0x1008,uVar1,*(undefined2 *)(iVar2 + 0x22));
  }
  else {
    uVar1 = FUN_1018_0068();
    uVar1 = DIALOGBOX(0x1018,0x752e,0x1008,uVar1,*(undefined2 *)(iVar2 + 0x1e),
                      *(undefined2 *)(iVar2 + 0x20));
  }
  FUN_1008_7ede(iVar2,uVar3);
  return uVar1;
}



// ==== 1008:7fe0  FUN_1008_7fe0 ====

undefined2 __cdecl16far FUN_1008_7fe0(void)

{
  undefined2 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  int in_DX;
  undefined2 unaff_SS;
  undefined1 auStack_c [4];
  undefined4 *local_8;
  
  FUN_1028_6e40();
  iVar2 = FUN_1018_0116();
  if ((iVar2 != 0) || (in_DX != 0)) {
    _local_8 = (undefined4 *)CONCAT22(in_DX,(undefined4 *)0xe145);
    puVar1 = (undefined2 *)((int)*_local_8 + 0x14);
    iVar2 = (*(code *)*puVar1)(0x1018,0xe145,in_DX,auStack_c + -4);
    if (iVar2 != 0) {
      return 1;
    }
  }
  puVar3 = (undefined4 *)FUN_1018_0018(auStack_c + -4);
  puVar1 = (undefined2 *)((int)*puVar3 + 0x14);
  uVar4 = (*(code *)*puVar1)(0x1018,puVar3,unaff_SS);
  return uVar4;
}



// ==== 1008:8074  FUN_1008_8074 ====

undefined2 __stdcall16far FUN_1008_8074(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  long lVar4;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar1 = FUN_1008_6824(iVar2,uVar3,*(undefined2 *)(iVar2 + 0x1e),*(undefined2 *)(iVar2 + 0x20));
  if (iVar1 == 0) {
    uVar3 = 0;
  }
  else {
    iVar1 = FUN_1008_66c2(iVar2,uVar3,0);
    if (iVar1 == 0) {
      FUN_1010_8ecc(0x171a,0x1000);
      FUN_1018_5aca(iVar2,uVar3,3);
      uVar3 = 0;
    }
    else {
      lVar4 = FUN_1018_4682(iVar2,uVar3,0xe145);
      if (lVar4 != 0) {
        iVar1 = FUN_1008_7fe0();
        if (iVar1 == 0) {
          uVar3 = 0;
        }
        else {
          uVar3 = 5;
        }
        FUN_1018_4258(uVar3,(int)((ulong)lVar4 >> 0x10),uVar3);
      }
      uVar3 = 1;
    }
  }
  return uVar3;
}



// ==== 1008:8130  FUN_1008_8130 ====

void __stdcall16far FUN_1008_8130(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  
  FUN_1028_6e40();
  iVar1 = FUN_1008_66c2(param_1,param_2,1);
  if (iVar1 == 0) {
    FUN_1010_8ecc(0x174a,0x1000);
  }
  else {
    FUN_1018_5aca(param_1,param_2,1);
  }
  return;
}



// ==== 1008:849e  FUN_1008_849e ====

undefined2 __stdcall16far FUN_1008_849e(undefined4 param_1,int param_2,int param_3)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  if ((param_2 == 0) && (param_3 == 0)) {
    uVar3 = (undefined2)((ulong)param_1 >> 0x10);
    if (*(int *)((int)param_1 + 0x1c) != 0) {
      param_2 = *(int *)((int)param_1 + 0x1c);
      param_3 = 2;
    }
  }
  if ((param_2 == 0) && (param_3 == 0)) {
    uVar3 = 0;
  }
  else {
    puVar2 = (undefined4 *)FUN_1018_0018(1,param_2,param_3);
    puVar1 = (undefined2 *)((int)*puVar2 + 0x68);
    (*(code *)*puVar1)(0x1018,puVar2,param_3);
    uVar3 = 1;
  }
  return uVar3;
}



// ==== 1008:8526  FUN_1008_8526 ====

undefined4 __stdcall16far FUN_1008_8526(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(int *)((int)param_1 + 0x1c) == 0) {
    uVar2 = 0;
    uVar1 = 0;
  }
  else {
    uVar2 = *(undefined2 *)((int)param_1 + 0x1c);
    uVar1 = 2;
  }
  return CONCAT22(uVar1,uVar2);
}



// ==== 1008:8562  FUN_1008_8562 ====

void __stdcall16far FUN_1008_8562(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_434c(param_1,param_2);
  return;
}



// ==== 1008:8670  FUN_1008_8670 ====

/* WARNING: Removing unreachable block (ram,0x100887f7) */
/* WARNING: Removing unreachable block (ram,0x1008878c) */

undefined2 __stdcall16far FUN_1008_8670(int param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  uint uVar5;
  
  FUN_1028_6e40();
  if ((param_2 == 0) && (param_3 == 0)) {
    FUN_1000_3dd2(0x20e,0x12e,0x1008);
  }
  uVar1 = FUN_1018_0068();
  iVar2 = FINDRESOURCE(0x1018,5,0,param_2,param_3);
  if (iVar2 == 0) {
    iVar2 = FUN_1028_a0fc();
    if (iVar2 == 0) {
      FUN_1010_8ecc(0x17f6,0x1000,param_2);
    }
    else {
      FUN_1010_8ecc(0x17c6,0x1000,param_2,param_3);
    }
    uVar1 = 0;
  }
  else if (param_1 == 0) {
    uVar1 = 1;
  }
  else {
    iVar3 = LOADRESOURCE(0x1080,iVar2);
    if (iVar3 == 0) {
      FUN_1010_8ecc(0x182a,0x1000,0,iVar2,uVar1);
      uVar1 = 1;
    }
    else {
      uVar4 = LOCKRESOURCE(0x1080,iVar3);
      uVar5 = *(uint *)((int)uVar4 + 2);
      GLOBALUNLOCK(0x1080,iVar3);
      FREERESOURCE(0x1080,iVar3);
      if ((uVar5 & 0x1000) == 0) {
        if ((uVar5 & 0x4000) == 0) {
          iVar2 = FUN_1028_a0fc();
          if (iVar2 == 0) {
            FUN_1010_8ecc(0x18f2,0x1000,param_2);
          }
          else {
            FUN_1010_8ecc(0x18bc,0x1000,param_2,param_3);
          }
          uVar1 = 0;
        }
        else {
          uVar1 = 1;
        }
      }
      else {
        iVar2 = FUN_1028_a0fc();
        if (iVar2 == 0) {
          FUN_1010_8ecc(0x188a,0x1000,param_2);
        }
        else {
          FUN_1010_8ecc(0x185c,0x1000,param_2,param_3);
        }
        uVar1 = 0;
      }
    }
  }
  return uVar1;
}



// ==== 1008:885c  FUN_1008_885c ====

void __cdecl16far FUN_1008_885c(void)

{
  FUN_1008_76a0();
  return;
}



// ==== 1008:886e  FUN_1008_886e ====

undefined4 __stdcall16far FUN_1008_886e(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1008_79d0(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1008:88b2  FUN_1008_88b2 ====

bool __stdcall16far FUN_1008_88b2(undefined2 param_1,undefined2 param_2,int param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined1 local_104 [240];
  undefined2 uStack_14;
  undefined2 uStack_12;
  undefined2 uStack_10;
  undefined2 uStack_e;
  undefined1 *puStack_c;
  
  uVar2 = 0x1028;
  FUN_1028_6e40();
  if (param_3 == 0) {
    puStack_c = (undefined1 *)0x1b;
    uStack_e = 0x1028;
    uVar2 = 0x1000;
    uStack_10 = 0x88db;
    FUN_1000_3dd2();
  }
  puStack_c = local_104;
  uStack_10 = 0x88eb;
  uStack_e = uVar2;
  iVar1 = FUN_1008_898a();
  if (iVar1 != 0) {
    puStack_c = local_104;
    uStack_e = param_2;
    uStack_10 = param_1;
    uStack_12 = 0x1008;
    uStack_14 = 0x8915;
    FUN_1008_2e5c();
  }
  return iVar1 != 0;
}



// ==== 1008:898a  FUN_1008_898a ====

undefined2 __stdcall16far FUN_1008_898a(undefined2 param_1,undefined2 param_2,uint param_3)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = FUN_1010_7506(1,0x100,param_1,param_2);
  if (iVar1 == 0) {
    FUN_1000_3dd2(0x32,0x17e,0x1008);
  }
  uVar2 = FUN_1018_0068();
  iVar1 = FINDRESOURCE(0x1018,6,0,(param_3 >> 4) + 1,0);
  if (iVar1 == 0) {
    uVar2 = 0;
  }
  else {
    FUN_1018_0068(uVar2);
    uVar2 = LOADSTRING(0x1018,0xff,param_1,param_2,param_3);
  }
  return uVar2;
}



// ==== 1008:8a18  FUN_1008_8a18 ====

undefined2 __stdcall16far
FUN_1008_8a18(char param_1,int param_2,int param_3,int param_4,undefined2 param_5,undefined2 param_6
             )

{
  int iVar1;
  undefined2 uVar2;
  long lVar3;
  undefined4 uVar4;
  int iVar5;
  
  FUN_1028_6e40();
  if ((param_3 == 0) && (param_4 == 0)) {
    uVar2 = 0;
  }
  else {
    while (param_2 != 0) {
      lVar3 = FUN_1008_3530((int)param_1,param_3,param_4);
      param_4 = (int)((ulong)lVar3 >> 0x10);
      if (lVar3 == 0) {
        FUN_1008_2cb4(param_5,param_6);
        return 0;
      }
      param_3 = (int)lVar3 + 1;
      param_2 = param_2 + -1;
    }
    lVar3 = FUN_1008_3530((int)param_1,param_3,param_4);
    iVar5 = (int)lVar3;
    if (lVar3 == 0) {
      iVar5 = param_4;
      iVar1 = LSTRLEN(0x1008,param_3);
    }
    else {
      iVar1 = iVar5 - param_3;
    }
    if (iVar1 < 0) {
      iVar1 = 0x1008;
      FUN_1000_3dd2(0x53,0x17e,0x1008);
    }
    uVar4 = FUN_1008_3288(param_5,param_6,iVar1);
    FUN_1028_a164(uVar4,param_3,param_4,iVar1,iVar5);
    uVar2 = 1;
  }
  return uVar2;
}



// ==== 1008:8b26  FUN_1008_8b26 ====

undefined2 __stdcall16far FUN_1008_8b26(void)

{
  undefined2 uVar1;
  int unaff_SS;
  undefined1 *puVar2;
  undefined1 auStackY_8c [128];
  
  FUN_1028_6e40();
  if (DAT_1038_1bfa == 0) {
    puVar2 = (undefined1 *)ANSINEXT(0x1028,auStackY_8c + 0x84);
    if (((undefined1 *)puVar2 == auStackY_8c + 0x85) && ((int)((ulong)puVar2 >> 0x10) == unaff_SS))
    {
      uVar1 = 0;
    }
    else {
      uVar1 = 1;
    }
  }
  else {
    uVar1 = ISDBCSLEADBYTE(0x1028);
  }
  return uVar1;
}



// ==== 1008:8bac  FUN_1008_8bac ====

void __cdecl16far FUN_1008_8bac(void)

{
  FUN_1028_6e40();
  FUN_1008_730c(0x1b8a);
  return;
}



// ==== 1008:8bc8  FUN_1008_8bc8 ====

undefined4 __stdcall16far FUN_1008_8bc8(int param_1)

{
  undefined2 uVar1;
  long lVar2;
  int iVar3;
  
  FUN_1028_6e40();
  lVar2 = FUN_1008_700e(0x1b8a,param_1);
  uVar1 = (undefined2)((ulong)lVar2 >> 0x10);
  iVar3 = (int)lVar2;
  if ((lVar2 != 0) && (*(int *)(iVar3 + 4) != param_1)) {
    iVar3 = 0x1008;
    FUN_1000_3dd2(0x2a,0x18a,0x1008);
  }
  return CONCAT22(uVar1,iVar3);
}



// ==== 1008:8c78  FUN_1008_8c78 ====

void __cdecl16far FUN_1008_8c78(void)

{
  FUN_1008_06f4(0x1bbe,0x512,0x1038);
  return;
}



// ==== 1008:8c94  FUN_1008_8c94 ====

undefined4 __stdcall16far FUN_1008_8c94(void)

{
  FUN_1028_6e40();
  return 0x10380512;
}



// ==== 1008:8d58  FUN_1008_8d58 ====

bool __stdcall16far FUN_1008_8d58(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 4) != 0) {
    FUN_1000_3dd2(0x46,0x18a,0x1008);
  }
  if (param_2 != 0) {
    *(int *)(iVar1 + 4) = param_2;
    FUN_1008_719e(0x1b8a,iVar1,uVar2,param_2);
  }
  return param_2 != 0;
}



// ==== 1008:8dba  FUN_1008_8dba ====

int __stdcall16far FUN_1008_8dba(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar1 = *(int *)(iVar2 + 4);
  if (iVar1 != 0) {
    FUN_1008_7216(0x1b8a,*(undefined2 *)(iVar2 + 4));
  }
  *(undefined2 *)(iVar2 + 4) = 0;
  return iVar1;
}



// ==== 1008:8e38  FUN_1008_8e38 ====

undefined2 __stdcall16far FUN_1008_8e38(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(int *)((int)param_1 + 4) == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_1008_8dba((int)param_1,uVar1);
    uVar1 = DESTROYMENU(0x1008,uVar1);
  }
  return uVar1;
}



// ==== 1008:8e72  FUN_1008_8e72 ====

void __stdcall16far FUN_1008_8e72(void)

{
  FUN_1028_6e40();
  return;
}



// ==== 1008:8e88  FUN_1008_8e88 ====

void __stdcall16far FUN_1008_8e88(void)

{
  FUN_1028_6e40();
  return;
}



// ==== 1008:8e9e  FUN_1008_8e9e ====

void __cdecl16far FUN_1008_8e9e(void)

{
  FUN_1008_6c3c(0x1b8a);
  return;
}



// ==== 1008:8eec  FUN_1008_8eec ====

void __cdecl16far FUN_1008_8eec(void)

{
  FUN_1008_06f4(0x1bfe,0x526,0x1038);
  return;
}



// ==== 1008:8f08  FUN_1008_8f08 ====

undefined4 __stdcall16far FUN_1008_8f08(void)

{
  FUN_1028_6e40();
  return 0x10380526;
}



// ==== 1008:8f24  FUN_1008_8f24 ====

undefined2 * __stdcall16far FUN_1008_8f24(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xb47c;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[2] = 1;
  ((undefined2 *)param_1)[3] = 0;
  ((undefined2 *)param_1)[4] = 0;
  ((undefined2 *)param_1)[5] = 0;
  ((undefined2 *)param_1)[6] = 0;
  ((undefined2 *)param_1)[7] = 0;
  ((undefined2 *)param_1)[8] = 0;
  ((undefined2 *)param_1)[9] = 0;
  return param_1;
}



// ==== 1008:8f96  FUN_1008_8f96 ====

/* WARNING: Removing unreachable block (ram,0x10088fe7) */

void __stdcall16far FUN_1008_8f96(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined2 *)param_1;
  *param_1 = 0xb47c;
  puVar2[1] = 0x1028;
  if ((puVar2[8] != 0) || (puVar2[9] != 0)) {
    puVar1 = (undefined2 *)((int)*(undefined4 *)(puVar2 + 8) + 0x1c);
    (*(code *)*puVar1)(0x1028,puVar2 + 8,uVar3);
  }
  if ((puVar2[3] != 0) || (1 < (uint)puVar2[2])) {
    FUN_1000_3dd2(0x2c,0x19c,0x1008);
  }
  FUN_1000_3ef8(puVar2,uVar3);
  return;
}



// ==== 1008:901c  FUN_1008_901c ====

int * __cdecl16far
FUN_1008_901c(int *param_1,code *param_2,code *param_3,uint param_4,undefined2 param_5,
             undefined2 param_6,int *param_7,int param_8,undefined2 *param_9)

{
  undefined2 *puVar1;
  int iVar2;
  int *piVar3;
  undefined2 auStackY_118 [128];
  
  FUN_1028_6e40();
  piVar3 = (int *)0x1008;
  FUN_1008_0388(0x45,0x19c,0x1008,param_1,param_2);
  if (((undefined2 *)param_9 == (undefined2 *)0x0) && (param_9._2_2_ == 0)) {
    if (param_8 == 2) {
      if (((int *)param_7 != (int *)0x0) || (param_7._2_2_ != (code *)0x0)) {
        piVar3 = (int *)0x1000;
        FUN_1000_3dd2();
      }
      param_7._0_2_ = (int *)(*param_3)(piVar3,param_1,param_2);
    }
    else if (param_8 == 10) {
      if (((int *)param_7 != (int *)0x0) || (param_7._2_2_ != (code *)0x0)) {
        FUN_1000_3dd2();
      }
      (*param_2)();
      param_7._0_2_ = param_1;
    }
    else if (param_8 == 0x22) {
      if (param_4 < 0xc000) {
        piVar3 = (int *)0x1000;
        FUN_1000_3dd2();
      }
      puVar1 = (undefined2 *)*param_7;
      iVar2 = ((int *)param_7)[1];
      param_7._0_2_ = (int *)puVar1[1];
      (**(code **)CONCAT22(iVar2,puVar1))
                (piVar3,param_1,param_2,*(undefined2 *)(puVar1[2] + 8),
                 *(undefined2 *)(puVar1[2] + 10));
    }
    else if (param_8 == 0x23) {
      if (param_4 != 0xffff) {
        piVar3 = (int *)0x1000;
        FUN_1000_3dd2();
      }
      if (((int *)param_7 == (int *)0x0) && (param_7._2_2_ == (code *)0x0)) {
        piVar3 = (int *)0x1000;
        FUN_1000_3dd2();
      }
      if ((code *)((int *)param_7)[2] != param_3) {
        param_7._2_2_ = (code *)&DAT_1038_0068;
        param_7._0_2_ = piVar3;
        FUN_1000_3dd2();
        piVar3 = (int *)0x1000;
      }
      if (((int *)param_7)[0xb] != 0) {
        param_7._2_2_ = (code *)((int)(undefined2 *)&DAT_1038_0068 + 1);
        param_7._0_2_ = piVar3;
        FUN_1000_3dd2();
        piVar3 = (int *)0x1000;
      }
      (*param_7._2_2_)(piVar3,param_1,param_2,(int *)param_7);
      param_7._0_2_ = (int *)(uint)(param_1[0xb] == 0);
      param_1[0xb] = 0;
    }
    else if (param_8 == 0x24) {
      (*param_7._2_2_)(0x1008,param_1,param_2);
    }
    else {
      if (param_8 != 0x25) {
        FUN_1000_3dd2();
        return (int *)0x0;
      }
      param_7._0_2_ = (int *)(*param_7._2_2_)(0x1008,param_1,param_2,(int *)param_7);
    }
  }
  else {
    *param_9 = param_1;
    ((undefined2 *)param_9)[1] = param_2;
    ((undefined2 *)param_9)[2] = param_5;
    ((undefined2 *)param_9)[3] = param_6;
    param_7._0_2_ = (int *)0x1;
  }
  return (int *)param_7;
}



// ==== 1008:9290  FUN_1008_9290 ====

undefined2 __stdcall16far
FUN_1008_9290(undefined4 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,uint param_6,int param_7)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  long lVar4;
  undefined2 *puVar5;
  uint *puVar6;
  int iVar7;
  undefined2 uVar8;
  
  uVar3 = 0x1028;
  FUN_1028_6e40();
  if (param_7 == 0) {
    uVar3 = 0x1000;
    FUN_1000_3dd2(0x8d,0x19c,0x1008);
  }
  puVar2 = (undefined4 *)param_1;
  puVar5 = (undefined2 *)((int)*param_1 + 0x1c);
  puVar1 = (undefined2 *)(*(code *)*puVar5)(uVar3,puVar2);
  do {
    if (puVar1 == (undefined2 *)0x0) {
      return 0;
    }
    if (puVar1 == (undefined2 *)*puVar1) {
      FUN_1000_3dd2(0x95,0x19c,0x1008);
    }
    if ((param_6 < 0xc000) || (0xff00 < param_6)) {
      uVar3 = 0x1008;
      lVar4 = FUN_1008_4fe6(param_7,param_6,puVar1[1],puVar1[2]);
    }
    else {
      iVar7 = puVar1[1];
      uVar8 = puVar1[2];
      while( true ) {
        uVar3 = 0x1008;
        lVar4 = FUN_1008_4fe6(param_7,0xc001,iVar7,uVar8);
        if (lVar4 == 0) break;
        puVar6 = (uint *)*(undefined2 *)((int)lVar4 + 4);
        if (*puVar6 < 0xc000) {
          puVar6 = (uint *)0x1008;
          uVar3 = 0x1000;
          FUN_1000_3dd2(0xad,0x19c,0x1008);
        }
        uVar8 = (undefined2)((ulong)lVar4 >> 0x10);
        if (*puVar6 == param_6) break;
        iVar7 = (int)lVar4 + 10;
      }
    }
    if (lVar4 != 0) {
      uVar8 = (undefined2)((ulong)param_1 >> 0x10);
      if ((DAT_1038_00c2 & 8) != 0) {
        if (param_6 == 0) {
          puVar5 = (undefined2 *)
                   (*(code *)*(undefined2 *)(undefined2 *)*param_1)(uVar3,puVar2,uVar8);
          FUN_1010_8ecc(0x2dd2,0x1000,param_7,*puVar5,((undefined2 *)puVar5)[1]);
        }
        else if ((0 < (int)param_6) && ((DAT_1038_00c2 & 4) != 0)) {
          puVar5 = (undefined2 *)
                   (*(code *)*(undefined2 *)(undefined2 *)*param_1)(uVar3,puVar2,uVar8);
          FUN_1010_8ecc(0x2dfc,0x1000,param_6,param_7,*puVar5,((undefined2 *)puVar5)[1]);
        }
      }
      uVar3 = (undefined2)((ulong)lVar4 >> 0x10);
      iVar7 = (int)lVar4;
      if ((param_6 < 0xc000) || (0xff00 < param_6)) {
        uVar3 = FUN_1008_901c(puVar2,uVar8,param_7,param_6,*(undefined2 *)(iVar7 + 6),
                              *(undefined2 *)(iVar7 + 8),param_4,param_5,*(undefined2 *)(iVar7 + 4),
                              param_2,param_3);
        return uVar3;
      }
      uVar3 = FUN_1008_901c(puVar2,uVar8,param_7,param_6,*(undefined2 *)(iVar7 + 6),
                            *(undefined2 *)(iVar7 + 8),param_4,param_5,0x22,param_2,param_3);
      return uVar3;
    }
    puVar1 = (undefined2 *)*puVar1;
  } while( true );
}



// ==== 1008:94d8  FUN_1008_94d8 ====

void __stdcall16far FUN_1008_94d8(void)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined2 in_DX;
  
  FUN_1028_6e40();
  puVar2 = (undefined4 *)FUN_1018_0018(1);
  puVar1 = (undefined2 *)((int)*puVar2 + 0x60);
  (*(code *)*puVar1)(0x1018,puVar2,in_DX);
  return;
}



// ==== 1008:9502  FUN_1008_9502 ====

void __stdcall16far FUN_1008_9502(void)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined2 in_DX;
  
  FUN_1028_6e40();
  puVar2 = (undefined4 *)FUN_1018_0018(0xffff);
  puVar1 = (undefined2 *)((int)*puVar2 + 0x60);
  (*(code *)*puVar1)(0x1018,puVar2,in_DX);
  return;
}



// ==== 1008:952c  FUN_1008_952c ====

void __stdcall16far FUN_1008_952c(void)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined2 in_DX;
  
  FUN_1028_6e40();
  puVar2 = (undefined4 *)FUN_1018_0018(0);
  puVar1 = (undefined2 *)((int)*puVar2 + 0x60);
  (*(code *)*puVar1)(0x1018,puVar2,in_DX);
  return;
}



// ==== 1008:9556  FUN_1008_9556 ====

undefined2 __stdcall16far FUN_1008_9556(void)

{
  FUN_1028_6e40();
  return 0x53a;
}



// ==== 1008:958c  FUN_1008_958c ====

undefined * __stdcall16far FUN_1008_958c(void)

{
  FUN_1028_6e40();
  return &UNK_1008_0206;
}



// ==== 1008:95a8  FUN_1008_95a8 ====

void __stdcall16far FUN_1008_95a8(int param_1,int param_2)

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



// ==== 1008:9632  FUN_1008_9632 ====

undefined4 __stdcall16far FUN_1008_9632(void)

{
  FUN_1028_6e40();
  if ((DAT_1038_0540 == 0) && (DAT_1038_0542 == 0)) {
    FUN_1000_3dd2(0x13e,0x19c,0x1008);
  }
  return CONCAT22(DAT_1038_0542,DAT_1038_0540);
}



// ==== 1008:9678  FUN_1008_9678 ====

undefined2 * __stdcall16far FUN_1008_9678(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xb4ac;
  puVar1[1] = 0x1028;
  puVar1[0xc] = 0;
  puVar1[3] = 0;
  puVar1[2] = 0;
  puVar1[0xd] = 0;
  puVar1[0xe] = 0;
  puVar1[6] = 0;
  puVar1[7] = 0;
  puVar1[4] = 0;
  puVar1[5] = 0;
  puVar1[8] = 0;
  puVar1[9] = 0;
  puVar1[0xb] = 0;
  puVar1[10] = 0;
  return param_1;
}



// ==== 1008:9838  FUN_1008_9838 ====

void __stdcall16far FUN_1008_9838(undefined4 param_1,int param_2)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if ((*(int *)(iVar2 + 8) == 0) && (*(int *)(iVar2 + 10) == 0)) {
    if ((*(int *)(iVar2 + 0x10) == 0) && (*(int *)(iVar2 + 0x12) == 0)) {
      FUN_1000_3dd2(0x17a,0x19c,0x1008);
    }
    uVar1 = FUN_1018_3a5e(*(undefined2 *)(iVar2 + 0x10),*(undefined2 *)(iVar2 + 0x12),0,0,0,0x87);
    if ((uVar1 & 0x2000) != 0) {
      FUN_1018_3a5e(*(undefined2 *)(iVar2 + 0x10),*(undefined2 *)(iVar2 + 0x12),0,0,param_2,0x401);
    }
  }
  else if ((*(int *)(iVar2 + 0xc) == 0) && (*(int *)(iVar2 + 0xe) == 0)) {
    if (*(uint *)(iVar2 + 0x18) <= *(uint *)(iVar2 + 6)) {
      FUN_1000_3dd2(0x173,0x19c,0x1008);
    }
    if (param_2 == 0) {
      uVar1 = 0;
    }
    else {
      uVar1 = 8;
    }
    FUN_1018_329c(*(undefined2 *)(iVar2 + 8),*(undefined2 *)(iVar2 + 10),uVar1 | 0x400,
                  *(undefined2 *)(iVar2 + 6));
  }
  return;
}



// ==== 1008:9a12  FUN_1008_9a12 ====

undefined2 __stdcall16far FUN_1008_9a12(undefined4 param_1,int param_2,int param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  if ((param_2 == 0) && (param_3 == 0)) {
    FUN_1000_3dd2(0x199,0x19c,0x1008);
  }
  iVar1 = FUN_1010_7498(0xffff,param_2,param_3);
  if (iVar1 == 0) {
    uVar2 = FUN_1000_3dd2(0x19a,0x19c,0x1008);
  }
  else {
    uVar2 = 0;
  }
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(int *)(iVar1 + 8) == 0) && (*(int *)(iVar1 + 10) == 0)) {
    if ((*(int *)(iVar1 + 0x10) == 0) && (*(int *)(iVar1 + 0x12) == 0)) {
      FUN_1000_3dd2(0x1a7,0x19c,0x1008);
    }
    uVar2 = FUN_1028_387e(param_2,param_3,*(undefined2 *)((int)*(undefined4 *)(iVar1 + 0x10) + 0x14)
                         );
  }
  else if ((*(int *)(iVar1 + 0xc) == 0) && (*(int *)(iVar1 + 0xe) == 0)) {
    if (*(uint *)(iVar1 + 0x18) <= *(uint *)(iVar1 + 6)) {
      FUN_1000_3dd2(0x1a1,0x19c,0x1008);
    }
    iVar1 = FUN_1018_3432(*(undefined2 *)(iVar1 + 8),*(undefined2 *)(iVar1 + 10),param_2,param_3,
                          *(undefined2 *)(iVar1 + 4),0x400,*(undefined2 *)(iVar1 + 6));
    if (iVar1 == 0) {
      uVar2 = FUN_1000_3dd2(0x1a3,0x19c,0x1008);
    }
    else {
      uVar2 = 0;
    }
  }
  return uVar2;
}



// ==== 1008:9b56  FUN_1008_9b56 ====

int __stdcall16far FUN_1008_9b56(undefined4 *param_1,int param_2,undefined4 *param_3)

{
  undefined2 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined2 *puVar5;
  undefined4 *local_e;
  undefined2 local_c;
  undefined4 *puStack_a;
  undefined2 uStack_8;
  
  FUN_1028_6e40();
  uStack_8 = param_3._2_2_;
  puStack_a = (undefined4 *)param_3;
  local_c = 0x1008;
  local_e = (undefined4 *)0x19c;
  puVar5 = (undefined2 *)0x1008;
  iVar2 = FUN_1008_0388(0x1ae);
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  if ((*(int *)(puVar3 + 1) != 0) && (iVar2 = *(int *)(puVar3 + 1), iVar2 != -1)) {
    *(undefined2 *)(puVar3 + 5) = 0;
    uStack_8 = *(undefined2 *)(puVar3 + 1);
    puStack_a = (undefined4 *)0xffff;
    puVar1 = (undefined2 *)((int)*param_3 + 0x14);
    local_e = puVar3;
    local_c = uVar4;
    iVar2 = (*(code *)*puVar1)(0x1008,(undefined4 *)param_3,param_3._2_2_,0,0);
    if (iVar2 == 0) {
      if (*(int *)(puVar3 + 5) == 0) {
        iVar2 = 0;
      }
      else {
        puVar5 = (undefined2 *)0x1000;
        iVar2 = FUN_1000_3dd2(0x1b5,0x19c,0x1008);
      }
    }
    if ((param_2 != 0) && (*(int *)(puVar3 + 5) == 0)) {
      local_e = (undefined4 *)0x0;
      local_c = 0;
      puVar1 = (undefined2 *)((int)*param_3 + 0x14);
      iVar2 = (*(code *)*puVar1)(puVar5,(undefined4 *)param_3,param_3._2_2_,&local_e);
      if (((DAT_1038_00c2 & 8) != 0) && (iVar2 == 0)) {
        puVar5 = (undefined2 *)&DAT_1038_1010;
        FUN_1010_8ecc(0x2e42,0x1000,*(undefined2 *)(puVar3 + 1));
      }
      iVar2 = (*(code *)*(undefined2 *)(undefined2 *)*param_1)(puVar5,puVar3,uVar4,iVar2);
    }
  }
  return iVar2;
}



// ==== 1008:9c72  FUN_1008_9c72 ====

void __cdecl16far FUN_1008_9c72(void)

{
  FUN_1008_06f4(0x1c04,0x572,0x1038);
  return;
}



// ==== 1008:9c8e  FUN_1008_9c8e ====

undefined4 __stdcall16far FUN_1008_9c8e(void)

{
  FUN_1028_6e40();
  return 0x10380572;
}



// ==== 1008:9d78  FUN_1008_9d78 ====

void __stdcall16far FUN_1008_9d78(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined2 *puVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined1 local_e [4];
  undefined2 local_a;
  
  FUN_1028_6e40();
  local_a = (undefined1 *)param_2;
  local_e._2_2_ = param_1._2_2_;
  local_e._0_2_ = (int)param_1;
  FUN_1010_d232();
  local_a = (undefined1 *)0x1000;
  local_e._2_2_ = 0x3312;
  local_e._0_2_ = param_3;
  join_0x00000008_0x00000000_ = FUN_1000_388c(param_2);
  local_e._0_2_ = 0x1000;
  FUN_1000_3a4a();
  local_a = (undefined1 *)0x1000;
  local_e._2_2_ = 0x3322;
  local_e._0_2_ = param_3;
  join_0x00000008_0x00000000_ = FUN_1000_388c(param_2);
  local_e._0_2_ = 0x1000;
  FUN_1000_3a4a();
  local_a = (undefined1 *)*(undefined2 *)((int)param_1 + 0x18);
  local_e._2_2_ = 0x1000;
  local_e._0_2_ = 0x3336;
  local_e = (undefined1  [4])FUN_1000_388c(param_2,param_3);
  FUN_1000_388c();
  local_a = (undefined1 *)0x1000;
  local_e._2_2_ = 0x3346;
  local_e._0_2_ = param_3;
  join_0x00000008_0x00000000_ = FUN_1000_388c(param_2);
  local_e._0_2_ = 0x1000;
  FUN_1000_3b24();
  local_a = (undefined1 *)*(undefined2 *)((int)param_1 + 0x1e);
  local_e._2_2_ = 0x1000;
  local_e._0_2_ = 0x3356;
  local_e = (undefined1  [4])FUN_1000_388c(param_2,param_3);
  FUN_1000_3b6a();
  local_a = (undefined1 *)*(undefined2 *)((int)param_1 + 0x26);
  local_e._2_2_ = 0x1000;
  local_e._0_2_ = 0x3366;
  local_e = (undefined1  [4])FUN_1000_388c(param_2,param_3);
  FUN_1000_388c();
  local_a = (undefined1 *)0x1000;
  local_e._2_2_ = 0x3378;
  local_e._0_2_ = param_3;
  join_0x00000008_0x00000000_ = FUN_1000_388c(param_2);
  local_e._0_2_ = 0x1000;
  FUN_1000_3b24();
  local_a = (undefined1 *)*(undefined2 *)((int)param_1 + 0x2c);
  local_e._2_2_ = 0x1000;
  local_e._0_2_ = 0x3388;
  local_e = (undefined1  [4])FUN_1000_388c(param_2,param_3);
  FUN_1000_388c();
  local_a = (undefined1 *)*(undefined2 *)((int)param_1 + 0x30);
  local_e._2_2_ = 0x1000;
  local_e._0_2_ = 0x339a;
  local_e = (undefined1  [4])FUN_1000_388c(param_2,param_3);
  FUN_1000_388c();
  local_a = (undefined1 *)*(undefined2 *)((int)param_1 + 0x34);
  local_e._2_2_ = 0x1000;
  local_e._0_2_ = 0x33b0;
  local_e = (undefined1  [4])FUN_1000_388c(param_2,param_3);
  FUN_1000_388c();
  local_a = (undefined1 *)0x1000;
  local_e._2_2_ = 0x33c6;
  local_e._0_2_ = param_3;
  join_0x00000008_0x00000000_ = FUN_1000_388c(param_2);
  local_e._0_2_ = 0x1000;
  FUN_1000_3a4a();
  local_a = (undefined1 *)0x1000;
  local_e._2_2_ = 0x33d6;
  local_e._0_2_ = param_3;
  join_0x00000008_0x00000000_ = FUN_1000_388c(param_2);
  local_e._0_2_ = 0x1000;
  FUN_1000_3a4a();
  local_a = (undefined1 *)*(undefined2 *)((int)param_1 + 0x4e);
  local_e._2_2_ = 0x1000;
  local_e._0_2_ = 0x33e6;
  local_e = (undefined1  [4])FUN_1000_388c(param_2,param_3);
  FUN_1000_3ada();
  local_a = (undefined1 *)0x33fc;
  local_e._2_2_ = param_3;
  local_e._0_2_ = param_2;
  FUN_1000_388c();
  local_e._2_2_ = 0x1000;
  for (local_a = (undefined1 *)0x0; (int)local_a < 4; local_a = (undefined1 *)((int)local_a + 1)) {
    local_a = (undefined1 *)((int)param_1 + 0x56 + (int)local_a * 8);
    uVar2 = 0x1000;
    local_e._0_2_ = 0x9f7f;
    iVar1 = FUN_1000_4098();
    if (iVar1 != 0) {
      local_a = (undefined1 *)0x3414;
      local_e._2_2_ = param_3;
      local_e._0_2_ = param_2;
      local_a = (undefined1 *)FUN_1000_388c();
      local_e._0_2_ = (int)param_1 + 0x56 + (int)local_a * 8;
      local_e._2_2_ = param_1._2_2_;
      uVar2 = 0x1008;
      FUN_1008_2e2a();
    }
    local_e._2_2_ = uVar2;
  }
  local_a = (undefined1 *)0x1000;
  local_e._2_2_ = 0x341e;
  local_e._0_2_ = param_3;
  join_0x00000008_0x00000000_ = FUN_1000_388c(param_2);
  local_e._0_2_ = 0x1000;
  FUN_1000_3b24();
  local_a = (undefined1 *)0x1000;
  local_e._2_2_ = 0x3436;
  local_e._0_2_ = param_3;
  join_0x00000008_0x00000000_ = FUN_1000_388c(param_2);
  local_e._0_2_ = 0x1000;
  FUN_1000_3a4a();
  local_a = (undefined1 *)0x1000;
  local_e._2_2_ = 0x3452;
  local_e._0_2_ = param_3;
  join_0x00000008_0x00000000_ = FUN_1000_388c(param_2);
  local_e._0_2_ = 0x1000;
  FUN_1000_3a4a();
  local_a = (undefined1 *)0x346a;
  local_e._2_2_ = param_3;
  local_e._0_2_ = param_2;
  FUN_1000_388c();
  local_a = (undefined1 *)0x3480;
  local_e._2_2_ = param_3;
  local_e._0_2_ = param_2;
  FUN_1000_388c();
  local_a = (undefined1 *)0x1000;
  local_e._2_2_ = 0x348e;
  local_e._0_2_ = param_3;
  join_0x00000008_0x00000000_ = FUN_1000_388c(param_2);
  local_e._0_2_ = 0x1000;
  FUN_1000_3a4a();
  local_a = (undefined1 *)0x1000;
  local_e._2_2_ = 0x3498;
  local_e._0_2_ = param_3;
  join_0x00000008_0x00000000_ = FUN_1000_388c(param_2);
  local_e._0_2_ = 0x1000;
  FUN_1000_3a4a();
  local_a = (undefined1 *)0x1000;
  local_e._2_2_ = 0x34a6;
  local_e._0_2_ = param_3;
  join_0x00000008_0x00000000_ = FUN_1000_388c(param_2);
  local_e._0_2_ = 0x1000;
  FUN_1000_3a4a();
  local_a = (undefined1 *)*(undefined2 *)((int)param_1 + 0x3e);
  local_e._2_2_ = 0x1000;
  local_e._0_2_ = 0x34b2;
  local_e = (undefined1  [4])FUN_1000_388c(param_2,param_3);
  FUN_1000_3c0e();
  local_a = (undefined1 *)*(undefined2 *)((int)param_1 + 0x42);
  local_e._2_2_ = 0x1000;
  local_e._0_2_ = 0x34be;
  local_e = (undefined1  [4])FUN_1000_388c(param_2,param_3);
  FUN_1000_3ada();
  local_a = (undefined1 *)0x34c8;
  local_e._2_2_ = param_3;
  local_e._0_2_ = param_2;
  local_a = (undefined1 *)FUN_1000_388c();
  local_e._2_2_ = *(undefined2 *)((int)param_1 + 0x48);
  local_e._0_2_ = *(undefined2 *)((int)param_1 + 0x46);
  puVar3 = (undefined2 *)FUN_1018_0430(local_e,unaff_SS);
  local_e._2_2_ = ((undefined2 *)puVar3)[1];
  local_e._0_2_ = *puVar3;
  FUN_1028_02a6();
  local_a = (undefined1 *)0x34d0;
  local_e._2_2_ = param_3;
  local_e._0_2_ = param_2;
  FUN_1000_388c();
  local_a = (undefined1 *)param_2;
  local_e._2_2_ = 0x1000;
  local_e._0_2_ = 0xa141;
  iVar1 = FUN_1000_574e();
  if (iVar1 != 0) {
    local_a = (undefined1 *)((int)param_1 + 0x76);
    local_e._2_2_ = 0x1000;
    local_e._0_2_ = 0xa15e;
    uVar4 = FUN_1000_6746();
    iVar1 = (int)uVar4;
    while ((iVar1 != 0 || ((int)((ulong)uVar4 >> 0x10) != 0))) {
      local_a = local_e + 6;
      local_e._0_2_ = (int)param_1 + 0x76;
      local_e._2_2_ = param_1._2_2_;
      uVar5 = FUN_1000_67fc();
      iVar1 = (int)((ulong)uVar5 >> 0x10);
      local_a = (undefined1 *)uVar5;
      local_e._2_2_ = 0x1000;
      local_e._0_2_ = 0x34d2;
      local_e = (undefined1  [4])FUN_1000_388c(param_2,param_3);
      FUN_1000_3b6a();
    }
    local_a = (undefined1 *)0x34d4;
    local_e._2_2_ = param_3;
    local_e._0_2_ = param_2;
    FUN_1000_388c();
  }
  return;
}



// ==== 1008:a1d0  FUN_1008_a1d0 ====

undefined2 * __stdcall16far FUN_1008_a1d0(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  
  FUN_1028_6e40();
  FUN_1008_8f24((undefined2 *)param_1,param_1._2_2_);
  do {
    iVar1 = param_1._2_2_;
    FUN_1008_2ba4(param_1._2_2_,param_1._2_2_);
  } while (iVar1 != 1);
  FUN_1010_5992((undefined2 *)param_1 + 0x3b,param_1._2_2_,10);
  *param_1 = 0xb59c;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[0x13] = param_2;
  ((undefined2 *)param_1)[0x14] = param_3;
  ((undefined2 *)param_1)[10] = 0;
  ((undefined2 *)param_1)[0xf] = 0;
  ((undefined2 *)param_1)[0x10] = 0;
  ((undefined2 *)param_1)[0x18] = 0;
  ((undefined2 *)param_1)[0x19] = 0;
  ((undefined2 *)param_1)[0x1a] = 0;
  ((undefined2 *)param_1)[0x1b] = 0;
  ((undefined2 *)param_1)[0x16] = 0;
  ((undefined2 *)param_1)[0x17] = 0;
  ((undefined2 *)param_1)[0x48] = 0;
  ((undefined2 *)param_1)[0x47] = 0;
  ((undefined2 *)param_1)[0x4a] = 0x200;
  ((undefined2 *)param_1)[0x4b] = 0;
  ((undefined2 *)param_1)[0x4c] = 0;
  if ((DAT_1038_05a2 != (undefined2 *)0x0) || (DAT_1038_05a4 != 0)) {
    FUN_1000_3dd2(0x74,0x22a,0x1008);
  }
  DAT_1038_05a2 = (undefined2 *)param_1;
  DAT_1038_05a4 = param_1._2_2_;
  ((undefined2 *)param_1)[0x57] = 0;
  ((undefined2 *)param_1)[0x29] = 0;
  ((undefined2 *)param_1)[0x2a] = 0;
  ((undefined2 *)param_1)[0x25] = 0;
  ((undefined2 *)param_1)[0x26] = 0;
  ((undefined2 *)param_1)[0x49] = 0;
  ((undefined2 *)param_1)[0x4f] = 0;
  ((undefined2 *)param_1)[0x50] = 0;
  ((undefined2 *)param_1)[0x53] = 0;
  ((undefined2 *)param_1)[0x54] = 0;
  ((undefined2 *)param_1)[0x51] = 0;
  ((undefined2 *)param_1)[0x52] = 0;
  ((undefined2 *)param_1)[0x55] = 0;
  ((undefined2 *)param_1)[0x56] = 0;
  ((undefined2 *)param_1)[0x4d] = 0x1400;
  ((undefined2 *)param_1)[0x4e] = 0x400;
  ((undefined2 *)param_1)[0x15] = 0;
  return param_1;
}



// ==== 1008:a39e  FUN_1008_a39e ====

undefined2 __stdcall16far FUN_1008_a39e(void)

{
  FUN_1028_6e40();
  return 1;
}



// ==== 1008:a594  FUN_1008_a594 ====

undefined2 __stdcall16far FUN_1008_a594(undefined4 param_1)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if ((((*(int *)((int)param_1 + 2) == 0x100) && (*(int *)((int)param_1 + 4) == 0x70)) &&
      (uVar1 = FUN_1028_a0fc(), (uVar1 & 0x4000) == 0)) &&
     (((iVar2 = GETKEYSTATE(0x1028,0x10), -1 < iVar2 &&
       (iVar2 = GETKEYSTATE(0x1080,0x11), -1 < iVar2)) &&
      (iVar2 = GETKEYSTATE(0x1080,0x12), -1 < iVar2)))) {
    uVar3 = 1;
  }
  else {
    uVar3 = 0;
  }
  return uVar3;
}



// ==== 1008:a6fa  FUN_1008_a6fa ====

void __stdcall16far
FUN_1008_a6fa(undefined4 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined2 extraout_DX;
  undefined2 uVar3;
  undefined4 uVar4;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)((int)*param_1 + 0x6c);
  uVar4 = (*(code *)*puVar1)(0x1028,(undefined4 *)param_1,uVar3);
  FUN_1008_0388(0x136,0x22a,0x1008,uVar4);
  *(undefined2 *)((int)(undefined4 *)param_1 + 0x2a) = 0;
  uVar3 = extraout_DX;
  puVar2 = (undefined4 *)FUN_1018_0116(param_2,param_3,param_4);
  puVar1 = (undefined2 *)((int)*puVar2 + 0x44);
  (*(code *)*puVar1)(0x1018,puVar2,uVar3);
  return;
}



// ==== 1008:a75a  FUN_1008_a75a ====

undefined2 __stdcall16far FUN_1008_a75a(undefined4 *param_1,undefined2 *param_2,int param_3)

{
  undefined2 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined4 *puVar7;
  undefined4 uVar8;
  long lVar9;
  undefined4 local_1a;
  undefined4 uStack_16;
  undefined4 *puStack_12;
  undefined2 uStack_10;
  undefined4 *puStack_e;
  
  uVar6 = 0x1028;
  FUN_1028_6e40();
  if (((undefined2 *)param_2 == (undefined2 *)0x0) && (param_2._2_2_ == 0)) {
    return 0;
  }
  puVar3 = (undefined4 *)param_1;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_3 != 0) {
    if (param_3 != 2) {
      return 0;
    }
    uVar6 = 0x1008;
    puVar7 = (undefined4 *)FUN_1008_395c();
    if (puVar7 != (undefined4 *)0x0) {
      puVar1 = (undefined2 *)((int)*puVar7 + 0x68);
      puStack_e = (undefined4 *)0xa7b4;
      iVar2 = (*(code *)*puVar1)();
      if (iVar2 != 0) {
        puStack_e = (undefined4 *)0xa7c7;
        FUN_1008_5b72();
        puStack_e = (undefined4 *)0x22a;
        uStack_10 = 0x158;
        puStack_12 = (undefined4 *)0x1008;
        uVar6 = 0x1008;
        uStack_16._2_2_ = 0xa7d7;
        FUN_1008_0388();
        puVar1 = (undefined2 *)((int)*param_1 + 0x6c);
        puStack_e = (undefined4 *)0xa7e3;
        lVar9 = (*(code *)*puVar1)();
        if (lVar9 != 0) {
          uVar6 = 0x1008;
          puStack_e = (undefined4 *)0xa7fe;
          iVar2 = FUN_1008_6b70();
          if (iVar2 != 0) {
            uVar6 = 0x1008;
            puStack_e = (undefined4 *)0xa811;
            uVar8 = FUN_1008_5b72();
            if (*(int *)((int)uVar8 + 0x28) != 0) {
              puStack_e = (undefined4 *)0xa82a;
              iVar2 = FUN_1008_ad4a();
              if (iVar2 == 0) {
                uVar6 = 0x1008;
                puStack_e = (undefined4 *)0xa840;
                iVar2 = FUN_1008_ad82();
                if (iVar2 == 0) goto LAB_1008_a86e;
              }
              puStack_e = (undefined4 *)0x0;
              puVar1 = (undefined2 *)((int)*param_1 + 0x6c);
              uStack_16._2_2_ = 0x1008;
              uStack_16._0_2_ = (undefined4 *)0xa861;
              puStack_12 = puVar3;
              uStack_10 = uVar5;
              uStack_16 = (*(code *)*puVar1)();
              local_1a._2_2_ = 0x1008;
              local_1a._0_2_ = 0xa868;
              FUN_1018_3a5e();
              return 1;
            }
          }
        }
      }
    }
  }
LAB_1008_a86e:
  puVar1 = (undefined2 *)((int)*param_1 + 0x6c);
  puStack_e = (undefined4 *)0xa87a;
  lVar9 = (*(code *)*puVar1)();
  if (lVar9 != 0) {
    puStack_e = (undefined4 *)(undefined2 *)param_2;
    puStack_12 = (undefined4 *)0xa895;
    uStack_10 = uVar6;
    iVar2 = FUN_1008_a594();
    uVar6 = 0x1008;
    if (iVar2 != 0) {
      puStack_e = (undefined4 *)0xe145;
      uStack_10 = 0;
      puStack_12 = (undefined4 *)0x0;
      puVar1 = (undefined2 *)((int)*param_1 + 0x6c);
      local_1a._2_2_ = 0x1008;
      local_1a._0_2_ = 0xa8b3;
      uStack_16._0_2_ = puVar3;
      uStack_16._2_2_ = uVar5;
      local_1a = (*(code *)*puVar1)();
      FUN_1018_3a5e();
      return 1;
    }
  }
  if (((param_3 == 0) &&
      (((*(int *)((int)puVar3 + 0x22) != 0 || (*(int *)(puVar3 + 9) != 0)) &&
       (0xff < (uint)((undefined2 *)param_2)[1])))) && ((uint)((undefined2 *)param_2)[1] < 0x109)) {
    if (DAT_1038_1c06 != 0) {
      return 0;
    }
    DAT_1038_1c06 = 1;
    puVar4 = &local_1a;
    for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
      puVar7 = puVar4;
      puVar4 = (undefined4 *)((int)puVar4 + 2);
      puVar1 = (undefined2 *)param_2;
      param_2._0_2_ = (undefined2 *)param_2 + 1;
      *(undefined2 *)puVar7 = *puVar1;
    }
    puStack_e = (undefined4 *)*(undefined2 *)((int)puVar3 + 0x22);
    puStack_12 = (undefined4 *)0xa939;
    uStack_10 = uVar6;
    iVar2 = FUN_1018_4432();
    if (iVar2 != 0) {
      puStack_e = &local_1a;
      puVar1 = (undefined2 *)((int)*param_1 + 0x44);
      uStack_16._2_2_ = 0x1018;
      uStack_16._0_2_ = (undefined4 *)0xa954;
      puStack_12 = puVar3;
      uStack_10 = uVar5;
      iVar2 = (*(code *)*puVar1)();
      if (iVar2 != 0) {
        DAT_1038_1c06 = 0;
        return 1;
      }
    }
    DAT_1038_1c06 = 0;
  }
  return 0;
}



// ==== 1008:aa82  FUN_1008_aa82 ====

undefined2 __stdcall16far FUN_1008_aa82(undefined4 param_1,int param_2,int param_3)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  int iVar4;
  undefined4 *in_DX;
  int iVar5;
  undefined2 uVar6;
  long lVar7;
  undefined2 *puVar8;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined2 uVar10;
  undefined4 *puVar9;
  
  FUN_1028_6e40();
  uVar6 = 0x1018;
  local_c = (undefined4 *)CONCAT22(0xaa94,(undefined4 *)local_c);
  puVar3 = (undefined4 *)FUN_1018_015a();
  puVar9 = (undefined4 *)CONCAT22(in_DX,puVar3);
  if ((puVar3 != (undefined4 *)0x0) || (in_DX != (undefined4 *)0x0)) {
    puVar8 = (undefined2 *)((int)*puVar9 + 0x30);
    local_c = (undefined4 *)CONCAT22(puVar3,0x1018);
    local_10 = (undefined4 *)CONCAT22(0xaab8,(undefined4 *)local_10);
    (*(code *)*puVar8)();
    puVar9 = (undefined4 *)CONCAT22(in_DX,in_DX);
  }
  uVar10 = (undefined2)((ulong)puVar9 >> 0x10);
  if ((param_3 < 1) && ((param_3 < 0 || (param_2 == 0)))) {
    puVar3 = (undefined4 *)((ulong)param_1 >> 0x10);
    iVar5 = (int)param_1;
    local_10._0_2_ = (undefined4 *)*(int *)(iVar5 + 0x1e);
    local_10._2_2_ = (undefined4 *)*(int *)(iVar5 + 0x20);
    if ((((undefined4 *)local_10 != (undefined4 *)0x0) || (local_10._2_2_ != (undefined4 *)0x0)) &&
       (*(int *)((undefined4 *)local_10 + 5) != 0)) {
      puVar9 = (undefined4 *)CONCAT22(uVar10,local_10._2_2_);
      local_c = (undefined4 *)CONCAT22((undefined4 *)local_10,0x1018);
      local_10._2_2_ = (undefined4 *)0xab0a;
      iVar4 = FUN_1018_427e();
      if (iVar4 != 0) {
        local_c = (undefined4 *)
                  CONCAT22((undefined4 *)local_10,*(undefined2 *)((undefined4 *)local_10 + 5));
        local_10 = (undefined4 *)0x3630001;
        local_14._2_2_ = 0;
        local_14._0_2_ = 0;
        FUN_1008_3754();
        puVar9 = (undefined4 *)CONCAT22(uVar10,(undefined4 *)0x363);
        local_c = (undefined4 *)0x10000;
        local_10._0_2_ = (undefined4 *)0x1;
        local_10._2_2_ = (undefined4 *)0x0;
        local_14._2_2_ = 1;
        local_14._0_2_ = 0;
        FUN_1018_42c6();
      }
    }
    local_c._0_2_ = DAT_1038_0586;
    local_c._2_2_ = DAT_1038_0588;
    while ((uVar6 = (undefined2)((ulong)puVar9 >> 0x10), (undefined4 *)local_c != (undefined4 *)0x0
           || (local_c._2_2_ != (undefined4 *)0x0))) {
      if ((*(int *)((undefined4 *)local_c + 5) != 0) &&
         (((undefined4 *)local_c != (undefined4 *)local_10 || (local_c._2_2_ != local_10._2_2_)))) {
        puVar9 = (undefined4 *)CONCAT22(uVar6,local_c._2_2_);
        local_c._2_2_ = (undefined4 *)local_c;
        local_c._0_2_ = (undefined4 *)0x1018;
        local_10._2_2_ = (undefined4 *)0xab83;
        iVar4 = FUN_1018_427e();
        if (iVar4 != 0) {
          local_c = (undefined4 *)
                    CONCAT22((undefined4 *)local_c,*(undefined2 *)((undefined4 *)local_c + 5));
          local_10 = (undefined4 *)0x3630001;
          local_14._2_2_ = 0;
          local_14._0_2_ = 0;
          FUN_1008_3754();
          puVar9 = (undefined4 *)CONCAT22(uVar6,(undefined4 *)0x363);
          local_c._0_2_ = (undefined4 *)0x0;
          local_c._2_2_ = (undefined4 *)0x1;
          local_10._0_2_ = (undefined4 *)0x1;
          local_10._2_2_ = (undefined4 *)0x0;
          local_14._2_2_ = 1;
          local_14._0_2_ = 1;
          FUN_1018_42c6();
        }
      }
      puVar8 = (undefined2 *)((int)(undefined4 *)local_c + 0x2a);
      local_c._2_2_ = *(undefined4 **)((undefined4 *)local_c + 0xb);
      local_c._0_2_ = (undefined4 *)*puVar8;
    }
    puVar9 = (undefined4 *)CONCAT22(uVar6,puVar3);
    local_c = (undefined4 *)CONCAT22(iVar5 + 0x76,0x1018);
    uVar6 = 0x1000;
    local_10 = (undefined4 *)CONCAT22(0xabf3,(undefined4 *)local_10);
    lVar7 = FUN_1000_6746();
    while (local_14._0_2_ = (undefined2)lVar7, lVar7 != 0) {
      local_c = (undefined4 *)CONCAT22(&local_14,puVar3);
      local_10 = (undefined4 *)CONCAT22(iVar5 + 0x76,uVar6);
      local_14._2_2_ = 0xac15;
      puVar8 = (undefined2 *)FUN_1000_678a();
      puVar1 = (undefined4 *)*puVar8;
      puVar2 = (undefined4 *)((undefined2 *)puVar8)[1];
      local_18 = (undefined4 *)CONCAT22(puVar2,puVar1);
      local_c = (undefined4 *)CONCAT22(0x55e,puVar2);
      local_10 = (undefined4 *)CONCAT22(puVar1,(undefined4 *)0x1000);
      uVar6 = 0x1008;
      local_14._2_2_ = 0xac38;
      iVar4 = FUN_1008_0282();
      if (iVar4 == 0) {
        local_c = (undefined4 *)0x22a01cc;
        uVar6 = 0x1000;
        local_10 = (undefined4 *)0x1008ac54;
        FUN_1000_3dd2();
      }
      puVar9 = (undefined4 *)CONCAT22((int)((ulong)puVar9 >> 0x10),puVar2);
      puVar8 = (undefined2 *)((int)*local_18 + 0x60);
      local_c = (undefined4 *)CONCAT22(puVar1,uVar6);
      local_10 = (undefined4 *)CONCAT22(0xac60,(undefined4 *)local_10);
      (*(code *)*puVar8)();
      lVar7 = CONCAT22(local_14._2_2_,(undefined2)local_14);
    }
    local_14 = 0;
  }
  else if ((param_2 == 1) &&
          (((local_14 = CONCAT22(local_14._2_2_,(undefined2)local_14), param_3 == 0 &&
            (local_14 = CONCAT22(local_14._2_2_,(undefined2)local_14), DAT_1038_05ae == 0)) &&
           (local_14 = CONCAT22(local_14._2_2_,(undefined2)local_14), DAT_1038_05b0 == 0)))) {
    DAT_1038_05ae = 1;
    DAT_1038_05b0 = 0;
    puVar9 = (undefined4 *)CONCAT22(uVar10,(undefined4 *)0x1018);
    uVar6 = 0x1008;
    local_c = (undefined4 *)CONCAT22(0xacaa,(undefined4 *)local_c);
    FUN_1008_6d0e();
    local_14 = CONCAT22(local_14._2_2_,(undefined2)local_14);
  }
  if (((undefined4 *)puVar9 != (undefined4 *)0x0) || ((int)((ulong)puVar9 >> 0x10) != 0)) {
    puVar8 = (undefined2 *)((int)*puVar9 + 0x34);
    local_c = (undefined4 *)CONCAT22((undefined4 *)puVar9,uVar6);
    local_10 = (undefined4 *)CONCAT22(0xacc8,(undefined4 *)local_10);
    (*(code *)*puVar8)();
  }
  if ((param_3 < 1) && ((param_3 < 0 || (param_2 == 0)))) {
    uVar6 = 1;
  }
  else {
    uVar6 = 0;
  }
  return uVar6;
}



// ==== 1008:ad38  FUN_1008_ad38 ====

void __cdecl16far FUN_1008_ad38(void)

{
  FUN_1008_9c72();
  return;
}



// ==== 1008:ad4a  FUN_1008_ad4a ====

undefined2 __cdecl16far FUN_1008_ad4a(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  if ((*(int *)((int)param_1 + 2) == 0x100) && (*(int *)((int)param_1 + 4) == 0xd)) {
    uVar1 = 1;
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1008:ad82  FUN_1008_ad82 ====

bool __cdecl16far FUN_1008_ad82(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(int *)((int)param_1 + 2) == 0x202;
}


