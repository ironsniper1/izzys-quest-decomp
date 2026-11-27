// Decompiled by Ghidra from IZZY.EXE, block Code3

// ==== 1010:0000  LoadGridCmnd ====

/* [take] original name; C1 = Grid (view extents + scale) */

uint __stdcall16far LoadGridCmnd(TakePlayer *this,undefined2 param_2)

{
  void **ppvVar1;
  int *piVar2;
  int iVar3;
  short *psVar4;
  byte *pbVar5;
  undefined1 *puVar6;
  bool bVar7;
  uint uVar8;
  ulong uVar9;
  int iVar10;
  uint uVar11;
  undefined2 unaff_SI;
  short *psVar12;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined4 uVar13;
  undefined2 uVar14;
  uint local_c;
  uint local_8 [2];
  byte local_4;
  byte local_3;
  
                    /* Segment:    3
                       Offset:     0001aa00
                       Length:     edc8
                       Min Alloc:  edc8
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  local_8[1] = 0;
  psVar12 = &((TakePlayer *)this)->arg1;
  for (iVar10 = 6; iVar10 != 0; iVar10 = iVar10 + -1) {
    psVar4 = psVar12;
    psVar12 = psVar12 + 2;
    psVar4[0] = 0;
    psVar4[1] = 0;
  }
                    /* WARNING: Load size is inaccurate */
  pbVar5 = ((TakePlayer *)this)->readPtr;
  uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar10 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar10 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  local_3 = *pbVar5;
  uVar9 = (ulong)CONCAT11((char)((uint)pbVar5 >> 8),local_3);
  if (local_3 != 0xfe) {
    iVar10 = 0;
    do {
      uVar8 = (uint)uVar9;
      if (local_3 == 0xff) {
LAB_1010_007a:
        bVar7 = true;
      }
      else {
        unaff_CS = 0x1000;
        uVar13 = __aFahdiff((void *)((TakePlayer *)this)->readPtr,
                            (int)((ulong)((TakePlayer *)this)->readPtr >> 0x10),
                            *(undefined4 *)&((TakePlayer *)this)->f_002a);
        uVar11 = (uint)((ulong)uVar13 >> 0x10);
        uVar8 = (uint)uVar13;
        if (((uint)((TakePlayer *)this)->f_0034 < uVar11) ||
           (((uint)((TakePlayer *)this)->f_0034 <= uVar11 &&
            ((uint)((TakePlayer *)this)->f_0032 <= uVar8)))) goto LAB_1010_007a;
        bVar7 = false;
      }
      if (bVar7) {
        if (DAT_1030_0274 == 0) goto LAB_1010_02ba;
        uVar14 = 0x2b20;
        goto LAB_1010_02af;
      }
      if ((((local_3 < 0x81) || (0x89 < local_3)) && (local_3 != 0x8a)) &&
         ((local_3 != 0x8b && (local_3 != 0x8d)))) {
        if ((local_3 == 0x91) || (local_3 == 0x92)) {
          local_4 = 4;
        }
        else if (local_3 == 0x9a) {
          local_4 = 5;
        }
        else {
          if (local_3 == 0x9c) goto LAB_1010_008f;
          if (local_3 == 0x90) {
            local_4 = 7;
          }
          else {
            local_4 = local_3 == 0xfe;
          }
        }
      }
      else {
LAB_1010_008f:
        local_4 = 3;
      }
      uVar8 = local_4 - 3;
      if (uVar8 != 0) goto LAB_1010_02a0;
      if ((0x80 < local_3) && (local_3 < 0x8a)) {
        local_c = local_3 - 0x80;
      }
      if (local_3 == 0x8a) {
                    /* WARNING: Load size is inaccurate */
        pbVar5 = ((TakePlayer *)this)->readPtr;
        uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar3 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar3 == -1) {
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        local_c = (uint)*pbVar5;
      }
      if (local_3 == 0x8b) {
                    /* WARNING: Load size is inaccurate */
        pbVar5 = ((TakePlayer *)this)->readPtr;
        uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar3 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar3 == -1) {
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        local_4 = *pbVar5;
                    /* WARNING: Load size is inaccurate */
        puVar6 = ((TakePlayer *)this)->readPtr;
        uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar3 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar3 == -1) {
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        local_c = CONCAT11(*puVar6,local_4);
      }
      if (local_3 == 0x8d) {
        unaff_CS = 0x1008;
        local_c = take_ReadByteArgs(this,unaff_SI);
      }
      if (local_3 == 0x9c) {
        unaff_CS = 0x1008;
        take_ParseVepExpr(this,(int *)CONCAT22(unaff_SS,local_8));
        local_c = local_8[0];
      }
      if (iVar10 == 0) {
        ((TakePlayer *)this)->arg1 = local_c;
      }
      if (iVar10 == 1) {
        *(uint *)&((TakePlayer *)this)->arg2 = local_c;
      }
      if (iVar10 == 2) {
        *(uint *)((int)&((TakePlayer *)this)->arg2 + 2) = local_c;
      }
      if (iVar10 == 3) {
        ((TakePlayer *)this)->f_0044 = local_c;
      }
      if (iVar10 == 4) {
        *(uint *)((TakePlayer *)this)->argString = local_c;
      }
      if (iVar10 == 5) {
        *(uint *)(((TakePlayer *)this)->argString + 2) = local_c;
      }
      if (iVar10 == 6) {
        *(uint *)(((TakePlayer *)this)->argString + 4) = local_c;
      }
      if (iVar10 == 7) {
        *(uint *)(((TakePlayer *)this)->argString + 6) = local_c;
      }
      if (iVar10 == 8) {
        ((TakePlayer *)this)->f_004e = local_c;
      }
      iVar10 = iVar10 + 1;
                    /* WARNING: Load size is inaccurate */
      pbVar5 = ((TakePlayer *)this)->readPtr;
      uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
      ppvVar1 = &((TakePlayer *)this)->readPtr;
      iVar3 = *(int *)ppvVar1;
      *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
      if (iVar3 == -1) {
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + 0x6c;
      }
      local_4 = *pbVar5;
      uVar9 = (ulong)CONCAT11((char)((uint)pbVar5 >> 8),local_4);
      local_3 = local_4;
    } while (local_4 != 0xfe);
  }
  uVar8 = (uint)uVar9;
  if (local_3 == 0xfe) {
    return (uint)CONCAT31((int3)(uVar9 >> 8),1);
  }
LAB_1010_02a0:
  if (DAT_1030_0274 != 0) {
    uVar14 = 0x2b42;
LAB_1010_02af:
    uVar8 = MESSAGEBOX(unaff_CS,0x2010,0,0,uVar14);
  }
LAB_1010_02ba:
  return uVar8 & 0xff00;
}



// ==== 1010:02c2  LoadCelCmnd ====

/* WARNING: Removing unreachable block (ram,0x1010058e) */
/* WARNING: Removing unreachable block (ram,0x101005a3) */
/* [take] original name; C2 = load CELS animation into slot */

uint __stdcall16far LoadCelCmnd(TakePlayer *this,undefined2 param_2)

{
  void **ppvVar1;
  int *piVar2;
  short *psVar3;
  char cVar4;
  byte *pbVar5;
  undefined1 *puVar6;
  bool bVar7;
  uint uVar8;
  int iVar9;
  uint uVar10;
  undefined2 unaff_SI;
  short *psVar11;
  char *unaff_CS;
  char *pcVar12;
  undefined2 unaff_SS;
  undefined4 uVar13;
  undefined2 uVar14;
  uint local_c;
  uint local_8;
  int local_6;
  byte local_4;
  byte local_3;
  
  local_6 = 0;
  psVar11 = &((TakePlayer *)this)->arg1;
  for (iVar9 = 6; iVar9 != 0; iVar9 = iVar9 + -1) {
    psVar3 = psVar11;
    psVar11 = psVar11 + 2;
    psVar3[0] = 0;
    psVar3[1] = 0;
  }
  ((TakePlayer *)this)->f_004e = 0x400;
                    /* WARNING: Load size is inaccurate */
  pbVar5 = ((TakePlayer *)this)->readPtr;
  uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar9 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar9 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  local_3 = *pbVar5;
  uVar8 = CONCAT11((char)((uint)pbVar5 >> 8),local_3);
  do {
    if (local_3 == 0xfe) {
      return (uint)CONCAT31((uint3)(byte)(uVar8 >> 8),1);
    }
    if (local_3 == 0xff) {
LAB_1010_033c:
      bVar7 = true;
    }
    else {
      unaff_CS = (char *)0x1000;
      uVar13 = __aFahdiff((void *)((TakePlayer *)this)->readPtr,
                          (int)((ulong)((TakePlayer *)this)->readPtr >> 0x10),
                          *(undefined4 *)&((TakePlayer *)this)->f_002a);
      uVar10 = (uint)((ulong)uVar13 >> 0x10);
      uVar8 = (uint)uVar13;
      if (((uint)((TakePlayer *)this)->f_0034 < uVar10) ||
         (((uint)((TakePlayer *)this)->f_0034 <= uVar10 &&
          ((uint)((TakePlayer *)this)->f_0032 <= uVar8)))) goto LAB_1010_033c;
      bVar7 = false;
    }
    if (bVar7) {
      if (DAT_1030_0274 == 0) goto LAB_1010_05b6;
      uVar14 = 0x2b62;
LAB_1010_05ab:
      uVar8 = MESSAGEBOX(unaff_CS,0x2010,0,0,uVar14);
LAB_1010_05b6:
      return uVar8 & 0xff00;
    }
    if ((((local_3 < 0x81) || (0x89 < local_3)) && (local_3 != 0x8a)) &&
       ((local_3 != 0x8b && (local_3 != 0x8d)))) {
      if ((local_3 == 0x91) || (local_3 == 0x92)) {
        local_4 = 4;
      }
      else if (local_3 == 0x9a) {
        local_4 = 5;
      }
      else {
        if (local_3 == 0x9c) goto LAB_1010_0351;
        if (local_3 == 0x90) {
          local_4 = 7;
        }
        else {
          local_4 = local_3 == 0xfe;
        }
      }
    }
    else {
LAB_1010_0351:
      local_4 = 3;
    }
    pcVar12 = unaff_CS;
    if (local_4 == 3) {
      if ((0x80 < local_3) && (local_3 < 0x8a)) {
        local_c = local_3 - 0x80;
      }
      if (local_3 == 0x8a) {
                    /* WARNING: Load size is inaccurate */
        pbVar5 = ((TakePlayer *)this)->readPtr;
        uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar9 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar9 == -1) {
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        local_c = (uint)*pbVar5;
      }
      if (local_3 == 0x8b) {
                    /* WARNING: Load size is inaccurate */
        pbVar5 = ((TakePlayer *)this)->readPtr;
        uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar9 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar9 == -1) {
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        local_4 = *pbVar5;
                    /* WARNING: Load size is inaccurate */
        puVar6 = ((TakePlayer *)this)->readPtr;
        uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar9 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar9 == -1) {
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        local_c = CONCAT11(*puVar6,local_4);
      }
      if (local_3 == 0x8d) {
        pcVar12 = (char *)0x1008;
        local_c = take_ReadByteArgs(this,unaff_SI);
      }
      if (local_3 == 0x9c) {
        pcVar12 = (char *)0x1008;
        take_ParseVepExpr(this,(int *)CONCAT22(unaff_SS,&local_8));
        local_c = local_8;
      }
      if (local_6 == 0) {
        *(uint *)(((TakePlayer *)this)->argString + 6) = local_c;
      }
      if (local_6 == 1) {
        ((TakePlayer *)this)->f_004e = local_c;
      }
      local_6 = local_6 + 1;
    }
    else {
      uVar8 = local_4 - 5;
      if (uVar8 != 0) {
        if (DAT_1030_0274 == 0) goto LAB_1010_05b6;
        uVar14 = 0x27fc;
        goto LAB_1010_05ab;
      }
      cVar4 = *(char *)((TakePlayer *)this)->readPtr;
      for (uVar8 = 0; (cVar4 != -0x65 && (uVar8 < 0xd)); uVar8 = uVar8 + 1) {
        ((TakePlayer *)this)->argString[uVar8 - 8] = *(byte *)((TakePlayer *)this)->readPtr;
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        uVar10 = *(uint *)ppvVar1;
        *(uint *)ppvVar1 = *(uint *)ppvVar1 + 1;
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + (-(uint)(0xfffe < uVar10) & 0x6c);
        cVar4 = *(char *)((TakePlayer *)this)->readPtr;
      }
      if (*(char *)((TakePlayer *)this)->readPtr == -0x65) {
        ((TakePlayer *)this)->argString[uVar8 - 8] = 0;
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        uVar8 = *(uint *)ppvVar1;
        *(uint *)ppvVar1 = *(uint *)ppvVar1 + 1;
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + (-(uint)(0xfffe < uVar8) & 0x6c);
      }
      else if (DAT_1030_0274 != 0) {
        pcVar12 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        MESSAGEBOX(unaff_CS,0x2010,0,0,0x27ec,0x1010);
      }
    }
                    /* WARNING: Load size is inaccurate */
    pbVar5 = ((TakePlayer *)this)->readPtr;
    uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar9 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar9 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    local_3 = *pbVar5;
    uVar8 = CONCAT11((char)((uint)pbVar5 >> 8),local_3);
    unaff_CS = pcVar12;
    local_4 = local_3;
  } while( true );
}



// ==== 1010:05be  LoadPathCmnd ====

/* [take] original name; C3 = Path (sprite sequence/position/z) */

uint __stdcall16far LoadPathCmnd(TakePlayer *this,undefined2 param_2)

{
  void **ppvVar1;
  int *piVar2;
  int iVar3;
  short *psVar4;
  undefined1 uVar5;
  byte *pbVar6;
  undefined1 *puVar7;
  bool bVar8;
  uint uVar9;
  ulong uVar10;
  int iVar11;
  uint uVar12;
  undefined2 unaff_SI;
  short *psVar13;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined4 uVar14;
  undefined2 uVar15;
  uint local_12;
  uint local_e;
  undefined2 local_8;
  undefined2 local_6;
  byte local_4;
  byte local_3;
  
  local_6 = 0;
  psVar13 = &((TakePlayer *)this)->arg1;
  for (iVar11 = 6; iVar11 != 0; iVar11 = iVar11 + -1) {
    psVar4 = psVar13;
    psVar13 = psVar13 + 2;
    psVar4[0] = 0;
    psVar4[1] = 0;
  }
                    /* WARNING: Load size is inaccurate */
  pbVar6 = ((TakePlayer *)this)->readPtr;
  uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar11 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar11 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  local_3 = *pbVar6;
  uVar10 = (ulong)CONCAT11((char)((uint)pbVar6 >> 8),local_3);
  if (local_3 != 0xfe) {
    iVar11 = 0;
    do {
      uVar9 = (uint)uVar10;
      if (local_3 == 0xff) {
LAB_1010_063a:
        bVar8 = true;
      }
      else {
        unaff_CS = 0x1000;
        uVar14 = __aFahdiff((void *)((TakePlayer *)this)->readPtr,
                            (int)((ulong)((TakePlayer *)this)->readPtr >> 0x10),
                            *(undefined4 *)&((TakePlayer *)this)->f_002a);
        uVar12 = (uint)((ulong)uVar14 >> 0x10);
        uVar9 = (uint)uVar14;
        if (((uint)((TakePlayer *)this)->f_0034 < uVar12) ||
           (((uint)((TakePlayer *)this)->f_0034 <= uVar12 &&
            ((uint)((TakePlayer *)this)->f_0032 <= uVar9)))) goto LAB_1010_063a;
        bVar8 = false;
      }
      if (bVar8) {
        if (DAT_1030_0274 == 0) goto LAB_1010_093c;
        uVar15 = 0x2ba2;
        goto LAB_1010_0931;
      }
      if ((((local_3 < 0x81) || (0x89 < local_3)) && (local_3 != 0x8a)) &&
         ((local_3 != 0x8b && (local_3 != 0x8d)))) {
        if ((local_3 == 0x91) || (local_3 == 0x92)) {
          local_4 = 4;
        }
        else if (local_3 == 0x9a) {
          local_4 = 5;
        }
        else {
          if (local_3 == 0x9c) goto LAB_1010_064f;
          if (local_3 == 0x90) {
            local_4 = 7;
          }
          else {
            local_4 = local_3 == 0xfe;
          }
        }
      }
      else {
LAB_1010_064f:
        local_4 = 3;
      }
      uVar9 = (uint)local_4;
      if (uVar9 == 3) {
        if ((0x80 < local_3) && (local_3 < 0x8a)) {
          local_12 = local_3 - 0x80;
        }
        if (local_3 == 0x8a) {
                    /* WARNING: Load size is inaccurate */
          pbVar6 = ((TakePlayer *)this)->readPtr;
          uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar3 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar3 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_12 = (uint)*pbVar6;
        }
        if (local_3 == 0x8b) {
                    /* WARNING: Load size is inaccurate */
          pbVar6 = ((TakePlayer *)this)->readPtr;
          uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar3 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar3 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_4 = *pbVar6;
                    /* WARNING: Load size is inaccurate */
          puVar7 = ((TakePlayer *)this)->readPtr;
          uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar3 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar3 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_12 = CONCAT11(*puVar7,local_4);
        }
        if (local_3 == 0x8d) {
          unaff_CS = 0x1008;
          local_12 = take_ReadByteArgs(this,unaff_SI);
        }
        if (local_3 == 0x9c) {
          unaff_CS = 0x1008;
          take_ParseVepExpr(this,(int *)CONCAT22(unaff_SS,&local_8));
          local_12 = local_8;
        }
        if (iVar11 == 0) {
          ((TakePlayer *)this)->arg1 = local_12;
        }
        if (iVar11 == 1) {
          *(uint *)&((TakePlayer *)this)->arg2 = local_12;
        }
        if (iVar11 == 2) {
          *(uint *)((int)&((TakePlayer *)this)->arg2 + 2) = local_12;
        }
        if (iVar11 == 3) {
          ((TakePlayer *)this)->f_0044 = local_12;
        }
        if (iVar11 == 4) {
          *(uint *)((TakePlayer *)this)->argString = local_12;
        }
        if (iVar11 == 5) {
          *(uint *)(((TakePlayer *)this)->argString + 2) = local_12;
        }
        iVar11 = iVar11 + 1;
      }
      else if (uVar9 == 4) {
        if (local_3 == 0x91) {
                    /* WARNING: Load size is inaccurate */
          pbVar6 = ((TakePlayer *)this)->readPtr;
          uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar3 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar3 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_8 = CONCAT11(*pbVar6,(undefined1)local_8);
          local_e = (uint)*pbVar6;
        }
        if (local_3 == 0x92) {
                    /* WARNING: Load size is inaccurate */
          puVar7 = ((TakePlayer *)this)->readPtr;
          uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar3 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar3 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          uVar5 = *puVar7;
                    /* WARNING: Load size is inaccurate */
          puVar7 = ((TakePlayer *)this)->readPtr;
          uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar3 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar3 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_e = CONCAT11(*puVar7,uVar5);
        }
        ((TakePlayer *)this)->f_004e = local_e;
      }
      else {
        uVar9 = uVar9 - 7;
        if (uVar9 != 0) goto LAB_1010_0922;
                    /* WARNING: Load size is inaccurate */
        puVar7 = ((TakePlayer *)this)->readPtr;
        uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar3 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar3 == -1) {
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        uVar5 = *puVar7;
                    /* WARNING: Load size is inaccurate */
        puVar7 = ((TakePlayer *)this)->readPtr;
        uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar3 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar3 == -1) {
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        local_e = CONCAT11(*puVar7,uVar5);
        *(uint *)(((TakePlayer *)this)->argString + 4) = local_e;
        (((TakePlayer *)this)->argString + 6)[0] = 0;
        (((TakePlayer *)this)->argString + 6)[1] = 0;
        local_8 = local_e;
      }
                    /* WARNING: Load size is inaccurate */
      pbVar6 = ((TakePlayer *)this)->readPtr;
      uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
      ppvVar1 = &((TakePlayer *)this)->readPtr;
      iVar3 = *(int *)ppvVar1;
      *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
      if (iVar3 == -1) {
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + 0x6c;
      }
      local_4 = *pbVar6;
      uVar10 = (ulong)CONCAT11((char)((uint)pbVar6 >> 8),local_4);
      local_3 = local_4;
    } while (local_4 != 0xfe);
  }
  uVar9 = (uint)uVar10;
  if (local_3 == 0xfe) {
    return (uint)CONCAT31((int3)(uVar10 >> 8),1);
  }
LAB_1010_0922:
  if (DAT_1030_0274 != 0) {
    uVar15 = 0x2bc4;
LAB_1010_0931:
    uVar9 = MESSAGEBOX(unaff_CS,0x2010,0,0,uVar15);
  }
LAB_1010_093c:
  return uVar9 & 0xff00;
}



// ==== 1010:0944  take_ParseStatement ====

/* [take] Reads one TAKE statement and dispatches to the per-opcode argument parser */

uint __stdcall16far take_ParseStatement(TakePlayer *this)

{
  void **ppvVar1;
  int *piVar2;
  short *psVar3;
  undefined1 uVar4;
  byte *pbVar5;
  undefined1 *puVar6;
  char *pcVar7;
  undefined4 uVar8;
  uint uVar9;
  int iVar10;
  undefined2 unaff_BP;
  undefined2 *unaff_SI;
  undefined2 unaff_DI;
  short *psVar11;
  undefined2 uVar12;
  undefined2 *puVar13;
  undefined2 local_6;
  byte bStack_4;
  byte bStack_3;
  undefined1 uStack_2;
  undefined1 uStack_1;
  
  uStack_2 = (undefined1)unaff_BP;
  uStack_1 = (undefined1)((uint)unaff_BP >> 8);
  puVar13 = (undefined2 *)CONCAT22(unaff_DI,unaff_SI);
  if (((TakePlayer *)this)->moreStatements != 0) {
    return 0;
  }
                    /* WARNING: Load size is inaccurate */
  pbVar5 = ((TakePlayer *)this)->readPtr;
  uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar10 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar10 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  bStack_4 = *pbVar5;
  bStack_3 = bStack_4;
  if (bStack_4 == 0x90) {
                    /* WARNING: Load size is inaccurate */
    puVar6 = ((TakePlayer *)this)->readPtr;
    uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar10 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar10 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    uVar4 = *puVar6;
                    /* WARNING: Load size is inaccurate */
    pbVar5 = ((TakePlayer *)this)->readPtr;
    uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar10 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar10 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    bStack_4 = *pbVar5;
    *(uint *)&((TakePlayer *)this)->field_0x38 = CONCAT11(bStack_4,uVar4);
    *(int *)&((TakePlayer *)this)->field_0x3a = (int)(char)bStack_4 >> 7;
                    /* WARNING: Load size is inaccurate */
    pbVar5 = ((TakePlayer *)this)->readPtr;
    uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar10 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar10 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    bStack_3 = *pbVar5;
  }
  ((TakePlayer *)this)->opcode = bStack_3;
  if (bStack_3 == 0xff) {
    ((TakePlayer *)this)->moreStatements = 1;
    return 1;
  }
  switch(bStack_3) {
  case 0xa0:
                    /* WARNING: Load size is inaccurate */
    puVar6 = ((TakePlayer *)this)->readPtr;
    uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar10 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar10 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    bStack_3 = *puVar6;
    bStack_4 = take_TokenClass(this,CONCAT11((char)((uint)puVar6 >> 8),bStack_3));
    psVar11 = &((TakePlayer *)this)->arg1;
    for (iVar10 = 6; iVar10 != 0; iVar10 = iVar10 + -1) {
      psVar3 = psVar11;
      psVar11 = psVar11 + 2;
      psVar3[0] = 0;
      psVar3[1] = 0;
    }
    if (bStack_4 == 7) {
      take_ReadString(this,&bStack_4,puVar13);
      ((TakePlayer *)this)->arg1 = CONCAT11(bStack_3,bStack_4);
      *(undefined2 *)&((TakePlayer *)this)->arg2 = 0;
                    /* WARNING: Load size is inaccurate */
      pcVar7 = ((TakePlayer *)this)->readPtr;
      uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
      ppvVar1 = &((TakePlayer *)this)->readPtr;
      iVar10 = *(int *)ppvVar1;
      *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
      if (iVar10 == -1) {
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + 0x6c;
      }
      if (*pcVar7 == -2) {
        return 1;
      }
    }
    if (DAT_1030_0274 != 0) {
      MESSAGEBOX(0x1008,0x2010,0,0,0x27fc);
    }
    return 0;
  case 0xa1:
    uVar9 = LoadAudioCmnd(this,unaff_SI);
    if ((uVar9 == 0) || (3 < (uint)((TakePlayer *)this)->arg1)) {
      return uVar9;
    }
    iVar10 = wave_GetState(((Game *)((TakePlayer *)this)->engine)->audio);
    if ((((TakePlayer *)this)->arg1 == 2) &&
       ((((TakePlayer *)this)->channelFlag == 1 || (iVar10 == 8)))) {
      uVar9 = take_ParseStatement(this);
    }
    if ((*(byte *)&((TakePlayer *)this)->f_0050 & 2) == 0) {
      return uVar9;
    }
    if (((TakePlayer *)this)->arg1 == 2) {
      return uVar9;
    }
    if (DAT_1030_0274 != 0) {
      take_OpenTakeFile(this,0x2be4,0x1010);
    }
    ((TakePlayer *)this)->arg1 = 2;
    return uVar9;
  case 0xa2:
    uVar9 = LoadsfxCmnd(this,unaff_SI);
    if (uVar9 == 0) {
      return 0;
    }
    if (((TakePlayer *)this)->channelFlag == 1) {
      uVar9 = take_ParseStatement(this);
      return uVar9;
    }
    return uVar9;
  case 0xa3:
    psVar11 = &((TakePlayer *)this)->arg1;
    for (iVar10 = 6; iVar10 != 0; iVar10 = iVar10 + -1) {
      psVar3 = psVar11;
      psVar11 = psVar11 + 2;
      psVar3[0] = 0;
      psVar3[1] = 0;
    }
                    /* WARNING: Load size is inaccurate */
    pcVar7 = ((TakePlayer *)this)->readPtr;
    uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar10 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar10 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    bStack_3 = *pcVar7;
    if (bStack_3 != -2) {
      if (DAT_1030_0274 != 0) {
        uVar12 = 0x2892;
LAB_1010_0d93:
        MESSAGEBOX(0x1010,0x2010,0,0,uVar12);
      }
LAB_1010_0d9b:
      bStack_3 = 0;
      goto LAB_1010_0d9f;
    }
    goto LAB_1010_0cf2;
  case 0xa4:
    psVar11 = &((TakePlayer *)this)->arg1;
    for (iVar10 = 6; iVar10 != 0; iVar10 = iVar10 + -1) {
      psVar3 = psVar11;
      psVar11 = psVar11 + 2;
      psVar3[0] = 0;
      psVar3[1] = 0;
    }
                    /* WARNING: Load size is inaccurate */
    pcVar7 = ((TakePlayer *)this)->readPtr;
    uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar10 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar10 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    bStack_3 = *pcVar7;
    if (bStack_3 != -2) {
      if (DAT_1030_0274 != 0) {
        uVar12 = 0x28b2;
        goto LAB_1010_0d93;
      }
      goto LAB_1010_0d9b;
    }
    goto LAB_1010_0cf2;
  case 0xa5:
    psVar11 = &((TakePlayer *)this)->arg1;
    for (iVar10 = 6; iVar10 != 0; iVar10 = iVar10 + -1) {
      psVar3 = psVar11;
      psVar11 = psVar11 + 2;
      psVar3[0] = 0;
      psVar3[1] = 0;
    }
                    /* WARNING: Load size is inaccurate */
    pcVar7 = ((TakePlayer *)this)->readPtr;
    uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar10 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar10 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    bStack_3 = *pcVar7;
    if (bStack_3 != -2) {
      if (DAT_1030_0274 != 0) {
        uVar12 = 0x299c;
        goto LAB_1010_0d93;
      }
      goto LAB_1010_0d9b;
    }
    goto LAB_1010_0cf2;
  default:
    if (DAT_1030_0274 == 0) {
      return 0;
    }
    MESSAGEBOX(0x1010,0x2010,0x2c08,0x1010,0x2c0e,0x1010);
    return 0;
  case 0xb0:
    uVar9 = LoadDropCmnd(this,unaff_SI);
    return uVar9;
  case 0xb1:
    uVar9 = LoadBackCmnd(this,unaff_SI);
    break;
  case 0xb2:
    uVar9 = LoadShowCmnd(this,unaff_SI);
    break;
  case 0xb3:
    uVar9 = LoadSpotCmnd(this,unaff_SI);
    break;
  case 0xb4:
    psVar11 = &((TakePlayer *)this)->arg1;
    for (iVar10 = 6; iVar10 != 0; iVar10 = iVar10 + -1) {
      psVar3 = psVar11;
      psVar11 = psVar11 + 2;
      psVar3[0] = 0;
      psVar3[1] = 0;
    }
                    /* WARNING: Load size is inaccurate */
    pcVar7 = ((TakePlayer *)this)->readPtr;
    uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar10 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar10 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    bStack_3 = *pcVar7;
    if (bStack_3 != -2) {
      if (DAT_1030_0274 != 0) {
        uVar12 = 0x29fc;
        goto LAB_1010_0d93;
      }
      goto LAB_1010_0d9b;
    }
LAB_1010_0cf2:
    bStack_3 = 1;
LAB_1010_0d9f:
    return (uint)bStack_3;
  case 0xb5:
    uVar9 = LoadStarCmnd(this,unaff_SI);
    break;
  case 0xb6:
    uVar9 = LoadFadeCmnd(this,unaff_SI);
    break;
  case 0xb7:
    uVar9 = LoadAviCmnd(this,unaff_SI);
    if ((uVar9 & 0xff) == 0) {
      return 0;
    }
    if (*(int *)&((Game *)((TakePlayer *)this)->engine)->field_0x34 == 0) {
      return uVar9 & 0xff;
    }
    uVar8 = *(undefined4 *)&((TakePlayer *)this)->field_0x38;
    local_6 = (undefined2)uVar8;
    bStack_4 = (byte)((ulong)uVar8 >> 0x10);
    bStack_3 = (byte)((ulong)uVar8 >> 0x18);
    uVar9 = take_ParseStatement(this);
    if (uVar9 == 0) {
      return 0;
    }
    if (((TakePlayer *)this)->opcode == 0xa3) {
      *(ulong *)&((TakePlayer *)this)->field_0x38 = CONCAT13(bStack_3,CONCAT12(bStack_4,local_6));
      return uVar9;
    }
    return uVar9;
  case 0xc0:
    uVar9 = LoadPalCmnd(this,unaff_SI);
    break;
  case 0xc1:
    uVar9 = LoadGridCmnd(this,unaff_SI);
    break;
  case 0xc2:
    uVar9 = LoadCelCmnd(this,unaff_SI);
    break;
  case 0xc3:
    uVar9 = LoadPathCmnd(this,unaff_SI);
  }
  return uVar9 & 0xff;
}



// ==== 1010:0e54  take_IsChannelReady ====

/* [take] channel 1..16; +0x184 flag (inferred) */

undefined2 __stdcall16far take_IsChannelReady(TakePlayer *this,uint param_2)

{
  int iVar1;
  undefined2 uVar2;
  long lVar3;
  undefined4 uVar4;
  uint uVar5;
  int iVar6;
  byte unaff_SI;
  TakePlayer *pTVar7;
  undefined2 uVar8;
  
  uVar5 = param_2;
  uVar8 = (undefined2)((ulong)this >> 0x10);
  pTVar7 = (TakePlayer *)this;
  if (pTVar7->channelFlag == 1) {
    return 1;
  }
  if ((param_2 != 0) && (param_2 < 0x11)) {
    param_2._0_1_ = (char)param_2 + -1;
    lVar3 = *(long *)(pTVar7->argString + uVar5 * 0xe + 0x1e);
    if (lVar3 != 0) {
      iVar1 = *(int *)(pTVar7->argString + uVar5 * 0xe + 0x18);
      uVar2 = *(undefined2 *)(pTVar7->argString + uVar5 * 0xe + 0x1a);
      uVar4 = *(undefined4 *)(pTVar7->argString + uVar5 * 0xe + 0x22);
      iVar6 = *(int *)(pTVar7->argString + uVar5 * 0xe + 0x1c) + -1;
      sfx_Lookup((AudioMgr *)((Game *)pTVar7->engine)->f_000c,
                 CONCAT11((char)((uint)iVar6 >> 8),(char)param_2),unaff_SI);
      wave_PlayStream(((Game *)pTVar7->engine)->audio,uVar4,lVar3,iVar6,(byte)uVar2,iVar1);
      return 1;
    }
  }
  return 0;
}



// ==== 1010:0f0c  ExecuteNextVepCmnd ====

/* [take] original name (error string); runs the next queued VEP command per channel */

undefined2 __stdcall16far ExecuteNextVepCmnd(TakePlayer *this)

{
  uint uVar1;
  undefined2 *puVar2;
  void *pvVar3;
  char cVar4;
  Game *pGVar5;
  undefined2 unaff_SI;
  TakePlayer *pTVar6;
  undefined2 unaff_DI;
  undefined2 uVar7;
  undefined2 uVar8;
  char *unaff_CS;
  undefined2 unaff_SS;
  undefined4 uVar9;
  undefined1 uVar10;
  undefined1 uVar11;
  undefined4 uVar12;
  long local_14;
  uint local_10;
  int local_e;
  int local_c;
  undefined4 local_a;
  undefined1 local_6;
  char local_5;
  uint local_4;
  
  uVar12 = CONCAT22(unaff_DI,unaff_SI);
  uVar7 = (undefined2)((ulong)this >> 0x10);
  pTVar6 = (TakePlayer *)this;
  if ((*(byte *)&pTVar6->f_017e & 1) != 0) {
    if ((char)pTVar6->f_0170 == '\0') {
      DAT_1030_059c = '\0';
      unaff_CS = (char *)0x1018;
      vet_SetBusyFlags(((Game *)pTVar6->engine)->vm,0,8);
    }
    else {
      DAT_1030_059c = '\x01';
    }
  }
  uVar9 = CONCAT22(DAT_1030_244a,DAT_1030_2448);
  uVar10 = (undefined1)unaff_SS;
  uVar11 = (undefined1)((uint)unaff_SS >> 8);
  if (DAT_1030_059c == '\x01') {
    unaff_CS = (char *)0x1010;
    cVar4 = audio_LoadTrack(pTVar6->assets,(long *)CONCAT22(unaff_SS,&local_14),
                            (undefined4 *)CONCAT22(unaff_SS,&local_10),
                            (undefined2 *)CONCAT13(uVar11,CONCAT12(uVar10,&local_c)),
                            (short *)CONCAT22(uVar7,&pTVar6->f_0170));
    uVar9 = CONCAT22(DAT_1030_244a,DAT_1030_2448);
    if (cVar4 == '\b') {
      take_ResetScene(((Game *)pTVar6->engine)->stage,local_c);
      take_SetAnimRunning(((Game *)pTVar6->engine)->stage,1);
      DAT_1030_059c = '\x02';
      pvVar3 = ((Game *)pTVar6->engine)->hotspots;
      *(undefined2 *)((int)(void *)pvVar3 + 400) = 1;
      uVar8 = (undefined2)((ulong)pTVar6->engine >> 0x10);
      pGVar5 = (Game *)pTVar6->engine;
      pvVar3 = pGVar5->hotspots;
      puVar2 = (undefined2 *)((int)*(undefined4 *)pGVar5->hotspots + 0xa0);
      (*(code *)*puVar2)(8,(char)pvVar3,(int)((ulong)pvVar3 >> 0x10));
      unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      uVar9 = TIMEGETTIME(8);
    }
  }
  DAT_1030_244a = (int)((ulong)uVar9 >> 0x10);
  DAT_1030_2448 = (uint)uVar9;
  if (DAT_1030_059c == '\x02') {
    local_a = TIMEGETTIME(unaff_CS);
    uVar9 = CONCAT22(DAT_1030_244a,DAT_1030_2448);
    if (((int)((ulong)local_a >> 0x10) - DAT_1030_244a != (uint)((uint)local_a < DAT_1030_2448)) ||
       (3000 < (uint)local_a - DAT_1030_2448)) {
      DAT_1030_059c = '\0';
      vet_SetBusyFlags(((Game *)pTVar6->engine)->vm,0,8);
      uVar9 = CONCAT22(DAT_1030_244a,DAT_1030_2448);
    }
  }
  DAT_1030_244a = (int)((ulong)uVar9 >> 0x10);
  DAT_1030_2448 = (uint)uVar9;
  if ((*(byte *)&pTVar6->f_017e & 2) != 0) {
    if ((char)pTVar6->f_015e == '\0') {
      DAT_1030_059d = '\0';
      vet_SetBusyFlags(((Game *)pTVar6->engine)->vm,0,4);
      uVar9 = CONCAT22(DAT_1030_244a,DAT_1030_2448);
    }
    else {
      DAT_1030_059d = '\x01';
    }
  }
  DAT_1030_244a = (int)((ulong)uVar9 >> 0x10);
  DAT_1030_2448 = (uint)uVar9;
  if (DAT_1030_059d == '\x01') {
    cVar4 = audio_LoadTrack(pTVar6->assets,(long *)CONCAT22(unaff_SS,&local_14),
                            (undefined4 *)CONCAT22(unaff_SS,&local_10),
                            (undefined2 *)CONCAT13(uVar11,CONCAT12(uVar10,&local_c)),
                            (short *)CONCAT22(uVar7,&pTVar6->f_015e));
    uVar9 = CONCAT22(DAT_1030_244a,DAT_1030_2448);
    if (cVar4 == '\b') {
      uVar1 = pTVar6->f_015c;
      if ((uVar1 == 0) || (3 < uVar1)) {
        if (DAT_1030_0274 != 0) {
          MESSAGEBOX(0x1010,0x2010,0x2c08,0x1010,0x46,0x10);
        }
        *(undefined1 *)&pTVar6->f_017e = 0;
        return 0;
      }
      local_a._2_2_ = 8;
      local_4 = pTVar6->f_016e;
      if (*(uint *)(local_10 + 0x16) < 2) {
        local_4 = local_4 | 1;
      }
      audio_SetChannelFile(pTVar6->assets,(char)(uVar1 - 1),(char *)CONCAT22(uVar7,&pTVar6->f_015e))
      ;
      wave_PlayStream(((Game *)pTVar6->engine)->audio,local_14 + -0x2c,
                      CONCAT22(local_e + (-(uint)(0xffd3 < local_10) & 0x6c),local_10 + 0x2c),8,
                      (byte)local_4,uVar1 - 1);
      pvVar3 = ((Game *)pTVar6->engine)->hotspots;
      *(undefined2 *)((int)(void *)pvVar3 + 400) = 1;
      uVar9 = CONCAT22(DAT_1030_244a,DAT_1030_2448);
      DAT_1030_059d = '\x02';
    }
  }
  DAT_1030_244a = (int)((ulong)uVar9 >> 0x10);
  DAT_1030_2448 = (uint)uVar9;
  if (DAT_1030_059d == '\x02') {
    assetmgr_Query(pTVar6->assets,(int)&local_6,
                   (undefined1 *)CONCAT13(uVar11,CONCAT12(uVar10,&local_5)),
                   (undefined1 *)CONCAT22(uVar7,&pTVar6->f_015e),uVar12);
    uVar9 = CONCAT22(DAT_1030_244a,DAT_1030_2448);
    if ((local_5 == '\0') || (local_5 == '\x06')) {
      DAT_1030_059d = '\0';
      vet_SetBusyFlags(((Game *)pTVar6->engine)->vm,0,4);
      uVar9 = CONCAT22(DAT_1030_244a,DAT_1030_2448);
    }
  }
  DAT_1030_244a = (int)((ulong)uVar9 >> 0x10);
  DAT_1030_2448 = (uint)uVar9;
  if (((DAT_1030_059d == '\0') && (DAT_1030_059c == '\0')) &&
     (pTVar6->moreStatements = 1, uVar9 = CONCAT22(DAT_1030_244a,DAT_1030_2448),
     (char)pTVar6->f_005c == '\x01')) {
    vet_SetBusyFlags(((Game *)pTVar6->engine)->vm,0,0xc);
    uVar9 = CONCAT22(DAT_1030_244a,DAT_1030_2448);
  }
  DAT_1030_244a = (int)((ulong)uVar9 >> 0x10);
  DAT_1030_2448 = (uint)uVar9;
  *(undefined1 *)&pTVar6->f_017e = 0;
  return 1;
}



// ==== 1010:1204  take_IsSlotUsedLater ====

/* [take] scans ahead (until Clear/end) for a later Cel/Path use of a slot (inferred) */

undefined2 __stdcall16far take_IsSlotUsedLater(TakePlayer *this,int param_2,int param_3,int param_4)

{
  byte bVar1;
  void *pvVar2;
  int iVar3;
  
  if (param_2 == 0) {
    pvVar2 = ((TakePlayer *)this)->readPtr;
LAB_1010_122a:
    do {
      iVar3 = take_ParseStatement(this);
      if (iVar3 == 0) {
LAB_1010_1277:
        ((TakePlayer *)this)->moreStatements = 0;
LAB_1010_127d:
        ((TakePlayer *)this)->readPtr = pvVar2;
        return 1;
      }
      bVar1 = ((TakePlayer *)this)->opcode;
      if (bVar1 == 0xa4) goto LAB_1010_127d;
      if (bVar1 == 0xc2) {
        if (*(int *)(((TakePlayer *)this)->argString + 6) == param_3) goto LAB_1010_127d;
        goto LAB_1010_122a;
      }
      if (bVar1 != 0xc3) {
        if (bVar1 == 0xff) goto LAB_1010_1277;
        goto LAB_1010_122a;
      }
    } while ((((TakePlayer *)this)->arg1 != param_3) || ((int)((TakePlayer *)this)->arg2 == 0));
    ((TakePlayer *)this)->readPtr = pvVar2;
  }
  return 0;
}



// ==== 1010:1290  take_SetMusicMode ====

/* [take] (inferred) */

void __stdcall16far take_SetMusicMode(TakePlayer *this,int param_2,int param_3)

{
  if ((param_2 == 1) && (((TakePlayer *)this)->mode186 != 1)) {
    ref_SetFirst(((Game *)((TakePlayer *)this)->engine)->f_0010,0);
    take_SetDefaultView(((Game *)((TakePlayer *)this)->engine)->stage);
    ((TakePlayer *)this)->musicPending = 1;
  }
  ((TakePlayer *)this)->mode186 = param_2;
  return;
}



// ==== 1010:12e4  take_ExecuteStatement ====

/* [take] Executes the parsed TAKE statement (opcode switch) */

undefined2 __stdcall16far take_ExecuteStatement(TakePlayer *this,uint param_2,int param_3)

{
  char *pcVar1;
  byte *pbVar2;
  char *pcVar3;
  byte *pbVar4;
  undefined4 uVar5;
  undefined2 *puVar6;
  void *pvVar7;
  char cVar8;
  int iVar9;
  long lVar10;
  long lVar11;
  long lVar12;
  long lVar13;
  uint uVar14;
  int iVar15;
  uint uVar16;
  int *piVar17;
  Game *pGVar18;
  int unaff_SI;
  char *pcVar19;
  char *pcVar20;
  byte *pbVar21;
  byte *pbVar22;
  undefined2 uVar23;
  undefined2 uVar24;
  undefined2 unaff_SS;
  bool bVar25;
  bool bVar26;
  undefined1 uVar27;
  undefined1 uVar28;
  undefined1 uVar29;
  short sVar30;
  undefined1 local_19a [256];
  char local_9a [132];
  undefined4 local_16;
  undefined4 local_12;
  int local_e;
  short local_c;
  undefined4 local_a;
  undefined4 local_6;
  
  if ((((TakePlayer *)this)->mode186 != 1) ||
     ((int)((param_3 - *(int *)&((TakePlayer *)this)->field_0x3a) -
           (uint)(param_2 < *(uint *)&((TakePlayer *)this)->field_0x38)) < 0)) {
    return 1;
  }
  if ((DAT_1030_059a != 0) && (*(long *)&((TakePlayer *)this)->f_0032 != 0)) {
    pvVar7 = ((Game *)((TakePlayer *)this)->engine)->hotspots;
    uVar23 = (undefined2)((ulong)pvVar7 >> 0x10);
    piVar17 = (int *)((int)(void *)pvVar7 + 400);
    if (*piVar17 == 0) {
      *piVar17 = 1;
      puVar6 = (undefined2 *)
               ((int)*(undefined4 *)((Game *)((TakePlayer *)this)->engine)->hotspots + 0x28);
      (*(code *)*puVar6)();
    }
  }
  uVar27 = (undefined1)((ulong)this >> 0x10);
  if (DAT_1030_0274 != 0) {
    take_OpenTakeFile((TakePlayer *)this,uVar27,(char)&((TakePlayer *)this)->field_0x5e,this._2_2_);
  }
  uVar23 = 0x1010;
  uVar29 = (undefined1)unaff_SS;
  uVar28 = (undefined1)((uint)unaff_SS >> 8);
  switch(((TakePlayer *)this)->opcode) {
  case 0xa0:
  case 0xa5:
  case 0xb5:
  case 0xc0:
    break;
  case 0xa1:
    if ((uint)((TakePlayer *)this)->arg1 < 4) {
      if ((char)((TakePlayer *)this)->arg2 == '\0') {
        audio_StopChannel((AudioMgr *)((Game *)((TakePlayer *)this)->engine)->audio,
                          ((TakePlayer *)this)->arg1 + -1);
      }
      else {
        cVar8 = audio_LoadTrack(((TakePlayer *)this)->assets,
                                (undefined4 *)CONCAT22(unaff_SS,&local_16),
                                (undefined4 *)CONCAT22(unaff_SS,&local_12),
                                (undefined2 *)CONCAT13(uVar28,CONCAT12(uVar29,&local_e)),
                                (long *)CONCAT22(this._2_2_,&((TakePlayer *)this)->arg2));
        if (cVar8 != '\b') {
          return 1;
        }
        if ((((TakePlayer *)this)->musicPending != 0) && (((TakePlayer *)this)->arg1 == 1)) {
          ref_SetFirst((void *)((TakePlayer *)this)->ref154,
                       (char)((ulong)((TakePlayer *)this)->ref154 >> 0x10),
                       (char)*(undefined4 *)&((TakePlayer *)this)->field_0x38,
                       (int)((ulong)*(undefined4 *)&((TakePlayer *)this)->field_0x38 >> 0x10));
          ((TakePlayer *)this)->musicPending = 0;
        }
        uVar23 = 0x1010;
        uVar14 = ((TakePlayer *)this)->arg1;
        local_6 = CONCAT22(uVar14,(uint)local_6);
        if ((uVar14 == 0) || (3 < uVar14)) {
          if (DAT_1030_0274 == 0) {
            return 0;
          }
          uVar29 = 0x10;
          uVar27 = 0x90;
          goto LAB_1010_13e1;
        }
        if (((TakePlayer *)this)->channelMask != 0) {
          if (uVar14 != 1) break;
          ((TakePlayer *)this)->f_004e = 8;
        }
        local_c = ((TakePlayer *)this)->f_004e;
        uVar16 = ((TakePlayer *)this)->f_0050;
        local_6._0_2_ = 0;
        if ((uVar16 & 2) == 0) {
          if ((uVar16 & 1) != 0) {
            local_6._0_2_ = 8;
          }
          local_6 = CONCAT22(uVar14,(uint)local_6 | 2 - ((uVar16 & 4) == 0));
        }
        else {
          local_6 = CONCAT22(uVar14,6);
        }
        if ((local_6._2_2_ != 2) ||
           (iVar15 = audio_GetChannelLimit
                               (((TakePlayer *)this)->assets,
                                (long *)CONCAT22(this._2_2_,&((TakePlayer *)this)->arg2)),
           iVar15 == 0)) {
          audio_SetChannelFile
                    (((TakePlayer *)this)->assets,local_6._2_1_ + -1,
                     (char *)CONCAT22(this._2_2_,&((TakePlayer *)this)->arg2));
          pcVar20 = (char *)local_12;
          if ((*local_12 == 'R') || (*local_12 == 'r')) {
            bVar25 = (char *)0xffd3 < pcVar20;
            pcVar20 = pcVar20 + 0x2c;
            bVar26 = (uint)local_16 < 0x2c;
            iVar15 = (uint)local_16 - 0x2c;
          }
          else {
            bVar25 = (char *)0xfff7 < pcVar20;
            pcVar20 = pcVar20 + 8;
            bVar26 = (uint)local_16 < 8;
            iVar15 = (uint)local_16 - 8;
          }
          wave_PlayStream(((Game *)((TakePlayer *)this)->engine)->audio,
                          CONCAT22(local_16._2_2_ - (uint)bVar26,iVar15),
                          (char *)CONCAT22((int)((ulong)local_12 >> 0x10) + (-(uint)bVar25 & 0x6c),
                                           pcVar20),local_c,(byte)local_6,local_6._2_2_ + -1);
        }
      }
    }
    else if (((char)((TakePlayer *)this)->arg2 != '\0') &&
            (uVar23 = (undefined2)((ulong)((TakePlayer *)this)->engine >> 0x10),
            pGVar18 = (Game *)((TakePlayer *)this)->engine, pvVar7 = pGVar18->hotspots,
            puVar6 = (undefined2 *)((int)*(undefined4 *)pGVar18->hotspots + 0x20),
            (*(code *)*puVar6)(0x1010,(void *)pvVar7,(int)((ulong)pvVar7 >> 0x10),
                               (char)&((TakePlayer *)this)->arg2,uVar27,2),
            (*(byte *)&((TakePlayer *)this)->f_0050 & 2) != 0)) {
      uVar23 = (undefined2)((ulong)((TakePlayer *)this)->engine >> 0x10);
      pGVar18 = (Game *)((TakePlayer *)this)->engine;
      pvVar7 = pGVar18->hotspots;
      puVar6 = (undefined2 *)((int)*(undefined4 *)pGVar18->hotspots + 0x24);
      (*(code *)*puVar6)(0x1010,(char)pvVar7,(char)((ulong)pvVar7 >> 0x10),6);
    }
    break;
  case 0xa2:
    if ((char)((TakePlayer *)this)->arg2 != '\0') {
      cVar8 = audio_LoadTrack(((TakePlayer *)this)->assets,
                              (undefined4 *)CONCAT22(unaff_SS,&local_16),
                              (undefined4 *)CONCAT22(unaff_SS,&local_12),
                              (undefined2 *)CONCAT13(uVar28,CONCAT12(uVar29,&local_e)),
                              (long *)CONCAT22(this._2_2_,&((TakePlayer *)this)->arg2));
      if (cVar8 != '\b') {
        return 1;
      }
      if ((((TakePlayer *)this)->arg1 == 0) || (0x10 < (uint)((TakePlayer *)this)->arg1)) {
        if (DAT_1030_0274 == 0) {
          return 0;
        }
        uVar23 = 0x1000;
        sprintf(local_19a);
        uVar27 = SUB21(local_19a,0);
        goto LAB_1010_13e1;
      }
      sVar30 = ((TakePlayer *)this)->f_004e;
      sfx_Register(((TakePlayer *)this)->assets,(char)((TakePlayer *)this)->arg1,
                   (char *)CONCAT22(this._2_2_,&((TakePlayer *)this)->arg2));
      if ((*local_12 == 'R') || (*local_12 == 'r')) {
        uVar14 = ((TakePlayer *)this)->arg1;
        local_6 = local_16 - 0x2c;
        local_a = (char *)CONCAT22(local_12._2_2_ +
                                   (-(uint)((char *)0xffd3 < (char *)local_12) & 0x6c),
                                   (char *)local_12 + 0x2c);
        if ((((TakePlayer *)this)->arg1 != 0) && (uVar14 < 0x11)) {
          pbVar2 = ((TakePlayer *)this)->argString + uVar14 * 0xe + 0x18;
          pbVar2[0] = 2;
          pbVar2[1] = 0;
          pbVar2[2] = 1;
          pbVar2[3] = 0;
          *(short *)(((TakePlayer *)this)->argString + uVar14 * 0xe + 0x1c) = sVar30;
          *(char **)(((TakePlayer *)this)->argString + uVar14 * 0xe + 0x1e) = local_a;
          *(ulong *)(((TakePlayer *)this)->argString + uVar14 * 0xe + 0x22) = local_6;
          break;
        }
      }
      else {
        uVar14 = ((TakePlayer *)this)->arg1;
        local_6 = CONCAT22(local_16._2_2_ - (uint)((uint)local_16 < 8),(uint)local_16 - 8);
        local_a = (char *)CONCAT22(local_12._2_2_ +
                                   (-(uint)((char *)0xfff7 < (char *)local_12) & 0x6c),
                                   (char *)local_12 + 8);
        if ((((TakePlayer *)this)->arg1 != 0) && (uVar14 < 0x11)) {
          pbVar2 = ((TakePlayer *)this)->argString + uVar14 * 0xe + 0x18;
          pbVar2[0] = 2;
          pbVar2[1] = 0;
          pbVar2[2] = 1;
          pbVar2[3] = 0;
          *(short *)(((TakePlayer *)this)->argString + uVar14 * 0xe + 0x1c) = sVar30;
          *(char **)(((TakePlayer *)this)->argString + uVar14 * 0xe + 0x1e) = local_a;
          *(ulong *)(((TakePlayer *)this)->argString + uVar14 * 0xe + 0x22) = local_6;
          break;
        }
      }
      if (DAT_1030_0274 != 0) {
        MESSAGEBOX(0x1010,0x2010,0x2c08,0x1010,0x24,0x10);
      }
    }
    break;
  case 0xa3:
    vet_SetBusyFlags(((Game *)((TakePlayer *)this)->engine)->vm,0,0xd);
    break;
  case 0xa4:
    uVar23 = 0x1008;
    take_ClearScene(((Game *)((TakePlayer *)this)->engine)->stage);
    sVar30 = 0;
    goto LAB_1010_17b4;
  default:
    uVar23 = 0x1010;
    if (DAT_1030_0274 == 0) {
      return 0;
    }
    uVar29 = 0x10;
    uVar27 = 0xa8;
LAB_1010_13e1:
    MESSAGEBOX(uVar23,0x2010,0x2c08,0x1010,uVar27,uVar29);
    return 0;
  case 0xb0:
  case 0xb6:
    take_Fade(((Game *)((TakePlayer *)this)->engine)->stage,((TakePlayer *)this)->arg1,
              ((TakePlayer *)this)->arg2);
    break;
  case 0xb1:
    if ((char)((TakePlayer *)this)->arg1 != '\0') {
      cVar8 = audio_LoadTrack(((TakePlayer *)this)->assets,
                              (undefined4 *)CONCAT22(unaff_SS,&local_16),
                              (undefined4 *)CONCAT22(unaff_SS,&local_12),
                              (undefined2 *)CONCAT13(uVar28,CONCAT12(uVar29,&local_e)),
                              (short *)CONCAT22(this._2_2_,&((TakePlayer *)this)->arg1));
      if (cVar8 != '\b') {
        return 1;
      }
      take_SetBackground(((Game *)((TakePlayer *)this)->engine)->stage,local_e);
    }
    break;
  case 0xb2:
    take_Wait(((Game *)((TakePlayer *)this)->engine)->stage,
              *(undefined4 *)&((TakePlayer *)this)->arg1);
    take_SetAnimRunning(((Game *)((TakePlayer *)this)->engine)->stage,1);
    if (((TakePlayer *)this)->musicPending != 0) {
      ref_SetFirst((void *)((TakePlayer *)this)->ref154,
                   (char)((ulong)((TakePlayer *)this)->ref154 >> 0x10),
                   (char)*(undefined4 *)&((TakePlayer *)this)->field_0x38,
                   (int)((ulong)*(undefined4 *)&((TakePlayer *)this)->field_0x38 >> 0x10));
      ((TakePlayer *)this)->musicPending = 0;
    }
    break;
  case 0xb3:
    if ((int)((TakePlayer *)this)->arg2 != 0) {
      puVar6 = (undefined2 *)
               ((int)*(undefined4 *)((Game *)((TakePlayer *)this)->engine)->hotspots + 0x18);
      (*(code *)*puVar6)();
      break;
    }
    sVar30 = ((TakePlayer *)this)->arg1;
LAB_1010_17b4:
    uVar24 = (undefined2)((ulong)((TakePlayer *)this)->engine >> 0x10);
    pGVar18 = (Game *)((TakePlayer *)this)->engine;
    pvVar7 = pGVar18->hotspots;
    puVar6 = (undefined2 *)((int)*(undefined4 *)pGVar18->hotspots + 0x1c);
    (*(code *)*puVar6)(uVar23,(char)pvVar7,(char)((ulong)pvVar7 >> 0x10),sVar30);
    break;
  case 0xb4:
    take_SetAnimRunning(((Game *)((TakePlayer *)this)->engine)->stage,0);
    break;
  case 0xb7:
    pbVar21 = ((TakePlayer *)this)->argString;
    uVar5 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->assets + 0x3ba);
    video_PlayAvi((int)uVar5,(int)((ulong)uVar5 >> 0x10),pbVar21,uVar27,(char)local_9a,unaff_SS);
    pcVar20 = local_9a;
    pcVar19 = (char *)0x39ac;
    uVar14 = 0xffff;
    do {
      if (uVar14 == 0) break;
      uVar14 = uVar14 - 1;
      pcVar1 = pcVar19;
      pcVar19 = pcVar19 + 1;
    } while (*pcVar1 != '\0');
    uVar14 = ~uVar14;
    pcVar19 = pcVar19 + -uVar14;
    iVar15 = -1;
    do {
      if (iVar15 == 0) break;
      iVar15 = iVar15 + -1;
      pcVar1 = pcVar20;
      pcVar20 = pcVar20 + 1;
    } while (*pcVar1 != '\0');
    pcVar20 = pcVar20 + -1;
    for (uVar16 = uVar14 >> 1; uVar16 != 0; uVar16 = uVar16 - 1) {
      pcVar3 = pcVar20;
      pcVar20 = pcVar20 + 2;
      pcVar1 = pcVar19;
      pcVar19 = pcVar19 + 2;
      *(undefined2 *)pcVar3 = *(undefined2 *)pcVar1;
    }
    for (uVar14 = (uint)((uVar14 & 1) != 0); uVar14 != 0; uVar14 = uVar14 - 1) {
      pcVar3 = pcVar20;
      pcVar20 = pcVar20 + 1;
      pcVar1 = pcVar19;
      pcVar19 = pcVar19 + 1;
      *pcVar3 = *pcVar1;
    }
    pcVar20 = local_9a;
    uVar14 = 0xffff;
    do {
      if (uVar14 == 0) break;
      uVar14 = uVar14 - 1;
      pbVar2 = pbVar21;
      pbVar21 = pbVar21 + 1;
    } while (*pbVar2 != 0);
    uVar14 = ~uVar14;
    pbVar21 = pbVar21 + -uVar14;
    iVar15 = -1;
    do {
      if (iVar15 == 0) break;
      iVar15 = iVar15 + -1;
      pcVar1 = pcVar20;
      pcVar20 = pcVar20 + 1;
    } while (*pcVar1 != '\0');
    pbVar22 = (byte *)(pcVar20 + -1);
    for (uVar16 = uVar14 >> 1; uVar16 != 0; uVar16 = uVar16 - 1) {
      pbVar4 = pbVar22;
      pbVar22 = pbVar22 + 2;
      pbVar2 = pbVar21;
      pbVar21 = pbVar21 + 2;
      *(undefined2 *)pbVar4 = *(undefined2 *)pbVar2;
    }
    for (uVar14 = (uint)((uVar14 & 1) != 0); uVar14 != 0; uVar14 = uVar14 - 1) {
      pbVar4 = pbVar22;
      pbVar22 = pbVar22 + 1;
      pbVar2 = pbVar21;
      pbVar21 = pbVar21 + 1;
      *pbVar4 = *pbVar2;
    }
    uVar23 = (undefined2)((ulong)((TakePlayer *)this)->engine >> 0x10);
    pGVar18 = (Game *)((TakePlayer *)this)->engine;
    pvVar7 = pGVar18->hotspots;
    puVar6 = (undefined2 *)((int)*(undefined4 *)pGVar18->hotspots + 0xac);
    (*(code *)*puVar6)(0x1010,(void *)pvVar7,(int)((ulong)pvVar7 >> 0x10),
                       ((TakePlayer *)this)->f_0044,
                       *(undefined2 *)((int)&((TakePlayer *)this)->arg2 + 2),
                       (int)((TakePlayer *)this)->arg2,(char)((TakePlayer *)this)->arg1,
                       (char)local_9a);
    break;
  case 0xc1:
    iVar15 = (int)((TakePlayer *)this)->arg2;
    lVar10 = (long)*(int *)((int)&((TakePlayer *)this)->arg2 + 2) << 10;
    lVar11 = (long)((TakePlayer *)this)->f_0044 << 10;
    lVar12 = (long)*(int *)((TakePlayer *)this)->argString << 10;
    lVar13 = (long)*(int *)(((TakePlayer *)this)->argString + 2) << 10;
    take_SetView(((Game *)((TakePlayer *)this)->engine)->stage,(long)((TakePlayer *)this)->f_004e,
                 (long)*(int *)(((TakePlayer *)this)->argString + 6) << 10,
                 (long)*(int *)(((TakePlayer *)this)->argString + 4) << 10,(int)lVar13,
                 (int)((ulong)lVar13 >> 0x10),(int)lVar12,(int)((ulong)lVar12 >> 0x10),(int)lVar11,
                 (int)((ulong)lVar11 >> 0x10),(int)lVar10,(int)((ulong)lVar10 >> 0x10),iVar15,
                 (char)((ulong)(long)iVar15 >> 0x10),(char)((TakePlayer *)this)->arg1,
                 ((TakePlayer *)this)->arg1 >> 0xf);
    break;
  case 0xc2:
    if ((char)((TakePlayer *)this)->arg1 != '\0') {
      cVar8 = audio_LoadTrack(((TakePlayer *)this)->assets,
                              (undefined4 *)CONCAT22(unaff_SS,&local_16),
                              (undefined4 *)CONCAT22(unaff_SS,&local_12),
                              (undefined2 *)CONCAT13(uVar28,CONCAT12(uVar29,&local_e)),
                              (short *)CONCAT22(this._2_2_,&((TakePlayer *)this)->arg1));
      if (cVar8 != '\b') {
        return 1;
      }
      take_SetSlotPack(((Game *)((TakePlayer *)this)->engine)->stage,local_e,
                       *(int *)(((TakePlayer *)this)->argString + 6));
      stage_SetSlotSequence
                (((Game *)((TakePlayer *)this)->engine)->stage,
                 (ulong)(uint)((TakePlayer *)this)->f_004e,
                 *(int *)(((TakePlayer *)this)->argString + 6));
    }
    break;
  case 0xc3:
    local_6 = 0;
    if ((*(byte *)&((TakePlayer *)this)->f_004e & 1) != 0) {
      local_6 = 0x1000;
    }
    if ((*(byte *)&((TakePlayer *)this)->f_004e & 2) != 0) {
      local_6 = local_6 | 0x2000;
    }
    iVar15 = ((TakePlayer *)this)->f_0044;
    take_SetSpritePath(((Game *)((TakePlayer *)this)->engine)->stage,(uint)local_6,
                       *(long *)(((TakePlayer *)this)->argString + 4),
                       *(undefined2 *)(((TakePlayer *)this)->argString + 2),
                       (long)*(int *)((TakePlayer *)this)->argString,
                       CONCAT13((char)((ulong)(long)iVar15 >> 0x18),
                                CONCAT12((char)((ulong)(long)iVar15 >> 0x10),iVar15)),
                       ((TakePlayer *)this)->arg1);
    take_SetSpritePosition
              (((Game *)((TakePlayer *)this)->engine)->stage,
               *(undefined2 *)((int)&((TakePlayer *)this)->arg2 + 2),(int)((TakePlayer *)this)->arg2
               ,((TakePlayer *)this)->arg1);
    iVar15 = ((TakePlayer *)this)->arg1;
    iVar9 = take_IsSlotUsedLater(this,(int)((TakePlayer *)this)->arg2,iVar15,unaff_SI);
    if (iVar9 != 0) {
      take_SetSlotPack(((Game *)((TakePlayer *)this)->engine)->stage,0,iVar15);
    }
  }
  uVar23 = take_ParseStatement(this);
  if (((TakePlayer *)this)->moreStatements != 0) {
    if ((char)((TakePlayer *)this)->f_005c != '\x02') {
      uVar5 = *(undefined4 *)&((Game *)((TakePlayer *)this)->engine)->field_0x18;
      dat_Close((char)uVar5,(int)((ulong)uVar5 >> 0x10));
    }
    vet_SetBusyFlags(((Game *)((TakePlayer *)this)->engine)->vm,0,0xd);
  }
  return uVar23;
}



// ==== 1010:1b74  take_PrefetchAssets ====

/* [take] parses the whole take preloading Audio/Sfx/Back/Cel files (by statement time) then rewinds
   readPtr to data+8 */

undefined2 __stdcall16far take_PrefetchAssets(TakePlayer *this,undefined2 param_2)

{
  byte bVar1;
  uint uVar2;
  int iVar3;
  long *plVar4;
  
LAB_1010_1b7c:
  do {
    iVar3 = take_ParseStatement(this);
    if (iVar3 == 0) {
      if (((TakePlayer *)this)->moreStatements == 0) {
        return 0;
      }
      ((TakePlayer *)this)->moreStatements = 0;
      uVar2 = ((TakePlayer *)this)->f_002a;
      iVar3 = *(int *)&((TakePlayer *)this)->field_0x2c;
      *(uint *)&((TakePlayer *)this)->readPtr = uVar2 + 8;
      *(int *)((int)&((TakePlayer *)this)->readPtr + 2) = iVar3 + (-(uint)(0xfff7 < uVar2) & 0x6c);
      return 1;
    }
    bVar1 = ((TakePlayer *)this)->opcode;
    if (bVar1 == 0xa1) goto LAB_1010_1ba8;
    if (bVar1 == 0xa2) goto LAB_1010_1baf;
  } while (((bVar1 != 0xb1) && (bVar1 != 0xc2)) || ((char)((TakePlayer *)this)->arg1 == '\0'));
  plVar4 = (long *)&((TakePlayer *)this)->arg1;
  goto LAB_1010_1bbe;
LAB_1010_1ba8:
  if ((uint)((TakePlayer *)this)->arg1 < 4) {
LAB_1010_1baf:
    if ((char)((TakePlayer *)this)->arg2 != '\0') {
      plVar4 = &((TakePlayer *)this)->arg2;
LAB_1010_1bbe:
      assetmgr_LoadAsset72c2
                (((TakePlayer *)this)->assets,*(undefined4 *)&((TakePlayer *)this)->field_0x38,
                 (char *)CONCAT22(this._2_2_,plVar4));
    }
  }
  goto LAB_1010_1b7c;
}



// ==== 1010:1c26  FUN_1010_1c26 ====

undefined2 __stdcall16far FUN_1010_1c26(int param_1,undefined2 param_2)

{
  undefined4 uVar1;
  uint uVar2;
  
  uVar2 = vet_GetBusyFlags((VetVM *)*(undefined4 *)((int)*(undefined4 *)(param_1 + 0x14c) + 0x20));
  if ((uVar2 & 1) != 0) {
    audio_StopChannel((AudioMgr *)*(undefined4 *)((int)*(undefined4 *)(param_1 + 0x14c) + 0x1c),0);
    audio_StopChannel((AudioMgr *)*(undefined4 *)((int)*(undefined4 *)(param_1 + 0x14c) + 0x1c),1);
  }
  DAT_1030_059a = 0;
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 0x14c) + 0x14);
  *(undefined2 *)((int)uVar1 + 400) = 0;
  return 1;
}



// ==== 1010:1c8c  take_JumpToTake ====

/* [take] used by PATHDLG; take_LoadTake by name */

undefined2 __stdcall16far take_JumpToTake(TakePlayer *this,char *param_2)

{
  char *pcVar1;
  char *pcVar2;
  undefined4 uVar3;
  void *pvVar4;
  undefined2 *puVar5;
  int iVar6;
  uint uVar7;
  uint uVar8;
  undefined4 *puVar9;
  Game *pGVar10;
  char *pcVar11;
  char *pcVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined1 local_8 [4];
  char local_4;
  char local_3;
  
  puVar9 = (undefined4 *)&((TakePlayer *)this)->field_0x72;
  iVar6 = 0x10;
  do {
    *puVar9 = 0;
    puVar9 = (undefined4 *)((int)puVar9 + 0xe);
    iVar6 = iVar6 + -1;
  } while (iVar6 != 0);
  ((TakePlayer *)this)->channelMask = 0;
  ((TakePlayer *)this)->readPtr = *(void **)&((TakePlayer *)this)->f_002a;
  (&((TakePlayer *)this)->f_0032)[0] = 0;
  (&((TakePlayer *)this)->f_0032)[1] = 0;
  ((TakePlayer *)this)->moreStatements = 0;
  (&((TakePlayer *)this)->f_002a)[0] = 0;
  (&((TakePlayer *)this)->f_002a)[1] = 0;
  *(undefined2 *)&DAT_1030_059a = 1;
  pcVar12 = &((TakePlayer *)this)->field_0x5e;
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  uVar7 = 0xffff;
  pcVar11 = (char *)param_2;
  do {
    if (uVar7 == 0) break;
    uVar7 = uVar7 - 1;
    pcVar1 = pcVar11;
    pcVar11 = pcVar11 + 1;
  } while (*pcVar1 != '\0');
  uVar7 = ~uVar7;
  pcVar11 = pcVar11 + -uVar7;
  for (uVar8 = uVar7 >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
    pcVar2 = pcVar12;
    pcVar12 = pcVar12 + 2;
    pcVar1 = pcVar11;
    pcVar11 = pcVar11 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
    pcVar2 = pcVar12;
    pcVar12 = pcVar12 + 1;
    pcVar1 = pcVar11;
    pcVar11 = pcVar11 + 1;
    *pcVar2 = *pcVar1;
  }
  uVar3 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->assets + 0x3ba);
  local_3 = path_Resolve((int)uVar3,(int)((ulong)uVar3 >> 0x10),(char *)param_2,
                         (char)((ulong)param_2 >> 0x10));
  local_4 = take_LoadTake(((TakePlayer *)this)->assets,
                          (char *)CONCAT13((char)((ulong)this >> 0x18),
                                           CONCAT12((char)((ulong)this >> 0x10),
                                                    &((TakePlayer *)this)->field_0x5e)));
  if (local_4 == '\x06') {
    take_SetLoaded(((TakePlayer *)this)->assets,2);
    *(undefined1 *)((int)&((TakePlayer *)this)->f_005c + 1) = 0;
    timer_Update((Game *)((TakePlayer *)this)->engine,
                 (int)((ulong)((TakePlayer *)this)->engine >> 0x10),local_8,(char)unaff_SS);
    ref_SetSecond((void *)((TakePlayer *)this)->ref154,
                  (int)((ulong)((TakePlayer *)this)->ref154 >> 0x10),local_8._0_2_,local_8[2]);
    ((TakePlayer *)this)->moreStatements = 1;
    *(undefined1 *)&((TakePlayer *)this)->f_017e = 0;
  }
  else if (local_4 != '\0') {
    if (local_3 == '\x05') {
      ((TakePlayer *)this)->channelMask = 1;
    }
    *(undefined1 *)((int)&((TakePlayer *)this)->f_005c + 1) = 1;
    uVar13 = (undefined2)((ulong)((TakePlayer *)this)->engine >> 0x10);
    pGVar10 = (Game *)((TakePlayer *)this)->engine;
    pvVar4 = pGVar10->hotspots;
    puVar5 = (undefined2 *)((int)*(undefined4 *)pGVar10->hotspots + 0xa4);
    (*(code *)*puVar5)(0x1010,(void *)pvVar4,(char)((ulong)pvVar4 >> 0x10));
    return 1;
  }
  return 0;
}



// ==== 1010:1dc8  FUN_1010_1dc8 ====

undefined2 __stdcall16far
FUN_1010_1dc8(undefined2 param_1,undefined2 param_2,char *param_3,char *param_4,undefined2 param_5,
             int param_6)

{
  char *pcVar1;
  char *pcVar2;
  undefined2 uVar3;
  uint uVar4;
  uint uVar5;
  char *pcVar6;
  char *pcVar7;
  undefined2 unaff_SS;
  char local_108 [256];
  int local_8;
  char *local_6;
  int iVar8;
  
  local_8 = 0;
  iVar8 = 0;
  do {
    uVar4 = 0xffff;
    pcVar7 = param_4;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
    } while (*pcVar1 != '\0');
    if (((int)(~uVar4 - 1) <= local_8) || (param_6 <= iVar8)) break;
    if (param_4[local_8] == '\n') {
      iVar8 = iVar8 + 1;
    }
    local_8 = local_8 + 1;
  } while( true );
  uVar4 = 0xffff;
  uVar3 = 0;
  pcVar7 = param_4;
  do {
    if (uVar4 == 0) break;
    uVar4 = uVar4 - 1;
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 1;
  } while (*pcVar1 != '\0');
  if (~uVar4 - 1 != local_8) {
    if (param_4[local_8] == '\r') {
      local_8 = local_8 + 1;
    }
    param_4 = param_4 + local_8;
    pcVar7 = local_108;
    uVar4 = 0xffff;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      pcVar1 = param_4;
      param_4 = param_4 + 1;
    } while (*pcVar1 != '\0');
    uVar4 = ~uVar4;
    param_4 = param_4 + -uVar4;
    for (uVar5 = uVar4 >> 1; uVar5 != 0; uVar5 = uVar5 - 1) {
      pcVar2 = pcVar7;
      pcVar7 = pcVar7 + 2;
      pcVar1 = param_4;
      param_4 = param_4 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
      pcVar2 = pcVar7;
      pcVar7 = pcVar7 + 1;
      pcVar1 = param_4;
      param_4 = param_4 + 1;
      *pcVar2 = *pcVar1;
    }
    local_6 = local_108;
    while (local_108[0] != '\0') {
      if ((*local_6 == '\n') || (*local_6 == '\r')) {
        *local_6 = '\0';
        break;
      }
      local_6 = local_6 + 1;
      local_108[0] = *local_6;
    }
    pcVar7 = local_108;
    uVar3 = (undefined2)((ulong)param_3 >> 0x10);
    pcVar6 = (char *)param_3;
    uVar4 = 0xffff;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
    } while (*pcVar1 != '\0');
    uVar4 = ~uVar4;
    pcVar7 = pcVar7 + -uVar4;
    for (uVar5 = uVar4 >> 1; uVar5 != 0; uVar5 = uVar5 - 1) {
      pcVar2 = pcVar6;
      pcVar6 = pcVar6 + 2;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
      pcVar2 = pcVar6;
      pcVar6 = pcVar6 + 1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
      *pcVar2 = *pcVar1;
    }
    uVar3 = 1;
  }
  return uVar3;
}



// ==== 1010:1eac  FUN_1010_1eac ====

undefined2 __stdcall16far FUN_1010_1eac(undefined4 param_1,undefined4 param_2)

{
  char *pcVar1;
  char *pcVar2;
  undefined4 uVar3;
  undefined2 *puVar4;
  undefined1 uVar5;
  int iVar6;
  char *pcVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  undefined4 *puVar11;
  char *pcVar12;
  char *pcVar13;
  char *pcVar14;
  undefined2 uVar15;
  int unaff_SS;
  char local_15a [256];
  char local_5a [70];
  undefined1 local_14 [4];
  undefined2 local_10;
  int local_e;
  undefined4 local_c;
  uint local_8;
  char *local_6;
  byte bVar16;
  
  local_10 = 0;
  puVar11 = (undefined4 *)((int)param_1 + 0x72);
  iVar8 = 0x10;
  do {
    *puVar11 = 0;
    puVar11 = (undefined4 *)((int)puVar11 + 0xe);
    iVar8 = iVar8 + -1;
  } while (iVar8 != 0);
  local_e = 0;
LAB_1010_237f:
  do {
    while( true ) {
      iVar8 = local_e;
      local_e = local_e + 1;
      iVar8 = FUN_1010_1dc8((int)param_1,param_1._2_2_,local_5a,unaff_SS,(int)param_2,
                            (int)((ulong)param_2 >> 0x10),iVar8);
      if (iVar8 == 0) {
        return local_10;
      }
      uVar3 = *(undefined4 *)((int)*(undefined4 *)((int)param_1 + 0x150) + 0x3ba);
      uVar5 = path_Resolve((int)uVar3,(int)((ulong)uVar3 >> 0x10),local_5a,unaff_SS);
      _local_6 = (char *)CONCAT13(uVar5,_local_6);
      timer_Update((int)*(undefined4 *)((int)param_1 + 0x14c),
                   (int)((ulong)*(undefined4 *)((int)param_1 + 0x14c) >> 0x10),local_14,unaff_SS);
      local_c = ref_SwapSecond((int)*(undefined4 *)((int)param_1 + 0x154),
                               (int)((ulong)*(undefined4 *)((int)param_1 + 0x154) >> 0x10),
                               local_14._0_2_,local_14._2_2_);
      pcVar1 = _local_6;
      iVar8 = (int)((ulong)local_c >> 0x10);
      bVar16 = (byte)((ulong)_local_6 >> 0x18);
      _local_6 = pcVar1;
      if (bVar16 != 7) break;
      FUN_1010_3152((int)*(undefined4 *)((int)param_1 + 0x150),
                    (int)((ulong)*(undefined4 *)((int)param_1 + 0x150) >> 0x10),local_5a,unaff_SS,
                    local_15a,unaff_SS);
      uVar15 = (undefined2)((ulong)*(undefined4 *)((int)param_1 + 0x14c) >> 0x10);
      iVar8 = (int)*(undefined4 *)((int)param_1 + 0x14c);
      uVar3 = *(undefined4 *)(iVar8 + 0x14);
      puVar4 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)(iVar8 + 0x14) + 0x20);
      (*(code *)*puVar4)(0x1010,(int)uVar3,(int)((ulong)uVar3 >> 0x10),local_15a);
      uVar15 = (undefined2)((ulong)*(undefined4 *)((int)param_1 + 0x14c) >> 0x10);
      iVar8 = (int)*(undefined4 *)((int)param_1 + 0x14c);
      uVar3 = *(undefined4 *)(iVar8 + 0x14);
      puVar4 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)(iVar8 + 0x14) + 0x24);
      (*(code *)*puVar4)(0x1010,(int)uVar3,(int)((ulong)uVar3 >> 0x10),6);
    }
    if (7 < bVar16) {
LAB_1010_1f4a:
      if (*(int *)&DAT_1030_0274 != 0) {
        MESSAGEBOX(0x1010,0x2010,0x2cb8,0x1010,0x2ce2,0x1010);
      }
      *(undefined2 *)((int)param_1 + 0x36) = 1;
      return local_10;
    }
    if (bVar16 == 0) goto LAB_1010_1f74;
    if (bVar16 != 1) goto LAB_1010_1f4a;
    iVar6 = _fstrrchr(local_5a);
    local_8 = (uint)(iVar8 != 0 || iVar6 != 0);
    if (local_8 == 0) {
      local_6 = local_5a;
      iVar6 = unaff_SS;
    }
    else {
      local_6 = (char *)(iVar6 + 1);
      iVar6 = iVar8;
    }
    pcVar12 = (char *)((int)param_1 + 0x170);
    uVar9 = 0xffff;
    pcVar13 = local_6;
    do {
      if (uVar9 == 0) break;
      uVar9 = uVar9 - 1;
      pcVar1 = pcVar13;
      pcVar13 = pcVar13 + 1;
    } while (*pcVar1 != '\0');
    uVar9 = ~uVar9;
    pcVar13 = pcVar13 + -uVar9;
    for (uVar10 = uVar9 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 2;
      pcVar1 = pcVar13;
      pcVar13 = pcVar13 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 1;
      pcVar1 = pcVar13;
      pcVar13 = pcVar13 + 1;
      *pcVar2 = *pcVar1;
    }
    if (local_8 == 0) {
      iVar6 = 0x1008;
      pcVar13 = (char *)0x3604;
    }
    else {
      local_6[-1] = '\0';
      pcVar13 = local_5a;
      iVar6 = unaff_SS;
    }
    FUN_1010_31a4((int)*(undefined4 *)((int)param_1 + 0x150),
                  (int)((ulong)*(undefined4 *)((int)param_1 + 0x150) >> 0x10),pcVar13,iVar6);
    pcVar7 = (char *)((int)param_1 + 0x170);
    uVar3 = *(undefined4 *)((int)*(undefined4 *)((int)param_1 + 0x150) + 0x3ba);
    video_PlayAvi((int)uVar3,(int)((ulong)uVar3 >> 0x10),pcVar7,param_1._2_2_,local_15a,unaff_SS);
    pcVar13 = local_15a;
    pcVar14 = (char *)0x39ac;
    uVar9 = 0xffff;
    pcVar12 = pcVar14;
    do {
      if (uVar9 == 0) break;
      uVar9 = uVar9 - 1;
      pcVar1 = pcVar12;
      pcVar12 = pcVar12 + 1;
    } while (*pcVar1 != '\0');
    uVar9 = ~uVar9;
    pcVar12 = pcVar12 + -uVar9;
    iVar6 = -1;
    do {
      if (iVar6 == 0) break;
      iVar6 = iVar6 + -1;
      pcVar1 = pcVar13;
      pcVar13 = pcVar13 + 1;
    } while (*pcVar1 != '\0');
    pcVar13 = pcVar13 + -1;
    for (uVar10 = uVar9 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
      pcVar2 = pcVar13;
      pcVar13 = pcVar13 + 2;
      pcVar1 = pcVar12;
      pcVar12 = pcVar12 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
      pcVar2 = pcVar13;
      pcVar13 = pcVar13 + 1;
      pcVar1 = pcVar12;
      pcVar12 = pcVar12 + 1;
      *pcVar2 = *pcVar1;
    }
    pcVar13 = local_15a;
    uVar9 = 0xffff;
    do {
      if (uVar9 == 0) break;
      uVar9 = uVar9 - 1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
    } while (*pcVar1 != '\0');
    uVar9 = ~uVar9;
    pcVar7 = pcVar7 + -uVar9;
    iVar6 = -1;
    do {
      if (iVar6 == 0) break;
      iVar6 = iVar6 + -1;
      pcVar1 = pcVar13;
      pcVar13 = pcVar13 + 1;
    } while (*pcVar1 != '\0');
    pcVar13 = pcVar13 + -1;
    for (uVar10 = uVar9 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
      pcVar2 = pcVar13;
      pcVar13 = pcVar13 + 2;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
      pcVar2 = pcVar13;
      pcVar13 = pcVar13 + 1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
      *pcVar2 = *pcVar1;
    }
    iVar6 = _stat(local_15a);
    iVar8 = 0;
    if (iVar6 != 0) {
      pcVar12 = (char *)((int)param_1 + 0x170);
      pcVar13 = (char *)0x2cd6;
      uVar9 = 0xffff;
      do {
        if (uVar9 == 0) break;
        uVar9 = uVar9 - 1;
        pcVar1 = pcVar13;
        pcVar13 = pcVar13 + 1;
      } while (*pcVar1 != '\0');
      uVar9 = ~uVar9;
      pcVar13 = pcVar13 + -uVar9;
      pcVar7 = pcVar12;
      for (uVar10 = uVar9 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
        pcVar2 = pcVar7;
        pcVar7 = pcVar7 + 2;
        pcVar1 = pcVar13;
        pcVar13 = pcVar13 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
        pcVar2 = pcVar7;
        pcVar7 = pcVar7 + 1;
        pcVar1 = pcVar13;
        pcVar13 = pcVar13 + 1;
        *pcVar2 = *pcVar1;
      }
      uVar3 = *(undefined4 *)((int)*(undefined4 *)((int)param_1 + 0x150) + 0x3ba);
      video_PlayAvi((int)uVar3,(int)((ulong)uVar3 >> 0x10),pcVar12,param_1._2_2_,local_15a,unaff_SS)
      ;
      pcVar13 = local_15a;
      uVar9 = 0xffff;
      do {
        if (uVar9 == 0) break;
        uVar9 = uVar9 - 1;
        pcVar1 = pcVar14;
        pcVar14 = pcVar14 + 1;
      } while (*pcVar1 != '\0');
      uVar9 = ~uVar9;
      pcVar14 = pcVar14 + -uVar9;
      iVar8 = -1;
      do {
        if (iVar8 == 0) break;
        iVar8 = iVar8 + -1;
        pcVar1 = pcVar13;
        pcVar13 = pcVar13 + 1;
      } while (*pcVar1 != '\0');
      pcVar13 = pcVar13 + -1;
      for (uVar10 = uVar9 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
        pcVar2 = pcVar13;
        pcVar13 = pcVar13 + 2;
        pcVar1 = pcVar14;
        pcVar14 = pcVar14 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
        pcVar2 = pcVar13;
        pcVar13 = pcVar13 + 1;
        pcVar1 = pcVar14;
        pcVar14 = pcVar14 + 1;
        *pcVar2 = *pcVar1;
      }
      pcVar13 = local_15a;
      uVar9 = 0xffff;
      do {
        if (uVar9 == 0) break;
        uVar9 = uVar9 - 1;
        pcVar1 = pcVar12;
        pcVar12 = pcVar12 + 1;
      } while (*pcVar1 != '\0');
      uVar9 = ~uVar9;
      pcVar12 = pcVar12 + -uVar9;
      iVar8 = -1;
      do {
        if (iVar8 == 0) break;
        iVar8 = iVar8 + -1;
        pcVar1 = pcVar13;
        pcVar13 = pcVar13 + 1;
      } while (*pcVar1 != '\0');
      pcVar13 = pcVar13 + -1;
      for (uVar10 = uVar9 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
        pcVar2 = pcVar13;
        pcVar13 = pcVar13 + 2;
        pcVar1 = pcVar12;
        pcVar12 = pcVar12 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
        pcVar2 = pcVar13;
        pcVar13 = pcVar13 + 1;
        pcVar1 = pcVar12;
        pcVar12 = pcVar12 + 1;
        *pcVar2 = *pcVar1;
      }
      iVar8 = _stat(local_15a);
      _local_6 = (char *)CONCAT22(iVar8,local_6);
    }
  } while (iVar8 != 0);
  assetmgr_LoadAsset72c2
            ((TakePlayer *)*(undefined4 *)((int)param_1 + 0x150),local_c,
             (char *)CONCAT22(param_1._2_2_,(char *)((int)param_1 + 0x170)));
  *(undefined2 *)((int)param_1 + 0x36) = 0;
  *(byte *)((int)param_1 + 0x17e) = *(byte *)((int)param_1 + 0x17e) | 1;
  uVar9 = 8;
  goto LAB_1010_20e7;
LAB_1010_1f74:
  iVar6 = _fstrrchr(local_5a);
  local_8 = (uint)(iVar8 != 0 || iVar6 != 0);
  if (local_8 == 0) {
    _local_6 = (char *)CONCAT22(unaff_SS,local_5a);
  }
  else {
    _local_6 = (char *)CONCAT22(iVar8,(char *)(iVar6 + 1));
  }
  pcVar12 = (char *)((int)param_1 + 0x15e);
  uVar15 = (undefined2)((ulong)_local_6 >> 0x10);
  uVar9 = 0xffff;
  pcVar13 = (char *)_local_6;
  do {
    if (uVar9 == 0) break;
    uVar9 = uVar9 - 1;
    pcVar1 = pcVar13;
    pcVar13 = pcVar13 + 1;
  } while (*pcVar1 != '\0');
  uVar9 = ~uVar9;
  pcVar13 = pcVar13 + -uVar9;
  for (uVar10 = uVar9 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
    pcVar2 = pcVar12;
    pcVar12 = pcVar12 + 2;
    pcVar1 = pcVar13;
    pcVar13 = pcVar13 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
    pcVar2 = pcVar12;
    pcVar12 = pcVar12 + 1;
    pcVar1 = pcVar13;
    pcVar13 = pcVar13 + 1;
    *pcVar2 = *pcVar1;
  }
  if (local_8 == 0) {
    iVar8 = 0x1008;
    pcVar13 = (char *)0x3604;
  }
  else {
    ((char *)_local_6)[-1] = '\0';
    pcVar13 = local_5a;
    iVar8 = unaff_SS;
  }
  dlg_SetPathA((int)*(undefined4 *)((int)param_1 + 0x150),
               (int)((ulong)*(undefined4 *)((int)param_1 + 0x150) >> 0x10),pcVar13,iVar8);
  pcVar7 = (char *)((int)param_1 + 0x15e);
  uVar3 = *(undefined4 *)((int)*(undefined4 *)((int)param_1 + 0x150) + 0x3ba);
  video_PlayAvi((int)uVar3,(int)((ulong)uVar3 >> 0x10),pcVar7,param_1._2_2_,local_15a,unaff_SS);
  pcVar13 = local_15a;
  pcVar12 = (char *)0x39ac;
  uVar9 = 0xffff;
  do {
    if (uVar9 == 0) break;
    uVar9 = uVar9 - 1;
    pcVar1 = pcVar12;
    pcVar12 = pcVar12 + 1;
  } while (*pcVar1 != '\0');
  uVar9 = ~uVar9;
  pcVar12 = pcVar12 + -uVar9;
  iVar8 = -1;
  do {
    if (iVar8 == 0) break;
    iVar8 = iVar8 + -1;
    pcVar1 = pcVar13;
    pcVar13 = pcVar13 + 1;
  } while (*pcVar1 != '\0');
  pcVar13 = pcVar13 + -1;
  for (uVar10 = uVar9 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
    pcVar2 = pcVar13;
    pcVar13 = pcVar13 + 2;
    pcVar1 = pcVar12;
    pcVar12 = pcVar12 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
    pcVar2 = pcVar13;
    pcVar13 = pcVar13 + 1;
    pcVar1 = pcVar12;
    pcVar12 = pcVar12 + 1;
    *pcVar2 = *pcVar1;
  }
  pcVar13 = local_15a;
  uVar9 = 0xffff;
  do {
    if (uVar9 == 0) break;
    uVar9 = uVar9 - 1;
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 1;
  } while (*pcVar1 != '\0');
  uVar9 = ~uVar9;
  pcVar7 = pcVar7 + -uVar9;
  iVar8 = -1;
  do {
    if (iVar8 == 0) break;
    iVar8 = iVar8 + -1;
    pcVar1 = pcVar13;
    pcVar13 = pcVar13 + 1;
  } while (*pcVar1 != '\0');
  pcVar13 = pcVar13 + -1;
  for (uVar10 = uVar9 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
    pcVar2 = pcVar13;
    pcVar13 = pcVar13 + 2;
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
    pcVar2 = pcVar13;
    pcVar13 = pcVar13 + 1;
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 1;
    *pcVar2 = *pcVar1;
  }
  iVar8 = _stat(local_15a);
  if (iVar8 == 0) {
    *(undefined2 *)((int)param_1 + 0x15c) = 1;
    *(undefined2 *)((int)param_1 + 0x16c) = 8;
    *(undefined2 *)((int)param_1 + 0x16e) = 0;
    assetmgr_LoadAsset72c2
              ((TakePlayer *)*(undefined4 *)((int)param_1 + 0x150),local_c,
               (char *)CONCAT22(param_1._2_2_,(char *)((int)param_1 + 0x15e)));
    *(undefined2 *)((int)param_1 + 0x36) = 0;
    *(byte *)((int)param_1 + 0x17e) = *(byte *)((int)param_1 + 0x17e) | 2;
    uVar9 = 4;
LAB_1010_20e7:
    vet_SetBusyFlags((VetVM *)*(undefined4 *)((int)*(undefined4 *)((int)param_1 + 0x14c) + 0x20),1,
                     uVar9);
    *(undefined2 *)&DAT_1030_059a = 1;
    local_10 = 1;
  }
  goto LAB_1010_237f;
}



// ==== 1010:23a6  dat_GetByte5d ====

/* [dat]  */

undefined1 __stdcall16far dat_GetByte5d(undefined4 param_1)

{
  return *(undefined1 *)((int)param_1 + 0x5d);
}



// ==== 1010:23b4  app_RestartGame ====

/* [app] ClearScene + SetAnimRunning (inferred) */

undefined2 __stdcall16far app_RestartGame(int param_1,undefined2 param_2,char param_3)

{
  undefined4 uVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined1 extraout_AH;
  undefined2 uVar4;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  long local_6;
  
  *(char *)(param_1 + 0x5c) = param_3;
  if (param_3 == '\0') {
    timer_Update((int)*(undefined4 *)(param_1 + 0x14c),
                 (int)((ulong)*(undefined4 *)(param_1 + 0x14c) >> 0x10),&local_6,unaff_SS);
    take_ClearScene((Stage *)*(undefined4 *)((int)*(undefined4 *)(param_1 + 0x14c) + 4));
    take_SetAnimRunning((Stage *)*(undefined4 *)((int)*(undefined4 *)(param_1 + 0x14c) + 4),1);
    do {
      unaff_CS = 0x1008;
      iVar3 = engine_FrameUpdate((Stage *)*(undefined4 *)((int)*(undefined4 *)(param_1 + 0x14c) + 4)
                                 ,local_6);
    } while (iVar3 == 1);
  }
  uVar4 = (undefined2)((ulong)*(undefined4 *)(param_1 + 0x14c) >> 0x10);
  iVar3 = (int)*(undefined4 *)(param_1 + 0x14c);
  uVar1 = *(undefined4 *)(iVar3 + 0x14);
  puVar2 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)(iVar3 + 0x14) + 0x1c);
  (*(code *)*puVar2)(unaff_CS,(int)uVar1,(int)((ulong)uVar1 >> 0x10),0);
  wave_Stop((WavePlayer *)*(undefined4 *)((int)*(undefined4 *)(param_1 + 0x14c) + 0x1c));
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 0x14c) + 0x18);
  dat_Close((int)uVar1,(int)((ulong)uVar1 >> 0x10));
  asset_UnlockData(*(undefined4 *)(param_1 + 0x150),0,0);
  return CONCAT11(extraout_AH,*(undefined1 *)(param_1 + 0x5c));
}



// ==== 1010:2478  dat_GetByte5c ====

/* [dat]  */

undefined1 __stdcall16far dat_GetByte5c(undefined4 param_1)

{
  return *(undefined1 *)((int)param_1 + 0x5c);
}



// ==== 1010:2486  game_ProcessStep ====

/* [game] per-tick TAKE driver: on load -> readPtr=data+8; prefetch; parse first; reset 60 Hz clock.
   Then take_ExecuteStatement(elapsed) */

int __stdcall16far game_ProcessStep(TakePlayer *this,undefined2 param_2,long param_3)

{
  undefined4 uVar1;
  char cVar2;
  undefined2 unaff_SI;
  int iVar3;
  undefined2 unaff_SS;
  undefined2 in_stack_0000000a;
  undefined1 uVar4;
  undefined4 local_a;
  undefined4 local_6;
  
  iVar3 = 1;
  cVar2 = take_GetLoaded(((TakePlayer *)this)->assets);
  if (cVar2 == '\0') {
    return 0;
  }
  if (cVar2 == '\x01') {
    return 0;
  }
  if (cVar2 == '\x04') {
    return 1;
  }
  if (((TakePlayer *)this)->moreStatements != 0) {
    return 0;
  }
  local_6._3_1_ = cVar2;
  if (_param_2 == 0) {
    _param_2 = timer_Ticks60((void *)((TakePlayer *)this)->ref154,
                             (char)((ulong)((TakePlayer *)this)->ref154 >> 0x10));
  }
  uVar4 = (undefined1)((ulong)_param_2 >> 0x10);
  if ((*(char *)((int)&((TakePlayer *)this)->f_005c + 1) != '\x01') ||
     (*(long *)&((TakePlayer *)this)->f_002a != 0)) {
    local_6 = ref_SwapSecond((void *)((TakePlayer *)this)->ref154,
                             (int)((ulong)((TakePlayer *)this)->ref154 >> 0x10),(int)_param_2,uVar4)
    ;
    if (*(char *)((int)&((TakePlayer *)this)->f_005c + 1) == '\x01') {
      uVar1 = local_6;
      if ((char)((TakePlayer *)this)->f_005c == '\x01') {
        iVar3 = vet_GetBusyFlags(((Game *)((TakePlayer *)this)->engine)->vm);
        uVar1 = local_6;
        if (iVar3 == 0) {
          return 1;
        }
      }
      local_6._2_2_ = (int)((ulong)uVar1 >> 0x10);
      local_6._0_2_ = (uint)uVar1;
      iVar3 = take_ExecuteStatement(this,(uint)local_6,local_6._2_2_);
      local_6 = uVar1;
    }
    else if (*(char *)((int)&((TakePlayer *)this)->f_005c + 1) == '\0') {
      iVar3 = ExecuteNextVepCmnd(this);
    }
    if (iVar3 == 0) {
      if (DAT_1030_0274 != 0) {
        MESSAGEBOX(0x1010,0x2010,0x2cb8,0x1010,0x2cfe,0x1010);
      }
      ((TakePlayer *)this)->moreStatements = 1;
    }
    return iVar3;
  }
  if (local_6._3_1_ != '\x05') {
    return 0;
  }
  iVar3 = assetmgr_GetCurrentBuffer
                    (((TakePlayer *)this)->assets,
                     (undefined4 *)CONCAT22(this._2_2_,&((TakePlayer *)this)->f_0032),
                     (undefined4 *)
                     CONCAT13((char)((uint)unaff_SS >> 8),CONCAT12((char)unaff_SS,&local_a)));
  if (iVar3 == 0) {
    return 0;
  }
  *(undefined4 *)&((TakePlayer *)this)->f_002a = local_a;
  *(uint *)&((TakePlayer *)this)->readPtr = (uint)local_a + 8;
  *(int *)((int)&((TakePlayer *)this)->readPtr + 2) =
       local_a._2_2_ + (-(uint)(0xfff7 < (uint)local_a) & 0x6c);
  ((TakePlayer *)this)->moreStatements = 0;
  assetmgr_UpdateLoads(((TakePlayer *)this)->assets,unaff_SI);
  assetmgr_PurgeFlagged(((TakePlayer *)this)->assets,unaff_SI);
  take_ClearCueList(((TakePlayer *)this)->assets,unaff_SI);
  take_PrefetchAssets(this,unaff_SI);
  take_ParseStatement(this);
  ref_SetSecond((void *)((TakePlayer *)this)->ref154,
                (int)((ulong)((TakePlayer *)this)->ref154 >> 0x10),(int)_param_2,uVar4);
  take_ProcessCueList(((TakePlayer *)this)->assets);
  take_SetLoaded(((TakePlayer *)this)->assets,2);
  return 1;
}



// ==== 1010:2642  Object_DeletingDtor ====

/* [class] vtable 1010:2d12 (common base class) */

undefined2 * __stdcall16far Object_DeletingDtor(undefined2 *param_1,undefined2 param_2,byte param_3)

{
  *param_1 = 0x2d12;
  param_1[1] = 0x1010;
  if ((param_3 & 1) != 0) {
    operator_delete(param_1,param_2);
  }
  return (undefined2 *)CONCAT22(param_2,param_1);
}



// ==== 1010:2674  FUN_1010_2674 ====

undefined2 * __stdcall16far FUN_1010_2674(undefined2 *param_1,undefined2 param_2,byte param_3)

{
  *param_1 = 0x2d12;
  param_1[1] = 0x1010;
  if ((param_3 & 1) != 0) {
    operator_delete(param_1,param_2);
  }
  return (undefined2 *)CONCAT22(param_2,param_1);
}



// ==== 1010:2d1a  take_Player_ctor ====

/* [take] vtable 1010:72be; default path "c:\working" */

undefined2 * __stdcall16far
take_Player_ctor(undefined2 *param_1,undefined4 param_2,undefined4 param_3)

{
  char *pcVar1;
  char *pcVar2;
  undefined2 *puVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  uint uVar7;
  uint uVar8;
  char *pcVar9;
  char *pcVar10;
  undefined4 uVar11;
  int local_8;
  char *local_6;
  
  puVar3 = (undefined2 *)param_1;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  list_ctor((undefined2 *)CONCAT22(uVar6,puVar3 + 0x1c0));
  list_ctor((undefined2 *)CONCAT22(uVar6,puVar3 + 0x1cb));
  list_ctor((undefined2 *)CONCAT22(uVar6,puVar3 + 0x1d1));
  list_ctor((undefined2 *)CONCAT22(uVar6,puVar3 + 0x1d7));
  *param_1 = 0x72be;
  puVar3[1] = 0x1010;
  *(undefined4 *)(puVar3 + 4) = param_3;
  *(undefined4 *)(puVar3 + 2) = param_2;
  puVar3[6] = 0;
  *(undefined4 *)(puVar3 + 7) = 0;
  *(undefined4 *)(puVar3 + 9) = 0;
  *(undefined1 *)(puVar3 + 0x12e) = 1;
  *(undefined1 *)((int)puVar3 + 0x25d) = 2;
  *(undefined4 *)(puVar3 + 0x130) = 0x3c000;
  pcVar9 = (char *)0x6da8;
  pcVar10 = (char *)(puVar3 + 0x132);
  uVar7 = 0xffff;
  do {
    if (uVar7 == 0) break;
    uVar7 = uVar7 - 1;
    pcVar1 = pcVar9;
    pcVar9 = pcVar9 + 1;
  } while (*pcVar1 != '\0');
  uVar7 = ~uVar7;
  pcVar9 = pcVar9 + -uVar7;
  for (uVar8 = uVar7 >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
    pcVar2 = pcVar10;
    pcVar10 = pcVar10 + 2;
    pcVar1 = pcVar9;
    pcVar9 = pcVar9 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
    pcVar2 = pcVar10;
    pcVar10 = pcVar10 + 1;
    pcVar1 = pcVar9;
    pcVar9 = pcVar9 + 1;
    *pcVar2 = *pcVar1;
  }
  pcVar9 = (char *)(puVar3 + 0x174);
  pcVar10 = (char *)0x6db4;
  uVar7 = 0xffff;
  do {
    if (uVar7 == 0) break;
    uVar7 = uVar7 - 1;
    pcVar1 = pcVar10;
    pcVar10 = pcVar10 + 1;
  } while (*pcVar1 != '\0');
  uVar7 = ~uVar7;
  pcVar10 = pcVar10 + -uVar7;
  for (uVar8 = uVar7 >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
    pcVar2 = pcVar9;
    pcVar9 = pcVar9 + 2;
    pcVar1 = pcVar10;
    pcVar10 = pcVar10 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
    pcVar2 = pcVar9;
    pcVar9 = pcVar9 + 1;
    pcVar1 = pcVar10;
    pcVar10 = pcVar10 + 1;
    *pcVar2 = *pcVar1;
  }
  puVar3[0x1bf] = 0;
  puVar3[0x1be] = 0;
  puVar3[0x1bd] = 0;
  puVar3[0x1bc] = 0;
  puVar3[0x1c6] = 0;
  puVar3[0x1c5] = 0;
  puVar3[0x1c4] = 0;
  puVar3[0x1ca] = 0;
  puVar3[0x1c9] = 0;
  puVar3[0x1d0] = 0;
  puVar3[0x1cf] = 0;
  puVar3[0x1d6] = 0;
  puVar3[0x1d5] = 0;
  puVar3[0x120] = 0;
  *(undefined1 *)(puVar3 + 0x12f) = 2;
  local_6 = (char *)(puVar3 + 0xb);
  local_8 = 10;
  do {
    pcVar10 = (char *)0x3604;
    uVar7 = 0xffff;
    do {
      if (uVar7 == 0) break;
      uVar7 = uVar7 - 1;
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 1;
    } while (*pcVar1 != '\0');
    uVar7 = ~uVar7;
    pcVar10 = pcVar10 + -uVar7;
    pcVar9 = local_6;
    for (uVar8 = uVar7 >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
      pcVar2 = pcVar9;
      pcVar9 = pcVar9 + 2;
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
      pcVar2 = pcVar9;
      pcVar9 = pcVar9 + 1;
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 1;
      *pcVar2 = *pcVar1;
    }
    pcVar9 = local_6 + 0x90;
    pcVar10 = (char *)0x3604;
    uVar7 = 0xffff;
    do {
      if (uVar7 == 0) break;
      uVar7 = uVar7 - 1;
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 1;
    } while (*pcVar1 != '\0');
    uVar7 = ~uVar7;
    pcVar10 = pcVar10 + -uVar7;
    for (uVar8 = uVar7 >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
      pcVar2 = pcVar9;
      pcVar9 = pcVar9 + 2;
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
      pcVar2 = pcVar9;
      pcVar9 = pcVar9 + 1;
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 1;
      *pcVar2 = *pcVar1;
    }
    local_6 = local_6 + 0xe;
    local_8 = local_8 + -1;
  } while (local_8 != 0);
  local_6 = (char *)(puVar3 + 0x9b);
  local_8 = 0x11;
  do {
    iVar4 = 0x1008;
    pcVar10 = (char *)0x3604;
    uVar7 = 0xffff;
    do {
      if (uVar7 == 0) break;
      uVar7 = uVar7 - 1;
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 1;
    } while (*pcVar1 != '\0');
    uVar7 = ~uVar7;
    pcVar10 = pcVar10 + -uVar7;
    pcVar9 = local_6;
    for (uVar8 = uVar7 >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
      pcVar2 = pcVar9;
      pcVar9 = pcVar9 + 2;
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
      pcVar2 = pcVar9;
      pcVar9 = pcVar9 + 1;
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 1;
      *pcVar2 = *pcVar1;
    }
    local_6 = local_6 + 0xe;
    local_8 = local_8 + -1;
  } while (local_8 != 0);
  puVar3[0x51] = 0;
  puVar3[0x99] = 0;
  puVar3[0x52] = 0;
  puVar3[0x9a] = 0;
  pcVar9 = (char *)0x3604;
  pcVar10 = (char *)(puVar3 + 0x112);
  uVar7 = 0xffff;
  do {
    if (uVar7 == 0) break;
    uVar7 = uVar7 - 1;
    pcVar1 = pcVar9;
    pcVar9 = pcVar9 + 1;
  } while (*pcVar1 != '\0');
  uVar7 = ~uVar7;
  pcVar9 = pcVar9 + -uVar7;
  for (uVar8 = uVar7 >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
    pcVar2 = pcVar10;
    pcVar10 = pcVar10 + 2;
    pcVar1 = pcVar9;
    pcVar9 = pcVar9 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
    pcVar2 = pcVar10;
    pcVar10 = pcVar10 + 1;
    pcVar1 = pcVar9;
    pcVar9 = pcVar9 + 1;
    *pcVar2 = *pcVar1;
  }
  pcVar9 = (char *)(puVar3 + 0x119);
  pcVar10 = (char *)0x3604;
  uVar7 = 0xffff;
  do {
    if (uVar7 == 0) break;
    uVar7 = uVar7 - 1;
    pcVar1 = pcVar10;
    pcVar10 = pcVar10 + 1;
  } while (*pcVar1 != '\0');
  uVar7 = ~uVar7;
  pcVar10 = pcVar10 + -uVar7;
  for (uVar8 = uVar7 >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
    pcVar2 = pcVar9;
    pcVar9 = pcVar9 + 2;
    pcVar1 = pcVar10;
    pcVar10 = pcVar10 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
    pcVar2 = pcVar9;
    pcVar9 = pcVar9 + 1;
    pcVar1 = pcVar10;
    pcVar10 = pcVar10 + 1;
    *pcVar2 = *pcVar1;
  }
  iVar5 = operator_new();
  if (iVar4 == 0 && iVar5 == 0) {
    *(undefined4 *)(puVar3 + 0x1dd) = 0;
  }
  else {
    uVar11 = cue_ctor(iVar5,iVar4,*(undefined4 *)(puVar3 + 0x130),0x3604,0x1008,0x3604,0x1008,
                      param_3);
    puVar3[0x1dd] = (int)uVar11;
    puVar3[0x1de] = (int)((ulong)uVar11 >> 0x10);
  }
  *(undefined4 *)(puVar3 + 0x1b6) = 0;
  *(undefined4 *)(puVar3 + 0x1b8) = 0;
  *(undefined4 *)(puVar3 + 0x1ba) = 0;
  return param_1;
}



// ==== 1010:2fe8  TakePlayer_dtor ====

/* [class] vtable 72be */

void __stdcall16far TakePlayer_dtor(TakePlayer *this)

{
  TakePlayer *pTVar1;
  int iVar2;
  TakePlayer *pTVar3;
  undefined2 uVar4;
  char *unaff_CS;
  char *pcVar5;
  short in_stack_0000ffee;
  undefined4 local_a;
  
  uVar4 = (undefined2)((ulong)this >> 0x10);
  pTVar3 = (TakePlayer *)this;
  *(undefined2 *)&this->vtable = 0x72be;
  *(undefined2 *)((int)&pTVar3->vtable + 2) = 0x1010;
  if (pTVar3->curBuffer != (void *)0x0) {
    GLOBALUNLOCK();
    in_stack_0000ffee = pTVar3->curBufferLen;
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    GLOBALFREE();
    pTVar3->curBufferLen = 0;
    pTVar3->curBuffer = (void *)0x0;
  }
  pcVar5 = unaff_CS;
  if (*(int *)&pTVar3->field_0x240 != 0) {
    pcVar5 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    _LCLOSE(unaff_CS);
  }
  if (pTVar3->pathResolver != (void *)0x0) {
                    /* WARNING: Load size is inaccurate */
    pTVar1 = pTVar3->pathResolver;
    iVar2 = *(int *)((int)&pTVar3->pathResolver + 2);
    if (iVar2 != 0 || pTVar1 != (TakePlayer *)0x0) {
      local_a = (TakePlayer *)CONCAT22(iVar2,pTVar1);
      take_FreeBuffer5bc((TakePlayer *)CONCAT22(iVar2,pTVar1),in_stack_0000ffee);
      pcVar5 = (char *)0x1000;
      operator_delete(local_a);
    }
  }
  if (*(long *)&pTVar3->f_000e != 0) {
    GLOBALUNLOCK(pcVar5,pTVar3->f_000c);
    GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,pTVar3->f_000c);
    pTVar3->f_000c = 0;
    (&pTVar3->f_000e)[0] = 0;
    (&pTVar3->f_000e)[1] = 0;
    (&pTVar3->f_0012)[0] = 0;
    (&pTVar3->f_0012)[1] = 0;
    pTVar3->loaded = 2;
  }
  list_RemoveAll(pTVar3->cacheType1,uVar4);
  list_RemoveAll(pTVar3->cacheType2,uVar4);
  list_RemoveAll(pTVar3->cacheType0,uVar4);
  list_RemoveAll(pTVar3->cueList,uVar4);
  return;
}



// ==== 1010:3104  dlg_SetPathA ====

/* [config]  */

void __stdcall16far dlg_SetPathA(undefined4 param_1,undefined4 param_2)

{
  config_SetPathA(*(undefined4 *)((int)param_1 + 0x3ba),param_2);
  return;
}



// ==== 1010:311e  dlg_SetPath218 ====

/* [config]  */

void __stdcall16far dlg_SetPath218(undefined4 param_1,undefined4 param_2)

{
  config_SetPath218(*(undefined4 *)((int)param_1 + 0x3ba),param_2);
  return;
}



// ==== 1010:3138  dlg_SetPathB ====

/* [config]  */

void __stdcall16far dlg_SetPathB(undefined4 param_1,undefined4 param_2)

{
  config_SetPathB(*(undefined4 *)((int)param_1 + 0x3ba),param_2);
  return;
}



// ==== 1010:3152  FUN_1010_3152 ====

void __stdcall16far FUN_1010_3152(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  FUN_1010_7e44(*(undefined4 *)((int)param_1 + 0x3ba),param_2,param_3);
  return;
}



// ==== 1010:3170  dlg_SetPathC ====

/* [config]  */

void __stdcall16far dlg_SetPathC(undefined4 param_1,undefined4 param_2)

{
  config_SetPathC(*(undefined4 *)((int)param_1 + 0x3ba),param_2);
  return;
}



// ==== 1010:318a  dlg_SetPath110 ====

/* [config]  */

void __stdcall16far dlg_SetPath110(undefined4 param_1,undefined4 param_2)

{
  config_SetPath110(*(undefined4 *)((int)param_1 + 0x3ba),param_2);
  return;
}



// ==== 1010:31a4  FUN_1010_31a4 ====

void __stdcall16far FUN_1010_31a4(undefined4 param_1,undefined4 param_2)

{
  FUN_1010_7fb0(*(undefined4 *)((int)param_1 + 0x3ba),param_2);
  return;
}



// ==== 1010:31be  dlg_SetPath194 ====

/* [config]  */

void __stdcall16far dlg_SetPath194(undefined4 param_1,undefined4 param_2)

{
  config_SetPath194(*(undefined4 *)((int)param_1 + 0x3ba),param_2);
  return;
}



// ==== 1010:31d8  dlg_SetPath29c ====

/* [config]  */

void __stdcall16far dlg_SetPath29c(undefined4 param_1,undefined4 param_2)

{
  config_SetPath29c(*(undefined4 *)((int)param_1 + 0x3ba),param_2);
  return;
}



// ==== 1010:31f2  dlg_SetPath320 ====

/* [config]  */

void __stdcall16far dlg_SetPath320(undefined4 param_1,undefined4 param_2)

{
  config_SetPath320(*(undefined4 *)((int)param_1 + 0x3ba),param_2);
  return;
}



// ==== 1010:320c  dlg_SetPathD ====

/* [config]  */

void __stdcall16far dlg_SetPathD(undefined4 param_1,undefined4 param_2)

{
  config_SetPathD(*(undefined4 *)((int)param_1 + 0x3ba),param_2);
  return;
}



// ==== 1010:3226  dlg_SetPath08c ====

/* [config]  */

void __stdcall16far dlg_SetPath08c(undefined4 param_1,undefined4 param_2)

{
  config_SetPath08c(*(undefined4 *)((int)param_1 + 0x3ba),param_2);
  return;
}



// ==== 1010:3240  take_GetLoaded ====

/* [take] +0x25c */

byte __stdcall16far take_GetLoaded(TakePlayer *this)

{
  return ((TakePlayer *)this)->loaded;
}



// ==== 1010:3250  take_SetLoaded ====

/* [take] +0x25c */

void __stdcall16far take_SetLoaded(TakePlayer *this,byte param_2)

{
  ((TakePlayer *)this)->loaded = param_2;
  return;
}



// ==== 1010:3262  take_UnloadTake ====

/* [take] dat_Close current take */

void __stdcall16far take_UnloadTake(TakePlayer *this,int param_2,undefined4 param_3)

{
  undefined2 *puVar1;
  void *pvVar2;
  undefined2 uVar3;
  char *pcVar4;
  int in_stack_0000000a;
  short sVar6;
  undefined4 uVar5;
  
  ((TakePlayer *)this)->loaded = 0;
  uVar5 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
  pcVar4 = (char *)0x1010;
  dat_Close(uVar5);
  if (*(long *)&((TakePlayer *)this)->f_000e != 0) {
    sVar6 = ((TakePlayer *)this)->f_000c;
    GLOBALUNLOCK(0x1010,sVar6);
    uVar5 = CONCAT22(sVar6,((TakePlayer *)this)->f_000c);
    pcVar4 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    GLOBALFREE();
    ((TakePlayer *)this)->f_000c = 0;
    (&((TakePlayer *)this)->f_000e)[0] = 0;
    (&((TakePlayer *)this)->f_000e)[1] = 0;
    (&((TakePlayer *)this)->f_0012)[0] = 0;
    (&((TakePlayer *)this)->f_0012)[1] = 0;
    ((TakePlayer *)this)->loaded = 2;
  }
  if (in_stack_0000000a != 0 || param_2 != 0) {
    uVar3 = (undefined2)((ulong)((TakePlayer *)this)->game >> 0x10);
    pvVar2 = (void *)((TakePlayer *)this)->game;
    puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)pvVar2 + 0x14) + 0xec);
    (*(code *)*puVar1)(pcVar4,*(undefined4 *)((int)pvVar2 + 0x14),_param_2,uVar5);
  }
  return;
}



// ==== 1010:32e6  FUN_1010_32e6 ====

uint __stdcall16far
FUN_1010_32e6(TakePlayer *param_1,undefined2 param_2,undefined2 param_3,long param_4,char *param_5)

{
  char *pcVar1;
  char *pcVar2;
  undefined2 *puVar3;
  long lVar4;
  char cVar5;
  byte extraout_AH;
  uint uVar6;
  void **ppvVar7;
  int iVar8;
  char *pcVar9;
  byte extraout_AH_00;
  byte extraout_AH_01;
  uint uVar10;
  int iVar11;
  undefined2 uVar12;
  void *pvVar13;
  char *pcVar14;
  int unaff_SI;
  char *pcVar15;
  undefined2 uVar16;
  char *pcVar17;
  undefined2 unaff_SS;
  undefined4 uVar18;
  long lVar19;
  undefined1 uVar20;
  long local_14;
  undefined4 local_10;
  undefined1 local_c;
  char local_b;
  void **local_a;
  int iStack_8;
  undefined4 local_6;
  
  local_b = 0;
  if (*(long *)&((TakePlayer *)param_1)->f_0378 == 0) {
    uVar18 = list_RemoveHead(((TakePlayer *)param_1)->cueList,param_1._2_2_);
    iVar11 = (int)((ulong)uVar18 >> 0x10);
    ((TakePlayer *)param_1)->f_0378 = (short)uVar18;
    ((TakePlayer *)param_1)->f_037a = iVar11;
    if (iVar11 == 0 && ((TakePlayer *)param_1)->f_0378 == 0) {
      take_SetMusicMode((TakePlayer *)
                        *(undefined4 *)((int)(void *)((TakePlayer *)param_1)->game + 8),1,unaff_SI);
      return (uint)CONCAT31((uint3)extraout_AH,1);
    }
  }
  uVar20 = (undefined1)((ulong)param_1 >> 0x10);
  local_10 = list_GetData(((TakePlayer *)param_1)->cueList,uVar20,
                          (int)*(undefined4 *)&((TakePlayer *)param_1)->f_0378,
                          (int)((ulong)*(undefined4 *)&((TakePlayer *)param_1)->f_0378 >> 0x10));
  if (local_10 == 0) {
    ((TakePlayer *)param_1)->loaded = 0;
    uVar18 = *(undefined4 *)((int)(void *)((TakePlayer *)param_1)->game + 0x18);
    pcVar17 = (char *)0x1010;
    dat_Close((int)uVar18,(int)((ulong)uVar18 >> 0x10));
    if (*(long *)&((TakePlayer *)param_1)->f_000e != 0) {
      GLOBALUNLOCK(0x1010,((TakePlayer *)param_1)->f_000c);
      pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      GLOBALFREE(0xf0,((TakePlayer *)param_1)->f_000c);
      ((TakePlayer *)param_1)->f_000c = 0;
      (&((TakePlayer *)param_1)->f_000e)[0] = 0;
      (&((TakePlayer *)param_1)->f_000e)[1] = 0;
      (&((TakePlayer *)param_1)->f_0012)[0] = 0;
      (&((TakePlayer *)param_1)->f_0012)[1] = 0;
      ((TakePlayer *)param_1)->loaded = 2;
    }
    uVar16 = (undefined2)((ulong)((TakePlayer *)param_1)->game >> 0x10);
    pvVar13 = (void *)((TakePlayer *)param_1)->game;
    uVar18 = *(undefined4 *)((int)pvVar13 + 0x14);
    puVar3 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)pvVar13 + 0x14) + 0xec);
    uVar6 = (*(code *)*puVar3)(pcVar17,(int)uVar18,(int)((ulong)uVar18 >> 0x10),0x6db8,0x10);
    return uVar6 & 0xff00;
  }
  lVar19 = local_10;
  if ((long)((TakePlayer *)param_1)->cacheType1[2] < *(long *)((int)local_10 + 0x16)) {
    take_SetMusicMode((TakePlayer *)*(undefined4 *)((int)(void *)((TakePlayer *)param_1)->game + 8),
                      1,unaff_SI);
    lVar19 = local_10;
  }
  local_10._2_2_ = (undefined2)((ulong)lVar19 >> 0x10);
  local_10._0_2_ = (int)lVar19;
  if (param_4 < *(long *)((int)local_10 + 0x12)) {
    return (uint)CONCAT31((int3)((ulong)param_4 >> 8),5);
  }
  cVar5 = path_Resolve((void *)((TakePlayer *)param_1)->pathResolver,
                       (char)((ulong)((TakePlayer *)param_1)->pathResolver >> 0x10),
                       (int)local_10 + 4,local_10._2_2_);
  local_10 = lVar19;
  local_6._2_2_ = CONCAT11(cVar5,local_6._2_1_);
  local_14 = 0;
  iStack_8 = 0;
  ppvVar7 = (void **)0x0;
  if (cVar5 == '\x02') {
    ppvVar7 = ((TakePlayer *)param_1)->cacheType2;
    iStack_8 = param_1._2_2_;
  }
  if (cVar5 == '\0') {
    ppvVar7 = ((TakePlayer *)param_1)->cacheType0;
    iStack_8 = param_1._2_2_;
  }
  if (cVar5 == '\x01') {
    ppvVar7 = ((TakePlayer *)param_1)->cacheType1;
    iStack_8 = param_1._2_2_;
  }
  local_a = (void **)0x0;
  lVar19 = local_10;
  if (iStack_8 != 0 || ppvVar7 != (void **)0x0) {
    local_a = ppvVar7;
    local_14 = list_RemoveHead(ppvVar7,iStack_8);
    ppvVar7 = local_a;
    iVar11 = (int)local_10;
    lVar19 = local_10;
    while (local_14 != 0) {
      local_10._2_2_ = (undefined2)((ulong)lVar19 >> 0x10);
      iVar8 = iVar11 + 4;
      uVar16 = local_10._2_2_;
      local_10 = lVar19;
      lVar19 = list_GetData(ppvVar7,iStack_8,(int)local_14,(char)((ulong)local_14 >> 0x10));
      local_6 = lVar19;
      iVar8 = _fstricmp((int)lVar19 + 4,(char)((ulong)lVar19 >> 0x10),iVar8,uVar16);
      if (iVar8 == 0) {
        lVar19 = local_10;
        lVar4 = local_6;
        goto LAB_1010_34d9;
      }
      list_Next(ppvVar7,(char)iStack_8,&local_14,unaff_SS);
      lVar19 = local_10;
    }
  }
  lVar4 = 0;
LAB_1010_34d9:
  uVar12 = (undefined2)((ulong)lVar4 >> 0x10);
  iVar11 = (int)lVar4;
  local_10._2_2_ = (undefined2)((ulong)lVar19 >> 0x10);
  uVar16 = local_10._2_2_;
  local_10._0_2_ = (int)lVar19;
  _local_a = (void **)CONCAT22(uVar12,local_a);
  if (lVar4 == 0) {
    cVar5 = '\x06';
    local_b = '\x06';
  }
  else {
    local_b = *(char *)(iVar11 + 0x20);
    local_c = *(undefined1 *)(iVar11 + 0x21);
    cVar5 = *(char *)(iVar11 + 0x20);
  }
  local_6._2_1_ = (undefined1)((ulong)local_6 >> 0x10);
  local_6._2_2_ = CONCAT11(cVar5,local_6._2_1_);
  local_10 = lVar19;
  if (cVar5 != '\x06') {
    if (local_b == '\0') {
      uVar18 = CONCAT22(local_10._2_2_,(int)local_10 + 4);
      assetmgr_Release(param_1,'\x01',uVar18);
      lVar19 = local_10;
    }
    local_10 = lVar19;
    list_Next(((TakePlayer *)param_1)->cueList,uVar20,&((TakePlayer *)param_1)->f_0378,param_1._2_2_
             );
    return (uint)CONCAT31((uint3)extraout_AH_01,4);
  }
  pcVar17 = (char *)param_5;
  uVar12 = (undefined2)((ulong)param_5 >> 0x10);
  if ((char)((TakePlayer *)param_1)->f_025d == '\x01') {
    pcVar14 = (char *)((int)local_10 + 4);
    uVar6 = 0xffff;
    do {
      if (uVar6 == 0) break;
      uVar6 = uVar6 - 1;
      pcVar1 = pcVar14;
      pcVar14 = pcVar14 + 1;
    } while (*pcVar1 != '\0');
    uVar6 = ~uVar6;
    pcVar14 = pcVar14 + -uVar6;
    for (uVar10 = uVar6 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
      pcVar2 = pcVar17;
      pcVar17 = pcVar17 + 2;
      pcVar1 = pcVar14;
      pcVar14 = pcVar14 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar6 = (uint)((uVar6 & 1) != 0); uVar6 != 0; uVar6 = uVar6 - 1) {
      pcVar2 = pcVar17;
      pcVar17 = pcVar17 + 1;
      pcVar1 = pcVar14;
      pcVar14 = pcVar14 + 1;
      *pcVar2 = *pcVar1;
    }
  }
  else {
    pcVar9 = (char *)((int)local_10 + 4);
    video_PlayAvi((void *)((TakePlayer *)param_1)->pathResolver,
                  (int)((ulong)((TakePlayer *)param_1)->pathResolver >> 0x10),pcVar9,
                  (char)((ulong)lVar19 >> 0x10),pcVar17,uVar12);
    pcVar14 = (char *)0x39ac;
    uVar6 = 0xffff;
    do {
      if (uVar6 == 0) break;
      uVar6 = uVar6 - 1;
      pcVar1 = pcVar14;
      pcVar14 = pcVar14 + 1;
    } while (*pcVar1 != '\0');
    uVar6 = ~uVar6;
    pcVar14 = pcVar14 + -uVar6;
    iVar11 = -1;
    pcVar15 = pcVar17;
    do {
      if (iVar11 == 0) break;
      iVar11 = iVar11 + -1;
      pcVar1 = pcVar15;
      pcVar15 = pcVar15 + 1;
    } while (*pcVar1 != '\0');
    pcVar15 = pcVar15 + -1;
    for (uVar10 = uVar6 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
      pcVar2 = pcVar15;
      pcVar15 = pcVar15 + 2;
      pcVar1 = pcVar14;
      pcVar14 = pcVar14 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar6 = (uint)((uVar6 & 1) != 0); uVar6 != 0; uVar6 = uVar6 - 1) {
      pcVar2 = pcVar15;
      pcVar15 = pcVar15 + 1;
      pcVar1 = pcVar14;
      pcVar14 = pcVar14 + 1;
      *pcVar2 = *pcVar1;
    }
    uVar6 = 0xffff;
    do {
      if (uVar6 == 0) break;
      uVar6 = uVar6 - 1;
      pcVar1 = pcVar9;
      pcVar9 = pcVar9 + 1;
    } while (*pcVar1 != '\0');
    uVar6 = ~uVar6;
    pcVar9 = pcVar9 + -uVar6;
    iVar11 = -1;
    do {
      if (iVar11 == 0) break;
      iVar11 = iVar11 + -1;
      pcVar1 = pcVar17;
      pcVar17 = pcVar17 + 1;
    } while (*pcVar1 != '\0');
    pcVar17 = pcVar17 + -1;
    for (uVar10 = uVar6 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
      pcVar2 = pcVar17;
      pcVar17 = pcVar17 + 2;
      pcVar1 = pcVar9;
      pcVar9 = pcVar9 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar6 = (uint)((uVar6 & 1) != 0); lVar19 = local_10, uVar6 != 0; uVar6 = uVar6 - 1) {
      pcVar2 = pcVar17;
      pcVar17 = pcVar17 + 1;
      pcVar1 = pcVar9;
      pcVar9 = pcVar9 + 1;
      *pcVar2 = *pcVar1;
    }
  }
  local_10 = lVar19;
  list_Next(((TakePlayer *)param_1)->cueList,uVar20,&((TakePlayer *)param_1)->f_0378,param_1._2_2_);
  return (uint)CONCAT31((uint3)extraout_AH_00,2);
}



// ==== 1010:363a  assetmgr_Find ====

/* [asset] type 0 -> list +0x396; 1 -> +0x3ae; 2 -> +0x3a2 */

uint __stdcall16far assetmgr_Find(TakePlayer *this,undefined4 param_2)

{
  undefined2 *puVar1;
  char cVar2;
  uint uVar3;
  void **ppvVar4;
  int iVar5;
  byte extraout_AH;
  void *pvVar6;
  undefined2 uVar7;
  char *pcVar8;
  undefined2 unaff_SS;
  undefined4 uVar9;
  short sVar10;
  undefined4 local_12;
  undefined4 local_e;
  void **local_a;
  undefined2 local_8;
  undefined2 local_4;
  
  local_12 = 0;
  cVar2 = path_Resolve(((TakePlayer *)this)->pathResolver,param_2);
  if (cVar2 == '\0') {
    ppvVar4 = ((TakePlayer *)this)->cacheType0;
  }
  else if (cVar2 == '\x01') {
    ppvVar4 = ((TakePlayer *)this)->cacheType1;
  }
  else {
    if (cVar2 != '\x02') {
      ((TakePlayer *)this)->loaded = 0;
      uVar9 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
      pcVar8 = (char *)0x1010;
      dat_Close(uVar9);
      if (*(long *)&((TakePlayer *)this)->f_000e != 0) {
        sVar10 = ((TakePlayer *)this)->f_000c;
        GLOBALUNLOCK(0x1010,sVar10);
        uVar9 = CONCAT22(sVar10,((TakePlayer *)this)->f_000c);
        pcVar8 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        GLOBALFREE();
        ((TakePlayer *)this)->f_000c = 0;
        (&((TakePlayer *)this)->f_000e)[0] = 0;
        (&((TakePlayer *)this)->f_000e)[1] = 0;
        (&((TakePlayer *)this)->f_0012)[0] = 0;
        (&((TakePlayer *)this)->f_0012)[1] = 0;
        ((TakePlayer *)this)->loaded = 2;
      }
      uVar7 = (undefined2)((ulong)((TakePlayer *)this)->game >> 0x10);
      pvVar6 = (void *)((TakePlayer *)this)->game;
      puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)pvVar6 + 0x14) + 0xec);
      uVar3 = (*(code *)*puVar1)(pcVar8,*(undefined4 *)((int)pvVar6 + 0x14),0x6dda,0x1010,uVar9);
      goto LAB_1010_3790;
    }
    ppvVar4 = ((TakePlayer *)this)->cacheType2;
  }
  local_8 = this._2_2_;
  local_12 = list_RemoveHead(ppvVar4,this._2_2_);
  local_a = ppvVar4;
  while( true ) {
    uVar3 = 0;
    if (local_12._2_2_ == 0 && (int)local_12 == 0) break;
    uVar9 = list_GetData(ppvVar4,local_8,local_12);
    local_4 = (undefined2)((ulong)uVar9 >> 0x10);
    local_e = local_12;
    list_Next(ppvVar4,local_8,&local_12,unaff_SS);
    iVar5 = _fstricmp((int)uVar9 + 4,local_4,param_2);
    if (iVar5 == 0) {
      list_RemoveNode(ppvVar4,local_8,local_e);
      take_ResetCounters(this);
      return (uint)CONCAT31((uint3)extraout_AH,1);
    }
  }
LAB_1010_3790:
  return uVar3 & 0xff00;
}



// ==== 1010:3798  assetmgr_UpdateLoads ====

/* [asset] called by game_ProcessStep (inferred) */

undefined2 __stdcall16far assetmgr_UpdateLoads(TakePlayer *this,undefined2 param_2)

{
  void **ppvVar1;
  int iVar2;
  undefined2 unaff_SS;
  undefined4 uVar3;
  long local_14;
  void **local_10;
  undefined2 local_e;
  byte local_b;
  long local_a;
  undefined2 local_4;
  
  local_14 = 0;
  ppvVar1 = (void **)0x0;
  local_e = 0;
  local_b = 1;
  do {
    if (local_b == 1) {
      ppvVar1 = ((TakePlayer *)this)->cacheType0;
LAB_1010_37db:
      local_e = this._2_2_;
    }
    else {
      if (local_b == 2) {
        ppvVar1 = ((TakePlayer *)this)->cacheType1;
        goto LAB_1010_37db;
      }
      if (local_b == 3) {
        ppvVar1 = ((TakePlayer *)this)->cacheType2;
        goto LAB_1010_37db;
      }
    }
    local_14 = list_RemoveHead(ppvVar1,local_e);
    if (local_14 != 0) {
      local_10 = ppvVar1;
      do {
        uVar3 = list_GetData(ppvVar1,local_e,local_14);
        local_4 = (undefined2)((ulong)uVar3 >> 0x10);
        iVar2 = (int)uVar3;
        local_a = local_14;
        list_Next(ppvVar1,local_e,&local_14,unaff_SS);
        if (*(char *)(iVar2 + 0x20) == '\0') {
          if (*(byte *)(iVar2 + 0x22) < 3) {
            *(char *)(iVar2 + 0x22) = *(char *)(iVar2 + 0x22) + '\x01';
          }
          else {
            list_RemoveNode(ppvVar1,local_e,local_a);
          }
        }
      } while (local_14 != 0);
    }
    local_b = local_b + 2;
    if (3 < local_b) {
      return 1;
    }
  } while( true );
}



// ==== 1010:3866  assetmgr_EvictIfNeeded ====

/* [asset] (inferred) */

void __stdcall16far assetmgr_EvictIfNeeded(TakePlayer *this,undefined2 param_2)

{
  void **ppvVar1;
  undefined2 unaff_SS;
  undefined4 uVar2;
  long local_16;
  int local_12;
  void **local_10;
  undefined2 local_e;
  char local_b;
  undefined2 local_8;
  long local_6;
  
  local_16 = 0;
  ppvVar1 = (void **)0x0;
  local_e = 0;
  local_6 = 0;
  local_b = '\x01';
  local_12 = 0;
  do {
    while (local_b == '\x04') {
      if (local_12 == 0) {
        return;
      }
      local_12 = 0;
      local_b = '\x01';
    }
    if (local_b == '\x01') {
      ppvVar1 = ((TakePlayer *)this)->cacheType0;
LAB_1010_38cb:
      local_e = this._2_2_;
    }
    else {
      if (local_b == '\x02') {
        ppvVar1 = ((TakePlayer *)this)->cacheType1;
        goto LAB_1010_38cb;
      }
      if (local_b == '\x03') {
        ppvVar1 = ((TakePlayer *)this)->cacheType2;
        goto LAB_1010_38cb;
      }
    }
    local_b = local_b + '\x01';
    local_16 = list_RemoveHead(ppvVar1,local_e);
    if (local_16 != 0) {
      local_10 = ppvVar1;
      do {
        uVar2 = list_GetData(ppvVar1,local_e,local_16);
        local_8 = (undefined2)((ulong)uVar2 >> 0x10);
        local_6 = local_16;
        list_Next(ppvVar1,local_e,&local_16,unaff_SS);
        if (*(char *)((int)uVar2 + 0x20) == '\0') {
          list_RemoveNode(ppvVar1,local_e,local_6);
          local_12 = 1;
          local_16 = 0;
        }
      } while (local_16 != 0);
    }
  } while( true );
}



// ==== 1010:395c  assetmgr_PurgeFlagged ====

/* [asset] walks list +0x3a2 releasing entries with flag +0x20 == 1 */

void __stdcall16far assetmgr_PurgeFlagged(TakePlayer *this,undefined2 param_2)

{
  undefined2 uVar1;
  long lVar2;
  undefined4 uVar3;
  
  lVar2 = list_RemoveHead(((TakePlayer *)this)->cacheType2,this._2_2_);
  while (lVar2 != 0) {
    uVar3 = list_GetData();
    uVar1 = (undefined2)((ulong)uVar3 >> 0x10);
    list_Next();
    if (*(char *)((int)uVar3 + 0x20) == '\x01') {
      assetmgr_Release(this,'\0',CONCAT22(uVar1,(int)uVar3 + 4));
    }
  }
  lVar2 = list_RemoveHead(((TakePlayer *)this)->cacheType0,this._2_2_);
  while (lVar2 != 0) {
    uVar3 = list_GetData();
    uVar1 = (undefined2)((ulong)uVar3 >> 0x10);
    list_Next();
    if (*(char *)((int)uVar3 + 0x20) == '\x01') {
      assetmgr_Release(this,'\0',CONCAT22(uVar1,(int)uVar3 + 4));
    }
  }
  lVar2 = list_RemoveHead(((TakePlayer *)this)->cacheType1,this._2_2_);
  while (lVar2 != 0) {
    uVar3 = list_GetData();
    uVar1 = (undefined2)((ulong)uVar3 >> 0x10);
    list_Next();
    if (*(char *)((int)uVar3 + 0x20) == '\x01') {
      assetmgr_Release(this,'\0',CONCAT22(uVar1,(int)uVar3 + 4));
    }
  }
  return;
}



// ==== 1010:3aae  take_ClearCueList ====

/* [take] list +0x380 */

void __stdcall16far take_ClearCueList(TakePlayer *this,undefined2 param_2)

{
  long lVar1;
  void **local_6;
  undefined2 uStack_4;
  
  lVar1 = list_RemoveHead(((TakePlayer *)this)->cueList,this._2_2_);
  while (lVar1 != 0) {
    _local_6 = (void **)CONCAT22(this._2_2_,((TakePlayer *)this)->cueList);
    list_DeleteHead(((TakePlayer *)this)->cueList,this._2_2_);
    lVar1 = list_RemoveHead(_local_6);
  }
  (&((TakePlayer *)this)->f_0378)[0] = 0;
  (&((TakePlayer *)this)->f_0378)[1] = 0;
  return;
}



// ==== 1010:3afe  take_LoadTake ====

/* [take] loads a take (DEF) by name from IZZYCD1/2.DAT (MIA.TKE default) */

undefined2 __stdcall16far take_LoadTake(TakePlayer *this,char *param_2)

{
  byte *pbVar1;
  char *pcVar2;
  byte *pbVar3;
  char *pcVar4;
  undefined4 uVar5;
  undefined2 *puVar6;
  undefined1 uVar7;
  char cVar8;
  int iVar9;
  undefined1 *puVar10;
  uint uVar11;
  uint uVar12;
  int in_DX;
  undefined2 extraout_DX;
  undefined2 extraout_DX_00;
  undefined2 extraout_DX_01;
  undefined2 extraout_DX_02;
  undefined2 extraout_DX_03;
  void *pvVar13;
  int unaff_SI;
  byte *pbVar14;
  char *pcVar15;
  char *pcVar16;
  char *pcVar17;
  byte *pbVar18;
  byte *pbVar19;
  undefined2 uVar20;
  int unaff_SS;
  bool bVar21;
  bool bVar22;
  long lVar23;
  ulong uVar24;
  undefined2 uVar25;
  undefined1 uVar26;
  undefined1 uVar27;
  undefined1 local_2c0 [256];
  undefined1 local_1c0 [256];
  char local_c0 [132];
  char local_3c [13];
  byte local_2f;
  undefined4 local_2e;
  char local_2a [14];
  char local_1c [14];
  int local_e;
  char local_c;
  char local_b;
  int local_a;
  int local_8;
  byte *local_6;
  byte bVar28;
  
  pcVar17 = local_1c;
  uVar20 = (undefined2)((ulong)param_2 >> 0x10);
  pcVar15 = (char *)param_2;
  uVar11 = 0xffff;
  pcVar16 = pcVar15;
  do {
    if (uVar11 == 0) break;
    uVar11 = uVar11 - 1;
    pcVar2 = pcVar16;
    pcVar16 = pcVar16 + 1;
  } while (*pcVar2 != '\0');
  uVar11 = ~uVar11;
  pcVar16 = pcVar16 + -uVar11;
  for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
    pcVar4 = pcVar17;
    pcVar17 = pcVar17 + 2;
    pcVar2 = pcVar16;
    pcVar16 = pcVar16 + 2;
    *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
  }
  for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
    pcVar4 = pcVar17;
    pcVar17 = pcVar17 + 1;
    pcVar2 = pcVar16;
    pcVar16 = pcVar16 + 1;
    *pcVar4 = *pcVar2;
  }
  _local_6 = (byte *)CONCAT22(unaff_SS,local_1c);
  uVar27 = (undefined1)unaff_SS;
  iVar9 = _fstrrchr((char)local_1c);
  if (in_DX == 0 && iVar9 == 0) {
    pcVar16 = (char *)0x6df8;
    pcVar17 = local_1c;
    uVar11 = 0xffff;
    do {
      if (uVar11 == 0) break;
      uVar11 = uVar11 - 1;
      pcVar2 = pcVar16;
      pcVar16 = pcVar16 + 1;
    } while (*pcVar2 != '\0');
    uVar11 = ~uVar11;
    pcVar16 = pcVar16 + -uVar11;
    iVar9 = -1;
    do {
      if (iVar9 == 0) break;
      iVar9 = iVar9 + -1;
      pcVar2 = pcVar17;
      pcVar17 = pcVar17 + 1;
    } while (*pcVar2 != '\0');
    pcVar17 = pcVar17 + -1;
    for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
      pcVar4 = pcVar17;
      pcVar17 = pcVar17 + 2;
      pcVar2 = pcVar16;
      pcVar16 = pcVar16 + 2;
      *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
    }
    for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
      pcVar4 = pcVar17;
      pcVar17 = pcVar17 + 1;
      pcVar2 = pcVar16;
      pcVar16 = pcVar16 + 1;
      *pcVar4 = *pcVar2;
    }
  }
  ((TakePlayer *)this)->counter36c = 0;
  ((TakePlayer *)this)->counter370 = 0;
  ((TakePlayer *)this)->counter374 = 0;
  if (DAT_1030_0274 != 0) {
    sprintf(local_1c0);
    uVar5 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 8);
    take_OpenTakeFile((int)uVar5,(char)((ulong)uVar5 >> 0x10),(char)local_1c0,unaff_SS);
  }
  local_e = 1;
  uVar5 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 8);
  local_b = dat_GetByte5c((char)uVar5,(int)((ulong)uVar5 >> 0x10));
  local_c = path_Resolve((void *)((TakePlayer *)this)->pathResolver,
                         (char)((ulong)((TakePlayer *)this)->pathResolver >> 0x10),(char)local_1c,
                         unaff_SS);
  *(undefined1 *)((int)&((TakePlayer *)this)->f_025d + 1) = 2;
  ((TakePlayer *)this)->cacheType1[2] = (void *)0x0;
  take_SetMusicMode((TakePlayer *)*(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 8),0,
                    unaff_SI);
  _local_6 = (byte *)CONCAT22(this._2_2_,&((TakePlayer *)this)->field_0x136);
  local_a = 0x10;
  do {
    if (*_local_6 != 0) {
      pcVar17 = &((TakePlayer *)this)->field_0x216;
      pbVar14 = (byte *)_local_6;
      uVar11 = 0xffff;
      iVar9 = 0;
      do {
        if (uVar11 == 0) break;
        uVar11 = uVar11 - 1;
        pcVar2 = pcVar17;
        pcVar17 = pcVar17 + 1;
      } while (*pcVar2 != '\0');
      pcVar16 = (char *)~uVar11;
      bVar21 = pcVar17 < pcVar16;
      pbVar18 = (byte *)(pcVar17 + -(int)pcVar16);
      bVar22 = pbVar18 == (byte *)0x0;
      do {
        if (pcVar16 == (char *)0x0) break;
        pcVar16 = pcVar16 + -1;
        pbVar3 = pbVar18;
        pbVar18 = pbVar18 + 1;
        pbVar1 = pbVar14;
        pbVar14 = pbVar14 + 1;
        bVar21 = *pbVar1 < *pbVar3;
        bVar22 = *pbVar1 == *pbVar3;
      } while (bVar22);
      if (!bVar22) {
        iVar9 = (1 - (uint)bVar21) - (uint)(bVar21 != 0);
      }
      if (iVar9 != 0) {
        assetmgr_Release(this,'\x01',_local_6);
        pcVar17 = (char *)0x3604;
        pbVar14 = (byte *)_local_6;
        uVar11 = 0xffff;
        do {
          if (uVar11 == 0) break;
          uVar11 = uVar11 - 1;
          pcVar2 = pcVar17;
          pcVar17 = pcVar17 + 1;
        } while (*pcVar2 != '\0');
        uVar11 = ~uVar11;
        pbVar18 = (byte *)(pcVar17 + -uVar11);
        uVar25 = (undefined2)((ulong)_local_6 >> 0x10);
        for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
          pbVar3 = pbVar14;
          pbVar14 = pbVar14 + 2;
          pbVar1 = pbVar18;
          pbVar18 = pbVar18 + 2;
          *(undefined2 *)pbVar3 = *(undefined2 *)pbVar1;
        }
        for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
          pbVar3 = pbVar14;
          pbVar14 = pbVar14 + 1;
          pbVar1 = pbVar18;
          pbVar18 = pbVar18 + 1;
          *pbVar3 = *pbVar1;
        }
      }
    }
    uVar26 = 0x10;
    uVar24 = (ulong)_local_6 >> 0x10;
    _local_6 = (byte *)CONCAT22((int)uVar24,local_6 + 0xe);
    local_a = local_a + -1;
  } while (local_a != 0);
  if (local_b == '\x02') {
    if (local_c != '\x04') {
      if ((DAT_1030_0270 != 0) || (DAT_1030_0274 != 0)) {
        MESSAGEBOX(0x1010,0,0x6e36,0x1010,(char)local_1c,uVar27);
      }
      pcVar16 = (char *)0x6e44;
      pcVar17 = local_1c;
      uVar11 = 0xffff;
      do {
        if (uVar11 == 0) break;
        uVar11 = uVar11 - 1;
        pcVar2 = pcVar16;
        pcVar16 = pcVar16 + 1;
      } while (*pcVar2 != '\0');
      uVar11 = ~uVar11;
      pcVar16 = pcVar16 + -uVar11;
      for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
        pcVar4 = pcVar17;
        pcVar17 = pcVar17 + 2;
        pcVar2 = pcVar16;
        pcVar16 = pcVar16 + 2;
        *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
      }
      for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
        pcVar4 = pcVar17;
        pcVar17 = pcVar17 + 1;
        pcVar2 = pcVar16;
        pcVar16 = pcVar16 + 1;
        *pcVar4 = *pcVar2;
      }
    }
    uVar26 = 0x10;
    local_e = dat_LookupTake((void *)((TakePlayer *)this)->pathResolver,
                             (int)((ulong)((TakePlayer *)this)->pathResolver >> 0x10),local_3c,
                             unaff_SS,(char)local_1c,uVar27);
    pcVar17 = local_3c;
    uVar11 = 0xffff;
    do {
      if (uVar11 == 0) break;
      uVar11 = uVar11 - 1;
      pcVar2 = pcVar17;
      pcVar17 = pcVar17 + 1;
    } while (*pcVar2 != '\0');
    uVar11 = ~uVar11;
    pcVar17 = pcVar17 + -uVar11;
    for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
      pcVar4 = pcVar15;
      pcVar15 = pcVar15 + 2;
      pcVar2 = pcVar17;
      pcVar17 = pcVar17 + 2;
      *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
    }
    for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
      pcVar4 = pcVar15;
      pcVar15 = pcVar15 + 1;
      pcVar2 = pcVar17;
      pcVar17 = pcVar17 + 1;
      *pcVar4 = *pcVar2;
    }
    if (local_e != 0) {
      if ((DAT_1030_0270 != 0) || (DAT_1030_0274 != 0)) {
        uVar26 = 0xf0;
        MESSAGEBOX(0x1010,0,0x6e36,0x1010,local_1c,uVar27);
      }
      pcVar16 = (char *)0x6e44;
      pcVar17 = local_1c;
      uVar11 = 0xffff;
      do {
        if (uVar11 == 0) break;
        uVar11 = uVar11 - 1;
        pcVar2 = pcVar16;
        pcVar16 = pcVar16 + 1;
      } while (*pcVar2 != '\0');
      uVar11 = ~uVar11;
      pcVar16 = pcVar16 + -uVar11;
      for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
        pcVar4 = pcVar17;
        pcVar17 = pcVar17 + 2;
        pcVar2 = pcVar16;
        pcVar16 = pcVar16 + 2;
        *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
      }
      for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
        pcVar4 = pcVar17;
        pcVar17 = pcVar17 + 1;
        pcVar2 = pcVar16;
        pcVar16 = pcVar16 + 1;
        *pcVar4 = *pcVar2;
      }
      local_e = 1;
      pbVar1 = _local_6;
      goto LAB_1010_40a9;
    }
    uVar5 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
    uVar26 = 0x10;
    uVar7 = dat_GetCurrentDisc((char)uVar5,(char)((ulong)uVar5 >> 0x10));
    _local_6 = (byte *)CONCAT13(uVar7,_local_6);
    pcVar17 = local_1c;
    pcVar16 = local_c0;
    uVar11 = 0xffff;
    do {
      if (uVar11 == 0) break;
      uVar11 = uVar11 - 1;
      pcVar2 = pcVar17;
      pcVar17 = pcVar17 + 1;
    } while (*pcVar2 != '\0');
    uVar11 = ~uVar11;
    pcVar17 = pcVar17 + -uVar11;
    for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
      pcVar4 = pcVar16;
      pcVar16 = pcVar16 + 2;
      pcVar2 = pcVar17;
      pcVar17 = pcVar17 + 2;
      *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
    }
    for (uVar11 = (uint)((uVar11 & 1) != 0); pbVar1 = _local_6, uVar11 != 0; uVar11 = uVar11 - 1) {
      pcVar4 = pcVar16;
      pcVar16 = pcVar16 + 1;
      pcVar2 = pcVar17;
      pcVar17 = pcVar17 + 1;
      *pcVar4 = *pcVar2;
    }
    bVar28 = (byte)((ulong)_local_6 >> 0x18);
    if ((bVar28 == 0xff) || ((local_2f & bVar28) != 0)) goto LAB_1010_40a9;
    _local_6 = pbVar1;
    if ((local_2f & 4) != 0) {
      ((TakePlayer *)this)->loaded = 0;
      uVar5 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
      pcVar17 = (char *)0x1010;
      dat_Close((char)uVar5,(char)((ulong)uVar5 >> 0x10));
      if (*(long *)&((TakePlayer *)this)->f_000e != 0) {
        GLOBALUNLOCK(0x10,(char)((TakePlayer *)this)->f_000c);
        pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                   (char)((TakePlayer *)this)->f_000c);
        ((TakePlayer *)this)->f_000c = 0;
        (&((TakePlayer *)this)->f_000e)[0] = 0;
        (&((TakePlayer *)this)->f_000e)[1] = 0;
        (&((TakePlayer *)this)->f_0012)[0] = 0;
        (&((TakePlayer *)this)->f_0012)[1] = 0;
        ((TakePlayer *)this)->loaded = 2;
      }
      puVar10 = (undefined1 *)0x6e8a;
      goto LAB_1010_45b0;
    }
    if (bVar28 != 1) {
      pcVar16 = (char *)0x39f8;
      pcVar17 = local_2a;
      uVar11 = 0xffff;
      do {
        if (uVar11 == 0) break;
        uVar11 = uVar11 - 1;
        pcVar2 = pcVar16;
        pcVar16 = pcVar16 + 1;
      } while (*pcVar2 != '\0');
      uVar11 = ~uVar11;
      pcVar16 = pcVar16 + -uVar11;
      for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
        pcVar4 = pcVar17;
        pcVar17 = pcVar17 + 2;
        pcVar2 = pcVar16;
        pcVar16 = pcVar16 + 2;
        *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
      }
      for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
        pcVar4 = pcVar17;
        pcVar17 = pcVar17 + 1;
        pcVar2 = pcVar16;
        pcVar16 = pcVar16 + 1;
        *pcVar4 = *pcVar2;
      }
      uVar5 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
      uVar26 = 0x10;
      uVar11 = dat_OpenByName((int)uVar5,(int)((ulong)uVar5 >> 0x10),(char)local_2a,uVar27);
      _local_6 = (byte *)CONCAT22(uVar11,local_6);
      uVar24 = (ulong)uVar11;
      pbVar1 = _local_6;
      if (uVar11 == 0) goto LAB_1010_40a9;
      if ((uVar11 == 4) || (uVar11 == 2)) goto LAB_1010_464c;
LAB_1010_3e41:
      ((TakePlayer *)this)->loaded = 0;
      uVar5 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
      pcVar17 = (char *)0x1010;
      dat_Close((char)uVar5,(char)((ulong)uVar5 >> 0x10));
      if (*(long *)&((TakePlayer *)this)->f_000e != 0) {
        GLOBALUNLOCK(0x10,(char)((TakePlayer *)this)->f_000c);
        pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                   (char)((TakePlayer *)this)->f_000c);
        ((TakePlayer *)this)->f_000c = 0;
        (&((TakePlayer *)this)->f_000e)[0] = 0;
        (&((TakePlayer *)this)->f_000e)[1] = 0;
        (&((TakePlayer *)this)->f_0012)[0] = 0;
        (&((TakePlayer *)this)->f_0012)[1] = 0;
        ((TakePlayer *)this)->loaded = 2;
      }
      puVar10 = (undefined1 *)0x6e58;
      goto LAB_1010_45b0;
    }
    pcVar16 = (char *)0x6e4c;
    pcVar17 = local_2a;
    uVar11 = 0xffff;
    do {
      if (uVar11 == 0) break;
      uVar11 = uVar11 - 1;
      pcVar2 = pcVar16;
      pcVar16 = pcVar16 + 1;
    } while (*pcVar2 != '\0');
    uVar11 = ~uVar11;
    pcVar16 = pcVar16 + -uVar11;
    for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
      pcVar4 = pcVar17;
      pcVar17 = pcVar17 + 2;
      pcVar2 = pcVar16;
      pcVar16 = pcVar16 + 2;
      *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
    }
    for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
      pcVar4 = pcVar17;
      pcVar17 = pcVar17 + 1;
      pcVar2 = pcVar16;
      pcVar16 = pcVar16 + 1;
      *pcVar4 = *pcVar2;
    }
    uVar5 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
    uVar26 = 0x10;
    uVar11 = dat_OpenByName((int)uVar5,(int)((ulong)uVar5 >> 0x10),(char)local_2a,uVar27);
    _local_6 = (byte *)CONCAT22(uVar11,local_6);
    uVar24 = (ulong)uVar11;
    pbVar1 = _local_6;
    if (uVar11 == 0) goto LAB_1010_40a9;
    if ((uVar11 != 4) && (uVar11 != 2)) goto LAB_1010_3e41;
LAB_1010_464c:
    ((TakePlayer *)this)->loaded = 0;
  }
  else {
    pbVar1 = _local_6;
    if (local_b == '\0') {
      _local_6 = (byte *)CONCAT22(this._2_2_,&((TakePlayer *)this)->f_0016);
      local_8 = 10;
      do {
        pcVar17 = (char *)0x3604;
        uVar20 = (undefined2)((ulong)_local_6 >> 0x10);
        pbVar14 = (byte *)_local_6;
        uVar11 = 0xffff;
        do {
          if (uVar11 == 0) break;
          uVar11 = uVar11 - 1;
          pcVar2 = pcVar17;
          pcVar17 = pcVar17 + 1;
        } while (*pcVar2 != '\0');
        uVar11 = ~uVar11;
        pbVar18 = (byte *)(pcVar17 + -uVar11);
        pbVar19 = pbVar14;
        for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
          pbVar3 = pbVar19;
          pbVar19 = pbVar19 + 2;
          pbVar1 = pbVar18;
          pbVar18 = pbVar18 + 2;
          *(undefined2 *)pbVar3 = *(undefined2 *)pbVar1;
        }
        for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
          pbVar3 = pbVar19;
          pbVar19 = pbVar19 + 1;
          pbVar1 = pbVar18;
          pbVar18 = pbVar18 + 1;
          *pbVar3 = *pbVar1;
        }
        pbVar18 = pbVar14 + 0x90;
        pcVar17 = (char *)0x3604;
        uVar11 = 0xffff;
        do {
          if (uVar11 == 0) break;
          uVar11 = uVar11 - 1;
          pcVar2 = pcVar17;
          pcVar17 = pcVar17 + 1;
        } while (*pcVar2 != '\0');
        uVar11 = ~uVar11;
        pbVar19 = (byte *)(pcVar17 + -uVar11);
        for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
          pbVar3 = pbVar18;
          pbVar18 = pbVar18 + 2;
          pbVar1 = pbVar19;
          pbVar19 = pbVar19 + 2;
          *(undefined2 *)pbVar3 = *(undefined2 *)pbVar1;
        }
        for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
          pbVar3 = pbVar18;
          pbVar18 = pbVar18 + 1;
          pbVar1 = pbVar19;
          pbVar19 = pbVar19 + 1;
          *pbVar3 = *pbVar1;
        }
        _local_6 = (byte *)CONCAT22(uVar20,pbVar14 + 0xe);
        local_8 = local_8 + -1;
      } while (local_8 != 0);
      ((TakePlayer *)this)->f_00a2 = 0;
      ((TakePlayer *)this)->f_0132 = 0;
      ((TakePlayer *)this)->f_00a4 = 0;
      ((TakePlayer *)this)->f_0134 = 0;
      lVar23 = list_RemoveHead((char)((TakePlayer *)this)->cacheType2,this._2_2_);
      while (lVar23 != 0) {
        uVar26 = SUB21(((TakePlayer *)this)->cacheType2,0);
        list_DeleteHead(uVar26,this._2_2_);
        lVar23 = list_RemoveHead(uVar26,this._2_2_);
      }
      ((TakePlayer *)this)->cacheType0[2] = (void *)0x0;
      lVar23 = list_RemoveHead((char)((TakePlayer *)this)->cacheType0,this._2_2_);
      while (lVar23 != 0) {
        uVar26 = SUB21(((TakePlayer *)this)->cacheType0,0);
        list_DeleteHead(uVar26,this._2_2_);
        lVar23 = list_RemoveHead(uVar26,this._2_2_);
      }
      (&((TakePlayer *)this)->f_0392)[0] = 0;
      (&((TakePlayer *)this)->f_0392)[1] = 0;
      lVar23 = list_RemoveHead((char)((TakePlayer *)this)->cacheType1,this._2_2_);
      while (lVar23 != 0) {
        uVar26 = SUB21(((TakePlayer *)this)->cacheType1,0);
        list_DeleteHead(uVar26,this._2_2_);
        lVar23 = list_RemoveHead(uVar26,this._2_2_);
      }
      uVar26 = 0x10;
      ((TakePlayer *)this)->cacheType2[2] = (void *)0x0;
      pbVar1 = _local_6;
    }
LAB_1010_40a9:
    _local_6 = pbVar1;
    if (*(long *)&((TakePlayer *)this)->f_000e != 0) {
      GLOBALUNLOCK(uVar26,(char)((TakePlayer *)this)->f_000c);
      GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                 (char)((TakePlayer *)this)->f_000c);
      ((TakePlayer *)this)->f_000c = 0;
      (&((TakePlayer *)this)->f_000e)[0] = 0;
      (&((TakePlayer *)this)->f_000e)[1] = 0;
      (&((TakePlayer *)this)->f_0012)[0] = 0;
      (&((TakePlayer *)this)->f_0012)[1] = 0;
      ((TakePlayer *)this)->loaded = 2;
    }
    uVar26 = (undefined1)((ulong)this >> 0x10);
    lVar23 = list_RemoveHead((char)((TakePlayer *)this)->cueList,uVar26);
    while (lVar23 != 0) {
      uVar7 = SUB21(((TakePlayer *)this)->cueList,0);
      list_DeleteHead(uVar7,uVar26);
      lVar23 = list_RemoveHead(uVar7,uVar26);
    }
    (&((TakePlayer *)this)->f_0378)[0] = 0;
    (&((TakePlayer *)this)->f_0378)[1] = 0;
    *(undefined1 *)&((TakePlayer *)this)->f_025d = 1;
    take_SetFlag5b4(((TakePlayer *)this)->pathResolver,4);
    take_SetFlag5b5(((TakePlayer *)this)->pathResolver,1);
    uVar20 = extraout_DX;
    if (((TakePlayer *)this)->curBuffer != (void *)0x0) {
      GLOBALUNLOCK(0x10,(char)((TakePlayer *)this)->curBufferLen);
      GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                 (char)((TakePlayer *)this)->curBufferLen);
      ((TakePlayer *)this)->curBufferLen = 0;
      ((TakePlayer *)this)->curBuffer = (void *)0x0;
      uVar20 = extraout_DX_00;
    }
    if (local_c != '\x05') {
      iVar9 = _fstrrchr(local_1c);
      *(undefined1 *)(iVar9 + 1) = 0;
      pcVar16 = (char *)0x6ea6;
      pcVar17 = local_1c;
      uVar11 = 0xffff;
      do {
        if (uVar11 == 0) break;
        uVar11 = uVar11 - 1;
        pcVar2 = pcVar16;
        pcVar16 = pcVar16 + 1;
      } while (*pcVar2 != '\0');
      uVar11 = ~uVar11;
      pcVar16 = pcVar16 + -uVar11;
      iVar9 = -1;
      do {
        if (iVar9 == 0) break;
        iVar9 = iVar9 + -1;
        pcVar2 = pcVar17;
        pcVar17 = pcVar17 + 1;
      } while (*pcVar2 != '\0');
      pcVar17 = pcVar17 + -1;
      for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
        pcVar4 = pcVar17;
        pcVar17 = pcVar17 + 2;
        pcVar2 = pcVar16;
        pcVar16 = pcVar16 + 2;
        *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
      }
      for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
        pcVar4 = pcVar17;
        pcVar17 = pcVar17 + 1;
        pcVar2 = pcVar16;
        pcVar16 = pcVar16 + 1;
        *pcVar4 = *pcVar2;
      }
    }
    if (local_e == 0) {
LAB_1010_43e4:
      if ((char)((TakePlayer *)this)->f_025d == '\x01') {
        if (local_e == 0) {
          uVar26 = SUB21(local_1c,0);
          uVar20 = (undefined2)local_2e;
          uVar25 = (undefined2)((ulong)local_2e >> 0x10);
        }
        else {
          uVar26 = SUB21(local_c0,0);
          uVar20 = 0xffff;
          uVar25 = 0xffff;
        }
        uVar5 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
        uVar24 = dat_OpenGroup((int)uVar5,(int)((ulong)uVar5 >> 0x10),uVar20,uVar25,uVar26,uVar27);
        uVar20 = (undefined2)(uVar24 >> 0x10);
        iVar9 = (int)uVar24;
        uVar24 = uVar24 & 0xffff;
        if (iVar9 == 0) goto LAB_1010_44a4;
        if ((iVar9 == 4) || (iVar9 == 2)) goto LAB_1010_464c;
        sprintf(local_2c0);
        ((TakePlayer *)this)->loaded = 0;
        uVar5 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
        pcVar17 = (char *)0x1010;
        dat_Close((char)uVar5,(char)((ulong)uVar5 >> 0x10));
        if (*(long *)&((TakePlayer *)this)->f_000e != 0) {
          GLOBALUNLOCK(0x10,(char)((TakePlayer *)this)->f_000c);
          pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
          GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                     (char)((TakePlayer *)this)->f_000c);
          ((TakePlayer *)this)->f_000c = 0;
          (&((TakePlayer *)this)->f_000e)[0] = 0;
          (&((TakePlayer *)this)->f_000e)[1] = 0;
          (&((TakePlayer *)this)->f_0012)[0] = 0;
          (&((TakePlayer *)this)->f_0012)[1] = 0;
          ((TakePlayer *)this)->loaded = 2;
        }
        puVar10 = local_2c0;
      }
      else {
LAB_1010_44a4:
        ((TakePlayer *)this)->loaded = 4;
        iVar9 = _fstrrchr(local_c0);
        *(undefined1 *)(iVar9 + 1) = 0;
        pcVar16 = (char *)0x6ece;
        pcVar17 = local_c0;
        uVar11 = 0xffff;
        do {
          if (uVar11 == 0) break;
          uVar11 = uVar11 - 1;
          pcVar2 = pcVar16;
          pcVar16 = pcVar16 + 1;
        } while (*pcVar2 != '\0');
        uVar11 = ~uVar11;
        pcVar16 = pcVar16 + -uVar11;
        iVar9 = -1;
        do {
          if (iVar9 == 0) break;
          iVar9 = iVar9 + -1;
          pcVar2 = pcVar17;
          pcVar17 = pcVar17 + 1;
        } while (*pcVar2 != '\0');
        pcVar17 = pcVar17 + -1;
        for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
          pcVar4 = pcVar17;
          pcVar17 = pcVar17 + 2;
          pcVar2 = pcVar16;
          pcVar16 = pcVar16 + 2;
          *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
        }
        for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
          pcVar4 = pcVar17;
          pcVar17 = pcVar17 + 1;
          pcVar2 = pcVar16;
          pcVar16 = pcVar16 + 1;
          *pcVar4 = *pcVar2;
        }
        if ((char)((TakePlayer *)this)->f_025d == '\x02') {
          uVar5 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
          uVar11 = dat_ReadFile((int)uVar5,(int)((ulong)uVar5 >> 0x10),
                                (char)((TakePlayer *)this)->f_025d,(char)local_c0,uVar27);
        }
        else {
          iVar9 = _fstrrchr(local_1c);
          *(undefined1 *)(iVar9 + 1) = 0;
          pcVar16 = (char *)0x6ece;
          pcVar17 = local_1c;
          uVar11 = 0xffff;
          do {
            if (uVar11 == 0) break;
            uVar11 = uVar11 - 1;
            pcVar2 = pcVar16;
            pcVar16 = pcVar16 + 1;
          } while (*pcVar2 != '\0');
          uVar11 = ~uVar11;
          pcVar16 = pcVar16 + -uVar11;
          iVar9 = -1;
          do {
            if (iVar9 == 0) break;
            iVar9 = iVar9 + -1;
            pcVar2 = pcVar17;
            pcVar17 = pcVar17 + 1;
          } while (*pcVar2 != '\0');
          pcVar17 = pcVar17 + -1;
          for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
            pcVar4 = pcVar17;
            pcVar17 = pcVar17 + 2;
            pcVar2 = pcVar16;
            pcVar16 = pcVar16 + 2;
            *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
          }
          for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
            pcVar4 = pcVar17;
            pcVar17 = pcVar17 + 1;
            pcVar2 = pcVar16;
            pcVar16 = pcVar16 + 1;
            *pcVar4 = *pcVar2;
          }
          uVar5 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
          uVar11 = dat_ReadFile((int)uVar5,(int)((ulong)uVar5 >> 0x10),
                                (char)((TakePlayer *)this)->f_025d,(char)local_1c,uVar27);
          _local_6 = (byte *)CONCAT22(uVar11,local_6);
        }
        uVar24 = (ulong)uVar11;
        if (uVar11 == 0) goto LAB_1010_4658;
        if ((uVar11 == 4) || (uVar11 == 2)) goto LAB_1010_464c;
        sprintf(local_1c0);
        ((TakePlayer *)this)->loaded = 0;
        uVar5 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
        pcVar17 = (char *)0x1010;
        dat_Close((char)uVar5,(char)((ulong)uVar5 >> 0x10));
        if (*(long *)&((TakePlayer *)this)->f_000e != 0) {
          GLOBALUNLOCK(0x10,(char)((TakePlayer *)this)->f_000c);
          pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
          GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                     (char)((TakePlayer *)this)->f_000c);
          ((TakePlayer *)this)->f_000c = 0;
          (&((TakePlayer *)this)->f_000e)[0] = 0;
          (&((TakePlayer *)this)->f_000e)[1] = 0;
          (&((TakePlayer *)this)->f_0012)[0] = 0;
          (&((TakePlayer *)this)->f_0012)[1] = 0;
          ((TakePlayer *)this)->loaded = 2;
        }
        puVar10 = local_1c0;
      }
      uVar24 = ZEXT24(puVar10);
      if (unaff_SS == 0 && puVar10 == (undefined1 *)0x0) goto LAB_1010_4658;
    }
    else {
      cVar8 = video_PlayAvi((void *)((TakePlayer *)this)->pathResolver,
                            (int)((ulong)((TakePlayer *)this)->pathResolver >> 0x10),local_1c,
                            unaff_SS,(char)local_c0,uVar27);
      _local_6 = (byte *)CONCAT13(cVar8,_local_6);
      if ((cVar8 == '\x01') || (cVar8 == '\x02')) {
        pcVar16 = (char *)0x39ac;
        pcVar17 = local_c0;
        uVar11 = 0xffff;
        do {
          if (uVar11 == 0) break;
          uVar11 = uVar11 - 1;
          pcVar2 = pcVar16;
          pcVar16 = pcVar16 + 1;
        } while (*pcVar2 != '\0');
        uVar11 = ~uVar11;
        pcVar16 = pcVar16 + -uVar11;
        iVar9 = -1;
        do {
          if (iVar9 == 0) break;
          iVar9 = iVar9 + -1;
          pcVar2 = pcVar17;
          pcVar17 = pcVar17 + 1;
        } while (*pcVar2 != '\0');
        pcVar17 = pcVar17 + -1;
        for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
          pcVar4 = pcVar17;
          pcVar17 = pcVar17 + 2;
          pcVar2 = pcVar16;
          pcVar16 = pcVar16 + 2;
          *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
        }
        for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
          pcVar4 = pcVar17;
          pcVar17 = pcVar17 + 1;
          pcVar2 = pcVar16;
          pcVar16 = pcVar16 + 1;
          *pcVar4 = *pcVar2;
        }
        pcVar17 = local_1c;
        pcVar16 = local_c0;
        uVar11 = 0xffff;
        do {
          if (uVar11 == 0) break;
          uVar11 = uVar11 - 1;
          pcVar2 = pcVar17;
          pcVar17 = pcVar17 + 1;
        } while (*pcVar2 != '\0');
        uVar11 = ~uVar11;
        pcVar17 = pcVar17 + -uVar11;
        iVar9 = -1;
        do {
          if (iVar9 == 0) break;
          iVar9 = iVar9 + -1;
          pcVar2 = pcVar16;
          pcVar16 = pcVar16 + 1;
        } while (*pcVar2 != '\0');
        pcVar16 = pcVar16 + -1;
        for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
          pcVar4 = pcVar16;
          pcVar16 = pcVar16 + 2;
          pcVar2 = pcVar17;
          pcVar17 = pcVar17 + 2;
          *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
        }
        for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
          pcVar4 = pcVar16;
          pcVar16 = pcVar16 + 1;
          pcVar2 = pcVar17;
          pcVar17 = pcVar17 + 1;
          *pcVar4 = *pcVar2;
        }
        *(undefined1 *)&((TakePlayer *)this)->f_025d = 1;
        uVar20 = extraout_DX_01;
        goto LAB_1010_43e4;
      }
      if (local_c != '\x05') {
        take_SetFlag5b5(((TakePlayer *)this)->pathResolver,2);
        uVar20 = extraout_DX_02;
        iVar9 = _fstrrchr(local_1c);
        *(undefined1 *)(iVar9 + 1) = 0;
        pcVar16 = (char *)0x6ece;
        pcVar17 = local_1c;
        uVar11 = 0xffff;
        do {
          if (uVar11 == 0) break;
          uVar11 = uVar11 - 1;
          pcVar2 = pcVar16;
          pcVar16 = pcVar16 + 1;
        } while (*pcVar2 != '\0');
        uVar11 = ~uVar11;
        pcVar16 = pcVar16 + -uVar11;
        iVar9 = -1;
        do {
          if (iVar9 == 0) break;
          iVar9 = iVar9 + -1;
          pcVar2 = pcVar17;
          pcVar17 = pcVar17 + 1;
        } while (*pcVar2 != '\0');
        pcVar17 = pcVar17 + -1;
        for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
          pcVar4 = pcVar17;
          pcVar17 = pcVar17 + 2;
          pcVar2 = pcVar16;
          pcVar16 = pcVar16 + 2;
          *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
        }
        for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
          pcVar4 = pcVar17;
          pcVar17 = pcVar17 + 1;
          pcVar2 = pcVar16;
          pcVar16 = pcVar16 + 1;
          *pcVar4 = *pcVar2;
        }
        cVar8 = video_PlayAvi((void *)((TakePlayer *)this)->pathResolver,
                              (int)((ulong)((TakePlayer *)this)->pathResolver >> 0x10),local_1c,
                              unaff_SS,(char)local_c0,uVar27);
        if (cVar8 == '\0') {
          ((TakePlayer *)this)->loaded = 6;
          uVar11 = take_SetFlag5b4(((TakePlayer *)this)->pathResolver,3);
          uVar24 = (ulong)uVar11;
          *(undefined1 *)&((TakePlayer *)this)->f_025d = 2;
          goto LAB_1010_4658;
        }
        take_SetFlag5b4(((TakePlayer *)this)->pathResolver,4);
        pcVar16 = (char *)0x39ac;
        pcVar17 = local_c0;
        uVar11 = 0xffff;
        do {
          if (uVar11 == 0) break;
          uVar11 = uVar11 - 1;
          pcVar2 = pcVar16;
          pcVar16 = pcVar16 + 1;
        } while (*pcVar2 != '\0');
        uVar11 = ~uVar11;
        pcVar16 = pcVar16 + -uVar11;
        iVar9 = -1;
        do {
          if (iVar9 == 0) break;
          iVar9 = iVar9 + -1;
          pcVar2 = pcVar17;
          pcVar17 = pcVar17 + 1;
        } while (*pcVar2 != '\0');
        pcVar17 = pcVar17 + -1;
        for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
          pcVar4 = pcVar17;
          pcVar17 = pcVar17 + 2;
          pcVar2 = pcVar16;
          pcVar16 = pcVar16 + 2;
          *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
        }
        for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
          pcVar4 = pcVar17;
          pcVar17 = pcVar17 + 1;
          pcVar2 = pcVar16;
          pcVar16 = pcVar16 + 1;
          *pcVar4 = *pcVar2;
        }
        pcVar17 = local_1c;
        pcVar16 = local_c0;
        uVar11 = 0xffff;
        do {
          if (uVar11 == 0) break;
          uVar11 = uVar11 - 1;
          pcVar2 = pcVar17;
          pcVar17 = pcVar17 + 1;
        } while (*pcVar2 != '\0');
        uVar11 = ~uVar11;
        pcVar17 = pcVar17 + -uVar11;
        iVar9 = -1;
        do {
          if (iVar9 == 0) break;
          iVar9 = iVar9 + -1;
          pcVar2 = pcVar16;
          pcVar16 = pcVar16 + 1;
        } while (*pcVar2 != '\0');
        pcVar16 = pcVar16 + -1;
        for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
          pcVar4 = pcVar16;
          pcVar16 = pcVar16 + 2;
          pcVar2 = pcVar17;
          pcVar17 = pcVar17 + 2;
          *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
        }
        for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
          pcVar4 = pcVar16;
          pcVar16 = pcVar16 + 1;
          pcVar2 = pcVar17;
          pcVar17 = pcVar17 + 1;
          *pcVar4 = *pcVar2;
        }
        *(undefined1 *)&((TakePlayer *)this)->f_025d = 2;
        uVar20 = extraout_DX_03;
        goto LAB_1010_43e4;
      }
      ((TakePlayer *)this)->loaded = 0;
      uVar5 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
      pcVar17 = (char *)0x1010;
      dat_Close((char)uVar5,(char)((ulong)uVar5 >> 0x10));
      if (*(long *)&((TakePlayer *)this)->f_000e != 0) {
        GLOBALUNLOCK(0x10,(char)((TakePlayer *)this)->f_000c);
        pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                   (char)((TakePlayer *)this)->f_000c);
        ((TakePlayer *)this)->f_000c = 0;
        (&((TakePlayer *)this)->f_000e)[0] = 0;
        (&((TakePlayer *)this)->f_000e)[1] = 0;
        (&((TakePlayer *)this)->f_0012)[0] = 0;
        (&((TakePlayer *)this)->f_0012)[1] = 0;
        ((TakePlayer *)this)->loaded = 2;
      }
      puVar10 = (undefined1 *)0x6eaa;
    }
LAB_1010_45b0:
    uVar20 = (undefined2)((ulong)((TakePlayer *)this)->game >> 0x10);
    pvVar13 = (void *)((TakePlayer *)this)->game;
    uVar5 = *(undefined4 *)((int)pvVar13 + 0x14);
    puVar6 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)pvVar13 + 0x14) + 0xec);
    uVar11 = (*(code *)*puVar6)(pcVar17,(int)uVar5,(int)((ulong)uVar5 >> 0x10),(char)puVar10);
    uVar24 = (ulong)uVar11;
  }
LAB_1010_4658:
  return (int)CONCAT31((int3)(uVar24 >> 8),((TakePlayer *)this)->loaded);
}



// ==== 1010:4664  assetmgr_Query ====

/* [asset] (inferred) */

undefined2 __stdcall16far
assetmgr_Query(TakePlayer *this,int param_2,undefined1 *param_3,undefined1 *param_4,
              undefined4 param_5)

{
  char cVar1;
  void **ppvVar2;
  int iVar3;
  uint uVar4;
  undefined2 uVar5;
  uint uVar6;
  undefined2 unaff_SS;
  undefined4 uVar7;
  undefined2 in_stack_0000000a;
  undefined1 *puVar8;
  long local_e;
  undefined4 local_a;
  void **local_6;
  int local_4;
  
  cVar1 = path_Resolve(((TakePlayer *)this)->pathResolver,param_4);
  local_a._2_2_ = CONCAT11(cVar1,local_a._2_1_);
  local_e = 0;
  ppvVar2 = (void **)0x0;
  local_4 = 0;
  if (cVar1 == '\x02') {
    ppvVar2 = ((TakePlayer *)this)->cacheType2;
    local_4 = this._2_2_;
  }
  if (cVar1 == '\0') {
    ppvVar2 = ((TakePlayer *)this)->cacheType0;
    local_4 = this._2_2_;
  }
  if (cVar1 == '\x01') {
    ppvVar2 = ((TakePlayer *)this)->cacheType1;
    local_4 = this._2_2_;
  }
  if (local_4 != 0 || ppvVar2 != (void **)0x0) {
    local_e = list_RemoveHead(ppvVar2,local_4);
    if (local_e != 0) {
      local_6 = ppvVar2;
      do {
        puVar8 = param_4;
        uVar7 = list_GetData(ppvVar2,local_4,local_e);
        local_a = uVar7;
        iVar3 = _fstricmp((int)uVar7 + 4,(int)((ulong)uVar7 >> 0x10),puVar8);
        if (iVar3 == 0) goto LAB_1010_4728;
        list_Next(ppvVar2,local_4,&local_e,unaff_SS);
      } while (local_e != 0);
    }
  }
  local_a = 0;
LAB_1010_4728:
  uVar6 = (uint)((ulong)local_a >> 0x10);
  uVar4 = (uint)local_a;
  if ((uVar6 | uVar4) == 0) {
    uVar5 = 6;
    *param_3 = 6;
  }
  else {
    *param_3 = *(undefined1 *)(uVar4 + 0x20);
    *_param_2 = *(undefined1 *)(uVar4 + 0x21);
    uVar5 = CONCAT11((char)((uVar6 | uVar4) >> 8),*(undefined1 *)(uVar4 + 0x20));
  }
  return uVar5;
}



// ==== 1010:4768  assetmgr_Release ====

/* [asset] (inferred) */

undefined2 __stdcall16far assetmgr_Release(TakePlayer *this,char param_2,undefined4 param_3)

{
  undefined2 *puVar1;
  byte bVar2;
  void **ppvVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  byte extraout_AH;
  ulong uVar7;
  void *pvVar8;
  undefined2 uVar9;
  char *pcVar10;
  char *pcVar11;
  undefined2 unaff_SS;
  undefined4 uVar12;
  undefined4 uVar13;
  long local_10;
  char local_b;
  uint local_8;
  void **local_6;
  uint local_4;
  
  local_b = path_Resolve((void *)((TakePlayer *)this)->pathResolver,
                         (int)((ulong)((TakePlayer *)this)->pathResolver >> 0x10),param_3);
  local_10 = 0;
  ppvVar3 = (void **)0x0;
  local_4 = 0;
  if (local_b == '\x02') {
    ppvVar3 = ((TakePlayer *)this)->cacheType2;
    local_4 = this._2_2_;
  }
  if (local_b == '\0') {
    ppvVar3 = ((TakePlayer *)this)->cacheType0;
    local_4 = this._2_2_;
  }
  if (local_b == '\x01') {
    ppvVar3 = ((TakePlayer *)this)->cacheType1;
    local_4 = this._2_2_;
  }
  if ((local_4 != 0 || ppvVar3 != (void **)0x0) &&
     (local_10 = list_RemoveHead(ppvVar3,local_4), local_10 != 0)) {
    local_6 = ppvVar3;
    do {
      uVar13 = param_3;
      uVar12 = list_GetData();
      local_8 = (uint)((ulong)uVar12 >> 0x10);
      uVar4 = (uint)uVar12;
      pcVar10 = (char *)0x1000;
      iVar5 = _fstricmp(uVar4 + 4,local_8,uVar13);
      if (iVar5 == 0) {
        local_4 = local_8;
        goto LAB_1010_47da;
      }
      list_Next(ppvVar3,local_4,&local_10,unaff_SS);
    } while (local_10 != 0);
  }
  pcVar10 = (char *)0x1010;
  uVar4 = 0;
  local_4 = 0;
LAB_1010_47da:
  bVar2 = (byte)((local_4 | uVar4) >> 8);
  if ((local_4 | uVar4) == 0) {
    uVar9 = 6;
  }
  else {
    uVar6 = CONCAT11(bVar2,param_2);
    if (*(char *)(uVar4 + 0x20) != param_2) {
      if ((param_2 == '\x02') && (local_b == '\0')) {
        local_8 = local_4;
        pcVar11 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        uVar13 = GLOBALLOCK(pcVar10,*(undefined2 *)(uVar4 + 0x12));
        uVar6 = (uint)((ulong)uVar13 >> 0x10);
        *(undefined2 *)(uVar4 + 0x14) = (int)uVar13;
        *(uint *)(uVar4 + 0x16) = uVar6;
        uVar6 = uVar6 | *(uint *)(uVar4 + 0x14);
        if (uVar6 == 0) {
          ((TakePlayer *)this)->loaded = 0;
          uVar13 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
          pcVar10 = (char *)0x1010;
          dat_Close((int)uVar13,(int)((ulong)uVar13 >> 0x10));
          if (*(long *)&((TakePlayer *)this)->f_000e != 0) {
            GLOBALUNLOCK(0x1010,((TakePlayer *)this)->f_000c);
            pcVar10 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
            GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                       ((TakePlayer *)this)->f_000c);
            ((TakePlayer *)this)->f_000c = 0;
            (&((TakePlayer *)this)->f_000e)[0] = 0;
            (&((TakePlayer *)this)->f_000e)[1] = 0;
            (&((TakePlayer *)this)->f_0012)[0] = 0;
            (&((TakePlayer *)this)->f_0012)[1] = 0;
            ((TakePlayer *)this)->loaded = 2;
          }
          uVar9 = (undefined2)((ulong)((TakePlayer *)this)->game >> 0x10);
          pvVar8 = (void *)((TakePlayer *)this)->game;
          puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)pvVar8 + 0x14) + 0xec);
          (*(code *)*puVar1)(pcVar10,*(undefined4 *)((int)pvVar8 + 0x14),0x6f1e,0x1010);
          return (int)CONCAT31((uint3)extraout_AH,7);
        }
      }
      else {
        local_8 = local_4;
        pcVar11 = pcVar10;
      }
      uVar7 = (ulong)uVar6;
      if ((*(char *)(uVar4 + 0x20) == '\x02') && (local_b == '\0')) {
        GLOBALUNLOCK(pcVar11,*(undefined2 *)(uVar4 + 0x12));
        uVar7 = 0;
        *(undefined4 *)(uVar4 + 0x14) = 0;
      }
      if (*(char *)(uVar4 + 0x20) != '\0') {
        *(undefined1 *)(uVar4 + 0x22) = 0;
      }
      *(char *)(uVar4 + 0x20) = param_2;
      return (int)CONCAT31((int3)(uVar7 >> 8),8);
    }
    uVar9 = (undefined2)CONCAT31((uint3)bVar2,8);
  }
  return uVar9;
}



// ==== 1010:495e  assetmgr_LoadAsset72c2 ====

/* [asset] constructs vtable-72c2 asset; type 2 list at +0x3a2 (inferred) */

undefined2 __stdcall16far assetmgr_LoadAsset72c2(TakePlayer *this,undefined4 param_2,char *param_3)

{
  char *pcVar1;
  short sVar2;
  undefined2 *puVar3;
  void **ppvVar4;
  long lVar5;
  undefined1 auVar6 [4];
  char cVar7;
  void **ppvVar8;
  int iVar9;
  undefined2 *puVar10;
  byte extraout_AH;
  uint uVar11;
  undefined2 extraout_DX;
  undefined2 extraout_DX_00;
  uint uVar12;
  short sVar13;
  void *pvVar14;
  char *pcVar15;
  undefined2 uVar16;
  char *pcVar17;
  undefined2 unaff_SS;
  long lVar18;
  undefined4 uVar19;
  void **ppvVar20;
  undefined1 uVar21;
  char *pcVar22;
  uint local_12;
  undefined4 local_e;
  void **local_a;
  undefined1 auStack_8 [4];
  undefined2 local_4;
  
  cVar7 = path_Resolve((void *)((TakePlayer *)this)->pathResolver,
                       (char)((ulong)((TakePlayer *)this)->pathResolver >> 0x10),param_3);
  local_4 = CONCAT11(cVar7,(undefined1)local_4);
  local_e = (undefined2 *)0x0;
  ppvVar8 = (void **)0x0;
  auStack_8._0_2_ = 0;
  if (cVar7 == '\x02') {
    ppvVar8 = ((TakePlayer *)this)->cacheType2;
    auStack_8._0_2_ = this._2_2_;
  }
  if (cVar7 == '\0') {
    ppvVar8 = ((TakePlayer *)this)->cacheType0;
    auStack_8._0_2_ = this._2_2_;
  }
  if (cVar7 == '\x01') {
    ppvVar8 = ((TakePlayer *)this)->cacheType1;
    auStack_8._0_2_ = this._2_2_;
  }
  if (auStack_8._0_2_ != 0 || ppvVar8 != (void **)0x0) {
    local_e = (undefined2 *)list_RemoveHead(ppvVar8,auStack_8._0_2_);
    if (local_e != (undefined2 *)0x0) {
      local_a = ppvVar8;
      do {
        lVar18 = list_GetData(ppvVar8,auStack_8._0_2_,(int)local_e,(char)((ulong)local_e >> 0x10));
        unique0x100003ee = lVar18;
        iVar9 = _fstricmp((int)lVar18 + 4,(char)((ulong)lVar18 >> 0x10));
        if (iVar9 == 0) {
          lVar18 = stack0xfffa;
          lVar5 = stack0xfffa;
          goto LAB_1010_4a2a;
        }
        list_Next(ppvVar8,auStack_8[0],&local_e,unaff_SS);
      } while (local_e != (undefined2 *)0x0);
    }
  }
  lVar18 = unique0x100002b5;
  lVar5 = 0;
LAB_1010_4a2a:
  uVar16 = (undefined2)((ulong)lVar5 >> 0x10);
  local_4 = (uint)((ulong)lVar18 >> 0x10);
  if (lVar5 == 0) {
    cVar7 = '\x06';
  }
  else {
    cVar7 = *(char *)((int)lVar5 + 0x20);
  }
  uVar21 = (undefined1)((ulong)this >> 0x10);
  if ((cVar7 == '\0') || (cVar7 == '\x01')) {
    auStack_8._0_2_ = uVar16;
    unique0x100003fa = lVar18;
    if (cVar7 == '\0') {
      assetmgr_Release(this,'\x01',param_3);
      uVar16 = extraout_DX_00;
    }
    lVar18 = CONCAT22(uVar16,auStack_8._0_2_);
    local_12 = 1;
  }
  else {
    auStack_8._0_2_ = 0;
    auStack_8._2_2_ = 0;
    lVar18 = list_RemoveHead((void **)CONCAT22(this._2_2_,((TakePlayer *)this)->cueList));
    auStack_8._2_2_ = SUB42((ulong)lVar18 >> 0x10,0);
    auVar6 = (undefined1  [4])lVar18;
    while (auVar6 != (undefined1  [4])0x0) {
      auStack_8._0_2_ = SUB42(auVar6,0);
      pcVar22 = param_3;
      uVar19 = list_GetData(((TakePlayer *)this)->cueList,this._2_2_,auStack_8._0_2_,
                            (char)((ulong)auVar6 >> 0x10));
      auStack_8 = auVar6;
      uVar16 = (undefined2)((ulong)uVar19 >> 0x10);
      iVar9 = _fstricmp((int)uVar19 + 4,(char)((ulong)uVar19 >> 0x10),pcVar22);
      lVar18 = CONCAT22(uVar16,auStack_8._0_2_);
      if (iVar9 == 0) {
        local_4 = CONCAT11(1,(undefined1)local_4);
        goto LAB_1010_4ada;
      }
      list_Next(((TakePlayer *)this)->cueList,uVar21,auStack_8,unaff_SS);
      lVar18 = CONCAT22(extraout_DX,auStack_8._0_2_);
      auVar6 = auStack_8;
    }
    local_4 = local_4 & 0xff;
LAB_1010_4ada:
    local_12 = local_4 >> 8;
  }
  uVar11 = (uint)((ulong)lVar18 >> 0x10);
  auStack_8._0_2_ = SUB42(lVar18,0);
  puVar10 = (undefined2 *)operator_new();
  ppvVar4 = (void **)CONCAT22(auStack_8._0_2_,local_a);
  if (uVar11 == 0 && puVar10 == (undefined2 *)0x0) {
    puVar10 = (undefined2 *)0x0;
    local_e = (undefined2 *)((ulong)local_e & 0xffff);
  }
  else {
    *puVar10 = 0x2d12;
    puVar10[1] = 0x1010;
    *puVar10 = 0x72c2;
    puVar10[1] = 0x1010;
    *(undefined1 *)(puVar10 + 2) = 0;
    *(undefined4 *)(puVar10 + 9) = 0;
    *(undefined4 *)(puVar10 + 0xb) = 0;
    *(undefined4 *)(puVar10 + 0xd) = 0;
    puVar10[0xf] = 0xffff;
    local_e = (undefined2 *)CONCAT22(uVar11,(undefined2)local_e);
  }
  local_4 = uVar11;
  if (local_e._2_2_ == 0 && puVar10 == (undefined2 *)0x0) {
    ppvVar20 = (void **)assetmgr_EvictIfNeeded(this,0x20);
    auStack_8._0_2_ = SUB42((ulong)ppvVar20 >> 0x10,0);
    if (ppvVar20 == (void **)0x0) {
      ppvVar4 = (void **)0x0;
    }
    else {
      do {
        uVar11 = (uint)((ulong)ppvVar20 >> 0x10);
        local_a = (void **)ppvVar20;
        ppvVar4 = (void **)CONCAT22(auStack_8._0_2_,local_a);
        if (local_e._2_2_ != 0 || puVar10 != (undefined2 *)0x0) break;
        puVar10 = (undefined2 *)operator_new();
        uVar12 = uVar11 | (uint)puVar10;
        if (uVar12 == 0) {
          uVar12 = 0;
          puVar10 = (undefined2 *)0x0;
          local_e = (undefined2 *)((ulong)local_e & 0xffff);
        }
        else {
          *puVar10 = 0x2d12;
          puVar10[1] = 0x1010;
          *puVar10 = 0x72c2;
          puVar10[1] = 0x1010;
          *(undefined1 *)(puVar10 + 2) = 0;
          *(undefined4 *)(puVar10 + 9) = 0;
          *(undefined4 *)(puVar10 + 0xb) = 0;
          *(undefined4 *)(puVar10 + 0xd) = 0;
          puVar10[0xf] = 0xffff;
          local_e = (undefined2 *)CONCAT22(uVar11,(undefined2)local_e);
        }
        ppvVar20 = (void **)CONCAT22(uVar12,local_a);
        local_4 = uVar11;
        if (local_e._2_2_ == 0 && puVar10 == (undefined2 *)0x0) {
          ppvVar20 = (void **)assetmgr_EvictIfNeeded(this,0x20);
          auStack_8._0_2_ = SUB42((ulong)ppvVar20 >> 0x10,0);
        }
        local_a = (void **)ppvVar20;
        ppvVar4 = (void **)0x0;
      } while ((void **)CONCAT22(auStack_8._0_2_,local_a) != (void **)0x0);
    }
    if (local_e._2_2_ == 0 && puVar10 == (undefined2 *)0x0) {
      ((TakePlayer *)this)->loaded = 0;
      pcVar17 = (char *)0x1010;
      _local_a = ppvVar4;
      dat_Close(*(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18));
      if (*(long *)&((TakePlayer *)this)->f_000e != 0) {
        GLOBALUNLOCK(0x1010,((TakePlayer *)this)->f_000c);
        pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        GLOBALFREE(0xf0,((TakePlayer *)this)->f_000c);
        ((TakePlayer *)this)->f_000c = 0;
        (&((TakePlayer *)this)->f_000e)[0] = 0;
        (&((TakePlayer *)this)->f_000e)[1] = 0;
        (&((TakePlayer *)this)->f_0012)[0] = 0;
        (&((TakePlayer *)this)->f_0012)[1] = 0;
        ((TakePlayer *)this)->loaded = 2;
      }
      uVar16 = (undefined2)((ulong)((TakePlayer *)this)->game >> 0x10);
      pvVar14 = (void *)((TakePlayer *)this)->game;
      uVar19 = *(undefined4 *)((int)pvVar14 + 0x14);
      puVar3 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)pvVar14 + 0x14) + 0xec);
      (*(code *)*puVar3)(pcVar17,(int)uVar19,(int)((ulong)uVar19 >> 0x10),0x6f52,0x10);
      return (int)CONCAT31((uint3)extraout_AH,9);
    }
  }
  local_e = (undefined2 *)CONCAT22(local_e._2_2_,puVar10);
  pcVar17 = (char *)(puVar10 + 2);
  uVar11 = 0xffff;
  do {
    if (uVar11 == 0) break;
    uVar11 = uVar11 - 1;
    pcVar22 = (char *)param_3;
    param_3._0_2_ = (char *)param_3 + 1;
  } while (*pcVar22 != '\0');
  uVar11 = ~uVar11;
  pcVar15 = (char *)param_3 + -uVar11;
  for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
    pcVar1 = pcVar17;
    pcVar17 = pcVar17 + 2;
    pcVar22 = pcVar15;
    pcVar15 = pcVar15 + 2;
    *(undefined2 *)pcVar1 = *(undefined2 *)pcVar22;
  }
  for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
    pcVar1 = pcVar17;
    pcVar17 = pcVar17 + 1;
    pcVar22 = pcVar15;
    pcVar15 = pcVar15 + 1;
    *pcVar1 = *pcVar22;
  }
  *(undefined4 *)(puVar10 + 0xb) = param_2;
  *(undefined4 *)(puVar10 + 9) = param_2;
  puVar10[0xf] = 0xffff;
  if (local_12 == 0) {
    *(undefined4 *)(puVar10 + 0xd) = 1;
  }
  else {
    *(undefined4 *)(puVar10 + 0xd) = 0;
  }
  _local_a = ppvVar4;
  list_Find(((TakePlayer *)this)->cueList,uVar21,local_e);
  uVar19 = list_RemoveHead(((TakePlayer *)this)->cueList,this._2_2_);
  sVar13 = (short)((ulong)uVar19 >> 0x10);
  ((TakePlayer *)this)->f_0378 = (short)uVar19;
  ((TakePlayer *)this)->f_037a = sVar13;
  sVar2 = ((TakePlayer *)this)->f_0378;
  ((TakePlayer *)this)->f_037c = sVar2;
  ((TakePlayer *)this)->f_037e = sVar13;
  return (int)CONCAT31((uint3)(byte)((uint)sVar2 >> 8),8);
}



// ==== 1010:4d2a  take_ProcessCueList ====

/* [take] walks list +0x380 (timed entries; inferred) */

undefined2 __stdcall16far take_ProcessCueList(TakePlayer *this)

{
  char cVar1;
  int iVar2;
  void **ppvVar3;
  int iVar4;
  void *pvVar5;
  short sVar6;
  byte extraout_AH;
  ulong uVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined4 uVar10;
  void *pvVar11;
  undefined4 local_20;
  undefined4 local_1c;
  int local_18;
  int iStack_16;
  undefined1 local_14;
  char local_13;
  undefined4 local_12;
  void **local_e;
  int iStack_c;
  int local_a;
  undefined2 local_8;
  undefined4 local_6;
  
  iVar4 = this._2_2_;
  iVar2 = list_GetHead(((TakePlayer *)this)->cueList,this._2_2_);
  local_20 = CONCAT22(iVar4,iVar2);
  local_12 = (void *)0x7fffffff;
  if (iVar4 != 0 || iVar2 != 0) {
    do {
      local_6 = (void *)0x0;
      iVar4 = this._2_2_;
      iVar2 = list_GetData(((TakePlayer *)this)->cueList,this._2_2_,local_20);
      _local_18 = CONCAT22(iVar4,iVar2);
      if (0 < *(long *)(iVar2 + 0x1a)) {
        cVar1 = path_Resolve((void *)((TakePlayer *)this)->pathResolver,
                             (int)((ulong)((TakePlayer *)this)->pathResolver >> 0x10),iVar2 + 4,
                             iVar4);
        local_8 = CONCAT11(cVar1,(undefined1)local_8);
        local_1c = 0;
        iStack_c = 0;
        ppvVar3 = (void **)0x0;
        if (cVar1 == '\x02') {
          ppvVar3 = ((TakePlayer *)this)->cacheType2;
          iStack_c = this._2_2_;
          iVar4 = this._2_2_;
        }
        if (cVar1 == '\0') {
          ppvVar3 = ((TakePlayer *)this)->cacheType0;
          iStack_c = this._2_2_;
          iVar4 = this._2_2_;
        }
        if (cVar1 == '\x01') {
          ppvVar3 = ((TakePlayer *)this)->cacheType1;
          iStack_c = this._2_2_;
          iVar4 = this._2_2_;
        }
        local_e = (void **)0x0;
        if (iStack_c != 0 || ppvVar3 != (void **)0x0) {
          local_e = ppvVar3;
          iVar2 = list_RemoveHead(ppvVar3,iStack_c);
          ppvVar3 = local_e;
          local_1c = CONCAT22(iVar4,iVar2);
          if (iVar4 != 0 || iVar2 != 0) {
            iVar4 = local_18;
            do {
              uVar10 = CONCAT22(iStack_16,iVar4 + 4);
              iVar2 = iStack_16;
              local_a = list_GetData(ppvVar3,iStack_c,(int)local_1c,(int)((ulong)local_1c >> 0x10));
              local_8 = iVar2;
              iVar2 = _fstricmp(local_a + 4,iVar2,uVar10);
              if (iVar2 == 0) {
                iVar4 = local_a;
                iVar2 = local_8;
                goto LAB_1010_4e53;
              }
              list_Next(ppvVar3,iStack_c,&local_1c,unaff_SS);
            } while (local_1c != 0);
          }
        }
        iVar4 = 0;
        iVar2 = 0;
LAB_1010_4e53:
        _local_e = (void **)CONCAT22(iVar2,local_e);
        if (iVar2 == 0 && iVar4 == 0) {
          local_13 = '\x06';
        }
        else {
          local_14 = *(undefined1 *)(iVar4 + 0x21);
          local_13 = *(char *)(iVar4 + 0x20);
        }
        if (local_13 == '\x06') {
          iVar4 = (int)_local_18 + 4;
          pvVar5 = (void *)video_Prepare((void *)((TakePlayer *)this)->pathResolver,
                                         (int)((ulong)((TakePlayer *)this)->pathResolver >> 0x10),
                                         CONCAT11((char)((uint)iVar4 >> 8),
                                                  (char)((TakePlayer *)this)->f_025d),iVar4);
          local_6 = (void *)CONCAT22(iVar2,pvVar5);
        }
      }
      iVar4 = (local_12._2_2_ - local_6._2_2_) - (uint)((void *)local_12 < (void *)local_6);
      uVar9 = (undefined2)((ulong)_local_18 >> 0x10);
      iVar2 = (int)_local_18;
      iVar8 = (*(int *)(iVar2 + 0x14) - local_6._2_2_) -
              (uint)((void *)*(uint *)(iVar2 + 0x12) < (void *)local_6);
      if ((iVar8 < iVar4) ||
         ((iVar8 <= iVar4 &&
          ((uint)((int)*(uint *)(iVar2 + 0x12) - (int)(void *)local_6) <=
           (uint)((int)(void *)local_12 - (int)(void *)local_6))))) {
        uVar7 = (*(long *)(iVar2 + 0x16) - (long)local_6) - 0x1e;
        iVar4 = (int)(uVar7 >> 0x10);
      }
      else {
        uVar7 = (ulong)(uint)((int)(void *)local_12 - (int)(void *)local_6);
        iVar4 = (local_12._2_2_ - local_6._2_2_) - (uint)((void *)local_12 < (void *)local_6);
      }
      *(undefined2 *)(iVar2 + 0x12) = (int)uVar7;
      *(int *)(iVar2 + 0x14) = iVar4;
      local_12 = (void *)*(undefined4 *)(iVar2 + 0x12);
      list_Prev(((TakePlayer *)this)->cueList,this._2_2_,&local_20,unaff_SS);
    } while (local_20 != 0);
  }
  iVar4 = this._2_2_;
  sVar6 = list_RemoveHead(((TakePlayer *)this)->cueList,this._2_2_);
  ((TakePlayer *)this)->f_0378 = sVar6;
  ((TakePlayer *)this)->f_037a = iVar4;
  ((TakePlayer *)this)->f_037c = ((TakePlayer *)this)->f_0378;
  ((TakePlayer *)this)->f_037e = iVar4;
  ((TakePlayer *)this)->cacheType1[2] = local_12;
  if ((long)local_12 < 0) {
    pvVar11 = local_12;
  }
  else {
    pvVar11 = (void *)0x0;
  }
  ref_SetFirst((Game *)((TakePlayer *)this)->owner,(int)((ulong)((TakePlayer *)this)->owner >> 0x10)
               ,pvVar11);
  return (int)CONCAT31((uint3)extraout_AH,1);
}



// ==== 1010:4f8c  audio_LoadTrack ====

/* [audio] Audio/Sfx executors (inferred) */

undefined2 __stdcall16far
audio_LoadTrack(TakePlayer *this,undefined4 *param_2,undefined4 *param_3,undefined2 *param_4,
               undefined4 param_5)

{
  undefined2 *puVar1;
  void **ppvVar2;
  int iVar3;
  int iVar4;
  byte extraout_AH;
  void *pvVar5;
  undefined2 uVar6;
  char *pcVar7;
  undefined2 unaff_SS;
  undefined4 uVar8;
  undefined4 uVar9;
  long local_10;
  int local_a;
  char local_7;
  void **local_6;
  int iStack_4;
  
  local_7 = path_Resolve((void *)((TakePlayer *)this)->pathResolver,
                         (int)((ulong)((TakePlayer *)this)->pathResolver >> 0x10),param_5);
  local_10 = 0;
  ppvVar2 = (void **)0x0;
  iStack_4 = 0;
  if (local_7 == '\x02') {
    ppvVar2 = ((TakePlayer *)this)->cacheType2;
    iStack_4 = this._2_2_;
  }
  if (local_7 == '\0') {
    ppvVar2 = ((TakePlayer *)this)->cacheType0;
    iStack_4 = this._2_2_;
  }
  if (local_7 == '\x01') {
    ppvVar2 = ((TakePlayer *)this)->cacheType1;
    iStack_4 = this._2_2_;
  }
  if ((iStack_4 != 0 || ppvVar2 != (void **)0x0) &&
     (local_10 = list_RemoveHead(ppvVar2,iStack_4), local_10 != 0)) {
    local_6 = ppvVar2;
    do {
      uVar9 = param_5;
      uVar8 = list_GetData();
      local_a = (int)((ulong)uVar8 >> 0x10);
      iVar4 = (int)uVar8;
      uVar6 = 0x1000;
      iVar3 = _fstricmp(iVar4 + 4,local_a,uVar9);
      if (iVar3 == 0) {
        iStack_4 = local_a;
        goto LAB_1010_5051;
      }
      list_Next(ppvVar2,iStack_4,&local_10,unaff_SS);
    } while (local_10 != 0);
  }
  uVar6 = 0x1010;
  iVar4 = 0;
  iStack_4 = 0;
LAB_1010_5051:
  local_a = iStack_4;
  if (iStack_4 == 0 && iVar4 == 0) {
    *param_4 = 0;
    *param_3 = 0;
    return 6;
  }
  if (*(void ***)&((TakePlayer *)this)->f_0378 != *(void ***)&((TakePlayer *)this)->f_037c) {
    local_6 = (void **)*(void ***)&((TakePlayer *)this)->f_037c;
    iStack_4 = ((TakePlayer *)this)->f_037e;
    list_Next(((TakePlayer *)this)->cueList,this._2_2_,&((TakePlayer *)this)->f_037c,this._2_2_);
    uVar6 = 0x1010;
    list_RemoveNode(((TakePlayer *)this)->cueList,this._2_2_,local_6,iStack_4);
  }
  if (*(char *)(iVar4 + 0x20) == '\x02') {
    *param_4 = *(undefined2 *)(iVar4 + 0x12);
    if (local_7 == '\0') goto LAB_1010_5101;
    *param_3 = 0;
  }
  else {
    if (local_7 != '\0') {
      *(undefined1 *)(iVar4 + 0x20) = 2;
      *param_4 = *(undefined2 *)(iVar4 + 0x12);
      *param_2 = *(undefined4 *)(iVar4 + 0x18);
      uVar9 = 0;
      *param_3 = 0;
      goto LAB_1010_51de;
    }
    uVar9 = GLOBALLOCK(uVar6,*(undefined2 *)(iVar4 + 0x12));
    iVar3 = (int)((ulong)uVar9 >> 0x10);
    *(undefined2 *)(iVar4 + 0x14) = (int)uVar9;
    *(int *)(iVar4 + 0x16) = iVar3;
    if (iVar3 == 0 && *(int *)(iVar4 + 0x14) == 0) {
      ((TakePlayer *)this)->loaded = 0;
      uVar9 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
      pcVar7 = (char *)0x1010;
      dat_Close((int)uVar9,(int)((ulong)uVar9 >> 0x10));
      if (*(long *)&((TakePlayer *)this)->f_000e != 0) {
        GLOBALUNLOCK(0x1010,((TakePlayer *)this)->f_000c);
        pcVar7 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                   ((TakePlayer *)this)->f_000c);
        ((TakePlayer *)this)->f_000c = 0;
        (&((TakePlayer *)this)->f_000e)[0] = 0;
        (&((TakePlayer *)this)->f_000e)[1] = 0;
        (&((TakePlayer *)this)->f_0012)[0] = 0;
        (&((TakePlayer *)this)->f_0012)[1] = 0;
        ((TakePlayer *)this)->loaded = 2;
      }
      uVar6 = (undefined2)((ulong)((TakePlayer *)this)->game >> 0x10);
      pvVar5 = (void *)((TakePlayer *)this)->game;
      puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)pvVar5 + 0x14) + 0xec);
      (*(code *)*puVar1)(pcVar7,*(undefined4 *)((int)pvVar5 + 0x14),0x6f86,0x1010);
      return (int)CONCAT31((uint3)extraout_AH,7);
    }
    *(undefined1 *)(iVar4 + 0x20) = 2;
    *param_4 = *(undefined2 *)(iVar4 + 0x12);
LAB_1010_5101:
    *param_3 = *(undefined4 *)(iVar4 + 0x14);
  }
  uVar9 = *(undefined4 *)(iVar4 + 0x18);
  *param_2 = uVar9;
LAB_1010_51de:
  return (int)CONCAT31((int3)((ulong)uVar9 >> 8),8);
}



// ==== 1010:51e8  assetmgr_GetCurrentBuffer ====

/* [asset] +0x388/+0x38c (inferred) */

undefined2 __stdcall16far
assetmgr_GetCurrentBuffer(TakePlayer *this,undefined4 *param_2,undefined4 *param_3)

{
  TakePlayer *pTVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)this >> 0x10);
  pTVar1 = (TakePlayer *)this;
  if ((pTVar1->curBuffer == (void *)0x0) || (pTVar1->curBufferLen == 0)) {
    uVar2 = 0;
  }
  else {
    *param_3 = pTVar1->curBuffer;
    *param_2 = *(undefined4 *)&pTVar1->f_038e;
    uVar2 = 1;
  }
  return uVar2;
}



// ==== 1010:5226  take_ResetCounters ====

/* [take] +0x36c..+0x374 (inferred) */

void __stdcall16far take_ResetCounters(TakePlayer *this)

{
  char *pcVar1;
  char *pcVar2;
  void **ppvVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  ulong uVar7;
  char *pcVar8;
  char *pcVar9;
  undefined2 unaff_SS;
  undefined1 local_98 [132];
  undefined4 local_14;
  undefined4 local_10;
  void **local_c;
  uint uStack_a;
  int local_8;
  uint local_4;
  
  local_14 = 0;
  uVar7 = 0;
  ppvVar3 = (void **)0x0;
  _local_c = (void **)ZEXT24(local_c);
  local_10 = 0;
  if (((TakePlayer *)this)->counter370 < ((TakePlayer *)this)->counter36c) {
    ((TakePlayer *)this)->counter370 = ((TakePlayer *)this)->counter36c;
  }
  ((TakePlayer *)this)->counter36c = 0;
  ((TakePlayer *)this)->counter374 = 0;
  local_8 = 0;
  do {
    if (local_8 == 0) {
      ppvVar3 = ((TakePlayer *)this)->cacheType2;
LAB_1010_52a0:
      uVar7 = (ulong)this._2_2_;
      _local_c = (void **)CONCAT22(this._2_2_,local_c);
    }
    else {
      if (local_8 == 1) {
        ppvVar3 = ((TakePlayer *)this)->cacheType0;
        goto LAB_1010_52a0;
      }
      if (local_8 == 2) {
        ppvVar3 = ((TakePlayer *)this)->cacheType1;
        goto LAB_1010_52a0;
      }
    }
    iVar4 = list_RemoveHead(ppvVar3,(int)((ulong)_local_c >> 0x10));
    local_14 = CONCAT22((int)uVar7,iVar4);
    if ((int)uVar7 != 0 || iVar4 != 0) {
      _local_c = (void **)CONCAT22(uStack_a,ppvVar3);
      do {
        iVar4 = list_GetData(_local_c,local_14);
        local_10 = CONCAT22((int)uVar7,(int)local_10);
        list_Next(_local_c,&local_14,unaff_SS);
        ((TakePlayer *)this)->counter36c =
             ((TakePlayer *)this)->counter36c + *(long *)(iVar4 + 0x18);
        if (local_8 == 1) {
          uVar6 = local_10._2_2_;
          uVar5 = _fstrrchr();
          uVar7 = (ulong)(uVar6 | uVar5);
          local_4 = uVar6;
          if (((((uVar6 | uVar5) != 0) && ((*(byte *)(*(char *)(uVar5 + 1) + 0xa87) & 4) != 0)) &&
              ((*(byte *)(*(char *)(uVar5 + 2) + 0xa87) & 4) != 0)) &&
             ((*(byte *)(*(char *)(uVar5 + 3) + 0xa87) & 4) != 0)) {
            ((TakePlayer *)this)->counter374 = ((TakePlayer *)this)->counter374 + 1;
          }
        }
      } while (local_14 != 0);
      local_10 = CONCAT22(local_10._2_2_,iVar4);
      ppvVar3 = local_c;
    }
    local_8 = local_8 + 1;
  } while (local_8 < 3);
  if (DAT_1030_0274 != 0) {
    if (((TakePlayer *)this)->counter370 <= ((TakePlayer *)this)->counter36c) {
      if (local_10 == 0) {
        return;
      }
      pcVar8 = (char *)((int)local_10 + 4);
      uVar6 = 0xffff;
      do {
        if (uVar6 == 0) break;
        uVar6 = uVar6 - 1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
      } while (*pcVar1 != '\0');
      uVar6 = ~uVar6;
      pcVar8 = pcVar8 + -uVar6;
      pcVar9 = (char *)&DAT_1030_05a0;
      for (uVar5 = uVar6 >> 1; uVar5 != 0; uVar5 = uVar5 - 1) {
        pcVar2 = pcVar9;
        pcVar9 = pcVar9 + 2;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar6 = (uint)((uVar6 & 1) != 0); uVar6 != 0; uVar6 = uVar6 - 1) {
        pcVar2 = pcVar9;
        pcVar9 = pcVar9 + 1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
        *pcVar2 = *pcVar1;
      }
    }
    sprintf(local_98);
    take_OpenTakeFile(*(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 8),local_98,unaff_SS
                     );
  }
  return;
}



// ==== 1010:5432  assetmgr_LoadFile ====

/* [asset] resolves path type (path_Resolve) and loads into the matching cache list (inferred) */

undefined2 __stdcall16far
assetmgr_LoadFile(TakePlayer *this,undefined4 param_2,char *param_3,int param_4)

{
  char *pcVar1;
  char *pcVar2;
  undefined4 uVar3;
  undefined2 *puVar4;
  char cVar5;
  int iVar6;
  uint uVar7;
  undefined2 *puVar8;
  byte extraout_AH;
  byte extraout_AH_00;
  void **ppvVar9;
  ulong uVar10;
  uint uVar11;
  int in_DX;
  uint extraout_DX;
  void *pvVar12;
  char *pcVar13;
  undefined2 uVar14;
  char *pcVar15;
  undefined2 unaff_SS;
  undefined2 uVar16;
  uint uStack_c;
  long local_a;
  
  uVar16 = 0x1030;
  iVar6 = _fstrrchr(param_3,param_4,0x5c);
  if (!(in_DX == 0 && iVar6 == 0)) {
    param_3 = (char *)(iVar6 + 1);
    param_4 = in_DX;
  }
  cVar5 = path_Resolve((void *)((TakePlayer *)this)->pathResolver,
                       (int)((ulong)((TakePlayer *)this)->pathResolver >> 0x10),param_3,param_4);
  if (cVar5 == '\x03') {
    ((TakePlayer *)this)->curBufferLen = ((TakePlayer *)this)->f_000c;
    ((TakePlayer *)this)->curBuffer = *(void **)&((TakePlayer *)this)->f_000e;
    *(undefined4 *)&((TakePlayer *)this)->f_038e = param_2;
    ((TakePlayer *)this)->f_000c = 0;
    uVar10 = 0;
    (&((TakePlayer *)this)->f_000e)[0] = 0;
    (&((TakePlayer *)this)->f_000e)[1] = 0;
    (&((TakePlayer *)this)->f_0012)[0] = 0;
    (&((TakePlayer *)this)->f_0012)[1] = 0;
    ((TakePlayer *)this)->loaded = 5;
    if ((char)((TakePlayer *)this)->f_025d == '\x02') {
      uVar3 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
      uVar7 = dat_Close((int)uVar3,(int)((ulong)uVar3 >> 0x10));
      uVar10 = (ulong)uVar7;
    }
    *(undefined1 *)((int)&((TakePlayer *)this)->f_025d + 1) = 2;
  }
  else {
    uVar14 = 0x1000;
    uStack_c = extraout_DX;
    puVar8 = (undefined2 *)operator_new(0x28);
    if (uStack_c == 0 && puVar8 == (undefined2 *)0x0) {
      puVar8 = (undefined2 *)0x0;
      uStack_c = 0;
    }
    else {
      *puVar8 = 0x2d12;
      puVar8[1] = 0x1010;
      *puVar8 = 0x72c6;
      puVar8[1] = 0x1010;
      *(undefined1 *)(puVar8 + 2) = 0;
      puVar8[9] = 0;
      *(undefined4 *)(puVar8 + 10) = 0;
      *(undefined1 *)(puVar8 + 0x10) = 0;
      puVar8[0xd] = 0;
      puVar8[0xc] = 0;
      puVar8[0xf] = 0;
      puVar8[0xe] = 0;
      *(undefined1 *)((int)puVar8 + 0x21) = 0;
      *(undefined1 *)(puVar8 + 0x11) = 0;
      uVar16 = unaff_SS;
    }
    if (uStack_c == 0 && puVar8 == (undefined2 *)0x0) {
      uVar14 = 0x1010;
      local_a = assetmgr_EvictIfNeeded(this,0x28);
      uVar7 = (uint)((ulong)local_a >> 0x10);
      if (local_a != 0) {
        do {
          if (uStack_c != 0 || puVar8 != (undefined2 *)0x0) break;
          uVar14 = 0x1000;
          puVar8 = (undefined2 *)operator_new(0x28);
          if ((uVar7 | (uint)puVar8) == 0) {
            puVar8 = (undefined2 *)0x0;
            uStack_c = 0;
            uVar11 = 0;
          }
          else {
            *puVar8 = 0x2d12;
            puVar8[1] = 0x1010;
            *puVar8 = 0x72c6;
            puVar8[1] = 0x1010;
            *(undefined1 *)(puVar8 + 2) = 0;
            puVar8[9] = 0;
            *(undefined4 *)(puVar8 + 10) = 0;
            *(undefined1 *)(puVar8 + 0x10) = 0;
            puVar8[0xd] = 0;
            puVar8[0xc] = 0;
            puVar8[0xf] = 0;
            puVar8[0xe] = 0;
            *(undefined1 *)((int)puVar8 + 0x21) = 0;
            *(undefined1 *)(puVar8 + 0x11) = 0;
            uVar11 = uVar7 | (uint)puVar8;
            uVar16 = unaff_SS;
            uStack_c = uVar7;
          }
          uVar7 = uVar11;
          if (uStack_c == 0 && puVar8 == (undefined2 *)0x0) {
            uVar14 = 0x1010;
            local_a = assetmgr_EvictIfNeeded(this,0x28);
            uVar7 = (uint)((ulong)local_a >> 0x10);
          }
        } while (local_a != 0);
      }
      if (uStack_c == 0 && puVar8 == (undefined2 *)0x0) {
        if (*(long *)&((TakePlayer *)this)->f_000e != 0) {
          GLOBALUNLOCK(uVar14,((TakePlayer *)this)->f_000c);
          GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                     ((TakePlayer *)this)->f_000c);
          ((TakePlayer *)this)->f_000c = 0;
          (&((TakePlayer *)this)->f_000e)[0] = 0;
          (&((TakePlayer *)this)->f_000e)[1] = 0;
          (&((TakePlayer *)this)->f_0012)[0] = 0;
          (&((TakePlayer *)this)->f_0012)[1] = 0;
          ((TakePlayer *)this)->loaded = 2;
        }
        ((TakePlayer *)this)->loaded = 0;
        uVar3 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
        pcVar15 = (char *)0x1010;
        dat_Close((int)uVar3,(int)((ulong)uVar3 >> 0x10));
        if (*(long *)&((TakePlayer *)this)->f_000e != 0) {
          GLOBALUNLOCK(0x1010,((TakePlayer *)this)->f_000c);
          pcVar15 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
          GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                     ((TakePlayer *)this)->f_000c);
          ((TakePlayer *)this)->f_000c = 0;
          (&((TakePlayer *)this)->f_000e)[0] = 0;
          (&((TakePlayer *)this)->f_000e)[1] = 0;
          (&((TakePlayer *)this)->f_0012)[0] = 0;
          (&((TakePlayer *)this)->f_0012)[1] = 0;
          ((TakePlayer *)this)->loaded = 2;
        }
        uVar14 = (undefined2)((ulong)((TakePlayer *)this)->game >> 0x10);
        pvVar12 = (void *)((TakePlayer *)this)->game;
        uVar3 = *(undefined4 *)((int)pvVar12 + 0x14);
        puVar4 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)pvVar12 + 0x14) + 0xec);
        (*(code *)*puVar4)(pcVar15,(int)uVar3,(int)((ulong)uVar3 >> 0x10),0x7046,0x1010);
        return (int)CONCAT31((uint3)extraout_AH,9);
      }
    }
    pcVar15 = (char *)(puVar8 + 2);
    uVar7 = 0xffff;
    do {
      if (uVar7 == 0) break;
      uVar7 = uVar7 - 1;
      pcVar1 = param_3;
      param_3 = param_3 + 1;
    } while (*pcVar1 != '\0');
    uVar7 = ~uVar7;
    pcVar13 = param_3 + -uVar7;
    for (uVar11 = uVar7 >> 1; uVar11 != 0; uVar11 = uVar11 - 1) {
      pcVar2 = pcVar15;
      pcVar15 = pcVar15 + 2;
      pcVar1 = pcVar13;
      pcVar13 = pcVar13 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
      pcVar2 = pcVar15;
      pcVar15 = pcVar15 + 1;
      pcVar1 = pcVar13;
      pcVar13 = pcVar13 + 1;
      *pcVar2 = *pcVar1;
    }
    puVar8[9] = ((TakePlayer *)this)->f_000c;
    *(undefined4 *)(puVar8 + 10) = 0;
    *(undefined1 *)(puVar8 + 0x10) = 1;
    *(undefined4 *)(puVar8 + 0xc) = param_2;
    *(undefined4 *)(puVar8 + 0xe) = 0;
    GLOBALUNLOCK(uVar14,((TakePlayer *)this)->f_000c);
    ((TakePlayer *)this)->f_000c = 0;
    (&((TakePlayer *)this)->f_000e)[0] = 0;
    (&((TakePlayer *)this)->f_000e)[1] = 0;
    (&((TakePlayer *)this)->f_0012)[0] = 0;
    (&((TakePlayer *)this)->f_0012)[1] = 0;
    ((TakePlayer *)this)->loaded = 2;
    if (cVar5 == '\0') {
      ppvVar9 = ((TakePlayer *)this)->cacheType0;
    }
    else if (cVar5 == '\x01') {
      ppvVar9 = ((TakePlayer *)this)->cacheType1;
    }
    else {
      if (cVar5 != '\x02') {
        ((TakePlayer *)this)->loaded = 0;
        uVar3 = *(undefined4 *)((int)(void *)((TakePlayer *)this)->game + 0x18);
        pcVar15 = (char *)0x1010;
        dat_Close((int)uVar3,(int)((ulong)uVar3 >> 0x10));
        if (*(long *)&((TakePlayer *)this)->f_000e != 0) {
          GLOBALUNLOCK(0x1010,((TakePlayer *)this)->f_000c);
          pcVar15 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
          GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                     ((TakePlayer *)this)->f_000c);
          ((TakePlayer *)this)->f_000c = 0;
          (&((TakePlayer *)this)->f_000e)[0] = 0;
          (&((TakePlayer *)this)->f_000e)[1] = 0;
          (&((TakePlayer *)this)->f_0012)[0] = 0;
          (&((TakePlayer *)this)->f_0012)[1] = 0;
          ((TakePlayer *)this)->loaded = 2;
        }
        uVar14 = (undefined2)((ulong)((TakePlayer *)this)->game >> 0x10);
        pvVar12 = (void *)((TakePlayer *)this)->game;
        uVar3 = *(undefined4 *)((int)pvVar12 + 0x14);
        puVar4 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)pvVar12 + 0x14) + 0xec);
        (*(code *)*puVar4)(pcVar15,(int)uVar3,(int)((ulong)uVar3 >> 0x10),0x707a,0x1010);
        return (int)CONCAT31((uint3)extraout_AH_00,10);
      }
      ppvVar9 = ((TakePlayer *)this)->cacheType2;
    }
    list_Find(ppvVar9,this._2_2_,puVar8,uStack_c);
    *(undefined1 *)((int)&((TakePlayer *)this)->f_025d + 1) = 2;
    uVar7 = take_ResetCounters(this);
    uVar10 = (ulong)uVar7;
  }
  return (int)CONCAT31((int3)(uVar10 >> 8),8);
}



// ==== 1010:5824  asset_UnlockData ====

/* [asset]  */

undefined2 __stdcall16far asset_UnlockData(int param_1,undefined2 param_2)

{
  uint uVar1;
  ulong uVar2;
  undefined2 uVar3;
  
  uVar1 = *(uint *)(param_1 + 0x10) | *(uint *)(param_1 + 0xe);
  uVar2 = (ulong)uVar1;
  if (uVar1 != 0) {
    uVar3 = *(undefined2 *)(param_1 + 0xc);
    GLOBALUNLOCK();
    GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
               *(undefined2 *)(param_1 + 0xc),uVar3);
    *(undefined2 *)(param_1 + 0xc) = 0;
    uVar2 = 0;
    *(undefined4 *)(param_1 + 0xe) = 0;
    *(undefined4 *)(param_1 + 0x12) = 0;
    *(undefined1 *)(param_1 + 0x25c) = 2;
  }
  return (int)CONCAT31((int3)(uVar2 >> 8),8);
}



// ==== 1010:5870  dat_ReadToGlobal ====

/* WARNING: Type propagation algorithm not settling */
/* [dat] GlobalAlloc + read (inferred) */

undefined2 __stdcall16far
dat_ReadToGlobal(TakePlayer *param_1,undefined2 param_2,undefined4 *param_3,undefined4 param_4)

{
  undefined2 *puVar1;
  int iVar2;
  byte extraout_AH;
  byte extraout_AH_00;
  void *pvVar3;
  undefined2 unaff_CS;
  char *pcVar4;
  undefined4 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  long local_6;
  
  uVar8 = 0x42;
  uVar6 = (undefined2)param_4;
  uVar7 = (undefined2)((ulong)param_4 >> 0x10);
  pcVar4 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
  iVar2 = GLOBALALLOC(unaff_CS,uVar6,uVar7);
  param_1->f_000c = iVar2;
  if (iVar2 == 0) {
    local_6 = assetmgr_EvictIfNeeded((TakePlayer *)CONCAT22(param_2,param_1),uVar6);
    pcVar4 = (char *)0x1010;
    while ((local_6 != 0 && (param_1->f_000c == 0))) {
      iVar2 = GLOBALALLOC(pcVar4,uVar6,uVar7);
      param_1->f_000c = iVar2;
      pcVar4 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      if (iVar2 == 0) {
        pcVar4 = (char *)0x1010;
        local_6 = assetmgr_EvictIfNeeded((TakePlayer *)CONCAT22(param_2,param_1),uVar6);
      }
    }
    if (param_1->f_000c == 0) {
      *param_3 = 0;
      param_1->f_0014 = 0;
      param_1->f_0012 = 0;
      param_1->loaded = 0;
      uVar5 = *(undefined4 *)((int)(void *)param_1->game + 0x18);
      pcVar4 = (char *)0x1010;
      dat_Close((int)uVar5,(int)((ulong)uVar5 >> 0x10));
      if (*(long *)&param_1->f_000e != 0) {
        GLOBALUNLOCK(0x1010,param_1->f_000c);
        pcVar4 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,param_1->f_000c);
        param_1->f_000c = 0;
        (&param_1->f_000e)[0] = 0;
        (&param_1->f_000e)[1] = 0;
        (&param_1->f_0012)[0] = 0;
        (&param_1->f_0012)[1] = 0;
        param_1->loaded = 2;
      }
      uVar8 = (undefined2)((ulong)param_1->game >> 0x10);
      pvVar3 = (void *)param_1->game;
      uVar5 = *(undefined4 *)((int)pvVar3 + 0x14);
      puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)pvVar3 + 0x14) + 0xec);
      (*(code *)*puVar1)(pcVar4,(int)uVar5,(int)((ulong)uVar5 >> 0x10),0x70a2,0x1010);
      return (int)CONCAT31((uint3)extraout_AH,9);
    }
  }
  *(undefined1 *)((int)&param_1->f_025d + 1) = 2;
  uVar5 = GLOBALLOCK(pcVar4,param_1->f_000c,uVar8);
  iVar2 = (int)((ulong)uVar5 >> 0x10);
  param_1->f_000e = (short)uVar5;
  *(int *)&param_1->field_0x10 = iVar2;
  if (iVar2 != 0 || param_1->f_000e != 0) {
    *(undefined4 *)&param_1->f_0012 = param_4;
    uVar5 = *(undefined4 *)&param_1->f_000e;
    *param_3 = uVar5;
    return (int)CONCAT31((int3)((ulong)uVar5 >> 8),8);
  }
  *param_3 = 0;
  param_1->f_0014 = 0;
  param_1->f_0012 = 0;
  GLOBALUNLOCK((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,param_1->f_000c);
  param_1->f_000c = 0;
  param_1->loaded = 0;
  uVar5 = *(undefined4 *)((int)(void *)param_1->game + 0x18);
  pcVar4 = (char *)0x1010;
  dat_Close((int)uVar5,(int)((ulong)uVar5 >> 0x10));
  if (*(long *)&param_1->f_000e != 0) {
    GLOBALUNLOCK(0x1010,param_1->f_000c);
    pcVar4 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,param_1->f_000c);
    param_1->f_000c = 0;
    (&param_1->f_000e)[0] = 0;
    (&param_1->f_000e)[1] = 0;
    (&param_1->f_0012)[0] = 0;
    (&param_1->f_0012)[1] = 0;
    param_1->loaded = 2;
  }
  uVar8 = (undefined2)((ulong)param_1->game >> 0x10);
  pvVar3 = (void *)param_1->game;
  puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)pvVar3 + 0x14) + 0xec);
  (*(code *)*puVar1)(pcVar4,*(undefined4 *)((int)pvVar3 + 0x14),0x70d4,0x1010);
  return (int)CONCAT31((uint3)extraout_AH_00,7);
}



// ==== 1010:5a6a  sfx_Register ====

/* [audio] sfx table at +0x136 stride 0xe ("Invalid id number to register SFX") */

void __stdcall16far sfx_Register(AudioMgr *this,char param_2,char *param_3)

{
  byte *pbVar1;
  char *pcVar2;
  byte *pbVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  byte *pbVar7;
  byte *pbVar8;
  byte *local_6;
  undefined2 uStack_4;
  
  if ((param_3 == (char *)0x0) || (iVar4 = _fstricmp(), iVar4 != 0)) {
    pbVar8 = ((AudioMgr *)this)->sfxNames + (uint)(byte)(param_2 - 1) * 0xe;
    _local_6 = (byte *)CONCAT22(this._2_2_,pbVar8);
    if (*pbVar8 != 0) {
      assetmgr_Release((TakePlayer *)this,'\x01',(byte *)CONCAT22(this._2_2_,pbVar8));
    }
    if (param_3 == (char *)0x0) {
      *_local_6 = 0;
      return;
    }
    uVar5 = 0xffff;
    do {
      if (uVar5 == 0) break;
      uVar5 = uVar5 - 1;
      pcVar2 = (char *)param_3;
      param_3._0_2_ = (char *)param_3 + 1;
    } while (*pcVar2 != '\0');
    uVar5 = ~uVar5;
    pbVar7 = (byte *)((char *)param_3 + -uVar5);
    for (uVar6 = uVar5 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
      pbVar3 = pbVar8;
      pbVar8 = pbVar8 + 2;
      pbVar1 = pbVar7;
      pbVar7 = pbVar7 + 2;
      *(undefined2 *)pbVar3 = *(undefined2 *)pbVar1;
    }
    for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
      pbVar3 = pbVar8;
      pbVar8 = pbVar8 + 1;
      pbVar1 = pbVar7;
      pbVar7 = pbVar7 + 1;
      *pbVar3 = *pbVar1;
    }
  }
  return;
}



// ==== 1010:5b18  sfx_Lookup ====

/* [audio]  */

void __stdcall16far sfx_Lookup(AudioMgr *this,undefined2 param_2,byte param_3)

{
  byte *pbVar1;
  byte *pbVar2;
  uint uVar3;
  uint uVar4;
  byte *pbVar5;
  byte *pbVar6;
  
  pbVar6 = ((AudioMgr *)this)->lookupName;
  pbVar5 = ((AudioMgr *)this)->sfxNames + (uint)(byte)param_2 * 0xe;
  uVar3 = 0xffff;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pbVar1 = pbVar5;
    pbVar5 = pbVar5 + 1;
  } while (*pbVar1 != 0);
  uVar3 = ~uVar3;
  pbVar5 = pbVar5 + -uVar3;
  for (uVar4 = uVar3 >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
    pbVar2 = pbVar6;
    pbVar6 = pbVar6 + 2;
    pbVar1 = pbVar5;
    pbVar5 = pbVar5 + 2;
    *(undefined2 *)pbVar2 = *(undefined2 *)pbVar1;
  }
  for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
    pbVar2 = pbVar6;
    pbVar6 = pbVar6 + 1;
    pbVar1 = pbVar5;
    pbVar5 = pbVar5 + 1;
    *pbVar2 = *pbVar1;
  }
  return;
}



// ==== 1010:5b62  audio_GetChannelLimit ====

/* [audio] +0x132 default 10 (inferred) */

bool __stdcall16far audio_GetChannelLimit(AudioMgr *this,undefined4 param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)this >> 0x10);
  iVar1 = ((AudioMgr *)this)->channelLimit;
  if (iVar1 == 0) {
    iVar1 = 10;
  }
  else {
    iVar1 = iVar1 + -1;
  }
  iVar1 = _fstricmp(param_2,((AudioMgr *)this)->sfxNames + iVar1 * 0xe + -0x90,uVar2);
  return iVar1 == 0;
}



// ==== 1010:5ba0  audio_SetChannelFile ====

/* [audio] channel table at +0x16 stride 0xe indexed by +0xa2 (inferred) */

void __stdcall16far audio_SetChannelFile(AudioMgr *this,char param_2,char *param_3)

{
  byte *pbVar1;
  char *pcVar2;
  byte *pbVar3;
  undefined2 *puVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  byte *pbVar8;
  byte *pbVar9;
  undefined2 uVar10;
  char *pcVar11;
  undefined2 uVar12;
  
  pcVar11 = (char *)param_3;
  uVar12 = (undefined2)((ulong)param_3 >> 0x10);
  if (param_2 == '\0') {
    pbVar9 = ((AudioMgr *)this)->sfxNames + ((AudioMgr *)this)->curChannel * 0xe + -0x120;
    if (*pbVar9 == 0) {
      uVar5 = 0xffff;
      do {
        if (uVar5 == 0) break;
        uVar5 = uVar5 - 1;
        pcVar2 = pcVar11;
        pcVar11 = pcVar11 + 1;
      } while (*pcVar2 != '\0');
      uVar5 = ~uVar5;
      pbVar8 = (byte *)(pcVar11 + -uVar5);
      for (uVar6 = uVar5 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
        pbVar3 = pbVar9;
        pbVar9 = pbVar9 + 2;
        pbVar1 = pbVar8;
        pbVar8 = pbVar8 + 2;
        *(undefined2 *)pbVar3 = *(undefined2 *)pbVar1;
      }
      for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
        pbVar3 = pbVar9;
        pbVar9 = pbVar9 + 1;
        pbVar1 = pbVar8;
        pbVar8 = pbVar8 + 1;
        *pbVar3 = *pbVar1;
      }
      ((AudioMgr *)this)->curChannel = ((AudioMgr *)this)->curChannel + 1;
      if (((AudioMgr *)this)->curChannel == 10) {
        ((AudioMgr *)this)->curChannel = 0;
        return;
      }
      return;
    }
    *(undefined1 *)&((AudioMgr *)this)->f_025c = 0;
    pcVar11 = (char *)0x1010;
    dat_Close(*(undefined4 *)((int)*(undefined4 *)&((AudioMgr *)this)->field_0x8 + 0x18));
    if (*(long *)&((AudioMgr *)this)->f_000e != 0) {
      GLOBALUNLOCK(0x1010,((AudioMgr *)this)->f_000c);
      pcVar11 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,((AudioMgr *)this)->f_000c
                );
      ((AudioMgr *)this)->f_000c = 0;
      (&((AudioMgr *)this)->f_000e)[0] = 0;
      (&((AudioMgr *)this)->f_000e)[1] = 0;
      (&((AudioMgr *)this)->f_0012)[0] = 0;
      (&((AudioMgr *)this)->f_0012)[1] = 0;
      *(undefined1 *)&((AudioMgr *)this)->f_025c = 2;
    }
    uVar12 = 0x7108;
  }
  else {
    if (param_2 != '\x01') {
      if (param_2 != '\x02') {
        return;
      }
      *(undefined1 *)&((AudioMgr *)this)->f_025c = 0;
      pcVar11 = (char *)0x1010;
      dat_Close(*(undefined4 *)((int)*(undefined4 *)&((AudioMgr *)this)->field_0x8 + 0x18));
      if (*(long *)&((AudioMgr *)this)->f_000e != 0) {
        GLOBALUNLOCK(0x1010,((AudioMgr *)this)->f_000c);
        pcVar11 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                   ((AudioMgr *)this)->f_000c);
        ((AudioMgr *)this)->f_000c = 0;
        (&((AudioMgr *)this)->f_000e)[0] = 0;
        (&((AudioMgr *)this)->f_000e)[1] = 0;
        (&((AudioMgr *)this)->f_0012)[0] = 0;
        (&((AudioMgr *)this)->f_0012)[1] = 0;
        *(undefined1 *)&((AudioMgr *)this)->f_025c = 2;
      }
      uVar12 = 0x7130;
      uVar10 = (undefined2)((ulong)*(undefined4 *)&((AudioMgr *)this)->field_0x8 >> 0x10);
      iVar7 = (int)*(undefined4 *)&((AudioMgr *)this)->field_0x8;
      goto LAB_1010_5dbb;
    }
    pbVar9 = ((AudioMgr *)this)->sfxNames + ((AudioMgr *)this)->channelLimit * 0xe + -0x90;
    if (*pbVar9 == 0) {
      uVar5 = 0xffff;
      do {
        if (uVar5 == 0) break;
        uVar5 = uVar5 - 1;
        pcVar2 = pcVar11;
        pcVar11 = pcVar11 + 1;
      } while (*pcVar2 != '\0');
      uVar5 = ~uVar5;
      pbVar8 = (byte *)(pcVar11 + -uVar5);
      for (uVar6 = uVar5 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
        pbVar3 = pbVar9;
        pbVar9 = pbVar9 + 2;
        pbVar1 = pbVar8;
        pbVar8 = pbVar8 + 2;
        *(undefined2 *)pbVar3 = *(undefined2 *)pbVar1;
      }
      for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
        pbVar3 = pbVar9;
        pbVar9 = pbVar9 + 1;
        pbVar1 = pbVar8;
        pbVar8 = pbVar8 + 1;
        *pbVar3 = *pbVar1;
      }
      ((AudioMgr *)this)->channelLimit = ((AudioMgr *)this)->channelLimit + 1;
      if (((AudioMgr *)this)->channelLimit == 10) {
        ((AudioMgr *)this)->channelLimit = 0;
        return;
      }
      return;
    }
    *(undefined1 *)&((AudioMgr *)this)->f_025c = 0;
    pcVar11 = (char *)0x1010;
    dat_Close(*(undefined4 *)((int)*(undefined4 *)&((AudioMgr *)this)->field_0x8 + 0x18));
    if (*(long *)&((AudioMgr *)this)->f_000e != 0) {
      GLOBALUNLOCK(0x1010,((AudioMgr *)this)->f_000c);
      pcVar11 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,((AudioMgr *)this)->f_000c
                );
      ((AudioMgr *)this)->f_000c = 0;
      (&((AudioMgr *)this)->f_000e)[0] = 0;
      (&((AudioMgr *)this)->f_000e)[1] = 0;
      (&((AudioMgr *)this)->f_0012)[0] = 0;
      (&((AudioMgr *)this)->f_0012)[1] = 0;
      *(undefined1 *)&((AudioMgr *)this)->f_025c = 2;
    }
    uVar12 = 0x711c;
  }
  uVar10 = (undefined2)((ulong)*(undefined4 *)&((AudioMgr *)this)->field_0x8 >> 0x10);
  iVar7 = (int)*(undefined4 *)&((AudioMgr *)this)->field_0x8;
LAB_1010_5dbb:
  puVar4 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)(iVar7 + 0x14) + 0xec);
  (*(code *)*puVar4)(pcVar11,*(undefined4 *)(iVar7 + 0x14),uVar12,0x1010);
  return;
}



// ==== 1010:5dd2  audio_ReleaseChannel ====

/* WARNING: Removing unreachable block (ram,0x10105e4e) */
/* WARNING: Removing unreachable block (ram,0x10105e26) */
/* WARNING: Removing unreachable block (ram,0x10105e29) */
/* WARNING: Removing unreachable block (ram,0x10105e2c) */
/* WARNING: Removing unreachable block (ram,0x1010600b) */
/* WARNING: Removing unreachable block (ram,0x1010600e) */
/* [audio] (inferred) */

uint __stdcall16far audio_ReleaseChannel(AudioMgr *this,undefined2 param_2,byte param_3)

{
  byte *pbVar1;
  char *pcVar2;
  byte *pbVar3;
  int iVar4;
  undefined4 uVar5;
  undefined2 *puVar6;
  bool bVar7;
  undefined1 extraout_AH;
  int iVar8;
  undefined2 uVar9;
  ulong uVar10;
  uint uVar11;
  uint uVar12;
  int iVar13;
  int iVar14;
  byte *pbVar15;
  char *pcVar16;
  byte *pbVar17;
  undefined2 uVar18;
  undefined1 uVar19;
  
  uVar11 = (uint)param_3;
  uVar19 = (undefined1)((ulong)this >> 0x10);
  if (uVar11 == 0) {
    iVar13 = *(int *)&((AudioMgr *)this)->field_0xa4;
    if (((AudioMgr *)this)->sfxNames[iVar13 * 0xe + -0x120] == 0) {
      *(undefined1 *)&((AudioMgr *)this)->f_025c = 0;
      pcVar16 = (char *)0x1010;
      dat_Close(*(undefined4 *)((int)*(undefined4 *)&((AudioMgr *)this)->field_0x8 + 0x18));
      if (*(long *)&((AudioMgr *)this)->f_000e != 0) {
        GLOBALUNLOCK(0x1010,((AudioMgr *)this)->f_000c);
        pcVar16 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        GLOBALFREE(0xf0,((AudioMgr *)this)->f_000c);
        ((AudioMgr *)this)->f_000c = 0;
        (&((AudioMgr *)this)->f_000e)[0] = 0;
        (&((AudioMgr *)this)->f_000e)[1] = 0;
        (&((AudioMgr *)this)->f_0012)[0] = 0;
        (&((AudioMgr *)this)->f_0012)[1] = 0;
        *(undefined1 *)&((AudioMgr *)this)->f_025c = 2;
      }
      uVar9 = 0x715a;
LAB_1010_5fa9:
      uVar18 = (undefined2)((ulong)*(undefined4 *)&((AudioMgr *)this)->field_0x8 >> 0x10);
      iVar13 = (int)*(undefined4 *)&((AudioMgr *)this)->field_0x8;
      uVar5 = *(undefined4 *)(iVar13 + 0x14);
      puVar6 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)(iVar13 + 0x14) + 0xec);
      (*(code *)*puVar6)(pcVar16,(int)uVar5,(int)((ulong)uVar5 >> 0x10),uVar9,0x10);
      return CONCAT11(extraout_AH,(char)((AudioMgr *)this)->f_025c);
    }
    iVar14 = *(int *)&((AudioMgr *)this)->field_0xa4 + 1;
    iVar4 = ((AudioMgr *)this)->curChannel;
    if (iVar14 == 10) {
      iVar14 = 0;
    }
    if (iVar14 != iVar4) {
      while (iVar14 != iVar4) {
        iVar8 = _fstricmp(((AudioMgr *)this)->sfxNames + iVar13 * 0xe + -0x120,uVar19,
                          ((AudioMgr *)this)->sfxNames + iVar14 * 0xe + -0x120);
        if (iVar8 == 0) {
          bVar7 = true;
          goto LAB_1010_5e9a;
        }
        iVar14 = iVar14 + 1;
        if (iVar14 == 10) {
          iVar14 = 0;
        }
      }
    }
    bVar7 = false;
LAB_1010_5e9a:
    if (bVar7) {
      assetmgr_Release((TakePlayer *)this,'\x02',
                       (byte *)CONCAT22(this._2_2_,
                                        ((AudioMgr *)this)->sfxNames +
                                        *(int *)&((AudioMgr *)this)->field_0xa4 * 0xe + -0x120));
    }
    else {
      assetmgr_Find((TakePlayer *)this,
                    (byte *)CONCAT22(this._2_2_,
                                     ((AudioMgr *)this)->sfxNames +
                                     *(int *)&((AudioMgr *)this)->field_0xa4 * 0xe + -0x120));
    }
    pbVar15 = ((AudioMgr *)this)->sfxNames + *(int *)&((AudioMgr *)this)->field_0xa4 * 0xe + -0x120;
    pcVar16 = (char *)0x3604;
    uVar11 = 0xffff;
    uVar10 = 0;
    do {
      if (uVar11 == 0) break;
      uVar11 = uVar11 - 1;
      pcVar2 = pcVar16;
      pcVar16 = pcVar16 + 1;
    } while (*pcVar2 != '\0');
    uVar11 = ~uVar11;
    pbVar17 = (byte *)(pcVar16 + -uVar11);
    for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
      pbVar3 = pbVar15;
      pbVar15 = pbVar15 + 2;
      pbVar1 = pbVar17;
      pbVar17 = pbVar17 + 2;
      *(undefined2 *)pbVar3 = *(undefined2 *)pbVar1;
    }
    for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
      pbVar3 = pbVar15;
      pbVar15 = pbVar15 + 1;
      pbVar1 = pbVar17;
      pbVar17 = pbVar17 + 1;
      *pbVar3 = *pbVar1;
    }
    *(int *)&((AudioMgr *)this)->field_0xa4 = *(int *)&((AudioMgr *)this)->field_0xa4 + 1;
    if (*(int *)&((AudioMgr *)this)->field_0xa4 == 10) {
      *(undefined2 *)&((AudioMgr *)this)->field_0xa4 = 0;
    }
  }
  else if (uVar11 == 1) {
    iVar13 = *(int *)&((AudioMgr *)this)->field_0x134;
    if (((AudioMgr *)this)->sfxNames[iVar13 * 0xe + -0x90] == 0) {
      *(undefined1 *)&((AudioMgr *)this)->f_025c = 0;
      pcVar16 = (char *)0x1010;
      dat_Close(*(undefined4 *)((int)*(undefined4 *)&((AudioMgr *)this)->field_0x8 + 0x18));
      if (*(long *)&((AudioMgr *)this)->f_000e != 0) {
        GLOBALUNLOCK(0x1010,((AudioMgr *)this)->f_000c);
        pcVar16 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        GLOBALFREE(0xf0,((AudioMgr *)this)->f_000c);
        ((AudioMgr *)this)->f_000c = 0;
        (&((AudioMgr *)this)->f_000e)[0] = 0;
        (&((AudioMgr *)this)->f_000e)[1] = 0;
        (&((AudioMgr *)this)->f_0012)[0] = 0;
        (&((AudioMgr *)this)->f_0012)[1] = 0;
        *(undefined1 *)&((AudioMgr *)this)->f_025c = 2;
      }
      uVar9 = 0x716e;
      goto LAB_1010_5fa9;
    }
    iVar14 = *(int *)&((AudioMgr *)this)->field_0x134 + 1;
    iVar4 = ((AudioMgr *)this)->channelLimit;
    if (iVar14 == 10) {
      iVar14 = 0;
    }
    if (iVar14 != iVar4) {
      while (iVar14 != iVar4) {
        iVar8 = _fstricmp(((AudioMgr *)this)->sfxNames + iVar13 * 0xe + -0x90,uVar19,
                          ((AudioMgr *)this)->sfxNames + iVar14 * 0xe + -0x90);
        if (iVar8 == 0) {
          bVar7 = true;
          goto LAB_1010_606e;
        }
        iVar14 = iVar14 + 1;
        if (iVar14 == 10) {
          iVar14 = 0;
        }
      }
    }
    bVar7 = false;
LAB_1010_606e:
    if (bVar7) {
      assetmgr_Release((TakePlayer *)this,'\x02',
                       (byte *)CONCAT22(this._2_2_,
                                        ((AudioMgr *)this)->sfxNames +
                                        *(int *)&((AudioMgr *)this)->field_0x134 * 0xe + -0x90));
    }
    else {
      assetmgr_Find((TakePlayer *)this,
                    (byte *)CONCAT22(this._2_2_,
                                     ((AudioMgr *)this)->sfxNames +
                                     *(int *)&((AudioMgr *)this)->field_0x134 * 0xe + -0x90));
    }
    pbVar15 = ((AudioMgr *)this)->sfxNames + *(int *)&((AudioMgr *)this)->field_0x134 * 0xe + -0x90;
    pcVar16 = (char *)0x3604;
    uVar11 = 0xffff;
    uVar10 = 0;
    do {
      if (uVar11 == 0) break;
      uVar11 = uVar11 - 1;
      pcVar2 = pcVar16;
      pcVar16 = pcVar16 + 1;
    } while (*pcVar2 != '\0');
    uVar11 = ~uVar11;
    pbVar17 = (byte *)(pcVar16 + -uVar11);
    for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
      pbVar3 = pbVar15;
      pbVar15 = pbVar15 + 2;
      pbVar1 = pbVar17;
      pbVar17 = pbVar17 + 2;
      *(undefined2 *)pbVar3 = *(undefined2 *)pbVar1;
    }
    for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
      pbVar3 = pbVar15;
      pbVar15 = pbVar15 + 1;
      pbVar1 = pbVar17;
      pbVar17 = pbVar17 + 1;
      *pbVar3 = *pbVar1;
    }
    *(int *)&((AudioMgr *)this)->field_0x134 = *(int *)&((AudioMgr *)this)->field_0x134 + 1;
    if (*(int *)&((AudioMgr *)this)->field_0x134 == 10) {
      *(undefined2 *)&((AudioMgr *)this)->field_0x134 = 0;
    }
  }
  else {
    uVar10 = (ulong)(uVar11 - 2);
    if (uVar11 - 2 == 0) {
      if (((AudioMgr *)this)->lookupName[0] == 0) {
        return (uint)*(byte *)&((AudioMgr *)this)->f_025c;
      }
      pbVar15 = ((AudioMgr *)this)->lookupName;
      assetmgr_Release((TakePlayer *)this,'\x01',(byte *)CONCAT22(this._2_2_,pbVar15));
      pcVar16 = (char *)0x3604;
      uVar11 = 0xffff;
      uVar10 = 0;
      do {
        if (uVar11 == 0) break;
        uVar11 = uVar11 - 1;
        pcVar2 = pcVar16;
        pcVar16 = pcVar16 + 1;
      } while (*pcVar2 != '\0');
      uVar11 = ~uVar11;
      pbVar17 = (byte *)(pcVar16 + -uVar11);
      for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
        pbVar3 = pbVar15;
        pbVar15 = pbVar15 + 2;
        pbVar1 = pbVar17;
        pbVar17 = pbVar17 + 2;
        *(undefined2 *)pbVar3 = *(undefined2 *)pbVar1;
      }
      for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
        pbVar3 = pbVar15;
        pbVar15 = pbVar15 + 1;
        pbVar1 = pbVar17;
        pbVar17 = pbVar17 + 1;
        *pbVar3 = *pbVar1;
      }
    }
  }
  return (uint)CONCAT31((int3)(uVar10 >> 8),8);
}



// ==== 1010:61e0  asset_Release ====

/* [asset] release a cached asset handle (bg/anim) */

undefined2 __stdcall16far asset_Release(TakePlayer *param_1,int param_2,uint param_3,char param_4)

{
  char *pcVar1;
  undefined2 *puVar2;
  void **ppvVar3;
  undefined2 uVar4;
  int iVar5;
  uint uVar6;
  undefined1 extraout_AH;
  ulong uVar7;
  void *pvVar8;
  int iVar9;
  undefined2 uVar10;
  char *pcVar11;
  undefined2 unaff_SS;
  undefined4 uVar12;
  short sVar14;
  undefined4 uVar13;
  undefined4 local_12;
  undefined4 local_e;
  int local_a;
  undefined2 local_8;
  void **local_6;
  undefined2 local_4;
  
  local_12 = 0;
  if (param_4 == '\x02') {
    ppvVar3 = ((TakePlayer *)param_1)->cacheType2;
  }
  else {
    if (param_4 != '\x01') {
      ((TakePlayer *)param_1)->loaded = 0;
      uVar12 = *(undefined4 *)((int)(void *)((TakePlayer *)param_1)->game + 0x18);
      pcVar11 = (char *)0x1010;
      dat_Close(uVar12);
      if (*(long *)&((TakePlayer *)param_1)->f_000e != 0) {
        sVar14 = ((TakePlayer *)param_1)->f_000c;
        GLOBALUNLOCK(0x1010,sVar14);
        uVar12 = CONCAT22(sVar14,((TakePlayer *)param_1)->f_000c);
        pcVar11 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        GLOBALFREE();
        ((TakePlayer *)param_1)->f_000c = 0;
        (&((TakePlayer *)param_1)->f_000e)[0] = 0;
        (&((TakePlayer *)param_1)->f_000e)[1] = 0;
        (&((TakePlayer *)param_1)->f_0012)[0] = 0;
        (&((TakePlayer *)param_1)->f_0012)[1] = 0;
        ((TakePlayer *)param_1)->loaded = 2;
      }
      uVar4 = 0x7188;
      goto LAB_1010_64cd;
    }
    ppvVar3 = ((TakePlayer *)param_1)->cacheType1;
  }
  local_4 = param_1._2_2_;
  local_12 = list_RemoveHead(ppvVar3,param_1._2_2_);
  if (local_12 != 0) {
    local_6 = ppvVar3;
    do {
      uVar12 = list_GetData(ppvVar3,local_4,local_12);
      local_8 = (undefined2)((ulong)uVar12 >> 0x10);
      iVar9 = (int)uVar12;
      uVar7 = (ulong)param_3;
      if (*(uint *)(iVar9 + 0x12) == param_3) {
        if (param_2 == 1) {
          *(char *)(iVar9 + 0x21) = *(char *)(iVar9 + 0x21) + '\x01';
        }
        if (param_2 != -1) goto LAB_1010_6461;
        if (*(char *)(iVar9 + 0x21) == '\0') {
          *(undefined1 *)(iVar9 + 0x21) = 0;
          local_e = 0;
          local_e = list_RemoveHead(((TakePlayer *)param_1)->cueList,param_1._2_2_);
          local_a = iVar9;
          if (local_e == 0) goto LAB_1010_63df;
          goto LAB_1010_63fa;
        }
        pcVar1 = (char *)(iVar9 + 0x21);
        *pcVar1 = *pcVar1 + -1;
        if (*pcVar1 != '\0') goto LAB_1010_6461;
        local_e = 0;
        local_e = list_RemoveHead(((TakePlayer *)param_1)->cueList,param_1._2_2_);
        if (local_e == 0) goto LAB_1010_637d;
        local_a = iVar9;
        goto LAB_1010_632f;
      }
      list_Next(ppvVar3,local_4,&local_12,unaff_SS);
    } while (local_12._2_2_ != 0 || (int)local_12 != 0);
  }
  uVar7 = 0;
  if (param_2 == 1) {
    ((TakePlayer *)param_1)->loaded = 0;
    uVar12 = *(undefined4 *)((int)(void *)((TakePlayer *)param_1)->game + 0x18);
    pcVar11 = (char *)0x1010;
    dat_Close(uVar12);
    if (*(long *)&((TakePlayer *)param_1)->f_000e != 0) {
      sVar14 = ((TakePlayer *)param_1)->f_000c;
      GLOBALUNLOCK(0x1010,sVar14);
      uVar12 = CONCAT22(sVar14,((TakePlayer *)param_1)->f_000c);
      pcVar11 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      GLOBALFREE();
      ((TakePlayer *)param_1)->f_000c = 0;
      (&((TakePlayer *)param_1)->f_000e)[0] = 0;
      (&((TakePlayer *)param_1)->f_000e)[1] = 0;
      (&((TakePlayer *)param_1)->f_0012)[0] = 0;
      (&((TakePlayer *)param_1)->f_0012)[1] = 0;
      ((TakePlayer *)param_1)->loaded = 2;
    }
    uVar4 = 0x719c;
LAB_1010_64cd:
    uVar10 = (undefined2)((ulong)((TakePlayer *)param_1)->game >> 0x10);
    pvVar8 = (void *)((TakePlayer *)param_1)->game;
    puVar2 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)pvVar8 + 0x14) + 0xec);
    (*(code *)*puVar2)(pcVar11,*(undefined4 *)((int)pvVar8 + 0x14),uVar4,0x1010,uVar12);
    return CONCAT11(extraout_AH,((TakePlayer *)param_1)->loaded);
  }
  goto LAB_1010_6461;
  while( true ) {
    list_Next(((TakePlayer *)param_1)->cueList,param_1._2_2_,&local_e,unaff_SS);
    if (local_e._2_2_ == 0 && (int)local_e == 0) break;
LAB_1010_63fa:
    uVar13 = CONCAT22(local_8,iVar9 + 4);
    uVar12 = list_GetData(((TakePlayer *)param_1)->cueList,param_1._2_2_,local_e);
    iVar5 = _fstricmp((int)uVar12 + 4,(int)((ulong)uVar12 >> 0x10),uVar13);
    if (iVar5 == 0) {
      local_4 = CONCAT11(1,(undefined1)local_4);
      goto LAB_1010_63e3;
    }
  }
LAB_1010_63df:
  local_4 = local_4 & 0xff;
LAB_1010_63e3:
  uVar7 = 0;
  if (local_4._1_1_ != '\0') {
    *(undefined1 *)(iVar9 + 0x20) = 1;
    goto LAB_1010_6461;
  }
  uVar12 = CONCAT22(local_8,iVar9 + 4);
  goto LAB_1010_645c;
  while( true ) {
    list_Next(((TakePlayer *)param_1)->cueList,param_1._2_2_,&local_e,unaff_SS);
    if (local_e._2_2_ == 0 && (int)local_e == 0) break;
LAB_1010_632f:
    uVar13 = CONCAT22(local_8,iVar9 + 4);
    uVar12 = list_GetData(((TakePlayer *)param_1)->cueList,param_1._2_2_,local_e);
    iVar5 = _fstricmp((int)uVar12 + 4,(int)((ulong)uVar12 >> 0x10),uVar13);
    if (iVar5 == 0) {
      local_4 = CONCAT11(1,(undefined1)local_4);
      iVar9 = local_a;
      goto LAB_1010_6381;
    }
  }
  iVar9 = local_a;
LAB_1010_637d:
  local_4 = local_4 & 0xff;
LAB_1010_6381:
  uVar7 = 0;
  if (local_4._1_1_ != '\0') {
    *(undefined1 *)(iVar9 + 0x20) = 1;
    goto LAB_1010_6461;
  }
  uVar12 = CONCAT22(local_8,iVar9 + 4);
LAB_1010_645c:
  uVar6 = assetmgr_Find(param_1,uVar12);
  uVar7 = (ulong)uVar6;
LAB_1010_6461:
  return (int)CONCAT31((int3)(uVar7 >> 8),1);
}



// ==== 1010:64f4  FUN_1010_64f4 ====

undefined2 __stdcall16far FUN_1010_64f4(TakePlayer *param_1,long param_2)

{
  uint *puVar1;
  char *pcVar2;
  char *pcVar3;
  undefined4 uVar4;
  ulong uVar5;
  undefined2 *puVar6;
  char cVar7;
  int iVar8;
  uint uVar9;
  int iVar10;
  uint uVar11;
  TakePlayer *pTVar12;
  void *pvVar13;
  char *pcVar14;
  char *pcVar15;
  int iVar16;
  undefined2 uVar17;
  char *unaff_CS;
  undefined2 unaff_SS;
  undefined2 uVar18;
  undefined1 *puVar19;
  undefined4 local_11c;
  undefined1 local_110 [136];
  undefined1 local_88 [126];
  long local_a;
  undefined2 local_6;
  int iStack_4;
  
  iVar16 = (int)((ulong)param_1 >> 0x10);
  pTVar12 = (TakePlayer *)param_1;
  if (*(int *)&pTVar12->field_0x240 == 0) {
    puVar19 = &pTVar12->field_0x264;
    config_SetPath29cB((void *)pTVar12->pathResolver,(int)((ulong)pTVar12->pathResolver >> 0x10),
                       puVar19,iVar16);
    pcVar14 = (char *)0x39ac;
    uVar9 = 0xffff;
    do {
      if (uVar9 == 0) break;
      uVar9 = uVar9 - 1;
      pcVar2 = pcVar14;
      pcVar14 = pcVar14 + 1;
    } while (*pcVar2 != '\0');
    uVar9 = ~uVar9;
    pcVar14 = pcVar14 + -uVar9;
    iVar10 = -1;
    pcVar15 = puVar19;
    do {
      if (iVar10 == 0) break;
      iVar10 = iVar10 + -1;
      pcVar2 = pcVar15;
      pcVar15 = pcVar15 + 1;
    } while (*pcVar2 != '\0');
    pcVar15 = pcVar15 + -1;
    for (uVar11 = uVar9 >> 1; uVar11 != 0; uVar11 = uVar11 - 1) {
      pcVar3 = pcVar15;
      pcVar15 = pcVar15 + 2;
      pcVar2 = pcVar14;
      pcVar14 = pcVar14 + 2;
      *(undefined2 *)pcVar3 = *(undefined2 *)pcVar2;
    }
    for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
      pcVar3 = pcVar15;
      pcVar15 = pcVar15 + 1;
      pcVar2 = pcVar14;
      pcVar14 = pcVar14 + 1;
      *pcVar3 = *pcVar2;
    }
    pcVar14 = (char *)0x7224;
    uVar9 = 0xffff;
    do {
      if (uVar9 == 0) break;
      uVar9 = uVar9 - 1;
      pcVar2 = pcVar14;
      pcVar14 = pcVar14 + 1;
    } while (*pcVar2 != '\0');
    uVar9 = ~uVar9;
    pcVar14 = pcVar14 + -uVar9;
    iVar10 = -1;
    pcVar15 = puVar19;
    do {
      if (iVar10 == 0) break;
      iVar10 = iVar10 + -1;
      pcVar2 = pcVar15;
      pcVar15 = pcVar15 + 1;
    } while (*pcVar2 != '\0');
    pcVar15 = pcVar15 + -1;
    for (uVar11 = uVar9 >> 1; uVar11 != 0; uVar11 = uVar11 - 1) {
      pcVar3 = pcVar15;
      pcVar15 = pcVar15 + 2;
      pcVar2 = pcVar14;
      pcVar14 = pcVar14 + 2;
      *(undefined2 *)pcVar3 = *(undefined2 *)pcVar2;
    }
    for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
      pcVar3 = pcVar15;
      pcVar15 = pcVar15 + 1;
      pcVar2 = pcVar14;
      pcVar14 = pcVar14 + 1;
      *pcVar3 = *pcVar2;
    }
    iVar10 = iVar16;
    iVar8 = OPENFILE(0x1010,0x40,local_110,unaff_SS,puVar19);
    _local_6 = CONCAT22(iVar8,local_6);
    if (iVar8 == -1) {
      sprintf(local_88);
      puVar19 = (undefined1 *)0x0;
      MESSAGEBOX(0x1000,0x2010,0x2cb8,0x1010,local_88,unaff_SS);
      *(undefined2 *)&pTVar12->field_0x240 = 0;
    }
    else {
      *(int *)&pTVar12->field_0x240 = iVar8;
    }
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    if (*(int *)&pTVar12->field_0x240 == 0) {
      pTVar12->loaded = 0;
      uVar4 = *(undefined4 *)((int)(void *)pTVar12->game + 0x18);
      pcVar14 = (char *)0x1010;
      dat_Close((int)uVar4,(int)((ulong)uVar4 >> 0x10));
      if (*(long *)&pTVar12->f_000e != 0) {
        GLOBALUNLOCK(0x1010,pTVar12->f_000c,puVar19,iVar10);
        pcVar14 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,pTVar12->f_000c);
        pTVar12->f_000c = 0;
        (&pTVar12->f_000e)[0] = 0;
        (&pTVar12->f_000e)[1] = 0;
        (&pTVar12->f_0012)[0] = 0;
        (&pTVar12->f_0012)[1] = 0;
        pTVar12->loaded = 2;
      }
      uVar18 = 0x71da;
      uVar17 = (undefined2)((ulong)pTVar12->game >> 0x10);
      pvVar13 = (void *)pTVar12->game;
      goto LAB_1010_6661;
    }
  }
  _lseek(unaff_CS,*(undefined2 *)&pTVar12->field_0x240,param_2 + 4,0);
  uVar17 = *(undefined2 *)&pTVar12->field_0x240;
  local_11c = (undefined4 *)CONCAT22(iVar16,&pTVar12->field_0x246);
  _HREAD(0x1000,4,0,&pTVar12->field_0x246,iVar16);
  _lseek((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
         *(undefined2 *)&pTVar12->field_0x240,(int)param_2,(int)((ulong)param_2 >> 0x10),0,uVar17);
  cVar7 = dat_ReadToGlobal(pTVar12,iVar16,&pTVar12->field_0x242,iVar16,(int)*local_11c,
                           (int)((ulong)*local_11c >> 0x10));
  if (cVar7 == '\b') {
    uVar5 = *(ulong *)&pTVar12->field_0x246;
    *(ulong *)&pTVar12->field_0x24a = uVar5;
    iStack_4 = *(int *)&pTVar12->field_0x24c;
    if (uVar5 < 0xc801) {
      local_6 = *(undefined2 *)&pTVar12->field_0x24a;
    }
    else {
      local_6 = 0xc800;
      iStack_4 = 0;
    }
    uVar17 = *(undefined2 *)&pTVar12->field_0x240;
    local_a = _HREAD(0x1010,local_6,iStack_4,&pTVar12->field_0x242,iVar16);
    iVar10 = (int)((ulong)local_a >> 0x10);
    uVar9 = (uint)local_a;
    if (local_a == CONCAT22(iStack_4,local_6)) {
      puVar1 = (uint *)&pTVar12->field_0x24a;
      uVar11 = *puVar1;
      *puVar1 = *puVar1 - uVar9;
      *(uint *)&pTVar12->field_0x24c =
           (*(int *)&pTVar12->field_0x24c - iVar10) - (uint)(uVar11 < uVar9);
      if (*(long *)&pTVar12->field_0x24a == 0) {
        assetmgr_LoadFile(param_1,*(undefined4 *)&pTVar12->field_0x246,&pTVar12->field_0x24e,iVar16)
        ;
        pTVar12->loaded = 2;
        *(undefined4 *)&pTVar12->field_0x242 = 0;
      }
      else {
        puVar1 = (uint *)&pTVar12->field_0x242;
        uVar11 = *puVar1;
        *puVar1 = *puVar1 + uVar9;
        *(uint *)&pTVar12->field_0x244 =
             *(int *)&pTVar12->field_0x244 + (iVar10 + (uint)CARRY2(uVar11,uVar9)) * 0x100;
      }
    }
    else {
      pTVar12->loaded = 0;
      uVar4 = *(undefined4 *)((int)(void *)pTVar12->game + 0x18);
      pcVar14 = (char *)0x1010;
      dat_Close((int)uVar4,(int)((ulong)uVar4 >> 0x10));
      if (*(long *)&pTVar12->f_000e != 0) {
        GLOBALUNLOCK(0x1010,pTVar12->f_000c,uVar17);
        pcVar14 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,pTVar12->f_000c);
        pTVar12->f_000c = 0;
        (&pTVar12->f_000e)[0] = 0;
        (&pTVar12->f_000e)[1] = 0;
        (&pTVar12->f_0012)[0] = 0;
        (&pTVar12->f_0012)[1] = 0;
        pTVar12->loaded = 2;
      }
      uVar17 = (undefined2)((ulong)pTVar12->game >> 0x10);
      pvVar13 = (void *)pTVar12->game;
      uVar4 = *(undefined4 *)((int)pvVar13 + 0x14);
      puVar6 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)pvVar13 + 0x14) + 0xec);
      (*(code *)*puVar6)(pcVar14,(int)uVar4,(int)((ulong)uVar4 >> 0x10),0x7202,0x1010);
    }
    return 1;
  }
  pTVar12->loaded = 0;
  uVar4 = *(undefined4 *)((int)(void *)pTVar12->game + 0x18);
  pcVar14 = (char *)0x1010;
  dat_Close((int)uVar4,(int)((ulong)uVar4 >> 0x10));
  if (*(long *)&pTVar12->f_000e != 0) {
    GLOBALUNLOCK(0x1010,pTVar12->f_000c);
    pcVar14 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,pTVar12->f_000c);
    pTVar12->f_000c = 0;
    (&pTVar12->f_000e)[0] = 0;
    (&pTVar12->f_000e)[1] = 0;
    (&pTVar12->f_0012)[0] = 0;
    (&pTVar12->f_0012)[1] = 0;
    pTVar12->loaded = 2;
  }
  uVar18 = 0x722e;
  uVar17 = (undefined2)((ulong)pTVar12->game >> 0x10);
  pvVar13 = (void *)pTVar12->game;
LAB_1010_6661:
  puVar6 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)pvVar13 + 0x14) + 0xec);
  (*(code *)*puVar6)(pcVar14,(int)*(undefined4 *)((int)pvVar13 + 0x14),
                     (int)((ulong)*(undefined4 *)((int)pvVar13 + 0x14) >> 0x10),uVar18,0x1010);
  return 0;
}



// ==== 1010:688e  FUN_1010_688e ====

uint __stdcall16far FUN_1010_688e(TakePlayer *param_1,long param_2)

{
  uint *puVar1;
  uint uVar2;
  char *pcVar3;
  undefined2 *puVar4;
  char cVar5;
  uint in_AX;
  uint uVar6;
  undefined1 *puVar7;
  ulong uVar8;
  void *pvVar9;
  TakePlayer *pTVar10;
  int iVar11;
  undefined2 uVar12;
  char *pcVar13;
  int unaff_SS;
  undefined4 uVar14;
  int iVar15;
  undefined1 local_1a0 [256];
  char local_a0 [132];
  undefined1 local_1c [18];
  undefined4 local_a;
  undefined4 local_6;
  
  iVar11 = (int)((ulong)param_1 >> 0x10);
  pTVar10 = (TakePlayer *)param_1;
  if ((pTVar10->loaded == 1) || (pTVar10->loaded == 0)) {
    return in_AX & 0xff00;
  }
  if (pTVar10->loaded != 2) {
    uVar6 = ref_SwapSecond((Game *)pTVar10->owner,(int)((ulong)pTVar10->owner >> 0x10),(int)param_2,
                           (int)((ulong)param_2 >> 0x10));
    uVar8 = (ulong)uVar6;
    if (pTVar10->loaded == 7) {
      if (*(ulong *)&pTVar10->field_0x24a < 0xc801) {
        local_6 = *(undefined4 *)&pTVar10->field_0x24a;
      }
      else {
        local_6 = 0xc800;
      }
      uVar12 = *(undefined2 *)&pTVar10->field_0x240;
      local_a = _HREAD(0x1010,(int)local_6,(int)((ulong)local_6 >> 0x10),&pTVar10->field_0x242,
                       iVar11);
      iVar15 = (int)((ulong)local_a >> 0x10);
      uVar6 = (uint)local_a;
      if ((uVar6 == (uint)local_6) && (iVar15 == local_6._2_2_)) {
        puVar1 = (uint *)&pTVar10->field_0x24a;
        uVar2 = *puVar1;
        *puVar1 = *puVar1 - uVar6;
        *(uint *)&pTVar10->field_0x24c =
             (*(int *)&pTVar10->field_0x24c - iVar15) - (uint)(uVar2 < uVar6);
        if (*(long *)&pTVar10->field_0x24a == 0) {
          assetmgr_LoadFile(param_1,*(undefined4 *)&pTVar10->field_0x246,&pTVar10->field_0x24e,
                            iVar11);
          pTVar10->loaded = 2;
          uVar8 = 0;
          *(undefined4 *)&pTVar10->field_0x242 = 0;
        }
        else {
          puVar1 = (uint *)&pTVar10->field_0x242;
          uVar2 = *puVar1;
          *puVar1 = *puVar1 + uVar6;
          uVar6 = (iVar15 + (uint)CARRY2(uVar2,uVar6)) * 0x100;
          uVar8 = (ulong)uVar6;
          *(uint *)&pTVar10->field_0x244 = *(int *)&pTVar10->field_0x244 + uVar6;
        }
      }
      else {
        pTVar10->loaded = 0;
        uVar14 = *(undefined4 *)((int)(void *)pTVar10->game + 0x18);
        pcVar13 = (char *)0x1010;
        dat_Close((int)uVar14,(int)((ulong)uVar14 >> 0x10));
        if (*(long *)&pTVar10->f_000e != 0) {
          GLOBALUNLOCK(0x1010,pTVar10->f_000c,uVar12);
          pcVar13 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
          GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,pTVar10->f_000c);
          pTVar10->f_000c = 0;
          (&pTVar10->f_000e)[0] = 0;
          (&pTVar10->f_000e)[1] = 0;
          (&pTVar10->f_0012)[0] = 0;
          (&pTVar10->f_0012)[1] = 0;
          pTVar10->loaded = 2;
        }
        uVar12 = (undefined2)((ulong)pTVar10->game >> 0x10);
        pvVar9 = (void *)pTVar10->game;
        uVar14 = *(undefined4 *)((int)pvVar9 + 0x14);
        puVar4 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)pvVar9 + 0x14) + 0xec);
        uVar6 = (*(code *)*puVar4)(pcVar13,(int)uVar14,(int)((ulong)uVar14 >> 0x10),0x7202,0x1010);
        uVar8 = (ulong)uVar6;
      }
    }
    return (uint)CONCAT31((int3)(uVar8 >> 8),1);
  }
  if (param_2 == 0) {
    param_2 = timer_Ticks60((Game *)pTVar10->owner,(int)((ulong)pTVar10->owner >> 0x10));
  }
  pcVar13 = local_a0;
  iVar15 = unaff_SS;
  uVar14 = ref_SwapSecond((Game *)pTVar10->owner,(int)((ulong)pTVar10->owner >> 0x10),(int)param_2,
                          (int)((ulong)param_2 >> 0x10));
  uVar6 = FUN_1010_32e6(pTVar10,iVar11,local_1c,unaff_SS,uVar14,pcVar13,iVar15);
  uVar8 = (ulong)uVar6;
  local_6._3_1_ = (char)uVar6;
  if ((char)uVar6 == '\x02') {
    pTVar10->loaded = 3;
    cVar5 = path_Resolve((void *)pTVar10->pathResolver,(int)((ulong)pTVar10->pathResolver >> 0x10),
                         local_a0,unaff_SS);
    if (cVar5 == '\0') {
      *(undefined1 *)((int)&pTVar10->f_025d + 1) = 1;
    }
    else {
      *(undefined1 *)((int)&pTVar10->f_025d + 1) = 2;
    }
    uVar14 = *(undefined4 *)((int)(void *)pTVar10->game + 0x18);
    uVar6 = dat_ReadFile((int)uVar14,(int)((ulong)uVar14 >> 0x10),(char)pTVar10->f_025d,local_a0,
                         unaff_SS);
    local_6._3_1_ = (char)uVar6;
    uVar8 = (ulong)uVar6;
    if (local_6._3_1_ == '\0') goto LAB_1010_6b52;
    if ((local_6._3_1_ == '\x02') || (local_6._3_1_ == '\x04')) {
      pTVar10->loaded = 0;
      goto LAB_1010_6b43;
    }
LAB_1010_6aa7:
    sprintf(local_1a0);
    pTVar10->loaded = 0;
    uVar14 = *(undefined4 *)((int)(void *)pTVar10->game + 0x18);
    pcVar13 = (char *)0x1010;
    dat_Close((int)uVar14,(int)((ulong)uVar14 >> 0x10));
    if (*(long *)&pTVar10->f_000e != 0) {
      GLOBALUNLOCK(0x1010,pTVar10->f_000c);
      pcVar13 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,pTVar10->f_000c);
      pTVar10->f_000c = 0;
      (&pTVar10->f_000e)[0] = 0;
      (&pTVar10->f_000e)[1] = 0;
      (&pTVar10->f_0012)[0] = 0;
      (&pTVar10->f_0012)[1] = 0;
      pTVar10->loaded = 2;
    }
    puVar7 = local_1a0;
    uVar8 = ZEXT24(puVar7);
    if (unaff_SS == 0 && puVar7 == (undefined1 *)0x0) goto LAB_1010_6b43;
  }
  else {
LAB_1010_6b52:
    if (local_6._3_1_ != '\x03') {
LAB_1010_6c0e:
      return (uint)CONCAT31((int3)(uVar8 >> 8),'\x01' - (local_6._3_1_ == '\0'));
    }
    pTVar10->loaded = 7;
    pcVar13 = local_a0;
    uVar6 = 0xffff;
    do {
      if (uVar6 == 0) break;
      uVar6 = uVar6 - 1;
      pcVar3 = pcVar13;
      pcVar13 = pcVar13 + 1;
    } while (*pcVar3 != '\0');
    if (~uVar6 - 1 < 0xd) {
      FUN_1000_12d4(&pTVar10->field_0x24e,iVar11,local_a0);
      uVar6 = FUN_1010_64f4(pTVar10,iVar11,local_1c._14_2_,local_1c._16_2_);
      uVar8 = (ulong)uVar6;
      if (uVar6 != 0) goto LAB_1010_6c0e;
      goto LAB_1010_6aa7;
    }
    pTVar10->loaded = 0;
    uVar14 = *(undefined4 *)((int)(void *)pTVar10->game + 0x18);
    pcVar13 = (char *)0x1010;
    dat_Close((int)uVar14,(int)((ulong)uVar14 >> 0x10));
    if (*(long *)&pTVar10->f_000e != 0) {
      GLOBALUNLOCK(0x1010,pTVar10->f_000c);
      pcVar13 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,pTVar10->f_000c);
      pTVar10->f_000c = 0;
      (&pTVar10->f_000e)[0] = 0;
      (&pTVar10->f_000e)[1] = 0;
      (&pTVar10->f_0012)[0] = 0;
      (&pTVar10->f_0012)[1] = 0;
      pTVar10->loaded = 2;
    }
    puVar7 = (undefined1 *)0x728c;
  }
  uVar12 = (undefined2)((ulong)pTVar10->game >> 0x10);
  pvVar9 = (void *)pTVar10->game;
  uVar14 = *(undefined4 *)((int)pvVar9 + 0x14);
  puVar4 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)pvVar9 + 0x14) + 0xec);
  uVar6 = (*(code *)*puVar4)(pcVar13,(int)uVar14,(int)((ulong)uVar14 >> 0x10),puVar7);
  uVar8 = (ulong)uVar6;
LAB_1010_6b43:
  return (uint)CONCAT31((int3)(uVar8 >> 8),pTVar10->loaded);
}



// ==== 1010:6c24  Asset72c2_DeletingDtor ====

/* [class] vtable 1010:72c2 (asset class; constructed by 1010:495e) */

undefined2 * __stdcall16far Asset72c2_DeletingDtor(undefined2 *param_1,byte param_2)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0x72c2;
  puVar1[1] = 0x1010;
  *param_1 = 0x2d12;
  puVar1[1] = 0x1010;
  if ((param_2 & 1) != 0) {
    operator_delete(puVar1,uVar2);
  }
  return param_1;
}



// ==== 1010:6c5e  FUN_1010_6c5e ====

undefined2 * __stdcall16far FUN_1010_6c5e(undefined2 *param_1,byte param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  char *unaff_CS;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined2 *)param_1;
  *param_1 = 0x72c6;
  puVar4[1] = 0x1010;
  if (puVar4[9] == 0) goto LAB_1010_6d42;
  if (*(char *)(puVar4 + 0x10) == '\x02') {
    uVar3 = uVar5;
    uVar1 = _fstrrchr(puVar4 + 2,uVar5,0x2e);
    puVar4[0x12] = uVar1;
    puVar4[0x13] = uVar3;
    iVar2 = _fstrnicmp(puVar4[0x12],uVar3,0x6d98,0x1010,2);
    if (iVar2 != 0) {
      iVar2 = _fstrnicmp(*(undefined4 *)(puVar4 + 0x12),0x6d9c,0x1010,2);
      if (iVar2 != 0) {
        iVar2 = _fstrnicmp(*(undefined4 *)(puVar4 + 0x12),0x6da0,0x1010,2);
        if (iVar2 != 0) {
          unaff_CS = (char *)0x1000;
          iVar2 = _fstrnicmp(*(undefined4 *)(puVar4 + 0x12),0x6da4,0x1010,2);
          if ((iVar2 != 0) && (*(char *)((int)puVar4 + 0x21) == '\0')) goto LAB_1010_6d24;
        }
      }
    }
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    GLOBALUNLOCK(0x1000,puVar4[9]);
  }
LAB_1010_6d24:
  GLOBALFREE(unaff_CS,puVar4[9]);
  puVar4[9] = 0;
  *(undefined4 *)(puVar4 + 10) = 0;
LAB_1010_6d42:
  *param_1 = 0x2d12;
  puVar4[1] = 0x1010;
  if ((param_2 & 1) != 0) {
    operator_delete();
  }
  return param_1;
}



// ==== 1010:6d6c  TakePlayer_DeletingDtor ====

/* [class] vtable 1010:72be */

TakePlayer * __stdcall16far TakePlayer_DeletingDtor(TakePlayer *this,uint param_2,byte param_3)

{
  TakePlayer_dtor(this);
  if ((param_2 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}



// ==== 1010:72ca  list_ctor ====

/* [util] linked list constructor (inferred) */

undefined4 * __stdcall16far list_ctor(undefined4 *param_1)

{
  *param_1 = 0;
  ((undefined4 *)param_1)[1] = 0;
  return param_1;
}



// ==== 1010:72e4  list_RemoveAll ====

/* [util]  */

void __stdcall16far list_RemoveAll(long *param_1,undefined2 param_2)

{
  long lVar1;
  
  lVar1 = *param_1;
  while (lVar1 != 0) {
    list_RemoveNode(param_1,param_2,*param_1);
    lVar1 = *param_1;
  }
  *param_1 = 0;
  param_1[1] = 0;
  return;
}



// ==== 1010:731c  list_RemoveHead ====

/* [util] (inferred) */

undefined4 __stdcall16far list_RemoveHead(undefined2 *param_1)

{
  return CONCAT22(((undefined2 *)param_1)[1],*param_1);
}



// ==== 1010:732e  list_GetHead ====

/* [util]  */

undefined4 __stdcall16far list_GetHead(undefined4 param_1)

{
  undefined2 uVar1;
  
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  return CONCAT22(*(undefined2 *)((int)param_1 + 6),*(undefined2 *)((int)param_1 + 4));
}



// ==== 1010:7340  list_Prev ====

/* [util]  */

undefined4 __stdcall16far
list_Prev(undefined2 param_1,undefined2 param_2,undefined4 *param_3,undefined2 param_4)

{
  undefined2 *puVar1;
  
  puVar1 = (undefined2 *)*(undefined4 *)((int)*param_3 + 4);
  *param_3 = puVar1;
  if (puVar1 == (undefined2 *)0x0) {
    return 0;
  }
  return CONCAT22(((undefined2 *)puVar1)[1],*puVar1);
}



// ==== 1010:737a  list_Next ====

/* [util]  */

undefined4 __stdcall16far
list_Next(undefined2 param_1,undefined2 param_2,undefined4 *param_3,undefined2 param_4)

{
  undefined2 *puVar1;
  
  puVar1 = (undefined2 *)*(undefined4 *)((int)*param_3 + 8);
  *param_3 = puVar1;
  if (puVar1 == (undefined2 *)0x0) {
    return 0;
  }
  return CONCAT22(((undefined2 *)puVar1)[1],*puVar1);
}



// ==== 1010:73b4  list_InsertBefore ====

/* [util] (inferred) */

long * __stdcall16far list_InsertBefore(undefined4 param_1,long param_2,int param_3,int param_4)

{
  long *plVar1;
  int in_DX;
  int iVar2;
  undefined2 uVar3;
  long *plVar4;
  int local_4;
  
  if (param_2 == 0) {
    return (long *)0x0;
  }
  if (param_4 == 0 && param_3 == 0) {
    plVar4 = (long *)list_AddTail(param_1,param_2);
    return plVar4;
  }
  plVar1 = (long *)operator_new();
  if (in_DX == 0 && plVar1 == (long *)0x0) {
    plVar1 = (long *)0x0;
    local_4 = 0;
  }
  else {
    *plVar1 = 0;
    plVar1[1] = 0;
    plVar1[2] = 0;
    local_4 = in_DX;
  }
  if (local_4 != 0 || plVar1 != (long *)0x0) {
    *plVar1 = param_2;
    *(int *)(plVar1 + 1) = param_3;
    *(int *)((int)plVar1 + 6) = param_4;
    plVar1[2] = *(long *)(param_3 + 8);
    if (*(long *)(param_3 + 8) == 0) {
      uVar3 = (undefined2)((ulong)param_1 >> 0x10);
      iVar2 = (int)param_1;
    }
    else {
      uVar3 = (undefined2)((ulong)*(undefined4 *)(param_3 + 8) >> 0x10);
      iVar2 = (int)*(undefined4 *)(param_3 + 8);
    }
    *(undefined2 *)(iVar2 + 4) = plVar1;
    *(int *)(iVar2 + 6) = local_4;
    *(undefined2 *)(param_3 + 8) = plVar1;
    *(int *)(param_3 + 10) = local_4;
  }
  return (long *)CONCAT22(local_4,plVar1);
}



// ==== 1010:748a  list_InsertAfter ====

/* [util] (inferred) */

long * __stdcall16far list_InsertAfter(undefined2 *param_1,long param_2,int param_3,int param_4)

{
  long *plVar1;
  int in_DX;
  int iVar2;
  undefined2 uVar3;
  long *plVar4;
  int local_4;
  
  if (param_2 == 0) {
    return (long *)0x0;
  }
  if (param_4 == 0 && param_3 == 0) {
    plVar4 = (long *)list_AddTail(param_1,param_2);
    return plVar4;
  }
  plVar1 = (long *)operator_new();
  if (in_DX == 0 && plVar1 == (long *)0x0) {
    plVar1 = (long *)0x0;
    local_4 = 0;
  }
  else {
    *plVar1 = 0;
    plVar1[1] = 0;
    plVar1[2] = 0;
    local_4 = in_DX;
  }
  if (local_4 != 0 || plVar1 != (long *)0x0) {
    *plVar1 = param_2;
    *(int *)(plVar1 + 2) = param_3;
    *(int *)((int)plVar1 + 10) = param_4;
    plVar1[1] = *(long *)(param_3 + 4);
    if (*(long *)(param_3 + 4) == 0) {
      *param_1 = plVar1;
      ((undefined2 *)param_1)[1] = local_4;
    }
    else {
      uVar3 = (undefined2)((ulong)*(undefined4 *)(param_3 + 4) >> 0x10);
      iVar2 = (int)*(undefined4 *)(param_3 + 4);
      *(undefined2 *)(iVar2 + 8) = plVar1;
      *(int *)(iVar2 + 10) = local_4;
    }
    *(undefined2 *)(param_3 + 4) = plVar1;
    *(int *)(param_3 + 6) = local_4;
  }
  return (long *)CONCAT22(local_4,plVar1);
}



// ==== 1010:7566  list_AddTail ====

/* [util] allocates 12-byte node */

undefined4 * __stdcall16far list_AddTail(long *param_1,undefined2 param_2,undefined4 param_3)

{
  undefined4 *puVar1;
  int in_DX;
  int iVar2;
  undefined2 uVar3;
  int local_4;
  
  if (*param_1 == 0) {
    puVar1 = (undefined4 *)operator_new(0xc);
    if (in_DX == 0 && puVar1 == (undefined4 *)0x0) {
      puVar1 = (undefined4 *)0x0;
      local_4 = 0;
    }
    else {
      *puVar1 = 0;
      puVar1[1] = 0;
      puVar1[2] = 0;
      local_4 = in_DX;
    }
    if (local_4 == 0 && puVar1 == (undefined4 *)0x0) goto LAB_1010_7660;
    puVar1[1] = 0;
    puVar1[2] = 0;
    *puVar1 = param_3;
    *(undefined4 **)(param_1 + 1) = puVar1;
    *(int *)((int)param_1 + 6) = local_4;
  }
  else {
    puVar1 = (undefined4 *)operator_new(0xc);
    if (in_DX == 0 && puVar1 == (undefined4 *)0x0) {
      puVar1 = (undefined4 *)0x0;
      local_4 = 0;
    }
    else {
      *puVar1 = 0;
      puVar1[1] = 0;
      puVar1[2] = 0;
      local_4 = in_DX;
    }
    if (local_4 == 0 && puVar1 == (undefined4 *)0x0) goto LAB_1010_7660;
    puVar1[1] = 0;
    *puVar1 = param_3;
    puVar1[2] = *param_1;
    uVar3 = (undefined2)((ulong)*param_1 >> 0x10);
    iVar2 = (int)*param_1;
    *(undefined2 *)(iVar2 + 4) = puVar1;
    *(int *)(iVar2 + 6) = local_4;
  }
  *(undefined4 **)param_1 = puVar1;
  *(int *)((int)param_1 + 2) = local_4;
LAB_1010_7660:
  return (undefined4 *)CONCAT22(local_4,puVar1);
}



// ==== 1010:766c  list_Find ====

/* [util] (inferred) */

long * __stdcall16far list_Find(undefined4 param_1,long param_2)

{
  int iVar1;
  int iVar2;
  long *plVar3;
  int iVar4;
  undefined2 uVar5;
  long *plVar6;
  int local_8;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  iVar1 = *(int *)(iVar4 + 4);
  iVar2 = *(int *)(iVar4 + 6);
  if (param_2 == 0) {
    plVar6 = (long *)0x0;
  }
  else if (iVar2 == 0 && iVar1 == 0) {
    plVar6 = (long *)list_AddTail(iVar4,uVar5,param_2);
  }
  else {
    local_8 = iVar2;
    plVar3 = (long *)operator_new();
    if (local_8 == 0 && plVar3 == (long *)0x0) {
      plVar3 = (long *)0x0;
      local_8 = 0;
    }
    else {
      *plVar3 = 0;
      plVar3[1] = 0;
      plVar3[2] = 0;
    }
    if (local_8 != 0 || plVar3 != (long *)0x0) {
      *plVar3 = param_2;
      *(int *)(plVar3 + 1) = iVar1;
      *(int *)((int)plVar3 + 6) = iVar2;
      plVar3[2] = *(long *)(iVar1 + 8);
      if (*(long *)(iVar1 + 8) != 0) {
        uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar1 + 8) >> 0x10);
        iVar4 = (int)*(undefined4 *)(iVar1 + 8);
      }
      *(undefined2 *)(iVar4 + 4) = plVar3;
      *(int *)(iVar4 + 6) = local_8;
      *(undefined2 *)(iVar1 + 8) = plVar3;
      *(int *)(iVar1 + 10) = local_8;
    }
    plVar6 = (long *)CONCAT22(local_8,plVar3);
  }
  return plVar6;
}



// ==== 1010:7758  list_GetData ====

/* [util]  */

undefined4 __stdcall16far list_GetData(undefined2 param_1,undefined2 param_2,undefined2 *param_3)

{
  int iVar1;
  
  iVar1 = (int)((ulong)param_3 >> 0x10);
  if (iVar1 == 0 && (undefined2 *)param_3 == (undefined2 *)0x0) {
    return 0;
  }
  return CONCAT22(((undefined2 *)param_3)[1],*param_3);
}



// ==== 1010:7778  list_DeleteHead ====

/* [util] (inferred) */

void __stdcall16far list_DeleteHead(undefined4 *param_1,undefined2 param_2)

{
  list_RemoveNode(param_1,param_2,*param_1);
  return;
}



// ==== 1010:7792  list_RemoveNode ====

/* [util] (inferred) */

void __stdcall16far list_RemoveNode(long *param_1,long *param_2)

{
  long lVar1;
  undefined2 *puVar2;
  long *plVar3;
  int iVar4;
  
  iVar4 = (int)((ulong)param_2 >> 0x10);
  plVar3 = (long *)param_2;
  if (iVar4 != 0 || plVar3 != (long *)0x0) {
    if (*param_2 != 0) {
      if (*(int *)((int)plVar3 + 2) != 0 || *(undefined4 **)param_2 != (undefined4 *)0x0) {
        puVar2 = (undefined2 *)(undefined2 *)**(undefined4 **)param_2;
        (*(code *)*puVar2)();
      }
      *param_2 = 0;
    }
    if (plVar3[1] == 0) {
      lVar1 = plVar3[2];
      *param_1 = lVar1;
      if (lVar1 == 0) {
        ((long *)param_1)[1] = 0;
      }
      else {
        *(undefined4 *)((int)*param_1 + 4) = 0;
      }
    }
    else if (plVar3[2] == 0) {
      ((long *)param_1)[1] = plVar3[1];
      *(undefined4 *)((int)plVar3[1] + 8) = 0;
    }
    else {
      *(long *)((int)plVar3[2] + 4) = plVar3[1];
      *(long *)((int)plVar3[1] + 8) = plVar3[2];
    }
    if (iVar4 != 0 || plVar3 != (long *)0x0) {
      operator_delete(plVar3,iVar4);
    }
  }
  return;
}



// ==== 1010:7874  cue_ctor ====

/* [take] (inferred) */

undefined2 * __stdcall16far
cue_ctor(undefined2 *param_1,undefined2 param_2,undefined4 param_3,char *param_4,char *param_5,
        undefined2 param_6,undefined2 param_7)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  undefined4 local_6;
  
  *param_1 = param_6;
  param_1[1] = param_7;
  local_6 = (undefined2 *)CONCAT22(param_2,param_1);
  pcVar6 = (char *)(param_1 + 4);
  uVar7 = (undefined2)((ulong)param_5 >> 0x10);
  pcVar5 = (char *)param_5;
  uVar3 = 0xffff;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
  } while (*pcVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar5 = pcVar5 + -uVar3;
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
  pcVar6 = (char *)(param_1 + 0x46);
  uVar7 = (undefined2)((ulong)param_4 >> 0x10);
  pcVar5 = (char *)param_4;
  uVar3 = 0xffff;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
  } while (*pcVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar5 = pcVar5 + -uVar3;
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
  *(undefined4 *)(param_1 + 2) = param_3;
  *(undefined1 *)(param_1 + 0x2db) = 1;
  *(undefined1 *)((int)param_1 + 0x5b5) = 0;
  *(undefined1 *)(param_1 + 0x2da) = 0;
  *(undefined4 *)(param_1 + 0x2dc) = 0;
  *(undefined1 *)(param_1 + 0x88) = 0;
  *(undefined1 *)(param_1 + 0xca) = 0;
  *(undefined1 *)(param_1 + 0x10c) = 0;
  *(undefined1 *)(param_1 + 0x14e) = 0;
  *(undefined1 *)(param_1 + 400) = 0;
  *(undefined1 *)(param_1 + 0x214) = 0;
  *(undefined1 *)(param_1 + 0x1d2) = 0;
  *(undefined1 *)(param_1 + 0x256) = 0;
  *(undefined1 *)(param_1 + 0x298) = 0;
  param_1[0x2de] = 0;
  return local_6;
}



// ==== 1010:7942  take_FreeBuffer5bc ====

/* [take]  */

void __stdcall16far take_FreeBuffer5bc(TakePlayer *this,undefined2 param_2)

{
  int iVar1;
  int iVar2;
  
  iVar1 = ((TakePlayer *)this)->f_05bc;
  if (iVar1 == 0) {
    ((TakePlayer *)this)->f_05bc = 0;
    return;
  }
  iVar2 = iVar1;
  GLOBALUNLOCK();
  GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar1,iVar2);
  (&((TakePlayer *)this)->f_05b8)[0] = 0;
  (&((TakePlayer *)this)->f_05b8)[1] = 0;
  ((TakePlayer *)this)->f_05bc = 0;
  return;
}



// ==== 1010:798e  dat_LookupTake ====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* [dat] lazy-loads IZZY.DIR (18-byte records; count = filelength/18) and binary-searches by name
   (_fstricmp); 0 found / 1 missing / 2 alloc / 3 read */

undefined2 __stdcall16far dat_LookupTake(undefined4 *param_1,undefined4 param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  char cVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  undefined4 *puVar10;
  char *pcVar11;
  char *pcVar12;
  undefined2 uVar13;
  char *unaff_CS;
  undefined2 uVar14;
  undefined2 uVar15;
  char local_8a [120];
  long local_12;
  char *local_e;
  undefined2 uStack_c;
  undefined4 local_a;
  undefined4 local_6;
  
  uVar13 = (undefined2)((ulong)param_1 >> 0x10);
  puVar10 = (undefined4 *)param_1;
  if (puVar10[0x16e] != 0) {
LAB_1010_7ae6:
    local_6 = 0;
    iVar8 = DAT_1030_05ce - (uint)(DAT_1030_05cc == 0);
    local_a = CONCAT22(iVar8,DAT_1030_05cc + -1);
    if (-1 < iVar8) {
      do {
        local_12 = (long)(local_6 + local_a) >> 1;
        local_e = (char *)((int)local_12 * 0x12 + *(int *)(puVar10 + 0x16e));
        uVar15 = *(undefined2 *)((int)puVar10 + 0x5ba);
        pcVar12 = (char *)param_3;
        uVar14 = (undefined2)((ulong)param_3 >> 0x10);
        uStack_c = uVar15;
        iVar8 = _fstricmp(pcVar12,uVar14,local_e,uVar15);
        if (iVar8 == 0) {
          uVar13 = (undefined2)((ulong)param_2 >> 0x10);
          _fmemmove((int)param_2,uVar13,local_e,uStack_c,0x12);
          cVar3 = take_GetChannelFlag((TakePlayer *)*(undefined4 *)((int)*param_1 + 8));
          if ((cVar3 != '\x01') || (_DAT_1030_05cc + -1 <= local_12)) goto LAB_1010_7bfd;
          local_e = local_e + 0x12;
          iVar8 = _fstrrchr(local_e,uStack_c,0x2e);
          local_6 = CONCAT22(uVar15,(int)local_6);
          iVar8 = _fstricmp(iVar8 + 1,uVar15,0x8766,0x1010);
          if (iVar8 != 0) goto LAB_1010_7bfd;
          uVar6 = 0xffff;
          pcVar11 = local_e;
          goto code_r0x10107bd6;
        }
        if (iVar8 < 0) {
          local_a = local_12 + -1;
        }
        else {
          local_6 = local_12 + 1;
        }
      } while ((long)local_6 <= local_a);
    }
    return 1;
  }
  pcVar11 = (char *)(puVar10 + 0x23);
  pcVar12 = local_8a;
  uVar6 = 0xffff;
  do {
    if (uVar6 == 0) break;
    uVar6 = uVar6 - 1;
    pcVar1 = pcVar11;
    pcVar11 = pcVar11 + 1;
  } while (*pcVar1 != '\0');
  uVar6 = ~uVar6;
  pcVar11 = pcVar11 + -uVar6;
  for (uVar7 = uVar6 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
    pcVar2 = pcVar12;
    pcVar12 = pcVar12 + 2;
    pcVar1 = pcVar11;
    pcVar11 = pcVar11 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar6 = (uint)((uVar6 & 1) != 0); uVar6 != 0; uVar6 = uVar6 - 1) {
    pcVar2 = pcVar12;
    pcVar12 = pcVar12 + 1;
    pcVar1 = pcVar11;
    pcVar11 = pcVar11 + 1;
    *pcVar2 = *pcVar1;
  }
  pcVar11 = (char *)0x39ac;
  pcVar12 = local_8a;
  uVar6 = 0xffff;
  do {
    if (uVar6 == 0) break;
    uVar6 = uVar6 - 1;
    pcVar1 = pcVar11;
    pcVar11 = pcVar11 + 1;
  } while (*pcVar1 != '\0');
  uVar6 = ~uVar6;
  pcVar11 = pcVar11 + -uVar6;
  iVar8 = -1;
  do {
    if (iVar8 == 0) break;
    iVar8 = iVar8 + -1;
    pcVar1 = pcVar12;
    pcVar12 = pcVar12 + 1;
  } while (*pcVar1 != '\0');
  pcVar12 = pcVar12 + -1;
  for (uVar7 = uVar6 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
    pcVar2 = pcVar12;
    pcVar12 = pcVar12 + 2;
    pcVar1 = pcVar11;
    pcVar11 = pcVar11 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar6 = (uint)((uVar6 & 1) != 0); uVar6 != 0; uVar6 = uVar6 - 1) {
    pcVar2 = pcVar12;
    pcVar12 = pcVar12 + 1;
    pcVar1 = pcVar11;
    pcVar11 = pcVar11 + 1;
    *pcVar2 = *pcVar1;
  }
  pcVar11 = (char *)0x39a2;
  pcVar12 = local_8a;
  uVar6 = 0xffff;
  do {
    if (uVar6 == 0) break;
    uVar6 = uVar6 - 1;
    pcVar1 = pcVar11;
    pcVar11 = pcVar11 + 1;
  } while (*pcVar1 != '\0');
  uVar6 = ~uVar6;
  pcVar11 = pcVar11 + -uVar6;
  iVar8 = -1;
  do {
    if (iVar8 == 0) break;
    iVar8 = iVar8 + -1;
    pcVar1 = pcVar12;
    pcVar12 = pcVar12 + 1;
  } while (*pcVar1 != '\0');
  pcVar12 = pcVar12 + -1;
  for (uVar7 = uVar6 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
    pcVar2 = pcVar12;
    pcVar12 = pcVar12 + 2;
    pcVar1 = pcVar11;
    pcVar11 = pcVar11 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar6 = (uint)((uVar6 & 1) != 0); uVar6 != 0; uVar6 = uVar6 - 1) {
    pcVar2 = pcVar12;
    pcVar12 = pcVar12 + 1;
    pcVar1 = pcVar11;
    pcVar11 = pcVar11 + 1;
    *pcVar2 = *pcVar1;
  }
  local_6 = local_6 & 0xffff;
  iVar8 = 0;
  do {
    iVar4 = _LOPEN(unaff_CS,0x40,local_8a);
    if (iVar4 != -1) break;
    iVar8 = iVar8 + 1;
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
  } while (iVar8 < 3);
  if (iVar4 != -1) {
    uVar15 = 0x12;
    uVar14 = 0;
    iVar8 = _filelength(iVar4);
    local_6 = (ulong)iVar8;
    _DAT_1030_05cc = (long)iVar8 / CONCAT22(uVar14,uVar15);
    iVar9 = (int)((long)iVar8 % CONCAT22(uVar14,uVar15));
    uVar15 = 0x42;
    iVar8 = GLOBALALLOC(0x1000,iVar8,iVar8 >> 0xf);
    *(int *)(puVar10 + 0x16f) = iVar8;
    if (iVar8 != 0) {
      uVar15 = GLOBALLOCK((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                          *(undefined2 *)(puVar10 + 0x16f),uVar15);
      *(undefined2 *)(puVar10 + 0x16e) = uVar15;
      *(int *)((int)puVar10 + 0x5ba) = iVar9;
    }
    if (puVar10[0x16e] == 0) {
      return 2;
    }
    iVar8 = iVar4;
    iVar5 = _HREAD((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,(int)local_6,
                   (int)(local_6 >> 0x10),(int)puVar10[0x16e],(int)((ulong)puVar10[0x16e] >> 0x10));
    if ((iVar5 == (int)local_6) && (iVar9 == local_6._2_2_)) {
      _LCLOSE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar4,iVar8);
      goto LAB_1010_7ae6;
    }
  }
  return 3;
  while( true ) {
    uVar6 = uVar6 - 1;
    pcVar1 = pcVar11;
    pcVar11 = pcVar11 + 1;
    if (*pcVar1 == '\0') break;
code_r0x10107bd6:
    if (uVar6 == 0) break;
  }
  uVar6 = ~uVar6;
  pcVar11 = pcVar11 + -uVar6;
  for (uVar7 = uVar6 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
    pcVar2 = pcVar12;
    pcVar12 = pcVar12 + 2;
    pcVar1 = pcVar11;
    pcVar11 = pcVar11 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar6 = (uint)((uVar6 & 1) != 0); uVar6 != 0; uVar6 = uVar6 - 1) {
    pcVar2 = pcVar12;
    pcVar12 = pcVar12 + 1;
    pcVar1 = pcVar11;
    pcVar11 = pcVar11 + 1;
    *pcVar2 = *pcVar1;
  }
  _fmemmove((int)param_2,uVar13,local_e,uStack_c,0x12);
LAB_1010_7bfd:
  DAT_1030_05c2 = 0;
  DAT_1030_05be = 0;
  DAT_1030_05c0 = 0;
  local_6 = 1;
  do {
    iVar8 = *(int *)(local_6._2_2_ * 2 + 0x5c4);
    if (iVar8 == (int)local_12) {
      DAT_1030_05be = *(undefined2 *)((local_6._2_2_ + 1) * 2 + 0x5c4);
      DAT_1030_05c0 = *(undefined2 *)((local_6._2_2_ + 2) * 2 + 0x5c4);
      iVar8 = local_6._2_2_ + 3;
      local_6 = CONCAT22(iVar8,(int)local_6);
      DAT_1030_05c2 = *(undefined2 *)(iVar8 * 2 + 0x5c4);
    }
    else if (iVar8 == -1) {
      local_6 = (ulong)local_6._2_2_ << 0x10;
    }
    else {
      local_6 = CONCAT22(local_6._2_2_ + 4,(int)local_6);
    }
  } while ((int)local_6 != 0);
  local_a = CONCAT22(DAT_1030_05be,(undefined2)local_a);
  DAT_1030_05bc = (int)local_12;
  util_Nop();
  return 0;
}



// ==== 1010:7c88  video_Prepare ====

/* [video] _fstat then video_PlayAvi */

int __stdcall16far video_Prepare(undefined4 *param_1,char param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  char cVar3;
  uint uVar4;
  ulong uVar5;
  int iVar6;
  uint uVar7;
  int in_DX;
  char *pcVar8;
  char *pcVar9;
  undefined2 unaff_SS;
  char local_a8 [132];
  undefined1 local_24 [14];
  ulong local_16;
  undefined4 local_6;
  
  local_6 = CONCAT22(3,(undefined2)local_6);
  if (param_2 == '\x01') {
    uVar4 = dat_FindEntry(*(undefined4 *)((int)*param_1 + 0x18),(char *)param_3,param_3._2_2_);
    local_6 = CONCAT22(in_DX,uVar4);
    uVar5 = (ulong)uVar4;
    if ((uVar4 != 0xffff) || (in_DX != -1)) goto LAB_1010_7e0f;
    cVar3 = video_PlayAvi((undefined4 *)param_1,(int)((ulong)param_1 >> 0x10),(char *)param_3,
                          param_3._2_2_,local_a8,unaff_SS);
    if (cVar3 != '\0') {
      pcVar8 = (char *)0x39ac;
      pcVar9 = local_a8;
      uVar4 = 0xffff;
      do {
        if (uVar4 == 0) break;
        uVar4 = uVar4 - 1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
      } while (*pcVar1 != '\0');
      uVar4 = ~uVar4;
      pcVar8 = pcVar8 + -uVar4;
      iVar6 = -1;
      do {
        if (iVar6 == 0) break;
        iVar6 = iVar6 + -1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
      } while (*pcVar1 != '\0');
      pcVar9 = pcVar9 + -1;
      for (uVar7 = uVar4 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
        pcVar2 = pcVar9;
        pcVar9 = pcVar9 + 2;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
        pcVar2 = pcVar9;
        pcVar9 = pcVar9 + 1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
        *pcVar2 = *pcVar1;
      }
      pcVar9 = local_a8;
      uVar4 = 0xffff;
      do {
        if (uVar4 == 0) break;
        uVar4 = uVar4 - 1;
        pcVar1 = (char *)param_3;
        param_3._0_2_ = (char *)param_3 + 1;
      } while (*pcVar1 != '\0');
      uVar4 = ~uVar4;
      param_3._0_2_ = (char *)param_3 + -uVar4;
      iVar6 = -1;
      do {
        if (iVar6 == 0) break;
        iVar6 = iVar6 + -1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
      } while (*pcVar1 != '\0');
      pcVar9 = pcVar9 + -1;
      for (uVar7 = uVar4 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
        pcVar2 = pcVar9;
        pcVar9 = pcVar9 + 2;
        pcVar1 = (char *)param_3;
        param_3._0_2_ = (char *)param_3 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
        pcVar2 = pcVar9;
        pcVar9 = pcVar9 + 1;
        pcVar1 = (char *)param_3;
        param_3._0_2_ = (char *)param_3 + 1;
        *pcVar2 = *pcVar1;
      }
      iVar6 = _LOPEN(0x1010,0x40,local_a8);
      local_6._2_2_ = iVar6;
      if (iVar6 != -1) goto LAB_1010_7de9;
LAB_1010_7d5a:
      iVar6 = 0;
      goto LAB_1010_7dec;
    }
  }
  else {
    cVar3 = video_PlayAvi(param_1,param_3,local_a8,unaff_SS);
    if (cVar3 != '\0') {
      pcVar8 = (char *)0x39ac;
      pcVar9 = local_a8;
      uVar4 = 0xffff;
      do {
        if (uVar4 == 0) break;
        uVar4 = uVar4 - 1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
      } while (*pcVar1 != '\0');
      uVar4 = ~uVar4;
      pcVar8 = pcVar8 + -uVar4;
      iVar6 = -1;
      do {
        if (iVar6 == 0) break;
        iVar6 = iVar6 + -1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
      } while (*pcVar1 != '\0');
      pcVar9 = pcVar9 + -1;
      for (uVar7 = uVar4 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
        pcVar2 = pcVar9;
        pcVar9 = pcVar9 + 2;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
        pcVar2 = pcVar9;
        pcVar9 = pcVar9 + 1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
        *pcVar2 = *pcVar1;
      }
      pcVar9 = local_a8;
      uVar4 = 0xffff;
      do {
        if (uVar4 == 0) break;
        uVar4 = uVar4 - 1;
        pcVar1 = (char *)param_3;
        param_3._0_2_ = (char *)param_3 + 1;
      } while (*pcVar1 != '\0');
      uVar4 = ~uVar4;
      param_3._0_2_ = (char *)param_3 + -uVar4;
      iVar6 = -1;
      do {
        if (iVar6 == 0) break;
        iVar6 = iVar6 + -1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
      } while (*pcVar1 != '\0');
      pcVar9 = pcVar9 + -1;
      for (uVar7 = uVar4 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
        pcVar2 = pcVar9;
        pcVar9 = pcVar9 + 2;
        pcVar1 = (char *)param_3;
        param_3._0_2_ = (char *)param_3 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
        pcVar2 = pcVar9;
        pcVar9 = pcVar9 + 1;
        pcVar1 = (char *)param_3;
        param_3._0_2_ = (char *)param_3 + 1;
        *pcVar2 = *pcVar1;
      }
      iVar6 = _LOPEN(0x1010,0x40,local_a8);
      local_6._2_2_ = iVar6;
      if (iVar6 == -1) goto LAB_1010_7d5a;
LAB_1010_7de9:
      iVar6 = local_6._2_2_;
LAB_1010_7dec:
      if (iVar6 != -1) {
        _fstat(iVar6,local_24);
        _LCLOSE();
        local_6 = local_16;
        uVar5 = local_16;
        goto LAB_1010_7e0f;
      }
    }
  }
  local_6 = 0;
  uVar5 = 0;
LAB_1010_7e0f:
  uVar4 = (uint)uVar5;
  return (int)(CONCAT22(local_6._2_2_ * 5 + (uint)CARRY2(uVar4,uVar4) * 2 +
                        (uint)CARRY2(uVar4 * 2,uVar4 * 2) + (uint)CARRY2(uVar4 * 4,uVar4),uVar4 * 5)
              / 0x5000) + 1;
}



// ==== 1010:7e44  FUN_1010_7e44 ====

void __stdcall16far FUN_1010_7e44(int param_1,undefined2 param_2,char *param_3,char *param_4)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  int in_DX;
  char *pcVar6;
  char *pcVar7;
  char *pcVar8;
  char *pcVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  
  iVar3 = lib_crt_1000_1220(param_3,0x3a);
  pcVar9 = (char *)param_4;
  uVar11 = (undefined2)((ulong)param_4 >> 0x10);
  pcVar7 = (char *)param_3;
  uVar10 = (undefined2)((ulong)param_3 >> 0x10);
  if (in_DX == 0 && iVar3 == 0) {
    pcVar6 = (char *)(param_1 + 0x428);
    uVar4 = 0xffff;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      pcVar1 = pcVar6;
      pcVar6 = pcVar6 + 1;
    } while (*pcVar1 != '\0');
    uVar4 = ~uVar4;
    pcVar6 = pcVar6 + -uVar4;
    pcVar8 = pcVar9;
    for (uVar5 = uVar4 >> 1; uVar5 != 0; uVar5 = uVar5 - 1) {
      pcVar2 = pcVar8;
      pcVar8 = pcVar8 + 2;
      pcVar1 = pcVar6;
      pcVar6 = pcVar6 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
      pcVar2 = pcVar8;
      pcVar8 = pcVar8 + 1;
      pcVar1 = pcVar6;
      pcVar6 = pcVar6 + 1;
      *pcVar2 = *pcVar1;
    }
    pcVar6 = (char *)0x39ac;
    uVar4 = 0xffff;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      pcVar1 = pcVar6;
      pcVar6 = pcVar6 + 1;
    } while (*pcVar1 != '\0');
    uVar4 = ~uVar4;
    pcVar6 = pcVar6 + -uVar4;
    iVar3 = -1;
    pcVar8 = pcVar9;
    do {
      if (iVar3 == 0) break;
      iVar3 = iVar3 + -1;
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 1;
    } while (*pcVar1 != '\0');
    pcVar8 = pcVar8 + -1;
    for (uVar5 = uVar4 >> 1; uVar5 != 0; uVar5 = uVar5 - 1) {
      pcVar2 = pcVar8;
      pcVar8 = pcVar8 + 2;
      pcVar1 = pcVar6;
      pcVar6 = pcVar6 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
      pcVar2 = pcVar8;
      pcVar8 = pcVar8 + 1;
      pcVar1 = pcVar6;
      pcVar6 = pcVar6 + 1;
      *pcVar2 = *pcVar1;
    }
    uVar4 = 0xffff;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
    } while (*pcVar1 != '\0');
    uVar4 = ~uVar4;
    pcVar7 = pcVar7 + -uVar4;
    iVar3 = -1;
    do {
      if (iVar3 == 0) break;
      iVar3 = iVar3 + -1;
      pcVar1 = pcVar9;
      pcVar9 = pcVar9 + 1;
    } while (*pcVar1 != '\0');
    pcVar9 = pcVar9 + -1;
  }
  else {
    uVar4 = 0xffff;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
    } while (*pcVar1 != '\0');
    uVar4 = ~uVar4;
    pcVar7 = pcVar7 + -uVar4;
  }
  for (uVar5 = uVar4 >> 1; uVar5 != 0; uVar5 = uVar5 - 1) {
    pcVar2 = pcVar9;
    pcVar9 = pcVar9 + 2;
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar9;
    pcVar9 = pcVar9 + 1;
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 1;
    *pcVar2 = *pcVar1;
  }
  return;
}



// ==== 1010:7f02  config_SetPathC ====

/* [config]  */

undefined2 __stdcall16far config_SetPathC(int param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  
  pcVar5 = (char *)(param_1 + 0x428);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar6 = (char *)param_3;
  uVar3 = 0xffff;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
  } while (*pcVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar6 = pcVar6 + -uVar3;
  for (uVar4 = uVar3 >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 2;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
    *pcVar2 = *pcVar1;
  }
  return 1;
}



// ==== 1010:7f3c  config_SetPathB ====

/* [config]  */

undefined2 __stdcall16far config_SetPathB(int param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  
  pcVar5 = (char *)(param_1 + 0x3a4);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar6 = (char *)param_3;
  uVar3 = 0xffff;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
  } while (*pcVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar6 = pcVar6 + -uVar3;
  for (uVar4 = uVar3 >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 2;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
    *pcVar2 = *pcVar1;
  }
  return 1;
}



// ==== 1010:7f76  config_SetPathA ====

/* [config]  */

undefined2 __stdcall16far config_SetPathA(int param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  
  pcVar5 = (char *)(param_1 + 0x4ac);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar6 = (char *)param_3;
  uVar3 = 0xffff;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
  } while (*pcVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar6 = pcVar6 + -uVar3;
  for (uVar4 = uVar3 >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 2;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
    *pcVar2 = *pcVar1;
  }
  return 1;
}



// ==== 1010:7fb0  FUN_1010_7fb0 ====

undefined2 __stdcall16far FUN_1010_7fb0(int param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  
  pcVar5 = (char *)(param_1 + 0x530);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar6 = (char *)param_3;
  uVar3 = 0xffff;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
  } while (*pcVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar6 = pcVar6 + -uVar3;
  for (uVar4 = uVar3 >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 2;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
    *pcVar2 = *pcVar1;
  }
  return 1;
}



// ==== 1010:7fea  config_SetPath218 ====

/* [config] copies path string to +0x218 */

undefined2 __stdcall16far config_SetPath218(int param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  
  pcVar5 = (char *)(param_1 + 0x218);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar6 = (char *)param_3;
  uVar3 = 0xffff;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
  } while (*pcVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar6 = pcVar6 + -uVar3;
  for (uVar4 = uVar3 >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 2;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
    *pcVar2 = *pcVar1;
  }
  return 1;
}



// ==== 1010:8024  config_SetPath110 ====

/* [config] copies path string to +0x110 */

undefined2 __stdcall16far config_SetPath110(int param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  
  pcVar5 = (char *)(param_1 + 0x110);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar6 = (char *)param_3;
  uVar3 = 0xffff;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
  } while (*pcVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar6 = pcVar6 + -uVar3;
  for (uVar4 = uVar3 >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 2;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
    *pcVar2 = *pcVar1;
  }
  return 1;
}



// ==== 1010:805e  config_SetPath194 ====

/* [config] copies path string to +0x194 */

undefined2 __stdcall16far config_SetPath194(int param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  
  pcVar5 = (char *)(param_1 + 0x194);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar6 = (char *)param_3;
  uVar3 = 0xffff;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
  } while (*pcVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar6 = pcVar6 + -uVar3;
  for (uVar4 = uVar3 >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 2;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
    *pcVar2 = *pcVar1;
  }
  return 1;
}



// ==== 1010:8098  config_SetPath29c ====

/* [config] copies path string to +0x29c */

undefined2 __stdcall16far config_SetPath29c(int param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  
  pcVar5 = (char *)(param_1 + 0x29c);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar6 = (char *)param_3;
  uVar3 = 0xffff;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
  } while (*pcVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar6 = pcVar6 + -uVar3;
  for (uVar4 = uVar3 >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 2;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
    *pcVar2 = *pcVar1;
  }
  return 1;
}



// ==== 1010:80d2  config_SetPath320 ====

/* [config] copies path string to +0x320 */

undefined2 __stdcall16far config_SetPath320(int param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  
  pcVar5 = (char *)(param_1 + 800);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar6 = (char *)param_3;
  uVar3 = 0xffff;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
  } while (*pcVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar6 = pcVar6 + -uVar3;
  for (uVar4 = uVar3 >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 2;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
    *pcVar2 = *pcVar1;
  }
  return 1;
}



// ==== 1010:810c  take_SetFlag5b4 ====

/* [take]  */

undefined1 __stdcall16far take_SetFlag5b4(TakePlayer *this,undefined1 param_2)

{
  *(undefined1 *)&((TakePlayer *)this)->f_05b4 = param_2;
  return 1;
}



// ==== 1010:8120  take_SetFlag5b5 ====

/* [take]  */

undefined1 __stdcall16far take_SetFlag5b5(TakePlayer *this,undefined1 param_2)

{
  *(undefined1 *)((int)&((TakePlayer *)this)->f_05b4 + 1) = param_2;
  return 1;
}



// ==== 1010:8134  config_SetPathD ====

/* [config]  */

undefined2 __stdcall16far config_SetPathD(int param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  
  pcVar5 = (char *)(param_1 + 8);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar6 = (char *)param_3;
  uVar3 = 0xffff;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
  } while (*pcVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar6 = pcVar6 + -uVar3;
  for (uVar4 = uVar3 >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 2;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
    *pcVar2 = *pcVar1;
  }
  return 1;
}



// ==== 1010:816c  config_SetPath29cB ====

/* [config] copies path string to +0x29c (variant) */

undefined2 __stdcall16far config_SetPath29cB(int param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  
  pcVar5 = (char *)(param_1 + 0x29c);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar6 = (char *)param_3;
  uVar3 = 0xffff;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
  } while (*pcVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar5 = pcVar5 + -uVar3;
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
  return 1;
}



// ==== 1010:81a6  config_SetPath08c ====

/* [config] copies path string to +0x8c */

undefined2 __stdcall16far config_SetPath08c(int param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  
  pcVar5 = (char *)(param_1 + 0x8c);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar6 = (char *)param_3;
  uVar3 = 0xffff;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
  } while (*pcVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar6 = pcVar6 + -uVar3;
  for (uVar4 = uVar3 >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 2;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar3 = (uint)((uVar3 & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
    *pcVar2 = *pcVar1;
  }
  return 1;
}



// ==== 1010:81e0  config_SetPath08cB ====

/* [config] copies path string to +0x8c (variant) */

undefined2 __stdcall16far config_SetPath08cB(int param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 uVar7;
  
  pcVar5 = (char *)(param_1 + 0x8c);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar6 = (char *)param_3;
  uVar3 = 0xffff;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
  } while (*pcVar1 != '\0');
  uVar3 = ~uVar3;
  pcVar5 = pcVar5 + -uVar3;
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
  return 1;
}



// ==== 1010:821a  video_PlayAvi ====

/* [video] used by Avi (B7) */

uint __stdcall16far video_PlayAvi(undefined4 *param_1,char *param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  char cVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  int iVar7;
  char *pcVar8;
  char *pcVar9;
  char *pcVar10;
  char *pcVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  char local_88 [132];
  int local_4;
  
  uVar4 = path_Resolve(param_1,param_2);
  pcVar11 = (char *)param_3;
  uVar13 = (undefined2)((ulong)param_3 >> 0x10);
  if ((char)uVar4 == '\x06') {
    cVar3 = dat_GetByte5c(*(undefined4 *)((int)*param_1 + 8));
    if (cVar3 == '\x02') {
      pcVar8 = (char *)((undefined4 *)param_1 + 0x23);
    }
    else {
      pcVar8 = (char *)((undefined4 *)param_1 + 0xa7);
    }
  }
  else if (*(char *)((undefined4 *)param_1 + 0x16d) == '\x04') {
    pcVar8 = (char *)param_2;
    uVar12 = (undefined2)((ulong)param_2 >> 0x10);
    if (*(char *)((int)(undefined4 *)param_1 + 0x5b5) == '\x01') {
      pcVar9 = (char *)((undefined4 *)param_1 + 0xa7);
      pcVar10 = local_88;
      uVar4 = 0xffff;
      do {
        if (uVar4 == 0) break;
        uVar4 = uVar4 - 1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
      } while (*pcVar1 != '\0');
      uVar4 = ~uVar4;
      pcVar9 = pcVar9 + -uVar4;
      for (uVar6 = uVar4 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 2;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
        *pcVar2 = *pcVar1;
      }
      pcVar9 = (char *)0x39ac;
      pcVar10 = local_88;
      uVar4 = 0xffff;
      do {
        if (uVar4 == 0) break;
        uVar4 = uVar4 - 1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
      } while (*pcVar1 != '\0');
      uVar4 = ~uVar4;
      pcVar9 = pcVar9 + -uVar4;
      iVar7 = -1;
      do {
        if (iVar7 == 0) break;
        iVar7 = iVar7 + -1;
        pcVar1 = pcVar10;
        pcVar10 = pcVar10 + 1;
      } while (*pcVar1 != '\0');
      pcVar10 = pcVar10 + -1;
      for (uVar6 = uVar4 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 2;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
        *pcVar2 = *pcVar1;
      }
      pcVar10 = local_88;
      uVar4 = 0xffff;
      do {
        if (uVar4 == 0) break;
        uVar4 = uVar4 - 1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
      } while (*pcVar1 != '\0');
      uVar4 = ~uVar4;
      pcVar8 = pcVar8 + -uVar4;
      iVar7 = -1;
      do {
        if (iVar7 == 0) break;
        iVar7 = iVar7 + -1;
        pcVar1 = pcVar10;
        pcVar10 = pcVar10 + 1;
      } while (*pcVar1 != '\0');
      pcVar10 = pcVar10 + -1;
      for (uVar6 = uVar4 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 2;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
        *pcVar2 = *pcVar1;
      }
      local_4 = _LOPEN(0x1010,0x40,local_88);
      if (local_4 == -1) {
        uVar4 = 0;
        goto LAB_1010_85d8;
      }
      _LCLOSE();
LAB_1010_8370:
      pcVar8 = (char *)((undefined4 *)param_1 + 0xa7);
    }
    else {
      if (*(char *)((int)(undefined4 *)param_1 + 0x5b5) != '\x02') goto LAB_1010_8342;
      uVar4 = path_Resolve((undefined4 *)param_1,param_1._2_2_,param_2);
      uVar4 = uVar4 & 0xff;
      if (uVar4 == 0) {
        pcVar8 = (char *)((undefined4 *)param_1 + 0x86);
      }
      else if (uVar4 == 1) {
        pcVar8 = (char *)((undefined4 *)param_1 + 0x65);
      }
      else {
        if (uVar4 != 2) {
          uVar4 = uVar4 - 3;
          if (uVar4 != 0) goto LAB_1010_85d8;
          pcVar9 = (char *)((undefined4 *)param_1 + 0xa7);
          pcVar10 = local_88;
          uVar4 = 0xffff;
          do {
            if (uVar4 == 0) break;
            uVar4 = uVar4 - 1;
            pcVar1 = pcVar9;
            pcVar9 = pcVar9 + 1;
          } while (*pcVar1 != '\0');
          uVar4 = ~uVar4;
          pcVar9 = pcVar9 + -uVar4;
          for (uVar6 = uVar4 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
            pcVar2 = pcVar10;
            pcVar10 = pcVar10 + 2;
            pcVar1 = pcVar9;
            pcVar9 = pcVar9 + 2;
            *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
          }
          for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
            pcVar2 = pcVar10;
            pcVar10 = pcVar10 + 1;
            pcVar1 = pcVar9;
            pcVar9 = pcVar9 + 1;
            *pcVar2 = *pcVar1;
          }
          pcVar9 = (char *)0x39ac;
          pcVar10 = local_88;
          uVar4 = 0xffff;
          do {
            if (uVar4 == 0) break;
            uVar4 = uVar4 - 1;
            pcVar1 = pcVar9;
            pcVar9 = pcVar9 + 1;
          } while (*pcVar1 != '\0');
          uVar4 = ~uVar4;
          pcVar9 = pcVar9 + -uVar4;
          iVar7 = -1;
          do {
            if (iVar7 == 0) break;
            iVar7 = iVar7 + -1;
            pcVar1 = pcVar10;
            pcVar10 = pcVar10 + 1;
          } while (*pcVar1 != '\0');
          pcVar10 = pcVar10 + -1;
          for (uVar6 = uVar4 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
            pcVar2 = pcVar10;
            pcVar10 = pcVar10 + 2;
            pcVar1 = pcVar9;
            pcVar9 = pcVar9 + 2;
            *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
          }
          for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
            pcVar2 = pcVar10;
            pcVar10 = pcVar10 + 1;
            pcVar1 = pcVar9;
            pcVar9 = pcVar9 + 1;
            *pcVar2 = *pcVar1;
          }
          pcVar10 = local_88;
          uVar4 = 0xffff;
          do {
            if (uVar4 == 0) break;
            uVar4 = uVar4 - 1;
            pcVar1 = pcVar8;
            pcVar8 = pcVar8 + 1;
          } while (*pcVar1 != '\0');
          uVar4 = ~uVar4;
          pcVar8 = pcVar8 + -uVar4;
          iVar7 = -1;
          do {
            if (iVar7 == 0) break;
            iVar7 = iVar7 + -1;
            pcVar1 = pcVar10;
            pcVar10 = pcVar10 + 1;
          } while (*pcVar1 != '\0');
          pcVar10 = pcVar10 + -1;
          for (uVar6 = uVar4 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
            pcVar2 = pcVar10;
            pcVar10 = pcVar10 + 2;
            pcVar1 = pcVar8;
            pcVar8 = pcVar8 + 2;
            *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
          }
          for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
            pcVar2 = pcVar10;
            pcVar10 = pcVar10 + 1;
            pcVar1 = pcVar8;
            pcVar8 = pcVar8 + 1;
            *pcVar2 = *pcVar1;
          }
          local_4 = _LOPEN(0x1010,0x40,local_88);
          if (local_4 == -1) {
            uVar4 = 0;
            goto LAB_1010_85d8;
          }
          _LCLOSE();
          goto LAB_1010_8370;
        }
        pcVar8 = (char *)((undefined4 *)param_1 + 0x44);
      }
    }
  }
  else {
LAB_1010_8342:
    if (*(char *)((undefined4 *)param_1 + 0x16d) != '\x03') {
LAB_1010_85d8:
      return uVar4 & 0xff00;
    }
    uVar4 = path_Resolve((undefined4 *)param_1,param_1._2_2_,param_2);
    if ((uVar4 & 0xff) == 0) {
      pcVar8 = (char *)((undefined4 *)param_1 + 0xe9);
      uVar4 = 0xffff;
      do {
        if (uVar4 == 0) break;
        uVar4 = uVar4 - 1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
      } while (*pcVar1 != '\0');
      uVar4 = ~uVar4;
      pcVar8 = pcVar8 + -uVar4;
      pcVar10 = pcVar11;
      for (uVar6 = uVar4 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 2;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
        *pcVar2 = *pcVar1;
      }
      if (*(char *)((undefined4 *)param_1 + 299) == '\0') {
        return 1;
      }
      iVar7 = param_1._2_2_;
      iVar5 = lib_crt_1000_1220();
      if (iVar7 == 0 && iVar5 == 0) {
        pcVar8 = (char *)0x39ac;
        uVar4 = 0xffff;
        do {
          if (uVar4 == 0) break;
          uVar4 = uVar4 - 1;
          pcVar1 = pcVar8;
          pcVar8 = pcVar8 + 1;
        } while (*pcVar1 != '\0');
        uVar4 = ~uVar4;
        pcVar8 = pcVar8 + -uVar4;
        iVar7 = -1;
        pcVar10 = pcVar11;
        do {
          if (iVar7 == 0) break;
          iVar7 = iVar7 + -1;
          pcVar1 = pcVar10;
          pcVar10 = pcVar10 + 1;
        } while (*pcVar1 != '\0');
        pcVar10 = pcVar10 + -1;
        for (uVar6 = uVar4 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
          pcVar2 = pcVar10;
          pcVar10 = pcVar10 + 2;
          pcVar1 = pcVar8;
          pcVar8 = pcVar8 + 2;
          *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
        }
        for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
          pcVar2 = pcVar10;
          pcVar10 = pcVar10 + 1;
          pcVar1 = pcVar8;
          pcVar8 = pcVar8 + 1;
          *pcVar2 = *pcVar1;
        }
        pcVar8 = (char *)((undefined4 *)param_1 + 299);
LAB_1010_851a:
        uVar4 = 0xffff;
        do {
          if (uVar4 == 0) break;
          uVar4 = uVar4 - 1;
          pcVar1 = pcVar8;
          pcVar8 = pcVar8 + 1;
        } while (*pcVar1 != '\0');
        uVar4 = ~uVar4;
        pcVar8 = pcVar8 + -uVar4;
        iVar7 = -1;
        do {
          if (iVar7 == 0) break;
          iVar7 = iVar7 + -1;
          pcVar1 = pcVar11;
          pcVar11 = pcVar11 + 1;
        } while (*pcVar1 != '\0');
        pcVar11 = pcVar11 + -1;
        goto LAB_1010_8275;
      }
      pcVar8 = (char *)((undefined4 *)param_1 + 299);
    }
    else {
      uVar4 = (uVar4 & 0xff) - 1;
      if (uVar4 != 0) goto LAB_1010_85d8;
      pcVar8 = (char *)((undefined4 *)param_1 + 200);
      uVar4 = 0xffff;
      do {
        if (uVar4 == 0) break;
        uVar4 = uVar4 - 1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
      } while (*pcVar1 != '\0');
      uVar4 = ~uVar4;
      pcVar8 = pcVar8 + -uVar4;
      pcVar10 = pcVar11;
      for (uVar6 = uVar4 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 2;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
        *pcVar2 = *pcVar1;
      }
      if (*(char *)((undefined4 *)param_1 + 0x14c) == '\0') {
        return 1;
      }
      iVar7 = param_1._2_2_;
      iVar5 = lib_crt_1000_1220();
      if (iVar7 == 0 && iVar5 == 0) {
        pcVar8 = (char *)0x39ac;
        uVar4 = 0xffff;
        do {
          if (uVar4 == 0) break;
          uVar4 = uVar4 - 1;
          pcVar1 = pcVar8;
          pcVar8 = pcVar8 + 1;
        } while (*pcVar1 != '\0');
        uVar4 = ~uVar4;
        pcVar8 = pcVar8 + -uVar4;
        iVar7 = -1;
        pcVar10 = pcVar11;
        do {
          if (iVar7 == 0) break;
          iVar7 = iVar7 + -1;
          pcVar1 = pcVar10;
          pcVar10 = pcVar10 + 1;
        } while (*pcVar1 != '\0');
        pcVar10 = pcVar10 + -1;
        for (uVar6 = uVar4 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
          pcVar2 = pcVar10;
          pcVar10 = pcVar10 + 2;
          pcVar1 = pcVar8;
          pcVar8 = pcVar8 + 2;
          *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
        }
        for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
          pcVar2 = pcVar10;
          pcVar10 = pcVar10 + 1;
          pcVar1 = pcVar8;
          pcVar8 = pcVar8 + 1;
          *pcVar2 = *pcVar1;
        }
        pcVar8 = (char *)((undefined4 *)param_1 + 0x14c);
        goto LAB_1010_851a;
      }
      pcVar8 = (char *)((undefined4 *)param_1 + 0x14c);
    }
  }
  uVar4 = 0xffff;
  do {
    if (uVar4 == 0) break;
    uVar4 = uVar4 - 1;
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 1;
  } while (*pcVar1 != '\0');
  uVar4 = ~uVar4;
  pcVar8 = pcVar8 + -uVar4;
LAB_1010_8275:
  for (uVar6 = uVar4 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
    pcVar2 = pcVar11;
    pcVar11 = pcVar11 + 2;
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar11;
    pcVar11 = pcVar11 + 1;
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 1;
    *pcVar2 = *pcVar1;
  }
  return 1;
}



// ==== 1010:85e0  path_Resolve ====

/* [util] strnicmp/strrchr path handling (inferred) */

int __stdcall16far path_Resolve(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  byte bVar1;
  int iVar2;
  char *pcVar3;
  uint uVar4;
  undefined *puVar5;
  ulong uVar6;
  int in_DX;
  char *pcVar7;
  undefined2 unaff_SS;
  undefined *local_48;
  undefined2 local_44;
  undefined2 local_42;
  undefined2 local_40;
  undefined2 local_3e;
  undefined2 local_3c;
  undefined2 local_3a;
  undefined2 local_38;
  undefined2 local_36;
  undefined2 local_34;
  undefined2 local_32;
  undefined2 local_30;
  undefined2 local_2e;
  undefined2 local_2c;
  undefined2 local_2a;
  undefined2 local_28;
  undefined2 local_26;
  undefined2 local_24;
  undefined2 local_22;
  undefined2 local_20;
  undefined2 local_1e;
  undefined4 local_1c;
  undefined1 local_18 [13];
  undefined1 local_b [3];
  int local_8;
  int local_4;
  
  local_48 = &UNK_1010_6d98;
  local_44 = 0x6d9c;
  local_42 = 0x1010;
  local_40 = 0x876a;
  local_3e = 0x1010;
  local_3c = 0x6da4;
  local_3a = 0x1010;
  local_38 = 0x876e;
  local_36 = 0x1010;
  local_34 = 0x8772;
  local_32 = 0x1010;
  local_30 = 0x8776;
  local_2e = 0x1010;
  local_2c = 0x877a;
  local_2a = 0x1010;
  local_28 = 0x877e;
  local_26 = 0x1010;
  local_24 = 0x8782;
  local_22 = 0x1010;
  local_20 = 0x8786;
  local_1e = 0x1010;
  local_1c = 0;
  local_b = (undefined1  [3])((uint3)local_b & 0xffff00);
  local_18[0] = 0;
  local_18[1] = 0;
  local_18[2] = 0;
  local_18[3] = 0;
  local_18[4] = 1;
  local_18[5] = 2;
  local_18[6] = 3;
  local_18[7] = 4;
  local_18[8] = 5;
  local_18[9] = 6;
  local_18[10] = 7;
  local_18[0xb] = 8;
  iVar2 = _fstrrchr(param_3,0x2e);
  local_8 = in_DX;
  if (in_DX == 0 && iVar2 == 0) {
    return (int)CONCAT31((uint3)(byte)((uint)iVar2 >> 8),8);
  }
  if ((((*(byte *)(*(char *)(iVar2 + 1) + 0xa87) & 4) != 0) &&
      ((*(byte *)(*(char *)(iVar2 + 2) + 0xa87) & 4) != 0)) &&
     ((*(byte *)(*(char *)(iVar2 + 3) + 0xa87) & 4) != 0)) {
    return (uint)(byte)(*(char *)(iVar2 + 3) >> 7) << 8;
  }
  pcVar3 = (char *)(iVar2 + 1);
  local_4 = in_DX;
  if (*pcVar3 != '\0') {
    local_b._1_2_ = pcVar3;
    pcVar7 = pcVar3;
    do {
      if ((*(byte *)(*pcVar7 + 0xa87) & 2) != 0) {
        *pcVar7 = *pcVar7 + -0x20;
      }
      pcVar7 = pcVar7 + 1;
    } while (*pcVar7 != '\0');
  }
  uVar6 = 0;
  if (local_48 != (undefined *)0x0) {
    local_b._1_2_ = pcVar3;
    puVar5 = local_48;
    do {
      uVar4 = _fstrnicmp(pcVar3,local_8,(undefined *)puVar5,(int)((ulong)puVar5 >> 0x10),2);
      uVar6 = (ulong)uVar4;
      if (uVar4 == 0) break;
      bVar1 = local_b[0] + 1;
      local_b[0] = bVar1;
      puVar5 = *(undefined **)(local_18 + (uint)bVar1 * 4 + -0x30);
      uVar6 = 0;
    } while (puVar5 != (undefined *)0x0);
  }
  return (int)CONCAT31((int3)(uVar6 >> 8),local_18[(byte)local_b[0]]);
}



// ==== 1010:878a  ref_ctor ====

/* [util] two far pointers zeroed */

undefined4 * __stdcall16far ref_ctor(undefined4 *param_1)

{
  ((undefined4 *)param_1)[1] = 0;
  *param_1 = 0;
  return param_1;
}



// ==== 1010:87a4  ref_Clear ====

/* [util]  */

void __stdcall16far ref_Clear(undefined4 *param_1)

{
  ((undefined4 *)param_1)[1] = 0;
  *param_1 = 0;
  return;
}



// ==== 1010:87ba  ref_SetSecond ====

/* [util]  */

void __stdcall16far ref_SetSecond(undefined4 *param_1,undefined4 param_2)

{
  ((undefined4 *)param_1)[1] = param_2;
  *param_1 = 0;
  return;
}



// ==== 1010:87d6  ref_SetFirst ====

/* [util]  */

void __stdcall16far ref_SetFirst(undefined4 *param_1,undefined4 param_2)

{
  *param_1 = param_2;
  return;
}



// ==== 1010:87e8  ref_SwapSecond ====

/* [util]  */

undefined4 __stdcall16far ref_SwapSecond(long *param_1,long param_2)

{
  long lVar1;
  long *plVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  plVar2 = (long *)param_1;
  lVar1 = plVar2[1];
  plVar2[1] = param_2;
  *param_1 = *param_1 + (param_2 - lVar1);
  return CONCAT22(*(undefined2 *)((int)plVar2 + 2),(int)*param_1);
}



// ==== 1010:8818  timer_Ticks60 ====

/* [timer] timeGetTime*3/50 (60 Hz ticks) */

undefined2 __stdcall16far timer_Ticks60(void)

{
  uint uVar1;
  int in_DX;
  int iStack_8;
  
  uVar1 = TIMEGETTIME();
  _iStack_8 = CONCAT22(in_DX * 3 + (uint)CARRY2(uVar1,uVar1) + (uint)CARRY2(uVar1 * 2,uVar1),
                       uVar1 * 3);
  return (int)(_iStack_8 / 0x32);
}



// ==== 1010:8842  wave_Init ====

/* [audio] waveOutGetDevCaps */

WavePlayer * __stdcall16far wave_Init(WavePlayer *this,void *param_2,undefined4 param_3)

{
  undefined2 *puVar1;
  bool bVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined4 *puVar5;
  int *piVar6;
  long *plVar7;
  undefined2 unaff_SS;
  undefined4 uVar8;
  undefined2 in_stack_0000000a;
  undefined2 uVar9;
  undefined2 uVar10;
  byte local_18;
  int local_a;
  int local_8;
  
  this->vtable = _param_2;
  ((WavePlayer *)this)->f_1082 = 0;
  (&((WavePlayer *)this)->playing)[0] = 0xc;
  (&((WavePlayer *)this)->playing)[1] = 6;
  uVar10 = 0;
  WAVEOUTGETDEVCAPS();
  if ((local_18 & 0xc0) == 0) {
    if ((local_18 & 0x30) == 0) {
      ((WavePlayer *)this)->state = 0;
    }
    else {
      ((WavePlayer *)this)->state = 8;
    }
  }
  else {
    ((WavePlayer *)this)->state = 0x10;
  }
  if (*(int *)((int)(void *)this->vtable + 0x34) != 0) {
    ((WavePlayer *)this)->state = 8;
  }
  puVar4 = (undefined2 *)&((WavePlayer *)this)->field_0xe;
  for (iVar3 = 3; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar1 = 0;
  }
  puVar5 = (undefined4 *)&((WavePlayer *)this)->field_0x56;
  puVar4 = (undefined2 *)&((WavePlayer *)this)->field_0x3e;
  iVar3 = 0xc;
  do {
    *puVar4 = 0;
    *puVar5 = 0;
    puVar5[0xc] = 0;
    puVar5 = puVar5 + 1;
    puVar4 = puVar4 + 1;
    iVar3 = iVar3 + -1;
  } while (iVar3 != 0);
  bVar2 = true;
  local_8 = 0;
  plVar7 = (long *)&((WavePlayer *)this)->field_0x56;
  piVar6 = (int *)&((WavePlayer *)this)->field_0x3e;
  do {
    uVar9 = 0x2002;
    iVar3 = GLOBALALLOC();
    *piVar6 = iVar3;
    if (*piVar6 == 0) {
LAB_1010_8961:
      bVar2 = false;
    }
    else {
      uVar8 = GLOBALLOCK((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,*piVar6,uVar9,
                         uVar10);
      *(int *)plVar7 = (int)uVar8;
      *(undefined2 *)((int)plVar7 + 2) = (int)((ulong)uVar8 >> 0x10);
      if (*plVar7 == 0) goto LAB_1010_8961;
    }
    if (!bVar2) break;
    plVar7 = plVar7 + 1;
    piVar6 = piVar6 + 1;
    local_8 = local_8 + 1;
  } while (local_8 < 0xc);
  if (bVar2) {
    puVar5 = (undefined4 *)&((WavePlayer *)this)->field_0x86;
    iVar3 = 0xc;
    do {
      *puVar5 = puVar5[-0xc];
      puVar5 = puVar5 + 1;
      iVar3 = iVar3 + -1;
    } while (iVar3 != 0);
    wave_Stop(this);
  }
  else {
    plVar7 = (long *)&((WavePlayer *)this)->field_0x56;
    piVar6 = (int *)&((WavePlayer *)this)->field_0x3e;
    local_a = 0xc;
    do {
      if (*piVar6 != 0) {
        if (*plVar7 != 0) {
          GLOBALUNLOCK((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,*piVar6);
        }
        GLOBALFREE();
        *piVar6 = 0;
        *plVar7 = 0;
      }
      plVar7 = plVar7 + 1;
      piVar6 = piVar6 + 1;
      local_a = local_a + -1;
    } while (local_a != 0);
    if (*(int *)&DAT_1030_0274 != 0) {
      MESSAGEBOX((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x10,0,0x9668,0x1010);
    }
  }
  return this;
}



// ==== 1010:8a3e  wave_GetState ====

/* [audio] +0x1098 */

short __stdcall16far wave_GetState(WavePlayer *this)

{
  return ((WavePlayer *)this)->state;
}



// ==== 1010:8a4e  wave_Shutdown ====

/* [audio] wave_Stop + free 12 buffers */

void __stdcall16far wave_Shutdown(WavePlayer *this,undefined2 param_2)

{
  int *piVar1;
  long *plVar2;
  char *pcVar3;
  int local_a;
  
  pcVar3 = (char *)0x1010;
  wave_Stop(this);
  plVar2 = (long *)&((WavePlayer *)this)->field_0x56;
  piVar1 = (int *)&((WavePlayer *)this)->field_0x3e;
  local_a = 0xc;
  do {
    if (*piVar1 != 0) {
      if (*plVar2 != 0) {
        GLOBALUNLOCK(pcVar3,*piVar1);
      }
      pcVar3 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      GLOBALFREE();
      *piVar1 = 0;
      *plVar2 = 0;
    }
    plVar2 = plVar2 + 1;
    piVar1 = piVar1 + 1;
    local_a = local_a + -1;
  } while (local_a != 0);
  return;
}



// ==== 1010:8ac8  wave_Stop ====

/* [audio] waveOutReset/Unprepare/Close */

void __stdcall16far wave_Stop(WavePlayer *this)

{
  int *piVar1;
  int iVar2;
  int *piVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined2 unaff_CS;
  byte local_a;
  int local_4;
  
  iVar4 = 0;
  *(undefined2 *)&((WavePlayer *)this)->field_0x8 = 0;
  piVar3 = (int *)&((WavePlayer *)this)->field_0xef6;
  do {
    if (piVar3[-0x774] != 0) {
      local_a = (byte)iVar4;
      if (iVar4 < 2) {
        iVar2 = *piVar3 - piVar3[3];
        if (0 < iVar2) {
          do {
            unaff_CS = 0x1010;
            audio_ReleaseChannel
                      ((AudioMgr *)*(undefined4 *)((int)(void *)this->vtable + 0xc),0,local_a);
            iVar2 = iVar2 + -1;
          } while (iVar2 != 0);
        }
        *piVar3 = 0;
        piVar3[3] = 0;
      }
      else {
        unaff_CS = 0x1010;
        audio_ReleaseChannel((AudioMgr *)*(undefined4 *)((int)(void *)this->vtable + 0xc),0,local_a)
        ;
      }
    }
    piVar1 = piVar3 + -0x774;
    piVar3 = piVar3 + 1;
    *piVar1 = 0;
    iVar4 = iVar4 + 1;
  } while (iVar4 < 3);
  if (((WavePlayer *)this)->f_1082 != 0) {
    WAVEOUTRESET(unaff_CS,((WavePlayer *)this)->f_1082);
    local_4 = 0;
    if (0 < ((WavePlayer *)this)->playing) {
      puVar5 = &((WavePlayer *)this)->field_0xf02;
      do {
        WAVEOUTUNPREPAREHEADER
                  ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x20,puVar5,this._2_2_);
        puVar5 = puVar5 + 0x20;
        local_4 = local_4 + 1;
      } while (local_4 < ((WavePlayer *)this)->playing);
    }
    WAVEOUTCLOSE();
    ((WavePlayer *)this)->f_1082 = 0;
  }
  return;
}



// ==== 1010:8bce  wave_Pause ====

/* [audio]  */

void __stdcall16far wave_Pause(WavePlayer *this)

{
  int iVar1;
  undefined1 *puVar2;
  WavePlayer *pWVar3;
  int iVar4;
  undefined2 uVar5;
  short sVar6;
  
  uVar5 = (undefined2)((ulong)this >> 0x10);
  pWVar3 = (WavePlayer *)this;
  if ((*(int *)&pWVar3->field_0x8 != 0) || (pWVar3->f_1082 == 0)) {
    return;
  }
  *(undefined2 *)&pWVar3->field_0x8 = 1;
  sVar6 = pWVar3->f_1082;
  WAVEOUTPAUSE();
  if (*(int *)&pWVar3->field_0x4 == 0) {
    iVar1 = pWVar3->playing;
  }
  else {
    iVar1 = *(int *)&pWVar3->field_0x4;
  }
  iVar1 = iVar1 + -1;
  pWVar3->f_000c = iVar1;
  do {
    if (((&pWVar3->field_0xf12)[iVar1 * 0x20] & 0x10) == 0) break;
    if (iVar1 == 0) {
      iVar1 = pWVar3->playing;
    }
    iVar1 = iVar1 + -1;
  } while (pWVar3->f_000c != iVar1);
  WAVEOUTRESET((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,pWVar3->f_1082,sVar6);
  if (0 < pWVar3->playing) {
    puVar2 = &pWVar3->field_0xf02;
    iVar4 = 0;
    do {
      WAVEOUTUNPREPAREHEADER
                ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x20,puVar2,uVar5);
      puVar2 = puVar2 + 0x20;
      iVar4 = iVar4 + 1;
    } while (iVar4 < pWVar3->playing);
  }
  WAVEOUTCLOSE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,pWVar3->f_1082);
  pWVar3->f_1082 = 0;
  if (pWVar3->playing - iVar1 == 1) {
    *(undefined2 *)&pWVar3->field_0xa = 0;
    return;
  }
  *(int *)&pWVar3->field_0xa = iVar1;
  return;
}



// ==== 1010:8cce  wave_PlayBuffer ====

/* [audio] waveOutOpen/Prepare/Write */

void __stdcall16far wave_PlayBuffer(WavePlayer *this)

{
  int iVar1;
  undefined2 uVar2;
  undefined4 *puVar3;
  WavePlayer *pWVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  undefined2 unaff_CS;
  short *psVar7;
  int local_c;
  
  uVar6 = (undefined2)((ulong)this >> 0x10);
  pWVar4 = (WavePlayer *)this;
  if (*(int *)&pWVar4->field_0x8 != 0) {
    if (pWVar4->state == 8) {
      pWVar4->f_1084 = 1;
      pWVar4->f_1086 = 1;
      (&pWVar4->f_1088)[0] = 0x5622;
      (&pWVar4->f_1088)[1] = 0;
      (&pWVar4->f_108c)[0] = 0x5622;
      (&pWVar4->f_108c)[1] = 0;
      pWVar4->f_1090 = 1;
      pWVar4->f_1092 = 8;
    }
    else {
      (&pWVar4->f_1084)[0] = 1;
      (&pWVar4->f_1084)[1] = 2;
      (&pWVar4->f_1088)[0] = 0x5622;
      (&pWVar4->f_1088)[1] = 0;
      (&pWVar4->f_108c)[0] = 0x5888;
      (&pWVar4->f_108c)[1] = 1;
      (&pWVar4->f_1090)[0] = 4;
      (&pWVar4->f_1090)[1] = 0x10;
    }
    psVar7 = &pWVar4->f_1082;
    uVar2 = uVar6;
    iVar1 = WAVEOUTOPEN(unaff_CS,0,0,0,0,&pWVar4->f_1084,uVar6,0xffff,psVar7);
    if ((iVar1 != 0) && (DAT_1030_0274 != 0)) {
      psVar7 = (short *)0x0;
      MESSAGEBOX();
    }
    WAVEOUTRESET((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,pWVar4->f_1082,psVar7,
                 uVar2);
    if (pWVar4->state == 0x10) {
      uVar2 = 0x1cb8;
    }
    else {
      uVar2 = 0x72e;
    }
    local_c = 0;
    if (0 < pWVar4->playing) {
      puVar3 = (undefined4 *)&pWVar4->field_0xf02;
      puVar5 = (undefined4 *)&pWVar4->field_0x86;
      do {
        *puVar3 = *puVar5;
        *(undefined2 *)(puVar3 + 1) = uVar2;
        *(undefined2 *)((int)puVar3 + 6) = 0;
        puVar3[4] = 0;
        *(undefined2 *)((int)puVar3 + 0x16) = 0;
        *(undefined2 *)(puVar3 + 5) = 0;
        WAVEOUTPREPAREHEADER();
        puVar3 = puVar3 + 8;
        puVar5 = puVar5 + 1;
        local_c = local_c + 1;
      } while (local_c < pWVar4->playing);
    }
    WAVEOUTPAUSE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,pWVar4->f_1082);
    iVar1 = *(int *)&pWVar4->field_0xa;
    if (*(int *)&pWVar4->field_0x4 != iVar1) {
      do {
        WAVEOUTWRITE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x20,
                     &pWVar4->field_0xf02 + iVar1 * 0x20,uVar6);
        if (pWVar4->playing - iVar1 == 1) {
          iVar1 = 0;
        }
        else {
          iVar1 = iVar1 + 1;
        }
      } while (*(int *)&pWVar4->field_0x4 != iVar1);
    }
    WAVEOUTRESTART((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,pWVar4->f_1082);
    *(undefined2 *)&pWVar4->field_0x8 = 0;
  }
  return;
}



// ==== 1010:8e80  wave_PlayStream ====

/* [audio] streamed MONO/STER parts (inferred) */

void __stdcall16far
wave_PlayStream(WavePlayer *this,undefined4 param_2,undefined4 param_3,int param_4,byte param_5,
               int param_6)

{
  bool bVar1;
  undefined2 uVar2;
  int iVar3;
  int *piVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  undefined2 uVar7;
  int local_10;
  int local_c;
  
  if (param_6 < 3) {
    if (param_4 < 1) {
      param_4 = 1;
    }
    else if (8 < param_4) {
      param_4 = 8;
    }
    if ((param_5 & 4) == 0) {
      iVar3 = DAT_1030_05be;
    }
    else {
      iVar3 = DAT_1030_05c0;
    }
    iVar3 = param_4 + iVar3;
    if (8 < iVar3) {
      iVar3 = 8;
    }
    param_4 = iVar3 + -1;
    if (param_4 < 1) {
      param_4 = 1;
    }
    if (((param_5 & 8) == 0) ||
       (iVar3 = param_6 * 2, *(int *)(&((WavePlayer *)this)->field_0xe + iVar3) == 0)) {
      iVar3 = param_6 * 2;
      if (*(int *)(&((WavePlayer *)this)->field_0xe + iVar3) != 0) {
        audio_StopChannel((AudioMgr *)this,param_6);
      }
      *(undefined2 *)(&((WavePlayer *)this)->field_0xce + param_6 * 4) = (undefined2)param_2;
      *(undefined2 *)(&((WavePlayer *)this)->field_0xd0 + param_6 * 4) = param_2._2_2_;
      *(undefined2 *)(&((WavePlayer *)this)->field_0xda + param_6 * 4) = (undefined2)param_2;
      *(undefined2 *)(&((WavePlayer *)this)->field_0xdc + param_6 * 4) = param_2._2_2_;
      *(undefined4 *)(&((WavePlayer *)this)->field_0xb6 + param_6 * 4) = param_3;
      *(undefined4 *)(&((WavePlayer *)this)->field_0xc2 + param_6 * 4) = param_3;
      if (((WavePlayer *)this)->state == 8) {
        *(undefined2 *)(&((WavePlayer *)this)->field_0x2c + iVar3) = 8;
      }
      else {
        *(int *)(&((WavePlayer *)this)->field_0x2c + iVar3) = param_4;
      }
      if ((param_5 & 1) == 0) {
        *(undefined2 *)(&((WavePlayer *)this)->field_0x26 + iVar3) = 2;
      }
      else {
        *(undefined2 *)(&((WavePlayer *)this)->field_0x26 + iVar3) = 1;
      }
      if ((param_5 & 4) == 0) {
        *(undefined2 *)(&((WavePlayer *)this)->field_0x32 + iVar3) = 0;
      }
      else {
        *(undefined2 *)(&((WavePlayer *)this)->field_0x32 + iVar3) = 1;
      }
      *(undefined2 *)(&((WavePlayer *)this)->field_0xef6 + iVar3) = 0;
      *(undefined2 *)(&((WavePlayer *)this)->field_0xefc + iVar3) = 0;
    }
    else {
      *(undefined4 *)
       (&((WavePlayer *)this)->field_0xe6 +
       (*(int *)(&((WavePlayer *)this)->field_0xef6 + iVar3) + param_6 * 0x96) * 4) = param_2;
      *(undefined4 *)
       (&((WavePlayer *)this)->field_0x7ee +
       (*(int *)(&((WavePlayer *)this)->field_0xef6 + iVar3) + param_6 * 0x96) * 4) = param_3;
      *(int *)(&((WavePlayer *)this)->field_0xef6 + iVar3) =
           *(int *)(&((WavePlayer *)this)->field_0xef6 + iVar3) + 1;
    }
    local_10 = param_6 * 2;
    piVar4 = (int *)&((WavePlayer *)this)->field_0xe;
    iVar3 = 3;
    bVar1 = false;
    do {
      if (*piVar4 == 1) {
        bVar1 = true;
      }
      piVar4 = piVar4 + 1;
      iVar3 = iVar3 + -1;
    } while (iVar3 != 0);
    if (!bVar1) {
      wave_Stop(this);
      if (((WavePlayer *)this)->state == 8) {
        ((WavePlayer *)this)->f_1084 = 1;
        ((WavePlayer *)this)->f_1086 = 1;
        (&((WavePlayer *)this)->f_1088)[0] = 0x5622;
        (&((WavePlayer *)this)->f_1088)[1] = 0;
        (&((WavePlayer *)this)->f_108c)[0] = 0x5622;
        (&((WavePlayer *)this)->f_108c)[1] = 0;
        ((WavePlayer *)this)->f_1090 = 1;
        ((WavePlayer *)this)->f_1092 = 8;
      }
      else {
        (&((WavePlayer *)this)->f_1084)[0] = 1;
        (&((WavePlayer *)this)->f_1084)[1] = 2;
        (&((WavePlayer *)this)->f_1088)[0] = 0x5622;
        (&((WavePlayer *)this)->f_1088)[1] = 0;
        (&((WavePlayer *)this)->f_108c)[0] = 0x5888;
        (&((WavePlayer *)this)->f_108c)[1] = 1;
        (&((WavePlayer *)this)->f_1090)[0] = 4;
        (&((WavePlayer *)this)->f_1090)[1] = 0x10;
      }
      uVar7 = this._2_2_;
      WAVEOUTOPEN(0x1010,0,0,0,&((WavePlayer *)this)->f_1084,this._2_2_,0xffff,
                  &((WavePlayer *)this)->f_1082);
      if (((WavePlayer *)this)->state == 0x10) {
        uVar2 = 0x1cb8;
      }
      else {
        uVar2 = 0x72e;
      }
      local_c = 0;
      if (0 < ((WavePlayer *)this)->playing) {
        puVar5 = (undefined4 *)&((WavePlayer *)this)->field_0xf02;
        puVar6 = (undefined4 *)&((WavePlayer *)this)->field_0x86;
        do {
          *puVar5 = *puVar6;
          *(undefined2 *)(puVar5 + 1) = uVar2;
          *(undefined2 *)((int)puVar5 + 6) = 0;
          puVar5[4] = 0;
          *(undefined2 *)((int)puVar5 + 0x16) = 0;
          *(undefined2 *)(puVar5 + 5) = 0;
          WAVEOUTPREPAREHEADER();
          puVar5 = puVar5 + 8;
          puVar6 = puVar6 + 1;
          local_c = local_c + 1;
        } while (local_c < ((WavePlayer *)this)->playing);
      }
      WAVEOUTPAUSE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                   ((WavePlayer *)this)->f_1082,uVar7);
      *(undefined2 *)&((WavePlayer *)this)->field_0x4 = 0;
      if (((param_5 & 8) == 0) && (param_6 < 2)) {
        *(short *)&((WavePlayer *)this)->field_0x6 = ((WavePlayer *)this)->f_1096;
      }
      else {
        *(undefined2 *)&((WavePlayer *)this)->field_0x6 = 1;
      }
    }
    *(undefined2 *)(&((WavePlayer *)this)->field_0xe + local_10) = 1;
  }
  return;
}



// ==== 1010:919e  audio_StopChannel ====

/* [audio] Audio (A1) with empty filename */

void __stdcall16far audio_StopChannel(AudioMgr *this,int param_2)

{
  int iVar1;
  int iVar2;
  AudioMgr *pAVar3;
  undefined2 uVar4;
  
  if (param_2 == -1) {
    wave_Stop((WavePlayer *)this);
    return;
  }
  if (param_2 < 3) {
    uVar4 = (undefined2)((ulong)this >> 0x10);
    pAVar3 = (AudioMgr *)this;
    iVar1 = param_2 * 2;
    if (*(int *)(pAVar3->sfxNames + iVar1 + -0x128) != 0) {
      if (param_2 < 2) {
        iVar2 = -(*(int *)(pAVar3[6].sfxNames + iVar1 + -0x6e) -
                 *(int *)(pAVar3[6].sfxNames + iVar1 + -0x74));
        if (0 < iVar2) {
          do {
            audio_ReleaseChannel
                      ((AudioMgr *)*(undefined4 *)((int)*(undefined4 *)this + 0xc),0,(byte)param_2);
            iVar2 = iVar2 + -1;
          } while (iVar2 != 0);
        }
        (pAVar3[6].sfxNames + iVar1 + -0x74)[0] = 0;
        (pAVar3[6].sfxNames + iVar1 + -0x74)[1] = 0;
        (pAVar3[6].sfxNames + iVar1 + -0x6e)[0] = 0;
        (pAVar3[6].sfxNames + iVar1 + -0x6e)[1] = 0;
      }
      (pAVar3->sfxNames + iVar1 + -0x128)[0] = 0;
      (pAVar3->sfxNames + iVar1 + -0x128)[1] = 0;
      audio_ReleaseChannel
                ((AudioMgr *)*(undefined4 *)((int)*(undefined4 *)this + 0xc),0,(byte)param_2);
    }
  }
  return;
}



// ==== 1010:924a  FUN_1010_924a ====

undefined2 __stdcall16far FUN_1010_924a(undefined4 *param_1)

{
  uint *puVar1;
  int *piVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined4 uVar5;
  bool bVar6;
  byte bVar7;
  int *piVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  undefined2 uVar12;
  uint local_24;
  int local_1e;
  int local_1c;
  uint *local_18;
  uint local_e;
  int local_a;
  int local_8;
  undefined2 uStack_6;
  uint local_4;
  
  piVar8 = (int *)((int)(undefined4 *)param_1 + 0xe);
  iVar9 = 3;
  bVar6 = false;
  do {
    if (*piVar8 == 1) {
      bVar6 = true;
    }
    piVar8 = piVar8 + 1;
    iVar9 = iVar9 + -1;
  } while (iVar9 != 0);
  if ((!bVar6) || (*(int *)((undefined4 *)param_1 + 2) != 0)) {
    return 0xffff;
  }
  iVar9 = 0;
  if (*(int *)((undefined4 *)param_1 + 1) == 0) {
    iVar10 = *(int *)((undefined4 *)param_1 + 0x425);
  }
  else {
    iVar10 = *(int *)((undefined4 *)param_1 + 1);
  }
  iVar11 = iVar10 + -1;
  do {
    if ((*(byte *)((int)(undefined4 *)param_1 + iVar11 * 0x20 + 0xf12) & 0x10) == 0) break;
    if (iVar11 == 0) {
      iVar11 = *(int *)((undefined4 *)param_1 + 0x425);
    }
    iVar11 = iVar11 + -1;
    iVar9 = iVar9 + 1;
  } while (iVar10 + -1 != iVar11);
  if (*(int *)((undefined4 *)param_1 + 0x425) == iVar9) {
    return 0xffff;
  }
  if (*(int *)((undefined4 *)param_1 + 0x426) == 0x10) {
    uVar12 = 0x1cb8;
    uVar5 = *(undefined4 *)
             ((int)(undefined4 *)param_1 + *(int *)((undefined4 *)param_1 + 1) * 4 + 0x86);
    FUN_1000_0010((int)uVar5,(int)((ulong)uVar5 >> 0x10),0x1cb8);
  }
  else {
    uVar12 = 0x72e;
    uVar5 = *(undefined4 *)
             ((int)(undefined4 *)param_1 + *(int *)((undefined4 *)param_1 + 1) * 4 + 0x86);
    FUN_1000_0308((int)uVar5,(int)((ulong)uVar5 >> 0x10),0x72e);
  }
  piVar8 = (int *)((undefined4 *)param_1 + 0x3bf);
  local_18 = (uint *)((int)(undefined4 *)param_1 + 0xc2);
  local_1c = (int)(undefined4 *)param_1 + 0xe6;
  bVar7 = 0;
  local_1e = 0;
  do {
    if (piVar8[-0x777] == 1) {
      uVar5 = *(undefined4 *)
               ((int)(undefined4 *)param_1 + *(int *)((undefined4 *)param_1 + 1) * 4 + 0x86);
      local_8 = (int)uVar5;
      uStack_6 = (undefined2)((ulong)uVar5 >> 0x10);
      if (piVar8[-0x76b] == 1) {
        local_e = 0x72e;
      }
      else {
        local_e = 0xe5c;
      }
      if (local_e != 0) {
        do {
          if ((long)(int)local_e < *(long *)(local_18 + 0xc)) {
            local_24 = local_e;
          }
          else {
            local_24 = (uint)*(long *)(local_18 + 0xc);
          }
          uVar3 = -*local_18;
          local_4 = local_24;
          if ((*local_18 != 0) && (uVar3 < local_24)) {
            local_4 = uVar3;
          }
          local_a = piVar8[-0x768] + *(int *)((int)*param_1 + 0x30);
          if (8 < local_a) {
            local_a = 8;
          }
          if (local_a < 1) {
            local_a = 1;
          }
          if (*(int *)((undefined4 *)param_1 + 0x426) == 0x10) {
            if (piVar8[-0x76b] == 1) {
              audio_MixU8(*(undefined4 *)local_18,local_8,uStack_6,local_4,local_a);
            }
            else {
              audio_MixS16(*(undefined4 *)local_18,local_8,uStack_6,local_4,local_a);
            }
          }
          else if (piVar8[-0x76b] == 1) {
            audio_CopyU8(*(undefined4 *)local_18,local_8,uStack_6,local_4,local_a);
          }
          else {
            audio_Convert16to8(*(undefined4 *)local_18,local_8,uStack_6,local_4,local_a);
          }
          puVar1 = local_18 + 0xc;
          uVar3 = *puVar1;
          *puVar1 = *puVar1 - local_4;
          local_18[0xd] = (local_18[0xd] - ((int)local_4 >> 0xf)) - (uint)(uVar3 < local_4);
          puVar1 = local_18;
          uVar3 = *puVar1;
          *puVar1 = *puVar1 + local_4;
          local_18[1] = local_18[1] + (((int)local_4 >> 0xf) + (uint)CARRY2(uVar3,local_4)) * 0x100;
          local_e = local_e - local_4;
          if (*(int *)((undefined4 *)param_1 + 0x426) == 0x10) {
            if (piVar8[-0x76b] == 1) {
              local_4 = local_4 << 2;
            }
            else {
              local_4 = local_4 * 2;
            }
          }
          else if (piVar8[-0x76b] != 1) {
            local_4 = local_4 >> 1;
          }
          local_8 = local_8 + local_4;
          if (*(long *)(local_18 + 0xc) == 0) {
            if (piVar8[-0x765] == 1) {
              *(undefined4 *)local_18 = *(undefined4 *)(local_18 + -6);
              *(undefined4 *)(local_18 + 0xc) = *(undefined4 *)(local_18 + 6);
            }
            else {
              if (piVar8[-3] <= *piVar8) {
                piVar8[-0x777] = 0;
                audio_ReleaseChannel((AudioMgr *)*(undefined4 *)((int)*param_1 + 0xc),0,bVar7);
                break;
              }
              *(undefined4 *)local_18 =
                   *(undefined4 *)((int)(undefined4 *)param_1 + (*piVar8 + local_1e) * 4 + 0x7ee);
              *(undefined4 *)(local_18 + 0xc) = *(undefined4 *)(*piVar8 * 4 + local_1c);
              *piVar8 = *piVar8 + 1;
              audio_ReleaseChannel((AudioMgr *)*(undefined4 *)((int)*param_1 + 0xc),0,bVar7);
            }
          }
        } while (0 < (int)local_e);
      }
    }
    piVar8 = piVar8 + 1;
    local_18 = local_18 + 2;
    local_1c = local_1c + 600;
    bVar7 = bVar7 + 1;
    local_1e = local_1e + 0x96;
    if (0x1c1 < local_1e) {
      iVar9 = *(int *)((undefined4 *)param_1 + 1);
      uVar4 = *(undefined2 *)((undefined4 *)param_1 + iVar9 + 0x22);
      *(undefined2 *)((int)(undefined4 *)param_1 + iVar9 * 0x20 + 0xf02) =
           *(undefined2 *)((int)(undefined4 *)param_1 + iVar9 * 4 + 0x86);
      *(undefined2 *)((undefined4 *)param_1 + iVar9 * 8 + 0x3c1) = uVar4;
      iVar9 = *(int *)((undefined4 *)param_1 + 1);
      *(undefined2 *)((int)(undefined4 *)param_1 + iVar9 * 0x20 + 0xf06) = uVar12;
      *(undefined2 *)((undefined4 *)param_1 + iVar9 * 8 + 0x3c2) = 0;
      uVar12 = *(undefined2 *)((int)(undefined4 *)param_1 + 0x1082);
      WAVEOUTWRITE();
      *(int *)((undefined4 *)param_1 + 1) = *(int *)((undefined4 *)param_1 + 1) + 1;
      if (*(int *)((undefined4 *)param_1 + 1) == *(int *)((undefined4 *)param_1 + 0x425)) {
        *(undefined2 *)((undefined4 *)param_1 + 1) = 0;
      }
      if (*(int *)((int)(undefined4 *)param_1 + 6) != 0) {
        piVar2 = (int *)((int)(undefined4 *)param_1 + 6);
        *piVar2 = *piVar2 + -1;
        if (*piVar2 == 0) {
          WAVEOUTRESTART((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                         *(undefined2 *)((int)(undefined4 *)param_1 + 0x1082),uVar12);
        }
      }
      return 0;
    }
  } while( true );
}



// ==== 1010:96b0  cd_CheckDrive ====

/* [dat] SetErrorMode around drive access */

undefined4 * __stdcall16far cd_CheckDrive(undefined4 *param_1,undefined2 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  undefined2 in_DX;
  
  *param_1 = param_3;
  param_1[1] = 0;
  param_1[2] = 0;
  param_1[4] = 0;
  param_1[5] = 0;
  *(undefined1 *)(param_1 + 6) = 0;
  *(undefined2 *)((int)param_1 + 0x9e) = 0;
  *(undefined2 *)(param_1 + 0x27) = 0;
  *(undefined2 *)(param_1 + 0x28) = 0;
  *(undefined2 *)((int)param_1 + 0xa2) = 0;
  *(undefined2 *)(param_1 + 0x29) = 0;
  uVar1 = operator_new(0x1000);
  *(undefined2 *)(param_1 + 0x2a) = uVar1;
  *(undefined2 *)((int)param_1 + 0xaa) = in_DX;
  param_1[0x2b] = 0;
  param_1[3] = 0xffffffff;
  *(undefined2 *)((int)param_1 + 0xa6) = 0xffff;
  *(undefined2 *)((int)param_1 + 0x15a) = 0;
  *(undefined4 *)((int)param_1 + 0x156) = 0;
  SETERRORMODE(0x1000,1);
  return (undefined4 *)CONCAT22(param_2,param_1);
}



// ==== 1010:9746  dat_FreeBuffers ====

/* [dat] (inferred) */

void __stdcall16far dat_FreeBuffers(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_CS;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(long *)(iVar1 + 0xa8) != 0) {
    unaff_CS = 0x1000;
    operator_delete(*(undefined4 *)(iVar1 + 0xa8));
  }
  *(undefined2 *)(iVar1 + 0xa2) = 0;
  if (*(int *)(iVar1 + 0xa4) != 0) {
    _LCLOSE(unaff_CS,*(undefined2 *)(iVar1 + 0xa4));
    *(undefined2 *)(iVar1 + 0xa4) = 0;
  }
  *(undefined2 *)(iVar1 + 0xa6) = 0xffff;
  *(undefined4 *)(iVar1 + 0xc) = 0xffffffff;
  return;
}



// ==== 1010:97a6  dat_Close ====

/* [dat] _lclose (13 callers) */

void __stdcall16far dat_Close(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  *(undefined2 *)(iVar1 + 0xa2) = 0;
  if (*(int *)(iVar1 + 0xa4) != 0) {
    _LCLOSE();
    *(undefined2 *)(iVar1 + 0xa4) = 0;
  }
  *(undefined2 *)(iVar1 + 0xa6) = 0xffff;
  *(undefined4 *)(iVar1 + 0xc) = 0xffffffff;
  return;
}



// ==== 1010:97ec  dat_FindDisc ====

/* [dat] IZZYCD?.DAT */

undefined2 __stdcall16far dat_FindDisc(undefined4 *param_1)

{
  char *pcVar1;
  undefined2 *puVar2;
  undefined4 uVar3;
  undefined1 *puVar4;
  uint uVar5;
  int iVar6;
  uint uVar7;
  undefined4 *puVar8;
  undefined2 unaff_SI;
  undefined2 unaff_DI;
  char *pcVar9;
  char *pcVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  char *pcVar12;
  undefined2 uVar13;
  undefined4 uVar14;
  char local_16c [132];
  char local_e8 [162];
  undefined1 local_46 [44];
  undefined1 local_1a [14];
  undefined4 local_c;
  undefined2 uStack_8;
  int local_6;
  int local_4;
  
  uVar14 = CONCAT22(unaff_DI,unaff_SI);
  local_c = 0x61642e2a;
  uStack_8 = 0x74;
  local_4 = 0;
  uVar3 = *(undefined4 *)((int)*param_1 + 0xc);
  uVar3 = *(undefined4 *)((int)uVar3 + 0x3ba);
  config_SetPath08cB((int)uVar3,(int)((ulong)uVar3 >> 0x10),local_e8,unaff_SS);
  pcVar9 = (char *)0x39ac;
  pcVar10 = local_e8;
  uVar5 = 0xffff;
  do {
    if (uVar5 == 0) break;
    uVar5 = uVar5 - 1;
    pcVar12 = pcVar9;
    pcVar9 = pcVar9 + 1;
  } while (*pcVar12 != '\0');
  uVar5 = ~uVar5;
  pcVar9 = pcVar9 + -uVar5;
  iVar6 = -1;
  do {
    if (iVar6 == 0) break;
    iVar6 = iVar6 + -1;
    pcVar12 = pcVar10;
    pcVar10 = pcVar10 + 1;
  } while (*pcVar12 != '\0');
  pcVar10 = pcVar10 + -1;
  for (uVar7 = uVar5 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
    pcVar1 = pcVar10;
    pcVar10 = pcVar10 + 2;
    pcVar12 = pcVar9;
    pcVar9 = pcVar9 + 2;
    *(undefined2 *)pcVar1 = *(undefined2 *)pcVar12;
  }
  for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
    pcVar1 = pcVar10;
    pcVar10 = pcVar10 + 1;
    pcVar12 = pcVar9;
    pcVar9 = pcVar9 + 1;
    *pcVar1 = *pcVar12;
  }
  pcVar9 = (char *)0xaaa8;
  pcVar10 = local_e8;
  uVar5 = 0xffff;
  do {
    if (uVar5 == 0) break;
    uVar5 = uVar5 - 1;
    pcVar12 = pcVar9;
    pcVar9 = pcVar9 + 1;
  } while (*pcVar12 != '\0');
  uVar5 = ~uVar5;
  pcVar9 = pcVar9 + -uVar5;
  iVar6 = -1;
  do {
    if (iVar6 == 0) break;
    iVar6 = iVar6 + -1;
    pcVar12 = pcVar10;
    pcVar10 = pcVar10 + 1;
  } while (*pcVar12 != '\0');
  pcVar10 = pcVar10 + -1;
  for (uVar7 = uVar5 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
    pcVar1 = pcVar10;
    pcVar10 = pcVar10 + 2;
    pcVar12 = pcVar9;
    pcVar9 = pcVar9 + 2;
    *(undefined2 *)pcVar1 = *(undefined2 *)pcVar12;
  }
  for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
    pcVar1 = pcVar10;
    pcVar10 = pcVar10 + 1;
    pcVar12 = pcVar9;
    pcVar9 = pcVar9 + 1;
    *pcVar1 = *pcVar12;
  }
  _dos_findfirst(0x1010,local_e8);
  iVar6 = _fstricmp(local_1a);
  if (iVar6 == 0) goto LAB_1010_9a11;
  puVar4 = local_1a;
LAB_1010_98c1:
  iVar6 = _fstricmp(puVar4);
  if (iVar6 == 0) {
    local_6 = 2;
  }
  else {
    local_6 = local_4;
  }
LAB_1010_98d5:
  do {
    uVar11 = (undefined2)((ulong)param_1 >> 0x10);
    puVar8 = (undefined4 *)param_1;
    if (*(int *)((int)puVar8 + 0xa6) == local_6) {
      return 0;
    }
    if (*(int *)((int)puVar8 + 0xa6) == 1) {
      uVar13 = 0x1b6b;
    }
    else {
      uVar13 = 0x1b6c;
    }
    pcVar12 = (char *)app_LoadString((int)*param_1,(int)((ulong)*param_1 >> 0x10),uVar13);
    uVar13 = (undefined2)((ulong)pcVar12 >> 0x10);
    pcVar9 = (char *)pcVar12;
    pcVar10 = local_16c;
    uVar5 = 0xffff;
    do {
      if (uVar5 == 0) break;
      uVar5 = uVar5 - 1;
      pcVar12 = pcVar9;
      pcVar9 = pcVar9 + 1;
    } while (*pcVar12 != '\0');
    uVar5 = ~uVar5;
    pcVar9 = pcVar9 + -uVar5;
    for (uVar7 = uVar5 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 2;
      pcVar12 = pcVar9;
      pcVar9 = pcVar9 + 2;
      *(undefined2 *)pcVar1 = *(undefined2 *)pcVar12;
    }
    for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 1;
      pcVar12 = pcVar9;
      pcVar9 = pcVar9 + 1;
      *pcVar1 = *pcVar12;
    }
    uVar13 = (undefined2)((ulong)*param_1 >> 0x10);
    iVar6 = (int)*param_1;
    uVar3 = *(undefined4 *)(iVar6 + 0x14);
    puVar2 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)(iVar6 + 0x14) + 0xe8);
    iVar6 = (*(code *)*puVar2)(0x1008,(int)uVar3,(int)((ulong)uVar3 >> 0x10),local_16c);
    if (iVar6 != 4) {
      if (iVar6 == 3) {
        *(undefined2 *)((int)puVar8 + 0x15a) = 1;
        take_UnloadTake((TakePlayer *)*(undefined4 *)((int)*param_1 + 0xc),0,uVar14);
        return 4;
      }
      if (iVar6 == 2) {
        *(undefined2 *)((int)puVar8 + 0x15a) = 1;
        take_UnloadTake((TakePlayer *)*(undefined4 *)((int)*param_1 + 0xc),0,uVar14);
        return 2;
      }
      goto LAB_1010_98d5;
    }
    local_c = 0x61642e2a;
    uStack_8 = 0x74;
    local_4 = 0;
    uVar3 = *(undefined4 *)((int)*param_1 + 0xc);
    uVar3 = *(undefined4 *)((int)uVar3 + 0x3ba);
    config_SetPath08cB((int)uVar3,(int)((ulong)uVar3 >> 0x10),local_e8,unaff_SS);
    pcVar9 = (char *)0x39ac;
    pcVar10 = local_e8;
    uVar5 = 0xffff;
    do {
      if (uVar5 == 0) break;
      uVar5 = uVar5 - 1;
      pcVar12 = pcVar9;
      pcVar9 = pcVar9 + 1;
    } while (*pcVar12 != '\0');
    uVar5 = ~uVar5;
    pcVar9 = pcVar9 + -uVar5;
    iVar6 = -1;
    do {
      if (iVar6 == 0) break;
      iVar6 = iVar6 + -1;
      pcVar12 = pcVar10;
      pcVar10 = pcVar10 + 1;
    } while (*pcVar12 != '\0');
    pcVar10 = pcVar10 + -1;
    for (uVar7 = uVar5 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 2;
      pcVar12 = pcVar9;
      pcVar9 = pcVar9 + 2;
      *(undefined2 *)pcVar1 = *(undefined2 *)pcVar12;
    }
    for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 1;
      pcVar12 = pcVar9;
      pcVar9 = pcVar9 + 1;
      *pcVar1 = *pcVar12;
    }
    pcVar9 = (char *)0xaaa8;
    pcVar10 = local_e8;
    uVar5 = 0xffff;
    do {
      if (uVar5 == 0) break;
      uVar5 = uVar5 - 1;
      pcVar12 = pcVar9;
      pcVar9 = pcVar9 + 1;
    } while (*pcVar12 != '\0');
    uVar5 = ~uVar5;
    pcVar9 = pcVar9 + -uVar5;
    iVar6 = -1;
    do {
      if (iVar6 == 0) break;
      iVar6 = iVar6 + -1;
      pcVar12 = pcVar10;
      pcVar10 = pcVar10 + 1;
    } while (*pcVar12 != '\0');
    pcVar10 = pcVar10 + -1;
    for (uVar7 = uVar5 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 2;
      pcVar12 = pcVar9;
      pcVar9 = pcVar9 + 2;
      *(undefined2 *)pcVar1 = *(undefined2 *)pcVar12;
    }
    for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 1;
      pcVar12 = pcVar9;
      pcVar9 = pcVar9 + 1;
      *pcVar1 = *pcVar12;
    }
    _dos_findfirst(0x1010,local_e8);
    iVar6 = _fstricmp(local_46);
    if (iVar6 != 0) break;
LAB_1010_9a11:
    local_6 = 1;
  } while( true );
  puVar4 = local_46;
  goto LAB_1010_98c1;
}



// ==== 1010:9a84  dat_OpenByName ====

/* [dat]  */

int __stdcall16far dat_OpenByName(undefined4 *param_1,char *param_2)

{
  char *pcVar1;
  char *pcVar2;
  undefined4 uVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  int in_DX;
  char *pcVar7;
  char *pcVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined4 local_8e;
  char local_8a [134];
  int local_4;
  
  *(undefined2 *)((int)(undefined4 *)param_1 + 0xa6) = 0xffff;
  iVar4 = _fstrrchr(param_2,0x2e);
  if (in_DX != 0 || iVar4 != 0) {
    if (*(char *)(iVar4 + -1) == '1') {
      *(undefined2 *)((int)(undefined4 *)param_1 + 0xa6) = 1;
    }
    else if (*(char *)(iVar4 + -1) == '2') {
      *(undefined2 *)((int)(undefined4 *)param_1 + 0xa6) = 2;
    }
  }
  if (*(int *)((int)(undefined4 *)param_1 + 0xa6) < 0) {
    return 8;
  }
  if (0 < *(int *)((undefined4 *)param_1 + 0x29)) {
    if (*(int *)((undefined4 *)param_1 + 0x29) != 0) {
      _LCLOSE();
    }
    *(undefined2 *)((undefined4 *)param_1 + 0x29) = 0;
  }
  uVar3 = *(undefined4 *)((int)*param_1 + 0xc);
  config_SetPath08cB(*(undefined4 *)((int)uVar3 + 0x3ba),local_8a,unaff_SS);
  pcVar7 = (char *)0x39ac;
  pcVar8 = local_8a;
  uVar5 = 0xffff;
  do {
    if (uVar5 == 0) break;
    uVar5 = uVar5 - 1;
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 1;
  } while (*pcVar1 != '\0');
  uVar5 = ~uVar5;
  pcVar7 = pcVar7 + -uVar5;
  iVar4 = -1;
  do {
    if (iVar4 == 0) break;
    iVar4 = iVar4 + -1;
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 1;
  } while (*pcVar1 != '\0');
  pcVar8 = pcVar8 + -1;
  for (uVar6 = uVar5 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
    pcVar2 = pcVar8;
    pcVar8 = pcVar8 + 2;
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
    pcVar2 = pcVar8;
    pcVar8 = pcVar8 + 1;
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 1;
    *pcVar2 = *pcVar1;
  }
  pcVar8 = local_8a;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  pcVar7 = (char *)param_2;
  uVar5 = 0xffff;
  do {
    if (uVar5 == 0) break;
    uVar5 = uVar5 - 1;
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 1;
  } while (*pcVar1 != '\0');
  uVar5 = ~uVar5;
  pcVar7 = pcVar7 + -uVar5;
  iVar4 = -1;
  do {
    if (iVar4 == 0) break;
    iVar4 = iVar4 + -1;
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 1;
  } while (*pcVar1 != '\0');
  pcVar8 = pcVar8 + -1;
  for (uVar6 = uVar5 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
    pcVar2 = pcVar8;
    pcVar8 = pcVar8 + 2;
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
    pcVar2 = pcVar8;
    pcVar8 = pcVar8 + 1;
    pcVar1 = pcVar7;
    pcVar7 = pcVar7 + 1;
    *pcVar2 = *pcVar1;
  }
  local_4 = dat_FindDisc(param_1);
  if (local_4 != 0) {
    return local_4;
  }
  local_8e = (int *)CONCAT22(param_1._2_2_,(undefined4 *)param_1 + 0x29);
  dat_Open((undefined4 *)param_1,param_1._2_2_,(undefined4 *)param_1 + 0x29,param_1._2_2_,local_8a,
           unaff_SS);
  if (*local_8e == -1) {
    *(undefined2 *)((int)(undefined4 *)param_1 + 0xa6) = 0xffff;
    return 8;
  }
  return 0;
}



// ==== 1010:9bf6  dat_GetCurrentDisc ====

/* [dat] +0xa6 (inferred) */

undefined2 __stdcall16far dat_GetCurrentDisc(undefined4 param_1)

{
  return *(undefined2 *)((int)param_1 + 0xa6);
}



// ==== 1010:9c06  dat_OpenGroup ====

/* WARNING: Type propagation algorithm not settling */
/* [dat] _hread from IZZYCD1/2.DAT */

uint __stdcall16far dat_OpenGroup(undefined4 *param_1,long param_2,undefined4 param_3)

{
  char *pcVar1;
  char *pcVar2;
  undefined2 *puVar3;
  char cVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  uint uVar7;
  int iVar8;
  uint uVar9;
  int iVar10;
  undefined2 unaff_SI;
  undefined2 unaff_DI;
  char *pcVar11;
  char *pcVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined4 uVar14;
  undefined4 uVar15;
  long lVar16;
  undefined4 uVar17;
  char local_104 [162];
  undefined1 local_62 [44];
  undefined1 local_36 [14];
  char local_28 [14];
  char local_1a [14];
  undefined1 local_c;
  byte local_b;
  undefined1 uStack_a;
  undefined1 uStack_9;
  undefined2 uStack_8;
  undefined4 local_6;
  
  uVar17 = CONCAT22(unaff_DI,unaff_SI);
  uVar15 = *(undefined4 *)((int)*param_1 + 8);
  cVar4 = dat_GetByte5c((int)uVar15,(int)((ulong)uVar15 >> 0x10));
  local_6._0_2_ = CONCAT11(cVar4,(undefined1)local_6);
  if ((cVar4 == '\x02') &&
     ((*(int *)((undefined4 *)param_1 + 0x29) == 0 || (*(int *)((undefined4 *)param_1 + 0x29) == -1)
      ))) {
    if (*(int *)((int)(undefined4 *)param_1 + 0x15a) == 0) {
      return 1;
    }
    local_c = 0x2a;
    local_b = 0x2e;
    uStack_a = 100;
    uStack_9 = 0x61;
    uStack_8 = 0x74;
    local_6 = (ulong)(uint)local_6;
    uVar15 = *(undefined4 *)((int)*param_1 + 0xc);
    uVar15 = *(undefined4 *)((int)uVar15 + 0x3ba);
    config_SetPath08cB((int)uVar15,(int)((ulong)uVar15 >> 0x10),local_104,unaff_SS);
    pcVar11 = (char *)0x39ac;
    pcVar12 = local_104;
    uVar7 = 0xffff;
    do {
      if (uVar7 == 0) break;
      uVar7 = uVar7 - 1;
      pcVar1 = pcVar11;
      pcVar11 = pcVar11 + 1;
    } while (*pcVar1 != '\0');
    uVar7 = ~uVar7;
    pcVar11 = pcVar11 + -uVar7;
    iVar8 = -1;
    do {
      if (iVar8 == 0) break;
      iVar8 = iVar8 + -1;
      pcVar1 = pcVar12;
      pcVar12 = pcVar12 + 1;
    } while (*pcVar1 != '\0');
    pcVar12 = pcVar12 + -1;
    for (uVar9 = uVar7 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 2;
      pcVar1 = pcVar11;
      pcVar11 = pcVar11 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 1;
      pcVar1 = pcVar11;
      pcVar11 = pcVar11 + 1;
      *pcVar2 = *pcVar1;
    }
    pcVar11 = (char *)0xaaa8;
    pcVar12 = local_104;
    uVar7 = 0xffff;
    do {
      if (uVar7 == 0) break;
      uVar7 = uVar7 - 1;
      pcVar1 = pcVar11;
      pcVar11 = pcVar11 + 1;
    } while (*pcVar1 != '\0');
    uVar7 = ~uVar7;
    pcVar11 = pcVar11 + -uVar7;
    iVar8 = -1;
    do {
      if (iVar8 == 0) break;
      iVar8 = iVar8 + -1;
      pcVar1 = pcVar12;
      pcVar12 = pcVar12 + 1;
    } while (*pcVar1 != '\0');
    pcVar12 = pcVar12 + -1;
    for (uVar9 = uVar7 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 2;
      pcVar1 = pcVar11;
      pcVar11 = pcVar11 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 1;
      pcVar1 = pcVar11;
      pcVar11 = pcVar11 + 1;
      *pcVar2 = *pcVar1;
    }
    _dos_findfirst(0x1010,local_104);
    iVar8 = _fstricmp(local_36);
    if (iVar8 == 0) goto LAB_1010_9e37;
    puVar5 = local_36;
LAB_1010_9d20:
    iVar8 = _fstricmp(puVar5);
    if (iVar8 == 0) {
      iVar8 = 2;
    }
    else {
      iVar8 = local_6._2_2_;
    }
    do {
      while( true ) {
        pcVar12 = (char *)0x39f8;
        uVar13 = 0x1008;
        if ((iVar8 == 1) || (iVar8 == 2)) {
          *(undefined2 *)((int)(undefined4 *)param_1 + 0x15a) = 0;
          if (iVar8 != 1) {
            pcVar12 = (char *)0x6e4c;
            uVar13 = 0x1010;
          }
          pcVar11 = local_28;
          uVar7 = 0xffff;
          goto code_r0x10109ed3;
        }
        uVar14 = app_LoadString((int)*param_1,(int)((ulong)*param_1 >> 0x10),0x1b69);
        uVar13 = (undefined2)((ulong)*param_1 >> 0x10);
        iVar10 = (int)*param_1;
        uVar15 = *(undefined4 *)(iVar10 + 0x14);
        puVar3 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)(iVar10 + 0x14) + 0xe8);
        iVar10 = (*(code *)*puVar3)(0x1008,(int)uVar15,(int)((ulong)uVar15 >> 0x10),uVar14);
        if (iVar10 == 4) break;
        if (iVar10 == 3) {
          *(undefined2 *)((int)(undefined4 *)param_1 + 0x15a) = 0;
          take_UnloadTake((TakePlayer *)*(undefined4 *)((int)*param_1 + 0xc),0,uVar17);
          return 4;
        }
        if (iVar10 == 2) {
          *(undefined2 *)((int)(undefined4 *)param_1 + 0x15a) = 1;
          take_UnloadTake((TakePlayer *)*(undefined4 *)((int)*param_1 + 0xc),0,uVar17);
          return 2;
        }
      }
      local_c = 0x2a;
      local_b = 0x2e;
      uStack_a = 100;
      uStack_9 = 0x61;
      uStack_8 = 0x74;
      local_6 = local_6 & 0xffff;
      uVar15 = *(undefined4 *)((int)*param_1 + 0xc);
      uVar15 = *(undefined4 *)((int)uVar15 + 0x3ba);
      config_SetPath08cB((int)uVar15,(int)((ulong)uVar15 >> 0x10),local_104,unaff_SS);
      pcVar11 = (char *)0x39ac;
      pcVar12 = local_104;
      uVar7 = 0xffff;
      do {
        if (uVar7 == 0) break;
        uVar7 = uVar7 - 1;
        pcVar1 = pcVar11;
        pcVar11 = pcVar11 + 1;
      } while (*pcVar1 != '\0');
      uVar7 = ~uVar7;
      pcVar11 = pcVar11 + -uVar7;
      iVar8 = -1;
      do {
        if (iVar8 == 0) break;
        iVar8 = iVar8 + -1;
        pcVar1 = pcVar12;
        pcVar12 = pcVar12 + 1;
      } while (*pcVar1 != '\0');
      pcVar12 = pcVar12 + -1;
      for (uVar9 = uVar7 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
        pcVar2 = pcVar12;
        pcVar12 = pcVar12 + 2;
        pcVar1 = pcVar11;
        pcVar11 = pcVar11 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
        pcVar2 = pcVar12;
        pcVar12 = pcVar12 + 1;
        pcVar1 = pcVar11;
        pcVar11 = pcVar11 + 1;
        *pcVar2 = *pcVar1;
      }
      pcVar11 = (char *)0xaaa8;
      pcVar12 = local_104;
      uVar7 = 0xffff;
      do {
        if (uVar7 == 0) break;
        uVar7 = uVar7 - 1;
        pcVar1 = pcVar11;
        pcVar11 = pcVar11 + 1;
      } while (*pcVar1 != '\0');
      uVar7 = ~uVar7;
      pcVar11 = pcVar11 + -uVar7;
      iVar8 = -1;
      do {
        if (iVar8 == 0) break;
        iVar8 = iVar8 + -1;
        pcVar1 = pcVar12;
        pcVar12 = pcVar12 + 1;
      } while (*pcVar1 != '\0');
      pcVar12 = pcVar12 + -1;
      for (uVar9 = uVar7 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
        pcVar2 = pcVar12;
        pcVar12 = pcVar12 + 2;
        pcVar1 = pcVar11;
        pcVar11 = pcVar11 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
        pcVar2 = pcVar12;
        pcVar12 = pcVar12 + 1;
        pcVar1 = pcVar11;
        pcVar11 = pcVar11 + 1;
        *pcVar2 = *pcVar1;
      }
      _dos_findfirst(0x1010,local_104);
      iVar8 = _fstricmp(local_62);
      if (iVar8 != 0) goto LAB_1010_9e44;
LAB_1010_9e37:
      iVar8 = 1;
    } while( true );
  }
  goto LAB_1010_9f09;
LAB_1010_9e44:
  puVar5 = local_62;
  goto LAB_1010_9d20;
  while( true ) {
    uVar7 = uVar7 - 1;
    pcVar1 = pcVar12;
    pcVar12 = pcVar12 + 1;
    if (*pcVar1 == '\0') break;
code_r0x10109ed3:
    if (uVar7 == 0) break;
  }
  uVar7 = ~uVar7;
  pcVar12 = pcVar12 + -uVar7;
  for (uVar9 = uVar7 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
    pcVar2 = pcVar11;
    pcVar11 = pcVar11 + 2;
    pcVar1 = pcVar12;
    pcVar12 = pcVar12 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
    pcVar2 = pcVar11;
    pcVar11 = pcVar11 + 1;
    pcVar1 = pcVar12;
    pcVar12 = pcVar12 + 1;
    *pcVar2 = *pcVar1;
  }
  iVar8 = dat_OpenByName((undefined4 *)param_1,param_1._2_2_,local_28,unaff_SS);
  if (iVar8 == 2) {
    return 2;
  }
  if (iVar8 == 3) {
    return 3;
  }
LAB_1010_9f09:
  pcVar12 = (char *)0x1010;
  if (param_2 == -1) {
    *(undefined2 *)((int)(undefined4 *)param_1 + 0xa2) = 0;
    if (*(int *)((undefined4 *)param_1 + 0x29) != 0) {
      pcVar12 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      _LCLOSE(0x1010,*(undefined2 *)((undefined4 *)param_1 + 0x29));
      *(undefined2 *)((undefined4 *)param_1 + 0x29) = 0;
    }
    *(undefined2 *)((int)(undefined4 *)param_1 + 0xa6) = 0xffff;
    ((undefined4 *)param_1)[3] = 0xffffffff;
  }
  *(undefined2 *)((undefined4 *)param_1 + 0x28) = 0;
  ((undefined4 *)param_1)[5] = 0;
  ((undefined4 *)param_1)[4] = 0;
  if (param_2 == -1) {
    uVar6 = (undefined2)((ulong)param_3 >> 0x10);
    pcVar11 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    uVar15 = _LOPEN(pcVar12,0x40,(int)param_3);
    uVar13 = (undefined2)((ulong)uVar15 >> 0x10);
    *(int *)((undefined4 *)param_1 + 0x29) = (int)uVar15;
    if ((int)uVar15 < 0) {
      return 1;
    }
  }
  else {
    if (*(int *)((undefined4 *)param_1 + 0x29) == 0) {
      return 1;
    }
    ((undefined4 *)param_1)[3] = 0xffffffff;
    uVar7 = dat_FindDisc((undefined4 *)param_1,param_1._2_2_);
    if (uVar7 != 0) {
      return uVar7;
    }
    uVar6 = 0;
    uVar13 = (undefined2)((ulong)param_2 >> 0x10);
    pcVar11 = (char *)0x1000;
    lVar16 = _lseek(0x1010,*(undefined2 *)((undefined4 *)param_1 + 0x29),param_2,0);
    if (lVar16 != param_2) {
      return 1;
    }
    *(int *)((undefined4 *)param_1 + 3) = (int)lVar16;
    *(undefined2 *)((int)(undefined4 *)param_1 + 0xe) = uVar13;
  }
  if (local_6._1_1_ == '\x02') {
    local_6 = ((undefined4 *)param_1)[0x2a];
    uVar6 = lib_crt_1000_807a(*(undefined2 *)((undefined4 *)param_1 + 0x29),uVar6);
    uStack_a = (undefined1)uVar6;
    uStack_9 = (undefined1)((uint)uVar6 >> 8);
    uStack_8 = uVar13;
    lVar16 = _HREAD(0x1000,0x1000,0,(int)local_6,(int)(local_6 >> 0x10));
    if (lVar16 == 0x1000) {
      local_b = 0;
    }
    else {
      local_b = 2;
    }
    if (local_b != 0) {
      if (*(int *)((int)(undefined4 *)param_1 + 0xa6) == 1) {
        pcVar11 = (char *)0x39f8;
        pcVar12 = local_1a;
        uVar7 = 0xffff;
        do {
          if (uVar7 == 0) break;
          uVar7 = uVar7 - 1;
          pcVar1 = pcVar11;
          pcVar11 = pcVar11 + 1;
        } while (*pcVar1 != '\0');
        uVar7 = ~uVar7;
        pcVar11 = pcVar11 + -uVar7;
        for (uVar9 = uVar7 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
          pcVar2 = pcVar12;
          pcVar12 = pcVar12 + 2;
          pcVar1 = pcVar11;
          pcVar11 = pcVar11 + 2;
          *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
        }
        for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
          pcVar2 = pcVar12;
          pcVar12 = pcVar12 + 1;
          pcVar1 = pcVar11;
          pcVar11 = pcVar11 + 1;
          *pcVar2 = *pcVar1;
        }
      }
      if (*(int *)((int)(undefined4 *)param_1 + 0xa6) == 2) {
        pcVar11 = (char *)0x6e4c;
        pcVar12 = local_1a;
        uVar7 = 0xffff;
        do {
          if (uVar7 == 0) break;
          uVar7 = uVar7 - 1;
          pcVar1 = pcVar11;
          pcVar11 = pcVar11 + 1;
        } while (*pcVar1 != '\0');
        uVar7 = ~uVar7;
        pcVar11 = pcVar11 + -uVar7;
        for (uVar9 = uVar7 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
          pcVar2 = pcVar12;
          pcVar12 = pcVar12 + 2;
          pcVar1 = pcVar11;
          pcVar11 = pcVar11 + 2;
          *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
        }
        for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
          pcVar2 = pcVar12;
          pcVar12 = pcVar12 + 1;
          pcVar1 = pcVar11;
          pcVar11 = pcVar11 + 1;
          *pcVar2 = *pcVar1;
        }
      }
      while ((local_b != 0 &&
             (local_b = dat_OpenByName((undefined4 *)param_1,param_1._2_2_,local_1a,unaff_SS),
             local_b == 0))) {
        _lseek(0x1010,*(undefined2 *)((undefined4 *)param_1 + 0x29),CONCAT11(uStack_9,uStack_a),
               uStack_8,0);
        lVar16 = _HREAD(0x1000,0x1000,0,(int)local_6,(int)(local_6 >> 0x10));
        if (lVar16 == 0x1000) {
          local_b = 0;
        }
        else {
          local_b = 2;
        }
      }
    }
    uVar7 = (uint)local_b;
  }
  else {
    local_6 = ((undefined4 *)param_1)[0x2a];
    lVar16 = _HREAD(pcVar11,0x1000,0,(int)local_6,(int)(local_6 >> 0x10));
    if (lVar16 == 0x1000) {
      uVar7 = 0;
    }
    else {
      uVar7 = 2;
    }
  }
  if (uVar7 == 0) {
    ((undefined4 *)param_1)[0x2b] = ((undefined4 *)param_1)[0x2a];
    return 0;
  }
  return uVar7;
}



// ==== 1010:a15c  dat_ReadFile ====

/* [dat] _hread from IZZYCD1/2.DAT */

char __stdcall16far dat_ReadFile(undefined4 *param_1,byte param_2,char *param_3)

{
  uint *puVar1;
  char *pcVar2;
  char *pcVar3;
  undefined4 uVar4;
  char cVar5;
  int iVar6;
  int iVar7;
  long lVar8;
  uint uVar9;
  uint uVar10;
  ulong in_EDX;
  char *pcVar11;
  char *pcVar12;
  int iVar13;
  undefined2 uVar14;
  undefined2 unaff_SS;
  char local_1e [15];
  char local_f;
  undefined1 uStack_e;
  undefined1 uStack_d;
  int iStack_c;
  undefined2 local_a;
  int iStack_8;
  int iStack_6;
  undefined1 uStack_4;
  char cStack_3;
  
  uVar4 = *(undefined4 *)((int)*param_1 + 8);
  local_f = dat_GetByte5c((int)uVar4,(int)((ulong)uVar4 >> 0x10));
  if ((local_f == '\x02') &&
     ((*(int *)((undefined4 *)param_1 + 0x29) == 0 || (*(int *)((undefined4 *)param_1 + 0x29) == -1)
      ))) {
    return '\x01';
  }
  pcVar12 = (char *)((undefined4 *)param_1 + 6);
  iVar13 = (int)((ulong)param_3 >> 0x10);
  uVar9 = 0xffff;
  pcVar11 = (char *)param_3;
  do {
    if (uVar9 == 0) break;
    uVar9 = uVar9 - 1;
    pcVar2 = pcVar11;
    pcVar11 = pcVar11 + 1;
  } while (*pcVar2 != '\0');
  uVar9 = ~uVar9;
  pcVar11 = pcVar11 + -uVar9;
  for (uVar10 = uVar9 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
    pcVar3 = pcVar12;
    pcVar12 = pcVar12 + 2;
    pcVar2 = pcVar11;
    pcVar11 = pcVar11 + 2;
    *(undefined2 *)pcVar3 = *(undefined2 *)pcVar2;
  }
  for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
    pcVar3 = pcVar12;
    pcVar12 = pcVar12 + 1;
    pcVar2 = pcVar11;
    pcVar11 = pcVar11 + 1;
    *pcVar3 = *pcVar2;
  }
  if ((param_2 & 2) == 0) {
    if ((param_2 & 1) == 0) goto LAB_1010_a2d7;
    if (iVar13 == 0 && (char *)param_3 == (char *)0x0) {
      pcVar11 = (char *)(*(int *)((undefined4 *)param_1 + 0x28) * 0x18 +
                        *(int *)((undefined4 *)param_1 + 0x2b));
      iVar13 = *(int *)((int)(undefined4 *)param_1 + 0xae);
      if (iVar13 == 0 && pcVar11 == (char *)0x0) {
        return '\x01';
      }
      pcVar12 = (char *)((undefined4 *)param_1 + 6);
      uVar9 = 0xffff;
      do {
        if (uVar9 == 0) break;
        uVar9 = uVar9 - 1;
        pcVar2 = pcVar11;
        pcVar11 = pcVar11 + 1;
      } while (*pcVar2 != '\0');
      uVar9 = ~uVar9;
      pcVar11 = pcVar11 + -uVar9;
      for (uVar10 = uVar9 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
        pcVar3 = pcVar12;
        pcVar12 = pcVar12 + 2;
        pcVar2 = pcVar11;
        pcVar11 = pcVar11 + 2;
        *(undefined2 *)pcVar3 = *(undefined2 *)pcVar2;
      }
      for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
        pcVar3 = pcVar12;
        pcVar12 = pcVar12 + 1;
        pcVar2 = pcVar11;
        pcVar11 = pcVar11 + 1;
        *pcVar3 = *pcVar2;
      }
    }
    else {
      iVar13 = 0;
      iVar7 = 0;
      do {
        iVar6 = _fstricmp((undefined4 *)param_1 + 6,param_1._2_2_,
                          (int)((undefined4 *)param_1)[0x2b] + iVar13,
                          (int)((ulong)((undefined4 *)param_1)[0x2b] >> 0x10));
        if (iVar6 == 0) break;
        iVar7 = iVar7 + 1;
        iVar13 = iVar13 + 0x18;
      } while (iVar13 < 0x1248);
      iVar13 = *(int *)((undefined4 *)param_1 + 0x28);
      if (iVar7 == 0xc3) {
        return '\x01';
      }
      *(int *)((undefined4 *)param_1 + 0x28) = iVar7;
      if (iVar7 - (iVar13 + -1) != 1) {
        uVar14 = (undefined2)((ulong)((undefined4 *)param_1)[0x2b] >> 0x10);
        iVar13 = (int)((undefined4 *)param_1)[0x2b];
        lVar8 = *(long *)(iVar13 + *(int *)((undefined4 *)param_1 + 0x28) * 0x18 + 0x14);
        iVar13 = *(int *)(iVar13 + *(int *)((undefined4 *)param_1 + 0x28) * 0x18 + 0x16);
        iStack_6 = (int)lVar8;
        uStack_4 = (undefined1)((ulong)lVar8 >> 0x10);
        cStack_3 = (char)((ulong)lVar8 >> 0x18);
        if (((undefined4 *)param_1)[3] == -1) {
          iVar7 = _lseek(0x1000,*(undefined2 *)((undefined4 *)param_1 + 0x29),iStack_6,iVar13,0);
          if ((iVar7 != iStack_6) || (iVar13 != CONCAT11(cStack_3,uStack_4))) goto LAB_1010_a452;
        }
        else {
          local_a = _lseek(0x1000,*(undefined2 *)((undefined4 *)param_1 + 0x29),
                           ((undefined4 *)param_1)[3] + lVar8,0);
          iStack_8 = iVar13;
          if (((undefined4 *)param_1)[3] + CONCAT13(cStack_3,CONCAT12(uStack_4,iStack_6)) !=
              CONCAT22(iVar13,local_a)) {
LAB_1010_a452:
            if (*(int *)((undefined4 *)param_1 + 0x29) != 0) {
              _LCLOSE(0x1000,*(undefined2 *)((undefined4 *)param_1 + 0x29));
            }
            *(undefined2 *)((undefined4 *)param_1 + 0x29) = 0;
            return '\x01';
          }
        }
      }
    }
    lVar8 = *(long *)((int)((undefined4 *)param_1)[0x2b] +
                      *(int *)((undefined4 *)param_1 + 0x28) * 0x18 + 0x10);
    ((undefined4 *)param_1)[4] = lVar8;
    lVar8 = lVar8 + 0x7ff;
    in_EDX = lVar8 % 0x800;
    ((undefined4 *)param_1)[5] = lVar8 / 0x800 << 0xb;
  }
  else {
    *(undefined2 *)((int)(undefined4 *)param_1 + 0xa2) = 0;
    if (*(int *)((undefined4 *)param_1 + 0x29) != 0) {
      _LCLOSE(0x1010,*(undefined2 *)((undefined4 *)param_1 + 0x29));
      *(undefined2 *)((undefined4 *)param_1 + 0x29) = 0;
    }
    *(undefined2 *)((int)(undefined4 *)param_1 + 0xa6) = 0xffff;
    ((undefined4 *)param_1)[3] = 0xffffffff;
    uVar4 = *(undefined4 *)((int)*param_1 + 0xc);
    uVar4 = *(undefined4 *)((int)uVar4 + 0x3ba);
    cStack_3 = path_Resolve((int)uVar4,(int)((ulong)uVar4 >> 0x10),(undefined4 *)param_1 + 6,
                            param_1._2_2_);
    uVar9 = param_1._2_2_;
    iVar13 = _LOPEN(0x1010,0x40,(undefined4 *)param_1 + 6);
    *(int *)((undefined4 *)param_1 + 0x29) = iVar13;
    if (iVar13 < 0) {
      return '\x01';
    }
    if (cStack_3 == '\x02') {
      _lseek((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
             *(undefined2 *)((undefined4 *)param_1 + 0x29),4,0,0);
      uVar14 = *(undefined2 *)((undefined4 *)param_1 + 0x29);
      _HREAD(0x1000,4,0,&iStack_8,unaff_SS);
      ((undefined4 *)param_1)[4] = CONCAT22(iStack_6,iStack_8);
      ((undefined4 *)param_1)[5] = CONCAT22(iStack_6,iStack_8);
      _lseek((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
             *(undefined2 *)((undefined4 *)param_1 + 0x29),0,0,0,uVar14);
    }
    else {
      in_EDX = (ulong)param_1._2_2_;
      _fstat(*(undefined2 *)((undefined4 *)param_1 + 0x29),(undefined4 *)param_1 + 0x4e,
             param_1._2_2_,uVar9);
      uVar4 = *(undefined4 *)((int)(undefined4 *)param_1 + 0x146);
      ((undefined4 *)param_1)[4] = uVar4;
      ((undefined4 *)param_1)[5] = uVar4;
    }
  }
  *(int *)((undefined4 *)param_1 + 0x28) = *(int *)((undefined4 *)param_1 + 0x28) + 1;
LAB_1010_a2d7:
  ((undefined4 *)param_1)[0x27] = 0;
  uVar4 = *(undefined4 *)((int)*param_1 + 0xc);
  cVar5 = dat_ReadToGlobal((int)uVar4,(int)((ulong)uVar4 >> 0x10),(undefined4 *)param_1 + 1,
                           param_1._2_2_,(int)((undefined4 *)param_1)[5],
                           (int)((ulong)((undefined4 *)param_1)[5] >> 0x10));
  iVar13 = (int)in_EDX;
  if (cVar5 != '\b') {
    return '\x04';
  }
  ((undefined4 *)param_1)[2] = ((undefined4 *)param_1)[1];
  if (((ulong)((undefined4 *)param_1)[4] < 0x800) && ((param_2 & 2) != 0)) {
    uVar4 = ((undefined4 *)param_1)[5];
    uStack_e = (undefined1)uVar4;
    uStack_d = (undefined1)((ulong)uVar4 >> 8);
    iStack_c = (int)((ulong)uVar4 >> 0x10);
  }
  else {
    uStack_e = 0;
    uStack_d = 8;
    iStack_c = 0;
  }
  if (local_f == '\x02') {
    uVar4 = ((undefined4 *)param_1)[2];
    iStack_6 = (int)uVar4;
    uStack_4 = (undefined1)((ulong)uVar4 >> 0x10);
    cStack_3 = (char)((ulong)uVar4 >> 0x18);
    local_a = lib_crt_1000_807a(*(undefined2 *)((undefined4 *)param_1 + 0x29));
    iStack_8 = (int)in_EDX;
    iVar13 = _HREAD(0x1000,CONCAT11(uStack_d,uStack_e),iStack_c,iStack_6,
                    (int)(CONCAT13(cStack_3,CONCAT12(uStack_4,iStack_6)) >> 0x10));
    if ((iVar13 == CONCAT11(uStack_d,uStack_e)) && ((int)in_EDX == iStack_c)) {
      local_f = '\0';
    }
    else {
      local_f = '\x02';
    }
    if (local_f != '\0') {
      if (*(int *)((int)(undefined4 *)param_1 + 0xa6) == 1) {
        pcVar12 = (char *)0x39f8;
        pcVar11 = local_1e;
        uVar9 = 0xffff;
        do {
          if (uVar9 == 0) break;
          uVar9 = uVar9 - 1;
          pcVar2 = pcVar12;
          pcVar12 = pcVar12 + 1;
        } while (*pcVar2 != '\0');
        uVar9 = ~uVar9;
        pcVar12 = pcVar12 + -uVar9;
        for (uVar10 = uVar9 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
          pcVar3 = pcVar11;
          pcVar11 = pcVar11 + 2;
          pcVar2 = pcVar12;
          pcVar12 = pcVar12 + 2;
          *(undefined2 *)pcVar3 = *(undefined2 *)pcVar2;
        }
        for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
          pcVar3 = pcVar11;
          pcVar11 = pcVar11 + 1;
          pcVar2 = pcVar12;
          pcVar12 = pcVar12 + 1;
          *pcVar3 = *pcVar2;
        }
      }
      if (*(int *)((int)(undefined4 *)param_1 + 0xa6) == 2) {
        pcVar12 = (char *)0x6e4c;
        pcVar11 = local_1e;
        uVar9 = 0xffff;
        do {
          if (uVar9 == 0) break;
          uVar9 = uVar9 - 1;
          pcVar2 = pcVar12;
          pcVar12 = pcVar12 + 1;
        } while (*pcVar2 != '\0');
        uVar9 = ~uVar9;
        pcVar12 = pcVar12 + -uVar9;
        for (uVar10 = uVar9 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
          pcVar3 = pcVar11;
          pcVar11 = pcVar11 + 2;
          pcVar2 = pcVar12;
          pcVar12 = pcVar12 + 2;
          *(undefined2 *)pcVar3 = *(undefined2 *)pcVar2;
        }
        for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
          pcVar3 = pcVar11;
          pcVar11 = pcVar11 + 1;
          pcVar2 = pcVar12;
          pcVar12 = pcVar12 + 1;
          *pcVar3 = *pcVar2;
        }
      }
      while ((local_f != '\0' &&
             (local_f = dat_OpenByName((undefined4 *)param_1,param_1._2_2_,local_1e,unaff_SS),
             local_f == '\0'))) {
        _lseek(0x1010,*(undefined2 *)((undefined4 *)param_1 + 0x29),local_a,iStack_8,0);
        iVar13 = _HREAD(0x1000,CONCAT11(uStack_d,uStack_e),iStack_c,iStack_6,
                        (int)(CONCAT13(cStack_3,CONCAT12(uStack_4,iStack_6)) >> 0x10));
        if ((iVar13 == CONCAT11(uStack_d,uStack_e)) && ((int)in_EDX == iStack_c)) {
          local_f = '\0';
        }
        else {
          local_f = '\x02';
        }
      }
    }
    cVar5 = local_f;
  }
  else {
    uVar4 = ((undefined4 *)param_1)[2];
    iStack_6 = (int)uVar4;
    uStack_4 = (undefined1)((ulong)uVar4 >> 0x10);
    cStack_3 = (char)((ulong)uVar4 >> 0x18);
    iVar7 = _HREAD(0x1010,CONCAT11(uStack_d,uStack_e),iStack_c,iStack_6,(int)((ulong)uVar4 >> 0x10))
    ;
    if ((iVar7 == CONCAT11(uStack_d,uStack_e)) && (iVar13 == iStack_c)) {
      cVar5 = '\0';
    }
    else {
      cVar5 = '\x02';
    }
  }
  if (cVar5 == '\0') {
    uVar10 = CONCAT11(uStack_d,uStack_e);
    puVar1 = (uint *)((undefined4 *)param_1 + 0x27);
    uVar9 = *puVar1;
    *puVar1 = *puVar1 + uVar10;
    *(int *)((int)(undefined4 *)param_1 + 0x9e) =
         *(int *)((int)(undefined4 *)param_1 + 0x9e) + iStack_c + (uint)CARRY2(uVar9,uVar10);
    puVar1 = (uint *)((undefined4 *)param_1 + 2);
    uVar9 = *puVar1;
    *puVar1 = *puVar1 + uVar10;
    *(int *)((int)(undefined4 *)param_1 + 10) =
         *(int *)((int)(undefined4 *)param_1 + 10) + (iStack_c + (uint)CARRY2(uVar9,uVar10)) * 0x100
    ;
    *(undefined2 *)((int)(undefined4 *)param_1 + 0xa2) = 1;
    timer_Update((int)*param_1,(int)((ulong)*param_1 >> 0x10),(int)(undefined4 *)param_1 + 0x156,
                 param_1._2_2_);
    return '\0';
  }
  return cVar5;
}



// ==== 1010:a680  dat_FindEntry ====

/* [dat] (inferred) */

ulong __stdcall16far dat_FindEntry(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if ((*(int *)(iVar3 + 0xa4) != 0) && (*(int *)(iVar3 + 0xa4) != -1)) {
    iVar4 = 0;
    iVar5 = 0;
    do {
      iVar2 = _fstricmp(param_2,CONCAT22((int)((ulong)*(undefined4 *)(iVar3 + 0xac) >> 0x10),
                                         (int)*(undefined4 *)(iVar3 + 0xac) + iVar5));
      if (iVar2 == 0) break;
      iVar4 = iVar4 + 1;
      iVar5 = iVar5 + 0x18;
    } while (iVar5 < 0x1248);
    if (iVar4 != 0xc3) {
      uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0xac) >> 0x10);
      iVar3 = (int)*(undefined4 *)(iVar3 + 0xac);
      uVar1 = *(uint *)(iVar4 * 0x18 + iVar3 + 0x10);
      return CONCAT22(*(int *)(iVar4 * 0x18 + iVar3 + 0x12) + (uint)(0xf800 < uVar1),uVar1 + 0x7ff)
             & 0xfffff800;
    }
  }
  return 0xffffffff;
}



// ==== 1010:a6f8  dat_Open ====

/* [dat] _lopen */

char __stdcall16far dat_Open(undefined4 *param_1,int *param_2,char *param_3)

{
  char *pcVar1;
  undefined2 *puVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  char *pcVar6;
  char *pcVar7;
  char *pcVar8;
  undefined2 unaff_CS;
  char *pcVar9;
  undefined2 uVar10;
  undefined2 uStack_112;
  char local_10c [265];
  char local_3;
  
  pcVar7 = (char *)param_3;
  uStack_112 = (undefined2)((ulong)param_3 >> 0x10);
  iVar3 = _LOPEN(unaff_CS,0x40,pcVar7);
  *param_2 = iVar3;
  if (iVar3 == -1) {
    if (*(int *)((int)(undefined4 *)param_1 + 0xa6) == 1) {
      uVar10 = 0x1b6b;
    }
    else {
      uVar10 = 0x1b6c;
    }
    pcVar9 = (char *)app_LoadString((int)*param_1,(int)((ulong)*param_1 >> 0x10),uVar10);
    uVar10 = (undefined2)((ulong)pcVar9 >> 0x10);
    pcVar6 = (char *)pcVar9;
    pcVar8 = local_10c;
    uVar4 = 0xffff;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      pcVar9 = pcVar6;
      pcVar6 = pcVar6 + 1;
    } while (*pcVar9 != '\0');
    uVar4 = ~uVar4;
    pcVar6 = pcVar6 + -uVar4;
    for (uVar5 = uVar4 >> 1; uVar5 != 0; uVar5 = uVar5 - 1) {
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 2;
      pcVar9 = pcVar6;
      pcVar6 = pcVar6 + 2;
      *(undefined2 *)pcVar1 = *(undefined2 *)pcVar9;
    }
    for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 1;
      pcVar9 = pcVar6;
      pcVar6 = pcVar6 + 1;
      *pcVar1 = *pcVar9;
    }
    pcVar8 = local_10c;
    uVar4 = 0xffff;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      pcVar9 = pcVar7;
      pcVar7 = pcVar7 + 1;
    } while (*pcVar9 != '\0');
    uVar4 = ~uVar4;
    pcVar7 = pcVar7 + -uVar4;
    iVar3 = -1;
    do {
      if (iVar3 == 0) break;
      iVar3 = iVar3 + -1;
      pcVar9 = pcVar8;
      pcVar8 = pcVar8 + 1;
    } while (*pcVar9 != '\0');
    pcVar8 = pcVar8 + -1;
    for (uVar5 = uVar4 >> 1; uVar5 != 0; uVar5 = uVar5 - 1) {
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 2;
      pcVar9 = pcVar7;
      pcVar7 = pcVar7 + 2;
      *(undefined2 *)pcVar1 = *(undefined2 *)pcVar9;
    }
    for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 1;
      pcVar9 = pcVar7;
      pcVar7 = pcVar7 + 1;
      *pcVar1 = *pcVar9;
    }
    local_3 = '\x04';
    do {
      if (*param_2 != -1) break;
      iVar3 = _LOPEN();
      *param_2 = iVar3;
      if (iVar3 == -1) {
        uVar10 = (undefined2)((ulong)*param_1 >> 0x10);
        iVar3 = (int)*param_1;
        puVar2 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)(iVar3 + 0x14) + 0xe8);
        local_3 = (*(code *)*puVar2)((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                                     *(undefined4 *)(iVar3 + 0x14),local_10c);
      }
    } while (local_3 == '\x04');
  }
  if ((local_3 == '\x03') || (local_3 == '\x02')) {
    return local_3;
  }
  return '\0';
}



// ==== 1010:a7ee  FUN_1010_a7ee ====

uint __stdcall16far FUN_1010_a7ee(undefined4 *param_1,ulong param_2)

{
  uint *puVar1;
  char *pcVar2;
  char *pcVar3;
  char cVar4;
  undefined2 uVar5;
  long lVar6;
  uint uVar7;
  undefined2 extraout_DX;
  undefined2 uVar8;
  undefined2 unaff_SI;
  uint uVar9;
  char *pcVar10;
  char *pcVar11;
  undefined2 unaff_SS;
  undefined4 uVar12;
  char local_1e [14];
  uint local_10;
  byte local_d;
  undefined1 uStack_c;
  undefined1 uStack_b;
  undefined4 uStack_a;
  long local_6;
  
  cVar4 = take_GetLoaded((TakePlayer *)*(undefined4 *)((int)*param_1 + 0xc));
  if ((((cVar4 != '\0') && (*(int *)((undefined4 *)param_1 + 0x29) != 0)) &&
      (*(int *)((undefined4 *)param_1 + 0x29) != -1)) &&
     (*(int *)((int)(undefined4 *)param_1 + 0xa2) == 1)) {
    uStack_a = *(long *)((int)(undefined4 *)param_1 + 0x156) + 5;
    uVar12 = *(undefined4 *)((int)*param_1 + 8);
    cVar4 = dat_GetByte5d((int)uVar12,(int)((ulong)uVar12 >> 0x10));
    if ((*(ulong *)((int)(undefined4 *)param_1 + 0x156) <= param_2) || (cVar4 != '\x01')) {
      *(undefined2 *)((int)(undefined4 *)param_1 + 0x156) = (undefined2)uStack_a;
      *(undefined2 *)((undefined4 *)param_1 + 0x56) = uStack_a._2_2_;
      local_6 = ((undefined4 *)param_1)[5] - ((undefined4 *)param_1)[0x27];
      lVar6 = local_6;
      if (0x5000 < local_6) {
        lVar6 = 0x5000;
      }
      local_10 = (uint)lVar6;
      if (local_10 == 0) {
        uVar7 = 0;
      }
      else {
        uVar12 = *(undefined4 *)((int)*param_1 + 8);
        cVar4 = dat_GetByte5c((int)uVar12,(int)((ulong)uVar12 >> 0x10));
        uVar7 = local_10;
        if (cVar4 == '\x02') {
          local_6 = ((undefined4 *)param_1)[2];
          uVar8 = extraout_DX;
          uVar5 = lib_crt_1000_807a(*(undefined2 *)((undefined4 *)param_1 + 0x29));
          uVar7 = local_10;
          uStack_c = (undefined1)uVar5;
          uStack_b = (undefined1)((uint)uVar5 >> 8);
          uVar5 = *(undefined2 *)((undefined4 *)param_1 + 0x29);
          uStack_a._0_2_ = uVar8;
          uVar12 = _HREAD();
          if (((uint)uVar12 == uVar7) && ((int)((ulong)uVar12 >> 0x10) == 0)) {
            local_d = 0;
          }
          else {
            local_d = 2;
          }
          if (local_d != 0) {
            if (*(int *)((int)(undefined4 *)param_1 + 0xa6) == 1) {
              pcVar10 = (char *)0x39f8;
              pcVar11 = local_1e;
              uVar7 = 0xffff;
              do {
                if (uVar7 == 0) break;
                uVar7 = uVar7 - 1;
                pcVar2 = pcVar10;
                pcVar10 = pcVar10 + 1;
              } while (*pcVar2 != '\0');
              uVar7 = ~uVar7;
              pcVar10 = pcVar10 + -uVar7;
              for (uVar9 = uVar7 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
                pcVar3 = pcVar11;
                pcVar11 = pcVar11 + 2;
                pcVar2 = pcVar10;
                pcVar10 = pcVar10 + 2;
                *(undefined2 *)pcVar3 = *(undefined2 *)pcVar2;
              }
              for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
                pcVar3 = pcVar11;
                pcVar11 = pcVar11 + 1;
                pcVar2 = pcVar10;
                pcVar10 = pcVar10 + 1;
                *pcVar3 = *pcVar2;
              }
            }
            uVar7 = local_10;
            if (*(int *)((int)(undefined4 *)param_1 + 0xa6) == 2) {
              pcVar10 = (char *)0x6e4c;
              pcVar11 = local_1e;
              uVar7 = 0xffff;
              do {
                if (uVar7 == 0) break;
                uVar7 = uVar7 - 1;
                pcVar2 = pcVar10;
                pcVar10 = pcVar10 + 1;
              } while (*pcVar2 != '\0');
              uVar7 = ~uVar7;
              pcVar10 = pcVar10 + -uVar7;
              for (uVar9 = uVar7 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
                pcVar3 = pcVar11;
                pcVar11 = pcVar11 + 2;
                pcVar2 = pcVar10;
                pcVar10 = pcVar10 + 2;
                *(undefined2 *)pcVar3 = *(undefined2 *)pcVar2;
              }
              for (uVar9 = (uint)((uVar7 & 1) != 0); uVar7 = local_10, uVar9 != 0; uVar9 = uVar9 - 1
                  ) {
                pcVar3 = pcVar11;
                pcVar11 = pcVar11 + 1;
                pcVar2 = pcVar10;
                pcVar10 = pcVar10 + 1;
                *pcVar3 = *pcVar2;
              }
            }
            while ((uVar9 = local_10, local_10 = uVar7, local_d != 0 &&
                   (local_d = dat_OpenByName((undefined4 *)param_1,param_1._2_2_,local_1e,unaff_SS),
                   local_d == 0))) {
              _lseek();
              uVar5 = *(undefined2 *)((undefined4 *)param_1 + 0x29);
              uVar12 = _HREAD();
              if (((uint)uVar12 == uVar9) && ((int)((ulong)uVar12 >> 0x10) == 0)) {
                uStack_a._2_2_ = 0;
              }
              else {
                uStack_a._2_2_ = 2;
              }
              local_d = (byte)uStack_a._2_2_;
              uVar7 = local_10;
              local_10 = uVar9;
            }
          }
          uVar9 = (uint)local_d;
        }
        else {
          local_6 = ((undefined4 *)param_1)[2];
          uVar5 = *(undefined2 *)((undefined4 *)param_1 + 0x29);
          uVar9 = 0;
          uVar12 = _HREAD();
          if (((uint)uVar12 != uVar7) || ((int)((ulong)uVar12 >> 0x10) != 0)) {
            uVar9 = 2;
          }
        }
        if (uVar9 != 0) {
          take_UnloadTake((TakePlayer *)*(undefined4 *)((int)*param_1 + 0xc),0,
                          CONCAT22(unaff_SI,uVar5));
          return uVar9;
        }
        uVar7 = local_10;
      }
      puVar1 = (uint *)((undefined4 *)param_1 + 0x27);
      uVar9 = *puVar1;
      *puVar1 = *puVar1 + uVar7;
      *(int *)((int)(undefined4 *)param_1 + 0x9e) =
           *(int *)((int)(undefined4 *)param_1 + 0x9e) + (uint)CARRY2(uVar9,uVar7);
      puVar1 = (uint *)((undefined4 *)param_1 + 2);
      uVar9 = *puVar1;
      *puVar1 = *puVar1 + uVar7;
      *(int *)((int)(undefined4 *)param_1 + 10) =
           *(int *)((int)(undefined4 *)param_1 + 10) + (uint)CARRY2(uVar9,uVar7) * 0x100;
      if (((undefined4 *)param_1)[5] == ((undefined4 *)param_1)[0x27]) {
        *(undefined2 *)((int)(undefined4 *)param_1 + 0xa2) = 0;
        assetmgr_LoadFile((TakePlayer *)*(undefined4 *)((int)*param_1 + 0xc),
                          ((undefined4 *)param_1)[4],(char *)((undefined4 *)param_1 + 6),
                          param_1._2_2_);
      }
      return 0;
    }
  }
  return 0xffff;
}



// ==== 1010:aab4  callback_Thunk0c ====

/* [util] calls a far function pointer from the stack */

void __stdcall16far callback_Thunk0c(void)

{
  undefined2 uStack000c;
  
  (*uStack000c)();
  return;
}



// ==== 1010:aac6  callback_Thunk0e ====

/* [util]  */

void __stdcall16far callback_Thunk0e(void)

{
  undefined2 uStack000e;
  
  (*uStack000e)();
  return;
}



// ==== 1010:aadc  callback_Thunk0a ====

/* [util]  */

void __stdcall16far callback_Thunk0a(void)

{
  undefined2 uStack000a;
  
  (*uStack000a)();
  return;
}



// ==== 1010:aaee  str_ctor ====

/* [util] string class constructor (inferred) */

String * __stdcall16far str_ctor(String *this)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  undefined2 *puVar4;
  uint uVar5;
  uint uVar6;
  int in_DX;
  undefined2 *puVar7;
  undefined4 local_6;
  
  *(undefined2 *)&this->vtable = 0xb8d2;
  *(undefined2 *)((int)&((String *)this)->vtable + 2) = 0x1010;
  ((String *)this)->data = (void *)0x0;
  ((String *)this)->capacity = 0;
  ((String *)this)->length = 0;
  if (((String *)this)->capacity < 1) {
    puVar4 = (undefined2 *)operator_new();
    local_6 = (undefined2 *)CONCAT22(in_DX,puVar4);
    if (in_DX != 0 || puVar4 != (undefined2 *)0x0) {
      if ((((String *)this)->data == (void *)0x0) || (((String *)this)->length < 1)) {
        *(undefined1 *)local_6 = 0;
      }
      else {
                    /* WARNING: Load size is inaccurate */
        puVar7 = ((String *)this)->data;
        uVar3 = *(undefined2 *)((int)&((String *)this)->data + 2);
        uVar5 = ((String *)this)->length + 1;
        for (uVar6 = uVar5 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
          puVar2 = puVar4;
          puVar4 = puVar4 + 1;
          puVar1 = puVar7;
          puVar7 = puVar7 + 1;
          *puVar2 = *puVar1;
        }
        for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
          puVar2 = puVar4;
          puVar4 = (undefined2 *)((int)puVar4 + 1);
          puVar1 = puVar7;
          puVar7 = (undefined2 *)((int)puVar7 + 1);
          *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
        }
      }
      if (0 < ((String *)this)->capacity) {
        operator_delete(((String *)this)->data);
      }
      ((String *)this)->data = local_6;
      ((String *)this)->capacity = 0x10;
    }
  }
  return this;
}



// ==== 1010:ab9e  vetnode_ctor ====

/* [vet]  */

VetNode * __stdcall16far vetnode_ctor(VetNode *this,char *param_2)

{
  undefined2 *puVar1;
  char *pcVar2;
  undefined2 *puVar3;
  char *pcVar4;
  short sVar5;
  bool bVar6;
  undefined2 *puVar7;
  uint uVar8;
  uint uVar9;
  int in_DX;
  VetNode *pVVar10;
  undefined2 *puVar11;
  char *pcVar12;
  char *pcVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined4 local_8;
  int local_4;
  
  uVar14 = (undefined2)((ulong)this >> 0x10);
  pVVar10 = (VetNode *)this;
  *(undefined2 *)&this->name = 0x2d12;
  *(undefined2 *)((int)&pVVar10->name + 2) = 0x1010;
  *(undefined2 *)&this->name = 0xb8d2;
  *(undefined2 *)((int)&pVVar10->name + 2) = 0x1010;
  pcVar12 = (char *)param_2;
  uVar15 = (undefined2)((ulong)param_2 >> 0x10);
  if (param_2 == (char *)0x0) {
    local_4 = 0;
  }
  else {
    uVar8 = 0xffff;
    pcVar13 = pcVar12;
    do {
      if (uVar8 == 0) break;
      uVar8 = uVar8 - 1;
      pcVar2 = pcVar13;
      pcVar13 = pcVar13 + 1;
    } while (*pcVar2 != '\0');
    local_4 = ~uVar8 - 1;
  }
  (&pVVar10->type)[0] = 0;
  (&pVVar10->type)[1] = 0;
  pVVar10->jitter = 0;
  pVVar10->arrCount = 0;
  if (pVVar10->jitter <= local_4) {
    puVar7 = (undefined2 *)operator_new();
    local_8 = (undefined2 *)CONCAT22(in_DX,puVar7);
    if (in_DX == 0 && puVar7 == (undefined2 *)0x0) {
      bVar6 = false;
      goto LAB_1010_ac7e;
    }
    if ((*(long *)&pVVar10->type == 0) || (pVVar10->arrCount < 1)) {
      *(undefined1 *)local_8 = 0;
    }
    else {
      puVar11 = (undefined2 *)pVVar10->type;
      sVar5 = pVVar10->value;
      uVar8 = pVVar10->arrCount + 1;
      for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
        puVar3 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar3 = *puVar1;
      }
      for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
        puVar3 = puVar7;
        puVar7 = (undefined2 *)((int)puVar7 + 1);
        puVar1 = puVar11;
        puVar11 = (undefined2 *)((int)puVar11 + 1);
        *(undefined1 *)puVar3 = *(undefined1 *)puVar1;
      }
    }
    if (0 < pVVar10->jitter) {
      operator_delete(*(undefined4 *)&pVVar10->type);
    }
    *(undefined2 **)&pVVar10->type = local_8;
    pVVar10->jitter = local_4 + 0x10U & 0xfff0;
  }
  bVar6 = true;
LAB_1010_ac7e:
  if ((bVar6) && (local_4 != 0)) {
    pcVar13 = (char *)pVVar10->type;
    sVar5 = pVVar10->value;
    for (uVar8 = local_4 + 1U >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
      pcVar4 = pcVar13;
      pcVar13 = pcVar13 + 2;
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 2;
      *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
    }
    for (uVar8 = (uint)((local_4 + 1U & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
      pcVar4 = pcVar13;
      pcVar13 = pcVar13 + 1;
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 1;
      *pcVar4 = *pcVar2;
    }
    pVVar10->arrCount = local_4;
  }
  return this;
}



// ==== 1010:acc4  vetnode_ctor_size ====

/* [vet] vtable b8d2 */

VetNode * __stdcall16far vetnode_ctor_size(VetNode *this,uint param_2,char *param_3)

{
  undefined2 *puVar1;
  char *pcVar2;
  undefined2 *puVar3;
  char *pcVar4;
  short sVar5;
  bool bVar6;
  undefined2 *puVar7;
  uint uVar8;
  uint uVar9;
  int in_DX;
  undefined2 *puVar10;
  char *pcVar11;
  char *pcVar12;
  undefined2 uVar13;
  undefined4 local_6;
  
  *(undefined2 *)&this->name = 0x2d12;
  *(undefined2 *)((int)&((VetNode *)this)->name + 2) = 0x1010;
  *(undefined2 *)&this->name = 0xb8d2;
  *(undefined2 *)((int)&((VetNode *)this)->name + 2) = 0x1010;
  (&((VetNode *)this)->type)[0] = 0;
  (&((VetNode *)this)->type)[1] = 0;
  ((VetNode *)this)->jitter = 0;
  ((VetNode *)this)->arrCount = 0;
  if (((VetNode *)this)->jitter <= (int)param_2) {
    puVar7 = (undefined2 *)operator_new();
    local_6 = (undefined2 *)CONCAT22(in_DX,puVar7);
    if (in_DX == 0 && puVar7 == (undefined2 *)0x0) {
      bVar6 = false;
      goto LAB_1010_ad8a;
    }
    if ((*(long *)&((VetNode *)this)->type == 0) || (((VetNode *)this)->arrCount < 1)) {
      *(undefined1 *)local_6 = 0;
    }
    else {
      puVar10 = (undefined2 *)((VetNode *)this)->type;
      sVar5 = ((VetNode *)this)->value;
      uVar8 = ((VetNode *)this)->arrCount + 1;
      for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
        puVar3 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar10;
        puVar10 = puVar10 + 1;
        *puVar3 = *puVar1;
      }
      for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
        puVar3 = puVar7;
        puVar7 = (undefined2 *)((int)puVar7 + 1);
        puVar1 = puVar10;
        puVar10 = (undefined2 *)((int)puVar10 + 1);
        *(undefined1 *)puVar3 = *(undefined1 *)puVar1;
      }
    }
    if (0 < ((VetNode *)this)->jitter) {
      operator_delete(*(undefined4 *)&((VetNode *)this)->type);
    }
    *(undefined2 **)&((VetNode *)this)->type = local_6;
    ((VetNode *)this)->jitter = param_2 + 0x10 & 0xfff0;
  }
  bVar6 = true;
LAB_1010_ad8a:
  if ((bVar6) && (param_3 != (char *)0x0)) {
    uVar13 = (undefined2)((ulong)param_3 >> 0x10);
    pcVar11 = (char *)param_3;
    uVar8 = 0xffff;
    pcVar12 = pcVar11;
    do {
      if (uVar8 == 0) break;
      uVar8 = uVar8 - 1;
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 1;
    } while (*pcVar2 != '\0');
    uVar8 = ~uVar8 - 1;
    if (uVar8 != 0) {
      if ((int)param_2 < (int)uVar8) {
        uVar8 = param_2;
      }
      pcVar12 = (char *)((VetNode *)this)->type;
      sVar5 = ((VetNode *)this)->value;
      for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
        pcVar4 = pcVar12;
        pcVar12 = pcVar12 + 2;
        pcVar2 = pcVar11;
        pcVar11 = pcVar11 + 2;
        *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
      }
      for (uVar9 = (uint)((uVar8 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
        pcVar4 = pcVar12;
        pcVar12 = pcVar12 + 1;
        pcVar2 = pcVar11;
        pcVar11 = pcVar11 + 1;
        *pcVar4 = *pcVar2;
      }
      *(undefined1 *)((int)*(undefined4 *)&((VetNode *)this)->type + uVar8) = 0;
      ((VetNode *)this)->arrCount = uVar8;
    }
  }
  return this;
}



// ==== 1010:adfc  vetnode_copy_ctor ====

/* [vet] vtable b8d2 */

VetNode * __stdcall16far vetnode_copy_ctor(VetNode *this,undefined4 param_2)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  int iVar3;
  short sVar4;
  undefined2 uVar5;
  bool bVar6;
  undefined2 *puVar7;
  uint uVar8;
  uint uVar9;
  int in_DX;
  undefined2 *puVar10;
  undefined4 local_6;
  
  *(undefined2 *)&this->name = 0x2d12;
  *(undefined2 *)((int)&((VetNode *)this)->name + 2) = 0x1010;
  *(undefined2 *)&this->name = 0xb8d2;
  *(undefined2 *)((int)&((VetNode *)this)->name + 2) = 0x1010;
  (&((VetNode *)this)->type)[0] = 0;
  (&((VetNode *)this)->type)[1] = 0;
  ((VetNode *)this)->jitter = 0;
  ((VetNode *)this)->arrCount = 0;
  iVar3 = *(int *)((int)param_2 + 10);
  if (((VetNode *)this)->jitter <= iVar3) {
    puVar7 = (undefined2 *)operator_new();
    local_6 = (undefined2 *)CONCAT22(in_DX,puVar7);
    if (in_DX == 0 && puVar7 == (undefined2 *)0x0) {
      bVar6 = false;
      goto LAB_1010_aecc;
    }
    if ((*(long *)&((VetNode *)this)->type == 0) || (((VetNode *)this)->arrCount < 1)) {
      *(undefined1 *)local_6 = 0;
    }
    else {
      puVar10 = (undefined2 *)((VetNode *)this)->type;
      sVar4 = ((VetNode *)this)->value;
      uVar8 = ((VetNode *)this)->arrCount + 1;
      for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
        puVar2 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar10;
        puVar10 = puVar10 + 1;
        *puVar2 = *puVar1;
      }
      for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
        puVar2 = puVar7;
        puVar7 = (undefined2 *)((int)puVar7 + 1);
        puVar1 = puVar10;
        puVar10 = (undefined2 *)((int)puVar10 + 1);
        *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
      }
    }
    if (0 < ((VetNode *)this)->jitter) {
      operator_delete(*(undefined4 *)&((VetNode *)this)->type);
    }
    *(undefined2 **)&((VetNode *)this)->type = local_6;
    ((VetNode *)this)->jitter = iVar3 + 0x10U & 0xfff0;
  }
  bVar6 = true;
LAB_1010_aecc:
  if ((bVar6) && (*(int *)((int)param_2 + 10) != 0)) {
    puVar10 = (undefined2 *)((VetNode *)this)->type;
    sVar4 = ((VetNode *)this)->value;
    puVar7 = (undefined2 *)*(undefined2 *)((int)param_2 + 4);
    uVar5 = *(undefined2 *)((int)param_2 + 6);
    uVar8 = *(int *)((int)param_2 + 10) + 1;
    for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
      puVar2 = puVar10;
      puVar10 = puVar10 + 1;
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar2 = *puVar1;
    }
    for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
      puVar2 = puVar10;
      puVar10 = (undefined2 *)((int)puVar10 + 1);
      puVar1 = puVar7;
      puVar7 = (undefined2 *)((int)puVar7 + 1);
      *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
    }
    ((VetNode *)this)->arrCount = *(short *)((int)param_2 + 10);
  }
  return this;
}



// ==== 1010:af20  str_CharAt ====

/* [util]  */

int __stdcall16far str_CharAt(String *this,int param_2,int param_3)

{
  uint uVar1;
  byte bVar2;
  
  uVar1 = *(uint *)((int)&((String *)this)->data + 2) | *(uint *)&((String *)this)->data;
  bVar2 = (byte)(uVar1 >> 8);
  if (((uVar1 == 0) || (param_2 < 0)) || (((String *)this)->length <= param_2)) {
    return (uint)bVar2 << 8;
  }
  return CONCAT11(bVar2,*(undefined1 *)(param_2 + (int)(void *)((String *)this)->data));
}



// ==== 1010:af58  str_GetData ====

/* [util] +4 far data pointer */

undefined4 __stdcall16far str_GetData(String *this)

{
  undefined2 uVar1;
  
  uVar1 = (undefined2)((ulong)this >> 0x10);
  return CONCAT22(*(undefined2 *)((int)&((String *)this)->data + 2),
                  *(undefined2 *)&((String *)this)->data);
}



// ==== 1010:af6a  str_Length ====

/* [util] +10 */

short __stdcall16far str_Length(String *this)

{
  return ((String *)this)->length;
}



// ==== 1010:af78  str_IsEmpty ====

/* [util]  */

bool __stdcall16far str_IsEmpty(String *this)

{
  return ((String *)this)->length == 0;
}



// ==== 1010:af8c  str_Clear ====

/* [util]  */

void __stdcall16far str_Clear(String *this)

{
  ((String *)this)->length = 0;
  return;
}



// ==== 1010:af9c  str_Equals ====

/* [util] (inferred) */

bool __stdcall16far str_Equals(String *this,undefined4 param_2)

{
  byte *pbVar1;
  char *pcVar2;
  byte *pbVar3;
  int iVar4;
  uint uVar5;
  char *pcVar6;
  void **ppvVar7;
  int iVar8;
  byte *pbVar9;
  char *pcVar10;
  byte *pbVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  bool bVar14;
  bool bVar15;
  void **local_6;
  undefined2 uStack_4;
  
  uVar12 = (undefined2)((ulong)this >> 0x10);
  ppvVar7 = &((String *)this)->data;
  _local_6 = (void **)CONCAT22(uVar12,ppvVar7);
  iVar8 = (int)param_2;
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  if ((*ppvVar7 == (void *)0x0) || (*(long *)(iVar8 + 4) == 0)) {
    if ((*_local_6 == (void *)0x0) && (*(long *)(iVar8 + 4) == 0)) {
      return true;
    }
    return false;
  }
                    /* WARNING: Load size is inaccurate */
  pbVar9 = *_local_6;
  pcVar10 = (char *)*(undefined2 *)(iVar8 + 4);
  uVar5 = 0xffff;
  iVar4 = 0;
  do {
    if (uVar5 == 0) break;
    uVar5 = uVar5 - 1;
    pcVar2 = pcVar10;
    pcVar10 = pcVar10 + 1;
  } while (*pcVar2 != '\0');
  pcVar6 = (char *)~uVar5;
  bVar14 = pcVar10 < pcVar6;
  pbVar11 = (byte *)(pcVar10 + -(int)pcVar6);
  bVar15 = pbVar11 == (byte *)0x0;
  do {
    if (pcVar6 == (char *)0x0) break;
    pcVar6 = pcVar6 + -1;
    pbVar3 = pbVar11;
    pbVar11 = pbVar11 + 1;
    pbVar1 = pbVar9;
    pbVar9 = pbVar9 + 1;
    bVar14 = *pbVar1 < *pbVar3;
    bVar15 = *pbVar1 == *pbVar3;
  } while (bVar15);
  if (!bVar15) {
    iVar4 = (1 - (uint)bVar14) - (uint)(bVar14 != 0);
  }
  return iVar4 == 0;
}



// ==== 1010:b022  str_EqualsNoCase ====

/* [util] keyword compare in vep_ClassifyStatement (inferred) */

bool __stdcall16far str_EqualsNoCase(String *this,char *param_2)

{
  byte *pbVar1;
  char *pcVar2;
  byte *pbVar3;
  int iVar4;
  uint uVar5;
  char *pcVar6;
  void **ppvVar7;
  byte *pbVar8;
  char *pcVar9;
  byte *pbVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  bool bVar13;
  bool bVar14;
  
  uVar11 = (undefined2)((ulong)this >> 0x10);
  ppvVar7 = &((String *)this)->data;
  if ((*ppvVar7 == (void *)0x0) || (param_2 == (char *)0x0)) {
    if ((*ppvVar7 == (void *)0x0) && (param_2 == (char *)0x0)) {
      return true;
    }
    return false;
  }
                    /* WARNING: Load size is inaccurate */
  pbVar8 = *ppvVar7;
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  pcVar9 = (char *)param_2;
  uVar5 = 0xffff;
  iVar4 = 0;
  do {
    if (uVar5 == 0) break;
    uVar5 = uVar5 - 1;
    pcVar2 = pcVar9;
    pcVar9 = pcVar9 + 1;
  } while (*pcVar2 != '\0');
  pcVar6 = (char *)~uVar5;
  bVar13 = pcVar9 < pcVar6;
  pbVar10 = (byte *)(pcVar9 + -(int)pcVar6);
  bVar14 = pbVar10 == (byte *)0x0;
  do {
    if (pcVar6 == (char *)0x0) break;
    pcVar6 = pcVar6 + -1;
    pbVar3 = pbVar10;
    pbVar10 = pbVar10 + 1;
    pbVar1 = pbVar8;
    pbVar8 = pbVar8 + 1;
    bVar13 = *pbVar1 < *pbVar3;
    bVar14 = *pbVar1 == *pbVar3;
  } while (bVar14);
  if (!bVar14) {
    iVar4 = (1 - (uint)bVar13) - (uint)(bVar13 != 0);
  }
  return iVar4 == 0;
}



// ==== 1010:b090  str_EqualsAlt ====

/* [util] (inferred) */

bool __stdcall16far str_EqualsAlt(String *this,undefined4 param_2)

{
  byte *pbVar1;
  char *pcVar2;
  byte *pbVar3;
  int iVar4;
  uint uVar5;
  char *pcVar6;
  void **ppvVar7;
  int iVar8;
  byte *pbVar9;
  char *pcVar10;
  byte *pbVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  bool bVar14;
  bool bVar15;
  void **local_6;
  undefined2 uStack_4;
  
  uVar12 = (undefined2)((ulong)this >> 0x10);
  ppvVar7 = &((String *)this)->data;
  _local_6 = (void **)CONCAT22(uVar12,ppvVar7);
  iVar8 = (int)param_2;
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  if ((*ppvVar7 == (void *)0x0) || (*(long *)(iVar8 + 4) == 0)) {
    if ((*_local_6 == (void *)0x0) && (*(long *)(iVar8 + 4) == 0)) {
      return false;
    }
    return true;
  }
                    /* WARNING: Load size is inaccurate */
  pbVar9 = *_local_6;
  pcVar10 = (char *)*(undefined2 *)(iVar8 + 4);
  uVar5 = 0xffff;
  iVar4 = 0;
  do {
    if (uVar5 == 0) break;
    uVar5 = uVar5 - 1;
    pcVar2 = pcVar10;
    pcVar10 = pcVar10 + 1;
  } while (*pcVar2 != '\0');
  pcVar6 = (char *)~uVar5;
  bVar14 = pcVar10 < pcVar6;
  pbVar11 = (byte *)(pcVar10 + -(int)pcVar6);
  bVar15 = pbVar11 == (byte *)0x0;
  do {
    if (pcVar6 == (char *)0x0) break;
    pcVar6 = pcVar6 + -1;
    pbVar3 = pbVar11;
    pbVar11 = pbVar11 + 1;
    pbVar1 = pbVar9;
    pbVar9 = pbVar9 + 1;
    bVar14 = *pbVar1 < *pbVar3;
    bVar15 = *pbVar1 == *pbVar3;
  } while (bVar15);
  if (!bVar15) {
    iVar4 = (1 - (uint)bVar14) - (uint)(bVar14 != 0);
  }
  return iVar4 != 0;
}



// ==== 1010:b118  str_Compare ====

/* [util] (inferred) */

int __stdcall16far str_Compare(String *this,int param_2,undefined4 param_3)

{
  byte *pbVar1;
  char *pcVar2;
  byte *pbVar3;
  int iVar4;
  uint uVar5;
  char *pcVar6;
  void **ppvVar7;
  byte *pbVar8;
  char *pcVar9;
  byte *pbVar10;
  bool bVar11;
  bool bVar12;
  undefined2 in_stack_0000000a;
  
  ppvVar7 = &((String *)this)->data;
  if ((*ppvVar7 == (void *)0x0) || (*(long *)(param_2 + 4) == 0)) {
    if (*ppvVar7 == (void *)0x0) {
      if (*(long *)(param_2 + 4) == 0) {
        iVar4 = 0;
      }
      else {
        iVar4 = -1;
      }
    }
    else {
      iVar4 = 1;
    }
  }
  else {
    pcVar9 = (char *)*(undefined2 *)(param_2 + 4);
                    /* WARNING: Load size is inaccurate */
    pbVar8 = *ppvVar7;
    uVar5 = 0xffff;
    iVar4 = 0;
    do {
      if (uVar5 == 0) break;
      uVar5 = uVar5 - 1;
      pcVar2 = pcVar9;
      pcVar9 = pcVar9 + 1;
    } while (*pcVar2 != '\0');
    pcVar6 = (char *)~uVar5;
    bVar11 = pcVar9 < pcVar6;
    pbVar10 = (byte *)(pcVar9 + -(int)pcVar6);
    bVar12 = pbVar10 == (byte *)0x0;
    do {
      if (pcVar6 == (char *)0x0) break;
      pcVar6 = pcVar6 + -1;
      pbVar3 = pbVar10;
      pbVar10 = pbVar10 + 1;
      pbVar1 = pbVar8;
      pbVar8 = pbVar8 + 1;
      bVar11 = *pbVar1 < *pbVar3;
      bVar12 = *pbVar1 == *pbVar3;
    } while (bVar12);
    if (!bVar12) {
      iVar4 = (1 - (uint)bVar11) - (uint)(bVar11 != 0);
    }
  }
  return iVar4;
}



// ==== 1010:b19a  str_Assign ====

/* [util] (inferred) */

String * __stdcall16far str_Assign(String *this,undefined4 param_2)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  bool bVar6;
  undefined2 *puVar7;
  uint uVar8;
  uint uVar9;
  int in_DX;
  String *pSVar10;
  int iVar11;
  undefined2 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined4 local_6;
  
  uVar13 = (undefined2)((ulong)this >> 0x10);
  pSVar10 = (String *)this;
  pSVar10->length = 0;
  uVar14 = (undefined2)((ulong)param_2 >> 0x10);
  iVar11 = (int)param_2;
  iVar3 = *(int *)(iVar11 + 10);
  if (pSVar10->capacity <= iVar3) {
    puVar7 = (undefined2 *)operator_new();
    local_6 = (undefined2 *)CONCAT22(in_DX,puVar7);
    if (in_DX == 0 && puVar7 == (undefined2 *)0x0) {
      bVar6 = false;
      goto LAB_1010_b240;
    }
    if ((pSVar10->data == (void *)0x0) || (pSVar10->length < 1)) {
      *(undefined1 *)local_6 = 0;
    }
    else {
                    /* WARNING: Load size is inaccurate */
      puVar12 = pSVar10->data;
      uVar4 = *(undefined2 *)((int)&pSVar10->data + 2);
      uVar8 = pSVar10->length + 1;
      for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
        puVar2 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar12;
        puVar12 = puVar12 + 1;
        *puVar2 = *puVar1;
      }
      for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
        puVar2 = puVar7;
        puVar7 = (undefined2 *)((int)puVar7 + 1);
        puVar1 = puVar12;
        puVar12 = (undefined2 *)((int)puVar12 + 1);
        *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
      }
    }
    if (0 < pSVar10->capacity) {
      operator_delete(pSVar10->data);
    }
    pSVar10->data = local_6;
    pSVar10->capacity = iVar3 + 0x10U & 0xfff0;
  }
  bVar6 = true;
LAB_1010_b240:
  if ((bVar6) && (*(int *)(iVar11 + 10) != 0)) {
                    /* WARNING: Load size is inaccurate */
    puVar12 = pSVar10->data;
    uVar4 = *(undefined2 *)((int)&pSVar10->data + 2);
    puVar7 = (undefined2 *)*(undefined2 *)(iVar11 + 4);
    uVar5 = *(undefined2 *)(iVar11 + 6);
    uVar8 = *(int *)(iVar11 + 10) + 1;
    for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
      puVar2 = puVar12;
      puVar12 = puVar12 + 1;
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar2 = *puVar1;
    }
    for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
      puVar2 = puVar12;
      puVar12 = (undefined2 *)((int)puVar12 + 1);
      puVar1 = puVar7;
      puVar7 = (undefined2 *)((int)puVar7 + 1);
      *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
    }
    pSVar10->length = *(short *)(iVar11 + 10);
  }
  return this;
}



// ==== 1010:b294  str_AppendCStr ====

/* [util] (inferred) */

String * __stdcall16far str_AppendCStr(String *this,char *param_2)

{
  undefined2 *puVar1;
  char *pcVar2;
  undefined2 *puVar3;
  char *pcVar4;
  undefined2 uVar5;
  bool bVar6;
  undefined2 *puVar7;
  uint uVar8;
  uint uVar9;
  int in_DX;
  String *pSVar10;
  undefined2 *puVar11;
  char *pcVar12;
  char *pcVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined4 local_8;
  int local_4;
  
  pcVar12 = (char *)param_2;
  uVar14 = (undefined2)((ulong)param_2 >> 0x10);
  if (param_2 == (char *)0x0) {
    local_4 = 0;
  }
  else {
    uVar8 = 0xffff;
    pcVar13 = pcVar12;
    do {
      if (uVar8 == 0) break;
      uVar8 = uVar8 - 1;
      pcVar2 = pcVar13;
      pcVar13 = pcVar13 + 1;
    } while (*pcVar2 != '\0');
    local_4 = ~uVar8 - 1;
  }
  uVar15 = (undefined2)((ulong)this >> 0x10);
  pSVar10 = (String *)this;
  pSVar10->length = 0;
  if (pSVar10->capacity <= local_4) {
    puVar7 = (undefined2 *)operator_new();
    local_8 = (undefined2 *)CONCAT22(in_DX,puVar7);
    if (in_DX == 0 && puVar7 == (undefined2 *)0x0) {
      bVar6 = false;
      goto LAB_1010_b352;
    }
    if ((pSVar10->data == (void *)0x0) || (pSVar10->length < 1)) {
      *(undefined1 *)local_8 = 0;
    }
    else {
                    /* WARNING: Load size is inaccurate */
      puVar11 = pSVar10->data;
      uVar5 = *(undefined2 *)((int)&pSVar10->data + 2);
      uVar8 = pSVar10->length + 1;
      for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
        puVar3 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar3 = *puVar1;
      }
      for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
        puVar3 = puVar7;
        puVar7 = (undefined2 *)((int)puVar7 + 1);
        puVar1 = puVar11;
        puVar11 = (undefined2 *)((int)puVar11 + 1);
        *(undefined1 *)puVar3 = *(undefined1 *)puVar1;
      }
    }
    if (0 < pSVar10->capacity) {
      operator_delete(pSVar10->data);
    }
    pSVar10->data = local_8;
    pSVar10->capacity = local_4 + 0x10U & 0xfff0;
  }
  bVar6 = true;
LAB_1010_b352:
  if ((bVar6) && (local_4 != 0)) {
                    /* WARNING: Load size is inaccurate */
    pcVar13 = pSVar10->data;
    uVar5 = *(undefined2 *)((int)&pSVar10->data + 2);
    for (uVar8 = local_4 + 1U >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
      pcVar4 = pcVar13;
      pcVar13 = pcVar13 + 2;
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 2;
      *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
    }
    for (uVar8 = (uint)((local_4 + 1U & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
      pcVar4 = pcVar13;
      pcVar13 = pcVar13 + 1;
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 1;
      *pcVar4 = *pcVar2;
    }
    pSVar10->length = local_4;
  }
  return this;
}



// ==== 1010:b398  str_Concat ====

/* [util] (inferred) */

String * __stdcall16far str_Concat(String *this,undefined4 param_2)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  bool bVar4;
  int iVar5;
  undefined2 *puVar6;
  uint uVar7;
  uint uVar8;
  int in_DX;
  undefined2 *puVar9;
  undefined2 uVar10;
  undefined4 local_8;
  
  iVar5 = ((String *)this)->length + *(int *)((int)param_2 + 10);
  if (((String *)this)->capacity <= iVar5) {
    puVar6 = (undefined2 *)operator_new();
    local_8 = (undefined2 *)CONCAT22(in_DX,puVar6);
    if (in_DX == 0 && puVar6 == (undefined2 *)0x0) {
      bVar4 = false;
      goto LAB_1010_b446;
    }
    if ((((String *)this)->data == (void *)0x0) || (((String *)this)->length < 1)) {
      *(undefined1 *)local_8 = 0;
    }
    else {
                    /* WARNING: Load size is inaccurate */
      puVar9 = ((String *)this)->data;
      uVar3 = *(undefined2 *)((int)&((String *)this)->data + 2);
      uVar7 = ((String *)this)->length + 1;
      for (uVar8 = uVar7 >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
        puVar2 = puVar6;
        puVar6 = puVar6 + 1;
        puVar1 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar2 = *puVar1;
      }
      for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
        puVar2 = puVar6;
        puVar6 = (undefined2 *)((int)puVar6 + 1);
        puVar1 = puVar9;
        puVar9 = (undefined2 *)((int)puVar9 + 1);
        *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
      }
    }
    if (0 < ((String *)this)->capacity) {
      operator_delete(((String *)this)->data);
    }
    ((String *)this)->data = local_8;
    ((String *)this)->capacity = iVar5 + 0x10U & 0xfff0;
  }
  bVar4 = true;
LAB_1010_b446:
  if ((bVar4) && (iVar5 != 0)) {
    puVar9 = (undefined2 *)*(undefined2 *)((int)param_2 + 4);
    uVar3 = *(undefined2 *)((int)param_2 + 6);
    uVar7 = *(int *)((int)param_2 + 10) + 1;
    uVar10 = (undefined2)((ulong)((String *)this)->data >> 0x10);
    puVar6 = (undefined2 *)((int)(void *)((String *)this)->data + ((String *)this)->length);
    for (uVar8 = uVar7 >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
      puVar2 = puVar6;
      puVar6 = puVar6 + 1;
      puVar1 = puVar9;
      puVar9 = puVar9 + 1;
      *puVar2 = *puVar1;
    }
    for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
      puVar2 = puVar6;
      puVar6 = (undefined2 *)((int)puVar6 + 1);
      puVar1 = puVar9;
      puVar9 = (undefined2 *)((int)puVar9 + 1);
      *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
    }
    ((String *)this)->length = iVar5;
  }
  return this;
}



// ==== 1010:b492  str_AssignCStr ====

/* [util]  */

String * __stdcall16far str_AssignCStr(String *this,char *param_2)

{
  undefined2 *puVar1;
  char *pcVar2;
  undefined2 *puVar3;
  char *pcVar4;
  bool bVar5;
  int iVar6;
  undefined2 *puVar7;
  uint uVar8;
  uint uVar9;
  int in_DX;
  String *pSVar10;
  undefined2 *puVar11;
  char *pcVar12;
  char *pcVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined4 local_a;
  int local_4;
  
  pcVar12 = (char *)param_2;
  uVar14 = (undefined2)((ulong)param_2 >> 0x10);
  if (param_2 == (char *)0x0) {
    local_4 = 0;
  }
  else {
    uVar8 = 0xffff;
    pcVar13 = pcVar12;
    do {
      if (uVar8 == 0) break;
      uVar8 = uVar8 - 1;
      pcVar2 = pcVar13;
      pcVar13 = pcVar13 + 1;
    } while (*pcVar2 != '\0');
    local_4 = ~uVar8 - 1;
  }
  uVar15 = (undefined2)((ulong)this >> 0x10);
  pSVar10 = (String *)this;
  iVar6 = pSVar10->length + local_4;
  if (pSVar10->capacity <= iVar6) {
    puVar7 = (undefined2 *)operator_new();
    local_a = (undefined2 *)CONCAT22(in_DX,puVar7);
    if (in_DX == 0 && puVar7 == (undefined2 *)0x0) {
      bVar5 = false;
      goto LAB_1010_b552;
    }
    if ((pSVar10->data == (void *)0x0) || (pSVar10->length < 1)) {
      *(undefined1 *)local_a = 0;
    }
    else {
                    /* WARNING: Load size is inaccurate */
      puVar11 = pSVar10->data;
      uVar16 = *(undefined2 *)((int)&pSVar10->data + 2);
      uVar8 = pSVar10->length + 1;
      for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
        puVar3 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar3 = *puVar1;
      }
      for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
        puVar3 = puVar7;
        puVar7 = (undefined2 *)((int)puVar7 + 1);
        puVar1 = puVar11;
        puVar11 = (undefined2 *)((int)puVar11 + 1);
        *(undefined1 *)puVar3 = *(undefined1 *)puVar1;
      }
    }
    if (0 < pSVar10->capacity) {
      operator_delete(pSVar10->data);
    }
    pSVar10->data = local_a;
    pSVar10->capacity = iVar6 + 0x10U & 0xfff0;
  }
  bVar5 = true;
LAB_1010_b552:
  if ((bVar5) && (iVar6 != 0)) {
    uVar16 = (undefined2)((ulong)pSVar10->data >> 0x10);
    pcVar13 = (char *)((int)(void *)pSVar10->data + pSVar10->length);
    for (uVar8 = local_4 + 1U >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
      pcVar4 = pcVar13;
      pcVar13 = pcVar13 + 2;
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 2;
      *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
    }
    for (uVar8 = (uint)((local_4 + 1U & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
      pcVar4 = pcVar13;
      pcVar13 = pcVar13 + 1;
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 1;
      *pcVar4 = *pcVar2;
    }
    pSVar10->length = iVar6;
  }
  return this;
}



// ==== 1010:b598  FUN_1010_b598 ====

undefined4 __stdcall16far FUN_1010_b598(undefined4 param_1,char param_2)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined2 uVar4;
  bool bVar5;
  int iVar6;
  undefined2 *puVar7;
  uint uVar8;
  uint uVar9;
  int in_DX;
  undefined2 *puVar10;
  undefined4 local_6;
  
  if (param_2 == '\0') {
    return param_1;
  }
  iVar3 = *(int *)((int)param_1 + 10);
  iVar6 = iVar3 + 1;
  if (*(int *)((int)param_1 + 8) <= iVar6) {
    puVar7 = (undefined2 *)operator_new();
    local_6 = (undefined2 *)CONCAT22(in_DX,puVar7);
    if (in_DX == 0 && puVar7 == (undefined2 *)0x0) {
      bVar5 = false;
      goto LAB_1010_b642;
    }
    if ((*(long *)((int)param_1 + 4) == 0) || (*(int *)((int)param_1 + 10) < 1)) {
      *(undefined1 *)local_6 = 0;
    }
    else {
      puVar10 = (undefined2 *)*(undefined2 *)((int)param_1 + 4);
      uVar4 = *(undefined2 *)((int)param_1 + 6);
      uVar8 = *(int *)((int)param_1 + 10) + 1;
      for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
        puVar2 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar10;
        puVar10 = puVar10 + 1;
        *puVar2 = *puVar1;
      }
      for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
        puVar2 = puVar7;
        puVar7 = (undefined2 *)((int)puVar7 + 1);
        puVar1 = puVar10;
        puVar10 = (undefined2 *)((int)puVar10 + 1);
        *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
      }
    }
    if (0 < *(int *)((int)param_1 + 8)) {
      operator_delete(*(undefined4 *)((int)param_1 + 4));
    }
    *(undefined4 *)((int)param_1 + 4) = local_6;
    *(uint *)((int)param_1 + 8) = iVar3 + 0x11U & 0xfff0;
  }
  bVar5 = true;
LAB_1010_b642:
  if (bVar5) {
    *(char *)((int)*(undefined4 *)((int)param_1 + 4) + *(int *)((int)param_1 + 10)) = param_2;
    *(undefined1 *)((int)*(undefined4 *)((int)param_1 + 4) + *(int *)((int)param_1 + 10) + 1) = 0;
    *(int *)((int)param_1 + 10) = iVar6;
  }
  return param_1;
}



// ==== 1010:b684  vetnode_dtor ====

/* [vet] vtable b8d2 */

void __stdcall16far vetnode_dtor(VetNode *this)

{
  VetNode *pVVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)this >> 0x10);
  pVVar1 = (VetNode *)this;
  *(undefined2 *)&this->name = 0xb8d2;
  *(undefined2 *)((int)&pVVar1->name + 2) = 0x1010;
  if (*(long *)&pVVar1->type != 0) {
    operator_delete(*(undefined4 *)&pVVar1->type);
  }
  *(undefined2 *)&this->name = 0x2d12;
  *(undefined2 *)((int)&pVVar1->name + 2) = 0x1010;
  return;
}



// ==== 1010:b6c2  str_AppendChar ====

/* [util] (inferred) */

void __stdcall16far str_AppendChar(String *this,int param_2,undefined4 param_3)

{
  char *pcVar1;
  uint uVar2;
  int iVar3;
  char *pcVar4;
  undefined2 unaff_SS;
  char *pcVar5;
  char local_4 [2];
  
  local_4[0] = '\0';
  local_4[1] = 0;
  if (*(int *)((int)&((String *)this)->data + 2) == 0 && *(int *)&((String *)this)->data == 0) {
    if (param_2 == 0) {
      return;
    }
    pcVar5 = local_4;
    iVar3 = 1;
  }
  else {
    unaff_SS = *(undefined2 *)((int)&((String *)this)->data + 2);
                    /* WARNING: Load size is inaccurate */
    pcVar5 = ((String *)this)->data;
    uVar2 = 0xffff;
    pcVar4 = pcVar5;
    do {
      if (uVar2 == 0) break;
      uVar2 = uVar2 - 1;
      pcVar1 = pcVar4;
      pcVar4 = pcVar4 + 1;
    } while (*pcVar1 != '\0');
    iVar3 = (~uVar2 - 1) + param_2;
  }
  ostream_write(param_3,iVar3,pcVar5,unaff_SS);
  return;
}



// ==== 1010:b71e  str_ReadFromStream ====

/* [util] used by vet_ReadCompiled */

void __stdcall16far str_ReadFromStream(String *this,undefined4 *param_2,undefined2 param_3)

{
  undefined2 *puVar1;
  char *pcVar2;
  undefined2 *puVar3;
  char *pcVar4;
  bool bVar5;
  char cVar6;
  undefined2 *puVar7;
  uint uVar8;
  uint uVar9;
  int extraout_DX;
  int iVar10;
  undefined2 *puVar11;
  char *pcVar12;
  char *pcVar13;
  undefined2 uVar14;
  int unaff_SS;
  undefined1 uStack0000;
  char local_20e [512];
  int local_e;
  uint local_c;
  undefined4 local_a;
  int local_6;
  int local_4;
  
  local_e = 0;
  ((String *)this)->length = 0;
  do {
    iVar10 = 0;
    do {
      cVar6 = istream_get(param_2,param_3);
      local_20e[iVar10] = cVar6;
      if ((*(byte *)((int)param_2 + *(int *)((int)*param_2 + 2) + 8) & 1) != 0) {
        local_20e[iVar10] = '\0';
      }
      if (local_20e[iVar10] == '\0') {
        local_e = 1;
        break;
      }
      iVar10 = iVar10 + 1;
    } while (iVar10 < 0x200);
    if (iVar10 != 0) {
      if (unaff_SS == 0 && &uStack0000 == (undefined1 *)0x20e) {
        local_6 = 0;
      }
      else {
        pcVar13 = local_20e;
        uVar8 = 0xffff;
        do {
          if (uVar8 == 0) break;
          uVar8 = uVar8 - 1;
          pcVar2 = pcVar13;
          pcVar13 = pcVar13 + 1;
        } while (*pcVar2 != '\0');
        local_6 = ~uVar8 - 1;
      }
      local_4 = ((String *)this)->length + local_6;
      if (local_4 < ((String *)this)->capacity) {
LAB_1010_b83b:
        bVar5 = true;
      }
      else {
        local_c = local_4 + 0x10U & 0xfff0;
        iVar10 = extraout_DX;
        puVar7 = (undefined2 *)operator_new();
        local_a = (undefined2 *)CONCAT22(iVar10,puVar7);
        if (iVar10 != 0 || puVar7 != (undefined2 *)0x0) {
          if ((((String *)this)->data == (void *)0x0) || (((String *)this)->length < 1)) {
            *(undefined1 *)local_a = 0;
          }
          else {
                    /* WARNING: Load size is inaccurate */
            puVar11 = ((String *)this)->data;
            uVar14 = *(undefined2 *)((int)&((String *)this)->data + 2);
            uVar8 = ((String *)this)->length + 1;
            for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
              puVar3 = puVar7;
              puVar7 = puVar7 + 1;
              puVar1 = puVar11;
              puVar11 = puVar11 + 1;
              *puVar3 = *puVar1;
            }
            for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
              puVar3 = puVar7;
              puVar7 = (undefined2 *)((int)puVar7 + 1);
              puVar1 = puVar11;
              puVar11 = (undefined2 *)((int)puVar11 + 1);
              *(undefined1 *)puVar3 = *(undefined1 *)puVar1;
            }
          }
          if (0 < ((String *)this)->capacity) {
            operator_delete();
          }
          ((String *)this)->data = local_a;
          ((String *)this)->capacity = local_c;
          goto LAB_1010_b83b;
        }
        bVar5 = false;
      }
      if ((bVar5) && (local_4 != 0)) {
        uVar14 = (undefined2)((ulong)((String *)this)->data >> 0x10);
        pcVar13 = (char *)((int)(void *)((String *)this)->data + ((String *)this)->length);
        pcVar12 = local_20e;
        for (uVar8 = local_6 + 1U >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
          pcVar4 = pcVar13;
          pcVar13 = pcVar13 + 2;
          pcVar2 = pcVar12;
          pcVar12 = pcVar12 + 2;
          *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
        }
        for (uVar8 = (uint)((local_6 + 1U & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
          pcVar4 = pcVar13;
          pcVar13 = pcVar13 + 1;
          pcVar2 = pcVar12;
          pcVar12 = pcVar12 + 1;
          *pcVar4 = *pcVar2;
        }
        ((String *)this)->length = local_4;
      }
    }
    if (local_e != 0) {
      return;
    }
  } while( true );
}



// ==== 1010:b87e  FUN_1010_b87e ====

undefined2 * __stdcall16far FUN_1010_b87e(undefined2 *param_1,byte param_2)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xb8d2;
  puVar1[1] = 0x1010;
  if (*(long *)(puVar1 + 2) != 0) {
    operator_delete(*(undefined4 *)(puVar1 + 2));
  }
  *param_1 = 0x2d12;
  puVar1[1] = 0x1010;
  if ((param_2 & 1) != 0) {
    operator_delete(puVar1,uVar2);
  }
  return param_1;
}



// ==== 1010:b8ee  vepfn_JumpTake ====

/* [vepfn] sets pending flag 0x10000 then take_JumpToTake */

void __stdcall16far vepfn_JumpTake(int param_1,undefined2 param_2,char *param_3)

{
  undefined4 uVar1;
  
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  vet_SetBusyFlags((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),0,1);
  take_JumpToTake((TakePlayer *)*(undefined4 *)(param_1 + 4),param_3);
  return;
}



// ==== 1010:b928  FUN_1010_b928 ====

void __stdcall16far FUN_1010_b928(int param_1,undefined2 param_2,undefined4 param_3,int param_4)

{
  undefined4 uVar1;
  
  if (param_4 != 0) {
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    wave_Stop((WavePlayer *)*(undefined4 *)((int)uVar1 + 0x1c));
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    vet_SetBusyFlags((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),0,0xd);
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    take_Wait((Stage *)*(undefined4 *)((int)uVar1 + 4),0);
  }
  FUN_1010_1eac(*(undefined4 *)(param_1 + 4),param_3);
  return;
}



// ==== 1010:b996  hotspot_RefreshAll ====

/* [input] hotspot list virtuals +0x20/+0x24 (inferred) */

undefined2 __stdcall16far hotspot_RefreshAll(int param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  undefined4 uVar2;
  
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)uVar2 + 0x14) + 0x20);
  (*(code *)*puVar1)();
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)uVar2 + 0x14) + 0x24);
  (*(code *)*puVar1)();
  return 1;
}



// ==== 1010:b9e6  FUN_1010_b9e6 ====

undefined2 __stdcall16far FUN_1010_b9e6(int param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  undefined4 uVar2;
  
  if (DAT_1030_0274 != 0) {
    uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)uVar2 + 0x14) + 0x8c);
    (*(code *)*puVar1)();
    uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)uVar2 + 0x14) + 0x94);
    (*(code *)*puVar1)();
  }
  return 1;
}



// ==== 1010:ba3a  vepfn_BUSY ====

/* [vepfn] returns 100 if pending input flags & 3 */

undefined2 __stdcall16far vepfn_BUSY(undefined4 param_1)

{
  undefined4 uVar1;
  uint uVar2;
  undefined2 uVar3;
  
  uVar3 = 0;
  uVar1 = *(undefined4 *)((int)param_1 + 4);
  uVar1 = *(undefined4 *)((int)uVar1 + 0x14c);
  uVar2 = vet_GetBusyFlags((VetVM *)*(undefined4 *)((int)uVar1 + 0x20));
  if ((uVar2 & 3) != 0) {
    uVar3 = 100;
  }
  return uVar3;
}



// ==== 1010:ba64  vepfn_CONTROL ====

/* [vepfn]  */

undefined2 __stdcall16far vepfn_CONTROL(int param_1,undefined2 param_2,uint param_3)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint *puVar3;
  undefined2 uVar4;
  
  uVar2 = 0;
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  uVar1 = *(undefined4 *)((int)uVar1 + 0x14);
  uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
  puVar3 = (uint *)((int)uVar1 + 0x17e);
  if ((*puVar3 & param_3) != 0) {
    *puVar3 = 0;
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    uVar1 = *(undefined4 *)((int)uVar1 + 0x14);
    *(undefined2 *)((int)uVar1 + 0x180) = 0;
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    uVar1 = *(undefined4 *)((int)uVar1 + 0x14);
    *(undefined2 *)((int)uVar1 + 0x184) = 0;
    uVar2 = 100;
  }
  return uVar2;
}



// ==== 1010:bacc  vepfn_HOTSPOT ====

/* [vepfn]  */

undefined2 __stdcall16far vepfn_HOTSPOT(int param_1,undefined2 param_2,uint param_3)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar2 = 0;
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  uVar1 = *(undefined4 *)((int)uVar1 + 0x14);
  uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar3 = (int)uVar1;
  if ((*(uint *)(iVar3 + 0x180) & param_3) != 0) {
    *(undefined2 *)(iVar3 + 0x17e) = 0;
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    uVar1 = *(undefined4 *)((int)uVar1 + 0x14);
    *(undefined2 *)((int)uVar1 + 0x180) = 0;
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    uVar1 = *(undefined4 *)((int)uVar1 + 0x14);
    *(undefined2 *)((int)uVar1 + 0x184) = 0;
    uVar2 = 100;
  }
  return uVar2;
}



// ==== 1010:bb34  vepfn_INIT_IZZY_GAME ====

/* [vepfn]  */

undefined2 __stdcall16far vepfn_INIT_IZZY_GAME(int param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  int iVar4;
  undefined2 uVar5;
  
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)uVar2 + 0x14) + 0x28);
  (*(code *)*puVar1)();
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)uVar2 + 0x14) + 0x44);
  (*(code *)*puVar1)();
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  uVar5 = (undefined2)((ulong)uVar2 >> 0x10);
  iVar4 = (int)uVar2;
  uVar2 = *(undefined4 *)(iVar4 + 0x14);
  puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)(iVar4 + 0x14) + 0x48);
  (*(code *)*puVar1)();
  uVar3 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  uVar3 = *(undefined4 *)((int)uVar3 + 0x14);
  *(undefined2 *)((int)uVar3 + 0x17e) = 0;
  uVar3 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  uVar3 = *(undefined4 *)((int)uVar3 + 0x14);
  *(undefined2 *)((int)uVar3 + 0x180) = 0;
  uVar3 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  uVar3 = *(undefined4 *)((int)uVar3 + 0x14);
  *(undefined2 *)((int)uVar3 + 0x184) = 0;
  uVar3 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  vet_InitGlobals((VetVM *)*(undefined4 *)((int)uVar3 + 0x20),(int)uVar2);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9bc,0x1030,0xc6f8,0x1008);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9be,0x1030,0xc6fe,0x1008);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9c0,0x1030,0xc706,0x1008);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9c2,0x1030,0xc70e,0x1008);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9c4,0x1030,0xc714,0x1008);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9c6,0x1030,0xc720,0x1008);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9c8,0x1030,0xc72e,0x1008);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9ca,0x1030,0xc73a,0x1008);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9d6,0x1030,0xd182,0x1010);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9d8,0x1030,0xd18c,0x1010);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9da,0x1030,0xd198,0x1010);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9dc,0x1030,0xd1a4,0x1010);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9de,0x1030,0xd1b4,0x1010);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9e0,0x1030,0xd1c4,0x1010);
  iVar4 = 0;
  do {
    uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    vet_StoreVariableThunk((VetVM *)*(undefined4 *)((int)uVar2 + 0x20),0,0,DAT_1030_09d6);
    uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    vet_StoreVariableThunk((VetVM *)*(undefined4 *)((int)uVar2 + 0x20),0,0,DAT_1030_09d8);
    uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    vet_StoreVariableThunk((VetVM *)*(undefined4 *)((int)uVar2 + 0x20),0,0,DAT_1030_09da);
    iVar4 = iVar4 + 1;
  } while (iVar4 < 0x24);
  iVar4 = 0;
  do {
    uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    vet_StoreVariableThunk((VetVM *)*(undefined4 *)((int)uVar2 + 0x20),0,0,DAT_1030_09bc);
    uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    vet_StoreVariableThunk((VetVM *)*(undefined4 *)((int)uVar2 + 0x20),0,0,DAT_1030_09be);
    uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    vet_StoreVariableThunk((VetVM *)*(undefined4 *)((int)uVar2 + 0x20),0,0,DAT_1030_09c0);
    uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    vet_StoreVariableThunk((VetVM *)*(undefined4 *)((int)uVar2 + 0x20),0,0,DAT_1030_09c2);
    uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    vet_StoreVariableThunk((VetVM *)*(undefined4 *)((int)uVar2 + 0x20),0,0,DAT_1030_09c4);
    uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    vet_StoreVariableThunk((VetVM *)*(undefined4 *)((int)uVar2 + 0x20),0,0,DAT_1030_09c6);
    uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    vet_StoreVariableThunk((VetVM *)*(undefined4 *)((int)uVar2 + 0x20),0,0,DAT_1030_09c8);
    uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    vet_StoreVariableThunk((VetVM *)*(undefined4 *)((int)uVar2 + 0x20),0,0,DAT_1030_09ca);
    iVar4 = iVar4 + 1;
  } while (iVar4 < 5);
  DAT_1030_09e2 = 0x32;
  return 100;
}



// ==== 1010:bf1c  vepfn_PLAYER_NAME_OK ====

/* [vepfn]  */

undefined2 __stdcall16far vepfn_PLAYER_NAME_OK(undefined2 param_1,undefined2 param_2,int param_3)

{
  if (((param_3 < 1) || (4 < param_3)) || ((int)((undefined2 *)&DAT_1030_2096)[param_3] < 1)) {
    return 0;
  }
  return 100;
}



// ==== 1010:bf48  vepfn_HIDE_EASTER_EGGS ====

/* [vepfn]  */

undefined2 __stdcall16far vepfn_HIDE_EASTER_EGGS(undefined4 param_1,int param_2)

{
  int *piVar1;
  undefined4 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  int *piVar7;
  int iVar8;
  undefined2 unaff_SS;
  int local_1d6 [25];
  int local_1a4 [75];
  int local_10e [100];
  int local_46 [25];
  int local_14;
  int local_12;
  int local_10;
  int local_e;
  int local_c;
  int local_a;
  int local_8;
  int local_6;
  int local_4;
  
  if ((param_2 < 1) || (4 < param_2)) {
    return 0;
  }
  iVar4 = param_2 * 2;
  local_a = *(int *)(iVar4 + 0x9ec);
  local_e = *(int *)(iVar4 + 0x9f6);
  local_12 = *(int *)(iVar4 + 0xa00);
  local_14 = *(int *)(iVar4 + 0xa0a);
  local_10 = *(int *)(iVar4 + 0xa1e);
  if (param_2 < 2) {
    local_c = 0;
    local_12 = local_12 + *(int *)(param_2 * 2 + 0xa14);
  }
  else {
    local_c = *(int *)(param_2 * 2 + 0xa14);
  }
  local_8 = 0;
  local_4 = 0;
  piVar6 = local_10e;
  for (iVar4 = 0x32; iVar4 != 0; iVar4 = iVar4 + -1) {
    piVar1 = piVar6;
    piVar6 = piVar6 + 2;
    piVar1[0] = 0;
    piVar1[1] = 0;
  }
  iVar4 = local_8;
  iVar5 = local_4;
  do {
    *(int *)((int)local_1d6 + iVar5) = iVar4;
    iVar4 = iVar4 + 1;
    iVar5 = iVar5 + 2;
  } while (iVar5 < 200);
  piVar6 = local_1d6;
  do {
    iVar4 = *piVar6;
    uVar3 = rand();
    *piVar6 = local_1d6[(int)((ulong)((long)(int)(uVar3 & 0x7fff) * 100) >> 0xf)];
    local_1d6[(int)((ulong)((long)(int)(uVar3 & 0x7fff) * 100) >> 0xf)] = iVar4;
    piVar6 = piVar6 + 1;
  } while (piVar6 < local_10e);
  iVar5 = 0;
  iVar4 = 1;
  piVar6 = local_1d6;
  do {
    piVar7 = piVar6;
    if (piVar6 < local_10e) {
      piVar7 = piVar6 + 1;
      local_10e[*piVar6] = 6;
      iVar5 = iVar5 + 1;
    }
    iVar4 = iVar4 + -1;
    piVar6 = piVar7;
  } while (iVar4 != 0);
  local_8 = 0;
  if (0 < local_a) {
    local_6 = local_a;
    piVar6 = local_1d6 + iVar5;
    iVar4 = local_a;
    do {
      piVar7 = piVar6;
      if (piVar6 < local_10e) {
        piVar7 = piVar6 + 1;
        local_10e[*piVar6] = 2;
        iVar5 = iVar5 + 1;
      }
      iVar4 = iVar4 + -1;
      piVar6 = piVar7;
    } while (iVar4 != 0);
  }
  local_8 = 0;
  if (0 < local_e) {
    local_6 = local_e;
    piVar6 = local_1d6 + iVar5;
    iVar4 = local_e;
    do {
      piVar7 = piVar6;
      if (piVar6 < local_10e) {
        piVar7 = piVar6 + 1;
        local_10e[*piVar6] = 3;
        iVar5 = iVar5 + 1;
      }
      iVar4 = iVar4 + -1;
      piVar6 = piVar7;
    } while (iVar4 != 0);
  }
  local_8 = 0;
  if (0 < local_c) {
    local_6 = local_c;
    piVar6 = local_1d6 + iVar5;
    iVar4 = local_c;
    do {
      piVar7 = piVar6;
      if (piVar6 < local_10e) {
        piVar7 = piVar6 + 1;
        local_10e[*piVar6] = 1;
        iVar5 = iVar5 + 1;
      }
      iVar4 = iVar4 + -1;
      piVar6 = piVar7;
    } while (iVar4 != 0);
  }
  local_8 = 0;
  if (0 < local_10) {
    local_6 = local_10;
    piVar6 = local_1d6 + iVar5;
    iVar4 = local_10;
    do {
      piVar7 = piVar6;
      if (piVar6 < local_10e) {
        piVar7 = piVar6 + 1;
        local_10e[*piVar6] = 5;
        iVar5 = iVar5 + 1;
      }
      iVar4 = iVar4 + -1;
      piVar6 = piVar7;
    } while (iVar4 != 0);
  }
  local_8 = 0;
  if (0 < local_12) {
    local_6 = local_12;
    local_4 = iVar5;
    piVar6 = local_1d6 + iVar5;
    iVar4 = local_12;
    do {
      piVar7 = piVar6;
      if (piVar6 < local_10e) {
        piVar7 = piVar6 + 1;
        local_10e[*piVar6] = 4;
      }
      iVar4 = iVar4 + -1;
      piVar6 = piVar7;
    } while (iVar4 != 0);
  }
  local_4 = 0;
  piVar6 = local_46;
  for (iVar4 = 0xc; iVar4 != 0; iVar4 = iVar4 + -1) {
    piVar1 = piVar6;
    piVar6 = piVar6 + 2;
    piVar1[0] = 0;
    piVar1[1] = 0;
  }
  *piVar6 = 0;
  local_8 = 0;
  iVar5 = 0;
  iVar4 = local_4;
  do {
    *(int *)((int)local_1d6 + iVar4) = iVar5;
    iVar5 = iVar5 + 1;
    iVar4 = iVar4 + 2;
  } while (iVar4 < 0x32);
  piVar6 = local_1d6;
  do {
    iVar4 = *piVar6;
    uVar3 = rand();
    *piVar6 = local_1d6[(uint)((ulong)((long)(int)(uVar3 & 0x7fff) * 0x19) >> 8) >> 7];
    local_1d6[(uint)((ulong)((long)(int)(uVar3 & 0x7fff) * 0x19) >> 8) >> 7] = iVar4;
    piVar6 = piVar6 + 1;
  } while (piVar6 < local_1a4);
  local_8 = 0;
  if (0 < local_14) {
    local_6 = local_14;
    local_4 = 0;
    iVar4 = local_14;
    piVar6 = local_1d6;
    do {
      piVar7 = piVar6;
      if (piVar6 < local_1a4) {
        piVar7 = piVar6 + 1;
        local_46[*piVar6] = 1;
      }
      iVar4 = iVar4 + -1;
      piVar6 = piVar7;
    } while (iVar4 != 0);
  }
  uVar2 = *(undefined4 *)((int)*(undefined4 *)((int)param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9cc,0x1030,0xd1d0,0x1010);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)((int)param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9ce,0x1030,0xd1d8,0x1010);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)((int)param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9d0,0x1030,0xd1e0,0x1010);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)((int)param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9d2,0x1030,0xd1e8,0x1010);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)((int)param_1 + 4) + 0x14c);
  vepfn_MedalHelper(*(undefined4 *)((int)uVar2 + 0x20),0x9d4,0x1030,0xd1f0,0x1010);
  iVar5 = 0;
  local_6 = 0;
  local_4 = 1;
  iVar4 = 1;
  do {
    uVar2 = *(undefined4 *)((int)*(undefined4 *)((int)param_1 + 4) + 0x14c);
    vet_StoreVariableThunk
              ((VetVM *)*(undefined4 *)((int)uVar2 + 0x20),0,local_10e[iVar5],DAT_1030_09cc);
    uVar2 = *(undefined4 *)((int)*(undefined4 *)((int)param_1 + 4) + 0x14c);
    vet_StoreVariableThunk
              ((VetVM *)*(undefined4 *)((int)uVar2 + 0x20),0,local_10e[iVar5 + 1],DAT_1030_09ce);
    iVar8 = iVar5 + 3;
    uVar2 = *(undefined4 *)((int)*(undefined4 *)((int)param_1 + 4) + 0x14c);
    vet_StoreVariableThunk
              ((VetVM *)*(undefined4 *)((int)uVar2 + 0x20),0,local_10e[iVar5 + 2],DAT_1030_09d0);
    iVar5 = iVar5 + 4;
    uVar2 = *(undefined4 *)((int)*(undefined4 *)((int)param_1 + 4) + 0x14c);
    vet_StoreVariableThunk
              ((VetVM *)*(undefined4 *)((int)uVar2 + 0x20),0,local_10e[iVar8],DAT_1030_09d2);
    iVar8 = local_6;
    local_6 = local_6 + 1;
    uVar2 = *(undefined4 *)((int)*(undefined4 *)((int)param_1 + 4) + 0x14c);
    vet_StoreVariableThunk
              ((VetVM *)*(undefined4 *)((int)uVar2 + 0x20),0,local_46[iVar8],DAT_1030_09d4);
    iVar4 = iVar4 + 1;
  } while (iVar4 < 0x1a);
  return 100;
}



// ==== 1010:c3a8  vepfn_SET_CONTROL_PANEL ====

/* [vepfn]  */

undefined2 __stdcall16far vepfn_SET_CONTROL_PANEL(undefined4 param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_CS;
  undefined2 uVar8;
  
  uVar8 = 0x1010;
  switch(param_2) {
  case 1:
    uVar3 = 2;
    break;
  case 2:
    uVar3 = 3;
    break;
  case 3:
    uVar3 = 4;
    break;
  case 4:
    uVar3 = 7;
    break;
  case 5:
    uVar3 = 8;
    break;
  case 6:
    uVar3 = 9;
    break;
  case 7:
    uVar3 = 10;
    break;
  case 8:
    uVar3 = 0xb;
    break;
  case 9:
    uVar3 = 0xc;
    break;
  case 10:
    uVar3 = 0xd;
    break;
  default:
    uVar3 = 0;
    uVar8 = unaff_CS;
  }
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(iVar4 + 4) + 0x14c);
  uVar7 = (undefined2)((ulong)uVar2 >> 0x10);
  iVar5 = (int)uVar2;
  puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)(iVar5 + 0x14) + 0x28);
  (*(code *)*puVar1)(uVar8,*(undefined4 *)(iVar5 + 0x14),uVar3);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(iVar4 + 4) + 0x14c);
  uVar2 = *(undefined4 *)((int)uVar2 + 0x14);
  *(undefined2 *)((int)uVar2 + 0x17e) = 0;
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(iVar4 + 4) + 0x14c);
  uVar2 = *(undefined4 *)((int)uVar2 + 0x14);
  *(undefined2 *)((int)uVar2 + 0x180) = 0;
  return 100;
}



// ==== 1010:c460  vepfn_SET_CONTROLS ====

/* [vepfn]  */

undefined2 __stdcall16far vepfn_SET_CONTROLS(int param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  undefined4 uVar2;
  
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)uVar2 + 0x14) + 0x48);
  (*(code *)*puVar1)();
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  uVar2 = *(undefined4 *)((int)uVar2 + 0x14);
  *(undefined2 *)((int)uVar2 + 0x17e) = 0;
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  uVar2 = *(undefined4 *)((int)uVar2 + 0x14);
  *(undefined2 *)((int)uVar2 + 0x180) = 0;
  return 100;
}



// ==== 1010:c4bc  vepfn_SET_DEFAULT_CONTROLS ====

/* [vepfn]  */

undefined2 __stdcall16far vepfn_SET_DEFAULT_CONTROLS(int param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  undefined4 uVar2;
  
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)((int)uVar2 + 0x14) + 0x44);
  (*(code *)*puVar1)();
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  uVar2 = *(undefined4 *)((int)uVar2 + 0x14);
  *(undefined2 *)((int)uVar2 + 0x17e) = 0;
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  uVar2 = *(undefined4 *)((int)uVar2 + 0x14);
  *(undefined2 *)((int)uVar2 + 0x180) = 0;
  return 100;
}



// ==== 1010:c518  vepfn_SET_HOTSPOTS ====

/* [vepfn]  */

undefined2 __stdcall16far vepfn_SET_HOTSPOTS(int param_1,undefined2 param_2,undefined2 param_3)

{
  undefined4 uVar1;
  
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  uVar1 = *(undefined4 *)((int)uVar1 + 0x14);
  *(undefined2 *)((int)uVar1 + 0x184) = param_3;
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  uVar1 = *(undefined4 *)((int)uVar1 + 0x14);
  *(undefined2 *)((int)uVar1 + 0x180) = 0;
  return 100;
}



// ==== 1010:c556  vepfn_SHOW_MESSAGE ====

/* [vepfn]  */

undefined2 __stdcall16far vepfn_SHOW_MESSAGE(undefined4 param_1,undefined2 param_2)

{
  undefined4 uVar1;
  
  uVar1 = *(undefined4 *)((int)param_1 + 4);
  uVar1 = *(undefined4 *)((int)uVar1 + 0x14c);
  uVar1 = *(undefined4 *)((int)uVar1 + 0x14);
  *(undefined2 *)((int)uVar1 + 0x18a) = param_2;
  return 100;
}



// ==== 1010:c578  vepfn_SETS_READY ====

/* [vepfn]  */

undefined2 __stdcall16far vepfn_SETS_READY(undefined4 param_1,int param_2)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  int local_4;
  
  if ((0 < param_2) && (param_2 < 5)) {
    uVar3 = (undefined2)((ulong)param_1 >> 0x10);
    if (DAT_1030_09bc == 0) {
      uVar1 = *(undefined4 *)((int)param_1 + 4);
      uVar1 = *(undefined4 *)((int)uVar1 + 0x14c);
      iVar2 = vepfn_MedalHelper(*(undefined4 *)((int)uVar1 + 0x20),&local_4,unaff_SS,0xc6f8,0x1008);
      if (iVar2 != 0) {
        DAT_1030_09bc = local_4;
      }
    }
    uVar1 = *(undefined4 *)((int)param_1 + 4);
    uVar1 = *(undefined4 *)((int)uVar1 + 0x14c);
    iVar2 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),DAT_1030_09bc);
    if (2 < iVar2) {
      return 100;
    }
  }
  return 0;
}



// ==== 1010:c5ec  vepfn_FUSE_SETS ====

/* [vepfn]  */

int __stdcall16far vepfn_FUSE_SETS(int param_1,undefined2 param_2,int param_3)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 unaff_SS;
  int local_a;
  int local_8;
  int local_6;
  int local_4;
  
  if ((param_3 < 1) || (4 < param_3)) {
    return 0;
  }
  if (DAT_1030_09bc == 0) {
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    uVar1 = *(undefined4 *)((int)uVar1 + 0x20);
    iVar2 = vepfn_MedalHelper((int)uVar1,(int)((ulong)uVar1 >> 0x10),&local_a,unaff_SS,0xc6f8,0x1008
                             );
    if (iVar2 != 0) {
      DAT_1030_09bc = local_a;
    }
  }
  if (DAT_1030_09c4 == 0) {
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    uVar1 = *(undefined4 *)((int)uVar1 + 0x20);
    iVar2 = vepfn_MedalHelper((int)uVar1,(int)((ulong)uVar1 >> 0x10),&local_a,unaff_SS,0xc714,0x1008
                             );
    if (iVar2 != 0) {
      DAT_1030_09c4 = local_a;
    }
  }
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  local_4 = vet_RandomPickB((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),DAT_1030_09c4);
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  local_6 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),DAT_1030_09c4);
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  local_8 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),DAT_1030_09bc);
  if (2 < local_8) {
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    vet_StoreVariableThunk((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),0,local_8 + -3,DAT_1030_09bc)
    ;
    local_4 = local_4 + 1;
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    uVar1 = *(undefined4 *)((int)uVar1 + 0x20);
    vepfn_NextCompetitionHelper((int)uVar1,(int)((ulong)uVar1 >> 0x10),0,local_4,DAT_1030_09c4);
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    vet_StoreVariableThunk
              ((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),0,local_4 + local_6,DAT_1030_09c4);
  }
  return local_4;
}



// ==== 1010:c742  vepfn_HAS_MEDALS ====

/* [vepfn]  */

undefined2 __stdcall16far vepfn_HAS_MEDALS(int param_1,undefined2 param_2,int param_3)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 unaff_SS;
  int local_a [2];
  int local_6;
  int local_4;
  
  if ((0 < param_3) && (param_3 < 5)) {
    if (DAT_1030_09bc == 0) {
      uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
      iVar2 = vepfn_MedalHelper(*(undefined4 *)((int)uVar1 + 0x20),local_a,unaff_SS,0xc6f8,0x1008);
      if (iVar2 != 0) {
        DAT_1030_09bc = local_a[0];
      }
    }
    if (DAT_1030_09be == 0) {
      uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
      iVar2 = vepfn_MedalHelper(*(undefined4 *)((int)uVar1 + 0x20),local_a,unaff_SS,0xc6fe,0x1008);
      if (iVar2 != 0) {
        DAT_1030_09be = local_a[0];
      }
    }
    if (DAT_1030_09c0 == 0) {
      uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
      iVar2 = vepfn_MedalHelper(*(undefined4 *)((int)uVar1 + 0x20),local_a,unaff_SS,0xc706,0x1008);
      if (iVar2 != 0) {
        DAT_1030_09c0 = local_a[0];
      }
    }
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    local_4 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),DAT_1030_09bc);
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    local_6 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),DAT_1030_09be);
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    iVar2 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),DAT_1030_09c0);
    if (((local_4 != 0) || (local_6 != 0)) || (iVar2 != 0)) {
      return 100;
    }
  }
  return 0;
}



// ==== 1010:c86e  vepfn_CAN_COMPETE ====

/* [vepfn]  */

undefined2 __stdcall16far vepfn_CAN_COMPETE(int param_1,undefined2 param_2,int param_3)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 unaff_SS;
  int local_8;
  int local_6;
  int local_4;
  
  if (DAT_1030_09c6 == 0) {
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    iVar2 = vepfn_MedalHelper(*(undefined4 *)((int)uVar1 + 0x20),&local_8,unaff_SS,0xc720,0x1008);
    if (iVar2 != 0) {
      DAT_1030_09c6 = local_8;
    }
  }
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  iVar2 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),DAT_1030_09c6);
  if (iVar2 != 0) {
    local_6 = 0;
    local_4 = 0;
    iVar2 = 1;
    do {
      if (param_3 == iVar2) {
        iVar3 = vepfn_HAS_MEDALS();
        local_4 = local_4 + iVar3;
      }
      else {
        iVar3 = vepfn_HAS_MEDALS();
        local_6 = local_6 + iVar3;
      }
      iVar2 = iVar2 + 1;
    } while (iVar2 < 5);
    if ((local_4 != 0) && (local_6 != 0)) {
      return 100;
    }
  }
  return 0;
}



// ==== 1010:c91a  vepfn_MEDAL_TO_WIN ====

/* [vepfn]  */

undefined1 __stdcall16far vepfn_MEDAL_TO_WIN(int param_1,undefined2 param_2,int param_3)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 unaff_SS;
  undefined1 uVar3;
  int local_a [2];
  int local_6;
  int local_4;
  
  if ((param_3 < 1) || (4 < param_3)) {
    return 0;
  }
  if (DAT_1030_09bc == 0) {
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    iVar2 = vepfn_MedalHelper(*(undefined4 *)((int)uVar1 + 0x20),local_a,unaff_SS,0xc6f8,0x1008);
    if (iVar2 != 0) {
      DAT_1030_09bc = local_a[0];
    }
  }
  if (DAT_1030_09be == 0) {
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    iVar2 = vepfn_MedalHelper(*(undefined4 *)((int)uVar1 + 0x20),local_a,unaff_SS,0xc6fe,0x1008);
    if (iVar2 != 0) {
      DAT_1030_09be = local_a[0];
    }
  }
  if (DAT_1030_09c0 == 0) {
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    iVar2 = vepfn_MedalHelper(*(undefined4 *)((int)uVar1 + 0x20),local_a,unaff_SS,0xc706,0x1008);
    if (iVar2 != 0) {
      DAT_1030_09c0 = local_a[0];
    }
  }
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  local_4 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),DAT_1030_09bc);
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  local_6 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),DAT_1030_09be);
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  iVar2 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),DAT_1030_09c0);
  if (local_4 == 0) {
    if (local_6 == 0) {
      uVar3 = iVar2 != 0;
    }
    else {
      uVar3 = 2;
    }
  }
  else {
    uVar3 = 3;
  }
  return uVar3;
}



// ==== 1010:ca52  vepfn_MEDAL_TO_LOSE ====

/* [vepfn]  */

byte __stdcall16far vepfn_MEDAL_TO_LOSE(int param_1,undefined2 param_2,int param_3)

{
  undefined4 uVar1;
  int iVar2;
  byte bVar3;
  undefined2 unaff_SS;
  int local_8;
  int local_6;
  int local_4;
  
  if ((param_3 < 1) || (4 < param_3)) {
    return 0;
  }
  if (DAT_1030_09bc == 0) {
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    iVar2 = vepfn_MedalHelper(*(undefined4 *)((int)uVar1 + 0x20),&local_8,unaff_SS,0xc6f8,0x1008);
    if (iVar2 != 0) {
      DAT_1030_09bc = local_8;
    }
  }
  if (DAT_1030_09be == 0) {
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    iVar2 = vepfn_MedalHelper(*(undefined4 *)((int)uVar1 + 0x20),&local_8,unaff_SS,0xc6fe,0x1008);
    if (iVar2 != 0) {
      DAT_1030_09be = local_8;
    }
  }
  if (DAT_1030_09c0 == 0) {
    uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
    iVar2 = vepfn_MedalHelper(*(undefined4 *)((int)uVar1 + 0x20),&local_8,unaff_SS,0xc706,0x1008);
    if (iVar2 != 0) {
      DAT_1030_09c0 = local_8;
    }
  }
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  local_6 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),DAT_1030_09bc);
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  local_4 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),DAT_1030_09be);
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  iVar2 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)uVar1 + 0x20),DAT_1030_09c0);
  if (iVar2 == 0) {
    if (local_4 == 0) {
      bVar3 = -(local_6 != 0) & 3;
    }
    else {
      bVar3 = 2;
    }
  }
  else {
    bVar3 = 1;
  }
  return bVar3;
}



// ==== 1010:cb88  vepfn_NEXT_MEDAL ====

/* [vepfn]  */

int __stdcall16far vepfn_NEXT_MEDAL(undefined2 param_1,undefined2 param_2,int param_3)

{
  undefined2 uVar1;
  int *piVar2;
  uint uVar3;
  int *piVar4;
  int iVar5;
  int iVar6;
  undefined2 *puVar7;
  ulong uStack_18;
  int local_8;
  
  if ((param_3 < 1) || (3 < param_3)) {
    return 0;
  }
  param_3 = param_3 + -1;
  piVar4 = (int *)(param_3 * 2 + 0x9e4);
  if (0x1d < *piVar4) {
    piVar2 = (int *)(param_3 * 0x3c + 0x24d4);
    iVar5 = 0;
    do {
      iVar6 = iVar5 + 1;
      *piVar2 = iVar5;
      piVar2 = piVar2 + 1;
      iVar5 = iVar6;
    } while (iVar6 < 0x1e);
    puVar7 = (undefined2 *)(param_3 * 0x3c + 0x24d4);
    local_8 = 0x1e;
    do {
      uVar3 = rand();
      uVar1 = *puVar7;
      uStack_18 = (ulong)(uVar3 & 0x7fff);
      iVar5 = (((uint)(uStack_18 * 0x1e >> 8) >> 7) + param_3 * 0x1e) * 2;
      *puVar7 = *(undefined2 *)(iVar5 + 0x24d4);
      *(undefined2 *)(iVar5 + 0x24d4) = uVar1;
      puVar7 = puVar7 + 1;
      local_8 = local_8 + -1;
    } while (local_8 != 0);
    *piVar4 = 0;
  }
  iVar5 = *(int *)((param_3 * 0x1e + *piVar4) * 2 + 0x24d4);
  *piVar4 = *piVar4 + 1;
  return iVar5 + 1;
}



// ==== 1010:cc6a  vepfn_NEXT_COMPETITION ====

/* [vepfn]  */

int __stdcall16far vepfn_NEXT_COMPETITION(int param_1,undefined2 param_2)

{
  undefined2 uVar1;
  undefined4 uVar2;
  uint uVar3;
  int iVar4;
  int *piVar5;
  int iVar6;
  undefined2 *puVar7;
  
  do {
    if (0x31 < DAT_1030_09e2) {
      piVar5 = (int *)&DAT_1030_2470;
      iVar4 = 0;
      do {
        *piVar5 = iVar4;
        piVar5 = piVar5 + 1;
        iVar4 = iVar4 + 1;
      } while (piVar5 < (int *)0x24d4);
      puVar7 = (undefined2 *)&DAT_1030_2470;
      do {
        uVar3 = rand();
        uVar1 = *puVar7;
        uVar3 = (uint)((ulong)(uVar3 & 0x7fff) * 0x32 >> 8) >> 7;
        *puVar7 = ((undefined2 *)&DAT_1030_2470)[uVar3];
        ((undefined2 *)&DAT_1030_2470)[uVar3] = uVar1;
        puVar7 = puVar7 + 1;
      } while (puVar7 < (undefined2 *)0x24d4);
      DAT_1030_09e2 = 0;
    }
    iVar4 = ((undefined2 *)&DAT_1030_2470)[DAT_1030_09e2];
    DAT_1030_09e2 = DAT_1030_09e2 + 1;
  } while (*(int *)(iVar4 * 0x14 + 0x5da) < 1);
  iVar6 = iVar4 * 0x14;
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  uVar2 = *(undefined4 *)((int)uVar2 + 0x20);
  vepfn_NextCompetitionHelper
            ((int)uVar2,(int)((ulong)uVar2 >> 0x10),0,*(undefined2 *)(iVar6 + 0x5dc),DAT_1030_09dc);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  uVar2 = *(undefined4 *)((int)uVar2 + 0x20);
  vepfn_NextCompetitionHelper
            ((int)uVar2,(int)((ulong)uVar2 >> 0x10),0,*(undefined2 *)(iVar6 + 0x5de),DAT_1030_09de);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x14c);
  uVar2 = *(undefined4 *)((int)uVar2 + 0x20);
  vepfn_NextCompetitionHelper
            ((int)uVar2,(int)((ulong)uVar2 >> 0x10),0,*(undefined2 *)(iVar6 + 0x5da),DAT_1030_09e0);
  return iVar4 + 1;
}



// ==== 1010:cd82  vepfn_PLAYED_INTRO ====

/* [vepfn]  */

undefined2 __stdcall16far vepfn_PLAYED_INTRO(undefined2 param_1,undefined2 param_2,int param_3)

{
  if (0 < param_3) {
    DAT_1030_09ea = 100;
  }
  return DAT_1030_09ea;
}



// ==== 1010:cd98  vepfn_SAVE_GAME_OK ====

/* [vepfn]  */

undefined2 __stdcall16far vepfn_SAVE_GAME_OK(undefined4 param_1,int param_2)

{
  undefined4 uVar1;
  
  uVar1 = *(undefined4 *)((int)param_1 + 4);
  uVar1 = *(undefined4 *)((int)uVar1 + 0x14c);
  uVar1 = *(undefined4 *)((int)uVar1 + 0x14);
  *(uint *)((int)uVar1 + 0x192) = (uint)(0 < param_2);
  return 100;
}



// ==== 1010:cdc4  vepfn_RND ====

/* [vepfn]  */

undefined2 __stdcall16far vepfn_RND(undefined2 param_1,undefined2 param_2,uint param_3)

{
  ulong uVar1;
  uint uVar2;
  byte bVar4;
  int iVar3;
  undefined2 uVar5;
  
  uVar5 = 0;
  if (1 < (int)param_3) {
    uVar2 = rand();
    uVar1 = (long)(int)(uVar2 & 0x7fff) * (long)(int)(param_3 & 0x7fff);
    bVar4 = (byte)(uVar1 >> 0x18);
    iVar3 = CONCAT11(-CARRY1(bVar4,bVar4),bVar4);
    uVar5 = (undefined2)
            (((ulong)((iVar3 >> 5 & 1U) != 0) << 0x10 |
             ((ulong)((iVar3 >> 4 & 1U) != 0) << 0x10 |
             ((ulong)((iVar3 >> 3 & 1U) != 0) << 0x10 |
             ((ulong)((iVar3 >> 2 & 1U) != 0) << 0x10 |
             ((ulong)((iVar3 >> 1 & 1U) != 0) << 0x10 |
             (ulong)(CONCAT12((uVar1 & 0x1000000) != 0,(int)(uVar1 >> 8)) >> 1)) >> 1) >> 1) >> 1)
             >> 1) >> 2);
  }
  return uVar5;
}



// ==== 1010:d1f8  code_ctor ====

/* [vet]  */

Code * __stdcall16far code_ctor(Code *this)

{
  Code *pCVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)this >> 0x10);
  pCVar1 = (Code *)this;
  *(undefined2 *)&this->vtable = 0xdab0;
  *(undefined2 *)((int)&pCVar1->vtable + 2) = 0x1010;
  pCVar1->data = (void *)0x0;
  pCVar1->capacity = 0;
  pCVar1->length = 0;
  pCVar1->pos = 0;
  return this;
}



// ==== 1010:d226  code_dtor ====

/* [vet] vtable dab0 */

void __stdcall16far code_dtor(Code *this)

{
  Code *pCVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)this >> 0x10);
  pCVar1 = (Code *)this;
  *(undefined2 *)&this->vtable = 0xdab0;
  *(undefined2 *)((int)&pCVar1->vtable + 2) = 0x1010;
  if (0 < pCVar1->capacity) {
    operator_delete(pCVar1->data);
  }
  *(undefined2 *)&this->vtable = 0x2d12;
  *(undefined2 *)((int)&pCVar1->vtable + 2) = 0x1010;
  return;
}



// ==== 1010:d262  code_ctor_size ====

/* [vet] vtable dab0 */

Code * __stdcall16far code_ctor_size(Code *this,uint param_2,undefined2 *param_3)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  bool bVar4;
  undefined2 *puVar5;
  uint uVar6;
  uint uVar7;
  int in_DX;
  undefined2 *puVar8;
  undefined4 local_6;
  
  *(undefined2 *)&this->vtable = 0x2d12;
  *(undefined2 *)((int)&((Code *)this)->vtable + 2) = 0x1010;
  *(undefined2 *)&this->vtable = 0xdab0;
  *(undefined2 *)((int)&((Code *)this)->vtable + 2) = 0x1010;
  ((Code *)this)->data = (void *)0x0;
  ((Code *)this)->capacity = 0;
  ((Code *)this)->length = 0;
  ((Code *)this)->pos = 0;
  if (((Code *)this)->capacity < (int)param_2) {
    puVar5 = (undefined2 *)operator_new();
    local_6 = (undefined2 *)CONCAT22(in_DX,puVar5);
    if (in_DX == 0 && puVar5 == (undefined2 *)0x0) {
      bVar4 = false;
      goto LAB_1010_d320;
    }
    if ((((Code *)this)->data != (void *)0x0) && (0 < ((Code *)this)->length)) {
                    /* WARNING: Load size is inaccurate */
      puVar8 = ((Code *)this)->data;
      uVar3 = *(undefined2 *)((int)&((Code *)this)->data + 2);
      uVar7 = ((Code *)this)->length;
      for (uVar6 = uVar7 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
        puVar2 = puVar5;
        puVar5 = puVar5 + 1;
        puVar1 = puVar8;
        puVar8 = puVar8 + 1;
        *puVar2 = *puVar1;
      }
      for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
        puVar2 = puVar5;
        puVar5 = (undefined2 *)((int)puVar5 + 1);
        puVar1 = puVar8;
        puVar8 = (undefined2 *)((int)puVar8 + 1);
        *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
      }
    }
    if (0 < ((Code *)this)->capacity) {
      operator_delete(((Code *)this)->data);
    }
    ((Code *)this)->data = local_6;
    ((Code *)this)->capacity = param_2 + 0xf & 0xfff0;
  }
  bVar4 = true;
LAB_1010_d320:
  if (bVar4) {
    if ((param_3 != (undefined2 *)0x0) && (0 < (int)param_2)) {
                    /* WARNING: Load size is inaccurate */
      puVar5 = ((Code *)this)->data;
      uVar3 = *(undefined2 *)((int)&((Code *)this)->data + 2);
      for (uVar7 = param_2 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
        puVar2 = puVar5;
        puVar5 = puVar5 + 1;
        puVar1 = (undefined2 *)param_3;
        param_3._0_2_ = (undefined2 *)param_3 + 1;
        *puVar2 = *puVar1;
      }
      for (uVar7 = (uint)((param_2 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
        puVar2 = puVar5;
        puVar5 = (undefined2 *)((int)puVar5 + 1);
        puVar1 = (undefined2 *)param_3;
        param_3._0_2_ = (undefined2 *)((int)(undefined2 *)param_3 + 1);
        *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
      }
    }
    ((Code *)this)->length = param_2;
  }
  return this;
}



// ==== 1010:d36e  code_AppendWord ====

/* [vet]  */

Code * __stdcall16far code_AppendWord(Code *this,undefined2 param_2)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined2 uVar4;
  bool bVar5;
  int iVar6;
  undefined2 *puVar7;
  uint uVar8;
  uint uVar9;
  int in_DX;
  undefined2 *puVar10;
  undefined4 local_8;
  
  iVar3 = ((Code *)this)->length;
  iVar6 = iVar3 + 2;
  if (((Code *)this)->capacity < iVar6) {
    puVar7 = (undefined2 *)operator_new();
    local_8 = (undefined2 *)CONCAT22(in_DX,puVar7);
    if (in_DX == 0 && puVar7 == (undefined2 *)0x0) {
      bVar5 = false;
      goto LAB_1010_d406;
    }
    if ((((Code *)this)->data != (void *)0x0) && (0 < ((Code *)this)->length)) {
                    /* WARNING: Load size is inaccurate */
      puVar10 = ((Code *)this)->data;
      uVar4 = *(undefined2 *)((int)&((Code *)this)->data + 2);
      uVar9 = ((Code *)this)->length;
      for (uVar8 = uVar9 >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
        puVar2 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar10;
        puVar10 = puVar10 + 1;
        *puVar2 = *puVar1;
      }
      for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
        puVar2 = puVar7;
        puVar7 = (undefined2 *)((int)puVar7 + 1);
        puVar1 = puVar10;
        puVar10 = (undefined2 *)((int)puVar10 + 1);
        *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
      }
    }
    if (0 < ((Code *)this)->capacity) {
      operator_delete(((Code *)this)->data);
    }
    ((Code *)this)->data = local_8;
    ((Code *)this)->capacity = iVar3 + 0x11U & 0xfff0;
  }
  bVar5 = true;
LAB_1010_d406:
  if (bVar5) {
    *(undefined2 *)((int)(void *)((Code *)this)->data + ((Code *)this)->length) = param_2;
    ((Code *)this)->length = iVar6;
  }
  return this;
}



// ==== 1010:d432  code_AppendByte ====

/* [vet]  */

Code * __stdcall16far code_AppendByte(Code *this,undefined1 param_2)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined2 uVar4;
  bool bVar5;
  int iVar6;
  undefined2 *puVar7;
  uint uVar8;
  uint uVar9;
  int in_DX;
  undefined2 *puVar10;
  undefined4 local_8;
  
  iVar3 = ((Code *)this)->length;
  iVar6 = iVar3 + 1;
  if (((Code *)this)->capacity < iVar6) {
    puVar7 = (undefined2 *)operator_new();
    local_8 = (undefined2 *)CONCAT22(in_DX,puVar7);
    if (in_DX == 0 && puVar7 == (undefined2 *)0x0) {
      bVar5 = false;
      goto LAB_1010_d4c8;
    }
    if ((((Code *)this)->data != (void *)0x0) && (0 < ((Code *)this)->length)) {
                    /* WARNING: Load size is inaccurate */
      puVar10 = ((Code *)this)->data;
      uVar4 = *(undefined2 *)((int)&((Code *)this)->data + 2);
      uVar9 = ((Code *)this)->length;
      for (uVar8 = uVar9 >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
        puVar2 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar10;
        puVar10 = puVar10 + 1;
        *puVar2 = *puVar1;
      }
      for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
        puVar2 = puVar7;
        puVar7 = (undefined2 *)((int)puVar7 + 1);
        puVar1 = puVar10;
        puVar10 = (undefined2 *)((int)puVar10 + 1);
        *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
      }
    }
    if (0 < ((Code *)this)->capacity) {
      operator_delete(((Code *)this)->data);
    }
    ((Code *)this)->data = local_8;
    ((Code *)this)->capacity = iVar3 + 0x10U & 0xfff0;
  }
  bVar5 = true;
LAB_1010_d4c8:
  if (bVar5) {
    *(undefined1 *)((int)(void *)((Code *)this)->data + ((Code *)this)->length) = param_2;
    ((Code *)this)->length = iVar6;
  }
  return this;
}



// ==== 1010:d4f4  code_Assign ====

/* [vet] used by vet_EnterNode */

Code * __stdcall16far code_Assign(Code *this,undefined4 param_2)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  bool bVar6;
  undefined2 *puVar7;
  uint uVar8;
  uint uVar9;
  int in_DX;
  int iVar10;
  Code *pCVar11;
  undefined2 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined4 local_6;
  
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  iVar10 = (int)param_2;
  iVar3 = *(int *)(iVar10 + 10);
  uVar14 = (undefined2)((ulong)this >> 0x10);
  pCVar11 = (Code *)this;
  if (pCVar11->capacity < iVar3) {
    puVar7 = (undefined2 *)operator_new();
    local_6 = (undefined2 *)CONCAT22(in_DX,puVar7);
    if (in_DX == 0 && puVar7 == (undefined2 *)0x0) {
      bVar6 = false;
      goto LAB_1010_d586;
    }
    if ((pCVar11->data != (void *)0x0) && (0 < pCVar11->length)) {
                    /* WARNING: Load size is inaccurate */
      puVar12 = pCVar11->data;
      uVar4 = *(undefined2 *)((int)&pCVar11->data + 2);
      uVar9 = pCVar11->length;
      for (uVar8 = uVar9 >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
        puVar2 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar12;
        puVar12 = puVar12 + 1;
        *puVar2 = *puVar1;
      }
      for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
        puVar2 = puVar7;
        puVar7 = (undefined2 *)((int)puVar7 + 1);
        puVar1 = puVar12;
        puVar12 = (undefined2 *)((int)puVar12 + 1);
        *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
      }
    }
    if (0 < pCVar11->capacity) {
      operator_delete(pCVar11->data);
    }
    pCVar11->data = local_6;
    pCVar11->capacity = iVar3 + 0xfU & 0xfff0;
  }
  bVar6 = true;
LAB_1010_d586:
  if (bVar6) {
    if ((*(long *)(iVar10 + 4) == 0) || (*(int *)(iVar10 + 10) < 1)) {
      pCVar11->length = 0;
    }
    else {
                    /* WARNING: Load size is inaccurate */
      puVar12 = pCVar11->data;
      uVar4 = *(undefined2 *)((int)&pCVar11->data + 2);
      puVar7 = (undefined2 *)*(undefined2 *)(iVar10 + 4);
      uVar5 = *(undefined2 *)(iVar10 + 6);
      uVar9 = *(uint *)(iVar10 + 10);
      for (uVar8 = uVar9 >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
        puVar2 = puVar12;
        puVar12 = puVar12 + 1;
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar2 = *puVar1;
      }
      for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
        puVar2 = puVar12;
        puVar12 = (undefined2 *)((int)puVar12 + 1);
        puVar1 = puVar7;
        puVar7 = (undefined2 *)((int)puVar7 + 1);
        *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
      }
      pCVar11->length = *(short *)(iVar10 + 10);
    }
  }
  pCVar11->pos = 0;
  return this;
}



// ==== 1010:d5f2  code_SetBytes ====

/* [vet]  */

void __stdcall16far code_SetBytes(Code *this,uint param_2,undefined2 *param_3,int param_4)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  bool bVar4;
  undefined2 *puVar5;
  uint uVar6;
  uint uVar7;
  int in_DX;
  Code *pCVar8;
  undefined2 *puVar9;
  undefined2 uVar10;
  undefined4 local_6;
  
  pCVar8 = (Code *)this;
  uVar10 = (undefined2)((ulong)this >> 0x10);
  if ((param_4 == 0 && param_3 == (undefined2 *)0x0) || ((int)param_2 < 1)) {
    pCVar8->length = 0;
    goto LAB_1010_d6cf;
  }
  if (pCVar8->capacity < (int)param_2) {
    puVar5 = (undefined2 *)operator_new();
    local_6 = (undefined2 *)CONCAT22(in_DX,puVar5);
    if (in_DX != 0 || puVar5 != (undefined2 *)0x0) {
      if ((pCVar8->data != (void *)0x0) && (0 < pCVar8->length)) {
                    /* WARNING: Load size is inaccurate */
        puVar9 = pCVar8->data;
        uVar3 = *(undefined2 *)((int)&pCVar8->data + 2);
        uVar7 = pCVar8->length;
        for (uVar6 = uVar7 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
          puVar2 = puVar5;
          puVar5 = puVar5 + 1;
          puVar1 = puVar9;
          puVar9 = puVar9 + 1;
          *puVar2 = *puVar1;
        }
        for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
          puVar2 = puVar5;
          puVar5 = (undefined2 *)((int)puVar5 + 1);
          puVar1 = puVar9;
          puVar9 = (undefined2 *)((int)puVar9 + 1);
          *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
        }
      }
      if (0 < pCVar8->capacity) {
        operator_delete(pCVar8->data);
      }
      pCVar8->data = local_6;
      pCVar8->capacity = param_2 + 0xf & 0xfff0;
      goto LAB_1010_d68f;
    }
    bVar4 = false;
  }
  else {
LAB_1010_d68f:
    bVar4 = true;
  }
  if (bVar4) {
                    /* WARNING: Load size is inaccurate */
    puVar5 = pCVar8->data;
    uVar3 = *(undefined2 *)((int)&pCVar8->data + 2);
    for (uVar7 = param_2 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
      puVar2 = puVar5;
      puVar5 = puVar5 + 1;
      puVar1 = param_3;
      param_3 = param_3 + 1;
      *puVar2 = *puVar1;
    }
    for (uVar7 = (uint)((param_2 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
      puVar2 = puVar5;
      puVar5 = (undefined2 *)((int)puVar5 + 1);
      puVar1 = param_3;
      param_3 = (undefined2 *)((int)param_3 + 1);
      *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
    }
    pCVar8->length = param_2;
  }
LAB_1010_d6cf:
  pCVar8->pos = 0;
  return;
}



// ==== 1010:d6de  code_Reset ====

/* [vet] length and position = 0 */

void __stdcall16far code_Reset(Code *this)

{
  undefined2 uVar1;
  
  uVar1 = (undefined2)((ulong)this >> 0x10);
  ((Code *)this)->length = 0;
  ((Code *)this)->pos = 0;
  return;
}



// ==== 1010:d6f2  code_CurrentPtr ====

/* [vet] data + position */

undefined4 __stdcall16far code_CurrentPtr(Code *this)

{
  Code *pCVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)this >> 0x10);
  pCVar1 = (Code *)this;
  return CONCAT22(*(undefined2 *)((int)&pCVar1->data + 2),*(int *)&pCVar1->data + pCVar1->pos);
}



// ==== 1010:d708  code_ReadByte ====

/* [vet]  */

byte __stdcall16far code_ReadByte(Code *this,byte *param_2,byte *param_3,undefined2 param_4)

{
  *param_2 = 0;
  if (((((Code *)this)->pos < ((Code *)this)->length) && (((Code *)this)->length != 0)) &&
     (-1 < ((Code *)this)->pos)) {
    *param_2 = *(byte *)((int)(void *)((Code *)this)->data + ((Code *)this)->pos);
    ((Code *)this)->pos = ((Code *)this)->pos + 1;
    return *param_2 & 0x80;
  }
  return 0;
}



// ==== 1010:d76c  code_ReadWordB ====

/* [vet]  */

undefined2 __stdcall16far code_ReadWordB(Code *this,undefined2 *param_2,undefined2 *param_3)

{
  undefined2 in_stack_0000000a;
  
  if (((((Code *)this)->length + -2 < ((Code *)this)->pos) || (((Code *)this)->length == 0)) ||
     (((Code *)this)->pos < 0)) {
    return 0;
  }
  *_param_2 = *(undefined2 *)((int)(void *)((Code *)this)->data + ((Code *)this)->pos);
  ((Code *)this)->pos = ((Code *)this)->pos + 2;
  return 1;
}



// ==== 1010:d7c4  code_ReadWordC ====

/* [vet]  */

undefined2 __stdcall16far code_ReadWordC(Code *this,undefined2 *param_2,undefined2 *param_3)

{
  undefined2 in_stack_0000000a;
  
  if (((((Code *)this)->length + -2 < ((Code *)this)->pos) || (((Code *)this)->length == 0)) ||
     (((Code *)this)->pos < 0)) {
    return 0;
  }
  *_param_2 = *(undefined2 *)((int)(void *)((Code *)this)->data + ((Code *)this)->pos);
  ((Code *)this)->pos = ((Code *)this)->pos + 2;
  return 1;
}



// ==== 1010:d81c  code_ReadWordA ====

/* [vet]  */

undefined2 __stdcall16far code_ReadWordA(Code *this,undefined2 *param_2,undefined2 *param_3)

{
  undefined2 in_stack_0000000a;
  
  if (((((Code *)this)->length + -2 < ((Code *)this)->pos) || (((Code *)this)->length == 0)) ||
     (((Code *)this)->pos < 0)) {
    return 0;
  }
  *_param_2 = *(undefined2 *)((int)(void *)((Code *)this)->data + ((Code *)this)->pos);
  ((Code *)this)->pos = ((Code *)this)->pos + 2;
  return 1;
}



// ==== 1010:d874  code_Tell ====

/* [vet] (inferred) */

short __stdcall16far code_Tell(Code *this)

{
  return ((Code *)this)->pos;
}



// ==== 1010:d882  code_Length ====

/* [vet]  */

short __stdcall16far code_Length(Code *this)

{
  return ((Code *)this)->length;
}



// ==== 1010:d890  code_Skip ====

/* [vet] used by vet_SkipBalanced */

void __stdcall16far code_Skip(Code *this,int param_2)

{
  int *piVar1;
  Code *pCVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)this >> 0x10);
  pCVar2 = (Code *)this;
  piVar1 = &pCVar2->pos;
  *piVar1 = *piVar1 + param_2;
  if (*piVar1 < 0) {
    pCVar2->pos = 0;
    return;
  }
  if (pCVar2->length < pCVar2->pos) {
    pCVar2->pos = pCVar2->length;
  }
  return;
}



// ==== 1010:d8bc  code_Seek ====

/* [vet] (inferred) */

void __stdcall16far code_Seek(Code *this,int param_2)

{
  int iVar1;
  Code *pCVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)this >> 0x10);
  pCVar2 = (Code *)this;
  if (param_2 < 0) {
    pCVar2->pos = 0;
    return;
  }
  iVar1 = pCVar2->length;
  pCVar2->pos = param_2;
  if (iVar1 < param_2) {
    pCVar2->pos = iVar1;
  }
  return;
}



// ==== 1010:d8ec  code_SetLength ====

/* [vet]  */

void __stdcall16far code_SetLength(Code *this,int param_2)

{
  undefined2 uVar1;
  
  uVar1 = (undefined2)((ulong)this >> 0x10);
  ((Code *)this)->length = param_2;
  if (param_2 < 0) {
    ((Code *)this)->length = 0;
  }
  return;
}



// ==== 1010:d908  code_WriteToStream ====

/* [vet] u16 len + bytes */

void __stdcall16far
code_WriteToStream(Code *this,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 unaff_SS;
  short local_4;
  
  local_4 = ((Code *)this)->length;
  ostream_write(param_2,param_3,2,&local_4,unaff_SS);
  if ((*(int *)((int)&((Code *)this)->data + 2) != 0 || *(int *)&((Code *)this)->data != 0) &&
     (0 < ((Code *)this)->length)) {
    ostream_write(param_2,param_3,((Code *)this)->length,((Code *)this)->data);
  }
  return;
}



// ==== 1010:d95a  code_ReadFromStream ====

/* [vet] u16 len + bytes */

void __stdcall16far code_ReadFromStream(Code *this,undefined4 param_2)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  bool bVar4;
  undefined2 *puVar5;
  uint uVar6;
  uint uVar7;
  int extraout_DX;
  int iVar8;
  Code *pCVar9;
  undefined2 *puVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  int local_c;
  uint local_a;
  undefined4 local_8;
  int local_4;
  
  uVar11 = (undefined2)((ulong)this >> 0x10);
  pCVar9 = (Code *)this;
  if (0 < pCVar9->capacity) {
    operator_delete(pCVar9->data);
    pCVar9->data = (void *)0x0;
    pCVar9->capacity = 0;
  }
  pCVar9->length = 0;
  pCVar9->pos = 0;
  istream_read(param_2,2,&local_c,unaff_SS);
  local_4 = local_c;
  if (pCVar9->capacity < local_c) {
    local_a = local_c + 0xfU & 0xfff0;
    iVar8 = extraout_DX;
    puVar5 = (undefined2 *)operator_new();
    local_8 = (undefined2 *)CONCAT22(iVar8,puVar5);
    if (iVar8 == 0 && puVar5 == (undefined2 *)0x0) {
      bVar4 = false;
      goto LAB_1010_da2e;
    }
    if ((pCVar9->data != (void *)0x0) && (0 < pCVar9->length)) {
                    /* WARNING: Load size is inaccurate */
      puVar10 = pCVar9->data;
      uVar3 = *(undefined2 *)((int)&pCVar9->data + 2);
      uVar7 = pCVar9->length;
      for (uVar6 = uVar7 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
        puVar2 = puVar5;
        puVar5 = puVar5 + 1;
        puVar1 = puVar10;
        puVar10 = puVar10 + 1;
        *puVar2 = *puVar1;
      }
      for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
        puVar2 = puVar5;
        puVar5 = (undefined2 *)((int)puVar5 + 1);
        puVar1 = puVar10;
        puVar10 = (undefined2 *)((int)puVar10 + 1);
        *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
      }
    }
    if (0 < pCVar9->capacity) {
      operator_delete(pCVar9->data);
    }
    pCVar9->data = local_8;
    pCVar9->capacity = local_a;
  }
  bVar4 = true;
LAB_1010_da2e:
  if (bVar4) {
    if (0 < local_c) {
      istream_read(param_2,local_c,pCVar9->data);
    }
    pCVar9->length = local_c;
  }
  return;
}



// ==== 1010:da5c  Code_DeletingDtor ====

/* [class] vtable 1010:dab0 */

undefined2 * __stdcall16far Code_DeletingDtor(undefined2 *param_1,byte param_2)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xdab0;
  puVar1[1] = 0x1010;
  if (0 < (int)puVar1[4]) {
    operator_delete(*(undefined4 *)(puVar1 + 2));
  }
  *param_1 = 0x2d12;
  puVar1[1] = 0x1010;
  if ((param_2 & 1) != 0) {
    operator_delete(puVar1,uVar2);
  }
  return param_1;
}



// ==== 1010:dab4  rect_Subtract ====

/* [util] RECT difference helper */

undefined2 __cdecl16far rect_Subtract(int *param_1,int *param_2,int *param_3)

{
  int *piVar1;
  int *piVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  piVar1 = (int *)param_3;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  piVar2 = (int *)param_2;
  if ((((*param_2 < *param_3) || (piVar1[2] < piVar2[2])) || (piVar2[1] < piVar1[1])) ||
     (piVar1[3] < piVar2[3])) {
    *param_1 = *param_2;
    ((int *)param_1)[2] = piVar2[2];
    ((int *)param_1)[1] = piVar2[1];
    ((int *)param_1)[3] = piVar2[3];
    if ((*param_2 < *param_3) || (piVar1[2] < piVar2[2])) {
      if ((piVar1[1] <= piVar2[1]) && (piVar2[3] <= piVar1[3])) {
        if ((*param_2 < *param_3) || (piVar1[2] <= *param_2)) {
          if ((piVar2[2] <= piVar1[2]) && (*param_3 < piVar2[2])) {
            ((int *)param_1)[2] = *param_3;
          }
        }
        else {
          *param_1 = piVar1[2];
        }
      }
    }
    else if ((piVar2[1] < piVar1[1]) || (piVar1[3] <= piVar2[1])) {
      if ((piVar2[3] <= piVar1[3]) && (piVar1[1] < piVar2[3])) {
        ((int *)param_1)[3] = piVar1[1];
      }
    }
    else {
      ((int *)param_1)[1] = piVar1[3];
    }
    if ((*param_1 < ((int *)param_1)[2]) && (((int *)param_1)[1] < ((int *)param_1)[3])) {
      uVar3 = 1;
    }
    else {
      uVar3 = 0;
    }
  }
  else {
    uVar3 = 0;
    ((int *)param_1)[3] = 0;
    ((int *)param_1)[1] = 0;
    ((int *)param_1)[2] = 0;
    *param_1 = 0;
  }
  return uVar3;
}



// ==== 1010:dbe2  util_Nop ====

/* [util] empty function */

void __cdecl16far util_Nop(void)

{
  return;
}



// ==== 1010:dbe4  vet_SetCurrentNode ====

/* [vet] (inferred) */

void __stdcall16far vet_SetCurrentNode(VetVM *this,undefined2 param_2,long param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined4 uVar3;
  
  if (param_3 == 0) {
    str_Assign((String *)CONCAT22(this._2_2_,((VetVM *)this)->curName),
               (undefined1 *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x1de));
    str_Clear((String *)CONCAT22(this._2_2_,((VetVM *)this)->curDesc));
    code_Reset((Code *)CONCAT22(this._2_2_,((VetVM *)this)->code1));
    code_Reset((Code *)CONCAT22(this._2_2_,((VetVM *)this)->code2));
    str_Clear((String *)CONCAT22(this._2_2_,((VetVM *)this)->curS1));
    str_Clear((String *)CONCAT22(this._2_2_,((VetVM *)this)->curS2));
    ((VetVM *)this)->nodeFlag2 = 0;
    ((VetVM *)this)->nodeFlag4 = 0;
    ((VetVM *)this)->state1ea = 1;
    return;
  }
  uVar3 = list_GetData(((VetVM *)this)->listA,this._2_2_,param_3);
  uVar2 = (undefined2)((ulong)uVar3 >> 0x10);
  iVar1 = (int)uVar3;
  str_Assign((String *)CONCAT22(this._2_2_,((VetVM *)this)->curName),CONCAT22(uVar2,iVar1 + 4));
  str_Assign((String *)CONCAT22(this._2_2_,((VetVM *)this)->curDesc),CONCAT22(uVar2,iVar1 + 0x10));
  str_Assign((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x30),
             CONCAT22(uVar2,iVar1 + 0x1c));
  str_Assign((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x3c),
             CONCAT22(uVar2,iVar1 + 0x28));
  str_Assign((String *)CONCAT22(this._2_2_,((VetVM *)this)->curS1),CONCAT22(uVar2,iVar1 + 0x34));
  str_Assign((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x54),
             CONCAT22(uVar2,iVar1 + 0x40));
  str_Assign((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x60),
             CONCAT22(uVar2,iVar1 + 0x4c));
  str_Assign((String *)CONCAT22(this._2_2_,((VetVM *)this)->curS2),CONCAT22(uVar2,iVar1 + 0x58));
  ((VetVM *)this)->nodeFlag2 = *(short *)(iVar1 + 0x66);
  ((VetVM *)this)->nodeFlag4 = *(short *)(iVar1 + 0x68);
  ((VetVM *)this)->state1ea = 0;
  ((VetVM *)this)->entered = 1;
  return;
}



// ==== 1010:dd42  vet_FlushPending ====

/* [vet] list +0x10 */

void __stdcall16far vet_FlushPending(VetVM *this,undefined2 param_2)

{
  int iVar1;
  undefined2 unaff_SS;
  long lVar2;
  void **local_e;
  undefined2 uStack_c;
  int local_a;
  int local_8;
  int local_4;
  
  lVar2 = list_RemoveHead(((VetVM *)this)->pending,this._2_2_);
  if (lVar2 != 0) {
    do {
      local_4 = (int)((ulong)lVar2 >> 0x10);
      iVar1 = (int)lVar2;
      local_8 = local_4;
      _local_e = (void **)CONCAT22(this._2_2_,((VetVM *)this)->pending);
      local_a = iVar1;
      list_Next(((VetVM *)this)->pending,this._2_2_,&local_a,unaff_SS);
      list_GetData(_local_e,iVar1,local_4);
      list_RemoveNode(_local_e,iVar1,local_4);
      ((VetVM *)this)->f_01d2 = ((VetVM *)this)->f_01d2 + -1;
      lVar2 = CONCAT22(local_8,local_a);
    } while (local_8 != 0 || local_a != 0);
  }
  return;
}



// ==== 1010:ddbe  vet_BuildRuntime ====

/* [vet] called by vet_Start (inferred) */

long __stdcall16far vet_BuildRuntime(VetVM *this,int param_2,String *param_3)

{
  VetVM *pVVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 unaff_SI;
  undefined2 unaff_DI;
  undefined2 unaff_SS;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined4 uVar8;
  undefined4 local_36;
  undefined4 local_32;
  undefined4 local_2e;
  undefined4 local_2a;
  undefined4 local_26;
  undefined4 local_22;
  undefined4 local_1e;
  undefined4 local_1a;
  undefined4 local_16;
  undefined4 local_12;
  long local_e;
  undefined2 *local_a;
  int local_8;
  undefined4 local_6;
  
  uVar8 = CONCAT22(unaff_DI,unaff_SI);
  uVar6 = str_Length(param_3);
  iVar2 = (int)((ulong)uVar6 >> 0x10);
  if ((int)uVar6 == 0) {
    return local_e;
  }
  local_e = DAT_1030_0a30;
  pVVar1 = (VetVM *)this;
  uVar4 = (undefined2)((ulong)this >> 0x10);
  if (DAT_1030_0a30 == 0) {
    local_e = list_RemoveHead((void **)CONCAT22(uVar4,pVVar1->pending));
    iVar2 = (int)((ulong)local_e >> 0x10);
  }
  if (local_e == 0) {
    if (param_2 == 0) {
      DAT_1030_0a30 = local_e;
      return 0;
    }
    puVar3 = (undefined2 *)operator_new();
    local_6._2_2_ = iVar2;
    if (iVar2 == 0 && puVar3 == (undefined2 *)0x0) {
      puVar3 = (undefined2 *)0x0;
      local_8 = 0;
    }
    else {
      *puVar3 = 0x2d12;
      puVar3[1] = 0x1010;
      local_32 = (String *)CONCAT22(iVar2,(String *)(puVar3 + 2));
      str_ctor((String *)CONCAT22(iVar2,(String *)(puVar3 + 2)));
      *puVar3 = 0x829e;
      puVar3[1] = 0x1018;
      str_AppendCStr(local_32,"");
      puVar3[8] = 0;
      puVar3[9] = 0;
      puVar3[10] = 0;
      puVar3[0xc] = 0;
      puVar3[0xb] = 0;
      local_8 = local_6._2_2_;
      local_a = puVar3;
    }
    local_36 = (undefined2 *)CONCAT22(local_8,puVar3);
    str_Assign((String *)CONCAT22(local_8,(String *)(puVar3 + 2)),param_3);
    pVVar1->f_01d2 = pVVar1->f_01d2 + 1;
    local_1e = local_36;
  }
  else {
    iVar2 = list_GetData((void **)CONCAT22(uVar4,pVVar1->pending),local_e);
    uVar6 = str_Compare(param_3,iVar2 + 4,uVar8);
    uVar7 = CONCAT22((int)((ulong)uVar6 >> 0x10),(undefined2)local_6);
    iVar2 = (int)uVar6;
    local_8 = iVar2;
    if (0 < iVar2) {
      while (local_e != 0) {
        local_6._0_2_ = (undefined2)uVar7;
        uVar6 = CONCAT22((int)((ulong)uVar7 >> 0x10),iVar2);
        if (iVar2 < 1) break;
        uVar7 = list_Next((void **)CONCAT22(uVar4,pVVar1->pending),&local_e,unaff_SS);
        local_6._2_2_ = (int)((ulong)uVar7 >> 0x10);
        if (local_e != 0) {
          local_6 = uVar7;
          uVar6 = str_Compare(param_3,(int)uVar7 + 4,uVar8);
          uVar7 = CONCAT22((int)((ulong)uVar6 >> 0x10),(undefined2)local_6);
          iVar2 = (int)uVar6;
        }
        local_6._0_2_ = (undefined2)uVar7;
        uVar6 = CONCAT22((int)((ulong)uVar7 >> 0x10),iVar2);
      }
      iVar2 = (int)((ulong)uVar6 >> 0x10);
      if ((int)uVar6 == 0) {
        DAT_1030_0a30 = local_e;
        return local_e;
      }
      if (param_2 == 0) {
        return 0;
      }
      if (local_e == 0) {
        puVar3 = (undefined2 *)operator_new();
        local_6._2_2_ = iVar2;
        if (iVar2 == 0 && puVar3 == (undefined2 *)0x0) {
          puVar3 = (undefined2 *)0x0;
          local_8 = 0;
        }
        else {
          *puVar3 = 0x2d12;
          puVar3[1] = 0x1010;
          local_2a = (String *)CONCAT22(iVar2,(String *)(puVar3 + 2));
          str_ctor((String *)CONCAT22(iVar2,(String *)(puVar3 + 2)));
          *puVar3 = 0x829e;
          puVar3[1] = 0x1018;
          str_AppendCStr(local_2a,"");
          puVar3[8] = 0;
          puVar3[9] = 0;
          puVar3[10] = 0;
          puVar3[0xc] = 0;
          puVar3[0xb] = 0;
          local_8 = local_6._2_2_;
          local_a = puVar3;
        }
        local_2e = (undefined2 *)CONCAT22(local_8,puVar3);
        str_Assign((String *)CONCAT22(local_8,(String *)(puVar3 + 2)),param_3);
        pVVar1->f_01d2 = pVVar1->f_01d2 + 1;
        DAT_1030_0a30 = list_Find(pVVar1->pending,uVar4,local_2e);
        return DAT_1030_0a30;
      }
      puVar3 = (undefined2 *)operator_new();
      local_6._2_2_ = iVar2;
      if (iVar2 == 0 && puVar3 == (undefined2 *)0x0) {
        puVar3 = (undefined2 *)0x0;
        local_8 = 0;
      }
      else {
        *puVar3 = 0x2d12;
        puVar3[1] = 0x1010;
        local_22 = (String *)CONCAT22(iVar2,(String *)(puVar3 + 2));
        str_ctor((String *)CONCAT22(iVar2,(String *)(puVar3 + 2)));
        *puVar3 = 0x829e;
        puVar3[1] = 0x1018;
        str_AppendCStr(local_22,"");
        puVar3[8] = 0;
        puVar3[9] = 0;
        puVar3[10] = 0;
        puVar3[0xc] = 0;
        puVar3[0xb] = 0;
        local_8 = local_6._2_2_;
        local_a = puVar3;
      }
      local_26 = (undefined2 *)CONCAT22(local_8,puVar3);
      str_Assign((String *)CONCAT22(local_8,(String *)(puVar3 + 2)),param_3);
      pVVar1->f_01d2 = pVVar1->f_01d2 + 1;
      DAT_1030_0a30 = list_InsertAfter(pVVar1->pending,uVar4,local_26,local_e);
      return DAT_1030_0a30;
    }
    if (-1 < iVar2) {
      DAT_1030_0a30 = local_e;
      return local_e;
    }
    if (local_e != 0) {
      do {
        local_8 = (int)uVar6;
        uVar7 = CONCAT22((int)((ulong)uVar6 >> 0x10),(undefined2)local_6);
        if (-1 < iVar2) break;
        uVar7 = list_Prev((void **)CONCAT22(uVar4,pVVar1->pending),&local_e,unaff_SS);
        local_6._2_2_ = (int)((ulong)uVar7 >> 0x10);
        if (local_e != 0) {
          local_6 = uVar7;
          uVar6 = str_Compare(param_3,(int)uVar7 + 4,uVar8);
          uVar7 = CONCAT22((int)((ulong)uVar6 >> 0x10),(undefined2)local_6);
          iVar2 = (int)uVar6;
        }
        uVar6 = CONCAT22((int)((ulong)uVar7 >> 0x10),local_8);
        local_6._0_2_ = (undefined2)uVar7;
      } while (local_e != 0);
    }
    iVar5 = (int)((ulong)uVar7 >> 0x10);
    local_6._0_2_ = (undefined2)uVar7;
    if (iVar2 == 0) {
      DAT_1030_0a30 = local_e;
      return local_e;
    }
    if (param_2 == 0) {
      return 0;
    }
    if (local_e != 0) {
      puVar3 = (undefined2 *)operator_new();
      local_6._2_2_ = iVar5;
      if (iVar5 == 0 && puVar3 == (undefined2 *)0x0) {
        puVar3 = (undefined2 *)0x0;
        local_8 = 0;
      }
      else {
        *puVar3 = 0x2d12;
        puVar3[1] = 0x1010;
        local_12 = (String *)CONCAT22(iVar5,(String *)(puVar3 + 2));
        str_ctor((String *)CONCAT22(iVar5,(String *)(puVar3 + 2)));
        *puVar3 = 0x829e;
        puVar3[1] = 0x1018;
        str_AppendCStr(local_12,"");
        puVar3[8] = 0;
        puVar3[9] = 0;
        puVar3[10] = 0;
        puVar3[0xc] = 0;
        puVar3[0xb] = 0;
        local_8 = local_6._2_2_;
        local_a = puVar3;
      }
      local_16 = (undefined2 *)CONCAT22(local_8,puVar3);
      str_Assign((String *)CONCAT22(local_8,(String *)(puVar3 + 2)),param_3);
      pVVar1->f_01d2 = pVVar1->f_01d2 + 1;
      DAT_1030_0a30 = list_InsertBefore(pVVar1->pending,uVar4,local_16,local_e);
      return DAT_1030_0a30;
    }
    puVar3 = (undefined2 *)operator_new();
    local_6._2_2_ = iVar5;
    if (iVar5 == 0 && puVar3 == (undefined2 *)0x0) {
      puVar3 = (undefined2 *)0x0;
      local_8 = 0;
    }
    else {
      *puVar3 = 0x2d12;
      puVar3[1] = 0x1010;
      local_1a = (String *)CONCAT22(iVar5,(String *)(puVar3 + 2));
      str_ctor((String *)CONCAT22(iVar5,(String *)(puVar3 + 2)));
      *puVar3 = 0x829e;
      puVar3[1] = 0x1018;
      str_AppendCStr(local_1a,"");
      puVar3[8] = 0;
      puVar3[9] = 0;
      puVar3[10] = 0;
      puVar3[0xc] = 0;
      puVar3[0xb] = 0;
      local_8 = local_6._2_2_;
      local_a = puVar3;
    }
    local_1e = (undefined2 *)CONCAT22(local_8,puVar3);
    str_Assign((String *)CONCAT22(local_8,(String *)(puVar3 + 2)),param_3);
    pVVar1->f_01d2 = pVVar1->f_01d2 + 1;
  }
  DAT_1030_0a30 = list_AddTail(pVVar1->pending,uVar4,local_1e);
  return DAT_1030_0a30;
}



// ==== 1010:e268  vep_ReadIdentifier ====

/* [vep] char[32] buffer */

undefined2 __stdcall16far
vep_ReadIdentifier(undefined2 param_1,undefined2 param_2,String *param_3,int *param_4,
                  undefined2 param_5,String *param_6)

{
  int unaff_SI;
  undefined2 uVar1;
  int iVar2;
  undefined2 unaff_SS;
  char local_2a [32];
  undefined2 local_a;
  int local_8;
  int local_6;
  char local_3;
  
  local_8 = 1;
  local_a = 0;
  while ((local_3 = str_CharAt(param_6,*param_4,unaff_SI), local_3 != '\0' &&
         ((*(byte *)(local_3 + 0xa87) & 8) != 0))) {
    *param_4 = *param_4 + 1;
  }
  iVar2 = 0;
  while ((local_3 != '\0' &&
         ((((*(byte *)(local_3 + 0xa87) & 7) != 0 || (local_3 == '.')) || (local_3 == '_'))))) {
    if ((*(byte *)(local_3 + 0xa87) & 4) == 0) {
      local_8 = 0;
    }
    if (iVar2 < 0x1f) {
      local_2a[iVar2] = local_3;
      iVar2 = iVar2 + 1;
    }
    *param_4 = *param_4 + 1;
    local_3 = str_CharAt(param_6,*param_4,unaff_SI);
  }
  uVar1 = local_a;
  if (local_8 == 0) {
    if (iVar2 < 1) {
      uVar1 = 0;
    }
    else {
      uVar1 = 1;
    }
  }
  local_6 = iVar2;
  local_2a[iVar2] = '\0';
  str_AppendCStr(param_3,(char *)CONCAT22(unaff_SS,local_2a));
  return uVar1;
}



// ==== 1010:e32e  vep_ReadOperatorToken ====

/* [vep]  */

undefined2 __stdcall16far
vep_ReadOperatorToken
          (undefined2 param_1,undefined2 param_2,undefined2 *param_3,int *param_4,
          undefined2 *param_5,char *param_6,int *param_7,String *param_8)

{
  bool bVar1;
  char cVar2;
  undefined2 *puVar3;
  int unaff_SI;
  undefined2 uVar4;
  undefined2 local_6;
  
  *param_6 = '\0';
  *param_5 = 0;
  *param_4 = 0;
  *param_3 = 0;
  local_6 = 0;
  while ((cVar2 = str_CharAt(param_8,*param_7,unaff_SI), cVar2 != '\0' &&
         ((*(byte *)(cVar2 + 0xa87) & 8) != 0))) {
    *param_7 = *param_7 + 1;
  }
  do {
    if ((cVar2 == '\0') || ((*(byte *)(cVar2 + 0xa87) & 7) != 0)) {
      return local_6;
    }
    if ((cVar2 == '(') || (((cVar2 == ')' || (cVar2 == '[')) || (cVar2 == ']')))) {
      bVar1 = true;
    }
    else {
      bVar1 = false;
    }
    if (bVar1) {
      return local_6;
    }
    if ((*(byte *)(cVar2 + 0xa87) & 8) == 0) {
      if (cVar2 == '%') {
        uVar4 = (undefined2)((ulong)param_5 >> 0x10);
        puVar3 = (undefined2 *)param_5;
LAB_1010_e3d5:
        *puVar3 = 1;
      }
      else {
        if (cVar2 != '=') {
          if ((*param_6 == '\0') && (*param_4 == 0)) {
            *param_6 = cVar2;
          }
          else {
            if (cVar2 == '-') {
              uVar4 = (undefined2)((ulong)param_3 >> 0x10);
              puVar3 = (undefined2 *)param_3;
              goto LAB_1010_e3d5;
            }
            if (cVar2 != '+') goto LAB_1010_e425;
          }
          local_6 = 1;
          goto LAB_1010_e425;
        }
        *param_4 = 1;
      }
      local_6 = 1;
    }
LAB_1010_e425:
    *param_7 = *param_7 + 1;
    cVar2 = str_CharAt(param_8,*param_7,unaff_SI);
  } while( true );
}



// ==== 1010:e44a  vep_NextToken ====

/* [vep] used by vep_ClassifyStatement */

undefined2 __stdcall16far
vep_NextToken(undefined2 param_1,undefined2 param_2,String *param_3,int *param_4,String *param_5)

{
  bool bVar1;
  char cVar2;
  byte bVar3;
  undefined1 extraout_AH;
  int iVar4;
  int unaff_SI;
  int iVar5;
  int iVar6;
  undefined2 unaff_SS;
  byte local_108 [256];
  int local_8;
  int local_6;
  byte local_3;
  
  local_8 = 0;
  while ((local_3 = str_CharAt(param_5,*param_4,unaff_SI), local_3 != 0 &&
         (((*(byte *)((char)local_3 + 0xa87) & 8) != 0 ||
          ((*(byte *)((char)local_3 + 0xa87) & 0x20) != 0))))) {
    *param_4 = *param_4 + 1;
  }
  if (((local_3 == 0) || ((*(byte *)((char)local_3 + 0xa87) & 8) != 0)) ||
     ((*(byte *)((char)local_3 + 0xa87) & 0x20) != 0)) {
    bVar1 = false;
  }
  else {
    bVar1 = true;
  }
  iVar6 = local_8;
  if (bVar1) {
    if ((((*(byte *)((char)local_3 + 0xa87) & 7) == 0) && (local_3 != 0x2e)) &&
       ((local_3 != 0x5f && (local_3 != 0x40)))) {
      iVar5 = 0;
    }
    else {
      iVar5 = 1;
    }
    local_6 = iVar5;
    do {
      if (iVar6 < 0xfe) {
        local_108[iVar6] = local_3;
        iVar6 = iVar6 + 1;
      }
      *param_4 = *param_4 + 1;
      local_3 = str_CharAt(param_5,*param_4,unaff_SI);
      if ((((*(byte *)((char)local_3 + 0xa87) & 7) == 0) && (local_3 != 0x2e)) &&
         ((local_3 != 0x5f && (local_3 != 0x40)))) {
        iVar4 = 0;
      }
      else {
        iVar4 = 1;
      }
      if (((local_3 == 0) || (iVar4 != iVar5)) || ((*(byte *)((char)local_3 + 0xa87) & 0x28) != 0))
      {
LAB_1010_e570:
        bVar1 = false;
      }
      else {
        if (((local_3 == 0x28) || (local_3 == 0x29)) || ((local_3 == 0x5b || (local_3 == 0x5d)))) {
          bVar1 = true;
        }
        else {
          bVar1 = false;
        }
        if (bVar1) goto LAB_1010_e570;
        bVar1 = true;
      }
    } while (bVar1);
  }
  if (((*(byte *)((char)local_3 + 0xa87) & 0x20) == 0) || (local_3 == 9)) {
    cVar2 = '\x01';
  }
  else {
    cVar2 = '\0';
  }
  bVar3 = -cVar2 & 0x20;
  local_3 = bVar3;
  local_108[iVar6] = bVar3;
  if (bVar3 != 0) {
    local_108[iVar6 + 1] = 0;
  }
  str_AppendCStr(param_3,(char *)CONCAT22(unaff_SS,local_108));
  return CONCAT11(extraout_AH,local_3);
}



// ==== 1010:e5c2  vep_ClassifyStatement ====

/* [vep] source compiler keyword classifier */

uint __stdcall16far
vep_ClassifyStatement
          (undefined4 param_1,String *param_2,String *param_3,String *param_4,undefined4 param_5,
          undefined4 param_6)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  char cVar4;
  int iVar5;
  undefined2 uVar6;
  uint uVar7;
  String *this;
  char *pcVar8;
  
  bVar3 = false;
  if ((DAT_1030_2596 & 1) == 0) {
    DAT_1030_2596 = DAT_1030_2596 | 1;
    str_ctor((String *)0x10280040);
    atexit(0x79c4,0x1018);
  }
  uVar7 = 0;
  bVar2 = false;
  str_Clear(param_3);
  str_Clear(param_4);
  str_Clear(param_2);
  do {
    cVar4 = vep_NextToken(param_1,0x10280040,param_5,param_6);
    iVar5 = str_IsEmpty((String *)0x10280040);
    if (iVar5 == 0) {
      uVar6 = (undefined2)((ulong)param_1 >> 0x10);
      bVar1 = true;
      if (cVar4 == '\0') {
        iVar5 = str_EqualsNoCase((String *)0x10280040,"NOT");
        if (iVar5 == 0) {
          iVar5 = str_EqualsNoCase((String *)0x10280040,"RETURN");
          if (iVar5 == 0) {
            iVar5 = str_EqualsNoCase((String *)0x10280040,"LOOP");
            if (iVar5 == 0) {
              iVar5 = str_EqualsNoCase((String *)0x10280040,"INITIALIZE");
              if (iVar5 == 0) {
                iVar5 = str_EqualsNoCase((String *)0x10280040,"@");
                if (iVar5 != 0) {
                  str_Assign((String *)0x10280040,CONCAT22(uVar6,(int)param_1 + 0x18));
                }
                goto LAB_1010_e84e;
              }
LAB_1010_e771:
              uVar7 = uVar7 | 0x100;
            }
            else {
LAB_1010_e757:
              uVar7 = uVar7 | 0x80;
            }
          }
          else {
LAB_1010_e73f:
            uVar7 = uVar7 | 0x40;
          }
LAB_1010_e70f:
          bVar1 = false;
        }
        else {
          pcVar8 = " < 100";
LAB_1010_e6e5:
          str_AppendCStr((String *)0x10280040,pcVar8);
          bVar1 = true;
        }
      }
      else {
        iVar5 = str_EqualsNoCase((String *)0x10280040,"IF ");
        if (iVar5 == 0) {
          iVar5 = str_EqualsNoCase((String *)0x10280040,"ON ");
          if (iVar5 != 0) goto LAB_1010_e667;
          iVar5 = str_EqualsNoCase((String *)0x10280040,"WHEN ");
          if (iVar5 != 0) goto LAB_1010_e667;
          iVar5 = str_EqualsNoCase((String *)0x10280040,"WHILE ");
          if (iVar5 != 0) goto LAB_1010_e667;
          iVar5 = str_EqualsNoCase((String *)0x10280040,"UNTIL ");
          if (iVar5 == 0) {
            iVar5 = str_EqualsNoCase((String *)0x10280040,"NOT ");
            if (iVar5 == 0) {
              iVar5 = str_EqualsNoCase((String *)0x10280040,"GOTO ");
              if (iVar5 == 0) {
                iVar5 = str_EqualsNoCase((String *)0x10280040,"GOSUB ");
                if (iVar5 == 0) {
                  iVar5 = str_EqualsNoCase((String *)0x10280040,"RETURN ");
                  if (iVar5 == 0) {
                    iVar5 = str_EqualsNoCase((String *)0x10280040,"LOOP ");
                    if (iVar5 == 0) {
                      iVar5 = str_EqualsNoCase((String *)0x10280040,"INITIALIZE ");
                      if (iVar5 != 0) goto LAB_1010_e771;
                      iVar5 = str_EqualsNoCase((String *)0x10280040,"@ ");
                      if (iVar5 == 0) {
                        iVar5 = str_EqualsNoCase((String *)0x10280040,"THEN ");
                        if (iVar5 != 0) {
                          bVar1 = false;
                          bVar3 = false;
                        }
                      }
                      else {
                        str_Assign((String *)0x10280040,CONCAT22(uVar6,(int)param_1 + 0x18));
                        str_AssignCStr((String *)0x10280040," ");
                      }
                      goto LAB_1010_e84e;
                    }
                    goto LAB_1010_e757;
                  }
                  goto LAB_1010_e73f;
                }
                uVar7 = uVar7 | 0x20;
              }
              else {
                uVar7 = uVar7 | 0x10;
              }
              bVar2 = true;
              goto LAB_1010_e70f;
            }
            pcVar8 = "100 > ";
            goto LAB_1010_e6e5;
          }
          uVar7 = (uVar7 | 4) ^ 8;
        }
        else {
LAB_1010_e667:
          uVar7 = uVar7 | 4;
        }
        bVar3 = true;
        bVar1 = false;
        bVar2 = false;
      }
LAB_1010_e84e:
      if (bVar1) {
        if (bVar2) {
          str_Concat(param_2,0x10280040);
          uVar7 = uVar7 | 2;
        }
        else {
          if (bVar3) {
            this = param_4;
          }
          else {
            this = param_3;
          }
          str_Concat(this,0x10280040);
          uVar7 = uVar7 | 1;
        }
      }
    }
    if (cVar4 == '\0') {
      return uVar7;
    }
  } while( true );
}



// ==== 1010:e89a  vetnode_GetName ====

/* [vet] string at +0x18 */

void __stdcall16far vetnode_GetName(VetNode *this)

{
  str_GetData((String *)CONCAT22((int)((ulong)this >> 0x10),&((VetNode *)this)->builtinFn));
  return;
}



// ==== 1010:e8b0  vetnode_GetString1 ====

/* [vet] string at +0x48 */

void __stdcall16far vetnode_GetString1(VetNode *this)

{
  str_GetData((String *)CONCAT22((int)((ulong)this >> 0x10),(VetNode *)this + 2));
  return;
}



// ==== 1010:e8c6  FUN_1010_e8c6 ====

void __stdcall16far FUN_1010_e8c6(undefined4 param_1)

{
  str_GetData((String *)CONCAT22((int)((ulong)param_1 >> 0x10),(String *)((int)param_1 + 0x6c)));
  return;
}



// ==== 1010:e8dc  vetnode_AppendName ====

/* [vet]  */

void __stdcall16far vetnode_AppendName(VetNode *this,char *param_2,undefined4 param_3)

{
  undefined2 in_stack_0000000a;
  
  str_AppendCStr((String *)CONCAT22((int)((ulong)this >> 0x10),&((VetNode *)this)->builtinFn),
                 _param_2);
  return;
}



// ==== 1010:e8f6  vep_TrimLine ====

/* [vep] skips control chars in line buffer +0xc4 */

undefined2 __stdcall16far vep_TrimLine(undefined4 param_1)

{
  char cVar1;
  char *pcVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined2 unaff_SS;
  undefined2 uVar8;
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  iVar3 = 0;
  cVar1 = *(char *)(iVar7 + 0xc4);
  while ((cVar1 != '\0' && (*(char *)(iVar7 + 0xc4 + iVar3) < ' '))) {
    iVar3 = iVar3 + 1;
    cVar1 = *(char *)(iVar7 + 0xc4 + iVar3);
  }
  if ((*(char *)(iVar7 + 0xc4 + iVar3) != '\0') &&
     (iVar4 = iVar3 + 1, *(char *)(iVar7 + 0xc4 + iVar3) == '@')) {
    iVar3 = iVar7 + 0xc4;
    cVar1 = *(char *)(iVar3 + iVar4);
    while ((cVar1 != '\0' && (*(char *)(iVar3 + iVar4) < ' '))) {
      iVar4 = iVar4 + 1;
      cVar1 = *(char *)(iVar3 + iVar4);
    }
    iVar5 = iVar4;
    if (*(char *)(iVar3 + iVar4) != '\0') {
      do {
        iVar3 = iVar7 + 0xc4;
        iVar6 = iVar5;
        if ((*(char *)(iVar3 + iVar5) == '\0') || (*(char *)(iVar3 + iVar5) < '!')) {
          do {
            if (*(char *)(iVar7 + 0xc4 + iVar6) == '\0') {
              iVar3 = 0;
              while (iVar4 < iVar5) {
                cVar1 = *(char *)(iVar7 + 0xc4 + iVar4);
                iVar4 = iVar4 + 1;
                if ((*(byte *)(cVar1 + 0xa87) & 2) != 0) {
                  cVar1 = cVar1 + -0x20;
                }
                *(char *)(iVar7 + iVar3 + 0xc4) = cVar1;
                iVar3 = iVar3 + 1;
              }
              *(undefined1 *)(iVar7 + iVar3 + 0xc4) = 0;
              return 1;
            }
            pcVar2 = (char *)(iVar7 + 0xc4 + iVar6);
            iVar6 = iVar6 + 1;
          } while (*pcVar2 < '!');
          return 0;
        }
        cVar1 = *(char *)(iVar3 + iVar5);
        iVar5 = iVar5 + 1;
      } while ((((*(byte *)(cVar1 + 0xa87) & 7) != 0) || (cVar1 == '_')) || (cVar1 == '.'));
    }
  }
  return 0;
}



// ==== 1010:e9d6  vep_ParseHeader ====

/* [vep] AUTHOR:/START: (source compiler) */

void __stdcall16far vep_ParseHeader(undefined4 param_1)

{
  byte *pbVar1;
  char *pcVar2;
  byte *pbVar3;
  char cVar4;
  int iVar5;
  uint uVar6;
  char *pcVar7;
  byte *pbVar8;
  int iVar9;
  char *pcVar10;
  byte *pbVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  bool bVar13;
  bool bVar14;
  byte local_106 [256];
  int local_6;
  int local_4;
  
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  iVar9 = 0;
  local_6 = 0;
  if (*(char *)(iVar5 + 0xc4) != '\0') {
    pbVar8 = local_106;
    do {
      if (*(char *)(iVar5 + 0xc4 + iVar9) < '!') break;
      *pbVar8 = *(byte *)(iVar5 + 0xc4 + iVar9);
      pbVar8 = pbVar8 + 1;
      iVar9 = iVar9 + 1;
    } while (*(char *)(iVar5 + 0xc4 + iVar9) != '\0');
  }
  local_106[iVar9] = 0;
  pbVar8 = local_106;
  local_4 = iVar9;
  while (local_106[0] != 0) {
    if ((*(byte *)((char)*pbVar8 + 0xa87) & 2) != 0) {
      *pbVar8 = *pbVar8 - 0x20;
    }
    pbVar8 = pbVar8 + 1;
    local_106[0] = *pbVar8;
  }
  pcVar10 = (char *)0x7c4e;
  pbVar8 = local_106;
  uVar6 = 0xffff;
  iVar9 = 0;
  do {
    if (uVar6 == 0) break;
    uVar6 = uVar6 - 1;
    pcVar2 = pcVar10;
    pcVar10 = pcVar10 + 1;
  } while (*pcVar2 != '\0');
  pcVar7 = (char *)~uVar6;
  bVar13 = pcVar10 < pcVar7;
  pbVar11 = (byte *)(pcVar10 + -(int)pcVar7);
  bVar14 = pbVar11 == (byte *)0x0;
  do {
    if (pcVar7 == (char *)0x0) break;
    pcVar7 = pcVar7 + -1;
    pbVar3 = pbVar11;
    pbVar11 = pbVar11 + 1;
    pbVar1 = pbVar8;
    pbVar8 = pbVar8 + 1;
    bVar13 = *pbVar1 < *pbVar3;
    bVar14 = *pbVar1 == *pbVar3;
  } while (bVar14);
  if (!bVar14) {
    iVar9 = (1 - (uint)bVar13) - (uint)(bVar13 != 0);
  }
  if (iVar9 == 0) {
    local_6 = 0x80;
  }
  else {
    pcVar10 = (char *)0x7c54;
    pbVar8 = local_106;
    uVar6 = 0xffff;
    iVar9 = 0;
    do {
      if (uVar6 == 0) break;
      uVar6 = uVar6 - 1;
      pcVar2 = pcVar10;
      pcVar10 = pcVar10 + 1;
    } while (*pcVar2 != '\0');
    pcVar7 = (char *)~uVar6;
    bVar13 = pcVar10 < pcVar7;
    pbVar11 = (byte *)(pcVar10 + -(int)pcVar7);
    bVar14 = pbVar11 == (byte *)0x0;
    do {
      if (pcVar7 == (char *)0x0) break;
      pcVar7 = pcVar7 + -1;
      pbVar3 = pbVar11;
      pbVar11 = pbVar11 + 1;
      pbVar1 = pbVar8;
      pbVar8 = pbVar8 + 1;
      bVar13 = *pbVar1 < *pbVar3;
      bVar14 = *pbVar1 == *pbVar3;
    } while (bVar14);
    if (!bVar14) {
      iVar9 = (1 - (uint)bVar13) - (uint)(bVar13 != 0);
    }
    if (iVar9 == 0) {
      local_6 = 2;
    }
    else {
      pcVar10 = (char *)0x7c5a;
      pbVar8 = local_106;
      uVar6 = 0xffff;
      iVar9 = 0;
      do {
        if (uVar6 == 0) break;
        uVar6 = uVar6 - 1;
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 1;
      } while (*pcVar2 != '\0');
      pcVar7 = (char *)~uVar6;
      bVar13 = pcVar10 < pcVar7;
      pbVar11 = (byte *)(pcVar10 + -(int)pcVar7);
      bVar14 = pbVar11 == (byte *)0x0;
      do {
        if (pcVar7 == (char *)0x0) break;
        pcVar7 = pcVar7 + -1;
        pbVar3 = pbVar11;
        pbVar11 = pbVar11 + 1;
        pbVar1 = pbVar8;
        pbVar8 = pbVar8 + 1;
        bVar13 = *pbVar1 < *pbVar3;
        bVar14 = *pbVar1 == *pbVar3;
      } while (bVar14);
      if (!bVar14) {
        iVar9 = (1 - (uint)bVar13) - (uint)(bVar13 != 0);
      }
      if (iVar9 == 0) {
        local_6 = 4;
      }
      else {
        pcVar10 = (char *)0x7c60;
        pbVar8 = local_106;
        uVar6 = 0xffff;
        iVar9 = 0;
        do {
          if (uVar6 == 0) break;
          uVar6 = uVar6 - 1;
          pcVar2 = pcVar10;
          pcVar10 = pcVar10 + 1;
        } while (*pcVar2 != '\0');
        pcVar7 = (char *)~uVar6;
        bVar13 = pcVar10 < pcVar7;
        pbVar11 = (byte *)(pcVar10 + -(int)pcVar7);
        bVar14 = pbVar11 == (byte *)0x0;
        do {
          if (pcVar7 == (char *)0x0) break;
          pcVar7 = pcVar7 + -1;
          pbVar3 = pbVar11;
          pbVar11 = pbVar11 + 1;
          pbVar1 = pbVar8;
          pbVar8 = pbVar8 + 1;
          bVar13 = *pbVar1 < *pbVar3;
          bVar14 = *pbVar1 == *pbVar3;
        } while (bVar14);
        if (!bVar14) {
          iVar9 = (1 - (uint)bVar13) - (uint)(bVar13 != 0);
        }
        if (iVar9 == 0) {
          local_6 = 8;
        }
        else {
          pcVar10 = (char *)0x7c66;
          pbVar8 = local_106;
          uVar6 = 0xffff;
          iVar9 = 0;
          do {
            if (uVar6 == 0) break;
            uVar6 = uVar6 - 1;
            pcVar2 = pcVar10;
            pcVar10 = pcVar10 + 1;
          } while (*pcVar2 != '\0');
          pcVar7 = (char *)~uVar6;
          bVar13 = pcVar10 < pcVar7;
          pbVar11 = (byte *)(pcVar10 + -(int)pcVar7);
          bVar14 = pbVar11 == (byte *)0x0;
          do {
            if (pcVar7 == (char *)0x0) break;
            pcVar7 = pcVar7 + -1;
            pbVar3 = pbVar11;
            pbVar11 = pbVar11 + 1;
            pbVar1 = pbVar8;
            pbVar8 = pbVar8 + 1;
            bVar13 = *pbVar1 < *pbVar3;
            bVar14 = *pbVar1 == *pbVar3;
          } while (bVar14);
          if (!bVar14) {
            iVar9 = (1 - (uint)bVar13) - (uint)(bVar13 != 0);
          }
          if (iVar9 == 0) {
            local_6 = 0x20;
          }
          else {
            pcVar10 = (char *)0x7c6c;
            pbVar8 = local_106;
            uVar6 = 0xffff;
            iVar9 = 0;
            do {
              if (uVar6 == 0) break;
              uVar6 = uVar6 - 1;
              pcVar2 = pcVar10;
              pcVar10 = pcVar10 + 1;
            } while (*pcVar2 != '\0');
            pcVar7 = (char *)~uVar6;
            bVar13 = pcVar10 < pcVar7;
            pbVar11 = (byte *)(pcVar10 + -(int)pcVar7);
            bVar14 = pbVar11 == (byte *)0x0;
            do {
              if (pcVar7 == (char *)0x0) break;
              pcVar7 = pcVar7 + -1;
              pbVar3 = pbVar11;
              pbVar11 = pbVar11 + 1;
              pbVar1 = pbVar8;
              pbVar8 = pbVar8 + 1;
              bVar13 = *pbVar1 < *pbVar3;
              bVar14 = *pbVar1 == *pbVar3;
            } while (bVar14);
            if (!bVar14) {
              iVar9 = (1 - (uint)bVar13) - (uint)(bVar13 != 0);
            }
            if (iVar9 == 0) {
              local_6 = 0x40;
            }
            else {
              pcVar10 = (char *)0x7c74;
              pbVar8 = local_106;
              uVar6 = 0xffff;
              iVar9 = 0;
              do {
                if (uVar6 == 0) break;
                uVar6 = uVar6 - 1;
                pcVar2 = pcVar10;
                pcVar10 = pcVar10 + 1;
              } while (*pcVar2 != '\0');
              pcVar7 = (char *)~uVar6;
              bVar13 = pcVar10 < pcVar7;
              pbVar11 = (byte *)(pcVar10 + -(int)pcVar7);
              bVar14 = pbVar11 == (byte *)0x0;
              do {
                if (pcVar7 == (char *)0x0) break;
                pcVar7 = pcVar7 + -1;
                pbVar3 = pbVar11;
                pbVar11 = pbVar11 + 1;
                pbVar1 = pbVar8;
                pbVar8 = pbVar8 + 1;
                bVar13 = *pbVar1 < *pbVar3;
                bVar14 = *pbVar1 == *pbVar3;
              } while (bVar14);
              if (!bVar14) {
                iVar9 = (1 - (uint)bVar13) - (uint)(bVar13 != 0);
              }
              if (iVar9 == 0) {
                local_6 = 0x81;
              }
              else {
                pcVar10 = (char *)0x7c7a;
                pbVar8 = local_106;
                uVar6 = 0xffff;
                iVar9 = 0;
                do {
                  if (uVar6 == 0) break;
                  uVar6 = uVar6 - 1;
                  pcVar2 = pcVar10;
                  pcVar10 = pcVar10 + 1;
                } while (*pcVar2 != '\0');
                pcVar7 = (char *)~uVar6;
                bVar13 = pcVar10 < pcVar7;
                pbVar11 = (byte *)(pcVar10 + -(int)pcVar7);
                bVar14 = pbVar11 == (byte *)0x0;
                do {
                  if (pcVar7 == (char *)0x0) break;
                  pcVar7 = pcVar7 + -1;
                  pbVar3 = pbVar11;
                  pbVar11 = pbVar11 + 1;
                  pbVar1 = pbVar8;
                  pbVar8 = pbVar8 + 1;
                  bVar13 = *pbVar1 < *pbVar3;
                  bVar14 = *pbVar1 == *pbVar3;
                } while (bVar14);
                if (!bVar14) {
                  iVar9 = (1 - (uint)bVar13) - (uint)(bVar13 != 0);
                }
                if (iVar9 == 0) {
                  local_6 = 0x82;
                }
              }
            }
          }
        }
      }
    }
  }
  if (local_6 != 0) {
    *(int *)(iVar5 + 0xba) = local_6;
    if (*(char *)(iVar5 + 0xc4 + local_4) != '\0') {
      do {
        if (' ' < *(char *)(iVar5 + 0xc4 + local_4)) break;
        local_4 = local_4 + 1;
      } while (*(char *)(iVar5 + 0xc4 + local_4) != '\0');
    }
    iVar9 = 0;
    cVar4 = *(char *)(iVar5 + 0xc4 + local_4);
    while (cVar4 != '\0') {
      *(undefined1 *)(iVar5 + iVar9 + 0xc4) = *(undefined1 *)(iVar5 + 0xc4 + local_4);
      iVar9 = iVar9 + 1;
      local_4 = local_4 + 1;
      cVar4 = *(char *)(iVar5 + 0xc4 + local_4);
    }
    *(undefined1 *)(iVar5 + iVar9 + 0xc4) = 0;
  }
  return;
}



// ==== 1010:ec4a  vep_ReadSourceLine ====

/* [vep] istream_getline */

bool __stdcall16far vep_ReadSourceLine(int param_1,undefined2 param_2,undefined4 param_3)

{
  int *piVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  undefined4 *puVar5;
  int local_4;
  
  piVar1 = (int *)((int)param_3 + 4);
  *piVar1 = *piVar1 + 1;
  puVar5 = (undefined4 *)istream_getline(param_3,0x100000a,param_1 + 0xc4,param_2);
  iVar4 = (int)((ulong)puVar5 >> 0x10);
  iVar3 = (int)(undefined4 *)puVar5 + *(int *)((int)*puVar5 + 2);
  if ((*(byte *)(iVar3 + 8) & 6) != 0) {
    iVar3 = 0;
    iVar4 = 0;
  }
  if (iVar4 == 0 && iVar3 == 0) {
    *(undefined2 *)(param_1 + 0xc0) = 1;
  }
  else {
    *(undefined2 *)(param_1 + 0xc0) = 0;
  }
  if (*(int *)(param_1 + 0xc0) == 0) {
    iVar3 = 0;
    cVar2 = *(char *)(param_1 + 0xc4);
    while (cVar2 != '\0') {
      iVar3 = iVar3 + 1;
      cVar2 = *(char *)(param_1 + 0xc4 + iVar3);
    }
    if (0 < iVar3) {
      do {
        if ('\x1f' < *(char *)(param_1 + iVar3 + 0xc3)) break;
        iVar3 = iVar3 + -1;
      } while (0 < iVar3);
    }
    *(undefined1 *)(param_1 + iVar3 + 0xc4) = 0;
    iVar4 = vep_TrimLine(param_1,param_2);
    if (iVar4 == 0) {
      if (*(int *)(param_1 + 0xba) == 1) {
        *(undefined2 *)(param_1 + 0xba) = 0x10;
      }
      local_4 = 0;
      if (iVar3 < 1) {
        local_4 = 0;
      }
      else {
        do {
          if (' ' < *(char *)(param_1 + 0xc4 + local_4)) break;
          local_4 = local_4 + 1;
        } while (local_4 < iVar3);
      }
      iVar3 = 0;
      if (*(char *)(param_1 + 0xc4 + local_4) != '\0') {
        iVar3 = 0;
        do {
          *(undefined1 *)(param_1 + iVar3 + 0xc4) = *(undefined1 *)(param_1 + 0xc4 + local_4);
          iVar3 = iVar3 + 1;
          local_4 = local_4 + 1;
        } while (*(char *)(param_1 + 0xc4 + local_4) != '\0');
      }
      *(undefined1 *)(param_1 + iVar3 + 0xc4) = 0;
      if (*(char *)(param_1 + 0xc4) == '\0') {
        *(undefined2 *)(param_1 + 0xba) = 0x10;
      }
      else {
        vep_ParseHeader(param_1,param_2);
      }
    }
    else {
      *(undefined2 *)(param_1 + 0xba) = 1;
    }
  }
  return *(int *)(param_1 + 0xc0) == 0;
}


