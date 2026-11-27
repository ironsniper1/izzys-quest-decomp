// Decompiled by Ghidra from IZZY.EXE, block Code4

// ==== 1018:0000  vet_NeedsRecompile ====

/* [vet] compares VET vs VEP timestamps */

int __stdcall16far vet_NeedsRecompile(undefined2 param_1,undefined2 param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  char *pcVar8;
  char *pcVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  char local_12a [278];
  ulong local_14;
  int local_c;
  ulong local_a;
  uint local_6;
  uint local_4;
  
                    /* Segment:    4
                       Offset:     00029a00
                       Length:     ee53
                       Min Alloc:  ee53
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  local_c = 1;
  pcVar9 = local_12a;
  uVar10 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar8 = (char *)param_3;
  uVar5 = 0xffff;
  do {
    if (uVar5 == 0) break;
    uVar5 = uVar5 - 1;
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 1;
  } while (*pcVar1 != '\0');
  uVar5 = ~uVar5;
  pcVar8 = pcVar8 + -uVar5;
  for (uVar6 = uVar5 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
    pcVar2 = pcVar9;
    pcVar9 = pcVar9 + 2;
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
    pcVar2 = pcVar9;
    pcVar9 = pcVar9 + 1;
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 1;
    *pcVar2 = *pcVar1;
  }
  pcVar9 = local_12a;
  uVar5 = 0xffff;
  do {
    if (uVar5 == 0) break;
    uVar5 = uVar5 - 1;
    pcVar1 = pcVar9;
    pcVar9 = pcVar9 + 1;
  } while (*pcVar1 != '\0');
  uVar5 = ~uVar5;
  local_6 = uVar5 - 1;
  local_4 = local_6;
  uVar6 = local_6;
  do {
    uVar7 = uVar6;
    uVar6 = uVar7 - 1;
    if ((int)uVar6 < 1) break;
  } while (local_12a[uVar7 - 1] != '.');
  if ((int)uVar6 < 1) {
    local_12a[uVar5 - 1] = '.';
  }
  else {
    uVar5 = uVar7;
  }
  uVar6 = (uint)(*(char *)0x7c82 == '.');
  do {
    local_12a[uVar5] = *(char *)(uVar6 + 0x7c82);
    uVar5 = uVar5 + 1;
    pcVar9 = (char *)(uVar6 + 0x7c83);
    uVar6 = uVar6 + 1;
  } while (*pcVar9 != '\0');
  iVar3 = _stat(local_12a);
  if (iVar3 == 0) {
    local_a = local_14;
    local_c = 0;
    pcVar9 = local_12a;
    uVar5 = 0xffff;
    do {
      if (uVar5 == 0) break;
      uVar5 = uVar5 - 1;
      pcVar1 = pcVar9;
      pcVar9 = pcVar9 + 1;
    } while (*pcVar1 != '\0');
    uVar5 = ~uVar5;
    local_6 = uVar5 - 1;
    local_4 = local_6;
    uVar6 = local_6;
    do {
      uVar7 = uVar6;
      uVar6 = uVar7 - 1;
      if ((int)uVar6 < 1) break;
    } while (local_12a[uVar7 - 1] != '.');
    if ((int)uVar6 < 1) {
      local_12a[uVar5 - 1] = '.';
    }
    else {
      uVar5 = uVar7;
    }
    uVar6 = (uint)(*(char *)0x7c88 == '.');
    do {
      local_12a[uVar5] = *(char *)(uVar6 + 0x7c88);
      uVar5 = uVar5 + 1;
      pcVar9 = (char *)(uVar6 + 0x7c89);
      uVar6 = uVar6 + 1;
    } while (*pcVar9 != '\0');
    iVar3 = _stat(local_12a);
    if (iVar3 == 0) {
      if (local_a < local_14) {
        local_c = 1;
      }
    }
    else {
      pcVar9 = local_12a;
      uVar5 = 0xffff;
      do {
        if (uVar5 == 0) break;
        uVar5 = uVar5 - 1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
      } while (*pcVar1 != '\0');
      uVar5 = ~uVar5;
      local_6 = uVar5 - 1;
      local_4 = local_6;
      do {
        uVar6 = local_6;
        local_6 = uVar6 - 1;
        if ((int)local_6 < 1) break;
      } while (local_12a[uVar6 - 1] != '.');
      if ((int)local_6 < 1) {
        local_12a[uVar5 - 1] = '.';
      }
      else {
        uVar5 = uVar6;
      }
      local_4 = uVar5;
      uVar6 = (uint)(*(char *)0x7c8e == '.');
      do {
        local_12a[uVar5] = *(char *)(uVar6 + 0x7c8e);
        uVar5 = uVar5 + 1;
        pcVar9 = (char *)(uVar6 + 0x7c8f);
        uVar6 = uVar6 + 1;
      } while (*pcVar9 != '\0');
      pcVar9 = local_12a;
      uVar5 = 0xffff;
      iVar3 = 0;
      do {
        if (uVar5 == 0) break;
        uVar5 = uVar5 - 1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
      } while (*pcVar1 != '\0');
      local_6 = ~uVar5 - 2;
      local_4 = 0;
      do {
        local_12a[local_6] = (char)iVar3 + '0';
        iVar4 = _stat(local_12a);
        if ((iVar4 == 0) && (local_a < local_14)) {
          local_c = 1;
        }
        iVar3 = iVar3 + 1;
      } while (iVar3 < 10);
      pcVar9 = local_12a;
      uVar5 = 0xffff;
      do {
        if (uVar5 == 0) break;
        uVar5 = uVar5 - 1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
      } while (*pcVar1 != '\0');
      uVar5 = ~uVar5;
      local_6 = uVar5 - 1;
      local_4 = local_6;
      do {
        uVar6 = local_6;
        local_6 = uVar6 - 1;
        if ((int)local_6 < 1) break;
      } while (local_12a[uVar6 - 1] != '.');
      if ((int)local_6 < 1) {
        local_12a[uVar5 - 1] = '.';
      }
      else {
        uVar5 = uVar6;
      }
      local_4 = uVar5;
      uVar6 = (uint)(*(char *)0x7c94 == '.');
      do {
        local_12a[uVar5] = *(char *)(uVar6 + 0x7c94);
        uVar5 = uVar5 + 1;
        pcVar9 = (char *)(uVar6 + 0x7c95);
        uVar6 = uVar6 + 1;
      } while (*pcVar9 != '\0');
      pcVar9 = local_12a;
      uVar5 = 0xffff;
      iVar3 = 0;
      do {
        if (uVar5 == 0) break;
        uVar5 = uVar5 - 1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
      } while (*pcVar1 != '\0');
      local_6 = ~uVar5 - 2;
      local_4 = 0;
      do {
        local_12a[local_6] = (char)iVar3 + '0';
        iVar4 = _stat(local_12a);
        if ((iVar4 == 0) && (local_a < local_14)) {
          local_c = 1;
        }
        iVar3 = iVar3 + 1;
      } while (iVar3 < 10);
    }
    if (local_c != 0) {
      pcVar9 = local_12a;
      uVar5 = 0xffff;
      do {
        if (uVar5 == 0) break;
        uVar5 = uVar5 - 1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
      } while (*pcVar1 != '\0');
      uVar5 = ~uVar5;
      local_6 = uVar5 - 1;
      local_4 = local_6;
      uVar6 = local_6;
      do {
        uVar7 = uVar6;
        uVar6 = uVar7 - 1;
        if ((int)uVar6 < 1) break;
      } while (local_12a[uVar7 - 1] != '.');
      if ((int)uVar6 < 1) {
        local_12a[uVar5 - 1] = '.';
      }
      else {
        uVar5 = uVar7;
      }
      iVar3 = 1;
      do {
        local_12a[uVar5] = *(char *)(iVar3 + 0x7c82);
        uVar5 = uVar5 + 1;
        pcVar9 = (char *)(iVar3 + 0x7c83);
        iVar3 = iVar3 + 1;
      } while (*pcVar9 != '\0');
      _unlink(0x1000,local_12a);
    }
  }
  return local_c;
}



// ==== 1018:0338  vep_ParseNodeHeader ====

/* [vep] str_EqualsNoCase on section keywords (inferred) */

long __stdcall16far vep_ParseNodeHeader(undefined4 param_1,int param_2,char *param_3)

{
  int iVar1;
  undefined2 *puVar2;
  int extraout_DX;
  undefined2 unaff_SS;
  undefined4 uVar3;
  char *pcVar4;
  undefined1 local_5e [80];
  long local_e;
  int local_8;
  undefined2 *local_6;
  int local_4;
  
  local_e = list_RemoveHead((int)param_1 + 8,param_1._2_2_);
  local_8 = (int)((ulong)local_e >> 0x10);
  while( true ) {
    if (local_e == 0) {
      if (param_2 != 0) {
        puVar2 = (undefined2 *)operator_new();
        if (local_8 == 0 && puVar2 == (undefined2 *)0x0) {
          puVar2 = (undefined2 *)0x0;
          local_4 = 0;
        }
        else {
          *puVar2 = 0x2d12;
          puVar2[1] = 0x1010;
          str_ctor((String *)CONCAT22(local_8,(String *)(puVar2 + 2)));
          str_ctor((String *)CONCAT22(local_8,(String *)(puVar2 + 8)));
          str_ctor((String *)CONCAT22(local_8,(String *)(puVar2 + 0xe)));
          str_ctor((String *)CONCAT22(local_8,(String *)(puVar2 + 0x14)));
          str_ctor((String *)CONCAT22(local_8,(String *)(puVar2 + 0x1a)));
          str_ctor((String *)CONCAT22(local_8,(String *)(puVar2 + 0x20)));
          str_ctor((String *)CONCAT22(local_8,(String *)(puVar2 + 0x26)));
          str_ctor((String *)CONCAT22(local_8,(String *)(puVar2 + 0x2c)));
          *puVar2 = 0x82a2;
          puVar2[1] = 0x1018;
          local_4 = local_8;
          local_6 = puVar2;
        }
        if (local_4 != 0 || puVar2 != (undefined2 *)0x0) {
          str_AppendCStr((String *)CONCAT22(local_4,(String *)(puVar2 + 2)),param_3);
          str_Clear((String *)CONCAT22(local_4,(String *)(puVar2 + 8)));
          str_Clear((String *)CONCAT22(local_4,(String *)(puVar2 + 0xe)));
          str_Clear((String *)CONCAT22(local_4,(String *)(puVar2 + 0x14)));
          str_Clear((String *)CONCAT22(local_4,(String *)(puVar2 + 0x1a)));
          str_Clear((String *)CONCAT22(local_4,(String *)(puVar2 + 0x20)));
          str_Clear((String *)CONCAT22(local_4,(String *)(puVar2 + 0x26)));
          str_Clear((String *)CONCAT22(local_4,(String *)(puVar2 + 0x2c)));
          puVar2[0x33] = 0;
          puVar2[0x34] = 0;
          puVar2[0x32] = 0;
          local_e = list_Find(CONCAT22(param_1._2_2_,(int)param_1 + 8),puVar2,local_4);
        }
      }
      return local_e;
    }
    pcVar4 = param_3;
    uVar3 = list_GetData();
    iVar1 = str_EqualsNoCase((String *)
                             CONCAT22((int)((ulong)uVar3 >> 0x10),(String *)((int)uVar3 + 4)),pcVar4
                            );
    if (iVar1 != 0) break;
    list_Next((int)param_1 + 8,param_1._2_2_,&local_e,unaff_SS);
    local_8 = extraout_DX;
  }
  if (*(int *)((int)param_1 + 0xbc) == 0) {
    return local_e;
  }
  sprintf();
  if ((*(long *)((int)param_1 + 0xb2) != 0) && (*(long *)((int)param_1 + 0xb6) != 0)) {
    callback_Thunk0e(*(undefined4 *)((int)param_1 + 0xb2),local_5e,unaff_SS,0,
                     *(undefined4 *)((int)param_1 + 0xb6));
  }
  DAT_1030_0a28 = DAT_1030_0a28 + 1;
  return 0;
}



// ==== 1018:0574  vep_ReadSourceFile ====

/* [vep] ifstream reader (inferred) */

undefined2 __stdcall16far vep_ReadSourceFile(int param_1,undefined2 param_2,undefined4 param_3)

{
  String *pSVar1;
  int iVar2;
  ulong uVar3;
  char cVar4;
  int iVar5;
  int unaff_SI;
  undefined2 uVar6;
  int iVar7;
  undefined2 unaff_SS;
  char *pcVar8;
  undefined1 local_34 [4];
  undefined4 uStack_30;
  undefined1 local_2c [34];
  undefined4 local_a;
  undefined4 local_6;
  
  local_a = 0;
  lib_ios_1000_20ee(local_34,unaff_SS,1,DAT_1030_0bd8,1,(int)param_3,(int)((ulong)param_3 >> 0x10));
  uVar6 = 0;
  if (*(int *)((int)*(undefined4 *)(local_34 + *(int *)(local_34._0_2_ + 2) + 4) + 0x2a) != -1) {
    local_6._2_2_ = 0;
    iVar5 = vep_ReadSourceLine(param_1,param_2,local_34,unaff_SS);
    uVar3 = local_a;
    while (local_a = uVar3, iVar5 != 0) {
      if (*(char *)(param_1 + 0xc4) == '\0') {
        local_6._2_2_ = 1;
      }
      else {
        iVar5 = *(int *)(param_1 + 0xba);
        if (iVar5 == 1) {
          local_6 = vep_ParseNodeHeader(param_1,param_2,0,param_1 + 0xc4,param_2);
          if (local_6 == 0) {
            local_a = 0;
            local_6._0_2_ = 0;
          }
          else {
            local_a = list_GetData(param_1 + 8,param_2,local_6);
          }
          iVar7 = (int)local_a;
          local_a = local_a & 0xffff0000;
          uVar3 = local_a;
        }
        else {
          local_a._0_2_ = (int)uVar3;
          iVar7 = (int)local_a;
          local_a._2_2_ = (int)(uVar3 >> 0x10);
          iVar2 = local_a._2_2_;
          if (iVar5 == 0x10) {
            if (local_a._2_2_ != 0 || (int)local_a != 0) {
              pSVar1 = (String *)CONCAT22(local_a._2_2_,(String *)((int)local_a + 0x34));
              iVar5 = str_IsEmpty(pSVar1);
              if (iVar5 == 0) {
                if (local_6._2_2_ == 0) {
                  local_6._0_2_ =
                       str_Length((String *)CONCAT22(local_a._2_2_,(String *)(iVar7 + 0x34)));
                  if (0 < (int)local_6) {
                    cVar4 = str_CharAt((String *)CONCAT22(local_a._2_2_,(String *)(iVar7 + 0x34)),
                                       (int)local_6 + -1,unaff_SI);
                    local_6._2_2_ = CONCAT11(cVar4,local_6._2_1_);
                    if ((cVar4 != ' ') && (cVar4 != '-')) {
                      if ((cVar4 == '.') || (((cVar4 == ':' || (cVar4 == '!')) || (cVar4 == '?'))))
                      {
                        uVar6 = 0x1018;
                        pcVar8 = (char *)0x7cb4;
                      }
                      else {
                        uVar6 = 0x1008;
                        pcVar8 = (char *)0xc89a;
                      }
                      goto LAB_1018_06c4;
                    }
                  }
                }
                else {
                  uVar6 = 0x1018;
                  pcVar8 = (char *)0x7cae;
LAB_1018_06c4:
                  str_AssignCStr((String *)CONCAT22(local_a._2_2_,(String *)(iVar7 + 0x34)),
                                 (char *)CONCAT22(uVar6,pcVar8));
                }
              }
              str_AssignCStr((String *)CONCAT22(local_a._2_2_,(String *)(iVar7 + 0x34)),
                             (char *)CONCAT22(param_2,(char *)(param_1 + 0xc4)));
              uVar3 = local_a;
            }
          }
          else if (iVar5 == 0x20) {
            if (local_a._2_2_ != 0 || (int)local_a != 0) {
              pSVar1 = (String *)CONCAT22(local_a._2_2_,(String *)((int)local_a + 0x40));
              iVar5 = str_IsEmpty(pSVar1);
              if (iVar5 == 0) {
                str_AssignCStr((String *)CONCAT22(local_a._2_2_,(String *)(iVar7 + 0x40)),"\r\n");
              }
              if (*(char *)(param_1 + 0xc4) == '\0') {
                iVar5 = 0;
              }
              else {
                iVar5 = 0;
                do {
                  iVar5 = iVar5 + 1;
                } while (*(char *)(param_1 + 0xc4 + iVar5) != '\0');
              }
              local_6._2_2_ = 0;
              while ((0 < iVar5 && (*(char *)(param_1 + iVar5 + 0xc3) < '!'))) {
                iVar5 = iVar5 + -1;
              }
              *(undefined1 *)(param_1 + iVar5 + 0xc4) = 0;
              str_AssignCStr((String *)
                             CONCAT22((int)(local_a >> 0x10),(String *)((int)local_a + 0x40)),
                             (char *)CONCAT22(param_2,(char *)(param_1 + 0xc4)));
              iVar7 = (int)local_a;
              uVar3 = local_a;
            }
          }
          else if (iVar5 == 0x40) {
            if (local_a._2_2_ != 0 || (int)local_a != 0) {
              iVar5 = (int)local_a + 0x4c;
LAB_1018_07b5:
              vep_ReadChar(param_1,param_2,iVar5,iVar2,local_34,unaff_SS);
              uVar3 = local_a;
            }
          }
          else if (iVar5 == 0x80) {
            if (local_a._2_2_ != 0 || (int)local_a != 0) {
              iVar5 = (int)local_a + 0x34;
              goto LAB_1018_07b5;
            }
          }
          else {
          }
        }
        local_a = uVar3;
        local_6._2_2_ = 0;
        local_a = CONCAT22(local_a._2_2_,iVar7);
      }
      iVar5 = vep_ReadSourceLine(param_1,param_2,local_34,unaff_SS);
      uVar3 = local_a;
    }
    uVar6 = 1;
  }
  ifstream_vbase_dtor(local_2c,unaff_SS);
  ios_dtor(local_2c,unaff_SS);
  return uVar6;
}



// ==== 1018:07fc  vep_CompileFile ====

/* [vep] opens .VEP via ifstream and compiles (inferred) */

undefined2 __stdcall16far vep_CompileFile(undefined4 param_1,undefined4 param_2)

{
  String *pSVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  char cVar5;
  int iVar6;
  char *pcVar7;
  String *pSVar8;
  int unaff_SI;
  char *pcVar9;
  undefined2 uVar10;
  int iVar11;
  undefined2 unaff_SS;
  char *pcVar12;
  undefined1 local_34 [4];
  undefined4 local_30;
  undefined1 local_2c [34];
  undefined4 local_a;
  undefined4 local_6;
  
  local_a = 0;
  lib_ios_1000_20ee(local_34,unaff_SS,1,DAT_1030_0bd8,1,(int)param_2,(int)((ulong)param_2 >> 0x10));
  *(undefined2 *)((int)param_1 + 0xba) = 0x10;
  iVar11 = 0;
  local_6._2_2_ = 0;
  pcVar12 = (char *)ZEXT24((char *)local_6);
  if (*(int *)((int)*(undefined4 *)(local_34 + *(int *)(local_34._0_2_ + 2) + 4) + 0x2a) == -1) {
    uVar10 = 0;
  }
  else {
    iVar6 = vep_ReadSourceLine((int)param_1,param_1._2_2_,local_34,unaff_SS);
    uVar4 = local_a;
    pcVar12 = (char *)CONCAT22(local_6._2_2_,(char *)local_6);
    while (local_a = uVar4, iVar6 != 0) {
      local_6._0_2_ = (char *)pcVar12;
      local_6 = (char *)CONCAT22(iVar11,(char *)local_6);
      if (*(char *)((int)param_1 + 0xc4) == '\0') {
        iVar11 = 1;
        local_6 = pcVar12;
      }
      else {
        iVar6 = *(int *)((int)param_1 + 0xba);
        local_a._0_2_ = (int)uVar4;
        iVar2 = (int)local_a;
        local_a._2_2_ = (int)((ulong)uVar4 >> 0x10);
        iVar3 = local_a._2_2_;
        if (iVar6 == 0x10) {
          if (local_a._2_2_ != 0 || (int)local_a != 0) {
            pSVar1 = (String *)CONCAT22(local_a._2_2_,(String *)((int)local_a + 0x34));
            local_6._2_2_ = iVar11;
            iVar6 = str_IsEmpty(pSVar1);
            if (iVar6 == 0) {
              if (iVar11 == 0) {
                local_6._0_2_ =
                     (char *)str_Length((String *)CONCAT22(local_a._2_2_,(String *)(iVar2 + 0x34)));
                if (0 < (int)(char *)local_6) {
                  cVar5 = str_CharAt((String *)CONCAT22(local_a._2_2_,(String *)(iVar2 + 0x34)),
                                     (char *)local_6 + -1,unaff_SI);
                  local_6._2_2_ = CONCAT11(cVar5,local_6._2_1_);
                  if ((cVar5 != ' ') && (cVar5 != '-')) {
                    if ((cVar5 == '.') || (((cVar5 == ':' || (cVar5 == '!')) || (cVar5 == '?')))) {
                      uVar10 = 0x1018;
                      pcVar7 = (char *)0x7cb4;
                    }
                    else {
                      uVar10 = 0x1008;
                      pcVar7 = (char *)0xc89a;
                    }
                    goto LAB_1018_0bae;
                  }
                }
              }
              else {
                uVar10 = 0x1018;
                pcVar7 = (char *)0x7cae;
LAB_1018_0bae:
                str_AssignCStr((String *)CONCAT22(local_a._2_2_,(String *)(iVar2 + 0x34)),
                               (char *)CONCAT22(uVar10,pcVar7));
              }
            }
            pSVar8 = (String *)(iVar2 + 0x34);
LAB_1018_09b6:
            str_AssignCStr((String *)CONCAT22(local_a._2_2_,pSVar8),
                           (char *)CONCAT22(param_1._2_2_,(char *)((int)param_1 + 0xc4)));
            uVar4 = local_a;
          }
        }
        else if (iVar6 < 0x11) {
          if (iVar6 == 1) {
            local_6 = pcVar12;
            pcVar12 = (char *)vep_ParseNodeHeader((int)param_1,param_1._2_2_,1,(int)param_1 + 0xc4,
                                                  param_1._2_2_);
            local_6 = pcVar12;
            if (pcVar12 == (char *)0x0) {
              local_a = 0;
              uVar4 = local_a;
            }
            else {
              local_a = list_GetData((int)param_1 + 8,param_1._2_2_,pcVar12);
              uVar4 = local_a;
            }
          }
          else if (iVar6 == 2) {
            local_6 = pcVar12;
            if (local_a._2_2_ != 0 || (int)local_a != 0) {
              pSVar1 = (String *)CONCAT22(local_a._2_2_,(String *)((int)local_a + 0x10));
              iVar11 = str_IsEmpty(pSVar1);
              pcVar12 = local_6;
              if (iVar11 == 0) {
                str_AssignCStr((String *)CONCAT22(local_a._2_2_,(String *)(iVar2 + 0x10)),"\r\n");
                pcVar12 = local_6;
              }
              local_6._2_2_ = (int)((ulong)pcVar12 >> 0x10);
              local_6._0_2_ = (char *)pcVar12;
              pcVar7 = (char *)((int)param_1 + 0xc4);
              if (*pcVar7 != '\0') {
                pcVar9 = pcVar7;
                do {
                  if ((*(byte *)(*pcVar9 + 0xa87) & 2) != 0) {
                    *pcVar9 = *pcVar9 + -0x20;
                  }
                  pcVar9 = pcVar9 + 1;
                  local_6._0_2_ = pcVar7;
                } while (*pcVar9 != '\0');
              }
              iVar11 = 0;
              cVar5 = *(char *)((int)param_1 + 0xc4);
              while (cVar5 != '\0') {
                iVar11 = iVar11 + 1;
                cVar5 = *(char *)((int)param_1 + 0xc4 + iVar11);
              }
              while ((0 < iVar11 && (*(char *)((int)param_1 + iVar11 + 0xc3) < '!'))) {
                iVar11 = iVar11 + -1;
              }
              *(undefined1 *)((int)param_1 + iVar11 + 0xc4) = 0;
              pSVar8 = (String *)((int)local_a + 0x10);
              goto LAB_1018_09b6;
            }
          }
          else if (iVar6 == 4) {
            local_6 = pcVar12;
            if (local_a._2_2_ != 0 || (int)local_a != 0) {
              pSVar1 = (String *)CONCAT22(local_a._2_2_,(String *)((int)local_a + 0x1c));
              iVar11 = str_IsEmpty(pSVar1);
              pcVar12 = local_6;
              if (iVar11 == 0) {
                str_AssignCStr((String *)CONCAT22(local_a._2_2_,(String *)(iVar2 + 0x1c)),"\r\n");
                pcVar12 = local_6;
              }
              local_6._2_2_ = (int)((ulong)pcVar12 >> 0x10);
              local_6._0_2_ = (char *)pcVar12;
              pcVar7 = (char *)((int)param_1 + 0xc4);
              if (*pcVar7 != '\0') {
                pcVar9 = pcVar7;
                do {
                  if ((*(byte *)(*pcVar9 + 0xa87) & 2) != 0) {
                    *pcVar9 = *pcVar9 + -0x20;
                  }
                  pcVar9 = pcVar9 + 1;
                  local_6._0_2_ = pcVar7;
                } while (*pcVar9 != '\0');
              }
              iVar11 = 0;
              cVar5 = *(char *)((int)param_1 + 0xc4);
              while (cVar5 != '\0') {
                iVar11 = iVar11 + 1;
                cVar5 = *(char *)((int)param_1 + 0xc4 + iVar11);
              }
              while ((0 < iVar11 && (*(char *)((int)param_1 + iVar11 + 0xc3) < '!'))) {
                iVar11 = iVar11 + -1;
              }
              *(undefined1 *)((int)param_1 + iVar11 + 0xc4) = 0;
              pSVar8 = (String *)((int)local_a + 0x1c);
              goto LAB_1018_09b6;
            }
          }
          else if (iVar6 == 8) {
            local_6 = pcVar12;
            if (local_a._2_2_ != 0 || (int)local_a != 0) {
              pSVar1 = (String *)CONCAT22(local_a._2_2_,(String *)((int)local_a + 0x28));
              iVar11 = str_IsEmpty(pSVar1);
              pcVar12 = local_6;
              if (iVar11 == 0) {
                str_AssignCStr((String *)CONCAT22(local_a._2_2_,(String *)(iVar2 + 0x28)),"\r\n");
                pcVar12 = local_6;
              }
              local_6._2_2_ = (int)((ulong)pcVar12 >> 0x10);
              local_6._0_2_ = (char *)pcVar12;
              pcVar7 = (char *)((int)param_1 + 0xc4);
              if (*pcVar7 != '\0') {
                pcVar9 = pcVar7;
                do {
                  if ((*(byte *)(*pcVar9 + 0xa87) & 2) != 0) {
                    *pcVar9 = *pcVar9 + -0x20;
                  }
                  pcVar9 = pcVar9 + 1;
                  local_6._0_2_ = pcVar7;
                } while (*pcVar9 != '\0');
              }
              iVar11 = 0;
              cVar5 = *(char *)((int)param_1 + 0xc4);
              while (cVar5 != '\0') {
                iVar11 = iVar11 + 1;
                cVar5 = *(char *)((int)param_1 + 0xc4 + iVar11);
              }
              while ((0 < iVar11 && (*(char *)((int)param_1 + iVar11 + 0xc3) < '!'))) {
                iVar11 = iVar11 + -1;
              }
              *(undefined1 *)((int)param_1 + iVar11 + 0xc4) = 0;
              pSVar8 = (String *)((int)local_a + 0x28);
              goto LAB_1018_09b6;
            }
          }
          else {
LAB_1018_0894:
            local_6 = pcVar12;
          }
        }
        else if (iVar6 == 0x20) {
          local_6 = pcVar12;
          if (local_a._2_2_ != 0 || (int)local_a != 0) {
            pSVar1 = (String *)CONCAT22(local_a._2_2_,(String *)((int)local_a + 0x40));
            iVar11 = str_IsEmpty(pSVar1);
            if (iVar11 == 0) {
              str_AssignCStr((String *)CONCAT22(local_a._2_2_,(String *)(iVar2 + 0x40)),"\r\n");
            }
            iVar11 = 0;
            cVar5 = *(char *)((int)param_1 + 0xc4);
            while (cVar5 != '\0') {
              iVar11 = iVar11 + 1;
              cVar5 = *(char *)((int)param_1 + 0xc4 + iVar11);
            }
            while ((0 < iVar11 && (*(char *)((int)param_1 + iVar11 + 0xc3) < '!'))) {
              iVar11 = iVar11 + -1;
            }
            *(undefined1 *)((int)param_1 + iVar11 + 0xc4) = 0;
            pSVar8 = (String *)((int)local_a + 0x40);
            goto LAB_1018_09b6;
          }
        }
        else if (iVar6 == 0x40) {
          local_6 = pcVar12;
          if (local_a._2_2_ != 0 || (int)local_a != 0) {
            iVar11 = (int)local_a + 0x4c;
LAB_1018_0c73:
            local_6 = pcVar12;
            vep_ReadChar((int)param_1,param_1._2_2_,iVar11,iVar3,local_34,unaff_SS);
            uVar4 = local_a;
          }
        }
        else if (iVar6 == 0x80) {
          local_6 = pcVar12;
          if (local_a._2_2_ != 0 || (int)local_a != 0) {
            iVar11 = (int)local_a + 0x34;
            goto LAB_1018_0c73;
          }
        }
        else if (iVar6 == 0x81) {
          local_6 = pcVar12;
          if (local_a._2_2_ != 0 || (int)local_a != 0) {
            pSVar1 = (String *)CONCAT22(local_a._2_2_,(String *)((int)local_a + 0x58));
            iVar11 = str_IsEmpty(pSVar1);
            if (iVar11 != 0) {
              pcVar7 = (char *)((int)param_1 + 0xc4);
              if (*pcVar7 != '\0') {
                pcVar9 = pcVar7;
                do {
                  if ((*(byte *)(*pcVar9 + 0xa87) & 2) != 0) {
                    *pcVar9 = *pcVar9 + -0x20;
                  }
                  pcVar9 = pcVar9 + 1;
                  local_6._0_2_ = pcVar7;
                } while (*pcVar9 != '\0');
              }
              iVar11 = 0;
              cVar5 = *(char *)((int)param_1 + 0xc4);
              while (cVar5 != '\0') {
                iVar11 = iVar11 + 1;
                cVar5 = *(char *)((int)param_1 + 0xc4 + iVar11);
              }
              while ((0 < iVar11 && (*(char *)((int)param_1 + iVar11 + 0xc3) < '!'))) {
                iVar11 = iVar11 + -1;
              }
              *(undefined1 *)((int)param_1 + iVar11 + 0xc4) = 0;
              str_AssignCStr((String *)
                             CONCAT22((int)((ulong)local_a >> 0x10),(String *)((int)local_a + 0x58))
                             ,(char *)CONCAT22(param_1._2_2_,(char *)((int)param_1 + 0xc4)));
            }
            *(undefined2 *)((int)local_a + 0x66) = 1;
            uVar4 = local_a;
          }
        }
        else {
          if (iVar6 != 0x82) goto LAB_1018_0894;
          local_6 = pcVar12;
          if (local_a._2_2_ != 0 || (int)local_a != 0) {
            pSVar1 = (String *)CONCAT22(local_a._2_2_,(String *)((int)local_a + 0x58));
            iVar11 = str_IsEmpty(pSVar1);
            if (iVar11 != 0) {
              pcVar7 = (char *)((int)param_1 + 0xc4);
              if (*pcVar7 != '\0') {
                pcVar9 = pcVar7;
                do {
                  if ((*(byte *)(*pcVar9 + 0xa87) & 2) != 0) {
                    *pcVar9 = *pcVar9 + -0x20;
                  }
                  pcVar9 = pcVar9 + 1;
                  local_6._0_2_ = pcVar7;
                } while (*pcVar9 != '\0');
              }
              iVar11 = 0;
              cVar5 = *(char *)((int)param_1 + 0xc4);
              while (cVar5 != '\0') {
                iVar11 = iVar11 + 1;
                cVar5 = *(char *)((int)param_1 + 0xc4 + iVar11);
              }
              while ((0 < iVar11 && (*(char *)((int)param_1 + iVar11 + 0xc3) < '!'))) {
                iVar11 = iVar11 + -1;
              }
              *(undefined1 *)((int)param_1 + iVar11 + 0xc4) = 0;
              str_AssignCStr((String *)
                             CONCAT22((int)((ulong)local_a >> 0x10),(String *)((int)local_a + 0x58))
                             ,(char *)CONCAT22(param_1._2_2_,(char *)((int)param_1 + 0xc4)));
            }
            *(undefined2 *)((int)local_a + 0x68) = 1;
            uVar4 = local_a;
          }
        }
        local_a = uVar4;
        iVar11 = 0;
      }
      iVar6 = vep_ReadSourceLine((int)param_1,param_1._2_2_,local_34,unaff_SS);
      uVar4 = local_a;
      pcVar12 = local_6;
    }
    uVar10 = 1;
  }
  local_6 = pcVar12;
  ifstream_vbase_dtor(local_2c,unaff_SS);
  ios_dtor(local_2c,unaff_SS);
  return uVar10;
}



// ==== 1018:0e2e  vep_ReadChar ====

/* [vep] istream_get */

undefined2 __stdcall16far
vep_ReadChar(undefined4 param_1,String *param_2,undefined2 param_3,undefined2 param_4)

{
  char *pcVar1;
  bool bVar2;
  bool bVar3;
  char cVar4;
  undefined2 uVar5;
  char *pcVar6;
  uint uVar7;
  int iVar8;
  int local_6;
  
  bVar3 = false;
  bVar2 = false;
  local_6 = 0;
  pcVar6 = (char *)((int)param_1 + 0xc4);
  uVar7 = 0xffff;
  do {
    if (uVar7 == 0) break;
    uVar7 = uVar7 - 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
  } while (*pcVar1 != '\0');
  if (0 < (int)(~uVar7 - 1)) {
    local_6 = 0;
    do {
      if (*(char *)(local_6 + (int)param_1 + 0xc4) == '{') break;
      local_6 = local_6 + 1;
    } while (local_6 < (int)(~uVar7 - 1));
  }
  if (*(char *)((int)param_1 + 0xc4 + local_6) == '{') {
    str_AssignCStr(param_2,(char *)CONCAT22(param_1._2_2_,(char *)((int)param_1 + local_6 + 0xc5)));
    bVar2 = true;
  }
  do {
    iVar8 = 0;
    do {
      uVar5 = istream_get(param_3,param_4);
      cVar4 = (char)uVar5;
      if (cVar4 == '{') {
        bVar2 = true;
      }
      else {
        if (cVar4 == '}') {
          bVar3 = true;
          break;
        }
        if (bVar2) {
          if (cVar4 == '\n') {
            *(undefined1 *)((int)param_1 + iVar8 + 0xc4) = 0xd;
            iVar8 = iVar8 + 1;
          }
          *(char *)((int)param_1 + iVar8 + 0xc4) = cVar4;
          iVar8 = iVar8 + 1;
        }
        else {
          uVar5 = param_4;
        }
      }
    } while (iVar8 < 0xfe);
    if (iVar8 != 0) {
      *(undefined1 *)((int)param_1 + iVar8 + 0xc4) = 0;
      uVar5 = str_AssignCStr(param_2,(char *)CONCAT22(param_1._2_2_,(char *)((int)param_1 + 0xc4)));
    }
    if (bVar3) {
      return uVar5;
    }
  } while( true );
}



// ==== 1018:0f3c  ini_ReadValueA ====

/* [app]  */

void __stdcall16far ini_ReadValueA(undefined4 param_1,long param_2,int param_3,int param_4)

{
  int iVar1;
  undefined2 uVar2;
  
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_4 == 0 && param_3 == 0) || (param_2 == 0)) {
    *(undefined4 *)(iVar1 + 0x92) = 0;
    *(undefined4 *)(iVar1 + 0x96) = 0;
  }
  else {
    *(int *)(iVar1 + 0x92) = param_3;
    *(int *)(iVar1 + 0x94) = param_4;
    *(undefined2 *)(iVar1 + 0x96) = (int)param_2;
    *(undefined2 *)(iVar1 + 0x98) = param_2._2_2_;
  }
  return;
}



// ==== 1018:0f88  ini_ReadValueB ====

/* [app]  */

void __stdcall16far ini_ReadValueB(undefined4 param_1,long param_2,int param_3,int param_4)

{
  int iVar1;
  undefined2 uVar2;
  
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_4 == 0 && param_3 == 0) || (param_2 == 0)) {
    *(undefined4 *)(iVar1 + 0x9a) = 0;
    *(undefined4 *)(iVar1 + 0x9e) = 0;
  }
  else {
    *(int *)(iVar1 + 0x9a) = param_3;
    *(int *)(iVar1 + 0x9c) = param_4;
    *(undefined2 *)(iVar1 + 0x9e) = (int)param_2;
    *(undefined2 *)(iVar1 + 0xa0) = param_2._2_2_;
  }
  return;
}



// ==== 1018:0fd4  ini_ReadValueC ====

/* [app]  */

void __stdcall16far ini_ReadValueC(undefined4 param_1,long param_2,int param_3,int param_4)

{
  int iVar1;
  undefined2 uVar2;
  
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_4 == 0 && param_3 == 0) || (param_2 == 0)) {
    *(undefined4 *)(iVar1 + 0xa2) = 0;
    *(undefined4 *)(iVar1 + 0xa6) = 0;
  }
  else {
    *(int *)(iVar1 + 0xa2) = param_3;
    *(int *)(iVar1 + 0xa4) = param_4;
    *(undefined2 *)(iVar1 + 0xa6) = (int)param_2;
    *(undefined2 *)(iVar1 + 0xa8) = param_2._2_2_;
  }
  return;
}



// ==== 1018:1020  ini_ReadValueD ====

/* [app]  */

void __stdcall16far ini_ReadValueD(undefined4 param_1,long param_2,int param_3,int param_4)

{
  int iVar1;
  undefined2 uVar2;
  
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_4 == 0 && param_3 == 0) || (param_2 == 0)) {
    *(undefined4 *)(iVar1 + 0xaa) = 0;
    *(undefined4 *)(iVar1 + 0xae) = 0;
  }
  else {
    *(int *)(iVar1 + 0xaa) = param_3;
    *(int *)(iVar1 + 0xac) = param_4;
    *(undefined2 *)(iVar1 + 0xae) = (int)param_2;
    *(undefined2 *)(iVar1 + 0xb0) = param_2._2_2_;
  }
  return;
}



// ==== 1018:106c  ini_ReadValueE ====

/* [app]  */

void __stdcall16far ini_ReadValueE(undefined4 param_1,long param_2,int param_3,int param_4)

{
  int iVar1;
  undefined2 uVar2;
  
  iVar1 = (int)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_4 == 0 && param_3 == 0) || (param_2 == 0)) {
    *(undefined4 *)(iVar1 + 0xb2) = 0;
    *(undefined4 *)(iVar1 + 0xb6) = 0;
  }
  else {
    *(int *)(iVar1 + 0xb2) = param_3;
    *(int *)(iVar1 + 0xb4) = param_4;
    *(undefined2 *)(iVar1 + 0xb6) = (int)param_2;
    *(undefined2 *)(iVar1 + 0xb8) = param_2._2_2_;
  }
  return;
}



// ==== 1018:10b8  vet_RegisterBuiltin ====

/* [vet] (vm; handler; ctx; name) */

int __stdcall16far
vet_RegisterBuiltin(VetVM *this,long param_2,int param_3,int param_4,char *param_5)

{
  bool bVar1;
  int iVar2;
  undefined2 unaff_SI;
  undefined2 unaff_DI;
  int iVar3;
  undefined2 uVar4;
  undefined4 uVar5;
  int local_6;
  int local_4;
  
  uVar5 = CONCAT22(unaff_DI,unaff_SI);
  if ((DAT_1030_2598 & 1) == 0) {
    DAT_1030_2598 = DAT_1030_2598 | 1;
    str_ctor((String *)0x10280058);
    atexit(0x79ac,0x1018);
  }
  str_AppendCStr((String *)0x10280058,param_5);
  if (((VetVM *)this)->nodes != (void *)0x0) {
    local_4 = 0;
    iVar3 = ((VetVM *)this)->nodeCount + -1;
    if (-1 < iVar3) {
      do {
        local_6 = local_4 + iVar3 >> 1;
        iVar2 = str_Compare(*(String **)
                             *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_6 * 4),0x58
                            ,uVar5);
        if (iVar2 == 0) {
          bVar1 = true;
          goto LAB_1018_1165;
        }
        if (iVar2 < 1) {
          local_4 = local_6 + 1;
        }
        else {
          iVar3 = local_6 + -1;
        }
      } while (local_4 <= iVar3);
    }
  }
  local_6 = ((VetVM *)this)->nodeCount + 1;
  bVar1 = false;
LAB_1018_1165:
  if (bVar1) {
    if ((param_4 == 0 && param_3 == 0) || (param_2 == 0)) {
      uVar5 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_6 * 4);
      *(undefined4 *)((int)uVar5 + 0x18) = 0;
      uVar5 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_6 * 4);
      uVar4 = (undefined2)((ulong)uVar5 >> 0x10);
      iVar3 = (int)uVar5;
      *(undefined2 *)(iVar3 + 0x1e) = 0;
      *(undefined2 *)(iVar3 + 0x1c) = 0;
    }
    else {
      uVar5 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_6 * 4);
      uVar4 = (undefined2)((ulong)uVar5 >> 0x10);
      iVar3 = (int)uVar5;
      *(int *)(iVar3 + 0x18) = param_3;
      *(int *)(iVar3 + 0x1a) = param_4;
      uVar5 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_6 * 4);
      uVar4 = (undefined2)((ulong)uVar5 >> 0x10);
      iVar3 = (int)uVar5;
      *(undefined2 *)(iVar3 + 0x1c) = (int)param_2;
      *(undefined2 *)(iVar3 + 0x1e) = param_2._2_2_;
    }
  }
  else {
    local_6 = -1;
  }
  return local_6;
}



// ==== 1018:1204  vet_VM_ctor ====

/* [vet] vtable 1010:2d12 */

VetVM * __stdcall16far vet_VM_ctor(VetVM *this,void *param_2,undefined4 param_3)

{
  short *psVar1;
  undefined2 uVar2;
  int unaff_SI;
  int iVar3;
  String *pSVar4;
  short *psVar5;
  undefined4 uVar6;
  undefined2 in_stack_0000000a;
  
  *(undefined2 *)&this->vtable = 0x2d12;
  *(undefined2 *)((int)&((VetVM *)this)->vtable + 2) = 0x1010;
  list_ctor(((VetVM *)this)->listA,this._2_2_);
  list_ctor(((VetVM *)this)->pending,this._2_2_);
  str_ctor((String *)CONCAT22(this._2_2_,((VetVM *)this)->curName));
  str_ctor((String *)CONCAT22(this._2_2_,((VetVM *)this)->curDesc));
  str_ctor((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x30));
  str_ctor((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x3c));
  str_ctor((String *)CONCAT22(this._2_2_,((VetVM *)this)->curS1));
  str_ctor((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x54));
  str_ctor((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x60));
  str_ctor((String *)CONCAT22(this._2_2_,((VetVM *)this)->curS2));
  str_ctor((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x82));
  str_ctor((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x1de));
  pSVar4 = (String *)&((VetVM *)this)->field_0x1f0;
  iVar3 = 0x10;
  do {
    str_ctor((String *)CONCAT22(this._2_2_,pSVar4));
    pSVar4 = pSVar4 + 1;
    iVar3 = iVar3 + -1;
  } while (iVar3 != 0);
  code_ctor((Code *)CONCAT22(this._2_2_,((VetVM *)this)->code1));
  code_ctor((Code *)CONCAT22(this._2_2_,((VetVM *)this)->code2));
  *(undefined2 *)&this->vtable = 0x82a6;
  *(undefined2 *)((int)&((VetVM *)this)->vtable + 2) = 0x1018;
  ((VetVM *)this + 1)->vtable = _param_2;
  str_AppendCStr((String *)CONCAT22(this._2_2_,((VetVM *)this)->curName),"0");
  str_AppendCStr((String *)CONCAT22(this._2_2_,((VetVM *)this)->curDesc),"");
  str_AppendCStr((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x30),"");
  str_AppendCStr((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x3c),"");
  str_AppendCStr((String *)CONCAT22(this._2_2_,((VetVM *)this)->curS1),"");
  str_AppendCStr((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x54),"");
  str_AppendCStr((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x60),"");
  str_AppendCStr((String *)CONCAT22(this._2_2_,((VetVM *)this)->curS2),"");
  ((VetVM *)this)->nodeFlag2 = 0;
  ((VetVM *)this)->nodeFlag4 = 0;
  ((VetVM *)this)->current = (void *)0x0;
  *(undefined2 *)&((VetVM *)this)->field_0xba = 0;
  *(undefined2 *)&((VetVM *)this)->field_0xbc = 0;
  ((VetVM *)this)->exprMode = 0;
  *(undefined2 *)&((VetVM *)this)->field_0xc0 = 0;
  *(undefined2 *)&((VetVM *)this)->field_0xc2 = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x2da = 0;
  ((VetVM *)this)->returning = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x1c6 = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x1c8 = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x1ca = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x1cc = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x1ce = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x1d0 = 0;
  ((VetVM *)this)->f_01d2 = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x1d4 = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x1d6 = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x1d8 = 0;
  ((VetVM *)this)->busyFlags = 0;
  ((VetVM *)this)->pc = 0;
  str_AppendCStr((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x1de),"1.01");
  ((VetVM *)this)->state1ea = 0;
  ((VetVM *)this)->setDone = 0;
  ((VetVM *)this)->gosubDepth = 0;
  ((VetVM *)this)->entered = 1;
  ((VetVM *)this)->looping = 0;
  *(undefined4 *)&((VetVM *)this)->field_0x9a = 0;
  *(undefined4 *)&((VetVM *)this)->field_0x9e = 0;
  *(undefined4 *)&((VetVM *)this)->field_0xa2 = 0;
  *(undefined4 *)&((VetVM *)this)->field_0xa6 = 0;
  ((VetVM *)this)->f_00b2 = 0;
  ((VetVM *)this)->f_00b6 = 0;
  ((VetVM *)this)->nodes = (void *)0x0;
  ((VetVM *)this)->nodeCount = 0;
  ((VetVM *)this)->currentNode = 0;
  ((VetVM *)this)->startNode = 0;
  psVar5 = ((VetVM *)this)->gosubNode;
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
    psVar1 = psVar5;
    psVar5 = psVar5 + 2;
    psVar1[0] = 0;
    psVar1[1] = 0;
  }
  psVar5 = ((VetVM *)this)->gosubPos;
  for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
    psVar1 = psVar5;
    psVar5 = psVar5 + 1;
    *psVar1 = 0;
  }
  uVar6 = list_RemoveHead(((VetVM *)this)->listA,this._2_2_);
  uVar2 = (undefined2)((ulong)uVar6 >> 0x10);
  *(int *)&((VetVM *)this)->current = (int)uVar6;
  *(undefined2 *)((int)&((VetVM *)this)->current + 2) = uVar2;
  vet_SetCurrentNode(this,1,CONCAT22(uVar2,*(undefined2 *)&((VetVM *)this)->current));
  vet_EnterNode(this,((VetVM *)this)->startNode,unaff_SI);
  ((VetVM *)this)->running = 1;
  vet_InitGlobals(this,unaff_SI);
  psVar5 = ((VetVM *)this)->gosubNode;
  for (iVar3 = 1; iVar3 != 0; iVar3 = iVar3 + -1) {
    psVar1 = psVar5;
    psVar5 = psVar5 + 1;
    *psVar1 = 0;
  }
  ((VetVM *)this)->pc = 0;
  ((VetVM *)this)->setDone = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x90 = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x8e = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x2d4 = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x2d2 = 0;
  ((VetVM *)this)->running = 1;
  ((VetVM *)this)->entered = 1;
  uVar2 = TIMEGETTIME(0x1018);
  srand(uVar2);
  return this;
}



// ==== 1018:1564  vet_Reset ====

/* [vet] frees nodes and lists */

void __stdcall16far vet_Reset(VetVM *this,undefined2 param_2)

{
  int iVar1;
  undefined2 unaff_SS;
  long lVar2;
  void **local_16;
  undefined2 uStack_14;
  void **local_12;
  undefined2 uStack_10;
  void **local_e;
  undefined2 uStack_c;
  int local_a;
  int local_8;
  int local_4;
  
  *(undefined2 *)&this->vtable = 0x82a6;
  *(undefined2 *)((int)&((VetVM *)this)->vtable + 2) = 0x1018;
  vet_FreeNodes(this);
  lVar2 = list_RemoveHead(((VetVM *)this)->pending,this._2_2_);
  local_4 = (int)((ulong)lVar2 >> 0x10);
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
      local_4 = local_8;
      lVar2 = CONCAT22(local_8,local_a);
    } while (local_8 != 0 || local_a != 0);
  }
  ((VetVM *)this)->gosubDepth = 0;
  ((VetVM *)this)->setDone = 0;
  lVar2 = list_RemoveHead(((VetVM *)this)->listA,this._2_2_);
  while (lVar2 != 0) {
    _local_12 = (void **)CONCAT22(this._2_2_,((VetVM *)this)->listA);
    list_DeleteHead(((VetVM *)this)->listA,this._2_2_);
    lVar2 = list_RemoveHead(_local_12);
  }
  lVar2 = list_RemoveHead(((VetVM *)this)->pending,this._2_2_);
  while (lVar2 != 0) {
    _local_16 = (void **)CONCAT22(this._2_2_,((VetVM *)this)->pending);
    list_DeleteHead(((VetVM *)this)->pending,this._2_2_);
    lVar2 = list_RemoveHead(_local_16);
  }
  code_dtor((Code *)CONCAT22(this._2_2_,((VetVM *)this)->code2));
  code_dtor((Code *)CONCAT22(this._2_2_,((VetVM *)this)->code1));
  __vec_ctor(0xb684,0x1010,0xc0010,&((VetVM *)this)->field_0x1f0,this._2_2_);
  vetnode_dtor((VetNode *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x1de));
  vetnode_dtor((VetNode *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x82));
  vetnode_dtor((VetNode *)CONCAT22(this._2_2_,((VetVM *)this)->curS2));
  vetnode_dtor((VetNode *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x60));
  vetnode_dtor((VetNode *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x54));
  vetnode_dtor((VetNode *)CONCAT22(this._2_2_,((VetVM *)this)->curS1));
  vetnode_dtor((VetNode *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x3c));
  vetnode_dtor((VetNode *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x30));
  vetnode_dtor((VetNode *)CONCAT22(this._2_2_,((VetVM *)this)->curDesc));
  vetnode_dtor((VetNode *)CONCAT22(this._2_2_,((VetVM *)this)->curName));
  list_RemoveAll(((VetVM *)this)->pending,this._2_2_);
  list_RemoveAll(((VetVM *)this)->listA,this._2_2_);
  *(undefined2 *)&this->vtable = 0x2d12;
  *(undefined2 *)((int)&((VetVM *)this)->vtable + 2) = 0x1010;
  return;
}



// ==== 1018:1764  vet_Start ====

/* [vet] statics + enter start node (+0x2e4) */

undefined2 __stdcall16far vet_Start(VetVM *this,undefined2 param_2)

{
  short *psVar1;
  undefined2 uVar2;
  int iVar3;
  int unaff_SI;
  short *psVar4;
  undefined2 unaff_SS;
  undefined4 uVar5;
  void **local_a;
  undefined2 uStack_8;
  int local_6;
  int local_4;
  
  if ((DAT_1030_2599 & 1) == 0) {
    DAT_1030_2599 = DAT_1030_2599 | 1;
    str_ctor((String *)0x10280064);
    atexit(0x79a0,0x1018);
  }
  if ((DAT_1030_2599 & 2) == 0) {
    DAT_1030_2599 = DAT_1030_2599 | 2;
    str_ctor((String *)0x10280070);
    atexit(0x7994,0x1018);
  }
  if ((DAT_1030_2599 & 4) == 0) {
    DAT_1030_2599 = DAT_1030_2599 | 4;
    str_ctor((String *)0x1028007c);
    atexit(0x7988,0x1018);
  }
  uVar5 = list_RemoveHead(((VetVM *)this)->listA,this._2_2_);
  uVar2 = (undefined2)((ulong)uVar5 >> 0x10);
  *(int *)&((VetVM *)this)->current = (int)uVar5;
  *(undefined2 *)((int)&((VetVM *)this)->current + 2) = uVar2;
  vet_SetCurrentNode(this,1,CONCAT22(uVar2,*(undefined2 *)&((VetVM *)this)->current));
  vet_EnterNode(this,((VetVM *)this)->startNode,unaff_SI);
  ((VetVM *)this)->running = 1;
  vet_InitGlobals(this,unaff_SI);
  psVar4 = ((VetVM *)this)->gosubNode;
  for (iVar3 = 1; iVar3 != 0; iVar3 = iVar3 + -1) {
    psVar1 = psVar4;
    psVar4 = psVar4 + 1;
    *psVar1 = 0;
  }
  ((VetVM *)this)->pc = 0;
  ((VetVM *)this)->setDone = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x90 = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x8e = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x2d4 = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x2d2 = 0;
  ((VetVM *)this)->running = 1;
  ((VetVM *)this)->entered = 1;
  uVar2 = TIMEGETTIME(0x1018);
  srand(uVar2);
  uVar5 = list_RemoveHead(((VetVM *)this)->listA,this._2_2_);
  iVar3 = (int)((ulong)uVar5 >> 0x10);
  *(int *)&((VetVM *)this)->current = (int)uVar5;
  *(int *)((int)&((VetVM *)this)->current + 2) = iVar3;
  if (iVar3 == 0 && *(int *)&((VetVM *)this)->current == 0) {
    return 0;
  }
  do {
    vet_SetCurrentNode(this,0,(long)((VetVM *)this)->current);
    vet_BuildRuntime(this,1,(String *)CONCAT22(this._2_2_,((VetVM *)this)->curName));
    local_6 = 0;
    iVar3 = str_Length((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x30));
    local_4 = iVar3;
    do {
      vep_ClassifyStatement
                (this,0x7c,0x1028,100,0x1028,0x70,0x1028,&local_6,unaff_SS,
                 &((VetVM *)this)->field_0x30,this._2_2_);
      vet_InitRuntimeNames(this,(String *)0x10280070);
      vet_InitRuntimeNames(this,(String *)0x10280064);
    } while (local_6 < iVar3);
    local_6 = 0;
    iVar3 = str_Length((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x3c));
    local_4 = iVar3;
    do {
      vep_ClassifyStatement
                (this,0x7c,0x1028,100,0x1028,0x70,0x1028,&local_6,unaff_SS,
                 &((VetVM *)this)->field_0x3c,this._2_2_);
      vet_InitRuntimeNames(this,(String *)0x10280070);
      vet_InitRuntimeNames(this,(String *)0x10280064);
    } while (local_6 < iVar3);
    _local_a = (void **)CONCAT22(this._2_2_,&((VetVM *)this)->current);
    list_Next(((VetVM *)this)->listA,this._2_2_,&((VetVM *)this)->current,this._2_2_);
  } while (*_local_a != (void *)0x0);
  uVar5 = list_RemoveHead(((VetVM *)this)->listA,this._2_2_);
  iVar3 = (int)((ulong)uVar5 >> 0x10);
  *(int *)&((VetVM *)this)->current = (int)uVar5;
  *(int *)((int)&((VetVM *)this)->current + 2) = iVar3;
  if (iVar3 != 0 || *(int *)&((VetVM *)this)->current != 0) {
    vet_SetCurrentNode(this,0,(long)((VetVM *)this)->current);
  }
  return 1;
}



// ==== 1018:19e4  vet_InitRuntimeNames ====

/* [vet] called by vet_Start (inferred) */

undefined2 __stdcall16far vet_InitRuntimeNames(VetVM *this,String *param_2)

{
  int unaff_SI;
  int iVar1;
  int iVar2;
  undefined2 unaff_SS;
  char local_28 [32];
  int local_8;
  int local_6;
  char local_3;
  
  if ((DAT_1030_259a & 1) == 0) {
    DAT_1030_259a = DAT_1030_259a | 1;
    str_ctor((String *)0x10280088);
    atexit(0x797c,0x1018);
  }
  iVar1 = 0;
  do {
    local_8 = 1;
    while( true ) {
      local_3 = str_CharAt(param_2,iVar1,unaff_SI);
      if ((local_3 == '\0') || ((*(byte *)(local_3 + 0xa87) & 7) != 0)) break;
      iVar1 = iVar1 + 1;
    }
    iVar2 = 0;
    local_6 = iVar1;
    if (local_3 != '\0') {
      do {
        if ((((*(byte *)(local_3 + 0xa87) & 7) == 0) && (local_3 != '.')) && (local_3 != '_'))
        break;
        if ((*(byte *)(local_3 + 0xa87) & 4) == 0) {
          local_8 = 0;
        }
        if (iVar2 < 0x1f) {
          local_28[iVar2] = local_3;
          iVar2 = iVar2 + 1;
        }
        iVar1 = iVar1 + 1;
        local_3 = str_CharAt(param_2,iVar1,unaff_SI);
      } while (local_3 != '\0');
      local_6 = iVar1;
    }
    if ((iVar2 != 0) && (local_8 == 0)) {
      local_28[iVar2] = '\0';
      str_AppendCStr((String *)0x10280088,(char *)CONCAT22(unaff_SS,local_28));
      vet_BuildRuntime(this,1,(String *)0x10280088);
    }
    if (local_3 == '\0') {
      return 1;
    }
    iVar1 = local_6;
  } while( true );
}



// ==== 1018:1ad2  vep_Compile ====

/* WARNING: Removing unreachable block (ram,0x10181b3a) */
/* [vep] compiles VEP source into nodes (vetnode_ctor; sprintf diagnostics) */

undefined2 __stdcall16far vep_Compile(VetVM *param_1,int param_2)

{
  byte *pbVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  undefined4 *puVar4;
  bool bVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  VetNode *pVVar8;
  int iVar9;
  int iVar10;
  uint uVar11;
  undefined2 in_DX;
  undefined2 extraout_DX;
  undefined2 extraout_DX_00;
  undefined2 extraout_DX_01;
  undefined2 extraout_DX_02;
  undefined2 extraout_DX_03;
  undefined2 extraout_DX_04;
  undefined2 extraout_DX_05;
  void *pvVar12;
  undefined2 unaff_SI;
  undefined2 *puVar13;
  undefined2 unaff_DI;
  undefined2 *puVar14;
  undefined4 *puVar15;
  undefined2 uVar16;
  undefined2 unaff_SS;
  undefined4 uVar17;
  undefined4 uVar18;
  undefined4 uVar19;
  undefined1 local_118 [256];
  void *local_18;
  int local_14;
  int local_12;
  int iStack_10;
  undefined4 local_e;
  undefined4 local_a;
  undefined4 local_6;
  
  uVar19 = CONCAT22(unaff_DI,unaff_SI);
  if (((VetVM *)param_1)->nodes != (void *)0x0) {
    vet_FreeNodes(param_1);
    ((VetVM *)param_1)->nodes = (void *)0x0;
    in_DX = extraout_DX;
  }
  ((VetVM *)param_1)->nodeCount = ((VetVM *)param_1)->f_01d2;
  uVar6 = operator_new();
  *(undefined2 *)&((VetVM *)param_1)->nodes = uVar6;
  *(undefined2 *)((int)&((VetVM *)param_1)->nodes + 2) = in_DX;
                    /* WARNING: Load size is inaccurate */
  puVar13 = ((VetVM *)param_1)->nodes;
  for (iVar9 = (((VetVM *)param_1)->nodeCount & 0x3fffU) << 1; iVar9 != 0; iVar9 = iVar9 + -1) {
    puVar2 = puVar13;
    puVar13 = puVar13 + 1;
    *puVar2 = 0;
  }
  local_18 = (void *)list_RemoveHead(((VetVM *)param_1)->pending,param_1._2_2_);
  uVar17 = list_GetData(((VetVM *)param_1)->pending,param_1._2_2_,local_18);
  for (iStack_10 = 0;
      (local_6 = uVar17, local_18 != (void *)0x0 &&
      (local_6._2_2_ = (int)((ulong)uVar17 >> 0x10), iStack_10 < ((VetVM *)param_1)->nodeCount));
      iStack_10 = iStack_10 + 1) {
    uVar6 = local_6._2_2_;
    uVar7 = operator_new();
    uVar16 = (undefined2)((ulong)((VetVM *)param_1)->nodes >> 0x10);
    pvVar12 = (void *)((VetVM *)param_1)->nodes;
    *(undefined2 *)((int)pvVar12 + iStack_10 * 4) = uVar7;
    *(undefined2 *)((int)pvVar12 + iStack_10 * 4 + 2) = uVar6;
    uVar6 = (undefined2)((ulong)((VetVM *)param_1)->nodes >> 0x10);
    pvVar12 = (void *)((VetVM *)param_1)->nodes;
    puVar15 = (undefined4 *)*(undefined2 *)((int)pvVar12 + iStack_10 * 4);
    iVar9 = *(int *)((int)pvVar12 + iStack_10 * 4 + 2);
    for (iVar10 = 9; iVar10 != 0; iVar10 = iVar10 + -1) {
      puVar4 = puVar15;
      puVar15 = puVar15 + 1;
      *puVar4 = 0;
    }
    pVVar8 = (VetNode *)operator_new();
    local_a = (VetNode *)CONCAT22(iVar9,pVVar8);
    if (iVar9 == 0 && pVVar8 == (VetNode *)0x0) {
      *(undefined4 *)*(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4) = 0;
      uVar6 = 0;
      uVar17 = local_6;
    }
    else {
      uVar17 = vetnode_copy_ctor((VetNode *)CONCAT22(iVar9,pVVar8),
                                 CONCAT22(local_6._2_2_,(int)local_6 + 4));
      uVar6 = (undefined2)((ulong)uVar17 >> 0x10);
      puVar2 = (undefined2 *)*(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4)
      ;
      *puVar2 = (int)uVar17;
      ((undefined2 *)puVar2)[1] = uVar6;
      uVar17 = local_6;
    }
    local_6._2_2_ = (int)((ulong)uVar17 >> 0x10);
    local_6._0_2_ = (int)uVar17;
    uVar18 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
    *(undefined2 *)((int)uVar18 + 6) = *(undefined2 *)((int)local_6 + 0x10);
    uVar18 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
    *(undefined2 *)((int)uVar18 + 8) = *(undefined2 *)((int)local_6 + 0x12);
    uVar18 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
    *(undefined2 *)((int)uVar18 + 10) = *(undefined2 *)((int)local_6 + 0x14);
    uVar18 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
    *(undefined2 *)((int)uVar18 + 4) = 2;
    uVar18 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
    *(undefined4 *)((int)uVar18 + 0xc) = 0;
    uVar18 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
    uVar7 = (undefined2)((ulong)uVar18 >> 0x10);
    iVar9 = (int)uVar18;
    *(undefined2 *)(iVar9 + 0x22) = 0;
    *(undefined2 *)(iVar9 + 0x20) = 0;
    uVar18 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
    local_6 = uVar17;
    if (0 < *(int *)((int)uVar18 + 10)) {
      uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
      uVar16 = (undefined2)((ulong)uVar17 >> 0x10);
      iVar9 = (int)uVar17;
      uVar7 = operator_new();
      *(undefined2 *)(iVar9 + 0x20) = uVar7;
      *(undefined2 *)(iVar9 + 0x22) = uVar6;
      uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
      uVar7 = (undefined2)((ulong)uVar17 >> 0x10);
      iVar9 = (int)uVar17;
      puVar2 = (undefined2 *)*(undefined4 *)(iVar9 + 0x20);
      puVar13 = (undefined2 *)*(undefined2 *)((int)local_6 + 0x16);
      uVar6 = *(undefined2 *)((int)local_6 + 0x18);
      uVar16 = (undefined2)((ulong)puVar2 >> 0x10);
      puVar14 = (undefined2 *)puVar2;
      for (uVar11 = *(uint *)(iVar9 + 10) & 0x7fff; uVar11 != 0; uVar11 = uVar11 - 1) {
        puVar3 = puVar14;
        puVar14 = puVar14 + 1;
        puVar2 = puVar13;
        puVar13 = puVar13 + 1;
        *puVar3 = *puVar2;
      }
      for (iVar9 = 0; iVar9 != 0; iVar9 = iVar9 + -1) {
        puVar3 = puVar14;
        puVar14 = (undefined2 *)((int)puVar14 + 1);
        puVar2 = puVar13;
        puVar13 = (undefined2 *)((int)puVar13 + 1);
        *(undefined1 *)puVar3 = *(undefined1 *)puVar2;
      }
    }
    uVar17 = list_Next(((VetVM *)param_1)->pending,param_1._2_2_,&local_18,unaff_SS);
  }
  local_18 = (void *)list_RemoveHead(((VetVM *)param_1)->listA,param_1._2_2_);
  local_e = list_GetData(((VetVM *)param_1)->listA,param_1._2_2_,local_18);
  local_12 = 0;
  iStack_10 = 0;
  local_14 = 0;
  do {
    if (local_18 == (void *)0x0) {
      return 1;
    }
    ((VetVM *)param_1)->current = local_18;
    vet_SetCurrentNode(param_1,0,(long)local_18);
    uVar6 = extraout_DX_00;
    if (((VetVM *)param_1)->nodes != (void *)0x0) {
      iVar9 = 0;
      iVar10 = ((VetVM *)param_1)->nodeCount + -1;
      if (-1 < iVar10) {
        local_6._0_2_ = iVar10;
        do {
          iStack_10 = (int)local_6 + iVar9 >> 1;
          local_6._2_2_ = iVar9;
          uVar17 = str_Compare(*(String **)
                                *(undefined4 *)
                                 ((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4),
                               (int)local_e + 4,uVar19);
          uVar6 = (undefined2)((ulong)uVar17 >> 0x10);
          if ((int)uVar17 == 0) {
            bVar5 = true;
            goto LAB_1018_1e46;
          }
          if ((int)uVar17 < 1) {
            iVar9 = iStack_10 + 1;
          }
          else {
            local_6._0_2_ = iStack_10 + -1;
            iVar9 = local_6._2_2_;
          }
        } while (iVar9 <= (int)local_6);
      }
    }
    iStack_10 = ((VetVM *)param_1)->nodeCount + 1;
    bVar5 = false;
LAB_1018_1e46:
    if (!bVar5) {
      str_GetData((String *)CONCAT22((int)((ulong)local_e >> 0x10),(String *)((int)local_e + 4)));
      uVar6 = extraout_DX_01;
      sprintf();
      if ((((VetVM *)param_1)->f_00b2 != 0) && (((VetVM *)param_1)->f_00b6 != 0)) {
        callback_Thunk0e(((VetVM *)param_1)->f_00b2,local_118,unaff_SS,0xb,
                         ((VetVM *)param_1)->f_00b6);
        uVar6 = extraout_DX_02;
      }
    }
    if (((VetVM *)param_1)->nodeCount <= iStack_10) {
      str_GetData((String *)CONCAT22((int)((ulong)local_e >> 0x10),(String *)((int)local_e + 4)));
      uVar6 = extraout_DX_03;
      sprintf(local_118);
      if ((((VetVM *)param_1)->f_00b2 != 0) && (((VetVM *)param_1)->f_00b6 != 0)) {
        callback_Thunk0e(((VetVM *)param_1)->f_00b2,local_118,unaff_SS,0xc,
                         ((VetVM *)param_1)->f_00b6);
        uVar6 = extraout_DX_04;
      }
    }
    uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
    uVar7 = (undefined2)((ulong)uVar17 >> 0x10);
    iVar9 = (int)uVar17;
    if ((*(int *)(iVar9 + 4) == 1) && (*(long *)(iVar9 + 0xc) != 0)) {
      str_GetData((String *)CONCAT22((int)((ulong)local_e >> 0x10),(String *)((int)local_e + 4)));
      sprintf();
      if ((((VetVM *)param_1)->f_00b2 != 0) && (((VetVM *)param_1)->f_00b6 != 0)) {
        callback_Thunk0e(((VetVM *)param_1)->f_00b2,local_118,unaff_SS,0xd,
                         ((VetVM *)param_1)->f_00b6);
      }
      vep_FreeCompilerState((VetVM *)param_1,param_1._2_2_,iStack_10);
      uVar6 = extraout_DX_05;
    }
    uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
    *(undefined2 *)((int)uVar17 + 4) = 1;
    uVar7 = operator_new();
    uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
    uVar16 = (undefined2)((ulong)uVar17 >> 0x10);
    iVar9 = (int)uVar17;
    *(undefined2 *)(iVar9 + 0xc) = uVar7;
    *(undefined2 *)(iVar9 + 0xe) = uVar6;
    uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
    uVar6 = (undefined2)((ulong)uVar17 >> 0x10);
    iVar9 = (int)uVar17;
    puVar15 = (undefined4 *)*(undefined2 *)(iVar9 + 0xc);
    iVar9 = *(int *)(iVar9 + 0xe);
    for (iVar10 = 7; iVar10 != 0; iVar10 = iVar10 + -1) {
      puVar4 = puVar15;
      puVar15 = puVar15 + 1;
      *puVar4 = 0;
    }
    pVVar8 = (VetNode *)operator_new();
    local_a = (VetNode *)CONCAT22(iVar9,pVVar8);
    if (iVar9 == 0 && pVVar8 == (VetNode *)0x0) {
      uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
      *(undefined4 *)*(undefined4 *)((int)uVar17 + 0xc) = 0;
    }
    else {
      uVar18 = vetnode_copy_ctor((VetNode *)CONCAT22(iVar9,pVVar8),
                                 CONCAT22((int)((ulong)local_e >> 0x10),(int)local_e + 0x10));
      uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
      puVar2 = (undefined2 *)*(undefined4 *)((int)uVar17 + 0xc);
      *puVar2 = (int)uVar18;
      ((undefined2 *)puVar2)[1] = (int)((ulong)uVar18 >> 0x10);
    }
    uVar18 = vep_CompileNode((VetVM *)param_1,param_1._2_2_,(int)local_e + 0x1c);
    uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
    uVar17 = *(undefined4 *)((int)uVar17 + 0xc);
    uVar6 = (undefined2)((ulong)uVar17 >> 0x10);
    iVar9 = (int)uVar17;
    *(undefined2 *)(iVar9 + 4) = (int)uVar18;
    *(undefined2 *)(iVar9 + 6) = (int)((ulong)uVar18 >> 0x10);
    uVar18 = vep_CompileNode((VetVM *)param_1,param_1._2_2_,(int)local_e + 0x28);
    iVar9 = (int)((ulong)uVar18 >> 0x10);
    uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
    uVar17 = *(undefined4 *)((int)uVar17 + 0xc);
    uVar6 = (undefined2)((ulong)uVar17 >> 0x10);
    iVar10 = (int)uVar17;
    *(undefined2 *)(iVar10 + 8) = (int)uVar18;
    *(int *)(iVar10 + 10) = iVar9;
    if (param_2 == 0) {
      pVVar8 = (VetNode *)operator_new();
      local_a = (VetNode *)CONCAT22(iVar9,pVVar8);
      if (iVar9 != 0 || pVVar8 != (VetNode *)0x0) {
        uVar17 = vetnode_ctor((VetNode *)CONCAT22(iVar9,pVVar8),"");
        goto LAB_1018_20dd;
      }
LAB_1018_20fc:
      iVar9 = 0;
      uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
      uVar17 = *(undefined4 *)((int)uVar17 + 0xc);
      *(undefined4 *)((int)uVar17 + 0xc) = 0;
    }
    else {
      pVVar8 = (VetNode *)operator_new();
      local_a = (VetNode *)CONCAT22(iVar9,pVVar8);
      if (iVar9 == 0 && pVVar8 == (VetNode *)0x0) goto LAB_1018_20fc;
      uVar17 = vetnode_copy_ctor((VetNode *)CONCAT22(iVar9,pVVar8),
                                 CONCAT22((int)((ulong)local_e >> 0x10),(int)local_e + 0x34));
LAB_1018_20dd:
      iVar9 = (int)((ulong)uVar17 >> 0x10);
      uVar18 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
      uVar18 = *(undefined4 *)((int)uVar18 + 0xc);
      uVar6 = (undefined2)((ulong)uVar18 >> 0x10);
      iVar10 = (int)uVar18;
      *(undefined2 *)(iVar10 + 0xc) = (int)uVar17;
      *(int *)(iVar10 + 0xe) = iVar9;
    }
    pVVar8 = (VetNode *)operator_new();
    local_a = (VetNode *)CONCAT22(iVar9,pVVar8);
    if (iVar9 == 0 && pVVar8 == (VetNode *)0x0) {
      uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
      uVar17 = *(undefined4 *)((int)uVar17 + 0xc);
      *(undefined4 *)((int)uVar17 + 0x10) = 0;
    }
    else {
      uVar18 = vetnode_copy_ctor((VetNode *)CONCAT22(iVar9,pVVar8),
                                 CONCAT22((int)((ulong)local_e >> 0x10),(int)local_e + 0x58));
      uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
      uVar17 = *(undefined4 *)((int)uVar17 + 0xc);
      uVar6 = (undefined2)((ulong)uVar17 >> 0x10);
      iVar9 = (int)uVar17;
      *(undefined2 *)(iVar9 + 0x10) = (int)uVar18;
      *(undefined2 *)(iVar9 + 0x12) = (int)((ulong)uVar18 >> 0x10);
    }
    uVar6 = (undefined2)((ulong)local_e >> 0x10);
    iVar9 = (int)local_e;
    if (*(int *)(iVar9 + 100) != 0) {
      uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
      uVar17 = *(undefined4 *)((int)uVar17 + 0xc);
      pbVar1 = (byte *)((int)uVar17 + 0x14);
      *pbVar1 = *pbVar1 | 1;
    }
    if (*(int *)(iVar9 + 0x66) != 0) {
      uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
      uVar17 = *(undefined4 *)((int)uVar17 + 0xc);
      pbVar1 = (byte *)((int)uVar17 + 0x14);
      *pbVar1 = *pbVar1 | 2;
    }
    if (*(int *)(iVar9 + 0x68) != 0) {
      uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
      uVar17 = *(undefined4 *)((int)uVar17 + 0xc);
      pbVar1 = (byte *)((int)uVar17 + 0x14);
      *pbVar1 = *pbVar1 | 4;
    }
    if (local_14 == 0) {
      ((VetVM *)param_1)->startNode = iStack_10;
    }
    else {
      uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + iStack_10 * 4);
      uVar17 = *(undefined4 *)((int)uVar17 + 0xc);
      *(int *)((int)uVar17 + 0x1a) = local_12;
      uVar17 = *(undefined4 *)((int)(void *)((VetVM *)param_1)->nodes + local_12 * 4);
      uVar17 = *(undefined4 *)((int)uVar17 + 0xc);
      *(int *)((int)uVar17 + 0x18) = iStack_10;
    }
    local_14 = 1;
    local_12 = iStack_10;
    local_e = list_Next(((VetVM *)param_1)->listA,param_1._2_2_,&local_18,unaff_SS);
  } while( true );
}



// ==== 1018:2292  vet_FreeNodes ====

/* [vet]  */

void __stdcall16far vet_FreeNodes(VetVM *this)

{
  long lVar1;
  undefined4 *puVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  VetVM *pVVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_CS;
  int local_8;
  
  uVar7 = (undefined2)((ulong)this >> 0x10);
  pVVar6 = (VetVM *)this;
  local_8 = 0;
  if (pVVar6->nodes != (void *)0x0) {
    if (0 < pVVar6->nodeCount) {
      iVar5 = 0;
      do {
        lVar1 = *(long *)((int)(void *)pVVar6->nodes + iVar5);
        if (lVar1 != 0) {
          uVar8 = (undefined2)((ulong)lVar1 >> 0x10);
          iVar4 = (int)lVar1;
          if ((*(int *)(iVar4 + 4) == 1) && (*(long *)(iVar4 + 0xc) != 0)) {
            puVar2 = *(undefined4 **)*(undefined4 *)(iVar4 + 0xc);
            if (puVar2 != (undefined4 *)0x0) {
              (*(code *)*(undefined2 *)(undefined2 *)*puVar2)
                        (unaff_CS,(undefined4 *)puVar2,(int)((ulong)puVar2 >> 0x10),1);
            }
            uVar3 = *(undefined4 *)((int)(void *)pVVar6->nodes + iVar5);
            uVar3 = *(undefined4 *)((int)uVar3 + 0xc);
            puVar2 = (undefined4 *)*(long *)((int)uVar3 + 4);
            if (puVar2 != (undefined4 *)0x0) {
              (*(code *)*(undefined2 *)(undefined2 *)*puVar2)
                        (unaff_CS,(undefined4 *)puVar2,(int)((ulong)puVar2 >> 0x10),1);
            }
            uVar3 = *(undefined4 *)((int)(void *)pVVar6->nodes + iVar5);
            uVar3 = *(undefined4 *)((int)uVar3 + 0xc);
            puVar2 = (undefined4 *)*(long *)((int)uVar3 + 8);
            if (puVar2 != (undefined4 *)0x0) {
              (*(code *)*(undefined2 *)(undefined2 *)*puVar2)
                        (unaff_CS,(undefined4 *)puVar2,(int)((ulong)puVar2 >> 0x10),1);
            }
            uVar3 = *(undefined4 *)((int)(void *)pVVar6->nodes + iVar5);
            uVar3 = *(undefined4 *)((int)uVar3 + 0xc);
            puVar2 = (undefined4 *)*(long *)((int)uVar3 + 0xc);
            if (puVar2 != (undefined4 *)0x0) {
              (*(code *)*(undefined2 *)(undefined2 *)*puVar2)
                        (unaff_CS,(undefined4 *)puVar2,(int)((ulong)puVar2 >> 0x10),1);
            }
            uVar3 = *(undefined4 *)((int)(void *)pVVar6->nodes + iVar5);
            uVar3 = *(undefined4 *)((int)uVar3 + 0xc);
            puVar2 = (undefined4 *)*(long *)((int)uVar3 + 0x10);
            if (puVar2 != (undefined4 *)0x0) {
              (*(code *)*(undefined2 *)(undefined2 *)*puVar2)
                        (unaff_CS,(undefined4 *)puVar2,(int)((ulong)puVar2 >> 0x10),1);
            }
            uVar3 = *(undefined4 *)((int)(void *)pVVar6->nodes + iVar5);
            unaff_CS = 0x1000;
            operator_delete(*(undefined4 *)((int)uVar3 + 0xc));
          }
          uVar3 = *(undefined4 *)((int)(void *)pVVar6->nodes + iVar5);
          uVar8 = (undefined2)((ulong)uVar3 >> 0x10);
          iVar4 = (int)uVar3;
          if (*(long *)(iVar4 + 0x20) != 0) {
            unaff_CS = 0x1000;
            operator_delete(*(undefined4 *)(iVar4 + 0x20));
          }
          puVar2 = *(undefined4 **)*(undefined4 *)((int)(void *)pVVar6->nodes + iVar5);
          if (puVar2 != (undefined4 *)0x0) {
            (*(code *)*(undefined2 *)(undefined2 *)*puVar2)
                      (unaff_CS,(undefined4 *)puVar2,(int)((ulong)puVar2 >> 0x10),1);
          }
          unaff_CS = 0x1000;
          operator_delete();
        }
        iVar5 = iVar5 + 4;
        local_8 = local_8 + 1;
      } while (local_8 < pVVar6->nodeCount);
    }
    operator_delete(pVVar6->nodes);
    pVVar6->nodes = (void *)0x0;
  }
  return;
}



// ==== 1018:2454  vep_FreeCompilerState ====

/* [vep] (inferred) */

void __stdcall16far vep_FreeCompilerState(int param_1,undefined2 param_2,int param_3)

{
  long *plVar1;
  undefined4 *puVar2;
  undefined2 *puVar3;
  undefined4 uVar4;
  
  if (*(long *)(param_1 + 0x2de) != 0) {
    param_3 = param_3 * 4;
    uVar4 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 0x2de) + param_3);
    plVar1 = (long *)*(long *)((int)uVar4 + 0xc);
    if (plVar1 != (long *)0x0) {
      puVar2 = (undefined4 *)*plVar1;
      if (puVar2 != (undefined4 *)0x0) {
        puVar3 = (undefined2 *)(undefined2 *)*puVar2;
        (*(code *)*puVar3)();
      }
      uVar4 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 0x2de) + param_3);
      *(undefined4 *)*(undefined4 *)((int)uVar4 + 0xc) = 0;
      uVar4 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 0x2de) + param_3);
      uVar4 = *(undefined4 *)((int)uVar4 + 0xc);
      puVar2 = (undefined4 *)*(long *)((int)uVar4 + 4);
      if (puVar2 != (undefined4 *)0x0) {
        puVar3 = (undefined2 *)(undefined2 *)*puVar2;
        (*(code *)*puVar3)();
      }
      uVar4 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 0x2de) + param_3);
      uVar4 = *(undefined4 *)((int)uVar4 + 0xc);
      *(undefined4 *)((int)uVar4 + 4) = 0;
      uVar4 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 0x2de) + param_3);
      uVar4 = *(undefined4 *)((int)uVar4 + 0xc);
      puVar2 = (undefined4 *)*(long *)((int)uVar4 + 8);
      if (puVar2 != (undefined4 *)0x0) {
        puVar3 = (undefined2 *)(undefined2 *)*puVar2;
        (*(code *)*puVar3)();
      }
      uVar4 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 0x2de) + param_3);
      uVar4 = *(undefined4 *)((int)uVar4 + 0xc);
      *(undefined4 *)((int)uVar4 + 8) = 0;
      uVar4 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 0x2de) + param_3);
      uVar4 = *(undefined4 *)((int)uVar4 + 0xc);
      puVar2 = (undefined4 *)*(long *)((int)uVar4 + 0xc);
      if (puVar2 != (undefined4 *)0x0) {
        puVar3 = (undefined2 *)(undefined2 *)*puVar2;
        (*(code *)*puVar3)();
      }
      uVar4 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 0x2de) + param_3);
      uVar4 = *(undefined4 *)((int)uVar4 + 0xc);
      *(undefined4 *)((int)uVar4 + 0xc) = 0;
      uVar4 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 0x2de) + param_3);
      uVar4 = *(undefined4 *)((int)uVar4 + 0xc);
      puVar2 = (undefined4 *)*(long *)((int)uVar4 + 0x10);
      if (puVar2 != (undefined4 *)0x0) {
        puVar3 = (undefined2 *)(undefined2 *)*puVar2;
        (*(code *)*puVar3)();
      }
      uVar4 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 0x2de) + param_3);
      uVar4 = *(undefined4 *)((int)uVar4 + 0xc);
      *(undefined4 *)((int)uVar4 + 0x10) = 0;
      uVar4 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 0x2de) + param_3);
      operator_delete(*(undefined4 *)((int)uVar4 + 0xc));
      uVar4 = *(undefined4 *)((int)*(undefined4 *)(param_1 + 0x2de) + param_3);
      *(undefined4 *)((int)uVar4 + 0xc) = 0;
    }
  }
  return;
}



// ==== 1018:2620  vep_CompileNode ====

/* [vep] (inferred) */

Code * __stdcall16far vep_CompileNode(undefined4 param_1,String *param_2)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  undefined2 extraout_DX;
  undefined2 uVar4;
  undefined2 extraout_DX_00;
  undefined2 extraout_DX_01;
  undefined2 extraout_DX_02;
  undefined2 unaff_SI;
  undefined2 unaff_DI;
  Code *pCVar5;
  undefined2 unaff_SS;
  undefined4 uVar6;
  Code *pCVar7;
  undefined4 uVar8;
  undefined1 local_110 [256];
  int local_10;
  int local_e;
  int local_c;
  Code *local_a;
  undefined2 local_8;
  int local_6;
  int local_4;
  
  uVar8 = CONCAT22(unaff_DI,unaff_SI);
  local_e = 0;
  uVar6 = str_Length(param_2);
  local_10 = (int)uVar6;
  if ((DAT_1030_259b & 1) == 0) {
    DAT_1030_259b = DAT_1030_259b | 1;
    str_ctor((String *)0x10280094);
    uVar4 = extraout_DX;
    atexit(0x7970,0x18);
    uVar6 = CONCAT22(uVar4,local_10);
  }
  local_10 = (int)uVar6;
  if ((DAT_1030_259b & 2) == 0) {
    DAT_1030_259b = DAT_1030_259b | 2;
    str_ctor((String *)0x102800a0);
    uVar4 = extraout_DX_00;
    atexit(0x7964,0x18);
    uVar6 = CONCAT22(uVar4,local_10);
  }
  local_10 = (int)uVar6;
  if ((DAT_1030_259b & 4) == 0) {
    DAT_1030_259b = DAT_1030_259b | 4;
    str_ctor((String *)0x102800ac);
    uVar4 = extraout_DX_01;
    atexit(0x7958,0x18);
    uVar6 = CONCAT22(uVar4,local_10);
  }
  local_10 = (int)uVar6;
  if ((DAT_1030_259b & 8) == 0) {
    DAT_1030_259b = DAT_1030_259b | 8;
    str_ctor((String *)0x102800b8);
    uVar4 = extraout_DX_02;
    atexit(0x794c,0x18);
    uVar6 = CONCAT22(uVar4,local_10);
  }
  iVar2 = (int)((ulong)uVar6 >> 0x10);
  local_10 = (int)uVar6;
  local_6 = operator_new(0xe);
  local_4 = iVar2;
  if (iVar2 == 0 && local_6 == 0) {
    pCVar7 = (Code *)0x0;
  }
  else {
    pCVar7 = (Code *)code_ctor((Code *)CONCAT13((char)((uint)iVar2 >> 8),
                                                CONCAT12((char)iVar2,local_6)));
  }
  if (local_10 != 0) {
    do {
      local_8 = (undefined2)((ulong)pCVar7 >> 0x10);
      pCVar5 = (Code *)pCVar7;
      local_4 = vep_ClassifyStatement
                          ((int)param_1,param_1._2_2_,0x102800b8,0xa0,0x1028,0xac,0x1028,&local_e,
                           unaff_SS,(String *)param_2,(char)((ulong)param_2 >> 0x10));
      if (local_4 != 0) {
        code_AppendByte((Code *)CONCAT22(local_8,pCVar5),0x81);
        code_AppendWord((Code *)CONCAT22(local_8,pCVar5),local_4);
        vep_CompileStatement((int)param_1,param_1._2_2_,0x82,0xac,0x1028,pCVar5,(char)local_8);
        vep_CompileStatement((int)param_1,param_1._2_2_,0x85,0xa0,0x1028,pCVar5,(char)local_8);
        iVar2 = str_Length((String *)0x102800b8);
        if (iVar2 != 0) {
          code_AppendByte((Code *)CONCAT22(local_8,pCVar5),0x86);
          if (*(long *)((int)param_1 + 0x2de) != 0) {
            local_4 = 0;
            iVar2 = *(int *)((int)param_1 + 0x2e2) + -1;
            if (-1 < iVar2) {
              local_a = pCVar5;
              local_6 = iVar2;
              do {
                local_c = local_4 + iVar2 >> 1;
                iVar3 = str_Compare(*(String **)
                                     *(undefined4 *)
                                      ((int)*(undefined4 *)((int)param_1 + 0x2de) + local_c * 4),
                                    0xb8,uVar8);
                pCVar5 = local_a;
                if (iVar3 == 0) {
                  bVar1 = true;
                  goto LAB_1018_2828;
                }
                if (iVar3 < 1) {
                  local_4 = local_c + 1;
                }
                else {
                  iVar2 = local_c + -1;
                }
              } while (local_4 <= iVar2);
            }
          }
          local_c = *(int *)((int)param_1 + 0x2e2) + 1;
          bVar1 = false;
LAB_1018_2828:
          if (bVar1) {
            code_AppendWord((Code *)CONCAT22(local_8,pCVar5),local_c);
          }
          else {
            code_AppendWord((Code *)CONCAT22(local_8,pCVar5),*(int *)((int)param_1 + 0x2e2) + 1);
            str_GetData((String *)0x102800b8);
            sprintf(local_110);
            if ((*(long *)((int)param_1 + 0xb2) != 0) && (*(long *)((int)param_1 + 0xb6) != 0)) {
              callback_Thunk0e((int)*(undefined4 *)((int)param_1 + 0xb2),
                               (int)((ulong)*(undefined4 *)((int)param_1 + 0xb2) >> 0x10),local_110,
                               unaff_SS,4,(int)*(undefined4 *)((int)param_1 + 0xb6),
                               (char)((ulong)*(undefined4 *)((int)param_1 + 0xb6) >> 0x10));
            }
          }
        }
      }
      code_AppendByte((Code *)CONCAT22(local_8,pCVar5),0x88);
      pCVar7 = (Code *)CONCAT22(local_8,pCVar5);
    } while (local_e < local_10);
  }
  return pCVar7;
}



// ==== 1018:28c8  vep_CompileStatement ====

/* [vep] (inferred) */

void __stdcall16far
vep_CompileStatement(undefined4 param_1,char param_2,String *param_3,Code *param_4)

{
  bool bVar1;
  byte bVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined1 extraout_DL;
  undefined2 unaff_SI;
  undefined2 unaff_DI;
  undefined2 unaff_SS;
  undefined1 uVar6;
  undefined1 uVar7;
  undefined4 uVar8;
  int local_12;
  int local_10;
  int local_e;
  int local_c;
  int local_a;
  byte local_7;
  int local_6;
  undefined2 local_4;
  
  uVar8 = CONCAT22(unaff_DI,unaff_SI);
  if ((DAT_1030_259c & 1) == 0) {
    DAT_1030_259c = DAT_1030_259c | 1;
    str_ctor((String *)0x102800c4);
    atexit(0x7940,0x18);
  }
  iVar3 = str_Length(param_3);
  if (iVar3 != 0) {
    if (param_2 != '\0') {
      code_AppendByte(param_4,param_2);
    }
    local_a = 0;
    do {
      local_7 = 0;
      local_6 = 0;
      while( true ) {
        bVar2 = str_CharAt(param_3,local_a,(int)uVar8);
        local_4 = CONCAT11(bVar2,(undefined1)local_4);
        if ((bVar2 == 0) || ((*(byte *)((char)bVar2 + 0xa87) & 8) == 0)) break;
        local_a = local_a + 1;
      }
      if ((bVar2 == 0x28) || (((bVar2 == 0x29 || (bVar2 == 0x5b)) || (bVar2 == 0x5d)))) {
        bVar1 = true;
      }
      else {
        bVar1 = false;
      }
      uVar6 = (undefined1)((ulong)param_3 >> 0x10);
      if (bVar1) {
        local_a = local_a + 1;
        local_7 = bVar2;
        code_AppendByte(param_4,0x89);
        local_4 = CONCAT11(local_7,(undefined1)local_4) | 0x8000;
        code_AppendByte(param_4,local_7 | 0x80);
LAB_1018_29b0:
        code_AppendByte(param_4,local_4._1_1_);
      }
      else {
        iVar3 = vep_ReadOperatorToken
                          (param_1,&local_12,unaff_SS,&local_10,unaff_SS,&local_e,unaff_SS,&local_7,
                           unaff_SS,&local_a,unaff_SS,(String *)param_3,uVar6);
        if (iVar3 != 0) {
          code_AppendByte(param_4,0x87);
          code_AppendByte(param_4,local_7 | 0x80);
          local_4 = CONCAT11(0x80,(undefined1)local_4);
          if (local_10 != 0) {
            local_4 = CONCAT11(0x81,(undefined1)local_4);
          }
          if (local_e != 0) {
            local_4 = local_4 | 0x400;
          }
          if (local_12 != 0) {
            local_4 = local_4 | 0x200;
          }
          goto LAB_1018_29b0;
        }
        iVar3 = vep_ReadIdentifier(param_1,0x102800c4,&local_a,unaff_SS,(String *)param_3,uVar6);
        if (iVar3 == 0) {
          iVar3 = str_Length((String *)0x102800c4);
          if (iVar3 != 0) {
            code_AppendByte(param_4,0x84);
            uVar5 = str_GetData((String *)0x102800c4);
            uVar5 = lib_crt_1000_3848(uVar5,extraout_DL);
            uVar6 = (undefined1)uVar5;
            uVar7 = (undefined1)((uint)uVar5 >> 8);
            goto LAB_1018_2b07;
          }
        }
        else {
          if (*(long *)((int)param_1 + 0x2de) != 0) {
            local_4 = 0;
            iVar3 = *(int *)((int)param_1 + 0x2e2) + -1;
            if (-1 < iVar3) {
              local_6 = iVar3;
              do {
                local_c = (int)(local_4 + iVar3) >> 1;
                iVar4 = str_Compare(*(String **)
                                     *(undefined4 *)
                                      ((int)*(undefined4 *)((int)param_1 + 0x2de) + local_c * 4),
                                    0xc4,uVar8);
                if (iVar4 == 0) {
                  bVar1 = true;
                  goto LAB_1018_2abd;
                }
                if (iVar4 < 1) {
                  local_4 = local_c + 1;
                }
                else {
                  iVar3 = local_c + -1;
                }
              } while ((int)local_4 <= iVar3);
            }
          }
          local_c = *(int *)((int)param_1 + 0x2e2) + 1;
          bVar1 = false;
LAB_1018_2abd:
          if (bVar1) {
            code_AppendByte(param_4,0x83);
            uVar6 = (undefined1)local_c;
            uVar7 = (undefined1)((uint)local_c >> 8);
LAB_1018_2b07:
            code_AppendWord(param_4,CONCAT11(uVar7,uVar6));
          }
        }
      }
      iVar3 = str_Length(param_3);
    } while (local_a < iVar3);
  }
  return;
}



// ==== 1018:2b26  vet_FindNode ====

/* [vet] (inferred) */

undefined2 __stdcall16far vet_FindNode(VetVM *this,int *param_2,undefined2 param_3)

{
  int iVar1;
  VetVM *pVVar2;
  undefined2 unaff_SI;
  undefined2 unaff_DI;
  undefined2 uVar3;
  undefined4 uVar4;
  int local_6;
  int local_4;
  
  uVar4 = CONCAT22(unaff_DI,unaff_SI);
  uVar3 = (undefined2)((ulong)this >> 0x10);
  pVVar2 = (VetVM *)this;
  if (pVVar2->nodes != (void *)0x0) {
    local_4 = 0;
    local_6 = pVVar2->nodeCount + -1;
    if (-1 < local_6) {
      do {
        *param_2 = local_4 + local_6 >> 1;
        iVar1 = str_Compare(*(String **)*(undefined4 *)(*param_2 * 4 + *(int *)&pVVar2->nodes),
                            param_3,uVar4);
        if (iVar1 == 0) {
          return 1;
        }
        if (iVar1 < 1) {
          local_4 = *param_2 + 1;
        }
        else {
          local_6 = *param_2 + -1;
        }
      } while (local_4 <= local_6);
    }
  }
  *param_2 = pVVar2->nodeCount + 1;
  return 0;
}



// ==== 1018:2bdc  vet_WriteCompiled ====

/* [vet] writes .VET via ostream_write */

undefined2 __stdcall16far vet_WriteCompiled(VetVM *this,undefined2 param_2,undefined4 param_3)

{
  undefined4 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 unaff_SI;
  int iVar4;
  undefined2 uVar5;
  undefined2 in_stack_0000000a;
  int local_6;
  
  local_6 = 0;
  ostream_write(param_2,in_stack_0000000a,2,&((VetVM *)this)->version,this._2_2_);
  ostream_write(param_2,in_stack_0000000a,2,&((VetVM *)this)->nodeCount,this._2_2_);
  ostream_write(param_2,in_stack_0000000a,2,&((VetVM *)this)->startNode,this._2_2_);
  if ((((VetVM *)this)->nodes != (void *)0x0) && (0 < ((VetVM *)this)->nodeCount)) {
    iVar4 = 0;
    do {
      puVar1 = (undefined4 *)*(long *)((int)(void *)((VetVM *)this)->nodes + iVar4);
      if (puVar1 != (undefined4 *)0x0) {
        str_AppendChar((String *)*puVar1,1,_param_2);
        uVar2 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
        ostream_write(param_2,in_stack_0000000a,2,
                      CONCAT22((int)((ulong)uVar2 >> 0x10),(int)uVar2 + 6));
        uVar2 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
        ostream_write(param_2,in_stack_0000000a,2,
                      CONCAT22((int)((ulong)uVar2 >> 0x10),(int)uVar2 + 8));
        uVar2 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
        ostream_write(param_2,in_stack_0000000a,2,
                      CONCAT22((int)((ulong)uVar2 >> 0x10),(int)uVar2 + 10));
        uVar2 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
        ostream_write(param_2,in_stack_0000000a,2,
                      CONCAT22((int)((ulong)uVar2 >> 0x10),(int)uVar2 + 4));
        uVar2 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
        uVar5 = (undefined2)((ulong)uVar2 >> 0x10);
        iVar3 = (int)uVar2;
        if (0 < *(int *)(iVar3 + 10)) {
          ostream_write(param_2,in_stack_0000000a,*(int *)(iVar3 + 10) * 2,
                        *(undefined4 *)(iVar3 + 0x20));
        }
        uVar2 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
        uVar5 = (undefined2)((ulong)uVar2 >> 0x10);
        iVar3 = (int)uVar2;
        if ((*(int *)(iVar3 + 4) == 1) && (*(long *)(iVar3 + 0xc) != 0)) {
          str_AppendChar(*(String **)*(undefined4 *)(iVar3 + 0xc),1,_param_2);
          uVar2 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
          uVar2 = *(undefined4 *)((int)uVar2 + 0xc);
          code_WriteToStream((Code *)*(undefined4 *)((int)uVar2 + 4),param_2,in_stack_0000000a,
                             unaff_SI);
          uVar2 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
          uVar2 = *(undefined4 *)((int)uVar2 + 0xc);
          code_WriteToStream((Code *)*(undefined4 *)((int)uVar2 + 8),param_2,in_stack_0000000a,
                             unaff_SI);
          uVar2 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
          uVar2 = *(undefined4 *)((int)uVar2 + 0xc);
          str_AppendChar((String *)*(undefined4 *)((int)uVar2 + 0xc),1,_param_2);
          uVar2 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
          uVar2 = *(undefined4 *)((int)uVar2 + 0xc);
          str_AppendChar((String *)*(undefined4 *)((int)uVar2 + 0x10),1,_param_2);
          uVar2 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
          uVar2 = *(undefined4 *)((int)uVar2 + 0xc);
          ostream_write(param_2,in_stack_0000000a,2,
                        CONCAT22((int)((ulong)uVar2 >> 0x10),(int)uVar2 + 0x14));
          uVar2 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
          uVar2 = *(undefined4 *)((int)uVar2 + 0xc);
          ostream_write(param_2,in_stack_0000000a,2,
                        CONCAT22((int)((ulong)uVar2 >> 0x10),(int)uVar2 + 0x16));
          uVar2 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
          uVar2 = *(undefined4 *)((int)uVar2 + 0xc);
          ostream_write(param_2,in_stack_0000000a,2,
                        CONCAT22((int)((ulong)uVar2 >> 0x10),(int)uVar2 + 0x1a));
          uVar2 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
          uVar2 = *(undefined4 *)((int)uVar2 + 0xc);
          ostream_write(param_2,in_stack_0000000a,2,
                        CONCAT22((int)((ulong)uVar2 >> 0x10),(int)uVar2 + 0x18));
        }
      }
      iVar4 = iVar4 + 4;
      local_6 = local_6 + 1;
    } while (local_6 < ((VetVM *)this)->nodeCount);
  }
  return 1;
}



// ==== 1018:2e58  vet_ReadCompiled ====

/* WARNING: Removing unreachable block (ram,0x10182f0f) */
/* [vet]  */

undefined2 __stdcall16far vet_ReadCompiled(VetVM *this,undefined4 *param_2)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  int extraout_DX;
  undefined2 extraout_DX_00;
  undefined2 extraout_DX_01;
  undefined2 extraout_DX_02;
  void *pvVar7;
  int iVar8;
  undefined2 *puVar9;
  undefined4 *puVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  undefined4 uVar12;
  undefined4 uVar13;
  undefined4 *puVar14;
  undefined2 uVar15;
  short *local_12;
  undefined2 uStack_10;
  short local_e;
  undefined2 local_c;
  int local_a;
  VetNode *local_8;
  int local_6;
  undefined2 local_4;
  
  local_c = 0;
  local_a = 0;
  ((VetVM *)this)->version = 4;
  puVar14 = (undefined4 *)param_2;
  uVar15 = (undefined2)((ulong)param_2 >> 0x10);
  istream_read(param_2,2,&((VetVM *)this)->version,this._2_2_);
  _local_12 = (int *)CONCAT22(this._2_2_,&((VetVM *)this)->nodeCount);
  istream_read(param_2,2,&((VetVM *)this)->nodeCount,this._2_2_);
  if (*_local_12 != 0) {
    istream_read(param_2,2,&local_e,unaff_SS);
    ((VetVM *)this)->startNode = local_e;
    iVar5 = extraout_DX;
    uVar3 = operator_new();
    *(undefined2 *)&((VetVM *)this)->nodes = uVar3;
    *(int *)((int)&((VetVM *)this)->nodes + 2) = iVar5;
    if (iVar5 != 0 || *(int *)&((VetVM *)this)->nodes != 0) {
                    /* WARNING: Load size is inaccurate */
      puVar9 = ((VetVM *)this)->nodes;
      uVar3 = *(undefined2 *)((int)&((VetVM *)this)->nodes + 2);
      for (iVar5 = (((VetVM *)this)->nodeCount & 0x3fffU) << 1; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar1 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar1 = 0;
      }
      if (0 < ((VetVM *)this)->nodeCount) {
        uVar3 = 0;
        local_4 = 0;
        iVar5 = 0;
        do {
          uVar4 = operator_new();
          uVar11 = (undefined2)((ulong)((VetVM *)this)->nodes >> 0x10);
          pvVar7 = (void *)((VetVM *)this)->nodes;
          *(undefined2 *)((int)pvVar7 + iVar5) = uVar4;
          *(undefined2 *)((int)pvVar7 + iVar5 + 2) = uVar3;
          if (*(long *)((int)(void *)((VetVM *)this)->nodes + iVar5) == 0) {
            return local_c;
          }
          uVar3 = (undefined2)((ulong)((VetVM *)this)->nodes >> 0x10);
          pvVar7 = (void *)((VetVM *)this)->nodes;
          puVar10 = (undefined4 *)*(undefined2 *)((int)pvVar7 + iVar5);
          iVar8 = *(int *)((int)pvVar7 + iVar5 + 2);
          for (iVar6 = 9; iVar6 != 0; iVar6 = iVar6 + -1) {
            puVar2 = puVar10;
            puVar10 = puVar10 + 1;
            *puVar2 = 0;
          }
          local_8 = (VetNode *)operator_new();
          local_6 = iVar8;
          if (iVar8 == 0 && local_8 == (VetNode *)0x0) {
            *(undefined4 *)*(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5) = 0;
          }
          else {
            uVar12 = vetnode_ctor((VetNode *)CONCAT22(iVar8,local_8),"");
            puVar1 = (undefined2 *)*(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            *puVar1 = (int)uVar12;
            ((undefined2 *)puVar1)[1] = (int)((ulong)uVar12 >> 0x10);
          }
          str_ReadFromStream(*(String **)
                              *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5),puVar14,
                             uVar15);
          uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
          istream_read(param_2,2,CONCAT22((int)((ulong)uVar12 >> 0x10),(int)uVar12 + 6));
          uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
          istream_read(param_2,2,CONCAT22((int)((ulong)uVar12 >> 0x10),(int)uVar12 + 8));
          uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
          istream_read(param_2,2,CONCAT22((int)((ulong)uVar12 >> 0x10),(int)uVar12 + 10));
          uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
          istream_read(param_2,2,CONCAT22((int)((ulong)uVar12 >> 0x10),(int)uVar12 + 4));
          uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
          uVar3 = extraout_DX_00;
          if (*(long *)((int)uVar12 + 0x20) != 0) {
            uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            operator_delete(*(undefined4 *)((int)uVar12 + 0x20));
            uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            *(undefined4 *)((int)uVar12 + 0x20) = 0;
          }
          uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
          if (0 < *(int *)((int)uVar12 + 10)) {
            uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            uVar11 = (undefined2)((ulong)uVar12 >> 0x10);
            iVar8 = (int)uVar12;
            uVar4 = operator_new();
            *(undefined2 *)(iVar8 + 0x20) = uVar4;
            *(undefined2 *)(iVar8 + 0x22) = uVar3;
            uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            uVar3 = (undefined2)((ulong)uVar12 >> 0x10);
            iVar8 = (int)uVar12;
            istream_read(param_2,*(int *)(iVar8 + 10) * 2,*(undefined4 *)(iVar8 + 0x20));
            uVar3 = extraout_DX_01;
          }
          uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
          if (*(int *)((int)uVar12 + 4) == 1) {
            uVar4 = operator_new();
            uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            uVar11 = (undefined2)((ulong)uVar12 >> 0x10);
            iVar8 = (int)uVar12;
            *(undefined2 *)(iVar8 + 0xc) = uVar4;
            *(undefined2 *)(iVar8 + 0xe) = uVar3;
            uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            if (*(long *)((int)uVar12 + 0xc) == 0) {
              return local_c;
            }
            uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            uVar3 = (undefined2)((ulong)uVar12 >> 0x10);
            iVar8 = (int)uVar12;
            puVar10 = (undefined4 *)*(undefined2 *)(iVar8 + 0xc);
            iVar8 = *(int *)(iVar8 + 0xe);
            for (iVar6 = 7; iVar6 != 0; iVar6 = iVar6 + -1) {
              puVar2 = puVar10;
              puVar10 = puVar10 + 1;
              *puVar2 = 0;
            }
            local_8 = (VetNode *)operator_new();
            local_6 = iVar8;
            if (iVar8 == 0 && local_8 == (VetNode *)0x0) {
              uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
              *(undefined4 *)*(undefined4 *)((int)uVar12 + 0xc) = 0;
              iVar8 = 0;
            }
            else {
              uVar13 = str_ctor((String *)CONCAT22(iVar8,local_8));
              iVar8 = (int)((ulong)uVar13 >> 0x10);
              uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
              puVar1 = (undefined2 *)*(undefined4 *)((int)uVar12 + 0xc);
              *puVar1 = (int)uVar13;
              ((undefined2 *)puVar1)[1] = iVar8;
            }
            local_8 = (VetNode *)operator_new();
            local_6 = iVar8;
            if (iVar8 == 0 && local_8 == (VetNode *)0x0) {
              uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
              uVar12 = *(undefined4 *)((int)uVar12 + 0xc);
              *(undefined4 *)((int)uVar12 + 4) = 0;
              iVar8 = 0;
            }
            else {
              uVar13 = code_ctor((Code *)CONCAT22(iVar8,local_8));
              iVar8 = (int)((ulong)uVar13 >> 0x10);
              uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
              uVar12 = *(undefined4 *)((int)uVar12 + 0xc);
              uVar3 = (undefined2)((ulong)uVar12 >> 0x10);
              iVar6 = (int)uVar12;
              *(undefined2 *)(iVar6 + 4) = (int)uVar13;
              *(int *)(iVar6 + 6) = iVar8;
            }
            local_8 = (VetNode *)operator_new();
            local_6 = iVar8;
            if (iVar8 == 0 && local_8 == (VetNode *)0x0) {
              uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
              uVar12 = *(undefined4 *)((int)uVar12 + 0xc);
              *(undefined4 *)((int)uVar12 + 8) = 0;
              iVar8 = 0;
            }
            else {
              uVar13 = code_ctor((Code *)CONCAT22(iVar8,local_8));
              iVar8 = (int)((ulong)uVar13 >> 0x10);
              uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
              uVar12 = *(undefined4 *)((int)uVar12 + 0xc);
              uVar3 = (undefined2)((ulong)uVar12 >> 0x10);
              iVar6 = (int)uVar12;
              *(undefined2 *)(iVar6 + 8) = (int)uVar13;
              *(int *)(iVar6 + 10) = iVar8;
            }
            local_8 = (VetNode *)operator_new();
            local_6 = iVar8;
            if (iVar8 == 0 && local_8 == (VetNode *)0x0) {
              uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
              uVar12 = *(undefined4 *)((int)uVar12 + 0xc);
              *(undefined4 *)((int)uVar12 + 0xc) = 0;
              iVar8 = 0;
            }
            else {
              uVar13 = str_ctor((String *)CONCAT22(iVar8,local_8));
              iVar8 = (int)((ulong)uVar13 >> 0x10);
              uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
              uVar12 = *(undefined4 *)((int)uVar12 + 0xc);
              uVar3 = (undefined2)((ulong)uVar12 >> 0x10);
              iVar6 = (int)uVar12;
              *(undefined2 *)(iVar6 + 0xc) = (int)uVar13;
              *(int *)(iVar6 + 0xe) = iVar8;
            }
            local_8 = (VetNode *)operator_new();
            local_6 = iVar8;
            if (iVar8 == 0 && local_8 == (VetNode *)0x0) {
              uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
              uVar12 = *(undefined4 *)((int)uVar12 + 0xc);
              *(undefined4 *)((int)uVar12 + 0x10) = 0;
            }
            else {
              uVar13 = str_ctor((String *)CONCAT22(iVar8,local_8));
              uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
              uVar12 = *(undefined4 *)((int)uVar12 + 0xc);
              uVar3 = (undefined2)((ulong)uVar12 >> 0x10);
              iVar8 = (int)uVar12;
              *(undefined2 *)(iVar8 + 0x10) = (int)uVar13;
              *(undefined2 *)(iVar8 + 0x12) = (int)((ulong)uVar13 >> 0x10);
            }
            uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            str_ReadFromStream(*(String **)*(undefined4 *)((int)uVar12 + 0xc),puVar14,uVar15);
            uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            uVar12 = *(undefined4 *)((int)uVar12 + 0xc);
            code_ReadFromStream((Code *)*(undefined4 *)((int)uVar12 + 4),param_2);
            uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            uVar12 = *(undefined4 *)((int)uVar12 + 0xc);
            code_ReadFromStream((Code *)*(undefined4 *)((int)uVar12 + 8),param_2);
            uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            uVar12 = *(undefined4 *)((int)uVar12 + 0xc);
            str_ReadFromStream((String *)*(undefined4 *)((int)uVar12 + 0xc),puVar14,uVar15);
            uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            uVar12 = *(undefined4 *)((int)uVar12 + 0xc);
            str_ReadFromStream((String *)*(undefined4 *)((int)uVar12 + 0x10),puVar14,uVar15);
            uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            uVar12 = *(undefined4 *)((int)uVar12 + 0xc);
            istream_read(param_2,2,CONCAT22((int)((ulong)uVar12 >> 0x10),(int)uVar12 + 0x14));
            uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            uVar12 = *(undefined4 *)((int)uVar12 + 0xc);
            istream_read(param_2,2,CONCAT22((int)((ulong)uVar12 >> 0x10),(int)uVar12 + 0x16));
            uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            uVar12 = *(undefined4 *)((int)uVar12 + 0xc);
            istream_read(param_2,2,CONCAT22((int)((ulong)uVar12 >> 0x10),(int)uVar12 + 0x1a));
            uVar12 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
            uVar12 = *(undefined4 *)((int)uVar12 + 0xc);
            istream_read(param_2,2,CONCAT22((int)((ulong)uVar12 >> 0x10),(int)uVar12 + 0x18));
            uVar3 = extraout_DX_02;
          }
          iVar5 = iVar5 + 4;
          local_a = local_a + 1;
        } while (local_a < ((VetVM *)this)->nodeCount);
      }
      local_c = 1;
    }
  }
  return local_c;
}



// ==== 1018:33fa  FUN_1018_33fa ====

undefined2 __stdcall16far
FUN_1018_33fa(VetVM *param_1,undefined4 param_2,int *param_3,undefined2 param_4,int param_5)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  int local_8;
  int local_6;
  int local_4;
  
  uVar3 = 0;
  local_8 = 0;
  *param_3 = 0;
  iVar1 = vet_GetVariable((VetVM *)CONCAT22((int)param_2,param_1),(int)((ulong)param_2 >> 0x10),
                          (int *)CONCAT22(unaff_SS,&local_8),(int *)CONCAT22(param_4,param_3),
                          param_5);
  if (iVar1 != 0) {
    if (0 < local_8) {
      local_4 = local_8;
      local_6 = rand();
      iVar1 = local_8;
      *param_3 = *param_3 + local_6 % (local_4 + 1);
      iVar2 = rand();
      *param_3 = *param_3 - iVar2 % (iVar1 + 1);
    }
    uVar3 = 1;
  }
  return uVar3;
}



// ==== 1018:3468  vet_SkipBalanced ====

/* [vet] token skipper; confirms operand sizes */

int __stdcall16far
vet_SkipBalanced(undefined2 param_1,undefined2 param_2,byte param_3,byte param_4,Code *param_5,
                undefined2 param_6)

{
  undefined2 unaff_SI;
  int iVar1;
  byte *unaff_SS;
  int local_8;
  byte local_5;
  int local_4;
  
  iVar1 = 1;
  do {
    local_4 = code_Tell((Code *)CONCAT22(param_6,param_5));
    local_8 = code_ReadByte((Code *)CONCAT22(param_6,param_5),&local_5,unaff_SS,unaff_SI);
    if (local_8 != 0) {
      switch(local_5) {
      case 0x81:
      case 0x83:
      case 0x84:
      case 0x86:
      case 0x87:
        code_Skip((Code *)CONCAT22(param_6,param_5),2);
        break;
      case 0x82:
      case 0x85:
        break;
      default:
        code_Seek((Code *)CONCAT22(param_6,param_5),local_4);
        local_8 = 0;
        break;
      case 0x89:
        code_ReadByte((Code *)CONCAT22(param_6,param_5),&local_5,unaff_SS,unaff_SI);
        code_Skip((Code *)CONCAT22(param_6,param_5),1);
        local_5 = local_5 & 0x7f;
        if (local_5 == param_4) {
          iVar1 = iVar1 + 1;
        }
        else if (local_5 == param_3) {
          iVar1 = iVar1 + -1;
        }
      }
    }
  } while ((local_8 != 0) && (0 < iVar1));
  return local_4;
}



// ==== 1018:3524  vet_EvalVariableRef ====

/* [vet]  */

int __stdcall16far vet_EvalVariableRef(VetVM *this,int *param_2,Code *param_3)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined2 *unaff_SI;
  bool bVar5;
  undefined2 unaff_DI;
  undefined2 uVar6;
  byte *unaff_SS;
  VetVM *pVVar7;
  undefined2 *puVar8;
  undefined2 *puVar9;
  int local_14;
  int local_12;
  int local_10;
  char local_d;
  int local_c;
  int local_a;
  int local_8;
  int local_6;
  undefined2 local_4;
  
  puVar9 = (undefined2 *)CONCAT22(unaff_DI,unaff_SI);
  *param_2 = 0;
  local_6 = code_ReadByte(param_3,&local_d,unaff_SS,unaff_SI);
  if (local_6 != 0) {
    if (local_d == -0x7d) {
      local_6 = code_ReadWordC(param_3,&local_10,puVar9);
      puVar8 = (undefined2 *)puVar9;
      if (local_6 != 0) {
        local_a = code_Tell(param_3);
        bVar5 = false;
        local_c = 0;
        local_12 = 0;
        local_8 = code_Tell(param_3);
        iVar3 = code_ReadByte(param_3,(int)&local_4 + 1,unaff_SS,puVar8);
        if ((iVar3 != 0) && (local_4._1_1_ == -0x77)) {
          code_ReadByte(param_3,(int)&local_4 + 1,unaff_SS,puVar8);
          if ((local_4._1_1_ & 0x7f) == 0x5b) {
            code_ReadByte(param_3,&local_4,unaff_SS,puVar8);
            bVar5 = true;
          }
        }
        if (bVar5) {
          local_6 = code_Tell(param_3);
        }
        else {
          code_Seek(param_3,local_8);
          local_6 = 0;
        }
        pVVar7 = (VetVM *)this;
        uVar6 = (undefined2)((ulong)this >> 0x10);
        iVar3 = local_c;
        if (0 < local_6) {
          iVar3 = 1;
          local_4 = vet_SkipBalanced(this,0x5d,0x5b,param_3);
          local_a = code_Tell(param_3);
          if (local_6 < local_4) {
            vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,&local_12),0,local_4,local_6,param_3);
          }
        }
        code_Seek(param_3,local_a);
        if (iVar3 == 0) {
          local_a = code_Tell(param_3);
          bVar5 = false;
          local_c = 0;
          local_14 = 0;
          local_8 = code_Tell(param_3);
          iVar3 = code_ReadByte(param_3,(int)&local_4 + 1,unaff_SS,puVar8);
          if ((iVar3 != 0) && (local_4._1_1_ == -0x77)) {
            code_ReadByte(param_3,(int)&local_4 + 1,unaff_SS,puVar8);
            if ((local_4._1_1_ & 0x7f) == 0x28) {
              code_ReadByte(param_3,&local_4,unaff_SS,puVar8);
              bVar5 = true;
            }
          }
          if (bVar5) {
            local_6 = code_Tell(param_3);
          }
          else {
            code_Seek(param_3,local_8);
            local_6 = 0;
          }
          iVar3 = local_c;
          if (0 < local_6) {
            iVar3 = 1;
            local_4 = vet_SkipBalanced(this,0x29,0x28,param_3);
            local_a = code_Tell(param_3);
            if (local_6 < local_4) {
              vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,&local_14),0,local_4,local_6,param_3)
              ;
            }
          }
          code_Seek(param_3,local_a);
          local_6 = iVar3;
          if (iVar3 == 0) {
            iVar4 = 0;
            local_8 = 0;
            *param_2 = 0;
            iVar3 = vet_GetVariable(this,0,(int *)CONCAT22(unaff_SS,&local_8),param_2,local_10);
            if (iVar3 != 0) {
              if (0 < local_8) {
                local_4 = local_8;
                local_6 = rand();
                iVar3 = local_8;
                *param_2 = *param_2 + local_6 % (local_4 + 1);
                iVar4 = rand();
                *param_2 = *param_2 - iVar4 % (iVar3 + 1);
              }
              iVar4 = 1;
            }
            local_6 = iVar4;
          }
          else {
            local_4 = local_14;
            local_8 = 0;
            if ((((pVVar7->nodes != (void *)0x0) && (-1 < local_10)) &&
                (local_10 < pVVar7->nodeCount)) &&
               ((local_10 = local_10 * 4,
                uVar2 = *(undefined4 *)((int)(void *)pVVar7->nodes + local_10),
                *(long *)((int)uVar2 + 0x18) != 0 &&
                (uVar2 = *(undefined4 *)((int)(void *)pVVar7->nodes + local_10),
                *(long *)((int)uVar2 + 0x1c) != 0)))) {
              uVar2 = *(undefined4 *)((int)(void *)pVVar7->nodes + local_10);
              uVar6 = (undefined2)((ulong)uVar2 >> 0x10);
              iVar3 = (int)uVar2;
              uVar2 = *(undefined4 *)(iVar3 + 0x1c);
              uVar1 = *(undefined4 *)(iVar3 + 0x18);
              local_8 = callback_Thunk0a((int)uVar1,(int)((ulong)uVar1 >> 0x10),local_14,(int)uVar2,
                                         (int)((ulong)uVar2 >> 0x10));
            }
            *param_2 = local_8;
          }
        }
        else {
          local_8 = 0;
          local_4 = 0;
          *param_2 = 0;
          iVar3 = vet_GetVariable(this,local_12,(int *)CONCAT22(unaff_SS,&local_8),param_2,local_10)
          ;
          if (iVar3 != 0) {
            if (0 < local_8) {
              local_4 = local_8;
              local_6 = rand();
              iVar3 = local_8;
              *param_2 = *param_2 + local_6 % (local_4 + 1);
              iVar4 = rand();
              *param_2 = *param_2 - iVar4 % (iVar3 + 1);
            }
            local_4 = 1;
          }
          local_6 = local_4;
        }
      }
    }
    else if (local_d == -0x7c) {
      local_6 = code_ReadWordB(param_3,(int *)param_2,puVar9);
    }
    else {
      local_6 = 0;
    }
  }
  return local_6;
}



// ==== 1018:38b0  vet_EnsureArray ====

/* WARNING: Removing unreachable block (ram,0x10183970) */
/* [vet] grows a node's (value; jitter) array to hold index (called by vet_StoreVariable for
   1..0x1FFF) */

void __stdcall16far vet_EnsureArray(VetVM *this,int param_2,int param_3)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined4 uVar3;
  uint uVar4;
  undefined2 *puVar5;
  uint uVar6;
  uint uVar7;
  undefined2 in_DX;
  VetVM *pVVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  undefined2 *puVar12;
  undefined2 *puVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  int local_a;
  undefined4 local_8;
  
  uVar14 = (undefined2)((ulong)this >> 0x10);
  pVVar8 = (VetVM *)this;
  if (((pVVar8->nodes != (void *)0x0) && (-1 < param_3)) && (param_3 < pVVar8->nodeCount)) {
    iVar11 = param_3 * 4;
    uVar3 = *(undefined4 *)((int)(void *)pVVar8->nodes + iVar11);
    uVar7 = *(uint *)((int)uVar3 + 10);
    local_a = param_2 * 2;
    if (0x2000 < local_a) {
      local_a = 0x2000;
    }
    if ((int)uVar7 < local_a) {
      uVar4 = local_a + 0x1fU & 0xffe0;
      puVar5 = (undefined2 *)operator_new(uVar4 * 2);
      local_8 = (undefined2 *)CONCAT22(in_DX,puVar5);
      if (0 < (int)uVar7) {
        uVar3 = *(undefined4 *)((int)(void *)pVVar8->nodes + iVar11);
        uVar15 = (undefined2)((ulong)uVar3 >> 0x10);
        iVar9 = (int)uVar3;
        puVar12 = (undefined2 *)*(undefined2 *)(iVar9 + 0x20);
        uVar15 = *(undefined2 *)(iVar9 + 0x22);
        puVar13 = puVar5;
        for (uVar6 = uVar7 & 0x7fff; uVar6 != 0; uVar6 = uVar6 - 1) {
          puVar2 = puVar13;
          puVar13 = puVar13 + 1;
          puVar1 = puVar12;
          puVar12 = puVar12 + 1;
          *puVar2 = *puVar1;
        }
        for (iVar9 = 0; iVar9 != 0; iVar9 = iVar9 + -1) {
          puVar2 = puVar13;
          puVar13 = (undefined2 *)((int)puVar13 + 1);
          puVar1 = puVar12;
          puVar12 = (undefined2 *)((int)puVar12 + 1);
          *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
        }
      }
      puVar5 = puVar5 + uVar7;
      for (uVar7 = uVar4 - uVar7 & 0x7fff; uVar7 != 0; uVar7 = uVar7 - 1) {
        puVar1 = puVar5;
        puVar5 = puVar5 + 1;
        *puVar1 = 0;
      }
      uVar3 = *(undefined4 *)((int)(void *)pVVar8->nodes + iVar11);
      uVar15 = (undefined2)((ulong)uVar3 >> 0x10);
      iVar10 = (int)uVar3;
      iVar9 = *(int *)(iVar10 + 0x20);
      iVar10 = *(int *)(iVar10 + 0x22);
      if (iVar10 != 0 || iVar9 != 0) {
        operator_delete(iVar9,iVar10);
      }
      uVar3 = *(undefined4 *)((int)(void *)pVVar8->nodes + iVar11);
      *(undefined4 *)((int)uVar3 + 0x20) = local_8;
      uVar3 = *(undefined4 *)((int)(void *)pVVar8->nodes + iVar11);
      *(uint *)((int)uVar3 + 10) = uVar4;
    }
  }
  return;
}



// ==== 1018:39ca  vet_GetVariable ====

/* [vet] index < 1 -> node.value/jitter; else arr[(i-1)*2]; confirmed */

undefined2 __stdcall16far
vet_GetVariable(VetVM *this,int param_2,undefined2 *param_3,undefined2 *param_4,int param_5)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  VetVM *pVVar4;
  undefined2 uVar5;
  
  uVar5 = (undefined2)((ulong)this >> 0x10);
  pVVar4 = (VetVM *)this;
  if (pVVar4->nodes == (void *)0x0) {
    return 0;
  }
  if (param_5 < 0) {
    return 0;
  }
  if (pVVar4->nodeCount <= param_5) {
    return 0;
  }
  if (param_2 < 1) {
    uVar1 = *(undefined4 *)((int)(void *)pVVar4->nodes + param_5 * 4);
    *param_4 = *(undefined2 *)((int)uVar1 + 6);
    uVar1 = *(undefined4 *)((int)(void *)pVVar4->nodes + param_5 * 4);
    uVar5 = *(undefined2 *)((int)uVar1 + 8);
  }
  else {
    iVar3 = param_5 * 4;
    uVar1 = *(undefined4 *)((int)(void *)pVVar4->nodes + iVar3);
    if (*(int *)((int)uVar1 + 10) <= (param_2 + -1) * 2) {
      *param_4 = 0;
      *param_3 = 0;
      return 1;
    }
    iVar2 = (param_2 + -1) * 4;
    uVar1 = *(undefined4 *)((int)(void *)pVVar4->nodes + iVar3);
    uVar1 = *(undefined4 *)((int)uVar1 + 0x20);
    *param_4 = *(undefined2 *)((int)uVar1 + iVar2);
    uVar1 = *(undefined4 *)((int)(void *)pVVar4->nodes + iVar3);
    uVar1 = *(undefined4 *)((int)uVar1 + 0x20);
    uVar5 = *(undefined2 *)((int)uVar1 + iVar2 + 2);
  }
  *param_3 = uVar5;
  return 1;
}



// ==== 1018:3a8a  vet_StoreVariable ====

/* [vet] index 1..0x1FFF -> array element (grown on demand); else scalar; sets running on change */

undefined2 __stdcall16far
vet_StoreVariable(VetVM *this,int param_2,int *param_3,int *param_4,int param_5)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  VetVM *pVVar4;
  undefined2 uVar5;
  
  uVar5 = (undefined2)((ulong)this >> 0x10);
  pVVar4 = (VetVM *)this;
  if (pVVar4->nodes == (void *)0x0) {
    return 0;
  }
  if (param_5 < 0) {
    return 0;
  }
  if (pVVar4->nodeCount <= param_5) {
    return 0;
  }
  if ((param_2 < 1) || (0x1fff < param_2)) {
    iVar2 = param_5 * 4;
    uVar1 = *(undefined4 *)((int)(void *)pVVar4->nodes + iVar2);
    if ((*(int *)((int)uVar1 + 6) == *param_4) &&
       (uVar1 = *(undefined4 *)((int)(void *)pVVar4->nodes + iVar2),
       *(int *)((int)uVar1 + 8) == *param_3)) {
      return 1;
    }
    uVar1 = *(undefined4 *)((int)(void *)pVVar4->nodes + iVar2);
    *(int *)((int)uVar1 + 6) = *param_4;
    uVar1 = *(undefined4 *)((int)(void *)pVVar4->nodes + iVar2);
    *(int *)((int)uVar1 + 8) = *param_3;
  }
  else {
    vet_EnsureArray(this,param_2,param_5);
    iVar2 = param_5 * 4;
    uVar1 = *(undefined4 *)((int)(void *)pVVar4->nodes + iVar2);
    uVar1 = *(undefined4 *)((int)uVar1 + 0x20);
    iVar3 = param_2 + -1;
    if ((*(int *)((int)uVar1 + iVar3 * 4) == *param_4) &&
       (uVar1 = *(undefined4 *)((int)(void *)pVVar4->nodes + iVar2),
       uVar1 = *(undefined4 *)((int)uVar1 + 0x20), *(int *)((int)uVar1 + iVar3 * 4 + 2) == *param_3)
       ) {
      return 1;
    }
    uVar1 = *(undefined4 *)((int)(void *)pVVar4->nodes + iVar2);
    uVar1 = *(undefined4 *)((int)uVar1 + 0x20);
    *(int *)((int)uVar1 + iVar3 * 4) = *param_4;
    uVar1 = *(undefined4 *)((int)(void *)pVVar4->nodes + iVar2);
    uVar1 = *(undefined4 *)((int)uVar1 + 0x20);
    *(int *)((int)uVar1 + iVar3 * 4 + 2) = *param_3;
  }
  pVVar4->running = 1;
  return 1;
}



// ==== 1018:3be6  vepfn_MedalHelper ====

/* [vepfn] shared by HAS_MEDALS/CAN_COMPETE/MEDAL_TO_LOSE (inferred) */

undefined2 __stdcall16far vepfn_MedalHelper(undefined4 param_1,int *param_2,char *param_3)

{
  int iVar1;
  int iVar2;
  undefined2 unaff_SI;
  undefined2 unaff_DI;
  undefined2 uVar3;
  undefined4 uVar4;
  int local_6;
  int local_4;
  
  uVar4 = CONCAT22(unaff_DI,unaff_SI);
  if ((DAT_1030_259d & 1) == 0) {
    DAT_1030_259d = DAT_1030_259d | 1;
    str_ctor((String *)0x102800d0);
    atexit(0x7934,0x1018);
  }
  str_AppendCStr((String *)0x102800d0,param_3);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(long *)(iVar2 + 0x2de) != 0) {
    local_4 = 0;
    local_6 = *(int *)(iVar2 + 0x2e2) + -1;
    if (-1 < local_6) {
      do {
        *param_2 = local_6 + local_4 >> 1;
        iVar1 = str_Compare(*(String **)*(undefined4 *)(*param_2 * 4 + *(int *)(iVar2 + 0x2de)),0xd0
                            ,uVar4);
        if (iVar1 == 0) {
          return 1;
        }
        if (iVar1 < 1) {
          local_4 = *param_2 + 1;
        }
        else {
          local_6 = *param_2 + -1;
        }
      } while (local_4 <= local_6);
    }
  }
  *param_2 = *(int *)(iVar2 + 0x2e2) + 1;
  return 0;
}



// ==== 1018:3cd0  vet_ReadOperator ====

/* [vet] 0x87 c f: f bit0 assign/or-equal; bit1 negate rhs; bit2 target jitter; returns precedence
    */

int __stdcall16far
vet_ReadOperator(VetVM *this,undefined2 *param_2,undefined2 param_3,undefined2 *param_4,int *param_5
                ,undefined2 *param_6,byte *param_7,undefined2 param_8,Code *param_9)

{
  byte bVar1;
  int iVar2;
  int iVar3;
  undefined2 unaff_SI;
  byte *unaff_SS;
  byte local_3;
  
  *param_7 = 0;
  *param_5 = 0;
  *param_6 = 0;
  *param_4 = 0;
  *param_2 = 0;
  iVar2 = code_ReadByte(param_9,&local_3,unaff_SS,unaff_SI);
  if (iVar2 == 0) {
    return 0;
  }
  if (local_3 != 0x87) {
    return 0;
  }
  iVar2 = code_ReadByte(param_9,&local_3,unaff_SS,unaff_SI);
  if (iVar2 == 0) {
    return 0;
  }
  *param_7 = local_3 & 0x7f;
  iVar3 = code_ReadByte(param_9,&local_3,unaff_SS,unaff_SI);
  if (iVar3 != 0) {
    if ((local_3 & 1) != 0) {
      *param_5 = 1;
    }
    if ((local_3 & 4) != 0) {
      *param_6 = 1;
    }
    if ((local_3 & 2) != 0) {
      *param_4 = 1;
    }
  }
  if ((*param_5 != 0) && (*param_7 == 0)) {
    *param_7 = 0x3d;
  }
  if (((VetVM *)this)->exprMode == 0) {
    if (*param_7 == 0) {
      return iVar2;
    }
    if ((*param_7 != 0x26) && (*param_7 != 0x7c)) {
      *param_2 = 2;
      return iVar2;
    }
    goto LAB_1018_3e4e;
  }
  bVar1 = *param_7;
  if (bVar1 == 0x7c) {
    *param_2 = 3;
    return iVar2;
  }
  if (0x7c < bVar1) {
    return iVar2;
  }
  if (bVar1 == 0x2d) {
LAB_1018_3e00:
    if (*param_5 == 0) {
      *param_2 = 0xb;
      return iVar2;
    }
  }
  else {
    if ((char)bVar1 < '.') {
      if (bVar1 == 0x26) {
        *param_2 = 4;
        return iVar2;
      }
      if (bVar1 != 0x2a) {
        if (bVar1 != 0x2b) {
          return iVar2;
        }
        goto LAB_1018_3e00;
      }
    }
    else if (bVar1 != 0x2f) {
      if (bVar1 != 0x3c) {
        if (bVar1 == 0x3d) {
          *param_2 = 8;
          return iVar2;
        }
        if (bVar1 != 0x3e) {
          return iVar2;
        }
      }
      *param_2 = 9;
      return iVar2;
    }
    if (*param_5 == 0) {
      *param_2 = 0xc;
      return iVar2;
    }
  }
LAB_1018_3e4e:
  *param_2 = 1;
  return iVar2;
}



// ==== 1018:3e62  vet_EvalExpression ====

/* [vet] booleans are 0/100 */

int __stdcall16far
vet_EvalExpression(VetVM *this,int *param_2,int param_3,int param_4,int param_5,Code *param_6)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  bool bVar4;
  undefined2 unaff_SI;
  byte *unaff_SS;
  Code *pCVar5;
  undefined2 local_18;
  int local_16;
  int local_14;
  int local_12;
  int local_10;
  int local_e;
  int local_c;
  byte local_9;
  int local_8;
  int local_6;
  undefined2 local_4;
  
  local_e = code_Length(param_6);
  code_SetLength(param_6,param_4);
  code_Seek(param_6,param_5);
  bVar4 = false;
  local_8 = code_Tell(param_6);
  iVar1 = code_ReadByte(param_6,(int)&local_4 + 1,unaff_SS,unaff_SI);
  if ((iVar1 != 0) && (local_4._1_1_ == -0x77)) {
    code_ReadByte(param_6,(int)&local_4 + 1,unaff_SS,unaff_SI);
    if ((local_4._1_1_ & 0x7f) == 0x28) {
      code_ReadByte(param_6,&local_4,unaff_SS,unaff_SI);
      bVar4 = true;
    }
  }
  if (bVar4) {
    local_6 = code_Tell(param_6);
  }
  else {
    code_Seek(param_6,local_8);
    local_6 = 0;
  }
  if (local_6 < 1) {
    local_8 = vet_EvalVariableRef(this,param_2,param_6);
  }
  else {
    local_4 = vet_SkipBalanced(this,0x29,0x28,param_6);
    local_c = code_Tell(param_6);
    if (local_6 < local_4) {
      local_8 = vet_EvalExpression(this,param_2,0,local_4,local_6,param_6);
    }
    code_Seek(param_6,local_c);
  }
  local_c = code_Tell(param_6);
  if (local_8 != 0) {
    do {
      iVar2 = vet_ReadOperator(this,&local_14,unaff_SS,(int *)CONCAT22(unaff_SS,&local_16),
                               (int *)CONCAT22(unaff_SS,&local_12),
                               (undefined2 *)CONCAT22(unaff_SS,&local_18),&local_9,unaff_SS,param_6)
      ;
      iVar1 = 0;
      if (iVar2 != 0) {
        if (param_3 < local_14) {
          pCVar5 = param_6;
          uVar3 = code_Tell(param_6);
          iVar1 = vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,&local_10),local_14,param_4,uVar3
                                     ,pCVar5);
          local_c = code_Tell(param_6);
        }
        else {
          iVar1 = 0;
        }
      }
      if (iVar1 != 0) {
        if (local_16 != 0) {
          local_10 = -local_10;
        }
        if (local_9 == 0x7c) {
          if (*param_2 < 100) {
LAB_1018_40b6:
            if (local_10 < 100) goto LAB_1018_409f;
          }
          goto LAB_1018_40bc;
        }
        if (local_9 < 0x7d) {
          if (local_9 == 0x2d) {
            *param_2 = *param_2 - local_10;
          }
          else if ((char)local_9 < '.') {
            if (local_9 == 0x21) {
              if (*param_2 != local_10) goto LAB_1018_40bc;
            }
            else {
              if (local_9 != 0x26) {
                if (local_9 == 0x2a) {
                  iVar2 = local_10 * *param_2;
                  goto LAB_1018_4064;
                }
                if (local_9 != 0x2b) goto LAB_1018_4026;
                *param_2 = *param_2 + local_10;
                goto LAB_1018_40c1;
              }
              if (99 < *param_2) goto LAB_1018_40b6;
            }
LAB_1018_409f:
            *param_2 = 0;
          }
          else if (local_9 == 0x2f) {
            if (local_10 != 0) {
              iVar2 = *param_2 / local_10;
LAB_1018_4064:
              *param_2 = iVar2;
            }
          }
          else {
            if (local_9 == 0x3c) {
              if (local_10 <= *param_2) {
LAB_1018_4094:
                if (local_12 != 0) {
                  iVar2 = *param_2;
                  goto joined_r0x1018409d;
                }
                goto LAB_1018_409f;
              }
            }
            else {
              if (local_9 == 0x3d) goto LAB_1018_402e;
              if (local_9 != 0x3e) goto LAB_1018_4026;
              if (*param_2 <= local_10) goto LAB_1018_4094;
            }
LAB_1018_40bc:
            *param_2 = 100;
          }
        }
        else {
LAB_1018_4026:
          if (local_12 != 0) {
LAB_1018_402e:
            iVar2 = *param_2;
joined_r0x1018409d:
            if (iVar2 == local_10) goto LAB_1018_40bc;
            goto LAB_1018_409f;
          }
        }
      }
LAB_1018_40c1:
    } while (iVar1 != 0);
  }
  code_SetLength(param_6,local_e);
  code_Seek(param_6,local_c);
  return local_8;
}



// ==== 1018:40ec  vet_ExecStatement ====

/* [vet]  */

undefined2 __stdcall16far vet_ExecStatement(VetVM *this,Code *param_2,undefined2 param_3)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  bool bVar7;
  undefined2 *unaff_SI;
  uint uVar8;
  undefined2 unaff_DI;
  undefined2 uVar9;
  byte *unaff_SS;
  VetVM *pVVar10;
  Code *pCVar11;
  undefined2 *puVar12;
  undefined2 *puVar13;
  undefined2 local_22;
  int local_20;
  int local_1e [3];
  int local_18;
  int local_16;
  int local_14;
  int local_12;
  int local_10;
  int local_e;
  int local_c;
  int local_a;
  int local_8;
  char local_6;
  byte local_5;
  undefined2 local_4;
  
  puVar13 = (undefined2 *)CONCAT22(unaff_DI,unaff_SI);
  if ((DAT_1030_259e & 1) == 0) {
    DAT_1030_259e = DAT_1030_259e | 1;
    str_ctor((String *)0x102800dc);
    atexit(0x7928,0x1018);
  }
  local_e = code_Tell((Code *)CONCAT22(param_3,param_2));
  local_14 = 0;
  local_12 = 0;
  iVar3 = code_ReadByte((Code *)CONCAT22(param_3,param_2),&local_6,unaff_SS,(undefined2 *)puVar13);
  if ((iVar3 != 0) && (local_6 != -0x7d)) {
    iVar3 = 0;
  }
  iVar4 = 0;
  if (iVar3 != 0) {
    iVar4 = code_ReadWordC((Code *)CONCAT22(param_3,param_2),&local_16,puVar13);
  }
  puVar12 = (undefined2 *)puVar13;
  pVVar10 = (VetVM *)this;
  uVar9 = (undefined2)((ulong)this >> 0x10);
  iVar3 = 0;
  if (iVar4 != 0) {
    local_c = code_Tell((Code *)CONCAT22(param_3,param_2));
    bVar7 = false;
    local_1e[1] = 0;
    local_18 = 0;
    local_a = code_Tell((Code *)CONCAT22(param_3,param_2));
    iVar3 = code_ReadByte((Code *)CONCAT22(param_3,param_2),(int)&local_4 + 1,unaff_SS,puVar12);
    if ((iVar3 != 0) && (local_4._1_1_ == -0x77)) {
      code_ReadByte((Code *)CONCAT22(param_3,param_2),(int)&local_4 + 1,unaff_SS,puVar12);
      if ((local_4._1_1_ & 0x7f) == 0x5b) {
        code_ReadByte((Code *)CONCAT22(param_3,param_2),&local_4,unaff_SS,puVar12);
        bVar7 = true;
      }
    }
    if (bVar7) {
      local_8 = code_Tell((Code *)CONCAT22(param_3,param_2));
    }
    else {
      code_Seek((Code *)CONCAT22(param_3,param_2),local_a);
      local_8 = 0;
    }
    if (0 < local_8) {
      local_1e[1] = 1;
      local_4 = vet_SkipBalanced(this,0x5d,0x5b,param_2,param_3);
      local_c = code_Tell((Code *)CONCAT22(param_3,param_2));
      if (local_8 < local_4) {
        vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,&local_18),0,local_4,local_8,
                           (Code *)CONCAT22(param_3,param_2));
      }
    }
    code_Seek((Code *)CONCAT22(param_3,param_2),local_c);
    iVar3 = vet_GetVariable(this,local_18,(int *)CONCAT22(unaff_SS,&local_12),
                            (int *)CONCAT22(unaff_SS,&local_14),local_16);
    local_8 = local_14;
    local_4 = local_12;
  }
  if (iVar3 != 0) {
    uVar8 = 0;
    iVar3 = vet_ReadOperator(this,&local_22,unaff_SS,(int *)CONCAT22(unaff_SS,&local_20),
                             (int *)CONCAT22(unaff_SS,local_1e),
                             (int *)CONCAT22(unaff_SS,local_1e + 2),&local_5,unaff_SS,
                             (Code *)CONCAT22(param_3,param_2));
    if (iVar3 == 0) {
      code_Seek((Code *)CONCAT22(param_3,param_2),local_e);
      pCVar11 = param_2;
      uVar9 = param_3;
      uVar5 = code_Tell((Code *)CONCAT22(param_3,param_2));
      iVar3 = code_Length((Code *)CONCAT22(param_3,param_2));
      vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,&local_10),0,iVar3,uVar5,
                         (Code *)CONCAT22(uVar9,pCVar11));
    }
    else {
      do {
        uVar8 = uVar8 | local_1e[2];
        pCVar11 = param_2;
        uVar5 = param_3;
        uVar6 = code_Tell((Code *)CONCAT22(param_3,param_2));
        iVar3 = code_Length((Code *)CONCAT22(param_3,param_2));
        iVar3 = vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,&local_10),0,iVar3,uVar6,
                                   (Code *)CONCAT22(uVar5,pCVar11));
        if (iVar3 != 0) {
          if (local_20 != 0) {
            local_10 = -local_10;
          }
          if (local_5 == 0x3d) {
LAB_1018_4334:
            if ((local_1e[0] != 0) || (local_1e[2] != 0)) {
              if (uVar8 == 0) {
                local_14 = local_10;
              }
              else {
                local_12 = local_10;
              }
            }
          }
          else if (local_5 < 0x3e) {
            if (local_5 == 0x2b) {
              if (local_10 != 0) {
                if (uVar8 == 0) {
                  local_14 = local_14 + local_10;
                }
                else {
                  local_12 = local_12 + local_10;
                }
              }
            }
            else if ((char)local_5 < ',') {
              if (local_5 == 0) goto LAB_1018_4334;
              if ((local_5 == 0x2a) && (local_10 != 1)) {
                if (uVar8 == 0) {
                  local_14 = local_10 * local_14;
                }
                else {
                  local_12 = local_10 * local_12;
                }
              }
            }
            else if (local_5 == 0x2d) {
              if (local_10 != 0) {
                if (uVar8 == 0) {
                  local_14 = local_14 - local_10;
                }
                else {
                  local_12 = local_12 - local_10;
                }
              }
            }
            else if (((local_5 == 0x2f) && (local_10 != 0)) && (local_10 != 1)) {
              if (uVar8 == 0) {
                local_14 = local_14 / local_10;
              }
              else {
                local_12 = local_12 / local_10;
              }
            }
          }
        }
        iVar3 = vet_ReadOperator(this,&local_22,unaff_SS,(int *)CONCAT22(unaff_SS,&local_20),
                                 (int *)CONCAT22(unaff_SS,local_1e),
                                 (int *)CONCAT22(unaff_SS,local_1e + 2),&local_5,unaff_SS,
                                 (Code *)CONCAT22(param_3,param_2));
      } while (iVar3 != 0);
      if (((((local_8 != local_14) || (local_4 != local_12)) &&
           ((vet_StoreVariable(this,local_18,(int *)CONCAT22(unaff_SS,&local_12),
                               (int *)CONCAT22(unaff_SS,&local_14),local_16),
            uVar2 = *(undefined4 *)((int)(void *)pVVar10->nodes + local_16 * 4),
            *(long *)((int)uVar2 + 0x10) != 0 &&
            ((local_4 = 0, pVVar10->nodes != (void *)0x0 && (-1 < local_16)))))) &&
          (local_16 < pVVar10->nodeCount)) &&
         ((iVar3 = local_16 * 4, uVar2 = *(undefined4 *)((int)(void *)pVVar10->nodes + iVar3),
          *(long *)((int)uVar2 + 0x10) != 0 &&
          (uVar2 = *(undefined4 *)((int)(void *)pVVar10->nodes + iVar3),
          *(long *)((int)uVar2 + 0x14) != 0)))) {
        uVar2 = *(undefined4 *)((int)(void *)pVVar10->nodes + iVar3);
        uVar9 = (undefined2)((ulong)uVar2 >> 0x10);
        iVar3 = (int)uVar2;
        uVar2 = *(undefined4 *)(iVar3 + 0x14);
        uVar1 = *(undefined4 *)(iVar3 + 0x10);
        callback_Thunk0a((int)uVar1,(int)((ulong)uVar1 >> 0x10),local_16,(int)uVar2,
                         (int)((ulong)uVar2 >> 0x10));
      }
    }
  }
  return 1;
}



// ==== 1018:44b2  vet_SplitStatement ====

/* [vet] reads one statement up to 0x88: kind (81); label (86); condition (after 82); expression
   (after 85) */

undefined2 __stdcall16far
vet_SplitStatement(undefined2 param_1,undefined2 param_2,undefined2 *param_3,Code *param_4,
                  Code *param_5,Code *param_6,undefined2 param_7)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 *unaff_SI;
  byte *unaff_SS;
  undefined2 *puVar3;
  undefined2 *puVar4;
  uint uVar5;
  undefined2 *puVar6;
  int iStack_16;
  undefined2 local_14;
  undefined4 local_12;
  uint local_e;
  int local_c;
  undefined4 local_a;
  int local_6;
  undefined1 local_3;
  
  local_14 = 0;
  local_a = 0;
  local_6 = 0;
  local_e = 0;
  uVar5 = 0;
  local_12._0_2_ = (undefined2 *)0x0;
  local_12._2_2_ = 0;
  code_Reset(param_4);
  code_Reset(param_5);
  puVar3 = (undefined2 *)(ulong)uVar5;
  *param_3 = 0;
  do {
    iStack_16 = (int)((ulong)puVar3 >> 0x10);
    puVar6 = (undefined2 *)puVar3;
    local_c = code_ReadByte((Code *)CONCAT22(param_7,param_6),&local_3,unaff_SS,unaff_SI);
    puVar3 = (undefined2 *)CONCAT22(iStack_16,puVar6);
    if (local_c == 0) goto switchD_1018_4518_default;
    puVar3 = (undefined2 *)CONCAT22(iStack_16,puVar6);
    switch(local_3) {
    case 0x81:
      local_c = code_ReadWordA((Code *)CONCAT22(param_7,param_6),&local_14,
                               (undefined2 *)CONCAT22(puVar6,unaff_SI));
      goto LAB_1018_453e;
    case 0x82:
      if (local_6 != 0) {
        iVar2 = code_Tell((Code *)CONCAT22(param_7,param_6));
        local_e = iVar2 - local_6;
      }
      puVar3 = (undefined2 *)CONCAT22(iStack_16,puVar6);
      if (local_a._2_2_ == 0) {
        uVar1 = code_Tell((Code *)CONCAT22(param_7,param_6));
        local_a = CONCAT22(uVar1,(uint)local_a);
        puVar3 = (undefined2 *)code_CurrentPtr((Code *)CONCAT22(param_7,param_6));
      }
      break;
    case 0x83:
    case 0x84:
    case 0x87:
    case 0x89:
      code_Skip((Code *)CONCAT22(param_7,param_6),2);
      puVar3 = (undefined2 *)CONCAT22(iStack_16,puVar6);
      break;
    case 0x85:
      if (local_a._2_2_ != 0) {
        iVar2 = code_Tell((Code *)CONCAT22(param_7,param_6));
        local_a = CONCAT22(local_a._2_2_,iVar2 - local_a._2_2_);
      }
      puVar3 = (undefined2 *)CONCAT22(iStack_16,puVar6);
      if (local_6 == 0) {
        local_6 = code_Tell((Code *)CONCAT22(param_7,param_6));
        puVar4 = (undefined2 *)code_CurrentPtr((Code *)CONCAT22(param_7,param_6));
        puVar3 = (undefined2 *)CONCAT22(iStack_16,puVar6);
        local_12 = puVar4;
      }
      break;
    case 0x86:
      local_c = code_ReadWordC((Code *)CONCAT22(param_7,param_6),(undefined2 *)param_3,
                               (undefined2 *)CONCAT22(puVar6,unaff_SI));
LAB_1018_453e:
      puVar3 = (undefined2 *)CONCAT22(iStack_16,puVar6);
      break;
    case 0x88:
      if ((local_a._2_2_ != 0) && ((uint)local_a == 0)) {
        iVar2 = code_Tell((Code *)CONCAT22(param_7,param_6));
        local_a = CONCAT22(local_a._2_2_,(iVar2 - local_a._2_2_) + -1);
      }
      if ((local_6 != 0) && (local_e == 0)) {
        iVar2 = code_Tell((Code *)CONCAT22(param_7,param_6));
        local_e = (iVar2 - local_6) - 1;
      }
      puVar3 = (undefined2 *)CONCAT22(iStack_16,puVar6);
      local_c = 0;
    }
switchD_1018_4518_default:
    iStack_16 = (int)((ulong)puVar3 >> 0x10);
    if (local_c == 0) {
      code_SetBytes(param_5,(uint)local_a,(undefined2 *)puVar3,iStack_16);
      code_SetBytes(param_4,local_e,(undefined2 *)local_12,local_12._2_2_);
      return local_14;
    }
  } while( true );
}



// ==== 1018:4644  vet_EnterNode ====

/* [vet]  */

undefined2 __stdcall16far vet_EnterNode(VetVM *this,int param_2,int param_3)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 unaff_SS;
  undefined1 local_98 [150];
  
  if (((VetVM *)this)->nodes != (void *)0x0) {
    if ((param_2 < ((VetVM *)this)->nodeCount) && (-1 < param_2)) {
      iVar2 = param_2 * 4;
      uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar2);
      if (*(int *)((int)uVar1 + 4) == 1) {
        str_Assign((String *)CONCAT22(this._2_2_,((VetVM *)this)->curName),
                   *(undefined4 *)*(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar2));
        uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar2);
        str_Assign((String *)CONCAT22(this._2_2_,((VetVM *)this)->curDesc),
                   *(undefined4 *)*(undefined4 *)((int)uVar1 + 0xc));
        uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar2);
        uVar1 = *(undefined4 *)((int)uVar1 + 0xc);
        code_Assign((Code *)CONCAT22(this._2_2_,((VetVM *)this)->code1),
                    *(undefined4 *)((int)uVar1 + 4));
        uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar2);
        uVar1 = *(undefined4 *)((int)uVar1 + 0xc);
        code_Assign((Code *)CONCAT22(this._2_2_,((VetVM *)this)->code2),
                    *(undefined4 *)((int)uVar1 + 8));
        uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar2);
        uVar1 = *(undefined4 *)((int)uVar1 + 0xc);
        str_Assign((String *)CONCAT22(this._2_2_,((VetVM *)this)->curS1),
                   *(undefined4 *)((int)uVar1 + 0xc));
        uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar2);
        uVar1 = *(undefined4 *)((int)uVar1 + 0xc);
        str_Assign((String *)CONCAT22(this._2_2_,((VetVM *)this)->curS2),
                   *(undefined4 *)((int)uVar1 + 0x10));
        uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar2);
        uVar1 = *(undefined4 *)((int)uVar1 + 0xc);
        ((VetVM *)this)->nodeFlag2 = *(byte *)((int)uVar1 + 0x14) & 2;
        uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar2);
        uVar1 = *(undefined4 *)((int)uVar1 + 0xc);
        ((VetVM *)this)->nodeFlag4 = *(byte *)((int)uVar1 + 0x14) & 4;
        ((VetVM *)this)->state1ea = 0;
        ((VetVM *)this)->entered = 1;
        ((VetVM *)this)->currentNode = param_2;
        return 1;
      }
      str_GetData(*(String **)*(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar2));
      sprintf();
    }
    else {
      sprintf(local_98);
    }
    if ((((VetVM *)this)->f_00b2 != 0) && (((VetVM *)this)->f_00b6 != 0)) {
      callback_Thunk0e(((VetVM *)this)->f_00b2,local_98,unaff_SS,5,((VetVM *)this)->f_00b6);
    }
  }
  return 0;
}



// ==== 1018:4822  vet_RunSetBlock ====

/* [vet] runs the SET block: EXPR / IF / INITIALIZE only ("Set Error -- GOTO; GOSUB; RETURN and LOOP
   are allowed only in...") */

undefined2 __stdcall16far vet_RunSetBlock(VetVM *this,undefined2 param_2)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  undefined2 unaff_SS;
  Code *pCVar6;
  undefined2 uVar7;
  undefined2 local_c;
  undefined1 local_8 [2];
  undefined2 local_6;
  int local_4;
  
  local_c = 1;
  code_Seek((Code *)CONCAT22(this._2_2_,((VetVM *)this)->code1),0);
  do {
    pCVar6 = (Code *)0x0;
    uVar7 = 0x1028;
    iVar2 = vet_SplitStatement(this,local_8,unaff_SS,0xe,0x1028,0,0x1028,((VetVM *)this)->code1,
                               this._2_2_);
    if (iVar2 == 1) {
LAB_1018_487e:
      local_c = vet_ExecStatement(this,(Code *)(Code *)&DAT_1030_000e,0x1028);
    }
    else if (iVar2 == 5) {
      uVar3 = code_Tell((Code *)0x10280000);
      iVar4 = code_Length((Code *)0x10280000);
      vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,&local_4),0,iVar4,uVar3,
                         (Code *)CONCAT22(uVar7,pCVar6));
      if (99 < local_4) goto LAB_1018_487e;
    }
    else if (iVar2 == 0x100) {
      vet_FlushPending(this,0xffff);
      local_6 = 0;
      if (0 < ((VetVM *)this)->nodeCount) {
        local_4 = 0;
        iVar5 = 0;
        iVar4 = 0;
        do {
          uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
          *(undefined2 *)((int)uVar1 + 6) = 0;
          uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar5);
          iVar5 = iVar5 + 4;
          *(undefined2 *)((int)uVar1 + 8) = 0;
          iVar4 = iVar4 + 1;
        } while (iVar4 < ((VetVM *)this)->nodeCount);
      }
      ((VetVM *)this)->gosubDepth = 0;
      vet_SetNamedVariable(this,0,0,100,"TRUE");
      vet_SetNamedVariable(this,0,0,0,"FALSE");
      vet_SetNamedVariable(this,0,0,0,"TIME");
    }
    else if (((iVar2 != 0) && (((VetVM *)this)->f_00b2 != 0)) && (((VetVM *)this)->f_00b6 != 0)) {
      callback_Thunk0e((int)((VetVM *)this)->f_00b2,(int)((ulong)((VetVM *)this)->f_00b2 >> 0x10),
                       0x7eb2,0x1018,2,(int)((VetVM *)this)->f_00b6,
                       (int)((ulong)((VetVM *)this)->f_00b6 >> 0x10));
    }
    if (iVar2 == 0) {
      ((VetVM *)this)->setDone = 1;
      return local_c;
    }
  } while( true );
}



// ==== 1018:49c0  vet_FormatDescription ====

/* [vet] builds the node description/hint string for the host (inferred) */

int __stdcall16far
vet_FormatDescription
          (undefined2 param_1,undefined2 param_2,int param_3,String *param_4,String *param_5)

{
  byte *pbVar1;
  char *pcVar2;
  byte *pbVar3;
  undefined2 *puVar4;
  char *pcVar5;
  undefined4 *puVar6;
  char cVar7;
  int iVar8;
  uint uVar9;
  char *pcVar10;
  uint uVar11;
  int unaff_SI;
  int iVar12;
  byte *pbVar13;
  undefined4 *puVar14;
  undefined2 *puVar15;
  int iVar16;
  char *pcVar17;
  byte *pbVar18;
  undefined2 unaff_SS;
  bool bVar19;
  bool bVar20;
  char local_20e;
  undefined2 local_20d [63];
  char local_18e;
  undefined2 local_18d [63];
  char local_10e;
  undefined2 local_10d [63];
  char local_8e;
  undefined4 local_8d [30];
  byte local_12;
  undefined2 local_11;
  int local_e;
  int local_c;
  int local_a;
  int local_8;
  int local_6;
  char local_3;
  
  local_12 = 0;
  puVar15 = &local_11;
  for (iVar8 = 1; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar4 = puVar15;
    puVar15 = puVar15 + 1;
    *puVar4 = 0;
  }
  *(undefined1 *)puVar15 = 0;
  local_8e = '\0';
  puVar14 = local_8d;
  for (iVar8 = 0x1e; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar6 = puVar14;
    puVar14 = puVar14 + 1;
    *puVar6 = 0;
  }
  *(undefined2 *)puVar14 = 0;
  *(undefined1 *)(undefined2 *)((int)puVar14 + 2) = 0;
  local_10e = '\0';
  puVar15 = local_10d;
  for (iVar8 = 0x3f; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar4 = puVar15;
    puVar15 = puVar15 + 1;
    *puVar4 = 0;
  }
  *(undefined1 *)puVar15 = 0;
  local_18e = '\0';
  puVar15 = local_18d;
  for (iVar8 = 0x3f; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar4 = puVar15;
    puVar15 = puVar15 + 1;
    *puVar4 = 0;
  }
  *(undefined1 *)puVar15 = 0;
  local_20e = '\0';
  puVar15 = local_20d;
  for (iVar8 = 0x3f; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar4 = puVar15;
    puVar15 = puVar15 + 1;
    *puVar4 = 0;
  }
  *(undefined1 *)puVar15 = 0;
  str_Clear(param_5);
  local_a = param_3;
  local_c = 1;
  do {
    iVar8 = local_a;
    do {
      iVar16 = iVar8 + 1;
      local_e = iVar8;
      local_3 = str_CharAt(param_4,iVar8,unaff_SI);
      if (local_3 == '\0') break;
      iVar8 = iVar16;
    } while ((*(byte *)(local_3 + 0xa87) & 7) == 0);
    local_a = iVar16;
    if (local_3 == '\0') break;
    iVar12 = 0;
    local_8 = 0;
    iVar8 = iVar16;
    if (local_3 != '\0') {
      do {
        if (iVar12 < 0x7b) {
          if ((*(byte *)(local_3 + 0xa87) & 2) == 0) {
            cVar7 = local_3;
          }
          else {
            cVar7 = local_3 + -0x20;
          }
          *(char *)((int)local_8d + iVar12 + -1) = cVar7;
          iVar12 = iVar12 + 1;
        }
        iVar16 = iVar8 + 1;
        local_3 = str_CharAt(param_4,iVar8,unaff_SI);
      } while (((local_3 != '\0') && (' ' < local_3)) && (iVar8 = iVar16, local_3 != '.'));
      local_8 = iVar12;
    }
    *(undefined1 *)((int)local_8d + local_8 + -1) = 0;
    local_6 = 0;
    local_a = iVar16;
    if (local_3 == '.') {
      iVar8 = iVar16 + 1;
      local_3 = str_CharAt(param_4,iVar16,unaff_SI);
      if (local_3 == '\0') {
        local_a = iVar8;
        goto LAB_1018_4af6;
      }
      iVar16 = local_6;
      local_a = iVar8;
      do {
        iVar12 = iVar8;
        if (local_3 < '!') break;
        if (iVar16 < 3) {
          if ((*(byte *)(local_3 + 0xa87) & 2) == 0) {
            cVar7 = local_3;
          }
          else {
            cVar7 = local_3 + -0x20;
          }
          *(char *)((int)local_8d + iVar16 + 0x7b) = cVar7;
          iVar16 = iVar16 + 1;
        }
        iVar12 = iVar8 + 1;
        local_3 = str_CharAt(param_4,iVar8,unaff_SI);
        iVar8 = iVar12;
      } while (local_3 != '\0');
      local_a = iVar12;
    }
    else {
LAB_1018_4af6:
      iVar16 = local_6;
    }
    *(undefined1 *)((int)local_8d + iVar16 + 0x7b) = 0;
    if ((local_8 != 0) && (iVar16 != 0)) {
      pcVar17 = (char *)0x7efe;
      pbVar13 = &local_12;
      uVar9 = 0xffff;
      iVar8 = 0;
      do {
        if (uVar9 == 0) break;
        uVar9 = uVar9 - 1;
        pcVar2 = pcVar17;
        pcVar17 = pcVar17 + 1;
      } while (*pcVar2 != '\0');
      pcVar10 = (char *)~uVar9;
      bVar19 = pcVar17 < pcVar10;
      pbVar18 = (byte *)(pcVar17 + -(int)pcVar10);
      bVar20 = pbVar18 == (byte *)0x0;
      do {
        if (pcVar10 == (char *)0x0) break;
        pcVar10 = pcVar10 + -1;
        pbVar3 = pbVar18;
        pbVar18 = pbVar18 + 1;
        pbVar1 = pbVar13;
        pbVar13 = pbVar13 + 1;
        bVar19 = *pbVar1 < *pbVar3;
        bVar20 = *pbVar1 == *pbVar3;
      } while (bVar20);
      if (!bVar20) {
        iVar8 = (1 - (uint)bVar19) - (uint)(bVar19 != 0);
      }
      if (iVar8 == 0) {
        if (local_10e == '\0') {
          pcVar17 = &local_8e;
          pcVar10 = &local_10e;
          uVar9 = 0xffff;
          do {
            if (uVar9 == 0) break;
            uVar9 = uVar9 - 1;
            pcVar2 = pcVar17;
            pcVar17 = pcVar17 + 1;
          } while (*pcVar2 != '\0');
          uVar9 = ~uVar9;
          pcVar17 = pcVar17 + -uVar9;
          for (uVar11 = uVar9 >> 1; uVar11 != 0; uVar11 = uVar11 - 1) {
            pcVar5 = pcVar10;
            pcVar10 = pcVar10 + 2;
            pcVar2 = pcVar17;
            pcVar17 = pcVar17 + 2;
            *(undefined2 *)pcVar5 = *(undefined2 *)pcVar2;
          }
          for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
            pcVar5 = pcVar10;
            pcVar10 = pcVar10 + 1;
            pcVar2 = pcVar17;
            pcVar17 = pcVar17 + 1;
            *pcVar5 = *pcVar2;
          }
          pcVar10 = (char *)0x7f02;
          pcVar17 = &local_10e;
LAB_1018_4c7f:
          uVar9 = 0xffff;
          do {
            if (uVar9 == 0) break;
            uVar9 = uVar9 - 1;
            pcVar2 = pcVar10;
            pcVar10 = pcVar10 + 1;
          } while (*pcVar2 != '\0');
          uVar9 = ~uVar9;
          pcVar10 = pcVar10 + -uVar9;
          iVar8 = -1;
          do {
            if (iVar8 == 0) break;
            iVar8 = iVar8 + -1;
            pcVar2 = pcVar17;
            pcVar17 = pcVar17 + 1;
          } while (*pcVar2 != '\0');
          pcVar17 = pcVar17 + -1;
          for (uVar11 = uVar9 >> 1; uVar11 != 0; uVar11 = uVar11 - 1) {
            pcVar5 = pcVar17;
            pcVar17 = pcVar17 + 2;
            pcVar2 = pcVar10;
            pcVar10 = pcVar10 + 2;
            *(undefined2 *)pcVar5 = *(undefined2 *)pcVar2;
          }
          for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
            pcVar5 = pcVar17;
            pcVar17 = pcVar17 + 1;
            pcVar2 = pcVar10;
            pcVar10 = pcVar10 + 1;
            *pcVar5 = *pcVar2;
          }
          goto LAB_1018_4ca4;
        }
      }
      else {
        pcVar17 = (char *)0x7f08;
        pbVar13 = &local_12;
        uVar9 = 0xffff;
        iVar8 = 0;
        do {
          if (uVar9 == 0) break;
          uVar9 = uVar9 - 1;
          pcVar2 = pcVar17;
          pcVar17 = pcVar17 + 1;
        } while (*pcVar2 != '\0');
        pcVar10 = (char *)~uVar9;
        bVar19 = pcVar17 < pcVar10;
        pbVar18 = (byte *)(pcVar17 + -(int)pcVar10);
        bVar20 = pbVar18 == (byte *)0x0;
        do {
          if (pcVar10 == (char *)0x0) break;
          pcVar10 = pcVar10 + -1;
          pbVar3 = pbVar18;
          pbVar18 = pbVar18 + 1;
          pbVar1 = pbVar13;
          pbVar13 = pbVar13 + 1;
          bVar19 = *pbVar1 < *pbVar3;
          bVar20 = *pbVar1 == *pbVar3;
        } while (bVar20);
        if (!bVar20) {
          iVar8 = (1 - (uint)bVar19) - (uint)(bVar19 != 0);
        }
        if (iVar8 == 0) {
          if (local_18e == '\0') {
            pcVar17 = &local_8e;
            pcVar10 = &local_18e;
            uVar9 = 0xffff;
            do {
              if (uVar9 == 0) break;
              uVar9 = uVar9 - 1;
              pcVar2 = pcVar17;
              pcVar17 = pcVar17 + 1;
            } while (*pcVar2 != '\0');
            uVar9 = ~uVar9;
            pcVar17 = pcVar17 + -uVar9;
            for (uVar11 = uVar9 >> 1; uVar11 != 0; uVar11 = uVar11 - 1) {
              pcVar5 = pcVar10;
              pcVar10 = pcVar10 + 2;
              pcVar2 = pcVar17;
              pcVar17 = pcVar17 + 2;
              *(undefined2 *)pcVar5 = *(undefined2 *)pcVar2;
            }
            for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
              pcVar5 = pcVar10;
              pcVar10 = pcVar10 + 1;
              pcVar2 = pcVar17;
              pcVar17 = pcVar17 + 1;
              *pcVar5 = *pcVar2;
            }
            pcVar10 = (char *)0x7f0c;
            pcVar17 = &local_18e;
            goto LAB_1018_4c7f;
          }
        }
        else {
          pcVar17 = (char *)0x7f12;
          pbVar13 = &local_12;
          uVar9 = 0xffff;
          iVar8 = 0;
          do {
            if (uVar9 == 0) break;
            uVar9 = uVar9 - 1;
            pcVar2 = pcVar17;
            pcVar17 = pcVar17 + 1;
          } while (*pcVar2 != '\0');
          pcVar10 = (char *)~uVar9;
          bVar19 = pcVar17 < pcVar10;
          pbVar18 = (byte *)(pcVar17 + -(int)pcVar10);
          bVar20 = pbVar18 == (byte *)0x0;
          do {
            if (pcVar10 == (char *)0x0) break;
            pcVar10 = pcVar10 + -1;
            pbVar3 = pbVar18;
            pbVar18 = pbVar18 + 1;
            pbVar1 = pbVar13;
            pbVar13 = pbVar13 + 1;
            bVar19 = *pbVar1 < *pbVar3;
            bVar20 = *pbVar1 == *pbVar3;
          } while (bVar20);
          if (!bVar20) {
            iVar8 = (1 - (uint)bVar19) - (uint)(bVar19 != 0);
          }
          if (iVar8 != 0) goto LAB_1018_4ca4;
          if (local_20e == '\0') {
            pcVar17 = &local_8e;
            pcVar10 = &local_20e;
            uVar9 = 0xffff;
            do {
              if (uVar9 == 0) break;
              uVar9 = uVar9 - 1;
              pcVar2 = pcVar17;
              pcVar17 = pcVar17 + 1;
            } while (*pcVar2 != '\0');
            uVar9 = ~uVar9;
            pcVar17 = pcVar17 + -uVar9;
            for (uVar11 = uVar9 >> 1; uVar11 != 0; uVar11 = uVar11 - 1) {
              pcVar5 = pcVar10;
              pcVar10 = pcVar10 + 2;
              pcVar2 = pcVar17;
              pcVar17 = pcVar17 + 2;
              *(undefined2 *)pcVar5 = *(undefined2 *)pcVar2;
            }
            for (uVar9 = (uint)((uVar9 & 1) != 0); uVar9 != 0; uVar9 = uVar9 - 1) {
              pcVar5 = pcVar10;
              pcVar10 = pcVar10 + 1;
              pcVar2 = pcVar17;
              pcVar17 = pcVar17 + 1;
              *pcVar5 = *pcVar2;
            }
            pcVar10 = (char *)0x7f16;
            pcVar17 = &local_20e;
            goto LAB_1018_4c7f;
          }
        }
      }
      local_c = 0;
    }
LAB_1018_4ca4:
  } while (local_c != 0);
  DAT_1030_0a2c = 0;
  DAT_1030_0a2a = 0;
  DAT_1030_0a2e = 0;
  if (local_10e != '\0') {
    iVar8 = str_IsEmpty(param_5);
    if (iVar8 == 0) {
      FUN_1010_b598((String *)param_5,param_5._2_2_,10);
    }
    str_AssignCStr(param_5,(char *)CONCAT22(unaff_SS,&local_10e));
    DAT_1030_0a2a = 1;
    DAT_1030_0a2e = DAT_1030_0a2e | 1;
  }
  if (local_18e != '\0') {
    iVar8 = str_IsEmpty(param_5);
    if (iVar8 == 0) {
      FUN_1010_b598((String *)param_5,param_5._2_2_,10);
    }
    str_AssignCStr(param_5,(char *)CONCAT22(unaff_SS,&local_18e));
    DAT_1030_0a2c = 1;
    DAT_1030_0a2e = DAT_1030_0a2e | 2;
  }
  if (local_20e != '\0') {
    iVar8 = str_IsEmpty(param_5);
    if (iVar8 == 0) {
      FUN_1010_b598((String *)param_5,param_5._2_2_,10);
    }
    str_AssignCStr(param_5,(char *)CONCAT22(unaff_SS,&local_20e));
    DAT_1030_0a2e = DAT_1030_0a2e | 4;
  }
  iVar8 = str_IsEmpty(param_5);
  if (iVar8 != 0) {
    local_e = 0;
  }
  return local_e;
}



// ==== 1018:4d7a  vet_Step ====

/* [vet] interpreter tick: TIME; SET once per entry; body statements until
   GOTO/GOSUB/RETURN/LOOP/end (end -> script.v18 successor) */

int __stdcall16far vet_Step(VetVM *this,int param_2,uint param_3,ulong param_4)

{
  undefined4 uVar1;
  char cVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  int unaff_SI;
  VetVM *pVVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  VetVM *pVVar10;
  Code *pCVar11;
  undefined2 uVar12;
  char *pcVar13;
  undefined2 uVar14;
  char local_30 [30];
  int local_12;
  int local_10;
  int local_e;
  int iStack_c;
  uint local_a;
  uint uStack_8;
  undefined4 local_6;
  
  if ((DAT_1030_25a8 & 1) == 0) {
    DAT_1030_25a8 = DAT_1030_25a8 | 1;
    str_ctor((String *)0x102800e8);
    atexit(0x791c,0x1018);
  }
  uVar9 = (undefined2)((ulong)this >> 0x10);
  pVVar8 = (VetVM *)this;
  local_12 = 1;
  uVar6 = (uint)param_4;
  if (param_4 < *(ulong *)&pVVar8->field_0x2d2) {
    *(uint *)&pVVar8->field_0x2d2 = uVar6;
    *(int *)&pVVar8->field_0x2d4 = param_4._2_2_;
  }
  else {
    if (param_3 == 0) {
      local_a = 6;
    }
    else {
      local_a = param_3;
    }
    uStack_8 = 0;
    uVar7 = uVar6 - *(uint *)&pVVar8->field_0x2d2;
    iVar5 = (param_4._2_2_ - *(int *)&pVVar8->field_0x2d4) -
            (uint)(uVar6 < *(uint *)&pVVar8->field_0x2d2);
    local_6 = CONCAT22(iVar5,uVar7);
    if ((iVar5 != 0) || (local_a <= uVar7)) {
      local_6 = CONCAT22(iVar5,uVar7) / (ulong)local_a;
      *(ulong *)&pVVar8->field_0x2d2 = *(long *)&pVVar8->field_0x2d2 + local_6 * local_a;
      iVar5 = vet_RandomString(this,0,"TIME");
      *(int *)&pVVar8->field_0x1d8 = iVar5 + (int)local_6;
      vet_SetNamedVariable(this,0,0,iVar5 + (int)local_6,"TIME");
    }
  }
  if (pVVar8->nodes == (void *)0x0) {
    return 1;
  }
  if ((param_4._2_2_ - DAT_1030_25a0._2_2_ == (uint)(uVar6 < (uint)DAT_1030_25a0)) &&
     (uVar6 - (uint)DAT_1030_25a0 < param_3)) {
    if ((pVVar8->running == 0) && (param_2 == 0)) {
      return 1;
    }
  }
  else {
    DAT_1030_25a0 = param_4;
  }
  if (((pVVar8->pc != 0) || (pVVar8->setDone != 0)) && (pVVar8->returning == 0)) {
    if ((DAT_1030_0a34 != 0) &&
       ((pVVar8->busyFlags == 0 ||
        (((499 < param_4 - DAT_1030_25a4 && ((DAT_1030_0a2c == 0 || ((pVVar8->busyFlags & 4) == 0)))
          ) && ((DAT_1030_0a2a == 0 || ((pVVar8->busyFlags & 8) == 0)))))))) {
      if (*(int *)&pVVar8->field_0x8e == 0) {
        *(byte *)&pVVar8->busyFlags = (byte)pVVar8->busyFlags & 0xfe;
        DAT_1030_0a34 = 0;
      }
      else {
        uVar4 = uVar9;
        uVar3 = str_GetData((String *)CONCAT22(uVar9,&pVVar8->field_0x82));
        local_6 = CONCAT22(uVar4,(int)local_6);
        if ((*(long *)&pVVar8->field_0xa2 != 0) && (*(long *)&pVVar8->field_0xa6 != 0)) {
          callback_Thunk0e((int)*(undefined4 *)&pVVar8->field_0xa2,
                           (int)((ulong)*(undefined4 *)&pVVar8->field_0xa2 >> 0x10),uVar3,uVar4,0,
                           (int)*(undefined4 *)&pVVar8->field_0xa6,
                           (int)((ulong)*(undefined4 *)&pVVar8->field_0xa6 >> 0x10));
        }
        *(byte *)&pVVar8->busyFlags = (byte)pVVar8->busyFlags | 1;
        uVar4 = vet_FormatDescription
                          (this,*(undefined2 *)&pVVar8->field_0x8e,pVVar8->curDesc,uVar9,
                           &pVVar8->field_0x82,uVar9);
        *(undefined2 *)&pVVar8->field_0x8e = uVar4;
        DAT_1030_25a4 = param_4;
      }
    }
    goto LAB_1018_50c2;
  }
  DAT_1030_0a36 = (uint)(pVVar8->setDone == 0);
  uVar6 = uStack_8;
  if (pVVar8->returning == 0) {
    local_a = 0;
    iVar5 = str_Length((String *)CONCAT22(uVar9,pVVar8->curDesc));
    uVar6 = (uint)(0 < iVar5);
    if ((uVar6 != 0) || (pVVar8->nodeFlag2 != 0)) {
      uVar4 = uVar9;
      uVar3 = str_GetData((String *)CONCAT22(uVar9,pVVar8->curS2));
      local_6 = CONCAT22(uVar4,uVar3);
      if ((*(long *)&pVVar8->field_0x92 != 0) && (*(long *)&pVVar8->field_0x96 != 0)) {
        callback_Thunk0c((int)*(undefined4 *)&pVVar8->field_0x92,
                         (int)((ulong)*(undefined4 *)&pVVar8->field_0x92 >> 0x10),uVar3,uVar4,
                         (int)*(undefined4 *)&pVVar8->field_0x96,
                         (int)((ulong)*(undefined4 *)&pVVar8->field_0x96 >> 0x10));
      }
    }
    vet_RunSetBlock(this,unaff_SI);
  }
  if ((pVVar8->nodeFlag4 != 0) || (pVVar8->nodeFlag2 != 0)) {
    uVar14 = 0x1018;
    uVar12 = 0x7f1c;
    uVar4 = uVar9;
    uVar3 = str_GetData((String *)CONCAT22(uVar9,pVVar8->curS2));
    iVar5 = _fstricmp(uVar3,uVar4,uVar12,uVar14);
    if (iVar5 != 0) {
      uVar4 = uVar9;
      uVar3 = str_GetData((String *)CONCAT22(uVar9,pVVar8->curS2));
      local_6 = CONCAT22(uVar4,uVar3);
      if ((*(long *)&pVVar8->field_0x9a != 0) && (*(long *)&pVVar8->field_0x9e != 0)) {
        uVar4 = callback_Thunk0c((int)*(undefined4 *)&pVVar8->field_0x9a,
                                 (int)((ulong)*(undefined4 *)&pVVar8->field_0x9a >> 0x10),uVar3,
                                 uVar4,(int)*(undefined4 *)&pVVar8->field_0x9e,
                                 (int)((ulong)*(undefined4 *)&pVVar8->field_0x9e >> 0x10));
        *(undefined2 *)&pVVar8->field_0x2da = uVar4;
        goto LAB_1018_504f;
      }
    }
    *(undefined2 *)&pVVar8->field_0x2da = 0;
  }
LAB_1018_504f:
  if (((*(int *)&pVVar8->field_0x2da == 0) && (uVar6 != 0)) && (DAT_1030_0a36 != 0)) {
    uVar4 = vet_FormatDescription(this,0,pVVar8->curDesc,uVar9,&pVVar8->field_0x82,uVar9);
    *(undefined2 *)&pVVar8->field_0x8e = uVar4;
    iVar5 = str_IsEmpty((String *)CONCAT22(uVar9,&pVVar8->field_0x82));
    if (iVar5 != 0) goto LAB_1018_509a;
    if (DAT_1030_0a2e == 4) {
      uVar4 = uVar9;
      uVar3 = str_GetData((String *)CONCAT22(uVar9,&pVVar8->field_0x82));
      local_6 = CONCAT22(uVar4,uVar3);
      if ((*(long *)&pVVar8->field_0xaa == 0) || (*(long *)&pVVar8->field_0xae == 0)) {
        local_12 = 0;
      }
      else {
        local_12 = callback_Thunk0e((int)*(undefined4 *)&pVVar8->field_0xaa,
                                    (int)((ulong)*(undefined4 *)&pVVar8->field_0xaa >> 0x10),uVar3,
                                    uVar4,1,(int)*(undefined4 *)&pVVar8->field_0xae,
                                    (int)((ulong)*(undefined4 *)&pVVar8->field_0xae >> 0x10));
      }
    }
    else {
      uVar4 = uVar9;
      uVar3 = str_GetData((String *)CONCAT22(uVar9,&pVVar8->field_0x82));
      local_6 = CONCAT22(uVar4,uVar3);
      if ((*(long *)&pVVar8->field_0xa2 == 0) || (*(long *)&pVVar8->field_0xa6 == 0)) {
        local_12 = 0;
      }
      else {
        local_12 = callback_Thunk0e((int)*(undefined4 *)&pVVar8->field_0xa2,
                                    (int)((ulong)*(undefined4 *)&pVVar8->field_0xa2 >> 0x10),uVar3,
                                    uVar4,1,(int)*(undefined4 *)&pVVar8->field_0xa6,
                                    (int)((ulong)*(undefined4 *)&pVVar8->field_0xa6 >> 0x10));
      }
      if (local_12 != 0) {
        local_a = 1;
      }
      if (*(int *)&pVVar8->field_0x8e != 0) {
        uVar4 = vet_FormatDescription
                          (this,*(undefined2 *)&pVVar8->field_0x8e,pVVar8->curDesc,uVar9,
                           &pVVar8->field_0x82,uVar9);
        *(undefined2 *)&pVVar8->field_0x8e = uVar4;
        DAT_1030_25a4 = param_4;
      }
      DAT_1030_0a34 = 1;
    }
  }
  else {
LAB_1018_509a:
    *(undefined2 *)&pVVar8->field_0x8e = 0;
  }
  if (((*(int *)&pVVar8->field_0x2da == 0) && (local_a != 0)) || (pVVar8->nodeFlag2 != 0)) {
    *(byte *)&pVVar8->busyFlags = (byte)pVVar8->busyFlags | 1;
  }
  DAT_1030_0a36 = 0;
LAB_1018_50c2:
  local_e = 0;
  iStack_c = 0;
  local_a = 0;
  pVVar8->returning = 0;
  if ((pVVar8->pc < 0) ||
     (iVar5 = code_Length((Code *)CONCAT22(uVar9,pVVar8->code2)), iVar5 < pVVar8->pc)) {
    pVVar8->pc = 0;
  }
  code_Seek((Code *)CONCAT22(uVar9,pVVar8->code2),pVVar8->pc);
  pVVar8->pc = 0;
  uStack_8 = 0;
  do {
    uStack_8 = uStack_8 + 1;
    pCVar11 = (Code *)0x0;
    uVar4 = 0x1028;
    pVVar10 = this;
    uVar6 = vet_SplitStatement(this,&local_10,unaff_SS,0xe,0x1028,0,0x1028,pVVar8->code2,uVar9);
    if (uVar6 == 0x2f) {
      uVar3 = code_Tell((Code *)0x10280000);
      iVar5 = code_Length((Code *)0x10280000);
      vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,(int *)((int)&local_6 + 2)),0,iVar5,uVar3,
                         (Code *)CONCAT22(uVar4,pCVar11));
      if (local_6._2_2_ < 100) {
LAB_1018_567c:
        local_6._2_2_ = pVVar8->currentNode;
        uVar4 = code_Tell((Code *)CONCAT22(uVar9,pVVar8->code2));
        local_6 = CONCAT22(local_6._2_2_,uVar4);
        if (0xf < pVVar8->gosubDepth) {
          if ((pVVar8->f_00b2 != 0) && (pVVar8->f_00b6 != 0)) {
            callback_Thunk0e((int)pVVar8->f_00b2,(int)((ulong)pVVar8->f_00b2 >> 0x10),0x7fce,0x1018,
                             3,(int)pVVar8->f_00b6,(int)((ulong)pVVar8->f_00b6 >> 0x10));
          }
          pVVar8->gosubDepth = 0;
        }
        pVVar8->gosubPos[pVVar8->gosubDepth] = (int)local_6;
        pVVar8->gosubNode[pVVar8->gosubDepth] = local_6._2_2_;
        pVVar8->gosubDepth = pVVar8->gosubDepth + 1;
        goto LAB_1018_560e;
      }
    }
    else {
      cVar2 = (char)uVar6;
      if ((int)uVar6 < 0x30) {
        if (uVar6 == 0x27) {
          uVar3 = code_Tell((Code *)0x10280000);
          iVar5 = code_Length((Code *)0x10280000);
          vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,(int *)((int)&local_6 + 2)),0,iVar5,uVar3
                             ,(Code *)CONCAT22(uVar4,pCVar11));
          if (99 < local_6._2_2_) goto LAB_1018_567c;
        }
        else if (uVar6 < 0x28) {
          if (cVar2 == '\x12') {
LAB_1018_560e:
            local_a = 1;
            local_e = 1;
          }
          else if (cVar2 < '\x13') {
            if (cVar2 == '\x01') {
LAB_1018_5598:
              local_12 = vet_ExecStatement(this,(Code *)(Code *)&DAT_1030_000e,0x1028);
            }
            else if (cVar2 == '\x05') {
              uVar3 = code_Tell((Code *)0x10280000);
              iVar5 = code_Length((Code *)0x10280000);
              vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,(int *)((int)&local_6 + 2)),0,iVar5,
                                 uVar3,(Code *)CONCAT22(uVar4,pCVar11));
              if (99 < local_6._2_2_) goto LAB_1018_5598;
            }
            else {
              if (cVar2 != '\r') goto LAB_1018_519e;
              uVar3 = code_Tell((Code *)0x10280000);
              iVar5 = code_Length((Code *)0x10280000);
              vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,(int *)((int)&local_6 + 2)),0,iVar5,
                                 uVar3,(Code *)CONCAT22(uVar4,pCVar11));
              if (local_6._2_2_ < 100) goto LAB_1018_5598;
            }
          }
          else if (cVar2 == '\x17') {
            uVar3 = code_Tell((Code *)0x10280000);
            iVar5 = code_Length((Code *)0x10280000);
            vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,(int *)((int)&local_6 + 2)),0,iVar5,
                               uVar3,(Code *)CONCAT22(uVar4,pCVar11));
            if (99 < local_6._2_2_) goto LAB_1018_560e;
          }
          else {
            if (cVar2 != '\x1f') {
              if (cVar2 == '\"') goto LAB_1018_567c;
              goto LAB_1018_519e;
            }
            uVar3 = code_Tell((Code *)0x10280000);
            iVar5 = code_Length((Code *)0x10280000);
            vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,(int *)((int)&local_6 + 2)),0,iVar5,
                               uVar3,(Code *)CONCAT22(uVar4,pCVar11));
            if (local_6._2_2_ < 100) goto LAB_1018_560e;
          }
        }
        else {
LAB_1018_519e:
          if (uVar6 == 0x100) {
            if ((pVVar8->f_00b2 == 0) || (pVVar8->f_00b6 == 0)) goto LAB_1018_588a;
            uVar12 = (undefined2)pVVar8->f_00b6;
            uVar14 = (undefined2)((ulong)pVVar8->f_00b6 >> 0x10);
            uVar4 = 0x1018;
            uVar3 = 0x7f22;
          }
          else {
            if (uVar6 == 0) goto LAB_1018_588a;
            if (((uVar6 & 0x10) == 0) || ((uVar6 & 2) != 0)) {
              uVar7 = uVar6 & 4;
              if ((uVar7 != 0) && (((uVar6 & 8) != 0 && ((uVar6 & 1) == 0)))) {
                pcVar13 = (char *)0x7f68;
                goto LAB_1018_5382;
              }
              if ((uVar7 != 0) && ((uVar6 & 1) == 0)) {
                pcVar13 = (char *)0x7f78;
                goto LAB_1018_5382;
              }
              str_AppendCStr((String *)0x102800e8,"\'");
              if (uVar7 != 0) {
                str_AssignCStr((String *)0x102800e8,"IF ");
              }
              if ((uVar6 & 8) != 0) {
                str_AssignCStr((String *)0x102800e8,"NOT ");
              }
              if ((uVar6 & 1) != 0) {
                str_AssignCStr((String *)0x102800e8,"Tokenized Statement");
                iVar5 = code_Length((Code *)0x1028000e);
                if (iVar5 != 0) {
                  str_AssignCStr((String *)0x102800e8," THEN ");
                  str_AssignCStr((String *)0x102800e8,"Tokenized Statement");
                }
              }
              if ((uVar6 & 0x10) != 0) {
                str_AssignCStr((String *)0x102800e8,"GOTO ");
              }
              if ((uVar6 & 0x20) != 0) {
                str_AssignCStr((String *)0x102800e8,"GOSUB ");
              }
              if ((uVar6 & 0x40) != 0) {
                str_AssignCStr((String *)0x102800e8,"RETURN ");
              }
              if ((uVar6 & 2) != 0) {
                pcVar13 = (char *)str_GetData(*(String **)
                                               *(undefined4 *)
                                                ((int)(void *)pVVar8->nodes + local_10 * 4));
                str_AssignCStr((String *)0x102800e8,
                               (char *)CONCAT22((int)((ulong)pVVar10 >> 0x10),pcVar13));
              }
              if ((uVar6 & 0x80) != 0) {
                str_AssignCStr((String *)0x102800e8,"LOOP");
              }
              str_AssignCStr((String *)0x102800e8,"\'?");
            }
            else {
              pcVar13 = (char *)0x7f5a;
LAB_1018_5382:
              str_AppendCStr((String *)0x102800e8,(char *)CONCAT22(0x1018,pcVar13));
            }
            str_AssignCStr((String *)0x102800e8,"\nCheck line ");
            lib_crt_1000_7ff0(uStack_8,local_30);
            str_AssignCStr((String *)0x102800e8,(char *)CONCAT22(unaff_SS,local_30));
            str_AssignCStr((String *)0x102800e8," of node ");
            uVar4 = uVar9;
            str_Concat((String *)0x102800e8,(short *)CONCAT22(uVar9,pVVar8->curName));
            str_AssignCStr((String *)0x102800e8," in your script ");
            uVar3 = str_GetData((String *)0x102800e8);
            local_6 = CONCAT22(uVar4,uVar3);
            if ((pVVar8->f_00b2 == 0) || (pVVar8->f_00b6 == 0)) goto LAB_1018_588a;
            uVar12 = (undefined2)pVVar8->f_00b6;
            uVar14 = (undefined2)((ulong)pVVar8->f_00b6 >> 0x10);
          }
          callback_Thunk0e((int)pVVar8->f_00b2,(int)((ulong)pVVar8->f_00b2 >> 0x10),uVar3,uVar4,2,
                           uVar12,uVar14);
        }
      }
      else if (uVar6 == 0x85) {
LAB_1018_5824:
        uVar3 = code_Tell((Code *)0x10280000);
        iVar5 = code_Length((Code *)0x10280000);
        vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,(int *)((int)&local_6 + 2)),0,iVar5,uVar3,
                           (Code *)CONCAT22(uVar4,pCVar11));
        if (99 < local_6._2_2_) {
LAB_1018_5882:
          iStack_c = 1;
          local_a = 1;
        }
      }
      else if ((int)uVar6 < 0x86) {
        if (uVar6 == 0x40) {
LAB_1018_5760:
          if (pVVar8->gosubDepth < 1) {
            if ((pVVar8->f_00b2 != 0) && (pVVar8->f_00b6 != 0)) {
              callback_Thunk0e((int)pVVar8->f_00b2,(int)((ulong)pVVar8->f_00b2 >> 0x10),0x8000,
                               0x1018,3,(int)pVVar8->f_00b6,(int)((ulong)pVVar8->f_00b6 >> 0x10));
            }
            pVVar8->gosubDepth = 0x10;
          }
          pVVar8->gosubDepth = pVVar8->gosubDepth + -1;
          local_10 = pVVar8->gosubNode[pVVar8->gosubDepth];
          pVVar8->pc = pVVar8->gosubPos[pVVar8->gosubDepth];
          pVVar8->gosubPos[pVVar8->gosubDepth] = 0;
          pVVar8->gosubNode[pVVar8->gosubDepth] = 0;
          local_a = 1;
          local_e = 1;
          pVVar8->returning = 1;
        }
        else if (uVar6 == 0x45) {
          uVar3 = code_Tell((Code *)0x10280000);
          iVar5 = code_Length((Code *)0x10280000);
          vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,(int *)((int)&local_6 + 2)),0,iVar5,uVar3
                             ,(Code *)CONCAT22(uVar4,pCVar11));
          if (99 < local_6._2_2_) goto LAB_1018_5760;
        }
        else {
          if (uVar6 != 0x4d) {
            if (uVar6 != 0x80) goto LAB_1018_519e;
            goto LAB_1018_5882;
          }
          uVar3 = code_Tell((Code *)0x10280000);
          iVar5 = code_Length((Code *)0x10280000);
          vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,(int *)((int)&local_6 + 2)),0,iVar5,uVar3
                             ,(Code *)CONCAT22(uVar4,pCVar11));
          if (local_6._2_2_ < 100) goto LAB_1018_5760;
        }
      }
      else {
        if (uVar6 != 0x8d) {
          if (uVar6 == 0x90) goto LAB_1018_5882;
          if (uVar6 == 0x95) goto LAB_1018_5824;
          if (uVar6 != 0x9d) goto LAB_1018_519e;
        }
        uVar3 = code_Tell((Code *)0x10280000);
        iVar5 = code_Length((Code *)0x10280000);
        vet_EvalExpression(this,(int *)CONCAT22(unaff_SS,(int *)((int)&local_6 + 2)),0,iVar5,uVar3,
                           (Code *)CONCAT22(uVar4,pCVar11));
        if (local_6._2_2_ < 100) goto LAB_1018_5882;
      }
    }
LAB_1018_588a:
    if ((uVar6 == 0) || (local_a != 0)) {
      if (local_e == 0) {
        if (iStack_c == 0) {
          pVVar8->looping = 0;
          uVar1 = *(undefined4 *)(pVVar8->currentNode * 4 + (int)(void *)pVVar8->nodes);
          uVar1 = *(undefined4 *)((int)uVar1 + 0xc);
          vet_EnterNode(this,*(undefined2 *)((int)uVar1 + 0x18),unaff_SI);
          pVVar8->setDone = 0;
          local_12 = 1;
          pVVar8->running = 1;
        }
        else {
          local_12 = 1;
          pVVar8->looping = 1;
          pVVar8->running = 0;
        }
      }
      else {
        pVVar8->looping = 0;
        vet_EnterNode(this,local_10,unaff_SI);
        if (pVVar8->returning == 0) {
          pVVar8->setDone = 0;
        }
        else {
          pVVar8->entered = 0;
        }
        pVVar8->running = 1;
      }
      return local_12;
    }
  } while( true );
}



// ==== 1018:593c  vet_InitGlobals ====

/* [vet] (inferred) */

void __stdcall16far vet_InitGlobals(VetVM *this,undefined2 param_2)

{
  undefined4 uVar1;
  int iVar2;
  void **ppvVar3;
  int iVar4;
  undefined2 unaff_SS;
  undefined2 uVar5;
  long lVar6;
  int local_a;
  int local_8 [3];
  
  lVar6 = list_RemoveHead(((VetVM *)this)->pending,this._2_2_);
  local_8[2] = (int)((ulong)lVar6 >> 0x10);
  if (lVar6 != 0) {
    do {
      local_8[2] = (int)((ulong)lVar6 >> 0x10);
      iVar2 = (int)lVar6;
      local_8[0] = local_8[2];
      ppvVar3 = ((VetVM *)this)->pending;
      local_a = iVar2;
      list_Next(ppvVar3,this._2_2_,&local_a,unaff_SS);
      list_GetData(ppvVar3,this._2_2_,iVar2,local_8[2]);
      list_RemoveNode(ppvVar3,this._2_2_,iVar2,local_8[2]);
      ((VetVM *)this)->f_01d2 = ((VetVM *)this)->f_01d2 + -1;
      local_8[2] = local_8[0];
      lVar6 = CONCAT22(local_8[0],local_a);
    } while (local_8[0] != 0 || local_a != 0);
  }
  iVar2 = 0;
  uVar5 = 0x1030;
  if (0 < ((VetVM *)this)->nodeCount) {
    iVar4 = 0;
    do {
      uVar1 = *(undefined4 *)(iVar4 + (int)(void *)((VetVM *)this)->nodes);
      *(undefined2 *)((int)uVar1 + 6) = 0;
      uVar1 = *(undefined4 *)(iVar4 + (int)(void *)((VetVM *)this)->nodes);
      iVar4 = iVar4 + 4;
      *(undefined2 *)((int)uVar1 + 8) = 0;
      iVar2 = iVar2 + 1;
    } while (iVar2 < ((VetVM *)this)->nodeCount);
    uVar5 = unaff_SS;
  }
  ((VetVM *)this)->gosubDepth = 0;
  if ((*(byte *)&DAT_1030_25a9 & 1) == 0) {
    *(byte *)&DAT_1030_25a9 = *(byte *)&DAT_1030_25a9 | 1;
    str_ctor((String *)0x102800f4);
    atexit(0x7910,0x1018);
  }
  str_AppendCStr((String *)0x102800f4,"TRUE");
  local_a = vet_FindNode(this,(int *)CONCAT22(unaff_SS,local_8 + 2),0xf4);
  if (local_a != 0) {
    local_8[1] = 100;
    local_8[0] = 0;
    vet_StoreVariable(this,0,(int *)CONCAT22(unaff_SS,local_8),(int *)CONCAT22(unaff_SS,local_8 + 1)
                      ,local_8[2]);
  }
  if ((*(byte *)&DAT_1030_25a9 & 1) == 0) {
    *(byte *)&DAT_1030_25a9 = *(byte *)&DAT_1030_25a9 | 1;
    str_ctor((String *)0x102800f4);
    atexit(0x7910,0x1018);
  }
  str_AppendCStr((String *)0x102800f4,"FALSE");
  local_a = vet_FindNode(this,(int *)CONCAT22(unaff_SS,local_8 + 2),0xf4);
  if (local_a != 0) {
    local_8[0] = 0;
    local_8[1] = 0;
    vet_StoreVariable(this,0,(int *)CONCAT22(unaff_SS,local_8),(int *)CONCAT22(unaff_SS,local_8 + 1)
                      ,local_8[2]);
  }
  if ((*(byte *)&DAT_1030_25a9 & 1) == 0) {
    *(byte *)&DAT_1030_25a9 = *(byte *)&DAT_1030_25a9 | 1;
    str_ctor((String *)0x102800f4);
    atexit(0x7910,0x1018);
  }
  str_AppendCStr((String *)0x102800f4,"TIME");
  local_a = vet_FindNode(this,(int *)CONCAT22(unaff_SS,local_8 + 2),0xf4);
  if (local_a != 0) {
    local_8[0] = 0;
    local_8[1] = 0;
    vet_StoreVariable(this,0,(int *)CONCAT22(unaff_SS,local_8),(int *)CONCAT22(unaff_SS,local_8 + 1)
                      ,local_8[2]);
  }
  return;
}



// ==== 1018:5b44  vet_StoreVariableThunk ====

/* [vet]  */

void __stdcall16far vet_StoreVariableThunk(VetVM *this,int param_2,int param_3,int param_4)

{
  undefined2 unaff_SS;
  int in_stack_00000008;
  
  vet_StoreVariable(this,in_stack_00000008,(int *)CONCAT22(unaff_SS,&param_2),
                    (int *)CONCAT22(unaff_SS,&param_3),param_4);
  return;
}



// ==== 1018:5b64  vepfn_NextCompetitionHelper ====

/* [vepfn]  */

void __stdcall16far vepfn_NextCompetitionHelper(VetVM *param_1,int param_2,int param_3,int param_4)

{
  undefined2 unaff_SS;
  int local_6;
  int local_4;
  
  local_4 = param_2;
  local_6 = param_3;
  vet_StoreVariable(param_1,0,(int *)CONCAT22(unaff_SS,&local_4),(int *)CONCAT22(unaff_SS,&local_6),
                    param_4);
  return;
}



// ==== 1018:5b90  vet_SetNamedVariable ====

/* [vet] stores a value into the variable with the given name (was misnamed vet_CallBuiltin) */

int __stdcall16far
vet_SetNamedVariable(VetVM *this,int param_2,int param_3,int param_4,char *param_5)

{
  int iVar1;
  undefined2 unaff_SI;
  undefined2 unaff_DI;
  int iVar2;
  undefined2 unaff_SS;
  undefined4 uVar3;
  int local_8;
  int local_6;
  int local_4;
  
  uVar3 = CONCAT22(unaff_DI,unaff_SI);
  if ((DAT_1030_25a9 & 1) == 0) {
    DAT_1030_25a9 = DAT_1030_25a9 | 1;
    str_ctor((String *)0x102800f4);
    atexit(0x7910,0x1018);
  }
  str_AppendCStr((String *)0x102800f4,param_5);
  if (((VetVM *)this)->nodes != (void *)0x0) {
    local_4 = 0;
    iVar2 = ((VetVM *)this)->nodeCount + -1;
    if (-1 < iVar2) {
      do {
        local_6 = local_4 + iVar2 >> 1;
        iVar1 = str_Compare(*(String **)
                             *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_6 * 4),0xf4
                            ,uVar3);
        if (iVar1 == 0) {
          iVar2 = 1;
          goto LAB_1018_5c3e;
        }
        if (iVar1 < 1) {
          local_4 = local_6 + 1;
        }
        else {
          iVar2 = local_6 + -1;
        }
      } while (local_4 <= iVar2);
    }
  }
  local_6 = ((VetVM *)this)->nodeCount + 1;
  iVar2 = 0;
LAB_1018_5c3e:
  if (iVar2 != 0) {
    local_4 = param_3;
    local_8 = param_4;
    vet_StoreVariable(this,param_2,(int *)CONCAT22(unaff_SS,&local_4),
                      (int *)CONCAT22(unaff_SS,&local_8),local_6);
  }
  return iVar2;
}



// ==== 1018:5c70  vet_FindVariable ====

/* [vet] used by VARDLG (inferred) */

int __stdcall16far vet_FindVariable(VetVM *this,int param_2,int param_3,char *param_4)

{
  int iVar1;
  VetVM *pVVar2;
  undefined2 unaff_SI;
  undefined2 unaff_DI;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined4 uVar5;
  int local_8;
  int local_6;
  int local_4;
  
  uVar5 = CONCAT22(unaff_DI,unaff_SI);
  if ((DAT_1030_25a9 & 1) == 0) {
    DAT_1030_25a9 = DAT_1030_25a9 | 1;
    str_ctor((String *)0x102800f4);
    atexit(0x7910,0x1018);
  }
  str_AppendCStr((String *)0x102800f4,param_4);
  uVar4 = (undefined2)((ulong)this >> 0x10);
  pVVar2 = (VetVM *)this;
  if (pVVar2->nodes != (void *)0x0) {
    local_4 = 0;
    iVar3 = pVVar2->nodeCount + -1;
    if (-1 < iVar3) {
      do {
        local_6 = local_4 + iVar3 >> 1;
        iVar1 = str_Compare(*(String **)*(undefined4 *)((int)(void *)pVVar2->nodes + local_6 * 4),
                            0xf4,uVar5);
        if (iVar1 == 0) {
          iVar3 = 1;
          goto LAB_1018_5d1e;
        }
        if (iVar1 < 1) {
          local_4 = local_6 + 1;
        }
        else {
          iVar3 = local_6 + -1;
        }
      } while (local_4 <= iVar3);
    }
  }
  local_6 = pVVar2->nodeCount + 1;
  iVar3 = 0;
LAB_1018_5d1e:
  if (iVar3 != 0) {
    local_4 = param_2;
    local_8 = param_3;
    vet_StoreVariable(this,0,(int *)CONCAT22(unaff_SS,&local_4),(int *)CONCAT22(unaff_SS,&local_8),
                      local_6);
  }
  return iVar3;
}



// ==== 1018:5d4e  vet_RandomPickA ====

/* [vet] rand + vet_GetVariable (inferred) */

int __stdcall16far vet_RandomPickA(VetVM *this,int param_2)

{
  int iVar1;
  int iVar2;
  undefined2 unaff_SS;
  int in_stack_00000008;
  undefined4 local_c;
  int local_8;
  int local_6;
  int local_4;
  
  local_c = 0;
  local_8 = 0;
  iVar1 = vet_GetVariable(this,in_stack_00000008,
                          (undefined2 *)CONCAT22(unaff_SS,(undefined2 *)((int)&local_c + 2)),
                          (int *)CONCAT22(unaff_SS,&local_8),param_2);
  if ((iVar1 != 0) && (0 < local_c._2_2_)) {
    local_4 = local_c._2_2_;
    local_6 = rand();
    local_8 = local_8 + local_6 % (local_4 + 1);
    iVar1 = local_c._2_2_;
    iVar2 = rand();
    local_8 = local_8 - iVar2 % (iVar1 + 1);
  }
  return local_8;
}



// ==== 1018:5db2  vet_RandomPickB ====

/* [vet] rand + vet_GetVariable (inferred) */

int __stdcall16far vet_RandomPickB(VetVM *this,int param_2)

{
  int iVar1;
  int iVar2;
  undefined2 unaff_SS;
  int local_a;
  int local_8;
  int local_6;
  int local_4;
  
  local_8 = 0;
  local_a = 0;
  iVar1 = vet_GetVariable(this,0,(int *)CONCAT22(unaff_SS,&local_8),
                          (int *)CONCAT22(unaff_SS,&local_a),param_2);
  if ((iVar1 != 0) && (0 < local_8)) {
    local_4 = local_8;
    local_6 = rand();
    iVar1 = local_8;
    local_a = local_a + local_6 % (local_4 + 1);
    iVar2 = rand();
    local_a = local_a - iVar2 % (iVar1 + 1);
  }
  return local_a;
}



// ==== 1018:5e14  vet_RandomString ====

/* [vet] (inferred) */

int __stdcall16far vet_RandomString(VetVM *this,int param_2,char *param_3)

{
  bool bVar1;
  int iVar2;
  undefined2 unaff_SI;
  undefined2 unaff_DI;
  int iVar3;
  undefined2 unaff_SS;
  undefined4 uVar4;
  undefined2 uVar5;
  int local_c;
  int local_a;
  int local_8;
  int local_6;
  int local_4;
  
  uVar4 = CONCAT22(unaff_DI,unaff_SI);
  if ((DAT_1030_25aa & 1) == 0) {
    DAT_1030_25aa = DAT_1030_25aa | 1;
    str_ctor((String *)0x10280100);
    atexit(0x7904,0x1018);
  }
  str_AppendCStr((String *)0x10280100,param_3);
  if (((VetVM *)this)->nodes != (void *)0x0) {
    local_4 = 0;
    iVar3 = ((VetVM *)this)->nodeCount + -1;
    if (-1 < iVar3) {
      do {
        local_a = local_4 + iVar3 >> 1;
        iVar2 = str_Compare(*(String **)
                             *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_a * 4),
                            0x100,uVar4);
        if (iVar2 == 0) {
          bVar1 = true;
          goto LAB_1018_5ebc;
        }
        if (iVar2 < 1) {
          local_4 = local_a + 1;
        }
        else {
          iVar3 = local_a + -1;
        }
      } while (local_4 <= iVar3);
    }
  }
  local_a = ((VetVM *)this)->nodeCount + 1;
  bVar1 = false;
LAB_1018_5ebc:
  if (bVar1) {
    local_8 = 0;
    uVar5 = 0;
    local_c = 0;
    iVar3 = vet_GetVariable(this,param_2,(int *)CONCAT22(unaff_SS,&local_8),
                            (int *)CONCAT22(unaff_SS,&local_c),local_a);
    if ((iVar3 != 0) && (0 < local_8)) {
      local_4 = local_8;
      local_6 = rand(uVar4,uVar5);
      iVar3 = local_8;
      local_c = local_c + local_6 % (local_4 + 1);
      iVar2 = rand();
      local_c = local_c - iVar2 % (iVar3 + 1);
    }
    return local_c;
  }
  return 0;
}



// ==== 1018:5f2e  vet_NewGame ====

/* [vet] enter @START; clear all variables; TRUE=100 FALSE=0 TIME=0; srand(timeGetTime) */

void __stdcall16far vet_NewGame(VetVM *this,undefined2 param_2)

{
  short *psVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  int unaff_SI;
  short *psVar5;
  undefined4 uVar6;
  
  uVar6 = list_RemoveHead(((VetVM *)this)->listA,this._2_2_);
  uVar2 = (undefined2)((ulong)uVar6 >> 0x10);
  *(int *)&((VetVM *)this)->current = (int)uVar6;
  *(undefined2 *)((int)&((VetVM *)this)->current + 2) = uVar2;
  vet_SetCurrentNode(this,1,CONCAT22(uVar2,*(undefined2 *)&((VetVM *)this)->current));
  vet_EnterNode(this,((VetVM *)this)->startNode,unaff_SI);
  ((VetVM *)this)->running = 1;
  vet_FlushPending(this,0xffff);
  if (0 < ((VetVM *)this)->nodeCount) {
    iVar4 = 0;
    iVar3 = 0;
    do {
      uVar6 = *(undefined4 *)(iVar4 + (int)(void *)((VetVM *)this)->nodes);
      *(undefined2 *)((int)uVar6 + 6) = 0;
      uVar6 = *(undefined4 *)(iVar4 + (int)(void *)((VetVM *)this)->nodes);
      iVar4 = iVar4 + 4;
      *(undefined2 *)((int)uVar6 + 8) = 0;
      iVar3 = iVar3 + 1;
    } while (iVar3 < ((VetVM *)this)->nodeCount);
  }
  ((VetVM *)this)->gosubDepth = 0;
  vet_SetNamedVariable(this,0,0,100,"TRUE");
  vet_SetNamedVariable(this,0,0,0,"FALSE");
  vet_SetNamedVariable(this,0,0,0,"TIME");
  psVar5 = ((VetVM *)this)->gosubNode;
  for (iVar3 = 1; iVar3 != 0; iVar3 = iVar3 + -1) {
    psVar1 = psVar5;
    psVar5 = psVar5 + 1;
    *psVar1 = 0;
  }
  ((VetVM *)this)->pc = 0;
  ((VetVM *)this)->setDone = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x90 = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x8e = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x2d4 = 0;
  *(undefined2 *)&((VetVM *)this)->field_0x2d2 = 0;
  ((VetVM *)this)->running = 1;
  ((VetVM *)this)->entered = 1;
  uVar2 = TIMEGETTIME(0x1018);
  srand(uVar2);
  return;
}



// ==== 1018:6052  vet_SetBusyFlags ====

/* [vet] VetVM +0x1da: bit1 description pending; bit4 music loading; bit8 sound loading (set by
   ExecuteNextVepCmnd); cleared by TAKE Done (A3) */

uint __stdcall16far vet_SetBusyFlags(VetVM *this,int param_2,uint param_3)

{
  uint uVar1;
  VetVM *pVVar2;
  undefined2 uVar3;
  
  pVVar2 = (VetVM *)this;
  uVar3 = (undefined2)((ulong)this >> 0x10);
  if (param_2 == 0) {
    uVar1 = pVVar2->busyFlags & ~param_3;
  }
  else {
    uVar1 = pVVar2->busyFlags | param_3;
  }
  pVVar2->busyFlags = uVar1;
  return uVar1;
}



// ==== 1018:6082  vet_GetBusyFlags ====

/* [vet] BUSY() built-in returns 100 if flags & 3 */

ushort __stdcall16far vet_GetBusyFlags(VetVM *this)

{
  return ((VetVM *)this)->busyFlags;
}



// ==== 1018:6092  vet_Restart ====

/* [vet] enter start node; reset run state */

void __stdcall16far vet_Restart(VetVM *this,undefined2 param_2)

{
  int unaff_SI;
  
  vet_EnterNode(this,((VetVM *)this)->startNode,unaff_SI);
  ((VetVM *)this)->setDone = 0;
  ((VetVM *)this)->pc = 0;
  ((VetVM *)this)->running = 1;
  return;
}



// ==== 1018:60c6  vet_JumpToNode ====

/* [vet] used by JUMPDLG; vet_EnterNode */

int __stdcall16far vet_JumpToNode(VetVM *this)

{
  int iVar1;
  undefined2 unaff_SI;
  VetVM *pVVar2;
  undefined2 unaff_DI;
  undefined2 uVar3;
  int iVar4;
  undefined4 uVar5;
  int local_8;
  int local_6;
  int local_4;
  
  uVar5 = CONCAT22(unaff_DI,unaff_SI);
  uVar3 = (undefined2)((ulong)this >> 0x10);
  pVVar2 = (VetVM *)this;
  if (pVVar2->nodes != (void *)0x0) {
    local_4 = 0;
    local_6 = pVVar2->nodeCount + -1;
    if (-1 < local_6) {
      do {
        local_8 = local_6 + local_4 >> 1;
        iVar1 = str_Compare(*(String **)*(undefined4 *)((int)(void *)pVVar2->nodes + local_8 * 4),
                            pVVar2->curName,uVar5);
        if (iVar1 == 0) {
          iVar1 = 1;
          goto LAB_1018_6152;
        }
        if (iVar1 < 1) {
          local_4 = local_8 + 1;
        }
        else {
          local_6 = local_8 + -1;
        }
      } while (local_4 <= local_6);
    }
  }
  local_8 = pVVar2->nodeCount + 1;
  iVar1 = 0;
LAB_1018_6152:
  iVar4 = (int)uVar5;
  if (iVar1 != 0) {
    str_Assign((String *)CONCAT22(uVar3,&pVVar2->field_0x1de),
               (short *)CONCAT22(uVar3,pVVar2->curName));
    vet_EnterNode(this,local_8,iVar4);
    pVVar2->setDone = 0;
    pVVar2->pc = 0;
    pVVar2->running = 1;
  }
  return iVar1;
}



// ==== 1018:6196  vet_LoadOrCompile ====

/* [vet]  */

short __stdcall16far vet_LoadOrCompile(VetVM *this,short recompile,char *fileName)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  undefined2 unaff_SI;
  uint uVar7;
  char *pcVar8;
  undefined2 uVar9;
  char *pcVar10;
  undefined2 unaff_SS;
  long lVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  char cStack_185;
  undefined2 local_184 [128];
  undefined1 local_84 [80];
  int local_34;
  int iStack_32;
  undefined2 uStack_30;
  undefined4 uStack_2e;
  uint local_a;
  int local_8;
  uint local_6;
  uint local_4;
  
  pcVar10 = (char *)local_184;
  uVar9 = (undefined2)((ulong)fileName >> 0x10);
  pcVar8 = (char *)fileName;
  uVar5 = 0xffff;
  do {
    if (uVar5 == 0) break;
    uVar5 = uVar5 - 1;
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 1;
  } while (*pcVar1 != '\0');
  uVar5 = ~uVar5;
  pcVar8 = pcVar8 + -uVar5;
  for (uVar6 = uVar5 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
    pcVar2 = pcVar10;
    pcVar10 = pcVar10 + 2;
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
    pcVar2 = pcVar10;
    pcVar10 = pcVar10 + 1;
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 1;
    *pcVar2 = *pcVar1;
  }
  iVar3 = vet_NeedsRecompile(this,local_184,unaff_SS);
  if (iVar3 == 0) {
    pcVar10 = (char *)local_184;
    uVar5 = 0xffff;
    do {
      if (uVar5 == 0) break;
      uVar5 = uVar5 - 1;
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 1;
    } while (*pcVar1 != '\0');
    uVar5 = ~uVar5;
    local_6 = uVar5 - 1;
    local_4 = local_6;
    uVar6 = local_6;
    do {
      uVar7 = uVar6;
      uVar6 = uVar7 - 1;
      if ((int)uVar6 < 1) break;
    } while (*(char *)((int)local_184 + (uVar7 - 1)) != '.');
    if ((int)uVar6 < 1) {
      *(undefined1 *)((int)local_184 + (uVar5 - 1)) = 0x2e;
    }
    else {
      uVar5 = uVar7;
    }
    uVar6 = (uint)(*(char *)0x7c82 == '.');
    do {
      *(undefined1 *)((int)local_184 + uVar5) = *(undefined1 *)(uVar6 + 0x7c82);
      uVar5 = uVar5 + 1;
      pcVar10 = (char *)(uVar6 + 0x7c83);
      uVar6 = uVar6 + 1;
    } while (*pcVar10 != '\0');
    local_4 = 0;
    lib_ios_1000_2060(&local_34,unaff_SS,1);
    lib_ios_1000_23fe(&local_34,unaff_SS,*(undefined2 *)&DAT_1030_0bd8,0xa1,local_184,unaff_SS);
    if (*(int *)((int)*(undefined4 *)(local_84 + *(int *)(local_34 + 2) + 0x54) + 0x2a) != -1) {
      if (((VetVM *)this)->nodes != (void *)0x0) {
        vet_FreeNodes(this);
      }
      local_4 = vet_ReadCompiled(this,(undefined4 *)CONCAT22(unaff_SS,&local_34));
    }
    ifstream_vbase_dtor((int)&uStack_2e + 2,unaff_SS);
    ios_dtor((int)&uStack_2e + 2,unaff_SS);
    uVar5 = local_4;
    uVar9 = unaff_SS;
  }
  else {
    uVar5 = 0;
    uVar9 = 0x1030;
  }
  if (uVar5 != 0) goto LAB_1018_6845;
  ((VetVM *)this)->running = 1;
  ((VetVM *)this)->entered = 1;
  local_a = uVar5;
  lVar11 = list_RemoveHead(((VetVM *)this)->listA,this._2_2_);
  while (lVar11 != 0) {
    list_DeleteHead(((VetVM *)this)->listA,this._2_2_);
    lVar11 = list_RemoveHead(((VetVM *)this)->listA,this._2_2_);
  }
  lVar11 = list_RemoveHead(((VetVM *)this)->pending,this._2_2_);
  while (lVar11 != 0) {
    list_DeleteHead(((VetVM *)this)->pending,this._2_2_);
    lVar11 = list_RemoveHead(((VetVM *)this)->pending,this._2_2_);
  }
  *(undefined4 *)&((VetVM *)this)->field_0x7e = 0;
  pcVar10 = (char *)local_184;
  uVar5 = 0xffff;
  do {
    if (uVar5 == 0) break;
    uVar5 = uVar5 - 1;
    pcVar1 = pcVar10;
    pcVar10 = pcVar10 + 1;
  } while (*pcVar1 != '\0');
  uVar5 = ~uVar5;
  local_6 = uVar5 - 1;
  local_4 = local_6;
  uVar6 = local_6;
  do {
    uVar7 = uVar6;
    uVar6 = uVar7 - 1;
    if ((int)uVar6 < 1) break;
  } while (*(char *)((int)local_184 + (uVar7 - 1)) != '.');
  if ((int)uVar6 < 1) {
    *(undefined1 *)((int)local_184 + (uVar5 - 1)) = 0x2e;
  }
  else {
    uVar5 = uVar7;
  }
  uVar6 = (uint)(*(char *)0x7c88 == '.');
  do {
    *(undefined1 *)((int)local_184 + uVar5) = *(undefined1 *)(uVar6 + 0x7c88);
    uVar5 = uVar5 + 1;
    pcVar10 = (char *)(uVar6 + 0x7c89);
    uVar6 = uVar6 + 1;
  } while (*pcVar10 != '\0');
  pcVar10 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
  uVar9 = unaff_SS;
  iVar3 = _LOPEN(0x1010,0,local_184);
  if (iVar3 == -1) {
    if ((((VetVM *)this)->f_00b2 != 0) && (((VetVM *)this)->f_00b6 != 0)) {
      pcVar10 = (char *)0x1010;
      callback_Thunk0e((int)((VetVM *)this)->f_00b2,(int)((ulong)((VetVM *)this)->f_00b2 >> 0x10),
                       0x8064,0x1018,0,(int)((VetVM *)this)->f_00b6,
                       (int)((ulong)((VetVM *)this)->f_00b6 >> 0x10));
    }
    pcVar8 = (char *)local_184;
    uVar5 = 0xffff;
    do {
      if (uVar5 == 0) break;
      uVar5 = uVar5 - 1;
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 1;
    } while (*pcVar1 != '\0');
    uVar5 = ~uVar5;
    local_6 = uVar5 - 1;
    local_4 = local_6;
    do {
      uVar6 = local_6;
      local_6 = uVar6 - 1;
      if ((int)local_6 < 1) break;
    } while (*(char *)((int)local_184 + (uVar6 - 1)) != '.');
    if ((int)local_6 < 1) {
      *(undefined1 *)((int)local_184 + (uVar5 - 1)) = 0x2e;
    }
    else {
      uVar5 = uVar6;
    }
    uVar6 = (uint)(*(char *)0x7c8e == '.');
    do {
      *(undefined1 *)((int)local_184 + uVar5) = *(undefined1 *)(uVar6 + 0x7c8e);
      uVar5 = uVar5 + 1;
      pcVar8 = (char *)(uVar6 + 0x7c8f);
      uVar6 = uVar6 + 1;
    } while (*pcVar8 != '\0');
    ((VetVM *)this)->version = 5;
    *(undefined2 *)&((VetVM *)this)->field_0xbc = 1;
    ((VetVM *)this)->exprMode = 1;
    pcVar8 = (char *)local_184;
    uVar5 = 0xffff;
    do {
      if (uVar5 == 0) break;
      uVar5 = uVar5 - 1;
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 1;
    } while (*pcVar1 != '\0');
    local_8 = ~uVar5 - 2;
    *(undefined2 *)&DAT_1030_0a28 = 0;
    local_6 = 0;
    iVar3 = 0;
    do {
      *(char *)((int)local_184 + local_8) = (char)iVar3 + '0';
      pcVar8 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      local_4 = _LOPEN(pcVar10,0,local_184);
      if (local_4 != 0xffff) {
        _LCLOSE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_4);
        pcVar8 = (char *)0x1018;
        iVar4 = vep_CompileFile(this,local_184,unaff_SS);
        if (iVar4 != 0) {
          local_a = 1;
        }
      }
      iVar3 = iVar3 + 1;
      pcVar10 = pcVar8;
    } while (iVar3 < 10);
    if (*(int *)&DAT_1030_0a28 != 0) {
      sprintf(local_84);
      pcVar8 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      MESSAGEBOX(0x1000,0,0x80b0,0x1018,local_84,unaff_SS);
    }
    if ((((VetVM *)this)->f_00b2 != 0) && (((VetVM *)this)->f_00b6 != 0)) {
      pcVar8 = (char *)0x1010;
      callback_Thunk0e((int)((VetVM *)this)->f_00b2,(int)((ulong)((VetVM *)this)->f_00b2 >> 0x10),
                       0x80be,0x1018,0,(int)((VetVM *)this)->f_00b6,
                       (int)((ulong)((VetVM *)this)->f_00b6 >> 0x10));
    }
    pcVar10 = (char *)local_184;
    uVar5 = 0xffff;
    do {
      if (uVar5 == 0) break;
      uVar5 = uVar5 - 1;
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 1;
    } while (*pcVar1 != '\0');
    uVar5 = ~uVar5;
    local_6 = uVar5 - 1;
    local_4 = local_6;
    do {
      uVar6 = local_6;
      local_6 = uVar6 - 1;
      if ((int)local_6 < 1) break;
    } while (*(char *)((int)local_184 + (uVar6 - 1)) != '.');
    if ((int)local_6 < 1) {
      *(undefined1 *)((int)local_184 + (uVar5 - 1)) = 0x2e;
    }
    else {
      uVar5 = uVar6;
    }
    uVar6 = (uint)(*(char *)0x7c94 == '.');
    do {
      *(undefined1 *)((int)local_184 + uVar5) = *(undefined1 *)(uVar6 + 0x7c94);
      uVar5 = uVar5 + 1;
      pcVar10 = (char *)(uVar6 + 0x7c95);
      uVar6 = uVar6 + 1;
    } while (*pcVar10 != '\0');
    *(undefined2 *)&((VetVM *)this)->field_0xbc = 0;
    pcVar10 = (char *)local_184;
    uVar5 = 0xffff;
    do {
      if (uVar5 == 0) break;
      uVar5 = uVar5 - 1;
      pcVar1 = pcVar10;
      pcVar10 = pcVar10 + 1;
    } while (*pcVar1 != '\0');
    local_8 = ~uVar5 - 2;
    local_6 = 0;
    iVar3 = 0;
    do {
      *(char *)((int)local_184 + local_8) = (char)iVar3 + '0';
      pcVar10 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      local_4 = _LOPEN(pcVar8,0,local_184);
      if (local_4 != 0xffff) {
        _LCLOSE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_4);
        pcVar10 = (char *)0x1018;
        vep_ReadSourceFile(this,local_184,unaff_SS);
      }
      iVar3 = iVar3 + 1;
      pcVar8 = pcVar10;
    } while (iVar3 < 10);
    uVar5 = local_a;
  }
  else {
    _LCLOSE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar3);
    if ((((VetVM *)this)->f_00b2 != 0) && (((VetVM *)this)->f_00b6 != 0)) {
      callback_Thunk0e((int)((VetVM *)this)->f_00b2,(int)((ulong)((VetVM *)this)->f_00b2 >> 0x10),
                       0x803e,0x1018,0,(int)((VetVM *)this)->f_00b6,
                       (int)((ulong)((VetVM *)this)->f_00b6 >> 0x10));
    }
    ((VetVM *)this)->version = 4;
    *(undefined4 *)&((VetVM *)this)->field_0xbc = 1;
    uVar5 = vep_CompileFile(this,local_184,unaff_SS);
  }
  if (uVar5 == 0) {
    uVar5 = 0;
    if ((((VetVM *)this)->f_00b2 != 0) && (((VetVM *)this)->f_00b6 != 0)) {
      uVar12 = (undefined2)((VetVM *)this)->f_00b6;
      uVar13 = (undefined2)((ulong)((VetVM *)this)->f_00b6 >> 0x10);
      uVar9 = 0x8118;
      goto LAB_1018_67c4;
    }
  }
  else {
    if ((((VetVM *)this)->f_00b2 != 0) && (((VetVM *)this)->f_00b6 != 0)) {
      callback_Thunk0e((int)((VetVM *)this)->f_00b2,(int)((ulong)((VetVM *)this)->f_00b2 >> 0x10),
                       0x80de,0x1018,0,(int)((VetVM *)this)->f_00b6,
                       (int)((ulong)((VetVM *)this)->f_00b6 >> 0x10));
    }
    iVar3 = vet_Start(this,uVar9);
    uVar5 = 0;
    if (iVar3 != 0) {
      uVar5 = vep_Compile(this,recompile);
      local_a = uVar5;
      if (uVar5 != 0) {
        pcVar10 = (char *)local_184;
        uVar5 = 0xffff;
        do {
          if (uVar5 == 0) break;
          uVar5 = uVar5 - 1;
          pcVar1 = pcVar10;
          pcVar10 = pcVar10 + 1;
        } while (*pcVar1 != '\0');
        uVar5 = ~uVar5;
        local_6 = uVar5 - 1;
        local_4 = local_6;
        uVar6 = local_6;
        do {
          uVar7 = uVar6;
          uVar6 = uVar7 - 1;
          if ((int)uVar6 < 1) break;
        } while (*(char *)((int)local_184 + (uVar7 - 1)) != '.');
        if ((int)uVar6 < 1) {
          *(undefined1 *)((int)local_184 + (uVar5 - 1)) = 0x2e;
        }
        else {
          uVar5 = uVar7;
        }
        iVar3 = 1;
        do {
          *(undefined1 *)((int)local_184 + uVar5) = *(undefined1 *)(iVar3 + 0x7c82);
          uVar5 = uVar5 + 1;
          pcVar10 = (char *)(iVar3 + 0x7c83);
          iVar3 = iVar3 + 1;
        } while (*pcVar10 != '\0');
        local_4 = 0;
        lib_ios_1000_2558(&iStack_32,unaff_SS,1,*(undefined2 *)&DAT_1030_0bd8,0x82,local_184,
                          unaff_SS);
        if (*(int *)((int)*(undefined4 *)(local_84 + *(int *)(iStack_32 + 2) + 0x56) + 0x2a) != -1)
        {
          local_4 = vet_WriteCompiled(this,&iStack_32,CONCAT22(unaff_SI,uVar9));
        }
        ofstream_vbase_dtor((int)&uStack_2e + 2,unaff_SS);
        ios_dtor((int)&uStack_2e + 2,unaff_SS);
        uVar5 = local_4;
      }
    }
    if (((uVar5 == 0) && (((VetVM *)this)->f_00b2 != 0)) && (((VetVM *)this)->f_00b6 != 0)) {
      uVar12 = (undefined2)((VetVM *)this)->f_00b6;
      uVar13 = (undefined2)((ulong)((VetVM *)this)->f_00b6 >> 0x10);
      uVar9 = 0x80fc;
LAB_1018_67c4:
      callback_Thunk0e((int)((VetVM *)this)->f_00b2,(int)((ulong)((VetVM *)this)->f_00b2 >> 0x10),
                       uVar9,0x1018,1,uVar12,uVar13);
    }
  }
  lVar11 = list_RemoveHead(((VetVM *)this)->listA,this._2_2_);
  if (lVar11 != 0) {
    local_a = uVar5;
    do {
      list_DeleteHead(((VetVM *)this)->listA,this._2_2_);
      lVar11 = list_RemoveHead(((VetVM *)this)->listA,this._2_2_);
    } while (lVar11 != 0);
  }
  lVar11 = list_RemoveHead(((VetVM *)this)->pending,this._2_2_);
  if (lVar11 != 0) {
    local_a = uVar5;
    do {
      list_DeleteHead(((VetVM *)this)->pending,this._2_2_);
      lVar11 = list_RemoveHead(((VetVM *)this)->pending,this._2_2_);
    } while (lVar11 != 0);
  }
LAB_1018_6845:
  ((VetVM *)this)->exprMode = (uint)(4 < ((VetVM *)this)->version);
  return uVar5;
}



// ==== 1018:6866  take_CompileVepExpr ====

/* [take] compiles the inline VEP expression of opcode A0 */

int __stdcall16far take_CompileVepExpr(TakePlayer *this)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 unaff_SS;
  char *in_stack_00000008;
  Code *pCVar3;
  int local_6 [2];
  
  local_6[1] = 0;
  if ((DAT_1030_25ab & 1) == 0) {
    DAT_1030_25ab = DAT_1030_25ab | 1;
    vetnode_ctor_size((VetNode *)0x1028010c,0x20,(char *)0x0);
    atexit(0x78f8);
  }
  if ((DAT_1030_25ab & 2) == 0) {
    DAT_1030_25ab = DAT_1030_25ab | 2;
    vetnode_ctor_size((VetNode *)0x10280118,0x20,(char *)0x0);
    atexit(0x78ec);
  }
  if ((DAT_1030_25ab & 4) == 0) {
    DAT_1030_25ab = DAT_1030_25ab | 4;
    str_ctor((String *)0x10280124);
    atexit(0x78e0);
  }
  if ((DAT_1030_25ab & 8) == 0) {
    DAT_1030_25ab = DAT_1030_25ab | 8;
    str_ctor((String *)0x10280130);
    atexit(0x78d4);
  }
  if ((DAT_1030_25ab & 0x10) == 0) {
    DAT_1030_25ab = DAT_1030_25ab | 0x10;
    code_ctor((Code *)0x1028013c);
    atexit(0x78c8,0x1018);
  }
  str_AppendCStr((String *)0x1028010c,in_stack_00000008);
  vep_ClassifyStatement
            (this,0x130,0x1028,0x118,0x1028,0x124,0x1028,local_6 + 1,unaff_SS,0x10c,0x1028);
  code_Reset((Code *)0x1028013c);
  vep_CompileStatement(this,0,0x118,0x1028,0x13c,0x1028);
  pCVar3 = (Code *)0x1028013c;
  uVar1 = code_Tell((Code *)0x1028013c);
  iVar2 = code_Length((Code *)0x1028013c);
  vet_EvalExpression((VetVM *)this,(int *)CONCAT22(unaff_SS,local_6),0,iVar2,uVar1,pCVar3);
  return local_6[0];
}



// ==== 1018:69be  vet_SaveGame ====

/* [vet] writes "Izzy_Adv_24:" header + state to ostream */

undefined2 __stdcall16far vet_SaveGame(VetVM *this,undefined4 *param_2)

{
  char *pcVar1;
  undefined4 uVar2;
  char *pcVar3;
  VetVM *pVVar4;
  undefined2 uVar5;
  uint uVar6;
  undefined2 unaff_SI;
  undefined1 *puVar7;
  short *psVar8;
  undefined2 unaff_DI;
  undefined2 *puVar9;
  undefined2 unaff_SS;
  undefined4 uVar10;
  undefined1 local_13;
  undefined2 local_12;
  undefined2 local_10;
  int local_e;
  int local_c;
  ulong local_a;
  short *local_6;
  undefined2 local_4;
  
  uVar10 = CONCAT22(unaff_DI,unaff_SI);
  local_4 = 0;
  uVar2 = *(undefined4 *)((int)(undefined4 *)param_2 + *(int *)((int)*param_2 + 2) + 4);
  if (*(int *)((int)uVar2 + 0x2a) != -1) {
    pcVar3 = (char *)0x8132;
    uVar6 = 0xffff;
    do {
      if (uVar6 == 0) break;
      uVar6 = uVar6 - 1;
      pcVar1 = pcVar3;
      pcVar3 = pcVar3 + 1;
    } while (*pcVar1 != '\0');
    ostream_write(param_2,~uVar6 - 1,0x8132,0x1018);
    pVVar4 = (VetVM *)this;
    uVar5 = (undefined2)((ulong)this >> 0x10);
    ostream_write(param_2,2,(short *)CONCAT22(uVar5,&pVVar4->version));
    local_a = (ulong)(uint)local_a;
    puVar9 = (undefined2 *)&DAT_1030_2096;
    local_6 = (short *)&DAT_1030_1ff6;
    puVar7 = (undefined1 *)&DAT_1030_1ff6;
    do {
      local_4 = *puVar9;
      local_13 = (undefined1)local_4;
      ostream_write(param_2,1,&local_13,unaff_SS);
      ostream_write(param_2,local_4,puVar7,0x1030);
      puVar7 = puVar7 + 0x20;
      puVar9 = puVar9 + 1;
    } while (puVar9 < (undefined2 *)0x209f);
    ostream_write(param_2,2,&pVVar4->f_01d2,uVar5);
    ostream_write(param_2,2,&pVVar4->field_0x1d4,uVar5);
    ostream_write(param_2,2,&pVVar4->field_0x1d6,uVar5);
    ostream_write(param_2,2,&pVVar4->field_0x1d8,uVar5);
    ostream_write(param_2,2,&pVVar4->pc,uVar5);
    str_AppendChar((String *)CONCAT22(uVar5,&pVVar4->field_0x1de),1,param_2);
    ostream_write(param_2,2,&pVVar4->state1ea,uVar5);
    ostream_write(param_2,2,&pVVar4->setDone,uVar5);
    ostream_write(param_2,2,&pVVar4->gosubDepth,uVar5);
    local_a = 0;
    psVar8 = pVVar4->gosubNode;
    local_12 = 0x10;
    local_10 = 0;
    local_c = 0x10;
    local_e = 0;
    local_6 = psVar8;
    local_4 = uVar5;
    do {
      do {
        ostream_write(param_2,2,psVar8,local_4);
        ostream_write(param_2,2,psVar8 + -0x1c,local_4);
        psVar8 = psVar8 + 1;
        local_c = local_c + -1;
      } while (local_c != 0);
      local_e = local_e + -1;
    } while (-1 < local_e);
    str_AppendChar((String *)CONCAT22(uVar5,pVVar4->curName),1,param_2);
    str_AppendChar((String *)CONCAT22(uVar5,pVVar4->curDesc),1,param_2);
    code_WriteToStream((Code *)CONCAT22(uVar5,pVVar4->code1),(undefined4 *)param_2,param_2._2_2_,
                       (int)uVar10);
    code_WriteToStream((Code *)CONCAT22(uVar5,pVVar4->code2),(undefined4 *)param_2,param_2._2_2_,
                       (int)uVar10);
    str_AppendChar((String *)CONCAT22(uVar5,pVVar4->curS1),1,param_2);
    str_AppendChar((String *)CONCAT22(uVar5,&pVVar4->field_0x54),1,param_2);
    str_AppendChar((String *)CONCAT22(uVar5,&pVVar4->field_0x60),1,param_2);
    str_AppendChar((String *)CONCAT22(uVar5,pVVar4->curS2),1,param_2);
    ostream_write(param_2,2,&pVVar4->nodeFlag2,uVar5);
    ostream_write(param_2,2,&pVVar4->nodeFlag4,uVar5);
    ostream_write(param_2,2,&pVVar4->currentNode,uVar5);
    local_4 = vet_SaveVariables(this,(undefined4 *)param_2,uVar10);
  }
  return local_4;
}



// ==== 1018:6c80  vet_SaveVariables ====

/* [vet] called by vet_SaveGame */

undefined2 __stdcall16far vet_SaveVariables(VetVM *this,undefined2 param_2,undefined4 param_3)

{
  long lVar1;
  undefined4 *puVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  undefined4 *puVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined2 in_stack_0000000a;
  undefined4 local_8;
  undefined2 local_4;
  
  local_8 = 0;
  ostream_write(param_2,in_stack_0000000a,2,&((VetVM *)this)->nodeCount,this._2_2_);
  ostream_write(param_2,in_stack_0000000a,2,&((VetVM *)this)->startNode,this._2_2_);
  if (((VetVM *)this)->nodes != (void *)0x0) {
    if (0 < ((VetVM *)this)->nodeCount) {
      local_4 = 0;
      iVar7 = 0;
      iVar4 = local_8._2_2_;
      do {
        lVar1 = *(long *)((int)(void *)((VetVM *)this)->nodes + iVar7);
        if (lVar1 != 0) {
          uVar8 = (undefined2)((ulong)lVar1 >> 0x10);
          iVar5 = (int)lVar1;
          if (((*(int *)(iVar5 + 6) != 0) || (*(int *)(iVar5 + 8) != 0)) ||
             (*(int *)(iVar5 + 10) != 0)) {
            local_8 = (ulong)((int)local_8 + 1);
          }
        }
        iVar7 = iVar7 + 4;
        iVar4 = iVar4 + 1;
      } while (iVar4 < ((VetVM *)this)->nodeCount);
    }
    local_8 = local_8 & 0xffff;
    ostream_write(_param_2,2,&local_8,unaff_SS);
    if (0 < ((VetVM *)this)->nodeCount) {
      iVar4 = 0;
      do {
        puVar2 = (undefined4 *)*(long *)((int)(void *)((VetVM *)this)->nodes + iVar4);
        if (puVar2 != (undefined4 *)0x0) {
          uVar8 = (undefined2)((ulong)puVar2 >> 0x10);
          puVar6 = (undefined4 *)puVar2;
          if (((*(int *)((int)puVar6 + 6) != 0) || (*(int *)(puVar6 + 2) != 0)) ||
             (*(int *)((int)puVar6 + 10) != 0)) {
            str_AppendChar((String *)*puVar2,1,_param_2);
            uVar3 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
            ostream_write(_param_2,2,CONCAT22((int)((ulong)uVar3 >> 0x10),(int)uVar3 + 6));
            uVar3 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
            ostream_write(_param_2,2,CONCAT22((int)((ulong)uVar3 >> 0x10),(int)uVar3 + 8));
            uVar3 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
            ostream_write(_param_2,2,CONCAT22((int)((ulong)uVar3 >> 0x10),(int)uVar3 + 10));
            uVar3 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
            ostream_write(_param_2,2,CONCAT22((int)((ulong)uVar3 >> 0x10),(int)uVar3 + 4));
            uVar3 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar4);
            uVar8 = (undefined2)((ulong)uVar3 >> 0x10);
            iVar7 = (int)uVar3;
            if (0 < *(int *)(iVar7 + 10)) {
              ostream_write(_param_2,*(int *)(iVar7 + 10) * 2,*(undefined4 *)(iVar7 + 0x20));
            }
          }
        }
        iVar4 = iVar4 + 4;
        iVar7 = local_8._2_2_ + 1;
        local_8 = CONCAT22(iVar7,(int)local_8);
      } while (iVar7 < ((VetVM *)this)->nodeCount);
    }
  }
  return 1;
}



// ==== 1018:6e44  vet_LoadState ====

/* [vet] reads VM state from a stream (was misnamed input_OnMouseMessage) */

undefined2 __stdcall16far vet_LoadState(VetVM *this,int param_2,undefined4 *param_3)

{
  undefined4 *puVar1;
  char *pcVar2;
  byte *pbVar3;
  byte *pbVar4;
  long lVar5;
  undefined4 uVar6;
  int iVar7;
  uint uVar8;
  char *pcVar9;
  short *psVar10;
  undefined2 unaff_SI;
  undefined4 *puVar11;
  byte *pbVar12;
  undefined2 unaff_DI;
  char *pcVar13;
  byte *pbVar14;
  int iVar15;
  undefined2 unaff_SS;
  bool bVar16;
  bool bVar17;
  undefined4 uVar18;
  undefined2 in_stack_0000000a;
  undefined2 uVar19;
  undefined2 uVar20;
  undefined2 uVar21;
  undefined2 uVar22;
  undefined2 uStack_28;
  short *local_26;
  int iStack_24;
  byte local_22 [15];
  byte local_13 [5];
  int local_e;
  int local_c;
  undefined4 local_a;
  undefined4 local_6;
  
  uVar18 = CONCAT22(unaff_DI,unaff_SI);
  local_a = (ulong)(uint)local_a;
  pbVar12 = local_22;
  puVar11 = (undefined4 *)0x8140;
  for (iVar7 = 3; iVar7 != 0; iVar7 = iVar7 + -1) {
    pbVar4 = pbVar12;
    pbVar12 = pbVar12 + 4;
    puVar1 = puVar11;
    puVar11 = puVar11 + 1;
    *(undefined4 *)pbVar4 = *puVar1;
  }
  *(undefined2 *)pbVar12 = *(undefined2 *)puVar11;
  pbVar12[2] = *(byte *)((int)puVar11 + 2);
  uVar6 = *(undefined4 *)(param_2 + *(int *)((int)*_param_2 + 2) + 4);
  if (*(int *)((int)uVar6 + 0x2a) == -1) goto LAB_1018_7489;
  pcVar13 = (char *)0x8132;
  uVar8 = 0xffff;
  do {
    if (uVar8 == 0) break;
    uVar8 = uVar8 - 1;
    pcVar2 = pcVar13;
    pcVar13 = pcVar13 + 1;
  } while (*pcVar2 != '\0');
  pcVar13 = (char *)0x8132;
  istream_read(param_2,in_stack_0000000a,~uVar8 - 1,local_22,unaff_SS);
  pbVar12 = local_22;
  uVar8 = 0xffff;
  iVar7 = 0;
  do {
    if (uVar8 == 0) break;
    uVar8 = uVar8 - 1;
    pcVar2 = pcVar13;
    pcVar13 = pcVar13 + 1;
  } while (*pcVar2 != '\0');
  pcVar9 = (char *)~uVar8;
  bVar16 = pcVar13 < pcVar9;
  pbVar14 = (byte *)(pcVar13 + -(int)pcVar9);
  bVar17 = pbVar14 == (byte *)0x0;
  do {
    if (pcVar9 == (char *)0x0) break;
    pcVar9 = pcVar9 + -1;
    pbVar3 = pbVar14;
    pbVar14 = pbVar14 + 1;
    pbVar4 = pbVar12;
    pbVar12 = pbVar12 + 1;
    bVar16 = *pbVar4 < *pbVar3;
    bVar17 = *pbVar4 == *pbVar3;
  } while (bVar17);
  if (!bVar17) {
    iVar7 = (1 - (uint)bVar16) - (uint)(bVar16 != 0);
  }
  if (iVar7 != 0) {
    uVar19 = 0x8150;
LAB_1018_6ed3:
    MESSAGEBOX(0x1000,0x2000,0x3606,0x1008,uVar19,0x1018);
    return 0;
  }
  _local_26 = (int *)CONCAT22(this._2_2_,&((VetVM *)this)->version);
  istream_read(param_2,in_stack_0000000a,2,&((VetVM *)this)->version,this._2_2_);
  if (*_local_26 < 4) {
    MESSAGEBOX(0x1000,0x2000,0x3606,0x1008,0x8150,0x1018);
    if ((((VetVM *)this)->f_00b2 != 0) && (((VetVM *)this)->f_00b6 != 0)) {
      callback_Thunk0e((int)((VetVM *)this)->f_00b2,(int)((ulong)((VetVM *)this)->f_00b2 >> 0x10),
                       0x816c,0x1018,0x14,(int)((VetVM *)this)->f_00b6,
                       (int)((ulong)((VetVM *)this)->f_00b6 >> 0x10));
    }
    local_a = 0;
    goto LAB_1018_7489;
  }
  iVar7 = 0;
  local_6._2_2_ = (uint *)&DAT_1030_2096;
  do {
    istream_read(param_2,in_stack_0000000a,1,local_13,unaff_SS);
    uVar8 = (uint)local_13[0];
    if (uVar8 != 0x1f && 0x1e < local_13[0]) {
      uVar19 = 0x819e;
      goto LAB_1018_6ed3;
    }
    *local_6._2_2_ = uVar8;
    istream_read(param_2,in_stack_0000000a,uVar8,(undefined1 *)&DAT_1030_1ff6 + iVar7,0x1030);
    iVar15 = uVar8 + iVar7;
    iVar7 = iVar7 + 0x20;
    ((undefined1 *)&DAT_1030_1ff6)[iVar15] = 0;
    local_6._2_2_ = local_6._2_2_ + 1;
  } while (local_6._2_2_ < (uint *)0x209f);
  local_6._2_2_ = (uint *)0x0;
  if (0 < ((VetVM *)this)->nodeCount) {
    iVar7 = 0;
    do {
      uVar6 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar7);
      *(undefined2 *)((int)uVar6 + 6) = 0;
      uVar6 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar7);
      *(undefined2 *)((int)uVar6 + 8) = 0;
      uVar6 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar7);
      *(undefined2 *)((int)uVar6 + 10) = 0;
      uVar6 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar7);
      lVar5 = *(long *)((int)uVar6 + 0x20);
      if (lVar5 != 0) {
        uStack_28 = (undefined2)((ulong)lVar5 >> 0x10);
        operator_delete((int)lVar5,uStack_28);
        uVar6 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar7);
        *(undefined4 *)((int)uVar6 + 0x20) = 0;
      }
      iVar7 = iVar7 + 4;
      local_6._2_2_ = (uint *)((int)local_6._2_2_ + 1);
    } while ((int)local_6._2_2_ < ((VetVM *)this)->nodeCount);
  }
  istream_read(param_2,in_stack_0000000a,2,&((VetVM *)this)->f_01d2,this._2_2_);
  istream_read(param_2,in_stack_0000000a,2,&((VetVM *)this)->field_0x1d4,this._2_2_);
  istream_read(param_2,in_stack_0000000a,2,&((VetVM *)this)->field_0x1d6,this._2_2_);
  istream_read(param_2,in_stack_0000000a,2,&((VetVM *)this)->field_0x1d8,this._2_2_);
  istream_read(param_2,in_stack_0000000a,2,&((VetVM *)this)->pc,this._2_2_);
  str_ReadFromStream((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x1de),
                     (undefined4 *)param_2,in_stack_0000000a);
  istream_read(param_2,in_stack_0000000a,2,&((VetVM *)this)->state1ea,this._2_2_);
  istream_read(param_2,in_stack_0000000a,2,&((VetVM *)this)->setDone,this._2_2_);
  istream_read(param_2,in_stack_0000000a,2,&((VetVM *)this)->gosubDepth,this._2_2_);
  local_a = 0;
  psVar10 = ((VetVM *)this)->gosubNode;
  local_6._2_2_ = (uint *)this._2_2_;
  local_13[1] = 0x10;
  local_13[2] = 0;
  local_13[3] = 0;
  local_13[4] = 0;
  local_c = 0x10;
  local_e = 0;
  local_6._0_2_ = psVar10;
  do {
    do {
      istream_read(param_2,in_stack_0000000a,2,psVar10,local_6._2_2_);
      istream_read(param_2,in_stack_0000000a,2,psVar10 + -0x1c,local_6._2_2_);
      psVar10 = psVar10 + 1;
      local_c = local_c + -1;
    } while (local_c != 0);
    local_e = local_e + -1;
  } while (-1 < local_e);
  str_ReadFromStream((String *)CONCAT22(this._2_2_,((VetVM *)this)->curName),(undefined4 *)param_2,
                     in_stack_0000000a);
  str_ReadFromStream((String *)CONCAT22(this._2_2_,((VetVM *)this)->curDesc),(undefined4 *)param_2,
                     in_stack_0000000a);
  code_ReadFromStream((Code *)CONCAT22(this._2_2_,((VetVM *)this)->code1),_param_2);
  code_ReadFromStream((Code *)CONCAT22(this._2_2_,((VetVM *)this)->code2),_param_2);
  str_ReadFromStream((String *)CONCAT22(this._2_2_,((VetVM *)this)->curS1),(undefined4 *)param_2,
                     in_stack_0000000a);
  str_ReadFromStream((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x54),
                     (undefined4 *)param_2,in_stack_0000000a);
  str_ReadFromStream((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x60),
                     (undefined4 *)param_2,in_stack_0000000a);
  str_ReadFromStream((String *)CONCAT22(this._2_2_,((VetVM *)this)->curS2),(undefined4 *)param_2,
                     in_stack_0000000a);
  istream_read(param_2,in_stack_0000000a,2,&((VetVM *)this)->nodeFlag2,this._2_2_);
  istream_read(param_2,in_stack_0000000a,2,&((VetVM *)this)->nodeFlag4,this._2_2_);
  istream_read(param_2,in_stack_0000000a,2,&((VetVM *)this)->currentNode,this._2_2_);
  uVar19 = vet_LoadGame(this,_param_2);
  local_a = CONCAT22(uVar19,(uint)local_a);
  str_AppendCStr((String *)CONCAT22(this._2_2_,((VetVM *)this)->curName),"MAIN_MENU");
  if (((VetVM *)this)->nodes != (void *)0x0) {
    local_6._2_2_ = (uint *)0x0;
    psVar10 = (short *)(((VetVM *)this)->nodeCount + -1);
    if (-1 < (int)psVar10) {
      local_6._0_2_ = psVar10;
      do {
        iVar7 = (int)(short *)local_6 + (int)local_6._2_2_ >> 1;
        local_a = CONCAT22(local_a._2_2_,iVar7);
        iVar7 = str_Compare(*(String **)
                             *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + iVar7 * 4),
                            ((VetVM *)this)->curName,uVar18);
        if (iVar7 == 0) {
          local_c = 1;
          goto LAB_1018_72e6;
        }
        if (iVar7 < 1) {
          local_6._2_2_ = (uint *)((uint)local_a + 1);
        }
        else {
          local_6._0_2_ = (short *)((uint)local_a + -1);
        }
      } while ((int)local_6._2_2_ <= (int)(short *)local_6);
    }
  }
  local_a = CONCAT22(local_a._2_2_,((VetVM *)this)->nodeCount + 1);
  local_c = 0;
LAB_1018_72e6:
  iVar7 = (int)uVar18;
  if (local_c != 0) {
    str_Assign((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x1de),
               (short *)CONCAT22(this._2_2_,((VetVM *)this)->curName));
    vet_EnterNode(this,(uint)local_a,iVar7);
    ((VetVM *)this)->setDone = 0;
    ((VetVM *)this)->pc = 0;
    ((VetVM *)this)->running = 1;
  }
  ((VetVM *)this)->gosubDepth = 0;
  if ((((VetVM *)this)->nodeFlag4 == 0) && (((VetVM *)this)->nodeFlag2 == 0)) goto LAB_1018_7489;
  uVar21 = 0x1018;
  uVar19 = 0x7f1c;
  uVar18 = str_GetData((String *)CONCAT22(this._2_2_,((VetVM *)this)->curS2));
  iVar7 = _fstricmp(uVar18,uVar19,uVar21);
  if (iVar7 == 0) {
    *(undefined2 *)&((VetVM *)this)->field_0x2da = 0;
    uVar18 = str_GetData((String *)CONCAT22(this._2_2_,&((VetVM *)this)->field_0x82));
    if ((*(long *)&((VetVM *)this)->field_0xaa != 0) && (*(long *)&((VetVM *)this)->field_0xae != 0)
       ) {
      uVar20 = (undefined2)*(undefined4 *)&((VetVM *)this)->field_0xae;
      uVar22 = (undefined2)((ulong)*(undefined4 *)&((VetVM *)this)->field_0xae >> 0x10);
      uVar19 = (undefined2)*(undefined4 *)&((VetVM *)this)->field_0xaa;
      uVar21 = (undefined2)((ulong)*(undefined4 *)&((VetVM *)this)->field_0xaa >> 0x10);
LAB_1018_7458:
      local_6 = uVar18;
      callback_Thunk0e(uVar19,uVar21,uVar18,1,uVar20,uVar22);
      uVar18 = local_6;
    }
  }
  else {
    local_6 = str_GetData((String *)CONCAT22(this._2_2_,((VetVM *)this)->curS2));
    if ((*(long *)&((VetVM *)this)->field_0x9a == 0) || (*(long *)&((VetVM *)this)->field_0x9e == 0)
       ) {
      *(undefined2 *)&((VetVM *)this)->field_0x2da = 0;
    }
    else {
      uVar19 = callback_Thunk0c((int)*(undefined4 *)&((VetVM *)this)->field_0x9a,
                                (int)((ulong)*(undefined4 *)&((VetVM *)this)->field_0x9a >> 0x10),
                                local_6,(int)*(undefined4 *)&((VetVM *)this)->field_0x9e,
                                (int)((ulong)*(undefined4 *)&((VetVM *)this)->field_0x9e >> 0x10));
      *(undefined2 *)&((VetVM *)this)->field_0x2da = uVar19;
    }
    uVar18 = local_6;
    if (*(int *)&((VetVM *)this)->field_0x2da == 0) {
      iVar7 = str_Length((String *)CONCAT22(this._2_2_,((VetVM *)this)->curDesc));
      uVar18 = local_6;
      if (iVar7 != 0) {
        uVar18 = str_GetData((String *)CONCAT22(this._2_2_,((VetVM *)this)->curDesc));
        if ((*(long *)&((VetVM *)this)->field_0xa2 != 0) &&
           (*(long *)&((VetVM *)this)->field_0xa6 != 0)) {
          uVar20 = (undefined2)*(undefined4 *)&((VetVM *)this)->field_0xa6;
          uVar22 = (undefined2)((ulong)*(undefined4 *)&((VetVM *)this)->field_0xa6 >> 0x10);
          uVar19 = (undefined2)*(undefined4 *)&((VetVM *)this)->field_0xa2;
          uVar21 = (undefined2)((ulong)*(undefined4 *)&((VetVM *)this)->field_0xa2 >> 0x10);
          goto LAB_1018_7458;
        }
      }
    }
  }
  if (*(int *)&((VetVM *)this)->field_0x2da == 0) {
    local_6 = uVar18;
    iVar7 = str_Length((String *)CONCAT22(this._2_2_,((VetVM *)this)->curDesc));
    if (iVar7 == 0) goto LAB_1018_7476;
  }
  else {
LAB_1018_7476:
    if (((VetVM *)this)->nodeFlag2 == 0) goto LAB_1018_7489;
  }
  *(byte *)&((VetVM *)this)->busyFlags = (byte)((VetVM *)this)->busyFlags | 1;
LAB_1018_7489:
  return local_a._2_2_;
}



// ==== 1018:7492  vet_LoadGame ====

/* [vet] reads saved state via istream_read (inverse of vet_SaveGame; inferred) */

undefined2 __stdcall16far vet_LoadGame(VetVM *this,undefined4 *param_2)

{
  undefined4 uVar1;
  bool bVar2;
  int iVar3;
  int iVar4;
  undefined2 extraout_DX;
  undefined2 unaff_SI;
  undefined2 unaff_DI;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined2 uVar6;
  undefined2 uVar7;
  long lVar8;
  undefined4 uVar9;
  undefined1 local_136 [260];
  undefined1 local_32 [2];
  int local_30;
  undefined1 local_2e [2];
  int local_2c [13];
  int local_12;
  int local_10;
  undefined1 local_e [2];
  int local_c;
  int local_a;
  int local_8;
  int local_6;
  int local_4;
  
  uVar9 = CONCAT22(unaff_DI,unaff_SI);
  local_8 = 0;
  local_12 = 0;
  local_a = 0;
  if ((DAT_1030_25ac & 1) == 0) {
    DAT_1030_25ac = DAT_1030_25ac | 1;
    str_ctor((String *)0x1028014a);
    atexit(0x78bc,0x1018);
  }
  istream_read(param_2,2,&local_c,unaff_SS);
  if (((VetVM *)this)->nodes == (void *)0x0) {
    if (((VetVM *)this)->f_00b2 == 0) {
      return 0;
    }
    if (((VetVM *)this)->f_00b6 == 0) {
      return 0;
    }
    lVar8 = ((VetVM *)this)->f_00b6;
    uVar7 = 0x15;
    uVar6 = 0x81c2;
  }
  else {
    if (local_c != 0) {
      if (((((VetVM *)this)->nodeCount < local_c) && (((VetVM *)this)->f_00b2 != 0)) &&
         (((VetVM *)this)->f_00b6 != 0)) {
        callback_Thunk0e(((VetVM *)this)->f_00b2,0x8228,0x1018,0x17,((VetVM *)this)->f_00b6);
      }
      istream_read(param_2,2,local_e,unaff_SS);
      istream_read(param_2,2,&local_a,unaff_SS);
      if (0 < local_a) {
        local_10 = 0;
        do {
          str_ReadFromStream((String *)0x1028014a,(undefined4 *)param_2,
                             (int)((ulong)param_2 >> 0x10));
          if ((local_12 < ((VetVM *)this)->nodeCount) &&
             (iVar3 = str_Equals(*(String **)
                                  *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_10),
                                 0x1028014a), iVar3 != 0)) {
            bVar2 = true;
            local_8 = local_12;
          }
          else {
            if (((VetVM *)this)->nodes != (void *)0x0) {
              local_4 = 0;
              iVar3 = ((VetVM *)this)->nodeCount + -1;
              if (-1 < iVar3) {
                local_6 = iVar3;
                do {
                  local_8 = local_4 + iVar3 >> 1;
                  iVar4 = str_Compare(*(String **)
                                       *(undefined4 *)
                                        ((int)(void *)((VetVM *)this)->nodes + local_8 * 4),0x14a,
                                      uVar9);
                  if (iVar4 == 0) {
                    bVar2 = true;
                    goto LAB_1018_7671;
                  }
                  if (iVar4 < 1) {
                    local_4 = local_8 + 1;
                  }
                  else {
                    iVar3 = local_8 + -1;
                  }
                } while (local_4 <= iVar3);
              }
            }
            local_8 = ((VetVM *)this)->nodeCount + 1;
            bVar2 = false;
          }
LAB_1018_7671:
          if (bVar2) {
            uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_8 * 4);
            istream_read(param_2,2,CONCAT22((int)((ulong)uVar1 >> 0x10),(int)uVar1 + 6));
            uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_8 * 4);
            istream_read(param_2,2,CONCAT22((int)((ulong)uVar1 >> 0x10),(int)uVar1 + 8));
            uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_8 * 4);
            istream_read(param_2,2,CONCAT22((int)((ulong)uVar1 >> 0x10),(int)uVar1 + 10));
            uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_8 * 4);
            istream_read(param_2,2,CONCAT22((int)((ulong)uVar1 >> 0x10),(int)uVar1 + 4));
            uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_8 * 4);
            lVar8 = *(long *)((int)uVar1 + 0x20);
            uVar6 = extraout_DX;
            if (lVar8 != 0) {
              operator_delete((int)lVar8,(int)((ulong)lVar8 >> 0x10));
              uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_8 * 4);
              *(undefined4 *)((int)uVar1 + 0x20) = 0;
            }
            uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_8 * 4);
            if (0 < *(int *)((int)uVar1 + 10)) {
              uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_8 * 4);
              uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
              iVar3 = (int)uVar1;
              uVar7 = operator_new();
              *(undefined2 *)(iVar3 + 0x20) = uVar7;
              *(undefined2 *)(iVar3 + 0x22) = uVar6;
              uVar1 = *(undefined4 *)((int)(void *)((VetVM *)this)->nodes + local_8 * 4);
              uVar6 = (undefined2)((ulong)uVar1 >> 0x10);
              iVar3 = (int)uVar1;
              istream_read(param_2,*(int *)(iVar3 + 10) * 2,*(undefined4 *)(iVar3 + 0x20));
            }
          }
          else {
            str_GetData((String *)0x1028014a);
            sprintf();
            if ((((VetVM *)this)->f_00b2 != 0) && (((VetVM *)this)->f_00b6 != 0)) {
              callback_Thunk0e(((VetVM *)this)->f_00b2,local_136,unaff_SS,0x19,
                               ((VetVM *)this)->f_00b6);
            }
            istream_read(param_2,2,&local_30,unaff_SS);
            istream_read(param_2,2,local_2e,unaff_SS);
            istream_read(param_2,2,local_2c,unaff_SS);
            istream_read(param_2,2,local_32,unaff_SS);
            if ((0 < local_2c[0]) && (0 < local_2c[0])) {
              local_4 = 0;
              iVar3 = 0;
              do {
                istream_read(param_2,2,(long)local_30);
                iVar3 = iVar3 + 1;
              } while (iVar3 < local_2c[0]);
            }
          }
          local_10 = local_10 + 4;
          local_12 = local_12 + 1;
        } while (local_12 < local_a);
      }
      return 1;
    }
    if (((VetVM *)this)->f_00b2 == 0) {
      return 0;
    }
    if (((VetVM *)this)->f_00b6 == 0) {
      return 0;
    }
    lVar8 = ((VetVM *)this)->f_00b6;
    uVar7 = 0x16;
    uVar6 = 0x81f2;
  }
  callback_Thunk0e(((VetVM *)this)->f_00b2,uVar6,0x1018,uVar7,lVar8);
  return 0;
}



// ==== 1018:7a26  FUN_1018_7a26 ====

undefined2 * __stdcall16far FUN_1018_7a26(undefined2 *param_1,undefined2 param_2,byte param_3)

{
  *param_1 = 0x82a2;
  param_1[1] = 0x1018;
  vetnode_dtor((VetNode *)CONCAT22(param_2,(VetNode *)(param_1 + 0x2c)));
  vetnode_dtor((VetNode *)CONCAT22(param_2,(VetNode *)(param_1 + 0x26)));
  vetnode_dtor((VetNode *)CONCAT22(param_2,(VetNode *)(param_1 + 0x20)));
  vetnode_dtor((VetNode *)CONCAT22(param_2,(VetNode *)(param_1 + 0x1a)));
  vetnode_dtor((VetNode *)CONCAT22(param_2,(VetNode *)(param_1 + 0x14)));
  vetnode_dtor((VetNode *)CONCAT22(param_2,(VetNode *)(param_1 + 0xe)));
  vetnode_dtor((VetNode *)CONCAT22(param_2,(VetNode *)(param_1 + 8)));
  vetnode_dtor((VetNode *)CONCAT22(param_2,(VetNode *)(param_1 + 2)));
  *param_1 = 0x2d12;
  param_1[1] = 0x1010;
  if ((param_3 & 1) != 0) {
    operator_delete(param_1,param_2);
  }
  return (undefined2 *)CONCAT22(param_2,param_1);
}



// ==== 1018:7ade  FUN_1018_7ade ====

undefined2 * __stdcall16far FUN_1018_7ade(undefined2 *param_1,undefined2 param_2,byte param_3)

{
  *param_1 = 0x829e;
  param_1[1] = 0x1018;
  vetnode_dtor((VetNode *)CONCAT22(param_2,(VetNode *)(param_1 + 2)));
  *param_1 = 0x2d12;
  param_1[1] = 0x1010;
  if ((param_3 & 1) != 0) {
    operator_delete(param_1,param_2);
  }
  return (undefined2 *)CONCAT22(param_2,param_1);
}



// ==== 1018:7b2c  VetVM_DeletingDtor ====

/* [class] vtable 1018:82a6; calls vet_Reset */

VetVM * __stdcall16far VetVM_DeletingDtor(VetVM *this,uint param_2,byte param_3)

{
  undefined2 unaff_SI;
  
  vet_Reset(this,unaff_SI);
  if ((param_2 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}



// ==== 1018:82aa  anim_LoadCelPack ====

/* [anim] validates CELS header and cel offsets; builds per-slot table pointers */

undefined2 __stdcall16far anim_LoadCelPack(Stage *stage,int slot)

{
  undefined4 uVar1;
  long *plVar2;
  long lVar3;
  ulong uVar4;
  long *plVar5;
  int iVar6;
  long *plVar7;
  uint uVar8;
  uint uVar9;
  long *plVar10;
  ulong *puVar11;
  undefined2 in_DX;
  short *psVar12;
  undefined2 unaff_SS;
  uint local_fe;
  int iStack_fc;
  uint local_fa;
  int iStack_f8;
  short local_ca;
  short *local_ae;
  undefined2 uStack_ac;
  undefined1 local_aa [128];
  long local_2a;
  long local_26;
  undefined4 local_22;
  long local_1e;
  undefined4 local_1a;
  undefined4 local_16;
  undefined4 local_12;
  undefined4 local_e;
  undefined4 local_a;
  undefined4 local_6;
  
  if ((slot < 1) || (0x67 < slot)) {
    return 0;
  }
  local_e = (long *)0x0;
  _local_ae = (int *)CONCAT22(stage._2_2_,((Stage *)stage)->packHandle + slot /*wrap 0x9b08: &packHandle[slot]*/);
  if ((((Stage *)stage)->packHandle[slot] /*wrap 0x9b08*/ != 0) && (GLOBALUNLOCK(), slot < 0x20)) {
    uVar1 = *(undefined4 *)((int)(void *)((Stage *)stage)->palette + 0xc);
    asset_Release((int)uVar1,(int)((ulong)uVar1 >> 0x10),0xffff,*_local_ae,2);
  }
  if (((Stage *)stage)->pendingPackHandle[slot] != 0) {
    plVar5 = (long *)GLOBALLOCK();
    local_e = (long *)CONCAT22(in_DX,plVar5);
  }
  ((Stage *)stage)->packHandle[slot] /*wrap 0x9b08*/ = ((Stage *)stage)->pendingPackHandle[slot];
  ((Stage *)stage)->pendingPackHandle[slot] = 0;
  *(long **)(((Stage *)stage)->celPack + slot /*wrap 0x9bd8: &celPack[slot]*/) = local_e;
  ((Stage *)stage)->curCelPtr[slot] = (void *)0x0;
  ((Stage *)stage)->celDib[slot] = (void *)0x0;
  ((Stage *)stage)->celBits[slot] = (void *)0x0;
  ((Stage *)stage)->slotW5458[slot] = 0;
  ((Stage *)stage)->celOffsetY[slot] = ((Stage *)stage)->slotW5458[slot];
  ((Stage *)stage)->celOffsetX[slot] = ((Stage *)stage)->celOffsetY[slot];
  ((Stage *)stage)->cel[slot] /*wrap 0x96f8*/ = 0;
  ((Stage *)stage)->frame[slot] /*wrap 0x9628*/ = ((Stage *)stage)->cel[slot] /*wrap 0x96f8*/;
  ((Stage *)stage)->dir[slot] /*wrap 0x9558*/ = ((Stage *)stage)->frame[slot] /*wrap 0x9628*/;
  psVar12 = ((Stage *)stage)->dir + slot /*wrap 0x9558: &dir[slot]*/;
  ((Stage *)stage)->seq[slot] /*wrap 0x9488*/ = *psVar12;
  ((Stage *)stage)->lastSeq[slot] /*wrap 0x9a38*/ = 0;
  ((Stage *)stage)->slotFlags[slot] = ((Stage *)stage)->slotFlags[slot] & 0xfff2;
  ((Stage *)stage)->slotFlags[slot] = ((Stage *)stage)->slotFlags[slot] | 2;
  if (local_e == (long *)0x0) {
    return 1;
  }
  iVar6 = _fstrncmp((long *)local_e,(int)((ulong)local_e >> 0x10),0xaf5c,0x1018,4);
  if (iVar6 == 0) {
    plVar10 = (long *)local_e;
    plVar5 = (long *)local_e + 1;
    local_e._2_2_ = local_e._2_2_ + (-(uint)((long *)0xfffb < (long *)local_e) & 0x6c);
    local_e = (long *)CONCAT22(local_e._2_2_,plVar5);
    local_1e = *local_e;
    iVar6 = local_e._2_2_ + (-(uint)((long *)0xffeb < plVar5) & 0x6c);
    plVar2 = (long *)plVar10[6];
    plVar7 = (long *)plVar2;
    ((Stage *)stage)->nCels[slot] /*wrap 0x92e8*/ = (short)plVar7;
    iVar6 = iVar6 + (-(uint)((long *)0xfffb < plVar10 + 6) & 0x6c);
    lVar3 = plVar10[7];
    ((Stage *)stage)->nSeq[slot] /*wrap 0x9148*/ = (short)lVar3;
    iVar6 = iVar6 + (-(uint)((long *)0xfffb < plVar10 + 7) & 0x6c);
    local_2a = plVar10[8];
    ((Stage *)stage)->nDir[slot] /*wrap 0x9218*/ = (short)local_2a;
    iVar6 = iVar6 + (-(uint)((long *)0xfffb < plVar10 + 8) & 0x6c);
    local_26 = plVar10[9];
    iVar6 = iVar6 + (-(uint)((long *)0xfffb < plVar10 + 9) & 0x6c);
    local_1a = (long *)CONCAT22(iVar6,plVar10 + 10);
    local_ca = (short)local_26;
    ((Stage *)stage)->nFrames[slot] /*wrap 0x93b8*/ = local_ca;
    local_12 = local_26 * lVar3;
    local_16 = local_12 * local_2a;
    if ((local_12 & 1) != 0) {
      local_12 = local_12 + 1;
    }
    if ((local_16 & 1) != 0) {
      local_16 = local_16 + 1;
    }
    local_a = plVar2;
    if (((ulong)plVar2 & 1) != 0) {
      local_a = (long *)((long)plVar2 + 1);
    }
    *(long **)(((Stage *)stage)->tblNextFrame + slot /*wrap 0x9d78: &tblNextFrame[slot]*/) = local_1a;
    uVar4 = local_12 * 2 + ZEXT24(plVar10 + 10);
    iVar6 = (int)(uVar4 >> 0x10) * 0x100 + iVar6;
    ((Stage *)stage)->tblDelay[slot] /*wrap 0x9f18*/ = (short)uVar4;
    ((Stage *)stage)->tblDelay[slot] /*wrap 0x9f1a: +2 bytes into element, i.e. HIWORD16*/ = iVar6;
    lVar3 = local_12 * 2 + (uVar4 & 0xffff);
    uVar8 = (uint)lVar3;
    iVar6 = (int)((ulong)lVar3 >> 0x10) * 0x100 + iVar6;
    ((Stage *)stage)->tblFrame[slot] /*wrap 0xa0b8*/ = uVar8;
    ((Stage *)stage)->tblFrame[slot] /*wrap 0xa0ba: +2 bytes into element, i.e. HIWORD16*/ = iVar6;
    uVar9 = (uint)local_16 * 2 + uVar8;
    iVar6 = (local_16._2_2_ * 2 + (uint)CARRY2((uint)local_16,(uint)local_16) +
            (uint)CARRY2((uint)local_16 * 2,uVar8)) * 0x100 + iVar6;
    ((Stage *)stage)->tblDx[slot] /*wrap 0xa258*/ = uVar9;
    ((Stage *)stage)->tblDx[slot] /*wrap 0xa25a: +2 bytes into element, i.e. HIWORD16*/ = iVar6;
    lVar3 = (long)local_a * 2;
    uVar4 = lVar3 + (ulong)uVar9;
    iVar6 = (int)(uVar4 >> 0x10) * 0x100 + iVar6;
    ((Stage *)stage)->tblDy[slot] /*wrap 0xa3f8*/ = (short)uVar4;
    ((Stage *)stage)->tblDy[slot] /*wrap 0xa3fa: +2 bytes into element, i.e. HIWORD16*/ = iVar6;
    uVar4 = lVar3 + (uVar4 & 0xffff);
    iVar6 = (int)(uVar4 >> 0x10) * 0x100 + iVar6;
    ((Stage *)stage)->tblHotX[slot] /*wrap 0xa598*/ = (short)uVar4;
    ((Stage *)stage)->tblHotX[slot] /*wrap 0xa59a: +2 bytes into element, i.e. HIWORD16*/ = iVar6;
    uVar4 = lVar3 + (uVar4 & 0xffff);
    iVar6 = (int)(uVar4 >> 0x10) * 0x100 + iVar6;
    ((Stage *)stage)->tblHotY[slot] /*wrap 0xa738*/ = (short)uVar4;
    ((Stage *)stage)->tblHotY[slot] /*wrap 0xa73a: +2 bytes into element, i.e. HIWORD16*/ = iVar6;
    uVar4 = lVar3 + (uVar4 & 0xffff);
    iVar6 = (int)(uVar4 >> 0x10) * 0x100 + iVar6;
    ((Stage *)stage)->tblCelFlags[slot] /*wrap 0xa8d8*/ = (short)uVar4;
    ((Stage *)stage)->tblCelFlags[slot] /*wrap 0xa8da: +2 bytes into element, i.e. HIWORD16*/ = iVar6;
    lVar3 = lVar3 + (uVar4 & 0xffff);
    uVar8 = (uint)lVar3;
    iVar6 = (int)((ulong)lVar3 >> 0x10) * 0x100 + iVar6;
    ((Stage *)stage)->tblCelOffset[slot] /*wrap 0xaa78*/ = uVar8;
    ((Stage *)stage)->tblCelOffset[slot] /*wrap 0xaa7a: +2 bytes into element, i.e. HIWORD16*/ = iVar6;
    local_22._2_2_ = (int)((ulong)plVar2 >> 0x10);
    plVar10 = (long *)((int)plVar7 * 4 + uVar8);
    uVar9 = (int)plVar10 - (int)plVar5;
    iVar6 = ((((local_22._2_2_ * 2 + (uint)CARRY2((uint)plVar7,(uint)plVar7)) * 2 +
               (uint)CARRY2((int)plVar7 * 2,(int)plVar7 * 2) + (uint)CARRY2((int)plVar7 * 4,uVar8))
              * 0x100 + iVar6) - local_e._2_2_) - (uint)(plVar10 < plVar5);
    local_6 = CONCAT22(iVar6,uVar9);
    local_22 = plVar2;
    if ((-1 < iVar6) && ((long)local_6 < local_1e)) {
      local_6 = (ulong)uVar9;
      local_12 = 0;
      local_a = (long *)((ulong)local_a & 0xffff);
      if (0 < (int)plVar7) {
        local_e = (long *)CONCAT22(local_e._2_2_,plVar7);
        do {
          local_fa = (uint)*(undefined4 *)(((Stage *)stage)->tblCelOffset + slot /*wrap 0xaa78: &tblCelOffset[slot]*/);
          puVar11 = (ulong *)(local_a._2_2_ * 4 + local_fa);
          iStack_f8 = (int)((ulong)*(undefined4 *)(((Stage *)stage)->tblCelOffset + slot /*wrap 0xaa78: &tblCelOffset[slot]*/)
                           >> 0x10);
          iStack_f8 = ((((int)local_a._2_2_ >> 0xf) * 2 + (uint)CARRY2(local_a._2_2_,local_a._2_2_))
                       * 2 + (uint)CARRY2(local_a._2_2_ * 2,local_a._2_2_ * 2) +
                      (uint)CARRY2(local_a._2_2_ * 4,local_fa)) * 0x100 + iStack_f8;
          local_6 = *puVar11;
          if ((*(int *)((int)puVar11 + 2) < 0) || (local_1e <= (long)local_6)) {
            if (*(int *)&DAT_1030_0274 == 0) {
              return 0xffff;
            }
            goto LAB_1018_8450;
          }
          if (local_6 != 0) {
            local_6._2_2_ = (int)(local_6 >> 0x10);
            local_fe = (uint)*(undefined4 *)(((Stage *)stage)->celPack + slot /*wrap 0x9bd8: &celPack[slot]*/);
            plVar5 = (long *)((uint)local_6 + local_fe);
            iStack_fc = (int)((ulong)*(undefined4 *)
                                      (((Stage *)stage)->celPack + slot /*wrap 0x9bd8: &celPack[slot]*/) >> 0x10);
            plVar10 = (long *)((local_6._2_2_ + (uint)CARRY2((uint)local_6,local_fe)) * 0x100 +
                              iStack_fc);
            local_e = (long *)CONCAT22(plVar5,(long *)local_e);
            local_a = (long *)CONCAT22(local_a._2_2_,plVar10);
            if (*plVar5 == 0x28) {
              local_6 = plVar5[2];
              if ((plVar5[1] < 1) ||
                 ((*(int *)((int)plVar5 + 10) < 1 &&
                  ((*(int *)((int)plVar5 + 10) < 0 || ((int)local_6 == 0)))))) {
                local_12 = CONCAT22(local_12._2_2_,(int)local_12 + 1);
              }
            }
            else {
              local_12 = CONCAT22(local_12._2_2_ + 1,(int)local_12);
            }
          }
          iVar6 = local_a._2_2_ + 1;
          local_a = (long *)CONCAT22(iVar6,(long *)local_a);
        } while (iVar6 < (int)(long *)local_e);
      }
      iVar6 = local_12._2_2_;
      if ((*(int *)&DAT_1030_0274 != 0) && ((local_12._2_2_ != 0 || ((int)local_12 != 0)))) {
        sprintf(local_aa);
        MESSAGEBOX(0x1000,0x30,0xaf86,0x1018,local_aa,unaff_SS);
      }
      if (iVar6 != 0) {
        return 0xffff;
      }
      ((Stage *)stage)->frame[slot] /*wrap 0x9628*/ = 0;
      *(long *)(((Stage *)stage)->nextFrameTime + slot /*wrap 0x9898: &nextFrameTime[slot]*/) = ((Stage *)stage)->now;
      if ((((Stage *)stage)->seq[slot] /*wrap 0x9488*/ < 0) ||
         (((Stage *)stage)->nSeq[slot] /*wrap 0x9148*/ < ((Stage *)stage)->seq[slot] /*wrap 0x9488*/)
         ) {
        ((Stage *)stage)->seq[slot] /*wrap 0x9488*/ = 0;
      }
      if ((*psVar12 < 0) || (((Stage *)stage)->nDir[slot] /*wrap 0x9218*/ < *psVar12)) {
        ((Stage *)stage)->dir[slot] /*wrap 0x9558*/ = 0;
      }
      ((Stage *)stage)->slotFlags[slot] = ((Stage *)stage)->slotFlags[slot] | 4;
      return 1;
    }
    iVar6 = *(int *)&DAT_1030_0274;
  }
  else {
    iVar6 = *(int *)&DAT_1030_0274;
  }
  if (iVar6 != 0) {
LAB_1018_8450:
    sprintf(local_aa);
    MESSAGEBOX(0x1000,0x30,0xaf86,0x1018,local_aa,unaff_SS);
  }
  return 0xffff;
}



// ==== 1018:896e  anim_LoadPendingPack ====

/* [anim] (inferred) */

undefined2 __stdcall16far anim_LoadPendingPack(Stage *stage,int slot)

{
  ushort uVar1;
  uint uVar2;
  Stage *pSVar3;
  undefined2 uVar4;
  
  if ((slot < 1) || (0x67 < slot)) {
    return 0;
  }
  uVar4 = (undefined2)((ulong)stage >> 0x10);
  pSVar3 = (Stage *)stage;
  if ((pSVar3->slotFlags[slot] & 4) == 0) {
    return 0xffff;
  }
  pSVar3->seq[slot] /*wrap 0x9488*/ = pSVar3->w_2bb8[slot];
  pSVar3->dir[slot] /*wrap 0x9558*/ = pSVar3->w_2c88[slot] + -1;
  if ((pSVar3->seq[slot] /*wrap 0x9488*/ < 0) ||
     (pSVar3->nSeq[slot] /*wrap 0x9148*/ <= pSVar3->seq[slot] /*wrap 0x9488*/)) {
    pSVar3->seq[slot] /*wrap 0x9488*/ = 0;
  }
  if ((pSVar3->dir[slot] /*wrap 0x9558*/ < 0) ||
     (pSVar3->nDir[slot] /*wrap 0x9218*/ <= pSVar3->dir[slot] /*wrap 0x9558*/)) {
    pSVar3->dir[slot] /*wrap 0x9558*/ = 0;
  }
  uVar1 = pSVar3->slotFlags[slot];
  if (pSVar3->seq[slot] /*wrap 0x9488*/ < 1) {
    uVar2 = pSVar3->slotFlags[slot] & 0xfff7;
  }
  else {
    uVar2 = pSVar3->slotFlags[slot] | 8;
  }
  pSVar3->slotFlags[slot] = uVar2;
  if (pSVar3->slotFlags[slot] != uVar1) {
    pSVar3->slotFlags[slot] = pSVar3->slotFlags[slot] | 2;
  }
  return 1;
}



// ==== 1018:8a96  stage_UploadBackground ====

/* [stage] called when bgDirty */

undefined2 __stdcall16far stage_UploadBackground(Stage *stage,undefined2 param_2)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  char *unaff_CS;
  char *pcVar6;
  undefined4 local_a;
  void *local_6;
  
  local_6 = (void *)0x0;
  if (*(int *)&((Stage *)stage)->field_0x48f8 != 0) {
    GLOBALUNLOCK();
    uVar4 = *(undefined4 *)((int)(void *)((Stage *)stage)->palette + 0xc);
    unaff_CS = (char *)0x1010;
    asset_Release((int)uVar4,(int)((ulong)uVar4 >> 0x10),0xffff,
                  *(undefined2 *)&((Stage *)stage)->field_0x48f8,1);
  }
  pcVar6 = unaff_CS;
  if (((Stage *)stage)->bgHandle != 0) {
    pcVar6 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    local_6 = (void *)GLOBALLOCK(unaff_CS,((Stage *)stage)->bgHandle);
  }
  *(short *)&((Stage *)stage)->field_0x48f8 = ((Stage *)stage)->bgHandle;
  ((Stage *)stage)->bgHandle = 0;
  ((Stage *)stage)->celDib[0] = local_6;
  ((Stage *)stage)->celBits[0] = (void *)0x0;
  DAT_1030_0a38 = 0;
  ((Stage *)stage)->celWidth[0] = 0x280;
  ((Stage *)stage)->celHeight[0] = 0x1e0;
  if (((Stage *)stage)->celDib[0] != (void *)0x0) {
    uVar1 = *(uint *)((Stage *)stage)->celDib;
    iVar5 = *(int *)((int)((Stage *)stage)->celDib + 2);
    local_a = (void *)CONCAT22((*(int *)(uVar1 + 0xc) + (uint)CARRY2(*(uint *)(uVar1 + 10),uVar1)) *
                               0x100 + iVar5,(void *)(*(uint *)(uVar1 + 10) + uVar1));
    iVar5 = iVar5 + (-(uint)(0xfff1 < uVar1) & 0x6c);
    iVar2 = *(int *)(uVar1 + 0x12);
    iVar3 = *(int *)(uVar1 + 0x16);
    if (((-1 < *(int *)(uVar1 + 0x14)) &&
        (((0 < *(int *)(uVar1 + 0x14) || (iVar2 != 0)) && (-1 < *(int *)(uVar1 + 0x18))))) &&
       ((0 < *(int *)(uVar1 + 0x18) || (iVar3 != 0)))) {
      ((Stage *)stage)->celBits[0] = local_a;
      ((Stage *)stage)->celWidth[0] = iVar2;
      ((Stage *)stage)->celHeight[0] = iVar3;
      ((Stage *)stage)->f_04f8 = 1;
      *(byte *)((Stage *)stage)->slotFlags = (byte)((Stage *)stage)->slotFlags[0] | 0xa0;
      if (((Stage *)stage)->needsFullRedraw == 0) {
        *(byte *)((Stage *)stage)->slotFlags = (byte)((Stage *)stage)->slotFlags[0] | 2;
      }
      goto LAB_1018_8bf4;
    }
    ((Stage *)stage)->celDib[0] = (void *)0x0;
  }
  ((Stage *)stage)->needsFullRedraw = 1;
LAB_1018_8bf4:
  SETRECT(pcVar6,((Stage *)stage)->celHeight[0],((Stage *)stage)->celWidth[0],0,0,
          &((Stage *)stage)->field_0x75a8);
  SETRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,((Stage *)stage)->celHeight[0],
          ((Stage *)stage)->celWidth[0],0,0,&((Stage *)stage)->field_0x78e8);
  return 1;
}



// ==== 1018:8c3a  stage_LoadBackground ====

/* [stage]  */

undefined2 __stdcall16far stage_LoadBackground(Stage *stage,int slot,int param_3)

{
  undefined2 uVar1;
  undefined4 uVar2;
  bool bVar3;
  long *plVar4;
  uint uVar5;
  int iVar6;
  long lVar7;
  long lVar8;
  undefined2 in_DX;
  int iVar9;
  char *unaff_CS;
  char *pcVar10;
  bool bVar11;
  long local_20;
  undefined4 local_14;
  long local_e;
  long *local_a;
  int iStack_8;
  undefined4 local_6;
  
  if ((slot < 1) || (0x67 < slot)) {
    return 0;
  }
  local_6 = (long *)0x0;
  if (((Stage *)stage)->w_4828[slot + 0x68] != 0) {
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    GLOBALUNLOCK();
    if (slot < 0x20) {
      uVar2 = *(undefined4 *)((int)(void *)((Stage *)stage)->palette + 0xc);
      unaff_CS = (char *)0x1010;
      asset_Release((int)uVar2,(int)((ulong)uVar2 >> 0x10),0xffff,
                    ((Stage *)stage)->w_4828[slot + 0x68],1);
    }
  }
  pcVar10 = unaff_CS;
  if (((Stage *)stage)->w_2e28[slot] != 0) {
    pcVar10 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    plVar4 = (long *)GLOBALLOCK(unaff_CS,((Stage *)stage)->w_2e28[slot]);
    local_6 = (long *)CONCAT22(in_DX,plVar4);
  }
  ((Stage *)stage)->w_4828[slot + 0x68] = ((Stage *)stage)->w_2e28[slot];
  ((Stage *)stage)->w_2e28[slot] = 0;
  iVar9 = slot * 4;
  iVar6 = local_6._2_2_;
  ((Stage *)stage)->celDib[slot] = local_6;
  ((Stage *)stage)->celBits[slot] = (void *)0x0;
  ((Stage *)stage)->curCelPtr[slot] = (void *)0x0;
  plVar4 = (long *)local_6;
  ((Stage *)stage)->slotFlags[slot] = ((Stage *)stage)->slotFlags[slot] | 0x20;
  if (local_6._2_2_ == 0 && plVar4 == (long *)0x0) {
    if (slot == 0) {
      ((Stage *)stage)->slotFlags[0] = ((Stage *)stage)->slotFlags[0] | 1;
      ((Stage *)stage)->posY[0] = 0;
      ((Stage *)stage)->posX[0] = 0;
      ((Stage *)stage)->celWidth[0] = 0x280;
      ((Stage *)stage)->celHeight[0] = 0x1e0;
      ((Stage *)stage)->needsFullRedraw = 1;
      local_6._2_2_ = 1;
    }
    else {
      ((Stage *)stage)->slotFlags[slot] = ((Stage *)stage)->slotFlags[slot] & 0xfffe;
      SETRECTEMPTY(pcVar10,((Stage *)stage)->drawOrder + slot * 4 + 0x68,stage._2_2_);
      local_6._2_2_ = 0xffff;
    }
  }
  else {
    ((Stage *)stage)->curCelPtr[slot] = (void *)0x0;
    if ((int)*local_6 == 0x4d42) {
      iStack_8 = local_6._2_2_ + (-(uint)((long *)0xfff1 < plVar4) & 0x6c);
      local_14 = *(long *)((int)plVar4 + 10);
      bVar11 = true;
      local_a = (long *)((int)plVar4 + 0xe);
    }
    else {
      iStack_8 = local_6._2_2_;
      bVar11 = *local_6 == 0x28;
      local_a = plVar4;
      if (bVar11) {
        lVar7 = plVar4[8];
        if ((lVar7 == 0) ||
           ((local_6._2_2_ = (int)((ulong)lVar7 >> 0x10), -1 < lVar7 &&
            ((0 < local_6._2_2_ || (0x100 < (uint)lVar7)))))) {
          local_6 = (long *)0x100;
          lVar7 = (long)local_6;
        }
        local_6 = (long *)lVar7;
        local_14 = ((long)local_6 + 10) * 4;
      }
    }
    bVar3 = false;
    if (bVar11) {
      lVar7 = local_a[2];
      ((Stage *)stage)->celWidth[slot] = (int)local_a[1];
      local_6._0_2_ = (short)lVar7;
      ((Stage *)stage)->celHeight[slot] = (short)local_6;
      ((Stage *)stage)->celOffsetY[slot] = 0;
      ((Stage *)stage)->celOffsetX[slot] = ((Stage *)stage)->celOffsetY[slot];
      if ((((Stage *)stage)->celWidth[slot] < 1) || (((Stage *)stage)->celHeight[slot] < 1)) {
        bVar3 = false;
      }
      else {
        bVar3 = true;
      }
    }
    if (bVar3) {
      *(uint *)(((Stage *)stage)->celBits + slot) = (uint)local_14 + (int)plVar4;
      *(int *)((int)((Stage *)stage)->celBits + iVar9 + 2) =
           (local_14._2_2_ + (uint)CARRY2((uint)local_14,(uint)plVar4)) * 0x100 + iVar6;
      ((Stage *)stage)->slotFlags[slot] = ((Stage *)stage)->slotFlags[slot] | 9;
      if (((Stage *)stage)->celCompression[slot] == 0) {
        uVar5 = ((Stage *)stage)->slotFlags[slot] & 0xffbf;
      }
      else {
        uVar5 = ((Stage *)stage)->slotFlags[slot] | 0x40;
      }
      ((Stage *)stage)->slotFlags[slot] = uVar5;
      if (((Stage *)stage)->bgAnimSlot == slot) {
        stage_DecodeBackground(stage,slot);
        ((Stage *)stage)->f_04f4 = 1;
        local_e = (long)((Stage *)stage)->celWidth[slot];
        local_20 = (long)((Stage *)stage)->celWidth[slot];
        lVar7 = 0x78000 / (long)((Stage *)stage)->celHeight[slot];
        lVar8 = (long)(0xa0000 / (sqword)local_20);
        local_6._2_2_ = (int)((qword)(0xa0000 / (sqword)local_20) >> 0x10);
        iStack_8 = local_6._2_2_;
        local_6 = (long *)lVar8;
        if (lVar7 < lVar8) {
          iStack_8 = (int)((ulong)lVar7 >> 0x10);
          local_6 = (long *)lVar7;
        }
        if ((-1 < iStack_8) && ((0 < iStack_8 || (0x800 < (uint)local_6)))) {
          local_6 = (long *)0x800;
        }
        iVar6 = (int)((long)local_6 * local_e);
        ((Stage *)stage)->d_5528[slot] =
             CONCAT22((10 - (int)((ulong)((long)local_6 * local_e) >> 0x10)) - (uint)(iVar6 != 0),
                      -iVar6) / 2;
        uVar1 = *(undefined2 *)((int)((Stage *)stage)->d_5528 + iVar9 + 2);
        *(int *)(((Stage *)stage)->posX + slot) = (int)((Stage *)stage)->d_5528[slot];
        *(undefined2 *)((int)((Stage *)stage)->posX + iVar9 + 2) = uVar1;
        ((Stage *)stage)->d_56c8[slot] = 0;
        uVar1 = *(undefined2 *)((int)((Stage *)stage)->d_56c8 + iVar9 + 2);
        *(int *)(((Stage *)stage)->posY + slot) = (int)((Stage *)stage)->d_56c8[slot];
        *(undefined2 *)((int)((Stage *)stage)->posY + iVar9 + 2) = uVar1;
        *(double *)(((Stage *)stage)->w_5ba8 + slot * 4) = (double)((Stage *)stage)->d_5528[slot];
        *(double *)(((Stage *)stage)->w_5ee8 + slot * 4) = (double)((Stage *)stage)->d_56c8[slot];
        ((Stage *)stage)->d_56c8[slot + 0x68] = (long)local_6;
        uVar1 = *(undefined2 *)((int)((Stage *)stage)->d_56c8 + iVar9 + 0x1a2);
        *(int *)(((Stage *)stage)->scale + slot) = (int)((Stage *)stage)->d_56c8[slot + 0x68];
        *(undefined2 *)((int)((Stage *)stage)->scale + iVar9 + 2) = uVar1;
        *(double *)(((Stage *)stage)->w_5ee8 + slot * 4 + 0x1a0) =
             (double)((Stage *)stage)->d_56c8[slot + 0x68] / DAT_1030_1106;
        ((Stage *)stage)->slotW5458[slot] = 31999;
        ((Stage *)stage)->slotFlags[slot] = ((Stage *)stage)->slotFlags[slot] & 0xcfff;
      }
    }
    if (!bVar3) {
      ((Stage *)stage)->celDib[slot] = (void *)0x0;
      ((Stage *)stage)->celBits[slot] = (void *)0x0;
      ((Stage *)stage)->slotFlags[slot] = ((Stage *)stage)->slotFlags[slot] & 0xfff6;
    }
    local_6._2_2_ = 1;
  }
  ((Stage *)stage)->slotFlags[slot] = ((Stage *)stage)->slotFlags[slot] | 2;
  return local_6._2_2_;
}



// ==== 1018:9172  anim_SetCel ====

/* [anim] detects MMP1 */

undefined2 __stdcall16far anim_SetCel(Stage *stage,void *param_2,long param_3,int slot)

{
  int *piVar1;
  int *piVar2;
  char cVar3;
  short sVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  int *piVar9;
  undefined2 uVar10;
  int *piVar11;
  bool bVar12;
  bool bVar13;
  
  if ((slot < 1) || (0x67 < slot)) {
    return 0;
  }
  iVar8 = slot * 4;
  *(void **)(((Stage *)stage)->curCelPtr + slot) = (void *)param_2;
  *(int *)((int)((Stage *)stage)->curCelPtr + iVar8 + 2) = param_2._2_2_;
  ((Stage *)stage)->celDib[slot] = (void *)param_3;
  ((Stage *)stage)->celBits[slot] = (void *)0x0;
  ((Stage *)stage)->slotFlags[slot] = ((Stage *)stage)->slotFlags[slot] | 0x20;
  if (param_2 == (void *)0x0) {
    if (param_3 == 0) {
      if (slot == 0) {
        ((Stage *)stage)->slotFlags[0] = ((Stage *)stage)->slotFlags[0] | 1;
        ((Stage *)stage)->posY[0] = 0;
        ((Stage *)stage)->posX[0] = 0;
        ((Stage *)stage)->celWidth[0] = 0x280;
        ((Stage *)stage)->celHeight[0] = 0x1e0;
        uVar10 = 1;
        ((Stage *)stage)->needsFullRedraw = 1;
      }
      else {
        ((Stage *)stage)->slotFlags[slot] = ((Stage *)stage)->slotFlags[slot] & 0xfffe;
        SETRECTEMPTY();
        uVar10 = 0xffff;
      }
      goto LAB_1018_947c;
    }
    ((Stage *)stage)->curCelPtr[slot] = (void *)0x0;
    uVar6 = (uint)param_3;
    iVar7 = param_3._2_2_ + (-(uint)(0xfff1 < uVar6) & 0x6c);
    sVar4 = *(short *)(uVar6 + 0x16);
    ((Stage *)stage)->celWidth[slot] = *(short *)(uVar6 + 0x12);
    ((Stage *)stage)->celHeight[slot] = sVar4;
    ((Stage *)stage)->celOffsetY[slot] = 0;
    ((Stage *)stage)->celOffsetX[slot] = ((Stage *)stage)->celOffsetY[slot];
    if ((((Stage *)stage)->celWidth[slot] < 1) || (((Stage *)stage)->celHeight[slot] < 1)) {
      ((Stage *)stage)->celDib[slot] = (void *)0x0;
      ((Stage *)stage)->celBits[slot] = (void *)0x0;
      uVar6 = ((Stage *)stage)->slotFlags[slot] & 0xfff6;
    }
    else {
      uVar5 = *(uint *)(uVar6 + 10);
      iVar7 = *(int *)(uVar6 + 0xc);
      *(uint *)(((Stage *)stage)->celBits + slot) = uVar5 + uVar6;
      *(int *)((int)((Stage *)stage)->celBits + iVar8 + 2) =
           (iVar7 + (uint)CARRY2(uVar5,uVar6)) * 0x100 + param_3._2_2_;
      uVar6 = ((Stage *)stage)->slotFlags[slot] | 9;
    }
LAB_1018_930b:
    ((Stage *)stage)->slotFlags[slot] = uVar6;
  }
  else {
    sVar4 = *(short *)((int)(void *)param_2 + 8);
    ((Stage *)stage)->celWidth[slot] = *(short *)((int)(void *)param_2 + 4);
    ((Stage *)stage)->celHeight[slot] = sVar4;
    ((Stage *)stage)->slotFlags[slot] = ((Stage *)stage)->slotFlags[slot] | 1;
    ((Stage *)stage)->slotFlags[slot] = ((Stage *)stage)->slotFlags[slot] & 0xff9f;
    if ((*(byte *)(((Stage *)stage)->celFlags + slot /*wrap 0x97c8: &celFlags[slot]*/) & 4) == 0) {
      ((Stage *)stage)->celDib[slot] = param_2;
      *(int *)(((Stage *)stage)->celBits + slot) = (int)(void *)param_2 + 0x28;
      *(int *)((int)((Stage *)stage)->celBits + iVar8 + 2) =
           param_2._2_2_ + (-(uint)((void *)0xffd7 < (void *)param_2) & 0x6c);
      ((Stage *)stage)->celCompression[slot] = *(long *)((int)(void *)param_2 + 0x10);
      if (((Stage *)stage)->celCompression[slot] != 0) goto LAB_1018_92fe;
    }
    else {
      ((Stage *)stage)->celDib[slot] = (void *)0x0;
      ((Stage *)stage)->celCompression[slot] = 0;
      piVar11 = (int *)0xb064;
      iVar7 = 1;
      bVar12 = true;
      piVar9 = (int *)((int)(void *)param_2 + 0x10);
      do {
        if (iVar7 == 0) break;
        iVar7 = iVar7 + -1;
        piVar2 = piVar11;
        piVar11 = piVar11 + 1;
        piVar1 = piVar9;
        piVar9 = piVar9 + 1;
        bVar12 = *piVar1 == *piVar2;
      } while (bVar12);
      bVar13 = false;
      if (bVar12) {
        iVar7 = iVar7 + 1;
        bVar13 = iVar7 == 0;
        do {
          if (iVar7 == 0) break;
          iVar7 = iVar7 + -1;
          piVar2 = piVar11;
          piVar11 = (int *)((int)piVar11 + 1);
          piVar1 = piVar9;
          piVar9 = (int *)((int)piVar9 + 1);
          bVar13 = (char)*piVar1 == (char)*piVar2;
        } while (bVar13);
      }
      if (bVar13) {
        cVar3 = *(char *)((int)(void *)param_2 + 0x13);
        *(int *)(((Stage *)stage)->celCompression + slot) = (int)cVar3;
        *(int *)((int)((Stage *)stage)->celCompression + iVar8 + 2) = (int)cVar3 >> 0xf;
LAB_1018_92fe:
        uVar6 = ((Stage *)stage)->slotFlags[slot] | 0x40;
        goto LAB_1018_930b;
      }
    }
  }
  uVar10 = 1;
LAB_1018_947c:
  ((Stage *)stage)->slotFlags[slot] = ((Stage *)stage)->slotFlags[slot] | 2;
  return uVar10;
}



// ==== 1018:94a0  anim_UpdateBounds ====

/* [anim] (inferred) */

undefined2 __stdcall16far anim_UpdateBounds(Stage *stage,int param_2)

{
  short sVar1;
  Stage *pSVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)stage >> 0x10);
  pSVar2 = (Stage *)stage;
  *(long *)(pSVar2->d_85e8 + param_2 /*wrap 0x85e8: &d_85e8[param_2]*/) = pSVar2->d_5528[param_2];
  *(long *)(pSVar2->d_8788 + param_2 /*wrap 0x8788: &d_8788[param_2]*/) = pSVar2->d_56c8[param_2];
  pSVar2->w_8928[param_2] /*wrap 0x8928*/ = pSVar2->slotW5458[param_2];
  *(undefined4 *)(pSVar2->d_89f8 + param_2 /*wrap 0x89f8: &d_89f8[param_2]*/) =
       *(undefined4 *)(pSVar2->w_3cc8 + param_2 * 2);
  *(undefined4 *)(pSVar2->d_8b98 + param_2 /*wrap 0x8b98: &d_8b98[param_2]*/) =
       *(undefined4 *)(pSVar2->w_3e68 + param_2 * 2);
  pSVar2->w_8d38[param_2] /*wrap 0x8d38*/ = pSVar2->w_4008[param_2];
  sVar1 = *(short *)((int)&pSVar2->now + 2);
  pSVar2->nextFrameTime[param_2] /*wrap 0x9898*/ = (short)pSVar2->now;
  pSVar2->nextFrameTime[param_2] /*wrap 0x989a: +2 bytes into element, i.e. HIWORD16*/ = sVar1;
  *(undefined4 *)(pSVar2->d_8e08 + param_2 /*wrap 0x8e08: &d_8e08[param_2]*/) =
       *(undefined4 *)(pSVar2->nextFrameTime + param_2 /*wrap 0x9898: &nextFrameTime[param_2]*/);
  *(undefined4 *)(pSVar2->d_8fa8 + param_2 /*wrap 0x8fa8: &d_8fa8[param_2]*/) =
       *(undefined4 *)(pSVar2->w_40d8 + param_2 * 2);
  pSVar2->slotFlags[param_2] = pSVar2->slotFlags[param_2] & 0xfff;
  pSVar2->slotFlags[param_2] = pSVar2->slotFlags[param_2] | pSVar2->w_4278[param_2] | 0x4000;
  if (((*(long *)(pSVar2->d_89f8 + param_2 /*wrap 0x89f8: &d_89f8[param_2]*/) !=
        *(long *)(pSVar2->d_85e8 + param_2 /*wrap 0x85e8: &d_85e8[param_2]*/)) ||
      (*(long *)(pSVar2->d_8b98 + param_2 /*wrap 0x8b98: &d_8b98[param_2]*/) !=
       *(long *)(pSVar2->d_8788 + param_2 /*wrap 0x8788: &d_8788[param_2]*/))) ||
     (pSVar2->w_8d38[param_2] /*wrap 0x8d38*/ != pSVar2->w_8928[param_2] /*wrap 0x8928*/)) {
    pSVar2->slotFlags[param_2] = pSVar2->slotFlags[param_2] | 0x8000;
  }
  return 1;
}



// ==== 1018:960c  stage_UpdatePaletteFade ====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* [stage] runs when paletteDirty (inferred) */

undefined2 __stdcall16far stage_UpdatePaletteFade(undefined4 param_1)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  longdouble lVar4;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  *(double *)(iVar2 + 0x46c) = (double)*(long *)(iVar2 + 0x2924);
  *(double *)(iVar2 + 0x474) = (double)*(long *)(iVar2 + 0x2928);
  *(double *)(iVar2 + 0x47c) = (double)*(long *)(iVar2 + 0x292c);
  *(double *)(iVar2 + 0x484) = (double)*(long *)(iVar2 + 0x2930);
  *(double *)(iVar2 + 0x48c) = (double)*(long *)(iVar2 + 0x2934);
  *(double *)(iVar2 + 0x494) = (double)*(long *)(iVar2 + 0x2938);
  *(double *)(iVar2 + 0x49c) = (double)*(long *)(iVar2 + 0x293c);
  *(double *)(iVar2 + 0x4a4) = (double)*(long *)(iVar2 + 0x2940);
  *(double *)(iVar2 + 0x4bc) = (double)*(long *)(iVar2 + 0x2944);
  if (*(double *)(iVar2 + 0x4bc) < (double)CONCAT44(_DAT_1030_1112,DAT_1030_110e)) {
    *(undefined4 *)(iVar2 + 0x4bc) = DAT_1030_110e;
    *(undefined4 *)(iVar2 + 0x4c0) = _DAT_1030_1112;
  }
  *(double *)(iVar2 + 0x4ac) =
       ((*(double *)(iVar2 + 0x484) - *(double *)(iVar2 + 0x47c)) * *(double *)(iVar2 + 0x4bc)) /
       (*(double *)(iVar2 + 0x49c) - *(double *)(iVar2 + 0x494));
  if (*(double *)(iVar2 + 0x4bc) < *(double *)(iVar2 + 0x4ac)) {
    *(undefined8 *)(iVar2 + 0x4ac) = *(undefined8 *)(iVar2 + 0x4bc);
  }
  if (*(double *)(iVar2 + 0x4ac) < (double)CONCAT44(_DAT_1030_1112,DAT_1030_110e)) {
    *(undefined4 *)(iVar2 + 0x4ac) = DAT_1030_110e;
    *(undefined4 *)(iVar2 + 0x4b0) = _DAT_1030_1112;
  }
  uVar1 = (uint)(*(double *)(iVar2 + 0x4ac) != *(double *)(iVar2 + 0x4bc));
  *(uint *)(iVar2 + 0x4ce) = uVar1;
  if (uVar1 == 0) {
    lVar4 = (longdouble)*(double *)(iVar2 + 0x4ac);
    crt_fp_thunk_a();
    *(double *)(iVar2 + 0x4b4) = (double)lVar4;
    *(undefined4 *)(iVar2 + 0x4c4) = *(undefined4 *)(iVar2 + 0x4b4);
    *(undefined4 *)(iVar2 + 0x4c8) = *(undefined4 *)(iVar2 + 0x4b8);
    if ((((*(double *)(iVar2 + 0x47c) == DAT_1030_1116) &&
         (*(double *)(iVar2 + 0x46c) == *(double *)(iVar2 + 0x484))) &&
        (*(double *)(iVar2 + 0x48c) == DAT_1030_1116)) &&
       (((*(double *)(iVar2 + 0x494) == DAT_1030_1116 &&
         (*(double *)(iVar2 + 0x46c) == *(double *)(iVar2 + 0x49c))) &&
        (*(double *)(iVar2 + 0x474) == *(double *)(iVar2 + 0x4a4))))) {
      *(undefined2 *)(iVar2 + 0x4cc) = 1;
      return 1;
    }
  }
  else {
    lVar4 = (longdouble)*(double *)(iVar2 + 0x4bc);
    crt_fp_thunk_a();
    *(double *)(iVar2 + 0x4c4) = (double)lVar4;
    lVar4 = (longdouble)*(double *)(iVar2 + 0x4ac);
    crt_fp_thunk_a(0x1000);
    *(double *)(iVar2 + 0x4b4) = (double)lVar4;
  }
  *(undefined2 *)(iVar2 + 0x4cc) = 0;
  return 1;
}



// ==== 1018:988a  anim_SavePrevBounds ====

/* [anim] copies per-slot rect 0x4418 -> 0x6f28 */

undefined2 __stdcall16far anim_SavePrevBounds(undefined4 param_1,int param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  int local_e;
  int local_a;
  byte *local_8;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  iVar1 = param_2 * 4;
  *(undefined4 *)(iVar4 + iVar1 + 0x6f28) = *(undefined4 *)(iVar4 + 0x4418 + iVar1);
  if (*(long *)(iVar4 + iVar1 + 0x6f28) == 0) {
    *(undefined2 *)(iVar4 + param_2 * 2 + 0x7338) = 0;
  }
  else {
    iVar1 = param_2 * 2;
    iVar2 = iVar4 + iVar1;
    *(undefined2 *)(iVar2 + 0x70c8) = *(undefined2 *)(iVar4 + 0x45b8 + iVar1);
    *(undefined2 *)(iVar2 + 0x7198) = *(undefined2 *)(iVar4 + 0x4688 + iVar1);
    *(undefined2 *)(iVar2 + 0x7268) = *(undefined2 *)(iVar4 + 0x4758 + iVar1);
    *(uint *)(iVar2 + 0x7338) = *(uint *)(iVar4 + 0x4828 + iVar1) | 1;
    *(uint *)(iVar2 + 0x4ea8) = *(uint *)(iVar4 + 0x4ea8 + iVar1) | 9;
  }
  *(uint *)(iVar4 + param_2 * 2 + 0x4ea8) = *(uint *)(iVar4 + 0x4ea8 + param_2 * 2) | 2;
  local_a = 0;
  local_e = 1;
  if (*(long *)(iVar4 + param_2 * 4 + 0x6f28) == 0) {
    *(undefined2 *)(iVar4 + param_2 * 2 + 0x7408) = 0;
  }
  else {
    iVar2 = iVar4 + param_2 * 4;
    iVar1 = 2;
    local_8 = (byte *)*(undefined2 *)(iVar2 + 0x6f28);
    while( true ) {
      iVar3 = iVar1;
      if (*local_8 == 0) break;
      iVar1 = local_e + iVar3;
      local_a = local_a + iVar1 * (uint)*local_8;
      local_e = iVar3;
      local_8 = local_8 + 1;
    }
    *(int *)(iVar4 + param_2 * 2 + 0x7408) = local_a;
  }
  *(undefined2 *)(iVar4 + param_2 * 2 + 0x7408) = *(undefined2 *)(iVar4 + 0x7408 + param_2 * 2);
  return 1;
}



// ==== 1018:99ec  anim_TickSlot ====

/* [anim] per-slot update called by anim_TickAllSlots; loads pending packs */

undefined2 __stdcall16far anim_TickSlot(Stage *stage,int param_2,int param_3)

{
  uint uVar1;
  short sVar2;
  int iVar3;
  int unaff_SI;
  int iVar4;
  bool bVar5;
  bool bVar6;
  int local_12;
  int local_c;
  byte *local_8;
  
  bVar5 = false;
  bVar6 = false;
  if (((Stage *)stage)->w_3988[param_2] != 0) {
    uVar1 = ((Stage *)stage)->slotFlags[param_2];
    ((Stage *)stage)->slotFlags[param_2] = uVar1 & ((Stage *)stage)->w_3a58[param_2];
    ((Stage *)stage)->slotFlags[param_2] =
         ((Stage *)stage)->slotFlags[param_2] | ((Stage *)stage)->w_3b28[param_2];
    ((Stage *)stage)->w_3a58[param_2] = 0;
    ((Stage *)stage)->w_3b28[param_2] = 0;
    if (((Stage *)stage)->slotFlags[param_2] == uVar1) {
      iVar3 = -1;
    }
    else {
      iVar3 = 1;
    }
    bVar5 = iVar3 == 1;
    ((Stage *)stage)->w_3988[param_2] = 0;
  }
  if (((Stage *)stage)->w_2948[param_2] != 0) {
    anim_LoadCelPack(stage,param_2);
    ((Stage *)stage)->w_2948[param_2] = 0;
  }
  if (((Stage *)stage)->w_2ae8[param_2] != 0) {
    anim_LoadPendingPack(stage,param_2);
    ((Stage *)stage)->w_2ae8[param_2] = 0;
  }
  if (((Stage *)stage)->w_2d58[param_2] != 0) {
    iVar3 = stage_LoadBackground(stage,param_2,unaff_SI);
    if (iVar3 == 1) {
      bVar5 = true;
    }
    ((Stage *)stage)->w_2d58[param_2] = 0;
  }
  if (((Stage *)stage)->w_2ef8[param_2] != 0) {
    if ((*(long *)(((Stage *)stage)->w_2fc8 + param_2 * 2) == ((Stage *)stage)->d_5528[param_2]) &&
       (*(long *)(((Stage *)stage)->w_3168 + param_2 * 2) == ((Stage *)stage)->d_56c8[param_2])) {
      iVar3 = -1;
    }
    else {
      ((Stage *)stage)->d_5528[param_2] = *(long *)(((Stage *)stage)->w_2fc8 + param_2 * 2);
      sVar2 = ((Stage *)stage)->w_3168[param_2 * 2 + 1];
      *(short *)(((Stage *)stage)->d_56c8 + param_2) = ((Stage *)stage)->w_3168[param_2 * 2];
      *(short *)((int)((Stage *)stage)->d_56c8 + param_2 * 4 + 2) = sVar2;
      *(double *)(((Stage *)stage)->w_5ba8 + param_2 * 4) =
           (double)*(long *)(((Stage *)stage)->w_2fc8 + param_2 * 2);
      *(double *)(((Stage *)stage)->w_5ee8 + param_2 * 4) =
           (double)*(long *)(((Stage *)stage)->w_3168 + param_2 * 2);
      iVar3 = 1;
      ((Stage *)stage)->slotFlags[param_2] = ((Stage *)stage)->slotFlags[param_2] | 2;
    }
    bVar6 = iVar3 == 1;
    ((Stage *)stage)->w_2ef8[param_2] = 0;
  }
  if (((Stage *)stage)->w_3578[param_2] != 0) {
    if ((((Stage *)stage)->w_3648[param_2] == ((Stage *)stage)->celOffsetX[param_2]) &&
       (((Stage *)stage)->w_3718[param_2] == ((Stage *)stage)->celOffsetY[param_2])) {
      iVar3 = -1;
    }
    else {
      ((Stage *)stage)->celOffsetX[param_2] = ((Stage *)stage)->w_3648[param_2];
      ((Stage *)stage)->celOffsetY[param_2] = ((Stage *)stage)->w_3718[param_2];
      ((Stage *)stage)->slotFlags[param_2] = ((Stage *)stage)->slotFlags[param_2] | 2;
      iVar3 = 1;
    }
    if (iVar3 == 1) {
      bVar5 = true;
    }
    ((Stage *)stage)->w_3578[param_2] = 0;
  }
  if (((Stage *)stage)->w_37e8[param_2] != 0) {
    if (((Stage *)stage)->w_38b8[param_2] == ((Stage *)stage)->slotW5458[param_2]) {
      iVar3 = -1;
    }
    else {
      ((Stage *)stage)->slotW5458[param_2] = ((Stage *)stage)->w_38b8[param_2];
      ((Stage *)stage)->slotFlags[param_2] = ((Stage *)stage)->slotFlags[param_2] | 2;
      iVar3 = 1;
    }
    if (iVar3 == 1) {
      bVar5 = true;
    }
    ((Stage *)stage)->w_37e8[param_2] = 0;
  }
  if (((Stage *)stage)->w_3308[param_2] != 0) {
    if (*(long *)(((Stage *)stage)->w_33d8 + param_2 * 2) ==
        ((Stage *)stage)->d_56c8[param_2 + 0x68]) {
      iVar3 = -1;
    }
    else {
      ((Stage *)stage)->d_56c8[param_2 + 0x68] = *(long *)(((Stage *)stage)->w_33d8 + param_2 * 2);
      *(double *)(((Stage *)stage)->w_5ee8 + param_2 * 4 + 0x1a0) =
           (double)((Stage *)stage)->d_56c8[param_2 + 0x68] / DAT_1030_1106;
      iVar3 = 1;
      ((Stage *)stage)->slotFlags[param_2] = ((Stage *)stage)->slotFlags[param_2] | 2;
    }
    if (iVar3 == 1) {
      bVar6 = true;
    }
    ((Stage *)stage)->w_3308[param_2] = 0;
  }
  if (((Stage *)stage)->w_3bf8[param_2] != 0) {
    anim_UpdateBounds(stage,param_2);
    ((Stage *)stage)->w_3bf8[param_2] = 0;
  }
  if (((Stage *)stage)->w_4348[param_2] == 0) {
    if (*(long *)(((Stage *)stage)->w_6f28 + param_2 * 2) != 0) {
      local_c = 0;
      local_12 = 1;
      if (*(long *)(((Stage *)stage)->w_6f28 + param_2 * 2) == 0) {
        local_c = 0;
      }
      else {
        iVar3 = 2;
        local_8 = (byte *)((Stage *)stage)->w_6f28[param_2 * 2];
        while( true ) {
          iVar4 = iVar3;
          if (*local_8 == 0) break;
          iVar3 = local_12 + iVar4;
          local_c = local_c + iVar3 * (uint)*local_8;
          local_12 = iVar4;
          local_8 = local_8 + 1;
        }
      }
      iVar3 = -1;
      if (((Stage *)stage)->w_7338[param_2 + 0x68] != local_c) {
        ((Stage *)stage)->w_7338[param_2 + 0x68] = local_c;
        ((Stage *)stage)->slotFlags[param_2] = ((Stage *)stage)->slotFlags[param_2] | 2;
        iVar3 = 1;
      }
      if (iVar3 == 1) {
        bVar5 = true;
      }
    }
  }
  else {
    iVar3 = anim_SavePrevBounds(stage,param_2);
    if (iVar3 == 1) {
      bVar5 = true;
    }
    ((Stage *)stage)->w_4348[param_2] = 0;
  }
  if (bVar6) {
    anim_ApplyScale(stage,param_2);
    bVar5 = true;
  }
  if (bVar5) {
    stage_InvalidateSlot(stage,param_2);
  }
  return 1;
}



// ==== 1018:9ec2  anim_TickAllSlots ====

/* [anim] steps slots 0..0x67 except 0x65 */

undefined2 __stdcall16far anim_TickAllSlots(Stage *stage)

{
  int unaff_SI;
  int iVar1;
  Stage *pSVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)stage >> 0x10);
  pSVar2 = (Stage *)stage;
  if (pSVar2->initialized == 0) {
    return 0;
  }
  if (pSVar2->bgDirty != 0) {
    stage_UploadBackground(stage,unaff_SI);
    stage_InvalidateSlot(stage,0);
    pSVar2->bgDirty = 0;
  }
  if (pSVar2->paletteDirty != 0) {
    stage_UpdatePaletteFade(stage);
    pSVar2->paletteDirty = 0;
  }
  iVar1 = 0;
  do {
    if (iVar1 != 0x65) {
      anim_TickSlot(stage,iVar1,unaff_SI);
    }
    iVar1 = iVar1 + 1;
  } while (iVar1 < 0x68);
  return 1;
}



// ==== 1018:9f3a  stage_PaletteChanged ====

/* WARNING: Removing unreachable block (ram,0x1018a17e) */
/* [stage] compares palette tables (inferred) */

undefined2 __stdcall16far stage_PaletteChanged(undefined4 param_1)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  bool bVar7;
  undefined1 *puVar8;
  int *piVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  int *piVar14;
  int iVar15;
  long lVar16;
  long lVar17;
  long lVar18;
  int iVar19;
  uint uVar20;
  int iVar21;
  long lStack_5e;
  long lStack_5a;
  long local_38;
  undefined4 local_30;
  undefined4 local_2a;
  int local_24;
  
  iVar19 = 1;
  piVar9 = (int *)((int)param_1 + 0x720);
  while (((piVar9[0x900] == *piVar9 && (piVar9[0x100] == piVar9[0xa00])) &&
         (piVar9[0x200] == piVar9[0xb00]))) {
    piVar9 = piVar9 + 1;
    iVar19 = iVar19 + 1;
    if (0xf5 < iVar19) {
      bVar7 = false;
LAB_1018_9f7f:
      if (!bVar7) {
        return 0xffff;
      }
      iVar19 = 1;
      piVar9 = (int *)((int)param_1 + 0x720);
      do {
        iVar2 = *piVar9;
        iVar3 = piVar9[0x100];
        iVar4 = piVar9[0x200];
        local_30 = (undefined1 *)
                   CONCAT22(param_1._2_2_,(undefined1 *)((int)param_1 + iVar19 + 0x1f1e));
        iVar21 = 0;
        do {
          puVar8 = local_30;
          lStack_5e = (long)(0xb - iVar21);
          local_38 = (long)(0xb - iVar21);
          iVar10 = (int)((lStack_5e * iVar2) / 0xc);
          iVar11 = (int)((local_38 * iVar3) / 0xc);
          iVar12 = (int)((local_38 * iVar4) / 0xc);
          iVar13 = iVar11 - piVar9[0x100];
          lStack_5a = (long)iVar13;
          lVar16 = lStack_5a * iVar13;
          uVar5 = (uint)lVar16;
          iVar13 = iVar10 - *piVar9;
          lStack_5a = (long)iVar13;
          lVar17 = lStack_5a * iVar13;
          uVar6 = (uint)lVar17;
          iVar13 = iVar12 - piVar9[0x200];
          lStack_5a = (long)iVar13;
          uVar20 = uVar5 * 2 + uVar6;
          lVar16 = lStack_5a * iVar13 +
                   CONCAT22(((int)((ulong)lVar16 >> 0x10) * 2 + (uint)CARRY2(uVar5,uVar5) +
                             (int)((ulong)lVar17 >> 0x10) + (uint)CARRY2(uVar5 * 2,uVar6)) * 2 +
                            (uint)CARRY2(uVar20,uVar20),uVar20 * 2);
          piVar14 = (int *)((int)param_1 + 0x920);
          local_2a = (int *)CONCAT22(param_1._2_2_,piVar9);
          iVar13 = 1;
          local_24 = iVar19;
          do {
            iVar15 = iVar10 - piVar14[-0x100];
            lStack_5a = (long)iVar15;
            lVar17 = lStack_5a * iVar15;
            uVar5 = (uint)lVar17;
            iVar15 = iVar11 - *piVar14;
            lStack_5a = (long)iVar15;
            lVar18 = lStack_5a * iVar15;
            uVar6 = (uint)lVar18;
            iVar15 = iVar12 - piVar14[0x100];
            lStack_5a = (long)iVar15;
            uVar20 = uVar6 * 2 + uVar5;
            lVar17 = lStack_5a * iVar15 +
                     CONCAT22(((int)((ulong)lVar18 >> 0x10) * 2 + (uint)CARRY2(uVar6,uVar6) +
                               (int)((ulong)lVar17 >> 0x10) + (uint)CARRY2(uVar6 * 2,uVar5)) * 2 +
                              (uint)CARRY2(uVar20,uVar20),uVar20 * 2);
            if (lVar17 < lVar16) {
              local_24 = iVar13;
              lVar16 = lVar17;
            }
            piVar14 = piVar14 + 1;
            iVar13 = iVar13 + 1;
          } while (iVar13 < 0xf6);
          cVar1 = local_30._1_1_ + '\x01';
          local_30._0_2_ = (undefined1 *)CONCAT11(cVar1,(undefined1)local_30);
          *puVar8 = (undefined1)local_24;
          iVar21 = iVar21 + 1;
        } while (iVar21 < 10);
        piVar9[0x900] = *local_2a;
        piVar9[0xa00] = piVar9[0x100];
        piVar9[0xb00] = piVar9[0x200];
        piVar9 = piVar9 + 1;
        iVar19 = iVar19 + 1;
      } while (iVar19 < 0xf6);
      return 1;
    }
  }
  bVar7 = true;
  goto LAB_1018_9f7f;
}



// ==== 1018:a1f6  stage_BuildRemapTables ====

/* [stage] GetPaletteEntries -> effect remap (inferred) */

undefined2 __stdcall16far stage_BuildRemapTables(int param_1,undefined2 param_2)

{
  uint *puVar1;
  int iVar2;
  char *pcVar3;
  byte *pbVar4;
  undefined2 unaff_CS;
  
  pcVar3 = (char *)s_M6100__MATH___floating_point_err_1030_14f9 + 0x25 + param_1;
  iVar2 = 0x100;
  do {
    *pcVar3 = '\0';
    pcVar3[1] = '\0';
    pcVar3[2] = '\0';
    pcVar3 = pcVar3 + 4;
    iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
  GETPALETTEENTRIES(unaff_CS,(char *)s_M6100__MATH___floating_point_err_1030_14f9 + 0x29 + param_1,
                    param_2,0x100f5);
  puVar1 = (uint *)(param_1 + 0x71e);
  pbVar4 = (byte *)((char *)s_M6100__MATH___floating_point_err_1030_14f9 + 0x25 + param_1);
  iVar2 = 0x100;
  do {
    pbVar4[-0x14f4] = *pbVar4;
    pbVar4[-0x14f5] = pbVar4[1];
    pbVar4[-0x14f6] = pbVar4[2];
    pbVar4[3] = 0;
    *puVar1 = (uint)*pbVar4;
    puVar1[0x100] = (uint)pbVar4[1];
    puVar1[0x200] = (uint)pbVar4[2];
    puVar1 = puVar1 + 1;
    pbVar4 = pbVar4 + 4;
    iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
  return 1;
}



// ==== 1018:a2aa  stage_UpdateWaitOrFade ====

/* [stage] dispatches to stage_UpdateWait / stage_UpdateFade once per tick */

undefined2 __stdcall16far stage_UpdateWaitOrFade(Stage *stage)

{
  undefined2 uVar1;
  
  if (((Stage *)stage)->initialized == 0) {
    return 0;
  }
  uVar1 = 0xffff;
  if (((((Stage *)stage)->waiting != 0) || (((Stage *)stage)->fading != 0)) &&
     (((Stage *)stage)->now != *(long *)&((Stage *)stage)->f_04e0)) {
    *(long *)&((Stage *)stage)->f_04e0 = ((Stage *)stage)->now;
    if (((Stage *)stage)->waiting == 0) {
      if (((Stage *)stage)->fading == 0) {
        return 0xffff;
      }
      uVar1 = stage_UpdateFade(stage);
    }
    else {
      uVar1 = stage_UpdateWait(stage);
    }
  }
  return uVar1;
}



// ==== 1018:a322  stage_UpdateWait ====

/* [stage] elapsed vs waitDuration; interpolates palette work buffer */

undefined2 __stdcall16far stage_UpdateWait(Stage *stage)

{
  undefined1 *puVar1;
  uint uVar2;
  ulong uVar3;
  long lVar4;
  long lVar5;
  long lVar6;
  long lVar7;
  long lVar8;
  undefined1 uVar9;
  uint uVar10;
  int iVar11;
  long lVar12;
  uint uVar13;
  int iVar14;
  int unaff_SI;
  Stage *pSVar15;
  short *psVar16;
  short *psVar17;
  undefined2 uVar18;
  ulong uStackY_3c;
  int local_20;
  uint uStack_18;
  undefined1 local_e;
  undefined1 local_a;
  
  uVar18 = (undefined2)((ulong)stage >> 0x10);
  pSVar15 = (Stage *)stage;
  if (pSVar15->initialized == 0) {
    return 0;
  }
  if (pSVar15->waiting == 0) {
    return 0xffff;
  }
  lVar12 = pSVar15->now - pSVar15->waitStart;
  uStack_18 = (uint)((ulong)lVar12 >> 0x10);
  uVar3 = pSVar15->waitDuration;
  uVar2 = *(uint *)((int)&pSVar15->waitDuration + 2);
  uVar13 = (uint)uVar3;
  uVar10 = (uint)lVar12;
  if ((uStack_18 < uVar2) || ((uStack_18 <= uVar2 && (uVar10 < uVar13)))) {
    iVar11 = uVar13 - uVar10;
    iVar14 = (uVar2 - uStack_18) - (uint)(uVar13 < uVar10);
    psVar16 = &pSVar15->f_0d22;
    psVar17 = pSVar15->paletteG;
    local_20 = 0xf5;
    do {
      psVar17 = psVar17 + 1;
      uStackY_3c = (ulong)*(byte *)((int)psVar16 + 0x401);
      lVar4 = uStackY_3c * CONCAT22(iVar14,iVar11);
      uStackY_3c = (ulong)*psVar17;
      lVar5 = uStackY_3c * lVar12;
      uStackY_3c = (ulong)*(byte *)(psVar16 + 0x201);
      lVar6 = uStackY_3c * CONCAT22(iVar14,iVar11);
      uStackY_3c = (ulong)psVar17[0x100];
      lVar7 = uStackY_3c * lVar12;
      uStackY_3c = (ulong)*(byte *)(psVar16 + 0x200);
      lVar8 = uStackY_3c * CONCAT22(iVar14,iVar11);
      uStackY_3c = (ulong)psVar17[-0x100];
      uVar9 = (undefined1)((uStackY_3c * lVar12 + lVar8) / uVar3);
      *(undefined1 *)psVar16 = uVar9;
      *(undefined1 *)(psVar16 + 0x400) = uVar9;
      *(undefined1 *)(psVar16 + -0x67a) = uVar9;
      local_a = (undefined1)((ulong)(lVar5 + lVar4) / uVar3);
      *(undefined1 *)((int)psVar16 + 1) = local_a;
      *(undefined1 *)((int)psVar16 + 0x801) = local_a;
      *(undefined1 *)((int)psVar16 + -0xcf5) = local_a;
      local_e = (undefined1)((ulong)(lVar7 + lVar6) / uVar3);
      *(undefined1 *)(psVar16 + 1) = local_e;
      *(undefined1 *)(psVar16 + 0x401) = local_e;
      puVar1 = (undefined1 *)(psVar16 + -0x67b);
      psVar16 = psVar16 + 2;
      *puVar1 = local_e;
      local_20 = local_20 + -1;
    } while (local_20 != 0);
    pSVar15->f_04f6 = 1;
    pSVar15->f_04fa = pSVar15->fadeActive;
    (&pSVar15->f_04fc)[0] = 1;
    (&pSVar15->f_04fc)[1] = 1;
  }
  else {
    stage_ResetPaletteWork(stage,1,unaff_SI);
    pSVar15->waiting = 0;
    pSVar15->f_04f2 = 1;
  }
  pSVar15->needsFullRedraw = 0;
  return 1;
}



// ==== 1018:a55c  stage_UpdateFade ====

/* [stage] (inferred) */

undefined2 __stdcall16far stage_UpdateFade(Stage *stage)

{
  undefined1 *puVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  ulong uVar6;
  long lVar7;
  undefined1 uVar8;
  undefined1 uVar9;
  uint uVar10;
  int iVar11;
  long lVar12;
  uint uVar13;
  int iVar14;
  Stage *pSVar15;
  short *psVar16;
  int iVar17;
  undefined2 uVar18;
  ulong uStackY_34;
  undefined1 local_e;
  uint uStack_8;
  
  uVar18 = (undefined2)((ulong)stage >> 0x10);
  pSVar15 = (Stage *)stage;
  if (pSVar15->initialized == 0) {
    return 0;
  }
  if (pSVar15->fading == 0) {
    return 0xffff;
  }
  lVar12 = pSVar15->now - pSVar15->waitStart;
  uStack_8 = (uint)((ulong)lVar12 >> 0x10);
  uVar6 = pSVar15->waitDuration;
  uVar2 = *(uint *)((int)&pSVar15->waitDuration + 2);
  uVar13 = (uint)uVar6;
  uVar10 = (uint)lVar12;
  if ((uStack_8 < uVar2) || ((uStack_8 <= uVar2 && (uVar10 < uVar13)))) {
    iVar11 = uVar13 - uVar10;
    iVar14 = (uVar2 - uStack_8) - (uint)(uVar13 < uVar10);
    iVar3 = pSVar15->fadeLevel;
    iVar4 = pSVar15->paletteR[iVar3];
    iVar5 = pSVar15->paletteG[iVar3];
    iVar3 = pSVar15->paletteB[iVar3];
    psVar16 = &pSVar15->f_1122;
    iVar17 = 0xf5;
    do {
      uStackY_34 = (ulong)*(byte *)((int)psVar16 + -0x3ff);
      uVar8 = (undefined1)((uStackY_34 * CONCAT22(iVar14,iVar11) + iVar5 * lVar12) / uVar6);
      uStackY_34 = (ulong)*(byte *)(psVar16 + -0x1ff);
      lVar7 = uStackY_34 * CONCAT22(iVar14,iVar11);
      uStackY_34 = (ulong)*(byte *)(psVar16 + -0x200);
      uVar9 = (undefined1)((uStackY_34 * CONCAT22(iVar14,iVar11) + iVar4 * lVar12) / uVar6);
      *(undefined1 *)psVar16 = uVar9;
      *(undefined1 *)(psVar16 + 0x200) = uVar9;
      *(undefined1 *)(psVar16 + -0x87a) = uVar9;
      *(undefined1 *)((int)psVar16 + 1) = uVar8;
      *(undefined1 *)((int)psVar16 + 0x401) = uVar8;
      *(undefined1 *)((int)psVar16 + -0x10f5) = uVar8;
      local_e = (undefined1)((ulong)(lVar7 + iVar3 * lVar12) / uVar6);
      *(undefined1 *)(psVar16 + 1) = local_e;
      *(undefined1 *)(psVar16 + 0x201) = local_e;
      puVar1 = (undefined1 *)(psVar16 + -0x87b);
      psVar16 = psVar16 + 2;
      *puVar1 = local_e;
      iVar17 = iVar17 + -1;
    } while (iVar17 != 0);
    pSVar15->f_04f6 = 1;
    pSVar15->f_04fa = pSVar15->fadeActive;
    (&pSVar15->f_04fc)[0] = 1;
    (&pSVar15->f_04fc)[1] = 1;
  }
  else {
    stage_ApplyFadeToPalette(stage,1);
    pSVar15->fading = 0;
    pSVar15->needsFullRedraw = 1;
  }
  pSVar15->f_04f2 = 0;
  return 1;
}



// ==== 1018:a72c  stage_ResetPaletteWork ====

/* [stage] (inferred) */

undefined2 __stdcall16far stage_ResetPaletteWork(Stage *stage,int param_2,int param_3)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  int iVar3;
  short *psVar4;
  short *psVar5;
  
  if (((Stage *)stage)->initialized == 0) {
    return 0;
  }
  psVar4 = &((Stage *)stage)->f_0d22;
  psVar5 = ((Stage *)stage)->paletteR;
  iVar3 = 0xf5;
  do {
    psVar5 = psVar5 + 1;
    uVar2 = (undefined1)*psVar5;
    *(undefined1 *)psVar4 = uVar2;
    *(undefined1 *)(psVar4 + 0x400) = uVar2;
    *(undefined1 *)(psVar4 + -0x67a) = uVar2;
    uVar2 = (undefined1)psVar5[0x100];
    *(undefined1 *)((int)psVar4 + 1) = uVar2;
    *(undefined1 *)((int)psVar4 + 0x801) = uVar2;
    *(undefined1 *)((int)psVar4 + -0xcf5) = uVar2;
    uVar2 = (undefined1)psVar5[0x200];
    *(undefined1 *)(psVar4 + 1) = uVar2;
    *(undefined1 *)(psVar4 + 0x401) = uVar2;
    puVar1 = (undefined1 *)(psVar4 + -0x67b);
    psVar4 = psVar4 + 2;
    *puVar1 = uVar2;
    iVar3 = iVar3 + -1;
  } while (iVar3 != 0);
  if (param_2 != 0) {
    ((Stage *)stage)->f_04f6 = 1;
    ((Stage *)stage)->f_04fa = ((Stage *)stage)->fadeActive;
    (&((Stage *)stage)->f_04fc)[0] = 1;
    (&((Stage *)stage)->f_04fc)[1] = 1;
    ((Stage *)stage)->f_04f2 = 1;
  }
  return 1;
}



// ==== 1018:a7da  stage_ApplyFadeToPalette ====

/* [stage] uses fadeLevel */

undefined2 __stdcall16far stage_ApplyFadeToPalette(Stage *stage,int param_2)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined1 uVar3;
  undefined1 uVar4;
  int iVar5;
  short *psVar6;
  Stage *pSVar7;
  undefined2 uVar8;
  
  uVar8 = (undefined2)((ulong)stage >> 0x10);
  pSVar7 = (Stage *)stage;
  if (pSVar7->initialized == 0) {
    return 0;
  }
  iVar5 = pSVar7->fadeLevel;
  uVar2 = (undefined1)pSVar7->paletteR[iVar5];
  uVar3 = (undefined1)pSVar7->paletteG[iVar5];
  uVar4 = (undefined1)pSVar7->paletteB[iVar5];
  psVar6 = &pSVar7->f_1122;
  iVar5 = 0xf5;
  do {
    *(undefined1 *)psVar6 = uVar2;
    *(undefined1 *)(psVar6 + 0x200) = uVar2;
    *(undefined1 *)(psVar6 + -0x87a) = uVar2;
    *(undefined1 *)((int)psVar6 + 1) = uVar3;
    *(undefined1 *)((int)psVar6 + 0x401) = uVar3;
    *(undefined1 *)((int)psVar6 + -0x10f5) = uVar3;
    *(undefined1 *)(psVar6 + 1) = uVar4;
    *(undefined1 *)(psVar6 + 0x201) = uVar4;
    puVar1 = (undefined1 *)(psVar6 + -0x87b);
    psVar6 = psVar6 + 2;
    *puVar1 = uVar4;
    iVar5 = iVar5 + -1;
  } while (iVar5 != 0);
  if (param_2 != 0) {
    pSVar7->f_04f6 = 1;
    pSVar7->f_04fa = pSVar7->fadeActive;
    (&pSVar7->f_04fc)[0] = 1;
    (&pSVar7->f_04fc)[1] = 1;
    pSVar7->f_04f2 = 0;
  }
  return 1;
}



// ==== 1018:a88a  stage_ColorDistance ====

/* [stage] weighted RGB distance to palette entry (nearest-colour search) */

int __stdcall16far stage_ColorDistance(Stage *stage,int param_2,int param_3,int param_4,int param_5)

{
  int iVar1;
  int iVar2;
  int iVar3;
  Stage *pSVar4;
  undefined2 uVar5;
  
  uVar5 = (undefined2)((ulong)stage >> 0x10);
  pSVar4 = (Stage *)stage;
  iVar1 = param_3 - pSVar4->paletteG[param_5];
  iVar2 = param_4 - pSVar4->paletteR[param_5];
  iVar3 = param_2 - pSVar4->paletteB[param_5];
  return iVar3 * iVar3 + (iVar2 * iVar2 + iVar1 * iVar1 * 2) * 2;
}



// ==== 1018:a92a  stage_UpdateEffects ====

/* [stage] per-frame fade/palette work from engine_FrameUpdate (inferred) */

int __stdcall16far stage_UpdateEffects(Stage *stage,int param_2)

{
  undefined1 *puVar1;
  long *plVar2;
  void *pvVar3;
  long *plVar4;
  int iVar5;
  Stage *pSVar6;
  long *plVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  long local_41c [256];
  void *local_1c;
  long *local_1a;
  long *local_18;
  long *local_16;
  long *plStack_14;
  int local_12;
  int local_10;
  long *local_e;
  long *local_c;
  void *local_a;
  int iStack_8;
  long *local_6;
  long *plStack_4;
  
  uVar8 = (undefined2)((ulong)stage >> 0x10);
  pSVar6 = (Stage *)stage;
  if (pSVar6->celDib[param_2] == (void *)0x0) {
    return -1;
  }
  local_12 = pSVar6->celWidth[param_2];
  local_10 = pSVar6->celHeight[param_2];
  local_a = (void *)pSVar6->celDib[param_2];
  local_1a = (long *)((int)local_a + 0xe);
  plVar4 = (long *)(*(int *)((int)(pSVar6->celDib + param_2) + 2) +
                   (-(uint)((void *)0xfff1 < local_a) & 0x6c));
  _local_16 = (long *)CONCAT22(plVar4,local_1a);
  if (DAT_1030_0a3a == 0) {
    return -1;
  }
  DAT_1030_0a3a = DAT_1030_0a3a + -1;
  iStack_8 = -1;
  local_1c = (void *)0x0;
  local_18 = plVar4;
  local_e = local_1a;
  local_c = plVar4;
  local_6 = local_1a;
  plStack_4 = plVar4;
  if (*(long *)CONCAT22(plVar4,local_1a) == 0xc) {
    if (((*(int *)((int)local_a + 0x12) != local_12) || (*(int *)((int)local_a + 0x14) != local_10))
       || (0x17 < *(int *)((int)local_a + 0x18))) goto LAB_1018_aad1;
    iVar5 = 1 << ((byte)*(int *)((int)local_a + 0x18) & 0x1f);
    local_12 = 1;
    local_6 = local_1a;
    if (1 < iVar5) {
      puVar1 = (undefined1 *)((int)local_a + 0x1f);
      plStack_4 = local_41c;
      local_1c = (void *)(iVar5 + -1);
      pvVar3 = local_1c;
      plVar7 = plStack_4;
      do {
        *(undefined1 *)plVar7 = *puVar1;
        *(undefined1 *)((int)plVar7 + 1) = puVar1[-1];
        *(undefined1 *)((int)plVar7 + 2) = puVar1[-2];
        plVar7 = plVar7 + 1;
        puVar1 = puVar1 + 3;
        pvVar3 = (void *)((int)pvVar3 + -1);
        local_10 = iVar5;
        local_a = local_1c;
        local_6 = plVar4;
      } while (pvVar3 != (void *)0x0);
    }
  }
  else {
    if ((*(int *)((int)local_a + 0x12) != local_12) || (*(int *)((int)local_a + 0x16) != local_10))
    goto LAB_1018_aad1;
    iVar5 = *(int *)((int)local_a + 0x2e);
    if ((iVar5 == 0) && (*(int *)((int)local_a + 0x1c) < 0x18)) {
      iVar5 = 1 << ((byte)*(int *)((int)local_a + 0x1c) & 0x1f);
    }
    if (0x100 < iVar5) goto LAB_1018_aad1;
    local_12 = 1;
    local_6 = local_1a;
    if (1 < iVar5) {
      plVar2 = (long *)((int)local_a + 0x3c);
      plVar7 = local_41c;
      pvVar3 = (void *)(iVar5 + -1);
      local_1c = pvVar3;
      local_10 = iVar5;
      local_6 = plVar2;
      do {
        *(char *)plVar7 = (char)*plVar2;
        *(undefined1 *)((int)plVar7 + 1) = *(undefined1 *)((int)plVar2 + -1);
        *(undefined1 *)((int)plVar7 + 2) = *(undefined1 *)((int)plVar2 + -2);
        plVar7 = plVar7 + 1;
        plVar2 = plVar2 + 1;
        pvVar3 = (void *)((int)pvVar3 + -1);
      } while (pvVar3 != (void *)0x0);
    }
  }
  iStack_8 = 1;
LAB_1018_aad1:
  if ((iStack_8 == 1) && (0 < (int)local_1c)) {
    if ((int)local_1c < 0xf6) {
      pvVar3 = local_1c;
    }
    else {
      pvVar3 = (void *)0xf5;
    }
    iVar5 = stage_SetPaletteRangeTarget(stage,(int)pvVar3,1,(long)CONCAT22(unaff_SS,local_41c));
    if (iVar5 != 0) {
      stage_SetPaletteRangeNow(stage,(int)pvVar3,1,(long)CONCAT22(unaff_SS,local_41c));
      stage_PaletteChanged(stage,pvVar3,1);
    }
  }
  return iStack_8;
}



// ==== 1018:ab2a  stage_DecodeBackground ====

/* [stage] called by stage_LoadBackground (inferred) */

undefined2 __stdcall16far stage_DecodeBackground(Stage *stage,int param_2)

{
  uint uVar1;
  void *pvVar3;
  long *plVar2;
  int iVar4;
  uint uVar5;
  long lVar6;
  long lVar7;
  uint uVar8;
  int iVar9;
  short *psVar10;
  byte *pbVar11;
  byte *pbVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined2 uVar14;
  long lStack_14a;
  byte abStack_12c [256];
  int local_2c;
  short *local_2a;
  undefined2 uStack_28;
  int local_26;
  int local_24;
  undefined4 local_22;
  undefined4 local_1e;
  uint local_1a;
  uint local_18;
  undefined2 local_16;
  undefined4 local_14;
  int local_10;
  undefined4 local_e;
  uint local_a;
  int iStack_8;
  undefined4 local_6;
  
  if (((Stage *)stage)->celDib[param_2] == (void *)0x0) {
    return 0xffff;
  }
  pvVar3 = (void *)((Stage *)stage)->celDib[param_2];
  plVar2 = (long *)((int)pvVar3 + 0xe);
  iVar9 = *(int *)((int)(((Stage *)stage)->celDib + param_2) + 2) +
          (-(uint)((void *)0xfff1 < pvVar3) & 0x6c);
  local_1e = (byte *)CONCAT22(iVar9,plVar2);
  local_22 = (byte *)CONCAT22(iVar9,plVar2);
  local_14._2_2_ = 0xffff;
  if (*plVar2 == 0xc) {
    local_26 = *(int *)((int)pvVar3 + 0x18);
    if (0x17 < local_26) goto LAB_1018_aeb5;
    local_2c = 1 << ((byte)local_26 & 0x1f);
    local_26 = 0;
    if (0 < local_2c) {
      _local_2a = (byte *)CONCAT22(stage._2_2_,((Stage *)stage)->paletteR);
      pbVar12 = (byte *)((int)pvVar3 + 0x1c);
      local_22 = (byte *)CONCAT22(iVar9,pbVar12);
      iVar9 = 0;
      do {
        local_18 = (uint)pbVar12[-1];
        local_1a = (uint)pbVar12[-2];
        local_14 = 0x7fffffff;
        local_24 = iVar9;
        psVar10 = ((Stage *)stage)->paletteG;
        local_26 = iVar9;
        local_22 = (byte *)CONCAT22(local_22._2_2_,pbVar12);
        local_e._2_2_ = 1;
        do {
          psVar10 = psVar10 + 1;
          lStack_14a = (long)(int)((uint)*pbVar12 - psVar10[-0x100]);
          lVar6 = lStack_14a * (int)((uint)*pbVar12 - psVar10[-0x100]);
          uVar1 = (uint)lVar6;
          iVar4 = (uint)pbVar12[-1] - *psVar10;
          lStack_14a = (long)iVar4;
          lVar7 = lStack_14a * iVar4;
          uVar5 = (uint)lVar7;
          iVar4 = (uint)pbVar12[-2] - psVar10[0x100];
          lStack_14a = (long)iVar4;
          uVar8 = uVar5 * 2 + uVar1;
          lVar6 = lStack_14a * iVar4 +
                  CONCAT22(((int)((ulong)lVar7 >> 0x10) * 2 + (uint)CARRY2(uVar5,uVar5) +
                            (int)((ulong)lVar6 >> 0x10) + (uint)CARRY2(uVar5 * 2,uVar1)) * 2 +
                           (uint)CARRY2(uVar8,uVar8),uVar8 * 2);
          iVar4 = (int)((ulong)lVar6 >> 0x10);
          lVar7 = local_14;
          if ((iVar4 <= local_14._2_2_) &&
             ((iVar4 < local_14._2_2_ || ((uint)lVar6 < (uint)local_14)))) {
            local_24 = local_e._2_2_;
            lVar7 = lVar6;
          }
          local_14 = lVar7;
          local_e._2_2_ = local_e._2_2_ + 1;
        } while (local_e._2_2_ < 0xf6);
        abStack_12c[iVar9] = (byte)local_24;
        uVar13 = (undefined2)((ulong)_local_2a >> 0x10);
        pbVar11 = (byte *)_local_2a;
        uVar14 = (undefined2)((ulong)local_22 >> 0x10);
        pbVar12 = (byte *)local_22;
        *local_22 = *_local_2a;
        pbVar12[-1] = pbVar11[0x200];
        pbVar12[-2] = pbVar11[0x400];
        pbVar12 = pbVar12 + 3;
        _local_2a = (byte *)CONCAT22(uVar13,pbVar11 + 2);
        iVar9 = iVar9 + 1;
      } while (iVar9 < local_2c);
    }
  }
  else {
    local_2c = *(int *)((int)pvVar3 + 0x2e);
    if ((local_2c == 0) && (*(int *)((int)pvVar3 + 0x1c) < 0x18)) {
      local_2c = 1 << ((byte)*(int *)((int)pvVar3 + 0x1c) & 0x1f);
    }
    if (0x100 < local_2c) goto LAB_1018_aeb5;
    iVar4 = 0;
    if (0 < local_2c) {
      _local_2a = (byte *)CONCAT22(stage._2_2_,((Stage *)stage)->paletteR);
      pbVar12 = (byte *)((int)pvVar3 + 0x38);
      local_1e = (byte *)CONCAT22(iVar9,pbVar12);
      do {
        local_18 = (uint)pbVar12[-1];
        local_1a = (uint)pbVar12[-2];
        local_14 = 0x7fffffff;
        local_24 = iVar4;
        psVar10 = ((Stage *)stage)->paletteG;
        local_26 = iVar4;
        local_1e = (byte *)CONCAT22(local_1e._2_2_,pbVar12);
        local_e._2_2_ = 1;
        do {
          psVar10 = psVar10 + 1;
          lStack_14a = (long)(int)((uint)*pbVar12 - psVar10[-0x100]);
          lVar6 = lStack_14a * (int)((uint)*pbVar12 - psVar10[-0x100]);
          uVar1 = (uint)lVar6;
          iVar9 = (uint)pbVar12[-1] - *psVar10;
          lStack_14a = (long)iVar9;
          lVar7 = lStack_14a * iVar9;
          uVar5 = (uint)lVar7;
          iVar9 = (uint)pbVar12[-2] - psVar10[0x100];
          lStack_14a = (long)iVar9;
          uVar8 = uVar5 * 2 + uVar1;
          lVar6 = lStack_14a * iVar9 +
                  CONCAT22(((int)((ulong)lVar7 >> 0x10) * 2 + (uint)CARRY2(uVar5,uVar5) +
                            (int)((ulong)lVar6 >> 0x10) + (uint)CARRY2(uVar5 * 2,uVar1)) * 2 +
                           (uint)CARRY2(uVar8,uVar8),uVar8 * 2);
          iVar9 = (int)((ulong)lVar6 >> 0x10);
          lVar7 = local_14;
          if ((iVar9 <= local_14._2_2_) &&
             ((iVar9 < local_14._2_2_ || ((uint)lVar6 < (uint)local_14)))) {
            local_24 = local_e._2_2_;
            lVar7 = lVar6;
          }
          local_14 = lVar7;
          local_e._2_2_ = local_e._2_2_ + 1;
        } while (local_e._2_2_ < 0xf6);
        abStack_12c[iVar4] = (byte)local_24;
        uVar13 = (undefined2)((ulong)_local_2a >> 0x10);
        pbVar11 = (byte *)_local_2a;
        uVar14 = (undefined2)((ulong)local_1e >> 0x10);
        pbVar12 = (byte *)local_1e;
        *local_1e = *_local_2a;
        pbVar12[-1] = pbVar11[0x200];
        pbVar12[-2] = pbVar11[0x400];
        pbVar12 = pbVar12 + 4;
        _local_2a = (byte *)CONCAT22(uVar13,pbVar11 + 2);
        iVar4 = iVar4 + 1;
      } while (iVar4 < local_2c);
    }
  }
  local_14._2_2_ = 1;
LAB_1018_aeb5:
  local_6 = ((Stage *)stage)->celBits[param_2];
  uVar1 = ((Stage *)stage)->celWidth[param_2];
  uVar5 = uVar1 + 3 & 0xfffc;
  uVar8 = uVar5 - uVar1;
  iVar9 = (uint)(0xfffc < uVar1) - (uint)(uVar5 < uVar1);
  _local_a = CONCAT22(iVar9,uVar8);
  local_e = (ulong)uVar1;
  local_10 = ((Stage *)stage)->celHeight[param_2];
  local_16 = 0;
  if (0 < local_10) {
    local_14._0_2_ = local_10;
    do {
      iVar4 = (int)local_e;
      if (0 < iVar4) {
        do {
          *local_6 = abStack_12c[*local_6];
          local_6 = (byte *)CONCAT22(local_6._2_2_ +
                                     (-(uint)((byte *)0xfffe < (byte *)local_6) & 0x6c),
                                     (byte *)local_6 + 1);
          iVar4 = iVar4 + -1;
        } while (iVar4 != 0);
      }
      local_6 = (byte *)CONCAT22(local_6._2_2_ +
                                 (iVar9 + (uint)CARRY2((uint)(byte *)local_6,uVar8)) * 0x100,
                                 (byte *)local_6 + uVar8);
      local_10 = local_10 + -1;
    } while (local_10 != 0);
  }
  return local_14._2_2_;
}



// ==== 1018:b06a  stage_CopyPalette ====

/* [stage] hmemcpy (inferred) */

undefined2 __stdcall16far stage_CopyPalette(int param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  undefined1 uVar2;
  int iVar3;
  undefined2 *puVar4;
  char *unaff_CS;
  
  if (*(int *)(param_1 + 0x4d8) != DAT_1030_0a3c) {
    DAT_1030_0a3c = *(int *)(param_1 + 0x4d8);
    uVar2 = *(undefined1 *)(param_1 + 0x4d8);
    puVar4 = (undefined2 *)&DAT_1030_25b6;
    for (iVar3 = 0x140; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar1 = puVar4;
      puVar4 = puVar4 + 1;
      *puVar1 = CONCAT11(uVar2,uVar2);
    }
  }
  iVar3 = 0x1e0;
  do {
    HMEMCPY(unaff_CS,0x280,(undefined2 *)&DAT_1030_25b6,0x1030);
    iVar3 = iVar3 + -1;
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
  } while (iVar3 != 0);
  return 1;
}



// ==== 1018:b0da  stage_CopyRectToScreen ====

/* [stage] hmemcpy of dirty rect */

undefined2 __stdcall16far
stage_CopyRectToScreen(int param_1,undefined2 param_2,int *param_3,undefined2 param_4)

{
  undefined2 *puVar1;
  undefined1 uVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  int iVar6;
  undefined2 *puVar7;
  char *unaff_CS;
  undefined4 local_1c;
  undefined4 local_18;
  
  iVar3 = *param_3;
  if (iVar3 >> 0xf < 0) {
    iVar3 = 0;
  }
  uVar4 = param_3[2];
  if ((-1 < (int)uVar4 >> 0xf) && ((0 < (int)uVar4 >> 0xf || (0x280 < uVar4)))) {
    uVar4 = 0x280;
  }
  uVar5 = param_3[3];
  iVar6 = -(uint)(0x1e0 < uVar5) - ((int)uVar5 >> 0xf);
  local_18 = CONCAT22(iVar6,0x1e0 - uVar5);
  if (iVar6 < 0) {
    local_18 = 0;
  }
  uVar5 = param_3[1];
  iVar6 = -(uint)(0x1e0 < uVar5) - ((int)uVar5 >> 0xf);
  local_1c = CONCAT22(iVar6,0x1e0 - uVar5);
  if ((-1 < iVar6) && ((0 < iVar6 || (0x1e0 < 0x1e0 - uVar5)))) {
    local_1c = 0x1e0;
  }
  if (iVar3 < (int)uVar4) {
    if (local_18 < local_1c) {
      local_1c._0_2_ = (int)local_1c - (int)local_18;
      if (*(int *)(param_1 + 0x4d8) != DAT_1030_0a3c) {
        DAT_1030_0a3c = *(int *)(param_1 + 0x4d8);
        uVar2 = *(undefined1 *)(param_1 + 0x4d8);
        puVar7 = (undefined2 *)&DAT_1030_25b6;
        for (iVar6 = 0x140; iVar6 != 0; iVar6 = iVar6 + -1) {
          puVar1 = puVar7;
          puVar7 = puVar7 + 1;
          *puVar1 = CONCAT11(uVar2,uVar2);
        }
      }
      if (0 < (int)local_1c) {
        do {
          HMEMCPY(unaff_CS,(long)(int)(uVar4 - iVar3),(undefined2 *)&DAT_1030_25b6,0x1030);
          local_1c._0_2_ = (int)local_1c + -1;
          unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        } while ((int)local_1c != 0);
      }
      return 1;
    }
  }
  return 0xffff;
}



// ==== 1018:b276  blit_RawOpaque ====

/* [stage] hand-written blitter (inferred) */

undefined2 __stdcall16far blit_RawOpaque(Stage *stage,uint *param_2,undefined2 param_3,int param_4)

{
  byte *pbVar1;
  uint uVar2;
  byte *pbVar3;
  byte *pbVar4;
  byte *pbVar5;
  byte *pbVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  uint uVar10;
  byte *pbVar11;
  int iVar12;
  uint uVar13;
  Stage *pSVar14;
  undefined2 uVar15;
  long lStack_34;
  uint local_20;
  int local_1e;
  uint local_1c;
  byte local_16;
  byte local_15;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  byte local_8;
  char cStack_7;
  undefined4 local_6;
  
  uVar15 = (undefined2)((ulong)stage >> 0x10);
  pSVar14 = (Stage *)stage;
  if ((pSVar14->celBits[param_4] != (void *)0x0) && (0 < pSVar14->scale[param_4])) {
    local_14 = pSVar14->screenPitch;
    uVar13 = *param_2;
    if ((int)uVar13 < 0) {
      uVar13 = 0;
    }
    local_6._2_2_ = param_2[2];
    if (0x280 < (int)local_6._2_2_) {
      local_6._2_2_ = 0x280;
    }
    local_6._0_2_ = (byte *)param_2[1];
    if ((int)(byte *)local_6 < 0) {
      local_6._0_2_ = (byte *)0x0;
    }
    uVar10 = param_2[3];
    if (0x1e0 < (int)uVar10) {
      uVar10 = 0x1e0;
    }
    uVar2 = pSVar14->drawOrder[param_4 * 4 + 0x68];
    local_20 = uVar2;
    if ((int)uVar2 < (int)uVar13) {
      local_20 = uVar13;
    }
    local_1c = pSVar14->drawOrder[param_4 * 4 + 0x6a];
    if ((int)local_6._2_2_ < (int)local_1c) {
      local_1c = local_6._2_2_;
    }
    iVar7 = 0x1e0 - pSVar14->drawOrder[param_4 * 4 + 0x6b];
    iVar8 = iVar7;
    if (iVar7 < (int)(0x1e0 - uVar10)) {
      iVar8 = 0x1e0 - uVar10;
    }
    iVar9 = 0x1e0 - pSVar14->drawOrder[param_4 * 4 + 0x69];
    local_1e = iVar9;
    if (0x1e0 - (int)(byte *)local_6 < iVar9) {
      local_1e = 0x1e0 - (int)(byte *)local_6;
    }
    if (((int)local_20 < (int)local_1c) && (iVar8 < local_1e)) {
      uVar13 = (uint)(local_14 * iVar8);
      uVar10 = local_20 + uVar13;
      pbVar11 = (byte *)(uVar10 + *(uint *)&pSVar14->screenBits);
      iVar12 = (((int)local_20 >> 0xf) + (int)((ulong)(local_14 * iVar8) >> 0x10) +
                (uint)CARRY2(local_20,uVar13) + (uint)CARRY2(uVar10,*(uint *)&pSVar14->screenBits))
               * 0x100 + *(int *)((int)&pSVar14->screenBits + 2);
      local_10 = (byte *)CONCAT22(iVar12,pbVar11);
      if ((pSVar14->slotFlags[param_4] & 0x20) == 0) {
        lStack_34 = (long)((local_1e - iVar8) + -1);
        uVar13 = (uint)(lStack_34 * local_14);
        local_10 = (byte *)CONCAT22(iVar12 + ((int)((ulong)(lStack_34 * local_14) >> 0x10) +
                                             (uint)CARRY2((uint)pbVar11,uVar13)) * 0x100,
                                    pbVar11 + uVar13);
        local_14._2_2_ = (int)((ulong)local_14 >> 0x10);
        local_14 = CONCAT22(-(local_14._2_2_ + (uint)((uint)local_14 != 0)),-(uint)local_14);
        iVar12 = iVar9 - local_1e;
        local_1e = (iVar9 - iVar8) + iVar7;
        iVar8 = iVar7 + iVar12;
      }
      local_6 = pSVar14->celBits[param_4];
      local_8 = 0;
      cStack_7 = '\0';
      local_16 = 0;
      local_15 = 0;
      if (iVar7 < iVar8) {
        do {
          pbVar6 = local_6;
          if (local_16 == 0) {
            pbVar4 = (byte *)local_6;
            pbVar11 = (byte *)local_6 + 1;
            if ((byte *)local_6 == (byte *)0xffff) {
              local_6._2_2_ = local_6._2_2_ + 0x6c;
            }
            local_6 = (byte *)CONCAT22(local_6._2_2_,pbVar11);
            pbVar3 = local_6;
            local_8 = *pbVar6;
            pbVar1 = pbVar4 + 2;
            if (pbVar11 == (byte *)0xffff) {
              local_6._2_2_ = local_6._2_2_ + 0x6c;
            }
            local_6 = (byte *)CONCAT22(local_6._2_2_,pbVar1);
            local_15 = *pbVar3;
            if (local_8 == 0) {
              if (local_15 == 0) goto LAB_1018_b479;
              if (local_15 == 1) {
                return 1;
              }
              if (local_15 == 2) {
                iVar9 = local_6._2_2_ + (-(uint)((byte *)0xfffe < pbVar1) & 0x6c);
                local_6 = (byte *)CONCAT22(iVar9,pbVar4 + 3);
                local_16 = *local_6;
                local_6 = (byte *)CONCAT22(iVar9 + (-(uint)((byte *)0xfffe < pbVar4 + 3) & 0x6c),
                                           pbVar4 + 4);
              }
              else {
                pbVar11 = pbVar1 + local_15;
                iVar9 = local_6._2_2_ + (uint)CARRY2((uint)pbVar1,(uint)local_15) * 0x100;
                local_6 = (byte *)CONCAT22(iVar9,pbVar11);
                if (((uint)pbVar11 & 1) != 0) {
                  local_6 = (byte *)CONCAT22(iVar9 + (-(uint)((byte *)0xfffe < pbVar11) & 0x6c),
                                             pbVar11 + 1);
                }
              }
            }
          }
          else {
            local_16 = local_16 - 1;
LAB_1018_b479:
            iVar7 = iVar7 + 1;
          }
        } while (iVar7 < iVar8);
      }
joined_r0x1018b520:
      if (local_1e <= iVar7) {
        return 1;
      }
      if (local_16 == 0) {
        uVar13 = uVar2;
        while( true ) {
          pbVar6 = local_6;
          pbVar3 = local_10;
          if ((int)local_20 <= (int)uVar13) break;
          while( true ) {
            local_6._0_2_ = (byte *)pbVar6;
            local_6._2_2_ = (uint)((ulong)pbVar6 >> 0x10);
            if (local_8 != 0) break;
            if (((ulong)pbVar6 & 1) != 0) {
              local_6 = (byte *)CONCAT22(local_6._2_2_ +
                                         (-(uint)((byte *)0xfffe < (byte *)local_6) & 0x6c),
                                         (byte *)local_6 + 1);
              pbVar6 = local_6;
            }
            local_6 = pbVar6;
            pbVar6 = local_6;
            pbVar4 = (byte *)local_6;
            pbVar11 = (byte *)local_6 + 1;
            if ((byte *)local_6 == (byte *)0xffff) {
              local_6._2_2_ = local_6._2_2_ + 0x6c;
            }
            local_6 = (byte *)CONCAT22(local_6._2_2_,pbVar11);
            pbVar3 = local_6;
            local_8 = *pbVar6;
            if (pbVar11 == (byte *)0xffff) {
              local_6._2_2_ = local_6._2_2_ + 0x6c;
            }
            local_6 = (byte *)CONCAT22(local_6._2_2_,pbVar4 + 2);
            local_15 = *pbVar3;
            pbVar6 = local_6;
            if (local_8 == 0) {
              if (local_15 == 0) goto LAB_1018_b83e;
              if (local_15 == 1) {
                return 1;
              }
              if (local_15 == 2) {
                cStack_7 = '\x03';
                local_15 = 0;
                iVar8 = local_6._2_2_ + (-(uint)((byte *)0xfffe < pbVar4 + 2) & 0x6c);
                local_6 = (byte *)CONCAT22(iVar8,pbVar4 + 3);
                local_16 = *local_6;
                local_6 = (byte *)CONCAT22(iVar8 + (-(uint)((byte *)0xfffe < pbVar4 + 3) & 0x6c),
                                           pbVar4 + 4);
                pbVar6 = local_6;
                if (local_16 != 0) goto LAB_1018_b5da;
              }
              else {
                cStack_7 = '\x02';
                local_8 = local_15;
              }
            }
            else {
              cStack_7 = '\x01';
            }
          }
          if (cStack_7 == '\x02') {
            if ((byte *)local_6 == (byte *)0xffff) {
              local_6._2_2_ = local_6._2_2_ + 0x6c;
            }
            local_6 = (byte *)CONCAT22(local_6._2_2_,(byte *)local_6 + 1);
            local_15 = *pbVar6;
            pbVar6 = local_6;
          }
          local_6 = pbVar6;
          local_8 = local_8 - 1;
          uVar13 = uVar13 + 1;
        }
        for (; (int)uVar13 < (int)local_1c; uVar13 = uVar13 + 1) {
          pbVar6 = local_6;
          while( true ) {
            local_6._0_2_ = (byte *)pbVar6;
            local_6._2_2_ = (uint)((ulong)pbVar6 >> 0x10);
            if (local_8 != 0) break;
            if (((ulong)pbVar6 & 1) != 0) {
              local_6 = (byte *)CONCAT22(local_6._2_2_ +
                                         (-(uint)((byte *)0xfffe < (byte *)local_6) & 0x6c),
                                         (byte *)local_6 + 1);
              pbVar6 = local_6;
            }
            local_6 = pbVar6;
            pbVar6 = local_6;
            pbVar4 = (byte *)local_6;
            pbVar11 = (byte *)local_6 + 1;
            if ((byte *)local_6 == (byte *)0xffff) {
              local_6._2_2_ = local_6._2_2_ + 0x6c;
            }
            local_6 = (byte *)CONCAT22(local_6._2_2_,pbVar11);
            pbVar5 = local_6;
            local_8 = *pbVar6;
            if (pbVar11 == (byte *)0xffff) {
              local_6._2_2_ = local_6._2_2_ + 0x6c;
            }
            local_6 = (byte *)CONCAT22(local_6._2_2_,pbVar4 + 2);
            local_15 = *pbVar5;
            pbVar6 = local_6;
            if (local_8 == 0) {
              if (local_15 == 0) goto LAB_1018_b83e;
              if (local_15 == 1) {
                return 1;
              }
              if (local_15 == 2) {
                cStack_7 = '\x03';
                local_15 = 0;
                iVar8 = local_6._2_2_ + (-(uint)((byte *)0xfffe < pbVar4 + 2) & 0x6c);
                local_6 = (byte *)CONCAT22(iVar8,pbVar4 + 3);
                local_16 = *local_6;
                local_6 = (byte *)CONCAT22(iVar8 + (-(uint)((byte *)0xfffe < pbVar4 + 3) & 0x6c),
                                           pbVar4 + 4);
                pbVar6 = local_6;
                if (local_16 != 0) goto LAB_1018_b5da;
              }
              else {
                cStack_7 = '\x02';
                local_8 = local_15;
              }
            }
            else {
              cStack_7 = '\x01';
            }
          }
          if (cStack_7 == '\x02') {
            if ((byte *)local_6 == (byte *)0xffff) {
              local_6._2_2_ = local_6._2_2_ + 0x6c;
            }
            local_6 = (byte *)CONCAT22(local_6._2_2_,(byte *)local_6 + 1);
            local_15 = *pbVar6;
            pbVar6 = local_6;
          }
          local_6 = pbVar6;
          local_8 = local_8 - 1;
          local_c._2_2_ = (int)((ulong)pbVar3 >> 0x10);
          local_c._0_2_ = (byte *)pbVar3;
          if (local_15 == 0) {
            local_c = (byte *)CONCAT22(local_c._2_2_ +
                                       (-(uint)((byte *)0xfffe < (byte *)local_c) & 0x6c),
                                       (byte *)local_c + 1);
          }
          else {
            if (0xf5 < local_15) {
              local_15 = *(byte *)((int)pSVar14->w_2948 + CONCAT11(local_15,*pbVar3) + -0x2a);
            }
            if ((byte *)local_c == (byte *)0xffff) {
              local_c._2_2_ = local_c._2_2_ + 0x6c;
            }
            local_c = (byte *)CONCAT22(local_c._2_2_,(byte *)local_c + 1);
            *pbVar3 = local_15;
          }
          pbVar3 = local_c;
        }
        do {
          while( true ) {
            do {
              if (cStack_7 == '\x02') {
                pbVar11 = (byte *)local_6 + local_8;
                iVar8 = local_6._2_2_ + (uint)CARRY2((uint)(byte *)local_6,(uint)local_8) * 0x100;
                local_6 = (byte *)CONCAT22(iVar8,pbVar11);
                if (((uint)pbVar11 & 1) != 0) {
                  local_6 = (byte *)CONCAT22(iVar8 + (-(uint)((byte *)0xfffe < pbVar11) & 0x6c),
                                             pbVar11 + 1);
                }
                cStack_7 = '\0';
              }
              pbVar6 = local_6;
              pbVar4 = (byte *)local_6;
              pbVar11 = (byte *)local_6 + 1;
              if ((byte *)local_6 == (byte *)0xffff) {
                local_6._2_2_ = local_6._2_2_ + 0x6c;
              }
              local_6 = (byte *)CONCAT22(local_6._2_2_,pbVar11);
              pbVar3 = local_6;
              local_8 = *pbVar6;
              pbVar1 = pbVar4 + 2;
              if (pbVar11 == (byte *)0xffff) {
                local_6._2_2_ = local_6._2_2_ + 0x6c;
              }
              local_6 = (byte *)CONCAT22(local_6._2_2_,pbVar1);
              local_15 = *pbVar3;
            } while (local_8 != 0);
            if (local_15 == 0) goto LAB_1018_b5dd;
            if (local_15 == 1) {
              return 1;
            }
            if (local_15 == 2) break;
            pbVar11 = pbVar1 + local_15;
            iVar8 = local_6._2_2_ + (uint)CARRY2((uint)pbVar1,(uint)local_15) * 0x100;
            local_6 = (byte *)CONCAT22(iVar8,pbVar11);
            if (((uint)pbVar11 & 1) != 0) {
              local_6 = (byte *)CONCAT22(iVar8 + (-(uint)((byte *)0xfffe < pbVar11) & 0x6c),
                                         pbVar11 + 1);
            }
          }
          iVar8 = local_6._2_2_ + (-(uint)((byte *)0xfffe < pbVar1) & 0x6c);
          local_6 = (byte *)CONCAT22(iVar8,pbVar4 + 3);
          local_16 = *local_6;
          local_6 = (byte *)CONCAT22(iVar8 + (-(uint)((byte *)0xfffe < pbVar4 + 3) & 0x6c),
                                     pbVar4 + 4);
        } while (local_16 == 0);
      }
LAB_1018_b5da:
      local_16 = local_16 - 1;
      goto LAB_1018_b5dd;
    }
  }
  return 0xffff;
LAB_1018_b83e:
  cStack_7 = '\0';
LAB_1018_b5dd:
  local_10._2_2_ = (int)((ulong)local_10 >> 0x10);
  local_10 = (byte *)CONCAT22(local_10._2_2_ +
                              (local_14._2_2_ + (uint)CARRY2((uint)(byte *)local_10,(uint)local_14))
                              * 0x100,(byte *)local_10 + (uint)local_14);
  iVar7 = iVar7 + 1;
  goto joined_r0x1018b520;
}



// ==== 1018:b850  blit_RawTransparent ====

/* [stage] hand-written blitter (inferred) */

undefined2 __stdcall16far blit_RawTransparent(Stage *stage,int *param_2,int param_3)

{
  int iVar1;
  byte bVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  long lVar8;
  long lVar9;
  long lVar10;
  byte *pbVar11;
  uint uVar12;
  uint uVar14;
  uint uVar13;
  long lVar15;
  int iVar16;
  Stage *pSVar17;
  undefined2 uVar18;
  undefined2 uVar19;
  undefined4 uStack_78;
  int local_60;
  int local_5c;
  long local_54;
  long local_4c;
  undefined4 local_44;
  undefined4 local_40;
  int local_3c;
  int iStack_3a;
  long local_38;
  long local_34;
  undefined4 local_2c;
  long local_28;
  undefined4 local_24;
  undefined4 local_20;
  undefined4 local_16;
  long local_12;
  undefined4 local_e;
  long local_a;
  undefined4 local_6;
  
  uVar18 = (undefined2)((ulong)stage >> 0x10);
  pSVar17 = (Stage *)stage;
  if ((pSVar17->celDib[param_3] != (void *)0x0) && (0 < pSVar17->scale[param_3])) {
    lVar8 = pSVar17->scale[param_3];
    local_4c = pSVar17->d_6a48[param_3];
    lVar9 = pSVar17->posY[param_3 + 0x68];
    local_54 = lVar9 >> 10;
    iVar3 = pSVar17->celWidth[param_3];
    local_60 = pSVar17->celHeight[param_3];
    uVar19 = (undefined2)((ulong)param_2 >> 0x10);
    local_a = (long)*param_2;
    uVar4 = ((int *)param_2)[2];
    local_34 = (long)(int)uVar4;
    local_e = (byte *)(long)((int *)param_2)[1];
    uVar5 = ((int *)param_2)[3];
    local_38 = (long)(int)uVar5;
    lVar10 = pSVar17->screenPitch;
    local_6 = (byte *)((long)(iVar3 + 3) & 0xfffffffc);
    local_12 = (long)local_60;
    local_40 = pSVar17->celBits[param_3];
    if ((pSVar17->slotFlags[param_3] & 0x20) == 0) {
      uVar12 = (uint)(byte *)local_6;
      iVar16 = local_6._2_2_;
    }
    else {
      lVar15 = (local_12 + -1) * (long)local_6;
      uVar12 = (uint)lVar15;
      local_40._2_2_ = (int)((ulong)local_40 >> 0x10);
      local_40 = (byte *)CONCAT22(local_40._2_2_ +
                                  ((int)((ulong)lVar15 >> 0x10) +
                                  (uint)CARRY2((uint)(byte *)local_40,uVar12)) * 0x100,
                                  (byte *)local_40 + uVar12);
      uVar12 = -(int)(byte *)local_6;
      iVar16 = -(local_6._2_2_ + (uint)((byte *)local_6 != (byte *)0x0));
    }
    if (local_54 < local_a) {
      local_54 = local_a;
    }
    local_6 = (byte *)(local_4c >> 10);
    if (local_4c >> 10 < (long)local_e) {
      local_6 = local_e;
    }
    if ((local_54 < local_34) && ((long)local_6 < local_38)) {
      do {
        if ((local_60 < 1) || (local_38 <= (long)local_6)) {
          return 1;
        }
        local_24 = local_40;
        local_4c = local_4c + lVar8;
        lVar15 = local_4c >> 10;
        local_44._2_2_ = (int)(local_4c >> 0x1a);
        if ((long)local_6 < lVar15) {
          if (((int)uVar5 >> 0xf <= local_44._2_2_) &&
             (((int)uVar5 >> 0xf < local_44._2_2_ || (uVar5 < (uint)lVar15)))) {
            local_44 = local_38;
            lVar15 = local_44;
          }
          local_44 = lVar15;
          local_6._2_2_ = -(uint)(0x1df < (byte *)local_6) - local_6._2_2_;
          local_2c = CONCAT22(local_6._2_2_,0x1df - (int)(byte *)local_6);
          uStack_78 = CONCAT22(local_6._2_2_,0x1df - (int)(byte *)local_6);
          uVar6 = *(uint *)&pSVar17->screenBits;
          uVar14 = (uint)(uStack_78 * lVar10);
          uVar13 = uVar14 + *(uint *)&pSVar17->screenBits;
          iVar7 = *(int *)((int)&pSVar17->screenBits + 2);
          local_16 = local_54;
          local_5c = 0;
          local_28 = lVar9;
          do {
            do {
              pbVar11 = local_24;
              iVar1 = local_5c + 1;
              if (iVar3 <= local_5c) goto LAB_1018_bc26;
              if ((byte *)local_24 == (byte *)0xffff) {
                local_24._2_2_ = local_24._2_2_ + 0x6c;
              }
              local_24 = (byte *)CONCAT22(local_24._2_2_,(byte *)local_24 + 1);
              bVar2 = *pbVar11;
              local_28 = local_28 + lVar8;
              lVar15 = local_28 >> 10;
              local_20._2_2_ = (int)(local_28 >> 0x1a);
              local_5c = iVar1;
            } while (lVar15 <= local_16);
            if (bVar2 != 0) {
              if (((int)uVar4 >> 0xf <= local_20._2_2_) &&
                 (((int)uVar4 >> 0xf < local_20._2_2_ || (uVar4 < (uint)lVar15)))) {
                local_20 = local_34;
                lVar15 = local_20;
              }
              local_20 = lVar15;
              local_12 = local_2c;
              local_e = (byte *)CONCAT22((local_16._2_2_ + (uint)CARRY2((uint)local_16,uVar13)) *
                                         0x100 + ((int)((ulong)(uStack_78 * lVar10) >> 0x10) +
                                                 (uint)CARRY2(uVar14,uVar6)) * 0x100 + iVar7,
                                         (byte *)((uint)local_16 + uVar13));
              local_3c = (int)lVar10;
              iStack_3a = (int)((ulong)lVar10 >> 0x10);
              lVar15 = local_20;
              if (bVar2 < 0xf6) {
                while (0x1df - local_44 < local_12) {
                  local_6 = local_e;
                  local_a = local_16;
                  while (pbVar11 = local_6, local_a < local_20) {
                    if ((byte *)local_6 == (byte *)0xffff) {
                      local_6._2_2_ = local_6._2_2_ + 0x6c;
                    }
                    local_6 = (byte *)CONCAT22(local_6._2_2_,(byte *)local_6 + 1);
                    *pbVar11 = bVar2;
                    local_a = local_a + 1;
                  }
                  local_e = (byte *)CONCAT22(local_e._2_2_ +
                                             ((uint)CARRY2((uint)(byte *)local_e,-local_3c) -
                                             (iStack_3a + (uint)(local_3c != 0))) * 0x100,
                                             (byte *)local_e + -local_3c);
                  local_12 = local_12 + -1;
                }
              }
              else {
                while (0x1df - local_44 < local_12) {
                  local_6 = local_e;
                  local_a = local_16;
                  while (local_a < local_20) {
                    *local_6 = *(byte *)((int)pSVar17->w_2948 + CONCAT11(bVar2,*local_6) + -0x2a);
                    local_6 = (byte *)CONCAT22(local_6._2_2_ +
                                               (-(uint)((byte *)0xfffe < (byte *)local_6) & 0x6c),
                                               (byte *)local_6 + 1);
                    local_a = local_a + 1;
                  }
                  local_e = (byte *)CONCAT22(local_e._2_2_ +
                                             ((uint)CARRY2((uint)(byte *)local_e,-local_3c) -
                                             (iStack_3a + (uint)(local_3c != 0))) * 0x100,
                                             (byte *)local_e + -local_3c);
                  local_12 = local_12 + -1;
                }
              }
            }
            local_20 = lVar15;
            local_16 = local_20;
          } while (local_20 < local_34);
LAB_1018_bc26:
          local_6 = (byte *)local_44;
        }
        local_40 = (byte *)CONCAT22(local_40._2_2_ +
                                    (iVar16 + (uint)CARRY2((uint)(byte *)local_40,uVar12)) * 0x100,
                                    (byte *)local_40 + uVar12);
        local_60 = local_60 + -1;
      } while( true );
    }
  }
  return 0xffff;
}



// ==== 1018:bc60  blit_Copy ====

/* [stage] hmemcpy-based (inferred) */

undefined2 __stdcall16far
blit_Copy(Stage *stage,uint *param_2,uint *param_3,int param_4,int param_5)

{
  uint uVar1;
  uint uVar2;
  void *pvVar3;
  uint uVar4;
  uint uVar5;
  ulong uVar6;
  long lVar7;
  int iVar8;
  int iVar9;
  char *unaff_CS;
  int iStack_48;
  long local_36;
  long local_32;
  undefined4 local_2e;
  undefined4 local_26;
  uint local_22;
  int iStack_20;
  undefined4 local_1a;
  int iStack_14;
  undefined4 local_12;
  long local_e;
  long local_a;
  undefined4 local_6;
  
  pvVar3 = ((Stage *)stage)->celBits[param_4];
  if (pvVar3 != (void *)0x0) {
    uVar4 = *param_2;
    local_a = (long)(int)uVar4;
    uVar5 = param_2[2];
    local_e = (long)(int)uVar5;
    uVar1 = param_2[1];
    uVar6 = (long)((Stage *)stage)->celWidth[param_4] + 3U & 0xfffffffc;
    local_36 = 0;
    local_32 = 0;
    uVar2 = ((Stage *)stage)->drawOrder[param_4 * 4 + 0x68];
    local_1a = (long)(int)uVar2;
    if (((int)uVar2 >> 0xf <= (int)uVar4 >> 0xf) &&
       (((int)uVar2 >> 0xf < (int)uVar4 >> 0xf || (uVar2 < uVar4)))) {
      local_36 = local_a - local_1a;
      local_1a = local_a;
    }
    uVar4 = ((Stage *)stage)->drawOrder[param_4 * 4 + 0x6a];
    local_2e = (long)(int)uVar4;
    if (((int)uVar5 >> 0xf <= (int)uVar4 >> 0xf) &&
       (((int)uVar5 >> 0xf < (int)uVar4 >> 0xf || (uVar5 < uVar4)))) {
      local_2e = local_e;
    }
    uVar4 = ((Stage *)stage)->drawOrder[param_4 * 4 + 0x6b];
    iVar8 = -(uint)(0x1e0 < uVar4) - ((int)uVar4 >> 0xf);
    local_12 = CONCAT22(iVar8,0x1e0 - uVar4);
    lVar7 = 0x1e0 - (long)(int)param_2[3];
    iStack_48 = (int)((ulong)lVar7 >> 0x10);
    if ((iVar8 <= iStack_48) && ((iVar8 < iStack_48 || (0x1e0 - uVar4 < (uint)lVar7)))) {
      local_32 = lVar7 - local_12;
      local_12 = lVar7;
    }
    uVar4 = ((Stage *)stage)->drawOrder[param_4 * 4 + 0x69];
    iVar8 = -(uint)(0x1e0 < uVar4) - ((int)uVar4 >> 0xf);
    local_26 = CONCAT22(iVar8,0x1e0 - uVar4);
    iStack_14 = (int)uVar1 >> 0xf;
    iStack_14 = -(uint)(0x1e0 < uVar1) - iStack_14;
    if ((iStack_14 <= iVar8) && ((iStack_14 < iVar8 || (0x1e0 - uVar1 < 0x1e0 - uVar4)))) {
      local_26 = 0x1e0 - (long)(int)uVar1;
    }
    if ((local_1a < local_2e) && (local_12 < local_26)) {
      uVar4 = (uint)local_2e - (uint)local_1a;
      iVar8 = (local_2e._2_2_ - local_1a._2_2_) - (uint)((uint)local_2e < (uint)local_1a);
      local_6._2_2_ = (int)((ulong)pvVar3 >> 0x10);
      local_22 = (uint)uVar6;
      iStack_20 = (int)(uVar6 >> 0x10);
      if ((((Stage *)stage)->slotFlags[param_4] & 0x20) == 0) {
        lVar7 = ((((Stage *)stage)->celHeight[param_4] - local_32) + -1) * uVar6 + local_36 +
                ((ulong)pvVar3 & 0xffff);
        local_6 = CONCAT22(local_6._2_2_ + (int)((ulong)lVar7 >> 0x10) * 0x100,(int)lVar7);
        uVar5 = -(local_22 + uVar4);
        iVar8 = -(iStack_20 + iVar8 + (uint)CARRY2(local_22,uVar4) + (uint)(local_22 + uVar4 != 0));
      }
      else {
        lVar7 = uVar6 * local_32 + local_36 + ((ulong)pvVar3 & 0xffff);
        local_6 = CONCAT22(local_6._2_2_ + (int)((ulong)lVar7 >> 0x10) * 0x100,(int)lVar7);
        uVar5 = local_22 - uVar4;
        iVar8 = (iStack_20 - iVar8) - (uint)(local_22 < uVar4);
      }
      iVar9 = (int)local_26 - (int)local_12;
      while (iVar9 != 0) {
        HMEMCPY(unaff_CS,uVar4,(int)uVar4 >> 0xf,local_6);
        local_6 = CONCAT22(local_6._2_2_ +
                           (iVar8 + ((int)uVar4 >> 0xf) + (uint)CARRY2(uVar5,uVar4) +
                           (uint)CARRY2((uint)local_6,uVar5 + uVar4)) * 0x100,
                           (uint)local_6 + uVar5 + uVar4);
        iVar9 = iVar9 + -1;
        unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      }
      return 1;
    }
  }
  return 0xffff;
}



// ==== 1018:bf6a  stage_BlitCel ====

/* [stage] called by stage_DrawSlot; raw vs compressed */

undefined2 __stdcall16far stage_BlitCel(Stage *stage,uint *param_2,uint *param_3,int param_4)

{
  uint uVar1;
  uint uVar2;
  long lVar3;
  void *pvVar4;
  byte *pbVar5;
  uint uVar6;
  uint uVar7;
  long lVar8;
  long lVar9;
  int iVar10;
  int iVar11;
  int unaff_SI;
  uint uVar12;
  Stage *pSVar13;
  undefined2 uVar14;
  bool bVar15;
  undefined4 local_4c;
  int iStack_46;
  long local_38;
  undefined4 local_34;
  long local_30;
  undefined4 local_2c;
  undefined4 local_24;
  undefined4 local_20;
  int iStack_1a;
  undefined4 local_18;
  int local_14;
  byte *pbStack_c;
  int local_a;
  byte *local_8;
  int iStack_6;
  undefined1 uStack_4;
  byte bStack_3;
  
  uVar14 = (undefined2)((ulong)stage >> 0x10);
  pSVar13 = (Stage *)stage;
  if ((pSVar13->celBits[param_4] != (void *)0x0) && (0 < pSVar13->scale[param_4])) {
    if ((pSVar13->slotFlags[param_4] & 0x40) == 0) {
      if (pSVar13->scale[param_4] != 0x400) {
        uVar14 = blit_RawTransparent(stage,(int *)CONCAT22(param_3,param_2),param_4);
        return uVar14;
      }
      if ((pSVar13->slotFlags[param_4] & 0x80) != 0) {
        uVar14 = blit_Copy(stage,param_2,param_3,param_4,unaff_SI);
        return uVar14;
      }
      uVar6 = *param_2;
      iVar10 = (int)uVar6 >> 0xf;
      uVar7 = param_2[2];
      uVar12 = param_2[1];
      uVar1 = param_2[3];
      uStack_4 = (undefined1)((ulong)(long)(int)uVar1 >> 0x10);
      bStack_3 = (byte)((ulong)(long)(int)uVar1 >> 0x18);
      lVar3 = pSVar13->screenPitch;
      uVar2 = pSVar13->celWidth[param_4];
      local_20 = CONCAT22(((int)uVar2 >> 0xf) + (uint)(0xfffc < uVar2),uVar2 + 3) & 0xfffffffc;
      local_38 = (long)pSVar13->celHeight[param_4];
      local_34 = 0;
      local_30 = 0;
      uVar2 = pSVar13->drawOrder[param_4 * 4 + 0x68];
      iVar11 = (int)uVar2 >> 0xf;
      local_18 = (long)(int)uVar2;
      if ((iVar11 <= iVar10) && ((iVar11 < iVar10 || (uVar2 < uVar6)))) {
        local_34 = CONCAT22((iVar10 - iVar11) - (uint)(uVar6 < uVar2),uVar6 - uVar2);
        local_18 = (long)(int)uVar6;
      }
      uVar6 = pSVar13->drawOrder[param_4 * 4 + 0x6a];
      local_2c = (long)(int)uVar6;
      if (((int)uVar7 >> 0xf <= (int)uVar6 >> 0xf) &&
         (((int)uVar7 >> 0xf < (int)uVar6 >> 0xf || (uVar7 < uVar6)))) {
        local_2c = (long)(int)uVar7;
      }
      uVar6 = pSVar13->drawOrder[param_4 * 4 + 0x6b];
      iVar10 = -(uint)(0x1e0 < uVar6) - ((int)uVar6 >> 0xf);
      lVar9 = CONCAT22(iVar10,0x1e0 - uVar6);
      lVar8 = 0x1e0 - CONCAT13(bStack_3,CONCAT12(uStack_4,uVar1));
      iStack_46 = (int)((ulong)lVar8 >> 0x10);
      if ((iVar10 <= iStack_46) && ((iVar10 < iStack_46 || (0x1e0 - uVar6 < (uint)lVar8)))) {
        local_30 = lVar8 - lVar9;
        lVar9 = lVar8;
      }
      local_14 = (int)lVar9;
      uVar6 = pSVar13->drawOrder[param_4 * 4 + 0x69];
      iVar10 = -(uint)(0x1e0 < uVar6) - ((int)uVar6 >> 0xf);
      local_24 = CONCAT22(iVar10,0x1e0 - uVar6);
      iStack_1a = (int)uVar12 >> 0xf;
      iStack_1a = -(uint)(0x1e0 < uVar12) - iStack_1a;
      if ((iStack_1a <= iVar10) && ((iStack_1a < iVar10 || (0x1e0 - uVar12 < 0x1e0 - uVar6)))) {
        local_24 = 0x1e0 - (long)(int)uVar12;
      }
      if ((local_18 < local_2c) && (lVar9 < local_24)) {
        uVar6 = (uint)local_2c - (uint)local_18;
        iVar10 = (local_2c._2_2_ - local_18._2_2_) - (uint)((uint)local_2c < (uint)local_18);
        local_24._0_2_ = (int)local_24 - local_14;
        local_4c = CONCAT22(iVar10,uVar6);
        lVar9 = lVar3 * lVar9;
        uVar12 = (uint)lVar9;
        uVar7 = uVar12 + *(uint *)&pSVar13->screenBits;
        pbStack_c = (byte *)((uint)local_18 + uVar7);
        local_a = (local_18._2_2_ + (uint)CARRY2((uint)local_18,uVar7)) * 0x100 +
                  ((int)((ulong)lVar9 >> 0x10) + (uint)CARRY2(uVar12,*(uint *)&pSVar13->screenBits))
                  * 0x100 + *(int *)((int)&pSVar13->screenBits + 2);
        pvVar4 = pSVar13->celBits[param_4];
        iStack_6 = (int)((ulong)pvVar4 >> 0x10);
        if ((pSVar13->slotFlags[param_4] & 0x20) == 0) {
          pbVar5 = (byte *)(((local_38 - local_30) + -1) * local_20 + local_34 +
                           ((ulong)pvVar4 & 0xffff));
          uVar7 = -((uint)local_20 + uVar6);
          iVar10 = -(local_20._2_2_ + iVar10 + (uint)CARRY2((uint)local_20,uVar6) +
                    (uint)((uint)local_20 + uVar6 != 0));
        }
        else {
          pbVar5 = (byte *)(local_20 * local_30 + local_34 + ((ulong)pvVar4 & 0xffff));
          uVar7 = (uint)local_20 - uVar6;
          iVar10 = (local_20._2_2_ - iVar10) - (uint)((uint)local_20 < uVar6);
        }
        local_8 = (byte *)pbVar5;
        iStack_6 = iStack_6 + (int)((ulong)pbVar5 >> 0x10) * 0x100;
        if (0 < (int)local_24) {
          do {
            if (0 < (int)uVar6) {
              uVar12 = uVar6;
              do {
                pbVar5 = (byte *)CONCAT22(iStack_6,local_8);
                bVar15 = local_8 == (byte *)0xffff;
                local_8 = local_8 + 1;
                if (bVar15) {
                  iStack_6 = iStack_6 + 0x6c;
                }
                bStack_3 = *pbVar5;
                if (bStack_3 == 0) {
                  local_a = local_a + (-(uint)((byte *)0xfffe < pbStack_c) & 0x6c);
                }
                else {
                  if (0xf5 < bStack_3) {
                    bStack_3 = *(byte *)((int)pSVar13->w_2948 +
                                        CONCAT11(bStack_3,*(byte *)CONCAT22(local_a,pbStack_c)) +
                                        -0x2a);
                  }
                  pbVar5 = (byte *)CONCAT22(local_a,pbStack_c);
                  if (pbStack_c == (byte *)0xffff) {
                    local_a = local_a + 0x6c;
                  }
                  *pbVar5 = bStack_3;
                }
                pbStack_c = pbStack_c + 1;
                uVar12 = uVar12 - 1;
              } while (uVar12 != 0);
            }
            pbVar5 = (byte *)((lVar3 - local_4c) + ZEXT24(pbStack_c));
            pbStack_c = (byte *)pbVar5;
            local_a = local_a + (int)((ulong)pbVar5 >> 0x10) * 0x100;
            bVar15 = CARRY2((uint)local_8,uVar7);
            local_8 = local_8 + uVar7;
            iStack_6 = iStack_6 + (iVar10 + (uint)bVar15) * 0x100;
            local_24._0_2_ = (int)local_24 + -1;
          } while ((int)local_24 != 0);
        }
        return 1;
      }
    }
    else if (pSVar13->celCompression[param_4] == 1) {
      uVar14 = blit_RawOpaque(stage,param_2,param_3,param_4);
      return uVar14;
    }
  }
  return 0xffff;
}



// ==== 1018:c350  stage_InvalidateSlot ====

/* [stage]  */

undefined2 __stdcall16far stage_InvalidateSlot(Stage *stage,int param_2)

{
  byte bVar1;
  undefined2 uVar2;
  long lVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  ulong uVar7;
  ulong uVar8;
  byte bVar9;
  long *plVar10;
  short *psVar11;
  uint uVar12;
  int unaff_SI;
  int iVar13;
  Stage *pSVar14;
  byte *pbVar15;
  undefined2 uVar16;
  undefined2 unaff_CS;
  char *pcVar17;
  undefined2 unaff_SS;
  undefined2 uVar18;
  long *local_2e;
  undefined2 uStack_2c;
  undefined4 local_28;
  int iStack_14;
  int local_a;
  undefined4 local_6;
  
  uVar16 = (undefined2)((ulong)stage >> 0x10);
  pSVar14 = (Stage *)stage;
  iVar6 = param_2 * 2;
  local_6 = (long)pSVar14->celOffsetY[param_2];
  if (((*(byte *)((int)pSVar14->slotFlags + iVar6 + 1) & 0x10) != 0) &&
     ((*(byte *)((int)pSVar14->slotFlags + iVar6 + 1) & 0x20) != 0)) {
    local_6 = local_6 + pSVar14->slotW5458[param_2];
  }
  plVar10 = pSVar14->scale + param_2;
  lVar3 = *plVar10;
  uVar2 = *(undefined2 *)((int)plVar10 + 2);
  local_28 = CONCAT22(uVar2,(int)lVar3);
  _local_2e = (long *)CONCAT22(uVar16,pSVar14->posX + param_2);
  uVar7 = *_local_2e - (long)pSVar14->celOffsetX[param_2] * *plVar10;
  uVar8 = pSVar14->posY[param_2] - local_28 * local_6;
  iVar5 = pSVar14->celWidth[param_2];
  iVar13 = pSVar14->celHeight[param_2];
  pSVar14->posY[param_2 + 0x68] = uVar7;
  pSVar14->d_6a48[param_2] = uVar8;
  bVar9 = (byte)(uVar7 >> 0x18);
  iVar4 = (int)(CONCAT12((CONCAT11(-CARRY1(bVar9,bVar9),bVar9) >> 1 & 1U) != 0,
                         (int)(CONCAT12((uVar7 & 0x1000000) != 0,(int)(uVar7 >> 8)) >> 1)) >> 1);
  bVar9 = (byte)(uVar8 >> 0x18);
  iStack_14 = (int)(CONCAT12((CONCAT11(-CARRY1(bVar9,bVar9),bVar9) >> 1 & 1U) != 0,
                             (int)(CONCAT12((uVar8 & 0x1000000) != 0,(int)(uVar8 >> 8)) >> 1)) >> 1)
  ;
  pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
  uVar18 = uVar16;
  SETRECT(unaff_CS,(int)((long)(iVar13 * local_28 + uVar8 + 0x3ff) >> 10),
          (int)((long)((long)iVar5 * CONCAT22(uVar2,(int)lVar3) + uVar7 + 0x3ff) >> 10),iStack_14,
          iVar4,pSVar14->drawOrder + param_2 * 4 + 0x68);
  if (0 < param_2) {
    if ((*(byte *)((int)pSVar14->slotFlags + iVar6 + 1) & 0x10) == 0) {
      iVar6 = pSVar14->slotW5458[param_2] >> 0xf;
      psVar11 = pSVar14->dirtyRect + param_2 * 2 + -0x224;
      psVar11[0x2d04] = pSVar14->slotW5458[param_2];
    }
    else {
      iVar6 = *(int *)((int)(pSVar14->d_56c8 + param_2) + 2);
      psVar11 = pSVar14->dirtyRect + param_2 * 2 + -0x224;
      psVar11[0x2d04] = (int)pSVar14->d_56c8[param_2];
    }
    psVar11[0x2d05] = iVar6;
    pcVar17 = (char *)0x1018;
    stage_SetSlotDrawOrder
              (stage,(int)pSVar14->d_56c8[param_2 + 0xd0],CONCAT22(uVar18,param_2),unaff_SI);
  }
  bVar9 = *(byte *)(pSVar14->w_7338 + param_2);
  if (((bVar9 & 1) == 0) || (*(long *)(pSVar14->w_6f28 + param_2 * 2) == 0)) {
    SETRECTEMPTY(pcVar17,pSVar14->drawOrder + param_2 * 4 + 0x3a8,uVar16);
  }
  else {
    iVar4 = pSVar14->w_7198[param_2] + iVar4;
    iStack_14 = pSVar14->w_7268[param_2] + iStack_14;
    local_6._2_2_ = 0;
    if (((bVar9 & 1) != 0) && (*(long *)(pSVar14->w_6f28 + param_2 * 2) != 0)) {
      pbVar15 = (byte *)pSVar14->w_6f28[param_2 * 2];
      iVar6 = (pSVar14->w_6f28 + param_2 * 2)[1];
      local_a = 0;
      if (!(iVar6 == 0 && pbVar15 == (byte *)0x0)) {
        local_a = 0;
        if (pSVar14->w_70c8[param_2] == 1) {
          iVar5 = 0xee;
        }
        else {
          iVar5 = 0x1b0;
        }
        local_6._2_2_ = 0;
        do {
          bVar1 = *pbVar15;
          uVar12 = (uint)bVar1;
          if ((bVar1 < 0x20) || (0x7e < bVar1)) {
            if (uVar12 == 10) {
              if (local_a < local_6._2_2_) {
                local_a = local_6._2_2_;
              }
              local_6._2_2_ = 0;
            }
          }
          else {
            iVar13 = uVar12 * 2 + iVar5;
            local_6._2_2_ = local_6._2_2_ + (*(int *)(iVar13 + -0x3e) - *(int *)(iVar13 + -0x40));
          }
          pbVar15 = pbVar15 + 1;
        } while (uVar12 != 0);
        if (local_a < local_6._2_2_) {
          local_a = local_6._2_2_;
        }
      }
      local_6._2_2_ = local_a;
    }
    iVar13 = local_6._2_2_;
    iVar5 = 0;
    iVar6 = 0;
    if (((bVar9 & 1) != 0) && (*(long *)(pSVar14->w_6f28 + param_2 * 2) != 0)) {
      local_6._2_2_ = 1;
      pbVar15 = (byte *)*(byte **)(pSVar14->w_6f28 + param_2 * 2);
      do {
        bVar9 = *pbVar15;
        if ((bVar9 < 0x20) || (0x7e < bVar9)) {
          if (bVar9 == 10) {
            local_6._2_2_ = local_6._2_2_ + 1;
          }
        }
        else {
          iVar5 = local_6._2_2_;
        }
        pbVar15 = pbVar15 + 1;
      } while (bVar9 != 0);
      if (pSVar14->w_70c8[param_2] == 1) {
        iVar6 = *(int *)&DAT_1030_00ec;
      }
      else {
        iVar6 = *(int *)&DAT_1030_01ae;
      }
      iVar6 = iVar5 * iVar6;
    }
    if ((*(byte *)(pSVar14->w_7338 + param_2) & 8) == 0) {
      if ((*(byte *)(pSVar14->w_7338 + param_2) & 2) != 0) {
        iVar4 = iVar4 - iVar13 / 2;
      }
    }
    else {
      iVar4 = iVar4 - iVar13;
    }
    if ((*(byte *)(pSVar14->w_7338 + param_2) & 4) != 0) {
      iStack_14 = iStack_14 - iVar6 / 2;
    }
    SETRECT(pcVar17,iVar6 + iStack_14,iVar4 + iVar13,iStack_14,iVar4,
            pSVar14->drawOrder + param_2 * 4 + 0x3a8);
  }
  return 1;
}



// ==== 1018:c7a6  stage_SetSlotDrawOrder ====

/* [stage] moves slot inside drawOrder[] */

undefined2 __stdcall16far
stage_SetSlotDrawOrder(Stage *stage,undefined2 param_2,long slot,int param_4)

{
  bool bVar1;
  int iVar2;
  short *psVar3;
  undefined2 in_stack_0000000a;
  
  if (((Stage *)stage)->initialized == 0) {
    return 0;
  }
  if (((int)slot < 0) || (0x67 < (int)slot)) {
    return 0;
  }
  bVar1 = false;
  if (((Stage *)stage)->drawOrder[0] == (int)slot) {
    iVar2 = 0;
  }
  else {
    psVar3 = ((Stage *)stage)->drawOrder;
    iVar2 = 0;
    do {
      iVar2 = iVar2 + 1;
      psVar3 = psVar3 + 1;
    } while (*psVar3 != (int)slot);
  }
  if (iVar2 < 0x67) {
    psVar3 = ((Stage *)stage)->drawOrder + iVar2 + 1;
    do {
      if ((_param_2 <= *(long *)(((Stage *)stage)->w_6d88 + *psVar3 * 2)) &&
         ((*(long *)(((Stage *)stage)->w_6d88 + *psVar3 * 2) != _param_2 || (psVar3[-1] <= *psVar3))
         )) break;
      iVar2 = iVar2 + 1;
      psVar3[-1] = *psVar3;
      *psVar3 = (int)slot;
      bVar1 = true;
      psVar3 = psVar3 + 1;
    } while (iVar2 < 0x67);
  }
  if (0 < iVar2) {
    psVar3 = ((Stage *)stage)->drawOrder + iVar2 + -1;
    do {
      if ((*(long *)(((Stage *)stage)->w_6d88 + *psVar3 * 2) <= _param_2) &&
         ((*(long *)(((Stage *)stage)->w_6d88 + *psVar3 * 2) != _param_2 || (*psVar3 <= psVar3[1])))
         ) break;
      psVar3[1] = *psVar3;
      iVar2 = iVar2 + -1;
      *psVar3 = (int)slot;
      psVar3 = psVar3 + -1;
      bVar1 = true;
    } while (0 < iVar2);
  }
  *(long *)(((Stage *)stage)->w_6d88 + (int)slot * 2) = _param_2;
  if (bVar1) {
    ((Stage *)stage)->slotFlags[(int)slot] = ((Stage *)stage)->slotFlags[(int)slot] | 2;
  }
  return 1;
}



// ==== 1018:c8ec  sprite_DrawRawVariant ====

/* [sprite] (inferred) */

undefined2 __stdcall16far
sprite_DrawRawVariant(Stage *stage,uint *param_2,undefined2 param_3,int param_4)

{
  byte *pbVar1;
  uint uVar2;
  uint uVar3;
  ulong uVar4;
  undefined2 uVar5;
  byte *pbVar6;
  byte *pbVar7;
  byte *pbVar8;
  int iVar9;
  uint uVar11;
  uint uVar10;
  long lVar12;
  int iVar13;
  byte bVar15;
  int iVar14;
  long *plVar16;
  uint uVar17;
  int iVar18;
  Stage *pSVar19;
  undefined2 uVar20;
  bool bVar21;
  long lStack_58;
  int local_3c;
  uint local_3a;
  uint local_32;
  int local_2e;
  uint local_2c;
  uint local_2a;
  ulong local_22;
  int local_1a;
  int iStack_18;
  ulong local_16;
  undefined4 local_12;
  undefined1 local_e;
  byte bStack_d;
  byte *pbStack_c;
  int local_a;
  int local_8;
  undefined4 local_6;
  
  uVar20 = (undefined2)((ulong)stage >> 0x10);
  pSVar19 = (Stage *)stage;
  if ((pSVar19->curCelPtr[param_4] == (void *)0x0) || (pSVar19->scale[param_4] < 1)) {
    return 0xffff;
  }
  lVar12 = pSVar19->scale[param_4];
  local_e = (undefined1)lVar12;
  bStack_d = (byte)((ulong)lVar12 >> 8);
  pbStack_c = (byte *)((ulong)lVar12 >> 0x10);
  if (*(int *)((int)(pSVar19->scale + param_4) + 2) < 0) {
    lVar12 = 0;
    local_e = 0;
    bStack_d = 0;
    pbStack_c = (byte *)0x0;
  }
  if ((-1 < (int)pbStack_c) && ((0 < (int)pbStack_c || (0xfff < (uint)lVar12)))) {
    local_e = 0xff;
    bStack_d = 0xf;
    pbStack_c = (byte *)0x0;
  }
  uVar5 = CONCAT11(bStack_d,local_e);
  if (pSVar19->scaleStep != CONCAT22(pbStack_c,uVar5)) {
    local_6 = (byte *)CONCAT22(pbStack_c,uVar5);
    *(undefined2 *)&pSVar19->scaleStep = uVar5;
    *(int *)((int)&pSVar19->scaleStep + 2) = (int)pbStack_c;
    plVar16 = pSVar19->scaleTable;
    local_12._2_2_ = 0x80;
    do {
      *plVar16 = (long)local_6;
      local_6 = (byte *)((long)local_6 + pSVar19->scaleStep);
      plVar16 = plVar16 + 1;
      local_12._2_2_ = local_12._2_2_ + -1;
    } while (local_12._2_2_ != 0);
  }
  local_22 = pSVar19->d_6a48[param_4];
  uVar4 = pSVar19->posY[param_4 + 0x68];
  uVar17 = *(uint *)((int)pSVar19->posY + param_4 * 4 + 0x1a2);
  bVar15 = (byte)(local_22 >> 0x18);
  uVar10 = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar15,bVar15),bVar15) >> 1 & 1U) != 0,
                           (int)(CONCAT12((local_22 & 0x1000000) != 0,(int)(local_22 >> 8)) >> 1))
                 >> 1);
  lVar12 = pSVar19->screenPitch;
  uVar2 = param_2[2];
  uVar3 = param_2[3];
  local_12 = (byte *)CONCAT22(*(int *)((int)pSVar19->curCelPtr + param_4 * 4 + 2) +
                              (-(uint)(0xffd7 < *(uint *)(pSVar19->curCelPtr + param_4)) & 0x6c),
                              (byte *)(*(uint *)(pSVar19->curCelPtr + param_4) + 0x28));
  bVar15 = (byte)(uVar17 >> 8);
  local_3a = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar15,bVar15),bVar15) >> 1 & 1U) != 0,
                             (int)(CONCAT12((uVar17 & 0x100) != 0,
                                            CONCAT11((char)uVar17,(char)(uVar4 >> 8))) >> 1)) >> 1);
  if ((int)local_3a < (int)*param_2) {
    local_3a = *param_2;
  }
  if ((int)uVar10 < (int)param_2[1]) {
    uVar10 = param_2[1];
  }
  if (((int)uVar2 <= (int)local_3a) || ((int)uVar3 <= (int)uVar10)) {
    return 0xffff;
  }
  local_32 = 0;
  local_3c = pSVar19->celHeight[param_4];
  do {
    while( true ) {
      iVar9 = local_3c + -1;
      if ((local_3c < 1) || ((int)uVar3 <= (int)uVar10)) {
        return 1;
      }
      local_22 = local_22 + pSVar19->scaleTable[0];
      bVar15 = (byte)(local_22 >> 0x18);
      uVar17 = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar15,bVar15),bVar15) >> 1 & 1U) != 0,
                               (int)(CONCAT12((local_22 & 0x1000000) != 0,(int)(local_22 >> 8)) >> 1
                                    )) >> 1);
      local_3c = iVar9;
      if ((int)uVar10 < (int)uVar17) break;
      while( true ) {
        while( true ) {
          pbVar7 = local_12;
          pbVar6 = (byte *)local_12;
          pbVar1 = (byte *)local_12 + 1;
          if ((byte *)local_12 == (byte *)0xffff) {
            local_12._2_2_ = local_12._2_2_ + 0x6c;
          }
          local_12 = (byte *)CONCAT22(local_12._2_2_,pbVar1);
          bVar15 = *pbVar7;
          if ((bVar15 & 0x80) != 0) break;
          local_12 = (byte *)CONCAT22(local_12._2_2_ + (uint)CARRY2((uint)pbVar1,bVar15 + 1) * 0x100
                                      ,pbVar1 + bVar15 + 1);
        }
        if (bVar15 == 0xff) break;
        local_12 = (byte *)CONCAT22(local_12._2_2_ + (-(uint)((byte *)0xfffe < pbVar1) & 0x6c),
                                    pbVar6 + 2);
      }
    }
    if ((int)uVar3 < (int)uVar17) {
      uVar17 = uVar3;
    }
    iVar9 = 0x1df - uVar10;
    iVar13 = -uVar17 + 0x1df;
    lStack_58 = (long)iVar9;
    uVar11 = (uint)(lStack_58 * lVar12);
    uVar10 = uVar11 + *(uint *)&pSVar19->screenBits;
    iVar14 = ((int)((ulong)(lStack_58 * lVar12) >> 0x10) +
             (uint)CARRY2(uVar11,*(uint *)&pSVar19->screenBits)) * 0x100 +
             *(int *)((int)&pSVar19->screenBits + 2);
    local_2c = local_3a;
    local_16 = uVar4;
    if ((int)(-uVar17 + 0x1e0) < iVar9) {
      do {
        do {
          pbVar7 = local_12;
          pbVar6 = (byte *)local_12;
          pbVar1 = (byte *)local_12 + 1;
          if ((byte *)local_12 == (byte *)0xffff) {
            local_12._2_2_ = local_12._2_2_ + 0x6c;
          }
          local_12 = (byte *)CONCAT22(local_12._2_2_,pbVar1);
          pbVar8 = local_12;
          bStack_d = *pbVar7;
          if (local_32 == 0) {
            if (bStack_d < 0x80) {
              local_32 = (uint)bStack_d;
              if (pbVar1 == (byte *)0xffff) {
                local_12._2_2_ = local_12._2_2_ + 0x6c;
              }
              local_12 = (byte *)CONCAT22(local_12._2_2_,pbVar6 + 2);
              bStack_d = *pbVar8;
              goto LAB_1018_cd35;
            }
            if (bStack_d == 0xff) goto LAB_1018_cf46;
            iVar18 = bStack_d - 0x7f;
            if (pbVar1 == (byte *)0xffff) {
              local_12._2_2_ = local_12._2_2_ + 0x6c;
            }
            local_12 = (byte *)CONCAT22(local_12._2_2_,pbVar6 + 2);
            bStack_d = *pbVar8;
          }
          else {
            local_32 = local_32 - 1;
LAB_1018_cd35:
            iVar18 = 0;
          }
          local_16 = local_16 + pSVar19->scaleTable[iVar18];
          bVar15 = (byte)(local_16 >> 0x18);
          local_2a = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar15,bVar15),bVar15) >> 1 & 1U) != 0,
                                     (int)(CONCAT12((local_16 & 0x1000000) != 0,(int)(local_16 >> 8)
                                                   ) >> 1)) >> 1);
        } while ((int)local_2a <= (int)local_2c);
        if (bStack_d != 0) {
          if ((int)uVar2 < (int)local_2a) {
            local_2a = uVar2;
          }
          pbStack_c = (byte *)(local_2c + uVar10);
          local_a = (((int)local_2c >> 0xf) + (uint)CARRY2(local_2c,uVar10)) * 0x100 + iVar14;
          local_1a = (int)lVar12;
          iStack_18 = (int)((ulong)lVar12 >> 0x10);
          local_2e = iVar9;
          if (bStack_d < 0xf6) {
            while (iVar13 < local_2e) {
              local_6 = (byte *)CONCAT22(local_a,pbStack_c);
              uVar11 = local_2c;
              while (pbVar7 = local_6, (int)uVar11 < (int)local_2a) {
                if ((byte *)local_6 == (byte *)0xffff) {
                  local_6._2_2_ = local_6._2_2_ + 0x6c;
                }
                local_6 = (byte *)CONCAT22(local_6._2_2_,(byte *)local_6 + 1);
                *pbVar7 = bStack_d;
                uVar11 = uVar11 + 1;
              }
              bVar21 = CARRY2((uint)pbStack_c,-local_1a);
              pbStack_c = pbStack_c + -local_1a;
              local_a = local_a + ((uint)bVar21 - (iStack_18 + (uint)(local_1a != 0))) * 0x100;
              local_2e = local_2e + -1;
            }
          }
          else {
            while (iVar13 < local_2e) {
              local_6 = (byte *)CONCAT22(local_a,pbStack_c);
              uVar11 = local_2c;
              while ((int)uVar11 < (int)local_2a) {
                *local_6 = *(byte *)((int)pSVar19->w_2948 + CONCAT11(bStack_d,*local_6) + -0x2a);
                local_6 = (byte *)CONCAT22(local_6._2_2_ +
                                           (-(uint)((byte *)0xfffe < (byte *)local_6) & 0x6c),
                                           (byte *)local_6 + 1);
                uVar11 = uVar11 + 1;
              }
              bVar21 = CARRY2((uint)pbStack_c,-local_1a);
              pbStack_c = pbStack_c + -local_1a;
              local_a = local_a + ((uint)bVar21 - (iStack_18 + (uint)(local_1a != 0))) * 0x100;
              local_2e = local_2e + -1;
            }
          }
        }
        local_2c = local_2a;
      } while ((int)local_2a < (int)uVar2);
      if (local_32 != 0) {
        local_12 = (byte *)CONCAT22(local_12._2_2_ +
                                    (((int)local_32 >> 0xf) +
                                    (uint)CARRY2((uint)(byte *)local_12,local_32)) * 0x100,
                                    (byte *)local_12 + local_32);
        local_32 = 0;
      }
      while( true ) {
        while( true ) {
          pbVar7 = local_12;
          pbVar6 = (byte *)local_12;
          pbVar1 = (byte *)local_12 + 1;
          if ((byte *)local_12 == (byte *)0xffff) {
            local_12._2_2_ = local_12._2_2_ + 0x6c;
          }
          local_12 = (byte *)CONCAT22(local_12._2_2_,pbVar1);
          bVar15 = *pbVar7;
          if ((bVar15 & 0x80) != 0) break;
          local_12 = (byte *)CONCAT22(local_12._2_2_ + (uint)CARRY2((uint)pbVar1,bVar15 + 1) * 0x100
                                      ,pbVar1 + bVar15 + 1);
        }
        if (bVar15 == 0xff) break;
        local_12 = (byte *)CONCAT22(local_12._2_2_ + (-(uint)((byte *)0xfffe < pbVar1) & 0x6c),
                                    pbVar6 + 2);
      }
    }
    else {
      local_6 = (byte *)CONCAT22((((int)local_3a >> 0xf) + (uint)CARRY2(local_3a,uVar10)) * 0x100 +
                                 iVar14,(byte *)(local_3a + uVar10));
      uVar10 = local_3a;
      do {
        do {
          pbVar7 = local_12;
          local_8 = 0;
          pbVar6 = (byte *)local_12;
          pbVar1 = (byte *)local_12 + 1;
          if ((byte *)local_12 == (byte *)0xffff) {
            local_12._2_2_ = local_12._2_2_ + 0x6c;
          }
          local_12 = (byte *)CONCAT22(local_12._2_2_,pbVar1);
          pbVar8 = local_12;
          bStack_d = *pbVar7;
          if (local_32 == 0) {
            if (bStack_d < 0x80) {
              local_32 = (uint)bStack_d;
            }
            else {
              if (bStack_d == 0xff) goto LAB_1018_cf46;
              local_8 = bStack_d - 0x7f;
            }
            if (pbVar1 == (byte *)0xffff) {
              local_12._2_2_ = local_12._2_2_ + 0x6c;
            }
            local_12 = (byte *)CONCAT22(local_12._2_2_,pbVar6 + 2);
            bStack_d = *pbVar8;
          }
          else {
            local_32 = local_32 - 1;
          }
          local_16 = local_16 + pSVar19->scaleTable[local_8];
          bVar15 = (byte)(local_16 >> 0x18);
          local_2c = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar15,bVar15),bVar15) >> 1 & 1U) != 0,
                                     (int)(CONCAT12((local_16 & 0x1000000) != 0,(int)(local_16 >> 8)
                                                   ) >> 1)) >> 1);
        } while ((int)local_2c <= (int)uVar10);
        if (bStack_d == 0) {
          uVar10 = local_2c - uVar10;
          local_6 = (byte *)CONCAT22(local_6._2_2_ +
                                     (((int)uVar10 >> 0xf) +
                                     (uint)CARRY2((uint)(byte *)local_6,uVar10)) * 0x100,
                                     (byte *)local_6 + uVar10);
        }
        else {
          uVar11 = local_2c;
          if ((int)uVar2 < (int)local_2c) {
            uVar11 = uVar2;
          }
          local_2c = uVar10;
          if (bStack_d < 0xf6) {
            if ((int)uVar10 < (int)uVar11) {
              iVar9 = uVar11 - uVar10;
              iVar13 = iVar9;
              do {
                pbVar7 = local_6;
                if ((byte *)local_6 == (byte *)0xffff) {
                  local_6._2_2_ = local_6._2_2_ + 0x6c;
                }
                local_6 = (byte *)CONCAT22(local_6._2_2_,(byte *)local_6 + 1);
                *pbVar7 = bStack_d;
                iVar13 = iVar13 + -1;
              } while (iVar13 != 0);
              goto LAB_1018_cc5b;
            }
          }
          else if ((int)uVar10 < (int)uVar11) {
            iVar9 = uVar11 - uVar10;
            iVar13 = iVar9;
            do {
              *local_6 = *(byte *)((int)pSVar19->w_2948 + CONCAT11(bStack_d,*local_6) + -0x2a);
              local_6 = (byte *)CONCAT22(local_6._2_2_ +
                                         (-(uint)((byte *)0xfffe < (byte *)local_6) & 0x6c),
                                         (byte *)local_6 + 1);
              iVar13 = iVar13 + -1;
            } while (iVar13 != 0);
LAB_1018_cc5b:
            local_2c = uVar10 + iVar9;
          }
        }
        uVar10 = local_2c;
      } while ((int)local_2c < (int)uVar2);
      if (local_32 != 0) {
        local_12 = (byte *)CONCAT22(local_12._2_2_ +
                                    (((int)local_32 >> 0xf) +
                                    (uint)CARRY2((uint)(byte *)local_12,local_32)) * 0x100,
                                    (byte *)local_12 + local_32);
        local_32 = 0;
      }
      while( true ) {
        while( true ) {
          pbVar7 = local_12;
          pbVar6 = (byte *)local_12;
          pbVar1 = (byte *)local_12 + 1;
          if ((byte *)local_12 == (byte *)0xffff) {
            local_12._2_2_ = local_12._2_2_ + 0x6c;
          }
          local_12 = (byte *)CONCAT22(local_12._2_2_,pbVar1);
          bVar15 = *pbVar7;
          if ((bVar15 & 0x80) != 0) break;
          local_12 = (byte *)CONCAT22(local_12._2_2_ + (uint)CARRY2((uint)pbVar1,bVar15 + 1) * 0x100
                                      ,pbVar1 + bVar15 + 1);
        }
        if (bVar15 == 0xff) break;
        local_12 = (byte *)CONCAT22(local_12._2_2_ + (-(uint)((byte *)0xfffe < pbVar1) & 0x6c),
                                    pbVar6 + 2);
      }
    }
LAB_1018_cf46:
    uVar10 = uVar17;
  } while( true );
}



// ==== 1018:cfa8  sprite_DrawMMP1 ====

/* [sprite] RLE decode with scaling/clipping and 0xF6..0xFE remap effects */

undefined2 __stdcall16far sprite_DrawMMP1(Stage *stage,uint *param_2,int param_3)

{
  byte *pbVar1;
  uint uVar2;
  uint uVar3;
  ulong uVar4;
  byte *pbVar5;
  uint uVar6;
  uint uVar7;
  long lVar8;
  int iVar9;
  byte bVar10;
  uint *puVar11;
  long *plVar12;
  uint uVar13;
  int iVar14;
  Stage *pSVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  bool bVar18;
  long lStack_4e;
  int local_32;
  uint local_30;
  uint local_2c;
  uint local_28;
  ulong local_20;
  byte *local_1c;
  int iStack_1a;
  int local_18;
  int iStack_16;
  ulong local_14;
  byte *local_10;
  int iStack_e;
  uint uStack_c;
  byte bStack_9;
  byte *local_8;
  int iStack_6;
  int iStack_4;
  
  uVar16 = (undefined2)((ulong)stage >> 0x10);
  pSVar15 = (Stage *)stage;
  if ((pSVar15->curCelPtr[param_3] == (void *)0x0) || (pSVar15->scale[param_3] < 1)) {
    return 0xffff;
  }
  lVar8 = pSVar15->scale[param_3];
  iStack_e = (int)lVar8;
  uStack_c = (uint)((ulong)lVar8 >> 0x10);
  if (*(int *)((int)(pSVar15->scale + param_3) + 2) < 0) {
    lVar8 = 0;
    iStack_e = 0;
    uStack_c = 0;
  }
  if ((-1 < (int)uStack_c) && ((0 < (int)uStack_c || (0xfff < (uint)lVar8)))) {
    iStack_e = 0xfff;
    uStack_c = 0;
  }
  if (pSVar15->scaleStep != CONCAT22(uStack_c,iStack_e)) {
    lVar8 = CONCAT22(uStack_c,iStack_e);
    *(int *)&pSVar15->scaleStep = iStack_e;
    *(int *)((int)&pSVar15->scaleStep + 2) = uStack_c;
    plVar12 = pSVar15->scaleTable;
    iVar9 = 0x80;
    do {
      *plVar12 = lVar8;
      lVar8 = lVar8 + pSVar15->scaleStep;
      plVar12 = plVar12 + 1;
      iVar9 = iVar9 + -1;
    } while (iVar9 != 0);
  }
  local_20 = pSVar15->d_6a48[param_3];
  uVar4 = pSVar15->posY[param_3 + 0x68];
  uVar7 = *(uint *)((int)(pSVar15->posY + param_3 + 0x68) + 2);
  bVar10 = (byte)(local_20 >> 0x18);
  uStack_c = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar10,bVar10),bVar10) >> 1 & 1U) != 0,
                             (int)(CONCAT12((local_20 & 0x1000000) != 0,(int)(local_20 >> 8)) >> 1))
                   >> 1);
  lVar8 = pSVar15->screenPitch;
  iStack_6 = *(int *)((int)pSVar15->curCelPtr + param_3 * 4 + 2) +
             (-(uint)(0xffd7 < *(uint *)(pSVar15->curCelPtr + param_3)) & 0x6c);
  uVar17 = (undefined2)((ulong)param_2 >> 0x10);
  puVar11 = (uint *)param_2;
  uVar2 = puVar11[2];
  uVar3 = puVar11[3];
  bVar10 = (byte)(uVar7 >> 8);
  local_30 = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar10,bVar10),bVar10) >> 1 & 1U) != 0,
                             (int)(CONCAT12((uVar7 & 0x100) != 0,
                                            CONCAT11((char)uVar7,(char)(uVar4 >> 8))) >> 1)) >> 1);
  if ((int)local_30 < (int)*param_2) {
    local_30 = *param_2;
  }
  if ((int)uStack_c < (int)puVar11[1]) {
    uStack_c = puVar11[1];
  }
  if (((int)uVar2 <= (int)local_30) || ((int)uVar3 <= (int)uStack_c)) {
    return 0xffff;
  }
  lStack_4e = (long)(int)(0x1e0 - uStack_c);
  uVar7 = (uint)(lStack_4e * lVar8);
  uVar6 = local_30 + uVar7;
  local_1c = (byte *)(uVar6 + *(uint *)&pSVar15->screenBits);
  iStack_1a = (((int)local_30 >> 0xf) + (int)((ulong)(lStack_4e * lVar8) >> 0x10) +
               (uint)CARRY2(local_30,uVar7) + (uint)CARRY2(uVar6,*(uint *)&pSVar15->screenBits)) *
              0x100 + *(int *)((int)&pSVar15->screenBits + 2);
  local_2c = 0;
  local_32 = pSVar15->celHeight[param_3];
  pbVar1 = (byte *)(*(uint *)(pSVar15->curCelPtr + param_3) + 0x28);
  do {
    while( true ) {
      local_8 = pbVar1;
      iVar9 = local_32 + -1;
      if ((local_32 < 1) || ((int)uVar3 <= (int)uStack_c)) {
        return 1;
      }
      local_20 = local_20 + pSVar15->scaleTable[0];
      bVar10 = (byte)(local_20 >> 0x18);
      uVar7 = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar10,bVar10),bVar10) >> 1 & 1U) != 0,
                              (int)(CONCAT12((local_20 & 0x1000000) != 0,(int)(local_20 >> 8)) >> 1)
                             ) >> 1);
      local_32 = iVar9;
      if ((int)uStack_c < (int)uVar7) break;
      while( true ) {
        while( true ) {
          pbVar5 = (byte *)CONCAT22(iStack_6,local_8);
          pbVar1 = local_8 + 1;
          if (local_8 == (byte *)0xffff) {
            iStack_6 = iStack_6 + 0x6c;
          }
          bVar10 = *pbVar5;
          if ((bVar10 & 0x80) != 0) break;
          local_8 = pbVar1 + bVar10 + 1;
          iStack_6 = iStack_6 + (uint)CARRY2((uint)pbVar1,bVar10 + 1) * 0x100;
        }
        if (bVar10 == 0xff) break;
        local_8 = local_8 + 2;
        iStack_6 = iStack_6 + (-(uint)((byte *)0xfffe < pbVar1) & 0x6c);
      }
    }
    uStack_c = uVar7;
    if ((int)uVar3 < (int)uVar7) {
      uStack_c = uVar3;
    }
    local_18 = (int)lVar8;
    iStack_16 = (int)((ulong)lVar8 >> 0x10);
    bVar18 = CARRY2((uint)local_1c,-local_18);
    local_1c = local_1c + -local_18;
    iStack_1a = iStack_1a + ((uint)bVar18 - (iStack_16 + (uint)(local_18 != 0))) * 0x100;
    uVar7 = local_30;
    local_14 = uVar4;
    local_10 = local_1c;
    iStack_e = iStack_1a;
    do {
      do {
        iStack_4 = 0;
        pbVar5 = (byte *)CONCAT22(iStack_6,local_8);
        pbVar1 = local_8 + 1;
        if (local_8 == (byte *)0xffff) {
          iStack_6 = iStack_6 + 0x6c;
        }
        bVar10 = *pbVar5;
        uVar6 = (uint)bVar10;
        if (local_2c == 0) {
          if (bVar10 < 0x80) {
            local_2c = uVar6;
          }
          else {
            if (bVar10 == 0xff) goto LAB_1018_d3ce;
            iStack_4 = uVar6 - 0x7f;
          }
          pbVar5 = (byte *)CONCAT22(iStack_6,pbVar1);
          local_8 = local_8 + 2;
          if (pbVar1 == (byte *)0xffff) {
            iStack_6 = iStack_6 + 0x6c;
          }
          uVar6 = (uint)*pbVar5;
        }
        else {
          local_2c = local_2c - 1;
          local_8 = pbVar1;
        }
        local_14 = local_14 + pSVar15->scaleTable[iStack_4];
        bVar10 = (byte)(local_14 >> 0x18);
        local_28 = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar10,bVar10),bVar10) >> 1 & 1U) != 0,
                                   (int)(CONCAT12((local_14 & 0x1000000) != 0,(int)(local_14 >> 8))
                                        >> 1)) >> 1);
      } while ((int)local_28 <= (int)uVar7);
      bStack_9 = (byte)uVar6;
      if (bStack_9 == 0) {
        uVar7 = local_28 - uVar7;
        bVar18 = CARRY2((uint)local_10,uVar7);
        local_10 = local_10 + uVar7;
        iStack_e = iStack_e + (((int)uVar7 >> 0xf) + (uint)bVar18) * 0x100;
      }
      else {
        uVar13 = local_28;
        if ((int)uVar2 < (int)local_28) {
          uVar13 = uVar2;
        }
        local_28 = uVar7;
        if (bStack_9 < 0xf6) {
          if ((int)uVar7 < (int)uVar13) {
            iVar9 = uVar13 - uVar7;
            iVar14 = iVar9;
            do {
              pbVar5 = (byte *)CONCAT22(iStack_e,local_10);
              bVar18 = local_10 == (byte *)0xffff;
              local_10 = local_10 + 1;
              if (bVar18) {
                iStack_e = iStack_e + 0x6c;
              }
              *pbVar5 = bStack_9;
              iVar14 = iVar14 + -1;
            } while (iVar14 != 0);
            goto LAB_1018_d318;
          }
        }
        else if ((int)uVar7 < (int)uVar13) {
          iVar9 = uVar13 - uVar7;
          iVar14 = iVar9;
          do {
            *(byte *)CONCAT22(iStack_e,local_10) =
                 *(byte *)((int)pSVar15->w_2948 +
                          (uint)*(byte *)CONCAT22(iStack_e,local_10) + uVar6 * 0x100 + -0x2a);
            bVar18 = (byte *)0xfffe < local_10;
            local_10 = local_10 + 1;
            iStack_e = iStack_e + (-(uint)bVar18 & 0x6c);
            iVar14 = iVar14 + -1;
          } while (iVar14 != 0);
LAB_1018_d318:
          local_28 = uVar7 + iVar9;
        }
      }
      uVar7 = local_28;
    } while ((int)local_28 < (int)uVar2);
    if (local_2c != 0) {
      bVar18 = CARRY2((uint)local_8,local_2c);
      local_8 = local_8 + local_2c;
      iStack_6 = iStack_6 + (((int)local_2c >> 0xf) + (uint)bVar18) * 0x100;
      local_2c = 0;
    }
    while( true ) {
      while( true ) {
        pbVar5 = (byte *)CONCAT22(iStack_6,local_8);
        pbVar1 = local_8 + 1;
        if (local_8 == (byte *)0xffff) {
          iStack_6 = iStack_6 + 0x6c;
        }
        bVar10 = *pbVar5;
        if ((bVar10 & 0x80) != 0) break;
        local_8 = pbVar1 + bVar10 + 1;
        iStack_6 = iStack_6 + (uint)CARRY2((uint)pbVar1,bVar10 + 1) * 0x100;
      }
      if (bVar10 == 0xff) break;
      local_8 = local_8 + 2;
      iStack_6 = iStack_6 + (-(uint)((byte *)0xfffe < pbVar1) & 0x6c);
    }
LAB_1018_d3ce:
    local_8 = pbVar1;
    pbVar1 = local_8;
  } while( true );
}



// ==== 1018:d430  sprite_DrawMMP1Variant ====

/* [sprite] (inferred) */

undefined2 __stdcall16far
sprite_DrawMMP1Variant(Stage *stage,uint *param_2,undefined2 param_3,int param_4)

{
  byte *pbVar1;
  uint uVar2;
  uint uVar3;
  long lVar4;
  byte *pbVar5;
  byte *pbVar6;
  byte *pbVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  long lVar11;
  byte bVar12;
  int iVar13;
  Stage *pSVar14;
  undefined2 uVar15;
  int local_28;
  uint local_26;
  uint local_22;
  uint local_20;
  uint local_1e;
  uint local_1c;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  
  uVar15 = (undefined2)((ulong)stage >> 0x10);
  pSVar14 = (Stage *)stage;
  if ((pSVar14->curCelPtr[param_4] != (void *)0x0) && (0 < pSVar14->scale[param_4])) {
    if (pSVar14->scale[param_4] < 0x400) {
      uVar15 = sprite_DrawMMP1(stage,(uint *)CONCAT22(param_3,param_2),param_4);
      return uVar15;
    }
    if (0x400 < pSVar14->scale[param_4]) {
      uVar15 = sprite_DrawRawVariant(stage,param_2,param_3,param_4);
      return uVar15;
    }
    uVar2 = *(uint *)((int)pSVar14->d_6a48 + param_4 * 4 + 2);
    bVar12 = (byte)(uVar2 >> 8);
    local_20 = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar12,bVar12),bVar12) >> 1 & 1U) != 0,
                               (int)(CONCAT12((uVar2 & 0x100) != 0,
                                              CONCAT11((char)uVar2,
                                                       (char)((ulong)pSVar14->d_6a48[param_4] >> 8))
                                             ) >> 1)) >> 1);
    lVar4 = pSVar14->screenPitch;
    uVar2 = param_2[2];
    uVar9 = param_2[3];
    uVar3 = *(uint *)(pSVar14->curCelPtr + param_4);
    local_10 = (byte *)CONCAT22(*(uint *)((int)(pSVar14->curCelPtr + param_4) + 2) +
                                (-(uint)(0xffd7 < uVar3) & 0x6c),(byte *)(uVar3 + 0x28));
    uVar3 = *(uint *)((int)(pSVar14->posY + param_4 + 0x68) + 2);
    bVar12 = (byte)(uVar3 >> 8);
    uVar3 = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar12,bVar12),bVar12) >> 1 & 1U) != 0,
                            (int)(CONCAT12((uVar3 & 0x100) != 0,
                                           CONCAT11((char)uVar3,
                                                    (char)((ulong)pSVar14->posY[param_4 + 0x68] >> 8
                                                          ))) >> 1)) >> 1);
    local_22 = uVar3;
    if ((int)uVar3 < (int)*(uint *)CONCAT22(param_3,param_2)) {
      local_22 = *(uint *)CONCAT22(param_3,param_2);
    }
    uVar8 = local_20;
    if ((int)local_20 < (int)param_2[1]) {
      uVar8 = param_2[1];
    }
    local_26 = pSVar14->celHeight[param_4] + local_20;
    if ((int)uVar9 < (int)local_26) {
      local_26 = uVar9;
    }
    if (((int)local_22 < (int)uVar2) && ((int)uVar8 < (int)uVar9)) {
      for (; (int)local_20 < (int)uVar8; local_20 = local_20 + 1) {
        while( true ) {
          while( true ) {
            pbVar6 = local_10;
            pbVar5 = (byte *)local_10;
            pbVar1 = (byte *)local_10 + 1;
            if ((byte *)local_10 == (byte *)0xffff) {
              local_10._2_2_ = local_10._2_2_ + 0x6c;
            }
            local_10 = (byte *)CONCAT22(local_10._2_2_,pbVar1);
            bVar12 = *pbVar6;
            if ((bVar12 & 0x80) != 0) break;
            local_10 = (byte *)CONCAT22(local_10._2_2_ +
                                        (uint)CARRY2((uint)pbVar1,bVar12 + 1) * 0x100,
                                        pbVar1 + bVar12 + 1);
          }
          if (bVar12 == 0xff) break;
          local_10 = (byte *)CONCAT22(local_10._2_2_ + (-(uint)((byte *)0xfffe < pbVar1) & 0x6c),
                                      pbVar5 + 2);
        }
      }
      lVar11 = (int)(0x1e0 - uVar8) * lVar4;
      uVar9 = (uint)lVar11;
      uVar8 = local_22 + uVar9;
      local_14 = (byte *)CONCAT22((((int)local_22 >> 0xf) + (int)((ulong)lVar11 >> 0x10) +
                                   (uint)CARRY2(local_22,uVar9) +
                                  (uint)CARRY2(uVar8,*(uint *)&pSVar14->screenBits)) * 0x100 +
                                  *(int *)((int)&pSVar14->screenBits + 2),
                                  (byte *)(uVar8 + *(uint *)&pSVar14->screenBits));
      local_1e = 0;
      if ((int)local_20 < (int)local_26) {
        local_28 = local_26 - local_20;
        do {
          uVar9 = -(int)lVar4;
          local_14 = (byte *)CONCAT22(local_14._2_2_ +
                                      ((uint)CARRY2((uint)(byte *)local_14,uVar9) -
                                      ((int)((ulong)lVar4 >> 0x10) + (uint)((int)lVar4 != 0))) *
                                      0x100,(byte *)local_14 + uVar9);
          local_c = local_14;
          uVar9 = uVar3;
          local_1c = local_22;
          do {
            do {
              pbVar6 = local_10;
              pbVar5 = (byte *)local_10;
              pbVar1 = (byte *)local_10 + 1;
              if ((byte *)local_10 == (byte *)0xffff) {
                local_10._2_2_ = local_10._2_2_ + 0x6c;
              }
              local_10 = (byte *)CONCAT22(local_10._2_2_,pbVar1);
              pbVar7 = local_10;
              bVar12 = *pbVar6;
              if (local_1e == 0) {
                if (bVar12 < 0x80) {
                  local_1e = (uint)bVar12;
                }
                else {
                  if (bVar12 == 0xff) goto LAB_1018_d7d0;
                  uVar9 = uVar9 + (bVar12 - 0x7f);
                }
                if (pbVar1 == (byte *)0xffff) {
                  local_10._2_2_ = local_10._2_2_ + 0x6c;
                }
                local_10 = (byte *)CONCAT22(local_10._2_2_,pbVar5 + 2);
                bVar12 = *pbVar7;
              }
              else {
                local_1e = local_1e - 1;
              }
              uVar9 = uVar9 + 1;
            } while ((int)uVar9 <= (int)local_1c);
            if (bVar12 == 0) {
              local_1c = uVar9 - local_1c;
              local_c = (byte *)CONCAT22(local_c._2_2_ +
                                         (((int)local_1c >> 0xf) +
                                         (uint)CARRY2((uint)(byte *)local_c,local_1c)) * 0x100,
                                         (byte *)local_c + local_1c);
              local_1c = uVar9;
            }
            else {
              if ((int)uVar2 < (int)uVar9) {
                uVar9 = uVar2;
              }
              if (bVar12 < 0xf6) {
                if ((int)local_1c < (int)uVar9) {
                  iVar10 = uVar9 - local_1c;
                  iVar13 = iVar10;
                  do {
                    pbVar6 = local_c;
                    if ((byte *)local_c == (byte *)0xffff) {
                      local_c._2_2_ = local_c._2_2_ + 0x6c;
                    }
                    local_c = (byte *)CONCAT22(local_c._2_2_,(byte *)local_c + 1);
                    *pbVar6 = bVar12;
                    iVar13 = iVar13 + -1;
                  } while (iVar13 != 0);
                  goto LAB_1018_d717;
                }
              }
              else if ((int)local_1c < (int)uVar9) {
                iVar10 = uVar9 - local_1c;
                iVar13 = iVar10;
                do {
                  *local_c = pSVar14->effectRemap[CONCAT11(bVar12 + 10,*local_c)];
                  local_c = (byte *)CONCAT22(local_c._2_2_ +
                                             (-(uint)((byte *)0xfffe < (byte *)local_c) & 0x6c),
                                             (byte *)local_c + 1);
                  iVar13 = iVar13 + -1;
                } while (iVar13 != 0);
LAB_1018_d717:
                local_1c = local_1c + iVar10;
              }
            }
          } while ((int)local_1c < (int)uVar2);
          if (local_1e != 0) {
            local_10 = (byte *)CONCAT22(local_10._2_2_ +
                                        (((int)local_1e >> 0xf) +
                                        (uint)CARRY2((uint)(byte *)local_10,local_1e)) * 0x100,
                                        (byte *)local_10 + local_1e);
            local_1e = 0;
          }
          while( true ) {
            while( true ) {
              pbVar6 = local_10;
              pbVar5 = (byte *)local_10;
              pbVar1 = (byte *)local_10 + 1;
              if ((byte *)local_10 == (byte *)0xffff) {
                local_10._2_2_ = local_10._2_2_ + 0x6c;
              }
              local_10 = (byte *)CONCAT22(local_10._2_2_,pbVar1);
              bVar12 = *pbVar6;
              if ((bVar12 & 0x80) != 0) break;
              local_10 = (byte *)CONCAT22(local_10._2_2_ +
                                          (uint)CARRY2((uint)pbVar1,bVar12 + 1) * 0x100,
                                          pbVar1 + bVar12 + 1);
            }
            if (bVar12 == 0xff) break;
            local_10 = (byte *)CONCAT22(local_10._2_2_ + (-(uint)((byte *)0xfffe < pbVar1) & 0x6c),
                                        pbVar5 + 2);
          }
LAB_1018_d7d0:
          local_28 = local_28 + -1;
        } while (local_28 != 0);
      }
      return 1;
    }
  }
  return 0xffff;
}



// ==== 1018:d7ea  sprite_DrawDispatchB ====

/* [sprite] second draw dispatcher with MMP1 branch (inferred) */

undefined2 __stdcall16far sprite_DrawDispatchB(Stage *stage,uint *param_2,int param_3)

{
  byte *pbVar1;
  uint uVar2;
  uint uVar3;
  ulong uVar4;
  undefined2 uVar5;
  byte *pbVar6;
  byte *pbVar7;
  byte *pbVar8;
  int iVar9;
  uint uVar11;
  uint uVar10;
  long lVar12;
  int iVar13;
  byte bVar15;
  int iVar14;
  long *plVar16;
  int iVar17;
  Stage *pSVar18;
  uint uVar19;
  undefined2 uVar20;
  bool bVar21;
  int iVar22;
  int iVar23;
  int local_3a;
  uint local_38;
  int local_2e;
  uint local_2c;
  uint local_2a;
  ulong local_1e;
  ulong local_1a;
  undefined4 local_12;
  undefined1 local_e;
  byte bStack_d;
  byte *pbStack_c;
  int local_a;
  int local_8;
  undefined4 local_6;
  
  uVar20 = (undefined2)((ulong)stage >> 0x10);
  pSVar18 = (Stage *)stage;
  if ((pSVar18->curCelPtr[param_3] != (void *)0x0) && (0 < pSVar18->scale[param_3])) {
    if ((pSVar18->slotFlags[param_3] & 0x40) == 0) {
      lVar12 = pSVar18->scale[param_3];
      local_e = (undefined1)lVar12;
      bStack_d = (byte)((ulong)lVar12 >> 8);
      pbStack_c = (byte *)((ulong)lVar12 >> 0x10);
      if (*(int *)((int)(pSVar18->scale + param_3) + 2) < 0) {
        lVar12 = 0;
        local_e = 0;
        bStack_d = 0;
        pbStack_c = (byte *)0x0;
      }
      if ((-1 < (int)pbStack_c) && ((0 < (int)pbStack_c || (0xfff < (uint)lVar12)))) {
        local_e = 0xff;
        bStack_d = 0xf;
        pbStack_c = (byte *)0x0;
      }
      uVar5 = CONCAT11(bStack_d,local_e);
      if (pSVar18->scaleStep != CONCAT22(pbStack_c,uVar5)) {
        local_6 = (byte *)CONCAT22(pbStack_c,uVar5);
        *(undefined2 *)&pSVar18->scaleStep = uVar5;
        *(int *)((int)&pSVar18->scaleStep + 2) = (int)pbStack_c;
        plVar16 = pSVar18->scaleTable;
        local_12._2_2_ = 0x80;
        do {
          *plVar16 = (long)local_6;
          local_6 = (byte *)((long)local_6 + pSVar18->scaleStep);
          plVar16 = plVar16 + 1;
          local_12._2_2_ = local_12._2_2_ + -1;
        } while (local_12._2_2_ != 0);
      }
      local_1e = pSVar18->d_6a48[param_3];
      uVar4 = pSVar18->posY[param_3 + 0x68];
      uVar19 = *(uint *)((int)pSVar18->posY + param_3 * 4 + 0x1a2);
      bVar15 = (byte)(local_1e >> 0x18);
      uVar10 = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar15,bVar15),bVar15) >> 1 & 1U) != 0,
                               (int)(CONCAT12((local_1e & 0x1000000) != 0,(int)(local_1e >> 8)) >> 1
                                    )) >> 1);
      lVar12 = pSVar18->screenPitch;
      uVar2 = ((uint *)param_2)[2];
      uVar3 = ((uint *)param_2)[3];
      local_12 = (byte *)CONCAT22(*(int *)((int)pSVar18->curCelPtr + param_3 * 4 + 2) +
                                  (-(uint)(0xffd7 < *(uint *)(pSVar18->curCelPtr + param_3)) & 0x6c)
                                  ,(byte *)(*(uint *)(pSVar18->curCelPtr + param_3) + 0x28));
      bVar15 = (byte)(uVar19 >> 8);
      local_38 = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar15,bVar15),bVar15) >> 1 & 1U) != 0,
                                 (int)(CONCAT12((uVar19 & 0x100) != 0,
                                                CONCAT11((char)uVar19,(char)(uVar4 >> 8))) >> 1)) >>
                       1);
      if ((int)local_38 < (int)*param_2) {
        local_38 = *param_2;
      }
      if ((int)uVar10 < (int)((uint *)param_2)[1]) {
        uVar10 = ((uint *)param_2)[1];
      }
      if (((int)local_38 < (int)uVar2) && ((int)uVar10 < (int)uVar3)) {
        local_3a = pSVar18->celHeight[param_3];
        do {
          while( true ) {
            iVar9 = local_3a + -1;
            if ((local_3a < 1) || ((int)uVar3 <= (int)uVar10)) {
              return 1;
            }
            local_1e = local_1e + pSVar18->scaleTable[0];
            bVar15 = (byte)(local_1e >> 0x18);
            uVar19 = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar15,bVar15),bVar15) >> 1 & 1U) != 0,
                                     (int)(CONCAT12((local_1e & 0x1000000) != 0,(int)(local_1e >> 8)
                                                   ) >> 1)) >> 1);
            local_3a = iVar9;
            if ((int)uVar10 < (int)uVar19) break;
            do {
              pbVar7 = local_12;
              if ((byte *)local_12 == (byte *)0xffff) {
                local_12._2_2_ = local_12._2_2_ + 0x6c;
              }
              local_12 = (byte *)CONCAT22(local_12._2_2_,(byte *)local_12 + 1);
            } while (*pbVar7 != 0xff);
          }
          if ((int)uVar3 < (int)uVar19) {
            uVar19 = uVar3;
          }
          iVar9 = 0x1df - uVar10;
          iVar13 = -uVar19 + 0x1df;
          iVar22 = (int)lVar12;
          iVar23 = (int)((ulong)lVar12 >> 0x10);
          uVar11 = (uint)(iVar9 * lVar12);
          uVar10 = uVar11 + *(uint *)&pSVar18->screenBits;
          iVar14 = ((int)((ulong)(iVar9 * lVar12) >> 0x10) +
                   (uint)CARRY2(uVar11,*(uint *)&pSVar18->screenBits)) * 0x100 +
                   *(int *)((int)&pSVar18->screenBits + 2);
          local_2c = local_38;
          local_1a = uVar4;
          if ((int)(-uVar19 + 0x1e0) < iVar9) {
            do {
              do {
                pbVar7 = local_12;
                iVar17 = 0;
                pbVar6 = (byte *)local_12;
                pbVar1 = (byte *)local_12 + 1;
                if ((byte *)local_12 == (byte *)0xffff) {
                  local_12._2_2_ = local_12._2_2_ + 0x6c;
                }
                local_12 = (byte *)CONCAT22(local_12._2_2_,pbVar1);
                pbVar8 = local_12;
                bStack_d = *pbVar7;
                if (0x7f < bStack_d) {
                  if (bStack_d == 0xff) goto LAB_1018_dd85;
                  iVar17 = bStack_d - 0x7f;
                  if (pbVar1 == (byte *)0xffff) {
                    local_12._2_2_ = local_12._2_2_ + 0x6c;
                  }
                  local_12 = (byte *)CONCAT22(local_12._2_2_,pbVar6 + 2);
                  bStack_d = *pbVar8 & 0x7f;
                }
                local_1a = local_1a + pSVar18->scaleTable[iVar17];
                bVar15 = (byte)(local_1a >> 0x18);
                local_2a = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar15,bVar15),bVar15) >> 1 & 1U) != 0,
                                           (int)(CONCAT12((local_1a & 0x1000000) != 0,
                                                          (int)(local_1a >> 8)) >> 1)) >> 1);
              } while ((int)local_2a <= (int)local_2c);
              if (bStack_d != 0) {
                if ((int)uVar2 < (int)local_2a) {
                  local_2a = uVar2;
                }
                pbStack_c = (byte *)(local_2c + uVar10);
                local_a = (((int)local_2c >> 0xf) + (uint)CARRY2(local_2c,uVar10)) * 0x100 + iVar14;
                local_2e = iVar9;
                if (bStack_d < 0xf6) {
                  while (iVar13 < local_2e) {
                    local_6 = (byte *)CONCAT22(local_a,pbStack_c);
                    uVar11 = local_2c;
                    while (pbVar7 = local_6, (int)uVar11 < (int)local_2a) {
                      if ((byte *)local_6 == (byte *)0xffff) {
                        local_6._2_2_ = local_6._2_2_ + 0x6c;
                      }
                      local_6 = (byte *)CONCAT22(local_6._2_2_,(byte *)local_6 + 1);
                      *pbVar7 = bStack_d;
                      uVar11 = uVar11 + 1;
                    }
                    bVar21 = CARRY2((uint)pbStack_c,-iVar22);
                    pbStack_c = pbStack_c + -iVar22;
                    local_a = local_a + ((uint)bVar21 - (iVar23 + (uint)(iVar22 != 0))) * 0x100;
                    local_2e = local_2e + -1;
                  }
                }
                else {
                  while (iVar13 < local_2e) {
                    local_6 = (byte *)CONCAT22(local_a,pbStack_c);
                    uVar11 = local_2c;
                    while ((int)uVar11 < (int)local_2a) {
                      *local_6 = *(byte *)((int)pSVar18->w_2948 +
                                          CONCAT11(bStack_d,*local_6) + -0x2a);
                      local_6 = (byte *)CONCAT22(local_6._2_2_ +
                                                 (-(uint)((byte *)0xfffe < (byte *)local_6) & 0x6c),
                                                 (byte *)local_6 + 1);
                      uVar11 = uVar11 + 1;
                    }
                    bVar21 = CARRY2((uint)pbStack_c,-iVar22);
                    pbStack_c = pbStack_c + -iVar22;
                    local_a = local_a + ((uint)bVar21 - (iVar23 + (uint)(iVar22 != 0))) * 0x100;
                    local_2e = local_2e + -1;
                  }
                }
              }
              local_2c = local_2a;
            } while ((int)local_2a < (int)uVar2);
            do {
              pbVar7 = local_12;
              if ((byte *)local_12 == (byte *)0xffff) {
                local_12._2_2_ = local_12._2_2_ + 0x6c;
              }
              local_12 = (byte *)CONCAT22(local_12._2_2_,(byte *)local_12 + 1);
            } while (*pbVar7 != 0xff);
          }
          else {
            local_6 = (byte *)CONCAT22((((int)local_38 >> 0xf) + (uint)CARRY2(local_38,uVar10)) *
                                       0x100 + iVar14,(byte *)(local_38 + uVar10));
            uVar10 = local_38;
            do {
              do {
                pbVar7 = local_12;
                local_8 = 0;
                pbVar6 = (byte *)local_12;
                pbVar1 = (byte *)local_12 + 1;
                if ((byte *)local_12 == (byte *)0xffff) {
                  local_12._2_2_ = local_12._2_2_ + 0x6c;
                }
                local_12 = (byte *)CONCAT22(local_12._2_2_,pbVar1);
                pbVar8 = local_12;
                bStack_d = *pbVar7;
                if (0x7f < bStack_d) {
                  if (bStack_d == 0xff) goto LAB_1018_dd85;
                  local_8 = bStack_d - 0x7f;
                  if (pbVar1 == (byte *)0xffff) {
                    local_12._2_2_ = local_12._2_2_ + 0x6c;
                  }
                  local_12 = (byte *)CONCAT22(local_12._2_2_,pbVar6 + 2);
                  bStack_d = *pbVar8 & 0x7f;
                }
                local_1a = local_1a + pSVar18->scaleTable[local_8];
                bVar15 = (byte)(local_1a >> 0x18);
                local_2c = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar15,bVar15),bVar15) >> 1 & 1U) != 0,
                                           (int)(CONCAT12((local_1a & 0x1000000) != 0,
                                                          (int)(local_1a >> 8)) >> 1)) >> 1);
              } while ((int)local_2c <= (int)uVar10);
              if (bStack_d == 0) {
                uVar10 = local_2c - uVar10;
                local_6 = (byte *)CONCAT22(local_6._2_2_ +
                                           (((int)uVar10 >> 0xf) +
                                           (uint)CARRY2((uint)(byte *)local_6,uVar10)) * 0x100,
                                           (byte *)local_6 + uVar10);
              }
              else {
                uVar11 = local_2c;
                if ((int)uVar2 < (int)local_2c) {
                  uVar11 = uVar2;
                }
                local_2c = uVar10;
                if (bStack_d < 0xf6) {
                  if ((int)uVar10 < (int)uVar11) {
                    iVar9 = uVar11 - uVar10;
                    iVar13 = iVar9;
                    do {
                      pbVar7 = local_6;
                      if ((byte *)local_6 == (byte *)0xffff) {
                        local_6._2_2_ = local_6._2_2_ + 0x6c;
                      }
                      local_6 = (byte *)CONCAT22(local_6._2_2_,(byte *)local_6 + 1);
                      *pbVar7 = bStack_d;
                      iVar13 = iVar13 + -1;
                    } while (iVar13 != 0);
                    goto LAB_1018_db6c;
                  }
                }
                else if ((int)uVar10 < (int)uVar11) {
                  iVar9 = uVar11 - uVar10;
                  iVar13 = iVar9;
                  do {
                    *local_6 = *(byte *)((int)pSVar18->w_2948 + CONCAT11(bStack_d,*local_6) + -0x2a)
                    ;
                    local_6 = (byte *)CONCAT22(local_6._2_2_ +
                                               (-(uint)((byte *)0xfffe < (byte *)local_6) & 0x6c),
                                               (byte *)local_6 + 1);
                    iVar13 = iVar13 + -1;
                  } while (iVar13 != 0);
LAB_1018_db6c:
                  local_2c = uVar10 + iVar9;
                }
              }
              uVar10 = local_2c;
            } while ((int)local_2c < (int)uVar2);
            do {
              pbVar7 = local_12;
              if ((byte *)local_12 == (byte *)0xffff) {
                local_12._2_2_ = local_12._2_2_ + 0x6c;
              }
              local_12 = (byte *)CONCAT22(local_12._2_2_,(byte *)local_12 + 1);
            } while (*pbVar7 != 0xff);
          }
LAB_1018_dd85:
          uVar10 = uVar19;
        } while( true );
      }
    }
    else if (pSVar18->celCompression[param_3] == 0x31) {
      uVar20 = sprite_DrawRawVariant(stage,(uint *)param_2,param_2._2_2_,param_3);
      return uVar20;
    }
  }
  return 0xffff;
}



// ==== 1018:ddba  sprite_DrawDispatch ====

/* [sprite]  */

undefined2 __stdcall16far sprite_DrawDispatch(Stage *stage,uint *param_2,int param_3)

{
  byte *pbVar1;
  uint uVar2;
  uint uVar3;
  ulong uVar4;
  long lVar5;
  byte *pbVar6;
  byte *pbVar7;
  byte *pbVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  long lVar12;
  byte bVar13;
  long *plVar14;
  uint uVar15;
  int iVar16;
  Stage *pSVar17;
  undefined2 uVar18;
  uint *puVar19;
  undefined2 uVar20;
  int local_2e;
  uint local_2c;
  uint local_26;
  ulong local_1e;
  undefined4 local_1a;
  undefined4 local_12;
  undefined4 local_e;
  undefined4 local_a;
  undefined4 local_6;
  
  uVar18 = (undefined2)((ulong)stage >> 0x10);
  pSVar17 = (Stage *)stage;
  if ((pSVar17->curCelPtr[param_3] != (void *)0x0) && (0 < pSVar17->scale[param_3])) {
    puVar19 = (uint *)param_2;
    uVar20 = (undefined2)((ulong)param_2 >> 0x10);
    if ((pSVar17->slotFlags[param_3] & 0x40) == 0) {
      local_e = (byte *)pSVar17->scale[param_3];
      if (*(int *)((int)(pSVar17->scale + param_3) + 2) < 0) {
        local_e = (byte *)0x0;
      }
      if ((-1 < (long)local_e) && ((0 < local_e._2_2_ || (0xfff < (uint)local_e)))) {
        local_e = (byte *)0xfff;
      }
      if ((byte *)pSVar17->scaleStep != local_e) {
        local_6 = (ulong)local_e;
        *(int *)&pSVar17->scaleStep = (int)local_e;
        *(undefined2 *)((int)&pSVar17->scaleStep + 2) = local_e._2_2_;
        plVar14 = pSVar17->scaleTable;
        local_12._2_2_ = 0x80;
        do {
          *plVar14 = local_6;
          local_6 = local_6 + pSVar17->scaleStep;
          plVar14 = plVar14 + 1;
          local_12._2_2_ = local_12._2_2_ + -1;
        } while (local_12._2_2_ != 0);
      }
      local_1e = pSVar17->d_6a48[param_3];
      uVar4 = pSVar17->posY[param_3 + 0x68];
      uVar10 = *(uint *)((int)(pSVar17->posY + param_3 + 0x68) + 2);
      bVar13 = (byte)(local_1e >> 0x18);
      uVar15 = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar13,bVar13),bVar13) >> 1 & 1U) != 0,
                               (int)(CONCAT12((local_1e & 0x1000000) != 0,(int)(local_1e >> 8)) >> 1
                                    )) >> 1);
      lVar5 = pSVar17->screenPitch;
      local_e = (byte *)CONCAT22(*(int *)((int)pSVar17->curCelPtr + param_3 * 4 + 2) +
                                 (-(uint)(0xffd7 < *(uint *)(pSVar17->curCelPtr + param_3)) & 0x6c),
                                 (byte *)(*(uint *)(pSVar17->curCelPtr + param_3) + 0x28));
      uVar2 = puVar19[2];
      uVar3 = puVar19[3];
      bVar13 = (byte)(uVar10 >> 8);
      local_2c = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar13,bVar13),bVar13) >> 1 & 1U) != 0,
                                 (int)(CONCAT12((uVar10 & 0x100) != 0,
                                                CONCAT11((char)uVar10,(char)(uVar4 >> 8))) >> 1)) >>
                       1);
      if ((int)local_2c < (int)*param_2) {
        local_2c = *param_2;
      }
      if ((int)uVar15 < (int)puVar19[1]) {
        uVar15 = puVar19[1];
      }
      if (((int)local_2c < (int)uVar2) && ((int)uVar15 < (int)uVar3)) {
        lVar12 = (int)(0x1e0 - uVar15) * lVar5;
        uVar10 = (uint)lVar12;
        uVar9 = local_2c + uVar10;
        local_1a = (byte *)CONCAT22((((int)local_2c >> 0xf) + (int)((ulong)lVar12 >> 0x10) +
                                     (uint)CARRY2(local_2c,uVar10) +
                                    (uint)CARRY2(uVar9,*(uint *)&pSVar17->screenBits)) * 0x100 +
                                    *(int *)((int)&pSVar17->screenBits + 2),
                                    (byte *)(uVar9 + *(uint *)&pSVar17->screenBits));
        local_2e = pSVar17->celHeight[param_3];
LAB_1018_dfd8:
        do {
          while( true ) {
            iVar11 = local_2e + -1;
            if ((local_2e < 1) || ((int)uVar3 <= (int)uVar15)) {
              return 1;
            }
            local_1e = local_1e + pSVar17->scaleTable[0];
            bVar13 = (byte)(local_1e >> 0x18);
            uVar10 = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar13,bVar13),bVar13) >> 1 & 1U) != 0,
                                     (int)(CONCAT12((local_1e & 0x1000000) != 0,(int)(local_1e >> 8)
                                                   ) >> 1)) >> 1);
            local_2e = iVar11;
            if ((int)uVar15 < (int)uVar10) break;
            do {
              pbVar7 = local_e;
              if ((byte *)local_e == (byte *)0xffff) {
                local_e._2_2_ = local_e._2_2_ + 0x6c;
              }
              local_e = (byte *)CONCAT22(local_e._2_2_,(byte *)local_e + 1);
            } while (*pbVar7 != 0xff);
          }
          uVar15 = uVar10;
          if ((int)uVar3 < (int)uVar10) {
            uVar15 = uVar3;
          }
          uVar10 = -(int)lVar5;
          local_1a = (byte *)CONCAT22(local_1a._2_2_ +
                                      ((uint)CARRY2((uint)(byte *)local_1a,uVar10) -
                                      ((int)((ulong)lVar5 >> 0x10) + (uint)((int)lVar5 != 0))) *
                                      0x100,(byte *)local_1a + uVar10);
          local_a = local_1a;
          uVar10 = local_2c;
          local_12 = uVar4;
          do {
            do {
              pbVar7 = local_e;
              pbVar6 = (byte *)local_e;
              pbVar1 = (byte *)local_e + 1;
              if ((byte *)local_e == (byte *)0xffff) {
                local_e._2_2_ = local_e._2_2_ + 0x6c;
              }
              local_e = (byte *)CONCAT22(local_e._2_2_,pbVar1);
              pbVar8 = local_e;
              bVar13 = *pbVar7;
              local_6 = (ulong)bVar13 << 0x18;
              if (0x7f < bVar13) {
                if (bVar13 == 0xff) goto LAB_1018_dfd8;
                if (pbVar1 == (byte *)0xffff) {
                  local_e._2_2_ = local_e._2_2_ + 0x6c;
                }
                local_e = (byte *)CONCAT22(local_e._2_2_,pbVar6 + 2);
                local_6._0_3_ = (uint3)(bVar13 - 0x7f);
                local_6 = CONCAT13(*pbVar8,(uint3)local_6) & 0x7fffffff;
              }
              local_12 = local_12 + pSVar17->scaleTable[(int)local_6];
              bVar13 = (byte)(local_12 >> 0x18);
              local_26 = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar13,bVar13),bVar13) >> 1 & 1U) != 0,
                                         (int)(CONCAT12((local_12 & 0x1000000) != 0,
                                                        (int)(local_12 >> 8)) >> 1)) >> 1);
            } while ((int)local_26 <= (int)uVar10);
            if (local_6._3_1_ == 0) {
              uVar10 = local_26 - uVar10;
              local_a = (byte *)CONCAT22(local_a._2_2_ +
                                         (((int)uVar10 >> 0xf) +
                                         (uint)CARRY2((uint)(byte *)local_a,uVar10)) * 0x100,
                                         (byte *)local_a + uVar10);
            }
            else {
              uVar9 = local_26;
              if ((int)uVar2 < (int)local_26) {
                uVar9 = uVar2;
              }
              local_26 = uVar10;
              if (local_6._3_1_ < 0xf6) {
                if ((int)uVar10 < (int)uVar9) {
                  iVar11 = uVar9 - uVar10;
                  iVar16 = iVar11;
                  do {
                    pbVar7 = local_a;
                    if ((byte *)local_a == (byte *)0xffff) {
                      local_a._2_2_ = local_a._2_2_ + 0x6c;
                    }
                    local_a = (byte *)CONCAT22(local_a._2_2_,(byte *)local_a + 1);
                    *pbVar7 = local_6._3_1_;
                    iVar16 = iVar16 + -1;
                  } while (iVar16 != 0);
                  goto LAB_1018_e13e;
                }
              }
              else if ((int)uVar10 < (int)uVar9) {
                iVar11 = uVar9 - uVar10;
                iVar16 = iVar11;
                do {
                  *local_a = *(byte *)((int)pSVar17->w_2948 +
                                      CONCAT11(local_6._3_1_,*local_a) + -0x2a);
                  local_a = (byte *)CONCAT22(local_a._2_2_ +
                                             (-(uint)((byte *)0xfffe < (byte *)local_a) & 0x6c),
                                             (byte *)local_a + 1);
                  iVar16 = iVar16 + -1;
                } while (iVar16 != 0);
LAB_1018_e13e:
                local_26 = uVar10 + iVar11;
              }
            }
            uVar10 = local_26;
          } while ((int)local_26 < (int)uVar2);
          do {
            pbVar7 = local_e;
            if ((byte *)local_e == (byte *)0xffff) {
              local_e._2_2_ = local_e._2_2_ + 0x6c;
            }
            local_e = (byte *)CONCAT22(local_e._2_2_,(byte *)local_e + 1);
          } while (*pbVar7 != 0xff);
        } while( true );
      }
    }
    else if (pSVar17->celCompression[param_3] == 0x31) {
      uVar18 = sprite_DrawMMP1(stage,param_2,param_3);
      return uVar18;
    }
  }
  return 0xffff;
}



// ==== 1018:e1d8  sprite_DrawDispatchC ====

/* [sprite] third draw dispatcher with MMP1 branch (inferred) */

undefined2 __stdcall16far
sprite_DrawDispatchC(Stage *stage,uint *param_2,undefined2 param_3,int param_4)

{
  byte *pbVar1;
  uint uVar2;
  uint uVar3;
  long lVar4;
  byte *pbVar5;
  byte *pbVar6;
  byte *pbVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  long lVar11;
  byte bVar12;
  Stage *pSVar13;
  int iVar14;
  undefined2 uVar15;
  int local_24;
  uint local_22;
  uint local_1e;
  uint local_1c;
  uint local_1a;
  undefined4 local_12;
  undefined4 local_e;
  undefined4 local_a;
  
  uVar15 = (undefined2)((ulong)stage >> 0x10);
  pSVar13 = (Stage *)stage;
  if ((pSVar13->curCelPtr[param_4] != (void *)0x0) && (0 < pSVar13->scale[param_4])) {
    if (pSVar13->scale[param_4] < 0x400) {
      uVar15 = sprite_DrawDispatch(stage,(uint *)CONCAT22(param_3,param_2),param_4);
      return uVar15;
    }
    if (0x400 < pSVar13->scale[param_4]) {
      uVar15 = sprite_DrawDispatchB(stage,(uint *)CONCAT22(param_3,param_2),param_4);
      return uVar15;
    }
    if ((pSVar13->slotFlags[param_4] & 0x40) == 0) {
      uVar2 = *(uint *)((int)pSVar13->d_6a48 + param_4 * 4 + 2);
      bVar12 = (byte)(uVar2 >> 8);
      local_1c = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar12,bVar12),bVar12) >> 1 & 1U) != 0,
                                 (int)(CONCAT12((uVar2 & 0x100) != 0,
                                                CONCAT11((char)uVar2,
                                                         (char)((ulong)pSVar13->d_6a48[param_4] >> 8
                                                               ))) >> 1)) >> 1);
      lVar4 = pSVar13->screenPitch;
      uVar2 = param_2[2];
      uVar9 = param_2[3];
      uVar3 = *(uint *)(pSVar13->curCelPtr + param_4);
      local_e = (byte *)CONCAT22(*(uint *)((int)(pSVar13->curCelPtr + param_4) + 2) +
                                 (-(uint)(0xffd7 < uVar3) & 0x6c),(byte *)(uVar3 + 0x28));
      uVar3 = *(uint *)((int)(pSVar13->posY + param_4 + 0x68) + 2);
      bVar12 = (byte)(uVar3 >> 8);
      uVar3 = (uint)(CONCAT12((CONCAT11(-CARRY1(bVar12,bVar12),bVar12) >> 1 & 1U) != 0,
                              (int)(CONCAT12((uVar3 & 0x100) != 0,
                                             CONCAT11((char)uVar3,
                                                      (char)((ulong)pSVar13->posY[param_4 + 0x68] >>
                                                            8))) >> 1)) >> 1);
      local_1e = uVar3;
      if ((int)uVar3 < (int)*(uint *)CONCAT22(param_3,param_2)) {
        local_1e = *(uint *)CONCAT22(param_3,param_2);
      }
      uVar8 = local_1c;
      if ((int)local_1c < (int)param_2[1]) {
        uVar8 = param_2[1];
      }
      local_22 = pSVar13->celHeight[param_4] + local_1c;
      if ((int)uVar9 < (int)local_22) {
        local_22 = uVar9;
      }
      if (((int)local_1e < (int)uVar2) && ((int)uVar8 < (int)uVar9)) {
        for (; (int)local_1c < (int)uVar8; local_1c = local_1c + 1) {
          do {
            pbVar6 = local_e;
            if ((byte *)local_e == (byte *)0xffff) {
              local_e._2_2_ = local_e._2_2_ + 0x6c;
            }
            local_e = (byte *)CONCAT22(local_e._2_2_,(byte *)local_e + 1);
          } while (*pbVar6 != 0xff);
        }
        lVar11 = (int)(0x1e0 - uVar8) * lVar4;
        uVar9 = (uint)lVar11;
        uVar8 = local_1e + uVar9;
        local_12 = (byte *)CONCAT22((((int)local_1e >> 0xf) + (int)((ulong)lVar11 >> 0x10) +
                                     (uint)CARRY2(local_1e,uVar9) +
                                    (uint)CARRY2(uVar8,*(uint *)&pSVar13->screenBits)) * 0x100 +
                                    *(int *)((int)&pSVar13->screenBits + 2),
                                    (byte *)(uVar8 + *(uint *)&pSVar13->screenBits));
        if ((int)local_1c < (int)local_22) {
          local_24 = local_22 - local_1c;
          do {
            uVar9 = -(int)lVar4;
            local_12 = (byte *)CONCAT22(local_12._2_2_ +
                                        ((uint)CARRY2((uint)(byte *)local_12,uVar9) -
                                        ((int)((ulong)lVar4 >> 0x10) + (uint)((int)lVar4 != 0))) *
                                        0x100,(byte *)local_12 + uVar9);
            local_a = local_12;
            uVar9 = uVar3;
            local_1a = local_1e;
            do {
              do {
                pbVar6 = local_e;
                pbVar5 = (byte *)local_e;
                pbVar1 = (byte *)local_e + 1;
                if ((byte *)local_e == (byte *)0xffff) {
                  local_e._2_2_ = local_e._2_2_ + 0x6c;
                }
                local_e = (byte *)CONCAT22(local_e._2_2_,pbVar1);
                pbVar7 = local_e;
                bVar12 = *pbVar6;
                if (0x7f < bVar12) {
                  if (bVar12 == 0xff) goto LAB_1018_e539;
                  uVar9 = uVar9 + (bVar12 - 0x7f);
                  if (pbVar1 == (byte *)0xffff) {
                    local_e._2_2_ = local_e._2_2_ + 0x6c;
                  }
                  local_e = (byte *)CONCAT22(local_e._2_2_,pbVar5 + 2);
                  bVar12 = *pbVar7 & 0x7f;
                }
                uVar9 = uVar9 + 1;
              } while ((int)uVar9 <= (int)local_1a);
              if (bVar12 == 0) {
                local_1a = uVar9 - local_1a;
                local_a = (byte *)CONCAT22(local_a._2_2_ +
                                           (((int)local_1a >> 0xf) +
                                           (uint)CARRY2((uint)(byte *)local_a,local_1a)) * 0x100,
                                           (byte *)local_a + local_1a);
                local_1a = uVar9;
              }
              else {
                if ((int)uVar2 < (int)uVar9) {
                  uVar9 = uVar2;
                }
                if (bVar12 < 0xf6) {
                  if ((int)local_1a < (int)uVar9) {
                    iVar10 = uVar9 - local_1a;
                    iVar14 = iVar10;
                    do {
                      pbVar6 = local_a;
                      if ((byte *)local_a == (byte *)0xffff) {
                        local_a._2_2_ = local_a._2_2_ + 0x6c;
                      }
                      local_a = (byte *)CONCAT22(local_a._2_2_,(byte *)local_a + 1);
                      *pbVar6 = bVar12;
                      iVar14 = iVar14 + -1;
                    } while (iVar14 != 0);
                    goto LAB_1018_e4d1;
                  }
                }
                else if ((int)local_1a < (int)uVar9) {
                  iVar10 = uVar9 - local_1a;
                  iVar14 = iVar10;
                  do {
                    *local_a = pSVar13->effectRemap[CONCAT11(bVar12 + 10,*local_a)];
                    local_a = (byte *)CONCAT22(local_a._2_2_ +
                                               (-(uint)((byte *)0xfffe < (byte *)local_a) & 0x6c),
                                               (byte *)local_a + 1);
                    iVar14 = iVar14 + -1;
                  } while (iVar14 != 0);
LAB_1018_e4d1:
                  local_1a = local_1a + iVar10;
                }
              }
            } while ((int)local_1a < (int)uVar2);
            do {
              pbVar6 = local_e;
              if ((byte *)local_e == (byte *)0xffff) {
                local_e._2_2_ = local_e._2_2_ + 0x6c;
              }
              local_e = (byte *)CONCAT22(local_e._2_2_,(byte *)local_e + 1);
            } while (*pbVar6 != 0xff);
LAB_1018_e539:
            local_24 = local_24 + -1;
          } while (local_24 != 0);
        }
        return 1;
      }
    }
    else if (pSVar13->celCompression[param_4] == 0x31) {
      uVar15 = sprite_DrawMMP1Variant(stage,param_2,param_3,param_4);
      return uVar15;
    }
  }
  return 0xffff;
}



// ==== 1018:e554  FUN_1018_e554 ====

int __stdcall16far
FUN_1018_e554(undefined2 param_1,undefined2 param_2,int param_3,byte *param_4,int param_5)

{
  byte bVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined2 unaff_SS;
  int local_4;
  
  iVar3 = 0;
  local_4 = 0;
  if (param_5 == 0 && param_4 == (byte *)0x0) {
    local_4 = 0;
  }
  else {
    if (param_3 == 1) {
      iVar2 = 0xee;
    }
    else {
      iVar2 = 0x1b0;
    }
    do {
      bVar1 = *param_4;
      uVar4 = (uint)bVar1;
      if ((bVar1 < 0x20) || (0x7e < bVar1)) {
        if (uVar4 == 10) {
          if (local_4 < iVar3) {
            local_4 = iVar3;
          }
          iVar3 = 0;
        }
      }
      else {
        iVar5 = uVar4 * 2 + iVar2;
        iVar3 = iVar3 + (*(int *)(iVar5 + -0x3e) - *(int *)(iVar5 + -0x40));
      }
      param_4 = param_4 + 1;
    } while (uVar4 != 0);
    if (local_4 < iVar3) {
      local_4 = iVar3;
    }
  }
  return local_4;
}



// ==== 1018:e5dc  stage_DrawSlotClipped ====

/* [stage] IntersectRect then stage_BlitCel */

undefined2 __stdcall16far stage_DrawSlotClipped(Stage *stage,undefined4 param_2,int param_3)

{
  byte bVar1;
  byte *pbVar2;
  uint uVar3;
  int iVar4;
  Stage *pSVar5;
  int iVar6;
  byte *pbVar7;
  undefined2 uVar8;
  char *unaff_CS;
  uint *unaff_SS;
  undefined1 local_34 [8];
  uint local_2c [4];
  undefined1 local_24 [8];
  int local_1c;
  int local_1a;
  int local_18;
  int local_16;
  undefined4 local_14;
  int local_10;
  int local_e;
  undefined2 local_c;
  int local_a;
  int local_8;
  int local_6;
  int iStack_4;
  
  uVar8 = (undefined2)((ulong)stage >> 0x10);
  pSVar5 = (Stage *)stage;
  if (*(long *)(pSVar5->w_6f28 + param_3 * 2) != 0) {
    if (pSVar5->w_70c8[param_3] == 1) {
      local_18 = 0x66;
      local_e = 0xee;
      local_16 = DAT_1030_00ec;
    }
    else {
      local_18 = 0x67;
      local_e = 0x1b0;
      local_16 = DAT_1030_01ae;
    }
    local_c = 0x1030;
    if (pSVar5->celDib[local_18] != (void *)0x0) {
      local_1c = pSVar5->drawOrder[param_3 * 4 + 0x3a8];
      local_1a = -(local_1c - pSVar5->drawOrder[param_3 * 4 + 0x3aa]);
      local_10 = pSVar5->drawOrder[param_3 * 4 + 0x3a9];
      local_14 = *(byte **)(pSVar5->w_6f28 + param_3 * 2);
      do {
        local_a = local_1c;
        if (((*(byte *)(pSVar5->w_7338 + param_3) & 8) != 0) ||
           ((*(byte *)(pSVar5->w_7338 + param_3) & 2) != 0)) {
          local_8 = 0;
          pbVar7 = (byte *)local_14;
          do {
            bVar1 = *pbVar7;
            uVar3 = (uint)bVar1;
            if ((0x1f < bVar1) && (bVar1 < 0x7f)) {
              iVar6 = uVar3 * 2 + local_e;
              local_8 = local_8 + (*(int *)(iVar6 + -0x3e) - *(int *)(iVar6 + -0x40));
            }
          } while ((uVar3 != 0) && (pbVar7 = pbVar7 + 1, uVar3 != 10));
          if ((*(byte *)(pSVar5->w_7338 + param_3) & 8) == 0) {
            local_a = (local_1a - local_8) / 2;
          }
          else {
            local_a = local_1a - local_8;
          }
          local_a = local_1c + local_a;
        }
        iVar6 = local_a;
        do {
          pbVar2 = local_14;
          local_14 = (byte *)CONCAT22(local_14._2_2_,(byte *)local_14 + 1);
          bVar1 = *pbVar2;
          uVar3 = (uint)bVar1;
          if ((0x1f < bVar1) && (bVar1 < 0x7f)) {
            iVar4 = uVar3 * 2 + local_e;
            local_6 = *(int *)(iVar4 + -0x40);
            iStack_4 = -(local_6 - *(int *)(iVar4 + -0x3e));
            iVar4 = local_16 + local_10;
            SETRECT(unaff_CS,iVar4,iStack_4 + iVar6,local_10,iVar6,local_34);
            SETRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar4,iStack_4 + iVar6,
                    local_10,iVar6 - local_6,local_24);
            unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
            iVar4 = INTERSECTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,param_2,
                                  local_34,unaff_SS,local_2c);
            if (iVar4 != 0) {
              COPYRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_24,unaff_SS,
                       pSVar5->drawOrder + local_18 * 4 + 0x68);
              unaff_CS = (char *)0x1018;
              stage_BlitCel(stage,local_2c,unaff_SS,local_18);
            }
            iVar6 = iStack_4 + iVar6;
          }
        } while ((uVar3 != 0) && (uVar3 != 10));
        local_10 = local_10 + local_16;
      } while (uVar3 != 0);
      return 1;
    }
  }
  return 0xffff;
}



// ==== 1018:e7f6  stage_DrawSlot ====

/* [stage] per drawOrder entry in FrameUpdate */

undefined2 __stdcall16far stage_DrawSlot(Stage *stage,int param_2)

{
  int iVar1;
  Stage *pSVar2;
  undefined2 uVar3;
  undefined2 unaff_CS;
  char *pcVar4;
  uint *unaff_SS;
  uint local_c [4];
  undefined2 local_4;
  
  uVar3 = (undefined2)((ulong)stage >> 0x10);
  pSVar2 = (Stage *)stage;
  if (pSVar2->initialized == 0) {
    return 0;
  }
  local_4 = 0xffff;
  if ((pSVar2->slotFlags[param_2] & 0x10) == 0) {
    return 0xffff;
  }
  if (((pSVar2->slotFlags[param_2] & 1) == 0) || ((pSVar2->slotFlags[param_2] & 8) == 0))
  goto LAB_1018_e911;
  pcVar4 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
  iVar1 = INTERSECTRECT(unaff_CS,pSVar2->drawOrder + param_2 * 4 + 0x68,uVar3,
                        pSVar2->dirtyRect + param_2 * 4 + 0x3f30,uVar3,local_c);
  if (iVar1 != 0) {
    if (pSVar2->celDib[param_2] == (void *)0x0) {
      if (pSVar2->curCelPtr[param_2] == (void *)0x0) goto LAB_1018_e8ba;
      local_4 = sprite_DrawDispatchC(stage,local_c,unaff_SS,param_2);
    }
    else {
      local_4 = stage_BlitCel(stage,local_c,unaff_SS,param_2);
    }
    pcVar4 = (char *)0x1018;
  }
LAB_1018_e8ba:
  if ((((*(byte *)(pSVar2->w_7338 + param_2) & 1) != 0) &&
      (*(long *)(pSVar2->w_6f28 + param_2 * 2) != 0)) &&
     (iVar1 = INTERSECTRECT(pcVar4,pSVar2->drawOrder + param_2 * 4 + 0x3a8,uVar3,
                            pSVar2->dirtyRect + param_2 * 4 + 0x3f30,uVar3,local_c), iVar1 != 0)) {
    local_4 = stage_DrawSlotClipped(stage,(uint *)CONCAT22(unaff_SS,local_c),param_2);
  }
LAB_1018_e911:
  pSVar2->slotFlags[param_2] = pSVar2->slotFlags[param_2] & 0xffef;
  return local_4;
}



// ==== 1018:e934  stage_PresentToWindow ====

/* [stage] clip regions + DrawDibDraw */

void __stdcall16far stage_PresentToWindow(Stage *stage)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 unaff_CS;
  short sVar5;
  short sVar6;
  short sVar7;
  undefined4 local_12;
  undefined1 local_a [8];
  
  if (((Stage *)stage)->initialized != 0) {
    if (((Stage *)stage)->f_0506 == 0) {
      ((Stage *)stage)->f_0508 = 1;
      ((Stage *)stage)->f_04fc = 1;
      (&((Stage *)stage)->f_04f4)[0] = 1;
      (&((Stage *)stage)->f_04f4)[1] = 1;
      ((Stage *)stage)->f_0506 = 1;
    }
    if (((Stage *)stage)->f_0508 == 0) {
      COPYRECT(unaff_CS,&((Stage *)stage)->f_0438,stage._2_2_,local_a);
    }
    else {
      ((Stage *)stage)->f_0508 = 0;
      COPYRECT(unaff_CS,&((Stage *)stage)->f_0440,stage._2_2_,local_a);
      SETRECTRGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,((Stage *)stage)->f_0446,
                 ((Stage *)stage)->f_0444,((Stage *)stage)->f_0442,((Stage *)stage)->f_0440);
    }
    OFFSETRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,((Stage *)stage)->f_0466,
               ((Stage *)stage)->f_0464,local_a);
    COMBINERGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,5,0);
    uVar1 = *(undefined4 *)((int)(void *)((Stage *)stage)->palette + 0x14);
    uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
    iVar2 = (int)uVar1;
    if (*(int *)(iVar2 + 0x26) != 0) {
      SETRECTRGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                 *(undefined2 *)(iVar2 + 0x2e),*(undefined2 *)(iVar2 + 0x2c),
                 *(undefined2 *)(iVar2 + 0x2a),*(undefined2 *)(iVar2 + 0x28));
      COMBINERGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,4,
                 (int)*(undefined4 *)&((Stage *)stage)->clipRight,
                 (int)((ulong)*(undefined4 *)&((Stage *)stage)->clipRight >> 0x10));
    }
    sVar7 = ((Stage *)stage)->clipBottom;
    OFFSETRGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,((Stage *)stage)->f_0466,
              ((Stage *)stage)->f_0464);
    sVar6 = ((Stage *)stage)->f_042e;
    SELECTCLIPRGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                  ((Stage *)stage)->clipBottom);
    uVar3 = 0xc;
    if (((Stage *)stage)->f_04f4 != 0) {
      uVar3 = 8;
    }
    if (((Stage *)stage)->f_04f6 != 0) {
      uVar3 = uVar3 & 0xfff7;
    }
    if (((Stage *)stage)->f_04fc != 0) {
      uVar3 = uVar3 & 0xfff7;
      sVar5 = ((Stage *)stage)->clipLeft;
      local_12 = (undefined1 *)CONCAT22(stage._2_2_,&((Stage *)stage)->field_0x1522);
      SETPALETTEENTRIES((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                        &((Stage *)stage)->field_0x1522,stage._2_2_,0xf5,1);
      Ordinal_111((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_12,0xf5,1,
                  ((Stage *)stage)->clipTop,sVar5,sVar6,sVar7);
    }
    Ordinal_106((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar3,0x28001e0,0,
                ((Stage *)stage)->screenBits,stage,0x28001e0,((Stage *)stage)->f_0466,
                ((Stage *)stage)->f_0464,((Stage *)stage)->f_042e,((Stage *)stage)->clipTop);
    if ((((((Stage *)stage)->f_04f6 != 0) || (((Stage *)stage)->f_04f4 != 0)) ||
        (((Stage *)stage)->f_04fc != 0)) ||
       ((((Stage *)stage)->f_04fa != 0 || (((Stage *)stage)->f_04fe != 0)))) {
      Ordinal_112((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,
                  ((Stage *)stage)->f_042e,((Stage *)stage)->clipTop);
      ((Stage *)stage)->f_04f4 = 0;
      ((Stage *)stage)->f_04f6 = 0;
      ((Stage *)stage)->f_04fe = 0;
      ((Stage *)stage)->f_04fa = 0;
      ((Stage *)stage)->f_04fc = 0;
    }
    SELECTCLIPRGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
  }
  return;
}



// ==== 1018:eb64  anim_ApplyScale ====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* [anim] x87 scale math (inferred) */

undefined2 __stdcall16far anim_ApplyScale(Stage *stage,int param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 extraout_DX;
  Stage *pSVar3;
  short *psVar4;
  undefined2 uVar5;
  
  uVar5 = (undefined2)((ulong)stage >> 0x10);
  pSVar3 = (Stage *)stage;
  if (pSVar3->initialized == 0) {
    return 0;
  }
  if ((*(byte *)((int)pSVar3->slotFlags + param_2 * 2 + 1) & 0x10) == 0) {
    psVar4 = pSVar3->dirtyRect + param_2 * 2 + -0x224;
    *(long *)(psVar4 + 0x32b4) = pSVar3->d_5528[param_2] << 10;
    *(long *)(psVar4 + 0x3384) = pSVar3->d_56c8[param_2] << 10;
    uVar1 = (undefined2)pSVar3->d_56c8[param_2 + 0x68];
    uVar2 = *(undefined2 *)((int)pSVar3->d_56c8 + param_2 * 4 + 0x1a2);
  }
  else {
    if (pSVar3->f_04cc == 0) {
      uVar1 = uVar5;
      if (pSVar3->f_04ce != 0) {
        crt_fp_thunk_a();
        uVar1 = extraout_DX;
      }
      uVar2 = _ftol();
      *(undefined2 *)(pSVar3->posX + param_2) = uVar2;
      *(undefined2 *)((int)pSVar3->posX + param_2 * 4 + 2) = uVar1;
      uVar2 = _ftol();
      *(undefined2 *)(pSVar3->posY + param_2) = uVar2;
      *(undefined2 *)((int)pSVar3->posY + param_2 * 4 + 2) = uVar1;
      uVar2 = _ftol();
      *(undefined2 *)(pSVar3->scale + param_2) = uVar2;
      *(undefined2 *)((int)pSVar3->scale + param_2 * 4 + 2) = uVar1;
      return 1;
    }
    psVar4 = pSVar3->dirtyRect + param_2 * 2 + -0x224;
    *(long *)(psVar4 + 0x32b4) = pSVar3->d_5528[param_2] << 10;
    *(long *)(psVar4 + 0x3384) = pSVar3->d_56c8[param_2] << 10;
    uVar2 = psVar4[0x3385];
    uVar1 = _ftol();
  }
  psVar4[0x35f4] = uVar1;
  psVar4[0x35f5] = uVar2;
  return 1;
}


