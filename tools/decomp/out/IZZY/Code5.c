// Decompiled by Ghidra from IZZY.EXE, block Code5

// ==== 1020:0000  anim_UpdateMotion ====

/* [anim] dx/dy motion with x87 (inferred) */

undefined2 __stdcall16far anim_UpdateMotion(Stage *stage,int param_2)

{
  double dVar1;
  double dVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int iVar6;
  Stage *pSVar7;
  short *psVar8;
  undefined2 uVar9;
  longdouble lVar10;
  undefined4 local_4a;
  undefined4 uStack_46;
  double local_42;
  undefined8 local_32;
  undefined4 local_1a;
  undefined4 uStack_16;
  
                    /* Segment:    5
                       Offset:     00039000
                       Length:     1aa4
                       Min Alloc:  1aa4
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  uVar9 = (undefined2)((ulong)stage >> 0x10);
  pSVar7 = (Stage *)stage;
  if (pSVar7->initialized == 0) {
    return 0;
  }
  if ((*(byte *)((int)pSVar7->slotFlags + param_2 * 2 + 1) & 0x10) == 0) {
    iVar6 = (int)(pSVar7->posX[param_2] >> 10);
    psVar8 = pSVar7->dirtyRect + param_2 * 2 + -0x224;
    psVar8[0x2a94] = iVar6;
    psVar8[0x2a95] = iVar6 >> 0xf;
    iVar6 = (int)(pSVar7->posY[param_2] >> 10);
    psVar8[0x2b64] = iVar6;
    psVar8[0x2b65] = iVar6 >> 0xf;
    uVar4 = (undefined2)pSVar7->d_56c8[param_2 + 0x68];
    iVar6 = *(int *)((int)pSVar7->d_56c8 + param_2 * 4 + 0x1a2);
  }
  else {
    if (pSVar7->f_04cc == 0) {
      iVar6 = param_2 * 4;
      local_42 = ((double)pSVar7->posY[param_2] - *(double *)&pSVar7->f_048c) /
                 (*(double *)&pSVar7->f_04a4 - *(double *)&pSVar7->f_048c);
      dVar1 = 1.0 - local_42;
      dVar2 = *(double *)&pSVar7->f_0494 * local_42 + *(double *)&pSVar7->f_047c * dVar1;
      local_32 = (*(double *)&pSVar7->f_049c * local_42 + *(double *)&pSVar7->f_0484 * dVar1) -
                 dVar2;
      if (local_32 == 0.0) {
        local_32 = (double)CONCAT44(DAT_1030_113a,DAT_1030_1136);
      }
      else {
        local_32 = ((double)pSVar7->posX[param_2] - dVar2) / local_32;
      }
      if (pSVar7->f_04ce != 0) {
        lVar10 = (longdouble)
                 ((*(double *)&pSVar7->f_04c4 - *(double *)&pSVar7->f_04b4) * dVar1 +
                 *(double *)&pSVar7->f_04b4);
        crt_fp_thunk_b();
        local_42 = 1.0 - (double)((lVar10 - (longdouble)*(double *)&pSVar7->f_04ac) /
                                 ((longdouble)*(double *)&pSVar7->f_04bc -
                                 (longdouble)*(double *)&pSVar7->f_04ac));
      }
      local_32 = *(double *)&pSVar7->f_046c * local_32;
      local_42 = *(double *)&pSVar7->f_0474 * local_42;
      local_4a = SUB84(local_32,0);
      *(undefined4 *)(pSVar7->w_5ba8 + param_2 * 4) = local_4a;
      uStack_46 = (undefined4)((qword)local_32 >> 0x20);
      *(undefined4 *)(pSVar7->w_5ba8 + param_2 * 4 + 2) = uStack_46;
      local_1a = SUB84(local_42,0);
      *(undefined4 *)(pSVar7->w_5ee8 + param_2 * 4) = local_1a;
      uStack_16 = (undefined4)((qword)local_42 >> 0x20);
      *(undefined4 *)(pSVar7->w_5ee8 + param_2 * 4 + 2) = uStack_16;
      uVar4 = uVar9;
      uVar5 = _ftol();
      *(undefined2 *)(pSVar7->d_5528 + param_2) = uVar5;
      *(undefined2 *)((int)pSVar7->d_5528 + iVar6 + 2) = uVar4;
      uVar5 = _ftol();
      *(undefined2 *)(pSVar7->d_56c8 + param_2) = uVar5;
      *(undefined2 *)((int)pSVar7->d_56c8 + iVar6 + 2) = uVar4;
      uVar5 = _ftol();
      *(undefined2 *)(pSVar7->scale + param_2) = uVar5;
      *(undefined2 *)((int)pSVar7->scale + iVar6 + 2) = uVar4;
      return 1;
    }
    iVar6 = (int)(pSVar7->posX[param_2] >> 10);
    psVar8 = pSVar7->dirtyRect + param_2 * 2 + -0x224;
    psVar8[0x2a94] = iVar6;
    psVar8[0x2a95] = iVar6 >> 0xf;
    iVar3 = (int)(pSVar7->posY[param_2] >> 10);
    iVar6 = iVar3 >> 0xf;
    psVar8[0x2b64] = iVar3;
    psVar8[0x2b65] = iVar6;
    uVar4 = _ftol();
  }
  psVar8[0x35f4] = uVar4;
  psVar8[0x35f5] = iVar6;
  return 1;
}



// ==== 1020:0346  anim_UpdatePath ====

/* [anim] (inferred) */

undefined2 __stdcall16far anim_UpdatePath(Stage *stage,int param_2)

{
  long lVar1;
  double dVar2;
  undefined2 uVar3;
  int iVar4;
  Stage *pSVar5;
  undefined2 uVar6;
  undefined4 local_5a;
  undefined2 uStack_4e;
  undefined8 local_4a;
  undefined8 local_42;
  undefined4 local_12;
  undefined2 local_e;
  int local_c;
  undefined4 local_a;
  undefined4 local_6;
  
  local_e = 0xffff;
  uVar6 = (undefined2)((ulong)stage >> 0x10);
  pSVar5 = (Stage *)stage;
  iVar4 = (*(int *)((int)&pSVar5->now + 2) - pSVar5->d_8e08[param_2] /*wrap 0x8e0a: +2 bytes into element, i.e. HIWORD16*/) -
          (uint)(*(uint *)&pSVar5->now < (uint)pSVar5->d_8e08[param_2] /*wrap 0x8e08*/);
  local_12 = CONCAT22(iVar4,*(uint *)&pSVar5->now - pSVar5->d_8e08[param_2] /*wrap 0x8e08*/);
  if (-1 < iVar4) {
    lVar1 = *(long *)(pSVar5->d_8fa8 + param_2 /*wrap 0x8fa8: &d_8fa8[param_2]*/);
    uStack_4e = (undefined2)((ulong)lVar1 >> 0x10);
    if (local_12 < lVar1) {
      dVar2 = (double)local_12 / (double)lVar1;
      local_42 = dVar2 * (double)*(long *)(pSVar5->d_89f8 + param_2 /*wrap 0x89f8: &d_89f8[param_2]*/) +
                 (1.0 - dVar2) * (double)*(long *)(pSVar5->d_85e8 + param_2 /*wrap 0x85e8: &d_85e8[param_2]*/);
      uVar3 = _ftol();
      local_6 = CONCAT22(uStack_4e,uVar3);
      local_4a = dVar2 * (double)*(long *)(pSVar5->d_8b98 + param_2 /*wrap 0x8b98: &d_8b98[param_2]*/) +
                 (1.0 - dVar2) * (double)*(long *)(pSVar5->d_8788 + param_2 /*wrap 0x8788: &d_8788[param_2]*/);
      uVar3 = _ftol();
      local_a = CONCAT22(uStack_4e,uVar3);
      _ftol();
      local_c = _ftol();
      goto LAB_1020_0501;
    }
  }
  local_6 = *(long *)(pSVar5->d_89f8 + param_2 /*wrap 0x89f8: &d_89f8[param_2]*/);
  local_a = *(long *)(pSVar5->d_8b98 + param_2 /*wrap 0x8b98: &d_8b98[param_2]*/);
  local_c = pSVar5->w_8d38[param_2] /*wrap 0x8d38*/;
  local_42 = (double)CONCAT22(pSVar5->d_89f8[param_2] /*wrap 0x89fa: +2 bytes into element, i.e. HIWORD16*/,(int)local_6);
  local_5a = CONCAT22(pSVar5->d_8b98[param_2] /*wrap 0x8b9a: +2 bytes into element, i.e. HIWORD16*/,(int)local_a);
  local_4a = (double)local_5a;
  pSVar5->slotFlags[param_2] = pSVar5->slotFlags[param_2] & 0xbfff;
LAB_1020_0501:
  if (((pSVar5->d_5528[param_2] != local_6) || (pSVar5->d_56c8[param_2] != local_a)) ||
     (pSVar5->slotW5458[param_2] != local_c)) {
    *(undefined4 *)(pSVar5->w_5ba8 + param_2 * 4) = (undefined4)local_42;
    *(undefined4 *)(pSVar5->w_5ba8 + param_2 * 4 + 2) = local_42._4_4_;
    *(undefined4 *)(pSVar5->w_5ee8 + param_2 * 4) = (undefined4)local_4a;
    *(undefined4 *)(pSVar5->w_5ee8 + param_2 * 4 + 2) = local_4a._4_4_;
    pSVar5->d_5528[param_2] = local_6;
    pSVar5->d_56c8[param_2] = local_a;
    pSVar5->slotW5458[param_2] = local_c;
    local_e = 1;
  }
  return local_e;
}



// ==== 1020:0596  anim_NextFrame ====

/* [anim] next non-empty frame */

int __stdcall16far anim_NextFrame(Stage *stage,int param_2,int param_3)

{
  uint *puVar1;
  int iVar2;
  uint uVar3;
  Stage *pSVar4;
  undefined2 uVar5;
  int local_a;
  int local_6;
  
  uVar5 = (undefined2)((ulong)stage >> 0x10);
  pSVar4 = (Stage *)stage;
  iVar2 = pSVar4->seq[param_3] /*wrap 0x9488*/;
  local_6 = 0;
  if (iVar2 != 0) {
    if (pSVar4->lastSeq[param_3] /*wrap 0x9a38*/ == iVar2) {
      local_6 = param_2;
      do {
        local_6 = local_6 + 1;
        if ((local_6 < 0) || (pSVar4->nFrames[param_3] /*wrap 0x93b8*/ <= local_6)) {
          local_6 = 0;
        }
        else if (iVar2 == 0) {
          local_a = 0;
        }
        else {
          uVar3 = (pSVar4->dir[param_3] /*wrap 0x9558*/ * pSVar4->nSeq[param_3] /*wrap 0x9148*/ +
                  pSVar4->seq[param_3] /*wrap 0x9488*/) * pSVar4->nFrames[param_3] /*wrap 0x93b8*/ +
                  local_6;
          puVar1 = (uint *)(pSVar4->tblFrame + param_3 /*wrap 0xa0b8: &tblFrame[param_3]*/);
          local_a = *(int *)(uVar3 * 2 + *puVar1);
          if ((local_a < 0) || (pSVar4->nCels[param_3] /*wrap 0x92e8*/ <= local_a)) {
            local_a = 0;
          }
        }
      } while ((local_a == 0) && (local_6 != 0));
    }
    else {
      pSVar4->lastSeq[param_3] /*wrap 0x9a38*/ = iVar2;
      local_6 = 0;
    }
  }
  return local_6;
}



// ==== 1020:069c  anim_Step ====

/* [anim] frame/sequence/direction/delay/motion */

undefined2 __stdcall16far anim_Step(Stage *stage,int slot,int param_3)

{
  uint *puVar1;
  short sVar2;
  int iVar3;
  long lVar4;
  bool bVar5;
  bool bVar6;
  bool bVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  long lVar11;
  int iVar12;
  long *plVar13;
  bool bVar14;
  uint local_62;
  int iStack_60;
  undefined4 local_4a;
  short *local_42;
  undefined2 uStack_40;
  short *local_3e;
  undefined2 uStack_3c;
  short *local_3a;
  undefined2 uStack_38;
  short *local_34;
  undefined2 uStack_32;
  short *local_20;
  undefined2 uStack_1e;
  undefined2 local_16;
  uint local_12;
  undefined4 local_10;
  int local_c;
  undefined4 local_a;
  int iStack_4;
  
  if (((((Stage *)stage)->initialized == 0) || (slot < 0)) || (0x67 < slot)) {
    return 0;
  }
  iVar3 = slot * 2;
  if ((((Stage *)stage)->slotFlags[slot] & 4) == 0) {
    return 0xffff;
  }
  bVar7 = false;
  bVar6 = false;
  bVar5 = false;
  local_16 = 0xffff;
  local_c = ((Stage *)stage)->frame[slot] /*wrap 0x9628*/;
  _local_20 = (int *)CONCAT22(stage._2_2_,((Stage *)stage)->seq + slot /*wrap 0x9488: &seq[slot]*/);
  if (((Stage *)stage)->seq[slot] /*wrap 0x9488*/ == 0) {
    local_12 = 0;
  }
  else {
    uVar9 = ((Stage *)stage)->tblFrame[slot] /*wrap 0xa0b8*/;
    uVar8 = (((Stage *)stage)->dir[slot] /*wrap 0x9558*/ *
             ((Stage *)stage)->nSeq[slot] /*wrap 0x9148*/ + *_local_20) *
            ((Stage *)stage)->nFrames[slot] /*wrap 0x93b8*/ + local_c;
    local_12 = *(uint *)(uVar8 * 2 + uVar9);
    if (((int)local_12 < 0) || (((Stage *)stage)->nCels[slot] /*wrap 0x92e8*/ <= (int)local_12)) {
      local_12 = 0;
    }
  }
  if ((local_12 == 0) && (*_local_20 != 0)) {
    local_c = anim_NextFrame(stage,local_c,slot);
    if (*_local_20 == 0) {
      local_12 = 0;
    }
    else {
      uVar9 = ((Stage *)stage)->tblFrame[slot] /*wrap 0xa0b8*/;
      uVar8 = (((Stage *)stage)->dir[slot] /*wrap 0x9558*/ *
               ((Stage *)stage)->nSeq[slot] /*wrap 0x9148*/ + *_local_20) *
              ((Stage *)stage)->nFrames[slot] /*wrap 0x93b8*/ + local_c;
      local_12 = *(uint *)(uVar8 * 2 + uVar9);
      if (((int)local_12 < 0) || (((Stage *)stage)->nCels[slot] /*wrap 0x92e8*/ <= (int)local_12)) {
        local_12 = 0;
      }
    }
  }
  if (*_local_20 == 0) {
    local_10 = 0;
  }
  else {
    uVar9 = ((Stage *)stage)->tblDelay[slot] /*wrap 0x9f18*/;
    uVar8 = *_local_20 * ((Stage *)stage)->nFrames[slot] /*wrap 0x93b8*/ + local_c;
    local_10 = (long)*(int *)(uVar8 * 2 + uVar9);
  }
  if ((*(byte *)((int)((Stage *)stage)->slotFlags + iVar3 + 1) & 0x80) == 0) {
    if (local_10 < 1) {
      bVar14 = false;
    }
    else {
      bVar14 = true;
    }
  }
  else {
    bVar14 = (*(byte *)((int)((Stage *)stage)->slotFlags + iVar3 + 1) & 0x40) != 0;
  }
  if (bVar14) {
    _local_34 = (uint *)CONCAT22(stage._2_2_,((Stage *)stage)->nextFrameTime + slot /*wrap 0x9898: &nextFrameTime[slot]*/);
    _local_3a = (int *)CONCAT22(stage._2_2_,((Stage *)stage)->nFrames + slot /*wrap 0x93b8: &nFrames[slot]*/);
    _local_3e = (uint *)CONCAT22(stage._2_2_,((Stage *)stage)->tblDx + slot /*wrap 0xa258: &tblDx[slot]*/);
    do {
      if ((int)((*(int *)((int)&((Stage *)stage)->now + 2) -
                ((Stage *)stage)->nextFrameTime[slot] /*wrap 0x989a: +2 bytes into element, i.e. HIWORD16*/) -
               (uint)(*(uint *)&((Stage *)stage)->now < *_local_34)) < 0) {
        bVar14 = false;
      }
      else {
        if (0 < local_10) {
          local_c = anim_NextFrame(stage,local_c,slot);
          if (*_local_20 == 0) {
            local_12 = 0;
          }
          else {
            _local_42 = (uint *)CONCAT22(stage._2_2_,
                                         ((Stage *)stage)->tblFrame + slot /*wrap 0xa0b8: &tblFrame[slot]*/);
            uVar9 = (((Stage *)stage)->dir[slot] /*wrap 0x9558*/ *
                     ((Stage *)stage)->nSeq[slot] /*wrap 0x9148*/ + *_local_20) * *_local_3a +
                    local_c;
            local_12 = *(uint *)(uVar9 * 2 + *_local_42);
            if (((int)local_12 < 0) ||
               (((Stage *)stage)->nCels[slot] /*wrap 0x92e8*/ <= (int)local_12)) {
              local_12 = 0;
            }
          }
          if (*_local_20 == 0) {
            local_10 = 0;
          }
          else {
            uVar9 = *_local_20 * *_local_3a + local_c;
            local_10 = (long)*(int *)(uVar9 * 2 + ((Stage *)stage)->tblDelay[slot] /*wrap 0x9f18*/);
          }
        }
        if ((*(byte *)((int)((Stage *)stage)->slotFlags + iVar3 + 1) & 0x40) != 0) {
          if ((*(byte *)((int)((Stage *)stage)->slotFlags + iVar3 + 1) & 0x20) == 0) {
            plVar13 = ((Stage *)stage)->scale + slot;
            uVar9 = local_12 * 2;
            iVar10 = ((int)local_12 >> 0xf) * 2 + (uint)CARRY2(local_12,local_12);
            local_4a = CONCAT22(*(undefined2 *)((int)plVar13 + 2),(int)*plVar13);
            lVar11 = (long)*(int *)(uVar9 + *_local_3e) * *plVar13;
            local_4a = *(int *)(uVar9 + ((Stage *)stage)->tblDy[slot] /*wrap 0xa3f8*/) * local_4a;
            if ((lVar11 != 0) || (local_4a != 0)) {
              ((Stage *)stage)->posX[slot] = ((Stage *)stage)->posX[slot] + lVar11;
              ((Stage *)stage)->posY[slot] = ((Stage *)stage)->posY[slot] + local_4a;
              bVar6 = true;
            }
          }
          else {
            iVar10 = anim_UpdatePath(stage,slot);
            if (iVar10 == 1) {
              bVar5 = true;
            }
          }
        }
        bVar14 = 0 < local_10;
        if (bVar14) {
          iVar10 = *_local_34 + (uint)local_10;
          iVar12 = ((Stage *)stage)->nextFrameTime[slot] /*wrap 0x989a: +2 bytes into element, i.e. HIWORD16*/ + local_10._2_2_ +
                   (uint)CARRY2(*_local_34,(uint)local_10);
        }
        else {
          if ((*(byte *)((int)((Stage *)stage)->slotFlags + iVar3 + 1) & 0x80) == 0) {
            sVar2 = *(short *)((int)&((Stage *)stage)->now + 2);
            ((Stage *)stage)->nextFrameTime[slot] /*wrap 0x9898*/ = (short)((Stage *)stage)->now;
            ((Stage *)stage)->nextFrameTime[slot] /*wrap 0x989a: +2 bytes into element, i.e. HIWORD16*/ = sVar2;
            goto LAB_1020_0bdc;
          }
          iVar10 = *_local_34 + 5;
          iVar12 = ((Stage *)stage)->nextFrameTime[slot] /*wrap 0x989a: +2 bytes into element, i.e. HIWORD16*/ + (uint)(0xfffa < *_local_34);
        }
        ((Stage *)stage)->nextFrameTime[slot] /*wrap 0x9898*/ = iVar10;
        ((Stage *)stage)->nextFrameTime[slot] /*wrap 0x989a: +2 bytes into element, i.e. HIWORD16*/ = iVar12;
      }
LAB_1020_0bdc:
    } while (bVar14);
  }
  else {
    sVar2 = *(short *)((int)&((Stage *)stage)->now + 2);
    ((Stage *)stage)->nextFrameTime[slot] /*wrap 0x9898*/ = (short)((Stage *)stage)->now;
    ((Stage *)stage)->nextFrameTime[slot] /*wrap 0x989a: +2 bytes into element, i.e. HIWORD16*/ = sVar2;
  }
  ((Stage *)stage)->frame[slot] /*wrap 0x9628*/ = local_c;
  if (((Stage *)stage)->cel[slot] /*wrap 0x96f8*/ != local_12) {
    ((Stage *)stage)->cel[slot] /*wrap 0x96f8*/ = local_12;
    uVar9 = local_12 * 2;
    iVar10 = ((int)local_12 >> 0xf) * 2 + (uint)CARRY2(local_12,local_12);
    ((Stage *)stage)->celFlags[slot] /*wrap 0x97c8*/ =
         *(short *)(uVar9 + ((Stage *)stage)->tblCelFlags[slot] /*wrap 0xa8d8*/);
    puVar1 = (uint *)(((Stage *)stage)->tblHotY + slot /*wrap 0xa738: &tblHotY[slot]*/);
    iVar3 = *(int *)(uVar9 + *puVar1);
    puVar1 = (uint *)(((Stage *)stage)->tblHotX + slot /*wrap 0xa598: &tblHotX[slot]*/);
    ((Stage *)stage)->celOffsetX[slot] = -*(int *)(uVar9 + *puVar1);
    ((Stage *)stage)->celOffsetY[slot] = -iVar3;
    local_a = (void *)0x0;
    if ((local_12 != 0) &&
       (lVar11 = *(long *)(((Stage *)stage)->celPack + slot /*wrap 0x9bd8: &celPack[slot]*/), lVar11 != 0)) {
      lVar4 = *(long *)(local_12 * 4 + ((Stage *)stage)->tblCelOffset[slot] /*wrap 0xaa78*/);
      iStack_4 = (int)((ulong)lVar4 >> 0x10);
      if (0 < lVar4) {
        local_62 = (uint)lVar11;
        iStack_60 = (int)((ulong)lVar11 >> 0x10);
        local_a = (void *)CONCAT22((iStack_4 + (uint)CARRY2((uint)lVar4,local_62)) * 0x100 +
                                   iStack_60,(void *)((uint)lVar4 + local_62));
      }
    }
    if (((Stage *)stage)->curCelPtr[slot] != local_a) {
      anim_SetCel(stage,local_a,0,slot);
    }
    local_16 = 1;
    ((Stage *)stage)->slotFlags[slot] = ((Stage *)stage)->slotFlags[slot] | 2;
    bVar7 = true;
  }
  if ((bVar5) || (bVar6)) {
    if (bVar5) {
      anim_ApplyScale(stage,slot);
    }
    else if (bVar6) {
      anim_UpdateMotion(stage,slot);
    }
    local_16 = 1;
    ((Stage *)stage)->slotFlags[slot] = ((Stage *)stage)->slotFlags[slot] | 2;
    bVar7 = true;
  }
  if (bVar7) {
    stage_InvalidateSlot(stage,slot);
  }
  return local_16;
}



// ==== 1020:0dd6  stage_ComputeDirtyRects ====

/* [stage]  */

int __stdcall16far stage_ComputeDirtyRects(Stage *stage)

{
  int iVar1;
  int unaff_SI;
  ushort *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  int iVar5;
  undefined2 unaff_CS;
  char *pcVar6;
  char *pcVar7;
  undefined2 unaff_SS;
  undefined1 local_44 [8];
  byte local_3c [4];
  uint local_38;
  undefined1 local_34 [8];
  undefined1 local_2c [8];
  undefined1 local_24 [8];
  int local_1c;
  undefined1 *local_1a;
  int local_18;
  ushort *local_16;
  int local_14;
  int local_12;
  int local_10;
  int local_e;
  ushort *local_c;
  long *plStack_a;
  int iStack_8;
  ushort *local_6;
  int iStack_4;
  
  if (((Stage *)stage)->initialized == 0) {
    return 0;
  }
  local_1c = 1;
  iVar5 = 0;
  plStack_a = (long *)&((Stage *)stage)[-1].field_0x1898;
  iStack_8 = stage._2_2_;
  puVar2 = ((Stage *)stage)->slotFlags;
  iStack_4 = stage._2_2_;
  local_6 = puVar2;
  do {
    if ((*puVar2 & 4) == 0) {
      *(long *)CONCAT22(iStack_8,plStack_a) = ((Stage *)stage)->now;
    }
    else {
      unaff_CS = 0x1020;
      iVar1 = anim_Step(stage,iVar5,unaff_SI);
      if (iVar1 == 1) {
        local_1c = 0;
      }
    }
    if ((*puVar2 & 2) != 0) {
      local_1c = 0;
    }
    plStack_a = plStack_a + 1;
    puVar2 = puVar2 + 1;
    iVar5 = iVar5 + 1;
  } while (iVar5 < 0x65);
  if ((((((Stage *)stage)->f_04f6 != 0) || (((Stage *)stage)->f_04fa != 0)) ||
      (((Stage *)stage)->f_04fc != 0)) ||
     ((((Stage *)stage)->f_04fe != 0 ||
      (((Stage *)stage)->needsFullRedraw != ((Stage *)stage)->f_04f0)))) {
    if (((((Stage *)stage)->slotFlags[0] & 1) != 0) && ((((Stage *)stage)->slotFlags[0] & 8) != 0))
    {
      *(byte *)((Stage *)stage)->slotFlags = (byte)((Stage *)stage)->slotFlags[0] | 2;
    }
    if (((((Stage *)stage)->slotFlags[0x20] & 1) != 0) &&
       ((((Stage *)stage)->slotFlags[0x20] & 8) != 0)) {
      *(byte *)(((Stage *)stage)->slotFlags + 0x20) = (byte)((Stage *)stage)->slotFlags[0x20] | 2;
    }
    ((Stage *)stage)->f_04f0 = ((Stage *)stage)->needsFullRedraw;
    local_1c = 0;
  }
  if (local_1c == 0) {
    COPYRECT(unaff_CS,&((Stage *)stage)->f_0440,stage._2_2_,local_24);
    iStack_8 = 0x67;
    _local_6 = (int *)CONCAT22(stage._2_2_,((Stage *)stage)->drawOrder + 0x67);
    iVar5 = 0x67;
    pcVar7 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    do {
      local_10 = *_local_6;
      pcVar6 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      COPYRECT(pcVar7,local_24,unaff_SS,((Stage *)stage)->dirtyRect + local_10 * 4 + 0x3f30);
      if ((((local_10 < 0x65) && ((((Stage *)stage)->slotFlags[local_10] & 1) != 0)) &&
          ((((Stage *)stage)->slotFlags[local_10] & 8) != 0)) &&
         ((((Stage *)stage)->slotFlags[local_10] & 0x80) != 0)) {
        pcVar6 = (char *)0x1010;
        rect_Subtract(local_24);
      }
      _local_6 = (int *)CONCAT22(iStack_4,local_6 + -1);
      iVar5 = iVar5 + -1;
      pcVar7 = pcVar6;
    } while (-1 < iVar5);
    SETRECTEMPTY(pcVar6,&((Stage *)stage)->f_0438,stage._2_2_);
    _local_6 = (int *)CONCAT22(stage._2_2_,((Stage *)stage)->drawOrder);
    plStack_a = (long *)0x68;
    do {
      iVar5 = *_local_6;
      if ((iVar5 < 0x65) && ((((Stage *)stage)->slotFlags[iVar5] & 2) != 0)) {
        INTERSECTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                      ((Stage *)stage)->drawOrder + iVar5 * 4 + 0x208,stage._2_2_,
                      ((Stage *)stage)->dirtyRect + iVar5 * 4 + 0x3f30,stage._2_2_,local_2c);
        INTERSECTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                      ((Stage *)stage)->drawOrder + iVar5 * 4 + 0x548,stage._2_2_,
                      ((Stage *)stage)->dirtyRect + iVar5 * 4 + 0x3f30,stage._2_2_,local_34);
        iVar1 = UNIONRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_34,unaff_SS
                          ,local_2c,unaff_SS,local_3c);
        if (iVar1 != 0) {
          if ((((Stage *)stage)->slotFlags[iVar5] & 0x80) == 0) {
            local_3c[0] = local_3c[0] & 0xfc;
            local_38 = local_38 + 3 & 0xfffc;
          }
          UNIONRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_3c,unaff_SS,
                    &((Stage *)stage)->f_0438,stage._2_2_,local_44);
          COPYRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_44,unaff_SS,
                   &((Stage *)stage)->f_0438);
        }
        if (((((Stage *)stage)->slotFlags[iVar5] & 1) != 0) &&
           ((((Stage *)stage)->slotFlags[iVar5] & 8) != 0)) {
          INTERSECTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                        ((Stage *)stage)->drawOrder + iVar5 * 4 + 0x68,stage._2_2_,
                        ((Stage *)stage)->dirtyRect + iVar5 * 4 + 0x3f30,stage._2_2_,local_2c);
          INTERSECTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                        ((Stage *)stage)->drawOrder + iVar5 * 4 + 0x3a8,stage._2_2_,
                        ((Stage *)stage)->dirtyRect + iVar5 * 4 + 0x3f30,stage._2_2_,local_34);
          iVar1 = UNIONRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_34,
                            unaff_SS,local_2c,unaff_SS,local_3c);
          if (iVar1 != 0) {
            if ((((Stage *)stage)->slotFlags[iVar5] & 0x80) == 0) {
              local_3c[0] = local_3c[0] & 0xfc;
              local_38 = local_38 + 3 & 0xfffc;
            }
            UNIONRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_3c,unaff_SS,
                      &((Stage *)stage)->f_0438,stage._2_2_,local_44);
            COPYRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_44,unaff_SS,
                     &((Stage *)stage)->f_0438);
            ((Stage *)stage)->slotFlags[iVar5] = ((Stage *)stage)->slotFlags[iVar5] | 0x10;
          }
        }
      }
      _local_6 = (int *)CONCAT22(iStack_4,local_6 + 1);
      plStack_a = (long *)((int)plStack_a + -1);
    } while (plStack_a != (long *)0x0);
    COPYRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,&((Stage *)stage)->f_0438,
             stage._2_2_,local_24);
    iVar5 = 0x67;
    _local_6 = (int *)CONCAT22(stage._2_2_,((Stage *)stage)->drawOrder + 0x67);
    pcVar7 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    do {
      local_10 = *_local_6;
      pcVar6 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      COPYRECT(pcVar7,local_24,unaff_SS,((Stage *)stage)->dirtyRect + local_10 * 4 + 0x3f30);
      if ((((local_10 < 0x65) && ((((Stage *)stage)->slotFlags[local_10] & 1) != 0)) &&
          ((((Stage *)stage)->slotFlags[local_10] & 8) != 0)) &&
         ((((Stage *)stage)->slotFlags[local_10] & 0x80) != 0)) {
        pcVar6 = (char *)0x1010;
        rect_Subtract(local_24);
      }
      _local_6 = (int *)CONCAT22(iStack_4,local_6 + -1);
      iVar5 = iVar5 + -1;
      pcVar7 = pcVar6;
    } while (-1 < iVar5);
    pcVar7 = (char *)0x1010;
    rect_Subtract(((Stage *)stage)->dirtyRect,stage._2_2_,&((Stage *)stage)->f_0438,stage._2_2_,
                  local_24);
    do {
      local_12 = 0;
      local_10 = 0;
      puVar4 = &((Stage *)stage)[-1].field_0x2a8;
      local_18 = stage._2_2_;
      puVar2 = ((Stage *)stage)->slotFlags;
      local_14 = stage._2_2_;
      local_1a = puVar4;
      do {
        if ((*puVar2 & 1) != 0) {
          if ((*puVar2 & 8) != 0) {
            if ((*puVar2 & 0x10) == 0) {
              INTERSECTRECT(pcVar7,(int)puVar4 + -0xd00,local_18,puVar4,local_18,local_2c);
              INTERSECTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                            (int)puVar4 + -0x680,local_18,puVar4,local_18,local_34);
              pcVar7 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
              iVar5 = UNIONRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_34,
                                unaff_SS,local_2c,unaff_SS,local_3c);
              if (iVar5 != 0) {
                local_e = 0;
                puVar3 = &((Stage *)stage)[-1].field_0x2a8;
                local_c = ((Stage *)stage)->slotFlags;
                plStack_a = (long *)stage._2_2_;
                _local_6 = (int *)CONCAT22(stage._2_2_,puVar3);
                local_1a = puVar4;
                local_16 = puVar2;
                do {
                  if (local_10 != local_e) {
                    if ((*(uint *)CONCAT22(plStack_a,local_c) & 2) == 0) {
                      if (((*(uint *)CONCAT22(plStack_a,local_c) & 0x10) != 0) &&
                         (iVar5 = INTERSECTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8
                                                + 8,puVar3,iStack_4,local_3c,unaff_SS,local_24),
                         iVar5 != 0)) {
                        iStack_8 = INTERSECTRECT((char *)
                                                 s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                                                 (int)puVar3 + -0xd00,iStack_4,local_24,unaff_SS,
                                                 local_2c);
                        iVar5 = iStack_8;
                        if (iStack_8 == 0) {
                          iStack_8 = INTERSECTRECT((char *)
                                                  s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                                                  (int)puVar3 + -0x680,iStack_4,local_24,unaff_SS,
                                                  local_2c);
                          iVar5 = iStack_8;
                        }
                        goto joined_r0x102013db;
                      }
                    }
                    else {
                      iVar5 = INTERSECTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8
                                            ,puVar3,iStack_4,local_3c,unaff_SS,local_24);
                      if (iVar5 != 0) {
                        iVar5 = INTERSECTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 +
                                              8,(int)puVar3 + -0xd00,iStack_4,local_24,unaff_SS,
                                              local_2c);
                        if (iVar5 == 0) {
                          iVar5 = INTERSECTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8
                                                + 8,(int)puVar3 + -0x9c0,iStack_4,local_24,unaff_SS,
                                                local_2c);
                        }
                        if (iVar5 == 0) {
                          iVar5 = INTERSECTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8
                                                + 8,(int)puVar3 + -0x680,iStack_4,local_24,unaff_SS,
                                                local_2c);
                        }
                        if (iVar5 == 0) {
                          iVar5 = INTERSECTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8
                                                + 8,(int)puVar3 + -0x340,iStack_4,local_24,unaff_SS,
                                                local_2c);
                        }
joined_r0x102013db:
                        if (iVar5 != 0) {
                          *(byte *)local_16 = (byte)*local_16 | 0x10;
                          local_12 = 1;
                          break;
                        }
                      }
                    }
                  }
                  puVar3 = puVar3 + 8;
                  local_c = local_c + 1;
                  local_e = local_e + 1;
                } while (local_e < 0x65);
                pcVar7 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
                puVar4 = local_1a;
                puVar2 = local_16;
              }
            }
          }
        }
        puVar4 = puVar4 + 8;
        puVar2 = puVar2 + 1;
        local_10 = local_10 + 1;
      } while (local_10 < 0x65);
    } while (local_12 != 0);
  }
  return (-(uint)(local_1c == 0) & 2) - 1;
}



// ==== 1020:1408  stage_BuildClipRegion ====

/* [stage]  */

undefined2 __stdcall16far stage_BuildClipRegion(Stage *stage,undefined2 param_2)

{
  int iVar1;
  undefined1 *puVar2;
  undefined2 unaff_CS;
  short sVar3;
  undefined2 *puVar4;
  undefined2 local_18;
  undefined2 local_16;
  undefined2 local_14;
  undefined2 local_12;
  short local_e;
  undefined2 local_c;
  int local_a;
  ushort *local_6;
  short sStack_4;
  
  if (((Stage *)stage)->initialized == 0) {
    return 0;
  }
  SETRECTRGN(unaff_CS,0,0);
  local_c = 0;
  puVar2 = &((Stage *)stage)[-1].field_0x2a8;
  local_e = stage._2_2_;
  _local_6 = (uint *)CONCAT22(stage._2_2_,((Stage *)stage)->slotFlags);
  local_a = 0x65;
  do {
    if ((*_local_6 & 2) != 0) {
      iVar1 = INTERSECTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                            (int)puVar2 + -0x9c0,local_e,puVar2,local_e,&local_18);
      if (iVar1 != 0) {
        SETRECTRGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_12,local_14,
                   local_16,local_18);
        COMBINERGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,2,
                   ((Stage *)stage)->clipBottom,((Stage *)stage)->clipRight);
        local_c = 1;
      }
      puVar4 = &local_18;
      sVar3 = local_e;
      iVar1 = INTERSECTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                            (int)puVar2 + -0x340,local_e,puVar2,local_e,puVar4);
      if (iVar1 != 0) {
        puVar4 = (undefined2 *)((Stage *)stage)->clipBottom;
        SETRECTRGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_12,local_14,
                   local_16,local_18);
        sVar3 = ((Stage *)stage)->clipRight;
        COMBINERGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,2,
                   ((Stage *)stage)->clipBottom,((Stage *)stage)->clipRight);
        local_c = 1;
      }
      if (((*_local_6 & 1) == 0) || ((*_local_6 & 8) == 0)) {
        SETRECTEMPTY((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,(int)puVar2 + -0x9c0,
                     local_e,sVar3,puVar4);
        SETRECTEMPTY((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,(int)puVar2 + -0x340,
                     local_e);
      }
      else {
        COPYRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,(int)puVar2 + -0xd00,
                 local_e,(int)puVar2 + -0x9c0);
        iVar1 = INTERSECTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                              (int)puVar2 + -0xd00,local_e,puVar2,local_e,&local_18);
        if (iVar1 != 0) {
          SETRECTRGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_12,local_14,
                     local_16,local_18);
          COMBINERGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,2,
                     ((Stage *)stage)->clipBottom,((Stage *)stage)->clipRight);
          local_c = 1;
        }
        COPYRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,(int)puVar2 + -0x680,
                 local_e,(int)puVar2 + -0x340);
        iVar1 = INTERSECTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                              (int)puVar2 + -0x680,local_e,puVar2,local_e,&local_18);
        if (iVar1 != 0) {
          SETRECTRGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_12,local_14,
                     local_16,local_18);
          COMBINERGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,2,
                     ((Stage *)stage)->clipBottom,((Stage *)stage)->clipRight);
          local_c = 1;
        }
      }
      *(byte *)_local_6 = (byte)*_local_6 & 0xfd;
    }
    puVar2 = puVar2 + 8;
    _local_6 = (uint *)CONCAT22(sStack_4,local_6 + 1);
    local_a = local_a + -1;
  } while (local_a != 0);
  return local_c;
}



// ==== 1020:1620  stage_SortDrawOrder ====

/* [stage] (inferred) */

undefined2 __stdcall16far stage_SortDrawOrder(undefined4 param_1)

{
  uint uVar1;
  long lVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  int iVar5;
  uint uVar6;
  long lVar7;
  long lVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  undefined2 uVar12;
  undefined4 local_3c;
  int local_1a;
  long local_16;
  int local_12;
  undefined4 local_a;
  undefined4 local_6;
  
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  iVar11 = (int)param_1;
  if (*(int *)(iVar11 + 0x514) == 0) {
LAB_1020_17a1:
    *(undefined2 *)(iVar11 + 0x514) = 0;
    return 1;
  }
  if (0x40 < *(int *)(iVar11 + 0x51a) - *(int *)(iVar11 + 0x516)) {
    *(int *)(iVar11 + 0x51a) = *(int *)(iVar11 + 0x516) + 0x40;
  }
  if (0x40 < *(int *)(iVar11 + 0x51c) - *(int *)(iVar11 + 0x518)) {
    *(int *)(iVar11 + 0x51c) = *(int *)(iVar11 + 0x518) + 0x40;
  }
  if (*(long *)(iVar11 + 0x4cfc) != 0) {
    lVar2 = *(long *)(iVar11 + 0x456);
    uVar6 = *(uint *)(iVar11 + 0x516);
    iVar9 = (int)uVar6 >> 0xf;
    local_16 = (long)(int)uVar6;
    uVar1 = *(uint *)(iVar11 + 0x51a);
    iVar10 = (int)uVar1 >> 0xf;
    lVar7 = 0x1e0 - (long)*(int *)(iVar11 + 0x51c);
    lVar8 = 0x1e0 - (long)*(int *)(iVar11 + 0x518);
    if ((iVar9 <= iVar10) && (((iVar9 < iVar10 || (uVar6 < uVar1)) && (lVar7 < lVar8)))) {
      iVar5 = uVar1 - uVar6;
      local_1a = (int)lVar8;
      local_12 = (int)lVar7;
      local_1a = local_1a - local_12;
      local_3c = CONCAT22((iVar10 - iVar9) - (uint)(uVar1 < uVar6),iVar5);
      local_16 = lVar2 * lVar7 + local_16;
      uVar6 = (uint)local_16;
      local_6 = (undefined1 *)
                CONCAT22(((int)((ulong)local_16 >> 0x10) +
                         (uint)CARRY2(uVar6,*(uint *)(iVar11 + 0x452))) * 0x100 +
                         *(int *)(iVar11 + 0x454),(undefined1 *)(uVar6 + *(uint *)(iVar11 + 0x452)))
      ;
      local_a = (undefined1 *)*(undefined4 *)(iVar11 + 0x45c);
      if (0 < local_1a) {
        do {
          if (0 < iVar5) {
            iVar9 = iVar5;
            do {
              puVar4 = local_6;
              puVar3 = local_a;
              if ((undefined1 *)local_a == (undefined1 *)0xffff) {
                local_a._2_2_ = local_a._2_2_ + 0x6c;
              }
              local_a = (undefined1 *)CONCAT22(local_a._2_2_,(undefined1 *)local_a + 1);
              if ((undefined1 *)local_6 == (undefined1 *)0xffff) {
                local_6._2_2_ = local_6._2_2_ + 0x6c;
              }
              local_6 = (undefined1 *)CONCAT22(local_6._2_2_,(undefined1 *)local_6 + 1);
              *puVar4 = *puVar3;
              iVar9 = iVar9 + -1;
            } while (iVar9 != 0);
          }
          puVar3 = (undefined1 *)((lVar2 - local_3c) + ((ulong)local_6 & 0xffff));
          local_6 = (undefined1 *)
                    CONCAT22(local_6._2_2_ + (int)((ulong)puVar3 >> 0x10) * 0x100,
                             (undefined1 *)puVar3);
          local_1a = local_1a + -1;
        } while (local_1a != 0);
      }
      goto LAB_1020_17a1;
    }
  }
  return 0xffff;
}



// ==== 1020:17b4  stage_CollectOverlaps ====

/* [stage] IntersectRect over slots (inferred) */

undefined2 __stdcall16far stage_CollectOverlaps(undefined4 param_1)

{
  uint uVar1;
  long lVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  int iVar5;
  uint uVar6;
  long lVar7;
  long lVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  undefined2 uVar12;
  undefined2 unaff_CS;
  undefined4 local_3a;
  uint local_26;
  int local_1a;
  long local_16;
  int local_12;
  undefined4 local_a;
  undefined4 local_6;
  
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  iVar11 = (int)param_1;
  local_26 = (uint)(*(long *)(iVar11 + 0x4cfc) != 0);
  if (local_26 != 0) {
    local_26 = INTERSECTRECT(unaff_CS,iVar11 + 0x78d0,uVar12,iVar11 + 0x440,uVar12,iVar11 + 0x516);
  }
  if (local_26 != 0) {
    if (0x40 < *(int *)(iVar11 + 0x51a) - *(int *)(iVar11 + 0x516)) {
      *(int *)(iVar11 + 0x51a) = *(int *)(iVar11 + 0x516) + 0x40;
    }
    if (0x40 < *(int *)(iVar11 + 0x51c) - *(int *)(iVar11 + 0x518)) {
      *(int *)(iVar11 + 0x51c) = *(int *)(iVar11 + 0x518) + 0x40;
    }
    lVar2 = *(long *)(iVar11 + 0x456);
    uVar6 = *(uint *)(iVar11 + 0x516);
    iVar9 = (int)uVar6 >> 0xf;
    local_16 = (long)(int)uVar6;
    uVar1 = *(uint *)(iVar11 + 0x51a);
    iVar10 = (int)uVar1 >> 0xf;
    lVar7 = 0x1e0 - (long)*(int *)(iVar11 + 0x51c);
    lVar8 = 0x1e0 - (long)*(int *)(iVar11 + 0x518);
    if ((iVar10 < iVar9) || (((iVar10 <= iVar9 && (uVar1 <= uVar6)) || (lVar8 <= lVar7)))) {
      return 0xffff;
    }
    iVar5 = uVar1 - uVar6;
    local_1a = (int)lVar8;
    local_12 = (int)lVar7;
    local_1a = local_1a - local_12;
    local_3a = CONCAT22((iVar10 - iVar9) - (uint)(uVar1 < uVar6),iVar5);
    local_16 = lVar2 * lVar7 + local_16;
    uVar6 = (uint)local_16;
    local_6 = (undefined1 *)
              CONCAT22(((int)((ulong)local_16 >> 0x10) +
                       (uint)CARRY2(uVar6,*(uint *)(iVar11 + 0x452))) * 0x100 +
                       *(int *)(iVar11 + 0x454),(undefined1 *)(uVar6 + *(uint *)(iVar11 + 0x452)));
    local_a = (undefined1 *)*(undefined4 *)(iVar11 + 0x45c);
    if (0 < local_1a) {
      do {
        if (0 < iVar5) {
          iVar9 = iVar5;
          do {
            puVar4 = local_6;
            puVar3 = local_a;
            if ((undefined1 *)local_6 == (undefined1 *)0xffff) {
              local_6._2_2_ = local_6._2_2_ + 0x6c;
            }
            local_6 = (undefined1 *)CONCAT22(local_6._2_2_,(undefined1 *)local_6 + 1);
            if ((undefined1 *)local_a == (undefined1 *)0xffff) {
              local_a._2_2_ = local_a._2_2_ + 0x6c;
            }
            local_a = (undefined1 *)CONCAT22(local_a._2_2_,(undefined1 *)local_a + 1);
            *puVar3 = *puVar4;
            iVar9 = iVar9 + -1;
          } while (iVar9 != 0);
        }
        puVar3 = (undefined1 *)((lVar2 - local_3a) + ((ulong)local_6 & 0xffff));
        local_6 = (undefined1 *)
                  CONCAT22(local_6._2_2_ + (int)((ulong)puVar3 >> 0x10) * 0x100,(undefined1 *)puVar3
                          );
        local_1a = local_1a + -1;
      } while (local_1a != 0);
    }
  }
  *(uint *)(iVar11 + 0x514) = local_26;
  return 1;
}



// ==== 1020:1972  stage_DrawSprite ====

/* [stage] sprite_DrawDispatchC + stage_BlitCel (inferred) */

undefined2 __stdcall16far stage_DrawSprite(Stage *stage)

{
  Stage *pSVar1;
  uint *puVar2;
  
  puVar2 = (uint *)((ulong)stage >> 0x10);
  pSVar1 = (Stage *)stage;
  if (*(int *)&pSVar1->field_0x514 != 0) {
    if (((pSVar1->slotFlags[0x65] & 1) != 0) && ((pSVar1->slotFlags[0x65] & 8) != 0)) {
      *(byte *)(pSVar1->slotFlags + 0x65) = (byte)pSVar1->slotFlags[0x65] | 0x10;
      if (pSVar1->celDib[0x65] == (void *)0x0) {
        if (pSVar1->curCelPtr[0x65] != (void *)0x0) {
          sprite_DrawDispatchC(stage,(uint *)&pSVar1->field_0x516,puVar2,0x65);
        }
      }
      else {
        stage_BlitCel(stage,(uint *)&pSVar1->field_0x516,puVar2,0x65);
      }
    }
    *(byte *)(pSVar1->slotFlags + 0x65) = (byte)pSVar1->slotFlags[0x65] & 0xef;
  }
  return 1;
}


