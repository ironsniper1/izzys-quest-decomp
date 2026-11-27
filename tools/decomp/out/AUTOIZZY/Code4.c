// Decompiled by Ghidra from AUTOIZZY.EXE, block Code4

// ==== 1018:0018  FUN_1018_0018 ====

undefined2 __cdecl16far FUN_1018_0018(void)

{
  FUN_1028_6e40();
  return DAT_1038_05a2;
}



// ==== 1018:0034  FUN_1018_0034 ====

int __cdecl16far FUN_1018_0034(void)

{
  FUN_1028_6e40();
  if (DAT_1038_05a6 == 0) {
    FUN_1000_3dd2(0x16,0,0x1018);
  }
  return DAT_1038_05a6;
}



// ==== 1018:0068  FUN_1018_0068 ====

int __cdecl16far FUN_1018_0068(void)

{
  FUN_1028_6e40();
  if (DAT_1038_05a8 == 0) {
    FUN_1000_3dd2(0x19,0,0x1018);
  }
  return DAT_1038_05a8;
}



// ==== 1018:009c  FUN_1018_009c ====

void __stdcall16far FUN_1018_009c(int param_1)

{
  FUN_1028_6e40();
  if (param_1 == 0) {
    FUN_1000_3dd2(0x1c,0,0x1018);
  }
  DAT_1038_05a8 = param_1;
  return;
}



// ==== 1018:00d4  FUN_1018_00d4 ====

int __cdecl16far FUN_1018_00d4(void)

{
  FUN_1028_6e40();
  if ((DAT_1038_05aa == 0) && (DAT_1038_05ac == 0)) {
    FUN_1000_3dd2(0x1e,0,0x1018);
  }
  return DAT_1038_05aa;
}



// ==== 1018:0116  FUN_1018_0116 ====

undefined2 __cdecl16far FUN_1018_0116(void)

{
  undefined2 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  int in_DX;
  
  FUN_1028_6e40();
  iVar2 = FUN_1018_0018();
  if ((iVar2 == 0) && (in_DX == 0)) {
    uVar4 = 0;
  }
  else {
    puVar3 = (undefined4 *)FUN_1018_0018();
    puVar1 = (undefined2 *)((int)*puVar3 + 0x6c);
    uVar4 = (*(code *)*puVar1)(0x1018,puVar3,in_DX);
  }
  return uVar4;
}



// ==== 1018:015a  FUN_1018_015a ====

undefined2 __cdecl16far FUN_1018_015a(void)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 in_DX;
  undefined2 extraout_DX;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_0018();
  FUN_1008_0388(0x32,0,0x1018,uVar1,in_DX);
  uVar1 = extraout_DX;
  iVar2 = FUN_1018_0018();
  return *(undefined2 *)(iVar2 + 0xaa);
}



// ==== 1018:0196  FUN_1018_0196 ====

undefined4 __stdcall16far FUN_1018_0196(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  return CONCAT22(param_2,param_1);
}



// ==== 1018:01b2  FUN_1018_01b2 ====

undefined2 * __stdcall16far FUN_1018_01b2(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  *param_1 = param_3;
  ((undefined2 *)param_1)[1] = param_2;
  return param_1;
}



// ==== 1018:020e  FUN_1018_020e ====

undefined2 * __stdcall16far FUN_1018_020e(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  *param_1 = param_2;
  ((undefined2 *)param_1)[1] = param_3;
  return param_1;
}



// ==== 1018:023a  FUN_1018_023a ====

undefined2 * __stdcall16far FUN_1018_023a(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  *param_1 = param_2;
  ((undefined2 *)param_1)[1] = param_3;
  return param_1;
}



// ==== 1018:0266  FUN_1018_0266 ====

undefined2 __stdcall16far FUN_1018_0266(int *param_1,int param_2,int param_3)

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



// ==== 1018:02a2  FUN_1018_02a2 ====

undefined2 __stdcall16far FUN_1018_02a2(int *param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if ((*param_1 == param_2) && (((int *)param_1)[1] == param_3)) {
    uVar1 = 0;
  }
  else {
    uVar1 = 1;
  }
  return uVar1;
}



// ==== 1018:02de  FUN_1018_02de ====

void __stdcall16far FUN_1018_02de(int *param_1,int param_2,int param_3)

{
  FUN_1028_6e40();
  *param_1 = *param_1 + param_2;
  ((int *)param_1)[1] = ((int *)param_1)[1] + param_3;
  return;
}



// ==== 1018:036e  FUN_1018_036e ====

undefined4 __stdcall16far
FUN_1018_036e(int *param_1,int param_2,int param_3,undefined2 param_4,undefined2 param_5)

{
  FUN_1028_6e40();
  FUN_1018_01b2(param_4,param_5,((int *)param_1)[1] - param_3,*param_1 - param_2);
  return CONCAT22(param_5,param_4);
}



// ==== 1018:03aa  FUN_1018_03aa ====

undefined4 __stdcall16far FUN_1018_03aa(int *param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  FUN_1018_01b2(param_2,param_3,-((int *)param_1)[1],-*param_1);
  return CONCAT22(param_3,param_2);
}



// ==== 1018:03e4  FUN_1018_03e4 ====

undefined4 __stdcall16far FUN_1018_03e4(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  return CONCAT22(param_2,param_1);
}



// ==== 1018:0400  FUN_1018_0400 ====

undefined2 * __stdcall16far FUN_1018_0400(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  *param_1 = param_3;
  ((undefined2 *)param_1)[1] = param_2;
  return param_1;
}



// ==== 1018:0430  FUN_1018_0430 ====

undefined2 * __stdcall16far FUN_1018_0430(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  *param_1 = param_2;
  ((undefined2 *)param_1)[1] = param_3;
  return param_1;
}



// ==== 1018:045c  FUN_1018_045c ====

undefined2 * __stdcall16far FUN_1018_045c(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  *param_1 = param_2;
  ((undefined2 *)param_1)[1] = param_3;
  return param_1;
}



// ==== 1018:0488  FUN_1018_0488 ====

undefined2 * __stdcall16far FUN_1018_0488(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  *param_1 = param_2;
  ((undefined2 *)param_1)[1] = param_3;
  return param_1;
}



// ==== 1018:04b4  FUN_1018_04b4 ====

void __stdcall16far FUN_1018_04b4(int *param_1,int param_2,int param_3)

{
  FUN_1028_6e40();
  *param_1 = *param_1 + param_3;
  ((int *)param_1)[1] = ((int *)param_1)[1] + param_2;
  return;
}



// ==== 1018:056e  FUN_1018_056e ====

undefined2 __stdcall16far FUN_1018_056e(int *param_1,int param_2,int param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if ((*param_1 == param_2) && (((int *)param_1)[1] == param_3)) {
    uVar1 = 0;
  }
  else {
    uVar1 = 1;
  }
  return uVar1;
}



// ==== 1018:05aa  FUN_1018_05aa ====

void __stdcall16far FUN_1018_05aa(int *param_1,int param_2,int param_3)

{
  FUN_1028_6e40();
  *param_1 = *param_1 + param_2;
  ((int *)param_1)[1] = ((int *)param_1)[1] + param_3;
  return;
}



// ==== 1018:063a  FUN_1018_063a ====

undefined4 __stdcall16far
FUN_1018_063a(int *param_1,int param_2,int param_3,undefined2 param_4,undefined2 param_5)

{
  FUN_1028_6e40();
  FUN_1018_0400(param_4,param_5,((int *)param_1)[1] - param_3,*param_1 - param_2);
  return CONCAT22(param_5,param_4);
}



// ==== 1018:0676  FUN_1018_0676 ====

undefined4 __stdcall16far FUN_1018_0676(int *param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  FUN_1018_0400(param_2,param_3,-((int *)param_1)[1],-*param_1);
  return CONCAT22(param_3,param_2);
}



// ==== 1018:06b0  FUN_1018_06b0 ====

undefined4 __stdcall16far
FUN_1018_06b0(int *param_1,int param_2,int param_3,undefined2 param_4,undefined2 param_5)

{
  FUN_1028_6e40();
  FUN_1018_01b2(param_4,param_5,((int *)param_1)[1] - param_3,*param_1 - param_2);
  return CONCAT22(param_5,param_4);
}



// ==== 1018:06ec  FUN_1018_06ec ====

undefined4 __stdcall16far FUN_1018_06ec(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  return CONCAT22(param_2,param_1);
}



// ==== 1018:0708  FUN_1018_0708 ====

undefined2 * __stdcall16far
FUN_1018_0708(undefined2 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  *param_1 = param_5;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  puVar1[1] = param_4;
  puVar1[2] = param_3;
  puVar1[3] = param_2;
  return param_1;
}



// ==== 1018:07ec  FUN_1018_07ec ====

int __stdcall16far FUN_1018_07ec(int *param_1)

{
  FUN_1028_6e40();
  return ((int *)param_1)[2] - *param_1;
}



// ==== 1018:0810  FUN_1018_0810 ====

int __stdcall16far FUN_1018_0810(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  return *(int *)((int)param_1 + 6) - *(int *)((int)param_1 + 2);
}



// ==== 1018:0834  FUN_1018_0834 ====

undefined4 __stdcall16far FUN_1018_0834(int *param_1,undefined2 param_2,undefined2 param_3)

{
  int *piVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  piVar1 = (int *)param_1;
  FUN_1018_01b2(param_2,param_3,piVar1[3] - piVar1[1],piVar1[2] - *param_1);
  return CONCAT22(param_3,param_2);
}



// ==== 1018:0878  FUN_1018_0878 ====

undefined4 __stdcall16far FUN_1018_0878(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  return CONCAT22(param_2,param_1);
}



// ==== 1018:0894  FUN_1018_0894 ====

undefined4 __stdcall16far FUN_1018_0894(int param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  return CONCAT22(param_2,param_1 + 4);
}



// ==== 1018:08b8  FUN_1018_08b8 ====

undefined4 __stdcall16far FUN_1018_08b8(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  return CONCAT22(param_2,param_1);
}



// ==== 1018:08d4  FUN_1018_08d4 ====

undefined4 __stdcall16far FUN_1018_08d4(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  return CONCAT22(param_2,param_1);
}



// ==== 1018:08f0  FUN_1018_08f0 ====

void __stdcall16far FUN_1018_08f0(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  ISRECTEMPTY(0x1028,param_1,param_2);
  return;
}



// ==== 1018:0964  FUN_1018_0964 ====

void __stdcall16far
FUN_1018_0964(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  PTINRECT(0x1028,param_3,param_4,param_1);
  return;
}



// ==== 1018:09ba  FUN_1018_09ba ====

void __stdcall16far FUN_1018_09ba(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  SETRECTEMPTY(0x1028,param_1,param_2);
  return;
}



// ==== 1018:0a04  FUN_1018_0a04 ====

void __stdcall16far
FUN_1018_0a04(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  EQUALRECT(0x1028,param_3,param_4,param_1);
  return;
}



// ==== 1018:0a2c  FUN_1018_0a2c ====

void __stdcall16far
FUN_1018_0a2c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  INFLATERECT(0x1028,param_3,param_4,param_1);
  return;
}



// ==== 1018:0bd8  FUN_1018_0bd8 ====

void __stdcall16far
FUN_1018_0bd8(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  OFFSETRECT(0x1028,param_4,param_3,param_1);
  return;
}



// ==== 1018:0d90  FUN_1018_0d90 ====

undefined2 * __stdcall16far
FUN_1018_0d90(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 *param_5)

{
  undefined2 unaff_DI;
  undefined2 *puVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined2 local_c;
  undefined2 *puStack_a;
  
  FUN_1028_6e40();
  puStack_a = &local_c;
  local_c = 0x1028;
  FUN_1018_06ec();
  puStack_a = &local_c;
  local_c = param_2;
  UNIONRECT(0x1018,param_3,param_4,param_1);
  uVar2 = (undefined2)((ulong)param_5 >> 0x10);
  puVar1 = (undefined2 *)param_5;
  *param_5 = local_c;
  puVar1[1] = puStack_a;
  puVar1[2] = unaff_SS;
  puVar1[3] = unaff_DI;
  return param_5;
}



// ==== 1018:0de0  FUN_1018_0de0 ====

void __stdcall16far
FUN_1018_0de0(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  SUBTRACTRECT(0x1028,param_3,param_4,param_5,param_6,param_1);
  return;
}



// ==== 1018:0e3e  FUN_1018_0e3e ====

undefined4 __stdcall16far
FUN_1018_0e3e(undefined1 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 unaff_SS;
  
  FUN_1028_6e40();
  FUN_1010_7f1e(param_3,param_4,4,&param_1,unaff_SS);
  return CONCAT22(param_4,param_3);
}



// ==== 1018:0e6e  FUN_1018_0e6e ====

undefined4 __stdcall16far
FUN_1018_0e6e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  FUN_1010_7f1e(param_3,param_4,8,param_1,param_2);
  return CONCAT22(param_4,param_3);
}



// ==== 1018:0f9a  FUN_1018_0f9a ====

void __stdcall16far FUN_1018_0f9a(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  LSTRCMP(0x1028,param_2,param_3,*param_1);
  return;
}



// ==== 1018:106a  FUN_1018_106a ====

undefined2 __stdcall16far FUN_1018_106a(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if (((int)param_1 == 0) && (param_1._2_2_ == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined2 *)((int)param_1 + 4);
  }
  return uVar1;
}



// ==== 1018:10a0  FUN_1018_10a0 ====

undefined2 * __stdcall16far FUN_1018_10a0(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xa808;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[2] = 0;
  return param_1;
}



// ==== 1018:10de  FUN_1018_10de ====

void __stdcall16far
FUN_1018_10de(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  GETOBJECT(0x1028,param_3,param_4,param_5);
  return;
}



// ==== 1018:1140  FUN_1018_1140 ====

void __stdcall16far FUN_1018_1140(undefined4 param_1)

{
  FUN_1028_6e40();
  UNREALIZEOBJECT(0x1028,*(undefined2 *)((int)param_1 + 4));
  return;
}



// ==== 1018:1162  FUN_1018_1162 ====

void __stdcall16far FUN_1018_1162(undefined2 param_1)

{
  FUN_1028_6e40();
  FUN_1028_2a06(param_1);
  return;
}



// ==== 1018:1180  FUN_1018_1180 ====

undefined2 * __stdcall16far FUN_1018_1180(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1018_10a0((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xa81c;
  ((undefined2 *)param_1)[1] = 0x1028;
  return param_1;
}



// ==== 1018:1218  FUN_1018_1218 ====

void __stdcall16far FUN_1018_1218(undefined2 param_1)

{
  FUN_1028_6e40();
  FUN_1028_2a06(param_1);
  return;
}



// ==== 1018:1236  FUN_1018_1236 ====

undefined2 * __stdcall16far FUN_1018_1236(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1018_10a0((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xa830;
  ((undefined2 *)param_1)[1] = 0x1028;
  return param_1;
}



// ==== 1018:12ca  FUN_1018_12ca ====

void __stdcall16far FUN_1018_12ca(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = CREATEBRUSHINDIRECT(0x1028,param_3);
  FUN_1028_2a68(param_1,param_2,uVar1);
  return;
}



// ==== 1018:135a  FUN_1018_135a ====

void __stdcall16far FUN_1018_135a(undefined2 param_1)

{
  FUN_1028_6e40();
  FUN_1028_2a06(param_1);
  return;
}



// ==== 1018:1378  FUN_1018_1378 ====

undefined2 * __stdcall16far FUN_1018_1378(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1018_10a0((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xa844;
  ((undefined2 *)param_1)[1] = 0x1028;
  return param_1;
}



// ==== 1018:1450  FUN_1018_1450 ====

void __stdcall16far FUN_1018_1450(undefined2 param_1)

{
  FUN_1028_6e40();
  FUN_1028_2a06(param_1);
  return;
}



// ==== 1018:146e  FUN_1018_146e ====

undefined2 * __stdcall16far FUN_1018_146e(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1018_10a0((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xa858;
  ((undefined2 *)param_1)[1] = 0x1028;
  return param_1;
}



// ==== 1018:153a  FUN_1018_153a ====

void __stdcall16far
FUN_1018_153a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  GETBITMAPBITS(0x1028,param_3,param_4,param_5,param_6);
  return;
}



// ==== 1018:156a  FUN_1018_156a ====

void __stdcall16far
FUN_1018_156a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  FUN_1018_0068();
  uVar1 = LOADBITMAP(0x1018,param_3,param_4);
  FUN_1028_2a68(param_1,param_2,uVar1);
  return;
}



// ==== 1018:16b8  FUN_1018_16b8 ====

void __stdcall16far
FUN_1018_16b8(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = CREATEDISCARDABLEBITMAP(0x1028,param_3,param_4);
  FUN_1028_2a68(param_1,param_2,uVar1);
  return;
}



// ==== 1018:16ec  FUN_1018_16ec ====

void __stdcall16far FUN_1018_16ec(undefined2 param_1)

{
  FUN_1028_6e40();
  FUN_1028_2a06(param_1);
  return;
}



// ==== 1018:170a  FUN_1018_170a ====

undefined2 * __stdcall16far FUN_1018_170a(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1018_10a0((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xa86c;
  ((undefined2 *)param_1)[1] = 0x1028;
  return param_1;
}



// ==== 1018:179c  FUN_1018_179c ====

void __stdcall16far
FUN_1018_179c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  SETPALETTEENTRIES(0x1028,param_3,param_4,param_5,param_6);
  return;
}



// ==== 1018:17ca  FUN_1018_17ca ====

void __stdcall16far
FUN_1018_17ca(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  ANIMATEPALETTE(0x1028,param_3,param_4,param_5,param_6);
  return;
}



// ==== 1018:17f8  FUN_1018_17f8 ====

void __stdcall16far
FUN_1018_17f8(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  GETNEARESTPALETTEINDEX(0x1028,param_3,param_4);
  return;
}



// ==== 1018:1820  FUN_1018_1820 ====

void __stdcall16far FUN_1018_1820(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  RESIZEPALETTE(0x1028,param_3);
  return;
}



// ==== 1018:1864  FUN_1018_1864 ====

undefined2 * __stdcall16far FUN_1018_1864(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1018_10a0((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xa880;
  ((undefined2 *)param_1)[1] = 0x1028;
  return param_1;
}



// ==== 1018:1a34  FUN_1018_1a34 ====

void __stdcall16far FUN_1018_1a34(undefined2 param_1,undefined2 param_2,undefined2 *param_3)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  puVar1 = (undefined2 *)param_3;
  SETRECTRGN(0x1028,puVar1[3],puVar1[2],puVar1[1],*param_3);
  return;
}



// ==== 1018:1ae2  FUN_1018_1ae2 ====

void __stdcall16far
FUN_1018_1ae2(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_106a(param_3,param_4);
  EQUALRGN(0x1018,uVar1);
  return;
}



// ==== 1018:1b10  FUN_1018_1b10 ====

void __stdcall16far
FUN_1018_1b10(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  OFFSETRGN(0x1028,param_3,param_4);
  return;
}



// ==== 1018:1b38  FUN_1018_1b38 ====

void __stdcall16far
FUN_1018_1b38(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  OFFSETRGN(0x1028,param_4,param_3);
  return;
}



// ==== 1018:1b60  FUN_1018_1b60 ====

void __stdcall16far
FUN_1018_1b60(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  GETRGNBOX(0x1028,param_3,param_4);
  return;
}



// ==== 1018:1b88  FUN_1018_1b88 ====

void __stdcall16far
FUN_1018_1b88(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  PTINREGION(0x1028,param_3,param_4);
  return;
}



// ==== 1018:1bb0  FUN_1018_1bb0 ====

void __stdcall16far
FUN_1018_1bb0(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  PTINREGION(0x1028,param_4,param_3);
  return;
}



// ==== 1018:1bd8  FUN_1018_1bd8 ====

void __stdcall16far
FUN_1018_1bd8(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  RECTINREGION(0x1028,param_3,param_4);
  return;
}



// ==== 1018:1c00  FUN_1018_1c00 ====

undefined2 __stdcall16far FUN_1018_1c00(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if (((int)param_1 == 0) && (param_1._2_2_ == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined2 *)((int)param_1 + 4);
  }
  return uVar1;
}



// ==== 1018:1d32  FUN_1018_1d32 ====

void __stdcall16far FUN_1018_1d32(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  GETDEVICECAPS(0x1028,param_3);
  return;
}



// ==== 1018:1e66  FUN_1018_1e66 ====

undefined2 __stdcall16far FUN_1018_1e66(undefined4 param_1,int param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  uVar2 = 0x1028;
  FUN_1028_6e40();
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(int *)((int)param_1 + 4) != *(int *)((int)param_1 + 6)) {
    uVar2 = 0x1000;
    FUN_1000_3dd2(0x1af,0,0x1018);
  }
  if (param_2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = SELECTOBJECT(uVar2,param_2);
  }
  return uVar1;
}



// ==== 1018:1eea  FUN_1018_1eea ====

void __stdcall16far FUN_1018_1eea(undefined4 param_1)

{
  FUN_1028_6e40();
  REALIZEPALETTE(0x1028,*(undefined2 *)((int)param_1 + 4));
  return;
}



// ==== 1018:1f0c  FUN_1018_1f0c ====

void __stdcall16far FUN_1018_1f0c(undefined4 param_1)

{
  FUN_1028_6e40();
  UPDATECOLORS(0x1028,*(undefined2 *)((int)param_1 + 4));
  return;
}



// ==== 1018:1f2e  FUN_1018_1f2e ====

void __stdcall16far FUN_1018_1f2e(undefined4 param_1)

{
  FUN_1028_6e40();
  GETBKCOLOR(0x1028,*(undefined2 *)((int)param_1 + 6));
  return;
}



// ==== 1018:1f50  FUN_1018_1f50 ====

void __stdcall16far FUN_1018_1f50(undefined4 param_1)

{
  FUN_1028_6e40();
  GETBKMODE(0x1028,*(undefined2 *)((int)param_1 + 6));
  return;
}



// ==== 1018:1f72  FUN_1018_1f72 ====

void __stdcall16far FUN_1018_1f72(undefined4 param_1)

{
  FUN_1028_6e40();
  GETPOLYFILLMODE(0x1028,*(undefined2 *)((int)param_1 + 6));
  return;
}



// ==== 1018:1f94  FUN_1018_1f94 ====

void __stdcall16far FUN_1018_1f94(undefined4 param_1)

{
  FUN_1028_6e40();
  GETROP2(0x1028,*(undefined2 *)((int)param_1 + 6));
  return;
}



// ==== 1018:1fb6  FUN_1018_1fb6 ====

void __stdcall16far FUN_1018_1fb6(undefined4 param_1)

{
  FUN_1028_6e40();
  GETSTRETCHBLTMODE(0x1028,*(undefined2 *)((int)param_1 + 6));
  return;
}



// ==== 1018:1fd8  FUN_1018_1fd8 ====

void __stdcall16far FUN_1018_1fd8(undefined4 param_1)

{
  FUN_1028_6e40();
  GETTEXTCOLOR(0x1028,*(undefined2 *)((int)param_1 + 6));
  return;
}



// ==== 1018:1ffa  FUN_1018_1ffa ====

void __stdcall16far FUN_1018_1ffa(undefined4 param_1)

{
  FUN_1028_6e40();
  GETMAPMODE(0x1028,*(undefined2 *)((int)param_1 + 6));
  return;
}



// ==== 1018:201c  FUN_1018_201c ====

undefined4 __stdcall16far FUN_1018_201c(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETVIEWPORTORG(0x1028,*(undefined2 *)((int)param_1 + 6));
  FUN_1018_0488(param_2,param_3,uVar1);
  return CONCAT22(param_3,param_2);
}



// ==== 1018:2052  FUN_1018_2052 ====

undefined4 __stdcall16far FUN_1018_2052(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETVIEWPORTEXT(0x1028,*(undefined2 *)((int)param_1 + 6));
  FUN_1018_023a(param_2,param_3,uVar1);
  return CONCAT22(param_3,param_2);
}



// ==== 1018:20be  FUN_1018_20be ====

undefined4 __stdcall16far FUN_1018_20be(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETWINDOWEXT(0x1028,*(undefined2 *)((int)param_1 + 6));
  FUN_1018_023a(param_2,param_3,uVar1);
  return CONCAT22(param_3,param_2);
}



// ==== 1018:2128  FUN_1018_2128 ====

undefined4 __stdcall16far
FUN_1018_2128(undefined4 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  undefined2 *puVar1;
  
  FUN_1028_6e40();
  puVar1 = (undefined2 *)((int)*param_1 + 0x48);
  (*(code *)*puVar1)(0x1028,(undefined4 *)param_1,(int)((ulong)param_1 >> 0x10),param_3,param_2,
                     param_4,param_5);
  return CONCAT22(param_5,param_4);
}



// ==== 1018:215c  FUN_1018_215c ====

undefined4 __stdcall16far
FUN_1018_215c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  FUN_1028_167a(param_1,param_2,param_4,param_3,param_5,param_6);
  return CONCAT22(param_6,param_5);
}



// ==== 1018:21c4  FUN_1018_21c4 ====

undefined2 __stdcall16far
FUN_1018_21c4(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = DPTOLP(0x1028,param_3,param_4,param_5);
  if (iVar1 == 0) {
    uVar2 = FUN_1000_3dd2(0x1da,0,0x1018);
  }
  else {
    uVar2 = 0;
  }
  return uVar2;
}



// ==== 1018:2252  FUN_1018_2252 ====

undefined2 __stdcall16far
FUN_1018_2252(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  iVar1 = LPTODP(0x1028,param_3,param_4,param_5);
  if (iVar1 == 0) {
    uVar2 = FUN_1000_3dd2(0x1de,0,0x1018);
  }
  else {
    uVar2 = 0;
  }
  return uVar2;
}



// ==== 1018:22e0  FUN_1018_22e0 ====

void __stdcall16far
FUN_1018_22e0(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_106a(param_5,param_6);
  uVar2 = FUN_1018_106a(param_3,param_4);
  FILLRGN(0x1018,uVar2,uVar1);
  return;
}



// ==== 1018:231a  FUN_1018_231a ====

void __stdcall16far
FUN_1018_231a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_106a(param_7,param_8);
  uVar2 = FUN_1018_106a(param_5,param_6);
  FRAMERGN(0x1018,param_3,param_4,uVar2,uVar1);
  return;
}



// ==== 1018:235a  FUN_1018_235a ====

void __stdcall16far
FUN_1018_235a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_106a(param_3,param_4);
  INVERTRGN(0x1018,uVar1);
  return;
}



// ==== 1018:2388  FUN_1018_2388 ====

void __stdcall16far
FUN_1018_2388(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_106a(param_3,param_4);
  PAINTRGN(0x1018,uVar1);
  return;
}



// ==== 1018:23b6  FUN_1018_23b6 ====

void __stdcall16far
FUN_1018_23b6(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  PTVISIBLE(0x1028,param_3,param_4);
  return;
}



// ==== 1018:23de  FUN_1018_23de ====

void __stdcall16far FUN_1018_23de(undefined4 *param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 *puVar1;
  
  FUN_1028_6e40();
  puVar1 = (undefined2 *)((int)*param_1 + 0x5c);
  (*(code *)*puVar1)(0x1028,(undefined4 *)param_1,(int)((ulong)param_1 >> 0x10),param_3,param_2);
  return;
}



// ==== 1018:2406  FUN_1018_2406 ====

void __stdcall16far
FUN_1018_2406(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  RECTVISIBLE(0x1028,param_3,param_4);
  return;
}



// ==== 1018:242e  FUN_1018_242e ====

undefined4 __stdcall16far FUN_1018_242e(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETCURRENTPOSITION(0x1028,*(undefined2 *)((int)param_1 + 6));
  FUN_1018_0488(param_2,param_3,uVar1);
  return CONCAT22(param_3,param_2);
}



// ==== 1018:24fa  FUN_1018_24fa ====

void __stdcall16far
FUN_1018_24fa(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 *param_7)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_7 >> 0x10);
  puVar1 = (undefined2 *)param_7;
  ARC(0x1028,param_4,param_3,param_6,param_5,puVar1[3],puVar1[2],puVar1[1],*param_7);
  return;
}



// ==== 1018:25a4  FUN_1018_25a4 ====

void __stdcall16far
FUN_1018_25a4(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_106a(param_3,param_4);
  FRAMERECT(0x1018,uVar1,param_5,param_6);
  return;
}



// ==== 1018:25d8  FUN_1018_25d8 ====

void __stdcall16far
FUN_1018_25d8(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  INVERTRECT(0x1028,param_3,param_4);
  return;
}



// ==== 1018:2600  FUN_1018_2600 ====

void __stdcall16far
FUN_1018_2600(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  DRAWICON(0x1028,param_3,param_4,param_5);
  return;
}



// ==== 1018:2692  FUN_1018_2692 ====

void __stdcall16far
FUN_1018_2692(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 *param_7)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_7 >> 0x10);
  puVar1 = (undefined2 *)param_7;
  CHORD(0x1028,param_4,param_3,param_6,param_5,puVar1[3],puVar1[2],puVar1[1],*param_7);
  return;
}



// ==== 1018:2704  FUN_1018_2704 ====

void __stdcall16far
FUN_1018_2704(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  ELLIPSE(0x1028,param_3,param_4,param_5,param_6);
  return;
}



// ==== 1018:2732  FUN_1018_2732 ====

void __stdcall16far FUN_1018_2732(undefined2 param_1,undefined2 param_2,undefined2 *param_3)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  puVar1 = (undefined2 *)param_3;
  ELLIPSE(0x1028,puVar1[3],puVar1[2],puVar1[1],*param_3);
  return;
}



// ==== 1018:27aa  FUN_1018_27aa ====

void __stdcall16far
FUN_1018_27aa(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 *param_7)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_7 >> 0x10);
  puVar1 = (undefined2 *)param_7;
  PIE(0x1028,param_4,param_3,param_6,param_5,puVar1[3],puVar1[2],puVar1[1],*param_7);
  return;
}



// ==== 1018:2852  FUN_1018_2852 ====

void __stdcall16far
FUN_1018_2852(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  RECTANGLE(0x1028,param_3,param_4,param_5,param_6);
  return;
}



// ==== 1018:2880  FUN_1018_2880 ====

void __stdcall16far FUN_1018_2880(undefined2 param_1,undefined2 param_2,undefined2 *param_3)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  puVar1 = (undefined2 *)param_3;
  RECTANGLE(0x1028,puVar1[3],puVar1[2],puVar1[1],*param_3);
  return;
}



// ==== 1018:28f2  FUN_1018_28f2 ====

void __stdcall16far
FUN_1018_28f2(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 *param_5)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_5 >> 0x10);
  puVar1 = (undefined2 *)param_5;
  ROUNDRECT(0x1028,param_4,param_3,puVar1[3],puVar1[2],puVar1[1],*param_5);
  return;
}



// ==== 1018:2936  FUN_1018_2936 ====

void __stdcall16far
FUN_1018_2936(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8)

{
  FUN_1028_6e40();
  PATBLT(0x1028,param_3,param_4,param_5,param_6,param_7,param_8);
  return;
}



// ==== 1018:296a  FUN_1018_296a ====

void __stdcall16far
FUN_1018_296a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8,
             undefined2 param_9,undefined2 param_10,undefined2 param_11,undefined2 param_12)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_1c00(param_7,param_8);
  BITBLT(0x1018,param_3,param_4,param_5,param_6,uVar1,param_9,param_10,param_11,param_12);
  return;
}



// ==== 1018:29b0  FUN_1018_29b0 ====

void __stdcall16far
FUN_1018_29b0(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8,
             undefined2 param_9,undefined2 param_10,undefined2 param_11,undefined2 param_12,
             undefined2 param_13,undefined2 param_14)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_1c00(param_9,param_10);
  STRETCHBLT(0x1018,param_3,param_4,param_5,param_6,param_7,param_8,uVar1,param_11,param_12,param_13
             ,param_14);
  return;
}



// ==== 1018:29fc  FUN_1018_29fc ====

void __stdcall16far
FUN_1018_29fc(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  GETPIXEL(0x1028,param_3,param_4);
  return;
}



// ==== 1018:2a24  FUN_1018_2a24 ====

void __stdcall16far
FUN_1018_2a24(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  GETPIXEL(0x1028,param_4,param_3);
  return;
}



// ==== 1018:2a4c  FUN_1018_2a4c ====

void __stdcall16far
FUN_1018_2a4c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  SETPIXEL(0x1028,param_3,param_4,param_5,param_6);
  return;
}



// ==== 1018:2a7a  FUN_1018_2a7a ====

void __stdcall16far
FUN_1018_2a7a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  SETPIXEL(0x1028,param_3,param_4,param_6,param_5);
  return;
}



// ==== 1018:2aa8  FUN_1018_2aa8 ====

void __stdcall16far
FUN_1018_2aa8(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  FLOODFILL(0x1028,param_3,param_4,param_5,param_6);
  return;
}



// ==== 1018:2ad6  FUN_1018_2ad6 ====

void __stdcall16far
FUN_1018_2ad6(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7)

{
  FUN_1028_6e40();
  EXTFLOODFILL(0x1028,param_3,param_4,param_5,param_6,param_7);
  return;
}



// ==== 1018:2b7e  FUN_1018_2b7e ====

void __stdcall16far
FUN_1018_2b7e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8,
             undefined2 param_9,undefined2 param_10,undefined2 param_11,undefined2 param_12)

{
  FUN_1028_6e40();
  EXTTEXTOUT(0x1028,param_3,param_4,param_5,param_6,param_7,param_8,param_9,param_10,param_11,
             param_12);
  return;
}



// ==== 1018:2bbe  FUN_1018_2bbe ====

undefined4 __stdcall16far
FUN_1018_2bbe(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8,
             undefined2 param_9,undefined2 param_10,undefined2 param_11,undefined2 param_12,
             undefined2 param_13)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = TABBEDTEXTOUT(0x1028,param_3,param_4,param_5,param_6,param_7,param_8,param_9,param_10,
                        param_11);
  FUN_1018_023a(param_12,param_13,uVar1);
  return CONCAT22(param_13,param_12);
}



// ==== 1018:2c0e  FUN_1018_2c0e ====

void __stdcall16far
FUN_1018_2c0e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8)

{
  FUN_1028_6e40();
  DRAWTEXT(0x1028,param_3,param_4,param_5,param_6,param_7,param_8);
  return;
}



// ==== 1018:2c42  FUN_1018_2c42 ====

undefined4 __stdcall16far
FUN_1018_2c42(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETTEXTEXTENT(0x1028,param_3,param_4,param_5);
  FUN_1018_023a(param_6,param_7,uVar1);
  return CONCAT22(param_7,param_6);
}



// ==== 1018:2c80  FUN_1018_2c80 ====

undefined4 __stdcall16far
FUN_1018_2c80(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETTEXTEXTENT(0x1028,param_3,param_4,param_5);
  FUN_1018_023a(param_6,param_7,uVar1);
  return CONCAT22(param_7,param_6);
}



// ==== 1018:2cbe  FUN_1018_2cbe ====

undefined4 __stdcall16far
FUN_1018_2cbe(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8,
             undefined2 param_9,undefined2 param_10)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETTABBEDTEXTEXTENT(0x1028,param_3,param_4,param_5,param_6,param_7,param_8);
  FUN_1018_023a(param_9,param_10,uVar1);
  return CONCAT22(param_10,param_9);
}



// ==== 1018:2dba  FUN_1018_2dba ====

void __stdcall16far
FUN_1018_2dba(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  GETTEXTFACE(0x1028,param_3,param_4,param_5);
  return;
}



// ==== 1018:2e0e  FUN_1018_2e0e ====

void __stdcall16far
FUN_1018_2e0e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  GETTEXTMETRICS(0x1028,param_3,param_4);
  return;
}



// ==== 1018:2e36  FUN_1018_2e36 ====

void __stdcall16far FUN_1018_2e36(undefined4 param_1)

{
  FUN_1028_6e40();
  GETTEXTCHARACTEREXTRA(0x1028,*(undefined2 *)((int)param_1 + 6));
  return;
}



// ==== 1018:2e58  FUN_1018_2e58 ====

void __stdcall16far
FUN_1018_2e58(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  GETCHARWIDTH(0x1028,param_3,param_4,param_5,param_6);
  return;
}



// ==== 1018:2e86  FUN_1018_2e86 ====

void __stdcall16far
FUN_1018_2e86(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  GETCHARWIDTH(0x1028,param_3,param_4,param_5,param_6);
  return;
}



// ==== 1018:2eb4  FUN_1018_2eb4 ====

undefined4 __stdcall16far FUN_1018_2eb4(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETASPECTRATIOFILTER(0x1028,*(undefined2 *)((int)param_1 + 6));
  FUN_1018_023a(param_2,param_3,uVar1);
  return CONCAT22(param_3,param_2);
}



// ==== 1018:2f30  FUN_1018_2f30 ====

void __stdcall16far FUN_1018_2f30(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  PLAYMETAFILE(0x1028,param_3);
  return;
}



// ==== 1018:2f8a  FUN_1018_2f8a ====

void __stdcall16far FUN_1018_2f8a(void)

{
  FUN_1028_6e40();
  QUERYABORT(0x1028,0);
  return;
}



// ==== 1018:2fae  FUN_1018_2fae ====

void __stdcall16far
FUN_1018_2fae(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  SETBOUNDSRECT(0x1028,param_3,param_4,param_5);
  return;
}



// ==== 1018:309a  FUN_1018_309a ====

void __stdcall16far
FUN_1018_309a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8,
             undefined2 param_9,undefined2 param_10)

{
  FUN_1028_6e40();
  GETFONTDATA(0x1028,param_3,param_4,param_5,param_6,param_7,param_8,param_9,param_10);
  return;
}



// ==== 1018:30d4  FUN_1018_30d4 ====

void __stdcall16far
FUN_1018_30d4(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  GETKERNINGPAIRS(0x1028,param_3,param_4,param_5);
  return;
}



// ==== 1018:3140  FUN_1018_3140 ====

undefined2 * __stdcall16far FUN_1018_3140(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xa894;
  ((undefined2 *)param_1)[1] = 0x1028;
  ((undefined2 *)param_1)[2] = 0;
  return param_1;
}



// ==== 1018:317e  FUN_1018_317e ====

void __stdcall16far FUN_1018_317e(undefined2 param_1,undefined2 param_2)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = CREATEMENU(0x1028);
  FUN_1008_8d58(param_1,param_2,uVar1);
  return;
}



// ==== 1018:31ce  FUN_1018_31ce ====

undefined2 __stdcall16far FUN_1018_31ce(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if (((int)param_1 == 0) && (param_1._2_2_ == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined2 *)((int)param_1 + 4);
  }
  return uVar1;
}



// ==== 1018:3204  FUN_1018_3204 ====

void __stdcall16far
FUN_1018_3204(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  DELETEMENU(0x1028,param_3,param_4);
  return;
}



// ==== 1018:322c  FUN_1018_322c ====

void __stdcall16far
FUN_1018_322c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  APPENDMENU(0x1028,param_3,param_4,param_5,param_6);
  return;
}



// ==== 1018:325a  FUN_1018_325a ====

void __stdcall16far
FUN_1018_325a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,uint param_6)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  param_6 = param_6 | 4;
  uVar1 = FUN_1018_106a(param_3,param_4);
  APPENDMENU(0x1018,uVar1,0,param_5,param_6);
  return;
}



// ==== 1018:329c  FUN_1018_329c ====

void __stdcall16far
FUN_1018_329c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  CHECKMENUITEM(0x1028,param_3,param_4);
  return;
}



// ==== 1018:32c4  FUN_1018_32c4 ====

void __stdcall16far
FUN_1018_32c4(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  ENABLEMENUITEM(0x1028,param_3,param_4);
  return;
}



// ==== 1018:32ec  FUN_1018_32ec ====

void __stdcall16far FUN_1018_32ec(undefined4 param_1)

{
  FUN_1028_6e40();
  GETMENUITEMCOUNT(0x1028,*(undefined2 *)((int)param_1 + 4));
  return;
}



// ==== 1018:330e  FUN_1018_330e ====

void __stdcall16far FUN_1018_330e(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  GETMENUITEMID(0x1028,param_3);
  return;
}



// ==== 1018:335c  FUN_1018_335c ====

void __stdcall16far
FUN_1018_335c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7)

{
  FUN_1028_6e40();
  GETMENUSTRING(0x1028,param_3,param_4,param_5,param_6,param_7);
  return;
}



// ==== 1018:338e  FUN_1018_338e ====

void __stdcall16far FUN_1018_338e(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETSUBMENU(0x1028,param_3);
  FUN_1008_8bc8(uVar1);
  return;
}



// ==== 1018:33ba  FUN_1018_33ba ====

void __stdcall16far
FUN_1018_33ba(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7)

{
  FUN_1028_6e40();
  INSERTMENU(0x1028,param_3,param_4,param_5,param_6,param_7);
  return;
}



// ==== 1018:3432  FUN_1018_3432 ====

void __stdcall16far
FUN_1018_3432(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7)

{
  FUN_1028_6e40();
  MODIFYMENU(0x1028,param_3,param_4,param_5,param_6,param_7);
  return;
}



// ==== 1018:34d2  FUN_1018_34d2 ====

void __stdcall16far
FUN_1018_34d2(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_106a(param_5,param_6);
  uVar2 = FUN_1018_106a(param_3,param_4);
  SETMENUITEMBITMAPS(0x1018,uVar2,uVar1,param_7,param_8);
  return;
}



// ==== 1018:3512  FUN_1018_3512 ====

void __stdcall16far
FUN_1018_3512(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  FUN_1018_0068();
  uVar1 = LOADMENU(0x1018,param_3,param_4);
  FUN_1008_8d58(param_1,param_2,uVar1);
  return;
}



// ==== 1018:3966  FUN_1018_3966 ====

undefined2 __stdcall16far FUN_1018_3966(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  if (((int)param_1 == 0) && (param_1._2_2_ == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined2 *)((int)param_1 + 0x14);
  }
  return uVar1;
}



// ==== 1018:399c  FUN_1018_399c ====

void __stdcall16far FUN_1018_399c(void)

{
  FUN_1028_6e40();
  GETWINDOWLONG(0x1028,0xfff0);
  return;
}



// ==== 1018:39c0  FUN_1018_39c0 ====

void __stdcall16far FUN_1018_39c0(void)

{
  FUN_1028_6e40();
  GETWINDOWLONG(0x1028,0xffec);
  return;
}



// ==== 1018:39e4  FUN_1018_39e4 ====

void __stdcall16far FUN_1018_39e4(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 0x16) == 0) {
    FUN_1018_49f8(iVar1,uVar2);
  }
  else {
    FUN_1008_395c(*(undefined2 *)(iVar1 + 0x16));
  }
  return;
}



// ==== 1018:3a5e  FUN_1018_3a5e ====

void __stdcall16far
FUN_1018_3a5e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,param_3,param_4,param_5,param_6);
  return;
}



// ==== 1018:3a8c  FUN_1018_3a8c ====

void __stdcall16far
FUN_1018_3a8c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  POSTMESSAGE(0x1028,param_3,param_4,param_5,param_6);
  return;
}



// ==== 1018:3aba  FUN_1018_3aba ====

void __stdcall16far FUN_1018_3aba(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  SETWINDOWTEXT(0x1028,param_2,param_3,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:3ae2  FUN_1018_3ae2 ====

void __stdcall16far
FUN_1018_3ae2(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  GETWINDOWTEXT(0x1028,param_2,param_3,param_4,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:3b30  FUN_1018_3b30 ====

void __stdcall16far FUN_1018_3b30(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined4 uVar3;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = GETWINDOWTEXTLENGTH(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  uVar2 = *(undefined2 *)((int)param_1 + 0x14);
  uVar3 = FUN_1008_3288(param_2,param_3,iVar1);
  GETWINDOWTEXT(0x1008,iVar1 + 1,uVar3,uVar2);
  return;
}



// ==== 1018:3b78  FUN_1018_3b78 ====

void __stdcall16far
FUN_1018_3b78(undefined2 param_1,undefined2 param_2,int param_3,undefined2 param_4,
             undefined2 param_5)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = 0x30;
  uVar1 = FUN_1018_106a(param_4,param_5);
  SENDMESSAGE(0x1018,param_3,param_3 >> 0xf,uVar1,uVar2);
  return;
}



// ==== 1018:3bae  FUN_1018_3bae ====

void __stdcall16far FUN_1018_3bae(void)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = SENDMESSAGE(0x1028,0,0,0,0x31);
  FUN_1018_135a(uVar1);
  return;
}



// ==== 1018:3bde  FUN_1018_3bde ====

void __stdcall16far FUN_1018_3bde(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETMENU(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  FUN_1008_8bc8(uVar1);
  return;
}



// ==== 1018:3c06  FUN_1018_3c06 ====

void __stdcall16far
FUN_1018_3c06(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_31ce(param_3,param_4);
  SETMENU(0x1018,uVar1);
  return;
}



// ==== 1018:3c34  FUN_1018_3c34 ====

void __stdcall16far FUN_1018_3c34(undefined4 param_1)

{
  FUN_1028_6e40();
  DRAWMENUBAR(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:3c56  FUN_1018_3c56 ====

void __stdcall16far FUN_1018_3c56(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETSYSTEMMENU(0x1028,param_3);
  FUN_1008_8bc8(uVar1);
  return;
}



// ==== 1018:3cd4  FUN_1018_3cd4 ====

void __stdcall16far FUN_1018_3cd4(undefined4 param_1)

{
  FUN_1028_6e40();
  ISICONIC(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:3cf6  FUN_1018_3cf6 ====

void __stdcall16far FUN_1018_3cf6(undefined4 param_1)

{
  FUN_1028_6e40();
  ISZOOMED(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:3d18  FUN_1018_3d18 ====

void __stdcall16far
FUN_1018_3d18(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7)

{
  FUN_1028_6e40();
  MOVEWINDOW(0x1028,param_3,param_4,param_5,param_6,param_7);
  return;
}



// ==== 1018:3d9a  FUN_1018_3d9a ====

void __stdcall16far
FUN_1018_3d9a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8,
             undefined2 param_9)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_3966(param_8,param_9);
  SETWINDOWPOS(0x1018,param_3,param_4,param_5,param_6,param_7,uVar1);
  return;
}



// ==== 1018:3dfa  FUN_1018_3dfa ====

void __stdcall16far FUN_1018_3dfa(undefined4 param_1)

{
  FUN_1028_6e40();
  BRINGWINDOWTOTOP(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:3e1c  FUN_1018_3e1c ====

void __stdcall16far
FUN_1018_3e1c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  GETWINDOWRECT(0x1028,param_3,param_4);
  return;
}



// ==== 1018:3e44  FUN_1018_3e44 ====

void __stdcall16far
FUN_1018_3e44(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  GETCLIENTRECT(0x1028,param_3,param_4);
  return;
}



// ==== 1018:3e6c  FUN_1018_3e6c ====

void __stdcall16far
FUN_1018_3e6c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  GETWINDOWPLACEMENT(0x1028,param_3,param_4);
  return;
}



// ==== 1018:3e94  FUN_1018_3e94 ====

void __stdcall16far
FUN_1018_3e94(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  SETWINDOWPLACEMENT(0x1028,param_3,param_4);
  return;
}



// ==== 1018:3ebc  FUN_1018_3ebc ====

void __stdcall16far
FUN_1018_3ebc(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_3966(param_6,param_7);
  MAPWINDOWPOINTS(0x1018,param_3,param_4,param_5,uVar1);
  return;
}



// ==== 1018:3f2a  FUN_1018_3f2a ====

void __stdcall16far
FUN_1018_3f2a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  CLIENTTOSCREEN(0x1028,param_3,param_4);
  return;
}



// ==== 1018:3f52  FUN_1018_3f52 ====

void __stdcall16far
FUN_1018_3f52(undefined2 param_1,undefined2 param_2,int param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  CLIENTTOSCREEN(0x1028,param_3,param_4);
  CLIENTTOSCREEN(0x1080,param_3 + 4,param_4);
  return;
}



// ==== 1018:3fbc  FUN_1018_3fbc ====

void __stdcall16far
FUN_1018_3fbc(undefined2 param_1,undefined2 param_2,int param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  SCREENTOCLIENT(0x1028,param_3,param_4);
  SCREENTOCLIENT(0x1080,param_3 + 4,param_4);
  return;
}



// ==== 1018:402c  FUN_1018_402c ====

void __stdcall16far
FUN_1018_402c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  ENDPAINT(0x1028,param_3,param_4);
  return;
}



// ==== 1018:4054  FUN_1018_4054 ====

void __stdcall16far FUN_1018_4054(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETDC(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  FUN_1028_0548(uVar1);
  return;
}



// ==== 1018:407c  FUN_1018_407c ====

void __stdcall16far FUN_1018_407c(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETWINDOWDC(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  FUN_1028_0548(uVar1);
  return;
}



// ==== 1018:40a4  FUN_1018_40a4 ====

void __stdcall16far FUN_1018_40a4(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  FUN_1028_6e40();
  RELEASEDC(0x1028,*(undefined2 *)((int)param_3 + 4));
  return;
}



// ==== 1018:40ce  FUN_1018_40ce ====

void __stdcall16far FUN_1018_40ce(undefined4 param_1)

{
  FUN_1028_6e40();
  UPDATEWINDOW(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:40f0  FUN_1018_40f0 ====

void __stdcall16far FUN_1018_40f0(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,0,0,param_3,0xb);
  return;
}



// ==== 1018:411c  FUN_1018_411c ====

void __stdcall16far
FUN_1018_411c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  GETUPDATERECT(0x1028,param_3,param_4,param_5);
  return;
}



// ==== 1018:417a  FUN_1018_417a ====

void __stdcall16far FUN_1018_417a(undefined4 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  INVALIDATERECT(0x1028,param_2,0,0,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:41a4  FUN_1018_41a4 ====

void __stdcall16far
FUN_1018_41a4(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  INVALIDATERECT(0x1028,param_2,param_3,param_4,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:422a  FUN_1018_422a ====

void __stdcall16far FUN_1018_422a(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  undefined2 unaff_SI;
  undefined2 unaff_DI;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = *(undefined2 *)((int)param_1 + 0x14);
  uVar1 = FUN_1018_106a(param_2,param_3);
  VALIDATERGN(0x1018,uVar1,uVar2,unaff_DI,unaff_SI);
  return;
}



// ==== 1018:4258  FUN_1018_4258 ====

void __stdcall16far FUN_1018_4258(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  SHOWWINDOW(0x1028,param_3);
  return;
}



// ==== 1018:427e  FUN_1018_427e ====

void __stdcall16far FUN_1018_427e(undefined4 param_1)

{
  FUN_1028_6e40();
  ISWINDOWVISIBLE(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:42a0  FUN_1018_42a0 ====

void __stdcall16far FUN_1018_42a0(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  SHOWOWNEDPOPUPS(0x1028,param_3);
  return;
}



// ==== 1018:42c6  FUN_1018_42c6 ====

void __stdcall16far
FUN_1018_42c6(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7)

{
  FUN_1028_6e40();
  FUN_1008_5d4e(param_2,param_3,param_4,param_5,param_6,param_7,*(undefined2 *)((int)param_1 + 0x14)
               );
  return;
}



// ==== 1018:42fa  FUN_1018_42fa ====

void __stdcall16far FUN_1018_42fa(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  FUN_1008_5c4a(param_2,param_3,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:4322  FUN_1018_4322 ====

void __stdcall16far
FUN_1018_4322(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_106a(param_5,param_6);
  uVar1 = GETDCEX(0x1018,param_3,param_4,uVar1);
  FUN_1028_0548(uVar1);
  return;
}



// ==== 1018:435c  FUN_1018_435c ====

void __stdcall16far FUN_1018_435c(undefined4 param_1)

{
  FUN_1028_6e40();
  LOCKWINDOWUPDATE(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:437e  FUN_1018_437e ====

void __stdcall16far
FUN_1018_437e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_106a(param_4,param_5);
  REDRAWWINDOW(0x1018,param_3,uVar1,param_6,param_7);
  return;
}



// ==== 1018:43de  FUN_1018_43de ====

void __stdcall16far
FUN_1018_43de(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  SETTIMER(0x1028,param_3,param_4,param_5,param_6);
  return;
}



// ==== 1018:440c  FUN_1018_440c ====

void __stdcall16far FUN_1018_440c(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  KILLTIMER(0x1028,param_3);
  return;
}



// ==== 1018:4432  FUN_1018_4432 ====

void __stdcall16far FUN_1018_4432(undefined4 param_1)

{
  FUN_1028_6e40();
  ISWINDOWENABLED(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:4454  FUN_1018_4454 ====

void __stdcall16far FUN_1018_4454(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  ENABLEWINDOW(0x1028,param_3);
  return;
}



// ==== 1018:44c2  FUN_1018_44c2 ====

void __cdecl16far FUN_1018_44c2(void)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETCAPTURE(0x1028);
  FUN_1008_395c(uVar1);
  return;
}



// ==== 1018:450a  FUN_1018_450a ====

void __cdecl16far FUN_1018_450a(void)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETFOCUS(0x1028);
  FUN_1008_395c(uVar1);
  return;
}



// ==== 1018:452a  FUN_1018_452a ====

void __stdcall16far FUN_1018_452a(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = SETFOCUS(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  FUN_1008_395c(uVar1);
  return;
}



// ==== 1018:4552  FUN_1018_4552 ====

void __cdecl16far FUN_1018_4552(void)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETDESKTOPWINDOW(0x1028);
  FUN_1008_395c(uVar1);
  return;
}



// ==== 1018:459a  FUN_1018_459a ====

void __stdcall16far
FUN_1018_459a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  CHECKRADIOBUTTON(0x1028,param_3,param_4,param_5);
  return;
}



// ==== 1018:4682  FUN_1018_4682 ====

void __stdcall16far FUN_1018_4682(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETDLGITEM(0x1028,param_3);
  FUN_1008_395c(uVar1);
  return;
}



// ==== 1018:46dc  FUN_1018_46dc ====

void __stdcall16far
FUN_1018_46dc(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  GETDLGITEMTEXT(0x1028,param_3,param_4,param_5,param_6);
  return;
}



// ==== 1018:470a  FUN_1018_470a ====

void __stdcall16far
FUN_1018_470a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETNEXTDLGGROUPITEM(0x1028,param_3,*(undefined2 *)((int)param_4 + 0x14));
  FUN_1008_395c(uVar1);
  return;
}



// ==== 1018:473c  FUN_1018_473c ====

void __stdcall16far
FUN_1018_473c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETNEXTDLGTABITEM(0x1028,param_3,*(undefined2 *)((int)param_4 + 0x14));
  FUN_1008_395c(uVar1);
  return;
}



// ==== 1018:476e  FUN_1018_476e ====

void __stdcall16far FUN_1018_476e(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  ISDLGBUTTONCHECKED(0x1028,param_3);
  return;
}



// ==== 1018:4794  FUN_1018_4794 ====

void __stdcall16far
FUN_1018_4794(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7)

{
  FUN_1028_6e40();
  SENDDLGITEMMESSAGE(0x1028,param_3,param_4,param_5,param_6,param_7);
  return;
}



// ==== 1018:4852  FUN_1018_4852 ====

void __stdcall16far
FUN_1018_4852(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8,
             undefined2 param_9,undefined2 param_10,undefined2 param_11,undefined2 param_12,
             undefined2 param_13)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_106a(param_6,param_7);
  SCROLLWINDOWEX(0x1018,param_3,param_4,param_5,uVar1,param_8,param_9,param_10,param_11,param_12,
                 param_13);
  return;
}



// ==== 1018:489c  FUN_1018_489c ====

void __stdcall16far
FUN_1018_489c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  SHOWSCROLLBAR(0x1028,param_3,param_4);
  return;
}



// ==== 1018:48f4  FUN_1018_48f4 ====

void __stdcall16far FUN_1018_48f4(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FINDWINDOW(0x1028,param_1,param_2,param_3);
  FUN_1008_395c(uVar1);
  return;
}



// ==== 1018:4976  FUN_1018_4976 ====

void __stdcall16far FUN_1018_4976(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETWINDOW(0x1028,param_3);
  FUN_1008_395c(uVar1);
  return;
}



// ==== 1018:49ca  FUN_1018_49ca ====

void __stdcall16far FUN_1018_49ca(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = *(undefined2 *)((int)param_1 + 0x14);
  uVar1 = FUN_1018_3966(param_2,param_3);
  ISCHILD(0x1018,uVar1,uVar2);
  return;
}



// ==== 1018:49f8  FUN_1018_49f8 ====

void __stdcall16far FUN_1018_49f8(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETPARENT(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  FUN_1008_395c(uVar1);
  return;
}



// ==== 1018:4a20  FUN_1018_4a20 ====

void __stdcall16far
FUN_1018_4a20(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_3966(param_3,param_4);
  uVar1 = SETPARENT(0x1018,uVar1);
  FUN_1008_395c(uVar1);
  return;
}



// ==== 1018:4a54  FUN_1018_4a54 ====

void __stdcall16far FUN_1018_4a54(undefined2 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = WINDOWFROMPOINT(0x1028,param_1);
  FUN_1008_395c(uVar1);
  return;
}



// ==== 1018:4aea  FUN_1018_4aea ====

void __stdcall16far FUN_1018_4aea(undefined4 param_1)

{
  FUN_1028_6e40();
  OPENCLIPBOARD(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:4b0c  FUN_1018_4b0c ====

void __cdecl16far FUN_1018_4b0c(void)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETOPENCLIPBOARDWINDOW(0x1028);
  FUN_1008_395c(uVar1);
  return;
}



// ==== 1018:4b9e  FUN_1018_4b9e ====

void __stdcall16far
FUN_1018_4b9e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  CREATECARET(0x1028,param_3,param_4,0);
  return;
}



// ==== 1018:4bc8  FUN_1018_4bc8 ====

void __stdcall16far
FUN_1018_4bc8(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  CREATECARET(0x1028,param_3,param_4,1);
  return;
}



// ==== 1018:4bf2  FUN_1018_4bf2 ====

undefined2 * __stdcall16far FUN_1018_4bf2(undefined2 *param_1)

{
  undefined2 unaff_DI;
  undefined2 unaff_SS;
  undefined1 auStackY_8c [128];
  
  FUN_1028_6e40();
  FUN_1018_03e4(auStackY_8c + 0x84);
  GETCARETPOS(0x1018,auStackY_8c + 0x84);
  *param_1 = unaff_SS;
  ((undefined2 *)param_1)[1] = unaff_DI;
  return param_1;
}



// ==== 1018:4c36  FUN_1018_4c36 ====

void __stdcall16far FUN_1018_4c36(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  SETCARETPOS(0x1028,param_2);
  return;
}



// ==== 1018:4c7a  FUN_1018_4c7a ====

void __stdcall16far FUN_1018_4c7a(undefined4 param_1)

{
  FUN_1028_6e40();
  SHOWCARET(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:4c9c  FUN_1018_4c9c ====

void __stdcall16far FUN_1018_4c9c(undefined4 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  Ordinal_9(0x1028,param_2,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:4cc2  FUN_1018_4cc2 ====

void __stdcall16far FUN_1018_4cc2(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_38ee(param_1,param_2);
  return;
}



// ==== 1018:4ce4  FUN_1018_4ce4 ====

void __stdcall16far FUN_1018_4ce4(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_38ee(param_1,param_2);
  return;
}



// ==== 1018:4d8e  FUN_1018_4d8e ====

void __stdcall16far FUN_1018_4d8e(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_38ee(param_1,param_2);
  return;
}



// ==== 1018:4fae  FUN_1018_4fae ====

void __stdcall16far FUN_1018_4fae(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_38ee(param_1,param_2);
  return;
}



// ==== 1018:52bc  FUN_1018_52bc ====

void __stdcall16far FUN_1018_52bc(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_38ee(param_1,param_2);
  return;
}



// ==== 1018:58cc  FUN_1018_58cc ====

void __stdcall16far FUN_1018_58cc(undefined4 param_1)

{
  uint *puVar1;
  
  FUN_1028_6e40();
  puVar1 = (uint *)((int)param_1 + 0x58);
  *puVar1 = *puVar1 | 2;
  return;
}



// ==== 1018:58ea  FUN_1018_58ea ====

void __stdcall16far FUN_1018_58ea(undefined4 param_1,int param_2)

{
  uint *puVar1;
  uint uVar2;
  
  FUN_1028_6e40();
  if (param_2 == 0) {
    uVar2 = 0;
  }
  else {
    uVar2 = 4;
  }
  puVar1 = (uint *)((int)param_1 + 0x58);
  *puVar1 = *puVar1 | uVar2 | 8;
  return;
}



// ==== 1018:591c  FUN_1018_591c ====

bool __stdcall16far FUN_1018_591c(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(int *)((int)param_1 + 0x48) != 0;
}



// ==== 1018:5948  FUN_1018_5948 ====

void __stdcall16far
FUN_1018_5948(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  FUN_1008_7a34(param_1,param_2,param_3,param_4,param_5,0);
  return;
}



// ==== 1018:59a6  FUN_1018_59a6 ====

void __stdcall16far FUN_1018_59a6(undefined4 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  *(undefined2 *)((int)param_1 + 0x1c) = param_2;
  return;
}



// ==== 1018:59c6  FUN_1018_59c6 ====

void __stdcall16far
FUN_1018_59c6(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  ISDIALOGMESSAGE(0x1028,param_3,param_4);
  return;
}



// ==== 1018:59ee  FUN_1018_59ee ====

void __stdcall16far FUN_1018_59ee(void)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,0,0,0,0x28);
  return;
}



// ==== 1018:5a18  FUN_1018_5a18 ====

void __stdcall16far FUN_1018_5a18(void)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,0,0,1,0x28);
  return;
}



// ==== 1018:5a42  FUN_1018_5a42 ====

void __stdcall16far FUN_1018_5a42(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,1,0,*(undefined2 *)((int)param_3 + 0x14),0x28);
  return;
}



// ==== 1018:5a72  FUN_1018_5a72 ====

void __stdcall16far FUN_1018_5a72(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,0,0,param_3,0x401);
  return;
}



// ==== 1018:5a9e  FUN_1018_5a9e ====

void __stdcall16far FUN_1018_5a9e(void)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,0,0,0,0x400);
  return;
}



// ==== 1018:5aca  FUN_1018_5aca ====

void __stdcall16far FUN_1018_5aca(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  ENDDIALOG(0x1028,param_3);
  return;
}



// ==== 1018:5cc0  FUN_1018_5cc0 ====

undefined2 * __stdcall16far FUN_1018_5cc0(undefined2 *param_1)

{
  FUN_1028_6e40();
  FUN_1008_3670((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xa98c;
  ((undefined2 *)param_1)[1] = 0x1028;
  return param_1;
}



// ==== 1018:5d22  FUN_1018_5d22 ====

void __stdcall16far FUN_1018_5d22(void)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,0,0,0,0x409);
  return;
}



// ==== 1018:5eee  FUN_1018_5eee ====

void __stdcall16far FUN_1018_5eee(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,0,0,param_3,0x41a);
  return;
}



// ==== 1018:5f48  FUN_1018_5f48 ====

void __stdcall16far
FUN_1018_5f48(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,param_3,param_4,param_5,0x419);
  return;
}



// ==== 1018:6078  FUN_1018_6078 ====

void __stdcall16far FUN_1018_6078(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,0,0,param_3,0x416);
  return;
}



// ==== 1018:62b0  FUN_1018_62b0 ====

void __stdcall16far
FUN_1018_62b0(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,param_3,param_4,param_5,0x402);
  return;
}



// ==== 1018:633e  FUN_1018_633e ====

void __stdcall16far
FUN_1018_633e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,param_3,param_4,param_5,0x410);
  return;
}



// ==== 1018:656c  FUN_1018_656c ====

void __stdcall16far
FUN_1018_656c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,param_3,param_4,param_5,0x411);
  return;
}



// ==== 1018:65c2  FUN_1018_65c2 ====

void __stdcall16far
FUN_1018_65c2(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  FUN_1018_656c(param_1,param_2,param_3,param_4,param_5);
  return;
}



// ==== 1018:65ee  FUN_1018_65ee ====

void __stdcall16far
FUN_1018_65ee(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,param_3,param_4,param_5,0x408);
  return;
}



// ==== 1018:668e  FUN_1018_668e ====

void __stdcall16far FUN_1018_668e(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,0,0,param_3,0x40f);
  return;
}



// ==== 1018:6718  FUN_1018_6718 ====

void __stdcall16far
FUN_1018_6718(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,param_3,param_4,param_5,0x40a);
  return;
}



// ==== 1018:67a6  FUN_1018_67a6 ====

void __stdcall16far
FUN_1018_67a6(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,param_3,param_4,param_5,0x40c);
  return;
}



// ==== 1018:6c6a  FUN_1018_6c6a ====

void __stdcall16far FUN_1018_6c6a(void)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,0,0,0,0x41d);
  return;
}



// ==== 1018:6e1c  FUN_1018_6e1c ====

void __stdcall16far
FUN_1018_6e1c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  SENDMESSAGE(0x1028,param_3,param_4,0,0x403);
  return;
}



// ==== 1018:7160  FUN_1018_7160 ====

void __stdcall16far
FUN_1018_7160(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  SETSCROLLPOS(0x1028,param_3,param_4,2);
  return;
}



// ==== 1018:718a  FUN_1018_718a ====

void __stdcall16far
FUN_1018_718a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  FUN_1028_6e40();
  GETSCROLLRANGE(0x1028,param_3,param_4,param_5,param_6,2);
  return;
}



// ==== 1018:71ba  FUN_1018_71ba ====

void __stdcall16far
FUN_1018_71ba(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  FUN_1028_6e40();
  SETSCROLLRANGE(0x1028,param_3,param_4,param_5,2);
  return;
}



// ==== 1018:758a  FUN_1018_758a ====

undefined4 __stdcall16far FUN_1018_758a(int param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  return CONCAT22(param_2,param_1 + 0x14);
}



// ==== 1018:75ae  FUN_1018_75ae ====

undefined4 __stdcall16far FUN_1018_75ae(int param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  return CONCAT22(param_2,param_1 + 0x1c);
}



// ==== 1018:75f4  FUN_1018_75f4 ====

undefined2 __stdcall16far FUN_1018_75f4(undefined4 param_1)

{
  FUN_1028_6e40();
  return *(undefined2 *)((int)param_1 + 0x40);
}



// ==== 1018:7612  FUN_1018_7612 ====

void __stdcall16far FUN_1018_7612(undefined4 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  *(undefined2 *)((int)param_1 + 0x40) = param_2;
  return;
}



// ==== 1018:7632  FUN_1018_7632 ====

void __stdcall16far
FUN_1018_7632(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  FUN_1028_6e40();
  FUN_1018_0068();
  LOADCURSOR(0x1018,param_3,param_4);
  return;
}



// ==== 1018:77a4  FUN_1018_77a4 ====

void __stdcall16far FUN_1018_77a4(undefined4 param_1)

{
  FUN_1028_6e40();
  OPENICON(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  return;
}



// ==== 1018:77c6  FUN_1018_77c6 ====

void __stdcall16far FUN_1018_77c6(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = SETSYSMODALWINDOW(0x1028,*(undefined2 *)((int)param_1 + 0x14));
  FUN_1008_395c(uVar1);
  return;
}



// ==== 1018:77ee  FUN_1018_77ee ====

void __cdecl16far FUN_1018_77ee(void)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  uVar1 = GETSYSMODALWINDOW(0x1028);
  FUN_1008_395c(uVar1);
  return;
}



// ==== 1018:7a66  FUN_1018_7a66 ====

void __cdecl16far FUN_1018_7a66(void)

{
  FUN_1008_06f4(0x118c,0x1aa,0x1038);
  return;
}



// ==== 1018:7a82  FUN_1018_7a82 ====

undefined4 __stdcall16far FUN_1018_7a82(void)

{
  FUN_1028_6e40();
  return 0x103801aa;
}



// ==== 1018:7b38  FUN_1018_7b38 ====

void __stdcall16far FUN_1018_7b38(undefined4 param_1,int param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x3f,0x79b4,0x1018,(int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 10) != 0) {
    FUN_1000_3dd2(0x40,0x79b4,0x1018);
  }
  if (param_2 == 0) {
    FUN_1000_3dd2(0x41,0x79b4,0x1018);
  }
  uVar2 = *(undefined2 *)((int)param_1 + 6);
  FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),uVar2);
  *(undefined2 *)((int)param_1 + 4) = 0;
  *(undefined2 *)((int)param_1 + 6) = 0;
  uVar1 = FUN_1008_08c4(param_2 << 2,0x79b4,0x1018,0x47);
  *(undefined2 *)((int)param_1 + 4) = uVar1;
  *(undefined2 *)((int)param_1 + 6) = uVar2;
  FUN_1028_9c4e(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6),0,param_2 << 2);
  *(int *)((int)param_1 + 8) = param_2;
  return;
}



// ==== 1018:7c18  FUN_1018_7c18 ====

void __stdcall16far FUN_1018_7c18(undefined4 param_1)

{
  FUN_1028_6e40();
  FUN_1008_0388(0x4e,0x79b4,0x1018,(int)param_1,param_1._2_2_);
  FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6));
  *(undefined2 *)((int)param_1 + 4) = 0;
  *(undefined2 *)((int)param_1 + 6) = 0;
  *(undefined2 *)((int)param_1 + 10) = 0;
  *(undefined2 *)((int)param_1 + 0xc) = 0;
  *(undefined2 *)((int)param_1 + 0xe) = 0;
  FUN_1010_6ac2(*(undefined2 *)((int)param_1 + 0x10),*(undefined2 *)((int)param_1 + 0x12));
  *(undefined2 *)((int)param_1 + 0x10) = 0;
  *(undefined2 *)((int)param_1 + 0x12) = 0;
  return;
}



// ==== 1018:7ca8  FUN_1018_7ca8 ====

void __stdcall16far FUN_1018_7ca8(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xac44;
  puVar1[1] = 0x1028;
  FUN_1018_7c18(puVar1,uVar2);
  if (puVar1[5] != 0) {
    FUN_1000_3dd2(0x5f,0x79b4,0x1018);
  }
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1018:7d02  FUN_1018_7d02 ====

undefined4 __stdcall16far FUN_1018_7d02(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined4 uVar6;
  int local_12;
  undefined2 *puVar7;
  
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if ((*(int *)(iVar2 + 0xc) == 0) && (*(int *)(iVar2 + 0xe) == 0)) {
    FUN_1010_6a2a(0xe,*(undefined2 *)(iVar2 + 0x14),iVar2 + 0x10,uVar4);
    uVar6 = FUN_1010_69c2();
    puVar7 = (undefined2 *)
             CONCAT22((int)((ulong)uVar6 >> 0x10),
                      (undefined2 *)((int)uVar6 + (*(int *)(iVar2 + 0x14) + -1) * 0xe));
    local_12 = *(int *)(iVar2 + 0x14);
    while (local_12 = local_12 + -1, -1 < local_12) {
      uVar1 = *(undefined2 *)(iVar2 + 0xe);
      uVar5 = (undefined2)((ulong)puVar7 >> 0x10);
      puVar3 = (undefined2 *)puVar7;
      *puVar7 = *(undefined2 *)(iVar2 + 0xc);
      puVar3[1] = uVar1;
      *(undefined2 *)(iVar2 + 0xc) = puVar3;
      *(undefined2 *)(iVar2 + 0xe) = uVar5;
      puVar7 = (undefined2 *)CONCAT22(uVar5,puVar3 + -7);
    }
  }
  if ((*(int *)(iVar2 + 0xc) == 0) && (*(int *)(iVar2 + 0xe) == 0)) {
    FUN_1000_3dd2(0x77,0x79b4,0x1018);
  }
  uVar1 = *(undefined2 *)(iVar2 + 0xe);
  puVar7 = (undefined2 *)*(undefined4 *)(iVar2 + 0xc);
  uVar5 = ((undefined2 *)puVar7)[1];
  *(undefined2 *)(iVar2 + 0xc) = *puVar7;
  *(undefined2 *)(iVar2 + 0xe) = uVar5;
  *(int *)(iVar2 + 10) = *(int *)(iVar2 + 10) + 1;
  if (*(int *)(iVar2 + 10) < 1) {
    FUN_1000_3dd2(0x7c,0x79b4,0x1018);
  }
  FUN_1028_9c4e(10,uVar1,0);
  uVar4 = 4;
  FUN_1028_9c4e(0xe,uVar1,0);
  return CONCAT22(uVar1,uVar4);
}



// ==== 1018:7e7c  FUN_1018_7e7c ====

undefined2 __stdcall16far FUN_1018_7e7c(undefined4 param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  uVar1 = *(undefined2 *)(iVar2 + 0xe);
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = *(undefined2 *)(iVar2 + 0xc);
  ((undefined2 *)param_2)[1] = uVar1;
  *(undefined2 *)(iVar2 + 0xc) = (undefined2 *)param_2;
  *(undefined2 *)(iVar2 + 0xe) = uVar4;
  *(int *)(iVar2 + 10) = *(int *)(iVar2 + 10) + -1;
  if (*(int *)(iVar2 + 10) < 0) {
    uVar1 = FUN_1000_3dd2(0x8a,0x79b4,0x1018);
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1018:7ee2  FUN_1018_7ee2 ====

undefined2 * __stdcall16far FUN_1018_7ee2(undefined4 param_1,uint *param_2,int param_3,int param_4)

{
  uint uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 *puVar4;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_85b6((int)param_1,param_1._2_2_,param_3,param_4);
  *param_2 = uVar1 % *(uint *)((int)param_1 + 8);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    puVar3 = (undefined2 *)0x0;
    iVar2 = 0;
  }
  else {
    puVar3 = (undefined2 *)(*(int *)((int)param_1 + 4) + *param_2 * 4);
    puVar4 = (undefined2 *)CONCAT22(puVar3[1],(undefined2 *)*puVar3);
    while( true ) {
      puVar3 = (undefined2 *)puVar4;
      iVar2 = (int)((ulong)puVar4 >> 0x10);
      if ((puVar3 == (undefined2 *)0x0) && (iVar2 == 0)) break;
      if ((puVar3[3] == param_3) && (puVar3[4] == param_4)) goto LAB_1018_7faa;
      puVar4 = (undefined2 *)CONCAT22(puVar3[1],(undefined2 *)*puVar4);
    }
    puVar3 = (undefined2 *)0x0;
    iVar2 = 0;
  }
LAB_1018_7faa:
  return (undefined2 *)CONCAT22(iVar2,puVar3);
}



// ==== 1018:7fb0  FUN_1018_7fb0 ====

bool __stdcall16far
FUN_1018_7fb0(undefined2 param_1,undefined2 param_2,undefined2 *param_3,undefined2 param_4,
             undefined2 param_5)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 unaff_DI;
  undefined2 unaff_SS;
  long lVar3;
  undefined2 local_a;
  undefined2 local_8;
  
  _local_8 = CONCAT22(0x7fbb,local_8);
  FUN_1028_6e40();
  local_8 = param_2;
  local_a = param_1;
  FUN_1008_0388(0xa4,0x79b4,0x1018);
  _local_8 = CONCAT22(unaff_DI,param_5);
  local_a = param_4;
  lVar3 = FUN_1018_7ee2(param_1,param_2,&local_a,unaff_SS);
  uVar2 = (undefined2)((ulong)lVar3 >> 0x10);
  if (lVar3 != 0) {
    uVar1 = *(undefined2 *)((int)lVar3 + 0xc);
    *param_3 = *(undefined2 *)((int)lVar3 + 10);
    ((undefined2 *)param_3)[1] = uVar1;
  }
  return lVar3 != 0;
}



// ==== 1018:8028  FUN_1018_8028 ====

undefined2 * __stdcall16far FUN_1018_8028(undefined4 param_1,int param_2,undefined2 param_3)

{
  undefined2 uVar1;
  ulong uVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 *puVar5;
  undefined2 unaff_DI;
  undefined2 unaff_SS;
  int local_a;
  undefined2 *local_8;
  
  _local_8 = (undefined2 *)CONCAT22(0x8033,local_8);
  FUN_1028_6e40();
  local_8 = (undefined2 *)param_1._2_2_;
  local_a = (int)param_1;
  FUN_1008_0388(0xb1,0x79b4,0x1018);
  _local_8 = (undefined2 *)CONCAT22(unaff_DI,param_3);
  local_a = param_2;
  _local_8 = (undefined2 *)FUN_1018_7ee2((int)param_1,param_1._2_2_,&local_a,unaff_SS);
  if (_local_8 == (undefined2 *)0x0) {
    _local_8 = (undefined2 *)0x0;
    if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
      _local_8 = (undefined2 *)(ulong)*(uint *)((int)param_1 + 8);
      local_a = param_1._2_2_;
      FUN_1018_7b38((int)param_1);
    }
    uVar2 = (ulong)_local_8 >> 0x10;
    _local_8 = (undefined2 *)CONCAT22((int)uVar2,param_1._2_2_);
    local_a = (int)param_1;
    _local_8 = (undefined2 *)FUN_1018_7d02();
    uVar4 = (undefined2)((ulong)_local_8 >> 0x10);
    puVar3 = (undefined2 *)_local_8;
    puVar3[2] = local_a;
    puVar3[3] = param_2;
    puVar3[4] = param_3;
    puVar5 = (undefined2 *)(*(int *)((int)param_1 + 4) + local_a * 4);
    uVar1 = puVar5[1];
    *_local_8 = *puVar5;
    puVar3[1] = uVar1;
    uVar1 = *(undefined2 *)((int)param_1 + 6);
    puVar5 = (undefined2 *)(*(int *)((int)param_1 + 4) + local_a * 4);
    *puVar5 = puVar3;
    puVar5[1] = uVar4;
  }
  return local_8 + 5;
}



// ==== 1018:812c  FUN_1018_812c ====

undefined2 __stdcall16far FUN_1018_812c(undefined4 param_1,int param_2,int param_3)

{
  undefined2 *puVar1;
  uint uVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 *puVar5;
  int iVar6;
  undefined2 *puVar7;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xcb,0x79b4,0x1018,(int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    uVar4 = 0;
  }
  else {
    uVar2 = FUN_1018_85b6((int)param_1,param_1._2_2_,param_2,param_3);
    puVar3 = (undefined2 *)(*(int *)((int)param_1 + 4) + (uVar2 % *(uint *)((int)param_1 + 8)) * 4);
    puVar7 = (undefined2 *)CONCAT22(*(undefined2 *)((int)param_1 + 6),puVar3);
    puVar1 = (undefined2 *)CONCAT22(puVar3[1],(undefined2 *)*puVar7);
    while( true ) {
      puVar5 = puVar1;
      puVar3 = (undefined2 *)puVar5;
      iVar6 = (int)((ulong)puVar5 >> 0x10);
      if ((puVar3 == (undefined2 *)0x0) && (iVar6 == 0)) {
        return 0;
      }
      if ((puVar3[3] == param_2) && (puVar3[4] == param_3)) break;
      puVar1 = (undefined2 *)CONCAT22(puVar3[1],(undefined2 *)*puVar5);
      puVar7 = puVar5;
    }
    uVar4 = puVar3[1];
    *puVar7 = *puVar5;
    ((undefined2 *)puVar7)[1] = uVar4;
    FUN_1018_7e7c((int)param_1,param_1._2_2_,puVar3,iVar6);
    uVar4 = 1;
  }
  return uVar4;
}



// ==== 1018:8232  FUN_1018_8232 ====

void __stdcall16far FUN_1018_8232(undefined4 param_1,int *param_2,int *param_3,int *param_4)

{
  int iVar1;
  int *piVar2;
  int *piVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  uint uVar6;
  int iVar7;
  int *piVar8;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xe9,0x79b4,0x1018,(int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    FUN_1000_3dd2(0xea,0x79b4,0x1018);
  }
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  iVar1 = *param_4;
  piVar2 = (int *)((int *)param_4)[1];
  if ((iVar1 == 0) && (piVar2 == (int *)0x0)) {
    iVar1 = 0x1018;
    FUN_1000_3dd2(0xed,0x79b4,0x1018);
  }
  if ((iVar1 == -1) && (piVar2 == (int *)0xffff)) {
    iVar1 = -1;
    for (uVar6 = 0; uVar6 < *(uint *)((int)param_1 + 8); uVar6 = uVar6 + 1) {
      piVar2 = (int *)(*(int *)((int)param_1 + 4) + uVar6 * 4);
      iVar1 = *piVar2;
      piVar2 = (int *)piVar2[1];
      if ((iVar1 != 0) || (piVar2 != (int *)0x0)) break;
    }
    if ((iVar1 == 0) && (piVar2 == (int *)0x0)) {
      FUN_1000_3dd2(0xf5,0x79b4,0x1018);
    }
  }
  piVar8 = (int *)CONCAT22(piVar2,piVar2);
  iVar1 = FUN_1010_7506(1,0xe,piVar2,piVar2);
  if (iVar1 == 0) {
    piVar8 = (int *)CONCAT22((int)((ulong)piVar8 >> 0x10),(int *)0x1018);
    FUN_1000_3dd2(0xf9,0x79b4,0x1018);
  }
  uVar5 = (undefined2)((ulong)piVar8 >> 0x10);
  piVar2 = (int *)piVar8;
  iVar1 = *piVar8;
  iVar7 = piVar2[1];
  if ((iVar1 == 0) && (iVar7 == 0)) {
    uVar6 = piVar2[2];
    while (uVar6 = uVar6 + 1, uVar6 < *(uint *)((int)param_1 + 8)) {
      piVar3 = (int *)(*(int *)((int)param_1 + 4) + uVar6 * 4);
      iVar1 = *piVar3;
      iVar7 = piVar3[1];
      if ((iVar1 != 0) || (iVar7 != 0)) break;
    }
  }
  *param_4 = iVar1;
  ((int *)param_4)[1] = iVar7;
  iVar1 = piVar2[4];
  *param_3 = piVar2[3];
  ((int *)param_3)[1] = iVar1;
  iVar1 = piVar2[6];
  *param_2 = piVar2[5];
  ((int *)param_2)[1] = iVar1;
  return;
}



// ==== 1018:842a  FUN_1018_842a ====

/* WARNING: Removing unreachable block (ram,0x10188518) */
/* WARNING: Removing unreachable block (ram,0x1018851e) */

void __stdcall16far FUN_1018_842a(undefined4 param_1,undefined2 param_2)

{
  int iVar1;
  undefined1 local_e [2];
  
  FUN_1028_6e40();
  FUN_1008_0388();
  FUN_1000_388c();
  FUN_1000_3b24();
  FUN_1000_388c();
  iVar1 = FUN_1000_574e();
  if (iVar1 < 1) {
    return;
  }
  FUN_1000_763e();
  FUN_1000_388c();
  do {
    FUN_1018_8232((undefined2)param_1,param_1._2_2_,local_e + 2);
    FUN_1000_388c(param_2);
    FUN_1000_3c0e();
    FUN_1000_388c(param_2);
    FUN_1000_3c0e();
  } while( true );
}



// ==== 1018:852a  FUN_1018_852a ====

undefined2 __stdcall16far FUN_1018_852a(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  FUN_1008_049a((int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 8) == 0) {
    FUN_1000_3dd2(0x131,0x79b4,0x1018);
  }
  if (((*(int *)((int)param_1 + 10) == 0) || (*(int *)((int)param_1 + 4) != 0)) ||
     (*(int *)((int)param_1 + 6) != 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_1000_3dd2(0x132,0x79b4,0x1018);
  }
  return uVar1;
}



// ==== 1018:85a4  FUN_1018_85a4 ====

void __cdecl16far FUN_1018_85a4(void)

{
  FUN_1018_7a66();
  return;
}



// ==== 1018:85b6  FUN_1018_85b6 ====

uint __stdcall16far FUN_1018_85b6(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  return param_3 >> 4;
}



// ==== 1018:85de  FUN_1018_85de ====

undefined4 __stdcall16far FUN_1018_85de(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1018_7ca8(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1018:8622  FUN_1018_8622 ====

void __cdecl16far FUN_1018_8622(void)

{
  FUN_1008_06f4(0x118e,0x1be,0x1038);
  return;
}



// ==== 1018:863e  FUN_1018_863e ====

undefined4 __stdcall16far FUN_1018_863e(void)

{
  FUN_1028_6e40();
  return 0x103801be;
}



// ==== 1018:865a  FUN_1018_865a ====

undefined2 * __stdcall16far FUN_1018_865a(undefined2 *param_1,int param_2)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xac58;
  ((undefined2 *)param_1)[1] = 0x1028;
  if (param_2 < 1) {
    FUN_1000_3dd2(0x29,0x79ce,0x1018);
  }
  ((undefined2 *)param_1)[2] = 0;
  ((undefined2 *)param_1)[3] = 0;
  ((undefined2 *)param_1)[4] = 0x11;
  ((undefined2 *)param_1)[5] = 0;
  ((undefined2 *)param_1)[6] = 0;
  ((undefined2 *)param_1)[7] = 0;
  ((undefined2 *)param_1)[8] = 0;
  ((undefined2 *)param_1)[9] = 0;
  ((undefined2 *)param_1)[10] = param_2;
  return param_1;
}



// ==== 1018:86f4  FUN_1018_86f4 ====

void __stdcall16far FUN_1018_86f4(undefined4 param_1,int param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x3f,0x79ce,0x1018,(int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 10) != 0) {
    FUN_1000_3dd2(0x40,0x79ce,0x1018);
  }
  if (param_2 == 0) {
    FUN_1000_3dd2(0x41,0x79ce,0x1018);
  }
  uVar2 = *(undefined2 *)((int)param_1 + 6);
  FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),uVar2);
  *(undefined2 *)((int)param_1 + 4) = 0;
  *(undefined2 *)((int)param_1 + 6) = 0;
  uVar1 = FUN_1008_08c4(param_2 << 2,0x79ce,0x1018,0x47);
  *(undefined2 *)((int)param_1 + 4) = uVar1;
  *(undefined2 *)((int)param_1 + 6) = uVar2;
  FUN_1028_9c4e(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6),0,param_2 << 2);
  *(int *)((int)param_1 + 8) = param_2;
  return;
}



// ==== 1018:87d4  FUN_1018_87d4 ====

void __stdcall16far FUN_1018_87d4(undefined4 param_1)

{
  FUN_1028_6e40();
  FUN_1008_0388(0x4e,0x79ce,0x1018,(int)param_1,param_1._2_2_);
  FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6));
  *(undefined2 *)((int)param_1 + 4) = 0;
  *(undefined2 *)((int)param_1 + 6) = 0;
  *(undefined2 *)((int)param_1 + 10) = 0;
  *(undefined2 *)((int)param_1 + 0xc) = 0;
  *(undefined2 *)((int)param_1 + 0xe) = 0;
  FUN_1010_6ac2(*(undefined2 *)((int)param_1 + 0x10),*(undefined2 *)((int)param_1 + 0x12));
  *(undefined2 *)((int)param_1 + 0x10) = 0;
  *(undefined2 *)((int)param_1 + 0x12) = 0;
  return;
}



// ==== 1018:8864  FUN_1018_8864 ====

void __stdcall16far FUN_1018_8864(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xac58;
  puVar1[1] = 0x1028;
  FUN_1018_87d4(puVar1,uVar2);
  if (puVar1[5] != 0) {
    FUN_1000_3dd2(0x5f,0x79ce,0x1018);
  }
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1018:88be  FUN_1018_88be ====

undefined4 __stdcall16far FUN_1018_88be(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined4 uVar6;
  undefined2 *puVar7;
  int iVar8;
  
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if ((*(int *)(iVar2 + 0xc) == 0) && (*(int *)(iVar2 + 0xe) == 0)) {
    uVar6 = FUN_1010_6a2a(0xc,*(undefined2 *)(iVar2 + 0x14),iVar2 + 0x10,uVar4);
    uVar6 = FUN_1010_69c2(uVar6);
    puVar7 = (undefined2 *)
             CONCAT22((int)((ulong)uVar6 >> 0x10),
                      (undefined2 *)((int)uVar6 + (*(int *)(iVar2 + 0x14) + -1) * 0xc));
    iVar8 = *(int *)(iVar2 + 0x14);
    while (iVar8 = iVar8 + -1, -1 < iVar8) {
      uVar1 = *(undefined2 *)(iVar2 + 0xe);
      uVar5 = (undefined2)((ulong)puVar7 >> 0x10);
      puVar3 = (undefined2 *)puVar7;
      *puVar7 = *(undefined2 *)(iVar2 + 0xc);
      puVar3[1] = uVar1;
      *(undefined2 *)(iVar2 + 0xc) = puVar3;
      *(undefined2 *)(iVar2 + 0xe) = uVar5;
      puVar7 = (undefined2 *)CONCAT22(uVar5,puVar3 + -6);
    }
  }
  if ((*(int *)(iVar2 + 0xc) == 0) && (*(int *)(iVar2 + 0xe) == 0)) {
    FUN_1000_3dd2();
  }
  uVar1 = *(undefined2 *)(iVar2 + 0xe);
  puVar7 = (undefined2 *)*(undefined4 *)(iVar2 + 0xc);
  uVar5 = ((undefined2 *)puVar7)[1];
  *(undefined2 *)(iVar2 + 0xc) = *puVar7;
  *(undefined2 *)(iVar2 + 0xe) = uVar5;
  *(int *)(iVar2 + 10) = *(int *)(iVar2 + 10) + 1;
  if (*(int *)(iVar2 + 10) < 1) {
    FUN_1000_3dd2();
  }
  FUN_1028_9c4e(10,uVar1,0);
  uVar4 = 2;
  FUN_1028_9c4e(0xc,uVar1,0);
  return CONCAT22(uVar1,uVar4);
}



// ==== 1018:8a38  FUN_1018_8a38 ====

undefined2 __stdcall16far FUN_1018_8a38(undefined4 param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  uVar1 = *(undefined2 *)(iVar2 + 0xe);
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = *(undefined2 *)(iVar2 + 0xc);
  ((undefined2 *)param_2)[1] = uVar1;
  *(undefined2 *)(iVar2 + 0xc) = (undefined2 *)param_2;
  *(undefined2 *)(iVar2 + 0xe) = uVar4;
  *(int *)(iVar2 + 10) = *(int *)(iVar2 + 10) + -1;
  if (*(int *)(iVar2 + 10) < 0) {
    uVar1 = FUN_1000_3dd2(0x8a,0x79ce,0x1018);
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1018:8a9e  FUN_1018_8a9e ====

undefined2 * __stdcall16far FUN_1018_8a9e(undefined4 param_1,uint *param_2,int param_3,int param_4)

{
  uint uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 *puVar4;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_9160((int)param_1,param_1._2_2_,param_3,param_4);
  *param_2 = uVar1 % *(uint *)((int)param_1 + 8);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    puVar3 = (undefined2 *)0x0;
    iVar2 = 0;
  }
  else {
    puVar3 = (undefined2 *)(*(int *)((int)param_1 + 4) + *param_2 * 4);
    puVar4 = (undefined2 *)CONCAT22(puVar3[1],(undefined2 *)*puVar3);
    while( true ) {
      puVar3 = (undefined2 *)puVar4;
      iVar2 = (int)((ulong)puVar4 >> 0x10);
      if ((puVar3 == (undefined2 *)0x0) && (iVar2 == 0)) break;
      if ((puVar3[3] == param_3) && (puVar3[4] == param_4)) goto LAB_1018_8b66;
      puVar4 = (undefined2 *)CONCAT22(puVar3[1],(undefined2 *)*puVar4);
    }
    puVar3 = (undefined2 *)0x0;
    iVar2 = 0;
  }
LAB_1018_8b66:
  return (undefined2 *)CONCAT22(iVar2,puVar3);
}



// ==== 1018:8b6c  FUN_1018_8b6c ====

bool __stdcall16far
FUN_1018_8b6c(undefined2 param_1,undefined2 param_2,undefined2 *param_3,undefined2 param_4,
             undefined2 param_5)

{
  undefined2 unaff_DI;
  undefined2 unaff_SS;
  long lVar1;
  undefined2 local_a;
  undefined2 local_8;
  
  _local_8 = CONCAT22(0x8b77,local_8);
  FUN_1028_6e40();
  local_8 = param_2;
  local_a = param_1;
  FUN_1008_0388(0xa4,0x79ce,0x1018);
  _local_8 = CONCAT22(unaff_DI,param_5);
  local_a = param_4;
  lVar1 = FUN_1018_8a9e(param_1,param_2,&local_a,unaff_SS);
  if (lVar1 != 0) {
    *param_3 = *(undefined2 *)((int)lVar1 + 10);
  }
  return lVar1 != 0;
}



// ==== 1018:8bdc  FUN_1018_8bdc ====

undefined2 * __stdcall16far FUN_1018_8bdc(undefined4 param_1,int param_2,undefined2 param_3)

{
  undefined2 uVar1;
  ulong uVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 *puVar5;
  undefined2 unaff_DI;
  undefined2 unaff_SS;
  int local_a;
  undefined2 *local_8;
  
  _local_8 = (undefined2 *)CONCAT22(0x8be7,local_8);
  FUN_1028_6e40();
  local_8 = (undefined2 *)param_1._2_2_;
  local_a = (int)param_1;
  FUN_1008_0388(0xb1,0x79ce,0x1018);
  _local_8 = (undefined2 *)CONCAT22(unaff_DI,param_3);
  local_a = param_2;
  _local_8 = (undefined2 *)FUN_1018_8a9e((int)param_1,param_1._2_2_,&local_a,unaff_SS);
  if (_local_8 == (undefined2 *)0x0) {
    _local_8 = (undefined2 *)0x0;
    if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
      _local_8 = (undefined2 *)(ulong)*(uint *)((int)param_1 + 8);
      local_a = param_1._2_2_;
      FUN_1018_86f4((int)param_1);
    }
    uVar2 = (ulong)_local_8 >> 0x10;
    _local_8 = (undefined2 *)CONCAT22((int)uVar2,param_1._2_2_);
    local_a = (int)param_1;
    _local_8 = (undefined2 *)FUN_1018_88be();
    uVar4 = (undefined2)((ulong)_local_8 >> 0x10);
    puVar3 = (undefined2 *)_local_8;
    puVar3[2] = local_a;
    puVar3[3] = param_2;
    puVar3[4] = param_3;
    puVar5 = (undefined2 *)(*(int *)((int)param_1 + 4) + local_a * 4);
    uVar1 = puVar5[1];
    *_local_8 = *puVar5;
    puVar3[1] = uVar1;
    uVar1 = *(undefined2 *)((int)param_1 + 6);
    puVar5 = (undefined2 *)(*(int *)((int)param_1 + 4) + local_a * 4);
    *puVar5 = puVar3;
    puVar5[1] = uVar4;
  }
  return local_8 + 5;
}



// ==== 1018:8ce0  FUN_1018_8ce0 ====

undefined2 __stdcall16far FUN_1018_8ce0(undefined4 param_1,int param_2,int param_3)

{
  undefined2 *puVar1;
  uint uVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 *puVar5;
  int iVar6;
  undefined2 *puVar7;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xcb,0x79ce,0x1018,(int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    uVar4 = 0;
  }
  else {
    uVar2 = FUN_1018_9160((int)param_1,param_1._2_2_,param_2,param_3);
    puVar3 = (undefined2 *)(*(int *)((int)param_1 + 4) + (uVar2 % *(uint *)((int)param_1 + 8)) * 4);
    puVar7 = (undefined2 *)CONCAT22(*(undefined2 *)((int)param_1 + 6),puVar3);
    puVar1 = (undefined2 *)CONCAT22(puVar3[1],(undefined2 *)*puVar7);
    while( true ) {
      puVar5 = puVar1;
      puVar3 = (undefined2 *)puVar5;
      iVar6 = (int)((ulong)puVar5 >> 0x10);
      if ((puVar3 == (undefined2 *)0x0) && (iVar6 == 0)) {
        return 0;
      }
      if ((puVar3[3] == param_2) && (puVar3[4] == param_3)) break;
      puVar1 = (undefined2 *)CONCAT22(puVar3[1],(undefined2 *)*puVar5);
      puVar7 = puVar5;
    }
    uVar4 = puVar3[1];
    *puVar7 = *puVar5;
    ((undefined2 *)puVar7)[1] = uVar4;
    FUN_1018_8a38((int)param_1,param_1._2_2_,puVar3,iVar6);
    uVar4 = 1;
  }
  return uVar4;
}



// ==== 1018:8de6  FUN_1018_8de6 ====

void __stdcall16far FUN_1018_8de6(undefined4 param_1,int *param_2,int *param_3,int *param_4)

{
  int iVar1;
  int *piVar2;
  int *piVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  uint uVar6;
  int iVar7;
  int *piVar8;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xe9,0x79ce,0x1018,(int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    FUN_1000_3dd2(0xea,0x79ce,0x1018);
  }
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  iVar1 = *param_4;
  piVar2 = (int *)((int *)param_4)[1];
  if ((iVar1 == 0) && (piVar2 == (int *)0x0)) {
    iVar1 = 0x1018;
    FUN_1000_3dd2(0xed,0x79ce,0x1018);
  }
  if ((iVar1 == -1) && (piVar2 == (int *)0xffff)) {
    iVar1 = -1;
    for (uVar6 = 0; uVar6 < *(uint *)((int)param_1 + 8); uVar6 = uVar6 + 1) {
      piVar2 = (int *)(*(int *)((int)param_1 + 4) + uVar6 * 4);
      iVar1 = *piVar2;
      piVar2 = (int *)piVar2[1];
      if ((iVar1 != 0) || (piVar2 != (int *)0x0)) break;
    }
    if ((iVar1 == 0) && (piVar2 == (int *)0x0)) {
      FUN_1000_3dd2(0xf5,0x79ce,0x1018);
    }
  }
  piVar8 = (int *)CONCAT22(piVar2,piVar2);
  iVar1 = FUN_1010_7506(1,0xc,piVar2,piVar2);
  if (iVar1 == 0) {
    piVar8 = (int *)CONCAT22((int)((ulong)piVar8 >> 0x10),(int *)0x1018);
    FUN_1000_3dd2(0xf9,0x79ce,0x1018);
  }
  uVar5 = (undefined2)((ulong)piVar8 >> 0x10);
  piVar2 = (int *)piVar8;
  iVar1 = *piVar8;
  iVar7 = piVar2[1];
  if ((iVar1 == 0) && (iVar7 == 0)) {
    uVar6 = piVar2[2];
    while (uVar6 = uVar6 + 1, uVar6 < *(uint *)((int)param_1 + 8)) {
      piVar3 = (int *)(*(int *)((int)param_1 + 4) + uVar6 * 4);
      iVar1 = *piVar3;
      iVar7 = piVar3[1];
      if ((iVar1 != 0) || (iVar7 != 0)) break;
    }
  }
  *param_4 = iVar1;
  ((int *)param_4)[1] = iVar7;
  iVar1 = piVar2[4];
  *param_3 = piVar2[3];
  ((int *)param_3)[1] = iVar1;
  *param_2 = piVar2[5];
  return;
}



// ==== 1018:8fd6  FUN_1018_8fd6 ====

void __stdcall16far FUN_1018_8fd6(undefined4 param_1,int param_2,int param_3)

{
  int iVar1;
  undefined2 extraout_DX;
  undefined2 unaff_SS;
  undefined4 uVar2;
  int local_e;
  undefined2 local_a;
  
  FUN_1028_6e40();
  local_a = (int *)(undefined2)param_1;
  local_e = 0x79ce;
  FUN_1008_0388(0x116);
  local_a = (int *)0x1000;
  local_e = param_3;
  FUN_1000_388c(param_2);
  local_e = 0x1000;
  local_a = (int *)extraout_DX;
  FUN_1000_3b24();
  local_a = (int *)0xd8c;
  local_e = param_2;
  FUN_1000_388c();
  local_a = (int *)param_2;
  local_e = -0x6fce;
  iVar1 = FUN_1000_574e();
  if (0 < iVar1) {
    local_a = (int *)(undefined2)param_1;
    local_e = -0x6fbb;
    FUN_1000_756c();
    local_a = (int *)0xd96;
    local_e = param_2;
    FUN_1000_388c();
    iVar1 = param_3;
    while ((local_e != 0 || (iVar1 != 0))) {
      local_a = &local_e;
      local_e = (int)register0x00000010 + -8;
      FUN_1018_8de6((undefined2)param_1,param_1._2_2_,&local_a,unaff_SS);
      local_e = 0xd98;
      local_e = FUN_1000_388c(param_2,param_3);
      FUN_1000_3c0e();
      local_a = (int *)0x1000;
      local_e = param_3;
      uVar2 = FUN_1000_388c(param_2);
      local_a = (int *)((ulong)uVar2 >> 0x10);
      local_e = 0x1000;
      FUN_1000_3a04();
      iVar1 = (int)uVar2;
    }
  }
  return;
}



// ==== 1018:914e  FUN_1018_914e ====

void __cdecl16far FUN_1018_914e(void)

{
  FUN_1018_8622();
  return;
}



// ==== 1018:9160  FUN_1018_9160 ====

uint __stdcall16far FUN_1018_9160(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  return param_3 >> 4;
}



// ==== 1018:9188  FUN_1018_9188 ====

undefined4 __stdcall16far FUN_1018_9188(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1018_8864(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1018:921c  FUN_1018_921c ====

void __cdecl16far FUN_1018_921c(void)

{
  FUN_1008_06f4(0x1190,0x1d2,0x1038);
  return;
}



// ==== 1018:9238  FUN_1018_9238 ====

undefined4 __stdcall16far FUN_1018_9238(void)

{
  FUN_1028_6e40();
  return 0x103801d2;
}



// ==== 1018:928c  FUN_1018_928c ====

undefined2 * __stdcall16far FUN_1018_928c(undefined2 *param_1,int param_2)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xac6c;
  ((undefined2 *)param_1)[1] = 0x1028;
  if (param_2 < 1) {
    FUN_1000_3dd2(0x2b,0x79ea,0x1018);
  }
  ((undefined2 *)param_1)[2] = 0;
  ((undefined2 *)param_1)[3] = 0;
  ((undefined2 *)param_1)[4] = 0x11;
  ((undefined2 *)param_1)[5] = 0;
  ((undefined2 *)param_1)[6] = 0;
  ((undefined2 *)param_1)[7] = 0;
  ((undefined2 *)param_1)[8] = 0;
  ((undefined2 *)param_1)[9] = 0;
  ((undefined2 *)param_1)[10] = param_2;
  return param_1;
}



// ==== 1018:9326  FUN_1018_9326 ====

void __stdcall16far FUN_1018_9326(undefined4 param_1,int param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x42,0x79ea,0x1018,(int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 10) != 0) {
    FUN_1000_3dd2(0x43,0x79ea,0x1018);
  }
  if (param_2 == 0) {
    FUN_1000_3dd2(0x44,0x79ea,0x1018);
  }
  uVar2 = *(undefined2 *)((int)param_1 + 6);
  FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),uVar2);
  *(undefined2 *)((int)param_1 + 4) = 0;
  *(undefined2 *)((int)param_1 + 6) = 0;
  uVar1 = FUN_1008_08c4(param_2 << 2,0x79ea,0x1018,0x4a);
  *(undefined2 *)((int)param_1 + 4) = uVar1;
  *(undefined2 *)((int)param_1 + 6) = uVar2;
  FUN_1028_9c4e(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6),0,param_2 << 2);
  *(int *)((int)param_1 + 8) = param_2;
  return;
}



// ==== 1018:9406  FUN_1018_9406 ====

void __stdcall16far FUN_1018_9406(undefined4 param_1)

{
  int *piVar1;
  int iVar2;
  int iVar4;
  int *piVar3;
  uint uVar5;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x51,0x79ea,0x1018,(int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) != 0) || (*(int *)((int)param_1 + 6) != 0)) {
    for (uVar5 = 0; uVar5 < *(uint *)((int)param_1 + 8); uVar5 = uVar5 + 1) {
      piVar1 = (int *)(*(int *)((int)param_1 + 4) + uVar5 * 4);
      iVar2 = *piVar1;
      iVar4 = piVar1[1];
      while ((iVar2 != 0 || (iVar4 != 0))) {
        piVar3 = (int *)CONCAT22(iVar4,(int *)(iVar2 + 6));
        FUN_1008_2cb4((int *)(iVar2 + 6),iVar4);
        iVar2 = *piVar3;
        iVar4 = ((int *)piVar3)[1];
      }
    }
    FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6));
    *(undefined2 *)((int)param_1 + 4) = 0;
    *(undefined2 *)((int)param_1 + 6) = 0;
  }
  *(undefined2 *)((int)param_1 + 10) = 0;
  *(undefined2 *)((int)param_1 + 0xc) = 0;
  *(undefined2 *)((int)param_1 + 0xe) = 0;
  FUN_1010_6ac2(*(undefined2 *)((int)param_1 + 0x10),*(undefined2 *)((int)param_1 + 0x12));
  *(undefined2 *)((int)param_1 + 0x10) = 0;
  *(undefined2 *)((int)param_1 + 0x12) = 0;
  return;
}



// ==== 1018:9528  FUN_1018_9528 ====

void __stdcall16far FUN_1018_9528(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xac6c;
  puVar1[1] = 0x1028;
  FUN_1018_9406(puVar1,uVar2);
  if (puVar1[5] != 0) {
    FUN_1000_3dd2(0x6f,0x79ea,0x1018);
  }
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1018:9582  FUN_1018_9582 ====

undefined4 __stdcall16far FUN_1018_9582(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined4 uVar7;
  undefined4 local_12;
  int iVar8;
  
  FUN_1028_6e40();
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if ((*(int *)(iVar3 + 0xc) == 0) && (*(int *)(iVar3 + 0xe) == 0)) {
    uVar7 = FUN_1010_6a2a(0x12,*(undefined2 *)(iVar3 + 0x14),iVar3 + 0x10,uVar5);
    uVar7 = FUN_1010_69c2(uVar7);
    local_12 = (undefined2 *)
               CONCAT22((int)((ulong)uVar7 >> 0x10),
                        (undefined2 *)((int)uVar7 + (*(int *)(iVar3 + 0x14) + -1) * 0x12));
    iVar8 = *(int *)(iVar3 + 0x14);
    while (iVar8 = iVar8 + -1, -1 < iVar8) {
      uVar1 = *(undefined2 *)(iVar3 + 0xe);
      uVar6 = (undefined2)((ulong)local_12 >> 0x10);
      puVar4 = (undefined2 *)local_12;
      *local_12 = *(undefined2 *)(iVar3 + 0xc);
      puVar4[1] = uVar1;
      *(undefined2 *)(iVar3 + 0xc) = puVar4;
      *(undefined2 *)(iVar3 + 0xe) = uVar6;
      local_12 = (undefined2 *)CONCAT22(uVar6,puVar4 + -9);
    }
  }
  if ((*(int *)(iVar3 + 0xc) == 0) && (*(int *)(iVar3 + 0xe) == 0)) {
    FUN_1000_3dd2(0x89,0x79ea,0x1018);
  }
  uVar1 = *(undefined2 *)(iVar3 + 0xe);
  puVar2 = (undefined2 *)*(undefined4 *)(iVar3 + 0xc);
  uVar6 = ((undefined2 *)puVar2)[1];
  *(undefined2 *)(iVar3 + 0xc) = *puVar2;
  *(undefined2 *)(iVar3 + 0xe) = uVar6;
  *(int *)(iVar3 + 10) = *(int *)(iVar3 + 10) + 1;
  if (*(int *)(iVar3 + 10) < 1) {
    FUN_1000_3dd2(0x8e,0x79ea,0x1018);
  }
  FUN_1028_9bf0();
  uVar5 = 4;
  FUN_1028_9c4e(0x12,uVar1,0);
  return CONCAT22(uVar1,uVar5);
}



// ==== 1018:9702  FUN_1018_9702 ====

undefined2 __stdcall16far FUN_1018_9702(undefined4 param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  FUN_1008_2cb4((undefined2 *)param_2 + 3,param_2._2_2_);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  uVar1 = *(undefined2 *)(iVar2 + 0xe);
  *param_2 = *(undefined2 *)(iVar2 + 0xc);
  ((undefined2 *)param_2)[1] = uVar1;
  *(undefined2 *)(iVar2 + 0xc) = (undefined2 *)param_2;
  *(undefined2 *)(iVar2 + 0xe) = param_2._2_2_;
  *(int *)(iVar2 + 10) = *(int *)(iVar2 + 10) + -1;
  if (*(int *)(iVar2 + 10) < 0) {
    uVar1 = FUN_1000_3dd2(0x9d,0x79ea,0x1018);
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1018:977a  FUN_1018_977a ====

int * __stdcall16far
FUN_1018_977a(undefined4 param_1,uint *param_2,undefined2 param_3,undefined2 param_4)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  int *piVar4;
  int *piVar5;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_a036((int)param_1,param_1._2_2_,param_3,param_4);
  *param_2 = uVar1 % *(uint *)((int)param_1 + 8);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    piVar4 = (int *)0x0;
    uVar3 = 0;
  }
  else {
    piVar4 = (int *)(*(int *)((int)param_1 + 4) + *param_2 * 4);
    iVar2 = *piVar4;
    for (piVar4 = (int *)piVar4[1]; (iVar2 != 0 || (piVar4 != (int *)0x0));
        piVar4 = (int *)piVar4[1]) {
      piVar5 = (int *)CONCAT22(piVar4,piVar4);
      iVar2 = FUN_1000_431c(param_3,param_4,iVar2 + 6,piVar4);
      piVar4 = (int *)piVar5;
      uVar3 = (undefined2)((ulong)piVar5 >> 0x10);
      if (iVar2 != 0) goto LAB_1018_9847;
      iVar2 = *piVar5;
    }
    piVar4 = (int *)0x0;
    uVar3 = 0;
  }
LAB_1018_9847:
  return (int *)CONCAT22(uVar3,piVar4);
}



// ==== 1018:98c6  FUN_1018_98c6 ====

undefined2 * __stdcall16far FUN_1018_98c6(undefined4 param_1,undefined2 *param_2,undefined2 param_3)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  int unaff_DI;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined2 *puVar4;
  undefined4 uVar5;
  undefined1 auStackY_92 [128];
  
  FUN_1028_6e40();
  FUN_1008_0388(0xc4,0x79ea,0x1018,(int)param_1,param_1._2_2_);
  puVar4 = (undefined2 *)
           FUN_1018_977a((int)param_1,param_1._2_2_,auStackY_92 + 0x8c,unaff_SS,param_2,param_3);
  if (puVar4 == (undefined2 *)0x0) {
    if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
      FUN_1018_9326((int)param_1,param_1._2_2_,*(undefined2 *)((int)param_1 + 8));
    }
    uVar5 = FUN_1018_9582((int)param_1,param_1._2_2_);
    *(int *)((int)uVar5 + 4) = unaff_DI;
    puVar4 = (undefined2 *)CONCAT22(param_3,param_2);
    FUN_1008_2f16(param_2 + 3,param_3,param_2,param_3);
    puVar2 = (undefined2 *)(*(int *)((int)param_1 + 4) + unaff_DI * 4);
    uVar1 = puVar2[1];
    uVar3 = (undefined2)((ulong)puVar4 >> 0x10);
    *puVar4 = *puVar2;
    ((undefined2 *)puVar4)[1] = uVar1;
    uVar1 = *(undefined2 *)((int)param_1 + 6);
    puVar2 = (undefined2 *)(*(int *)((int)param_1 + 4) + unaff_DI * 4);
    *puVar2 = (undefined2 *)puVar4;
    puVar2[1] = uVar3;
  }
  return (undefined2 *)puVar4 + 7;
}



// ==== 1018:9adc  FUN_1018_9adc ====

void __stdcall16far
FUN_1018_9adc(undefined4 param_1,undefined2 *param_2,undefined2 param_3,int param_4,int *param_5)

{
  int iVar1;
  int *piVar2;
  int *piVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  uint uVar6;
  int *piVar7;
  int iVar8;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xfc,0x79ea,0x1018,(int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    FUN_1000_3dd2(0xfd,0x79ea,0x1018);
  }
  uVar4 = (undefined2)((ulong)param_5 >> 0x10);
  iVar1 = *param_5;
  iVar8 = ((int *)param_5)[1];
  if ((iVar1 == 0) && (iVar8 == 0)) {
    iVar1 = 0x100;
    iVar8 = 0x79ea;
    FUN_1000_3dd2(0x100,0x79ea,0x1018);
  }
  if ((iVar1 == -1) && (iVar8 == -1)) {
    for (uVar6 = 0; uVar6 < *(uint *)((int)param_1 + 8); uVar6 = uVar6 + 1) {
      piVar2 = (int *)(*(int *)((int)param_1 + 4) + uVar6 * 4);
      iVar1 = *piVar2;
      iVar8 = piVar2[1];
      if ((iVar1 != 0) || (iVar8 != 0)) break;
    }
    if ((iVar1 == 0) && (iVar8 == 0)) {
      iVar1 = 0x108;
      iVar8 = 0x79ea;
      FUN_1000_3dd2(0x108,0x79ea,0x1018);
    }
  }
  piVar7 = (int *)CONCAT22(iVar1,(int *)0x12);
  iVar1 = FUN_1010_7506(1,0x12,iVar1,iVar8);
  if (iVar1 == 0) {
    piVar7 = (int *)&DAT_79ea_010c;
    FUN_1000_3dd2(0x10c,0x79ea,0x1018);
  }
  uVar5 = (undefined2)((ulong)piVar7 >> 0x10);
  piVar2 = (int *)piVar7;
  iVar1 = *piVar7;
  iVar8 = piVar2[1];
  if ((iVar1 == 0) && (iVar8 == 0)) {
    uVar6 = piVar2[2];
    while (uVar6 = uVar6 + 1, uVar6 < *(uint *)((int)param_1 + 8)) {
      piVar3 = (int *)(*(int *)((int)param_1 + 4) + uVar6 * 4);
      iVar1 = *piVar3;
      iVar8 = piVar3[1];
      if ((iVar1 != 0) || (iVar8 != 0)) break;
    }
  }
  *param_5 = iVar1;
  ((int *)param_5)[1] = iVar8;
  piVar2 = piVar2 + 3;
  FUN_1008_2ede(param_3,param_4,piVar2,uVar5);
  uVar4 = *(undefined2 *)(param_4 + 0x10);
  *param_2 = *(undefined2 *)(param_4 + 0xe);
  ((undefined2 *)param_2)[1] = uVar4;
  return;
}



// ==== 1018:9e90  FUN_1018_9e90 ====

void __stdcall16far FUN_1018_9e90(undefined2 param_1)

{
  int iVar1;
  long lVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388();
  FUN_1000_388c();
  FUN_1000_3b24();
  FUN_1000_388c();
  iVar1 = FUN_1000_574e();
  if (0 < iVar1) {
    FUN_1000_388c();
    lVar2 = FUN_1000_78b2();
    FUN_1008_2ba4();
    while (lVar2 != 0) {
      FUN_1018_9adc(param_1);
      FUN_1000_388c();
      FUN_1008_2e2a();
      FUN_1000_388c();
      FUN_1000_3b6a();
      lVar2 = -0x607deff8;
    }
    FUN_1008_2d28();
  }
  return;
}



// ==== 1018:a024  FUN_1018_a024 ====

void __cdecl16far FUN_1018_a024(void)

{
  FUN_1018_921c();
  return;
}



// ==== 1018:a036  FUN_1018_a036 ====

int __stdcall16far FUN_1018_a036(undefined2 param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  int iVar2;
  
  FUN_1028_6e40();
  iVar2 = 0;
  while (pcVar1 = param_3, *param_3 != '\0') {
    param_3 = (char *)CONCAT22(param_3._2_2_,(char *)param_3 + 1);
    iVar2 = iVar2 * 0x21 + (int)*pcVar1;
  }
  return iVar2;
}



// ==== 1018:a082  FUN_1018_a082 ====

undefined4 __stdcall16far FUN_1018_a082(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1018_9528(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1018:a0c6  FUN_1018_a0c6 ====

void __cdecl16far FUN_1018_a0c6(void)

{
  FUN_1008_06f4(0x1192,0x1e6,0x1038);
  return;
}



// ==== 1018:a0e2  FUN_1018_a0e2 ====

undefined4 __stdcall16far FUN_1018_a0e2(void)

{
  FUN_1028_6e40();
  return 0x103801e6;
}



// ==== 1018:a198  FUN_1018_a198 ====

void __stdcall16far FUN_1018_a198(undefined4 param_1,int param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x42,0x7a06,0x1018,(int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 10) != 0) {
    FUN_1000_3dd2(0x43,0x7a06,0x1018);
  }
  if (param_2 == 0) {
    FUN_1000_3dd2(0x44,0x7a06,0x1018);
  }
  uVar2 = *(undefined2 *)((int)param_1 + 6);
  FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),uVar2);
  *(undefined2 *)((int)param_1 + 4) = 0;
  *(undefined2 *)((int)param_1 + 6) = 0;
  uVar1 = FUN_1008_08c4(param_2 << 2,0x7a06,0x1018,0x4a);
  *(undefined2 *)((int)param_1 + 4) = uVar1;
  *(undefined2 *)((int)param_1 + 6) = uVar2;
  FUN_1028_9c4e(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6),0,param_2 << 2);
  *(int *)((int)param_1 + 8) = param_2;
  return;
}



// ==== 1018:a278  FUN_1018_a278 ====

void __stdcall16far FUN_1018_a278(undefined4 param_1)

{
  int *piVar1;
  int iVar2;
  int iVar4;
  int *piVar3;
  uint uVar5;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x51,0x7a06,0x1018,(int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) != 0) || (*(int *)((int)param_1 + 6) != 0)) {
    for (uVar5 = 0; uVar5 < *(uint *)((int)param_1 + 8); uVar5 = uVar5 + 1) {
      piVar1 = (int *)(*(int *)((int)param_1 + 4) + uVar5 * 4);
      iVar2 = *piVar1;
      iVar4 = piVar1[1];
      while ((iVar2 != 0 || (iVar4 != 0))) {
        piVar3 = (int *)CONCAT22(iVar4,(int *)(iVar2 + 6));
        FUN_1008_2cb4((int *)(iVar2 + 6),iVar4);
        iVar2 = *piVar3;
        iVar4 = ((int *)piVar3)[1];
      }
    }
    FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6));
    *(undefined2 *)((int)param_1 + 4) = 0;
    *(undefined2 *)((int)param_1 + 6) = 0;
  }
  *(undefined2 *)((int)param_1 + 10) = 0;
  *(undefined2 *)((int)param_1 + 0xc) = 0;
  *(undefined2 *)((int)param_1 + 0xe) = 0;
  FUN_1010_6ac2(*(undefined2 *)((int)param_1 + 0x10),*(undefined2 *)((int)param_1 + 0x12));
  *(undefined2 *)((int)param_1 + 0x10) = 0;
  *(undefined2 *)((int)param_1 + 0x12) = 0;
  return;
}



// ==== 1018:a39a  FUN_1018_a39a ====

void __stdcall16far FUN_1018_a39a(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xac80;
  puVar1[1] = 0x1028;
  FUN_1018_a278(puVar1,uVar2);
  if (puVar1[5] != 0) {
    FUN_1000_3dd2(0x6f,0x7a06,0x1018);
  }
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1018:a3f4  FUN_1018_a3f4 ====

undefined4 __stdcall16far FUN_1018_a3f4(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined4 uVar7;
  undefined4 local_12;
  int iVar8;
  
  FUN_1028_6e40();
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if ((*(int *)(iVar3 + 0xc) == 0) && (*(int *)(iVar3 + 0xe) == 0)) {
    uVar7 = FUN_1010_6a2a(0x12,*(undefined2 *)(iVar3 + 0x14),iVar3 + 0x10,uVar5);
    uVar7 = FUN_1010_69c2(uVar7);
    local_12 = (undefined2 *)
               CONCAT22((int)((ulong)uVar7 >> 0x10),
                        (undefined2 *)((int)uVar7 + (*(int *)(iVar3 + 0x14) + -1) * 0x12));
    iVar8 = *(int *)(iVar3 + 0x14);
    while (iVar8 = iVar8 + -1, -1 < iVar8) {
      uVar1 = *(undefined2 *)(iVar3 + 0xe);
      uVar6 = (undefined2)((ulong)local_12 >> 0x10);
      puVar4 = (undefined2 *)local_12;
      *local_12 = *(undefined2 *)(iVar3 + 0xc);
      puVar4[1] = uVar1;
      *(undefined2 *)(iVar3 + 0xc) = puVar4;
      *(undefined2 *)(iVar3 + 0xe) = uVar6;
      local_12 = (undefined2 *)CONCAT22(uVar6,puVar4 + -9);
    }
  }
  if ((*(int *)(iVar3 + 0xc) == 0) && (*(int *)(iVar3 + 0xe) == 0)) {
    FUN_1000_3dd2(0x89,0x7a06,0x1018);
  }
  uVar1 = *(undefined2 *)(iVar3 + 0xe);
  puVar2 = (undefined2 *)*(undefined4 *)(iVar3 + 0xc);
  uVar6 = ((undefined2 *)puVar2)[1];
  *(undefined2 *)(iVar3 + 0xc) = *puVar2;
  *(undefined2 *)(iVar3 + 0xe) = uVar6;
  *(int *)(iVar3 + 10) = *(int *)(iVar3 + 10) + 1;
  if (*(int *)(iVar3 + 10) < 1) {
    FUN_1000_3dd2(0x8e,0x7a06,0x1018);
  }
  FUN_1028_9bf0();
  uVar5 = 4;
  FUN_1028_9c4e(0x12,uVar1,0);
  return CONCAT22(uVar1,uVar5);
}



// ==== 1018:a574  FUN_1018_a574 ====

undefined2 __stdcall16far FUN_1018_a574(undefined4 param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  FUN_1008_2cb4((undefined2 *)param_2 + 3,param_2._2_2_);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  uVar1 = *(undefined2 *)(iVar2 + 0xe);
  *param_2 = *(undefined2 *)(iVar2 + 0xc);
  ((undefined2 *)param_2)[1] = uVar1;
  *(undefined2 *)(iVar2 + 0xc) = (undefined2 *)param_2;
  *(undefined2 *)(iVar2 + 0xe) = param_2._2_2_;
  *(int *)(iVar2 + 10) = *(int *)(iVar2 + 10) + -1;
  if (*(int *)(iVar2 + 10) < 0) {
    uVar1 = FUN_1000_3dd2(0x9d,0x7a06,0x1018);
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1018:a5ec  FUN_1018_a5ec ====

int * __stdcall16far
FUN_1018_a5ec(undefined4 param_1,uint *param_2,undefined2 param_3,undefined2 param_4)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  int *piVar4;
  int *piVar5;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_acf0((int)param_1,param_1._2_2_,param_3,param_4);
  *param_2 = uVar1 % *(uint *)((int)param_1 + 8);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    piVar4 = (int *)0x0;
    uVar3 = 0;
  }
  else {
    piVar4 = (int *)(*(int *)((int)param_1 + 4) + *param_2 * 4);
    iVar2 = *piVar4;
    for (piVar4 = (int *)piVar4[1]; (iVar2 != 0 || (piVar4 != (int *)0x0));
        piVar4 = (int *)piVar4[1]) {
      piVar5 = (int *)CONCAT22(piVar4,piVar4);
      iVar2 = FUN_1000_431c(param_3,param_4,iVar2 + 6,piVar4);
      piVar4 = (int *)piVar5;
      uVar3 = (undefined2)((ulong)piVar5 >> 0x10);
      if (iVar2 != 0) goto LAB_1018_a6b9;
      iVar2 = *piVar5;
    }
    piVar4 = (int *)0x0;
    uVar3 = 0;
  }
LAB_1018_a6b9:
  return (int *)CONCAT22(uVar3,piVar4);
}



// ==== 1018:a738  FUN_1018_a738 ====

undefined2 * __stdcall16far FUN_1018_a738(undefined4 param_1,int param_2,undefined2 *param_3)

{
  ulong uVar1;
  undefined2 uVar2;
  undefined2 *puVar3;
  undefined2 unaff_DI;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined4 uVar5;
  int local_a;
  undefined2 *local_8;
  
  _local_8 = (undefined2 *)CONCAT22(0xa743,local_8);
  FUN_1028_6e40();
  local_8 = (undefined2 *)param_1._2_2_;
  local_a = (int)param_1;
  FUN_1008_0388(0xc4,0x7a06,0x1018);
  _local_8 = (undefined2 *)CONCAT22(unaff_DI,param_3);
  local_a = param_2;
  _local_8 = (undefined2 *)FUN_1018_a5ec((int)param_1,param_1._2_2_,&local_a,unaff_SS);
  if (_local_8 == (undefined2 *)0x0) {
    _local_8 = (undefined2 *)0x0;
    if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
      _local_8 = (undefined2 *)(ulong)*(uint *)((int)param_1 + 8);
      local_a = param_1._2_2_;
      FUN_1018_a198((int)param_1);
    }
    uVar1 = (ulong)_local_8 >> 0x10;
    _local_8 = (undefined2 *)CONCAT22((int)uVar1,param_1._2_2_);
    local_a = (int)param_1;
    uVar5 = FUN_1018_a3f4();
    uVar2 = (undefined2)((ulong)uVar5 >> 0x10);
    *(int *)((int)uVar5 + 4) = local_a;
    _local_8 = (undefined2 *)CONCAT22(uVar2,param_3);
    local_a = param_2;
    FUN_1008_2f16(param_3 + 3,uVar2);
    puVar3 = (undefined2 *)(*(int *)((int)param_1 + 4) + local_a * 4);
    uVar2 = puVar3[1];
    uVar4 = (undefined2)((ulong)_local_8 >> 0x10);
    *_local_8 = *puVar3;
    ((undefined2 *)_local_8)[1] = uVar2;
    uVar2 = *(undefined2 *)((int)param_1 + 6);
    puVar3 = (undefined2 *)(*(int *)((int)param_1 + 4) + local_a * 4);
    *puVar3 = (undefined2 *)_local_8;
    puVar3[1] = uVar4;
  }
  return local_8 + 7;
}



// ==== 1018:a94e  FUN_1018_a94e ====

void __stdcall16far
FUN_1018_a94e(undefined4 param_1,undefined2 *param_2,undefined2 param_3,int param_4,int *param_5)

{
  int iVar1;
  int *piVar2;
  int *piVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  uint uVar6;
  int *piVar7;
  int iVar8;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xfc,0x7a06,0x1018,(int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    FUN_1000_3dd2(0xfd,0x7a06,0x1018);
  }
  uVar4 = (undefined2)((ulong)param_5 >> 0x10);
  iVar1 = *param_5;
  iVar8 = ((int *)param_5)[1];
  if ((iVar1 == 0) && (iVar8 == 0)) {
    iVar1 = 0x100;
    iVar8 = 0x7a06;
    FUN_1000_3dd2(0x100,0x7a06,0x1018);
  }
  if ((iVar1 == -1) && (iVar8 == -1)) {
    for (uVar6 = 0; uVar6 < *(uint *)((int)param_1 + 8); uVar6 = uVar6 + 1) {
      piVar2 = (int *)(*(int *)((int)param_1 + 4) + uVar6 * 4);
      iVar1 = *piVar2;
      iVar8 = piVar2[1];
      if ((iVar1 != 0) || (iVar8 != 0)) break;
    }
    if ((iVar1 == 0) && (iVar8 == 0)) {
      iVar1 = 0x108;
      iVar8 = 0x7a06;
      FUN_1000_3dd2(0x108,0x7a06,0x1018);
    }
  }
  piVar7 = (int *)CONCAT22(iVar1,(int *)0x12);
  iVar1 = FUN_1010_7506(1,0x12,iVar1,iVar8);
  if (iVar1 == 0) {
    piVar7 = (int *)&DAT_7a06_010c;
    FUN_1000_3dd2(0x10c,0x7a06,0x1018);
  }
  uVar5 = (undefined2)((ulong)piVar7 >> 0x10);
  piVar2 = (int *)piVar7;
  iVar1 = *piVar7;
  iVar8 = piVar2[1];
  if ((iVar1 == 0) && (iVar8 == 0)) {
    uVar6 = piVar2[2];
    while (uVar6 = uVar6 + 1, uVar6 < *(uint *)((int)param_1 + 8)) {
      piVar3 = (int *)(*(int *)((int)param_1 + 4) + uVar6 * 4);
      iVar1 = *piVar3;
      iVar8 = piVar3[1];
      if ((iVar1 != 0) || (iVar8 != 0)) break;
    }
  }
  *param_5 = iVar1;
  ((int *)param_5)[1] = iVar8;
  piVar2 = piVar2 + 3;
  FUN_1008_2ede(param_3,param_4,piVar2,uVar5);
  uVar4 = *(undefined2 *)(param_4 + 0x10);
  *param_2 = *(undefined2 *)(param_4 + 0xe);
  ((undefined2 *)param_2)[1] = uVar4;
  return;
}



// ==== 1018:acde  FUN_1018_acde ====

void __cdecl16far FUN_1018_acde(void)

{
  FUN_1018_a0c6();
  return;
}



// ==== 1018:acf0  FUN_1018_acf0 ====

int __stdcall16far FUN_1018_acf0(undefined2 param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  int iVar2;
  
  FUN_1028_6e40();
  iVar2 = 0;
  while (pcVar1 = param_3, *param_3 != '\0') {
    param_3 = (char *)CONCAT22(param_3._2_2_,(char *)param_3 + 1);
    iVar2 = iVar2 * 0x21 + (int)*pcVar1;
  }
  return iVar2;
}



// ==== 1018:ad3c  FUN_1018_ad3c ====

undefined4 __stdcall16far FUN_1018_ad3c(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1018_a39a(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1018:add0  FUN_1018_add0 ====

void __cdecl16far FUN_1018_add0(void)

{
  FUN_1008_06f4(0x1194,0x1fa,0x1038);
  return;
}



// ==== 1018:adec  FUN_1018_adec ====

undefined4 __stdcall16far FUN_1018_adec(void)

{
  FUN_1028_6e40();
  return 0x103801fa;
}



// ==== 1018:ae40  FUN_1018_ae40 ====

undefined2 * __stdcall16far FUN_1018_ae40(undefined2 *param_1,int param_2)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xac94;
  ((undefined2 *)param_1)[1] = 0x1028;
  if (param_2 < 1) {
    FUN_1000_3dd2(0x2d,0x7a26,0x1018);
  }
  ((undefined2 *)param_1)[2] = 0;
  ((undefined2 *)param_1)[3] = 0;
  ((undefined2 *)param_1)[4] = 0x11;
  ((undefined2 *)param_1)[5] = 0;
  ((undefined2 *)param_1)[6] = 0;
  ((undefined2 *)param_1)[7] = 0;
  ((undefined2 *)param_1)[8] = 0;
  ((undefined2 *)param_1)[9] = 0;
  ((undefined2 *)param_1)[10] = param_2;
  return param_1;
}



// ==== 1018:aeda  FUN_1018_aeda ====

void __stdcall16far FUN_1018_aeda(undefined4 param_1,int param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x44,0x7a26,0x1018,(int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 10) != 0) {
    FUN_1000_3dd2(0x45,0x7a26,0x1018);
  }
  if (param_2 == 0) {
    FUN_1000_3dd2(0x46,0x7a26,0x1018);
  }
  uVar2 = *(undefined2 *)((int)param_1 + 6);
  FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),uVar2);
  *(undefined2 *)((int)param_1 + 4) = 0;
  *(undefined2 *)((int)param_1 + 6) = 0;
  uVar1 = FUN_1008_08c4(param_2 << 2,0x7a26,0x1018,0x4c);
  *(undefined2 *)((int)param_1 + 4) = uVar1;
  *(undefined2 *)((int)param_1 + 6) = uVar2;
  FUN_1028_9c4e(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6),0,param_2 << 2);
  *(int *)((int)param_1 + 8) = param_2;
  return;
}



// ==== 1018:afba  FUN_1018_afba ====

void __stdcall16far FUN_1018_afba(undefined4 param_1)

{
  int iVar1;
  int *piVar2;
  int iVar4;
  int *piVar3;
  uint uVar5;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x53,0x7a26,0x1018,(int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) != 0) || (*(int *)((int)param_1 + 6) != 0)) {
    for (uVar5 = 0; uVar5 < *(uint *)((int)param_1 + 8); uVar5 = uVar5 + 1) {
      piVar2 = (int *)(*(int *)((int)param_1 + 4) + uVar5 * 4);
      iVar1 = *piVar2;
      iVar4 = piVar2[1];
      while ((iVar1 != 0 || (iVar4 != 0))) {
        iVar1 = iVar1 + 6;
        FUN_1008_2cb4(iVar1,iVar4);
        piVar3 = (int *)CONCAT22(iVar4,(int *)(iVar1 + 0xe));
        FUN_1018_bc80();
        iVar1 = *piVar3;
        iVar4 = ((int *)piVar3)[1];
      }
    }
    FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6));
    *(undefined2 *)((int)param_1 + 4) = 0;
    *(undefined2 *)((int)param_1 + 6) = 0;
  }
  *(undefined2 *)((int)param_1 + 10) = 0;
  *(undefined2 *)((int)param_1 + 0xc) = 0;
  *(undefined2 *)((int)param_1 + 0xe) = 0;
  FUN_1010_6ac2(*(undefined2 *)((int)param_1 + 0x10),*(undefined2 *)((int)param_1 + 0x12));
  *(undefined2 *)((int)param_1 + 0x10) = 0;
  *(undefined2 *)((int)param_1 + 0x12) = 0;
  return;
}



// ==== 1018:b0f2  FUN_1018_b0f2 ====

void __stdcall16far FUN_1018_b0f2(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xac94;
  puVar1[1] = 0x1028;
  FUN_1018_afba(puVar1,uVar2);
  if (puVar1[5] != 0) {
    FUN_1000_3dd2(0x73,0x7a26,0x1018);
  }
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1018:b14c  FUN_1018_b14c ====

undefined4 __stdcall16far FUN_1018_b14c(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined4 uVar7;
  undefined4 local_12;
  int iVar8;
  
  FUN_1028_6e40();
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if ((*(int *)(iVar3 + 0xc) == 0) && (*(int *)(iVar3 + 0xe) == 0)) {
    uVar7 = FUN_1010_6a2a(0x16,*(undefined2 *)(iVar3 + 0x14),iVar3 + 0x10,uVar5);
    uVar7 = FUN_1010_69c2(uVar7);
    local_12 = (undefined2 *)
               CONCAT22((int)((ulong)uVar7 >> 0x10),
                        (undefined2 *)((int)uVar7 + (*(int *)(iVar3 + 0x14) + -1) * 0x16));
    iVar8 = *(int *)(iVar3 + 0x14);
    while (iVar8 = iVar8 + -1, -1 < iVar8) {
      uVar1 = *(undefined2 *)(iVar3 + 0xe);
      uVar6 = (undefined2)((ulong)local_12 >> 0x10);
      puVar4 = (undefined2 *)local_12;
      *local_12 = *(undefined2 *)(iVar3 + 0xc);
      puVar4[1] = uVar1;
      *(undefined2 *)(iVar3 + 0xc) = puVar4;
      *(undefined2 *)(iVar3 + 0xe) = uVar6;
      local_12 = (undefined2 *)CONCAT22(uVar6,puVar4 + -0xb);
    }
  }
  if ((*(int *)(iVar3 + 0xc) == 0) && (*(int *)(iVar3 + 0xe) == 0)) {
    FUN_1000_3dd2(0x8d,0x7a26,0x1018);
  }
  uVar1 = *(undefined2 *)(iVar3 + 0xe);
  puVar2 = (undefined2 *)*(undefined4 *)(iVar3 + 0xc);
  uVar6 = ((undefined2 *)puVar2)[1];
  *(undefined2 *)(iVar3 + 0xc) = *puVar2;
  *(undefined2 *)(iVar3 + 0xe) = uVar6;
  *(int *)(iVar3 + 10) = *(int *)(iVar3 + 10) + 1;
  if (*(int *)(iVar3 + 10) < 1) {
    FUN_1000_3dd2(0x92,0x7a26,0x1018);
  }
  iVar3 = 8;
  FUN_1028_9bf0();
  uVar5 = uVar1;
  FUN_1018_bc54(iVar3 + 0xe);
  return CONCAT22(uVar1,uVar5);
}



// ==== 1018:b2c8  FUN_1018_b2c8 ====

undefined2 __stdcall16far FUN_1018_b2c8(undefined4 param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  FUN_1028_6e40();
  FUN_1008_2cb4((undefined2 *)param_2 + 3,param_2._2_2_);
  FUN_1018_bc80((undefined2 *)param_2 + 7,param_2._2_2_);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  uVar1 = *(undefined2 *)(iVar2 + 0xe);
  *param_2 = *(undefined2 *)(iVar2 + 0xc);
  ((undefined2 *)param_2)[1] = uVar1;
  *(undefined2 *)(iVar2 + 0xc) = (undefined2 *)param_2;
  *(undefined2 *)(iVar2 + 0xe) = param_2._2_2_;
  *(int *)(iVar2 + 10) = *(int *)(iVar2 + 10) + -1;
  if (*(int *)(iVar2 + 10) < 0) {
    uVar1 = FUN_1000_3dd2(0xa3,0x7a26,0x1018);
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1018:b354  FUN_1018_b354 ====

int * __stdcall16far
FUN_1018_b354(undefined4 param_1,uint *param_2,undefined2 param_3,undefined2 param_4)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  int *piVar4;
  int *piVar5;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_bca0((int)param_1,param_1._2_2_,param_3,param_4);
  *param_2 = uVar1 % *(uint *)((int)param_1 + 8);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    piVar4 = (int *)0x0;
    uVar3 = 0;
  }
  else {
    piVar4 = (int *)(*(int *)((int)param_1 + 4) + *param_2 * 4);
    iVar2 = *piVar4;
    for (piVar4 = (int *)piVar4[1]; (iVar2 != 0 || (piVar4 != (int *)0x0));
        piVar4 = (int *)piVar4[1]) {
      piVar5 = (int *)CONCAT22(piVar4,piVar4);
      iVar2 = FUN_1000_431c(param_3,param_4,iVar2 + 6,piVar4);
      piVar4 = (int *)piVar5;
      uVar3 = (undefined2)((ulong)piVar5 >> 0x10);
      if (iVar2 != 0) goto LAB_1018_b421;
      iVar2 = *piVar5;
    }
    piVar4 = (int *)0x0;
    uVar3 = 0;
  }
LAB_1018_b421:
  return (int *)CONCAT22(uVar3,piVar4);
}



// ==== 1018:b4a4  FUN_1018_b4a4 ====

undefined2 * __stdcall16far FUN_1018_b4a4(undefined4 param_1,undefined2 *param_2,undefined2 param_3)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  int unaff_DI;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined2 *puVar4;
  undefined4 uVar5;
  undefined1 auStackY_92 [128];
  
  FUN_1028_6e40();
  FUN_1008_0388(0xca,0x7a26,0x1018,(int)param_1,param_1._2_2_);
  puVar4 = (undefined2 *)
           FUN_1018_b354((int)param_1,param_1._2_2_,auStackY_92 + 0x8c,unaff_SS,param_2,param_3);
  if (puVar4 == (undefined2 *)0x0) {
    if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
      FUN_1018_aeda((int)param_1,param_1._2_2_,*(undefined2 *)((int)param_1 + 8));
    }
    uVar5 = FUN_1018_b14c((int)param_1,param_1._2_2_);
    *(int *)((int)uVar5 + 4) = unaff_DI;
    puVar4 = (undefined2 *)CONCAT22(param_3,param_2);
    FUN_1008_2f16(param_2 + 3,param_3,param_2,param_3);
    puVar2 = (undefined2 *)(*(int *)((int)param_1 + 4) + unaff_DI * 4);
    uVar1 = puVar2[1];
    uVar3 = (undefined2)((ulong)puVar4 >> 0x10);
    *puVar4 = *puVar2;
    ((undefined2 *)puVar4)[1] = uVar1;
    uVar1 = *(undefined2 *)((int)param_1 + 6);
    puVar2 = (undefined2 *)(*(int *)((int)param_1 + 4) + unaff_DI * 4);
    *puVar2 = (undefined2 *)puVar4;
    puVar2[1] = uVar3;
  }
  return (undefined2 *)puVar4 + 7;
}



// ==== 1018:b6ba  FUN_1018_b6ba ====

void __stdcall16far
FUN_1018_b6ba(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             int param_5,int *param_6)

{
  int iVar1;
  int *piVar2;
  int *piVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  uint uVar6;
  int *piVar7;
  int iVar8;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x102,0x7a26,0x1018,(int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    FUN_1000_3dd2(0x103,0x7a26,0x1018);
  }
  uVar4 = (undefined2)((ulong)param_6 >> 0x10);
  iVar1 = *param_6;
  iVar8 = ((int *)param_6)[1];
  if ((iVar1 == 0) && (iVar8 == 0)) {
    iVar1 = 0x106;
    iVar8 = 0x7a26;
    FUN_1000_3dd2(0x106,0x7a26,0x1018);
  }
  if ((iVar1 == -1) && (iVar8 == -1)) {
    for (uVar6 = 0; uVar6 < *(uint *)((int)param_1 + 8); uVar6 = uVar6 + 1) {
      piVar2 = (int *)(*(int *)((int)param_1 + 4) + uVar6 * 4);
      iVar1 = *piVar2;
      iVar8 = piVar2[1];
      if ((iVar1 != 0) || (iVar8 != 0)) break;
    }
    if ((iVar1 == 0) && (iVar8 == 0)) {
      iVar1 = 0x10e;
      iVar8 = 0x7a26;
      FUN_1000_3dd2(0x10e,0x7a26,0x1018);
    }
  }
  piVar7 = (int *)CONCAT22(iVar1,(int *)0x16);
  iVar1 = FUN_1010_7506(1,0x16,iVar1,iVar8);
  if (iVar1 == 0) {
    piVar7 = (int *)&DAT_7a26_0112;
    FUN_1000_3dd2(0x112,0x7a26,0x1018);
  }
  uVar5 = (undefined2)((ulong)piVar7 >> 0x10);
  piVar2 = (int *)piVar7;
  iVar1 = *piVar7;
  iVar8 = piVar2[1];
  if ((iVar1 == 0) && (iVar8 == 0)) {
    uVar6 = piVar2[2];
    while (uVar6 = uVar6 + 1, uVar6 < *(uint *)((int)param_1 + 8)) {
      piVar3 = (int *)(*(int *)((int)param_1 + 4) + uVar6 * 4);
      iVar1 = *piVar3;
      iVar8 = piVar3[1];
      if ((iVar1 != 0) || (iVar8 != 0)) break;
    }
  }
  *param_6 = iVar1;
  ((int *)param_6)[1] = iVar8;
  piVar2 = piVar2 + 3;
  FUN_1008_2ede(param_4,param_5,piVar2,uVar5);
  FUN_1008_2ede(param_2,param_3,param_5 + 0xe,piVar2);
  return;
}



// ==== 1018:b8b8  FUN_1018_b8b8 ====

void __stdcall16far FUN_1018_b8b8(int ****param_1,int ****param_2,undefined2 param_3)

{
  int iVar1;
  int unaff_DI;
  undefined2 *puVar2;
  int ***local_16;
  undefined2 uStack_14;
  int ****ppppiStack_12;
  undefined2 *puStack_10;
  int *****local_e;
  int ****local_a;
  int ***pppiVar3;
  int ***pppiVar4;
  
  FUN_1028_6e40();
  local_e = (int *****)0x7a26;
  puStack_10 = (undefined2 *)0x12a;
  ppppiStack_12 = (int ****)0x1028;
  uStack_14 = 0xb8d9;
  FUN_1008_0388();
  local_e = (int *****)(int ****)param_1;
  puStack_10 = (undefined2 *)0x1008;
  ppppiStack_12 = (int ****)0xb8ea;
  FUN_1000_3f1c();
  local_e = (int *****)0xb8f5;
  iVar1 = FUN_1000_50e6();
  if (iVar1 == 0) {
    local_e = (int *****)param_2;
    puStack_10 = (undefined2 *)0x1000;
    ppppiStack_12 = (int ****)0xb9f9;
    FUN_1000_53fa();
    while (unaff_DI != 0) {
      local_e = (int *****)0xba14;
      FUN_1008_2ba4();
      local_e = (int *****)0xba20;
      FUN_1008_2ba4();
      local_e = (int *****)&local_16;
      puStack_10 = (undefined2 *)0x1008;
      ppppiStack_12 = (int ****)0xba32;
      FUN_1010_7652();
      local_e = (int *****)&local_e;
      puStack_10 = (undefined2 *)&DAT_1038_1010;
      ppppiStack_12 = (int ****)0xba44;
      FUN_1010_7652();
      local_e = (int *****)0xba50;
      FUN_1000_4100();
      local_e = (int *****)&local_e;
      puStack_10 = (undefined2 *)0x1000;
      ppppiStack_12 = (int ****)0xba61;
      local_e = (int *****)FUN_1000_4100();
      puStack_10 = (undefined2 *)param_1._2_2_;
      ppppiStack_12 = (int ****)param_1;
      uStack_14 = 0x1000;
      local_16 = (int ***)0xba71;
      FUN_1000_794c();
      local_e = (int *****)0xba7d;
      FUN_1008_2d28();
      local_e = (int *****)0xba89;
      FUN_1008_2d28();
      unaff_DI = unaff_DI + -1;
    }
  }
  else {
    local_e = (int *****)0x1000;
    puStack_10 = (undefined2 *)0xb910;
    FUN_1000_5192();
    if (((int ****)param_1)[5] != (int ***)0x0) {
      if ((((int ****)param_1)[2] == (int ***)0x0) && (((int ****)param_1)[3] == (int ***)0x0)) {
        local_e = (int *****)0x1000;
        puStack_10 = (undefined2 *)0xb94b;
        FUN_1000_3dd2();
      }
      puVar2 = (undefined2 *)0x1000;
      for (pppiVar4 = (int ***)0x0; pppiVar4 < ((int ****)param_1)[4];
          pppiVar4 = (int ***)((int)pppiVar4 + 1)) {
        local_a = (int ****)((int ****)param_1)[2][(int)pppiVar4 * 2];
        pppiVar3 = (int ***)(((int ****)param_1)[2] + (int)pppiVar4 * 2)[1];
        while ((local_a != (int ****)0x0 || (pppiVar3 != (int ***)0x0))) {
          local_e = (int *****)(param_2 + 3);
          ppppiStack_12 = (int ****)0xb9c6;
          puStack_10 = puVar2;
          FUN_1010_75d0();
          _local_a = (int ****)CONCAT22(param_3,param_2);
          local_e = (int *****)(param_2 + 7);
          puStack_10 = (undefined2 *)&DAT_1038_1010;
          puVar2 = (undefined2 *)&DAT_1038_1010;
          ppppiStack_12 = (int ****)0xb9de;
          FUN_1010_75d0();
          local_a = (int ****)*_local_a;
          pppiVar3 = param_2[1];
        }
      }
    }
  }
  return;
}



// ==== 1018:bbc8  FUN_1018_bbc8 ====

undefined2 __stdcall16far FUN_1018_bbc8(undefined4 param_1)

{
  undefined2 uVar1;
  
  FUN_1028_6e40();
  FUN_1008_049a((int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 8) == 0) {
    FUN_1000_3dd2(0x170,0x7a26,0x1018);
  }
  if (((*(int *)((int)param_1 + 10) == 0) || (*(int *)((int)param_1 + 4) != 0)) ||
     (*(int *)((int)param_1 + 6) != 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_1000_3dd2(0x171,0x7a26,0x1018);
  }
  return uVar1;
}



// ==== 1018:bc42  FUN_1018_bc42 ====

void __cdecl16far FUN_1018_bc42(void)

{
  FUN_1018_add0();
  return;
}



// ==== 1018:bc54  FUN_1018_bc54 ====

void __cdecl16far FUN_1018_bc54(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1028_9bf0(param_1,param_2,0x119a,0x1038,8);
  return;
}



// ==== 1018:bc80  FUN_1018_bc80 ====

void __cdecl16far FUN_1018_bc80(undefined2 param_1,undefined2 param_2)

{
  FUN_1028_6e40();
  FUN_1008_2cb4(param_1,param_2);
  return;
}



// ==== 1018:bca0  FUN_1018_bca0 ====

int __stdcall16far FUN_1018_bca0(undefined2 param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  int iVar2;
  
  FUN_1028_6e40();
  iVar2 = 0;
  while (pcVar1 = param_3, *param_3 != '\0') {
    param_3 = (char *)CONCAT22(param_3._2_2_,(char *)param_3 + 1);
    iVar2 = iVar2 * 0x21 + (int)*pcVar1;
  }
  return iVar2;
}



// ==== 1018:bcec  FUN_1018_bcec ====

undefined4 __stdcall16far FUN_1018_bcec(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1018_b0f2(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1018:bd80  FUN_1018_bd80 ====

void __cdecl16far FUN_1018_bd80(void)

{
  FUN_1008_06f4(0x1196,0x20e,0x1038);
  return;
}



// ==== 1018:bd9c  FUN_1018_bd9c ====

undefined4 __stdcall16far FUN_1018_bd9c(void)

{
  FUN_1028_6e40();
  return 0x1038020e;
}



// ==== 1018:bdf0  FUN_1018_bdf0 ====

undefined2 * __stdcall16far FUN_1018_bdf0(undefined2 *param_1,int param_2)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xaca8;
  ((undefined2 *)param_1)[1] = 0x1028;
  if (param_2 < 1) {
    FUN_1000_3dd2(0x29,0x7a40,0x1018);
  }
  ((undefined2 *)param_1)[2] = 0;
  ((undefined2 *)param_1)[3] = 0;
  ((undefined2 *)param_1)[4] = 0x11;
  ((undefined2 *)param_1)[5] = 0;
  ((undefined2 *)param_1)[6] = 0;
  ((undefined2 *)param_1)[7] = 0;
  ((undefined2 *)param_1)[8] = 0;
  ((undefined2 *)param_1)[9] = 0;
  ((undefined2 *)param_1)[10] = param_2;
  return param_1;
}



// ==== 1018:be8a  FUN_1018_be8a ====

void __stdcall16far FUN_1018_be8a(undefined4 param_1,int param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x3f,0x7a40,0x1018,(int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 10) != 0) {
    FUN_1000_3dd2(0x40,0x7a40,0x1018);
  }
  if (param_2 == 0) {
    FUN_1000_3dd2(0x41,0x7a40,0x1018);
  }
  uVar2 = *(undefined2 *)((int)param_1 + 6);
  FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),uVar2);
  *(undefined2 *)((int)param_1 + 4) = 0;
  *(undefined2 *)((int)param_1 + 6) = 0;
  uVar1 = FUN_1008_08c4(param_2 << 2,0x7a40,0x1018,0x47);
  *(undefined2 *)((int)param_1 + 4) = uVar1;
  *(undefined2 *)((int)param_1 + 6) = uVar2;
  FUN_1028_9c4e(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6),0,param_2 << 2);
  *(int *)((int)param_1 + 8) = param_2;
  return;
}



// ==== 1018:bf6a  FUN_1018_bf6a ====

void __stdcall16far FUN_1018_bf6a(undefined4 param_1)

{
  FUN_1028_6e40();
  FUN_1008_0388(0x4e,0x7a40,0x1018,(int)param_1,param_1._2_2_);
  FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6));
  *(undefined2 *)((int)param_1 + 4) = 0;
  *(undefined2 *)((int)param_1 + 6) = 0;
  *(undefined2 *)((int)param_1 + 10) = 0;
  *(undefined2 *)((int)param_1 + 0xc) = 0;
  *(undefined2 *)((int)param_1 + 0xe) = 0;
  FUN_1010_6ac2(*(undefined2 *)((int)param_1 + 0x10),*(undefined2 *)((int)param_1 + 0x12));
  *(undefined2 *)((int)param_1 + 0x10) = 0;
  *(undefined2 *)((int)param_1 + 0x12) = 0;
  return;
}



// ==== 1018:bffa  FUN_1018_bffa ====

void __stdcall16far FUN_1018_bffa(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xaca8;
  puVar1[1] = 0x1028;
  FUN_1018_bf6a(puVar1,uVar2);
  if (puVar1[5] != 0) {
    FUN_1000_3dd2(0x5f,0x7a40,0x1018);
  }
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1018:c054  FUN_1018_c054 ====

undefined4 __stdcall16far FUN_1018_c054(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined4 uVar6;
  undefined2 *puVar7;
  int iVar8;
  
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if ((*(int *)(iVar2 + 0xc) == 0) && (*(int *)(iVar2 + 0xe) == 0)) {
    uVar6 = FUN_1010_6a2a(0xc,*(undefined2 *)(iVar2 + 0x14),iVar2 + 0x10,uVar4);
    uVar6 = FUN_1010_69c2(uVar6);
    puVar7 = (undefined2 *)
             CONCAT22((int)((ulong)uVar6 >> 0x10),
                      (undefined2 *)((int)uVar6 + (*(int *)(iVar2 + 0x14) + -1) * 0xc));
    iVar8 = *(int *)(iVar2 + 0x14);
    while (iVar8 = iVar8 + -1, -1 < iVar8) {
      uVar1 = *(undefined2 *)(iVar2 + 0xe);
      uVar5 = (undefined2)((ulong)puVar7 >> 0x10);
      puVar3 = (undefined2 *)puVar7;
      *puVar7 = *(undefined2 *)(iVar2 + 0xc);
      puVar3[1] = uVar1;
      *(undefined2 *)(iVar2 + 0xc) = puVar3;
      *(undefined2 *)(iVar2 + 0xe) = uVar5;
      puVar7 = (undefined2 *)CONCAT22(uVar5,puVar3 + -6);
    }
  }
  if ((*(int *)(iVar2 + 0xc) == 0) && (*(int *)(iVar2 + 0xe) == 0)) {
    FUN_1000_3dd2();
  }
  uVar1 = *(undefined2 *)(iVar2 + 0xe);
  puVar7 = (undefined2 *)*(undefined4 *)(iVar2 + 0xc);
  uVar5 = ((undefined2 *)puVar7)[1];
  *(undefined2 *)(iVar2 + 0xc) = *puVar7;
  *(undefined2 *)(iVar2 + 0xe) = uVar5;
  *(int *)(iVar2 + 10) = *(int *)(iVar2 + 10) + 1;
  if (*(int *)(iVar2 + 10) < 1) {
    FUN_1000_3dd2();
  }
  FUN_1028_9c4e(8,uVar1,0);
  uVar4 = 4;
  FUN_1028_9c4e(0xc,uVar1,0);
  return CONCAT22(uVar1,uVar4);
}



// ==== 1018:c1ce  FUN_1018_c1ce ====

undefined2 __stdcall16far FUN_1018_c1ce(undefined4 param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  uVar1 = *(undefined2 *)(iVar2 + 0xe);
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = *(undefined2 *)(iVar2 + 0xc);
  ((undefined2 *)param_2)[1] = uVar1;
  *(undefined2 *)(iVar2 + 0xc) = (undefined2 *)param_2;
  *(undefined2 *)(iVar2 + 0xe) = uVar4;
  *(int *)(iVar2 + 10) = *(int *)(iVar2 + 10) + -1;
  if (*(int *)(iVar2 + 10) < 0) {
    uVar1 = FUN_1000_3dd2(0x8a,0x7a40,0x1018);
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1018:c234  FUN_1018_c234 ====

undefined2 * __stdcall16far FUN_1018_c234(undefined4 param_1,uint *param_2,int param_3)

{
  uint uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 *puVar4;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_ca60((int)param_1,param_1._2_2_,param_3);
  *param_2 = uVar1 % *(uint *)((int)param_1 + 8);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    puVar3 = (undefined2 *)0x0;
    iVar2 = 0;
  }
  else {
    puVar3 = (undefined2 *)(*(int *)((int)param_1 + 4) + *param_2 * 4);
    puVar4 = (undefined2 *)CONCAT22(puVar3[1],(undefined2 *)*puVar3);
    while( true ) {
      puVar3 = (undefined2 *)puVar4;
      iVar2 = (int)((ulong)puVar4 >> 0x10);
      if ((puVar3 == (undefined2 *)0x0) && (iVar2 == 0)) break;
      if (puVar3[3] == param_3) goto LAB_1018_c2ed;
      puVar4 = (undefined2 *)CONCAT22(puVar3[1],(undefined2 *)*puVar4);
    }
    puVar3 = (undefined2 *)0x0;
    iVar2 = 0;
  }
LAB_1018_c2ed:
  return (undefined2 *)CONCAT22(iVar2,puVar3);
}



// ==== 1018:c36a  FUN_1018_c36a ====

undefined2 * __stdcall16far FUN_1018_c36a(undefined4 param_1,undefined2 param_2)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  undefined2 *puVar4;
  undefined2 *local_8;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xb1,0x7a40,0x1018);
  _local_8 = (undefined2 *)FUN_1018_c234((int)param_1,param_1._2_2_,(int)register0x00000010 + -10);
  if (_local_8 == (undefined2 *)0x0) {
    if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
      FUN_1018_be8a((int)param_1);
    }
    _local_8 = (undefined2 *)FUN_1018_c054();
    uVar3 = (undefined2)((ulong)_local_8 >> 0x10);
    puVar2 = (undefined2 *)_local_8;
    puVar2[2] = (int)param_1;
    puVar2[3] = param_2;
    puVar4 = (undefined2 *)(*(int *)((int)param_1 + 4) + (int)param_1 * 4);
    uVar1 = puVar4[1];
    *_local_8 = *puVar4;
    puVar2[1] = uVar1;
    uVar1 = *(undefined2 *)((int)param_1 + 6);
    puVar4 = (undefined2 *)(*(int *)((int)param_1 + 4) + (int)param_1 * 4);
    *puVar4 = puVar2;
    puVar4[1] = uVar3;
  }
  return local_8 + 4;
}



// ==== 1018:c464  FUN_1018_c464 ====

undefined2 __stdcall16far FUN_1018_c464(undefined4 param_1,int param_2)

{
  undefined2 *puVar1;
  uint uVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 *puVar5;
  int iVar6;
  undefined2 *puVar7;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xcb,0x7a40,0x1018,(int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    uVar4 = 0;
  }
  else {
    uVar2 = FUN_1018_ca60((int)param_1,param_1._2_2_,param_2);
    puVar3 = (undefined2 *)(*(int *)((int)param_1 + 4) + (uVar2 % *(uint *)((int)param_1 + 8)) * 4);
    puVar7 = (undefined2 *)CONCAT22(*(undefined2 *)((int)param_1 + 6),puVar3);
    puVar1 = (undefined2 *)CONCAT22(puVar3[1],(undefined2 *)*puVar7);
    while( true ) {
      puVar5 = puVar1;
      puVar3 = (undefined2 *)puVar5;
      iVar6 = (int)((ulong)puVar5 >> 0x10);
      if ((puVar3 == (undefined2 *)0x0) && (iVar6 == 0)) {
        return 0;
      }
      if (puVar3[3] == param_2) break;
      puVar1 = (undefined2 *)CONCAT22(puVar3[1],(undefined2 *)*puVar5);
      puVar7 = puVar5;
    }
    uVar4 = puVar3[1];
    *puVar7 = *puVar5;
    ((undefined2 *)puVar7)[1] = uVar4;
    FUN_1018_c1ce((int)param_1,param_1._2_2_,puVar3,iVar6);
    uVar4 = 1;
  }
  return uVar4;
}



// ==== 1018:c55a  FUN_1018_c55a ====

void __stdcall16far FUN_1018_c55a(undefined4 param_1,int *param_2,int *param_3,int *param_4)

{
  int iVar1;
  int *piVar2;
  int *piVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  uint uVar6;
  int *piVar7;
  int iVar8;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xe9,0x7a40,0x1018,(int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    FUN_1000_3dd2(0xea,0x7a40,0x1018);
  }
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  iVar1 = *param_4;
  iVar8 = ((int *)param_4)[1];
  if ((iVar1 == 0) && (iVar8 == 0)) {
    iVar1 = 0xed;
    iVar8 = 0x7a40;
    FUN_1000_3dd2(0xed,0x7a40,0x1018);
  }
  if ((iVar1 == -1) && (iVar8 == -1)) {
    for (uVar6 = 0; uVar6 < *(uint *)((int)param_1 + 8); uVar6 = uVar6 + 1) {
      piVar2 = (int *)(*(int *)((int)param_1 + 4) + uVar6 * 4);
      iVar1 = *piVar2;
      iVar8 = piVar2[1];
      if ((iVar1 != 0) || (iVar8 != 0)) break;
    }
    if ((iVar1 == 0) && (iVar8 == 0)) {
      iVar1 = 0xf5;
      iVar8 = 0x7a40;
      FUN_1000_3dd2(0xf5,0x7a40,0x1018);
    }
  }
  piVar7 = (int *)CONCAT22(iVar1,(int *)0xc);
  iVar1 = FUN_1010_7506(1,0xc,iVar1,iVar8);
  if (iVar1 == 0) {
    piVar7 = (int *)&DAT_7a40_00f9;
    FUN_1000_3dd2(0xf9,0x7a40,0x1018);
  }
  uVar5 = (undefined2)((ulong)piVar7 >> 0x10);
  piVar2 = (int *)piVar7;
  iVar1 = *piVar7;
  iVar8 = piVar2[1];
  if ((iVar1 == 0) && (iVar8 == 0)) {
    uVar6 = piVar2[2];
    while (uVar6 = uVar6 + 1, uVar6 < *(uint *)((int)param_1 + 8)) {
      piVar3 = (int *)(*(int *)((int)param_1 + 4) + uVar6 * 4);
      iVar1 = *piVar3;
      iVar8 = piVar3[1];
      if ((iVar1 != 0) || (iVar8 != 0)) break;
    }
  }
  *param_4 = iVar1;
  ((int *)param_4)[1] = iVar8;
  *param_3 = piVar2[3];
  iVar1 = piVar2[5];
  *param_2 = piVar2[4];
  ((int *)param_2)[1] = iVar1;
  return;
}



// ==== 1018:c74a  FUN_1018_c74a ====

void __stdcall16far FUN_1018_c74a(undefined4 param_1,int *param_2,undefined2 param_3)

{
  int iVar1;
  int *piVar2;
  int unaff_DI;
  int *local_a;
  uint uVar3;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x111,0x7a40);
  FUN_1000_3f1c((int)param_1);
  iVar1 = FUN_1000_50e6();
  if (iVar1 == 0) {
    FUN_1000_53fa(param_2);
    while (unaff_DI != 0) {
      FUN_1000_53fa(param_2);
      FUN_1000_56e2((int)register0x00000010 + -0xc);
      FUN_1000_76d8((int)param_1,param_1._2_2_);
      unaff_DI = unaff_DI + -1;
    }
  }
  else {
    FUN_1000_5192();
    if (*(int *)((int)param_1 + 10) != 0) {
      if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
        FUN_1000_3dd2();
      }
      for (uVar3 = 0; uVar3 < *(uint *)((int)param_1 + 8); uVar3 = uVar3 + 1) {
        piVar2 = (int *)(*(int *)((int)param_1 + 4) + uVar3 * 4);
        local_a = (int *)*piVar2;
        iVar1 = piVar2[1];
        while ((local_a != (int *)0x0 || (iVar1 != 0))) {
          FUN_1000_5192();
          _local_a = (int *)CONCAT22(param_3,param_2);
          FUN_1000_56b4(param_2[4]);
          local_a = (int *)*_local_a;
          iVar1 = param_2[1];
        }
      }
    }
  }
  return;
}



// ==== 1018:c8d6  FUN_1018_c8d6 ====

void __stdcall16far FUN_1018_c8d6(undefined4 param_1,undefined2 *param_2,undefined2 *param_3)

{
  int iVar1;
  undefined2 extraout_DX;
  undefined2 extraout_DX_00;
  undefined2 unaff_SS;
  undefined2 *puVar2;
  undefined2 *local_e;
  undefined2 *puVar3;
  undefined2 local_a;
  
  FUN_1028_6e40();
  local_a = (undefined2 **)(undefined2)param_1;
  local_e = (undefined2 *)0x7a40;
  FUN_1008_0388(0x13d);
  local_a = (undefined2 **)0x1000;
  local_e = param_3;
  FUN_1000_388c(param_2);
  local_e = (undefined2 *)0x1000;
  local_a = (undefined2 **)extraout_DX;
  FUN_1000_3b24();
  local_a = (undefined2 **)0xe4c;
  local_e = param_2;
  FUN_1000_388c();
  local_a = (undefined2 **)param_2;
  local_e = (undefined2 *)0xc932;
  iVar1 = FUN_1000_574e();
  if (0 < iVar1) {
    local_a = (undefined2 **)(undefined2)param_1;
    local_e = (undefined2 *)0xc945;
    FUN_1000_770e();
    local_a = (undefined2 **)0xe56;
    local_e = param_2;
    FUN_1000_388c();
    puVar3 = param_3;
    while ((local_e != (undefined2 *)0x0 || (puVar3 != (undefined2 *)0x0))) {
      local_a = &local_e;
      local_e = &local_a;
      FUN_1018_c55a((undefined2)param_1,param_1._2_2_,(int)register0x00000010 + -8,unaff_SS);
      local_a = (undefined2 **)0x1000;
      local_e = param_3;
      FUN_1000_388c(param_2);
      local_e = (undefined2 *)0x1000;
      local_a = (undefined2 **)extraout_DX_00;
      FUN_1000_3a04();
      local_e = (undefined2 *)0xe5c;
      puVar2 = (undefined2 *)FUN_1000_388c(param_2,param_3);
      local_e = (undefined2 *)puVar2;
      FUN_1000_3b6a();
      puVar3 = (undefined2 *)((ulong)puVar2 >> 0x10);
    }
  }
  return;
}



// ==== 1018:ca4e  FUN_1018_ca4e ====

void __cdecl16far FUN_1018_ca4e(void)

{
  FUN_1018_bd80();
  return;
}



// ==== 1018:ca60  FUN_1018_ca60 ====

uint __stdcall16far FUN_1018_ca60(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  return param_3 >> 4;
}



// ==== 1018:ca88  FUN_1018_ca88 ====

undefined4 __stdcall16far FUN_1018_ca88(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1018_bffa(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1018:cacc  FUN_1018_cacc ====

void __cdecl16far FUN_1018_cacc(void)

{
  FUN_1008_06f4(0x1198,0x222,0x1038);
  return;
}



// ==== 1018:cae8  FUN_1018_cae8 ====

undefined4 __stdcall16far FUN_1018_cae8(void)

{
  FUN_1028_6e40();
  return 0x10380222;
}



// ==== 1018:cb04  FUN_1018_cb04 ====

undefined2 * __stdcall16far FUN_1018_cb04(undefined2 *param_1,int param_2)

{
  FUN_1028_6e40();
  FUN_1000_3ece((undefined2 *)param_1,param_1._2_2_);
  *param_1 = 0xacbc;
  ((undefined2 *)param_1)[1] = 0x1028;
  if (param_2 < 1) {
    FUN_1000_3dd2(0x29,0x7a5a,0x1018);
  }
  ((undefined2 *)param_1)[2] = 0;
  ((undefined2 *)param_1)[3] = 0;
  ((undefined2 *)param_1)[4] = 0x11;
  ((undefined2 *)param_1)[5] = 0;
  ((undefined2 *)param_1)[6] = 0;
  ((undefined2 *)param_1)[7] = 0;
  ((undefined2 *)param_1)[8] = 0;
  ((undefined2 *)param_1)[9] = 0;
  ((undefined2 *)param_1)[10] = param_2;
  return param_1;
}



// ==== 1018:cb9e  FUN_1018_cb9e ====

void __stdcall16far FUN_1018_cb9e(undefined4 param_1,int param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  FUN_1008_0388(0x3f,0x7a5a,0x1018,(int)param_1,param_1._2_2_);
  if (*(int *)((int)param_1 + 10) != 0) {
    FUN_1000_3dd2(0x40,0x7a5a,0x1018);
  }
  if (param_2 == 0) {
    FUN_1000_3dd2(0x41,0x7a5a,0x1018);
  }
  uVar2 = *(undefined2 *)((int)param_1 + 6);
  FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),uVar2);
  *(undefined2 *)((int)param_1 + 4) = 0;
  *(undefined2 *)((int)param_1 + 6) = 0;
  uVar1 = FUN_1008_08c4(param_2 << 2,0x7a5a,0x1018,0x47);
  *(undefined2 *)((int)param_1 + 4) = uVar1;
  *(undefined2 *)((int)param_1 + 6) = uVar2;
  FUN_1028_9c4e(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6),0,param_2 << 2);
  *(int *)((int)param_1 + 8) = param_2;
  return;
}



// ==== 1018:cc7e  FUN_1018_cc7e ====

void __stdcall16far FUN_1018_cc7e(undefined4 param_1)

{
  FUN_1028_6e40();
  FUN_1008_0388(0x4e,0x7a5a,0x1018,(int)param_1,param_1._2_2_);
  FUN_1008_094c(*(undefined2 *)((int)param_1 + 4),*(undefined2 *)((int)param_1 + 6));
  *(undefined2 *)((int)param_1 + 4) = 0;
  *(undefined2 *)((int)param_1 + 6) = 0;
  *(undefined2 *)((int)param_1 + 10) = 0;
  *(undefined2 *)((int)param_1 + 0xc) = 0;
  *(undefined2 *)((int)param_1 + 0xe) = 0;
  FUN_1010_6ac2(*(undefined2 *)((int)param_1 + 0x10),*(undefined2 *)((int)param_1 + 0x12));
  *(undefined2 *)((int)param_1 + 0x10) = 0;
  *(undefined2 *)((int)param_1 + 0x12) = 0;
  return;
}



// ==== 1018:cd0e  FUN_1018_cd0e ====

void __stdcall16far FUN_1018_cd0e(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  FUN_1028_6e40();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xacbc;
  puVar1[1] = 0x1028;
  FUN_1018_cc7e(puVar1,uVar2);
  if (puVar1[5] != 0) {
    FUN_1000_3dd2(0x5f,0x7a5a,0x1018);
  }
  FUN_1000_3ef8(puVar1,uVar2);
  return;
}



// ==== 1018:cd68  FUN_1018_cd68 ====

undefined4 __stdcall16far FUN_1018_cd68(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined4 uVar6;
  undefined2 *puVar7;
  int iVar8;
  
  FUN_1028_6e40();
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if ((*(int *)(iVar2 + 0xc) == 0) && (*(int *)(iVar2 + 0xe) == 0)) {
    uVar6 = FUN_1010_6a2a(0xc,*(undefined2 *)(iVar2 + 0x14),iVar2 + 0x10,uVar4);
    uVar6 = FUN_1010_69c2(uVar6);
    puVar7 = (undefined2 *)
             CONCAT22((int)((ulong)uVar6 >> 0x10),
                      (undefined2 *)((int)uVar6 + (*(int *)(iVar2 + 0x14) + -1) * 0xc));
    iVar8 = *(int *)(iVar2 + 0x14);
    while (iVar8 = iVar8 + -1, -1 < iVar8) {
      uVar1 = *(undefined2 *)(iVar2 + 0xe);
      uVar5 = (undefined2)((ulong)puVar7 >> 0x10);
      puVar3 = (undefined2 *)puVar7;
      *puVar7 = *(undefined2 *)(iVar2 + 0xc);
      puVar3[1] = uVar1;
      *(undefined2 *)(iVar2 + 0xc) = puVar3;
      *(undefined2 *)(iVar2 + 0xe) = uVar5;
      puVar7 = (undefined2 *)CONCAT22(uVar5,puVar3 + -6);
    }
  }
  if ((*(int *)(iVar2 + 0xc) == 0) && (*(int *)(iVar2 + 0xe) == 0)) {
    FUN_1000_3dd2();
  }
  uVar1 = *(undefined2 *)(iVar2 + 0xe);
  puVar7 = (undefined2 *)*(undefined4 *)(iVar2 + 0xc);
  uVar5 = ((undefined2 *)puVar7)[1];
  *(undefined2 *)(iVar2 + 0xc) = *puVar7;
  *(undefined2 *)(iVar2 + 0xe) = uVar5;
  *(int *)(iVar2 + 10) = *(int *)(iVar2 + 10) + 1;
  if (*(int *)(iVar2 + 10) < 1) {
    FUN_1000_3dd2();
  }
  FUN_1028_9c4e(8,uVar1,0);
  uVar4 = 4;
  FUN_1028_9c4e(0xc,uVar1,0);
  return CONCAT22(uVar1,uVar4);
}



// ==== 1018:cee2  FUN_1018_cee2 ====

undefined2 __stdcall16far FUN_1018_cee2(undefined4 param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1028_6e40();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  uVar1 = *(undefined2 *)(iVar2 + 0xe);
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = *(undefined2 *)(iVar2 + 0xc);
  ((undefined2 *)param_2)[1] = uVar1;
  *(undefined2 *)(iVar2 + 0xc) = (undefined2 *)param_2;
  *(undefined2 *)(iVar2 + 0xe) = uVar4;
  *(int *)(iVar2 + 10) = *(int *)(iVar2 + 10) + -1;
  if (*(int *)(iVar2 + 10) < 0) {
    uVar1 = FUN_1000_3dd2(0x8a,0x7a5a,0x1018);
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}



// ==== 1018:cf48  FUN_1018_cf48 ====

undefined2 * __stdcall16far FUN_1018_cf48(undefined4 param_1,uint *param_2,int param_3)

{
  uint uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 *puVar4;
  
  FUN_1028_6e40();
  uVar1 = FUN_1018_d5e8((int)param_1,param_1._2_2_,param_3);
  *param_2 = uVar1 % *(uint *)((int)param_1 + 8);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    puVar3 = (undefined2 *)0x0;
    iVar2 = 0;
  }
  else {
    puVar3 = (undefined2 *)(*(int *)((int)param_1 + 4) + *param_2 * 4);
    puVar4 = (undefined2 *)CONCAT22(puVar3[1],(undefined2 *)*puVar3);
    while( true ) {
      puVar3 = (undefined2 *)puVar4;
      iVar2 = (int)((ulong)puVar4 >> 0x10);
      if ((puVar3 == (undefined2 *)0x0) && (iVar2 == 0)) break;
      if (puVar3[3] == param_3) goto LAB_1018_d001;
      puVar4 = (undefined2 *)CONCAT22(puVar3[1],(undefined2 *)*puVar4);
    }
    puVar3 = (undefined2 *)0x0;
    iVar2 = 0;
  }
LAB_1018_d001:
  return (undefined2 *)CONCAT22(iVar2,puVar3);
}



// ==== 1018:d008  FUN_1018_d008 ====

bool __stdcall16far FUN_1018_d008(undefined2 param_1,undefined2 param_2,undefined2 *param_3)

{
  undefined2 uVar1;
  undefined2 uVar2;
  long lVar3;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xa4,0x7a5a,0x1018);
  lVar3 = FUN_1018_cf48(param_1,param_2,(int)register0x00000010 + -10);
  uVar2 = (undefined2)((ulong)lVar3 >> 0x10);
  if (lVar3 != 0) {
    uVar1 = *(undefined2 *)((int)lVar3 + 10);
    *param_3 = *(undefined2 *)((int)lVar3 + 8);
    ((undefined2 *)param_3)[1] = uVar1;
  }
  return lVar3 != 0;
}



// ==== 1018:d07e  FUN_1018_d07e ====

undefined2 * __stdcall16far FUN_1018_d07e(undefined4 param_1,undefined2 param_2)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  undefined2 *puVar4;
  undefined2 *local_8;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xb1,0x7a5a,0x1018);
  _local_8 = (undefined2 *)FUN_1018_cf48((int)param_1,param_1._2_2_,(int)register0x00000010 + -10);
  if (_local_8 == (undefined2 *)0x0) {
    if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
      FUN_1018_cb9e((int)param_1);
    }
    _local_8 = (undefined2 *)FUN_1018_cd68();
    uVar3 = (undefined2)((ulong)_local_8 >> 0x10);
    puVar2 = (undefined2 *)_local_8;
    puVar2[2] = (int)param_1;
    puVar2[3] = param_2;
    puVar4 = (undefined2 *)(*(int *)((int)param_1 + 4) + (int)param_1 * 4);
    uVar1 = puVar4[1];
    *_local_8 = *puVar4;
    puVar2[1] = uVar1;
    uVar1 = *(undefined2 *)((int)param_1 + 6);
    puVar4 = (undefined2 *)(*(int *)((int)param_1 + 4) + (int)param_1 * 4);
    *puVar4 = puVar2;
    puVar4[1] = uVar3;
  }
  return local_8 + 4;
}



// ==== 1018:d178  FUN_1018_d178 ====

undefined2 __stdcall16far FUN_1018_d178(undefined4 param_1,int param_2)

{
  undefined2 *puVar1;
  uint uVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 *puVar5;
  int iVar6;
  undefined2 *puVar7;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xcb,0x7a5a,0x1018,(int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    uVar4 = 0;
  }
  else {
    uVar2 = FUN_1018_d5e8((int)param_1,param_1._2_2_,param_2);
    puVar3 = (undefined2 *)(*(int *)((int)param_1 + 4) + (uVar2 % *(uint *)((int)param_1 + 8)) * 4);
    puVar7 = (undefined2 *)CONCAT22(*(undefined2 *)((int)param_1 + 6),puVar3);
    puVar1 = (undefined2 *)CONCAT22(puVar3[1],(undefined2 *)*puVar7);
    while( true ) {
      puVar5 = puVar1;
      puVar3 = (undefined2 *)puVar5;
      iVar6 = (int)((ulong)puVar5 >> 0x10);
      if ((puVar3 == (undefined2 *)0x0) && (iVar6 == 0)) {
        return 0;
      }
      if (puVar3[3] == param_2) break;
      puVar1 = (undefined2 *)CONCAT22(puVar3[1],(undefined2 *)*puVar5);
      puVar7 = puVar5;
    }
    uVar4 = puVar3[1];
    *puVar7 = *puVar5;
    ((undefined2 *)puVar7)[1] = uVar4;
    FUN_1018_cee2((int)param_1,param_1._2_2_,puVar3,iVar6);
    uVar4 = 1;
  }
  return uVar4;
}



// ==== 1018:d26e  FUN_1018_d26e ====

void __stdcall16far FUN_1018_d26e(undefined4 param_1,int *param_2,int *param_3,int *param_4)

{
  int iVar1;
  int *piVar2;
  int *piVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  uint uVar6;
  int iVar7;
  int *piVar8;
  
  FUN_1028_6e40();
  FUN_1008_0388(0xe9,0x7a5a,0x1018,(int)param_1,param_1._2_2_);
  if ((*(int *)((int)param_1 + 4) == 0) && (*(int *)((int)param_1 + 6) == 0)) {
    FUN_1000_3dd2(0xea,0x7a5a,0x1018);
  }
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  iVar1 = *param_4;
  piVar2 = (int *)((int *)param_4)[1];
  if ((iVar1 == 0) && (piVar2 == (int *)0x0)) {
    iVar1 = 0x1018;
    FUN_1000_3dd2(0xed,0x7a5a,0x1018);
  }
  if ((iVar1 == -1) && (piVar2 == (int *)0xffff)) {
    iVar1 = -1;
    for (uVar6 = 0; uVar6 < *(uint *)((int)param_1 + 8); uVar6 = uVar6 + 1) {
      piVar2 = (int *)(*(int *)((int)param_1 + 4) + uVar6 * 4);
      iVar1 = *piVar2;
      piVar2 = (int *)piVar2[1];
      if ((iVar1 != 0) || (piVar2 != (int *)0x0)) break;
    }
    if ((iVar1 == 0) && (piVar2 == (int *)0x0)) {
      FUN_1000_3dd2(0xf5,0x7a5a,0x1018);
    }
  }
  piVar8 = (int *)CONCAT22(piVar2,piVar2);
  iVar1 = FUN_1010_7506(1,0xc,piVar2,piVar2);
  if (iVar1 == 0) {
    piVar8 = (int *)CONCAT22((int)((ulong)piVar8 >> 0x10),(int *)0x1018);
    FUN_1000_3dd2(0xf9,0x7a5a,0x1018);
  }
  uVar5 = (undefined2)((ulong)piVar8 >> 0x10);
  piVar2 = (int *)piVar8;
  iVar1 = *piVar8;
  iVar7 = piVar2[1];
  if ((iVar1 == 0) && (iVar7 == 0)) {
    uVar6 = piVar2[2];
    while (uVar6 = uVar6 + 1, uVar6 < *(uint *)((int)param_1 + 8)) {
      piVar3 = (int *)(*(int *)((int)param_1 + 4) + uVar6 * 4);
      iVar1 = *piVar3;
      iVar7 = piVar3[1];
      if ((iVar1 != 0) || (iVar7 != 0)) break;
    }
  }
  *param_4 = iVar1;
  ((int *)param_4)[1] = iVar7;
  *param_3 = piVar2[3];
  iVar1 = piVar2[5];
  *param_2 = piVar2[4];
  ((int *)param_2)[1] = iVar1;
  return;
}



// ==== 1018:d45e  FUN_1018_d45e ====

void __stdcall16far FUN_1018_d45e(undefined4 param_1,int param_2,int param_3)

{
  int iVar1;
  undefined2 extraout_DX;
  undefined2 extraout_DX_00;
  undefined2 unaff_SS;
  undefined4 uVar2;
  int local_e;
  undefined2 local_a;
  
  FUN_1028_6e40();
  local_a = (int *)(undefined2)param_1;
  local_e = 0x7a5a;
  FUN_1008_0388(0x116);
  local_a = (int *)0x1000;
  local_e = param_3;
  FUN_1000_388c(param_2);
  local_e = 0x1000;
  local_a = (int *)extraout_DX;
  FUN_1000_3b24();
  local_a = (int *)0xe78;
  local_e = param_2;
  FUN_1000_388c();
  local_a = (int *)param_2;
  local_e = -0x2b46;
  iVar1 = FUN_1000_574e();
  if (0 < iVar1) {
    local_a = (int *)(undefined2)param_1;
    local_e = -0x2b33;
    FUN_1000_74a0();
    local_a = (int *)0xe82;
    local_e = param_2;
    FUN_1000_388c();
    iVar1 = param_3;
    while ((local_e != 0 || (iVar1 != 0))) {
      local_a = &local_e;
      local_e = (int)register0x00000010 + -6;
      FUN_1018_d26e((undefined2)param_1,param_1._2_2_,&local_a,unaff_SS);
      local_a = (int *)0x1000;
      local_e = param_3;
      FUN_1000_388c(param_2);
      local_e = 0x1000;
      local_a = (int *)extraout_DX_00;
      FUN_1000_3a04();
      local_e = 0xe88;
      uVar2 = FUN_1000_388c(param_2,param_3);
      local_e = (int)uVar2;
      FUN_1000_3c0e();
      iVar1 = (int)((ulong)uVar2 >> 0x10);
    }
  }
  return;
}



// ==== 1018:d5d6  FUN_1018_d5d6 ====

void __cdecl16far FUN_1018_d5d6(void)

{
  FUN_1018_cacc();
  return;
}



// ==== 1018:d5e8  FUN_1018_d5e8 ====

uint __stdcall16far FUN_1018_d5e8(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  return param_3 >> 4;
}



// ==== 1018:d610  FUN_1018_d610 ====

undefined4 __stdcall16far FUN_1018_d610(undefined2 param_1,undefined2 param_2,uint param_3)

{
  FUN_1028_6e40();
  FUN_1018_cd0e(param_1,param_2);
  if ((param_3 & 1) != 0) {
    FUN_1008_0aa6(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}


