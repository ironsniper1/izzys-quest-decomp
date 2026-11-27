// Decompiled by Ghidra from IZZY.EXE, block Code2

// ==== 1008:0000  app_CheckMemory ====

/* WARNING: Stack frame is not setup normally: Input value of stackpointer is not used */
/* [app] MemManInfo */

void app_CheckMemory(void)

{
  char cVar1;
  char *in_EAX;
  char *pcVar2;
  undefined4 in_EDX;
  char in_BL;
  long in_ESP;
  undefined4 in_EBP;
  long in_ESI;
  undefined4 in_EDI;
  undefined2 unaff_CS;
  
                    /* Segment:    2
                       Offset:     0000b600
                       Length:     ef7c
                       Min Alloc:  ef7c
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  *(undefined4 *)(in_ESP + -4) = in_EBP;
  *(undefined4 *)(in_ESP + -0xe0) = in_EDI;
  *(long *)(in_ESP + -0xe4) = in_ESI;
  *(undefined4 *)(in_ESI + -2) = 0xc7660027;
  LOCK();
  in_EAX[-1] = in_BL;
  UNLOCK();
  cVar1 = (char)in_EAX - *in_EAX;
  pcVar2 = (char *)CONCAT31((int3)((ulong)in_EAX >> 8),cVar1);
  *pcVar2 = *pcVar2 + cVar1;
  *(undefined2 *)(in_ESP + -0xe8) = unaff_CS;
  *(undefined4 *)(in_ESP + -0xec) = 0x10080021;
  MEMMANINFO();
                    /* WARNING: Could not recover jumptable at 0x10080023. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)CONCAT22((int)((ulong)in_EDX >> 0x10),(undefined4 *)CONCAT11(100,(char)in_EDX)))();
  return;
}



// ==== 1008:0328  ?MENUPROC@@ZCJIIIJ@Z ====

void __stdcall16far _MENUPROC__ZCJIIIJ_Z(undefined2 param_1,undefined4 param_2,int param_3)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  char *unaff_CS;
  undefined2 unaff_SS;
  undefined1 local_e [4];
  int local_a;
  int local_8;
  undefined2 local_6;
  int local_4;
  
  uVar2 = (undefined2)((ulong)DAT_1030_001c >> 0x10);
  if (param_3 == 8) {
    *(undefined2 *)((undefined4 *)DAT_1030_001c + 7) = 0;
    uVar2 = DAT_1030_0022;
    SHOWWINDOW(unaff_CS,0);
    UPDATEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,DAT_1030_0022,uVar2);
    if (DAT_1030_001c != (undefined4 *)0x0) {
      GETCURSORPOS((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,&local_6);
      if (local_4 < 0x1a) {
        local_4 = 0x1a;
      }
      puVar1 = (undefined2 *)((int)*DAT_1030_001c + 0x14);
      (*(code *)*puVar1)((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                         (undefined4 *)DAT_1030_001c,(int)((ulong)DAT_1030_001c >> 0x10),local_4,
                         local_6);
    }
    return;
  }
  if (param_3 == 0x85) {
    uVar2 = GETDC();
    GETWINDOWRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_e,unaff_SS);
    local_8 = local_8 + 1;
    local_a = local_a + 1;
    GETSTOCKOBJECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,4,local_e);
    FILLRECT();
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    RELEASEDC((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar2);
  }
  else if (param_3 == 0x111) {
    *(undefined2 *)((undefined4 *)DAT_1030_001c + 7) = 0;
    *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x1e) = 0;
    uVar2 = DAT_1030_0022;
    SHOWWINDOW(unaff_CS,0);
    UPDATEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,DAT_1030_0022,uVar2);
    SETACTIVEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,DAT_1030_0020);
    SETFOCUS((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,DAT_1030_0020);
    UPDATEWINDOW();
    POSTMESSAGE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,param_1,param_2,0x111);
    return;
  }
  DEFWINDOWPROC(unaff_CS,param_1,param_2);
  return;
}



// ==== 1008:0446  ?MAINWNDPROC@@ZCJIIIJ@Z ====

/* WARNING: Restarted to delay deadcode elimination for space: ram */

ulong __stdcall16far
_MAINWNDPROC__ZCJIIIJ_Z
          (undefined2 param_1,undefined2 param_2,undefined4 *param_3,undefined4 param_4)

{
  char *pcVar1;
  char *pcVar2;
  undefined4 *puVar3;
  Stage *pSVar4;
  undefined2 *puVar5;
  bool bVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  int iVar10;
  uint uVar11;
  uint uVar12;
  undefined4 *puVar13;
  undefined2 unaff_DI;
  char *pcVar14;
  char *pcVar15;
  undefined2 uVar16;
  char *pcVar17;
  undefined4 *unaff_SS;
  undefined4 uVar18;
  undefined4 *puVar19;
  undefined1 auStack_1c0 [2];
  undefined4 local_1be [16];
  undefined4 local_17e;
  undefined4 *local_17a;
  undefined2 local_176;
  undefined2 local_174;
  undefined2 local_166;
  undefined4 *local_164;
  undefined2 local_162;
  undefined2 local_160;
  undefined2 local_152;
  undefined2 local_150;
  undefined2 local_14e;
  undefined2 local_14c;
  undefined4 local_136;
  undefined4 *local_132;
  undefined2 local_12e;
  undefined2 local_12c;
  undefined2 local_11e;
  undefined4 *local_11c;
  undefined2 local_11a;
  undefined2 local_118;
  undefined2 local_10a;
  undefined2 local_108;
  undefined2 local_106;
  undefined2 local_104;
  undefined2 local_ee;
  undefined2 local_ec;
  undefined4 *local_ea;
  undefined2 local_e6;
  undefined2 local_e4;
  undefined2 local_d6;
  undefined4 *local_d4;
  undefined2 local_d2;
  undefined2 local_d0;
  undefined2 local_c2;
  undefined2 local_c0;
  undefined2 local_be;
  undefined2 local_bc;
  undefined2 local_a6;
  undefined2 local_a4;
  undefined4 *local_a2;
  undefined2 local_9e;
  undefined2 local_9c;
  undefined2 local_8e;
  undefined4 *local_8c;
  undefined2 local_8a;
  undefined2 local_88;
  undefined2 local_7a;
  undefined2 local_78;
  undefined2 local_76;
  undefined2 local_74;
  undefined1 local_5e [4];
  undefined4 uStack_5a;
  int local_56 [17];
  undefined4 local_34;
  undefined4 uStack_30;
  int aiStack_2c [16];
  undefined1 local_c [6];
  undefined4 local_6;
  
  puVar13 = (undefined4 *)0x1030;
  lib_ios_1000_2060(local_5e,unaff_SS,1);
  puVar19 = (undefined4 *)0x1000;
  pcVar17 = (char *)0x1000;
  lib_ios_1000_24ca(&local_34,unaff_SS,1);
  if ((uint)param_4 != 0x111) {
    if ((uint)param_4 < 0x112) {
      if ((uint)param_4 == 8) {
        if (((DAT_1030_001c != (undefined4 *)0x0) &&
            (*(int *)((int)(undefined4 *)DAT_1030_001c + 0x1a) != 0)) && (param_3 != DAT_1030_0022))
        {
          uVar8 = GETDC(0x1000,DAT_1030_0020);
          *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x1a) = 0;
          pSVar4 = ((Game *)DAT_1030_0018)->stage;
          stage_ClearFlag506((Stage *)pSVar4,(int)((ulong)pSVar4 >> 0x10));
          uVar9 = (undefined2)((ulong)DAT_1030_001c >> 0x10);
          puVar19 = (undefined4 *)DAT_1030_001c;
          puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0x14);
          (*(code *)*puVar5)(0x1008,puVar19,uVar9,*(undefined2 *)((int)puVar19 + 0x32),
                             *(undefined2 *)(puVar19 + 0xc));
          pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
          puVar19 = DAT_1030_0020;
          RELEASEDC(0x1008,uVar8);
          if (DAT_1030_0018 != (Game *)0x0) {
            pcVar17 = (char *)0x1008;
            game_Pause(DAT_1030_0018,puVar19);
          }
          puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0xb4);
          (*(code *)*puVar5)(pcVar17,(undefined4 *)DAT_1030_001c,(int)((ulong)DAT_1030_001c >> 0x10)
                            );
          puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0x10);
          (*(code *)*puVar5)(pcVar17,(undefined4 *)DAT_1030_001c,(int)((ulong)DAT_1030_001c >> 0x10)
                            );
        }
        uVar9 = 0;
        uVar8 = LOADCURSOR(pcVar17,0x7f00,0);
        SETCURSOR((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar8,uVar9);
      }
      else if ((uint)param_4 < 9) {
        if ((uint)param_4 != 7) {
          if ((uint)param_4 < 8) {
            if ((char)param_4 == '\x01') {
              iVar7 = app_InitInstance(param_4._2_2_);
              local_6 = (ulong)iVar7;
              goto LAB_1008_04fc;
            }
            if ((char)param_4 == '\x02') {
              if (DAT_1030_001c != (undefined4 *)0x0) {
                local_6 = CONCAT22(DAT_1030_001c._2_2_,(undefined2)local_6);
                if (DAT_1030_001c._2_2_ != 0 || (undefined4 *)DAT_1030_001c != (undefined4 *)0x0) {
                  (*(code *)*(undefined2 *)(undefined2 *)*DAT_1030_001c)
                            (0x1000,(undefined4 *)DAT_1030_001c,DAT_1030_001c._2_2_,1);
                }
                DAT_1030_001c = (undefined4 *)0x0;
              }
              if (DAT_1030_0018 != (Game *)0x0) {
                local_6 = CONCAT22(DAT_1030_0018._2_2_,(undefined2)local_6);
                if (DAT_1030_0018._2_2_ != 0 || (Game *)DAT_1030_0018 != (Game *)0x0) {
                  puVar5 = (undefined2 *)DAT_1030_0018->vtable;
                  (*(code *)*puVar5)(0x1000,(Game *)DAT_1030_0018,DAT_1030_0018._2_2_);
                }
                DAT_1030_0018 = (Game *)0x0;
              }
              if (DAT_1030_162a != 0) {
                pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
                KILLTIMER(0x1000,5);
              }
              pcVar14 = pcVar17;
              if (DAT_1030_1a2e != 0) {
                pcVar14 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
                DELETEOBJECT(pcVar17);
              }
              uVar8 = LOADCURSOR(pcVar14,0x7f00,0);
              SETCURSOR((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar8);
              if (DAT_1030_0028 != 0) {
                DESTROYWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,DAT_1030_0028
                             );
                DAT_1030_0028 = 0;
              }
              POSTQUITMESSAGE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
              goto LAB_1008_16ff;
            }
          }
switchD_1008_0ad1_caseD_66:
          goto LAB_1008_0af5;
        }
        if ((DAT_1030_001c != (undefined4 *)0x0) &&
           (*(int *)((int)(undefined4 *)DAT_1030_001c + 0x1a) == 0)) {
          if ((*(int *)((int)(undefined4 *)DAT_1030_001c + 0x26) != 0) ||
             ((*(int *)((undefined4 *)DAT_1030_001c + 0xd) != 0 ||
              (*(int *)((undefined4 *)DAT_1030_001c + 0x15) != 0)))) {
            uVar9 = GETDC(0x1000,DAT_1030_0020);
            uVar8 = uVar9;
            SELECTPALETTE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,DAT_1030_1a2e);
            REALIZEPALETTE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar9,uVar8);
            puVar19 = DAT_1030_0020;
            RELEASEDC((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar9);
          }
          if (DAT_1030_0018._2_2_ != 0 || (Game *)DAT_1030_0018 != (Game *)0x0) {
            uVar8 = (undefined2)((ulong)DAT_1030_001c >> 0x10);
            puVar13 = (undefined4 *)DAT_1030_001c;
            if ((*(int *)(puVar13 + 0x15) == 0 && *(int *)(puVar13 + 0xd) == 0) &&
               (*(int *)((int)puVar13 + 0x56) == 0)) {
              timer_Resume((Game *)DAT_1030_0018,DAT_1030_0018._2_2_);
            }
          }
          pSVar4 = ((Game *)DAT_1030_0018)->stage;
          pcVar17 = (char *)0x1008;
          stage_ClearFlag506((Stage *)pSVar4,(int)((ulong)pSVar4 >> 0x10));
          *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x1a) = 1;
          puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0x10);
          (*(code *)*puVar5)(0x1008,(undefined4 *)DAT_1030_001c,(int)((ulong)DAT_1030_001c >> 0x10),
                             puVar19);
          puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0xb8);
          (*(code *)*puVar5)(0x1008,(undefined4 *)DAT_1030_001c,(int)((ulong)DAT_1030_001c >> 0x10))
          ;
LAB_1008_06a4:
          *(undefined2 *)((undefined4 *)DAT_1030_001c + 9) = 0;
LAB_1008_06ae:
          iVar7 = (int)((ulong)DAT_1030_001c >> 0x10);
          param_1 = *(undefined2 *)((undefined4 *)DAT_1030_001c + 0xc);
          param_2 = *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x32);
LAB_1008_06ba:
          puVar5 = (undefined2 *)((int)*(undefined4 *)DAT_1030_001c + 0x14);
          (*(code *)*puVar5)(pcVar17,(undefined4 *)DAT_1030_001c,iVar7,param_2,param_1);
        }
      }
      else if ((uint)param_4 == 0xf) {
        if (DAT_1030_001c != (undefined4 *)0x0) {
          puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0x10);
          (*(code *)*puVar5)(0x1000,(undefined4 *)DAT_1030_001c,DAT_1030_001c._2_2_);
        }
      }
      else if ((uint)param_4 == 0x10) {
        if (DAT_1030_002c != 0) {
LAB_1008_0787:
          if (DAT_1030_0022 != (undefined4 *)0x0) {
            pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
            DESTROYWINDOW(0x1000,DAT_1030_0022);
            DAT_1030_0022 = (undefined4 *)0x0;
            *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x16) = 0;
          }
          param_4._2_2_ = DAT_1030_0020;
          goto LAB_1008_07a8;
        }
        puVar19 = DAT_1030_0020;
        uVar18 = app_LoadString((Game *)DAT_1030_0018,(int)((ulong)DAT_1030_0018 >> 0x10),0x1b59);
        pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        iVar7 = MESSAGEBOX(0x1008,0x34,0x3606,0x1008,uVar18);
        if (iVar7 == 6) {
          puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0xb0);
          (*(code *)*puVar5)((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                             (undefined4 *)DAT_1030_001c,(int)((ulong)DAT_1030_001c >> 0x10),puVar19
                            );
          if (DAT_1030_00e6 != 0) {
            if (*(int *)((int)(undefined4 *)DAT_1030_001c + 0x192) != 0) {
              puVar19 = DAT_1030_0020;
              uVar18 = app_LoadString((Game *)DAT_1030_0018,(int)((ulong)DAT_1030_0018 >> 0x10),
                                      0x1b5a);
              pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
              iVar7 = MESSAGEBOX(0x1008,0x24,(int)((ulong)uVar18 >> 0x10),puVar19,uVar18);
              if (iVar7 == 6) {
                do {
                  local_6 = CONCAT22(1,(undefined2)local_6);
                  _chdrive(DAT_1030_00e8);
                  _chdir(0x1000,(undefined2 *)&DAT_1030_15a6,0x1030);
                  DAT_1030_0062._0_1_ = 0;
                  puVar19 = (undefined4 *)&local_a6;
                  for (iVar7 = 0x12; iVar7 != 0; iVar7 = iVar7 + -1) {
                    puVar3 = puVar19;
                    puVar19 = puVar19 + 1;
                    *puVar3 = 0;
                  }
                  local_a6 = 0x48;
                  local_a4 = 0;
                  local_a2 = DAT_1030_0020;
                  local_9e = 0x387e;
                  local_9c = 0x1008;
                  local_8e = 0x62;
                  local_8a = 0x84;
                  local_88 = 0;
                  local_7a = 0x38b6;
                  local_78 = 0x1008;
                  local_76 = 2;
                  local_74 = 0;
                  pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
                  local_8c = puVar13;
                  uVar18 = GETSAVEFILENAME(0x1000);
                  iVar7 = (int)((ulong)uVar18 >> 0x10);
                  if ((int)uVar18 == 0) {
                    bVar6 = false;
                  }
                  else {
                    pcVar17 = (char *)0x1000;
                    iVar10 = lib_crt_1000_08ce(0x62,0x1030);
                    if (iVar7 == 0 && iVar10 == 0) {
                      pcVar14 = (char *)0x38da;
                      uVar11 = 0xffff;
                      do {
                        if (uVar11 == 0) break;
                        uVar11 = uVar11 - 1;
                        pcVar1 = pcVar14;
                        pcVar14 = pcVar14 + 1;
                      } while (*pcVar1 != '\0');
                      uVar11 = ~uVar11;
                      pcVar14 = pcVar14 + -uVar11;
                      pcVar15 = (char *)&DAT_1030_0062;
                      iVar7 = -1;
                      do {
                        if (iVar7 == 0) break;
                        iVar7 = iVar7 + -1;
                        pcVar1 = pcVar15;
                        pcVar15 = pcVar15 + 1;
                      } while (*pcVar1 != '\0');
                      pcVar15 = pcVar15 + -1;
                      for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
                        pcVar2 = pcVar15;
                        pcVar15 = pcVar15 + 2;
                        pcVar1 = pcVar14;
                        pcVar14 = pcVar14 + 2;
                        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
                      }
                      for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
                        pcVar2 = pcVar15;
                        pcVar15 = pcVar15 + 1;
                        pcVar1 = pcVar14;
                        pcVar14 = pcVar14 + 1;
                        *pcVar2 = *pcVar1;
                      }
                    }
                    bVar6 = true;
                  }
                  if (bVar6) {
                    lib_ios_1000_2868(&local_34,unaff_SS,DAT_1030_0bd8,0x82,0x62);
                    uVar18 = *(undefined4 *)((int)aiStack_2c + *(int *)((int)local_34 + 2) + -4);
                    uVar8 = (undefined2)((ulong)DAT_1030_0018 >> 0x10);
                    if (*(int *)((int)uVar18 + 0x2a) == -1) {
                      uVar18 = app_LoadString((Game *)DAT_1030_0018,uVar8,0x1b63);
                      pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
                      MESSAGEBOX(0x1008,0x30,uVar18,uVar18);
                    }
                    else {
                      vet_SaveGame(((Game *)DAT_1030_0018)->vm,
                                   (undefined4 *)CONCAT22(unaff_SS,&local_34));
                      puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0xcc);
                      (*(code *)*puVar5)(0x1018,(undefined4 *)DAT_1030_001c,
                                         (int)((ulong)DAT_1030_001c >> 0x10),&local_34);
                      if (*(int *)((int)aiStack_2c + *(int *)((int)local_34 + 2)) != 0) {
                        puVar19 = param_4._2_2_;
                        uVar18 = app_LoadString((Game *)DAT_1030_0018,
                                                (int)((ulong)DAT_1030_0018 >> 0x10),0x1b62);
                        iVar7 = MESSAGEBOX(0x1008,5,(int)((ulong)uVar18 >> 0x10),puVar19,uVar18);
                        if (iVar7 == 4) {
                          local_6 = local_6 & 0xffff;
                        }
                      }
                      pcVar17 = (char *)0x1000;
                      lib_ios_1000_28e0(&local_34,unaff_SS);
                    }
                  }
                } while (local_6._2_2_ == 0);
                *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x192) = 0;
              }
            }
            puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0xd8);
            (*(code *)*puVar5)(pcVar17,(undefined4 *)DAT_1030_001c,
                               (int)((ulong)DAT_1030_001c >> 0x10));
          }
          lib_crt_1000_7ff0(DAT_1030_1a32,local_c);
          uVar9 = 0x1008;
          WRITEPRIVATEPROFILESTRING(0x1000,0x38e0,0x1008,local_c,unaff_SS,0x38ea,0x1008,0x38f2);
          lib_crt_1000_7ff0(DAT_1030_1a34,local_c);
          uVar8 = 0x1008;
          WRITEPRIVATEPROFILESTRING(0x1000,0x38e0,0x1008,local_c,unaff_SS,0x38fa,0x1008,0x38f2);
          if (DAT_1030_00e6 == 0) {
            if (DAT_1030_0022 != (undefined4 *)0x0) {
              DESTROYWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,DAT_1030_0022,
                            uVar8,uVar9);
              DAT_1030_0022 = (undefined4 *)0x0;
              *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x16) = 0;
            }
            DESTROYWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,DAT_1030_0020);
          }
          DAT_1030_002c = 1;
        }
      }
      else if ((uint)param_4 == 0x20) {
        if (DAT_1030_001c != (undefined4 *)0x0) {
          if (param_3 == DAT_1030_0020) goto LAB_1008_06a4;
          *(undefined2 *)((undefined4 *)DAT_1030_001c + 9) = 1;
          goto LAB_1008_06ae;
        }
      }
      else {
        if ((uint)param_4 != 0x102) goto switchD_1008_0ad1_caseD_66;
        app_RunDialog(param_3);
        if (DAT_1030_001c != (undefined4 *)0x0) {
          *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x5a) = 0;
        }
      }
    }
    else if ((uint)param_4 == 0x311) {
      if (param_3 != DAT_1030_0020) {
        uVar8 = GETDC(0x1000,DAT_1030_0020);
        if (DAT_1030_002a != 0) {
          uVar9 = uVar8;
          SELECTPALETTE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,DAT_1030_1a2e);
          REALIZEPALETTE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar8,uVar9);
          POSTMESSAGE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0,0,0x15);
        }
        RELEASEDC((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar8);
        INVALIDATERECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0,0,DAT_1030_0020)
        ;
      }
    }
    else if ((uint)param_4 < 0x312) {
      if ((uint)param_4 == 0x112) {
        if (param_3 == (undefined4 *)0xf140) {
          local_6 = 1;
          ofstream_vbase_dtor((int)&uStack_30 + 2,unaff_SS);
          ios_dtor((int)&uStack_30 + 2,unaff_SS);
          ifstream_vbase_dtor(local_56,unaff_SS);
          ios_dtor(local_56,unaff_SS);
          uVar11 = 1;
          goto LAB_1008_1731;
        }
LAB_1008_0af5:
        local_6 = DEFWINDOWPROC(pcVar17,param_1,param_2,param_3,(uint)param_4);
LAB_1008_04fc:
        ofstream_vbase_dtor((int)&uStack_30 + 2,unaff_SS);
        ios_dtor((int)&uStack_30 + 2,unaff_SS);
        ifstream_vbase_dtor(local_56,unaff_SS);
        ios_dtor(local_56,unaff_SS);
        return local_6;
      }
      if ((uint)param_4 != 0x113) {
        if ((uint)param_4 == 0x200) {
          if ((DAT_1030_00e6 != 0) && (DAT_1030_001c != (undefined4 *)0x0)) {
            iVar7 = DAT_1030_001c._2_2_;
            goto LAB_1008_06ba;
          }
        }
        else {
          if ((uint)param_4 != 0x201) goto switchD_1008_0ad1_caseD_66;
          if ((DAT_1030_00e6 != 0) && (DAT_1030_001c != (undefined4 *)0x0)) {
            puVar5 = (undefined2 *)((int)*DAT_1030_001c + 4);
            (*(code *)*puVar5)(0x1000,(undefined4 *)DAT_1030_001c,DAT_1030_001c._2_2_,param_2,
                               param_1);
          }
        }
      }
    }
    else if ((uint)param_4 == 0x3b9) {
      if (DAT_1030_001c != (undefined4 *)0x0) {
        puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0xa8);
        (*(code *)*puVar5)(0x1000,(undefined4 *)DAT_1030_001c,DAT_1030_001c._2_2_,param_1,param_2,
                           param_3);
      }
    }
    else if ((uint)param_4 == 0x401) {
      if (DAT_1030_0022 != (undefined4 *)0x0) {
        pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        DESTROYWINDOW(0x1000,DAT_1030_0022);
        DAT_1030_0022 = (undefined4 *)0x0;
        *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x16) = 0;
      }
LAB_1008_07a8:
      DESTROYWINDOW(pcVar17,param_4._2_2_);
    }
    else if ((uint)param_4 == 0x402) {
      app_LocateGameFiles();
    }
    else {
      if ((uint)param_4 != 0x403) goto switchD_1008_0ad1_caseD_66;
      if (DAT_1030_002c != 0) goto LAB_1008_0787;
      puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0xb0);
      (*(code *)*puVar5)(0x1000,(undefined4 *)DAT_1030_001c,DAT_1030_001c._2_2_);
      if (*(int *)((int)(undefined4 *)DAT_1030_001c + 0x192) != 0) {
        uVar18 = app_LoadString((Game *)DAT_1030_0018,(int)((ulong)DAT_1030_0018 >> 0x10),0x1b5a);
        uVar8 = 0x3606;
        uVar9 = 0x1008;
        pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        iVar7 = MESSAGEBOX(0x1008,0x24,0x3606,0x1008,uVar18);
        if (iVar7 == 6) {
          do {
            local_6 = CONCAT22(1,(undefined2)local_6);
            _chdrive(DAT_1030_00e8);
            _chdir(0x1000,(undefined2 *)&DAT_1030_15a6,0x1030);
            DAT_1030_0062._0_1_ = 0;
            puVar19 = (undefined4 *)(auStack_1c0 + -6);
            for (iVar7 = 0x12; iVar7 != 0; iVar7 = iVar7 + -1) {
              puVar3 = puVar19;
              puVar19 = puVar19 + 1;
              *puVar3 = 0;
            }
            pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
            uVar18 = GETSAVEFILENAME(0x1000,auStack_1c0 + -6);
            iVar7 = (int)((ulong)uVar18 >> 0x10);
            if ((int)uVar18 == 0) {
              bVar6 = false;
            }
            else {
              pcVar17 = (char *)0x1000;
              iVar10 = lib_crt_1000_08ce(0x62,0x1030,0x2e);
              if (iVar7 == 0 && iVar10 == 0) {
                pcVar14 = (char *)0x38da;
                uVar11 = 0xffff;
                do {
                  if (uVar11 == 0) break;
                  uVar11 = uVar11 - 1;
                  pcVar1 = pcVar14;
                  pcVar14 = pcVar14 + 1;
                } while (*pcVar1 != '\0');
                uVar11 = ~uVar11;
                pcVar14 = pcVar14 + -uVar11;
                pcVar15 = (char *)&DAT_1030_0062;
                iVar7 = -1;
                do {
                  if (iVar7 == 0) break;
                  iVar7 = iVar7 + -1;
                  pcVar1 = pcVar15;
                  pcVar15 = pcVar15 + 1;
                } while (*pcVar1 != '\0');
                pcVar15 = pcVar15 + -1;
                for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
                  pcVar2 = pcVar15;
                  pcVar15 = pcVar15 + 2;
                  pcVar1 = pcVar14;
                  pcVar14 = pcVar14 + 2;
                  *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
                }
                for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
                  pcVar2 = pcVar15;
                  pcVar15 = pcVar15 + 1;
                  pcVar1 = pcVar14;
                  pcVar14 = pcVar14 + 1;
                  *pcVar2 = *pcVar1;
                }
              }
              bVar6 = true;
            }
            if (bVar6) {
              lib_ios_1000_2868(&local_34,unaff_SS,DAT_1030_0bd8,0x82,0x62,0x1030);
              uVar18 = *(undefined4 *)((int)aiStack_2c + *(int *)((int)local_34 + 2) + -4);
              uVar16 = (undefined2)((ulong)DAT_1030_0018 >> 0x10);
              if (*(int *)((int)uVar18 + 0x2a) == -1) {
                uVar18 = app_LoadString((Game *)DAT_1030_0018,uVar16,0x1b63);
                pcVar17 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
                MESSAGEBOX(0x1008,0x30,uVar8,uVar9,uVar18);
              }
              else {
                vet_SaveGame(((Game *)DAT_1030_0018)->vm,(undefined4 *)CONCAT22(unaff_SS,&local_34))
                ;
                puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0xcc);
                (*(code *)*puVar5)(0x1018,(undefined4 *)DAT_1030_001c,
                                   (int)((ulong)DAT_1030_001c >> 0x10),&local_34);
                if (*(int *)((int)aiStack_2c + *(int *)((int)local_34 + 2)) != 0) {
                  uVar18 = app_LoadString((Game *)DAT_1030_0018,(int)((ulong)DAT_1030_0018 >> 0x10),
                                          0x1b62);
                  iVar7 = MESSAGEBOX(0x1008,5,uVar8,uVar9,uVar18);
                  if (iVar7 == 4) {
                    local_6 = local_6 & 0xffff;
                  }
                }
                pcVar17 = (char *)0x1000;
                lib_ios_1000_28e0(&local_34,unaff_SS);
              }
            }
          } while (local_6._2_2_ == 0);
          *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x192) = 0;
        }
      }
      puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0xd8);
      (*(code *)*puVar5)(pcVar17,(undefined4 *)DAT_1030_001c,(int)((ulong)DAT_1030_001c >> 0x10));
      lib_crt_1000_7ff0(DAT_1030_1a32,local_c);
      WRITEPRIVATEPROFILESTRING(0x1000,0x38e0,0x1008,local_c,unaff_SS,0x38ea,0x1008,0x38f2);
      lib_crt_1000_7ff0(DAT_1030_1a34,local_c);
      WRITEPRIVATEPROFILESTRING(0x1000,0x38e0,0x1008,local_c,unaff_SS,0x38fa,0x1008,0x38f2);
    }
    goto LAB_1008_16ff;
  }
  puVar19 = DAT_1030_0022;
  SHOWWINDOW(0x1000,0);
  SETFOCUS((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,param_4._2_2_,puVar19);
  puVar19 = param_4._2_2_;
  UPDATEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8);
  pcVar17 = (char *)0x1008;
  switch(param_3) {
  case (undefined4 *)0x65:
    game_Pause(DAT_1030_0018,puVar19);
    uVar18 = app_LoadString((Game *)DAT_1030_0018,(int)((ulong)DAT_1030_0018 >> 0x10),0x1b66);
    puVar19 = (undefined4 *)((ulong)uVar18 >> 0x10);
    uVar8 = 0x3606;
    uVar9 = 0x1008;
    iVar7 = MESSAGEBOX(0x1008,0x24,0x3606,0x1008,uVar18);
    if (iVar7 != 7) {
      DAT_1030_002c = 0;
      *(undefined2 *)((undefined4 *)DAT_1030_001c + 0x14) = 0;
      if (*(int *)((int)(undefined4 *)DAT_1030_001c + 0x192) != 0) {
        puVar19 = DAT_1030_0020;
        uVar18 = app_LoadString((Game *)DAT_1030_0018,(int)((ulong)DAT_1030_0018 >> 0x10),0x1b5a);
        iVar7 = MESSAGEBOX(0x1008,0x24,uVar8,uVar9,uVar18);
        if (iVar7 == 6) {
          do {
            local_6 = CONCAT22(1,(undefined2)local_6);
            _chdrive(DAT_1030_00e8);
            _chdir(0x1000,(undefined2 *)&DAT_1030_15a6,0x1030);
            DAT_1030_0062._0_1_ = 0;
            puVar19 = (undefined4 *)&local_ee;
            for (iVar7 = 0x12; iVar7 != 0; iVar7 = iVar7 + -1) {
              puVar3 = puVar19;
              puVar19 = puVar19 + 1;
              *puVar3 = 0;
            }
            local_ee = 0x48;
            local_ec = 0;
            local_ea = DAT_1030_0020;
            local_e6 = 0x387e;
            local_e4 = 0x1008;
            local_d6 = 0x62;
            local_d2 = 0x84;
            local_d0 = 0;
            local_c2 = 0x38b6;
            local_c0 = 0x1008;
            local_be = 2;
            local_bc = 0;
            puVar19 = (undefined4 *)&local_ee;
            local_d4 = puVar13;
            uVar18 = GETSAVEFILENAME(0x1000,puVar19);
            iVar7 = (int)((ulong)uVar18 >> 0x10);
            if ((int)uVar18 == 0) {
              bVar6 = false;
            }
            else {
              puVar19 = (undefined4 *)&DAT_1030_002e;
              iVar10 = lib_crt_1000_08ce(0x62,0x1030);
              if (iVar7 == 0 && iVar10 == 0) {
                pcVar17 = (char *)0x38da;
                uVar11 = 0xffff;
                do {
                  if (uVar11 == 0) break;
                  uVar11 = uVar11 - 1;
                  pcVar1 = pcVar17;
                  pcVar17 = pcVar17 + 1;
                } while (*pcVar1 != '\0');
                uVar11 = ~uVar11;
                pcVar17 = pcVar17 + -uVar11;
                pcVar14 = (char *)&DAT_1030_0062;
                iVar7 = -1;
                do {
                  if (iVar7 == 0) break;
                  iVar7 = iVar7 + -1;
                  pcVar1 = pcVar14;
                  pcVar14 = pcVar14 + 1;
                } while (*pcVar1 != '\0');
                pcVar14 = pcVar14 + -1;
                for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
                  pcVar2 = pcVar14;
                  pcVar14 = pcVar14 + 2;
                  pcVar1 = pcVar17;
                  pcVar17 = pcVar17 + 2;
                  *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
                }
                for (uVar11 = (uint)((uVar11 & 1) != 0); puVar19 = puVar13, uVar11 != 0;
                    uVar11 = uVar11 - 1) {
                  pcVar2 = pcVar14;
                  pcVar14 = pcVar14 + 1;
                  pcVar1 = pcVar17;
                  pcVar17 = pcVar17 + 1;
                  *pcVar2 = *pcVar1;
                }
              }
              bVar6 = true;
            }
            if (bVar6) {
              lib_ios_1000_2868(&local_34,unaff_SS,DAT_1030_0bd8,0x82,0x62,0x1030);
              uVar18 = *(undefined4 *)((int)aiStack_2c + *(int *)((int)local_34 + 2) + -4);
              uVar16 = (undefined2)((ulong)DAT_1030_0018 >> 0x10);
              if (*(int *)((int)uVar18 + 0x2a) == -1) {
                puVar19 = param_4._2_2_;
                uVar18 = app_LoadString((Game *)DAT_1030_0018,uVar16,0x1b63);
                MESSAGEBOX(0x1008,0x30,uVar8,uVar9,uVar18);
              }
              else {
                vet_SaveGame(((Game *)DAT_1030_0018)->vm,(undefined4 *)CONCAT22(unaff_SS,&local_34))
                ;
                puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0xcc);
                puVar19 = unaff_SS;
                (*(code *)*puVar5)(0x1018,(undefined4 *)DAT_1030_001c,
                                   (int)((ulong)DAT_1030_001c >> 0x10),&local_34);
                if (*(int *)((int)aiStack_2c + *(int *)((int)local_34 + 2)) != 0) {
                  uVar18 = app_LoadString((Game *)DAT_1030_0018,(int)((ulong)DAT_1030_0018 >> 0x10),
                                          0x1b62);
                  iVar7 = MESSAGEBOX(0x1008,5,uVar8,uVar9,uVar18);
                  if (iVar7 == 4) {
                    local_6 = local_6 & 0xffff;
                  }
                }
                lib_ios_1000_28e0(&local_34,unaff_SS);
              }
            }
          } while (local_6._2_2_ == 0);
          *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x192) = 0;
        }
      }
      timer_Resume((Game *)DAT_1030_0018,(int)((ulong)DAT_1030_0018 >> 0x10));
      vet_Restart(((Game *)DAT_1030_0018)->vm,puVar19);
      puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0xd4);
      (*(code *)*puVar5)(0x1018,(undefined4 *)DAT_1030_001c,(int)((ulong)DAT_1030_001c >> 0x10));
      *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x5a) = 0;
      *(undefined2 *)((undefined4 *)DAT_1030_001c + 99) = 0;
      *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x18e) = 0;
      puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0x44);
      (*(code *)*puVar5)(0x1018,(undefined4 *)DAT_1030_001c,(int)((ulong)DAT_1030_001c >> 0x10),0);
      puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0x48);
      (*(code *)*puVar5)(0x1018,(undefined4 *)DAT_1030_001c,(int)((ulong)DAT_1030_001c >> 0x10),0);
    }
    goto LAB_1008_0b3b;
  default:
    goto switchD_1008_0ad1_caseD_66;
  case (undefined4 *)0x67:
    game_Pause(DAT_1030_0018,puVar19);
    _chdrive(DAT_1030_00e8);
    _chdir(0x1000,(undefined2 *)&DAT_1030_15a6,0x1030);
    DAT_1030_0062._0_1_ = 0;
    puVar19 = &local_136;
    for (iVar7 = 0x12; iVar7 != 0; iVar7 = iVar7 + -1) {
      puVar3 = puVar19;
      puVar19 = puVar19 + 1;
      *puVar3 = 0;
    }
    local_136._0_2_ = 0x48;
    local_136._2_2_ = 0;
    local_132 = DAT_1030_0020;
    local_12e = 0x387e;
    local_12c = 0x1008;
    local_11e = 0x62;
    local_11c = (undefined4 *)0x1030;
    local_11a = 0x84;
    local_118 = 0;
    local_10a = 0x38b6;
    local_108 = 0x1008;
    local_106 = 2;
    local_104 = 0;
    uVar18 = GETSAVEFILENAME(0x1000,&local_136);
    iVar7 = (int)((ulong)uVar18 >> 0x10);
    if ((int)uVar18 == 0) {
      bVar6 = false;
    }
    else {
      iVar10 = lib_crt_1000_08ce(0x62,0x1030,0x2e);
      if (iVar7 == 0 && iVar10 == 0) {
        pcVar17 = (char *)0x38da;
        uVar11 = 0xffff;
        do {
          if (uVar11 == 0) break;
          uVar11 = uVar11 - 1;
          pcVar1 = pcVar17;
          pcVar17 = pcVar17 + 1;
        } while (*pcVar1 != '\0');
        uVar11 = ~uVar11;
        pcVar17 = pcVar17 + -uVar11;
        pcVar14 = (char *)&DAT_1030_0062;
        iVar7 = -1;
        do {
          if (iVar7 == 0) break;
          iVar7 = iVar7 + -1;
          pcVar1 = pcVar14;
          pcVar14 = pcVar14 + 1;
        } while (*pcVar1 != '\0');
        pcVar14 = pcVar14 + -1;
        for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
          pcVar2 = pcVar14;
          pcVar14 = pcVar14 + 2;
          pcVar1 = pcVar17;
          pcVar17 = pcVar17 + 2;
          *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
        }
        for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
          pcVar2 = pcVar14;
          pcVar14 = pcVar14 + 1;
          pcVar1 = pcVar17;
          pcVar17 = pcVar17 + 1;
          *pcVar2 = *pcVar1;
        }
      }
      bVar6 = true;
    }
    if (bVar6) {
      lib_ios_1000_2868(&local_34,unaff_SS,DAT_1030_0bd8,0x82,0x62,0x1030);
      uVar18 = *(undefined4 *)((int)aiStack_2c + *(int *)((int)local_34 + 2) + -4);
      if (*(int *)((int)uVar18 + 0x2a) != -1) {
        vet_SaveGame(((Game *)DAT_1030_0018)->vm,(undefined4 *)CONCAT22(unaff_SS,&local_34));
        puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0xcc);
        (*(code *)*puVar5)(0x1018,(undefined4 *)DAT_1030_001c,(int)((ulong)DAT_1030_001c >> 0x10),
                           &local_34);
        if (*(int *)((int)aiStack_2c + *(int *)((int)local_34 + 2)) != 0) {
          uVar18 = app_LoadString((Game *)DAT_1030_0018,(int)((ulong)DAT_1030_0018 >> 0x10),0x1b62);
          MESSAGEBOX(0x1008,0,0x3606,0x1008,uVar18);
        }
        lib_ios_1000_28e0(&local_34,unaff_SS);
        goto LAB_1008_124a;
      }
      uVar8 = 0x1b63;
LAB_1008_0ef2:
      uVar18 = app_LoadString((Game *)DAT_1030_0018,(int)((ulong)DAT_1030_0018 >> 0x10),uVar8);
      MESSAGEBOX(0x1008,0x30,0x3606,0x1008,uVar18);
    }
    goto LAB_1008_0b3b;
  case (undefined4 *)0x68:
    game_Pause(DAT_1030_0018,puVar19);
    if (*(int *)((int)(undefined4 *)DAT_1030_001c + 0x192) != 0) {
      uVar18 = app_LoadString((Game *)DAT_1030_0018,(int)((ulong)DAT_1030_0018 >> 0x10),0x1b5a);
      uVar8 = 0x3606;
      uVar9 = 0x1008;
      iVar7 = MESSAGEBOX(0x1008,0x24,0x3606,0x1008,uVar18);
      if (iVar7 == 6) {
        do {
          local_6 = CONCAT22(1,(undefined2)local_6);
          _chdrive(DAT_1030_00e8);
          _chdir(0x1000,(undefined2 *)&DAT_1030_15a6,0x1030);
          DAT_1030_0062._0_1_ = 0;
          puVar19 = &local_17e;
          for (iVar7 = 0x12; iVar7 != 0; iVar7 = iVar7 + -1) {
            puVar3 = puVar19;
            puVar19 = puVar19 + 1;
            *puVar3 = 0;
          }
          local_17e._0_2_ = 0x48;
          local_17e._2_2_ = 0;
          local_17a = DAT_1030_0020;
          local_176 = 0x387e;
          local_174 = 0x1008;
          local_166 = 0x62;
          local_162 = 0x84;
          local_160 = 0;
          local_152 = 0x38b6;
          local_150 = 0x1008;
          local_14e = 2;
          local_14c = 0;
          local_164 = puVar13;
          uVar18 = GETSAVEFILENAME(0x1000,&local_17e);
          iVar7 = (int)((ulong)uVar18 >> 0x10);
          if ((int)uVar18 == 0) {
            bVar6 = false;
          }
          else {
            iVar10 = lib_crt_1000_08ce(0x62,0x1030,0x2e);
            if (iVar7 == 0 && iVar10 == 0) {
              pcVar17 = (char *)0x38da;
              uVar11 = 0xffff;
              do {
                if (uVar11 == 0) break;
                uVar11 = uVar11 - 1;
                pcVar1 = pcVar17;
                pcVar17 = pcVar17 + 1;
              } while (*pcVar1 != '\0');
              uVar11 = ~uVar11;
              pcVar17 = pcVar17 + -uVar11;
              pcVar14 = (char *)&DAT_1030_0062;
              iVar7 = -1;
              do {
                if (iVar7 == 0) break;
                iVar7 = iVar7 + -1;
                pcVar1 = pcVar14;
                pcVar14 = pcVar14 + 1;
              } while (*pcVar1 != '\0');
              pcVar14 = pcVar14 + -1;
              for (uVar12 = uVar11 >> 1; uVar12 != 0; uVar12 = uVar12 - 1) {
                pcVar2 = pcVar14;
                pcVar14 = pcVar14 + 2;
                pcVar1 = pcVar17;
                pcVar17 = pcVar17 + 2;
                *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
              }
              for (uVar11 = (uint)((uVar11 & 1) != 0); uVar11 != 0; uVar11 = uVar11 - 1) {
                pcVar2 = pcVar14;
                pcVar14 = pcVar14 + 1;
                pcVar1 = pcVar17;
                pcVar17 = pcVar17 + 1;
                *pcVar2 = *pcVar1;
              }
            }
            bVar6 = true;
          }
          if (bVar6) {
            lib_ios_1000_2868(&local_34,unaff_SS,DAT_1030_0bd8,0x82,0x62,0x1030);
            uVar18 = *(undefined4 *)((int)aiStack_2c + *(int *)((int)local_34 + 2) + -4);
            uVar16 = (undefined2)((ulong)DAT_1030_0018 >> 0x10);
            if (*(int *)((int)uVar18 + 0x2a) == -1) {
              uVar18 = app_LoadString((Game *)DAT_1030_0018,uVar16,0x1b63);
              MESSAGEBOX(0x1008,0x30,uVar8,uVar9,uVar18);
            }
            else {
              vet_SaveGame(((Game *)DAT_1030_0018)->vm,(undefined4 *)CONCAT22(unaff_SS,&local_34));
              puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0xcc);
              (*(code *)*puVar5)(0x1018,(undefined4 *)DAT_1030_001c,
                                 (int)((ulong)DAT_1030_001c >> 0x10),&local_34);
              if (*(int *)((int)aiStack_2c + *(int *)((int)local_34 + 2)) != 0) {
                uVar18 = app_LoadString((Game *)DAT_1030_0018,(int)((ulong)DAT_1030_0018 >> 0x10),
                                        0x1b62);
                iVar7 = MESSAGEBOX(0x1008,5,uVar8,uVar9,uVar18);
                if (iVar7 == 4) {
                  local_6 = local_6 & 0xffff;
                }
              }
              lib_ios_1000_28e0(&local_34,unaff_SS);
            }
          }
        } while (local_6._2_2_ == 0);
        *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x192) = 0;
      }
    }
    _chdrive(DAT_1030_00e8);
    _chdir(0x1000,(undefined2 *)&DAT_1030_15a6,0x1030);
    DAT_1030_0062._0_1_ = 0;
    puVar19 = &local_136;
    for (iVar7 = 0x12; iVar7 != 0; iVar7 = iVar7 + -1) {
      puVar3 = puVar19;
      puVar19 = puVar19 + 1;
      *puVar3 = 0;
    }
    local_136._0_2_ = 0x48;
    local_136._2_2_ = 0;
    local_132 = DAT_1030_0020;
    local_12e = 0x387e;
    local_12c = 0x1008;
    local_11e = 0x62;
    local_11a = 0x84;
    local_118 = 0;
    local_10a = 0x389a;
    local_108 = 0x1008;
    local_106 = 0x1800;
    local_104 = 0;
    puVar19 = unaff_SS;
    local_11c = puVar13;
    iVar7 = GETOPENFILENAME(0x1000,&local_136);
    if (iVar7 != 0) {
      lib_ios_1000_23fe(local_5e,unaff_SS,DAT_1030_0bd8,0xa1,0x62,0x1030);
      if (*(int *)((int)*(undefined4 *)(local_5e + *(int *)(local_5e._0_2_ + 2) + 4) + 0x2a) == -1)
      {
        uVar8 = 0x1b65;
        goto LAB_1008_0ef2;
      }
      DAT_1030_002c = 0;
      *(undefined2 *)((undefined4 *)DAT_1030_001c + 0x14) = 0;
      *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x5a) = 0;
      *(undefined2 *)((undefined4 *)DAT_1030_001c + 99) = 0;
      *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x18e) = 0;
      vet_LoadState(((Game *)DAT_1030_0018)->vm,(int)local_5e,
                    (undefined4 *)CONCAT22(unaff_DI,puVar19));
      puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0xd4);
      (*(code *)*puVar5)(0x1018,(undefined4 *)DAT_1030_001c,(int)((ulong)DAT_1030_001c >> 0x10));
      puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0xd0);
      (*(code *)*puVar5)(0x1018,(undefined4 *)DAT_1030_001c,(int)((ulong)DAT_1030_001c >> 0x10),
                         local_5e);
      *(undefined2 *)((undefined4 *)DAT_1030_001c + 0x16) = 0;
      puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0x10);
      (*(code *)*puVar5)(0x1018,(undefined4 *)DAT_1030_001c,(int)((ulong)DAT_1030_001c >> 0x10));
      if (*(int *)((int)local_56 + *(int *)(local_5e._0_2_ + 2)) != 0) {
        uVar18 = app_LoadString((Game *)DAT_1030_0018,(int)((ulong)DAT_1030_0018 >> 0x10),0x1b64);
        MESSAGEBOX(0x1008,0,0x3606,0x1008,uVar18);
      }
      lib_ios_1000_2476(local_5e,unaff_SS);
LAB_1008_124a:
      *(undefined2 *)((int)(undefined4 *)DAT_1030_001c + 0x192) = 0;
    }
LAB_1008_0b3b:
    timer_Resume((Game *)DAT_1030_0018,(int)((ulong)DAT_1030_0018 >> 0x10));
    break;
  case (undefined4 *)0x6a:
    POSTMESSAGE(0x1008,0,0,0,0x10);
    break;
  case (undefined4 *)0x6b:
    DIALOGBOX(0x1008,0x173a,0x1008,param_4._2_2_,0x67,0);
    break;
  case (undefined4 *)0x6d:
    CHECKMENUITEM(0x1008,0,0x6f);
    CHECKMENUITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0x6e);
    CHECKMENUITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,8,0x6d);
    DAT_1030_1a32 = 0xfffe;
    goto LAB_1008_12c0;
  case (undefined4 *)0x6e:
    CHECKMENUITEM(0x1008,0,0x6f);
    CHECKMENUITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,8,0x6e);
    CHECKMENUITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0x6d);
    DAT_1030_1a32 = 0xffff;
    goto LAB_1008_12c0;
  case (undefined4 *)0x6f:
    CHECKMENUITEM(0x1008,8,0x6f);
    CHECKMENUITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0x6e);
    CHECKMENUITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0x6d);
    DAT_1030_1a32 = 0;
LAB_1008_12c0:
    *(undefined2 *)&((Game *)DAT_1030_0018)->field_0x30 = DAT_1030_1a32;
    break;
  case (undefined4 *)0x70:
    DAT_1030_1a34 = (uint)(DAT_1030_1a34 == 0);
    if (DAT_1030_1a34 == 0) {
      uVar8 = 0;
    }
    else {
      uVar8 = 8;
    }
    CHECKMENUITEM(0x1008,uVar8,0x70);
    *(uint *)&((Game *)DAT_1030_0018)->field_0x32 = DAT_1030_1a34;
  }
LAB_1008_16ff:
  local_6 = 0;
  ofstream_vbase_dtor((int)&uStack_30 + 2,unaff_SS);
  ios_dtor((int)&uStack_30 + 2,unaff_SS);
  ifstream_vbase_dtor(local_56,unaff_SS);
  ios_dtor(local_56,unaff_SS);
  uVar11 = 0;
LAB_1008_1731:
  return (ulong)uVar11;
}



// ==== 1008:173a  ?ABOUT@@ZCHIIGJ@Z ====

undefined2 __stdcall16far
_ABOUT__ZCHIIGJ_Z(undefined2 param_1,undefined2 param_2,int param_3,int param_4,undefined2 param_5)

{
  undefined2 uVar1;
  undefined2 unaff_CS;
  undefined2 uVar2;
  
  if (param_4 == 0x110) {
    uVar2 = param_5;
    SETFOCUS();
    uVar1 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x407);
    SETWINDOWTEXT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3900,0x1008,uVar1,
                  param_5,uVar2);
  }
  else {
    if (((param_4 != 0x111) || (param_3 == 0)) || (param_3 != 1 && param_3 != 2)) {
      return 0;
    }
    ENDDIALOG(unaff_CS,1);
  }
  return 1;
}



// ==== 1008:1794  ?STARTUP@@ZCHIIGJ@Z ====

undefined2 __stdcall16far _STARTUP__ZCHIIGJ_Z(void)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  int in_stack_0000000a;
  undefined2 in_stack_0000000c;
  undefined2 uVar4;
  undefined1 *puVar5;
  undefined1 local_a [8];
  
  if (in_stack_0000000a == 0xf) {
    uVar1 = GETDC();
    uVar2 = CREATECOMPATIBLEDC((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar1,
                               in_stack_0000000c);
    if (DAT_1030_002a != 0) {
      uVar3 = uVar1;
      SELECTPALETTE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1,DAT_1030_1a2e);
      REALIZEPALETTE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar1,uVar3);
      uVar3 = uVar2;
      SELECTPALETTE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1,DAT_1030_1a2e);
      REALIZEPALETTE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar2,uVar3);
    }
    GETCLIENTRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_a,unaff_SS);
    puVar5 = local_a;
    uVar4 = 0;
    uVar3 = GETSTOCKOBJECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,puVar5);
    FILLRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar3,uVar4,puVar5);
    DELETEDC((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar2);
    RELEASEDC((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar1);
  }
  else if (in_stack_0000000a != 0x110) {
    return 0;
  }
  return 1;
}



// ==== 1008:1826  app_LoadPaletteResource ====

/* [app] CreatePalette from a resource */

undefined2 __cdecl16far app_LoadPaletteResource(void)

{
  int iVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined1 uVar5;
  int iVar6;
  int iVar7;
  undefined2 *puVar8;
  undefined1 *puVar9;
  undefined2 *puVar10;
  undefined2 *puVar11;
  undefined2 unaff_SS;
  undefined4 uVar12;
  undefined2 in_stack_0000ffd4;
  char *pcVar13;
  char *pcVar14;
  undefined2 uVar16;
  undefined4 uVar15;
  int iVar17;
  undefined2 uStack_12;
  undefined1 *local_a;
  
  iVar1 = FINDRESOURCE();
  if (iVar1 == 0) {
    if (DAT_1030_0274 == 0) {
      return 0;
    }
    pcVar14 = (char *)0x390c1008;
    pcVar13 = (char *)0x36060000;
  }
  else {
    iVar1 = LOADRESOURCE();
    if (iVar1 != 0) {
      iVar17 = iVar1;
      uVar12 = LOCKRESOURCE();
      uVar4 = (undefined2)((ulong)uVar12 >> 0x10);
      iVar7 = *(int *)((int)uVar12 + 0x20);
      if (iVar7 == 0) {
        iVar7 = 0x100;
      }
      uVar16 = 0x40;
      iVar2 = LOCALALLOC();
      uVar15 = CONCAT22(uVar16,iVar2);
      puVar3 = (undefined2 *)LOCALLOCK();
      if (((uint)puVar3 | 0x1030) != 0) {
        uStack_12 = 0x1030;
        puVar3[1] = 0x100;
        *puVar3 = 0x300;
        iVar6 = 0;
        puVar11 = (undefined2 *)0x162c;
        local_a = (undefined1 *)((int)uVar12 + 0x2a);
        puVar10 = puVar3;
        do {
          puVar8 = puVar10 + 2;
          if (iVar6 < iVar7) {
            *(undefined1 *)puVar8 = *local_a;
            *(undefined1 *)((int)puVar10 + 5) = local_a[-1];
            *(undefined1 *)(puVar10 + 3) = local_a[-2];
          }
          else {
            uVar5 = (undefined1)iVar6;
            *(undefined1 *)puVar8 = uVar5;
            *(undefined1 *)((int)puVar10 + 5) = uVar5;
            *(undefined1 *)(puVar10 + 3) = uVar5;
          }
          *(undefined1 *)puVar11 = *(undefined1 *)puVar8;
          *(undefined1 *)((int)puVar11 + 1) = *(undefined1 *)((int)puVar10 + 5);
          *(undefined1 *)(puVar11 + 1) = *(undefined1 *)(puVar10 + 3);
          *(undefined1 *)((int)puVar10 + 7) = 0;
          *(undefined1 *)((int)puVar11 + 3) = 0;
          local_a = local_a + 4;
          iVar6 = iVar6 + 1;
          puVar11 = puVar11 + 2;
          puVar10 = puVar8;
        } while (puVar11 < (undefined2 *)&DAT_1030_1a2c);
        puVar9 = (undefined1 *)0x162c;
        puVar10 = puVar3;
        do {
          *puVar9 = 0;
          *(undefined1 *)(puVar10 + 2) = 0;
          puVar9[1] = 0;
          *(undefined1 *)((int)puVar10 + 5) = 0;
          puVar9[2] = 0;
          *(undefined1 *)(puVar10 + 3) = 0;
          puVar9 = puVar9 + 4;
          puVar10 = puVar10 + 2;
        } while (puVar9 < (undefined1 *)0x1630);
        puVar3 = puVar3 + 0x1ee;
        puVar10 = (undefined2 *)0x1a04;
        do {
          *(undefined1 *)puVar10 = 0;
          *(undefined1 *)puVar3 = 0;
          *(undefined1 *)((int)puVar10 + 1) = 0;
          *(undefined1 *)((int)puVar3 + 1) = 0;
          *(undefined1 *)(puVar10 + 1) = 0;
          *(undefined1 *)(puVar3 + 1) = 0;
          puVar3 = puVar3 + 2;
          puVar10 = puVar10 + 2;
        } while (puVar10 < (undefined2 *)&DAT_1030_1a2c);
        uVar4 = CREATEPALETTE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8);
        GLOBALUNLOCK((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar1,uStack_12,uVar15
                     ,iVar17);
        FREERESOURCE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar1);
        LOCALUNLOCK((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar2);
        LOCALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar2);
        return uVar4;
      }
      if (DAT_1030_0274 != 0) {
        MESSAGEBOX((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x30,0x3606,0x1008,
                   0x3938,0x1008);
      }
      if (iVar2 == 0) {
        return 0;
      }
      LOCALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar2);
      return 0;
    }
    if (DAT_1030_0274 == 0) {
      return 0;
    }
    pcVar14 = "cannot Load resource";
    pcVar13 = "StoryGame Engine";
    in_stack_0000ffd4 = 0;
  }
  MESSAGEBOX((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,in_stack_0000ffd4,pcVar13,
             pcVar14);
  return 0;
}



// ==== 1008:1a20  app_InitInstance ====

/* [app] RegisterClass/CreateWindow/SetTimer/menus; reads INI */

undefined2 __cdecl16far app_InitInstance(undefined2 param_1)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  int extraout_DX;
  undefined2 unaff_SS;
  char *pcVar5;
  undefined2 uVar6;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined4 uVar11;
  undefined2 uVar12;
  ulong uVar13;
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
  undefined2 local_18;
  undefined2 local_16;
  undefined1 local_14 [8];
  undefined1 local_c [8];
  int local_4;
  
  uVar13 = 0;
  DAT_1030_162a = SETTIMER();
  if (DAT_1030_162a == 0) {
    MESSAGEBOX((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x10,0x3606,0x1008,0x395c,
               0x1008);
    return 0xffff;
  }
  uVar13 = uVar13 & 0xffff0000;
  KILLTIMER((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,DAT_1030_162a);
  DAT_1030_162a = 0;
  uVar4 = 0x1a74;
  DAT_1030_1a2e = app_LoadPaletteResource(0x155,uVar13);
  DAT_1030_002a = 1;
  uVar12 = 0x1a86;
  uVar1 = GETDC(0x1008,param_1);
  local_4 = DAT_1030_1a2e;
  if (DAT_1030_002a != 0) {
    SELECTPALETTE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,DAT_1030_1a2e);
    uVar12 = uVar1;
    REALIZEPALETTE();
    uVar4 = 0xffff;
    POSTMESSAGE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0,0);
  }
  uVar11 = CONCAT22(uVar4,param_1);
  RELEASEDC((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar1);
  uVar1 = DAT_1030_1a2c;
  DAT_1030_0028 =
       CREATEDIALOG((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x1794,0x1008,param_1,
                    0x7d,0);
  GETDC((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,uVar1,uVar11,uVar12);
  SETRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,DAT_1030_0010,DAT_1030_0012,0,
          local_14);
  uVar1 = 4;
  uVar12 = GETSTOCKOBJECT();
  FILLRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar12,uVar1);
  RELEASEDC();
  INVALIDATERECT();
  UPDATEWINDOW();
  if (DAT_1030_0018 != 0) {
    return 0xffff;
  }
  iVar3 = extraout_DX;
  iVar2 = operator_new();
  local_4 = iVar3;
  if (iVar3 == 0 && iVar2 == 0) {
    DAT_1030_0018 = 0;
    iVar3 = 0;
  }
  else {
    DAT_1030_0018 = app_LoadSettings(iVar2,iVar3,DAT_1030_1a2e,param_1,DAT_1030_1a2c);
    iVar3 = (int)((ulong)DAT_1030_0018 >> 0x10);
  }
  if (DAT_1030_0018 == 0) {
    return 0xffff;
  }
  uVar12 = (undefined2)((ulong)DAT_1030_0018 >> 0x10);
  iVar2 = (int)DAT_1030_0018;
  if (*(long *)(iVar2 + 4) == 0) {
    return 0xffff;
  }
  if (*(long *)(iVar2 + 8) == 0) {
    return 0xffff;
  }
  if (*(long *)(iVar2 + 0xc) == 0) {
    return 0xffff;
  }
  if (*(long *)(iVar2 + 0x10) == 0) {
    return 0xffff;
  }
  iVar2 = operator_new();
  local_4 = iVar3;
  if (iVar3 == 0 && iVar2 == 0) {
    DAT_1030_001c = 0;
  }
  else {
    DAT_1030_001c =
         ui_UpdateCursorAndControls(iVar2,iVar3,DAT_1030_0018,DAT_1030_1a2e,DAT_1030_1a2c,param_1);
  }
  if (DAT_1030_001c == 0) {
    return 0xffff;
  }
  *(long *)((int)DAT_1030_0018 + 0x14) = DAT_1030_001c;
  *(long *)((int)DAT_1030_001c + 4) = DAT_1030_0018;
  *(undefined2 *)((int)DAT_1030_001c + 8) = DAT_1030_0014;
  *(undefined2 *)((int)DAT_1030_001c + 10) = DAT_1030_0016;
  *(undefined2 *)((int)DAT_1030_001c + 0x10) = DAT_1030_0012;
  *(undefined2 *)((int)DAT_1030_001c + 0x12) = DAT_1030_0010;
  local_2e = 0x2000;
  local_2c = 0x328;
  local_2a = 0x1008;
  local_28 = 0;
  local_26 = 0;
  local_24 = DAT_1030_1a2c;
  local_22 = 0;
  local_20 = LOADCURSOR();
  local_1e = GETSTOCKOBJECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
  local_1c = 0x7c;
  local_18 = 0x386e;
  local_16 = 0x1008;
  uVar12 = 0x1c7b;
  iVar3 = REGISTERCLASS((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,&local_2e);
  if (iVar3 != 0) {
    uVar12 = 0;
    uVar11 = 0x80000000;
    uVar9 = 0;
    uVar10 = 0;
    uVar8 = 0x10;
    pcVar7 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    uVar1 = GETSYSTEMMETRICS((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x10,0,0,
                             0x80000000,0,0x386e,0x1008);
    uVar6 = 0xf;
    pcVar5 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    uVar4 = GETSYSTEMMETRICS((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0xf,uVar1);
    DAT_1030_0022 =
         CREATEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,DAT_1030_1a2c,0,
                      param_1,uVar4,pcVar5,uVar6,uVar1,pcVar7,uVar8,uVar9,uVar10,uVar11);
  }
  *(undefined2 *)((int)DAT_1030_001c + 0x16) = DAT_1030_0022;
  uVar11 = CONCAT22(uVar12,0x1008);
  GETPRIVATEPROFILESTRING
            ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,5,local_c,
             unaff_SS,0x399a,0x1008,0x38ea,0x1008,0x38f2);
  DAT_1030_1a32 = lib_crt_1000_3848(local_c);
  DAT_1030_0026 = GETMENU(0x1000,DAT_1030_0022,uVar11);
  if (DAT_1030_1a32 == -2) {
    CHECKMENUITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0x6f);
    CHECKMENUITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0x6e);
    uVar12 = 8;
  }
  else {
    if (DAT_1030_1a32 != -1) {
      CHECKMENUITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,8,0x6f);
      CHECKMENUITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0x6e);
      CHECKMENUITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0x6d);
      DAT_1030_1a32 = 0;
      goto LAB_1008_1d95;
    }
    CHECKMENUITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0x6f);
    CHECKMENUITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,8,0x6e);
    uVar12 = 0;
  }
  CHECKMENUITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar12,0x6d);
LAB_1008_1d95:
  *(int *)((int)DAT_1030_0018 + 0x30) = DAT_1030_1a32;
  GETPRIVATEPROFILESTRING
            ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,5,local_c,
             unaff_SS,0x399c,0x1008,0x38fa,0x1008,0x38f2);
  DAT_1030_1a34 = lib_crt_1000_3848(local_c);
  if (DAT_1030_1a34 == 0) {
    uVar12 = 0;
  }
  else {
    uVar12 = 8;
  }
  CHECKMENUITEM(0x1000,uVar12,0x70);
  *(int *)((int)DAT_1030_0018 + 0x32) = DAT_1030_1a34;
  if (DAT_1030_0276 == 0) {
    POSTMESSAGE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0,0x402);
  }
  return 0;
}



// ==== 1008:1e22  app_LocateGameFiles ====

/* [app] finds IZZY.DIR / IZZY.VEP / IZZYCD1.DAT (GetDriveType -> CD) */

void __cdecl16far app_LocateGameFiles(void)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  char *unaff_SI;
  undefined2 unaff_DI;
  char *pcVar8;
  char *pcVar9;
  char *unaff_CS;
  undefined2 unaff_SS;
  undefined4 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  char *pcVar14;
  char local_b4 [162];
  char local_12 [10];
  int local_8;
  int iStack_6;
  int local_4;
  
  pcVar14 = (char *)CONCAT22(unaff_DI,unaff_SI);
  do {
    local_8 = 0;
    iStack_6 = 0;
    local_4 = 2;
    pcVar9 = unaff_CS;
    do {
      unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      iVar7 = local_4;
      iVar3 = GETDRIVETYPE(pcVar9,local_4);
      if ((iVar3 == 2) || (iVar3 == 4)) {
        local_8 = 1;
        local_12[0] = (char)local_4 + 'A';
        local_12[1] = 0;
        pcVar8 = (char *)0x399e;
        pcVar9 = local_12;
        uVar5 = 0xffff;
        do {
          if (uVar5 == 0) break;
          uVar5 = uVar5 - 1;
          pcVar1 = pcVar8;
          pcVar8 = pcVar8 + 1;
        } while (*pcVar1 != '\0');
        uVar5 = ~uVar5;
        pcVar8 = pcVar8 + -uVar5;
        iVar3 = -1;
        do {
          if (iVar3 == 0) break;
          iVar3 = iVar3 + -1;
          pcVar1 = pcVar9;
          pcVar9 = pcVar9 + 1;
        } while (*pcVar1 != '\0');
        pcVar9 = pcVar9 + -1;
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
        pcVar9 = local_12;
        pcVar8 = local_b4;
        uVar5 = 0xffff;
        do {
          if (uVar5 == 0) break;
          uVar5 = uVar5 - 1;
          pcVar1 = pcVar9;
          pcVar9 = pcVar9 + 1;
        } while (*pcVar1 != '\0');
        uVar5 = ~uVar5;
        pcVar9 = pcVar9 + -uVar5;
        for (uVar6 = uVar5 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
          pcVar2 = pcVar8;
          pcVar8 = pcVar8 + 2;
          pcVar1 = pcVar9;
          pcVar9 = pcVar9 + 2;
          *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
        }
        for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
          pcVar2 = pcVar8;
          pcVar8 = pcVar8 + 1;
          pcVar1 = pcVar9;
          pcVar9 = pcVar9 + 1;
          *pcVar2 = *pcVar1;
        }
        pcVar8 = (char *)0x39a2;
        pcVar9 = local_b4;
        uVar5 = 0xffff;
        do {
          if (uVar5 == 0) break;
          uVar5 = uVar5 - 1;
          pcVar1 = pcVar8;
          pcVar8 = pcVar8 + 1;
        } while (*pcVar1 != '\0');
        uVar5 = ~uVar5;
        pcVar8 = pcVar8 + -uVar5;
        iVar3 = -1;
        do {
          if (iVar3 == 0) break;
          iVar3 = iVar3 + -1;
          pcVar1 = pcVar9;
          pcVar9 = pcVar9 + 1;
        } while (*pcVar1 != '\0');
        pcVar9 = pcVar9 + -1;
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
        unaff_CS = (char *)0x1000;
        iVar3 = _stat(local_b4);
        if (iVar3 == 0) {
          iStack_6 = 1;
        }
      }
      local_4 = local_4 + 1;
    } while ((local_4 < 0x1a) && (pcVar9 = unaff_CS, iStack_6 == 0));
    uVar11 = (undefined2)((ulong)DAT_1030_0018 >> 0x10);
    iVar3 = DAT_1030_0020;
    if (local_8 == 0) {
      uVar10 = app_LoadString((int)DAT_1030_0018,uVar11,0x1b68);
      uVar13 = 0x1008;
      uVar12 = 0x3606;
      uVar11 = 0x2000;
      goto LAB_1008_201c;
    }
    if (iStack_6 == 0) {
      uVar10 = app_LoadString((int)DAT_1030_0018,uVar11,0x1b69);
      unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      iVar4 = MESSAGEBOX(0x1008,0x2005,0x3606,0x1008,uVar10);
      if (iVar4 == 2) goto LAB_1008_2021;
    }
  } while (iStack_6 == 0);
  pcVar8 = (char *)&DAT_1030_15a6;
  pcVar9 = local_b4;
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
  pcVar8 = (char *)0x39ac;
  pcVar9 = local_b4;
  uVar5 = 0xffff;
  do {
    if (uVar5 == 0) break;
    uVar5 = uVar5 - 1;
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 1;
  } while (*pcVar1 != '\0');
  uVar5 = ~uVar5;
  pcVar8 = pcVar8 + -uVar5;
  iVar7 = -1;
  do {
    if (iVar7 == 0) break;
    iVar7 = iVar7 + -1;
    pcVar1 = pcVar9;
    pcVar9 = pcVar9 + 1;
  } while (*pcVar1 != '\0');
  pcVar9 = pcVar9 + -1;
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
  pcVar8 = (char *)0x39ae;
  pcVar9 = local_b4;
  uVar5 = 0xffff;
  do {
    if (uVar5 == 0) break;
    uVar5 = uVar5 - 1;
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 1;
  } while (*pcVar1 != '\0');
  uVar5 = ~uVar5;
  pcVar8 = pcVar8 + -uVar5;
  iVar7 = -1;
  do {
    if (iVar7 == 0) break;
    iVar7 = iVar7 + -1;
    pcVar1 = pcVar9;
    pcVar9 = pcVar9 + 1;
  } while (*pcVar1 != '\0');
  pcVar9 = pcVar9 + -1;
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
  uVar12 = 0x1fe8;
  iVar7 = game_ReloadVep((TakePlayer *)*(undefined4 *)((int)DAT_1030_0018 + 8),local_b4,pcVar14);
  if (iVar7 == 0) {
    iVar3 = 0x1008;
    uVar10 = 0x39b81008;
    uVar13 = 0x3606;
    uVar11 = 0;
    iVar7 = DAT_1030_0020;
LAB_1008_201c:
    MESSAGEBOX(0x1008,uVar11,uVar12,uVar13,uVar10);
LAB_1008_2021:
    if (DAT_1030_0022 != 0) {
      DESTROYWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,DAT_1030_0022,iVar3,
                    iVar7);
      DAT_1030_0022 = 0;
      *(undefined2 *)((int)DAT_1030_001c + 0x16) = 0;
    }
    DESTROYWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,DAT_1030_0020,iVar3,iVar7
                 );
    return;
  }
  pcVar8 = (char *)0x39f8;
  pcVar9 = local_b4;
  uVar5 = 0xffff;
  do {
    if (uVar5 == 0) break;
    uVar5 = uVar5 - 1;
    pcVar14 = pcVar8;
    pcVar8 = pcVar8 + 1;
  } while (*pcVar14 != '\0');
  uVar5 = ~uVar5;
  pcVar8 = pcVar8 + -uVar5;
  for (uVar6 = uVar5 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
    pcVar1 = pcVar9;
    pcVar9 = pcVar9 + 2;
    pcVar14 = pcVar8;
    pcVar8 = pcVar8 + 2;
    *(undefined2 *)pcVar1 = *(undefined2 *)pcVar14;
  }
  for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
    pcVar1 = pcVar9;
    pcVar9 = pcVar9 + 1;
    pcVar14 = pcVar8;
    pcVar8 = pcVar8 + 1;
    *pcVar1 = *pcVar14;
  }
  local_12[2] = 0;
  uVar10 = *(undefined4 *)((int)DAT_1030_0018 + 8);
  app_RestartGame((int)uVar10,(int)((ulong)uVar10 >> 0x10),2);
  uVar10 = *(undefined4 *)((int)DAT_1030_0018 + 0xc);
  dlg_SetPath08c((int)uVar10,(int)((ulong)uVar10 >> 0x10),local_12,unaff_SS);
  uVar10 = *(undefined4 *)((int)DAT_1030_0018 + 0x18);
  dat_OpenByName((int)uVar10,(int)((ulong)uVar10 >> 0x10),local_b4,unaff_SS);
  DAT_1030_00e6 = 1;
  return;
}



// ==== 1008:20ba  ?PATHDLG@@ZCHIIGJ@Z ====

/* WARNING: Type propagation algorithm not settling */
/* WARNING: Restarted to delay deadcode elimination for space: ram */

undefined2 __stdcall16far
_PATHDLG__ZCHIIGJ_Z(undefined2 param_1,undefined2 param_2,uint param_3,int param_4,
                   undefined2 param_5)

{
  char *pcVar1;
  char *pcVar2;
  undefined4 *puVar3;
  undefined1 *puVar4;
  undefined2 uVar5;
  uint uVar6;
  uint uVar7;
  int iVar8;
  undefined2 extraout_DX;
  undefined2 extraout_DX_00;
  int extraout_DX_01;
  int iVar9;
  int extraout_DX_02;
  int extraout_DX_03;
  int extraout_DX_04;
  int extraout_DX_05;
  int extraout_DX_06;
  int extraout_DX_07;
  char *pcVar10;
  undefined4 *puVar11;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined4 uVar12;
  char *pcVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 in_stack_0000ff04;
  char *pcVar17;
  undefined2 uVar18;
  char local_ec [132];
  undefined4 local_68;
  undefined2 local_64;
  undefined2 local_60;
  undefined2 local_5e;
  char *local_50;
  undefined2 local_4e;
  undefined2 local_4c;
  undefined2 local_4a;
  undefined2 local_3c;
  undefined2 local_3a;
  undefined2 local_38;
  undefined2 local_36;
  char local_20 [20];
  undefined1 local_c [6];
  undefined4 local_6;
  
  if (param_4 == 0x110) {
    DAT_1030_0024 = param_5;
    DAT_1030_1c46 = 0;
    DAT_1030_1bc2 = 0;
    DAT_1030_1b3e = 0;
    DAT_1030_1aba = 0;
    DAT_1030_1a36 = '\0';
    local_c[0] = 0;
    DAT_1030_1dd2 = 0;
    DAT_1030_1d4e = 0;
    DAT_1030_1cca = 0;
    GETPRIVATEPROFILESTRING
              (unaff_CS,0x38e0,0x1008,0x83,(char *)&DAT_1030_1a36,0x1030,0x3a04,0x1008,0x3a10,0x1008
               ,0x3a16);
    GETPRIVATEPROFILESTRING();
    GETPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,0x83,
               (undefined1 *)&DAT_1030_1b3e,0x1030,0x3a04,0x1008,0x3a20,0x1008,0x3a16);
    GETPRIVATEPROFILESTRING();
    GETPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,0x83,
               (undefined1 *)&DAT_1030_1c46,0x1030,0x3a04,0x1008,0x3a2c,0x1008,0x3a16);
    GETPRIVATEPROFILESTRING();
    uVar16 = 0x1008;
    GETPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,0x83,
               (undefined1 *)&DAT_1030_1d4e,0x1030,0x3a04,0x1008,0x3a38,0x1008,0x3a16);
    uVar15 = 0x1008;
    GETPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,0x83,
               (undefined1 *)&DAT_1030_1dd2,0x1030,0x3a04,0x1008,0x3a44,0x1008,0x3a16);
    uVar14 = 0x1008;
    GETPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,0x83,local_c,
               unaff_SS,0x399c,0x1008,0x3a4e,0x1008,0x3a16);
    uVar5 = param_5;
    uVar18 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3ed);
    SETWINDOWTEXT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,(char *)&DAT_1030_1a36,
                  0x1030,uVar18,uVar5,uVar14,uVar15,uVar16);
    uVar5 = GETDLGITEM();
    SETWINDOWTEXT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                  (undefined1 *)&DAT_1030_1aba,0x1030,uVar5);
    uVar5 = param_5;
    uVar18 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3f1);
    SETWINDOWTEXT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                  (undefined1 *)&DAT_1030_1b3e,0x1030,uVar18,uVar5);
    uVar5 = param_5;
    uVar18 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3f3);
    SETWINDOWTEXT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                  (undefined1 *)&DAT_1030_1bc2,0x1030,uVar18,uVar5);
    uVar5 = param_5;
    uVar18 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3f5);
    SETWINDOWTEXT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                  (undefined1 *)&DAT_1030_1c46,0x1030,uVar18,uVar5);
    uVar5 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3fd);
    SETWINDOWTEXT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                  (undefined1 *)&DAT_1030_1cca,0x1030,uVar5);
    uVar5 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x400);
    SETWINDOWTEXT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                  (undefined1 *)&DAT_1030_1d4e,0x1030,uVar5);
    uVar5 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x403);
    SETWINDOWTEXT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                  (undefined1 *)&DAT_1030_1dd2,0x1030,uVar5,param_5);
    DAT_1030_00ea = lib_crt_1000_3848(local_c);
    CHECKDLGBUTTON(0x1000,DAT_1030_00ea,0x3fc);
    uVar5 = extraout_DX;
    _chdrive(DAT_1030_1a36 + -0x40);
    pcVar10 = (char *)&DAT_1030_1a36;
    pcVar17 = local_ec;
    uVar6 = 0xffff;
    do {
      if (uVar6 == 0) break;
      uVar6 = uVar6 - 1;
      pcVar13 = pcVar10;
      pcVar10 = pcVar10 + 1;
    } while (*pcVar13 != '\0');
    uVar6 = ~uVar6;
    pcVar10 = pcVar10 + -uVar6;
    for (uVar7 = uVar6 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
      pcVar1 = pcVar17;
      pcVar17 = pcVar17 + 2;
      pcVar13 = pcVar10;
      pcVar10 = pcVar10 + 2;
      *(undefined2 *)pcVar1 = *(undefined2 *)pcVar13;
    }
    for (uVar6 = (uint)((uVar6 & 1) != 0); uVar6 != 0; uVar6 = uVar6 - 1) {
      pcVar1 = pcVar17;
      pcVar17 = pcVar17 + 1;
      pcVar13 = pcVar10;
      pcVar10 = pcVar10 + 1;
      *pcVar1 = *pcVar13;
    }
    puVar4 = (undefined1 *)lib_crt_1000_0900(local_ec);
    *puVar4 = 0;
    _chdir(0x1000,local_ec);
    if (DAT_1030_00ea == 0) {
      GETDLGITEM(0x1000,0x3f5);
      ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
      GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3fb);
      ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
      GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3f6);
      ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
      GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3fd);
      ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
      GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3ff);
      ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
      GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3fe);
      ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
      GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x400);
      ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
      GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x401);
      ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
      GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x402);
      ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
      DAT_1030_00ea = 0;
      return 1;
    }
    GETDLGITEM(0x1000,0x3f5);
    ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
    GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3fb);
    ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
    GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3f6);
    ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
    GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3fd);
    ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
    GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3ff);
    ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
    GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3fe);
    ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
    GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x400);
    ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
    GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x401);
    ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
    GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x402);
    ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
    DAT_1030_00ea = 1;
    return 1;
  }
  if (param_4 != 0x111) {
    return 0;
  }
  if (param_3 == 0x3fa) {
    puVar11 = &local_68;
    for (iVar8 = 0x12; iVar8 != 0; iVar8 = iVar8 + -1) {
      puVar3 = puVar11;
      puVar11 = puVar11 + 1;
      *puVar3 = 0;
    }
    local_68._0_2_ = 0x48;
    local_68._2_2_ = 0;
    local_64 = DAT_1030_0024;
    local_60 = 0x3ae6;
    local_5e = 0x1008;
    local_50 = (char *)&DAT_1030_1bc2;
    local_4e = 0x1030;
    local_4c = 0x83;
    local_4a = 0;
    local_3c = 0x3b02;
    local_3a = 0x1008;
    local_38 = 0x1800;
    local_36 = 0;
    iVar8 = GETOPENFILENAME(unaff_CS,&local_68);
    if (iVar8 == 0) {
      DAT_1030_00e6 = 1;
      return 0;
    }
    uVar5 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3f3);
    uVar12 = CONCAT22(param_5,uVar5);
    pcVar17 = (char *)&DAT_1030_1bc2;
LAB_1008_2d5f:
    SETWINDOWTEXT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,pcVar17,0x1030,uVar12);
    DAT_1030_00e6 = 1;
    return 0;
  }
  if (0x3fa < param_3) {
    if (param_3 == 0x3fb) {
      puVar11 = &local_68;
      for (iVar8 = 0x12; iVar8 != 0; iVar8 = iVar8 + -1) {
        puVar3 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar3 = 0;
      }
      local_68._0_2_ = 0x48;
      local_68._2_2_ = 0;
      local_64 = DAT_1030_0024;
      local_60 = 0x3b12;
      local_5e = 0x1008;
      local_50 = (char *)&DAT_1030_1c46;
      local_4e = 0x1030;
      local_4c = 0x83;
      local_4a = 0;
      local_3c = 0x3b32;
      local_3a = 0x1008;
      local_38 = 0x1800;
      local_36 = 0;
      iVar8 = GETOPENFILENAME(unaff_CS,&local_68);
      if (iVar8 == 0) {
        DAT_1030_00e6 = 1;
        return 0;
      }
      uVar5 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3f5);
      uVar12 = CONCAT22(param_5,uVar5);
      pcVar17 = (char *)&DAT_1030_1c46;
    }
    else {
      if (param_3 == 0x3fc) {
        iVar8 = ISDLGBUTTONCHECKED(unaff_CS,0x3fc);
        if (iVar8 == 0) {
          GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3f5);
          ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
          GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3fb);
          ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
          GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3f6);
          ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
          GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3fd);
          ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
          GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3ff);
          ENABLEWINDOW();
          GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3fe);
          ENABLEWINDOW();
          GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x400);
          ENABLEWINDOW();
          GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x401);
          ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
          GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x402);
          ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0);
          DAT_1030_00e6 = 1;
          DAT_1030_00ea = 0;
          return 0;
        }
        GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3f5);
        ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
        GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3fb);
        ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
        GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3f6);
        ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
        GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3fd);
        ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
        GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3ff);
        ENABLEWINDOW();
        GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3fe);
        ENABLEWINDOW();
        GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x400);
        ENABLEWINDOW();
        GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x401);
        ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
        GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x402);
        ENABLEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
        DAT_1030_00e6 = 1;
        DAT_1030_00ea = 1;
        return 0;
      }
      if (param_3 == 0x3ff) {
        puVar11 = &local_68;
        for (iVar8 = 0x12; iVar8 != 0; iVar8 = iVar8 + -1) {
          puVar3 = puVar11;
          puVar11 = puVar11 + 1;
          *puVar3 = 0;
        }
        local_68._0_2_ = 0x48;
        local_68._2_2_ = 0;
        local_64 = DAT_1030_0024;
        local_60 = 0x3b40;
        local_5e = 0x1008;
        local_50 = (char *)&DAT_1030_1cca;
        local_4e = 0x1030;
        local_4c = 0x83;
        local_4a = 0;
        local_3c = 0x3b50;
        local_3a = 0x1008;
        local_38 = 0x1800;
        local_36 = 0;
        iVar8 = GETOPENFILENAME(unaff_CS,&local_68);
        if (iVar8 == 0) {
          DAT_1030_00e6 = 1;
          return 0;
        }
        uVar5 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3fd);
        uVar12 = CONCAT22(param_5,uVar5);
        pcVar17 = (char *)&DAT_1030_1cca;
      }
      else if (param_3 == 0x401) {
        puVar11 = &local_68;
        for (iVar8 = 0x12; iVar8 != 0; iVar8 = iVar8 + -1) {
          puVar3 = puVar11;
          puVar11 = puVar11 + 1;
          *puVar3 = 0;
        }
        local_68._0_2_ = 0x48;
        local_68._2_2_ = 0;
        local_64 = DAT_1030_0024;
        local_60 = 0x3ae6;
        local_5e = 0x1008;
        local_50 = (char *)&DAT_1030_1d4e;
        local_4e = 0x1030;
        local_4c = 0x83;
        local_4a = 0;
        local_3c = 0x3b62;
        local_3a = 0x1008;
        local_38 = 0x1800;
        local_36 = 0;
        iVar8 = GETOPENFILENAME(unaff_CS,&local_68);
        if (iVar8 == 0) {
          DAT_1030_00e6 = 1;
          return 0;
        }
        uVar5 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x400);
        uVar12 = CONCAT22(param_5,uVar5);
        pcVar17 = (char *)&DAT_1030_1d4e;
      }
      else {
        if (param_3 != 0x404) {
          DAT_1030_00e6 = 1;
          return 0;
        }
        puVar11 = &local_68;
        for (iVar8 = 0x12; iVar8 != 0; iVar8 = iVar8 + -1) {
          puVar3 = puVar11;
          puVar11 = puVar11 + 1;
          *puVar3 = 0;
        }
        local_68._0_2_ = 0x48;
        local_68._2_2_ = 0;
        local_64 = DAT_1030_0024;
        local_60 = 0x3b76;
        local_5e = 0x1008;
        local_50 = (char *)&DAT_1030_1dd2;
        local_4e = 0x1030;
        local_4c = 0x83;
        local_4a = 0;
        local_3c = 0x3b98;
        local_3a = 0x1008;
        local_38 = 0x1800;
        local_36 = 0;
        iVar8 = GETOPENFILENAME(unaff_CS,&local_68);
        if (iVar8 == 0) {
          DAT_1030_00e6 = 1;
          return 0;
        }
        uVar5 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x403);
        uVar12 = CONCAT22(param_5,uVar5);
        pcVar17 = (char *)&DAT_1030_1dd2;
      }
    }
    goto LAB_1008_2d5f;
  }
  if (param_3 != 1) {
    if (param_3 == 2) {
      ENDDIALOG(unaff_CS,0);
      DAT_1030_0024 = 0;
      return 1;
    }
    if (param_3 == 0x3f7) {
      puVar11 = &local_68;
      for (iVar8 = 0x12; iVar8 != 0; iVar8 = iVar8 + -1) {
        puVar3 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar3 = 0;
      }
      local_68._0_2_ = 0x48;
      local_68._2_2_ = 0;
      local_64 = DAT_1030_0024;
      local_60 = 0x3a54;
      local_5e = 0x1008;
      local_50 = (char *)&DAT_1030_1a36;
      local_4e = 0x1030;
      local_4c = 0x83;
      local_4a = 0;
      local_3c = 0x3a76;
      local_3a = 0x1008;
      local_38 = 0x1800;
      local_36 = 0;
      iVar8 = GETOPENFILENAME(unaff_CS,&local_68);
      if (iVar8 == 0) {
        DAT_1030_00e6 = 1;
        return 0;
      }
      uVar5 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3ed);
      uVar12 = CONCAT22(param_5,uVar5);
      pcVar17 = (char *)&DAT_1030_1a36;
    }
    else if (param_3 == 0x3f8) {
      puVar11 = &local_68;
      for (iVar8 = 0x12; iVar8 != 0; iVar8 = iVar8 + -1) {
        puVar3 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar3 = 0;
      }
      local_68._0_2_ = 0x48;
      local_68._2_2_ = 0;
      local_64 = DAT_1030_0024;
      local_60 = 0x3a86;
      local_5e = 0x1008;
      local_50 = (char *)&DAT_1030_1aba;
      local_4e = 0x1030;
      local_4c = 0x83;
      local_4a = 0;
      local_3c = 0x3aa2;
      local_3a = 0x1008;
      local_38 = 0x1800;
      local_36 = 0;
      iVar8 = GETOPENFILENAME(unaff_CS,&local_68);
      if (iVar8 == 0) {
        DAT_1030_00e6 = 1;
        return 0;
      }
      uVar5 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3ef);
      uVar12 = CONCAT22(param_5,uVar5);
      pcVar17 = (char *)&DAT_1030_1aba;
    }
    else {
      if (param_3 != 0x3f9) {
        DAT_1030_00e6 = 1;
        return 0;
      }
      puVar11 = &local_68;
      for (iVar8 = 0x12; iVar8 != 0; iVar8 = iVar8 + -1) {
        puVar3 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar3 = 0;
      }
      local_68._0_2_ = 0x48;
      local_68._2_2_ = 0;
      local_64 = DAT_1030_0024;
      local_60 = 0x3ab6;
      local_5e = 0x1008;
      local_50 = (char *)&DAT_1030_1b3e;
      local_4e = 0x1030;
      local_4c = 0x83;
      local_4a = 0;
      local_3c = 0x3ad4;
      local_3a = 0x1008;
      local_38 = 0x1800;
      local_36 = 0;
      iVar8 = GETOPENFILENAME(unaff_CS,&local_68);
      if (iVar8 == 0) {
        DAT_1030_00e6 = 1;
        return 0;
      }
      uVar5 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x3f1);
      uVar12 = CONCAT22(param_5,uVar5);
      pcVar17 = (char *)&DAT_1030_1b3e;
    }
    goto LAB_1008_2d5f;
  }
  app_RestartGame(*(undefined4 *)((int)DAT_1030_0018 + 8),DAT_1030_00ea != 0);
  uVar18 = 0x1030;
  uVar5 = 0x254b;
  iVar8 = _LOPEN(0x1010,0x40,(char *)&DAT_1030_1a36);
  if (iVar8 == -1) {
LAB_1008_255b:
    MESSAGEBOX((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0x3606,0x1008,
               in_stack_0000ff04,uVar5);
  }
  else {
    _LCLOSE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar8,uVar18);
    if (DAT_1030_00ea != 0) {
      uVar12 = CONCAT22(iVar8,0x1030);
      iVar8 = _LOPEN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x40,
                     (undefined1 *)&DAT_1030_1c46);
      if (iVar8 == -1) {
        uVar5 = 0x1008;
        in_stack_0000ff04 = 0x3be4;
        goto LAB_1008_255b;
      }
      _LCLOSE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar8,uVar12);
    }
    ENDDIALOG((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
    DAT_1030_0024 = 0;
    WRITEPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,
               (char *)&DAT_1030_1a36,0x1030,0x3a10,0x1008,0x3a16);
    WRITEPRIVATEPROFILESTRING();
    WRITEPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,
               (undefined1 *)&DAT_1030_1b3e,0x1030,0x3a20,0x1008,0x3a16);
    WRITEPRIVATEPROFILESTRING();
    WRITEPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,
               (undefined1 *)&DAT_1030_1c46,0x1030,0x3a2c,0x1008,0x3a16);
    WRITEPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,
               (undefined1 *)&DAT_1030_1cca,0x1030,0x3a30,0x1008,0x3a16);
    WRITEPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,
               (undefined1 *)&DAT_1030_1d4e,0x1030,0x3a38,0x1008,0x3a16);
    uVar5 = 0x1008;
    WRITEPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,
               (undefined1 *)&DAT_1030_1dd2,0x1030,0x3a44,0x1008,0x3a16);
    pcVar13 = (char *)CONCAT22(uVar5,(char *)0x1008);
    uVar12 = 0x3a161008;
    uVar14 = 0x3a4e;
    uVar5 = extraout_DX_00;
    uVar18 = lib_crt_1000_7ff0(DAT_1030_00ea,local_c);
    WRITEPRIVATEPROFILESTRING(0x1000,0x38e0,0x1008,uVar18,uVar5,uVar14,uVar12);
    iVar9 = extraout_DX_01;
    puVar4 = (undefined1 *)_fstrrchr();
    local_6 = (undefined1 *)CONCAT22(iVar9,puVar4);
    iVar8 = 0;
    if (iVar9 != 0 || puVar4 != (undefined1 *)0x0) {
      pcVar10 = puVar4 + 1;
      pcVar17 = local_20;
      uVar6 = 0xffff;
      do {
        if (uVar6 == 0) break;
        uVar6 = uVar6 - 1;
        pcVar1 = pcVar10;
        pcVar10 = pcVar10 + 1;
      } while (*pcVar1 != '\0');
      uVar6 = ~uVar6;
      pcVar10 = pcVar10 + -uVar6;
      for (uVar7 = uVar6 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
        pcVar2 = pcVar17;
        pcVar17 = pcVar17 + 2;
        pcVar1 = pcVar10;
        pcVar10 = pcVar10 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar6 = (uint)((uVar6 & 1) != 0); uVar6 != 0; uVar6 = uVar6 - 1) {
        pcVar2 = pcVar17;
        pcVar17 = pcVar17 + 1;
        pcVar1 = pcVar10;
        pcVar10 = pcVar10 + 1;
        *pcVar2 = *pcVar1;
      }
      *local_6 = 0;
      dlg_SetPath29c(*(undefined4 *)((int)DAT_1030_0018 + 0xc),(char *)&DAT_1030_1a36,0x1030);
      iVar8 = extraout_DX_02;
    }
    puVar4 = (undefined1 *)_fstrrchr();
    local_6 = (undefined1 *)CONCAT22(iVar8,(undefined1 *)local_6);
    iVar9 = 0;
    if (iVar8 != 0 || puVar4 != (undefined1 *)0x0) {
      *puVar4 = 0;
      dlg_SetPath110(*(undefined4 *)((int)DAT_1030_0018 + 0xc),(undefined1 *)&DAT_1030_1aba,0x1030);
      iVar9 = extraout_DX_03;
    }
    puVar4 = (undefined1 *)_fstrrchr();
    local_6 = (undefined1 *)CONCAT22(iVar9,(undefined1 *)local_6);
    iVar8 = 0;
    if (iVar9 != 0 || puVar4 != (undefined1 *)0x0) {
      *puVar4 = 0;
      dlg_SetPath194(*(undefined4 *)((int)DAT_1030_0018 + 0xc),(undefined1 *)&DAT_1030_1b3e,0x1030);
      iVar8 = extraout_DX_04;
    }
    puVar4 = (undefined1 *)_fstrrchr();
    local_6 = (undefined1 *)CONCAT22(iVar8,(undefined1 *)local_6);
    iVar9 = 0;
    if (iVar8 != 0 || puVar4 != (undefined1 *)0x0) {
      *puVar4 = 0;
      dlg_SetPath218(*(undefined4 *)((int)DAT_1030_0018 + 0xc),(undefined1 *)&DAT_1030_1bc2,0x1030);
      iVar9 = extraout_DX_05;
    }
    puVar4 = (undefined1 *)_fstrrchr();
    local_6 = (undefined1 *)CONCAT22(iVar9,(undefined1 *)local_6);
    iVar8 = 0;
    if (iVar9 != 0 || puVar4 != (undefined1 *)0x0) {
      *puVar4 = 0;
      dlg_SetPathB(*(undefined4 *)((int)DAT_1030_0018 + 0xc),(undefined1 *)&DAT_1030_1d4e,0x1030);
      iVar8 = extraout_DX_06;
    }
    puVar4 = (undefined1 *)_fstrrchr();
    local_6 = (undefined1 *)CONCAT22(iVar8,(undefined1 *)local_6);
    iVar9 = 0;
    if (iVar8 != 0 || puVar4 != (undefined1 *)0x0) {
      *puVar4 = 0;
      dlg_SetPathC(*(undefined4 *)((int)DAT_1030_0018 + 0xc),(undefined1 *)&DAT_1030_1dd2,0x1030);
      iVar9 = extraout_DX_07;
    }
    if (DAT_1030_00ea == 0) {
      take_JumpToTake((TakePlayer *)*(undefined4 *)((int)DAT_1030_0018 + 8),
                      (char *)CONCAT22(unaff_SS,local_20));
    }
    else {
      puVar4 = (undefined1 *)_fstrrchr();
      local_6 = (undefined1 *)CONCAT22(iVar9,(undefined1 *)local_6);
      if (iVar9 != 0 || puVar4 != (undefined1 *)0x0) {
        *puVar4 = 0;
        dlg_SetPath320(*(undefined4 *)((int)DAT_1030_0018 + 0xc),(undefined1 *)&DAT_1030_1cca,0x1030
                      );
      }
      game_ReloadVep((TakePlayer *)*(undefined4 *)((int)DAT_1030_0018 + 8),
                     (undefined1 *)&DAT_1030_1c46,pcVar13);
    }
  }
  return 1;
}



// ==== 1008:2d72  ?JUMPDLG@@ZCHIIGJ@Z ====

undefined2 __stdcall16far
_JUMPDLG__ZCHIIGJ_Z(undefined2 param_1,undefined2 param_2,int param_3,int param_4,undefined2 param_5
                   )

{
  undefined4 *puVar1;
  int iVar2;
  undefined2 unaff_SI;
  undefined4 *puVar3;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined2 uVar4;
  undefined1 local_3e;
  undefined4 local_3d [14];
  
  local_3e = 0;
  puVar3 = local_3d;
  for (iVar2 = 0xe; iVar2 != 0; iVar2 = iVar2 + -1) {
    puVar1 = puVar3;
    puVar3 = puVar3 + 1;
    *puVar1 = 0;
  }
  *(undefined2 *)puVar3 = 0;
  *(undefined1 *)(undefined2 *)((int)puVar3 + 2) = 0;
  if (param_4 != 0x110) {
    if (param_4 != 0x111) {
      return 0;
    }
    if (param_3 == 1) {
      game_Pause(DAT_1030_0018,unaff_SI);
      uVar4 = param_5;
      GETDLGITEMTEXT(0x1008,0x3c,&local_3e,unaff_SS,0x402);
      vetnode_AppendName((VetNode *)((Game *)DAT_1030_0018)->vm,&local_3e,CONCAT22(unaff_SI,uVar4));
      vet_JumpToNode(((Game *)DAT_1030_0018)->vm);
      unaff_CS = 0x1008;
      timer_Resume((Game *)DAT_1030_0018,(int)((ulong)DAT_1030_0018 >> 0x10));
    }
    else {
      if (param_3 != 2) {
        return 0;
      }
      param_5 = 0;
    }
    ENDDIALOG(unaff_CS,param_5);
  }
  return 1;
}



// ==== 1008:2e1a  ?GOBDLG@@ZCHIIGJ@Z ====

/* WARNING: Type propagation algorithm not settling */

undefined2 __stdcall16far
_GOBDLG__ZCHIIGJ_Z(undefined2 param_1,undefined2 param_2,int param_3,int param_4,undefined2 param_5)

{
  char *pcVar1;
  undefined4 *puVar2;
  undefined4 uVar3;
  undefined1 *puVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  int extraout_DX;
  int iVar8;
  int extraout_DX_00;
  int extraout_DX_01;
  int extraout_DX_02;
  int extraout_DX_03;
  int extraout_DX_04;
  int extraout_DX_05;
  int extraout_DX_06;
  int extraout_DX_07;
  char *pcVar9;
  char *pcVar10;
  undefined4 *puVar11;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined2 uVar12;
  undefined4 in_stack_0000fee0;
  char *pcVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  char local_10e [132];
  undefined4 local_8a;
  undefined2 local_86;
  undefined2 local_82;
  undefined2 local_80;
  undefined1 *local_72;
  undefined2 local_70;
  undefined2 local_6e;
  undefined2 local_6c;
  undefined2 local_5e;
  undefined2 local_5c;
  undefined2 local_5a;
  undefined2 local_58;
  undefined1 local_42;
  undefined4 local_41 [14];
  undefined4 local_6;
  
  uVar15 = (undefined2)((ulong)in_stack_0000fee0 >> 0x10);
  local_42 = 0;
  puVar11 = local_41;
  for (iVar5 = 0xe; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar2 = puVar11;
    puVar11 = puVar11 + 1;
    *puVar2 = 0;
  }
  *(undefined2 *)puVar11 = 0;
  *(undefined1 *)(undefined2 *)((int)puVar11 + 2) = 0;
  if (param_4 == 0x110) {
    DAT_1030_1c46 = 0;
    DAT_1030_1bc2 = 0;
    DAT_1030_1b3e = 0;
    DAT_1030_1aba = 0;
    DAT_1030_1a36 = 0;
    DAT_1030_1eda = 0;
    DAT_1030_1e56 = 0;
    DAT_1030_1dd2 = 0;
    DAT_1030_1d4e = 0;
    DAT_1030_1cca = 0;
    GETPRIVATEPROFILESTRING
              (unaff_CS,0x38e0,0x1008,0x83,(undefined1 *)&DAT_1030_1a36,0x1030,0x3a04,0x1008,0x3a10,
               0x1008,0x3a16);
    GETPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,0x83,
               (undefined1 *)&DAT_1030_1aba,0x1030,0x3a04,0x1008,0x3a1c,0x1008,0x3a16);
    GETPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,0x83,
               (undefined1 *)&DAT_1030_1b3e,0x1030,0x3a04,0x1008,0x3a20,0x1008,0x3a16);
    GETPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,0x83,
               (undefined1 *)&DAT_1030_1bc2,0x1030,0x3a04,0x1008,0x3a26,0x1008,0x3a16);
    GETPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,0x83,
               (undefined1 *)&DAT_1030_1c46,0x1030,0x3a04,0x1008,0x3a2c,0x1008,0x3a16);
    GETPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,0x83,
               (undefined1 *)&DAT_1030_1cca,0x1030,0x3a04,0x1008,0x3a30,0x1008,0x3a16);
    GETPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,0x83,
               (undefined1 *)&DAT_1030_1d4e,0x1030,0x3a04,0x1008,0x3a38,0x1008,0x3a16);
    uVar12 = 0x1008;
    GETPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,0x83,
               (undefined1 *)&DAT_1030_1dd2,0x1030,0x3a04,0x1008,0x3a44,0x1008,0x3a16);
    uVar16 = 0x1008;
    GETPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,0x83,
               (undefined1 *)&DAT_1030_1e56,0x1030,0x3a04,0x1008,0x3c1e,0x1008,0x3a16);
    uVar14 = 0x1008;
    GETPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,0x83,
               (undefined1 *)&DAT_1030_1eda,0x1030,0x3a04,0x1008,0x3c24,0x1008,0x3a16);
    uVar15 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x403);
    SETWINDOWTEXT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                  (undefined1 *)&DAT_1030_1e56,0x1030,uVar15,param_5,uVar14,uVar16,uVar12);
    uVar15 = GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x404);
    SETWINDOWTEXT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                  (undefined1 *)&DAT_1030_1eda,0x1030,uVar15);
    return 1;
  }
  if (param_4 != 0x111) {
    return 0;
  }
  if (param_3 != 1) {
    if (param_3 == 2) {
      ENDDIALOG(unaff_CS,0);
      return 1;
    }
    if (param_3 == 0x405) {
      puVar11 = &local_8a;
      for (iVar5 = 0x12; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar2 = 0;
      }
      local_8a._0_2_ = 0x48;
      local_8a._2_2_ = 0;
      local_86 = DAT_1030_0024;
      local_82 = 0x3c2a;
      local_80 = 0x1008;
      local_72 = (undefined1 *)&DAT_1030_1e56;
      local_70 = 0x1030;
      local_6e = 0x83;
      local_6c = 0;
      local_5e = 0x3c44;
      local_5c = 0x1008;
      local_5a = 0x1800;
      local_58 = 0;
      iVar5 = GETOPENFILENAME(unaff_CS,&local_8a);
      if (iVar5 == 0) {
        return 0;
      }
      GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x403);
    }
    else {
      if (param_3 != 0x406) {
        return 0;
      }
      puVar11 = &local_8a;
      for (iVar5 = 0x12; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar2 = 0;
      }
      local_8a._0_2_ = 0x48;
      local_8a._2_2_ = 0;
      local_86 = DAT_1030_0024;
      local_82 = 0x3c2a;
      local_80 = 0x1008;
      local_72 = (undefined1 *)&DAT_1030_1eda;
      local_70 = 0x1030;
      local_6e = 0x83;
      local_6c = 0;
      local_5e = 0x3c50;
      local_5c = 0x1008;
      local_5a = 0x1800;
      local_58 = 0;
      iVar5 = GETOPENFILENAME(unaff_CS,&local_8a);
      if (iVar5 == 0) {
        return 0;
      }
      GETDLGITEM((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x404);
    }
    SETWINDOWTEXT();
    return 0;
  }
  uVar16 = 0x1030;
  uVar14 = 0x3031;
  iVar5 = _LOPEN(unaff_CS,0x40,(undefined1 *)&DAT_1030_1e56);
  if (iVar5 != -1) {
    _LCLOSE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar5,uVar16);
    uVar15 = 0x1030;
    iVar5 = _LOPEN();
    if (iVar5 != -1) {
      _LCLOSE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar5,uVar15);
      ENDDIALOG((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
      uVar15 = 0x1008;
      WRITEPRIVATEPROFILESTRING
                ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,
                 (undefined1 *)&DAT_1030_1e56,0x1030,0x3c1e,0x1008,0x3a16);
      pcVar13 = (char *)CONCAT22(uVar15,(char *)0x1008);
      WRITEPRIVATEPROFILESTRING
                ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,
                 (undefined1 *)&DAT_1030_1eda,0x1030,0x3c24,0x1008,0x3a16);
      iVar8 = extraout_DX;
      puVar4 = (undefined1 *)_fstrrchr((undefined1 *)&DAT_1030_1a36,0x1030,0x5c,pcVar13,param_5);
      local_6 = (undefined1 *)CONCAT22(iVar8,puVar4);
      iVar5 = 0;
      if (iVar8 != 0 || puVar4 != (undefined1 *)0x0) {
        *local_6 = 0;
        uVar3 = *(undefined4 *)((int)DAT_1030_0018 + 0xc);
        dlg_SetPath29c((int)uVar3,(int)((ulong)uVar3 >> 0x10),(undefined1 *)&DAT_1030_1a36,0x1030);
        iVar5 = extraout_DX_00;
      }
      puVar4 = (undefined1 *)_fstrrchr((undefined1 *)&DAT_1030_1aba,0x1030,0x5c);
      local_6 = (undefined1 *)CONCAT22(iVar5,(undefined1 *)local_6);
      iVar8 = 0;
      if (iVar5 != 0 || puVar4 != (undefined1 *)0x0) {
        *puVar4 = 0;
        uVar3 = *(undefined4 *)((int)DAT_1030_0018 + 0xc);
        dlg_SetPath110((int)uVar3,(int)((ulong)uVar3 >> 0x10),(undefined1 *)&DAT_1030_1aba,0x1030);
        iVar8 = extraout_DX_01;
      }
      puVar4 = (undefined1 *)_fstrrchr((undefined1 *)&DAT_1030_1b3e,0x1030,0x5c);
      local_6 = (undefined1 *)CONCAT22(iVar8,(undefined1 *)local_6);
      iVar5 = 0;
      if (iVar8 != 0 || puVar4 != (undefined1 *)0x0) {
        *puVar4 = 0;
        uVar3 = *(undefined4 *)((int)DAT_1030_0018 + 0xc);
        dlg_SetPath194((int)uVar3,(int)((ulong)uVar3 >> 0x10),(undefined1 *)&DAT_1030_1b3e,0x1030);
        iVar5 = extraout_DX_02;
      }
      puVar4 = (undefined1 *)_fstrrchr((undefined1 *)&DAT_1030_1bc2,0x1030,0x5c);
      local_6 = (undefined1 *)CONCAT22(iVar5,(undefined1 *)local_6);
      iVar8 = 0;
      if (iVar5 != 0 || puVar4 != (undefined1 *)0x0) {
        *puVar4 = 0;
        uVar3 = *(undefined4 *)((int)DAT_1030_0018 + 0xc);
        dlg_SetPath218((int)uVar3,(int)((ulong)uVar3 >> 0x10),(undefined1 *)&DAT_1030_1bc2,0x1030);
        iVar8 = extraout_DX_03;
      }
      puVar4 = (undefined1 *)_fstrrchr((undefined1 *)&DAT_1030_1d4e,0x1030,0x5c);
      local_6 = (undefined1 *)CONCAT22(iVar8,(undefined1 *)local_6);
      iVar5 = 0;
      if (iVar8 != 0 || puVar4 != (undefined1 *)0x0) {
        *puVar4 = 0;
        uVar3 = *(undefined4 *)((int)DAT_1030_0018 + 0xc);
        dlg_SetPathB((int)uVar3,(int)((ulong)uVar3 >> 0x10),(undefined1 *)&DAT_1030_1d4e,0x1030);
        iVar5 = extraout_DX_04;
      }
      puVar4 = (undefined1 *)_fstrrchr((undefined1 *)&DAT_1030_1dd2,0x1030,0x5c);
      local_6 = (undefined1 *)CONCAT22(iVar5,(undefined1 *)local_6);
      if (iVar5 != 0 || puVar4 != (undefined1 *)0x0) {
        *puVar4 = 0;
        uVar3 = *(undefined4 *)((int)DAT_1030_0018 + 0xc);
        dlg_SetPathC((int)uVar3,(int)((ulong)uVar3 >> 0x10),(undefined1 *)&DAT_1030_1dd2,0x1030);
      }
      uVar3 = *(undefined4 *)((int)DAT_1030_0018 + 8);
      app_RestartGame((int)uVar3,(int)((ulong)uVar3 >> 0x10),2);
      iVar5 = extraout_DX_05;
      puVar4 = (undefined1 *)_fstrrchr((undefined1 *)&DAT_1030_1cca,0x1030,0x5c);
      local_6 = (undefined1 *)CONCAT22(iVar5,(undefined1 *)local_6);
      if (iVar5 != 0 || puVar4 != (undefined1 *)0x0) {
        *puVar4 = 0;
        uVar3 = *(undefined4 *)((int)DAT_1030_0018 + 0xc);
        dlg_SetPath320((int)uVar3,(int)((ulong)uVar3 >> 0x10),(undefined1 *)&DAT_1030_1cca,0x1030);
      }
      game_ReloadVep((TakePlayer *)*(undefined4 *)((int)DAT_1030_0018 + 8),
                     (undefined1 *)&DAT_1030_1c46,pcVar13);
      iVar8 = extraout_DX_06;
      puVar4 = (undefined1 *)_fstrrchr((undefined1 *)&DAT_1030_1e56,0x1030,0x5c);
      local_6 = (undefined1 *)CONCAT22(iVar8,(undefined1 *)local_6);
      iVar5 = 0;
      if (iVar8 != 0 || puVar4 != (undefined1 *)0x0) {
        *puVar4 = 0;
        uVar3 = *(undefined4 *)((int)DAT_1030_0018 + 0xc);
        dlg_SetPathD((int)uVar3,(int)((ulong)uVar3 >> 0x10),(undefined1 *)&DAT_1030_1e56,0x1030);
        iVar5 = extraout_DX_07;
      }
      puVar4 = (undefined1 *)_fstrrchr((undefined1 *)&DAT_1030_1eda,0x1030,0x5c);
      local_6 = (undefined1 *)CONCAT22(iVar5,puVar4);
      if (iVar5 != 0 || puVar4 != (undefined1 *)0x0) {
        pcVar9 = puVar4 + 1;
        pcVar10 = local_10e;
        uVar6 = 0xffff;
        do {
          if (uVar6 == 0) break;
          uVar6 = uVar6 - 1;
          pcVar13 = pcVar9;
          pcVar9 = pcVar9 + 1;
        } while (*pcVar13 != '\0');
        uVar6 = ~uVar6;
        pcVar9 = pcVar9 + -uVar6;
        for (uVar7 = uVar6 >> 1; uVar7 != 0; uVar7 = uVar7 - 1) {
          pcVar1 = pcVar10;
          pcVar10 = pcVar10 + 2;
          pcVar13 = pcVar9;
          pcVar9 = pcVar9 + 2;
          *(undefined2 *)pcVar1 = *(undefined2 *)pcVar13;
        }
        for (uVar6 = (uint)((uVar6 & 1) != 0); uVar6 != 0; uVar6 = uVar6 - 1) {
          pcVar1 = pcVar10;
          pcVar10 = pcVar10 + 1;
          pcVar13 = pcVar9;
          pcVar9 = pcVar9 + 1;
          *pcVar1 = *pcVar13;
        }
        *local_6 = 0;
        uVar3 = *(undefined4 *)((int)DAT_1030_0018 + 0xc);
        dlg_SetPath08c((int)uVar3,(int)((ulong)uVar3 >> 0x10),(undefined1 *)&DAT_1030_1eda,0x1030);
        uVar3 = *(undefined4 *)((int)DAT_1030_0018 + 0x18);
        dat_OpenByName((int)uVar3,(int)((ulong)uVar3 >> 0x10),local_10e,unaff_SS);
      }
      DAT_1030_00e6 = 1;
      return 1;
    }
    uVar14 = 0x1008;
    uVar15 = 0x3c94;
  }
  MESSAGEBOX((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0x3606,0x1008,uVar15,uVar14)
  ;
  return 1;
}



// ==== 1008:33da  ?VARDLG@@ZCHIIGJ@Z ====

undefined2 __stdcall16far
_VARDLG__ZCHIIGJ_Z(undefined2 param_1,undefined2 param_2,int param_3,int param_4)

{
  undefined4 *puVar1;
  int iVar2;
  undefined2 unaff_SI;
  undefined4 *puVar3;
  undefined2 unaff_SS;
  char local_3e;
  undefined4 local_3d [14];
  
  local_3e = '\0';
  puVar3 = local_3d;
  for (iVar2 = 0xe; iVar2 != 0; iVar2 = iVar2 + -1) {
    puVar1 = puVar3;
    puVar3 = puVar3 + 1;
    *puVar1 = 0;
  }
  *(undefined2 *)puVar3 = 0;
  *(undefined1 *)(undefined2 *)((int)puVar3 + 2) = 0;
  if (param_4 != 0x110) {
    if (param_4 != 0x111) {
      return 0;
    }
    if (param_3 == 1) {
      game_Pause(DAT_1030_0018,unaff_SI);
      GETDLGITEMTEXT(0x1008,0x3c,&local_3e,unaff_SS,0x409);
      iVar2 = lib_crt_1000_3848();
      GETDLGITEMTEXT();
      vet_FindVariable(((Game *)DAT_1030_0018)->vm,0,iVar2,(char *)CONCAT22(unaff_SS,&local_3e));
      timer_Resume(DAT_1030_0018);
    }
    else if (param_3 != 2) {
      return 0;
    }
    ENDDIALOG();
  }
  return 1;
}



// ==== 1008:3498  app_RunDialog ====

/* [app] DialogBox wrapper (inferred) */

void __cdecl16far app_RunDialog(uint param_1)

{
  undefined1 *puVar1;
  byte *pbVar2;
  char *pcVar3;
  byte *pbVar4;
  undefined2 *puVar5;
  undefined1 uVar6;
  int iVar7;
  uint uVar8;
  char *pcVar9;
  char *pcVar10;
  byte *pbVar11;
  char *pcVar12;
  byte *pbVar13;
  char *unaff_CS;
  bool bVar14;
  bool bVar15;
  
  if ((DAT_1030_001c == (undefined4 *)0x0) ||
     (puVar5 = (undefined2 *)((int)*DAT_1030_001c + 0xdc), (*(code *)*puVar5)(),
     *(int *)((int)(undefined4 *)DAT_1030_001c + 0x18e) == 0)) {
    if (param_1 == 0xd) {
      if (DAT_1030_0276 != 0) {
        pcVar12 = (char *)0x3ccc;
        pbVar11 = (byte *)&DAT_1030_002e;
        uVar8 = 0xffff;
        iVar7 = 0;
        do {
          if (uVar8 == 0) break;
          uVar8 = uVar8 - 1;
          pcVar3 = pcVar12;
          pcVar12 = pcVar12 + 1;
        } while (*pcVar3 != '\0');
        pcVar9 = (char *)~uVar8;
        bVar14 = pcVar12 < pcVar9;
        pbVar13 = (byte *)(pcVar12 + -(int)pcVar9);
        bVar15 = pbVar13 == (byte *)0x0;
        do {
          if (pcVar9 == (char *)0x0) break;
          pcVar9 = pcVar9 + -1;
          pbVar4 = pbVar13;
          pbVar13 = pbVar13 + 1;
          pbVar2 = pbVar11;
          pbVar11 = pbVar11 + 1;
          bVar14 = *pbVar2 < *pbVar4;
          bVar15 = *pbVar2 == *pbVar4;
        } while (bVar15);
        if (!bVar15) {
          iVar7 = (1 - (uint)bVar14) - (uint)(bVar14 != 0);
        }
        pcVar12 = unaff_CS;
        if (iVar7 == 0) {
          pcVar12 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
          DIALOGBOX(unaff_CS,(undefined2 *)&DAT_1030_20ba,0x1008,DAT_1030_0020,0xbf,0);
        }
        pcVar9 = (char *)0x3cd2;
        pbVar11 = (byte *)&DAT_1030_002e;
        uVar8 = 0xffff;
        iVar7 = 0;
        do {
          if (uVar8 == 0) break;
          uVar8 = uVar8 - 1;
          pcVar3 = pcVar9;
          pcVar9 = pcVar9 + 1;
        } while (*pcVar3 != '\0');
        pcVar10 = (char *)~uVar8;
        bVar14 = pcVar9 < pcVar10;
        pbVar13 = (byte *)(pcVar9 + -(int)pcVar10);
        bVar15 = pbVar13 == (byte *)0x0;
        do {
          if (pcVar10 == (char *)0x0) break;
          pcVar10 = pcVar10 + -1;
          pbVar4 = pbVar13;
          pbVar13 = pbVar13 + 1;
          pbVar2 = pbVar11;
          pbVar11 = pbVar11 + 1;
          bVar14 = *pbVar2 < *pbVar4;
          bVar15 = *pbVar2 == *pbVar4;
        } while (bVar15);
        if (!bVar15) {
          iVar7 = (1 - (uint)bVar14) - (uint)(bVar14 != 0);
        }
        pcVar9 = pcVar12;
        if (iVar7 == 0) {
          pcVar9 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
          DIALOGBOX(pcVar12,0x2d72,0x1008,DAT_1030_0020,0x13f,0);
        }
        pcVar12 = (char *)0x3cd8;
        pbVar11 = (byte *)&DAT_1030_002e;
        uVar8 = 0xffff;
        iVar7 = 0;
        do {
          if (uVar8 == 0) break;
          uVar8 = uVar8 - 1;
          pcVar3 = pcVar12;
          pcVar12 = pcVar12 + 1;
        } while (*pcVar3 != '\0');
        pcVar10 = (char *)~uVar8;
        bVar14 = pcVar12 < pcVar10;
        pbVar13 = (byte *)(pcVar12 + -(int)pcVar10);
        bVar15 = pbVar13 == (byte *)0x0;
        do {
          if (pcVar10 == (char *)0x0) break;
          pcVar10 = pcVar10 + -1;
          pbVar4 = pbVar13;
          pbVar13 = pbVar13 + 1;
          pbVar2 = pbVar11;
          pbVar11 = pbVar11 + 1;
          bVar14 = *pbVar2 < *pbVar4;
          bVar15 = *pbVar2 == *pbVar4;
        } while (bVar15);
        if (!bVar15) {
          iVar7 = (1 - (uint)bVar14) - (uint)(bVar14 != 0);
        }
        pcVar12 = pcVar9;
        if (iVar7 == 0) {
          pcVar12 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
          DIALOGBOX(pcVar9,0x2e1a,0x1008,DAT_1030_0020,0x140,0);
        }
        pcVar9 = (char *)0x3cdc;
        pbVar11 = (byte *)&DAT_1030_002e;
        uVar8 = 0xffff;
        iVar7 = 0;
        do {
          if (uVar8 == 0) break;
          uVar8 = uVar8 - 1;
          pcVar3 = pcVar9;
          pcVar9 = pcVar9 + 1;
        } while (*pcVar3 != '\0');
        pcVar10 = (char *)~uVar8;
        bVar14 = pcVar9 < pcVar10;
        pbVar13 = (byte *)(pcVar9 + -(int)pcVar10);
        bVar15 = pbVar13 == (byte *)0x0;
        do {
          if (pcVar10 == (char *)0x0) break;
          pcVar10 = pcVar10 + -1;
          pbVar4 = pbVar13;
          pbVar13 = pbVar13 + 1;
          pbVar2 = pbVar11;
          pbVar11 = pbVar11 + 1;
          bVar14 = *pbVar2 < *pbVar4;
          bVar15 = *pbVar2 == *pbVar4;
        } while (bVar15);
        if (!bVar15) {
          iVar7 = (1 - (uint)bVar14) - (uint)(bVar14 != 0);
        }
        if (iVar7 == 0) {
          DIALOGBOX(pcVar12,0x33da,0x1008,DAT_1030_0020,0x143,0);
        }
      }
      DAT_1030_0060 = 0;
      DAT_1030_002e = 0;
    }
    else {
      uVar6 = tolower(param_1 & 0x7f);
      *(undefined1 *)(DAT_1030_0060 + 0x2e) = uVar6;
      puVar1 = (undefined1 *)(DAT_1030_0060 + 0x2f);
      DAT_1030_0060 = DAT_1030_0060 + 1;
      *puVar1 = 0;
    }
  }
  return;
}



// ==== 1008:3ce0  stage_Init ====

/* [stage] DrawDibOpen; allocates screen DIB; palette; sets animRunning=1 */

Stage * __stdcall16far stage_Init(Stage *stage,short param_2,undefined2 param_3,void *param_4)

{
  short sVar1;
  int iVar2;
  short sVar3;
  short *psVar4;
  long *plVar5;
  undefined2 *puVar6;
  byte *pbVar7;
  undefined1 *puVar8;
  short *psVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined4 uVar13;
  undefined4 local_14;
  int local_10;
  short *local_e;
  undefined2 uStack_c;
  long *local_a;
  int iStack_8;
  short *local_6;
  int iStack_4;
  
  ((Stage *)stage)->initialized = 1;
  (&((Stage *)stage)->f_0506)[0] = 0;
  (&((Stage *)stage)->f_0506)[1] = 0;
  ((Stage *)stage)->running = 1;
  ((Stage *)stage)->animRunning = 1;
  ((Stage *)stage)->palette = param_4;
  *(undefined2 *)&((Stage *)stage)->field_0x42c = param_3;
  ((Stage *)stage)->clipLeft = param_2;
  sVar1 = GETDC();
  ((Stage *)stage)->f_042e = sVar1;
  *(undefined2 *)&((Stage *)stage)->field_0x460 = 0;
  *(undefined2 *)&((Stage *)stage)->field_0x462 = 0;
  sVar1 = GETDEVICECAPS((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,10);
  ((Stage *)stage)->f_046a = sVar1;
  sVar1 = ((Stage *)stage)->f_042e;
  iVar2 = GETDEVICECAPS((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,8);
  ((Stage *)stage)->f_0468 = iVar2;
  ((Stage *)stage)->f_0464 = (iVar2 + -0x280) / 2;
  ((Stage *)stage)->f_0466 = (((Stage *)stage)->f_046a + -0x1e0) / 2;
  uVar12 = 0;
  sVar3 = CREATERECTRGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0,0);
  ((Stage *)stage)->clipRight = sVar3;
  uVar11 = 0;
  sVar3 = CREATERECTRGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0,0);
  ((Stage *)stage)->clipBottom = sVar3;
  uVar10 = stage._2_2_;
  SETRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x28001e0,0,0,
          &((Stage *)stage)->f_0440);
  SETRECTEMPTY((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,&((Stage *)stage)->f_0438,
               stage._2_2_,uVar10,uVar11,uVar12,sVar1);
  SETRECTEMPTY((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
               &((Stage *)stage)->field_0x516,stage._2_2_);
  *(undefined2 *)&((Stage *)stage)->field_0x514 = 0;
  ((Stage *)stage)->drawLoopIndex = 0;
  ((Stage *)stage)->redrawState = 0;
  ((Stage *)stage)->scaleStep = 0;
  ((Stage *)stage)->bgAnimSlot = 0;
  ((Stage *)stage)->bgDirty = 0;
  ((Stage *)stage)->paletteDirty = 0;
  ((Stage *)stage)->bgHandle = 0;
  local_10 = 0;
  _local_6 = (short *)CONCAT22(stage._2_2_,((Stage *)stage)->celHeight);
  _local_a = (long *)CONCAT22(stage._2_2_,((Stage *)stage)->d_56c8);
  _local_e = (short *)CONCAT22(stage._2_2_,((Stage *)stage)->w_5ee8);
  do {
    uVar10 = (undefined2)((ulong)_local_6 >> 0x10);
    psVar4 = (short *)_local_6;
    psVar4[0x2490] = 0;
    uVar11 = (undefined2)((ulong)_local_a >> 0x10);
    plVar5 = (long *)_local_a;
    plVar5[0x1144] = 0;
    psVar4[-0x478] = 0;
    plVar5[-0x340] = 0;
    plVar5[-0x2d8] = 0;
    plVar5[-0x270] = 0;
    *(undefined2 *)_local_a = 0;
    *(undefined2 *)((int)plVar5 + 2) = 0;
    *(undefined2 *)(plVar5 + -0x68) = 0;
    *(undefined2 *)((int)plVar5 + -0x19e) = 0;
    *(undefined2 *)(plVar5 + 0x68) = 0x400;
    *(undefined2 *)((int)plVar5 + 0x1a2) = 0;
    uVar12 = (undefined2)((ulong)_local_e >> 0x10);
    psVar9 = (short *)_local_e;
    *(undefined4 *)_local_e = DAT_1030_10f4;
    *(undefined4 *)(psVar9 + 2) = DAT_1030_10f8;
    *(undefined4 *)(psVar9 + -0x1a0) = *(undefined4 *)_local_e;
    *(undefined4 *)(psVar9 + -0x19e) = *(undefined4 *)(psVar9 + 2);
    *(undefined4 *)(psVar9 + 0x1a0) = DAT_1030_10fc;
    *(undefined4 *)(psVar9 + 0x1a2) = DAT_1030_1100;
    plVar5[0x410] = 0;
    plVar5[0x3a8] = 0;
    *_local_6 = 0;
    psVar4[-0x68] = 0;
    psVar4[0x138] = 0;
    psVar4[0xd0] = 0;
    psVar4[0x68] = 0;
    *(undefined2 *)(plVar5 + 0x4e0) = 0;
    *(undefined2 *)((int)plVar5 + 0x1382) = 0;
    *(undefined2 *)(plVar5 + 0x478) = 0;
    *(undefined2 *)((int)plVar5 + 0x11e2) = 0;
    psVar4[0x2018] = 0;
    psVar4[0x1fb0] = 0;
    psVar4[0x20e8] = 0;
    psVar4[0x2080] = 0;
    psVar4[0x2220] = 0;
    psVar4[0x21b8] = 0;
    psVar4[0x2150] = 0;
    psVar4[0x2428] = 0;
    psVar4[0x22f0] = 0;
    psVar4[0x2288] = 0;
    SETRECTEMPTY((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8);
    SETRECTEMPTY((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                 CONCAT22(uVar12,CONCAT11((char)((ulong)_local_e >> 8) + '\x1a',(char)_local_e)));
    SETRECTEMPTY((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                 (short *)CONCAT22(uVar12,psVar9 + 0xea0));
    SETRECTEMPTY((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                 (short *)CONCAT22(uVar12,psVar9 + 0x1040));
    COPYRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,&((Stage *)stage)->f_0440,
             stage._2_2_,psVar9 + 0x11e0);
    plVar5[0x1074] = 0;
    *(int *)(plVar5 + 0xd0) = local_10;
    *(int *)((int)plVar5 + 0x342) = local_10 >> 0xf;
    *(int *)(plVar5 + 0x5b0) = local_10;
    *(int *)((int)plVar5 + 0x16c2) = local_10 >> 0xf;
    plVar5[0x548] = 0x400;
    psVar4[-0x1a0] = 0;
    plVar5[-0x1d4] = 0;
    psVar4[0x1178] = local_10;
    plVar5[0x618] = 0;
    psVar4[0x10a8] = 0;
    psVar4[0x1110] = 0;
    psVar4[-0x13e8] = 0;
    psVar4[-0x11e0] = 0;
    psVar4[-0xbc8] = 0;
    psVar4[-0xb60] = 0;
    plVar5[-0x4ac] = 0;
    psVar4[-0x1248] = 0;
    psVar4[-0x1178] = 0;
    psVar4[-0xf70] = 0;
    psVar4[-0xe38] = 0;
    psVar4[-0xd00] = 0;
    psVar4[-0xc30] = 0;
    psVar4[-0x1450] = 0;
    psVar4[-0x1380] = 0;
    psVar4[-0xaf8] = 0;
    psVar4[-0x750] = 0;
    _local_6 = (short *)CONCAT22(uVar10,psVar4 + 1);
    _local_a = (long *)CONCAT22(uVar11,plVar5 + 1);
    _local_e = (short *)CONCAT22(uVar12,psVar9 + 4);
    local_10 = local_10 + 1;
  } while (local_10 < 0x68);
  ((Stage *)stage)->slotW5458[0] = -0x7fff;
  *(undefined2 *)&((Stage *)stage)->field_0x5a08 = 0x8001;
  *(undefined2 *)&((Stage *)stage)->field_0x5a0a = 0xffff;
  ((Stage *)stage)->w_6d88[0] = -0x7fff;
  ((Stage *)stage)->w_6d88[1] = -1;
  ((Stage *)stage)->lastTick = 0;
  ((Stage *)stage)->now = 0;
  ((Stage *)stage)->fadeTarget = 0;
  ((Stage *)stage)->fadeLevel = 0;
  (&((Stage *)stage)->f_04e0)[0] = 0;
  (&((Stage *)stage)->f_04e0)[1] = 0;
  ((Stage *)stage)->waitStart = 0;
  ((Stage *)stage)->waitDuration = 0;
  ((Stage *)stage)->fading = 0;
  ((Stage *)stage)->waiting = 0;
  ((Stage *)stage)->fadeActive = 0;
  puVar8 = &((Stage *)stage)->field_0xd20;
  iVar2 = 0x100;
  do {
    *puVar8 = 0;
    puVar8[-1] = 0;
    puVar8[-2] = 0;
    puVar8[0x400] = 0;
    puVar8[0x3ff] = 0;
    puVar8[0x3fe] = 0;
    puVar8[0x800] = 0;
    puVar8[0x7ff] = 0;
    puVar8[0x7fe] = 0;
    puVar8[0x801] = 0;
    puVar8[0x401] = 0;
    puVar8[1] = 0;
    puVar8 = puVar8 + 4;
    iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
  iVar2 = 0;
  puVar6 = (undefined2 *)&((Stage *)stage)->field_0x1d1e;
  do {
    *puVar6 = 0xffff;
    puVar6[-0x100] = 0xffff;
    puVar6[-0x200] = 0xffff;
    pbVar7 = ((Stage *)stage)->effectRemap + iVar2;
    iStack_8 = 10;
    do {
      *pbVar7 = (byte)iVar2;
      pbVar7 = (byte *)CONCAT11((char)((uint)pbVar7 >> 8) + '\x01',(char)pbVar7);
      iStack_8 = iStack_8 + -1;
    } while (iStack_8 != 0);
    puVar6 = puVar6 + 1;
    iVar2 = iVar2 + 1;
  } while (iVar2 < 0x100);
  take_SetView(stage,0x400,0x78000,0xa0000,0,0,0,0,10,0,0,0x8000,7,0,10);
  ((Stage *)stage)->posX[0] = 0;
  ((Stage *)stage)->posY[0] = 0;
  ((Stage *)stage)->celWidth[0] = 0x280;
  ((Stage *)stage)->celHeight[0] = 0x1e0;
  uVar11 = stage._2_2_;
  SETRECT(0x1008,0x1e0,0x280,0,0,&((Stage *)stage)->field_0x75a8);
  uVar10 = stage._2_2_;
  SETRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x1e0,0x280,0,0,
          &((Stage *)stage)->field_0x78e8);
  ((Stage *)stage)->slotFlags[0] = 0x8b;
  uVar12 = 0x40;
  sVar1 = GLOBALALLOC((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0xb000,4);
  ((Stage *)stage)->f_0450 = sVar1;
  uVar13 = GLOBALLOCK((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,sVar1,uVar12,uVar10,
                      uVar11);
  *(int *)&((Stage *)stage)->screenBits = (int)uVar13;
  *(undefined2 *)((int)&((Stage *)stage)->screenBits + 2) = (int)((ulong)uVar13 >> 0x10);
  ((Stage *)stage)->screenPitch = 0x280;
  *(undefined4 *)stage = 0x28;
  *(undefined4 *)&((Stage *)stage)->field_0x4 = 0x280;
  *(undefined4 *)&((Stage *)stage)->field_0x8 = 0x1e0;
  *(undefined4 *)&((Stage *)stage)->field_0xc = 0x80001;
  *(undefined4 *)&((Stage *)stage)->field_0x10 = 0;
  *(undefined4 *)&((Stage *)stage)->field_0x14 = 0x4b000;
  *(undefined4 *)&((Stage *)stage)->field_0x18 = 0;
  *(undefined4 *)&((Stage *)stage)->field_0x1c = 0;
  *(undefined2 *)&((Stage *)stage)->field_0x20 = 0x100;
  *(undefined2 *)&((Stage *)stage)->field_0x22 = 0;
  *(undefined4 *)&((Stage *)stage)->field_0x24 = 0;
  puVar8 = &((Stage *)stage)->field_0x28;
  iStack_4 = 0x100;
  do {
    *puVar8 = 0;
    puVar8[1] = 0;
    puVar8[2] = 0;
    puVar8[3] = 0;
    puVar8 = puVar8 + 4;
    iStack_4 = iStack_4 + -1;
  } while (iStack_4 != 0);
  uVar10 = 0x40;
  sVar1 = GLOBALALLOC((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x1000,0);
  ((Stage *)stage)->f_045a = sVar1;
  uVar13 = GLOBALLOCK((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,sVar1,uVar10);
  ((Stage *)stage)->f_045c = (short)uVar13;
  *(int *)&((Stage *)stage)->field_0x45e = (int)((ulong)uVar13 >> 0x10);
  stage_BuildRemapTables(stage);
  stage_PaletteChanged(stage,0xf5,1);
  (&((Stage *)stage)->needsFullRedraw)[0] = 1;
  (&((Stage *)stage)->needsFullRedraw)[1] = 0;
  ((Stage *)stage)->f_04f2 = 1;
  stage_ApplyFadeToPalette(stage,0);
  stage_ResetPaletteWork(stage,0,sVar1);
  sVar1 = Ordinal_102(0x1018);
  ((Stage *)stage)->clipTop = sVar1;
  Ordinal_104((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0x28001e0,stage,
              ((Stage *)stage)->f_0466,((Stage *)stage)->f_0464,((Stage *)stage)->f_042e,sVar1);
  local_14 = (undefined1 *)CONCAT22(stage._2_2_,&((Stage *)stage)->field_0x1522);
  Ordinal_111((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
              &((Stage *)stage)->field_0x1522,stage._2_2_,0x100f5,((Stage *)stage)->clipTop);
  Ordinal_112((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,((Stage *)stage)->f_042e,
              ((Stage *)stage)->clipTop);
  sVar1 = ((Stage *)stage)->clipLeft;
  SETPALETTEENTRIES((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_14,0x100f5);
  Ordinal_112((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,((Stage *)stage)->f_042e,
              ((Stage *)stage)->clipTop,sVar1);
  stage_CopyPalette(stage);
  Ordinal_106(0x1018,0,0x28001e0,0,((Stage *)stage)->screenBits,stage,0x28001e0,
              ((Stage *)stage)->f_0466,((Stage *)stage)->f_0464,((Stage *)stage)->f_042e,
              ((Stage *)stage)->clipTop);
  ((Stage *)stage)->f_04f8 = 0;
  ((Stage *)stage)->f_04f6 = 0;
  ((Stage *)stage)->f_04f4 = 0;
  ((Stage *)stage)->f_04fe = 0;
  ((Stage *)stage)->f_04fa = 0;
  ((Stage *)stage)->f_04fc = 0;
  return stage;
}



// ==== 1008:445e  stage_Shutdown ====

/* [stage] DrawDibClose; frees screen DIB */

void __stdcall16far stage_Shutdown(Stage *stage)

{
  int iVar1;
  Stage *pSVar2;
  undefined2 uVar3;
  char *unaff_CS;
  char *pcVar4;
  char *pcVar5;
  int iVar6;
  
  uVar3 = (undefined2)((ulong)stage >> 0x10);
  pSVar2 = (Stage *)stage;
  iVar1 = pSVar2->clipTop;
  if (iVar1 == 0) {
    pSVar2->clipTop = 0;
  }
  else {
    iVar6 = iVar1;
    Ordinal_105();
    Ordinal_110((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,iVar1,iVar6);
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    Ordinal_103((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar1);
    pSVar2->clipTop = 0;
  }
  if (pSVar2->f_0450 != 0) {
    pcVar4 = unaff_CS;
    if (pSVar2->screenBits != (void *)0x0) {
      pcVar4 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      GLOBALUNLOCK(unaff_CS,pSVar2->f_0450);
      pSVar2->screenBits = (void *)0x0;
    }
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    GLOBALFREE(pcVar4,pSVar2->f_0450);
    pSVar2->f_0450 = 0;
  }
  if (pSVar2->f_045a != 0) {
    pcVar4 = unaff_CS;
    if (*(long *)&pSVar2->f_045c != 0) {
      pcVar4 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      GLOBALUNLOCK(unaff_CS,pSVar2->f_045a);
      (&pSVar2->f_045c)[0] = 0;
      (&pSVar2->f_045c)[1] = 0;
    }
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    GLOBALFREE(pcVar4,pSVar2->f_045a);
    pSVar2->f_045a = 0;
  }
  pcVar4 = unaff_CS;
  if (pSVar2->clipBottom != 0) {
    pcVar4 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    DELETEOBJECT(unaff_CS,pSVar2->clipBottom);
    pSVar2->clipBottom = 0;
  }
  pcVar5 = pcVar4;
  if (pSVar2->clipRight != 0) {
    pcVar5 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    DELETEOBJECT(pcVar4,pSVar2->clipRight);
    pSVar2->clipRight = 0;
  }
  RELEASEDC(pcVar5,pSVar2->f_042e);
  pSVar2->running = 0;
  pSVar2->initialized = 0;
  return;
}



// ==== 1008:4586  take_ClearScene ====

/* [take] free background; unload anim slots 1..31; default view */

undefined2 __stdcall16far take_ClearScene(Stage *stage)

{
  undefined4 uVar1;
  Stage *pSVar2;
  int slot;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)stage >> 0x10);
  pSVar2 = (Stage *)stage;
  if (pSVar2->initialized == 0) {
    return 0;
  }
  if (pSVar2->initialized != 0) {
    if (pSVar2->bgDirty != 0) {
      if (pSVar2->bgHandle == 0) goto LAB_1008_4614;
      uVar1 = *(undefined4 *)((int)(void *)pSVar2->palette + 0xc);
      asset_Release((int)uVar1,(int)((ulong)uVar1 >> 0x10),0xffff,pSVar2->bgHandle,1);
    }
    pSVar2->bgHandle = 0;
    pSVar2->bgDirty = 1;
    if (((pSVar2->bgHandle != 0) && (pSVar2->initialized != 0)) && (pSVar2->bgAnimSlot != 0)) {
      take_SetBackgroundAsset(stage,0,pSVar2->bgAnimSlot);
      pSVar2->bgAnimSlot = 0;
    }
  }
LAB_1008_4614:
  slot = 1;
  do {
    take_SetSlotPack(stage,0,slot);
    slot = slot + 1;
  } while (slot < 0x20);
  take_SetView(stage,0x400,0x78000,0xa0000,0,0,0xa0000,0,0,0x8000,7,0xa0000);
  return 1;
}



// ==== 1008:4668  stage_SetPaletteRangeTarget ====

/* [stage] palette entries capped at 0xF6 (inferred: target) */

undefined2 __stdcall16far
stage_SetPaletteRangeTarget(Stage *stage,int param_2,int param_3,long param_4)

{
  byte *pbVar1;
  int iVar2;
  int iVar3;
  short *psVar4;
  undefined2 uVar5;
  int local_a;
  uint local_4;
  
  uVar5 = (undefined2)((ulong)stage >> 0x10);
  if ((((Stage *)stage)->initialized != 0) && (param_4 != 0)) {
    iVar3 = param_3 + param_2;
    if ((param_3 < 0) || ((0x100 < iVar3 || (iVar3 <= param_3)))) {
      return 0xffff;
    }
    if (0xf6 < iVar3) {
      iVar3 = 0xf6;
    }
    local_4 = 0;
    if (param_3 < 1) {
      local_4 = 1 - param_3;
      param_3 = 1;
    }
    if (param_3 < iVar3) {
      psVar4 = ((Stage *)stage)->paletteR + param_3;
      local_a = param_3;
      do {
        pbVar1 = (byte *)(local_4 * 4 + (uint)param_4);
        iVar2 = ((((int)local_4 >> 0xf) * 2 + (uint)CARRY2(local_4,local_4)) * 2 +
                 (uint)CARRY2(local_4 * 2,local_4 * 2) + (uint)CARRY2(local_4 * 4,(uint)param_4)) *
                0x100 + param_4._2_2_;
        if ((((uint)*pbVar1 != *psVar4) || ((uint)pbVar1[1] != psVar4[0x100])) ||
           ((uint)pbVar1[2] != psVar4[0x200])) {
          return 1;
        }
        local_4 = local_4 + 1;
        psVar4 = psVar4 + 1;
        local_a = local_a + 1;
      } while (local_a < iVar3);
    }
  }
  return 0;
}



// ==== 1008:4780  stage_SetPaletteRangeNow ====

/* [stage] palette entries [start;start+count) capped at 0xF6 (inferred: immediate) */

undefined2 __stdcall16far
stage_SetPaletteRangeNow(Stage *stage,int param_2,int param_3,long param_4)

{
  byte bVar1;
  byte *pbVar2;
  int iVar3;
  int iVar4;
  Stage *pSVar5;
  uint *puVar6;
  short *psVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined4 local_18;
  int local_e;
  uint local_c;
  short *local_a;
  undefined2 uStack_8;
  
  uVar8 = (undefined2)((ulong)stage >> 0x10);
  pSVar5 = (Stage *)stage;
  if (pSVar5->initialized == 0) {
    return 0;
  }
  if ((((param_4 == 0) || (iVar3 = param_3 + param_2, param_3 < 0)) || (0x100 < iVar3)) ||
     (iVar3 <= param_3)) {
    return 0xffff;
  }
  if (0xf6 < iVar3) {
    iVar3 = 0xf6;
  }
  local_c = 0;
  if (param_3 < 1) {
    local_c = 1 - param_3;
    param_3 = 1;
  }
  if (param_3 < iVar3) {
    psVar7 = pSVar5->paletteB + param_3 * 2 + 0x100;
    _local_a = (uint *)CONCAT22(uVar8,pSVar5->paletteR + param_3);
    local_e = iVar3 - param_3;
    do {
      pbVar2 = (byte *)(local_c * 4 + (uint)param_4);
      iVar4 = ((((int)local_c >> 0xf) * 2 + (uint)CARRY2(local_c,local_c)) * 2 +
               (uint)CARRY2(local_c * 2,local_c * 2) + (uint)CARRY2(local_c * 4,(uint)param_4)) *
              0x100 + param_4._2_2_;
      local_18 = (byte *)CONCAT22(iVar4,pbVar2);
      *_local_a = (uint)*pbVar2;
      uVar9 = (undefined2)((ulong)_local_a >> 0x10);
      puVar6 = (uint *)_local_a;
      puVar6[0x100] = (uint)pbVar2[1];
      puVar6[0x200] = (uint)pbVar2[2];
      if (pSVar5->f_04f2 != 0) {
        bVar1 = *local_18;
        *(byte *)psVar7 = bVar1;
        *(byte *)(psVar7 + 0x400) = bVar1;
        *(byte *)(psVar7 + -0x67a) = bVar1;
        bVar1 = pbVar2[1];
        *(byte *)((int)psVar7 + 1) = bVar1;
        *(byte *)((int)psVar7 + 0x801) = bVar1;
        *(byte *)((int)psVar7 + -0xcf5) = bVar1;
        bVar1 = pbVar2[2];
        *(byte *)(psVar7 + 1) = bVar1;
        *(byte *)(psVar7 + 0x401) = bVar1;
        *(byte *)(psVar7 + -0x67b) = bVar1;
      }
      local_c = local_c + 1;
      psVar7 = psVar7 + 2;
      _local_a = (uint *)CONCAT22(uVar9,puVar6 + 1);
      local_e = local_e + -1;
    } while (local_e != 0);
  }
  pSVar5->f_04f6 = 1;
  if (pSVar5->f_04f2 != 0) {
    if ((1 < iVar3) && (param_3 < 0xf6)) {
      pSVar5->f_04fc = 1;
    }
    if ((1 < iVar3) && (param_3 < 0xf6)) {
      pSVar5->f_04fa = 1;
    }
  }
  return 1;
}



// ==== 1008:4932  take_Wait ====

/* [take] start=now (+0x4d0) duration -> +0x4e4 */

undefined2 __stdcall16far take_Wait(Stage *stage,long param_2)

{
  Stage *pSVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)stage >> 0x10);
  pSVar1 = (Stage *)stage;
  if (pSVar1->initialized == 0) {
    return 0;
  }
  pSVar1->waitStart = pSVar1->now;
  pSVar1->waitDuration = param_2;
  (&pSVar1->waiting)[0] = 1;
  (&pSVar1->waiting)[1] = 0;
  return 1;
}



// ==== 1008:496e  take_Fade ====

/* [take] level clamped 0..127 + duration */

undefined2 __stdcall16far take_Fade(Stage *stage,int param_2,long param_3)

{
  undefined2 uVar1;
  Stage *pSVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)stage >> 0x10);
  pSVar2 = (Stage *)stage;
  if (pSVar2->initialized == 0) {
    uVar1 = 0;
  }
  else {
    if (param_2 < 0) {
      param_2 = 0;
    }
    pSVar2->fadeTarget = param_2;
    if (0x7f < param_2) {
      param_2 = 0x7f;
    }
    pSVar2->fadeLevel = param_2;
    pSVar2->waitStart = pSVar2->now;
    pSVar2->waitDuration = param_3;
    pSVar2->fading = 1;
    pSVar2->waiting = 0;
    uVar1 = 1;
    pSVar2->fadeActive = 1;
    pSVar2->fadeTarget = param_2;
  }
  return uVar1;
}



// ==== 1008:49da  take_SetBackground ====

/* [take] Back (B1) executor */

undefined2 __stdcall16far take_SetBackground(Stage *stage,int param_2)

{
  undefined4 uVar1;
  Stage *pSVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)stage >> 0x10);
  pSVar2 = (Stage *)stage;
  if (pSVar2->initialized == 0) {
    return 0;
  }
  if (pSVar2->bgDirty != 0) {
    if (pSVar2->bgHandle == param_2) {
      return 1;
    }
    if (pSVar2->bgHandle != 0) {
      uVar1 = *(undefined4 *)((int)(void *)pSVar2->palette + 0xc);
      asset_Release((int)uVar1,(int)((ulong)uVar1 >> 0x10),0xffff,pSVar2->bgHandle,1);
    }
  }
  if (param_2 != 0) {
    uVar1 = *(undefined4 *)((int)(void *)pSVar2->palette + 0xc);
    asset_Release((int)uVar1,(int)((ulong)uVar1 >> 0x10),1,param_2,1);
  }
  pSVar2->bgHandle = param_2;
  pSVar2->bgDirty = 1;
  if (((pSVar2->bgHandle != 0) && (pSVar2->initialized != 0)) && (pSVar2->bgAnimSlot != 0)) {
    take_SetBackgroundAsset(stage,0,pSVar2->bgAnimSlot);
    pSVar2->bgAnimSlot = 0;
  }
  return 1;
}



// ==== 1008:4a8a  take_ResetScene ====

/* [take]  */

undefined2 __stdcall16far take_ResetScene(Stage *stage,int param_2)

{
  undefined4 uVar1;
  int slot;
  Stage *pSVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)stage >> 0x10);
  pSVar2 = (Stage *)stage;
  if (pSVar2->initialized == 0) {
    return 0;
  }
  if (param_2 == 0) {
    if (pSVar2->bgAnimSlot == 0) {
      return 1;
    }
    take_SetBackgroundAsset(stage,0,pSVar2->bgAnimSlot);
    pSVar2->bgAnimSlot = 0;
    return 1;
  }
  if (pSVar2->initialized == 0) goto LAB_1008_4b4f;
  if (pSVar2->bgDirty == 0) {
LAB_1008_4ae3:
    pSVar2->bgHandle = 0;
    pSVar2->bgDirty = 1;
    if (pSVar2->bgHandle != 0) {
      take_ResetScene(stage,0);
    }
  }
  else if (pSVar2->bgHandle != 0) {
    uVar1 = *(undefined4 *)((int)(void *)pSVar2->palette + 0xc);
    asset_Release((int)uVar1,(int)((ulong)uVar1 >> 0x10),0xffff,pSVar2->bgHandle,1);
    goto LAB_1008_4ae3;
  }
  slot = 1;
  do {
    take_SetSlotPack(stage,0,slot);
    slot = slot + 1;
  } while (slot < 0x20);
  take_SetView(stage,0x400,0x78000,0xa0000,0,0,0xa0000,0,0,0x8000,7,0,10);
LAB_1008_4b4f:
  pSVar2->bgAnimSlot = 0x1f;
  take_SetBackgroundAsset(stage,param_2,0x1f);
  pSVar2->animRunning = 1;
  return 1;
}



// ==== 1008:4b9c  take_SetBackgroundAsset ====

/* [take] asset_Release old background */

undefined2 __stdcall16far take_SetBackgroundAsset(Stage *stage,int param_2,int slot)

{
  Stage *pSVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)stage >> 0x10);
  pSVar1 = (Stage *)stage;
  if (((pSVar1->initialized == 0) || (slot < 1)) || (0x67 < slot)) {
    return 0;
  }
  if (pSVar1->w_2d58[slot] != 0) {
    if (pSVar1->w_2e28[slot] == param_2) {
      return 1;
    }
    if ((pSVar1->w_2e28[slot] != 0) && (slot < 0x20)) {
      asset_Release(*(undefined4 *)((int)(void *)pSVar1->palette + 0xc),0xffff,pSVar1->w_2e28[slot],
                    1);
    }
  }
  if ((param_2 != 0) && (slot < 0x20)) {
    asset_Release(*(undefined4 *)((int)(void *)pSVar1->palette + 0xc),1,param_2,1);
  }
  pSVar1->w_2e28[slot] = param_2;
  pSVar1->w_2d58[slot] = 1;
  return 1;
}



// ==== 1008:4c64  take_SetView ====

/* [take] view extents + scale (1024=1.0) */

undefined2 __stdcall16far
take_SetView(undefined4 param_1,long param_2,long param_3,long param_4,long param_5,long param_6,
            long param_7,long param_8,long param_9,long param_10)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar1 = 1;
  if ((param_10._2_2_ < 1) && ((param_10 < 0 || ((int)param_10 == 0)))) {
    param_10 = 1;
    uVar1 = 0xffff;
  }
  if (param_9 < 1) {
    param_9 = 1;
    uVar1 = 0xffff;
  }
  if (param_7 <= param_8) {
    param_7 = CONCAT22(param_8._2_2_ + (uint)(0xfffe < (uint)param_8),(uint)param_8 + 1);
    uVar1 = 0xffff;
  }
  if (param_4 <= param_5) {
    param_4 = CONCAT22(param_5._2_2_ + (uint)(0xfffe < (uint)param_5),(uint)param_5 + 1);
    uVar1 = 0xffff;
  }
  if (param_3 <= param_6) {
    param_3 = CONCAT22(param_6._2_2_ + (uint)(0xfffe < (uint)param_6),(uint)param_6 + 1);
    uVar1 = 0xffff;
  }
  if (param_2 < 0) {
    param_2 = 0;
    uVar1 = 0xffff;
  }
  if (0xfff < param_2) {
    param_2 = 0xfff;
    uVar1 = 0xffff;
  }
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  *(long *)(iVar2 + 0x2924) = param_10;
  *(long *)(iVar2 + 0x2928) = param_9;
  *(long *)(iVar2 + 0x292c) = param_8;
  *(long *)(iVar2 + 0x2930) = param_7;
  *(long *)(iVar2 + 0x2934) = param_6;
  *(long *)(iVar2 + 0x2938) = param_5;
  *(long *)(iVar2 + 0x293c) = param_4;
  *(long *)(iVar2 + 0x2940) = param_3;
  *(long *)(iVar2 + 0x2944) = param_2;
  *(undefined2 *)(iVar2 + 0x2922) = 1;
  return uVar1;
}



// ==== 1008:4d70  take_SetDefaultView ====

/* [take] take_SetView with 640x480 defaults */

void __stdcall16far take_SetDefaultView(undefined4 param_1)

{
  take_SetView(param_1,0x400,0x78000,0xa0000,0,0,0xa0000,0,0x78000,0xa0000);
  return;
}



// ==== 1008:4dae  take_SetSlotPack ====

/* [take] load/unload CELS pack in slot (Cel C2; ClearScene unloads 1..31) */

undefined2 __stdcall16far take_SetSlotPack(Stage *stage,int param_2,int slot)

{
  Stage *pSVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)stage >> 0x10);
  pSVar1 = (Stage *)stage;
  if (((pSVar1->initialized == 0) || (slot < 1)) || (0x67 < slot)) {
    return 0;
  }
  if (pSVar1->w_2948[slot] != 0) {
    if (pSVar1->pendingPackHandle[slot] == param_2) {
      return 1;
    }
    if ((pSVar1->pendingPackHandle[slot] != 0) && (slot < 0x20)) {
      asset_Release(*(undefined4 *)((int)(void *)pSVar1->palette + 0xc),0xffff,
                    pSVar1->pendingPackHandle[slot],2);
    }
  }
  if ((param_2 != 0) && (slot < 0x20)) {
    asset_Release(*(undefined4 *)((int)(void *)pSVar1->palette + 0xc),1,param_2,2);
  }
  pSVar1->pendingPackHandle[slot] = param_2;
  pSVar1->w_2948[slot] = 1;
  return 1;
}



// ==== 1008:4e76  take_SetSpritePosition ====

/* [take] Path (C3) executor */

undefined2 __stdcall16far take_SetSpritePosition(Stage *stage,short param_2,short param_3,int slot)

{
  Stage *pSVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)stage >> 0x10);
  pSVar1 = (Stage *)stage;
  if (((pSVar1->initialized == 0) || (slot < 1)) || (0x67 < slot)) {
    return 0;
  }
  pSVar1->w_2bb8[slot] = param_3;
  pSVar1->w_2c88[slot] = param_2;
  pSVar1->w_2ae8[slot] = 1;
  return 1;
}



// ==== 1008:4ec2  take_SetSpritePath ====

/* [take] Path (C3) executor */

undefined2 __stdcall16far
take_SetSpritePath(Stage *stage,uint param_2,long param_3,short param_4,undefined4 param_5,
                  undefined4 param_6,int param_7)

{
  Stage *pSVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)stage >> 0x10);
  pSVar1 = (Stage *)stage;
  if (((pSVar1->initialized == 0) || (param_7 < 0)) || (0x67 < param_7)) {
    return 0;
  }
  if (param_3 < 1) {
    if (((pSVar1->initialized != 0) && (-1 < param_7)) && (param_7 < 0x68)) {
      *(undefined4 *)(pSVar1->w_2fc8 + param_7 * 2) = param_6;
      *(undefined4 *)(pSVar1->w_3168 + param_7 * 2) = param_5;
      pSVar1->w_2ef8[param_7] = 1;
    }
    if (((pSVar1->initialized != 0) && (-1 < param_7)) && (param_7 < 0x68)) {
      pSVar1->w_38b8[param_7] = param_4;
      pSVar1->w_37e8[param_7] = 1;
    }
    if (((pSVar1->initialized != 0) && (-1 < param_7)) && (param_7 < 0x68)) {
      if (pSVar1->w_3988[param_7] == 0) {
        pSVar1->w_3a58[param_7] = -1;
        pSVar1->w_3b28[param_7] = 0;
      }
      pSVar1->w_3a58[param_7] = pSVar1->w_3a58[param_7] & 0xfff;
      pSVar1->w_3988[param_7] = 1;
    }
    if (((pSVar1->initialized != 0) && (-1 < param_7)) && (param_7 < 0x68)) {
      if (pSVar1->w_3988[param_7] == 0) {
        pSVar1->w_3a58[param_7] = -1;
        pSVar1->w_3b28[param_7] = 0;
      }
      pSVar1->w_3b28[param_7] = pSVar1->w_3b28[param_7] | param_2;
      pSVar1->w_3988[param_7] = 1;
    }
  }
  else {
    *(undefined4 *)(pSVar1->w_3cc8 + param_7 * 2) = param_6;
    *(undefined4 *)(pSVar1->w_3e68 + param_7 * 2) = param_5;
    pSVar1->w_4008[param_7] = param_4;
    *(long *)(pSVar1->w_40d8 + param_7 * 2) = param_3;
    pSVar1->w_4278[param_7] = param_2;
    pSVar1->w_3bf8[param_7] = 1;
  }
  return 1;
}



// ==== 1008:5064  stage_SetSlotParamA ====

/* [stage] (inferred) */

undefined2 __stdcall16far
stage_SetSlotParamA(Stage *stage,undefined4 param_2,undefined4 param_3,int slot)

{
  Stage *pSVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)stage >> 0x10);
  pSVar1 = (Stage *)stage;
  if (((pSVar1->initialized == 0) || (slot < 0)) || (0x67 < slot)) {
    return 0;
  }
  *(undefined4 *)(pSVar1->w_2fc8 + slot * 2) = param_3;
  *(undefined4 *)(pSVar1->w_3168 + slot * 2) = param_2;
  pSVar1->w_2ef8[slot] = 1;
  return 1;
}



// ==== 1008:50bc  stage_SetSlotParamB ====

/* [stage] (inferred) */

undefined2 __stdcall16far stage_SetSlotParamB(Stage *stage,short param_2,int slot)

{
  Stage *pSVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)stage >> 0x10);
  pSVar1 = (Stage *)stage;
  if (((pSVar1->initialized == 0) || (slot < 0)) || (0x67 < slot)) {
    return 0;
  }
  pSVar1->w_38b8[slot] = param_2;
  pSVar1->w_37e8[slot] = 1;
  return 1;
}



// ==== 1008:50fe  stage_SetSlotSequence ====

/* [stage] used by Path (C3) executor (inferred) */

undefined2 __stdcall16far stage_SetSlotSequence(Stage *stage,undefined4 param_2,int slot)

{
  Stage *pSVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)stage >> 0x10);
  pSVar1 = (Stage *)stage;
  if (((pSVar1->initialized == 0) || (slot < 0)) || (0x67 < slot)) {
    return 0;
  }
  *(undefined4 *)(pSVar1->w_33d8 + slot * 2) = param_2;
  pSVar1->w_3308[slot] = 1;
  return 1;
}



// ==== 1008:514c  stage_SetSlotParamC ====

/* [stage] (inferred) */

undefined2 __stdcall16far stage_SetSlotParamC(Stage *stage,int param_2,uint param_3,int slot)

{
  Stage *pSVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)stage >> 0x10);
  pSVar1 = (Stage *)stage;
  if (((pSVar1->initialized == 0) || (slot < 0)) || (0x67 < slot)) {
    return 0;
  }
  if (pSVar1->w_3988[slot] == 0) {
    pSVar1->w_3a58[slot] = -1;
    pSVar1->w_3b28[slot] = 0;
  }
  if (param_2 == 0) {
    pSVar1->w_3a58[slot] = ~param_3 & pSVar1->w_3a58[slot];
  }
  else {
    pSVar1->w_3b28[slot] = pSVar1->w_3b28[slot] | param_3;
  }
  pSVar1->w_3988[slot] = 1;
  return 1;
}



// ==== 1008:51e2  stage_SetSlotParamD ====

/* [stage] (inferred) */

undefined2 __stdcall16far
stage_SetSlotParamD(Stage *stage,short param_2,short param_3,short param_4,short param_5,
                   undefined4 param_6,int param_7)

{
  Stage *pSVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)stage >> 0x10);
  pSVar1 = (Stage *)stage;
  if (((pSVar1->initialized == 0) || (param_7 < 0)) || (0x67 < param_7)) {
    return 0;
  }
  *(undefined4 *)(pSVar1->w_4418 + param_7 * 2) = param_6;
  pSVar1->w_45b8[param_7] = param_5;
  pSVar1->w_4688[param_7] = param_4;
  pSVar1->w_4758[param_7] = param_3;
  pSVar1->w_4828[param_7] = param_2;
  pSVar1->w_4348[param_7] = 1;
  return 1;
}



// ==== 1008:5250  stage_SetSlotParamE ====

/* [stage] (inferred) */

int __stdcall16far stage_SetSlotParamE(undefined4 param_1,int param_2,int param_3)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  int *local_6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  iVar3 = 0x67;
  local_6 = (int *)(iVar4 + 0x75a6);
  do {
    iVar1 = *local_6;
    if ((0 < iVar1) && (iVar1 < 0x65)) {
      uVar2 = *(uint *)(iVar4 + 0x4ea8 + iVar1 * 2);
      if ((((uVar2 & 1) != 0) &&
          ((((uVar2 & 8) != 0 && (*(int *)(iVar4 + iVar1 * 8 + 0x75a8) <= param_3)) &&
           (param_3 < *(int *)(iVar4 + iVar1 * 8 + 0x75ac))))) &&
         ((*(int *)(iVar4 + iVar1 * 8 + 0x75aa) <= param_2 &&
          (param_2 < *(int *)(iVar4 + iVar1 * 8 + 0x75ae))))) {
        return iVar1;
      }
    }
    local_6 = local_6 + -1;
    iVar3 = iVar3 + -1;
    if (iVar3 < 0) {
      return 0;
    }
  } while( true );
}



// ==== 1008:52f6  stage_PaintBlank ====

/* [stage] FillRect + DrawDib (inferred) */

undefined2 __stdcall16far stage_PaintBlank(Stage *stage,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  char *unaff_CS;
  undefined2 uVar2;
  undefined1 local_a [8];
  
  if (0 < ((Stage *)stage)->f_0466) {
    SETRECT(unaff_CS,*(undefined4 *)&((Stage *)stage)->f_0466,0,local_a);
    uVar2 = 4;
    uVar1 = GETSTOCKOBJECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,4,local_a);
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    FILLRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar1,uVar2);
  }
  if (0 < ((Stage *)stage)->f_0464) {
    SETRECT();
    GETSTOCKOBJECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,4,local_a);
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    FILLRECT();
  }
  if (0x280 < ((Stage *)stage)->f_0468) {
    SETRECT();
    GETSTOCKOBJECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,4,local_a);
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    FILLRECT();
  }
  if (0x1e0 < ((Stage *)stage)->f_046a) {
    SETRECT();
    GETSTOCKOBJECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,4,local_a);
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    FILLRECT();
  }
  if ((((Stage *)stage)->initialized == 0) || (((Stage *)stage)->running == 0)) {
    SETRECT();
    GETSTOCKOBJECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,4,local_a);
    FILLRECT();
  }
  else {
    Ordinal_106(unaff_CS,2,0,0,0,0,0,0,((Stage *)stage)->f_0466,((Stage *)stage)->f_0464,param_2,
                ((Stage *)stage)->clipTop);
    Ordinal_112((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,((Stage *)stage)->f_042e,
                ((Stage *)stage)->clipTop);
    ((Stage *)stage)->f_0506 = 0;
    (&((Stage *)stage)->f_04f4)[0] = 1;
    (&((Stage *)stage)->f_04f4)[1] = 1;
  }
  return 1;
}



// ==== 1008:5494  stage_ClearFlag506 ====

/* [stage]  */

undefined2 __stdcall16far stage_ClearFlag506(undefined4 param_1)

{
  *(undefined2 *)((int)param_1 + 0x506) = 0;
  return 1;
}



// ==== 1008:54a8  stage_SetRunning ====

/* [stage] +0x500 = 1 or -1 */

undefined2 __stdcall16far stage_SetRunning(undefined4 param_1,int param_2)

{
  *(int *)((int)param_1 + 0x500) = (-(uint)(param_2 == 0) & 0xfffe) + 1;
  return 1;
}



// ==== 1008:54c4  take_SetAnimRunning ====

/* [take] engine+0x502 */

undefined2 __stdcall16far take_SetAnimRunning(Stage *stage,int param_2)

{
  Stage *pSVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)stage >> 0x10);
  pSVar1 = (Stage *)stage;
  if (pSVar1->initialized == 0) {
    pSVar1->animRunning = 0;
    return 0;
  }
  if (param_2 == 0) {
    pSVar1->animRunning = 0;
  }
  else {
    pSVar1->animRunning = 1;
  }
  return 1;
}



// ==== 1008:54fc  FUN_1008_54fc ====

undefined2 __stdcall16far FUN_1008_54fc(Stage *stage)

{
  int unaff_SI;
  Stage *pSVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  bool bVar4;
  bool bVar5;
  short *local_e;
  undefined2 uStack_c;
  undefined1 local_a [8];
  
  uVar2 = (undefined2)((ulong)stage >> 0x10);
  pSVar1 = (Stage *)stage;
  if ((pSVar1->running == 0) || (pSVar1->initialized == 0)) {
    return 0;
  }
  anim_TickSlot(stage,0x65,unaff_SI);
  if ((pSVar1->slotFlags[0x65] & 2) != 0) {
    SETRECTEMPTY(0x1018,local_a);
    bVar4 = *(int *)&pSVar1->field_0x514 != 0;
    if (bVar4) {
      stage_SortDrawOrder();
      COPYRECT(0x1020,&pSVar1->field_0x516,uVar2,local_a);
    }
    stage_CollectOverlaps(stage);
    bVar5 = *(int *)&pSVar1->field_0x514 != 0;
    if (bVar5) {
      stage_DrawSprite(stage);
    }
    uVar3 = 0x1020;
    if (bVar5 || bVar4) {
      _local_e = (short *)CONCAT22(uVar2,&pSVar1->f_0438);
      UNIONRECT(0x1020,&pSVar1->field_0x516,uVar2,local_a,unaff_SS,&pSVar1->f_0438);
      SETRECTRGN((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                 *(undefined2 *)&pSVar1->field_0x43e,*(undefined2 *)&pSVar1->field_0x43c,
                 *(undefined2 *)&pSVar1->field_0x43a,*_local_e);
      uVar3 = 0x1018;
      stage_PresentToWindow(stage);
    }
    COPYRECT(uVar3,&pSVar1->field_0x78d0,uVar2,&pSVar1->field_0x7c10);
    *(byte *)(pSVar1->slotFlags + 0x65) = (byte)pSVar1->slotFlags[0x65] & 0xfd;
  }
  return 1;
}



// ==== 1008:5602  engine_FrameUpdate ====

/* [engine] per-tick update: anims; redraw dirty rect */

short __stdcall16far engine_FrameUpdate(Stage *stage,long param_2)

{
  int iVar1;
  undefined2 unaff_SI;
  Stage *pSVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)stage >> 0x10);
  pSVar2 = (Stage *)stage;
  if (pSVar2->initialized == 0) {
    pSVar2->redrawState = 0;
    return 0;
  }
  if (pSVar2->running == 1) {
    pSVar2->now = pSVar2->now + (param_2 - pSVar2->lastTick);
    pSVar2->lastTick = param_2;
  }
  if (pSVar2->redrawState == 0) {
    if (pSVar2->running != 0) {
      if (pSVar2->animRunning == 1) {
        anim_TickAllSlots(stage);
      }
      stage_UpdateWaitOrFade(stage);
      stage_ComputeDirtyRects(stage);
      iVar1 = stage_BuildClipRegion(stage,unaff_SI);
      if (iVar1 != 0) {
        pSVar2->redrawState = 2;
      }
    }
  }
  else {
    if (pSVar2->redrawState == 2) {
      if (pSVar2->f_04f8 != 0) {
        stage_UpdateEffects(stage,0);
        pSVar2->f_04f8 = 0;
      }
      stage_SortDrawOrder(stage);
      iVar1 = ISRECTEMPTY(0x1020,pSVar2->dirtyRect,uVar3);
      if (iVar1 == 0) {
        stage_CopyRectToScreen(stage,pSVar2->dirtyRect,uVar3);
      }
      pSVar2->drawLoopIndex = 0;
      do {
        if (pSVar2->drawOrder[pSVar2->drawLoopIndex] < 0x65) {
          stage_DrawSlot(stage,pSVar2->drawOrder[pSVar2->drawLoopIndex]);
        }
        pSVar2->drawLoopIndex = pSVar2->drawLoopIndex + 1;
      } while (pSVar2->drawLoopIndex < 0x68);
      stage_CollectOverlaps(stage);
      stage_DrawSprite(stage);
      stage_PresentToWindow(stage);
    }
    pSVar2->redrawState = 0;
  }
  return pSVar2->redrawState;
}



// ==== 1008:574e  app_LoadSettings ====

/* [app] GetPrivateProfileString */

undefined2 * __stdcall16far
app_LoadSettings(undefined2 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  byte *pbVar1;
  char *pcVar2;
  byte *pbVar3;
  int iVar4;
  Stage *pSVar5;
  WavePlayer *pWVar6;
  uint uVar7;
  char *pcVar8;
  int extraout_DX;
  int iVar9;
  undefined2 *puVar10;
  undefined2 unaff_SI;
  byte *pbVar11;
  char *pcVar12;
  byte *pbVar13;
  undefined2 uVar14;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  bool bVar15;
  bool bVar16;
  undefined4 uVar17;
  undefined4 uVar18;
  undefined1 uVar19;
  byte local_10 [10];
  VetVM *local_6;
  int local_4;
  
  uVar14 = (undefined2)((ulong)param_1 >> 0x10);
  puVar10 = (undefined2 *)param_1;
  *param_1 = 0x5fca;
  puVar10[1] = 0x1008;
  *(undefined4 *)(puVar10 + 0x1c) = 0;
  *(undefined4 *)(puVar10 + 0x1e) = 0;
  *(undefined4 *)(puVar10 + 0x20) = 0;
  *(undefined4 *)(puVar10 + 0x22) = 0;
  puVar10[0x24] = 0;
  puVar10[0x1b] = 1;
  puVar10[0x1a] = 0;
  DAT_1030_0270 = 0;
  DAT_1030_0272 = 0;
  DAT_1030_0274 = 0;
  DAT_1030_0276 = 0;
  uVar18 = CONCAT22(unaff_SI,0x1008);
  GETPRIVATEPROFILESTRING
            (unaff_CS,0x38e0,0x1008,0xf,local_10,unaff_SS,0x5fa8,0x1008,0x5fae,0x1008,0xbc);
  iVar9 = extraout_DX;
  lib_crt_1000_8096(local_10);
  pcVar12 = (char *)0x5fc4;
  pbVar11 = local_10;
  uVar7 = 0xffff;
  iVar4 = 0;
  do {
    if (uVar7 == 0) break;
    uVar7 = uVar7 - 1;
    pcVar2 = pcVar12;
    pcVar12 = pcVar12 + 1;
  } while (*pcVar2 != '\0');
  pcVar8 = (char *)~uVar7;
  bVar15 = pcVar12 < pcVar8;
  pbVar13 = (byte *)(pcVar12 + -(int)pcVar8);
  bVar16 = pbVar13 == (byte *)0x0;
  do {
    if (pcVar8 == (char *)0x0) break;
    pcVar8 = pcVar8 + -1;
    pbVar3 = pbVar13;
    pbVar13 = pbVar13 + 1;
    pbVar1 = pbVar11;
    pbVar11 = pbVar11 + 1;
    bVar15 = *pbVar1 < *pbVar3;
    bVar16 = *pbVar1 == *pbVar3;
  } while (bVar16);
  if (!bVar16) {
    iVar4 = (1 - (uint)bVar15) - (uint)(bVar15 != 0);
  }
  if (iVar4 == 0) {
    puVar10[0x1a] = 1;
  }
  puVar10[0x17] = 2;
  puVar10[0x18] = 0;
  puVar10[0x19] = 0;
  puVar10[0x14] = param_4;
  puVar10[0x15] = param_3;
  puVar10[0x16] = param_2;
  *(undefined4 *)(puVar10 + 8) = 0;
  *(undefined4 *)(puVar10 + 6) = 0;
  *(undefined4 *)(puVar10 + 4) = 0;
  *(undefined4 *)(puVar10 + 2) = 0;
  local_6 = (VetVM *)operator_new(0x28);
  uVar19 = (undefined1)((ulong)param_1 >> 0x10);
  local_4 = iVar9;
  if (iVar9 == 0 && local_6 == (VetVM *)0x0) {
    *(undefined4 *)(puVar10 + 0x10) = 0;
    iVar9 = 0;
  }
  else {
    uVar17 = vet_VM_ctor((VetVM *)CONCAT22(iVar9,local_6),puVar10,uVar18);
    iVar9 = (int)((ulong)uVar17 >> 0x10);
    puVar10[0x10] = (int)uVar17;
    puVar10[0x11] = iVar9;
  }
  iVar4 = operator_new(8);
  local_4 = iVar9;
  if (iVar9 == 0 && iVar4 == 0) {
    *(undefined4 *)(puVar10 + 8) = 0;
    iVar9 = 0;
  }
  else {
    uVar17 = ref_ctor(iVar4,(char)iVar9);
    iVar9 = (int)((ulong)uVar17 >> 0x10);
    puVar10[8] = (int)uVar17;
    puVar10[9] = iVar9;
  }
  iVar4 = operator_new(0xbe);
  local_4 = iVar9;
  if (iVar9 == 0 && iVar4 == 0) {
    *(undefined4 *)(puVar10 + 6) = 0;
    iVar9 = 0;
  }
  else {
    uVar17 = take_Player_ctor(iVar4,iVar9,(int)*(undefined4 *)(puVar10 + 8),
                              (int)((ulong)*(undefined4 *)(puVar10 + 8) >> 0x10),puVar10,uVar19);
    iVar9 = (int)((ulong)uVar17 >> 0x10);
    puVar10[6] = (int)uVar17;
    puVar10[7] = iVar9;
  }
  iVar4 = operator_new(0x88);
  local_4 = iVar9;
  if (iVar9 == 0 && iVar4 == 0) {
    *(undefined4 *)(puVar10 + 4) = 0;
    iVar9 = 0;
  }
  else {
    uVar17 = app_ParseSettingsStream
                       (iVar4,iVar9,*(undefined4 *)(puVar10 + 8),(int)*(undefined4 *)(puVar10 + 6),
                        (int)((ulong)*(undefined4 *)(puVar10 + 6) >> 0x10),puVar10,uVar19);
    iVar9 = (int)((ulong)uVar17 >> 0x10);
    puVar10[4] = (int)uVar17;
    puVar10[5] = iVar9;
  }
  pSVar5 = (Stage *)operator_new(0x18);
  local_4 = iVar9;
  if (iVar9 == 0 && pSVar5 == (Stage *)0x0) {
    *(undefined4 *)(puVar10 + 2) = 0;
    iVar9 = 0;
  }
  else {
    uVar17 = stage_Init((Stage *)CONCAT22(iVar9,pSVar5),puVar10[0x16],puVar10[0x15],param_1);
    iVar9 = (int)((ulong)uVar17 >> 0x10);
    puVar10[2] = (int)uVar17;
    puVar10[3] = iVar9;
  }
  iVar4 = operator_new(0x5c);
  local_4 = iVar9;
  if (iVar9 == 0 && iVar4 == 0) {
    *(undefined4 *)(puVar10 + 0xc) = 0;
    iVar9 = 0;
  }
  else {
    uVar17 = cd_CheckDrive(iVar4,iVar9,puVar10,uVar19);
    iVar9 = (int)((ulong)uVar17 >> 0x10);
    puVar10[0xc] = (int)uVar17;
    puVar10[0xd] = iVar9;
  }
  pWVar6 = (WavePlayer *)operator_new(0x9e);
  local_4 = iVar9;
  if (iVar9 == 0 && pWVar6 == (WavePlayer *)0x0) {
    *(undefined4 *)(puVar10 + 0xe) = 0;
  }
  else {
    uVar18 = wave_Init((WavePlayer *)CONCAT22(iVar9,pWVar6),puVar10,uVar18);
    puVar10[0xe] = (int)uVar18;
    puVar10[0xf] = (int)((ulong)uVar18 >> 0x10);
  }
  if (puVar10[5] != 0 || puVar10[4] != 0) {
    take_SetChannelFlag(*(TakePlayer **)(puVar10 + 4),*(undefined1 *)(puVar10 + 0x17));
  }
  return param_1;
}



// ==== 1008:59fc  app_Shutdown ====

/* [app] stage_Shutdown + wave_Pause + cleanup */

void __stdcall16far app_Shutdown(Game *this,undefined2 param_2)

{
  int iVar1;
  int iVar2;
  Stage *pSVar3;
  WavePlayer *pWVar4;
  undefined4 *puVar5;
  undefined2 *puVar6;
  undefined2 unaff_SI;
  undefined2 uVar7;
  
  *(undefined2 *)&this->vtable = 0x5fca;
  *(undefined2 *)((int)&((Game *)this)->vtable + 2) = 0x1008;
  ((Game *)this)->hotspots = (void *)0x0;
  ((Game *)this)->paused = 1;
  wave_Pause(((Game *)this)->audio);
  uVar7 = 0x1008;
  stage_SetRunning((Stage *)((Game *)this)->stage,(int)((ulong)((Game *)this)->stage >> 0x10),0);
  if (((Game *)this)->hotspots != (void *)0x0) {
    puVar6 = (undefined2 *)((int)*(undefined4 *)((Game *)this)->hotspots + 0x24);
    (*(code *)*puVar6)(0x1008,(void *)((Game *)this)->hotspots,
                       (int)((ulong)((Game *)this)->hotspots >> 0x10),4);
  }
  if (((Game *)this)->f_0010 != 0) {
    iVar2 = (int)((Game *)this)->f_0010;
    iVar1 = *(int *)((int)&((Game *)this)->f_0010 + 2);
    if (iVar1 != 0 || iVar2 != 0) {
      ref_Clear(iVar2,iVar1);
      uVar7 = 0x1000;
      operator_delete(iVar2,iVar1);
    }
  }
  if (((Game *)this)->take != (TakePlayer *)0x0) {
    iVar2 = *(int *)&((Game *)this)->take;
    iVar1 = *(int *)((int)&((Game *)this)->take + 2);
    if (iVar1 != 0 || iVar2 != 0) {
      app_CloseLogStream(iVar2,iVar1);
      uVar7 = 0x1000;
      operator_delete(iVar2,iVar1);
    }
  }
  if (((Game *)this)->stage != (Stage *)0x0) {
                    /* WARNING: Load size is inaccurate */
    pSVar3 = ((Game *)this)->stage;
    iVar2 = *(int *)((int)&((Game *)this)->stage + 2);
    if (iVar2 != 0 || pSVar3 != (Stage *)0x0) {
      stage_Shutdown((Stage *)CONCAT22(iVar2,pSVar3));
      uVar7 = 0x1000;
      operator_delete(pSVar3,iVar2);
    }
  }
  if (*(long *)&((Game *)this)->field_0x18 != 0) {
    iVar2 = *(int *)&((Game *)this)->field_0x18;
    iVar1 = *(int *)&((Game *)this)->field_0x1a;
    if (iVar1 != 0 || iVar2 != 0) {
      dat_FreeBuffers(iVar2,iVar1);
      uVar7 = 0x1000;
      operator_delete(iVar2,iVar1);
    }
  }
  if (((Game *)this)->audio != (WavePlayer *)0x0) {
                    /* WARNING: Load size is inaccurate */
    pWVar4 = ((Game *)this)->audio;
    iVar2 = *(int *)((int)&((Game *)this)->audio + 2);
    if (iVar2 != 0 || pWVar4 != (WavePlayer *)0x0) {
      wave_Shutdown((WavePlayer *)CONCAT22(iVar2,pWVar4),unaff_SI);
      uVar7 = 0x1000;
      operator_delete(pWVar4,iVar2);
    }
  }
  if (((Game *)this)->vm != (VetVM *)0x0) {
    puVar5 = *(undefined4 **)&((Game *)this)->vm;
    iVar2 = *(int *)((int)&((Game *)this)->vm + 2);
    if (iVar2 != 0 || puVar5 != (undefined4 *)0x0) {
      (*(code *)*(undefined2 *)(undefined2 *)*puVar5)(uVar7,puVar5,iVar2,1);
    }
  }
  if (*(int *)((int)&((Game *)this)->f_000c + 2) != 0 || (int)((Game *)this)->f_000c != 0) {
    puVar5 = *(undefined4 **)&((Game *)this)->f_000c;
    iVar2 = *(int *)((int)&((Game *)this)->f_000c + 2);
    if (iVar2 != 0 || puVar5 != (undefined4 *)0x0) {
      (*(code *)*(undefined2 *)(undefined2 *)*puVar5)(uVar7,puVar5,iVar2,1);
    }
  }
  return;
}



// ==== 1008:5bce  app_LoadString ====

/* [app] LoadString wrapper */

undefined4 __stdcall16far app_LoadString(int param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 unaff_CS;
  
  LOADSTRING(unaff_CS,0x100,param_1 + 0x4a,param_2,param_3);
  return CONCAT22(param_2,param_1 + 0x4a);
}



// ==== 1008:5bfc  FUN_1008_5bfc ====

/* WARNING: Removing unreachable block (ram,0x10085c23) */

bool __stdcall16far FUN_1008_5bfc(int param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 unaff_SI;
  bool bVar3;
  undefined2 unaff_DI;
  ulong uVar4;
  long lVar5;
  
  lVar5 = CONCAT22(unaff_DI,unaff_SI);
  uVar4 = TIMEGETTIME();
  if ((*(long *)(param_1 + 0x14) != 0) && (CONCAT22(DAT_1030_027c,DAT_1030_027a) <= uVar4)) {
    DAT_1030_027a = (undefined2)(uVar4 + 0xa7);
    DAT_1030_027c = (undefined2)(uVar4 + 0xa7 >> 0x10);
    puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)(param_1 + 0x14) + 0x50);
    (*(code *)*puVar1)();
  }
  timer_Update(param_1,param_2,param_1 + 0x24,param_2);
  bVar3 = false;
  if (*(int *)(param_1 + 0x48) == 0) {
    iVar2 = game_ProcessStep((TakePlayer *)*(undefined4 *)(param_1 + 8),
                             (int)*(undefined4 *)(param_1 + 0x24),lVar5);
    bVar3 = 0 < iVar2;
    FUN_1010_688e(*(undefined4 *)(param_1 + 0xc),*(undefined4 *)(param_1 + 0x24));
    iVar2 = FUN_1010_a7ee(*(undefined4 *)(param_1 + 0x18),*(undefined4 *)(param_1 + 0x24));
    if (-1 < iVar2) {
      bVar3 = true;
      FUN_1008_54fc((Stage *)*(undefined4 *)(param_1 + 4));
    }
    do {
      iVar2 = FUN_1010_924a(*(undefined4 *)(param_1 + 0x1c),*(undefined4 *)(param_1 + 0x24));
    } while (-1 < iVar2);
    if (DAT_1030_0278 == 0) {
      vet_Step((VetVM *)*(undefined4 *)(param_1 + 0x20),0,6,*(ulong *)(param_1 + 0x24));
      DAT_1030_0278 = DAT_1030_0278 + 1;
    }
    else {
      if (DAT_1030_0278 == 1) {
        iVar2 = engine_FrameUpdate((Stage *)*(undefined4 *)(param_1 + 4),*(long *)(param_1 + 0x24));
        if (0 < iVar2) {
          bVar3 = true;
          timer_Update(param_1,param_2,param_1 + 0x24,param_2);
        }
        FUN_1008_54fc((Stage *)*(undefined4 *)(param_1 + 4));
      }
      DAT_1030_0278 = 0;
    }
    iVar2 = FUN_1010_a7ee(*(undefined4 *)(param_1 + 0x18),*(undefined4 *)(param_1 + 0x24));
    if (-1 < iVar2) {
      bVar3 = true;
      FUN_1008_54fc((Stage *)*(undefined4 *)(param_1 + 4));
    }
    do {
      iVar2 = FUN_1010_924a(*(undefined4 *)(param_1 + 0x1c),*(undefined4 *)(param_1 + 0x24));
    } while (-1 < iVar2);
    if (bVar3 == false) {
      if ((ulong)(*(long *)(param_1 + 0x24) - DAT_1030_027e) < 0x1e) {
        bVar3 = true;
      }
    }
    else {
      DAT_1030_027e = *(long *)(param_1 + 0x24);
    }
  }
  else {
    FUN_1008_54fc((Stage *)*(undefined4 *)(param_1 + 4));
    DAT_1030_0278 = 0;
  }
  return bVar3;
}



// ==== 1008:5dac  timer_Resume ====

/* [timer] timeGetTime (inferred) */

undefined2 __stdcall16far timer_Resume(int param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  undefined4 uVar2;
  
  *(undefined2 *)(param_1 + 0x48) = 0;
  wave_PlayBuffer((WavePlayer *)*(undefined4 *)(param_1 + 0x1c));
  stage_SetRunning((int)*(undefined4 *)(param_1 + 4),
                   (int)((ulong)*(undefined4 *)(param_1 + 4) >> 0x10),1);
  if (*(long *)(param_1 + 0x14) != 0) {
    puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)(param_1 + 0x14) + 0x24);
    (*(code *)*puVar1)(0x1008,(int)*(undefined4 *)(param_1 + 0x14),
                       (int)((ulong)*(undefined4 *)(param_1 + 0x14) >> 0x10),5);
  }
  if (*(int *)(param_1 + 0x36) == 0) {
    uVar2 = TIMEGETTIME(0x1008);
    *(undefined2 *)(param_1 + 0x38) = (int)uVar2;
    *(undefined2 *)(param_1 + 0x3a) = (int)((ulong)uVar2 >> 0x10);
  }
  return 1;
}



// ==== 1008:5e14  game_Pause ====

/* [game] wave_Pause + stage_SetRunning */

undefined2 __stdcall16far game_Pause(Game *this,undefined2 param_2)

{
  undefined4 *puVar1;
  undefined2 *puVar2;
  
  ((Game *)this)->paused = 1;
  wave_Pause(((Game *)this)->audio);
  stage_SetRunning((Stage *)((Game *)this)->stage,(int)((ulong)((Game *)this)->stage >> 0x10),0);
  puVar1 = ((Game *)this)->hotspots;
  if (puVar1 != (undefined4 *)0x0) {
    puVar2 = (undefined2 *)((int)*puVar1 + 0x24);
    (*(code *)*puVar2)(0x1008,(undefined4 *)puVar1,(int)((ulong)puVar1 >> 0x10),4);
  }
  return 1;
}



// ==== 1008:5e66  timer_Update ====

/* [timer] timeGetTime (inferred) */

uint __stdcall16far timer_Update(undefined4 param_1,undefined4 *param_2)

{
  long lVar1;
  sqword sVar2;
  uint uVar3;
  long *plVar4;
  int in_DX;
  int iVar5;
  undefined2 uVar6;
  undefined4 local_a;
  undefined4 local_6;
  
  if (*(int *)((int)param_1 + 0x36) != 0) {
    *(undefined2 *)((int)param_1 + 0x36) = 0;
  }
  uVar3 = TIMEGETTIME();
  local_6 = CONCAT22(in_DX,uVar3);
  if ((*(uint *)((int)param_1 + 0x38) != uVar3) || (*(int *)((int)param_1 + 0x3a) != in_DX)) {
    iVar5 = (in_DX - *(int *)((int)param_1 + 0x3a)) - (uint)(uVar3 < *(uint *)((int)param_1 + 0x38))
    ;
    local_a = CONCAT22(iVar5,uVar3 - *(uint *)((int)param_1 + 0x38));
    *(undefined4 *)((int)param_1 + 0x38) = local_6;
    *(long *)((int)param_1 + 0x40) = *(long *)((int)param_1 + 0x40) + local_a;
    plVar4 = (long *)__aFldiv(*(undefined4 *)((int)param_1 + 0x40),1000);
    lVar1 = plVar4[1];
    *(long *)((int)param_1 + 0x3c) = *(long *)((int)param_1 + 0x3c) + *plVar4;
    *(long *)((int)param_1 + 0x40) = lVar1;
    *(long *)((int)param_1 + 0x44) = *(long *)((int)param_1 + 0x3c) * 0x3c;
    sVar2 = (qword)*(ulong *)((int)param_1 + 0x40) * 0x3c;
    uVar6 = (undefined2)((qword)sVar2 >> 0x20);
    plVar4 = (long *)__aFldiv((long)sVar2,1000);
    *(long *)((int)param_1 + 0x44) = *(long *)((int)param_1 + 0x44) + *plVar4;
  }
  *param_2 = *(undefined4 *)((int)param_1 + 0x44);
  return uVar3;
}



// ==== 1008:5f7c  Game_DeletingDtor ====

/* [class] vtable 1008:5fca; calls app_Shutdown */

Game * __stdcall16far Game_DeletingDtor(Game *this,uint param_2,byte param_3)

{
  undefined2 unaff_SI;
  
  app_Shutdown(this,unaff_SI);
  if ((param_2 & 1) != 0) {
    operator_delete(this);
  }
  return this;
}



// ==== 1008:5fce  ui_UpdateCursorAndControls ====

/* [ui] GetCursorPos/LoadCursor/INI (inferred) */

undefined2 * __stdcall16far
ui_UpdateCursorAndControls
          (undefined2 *param_1,int param_2,undefined4 param_3,undefined2 param_4,undefined2 param_5,
          undefined2 param_6)

{
  char *pcVar1;
  char cVar2;
  undefined4 uVar3;
  undefined2 uVar4;
  char *pcVar5;
  undefined2 uVar6;
  int iVar7;
  uint uVar8;
  int iVar9;
  undefined4 *puVar10;
  undefined2 *puVar11;
  int iVar12;
  int iVar13;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined2 uVar14;
  undefined1 local_2e [30];
  undefined2 local_10;
  undefined2 local_e;
  undefined2 *local_c;
  int local_a;
  undefined1 *local_8;
  undefined2 *local_6;
  undefined2 local_4;
  
  *param_1 = 0xc89c;
  param_1[1] = 0x1008;
  param_1[10] = param_6;
  DAT_1030_20a0 = param_6;
  param_1[0xc] = param_5;
  DAT_1030_20a2 = param_1;
  DAT_1030_20a4 = param_2;
  param_1[0x24a] = 0;
  *(undefined4 *)(param_1 + 2) = param_3;
  DAT_1030_20a6 = 0;
  param_1[0xcf] = param_4;
  param_1[0x1a] = 0;
  param_1[0x23d] = 0;
  *(undefined1 *)(param_1 + 0x24b) = 0;
  param_1[0x23e] = 0xffff;
  param_1[0x29] = 0;
  param_1[0x28] = 0;
  uVar14 = 0x1008;
  GETPRIVATEPROFILESTRING
            (unaff_CS,0x38e0,0x1008,0xf,local_2e,unaff_SS,0x399c,0x1008,0xc428,0x1008,0x38f2);
  uVar4 = lib_crt_1000_3848(local_2e);
  param_1[6] = uVar4;
  param_1[0xd0] = 0;
  param_1[0xe] = 0;
  param_1[0xd] = 1;
  param_1[0x11] = 1;
  param_1[0x10] = 0;
  param_1[0x22a] = 0;
  param_1[0x256] = 0;
  param_1[0x2d] = 1;
  param_1[0x12] = 0;
  param_1[0x2a] = 0;
  param_1[0x13] = 0;
  param_1[0x26] = 0;
  param_1[0x25] = 0;
  param_1[0x2b] = 0;
  param_1[0x22e] = 0;
  *(undefined4 *)(param_1 + 0x22f) = 0;
  *(undefined4 *)(param_1 + 0x235) = 0;
  param_1[0x27] = 0;
  param_1[0xd3] = 0;
  param_1[0x22c] = 0;
  param_1[0x249] = 0;
  param_1[0x248] = 0;
  param_1[0x2c] = 1;
  SETRECTEMPTY(0x1000,param_1 + 0x231,param_2,uVar14);
  iVar9 = 0;
  param_1[0xd4] = 0;
  param_1[7] = 0;
  local_4 = 0;
  local_c = param_1 + 0xca;
  local_a = param_2;
  local_6 = (undefined2 *)&DAT_1030_2096;
  local_8 = (undefined1 *)&DAT_1030_1ff6;
  iVar7 = 0;
  puVar11 = local_c;
  do {
    *local_8 = 0;
    *local_6 = 0;
    *puVar11 = 0;
    *(undefined4 *)((int)(undefined4 *)&DAT_1030_20cc + iVar7) = 0xffffffff;
    *(undefined4 *)((int)(undefined4 *)&DAT_1030_20e0 + iVar7) = 0xffffffff;
    *(undefined4 *)((int)(undefined4 *)&DAT_1030_20f4 + iVar7) = 0xffffffff;
    *(undefined2 *)((int)(undefined2 *)&DAT_1030_20b8 + iVar7) = 0xffff;
    *(undefined2 *)((int)(undefined2 *)&DAT_1030_20ba + iVar7) = 0xffff;
    ((undefined1 *)&DAT_1030_2138)[iVar9] = 0;
    ((undefined1 *)&DAT_1030_2188)[iVar9] = 0;
    ((undefined1 *)&DAT_1030_21d8)[iVar9] = 0;
    ((undefined1 *)&DAT_1030_2228)[iVar9] = 0;
    iVar9 = iVar9 + 0x10;
    iVar7 = iVar7 + 4;
    puVar11 = puVar11 + 1;
    local_6 = local_6 + 1;
    local_8 = local_8 + 0x20;
  } while (local_8 < (undefined1 *)0x2077);
  DAT_1030_0452 = 0;
  param_1[0xc6] = 0;
  param_1[199] = 0;
  DAT_1030_20b4 = 0;
  DAT_1030_2108 = 0;
  DAT_1030_2118 = 0;
  DAT_1030_2128 = 0;
  DAT_1030_20b6 = 0;
  DAT_1030_0458 = 0;
  DAT_1030_045a = 0;
  DAT_1030_045c = 0;
  param_1[0xc9] = 0;
  param_1[200] = 1;
  param_1[0xc5] = 0;
  *(undefined1 *)(param_1 + 0xd9) = 0;
  ui_HandleControlPanel(param_1,param_2);
  puVar10 = (undefined4 *)(param_1 + 0x1837);
  local_6 = (undefined2 *)param_2;
  local_4 = 0x1e;
  iVar7 = 0x1e;
  do {
    *puVar10 = 0;
    *(undefined2 *)(puVar10 + 1) = 0x14;
    *(undefined2 *)((int)puVar10 + 6) = 0x14;
    *(undefined2 *)(puVar10 + 2) = 0;
    puVar10 = (undefined4 *)((int)puVar10 + 10);
    iVar7 = iVar7 + -1;
  } while (iVar7 != 0);
  param_1[0x1ec] = 0;
  param_1[0x1ed] = 0;
  param_1[0x1ee] = 0;
  iVar7 = param_2;
  uVar4 = LOADCURSOR(0x1008,0x7f00,0);
  *(undefined2 *)0x20ae = uVar4;
  uVar4 = LOADCURSOR((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x159,0);
  *(undefined2 *)&DAT_1030_20b0 = uVar4;
  uVar4 = LOADCURSOR((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x1b4,0);
  *(undefined2 *)0x20b2 = uVar4;
  GETPRIVATEPROFILESTRING
            ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,0x1f,0x2278,
             unaff_SS,0xc42e,0x1008,0xc436,0x1008,0xc43c);
  uVar4 = 0x1008;
  GETPRIVATEPROFILESTRING
            ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,9,0x23b8,
             unaff_SS,0xc442,0x1008,0xc44a,0x1008,0xc43c);
  iVar9 = 0;
  local_6 = (undefined2 *)0x0;
  local_8 = (undefined1 *)0x0;
  iVar12 = 0;
  do {
    cVar2 = *(char *)(iVar12 + 0x23b8);
    local_4 = CONCAT11(cVar2,(undefined1)local_4);
    iVar12 = iVar12 + 1;
    if (cVar2 != ',') {
      *(char *)(iVar9 + 0x23b8) = cVar2;
      iVar9 = iVar9 + 1;
    }
  } while (cVar2 != '\0');
  uVar14 = lib_crt_1000_3848(0x23b8);
  *(undefined2 *)0x241c = uVar14;
  *(int *)0x241e = iVar7;
  pcVar5 = (char *)0x23b8;
  uVar8 = 0xffff;
  do {
    if (uVar8 == 0) break;
    uVar8 = uVar8 - 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
  } while (*pcVar1 != '\0');
  uVar8 = ~uVar8;
  local_6 = (undefined2 *)(uVar8 - 1);
  if (0 < (int)local_6) {
    local_4 = (int)(uVar8 - 2) / 3;
    iVar7 = (int)(uVar8 - 2) % 3;
    iVar9 = local_4 + (int)local_6;
    if ((local_4 != 0) && (iVar9 < 10)) {
      *(undefined1 *)(iVar9 + 0x23b8) = 0;
      iVar9 = iVar9 + -1;
      iVar12 = uVar8 - 2;
      if (local_4 != 0) {
        iVar13 = local_4;
        do {
          *(undefined1 *)(iVar9 + 0x23b8) = *(undefined1 *)(iVar12 + 0x23b8);
          *(undefined1 *)(iVar9 + 0x23b7) = *(undefined1 *)(iVar12 + 0x23b7);
          *(undefined1 *)(iVar9 + 0x23b6) = *(undefined1 *)(iVar12 + 0x23b6);
          iVar12 = iVar12 + -3;
          *(undefined1 *)(iVar9 + 0x23b5) = 0x2c;
          iVar9 = iVar9 + -4;
          iVar13 = iVar13 + -1;
        } while (iVar13 != 0);
      }
    }
  }
  GETPRIVATEPROFILESTRING
            (0x1000,0x38e0,0x1008,0x1f,0x2298,unaff_SS,0xc452,0x1008,0xc458,0x1008,0xc43c);
  GETPRIVATEPROFILESTRING
            ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,9,0x23c2,
             unaff_SS,0xc45e,0x1008,0xc464,0x1008,0xc43c);
  iVar9 = 0;
  iVar12 = 0;
  do {
    cVar2 = *(char *)(iVar12 + 0x23c2);
    local_4 = CONCAT11(cVar2,(undefined1)local_4);
    iVar12 = iVar12 + 1;
    if (cVar2 != ',') {
      *(char *)(iVar9 + 0x23c2) = cVar2;
      iVar9 = iVar9 + 1;
    }
  } while (cVar2 != '\0');
  uVar14 = lib_crt_1000_3848(0x23c2);
  *(undefined2 *)0x2420 = uVar14;
  *(int *)0x2422 = iVar7;
  pcVar5 = (char *)0x23c2;
  uVar8 = 0xffff;
  do {
    if (uVar8 == 0) break;
    uVar8 = uVar8 - 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
  } while (*pcVar1 != '\0');
  uVar8 = ~uVar8;
  local_6 = (undefined2 *)(uVar8 - 1);
  if (0 < (int)local_6) {
    local_4 = (int)(uVar8 - 2) / 3;
    iVar7 = (int)(uVar8 - 2) % 3;
    iVar9 = local_4 + (int)local_6;
    if ((local_4 != 0) && (iVar9 < 10)) {
      *(undefined1 *)(iVar9 + 0x23c2) = 0;
      iVar9 = iVar9 + -1;
      iVar12 = uVar8 - 2;
      if (local_4 != 0) {
        iVar13 = local_4;
        do {
          *(undefined1 *)(iVar9 + 0x23c2) = *(undefined1 *)(iVar12 + 0x23c2);
          *(undefined1 *)(iVar9 + 0x23c1) = *(undefined1 *)(iVar12 + 0x23c1);
          *(undefined1 *)(iVar9 + 0x23c0) = *(undefined1 *)(iVar12 + 0x23c0);
          iVar12 = iVar12 + -3;
          *(undefined1 *)(iVar9 + 0x23bf) = 0x2c;
          iVar9 = iVar9 + -4;
          iVar13 = iVar13 + -1;
        } while (iVar13 != 0);
      }
    }
  }
  GETPRIVATEPROFILESTRING
            (0x1000,0x38e0,0x1008,0x1f,0x22b8,unaff_SS,0xc46c,0x1008,0xc470,0x1008,0xc43c);
  GETPRIVATEPROFILESTRING
            ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,9,0x23cc,
             unaff_SS,0xc476,0x1008,0xc47c,0x1008,0xc43c);
  iVar9 = 0;
  iVar12 = 0;
  do {
    cVar2 = *(char *)(iVar12 + 0x23cc);
    local_4 = CONCAT11(cVar2,(undefined1)local_4);
    iVar12 = iVar12 + 1;
    if (cVar2 != ',') {
      *(char *)(iVar9 + 0x23cc) = cVar2;
      iVar9 = iVar9 + 1;
    }
  } while (cVar2 != '\0');
  uVar14 = lib_crt_1000_3848(0x23cc);
  *(undefined2 *)0x2424 = uVar14;
  *(int *)0x2426 = iVar7;
  pcVar5 = (char *)0x23cc;
  uVar8 = 0xffff;
  do {
    if (uVar8 == 0) break;
    uVar8 = uVar8 - 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
  } while (*pcVar1 != '\0');
  uVar8 = ~uVar8;
  local_6 = (undefined2 *)(uVar8 - 1);
  if (0 < (int)local_6) {
    local_4 = (int)(uVar8 - 2) / 3;
    iVar7 = (int)(uVar8 - 2) % 3;
    iVar9 = local_4 + (int)local_6;
    if ((local_4 != 0) && (iVar9 < 10)) {
      *(undefined1 *)(iVar9 + 0x23cc) = 0;
      iVar9 = iVar9 + -1;
      iVar12 = uVar8 - 2;
      if (local_4 != 0) {
        iVar13 = local_4;
        do {
          *(undefined1 *)(iVar9 + 0x23cc) = *(undefined1 *)(iVar12 + 0x23cc);
          *(undefined1 *)(iVar9 + 0x23cb) = *(undefined1 *)(iVar12 + 0x23cb);
          *(undefined1 *)(iVar9 + 0x23ca) = *(undefined1 *)(iVar12 + 0x23ca);
          iVar12 = iVar12 + -3;
          *(undefined1 *)(iVar9 + 0x23c9) = 0x2c;
          iVar9 = iVar9 + -4;
          iVar13 = iVar13 + -1;
        } while (iVar13 != 0);
      }
    }
  }
  GETPRIVATEPROFILESTRING
            (0x1000,0x38e0,0x1008,0x1f,0x22d8,unaff_SS,0xc484,0x1008,0xc48a,0x1008,0xc43c);
  GETPRIVATEPROFILESTRING
            ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,9,0x23d6,
             unaff_SS,0xc490,0x1008,0xc496,0x1008,0xc43c);
  iVar9 = 0;
  iVar12 = 0;
  do {
    cVar2 = *(char *)(iVar12 + 0x23d6);
    local_4 = CONCAT11(cVar2,(undefined1)local_4);
    iVar12 = iVar12 + 1;
    if (cVar2 != ',') {
      *(char *)(iVar9 + 0x23d6) = cVar2;
      iVar9 = iVar9 + 1;
    }
  } while (cVar2 != '\0');
  uVar14 = lib_crt_1000_3848(0x23d6);
  *(undefined2 *)0x2428 = uVar14;
  *(int *)0x242a = iVar7;
  pcVar5 = (char *)0x23d6;
  uVar8 = 0xffff;
  do {
    if (uVar8 == 0) break;
    uVar8 = uVar8 - 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
  } while (*pcVar1 != '\0');
  uVar8 = ~uVar8;
  local_6 = (undefined2 *)(uVar8 - 1);
  if (0 < (int)local_6) {
    local_4 = (int)(uVar8 - 2) / 3;
    iVar7 = (int)(uVar8 - 2) % 3;
    iVar9 = local_4 + (int)local_6;
    if ((local_4 != 0) && (iVar9 < 10)) {
      *(undefined1 *)(iVar9 + 0x23d6) = 0;
      iVar9 = iVar9 + -1;
      iVar12 = uVar8 - 2;
      if (local_4 != 0) {
        iVar13 = local_4;
        do {
          *(undefined1 *)(iVar9 + 0x23d6) = *(undefined1 *)(iVar12 + 0x23d6);
          *(undefined1 *)(iVar9 + 0x23d5) = *(undefined1 *)(iVar12 + 0x23d5);
          *(undefined1 *)(iVar9 + 0x23d4) = *(undefined1 *)(iVar12 + 0x23d4);
          iVar12 = iVar12 + -3;
          *(undefined1 *)(iVar9 + 0x23d3) = 0x2c;
          iVar9 = iVar9 + -4;
          iVar13 = iVar13 + -1;
        } while (iVar13 != 0);
      }
    }
  }
  GETPRIVATEPROFILESTRING
            (0x1000,0x38e0,0x1008,0x1f,0x22f8,unaff_SS,0xc49e,0x1008,0xc4a4,0x1008,0xc43c);
  GETPRIVATEPROFILESTRING
            ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,9,0x23e0,
             unaff_SS,0xc4aa,0x1008,0xc4b0,0x1008,0xc43c);
  iVar9 = 0;
  iVar12 = 0;
  do {
    cVar2 = *(char *)(iVar12 + 0x23e0);
    local_4 = CONCAT11(cVar2,(undefined1)local_4);
    iVar12 = iVar12 + 1;
    if (cVar2 != ',') {
      *(char *)(iVar9 + 0x23e0) = cVar2;
      iVar9 = iVar9 + 1;
    }
  } while (cVar2 != '\0');
  uVar14 = lib_crt_1000_3848(0x23e0);
  *(undefined2 *)0x242c = uVar14;
  *(int *)0x242e = iVar7;
  pcVar5 = (char *)0x23e0;
  uVar8 = 0xffff;
  do {
    if (uVar8 == 0) break;
    uVar8 = uVar8 - 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
  } while (*pcVar1 != '\0');
  uVar8 = ~uVar8;
  local_6 = (undefined2 *)(uVar8 - 1);
  if (0 < (int)local_6) {
    local_4 = (int)(uVar8 - 2) / 3;
    iVar7 = (int)(uVar8 - 2) % 3;
    iVar9 = local_4 + (int)local_6;
    if ((local_4 != 0) && (iVar9 < 10)) {
      *(undefined1 *)(iVar9 + 0x23e0) = 0;
      iVar9 = iVar9 + -1;
      iVar12 = uVar8 - 2;
      if (local_4 != 0) {
        iVar13 = local_4;
        do {
          *(undefined1 *)(iVar9 + 0x23e0) = *(undefined1 *)(iVar12 + 0x23e0);
          *(undefined1 *)(iVar9 + 0x23df) = *(undefined1 *)(iVar12 + 0x23df);
          *(undefined1 *)(iVar9 + 0x23de) = *(undefined1 *)(iVar12 + 0x23de);
          iVar12 = iVar12 + -3;
          *(undefined1 *)(iVar9 + 0x23dd) = 0x2c;
          iVar9 = iVar9 + -4;
          iVar13 = iVar13 + -1;
        } while (iVar13 != 0);
      }
    }
  }
  GETPRIVATEPROFILESTRING
            (0x1000,0x38e0,0x1008,0x1f,0x2318,unaff_SS,0xc4b8,0x1008,0xc4c2,0x1008,0xc43c);
  GETPRIVATEPROFILESTRING
            ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,9,0x23ea,
             unaff_SS,0xc4c8,0x1008,0xc4ce,0x1008,0xc43c);
  iVar9 = 0;
  iVar12 = 0;
  do {
    cVar2 = *(char *)(iVar12 + 0x23ea);
    local_4 = CONCAT11(cVar2,(undefined1)local_4);
    iVar12 = iVar12 + 1;
    if (cVar2 != ',') {
      *(char *)(iVar9 + 0x23ea) = cVar2;
      iVar9 = iVar9 + 1;
    }
  } while (cVar2 != '\0');
  uVar14 = lib_crt_1000_3848(0x23ea);
  *(undefined2 *)0x2430 = uVar14;
  *(int *)0x2432 = iVar7;
  pcVar5 = (char *)0x23ea;
  uVar8 = 0xffff;
  do {
    if (uVar8 == 0) break;
    uVar8 = uVar8 - 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
  } while (*pcVar1 != '\0');
  uVar8 = ~uVar8;
  local_6 = (undefined2 *)(uVar8 - 1);
  if (0 < (int)local_6) {
    local_4 = (int)(uVar8 - 2) / 3;
    iVar7 = (int)(uVar8 - 2) % 3;
    iVar9 = local_4 + (int)local_6;
    if ((local_4 != 0) && (iVar9 < 10)) {
      *(undefined1 *)(iVar9 + 0x23ea) = 0;
      iVar9 = iVar9 + -1;
      iVar12 = uVar8 - 2;
      if (local_4 != 0) {
        iVar13 = local_4;
        do {
          *(undefined1 *)(iVar9 + 0x23ea) = *(undefined1 *)(iVar12 + 0x23ea);
          *(undefined1 *)(iVar9 + 0x23e9) = *(undefined1 *)(iVar12 + 0x23e9);
          *(undefined1 *)(iVar9 + 0x23e8) = *(undefined1 *)(iVar12 + 0x23e8);
          iVar12 = iVar12 + -3;
          *(undefined1 *)(iVar9 + 0x23e7) = 0x2c;
          iVar9 = iVar9 + -4;
          iVar13 = iVar13 + -1;
        } while (iVar13 != 0);
      }
    }
  }
  GETPRIVATEPROFILESTRING
            (0x1000,0x38e0,0x1008,0x1f,0x2338,unaff_SS,0xc4d6,0x1008,0xc4de,0x1008,0xc43c);
  GETPRIVATEPROFILESTRING
            ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,9,0x23f4,
             unaff_SS,0xc4e4,0x1008,0xc4ea,0x1008,0xc43c);
  iVar9 = 0;
  iVar12 = 0;
  do {
    cVar2 = *(char *)(iVar12 + 0x23f4);
    local_4 = CONCAT11(cVar2,(undefined1)local_4);
    iVar12 = iVar12 + 1;
    if (cVar2 != ',') {
      *(char *)(iVar9 + 0x23f4) = cVar2;
      iVar9 = iVar9 + 1;
    }
  } while (cVar2 != '\0');
  uVar14 = lib_crt_1000_3848(0x23f4);
  *(undefined2 *)0x2434 = uVar14;
  *(int *)0x2436 = iVar7;
  pcVar5 = (char *)0x23f4;
  uVar8 = 0xffff;
  do {
    if (uVar8 == 0) break;
    uVar8 = uVar8 - 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
  } while (*pcVar1 != '\0');
  uVar8 = ~uVar8;
  local_6 = (undefined2 *)(uVar8 - 1);
  if (0 < (int)local_6) {
    local_4 = (int)(uVar8 - 2) / 3;
    iVar7 = (int)(uVar8 - 2) % 3;
    iVar9 = local_4 + (int)local_6;
    if ((local_4 != 0) && (iVar9 < 10)) {
      *(undefined1 *)(iVar9 + 0x23f4) = 0;
      iVar9 = iVar9 + -1;
      iVar12 = uVar8 - 2;
      if (local_4 != 0) {
        iVar13 = local_4;
        do {
          *(undefined1 *)(iVar9 + 0x23f4) = *(undefined1 *)(iVar12 + 0x23f4);
          *(undefined1 *)(iVar9 + 0x23f3) = *(undefined1 *)(iVar12 + 0x23f3);
          *(undefined1 *)(iVar9 + 0x23f2) = *(undefined1 *)(iVar12 + 0x23f2);
          iVar12 = iVar12 + -3;
          *(undefined1 *)(iVar9 + 0x23f1) = 0x2c;
          iVar9 = iVar9 + -4;
          iVar13 = iVar13 + -1;
        } while (iVar13 != 0);
      }
    }
  }
  GETPRIVATEPROFILESTRING
            (0x1000,0x38e0,0x1008,0x1f,(undefined1 *)&DAT_1030_2358,unaff_SS,0xc4f2,0x1008,0xc4fa,
             0x1008,0xc43c);
  GETPRIVATEPROFILESTRING
            ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,9,0x23fe,
             unaff_SS,0xc500,0x1008,0xc506,0x1008,0xc43c);
  iVar9 = 0;
  iVar12 = 0;
  do {
    cVar2 = *(char *)(iVar12 + 0x23fe);
    local_4 = CONCAT11(cVar2,(undefined1)local_4);
    iVar12 = iVar12 + 1;
    if (cVar2 != ',') {
      *(char *)(iVar9 + 0x23fe) = cVar2;
      iVar9 = iVar9 + 1;
    }
  } while (cVar2 != '\0');
  uVar14 = lib_crt_1000_3848(0x23fe);
  *(undefined2 *)0x2438 = uVar14;
  *(int *)0x243a = iVar7;
  pcVar5 = (char *)0x23fe;
  uVar8 = 0xffff;
  do {
    if (uVar8 == 0) break;
    uVar8 = uVar8 - 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
  } while (*pcVar1 != '\0');
  uVar8 = ~uVar8;
  local_6 = (undefined2 *)(uVar8 - 1);
  if (0 < (int)local_6) {
    local_4 = (int)(uVar8 - 2) / 3;
    iVar7 = (int)(uVar8 - 2) % 3;
    iVar9 = local_4 + (int)local_6;
    if ((local_4 != 0) && (iVar9 < 10)) {
      *(undefined1 *)(iVar9 + 0x23fe) = 0;
      iVar9 = iVar9 + -1;
      iVar12 = uVar8 - 2;
      if (local_4 != 0) {
        iVar13 = local_4;
        do {
          *(undefined1 *)(iVar9 + 0x23fe) = *(undefined1 *)(iVar12 + 0x23fe);
          *(undefined1 *)(iVar9 + 0x23fd) = *(undefined1 *)(iVar12 + 0x23fd);
          *(undefined1 *)(iVar9 + 0x23fc) = *(undefined1 *)(iVar12 + 0x23fc);
          iVar12 = iVar12 + -3;
          *(undefined1 *)(iVar9 + 0x23fb) = 0x2c;
          iVar9 = iVar9 + -4;
          iVar13 = iVar13 + -1;
        } while (iVar13 != 0);
      }
    }
  }
  GETPRIVATEPROFILESTRING
            (0x1000,0x38e0,0x1008,0x1f,(undefined2 *)&DAT_1030_2378,unaff_SS,0xc50e,0x1008,0xc516,
             0x1008,0xc43c);
  GETPRIVATEPROFILESTRING
            ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,9,
             (undefined2 *)&DAT_1030_2408,unaff_SS,0xc51c,0x1008,0xc522,0x1008,0xc43c);
  iVar9 = 0;
  iVar12 = 0;
  do {
    cVar2 = *(char *)((int)(undefined2 *)&DAT_1030_2408 + iVar12);
    local_4 = CONCAT11(cVar2,(undefined1)local_4);
    iVar12 = iVar12 + 1;
    if (cVar2 != ',') {
      *(char *)((int)(undefined2 *)&DAT_1030_2408 + iVar9) = cVar2;
      iVar9 = iVar9 + 1;
    }
  } while (cVar2 != '\0');
  uVar14 = lib_crt_1000_3848((undefined2 *)&DAT_1030_2408);
  *(undefined2 *)(undefined4 *)&DAT_1030_243c = uVar14;
  *(int *)((int)(undefined4 *)&DAT_1030_243c + 2) = iVar7;
  pcVar5 = (char *)&DAT_1030_2408;
  uVar8 = 0xffff;
  do {
    if (uVar8 == 0) break;
    uVar8 = uVar8 - 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
  } while (*pcVar1 != '\0');
  uVar8 = ~uVar8;
  local_6 = (undefined2 *)(uVar8 - 1);
  if (0 < (int)local_6) {
    local_4 = (int)(uVar8 - 2) / 3;
    iVar7 = (int)(uVar8 - 2) % 3;
    iVar9 = local_4 + (int)local_6;
    if ((local_4 != 0) && (iVar9 < 10)) {
      *(undefined1 *)((int)(undefined2 *)&DAT_1030_2408 + iVar9) = 0;
      iVar9 = iVar9 + -1;
      iVar12 = uVar8 - 2;
      if (local_4 != 0) {
        iVar13 = local_4;
        do {
          *(undefined1 *)((int)(undefined2 *)&DAT_1030_2408 + iVar9) =
               *(undefined1 *)((int)(undefined2 *)&DAT_1030_2408 + iVar12);
          *(undefined1 *)(iVar9 + 0x2407) = *(undefined1 *)(iVar12 + 0x2407);
          *(undefined1 *)(iVar9 + 0x2406) = *(undefined1 *)(iVar12 + 0x2406);
          iVar12 = iVar12 + -3;
          *(undefined1 *)(iVar9 + 0x2405) = 0x2c;
          iVar9 = iVar9 + -4;
          iVar13 = iVar13 + -1;
        } while (iVar13 != 0);
      }
    }
  }
  uVar14 = uVar4;
  GETPRIVATEPROFILESTRING
            (0x1000,0x38e0,0x1008,0x1f,(undefined2 *)&DAT_1030_2398,unaff_SS,0xc52a,0x1008,0xc534,
             0x1008,0xc43c);
  GETPRIVATEPROFILESTRING
            ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,9,
             (undefined2 *)&DAT_1030_2412,unaff_SS,0xc53c,0x1008,0xc542,0x1008,0xc43c);
  iVar9 = 0;
  iVar12 = 0;
  do {
    cVar2 = *(char *)((int)(undefined2 *)&DAT_1030_2412 + iVar12);
    local_4 = CONCAT11(cVar2,(undefined1)local_4);
    iVar12 = iVar12 + 1;
    if (cVar2 != ',') {
      *(char *)((int)(undefined2 *)&DAT_1030_2412 + iVar9) = cVar2;
      iVar9 = iVar9 + 1;
    }
  } while (cVar2 != '\0');
  uVar6 = lib_crt_1000_3848((undefined2 *)&DAT_1030_2412);
  *(undefined2 *)(undefined4 *)&DAT_1030_2440 = uVar6;
  *(int *)((int)(undefined4 *)&DAT_1030_2440 + 2) = iVar7;
  pcVar5 = (char *)&DAT_1030_2412;
  uVar8 = 0xffff;
  do {
    if (uVar8 == 0) break;
    uVar8 = uVar8 - 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
  } while (*pcVar1 != '\0');
  uVar8 = ~uVar8;
  local_6 = (undefined2 *)(uVar8 - 1);
  if (0 < (int)local_6) {
    local_4 = (int)(uVar8 - 2) / 3;
    iVar7 = local_4 + (int)local_6;
    if ((local_4 != 0) && (iVar7 < 10)) {
      *(undefined1 *)((int)(undefined2 *)&DAT_1030_2412 + iVar7) = 0;
      iVar9 = uVar8 - 2;
      if (local_4 != 0) {
        iVar12 = local_4;
        do {
          *(undefined1 *)(iVar7 + 0x2411) =
               *(undefined1 *)((int)(undefined2 *)&DAT_1030_2412 + iVar9);
          *(undefined1 *)(iVar7 + 0x2410) = *(undefined1 *)(iVar9 + 0x2411);
          *(undefined1 *)(iVar7 + 0x240f) = *(undefined1 *)(iVar9 + 0x2410);
          iVar9 = iVar9 + -3;
          *(undefined1 *)(iVar7 + 0x240e) = 0x2c;
          iVar12 = iVar12 + -1;
          iVar7 = iVar7 + -4;
        } while (iVar12 != 0);
      }
    }
  }
  param_1[0x19ee] = 0;
  param_1[0x19f1] = 0;
  *(undefined4 *)(param_1 + 0x1b) = 0;
  *(undefined4 *)(param_1 + 0x23) = 0;
  *(undefined4 *)(param_1 + 0x21) = 0;
  *(undefined4 *)(param_1 + 0x1f) = 0;
  *(undefined4 *)(param_1 + 0x1d) = 0;
  param_1[0x10] = 0;
  param_1[0x1fa] = 0;
  param_1[0x228] = 0;
  param_1[0x22a] = 0;
  param_1[0x229] = 0;
  param_1[0x22d] = 0;
  param_1[0xf] = 0;
  iVar7 = param_2;
  SETRECT(0x1000,0xffff,0xffff,0xffff,0xffff,param_1 + 0x18cd);
  SETRECTEMPTY((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,param_1 + 0x14,param_2,iVar7
               ,uVar4,uVar14);
  puVar10 = (undefined4 *)(param_1 + 0x1933);
  local_6 = (undefined2 *)param_2;
  local_4 = 0x11;
  iVar7 = 0x11;
  do {
    *(undefined2 *)puVar10 = 0xffff;
    *(undefined2 *)((int)puVar10 + 2) = 0xffff;
    uVar3 = *puVar10;
    puVar10[3] = uVar3;
    puVar10[2] = uVar3;
    puVar10[1] = uVar3;
    *(undefined2 *)(puVar10 + 4) = 0;
    *(undefined4 *)((int)puVar10 + 0x12) = 0;
    puVar10 = (undefined4 *)((int)puVar10 + 0x16);
    iVar7 = iVar7 + -1;
  } while (iVar7 != 0);
  param_1[0x1fd] = 0;
  param_1[0xd7] = 0;
  param_1[0xd8] = 0;
  param_1[0x1fe] = 0;
  param_1[0x1ff] = 0;
  param_1[0xd6] = 0;
  param_1[0x1f8] = 0;
  param_1[500] = 0;
  param_1[0x247] = 0;
  SETRECTEMPTY((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,param_1 + 0x23f,param_2);
  SETRECTEMPTY((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,param_1 + 0x243,param_2);
  param_1[0x1f5] = 0;
  param_1[0x200] = 0;
  GETCURSORPOS((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,&local_10);
  param_1[0x18] = local_10;
  param_1[0x19] = local_e;
  param_1[0x2e] = 0xffff;
  param_1[0x2f] = 0xffff;
  param_1[0x30] = 0xffff;
  param_1[0x31] = 0xffff;
  param_1[0x32] = 0;
  ui_SetCursor(param_1,param_2,param_1[0x19],param_1[0x18]);
  return param_1;
}



// ==== 1008:6ca2  FUN_1008_6ca2 ====

void __stdcall16far FUN_1008_6ca2(undefined4 *param_1)

{
  undefined2 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  char *unaff_CS;
  char *pcVar5;
  char *pcVar6;
  undefined2 unaff_SS;
  undefined1 local_104 [256];
  int local_4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  *(undefined2 *)param_1 = 0xc89c;
  *(undefined2 *)((int)puVar3 + 2) = 0x1008;
  local_4 = 0xff;
  if (*(int *)((int)puVar3 + 0x26) != 0) {
    local_104[0] = 0;
    MCISENDSTRING(unaff_CS,*(undefined2 *)(puVar3 + 5),0xff,local_104,unaff_SS,0xc688);
    local_104[0] = 0;
    MCISENDSTRING((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0xff,local_104,unaff_SS
                  ,0xc576);
    unaff_CS = (char *)0x1018;
    vet_SetBusyFlags((VetVM *)*(undefined4 *)((int)puVar3[1] + 0x20),0,2);
    *(undefined2 *)((int)puVar3 + 0x26) = 0;
    if (puVar3[1] != 0) {
      stage_ClearFlag506(*(undefined4 *)((int)puVar3[1] + 4));
      unaff_CS = (char *)0x1010;
      wave_PlayBuffer((WavePlayer *)*(undefined4 *)((int)puVar3[1] + 0x1c));
    }
  }
  *(undefined2 *)(puVar3 + 0xd) = 0;
  DAT_1030_036a = 0;
  pcVar5 = unaff_CS;
  if (*(int *)(puVar3 + 0xe) != 0) {
    pcVar5 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    DESTROYWINDOW(unaff_CS,*(undefined2 *)(puVar3 + 0xe));
  }
  *(undefined2 *)(puVar3 + 0xe) = 0;
  pcVar6 = pcVar5;
  if (*(int *)((int)puVar3 + 0x36) != 0) {
    pcVar6 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    DESTROYWINDOW(pcVar5,*(undefined2 *)((int)puVar3 + 0x36));
  }
  *(undefined2 *)((int)puVar3 + 0x36) = 0;
  if (*(int *)(puVar3 + 0xcf7) != 0) {
    GLOBALFREE(pcVar6,*(undefined2 *)(puVar3 + 0xcf7));
  }
  *(undefined2 *)(puVar3 + 0xcf7) = 0;
  *(undefined2 *)((int)puVar3 + 0x33e2) = 0;
  DAT_1030_036c = 0;
  FUN_1008_7fe2(puVar3,uVar4,0);
  FUN_1008_b9c0(puVar3,uVar4,0);
  local_4 = 0;
  do {
    iVar2 = 0;
    do {
      puVar1 = (undefined2 *)((int)*param_1 + 0x60);
      (*(code *)*puVar1)(0x1008,puVar3,uVar4,iVar2,local_4);
      iVar2 = iVar2 + 1;
    } while (iVar2 < 5);
    local_4 = local_4 + 1;
  } while (local_4 < 0x46);
  iVar2 = 0;
  do {
    puVar1 = (undefined2 *)((int)*param_1 + 0x78);
    (*(code *)*puVar1)(0x1008,puVar3,uVar4,iVar2);
    iVar2 = iVar2 + 1;
  } while (iVar2 < 0x1e);
  return;
}



// ==== 1008:6e14  FUN_1008_6e14 ====

void __stdcall16far FUN_1008_6e14(undefined4 *param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  int iVar2;
  
  puVar1 = (undefined2 *)((int)*param_1 + 0xb0);
  (*(code *)*puVar1)();
  *(undefined2 *)(param_1 + 0x16) = 1;
  *(undefined4 *)((int)param_1 + 0x46a) = 0;
  *(undefined2 *)((int)param_1 + 0x4e) = 0;
  DAT_1030_0282 = 0;
  *(undefined2 *)((int)param_1 + 0x5a) = 1;
  *(undefined2 *)(param_1 + 8) = 0;
  *(undefined2 *)(param_1 + 0x115) = 0;
  if (*(int *)(param_1 + 0xfd) != 0) {
    *(undefined2 *)(param_1 + 0x114) = 1;
  }
  *(undefined2 *)(param_1 + 0xd) = 0;
  iVar2 = (int)*param_1;
  (*(code *)*(undefined2 *)(iVar2 + 0x104))();
  (*(code *)*(undefined2 *)(iVar2 + 0x10))();
  *(undefined2 *)((int)param_1 + 0x452) = 0;
  (*(code *)*(undefined2 *)(iVar2 + 0x14))();
  *(undefined2 *)(param_1 + 0x13) = 0;
  *(undefined2 *)((int)param_1 + 0x4a) = 0;
  *(undefined2 *)((int)param_1 + 0x56) = 0;
  if (*(int *)(param_1 + 0x117) != 0) {
    GLOBALUNLOCK();
    GLOBALFREE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
               *(undefined2 *)(param_1 + 0x117));
    *(undefined2 *)(param_1 + 0x117) = 0;
    *(undefined4 *)((int)param_1 + 0x45e) = 0;
  }
  timer_Resume(param_1[1]);
  return;
}



// ==== 1008:6efa  FUN_1008_6efa ====

void __stdcall16far
FUN_1008_6efa(undefined2 param_1,undefined2 param_2,char *param_3,undefined2 param_4)

{
  char *pcVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  char *pcVar6;
  
  uVar3 = 0xffff;
  pcVar6 = param_3;
  do {
    if (uVar3 == 0) break;
    uVar3 = uVar3 - 1;
    pcVar1 = pcVar6;
    pcVar6 = pcVar6 + 1;
  } while (*pcVar1 != '\0');
  iVar4 = ~uVar3 - 1;
  if (0 < iVar4) {
    iVar2 = (int)(~uVar3 - 2) / 3;
    iVar5 = iVar2 + iVar4;
    if ((iVar2 != 0) && (iVar5 < 10)) {
      param_3[iVar5] = '\0';
      for (; iVar2 != 0; iVar2 = iVar2 + -1) {
        param_3[iVar5 + -1] = param_3[iVar4 + -1];
        param_3[iVar5 + -2] = param_3[iVar4 + -2];
        iVar4 = iVar4 + -3;
        param_3[iVar5 + -3] = param_3[iVar4];
        iVar5 = iVar5 + -4;
        param_3[iVar5] = ',';
      }
    }
  }
  return;
}



// ==== 1008:6f7e  FUN_1008_6f7e ====

void __stdcall16far FUN_1008_6f7e(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = 0;
  iVar3 = 0;
  do {
    cVar1 = *(char *)((int)param_3 + iVar3);
    iVar3 = iVar3 + 1;
    if (cVar1 != ',') {
      *(char *)((int)param_3 + iVar2) = cVar1;
      iVar2 = iVar2 + 1;
    }
  } while (cVar1 != '\0');
  return;
}



// ==== 1008:6fa8  game_ParseResultsTable ====

/* [game] parses tables at DS:2398/2440 (inferred) */

void __stdcall16far game_ParseResultsTable(TakePlayer *this,long param_2,byte *param_3)

{
  byte *pbVar1;
  char *pcVar2;
  byte *pbVar3;
  char *pcVar4;
  undefined2 *puVar5;
  int iVar6;
  uint uVar7;
  char *pcVar8;
  uint uVar9;
  byte *pbVar10;
  byte *pbVar11;
  byte *pbVar12;
  char *pcVar13;
  undefined2 uVar14;
  bool bVar15;
  bool bVar16;
  int local_e;
  int local_c;
  int local_a;
  char *local_8;
  char *local_6;
  long *local_4;
  
  local_e = 10;
  local_8 = (char *)0xa;
  local_c = 9;
  local_4 = (long *)&DAT_1030_2440;
  local_6 = (char *)&DAT_1030_2398;
  do {
    uVar14 = (undefined2)((ulong)param_3 >> 0x10);
    pbVar11 = (byte *)param_3;
    uVar7 = 0xffff;
    iVar6 = 0;
    pcVar13 = local_6;
    do {
      if (uVar7 == 0) break;
      uVar7 = uVar7 - 1;
      pcVar2 = pcVar13;
      pcVar13 = pcVar13 + 1;
    } while (*pcVar2 != '\0');
    pcVar8 = (char *)~uVar7;
    bVar15 = pcVar13 < pcVar8;
    pbVar12 = (byte *)(pcVar13 + -(int)pcVar8);
    bVar16 = pbVar12 == (byte *)0x0;
    pbVar10 = pbVar11;
    do {
      if (pcVar8 == (char *)0x0) break;
      pcVar8 = pcVar8 + -1;
      pbVar3 = pbVar12;
      pbVar12 = pbVar12 + 1;
      pbVar1 = pbVar10;
      pbVar10 = pbVar10 + 1;
      bVar15 = *pbVar1 < *pbVar3;
      bVar16 = *pbVar1 == *pbVar3;
    } while (bVar16);
    if (!bVar16) {
      iVar6 = (1 - (uint)bVar15) - (uint)(bVar15 != 0);
    }
    if (iVar6 == 0) {
      local_8 = (char *)local_c;
    }
    if (*local_4 <= param_2) {
      local_e = local_c;
    }
    local_4 = local_4 + -1;
    local_c = local_c + -1;
    local_6 = local_6 + -0x20;
  } while ((char *)0x2277 < local_6);
  if (local_e < 10) {
    if ((char *)local_e == local_8) {
      uVar14 = 10;
      lib_crt_1000_8070();
      puVar5 = (undefined2 *)((int)(void *)this->vtable + 0xbc);
      (*(code *)*puVar5)(0x1000,this,local_e * 10 + 0x23b8,0x1030,uVar14);
    }
    else {
      if ((int)local_8 <= local_e) {
        return;
      }
      iVar6 = (int)local_8 + -1;
      if (8 < iVar6) {
        iVar6 = 8;
      }
      if (local_e <= iVar6) {
        local_4 = (long *)(iVar6 * 4 + 0x2420);
        local_6 = (char *)(iVar6 * 10 + 0x23c2);
        local_8 = (char *)(iVar6 * 0x20 + 0x2298);
        local_a = (iVar6 - local_e) + 1;
        do {
          pcVar13 = local_8 + -0x20;
          uVar7 = 0xffff;
          do {
            if (uVar7 == 0) break;
            uVar7 = uVar7 - 1;
            pcVar2 = pcVar13;
            pcVar13 = pcVar13 + 1;
          } while (*pcVar2 != '\0');
          uVar7 = ~uVar7;
          pcVar13 = pcVar13 + -uVar7;
          pcVar8 = local_8;
          for (uVar9 = uVar7 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
            pcVar4 = pcVar8;
            pcVar8 = pcVar8 + 2;
            pcVar2 = pcVar13;
            pcVar13 = pcVar13 + 2;
            *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
          }
          for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
            pcVar4 = pcVar8;
            pcVar8 = pcVar8 + 1;
            pcVar2 = pcVar13;
            pcVar13 = pcVar13 + 1;
            *pcVar4 = *pcVar2;
          }
          pcVar13 = local_6 + -10;
          uVar7 = 0xffff;
          do {
            if (uVar7 == 0) break;
            uVar7 = uVar7 - 1;
            pcVar2 = pcVar13;
            pcVar13 = pcVar13 + 1;
          } while (*pcVar2 != '\0');
          uVar7 = ~uVar7;
          pcVar13 = pcVar13 + -uVar7;
          pcVar8 = local_6;
          for (uVar9 = uVar7 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
            pcVar4 = pcVar8;
            pcVar8 = pcVar8 + 2;
            pcVar2 = pcVar13;
            pcVar13 = pcVar13 + 2;
            *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
          }
          for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
            pcVar4 = pcVar8;
            pcVar8 = pcVar8 + 1;
            pcVar2 = pcVar13;
            pcVar13 = pcVar13 + 1;
            *pcVar4 = *pcVar2;
          }
          *local_4 = local_4[-1];
          local_4 = local_4 + -1;
          local_6 = local_6 + -10;
          local_8 = local_8 + -0x20;
          local_a = local_a + -1;
        } while (local_a != 0);
      }
      pbVar10 = (byte *)(local_e * 0x20 + 0x2278);
      uVar7 = 0xffff;
      do {
        if (uVar7 == 0) break;
        uVar7 = uVar7 - 1;
        pbVar1 = pbVar11;
        pbVar11 = pbVar11 + 1;
      } while (*pbVar1 != 0);
      uVar7 = ~uVar7;
      pbVar11 = pbVar11 + -uVar7;
      for (uVar9 = uVar7 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
        pbVar3 = pbVar10;
        pbVar10 = pbVar10 + 2;
        pbVar1 = pbVar11;
        pbVar11 = pbVar11 + 2;
        *(undefined2 *)pbVar3 = *(undefined2 *)pbVar1;
      }
      for (uVar7 = (uint)((uVar7 & 1) != 0); uVar7 != 0; uVar7 = uVar7 - 1) {
        pbVar3 = pbVar10;
        pbVar10 = pbVar10 + 1;
        pbVar1 = pbVar11;
        pbVar11 = pbVar11 + 1;
        *pbVar3 = *pbVar1;
      }
      uVar14 = 10;
      lib_crt_1000_8070();
      puVar5 = (undefined2 *)((int)(void *)this->vtable + 0xbc);
      (*(code *)*puVar5)(0x1000,this,local_e * 10 + 0x23b8,0x1030,uVar14);
    }
    *(undefined2 *)(local_e * 4 + 0x241c) = (undefined2)param_2;
    *(undefined2 *)(local_e * 4 + 0x241e) = param_2._2_2_;
  }
  return;
}



// ==== 1008:718e  FUN_1008_718e ====

void __stdcall16far FUN_1008_718e(undefined4 *param_1)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined2 *puVar5;
  char *unaff_CS;
  undefined2 unaff_SS;
  undefined1 local_90;
  undefined4 local_8f [24];
  undefined1 local_2c;
  undefined2 local_2b [17];
  undefined1 *local_8;
  int *local_4;
  
  local_90 = 0;
  puVar4 = local_8f;
  for (iVar3 = 0x18; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar2 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar2 = 0;
  }
  *(undefined2 *)puVar4 = 0;
  *(undefined1 *)(undefined2 *)((int)puVar4 + 2) = 0;
  local_2c = 0;
  puVar5 = local_2b;
  for (iVar3 = 0x11; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar1 = puVar5;
    puVar5 = puVar5 + 1;
    *puVar1 = 0;
  }
  local_8 = (undefined1 *)&DAT_1030_2016;
  local_4 = (int *)&DAT_1030_2098;
  do {
    if (*local_4 != 0) {
      puVar1 = (undefined2 *)((int)*param_1 + 0xc4);
      (*(code *)*puVar1)();
    }
    local_4 = local_4 + 1;
  } while (local_4 < (int *)0x209f);
  iVar3 = 0x23b8;
  local_4 = (int *)0x2278;
  do {
    _WSPRINTF(unaff_CS,&local_90);
    WRITEPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,local_4,0x1030
               ,&local_90,unaff_SS,0xc43c);
    _WSPRINTF((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,&local_90);
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    WRITEPRIVATEPROFILESTRING
              ((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x38e0,0x1008,iVar3,0x1030,
               &local_90,unaff_SS,0xc43c);
    iVar3 = iVar3 + 10;
    local_4 = (int *)((int)local_4 + 0x20);
  } while (local_4 < 0x23b8);
  return;
}



// ==== 1008:7290  FUN_1008_7290 ====

void __stdcall16far
FUN_1008_7290(undefined4 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 *puVar1;
  undefined4 local_6;
  
  local_6 = (undefined4 *)CONCAT22(param_2,param_1);
  ostream_write(param_3,param_4,2,param_1 + 0x61,param_2);
  ostream_write(param_3,param_4,2,(undefined4 *)CONCAT22(param_2,param_1 + 0x62));
  ostream_write(param_3,param_4,2,CONCAT22(param_2,(int)param_1 + 0x186));
  ostream_write(param_3,param_4,2,CONCAT22(param_2,(int)param_1 + 0x3d6));
  ostream_write(param_3,param_4,2,CONCAT22(param_2,(int)param_1 + 0x46a));
  ostream_write(param_3,param_4,2,CONCAT22(param_2,(int)param_1 + 0x4e));
  ostream_write(param_3,param_4,0xf,0x282,0x1030);
  puVar1 = (undefined2 *)((int)*local_6 + 200);
  (*(code *)*puVar1)(0x1000,param_1,param_2);
  return;
}



// ==== 1008:7334  FUN_1008_7334 ====

void __stdcall16far
FUN_1008_7334(undefined4 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  undefined2 unaff_SS;
  undefined4 *puVar2;
  undefined4 uVar3;
  undefined4 local_8;
  undefined1 local_4 [2];
  
  *(undefined2 *)(param_1 + 0x16) = 0;
  *(undefined2 *)((int)param_1 + 0x5a) = 0;
  *(undefined2 *)(param_1 + 0x60) = 0;
  *(undefined2 *)((int)param_1 + 0x17e) = 0;
  local_8 = CONCAT22(param_4,param_3);
  istream_read(param_3,param_4,2,local_4,unaff_SS);
  istream_read(local_8,2,local_4,unaff_SS);
  iVar1 = (int)*param_1;
  (*(code *)*(undefined2 *)(iVar1 + 0x44))();
  istream_read(local_8,2,local_4,unaff_SS);
  istream_read(local_8,2,local_4,unaff_SS);
  istream_read(local_8,2,(int)param_1 + 0x46a,param_2);
  istream_read(local_8,2,(int)param_1 + 0x4e,param_2);
  istream_read(local_8,0xf,0x282,0x1030);
  uVar3 = CONCAT22(1,param_2);
  puVar2 = param_1;
  (*(code *)*(undefined2 *)(iVar1 + 0x34))();
  (*(code *)*(undefined2 *)(iVar1 + 0x108))(0x1000,param_1,param_2,puVar2,uVar3);
  return;
}



// ==== 1008:7408  FUN_1008_7408 ====

void __stdcall16far FUN_1008_7408(undefined4 *param_1,int param_2)

{
  int iVar1;
  int iVar2;
  undefined2 *puVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  char local_3;
  
  if (*(int *)((int)(undefined4 *)param_1 + 0x18e) == 0) {
    if ((DAT_1030_058a != 0) && ((char)param_2 == ' ')) {
      uVar4 = rand();
      uVar5 = uVar4 & 0x7fff;
      uVar6 = uVar4 * 2 + uVar5;
      vepfn_NextCompetitionHelper
                (*(undefined4 *)((int)((undefined4 *)param_1)[1] + 0x20),0,
                 (CONCAT11((CARRY2(uVar5,uVar5) * '\x02' + CARRY2(uVar4 * 2,uVar5) * '\x02' +
                           CARRY2(uVar6,uVar6)) * '\x02' + CARRY2(uVar6 * 2,uVar6 * 2) +
                           CARRY2(uVar6 * 4,uVar5),(char)(uVar6 * 4 + uVar5 >> 8)) >> 7) + 2,
                 DAT_1030_058a);
      DAT_1030_045e = 0x1e;
    }
  }
  else {
    iVar1 = *(int *)((int)(undefined4 *)param_1 + 0x18e);
    iVar2 = ((undefined2 *)&DAT_1030_2096)[*(int *)((int)(undefined4 *)param_1 + 0x18e)];
    iVar8 = iVar2;
    if (param_2 == 8) {
      if (0 < iVar2) {
        iVar8 = iVar2 + -1;
        ((undefined2 *)&DAT_1030_2096)[iVar1] = iVar8;
      }
    }
    else if ((param_2 == 9) || (param_2 == 0xd)) {
      puVar3 = (undefined2 *)((int)*param_1 + 0x40);
      (*(code *)*puVar3)();
    }
    else if (((('\x1f' < (char)param_2) && ((char)param_2 < '\x7f')) && (iVar2 < 0x1f)) &&
            ((0 < iVar2 || (' ' < (char)param_2)))) {
      if ((iVar2 < 1) || (local_3 = (char)param_2, *(char *)(iVar1 * 0x20 + iVar2 + 0x1ff5) == ' '))
      {
        local_3 = FUN_1000_0766((int)(char)param_2);
      }
      iVar7 = iVar1 * 0x20;
      ((undefined1 *)&DAT_1030_1ff6)[iVar7 + iVar2] = local_3;
      iVar8 = iVar2 + 1;
      ((undefined2 *)&DAT_1030_2096)[iVar1] = iVar8;
      ((undefined1 *)&DAT_1030_1ff6)[iVar7 + iVar8] = 0;
      iVar7 = FUN_1018_e554(*(undefined4 *)((int)((undefined4 *)param_1)[1] + 4),1,
                            (undefined1 *)&DAT_1030_1ff6 + iVar7,0x1030);
      if (0x8c < iVar7) {
        ((undefined2 *)&DAT_1030_2096)[iVar1] = iVar2;
        iVar8 = iVar2;
      }
    }
    if (iVar8 < 0x1f) {
      iVar8 = iVar1 * 0x20 + iVar8;
      ((undefined1 *)&DAT_1030_1ff6)[iVar8] = 0x5f;
      *(undefined1 *)(iVar8 + 0x1ff7) = 0;
      DAT_1030_20b4 = 1;
      DAT_1030_20b6 = 6;
      return;
    }
  }
  return;
}



// ==== 1008:75a2  FUN_1008_75a2 ====

void __stdcall16far FUN_1008_75a2(undefined4 *param_1)

{
  undefined4 *puVar1;
  undefined2 *puVar2;
  undefined4 uVar3;
  int iVar4;
  undefined4 *puVar5;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined4 local_65 [24];
  
  puVar5 = local_65;
  for (iVar4 = 0x18; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar1 = puVar5;
    puVar5 = puVar5 + 1;
    *puVar1 = 0;
  }
  *(undefined2 *)puVar5 = 0;
  *(undefined1 *)(undefined2 *)((int)puVar5 + 2) = 0;
  if (*(int *)0x58c != 0) {
    return;
  }
  if ((*(int *)((int)(undefined4 *)param_1 + 0x26) != 0) &&
     (*(int *)((undefined4 *)param_1 + 3) != 0)) {
    return;
  }
  *(undefined2 *)0x58c = 1;
  *(undefined2 *)((int)(undefined4 *)param_1 + 0x5a) = 0;
  puVar2 = (undefined2 *)((int)*param_1 + 0xe0);
  (*(code *)*puVar2)();
  if (*(int *)((undefined4 *)param_1 + 0xd) == 0) {
    if (*(int *)((undefined4 *)param_1 + 0x15) == 0) {
      if (*(int *)((int)(undefined4 *)param_1 + 0x52) == 0) {
        uVar3 = *param_1;
        puVar2 = (undefined2 *)((int)uVar3 + 0x3c);
        (*(code *)*puVar2)();
        puVar2 = (undefined2 *)((int)uVar3 + 0x14);
        (*(code *)*puVar2)();
      }
      else {
        POSTMESSAGE(unaff_CS,0,0,0,0x401);
      }
      goto LAB_1008_7692;
    }
    *(undefined2 *)((undefined4 *)param_1 + 0x15) = 0;
    puVar2 = (undefined2 *)((int)*param_1 + 0x10c);
    (*(code *)*puVar2)();
  }
  else {
    *(undefined2 *)((undefined4 *)param_1 + 0xd) = 0;
    puVar2 = (undefined2 *)((int)*param_1 + 0x104);
    (*(code *)*puVar2)();
  }
  timer_Resume((int)((undefined4 *)param_1)[1],(int)((ulong)((undefined4 *)param_1)[1] >> 0x10));
LAB_1008_7692:
  *(undefined2 *)0x58c = 0;
  return;
}



// ==== 1008:769e  game_ResetCursorFlag ====

/* [game]  */

void __stdcall16far game_ResetCursorFlag(TakePlayer *this)

{
  undefined2 uVar1;
  
  uVar1 = (undefined2)((ulong)this >> 0x10);
  if (((TakePlayer *)this)->f_0058 == 0) {
    ((TakePlayer *)this)->f_0450 = 0;
  }
  return;
}



// ==== 1008:76b6  game_TryIdle ====

/* [game] calls virtual +0xb0 when idle (inferred) */

undefined2 __stdcall16far game_TryIdle(TakePlayer *this)

{
  undefined2 *puVar1;
  TakePlayer *pTVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)this >> 0x10);
  pTVar2 = (TakePlayer *)this;
  if (((pTVar2->f_0026 == 0) || (pTVar2->f_0058 != 0)) || (pTVar2->f_000c != 0)) {
    return 0;
  }
  puVar1 = (undefined2 *)((int)(void *)this->vtable + 0xb0);
  (*(code *)*puVar1)();
  return 1;
}



// ==== 1008:76f0  FUN_1008_76f0 ====

void __stdcall16far FUN_1008_76f0(undefined4 *param_1)

{
  char *pcVar1;
  undefined2 *puVar2;
  undefined4 uVar3;
  uint uVar4;
  uint uVar5;
  undefined2 uVar6;
  undefined4 *puVar7;
  char *pcVar8;
  undefined2 unaff_SI;
  char *pcVar9;
  undefined2 uVar10;
  char *pcVar11;
  undefined4 *puVar12;
  undefined2 uVar13;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  puVar7 = (undefined4 *)param_1;
  if (*(int *)(puVar7 + 0xd) != 0) {
    *(undefined2 *)(puVar7 + 0xd) = 0;
    uVar3 = *param_1;
    puVar2 = (undefined2 *)((int)uVar3 + 0x104);
    (*(code *)*puVar2)();
    puVar2 = (undefined2 *)((int)uVar3 + 0x10);
    (*(code *)*puVar2)();
  }
  if (*(int *)(puVar7 + 0x15) != 0) {
    *(undefined2 *)(puVar7 + 0x15) = 0;
    uVar3 = *param_1;
    puVar2 = (undefined2 *)((int)uVar3 + 0x104);
    (*(code *)*puVar2)();
    puVar2 = (undefined2 *)((int)uVar3 + 0x10);
    (*(code *)*puVar2)();
  }
  game_Pause((Game *)puVar7[1],unaff_SI);
  puVar2 = (undefined2 *)((int)*param_1 + 0x24);
  puVar12 = puVar7;
  uVar13 = uVar10;
  (*(code *)*puVar2)(0x1008,puVar7,uVar10,3);
  pcVar11 = (char *)vetnode_GetName((VetNode *)*(undefined4 *)((int)puVar7[1] + 0x20));
  uVar6 = (undefined2)((ulong)pcVar11 >> 0x10);
  pcVar9 = (char *)pcVar11;
  pcVar8 = (char *)((int)puVar7 + 0x496);
  uVar4 = 0xffff;
  do {
    if (uVar4 == 0) break;
    uVar4 = uVar4 - 1;
    pcVar11 = pcVar9;
    pcVar9 = pcVar9 + 1;
  } while (*pcVar11 != '\0');
  uVar4 = ~uVar4;
  pcVar9 = pcVar9 + -uVar4;
  for (uVar5 = uVar4 >> 1; uVar5 != 0; uVar5 = uVar5 - 1) {
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 2;
    pcVar11 = pcVar9;
    pcVar9 = pcVar9 + 2;
    *(undefined2 *)pcVar1 = *(undefined2 *)pcVar11;
  }
  for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 1;
    pcVar11 = pcVar9;
    pcVar9 = pcVar9 + 1;
    *pcVar1 = *pcVar11;
  }
  vetnode_AppendName((VetNode *)*(undefined4 *)((int)puVar7[1] + 0x20),0xc55a,
                     (undefined4 *)CONCAT22(uVar13,puVar12));
  vet_JumpToNode((VetVM *)*(undefined4 *)((int)puVar7[1] + 0x20));
  *(undefined2 *)(puVar7 + 0x14) = 1;
  timer_Resume((int)puVar7[1],(int)((ulong)puVar7[1] >> 0x10));
  return;
}



// ==== 1008:77e4  FUN_1008_77e4 ====

undefined2 __stdcall16far FUN_1008_77e4(int param_1,undefined2 param_2)

{
  undefined2 uVar1;
  
  uVar1 = *(undefined2 *)(param_1 + 0x3fc);
  REALIZEPALETTE();
  REALIZEPALETTE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                 *(undefined2 *)(param_1 + 0x3fe),uVar1);
  return 1;
}



// ==== 1008:7814  ?EXITDLG@@ZCHIIGJ@Z ====

undefined2 __stdcall16far
_EXITDLG__ZCHIIGJ_Z(undefined2 param_1,undefined2 param_2,int param_3,int param_4,undefined2 param_5
                   )

{
  undefined2 uVar1;
  
  if (param_4 == 0x110) {
    uVar1 = GETDLGITEM();
    SETWINDOWTEXT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,DAT_1030_20aa,uVar1,
                  param_5);
    return 1;
  }
  if (param_4 == 0x111) {
    if (param_3 == 2) {
      ENDDIALOG();
      return 2;
    }
    if (param_3 == 3) {
      ENDDIALOG();
      return 3;
    }
    if (param_3 == 4) {
      ENDDIALOG();
      return 4;
    }
  }
  return 0;
}



// ==== 1008:788e  game_FatalMessage ====

/* [game] MessageBeep + MessageBox then PostMessage 0x401 (quit) */

undefined2 __stdcall16far game_FatalMessage(TakePlayer *this,undefined2 param_2,undefined4 param_3)

{
  undefined2 unaff_SI;
  undefined2 in_stack_0000000a;
  
  game_Pause(((TakePlayer *)this)->owner,unaff_SI);
  MESSAGEBEEP(0x1008,0x10);
  MESSAGEBOX((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x30,0xc562,0x1008,param_2,
             in_stack_0000000a);
  POSTMESSAGE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0,0x401);
  return 3;
}



// ==== 1008:78dc  game_AskExit ====

/* [game] DialogBox(EXITDLG); 4 -> resume */

int __stdcall16far game_AskExit(TakePlayer *this,undefined4 param_2)

{
  int iVar1;
  TakePlayer *pTVar2;
  undefined2 unaff_SI;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)this >> 0x10);
  pTVar2 = (TakePlayer *)this;
  game_Pause(pTVar2->owner,unaff_SI);
  DAT_1030_20aa = param_2;
  MESSAGEBEEP(0x1008,0x10);
  iVar1 = DIALOGBOX((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0x7814,0x1008,
                    pTVar2->f_0014,0x147,0);
  if (iVar1 == 4) {
    timer_Resume((Game *)pTVar2->owner,(int)((ulong)pTVar2->owner >> 0x10));
  }
  else {
    if ((iVar1 != 3) && (iVar1 != 2)) {
      return 0;
    }
    POSTMESSAGE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0,0x403);
  }
  return iVar1;
}



// ==== 1008:7964  game_Nop ====

/* [game] empty virtual */

void __stdcall16far game_Nop(void)

{
  return;
}



// ==== 1008:7978  FUN_1008_7978 ====

void __stdcall16far FUN_1008_7978(undefined4 *param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_CS;
  char *pcVar4;
  undefined2 unaff_SS;
  undefined2 uVar5;
  undefined1 *puVar6;
  undefined1 local_2a [32];
  undefined1 local_a [8];
  
  BEGINPAINT(unaff_CS,local_2a,unaff_SS,*(undefined2 *)(param_1 + 5));
  uVar3 = *(undefined2 *)(param_1 + 5);
  ENDPAINT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_2a,unaff_SS);
  if (*(int *)(param_1 + 0xd) == 0) {
    if (*(int *)(param_1 + 0x15) != 0) {
      puVar1 = (undefined2 *)((int)*param_1 + 0x10c);
      (*(code *)*puVar1)((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,param_1,param_2,0,
                         uVar3);
    }
    uVar3 = *(undefined2 *)(param_1 + 5);
    pcVar4 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    uVar2 = GETDC((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8);
    if (*(int *)(param_1 + 0x15) == 0) {
      if (param_1[1] == 0) {
        SETRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                *(undefined2 *)((int)param_1 + 0x12),*(undefined2 *)(param_1 + 4),0,0,local_a);
        puVar6 = local_a;
        uVar5 = 4;
        uVar3 = GETSTOCKOBJECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,4,puVar6);
        pcVar4 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        FILLRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,uVar3,uVar5,puVar6);
      }
      else {
        pcVar4 = (char *)0x1008;
        stage_PaintBlank((Stage *)*(undefined4 *)((int)param_1[1] + 4),uVar2,uVar3);
      }
    }
    RELEASEDC(pcVar4,uVar2);
  }
  else {
    puVar1 = (undefined2 *)((int)*param_1 + 0x104);
    (*(code *)*puVar1)((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,param_1,param_2);
    if (*(int *)((int)param_1 + 0xe) != 0) {
      puVar1 = (undefined2 *)((int)*param_1 + 0xdc);
      (*(code *)*puVar1)((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,param_1,param_2,0)
      ;
      return;
    }
  }
  return;
}



// ==== 1008:7a60  ui_SetCursor ====

/* [ui]  */

void __stdcall16far ui_SetCursor(undefined4 *param_1,int param_2,undefined2 param_3)

{
  undefined2 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  
  if (DAT_1030_058e != 0) {
    return;
  }
  DAT_1030_058e = 1;
  puVar3 = (undefined4 *)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 < 0x14) {
    if (*(int *)((int)puVar3 + 0x1e) == 0) {
      *(undefined2 *)((int)puVar3 + 0x1e) = 1;
      puVar1 = (undefined2 *)((int)*param_1 + 0xe0);
      (*(code *)*puVar1)();
    }
  }
  else {
    *(undefined2 *)((int)puVar3 + 0x1e) = 0;
  }
  if (*(int *)((int)puVar3 + 0x1a) == 0) goto LAB_1008_7b24;
  *(undefined2 *)((int)puVar3 + 0x47a) = 0;
  puVar1 = (undefined2 *)((int)*param_1 + 0x114);
  iVar2 = (*(code *)*puVar1)();
  if (iVar2 < 1) {
    if (iVar2 < 0) {
      iVar2 = *(int *)((int)puVar3 + (-1 - iVar2) * 0x16 + 0x327a);
      *(int *)((int)puVar3 + 0x47a) = iVar2;
      if ((iVar2 < 1) || (2 < iVar2)) goto LAB_1008_7b07;
    }
  }
  else {
LAB_1008_7b07:
    *(undefined2 *)((int)puVar3 + 0x47a) = 1;
  }
  SETCURSOR();
LAB_1008_7b24:
  *(undefined2 *)(puVar3 + 0xc) = param_3;
  *(int *)((int)puVar3 + 0x32) = param_2;
  *(undefined2 *)(puVar3 + 9) = 0;
  DAT_1030_058e = 0;
  return;
}



// ==== 1008:7b42  FUN_1008_7b42 ====

undefined2 __stdcall16far
FUN_1008_7b42(int param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,int param_5)

{
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined1 local_102 [256];
  
  if ((param_5 == 1) || (param_5 == 8)) {
    local_102[0] = 0;
    MCISENDSTRING(unaff_CS,0,0xff,local_102,unaff_SS,0xc576);
    wave_PlayBuffer((WavePlayer *)*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x1c));
    vet_SetBusyFlags((VetVM *)*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x20),0,2);
    *(undefined2 *)(param_1 + 0x26) = 0;
  }
  return 1;
}



// ==== 1008:7bae  FUN_1008_7bae ====

undefined2 __stdcall16far
FUN_1008_7bae(undefined4 *param_1,int param_2,int param_3,int param_4,int param_5,char *param_6)

{
  char *pcVar1;
  char *pcVar2;
  undefined2 *puVar3;
  undefined4 uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  undefined2 unaff_SI;
  undefined4 *puVar8;
  char *pcVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  char *pcVar12;
  char *pcVar13;
  undefined2 unaff_SS;
  long lVar14;
  undefined2 uVar15;
  undefined1 *puVar16;
  undefined1 local_28a [256];
  undefined1 local_18a [256];
  char local_8a [132];
  undefined4 local_6;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  puVar8 = (undefined4 *)param_1;
  local_6 = CONCAT22(0xff,(undefined2)local_6);
  if (*(int *)((int)puVar8 + 0x26) != 0) {
    return 0;
  }
  if (*(int *)(puVar8 + 0x16) != 0) {
    *(undefined2 *)(puVar8 + 0x16) = 0;
    uVar4 = *param_1;
    puVar3 = (undefined2 *)((int)uVar4 + 0x28);
    (*(code *)*puVar3)();
    puVar3 = (undefined2 *)((int)uVar4 + 0x10);
    (*(code *)*puVar3)();
  }
  do {
    uVar11 = (undefined2)((ulong)puVar8[1] >> 0x10);
    iVar7 = (int)puVar8[1];
    iVar7 = engine_FrameUpdate((Stage *)*(undefined4 *)(iVar7 + 4),*(long *)(iVar7 + 0x24));
  } while (iVar7 != 0);
  wave_Pause((WavePlayer *)*(undefined4 *)((int)puVar8[1] + 0x1c));
  pcVar12 = (char *)0x1008;
  game_Pause((Game *)puVar8[1],unaff_SI);
  if (DAT_1030_0590 != 0) {
    local_18a[0] = 0;
    pcVar12 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    MCISENDSTRING(0x1008,0,0xff,local_18a,unaff_SS,0xc576);
    DAT_1030_0590 = 0;
  }
  pcVar13 = local_8a;
  uVar11 = (undefined2)((ulong)param_6 >> 0x10);
  pcVar9 = (char *)param_6;
  uVar5 = 0xffff;
  do {
    if (uVar5 == 0) break;
    uVar5 = uVar5 - 1;
    pcVar1 = pcVar9;
    pcVar9 = pcVar9 + 1;
  } while (*pcVar1 != '\0');
  uVar5 = ~uVar5;
  pcVar9 = pcVar9 + -uVar5;
  for (uVar6 = uVar5 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
    pcVar2 = pcVar13;
    pcVar13 = pcVar13 + 2;
    pcVar1 = pcVar9;
    pcVar9 = pcVar9 + 2;
    *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
  }
  for (uVar5 = (uint)((uVar5 & 1) != 0); uVar5 != 0; uVar5 = uVar5 - 1) {
    pcVar2 = pcVar13;
    pcVar13 = pcVar13 + 1;
    pcVar1 = pcVar9;
    pcVar9 = pcVar9 + 1;
    *pcVar2 = *pcVar1;
  }
  _WSPRINTF(pcVar12,local_28a);
  local_18a[0] = 0;
  local_6 = MCISENDSTRING((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0xff,local_18a,
                          unaff_SS,local_28a);
  DAT_1030_0590 = (uint)(local_6 == 0);
  if (local_6 == 0) {
    vet_SetBusyFlags((VetVM *)*(undefined4 *)((int)puVar8[1] + 0x20),1,2);
    *(undefined2 *)((int)puVar8 + 0x26) = 1;
    _WSPRINTF(0x1018,local_28a);
    local_18a[0] = 0;
    MCISENDSTRING((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0xff,local_18a,unaff_SS
                  ,local_28a);
    _WSPRINTF((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,local_28a);
    SETRECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,param_4 + param_2,
            param_5 + param_3,param_4,param_5,puVar8 + 10);
    local_18a[0] = 0;
    lVar14 = MCISENDSTRING((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0xff,local_18a
                           ,unaff_SS,local_28a);
    if (lVar14 == 0) {
      local_18a[0] = 0;
      MCISENDSTRING((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0xff,local_18a,
                    unaff_SS,0xc652);
      local_18a[0] = 0;
      MCISENDSTRING((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                    *(undefined2 *)(puVar8 + 5),0xff,local_18a,unaff_SS,0xc670);
      timer_Resume((int)puVar8[1],(int)((ulong)puVar8[1] >> 0x10));
      return 1;
    }
    pcVar12 = (char *)0x1010;
    wave_PlayBuffer((WavePlayer *)*(undefined4 *)((int)puVar8[1] + 0x1c));
    if (DAT_1030_0274 == 0) goto LAB_1008_7d52;
    uVar11 = 0x1008;
    unaff_SS = 0xc636;
    puVar16 = (undefined1 *)0x1008;
    uVar15 = 0xc5e0;
  }
  else {
    pcVar13 = (char *)0x1010;
    wave_PlayBuffer((WavePlayer *)*(undefined4 *)((int)puVar8[1] + 0x1c));
    if (DAT_1030_0274 != 0) {
      _WSPRINTF(0x1010,local_28a);
      pcVar13 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      MESSAGEBOX((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0xc5e0,0x1008,local_28a,
                 unaff_SS);
    }
    pcVar12 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    iVar7 = MCIGETERRORSTRING(pcVar13,0xff,local_18a,unaff_SS,(int)local_6);
    if (iVar7 == 0) goto LAB_1008_7d52;
    uVar11 = *(undefined2 *)(puVar8 + 5);
    puVar16 = local_18a;
    uVar15 = 0xc5e6;
  }
  MESSAGEBOX(pcVar12,0,uVar15,puVar16,unaff_SS,uVar11);
LAB_1008_7d52:
  timer_Resume((int)puVar8[1],(int)((ulong)puVar8[1] >> 0x10));
  return 0;
}



// ==== 1008:7ea6  FUN_1008_7ea6 ====

undefined2 __stdcall16far FUN_1008_7ea6(int param_1,undefined2 param_2)

{
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined1 local_104 [256];
  undefined2 local_4;
  
  local_4 = 0xff;
  if (*(int *)(param_1 + 0x26) != 0) {
    local_104[0] = 0;
    MCISENDSTRING(unaff_CS,*(undefined2 *)(param_1 + 0x14),0xff,local_104,unaff_SS,0xc688);
    local_104[0] = 0;
    MCISENDSTRING((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0xff,local_104,unaff_SS
                  ,0xc576);
    vet_SetBusyFlags((VetVM *)*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x20),0,2);
    *(undefined2 *)(param_1 + 0x26) = 0;
    if (*(long *)(param_1 + 4) != 0) {
      stage_ClearFlag506(*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 4));
      wave_PlayBuffer((WavePlayer *)*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x1c));
    }
  }
  return 1;
}



// ==== 1008:7f4a  FUN_1008_7f4a ====

undefined2 __stdcall16far FUN_1008_7f4a(int param_1,undefined2 param_2)

{
  undefined2 unaff_SS;
  undefined1 local_104 [256];
  undefined2 local_4;
  
  local_4 = 0xff;
  if (*(int *)(param_1 + 0x26) == 0) {
    return 0;
  }
  wave_Pause((WavePlayer *)*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x1c));
  local_104[0] = 0;
  MCISENDSTRING(0x1010,*(undefined2 *)(param_1 + 0x14),0xff,local_104,unaff_SS,0xc698);
  return 1;
}



// ==== 1008:7f9e  FUN_1008_7f9e ====

undefined2 __stdcall16far FUN_1008_7f9e(int param_1,undefined2 param_2)

{
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined1 local_104 [256];
  undefined2 local_4;
  
  local_4 = 0xff;
  if (*(int *)(param_1 + 0x26) == 0) {
    return 0;
  }
  local_104[0] = 0;
  MCISENDSTRING(unaff_CS,*(undefined2 *)(param_1 + 0x14),0xff,local_104,unaff_SS,0xc6a4);
  return 1;
}



// ==== 1008:7fe2  FUN_1008_7fe2 ====

void __stdcall16far FUN_1008_7fe2(undefined4 *param_1,int param_2)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined4 uVar5;
  undefined2 *puVar6;
  int *piVar7;
  undefined2 uVar8;
  int iVar9;
  uint uVar10;
  uint uVar11;
  char *pcVar12;
  char *pcVar13;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined4 *puVar14;
  
  puVar6 = (undefined2 *)((int)(undefined4 *)param_1 + 0x34a);
  iVar9 = 0x46;
  do {
    *puVar6 = puVar6[-0x8c];
    puVar6 = puVar6 + 1;
    iVar9 = iVar9 + -1;
  } while (iVar9 != 0);
  puVar4 = (undefined2 *)((int)*param_1 + 0x38);
  puVar14 = (undefined4 *)param_1;
  uVar8 = param_1._2_2_;
  (*(code *)*puVar4)();
  if (param_2 == 0) {
    *(undefined2 *)((int)(undefined4 *)param_1 + 0x3d6) = 0;
  }
  else if (param_2 == 1) {
    *(undefined2 *)((int)(undefined4 *)param_1 + 0x3d6) = *(undefined2 *)0x592;
  }
  else if (param_2 != 5) {
    if (param_2 == 6) {
      piVar7 = (int *)((undefined4 *)param_1 + 0xd3);
      iVar9 = 0x43;
      do {
        if (*piVar7 == 4) {
          *piVar7 = 2;
        }
        piVar7 = piVar7 + 1;
        iVar9 = iVar9 + -1;
      } while (iVar9 != 0);
      *(undefined2 *)((undefined4 *)param_1 + 0x115) = 0;
    }
    else {
      *(int *)0x592 = param_2;
      *(int *)((int)(undefined4 *)param_1 + 0x3d6) = param_2;
    }
  }
  *(undefined2 *)((undefined4 *)param_1 + 99) = 0;
  if (*(int *)((undefined4 *)param_1 + 100) == 0) goto LAB_1008_83e4;
  unaff_CS = 0x1008;
  switch(*(undefined2 *)((int)(undefined4 *)param_1 + 0x3d6)) {
  case 2:
    puVar4 = (undefined2 *)((int)*param_1 + 0x2c);
    (*(code *)*puVar4)(0x1008,(undefined4 *)param_1,param_1._2_2_);
    goto LAB_1008_83bd;
  default:
    unaff_CS = 0x1008;
    puVar4 = (undefined2 *)((int)*param_1 + 0x30);
    (*(code *)*puVar4)(0x1008,(undefined4 *)param_1,param_1._2_2_);
    break;
  case 4:
    puVar4 = (undefined2 *)((int)*param_1 + 0x2c);
    (*(code *)*puVar4)(0x1008,(undefined4 *)param_1,param_1._2_2_);
    uVar8 = 1;
    goto LAB_1008_839e;
  case 7:
    puVar4 = (undefined2 *)((int)*param_1 + 0x30);
    (*(code *)*puVar4)(0x1008,(undefined4 *)param_1,param_1._2_2_);
    iVar9 = 0xc;
    piVar7 = (int *)((int)(undefined4 *)param_1 + 0x362);
    do {
      if (piVar7[-300] == 0) {
        *piVar7 = 3 - (uint)(((undefined2 *)&DAT_1030_2096)[iVar9 + -0xb] == 0);
      }
      else {
        *piVar7 = 4;
        *(int *)((undefined4 *)param_1 + 99) = iVar9 + -0xb;
      }
      piVar7 = piVar7 + 1;
      iVar9 = iVar9 + 1;
    } while (iVar9 < 0x10);
    break;
  case 8:
    puVar4 = (undefined2 *)((int)*param_1 + 0x30);
    (*(code *)*puVar4)(0x1008,(undefined4 *)param_1,param_1._2_2_);
    iVar9 = 0x10;
    do {
      if ((*(uint *)((undefined4 *)param_1 + 0x61) & 1 << ((char)iVar9 - 0x10U & 0x1f)) == 0) {
        *(undefined2 *)((int)(undefined4 *)param_1 + iVar9 * 2 + 0x34a) = 1;
      }
      else {
        *(undefined2 *)((int)(undefined4 *)param_1 + iVar9 * 2 + 0x34a) = 3;
      }
      iVar9 = iVar9 + 1;
    } while (iVar9 < 0x14);
    goto LAB_1008_83aa;
  case 9:
    puVar4 = (undefined2 *)((int)*param_1 + 0x2c);
    (*(code *)*puVar4)(0x1008,(undefined4 *)param_1,param_1._2_2_);
    *(undefined2 *)((int)(undefined4 *)param_1 + 0x372) = 3;
    *(undefined2 *)((undefined4 *)param_1 + 0xdd) = 3;
    iVar9 = vet_RandomPickB((VetVM *)*(undefined4 *)((int)((undefined4 *)param_1)[1] + 0x20),
                            *(int *)&DAT_1030_0586);
    *(int *)0x40e = iVar9;
    if ((iVar9 < 1) || (4 < iVar9)) {
      if (iVar9 == 5) {
        pcVar12 = (char *)0xc6b4;
        uVar8 = 0x1008;
        goto LAB_1008_81f2;
      }
      *(undefined1 *)0x412 = 0;
    }
    else {
      pcVar12 = (undefined1 *)&DAT_1030_1ff6 + iVar9 * 0x20;
      uVar8 = unaff_SS;
LAB_1008_81f2:
      uVar10 = 0xffff;
      do {
        if (uVar10 == 0) break;
        uVar10 = uVar10 - 1;
        pcVar1 = pcVar12;
        pcVar12 = pcVar12 + 1;
      } while (*pcVar1 != '\0');
      uVar10 = ~uVar10;
      pcVar12 = pcVar12 + -uVar10;
      pcVar13 = (char *)0x412;
      for (uVar11 = uVar10 >> 1; uVar11 != 0; uVar11 = uVar11 - 1) {
        pcVar2 = pcVar13;
        pcVar13 = pcVar13 + 2;
        pcVar1 = pcVar12;
        pcVar12 = pcVar12 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar10 = (uint)((uVar10 & 1) != 0); uVar10 != 0; uVar10 = uVar10 - 1) {
        pcVar2 = pcVar13;
        pcVar13 = pcVar13 + 1;
        pcVar1 = pcVar12;
        pcVar12 = pcVar12 + 1;
        *pcVar2 = *pcVar1;
      }
    }
    unaff_CS = 0x1018;
    iVar9 = vet_RandomPickB((VetVM *)*(undefined4 *)((int)((undefined4 *)param_1)[1] + 0x20),
                            *(int *)&DAT_1030_0588);
    *(int *)0x410 = iVar9;
    if ((iVar9 < 1) || (4 < iVar9)) {
      if (iVar9 == 5) {
        pcVar12 = (char *)0xc6b4;
        uVar8 = 0x1008;
        goto LAB_1008_8256;
      }
      *(undefined1 *)0x432 = 0;
    }
    else {
      pcVar12 = (undefined1 *)&DAT_1030_1ff6 + iVar9 * 0x20;
      uVar8 = unaff_SS;
LAB_1008_8256:
      uVar10 = 0xffff;
      do {
        if (uVar10 == 0) break;
        uVar10 = uVar10 - 1;
        pcVar1 = pcVar12;
        pcVar12 = pcVar12 + 1;
      } while (*pcVar1 != '\0');
      uVar10 = ~uVar10;
      pcVar12 = pcVar12 + -uVar10;
      pcVar13 = (char *)0x432;
      for (uVar11 = uVar10 >> 1; uVar11 != 0; uVar11 = uVar11 - 1) {
        pcVar2 = pcVar13;
        pcVar13 = pcVar13 + 2;
        pcVar1 = pcVar12;
        pcVar12 = pcVar12 + 2;
        *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
      }
      for (uVar10 = (uint)((uVar10 & 1) != 0); uVar10 != 0; uVar10 = uVar10 - 1) {
        pcVar2 = pcVar13;
        pcVar13 = pcVar13 + 1;
        pcVar1 = pcVar12;
        pcVar12 = pcVar12 + 1;
        *pcVar2 = *pcVar1;
      }
    }
    if (*(int *)&DAT_1030_0454 == 1) {
      *(undefined2 *)((int)(undefined4 *)param_1 + 0x3a6) = 1;
      *(undefined2 *)((undefined4 *)param_1 + 0xea) = 1;
    }
    break;
  case 10:
    iVar9 = 0;
    piVar7 = (int *)((int)(undefined4 *)param_1 + 0x34a);
    do {
      if (*piVar7 < 4) {
        *piVar7 = 0;
        if (iVar9 == 0x2a) {
          iVar3 = *(int *)((int)(undefined4 *)param_1 + 0xf6);
        }
        else {
          if (iVar9 != 0x2b) goto LAB_1008_82e1;
          iVar3 = *(int *)((undefined4 *)param_1 + 0x42);
        }
        if (iVar3 != 0) {
          *piVar7 = 2;
        }
      }
LAB_1008_82e1:
      piVar7 = piVar7 + 1;
      iVar9 = iVar9 + 1;
    } while (iVar9 < 0x44);
    iVar9 = 0x34;
    do {
      if ((*(int *)&DAT_1030_036a == 0) ||
         ((*(uint *)((undefined4 *)param_1 + 0x61) & 1 << ((char)iVar9 - 0x34U & 0x1f)) == 0)) {
        *(undefined2 *)((int)(undefined4 *)param_1 + iVar9 * 2 + 0x34a) = 0;
      }
      else {
        *(undefined2 *)((int)(undefined4 *)param_1 + iVar9 * 2 + 0x34a) = 2;
      }
      iVar9 = iVar9 + 1;
    } while (iVar9 < 0x44);
    *(undefined2 *)((undefined4 *)param_1 + 0xd5) = 1;
    break;
  case 0xb:
    iVar9 = 0;
    piVar7 = (int *)((int)(undefined4 *)param_1 + 0x34a);
    do {
      if (*piVar7 < 4) {
        *piVar7 = 0;
        if (iVar9 == 0x2c) {
          iVar3 = *(int *)((int)(undefined4 *)param_1 + 0xf6);
        }
        else {
          if (iVar9 != 0x2d) goto LAB_1008_8373;
          iVar3 = *(int *)((undefined4 *)param_1 + 0x42);
        }
        if (iVar3 != 0) {
          *piVar7 = 2;
        }
      }
LAB_1008_8373:
      piVar7 = piVar7 + 1;
      iVar9 = iVar9 + 1;
    } while (iVar9 < 0x44);
    break;
  case 0xc:
    uVar5 = *param_1;
    puVar4 = (undefined2 *)((int)uVar5 + 200);
    (*(code *)*puVar4)(0x1008,(undefined4 *)param_1,param_1._2_2_);
    puVar4 = (undefined2 *)((int)uVar5 + 0x2c);
    (*(code *)*puVar4)(0x1008,(undefined4 *)param_1,param_1._2_2_);
    uVar8 = 2;
LAB_1008_839e:
    puVar6 = (undefined2 *)((int)(undefined4 *)param_1 + 0x376);
    for (iVar9 = 0x14; iVar9 != 0; iVar9 = iVar9 + -1) {
      puVar4 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar4 = uVar8;
    }
LAB_1008_83aa:
    if (*(int *)&DAT_1030_0454 != 1) break;
    goto LAB_1008_83c7;
  case 0xd:
    puVar4 = (undefined2 *)((int)*param_1 + 0x30);
    (*(code *)*puVar4)(0x1008,(undefined4 *)param_1,param_1._2_2_,puVar14,uVar8);
LAB_1008_83bd:
    if (*(int *)&DAT_1030_0454 == 1) {
LAB_1008_83c7:
      *(undefined2 *)((int)(undefined4 *)param_1 + 0x3a6) = 1;
      *(undefined2 *)((undefined4 *)param_1 + 0xea) = 1;
    }
  }
  puVar4 = (undefined2 *)((int)*param_1 + 0x34);
  (*(code *)*puVar4)(unaff_CS,(undefined4 *)param_1,param_1._2_2_,0);
LAB_1008_83e4:
  *(undefined2 *)((int)(undefined4 *)param_1 + 0x3d2) = 2;
  *(undefined2 *)((undefined4 *)param_1 + 0xf5) = 2;
  if ((*(int *)&DAT_1030_0270 == 0) || (*(char *)&DAT_1030_03be == '\0')) {
    *(undefined2 *)((int)(undefined4 *)param_1 + 0x3aa) = 0;
  }
  else {
    *(undefined2 *)((int)(undefined4 *)param_1 + 0x3aa) = 1;
  }
  iVar9 = 0;
  piVar7 = (int *)((int)(undefined4 *)param_1 + 0x34a);
  do {
    if (piVar7[-0x8c] != *piVar7) {
      puVar4 = (undefined2 *)((int)*param_1 + 0x58);
      (*(code *)*puVar4)(unaff_CS,(undefined4 *)param_1,param_1._2_2_,*piVar7,iVar9);
    }
    piVar7 = piVar7 + 1;
    iVar9 = iVar9 + 1;
  } while (iVar9 < 0x46);
  return;
}



// ==== 1008:8448  game_RefreshHud ====

/* [game] reads VM variable (inferred) */

void __stdcall16far game_RefreshHud(TakePlayer *this)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  int iVar3;
  int *piVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined2 *puVar7;
  undefined2 unaff_SS;
  
  vet_RandomPickB(((Game *)((TakePlayer *)this)->owner)->vm,DAT_1030_0574);
  ((TakePlayer *)this)->f_034a = 2;
  piVar4 = (int *)&((TakePlayer *)this)->field_0x34c;
  iVar5 = 1;
  do {
    if (*piVar4 < 4) {
      if (iVar5 == 3) {
        iVar3 = vet_RandomPickA(((Game *)((TakePlayer *)this)->owner)->vm,DAT_1030_0580);
joined_r0x100884df:
        if (iVar3 < 1) {
          iVar3 = 0;
        }
        else {
          iVar3 = 2;
        }
      }
      else {
        if (iVar5 == 6) {
          iVar3 = DAT_1030_0582;
LAB_1008_84c9:
          iVar3 = vet_RandomPickA(((Game *)((TakePlayer *)this)->owner)->vm,iVar3);
          goto joined_r0x100884df;
        }
        if (iVar5 == 9) {
          iVar3 = DAT_1030_0584;
          goto LAB_1008_84c9;
        }
        iVar3 = 2 - (uint)(piVar4[-300] == 0);
      }
      *piVar4 = iVar3;
    }
    piVar4 = piVar4 + 1;
    iVar5 = iVar5 + 1;
    if (0xb < iVar5) {
      puVar6 = (undefined4 *)&((TakePlayer *)this)->field_0x362;
      for (iVar5 = 2; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar6;
        puVar6 = puVar6 + 1;
        *puVar2 = 0;
      }
      puVar7 = (undefined2 *)&((TakePlayer *)this)->field_0x36a;
      for (iVar5 = 0x21; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar1 = 0;
      }
      iVar5 = 0x31;
      do {
        if (iVar5 - ((TakePlayer *)this)->f_018a == 0x30) {
          *(undefined2 *)((int)((TakePlayer *)this)->cueList + iVar5 * 2 + -0x36) = 1;
        }
        else {
          *(undefined2 *)((int)((TakePlayer *)this)->cueList + iVar5 * 2 + -0x36) = 0;
        }
        iVar5 = iVar5 + 1;
      } while (iVar5 < 0x33);
      iVar5 = 0x34;
      do {
        if ((*(int *)&DAT_1030_036a == 0) ||
           ((*(uint *)&((TakePlayer *)this)->channelFlag & 1 << ((char)iVar5 - 0x34U & 0x1f)) == 0))
        {
          *(undefined2 *)((int)((TakePlayer *)this)->cueList + iVar5 * 2 + -0x36) = 0;
        }
        else {
          *(undefined2 *)((int)((TakePlayer *)this)->cueList + iVar5 * 2 + -0x36) = 2;
        }
        iVar5 = iVar5 + 1;
      } while (iVar5 < 0x44);
      return;
    }
  } while( true );
}



// ==== 1008:85a0  game_ResetControlStates ====

/* [game] 12 control states at +0x34a */

void __stdcall16far game_ResetControlStates(TakePlayer *this)

{
  int iVar1;
  short *psVar2;
  TakePlayer *pTVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)this >> 0x10);
  pTVar3 = (TakePlayer *)this;
  iVar1 = 0;
  psVar2 = &pTVar3->f_034a;
  do {
    if (*psVar2 < 4) {
      if ((((psVar2[-300] == 0) || (iVar1 == 3)) || (iVar1 == 6)) || (iVar1 == 9)) {
        *psVar2 = 0;
      }
      else {
        *psVar2 = 2;
      }
    }
    psVar2 = psVar2 + 1;
    iVar1 = iVar1 + 1;
  } while (iVar1 < 0x44);
  if (pTVar3->f_018a != 0) {
    *(undefined2 *)((int)pTVar3->cacheType2 + pTVar3->f_018a * 2 + 8) = 1;
  }
  return;
}



// ==== 1008:8604  FUN_1008_8604 ====

/* WARNING: Restarted to delay deadcode elimination for space: ram */

void __stdcall16far FUN_1008_8604(undefined4 *param_1,int param_2)

{
  char *pcVar1;
  char *pcVar2;
  undefined2 *puVar3;
  long lVar4;
  long lVar5;
  long lVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  uint uVar13;
  uint uVar14;
  uint uVar15;
  int iVar16;
  uint uVar17;
  uint uVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  undefined4 *puVar22;
  char *pcVar23;
  char *pcVar24;
  undefined2 uVar25;
  undefined2 uVar26;
  undefined2 uVar27;
  int local_1c;
  undefined4 local_16;
  int iStack_10;
  
  if (DAT_1030_0574 != 0) {
    uVar25 = (undefined2)((ulong)param_1 >> 0x10);
    puVar22 = (undefined4 *)param_1;
    iVar10 = vet_RandomPickB((VetVM *)*(undefined4 *)((int)puVar22[1] + 0x20),DAT_1030_0574);
    if ((param_2 != 0) || (DAT_1030_0452 != iVar10)) {
      DAT_1030_0452 = iVar10;
      if ((iVar10 < 1) || (4 < iVar10)) {
        DAT_1030_1ff6 = 0;
      }
      else {
        pcVar23 = (undefined1 *)&DAT_1030_1ff6 + iVar10 * 0x20;
        uVar17 = 0xffff;
        do {
          if (uVar17 == 0) break;
          uVar17 = uVar17 - 1;
          pcVar1 = pcVar23;
          pcVar23 = pcVar23 + 1;
        } while (*pcVar1 != '\0');
        uVar17 = ~uVar17;
        pcVar23 = pcVar23 + -uVar17;
        pcVar24 = (char *)&DAT_1030_1ff6;
        for (uVar18 = uVar17 >> 1; uVar18 != 0; uVar18 = uVar18 - 1) {
          pcVar2 = pcVar24;
          pcVar24 = pcVar24 + 2;
          pcVar1 = pcVar23;
          pcVar23 = pcVar23 + 2;
          *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
        }
        for (uVar17 = (uint)((uVar17 & 1) != 0); uVar17 != 0; uVar17 = uVar17 - 1) {
          pcVar2 = pcVar24;
          pcVar24 = pcVar24 + 1;
          pcVar1 = pcVar23;
          pcVar23 = pcVar23 + 1;
          *pcVar2 = *pcVar1;
        }
      }
      DAT_1030_0458 = -1;
      DAT_1030_045a = -1;
      DAT_1030_045c = -1;
    }
    iVar10 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)puVar22[1] + 0x20),DAT_1030_0580);
    if ((param_2 != 0) || (DAT_1030_0458 != iVar10)) {
      DAT_1030_0458 = iVar10;
      if (iVar10 < 2) {
        DAT_1030_2108 = 0;
      }
      else {
        sprintf((undefined1 *)&DAT_1030_2108,0x1030,0xc6ba,0x1008,iVar10);
      }
    }
    iVar10 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)puVar22[1] + 0x20),DAT_1030_0584);
    if ((param_2 != 0) || (DAT_1030_045a != iVar10)) {
      DAT_1030_045a = iVar10;
      if (iVar10 < 2) {
        DAT_1030_2118 = 0;
      }
      else {
        sprintf((undefined1 *)&DAT_1030_2118,0x1030,0xc6ba,0x1008,iVar10);
      }
    }
    local_1c = vet_RandomPickA((VetVM *)*(undefined4 *)((int)puVar22[1] + 0x20),DAT_1030_0582);
    if ((param_2 != 0) || (DAT_1030_045c != local_1c)) {
      DAT_1030_045c = local_1c;
      if (local_1c < 2) {
        DAT_1030_2128 = 0;
      }
      else {
        sprintf((undefined1 *)&DAT_1030_2128,0x1030,0xc6ba,0x1008,local_1c);
      }
    }
    DAT_1030_0454 = vet_RandomPickB((VetVM *)*(undefined4 *)((int)puVar22[1] + 0x20),DAT_1030_0570);
    if ((DAT_1030_0454 == 1) &&
       (local_1c = vet_RandomPickB((VetVM *)*(undefined4 *)((int)puVar22[1] + 0x20),DAT_1030_0572),
       local_1c != DAT_1030_0456)) {
      DAT_1030_0456 = local_1c;
      if (local_1c == 1) {
        pcVar23 = (char *)0xc6be;
        uVar17 = 0xffff;
        do {
          if (uVar17 == 0) break;
          uVar17 = uVar17 - 1;
          pcVar1 = pcVar23;
          pcVar23 = pcVar23 + 1;
        } while (*pcVar1 != '\0');
        uVar17 = ~uVar17;
        pcVar23 = pcVar23 + -uVar17;
        pcVar24 = (char *)&DAT_1030_0560;
        for (uVar18 = uVar17 >> 1; uVar18 != 0; uVar18 = uVar18 - 1) {
          pcVar2 = pcVar24;
          pcVar24 = pcVar24 + 2;
          pcVar1 = pcVar23;
          pcVar23 = pcVar23 + 2;
          *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
        }
        for (uVar17 = (uint)((uVar17 & 1) != 0); uVar17 != 0; uVar17 = uVar17 - 1) {
          pcVar2 = pcVar24;
          pcVar24 = pcVar24 + 1;
          pcVar1 = pcVar23;
          pcVar23 = pcVar23 + 1;
          *pcVar2 = *pcVar1;
        }
      }
      else {
        sprintf(0x560,0x1030,0xc6ba,0x1008,local_1c);
      }
    }
    iStack_10 = 0x10;
    iVar10 = 4;
    do {
      iVar11 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)puVar22[1] + 0x20),DAT_1030_0576);
      lVar4 = (long)iVar11 * 1000;
      iVar19 = (int)((ulong)lVar4 >> 0x10);
      uVar7 = (uint)lVar4;
      iVar11 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)puVar22[1] + 0x20),DAT_1030_0578);
      lVar5 = (long)iVar11 * 300;
      iVar20 = (int)((ulong)lVar5 >> 0x10);
      uVar8 = (uint)lVar5;
      iVar11 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)puVar22[1] + 0x20),DAT_1030_057a);
      lVar6 = (long)iVar11 * 100;
      iVar21 = (int)((ulong)lVar6 >> 0x10);
      uVar9 = (uint)lVar6;
      iVar11 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)puVar22[1] + 0x20),DAT_1030_057c);
      uVar17 = (uint)((long)iVar11 * 100);
      uVar26 = 0x1018;
      iVar12 = vet_RandomPickA((VetVM *)*(undefined4 *)((int)puVar22[1] + 0x20),DAT_1030_057e);
      uVar18 = (uint)((long)iVar12 * 10000);
      uVar13 = uVar18 + uVar17;
      uVar14 = uVar13 + uVar9;
      uVar15 = uVar14 + uVar8;
      iVar16 = uVar15 + uVar7;
      iVar11 = (int)((ulong)((long)iVar12 * 10000) >> 0x10) +
               (int)((ulong)((long)iVar11 * 100) >> 0x10) + (uint)CARRY2(uVar18,uVar17) + iVar21 +
               (uint)CARRY2(uVar13,uVar9) + iVar20 + (uint)CARRY2(uVar14,uVar8) + iVar19 +
               (uint)CARRY2(uVar15,uVar7);
      local_16 = CONCAT22(iVar11,iVar16);
      if ((param_2 != 0) || (*(long *)((int)(undefined4 *)&DAT_1030_20cc + iVar10) != lVar4)) {
        *(long *)((int)(undefined4 *)&DAT_1030_20cc + iVar10) = lVar4;
        uVar26 = 0x1000;
        lib_crt_1000_8070(0x1018,uVar7,iVar19,(undefined1 *)&DAT_1030_2138 + iStack_10,0x1030,10);
        puVar3 = (undefined2 *)((int)*param_1 + 0xbc);
        (*(code *)*puVar3)(0x1000,puVar22,uVar25,(undefined1 *)&DAT_1030_2138 + iStack_10,0x1030);
      }
      if ((param_2 != 0) ||
         (uVar27 = uVar26, *(long *)((int)(undefined4 *)&DAT_1030_20e0 + iVar10) != lVar5)) {
        *(long *)((int)(undefined4 *)&DAT_1030_20e0 + iVar10) = lVar5;
        uVar27 = 0x1000;
        lib_crt_1000_8070(uVar26,uVar8,iVar20,(undefined1 *)&DAT_1030_2188 + iStack_10,0x1030,10);
        puVar3 = (undefined2 *)((int)*param_1 + 0xbc);
        (*(code *)*puVar3)(0x1000,puVar22,uVar25,(undefined1 *)&DAT_1030_2188 + iStack_10,0x1030);
      }
      if ((param_2 != 0) ||
         (uVar26 = uVar27, *(long *)((int)(undefined4 *)&DAT_1030_20f4 + iVar10) != lVar6)) {
        *(long *)((int)(undefined4 *)&DAT_1030_20f4 + iVar10) = lVar6;
        uVar26 = 0x1000;
        lib_crt_1000_8070(uVar27,uVar9,iVar21,(undefined1 *)&DAT_1030_21d8 + iStack_10,0x1030,10);
        puVar3 = (undefined2 *)((int)*param_1 + 0xbc);
        (*(code *)*puVar3)(0x1000,puVar22,uVar25,(undefined1 *)&DAT_1030_21d8 + iStack_10,0x1030);
      }
      if ((param_2 != 0) || (*(long *)((int)(undefined2 *)&DAT_1030_20b8 + iVar10) != local_16)) {
        *(long *)((int)(undefined2 *)&DAT_1030_20b8 + iVar10) = local_16;
        lib_crt_1000_8070(uVar26,iVar16,iVar11,(undefined1 *)&DAT_1030_2228 + iStack_10,0x1030,10);
        puVar3 = (undefined2 *)((int)*param_1 + 0xbc);
        (*(code *)*puVar3)(0x1000,puVar22,uVar25,(undefined1 *)&DAT_1030_2228 + iStack_10,0x1030);
      }
      iStack_10 = iStack_10 + 0x10;
      iVar10 = iVar10 + 4;
    } while (iVar10 < 0x11);
    if ((param_2 != 0) || (*(int *)((int)puVar22 + 0x18a) != DAT_1030_0594)) {
      if ((*(int *)((int)puVar22 + 0x18a) == 1) && (DAT_1030_0596 != DAT_1030_0452)) {
        DAT_1030_0596 = DAT_1030_0452;
        pcVar24 = (undefined1 *)&DAT_1030_1ff6 + DAT_1030_0452 * 0x20;
        uVar17 = 0xffff;
        pcVar23 = pcVar24;
        do {
          if (uVar17 == 0) break;
          uVar17 = uVar17 - 1;
          pcVar1 = pcVar23;
          pcVar23 = pcVar23 + 1;
        } while (*pcVar1 != '\0');
        local_1c = ~uVar17 - 1;
        if (pcVar24[~uVar17 - 2] == 's') {
          uVar26 = 0xc6c8;
        }
        else {
          uVar26 = 0xc6ca;
        }
        sprintf(0x460,0x1030,0xc6ce,0x1008,pcVar24,0x1030,uVar26,0x1008);
      }
      DAT_1030_0594 = *(int *)((int)puVar22 + 0x18a);
    }
    if (*(int *)(puVar22 + 99) != *(int *)((int)puVar22 + 0x18e)) {
      if (DAT_1030_20b4 != 0) {
        iVar10 = *(int *)((int)puVar22 + 0x18e);
        local_1c = ((undefined2 *)&DAT_1030_2096)[iVar10];
        ((undefined1 *)&DAT_1030_1ff6)[iVar10 * 0x20 + ((undefined2 *)&DAT_1030_2096)[iVar10]] = 0;
        DAT_1030_20b4 = 0;
        DAT_1030_20b6 = 0;
      }
      if ((0 < local_1c) &&
         (*(char *)(*(int *)((int)puVar22 + 0x18e) * 0x20 + local_1c + 0x1ff5) == '_')) {
        local_1c = local_1c + -1;
        ((undefined2 *)&DAT_1030_2096)[*(int *)((int)puVar22 + 0x18e)] = local_1c;
        ((undefined1 *)&DAT_1030_1ff6)[*(int *)((int)puVar22 + 0x18e) * 0x20 + local_1c] = 0;
      }
      while ((0 < local_1c &&
             (*(char *)(*(int *)((int)puVar22 + 0x18e) * 0x20 + local_1c + 0x1ff5) == ' '))) {
        local_1c = local_1c + -1;
        ((undefined2 *)&DAT_1030_2096)[*(int *)((int)puVar22 + 0x18e)] = local_1c;
        ((undefined1 *)&DAT_1030_1ff6)[*(int *)((int)puVar22 + 0x18e) * 0x20 + local_1c] = 0;
      }
      *(undefined2 *)((int)puVar22 + 0x18e) = *(undefined2 *)(puVar22 + 99);
    }
    *(uint *)((int)puVar22 + 0xe) = (uint)(*(int *)((int)puVar22 + 0x18e) != 0);
    if ((*(int *)((int)puVar22 + 0x18e) != 0) &&
       (iVar10 = ((undefined2 *)&DAT_1030_2096)[*(int *)((int)puVar22 + 0x18e)], iVar10 < 0x1f)) {
      if (DAT_1030_20b6 != 0) {
        DAT_1030_20b6 = DAT_1030_20b6 + -1;
        return;
      }
      DAT_1030_20b4 = (uint)(DAT_1030_20b4 == 0);
      if (DAT_1030_20b4 != 0) {
        ((undefined1 *)&DAT_1030_1ff6)[iVar10 + *(int *)((int)puVar22 + 0x18e) * 0x20] = 0x5f;
        iVar10 = iVar10 + 1;
      }
      ((undefined1 *)&DAT_1030_1ff6)[iVar10 + *(int *)((int)puVar22 + 0x18e) * 0x20] = 0;
      DAT_1030_20b6 = 3;
    }
  }
  return;
}



// ==== 1008:8bb0  FUN_1008_8bb0 ====

void __stdcall16far FUN_1008_8bb0(int param_1,undefined2 param_2)

{
  int iVar1;
  undefined2 unaff_SS;
  int local_4;
  
  if (DAT_1030_0570 == 0) {
    iVar1 = vepfn_MedalHelper(*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x20),&local_4,
                              unaff_SS,0xc6de,0x1008);
    if (iVar1 != 0) {
      DAT_1030_0570 = local_4;
    }
  }
  if (DAT_1030_0572 == 0) {
    iVar1 = vepfn_MedalHelper(*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x20),&local_4,
                              unaff_SS,0xc6e8,0x1008);
    if (iVar1 != 0) {
      DAT_1030_0572 = local_4;
    }
  }
  if (DAT_1030_0574 == 0) {
    iVar1 = vepfn_MedalHelper(*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x20),&local_4,
                              unaff_SS,0xc6f0,0x1008);
    if (iVar1 != 0) {
      DAT_1030_0574 = local_4;
    }
  }
  if (DAT_1030_0576 == 0) {
    iVar1 = vepfn_MedalHelper(*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x20),&local_4,
                              unaff_SS,0xc6f8,0x1008);
    if (iVar1 != 0) {
      DAT_1030_0576 = local_4;
    }
  }
  if (DAT_1030_0578 == 0) {
    iVar1 = vepfn_MedalHelper(*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x20),&local_4,
                              unaff_SS,0xc6fe,0x1008);
    if (iVar1 != 0) {
      DAT_1030_0578 = local_4;
    }
  }
  if (DAT_1030_057a == 0) {
    iVar1 = vepfn_MedalHelper(*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x20),&local_4,
                              unaff_SS,0xc706,0x1008);
    if (iVar1 != 0) {
      DAT_1030_057a = local_4;
    }
  }
  if (DAT_1030_057c == 0) {
    iVar1 = vepfn_MedalHelper(*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x20),&local_4,
                              unaff_SS,0xc70e,0x1008);
    if (iVar1 != 0) {
      DAT_1030_057c = local_4;
    }
  }
  if (DAT_1030_057e == 0) {
    iVar1 = vepfn_MedalHelper(*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x20),&local_4,
                              unaff_SS,0xc714,0x1008);
    if (iVar1 != 0) {
      DAT_1030_057e = local_4;
    }
  }
  if (DAT_1030_0580 == 0) {
    iVar1 = vepfn_MedalHelper(*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x20),&local_4,
                              unaff_SS,0xc720,0x1008);
    if (iVar1 != 0) {
      DAT_1030_0580 = local_4;
    }
  }
  if (DAT_1030_0582 == 0) {
    iVar1 = vepfn_MedalHelper(*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x20),&local_4,
                              unaff_SS,0xc72e,0x1008);
    if (iVar1 != 0) {
      DAT_1030_0582 = local_4;
    }
  }
  if (DAT_1030_0584 == 0) {
    iVar1 = vepfn_MedalHelper(*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x20),&local_4,
                              unaff_SS,0xc73a,0x1008);
    if (iVar1 != 0) {
      DAT_1030_0584 = local_4;
    }
  }
  if (DAT_1030_0586 == 0) {
    iVar1 = vepfn_MedalHelper(*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x20),&local_4,
                              unaff_SS,0xc746,0x1008);
    if (iVar1 != 0) {
      DAT_1030_0586 = local_4;
    }
  }
  if (DAT_1030_0588 == 0) {
    iVar1 = vepfn_MedalHelper(*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x20),&local_4,
                              unaff_SS,0xc752,0x1008);
    if (iVar1 != 0) {
      DAT_1030_0588 = local_4;
    }
  }
  if (DAT_1030_058a == 0) {
    iVar1 = vepfn_MedalHelper(*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 0x20),&local_4,
                              unaff_SS,0xc760,0x1008);
    if (iVar1 != 0) {
      DAT_1030_058a = local_4;
    }
  }
  return;
}



// ==== 1008:8e34  FUN_1008_8e34 ====

/* WARNING: Restarted to delay deadcode elimination for space: ram */

void __stdcall16far FUN_1008_8e34(undefined4 param_1,int param_2)

{
  byte *pbVar1;
  byte *pbVar2;
  char *pcVar3;
  char *pcVar4;
  undefined4 uVar5;
  int iVar6;
  char *pcVar7;
  uint uVar8;
  uint uVar9;
  byte *pbVar10;
  byte *pbVar11;
  char *pcVar12;
  char *pcVar13;
  char *unaff_CS;
  undefined2 unaff_SS;
  bool bVar14;
  bool bVar15;
  char local_206 [256];
  char local_106;
  char local_105;
  long local_6;
  
  if (DAT_1030_0292 == 0) {
    local_106 = '\0';
    MCISENDSTRING(unaff_CS,0,0xff,&local_106,unaff_SS,0xc76c);
    unaff_CS = (char *)0x1000;
    iVar6 = lib_crt_1000_3848();
    if (iVar6 < 1) {
      DAT_1030_0292 = -1;
    }
    else {
      DAT_1030_0292 = 1;
    }
  }
  if (DAT_1030_0292 != 1) {
    return;
  }
  if (*(int *)((int)*(undefined4 *)((int)param_1 + 4) + 0x32) == 0) {
    param_2 = 3;
  }
  else if (param_2 == 2) {
    iVar6 = _fstricmp((int)param_1 + 0x1b2,param_1._2_2_);
    if (iVar6 == 0) {
      param_2 = 3;
    }
    else {
      iVar6 = _fstricmp((int)param_1 + 0x1b2,param_1._2_2_);
      if (iVar6 == 0) {
        param_2 = 4;
      }
      else {
        unaff_CS = (char *)0x1000;
        iVar6 = _fstricmp((int)param_1 + 0x1b2,param_1._2_2_);
        if (iVar6 != 0) goto LAB_1008_8f0d;
        param_2 = 5;
      }
    }
    unaff_CS = (char *)0x1000;
    *(undefined1 *)((int)param_1 + 0x1b2) = 0;
  }
LAB_1008_8f0d:
  local_6 = 0;
  pcVar12 = (char *)0x1008;
  switch(param_2) {
  case 1:
    unaff_CS = pcVar12;
    if (((DAT_1030_0364 != 0) && (DAT_1030_0366 != 0)) && (DAT_1030_0368 == 0)) {
      local_106 = '\0';
      unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      local_6 = MCISENDSTRING(0x1008,0,0xff,&local_106,unaff_SS,0xc7a6);
      if (((local_6 == 0) && (local_106 == 's')) && (local_105 == 't')) {
        local_106 = '\0';
        unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        MCISENDSTRING((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0xff,&local_106,
                      unaff_SS,0xc7b8);
      }
    }
    break;
  case 2:
    unaff_CS = pcVar12;
    if (*(char *)((int)param_1 + 0x1b2) == '\0') break;
    if (DAT_1030_0364 != 0) {
      pbVar10 = (byte *)((int)param_1 + 0x1b2);
      pcVar13 = (char *)&DAT_1030_0294;
      uVar8 = 0xffff;
      iVar6 = 0;
      do {
        if (uVar8 == 0) break;
        uVar8 = uVar8 - 1;
        pcVar3 = pcVar13;
        pcVar13 = pcVar13 + 1;
      } while (*pcVar3 != '\0');
      pcVar7 = (char *)~uVar8;
      bVar14 = pcVar13 < pcVar7;
      pbVar11 = (byte *)(pcVar13 + -(int)pcVar7);
      bVar15 = pbVar11 == (byte *)0x0;
      do {
        if (pcVar7 == (char *)0x0) break;
        pcVar7 = pcVar7 + -1;
        pbVar2 = pbVar11;
        pbVar11 = pbVar11 + 1;
        pbVar1 = pbVar10;
        pbVar10 = pbVar10 + 1;
        bVar14 = *pbVar1 < *pbVar2;
        bVar15 = *pbVar1 == *pbVar2;
      } while (bVar15);
      if (!bVar15) {
        iVar6 = (1 - (uint)bVar14) - (uint)(bVar14 != 0);
      }
      if (iVar6 == 0) goto LAB_1008_8fe9;
    }
    if (DAT_1030_0364 != 0) {
      local_106 = '\0';
      MCISENDSTRING(0x1008,0,0xff,&local_106,unaff_SS,0xc7de);
      local_106 = '\0';
      pcVar12 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      MCISENDSTRING((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0xff,&local_106,
                    unaff_SS,0xc7ea);
    }
    DAT_1030_0368 = 0;
    DAT_1030_0366 = 0;
    DAT_1030_0364 = 0;
    if (*(char *)((int)param_1 + 0x1b2) != '\0') {
      if (DAT_1030_0276 == 0) {
        pcVar13 = (char *)&DAT_1030_15a6;
        pcVar12 = &local_106;
        uVar8 = 0xffff;
        do {
          if (uVar8 == 0) break;
          uVar8 = uVar8 - 1;
          pcVar3 = pcVar13;
          pcVar13 = pcVar13 + 1;
        } while (*pcVar3 != '\0');
        uVar8 = ~uVar8;
        pcVar13 = pcVar13 + -uVar8;
        for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
          pcVar4 = pcVar12;
          pcVar12 = pcVar12 + 2;
          pcVar3 = pcVar13;
          pcVar13 = pcVar13 + 2;
          *(undefined2 *)pcVar4 = *(undefined2 *)pcVar3;
        }
        for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
          pcVar4 = pcVar12;
          pcVar12 = pcVar12 + 1;
          pcVar3 = pcVar13;
          pcVar13 = pcVar13 + 1;
          *pcVar4 = *pcVar3;
        }
        pcVar13 = (char *)0x39ac;
        pcVar12 = &local_106;
        uVar8 = 0xffff;
        do {
          if (uVar8 == 0) break;
          uVar8 = uVar8 - 1;
          pcVar3 = pcVar13;
          pcVar13 = pcVar13 + 1;
        } while (*pcVar3 != '\0');
        uVar8 = ~uVar8;
        pcVar13 = pcVar13 + -uVar8;
        iVar6 = -1;
        do {
          if (iVar6 == 0) break;
          iVar6 = iVar6 + -1;
          pcVar3 = pcVar12;
          pcVar12 = pcVar12 + 1;
        } while (*pcVar3 != '\0');
        pcVar12 = pcVar12 + -1;
        for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
          pcVar4 = pcVar12;
          pcVar12 = pcVar12 + 2;
          pcVar3 = pcVar13;
          pcVar13 = pcVar13 + 2;
          *(undefined2 *)pcVar4 = *(undefined2 *)pcVar3;
        }
        for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
          pcVar4 = pcVar12;
          pcVar12 = pcVar12 + 1;
          pcVar3 = pcVar13;
          pcVar13 = pcVar13 + 1;
          *pcVar4 = *pcVar3;
        }
        pcVar13 = (char *)((int)param_1 + 0x1b2);
        pcVar12 = &local_106;
        uVar8 = 0xffff;
        do {
          if (uVar8 == 0) break;
          uVar8 = uVar8 - 1;
          pcVar3 = pcVar13;
          pcVar13 = pcVar13 + 1;
        } while (*pcVar3 != '\0');
        uVar8 = ~uVar8;
        pcVar13 = pcVar13 + -uVar8;
        iVar6 = -1;
        do {
          if (iVar6 == 0) break;
          iVar6 = iVar6 + -1;
          pcVar3 = pcVar12;
          pcVar12 = pcVar12 + 1;
        } while (*pcVar3 != '\0');
        pcVar12 = pcVar12 + -1;
        for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
          pcVar4 = pcVar12;
          pcVar12 = pcVar12 + 2;
          pcVar3 = pcVar13;
          pcVar13 = pcVar13 + 2;
          *(undefined2 *)pcVar4 = *(undefined2 *)pcVar3;
        }
        for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
          pcVar4 = pcVar12;
          pcVar12 = pcVar12 + 1;
          pcVar3 = pcVar13;
          pcVar13 = pcVar13 + 1;
          *pcVar4 = *pcVar3;
        }
      }
      else {
        uVar5 = *(undefined4 *)((int)*(undefined4 *)((int)param_1 + 4) + 0xc);
        FUN_1010_3152((int)uVar5,(int)((ulong)uVar5 >> 0x10),(int)param_1 + 0x1b2,param_1._2_2_,
                      &local_106,unaff_SS);
      }
      sprintf(local_206);
      local_106 = '\0';
      local_6 = MCISENDSTRING(0x1000,0,0xff,&local_106,unaff_SS,local_206);
      if (local_6 == 0) {
        local_106 = '\0';
        local_6 = MCISENDSTRING((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0xff,
                                &local_106,unaff_SS,0xc820);
      }
      pcVar12 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
      if (local_6 == 0) {
        local_106 = '\0';
        pcVar12 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        local_6 = MCISENDSTRING((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0xff,
                                &local_106,unaff_SS,0xc7b8);
        pcVar13 = (char *)0x399a;
        uVar8 = 0xffff;
        do {
          if (uVar8 == 0) break;
          uVar8 = uVar8 - 1;
          pcVar3 = pcVar13;
          pcVar13 = pcVar13 + 1;
        } while (*pcVar3 != '\0');
        uVar8 = ~uVar8;
        pcVar13 = pcVar13 + -uVar8;
        pcVar7 = (char *)&DAT_1030_0314;
        for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
          pcVar4 = pcVar7;
          pcVar7 = pcVar7 + 2;
          pcVar3 = pcVar13;
          pcVar13 = pcVar13 + 2;
          *(undefined2 *)pcVar4 = *(undefined2 *)pcVar3;
        }
        for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
          pcVar4 = pcVar7;
          pcVar7 = pcVar7 + 1;
          pcVar3 = pcVar13;
          pcVar13 = pcVar13 + 1;
          *pcVar4 = *pcVar3;
        }
        DAT_1030_0364 = (uint)(local_6 == 0);
      }
    }
    uVar8 = 0xffff;
    pcVar13 = (char *)((int)param_1 + 0x1b2);
    do {
      if (uVar8 == 0) break;
      uVar8 = uVar8 - 1;
      pcVar3 = pcVar13;
      pcVar13 = pcVar13 + 1;
    } while (*pcVar3 != '\0');
    uVar8 = ~uVar8;
    pcVar13 = pcVar13 + -uVar8;
    pcVar7 = (char *)&DAT_1030_0294;
    for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
      pcVar4 = pcVar7;
      pcVar7 = pcVar7 + 2;
      pcVar3 = pcVar13;
      pcVar13 = pcVar13 + 2;
      *(undefined2 *)pcVar4 = *(undefined2 *)pcVar3;
    }
    for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
      pcVar4 = pcVar7;
      pcVar7 = pcVar7 + 1;
      pcVar3 = pcVar13;
      pcVar13 = pcVar13 + 1;
      *pcVar4 = *pcVar3;
    }
    *(char *)((int)param_1 + 0x1b2) = '\0';
    unaff_CS = pcVar12;
    break;
  case 3:
    unaff_CS = pcVar12;
    if (DAT_1030_0364 != 0) {
      local_106 = '\0';
      MCISENDSTRING(0x1008,0,0xff,&local_106,unaff_SS,0xc7de);
      local_106 = '\0';
      local_6 = MCISENDSTRING((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0xff,
                              &local_106,unaff_SS,0xc7ea);
      DAT_1030_0294 = 0;
      DAT_1030_0368 = 0;
      DAT_1030_0364 = 0;
      unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    }
    break;
  case 4:
    unaff_CS = pcVar12;
    if ((DAT_1030_0364 != 0) && (DAT_1030_0368 == 0)) {
      DAT_1030_0314._0_1_ = 0;
      MCISENDSTRING(0x1008,0,0x4f,0x314,0x1030,0xc840);
      local_106 = '\0';
      local_6 = MCISENDSTRING((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0xff,
                              &local_106,unaff_SS,0xc7de);
      DAT_1030_0368 = 1;
      unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    }
    break;
  case 5:
    unaff_CS = pcVar12;
    if (DAT_1030_0364 == 0) break;
LAB_1008_8fe9:
    unaff_CS = pcVar12;
    if (DAT_1030_0368 != 0) {
      sprintf(local_206);
      local_106 = '\0';
      local_6 = MCISENDSTRING(0x1000,0,0xff,&local_106,unaff_SS,local_206);
      DAT_1030_0368 = 0;
      unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    }
    break;
  case 6:
    DAT_1030_0366 = 1;
    unaff_CS = pcVar12;
    break;
  case 7:
    DAT_1030_0366 = 0;
    unaff_CS = pcVar12;
  }
  if ((local_6 != 0) && (DAT_1030_0274 != 0)) {
    pcVar13 = (char *)0xc856;
    pcVar12 = local_206;
    uVar8 = 0xffff;
    do {
      if (uVar8 == 0) break;
      uVar8 = uVar8 - 1;
      pcVar3 = pcVar13;
      pcVar13 = pcVar13 + 1;
    } while (*pcVar3 != '\0');
    uVar8 = ~uVar8;
    pcVar13 = pcVar13 + -uVar8;
    for (uVar9 = uVar8 >> 1; uVar9 != 0; uVar9 = uVar9 - 1) {
      pcVar4 = pcVar12;
      pcVar12 = pcVar12 + 2;
      pcVar3 = pcVar13;
      pcVar13 = pcVar13 + 2;
      *(undefined2 *)pcVar4 = *(undefined2 *)pcVar3;
    }
    for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
      pcVar4 = pcVar12;
      pcVar12 = pcVar12 + 1;
      pcVar3 = pcVar13;
      pcVar13 = pcVar13 + 1;
      *pcVar4 = *pcVar3;
    }
    MCIGETERRORSTRING(unaff_CS,0xff,local_206,unaff_SS);
    MESSAGEBOX((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0xc866,0x1008,local_206,
               unaff_SS);
  }
  return;
}



// ==== 1008:9358  game_SetPlayerName ====

/* [game] copies to +0x1b2 (inferred) */

void __stdcall16far game_SetPlayerName(TakePlayer *this,char *param_2,int param_3)

{
  char *pcVar1;
  char *pcVar2;
  undefined2 *puVar3;
  uint uVar4;
  uint uVar5;
  char *pcVar6;
  char *pcVar7;
  undefined2 uVar8;
  
  if (param_3 == 2) {
    pcVar7 = &((TakePlayer *)this)->field_0x1b2;
    uVar8 = (undefined2)((ulong)param_2 >> 0x10);
    pcVar6 = (char *)param_2;
    uVar4 = 0xffff;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      pcVar1 = pcVar6;
      pcVar6 = pcVar6 + 1;
    } while (*pcVar1 != '\0');
    uVar4 = ~uVar4;
    pcVar6 = pcVar6 + -uVar4;
    for (uVar5 = uVar4 >> 1; uVar5 != 0; uVar5 = uVar5 - 1) {
      pcVar2 = pcVar7;
      pcVar7 = pcVar7 + 2;
      pcVar1 = pcVar6;
      pcVar6 = pcVar6 + 2;
      *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
    }
    for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
      pcVar2 = pcVar7;
      pcVar7 = pcVar7 + 1;
      pcVar1 = pcVar6;
      pcVar6 = pcVar6 + 1;
      *pcVar2 = *pcVar1;
    }
  }
  puVar3 = (undefined2 *)((int)(void *)this->vtable + 0x24);
  (*(code *)*puVar3)();
  return;
}



// ==== 1008:93a4  game_HitTestControl ====

/* [game] click on sprite slots 0x21..0x64 -> control index */

int __stdcall16far game_HitTestControl(TakePlayer *this,undefined4 param_2)

{
  uint uVar1;
  undefined2 *puVar2;
  int iVar3;
  int iVar4;
  TakePlayer *pTVar5;
  undefined2 uVar6;
  undefined4 local_6;
  
  uVar6 = (undefined2)((ulong)this >> 0x10);
  pTVar5 = (TakePlayer *)this;
  if (pTVar5->f_03de != 0) {
    return 0;
  }
  if (pTVar5->f_017e != 0) {
    return 0;
  }
  if (pTVar5->channelMask != 0) {
    return 0;
  }
  iVar3 = stage_SetSlotParamE(((Game *)pTVar5->owner)->stage,param_2);
  if (((0x20 < iVar3) && (iVar3 < 0x65)) &&
     (1 < *(int *)((int)pTVar5->cueList + iVar3 * 2 + -0x18e))) {
    pTVar5->musicPending = iVar3 + -0x20;
    iVar3 = *(int *)((int)pTVar5->cueList + iVar3 * 2 + -0x102);
    if (iVar3 < 1) {
      if (-1 < iVar3) goto LAB_1008_943e;
      uVar1 = *(uint *)&pTVar5->channelFlag & 1 << (-(char)iVar3 - 1U & 0x1f);
    }
    else {
      uVar1 = *(uint *)(pTVar5->argString + iVar3 * 2 + 0xac);
    }
    if (uVar1 != 0) {
      return iVar3;
    }
  }
LAB_1008_943e:
  iVar3 = 0;
  local_6 = (int *)CONCAT22(uVar6,&pTVar5[8].field_0x488);
  while ((((*(uint *)&pTVar5->channelFlag & 1 << ((byte)iVar3 & 0x1f)) == 0 || (*local_6 == 0)) ||
         (puVar2 = (undefined2 *)((int)(void *)this->vtable + 0x110),
         iVar4 = (*(code *)*puVar2)(0x1008,this,iVar3,param_2), iVar4 == 0))) {
    local_6 = (int *)CONCAT22(local_6._2_2_,(int *)local_6 + 0xb);
    iVar3 = iVar3 + 1;
    if (0x10 < iVar3) {
      return 0;
    }
  }
  return -1 - iVar3;
}



// ==== 1008:94a0  game_HandleInput ====

/* [game] virtual +0x114 (inferred) */

void __stdcall16far game_HandleInput(TakePlayer *this,undefined2 param_2)

{
  undefined2 *puVar1;
  int iVar2;
  void *pvVar3;
  char local_4;
  
  puVar1 = (undefined2 *)((int)(void *)this->vtable + 0x114);
  iVar2 = (*(code *)*puVar1)();
  if (iVar2 != 0) {
    if (0 < iVar2) {
      local_4 = (char)iVar2;
      ((TakePlayer *)this)->f_017e = 1 << (local_4 - 1U & 0x1f);
      pvVar3 = (void *)this->vtable;
      puVar1 = (undefined2 *)((int)pvVar3 + 0x4c);
      (*(code *)*puVar1)();
      puVar1 = (undefined2 *)((int)pvVar3 + 0x58);
      (*(code *)*puVar1)();
      ((TakePlayer *)this)->f_03de = 5;
      return;
    }
    puVar1 = (undefined2 *)((int)(void *)this->vtable + 0x40);
    (*(code *)*puVar1)();
  }
  return;
}



// ==== 1008:9520  game_SelectChannel ====

/* [game] channel 1..17 -> bit mask; take_IsChannelReady */

void __stdcall16far game_SelectChannel(TakePlayer *this,uint param_2,int param_3)

{
  if ((0 < (int)param_2) && ((int)param_2 < 0x12)) {
    ((TakePlayer *)this)->channelMask = 1 << ((char)param_2 - 1U & 0x1f);
    take_IsChannelReady(((Game *)((TakePlayer *)this)->owner)->take,param_2);
  }
  return;
}



// ==== 1008:955a  game_SetControlMask ====

/* [game] 51-bit control mask */

void __stdcall16far game_SetControlMask(TakePlayer *this,uint param_2,uint param_3)

{
  undefined2 *puVar1;
  uint uVar2;
  int local_a;
  
  ((TakePlayer *)this)->f_0188 = param_2;
  uVar2 = 1;
  puVar1 = (undefined2 *)&((TakePlayer *)this)->field_0xf4;
  local_a = 0x33;
  do {
    if ((param_2 & uVar2) == 0) {
      puVar1[-0x46] = 0;
    }
    else {
      *puVar1 = 1;
      puVar1[-0x46] = 1;
    }
    uVar2 = uVar2 * 2;
    puVar1 = puVar1 + 1;
    local_a = local_a + -1;
  } while (local_a != 0);
  return;
}



// ==== 1008:95ac  FUN_1008_95ac ====

void __stdcall16far FUN_1008_95ac(int param_1,undefined2 param_2,uint param_3)

{
  undefined2 *puVar1;
  uint uVar2;
  int local_a;
  
  *(uint *)(param_1 + 0x186) = param_3;
  uVar2 = 1;
  puVar1 = (undefined2 *)(param_1 + 0xf4);
  local_a = 0x33;
  do {
    if ((param_3 & uVar2) == 0) {
      *puVar1 = puVar1[-0x46];
    }
    else {
      *puVar1 = 1;
    }
    uVar2 = uVar2 * 2;
    puVar1 = puVar1 + 1;
    local_a = local_a + -1;
  } while (local_a != 0);
  return;
}



// ==== 1008:95f6  game_ClearControlMask ====

/* [game]  */

void __stdcall16far game_ClearControlMask(TakePlayer *this)

{
  undefined4 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)this >> 0x10);
  puVar3 = (undefined4 *)&((TakePlayer *)this)->field_0xf4;
  for (iVar2 = 0x19; iVar2 != 0; iVar2 = iVar2 + -1) {
    puVar1 = puVar3;
    puVar3 = puVar3 + 1;
    *puVar1 = 0;
  }
  *(undefined2 *)puVar3 = 0;
  return;
}



// ==== 1008:9614  FUN_1008_9614 ====

void __stdcall16far FUN_1008_9614(undefined4 *param_1,undefined2 param_2)

{
  int *piVar1;
  undefined2 *puVar2;
  char *unaff_CS;
  char *pcVar3;
  undefined2 uVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  
  puVar2 = (undefined2 *)((int)*param_1 + 0x24);
  (*(code *)*puVar2)();
  if (((DAT_1030_058a != 0) && (0 < DAT_1030_045e)) &&
     (DAT_1030_045e = DAT_1030_045e + -1, DAT_1030_045e == 0)) {
    unaff_CS = (char *)0x1018;
    vepfn_NextCompetitionHelper(*(undefined4 *)((int)param_1[1] + 0x20),0x10000,DAT_1030_058a);
  }
  if (0 < *(int *)((int)param_1 + 0x3de)) {
    piVar1 = (int *)((int)param_1 + 0x3de);
    *piVar1 = *piVar1 + -1;
    if (*piVar1 == 0) {
      puVar2 = (undefined2 *)((int)*param_1 + 0x28);
      (*(code *)*puVar2)();
    }
  }
  uVar6 = 5;
  puVar5 = (undefined4 *)CONCAT22(param_2,param_1);
  puVar2 = (undefined2 *)((int)*param_1 + 0x28);
  (*(code *)*puVar2)();
  pcVar3 = unaff_CS;
  if (*(int *)((int)param_1 + 0x1e) == 0) {
    if (*(int *)(param_1 + 7) != 0) {
      *(undefined2 *)(param_1 + 7) = 0;
      if (*(int *)((int)param_1 + 0x16) != 0) {
        pcVar3 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        SHOWWINDOW(unaff_CS,0);
      }
      *(undefined2 *)((int)param_1 + 0x45a) = 0;
    }
  }
  else if ((*(int *)(param_1 + 7) == 0) &&
          (*(undefined2 *)(param_1 + 7) = 1, *(int *)((int)param_1 + 0x16) != 0)) {
    uVar4 = *(undefined2 *)((int)param_1 + 0x16);
    SHOWWINDOW(unaff_CS,5);
    UPDATEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                 *(undefined2 *)((int)param_1 + 0x16),uVar4,puVar5,uVar6);
    pcVar3 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
  }
  puVar2 = (undefined2 *)((int)*param_1 + 0x14);
  (*(code *)*puVar2)(pcVar3,param_1,param_2,*(undefined2 *)((int)param_1 + 0x32),
                     *(undefined2 *)(param_1 + 0xc));
  return;
}



// ==== 1008:970c  FUN_1008_970c ====

void __stdcall16far
FUN_1008_970c(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined4 param_6,undefined2 param_7,undefined2 param_8,
             undefined2 param_9,undefined2 param_10,undefined4 param_11,int param_12,int param_13)

{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (param_13 * 5 + param_12) * 0x20 + (int)param_1;
  *(int *)(iVar1 + 0x4b2) = param_13 + 0x20;
  *(undefined4 *)(iVar1 + 0x4ae) = param_11;
  *(undefined2 *)(iVar1 + 0x4b6) = param_10;
  *(undefined2 *)(iVar1 + 0x4b8) = param_9;
  *(undefined2 *)(iVar1 + 0x4b4) = param_8;
  *(undefined2 *)(iVar1 + 0x4c0) = param_7;
  *(undefined4 *)(iVar1 + 0x4c2) = param_6;
  *(undefined2 *)(iVar1 + 0x4c6) = param_5;
  *(undefined2 *)(iVar1 + 0x4c8) = param_4;
  *(undefined2 *)(iVar1 + 0x4ca) = param_3;
  *(undefined2 *)(iVar1 + 0x4cc) = param_2;
  return;
}



// ==== 1008:9780  FUN_1008_9780 ====

void __stdcall16far FUN_1008_9780(undefined4 *param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  
  puVar1 = (undefined2 *)((int)*param_1 + 0x120);
  (*(code *)*puVar1)();
  return;
}



// ==== 1008:97b8  FUN_1008_97b8 ====

void __stdcall16far FUN_1008_97b8(undefined4 *param_1)

{
  undefined2 *puVar1;
  
  puVar1 = (undefined2 *)((int)*param_1 + 0x120);
  (*(code *)*puVar1)();
  return;
}



// ==== 1008:97ea  FUN_1008_97ea ====

void __stdcall16far
FUN_1008_97ea(undefined4 param_1,undefined4 param_2,undefined2 param_3,int param_4,int param_5)

{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (param_5 * 5 + param_4) * 0x20 + (int)param_1;
  *(undefined2 *)(iVar1 + 0x4b2) = param_3;
  *(undefined4 *)(iVar1 + 0x4ae) = param_2;
  *(undefined2 *)(iVar1 + 0x4b6) = 0;
  *(undefined2 *)(iVar1 + 0x4b8) = 0;
  *(undefined2 *)(iVar1 + 0x4b4) = 0x7ffd;
  *(undefined2 *)(iVar1 + 0x4c0) = 0;
  *(undefined4 *)(iVar1 + 0x4c2) = 0;
  *(undefined2 *)(iVar1 + 0x4c6) = 1;
  *(undefined2 *)(iVar1 + 0x4c8) = 0;
  *(undefined2 *)(iVar1 + 0x4ca) = 0;
  *(undefined2 *)(iVar1 + 0x4cc) = 0;
  return;
}



// ==== 1008:984c  FUN_1008_984c ====

void __stdcall16far FUN_1008_984c(undefined4 param_1,int param_2,int param_3)

{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (param_3 * 5 + param_2) * 0x20 + (int)param_1;
  *(undefined2 *)(iVar1 + 0x4b2) = 0;
  *(undefined4 *)(iVar1 + 0x4ae) = 0;
  *(undefined2 *)(iVar1 + 0x4b6) = 0;
  *(undefined2 *)(iVar1 + 0x4b8) = 0;
  *(undefined2 *)(iVar1 + 0x4be) = 0;
  *(undefined2 *)(iVar1 + 0x4b4) = 0x7ffd;
  *(undefined2 *)(iVar1 + 0x4c0) = 0;
  *(undefined4 *)(iVar1 + 0x4c2) = 0;
  *(undefined2 *)(iVar1 + 0x4c6) = 1;
  *(undefined2 *)(iVar1 + 0x4c8) = 0;
  *(undefined2 *)(iVar1 + 0x4ca) = 0;
  *(undefined2 *)(iVar1 + 0x4cc) = 0;
  return;
}



// ==== 1008:98ae  ui_HandleControlPanel ====

/* [ui] 7.6 KB command/control-panel handler called from ui_UpdateCursorAndControls (inferred) */

void __stdcall16far ui_HandleControlPanel(undefined4 *param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined2 uVar4;
  undefined4 local_8;
  int local_4;
  
  *(undefined2 *)((int)param_1 + 0x3de) = 0;
  local_4 = 0;
  local_8 = (undefined2 *)CONCAT22(param_2,(undefined2 *)((int)param_1 + 0x232));
  do {
    iVar3 = 0;
    do {
      puVar1 = (undefined2 *)((int)*param_1 + 0x128);
      (*(code *)*puVar1)();
      iVar3 = iVar3 + 1;
    } while (iVar3 < 5);
    uVar4 = (undefined2)((ulong)local_8 >> 0x10);
    puVar2 = (undefined2 *)local_8;
    *local_8 = 0xffff;
    puVar2[0x46] = 0;
    puVar2[-0xe6] = 0;
    puVar2[-0xa0] = 0;
    local_8 = (undefined2 *)CONCAT22(uVar4,puVar2 + 1);
    local_4 = local_4 + 1;
  } while (local_4 < 0x46);
  *(undefined2 *)((int)param_1 + 0x17e) = 0;
  *(undefined2 *)(param_1 + 0x60) = 0;
  *(undefined2 *)(param_1 + 0x62) = 0;
  *(undefined2 *)((int)param_1 + 0x186) = 0;
  *(undefined2 *)(param_1 + 0x61) = 0;
  *(undefined2 *)((int)param_1 + 0x3d6) = 0;
  iVar3 = (int)*param_1;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)(param_1 + 0xb0) = 1;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)((int)param_1 + 0x2c2) = 2;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  *(undefined2 *)(param_1 + 0xb1) = 3;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)((int)param_1 + 0x2c6) = 4;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  *(undefined2 *)(param_1 + 0xb4) = 9;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  *(undefined2 *)(param_1 + 0xb2) = 5;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  *(undefined2 *)((int)param_1 + 0x2ca) = 6;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)(param_1 + 0xb3) = 7;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)((int)param_1 + 0x2ce) = 8;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)((int)param_1 + 0x2d2) = 10;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)(param_1 + 0xb5) = 0xb;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  *(undefined2 *)((int)param_1 + 0x2d6) = 0xffff;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  *(undefined2 *)(param_1 + 0xb6) = 0xfffe;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  *(undefined2 *)((int)param_1 + 0x2da) = 0xfffd;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  *(undefined2 *)(param_1 + 0xb7) = 0xfffc;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  *(undefined2 *)((int)param_1 + 0x2de) = 0xffff;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  *(undefined2 *)(param_1 + 0xb8) = 0xfffe;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  *(undefined2 *)((int)param_1 + 0x2e2) = 0xfffd;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  *(undefined2 *)(param_1 + 0xb9) = 0xfffc;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  *(undefined2 *)((int)param_1 + 0x2e6) = 0xffff;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  *(undefined2 *)(param_1 + 0xba) = 0xfffe;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)((int)param_1 + 0x312) = 2;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)(param_1 + 0xc5) = 0xb;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)((int)param_1 + 0x316) = 2;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)(param_1 + 0xc6) = 0xb;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x120))();
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)((int)param_1 + 0x326) = 0xffff;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)(param_1 + 0xca) = 0xfffe;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)((int)param_1 + 0x32a) = 0xfffd;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)(param_1 + 0xcb) = 0xfffc;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)((int)param_1 + 0x32e) = 0xfffb;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)(param_1 + 0xcc) = 0xfffa;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)((int)param_1 + 0x332) = 0xfff9;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)(param_1 + 0xcd) = 0xfff8;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)((int)param_1 + 0x336) = 0xfff7;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)(param_1 + 0xce) = 0xfff6;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)((int)param_1 + 0x33a) = 0xfff5;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)(param_1 + 0xcf) = 0xfff4;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)((int)param_1 + 0x33e) = 0xfff3;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)(param_1 + 0xd0) = 0xfff2;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)((int)param_1 + 0x342) = 0xfff1;
  (*(code *)*(undefined2 *)(iVar3 + 0x118))();
  (*(code *)*(undefined2 *)(iVar3 + 0x11c))();
  *(undefined2 *)(param_1 + 0xd1) = 0xfff0;
  (*(code *)*(undefined2 *)(iVar3 + 0x124))();
  (*(code *)*(undefined2 *)(iVar3 + 0x124))();
  (*(code *)*(undefined2 *)(iVar3 + 0x124))();
  (*(code *)*(undefined2 *)(iVar3 + 0x124))();
  return;
}



// ==== 1008:b674  game_SetControlState ====

/* [game] table at +0x232 (inferred) */

bool __stdcall16far game_SetControlState(TakePlayer *this,int param_2,int param_3)

{
  int slot;
  int iVar1;
  undefined2 uVar2;
  undefined2 *puVar3;
  void **ppvVar4;
  int iVar5;
  int iVar6;
  TakePlayer *pTVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  bool bVar9;
  int local_c;
  int local_8;
  
  uVar8 = (undefined2)((ulong)this >> 0x10);
  pTVar7 = (TakePlayer *)this;
  iVar6 = param_3 * 2;
  if (*(int *)((int)pTVar7->cueList + iVar6 + -0x14e) == param_2) {
    return true;
  }
  *(int *)((int)pTVar7->cueList + iVar6 + -0x14e) = param_2;
  iVar6 = *(int *)((int)pTVar7->cueList + iVar6 + -0x14e);
  ppvVar4 = pTVar7->cacheType1 + (param_3 * 5 + iVar6) * 8 + 0x41;
  do {
    slot = *(int *)ppvVar4;
    if (slot != 0) break;
    ppvVar4 = ppvVar4 + -8;
    iVar6 = iVar6 + -1;
  } while (-1 < iVar6);
  bVar9 = false;
  if (0 < slot) {
    local_c = *(int *)(pTVar7->cacheType1 + (param_3 * 5 + iVar6) * 8 + 0x44);
    if (local_c == 0) {
      puVar3 = (undefined2 *)((int)(void *)this->vtable + 0x5c);
      local_c = (*(code *)*puVar3)();
    }
    bVar9 = local_c != 0;
  }
  if (bVar9 == false) {
    if (0 < slot) {
      take_SetBackgroundAsset(((Game *)pTVar7->owner)->stage,0,slot);
    }
  }
  else {
    iVar5 = param_3 * 5 + iVar6;
    iVar1 = *(int *)(pTVar7->cacheType1 + iVar5 * 8 + 0x42);
    local_8 = *(int *)((int)pTVar7->cacheType1 + iVar5 * 0x20 + 0x10a);
    uVar2 = *(undefined2 *)((int)pTVar7->cacheType1 + iVar5 * 0x20 + 0x106);
    if ((param_3 == 0xb) && (pTVar7->f_0232 == 0)) {
      local_8 = local_8 + (0x1e0 - *(int *)&pTVar7->field_0x4f8);
    }
    take_SetBackgroundAsset(((Game *)pTVar7->owner)->stage,local_c,slot);
    stage_SetSlotParamA(((Game *)pTVar7->owner)->stage,(long)local_8,(long)iVar1,slot);
    stage_SetSlotParamB(((Game *)pTVar7->owner)->stage,uVar2,slot);
    stage_SetSlotParamC(((Game *)pTVar7->owner)->stage,1,
                        *(uint *)((int)pTVar7->cacheType1 + (param_3 * 5 + iVar6) * 0x20 + 0x112),
                        slot);
  }
  iVar6 = param_3 * 5 + iVar6;
  stage_SetSlotParamD(((Game *)pTVar7->owner)->stage,
                      *(undefined2 *)((int)pTVar7->cacheType1 + iVar6 * 0x20 + 0x11e),
                      *(undefined2 *)(pTVar7->cacheType1 + iVar6 * 8 + 0x47),
                      *(undefined2 *)((int)pTVar7->cacheType1 + iVar6 * 0x20 + 0x11a),
                      *(undefined2 *)(pTVar7->cacheType1 + iVar6 * 8 + 0x46),
                      pTVar7->cacheType1[iVar6 * 8 + 0x45],slot);
  return bVar9;
}



// ==== 1008:b86c  res_Lock ====

/* [res] FindResource/LoadResource/LockResource */

int __stdcall16far res_Lock(undefined4 param_1,int param_2,int param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_CS;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  iVar2 = (param_3 * 5 + param_2) * 0x20 + iVar3;
  iVar1 = *(int *)(iVar2 + 0x4be);
  if ((iVar1 == 0) && (*(int *)(iVar2 + 0x4b0) != 0 || *(int *)(iVar2 + 0x4ae) != 0)) {
    uVar6 = *(undefined2 *)(iVar3 + 0x18);
    iVar2 = FINDRESOURCE(unaff_CS,2,0,*(int *)(iVar2 + 0x4ae),0);
    if (iVar2 != 0) {
      uVar5 = *(undefined2 *)(iVar3 + 0x18);
      iVar1 = LOADRESOURCE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar2);
      if (iVar1 != 0) {
        LOCKRESOURCE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar1,uVar5,uVar6);
      }
    }
    *(int *)((param_3 * 5 + param_2) * 0x20 + iVar3 + 0x4be) = iVar1;
  }
  return iVar1;
}



// ==== 1008:b8f8  res_Unlock ====

/* [res]  */

void __stdcall16far res_Unlock(int param_1,undefined2 param_2,int param_3,int param_4)

{
  int iVar1;
  int *piVar2;
  int iVar3;
  undefined4 local_6;
  
  piVar2 = (int *)((param_4 * 5 + param_3) * 0x20 + param_1 + 0x4be);
  local_6 = (int *)CONCAT22(param_2,piVar2);
  iVar1 = *piVar2;
  if (iVar1 != 0) {
    iVar3 = iVar1;
    GLOBALUNLOCK();
    FREERESOURCE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar1,iVar3);
    *local_6 = 0;
  }
  return;
}



// ==== 1008:b940  FUN_1008_b940 ====

void __stdcall16far FUN_1008_b940(undefined4 *param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  int iVar2;
  int local_4;
  
  local_4 = 0;
  do {
    iVar2 = 0;
    do {
      puVar1 = (undefined2 *)((int)*param_1 + 0x60);
      (*(code *)*puVar1)();
      iVar2 = iVar2 + 1;
    } while (iVar2 < 5);
    local_4 = local_4 + 1;
  } while (local_4 < 0x46);
  return;
}



// ==== 1008:b978  FUN_1008_b978 ====

void __stdcall16far FUN_1008_b978(undefined4 param_1)

{
  int iVar1;
  undefined4 *puVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  puVar2 = (undefined4 *)(iVar3 + 0x306e);
  iVar1 = 0x1e;
  do {
    *puVar2 = 0;
    *(undefined2 *)(puVar2 + 1) = 0x14;
    *(undefined2 *)((int)puVar2 + 6) = 0x14;
    *(undefined2 *)(puVar2 + 2) = 0;
    puVar2 = (undefined4 *)((int)puVar2 + 10);
    iVar1 = iVar1 + -1;
  } while (iVar1 != 0);
  *(undefined2 *)(iVar3 + 0x3d8) = 0;
  *(undefined2 *)(iVar3 + 0x3da) = 0;
  *(undefined2 *)(iVar3 + 0x3dc) = 0;
  return;
}



// ==== 1008:b9c0  FUN_1008_b9c0 ====

bool __stdcall16far FUN_1008_b9c0(undefined4 *param_1,undefined2 param_2,int param_3)

{
  undefined2 *puVar1;
  bool bVar2;
  int local_6;
  
  if (*(int *)(param_1 + 0xf6) == param_3) {
    return true;
  }
  *(int *)(param_1 + 0xf6) = param_3;
  bVar2 = false;
  if (*(long *)((int)param_1 + param_3 * 10 + 0x306e) != 0) {
    local_6 = *(int *)((int)param_1 + param_3 * 10 + 0x3076);
    if (local_6 == 0) {
      puVar1 = (undefined2 *)((int)*param_1 + 0x74);
      local_6 = (*(code *)*puVar1)();
    }
    bVar2 = local_6 != 0;
  }
  if (bVar2 != false) {
    take_SetBackgroundAsset((Stage *)*(undefined4 *)((int)param_1[1] + 4),local_6,0x65);
    stage_SetSlotParamA((Stage *)*(undefined4 *)((int)param_1[1] + 4),
                        (long)(*(int *)(param_1 + 0xf7) -
                              *(int *)((int)param_1 + *(int *)(param_1 + 0xf6) * 10 + 0x3074)),
                        (long)(*(int *)((int)param_1 + 0x3da) -
                              *(int *)((int)param_1 + *(int *)(param_1 + 0xf6) * 10 + 0x3072)),0x65)
    ;
    stage_SetSlotParamB((Stage *)*(undefined4 *)((int)param_1[1] + 4),0x7ff8,0x65);
  }
  return bVar2;
}



// ==== 1008:baa8  ui_MoveCursorSprite ====

/* [ui] moves sprite slot 0x65 (the mouse cursor; skipped by anim_TickAllSlots) */

undefined2 __stdcall16far
ui_MoveCursorSprite(int param_1,undefined2 param_2,int param_3,int param_4)

{
  int iVar1;
  
  if ((*(int *)(param_1 + 0x3d8) < 0) || (0x1d < *(int *)(param_1 + 0x3d8))) {
    return 0;
  }
  if ((*(int *)(param_1 + 0x3da) != param_4) || (*(int *)(param_1 + 0x3dc) != param_3)) {
    *(int *)(param_1 + 0x3da) = param_4;
    *(int *)(param_1 + 0x3dc) = param_3;
    iVar1 = *(int *)(param_1 + 0x3d8) * 10 + param_1;
    stage_SetSlotParamA((Stage *)*(undefined4 *)((int)*(undefined4 *)(param_1 + 4) + 4),
                        (long)(param_3 - *(int *)(iVar1 + 0x3074)),
                        (long)(*(int *)(param_1 + 0x3da) - *(int *)(iVar1 + 0x3072)),0x65);
  }
  return 1;
}



// ==== 1008:bb2c  FUN_1008_bb2c ====

int __stdcall16far FUN_1008_bb2c(int param_1,undefined2 param_2,int param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 unaff_CS;
  undefined2 uVar4;
  undefined2 uVar5;
  
  iVar3 = param_1 + param_3 * 10;
  iVar2 = *(int *)(iVar3 + 0x3076);
  if (iVar2 == 0) {
    uVar5 = *(undefined2 *)(param_1 + 0x18);
    iVar1 = FINDRESOURCE(unaff_CS,2,0,*(undefined2 *)(iVar3 + 0x306e),0);
    if (iVar1 != 0) {
      uVar4 = *(undefined2 *)(param_1 + 0x18);
      iVar2 = LOADRESOURCE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar1);
      if (iVar2 != 0) {
        LOCKRESOURCE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar2,uVar4,uVar5);
      }
    }
    *(int *)(iVar3 + 0x3076) = iVar2;
  }
  return iVar2;
}



// ==== 1008:bb9a  FUN_1008_bb9a ====

void __stdcall16far FUN_1008_bb9a(int param_1,undefined2 param_2,int param_3)

{
  int iVar1;
  int *piVar2;
  int iVar3;
  undefined4 local_6;
  
  piVar2 = (int *)(param_3 * 10 + param_1 + 0x3076);
  local_6 = (int *)CONCAT22(param_2,piVar2);
  iVar1 = *piVar2;
  if (iVar1 != 0) {
    iVar3 = iVar1;
    GLOBALUNLOCK();
    FREERESOURCE((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar1,iVar3);
    *local_6 = 0;
  }
  return;
}



// ==== 1008:bbde  FUN_1008_bbde ====

void __stdcall16far FUN_1008_bbde(undefined4 *param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  int iVar2;
  
  iVar2 = 0;
  do {
    puVar1 = (undefined2 *)((int)*param_1 + 0x78);
    (*(code *)*puVar1)();
    iVar2 = iVar2 + 1;
  } while (iVar2 < 0x1e);
  return;
}



// ==== 1008:bc0a  FUN_1008_bc0a ====

undefined2 __stdcall16far
FUN_1008_bc0a(undefined4 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8,
             undefined2 param_9,undefined2 param_10,undefined2 param_11)

{
  undefined2 *puVar1;
  int *piVar2;
  int iVar3;
  undefined2 unaff_SS;
  undefined2 local_4;
  
  iVar3 = 0;
  local_4 = 0;
  piVar2 = (int *)((undefined4 *)param_1 + 0xc9e);
  do {
    if (*piVar2 == 0) {
      *(undefined2 *)((int)(undefined4 *)param_1 + iVar3 * 0x16 + 0x3278) = 1;
      *(undefined2 *)((int)(undefined4 *)param_1 + iVar3 * 0x16 + 0x3276) = param_11;
      *(undefined2 *)((int)(undefined4 *)param_1 + iVar3 * 0x16 + 0x327a) = param_10;
      *(undefined2 *)((int)(undefined4 *)param_1 + iVar3 * 0x16 + 0x3266) = param_9;
      *(undefined2 *)((int)(undefined4 *)param_1 + iVar3 * 0x16 + 0x3268) = param_8;
      *(undefined2 *)((int)(undefined4 *)param_1 + iVar3 * 0x16 + 0x326a) = param_7;
      *(undefined2 *)((int)(undefined4 *)param_1 + iVar3 * 0x16 + 0x326c) = param_6;
      *(undefined2 *)((int)(undefined4 *)param_1 + iVar3 * 0x16 + 0x326e) = param_5;
      *(undefined2 *)((int)(undefined4 *)param_1 + iVar3 * 0x16 + 0x3270) = param_4;
      *(undefined2 *)((int)(undefined4 *)param_1 + iVar3 * 0x16 + 0x3272) = param_3;
      *(undefined2 *)((int)(undefined4 *)param_1 + iVar3 * 0x16 + 0x3274) = param_2;
      local_4 = 1;
      break;
    }
    piVar2 = piVar2 + 0xb;
    iVar3 = iVar3 + 1;
  } while (iVar3 < 0x11);
  puVar1 = (undefined2 *)((int)*param_1 + 0x14);
  (*(code *)*puVar1)();
  return local_4;
}



// ==== 1008:bcbc  FUN_1008_bcbc ====

undefined2 __stdcall16far FUN_1008_bcbc(undefined4 *param_1,int param_2)

{
  undefined4 uVar1;
  undefined2 *puVar2;
  undefined4 *puVar3;
  int *piVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  
  if (param_2 == 0) {
    puVar3 = (undefined4 *)((int)(undefined4 *)param_1 + 0x3266);
    iVar5 = 0x11;
    do {
      *(undefined2 *)puVar3 = 0xffff;
      *(undefined2 *)((int)puVar3 + 2) = 0xffff;
      uVar1 = *puVar3;
      puVar3[3] = uVar1;
      puVar3[2] = uVar1;
      puVar3[1] = uVar1;
      *(undefined2 *)(puVar3 + 4) = 0;
      *(undefined4 *)((int)puVar3 + 0x12) = 0;
      puVar3 = (undefined4 *)((int)puVar3 + 0x16);
      iVar5 = iVar5 + -1;
    } while (iVar5 != 0);
    uVar6 = 1;
  }
  else {
    piVar4 = (int *)((int)(undefined4 *)param_1 + 0x3276);
    iVar5 = 0x11;
    uVar6 = 0;
    do {
      if (*piVar4 == param_2) {
        piVar4[-8] = -1;
        piVar4[-7] = -1;
        uVar1 = *(undefined4 *)(piVar4 + -8);
        *(undefined4 *)(piVar4 + -2) = uVar1;
        *(undefined4 *)(piVar4 + -4) = uVar1;
        *(undefined4 *)(piVar4 + -6) = uVar1;
        *piVar4 = 0;
        (piVar4 + 1)[0] = 0;
        (piVar4 + 1)[1] = 0;
        uVar6 = 1;
      }
      piVar4 = piVar4 + 0xb;
      iVar5 = iVar5 + -1;
    } while (iVar5 != 0);
  }
  puVar2 = (undefined2 *)((int)*param_1 + 0x14);
  (*(code *)*puVar2)();
  return uVar6;
}



// ==== 1008:bd7e  FUN_1008_bd7e ====

undefined2 __stdcall16far FUN_1008_bd7e(undefined4 param_1,int param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_CS;
  int local_18;
  int local_16;
  int local_14;
  int local_12;
  int local_10;
  int local_e;
  int local_c;
  int local_a;
  undefined2 local_4;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  local_4 = 0;
  iVar1 = param_2 * 0x16 + (int)param_1;
  local_18 = *(int *)(iVar1 + 0x3266);
  local_16 = *(int *)(iVar1 + 0x3268);
  local_14 = *(int *)(iVar1 + 0x326a);
  local_12 = *(int *)(iVar1 + 0x326c);
  local_10 = *(int *)(iVar1 + 0x3272);
  local_e = *(int *)(iVar1 + 0x3274);
  local_c = *(int *)(iVar1 + 0x326e);
  local_a = *(int *)(iVar1 + 0x3270);
  if ((((local_12 == local_16) && (local_e == local_a)) && (local_c == local_18)) &&
     (local_14 == local_10)) {
    if (((local_18 < param_3._2_2_) && (param_3._2_2_ < local_10)) &&
       ((local_16 < (int)param_3 && ((int)param_3 < local_e)))) {
      local_4 = 1;
    }
  }
  else {
    DAT_1030_20a8 = CREATEPOLYGONRGN(unaff_CS,0x40001,&local_18);
    uVar2 = DAT_1030_20a8;
    local_4 = PTINREGION((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,param_3);
    DELETEOBJECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,DAT_1030_20a8,uVar2);
  }
  return local_4;
}



// ==== 1008:be5a  ?TEXTPROC@@ZCJIIIJ@Z ====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far _TEXTPROC__ZCJIIIJ_Z(undefined2 param_1,undefined4 param_2,int param_3)

{
  char *unaff_CS;
  undefined2 uVar1;
  
  if (param_3 == 7) {
LAB_1008_be6f:
    uVar1 = DAT_1030_20a0;
    SETACTIVEWINDOW();
    SETFOCUS((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,DAT_1030_20a0,uVar1);
    return;
  }
  if (param_3 == 0xf) {
    if (_DAT_1030_20a2 != 0) {
      if (*(int *)((int)_DAT_1030_20a2 + 0x38) != 0) {
        unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        UPDATEWINDOW();
      }
    }
  }
  else if (param_3 == 0x201) goto LAB_1008_be6f;
  DEFWINDOWPROC(unaff_CS,param_1,param_2);
  return;
}



// ==== 1008:beb8  ui_CreateTextWindow ====

/* [ui] RegisterClass/CreateWindow (TEXTPROC window; inferred) */

void __stdcall16far ui_CreateTextWindow(undefined4 *param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_CS;
  char *unaff_SS;
  char *pcVar4;
  
  DAT_1030_036c = 1;
  if (*(int *)((int)param_1 + 0x36) == 0) {
    uVar3 = 0x42;
    iVar2 = GLOBALALLOC(unaff_CS,15000);
    *(int *)(param_1 + 0xcf7) = iVar2;
    if (iVar2 == 0) {
      DAT_1030_036c = 0;
      return;
    }
    pcVar4 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    GETSTOCKOBJECT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,uVar3);
    if ((DAT_1030_20a6 == 0) && (iVar2 = REGISTERCLASS(), pcVar4 = unaff_SS, iVar2 == 0)) {
      DAT_1030_036c = 0;
      return;
    }
    DAT_1030_20a6 = 1;
    if (*(int *)((int)param_1 + 0x36) == 0) {
      uVar3 = CREATEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0,
                           *(undefined2 *)(param_1 + 6),500,*(undefined2 *)(param_1 + 5),0x96,500,
                           0x32,0,0,0x50c4,0xc884,0x1008,0xc87a,0x1008,pcVar4);
      *(undefined2 *)((int)param_1 + 0x36) = uVar3;
      uVar3 = CREATEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0,
                           *(undefined2 *)(param_1 + 6),499,uVar3,0x8c,0x1e0,0,0,0x804,0x5034,0,
                           0xc890,0x1008);
      *(undefined2 *)(param_1 + 0xe) = uVar3;
      UPDATEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                   *(undefined2 *)((int)param_1 + 0x36));
      *(undefined2 *)((int)param_1 + 0x33e2) = 0;
      puVar1 = (undefined2 *)((int)*param_1 + 0x98);
      (*(code *)*puVar1)();
    }
  }
  return;
}



// ==== 1008:bfec  FUN_1008_bfec ====

void __stdcall16far FUN_1008_bfec(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  char *unaff_CS;
  char *pcVar3;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 0x38) != 0) {
    unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    DESTROYWINDOW();
  }
  *(undefined2 *)(iVar1 + 0x38) = 0;
  pcVar3 = unaff_CS;
  if (*(int *)(iVar1 + 0x36) != 0) {
    pcVar3 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    DESTROYWINDOW(unaff_CS,*(undefined2 *)(iVar1 + 0x36));
  }
  *(undefined2 *)(iVar1 + 0x36) = 0;
  if (*(int *)(iVar1 + 0x33dc) != 0) {
    GLOBALFREE(pcVar3,*(undefined2 *)(iVar1 + 0x33dc));
  }
  *(undefined2 *)(iVar1 + 0x33dc) = 0;
  *(undefined2 *)(iVar1 + 0x33e2) = 0;
  DAT_1030_036c = 0;
  return;
}



// ==== 1008:c052  ui_SetText ====

/* [ui] SetWindowText (inferred) */

undefined2 __stdcall16far ui_SetText(undefined4 param_1,char *param_2)

{
  char *pcVar1;
  char *pcVar2;
  char *pcVar3;
  undefined2 uVar4;
  char *pcVar5;
  uint uVar6;
  int iVar7;
  uint uVar8;
  int iVar9;
  char *pcVar10;
  char *pcVar11;
  char *pcVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined4 uVar15;
  undefined2 uVar16;
  undefined2 uStack_4;
  
  uVar13 = (undefined2)((ulong)param_1 >> 0x10);
  iVar9 = (int)param_1;
  if (((*(int *)(iVar9 + 0x36) != 0) && (*(int *)(iVar9 + 0x33dc) != 0)) && (param_2 != (char *)0x0)
     ) {
    uVar16 = *(undefined2 *)(iVar9 + 0x33dc);
    uVar15 = GLOBALLOCK();
    iVar7 = (int)((ulong)uVar15 >> 0x10);
    *(undefined2 *)(iVar9 + 0x33de) = (int)uVar15;
    *(int *)(iVar9 + 0x33e0) = iVar7;
    if (iVar7 != 0 || *(int *)(iVar9 + 0x33de) != 0) {
      uVar14 = (undefined2)((ulong)param_2 >> 0x10);
      pcVar10 = (char *)param_2;
      uVar6 = 0xffff;
      pcVar5 = pcVar10;
      do {
        if (uVar6 == 0) break;
        uVar6 = uVar6 - 1;
        pcVar1 = pcVar5;
        pcVar5 = pcVar5 + 1;
      } while (*pcVar1 != '\0');
      if ((~uVar6 - 1) + *(int *)(iVar9 + 0x33e2) < 15000) {
        pcVar1 = (char *)*(undefined4 *)(iVar9 + 0x33de);
        uVar4 = *(undefined2 *)(iVar9 + 0x33e0);
        pcVar5 = (char *)pcVar1;
        uVar6 = 0xffff;
        pcVar11 = pcVar10;
        do {
          if (uVar6 == 0) break;
          uVar6 = uVar6 - 1;
          pcVar2 = pcVar11;
          pcVar11 = pcVar11 + 1;
        } while (*pcVar2 != '\0');
        uVar6 = ~uVar6;
        pcVar11 = pcVar11 + -uVar6;
        iVar7 = -1;
        pcVar12 = pcVar5;
        do {
          if (iVar7 == 0) break;
          iVar7 = iVar7 + -1;
          pcVar2 = pcVar12;
          pcVar12 = pcVar12 + 1;
        } while (*pcVar2 != '\0');
        pcVar12 = pcVar12 + -1;
        for (uVar8 = uVar6 >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
          pcVar3 = pcVar12;
          pcVar12 = pcVar12 + 2;
          pcVar2 = pcVar11;
          pcVar11 = pcVar11 + 2;
          *(undefined2 *)pcVar3 = *(undefined2 *)pcVar2;
        }
        for (uVar6 = (uint)((uVar6 & 1) != 0); uVar6 != 0; uVar6 = uVar6 - 1) {
          pcVar3 = pcVar12;
          pcVar12 = pcVar12 + 1;
          pcVar2 = pcVar11;
          pcVar11 = pcVar11 + 1;
          *pcVar3 = *pcVar2;
        }
        uVar6 = 0xffff;
        do {
          if (uVar6 == 0) break;
          uVar6 = uVar6 - 1;
          pcVar2 = pcVar10;
          pcVar10 = pcVar10 + 1;
        } while (*pcVar2 != '\0');
        *(int *)(iVar9 + 0x33e2) = *(int *)(iVar9 + 0x33e2) + (~uVar6 - 1);
        pcVar5 = pcVar5 + *(int *)(iVar9 + 0x33e2);
        uStack_4 = (undefined2)((ulong)pcVar1 >> 0x10);
        pcVar10 = (char *)0xc896;
        uVar6 = 0xffff;
        do {
          if (uVar6 == 0) break;
          uVar6 = uVar6 - 1;
          pcVar1 = pcVar10;
          pcVar10 = pcVar10 + 1;
        } while (*pcVar1 != '\0');
        uVar6 = ~uVar6;
        pcVar10 = pcVar10 + -uVar6;
        iVar7 = -1;
        pcVar11 = pcVar5;
        do {
          if (iVar7 == 0) break;
          iVar7 = iVar7 + -1;
          pcVar1 = pcVar11;
          pcVar11 = pcVar11 + 1;
        } while (*pcVar1 != '\0');
        pcVar11 = pcVar11 + -1;
        for (uVar8 = uVar6 >> 1; uVar8 != 0; uVar8 = uVar8 - 1) {
          pcVar2 = pcVar11;
          pcVar11 = pcVar11 + 2;
          pcVar1 = pcVar10;
          pcVar10 = pcVar10 + 2;
          *(undefined2 *)pcVar2 = *(undefined2 *)pcVar1;
        }
        for (uVar6 = (uint)((uVar6 & 1) != 0); uVar6 != 0; uVar6 = uVar6 - 1) {
          pcVar2 = pcVar11;
          pcVar11 = pcVar11 + 1;
          pcVar1 = pcVar10;
          pcVar10 = pcVar10 + 1;
          *pcVar2 = *pcVar1;
        }
        *(int *)(iVar9 + 0x33e2) = *(int *)(iVar9 + 0x33e2) + 2;
        pcVar5[2] = '\0';
        SETWINDOWTEXT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                      *(undefined4 *)(iVar9 + 0x33de),*(undefined2 *)(iVar9 + 0x38),uVar16);
        GLOBALUNLOCK((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                     *(undefined2 *)(iVar9 + 0x33dc));
        UPDATEWINDOW((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                     *(undefined2 *)(iVar9 + 0x38));
        return 1;
      }
    }
  }
  return 0;
}



// ==== 1008:c186  FUN_1008_c186 ====

undefined2 __stdcall16far FUN_1008_c186(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  undefined2 uVar5;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if ((*(int *)(iVar2 + 0x36) != 0) && (*(int *)(iVar2 + 0x33dc) != 0)) {
    uVar5 = *(undefined2 *)(iVar2 + 0x33dc);
    uVar4 = GLOBALLOCK();
    iVar1 = (int)((ulong)uVar4 >> 0x10);
    *(undefined2 *)(iVar2 + 0x33de) = (int)uVar4;
    *(int *)(iVar2 + 0x33e0) = iVar1;
    if (iVar1 != 0 || *(int *)(iVar2 + 0x33de) != 0) {
      *(undefined1 *)*(undefined4 *)(iVar2 + 0x33de) = 0;
      *(undefined2 *)(iVar2 + 0x33e2) = 0;
      SETWINDOWTEXT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0xc89a,0x1008,
                    *(undefined2 *)(iVar2 + 0x38),uVar5);
      GLOBALUNLOCK((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,
                   *(undefined2 *)(iVar2 + 0x33dc));
      return 1;
    }
  }
  return 0;
}



// ==== 1008:c1fe  game_UpdateDebugTitle ====

/* [game] debug flag DAT_1030_0272; shows current node name (inferred) */

undefined2 __stdcall16far game_UpdateDebugTitle(TakePlayer *this)

{
  byte *pbVar1;
  char *pcVar2;
  byte *pbVar3;
  char *pcVar4;
  undefined2 *puVar5;
  Game *pGVar6;
  int iVar7;
  uint uVar8;
  char *pcVar9;
  uint uVar10;
  undefined2 uVar11;
  void *pvVar12;
  byte *pbVar13;
  byte *pbVar14;
  char *pcVar15;
  char *pcVar16;
  undefined2 uVar17;
  bool bVar18;
  bool bVar19;
  char *pcVar20;
  undefined4 uVar21;
  TakePlayer *pTVar22;
  TakePlayer *pTVar23;
  TakePlayer *pTVar24;
  
  uVar17 = (undefined2)((ulong)this >> 0x10);
  puVar5 = (undefined2 *)((int)(void *)this->vtable + 0x1c);
  (*(code *)*puVar5)();
  if (DAT_1030_0272 != 0) {
    pGVar6 = ((TakePlayer *)this)->owner;
    pcVar20 = (char *)vetnode_GetName((VetNode *)((Game *)pGVar6)->vm);
    uVar11 = (undefined2)((ulong)pcVar20 >> 0x10);
    pcVar15 = (char *)pcVar20;
    if (DAT_1030_036c != 0) {
      pbVar13 = (byte *)&DAT_1030_036e;
      uVar8 = 0xffff;
      iVar7 = 0;
      pcVar16 = pcVar15;
      do {
        if (uVar8 == 0) break;
        uVar8 = uVar8 - 1;
        pcVar2 = pcVar16;
        pcVar16 = pcVar16 + 1;
      } while (*pcVar2 != '\0');
      pcVar9 = (char *)~uVar8;
      bVar18 = pcVar16 < pcVar9;
      pbVar14 = (byte *)(pcVar16 + -(int)pcVar9);
      bVar19 = pbVar14 == (byte *)0x0;
      do {
        if (pcVar9 == (char *)0x0) break;
        pcVar9 = pcVar9 + -1;
        pbVar3 = pbVar14;
        pbVar14 = pbVar14 + 1;
        pbVar1 = pbVar13;
        pbVar13 = pbVar13 + 1;
        bVar18 = *pbVar1 < *pbVar3;
        bVar19 = *pbVar1 == *pbVar3;
      } while (bVar19);
      if (!bVar19) {
        iVar7 = (1 - (uint)bVar18) - (uint)(bVar18 != 0);
      }
      if (iVar7 == 0) {
        return 1;
      }
    }
    uVar8 = 0xffff;
    do {
      if (uVar8 == 0) break;
      uVar8 = uVar8 - 1;
      pcVar2 = pcVar15;
      pcVar15 = pcVar15 + 1;
    } while (*pcVar2 != '\0');
    uVar8 = ~uVar8;
    pcVar15 = pcVar15 + -uVar8;
    pcVar16 = (char *)&DAT_1030_036e;
    for (uVar10 = uVar8 >> 1; uVar10 != 0; uVar10 = uVar10 - 1) {
      pcVar4 = pcVar16;
      pcVar16 = pcVar16 + 2;
      pcVar2 = pcVar15;
      pcVar15 = pcVar15 + 2;
      *(undefined2 *)pcVar4 = *(undefined2 *)pcVar2;
    }
    for (uVar8 = (uint)((uVar8 & 1) != 0); uVar8 != 0; uVar8 = uVar8 - 1) {
      pcVar4 = pcVar16;
      pcVar16 = pcVar16 + 1;
      pcVar2 = pcVar15;
      pcVar15 = pcVar15 + 1;
      *pcVar4 = *pcVar2;
    }
    pvVar12 = (void *)this->vtable;
    (*(code *)*(undefined2 *)((int)pvVar12 + 0x8c))();
    pTVar24 = this;
    (*(code *)*(undefined2 *)((int)pvVar12 + 0x88))();
    pTVar23 = this;
    (*(code *)*(undefined2 *)((int)pvVar12 + 0x98))();
    pTVar22 = this;
    (*(code *)*(undefined2 *)((int)pvVar12 + 0x94))();
    pGVar6 = ((TakePlayer *)this)->owner;
    uVar21 = vetnode_GetString1((VetNode *)((Game *)pGVar6)->vm);
    (*(code *)*(undefined2 *)((int)pvVar12 + 0x94))
              (0x1010,this,uVar21,pTVar22,pcVar20,pTVar23,pTVar24);
  }
  return 1;
}



// ==== 1008:c2d6  FUN_1008_c2d6 ====

undefined2 __stdcall16far FUN_1008_c2d6(undefined4 *param_1)

{
  char *pcVar1;
  undefined4 uVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  undefined4 *puVar6;
  undefined2 unaff_SI;
  char *pcVar7;
  char *pcVar8;
  undefined2 uVar9;
  char *pcVar10;
  undefined4 *puVar11;
  undefined2 uVar12;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined4 *)param_1;
  *(undefined2 *)(puVar6 + 0x125) = 1;
  pcVar10 = (char *)vetnode_GetName((VetNode *)*(undefined4 *)((int)puVar6[1] + 0x20));
  uVar12 = (undefined2)((ulong)pcVar10 >> 0x10);
  pcVar7 = (char *)pcVar10;
  if ((pcVar10 != (char *)0x0) && (*pcVar10 != '\0')) {
    uVar4 = 0xffff;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      pcVar10 = pcVar7;
      pcVar7 = pcVar7 + 1;
    } while (*pcVar10 != '\0');
    uVar4 = ~uVar4;
    pcVar7 = pcVar7 + -uVar4;
    pcVar8 = (char *)&DAT_1030_036e;
    for (uVar5 = uVar4 >> 1; uVar5 != 0; uVar5 = uVar5 - 1) {
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 2;
      pcVar10 = pcVar7;
      pcVar7 = pcVar7 + 2;
      *(undefined2 *)pcVar1 = *(undefined2 *)pcVar10;
    }
    for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 1;
      pcVar10 = pcVar7;
      pcVar7 = pcVar7 + 1;
      *pcVar1 = *pcVar10;
    }
  }
  uVar2 = *(undefined4 *)((int)puVar6[1] + 0x20);
  pcVar10 = (char *)FUN_1010_e8c6((int)uVar2,(int)((ulong)uVar2 >> 0x10));
  uVar12 = (undefined2)((ulong)pcVar10 >> 0x10);
  pcVar7 = (char *)pcVar10;
  if ((pcVar10 != (char *)0x0) && (*pcVar10 != '\0')) {
    uVar4 = 0xffff;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      pcVar10 = pcVar7;
      pcVar7 = pcVar7 + 1;
    } while (*pcVar10 != '\0');
    uVar4 = ~uVar4;
    pcVar7 = pcVar7 + -uVar4;
    pcVar8 = (char *)&DAT_1030_03be;
    for (uVar5 = uVar4 >> 1; uVar5 != 0; uVar5 = uVar5 - 1) {
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 2;
      pcVar10 = pcVar7;
      pcVar7 = pcVar7 + 2;
      *(undefined2 *)pcVar1 = *(undefined2 *)pcVar10;
    }
    for (uVar4 = (uint)((uVar4 & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 1;
      pcVar10 = pcVar7;
      pcVar7 = pcVar7 + 1;
      *pcVar1 = *pcVar10;
    }
  }
  iVar3 = _fstricmp();
  if (iVar3 == 0) {
    if (*(int *)((int)puVar6 + 0x52) != 0) {
      wave_Stop((WavePlayer *)*(undefined4 *)((int)puVar6[1] + 0x1c));
      game_Pause((Game *)puVar6[1],unaff_SI);
      POSTMESSAGE();
      return 1;
    }
    *(undefined2 *)((int)puVar6 + 0x16) = 0;
    *(undefined2 *)((int)puVar6 + 0x52) = 1;
  }
  uVar12 = 0;
  iVar3 = (int)*param_1;
  (*(code *)*(undefined2 *)(iVar3 + 0x1c))();
  puVar11 = param_1;
  (*(code *)*(undefined2 *)(iVar3 + 0x90))();
  (*(code *)*(undefined2 *)(iVar3 + 0x84))(0x1000,param_1,puVar11,puVar6,uVar9,uVar12);
  return 1;
}



// ==== 1008:c3fc  FUN_1008_c3fc ====

undefined4 __stdcall16far FUN_1008_c3fc(undefined2 param_1,undefined2 param_2,byte param_3)

{
  FUN_1008_6ca2(param_1,param_2);
  if ((param_3 & 1) != 0) {
    operator_delete(param_1,param_2);
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1008:c9c8  app_ParseSettingsStream ====

/* [app]  */

undefined4 __stdcall16far
app_ParseSettingsStream
          (int param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  int extraout_DX;
  int iVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  
  lib_ios_1000_24ca(param_1,param_2,1);
  *(undefined2 *)(param_1 + 0x186) = 1;
  *(undefined2 *)(param_1 + 0x28) = 0;
  *(undefined4 *)(param_1 + 0x2a) = 0;
  *(undefined4 *)(param_1 + 0x2e) = 0;
  *(undefined4 *)(param_1 + 0x32) = 0;
  *(undefined2 *)(param_1 + 0x36) = 1;
  *(undefined1 *)(param_1 + 0x5d) = 0;
  *(undefined1 *)(param_1 + 0x5c) = 1;
  *(undefined1 *)(param_1 + 0x17e) = 0;
  *(undefined4 *)(param_1 + 0x14c) = param_5;
  *(undefined4 *)(param_1 + 0x150) = param_4;
  *(undefined4 *)(param_1 + 0x154) = param_3;
  *(undefined2 *)(param_1 + 0x180) = 0;
  *(undefined1 *)(param_1 + 0x184) = 2;
  iVar3 = extraout_DX;
  puVar2 = (undefined2 *)operator_new();
  if (iVar3 == 0 && puVar2 == (undefined2 *)0x0) {
    *(undefined4 *)(param_1 + 0x158) = 0;
  }
  else {
    *puVar2 = 0x2d12;
    puVar2[1] = 0x1010;
    *puVar2 = 0x2d16;
    puVar2[1] = 0x1010;
    *(undefined2 *)(param_1 + 0x158) = puVar2;
    *(int *)(param_1 + 0x15a) = iVar3;
  }
  if (*(long *)(param_1 + 0x158) != 0) {
    uVar5 = (undefined2)((ulong)*(undefined4 *)(param_1 + 0x158) >> 0x10);
    iVar3 = (int)*(undefined4 *)(param_1 + 0x158);
    *(int *)(iVar3 + 4) = param_1;
    *(undefined2 *)(iVar3 + 6) = param_2;
    ini_ReadValueA(*(undefined4 *)((int)*(undefined4 *)(param_1 + 0x14c) + 0x20),0xb8d6,0x1010,
                   *(undefined4 *)(param_1 + 0x158));
    ini_ReadValueB(*(undefined4 *)((int)*(undefined4 *)(param_1 + 0x14c) + 0x20),0xb8ee,0x1010,
                   *(undefined4 *)(param_1 + 0x158));
    ini_ReadValueC(*(undefined4 *)((int)*(undefined4 *)(param_1 + 0x14c) + 0x20),0xb928,0x1010,
                   *(undefined4 *)(param_1 + 0x158));
    ini_ReadValueD(*(undefined4 *)((int)*(undefined4 *)(param_1 + 0x14c) + 0x20),0xb996,0x1010,
                   *(undefined4 *)(param_1 + 0x158));
    ini_ReadValueE(*(undefined4 *)((int)*(undefined4 *)(param_1 + 0x14c) + 0x20),0xb9e6,0x1010,
                   *(undefined4 *)(param_1 + 0x158));
  }
  puVar4 = (undefined4 *)(param_1 + 0x6c);
  iVar3 = 0x10;
  do {
    *puVar4 = 0x10002;
    *(undefined2 *)(puVar4 + 1) = 0;
    *(undefined4 *)((int)puVar4 + 6) = 0;
    *(undefined4 *)((int)puVar4 + 10) = 0;
    puVar4 = (undefined4 *)((int)puVar4 + 0xe);
    iVar3 = iVar3 + -1;
  } while (iVar3 != 0);
  puVar2 = (undefined2 *)(param_1 + 0x38);
  for (iVar3 = 0xf; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar1 = puVar2;
    puVar2 = puVar2 + 1;
    *puVar1 = 0;
  }
  return CONCAT22(param_2,param_1);
}



// ==== 1008:cb80  app_CloseLogStream ====

/* [app] deletes ofstream at +0x158 */

void __stdcall16far app_CloseLogStream(undefined4 param_1)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 uVar3;
  undefined4 local_a;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(long *)(iVar2 + 0x158) != 0) {
    if (*(int *)(iVar2 + 0x15a) != 0 || (undefined4 *)*(int *)(iVar2 + 0x158) != (undefined4 *)0x0)
    {
      puVar1 = (undefined2 *)(undefined2 *)*(undefined4 *)*(int *)(iVar2 + 0x158);
      (*(code *)*puVar1)();
    }
  }
  local_a = CONCAT22(uVar3,iVar2 + 6);
  ofstream_vbase_dtor(iVar2 + 6,uVar3);
  ios_dtor(local_a);
  return;
}



// ==== 1008:cbd8  RegisterVepBuiltins ====

/* [vet] registers the 22 VEP built-in functions with vet_RegisterBuiltin */

bool __stdcall16far RegisterVepBuiltins(TakePlayer *this,undefined2 param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  bool bVar22;
  
  bVar22 = false;
  if (((TakePlayer *)this)->builtinCtx != (void *)0x0) {
    iVar1 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010ba3a,
                                (int)(void *)((TakePlayer *)this)->builtinCtx,
                                (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),"BUSY");
    iVar2 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010ba64,
                                (int)(void *)((TakePlayer *)this)->builtinCtx,
                                (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),"CONTROL");
    iVar3 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010bacc,
                                (int)(void *)((TakePlayer *)this)->builtinCtx,
                                (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),"HOTSPOT");
    iVar4 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010bb34,
                                (int)(void *)((TakePlayer *)this)->builtinCtx,
                                (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),
                                "INIT_IZZY_GAME");
    iVar5 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010bf1c,
                                (int)(void *)((TakePlayer *)this)->builtinCtx,
                                (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),
                                "PLAYER_NAME_OK");
    iVar6 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010bf48,
                                (int)(void *)((TakePlayer *)this)->builtinCtx,
                                (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),
                                "HIDE_EASTER_EGGS");
    iVar7 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010c3a8,
                                (int)(void *)((TakePlayer *)this)->builtinCtx,
                                (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),
                                "SET_CONTROL_PANEL");
    iVar8 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010c460,
                                (int)(void *)((TakePlayer *)this)->builtinCtx,
                                (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),
                                "SET_CONTROLS");
    iVar9 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010c4bc,
                                (int)(void *)((TakePlayer *)this)->builtinCtx,
                                (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),
                                "SET_DEFAULT_CONTROLS");
    iVar10 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010c518,
                                 (int)(void *)((TakePlayer *)this)->builtinCtx,
                                 (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),
                                 "SET_HOTSPOTS");
    iVar11 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010c556,
                                 (int)(void *)((TakePlayer *)this)->builtinCtx,
                                 (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),
                                 "SHOW_MESSAGE");
    iVar12 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010c578,
                                 (int)(void *)((TakePlayer *)this)->builtinCtx,
                                 (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),"SETS_READY"
                                );
    iVar13 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010c5ec,
                                 (int)(void *)((TakePlayer *)this)->builtinCtx,
                                 (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),"FUSE_SETS")
    ;
    iVar14 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010c742,
                                 (int)(void *)((TakePlayer *)this)->builtinCtx,
                                 (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),"HAS_MEDALS"
                                );
    iVar15 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010c86e,
                                 (int)(void *)((TakePlayer *)this)->builtinCtx,
                                 (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),
                                 "CAN_COMPETE");
    iVar16 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010c91a,
                                 (int)(void *)((TakePlayer *)this)->builtinCtx,
                                 (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),
                                 "MEDAL_TO_WIN");
    iVar17 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010ca52,
                                 (int)(void *)((TakePlayer *)this)->builtinCtx,
                                 (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),
                                 "MEDAL_TO_LOSE");
    iVar18 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010cb88,
                                 (int)(void *)((TakePlayer *)this)->builtinCtx,
                                 (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),"NEXT_MEDAL"
                                );
    iVar19 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010cc6a,
                                 (int)(void *)((TakePlayer *)this)->builtinCtx,
                                 (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),
                                 "NEXT_COMPETITION");
    iVar20 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010cd82,
                                 (int)(void *)((TakePlayer *)this)->builtinCtx,
                                 (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),
                                 "PLAYED_INTRO");
    iVar21 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010cd98,
                                 (int)(void *)((TakePlayer *)this)->builtinCtx,
                                 (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),
                                 "SAVE_GAME_OK");
    bVar22 = iVar21 != 0 &&
             (iVar20 != 0 &&
             (iVar19 != 0 &&
             (iVar18 != 0 &&
             (iVar17 != 0 &&
             (iVar16 != 0 &&
             (iVar15 != 0 &&
             (iVar14 != 0 &&
             (iVar13 != 0 &&
             (iVar12 != 0 &&
             (iVar11 != 0 &&
             (iVar10 != 0 &&
             (iVar9 != 0 &&
             (iVar8 != 0 &&
             (iVar7 != 0 &&
             (iVar6 != 0 &&
             (iVar5 != 0 && (iVar4 != 0 && (iVar3 != 0 && (iVar2 != 0 && iVar1 != 0)))))))))))))))))
             ));
    iVar1 = vet_RegisterBuiltin(((Game *)((TakePlayer *)this)->engine)->vm,0x1010cdc4,
                                (int)(void *)((TakePlayer *)this)->builtinCtx,
                                (int)((ulong)((TakePlayer *)this)->builtinCtx >> 0x10),"RND");
    if (iVar1 == 0) {
      bVar22 = false;
    }
  }
  return bVar22;
}



// ==== 1008:cf94  take_OpenTakeFile ====

/* [take] tries .tke then .tkz */

undefined2 __stdcall16far take_OpenTakeFile(undefined4 param_1,char *param_2)

{
  char *pcVar1;
  bool bVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  int in_DX;
  int extraout_DX;
  char *pcVar6;
  char *pcVar7;
  undefined2 uVar8;
  
  bVar2 = false;
  if (DAT_1030_0274 == 0) {
    return 1;
  }
  pcVar7 = (char *)param_2;
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = _fstrrchr(pcVar7,uVar8,0x2e);
  if ((in_DX != 0 || iVar3 != 0) &&
     ((iVar4 = _fstricmp(iVar3,in_DX,0x27c8,0x1010), iVar4 == 0 ||
      (iVar3 = _fstricmp(iVar3,in_DX,0x27ce,0x1010), iVar3 == 0)))) {
    bVar2 = true;
  }
  iVar3 = GETDC(0x1000,*(undefined2 *)((int)param_1 + 0x28));
  if (iVar3 != 0) {
    iVar4 = GETSYSTEMMETRICS((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,1);
    uVar5 = 0xffff;
    pcVar6 = pcVar7;
    do {
      if (uVar5 == 0) break;
      uVar5 = uVar5 - 1;
      pcVar1 = pcVar6;
      pcVar6 = pcVar6 + 1;
    } while (*pcVar1 != '\0');
    GETTEXTEXTENT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,~uVar5 - 1,pcVar7,uVar8);
    iVar4 = -(extraout_DX - iVar4);
    if (bVar2) {
      iVar4 = iVar4 - extraout_DX;
    }
    SETBKCOLOR((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0,0);
    SETTEXTCOLOR((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,0xffff,0xff);
    uVar5 = 0xffff;
    pcVar6 = pcVar7;
    do {
      if (uVar5 == 0) break;
      uVar5 = uVar5 - 1;
      pcVar1 = pcVar6;
      pcVar6 = pcVar6 + 1;
    } while (*pcVar1 != '\0');
    TEXTOUT((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,~uVar5 - 1,pcVar7,uVar8,iVar4,0
           );
    RELEASEDC((char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8,iVar3);
  }
  return 1;
}



// ==== 1008:d080  take_SetChannelFlag ====

/* [take] +0x184 */

void __stdcall16far take_SetChannelFlag(TakePlayer *this,byte param_2)

{
  ((TakePlayer *)this)->channelFlag = param_2;
  return;
}



// ==== 1008:d092  take_GetChannelFlag ====

/* [take] +0x184 */

byte __stdcall16far take_GetChannelFlag(TakePlayer *this)

{
  return ((TakePlayer *)this)->channelFlag;
}



// ==== 1008:d0a2  game_ReloadVep ====

/* [game] vet_LoadOrCompile + vet_Resume + RegisterVepBuiltins (used by debug dialogs) */

undefined2 __stdcall16far game_ReloadVep(TakePlayer *this,char *param_2,char *param_3)

{
  undefined2 unaff_SI;
  undefined2 in_stack_0000000a;
  
  vet_LoadOrCompile(((Game *)((TakePlayer *)this)->engine)->vm,0,_param_2);
  vet_NewGame(((Game *)((TakePlayer *)this)->engine)->vm,unaff_SI);
  RegisterVepBuiltins(this,unaff_SI);
  return 1;
}



// ==== 1008:d0e8  take_TokenClass ====

/* [take] maps TAKE token byte to class 3/4/5/7 */

undefined1 __stdcall16far take_TokenClass(undefined2 param_1,undefined2 param_2,byte param_3)

{
  if ((((param_3 < 0x81) || (0x89 < param_3)) && (param_3 != 0x8a)) &&
     ((param_3 != 0x8b && (param_3 != 0x8d)))) {
    if ((param_3 == 0x91) || (param_3 == 0x92)) {
      return 4;
    }
    if (param_3 == 0x9a) {
      return 5;
    }
    if (param_3 != 0x9c) {
      if (param_3 == 0x90) {
        return 7;
      }
      if (param_3 == 0xfe) {
        return 1;
      }
      return 0;
    }
  }
  return 3;
}



// ==== 1008:d152  take_ReadByteArgs ====

/* [take] reads two byte arguments (inferred) */

undefined4 __stdcall16far take_ReadByteArgs(TakePlayer *this,undefined2 param_2)

{
  void **ppvVar1;
  int *piVar2;
  int iVar3;
  undefined1 uVar4;
  undefined1 uVar5;
  undefined1 uVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  
                    /* WARNING: Load size is inaccurate */
  puVar7 = ((TakePlayer *)this)->readPtr;
  uVar8 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar3 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar3 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  uVar4 = *puVar7;
                    /* WARNING: Load size is inaccurate */
  puVar7 = ((TakePlayer *)this)->readPtr;
  uVar8 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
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
  uVar8 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar3 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar3 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  uVar6 = *puVar7;
                    /* WARNING: Load size is inaccurate */
  puVar7 = ((TakePlayer *)this)->readPtr;
  uVar8 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar3 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar3 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  return CONCAT22(CONCAT11(*puVar7,uVar6),CONCAT11(uVar5,uVar4));
}



// ==== 1008:d200  take_ReadString ====

/* [take] reads 0x9A..0x9B string token */

undefined2 __stdcall16far take_ReadString(TakePlayer *this,undefined2 *param_2,undefined2 *param_3)

{
  void **ppvVar1;
  int *piVar2;
  int iVar3;
  undefined1 uVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  undefined2 in_stack_0000000a;
  
                    /* WARNING: Load size is inaccurate */
  puVar5 = ((TakePlayer *)this)->readPtr;
  uVar6 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar3 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar3 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  uVar4 = *puVar5;
                    /* WARNING: Load size is inaccurate */
  puVar5 = ((TakePlayer *)this)->readPtr;
  uVar6 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar3 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar3 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  *_param_2 = CONCAT11(*puVar5,uVar4);
  return 1;
}



// ==== 1008:d25a  take_ParseVepExpr ====

/* [take] A0 argument: inline VEP expression ("Invalid vep expression") */

undefined2 __stdcall16far take_ParseVepExpr(TakePlayer *this,int *param_2)

{
  void **ppvVar1;
  int *piVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  char *pcVar5;
  int iVar6;
  TakePlayer *pTVar7;
  char *pcVar8;
  undefined2 *puVar9;
  int iVar10;
  undefined2 uVar11;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  char local_36 [40];
  char local_e;
  undefined2 local_d [3];
  char local_7 [2];
  char local_5;
  undefined2 local_4;
  
  local_e = '\0';
  puVar9 = local_d;
  for (iVar6 = 3; iVar6 != 0; iVar6 = iVar6 + -1) {
    puVar3 = puVar9;
    puVar9 = puVar9 + 1;
    *puVar3 = 0;
  }
  *(undefined1 *)puVar9 = 0;
  local_4 = 0;
  uVar11 = (undefined2)((ulong)this >> 0x10);
  pTVar7 = (TakePlayer *)this;
                    /* WARNING: Load size is inaccurate */
  pcVar8 = pTVar7->readPtr;
  uVar4 = *(undefined2 *)((int)&pTVar7->readPtr + 2);
  ppvVar1 = &pTVar7->readPtr;
  iVar6 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar6 == -1) {
    piVar2 = (int *)((int)&pTVar7->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  local_5 = *pcVar8;
  if (local_5 == -99) {
    iVar6 = 0;
  }
  else {
    pcVar8 = local_36;
    iVar6 = 0;
    do {
      if (local_5 == '+') break;
      *pcVar8 = local_5;
      pcVar8 = pcVar8 + 1;
      iVar6 = iVar6 + 1;
                    /* WARNING: Load size is inaccurate */
      pcVar5 = pTVar7->readPtr;
      uVar4 = *(undefined2 *)((int)&pTVar7->readPtr + 2);
      ppvVar1 = &pTVar7->readPtr;
      iVar10 = *(int *)ppvVar1;
      *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
      if (iVar10 == -1) {
        piVar2 = (int *)((int)&pTVar7->readPtr + 2);
        *piVar2 = *piVar2 + 0x6c;
      }
      local_5 = *pcVar5;
    } while (local_5 != -99);
  }
  local_36[iVar6] = '\0';
  if (local_5 == '+') {
    iVar10 = 0;
                    /* WARNING: Load size is inaccurate */
    pcVar8 = pTVar7->readPtr;
    uVar4 = *(undefined2 *)((int)&pTVar7->readPtr + 2);
    ppvVar1 = &pTVar7->readPtr;
    iVar6 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar6 == -1) {
      piVar2 = (int *)((int)&pTVar7->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    local_5 = *pcVar8;
    if (local_5 != -99) {
      pcVar8 = &local_e;
      do {
        if (local_7 <= pcVar8) break;
        *pcVar8 = local_5;
        pcVar8 = pcVar8 + 1;
        iVar10 = iVar10 + 1;
                    /* WARNING: Load size is inaccurate */
        pcVar5 = pTVar7->readPtr;
        uVar4 = *(undefined2 *)((int)&pTVar7->readPtr + 2);
        ppvVar1 = &pTVar7->readPtr;
        iVar6 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar6 == -1) {
          piVar2 = (int *)((int)&pTVar7->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        local_5 = *pcVar5;
      } while (local_5 != -99);
    }
    local_36[iVar10 + 0x28] = '\0';
    if (local_5 != -99) {
      if (DAT_1030_0274 != 0) {
        MESSAGEBOX(unaff_CS,0x2010,0,0,0x27d4,0x1010);
      }
      return 0;
    }
  }
  iVar6 = lib_crt_1000_3848(&local_e);
  iVar10 = take_CompileVepExpr((TakePlayer *)((Game *)pTVar7->engine)->vm);
  *param_2 = iVar6 + iVar10;
  return 1;
}



// ==== 1008:d3aa  LoadAudioCmnd ====

/* WARNING: Removing unreachable block (ram,0x1008d7da) */
/* WARNING: Removing unreachable block (ram,0x1008d7f1) */
/* [take] original name (error strings); TAKE opcode A1 = MIDI music */

undefined2 __stdcall16far LoadAudioCmnd(TakePlayer *this,undefined2 param_2)

{
  void **ppvVar1;
  int *piVar2;
  uint uVar3;
  short *psVar4;
  undefined1 uVar5;
  char cVar6;
  byte *pbVar7;
  char *pcVar8;
  undefined1 *puVar9;
  bool bVar10;
  int iVar11;
  undefined2 unaff_SI;
  uint uVar12;
  short *psVar13;
  char *unaff_CS;
  undefined2 unaff_SS;
  undefined4 uVar14;
  undefined2 uVar15;
  uint local_10;
  uint local_c;
  int local_8;
  undefined2 local_6;
  byte local_4;
  byte local_3;
  
  local_8 = 0;
  psVar13 = &((TakePlayer *)this)->arg1;
  for (iVar11 = 6; iVar11 != 0; iVar11 = iVar11 + -1) {
    psVar4 = psVar13;
    psVar13 = psVar13 + 2;
    psVar4[0] = 0;
    psVar4[1] = 0;
  }
                    /* WARNING: Load size is inaccurate */
  pbVar7 = ((TakePlayer *)this)->readPtr;
  uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar11 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar11 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  local_3 = *pbVar7;
  do {
    if (local_3 == 0xfe) {
      return 1;
    }
    if (local_3 == 0xff) {
LAB_1008_d420:
      bVar10 = true;
    }
    else {
      unaff_CS = (char *)0x1000;
      uVar14 = __aFahdiff((void *)((TakePlayer *)this)->readPtr,
                          (int)((ulong)((TakePlayer *)this)->readPtr >> 0x10),
                          *(undefined4 *)&((TakePlayer *)this)->f_002a);
      uVar12 = (uint)((ulong)uVar14 >> 0x10);
      if (((uint)((TakePlayer *)this)->f_0034 < uVar12) ||
         (((uint)((TakePlayer *)this)->f_0034 <= uVar12 &&
          ((uint)((TakePlayer *)this)->f_0032 <= (uint)uVar14)))) goto LAB_1008_d420;
      bVar10 = false;
    }
    if (bVar10) {
      if (DAT_1030_0274 != 0) {
        MESSAGEBOX(unaff_CS,0x2010,0,0,0x280e);
      }
      return 0;
    }
    if ((((local_3 < 0x81) || (0x89 < local_3)) && (local_3 != 0x8a)) &&
       ((local_3 != 0x8b && (local_3 != 0x8d)))) {
      if ((local_3 == 0x91) || (local_3 == 0x92)) {
        local_4 = '\x04';
      }
      else if (local_3 == 0x9a) {
        local_4 = '\x05';
      }
      else {
        if (local_3 == 0x9c) goto LAB_1008_d435;
        if (local_3 == 0x90) {
          local_4 = '\a';
        }
        else {
          local_4 = local_3 == 0xfe;
        }
      }
    }
    else {
LAB_1008_d435:
      local_4 = '\x03';
    }
    if (local_4 == '\x03') {
      if (local_8 == 0) {
        if ((0x80 < local_3) && (local_3 < 0x8a)) {
          local_10 = local_3 - 0x80;
        }
        if (local_3 == 0x8a) {
                    /* WARNING: Load size is inaccurate */
          pbVar7 = ((TakePlayer *)this)->readPtr;
          uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar11 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar11 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_10 = (uint)*pbVar7;
        }
        if (local_3 == 0x8b) {
                    /* WARNING: Load size is inaccurate */
          pcVar8 = ((TakePlayer *)this)->readPtr;
          uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar11 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar11 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_4 = *pcVar8;
                    /* WARNING: Load size is inaccurate */
          puVar9 = ((TakePlayer *)this)->readPtr;
          uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar11 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar11 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_10 = CONCAT11(*puVar9,local_4);
        }
        if (local_3 == 0x8d) {
          unaff_CS = (char *)0x1008;
          local_10 = take_ReadByteArgs(this,unaff_SI);
        }
        if (local_3 == 0x9c) {
          unaff_CS = (char *)0x1008;
          take_ParseVepExpr(this,(int *)CONCAT22(unaff_SS,&local_6));
          local_10 = local_6;
        }
        ((TakePlayer *)this)->arg1 = local_10;
      }
      if (local_8 == 1) {
        if ((0x80 < local_3) && (local_3 < 0x8a)) {
          local_10 = local_3 - 0x80;
        }
        if (local_3 == 0x8a) {
                    /* WARNING: Load size is inaccurate */
          pbVar7 = ((TakePlayer *)this)->readPtr;
          uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar11 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar11 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_10 = (uint)*pbVar7;
        }
        if (local_3 == 0x8b) {
                    /* WARNING: Load size is inaccurate */
          pcVar8 = ((TakePlayer *)this)->readPtr;
          uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar11 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar11 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_4 = *pcVar8;
                    /* WARNING: Load size is inaccurate */
          puVar9 = ((TakePlayer *)this)->readPtr;
          uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar11 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar11 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_10 = CONCAT11(*puVar9,local_4);
        }
        if (local_3 == 0x8d) {
          unaff_CS = (char *)0x1008;
          local_10 = take_ReadByteArgs(this,unaff_SI);
        }
        if (local_3 == 0x9c) {
          unaff_CS = (char *)0x1008;
          take_ParseVepExpr(this,(int *)CONCAT22(unaff_SS,&local_6));
          local_10 = local_6;
        }
        ((TakePlayer *)this)->f_004e = local_10;
      }
      local_8 = local_8 + 1;
    }
    else if (local_4 == '\x04') {
      if (local_3 == 0x91) {
                    /* WARNING: Load size is inaccurate */
        pbVar7 = ((TakePlayer *)this)->readPtr;
        uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar11 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar11 == -1) {
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        local_6 = CONCAT11(*pbVar7,(undefined1)local_6);
        local_c = (uint)*pbVar7;
      }
      if (local_3 == 0x92) {
                    /* WARNING: Load size is inaccurate */
        puVar9 = ((TakePlayer *)this)->readPtr;
        uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar11 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar11 == -1) {
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        uVar5 = *puVar9;
                    /* WARNING: Load size is inaccurate */
        puVar9 = ((TakePlayer *)this)->readPtr;
        uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar11 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar11 == -1) {
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        local_c = CONCAT11(*puVar9,uVar5);
      }
      ((TakePlayer *)this)->f_0050 = local_c;
    }
    else if (local_4 == '\x05') {
      cVar6 = *(char *)((TakePlayer *)this)->readPtr;
      for (uVar12 = 0; (cVar6 != -0x65 && (uVar12 < 0xd)); uVar12 = uVar12 + 1) {
        ((TakePlayer *)this)->argString[uVar12 - 6] = *(byte *)((TakePlayer *)this)->readPtr;
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        uVar3 = *(uint *)ppvVar1;
        *(uint *)ppvVar1 = *(uint *)ppvVar1 + 1;
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + (-(uint)(0xfffe < uVar3) & 0x6c);
        cVar6 = *(char *)((TakePlayer *)this)->readPtr;
      }
      if (*(char *)((TakePlayer *)this)->readPtr == -0x65) {
        ((TakePlayer *)this)->argString[uVar12 - 6] = 0;
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        uVar12 = *(uint *)ppvVar1;
        *(uint *)ppvVar1 = *(uint *)ppvVar1 + 1;
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + (-(uint)(0xfffe < uVar12) & 0x6c);
      }
      else if (DAT_1030_0274 != 0) {
        uVar15 = 0x27ec;
        goto LAB_1008_d787;
      }
    }
    else if (DAT_1030_0274 != 0) {
      uVar15 = 0x2832;
LAB_1008_d787:
      MESSAGEBOX(unaff_CS,0x2010,0,0,uVar15);
      unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    }
                    /* WARNING: Load size is inaccurate */
    pbVar7 = ((TakePlayer *)this)->readPtr;
    uVar15 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar11 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar11 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    local_3 = *pbVar7;
    local_4 = local_3;
  } while( true );
}



// ==== 1008:d80c  LoadsfxCmnd ====

/* WARNING: Removing unreachable block (ram,0x1008dba6) */
/* WARNING: Removing unreachable block (ram,0x1008dbbd) */
/* [take] original name; A2 = sound effect */

undefined2 __stdcall16far LoadsfxCmnd(TakePlayer *this,undefined2 param_2)

{
  void **ppvVar1;
  int *piVar2;
  uint uVar3;
  short *psVar4;
  char cVar5;
  byte *pbVar6;
  char *pcVar7;
  undefined1 *puVar8;
  bool bVar9;
  int iVar10;
  undefined2 unaff_SI;
  uint uVar11;
  short *psVar12;
  char *unaff_CS;
  undefined2 unaff_SS;
  undefined4 uVar13;
  undefined2 uVar14;
  uint local_c;
  uint local_8;
  int local_6;
  byte local_4;
  byte local_3;
  
  local_6 = 0;
  psVar12 = &((TakePlayer *)this)->arg1;
  for (iVar10 = 6; iVar10 != 0; iVar10 = iVar10 + -1) {
    psVar4 = psVar12;
    psVar12 = psVar12 + 2;
    psVar4[0] = 0;
    psVar4[1] = 0;
  }
                    /* WARNING: Load size is inaccurate */
  pbVar6 = ((TakePlayer *)this)->readPtr;
  uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar10 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar10 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  local_3 = *pbVar6;
  do {
    if (local_3 == 0xfe) {
      return 1;
    }
    if (local_3 == 0xff) {
LAB_1008_d882:
      bVar9 = true;
    }
    else {
      unaff_CS = (char *)0x1000;
      uVar13 = __aFahdiff((void *)((TakePlayer *)this)->readPtr,
                          (int)((ulong)((TakePlayer *)this)->readPtr >> 0x10),
                          *(undefined4 *)&((TakePlayer *)this)->f_002a);
      uVar11 = (uint)((ulong)uVar13 >> 0x10);
      if (((uint)((TakePlayer *)this)->f_0034 < uVar11) ||
         (((uint)((TakePlayer *)this)->f_0034 <= uVar11 &&
          ((uint)((TakePlayer *)this)->f_0032 <= (uint)uVar13)))) goto LAB_1008_d882;
      bVar9 = false;
    }
    if (bVar9) {
      if (DAT_1030_0274 != 0) {
        MESSAGEBOX(unaff_CS,0x2010,0,0,0x2852);
      }
      return 0;
    }
    if ((((local_3 < 0x81) || (0x89 < local_3)) && (local_3 != 0x8a)) &&
       ((local_3 != 0x8b && (local_3 != 0x8d)))) {
      if ((local_3 == 0x91) || (local_3 == 0x92)) {
        local_4 = '\x04';
      }
      else if (local_3 == 0x9a) {
        local_4 = '\x05';
      }
      else {
        if (local_3 == 0x9c) goto LAB_1008_d897;
        if (local_3 == 0x90) {
          local_4 = '\a';
        }
        else {
          local_4 = local_3 == 0xfe;
        }
      }
    }
    else {
LAB_1008_d897:
      local_4 = '\x03';
    }
    if (local_4 == '\x03') {
      if (local_6 == 0) {
        if ((0x80 < local_3) && (local_3 < 0x8a)) {
          local_c = local_3 - 0x80;
        }
        if (local_3 == 0x8a) {
                    /* WARNING: Load size is inaccurate */
          pbVar6 = ((TakePlayer *)this)->readPtr;
          uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar10 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar10 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_c = (uint)*pbVar6;
        }
        if (local_3 == 0x8b) {
                    /* WARNING: Load size is inaccurate */
          pcVar7 = ((TakePlayer *)this)->readPtr;
          uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar10 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar10 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_4 = *pcVar7;
                    /* WARNING: Load size is inaccurate */
          puVar8 = ((TakePlayer *)this)->readPtr;
          uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar10 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar10 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_c = CONCAT11(*puVar8,local_4);
        }
        if (local_3 == 0x8d) {
          unaff_CS = (char *)0x1008;
          local_c = take_ReadByteArgs(this,unaff_SI);
        }
        if (local_3 == 0x9c) {
          unaff_CS = (char *)0x1008;
          take_ParseVepExpr(this,(int *)CONCAT22(unaff_SS,&local_8));
          local_c = local_8;
        }
        ((TakePlayer *)this)->arg1 = local_c;
      }
      if (local_6 == 1) {
        if ((0x80 < local_3) && (local_3 < 0x8a)) {
          local_c = local_3 - 0x80;
        }
        if (local_3 == 0x8a) {
                    /* WARNING: Load size is inaccurate */
          pbVar6 = ((TakePlayer *)this)->readPtr;
          uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar10 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar10 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_c = (uint)*pbVar6;
        }
        if (local_3 == 0x8b) {
                    /* WARNING: Load size is inaccurate */
          pcVar7 = ((TakePlayer *)this)->readPtr;
          uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar10 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar10 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_4 = *pcVar7;
                    /* WARNING: Load size is inaccurate */
          puVar8 = ((TakePlayer *)this)->readPtr;
          uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          iVar10 = *(int *)ppvVar1;
          *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
          if (iVar10 == -1) {
            piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
            *piVar2 = *piVar2 + 0x6c;
          }
          local_c = CONCAT11(*puVar8,local_4);
        }
        if (local_3 == 0x8d) {
          unaff_CS = (char *)0x1008;
          local_c = take_ReadByteArgs(this,unaff_SI);
        }
        if (local_3 == 0x9c) {
          unaff_CS = (char *)0x1008;
          take_ParseVepExpr(this,(int *)CONCAT22(unaff_SS,&local_8));
          local_c = local_8;
        }
        ((TakePlayer *)this)->f_004e = local_c;
      }
      local_6 = local_6 + 1;
    }
    else if (local_4 == '\x05') {
      cVar5 = *(char *)((TakePlayer *)this)->readPtr;
      for (uVar11 = 0; (cVar5 != -0x65 && (uVar11 < 0xd)); uVar11 = uVar11 + 1) {
        ((TakePlayer *)this)->argString[uVar11 - 6] = *(byte *)((TakePlayer *)this)->readPtr;
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        uVar3 = *(uint *)ppvVar1;
        *(uint *)ppvVar1 = *(uint *)ppvVar1 + 1;
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + (-(uint)(0xfffe < uVar3) & 0x6c);
        cVar5 = *(char *)((TakePlayer *)this)->readPtr;
      }
      if (*(char *)((TakePlayer *)this)->readPtr == -0x65) {
        ((TakePlayer *)this)->argString[uVar11 - 6] = 0;
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        uVar11 = *(uint *)ppvVar1;
        *(uint *)ppvVar1 = *(uint *)ppvVar1 + 1;
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + (-(uint)(0xfffe < uVar11) & 0x6c);
      }
      else if (DAT_1030_0274 != 0) {
        uVar14 = 0x27ec;
        goto LAB_1008_db53;
      }
    }
    else if (DAT_1030_0274 != 0) {
      uVar14 = 0x2874;
LAB_1008_db53:
      MESSAGEBOX(unaff_CS,0x2010,0,0,uVar14);
      unaff_CS = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
    }
                    /* WARNING: Load size is inaccurate */
    pbVar6 = ((TakePlayer *)this)->readPtr;
    uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar10 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar10 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    local_3 = *pbVar6;
    local_4 = local_3;
  } while( true );
}



// ==== 1008:dbd8  LoadDropCmnd ====

/* WARNING: Removing unreachable block (ram,0x1008de4e) */
/* [take] original name; B0 = Drop (fade level+time; unused in shipped scenes) */

undefined2 __stdcall16far LoadDropCmnd(TakePlayer *this,undefined2 param_2)

{
  void **ppvVar1;
  int *piVar2;
  short *psVar3;
  undefined1 uVar4;
  byte *pbVar5;
  undefined1 *puVar6;
  bool bVar7;
  int iVar8;
  uint uVar9;
  undefined2 unaff_SI;
  short *psVar10;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined4 uVar11;
  undefined2 uVar12;
  uint local_c;
  uint local_6;
  byte local_4;
  byte local_3;
  
  psVar10 = &((TakePlayer *)this)->arg1;
  for (iVar8 = 6; iVar8 != 0; iVar8 = iVar8 + -1) {
    psVar3 = psVar10;
    psVar10 = psVar10 + 2;
    psVar3[0] = 0;
    psVar3[1] = 0;
  }
                    /* WARNING: Load size is inaccurate */
  pbVar5 = ((TakePlayer *)this)->readPtr;
  uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar8 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar8 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  local_3 = *pbVar5;
  do {
    if (local_3 == 0xfe) {
      return 1;
    }
    if (local_3 == 0xff) {
LAB_1008_dc4c:
      bVar7 = true;
    }
    else {
      unaff_CS = 0x1000;
      uVar11 = __aFahdiff((void *)((TakePlayer *)this)->readPtr,
                          (int)((ulong)((TakePlayer *)this)->readPtr >> 0x10),
                          *(undefined4 *)&((TakePlayer *)this)->f_002a);
      uVar9 = (uint)((ulong)uVar11 >> 0x10);
      if (((uint)((TakePlayer *)this)->f_0034 < uVar9) ||
         (((uint)((TakePlayer *)this)->f_0034 <= uVar9 &&
          ((uint)((TakePlayer *)this)->f_0032 <= (uint)uVar11)))) goto LAB_1008_dc4c;
      bVar7 = false;
    }
    if (bVar7) {
      if (DAT_1030_0274 == 0) {
        return 0;
      }
      uVar12 = 0x28d2;
      goto LAB_1008_de6d;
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
        if (local_3 == 0x9c) goto LAB_1008_dc61;
        if (local_3 == 0x90) {
          local_4 = 7;
        }
        else {
          local_4 = local_3 == 0xfe;
        }
      }
    }
    else {
LAB_1008_dc61:
      local_4 = 3;
    }
    if (local_4 == 3) {
      if ((0x80 < local_3) && (local_3 < 0x8a)) {
        local_c = local_3 - 0x80;
      }
      if (local_3 == 0x8a) {
                    /* WARNING: Load size is inaccurate */
        pbVar5 = ((TakePlayer *)this)->readPtr;
        uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar8 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar8 == -1) {
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        local_c = (uint)*pbVar5;
      }
      if (local_3 == 0x8b) {
                    /* WARNING: Load size is inaccurate */
        pbVar5 = ((TakePlayer *)this)->readPtr;
        uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar8 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar8 == -1) {
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        local_4 = *pbVar5;
                    /* WARNING: Load size is inaccurate */
        puVar6 = ((TakePlayer *)this)->readPtr;
        uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar8 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar8 == -1) {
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
        take_ParseVepExpr(this,(int *)CONCAT22(unaff_SS,&local_6));
        local_c = local_6;
      }
      ((TakePlayer *)this)->arg1 = local_c;
    }
    else {
      if (local_4 != 7) {
        if (DAT_1030_0274 == 0) {
          return 0;
        }
        uVar12 = 0x28f8;
LAB_1008_de6d:
        MESSAGEBOX(unaff_CS,0x2010,0,0,uVar12);
        return 0;
      }
                    /* WARNING: Load size is inaccurate */
      puVar6 = ((TakePlayer *)this)->readPtr;
      uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
      ppvVar1 = &((TakePlayer *)this)->readPtr;
      iVar8 = *(int *)ppvVar1;
      *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
      if (iVar8 == -1) {
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + 0x6c;
      }
      uVar4 = *puVar6;
                    /* WARNING: Load size is inaccurate */
      puVar6 = ((TakePlayer *)this)->readPtr;
      uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
      ppvVar1 = &((TakePlayer *)this)->readPtr;
      iVar8 = *(int *)ppvVar1;
      *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
      if (iVar8 == -1) {
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + 0x6c;
      }
      local_6 = CONCAT11(*puVar6,uVar4);
      *(uint *)&((TakePlayer *)this)->arg2 = local_6;
      *(undefined2 *)((int)&((TakePlayer *)this)->arg2 + 2) = 0;
    }
                    /* WARNING: Load size is inaccurate */
    pbVar5 = ((TakePlayer *)this)->readPtr;
    uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar8 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar8 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    local_3 = *pbVar5;
    local_4 = local_3;
  } while( true );
}



// ==== 1008:de80  LoadBackCmnd ====

/* [take] original name; B1 = background BMP */

uint __stdcall16far LoadBackCmnd(TakePlayer *this,undefined2 param_2)

{
  void **ppvVar1;
  int *piVar2;
  short *psVar3;
  byte bVar4;
  char cVar5;
  byte *pbVar6;
  bool bVar7;
  uint uVar8;
  int iVar9;
  uint uVar10;
  short *psVar11;
  char *unaff_CS;
  char *pcVar12;
  undefined4 uVar13;
  undefined2 uVar14;
  byte local_4;
  
  psVar11 = &((TakePlayer *)this)->arg1;
  for (iVar9 = 6; iVar9 != 0; iVar9 = iVar9 + -1) {
    psVar3 = psVar11;
    psVar11 = psVar11 + 2;
    psVar3[0] = 0;
    psVar3[1] = 0;
  }
                    /* WARNING: Load size is inaccurate */
  pbVar6 = ((TakePlayer *)this)->readPtr;
  uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar9 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar9 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  bVar4 = *pbVar6;
  uVar8 = CONCAT11((char)((uint)pbVar6 >> 8),bVar4);
  do {
    if (bVar4 == 0xfe) {
      return (uint)CONCAT31((uint3)(byte)(uVar8 >> 8),1);
    }
    if (bVar4 == 0xff) {
LAB_1008_def0:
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
          ((uint)((TakePlayer *)this)->f_0032 <= uVar8)))) goto LAB_1008_def0;
      bVar7 = false;
    }
    if (bVar7) {
      if (DAT_1030_0274 == 0) goto LAB_1008_e05c;
      uVar14 = 0x2918;
LAB_1008_e051:
      uVar8 = MESSAGEBOX(unaff_CS,0x2010,0,0,uVar14);
LAB_1008_e05c:
      return uVar8 & 0xff00;
    }
    if ((((bVar4 < 0x81) || (0x89 < bVar4)) && (bVar4 != 0x8a)) &&
       ((bVar4 != 0x8b && (bVar4 != 0x8d)))) {
      if ((bVar4 == 0x91) || (bVar4 == 0x92)) {
        local_4 = 4;
      }
      else if (bVar4 == 0x9a) {
        local_4 = 5;
      }
      else {
        if (bVar4 == 0x9c) goto LAB_1008_df05;
        if (bVar4 == 0x90) {
          local_4 = 7;
        }
        else {
          local_4 = bVar4 == 0xfe;
        }
      }
    }
    else {
LAB_1008_df05:
      local_4 = 3;
    }
    uVar8 = local_4 - 5;
    if (uVar8 != 0) {
      if (DAT_1030_0274 == 0) goto LAB_1008_e05c;
      uVar14 = 0x293a;
      goto LAB_1008_e051;
    }
    cVar5 = *(char *)((TakePlayer *)this)->readPtr;
    for (uVar8 = 0; (cVar5 != -0x65 && (uVar8 < 0xd)); uVar8 = uVar8 + 1) {
      ((TakePlayer *)this)->argString[uVar8 - 8] = *(byte *)((TakePlayer *)this)->readPtr;
      ppvVar1 = &((TakePlayer *)this)->readPtr;
      uVar10 = *(uint *)ppvVar1;
      *(uint *)ppvVar1 = *(uint *)ppvVar1 + 1;
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + (-(uint)(0xfffe < uVar10) & 0x6c);
      cVar5 = *(char *)((TakePlayer *)this)->readPtr;
    }
    pcVar12 = unaff_CS;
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
                    /* WARNING: Load size is inaccurate */
    pbVar6 = ((TakePlayer *)this)->readPtr;
    uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar9 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar9 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    bVar4 = *pbVar6;
    uVar8 = CONCAT11((char)((uint)pbVar6 >> 8),bVar4);
    unaff_CS = pcVar12;
  } while( true );
}



// ==== 1008:e064  LoadShowCmnd ====

/* WARNING: Removing unreachable block (ram,0x1008e1f0) */
/* [take] original name; B2 = Show (run animations and wait t) */

uint __stdcall16far LoadShowCmnd(TakePlayer *this,undefined2 param_2)

{
  void **ppvVar1;
  int *piVar2;
  short *psVar3;
  byte bVar4;
  undefined1 uVar5;
  byte *pbVar6;
  undefined1 *puVar7;
  bool bVar8;
  uint uVar9;
  int iVar10;
  uint uVar11;
  short *psVar12;
  undefined2 unaff_CS;
  undefined4 uVar13;
  undefined2 uVar14;
  byte local_4;
  
  psVar12 = &((TakePlayer *)this)->arg1;
  for (iVar10 = 6; iVar10 != 0; iVar10 = iVar10 + -1) {
    psVar3 = psVar12;
    psVar12 = psVar12 + 2;
    psVar3[0] = 0;
    psVar3[1] = 0;
  }
                    /* WARNING: Load size is inaccurate */
  pbVar6 = ((TakePlayer *)this)->readPtr;
  uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar10 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar10 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  bVar4 = *pbVar6;
  uVar9 = CONCAT11((char)((uint)pbVar6 >> 8),bVar4);
  do {
    if (bVar4 == 0xfe) {
      return (uint)CONCAT31((uint3)(byte)(uVar9 >> 8),1);
    }
    if (bVar4 == 0xff) {
LAB_1008_e0d8:
      bVar8 = true;
    }
    else {
      unaff_CS = 0x1000;
      uVar13 = __aFahdiff((void *)((TakePlayer *)this)->readPtr,
                          (int)((ulong)((TakePlayer *)this)->readPtr >> 0x10),
                          *(undefined4 *)&((TakePlayer *)this)->f_002a);
      uVar11 = (uint)((ulong)uVar13 >> 0x10);
      uVar9 = (uint)uVar13;
      if (((uint)((TakePlayer *)this)->f_0034 < uVar11) ||
         (((uint)((TakePlayer *)this)->f_0034 <= uVar11 &&
          ((uint)((TakePlayer *)this)->f_0032 <= uVar9)))) goto LAB_1008_e0d8;
      bVar8 = false;
    }
    if (bVar8) {
      if (DAT_1030_0274 == 0) goto LAB_1008_e218;
      uVar14 = 0x295a;
LAB_1008_e20d:
      uVar9 = MESSAGEBOX(unaff_CS,0x2010,0,0,uVar14);
LAB_1008_e218:
      return uVar9 & 0xff00;
    }
    if ((((bVar4 < 0x81) || (0x89 < bVar4)) && (bVar4 != 0x8a)) &&
       ((bVar4 != 0x8b && (bVar4 != 0x8d)))) {
      if ((bVar4 == 0x91) || (bVar4 == 0x92)) {
        local_4 = 4;
      }
      else if (bVar4 == 0x9a) {
        local_4 = 5;
      }
      else {
        if (bVar4 == 0x9c) goto LAB_1008_e0ed;
        if (bVar4 == 0x90) {
          local_4 = 7;
        }
        else {
          local_4 = bVar4 == 0xfe;
        }
      }
    }
    else {
LAB_1008_e0ed:
      local_4 = 3;
    }
    uVar9 = local_4 - 7;
    if (uVar9 != 0) {
      if (DAT_1030_0274 == 0) goto LAB_1008_e218;
      uVar14 = 0x297c;
      goto LAB_1008_e20d;
    }
                    /* WARNING: Load size is inaccurate */
    puVar7 = ((TakePlayer *)this)->readPtr;
    uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar10 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar10 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    uVar5 = *puVar7;
                    /* WARNING: Load size is inaccurate */
    puVar7 = ((TakePlayer *)this)->readPtr;
    uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar10 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar10 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    ((TakePlayer *)this)->arg1 = CONCAT11(*puVar7,uVar5);
    *(undefined2 *)&((TakePlayer *)this)->arg2 = 0;
                    /* WARNING: Load size is inaccurate */
    pbVar6 = ((TakePlayer *)this)->readPtr;
    uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar10 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar10 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    bVar4 = *pbVar6;
    uVar9 = CONCAT11((char)((uint)pbVar6 >> 8),bVar4);
  } while( true );
}



// ==== 1008:e220  LoadSpotCmnd ====

/* [take] original name; B3 = hotspot quad */

uint __stdcall16far LoadSpotCmnd(TakePlayer *this,undefined2 param_2)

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
  uint local_10;
  uint local_c;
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
LAB_1008_e29a:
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
            ((uint)((TakePlayer *)this)->f_0032 <= uVar9)))) goto LAB_1008_e29a;
        bVar8 = false;
      }
      if (bVar8) {
        if (DAT_1030_0274 == 0) goto LAB_1008_e580;
        uVar15 = 0x29ba;
        goto LAB_1008_e575;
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
          if (local_3 == 0x9c) goto LAB_1008_e2af;
          if (local_3 == 0x90) {
            local_4 = 7;
          }
          else {
            local_4 = local_3 == 0xfe;
          }
        }
      }
      else {
LAB_1008_e2af:
        local_4 = 3;
      }
      if (local_4 == 3) {
        if ((0x80 < local_3) && (local_3 < 0x8a)) {
          local_10 = local_3 - 0x80;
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
          local_10 = (uint)*pbVar6;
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
          local_10 = CONCAT11(*puVar7,local_4);
        }
        if (local_3 == 0x8d) {
          unaff_CS = 0x1008;
          local_10 = take_ReadByteArgs(this,unaff_SI);
        }
        if (local_3 == 0x9c) {
          unaff_CS = 0x1008;
          take_ParseVepExpr(this,(int *)CONCAT22(unaff_SS,&local_8));
          local_10 = local_8;
        }
        if (iVar11 == 0) {
          ((TakePlayer *)this)->arg1 = local_10;
        }
        if (iVar11 == 1) {
          *(uint *)&((TakePlayer *)this)->arg2 = local_10;
        }
        if (iVar11 == 2) {
          *(uint *)((int)&((TakePlayer *)this)->arg2 + 2) = local_10;
        }
        if (iVar11 == 3) {
          ((TakePlayer *)this)->f_0044 = local_10;
        }
        if (iVar11 == 4) {
          *(uint *)((TakePlayer *)this)->argString = local_10;
        }
        if (iVar11 == 5) {
          *(uint *)(((TakePlayer *)this)->argString + 2) = local_10;
        }
        if (iVar11 == 6) {
          *(uint *)(((TakePlayer *)this)->argString + 4) = local_10;
        }
        if (iVar11 == 7) {
          *(uint *)(((TakePlayer *)this)->argString + 6) = local_10;
        }
        if (iVar11 == 8) {
          ((TakePlayer *)this)->f_004e = local_10;
        }
        if (iVar11 == 9) {
          ((TakePlayer *)this)->f_0050 = local_10;
        }
        if (iVar11 == 10) {
          *(uint *)&((TakePlayer *)this)->field_0x52 = local_10;
        }
        if (iVar11 == 0xb) {
          *(uint *)&((TakePlayer *)this)->field_0x54 = local_10;
        }
      }
      else {
        uVar9 = local_4 - 4;
        if (uVar9 != 0) goto LAB_1008_e566;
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
          local_c = (uint)*pbVar6;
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
          local_c = CONCAT11(*puVar7,uVar5);
        }
        *(uint *)&((TakePlayer *)this)->arg2 = local_c;
      }
      iVar11 = iVar11 + 1;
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
LAB_1008_e566:
  if (DAT_1030_0274 != 0) {
    uVar15 = 0x29dc;
LAB_1008_e575:
    uVar9 = MESSAGEBOX(unaff_CS,0x2010,0,0,uVar15);
  }
LAB_1008_e580:
  return uVar9 & 0xff00;
}



// ==== 1008:e588  LoadStarCmnd ====

/* WARNING: Removing unreachable block (ram,0x1008e798) */
/* [take] original name; B5 = Star (args shared with B4) */

uint __stdcall16far LoadStarCmnd(TakePlayer *this,undefined2 param_2)

{
  void **ppvVar1;
  int *piVar2;
  short *psVar3;
  byte *pbVar4;
  undefined1 *puVar5;
  bool bVar6;
  uint uVar7;
  int iVar8;
  uint uVar9;
  undefined2 unaff_SI;
  short *psVar10;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined4 uVar11;
  undefined2 uVar12;
  uint local_a;
  uint local_6;
  byte local_4;
  byte local_3;
  
  psVar10 = &((TakePlayer *)this)->arg1;
  for (iVar8 = 6; iVar8 != 0; iVar8 = iVar8 + -1) {
    psVar3 = psVar10;
    psVar10 = psVar10 + 2;
    psVar3[0] = 0;
    psVar3[1] = 0;
  }
                    /* WARNING: Load size is inaccurate */
  pbVar4 = ((TakePlayer *)this)->readPtr;
  uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar8 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar8 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  local_3 = *pbVar4;
  uVar7 = CONCAT11((char)((uint)pbVar4 >> 8),local_3);
  do {
    if (local_3 == 0xfe) {
      return (uint)CONCAT31((uint3)(byte)(uVar7 >> 8),1);
    }
    if (local_3 == 0xff) {
LAB_1008_e5fc:
      bVar6 = true;
    }
    else {
      unaff_CS = 0x1000;
      uVar11 = __aFahdiff((void *)((TakePlayer *)this)->readPtr,
                          (int)((ulong)((TakePlayer *)this)->readPtr >> 0x10),
                          *(undefined4 *)&((TakePlayer *)this)->f_002a);
      uVar9 = (uint)((ulong)uVar11 >> 0x10);
      uVar7 = (uint)uVar11;
      if (((uint)((TakePlayer *)this)->f_0034 < uVar9) ||
         (((uint)((TakePlayer *)this)->f_0034 <= uVar9 &&
          ((uint)((TakePlayer *)this)->f_0032 <= uVar7)))) goto LAB_1008_e5fc;
      bVar6 = false;
    }
    if (bVar6) {
      if (DAT_1030_0274 == 0) goto LAB_1008_e7c0;
      uVar12 = 0x2a1c;
LAB_1008_e7b5:
      uVar7 = MESSAGEBOX(unaff_CS,0x2010,0,0,uVar12);
LAB_1008_e7c0:
      return uVar7 & 0xff00;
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
        if (local_3 == 0x9c) goto LAB_1008_e611;
        if (local_3 == 0x90) {
          local_4 = 7;
        }
        else {
          local_4 = local_3 == 0xfe;
        }
      }
    }
    else {
LAB_1008_e611:
      local_4 = 3;
    }
    uVar7 = local_4 - 3;
    if (uVar7 != 0) {
      if (DAT_1030_0274 == 0) goto LAB_1008_e7c0;
      uVar12 = 0x2a3e;
      goto LAB_1008_e7b5;
    }
    if ((0x80 < local_3) && (local_3 < 0x8a)) {
      local_a = local_3 - 0x80;
    }
    if (local_3 == 0x8a) {
                    /* WARNING: Load size is inaccurate */
      pbVar4 = ((TakePlayer *)this)->readPtr;
      uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
      ppvVar1 = &((TakePlayer *)this)->readPtr;
      iVar8 = *(int *)ppvVar1;
      *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
      if (iVar8 == -1) {
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + 0x6c;
      }
      local_a = (uint)*pbVar4;
    }
    if (local_3 == 0x8b) {
                    /* WARNING: Load size is inaccurate */
      pbVar4 = ((TakePlayer *)this)->readPtr;
      uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
      ppvVar1 = &((TakePlayer *)this)->readPtr;
      iVar8 = *(int *)ppvVar1;
      *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
      if (iVar8 == -1) {
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + 0x6c;
      }
      local_4 = *pbVar4;
                    /* WARNING: Load size is inaccurate */
      puVar5 = ((TakePlayer *)this)->readPtr;
      uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
      ppvVar1 = &((TakePlayer *)this)->readPtr;
      iVar8 = *(int *)ppvVar1;
      *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
      if (iVar8 == -1) {
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + 0x6c;
      }
      local_a = CONCAT11(*puVar5,local_4);
    }
    if (local_3 == 0x8d) {
      unaff_CS = 0x1008;
      local_a = take_ReadByteArgs(this,unaff_SI);
    }
    if (local_3 == 0x9c) {
      unaff_CS = 0x1008;
      take_ParseVepExpr(this,(int *)CONCAT22(unaff_SS,&local_6));
      local_a = local_6;
    }
    ((TakePlayer *)this)->arg1 = local_a;
                    /* WARNING: Load size is inaccurate */
    pbVar4 = ((TakePlayer *)this)->readPtr;
    uVar12 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar8 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar8 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    local_3 = *pbVar4;
    uVar7 = CONCAT11((char)((uint)pbVar4 >> 8),local_3);
    local_4 = local_3;
  } while( true );
}



// ==== 1008:e7c8  LoadFadeCmnd ====

/* WARNING: Removing unreachable block (ram,0x1008ea3e) */
/* [take] original name; B6 = Fade */

uint __stdcall16far LoadFadeCmnd(TakePlayer *this,undefined2 param_2)

{
  void **ppvVar1;
  int *piVar2;
  short *psVar3;
  undefined1 uVar4;
  byte *pbVar5;
  undefined1 *puVar6;
  bool bVar7;
  uint uVar8;
  int iVar9;
  uint uVar10;
  undefined2 unaff_SI;
  short *psVar11;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined4 uVar12;
  undefined2 uVar13;
  uint local_c;
  uint local_6;
  byte local_4;
  byte local_3;
  
  psVar11 = &((TakePlayer *)this)->arg1;
  for (iVar9 = 6; iVar9 != 0; iVar9 = iVar9 + -1) {
    psVar3 = psVar11;
    psVar11 = psVar11 + 2;
    psVar3[0] = 0;
    psVar3[1] = 0;
  }
                    /* WARNING: Load size is inaccurate */
  pbVar5 = ((TakePlayer *)this)->readPtr;
  uVar13 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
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
LAB_1008_e83c:
      bVar7 = true;
    }
    else {
      unaff_CS = 0x1000;
      uVar12 = __aFahdiff((void *)((TakePlayer *)this)->readPtr,
                          (int)((ulong)((TakePlayer *)this)->readPtr >> 0x10),
                          *(undefined4 *)&((TakePlayer *)this)->f_002a);
      uVar10 = (uint)((ulong)uVar12 >> 0x10);
      uVar8 = (uint)uVar12;
      if (((uint)((TakePlayer *)this)->f_0034 < uVar10) ||
         (((uint)((TakePlayer *)this)->f_0034 <= uVar10 &&
          ((uint)((TakePlayer *)this)->f_0032 <= uVar8)))) goto LAB_1008_e83c;
      bVar7 = false;
    }
    if (bVar7) {
      if (DAT_1030_0274 == 0) goto LAB_1008_ea66;
      uVar13 = 0x2a5e;
LAB_1008_ea5b:
      uVar8 = MESSAGEBOX(unaff_CS,0x2010,0,0,uVar13);
LAB_1008_ea66:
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
        if (local_3 == 0x9c) goto LAB_1008_e851;
        if (local_3 == 0x90) {
          local_4 = 7;
        }
        else {
          local_4 = local_3 == 0xfe;
        }
      }
    }
    else {
LAB_1008_e851:
      local_4 = 3;
    }
    if (local_4 == 3) {
      if ((0x80 < local_3) && (local_3 < 0x8a)) {
        local_c = local_3 - 0x80;
      }
      if (local_3 == 0x8a) {
                    /* WARNING: Load size is inaccurate */
        pbVar5 = ((TakePlayer *)this)->readPtr;
        uVar13 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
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
        uVar13 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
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
        uVar13 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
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
        unaff_CS = 0x1008;
        local_c = take_ReadByteArgs(this,unaff_SI);
      }
      if (local_3 == 0x9c) {
        unaff_CS = 0x1008;
        take_ParseVepExpr(this,(int *)CONCAT22(unaff_SS,&local_6));
        local_c = local_6;
      }
      ((TakePlayer *)this)->arg1 = local_c;
    }
    else {
      uVar8 = local_4 - 7;
      if (uVar8 != 0) {
        if (DAT_1030_0274 == 0) goto LAB_1008_ea66;
        uVar13 = 0x2a80;
        goto LAB_1008_ea5b;
      }
                    /* WARNING: Load size is inaccurate */
      puVar6 = ((TakePlayer *)this)->readPtr;
      uVar13 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
      ppvVar1 = &((TakePlayer *)this)->readPtr;
      iVar9 = *(int *)ppvVar1;
      *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
      if (iVar9 == -1) {
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + 0x6c;
      }
      uVar4 = *puVar6;
                    /* WARNING: Load size is inaccurate */
      puVar6 = ((TakePlayer *)this)->readPtr;
      uVar13 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
      ppvVar1 = &((TakePlayer *)this)->readPtr;
      iVar9 = *(int *)ppvVar1;
      *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
      if (iVar9 == -1) {
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + 0x6c;
      }
      local_6 = CONCAT11(*puVar6,uVar4);
      *(uint *)&((TakePlayer *)this)->arg2 = local_6;
      *(undefined2 *)((int)&((TakePlayer *)this)->arg2 + 2) = 0;
    }
                    /* WARNING: Load size is inaccurate */
    pbVar5 = ((TakePlayer *)this)->readPtr;
    uVar13 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar9 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar9 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    local_3 = *pbVar5;
    uVar8 = CONCAT11((char)((uint)pbVar5 >> 8),local_3);
    local_4 = local_3;
  } while( true );
}



// ==== 1008:ea6e  LoadAviCmnd ====

/* [take] original name; B7 = AVI video */

uint __stdcall16far LoadAviCmnd(TakePlayer *this,undefined2 param_2)

{
  void **ppvVar1;
  int *piVar2;
  short *psVar3;
  byte *pbVar4;
  undefined1 *puVar5;
  bool bVar6;
  uint uVar7;
  int iVar8;
  uint uVar9;
  undefined2 unaff_SI;
  short *psVar10;
  char *unaff_CS;
  char *pcVar11;
  undefined2 unaff_SS;
  undefined4 uVar12;
  undefined2 uVar13;
  uint local_c;
  uint local_8;
  uint local_6;
  undefined2 local_4;
  
  local_8 = 0;
  psVar10 = &((TakePlayer *)this)->arg1;
  for (iVar8 = 6; iVar8 != 0; iVar8 = iVar8 + -1) {
    psVar3 = psVar10;
    psVar10 = psVar10 + 2;
    psVar3[0] = 0;
    psVar3[1] = 0;
  }
                    /* WARNING: Load size is inaccurate */
  pbVar4 = ((TakePlayer *)this)->readPtr;
  uVar13 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar8 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar8 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  local_4._1_1_ = *pbVar4;
  uVar7 = CONCAT11((char)((uint)pbVar4 >> 8),local_4._1_1_);
  do {
    if (local_4._1_1_ == 0xfe) {
      return (uint)CONCAT31((uint3)(byte)(uVar7 >> 8),1);
    }
    if (local_4._1_1_ == 0xff) {
LAB_1008_eae8:
      bVar6 = true;
    }
    else {
      unaff_CS = (char *)0x1000;
      uVar12 = __aFahdiff((void *)((TakePlayer *)this)->readPtr,
                          (int)((ulong)((TakePlayer *)this)->readPtr >> 0x10),
                          *(undefined4 *)&((TakePlayer *)this)->f_002a);
      uVar9 = (uint)((ulong)uVar12 >> 0x10);
      uVar7 = (uint)uVar12;
      if (((uint)((TakePlayer *)this)->f_0034 < uVar9) ||
         (((uint)((TakePlayer *)this)->f_0034 <= uVar9 &&
          ((uint)((TakePlayer *)this)->f_0032 <= uVar7)))) goto LAB_1008_eae8;
      bVar6 = false;
    }
    if (bVar6) {
      if (DAT_1030_0274 == 0) goto LAB_1008_ed90;
      uVar13 = 0x2aa0;
LAB_1008_ed85:
      uVar7 = MESSAGEBOX(unaff_CS,0x2010,0,0,uVar13);
LAB_1008_ed90:
      return uVar7 & 0xff00;
    }
    if ((((local_4._1_1_ < 0x81) || (0x89 < local_4._1_1_)) && (local_4._1_1_ != 0x8a)) &&
       ((local_4._1_1_ != 0x8b && (local_4._1_1_ != 0x8d)))) {
      if ((local_4._1_1_ == 0x91) || (local_4._1_1_ == 0x92)) {
        local_4._0_1_ = 4;
      }
      else if (local_4._1_1_ == 0x9a) {
        local_4._0_1_ = 5;
      }
      else {
        if (local_4._1_1_ == 0x9c) goto LAB_1008_eafd;
        if (local_4._1_1_ == 0x90) {
          local_4._0_1_ = 7;
        }
        else {
          local_4._0_1_ = local_4._1_1_ == 0xfe;
        }
      }
    }
    else {
LAB_1008_eafd:
      local_4._0_1_ = 3;
    }
    if ((byte)local_4 == 3) {
      if ((0x80 < local_4._1_1_) && (local_4._1_1_ < 0x8a)) {
        local_c = local_4._1_1_ - 0x80;
      }
      if (local_4._1_1_ == 0x8a) {
                    /* WARNING: Load size is inaccurate */
        pbVar4 = ((TakePlayer *)this)->readPtr;
        uVar13 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar8 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar8 == -1) {
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        local_c = (uint)*pbVar4;
      }
      if (local_4._1_1_ == 0x8b) {
                    /* WARNING: Load size is inaccurate */
        pbVar4 = ((TakePlayer *)this)->readPtr;
        uVar13 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar8 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar8 == -1) {
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        local_4._0_1_ = *pbVar4;
                    /* WARNING: Load size is inaccurate */
        puVar5 = ((TakePlayer *)this)->readPtr;
        uVar13 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        iVar8 = *(int *)ppvVar1;
        *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
        if (iVar8 == -1) {
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + 0x6c;
        }
        local_c = CONCAT11(*puVar5,(byte)local_4);
      }
      if (local_4._1_1_ == 0x8d) {
        unaff_CS = (char *)0x1008;
        local_c = take_ReadByteArgs(this,unaff_SI);
      }
      if (local_4._1_1_ == 0x9c) {
        unaff_CS = (char *)0x1008;
        take_ParseVepExpr(this,(int *)CONCAT22(unaff_SS,&local_6));
        local_c = local_6;
      }
      if (local_8 == 0) {
        ((TakePlayer *)this)->arg1 = local_c;
      }
      if (local_8 == 1) {
        *(uint *)&((TakePlayer *)this)->arg2 = local_c;
      }
      if (local_8 == 2) {
        *(uint *)((int)&((TakePlayer *)this)->arg2 + 2) = local_c;
      }
      if (local_8 == 3) {
        ((TakePlayer *)this)->f_0044 = local_c;
      }
      pcVar11 = unaff_CS;
      if ((3 < local_8) && (DAT_1030_0274 != 0)) {
        pcVar11 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        MESSAGEBOX(unaff_CS,0x2010,0,0,0x2ac2,0x1010);
      }
      local_8 = local_8 + 1;
    }
    else {
      uVar7 = (byte)local_4 - 5;
      if (uVar7 != 0) {
        if (DAT_1030_0274 == 0) goto LAB_1008_ed90;
        uVar13 = 0x2ac2;
        goto LAB_1008_ed85;
      }
      if (*(char *)((TakePlayer *)this)->readPtr == -0x65) {
        uVar7 = 0;
      }
      else {
        uVar7 = 0;
        do {
          if (0xc < uVar7) break;
          ((TakePlayer *)this)->argString[uVar7] = *(byte *)((TakePlayer *)this)->readPtr;
          uVar7 = uVar7 + 1;
          ppvVar1 = &((TakePlayer *)this)->readPtr;
          uVar9 = *(uint *)ppvVar1;
          *(uint *)ppvVar1 = *(uint *)ppvVar1 + 1;
          piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
          *piVar2 = *piVar2 + (-(uint)(0xfffe < uVar9) & 0x6c);
        } while (*(char *)((TakePlayer *)this)->readPtr != -0x65);
      }
      local_4 = 0;
      pcVar11 = unaff_CS;
      if (*(char *)((TakePlayer *)this)->readPtr == -0x65) {
        ((TakePlayer *)this)->argString[uVar7] = 0;
        ppvVar1 = &((TakePlayer *)this)->readPtr;
        uVar7 = *(uint *)ppvVar1;
        *(uint *)ppvVar1 = *(uint *)ppvVar1 + 1;
        piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
        *piVar2 = *piVar2 + (-(uint)(0xfffe < uVar7) & 0x6c);
      }
      else if (DAT_1030_0274 != 0) {
        pcVar11 = (char *)s_M6102__MATH___floating_point_err_1030_12e8 + 8;
        MESSAGEBOX(unaff_CS,0x2010,0,0,0x27ec,0x1010);
      }
    }
                    /* WARNING: Load size is inaccurate */
    pbVar4 = ((TakePlayer *)this)->readPtr;
    uVar13 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar8 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar8 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    local_4._1_1_ = *pbVar4;
    uVar7 = CONCAT11((char)((uint)pbVar4 >> 8),local_4._1_1_);
    unaff_CS = pcVar11;
    local_4._0_1_ = local_4._1_1_;
  } while( true );
}



// ==== 1008:ed98  LoadPalCmnd ====

/* [take] original name; C0 = Pal (palette; executor no-op) */

uint __stdcall16far LoadPalCmnd(TakePlayer *this,undefined2 param_2)

{
  void **ppvVar1;
  int *piVar2;
  short *psVar3;
  byte bVar4;
  char cVar5;
  byte *pbVar6;
  bool bVar7;
  uint uVar8;
  int iVar9;
  uint uVar10;
  short *psVar11;
  char *unaff_CS;
  char *pcVar12;
  undefined4 uVar13;
  undefined2 uVar14;
  byte local_4;
  
  psVar11 = &((TakePlayer *)this)->arg1;
  for (iVar9 = 6; iVar9 != 0; iVar9 = iVar9 + -1) {
    psVar3 = psVar11;
    psVar11 = psVar11 + 2;
    psVar3[0] = 0;
    psVar3[1] = 0;
  }
                    /* WARNING: Load size is inaccurate */
  pbVar6 = ((TakePlayer *)this)->readPtr;
  uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
  ppvVar1 = &((TakePlayer *)this)->readPtr;
  iVar9 = *(int *)ppvVar1;
  *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
  if (iVar9 == -1) {
    piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
    *piVar2 = *piVar2 + 0x6c;
  }
  bVar4 = *pbVar6;
  uVar8 = CONCAT11((char)((uint)pbVar6 >> 8),bVar4);
  do {
    if (bVar4 == 0xfe) {
      return (uint)CONCAT31((uint3)(byte)(uVar8 >> 8),1);
    }
    if (bVar4 == 0xff) {
LAB_1008_ee08:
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
          ((uint)((TakePlayer *)this)->f_0032 <= uVar8)))) goto LAB_1008_ee08;
      bVar7 = false;
    }
    if (bVar7) {
      if (DAT_1030_0274 == 0) goto LAB_1008_ef74;
      uVar14 = 0x2ae0;
LAB_1008_ef69:
      uVar8 = MESSAGEBOX(unaff_CS,0x2010,0,0,uVar14);
LAB_1008_ef74:
      return uVar8 & 0xff00;
    }
    if ((((bVar4 < 0x81) || (0x89 < bVar4)) && (bVar4 != 0x8a)) &&
       ((bVar4 != 0x8b && (bVar4 != 0x8d)))) {
      if ((bVar4 == 0x91) || (bVar4 == 0x92)) {
        local_4 = 4;
      }
      else if (bVar4 == 0x9a) {
        local_4 = 5;
      }
      else {
        if (bVar4 == 0x9c) goto LAB_1008_ee1d;
        if (bVar4 == 0x90) {
          local_4 = 7;
        }
        else {
          local_4 = bVar4 == 0xfe;
        }
      }
    }
    else {
LAB_1008_ee1d:
      local_4 = 3;
    }
    uVar8 = local_4 - 5;
    if (uVar8 != 0) {
      if (DAT_1030_0274 == 0) goto LAB_1008_ef74;
      uVar14 = 0x2b02;
      goto LAB_1008_ef69;
    }
    cVar5 = *(char *)((TakePlayer *)this)->readPtr;
    for (uVar8 = 0; (cVar5 != -0x65 && (uVar8 < 0xd)); uVar8 = uVar8 + 1) {
      ((TakePlayer *)this)->argString[uVar8 - 8] = *(byte *)((TakePlayer *)this)->readPtr;
      ppvVar1 = &((TakePlayer *)this)->readPtr;
      uVar10 = *(uint *)ppvVar1;
      *(uint *)ppvVar1 = *(uint *)ppvVar1 + 1;
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + (-(uint)(0xfffe < uVar10) & 0x6c);
      cVar5 = *(char *)((TakePlayer *)this)->readPtr;
    }
    pcVar12 = unaff_CS;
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
                    /* WARNING: Load size is inaccurate */
    pbVar6 = ((TakePlayer *)this)->readPtr;
    uVar14 = *(undefined2 *)((int)&((TakePlayer *)this)->readPtr + 2);
    ppvVar1 = &((TakePlayer *)this)->readPtr;
    iVar9 = *(int *)ppvVar1;
    *(int *)ppvVar1 = *(int *)ppvVar1 + 1;
    if (iVar9 == -1) {
      piVar2 = (int *)((int)&((TakePlayer *)this)->readPtr + 2);
      *piVar2 = *piVar2 + 0x6c;
    }
    bVar4 = *pbVar6;
    uVar8 = CONCAT11((char)((uint)pbVar6 >> 8),bVar4);
    unaff_CS = pcVar12;
  } while( true );
}


