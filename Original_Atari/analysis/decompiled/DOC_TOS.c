/*
 * Defender of the Crown (Atari ST, 1987): DOC.TOS decompiled by Ghidra 11.2.1
 * (headless, 68000), for the Spectrum Next port. Not compilable: a reading aid,
 * beside the disassembly (analysis/disasm/DOC_TOS.s, text-relative addresses).
 *
 * The program as it runs: its text at 0, then its BSS, then its data (Megamax C
 * moves the data up past the BSS at start-up), A4 = $18BDC between them, A5 = 0
 * (the jump table). Data and BSS are named by their offset from A4: B_1352 is
 * -$1352(a4), D_1ece is $1ECE(a4). A string's address appears as a word (its
 * low 16 bits), noted with the string. Functions are f_<address>, or their names
 * where known. Megamax passes words on the stack: Ghidra leaves out a lone
 * constant argument, and sometimes joins two (param_1._2_2_ and the like).
 */

// ---------------------------------------- f_354 @ 00000000

void f_354(int param_1)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  undefined *puVar5;
  undefined *puVar6;
  int iVar7;
  ushort uVar4;
  
  iVar1 = *(int *)(param_1 + 0x1c) + *(int *)(param_1 + 0x14) + *(int *)(param_1 + 0xc) + 0x2100;
  uVar2 = param_1 + iVar1 & 0xfffffffe;
  *(int *)(uVar2 - 4) = iVar1;
  *(int *)(uVar2 - 8) = param_1;
  *(undefined2 *)(uVar2 - 10) = 0;
  *(undefined2 *)(uVar2 - 0xc) = 0x4a;
  __m68k_trap(1);
  puVar5 = *(undefined **)(param_1 + 0x18);
  puVar6 = (undefined *)(*(int *)(param_1 + 0x1c) + *(int *)(param_1 + 0x18));
  uVar3 = *(int *)(param_1 + 0x14) - 1;
  if (uVar3 != 0 && 0 < *(int *)(param_1 + 0x14)) {
    do {
      puVar5 = puVar5 + -1;
      puVar6 = puVar6 + -1;
      *puVar6 = *puVar5;
      uVar4 = (short)uVar3 - 1;
      uVar3 = (uint)uVar4;
    } while (uVar4 != 0xffff);
  }
  uVar3 = *(int *)(param_1 + 0x1c) - 1;
  puVar5 = *(undefined **)(param_1 + 0x10);
  do {
    *puVar5 = 0;
    uVar4 = (short)uVar3 - 1;
    uVar3 = (uint)uVar4;
    puVar5 = puVar5 + 1;
  } while (uVar4 != 0xffff);
  iVar7 = *(int *)(param_1 + 0x1c) + *(int *)(param_1 + 0x10);
  *(int *)(iVar7 + -4) = param_1;
  iVar1 = *(int *)(param_1 + 8);
  *(undefined4 *)(uVar2 - 4) = 0x3c8;
  (*(code *)(iVar1 + 0x1e6))();
  *(int *)(uVar2 - 4) = *(int *)(iVar7 + -4) + 0x80;
  *(undefined4 *)(uVar2 - 8) = 0x3d4;
  f_37ba();
  *(undefined4 *)(uVar2 - 4) = *(undefined4 *)(iVar7 + -10);
  *(undefined2 *)(uVar2 - 6) = *(undefined2 *)(iVar7 + -6);
  *(undefined4 *)(uVar2 - 10) = 0x3e2;
  f_35fe();
  *(undefined2 *)(uVar2 - 2) = 0;
  *(undefined4 *)(uVar2 - 6) = 0x3ec;
  f_6566();
  *(undefined2 *)(uVar2 - 4) = 0x41;
  *(undefined2 *)(uVar2 - 6) = 2;
  __m68k_trap(1);
  return;
}


// ---------------------------------------- f_3054 @ 00000006

short f_3054(void)

{
  short sVar1;
  short sVar2;
  undefined2 uVar3;
  short sStack_c;
  short sStack_a;
  short sStack_6;
  
  sStack_a = 0;
  uVar3 = 0;
  sStack_c = 0;
  B_1160 = 1;
  f_f442(0);
  while ((sStack_c == 0 && (B_1160 != 0))) {
    sStack_6 = f_2eb4();
    if (sStack_6 == 1) {
      uVar3 = 0;
    }
    if (sStack_6 == 6) {
      sStack_6 = 1;
      uVar3 = B_1162;
    }
    if (sStack_6 == 1) {
      sVar2 = f_220e(uVar3);
      if (sVar2 != -1) {
        if (((sVar2 == 1) && (sVar1 = f_5bd2(), sVar1 != 0)) &&
           (sVar1 = f_e604(*(undefined2 *)(&B_50 + (short)(B_1cf6 * 10))),
           sVar1 == 0)) {
          sStack_a = sStack_a + 2;
        }
        else if ((sVar2 == 1) || (sVar2 == 8)) {
          sStack_a = sStack_a + 1;
        }
        else if (sVar2 == 6) {
          f_666();
          sStack_c = 1;
        }
        else {
          sStack_c = 1;
        }
      }
    }
    else if (sStack_6 == 2) {
      sVar2 = f_ed0();
      if ((sVar2 != 0) && (sStack_a != 0)) {
        sStack_a = sStack_a + 1;
      }
    }
    else if (sStack_6 == 5) {
      B_1160 = 0;
      sStack_a = sStack_a + 1;
    }
    else if (sStack_6 == 4) {
      f_d550();
      if (sStack_a < 3) {
        sStack_a = sStack_a + 1;
      }
    }
    else if (sStack_6 == 3) {
      f_f1c8();
    }
    if (4 < sStack_a) {
      sStack_c = 1;
    }
  }
  return sStack_c;
}


// ---------------------------------------- f_4dee @ 0000000c

short f_4dee(undefined4 param_11)

{
  B_133e = param_11._0_2_ + 1;
  do {
  } while (B_133e != 0);
  return B_133e;
}


// ---------------------------------------- f_564 @ 00000012

void f_564(undefined4 param_1)

{
  *(undefined2 *)(&B_196a + (short)(param_1._0_2_ * 0x28)) = param_1._2_2_;
  *(undefined2 *)(&B_50 + (short)(param_1._0_2_ * 10)) =
       *(undefined2 *)(&B_52 + (short)(param_1._0_2_ * 10));
  *(undefined2 *)(&B_52 + (short)(param_1._0_2_ * 10)) = param_1._2_2_;
  return;
}


// ---------------------------------------- f_5b48 @ 00000018

void f_5b48(undefined4 param_1)

{
  short sStack_6;
  
  for (sStack_6 = 1; sStack_6 < 0x13; sStack_6 = sStack_6 + 1) {
    if (*(short *)((int)&B_1cd8 + (int)(short)(sStack_6 * 0x2e)) == param_1._0_2_) {
      *(undefined2 *)((int)&B_1cd8 + (int)(short)(sStack_6 * 0x2e)) = param_1._2_2_;
    }
  }
  return;
}


// ---------------------------------------- f_4efc @ 0000001e

undefined2 f_4efc(undefined4 param_11)

{
  undefined2 uStack_6;
  
  if (param_11._0_2_ == 0) {
    uStack_6 = 0xffff;
  }
  else if (param_11._0_2_ == 5) {
    uStack_6 = 0;
  }
  else if (param_11._0_2_ == 6) {
    if (B_1430 < 0x4b) {
      uStack_6 = 1;
    }
    else {
      uStack_6 = 0xb;
    }
  }
  else if (param_11._0_2_ == 7) {
    if (B_1430 < 0x62) {
      uStack_6 = 2;
    }
    else {
      uStack_6 = 0xc;
    }
  }
  else if (param_11._0_2_ == 8) {
    uStack_6 = 3;
  }
  else if (param_11._0_2_ == 9) {
    if (B_1430 < 0x61) {
      uStack_6 = 4;
    }
    else {
      uStack_6 = 0xd;
    }
  }
  else if (param_11._0_2_ == 10) {
    if (B_1430 < 0x70) {
      uStack_6 = 5;
    }
    else {
      uStack_6 = 0xe;
    }
  }
  else if (param_11._0_2_ == 0xb) {
    if (B_1430 < 0x95) {
      uStack_6 = 6;
    }
    else {
      uStack_6 = 0xf;
    }
  }
  else if (param_11._0_2_ == 0xc) {
    uStack_6 = 7;
  }
  else if (param_11._0_2_ == 0xd) {
    if (B_1430 < 0x83) {
      uStack_6 = 8;
    }
    else {
      uStack_6 = 0x10;
    }
  }
  else if (param_11._0_2_ == 0xe) {
    if (B_1430 < 0x7f) {
      uStack_6 = 9;
    }
    else {
      uStack_6 = 0x11;
    }
  }
  else if (param_11._0_2_ == 0xf) {
    if (B_1430 < 0x8a) {
      uStack_6 = 10;
    }
    else {
      uStack_6 = 0x12;
    }
  }
  else {
    uStack_6 = 0xffff;
  }
  return uStack_6;
}


// ---------------------------------------- f_56f6 @ 00000024

void f_56f6(undefined4 param_1,undefined4 param_2)

{
  short sVar1;
  
  sVar1 = *(short *)((int)&B_1532 + (int)(short)(param_1._0_2_ * 0x22));
  if (sVar1 != -1) {
    *(undefined2 *)(&B_196e + (short)(sVar1 * 0x28)) = 0xffff;
  }
  *(short *)(&B_196e + (short)(param_1._2_2_ * 0x28)) = param_1._0_2_;
  *(short *)((int)&B_1532 + (int)(short)(param_1._0_2_ * 0x22)) = param_1._2_2_;
  *(undefined2 *)((int)&B_1530 + (int)(short)(param_1._0_2_ * 0x22)) =
       *(undefined2 *)(&B_196c + (short)(param_1._2_2_ * 0x28));
  *(undefined2 *)((int)&B_152e + (int)(short)(param_1._0_2_ * 0x22)) = param_2._0_2_;
  return;
}


// ---------------------------------------- f_6a04 @ 0000002a

undefined8 f_6a04(uint *param_1,ushort *param_2)

{
  ushort uVar1;
  undefined4 in_D0;
  undefined4 in_D1;
  ushort uVar2;
  uint uVar3;
  ushort uVar4;
  ushort uVar5;
  uint uVar6;
  uint uVar7;
  bool bVar8;
  
  B_23d0 = 0;
  uVar6 = CONCAT22((short)((*param_1 << 0xb) >> 0x10),
                   *(ushort *)(param_1 + 1) >> 5 | (ushort)(*param_1 << 0xb)) | 0x80000000;
  uVar4 = (short)*(ushort *)param_1 >> 4 & 0x7ff;
  if (uVar4 == 0) {
    uVar6 = 0;
  }
  uVar7 = CONCAT22((short)((uint)(*(int *)param_2 << 0xb) >> 0x10),
                   param_2[2] >> 5 | (ushort)(*(int *)param_2 << 0xb)) | 0x80000000;
  uVar2 = (short)*param_2 >> 4 & 0x7ff;
  if (uVar2 == 0) {
    uVar7 = 0;
  }
  uVar1 = *(ushort *)param_1;
  uVar6 = uVar6 >> 1;
  uVar7 = uVar7 >> 1;
  uVar3 = uVar6;
  uVar5 = uVar4;
  if ((uVar4 <= uVar2) && ((uVar4 != uVar2 || (uVar6 < uVar7)))) {
    *(ushort *)param_1 = *param_2;
    uVar3 = uVar7;
    uVar7 = uVar6;
    uVar5 = uVar2;
    uVar2 = uVar4;
  }
  if (uVar7 != 0) {
    uVar2 = uVar5 - uVar2;
    if (uVar2 != 0) {
      if (0x1f < (short)uVar2) goto LAB_00006a98;
      uVar7 = uVar7 >> (uVar2 & 0x3f);
    }
    if (((uVar1 ^ *param_2) & 0x8000) != 0) {
      uVar7 = -uVar7;
    }
    uVar3 = uVar7 + uVar3;
  }
LAB_00006a98:
  *param_2 = B_23d0 ^ *param_2;
  if ((uVar3 & 0xffffff00) == 0) {
    uVar6 = 0;
    uVar7 = 0;
  }
  else {
    do {
      uVar4 = uVar5;
      bVar8 = -1 < (int)uVar3;
      uVar3 = uVar3 << 1;
      uVar5 = uVar4 - 1;
    } while (bVar8);
    for (; ((uVar4 = uVar4 + 1, (uVar3 & 0x100) != 0 && ((uVar3 & 0x2ff) != 0)) &&
           (bVar8 = 0xfffffeff < uVar3, uVar3 = uVar3 + 0x100, bVar8)); uVar3 = uVar3 >> 1) {
    }
    uVar6 = uVar3 & 0xfffffe00;
    uVar2 = (ushort)((uVar6 >> 4) >> 8);
    uVar7 = CONCAT22(uVar2,*(ushort *)param_1 & 0x8000 |
                           (uVar4 & 0x7ff) << 4 | (ushort)(uVar3 >> 0x1c)) << 0x10 | (uint)uVar2;
  }
  *param_1 = uVar7;
  param_1[1] = (uint)(ushort)((short)uVar6 << 4) << 0x10;
  return CONCAT44(in_D0,in_D1);
}


// ---------------------------------------- pointer_show @ 00000030

void pointer_show(void)

{
  B_1412 = 1000;
  B_1410 = 1000;
  B_1436 = B_1436 + 1;
  xbios();
  return;
}


// ---------------------------------------- f_3472 @ 00000036

short f_3472(void)

{
  short sVar1;
  
  sVar1 = f_34f4();
  if (sVar1 == 0) {
    B_132a = 100;
    sVar1 = 1;
  }
  else if (sVar1 == 1) {
    B_132a = 1;
    B_132c = 1;
    sVar1 = 1;
  }
  else if (sVar1 == 2) {
    B_132a = 0;
    sVar1 = 0;
  }
  return sVar1;
}


// ---------------------------------------- random @ 0000003c

undefined4 random(undefined4 param_11)

{
  undefined4 uVar1;
  
  uVar1 = xbios();
  f_6d84(param_11._0_2_);
  return uVar1;
}


// ---------------------------------------- f_738a @ 00000042

short f_738a(int *param_1)

{
  undefined2 uStack_6;
  
  uStack_6 = 0;
  while (('/' < *(char *)*param_1 && (*(char *)*param_1 < ':'))) {
    uStack_6 = (short)*(char *)*param_1 + uStack_6 * 10 + -0x30;
    *param_1 = *param_1 + 1;
  }
  return uStack_6;
}


// ---------------------------------------- f_6840 @ 00000048

undefined8 f_6840(void)

{
  ushort uVar1;
  uint unaff_D2;
  ushort unaff_D3w;
  ushort uVar2;
  uint *in_A0;
  bool bVar3;
  undefined8 in_stack_00000000;
  
  if ((unaff_D2 & 0xffffff00) == 0) {
    uVar2 = 0;
  }
  else {
    do {
      uVar2 = unaff_D3w;
      bVar3 = -1 < (int)unaff_D2;
      unaff_D2 = unaff_D2 << 1;
      unaff_D3w = uVar2 - 1;
    } while (bVar3);
    for (; ((uVar2 = uVar2 + 1, (unaff_D2 & 0x100) != 0 && ((unaff_D2 & 0x2ff) != 0)) &&
           (bVar3 = 0xfffffdff < unaff_D2, unaff_D2 = unaff_D2 + 0x200, bVar3));
        unaff_D2 = unaff_D2 >> 1) {
    }
  }
  uVar1 = (ushort)((unaff_D2 >> 1) >> 8);
  *in_A0 = CONCAT22(uVar1,*(ushort *)in_A0 & 0x8000 |
                          (uVar2 & 0xff) << 7 | (ushort)(byte)(unaff_D2 >> 0x19)) << 0x10 |
           (uint)uVar1;
  return in_stack_00000000;
}


// ---------------------------------------- f_6fc @ 0000004e

void f_6fc(int param_1,int param_2)

{
  *(short *)(param_2 + 4) = *(short *)(param_1 + 4) + *(short *)(param_2 + 4);
  *(undefined2 *)(param_1 + 4) = 0;
  *(short *)(param_2 + 6) = *(short *)(param_1 + 6) + *(short *)(param_2 + 6);
  *(undefined2 *)(param_1 + 6) = 0;
  *(short *)(param_2 + 8) = *(short *)(param_1 + 8) + *(short *)(param_2 + 8);
  *(undefined2 *)(param_1 + 8) = 0;
  return;
}


// ---------------------------------------- f_4e26 @ 00000054

void f_4e26(void)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  pic_slot();
  uVar1 = pic_slot();
  uVar2 = pic_slot();
  f_47e2(0,10,0x21,0x8c,uVar1);
  f_48d0(uVar2,0x39,0x21,10);
  pointer_show();
  f_4d6a();
  pointer_hide();
  f_47e2(uVar2,0x8c,0x21,10);
  f_4caa();
  slot_forget();
  slot_forget();
  f_4efc();
  return;
}


// ---------------------------------------- pic_slot @ 0000005a

undefined4 pic_slot(undefined4 param_11)

{
  undefined4 uVar1;
  short sVar2;
  short sStack_6;
  
  if (*(short *)((int)&B_498 + (int)(short)(param_11._0_2_ * 0x10)) == -1) {
    for (sStack_6 = 0; sStack_6 < B_1342; sStack_6 = sStack_6 + 1) {
      if (*(short *)((int)&B_1324 + (int)(short)(sStack_6 * 6)) == param_11._0_2_) {
        *(short *)((int)&B_498 + (int)(short)(param_11._0_2_ * 0x10)) = sStack_6;
        return CONCAT22((short)((uint)(param_11._0_2_ * 0x10) >> 0x10),sStack_6);
      }
    }
    sVar2 = slot_choose();
    if (param_11._0_2_ < B_1334) {
      unpack_nqo((short)((uint)*(undefined4 *)(&B_1402 + (short)(param_11._0_2_ << 2)) >>
                          0x10));
    }
    else {
      load_nqo();
      f_3ee2((short)*(undefined4 *)((int)&B_48e + (int)(short)(param_11._0_2_ * 0x10)),
                   (short)B_1356);
      unpack_nqo((short)((uint)B_1356 >> 0x10));
    }
    *(short *)((int)&B_1324 + (int)(short)(sVar2 * 6)) = param_11._0_2_;
    *(short *)((int)&B_498 + (int)(short)(param_11._0_2_ * 0x10)) = sVar2;
    uVar1 = CONCAT22((short)((uint)(param_11._0_2_ * 0x10) >> 0x10),sVar2);
  }
  else {
    uVar1 = CONCAT22((short)((uint)(param_11._0_2_ * 0x10) >> 0x10),
                     *(undefined2 *)((int)&B_498 + (int)(short)(param_11._0_2_ * 0x10)));
  }
  return uVar1;
}


// ---------------------------------------- f_5b0 @ 00000060

void f_5b0(undefined4 param_11)

{
  *(undefined2 *)(&B_196a + (short)(param_11._0_2_ * 0x28)) =
       *(undefined2 *)(&B_196c + (short)(param_11._0_2_ * 0x28));
  *(undefined2 *)(&B_50 + (short)(param_11._0_2_ * 10)) =
       *(undefined2 *)(&B_196c + (short)(param_11._0_2_ * 0x28));
  *(undefined2 *)(&B_52 + (short)(param_11._0_2_ * 10)) =
       *(undefined2 *)(&B_196c + (short)(param_11._0_2_ * 0x28));
  return;
}


// ---------------------------------------- wait_release @ 00000066

short wait_release(void)

{
  while (B_1432 != 0) {
    read_mouse();
  }
  return B_1432;
}


// ---------------------------------------- f_5bd2 @ 0000006c

uint f_5bd2(undefined4 param_11)

{
  return CONCAT22((short)((uint)(param_11._0_2_ * 0x28) >> 0x10),
                  (ushort)(byte)-(*(short *)(&B_196a + (short)(param_11._0_2_ * 0x28)) ==
                                 *(short *)(&B_196c + (short)(param_11._0_2_ * 0x28)))) &
         0xffff0001;
}


// ---------------------------------------- f_5c04 @ 00000072

undefined4 f_5c04(undefined4 param_11)

{
  return CONCAT22((short)((uint)(*(short *)(&B_196c + (short)(param_11._0_2_ * 0x28)) * 0x2e)
                         >> 0x10),
                  (ushort)(*(short *)((int)&B_1cd8 +
                                     (int)(short)(*(short *)(&B_196c +
                                                            (short)(param_11._0_2_ * 0x28)) * 0x2e))
                          != param_11._0_2_));
}


// ---------------------------------------- f_52f2 @ 00000078

undefined2 f_52f2(void)

{
  undefined2 uVar1;
  short sVar2;
  short sStack_6;
  
  if (B_132a == 1) {
    uVar1 = 1;
  }
  else {
    sVar2 = f_537c();
    if (sVar2 == 0) {
      sVar2 = f_5c04();
      if (sVar2 == 0) {
        for (sStack_6 = 1; sStack_6 < 7; sStack_6 = sStack_6 + 1) {
          sVar2 = f_53bc();
          if (sVar2 != 0) {
            return 1;
          }
        }
        uVar1 = 0;
      }
      else {
        uVar1 = 1;
      }
    }
    else {
      B_132e = 1;
      uVar1 = 1;
    }
  }
  return uVar1;
}


// ---------------------------------------- f_9ea @ 0000007e
// decompile failed: 
Low-level Error: Cannot properly adjust input varnodes

// ---------------------------------------- f_565a @ 00000084

void f_565a(undefined4 param_11)

{
  short sStack_6;
  
  for (sStack_6 = 1; sStack_6 < 7; sStack_6 = sStack_6 + 1) {
    f_54d8(param_11._0_2_);
  }
  return;
}


// ---------------------------------------- f_4542 @ 0000008a

void f_4542(int param_1,undefined4 param_11)

{
  int iVar1;
  short sStack_6;
  
  for (sStack_6 = 0; sStack_6 < param_11._0_2_; sStack_6 = sStack_6 + 1) {
    *(short *)((short)(sStack_6 << 1) + param_1) = sStack_6;
  }
  for (sStack_6 = 0; sStack_6 < param_11._0_2_; sStack_6 = sStack_6 + 1) {
    iVar1 = random();
    f_45b6(sStack_6 * 2 + (short)param_1,(short)(iVar1 << 1) + (short)param_1);
  }
  return;
}


// ---------------------------------------- f_57c8 @ 00000090

void f_57c8(undefined4 param_11)

{
  *(undefined2 *)((int)&B_1530 + (int)(short)(param_11._0_2_ * 0x22)) =
       *(undefined2 *)
        (&B_196a +
        (short)(*(short *)((int)&B_1532 + (int)(short)(param_11._0_2_ * 0x22)) * 0x28));
  return;
}


// ---------------------------------------- f_5f12 @ 00000096

void f_5f12(int param_1)

{
  bool bVar1;
  
  bVar1 = -1 < param_1;
  if (!bVar1) {
    param_1._0_2_ = 0x4b;
  }
  B_1d16 = (ushort)bVar1;
  B_1d0a = param_1._2_2_;
  B_133e = param_1._0_2_ * 0x1e;
  B_1d14 = 0;
  B_1d12 = 0;
  B_1d10 = 0;
  B_1d0e = 0;
  B_1d08 = 0;
  return;
}


// ---------------------------------------- f_5b92 @ 0000009c

byte f_5b92(undefined4 param_11)

{
  return -(param_11._0_2_ < 4) & 1;
}


// ---------------------------------------- pointer_hide @ 000000a2

void pointer_hide(void)

{
  B_1436 = B_1436 + -1;
  xbios();
  return;
}


// ---------------------------------------- f_618 @ 000000a8

void f_618(undefined4 param_1)

{
  short sStack_6;
  
  for (sStack_6 = 1; sStack_6 < 7; sStack_6 = sStack_6 + 1) {
    if ((*(short *)(&B_52 + (short)(sStack_6 * 10)) == param_1._0_2_) &&
       (sStack_6 != param_1._2_2_)) {
      f_5b0();
    }
  }
  return;
}


// ---------------------------------------- slot_forget @ 000000ae

void slot_forget(undefined4 param_11)

{
  if (param_11._0_2_ != -1) {
    *(undefined2 *)((int)&B_498 + (int)(short)(param_11._0_2_ * 0x10)) = 0xffff;
  }
  return;
}


// ---------------------------------------- f_5acc @ 000000b4

short f_5acc(undefined4 param_11)

{
  short sStack_8;
  short sStack_6;
  
  if (param_11._0_2_ == -1) {
    sStack_6 = -1;
  }
  else {
    sStack_6 = 0;
    for (sStack_8 = 1; sStack_8 < 0x13; sStack_8 = sStack_8 + 1) {
      if (*(short *)((int)&B_1cd8 + (int)(short)(sStack_8 * 0x2e)) == param_11._0_2_) {
        sStack_6 = *(short *)((int)&B_1cd2 + (int)(short)(sStack_8 * 0x2e)) + sStack_6;
      }
    }
    *(short *)(&B_1960 + (short)(param_11._0_2_ * 0x28)) = sStack_6;
  }
  return sStack_6;
}


// ---------------------------------------- f_430c @ 000000ba

void f_430c(undefined4 param_1)

{
  short sVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  
  sVar1 = 7;
  puVar2 = (undefined4 *)(*(int *)((int)&B_1328 + (int)(short)(param_1._0_2_ * 6)) + 32000);
  puVar3 = (undefined4 *)(*(int *)((int)&B_1328 + (int)(short)(param_1._2_2_ * 6)) + 32000);
  do {
    *puVar3 = *puVar2;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
  } while (sVar1 != -1);
  return;
}


// ---------------------------------------- f_5c6c @ 000000c0

short f_5c6c(undefined4 param_1)

{
  short sVar1;
  
  param_1._2_2_ = param_1._2_2_ - param_1._0_2_;
  sVar1 = xbios(param_1._2_2_);
  f_6d84(param_1._2_2_);
  return param_1._0_2_ + sVar1;
}


// ---------------------------------------- f_5cac @ 000000c6

void f_5cac(uint param_1,undefined4 *param_2,int param_3)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  
  puVar2 = (undefined4 *)((param_1 >> 0x10) * 0xa0 + param_3);
  do {
    *param_2 = *puVar2;
    param_2[1] = puVar2[1];
    param_2[2] = puVar2[2];
    param_2[3] = puVar2[3];
    param_2[4] = puVar2[4];
    param_2[5] = puVar2[5];
    param_2[6] = puVar2[6];
    param_2[7] = puVar2[7];
    param_2[8] = puVar2[8];
    param_2[9] = puVar2[9];
    param_2[10] = puVar2[10];
    param_2[0xb] = puVar2[0xb];
    param_2[0xc] = puVar2[0xc];
    param_2[0xd] = puVar2[0xd];
    param_2[0xe] = puVar2[0xe];
    param_2[0xf] = puVar2[0xf];
    param_2[0x10] = puVar2[0x10];
    param_2[0x11] = puVar2[0x11];
    param_2[0x12] = puVar2[0x12];
    param_2[0x13] = puVar2[0x13];
    param_2[0x14] = puVar2[0x14];
    param_2[0x15] = puVar2[0x15];
    param_2[0x16] = puVar2[0x16];
    param_2[0x17] = puVar2[0x17];
    param_2[0x18] = puVar2[0x18];
    param_2[0x19] = puVar2[0x19];
    param_2[0x1a] = puVar2[0x1a];
    param_2[0x1b] = puVar2[0x1b];
    param_2[0x1c] = puVar2[0x1c];
    param_2[0x1d] = puVar2[0x1d];
    param_2[0x1e] = puVar2[0x1e];
    param_2[0x1f] = puVar2[0x1f];
    param_2[0x20] = puVar2[0x20];
    param_2[0x21] = puVar2[0x21];
    param_2[0x22] = puVar2[0x22];
    param_2[0x23] = puVar2[0x23];
    param_2[0x24] = puVar2[0x24];
    param_2[0x25] = puVar2[0x25];
    puVar3 = puVar2 + 0x27;
    puVar1 = param_2 + 0x27;
    param_2[0x26] = puVar2[0x26];
    puVar2 = puVar2 + 0x28;
    param_2 = param_2 + 0x28;
    *puVar1 = *puVar3;
    param_1._2_2_ = param_1._2_2_ + -1;
  } while (param_1._2_2_ != -1);
  return;
}


// ---------------------------------------- f_5d26 @ 000000cc

void f_5d26(uint param_1,undefined4 *param_2,int param_3)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  
  puVar2 = (undefined4 *)((param_1 >> 0x10) * 0xa0 + param_3);
  do {
    *puVar2 = *param_2;
    puVar2[1] = param_2[1];
    puVar2[2] = param_2[2];
    puVar2[3] = param_2[3];
    puVar2[4] = param_2[4];
    puVar2[5] = param_2[5];
    puVar2[6] = param_2[6];
    puVar2[7] = param_2[7];
    puVar2[8] = param_2[8];
    puVar2[9] = param_2[9];
    puVar2[10] = param_2[10];
    puVar2[0xb] = param_2[0xb];
    puVar2[0xc] = param_2[0xc];
    puVar2[0xd] = param_2[0xd];
    puVar2[0xe] = param_2[0xe];
    puVar2[0xf] = param_2[0xf];
    puVar2[0x10] = param_2[0x10];
    puVar2[0x11] = param_2[0x11];
    puVar2[0x12] = param_2[0x12];
    puVar2[0x13] = param_2[0x13];
    puVar2[0x14] = param_2[0x14];
    puVar2[0x15] = param_2[0x15];
    puVar2[0x16] = param_2[0x16];
    puVar2[0x17] = param_2[0x17];
    puVar2[0x18] = param_2[0x18];
    puVar2[0x19] = param_2[0x19];
    puVar2[0x1a] = param_2[0x1a];
    puVar2[0x1b] = param_2[0x1b];
    puVar2[0x1c] = param_2[0x1c];
    puVar2[0x1d] = param_2[0x1d];
    puVar2[0x1e] = param_2[0x1e];
    puVar2[0x1f] = param_2[0x1f];
    puVar2[0x20] = param_2[0x20];
    puVar2[0x21] = param_2[0x21];
    puVar2[0x22] = param_2[0x22];
    puVar2[0x23] = param_2[0x23];
    puVar2[0x24] = param_2[0x24];
    puVar2[0x25] = param_2[0x25];
    puVar1 = param_2 + 0x27;
    puVar3 = puVar2 + 0x27;
    puVar2[0x26] = param_2[0x26];
    param_2 = param_2 + 0x28;
    puVar2 = puVar2 + 0x28;
    *puVar3 = *puVar1;
    param_1._2_2_ = param_1._2_2_ + -1;
  } while (param_1._2_2_ != -1);
  return;
}


// ---------------------------------------- f_5404 @ 000000d2

undefined4 f_5404(undefined4 param_1)

{
  int iVar1;
  undefined4 in_D0;
  
  iVar1 = CONCAT22((short)((uint)in_D0 >> 0x10),param_1._2_2_) << 1;
  return CONCAT22((short)((uint)iVar1 >> 0x10),
                  *(undefined2 *)(&B_149a + (int)(short)iVar1 + param_1._0_2_ * 0xe));
}


// ---------------------------------------- f_50fc @ 000000d8

void f_50fc(undefined4 param_1)

{
  bool bVar1;
  ushort uVar2;
  
  bVar1 = param_1._0_2_ / 1000 != 0;
  if (bVar1) {
    draw_letter(param_1._2_2_);
  }
  uVar2 = (ushort)bVar1;
  if (((short)((param_1._0_2_ % 1000) / 100) != 0) || (uVar2 != 0)) {
    draw_letter(param_1._2_2_);
    uVar2 = 1;
  }
  if (((short)((param_1._0_2_ % 1000) % 100) / 10 != 0) || (uVar2 != 0)) {
    draw_letter(param_1._2_2_);
    uVar2 = 1;
  }
  draw_letter(param_1._2_2_);
  slot_forget(uVar2);
  return;
}


// ---------------------------------------- f_4d6a @ 000000de

short f_4d6a(void)

{
  while (B_1432 != 0) {
    read_mouse();
  }
  while (B_1432 == 0) {
    read_mouse();
  }
  return B_1432;
}


// ---------------------------------------- f_7706 @ 000000e4

int f_7706(char *param_1)

{
  char *pcVar1;
  
  for (pcVar1 = param_1; *pcVar1 != '\0'; pcVar1 = pcVar1 + 1) {
  }
  return (int)pcVar1 - (int)param_1;
}


// ---------------------------------------- wait_ticks8 @ 000000ea

int wait_ticks8(undefined4 param_11)

{
  int iVar1;
  
  iVar1 = param_11._0_2_ * 8;
  B_133e = (short)iVar1;
  do {
    iVar1 = CONCAT22((short)((uint)iVar1 >> 0x10),B_133e);
  } while (B_133e != 0);
  return iVar1;
}


// ---------------------------------------- strcat @ 000000f0

char * strcat(char *param_1,char *param_2)

{
  char cVar1;
  char *pcVar2;
  char *pcVar3;
  
  pcVar2 = param_1;
  do {
    pcVar3 = pcVar2;
    pcVar2 = pcVar3 + 1;
  } while (*pcVar3 != '\0');
  do {
    cVar1 = *param_2;
    *pcVar3 = cVar1;
    param_2 = param_2 + 1;
    pcVar3 = pcVar3 + 1;
  } while (cVar1 != '\0');
  return param_1;
}


// ---------------------------------------- draw_letter @ 000000f6

void draw_letter(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  
  uVar1 = pic_slot();
  if (B_1438 == 0) {
    if (0xf < param_1._2_2_) {
      param_1._0_2_ = param_1._0_2_ + 10;
    }
    stencil_copy(CONCAT22(uVar1,param_2._0_2_),(param_1._0_2_ >> 5) << 3,7);
  }
  else {
    f_48d0(param_2._0_2_,0x21);
  }
  return;
}


// ---------------------------------------- f_54d8 @ 000000fc

void f_54d8(undefined4 param_1,undefined4 param_2)

{
  if ((((0 < param_1._0_2_) && (param_1._0_2_ < 7)) && (0 < param_1._2_2_)) &&
     ((param_1._2_2_ < 7 && (param_1._0_2_ != param_1._2_2_)))) {
    *(short *)(&B_149a + (int)(short)(param_1._2_2_ << 1) + param_1._0_2_ * 0xe) =
         param_2._0_2_ +
         *(short *)(&B_149a + (int)(short)(param_1._2_2_ << 1) + param_1._0_2_ * 0xe);
    if (*(short *)(&B_149a + (int)(short)(param_1._2_2_ << 1) + param_1._0_2_ * 0xe) < -10) {
      *(undefined2 *)(&B_149a + (int)(short)(param_1._2_2_ << 1) + param_1._0_2_ * 0xe) =
           0xfff6;
    }
    if (10 < *(short *)(&B_149a + (int)(short)(param_1._2_2_ << 1) + param_1._0_2_ * 0xe)) {
      *(undefined2 *)(&B_149a + (int)(short)(param_1._2_2_ << 1) + param_1._0_2_ * 0xe) = 10;
    }
  }
  return;
}


// ---------------------------------------- gemdos @ 00000102

void gemdos(void)

{
  undefined4 in_A1;
  undefined4 unaff_A2;
  undefined4 in_stack_00000000;
  
  B_252a = in_A1;
  B_252e = unaff_A2;
  B_2532 = in_stack_00000000;
  __m68k_trap(1);
  return;
}


// ---------------------------------------- f_108 @ 00000108

undefined8 f_108(void)

{
  uint uVar1;
  ushort uVar2;
  uint unaff_D2;
  uint uVar3;
  ushort unaff_D3w;
  ushort uVar4;
  uint *in_A0;
  bool bVar5;
  undefined8 in_stack_00000000;
  
  if ((unaff_D2 & 0xffffff00) == 0) {
    uVar1 = 0;
    uVar3 = 0;
  }
  else {
    do {
      uVar4 = unaff_D3w;
      bVar5 = -1 < (int)unaff_D2;
      unaff_D2 = unaff_D2 << 1;
      unaff_D3w = uVar4 - 1;
    } while (bVar5);
    for (; ((uVar4 = uVar4 + 1, (unaff_D2 & 0x100) != 0 && ((unaff_D2 & 0x2ff) != 0)) &&
           (bVar5 = 0xfffffeff < unaff_D2, unaff_D2 = unaff_D2 + 0x100, bVar5));
        unaff_D2 = unaff_D2 >> 1) {
    }
    uVar1 = unaff_D2 & 0xfffffe00;
    uVar2 = (ushort)((uVar1 >> 4) >> 8);
    uVar3 = CONCAT22(uVar2,*(ushort *)in_A0 & 0x8000 |
                           (uVar4 & 0x7ff) << 4 | (ushort)(unaff_D2 >> 0x1c)) << 0x10 | (uint)uVar2;
  }
  *in_A0 = uVar3;
  in_A0[1] = (uint)(ushort)((short)uVar1 << 4) << 0x10;
  return in_stack_00000000;
}


// ---------------------------------------- f_6b08 @ 0000010e
// decompile failed: 
Low-level Error: Cannot properly adjust input varnodes

// ---------------------------------------- f_4d26 @ 00000114

void f_4d26(void)

{
  read_mouse();
  return;
}


// ---------------------------------------- f_6c2a @ 0000011a

void f_6c2a(int *param_1,char *param_2,short *param_3,undefined4 param_11)

{
  ushort uVar1;
  bool bVar2;
  int iVar3;
  uint uVar4;
  char cVar6;
  short sVar5;
  uint uVar7;
  short sVar8;
  int iVar9;
  char *pcVar10;
  char *pcVar11;
  int iStack_12;
  int iStack_e;
  short sStack_a;
  char *pcStack_8;
  
  sStack_a = 0;
  pcStack_8 = param_2;
  B_23d8 = *param_1;
  B_23d4 = param_1[1];
  sVar8 = 0;
  iStack_12 = B_23d8;
  iStack_e = B_23d4;
LAB_00006c62:
  do {
    uVar1 = iStack_12._0_2_ >> 4 & 0x7ff;
    if (uVar1 == 0) {
      sStack_a = sStack_a + 1;
LAB_00006cf0:
      if (sStack_a == 0) {
        iVar9 = param_11._0_2_ + 1;
        if (*pcStack_8 == '0') {
          iVar9 = param_11._0_2_ + 2;
        }
        pcVar11 = pcStack_8 + iVar9 + -1;
        *pcVar11 = *pcVar11 + '\x05';
        while ('9' < *pcVar11) {
          *pcVar11 = *pcVar11 + -10;
          pcVar11 = pcVar11 + -1;
          *pcVar11 = *pcVar11 + '\x01';
        }
        pcVar10 = pcStack_8;
        pcVar11 = pcStack_8;
        if (*pcStack_8 == '0') {
          do {
            cVar6 = pcVar11[1];
            *pcVar10 = cVar6;
            pcVar10 = pcVar10 + 1;
            pcVar11 = pcVar11 + 1;
          } while (cVar6 != '\0');
          sVar8 = sVar8 + -1;
        }
        pcStack_8[param_11._0_2_] = '\0';
      }
      else {
        for (iVar9 = 0; iVar9 < param_11._0_2_; iVar9 = iVar9 + 1) {
          *pcStack_8 = '0';
          pcStack_8 = pcStack_8 + 1;
        }
        *pcStack_8 = '\0';
      }
      *param_3 = sVar8;
      return;
    }
    sVar5 = uVar1 - 0x3ff;
    if (0 < sVar5) {
      sVar8 = sVar8 + 1;
      f_68da(&iStack_12,&B_23be);
      goto LAB_00006c62;
    }
    if (-4 < sVar5) {
      uVar7 = CONCAT22((short)((uint)(iStack_12 << 0xb) >> 0x10),
                       iStack_e._0_2_ >> 5 | (ushort)(iStack_12 << 0xb)) | 0x80000000;
      if (sVar5 != 0) {
        uVar7 = uVar7 >> (-sVar5 & 0x3fU);
      }
      cVar6 = '0';
      iVar9 = uVar7 << 1;
      if ((int)uVar7 < 0) {
        cVar6 = '1';
      }
      *param_2 = cVar6;
      pcVar11 = param_2 + 1;
      sVar5 = param_11._0_2_;
      do {
        bVar2 = iVar9 < 0;
        uVar7 = iVar9 * 2;
        iVar3 = iVar9 << 2;
        uVar4 = iVar9 * 8;
        iVar9 = iVar9 * 10;
        pcVar10 = pcVar11 + 1;
        *pcVar11 = bVar2 + ((bVar2 << 1 | (int)uVar7 < 0) * '\x02' | iVar3 < 0) +
                   CARRY4(uVar7,uVar4) + '0';
        sVar5 = sVar5 + -1;
        pcVar11 = pcVar10;
      } while (sVar5 != -1);
      *pcVar10 = '\0';
      goto LAB_00006cf0;
    }
    sVar8 = sVar8 + -1;
    f_6958(&iStack_12,&B_23be);
  } while( true );
}


// ---------------------------------------- f_73de @ 00000120

int f_73de(char *param_1,undefined4 *param_2)

{
  char cVar1;
  short sVar3;
  int iVar2;
  short sVar4;
  uint uVar5;
  short unaff_D7w;
  char *pcVar6;
  char *pcVar7;
  int *piVar8;
  ushort uStack_1e;
  short sStack_1c;
  char cStack_15;
  char *pcStack_14;
  char *pcStack_10;
  char *pcStack_c;
  char *pcStack_8;
  
  pcStack_8 = param_1;
  pcVar7 = (char *)*param_2;
  piVar8 = param_2 + 1;
  while (*pcVar7 != '\0') {
    for (; (*pcVar7 != '\0' && (*pcVar7 != '%')); pcVar7 = pcVar7 + 1) {
      *param_1 = *pcVar7;
      param_1 = param_1 + 1;
    }
    if (*pcVar7 == '%') {
      pcStack_14 = pcVar7 + 1;
      sStack_1c = 0x100;
      cStack_15 = ' ';
      cVar1 = *pcStack_14;
      if (cVar1 == '-') {
        pcStack_14 = pcVar7 + 2;
      }
      if (*pcStack_14 == '0') {
        cStack_15 = '0';
        pcStack_14 = pcStack_14 + 1;
      }
      sVar3 = f_738a(&pcStack_14);
      if (*pcStack_14 == '.') {
        pcStack_14 = pcStack_14 + 1;
        sStack_1c = f_738a(&pcStack_14);
      }
      pcVar6 = pcStack_14;
      if (*pcStack_14 == 'l') {
        pcVar6 = pcStack_14 + 1;
      }
      uStack_1e = (ushort)(*pcStack_14 == 'l');
      pcVar7 = pcVar6;
      if (*pcVar6 != '\0') {
        pcVar7 = pcVar6 + 1;
        unaff_D7w = (short)*pcVar6;
      }
      pcStack_c = param_1;
      if ((((unaff_D7w == 100) || (unaff_D7w == 0x6f)) || (unaff_D7w == 0x78)) ||
         (unaff_D7w == 0x75)) {
        if (uStack_1e == 0) {
          iVar2 = (int)*(short *)piVar8;
        }
        else {
          iVar2 = *piVar8;
        }
        f_7046(CONCAT22(unaff_D7w,uStack_1e),&param_1,iVar2);
        if (uStack_1e == 0) {
          sVar4 = 2;
        }
        else {
          sVar4 = 4;
        }
        piVar8 = (int *)((int)sVar4 + (int)piVar8);
      }
      else if (unaff_D7w == 99) {
        *param_1 = *(char *)((int)piVar8 + 1);
        piVar8 = (int *)((int)piVar8 + 2);
        param_1 = param_1 + 1;
      }
      else if (unaff_D7w == 0x73) {
        pcStack_10 = (char *)*piVar8;
        piVar8 = piVar8 + 1;
        while ((sStack_1c != 0 && (*pcStack_10 != '\0'))) {
          *param_1 = *pcStack_10;
          sStack_1c = sStack_1c + -1;
          param_1 = param_1 + 1;
          pcStack_10 = pcStack_10 + 1;
        }
      }
      else if (((unaff_D7w == 0x65) || (unaff_D7w == 0x66)) || (unaff_D7w == 0x67)) {
        B_23d8 = *piVar8;
        B_23d4 = piVar8[1];
        f_71b2(CONCAT22(unaff_D7w,sStack_1c),&param_1,B_23d8,B_23d4);
        piVar8 = piVar8 + 2;
      }
      else {
        *param_1 = (char)unaff_D7w;
        param_1 = param_1 + 1;
      }
      if ((short)((short)param_1 - (short)pcStack_c) < sVar3) {
        if (cVar1 == '-') {
          sVar3 = sVar3 - ((short)param_1 - (short)pcStack_c);
          for (; sVar3 != 0; sVar3 = sVar3 + -1) {
            *param_1 = cStack_15;
            param_1 = param_1 + 1;
          }
        }
        else {
          pcVar6 = pcStack_c + (short)(sVar3 + -1);
          uVar5 = (int)param_1 - (int)pcStack_c;
          pcStack_10 = pcVar6;
          while (sVar3 = (short)uVar5, sVar3 != 0) {
            *pcStack_10 = pcStack_c[(short)(sVar3 + -1)];
            pcStack_10 = pcStack_10 + -1;
            uVar5 = (uint)(ushort)(sVar3 - 1);
          }
          while ((int)pcStack_c <= (int)pcStack_10) {
            *pcStack_c = cStack_15;
            pcStack_c = pcStack_c + 1;
          }
          param_1 = pcVar6 + 1;
        }
      }
    }
  }
  *param_1 = '\0';
  return (int)param_1 - (int)pcStack_8;
}


// ---------------------------------------- f_4caa @ 00000126

void f_4caa(void)

{
  short sVar1;
  
  f_4d04();
  sVar1 = 3;
  do {
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  f_4d18();
  return;
}


// ---------------------------------------- f_5782 @ 0000012c

short f_5782(undefined4 param_11)

{
  short sStack_6;
  
  sStack_6 = 0;
  while( true ) {
    if (3 < sStack_6) {
      return -1;
    }
    if (*(short *)((int)&B_1530 + (int)(short)(sStack_6 * 0x22)) == param_11._0_2_) break;
    sStack_6 = sStack_6 + 1;
  }
  return sStack_6;
}


// ---------------------------------------- slot_free @ 00000132

void slot_free(undefined4 param_11)

{
  short sStack_8;
  
  if (param_11._0_2_ != -1) {
    for (sStack_8 = 0; sStack_8 < B_1342; sStack_8 = sStack_8 + 1) {
      if (*(short *)((int)&B_1324 + (int)(short)(sStack_8 * 6)) == param_11._0_2_) {
        *(undefined2 *)((int)&B_1324 + (int)(short)(sStack_8 * 6)) = 0xffff;
      }
    }
    *(undefined2 *)((int)&B_498 + (int)(short)(param_11._0_2_ * 0x10)) = 0xffff;
  }
  return;
}


// ---------------------------------------- f_169e @ 00000138

undefined2 f_169e(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined2 uStack_6;
  
  if (param_3._0_2_ == 0) {
    uStack_6 = f_1c76(param_1,param_2);
  }
  else {
    uStack_6 = f_16ee(param_1,param_2);
  }
  return uStack_6;
}


// ---------------------------------------- f_48d0 @ 0000013e

void f_48d0(undefined4 param_1,uint param_2,undefined4 param_3,uint param_4)

{
  ushort uVar1;
  ushort uVar2;
  ushort uVar3;
  ushort uVar4;
  short sVar5;
  ushort uVar6;
  uint uVar7;
  ushort uVar9;
  uint uVar8;
  ushort uVar10;
  uint *puVar11;
  uint *puVar12;
  uint *puVar13;
  uint *puVar14;
  undefined4 uStack_c;
  undefined4 uStack_8;
  
  sVar5 = 0x13f - param_4._0_2_;
  if (0 < sVar5) {
    if ((short)(sVar5 - param_3._0_2_) < 0) {
      param_3._0_2_ = sVar5;
    }
    uVar10 = param_2._0_2_ & 0xf;
    uStack_8 = CONCAT22(0xffffU >> uVar10,0xffffU >> uVar10);
    puVar13 = (uint *)((param_2 & 0xffff) * 0xa0 +
                      (uint)(ushort)((param_2._0_2_ >> 4) << 3) +
                      *(int *)((int)&B_1328 + (int)(short)(param_1._0_2_ * 6)));
    puVar11 = (uint *)((param_4 & 0xffff) * 0xa0 +
                      (uint)(ushort)((param_4._0_2_ >> 4) << 3) +
                      *(int *)((int)&B_1328 + (int)(short)(param_1._2_2_ * 6)));
    sVar5 = -1;
    uVar1 = uVar10 + param_3._0_2_ & 0xf;
    if (uVar1 != 0) {
      sVar5 = -1 << (uVar1 ^ 0xf);
    }
    uStack_c = CONCAT22(sVar5,sVar5);
    uVar1 = (param_4._0_2_ & 0xf) - uVar10;
    if ((short)uVar1 < 0) {
      puVar11 = puVar11 + -2;
      uVar1 = (-uVar1 ^ 0xf) + 1;
    }
    uVar7 = (uint)uVar1;
    uVar3 = 0x10 - uVar1;
    uVar10 = (ushort)((uVar10 + param_3._0_2_) - 1) >> 4;
    do {
      uVar8 = uStack_8;
      puVar12 = puVar11;
      puVar14 = puVar13;
      uVar4 = uVar10;
      if (uVar10 == 0) {
        uVar8 = uStack_c & uStack_8;
      }
      do {
        uVar9 = (ushort)uVar8;
        uVar2 = uVar9 & (*(ushort *)((int)puVar14 + 6) |
                        *(ushort *)(puVar14 + 1) |
                        *(ushort *)((int)puVar14 + 2) | *(ushort *)puVar14);
        uVar6 = uVar2;
        if (uVar1 != 0) {
          uVar6 = uVar2 >> (uVar7 & 0x3f);
          uVar2 = uVar2 << (uVar3 & 0x3f) ^ 0xffff;
          *(ushort *)(puVar12 + 2) = uVar2 & *(ushort *)(puVar12 + 2);
          *(ushort *)((int)puVar12 + 10) = uVar2 & *(ushort *)((int)puVar12 + 10);
          *(ushort *)(puVar12 + 3) = uVar2 & *(ushort *)(puVar12 + 3);
          *(ushort *)((int)puVar12 + 0xe) = uVar2 & *(ushort *)((int)puVar12 + 0xe);
        }
        uVar6 = uVar6 ^ 0xffff;
        *(ushort *)puVar12 = uVar6 & *(ushort *)puVar12;
        *(ushort *)((int)puVar12 + 2) = uVar6 & *(ushort *)((int)puVar12 + 2);
        *(ushort *)(puVar12 + 1) = uVar6 & *(ushort *)(puVar12 + 1);
        *(ushort *)((int)puVar12 + 6) = uVar6 & *(ushort *)((int)puVar12 + 6);
        if (uVar1 == 0) {
          *puVar12 = uVar8 & *puVar14 | *puVar12;
          puVar12[1] = uVar8 & puVar14[1] | puVar12[1];
        }
        else {
          uVar2 = *(ushort *)puVar14;
          *(ushort *)puVar12 = (uVar9 & uVar2) >> (uVar7 & 0x3f) | *(ushort *)puVar12;
          *(ushort *)(puVar12 + 2) = (uVar9 & uVar2) << (uVar3 & 0x3f) | *(ushort *)(puVar12 + 2);
          uVar2 = uVar9 & *(ushort *)((int)puVar14 + 2);
          *(ushort *)((int)puVar12 + 2) = uVar2 >> (uVar7 & 0x3f) | *(ushort *)((int)puVar12 + 2);
          *(ushort *)((int)puVar12 + 10) = uVar2 << (uVar3 & 0x3f) | *(ushort *)((int)puVar12 + 10);
          uVar2 = *(ushort *)(puVar14 + 1);
          *(ushort *)(puVar12 + 1) = (uVar9 & uVar2) >> (uVar7 & 0x3f) | *(ushort *)(puVar12 + 1);
          *(ushort *)(puVar12 + 3) = (uVar9 & uVar2) << (uVar3 & 0x3f) | *(ushort *)(puVar12 + 3);
          uVar9 = uVar9 & *(ushort *)((int)puVar14 + 6);
          *(ushort *)((int)puVar12 + 6) = uVar9 >> (uVar7 & 0x3f) | *(ushort *)((int)puVar12 + 6);
          *(ushort *)((int)puVar12 + 0xe) =
               uVar9 << (uVar3 & 0x3f) | *(ushort *)((int)puVar12 + 0xe);
        }
        puVar14 = puVar14 + 2;
        puVar12 = puVar12 + 2;
        uVar8 = uStack_c;
        if (uVar4 != 1) {
          uVar8 = 0xffffffff;
        }
        uVar4 = uVar4 - 1;
      } while (uVar4 != 0xffff);
      puVar13 = puVar13 + 0x28;
      puVar11 = puVar11 + 0x28;
      param_3._2_2_ = param_3._2_2_ + -1;
    } while (param_3._2_2_ != -1);
  }
  return;
}


// ---------------------------------------- f_46f6 @ 00000144

void f_46f6(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
                       undefined4 param_5)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined4 unaff_D3;
  int iVar4;
  int iVar5;
  
  iVar1 = *(int *)((int)&B_1328 + (int)(short)(param_1._0_2_ * 6));
  iVar2 = *(int *)((int)&B_1328 + (int)(short)(param_1._2_2_ * 6));
  if (0 < (short)(param_3._0_2_ + 0x10) >> 4) {
    f_478a();
    f_478a();
    uVar3 = (undefined2)((uint)unaff_D3 >> 0x10);
    iVar4 = CONCAT22(uVar3,param_5._0_2_ * 2 + (short)unaff_D3);
    iVar5 = CONCAT22(uVar3,param_5._2_2_ * 2 + (short)unaff_D3);
    do {
      *(undefined2 *)(iVar2 + iVar5) = *(undefined2 *)(iVar1 + iVar4);
      iVar5 = iVar5 + 0xa0;
      iVar4 = iVar4 + 0xa0;
      param_3._2_2_ = param_3._2_2_ + -1;
    } while (param_3._2_2_ != -1);
    f_479e();
    return;
  }
  return;
}


// ---------------------------------------- f_5da0 @ 0000014a
// decompile failed: 
Low-level Error: Cannot properly adjust input varnodes

// ---------------------------------------- stencil_copy @ 00000150

void stencil_copy(undefined4 param_1,uint param_2,undefined4 param_3,uint param_4,uint param_5
                       )

{
  ushort uVar1;
  ushort uVar2;
  ushort uVar3;
  short sVar4;
  ushort uVar5;
  ushort uVar6;
  ushort uVar7;
  ushort uVar8;
  uint uVar9;
  ushort uVar10;
  ushort uVar11;
  ushort *puVar12;
  ushort *puVar13;
  ushort *puVar14;
  ushort *puVar15;
  
  sVar4 = 0x13f - param_4._0_2_;
  if (0 < sVar4) {
    if ((short)(sVar4 - param_3._0_2_) < 0) {
      param_3._0_2_ = sVar4;
    }
    uVar1 = param_2._0_2_ & 0xf;
    puVar12 = (ushort *)
              ((param_4 & 0xffff) * 0xa0 +
              (uint)(ushort)((param_4._0_2_ >> 4) << 3) +
              *(int *)((int)&B_1328 + (int)(short)(param_1._2_2_ * 6)));
    uVar7 = 0xffff;
    uVar2 = uVar1 + param_3._0_2_ & 0xf;
    if (uVar2 != 0) {
      uVar7 = -1 << (uVar2 ^ 0xf);
    }
    uVar2 = (param_4._0_2_ & 0xf) - uVar1;
    if ((short)uVar2 < 0) {
      puVar12 = puVar12 + -4;
      uVar2 = (-uVar2 ^ 0xf) + 1;
    }
    uVar9 = (uint)uVar2;
    uVar5 = 0x10 - uVar2;
    uVar11 = (ushort)((uVar1 + param_3._0_2_) - 1) >> 4;
    puVar14 = (ushort *)
              ((uint)(ushort)(param_5._0_2_ << 1) +
              (param_2 & 0xffff) * 0xa0 +
              (uint)(ushort)((param_2._0_2_ >> 4) << 3) +
              *(int *)((int)&B_1328 + (int)(short)(param_1._0_2_ * 6)));
    do {
      puVar13 = puVar12;
      puVar15 = puVar14;
      uVar6 = uVar11;
      uVar10 = 0xffffU >> uVar1;
      if (uVar11 == 0) {
        uVar10 = uVar7 & 0xffffU >> uVar1;
      }
      do {
        uVar3 = uVar10 & *puVar15;
        uVar8 = uVar3;
        if (uVar2 != 0) {
          uVar8 = uVar3 >> (uVar9 & 0x3f);
          uVar3 = uVar3 << (uVar5 & 0x3f) ^ 0xffff;
          puVar13[4] = uVar3 & puVar13[4];
          puVar13[5] = uVar3 & puVar13[5];
          puVar13[6] = uVar3 & puVar13[6];
          puVar13[7] = uVar3 & puVar13[7];
        }
        uVar8 = uVar8 ^ 0xffff;
        *puVar13 = uVar8 & *puVar13;
        puVar13[1] = uVar8 & puVar13[1];
        puVar13[2] = uVar8 & puVar13[2];
        puVar13[3] = uVar8 & puVar13[3];
        if (uVar2 == 0) {
          if ((param_5 & 1) != 0) {
            *puVar13 = uVar10 & *puVar15 | *puVar13;
          }
          if ((param_5 & 2) != 0) {
            puVar13[1] = uVar10 & *puVar15 | puVar13[1];
          }
          if ((param_5 & 4) != 0) {
            puVar13[2] = uVar10 & *puVar15 | puVar13[2];
          }
          if ((param_5 & 8) != 0) {
            puVar13[3] = uVar10 & *puVar15 | puVar13[3];
          }
        }
        else {
          if ((param_5 & 1) != 0) {
            uVar3 = *puVar15;
            *puVar13 = (uVar10 & uVar3) >> (uVar9 & 0x3f) | *puVar13;
            puVar13[4] = (uVar10 & uVar3) << (uVar5 & 0x3f) | puVar13[4];
          }
          if ((param_5 & 2) != 0) {
            uVar3 = *puVar15;
            puVar13[1] = (uVar10 & uVar3) >> (uVar9 & 0x3f) | puVar13[1];
            puVar13[5] = (uVar10 & uVar3) << (uVar5 & 0x3f) | puVar13[5];
          }
          if ((param_5 & 4) != 0) {
            uVar3 = *puVar15;
            puVar13[2] = (uVar10 & uVar3) >> (uVar9 & 0x3f) | puVar13[2];
            puVar13[6] = (uVar10 & uVar3) << (uVar5 & 0x3f) | puVar13[6];
          }
          if ((param_5 & 8) != 0) {
            uVar3 = *puVar15;
            puVar13[3] = (uVar10 & uVar3) >> (uVar9 & 0x3f) | puVar13[3];
            puVar13[7] = (uVar10 & uVar3) << (uVar5 & 0x3f) | puVar13[7];
          }
        }
        puVar15 = puVar15 + 4;
        puVar13 = puVar13 + 4;
        uVar10 = uVar7;
        if (uVar6 != 1) {
          uVar10 = 0xffff;
        }
        uVar6 = uVar6 - 1;
      } while (uVar6 != 0xffff);
      puVar14 = puVar14 + 0x50;
      puVar12 = puVar12 + 0x50;
      param_3._2_2_ = param_3._2_2_ + -1;
    } while (param_3._2_2_ != -1);
  }
  return;
}


// ---------------------------------------- f_47e2 @ 00000156

void f_47e2(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  int unaff_D3;
  int iVar3;
  
  iVar1 = *(int *)((int)&B_1328 + (int)(short)(param_1._0_2_ * 6));
  iVar2 = *(int *)((int)&B_1328 + (int)(short)(param_1._2_2_ * 6));
  if (0 < (short)(param_3._0_2_ + 0x20) >> 4) {
    f_4878();
    f_4878();
    iVar3 = unaff_D3;
    do {
      *(undefined2 *)(iVar2 + iVar3) = *(undefined2 *)(iVar1 + unaff_D3);
      *(undefined2 *)(iVar2 + 2 + iVar3) = *(undefined2 *)(iVar1 + 2 + unaff_D3);
      *(undefined2 *)(iVar2 + 4 + iVar3) = *(undefined2 *)(iVar1 + 4 + unaff_D3);
      *(undefined2 *)(iVar2 + 6 + iVar3) = *(undefined2 *)(iVar1 + 6 + unaff_D3);
      iVar3 = iVar3 + 0xa0;
      unaff_D3 = unaff_D3 + 0xa0;
      param_3._2_2_ = param_3._2_2_ + -1;
    } while (param_3._2_2_ != -1);
    f_488c();
    return;
  }
  return;
}


// ---------------------------------------- f_33e6 @ 0000015c

void f_33e6(void)

{
  short sStack_6;
  
  for (sStack_6 = 1; sStack_6 < B_1342; sStack_6 = sStack_6 + 1) {
    *(undefined2 *)((int)&B_1324 + (int)(short)(sStack_6 * 6)) = 0xffff;
  }
  for (sStack_6 = 0; sStack_6 < 0x23; sStack_6 = sStack_6 + 1) {
    *(undefined2 *)((int)&B_498 + (int)(short)(sStack_6 * 0x10)) = 0xffff;
  }
  return;
}


// ---------------------------------------- read_mouse @ 00000162

void read_mouse(void)

{
  B_142e = B_128a;
  B_1430 = B_128c;
  B_1432 = (ushort)B_1288;
  return;
}


// ---------------------------------------- show_picture @ 00000168

void show_picture(undefined4 param_11)

{
  undefined4 uVar1;
  short sVar2;
  
  sVar2 = B_1408;
  if (param_11._0_2_ == B_1330) {
    B_1408 = 0;
  }
  uVar1 = *(undefined4 *)((int)&B_1328 + (int)(short)(param_11._0_2_ * 6));
  B_1330 = param_11._0_2_;
  B_1332 = *(undefined2 *)((int)&B_1324 + (int)(short)(param_11._0_2_ * 6));
  if (B_1408 != 0) {
    fade_out();
  }
  __m68k_trap(0xe);
  if (param_11._0_2_ != 0x2c) {
    if (B_1408 != 0) {
      fade_in((short)uVar1 + 32000);
    }
    set_slot_palette();
  }
  B_1408 = sVar2;
  return;
}


// ---------------------------------------- f_61ce @ 0000016e

void f_61ce(void)

{
  __m68k_trap(0xe);
  return;
}


// ---------------------------------------- f_5baa @ 00000174

byte f_5baa(undefined4 param_11)

{
  byte bVar1;
  
  bVar1 = -(3 < param_11._0_2_);
  if (bVar1 != 0) {
    bVar1 = -(param_11._0_2_ < 7);
  }
  return bVar1 & 1;
}


// ---------------------------------------- xbios @ 0000017a

void xbios(void)

{
  undefined4 in_A1;
  undefined4 unaff_A2;
  undefined4 in_stack_00000000;
  
  B_252a = in_A1;
  B_252e = unaff_A2;
  B_2532 = in_stack_00000000;
  __m68k_trap(0xe);
  return;
}


// ---------------------------------------- f_6bf4 @ 00000180

void f_6bf4(void)

{
  f_6a9e();
  return;
}


// ---------------------------------------- f_186 @ 00000186

undefined8 f_186(void)

{
  uint *puVar1;
  ushort uVar2;
  ushort uVar3;
  uint uVar4;
  ushort uVar5;
  ushort uVar6;
  uint uVar7;
  uint uVar8;
  ushort *in_A1;
  int unaff_A6;
  bool bVar9;
  undefined8 in_stack_00000000;
  
  puVar1 = *(uint **)(unaff_A6 + 8);
  uVar7 = CONCAT22((short)((*puVar1 << 0xb) >> 0x10),
                   *(ushort *)(puVar1 + 1) >> 5 | (ushort)(*puVar1 << 0xb)) | 0x80000000;
  uVar5 = (short)*(ushort *)puVar1 >> 4 & 0x7ff;
  if (uVar5 == 0) {
    uVar7 = 0;
  }
  uVar8 = CONCAT22((short)((uint)(*(int *)in_A1 << 0xb) >> 0x10),
                   in_A1[2] >> 5 | (ushort)(*(int *)in_A1 << 0xb)) | 0x80000000;
  uVar3 = (short)*in_A1 >> 4 & 0x7ff;
  if (uVar3 == 0) {
    uVar8 = 0;
  }
  uVar2 = *(ushort *)puVar1;
  uVar7 = uVar7 >> 1;
  uVar8 = uVar8 >> 1;
  uVar4 = uVar7;
  uVar6 = uVar5;
  if ((uVar5 <= uVar3) && ((uVar5 != uVar3 || (uVar7 < uVar8)))) {
    *(ushort *)puVar1 = *in_A1;
    uVar4 = uVar8;
    uVar8 = uVar7;
    uVar6 = uVar3;
    uVar3 = uVar5;
  }
  if (uVar8 != 0) {
    uVar3 = uVar6 - uVar3;
    if (uVar3 != 0) {
      if (0x1f < (short)uVar3) goto LAB_00006a98;
      uVar8 = uVar8 >> (uVar3 & 0x3f);
    }
    if (((uVar2 ^ *in_A1) & 0x8000) != 0) {
      uVar8 = -uVar8;
    }
    uVar4 = uVar8 + uVar4;
  }
LAB_00006a98:
  *in_A1 = B_23d0 ^ *in_A1;
  if ((uVar4 & 0xffffff00) == 0) {
    uVar7 = 0;
    uVar8 = 0;
  }
  else {
    do {
      uVar5 = uVar6;
      bVar9 = -1 < (int)uVar4;
      uVar4 = uVar4 << 1;
      uVar6 = uVar5 - 1;
    } while (bVar9);
    for (; ((uVar5 = uVar5 + 1, (uVar4 & 0x100) != 0 && ((uVar4 & 0x2ff) != 0)) &&
           (bVar9 = 0xfffffeff < uVar4, uVar4 = uVar4 + 0x100, bVar9)); uVar4 = uVar4 >> 1) {
    }
    uVar7 = uVar4 & 0xfffffe00;
    uVar3 = (ushort)((uVar7 >> 4) >> 8);
    uVar8 = CONCAT22(uVar3,*(ushort *)puVar1 & 0x8000 |
                           (uVar5 & 0x7ff) << 4 | (ushort)(uVar4 >> 0x1c)) << 0x10 | (uint)uVar3;
  }
  *puVar1 = uVar8;
  puVar1[1] = (uint)(ushort)((short)uVar7 << 4) << 0x10;
  return in_stack_00000000;
}


// ---------------------------------------- wait_click @ 0000018c

short wait_click(undefined4 param_11)

{
  short sVar1;
  
  while (B_1432 != 0) {
    read_mouse();
  }
  B_133e = param_11._0_2_ * 0x1e;
  while( true ) {
    sVar1 = B_1432;
    if ((B_1432 != 0) || (sVar1 = B_133e, B_133e == 0)) break;
    read_mouse();
  }
  return sVar1;
}


// ---------------------------------------- f_4e0c @ 00000192

void f_4e0c(void)

{
  f_f442();
  f_4e26();
  return;
}


// ---------------------------------------- f_5f62 @ 00000198

short f_5f62(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  bool bVar1;
  undefined4 in_D0;
  short sStack_6;
  
  __m68k_trap(0xe);
  B_1d0c = param_2._0_2_ - param_1._0_2_;
  read_mouse();
  if ((B_133e == 0) && (B_1d16 != 0)) {
    B_1432 = 1;
  }
  bVar1 = false;
  if ((((param_1._0_2_ <= B_142e) && (B_142e <= param_2._0_2_)) &&
      (param_1._2_2_ <= B_1430)) && (B_1430 <= param_2._2_2_)) {
    bVar1 = true;
  }
  if ((5000 < B_1d0a) && (!bVar1)) {
    B_142e = param_1._0_2_;
    B_1430 = param_1._2_2_;
    bVar1 = true;
  }
  if ((B_1432 == 0) && (bVar1)) {
    B_1d0e = ((short)(B_1430 - param_1._2_2_) / param_3._0_2_) * param_3._0_2_ +
                   param_1._2_2_;
    if (B_1d08 == 0) {
      pointer_hide();
      f_5e7a(B_1d0e,param_3._2_2_,in_D0);
      pointer_show();
      B_1d08 = 1;
      B_1d10 = B_1d0e;
      B_1d12 = param_1._0_2_;
      B_1d14 = B_1d0c;
    }
    else if (B_1d10 != B_1d0e) {
      pointer_hide();
      f_5e7a(B_1d10,param_3._2_2_,in_D0);
      pointer_show();
      B_1d08 = 0;
    }
  }
  else if (B_1d08 != 0) {
    pointer_hide();
    f_5e7a(B_1d0e,param_3._2_2_,in_D0);
    pointer_show();
    B_1d08 = 0;
  }
  if ((((B_142e < param_1._0_2_) || (param_2._0_2_ < B_142e)) ||
      (B_1430 < param_1._2_2_)) || (param_2._2_2_ < B_1430)) {
    sStack_6 = 0;
  }
  else {
    sStack_6 = (short)(B_1430 - param_1._2_2_) / param_3._0_2_ + 1;
  }
  if (((B_133e == 0) && (sStack_6 == 0)) &&
     ((B_1d16 != 0 && (sStack_6 = B_1d0a, 5000 < B_1d0a)))) {
    sStack_6 = B_1d0a + -10000;
  }
  return sStack_6;
}


// ---------------------------------------- copy_slot @ 0000019e

undefined4 copy_slot(undefined4 param_11)

{
  short sVar1;
  short sVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  
  B_1d8 = slot_choose();
  sVar1 = *(short *)((int)&B_1324 + (int)(short)(param_11._0_2_ * 6));
  sVar2 = 0x1f51;
  puVar3 = *(undefined4 **)((int)&B_1328 + (int)(short)(param_11._0_2_ * 6));
  puVar4 = *(undefined4 **)((int)&B_1328 + (int)(short)(B_1d8 * 6));
  do {
    *puVar4 = *puVar3;
    sVar2 = sVar2 + -1;
    puVar3 = puVar3 + 1;
    puVar4 = puVar4 + 1;
  } while (sVar2 != -1);
  *(undefined2 *)((int)&B_1324 + (int)(short)(B_1d8 * 6)) = 0x2c;
  B_1d6 = *(undefined2 *)((int)&B_496 + (int)(short)(sVar1 * 0x10));
  B_1d4 = *(undefined2 *)((int)&B_494 + (int)(short)(sVar1 * 0x10));
  B_1d2 = *(undefined2 *)((int)&B_492 + (int)(short)(sVar1 * 0x10));
  return CONCAT22((short)((uint)(sVar1 * 0x10) >> 0x10),B_1d8);
}


// ---------------------------------------- f_6df6 @ 000001a4

undefined4 f_6df6(void)

{
  undefined4 in_D0;
  
  return in_D0;
}


// ---------------------------------------- f_61ae @ 000001aa

int f_61ae(undefined4 param_11)

{
  B_1d1c = B_1d1c - ((ushort)(param_11._0_2_ + 1) & 0xfffe);
  return B_1d1c;
}


// ---------------------------------------- f_6bba @ 000001b0

undefined8 f_6bba(uint *param_1)

{
  undefined4 in_D0;
  uint uVar1;
  undefined4 in_D1;
  uint uVar2;
  
  uVar2 = 0;
  uVar1 = *param_1;
  if (uVar1 == 0) {
    uVar1 = 0;
  }
  else {
    uVar2 = (uint)(((int)uVar1 >> 2 & 1U) != 0) << 0x1f |
            ((uint)(((int)uVar1 >> 1 & 1U) != 0) << 0x1f | ((uint)((uVar1 & 1) != 0) << 0x1f) >> 1)
            >> 1;
    uVar1 = ((int)uVar1 >> 3 & 0x8fffffffU) + 0x38000000;
  }
  *param_1 = uVar1;
  param_1[1] = uVar2;
  return CONCAT44(in_D0,in_D1);
}


// ---------------------------------------- f_6958 @ 000001b6

void f_6958(ushort *param_1,ushort *param_2)

{
  if ((((short)*param_1 >> 4 & 0x7ffU) != 0) && (((short)*param_2 >> 4 & 0x7ffU) != 0)) {
    *param_1 = *param_2 ^ *param_1;
    f_6a9e();
    return;
  }
  f_6a9e();
  return;
}


// ---------------------------------------- f_69ea @ 000001bc

void f_69ea(undefined4 param_1,ushort *param_2)

{
  B_23d0 = 0x8000;
  *param_2 = *param_2 ^ 0x8000;
  f_6a14();
  return;
}


// ---------------------------------------- f_6d84 @ 000001c2

undefined8 f_6d84(uint param_1,uint param_2)

{
  uint uVar1;
  undefined4 in_D0;
  undefined4 in_D1;
  uint uVar2;
  
  if (param_1 != 0) {
    if ((int)param_2 < 0) {
      param_2 = -param_2;
    }
    if ((int)param_1 < 0) {
      param_1 = -param_1;
    }
    uVar2 = 1;
    for (; param_1 < param_2; param_1 = param_1 << 1) {
      uVar2 = uVar2 << 1;
    }
    do {
      if (param_1 <= param_2) {
        param_2 = param_2 - param_1;
      }
      param_1 = param_1 >> 1;
      uVar1 = uVar2 & 1;
      uVar2 = uVar2 >> 1;
    } while (uVar1 == 0);
  }
  return CONCAT44(in_D0,in_D1);
}


// ---------------------------------------- f_68da @ 000001c8

void f_68da(ushort *param_1,ushort *param_2)

{
  uint uVar1;
  short sVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  bool bVar7;
  
  uVar3 = CONCAT22((short)((uint)(*(int *)param_1 << 0xb) >> 0x10),
                   param_1[2] >> 5 | (ushort)(*(int *)param_1 << 0xb)) | 0x80000000;
  if ((((short)*param_1 >> 4 & 0x7ffU) != 0) &&
     (uVar6 = CONCAT22((short)((uint)(*(int *)param_2 << 0xb) >> 0x10),
                       param_2[2] >> 5 | (ushort)(*(int *)param_2 << 0xb)) | 0x80000000,
     ((short)*param_2 >> 4 & 0x7ffU) != 0)) {
    uVar5 = 0;
    uVar4 = 0;
    sVar2 = 0x1f;
    do {
      if ((uVar6 < uVar3) || ((uVar6 == uVar3 && (uVar4 <= uVar5)))) {
        bVar7 = uVar5 < uVar4;
        uVar5 = uVar5 - uVar4;
        uVar3 = uVar3 - (bVar7 + uVar6);
      }
      uVar1 = uVar6 & 1;
      uVar6 = uVar6 >> 1;
      uVar4 = (uint)(uVar1 != 0) << 0x1f | uVar4 >> 1;
      sVar2 = sVar2 + -1;
    } while (sVar2 != -1);
    *param_1 = *param_2 ^ *param_1;
    f_6a9e();
    return;
  }
  f_6a9e();
  return;
}


// ---------------------------------------- sprintf @ 000001ce

void sprintf(undefined4 param_1)

{
  f_73de(param_1,&stack0x00000008);
  return;
}


// ---------------------------------------- f_235a @ 000001d4

short f_235a(undefined4 param_1,undefined4 param_2)

{
  short sVar1;
  short sStack_e;
  short sStack_c;
  undefined2 uStack_8;
  short sStack_6;
  
  sStack_c = 0;
  if (param_1._0_2_ == *(short *)((int)&B_1cd8 + (int)(short)(param_2._0_2_ * 0x2e))) {
    sStack_6 = 1;
  }
  else {
    sStack_6 = -1;
    if (*(short *)((int)&B_1cd8 + (int)(short)(param_2._0_2_ * 0x2e)) == -1) {
      sStack_6 = f_295e();
    }
    else if ((param_1._0_2_ == B_1cf6) && (sVar1 = f_2660(), sVar1 != 0)) {
      return 8;
    }
    if ((param_1._0_2_ == B_1cf6) && (sVar1 = f_5b92(), sVar1 != 0)) {
      for (sStack_e = 1; sStack_e < 7; sStack_e = sStack_e + 1) {
        sVar1 = f_5b92();
        if ((sVar1 != 0) && (sStack_e != B_1cf6)) {
          if (*(short *)((int)&B_1cd6 + (int)(short)(param_2._0_2_ * 0x2e)) == 0) {
            f_54d8(param_1._0_2_);
          }
          else {
            f_54d8(param_1._0_2_);
          }
        }
      }
    }
    else {
      f_54d8(param_1._0_2_);
    }
    if ((param_1._0_2_ == B_1cf6) ||
       ((param_1._2_2_ == B_1cf6 &&
        ((param_2._0_2_ == *(short *)(&B_196c + (short)(B_1cf6 * 0x28)) ||
         (param_2._0_2_ == *(short *)(&B_52 + (short)(B_1cf6 * 10)))))))) {
      uStack_8 = 1;
    }
    else {
      uStack_8 = 0;
    }
    if (sStack_6 == -1) {
      if (*(short *)((int)&B_1cd6 + (int)(short)(param_2._0_2_ * 0x2e)) == 0) {
        sStack_c = f_25e0(param_1._0_2_);
        sStack_6 = f_169e(param_1._2_2_,0);
      }
      else {
        sStack_c = f_25e0(param_1._0_2_);
        sStack_6 = f_113c8(param_1._2_2_,uStack_8);
      }
    }
    f_2846(param_1._2_2_,sStack_6);
    f_2cb0(param_1._2_2_,sStack_6);
    if ((sStack_c != 0) &&
       (*(short *)(&B_4e + (short)(B_1cf6 * 10)) =
             *(short *)(&B_4e + (short)(B_1cf6 * 10)) - sStack_c / 2,
       *(short *)(&B_4e + (short)(B_1cf6 * 10)) < 5)) {
      *(undefined2 *)(&B_4e + (short)(B_1cf6 * 10)) = 5;
    }
  }
  return sStack_6;
}


// ---------------------------------------- f_689a @ 000001da

undefined8 f_689a(uint *param_1,uint *param_2)

{
  uint uVar1;
  undefined4 in_D0;
  uint uVar2;
  undefined4 in_D1;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  bool bVar6;
  
  uVar2 = *param_1;
  uVar3 = param_1[1];
  uVar4 = *param_2;
  uVar5 = param_2[1];
  if ((int)uVar2 < 0) {
    uVar3 = ~uVar3;
    uVar2 = ~uVar2 | 0x80000000;
  }
  if ((int)uVar4 < 0) {
    uVar5 = ~uVar5;
    uVar4 = ~uVar4 | 0x80000000;
  }
  bVar6 = uVar2 < uVar4 || uVar3 < uVar5 && uVar2 == uVar4;
  uVar1 = (uVar3 < uVar5) + uVar4;
  B_23ce = (ushort)(byte)(bVar6 << 4 | ((int)(uVar2 - uVar1) < 0) << 3 |
                                (uVar2 == uVar1 && uVar3 == uVar5) << 2 | SBORROW4(uVar2,uVar4) << 1
                               | bVar6);
  return CONCAT44(in_D0,in_D1);
}


// ---------------------------------------- f_59e8 @ 000001e0

void f_59e8(undefined4 *param_1,undefined4 *param_2)

{
  *param_2 = *param_1;
  *(undefined2 *)((int)param_2 + 0xe) = *(undefined2 *)(param_1 + 1);
  *(undefined2 *)(param_2 + 3) = *(undefined2 *)((int)param_1 + 6);
  *(undefined2 *)(param_2 + 4) = *(undefined2 *)(param_1 + 2);
  *(undefined2 *)((int)param_2 + 10) = *(undefined2 *)((int)param_1 + 10);
  *(undefined2 *)(param_2 + 5) = *(undefined2 *)(param_1 + 3);
  *(undefined2 *)((int)param_2 + 0x16) = *(undefined2 *)((int)param_1 + 0xe);
  *(undefined2 *)(param_2 + 6) = *(undefined2 *)(param_1 + 4);
  *(undefined2 *)((int)param_2 + 0x1a) = *(undefined2 *)((int)param_1 + 0x12);
  *(undefined2 *)(param_2 + 7) = *(undefined2 *)(param_1 + 5);
  *(undefined2 *)((int)param_2 + 0x1e) = *(undefined2 *)((int)param_1 + 0x16);
  *(undefined2 *)(param_2 + 8) = *(undefined2 *)(param_1 + 6);
  *(undefined2 *)((int)param_2 + 0x22) = *(undefined2 *)((int)param_1 + 0x1a);
  *(undefined2 *)(param_2 + 9) = *(undefined2 *)(param_1 + 7);
  return;
}


// ---------------------------------------- init_tables @ 000001e6

void init_tables(void)

{
  B_c = 0;
  B_172 = 0xa3;
  B_170 = 0xa3;
  B_16e = 0xa3;
  B_16c = 0xa3;
  B_16a = 0xa3;
  B_168 = 0xa3;
  B_166 = 0xa3;
  B_164 = 0xa3;
  B_162 = 0x9f;
  B_160 = 0x9b;
  B_15e = 0x97;
  B_15c = 0x93;
  B_15a = 0x8f;
  B_158 = 0x8b;
  B_156 = 0x87;
  B_154 = 0x83;
  B_152 = 0x83;
  B_150 = 0x83;
  B_14e = 0x83;
  B_14c = 0x83;
  B_14a = 0x83;
  B_148 = 0x83;
  B_146 = 0x83;
  B_178 = 0xffff;
  B_17c = 3;
  B_1c6 = 10;
  B_1c4 = 10;
  B_1c2 = 0xb;
  B_1c0 = 0xd;
  B_1be = 0xf;
  B_1bc = 0x10;
  B_1ba = 0x11;
  B_1b8 = 0x13;
  B_1b6 = 0x15;
  B_1b4 = 0x17;
  B_1b2 = 0x18;
  B_1b0 = 0x18;
  B_1ae = 0x18;
  B_1ac = 0x18;
  B_1aa = 0x18;
  B_1a8 = 0x18;
  B_1a6 = 0x18;
  B_1a4 = 0x18;
  B_1a2 = 0x18;
  B_1a0 = 0x18;
  B_19e = 0x18;
  B_19c = 0x19;
  B_19a = 0x19;
  B_49a = 1;
  B_498 = 0xffff;
  B_496 = 8;
  B_494 = 1;
  B_492 = 2;
  B_490 = 8;
  B_48e = s_alpha_nqo_00019b4a;
  B_48a = 1;
  B_488 = 0xffff;
  B_486 = 7;
  B_484 = 1;
  B_482 = 3;
  B_480 = 7;
  B_47e = s_parch_nqo_00019b54;
  B_47a = 1;
  B_478 = 0xffff;
  B_476 = 1;
  B_474 = 2;
  B_472 = 3;
  B_470 = 1;
  B_46e = s_commap_nqo_00019b5e;
  B_46a = 1;
  B_468 = 0xffff;
  B_466 = 0xe;
  B_464 = 10;
  B_462 = 0xc;
  B_460 = 0xe;
  B_45e = s_tactspr_nqo_00019b6a;
  B_45a = 1;
  B_458 = 0xffff;
  B_456 = 0xe;
  B_454 = 9;
  B_452 = 10;
  B_450 = 0xe;
  B_44e = s_tactmap_nqo_00019b76;
  B_44a = 1;
  B_448 = 0xffff;
  B_446 = 0xe;
  B_444 = 10;
  B_442 = 0xc;
  B_440 = 0xe;
  B_43e = s_menuspr_nqo_00019b82;
  B_43a = 1;
  B_438 = 0xffff;
  B_436 = 0xb;
  B_434 = 1;
  B_432 = 2;
  B_430 = 4;
  B_42e = s_faces_nqo_00019b8e;
  B_42a = 1;
  B_428 = 0xffff;
  B_426 = 0xb;
  B_424 = 1;
  B_422 = 2;
  B_420 = 4;
  B_41e = s_status_nqo_00019b98;
  B_41a = 0;
  B_418 = 0xffff;
  B_416 = 0xe;
  B_414 = 9;
  B_412 = 10;
  B_410 = 0xe;
  B_40e = s_backgrnd_nqo_00019ba4;
  B_40a = 2;
  B_408 = 0xffff;
  B_406 = 10;
  B_404 = 1;
  B_402 = 3;
  B_400 = 0xb;
  B_3fe = s_batback_nqo_00019bb2;
  B_3fa = 2;
  B_3f8 = 0xffff;
  B_3f6 = 10;
  B_3f4 = 1;
  B_3f2 = 3;
  B_3f0 = 0xb;
  B_3ee = s_batspr_nqo_00019bbe;
  B_3ea = 2;
  B_3e8 = 0xffff;
  B_3e6 = 0xc;
  B_3e4 = 0xb;
  B_3e2 = 0xd;
  B_3e0 = 0xc;
  B_3de = s_ncastle_nqo_00019bca;
  B_3da = 2;
  B_3d8 = 0xffff;
  B_3d6 = 0xc;
  B_3d4 = 0xb;
  B_3d2 = 0xd;
  B_3d0 = 0xc;
  B_3ce = s_scastle_nqo_00019bd6;
  B_3ca = 2;
  B_3c8 = 0xffff;
  B_3c6 = 3;
  B_3c4 = 0xc;
  B_3c2 = 0xb;
  B_3c0 = 3;
  B_3be = s_normlong_nqo_00019be2;
  B_3ba = 2;
  B_3b8 = 0xffff;
  B_3b6 = 9;
  B_3b4 = 0xc;
  B_3b2 = 10;
  B_3b0 = 9;
  B_3ae = s_saxlong_nqo_00019bf0;
  B_3aa = 2;
  B_3a8 = 0xffff;
  B_3a6 = 3;
  B_3a4 = 10;
  B_3a2 = 0xb;
  B_3a0 = 8;
  B_39e = s_catpult1_nqo_00019bfc;
  B_39a = 2;
  B_398 = 0xffff;
  B_396 = 3;
  B_394 = 10;
  B_392 = 0xb;
  B_390 = 8;
  B_38e = s_catpult2_nqo_00019c0a;
  B_38a = 2;
  B_388 = 0xffff;
  B_386 = 1;
  B_384 = 2;
  B_382 = 3;
  B_380 = 4;
  B_37e = s_sprites_nqo_00019c18;
  B_37a = 2;
  B_378 = 0xffff;
  B_376 = 0xc;
  B_374 = 2;
  B_372 = 3;
  B_370 = 0xc;
  B_36e = s_trump_nqo_00019c24;
  B_36a = 2;
  B_368 = 0xffff;
  B_366 = 0xc;
  B_364 = 7;
  B_362 = 4;
  B_360 = 0xd;
  B_35e = s_joustop_nqo_00019c2e;
  B_35a = 2;
  B_358 = 0xffff;
  B_356 = 0xc;
  B_354 = 7;
  B_352 = 4;
  B_350 = 0xd;
  B_34e = s_jtopspr_nqo_00019c3a;
  B_34a = 2;
  B_348 = 0xffff;
  B_346 = 7;
  B_344 = 0xe;
  B_342 = 10;
  B_340 = 7;
  B_33e = s_side_nqo_00019c46;
  B_33a = 2;
  B_338 = 0xffff;
  B_336 = 0xc;
  B_334 = 7;
  B_332 = 10;
  B_330 = 0xb;
  B_32e = s_sidespr_nqo_00019c50;
  B_32a = 2;
  B_328 = 0xffff;
  B_326 = 4;
  B_324 = 0xf;
  B_322 = 0xe;
  B_320 = 4;
  B_31e = s_gallery_nqo_00019c5c;
  B_31a = 2;
  B_318 = 0xffff;
  B_316 = 4;
  B_314 = 7;
  B_312 = 10;
  B_310 = 0xc;
  B_30e = s_gknight_nqo_00019c68;
  B_30a = 2;
  B_308 = 0xffff;
  B_306 = 0xc;
  B_304 = 1;
  B_302 = 0xe;
  B_300 = 0xc;
  B_2fe = s_tents_nqo_00019c74;
  B_2fa = 2;
  B_2f8 = 0xffff;
  B_2f6 = 0xc;
  B_2f4 = 7;
  B_2f2 = 10;
  B_2f0 = 0xb;
  B_2ee = s_charge1_nqo_00019c7e;
  B_2ea = 2;
  B_2e8 = 0xffff;
  B_2e6 = 3;
  B_2e4 = 1;
  B_2e2 = 2;
  B_2e0 = 3;
  B_2de = s_court_nqo_00019c8a;
  B_2da = 2;
  B_2d8 = 0xffff;
  B_2d6 = 3;
  B_2d4 = 1;
  B_2d2 = 2;
  B_2d0 = 3;
  B_2ce = s_interior_nqo_00019c94;
  B_2ca = 2;
  B_2c8 = 0xffff;
  B_2c6 = 0xf;
  B_2c4 = 1;
  B_2c2 = 0xc;
  B_2c0 = 2;
  B_2be = s_fshadow_nqo_00019ca2;
  B_2ba = 2;
  B_2b8 = 0xffff;
  B_2b6 = 0xf;
  B_2b4 = 1;
  B_2b2 = 0xc;
  B_2b0 = 2;
  B_2ae = s_fighters_nqo_00019cae;
  B_2aa = 2;
  B_2a8 = 0xffff;
  B_2a6 = 0xc;
  B_2a4 = 6;
  B_2a2 = 7;
  B_2a0 = 0xc;
  B_29e = s_plotters_nqo_00019cbc;
  B_29a = 1;
  B_298 = 0xffff;
  B_296 = 0;
  B_294 = 0;
  B_292 = 0;
  B_290 = 0;
  B_28e = s_title_nqo_00019cca;
  B_28a = 1;
  B_288 = 0xffff;
  B_286 = 3;
  B_284 = 0xd;
  B_282 = 1;
  B_280 = 1;
  B_27e = s_crowning_nqo_00019cd4;
  B_27a = 2;
  B_278 = 0xffff;
  B_276 = 7;
  B_274 = 6;
  B_272 = 5;
  B_270 = 1;
  B_26e = s_lcshad5_nqo_00019ce2;
  B_26a = 2;
  B_268 = 0xffff;
  B_266 = 0;
  B_264 = 0;
  B_262 = 0;
  B_260 = 0;
  B_25e = s_bdrmspr_nqo_00019cee;
  B_25a = 2;
  B_258 = 0xffff;
  B_256 = 0;
  B_254 = 0;
  B_252 = 0;
  B_250 = 0;
  B_24e = s_bedroom_nqo_00019cfa;
  B_24a = 2;
  B_248 = 0xffff;
  B_246 = 7;
  B_244 = 6;
  B_242 = 5;
  B_240 = 1;
  B_23e = s_girl1_nqo_00019d06;
  B_23a = 2;
  B_238 = 0xffff;
  B_236 = 7;
  B_234 = 6;
  B_232 = 5;
  B_230 = 1;
  B_22e = s_girl2_nqo_00019d10;
  B_22a = 2;
  B_228 = 0xffff;
  B_226 = 7;
  B_224 = 6;
  B_222 = 5;
  B_220 = 7;
  B_21e = s_roomwall_nqo_00019d1a;
  B_21a = 2;
  B_218 = 0xffff;
  B_216 = 7;
  B_214 = 6;
  B_212 = 5;
  B_210 = 1;
  B_20e = s_lcshad3_nqo_00019d28;
  B_20a = 2;
  B_208 = 0xffff;
  B_206 = 7;
  B_204 = 6;
  B_202 = 5;
  B_200 = 1;
  B_1fe = s_lcshad4_nqo_00019d34;
  B_1fa = 1;
  B_1f8 = 0xffff;
  B_1f6 = 7;
  B_1f4 = 0xe;
  B_1f2 = 1;
  B_1f0 = 4;
  B_1ee = s_names_nqo_00019d40;
  B_1ea = 0;
  B_1e8 = 0xffff;
  B_1e6 = 0;
  B_1e4 = 0;
  B_1e2 = 0;
  B_1e0 = 0;
  B_1de = &D_116e;
  B_1da = 0;
  B_1d8 = 0xffff;
  B_1d6 = 0;
  B_1d4 = 0;
  B_1d2 = 0;
  B_1d0 = 0;
  B_1ce = &D_1172;
  B_1078 = 0x1e;
  B_1076 = 1;
  B_1074 = 3;
  B_1072 = 0x2a;
  B_1070 = 0x15;
  B_106e = 0xd;
  B_106c = 0xffec;
  B_106a = 0x1e;
  B_1068 = 0x2d;
  B_1066 = 3;
  B_1064 = 0x33;
  B_1062 = 0x15;
  B_1060 = 9;
  B_105e = 0xffec;
  B_105c = 0x1e;
  B_105a = 0x62;
  B_1058 = 3;
  B_1056 = 0x37;
  B_1054 = 0x15;
  B_1052 = 9;
  B_1050 = 0xffec;
  B_104e = 0x1e;
  B_104c = 0x9b;
  B_104a = 3;
  B_1048 = 0x22;
  B_1046 = 0x16;
  B_1044 = 0;
  B_1042 = 0;
  B_1040 = 0x1e;
  B_103e = 0xbf;
  B_103c = 3;
  B_103a = 0x24;
  B_1038 = 0x16;
  B_1036 = 0xfffe;
  B_1034 = 0;
  B_1032 = 0x1e;
  B_1030 = 0xe5;
  B_102e = 3;
  B_102c = 0x2c;
  B_102a = 0x16;
  B_1028 = 0xfff6;
  B_1026 = 0;
  B_1024 = 0x1e;
  B_1022 = 0x113;
  B_1020 = 3;
  B_101e = 0x16;
  B_101c = 0x17;
  B_101a = 0xd;
  B_1018 = 0;
  B_1016 = 0x1e;
  B_1014 = 299;
  B_1012 = 3;
  B_1010 = 0x13;
  B_100e = 0x17;
  B_100c = 0x11;
  B_100a = 0;
  B_1008 = 0x1e;
  B_1006 = 1;
  B_1004 = 0x33;
  B_1002 = 0x2a;
  B_1000 = 0x15;
  B_ffe = 0xd;
  B_ffc = 0xffec;
  B_ffa = 0x1e;
  B_ff8 = 0x2d;
  B_ff6 = 0x33;
  B_ff4 = 0x33;
  B_ff2 = 0x15;
  B_ff0 = 9;
  B_fee = 0xffec;
  B_fec = 0x1e;
  B_fea = 0x62;
  B_fe8 = 0x33;
  B_fe6 = 0x37;
  B_fe4 = 0x15;
  B_fe2 = 9;
  B_fe0 = 0xffec;
  B_fde = 0x1e;
  B_fdc = 0x9b;
  B_fda = 0x33;
  B_fd8 = 0x22;
  B_fd6 = 0x16;
  B_fd4 = 0;
  B_fd2 = 0;
  B_fd0 = 0x1e;
  B_fce = 0xbf;
  B_fcc = 0x33;
  B_fca = 0x24;
  B_fc8 = 0x16;
  B_fc6 = 0xfffe;
  B_fc4 = 0;
  B_fc2 = 0x1e;
  B_fc0 = 0xe5;
  B_fbe = 0x33;
  B_fbc = 0x2c;
  B_fba = 0x16;
  B_fb8 = 0xfff6;
  B_fb6 = 0;
  B_fb4 = 0x1e;
  B_fb2 = 0x113;
  B_fb0 = 0x1c;
  B_fae = 0x16;
  B_fac = 0x17;
  B_faa = 0xd;
  B_fa8 = 0;
  B_fa6 = 0x1e;
  B_fa4 = 299;
  B_fa2 = 0x1c;
  B_fa0 = 0x13;
  B_f9e = 0x17;
  B_f9c = 0x11;
  B_f9a = 0;
  B_f98 = 0x1e;
  B_f96 = 1;
  B_f94 = 100;
  B_f92 = 0x31;
  B_f90 = 0x20;
  B_f8e = 0xd;
  B_f8c = 0xffeb;
  B_f8a = 0x1e;
  B_f88 = 1;
  B_f86 = 0x86;
  B_f84 = 0x41;
  B_f82 = 7;
  B_f80 = 9;
  B_f7e = 0xffeb;
  B_f7c = 0x1e;
  B_f7a = 3;
  B_f78 = 0x1b;
  B_f76 = 0x28;
  B_f74 = 0x13;
  B_f72 = 0x19;
  B_f70 = 0xffec;
  B_f6e = 0x1e;
  B_f6c = 0x30;
  B_f6a = 0x1c;
  B_f68 = 0x28;
  B_f66 = 0x12;
  B_f64 = 0x16;
  B_f62 = 0xffed;
  B_f60 = 0x1e;
  B_f5e = 100;
  B_f5c = 0x1d;
  B_f5a = 0x37;
  B_f58 = 0x11;
  B_f56 = 0x15;
  B_f54 = 0xffee;
  B_f52 = 0x1e;
  B_f50 = 0x9e;
  B_f4e = 0x1b;
  B_f4c = 0x1c;
  B_f4a = 0x16;
  B_f48 = 0xd;
  B_f46 = 0;
  B_f44 = 0x1e;
  B_f42 = 0xbf;
  B_f40 = 0x1b;
  B_f3e = 0x21;
  B_f3c = 0x16;
  B_f3a = 8;
  B_f38 = 0;
  B_f36 = 0x1e;
  B_f34 = 0xe5;
  B_f32 = 0x1b;
  B_f30 = 0x2c;
  B_f2e = 0x16;
  B_f2c = 0;
  B_f2a = 0;
  B_f28 = 0x1e;
  B_f26 = 0x114;
  B_f24 = 0x35;
  B_f22 = 0x18;
  B_f20 = 0x17;
  B_f1e = 0x17;
  B_f1c = 0;
  B_f1a = 0x1e;
  B_f18 = 0x12f;
  B_f16 = 0x36;
  B_f14 = 0xc;
  B_f12 = 0x16;
  B_f10 = 0x1d;
  B_f0e = 0;
  B_f0c = 0x1e;
  B_f0a = 1;
  B_f08 = 0x90;
  B_f06 = 0x38;
  B_f04 = 0x26;
  B_f02 = 0;
  B_f00 = 0xfff1;
  B_efe = 0x1e;
  B_efc = 1;
  B_efa = 0xb8;
  B_ef8 = 0x3c;
  B_ef6 = 0xb;
  B_ef4 = 0;
  B_ef2 = 0xf;
  B_ef0 = 0x1e;
  B_eee = 1;
  B_eec = 0x4c;
  B_eea = 0x2a;
  B_ee8 = 0x15;
  B_ee6 = 0xd;
  B_ee4 = 0xffeb;
  B_ee2 = 0x1e;
  B_ee0 = 0x2d;
  B_ede = 0x4c;
  B_edc = 0x33;
  B_eda = 0x15;
  B_ed8 = 9;
  B_ed6 = 0xffeb;
  B_ed4 = 0x1e;
  B_ed2 = 0x62;
  B_ed0 = 0x4c;
  B_ece = 0x37;
  B_ecc = 0x15;
  B_eca = 9;
  B_ec8 = 0xffeb;
  B_ec6 = 0x1e;
  B_ec4 = 0x9b;
  B_ec2 = 0x4b;
  B_ec0 = 0x22;
  B_ebe = 0x14;
  B_ebc = 0;
  B_eba = 0;
  B_eb8 = 0x1e;
  B_eb6 = 0xbf;
  B_eb4 = 0x4b;
  B_eb2 = 0x24;
  B_eb0 = 0x14;
  B_eae = 0xfffe;
  B_eac = 0;
  B_eaa = 0x1e;
  B_ea8 = 0xe5;
  B_ea6 = 0x4b;
  B_ea4 = 0x2c;
  B_ea2 = 0x14;
  B_ea0 = 0xfff6;
  B_e9e = 0;
  B_e9c = 0x1e;
  B_e9a = 0x7c;
  B_e98 = 100;
  B_e96 = 0x2b;
  B_e94 = 0x13;
  B_e92 = 0xfff9;
  B_e90 = 0xffec;
  B_e8e = 0x1e;
  B_e8c = 0xa9;
  B_e8a = 100;
  B_e88 = 0x2c;
  B_e86 = 0x13;
  B_e84 = 0xfff8;
  B_e82 = 0xffec;
  B_e80 = 0x1e;
  B_e7e = 0xd7;
  B_e7c = 100;
  B_e7a = 0x39;
  B_e78 = 0x13;
  B_e76 = 0xffea;
  B_e74 = 0xffed;
  B_e72 = 0x1e;
  B_e70 = 0x48;
  B_e6e = 100;
  B_e6c = 0x31;
  B_e6a = 0x13;
  B_e68 = 0xfff3;
  B_e66 = 0xffec;
  B_e64 = 0x1e;
  B_e62 = 0xc2;
  B_e60 = 0x83;
  B_e5e = 0x1a;
  B_e5c = 0x16;
  B_e5a = 2;
  B_e58 = 0;
  B_e56 = 0x1e;
  B_e54 = 0xe1;
  B_e52 = 0x83;
  B_e50 = 0x1c;
  B_e4e = 0x16;
  B_e4c = 2;
  B_e4a = 0;
  B_e48 = 0x1e;
  B_e46 = 0x101;
  B_e44 = 0x83;
  B_e42 = 0x24;
  B_e40 = 0x16;
  B_e3e = 0;
  B_e3c = 0;
  B_e3a = 0x1e;
  B_e38 = 0x128;
  B_e36 = 0x83;
  B_e34 = 0x16;
  B_e32 = 0x17;
  B_e30 = 0xe;
  B_e2e = 0;
  B_e2c = 0x1e;
  B_e2a = 0x8d;
  B_e28 = 0x83;
  B_e26 = 0x30;
  B_e24 = 0x24;
  B_e22 = 0;
  B_e20 = 0xfff1;
  B_e1e = 0x1e;
  B_e1c = 0xc0;
  B_e1a = 0x9d;
  B_e18 = 0x41;
  B_e16 = 8;
  B_e14 = 0;
  B_e12 = 0xf;
  B_e10 = 0x1d;
  B_e0e = 0;
  B_e0c = 0;
  B_e0a = 0x65;
  B_e08 = 0x28;
  B_e06 = 0xffea;
  B_e04 = 0xffc0;
  B_e02 = 0x1d;
  B_e00 = 0x71;
  B_dfe = 0;
  B_dfc = 0x56;
  B_dfa = 0x2c;
  B_df8 = 0xfff2;
  B_df6 = 0xffbf;
  B_df4 = 0x1d;
  B_df2 = 200;
  B_df0 = 0;
  B_dee = 0x46;
  B_dec = 0x2c;
  B_dea = 0xfffb;
  B_de8 = 0xffbf;
  B_de6 = 0x1d;
  B_de4 = 0x6c;
  B_de2 = 0x30;
  B_de0 = 0x5f;
  B_dde = 0x36;
  B_ddc = 0xfff0;
  B_dda = 0xffbf;
  B_dd8 = 0x1d;
  B_dd6 = 2;
  B_dd4 = 0x32;
  B_dd2 = 0x15;
  B_dd0 = 0x23;
  B_dce = 0x28;
  B_dcc = 0xffe3;
  B_dca = 0x1d;
  B_dc8 = 0x1b;
  B_dc6 = 0x32;
  B_dc4 = 0x19;
  B_dc2 = 0x23;
  B_dc0 = 0x27;
  B_dbe = 0xffe3;
  B_dbc = 0x1d;
  B_dba = 0x38;
  B_db8 = 0x32;
  B_db6 = 0x25;
  B_db4 = 0x23;
  B_db2 = 0x24;
  B_db0 = 0xffe3;
  B_dae = 0x1d;
  B_dac = 0x16;
  B_daa = 0x6d;
  B_da8 = 0x4c;
  B_da6 = 0x24;
  B_da4 = 0x22;
  B_da2 = 0xffc0;
  B_da0 = 0x1d;
  B_d9e = 0x66;
  B_d9c = 0x6d;
  B_d9a = 0x57;
  B_d98 = 0x28;
  B_d96 = 0x1d;
  B_d94 = 0xffbf;
  B_d92 = 0x1d;
  B_d90 = 0xb1;
  B_d8e = 0xa0;
  B_d8c = 0x65;
  B_d8a = 0x25;
  B_d88 = 0x18;
  B_d86 = 0xffbf;
  B_d84 = 0x1d;
  B_d82 = 0x1d;
  B_d80 = 0x99;
  B_d7e = 0x15;
  B_d7c = 0x23;
  B_d7a = 0x28;
  B_d78 = 0xffe3;
  B_d76 = 0x1d;
  B_d74 = 0x38;
  B_d72 = 0x99;
  B_d70 = 0x1d;
  B_d6e = 0x23;
  B_d6c = 0x24;
  B_d6a = 0xffe3;
  B_d68 = 0x1d;
  B_d66 = 0x57;
  B_d64 = 0x99;
  B_d62 = 0x27;
  B_d60 = 0x23;
  B_d5e = 0x1d;
  B_d5c = 0xffe3;
  B_d5a = 0x1d;
  B_d58 = 0x73;
  B_d56 = 0x32;
  B_d54 = 0x2e;
  B_d52 = 0x37;
  B_d50 = 0x8b;
  B_d4e = 0x2d;
  B_d4c = 0x1d;
  B_d4a = 0xaa;
  B_d48 = 0x57;
  B_d46 = 0xe;
  B_d44 = 0xd;
  B_d42 = 0;
  B_d40 = 0;
  B_d3e = 0x1d;
  B_d3c = 0x132;
  B_d3a = 0x89;
  B_d38 = 0xd;
  B_d36 = 0x30;
  B_d34 = 0x132;
  B_d32 = 0x8a;
  B_d30 = 0x1e;
  B_d2e = 0x43;
  B_d2c = 0x81;
  B_d2a = 0xe;
  B_d28 = 0x46;
  B_d26 = 0x131;
  B_d24 = 0x75;
  B_d22 = 0x1d;
  B_d20 = 0x126;
  B_d1e = 0x80;
  B_d1c = 0x10;
  B_d1a = 0x38;
  B_d18 = 0x130;
  B_d16 = 0x66;
  B_d14 = 0x1d;
  B_d12 = 0x116;
  B_d10 = 0x20;
  B_d0e = 0x25;
  B_d0c = 0x5f;
  B_d0a = 0x86;
  B_d08 = 0x51;
  B_d06 = 0x23;
  B_d04 = 0;
  B_d02 = 0;
  B_d00 = 0x20;
  B_cfe = 0x3e;
  B_cfc = 0;
  B_cfa = 0;
  B_cf8 = 0x23;
  B_cf6 = 0x23;
  B_cf4 = 0;
  B_cf2 = 0x26;
  B_cf0 = 0x41;
  B_cee = 0xfffb;
  B_cec = 0x3f;
  B_cea = 0x23;
  B_ce8 = 0x4b;
  B_ce6 = 0;
  B_ce4 = 0x2a;
  B_ce2 = 0x39;
  B_ce0 = 0xfff6;
  B_cde = 0x3f;
  B_cdc = 0x23;
  B_cda = 0;
  B_cd8 = 0x56;
  B_cd6 = 0x33;
  B_cd4 = 0x36;
  B_cd2 = 0xfff6;
  B_cd0 = 0x3f;
  B_cce = 0x23;
  B_ccc = 0x34;
  B_cca = 0x54;
  B_cc8 = 0x30;
  B_cc6 = 0x39;
  B_cc4 = 0xfff7;
  B_cc2 = 0x3f;
  B_cc0 = 0x23;
  B_cbe = 0x65;
  B_cbc = 0x53;
  B_cba = 0x30;
  B_cb8 = 0x38;
  B_cb6 = 0xfff5;
  B_cb4 = 0x3f;
  B_cb2 = 0x23;
  B_cb0 = 0;
  B_cae = 0x3f;
  B_cac = 0x3a;
  B_caa = 0x14;
  B_ca8 = 0xffe7;
  B_ca6 = 0x78;
  B_ca4 = 0x23;
  B_ca2 = 0x3c;
  B_ca0 = 0x3f;
  B_c9e = 0x3a;
  B_c9c = 0x13;
  B_c9a = 0xffe6;
  B_c98 = 0x79;
  B_c96 = 0x23;
  B_c94 = 0;
  B_c92 = 0x99;
  B_c90 = 0x41;
  B_c8e = 0x16;
  B_c8c = 0xffe8;
  B_c8a = 0x76;
  B_c88 = 0x23;
  B_c86 = 0x43;
  B_c84 = 0x99;
  B_c82 = 0x41;
  B_c80 = 0x13;
  B_c7e = 0xffe6;
  B_c7c = 0x79;
  B_c7a = 0x23;
  B_c78 = 0x85;
  B_c76 = 0x99;
  B_c74 = 0x40;
  B_c72 = 0x14;
  B_c70 = 0xffe5;
  B_c6e = 0x78;
  B_c6c = 0x23;
  B_c6a = 0x83;
  B_c68 = 0;
  B_c66 = 0x1a;
  B_c64 = 0x3f;
  B_c62 = 0;
  B_c60 = 0;
  B_c5e = 0x23;
  B_c5c = 0xa4;
  B_c5a = 1;
  B_c58 = 0x1f;
  B_c56 = 0x30;
  B_c54 = 0;
  B_c52 = 0x40;
  B_c50 = 0x23;
  B_c4e = 0xc9;
  B_c4c = 3;
  B_c4a = 0x21;
  B_c48 = 0x2e;
  B_c46 = 0xfffd;
  B_c44 = 0x40;
  B_c42 = 0x23;
  B_c40 = 0xf3;
  B_c3e = 2;
  B_c3c = 0x23;
  B_c3a = 0x2f;
  B_c38 = 0xfffa;
  B_c36 = 0x40;
  B_c34 = 0x23;
  B_c32 = 0x9a;
  B_c30 = 0x4d;
  B_c2e = 0x21;
  B_c2c = 0x2f;
  B_c2a = 0xfffe;
  B_c28 = 0x40;
  B_c26 = 0x23;
  B_c24 = 200;
  B_c22 = 0x4d;
  B_c20 = 0x1f;
  B_c1e = 0x2f;
  B_c1c = 0;
  B_c1a = 0x40;
  B_c18 = 0x23;
  B_c16 = 0xfc;
  B_c14 = 0x4d;
  B_c12 = 0x1f;
  B_c10 = 0x30;
  B_c0e = 0;
  B_c0c = 0x40;
  B_c0a = 0x23;
  B_c08 = 0x9f;
  B_c06 = 0x38;
  B_c04 = 0x34;
  B_c02 = 0x13;
  B_c00 = 0;
  B_bfe = 0x70;
  B_bfc = 0x23;
  B_bfa = 0xd4;
  B_bf8 = 0x36;
  B_bf6 = 0x34;
  B_bf4 = 0x14;
  B_bf2 = 0xfffe;
  B_bf0 = 0x6f;
  B_bee = 0x23;
  B_bec = 0x109;
  B_bea = 0x35;
  B_be8 = 0x36;
  B_be6 = 0x13;
  B_be4 = 0xfffa;
  B_be2 = 0x70;
  B_be0 = 0x23;
  B_bde = 0x99;
  B_bdc = 0x81;
  B_bda = 0x33;
  B_bd8 = 0x13;
  B_bd6 = 0xfffe;
  B_bd4 = 0x70;
  B_bd2 = 0x23;
  B_bd0 = 0xd5;
  B_bce = 0x83;
  B_bcc = 0x33;
  B_bca = 0x13;
  B_bc8 = 1;
  B_bc6 = 0x70;
  B_bc4 = 0x23;
  B_bc2 = 0x10d;
  B_bc0 = 0x81;
  B_bbe = 0x32;
  B_bbc = 0x12;
  B_bba = 1;
  B_bb8 = 0x71;
  B_bb6 = 0x14;
  B_bb4 = 0x9f;
  B_bb2 = 0xf;
  B_bb0 = 0x11;
  B_bae = 0xe;
  B_bac = 0xdc;
  B_baa = 0x4b;
  B_ba8 = 0x14;
  B_ba6 = 0xa0;
  B_ba4 = 0x22;
  B_ba2 = 0x11;
  B_ba0 = 0xe;
  B_b9e = 0xdf;
  B_b9c = 0x4b;
  B_b9a = 0x14;
  B_b98 = 0xa1;
  B_b96 = 0x35;
  B_b94 = 0x11;
  B_b92 = 0xe;
  B_b90 = 0xe4;
  B_b8e = 0x4b;
  B_b8c = 0x14;
  B_b8a = 0xa2;
  B_b88 = 0x46;
  B_b86 = 0x11;
  B_b84 = 0xe;
  B_b82 = 0xe5;
  B_b80 = 0x4b;
  B_b7e = 0x14;
  B_b7c = 0xa4;
  B_b7a = 0x59;
  B_b78 = 0x11;
  B_b76 = 0xe;
  B_b74 = 0xe8;
  B_b72 = 0x4b;
  B_b70 = 0x14;
  B_b6e = 0xa7;
  B_b6c = 0x6e;
  B_b6a = 0x11;
  B_b68 = 0xe;
  B_b66 = 0xeb;
  B_b64 = 0x4b;
  B_b62 = 0x14;
  B_b60 = 0xa9;
  B_b5e = 0x85;
  B_b5c = 0x11;
  B_b5a = 0xe;
  B_b58 = 0xee;
  B_b56 = 0x4b;
  B_b54 = 0x14;
  B_b52 = 0x71;
  B_b50 = 0xf;
  B_b4e = 0xb;
  B_b4c = 0xf;
  B_b4a = 0xf7;
  B_b48 = 0x4c;
  B_b46 = 0x14;
  B_b44 = 0x72;
  B_b42 = 0x28;
  B_b40 = 0xb;
  B_b3e = 0xf;
  B_b3c = 0xfb;
  B_b3a = 0x4e;
  B_b38 = 0x14;
  B_b36 = 0x74;
  B_b34 = 0x42;
  B_b32 = 7;
  B_b30 = 0xf;
  B_b2e = 0xfd;
  B_b2c = 0x51;
  B_b2a = 0x14;
  B_b28 = 0x75;
  B_b26 = 0x5c;
  B_b24 = 8;
  B_b22 = 0xf;
  B_b20 = 0xfc;
  B_b1e = 0x52;
  B_b1c = 0x14;
  B_b1a = 0x75;
  B_b18 = 0x74;
  B_b16 = 0xb;
  B_b14 = 0xf;
  B_b12 = 0xfa;
  B_b10 = 0x55;
  B_b0e = 0x14;
  B_b0c = 0x74;
  B_b0a = 0x8b;
  B_b08 = 0x10;
  B_b06 = 0xe;
  B_b04 = 0xf7;
  B_b02 = 0x58;
  B_b00 = 0x14;
  B_afe = 0x3d;
  B_afc = 0xc;
  B_afa = 0x11;
  B_af8 = 0xe;
  B_af6 = 0xf6;
  B_af4 = 0x58;
  B_af2 = 0x14;
  B_af0 = 0x3c;
  B_aee = 0x21;
  B_aec = 0x15;
  B_aea = 0xc;
  B_ae8 = 0xf0;
  B_ae6 = 0x5a;
  B_ae4 = 0x14;
  B_ae2 = 0x3a;
  B_ae0 = 0x34;
  B_ade = 0x15;
  B_adc = 0xc;
  B_ada = 0xeb;
  B_ad8 = 0x5a;
  B_ad6 = 0x14;
  B_ad4 = 0x3a;
  B_ad2 = 0x46;
  B_ad0 = 0x15;
  B_ace = 0xb;
  B_acc = 0xe5;
  B_aca = 0x59;
  B_ac8 = 0x14;
  B_ac6 = 0x3a;
  B_ac4 = 0x5a;
  B_ac2 = 0x15;
  B_ac0 = 0xb;
  B_abe = 0xdc;
  B_abc = 0x58;
  B_aba = 0x14;
  B_ab8 = 0x3a;
  B_ab6 = 0x6f;
  B_ab4 = 0x15;
  B_ab2 = 0xb;
  B_ab0 = 0xd4;
  B_aae = 0x58;
  B_aac = 0x14;
  B_aaa = 0x3a;
  B_aa8 = 0x86;
  B_aa6 = 0x15;
  B_aa4 = 0xb;
  B_aa2 = 0xca;
  B_aa0 = 0x58;
  B_a9e = 0x14;
  B_a9c = 0xd3;
  B_a9a = 0xd;
  B_a98 = 0x11;
  B_a96 = 0xe;
  B_a94 = 0x3d;
  B_a92 = 0x5f;
  B_a90 = 0x14;
  B_a8e = 0xd2;
  B_a8c = 0x22;
  B_a8a = 0x15;
  B_a88 = 0xc;
  B_a86 = 0x40;
  B_a84 = 0x61;
  B_a82 = 0x14;
  B_a80 = 0xd3;
  B_a7e = 0x35;
  B_a7c = 0x15;
  B_a7a = 0xc;
  B_a78 = 0x45;
  B_a76 = 0x61;
  B_a74 = 0x14;
  B_a72 = 0xd3;
  B_a70 = 0x47;
  B_a6e = 0x15;
  B_a6c = 0xc;
  B_a6a = 0x4b;
  B_a68 = 0x61;
  B_a66 = 0x14;
  B_a64 = 0xd4;
  B_a62 = 0x5b;
  B_a60 = 0x16;
  B_a5e = 0xb;
  B_a5c = 0x51;
  B_a5a = 0x62;
  B_a58 = 0x14;
  B_a56 = 0xd3;
  B_a54 = 0x70;
  B_a52 = 0x16;
  B_a50 = 0xb;
  B_a4e = 0x58;
  B_a4c = 0x62;
  B_a4a = 0x14;
  B_a48 = 0xd3;
  B_a46 = 0x88;
  B_a44 = 0x16;
  B_a42 = 0xb;
  B_a40 = 0x61;
  B_a3e = 0x62;
  B_a3c = 0x1a;
  B_a3a = 0;
  B_a38 = 0x26;
  B_a36 = 0x13;
  B_a34 = 0x30;
  B_a32 = 0x78;
  B_a30 = 100;
  B_a2e = 0x1a;
  B_a2c = 0x14;
  B_a2a = 0x24;
  B_a28 = 0x14;
  B_a26 = 0x32;
  B_a24 = 0x75;
  B_a22 = 0x68;
  B_a20 = 0x1a;
  B_a1e = 0x2b;
  B_a1c = 0x20;
  B_a1a = 0x14;
  B_a18 = 0x36;
  B_a16 = 0x72;
  B_a14 = 0x69;
  B_a12 = 0x1a;
  B_a10 = 0x41;
  B_a0e = 0x1e;
  B_a0c = 0x15;
  B_a0a = 0x38;
  B_a08 = 0x6f;
  B_a06 = 0x6b;
  B_a04 = 0x1a;
  B_a02 = 0x59;
  B_a00 = 0x1d;
  B_9fe = 0x15;
  B_9fc = 0x39;
  B_9fa = 0x6c;
  B_9f8 = 0x6a;
  B_9f6 = 0x1a;
  B_9f4 = 0x70;
  B_9f2 = 0x19;
  B_9f0 = 0x17;
  B_9ee = 0x3d;
  B_9ec = 0x69;
  B_9ea = 0x6c;
  B_9e8 = 0x1a;
  B_9e6 = 0x8c;
  B_9e4 = 0x15;
  B_9e2 = 0x17;
  B_9e0 = 0x41;
  B_9de = 0x66;
  B_9dc = 0x6c;
  B_9da = 0x1a;
  B_9d8 = 0xa6;
  B_9d6 = 0x13;
  B_9d4 = 0x1b;
  B_9d2 = 0x45;
  B_9d0 = 99;
  B_9ce = 0x6d;
  B_9cc = 0x1a;
  B_9ca = 0xc4;
  B_9c8 = 0x10;
  B_9c6 = 0x1a;
  B_9c4 = 0x48;
  B_9c2 = 0x60;
  B_9c0 = 0x6d;
  B_9be = 0x1a;
  B_9bc = 0xe0;
  B_9ba = 0xb;
  B_9b8 = 0x1c;
  B_9b6 = 0x4d;
  B_9b4 = 0x5d;
  B_9b2 = 0x70;
  B_9b0 = 0x1a;
  B_9ae = 0xfe;
  B_9ac = 9;
  B_9aa = 0x1c;
  B_9a8 = 0x53;
  B_9a6 = 0x5a;
  B_9a4 = 0x71;
  B_9a2 = 0x1a;
  B_9a0 = 0x11d;
  B_99e = 0xc;
  B_99c = 0x1d;
  B_99a = 0x50;
  B_998 = 0x57;
  B_996 = 0x72;
  B_994 = 0x1a;
  B_992 = 0;
  B_990 = 0x6a;
  B_98e = 0x1d;
  B_98c = 0x4c;
  B_98a = 0x54;
  B_988 = 0x73;
  B_986 = 0x1a;
  B_984 = 0x1f;
  B_982 = 99;
  B_980 = 0x1f;
  B_97e = 0x55;
  B_97c = 0x53;
  B_97a = 0x71;
  B_978 = 0x1a;
  B_976 = 0x42;
  B_974 = 99;
  B_972 = 0x23;
  B_970 = 0x55;
  B_96e = 0x50;
  B_96c = 0x72;
  B_96a = 0x1a;
  B_968 = 0x68;
  B_966 = 0x62;
  B_964 = 0x25;
  B_962 = 0x56;
  B_960 = 0x4d;
  B_95e = 0x71;
  B_95c = 0x1a;
  B_95a = 0x91;
  B_958 = 0x62;
  B_956 = 0x28;
  B_954 = 0x56;
  B_952 = 0x4a;
  B_950 = 0x70;
  B_94e = 0x1a;
  B_94c = 0xbc;
  B_94a = 0x61;
  B_948 = 0x2e;
  B_946 = 0x57;
  B_944 = 0x47;
  B_942 = 0x70;
  B_940 = 0x1a;
  B_93e = 0xee;
  B_93c = 0x61;
  B_93a = 0x2c;
  B_938 = 0x57;
  B_936 = 0x47;
  B_934 = 0x70;
  B_932 = 0x16;
  B_930 = 0;
  B_92e = 0;
  B_92c = 0x60;
  B_92a = 0x15;
  B_928 = 0x92;
  B_926 = 0x7b;
  B_924 = 0x16;
  B_922 = 0;
  B_920 = 0;
  B_91e = 0x60;
  B_91c = 0x14;
  B_91a = 0x8c;
  B_918 = 0x7c;
  B_916 = 0x16;
  B_914 = 0;
  B_912 = 0x16;
  B_910 = 0x59;
  B_90e = 0x16;
  B_90c = 0x7a;
  B_90a = 0x7a;
  B_908 = 0x16;
  B_906 = 0;
  B_904 = 0x2d;
  B_902 = 0x4c;
  B_900 = 0x20;
  B_8fe = 0x77;
  B_8fc = 0x70;
  B_8fa = 0x16;
  B_8f8 = 0;
  B_8f6 = 0x4e;
  B_8f4 = 0x4e;
  B_8f2 = 0x28;
  B_8f0 = 0x70;
  B_8ee = 0x68;
  B_8ec = 0x16;
  B_8ea = 0;
  B_8e8 = 0x77;
  B_8e6 = 0x45;
  B_8e4 = 0x22;
  B_8e2 = 0x6e;
  B_8e0 = 0x6e;
  B_8de = 0x16;
  B_8dc = 0;
  B_8da = 0x9a;
  B_8d8 = 0x50;
  B_8d6 = 0xf;
  B_8d4 = 0x69;
  B_8d2 = 0x81;
  B_8d0 = 0x16;
  B_8ce = 0;
  B_8cc = 0xaa;
  B_8ca = 0x41;
  B_8c8 = 0xe;
  B_8c6 = 99;
  B_8c4 = 0x82;
  B_8c2 = 0x16;
  B_8c0 = 0;
  B_8be = 0xaa;
  B_8bc = 0x41;
  B_8ba = 0xd;
  B_8b8 = 99;
  B_8b6 = 0x83;
  B_8b4 = 0x16;
  B_8b2 = 0;
  B_8b0 = 0;
  B_8ae = 0;
  B_8ac = 0;
  B_8aa = 0;
  B_8a8 = 0;
  B_8a6 = 0x16;
  B_8a4 = 0x68;
  B_8a2 = 0;
  B_8a0 = 0x62;
  B_89e = 0x1a;
  B_89c = 0x53;
  B_89a = 0x80;
  B_898 = 0x16;
  B_896 = 0x68;
  B_894 = 0;
  B_892 = 0x62;
  B_890 = 0x1b;
  B_88e = 0x56;
  B_88c = 0x7f;
  B_88a = 0x16;
  B_888 = 0x68;
  B_886 = 0x1c;
  B_884 = 0x58;
  B_882 = 0x1b;
  B_880 = 0x59;
  B_87e = 0x7f;
  B_87c = 0x16;
  B_87a = 0x68;
  B_878 = 0x38;
  B_876 = 0x52;
  B_874 = 0x2a;
  B_872 = 0x5c;
  B_870 = 0x70;
  B_86e = 0x16;
  B_86c = 0x68;
  B_86a = 99;
  B_868 = 0x53;
  B_866 = 0x22;
  B_864 = 0x5a;
  B_862 = 0x78;
  B_860 = 0x16;
  B_85e = 0x68;
  B_85c = 0x86;
  B_85a = 0x51;
  B_858 = 0x15;
  B_856 = 0x5d;
  B_854 = 0x85;
  B_852 = 0x16;
  B_850 = 0x68;
  B_84e = 0x9c;
  B_84c = 0x59;
  B_84a = 0x15;
  B_848 = 0x62;
  B_846 = 0x85;
  B_844 = 0x16;
  B_842 = 0xd0;
  B_840 = 0;
  B_83e = 0x5e;
  B_83c = 0x15;
  B_83a = 0x68;
  B_838 = 0x85;
  B_836 = 0x16;
  B_834 = 0xd0;
  B_832 = 0x2c;
  B_830 = 0x42;
  B_82e = 0x15;
  B_82c = 0x8b;
  B_82a = 0x85;
  B_828 = 0x16;
  B_826 = 0xd0;
  B_824 = 0x2c;
  B_822 = 0x42;
  B_820 = 0x14;
  B_81e = 0x8b;
  B_81c = 0x86;
  B_81a = 0x16;
  B_818 = 0x68;
  B_816 = 0;
  B_814 = 0x62;
  B_812 = 0x1b;
  B_810 = 0x56;
  B_80e = 0x7f;
  B_80c = 0x16;
  B_80a = 200;
  B_808 = 0x14;
  B_806 = 0x5d;
  B_804 = 0x1a;
  B_802 = 0x59;
  B_800 = 0x80;
  B_7fe = 0x16;
  B_7fc = 200;
  B_7fa = 0x61;
  B_7f8 = 0x62;
  B_7f6 = 0x18;
  B_7f4 = 0x62;
  B_7f2 = 0x82;
  B_7f0 = 0x16;
  B_7ee = 200;
  B_7ec = 0x7a;
  B_7ea = 0x66;
  B_7e8 = 0x16;
  B_7e6 = 0x6b;
  B_7e4 = 0x84;
  B_7e2 = 0x16;
  B_7e0 = 200;
  B_7de = 0x91;
  B_7dc = 0x66;
  B_7da = 0x12;
  B_7d8 = 0x76;
  B_7d6 = 0x88;
  B_7d4 = 0x16;
  B_7d2 = 200;
  B_7d0 = 0xa4;
  B_7ce = 0x58;
  B_7cc = 0xe;
  B_7ca = 0x80;
  B_7c8 = 0x8c;
  B_7c6 = 0x16;
  B_7c4 = 200;
  B_7c2 = 0xb3;
  B_7c0 = 0x58;
  B_7be = 9;
  B_7bc = 0x87;
  B_7ba = 0x91;
  B_7b8 = 0x16;
  B_7b6 = 0xdb;
  B_7b4 = 0xb3;
  B_7b2 = 0x1a;
  B_7b0 = 4;
  B_7ae = 0x9c;
  B_7ac = 0x96;
  B_7aa = 0x16;
  B_7a8 = 0;
  B_7a6 = 0;
  B_7a4 = 0;
  B_7a2 = 0;
  B_7a0 = 0;
  B_79e = 0;
  B_79c = 0xf;
  B_79a = 6;
  B_798 = 0xc;
  B_796 = 0x19;
  B_794 = 0x17;
  B_792 = 0x9b;
  B_790 = 0x8e;
  B_78e = 0xf;
  B_78c = 8;
  B_78a = 0x2d;
  B_788 = 0x17;
  B_786 = 0x22;
  B_784 = 0x9b;
  B_782 = 0x82;
  B_780 = 0xf;
  B_77e = 10;
  B_77c = 0x58;
  B_77a = 0x15;
  B_778 = 0xe;
  B_776 = 0xe0;
  B_774 = 0x9c;
  B_772 = 0xf;
  B_770 = 0x6a;
  B_76e = 0x10;
  B_76c = 0xe;
  B_76a = 0xc;
  B_768 = 0xa0;
  B_766 = 0;
  B_764 = 0xf;
  B_762 = 0x80;
  B_760 = 0x10;
  B_75e = 0xd;
  B_75c = 0xc;
  B_75a = 0xa1;
  B_758 = 0;
  B_756 = 0xf;
  B_754 = 0x95;
  B_752 = 0x11;
  B_750 = 0xc;
  B_74e = 10;
  B_74c = 0xa1;
  B_74a = 0;
  B_748 = 0xf;
  B_746 = 0xaa;
  B_744 = 0x11;
  B_742 = 0xc;
  B_740 = 9;
  B_73e = 0xa1;
  B_73c = 0;
  B_73a = 0xf;
  B_738 = 0xbd;
  B_736 = 0x11;
  B_734 = 0xb;
  B_732 = 9;
  B_730 = 0xa2;
  B_72e = 0;
  B_72c = 0xf;
  B_72a = 0xcf;
  B_728 = 0x12;
  B_726 = 10;
  B_724 = 7;
  B_722 = 0xa2;
  B_720 = 0;
  B_71e = 0xf;
  B_71c = 0xe1;
  B_71a = 0x12;
  B_718 = 9;
  B_716 = 7;
  B_714 = 0xa3;
  B_712 = 0;
  B_710 = 0xf;
  B_70e = 0xf2;
  B_70c = 0x13;
  B_70a = 8;
  B_708 = 6;
  B_706 = 0xa3;
  B_704 = 0;
  B_702 = 0xf;
  B_700 = 0x101;
  B_6fe = 0x14;
  B_6fc = 5;
  B_6fa = 5;
  B_6f8 = 0xa5;
  B_6f6 = 0;
  B_6f4 = 0xf;
  B_6f2 = 0x10b;
  B_6f0 = 0x14;
  B_6ee = 5;
  B_6ec = 4;
  B_6ea = 0xa5;
  B_6e8 = 0;
  B_6e6 = 0xf;
  B_6e4 = 0x115;
  B_6e2 = 0x14;
  B_6e0 = 4;
  B_6de = 3;
  B_6dc = 0xa5;
  B_6da = 0;
  B_6d8 = 0xf;
  B_6d6 = 0x11d;
  B_6d4 = 0x14;
  B_6d2 = 4;
  B_6d0 = 2;
  B_6ce = 0xa6;
  B_6cc = 0;
  B_6ca = 0xf;
  B_6c8 = 0x27;
  B_6c6 = 0x10;
  B_6c4 = 0x19;
  B_6c2 = 0x12;
  B_6c0 = 0x9b;
  B_6be = 0x92;
  B_6bc = 0xf;
  B_6ba = 0x29;
  B_6b8 = 0x2e;
  B_6b6 = 0x17;
  B_6b4 = 0x23;
  B_6b2 = 0x9b;
  B_6b0 = 0x83;
  B_6ae = 0xf;
  B_6ac = 0x29;
  B_6aa = 0x5b;
  B_6a8 = 0x14;
  B_6a6 = 0xb;
  B_6a4 = 0x44;
  B_6a2 = 0xb7;
  B_6a0 = 0xf;
  B_69e = 4;
  B_69c = 0x9e;
  B_69a = 0xe;
  B_698 = 9;
  B_696 = 0x9e;
  B_694 = 0;
  B_692 = 0xf;
  B_690 = 0x1f;
  B_68e = 0x9d;
  B_68c = 0xd;
  B_68a = 0xb;
  B_688 = 0x9d;
  B_686 = 0;
  B_684 = 0xf;
  B_682 = 0x3a;
  B_680 = 0x9c;
  B_67e = 9;
  B_67c = 0xc;
  B_67a = 0xa2;
  B_678 = 0;
  B_676 = 0xf;
  B_674 = 0x54;
  B_672 = 0x9b;
  B_670 = 8;
  B_66e = 10;
  B_66c = 0xa2;
  B_66a = 0;
  B_668 = 0xf;
  B_666 = 0x6e;
  B_664 = 0x9a;
  B_662 = 9;
  B_660 = 10;
  B_65e = 0xa2;
  B_65c = 0;
  B_65a = 0xf;
  B_658 = 0x83;
  B_656 = 0x99;
  B_654 = 10;
  B_652 = 9;
  B_650 = 0xa2;
  B_64e = 0;
  B_64c = 0xf;
  B_64a = 0x96;
  B_648 = 0x9c;
  B_646 = 8;
  B_644 = 6;
  B_642 = 0xa3;
  B_640 = 0;
  B_63e = 0xf;
  B_63c = 0xa5;
  B_63a = 0x9d;
  B_638 = 8;
  B_636 = 5;
  B_634 = 0xa3;
  B_632 = 0;
  B_630 = 0xf;
  B_62e = 0xb4;
  B_62c = 0x9e;
  B_62a = 6;
  B_628 = 3;
  B_626 = 0xa4;
  B_624 = 0;
  B_622 = 0xf;
  B_620 = 0xc0;
  B_61e = 0x9e;
  B_61c = 3;
  B_61a = 4;
  B_618 = 0xa6;
  B_616 = 0;
  B_614 = 0xf;
  B_612 = 0xcb;
  B_610 = 0x9f;
  B_60e = 1;
  B_60c = 2;
  B_60a = 0xa7;
  B_608 = 0;
  B_606 = 0xf;
  B_604 = 0xd4;
  B_602 = 0xa0;
  B_600 = 1;
  B_5fe = 1;
  B_5fc = 0xa7;
  B_5fa = 0;
  B_5f8 = 0xf;
  B_5f6 = 0x48;
  B_5f4 = 5;
  B_5f2 = 0x19;
  B_5f0 = 0x20;
  B_5ee = 0x9b;
  B_5ec = 0x87;
  B_5ea = 0xf;
  B_5e8 = 0x49;
  B_5e6 = 0x26;
  B_5e4 = 0x17;
  B_5e2 = 0x2a;
  B_5e0 = 0x9b;
  B_5de = 0x7b;
  B_5dc = 0xf;
  B_5da = 0x4b;
  B_5d8 = 0x54;
  B_5d6 = 0x15;
  B_5d4 = 0x14;
  B_5d2 = 0x5b;
  B_5d0 = 0xb2;
  B_5ce = 0xf;
  B_5cc = 4;
  B_5ca = 0xae;
  B_5c8 = 0xe;
  B_5c6 = 0x14;
  B_5c4 = 0x9f;
  B_5c2 = 0;
  B_5c0 = 0xf;
  B_5be = 0x1f;
  B_5bc = 0xb0;
  B_5ba = 0xd;
  B_5b8 = 0x13;
  B_5b6 = 0x9f;
  B_5b4 = 0;
  B_5b2 = 0xf;
  B_5b0 = 0x34;
  B_5ae = 0xb6;
  B_5ac = 0xf;
  B_5aa = 0xd;
  B_5a8 = 0x9a;
  B_5a6 = 0;
  B_5a4 = 0xf;
  B_5a2 = 0x4b;
  B_5a0 = 0xb6;
  B_59e = 0x11;
  B_59c = 10;
  B_59a = 0x98;
  B_598 = 0;
  B_596 = 0xf;
  B_594 = 0x68;
  B_592 = 0xb5;
  B_590 = 0xf;
  B_58e = 0xc;
  B_58c = 0x99;
  B_58a = 0;
  B_588 = 0xf;
  B_586 = 0x83;
  B_584 = 0xb4;
  B_582 = 10;
  B_580 = 0xd;
  B_57e = 0xa0;
  B_57c = 0;
  B_57a = 0xf;
  B_578 = 0x96;
  B_576 = 0xb7;
  B_574 = 8;
  B_572 = 0xd;
  B_570 = 0xa2;
  B_56e = 0;
  B_56c = 0xf;
  B_56a = 0xa5;
  B_568 = 0xb8;
  B_566 = 8;
  B_564 = 9;
  B_562 = 0xa2;
  B_560 = 0;
  B_55e = 0xf;
  B_55c = 0xb4;
  B_55a = 0xb9;
  B_558 = 5;
  B_556 = 5;
  B_554 = 0xa4;
  B_552 = 0;
  B_550 = 0xf;
  B_54e = 0xc0;
  B_54c = 0xb9;
  B_54a = 5;
  B_548 = 4;
  B_546 = 0xa4;
  B_544 = 0;
  B_542 = 0xf;
  B_540 = 0xcb;
  B_53e = 0xba;
  B_53c = 3;
  B_53a = 2;
  B_538 = 0xa5;
  B_536 = 0;
  B_534 = 0xf;
  B_532 = 0xd4;
  B_530 = 0xba;
  B_52e = 1;
  B_52c = 2;
  B_52a = 0xa6;
  B_528 = 0;
  B_526 = 0xf;
  B_524 = 0x7e;
  B_522 = 0x4c;
  B_520 = 0x16;
  B_51e = 0xc;
  B_51c = 0x9c;
  B_51a = 0x4c;
  B_518 = 0xf;
  B_516 = 0x9c;
  B_514 = 0x4c;
  B_512 = 0x16;
  B_510 = 0xf;
  B_50e = 0x9c;
  B_50c = 0x4c;
  B_50a = 0xf;
  B_508 = 0x6b;
  B_506 = 0x2b;
  B_504 = 0x16;
  B_502 = 0xe;
  B_500 = 0x9c;
  B_4fe = 0x4c;
  B_4fc = 0xf;
  B_4fa = 0x88;
  B_4f8 = 0x2b;
  B_4f6 = 0x16;
  B_4f4 = 0x12;
  B_4f2 = 0x9c;
  B_4f0 = 0x4c;
  B_4ee = 0xf;
  B_4ec = 0xa5;
  B_4ea = 0x2b;
  B_4e8 = 0x16;
  B_4e6 = 0x1c;
  B_4e4 = 0x9c;
  B_4e2 = 0x4c;
  B_4e0 = 0xf;
  B_4de = 0xc2;
  B_4dc = 0x2b;
  B_4da = 0x16;
  B_4d8 = 0x26;
  B_4d6 = 0x9c;
  B_4d4 = 0x4c;
  B_4d2 = 0xf;
  B_4d0 = 0xe0;
  B_4ce = 0x2b;
  B_4cc = 0x16;
  B_4ca = 0x27;
  B_4c8 = 0x9c;
  B_4c6 = 0x4c;
  B_4c4 = 0xf;
  B_4c2 = 0xfd;
  B_4c0 = 0x2b;
  B_4be = 0x16;
  B_4bc = 0x2b;
  B_4ba = 0x9c;
  B_4b8 = 0x4c;
  B_4b6 = 0xf;
  B_4b4 = 0xed;
  B_4b2 = 0x69;
  B_4b0 = 0x19;
  B_4ae = 10;
  B_4ac = 0x9b;
  B_4aa = 0x9a;
  B_4a8 = 0x1a;
  B_4a6 = 0x11d;
  B_4a4 = 0x65;
  B_4a2 = 0x22;
  B_4a0 = 0x61;
  B_49e = 0;
  B_49c = 0;
  B_107a = 1;
  B_107c = 0x47d;
  B_1090 = 0;
  B_1092 = 0;
  B_1094 = 0;
  B_1096 = 0;
  B_10c6 = 0;
  B_10c4 = 0;
  B_10c2 = 0xef;
  B_10c0 = 0x8f;
  B_10be = 0x28;
  B_10bc = 0x14;
  B_10ba = 0x18;
  B_10b8 = 8;
  B_10b6 = 0;
  B_10b4 = 0x90;
  B_10b2 = 0x13f;
  B_10b0 = 0x37;
  B_10ae = 0;
  B_10ac = 0x78;
  B_10aa = 0x18;
  B_10a8 = 8;
  B_10a6 = 0;
  B_10a4 = 0;
  B_10a2 = 0xef;
  B_10a0 = 0x8f;
  B_109e = 0;
  B_109c = 0;
  B_109a = 0x10;
  B_1098 = 8;
  B_10fa = 5;
  B_10f8 = 5;
  B_10f6 = 5;
  B_10f4 = 5;
  B_10f2 = 5;
  B_10f0 = 5;
  B_10ee = 5;
  B_10ec = 5;
  B_10ea = 4;
  B_10e8 = 5;
  B_10e6 = 5;
  B_10e4 = 5;
  B_10e2 = 6;
  B_10e0 = 5;
  B_10de = 5;
  B_10dc = 5;
  B_10da = 5;
  B_10d8 = 5;
  B_10d6 = 5;
  B_10d4 = 6;
  B_10d2 = 5;
  B_10d0 = 4;
  B_10ce = 6;
  B_10cc = 5;
  B_10ca = 5;
  B_10c8 = 5;
  B_112e = 5;
  B_112c = 5;
  B_112a = 4;
  B_1128 = 5;
  B_1126 = 4;
  B_1124 = 4;
  B_1122 = 5;
  B_1120 = 5;
  B_111e = 2;
  B_111c = 4;
  B_111a = 5;
  B_1118 = 3;
  B_1116 = 6;
  B_1114 = 5;
  B_1112 = 5;
  B_1110 = 5;
  B_110e = 5;
  B_110c = 5;
  B_110a = 4;
  B_1108 = 4;
  B_1106 = 5;
  B_1104 = 4;
  B_1102 = 6;
  B_1100 = 4;
  B_10fe = 4;
  B_10fc = 5;
  B_1130 = 0;
  B_1154 = 1;
  B_1328 = 0;
  B_1324 = 0xfffe;
  B_1322 = 0;
  B_131e = 0xffff;
  B_131c = 0;
  B_1318 = 0xffff;
  B_1316 = 0;
  B_1312 = 0xffff;
  B_1310 = 0;
  B_130c = 0xffff;
  B_130a = 0;
  B_1306 = 0xffff;
  B_1304 = 0;
  B_1300 = 0xffff;
  B_12fe = 0;
  B_12fa = 0xffff;
  B_12f8 = 0;
  B_12f4 = 0xffff;
  B_12f2 = 0;
  B_12ee = 0xffff;
  B_12ec = 0;
  B_12e8 = 0xffff;
  B_12e6 = 0;
  B_12e2 = 0xffff;
  B_12e0 = 0;
  B_12dc = 0xffff;
  B_12da = 0;
  B_12d6 = 0xffff;
  B_12d4 = 0;
  B_12d0 = 0xffff;
  B_12ce = 0;
  B_12ca = 0xffff;
  B_12c8 = 0;
  B_12c4 = 0xffff;
  B_12c2 = 0;
  B_12be = 0xffff;
  B_12bc = 0;
  B_12b8 = 0xffff;
  B_12b6 = 0;
  B_12b2 = 0xffff;
  B_12b0 = 0;
  B_12ac = 0xffff;
  B_12aa = 0;
  B_12a6 = 0xffff;
  B_12a4 = 0;
  B_12a0 = 0xffff;
  B_129e = 0;
  B_129a = 0xffff;
  B_1298 = 0;
  B_1294 = 0xffff;
  B_132e = 0;
  B_1330 = 0;
  B_1332 = 0;
  B_1336 = 0;
  B_1338 = 0;
  B_133a = 0;
  B_133c = 0;
  B_133e = 0;
  B_1340 = 0;
  B_1342 = 6;
  B_1346 = 0;
  B_134a = 0;
  B_134e = 0;
  B_1352 = 0;
  B_1356 = 0;
  B_142e = 0;
  B_1430 = 0;
  B_1432 = 0;
  B_1434 = 0;
  B_1438 = 0;
  B_149c = 0xffff;
  B_1536 = s_Rosalind_of_Bedford_0001c024;
  B_1532 = 0xffff;
  B_1530 = 0;
  B_152e = 0;
  B_152c = 0x25;
  B_152a = 0x532;
  B_1528 = 0x24;
  B_1526 = 0;
  B_1524 = 0x10c;
  B_1522 = 0x42;
  B_1520 = 0x33;
  B_151e = 0x2d;
  B_151c = 0x7c;
  B_151a = 4;
  B_1518 = 0x5d;
  B_1516 = 0x3f;
  B_1514 = s_Rebecca_of_York_0001c038;
  B_1510 = 0xffff;
  B_150e = 0;
  B_150c = 0;
  B_150a = 0x25;
  B_1508 = 0x532;
  B_1506 = 0x322;
  B_1504 = 9;
  B_1502 = 0x114;
  B_1500 = 0x87;
  B_14fe = 0x28;
  B_14fc = 0x33;
  B_14fa = 0x7f;
  B_14f8 = 0x45;
  B_14f6 = 0x5d;
  B_14f4 = 0x40;
  B_14f2 = s_Katharine_of_Nottingham_0001c048;
  B_14ee = 0xffff;
  B_14ec = 0;
  B_14ea = 0;
  B_14e8 = 0x26;
  B_14e6 = 0;
  B_14e4 = 0x543;
  B_14e2 = 0x12;
  B_14e0 = 0xe0;
  B_14de = 0x85;
  B_14dc = 0x2f;
  B_14da = 0x3b;
  B_14d8 = 0xdd;
  B_14d6 = 4;
  B_14d4 = 0x5d;
  B_14d2 = 0x47;
  B_14d0 = s_Anne_of_Lancashire_0001c060;
  B_14cc = 0xffff;
  B_14ca = 0;
  B_14c8 = 0;
  B_14c6 = 0x26;
  B_14c4 = 0x24;
  B_14c2 = 0x752;
  B_14c0 = 0x1b;
  B_14be = 0x10c;
  B_14bc = 4;
  B_14ba = 0x2a;
  B_14b8 = 0x2e;
  B_14b6 = 0x7f;
  B_14b4 = 0x87;
  B_14b2 = 0x5d;
  B_14b0 = 0x40;
  B_172e = 0x25;
  B_172c = 1;
  B_172a = 0;
  B_1728 = 0x77;
  B_1726 = 0x5e;
  B_1724 = 0x82;
  B_1722 = 0x14;
  B_1720 = 0x25;
  B_171e = 0x80;
  B_171c = 0;
  B_171a = 0x9f;
  B_1718 = 0x54;
  B_1716 = 0xffec;
  B_1714 = 0x5f;
  B_1712 = 0x25;
  B_1710 = 0x8b;
  B_170e = 0x55;
  B_170c = 0x2f;
  B_170a = 6;
  B_1708 = 0x1c;
  B_1706 = 0x28;
  B_1704 = 0x25;
  B_1702 = 0xbf;
  B_1700 = 0x55;
  B_16fe = 0x2f;
  B_16fc = 6;
  B_16fa = 0x1c;
  B_16f8 = 0x28;
  B_16f6 = 0x25;
  B_16f4 = 0xbf;
  B_16f2 = 0x5d;
  B_16f0 = 0x2f;
  B_16ee = 6;
  B_16ec = 0x1c;
  B_16ea = 0x28;
  B_16e8 = 0x25;
  B_16e6 = 0xf2;
  B_16e4 = 0x55;
  B_16e2 = 0x2f;
  B_16e0 = 6;
  B_16de = 0x1c;
  B_16dc = 0x28;
  B_16da = 0x25;
  B_16d8 = 0xf2;
  B_16d6 = 0x5d;
  B_16d4 = 0x2f;
  B_16d2 = 6;
  B_16d0 = 0x1c;
  B_16ce = 0x28;
  B_16cc = 0x25;
  B_16ca = 0x128;
  B_16c8 = 5;
  B_16c6 = 0x17;
  B_16c4 = 8;
  B_16c2 = 0xd;
  B_16c0 = 0x17;
  B_16be = 0x25;
  B_16bc = 0x128;
  B_16ba = 0xf;
  B_16b8 = 0x17;
  B_16b6 = 8;
  B_16b4 = 0xd;
  B_16b2 = 0x17;
  B_16b0 = 0x25;
  B_16ae = 0x19;
  B_16ac = 99;
  B_16aa = 0x74;
  B_16a8 = 100;
  B_16a6 = 0x78;
  B_16a4 = 0xf;
  B_16a2 = 0x25;
  B_16a0 = 0x98;
  B_169e = 0x74;
  B_169c = 0xa7;
  B_169a = 0x53;
  B_1698 = 0xffe8;
  B_1696 = 0x65;
  B_1694 = 0x25;
  B_1692 = 0xa1;
  B_1690 = 0x65;
  B_168e = 0x2f;
  B_168c = 6;
  B_168a = 0x1a;
  B_1688 = 0x2a;
  B_1686 = 0x25;
  B_1684 = 0xd8;
  B_1682 = 0x65;
  B_1680 = 0x2f;
  B_167e = 6;
  B_167c = 0x1a;
  B_167a = 0x2a;
  B_1678 = 0x25;
  B_1676 = 0xd8;
  B_1674 = 0x6d;
  B_1672 = 0x2f;
  B_1670 = 6;
  B_166e = 0x1a;
  B_166c = 0x2a;
  B_166a = 0x25;
  B_1668 = 0x10b;
  B_1666 = 0x65;
  B_1664 = 0x2f;
  B_1662 = 6;
  B_1660 = 0x1a;
  B_165e = 0x2a;
  B_165c = 0x25;
  B_165a = 0x10b;
  B_1658 = 0x6d;
  B_1656 = 0x2f;
  B_1654 = 6;
  B_1652 = 0x1a;
  B_1650 = 0x2a;
  B_164e = 0x25;
  B_164c = 0x128;
  B_164a = 0x51;
  B_1648 = 0x17;
  B_1646 = 8;
  B_1644 = 0xc;
  B_1642 = 0x18;
  B_1640 = 0x25;
  B_163e = 0x128;
  B_163c = 0x5b;
  B_163a = 0x17;
  B_1638 = 8;
  B_1636 = 0xc;
  B_1634 = 0x18;
  B_1632 = 0x26;
  B_1630 = 0;
  B_162e = 0;
  B_162c = 0x78;
  B_162a = 0x68;
  B_1628 = 0x74;
  B_1626 = 0x10;
  B_1624 = 0x26;
  B_1622 = 0x82;
  B_1620 = 2;
  B_161e = 0xa6;
  B_161c = 0x4e;
  B_161a = 0xffea;
  B_1618 = 0x69;
  B_1616 = 0x26;
  B_1614 = 0x10f;
  B_1612 = 0x57;
  B_1610 = 0x2f;
  B_160e = 6;
  B_160c = 0x1b;
  B_160a = 0x2a;
  B_1608 = 0x26;
  B_1606 = 0x10f;
  B_1604 = 0x5f;
  B_1602 = 0x2f;
  B_1600 = 6;
  B_15fe = 0x1b;
  B_15fc = 0x2a;
  B_15fa = 0x26;
  B_15f8 = 0x10f;
  B_15f6 = 0x67;
  B_15f4 = 0x2f;
  B_15f2 = 6;
  B_15f0 = 0x1b;
  B_15ee = 0x2a;
  B_15ec = 0x26;
  B_15ea = 0x10f;
  B_15e8 = 0x6f;
  B_15e6 = 0x2f;
  B_15e4 = 6;
  B_15e2 = 0x1b;
  B_15e0 = 0x2a;
  B_15de = 0x26;
  B_15dc = 0x10f;
  B_15da = 0x77;
  B_15d8 = 0x2f;
  B_15d6 = 6;
  B_15d4 = 0x1b;
  B_15d2 = 0x2a;
  B_15d0 = 0x26;
  B_15ce = 0xab;
  B_15cc = 0x56;
  B_15ca = 0x17;
  B_15c8 = 8;
  B_15c6 = 0xc;
  B_15c4 = 0x16;
  B_15c2 = 0x26;
  B_15c0 = 0x91;
  B_15be = 0x56;
  B_15bc = 0x17;
  B_15ba = 8;
  B_15b8 = 0xc;
  B_15b6 = 0x16;
  B_15b4 = 0x26;
  B_15b2 = 0;
  B_15b0 = 0x6a;
  B_15ae = 100;
  B_15ac = 0x5d;
  B_15aa = 0x78;
  B_15a8 = 0x17;
  B_15a6 = 0x26;
  B_15a4 = 0x6c;
  B_15a2 = 0x75;
  B_15a0 = 0x9a;
  B_159e = 0x52;
  B_159c = 0xffe4;
  B_159a = 0x5e;
  B_1598 = 0x26;
  B_1596 = 0x10f;
  B_1594 = 0xa0;
  B_1592 = 0x2f;
  B_1590 = 6;
  B_158e = 0x14;
  B_158c = 0x28;
  B_158a = 0x26;
  B_1588 = 0x10f;
  B_1586 = 0xa8;
  B_1584 = 0x2f;
  B_1582 = 6;
  B_1580 = 0x14;
  B_157e = 0x28;
  B_157c = 0x26;
  B_157a = 0x10f;
  B_1578 = 0xb0;
  B_1576 = 0x2f;
  B_1574 = 6;
  B_1572 = 0x14;
  B_1570 = 0x28;
  B_156e = 0x26;
  B_156c = 0x10f;
  B_156a = 0xb8;
  B_1568 = 0x2f;
  B_1566 = 6;
  B_1564 = 0x14;
  B_1562 = 0x28;
  B_1560 = 0x26;
  B_155e = 0x10f;
  B_155c = 0xc0;
  B_155a = 0x2f;
  B_1558 = 6;
  B_1556 = 0x14;
  B_1554 = 0x28;
  B_1552 = 0x26;
  B_1550 = 0x127;
  B_154e = 0x95;
  B_154c = 0x17;
  B_154a = 8;
  B_1548 = 0xc;
  B_1546 = 0x17;
  B_1544 = 0x26;
  B_1542 = 0x10d;
  B_1540 = 0x95;
  B_153e = 0x17;
  B_153c = 8;
  B_153a = 0xc;
  B_1538 = 0x17;
  B_17c4 = s_Wilfred_of_Ivanhoe_0001c074;
  B_17c0 = 7;
  B_17be = 8;
  B_17bc = 6;
  B_17ba = 5;
  B_17b8 = 8;
  B_17b6 = 0x84;
  B_17b4 = 0;
  B_17b2 = 0xb1;
  B_17b0 = 0;
  B_17ae = 0xdd;
  B_17ac = 0;
  B_17aa = 0x29;
  B_17a8 = 0x34;
  B_17a6 = s_Geoffrey_Longsword_0001c088;
  B_17a2 = 6;
  B_17a0 = 6;
  B_179e = 9;
  B_179c = 5;
  B_179a = 9;
  B_1798 = 0x84;
  B_1796 = 0x40;
  B_1794 = 0xb1;
  B_1792 = 0x40;
  B_1790 = 0xdd;
  B_178e = 0x40;
  B_178c = 0x2b;
  B_178a = 0x33;
  B_1788 = s_Cedric_of_Rotherwood_0001c09c;
  B_1784 = 10;
  B_1782 = 7;
  B_1780 = 4;
  B_177e = 6;
  B_177c = 7;
  B_177a = 0;
  B_1778 = 0;
  B_1776 = 0x2b;
  B_1774 = 0;
  B_1772 = 0x57;
  B_1770 = 0;
  B_176e = 0x28;
  B_176c = 0x38;
  B_176a = s_Wolfric_the_Wild_0001c0b2;
  B_1766 = 5;
  B_1764 = 10;
  B_1762 = 5;
  B_1760 = 7;
  B_175e = 7;
  B_175c = 0;
  B_175a = 0x42;
  B_1758 = 0x2b;
  B_1756 = 0x42;
  B_1754 = 0x56;
  B_1752 = 0x42;
  B_1750 = 0x28;
  B_174e = 0x30;
  B_174c = s_Robin_of_Locksley_0001c0c4;
  B_1748 = 8;
  B_1746 = 3;
  B_1744 = 10;
  B_1742 = 0xffff;
  B_1740 = 0;
  B_173e = 0x5c;
  B_173c = 9;
  B_173a = 0x2f;
  B_1738 = 9;
  B_1736 = 1;
  B_1734 = 9;
  B_1732 = 0x31;
  B_1730 = 0x3a;
  B_185a = s_Brian_de_Bois_Guilbert_0001c0d6;
  B_1856 = 8;
  B_1854 = 10;
  B_1852 = 8;
  B_1850 = 8;
  B_184e = 0xf;
  B_184c = 0x2f;
  B_184a = 0x81;
  B_1848 = 0x2f;
  B_1846 = 0x81;
  B_1844 = 0x2f;
  B_1842 = 0x81;
  B_1840 = 0x25;
  B_183e = 0x38;
  B_183c = s_Phillip_Malvoisin_0001c0ee;
  B_1838 = 7;
  B_1836 = 8;
  B_1834 = 6;
  B_1832 = 10;
  B_1830 = 0x12;
  B_182e = 1;
  B_182c = 0x82;
  B_182a = 1;
  B_1828 = 0x82;
  B_1826 = 1;
  B_1824 = 0x82;
  B_1822 = 0x28;
  B_1820 = 0x34;
  B_181e = s_Reginald_Font_deBoeuf_0001c100;
  B_181a = 5;
  B_1818 = 7;
  B_1816 = 10;
  B_1814 = 6;
  B_1812 = 0x11;
  B_1810 = 0x59;
  B_180e = 0x84;
  B_180c = 0x59;
  B_180a = 0x84;
  B_1808 = 0x59;
  B_1806 = 0x84;
  B_1804 = 0x2c;
  B_1802 = 0x2f;
  B_1800 = s_Edmund_the_Grim_0001c116;
  B_17fc = 10;
  B_17fa = 5;
  B_17f8 = 8;
  B_17f6 = 8;
  B_17f4 = 0x10;
  B_17f2 = 0xb6;
  B_17f0 = 0x82;
  B_17ee = 0xb6;
  B_17ec = 0x82;
  B_17ea = 0xb6;
  B_17e8 = 0x82;
  B_17e6 = 0x24;
  B_17e4 = 0x33;
  B_17e2 = s_Roger_Falconbridge_0001c126;
  B_17de = 8;
  B_17dc = 8;
  B_17da = 9;
  B_17d8 = 7;
  B_17d6 = 0xf;
  B_17d4 = 0x8a;
  B_17d2 = 0x81;
  B_17d0 = 0x8a;
  B_17ce = 0x81;
  B_17cc = 0x8a;
  B_17ca = 0x81;
  B_17c8 = 0x22;
  B_17c6 = 0x33;
  B_1cdc = s_Sherwood_Forest_0001c13a;
  B_1cd8 = 0xf;
  B_1cd6 = 0;
  B_1cd4 = 0;
  B_1cd2 = 0xffff;
  B_1cd0 = 0x7d;
  B_1cce = 7;
  B_1ccc = 0x19;
  B_1cca = 0xb;
  B_1cc8 = 0xc1;
  B_1cc6 = 0x2f;
  B_1cc4 = 0;
  B_1cc2 = 0;
  B_1cc0 = 0;
  B_1cbe = 0;
  B_1cbc = 0;
  B_1cba = 0;
  B_1cb8 = 0;
  B_1cb6 = 0;
  B_1cb4 = 0;
  B_1cb2 = 0;
  B_1cb0 = 0;
  B_1cae = s_Cumbria_0001c14a;
  B_1caa = 1;
  B_1ca8 = 1;
  B_1ca6 = 5;
  B_1ca4 = 3;
  B_1ca2 = 0x43;
  B_1ca0 = 3;
  B_1c9e = 0x31;
  B_1c9c = 0x1b;
  B_1c9a = 0x90;
  B_1c98 = 0xc;
  B_1c96 = 0xa9;
  B_1c94 = 0x12;
  B_1c92 = 0xb1;
  B_1c90 = 0x17;
  B_1c8e = 2;
  B_1c8c = 4;
  B_1c8a = 0;
  B_1c88 = 0;
  B_1c86 = 0;
  B_1c84 = 0;
  B_1c82 = 0;
  B_1c80 = s_Yorkshire_0001c152;
  B_1c7c = 0xffff;
  B_1c7a = 0;
  B_1c78 = 6;
  B_1c76 = 2;
  B_1c74 = 0xfc;
  B_1c72 = 7;
  B_1c70 = 0x3d;
  B_1c6e = 0x28;
  B_1c6c = 0xb6;
  B_1c6a = 0xc;
  B_1c68 = 0xd5;
  B_1c66 = 0x11;
  B_1c64 = 0xcb;
  B_1c62 = 0x20;
  B_1c60 = 1;
  B_1c5e = 4;
  B_1c5c = 5;
  B_1c5a = 6;
  B_1c58 = 0;
  B_1c56 = 0;
  B_1c54 = 0;
  B_1c52 = s_Gwynedd_0001c15c;
  B_1c4e = 0xffff;
  B_1c4c = 0;
  B_1c4a = 8;
  B_1c48 = 2;
  B_1c46 = 0x49;
  B_1c44 = 0x25;
  B_1c42 = 0x35;
  B_1c40 = 0x28;
  B_1c3e = 0x73;
  B_1c3c = 0x3c;
  B_1c3a = 0x8e;
  B_1c38 = 0x59;
  B_1c36 = 0x87;
  B_1c34 = 0x45;
  B_1c32 = 4;
  B_1c30 = 7;
  B_1c2e = 8;
  B_1c2c = 0;
  B_1c2a = 0;
  B_1c28 = 0;
  B_1c26 = 0;
  B_1c24 = s_Lancashire_0001c164;
  B_1c20 = 0xffff;
  B_1c1e = 0;
  B_1c1c = 3;
  B_1c1a = 4;
  B_1c18 = 0xd;
  B_1c16 = 3;
  B_1c14 = 0x25;
  B_1c12 = 0x29;
  B_1c10 = 0x9b;
  B_1c0e = 0x22;
  B_1c0c = 0xaa;
  B_1c0a = 0x3e;
  B_1c08 = 0xaa;
  B_1c06 = 0x2e;
  B_1c04 = 1;
  B_1c02 = 2;
  B_1c00 = 3;
  B_1bfe = 5;
  B_1bfc = 8;
  B_1bfa = 9;
  B_1bf8 = 0;
  B_1bf6 = s_Nottingham_0001c170;
  B_1bf2 = 2;
  B_1bf0 = 1;
  B_1bee = 7;
  B_1bec = 2;
  B_1bea = 0x8b;
  B_1be8 = 0x19;
  B_1be6 = 0x23;
  B_1be4 = 0x1d;
  B_1be2 = 0xbc;
  B_1be0 = 0x38;
  B_1bde = 0xc9;
  B_1bdc = 0x3a;
  B_1bda = 0xd0;
  B_1bd8 = 0x3d;
  B_1bd6 = 2;
  B_1bd4 = 4;
  B_1bd2 = 6;
  B_1bd0 = 9;
  B_1bce = 0;
  B_1bcc = 0;
  B_1bca = 0;
  B_1bc8 = s_Lincolnshire_0001c17c;
  B_1bc4 = 0xffff;
  B_1bc2 = 0;
  B_1bc0 = 6;
  B_1bbe = 3;
  B_1bbc = 0xc3;
  B_1bba = 2;
  B_1bb8 = 0x20;
  B_1bb6 = 0x2b;
  B_1bb4 = 0xd9;
  B_1bb2 = 0x2e;
  B_1bb0 = 0xe6;
  B_1bae = 0x4d;
  B_1bac = 0xe6;
  B_1baa = 0x39;
  B_1ba8 = 2;
  B_1ba6 = 5;
  B_1ba4 = 9;
  B_1ba2 = 10;
  B_1ba0 = 0xb;
  B_1b9e = 0;
  B_1b9c = 0;
  B_1b9a = s_Glamorgan_0001c18a;
  B_1b96 = 0xffff;
  B_1b94 = 0;
  B_1b92 = 8;
  B_1b90 = 1;
  B_1b8e = 2;
  B_1b8c = 0x3b;
  B_1b8a = 0x49;
  B_1b88 = 0x2d;
  B_1b86 = 0x5f;
  B_1b84 = 0x5b;
  B_1b82 = 0x77;
  B_1b80 = 0x71;
  B_1b7e = 0x86;
  B_1b7c = 0x6f;
  B_1b7a = 3;
  B_1b78 = 8;
  B_1b76 = 0xc;
  B_1b74 = 0;
  B_1b72 = 0;
  B_1b70 = 0;
  B_1b6e = 0;
  B_1b6c = s_Clwyd_0001c194;
  B_1b68 = 3;
  B_1b66 = 1;
  B_1b64 = 7;
  B_1b62 = 3;
  B_1b60 = 0x5b;
  B_1b5e = 0x5d;
  B_1b5c = 0x1a;
  B_1b5a = 0x2e;
  B_1b58 = 0x99;
  B_1b56 = 0x4b;
  B_1b54 = 0xa8;
  B_1b52 = 0x4f;
  B_1b50 = 0xa2;
  B_1b4e = 0x66;
  B_1b4c = 3;
  B_1b4a = 4;
  B_1b48 = 7;
  B_1b46 = 9;
  B_1b44 = 0xc;
  B_1b42 = 0;
  B_1b40 = 0;
  B_1b3e = s_Leicester_0001c19a;
  B_1b3a = 0xffff;
  B_1b38 = 0;
  B_1b36 = 5;
  B_1b34 = 2;
  B_1b32 = 0xd2;
  B_1b30 = 0x36;
  B_1b2e = 0x30;
  B_1b2c = 0x32;
  B_1b2a = 0xaf;
  B_1b28 = 0x41;
  B_1b26 = 0xb8;
  B_1b24 = 0x4f;
  B_1b22 = 0xc1;
  B_1b20 = 0x59;
  B_1b1e = 4;
  B_1b1c = 5;
  B_1b1a = 6;
  B_1b18 = 8;
  B_1b16 = 10;
  B_1b14 = 0xc;
  B_1b12 = 0xd;
  B_1b10 = s_Cambridge_0001c1a4;
  B_1b0c = 0xffff;
  B_1b0a = 0;
  B_1b08 = 3;
  B_1b06 = 5;
  B_1b04 = 0x112;
  B_1b02 = 0x69;
  B_1b00 = 0x24;
  B_1afe = 0x25;
  B_1afc = 0xdd;
  B_1afa = 0x55;
  B_1af8 = 0xf5;
  B_1af6 = 0x68;
  B_1af4 = 0xe5;
  B_1af2 = 0x5e;
  B_1af0 = 6;
  B_1aee = 9;
  B_1aec = 0xb;
  B_1aea = 0xd;
  B_1ae8 = 0xe;
  B_1ae6 = 0;
  B_1ae4 = 0;
  B_1ae2 = s_Norfolk_0001c1ae;
  B_1ade = 4;
  B_1adc = 1;
  B_1ada = 5;
  B_1ad8 = 6;
  B_1ad6 = 0x114;
  B_1ad4 = 0x37;
  B_1ad2 = 0x28;
  B_1ad0 = 0x2a;
  B_1ace = 0xf8;
  B_1acc = 0x4b;
  B_1aca = 0;
  B_1ac8 = 0;
  B_1ac6 = 0x108;
  B_1ac4 = 0x62;
  B_1ac2 = 6;
  B_1ac0 = 10;
  B_1abe = 0xe;
  B_1abc = 0;
  B_1aba = 0;
  B_1ab8 = 0;
  B_1ab6 = 0;
  B_1ab4 = s_Gloucester_0001c1b6;
  B_1ab0 = 0xffff;
  B_1aae = 0;
  B_1aac = 6;
  B_1aaa = 7;
  B_1aa8 = 0x80;
  B_1aa6 = 0x61;
  B_1aa4 = 0x1a;
  B_1aa2 = 0x28;
  B_1aa0 = 0xa8;
  B_1a9e = 0x62;
  B_1a9c = 0xb4;
  B_1a9a = 0x69;
  B_1a98 = 0xb0;
  B_1a96 = 0x74;
  B_1a94 = 7;
  B_1a92 = 8;
  B_1a90 = 9;
  B_1a8e = 0xd;
  B_1a8c = 0x10;
  B_1a8a = 0x11;
  B_1a88 = 0;
  B_1a86 = s_Buckingham_0001c1c2;
  B_1a82 = 5;
  B_1a80 = 1;
  B_1a7e = 2;
  B_1a7c = 8;
  B_1a7a = 0xb0;
  B_1a78 = 0x60;
  B_1a76 = 0x23;
  B_1a74 = 0x26;
  B_1a72 = 0xc1;
  B_1a70 = 0x61;
  B_1a6e = 0;
  B_1a6c = 0;
  B_1a6a = 200;
  B_1a68 = 0x72;
  B_1a66 = 9;
  B_1a64 = 10;
  B_1a62 = 0xc;
  B_1a60 = 0xe;
  B_1a5e = 0x11;
  B_1a5c = 0;
  B_1a5a = 0;
  B_1a58 = s_Essex_0001c1ce;
  B_1a54 = 0xffff;
  B_1a52 = 0;
  B_1a50 = 4;
  B_1a4e = 6;
  B_1a4c = 200;
  B_1a4a = 0x8b;
  B_1a48 = 0x36;
  B_1a46 = 0x1b;
  B_1a44 = 0xdd;
  B_1a42 = 0x70;
  B_1a40 = 0xea;
  B_1a3e = 0x80;
  B_1a3c = 0xf5;
  B_1a3a = 0x77;
  B_1a38 = 10;
  B_1a36 = 0xb;
  B_1a34 = 0xd;
  B_1a32 = 0x11;
  B_1a30 = 0x12;
  B_1a2e = 0;
  B_1a2c = 0;
  B_1a2a = s_Cornwall_0001c1d4;
  B_1a26 = 6;
  B_1a24 = 1;
  B_1a22 = 6;
  B_1a20 = 8;
  B_1a1e = 9;
  B_1a1c = 0x7b;
  B_1a1a = 0x4e;
  B_1a18 = 0x25;
  B_1a16 = 0x52;
  B_1a14 = 0x95;
  B_1a12 = 0;
  B_1a10 = 0;
  B_1a0e = 0x7e;
  B_1a0c = 0x9c;
  B_1a0a = 0x10;
  B_1a08 = 0;
  B_1a06 = 0;
  B_1a04 = 0;
  B_1a02 = 0;
  B_1a00 = 0;
  B_19fe = 0;
  B_19fc = s_Dorset_0001c1de;
  B_19f8 = 0xffff;
  B_19f6 = 0;
  B_19f4 = 3;
  B_19f2 = 4;
  B_19f0 = 0x44;
  B_19ee = 0x9b;
  B_19ec = 0x3b;
  B_19ea = 0x2c;
  B_19e8 = 0x8e;
  B_19e6 = 0x82;
  B_19e4 = 0xbc;
  B_19e2 = 0x89;
  B_19e0 = 0xa5;
  B_19de = 0x95;
  B_19dc = 0xc;
  B_19da = 0xf;
  B_19d8 = 0x11;
  B_19d6 = 0;
  B_19d4 = 0;
  B_19d2 = 0;
  B_19d0 = 0;
  B_19ce = s_Hampshire_0001c1e6;
  B_19ca = 0xffff;
  B_19c8 = 0;
  B_19c6 = 4;
  B_19c4 = 3;
  B_19c2 = 0x85;
  B_19c0 = 0x9c;
  B_19be = 0x39;
  B_19bc = 0x29;
  B_19ba = 0xbd;
  B_19b8 = 0x7f;
  B_19b6 = 0xe2;
  B_19b4 = 0x8f;
  B_19b2 = 0xcd;
  B_19b0 = 0x8d;
  B_19ae = 0xc;
  B_19ac = 0xd;
  B_19aa = 0xe;
  B_19a8 = 0x10;
  B_19a6 = 0x12;
  B_19a4 = 0;
  B_19a2 = 0;
  B_19a0 = s_Sussex_0001c1f0;
  B_199c = 0xffff;
  B_199a = 0;
  B_1998 = 4;
  B_1996 = 7;
  B_1994 = 0xf8;
  B_1992 = 0x9c;
  B_1990 = 0x42;
  B_198e = 0x1c;
  B_198c = 0xd8;
  B_198a = 0x8a;
  B_1988 = 0xee;
  B_1986 = 0x9a;
  B_1984 = 0xfb;
  B_1982 = 0x90;
  B_1980 = 0xe;
  B_197e = 0x11;
  B_197c = 0;
  B_197a = 0;
  B_1978 = 0;
  B_1976 = 0;
  B_1974 = 0;
  B_1cea = 0xf;
  B_1ce8 = 1;
  B_1ce6 = 3;
  B_1ce4 = 5;
  B_1ce2 = 4;
  B_1ce0 = 6;
  B_1cde = 7;
  B_1cf8 = 0;
  B_1d18 = 0;
  B_1d28 = 0;
  B_236a = 0;
  B_2366 = 0;
  B_2364 = 0;
  B_2360 = 9;
  B_235e = 0x8300;
  B_235c = 0;
  B_2358 = 0;
  B_2356 = 0;
  B_2352 = 0;
  B_2350 = 0;
  B_234c = 0x102;
  B_234a = 0x8300;
  B_2348 = 0;
  B_2344 = 0x200;
  B_2342 = 0;
  B_233e = 0;
  B_233c = 0;
  B_2338 = 0x102;
  B_2336 = 0x8300;
  B_2334 = 0;
  B_2330 = 0x200;
  B_236c = 0x200;
  B_23be = D_3878;
  B_23ba = D_387c;
  B_23c2 = D_3880;
  B_23ca = D_3884;
  B_23c6 = D_3888;
  B_23cc = 7;
  B_23f4 = 0x2a;
  B_23f0 = 0x1bc;
  B_23ec = 0x1b6;
  B_23e8 = 0x1c8;
  B_23e4 = 0x1da;
  B_23e0 = 0x108;
  B_23dc = 0x48;
  return;
}


// ---------------------------------------- f_d550 @ 000001ec

void f_d550(undefined4 param_11)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  tune1_sherwood();
  uVar1 = pic_slot();
  show_picture();
  wait_click();
  uVar2 = (undefined2)B_1352;
  if (B_1ca == 0) {
    if (B_1c8 < 3) {
      sprintf(uVar2,0x990e /* D_d32 "Riding to Sherwood Forest, you seek Robin's aid " */,uVar1);
      if (param_11._0_2_ == 3) {
        strcat((short)B_1352,0x99aa /* D_dce "  Turning to the Friar he says "Fetch my sword. " */);
      }
      else {
        strcat((short)B_1352,0x9a00 /* D_e24 "  "I will send enough men to help you in this en" */);
      }
      text_page();
      B_1ca = 1;
      B_1c8 = B_1c8 + 1;
    }
    else {
      sprintf(uVar2,0x9a46 /* D_e6a "Robin welcomes you to Sherwood and orders a cele" */,uVar1);
      strcat((short)B_1352,0x9ad4 /* D_ef8 "  He replies, "I pledged to assist you three tim" */);
      text_page();
    }
  }
  else {
    sprintf(uVar2,0x9880 /* D_ca4 "You return to Sherwood unexpectedly.  "Why have " */,uVar1);
    text_page();
  }
  slot_forget();
  f_123de();
  return;
}


// ---------------------------------------- f_ac34 @ 000001f2

undefined4 f_ac34(undefined4 param_11)

{
  sprintf((short)B_176,0x8bfe /* D_22 "%d " */);
  if ((param_11._0_2_ < 2) && (0 < param_11._0_2_)) {
    strcat((short)B_176,0x8c06 /* D_2a "man" */);
  }
  else {
    strcat((short)B_176,0x8c02 /* D_26 "men" */);
  }
  return B_176;
}


// ---------------------------------------- choose_character @ 000001f8

void choose_character(void)

{
  short sVar1;
  short sStack_8;
  
  pic_slot();
  show_picture();
  wait_release();
  pointer_show();
  sStack_8 = 0;
  while (sStack_8 == 0) {
    read_mouse();
    if (B_1432 != 0) {
      if (B_1430 < 100) {
        sStack_8 = 1;
      }
      else {
        sStack_8 = 2;
      }
      if (0xa0 < B_142e) {
        sStack_8 = sStack_8 + 2;
      }
    }
  }
  pointer_hide();
  f_123ee();
  sVar1 = random();
  B_1cf6 = sVar1 + 1;
  f_59e8(sStack_8 * 0x1e + 0x73fa,B_1cf6 * 0x28 + 0x726a);
  *(short *)(&B_194c + (short)(B_1cf6 * 0x28)) = sStack_8 + 3;
  sprintf(B_1352,0xc436 /* D_385a "Welcome, Sir %s!" */,
                     (short)*(undefined4 *)(&B_1972 + (short)(B_1cf6 * 0x28)));
  text_page();
  slot_free();
  return;
}


// ---------------------------------------- music_stop @ 000001fe

void music_stop(void)

{
  __m68k_trap(0xe);
  return;
}


// ---------------------------------------- sample_play @ 00000204

void sample_play(void)

{
  B_1d28 = 1;
  f_10536();
  f_10598();
  B_1d28 = 0;
  return;
}


// ---------------------------------------- f_e50a @ 0000020a

short f_e50a(undefined4 param_1)

{
  short sStack_8;
  short sStack_6;
  
  sStack_8 = 0;
  for (sStack_6 = 1; sStack_6 < 0x13; sStack_6 = sStack_6 + 1) {
    if ((param_1._2_2_ == 0) ||
       (*(short *)((int)&B_1cd6 + (int)(short)(sStack_6 * 0x2e)) == 0)) {
      if (((*(short *)((int)&B_1cd8 + (int)(short)(sStack_6 * 0x2e)) == param_1._0_2_) &&
          (sStack_6 != *(short *)(&B_196c + (short)(param_1._0_2_ * 0x28)))) &&
         ((sStack_8 == 0 ||
          (*(short *)((int)&B_1cd2 + (int)(short)(sStack_8 * 0x2e)) <
           *(short *)((int)&B_1cd2 + (int)(short)(sStack_6 * 0x2e)))))) {
        sStack_8 = sStack_6;
      }
    }
  }
  return sStack_8;
}


// ---------------------------------------- f_dcc4 @ 00000210

undefined4 f_dcc4(undefined4 param_1,undefined2 param_2)

{
  undefined4 uVar1;
  
  if (*(short *)(&B_195e + (short)(param_1._0_2_ * 0x28)) < param_1._2_2_) {
    if (param_1._0_2_ == B_1cf6) {
      sprintf(B_1352,0xa6c6 /* D_1aea "You lack sufficient funds for %s." */,param_2);
    }
    text_page();
    uVar1 = 0;
  }
  else {
    *(short *)(&B_195e + (short)(param_1._0_2_ * 0x28)) =
         *(short *)(&B_195e + (short)(param_1._0_2_ * 0x28)) - param_1._2_2_;
    uVar1 = 1;
  }
  return uVar1;
}


// ---------------------------------------- f_d6ce @ 00000216

void f_d6ce(void)

{
  short sVar1;
  short sStack_6;
  
  for (sStack_6 = 0; sStack_6 < 7; sStack_6 = sStack_6 + 1) {
    *(undefined2 *)(&B_108a + (short)(sStack_6 << 1)) = 0xffff;
  }
  sVar1 = random();
  B_108c = sVar1 + 1;
  return;
}


// ---------------------------------------- f_da2c @ 0000021c

void f_da2c(undefined4 param_11)

{
  B_1156 = *(undefined2 *)(&B_10c + (short)(param_11._0_2_ * 10));
  B_1158 = *(undefined2 *)(&B_10a + (short)(param_11._0_2_ * 10));
  B_115a = *(undefined2 *)(&B_108 + (short)(param_11._0_2_ * 10));
  B_115c = 0;
  return;
}


// ---------------------------------------- f_f442 @ 00000222

void f_f442(undefined4 param_11)

{
  undefined2 uVar1;
  short sVar2;
  short sStack_6;
  
  uVar1 = B_1408;
  B_1408 = 0;
  pointer_hide();
  if (param_11._0_2_ != 0) {
    f_33e6();
  }
  sVar2 = pic_slot();
  pic_slot();
  if (sVar2 == B_1330) {
    copy_slot();
    show_picture();
  }
  for (sStack_6 = 1; sStack_6 < 0x13; sStack_6 = sStack_6 + 1) {
    f_f4f6(sVar2);
  }
  show_picture();
  B_1408 = uVar1;
  pointer_show();
  slot_free();
  slot_forget();
  return;
}


// ---------------------------------------- f_e604 @ 00000228

int f_e604(undefined4 param_1)

{
  short sVar1;
  int iVar2;
  undefined2 uVar3;
  ushort uVar4;
  undefined4 in_D0;
  short sStack_6;
  
  sStack_6 = 0;
  while( true ) {
    uVar4 = (ushort)((uint)in_D0 >> 0x10);
    if (6 < sStack_6) {
      return (uint)uVar4 << 0x10;
    }
    iVar2 = CONCAT22(uVar4,sStack_6) << 1;
    sVar1 = *(short *)((int)&B_1cbc + (int)(short)iVar2 + (int)(short)(param_1._0_2_ * 0x2e));
    uVar3 = (undefined2)((uint)iVar2 >> 0x10);
    in_D0 = CONCAT22(uVar3,sVar1);
    if (sVar1 == param_1._2_2_) break;
    sStack_6 = sStack_6 + 1;
  }
  return CONCAT22(uVar3,1);
}


// ---------------------------------------- f_d534 @ 0000022e

undefined2 f_d534(void)

{
  return B_1ca;
}


// ---------------------------------------- f_d76a @ 00000234

void f_d76a(void)

{
  short sVar1;
  short sVar2;
  short sStack_6;
  
  f_5acc();
  f_d544();
  f_10286();
  B_140c = 0;
  sStack_6 = 0;
  do {
    sVar2 = B_108c;
    if (6 < sStack_6) {
LAB_0000d7f6:
      B_107a = B_107a + 1;
      return;
    }
    f_d71c();
    sVar1 = f_5acc();
    *(short *)(&B_195e + (short)(sVar2 * 0x28)) =
         sVar1 + *(short *)(&B_195e + (short)(sVar2 * 0x28));
    if (sVar2 == B_1cf6) {
      f_d7fe();
    }
    else {
      f_f72c();
    }
    sVar2 = f_52f2();
    if (sVar2 != 0) {
      B_132c = 1;
      goto LAB_0000d7f6;
    }
    sStack_6 = sStack_6 + 1;
  } while( true );
}


// ---------------------------------------- f_e2c6 @ 0000023a

void f_e2c6(void)

{
  short sStack_6;
  
  B_1cee = 0xffff;
  B_1cec = 0;
  for (sStack_6 = 1; sStack_6 < 0x13; sStack_6 = sStack_6 + 1) {
    *(undefined2 *)((int)&B_1cd8 + (int)(short)(sStack_6 * 0x2e)) = 0xffff;
  }
  B_1cd8 = 0xf;
  B_1caa = 1;
  B_1bf2 = 2;
  B_1b68 = 3;
  B_1ade = 4;
  B_1a82 = 5;
  B_1a26 = 6;
  for (sStack_6 = 1; sStack_6 < 0x13; sStack_6 = sStack_6 + 1) {
    if (*(short *)((int)&B_1cd8 + (int)(short)(sStack_6 * 0x2e)) == -1) {
      *(undefined2 *)((int)&B_1cd6 + (int)(short)(sStack_6 * 0x2e)) = 0;
    }
  }
  return;
}


// ---------------------------------------- f_d630 @ 00000240

short f_d630(undefined4 param_1)

{
  short sVar1;
  short sStack_6;
  
  sStack_6 = *(short *)(&B_10c + (short)(param_1._2_2_ * 10));
  if (*(short *)(&B_52 + (short)(param_1._0_2_ * 10)) == param_1._2_2_) {
    sStack_6 = *(short *)(&B_4e + (short)(param_1._0_2_ * 10)) + sStack_6;
  }
  sVar1 = (sStack_6 / 2 + sStack_6) - *(short *)(&B_4e + (short)(B_1cf6 * 10));
  if (sVar1 < 0x33) {
    if (sVar1 < 2) {
      sVar1 = 2;
    }
  }
  else {
    sVar1 = 0x32;
  }
  return sVar1;
}


// ---------------------------------------- f_f3ea @ 00000246

undefined2 f_f3ea(undefined4 param_11)

{
  undefined2 uVar1;
  
  if ((((param_11._0_2_ == 1) || (param_11._0_2_ == 5)) || (param_11._0_2_ == 8)) ||
     (((param_11._0_2_ == 0xb || (param_11._0_2_ == 0xd)) || (param_11._0_2_ == 0xf)))) {
    uVar1 = 1;
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}


// ---------------------------------------- music_play @ 0000024c

void music_play(void)

{
  (*(code *)(B_1d20 + 0xac6))();
  __m68k_trap(0xe);
  return;
}


// ---------------------------------------- f_abdc @ 00000252

undefined4 f_abdc(undefined4 param_11)

{
  sprintf((short)B_176,0x8bdc /* D_0 "%d " */);
  if ((param_11._0_2_ < 2) && (0 < param_11._0_2_)) {
    strcat((short)B_176,0x8bf0 /* D_14 "piece of gold" */);
  }
  else {
    strcat((short)B_176,0x8be0 /* D_4 "pieces of gold" */);
  }
  return B_176;
}


// ---------------------------------------- f_f4f6 @ 00000258

undefined4 f_f4f6(undefined4 param_1,undefined4 param_2)

{
  short sVar1;
  undefined4 uVar2;
  
  if (*(short *)((int)&B_1cd8 + (int)(short)(param_2._0_2_ * 0x2e)) == -1) {
    stencil_copy(param_1,*(undefined2 *)
                                ((int)&B_1cce + (int)(short)(param_2._0_2_ * 0x2e)),
                       *(undefined2 *)((int)&B_1cca + (int)(short)(param_2._0_2_ * 0x2e)));
  }
  else {
    stencil_copy(param_1,*(undefined2 *)
                                ((int)&B_1cce + (int)(short)(param_2._0_2_ * 0x2e)),
                       *(undefined2 *)((int)&B_1cca + (int)(short)(param_2._0_2_ * 0x2e)));
  }
  if (*(short *)(&B_196a + (short)(B_1cf6 * 0x28)) == param_2._0_2_) {
    f_48d0(param_1._2_2_,0xb6);
  }
  if (*(short *)(&B_196c + (short)(B_1cf6 * 0x28)) == param_2._0_2_) {
    f_48d0(param_1._2_2_,0xb7);
  }
  sVar1 = *(short *)((int)&B_1cd6 + (int)(short)(param_2._0_2_ * 0x2e));
  uVar2 = CONCAT22((short)((uint)(param_2._0_2_ * 0x2e) >> 0x10),sVar1);
  if (sVar1 != 0) {
    uVar2 = f_f3ea();
    if ((short)uVar2 == 0) {
      uVar2 = f_48d0(param_1._2_2_,0x58);
    }
  }
  return uVar2;
}


// ---------------------------------------- f_f1c8 @ 0000025e

undefined2 f_f1c8(void)

{
  bool bVar1;
  undefined2 uVar2;
  short sVar3;
  
  f_f442();
  uVar2 = pic_slot();
  bVar1 = false;
  while (!bVar1) {
    sVar3 = f_f2ac();
    if (sVar3 == 1) {
      f_e36a(uVar2);
    }
    else if (sVar3 == 2) {
      f_123ee();
      f_f01c();
    }
    else if (sVar3 == 3) {
      f_123ee();
      f_ee9e();
    }
    else if (sVar3 == 4) {
      f_123ee();
      bVar1 = true;
    }
    else {
      f_4efc();
      f_e36a(uVar2);
    }
  }
  return 0;
}


// ---------------------------------------- music_load @ 00000264

void music_load(void)

{
  uint uVar1;
  undefined2 uVar2;
  short sVar3;
  uint *puVar4;
  
  gemdos(1);
  B_1d20 = (uint *)f_61ae();
  uVar2 = gemdos(1,0);
  gemdos(uVar2,0xcd00,(short)B_1d20);
  gemdos(uVar2);
  uVar1 = B_1406;
  sVar3 = 0x333f;
  puVar4 = B_1d20;
  do {
    *puVar4 = uVar1 ^ *puVar4;
    sVar3 = sVar3 + -1;
    puVar4 = puVar4 + 1;
  } while (sVar3 != -1);
  return;
}


// ---------------------------------------- f_10598 @ 0000026a

void f_10598(void)

{
  __m68k_trap(0xe);
  return;
}


// ---------------------------------------- f_1013e @ 00000270

void f_1013e(void)

{
  undefined2 uVar1;
  short sStack_6;
  
  for (sStack_6 = 1; sStack_6 < 7; sStack_6 = sStack_6 + 1) {
    uVar1 = f_5c6c(0x14);
    *(undefined2 *)(&B_1d06 + (short)(sStack_6 << 1)) = uVar1;
  }
  return;
}


// ---------------------------------------- f_10536 @ 00000276

void f_10536(void)

{
  __m68k_trap(0xe);
  return;
}


// ---------------------------------------- f_e47a @ 0000027c

short f_e47a(undefined4 param_11)

{
  short sStack_8;
  short sStack_6;
  
  sStack_8 = 0;
  for (sStack_6 = 1; sStack_6 < 0x13; sStack_6 = sStack_6 + 1) {
    if (((*(short *)((int)&B_1cd8 + (int)(short)(sStack_6 * 0x2e)) == param_11._0_2_) &&
        (sStack_6 != *(short *)(&B_196c + (short)(param_11._0_2_ * 0x28)))) &&
       ((sStack_8 == 0 ||
        (*(short *)((int)&B_1cd2 + (int)(short)(sStack_6 * 0x2e)) <
         *(short *)((int)&B_1cd2 + (int)(short)(sStack_8 * 0x2e)))))) {
      sStack_8 = sStack_6;
    }
  }
  return sStack_8;
}


// ---------------------------------------- f_d524 @ 00000282

void f_d524(void)

{
  B_1c8 = 0;
  B_1ca = 0;
  return;
}


// ---------------------------------------- f_12482 @ 00000288

void f_12482(void)

{
  short sVar1;
  
  f_33e6();
  sVar1 = f_5b92();
  if (sVar1 == 0) {
    f_1243e(4);
  }
  else {
    B_1414 = pic_slot();
    f_1243e(4);
  }
  return;
}


// ---------------------------------------- f_124cc @ 0000028e

void f_124cc(void)

{
  short sVar1;
  
  sVar1 = f_5b92();
  if (sVar1 == 0) {
    f_1243e(4);
  }
  else {
    f_1243e(4);
  }
  return;
}


// ---------------------------------------- f_13144 @ 00000294

int f_13144(undefined4 param_11)

{
  int iVar1;
  short sVar2;
  short sVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  short sStack_6;
  
  iVar1 = param_11._0_2_ * 10;
  if (*(short *)(&B_4e + (short)iVar1) != 0) {
    sVar2 = random();
    sStack_6 = sVar2 + 1;
    sVar3 = f_5b92();
    if (sVar3 != 0) {
      sStack_6 = sVar2 + 4;
    }
    iVar1 = f_5c6c(*(short *)(&B_4e + (short)(param_11._0_2_ * 10)) >> 1);
    sVar2 = (short)iVar1;
    if (sVar2 != 0) {
      *(short *)(&B_4e + (short)(sStack_6 * 10)) =
           sVar2 + *(short *)(&B_4e + (short)(sStack_6 * 10));
      *(short *)(&B_4e + (short)(param_11._0_2_ * 10)) =
           *(short *)(&B_4e + (short)(param_11._0_2_ * 10)) - sVar2;
      if (param_11._0_2_ == B_1cf6) {
        f_12504();
        uVar5 = (undefined2)*(undefined4 *)(&B_1972 + (short)(sStack_6 * 0x28));
        uVar4 = f_ac34((short)((uint)*(undefined4 *)
                                                  (&B_1972 + (short)(sStack_6 * 0x28)) >> 0x10
                                          ));
        sprintf((short)B_1352,0xa502 /* D_1926 "Norman infiltrators sow disention in your ranks." */,uVar4,uVar5);
      }
      else if (sStack_6 == B_1cf6) {
        f_124cc();
        uVar5 = (undefined2)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28));
        uVar4 = f_ac34((short)((uint)*(undefined4 *)
                                                  (&B_1972 + (short)(param_11._0_2_ * 0x28))
                                          >> 0x10));
        sprintf((short)B_1352,0xa562 /* D_1986 "%s deserted Sir %s's ranks to join your army." */,uVar4,uVar5);
      }
      else {
        sVar2 = f_5b92();
        if (sVar2 != 0) {
          f_12482();
          uVar6 = (undefined2)*(undefined4 *)(&B_1972 + (short)(sStack_6 * 0x28));
          uVar5 = (undefined2)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28));
          uVar4 = f_ac34((short)((uint)*(undefined4 *)
                                                    (&B_1972 + (short)(param_11._0_2_ * 0x28))
                                            >> 0x10),
                                     (short)((uint)*(undefined4 *)
                                                    (&B_1972 + (short)(sStack_6 * 0x28)) >>
                                            0x10));
          sprintf(B_1352,0xa590 /* D_19b4 "%s deserted Sir %s's ranks to join the army of %" */,uVar4,uVar5,uVar6);
        }
      }
      iVar1 = text_page();
    }
  }
  return iVar1;
}


// ---------------------------------------- opening_credits @ 0000029a

undefined2 opening_credits(void)

{
  undefined2 uVar1;
  
  B_142c = 0;
  tune0_opening();
  pic_slot();
  show_picture();
  sprintf((short)B_1352,0xaaaa /* D_1ece "Master Designer Software\n\nin association with\" */);
  strcat((short)B_1352,0xaada /* D_1efe "Jack M. Zufelt\nand\nAmerican Equity Resources\n" */);
  strcat((short)B_1352,0xab0a /* D_1f2e "Presents\n\nA\nCinemaware Production" */);
  text_page();
  wait_ticks8();
  wait_release();
  pic_slot();
  show_picture();
  wait_click();
  if (B_1432 == 0) {
    pic_slot();
    show_picture();
    sprintf((short)B_1352,0xab2c /* D_1f50 "Director:   Kellyn Beeck\n\nArt Director:   Jame" */);
    strcat((short)B_1352,0xab62 /* D_1f86 "\n\nComputography:\nRandy Platt and Bill Darrah" */);
    text_page();
    if (B_1096 == 0) {
      sprintf((short)B_1352,0xab90 /* D_1fb4 "Executive Producers:\nRobert and Phyllis Jacob" */);
      strcat((short)B_1352,0xabbe /* D_1fe2 "\n\nProducer:   John Cutter\n\nMusic:   Jim Cuom" */);
      text_page();
      if (B_1096 == 0) {
        sprintf((short)B_1352,0xac14 /* D_2038 "Artists:\n\nJeff Hilbers\nSteve Quinn\nRichard L" */);
        strcat((short)B_1352,0xac82 /* D_20a6 "\n\ncopyright 1986,1987\nMaster Designer Softwar" */);
        text_page();
        if (B_1096 == 0) {
          sprintf((short)B_1352,0xacb2 /* D_20d6 " - THE CAST -\n\nTHE SAXONS\n\nWilfred of Ivanho" */);
          strcat((short)B_1352,0xace2 /* D_2106 "Geoffrey Longsword\nCedric of Rotherwood\nWolfri" */);
          strcat((short)B_1352,0xad1c /* D_2140 "Robin of Locksley" */);
          text_page();
          if (B_1096 == 0) {
            sprintf((short)B_1352,0xad2e /* D_2152 "THE NORMANS\n\nBrian de Bois-Guilbert\nPhilip Ma" */);
            strcat((short)B_1352,0xad64 /* D_2188 "Reginald Font-de-Boeuf\nEdmund the Grim\nRoger F" */);
            text_page();
            if (B_1096 == 0) {
              sprintf((short)B_1352,0xad9e /* D_21c2 "THE LADIES\n\nRebecca of York\nKatherine of Nott" */);
              strcat((short)B_1352,0xadd4 /* D_21f8 "Anne of Lancashire\nRosalind of Bedford" */);
              text_page();
              if (B_1096 == 0) {
                sprintf((short)B_1352,0xadfc /* D_2220 "In the year of our Lord 1149 when the King retur" */);
                strcat((short)B_1352,0xae36 /* D_225a " the Holy Land, he knighted the six great warrio" */);
                strcat((short)B_1352,0xae72 /* D_2296 " carried him to victory over the infidels.  The " */);
                strcat((short)B_1352,0xaeaa /* D_22ce " subjects crowded into the palace to see him gra" */);
                strcat((short)B_1352,0xaee4 /* D_2308 ", wealth and vast dominions to each of the heroe" */);
                text_page();
                if (B_1096 == 0) {
                  sprintf((short)B_1352,0xaf18 /* D_233c "When the knights departed from the palace, five " */);
                  strcat((short)B_1352,0xaf50 /* D_2374 " their new lands.  One of the knights, a Saxon, " */);
                  strcat((short)B_1352,0xaf8c /* D_23b0 " horse toward Sherwood Forest..." */);
                  text_page();
                  if (B_1096 == 0) {
                    uVar1 = 0;
                  }
                  else {
                    uVar1 = 1;
                  }
                }
                else {
                  uVar1 = 1;
                }
              }
              else {
                uVar1 = 1;
              }
            }
            else {
              uVar1 = 1;
            }
          }
          else {
            uVar1 = 1;
          }
        }
        else {
          uVar1 = 1;
        }
      }
      else {
        uVar1 = 1;
      }
    }
    else {
      uVar1 = 1;
    }
  }
  else {
    uVar1 = 1;
  }
  return uVar1;
}


// ---------------------------------------- f_123f6 @ 000002a0

void f_123f6(void)

{
  return;
}


// ---------------------------------------- f_12384 @ 000002a6

void f_12384(void)

{
  music_play();
  return;
}


// ---------------------------------------- f_1241e @ 000002ac

void f_1241e(void)

{
  return;
}


// ---------------------------------------- f_113c8 @ 000002b2

short f_113c8(undefined4 param_1,undefined2 param_2)

{
  short sStack_6;
  
  if (param_1._0_2_ == B_1cf6) {
    sStack_6 = f_119d2(param_1._2_2_);
  }
  else {
    sStack_6 = f_120d0(param_1._2_2_,param_2);
  }
  B_140c = 0;
  if (9 < sStack_6) {
    sStack_6 = f_169e(param_1._2_2_,sStack_6);
  }
  return sStack_6;
}


// ---------------------------------------- f_12ad6 @ 000002b8

void f_12ad6(undefined4 param_11)

{
  short sVar1;
  short sStack_6;
  
  sVar1 = f_e50a(0,0);
  sStack_6 = sVar1;
  if (sVar1 == *(short *)(&B_196a + (short)(param_11._0_2_ * 0x28))) {
    *(undefined2 *)((int)&B_1cd8 + (int)(short)(sVar1 * 0x2e)) = 0xffff;
    sStack_6 = f_e50a(0);
    *(short *)((int)&B_1cd8 + (int)(short)(sVar1 * 0x2e)) = param_11._0_2_;
  }
  if (sStack_6 == 0) {
    sStack_6 = *(short *)(&B_196c + (short)(param_11._0_2_ * 0x28));
  }
  *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) =
       *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) -
       *(short *)((int)&B_1cd2 + (int)(short)(sStack_6 * 0x2e));
  if (*(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) < 0) {
    *(undefined2 *)(&B_195e + (short)(param_11._0_2_ * 0x28)) = 0;
  }
  if (param_11._0_2_ == B_1cf6) {
    f_12504();
    sprintf(B_1352,s_Plotters_cause_uprising_in__s__T_00019f5c,
                       (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(sStack_6 * 0x2e)),
                       (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
  }
  else {
    sVar1 = f_5b92();
    if (sVar1 == 0) {
      f_124cc();
      sprintf(B_1352,s_Sir__s_tries_to_increase_taxes_i_0001a010,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)),
                         (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(sStack_6 * 0x2e)))
      ;
    }
    else {
      f_12504();
      sprintf(B_1352,s_Plotters_cause_uprising_in__s__T_00019fb4,
                         (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(sStack_6 * 0x2e)),
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
    }
  }
  text_page();
  return;
}


// ---------------------------------------- f_1296c @ 000002be

undefined4 f_1296c(undefined4 param_11)

{
  short sVar3;
  int iVar1;
  undefined4 uVar2;
  short sStack_a;
  short sStack_6;
  
  sVar3 = f_e47a();
  iVar1 = CONCAT22((short)((uint)(param_11._0_2_ * 10) >> 0x10),
                   *(short *)(&B_52 + (short)(param_11._0_2_ * 10)));
  sStack_6 = sVar3;
  if (*(short *)(&B_52 + (short)(param_11._0_2_ * 10)) == sVar3) {
    *(undefined2 *)((int)&B_1cd8 + (int)(short)(sVar3 * 0x2e)) = 0xffff;
    sStack_6 = f_e47a();
    iVar1 = sVar3 * 0x2e;
    *(short *)((int)&B_1cd8 + (int)(short)iVar1) = param_11._0_2_;
  }
  uVar2 = CONCAT22((short)((uint)iVar1 >> 0x10),sStack_6);
  if (sStack_6 != 0) {
    sStack_a = 0;
    while (sStack_a == 0) {
      sVar3 = f_5baa();
      if (sVar3 == 0) {
        sStack_a = random();
        sStack_a = sStack_a + 4;
      }
      else {
        sStack_a = B_1cf6;
      }
      sVar3 = f_5c04();
      if (sVar3 != 0) {
        sStack_a = 0;
      }
    }
    f_618(0);
    f_5acc();
    f_5acc();
    if (sStack_a == B_1cf6) {
      sprintf(B_1352,s_Fed_up_with_his_tyranny__vassals_00019e82,
                         (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(sStack_6 * 0x2e)),
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
    }
    else {
      sprintf(B_1352,s_Norman_plotters_plant_seeds_of_u_00019ee2,
                         (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(sStack_6 * 0x2e)),
                         (short)*(undefined4 *)(&B_1972 + (short)(sStack_a * 0x28)));
    }
    text_page();
    uVar2 = f_12538(sStack_a);
  }
  return uVar2;
}


// ---------------------------------------- f_12e9c @ 000002c4

undefined4 f_12e9c(undefined4 param_11)

{
  undefined4 uVar1;
  undefined2 uVar2;
  short sVar3;
  
  uVar1 = f_12f72();
  if ((short)uVar1 != 0) {
    if (param_11._0_2_ == B_1cf6) {
      f_12504();
      uVar2 = f_ac34();
      sprintf(B_1352,0xa28e /* D_16b2 "Plotters lead a  revolt at home.  You lose %s re" */,uVar2);
    }
    else {
      sVar3 = f_5baa();
      if (sVar3 == 0) {
        f_12504();
        uVar2 = f_ac34();
        sprintf(B_1352,s_Rogues_break_into_the_castle_of_S_0001a31c,
                           (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)),
                           uVar2);
      }
      else {
        f_124cc();
        uVar2 = f_ac34();
        sprintf(B_1352,s_Vassals_rise_up_against_Sir__s__H_0001a2d6,
                           (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)),
                           uVar2);
      }
    }
    uVar1 = text_page();
  }
  return uVar1;
}


// ---------------------------------------- f_127c8 @ 000002ca

undefined4 f_127c8(undefined4 param_11)

{
  short sVar2;
  undefined2 uVar3;
  undefined4 uVar1;
  
  sVar2 = *(short *)(&B_4e + (short)(param_11._0_2_ * 10)) / 3;
  *(short *)(&B_4e + (short)(param_11._0_2_ * 10)) =
       *(short *)(&B_4e + (short)(param_11._0_2_ * 10)) - sVar2;
  uVar1 = CONCAT22((short)((uint)(param_11._0_2_ * 10) >> 0x10),sVar2);
  if (sVar2 != 0) {
    f_124cc();
    if (param_11._0_2_ == B_1cf6) {
      sprintf((short)B_1352,0x9d52 /* D_1176 "A Viking raid threatens your lands. Your army re" */);
    }
    else {
      uVar3 = f_ac34();
      sprintf((short)B_1352,0x9dae /* D_11d2 "Sir %s loses %s to a Viking raid." */,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)),
                         uVar3);
    }
    uVar1 = text_page();
  }
  return uVar1;
}


// ---------------------------------------- f_13092 @ 000002d0

void f_13092(undefined4 param_11)

{
  short sVar1;
  
  *(short *)(&B_4c + (short)(param_11._0_2_ * 10)) =
       *(short *)(&B_4c + (short)(param_11._0_2_ * 10)) + 3;
  if (B_1cf6 == param_11._0_2_) {
    f_124cc();
    sprintf((short)B_1352,0xa420 /* D_1844 "Three strong knights arrive, from Germany, to jo" */);
  }
  else {
    sVar1 = f_5b92();
    if (sVar1 == 0) {
      f_12482();
      sprintf(B_1352,0xa4bc /* D_18e0 "Three French knights arrive to join Sir %s and f" */,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
    }
    else {
      f_124cc();
      sprintf(B_1352,0xa476 /* D_189a "Three German knights arrive to join Sir %s and f" */,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
    }
  }
  text_page();
  return;
}


// ---------------------------------------- f_12870 @ 000002d6

short f_12870(undefined4 param_11)

{
  short sVar1;
  short sStack_6;
  
  sVar1 = f_1276c();
  sStack_6 = sVar1;
  if (*(short *)(&B_52 + (short)(param_11._0_2_ * 10)) == sVar1) {
    *(undefined2 *)((int)&B_1cd8 + (int)(short)(sVar1 * 0x2e)) = 0xffff;
    sStack_6 = f_1276c();
    *(short *)((int)&B_1cd8 + (int)(short)(sVar1 * 0x2e)) = param_11._0_2_;
  }
  if (sStack_6 != 0) {
    f_5acc();
    if (B_1cf6 == param_11._0_2_) {
      sprintf(B_1352,0x9dd0 /* D_11f4 "Danes invade England cutting a swath of destruct" */,
                         (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(sStack_6 * 0x2e)))
      ;
    }
    else {
      sprintf(B_1352,s_Danes_invade_and_capture_the_ter_00019e48,
                         (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(sStack_6 * 0x2e)),
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
    }
    text_page();
    sStack_6 = B_1cf6;
    if (B_1cf6 == param_11._0_2_) {
      sStack_6 = f_12538(9);
    }
  }
  return sStack_6;
}


// ---------------------------------------- f_1522c @ 000002dc

void f_1522c(undefined4 param_1)

{
  short sStack_6;
  
  sStack_6 = param_1._2_2_ + *(short *)(&B_1964 + (short)(param_1._0_2_ * 0x28));
  if (sStack_6 < 0xb) {
    if (sStack_6 < 0) {
      sStack_6 = 0;
    }
  }
  else {
    sStack_6 = 10;
  }
  *(short *)(&B_1964 + (short)(param_1._0_2_ * 0x28)) = sStack_6;
  return;
}


// ---------------------------------------- f_12c78 @ 000002e2

void f_12c78(undefined4 param_11)

{
  undefined2 uVar1;
  short sVar2;
  
  *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) =
       *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) -
       (*(short *)(&B_1960 + (short)(param_11._0_2_ * 0x28)) >> 1);
  if (param_11._0_2_ == B_1cf6) {
    f_12504();
    uVar1 = f_abdc();
    sprintf(B_1352,0xa06c /* D_1490 "After collecting the taxes, your sheriff is wayl" */,uVar1);
  }
  else {
    sVar2 = f_5b92();
    if (sVar2 == 0) {
      f_1251a();
      uVar1 = f_abdc();
      sprintf(B_1352,s_Robin_s_men_strike_at_the_Norman_0001a13a,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)),
                         uVar1);
    }
    else {
      f_12504();
      uVar1 = f_abdc();
      sprintf(B_1352,s_Norman_outlaws_attack_a_Saxon_ta_0001a0de,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)),
                         uVar1);
    }
  }
  text_page();
  return;
}


// ---------------------------------------- f_12fc0 @ 000002e8

void f_12fc0(undefined4 param_11)

{
  short sVar1;
  
  if (param_11._0_2_ == B_1cf6) {
    f_1251a();
    *(short *)(&B_195e + (short)(B_1cf6 * 0x28)) =
         *(short *)(&B_195e + (short)(B_1cf6 * 0x28)) + 0x14;
    sprintf((short)B_1352,0xa35e /* D_1782 "Robin sacks a Norman caravan.  He sends 20 gold " */);
  }
  else {
    sVar1 = f_5baa();
    if (sVar1 == 0) {
      f_124cc();
      *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) =
           *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) + 0x14;
      sprintf(B_1352,0xa3e0 /* D_1804 "Loyal vassals of Sir %s send him an annuity of 2" */,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
    }
    else {
      f_12482();
      *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) =
           *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) + 0x14;
      sprintf(B_1352,0xa3a8 /* D_17cc "Sir %s melts down a family heirloom for 20 gold " */,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
    }
  }
  text_page();
  return;
}


// ---------------------------------------- f_123de @ 000002ee

void f_123de(void)

{
  return;
}


// ---------------------------------------- f_12d5a @ 000002f4

void f_12d5a(undefined4 param_11)

{
  short sVar1;
  
  sVar1 = f_12e06();
  if (sVar1 != 0) {
    if (param_11._0_2_ == B_1cf6) {
      f_12482();
      sprintf((short)B_1352,0xa18c /* D_15b0 "Norman spies sabotage your catapults.  The might" */);
    }
    else {
      sVar1 = f_5baa();
      if (sVar1 == 0) {
        f_12482();
        sprintf(B_1352,0xa248 /* D_166c "Norman spies sabotage catapults.  Sir %s loses a" */,
                           (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
      }
      else {
        f_1251a();
        sprintf(B_1352,0xa1f0 /* D_1614 "Robin and his men raid the castle of %s.  They s" */,
                           (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
      }
    }
    text_page();
  }
  return;
}


// ---------------------------------------- text_page @ 000002fa

ushort text_page(undefined4 param_11)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  short sVar8;
  undefined2 uVar9;
  short sVar10;
  undefined2 uVar11;
  ushort uVar12;
  
  uVar9 = B_1408;
  B_1096 = 0;
  uVar12 = (ushort)(*B_1352 == '\0');
  if (uVar12 == 0) {
    B_1408 = 0;
    B_108e = param_11._0_2_;
    sVar8 = param_11._0_2_ * 8;
    sVar10 = *(short *)((int)&B_496 + (int)(short)(B_1332 * 0x10)) % 0x10;
    uVar1 = *(undefined2 *)((int)&B_494 + (int)(short)(B_1332 * 0x10));
    uVar2 = *(undefined2 *)((int)&B_492 + (int)(short)(B_1332 * 0x10));
    uVar11 = copy_slot();
    pic_slot();
    uVar3 = *(undefined2 *)((int)&B_10c6 + (int)(short)(param_11._0_2_ << 4));
    uVar4 = *(undefined2 *)((int)&B_10c6 + (int)(short)((sVar8 + 1) * 2));
    uVar5 = *(undefined2 *)((int)&B_10c6 + (int)(short)((sVar8 + 3) * 2));
    uVar6 = *(undefined2 *)((int)&B_10c6 + (int)(short)((sVar8 + 5) * 2));
    uVar7 = *(undefined2 *)((int)&B_10c6 + (int)(short)((sVar8 + 7) * 2));
    stencil_copy(uVar11,CONCAT22(uVar3,uVar4),uVar5,uVar6,sVar10,uVar12,
                       *(undefined2 *)((int)&B_10c6 + (int)(short)((sVar8 + 6) * 2)),
                       *(undefined2 *)((int)&B_10c6 + (int)(short)((sVar8 + 4) * 2)),
                       *(undefined2 *)((int)&B_10c6 + (int)(short)((sVar8 + 2) * 2)));
    stencil_copy(uVar11,CONCAT22(uVar3,uVar4),uVar5,uVar6,uVar2);
    stencil_copy(uVar11,CONCAT22(uVar3,uVar4),uVar5,uVar6,uVar1);
    slot_forget();
    text_layout(sVar10,uVar6,uVar7);
    if (param_11._0_2_ == 0) {
      B_1420 = 0x28;
    }
    show_picture();
    slot_free();
    if (B_1090 != 0) {
      wait_ticks8();
    }
    wait_click();
    if (B_1432 != 0) {
      B_1096 = 1;
    }
    if (B_1094 != 0) {
      f_4d6a();
    }
    uVar12 = show_picture();
    B_1420 = 0x42;
  }
  B_1408 = uVar9;
  return uVar12;
}


// ---------------------------------------- f_123ee @ 00000300

void f_123ee(void)

{
  return;
}


// ---------------------------------------- f_123e6 @ 00000306

void f_123e6(void)

{
  return;
}


// ---------------------------------------- f_12396 @ 0000030c

void f_12396(void)

{
  music_play();
  return;
}


// ---------------------------------------- f_15164 @ 00000312

short f_15164(undefined4 param_11)

{
  short sStack_8;
  short sStack_6;
  
  sStack_8 = 0;
  for (sStack_6 = 1; sStack_6 < 0x13; sStack_6 = sStack_6 + 1) {
    if ((*(short *)((int)&B_1cd8 + (int)(short)(sStack_6 * 0x2e)) == param_11._0_2_) &&
       (*(short *)((int)&B_1cd6 + (int)(short)(sStack_6 * 0x2e)) == 0)) {
      sStack_8 = sStack_8 + 1;
    }
  }
  return sStack_8;
}


// ---------------------------------------- f_14a86 @ 00000318

void f_14a86(void)

{
  f_1496e();
  return;
}


// ---------------------------------------- f_1409a @ 0000031e

void f_1409a(undefined4 param_11)

{
  short sStack_6;
  
  f_33e6();
  for (sStack_6 = 0; sStack_6 < 1; sStack_6 = sStack_6 + 1) {
    sprintf(B_1352,0xb824 /* D_2c48 "- THE GREATEST TREASURE -\nYou creep into the di" */,
                       (short)*(undefined4 *)
                               ((int)&B_1536 + (int)(short)(param_11._0_2_ * 0x22)));
    strcat((short)B_1352,0xb8dc /* D_2d00 "  She is here!  In a rush of gratitude, she thro" */);
    text_page();
    B_1408 = 0;
    f_143f0();
    wait_click();
    f_14122();
    wait_click();
    f_13f88();
    B_1408 = 1;
  }
  return;
}


// ---------------------------------------- f_12538 @ 00000324

void f_12538(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  if (param_1._2_2_ == 9) {
    *(undefined2 *)((int)&B_1cd8 + (int)(short)(param_1._0_2_ * 0x2e)) = 0xffff;
  }
  else {
    *(short *)((int)&B_1cd8 + (int)(short)(param_1._0_2_ * 0x2e)) = param_1._2_2_;
  }
  uVar1 = *(undefined2 *)((int)&B_1cce + (int)(short)(param_1._0_2_ * 0x2e));
  uVar5 = *(undefined2 *)((int)&B_1cca + (int)(short)(param_1._0_2_ * 0x2e));
  uVar4 = *(undefined2 *)((int)&B_1cc6 + (int)(short)(param_1._0_2_ * 0x2e));
  f_f442();
  uVar2 = pic_slot();
  uVar3 = pic_slot();
  wait_ticks8(uVar3,uVar4,uVar5);
  stencil_copy(uVar3,uVar1);
  wait_ticks8();
  stencil_copy(uVar3,uVar1);
  wait_ticks8();
  stencil_copy(uVar3,uVar1);
  wait_ticks8();
  stencil_copy(uVar3,uVar1);
  wait_ticks8();
  f_f4f6(CONCAT22(uVar2,uVar3));
  wait_ticks8();
  slot_forget();
  slot_forget();
  return;
}


// ---------------------------------------- f_13c94 @ 0000032a

void f_13c94(void)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  music_play();
  f_33e6();
  uVar1 = pic_slot();
  uVar2 = pic_slot();
  B_1414 = pic_slot();
  B_140c = 1;
  f_48d0(uVar1,0xec0011,0x23,0x28,uVar2);
  f_48d0(uVar1,0xe90043,0x22,0x2f);
  f_48d0(uVar1,0xca0022,0x12,0xd);
  show_picture();
  wait_click();
  slot_free();
  music_play();
  sprintf((short)B_1352,0xb282 /* D_26a6 "- THE LAST BATTLE -\n\nYour men fought bravely, " */);
  strcat((short)B_1352,0xb374 /* D_2798 "the castle, passing the word to meet in Sherwood" */);
  text_page();
  music_play();
  sprintf((short)B_1352,0xb3de /* D_2802 "   Together with Robin and the men of Sherwood, " */);
  text_page();
  wait_click();
  B_140c = 0;
  xbios();
  f_33e6();
  return;
}


// ---------------------------------------- f_13de0 @ 00000330

void f_13de0(void)

{
  undefined2 uVar1;
  
  f_33e6();
  pic_slot();
  show_picture();
  music_play();
  sprintf((short)B_1352,0xb4bc /* D_28e0 "FINAL VICTORY\n\nYou have defeated the last enem" */);
  strcat((short)B_1352,0xb4f4 /* D_2918 " land.  Now it is time to crown a new king.  A S" */);
  strcat((short)B_1352,0xb530 /* D_2954 "   Robin and the men of Sherwood accompany you t" */);
  strcat((short)B_1352,0xb56e /* D_2992 " in triumph." */);
  text_page();
  sprintf((short)B_1352,0xb57c /* D_29a0 " Entering the crowded throne room, you recall" */);
  strcat((short)B_1352,0xb5aa /* D_29ce " the scene here so many months ago and remember " */);
  strcat((short)B_1352,0xb5e8 /* D_2a0c " who ruled the kingdom with fairness and compass" */);
  strcat((short)B_1352,0xb61e /* D_2a42 "  Suddenly the crowd is alive with whispers, a r" */);
  strcat((short)B_1352,0xb65e /* D_2a82 " that races through the crowded hall.\n" */);
  strcat((short)B_1352,0xb686 /* D_2aaa ""The crown has been found!"\n" */);
  text_page();
  sprintf((short)B_1352,0xb6a4 /* D_2ac8 "Robin has produced the crown as if by magic.  He" */);
  strcat((short)B_1352,0xb6de /* D_2b02 " "thief" who took the symbol of power after the " */);
  strcat((short)B_1352,0xb716 /* D_2b3a " death.  His men have been guarding the crown in" */);
  strcat((short)B_1352,0xb750 /* D_2b74 " Forest to prevent it from falling into the hand" */);
  strcat((short)B_1352,0xb78a /* D_2bae " Normans." */);
  text_page();
  sprintf((short)B_1352,0xb794 /* D_2bb8 "   Grinning broadly, the noble outlaw turns the " */);
  strcat((short)B_1352,0xb7d0 /* D_2bf4 " to the archbishop, who begins the ceremony that" */);
  strcat((short)B_1352,0xb80c /* D_2c30 " you king of England..." */);
  text_page();
  uVar1 = pic_slot();
  show_picture(uVar1);
  wait_ticks8();
  pic_slot(uVar1,0x40077,0x2a,0x32);
  f_48d0();
  slot_free();
  f_4d6a();
  f_33e6();
  return;
}


// ---------------------------------------- f_137fc @ 00000336

short f_137fc(undefined4 param_1,undefined4 param_2,char *param_3,undefined4 param_4)

{
  char cVar1;
  char *pcVar2;
  char *pcVar3;
  short sStack_6;
  
  pcVar3 = param_3;
  cVar1 = *param_3;
  param_3 = param_3 + 1;
  while (cVar1 != '\0') {
    letter_width();
    pcVar2 = param_3 + 1;
    cVar1 = *param_3;
    param_3 = pcVar2;
    if ((param_4._0_2_ != 0) && (cVar1 == ' ')) {
      cVar1 = '\0';
    }
  }
  sStack_6 = (short)*pcVar3;
  param_3 = pcVar3 + 1;
  while (sStack_6 != 0) {
    draw_letter(param_2._0_2_);
    letter_width();
    pcVar3 = param_3 + 1;
    sStack_6 = (short)*param_3;
    param_3 = pcVar3;
    if ((param_4._0_2_ != 0) && (sStack_6 == 0x20)) {
      sStack_6 = 0;
    }
  }
  return sStack_6;
}


// ---------------------------------------- f_1496e @ 0000033c

undefined2 f_1496e(undefined4 param_11)

{
  short sVar1;
  undefined2 uVar2;
  short sStack_c;
  short sStack_a;
  
  sVar1 = f_15282();
  if (sVar1 == 0) {
    if (param_11._0_2_ == B_1cf6) {
      sprintf((short)B_1352,0xb99e /* D_2dc2 "The lords have just returned home from the last " */);
      text_page();
    }
    uVar2 = 0;
  }
  else if (B_14ae == 1) {
    if (param_11._0_2_ == B_1cf6) {
      sprintf((short)B_1352,0xb9da /* D_2dfe "You may not attend the joust." */);
      text_page();
    }
    uVar2 = 0;
  }
  else {
    sVar1 = f_dcc4(5,0xb9f8 /* D_2e1c "a Joust" */);
    if (sVar1 == 0) {
      uVar2 = 0;
    }
    else {
      B_1408 = 0;
      f_154ca();
      for (sStack_a = 0; sStack_a < 3; sStack_a = sStack_a + 1) {
        sStack_c = f_14ab2();
        if (sStack_c != 1) break;
      }
      if (sStack_c == 1) {
        pic_slot();
        show_picture();
        sprintf((short)B_1352,0xba00 /* D_2e24 "- THE CHAMPION -\n\nThe day of jousting ends, an" */);
        text_page();
      }
      f_14a9c();
      B_1408 = 1;
      uVar2 = 1;
    }
  }
  return uVar2;
}


// ---------------------------------------- tune1_sherwood @ 00000342

void tune1_sherwood(void)

{
  music_play();
  return;
}


// ---------------------------------------- f_132ca @ 00000348

void f_132ca(void)

{
  B_1090 = 1;
  text_page();
  B_1090 = 0;
  return;
}


// ---------------------------------------- sherwood @ 0000034e

short sherwood(void)

{
  undefined2 uVar1;
  short sVar2;
  
  sVar2 = B_142c;
  if (B_142c == 0) {
    tune1_sherwood();
    uVar1 = pic_slot();
    show_picture(uVar1);
    sprintf((short)B_1352,0xafae /* D_23d2 "- SHERWOOD FOREST -\n\nHere you visit your old f" */);
    strcat((short)B_1352,0xb00e /* D_2432 " since you served with Robin and his men, but di" */);
    strcat((short)B_1352,0xb08a /* D_24ae " the king's life.  The kingdom is in chaos becau" */);
    text_page();
    sprintf((short)B_1352,0xb110 /* D_2534 "Normans are assembling armies, and Saxons will f" */);
    strcat((short)B_1352,0xb174 /* D_2598 " the king and stealing the crown.  Robin tells y" */);
    strcat((short)B_1352,0xb1dc /* D_2600 " like you," he says.  "Only you can save England" */);
    strcat((short)B_1352,0xb210 /* D_2634 "  Robin urges you to raise an army and pledges h" */);
    sVar2 = text_page();
    B_142c = 1;
  }
  return sVar2;
}


// ---------------------------------------- f_354 @ 00000354

void f_354(int param_1)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  undefined *puVar5;
  undefined *puVar6;
  int iVar7;
  ushort uVar4;
  
  iVar1 = *(int *)(param_1 + 0x1c) + *(int *)(param_1 + 0x14) + *(int *)(param_1 + 0xc) + 0x2100;
  uVar2 = param_1 + iVar1 & 0xfffffffe;
  *(int *)(uVar2 - 4) = iVar1;
  *(int *)(uVar2 - 8) = param_1;
  *(undefined2 *)(uVar2 - 10) = 0;
  *(undefined2 *)(uVar2 - 0xc) = 0x4a;
  __m68k_trap(1);
  puVar5 = *(undefined **)(param_1 + 0x18);
  puVar6 = (undefined *)(*(int *)(param_1 + 0x1c) + *(int *)(param_1 + 0x18));
  uVar3 = *(int *)(param_1 + 0x14) - 1;
  if (uVar3 != 0 && 0 < *(int *)(param_1 + 0x14)) {
    do {
      puVar5 = puVar5 + -1;
      puVar6 = puVar6 + -1;
      *puVar6 = *puVar5;
      uVar4 = (short)uVar3 - 1;
      uVar3 = (uint)uVar4;
    } while (uVar4 != 0xffff);
  }
  uVar3 = *(int *)(param_1 + 0x1c) - 1;
  puVar5 = *(undefined **)(param_1 + 0x10);
  do {
    *puVar5 = 0;
    uVar4 = (short)uVar3 - 1;
    uVar3 = (uint)uVar4;
    puVar5 = puVar5 + 1;
  } while (uVar4 != 0xffff);
  iVar7 = *(int *)(param_1 + 0x1c) + *(int *)(param_1 + 0x10);
  *(int *)(iVar7 + -4) = param_1;
  iVar1 = *(int *)(param_1 + 8);
  *(undefined4 *)(uVar2 - 4) = 0x3c8;
  (*(code *)(iVar1 + 0x1e6))();
  *(int *)(uVar2 - 4) = *(int *)(iVar7 + -4) + 0x80;
  *(undefined4 *)(uVar2 - 8) = 0x3d4;
  f_37ba();
  *(undefined4 *)(uVar2 - 4) = *(undefined4 *)(iVar7 + -10);
  *(undefined2 *)(uVar2 - 6) = *(undefined2 *)(iVar7 + -6);
  *(undefined4 *)(uVar2 - 10) = 0x3e2;
  f_35fe();
  *(undefined2 *)(uVar2 - 2) = 0;
  *(undefined4 *)(uVar2 - 6) = 0x3ec;
  f_6566();
  *(undefined2 *)(uVar2 - 4) = 0x41;
  *(undefined2 *)(uVar2 - 6) = 2;
  __m68k_trap(1);
  return;
}


// ---------------------------------------- f_3fa @ 000003fa

void f_3fa(void)

{
  short local_6;
  
  for (local_6 = 1; local_6 < 7; local_6 = local_6 + 1) {
    *(undefined2 *)(&B_52 + (short)(local_6 * 10)) =
         *(undefined2 *)(&B_196c + (short)(local_6 * 0x28));
    *(undefined2 *)(&B_50 + (short)(local_6 * 10)) =
         *(undefined2 *)(&B_196c + (short)(local_6 * 0x28));
    *(undefined2 *)(&B_4e + (short)(local_6 * 10)) = 0;
    *(undefined2 *)(&B_4c + (short)(local_6 * 10)) = 0;
    *(undefined2 *)(&B_4a + (short)(local_6 * 10)) = 0;
  }
  return;
}


// ---------------------------------------- f_48a @ 0000048a

void f_48a(void)

{
  short local_6;
  
  for (local_6 = 1; local_6 < 0x13; local_6 = local_6 + 1) {
    *(short *)(&B_110 + (short)(local_6 * 10)) = local_6;
    *(short *)(&B_10e + (short)(local_6 * 10)) = local_6;
    *(undefined2 *)(&B_10c + (short)(local_6 * 10)) =
         *(undefined2 *)((int)&B_1cd4 + (int)(short)(local_6 * 0x2e));
    *(undefined2 *)(&B_10a + (short)(local_6 * 10)) = 0;
    *(undefined2 *)(&B_108 + (short)(local_6 * 10)) = 0;
  }
  return;
}


// ---------------------------------------- f_50e @ 0000050e

uint f_50e(undefined4 param_1)

{
  return CONCAT22((short)((uint)(param_1._0_2_ * 10) >> 0x10),
                  (ushort)(byte)-(*(short *)(&B_52 + (short)(param_1._0_2_ * 10)) ==
                                 param_1._2_2_)) & 0xffff0001;
}


// ---------------------------------------- f_534 @ 00000534

byte f_534(int param_1)

{
  byte bVar1;
  
  bVar1 = -(*(short *)(param_1 + 4) == 0);
  if (bVar1 != 0) {
    bVar1 = -(*(short *)(param_1 + 6) == 0);
  }
  return bVar1 & 1;
}


// ---------------------------------------- f_564 @ 00000564

void f_564(undefined4 param_1)

{
  *(undefined2 *)(&B_196a + (short)(param_1._0_2_ * 0x28)) = param_1._2_2_;
  *(undefined2 *)(&B_50 + (short)(param_1._0_2_ * 10)) =
       *(undefined2 *)(&B_52 + (short)(param_1._0_2_ * 10));
  *(undefined2 *)(&B_52 + (short)(param_1._0_2_ * 10)) = param_1._2_2_;
  return;
}


// ---------------------------------------- f_5b0 @ 000005b0

void f_5b0(undefined4 param_11)

{
  *(undefined2 *)(&B_196a + (short)(param_11._0_2_ * 0x28)) =
       *(undefined2 *)(&B_196c + (short)(param_11._0_2_ * 0x28));
  *(undefined2 *)(&B_50 + (short)(param_11._0_2_ * 10)) =
       *(undefined2 *)(&B_196c + (short)(param_11._0_2_ * 0x28));
  *(undefined2 *)(&B_52 + (short)(param_11._0_2_ * 10)) =
       *(undefined2 *)(&B_196c + (short)(param_11._0_2_ * 0x28));
  return;
}


// ---------------------------------------- f_618 @ 00000618

void f_618(undefined4 param_1)

{
  short local_6;
  
  for (local_6 = 1; local_6 < 7; local_6 = local_6 + 1) {
    if ((*(short *)(&B_52 + (short)(local_6 * 10)) == param_1._0_2_) &&
       (local_6 != param_1._2_2_)) {
      f_5b0();
    }
  }
  return;
}


// ---------------------------------------- f_666 @ 00000666

void f_666(undefined4 param_11)

{
  *(undefined2 *)(&B_196a + (short)(param_11._0_2_ * 0x28)) =
       *(undefined2 *)(&B_50 + (short)(param_11._0_2_ * 10));
  *(undefined2 *)(&B_52 + (short)(param_11._0_2_ * 10)) =
       *(undefined2 *)(&B_50 + (short)(param_11._0_2_ * 10));
  return;
}


// ---------------------------------------- f_6ae @ 000006ae

void f_6ae(undefined4 param_1)

{
  if (param_1._0_2_ == *(short *)(&B_52 + (short)(param_1._2_2_ * 10))) {
    f_6fc(&B_110 + (short)(param_1._0_2_ * 10),
                 &B_52 + (short)(param_1._2_2_ * 10));
  }
  return;
}


// ---------------------------------------- f_6fc @ 000006fc

void f_6fc(int param_1,int param_2)

{
  *(short *)(param_2 + 4) = *(short *)(param_1 + 4) + *(short *)(param_2 + 4);
  *(undefined2 *)(param_1 + 4) = 0;
  *(short *)(param_2 + 6) = *(short *)(param_1 + 6) + *(short *)(param_2 + 6);
  *(undefined2 *)(param_1 + 6) = 0;
  *(short *)(param_2 + 8) = *(short *)(param_1 + 8) + *(short *)(param_2 + 8);
  *(undefined2 *)(param_1 + 8) = 0;
  return;
}


// ---------------------------------------- f_75e @ 0000075e

void f_75e(void)

{
  short local_6;
  
  for (local_6 = 0; local_6 < 0x13; local_6 = local_6 + 1) {
    *(undefined2 *)(&B_136 + (short)(local_6 << 1)) = 0;
  }
  return;
}


// ---------------------------------------- f_78a @ 0000078a

void f_78a(int param_1)

{
  undefined2 local_6;
  
  for (local_6 = 0; local_6 < 5; local_6 = local_6 + 1) {
    *(undefined2 *)((short)(local_6 << 1) + param_1) = 0;
  }
  return;
}


// ---------------------------------------- f_7b6 @ 000007b6

void f_7b6(int param_1,int param_2)

{
  undefined2 local_6;
  
  for (local_6 = 0; local_6 < 5; local_6 = local_6 + 1) {
    *(undefined2 *)((short)(local_6 << 1) + param_2) =
         *(undefined2 *)((short)(local_6 << 1) + param_1);
  }
  return;
}


// ---------------------------------------- f_7f0 @ 000007f0

short f_7f0(int param_1)

{
  return *(short *)(param_1 + 6) * 4 + *(short *)(param_1 + 4);
}


// ---------------------------------------- f_812 @ 00000812

short f_812(undefined4 param_1,undefined4 param_2)

{
  short sVar1;
  short sVar2;
  short sVar3;
  short local_c;
  short local_8;
  
  sVar1 = *(short *)((int)&B_1cd8 + (int)(short)(param_1._2_2_ * 0x2e));
  sVar2 = f_7f0(&B_52 + (short)(param_1._0_2_ * 10));
  local_8 = f_7f0(&B_110 + (short)(param_1._2_2_ * 10));
  if (param_1._2_2_ == *(short *)(&B_52 + (short)(sVar1 * 10))) {
    sVar3 = f_7f0(&B_52 + (short)(sVar1 * 10));
    local_8 = sVar3 + local_8;
  }
  if (param_1._2_2_ == 0) {
    local_c = -1;
  }
  else if (sVar1 == param_1._0_2_) {
    local_c = -1;
  }
  else if ((sVar1 == -1) || (sVar3 = f_5404(CONCAT22(param_1._0_2_,sVar1)), 0 < sVar3)) {
    if (sVar1 == -1) {
      if (*(short *)((int)&B_1cd4 + (int)(short)(param_1._2_2_ * 0x2e)) <
          *(short *)(&B_4e + (short)(param_1._0_2_ * 10))) {
        local_c = 1000 - param_2._0_2_;
      }
      else {
        local_c = -1;
      }
    }
    else if (*(short *)((int)&B_1cd6 + (int)(short)(param_1._2_2_ * 0x2e)) == 0) {
      local_c = f_5404(CONCAT22(param_1._0_2_,sVar1));
      local_c = local_c + (sVar2 - local_8);
    }
    else if (*(short *)(&B_4a + (short)(param_1._0_2_ * 10)) == 0) {
      local_c = -1;
    }
    else {
      sVar3 = sVar2 + local_8 * -2;
      local_c = f_5404(CONCAT22(param_1._0_2_,sVar1));
      local_c = local_c + sVar3;
      if (param_1._2_2_ ==
          *(short *)(&B_196c +
                    (short)(*(short *)((int)&B_1cd8 + (int)(short)(param_1._2_2_ * 0x2e)) *
                           0x28))) {
        local_c = sVar2 / 2 + local_c;
      }
    }
  }
  else {
    local_c = -1;
  }
  return local_c;
}


// ---------------------------------------- f_9ea @ 000009ea
// decompile failed: 
Low-level Error: Cannot properly adjust input varnodes

// ---------------------------------------- f_aa0 @ 00000aa0

void f_aa0(undefined4 param_1,undefined4 param_2)

{
  short sVar1;
  short asStackY_800e [16378];
  undefined auStack_10 [2];
  short asStack_e [4];
  short local_6;
  
  if (param_2._0_2_ < 4) {
    f_7b6();
    *(undefined2 *)(&B_136 + (short)(param_1._2_2_ << 1)) = 1;
    local_6 = 0;
    while ((local_6 < 7 &&
           (sVar1 = *(short *)((int)&B_1cbc +
                              (int)(short)(local_6 << 1) + (int)(short)(param_1._2_2_ * 0x2e)),
           sVar1 != 0))) {
      if (*(short *)(&B_136 + (short)(sVar1 << 1)) != 1) {
        if (*(short *)((int)&B_1cd8 + (int)(short)(sVar1 * 0x2e)) == param_1._0_2_) {
          *(short *)((int)asStack_e + (int)(short)(param_2._0_2_ << 1)) = sVar1;
          f_aa0(sVar1,(short)((uint)auStack_10 >> 0x10));
        }
        else {
          *(undefined2 *)(&B_136 + (short)(sVar1 << 1)) = 1;
          f_ba4(sVar1,(short)auStack_10);
        }
      }
      local_6 = local_6 + 1;
    }
  }
  return;
}


// ---------------------------------------- f_ba4 @ 00000ba4

void f_ba4(undefined2 param_1,undefined2 param_2)

{
  short sVar1;
  
  sVar1 = f_812();
  if ((sVar1 != -1) && (B_13a < sVar1)) {
    B_138 = param_1;
    B_13a = sVar1;
    f_7b6(param_2,&B_144);
  }
  return;
}


// ---------------------------------------- f_bf2 @ 00000bf2

short f_bf2(undefined2 param_1)

{
  short sVar1;
  undefined4 uVar2;
  short local_6;
  
  uVar2 = f_3f26();
  sVar1 = *(short *)(&B_52 + (short)(B_1cf6 * 10));
  local_6 = 0;
  if (B_1132 == 0) {
    f_5da0(0x10);
    f_5da0(0x10);
  }
  else {
    f_48d0(param_1,0x90,0x8f0037,0,uVar2);
    if (*(short *)((int)&B_1cd6 + (int)(short)(sVar1 * 0x2e)) == 0) {
      f_137fc(7,param_1,s_Territory_0001a5ce,10);
    }
    else {
      f_137fc(7,param_1,s_Garrison_0001a5c4,10);
    }
  }
  f_50fc();
  f_50fc();
  f_50fc();
  f_50fc();
  f_50fc();
  f_50fc();
  wait_release();
  pointer_show();
  f_5f12(0xffff0004);
  B_1d18 = 1;
  while ((B_1432 == 0 || (local_6 == 0))) {
    local_6 = f_5f62(0x10,0x7e002f,0x80005);
    if (((B_1432 != 0) &&
        (((0x1c < B_142e && (B_142e < 0x7f)) && (3 < B_1430)))) &&
       (B_1430 < 0x10)) {
      B_1130 = 1 - B_1130;
      pointer_hide();
      if (B_1130 == 1) {
        f_48d0(param_1,0x8b,0xc0004,0x480007);
      }
      else {
        f_48d0(param_1,0x90,0x47000f,0x480000);
      }
      pointer_show();
      wait_release();
      local_6 = 0;
    }
  }
  B_1d18 = 0;
  pointer_hide();
  return local_6;
}


// ---------------------------------------- f_ed0 @ 00000ed0

undefined4 f_ed0(void)

{
  short sVar1;
  undefined4 uVar2;
  ushort uVar3;
  short sVar4;
  short sVar5;
  short sVar6;
  
  B_1132 = 1;
  B_1130 = 0;
  sVar1 = *(short *)(&B_52 + (short)(B_1cf6 * 10));
  if (*(short *)((int)&B_1cd8 + (int)(short)(sVar1 * 0x2e)) == B_1cf6) {
    f_f442();
    uVar3 = pic_slot();
    pic_slot();
    pic_slot();
    f_da2c();
    f_47e2((uint)uVar3 << 0x10,0,0x37,0);
    while (sVar4 = f_bf2(uVar3), sVar4 != 4) {
      B_1132 = 0;
      if (B_1130 == 0) {
        sVar5 = sVar1 * 10 + -0x7534;
        sVar6 = B_1cf6 * 10 + -0x7476;
      }
      else {
        sVar5 = B_1cf6 * 10 + -0x7476;
        sVar6 = sVar1 * 10 + -0x7534;
      }
      if (sVar4 == 1) {
        f_1116(sVar5 + 4,sVar6 + 4);
      }
      else if (sVar4 == 2) {
        f_1116(sVar5 + 6,sVar6 + 6);
      }
      else if (sVar4 == 3) {
        f_1116(sVar5 + 8,sVar6 + 8);
      }
    }
    f_47e2(uVar3,0,0x37,0);
    slot_forget();
    slot_forget();
    slot_forget();
    uVar2 = 1;
  }
  else {
    sprintf(B_1352,0xa5d8 /* D_19fc "Sir %s, you cannot transfer men from %s.  it is " */,
                 (short)*(undefined4 *)(&B_1972 + (short)(B_1cf6 * 0x28)),
                 (short)*(undefined4 *)
                         ((int)&B_1cdc +
                         (int)(short)(*(short *)(&B_196a + (short)(B_1cf6 * 0x28)) *
                                     0x2e)));
    text_page();
    uVar2 = 0;
  }
  return uVar2;
}


// ---------------------------------------- f_1116 @ 00001116

void f_1116(short *param_1,short *param_2)

{
  undefined2 local_6;
  
  if ((B_1432 == 2) && (4 < *param_1)) {
    local_6 = 5;
  }
  else if ((B_1432 == 1) && (0 < *param_1)) {
    local_6 = 1;
  }
  else {
    local_6 = *param_1;
  }
  if (local_6 == 0) {
    f_123e6();
  }
  else {
    f_123f6();
    *param_1 = *param_1 - local_6;
    *param_2 = local_6 + *param_2;
  }
  return;
}


// ---------------------------------------- f_1192 @ 00001192

void f_1192(short param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined2 local_16;
  undefined2 uVar3;
  int iVar4;
  short local_8;
  short local_6;
  
  iVar4 = *(int *)((int)&B_1328 + (int)(short)(param_1 * 6)) + 0x3660;
  uVar1 = *(undefined4 *)((int)&B_1328 + (int)(short)(param_2._0_2_ * 6));
  for (local_6 = 1; local_6 < 0xb; local_6 = local_6 + 1) {
    uVar2 = xbios();
    local_16 = (undefined2)((uint)uVar2 >> 0x10);
    uVar3 = (undefined2)uVar2;
    f_6d84(10);
    if (CONCAT22(local_16,uVar3) < 6) {
      *(undefined2 *)(&B_1148 + (short)(local_6 << 1)) = 0;
    }
    else {
      *(undefined2 *)(&B_1148 + (short)(local_6 << 1)) = 1;
    }
  }
  uVar3 = (undefined2)uVar1;
  f_5d26(0x570060,param_3._0_2_,uVar3,iVar4);
  local_6 = f_1486();
  local_8 = 0;
  for (; 0 < local_6; local_6 = local_6 + -1) {
    f_48d0(param_2._0_2_,0x1c0088,0x3d,local_8 * 7 + 0x57);
    local_8 = local_8 + 1;
  }
  local_6 = f_1486();
  local_8 = 0;
  for (; 0 < local_6; local_6 = local_6 + -1) {
    f_48d0(param_2._0_2_,0x1110083,0x3d,local_8 * 7 + 0x57);
    local_8 = local_8 + 1;
  }
  local_6 = f_1486();
  local_8 = 0;
  for (; 0 < local_6; local_6 = local_6 + -1) {
    if (*(short *)(&B_1148 + (short)(local_6 << 1)) == 0) {
      f_48d0(param_2._0_2_,0x2006d,0x18,local_8 * 10 + 0x5a);
    }
    else {
      f_48d0(param_2._0_2_,0x22006d,0x18,local_8 * 10 + 0x5a);
    }
    local_8 = local_8 + 1;
  }
  local_6 = f_1486();
  local_8 = 0;
  for (; 0 < local_6; local_6 = local_6 + -1) {
    if (*(short *)(&B_113e + (short)(local_6 << 1)) == 0) {
      f_48d0(param_2._0_2_,0x1010065,0x18,local_8 * 10 + 0x5a);
    }
    else {
      f_48d0(param_2._0_2_,0x11d0065,0x18,local_8 * 10 + 0x5a);
    }
    local_8 = local_8 + 1;
  }
  f_5cac(0x570060,(short)iVar4,uVar3);
  return;
}


// ---------------------------------------- f_1486 @ 00001486

short f_1486(undefined4 param_11)

{
  short local_6;
  
  local_6 = 0;
  if (0 < param_11._0_2_) {
    local_6 = param_11._0_2_ / 5 + 1;
  }
  if (5 < local_6) {
    local_6 = 5;
  }
  return local_6;
}


// ---------------------------------------- f_14c4 @ 000014c4

void f_14c4(int param_1,int param_2)

{
  f_48d0();
  B_114e = *(undefined2 *)(param_1 + 4);
  B_1150 = *(undefined2 *)(param_1 + 6);
  B_114a = *(undefined2 *)(param_2 + 4);
  B_114c = *(undefined2 *)(param_2 + 6);
  f_50fc(10,0xa8);
  f_50fc(10,0xf8);
  f_50fc(10,0xa8);
  f_50fc(10,0xf8);
  f_50fc(10,0xa8);
  f_50fc(10,0xf8);
  return;
}


// ---------------------------------------- f_15cc @ 000015cc

short f_15cc(undefined4 param_1)

{
  short local_a;
  short sVar1;
  short local_6;
  
  local_6 = 0;
  sVar1 = 0;
  if (param_1._0_2_ == 0xc) {
    sVar1 = 8;
  }
  local_a = 0;
  wait_release(sVar1);
  pointer_show();
  f_5f12(0x52711);
  while ((B_1432 == 0 || (local_6 == 0))) {
    local_6 = f_5f62(0x1d,CONCAT22(0x7b,sVar1 + 0x44),0x80005);
    local_a = local_a + 1;
    if ((local_a == 1000) || (B_1432 != 0)) {
      f_1192();
      local_a = 0;
    }
    if (local_6 == 6) {
      read_mouse();
      if (B_1432 == 0) {
        local_6 = 0;
      }
    }
  }
  f_1241e();
  return local_6;
}


// ---------------------------------------- f_169e @ 0000169e

undefined2 f_169e(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined2 local_6;
  
  if (param_3._0_2_ == 0) {
    local_6 = f_1c76(param_1,param_2);
  }
  else {
    local_6 = f_16ee(param_1,param_2);
  }
  return local_6;
}


// ---------------------------------------- f_16ee @ 000016ee

short f_16ee(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  short sVar2;
  undefined2 auStackY_800c [16371];
  undefined2 uVar3;
  undefined2 uVar4;
  short local_e;
  short local_c [4];
  
  f_12384();
  if ((*(short *)(&B_52 + (short)(param_1._2_2_ * 10)) == param_2._0_2_) &&
     (*(short *)((int)&B_1cd6 + (int)(short)(param_2._0_2_ * 0x2e)) == 0)) {
    if (B_1cf6 == param_1._0_2_) {
      sprintf((short)B_1352,0xa61a /* D_1a3e "You have discovered the campaign army of Sir %s." */,
                   (short)*(undefined4 *)(&B_1972 + (short)(param_1._2_2_ * 0x28)));
      text_page();
    }
    else {
      sprintf((short)B_1352,0xa64c /* D_1a70 "- THE AMBUSH -\n\nSir %s has surprised your army" */,
                   (short)*(undefined4 *)(&B_1972 + (short)(param_1._0_2_ * 0x28)),
                   (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(param_2._0_2_ * 0x2e)));
      text_page();
    }
    f_6fc(param_1._2_2_ * 10 + -0x7476,param_2._0_2_ * 10 + -0x7534);
  }
  f_33e6();
  local_c[2] = pic_slot();
  local_c[0] = pic_slot();
  local_c[1] = copy_slot();
  uVar1 = B_1328;
  uVar3 = (undefined2)B_1328;
  f_5cac(0x60,uVar3,(short)*(undefined4 *)((int)&B_1328 + (int)(short)(local_c[0] * 6)))
  ;
  B_1152 = 0;
  show_picture();
  if (B_1cf6 == param_1._0_2_) {
    f_14c4(param_1._0_2_ * 10 + -0x7476,param_2._0_2_ * 10 + -0x7534,
                 *(undefined2 *)((int)local_c + (int)(short)(B_1152 << 1)));
  }
  else {
    f_14c4(param_2._0_2_ * 10 + -0x7534,param_1._0_2_ * 10 + -0x7476,
                 *(undefined2 *)((int)local_c + (int)(short)(B_1152 << 1)));
  }
  uVar4 = (undefined2)((uint)uVar1 >> 0x10);
  f_1192(local_c[0],uVar4);
  if (B_1cf6 == param_1._2_2_) {
    f_48d0(local_c[2],0x48,7,0x45);
  }
  f_48d0(local_c[0],0xd,0x44,0xd);
  f_48d0(local_c[1],0xd,0x44,0xd);
  local_e = 0;
LAB_00001ba0:
  do {
    while( true ) {
      if (local_e != 0) {
        if (B_1cf6 == param_1._0_2_) {
          f_14c4(param_1._0_2_ * 10 + -0x7476,param_2._0_2_ * 10 + -0x7534,local_c[0]);
        }
        else {
          f_14c4(param_2._0_2_ * 10 + -0x7534,param_1._0_2_ * 10 + -0x7476,local_c[0]);
        }
        f_1192(local_c[0],uVar4);
        pointer_hide();
        wait_ticks8();
        slot_free();
        slot_free();
        slot_forget();
        music_stop();
        return local_e;
      }
      if (B_1cf6 == param_1._0_2_) {
        f_14c4(param_1._0_2_ * 10 + -0x7476,param_2._0_2_ * 10 + -0x7534,local_c[0]);
        f_14c4(param_1._0_2_ * 10 + -0x7476,param_2._0_2_ * 10 + -0x7534,local_c[1]);
      }
      else {
        f_14c4(param_2._0_2_ * 10 + -0x7534,param_1._0_2_ * 10 + -0x7476,local_c[0]);
        f_14c4(param_2._0_2_ * 10 + -0x7534,param_1._0_2_ * 10 + -0x7476,local_c[1]);
      }
      if (B_1cf6 == param_1._2_2_) {
        local_c[3] = f_15cc(local_c[2],local_c[1],uVar3);
      }
      else {
        local_c[3] = f_15cc(local_c[2],local_c[1],uVar3);
      }
      f_1e40(param_1._2_2_,param_2._2_2_,1);
      if (local_c[3] != 6) break;
      local_e = 6;
    }
    sVar2 = f_534(param_2._0_2_ * 10 + -0x7534);
    if (sVar2 != 0) {
      sVar2 = f_534(param_1._0_2_ * 10 + -0x7476);
      if (sVar2 != 0) {
        local_e = 7;
        goto LAB_00001ba0;
      }
    }
    sVar2 = f_534(param_2._0_2_ * 10 + -0x7534);
    if (sVar2 == 0) {
      sVar2 = f_534(param_1._0_2_ * 10 + -0x7476);
      if (sVar2 == 0) {
        if (B_1cf6 == param_1._2_2_) {
          sVar2 = f_1dae(param_1._0_2_ * 10 + -0x7476,param_2._0_2_ * 10 + -0x7534);
          if (sVar2 != 0) {
            local_e = 6;
          }
        }
      }
      else {
        local_e = 5;
      }
    }
    else {
      local_e = 4;
    }
  } while( true );
}


// ---------------------------------------- f_1c76 @ 00001c76

undefined4 f_1c76(undefined4 param_1,undefined4 param_2)

{
  short sVar1;
  
  if (*(short *)(&B_52 + (short)(param_1._2_2_ * 10)) == param_2._0_2_) {
    f_6fc(&B_52 + (short)(param_1._2_2_ * 10),
                 &B_110 + (short)(param_2._0_2_ * 10));
  }
  while( true ) {
    f_1e40(param_1,param_2,0x10000);
    sVar1 = f_534(&B_110 + (short)(param_2._0_2_ * 10));
    if ((sVar1 != 0) &&
       (sVar1 = f_534(&B_52 + (short)(param_1._0_2_ * 10)), sVar1 != 0)) {
      return 7;
    }
    sVar1 = f_534(&B_110 + (short)(param_2._0_2_ * 10));
    if (sVar1 != 0) {
      return 4;
    }
    sVar1 = f_534(&B_52 + (short)(param_1._0_2_ * 10));
    if (sVar1 != 0) break;
    sVar1 = f_1dae(&B_52 + (short)(param_1._0_2_ * 10),
                         &B_110 + (short)(param_2._0_2_ * 10));
    if (sVar1 != 0) {
      return 6;
    }
  }
  return 5;
}


// ---------------------------------------- f_1dae @ 00001dae

int f_1dae(int param_1,int param_2)

{
  int iVar1;
  undefined2 uVar2;
  undefined4 in_D0;
  
  uVar2 = (undefined2)((uint)in_D0 >> 0x10);
  if (((*(short *)(param_1 + 4) != 0) ||
      ((short)(*(short *)(param_2 + 6) + *(short *)(param_2 + 4)) <= *(short *)(param_1 + 6))) &&
     ((short)((short)(*(short *)(param_2 + 6) + *(short *)(param_2 + 4)) / 2) <=
      (short)(*(short *)(param_1 + 6) + *(short *)(param_1 + 4)))) {
    iVar1 = (int)*(short *)(param_1 + 4) % 2;
    uVar2 = (undefined2)iVar1;
    if (*(short *)(param_2 + 6) <= (short)(*(short *)(param_1 + 6) + *(short *)(param_1 + 4) / 2)) {
      return iVar1 << 0x10;
    }
  }
  return CONCAT22(uVar2,1);
}


// ---------------------------------------- f_1e40 @ 00001e40

void f_1e40(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  short sVar1;
  short sVar2;
  
  if (param_3._0_2_ == 6) {
    f_1fc0(param_2._0_2_ * 10 + -0x7534);
    sVar2 = 0;
  }
  else {
    sVar2 = f_1fc0(param_1._0_2_ * 10 + -0x7476);
    f_1fc0(param_2._0_2_ * 10 + -0x7534);
    if (param_3._0_2_ == 3) {
      sVar1 = f_214c(*(undefined2 *)(&B_1964 + (short)(param_1._2_2_ * 0x28)));
      sVar2 = sVar2 - sVar1;
      f_214c(*(undefined2 *)(&B_1964 + (short)(param_1._0_2_ * 0x28)));
      if (sVar2 < 1) {
        sVar2 = 1;
      }
    }
    else {
      sVar1 = f_214c(*(undefined2 *)(&B_1964 + (short)(param_1._0_2_ * 0x28)));
      sVar2 = sVar1 + sVar2;
      f_214c(*(undefined2 *)(&B_1964 + (short)(param_1._2_2_ * 0x28)));
      if (sVar2 < 1) {
        sVar2 = 1;
      }
    }
  }
  sVar1 = f_216e(param_2._2_2_,sVar2);
  f_21b6(param_2._0_2_ * 10 + -0x7534,sVar2 - sVar1);
  f_21b6(param_1._0_2_ * 10 + -0x7476);
  return;
}


// ---------------------------------------- f_1fc0 @ 00001fc0

short f_1fc0(undefined4 param_1,undefined4 param_11)

{
  short sVar1;
  undefined2 local_a;
  undefined2 local_8;
  short local_6;
  
  if (param_11._0_2_ == 2) {
    local_8 = 0x20;
    local_a = 4;
  }
  else if (param_11._0_2_ == 4) {
    local_8 = 0x20;
    local_a = 8;
  }
  else if (param_11._0_2_ == 1) {
    local_8 = 0x14;
    local_a = 8;
  }
  else if (param_11._0_2_ == 3) {
    local_8 = 8;
    local_a = 2;
  }
  else if (param_11._0_2_ == 5) {
    local_8 = 0x20;
    local_a = 10;
  }
  else if (param_11._0_2_ == 6) {
    local_8 = 0x14;
    local_a = 4;
  }
  else {
    local_8 = 0x20;
    local_a = 8;
  }
  sVar1 = f_210c(local_8);
  local_6 = f_210c(local_a);
  local_6 = local_6 + sVar1;
  if (param_11._0_2_ == 4) {
    sVar1 = f_210c(8);
    local_6 = sVar1 * 4 + local_6;
  }
  return local_6;
}


// ---------------------------------------- f_210c @ 0000210c

short f_210c(undefined4 param_1)

{
  short sVar1;
  short local_8;
  short local_6;
  
  local_8 = 0;
  for (local_6 = 0; local_6 < param_1._0_2_; local_6 = local_6 + 1) {
    sVar1 = random();
    if (sVar1 == 0) {
      local_8 = local_8 + 1;
    }
  }
  return local_8;
}


// ---------------------------------------- f_214c @ 0000214c

undefined4 f_214c(undefined4 param_1)

{
  return CONCAT22((short)(param_1._0_2_ * param_1._2_2_) % 0xb,
                  (short)(param_1._0_2_ * param_1._2_2_) / 0xb);
}


// ---------------------------------------- f_216e @ 0000216e

undefined4 f_216e(undefined4 param_1,undefined4 param_2)

{
  short sVar1;
  short local_6;
  
  if (param_2._0_2_ == 5) {
    param_1._2_2_ = param_1._2_2_ + 0x14;
  }
  sVar1 = param_1._0_2_ * param_1._2_2_ + 0x32;
  local_6 = sVar1 / 100;
  if (param_1._0_2_ < local_6) {
    local_6 = param_1._0_2_;
  }
  return CONCAT22(sVar1 % 100,local_6);
}


// ---------------------------------------- f_21b6 @ 000021b6

void f_21b6(int param_1,undefined4 param_11)

{
  while ((0 < param_11._0_2_ && (0 < *(short *)(param_1 + 4)))) {
    *(short *)(param_1 + 4) = *(short *)(param_1 + 4) + -1;
    param_11._0_2_ = param_11._0_2_ + -1;
  }
  while ((0 < param_11._0_2_ && (0 < *(short *)(param_1 + 6)))) {
    *(short *)(param_1 + 6) = *(short *)(param_1 + 6) + -1;
    param_11._0_2_ = param_11._0_2_ + -1;
  }
  return;
}


// ---------------------------------------- f_220e @ 0000220e

undefined2 f_220e(undefined4 param_11)

{
  short sVar1;
  undefined2 uVar2;
  
  sVar1 = f_7f0(B_1cf6 * 10 + -0x7476);
  if ((sVar1 == 0) &&
     (B_1cf6 != *(short *)((int)&B_1cd8 + (int)(short)(param_11._0_2_ * 0x2e)))) {
    sprintf((short)B_1352,0xa7e0 /* D_1c04 "Sir %s, you have no one in your army.  You must " */,
                 (short)*(undefined4 *)(&B_1972 + (short)(B_1cf6 * 0x28)));
    text_page();
    uVar2 = 0xffff;
  }
  else if ((*(short *)((int)&B_1cd6 + (int)(short)(param_11._0_2_ * 0x2e)) == 0) ||
          ((*(short *)(&B_4a + (short)(B_1cf6 * 10)) != 0 ||
           (*(short *)((int)&B_1cd8 + (int)(short)(param_11._0_2_ * 0x2e)) == B_1cf6))))
  {
    sVar1 = f_2d96();
    if (sVar1 == -1) {
      uVar2 = 0xffff;
    }
    else {
      sample_play();
      f_564(sVar1);
      uVar2 = f_235a(*(undefined2 *)((int)&B_1cd8 + (int)(short)(sVar1 * 0x2e)));
    }
  }
  else {
    sprintf((short)B_1352,0xa81a /* D_1c3e "Sir %s, you must have catapults to attack a cast" */,
                 (short)*(undefined4 *)(&B_1972 + (short)(B_1cf6 * 0x28)));
    text_page();
    uVar2 = 0xffff;
  }
  return uVar2;
}


// ---------------------------------------- f_235a @ 0000235a

short f_235a(undefined4 param_1,undefined4 param_2)

{
  short sVar1;
  short local_e;
  short local_c;
  undefined2 local_8;
  short local_6;
  
  local_c = 0;
  if (param_1._0_2_ == *(short *)((int)&B_1cd8 + (int)(short)(param_2._0_2_ * 0x2e))) {
    local_6 = 1;
  }
  else {
    local_6 = -1;
    if (*(short *)((int)&B_1cd8 + (int)(short)(param_2._0_2_ * 0x2e)) == -1) {
      local_6 = f_295e();
    }
    else if ((param_1._0_2_ == B_1cf6) && (sVar1 = f_2660(), sVar1 != 0)) {
      return 8;
    }
    if ((param_1._0_2_ == B_1cf6) && (sVar1 = f_5b92(), sVar1 != 0)) {
      for (local_e = 1; local_e < 7; local_e = local_e + 1) {
        sVar1 = f_5b92();
        if ((sVar1 != 0) && (local_e != B_1cf6)) {
          if (*(short *)((int)&B_1cd6 + (int)(short)(param_2._0_2_ * 0x2e)) == 0) {
            f_54d8(param_1._0_2_);
          }
          else {
            f_54d8(param_1._0_2_);
          }
        }
      }
    }
    else {
      f_54d8(param_1._0_2_);
    }
    if ((param_1._0_2_ == B_1cf6) ||
       ((param_1._2_2_ == B_1cf6 &&
        ((param_2._0_2_ == *(short *)(&B_196c + (short)(B_1cf6 * 0x28)) ||
         (param_2._0_2_ == *(short *)(&B_52 + (short)(B_1cf6 * 10)))))))) {
      local_8 = 1;
    }
    else {
      local_8 = 0;
    }
    if (local_6 == -1) {
      if (*(short *)((int)&B_1cd6 + (int)(short)(param_2._0_2_ * 0x2e)) == 0) {
        local_c = f_25e0(param_1._0_2_);
        local_6 = f_169e(param_1._2_2_,0);
      }
      else {
        local_c = f_25e0(param_1._0_2_);
        local_6 = f_113c8(param_1._2_2_,local_8);
      }
    }
    f_2846(param_1._2_2_,local_6);
    f_2cb0(param_1._2_2_,local_6);
    if ((local_c != 0) &&
       (*(short *)(&B_4e + (short)(B_1cf6 * 10)) =
             *(short *)(&B_4e + (short)(B_1cf6 * 10)) - local_c / 2,
       *(short *)(&B_4e + (short)(B_1cf6 * 10)) < 5)) {
      *(undefined2 *)(&B_4e + (short)(B_1cf6 * 10)) = 5;
    }
  }
  return local_6;
}


// ---------------------------------------- f_25e0 @ 000025e0

undefined4 f_25e0(undefined4 param_1)

{
  int iVar1;
  short sVar2;
  undefined2 uVar3;
  
  if ((param_1._2_2_ == B_1cf6) && (sVar2 = f_d534(), sVar2 != 0)) {
    sVar2 = f_d630(param_1._0_2_);
    uVar3 = f_ac34();
    sprintf(B_1352,0xa84e /* D_1c72 "Robin has given you %s to aid your cause." */,uVar3);
    text_page();
    iVar1 = (int)B_1cf6;
    *(short *)(&B_4e + (short)(iVar1 * 10)) =
         sVar2 + *(short *)(&B_4e + (short)(iVar1 * 10));
    return CONCAT22((short)((uint)(iVar1 * 10) >> 0x10),sVar2);
  }
  return 0;
}


// ---------------------------------------- f_2660 @ 00002660

undefined4 f_2660(void)

{
  short sVar2;
  undefined4 uVar1;
  
  sVar2 = f_5b92();
  if (sVar2 == 0) {
    uVar1 = 0;
  }
  else if (B_1164 == 0) {
    sVar2 = f_26ee();
    if (sVar2 == 1) {
      uVar1 = 1;
    }
    else {
      B_1164 = 1;
      *(undefined2 *)(&B_1964 + (short)(B_1cf6 * 0x28)) = 1;
      uVar1 = 0;
    }
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}


// ---------------------------------------- f_26ee @ 000026ee

short f_26ee(undefined4 param_11)

{
  undefined2 uVar1;
  ushort uVar2;
  short local_6;
  
  local_6 = 0;
  uVar1 = pic_slot();
  uVar2 = pic_slot();
  f_47e2((uint)uVar2 << 0x10,0x470053,0x2e,0x53);
  f_48d0(CONCAT22(uVar1,uVar2),0x910079,0x2e,0x53);
  sprintf(B_1352,0xa878 /* D_1c9c "Attack %s" */,
               (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
  f_137fc(0x500073,CONCAT22(8,uVar2),(short)B_1352,0x9c);
  slot_free();
  wait_release();
  pointer_show();
  f_5f12(1);
  while ((B_1432 == 0 || (local_6 == 0))) {
    local_6 = f_5f62(0x5f0067,0x7e,5);
  }
  pointer_hide();
  f_123ee();
  f_47e2(uVar2,0x470053,0x2e,0x53);
  slot_forget();
  slot_forget();
  return local_6;
}


// ---------------------------------------- f_2846 @ 00002846

void f_2846(undefined2 param_1,short param_2)

{
  if (param_2 != 1) {
    if (param_2 == 2) {
      f_12538();
    }
    else if (param_2 == 3) {
      f_666();
    }
    else if (param_2 == 4) {
      f_2af6(param_1);
    }
    else if (param_2 == 6) {
      f_2a50(param_1);
    }
    else if (param_2 == 5) {
      f_2a70(param_1);
    }
    else if (param_2 == 7) {
      f_2aa0(param_1);
    }
  }
  f_5acc();
  f_5acc();
  return;
}


// ---------------------------------------- f_295e @ 0000295e

undefined4 f_295e(undefined4 param_1)

{
  short sVar2;
  short sVar3;
  undefined4 uVar1;
  undefined2 uVar4;
  
  sVar2 = random();
  f_21b6(param_1._0_2_ * 10 + -0x7476);
  sVar3 = f_534(param_1._0_2_ * 10 + -0x7476);
  if (sVar3 == 0) {
    *(short *)(&B_10c + (short)(param_1._2_2_ * 10)) =
         *(short *)((int)&B_1cd4 + (int)(short)(param_1._2_2_ * 0x2e)) - sVar2;
    if ((sVar2 != 0) && (param_1._0_2_ == B_1cf6)) {
      uVar4 = f_ac34();
      sprintf((short)B_1352,0xa8b8 /* D_1cdc "You lost %s in fighting with local peasants." */,uVar4);
      text_page();
    }
    uVar1 = 2;
  }
  else {
    if (param_1._0_2_ == B_1cf6) {
      sprintf((short)B_1352,0xa882 /* D_1ca6 " Your army was ambushed and all your men were ki" */);
      text_page();
    }
    uVar1 = 3;
  }
  return uVar1;
}


// ---------------------------------------- f_2a50 @ 00002a50

void f_2a50(undefined2 param_1)

{
  f_666();
  f_6ae(param_1);
  return;
}


// ---------------------------------------- f_2a70 @ 00002a70

void f_2a70(undefined4 param_1)

{
  *(undefined2 *)(&B_4a + (short)(param_1._0_2_ * 10)) = 0;
  f_5b0();
  f_6ae(param_1._2_2_);
  return;
}


// ---------------------------------------- f_2aa0 @ 00002aa0

undefined4 f_2aa0(undefined4 param_11,undefined4 param_12)

{
  short sVar1;
  undefined4 uVar2;
  
  *(undefined2 *)(&B_4a + (short)(param_11._0_2_ * 10)) = 0;
  *(undefined2 *)(&B_108 + (short)(param_12._0_2_ * 10)) = 0;
  f_618(0);
  sVar1 = *(short *)((int)&B_1cd6 + (int)(short)(param_12._0_2_ * 0x2e));
  uVar2 = CONCAT22((short)((uint)(param_12._0_2_ * 0x2e) >> 0x10),sVar1);
  if (sVar1 == 0) {
    uVar2 = f_12538(9);
  }
  return uVar2;
}


// ---------------------------------------- f_2af6 @ 00002af6

void f_2af6(undefined4 param_1,undefined4 param_2)

{
  short sVar1;
  short local_6;
  
  if (*(short *)(&B_196c + (short)(param_1._2_2_ * 0x28)) == param_2._0_2_) {
    *(undefined2 *)(&B_52 + (short)(param_1._2_2_ * 10)) = 0xffff;
    *(undefined2 *)(&B_4e + (short)(param_1._2_2_ * 10)) = 0;
    *(undefined2 *)(&B_4c + (short)(param_1._2_2_ * 10)) = 0;
    *(undefined2 *)(&B_4a + (short)(param_1._2_2_ * 10)) = 0;
    if ((B_1cf6 == param_1._0_2_) && (sVar1 = f_15164(), sVar1 != 0)) {
      B_1164 = 1;
      for (local_6 = 1; local_6 < 7; local_6 = local_6 + 1) {
        if (local_6 != B_1cf6) {
          f_54d8(B_1cf6);
        }
      }
      sprintf((short)B_1352,0xa8e6 /* D_1d0a "- FEUDAL VICTORY -\n\nThe siege succeeds and Sir" */,
                   (short)*(undefined4 *)(&B_1972 + (short)(param_1._2_2_ * 0x28)));
      text_page();
    }
    else if (param_1._2_2_ != B_1cf6) {
      sprintf(B_1352,0xa988 /* D_1dac "Sir %s has been destroyed by Sir %s" */,
                   (short)*(undefined4 *)(&B_1972 + (short)(param_1._2_2_ * 0x28)),
                   (short)*(undefined4 *)(&B_1972 + (short)(param_1._0_2_ * 0x28)));
      text_page();
    }
    f_5b48(param_1._0_2_);
    f_f442();
    f_12538(param_1._0_2_);
    return;
  }
  if (*(short *)(&B_196a + (short)(param_1._2_2_ * 0x28)) == param_2._0_2_) {
    *(undefined2 *)(&B_108 + (short)(param_2._0_2_ * 10)) = 0;
    f_618();
    f_12538(param_1._0_2_);
    return;
  }
  f_618();
  f_12538(param_1._0_2_);
  return;
}


// ---------------------------------------- f_2cb0 @ 00002cb0

void f_2cb0(undefined4 param_1,undefined4 param_2)

{
  if (param_2._2_2_ == 6) {
    if (param_1._2_2_ == B_1cf6) {
      f_f442();
      sprintf(B_1352,s_Sir__s_has_retreated_to__s__0001a9ac,
                   (short)*(undefined4 *)(&B_1972 + (short)(param_1._0_2_ * 0x28)),
                   (short)*(undefined4 *)
                           ((int)&B_1cdc +
                           (int)(short)(*(short *)(&B_196a + (short)(param_1._0_2_ * 0x28)) *
                                       0x2e)));
      text_page();
    }
  }
  else if (param_2._2_2_ == 7) {
    sprintf(B_1352,s_The_armies_of_Sir__s_and_Sir__s_h_0001a9c8,
                 *(undefined4 *)(&B_1972 + (short)(param_1._0_2_ * 0x28)),
                 (short)*(undefined4 *)(&B_1972 + (short)(param_1._2_2_ * 0x28)),
                 (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(param_2._0_2_ * 0x2e)));
    text_page();
  }
  return;
}


// ---------------------------------------- f_2d96 @ 00002d96

short f_2d96(undefined4 param_11)

{
  short sVar1;
  bool bVar2;
  short sVar3;
  
  sVar1 = *(short *)(&B_196a + (short)(B_1cf6 * 0x28));
  bVar2 = false;
  while (!bVar2) {
    if (param_11._0_2_ == 0) {
      param_11._0_2_ = f_4e0c();
    }
    if (param_11._0_2_ == 0) {
      f_d550();
    }
    else if ((param_11._0_2_ == -1) ||
            ((param_11._0_2_ == sVar1 &&
             (*(short *)((int)&B_1cd8 + (int)(short)(param_11._0_2_ * 0x2e)) == B_1cf6))
            )) {
      param_11._0_2_ = -1;
      sprintf((short)B_1352,0xaa0a /* D_1e2e "Attack aborted." */);
      text_page();
      bVar2 = true;
    }
    else if (param_11._0_2_ == *(short *)(&B_196c + (short)(B_1cf6 * 0x28))) {
      bVar2 = true;
    }
    else {
      sVar3 = f_e604(param_11._0_2_);
      if ((sVar3 == 0) && (param_11._0_2_ != sVar1)) {
        sprintf((short)B_1352,0xaa1a /* D_1e3e "You may only go to neighboring territories." */);
        text_page();
        param_11._0_2_ = 0;
      }
      else {
        bVar2 = true;
      }
    }
  }
  return param_11._0_2_;
}


// ---------------------------------------- f_2eb4 @ 00002eb4

undefined2 f_2eb4(void)

{
  short sVar1;
  undefined2 uVar2;
  
  sVar1 = f_2f62();
  if (sVar1 == 1) {
    uVar2 = 1;
  }
  else if (sVar1 == 2) {
    uVar2 = 2;
  }
  else if (sVar1 == 3) {
    uVar2 = 3;
  }
  else if (sVar1 == 4) {
    uVar2 = 4;
  }
  else if (sVar1 == 5) {
    uVar2 = 5;
  }
  else {
    B_1162 = f_4efc();
    uVar2 = 6;
  }
  return uVar2;
}


// ---------------------------------------- f_2f62 @ 00002f62

short f_2f62(void)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 local_6;
  
  local_6 = 0;
  uVar1 = pic_slot();
  uVar2 = pic_slot();
  f_48d0(CONCAT22(uVar1,uVar2),0,0x38,0);
  wait_release();
  f_f442();
  pointer_show();
  f_5f12(5);
  while ((B_1432 == 0 || (local_6 == 0))) {
    local_6 = f_5f62(8,0x2f,5);
    if ((local_6 == 0) && (B_1432 != 0)) {
      pic_slot();
      local_6 = f_4caa();
    }
  }
  pointer_hide();
  f_123ee();
  slot_forget();
  slot_forget();
  slot_forget();
  return local_6;
}


// ---------------------------------------- f_3054 @ 00003054

short f_3054(void)

{
  short sVar1;
  short sVar2;
  undefined2 uVar3;
  short local_c;
  short local_a;
  short local_6;
  
  local_a = 0;
  uVar3 = 0;
  local_c = 0;
  B_1160 = 1;
  f_f442(0);
  while ((local_c == 0 && (B_1160 != 0))) {
    local_6 = f_2eb4();
    if (local_6 == 1) {
      uVar3 = 0;
    }
    if (local_6 == 6) {
      local_6 = 1;
      uVar3 = B_1162;
    }
    if (local_6 == 1) {
      sVar2 = f_220e(uVar3);
      if (sVar2 != -1) {
        if (((sVar2 == 1) && (sVar1 = f_5bd2(), sVar1 != 0)) &&
           (sVar1 = f_e604(*(undefined2 *)(&B_50 + (short)(B_1cf6 * 10))),
           sVar1 == 0)) {
          local_a = local_a + 2;
        }
        else if ((sVar2 == 1) || (sVar2 == 8)) {
          local_a = local_a + 1;
        }
        else if (sVar2 == 6) {
          f_666();
          local_c = 1;
        }
        else {
          local_c = 1;
        }
      }
    }
    else if (local_6 == 2) {
      sVar2 = f_ed0();
      if ((sVar2 != 0) && (local_a != 0)) {
        local_a = local_a + 1;
      }
    }
    else if (local_6 == 5) {
      B_1160 = 0;
      local_a = local_a + 1;
    }
    else if (local_6 == 4) {
      f_d550();
      if (local_a < 3) {
        local_a = local_a + 1;
      }
    }
    else if (local_6 == 3) {
      f_f1c8();
    }
    if (4 < local_a) {
      local_c = 1;
    }
  }
  return local_c;
}


// ---------------------------------------- f_3228 @ 00003228

void f_3228(void)

{
  f_e2c6();
  f_5802();
  f_568c();
  f_3fa();
  f_48a();
  f_d524();
  f_d6ce();
  f_1013e();
  return;
}


// ---------------------------------------- f_3250 @ 00003250

void f_3250(void)

{
  f_646a();
  B_116e = f_64be(&B_1168,0x7a76,0x7a72,&B_116c);
  B_128a = 0xa0;
  B_128c = 100;
  B_1288 = 0;
  f_329a();
  f_3368();
  f_64f4();
  return;
}


// ---------------------------------------- f_329a @ 0000329a

void f_329a(void)

{
  int in_D0;
  
  DAT_00003346 = &D_0;
  __m68k_trap(0xe);
  DAT_0000334a = *(undefined4 *)(in_D0 + 0x10);
  xbios(1,&DAT_00003342,&LAB_000032ce);
  return;
}


// ---------------------------------------- f_3368 @ 00003368

void f_3368(void)

{
  undefined4 uVar1;
  short local_6;
  
  f_6190();
  B_1352 = f_61ae();
  for (local_6 = 1; local_6 < B_1342; local_6 = local_6 + 1) {
    uVar1 = f_61ae();
    *(undefined4 *)((int)&B_1328 + (int)(short)(local_6 * 6)) = uVar1;
  }
  B_1356 = f_61ae();
  B_1328 = B_1356;
  B_134e = gemdos();
  B_176 = f_61ae();
  return;
}


// ---------------------------------------- f_33e6 @ 000033e6

void f_33e6(void)

{
  short local_6;
  
  for (local_6 = 1; local_6 < B_1342; local_6 = local_6 + 1) {
    *(undefined2 *)((int)&B_1324 + (int)(short)(local_6 * 6)) = 0xffff;
  }
  for (local_6 = 0; local_6 < 0x23; local_6 = local_6 + 1) {
    *(undefined2 *)((int)&B_498 + (int)(short)(local_6 * 0x10)) = 0xffff;
  }
  return;
}


// ---------------------------------------- f_3442 @ 00003442

void f_3442(undefined4 param_1,undefined4 param_2)

{
  *(undefined2 *)
   (*(int *)((int)&B_1328 + (int)(short)(param_2._0_2_ * 6)) + 0x7d04 +
   (int)(short)(param_1._0_2_ * 2)) = param_1._2_2_;
  return;
}


// ---------------------------------------- f_3472 @ 00003472

short f_3472(void)

{
  short sVar1;
  
  sVar1 = f_34f4();
  if (sVar1 == 0) {
    B_132a = 100;
    sVar1 = 1;
  }
  else if (sVar1 == 1) {
    B_132a = 1;
    B_132c = 1;
    sVar1 = 1;
  }
  else if (sVar1 == 2) {
    B_132a = 0;
    sVar1 = 0;
  }
  return sVar1;
}


// ---------------------------------------- f_34f4 @ 000034f4

short f_34f4(void)

{
  undefined2 uVar1;
  ushort uVar2;
  undefined2 local_6;
  
  local_6 = 0;
  uVar1 = pic_slot();
  uVar2 = pic_slot();
  f_47e2((uint)uVar2 << 0x10,0x53,0x2e,0x53);
  f_48d0(CONCAT22(uVar1,uVar2),0x85,0x2d,0x53);
  wait_release();
  pointer_show();
  f_5f12(1);
  while ((B_1432 == 0 || (local_6 == 0))) {
    local_6 = f_5f62(0x67,0x7c,5);
  }
  pointer_hide();
  f_47e2(uVar2,0x53,0x2e,0x53);
  slot_forget();
  slot_forget();
  return local_6;
}


// ---------------------------------------- f_35fe @ 000035fe

/* WARNING: Control flow encountered bad instruction data */

void f_35fe(void)

{
  __m68k_trap(0xe);
  B_1406 = DAT_00003692;
  B_1436 = 0xffff;
  B_1408 = 0;
  B_1d26 = 0;
  B_140e = 0;
  f_37bc();
  xbios();
  xbios();
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}


// ---------------------------------------- f_37ba @ 000037ba

void f_37ba(void)

{
  return;
}


// ---------------------------------------- f_37bc @ 000037bc

void f_37bc(void)

{
  __m68k_trap(0xe);
  __m68k_trap(0xe);
  return;
}


// ---------------------------------------- f_3bf6 @ 00003bf6

short f_3bf6(void)

{
  undefined4 uVar1;
  short local_a;
  ushort uVar2;
  short local_6;
  
  local_a = 1;
  local_6 = 0;
  while (local_a != 0) {
    load_nqo();
    gemdos((short)((uint)*(undefined4 *)((int)&B_48e + (int)(short)(local_6 * 0x10)) >>
                        0x10),0);
    uVar2 = *(short *)(B_134e + 0x1c) + 1U & 0xfffe;
    uVar1 = f_61ae();
    *(undefined4 *)(&B_1402 + (short)(local_6 << 2)) = uVar1;
    if ((B_1d1c < 0x32899) || (0x29 < B_1334)) {
      local_a = 0;
    }
    else {
      f_3ee2((short)*(undefined4 *)((int)&B_48e + (int)(short)(local_6 * 0x10)),
                   (short)*(undefined4 *)(&B_1402 + (short)(local_6 << 2)),uVar2);
      B_1334 = B_1334 + 1;
      local_6 = local_6 + 1;
    }
  }
  return local_a;
}


// ---------------------------------------- pic_slot @ 00003cae

undefined4 pic_slot(undefined4 param_11)

{
  undefined4 uVar1;
  short sVar2;
  short local_6;
  
  if (*(short *)((int)&B_498 + (int)(short)(param_11._0_2_ * 0x10)) == -1) {
    for (local_6 = 0; local_6 < B_1342; local_6 = local_6 + 1) {
      if (*(short *)((int)&B_1324 + (int)(short)(local_6 * 6)) == param_11._0_2_) {
        *(short *)((int)&B_498 + (int)(short)(param_11._0_2_ * 0x10)) = local_6;
        return CONCAT22((short)((uint)(param_11._0_2_ * 0x10) >> 0x10),local_6);
      }
    }
    sVar2 = slot_choose();
    if (param_11._0_2_ < B_1334) {
      unpack_nqo((short)((uint)*(undefined4 *)(&B_1402 + (short)(param_11._0_2_ << 2)) >>
                          0x10));
    }
    else {
      load_nqo();
      f_3ee2((short)*(undefined4 *)((int)&B_48e + (int)(short)(param_11._0_2_ * 0x10)),
                   (short)B_1356);
      unpack_nqo((short)((uint)B_1356 >> 0x10));
    }
    *(short *)((int)&B_1324 + (int)(short)(sVar2 * 6)) = param_11._0_2_;
    *(short *)((int)&B_498 + (int)(short)(param_11._0_2_ * 0x10)) = sVar2;
    uVar1 = CONCAT22((short)((uint)(param_11._0_2_ * 0x10) >> 0x10),sVar2);
  }
  else {
    uVar1 = CONCAT22((short)((uint)(param_11._0_2_ * 0x10) >> 0x10),
                     *(undefined2 *)((int)&B_498 + (int)(short)(param_11._0_2_ * 0x10)));
  }
  return uVar1;
}


// ---------------------------------------- load_nqo @ 00003db8

short load_nqo(undefined4 param_11)

{
  bool bVar1;
  ushort uVar2;
  short local_8;
  short local_6;
  
  bVar1 = false;
  local_8 = 1;
  B_1094 = 1;
  gemdos(1);
  gemdos(1);
  while (local_8 != 0) {
    local_6 = gemdos((short)((uint)*(undefined4 *)
                                          ((int)&B_48e + (int)(short)(param_11._0_2_ * 0x10))
                                  >> 0x10),0);
    if ((local_6 < 0) && (1 < B_135a)) {
      uVar2 = gemdos();
      gemdos(uVar2 ^ 1);
      gemdos(1);
      local_6 = gemdos((short)((uint)*(undefined4 *)
                                            ((int)&B_48e +
                                            (int)(short)(param_11._0_2_ * 0x10)) >> 0x10),0);
    }
    if (local_6 < 0) {
      if (!bVar1) {
        if (B_1330 == 0) {
          pic_slot();
          show_picture();
        }
        sprintf((short)B_1352,0xaa80 /* D_1ea4 "Insert other disk and press mouse button" */);
        text_page();
      }
      bVar1 = (bool)(bVar1 ^ 1);
    }
    else {
      local_8 = 0;
    }
    gemdos(local_6);
  }
  B_1094 = 0;
  return local_8;
}


// ---------------------------------------- f_3ee2 @ 00003ee2

void f_3ee2(undefined4 param_1,undefined2 param_2)

{
  undefined2 uVar1;
  
  uVar1 = gemdos((short)((uint)param_1 >> 0x10),0);
  gemdos(CONCAT22(0x3f,uVar1),32000,param_2);
  gemdos(uVar1);
  return;
}


// ---------------------------------------- f_3f26 @ 00003f26

uint f_3f26(void)

{
  uint in_D0;
  
  __m68k_trap(0xe);
  return in_D0 & 0xfffffeff;
}


// ---------------------------------------- slot_choose @ 00003f4a

short slot_choose(void)

{
  short sVar1;
  int iVar2;
  short local_a;
  short local_8;
  short local_6;
  
  local_8 = 1;
  local_a = 0;
  iVar2 = f_3f26();
  local_6 = 1;
  do {
    if (B_1342 <= local_6) {
      if (local_a == 0) {
        slot_forget();
        local_a = local_8;
      }
      return local_a;
    }
    if (*(int *)((int)&B_1328 + (int)(short)(local_6 * 6)) != iVar2) {
      sVar1 = *(short *)((int)&B_1324 + (int)(short)(local_6 * 6));
      if (sVar1 == -1) {
        return local_6;
      }
      if ((*(short *)((int)&B_498 + (int)(short)(sVar1 * 0x10)) != local_6) &&
         (sVar1 < *(short *)((int)&B_1324 + (int)(short)(local_a * 6)))) {
        local_a = local_6;
      }
      if (sVar1 < *(short *)((int)&B_1324 + (int)(short)(local_8 * 6))) {
        local_8 = local_6;
      }
    }
    local_6 = local_6 + 1;
  } while( true );
}


// ---------------------------------------- slot_forget @ 0000403c

void slot_forget(undefined4 param_11)

{
  if (param_11._0_2_ != -1) {
    *(undefined2 *)((int)&B_498 + (int)(short)(param_11._0_2_ * 0x10)) = 0xffff;
  }
  return;
}


// ---------------------------------------- slot_free @ 00004060

void slot_free(undefined4 param_11)

{
  short local_8;
  
  if (param_11._0_2_ != -1) {
    for (local_8 = 0; local_8 < B_1342; local_8 = local_8 + 1) {
      if (*(short *)((int)&B_1324 + (int)(short)(local_8 * 6)) == param_11._0_2_) {
        *(undefined2 *)((int)&B_1324 + (int)(short)(local_8 * 6)) = 0xffff;
      }
    }
    *(undefined2 *)((int)&B_498 + (int)(short)(param_11._0_2_ * 0x10)) = 0xffff;
  }
  return;
}


// ---------------------------------------- f_40ca @ 000040ca

undefined4 f_40ca(void)

{
  short sVar1;
  
  sVar1 = slot_choose();
  unpack_nqo();
  *(undefined2 *)((int)&B_1324 + (int)(short)(sVar1 * 6)) = 0x2c;
  B_1d8 = sVar1;
  return CONCAT22((short)((uint)(sVar1 * 6) >> 0x10),sVar1);
}


// ---------------------------------------- unpack_nqo @ 00004108
// decompile failed: 
Low-level Error: Cannot properly adjust input varnodes

// ---------------------------------------- show_picture @ 0000420e

void show_picture(undefined4 param_11)

{
  undefined4 uVar1;
  short sVar2;
  
  sVar2 = B_1408;
  if (param_11._0_2_ == B_1330) {
    B_1408 = 0;
  }
  uVar1 = *(undefined4 *)((int)&B_1328 + (int)(short)(param_11._0_2_ * 6));
  B_1330 = param_11._0_2_;
  B_1332 = *(undefined2 *)((int)&B_1324 + (int)(short)(param_11._0_2_ * 6));
  if (B_1408 != 0) {
    fade_out();
  }
  __m68k_trap(0xe);
  if (param_11._0_2_ != 0x2c) {
    if (B_1408 != 0) {
      fade_in((short)uVar1 + 32000);
    }
    set_slot_palette();
  }
  B_1408 = sVar2;
  return;
}


// ---------------------------------------- set_slot_palette @ 000042b4

void set_slot_palette(undefined4 param_11)

{
  if (param_11._0_2_ == 0) {
    B_133a = 0;
  }
  else {
    __m68k_trap(0xe);
    B_140a = *(undefined *)
                    (*(int *)((int)&B_1328 + (int)(short)(param_11._0_2_ * 6)) + 0x7d20);
    xbios();
  }
  return;
}


// ---------------------------------------- f_430c @ 0000430c

void f_430c(undefined4 param_1)

{
  short sVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  
  sVar1 = 7;
  puVar2 = (undefined4 *)(*(int *)((int)&B_1328 + (int)(short)(param_1._0_2_ * 6)) + 32000);
  puVar3 = (undefined4 *)(*(int *)((int)&B_1328 + (int)(short)(param_1._2_2_ * 6)) + 32000);
  do {
    *puVar3 = *puVar2;
    sVar1 = sVar1 + -1;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
  } while (sVar1 != -1);
  return;
}


// ---------------------------------------- fade_out @ 00004356

short fade_out(void)

{
  ushort uVar1;
  short sVar2;
  undefined2 local_8;
  
  sVar2 = 1;
  while (sVar2 != 0) {
    sVar2 = 0;
    for (local_8 = 0; local_8 < 0x10; local_8 = local_8 + 1) {
      uVar1 = xbios(CONCAT22(7,local_8));
      if (0 < (short)uVar1) {
        sVar2 = 1;
        if ((uVar1 & 7) != 0) {
          uVar1 = uVar1 - 1;
        }
        if ((uVar1 & 0x70) != 0) {
          uVar1 = uVar1 - 0x10;
        }
        if ((uVar1 & 0x700) != 0) {
          uVar1 = uVar1 - 0x100;
        }
      }
      xbios(CONCAT22(7,local_8),sVar2,uVar1);
    }
    xbios();
    xbios();
  }
  return sVar2;
}


// ---------------------------------------- fade_in @ 0000440a

short fade_in(int param_1)

{
  ushort uVar1;
  short sVar2;
  undefined2 local_8;
  
  sVar2 = 1;
  for (local_8 = 0; local_8 < 0x10; local_8 = local_8 + 1) {
    xbios(CONCAT22(7,local_8));
    *(ushort *)((short)(local_8 << 1) + param_1) =
         *(ushort *)((short)(local_8 << 1) + param_1) & 0x777;
  }
  while (sVar2 != 0) {
    sVar2 = 0;
    for (local_8 = 0; local_8 < 0x10; local_8 = local_8 + 1) {
      uVar1 = xbios(CONCAT22(7,local_8));
      if (*(ushort *)((short)(local_8 << 1) + param_1) != uVar1) {
        sVar2 = 1;
        if ((*(ushort *)((short)(local_8 << 1) + param_1) & 7) != (uVar1 & 7)) {
          uVar1 = uVar1 + 1;
        }
        if ((*(ushort *)((short)(local_8 << 1) + param_1) & 0x70) != (uVar1 & 0x70)) {
          uVar1 = uVar1 + 0x10;
        }
        if ((*(ushort *)((short)(local_8 << 1) + param_1) & 0x700) != (uVar1 & 0x700)) {
          uVar1 = uVar1 + 0x100;
        }
      }
      xbios(CONCAT22(7,local_8),sVar2,uVar1);
    }
    xbios();
  }
  return sVar2;
}


// ---------------------------------------- f_4542 @ 00004542

void f_4542(int param_1,undefined4 param_11)

{
  int iVar1;
  short local_6;
  
  for (local_6 = 0; local_6 < param_11._0_2_; local_6 = local_6 + 1) {
    *(short *)((short)(local_6 << 1) + param_1) = local_6;
  }
  for (local_6 = 0; local_6 < param_11._0_2_; local_6 = local_6 + 1) {
    iVar1 = random();
    f_45b6(local_6 * 2 + (short)param_1,(short)(iVar1 << 1) + (short)param_1);
  }
  return;
}


// ---------------------------------------- f_45b6 @ 000045b6

void f_45b6(undefined2 *param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  
  uVar1 = *param_1;
  *param_1 = *param_2;
  *param_2 = uVar1;
  return;
}


// ---------------------------------------- f_45da @ 000045da

void f_45da(void)

{
  wait_click();
  return;
}


// ---------------------------------------- f_45ec @ 000045ec

undefined4 f_45ec(void)

{
  short sVar1;
  undefined4 *puVar2;
  
  B_1e8 = slot_choose();
  puVar2 = *(undefined4 **)((int)&B_1328 + (int)(short)(B_1e8 * 6));
  sVar1 = 0x1f51;
  do {
    *puVar2 = 0;
    puVar2 = puVar2 + 1;
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  *(undefined2 *)((int)&B_1324 + (int)(short)(B_1e8 * 6)) = 0x2b;
  return CONCAT22((short)((uint)(B_1e8 * 6) >> 0x10),B_1e8);
}


// ---------------------------------------- copy_slot @ 00004646

undefined4 copy_slot(undefined4 param_11)

{
  short sVar1;
  short sVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  
  B_1d8 = slot_choose();
  sVar1 = *(short *)((int)&B_1324 + (int)(short)(param_11._0_2_ * 6));
  sVar2 = 0x1f51;
  puVar3 = *(undefined4 **)((int)&B_1328 + (int)(short)(param_11._0_2_ * 6));
  puVar4 = *(undefined4 **)((int)&B_1328 + (int)(short)(B_1d8 * 6));
  do {
    *puVar4 = *puVar3;
    sVar2 = sVar2 + -1;
    puVar3 = puVar3 + 1;
    puVar4 = puVar4 + 1;
  } while (sVar2 != -1);
  *(undefined2 *)((int)&B_1324 + (int)(short)(B_1d8 * 6)) = 0x2c;
  B_1d6 = *(undefined2 *)((int)&B_496 + (int)(short)(sVar1 * 0x10));
  B_1d4 = *(undefined2 *)((int)&B_494 + (int)(short)(sVar1 * 0x10));
  B_1d2 = *(undefined2 *)((int)&B_492 + (int)(short)(sVar1 * 0x10));
  return CONCAT22((short)((uint)(sVar1 * 0x10) >> 0x10),B_1d8);
}


// ---------------------------------------- f_46f6 @ 000046f6

void f_46f6(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
                 undefined4 param_5)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined4 unaff_D3;
  int iVar4;
  int iVar5;
  
  iVar1 = *(int *)((int)&B_1328 + (int)(short)(param_1._0_2_ * 6));
  iVar2 = *(int *)((int)&B_1328 + (int)(short)(param_1._2_2_ * 6));
  if (0 < (short)(param_3._0_2_ + 0x10) >> 4) {
    f_478a();
    f_478a();
    uVar3 = (undefined2)((uint)unaff_D3 >> 0x10);
    iVar4 = CONCAT22(uVar3,param_5._0_2_ * 2 + (short)unaff_D3);
    iVar5 = CONCAT22(uVar3,param_5._2_2_ * 2 + (short)unaff_D3);
    do {
      *(undefined2 *)(iVar2 + iVar5) = *(undefined2 *)(iVar1 + iVar4);
      iVar5 = iVar5 + 0xa0;
      iVar4 = iVar4 + 0xa0;
      param_3._2_2_ = param_3._2_2_ + -1;
    } while (param_3._2_2_ != -1);
    f_479e();
    return;
  }
  return;
}


// ---------------------------------------- f_478a @ 0000478a

undefined8 f_478a(void)

{
  uint in_D0;
  uint in_D1;
  
  return CONCAT44(in_D0 / 0x10 << 0x10 | in_D0 % 0x10,(in_D1 & 0xffff) * 0xa0);
}


// ---------------------------------------- f_479e @ 0000479e

void f_479e(void)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  undefined4 unaff_D3;
  int iVar5;
  short sVar6;
  int unaff_A6;
  
  *(short *)(unaff_A6 + 0xc) = *(short *)(unaff_A6 + 0xc) + 0x10;
  *(short *)(unaff_A6 + 0x14) = *(short *)(unaff_A6 + 0x14) + 0x10;
  *(short *)(unaff_A6 + 0x10) = *(short *)(unaff_A6 + 0x10) + -0x10;
  *(short *)(unaff_A6 + -2) = *(short *)(unaff_A6 + -2) + 1;
  if (*(short *)(unaff_A6 + -2) < (short)(*(short *)(unaff_A6 + -4) + 0x10) >> 4) {
    f_478a();
    f_478a();
    uVar3 = (undefined2)((uint)unaff_D3 >> 0x10);
    iVar4 = CONCAT22(uVar3,*(short *)(unaff_A6 + 0x18) +
                           *(short *)(unaff_A6 + 0x18) + (short)unaff_D3);
    iVar5 = CONCAT22(uVar3,*(short *)(unaff_A6 + 0x1a) +
                           *(short *)(unaff_A6 + 0x1a) + (short)unaff_D3);
    iVar1 = *(int *)(unaff_A6 + -10);
    iVar2 = *(int *)(unaff_A6 + -0xe);
    sVar6 = *(short *)(unaff_A6 + 0x12);
    do {
      *(undefined2 *)(iVar2 + iVar5) = *(undefined2 *)(iVar1 + iVar4);
      iVar5 = iVar5 + 0xa0;
      iVar4 = iVar4 + 0xa0;
      sVar6 = sVar6 + -1;
    } while (sVar6 != -1);
    f_479e();
    return;
  }
  return;
}


// ---------------------------------------- f_47e2 @ 000047e2

void f_47e2(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  int unaff_D3;
  int iVar3;
  
  iVar1 = *(int *)((int)&B_1328 + (int)(short)(param_1._0_2_ * 6));
  iVar2 = *(int *)((int)&B_1328 + (int)(short)(param_1._2_2_ * 6));
  if (0 < (short)(param_3._0_2_ + 0x20) >> 4) {
    f_4878();
    f_4878();
    iVar3 = unaff_D3;
    do {
      *(undefined2 *)(iVar2 + iVar3) = *(undefined2 *)(iVar1 + unaff_D3);
      *(undefined2 *)(iVar2 + 2 + iVar3) = *(undefined2 *)(iVar1 + 2 + unaff_D3);
      *(undefined2 *)(iVar2 + 4 + iVar3) = *(undefined2 *)(iVar1 + 4 + unaff_D3);
      *(undefined2 *)(iVar2 + 6 + iVar3) = *(undefined2 *)(iVar1 + 6 + unaff_D3);
      iVar3 = iVar3 + 0xa0;
      unaff_D3 = unaff_D3 + 0xa0;
      param_3._2_2_ = param_3._2_2_ + -1;
    } while (param_3._2_2_ != -1);
    f_488c();
    return;
  }
  return;
}


// ---------------------------------------- f_4878 @ 00004878

undefined8 f_4878(void)

{
  uint in_D0;
  uint in_D1;
  
  return CONCAT44(in_D0 / 0x10 << 0x10 | in_D0 % 0x10,(in_D1 & 0xffff) * 0xa0);
}


// ---------------------------------------- f_488c @ 0000488c

void f_488c(void)

{
  int iVar1;
  int iVar2;
  int unaff_D3;
  int iVar3;
  short sVar4;
  int unaff_A6;
  
  *(short *)(unaff_A6 + 0xc) = *(short *)(unaff_A6 + 0xc) + 0x10;
  *(short *)(unaff_A6 + 0x14) = *(short *)(unaff_A6 + 0x14) + 0x10;
  *(short *)(unaff_A6 + 0x10) = *(short *)(unaff_A6 + 0x10) + -0x10;
  *(short *)(unaff_A6 + -2) = *(short *)(unaff_A6 + -2) + 1;
  if (*(short *)(unaff_A6 + -2) < (short)(*(short *)(unaff_A6 + -4) + 0x20) >> 4) {
    f_4878();
    f_4878();
    iVar1 = *(int *)(unaff_A6 + -10);
    iVar2 = *(int *)(unaff_A6 + -0xe);
    sVar4 = *(short *)(unaff_A6 + 0x12);
    iVar3 = unaff_D3;
    do {
      *(undefined2 *)(iVar2 + iVar3) = *(undefined2 *)(iVar1 + unaff_D3);
      *(undefined2 *)(iVar2 + 2 + iVar3) = *(undefined2 *)(iVar1 + 2 + unaff_D3);
      *(undefined2 *)(iVar2 + 4 + iVar3) = *(undefined2 *)(iVar1 + 4 + unaff_D3);
      *(undefined2 *)(iVar2 + 6 + iVar3) = *(undefined2 *)(iVar1 + 6 + unaff_D3);
      iVar3 = iVar3 + 0xa0;
      unaff_D3 = unaff_D3 + 0xa0;
      sVar4 = sVar4 + -1;
    } while (sVar4 != -1);
    f_488c();
    return;
  }
  return;
}


// ---------------------------------------- f_48d0 @ 000048d0

void f_48d0(undefined4 param_1,uint param_2,undefined4 param_3,uint param_4)

{
  ushort uVar1;
  ushort uVar2;
  ushort uVar3;
  ushort uVar4;
  short sVar5;
  ushort uVar6;
  uint uVar7;
  ushort uVar9;
  uint uVar8;
  ushort uVar10;
  uint *puVar11;
  uint *puVar12;
  uint *puVar13;
  uint *puVar14;
  undefined4 local_c;
  undefined4 local_8;
  
  sVar5 = 0x13f - param_4._0_2_;
  if (0 < sVar5) {
    if ((short)(sVar5 - param_3._0_2_) < 0) {
      param_3._0_2_ = sVar5;
    }
    uVar10 = param_2._0_2_ & 0xf;
    local_8 = CONCAT22(0xffffU >> uVar10,0xffffU >> uVar10);
    puVar13 = (uint *)((param_2 & 0xffff) * 0xa0 +
                      (uint)(ushort)((param_2._0_2_ >> 4) << 3) +
                      *(int *)((int)&B_1328 + (int)(short)(param_1._0_2_ * 6)));
    puVar11 = (uint *)((param_4 & 0xffff) * 0xa0 +
                      (uint)(ushort)((param_4._0_2_ >> 4) << 3) +
                      *(int *)((int)&B_1328 + (int)(short)(param_1._2_2_ * 6)));
    sVar5 = -1;
    uVar1 = uVar10 + param_3._0_2_ & 0xf;
    if (uVar1 != 0) {
      sVar5 = -1 << (uVar1 ^ 0xf);
    }
    local_c = CONCAT22(sVar5,sVar5);
    uVar1 = (param_4._0_2_ & 0xf) - uVar10;
    if ((short)uVar1 < 0) {
      puVar11 = puVar11 + -2;
      uVar1 = (-uVar1 ^ 0xf) + 1;
    }
    uVar7 = (uint)uVar1;
    uVar3 = 0x10 - uVar1;
    uVar10 = (ushort)((uVar10 + param_3._0_2_) - 1) >> 4;
    do {
      uVar8 = local_8;
      puVar12 = puVar11;
      puVar14 = puVar13;
      uVar4 = uVar10;
      if (uVar10 == 0) {
        uVar8 = local_c & local_8;
      }
      do {
        uVar9 = (ushort)uVar8;
        uVar2 = uVar9 & (*(ushort *)((int)puVar14 + 6) |
                        *(ushort *)(puVar14 + 1) |
                        *(ushort *)((int)puVar14 + 2) | *(ushort *)puVar14);
        uVar6 = uVar2;
        if (uVar1 != 0) {
          uVar6 = uVar2 >> (uVar7 & 0x3f);
          uVar2 = uVar2 << (uVar3 & 0x3f) ^ 0xffff;
          *(ushort *)(puVar12 + 2) = uVar2 & *(ushort *)(puVar12 + 2);
          *(ushort *)((int)puVar12 + 10) = uVar2 & *(ushort *)((int)puVar12 + 10);
          *(ushort *)(puVar12 + 3) = uVar2 & *(ushort *)(puVar12 + 3);
          *(ushort *)((int)puVar12 + 0xe) = uVar2 & *(ushort *)((int)puVar12 + 0xe);
        }
        uVar6 = uVar6 ^ 0xffff;
        *(ushort *)puVar12 = uVar6 & *(ushort *)puVar12;
        *(ushort *)((int)puVar12 + 2) = uVar6 & *(ushort *)((int)puVar12 + 2);
        *(ushort *)(puVar12 + 1) = uVar6 & *(ushort *)(puVar12 + 1);
        *(ushort *)((int)puVar12 + 6) = uVar6 & *(ushort *)((int)puVar12 + 6);
        if (uVar1 == 0) {
          *puVar12 = uVar8 & *puVar14 | *puVar12;
          puVar12[1] = uVar8 & puVar14[1] | puVar12[1];
        }
        else {
          uVar2 = *(ushort *)puVar14;
          *(ushort *)puVar12 = (uVar9 & uVar2) >> (uVar7 & 0x3f) | *(ushort *)puVar12;
          *(ushort *)(puVar12 + 2) = (uVar9 & uVar2) << (uVar3 & 0x3f) | *(ushort *)(puVar12 + 2);
          uVar2 = uVar9 & *(ushort *)((int)puVar14 + 2);
          *(ushort *)((int)puVar12 + 2) = uVar2 >> (uVar7 & 0x3f) | *(ushort *)((int)puVar12 + 2);
          *(ushort *)((int)puVar12 + 10) = uVar2 << (uVar3 & 0x3f) | *(ushort *)((int)puVar12 + 10);
          uVar2 = *(ushort *)(puVar14 + 1);
          *(ushort *)(puVar12 + 1) = (uVar9 & uVar2) >> (uVar7 & 0x3f) | *(ushort *)(puVar12 + 1);
          *(ushort *)(puVar12 + 3) = (uVar9 & uVar2) << (uVar3 & 0x3f) | *(ushort *)(puVar12 + 3);
          uVar9 = uVar9 & *(ushort *)((int)puVar14 + 6);
          *(ushort *)((int)puVar12 + 6) = uVar9 >> (uVar7 & 0x3f) | *(ushort *)((int)puVar12 + 6);
          *(ushort *)((int)puVar12 + 0xe) =
               uVar9 << (uVar3 & 0x3f) | *(ushort *)((int)puVar12 + 0xe);
        }
        puVar14 = puVar14 + 2;
        puVar12 = puVar12 + 2;
        uVar8 = local_c;
        if (uVar4 != 1) {
          uVar8 = 0xffffffff;
        }
        uVar4 = uVar4 - 1;
      } while (uVar4 != 0xffff);
      puVar13 = puVar13 + 0x28;
      puVar11 = puVar11 + 0x28;
      param_3._2_2_ = param_3._2_2_ + -1;
    } while (param_3._2_2_ != -1);
  }
  return;
}


// ---------------------------------------- stencil_copy @ 00004a84

void stencil_copy(undefined4 param_1,uint param_2,undefined4 param_3,uint param_4,uint param_5)

{
  ushort uVar1;
  ushort uVar2;
  ushort uVar3;
  short sVar4;
  ushort uVar5;
  ushort uVar6;
  ushort uVar7;
  ushort uVar8;
  uint uVar9;
  ushort uVar10;
  ushort uVar11;
  ushort *puVar12;
  ushort *puVar13;
  ushort *puVar14;
  ushort *puVar15;
  
  sVar4 = 0x13f - param_4._0_2_;
  if (0 < sVar4) {
    if ((short)(sVar4 - param_3._0_2_) < 0) {
      param_3._0_2_ = sVar4;
    }
    uVar1 = param_2._0_2_ & 0xf;
    puVar12 = (ushort *)
              ((param_4 & 0xffff) * 0xa0 +
              (uint)(ushort)((param_4._0_2_ >> 4) << 3) +
              *(int *)((int)&B_1328 + (int)(short)(param_1._2_2_ * 6)));
    uVar7 = 0xffff;
    uVar2 = uVar1 + param_3._0_2_ & 0xf;
    if (uVar2 != 0) {
      uVar7 = -1 << (uVar2 ^ 0xf);
    }
    uVar2 = (param_4._0_2_ & 0xf) - uVar1;
    if ((short)uVar2 < 0) {
      puVar12 = puVar12 + -4;
      uVar2 = (-uVar2 ^ 0xf) + 1;
    }
    uVar9 = (uint)uVar2;
    uVar5 = 0x10 - uVar2;
    uVar11 = (ushort)((uVar1 + param_3._0_2_) - 1) >> 4;
    puVar14 = (ushort *)
              ((uint)(ushort)(param_5._0_2_ << 1) +
              (param_2 & 0xffff) * 0xa0 +
              (uint)(ushort)((param_2._0_2_ >> 4) << 3) +
              *(int *)((int)&B_1328 + (int)(short)(param_1._0_2_ * 6)));
    do {
      puVar13 = puVar12;
      puVar15 = puVar14;
      uVar6 = uVar11;
      uVar10 = 0xffffU >> uVar1;
      if (uVar11 == 0) {
        uVar10 = uVar7 & 0xffffU >> uVar1;
      }
      do {
        uVar3 = uVar10 & *puVar15;
        uVar8 = uVar3;
        if (uVar2 != 0) {
          uVar8 = uVar3 >> (uVar9 & 0x3f);
          uVar3 = uVar3 << (uVar5 & 0x3f) ^ 0xffff;
          puVar13[4] = uVar3 & puVar13[4];
          puVar13[5] = uVar3 & puVar13[5];
          puVar13[6] = uVar3 & puVar13[6];
          puVar13[7] = uVar3 & puVar13[7];
        }
        uVar8 = uVar8 ^ 0xffff;
        *puVar13 = uVar8 & *puVar13;
        puVar13[1] = uVar8 & puVar13[1];
        puVar13[2] = uVar8 & puVar13[2];
        puVar13[3] = uVar8 & puVar13[3];
        if (uVar2 == 0) {
          if ((param_5 & 1) != 0) {
            *puVar13 = uVar10 & *puVar15 | *puVar13;
          }
          if ((param_5 & 2) != 0) {
            puVar13[1] = uVar10 & *puVar15 | puVar13[1];
          }
          if ((param_5 & 4) != 0) {
            puVar13[2] = uVar10 & *puVar15 | puVar13[2];
          }
          if ((param_5 & 8) != 0) {
            puVar13[3] = uVar10 & *puVar15 | puVar13[3];
          }
        }
        else {
          if ((param_5 & 1) != 0) {
            uVar3 = *puVar15;
            *puVar13 = (uVar10 & uVar3) >> (uVar9 & 0x3f) | *puVar13;
            puVar13[4] = (uVar10 & uVar3) << (uVar5 & 0x3f) | puVar13[4];
          }
          if ((param_5 & 2) != 0) {
            uVar3 = *puVar15;
            puVar13[1] = (uVar10 & uVar3) >> (uVar9 & 0x3f) | puVar13[1];
            puVar13[5] = (uVar10 & uVar3) << (uVar5 & 0x3f) | puVar13[5];
          }
          if ((param_5 & 4) != 0) {
            uVar3 = *puVar15;
            puVar13[2] = (uVar10 & uVar3) >> (uVar9 & 0x3f) | puVar13[2];
            puVar13[6] = (uVar10 & uVar3) << (uVar5 & 0x3f) | puVar13[6];
          }
          if ((param_5 & 8) != 0) {
            uVar3 = *puVar15;
            puVar13[3] = (uVar10 & uVar3) >> (uVar9 & 0x3f) | puVar13[3];
            puVar13[7] = (uVar10 & uVar3) << (uVar5 & 0x3f) | puVar13[7];
          }
        }
        puVar15 = puVar15 + 4;
        puVar13 = puVar13 + 4;
        uVar10 = uVar7;
        if (uVar6 != 1) {
          uVar10 = 0xffff;
        }
        uVar6 = uVar6 - 1;
      } while (uVar6 != 0xffff);
      puVar14 = puVar14 + 0x50;
      puVar12 = puVar12 + 0x50;
      param_3._2_2_ = param_3._2_2_ + -1;
    } while (param_3._2_2_ != -1);
  }
  return;
}


// ---------------------------------------- f_4caa @ 00004caa

void f_4caa(void)

{
  short sVar1;
  
  f_4d04();
  sVar1 = 3;
  do {
    sVar1 = sVar1 + -1;
  } while (sVar1 != -1);
  f_4d18();
  return;
}


// ---------------------------------------- f_4d04 @ 00004d04

undefined8 f_4d04(void)

{
  uint in_D0;
  uint in_D1;
  
  return CONCAT44(in_D0 / 0x10 << 0x10 | in_D0 % 0x10,(in_D1 & 0xffff) * 0xa0);
}


// ---------------------------------------- f_4d18 @ 00004d18

undefined2 f_4d18(void)

{
  int unaff_A6;
  
  return *(undefined2 *)(unaff_A6 + -2);
}


// ---------------------------------------- f_4d26 @ 00004d26

void f_4d26(void)

{
  read_mouse();
  return;
}


// ---------------------------------------- pointer_hide @ 00004d32

void pointer_hide(void)

{
  B_1436 = B_1436 + -1;
  xbios();
  return;
}


// ---------------------------------------- pointer_show @ 00004d48

void pointer_show(void)

{
  B_1412 = 1000;
  B_1410 = 1000;
  B_1436 = B_1436 + 1;
  xbios();
  return;
}


// ---------------------------------------- f_4d6a @ 00004d6a

short f_4d6a(void)

{
  while (B_1432 != 0) {
    read_mouse();
  }
  while (B_1432 == 0) {
    read_mouse();
  }
  return B_1432;
}


// ---------------------------------------- wait_click @ 00004d92

short wait_click(undefined4 param_11)

{
  short sVar1;
  
  while (B_1432 != 0) {
    read_mouse();
  }
  B_133e = param_11._0_2_ * 0x1e;
  while( true ) {
    sVar1 = B_1432;
    if ((B_1432 != 0) || (sVar1 = B_133e, B_133e == 0)) break;
    read_mouse();
  }
  return sVar1;
}


// ---------------------------------------- wait_ticks8 @ 00004dce

int wait_ticks8(undefined4 param_11)

{
  int iVar1;
  
  iVar1 = param_11._0_2_ * 8;
  B_133e = (short)iVar1;
  do {
    iVar1 = CONCAT22((short)((uint)iVar1 >> 0x10),B_133e);
  } while (B_133e != 0);
  return iVar1;
}


// ---------------------------------------- f_4dee @ 00004dee

short f_4dee(undefined4 param_11)

{
  B_133e = param_11._0_2_ + 1;
  do {
  } while (B_133e != 0);
  return B_133e;
}


// ---------------------------------------- f_4e0c @ 00004e0c

void f_4e0c(void)

{
  f_f442();
  f_4e26();
  return;
}


// ---------------------------------------- f_4e26 @ 00004e26

void f_4e26(void)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  pic_slot();
  uVar1 = pic_slot();
  uVar2 = pic_slot();
  f_47e2(0,10,0x21,0x8c,uVar1);
  f_48d0(uVar2,0x39,0x21,10);
  pointer_show();
  f_4d6a();
  pointer_hide();
  f_47e2(uVar2,0x8c,0x21,10);
  f_4caa();
  slot_forget();
  slot_forget();
  f_4efc();
  return;
}


// ---------------------------------------- f_4efc @ 00004efc

undefined2 f_4efc(undefined4 param_11)

{
  undefined2 local_6;
  
  if (param_11._0_2_ == 0) {
    local_6 = 0xffff;
  }
  else if (param_11._0_2_ == 5) {
    local_6 = 0;
  }
  else if (param_11._0_2_ == 6) {
    if (B_1430 < 0x4b) {
      local_6 = 1;
    }
    else {
      local_6 = 0xb;
    }
  }
  else if (param_11._0_2_ == 7) {
    if (B_1430 < 0x62) {
      local_6 = 2;
    }
    else {
      local_6 = 0xc;
    }
  }
  else if (param_11._0_2_ == 8) {
    local_6 = 3;
  }
  else if (param_11._0_2_ == 9) {
    if (B_1430 < 0x61) {
      local_6 = 4;
    }
    else {
      local_6 = 0xd;
    }
  }
  else if (param_11._0_2_ == 10) {
    if (B_1430 < 0x70) {
      local_6 = 5;
    }
    else {
      local_6 = 0xe;
    }
  }
  else if (param_11._0_2_ == 0xb) {
    if (B_1430 < 0x95) {
      local_6 = 6;
    }
    else {
      local_6 = 0xf;
    }
  }
  else if (param_11._0_2_ == 0xc) {
    local_6 = 7;
  }
  else if (param_11._0_2_ == 0xd) {
    if (B_1430 < 0x83) {
      local_6 = 8;
    }
    else {
      local_6 = 0x10;
    }
  }
  else if (param_11._0_2_ == 0xe) {
    if (B_1430 < 0x7f) {
      local_6 = 9;
    }
    else {
      local_6 = 0x11;
    }
  }
  else if (param_11._0_2_ == 0xf) {
    if (B_1430 < 0x8a) {
      local_6 = 10;
    }
    else {
      local_6 = 0x12;
    }
  }
  else {
    local_6 = 0xffff;
  }
  return local_6;
}


// ---------------------------------------- f_50fc @ 000050fc

void f_50fc(undefined4 param_1)

{
  bool bVar1;
  ushort uVar2;
  
  bVar1 = param_1._0_2_ / 1000 != 0;
  if (bVar1) {
    draw_letter(param_1._2_2_);
  }
  uVar2 = (ushort)bVar1;
  if (((short)((param_1._0_2_ % 1000) / 100) != 0) || (uVar2 != 0)) {
    draw_letter(param_1._2_2_);
    uVar2 = 1;
  }
  if (((short)((param_1._0_2_ % 1000) % 100) / 10 != 0) || (uVar2 != 0)) {
    draw_letter(param_1._2_2_);
    uVar2 = 1;
  }
  draw_letter(param_1._2_2_);
  slot_forget(uVar2);
  return;
}


// ---------------------------------------- draw_letter @ 00005234

void draw_letter(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  
  uVar1 = pic_slot();
  if (B_1438 == 0) {
    if (0xf < param_1._2_2_) {
      param_1._0_2_ = param_1._0_2_ + 10;
    }
    stencil_copy(CONCAT22(uVar1,param_2._0_2_),(param_1._0_2_ >> 5) << 3,7);
  }
  else {
    f_48d0(param_2._0_2_,0x21);
  }
  return;
}


// ---------------------------------------- f_52f2 @ 000052f2

undefined2 f_52f2(void)

{
  undefined2 uVar1;
  short sVar2;
  short local_6;
  
  if (B_132a == 1) {
    uVar1 = 1;
  }
  else {
    sVar2 = f_537c();
    if (sVar2 == 0) {
      sVar2 = f_5c04();
      if (sVar2 == 0) {
        for (local_6 = 1; local_6 < 7; local_6 = local_6 + 1) {
          sVar2 = f_53bc();
          if (sVar2 != 0) {
            return 1;
          }
        }
        uVar1 = 0;
      }
      else {
        uVar1 = 1;
      }
    }
    else {
      B_132e = 1;
      uVar1 = 1;
    }
  }
  return uVar1;
}


// ---------------------------------------- f_537c @ 0000537c

undefined2 f_537c(void)

{
  undefined2 uVar1;
  
  if (((B_1cf6 == B_1ade) && (B_1cf6 == B_1a82)) &&
     (B_1cf6 == B_1a26)) {
    uVar1 = 1;
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}


// ---------------------------------------- f_53bc @ 000053bc

undefined2 f_53bc(undefined4 param_11)

{
  short local_6;
  
  local_6 = 1;
  while( true ) {
    if (0x12 < local_6) {
      return 1;
    }
    if (param_11._0_2_ != *(short *)((int)&B_1cd8 + (int)(short)(local_6 * 0x2e))) break;
    local_6 = local_6 + 1;
  }
  return 0;
}


// ---------------------------------------- f_5404 @ 00005404

undefined4 f_5404(undefined4 param_1)

{
  int iVar1;
  undefined4 in_D0;
  
  iVar1 = CONCAT22((short)((uint)in_D0 >> 0x10),param_1._2_2_) << 1;
  return CONCAT22((short)((uint)iVar1 >> 0x10),
                  *(undefined2 *)(&B_149a + (int)(short)iVar1 + param_1._0_2_ * 0xe));
}


// ---------------------------------------- f_542a @ 0000542a

void f_542a(void)

{
  undefined2 local_c;
  undefined2 local_a;
  short local_8;
  short local_6;
  
  for (local_6 = 1; local_6 < 7; local_6 = local_6 + 1) {
    if (local_6 < 4) {
      local_a = 0xfffe;
      local_c = 5;
    }
    else {
      local_a = 5;
      local_c = 0xfffe;
    }
    for (local_8 = 1; local_8 < 4; local_8 = local_8 + 1) {
      *(undefined2 *)(&B_149a + (int)(short)(local_8 << 1) + local_6 * 0xe) = local_a;
    }
    for (local_8 = 4; local_8 < 7; local_8 = local_8 + 1) {
      *(undefined2 *)(&B_149a + (int)(short)(local_8 << 1) + local_6 * 0xe) = local_c;
    }
  }
  return;
}


// ---------------------------------------- f_54d8 @ 000054d8

void f_54d8(undefined4 param_1,undefined4 param_2)

{
  if ((((0 < param_1._0_2_) && (param_1._0_2_ < 7)) && (0 < param_1._2_2_)) &&
     ((param_1._2_2_ < 7 && (param_1._0_2_ != param_1._2_2_)))) {
    *(short *)(&B_149a + (int)(short)(param_1._2_2_ << 1) + param_1._0_2_ * 0xe) =
         param_2._0_2_ +
         *(short *)(&B_149a + (int)(short)(param_1._2_2_ << 1) + param_1._0_2_ * 0xe);
    if (*(short *)(&B_149a + (int)(short)(param_1._2_2_ << 1) + param_1._0_2_ * 0xe) < -10) {
      *(undefined2 *)(&B_149a + (int)(short)(param_1._2_2_ << 1) + param_1._0_2_ * 0xe) =
           0xfff6;
    }
    if (10 < *(short *)(&B_149a + (int)(short)(param_1._2_2_ << 1) + param_1._0_2_ * 0xe)) {
      *(undefined2 *)(&B_149a + (int)(short)(param_1._2_2_ << 1) + param_1._0_2_ * 0xe) = 10;
    }
  }
  return;
}


// ---------------------------------------- f_55b8 @ 000055b8

void f_55b8(undefined4 param_1,undefined4 param_2)

{
  if (param_2._0_2_ < 1) {
    if (param_2._0_2_ < -10) {
      *(undefined2 *)(&B_149a + (int)(short)(param_1._2_2_ << 1) + param_1._0_2_ * 0xe) =
           0xfff6;
    }
    else {
      *(short *)(&B_149a + (int)(short)(param_1._2_2_ << 1) + param_1._0_2_ * 0xe) =
           param_2._0_2_;
    }
  }
  else if (param_2._0_2_ < 0xb) {
    *(short *)(&B_149a + (int)(short)(param_1._2_2_ << 1) + param_1._0_2_ * 0xe) =
         param_2._0_2_;
  }
  else {
    *(undefined2 *)(&B_149a + (int)(short)(param_1._2_2_ << 1) + param_1._0_2_ * 0xe) = 10;
  }
  return;
}


// ---------------------------------------- f_565a @ 0000565a

void f_565a(undefined4 param_11)

{
  short local_6;
  
  for (local_6 = 1; local_6 < 7; local_6 = local_6 + 1) {
    f_54d8(param_11._0_2_);
  }
  return;
}


// ---------------------------------------- f_568c @ 0000568c

void f_568c(void)

{
  undefined2 auStackY_800e [16380];
  short local_e;
  undefined auStack_c [8];
  
  B_178 = 0xffff;
  f_4542(auStack_c);
  for (local_e = 1; local_e < 4; local_e = local_e + 1) {
    if (local_e != B_1cf6) {
      f_56f6(CONCAT22(*(undefined2 *)(auStack_c + (short)(local_e << 1) + -2),local_e));
    }
  }
  return;
}


// ---------------------------------------- f_56f6 @ 000056f6

void f_56f6(undefined4 param_1,undefined4 param_2)

{
  short sVar1;
  
  sVar1 = *(short *)((int)&B_1532 + (int)(short)(param_1._0_2_ * 0x22));
  if (sVar1 != -1) {
    *(undefined2 *)(&B_196e + (short)(sVar1 * 0x28)) = 0xffff;
  }
  *(short *)(&B_196e + (short)(param_1._2_2_ * 0x28)) = param_1._0_2_;
  *(short *)((int)&B_1532 + (int)(short)(param_1._0_2_ * 0x22)) = param_1._2_2_;
  *(undefined2 *)((int)&B_1530 + (int)(short)(param_1._0_2_ * 0x22)) =
       *(undefined2 *)(&B_196c + (short)(param_1._2_2_ * 0x28));
  *(undefined2 *)((int)&B_152e + (int)(short)(param_1._0_2_ * 0x22)) = param_2._0_2_;
  return;
}


// ---------------------------------------- f_5782 @ 00005782

short f_5782(undefined4 param_11)

{
  short local_6;
  
  local_6 = 0;
  while( true ) {
    if (3 < local_6) {
      return -1;
    }
    if (*(short *)((int)&B_1530 + (int)(short)(local_6 * 0x22)) == param_11._0_2_) break;
    local_6 = local_6 + 1;
  }
  return local_6;
}


// ---------------------------------------- f_57c8 @ 000057c8

void f_57c8(undefined4 param_11)

{
  *(undefined2 *)((int)&B_1530 + (int)(short)(param_11._0_2_ * 0x22)) =
       *(undefined2 *)
        (&B_196a +
        (short)(*(short *)((int)&B_1532 + (int)(short)(param_11._0_2_ * 0x22)) * 0x28));
  return;
}


// ---------------------------------------- f_5802 @ 00005802

void f_5802(void)

{
  short asStackY_8014 [16381];
  short asStack_14 [5];
  short local_a;
  short local_8;
  short local_6;
  
  B_1944 = 1;
  B_191c = 5;
  B_18f4 = 8;
  B_18cc = 0xb;
  B_18a4 = 0xd;
  B_187c = 0xf;
  f_4542((short)asStack_14);
  local_8 = 1;
  local_6 = 0;
  while (local_8 < 4) {
    if (local_8 == B_1cf6) {
      local_8 = local_8 + 1;
    }
    else if (*(int *)((int)&B_17c4 +
                     (int)(short)(*(short *)((int)asStack_14 + (int)(short)(local_6 << 1)) * 0x1e))
             == *(int *)(&B_1972 + (short)(B_1cf6 * 0x28))) {
      local_6 = local_6 + 1;
    }
    else {
      f_59e8(*(short *)((int)asStack_14 + (int)(short)(local_6 << 1)) * 0x1e + 0x7418,
                   local_8 * 0x28 + 0x726a);
      *(short *)(&B_194c + (short)(local_8 * 0x28)) =
           *(short *)((int)asStack_14 + (int)(short)(local_6 << 1)) + 4;
      local_8 = local_8 + 1;
      local_6 = local_6 + 1;
    }
  }
  f_4542((short)asStack_14);
  for (local_a = 0; local_a < 3; local_a = local_a + 1) {
    f_59e8(*(short *)((int)asStack_14 + (int)(short)(local_a << 1)) * 0x1e + 0x7382,
                 local_a * 0x28 + 0x730a);
    *(short *)(&B_18ac + (short)(local_a * 0x28)) =
         *(short *)((int)asStack_14 + (int)(short)(local_a << 1)) + 8;
  }
  for (local_a = 1; local_a < 7; local_a = local_a + 1) {
    *(undefined2 *)(&B_196e + (short)(local_a * 0x28)) = 0xffff;
    *(undefined2 *)(&B_196a + (short)(local_a * 0x28)) =
         *(undefined2 *)(&B_196c + (short)(local_a * 0x28));
    *(undefined2 *)(&B_1960 + (short)(local_a * 0x28)) =
         *(undefined2 *)
          ((int)&B_1cd2 +
          (int)(short)(*(short *)(&B_196c + (short)(local_a * 0x28)) * 0x2e));
  }
  return;
}


// ---------------------------------------- f_59e8 @ 000059e8

void f_59e8(undefined4 *param_1,undefined4 *param_2)

{
  *param_2 = *param_1;
  *(undefined2 *)((int)param_2 + 0xe) = *(undefined2 *)(param_1 + 1);
  *(undefined2 *)(param_2 + 3) = *(undefined2 *)((int)param_1 + 6);
  *(undefined2 *)(param_2 + 4) = *(undefined2 *)(param_1 + 2);
  *(undefined2 *)((int)param_2 + 10) = *(undefined2 *)((int)param_1 + 10);
  *(undefined2 *)(param_2 + 5) = *(undefined2 *)(param_1 + 3);
  *(undefined2 *)((int)param_2 + 0x16) = *(undefined2 *)((int)param_1 + 0xe);
  *(undefined2 *)(param_2 + 6) = *(undefined2 *)(param_1 + 4);
  *(undefined2 *)((int)param_2 + 0x1a) = *(undefined2 *)((int)param_1 + 0x12);
  *(undefined2 *)(param_2 + 7) = *(undefined2 *)(param_1 + 5);
  *(undefined2 *)((int)param_2 + 0x1e) = *(undefined2 *)((int)param_1 + 0x16);
  *(undefined2 *)(param_2 + 8) = *(undefined2 *)(param_1 + 6);
  *(undefined2 *)((int)param_2 + 0x22) = *(undefined2 *)((int)param_1 + 0x1a);
  *(undefined2 *)(param_2 + 9) = *(undefined2 *)(param_1 + 7);
  return;
}


// ---------------------------------------- f_5acc @ 00005acc

short f_5acc(undefined4 param_11)

{
  short local_8;
  short local_6;
  
  if (param_11._0_2_ == -1) {
    local_6 = -1;
  }
  else {
    local_6 = 0;
    for (local_8 = 1; local_8 < 0x13; local_8 = local_8 + 1) {
      if (*(short *)((int)&B_1cd8 + (int)(short)(local_8 * 0x2e)) == param_11._0_2_) {
        local_6 = *(short *)((int)&B_1cd2 + (int)(short)(local_8 * 0x2e)) + local_6;
      }
    }
    *(short *)(&B_1960 + (short)(param_11._0_2_ * 0x28)) = local_6;
  }
  return local_6;
}


// ---------------------------------------- f_5b48 @ 00005b48

void f_5b48(undefined4 param_1)

{
  short local_6;
  
  for (local_6 = 1; local_6 < 0x13; local_6 = local_6 + 1) {
    if (*(short *)((int)&B_1cd8 + (int)(short)(local_6 * 0x2e)) == param_1._0_2_) {
      *(undefined2 *)((int)&B_1cd8 + (int)(short)(local_6 * 0x2e)) = param_1._2_2_;
    }
  }
  return;
}


// ---------------------------------------- f_5b92 @ 00005b92

byte f_5b92(undefined4 param_11)

{
  return -(param_11._0_2_ < 4) & 1;
}


// ---------------------------------------- f_5baa @ 00005baa

byte f_5baa(undefined4 param_11)

{
  byte bVar1;
  
  bVar1 = -(3 < param_11._0_2_);
  if (bVar1 != 0) {
    bVar1 = -(param_11._0_2_ < 7);
  }
  return bVar1 & 1;
}


// ---------------------------------------- f_5bd2 @ 00005bd2

uint f_5bd2(undefined4 param_11)

{
  return CONCAT22((short)((uint)(param_11._0_2_ * 0x28) >> 0x10),
                  (ushort)(byte)-(*(short *)(&B_196a + (short)(param_11._0_2_ * 0x28)) ==
                                 *(short *)(&B_196c + (short)(param_11._0_2_ * 0x28)))) &
         0xffff0001;
}


// ---------------------------------------- f_5c04 @ 00005c04

undefined4 f_5c04(undefined4 param_11)

{
  return CONCAT22((short)((uint)(*(short *)(&B_196c + (short)(param_11._0_2_ * 0x28)) * 0x2e)
                         >> 0x10),
                  (ushort)(*(short *)((int)&B_1cd8 +
                                     (int)(short)(*(short *)(&B_196c +
                                                            (short)(param_11._0_2_ * 0x28)) * 0x2e))
                          != param_11._0_2_));
}


// ---------------------------------------- random @ 00005c44

undefined4 random(undefined4 param_11)

{
  undefined4 uVar1;
  
  uVar1 = xbios();
  f_6d84(param_11._0_2_);
  return uVar1;
}


// ---------------------------------------- f_5c6c @ 00005c6c

short f_5c6c(undefined4 param_1)

{
  short sVar1;
  
  param_1._2_2_ = param_1._2_2_ - param_1._0_2_;
  sVar1 = xbios(param_1._2_2_);
  f_6d84(param_1._2_2_);
  return param_1._0_2_ + sVar1;
}


// ---------------------------------------- f_5cac @ 00005cac

void f_5cac(uint param_1,undefined4 *param_2,int param_3)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  
  puVar2 = (undefined4 *)((param_1 >> 0x10) * 0xa0 + param_3);
  do {
    *param_2 = *puVar2;
    param_2[1] = puVar2[1];
    param_2[2] = puVar2[2];
    param_2[3] = puVar2[3];
    param_2[4] = puVar2[4];
    param_2[5] = puVar2[5];
    param_2[6] = puVar2[6];
    param_2[7] = puVar2[7];
    param_2[8] = puVar2[8];
    param_2[9] = puVar2[9];
    param_2[10] = puVar2[10];
    param_2[0xb] = puVar2[0xb];
    param_2[0xc] = puVar2[0xc];
    param_2[0xd] = puVar2[0xd];
    param_2[0xe] = puVar2[0xe];
    param_2[0xf] = puVar2[0xf];
    param_2[0x10] = puVar2[0x10];
    param_2[0x11] = puVar2[0x11];
    param_2[0x12] = puVar2[0x12];
    param_2[0x13] = puVar2[0x13];
    param_2[0x14] = puVar2[0x14];
    param_2[0x15] = puVar2[0x15];
    param_2[0x16] = puVar2[0x16];
    param_2[0x17] = puVar2[0x17];
    param_2[0x18] = puVar2[0x18];
    param_2[0x19] = puVar2[0x19];
    param_2[0x1a] = puVar2[0x1a];
    param_2[0x1b] = puVar2[0x1b];
    param_2[0x1c] = puVar2[0x1c];
    param_2[0x1d] = puVar2[0x1d];
    param_2[0x1e] = puVar2[0x1e];
    param_2[0x1f] = puVar2[0x1f];
    param_2[0x20] = puVar2[0x20];
    param_2[0x21] = puVar2[0x21];
    param_2[0x22] = puVar2[0x22];
    param_2[0x23] = puVar2[0x23];
    param_2[0x24] = puVar2[0x24];
    param_2[0x25] = puVar2[0x25];
    puVar3 = puVar2 + 0x27;
    puVar1 = param_2 + 0x27;
    param_2[0x26] = puVar2[0x26];
    puVar2 = puVar2 + 0x28;
    param_2 = param_2 + 0x28;
    *puVar1 = *puVar3;
    param_1._2_2_ = param_1._2_2_ + -1;
  } while (param_1._2_2_ != -1);
  return;
}


// ---------------------------------------- f_5d26 @ 00005d26

void f_5d26(uint param_1,undefined4 *param_2,int param_3)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  
  puVar2 = (undefined4 *)((param_1 >> 0x10) * 0xa0 + param_3);
  do {
    *puVar2 = *param_2;
    puVar2[1] = param_2[1];
    puVar2[2] = param_2[2];
    puVar2[3] = param_2[3];
    puVar2[4] = param_2[4];
    puVar2[5] = param_2[5];
    puVar2[6] = param_2[6];
    puVar2[7] = param_2[7];
    puVar2[8] = param_2[8];
    puVar2[9] = param_2[9];
    puVar2[10] = param_2[10];
    puVar2[0xb] = param_2[0xb];
    puVar2[0xc] = param_2[0xc];
    puVar2[0xd] = param_2[0xd];
    puVar2[0xe] = param_2[0xe];
    puVar2[0xf] = param_2[0xf];
    puVar2[0x10] = param_2[0x10];
    puVar2[0x11] = param_2[0x11];
    puVar2[0x12] = param_2[0x12];
    puVar2[0x13] = param_2[0x13];
    puVar2[0x14] = param_2[0x14];
    puVar2[0x15] = param_2[0x15];
    puVar2[0x16] = param_2[0x16];
    puVar2[0x17] = param_2[0x17];
    puVar2[0x18] = param_2[0x18];
    puVar2[0x19] = param_2[0x19];
    puVar2[0x1a] = param_2[0x1a];
    puVar2[0x1b] = param_2[0x1b];
    puVar2[0x1c] = param_2[0x1c];
    puVar2[0x1d] = param_2[0x1d];
    puVar2[0x1e] = param_2[0x1e];
    puVar2[0x1f] = param_2[0x1f];
    puVar2[0x20] = param_2[0x20];
    puVar2[0x21] = param_2[0x21];
    puVar2[0x22] = param_2[0x22];
    puVar2[0x23] = param_2[0x23];
    puVar2[0x24] = param_2[0x24];
    puVar2[0x25] = param_2[0x25];
    puVar1 = param_2 + 0x27;
    puVar3 = puVar2 + 0x27;
    puVar2[0x26] = param_2[0x26];
    param_2 = param_2 + 0x28;
    puVar2 = puVar2 + 0x28;
    *puVar3 = *puVar1;
    param_1._2_2_ = param_1._2_2_ + -1;
  } while (param_1._2_2_ != -1);
  return;
}


// ---------------------------------------- f_5da0 @ 00005da0
// decompile failed: 
Low-level Error: Cannot properly adjust input varnodes

// ---------------------------------------- f_5e7a @ 00005e7a

void f_5e7a(uint param_1,undefined4 param_2,int param_3)

{
  ushort uVar1;
  ushort uVar2;
  ushort uVar3;
  ushort uVar4;
  ushort *puVar5;
  ushort *puVar6;
  ushort *puVar7;
  
  uVar4 = (param_1._0_2_ & 0xf) + param_2._0_2_;
  puVar6 = (ushort *)
           ((param_1 & 0xffff) * 0xa0 + (uint)(ushort)((param_1._0_2_ >> 4) << 3) + param_3);
  uVar1 = 0xffff;
  uVar3 = uVar4 & 0xf;
  if (uVar3 != 0) {
    uVar1 = -1 << (uVar3 ^ 0xf) + 1;
  }
  uVar4 = uVar4 - 1;
  if (-1 < (short)uVar4) {
    uVar4 = uVar4 >> 4;
    uVar3 = uVar4;
    puVar7 = puVar6;
    do {
      do {
        uVar2 = 0xffff;
        if (uVar3 == uVar4) {
          uVar2 = 0xffff >> (param_1._0_2_ & 0xf);
        }
        if (uVar3 == 0) {
          uVar2 = uVar1 & uVar2;
        }
        *puVar6 = uVar2 ^ *puVar6;
        puVar6[1] = uVar2 ^ puVar6[1];
        puVar5 = puVar6 + 3;
        puVar6[2] = uVar2 ^ puVar6[2];
        puVar6 = puVar6 + 4;
        *puVar5 = uVar2 ^ *puVar5;
        uVar3 = uVar3 - 1;
      } while (uVar3 != 0xffff);
      puVar6 = puVar7 + 0x50;
      param_2._2_2_ = param_2._2_2_ + -1;
      uVar3 = uVar4;
      puVar7 = puVar6;
    } while (param_2._2_2_ != -1);
  }
  return;
}


// ---------------------------------------- f_5f12 @ 00005f12

void f_5f12(int param_1)

{
  bool bVar1;
  
  bVar1 = -1 < param_1;
  if (!bVar1) {
    param_1._0_2_ = 0x4b;
  }
  B_1d16 = (ushort)bVar1;
  B_1d0a = param_1._2_2_;
  B_133e = param_1._0_2_ * 0x1e;
  B_1d14 = 0;
  B_1d12 = 0;
  B_1d10 = 0;
  B_1d0e = 0;
  B_1d08 = 0;
  return;
}


// ---------------------------------------- f_5f62 @ 00005f62

short f_5f62(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  bool bVar1;
  undefined4 in_D0;
  short local_6;
  
  __m68k_trap(0xe);
  B_1d0c = param_2._0_2_ - param_1._0_2_;
  read_mouse();
  if ((B_133e == 0) && (B_1d16 != 0)) {
    B_1432 = 1;
  }
  bVar1 = false;
  if ((((param_1._0_2_ <= B_142e) && (B_142e <= param_2._0_2_)) &&
      (param_1._2_2_ <= B_1430)) && (B_1430 <= param_2._2_2_)) {
    bVar1 = true;
  }
  if ((5000 < B_1d0a) && (!bVar1)) {
    B_142e = param_1._0_2_;
    B_1430 = param_1._2_2_;
    bVar1 = true;
  }
  if ((B_1432 == 0) && (bVar1)) {
    B_1d0e = ((short)(B_1430 - param_1._2_2_) / param_3._0_2_) * param_3._0_2_ +
                   param_1._2_2_;
    if (B_1d08 == 0) {
      pointer_hide();
      f_5e7a(B_1d0e,param_3._2_2_,in_D0);
      pointer_show();
      B_1d08 = 1;
      B_1d10 = B_1d0e;
      B_1d12 = param_1._0_2_;
      B_1d14 = B_1d0c;
    }
    else if (B_1d10 != B_1d0e) {
      pointer_hide();
      f_5e7a(B_1d10,param_3._2_2_,in_D0);
      pointer_show();
      B_1d08 = 0;
    }
  }
  else if (B_1d08 != 0) {
    pointer_hide();
    f_5e7a(B_1d0e,param_3._2_2_,in_D0);
    pointer_show();
    B_1d08 = 0;
  }
  if ((((B_142e < param_1._0_2_) || (param_2._0_2_ < B_142e)) ||
      (B_1430 < param_1._2_2_)) || (param_2._2_2_ < B_1430)) {
    local_6 = 0;
  }
  else {
    local_6 = (short)(B_1430 - param_1._2_2_) / param_3._0_2_ + 1;
  }
  if (((B_133e == 0) && (local_6 == 0)) &&
     ((B_1d16 != 0 && (local_6 = B_1d0a, 5000 < B_1d0a)))) {
    local_6 = B_1d0a + -10000;
  }
  return local_6;
}


// ---------------------------------------- wait_release @ 00006158

short wait_release(void)

{
  while (B_1432 != 0) {
    read_mouse();
  }
  return B_1432;
}


// ---------------------------------------- read_mouse @ 00006170

void read_mouse(void)

{
  B_142e = B_128a;
  B_1430 = B_128c;
  B_1432 = (ushort)B_1288;
  return;
}


// ---------------------------------------- f_6190 @ 00006190

void f_6190(void)

{
  int in_D0;
  
  __m68k_trap(0xe);
  B_1d1c = in_D0 + 0x8000;
  B_1334 = 0;
  return;
}


// ---------------------------------------- f_61ae @ 000061ae

int f_61ae(undefined4 param_11)

{
  B_1d1c = B_1d1c - ((ushort)(param_11._0_2_ + 1) & 0xfffe);
  return B_1d1c;
}


// ---------------------------------------- f_61ce @ 000061ce

void f_61ce(void)

{
  __m68k_trap(0xe);
  return;
}


// ---------------------------------------- f_628c @ 0000628c

undefined6 f_628c(undefined4 param_1)

{
  undefined4 in_A1;
  undefined4 unaff_A2;
  
  B_252a = in_A1;
  B_252e = unaff_A2;
  __m68k_trap(2);
  return CONCAT24(200,param_1);
}


// ---------------------------------------- f_6404 @ 00006404

undefined2 f_6404(undefined4 param_11)

{
  char *local_a;
  short local_6;
  
  B_1d32 = param_11._0_2_;
  local_a = &DAT_000062a8 + (short)((param_11._0_2_ + -10) * 3);
  for (local_6 = 1; local_6 < 4; local_6 = local_6 + 1) {
    *(short *)((int)&B_1d32 + (int)(short)(local_6 << 1)) = (short)*local_a;
    local_a = local_a + 1;
  }
  f_628c(B_1db4);
  return B_1d84;
}


// ---------------------------------------- f_646a @ 0000646a

undefined2 f_646a(void)

{
  B_1db0 = &B_1d32;
  B_1dac = &B_1d52;
  B_1da8 = &B_1d74;
  B_1da4 = &B_1d84;
  B_1da0 = &B_1d90;
  B_1d9c = &B_1d98;
  B_1db4 = &B_1db0;
  f_6404();
  B_1db6 = B_1d84;
  return B_1d84;
}


// ---------------------------------------- f_64be @ 000064be

undefined2
f_64be(undefined2 *param_1,undefined2 *param_2,undefined2 *param_3,undefined2 *param_4)

{
  f_6404();
  *param_1 = B_1d82;
  *param_2 = B_1d80;
  *param_3 = B_1d7e;
  *param_4 = B_1d7c;
  return B_1d84;
}


// ---------------------------------------- f_64f4 @ 000064f4
// decompile failed: 
Low-level Error: Cannot properly adjust input varnodes

// ---------------------------------------- f_6512 @ 00006512

undefined2 f_6512(undefined4 param_11)

{
  undefined2 uVar1;
  
  f_6fa4();
  if (param_11._0_2_ < -31999) {
    uVar1 = 0;
  }
  else {
    B_23f6 = gemdos(param_11._0_2_);
    if (B_23f6 == 0) {
      uVar1 = 0;
    }
    else {
      uVar1 = 0xffff;
    }
  }
  return uVar1;
}


// ---------------------------------------- f_6550 @ 00006550

void f_6550(void)

{
  gemdos();
  return;
}


// ---------------------------------------- f_6566 @ 00006566

void f_6566(void)

{
  undefined4 *puVar1;
  
  for (puVar1 = &B_236a; (int)puVar1 < 0x16e26; puVar1 = puVar1 + 5) {
    if ((*(ushort *)((int)puVar1 + 10) & 3) != 0) {
      f_65ac((short)puVar1);
    }
  }
  f_6550();
  return;
}


// ---------------------------------------- f_65ac @ 000065ac

undefined2 f_65ac(int param_1)

{
  short sVar1;
  undefined2 uVar2;
  
  sVar1 = f_65fe((short)param_1);
  if (sVar1 == 0) {
    if ((*(ushort *)(param_1 + 10) & 0x10) != 0) {
      f_6f8e((short)*(undefined4 *)(param_1 + 6));
    }
    *(undefined2 *)(param_1 + 10) = 0;
    sVar1 = f_6512();
    if (sVar1 == 0) {
      uVar2 = 0;
    }
    else {
      uVar2 = 0xffff;
    }
  }
  else {
    uVar2 = 0xffff;
  }
  return uVar2;
}


// ---------------------------------------- f_65fe @ 000065fe

undefined4 f_65fe(undefined4 *param_1)

{
  undefined4 uVar1;
  short sVar3;
  undefined4 uVar2;
  
  if ((*(ushort *)((int)param_1 + 10) & 3) == 0) {
    return 0xffff;
  }
  uVar2 = *param_1;
  uVar1 = *(undefined4 *)((int)param_1 + 6);
  if ((*(ushort *)((int)param_1 + 10) & 0x80) == 0) {
    if (0 < *(short *)(param_1 + 3)) {
      uVar2 = f_6e62();
      *(undefined4 *)((int)param_1 + 0xe) = uVar2;
    }
  }
  else {
    if ((*(ushort *)((int)param_1 + 10) & 2) == 0) {
      return 0xffff;
    }
    if ((*(ushort *)((int)param_1 + 10) & 4) != 0) {
      f_6e62();
    }
    sVar3 = f_77d6();
    if (sVar3 == -1) {
      return 0xffff;
    }
    *(ushort *)((int)param_1 + 10) = *(ushort *)((int)param_1 + 10) & 0xff7f;
    *(int *)((int)param_1 + 0xe) =
         (int)(short)((short)uVar2 - (short)uVar1) + *(int *)((int)param_1 + 0xe);
  }
  *param_1 = *(undefined4 *)((int)param_1 + 6);
  *(undefined2 *)(param_1 + 1) = 0;
  return 0;
}


// ---------------------------------------- f_66ba @ 000066ba
// decompile failed: 
Low-level Error: Cannot properly adjust input varnodes

// ---------------------------------------- f_67f8 @ 000067f8
// decompile failed: 
Low-level Error: Cannot properly adjust input varnodes

// ---------------------------------------- f_683c @ 0000683c

undefined8 f_683c(void)

{
  ushort uVar1;
  uint unaff_D2;
  ushort unaff_D3w;
  ushort uVar2;
  uint *in_A0;
  undefined4 unaff_A6;
  bool bVar3;
  undefined4 in_stack_00000000;
  
  if ((unaff_D2 & 0xffffff00) == 0) {
    uVar2 = 0;
  }
  else {
    do {
      uVar2 = unaff_D3w;
      bVar3 = -1 < (int)unaff_D2;
      unaff_D2 = unaff_D2 << 1;
      unaff_D3w = uVar2 - 1;
    } while (bVar3);
    for (; ((uVar2 = uVar2 + 1, (unaff_D2 & 0x100) != 0 && ((unaff_D2 & 0x2ff) != 0)) &&
           (bVar3 = 0xfffffdff < unaff_D2, unaff_D2 = unaff_D2 + 0x200, bVar3));
        unaff_D2 = unaff_D2 >> 1) {
    }
  }
  uVar1 = (ushort)((unaff_D2 >> 1) >> 8);
  *in_A0 = CONCAT22(uVar1,*(ushort *)in_A0 & 0x8000 |
                          (uVar2 & 0xff) << 7 | (ushort)(byte)(unaff_D2 >> 0x19)) << 0x10 |
           (uint)uVar1;
  return CONCAT44(unaff_A6,in_stack_00000000);
}


// ---------------------------------------- f_6840 @ 00006840

undefined8 f_6840(void)

{
  ushort uVar1;
  uint unaff_D2;
  ushort unaff_D3w;
  ushort uVar2;
  uint *in_A0;
  bool bVar3;
  undefined8 in_stack_00000000;
  
  if ((unaff_D2 & 0xffffff00) == 0) {
    uVar2 = 0;
  }
  else {
    do {
      uVar2 = unaff_D3w;
      bVar3 = -1 < (int)unaff_D2;
      unaff_D2 = unaff_D2 << 1;
      unaff_D3w = uVar2 - 1;
    } while (bVar3);
    for (; ((uVar2 = uVar2 + 1, (unaff_D2 & 0x100) != 0 && ((unaff_D2 & 0x2ff) != 0)) &&
           (bVar3 = 0xfffffdff < unaff_D2, unaff_D2 = unaff_D2 + 0x200, bVar3));
        unaff_D2 = unaff_D2 >> 1) {
    }
  }
  uVar1 = (ushort)((unaff_D2 >> 1) >> 8);
  *in_A0 = CONCAT22(uVar1,*(ushort *)in_A0 & 0x8000 |
                          (uVar2 & 0xff) << 7 | (ushort)(byte)(unaff_D2 >> 0x19)) << 0x10 |
           (uint)uVar1;
  return in_stack_00000000;
}


// ---------------------------------------- f_6896 @ 00006896

undefined8 f_6896(uint *param_1)

{
  uint uVar1;
  undefined4 in_D0;
  uint uVar2;
  undefined4 in_D1;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  bool bVar6;
  uint *in_stack_00000000;
  
  uVar2 = *in_stack_00000000;
  uVar3 = in_stack_00000000[1];
  uVar4 = *param_1;
  uVar5 = param_1[1];
  if ((int)uVar2 < 0) {
    uVar3 = ~uVar3;
    uVar2 = ~uVar2 | 0x80000000;
  }
  if ((int)uVar4 < 0) {
    uVar5 = ~uVar5;
    uVar4 = ~uVar4 | 0x80000000;
  }
  bVar6 = uVar2 < uVar4 || uVar3 < uVar5 && uVar2 == uVar4;
  uVar1 = (uVar3 < uVar5) + uVar4;
  B_23ce = (ushort)(byte)(bVar6 << 4 | ((int)(uVar2 - uVar1) < 0) << 3 |
                                (uVar2 == uVar1 && uVar3 == uVar5) << 2 | SBORROW4(uVar2,uVar4) << 1
                               | bVar6);
  return CONCAT44(in_D0,in_D1);
}


// ---------------------------------------- f_689a @ 0000689a

undefined8 f_689a(uint *param_1,uint *param_2)

{
  uint uVar1;
  undefined4 in_D0;
  uint uVar2;
  undefined4 in_D1;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  bool bVar6;
  
  uVar2 = *param_1;
  uVar3 = param_1[1];
  uVar4 = *param_2;
  uVar5 = param_2[1];
  if ((int)uVar2 < 0) {
    uVar3 = ~uVar3;
    uVar2 = ~uVar2 | 0x80000000;
  }
  if ((int)uVar4 < 0) {
    uVar5 = ~uVar5;
    uVar4 = ~uVar4 | 0x80000000;
  }
  bVar6 = uVar2 < uVar4 || uVar3 < uVar5 && uVar2 == uVar4;
  uVar1 = (uVar3 < uVar5) + uVar4;
  B_23ce = (ushort)(byte)(bVar6 << 4 | ((int)(uVar2 - uVar1) < 0) << 3 |
                                (uVar2 == uVar1 && uVar3 == uVar5) << 2 | SBORROW4(uVar2,uVar4) << 1
                               | bVar6);
  return CONCAT44(in_D0,in_D1);
}


// ---------------------------------------- f_68da @ 000068da

void f_68da(ushort *param_1,ushort *param_2)

{
  uint uVar1;
  short sVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  bool bVar7;
  
  uVar3 = CONCAT22((short)((uint)(*(int *)param_1 << 0xb) >> 0x10),
                   param_1[2] >> 5 | (ushort)(*(int *)param_1 << 0xb)) | 0x80000000;
  if ((((short)*param_1 >> 4 & 0x7ffU) != 0) &&
     (uVar6 = CONCAT22((short)((uint)(*(int *)param_2 << 0xb) >> 0x10),
                       param_2[2] >> 5 | (ushort)(*(int *)param_2 << 0xb)) | 0x80000000,
     ((short)*param_2 >> 4 & 0x7ffU) != 0)) {
    uVar5 = 0;
    uVar4 = 0;
    sVar2 = 0x1f;
    do {
      if ((uVar6 < uVar3) || ((uVar6 == uVar3 && (uVar4 <= uVar5)))) {
        bVar7 = uVar5 < uVar4;
        uVar5 = uVar5 - uVar4;
        uVar3 = uVar3 - (bVar7 + uVar6);
      }
      uVar1 = uVar6 & 1;
      uVar6 = uVar6 >> 1;
      uVar4 = (uint)(uVar1 != 0) << 0x1f | uVar4 >> 1;
      sVar2 = sVar2 + -1;
    } while (sVar2 != -1);
    *param_1 = *param_2 ^ *param_1;
    f_6a9e();
    return;
  }
  f_6a9e();
  return;
}


// ---------------------------------------- f_6958 @ 00006958

void f_6958(ushort *param_1,ushort *param_2)

{
  if ((((short)*param_1 >> 4 & 0x7ffU) != 0) && (((short)*param_2 >> 4 & 0x7ffU) != 0)) {
    *param_1 = *param_2 ^ *param_1;
    f_6a9e();
    return;
  }
  f_6a9e();
  return;
}


// ---------------------------------------- f_69ea @ 000069ea

void f_69ea(undefined4 param_1,ushort *param_2)

{
  B_23d0 = 0x8000;
  *param_2 = *param_2 ^ 0x8000;
  f_6a14();
  return;
}


// ---------------------------------------- f_6a04 @ 00006a04

undefined8 f_6a04(uint *param_1,ushort *param_2)

{
  ushort uVar1;
  undefined4 in_D0;
  undefined4 in_D1;
  ushort uVar2;
  uint uVar3;
  ushort uVar4;
  ushort uVar5;
  uint uVar6;
  uint uVar7;
  bool bVar8;
  
  B_23d0 = 0;
  uVar6 = CONCAT22((short)((*param_1 << 0xb) >> 0x10),
                   *(ushort *)(param_1 + 1) >> 5 | (ushort)(*param_1 << 0xb)) | 0x80000000;
  uVar4 = (short)*(ushort *)param_1 >> 4 & 0x7ff;
  if (uVar4 == 0) {
    uVar6 = 0;
  }
  uVar7 = CONCAT22((short)((uint)(*(int *)param_2 << 0xb) >> 0x10),
                   param_2[2] >> 5 | (ushort)(*(int *)param_2 << 0xb)) | 0x80000000;
  uVar2 = (short)*param_2 >> 4 & 0x7ff;
  if (uVar2 == 0) {
    uVar7 = 0;
  }
  uVar1 = *(ushort *)param_1;
  uVar6 = uVar6 >> 1;
  uVar7 = uVar7 >> 1;
  uVar3 = uVar6;
  uVar5 = uVar4;
  if ((uVar4 <= uVar2) && ((uVar4 != uVar2 || (uVar6 < uVar7)))) {
    *(ushort *)param_1 = *param_2;
    uVar3 = uVar7;
    uVar7 = uVar6;
    uVar5 = uVar2;
    uVar2 = uVar4;
  }
  if (uVar7 != 0) {
    uVar2 = uVar5 - uVar2;
    if (uVar2 != 0) {
      if (0x1f < (short)uVar2) goto LAB_00006a98;
      uVar7 = uVar7 >> (uVar2 & 0x3f);
    }
    if (((uVar1 ^ *param_2) & 0x8000) != 0) {
      uVar7 = -uVar7;
    }
    uVar3 = uVar7 + uVar3;
  }
LAB_00006a98:
  *param_2 = B_23d0 ^ *param_2;
  if ((uVar3 & 0xffffff00) == 0) {
    uVar6 = 0;
    uVar7 = 0;
  }
  else {
    do {
      uVar4 = uVar5;
      bVar8 = -1 < (int)uVar3;
      uVar3 = uVar3 << 1;
      uVar5 = uVar4 - 1;
    } while (bVar8);
    for (; ((uVar4 = uVar4 + 1, (uVar3 & 0x100) != 0 && ((uVar3 & 0x2ff) != 0)) &&
           (bVar8 = 0xfffffeff < uVar3, uVar3 = uVar3 + 0x100, bVar8)); uVar3 = uVar3 >> 1) {
    }
    uVar6 = uVar3 & 0xfffffe00;
    uVar2 = (ushort)((uVar6 >> 4) >> 8);
    uVar7 = CONCAT22(uVar2,*(ushort *)param_1 & 0x8000 |
                           (uVar4 & 0x7ff) << 4 | (ushort)(uVar3 >> 0x1c)) << 0x10 | (uint)uVar2;
  }
  *param_1 = uVar7;
  param_1[1] = (uint)(ushort)((short)uVar6 << 4) << 0x10;
  return CONCAT44(in_D0,in_D1);
}


// ---------------------------------------- f_6a14 @ 00006a14

undefined8 f_6a14(void)

{
  uint *puVar1;
  ushort uVar2;
  ushort uVar3;
  uint uVar4;
  ushort uVar5;
  ushort uVar6;
  uint uVar7;
  uint uVar8;
  ushort *in_A1;
  int unaff_A6;
  bool bVar9;
  undefined8 in_stack_00000000;
  
  puVar1 = *(uint **)(unaff_A6 + 8);
  uVar7 = CONCAT22((short)((*puVar1 << 0xb) >> 0x10),
                   *(ushort *)(puVar1 + 1) >> 5 | (ushort)(*puVar1 << 0xb)) | 0x80000000;
  uVar5 = (short)*(ushort *)puVar1 >> 4 & 0x7ff;
  if (uVar5 == 0) {
    uVar7 = 0;
  }
  uVar8 = CONCAT22((short)((uint)(*(int *)in_A1 << 0xb) >> 0x10),
                   in_A1[2] >> 5 | (ushort)(*(int *)in_A1 << 0xb)) | 0x80000000;
  uVar3 = (short)*in_A1 >> 4 & 0x7ff;
  if (uVar3 == 0) {
    uVar8 = 0;
  }
  uVar2 = *(ushort *)puVar1;
  uVar7 = uVar7 >> 1;
  uVar8 = uVar8 >> 1;
  uVar4 = uVar7;
  uVar6 = uVar5;
  if ((uVar5 <= uVar3) && ((uVar5 != uVar3 || (uVar7 < uVar8)))) {
    *(ushort *)puVar1 = *in_A1;
    uVar4 = uVar8;
    uVar8 = uVar7;
    uVar6 = uVar3;
    uVar3 = uVar5;
  }
  if (uVar8 != 0) {
    uVar3 = uVar6 - uVar3;
    if (uVar3 != 0) {
      if (0x1f < (short)uVar3) goto LAB_00006a98;
      uVar8 = uVar8 >> (uVar3 & 0x3f);
    }
    if (((uVar2 ^ *in_A1) & 0x8000) != 0) {
      uVar8 = -uVar8;
    }
    uVar4 = uVar8 + uVar4;
  }
LAB_00006a98:
  *in_A1 = B_23d0 ^ *in_A1;
  if ((uVar4 & 0xffffff00) == 0) {
    uVar7 = 0;
    uVar8 = 0;
  }
  else {
    do {
      uVar5 = uVar6;
      bVar9 = -1 < (int)uVar4;
      uVar4 = uVar4 << 1;
      uVar6 = uVar5 - 1;
    } while (bVar9);
    for (; ((uVar5 = uVar5 + 1, (uVar4 & 0x100) != 0 && ((uVar4 & 0x2ff) != 0)) &&
           (bVar9 = 0xfffffeff < uVar4, uVar4 = uVar4 + 0x100, bVar9)); uVar4 = uVar4 >> 1) {
    }
    uVar7 = uVar4 & 0xfffffe00;
    uVar3 = (ushort)((uVar7 >> 4) >> 8);
    uVar8 = CONCAT22(uVar3,*(ushort *)puVar1 & 0x8000 |
                           (uVar5 & 0x7ff) << 4 | (ushort)(uVar4 >> 0x1c)) << 0x10 | (uint)uVar3;
  }
  *puVar1 = uVar8;
  puVar1[1] = (uint)(ushort)((short)uVar7 << 4) << 0x10;
  return in_stack_00000000;
}


// ---------------------------------------- f_6a9e @ 00006a9e

undefined8 f_6a9e(void)

{
  uint uVar1;
  ushort uVar2;
  uint unaff_D2;
  uint uVar3;
  ushort unaff_D3w;
  ushort uVar4;
  uint *in_A0;
  bool bVar5;
  undefined8 in_stack_00000000;
  
  if ((unaff_D2 & 0xffffff00) == 0) {
    uVar1 = 0;
    uVar3 = 0;
  }
  else {
    do {
      uVar4 = unaff_D3w;
      bVar5 = -1 < (int)unaff_D2;
      unaff_D2 = unaff_D2 << 1;
      unaff_D3w = uVar4 - 1;
    } while (bVar5);
    for (; ((uVar4 = uVar4 + 1, (unaff_D2 & 0x100) != 0 && ((unaff_D2 & 0x2ff) != 0)) &&
           (bVar5 = 0xfffffeff < unaff_D2, unaff_D2 = unaff_D2 + 0x100, bVar5));
        unaff_D2 = unaff_D2 >> 1) {
    }
    uVar1 = unaff_D2 & 0xfffffe00;
    uVar2 = (ushort)((uVar1 >> 4) >> 8);
    uVar3 = CONCAT22(uVar2,*(ushort *)in_A0 & 0x8000 |
                           (uVar4 & 0x7ff) << 4 | (ushort)(unaff_D2 >> 0x1c)) << 0x10 | (uint)uVar2;
  }
  *in_A0 = uVar3;
  in_A0[1] = (uint)(ushort)((short)uVar1 << 4) << 0x10;
  return in_stack_00000000;
}


// ---------------------------------------- f_6b08 @ 00006b08
// decompile failed: 
Low-level Error: Cannot properly adjust input varnodes

// ---------------------------------------- f_6bba @ 00006bba

undefined8 f_6bba(uint *param_1)

{
  undefined4 in_D0;
  uint uVar1;
  undefined4 in_D1;
  uint uVar2;
  
  uVar2 = 0;
  uVar1 = *param_1;
  if (uVar1 == 0) {
    uVar1 = 0;
  }
  else {
    uVar2 = (uint)(((int)uVar1 >> 2 & 1U) != 0) << 0x1f |
            ((uint)(((int)uVar1 >> 1 & 1U) != 0) << 0x1f | ((uint)((uVar1 & 1) != 0) << 0x1f) >> 1)
            >> 1;
    uVar1 = ((int)uVar1 >> 3 & 0x8fffffffU) + 0x38000000;
  }
  *param_1 = uVar1;
  param_1[1] = uVar2;
  return CONCAT44(in_D0,in_D1);
}


// ---------------------------------------- f_6bf4 @ 00006bf4

void f_6bf4(void)

{
  f_6a9e();
  return;
}


// ---------------------------------------- f_6c2a @ 00006c2a

void f_6c2a(int *param_1,char *param_2,short *param_3,undefined4 param_11)

{
  ushort uVar1;
  bool bVar2;
  int iVar3;
  uint uVar4;
  char cVar6;
  short sVar5;
  uint uVar7;
  short sVar8;
  int iVar9;
  char *pcVar10;
  char *pcVar11;
  int local_12;
  int local_e;
  short local_a;
  char *local_8;
  
  local_a = 0;
  local_8 = param_2;
  B_23d8 = *param_1;
  B_23d4 = param_1[1];
  sVar8 = 0;
  local_12 = B_23d8;
  local_e = B_23d4;
LAB_00006c62:
  do {
    uVar1 = local_12._0_2_ >> 4 & 0x7ff;
    if (uVar1 == 0) {
      local_a = local_a + 1;
LAB_00006cf0:
      if (local_a == 0) {
        iVar9 = param_11._0_2_ + 1;
        if (*local_8 == '0') {
          iVar9 = param_11._0_2_ + 2;
        }
        pcVar11 = local_8 + iVar9 + -1;
        *pcVar11 = *pcVar11 + '\x05';
        while ('9' < *pcVar11) {
          *pcVar11 = *pcVar11 + -10;
          pcVar11 = pcVar11 + -1;
          *pcVar11 = *pcVar11 + '\x01';
        }
        pcVar10 = local_8;
        pcVar11 = local_8;
        if (*local_8 == '0') {
          do {
            cVar6 = pcVar11[1];
            *pcVar10 = cVar6;
            pcVar10 = pcVar10 + 1;
            pcVar11 = pcVar11 + 1;
          } while (cVar6 != '\0');
          sVar8 = sVar8 + -1;
        }
        local_8[param_11._0_2_] = '\0';
      }
      else {
        for (iVar9 = 0; iVar9 < param_11._0_2_; iVar9 = iVar9 + 1) {
          *local_8 = '0';
          local_8 = local_8 + 1;
        }
        *local_8 = '\0';
      }
      *param_3 = sVar8;
      return;
    }
    sVar5 = uVar1 - 0x3ff;
    if (0 < sVar5) {
      sVar8 = sVar8 + 1;
      f_68da(&local_12,&B_23be);
      goto LAB_00006c62;
    }
    if (-4 < sVar5) {
      uVar7 = CONCAT22((short)((uint)(local_12 << 0xb) >> 0x10),
                       local_e._0_2_ >> 5 | (ushort)(local_12 << 0xb)) | 0x80000000;
      if (sVar5 != 0) {
        uVar7 = uVar7 >> (-sVar5 & 0x3fU);
      }
      cVar6 = '0';
      iVar9 = uVar7 << 1;
      if ((int)uVar7 < 0) {
        cVar6 = '1';
      }
      *param_2 = cVar6;
      pcVar11 = param_2 + 1;
      sVar5 = param_11._0_2_;
      do {
        bVar2 = iVar9 < 0;
        uVar7 = iVar9 * 2;
        iVar3 = iVar9 << 2;
        uVar4 = iVar9 * 8;
        iVar9 = iVar9 * 10;
        pcVar10 = pcVar11 + 1;
        *pcVar11 = bVar2 + ((bVar2 << 1 | (int)uVar7 < 0) * '\x02' | iVar3 < 0) +
                   CARRY4(uVar7,uVar4) + '0';
        sVar5 = sVar5 + -1;
        pcVar11 = pcVar10;
      } while (sVar5 != -1);
      *pcVar10 = '\0';
      goto LAB_00006cf0;
    }
    sVar8 = sVar8 + -1;
    f_6958(&local_12,&B_23be);
  } while( true );
}


// ---------------------------------------- f_6d84 @ 00006d84

undefined8 f_6d84(uint param_1,uint param_2)

{
  uint uVar1;
  undefined4 in_D0;
  undefined4 in_D1;
  uint uVar2;
  
  if (param_1 != 0) {
    if ((int)param_2 < 0) {
      param_2 = -param_2;
    }
    if ((int)param_1 < 0) {
      param_1 = -param_1;
    }
    uVar2 = 1;
    for (; param_1 < param_2; param_1 = param_1 << 1) {
      uVar2 = uVar2 << 1;
    }
    do {
      if (param_1 <= param_2) {
        param_2 = param_2 - param_1;
      }
      param_1 = param_1 >> 1;
      uVar1 = uVar2 & 1;
      uVar2 = uVar2 >> 1;
    } while (uVar1 == 0);
  }
  return CONCAT44(in_D0,in_D1);
}


// ---------------------------------------- f_6df6 @ 00006df6

undefined4 f_6df6(void)

{
  undefined4 in_D0;
  
  return in_D0;
}


// ---------------------------------------- f_6e62 @ 00006e62
// decompile failed: 
Low-level Error: Cannot properly adjust input varnodes

// ---------------------------------------- f_6f78 @ 00006f78

void f_6f78(void)

{
  gemdos();
  return;
}


// ---------------------------------------- f_6f8e @ 00006f8e

void f_6f8e(void)

{
  gemdos();
  return;
}


// ---------------------------------------- f_6fa4 @ 00006fa4

void f_6fa4(undefined4 param_11)

{
  short local_6;
  
  for (local_6 = 0; local_6 < 0x4c; local_6 = local_6 + 1) {
    if (*(short *)((int)&B_2526 + (int)(short)(local_6 << 2)) == param_11._0_2_) {
      *(undefined2 *)((int)&B_2526 + (int)(short)(local_6 << 2)) = 0;
    }
  }
  return;
}


// ---------------------------------------- f_6fe0 @ 00006fe0

short f_6fe0(undefined4 param_11)

{
  short *psVar1;
  
  psVar1 = &B_2526;
  do {
    if (param_11._0_2_ == *psVar1) break;
    psVar1 = psVar1 + 2;
  } while (psVar1 != &B_23f6);
  return psVar1[1];
}


// ---------------------------------------- xbios @ 0000700e

void xbios(void)

{
  undefined4 in_A1;
  undefined4 unaff_A2;
  undefined4 in_stack_00000000;
  
  B_252a = in_A1;
  B_252e = unaff_A2;
  B_2532 = in_stack_00000000;
  __m68k_trap(0xe);
  return;
}


// ---------------------------------------- gemdos @ 0000702a

void gemdos(void)

{
  undefined4 in_A1;
  undefined4 unaff_A2;
  undefined4 in_stack_00000000;
  
  B_252a = in_A1;
  B_252e = unaff_A2;
  B_2532 = in_stack_00000000;
  __m68k_trap(1);
  return;
}


// ---------------------------------------- f_7046 @ 00007046

undefined4 f_7046(undefined4 param_1,int *param_2,uint param_3)

{
  undefined *puVar1;
  short sVar2;
  int iVar3;
  undefined2 uVar4;
  ushort uVar6;
  undefined4 uVar5;
  short unaff_D7w;
  ushort auStackY_802c [16375];
  uint uVar7;
  short local_2e;
  ushort auStack_2c [20];
  
  local_2e = 0;
  if (param_1._0_2_ == 100) {
    unaff_D7w = 10;
  }
  else if (param_1._0_2_ == 0x75) {
    unaff_D7w = 10;
  }
  else if (param_1._0_2_ == 0x6f) {
    unaff_D7w = 8;
  }
  else if (param_1._0_2_ == 0x78) {
    unaff_D7w = 0x10;
  }
  if ((int)param_3 < 0) {
    if (param_1._0_2_ == 100) {
      puVar1 = (undefined *)*param_2;
      *param_2 = *param_2 + 1;
      *puVar1 = 0x2d;
      param_3 = -param_3;
    }
    else if (param_1._2_2_ == 0) {
      param_3 = param_3 & 0xffff;
    }
  }
  do {
    if (unaff_D7w == 8) {
      uVar6 = (ushort)param_3 & 7;
    }
    else if (unaff_D7w == 0x10) {
      uVar6 = (ushort)param_3 & 0xf;
    }
    else {
      uVar7 = param_3;
      f_6d84((int)unaff_D7w);
      uVar6 = (ushort)uVar7;
    }
    sVar2 = local_2e + 1;
    *(ushort *)((int)auStack_2c + (int)(short)(local_2e << 1)) = uVar6;
    if (unaff_D7w == 8) {
      param_3 = (int)param_3 >> 3 & 0x1fffffff;
    }
    else if (unaff_D7w == 0x10) {
      param_3 = (int)param_3 >> 4 & 0xfffffff;
    }
    else {
      uVar7 = (int)unaff_D7w;
      f_6d84((int)unaff_D7w,param_3);
      param_3 = uVar7;
    }
    local_2e = sVar2;
  } while (param_3 != 0);
  uVar5 = 0;
  while( true ) {
    uVar4 = (undefined2)((uint)uVar5 >> 0x10);
    if (local_2e == 0) break;
    local_2e = local_2e + -1;
    iVar3 = CONCAT22(uVar4,local_2e) << 1;
    uVar4 = (undefined2)((uint)iVar3 >> 0x10);
    if (*(short *)((int)auStack_2c + (int)(short)iVar3) < 10) {
      iVar3 = CONCAT22(uVar4,local_2e) << 1;
      uVar5 = CONCAT22((short)((uint)iVar3 >> 0x10),
                       *(short *)((int)auStack_2c + (int)(short)iVar3) + 0x30);
    }
    else {
      iVar3 = CONCAT22(uVar4,local_2e) << 1;
      uVar5 = CONCAT22((short)((uint)iVar3 >> 0x10),
                       *(short *)((int)auStack_2c + (int)(short)iVar3) + 0x37);
    }
    puVar1 = (undefined *)*param_2;
    *param_2 = *param_2 + 1;
    *puVar1 = (char)uVar5;
  }
  return CONCAT22(uVar4,local_2e);
}


// ---------------------------------------- f_71b2 @ 000071b2

int f_71b2(undefined4 param_1,int *param_2,undefined4 param_3,undefined4 param_4)

{
  undefined *puVar1;
  char *pcVar2;
  undefined2 extraout_D0u;
  uint uVar3;
  short sVar5;
  int iVar4;
  short sVar6;
  char cVar7;
  char cVar8;
  char acStackY_8022 [32728];
  undefined2 uVar9;
  undefined4 *puVar10;
  undefined *puVar11;
  short local_24;
  char local_22 [30];
  
  if (param_1._2_2_ == 0x100) {
    param_1._2_2_ = 6;
  }
  B_23d8 = param_3;
  B_23d4 = param_4;
  puVar11 = &D_389e;
  puVar10 = &B_23d8;
  uVar9 = 0x804;
  cVar7 = '\0';
  cVar8 = '\0';
  f_6b08();
  f_6c2a(&param_3,(short)local_22,(short)&local_24,uVar9,puVar10,puVar11);
  if (cVar8 != cVar7) {
    puVar1 = (undefined *)*param_2;
    *param_2 = *param_2 + 1;
    *puVar1 = 0x2d;
  }
  if ((local_22[0] == 0x30) &&
     (iVar4 = CONCAT31((int3)(CONCAT22(extraout_D0u,(short)local_22[0]) >> 8),local_22[1]),
     local_22[1] == '\0')) {
    pcVar2 = (char *)*param_2;
    *param_2 = *param_2 + 1;
    *pcVar2 = local_22[0];
  }
  else if (param_1._0_2_ == 0x66) {
    sVar5 = param_1._2_2_ + local_24 + 1;
    if (B_23cc < sVar5) {
      sVar5 = B_23cc;
    }
    uVar3 = f_6c2a(&param_3,(short)local_22,(short)&local_24,uVar9,puVar10,puVar11);
    sVar6 = 0;
    for (; (sVar5 != 0 && (-1 < local_24)); local_24 = local_24 + -1) {
      cVar7 = local_22[sVar6];
      uVar3 = CONCAT31((int3)(CONCAT22((short)(uVar3 >> 0x10),sVar6) >> 8),cVar7);
      pcVar2 = (char *)*param_2;
      *param_2 = *param_2 + 1;
      *pcVar2 = cVar7;
      sVar5 = sVar5 + -1;
      sVar6 = sVar6 + 1;
    }
    for (; -1 < local_24; local_24 = local_24 + -1) {
      puVar11 = (undefined *)*param_2;
      *param_2 = *param_2 + 1;
      *puVar11 = 0x30;
    }
    uVar3 = uVar3 & 0xffff0000;
    if (param_1._2_2_ != 0) {
      puVar11 = (undefined *)*param_2;
      *param_2 = *param_2 + 1;
      *puVar11 = 0x2e;
    }
    for (; (param_1._2_2_ != 0 && (local_24 < -1)); local_24 = local_24 + 1) {
      puVar11 = (undefined *)*param_2;
      *param_2 = *param_2 + 1;
      *puVar11 = 0x30;
      param_1._2_2_ = param_1._2_2_ + -1;
    }
    while( true ) {
      uVar9 = (undefined2)(uVar3 >> 0x10);
      iVar4 = CONCAT22(uVar9,param_1._2_2_);
      if (param_1._2_2_ == 0) break;
      if (sVar5 < 1) {
        uVar3 = CONCAT22(uVar9,0x30);
      }
      else {
        uVar3 = CONCAT22(uVar9,(short)local_22[sVar6]);
        sVar6 = sVar6 + 1;
      }
      puVar11 = (undefined *)*param_2;
      *param_2 = *param_2 + 1;
      *puVar11 = (char)uVar3;
      sVar5 = sVar5 + -1;
      param_1._2_2_ = param_1._2_2_ + -1;
    }
  }
  else {
    pcVar2 = (char *)*param_2;
    *param_2 = *param_2 + 1;
    *pcVar2 = local_22[0];
    if (param_1._2_2_ != 0) {
      puVar11 = (undefined *)*param_2;
      *param_2 = *param_2 + 1;
      *puVar11 = 0x2e;
    }
    sVar5 = 1;
    while (param_1._2_2_ != 0) {
      cVar7 = local_22[sVar5];
      pcVar2 = (char *)*param_2;
      *param_2 = *param_2 + 1;
      *pcVar2 = cVar7;
      sVar5 = sVar5 + 1;
      param_1._2_2_ = param_1._2_2_ + -1;
    }
    puVar11 = (undefined *)*param_2;
    *param_2 = *param_2 + 1;
    *puVar11 = 0x45;
    sprintf((short)*param_2,0xc482);
    sVar5 = f_7706((short)*param_2);
    iVar4 = (int)sVar5;
    *param_2 = iVar4 + *param_2;
  }
  return iVar4;
}


// ---------------------------------------- f_738a @ 0000738a

short f_738a(int *param_1)

{
  undefined2 local_6;
  
  local_6 = 0;
  while (('/' < *(char *)*param_1 && (*(char *)*param_1 < ':'))) {
    local_6 = (short)*(char *)*param_1 + local_6 * 10 + -0x30;
    *param_1 = *param_1 + 1;
  }
  return local_6;
}


// ---------------------------------------- f_73de @ 000073de

int f_73de(char *param_1,undefined4 *param_2)

{
  char cVar1;
  short sVar3;
  int iVar2;
  short sVar4;
  uint uVar5;
  short unaff_D7w;
  char *pcVar6;
  char *pcVar7;
  int *piVar8;
  ushort local_1e;
  short local_1c;
  char local_15;
  char *local_14;
  char *local_10;
  char *local_c;
  char *local_8;
  
  local_8 = param_1;
  pcVar7 = (char *)*param_2;
  piVar8 = param_2 + 1;
  while (*pcVar7 != '\0') {
    for (; (*pcVar7 != '\0' && (*pcVar7 != '%')); pcVar7 = pcVar7 + 1) {
      *param_1 = *pcVar7;
      param_1 = param_1 + 1;
    }
    if (*pcVar7 == '%') {
      local_14 = pcVar7 + 1;
      local_1c = 0x100;
      local_15 = ' ';
      cVar1 = *local_14;
      if (cVar1 == '-') {
        local_14 = pcVar7 + 2;
      }
      if (*local_14 == '0') {
        local_15 = '0';
        local_14 = local_14 + 1;
      }
      sVar3 = f_738a(&local_14);
      if (*local_14 == '.') {
        local_14 = local_14 + 1;
        local_1c = f_738a(&local_14);
      }
      pcVar6 = local_14;
      if (*local_14 == 'l') {
        pcVar6 = local_14 + 1;
      }
      local_1e = (ushort)(*local_14 == 'l');
      pcVar7 = pcVar6;
      if (*pcVar6 != '\0') {
        pcVar7 = pcVar6 + 1;
        unaff_D7w = (short)*pcVar6;
      }
      local_c = param_1;
      if ((((unaff_D7w == 100) || (unaff_D7w == 0x6f)) || (unaff_D7w == 0x78)) ||
         (unaff_D7w == 0x75)) {
        if (local_1e == 0) {
          iVar2 = (int)*(short *)piVar8;
        }
        else {
          iVar2 = *piVar8;
        }
        f_7046(CONCAT22(unaff_D7w,local_1e),&param_1,iVar2);
        if (local_1e == 0) {
          sVar4 = 2;
        }
        else {
          sVar4 = 4;
        }
        piVar8 = (int *)((int)sVar4 + (int)piVar8);
      }
      else if (unaff_D7w == 99) {
        *param_1 = *(char *)((int)piVar8 + 1);
        piVar8 = (int *)((int)piVar8 + 2);
        param_1 = param_1 + 1;
      }
      else if (unaff_D7w == 0x73) {
        local_10 = (char *)*piVar8;
        piVar8 = piVar8 + 1;
        while ((local_1c != 0 && (*local_10 != '\0'))) {
          *param_1 = *local_10;
          local_1c = local_1c + -1;
          param_1 = param_1 + 1;
          local_10 = local_10 + 1;
        }
      }
      else if (((unaff_D7w == 0x65) || (unaff_D7w == 0x66)) || (unaff_D7w == 0x67)) {
        B_23d8 = *piVar8;
        B_23d4 = piVar8[1];
        f_71b2(CONCAT22(unaff_D7w,local_1c),&param_1,B_23d8,B_23d4);
        piVar8 = piVar8 + 2;
      }
      else {
        *param_1 = (char)unaff_D7w;
        param_1 = param_1 + 1;
      }
      if ((short)((short)param_1 - (short)local_c) < sVar3) {
        if (cVar1 == '-') {
          sVar3 = sVar3 - ((short)param_1 - (short)local_c);
          for (; sVar3 != 0; sVar3 = sVar3 + -1) {
            *param_1 = local_15;
            param_1 = param_1 + 1;
          }
        }
        else {
          pcVar6 = local_c + (short)(sVar3 + -1);
          uVar5 = (int)param_1 - (int)local_c;
          local_10 = pcVar6;
          while (sVar3 = (short)uVar5, sVar3 != 0) {
            *local_10 = local_c[(short)(sVar3 + -1)];
            local_10 = local_10 + -1;
            uVar5 = (uint)(ushort)(sVar3 - 1);
          }
          while ((int)local_c <= (int)local_10) {
            *local_c = local_15;
            local_c = local_c + 1;
          }
          param_1 = pcVar6 + 1;
        }
      }
    }
  }
  *param_1 = '\0';
  return (int)param_1 - (int)local_8;
}


// ---------------------------------------- sprintf @ 00007668

void sprintf(undefined4 param_1)

{
  f_73de(param_1,&stack0x00000008);
  return;
}


// ---------------------------------------- f_767e @ 0000767e

void f_767e(undefined2 param_1)

{
  f_76a2(param_1,&B_2356);
  f_67f8();
  return;
}


// ---------------------------------------- f_76a2 @ 000076a2

char f_76a2(char *param_1)

{
  while (*param_1 != '\0') {
    param_1 = param_1 + 1;
    f_67f8();
  }
  return *param_1;
}


// ---------------------------------------- strcat @ 000076cc

char * strcat(char *param_1,char *param_2)

{
  char cVar1;
  char *pcVar2;
  char *pcVar3;
  
  pcVar2 = param_1;
  do {
    pcVar3 = pcVar2;
    pcVar2 = pcVar3 + 1;
  } while (*pcVar3 != '\0');
  do {
    cVar1 = *param_2;
    *pcVar3 = cVar1;
    param_2 = param_2 + 1;
    pcVar3 = pcVar3 + 1;
  } while (cVar1 != '\0');
  return param_1;
}


// ---------------------------------------- f_7706 @ 00007706

int f_7706(char *param_1)

{
  char *pcVar1;
  
  for (pcVar1 = param_1; *pcVar1 != '\0'; pcVar1 = pcVar1 + 1) {
  }
  return (int)pcVar1 - (int)param_1;
}


// ---------------------------------------- f_7730 @ 00007730

void f_7730(char *param_1,undefined4 param_11)

{
  while (param_11._0_2_ != 0) {
    if (*param_1 == '\n') {
      gemdos(0xd);
    }
    gemdos((short)*param_1);
    param_1 = param_1 + 1;
    param_11._0_2_ = param_11._0_2_ + -1;
  }
  return;
}


// ---------------------------------------- f_777a @ 0000777a

void f_777a(char *param_1,undefined4 param_11)

{
  while (param_11._0_2_ != 0) {
    gemdos((short)*param_1);
    param_1 = param_1 + 1;
    param_11._0_2_ = param_11._0_2_ + -1;
  }
  return;
}


// ---------------------------------------- f_77a8 @ 000077a8

void f_77a8(char *param_1,undefined4 param_11)

{
  while (param_11._0_2_ != 0) {
    gemdos((short)*param_1);
    param_1 = param_1 + 1;
    param_11._0_2_ = param_11._0_2_ + -1;
  }
  return;
}


// ---------------------------------------- f_77d6 @ 000077d6
// decompile failed: 
Low-level Error: Cannot properly adjust input varnodes

// ---------------------------------------- init_tables @ 00007960

void init_tables(void)

{
  B_c = 0;
  B_172 = 0xa3;
  B_170 = 0xa3;
  B_16e = 0xa3;
  B_16c = 0xa3;
  B_16a = 0xa3;
  B_168 = 0xa3;
  B_166 = 0xa3;
  B_164 = 0xa3;
  B_162 = 0x9f;
  B_160 = 0x9b;
  B_15e = 0x97;
  B_15c = 0x93;
  B_15a = 0x8f;
  B_158 = 0x8b;
  B_156 = 0x87;
  B_154 = 0x83;
  B_152 = 0x83;
  B_150 = 0x83;
  B_14e = 0x83;
  B_14c = 0x83;
  B_14a = 0x83;
  B_148 = 0x83;
  B_146 = 0x83;
  B_178 = 0xffff;
  B_17c = 3;
  B_1c6 = 10;
  B_1c4 = 10;
  B_1c2 = 0xb;
  B_1c0 = 0xd;
  B_1be = 0xf;
  B_1bc = 0x10;
  B_1ba = 0x11;
  B_1b8 = 0x13;
  B_1b6 = 0x15;
  B_1b4 = 0x17;
  B_1b2 = 0x18;
  B_1b0 = 0x18;
  B_1ae = 0x18;
  B_1ac = 0x18;
  B_1aa = 0x18;
  B_1a8 = 0x18;
  B_1a6 = 0x18;
  B_1a4 = 0x18;
  B_1a2 = 0x18;
  B_1a0 = 0x18;
  B_19e = 0x18;
  B_19c = 0x19;
  B_19a = 0x19;
  B_49a = 1;
  B_498 = 0xffff;
  B_496 = 8;
  B_494 = 1;
  B_492 = 2;
  B_490 = 8;
  B_48e = s_alpha_nqo_00019b4a;
  B_48a = 1;
  B_488 = 0xffff;
  B_486 = 7;
  B_484 = 1;
  B_482 = 3;
  B_480 = 7;
  B_47e = s_parch_nqo_00019b54;
  B_47a = 1;
  B_478 = 0xffff;
  B_476 = 1;
  B_474 = 2;
  B_472 = 3;
  B_470 = 1;
  B_46e = s_commap_nqo_00019b5e;
  B_46a = 1;
  B_468 = 0xffff;
  B_466 = 0xe;
  B_464 = 10;
  B_462 = 0xc;
  B_460 = 0xe;
  B_45e = s_tactspr_nqo_00019b6a;
  B_45a = 1;
  B_458 = 0xffff;
  B_456 = 0xe;
  B_454 = 9;
  B_452 = 10;
  B_450 = 0xe;
  B_44e = s_tactmap_nqo_00019b76;
  B_44a = 1;
  B_448 = 0xffff;
  B_446 = 0xe;
  B_444 = 10;
  B_442 = 0xc;
  B_440 = 0xe;
  B_43e = s_menuspr_nqo_00019b82;
  B_43a = 1;
  B_438 = 0xffff;
  B_436 = 0xb;
  B_434 = 1;
  B_432 = 2;
  B_430 = 4;
  B_42e = s_faces_nqo_00019b8e;
  B_42a = 1;
  B_428 = 0xffff;
  B_426 = 0xb;
  B_424 = 1;
  B_422 = 2;
  B_420 = 4;
  B_41e = s_status_nqo_00019b98;
  B_41a = 0;
  B_418 = 0xffff;
  B_416 = 0xe;
  B_414 = 9;
  B_412 = 10;
  B_410 = 0xe;
  B_40e = s_backgrnd_nqo_00019ba4;
  B_40a = 2;
  B_408 = 0xffff;
  B_406 = 10;
  B_404 = 1;
  B_402 = 3;
  B_400 = 0xb;
  B_3fe = s_batback_nqo_00019bb2;
  B_3fa = 2;
  B_3f8 = 0xffff;
  B_3f6 = 10;
  B_3f4 = 1;
  B_3f2 = 3;
  B_3f0 = 0xb;
  B_3ee = s_batspr_nqo_00019bbe;
  B_3ea = 2;
  B_3e8 = 0xffff;
  B_3e6 = 0xc;
  B_3e4 = 0xb;
  B_3e2 = 0xd;
  B_3e0 = 0xc;
  B_3de = s_ncastle_nqo_00019bca;
  B_3da = 2;
  B_3d8 = 0xffff;
  B_3d6 = 0xc;
  B_3d4 = 0xb;
  B_3d2 = 0xd;
  B_3d0 = 0xc;
  B_3ce = s_scastle_nqo_00019bd6;
  B_3ca = 2;
  B_3c8 = 0xffff;
  B_3c6 = 3;
  B_3c4 = 0xc;
  B_3c2 = 0xb;
  B_3c0 = 3;
  B_3be = s_normlong_nqo_00019be2;
  B_3ba = 2;
  B_3b8 = 0xffff;
  B_3b6 = 9;
  B_3b4 = 0xc;
  B_3b2 = 10;
  B_3b0 = 9;
  B_3ae = s_saxlong_nqo_00019bf0;
  B_3aa = 2;
  B_3a8 = 0xffff;
  B_3a6 = 3;
  B_3a4 = 10;
  B_3a2 = 0xb;
  B_3a0 = 8;
  B_39e = s_catpult1_nqo_00019bfc;
  B_39a = 2;
  B_398 = 0xffff;
  B_396 = 3;
  B_394 = 10;
  B_392 = 0xb;
  B_390 = 8;
  B_38e = s_catpult2_nqo_00019c0a;
  B_38a = 2;
  B_388 = 0xffff;
  B_386 = 1;
  B_384 = 2;
  B_382 = 3;
  B_380 = 4;
  B_37e = s_sprites_nqo_00019c18;
  B_37a = 2;
  B_378 = 0xffff;
  B_376 = 0xc;
  B_374 = 2;
  B_372 = 3;
  B_370 = 0xc;
  B_36e = s_trump_nqo_00019c24;
  B_36a = 2;
  B_368 = 0xffff;
  B_366 = 0xc;
  B_364 = 7;
  B_362 = 4;
  B_360 = 0xd;
  B_35e = s_joustop_nqo_00019c2e;
  B_35a = 2;
  B_358 = 0xffff;
  B_356 = 0xc;
  B_354 = 7;
  B_352 = 4;
  B_350 = 0xd;
  B_34e = s_jtopspr_nqo_00019c3a;
  B_34a = 2;
  B_348 = 0xffff;
  B_346 = 7;
  B_344 = 0xe;
  B_342 = 10;
  B_340 = 7;
  B_33e = s_side_nqo_00019c46;
  B_33a = 2;
  B_338 = 0xffff;
  B_336 = 0xc;
  B_334 = 7;
  B_332 = 10;
  B_330 = 0xb;
  B_32e = s_sidespr_nqo_00019c50;
  B_32a = 2;
  B_328 = 0xffff;
  B_326 = 4;
  B_324 = 0xf;
  B_322 = 0xe;
  B_320 = 4;
  B_31e = s_gallery_nqo_00019c5c;
  B_31a = 2;
  B_318 = 0xffff;
  B_316 = 4;
  B_314 = 7;
  B_312 = 10;
  B_310 = 0xc;
  B_30e = s_gknight_nqo_00019c68;
  B_30a = 2;
  B_308 = 0xffff;
  B_306 = 0xc;
  B_304 = 1;
  B_302 = 0xe;
  B_300 = 0xc;
  B_2fe = s_tents_nqo_00019c74;
  B_2fa = 2;
  B_2f8 = 0xffff;
  B_2f6 = 0xc;
  B_2f4 = 7;
  B_2f2 = 10;
  B_2f0 = 0xb;
  B_2ee = s_charge1_nqo_00019c7e;
  B_2ea = 2;
  B_2e8 = 0xffff;
  B_2e6 = 3;
  B_2e4 = 1;
  B_2e2 = 2;
  B_2e0 = 3;
  B_2de = s_court_nqo_00019c8a;
  B_2da = 2;
  B_2d8 = 0xffff;
  B_2d6 = 3;
  B_2d4 = 1;
  B_2d2 = 2;
  B_2d0 = 3;
  B_2ce = s_interior_nqo_00019c94;
  B_2ca = 2;
  B_2c8 = 0xffff;
  B_2c6 = 0xf;
  B_2c4 = 1;
  B_2c2 = 0xc;
  B_2c0 = 2;
  B_2be = s_fshadow_nqo_00019ca2;
  B_2ba = 2;
  B_2b8 = 0xffff;
  B_2b6 = 0xf;
  B_2b4 = 1;
  B_2b2 = 0xc;
  B_2b0 = 2;
  B_2ae = s_fighters_nqo_00019cae;
  B_2aa = 2;
  B_2a8 = 0xffff;
  B_2a6 = 0xc;
  B_2a4 = 6;
  B_2a2 = 7;
  B_2a0 = 0xc;
  B_29e = s_plotters_nqo_00019cbc;
  B_29a = 1;
  B_298 = 0xffff;
  B_296 = 0;
  B_294 = 0;
  B_292 = 0;
  B_290 = 0;
  B_28e = s_title_nqo_00019cca;
  B_28a = 1;
  B_288 = 0xffff;
  B_286 = 3;
  B_284 = 0xd;
  B_282 = 1;
  B_280 = 1;
  B_27e = s_crowning_nqo_00019cd4;
  B_27a = 2;
  B_278 = 0xffff;
  B_276 = 7;
  B_274 = 6;
  B_272 = 5;
  B_270 = 1;
  B_26e = s_lcshad5_nqo_00019ce2;
  B_26a = 2;
  B_268 = 0xffff;
  B_266 = 0;
  B_264 = 0;
  B_262 = 0;
  B_260 = 0;
  B_25e = s_bdrmspr_nqo_00019cee;
  B_25a = 2;
  B_258 = 0xffff;
  B_256 = 0;
  B_254 = 0;
  B_252 = 0;
  B_250 = 0;
  B_24e = s_bedroom_nqo_00019cfa;
  B_24a = 2;
  B_248 = 0xffff;
  B_246 = 7;
  B_244 = 6;
  B_242 = 5;
  B_240 = 1;
  B_23e = s_girl1_nqo_00019d06;
  B_23a = 2;
  B_238 = 0xffff;
  B_236 = 7;
  B_234 = 6;
  B_232 = 5;
  B_230 = 1;
  B_22e = s_girl2_nqo_00019d10;
  B_22a = 2;
  B_228 = 0xffff;
  B_226 = 7;
  B_224 = 6;
  B_222 = 5;
  B_220 = 7;
  B_21e = s_roomwall_nqo_00019d1a;
  B_21a = 2;
  B_218 = 0xffff;
  B_216 = 7;
  B_214 = 6;
  B_212 = 5;
  B_210 = 1;
  B_20e = s_lcshad3_nqo_00019d28;
  B_20a = 2;
  B_208 = 0xffff;
  B_206 = 7;
  B_204 = 6;
  B_202 = 5;
  B_200 = 1;
  B_1fe = s_lcshad4_nqo_00019d34;
  B_1fa = 1;
  B_1f8 = 0xffff;
  B_1f6 = 7;
  B_1f4 = 0xe;
  B_1f2 = 1;
  B_1f0 = 4;
  B_1ee = s_names_nqo_00019d40;
  B_1ea = 0;
  B_1e8 = 0xffff;
  B_1e6 = 0;
  B_1e4 = 0;
  B_1e2 = 0;
  B_1e0 = 0;
  B_1de = &D_116e;
  B_1da = 0;
  B_1d8 = 0xffff;
  B_1d6 = 0;
  B_1d4 = 0;
  B_1d2 = 0;
  B_1d0 = 0;
  B_1ce = &D_1172;
  B_1078 = 0x1e;
  B_1076 = 1;
  B_1074 = 3;
  B_1072 = 0x2a;
  B_1070 = 0x15;
  B_106e = 0xd;
  B_106c = 0xffec;
  B_106a = 0x1e;
  B_1068 = 0x2d;
  B_1066 = 3;
  B_1064 = 0x33;
  B_1062 = 0x15;
  B_1060 = 9;
  B_105e = 0xffec;
  B_105c = 0x1e;
  B_105a = 0x62;
  B_1058 = 3;
  B_1056 = 0x37;
  B_1054 = 0x15;
  B_1052 = 9;
  B_1050 = 0xffec;
  B_104e = 0x1e;
  B_104c = 0x9b;
  B_104a = 3;
  B_1048 = 0x22;
  B_1046 = 0x16;
  B_1044 = 0;
  B_1042 = 0;
  B_1040 = 0x1e;
  B_103e = 0xbf;
  B_103c = 3;
  B_103a = 0x24;
  B_1038 = 0x16;
  B_1036 = 0xfffe;
  B_1034 = 0;
  B_1032 = 0x1e;
  B_1030 = 0xe5;
  B_102e = 3;
  B_102c = 0x2c;
  B_102a = 0x16;
  B_1028 = 0xfff6;
  B_1026 = 0;
  B_1024 = 0x1e;
  B_1022 = 0x113;
  B_1020 = 3;
  B_101e = 0x16;
  B_101c = 0x17;
  B_101a = 0xd;
  B_1018 = 0;
  B_1016 = 0x1e;
  B_1014 = 299;
  B_1012 = 3;
  B_1010 = 0x13;
  B_100e = 0x17;
  B_100c = 0x11;
  B_100a = 0;
  B_1008 = 0x1e;
  B_1006 = 1;
  B_1004 = 0x33;
  B_1002 = 0x2a;
  B_1000 = 0x15;
  B_ffe = 0xd;
  B_ffc = 0xffec;
  B_ffa = 0x1e;
  B_ff8 = 0x2d;
  B_ff6 = 0x33;
  B_ff4 = 0x33;
  B_ff2 = 0x15;
  B_ff0 = 9;
  B_fee = 0xffec;
  B_fec = 0x1e;
  B_fea = 0x62;
  B_fe8 = 0x33;
  B_fe6 = 0x37;
  B_fe4 = 0x15;
  B_fe2 = 9;
  B_fe0 = 0xffec;
  B_fde = 0x1e;
  B_fdc = 0x9b;
  B_fda = 0x33;
  B_fd8 = 0x22;
  B_fd6 = 0x16;
  B_fd4 = 0;
  B_fd2 = 0;
  B_fd0 = 0x1e;
  B_fce = 0xbf;
  B_fcc = 0x33;
  B_fca = 0x24;
  B_fc8 = 0x16;
  B_fc6 = 0xfffe;
  B_fc4 = 0;
  B_fc2 = 0x1e;
  B_fc0 = 0xe5;
  B_fbe = 0x33;
  B_fbc = 0x2c;
  B_fba = 0x16;
  B_fb8 = 0xfff6;
  B_fb6 = 0;
  B_fb4 = 0x1e;
  B_fb2 = 0x113;
  B_fb0 = 0x1c;
  B_fae = 0x16;
  B_fac = 0x17;
  B_faa = 0xd;
  B_fa8 = 0;
  B_fa6 = 0x1e;
  B_fa4 = 299;
  B_fa2 = 0x1c;
  B_fa0 = 0x13;
  B_f9e = 0x17;
  B_f9c = 0x11;
  B_f9a = 0;
  B_f98 = 0x1e;
  B_f96 = 1;
  B_f94 = 100;
  B_f92 = 0x31;
  B_f90 = 0x20;
  B_f8e = 0xd;
  B_f8c = 0xffeb;
  B_f8a = 0x1e;
  B_f88 = 1;
  B_f86 = 0x86;
  B_f84 = 0x41;
  B_f82 = 7;
  B_f80 = 9;
  B_f7e = 0xffeb;
  B_f7c = 0x1e;
  B_f7a = 3;
  B_f78 = 0x1b;
  B_f76 = 0x28;
  B_f74 = 0x13;
  B_f72 = 0x19;
  B_f70 = 0xffec;
  B_f6e = 0x1e;
  B_f6c = 0x30;
  B_f6a = 0x1c;
  B_f68 = 0x28;
  B_f66 = 0x12;
  B_f64 = 0x16;
  B_f62 = 0xffed;
  B_f60 = 0x1e;
  B_f5e = 100;
  B_f5c = 0x1d;
  B_f5a = 0x37;
  B_f58 = 0x11;
  B_f56 = 0x15;
  B_f54 = 0xffee;
  B_f52 = 0x1e;
  B_f50 = 0x9e;
  B_f4e = 0x1b;
  B_f4c = 0x1c;
  B_f4a = 0x16;
  B_f48 = 0xd;
  B_f46 = 0;
  B_f44 = 0x1e;
  B_f42 = 0xbf;
  B_f40 = 0x1b;
  B_f3e = 0x21;
  B_f3c = 0x16;
  B_f3a = 8;
  B_f38 = 0;
  B_f36 = 0x1e;
  B_f34 = 0xe5;
  B_f32 = 0x1b;
  B_f30 = 0x2c;
  B_f2e = 0x16;
  B_f2c = 0;
  B_f2a = 0;
  B_f28 = 0x1e;
  B_f26 = 0x114;
  B_f24 = 0x35;
  B_f22 = 0x18;
  B_f20 = 0x17;
  B_f1e = 0x17;
  B_f1c = 0;
  B_f1a = 0x1e;
  B_f18 = 0x12f;
  B_f16 = 0x36;
  B_f14 = 0xc;
  B_f12 = 0x16;
  B_f10 = 0x1d;
  B_f0e = 0;
  B_f0c = 0x1e;
  B_f0a = 1;
  B_f08 = 0x90;
  B_f06 = 0x38;
  B_f04 = 0x26;
  B_f02 = 0;
  B_f00 = 0xfff1;
  B_efe = 0x1e;
  B_efc = 1;
  B_efa = 0xb8;
  B_ef8 = 0x3c;
  B_ef6 = 0xb;
  B_ef4 = 0;
  B_ef2 = 0xf;
  B_ef0 = 0x1e;
  B_eee = 1;
  B_eec = 0x4c;
  B_eea = 0x2a;
  B_ee8 = 0x15;
  B_ee6 = 0xd;
  B_ee4 = 0xffeb;
  B_ee2 = 0x1e;
  B_ee0 = 0x2d;
  B_ede = 0x4c;
  B_edc = 0x33;
  B_eda = 0x15;
  B_ed8 = 9;
  B_ed6 = 0xffeb;
  B_ed4 = 0x1e;
  B_ed2 = 0x62;
  B_ed0 = 0x4c;
  B_ece = 0x37;
  B_ecc = 0x15;
  B_eca = 9;
  B_ec8 = 0xffeb;
  B_ec6 = 0x1e;
  B_ec4 = 0x9b;
  B_ec2 = 0x4b;
  B_ec0 = 0x22;
  B_ebe = 0x14;
  B_ebc = 0;
  B_eba = 0;
  B_eb8 = 0x1e;
  B_eb6 = 0xbf;
  B_eb4 = 0x4b;
  B_eb2 = 0x24;
  B_eb0 = 0x14;
  B_eae = 0xfffe;
  B_eac = 0;
  B_eaa = 0x1e;
  B_ea8 = 0xe5;
  B_ea6 = 0x4b;
  B_ea4 = 0x2c;
  B_ea2 = 0x14;
  B_ea0 = 0xfff6;
  B_e9e = 0;
  B_e9c = 0x1e;
  B_e9a = 0x7c;
  B_e98 = 100;
  B_e96 = 0x2b;
  B_e94 = 0x13;
  B_e92 = 0xfff9;
  B_e90 = 0xffec;
  B_e8e = 0x1e;
  B_e8c = 0xa9;
  B_e8a = 100;
  B_e88 = 0x2c;
  B_e86 = 0x13;
  B_e84 = 0xfff8;
  B_e82 = 0xffec;
  B_e80 = 0x1e;
  B_e7e = 0xd7;
  B_e7c = 100;
  B_e7a = 0x39;
  B_e78 = 0x13;
  B_e76 = 0xffea;
  B_e74 = 0xffed;
  B_e72 = 0x1e;
  B_e70 = 0x48;
  B_e6e = 100;
  B_e6c = 0x31;
  B_e6a = 0x13;
  B_e68 = 0xfff3;
  B_e66 = 0xffec;
  B_e64 = 0x1e;
  B_e62 = 0xc2;
  B_e60 = 0x83;
  B_e5e = 0x1a;
  B_e5c = 0x16;
  B_e5a = 2;
  B_e58 = 0;
  B_e56 = 0x1e;
  B_e54 = 0xe1;
  B_e52 = 0x83;
  B_e50 = 0x1c;
  B_e4e = 0x16;
  B_e4c = 2;
  B_e4a = 0;
  B_e48 = 0x1e;
  B_e46 = 0x101;
  B_e44 = 0x83;
  B_e42 = 0x24;
  B_e40 = 0x16;
  B_e3e = 0;
  B_e3c = 0;
  B_e3a = 0x1e;
  B_e38 = 0x128;
  B_e36 = 0x83;
  B_e34 = 0x16;
  B_e32 = 0x17;
  B_e30 = 0xe;
  B_e2e = 0;
  B_e2c = 0x1e;
  B_e2a = 0x8d;
  B_e28 = 0x83;
  B_e26 = 0x30;
  B_e24 = 0x24;
  B_e22 = 0;
  B_e20 = 0xfff1;
  B_e1e = 0x1e;
  B_e1c = 0xc0;
  B_e1a = 0x9d;
  B_e18 = 0x41;
  B_e16 = 8;
  B_e14 = 0;
  B_e12 = 0xf;
  B_e10 = 0x1d;
  B_e0e = 0;
  B_e0c = 0;
  B_e0a = 0x65;
  B_e08 = 0x28;
  B_e06 = 0xffea;
  B_e04 = 0xffc0;
  B_e02 = 0x1d;
  B_e00 = 0x71;
  B_dfe = 0;
  B_dfc = 0x56;
  B_dfa = 0x2c;
  B_df8 = 0xfff2;
  B_df6 = 0xffbf;
  B_df4 = 0x1d;
  B_df2 = 200;
  B_df0 = 0;
  B_dee = 0x46;
  B_dec = 0x2c;
  B_dea = 0xfffb;
  B_de8 = 0xffbf;
  B_de6 = 0x1d;
  B_de4 = 0x6c;
  B_de2 = 0x30;
  B_de0 = 0x5f;
  B_dde = 0x36;
  B_ddc = 0xfff0;
  B_dda = 0xffbf;
  B_dd8 = 0x1d;
  B_dd6 = 2;
  B_dd4 = 0x32;
  B_dd2 = 0x15;
  B_dd0 = 0x23;
  B_dce = 0x28;
  B_dcc = 0xffe3;
  B_dca = 0x1d;
  B_dc8 = 0x1b;
  B_dc6 = 0x32;
  B_dc4 = 0x19;
  B_dc2 = 0x23;
  B_dc0 = 0x27;
  B_dbe = 0xffe3;
  B_dbc = 0x1d;
  B_dba = 0x38;
  B_db8 = 0x32;
  B_db6 = 0x25;
  B_db4 = 0x23;
  B_db2 = 0x24;
  B_db0 = 0xffe3;
  B_dae = 0x1d;
  B_dac = 0x16;
  B_daa = 0x6d;
  B_da8 = 0x4c;
  B_da6 = 0x24;
  B_da4 = 0x22;
  B_da2 = 0xffc0;
  B_da0 = 0x1d;
  B_d9e = 0x66;
  B_d9c = 0x6d;
  B_d9a = 0x57;
  B_d98 = 0x28;
  B_d96 = 0x1d;
  B_d94 = 0xffbf;
  B_d92 = 0x1d;
  B_d90 = 0xb1;
  B_d8e = 0xa0;
  B_d8c = 0x65;
  B_d8a = 0x25;
  B_d88 = 0x18;
  B_d86 = 0xffbf;
  B_d84 = 0x1d;
  B_d82 = 0x1d;
  B_d80 = 0x99;
  B_d7e = 0x15;
  B_d7c = 0x23;
  B_d7a = 0x28;
  B_d78 = 0xffe3;
  B_d76 = 0x1d;
  B_d74 = 0x38;
  B_d72 = 0x99;
  B_d70 = 0x1d;
  B_d6e = 0x23;
  B_d6c = 0x24;
  B_d6a = 0xffe3;
  B_d68 = 0x1d;
  B_d66 = 0x57;
  B_d64 = 0x99;
  B_d62 = 0x27;
  B_d60 = 0x23;
  B_d5e = 0x1d;
  B_d5c = 0xffe3;
  B_d5a = 0x1d;
  B_d58 = 0x73;
  B_d56 = 0x32;
  B_d54 = 0x2e;
  B_d52 = 0x37;
  B_d50 = 0x8b;
  B_d4e = 0x2d;
  B_d4c = 0x1d;
  B_d4a = 0xaa;
  B_d48 = 0x57;
  B_d46 = 0xe;
  B_d44 = 0xd;
  B_d42 = 0;
  B_d40 = 0;
  B_d3e = 0x1d;
  B_d3c = 0x132;
  B_d3a = 0x89;
  B_d38 = 0xd;
  B_d36 = 0x30;
  B_d34 = 0x132;
  B_d32 = 0x8a;
  B_d30 = 0x1e;
  B_d2e = 0x43;
  B_d2c = 0x81;
  B_d2a = 0xe;
  B_d28 = 0x46;
  B_d26 = 0x131;
  B_d24 = 0x75;
  B_d22 = 0x1d;
  B_d20 = 0x126;
  B_d1e = 0x80;
  B_d1c = 0x10;
  B_d1a = 0x38;
  B_d18 = 0x130;
  B_d16 = 0x66;
  B_d14 = 0x1d;
  B_d12 = 0x116;
  B_d10 = 0x20;
  B_d0e = 0x25;
  B_d0c = 0x5f;
  B_d0a = 0x86;
  B_d08 = 0x51;
  B_d06 = 0x23;
  B_d04 = 0;
  B_d02 = 0;
  B_d00 = 0x20;
  B_cfe = 0x3e;
  B_cfc = 0;
  B_cfa = 0;
  B_cf8 = 0x23;
  B_cf6 = 0x23;
  B_cf4 = 0;
  B_cf2 = 0x26;
  B_cf0 = 0x41;
  B_cee = 0xfffb;
  B_cec = 0x3f;
  B_cea = 0x23;
  B_ce8 = 0x4b;
  B_ce6 = 0;
  B_ce4 = 0x2a;
  B_ce2 = 0x39;
  B_ce0 = 0xfff6;
  B_cde = 0x3f;
  B_cdc = 0x23;
  B_cda = 0;
  B_cd8 = 0x56;
  B_cd6 = 0x33;
  B_cd4 = 0x36;
  B_cd2 = 0xfff6;
  B_cd0 = 0x3f;
  B_cce = 0x23;
  B_ccc = 0x34;
  B_cca = 0x54;
  B_cc8 = 0x30;
  B_cc6 = 0x39;
  B_cc4 = 0xfff7;
  B_cc2 = 0x3f;
  B_cc0 = 0x23;
  B_cbe = 0x65;
  B_cbc = 0x53;
  B_cba = 0x30;
  B_cb8 = 0x38;
  B_cb6 = 0xfff5;
  B_cb4 = 0x3f;
  B_cb2 = 0x23;
  B_cb0 = 0;
  B_cae = 0x3f;
  B_cac = 0x3a;
  B_caa = 0x14;
  B_ca8 = 0xffe7;
  B_ca6 = 0x78;
  B_ca4 = 0x23;
  B_ca2 = 0x3c;
  B_ca0 = 0x3f;
  B_c9e = 0x3a;
  B_c9c = 0x13;
  B_c9a = 0xffe6;
  B_c98 = 0x79;
  B_c96 = 0x23;
  B_c94 = 0;
  B_c92 = 0x99;
  B_c90 = 0x41;
  B_c8e = 0x16;
  B_c8c = 0xffe8;
  B_c8a = 0x76;
  B_c88 = 0x23;
  B_c86 = 0x43;
  B_c84 = 0x99;
  B_c82 = 0x41;
  B_c80 = 0x13;
  B_c7e = 0xffe6;
  B_c7c = 0x79;
  B_c7a = 0x23;
  B_c78 = 0x85;
  B_c76 = 0x99;
  B_c74 = 0x40;
  B_c72 = 0x14;
  B_c70 = 0xffe5;
  B_c6e = 0x78;
  B_c6c = 0x23;
  B_c6a = 0x83;
  B_c68 = 0;
  B_c66 = 0x1a;
  B_c64 = 0x3f;
  B_c62 = 0;
  B_c60 = 0;
  B_c5e = 0x23;
  B_c5c = 0xa4;
  B_c5a = 1;
  B_c58 = 0x1f;
  B_c56 = 0x30;
  B_c54 = 0;
  B_c52 = 0x40;
  B_c50 = 0x23;
  B_c4e = 0xc9;
  B_c4c = 3;
  B_c4a = 0x21;
  B_c48 = 0x2e;
  B_c46 = 0xfffd;
  B_c44 = 0x40;
  B_c42 = 0x23;
  B_c40 = 0xf3;
  B_c3e = 2;
  B_c3c = 0x23;
  B_c3a = 0x2f;
  B_c38 = 0xfffa;
  B_c36 = 0x40;
  B_c34 = 0x23;
  B_c32 = 0x9a;
  B_c30 = 0x4d;
  B_c2e = 0x21;
  B_c2c = 0x2f;
  B_c2a = 0xfffe;
  B_c28 = 0x40;
  B_c26 = 0x23;
  B_c24 = 200;
  B_c22 = 0x4d;
  B_c20 = 0x1f;
  B_c1e = 0x2f;
  B_c1c = 0;
  B_c1a = 0x40;
  B_c18 = 0x23;
  B_c16 = 0xfc;
  B_c14 = 0x4d;
  B_c12 = 0x1f;
  B_c10 = 0x30;
  B_c0e = 0;
  B_c0c = 0x40;
  B_c0a = 0x23;
  B_c08 = 0x9f;
  B_c06 = 0x38;
  B_c04 = 0x34;
  B_c02 = 0x13;
  B_c00 = 0;
  B_bfe = 0x70;
  B_bfc = 0x23;
  B_bfa = 0xd4;
  B_bf8 = 0x36;
  B_bf6 = 0x34;
  B_bf4 = 0x14;
  B_bf2 = 0xfffe;
  B_bf0 = 0x6f;
  B_bee = 0x23;
  B_bec = 0x109;
  B_bea = 0x35;
  B_be8 = 0x36;
  B_be6 = 0x13;
  B_be4 = 0xfffa;
  B_be2 = 0x70;
  B_be0 = 0x23;
  B_bde = 0x99;
  B_bdc = 0x81;
  B_bda = 0x33;
  B_bd8 = 0x13;
  B_bd6 = 0xfffe;
  B_bd4 = 0x70;
  B_bd2 = 0x23;
  B_bd0 = 0xd5;
  B_bce = 0x83;
  B_bcc = 0x33;
  B_bca = 0x13;
  B_bc8 = 1;
  B_bc6 = 0x70;
  B_bc4 = 0x23;
  B_bc2 = 0x10d;
  B_bc0 = 0x81;
  B_bbe = 0x32;
  B_bbc = 0x12;
  B_bba = 1;
  B_bb8 = 0x71;
  B_bb6 = 0x14;
  B_bb4 = 0x9f;
  B_bb2 = 0xf;
  B_bb0 = 0x11;
  B_bae = 0xe;
  B_bac = 0xdc;
  B_baa = 0x4b;
  B_ba8 = 0x14;
  B_ba6 = 0xa0;
  B_ba4 = 0x22;
  B_ba2 = 0x11;
  B_ba0 = 0xe;
  B_b9e = 0xdf;
  B_b9c = 0x4b;
  B_b9a = 0x14;
  B_b98 = 0xa1;
  B_b96 = 0x35;
  B_b94 = 0x11;
  B_b92 = 0xe;
  B_b90 = 0xe4;
  B_b8e = 0x4b;
  B_b8c = 0x14;
  B_b8a = 0xa2;
  B_b88 = 0x46;
  B_b86 = 0x11;
  B_b84 = 0xe;
  B_b82 = 0xe5;
  B_b80 = 0x4b;
  B_b7e = 0x14;
  B_b7c = 0xa4;
  B_b7a = 0x59;
  B_b78 = 0x11;
  B_b76 = 0xe;
  B_b74 = 0xe8;
  B_b72 = 0x4b;
  B_b70 = 0x14;
  B_b6e = 0xa7;
  B_b6c = 0x6e;
  B_b6a = 0x11;
  B_b68 = 0xe;
  B_b66 = 0xeb;
  B_b64 = 0x4b;
  B_b62 = 0x14;
  B_b60 = 0xa9;
  B_b5e = 0x85;
  B_b5c = 0x11;
  B_b5a = 0xe;
  B_b58 = 0xee;
  B_b56 = 0x4b;
  B_b54 = 0x14;
  B_b52 = 0x71;
  B_b50 = 0xf;
  B_b4e = 0xb;
  B_b4c = 0xf;
  B_b4a = 0xf7;
  B_b48 = 0x4c;
  B_b46 = 0x14;
  B_b44 = 0x72;
  B_b42 = 0x28;
  B_b40 = 0xb;
  B_b3e = 0xf;
  B_b3c = 0xfb;
  B_b3a = 0x4e;
  B_b38 = 0x14;
  B_b36 = 0x74;
  B_b34 = 0x42;
  B_b32 = 7;
  B_b30 = 0xf;
  B_b2e = 0xfd;
  B_b2c = 0x51;
  B_b2a = 0x14;
  B_b28 = 0x75;
  B_b26 = 0x5c;
  B_b24 = 8;
  B_b22 = 0xf;
  B_b20 = 0xfc;
  B_b1e = 0x52;
  B_b1c = 0x14;
  B_b1a = 0x75;
  B_b18 = 0x74;
  B_b16 = 0xb;
  B_b14 = 0xf;
  B_b12 = 0xfa;
  B_b10 = 0x55;
  B_b0e = 0x14;
  B_b0c = 0x74;
  B_b0a = 0x8b;
  B_b08 = 0x10;
  B_b06 = 0xe;
  B_b04 = 0xf7;
  B_b02 = 0x58;
  B_b00 = 0x14;
  B_afe = 0x3d;
  B_afc = 0xc;
  B_afa = 0x11;
  B_af8 = 0xe;
  B_af6 = 0xf6;
  B_af4 = 0x58;
  B_af2 = 0x14;
  B_af0 = 0x3c;
  B_aee = 0x21;
  B_aec = 0x15;
  B_aea = 0xc;
  B_ae8 = 0xf0;
  B_ae6 = 0x5a;
  B_ae4 = 0x14;
  B_ae2 = 0x3a;
  B_ae0 = 0x34;
  B_ade = 0x15;
  B_adc = 0xc;
  B_ada = 0xeb;
  B_ad8 = 0x5a;
  B_ad6 = 0x14;
  B_ad4 = 0x3a;
  B_ad2 = 0x46;
  B_ad0 = 0x15;
  B_ace = 0xb;
  B_acc = 0xe5;
  B_aca = 0x59;
  B_ac8 = 0x14;
  B_ac6 = 0x3a;
  B_ac4 = 0x5a;
  B_ac2 = 0x15;
  B_ac0 = 0xb;
  B_abe = 0xdc;
  B_abc = 0x58;
  B_aba = 0x14;
  B_ab8 = 0x3a;
  B_ab6 = 0x6f;
  B_ab4 = 0x15;
  B_ab2 = 0xb;
  B_ab0 = 0xd4;
  B_aae = 0x58;
  B_aac = 0x14;
  B_aaa = 0x3a;
  B_aa8 = 0x86;
  B_aa6 = 0x15;
  B_aa4 = 0xb;
  B_aa2 = 0xca;
  B_aa0 = 0x58;
  B_a9e = 0x14;
  B_a9c = 0xd3;
  B_a9a = 0xd;
  B_a98 = 0x11;
  B_a96 = 0xe;
  B_a94 = 0x3d;
  B_a92 = 0x5f;
  B_a90 = 0x14;
  B_a8e = 0xd2;
  B_a8c = 0x22;
  B_a8a = 0x15;
  B_a88 = 0xc;
  B_a86 = 0x40;
  B_a84 = 0x61;
  B_a82 = 0x14;
  B_a80 = 0xd3;
  B_a7e = 0x35;
  B_a7c = 0x15;
  B_a7a = 0xc;
  B_a78 = 0x45;
  B_a76 = 0x61;
  B_a74 = 0x14;
  B_a72 = 0xd3;
  B_a70 = 0x47;
  B_a6e = 0x15;
  B_a6c = 0xc;
  B_a6a = 0x4b;
  B_a68 = 0x61;
  B_a66 = 0x14;
  B_a64 = 0xd4;
  B_a62 = 0x5b;
  B_a60 = 0x16;
  B_a5e = 0xb;
  B_a5c = 0x51;
  B_a5a = 0x62;
  B_a58 = 0x14;
  B_a56 = 0xd3;
  B_a54 = 0x70;
  B_a52 = 0x16;
  B_a50 = 0xb;
  B_a4e = 0x58;
  B_a4c = 0x62;
  B_a4a = 0x14;
  B_a48 = 0xd3;
  B_a46 = 0x88;
  B_a44 = 0x16;
  B_a42 = 0xb;
  B_a40 = 0x61;
  B_a3e = 0x62;
  B_a3c = 0x1a;
  B_a3a = 0;
  B_a38 = 0x26;
  B_a36 = 0x13;
  B_a34 = 0x30;
  B_a32 = 0x78;
  B_a30 = 100;
  B_a2e = 0x1a;
  B_a2c = 0x14;
  B_a2a = 0x24;
  B_a28 = 0x14;
  B_a26 = 0x32;
  B_a24 = 0x75;
  B_a22 = 0x68;
  B_a20 = 0x1a;
  B_a1e = 0x2b;
  B_a1c = 0x20;
  B_a1a = 0x14;
  B_a18 = 0x36;
  B_a16 = 0x72;
  B_a14 = 0x69;
  B_a12 = 0x1a;
  B_a10 = 0x41;
  B_a0e = 0x1e;
  B_a0c = 0x15;
  B_a0a = 0x38;
  B_a08 = 0x6f;
  B_a06 = 0x6b;
  B_a04 = 0x1a;
  B_a02 = 0x59;
  B_a00 = 0x1d;
  B_9fe = 0x15;
  B_9fc = 0x39;
  B_9fa = 0x6c;
  B_9f8 = 0x6a;
  B_9f6 = 0x1a;
  B_9f4 = 0x70;
  B_9f2 = 0x19;
  B_9f0 = 0x17;
  B_9ee = 0x3d;
  B_9ec = 0x69;
  B_9ea = 0x6c;
  B_9e8 = 0x1a;
  B_9e6 = 0x8c;
  B_9e4 = 0x15;
  B_9e2 = 0x17;
  B_9e0 = 0x41;
  B_9de = 0x66;
  B_9dc = 0x6c;
  B_9da = 0x1a;
  B_9d8 = 0xa6;
  B_9d6 = 0x13;
  B_9d4 = 0x1b;
  B_9d2 = 0x45;
  B_9d0 = 99;
  B_9ce = 0x6d;
  B_9cc = 0x1a;
  B_9ca = 0xc4;
  B_9c8 = 0x10;
  B_9c6 = 0x1a;
  B_9c4 = 0x48;
  B_9c2 = 0x60;
  B_9c0 = 0x6d;
  B_9be = 0x1a;
  B_9bc = 0xe0;
  B_9ba = 0xb;
  B_9b8 = 0x1c;
  B_9b6 = 0x4d;
  B_9b4 = 0x5d;
  B_9b2 = 0x70;
  B_9b0 = 0x1a;
  B_9ae = 0xfe;
  B_9ac = 9;
  B_9aa = 0x1c;
  B_9a8 = 0x53;
  B_9a6 = 0x5a;
  B_9a4 = 0x71;
  B_9a2 = 0x1a;
  B_9a0 = 0x11d;
  B_99e = 0xc;
  B_99c = 0x1d;
  B_99a = 0x50;
  B_998 = 0x57;
  B_996 = 0x72;
  B_994 = 0x1a;
  B_992 = 0;
  B_990 = 0x6a;
  B_98e = 0x1d;
  B_98c = 0x4c;
  B_98a = 0x54;
  B_988 = 0x73;
  B_986 = 0x1a;
  B_984 = 0x1f;
  B_982 = 99;
  B_980 = 0x1f;
  B_97e = 0x55;
  B_97c = 0x53;
  B_97a = 0x71;
  B_978 = 0x1a;
  B_976 = 0x42;
  B_974 = 99;
  B_972 = 0x23;
  B_970 = 0x55;
  B_96e = 0x50;
  B_96c = 0x72;
  B_96a = 0x1a;
  B_968 = 0x68;
  B_966 = 0x62;
  B_964 = 0x25;
  B_962 = 0x56;
  B_960 = 0x4d;
  B_95e = 0x71;
  B_95c = 0x1a;
  B_95a = 0x91;
  B_958 = 0x62;
  B_956 = 0x28;
  B_954 = 0x56;
  B_952 = 0x4a;
  B_950 = 0x70;
  B_94e = 0x1a;
  B_94c = 0xbc;
  B_94a = 0x61;
  B_948 = 0x2e;
  B_946 = 0x57;
  B_944 = 0x47;
  B_942 = 0x70;
  B_940 = 0x1a;
  B_93e = 0xee;
  B_93c = 0x61;
  B_93a = 0x2c;
  B_938 = 0x57;
  B_936 = 0x47;
  B_934 = 0x70;
  B_932 = 0x16;
  B_930 = 0;
  B_92e = 0;
  B_92c = 0x60;
  B_92a = 0x15;
  B_928 = 0x92;
  B_926 = 0x7b;
  B_924 = 0x16;
  B_922 = 0;
  B_920 = 0;
  B_91e = 0x60;
  B_91c = 0x14;
  B_91a = 0x8c;
  B_918 = 0x7c;
  B_916 = 0x16;
  B_914 = 0;
  B_912 = 0x16;
  B_910 = 0x59;
  B_90e = 0x16;
  B_90c = 0x7a;
  B_90a = 0x7a;
  B_908 = 0x16;
  B_906 = 0;
  B_904 = 0x2d;
  B_902 = 0x4c;
  B_900 = 0x20;
  B_8fe = 0x77;
  B_8fc = 0x70;
  B_8fa = 0x16;
  B_8f8 = 0;
  B_8f6 = 0x4e;
  B_8f4 = 0x4e;
  B_8f2 = 0x28;
  B_8f0 = 0x70;
  B_8ee = 0x68;
  B_8ec = 0x16;
  B_8ea = 0;
  B_8e8 = 0x77;
  B_8e6 = 0x45;
  B_8e4 = 0x22;
  B_8e2 = 0x6e;
  B_8e0 = 0x6e;
  B_8de = 0x16;
  B_8dc = 0;
  B_8da = 0x9a;
  B_8d8 = 0x50;
  B_8d6 = 0xf;
  B_8d4 = 0x69;
  B_8d2 = 0x81;
  B_8d0 = 0x16;
  B_8ce = 0;
  B_8cc = 0xaa;
  B_8ca = 0x41;
  B_8c8 = 0xe;
  B_8c6 = 99;
  B_8c4 = 0x82;
  B_8c2 = 0x16;
  B_8c0 = 0;
  B_8be = 0xaa;
  B_8bc = 0x41;
  B_8ba = 0xd;
  B_8b8 = 99;
  B_8b6 = 0x83;
  B_8b4 = 0x16;
  B_8b2 = 0;
  B_8b0 = 0;
  B_8ae = 0;
  B_8ac = 0;
  B_8aa = 0;
  B_8a8 = 0;
  B_8a6 = 0x16;
  B_8a4 = 0x68;
  B_8a2 = 0;
  B_8a0 = 0x62;
  B_89e = 0x1a;
  B_89c = 0x53;
  B_89a = 0x80;
  B_898 = 0x16;
  B_896 = 0x68;
  B_894 = 0;
  B_892 = 0x62;
  B_890 = 0x1b;
  B_88e = 0x56;
  B_88c = 0x7f;
  B_88a = 0x16;
  B_888 = 0x68;
  B_886 = 0x1c;
  B_884 = 0x58;
  B_882 = 0x1b;
  B_880 = 0x59;
  B_87e = 0x7f;
  B_87c = 0x16;
  B_87a = 0x68;
  B_878 = 0x38;
  B_876 = 0x52;
  B_874 = 0x2a;
  B_872 = 0x5c;
  B_870 = 0x70;
  B_86e = 0x16;
  B_86c = 0x68;
  B_86a = 99;
  B_868 = 0x53;
  B_866 = 0x22;
  B_864 = 0x5a;
  B_862 = 0x78;
  B_860 = 0x16;
  B_85e = 0x68;
  B_85c = 0x86;
  B_85a = 0x51;
  B_858 = 0x15;
  B_856 = 0x5d;
  B_854 = 0x85;
  B_852 = 0x16;
  B_850 = 0x68;
  B_84e = 0x9c;
  B_84c = 0x59;
  B_84a = 0x15;
  B_848 = 0x62;
  B_846 = 0x85;
  B_844 = 0x16;
  B_842 = 0xd0;
  B_840 = 0;
  B_83e = 0x5e;
  B_83c = 0x15;
  B_83a = 0x68;
  B_838 = 0x85;
  B_836 = 0x16;
  B_834 = 0xd0;
  B_832 = 0x2c;
  B_830 = 0x42;
  B_82e = 0x15;
  B_82c = 0x8b;
  B_82a = 0x85;
  B_828 = 0x16;
  B_826 = 0xd0;
  B_824 = 0x2c;
  B_822 = 0x42;
  B_820 = 0x14;
  B_81e = 0x8b;
  B_81c = 0x86;
  B_81a = 0x16;
  B_818 = 0x68;
  B_816 = 0;
  B_814 = 0x62;
  B_812 = 0x1b;
  B_810 = 0x56;
  B_80e = 0x7f;
  B_80c = 0x16;
  B_80a = 200;
  B_808 = 0x14;
  B_806 = 0x5d;
  B_804 = 0x1a;
  B_802 = 0x59;
  B_800 = 0x80;
  B_7fe = 0x16;
  B_7fc = 200;
  B_7fa = 0x61;
  B_7f8 = 0x62;
  B_7f6 = 0x18;
  B_7f4 = 0x62;
  B_7f2 = 0x82;
  B_7f0 = 0x16;
  B_7ee = 200;
  B_7ec = 0x7a;
  B_7ea = 0x66;
  B_7e8 = 0x16;
  B_7e6 = 0x6b;
  B_7e4 = 0x84;
  B_7e2 = 0x16;
  B_7e0 = 200;
  B_7de = 0x91;
  B_7dc = 0x66;
  B_7da = 0x12;
  B_7d8 = 0x76;
  B_7d6 = 0x88;
  B_7d4 = 0x16;
  B_7d2 = 200;
  B_7d0 = 0xa4;
  B_7ce = 0x58;
  B_7cc = 0xe;
  B_7ca = 0x80;
  B_7c8 = 0x8c;
  B_7c6 = 0x16;
  B_7c4 = 200;
  B_7c2 = 0xb3;
  B_7c0 = 0x58;
  B_7be = 9;
  B_7bc = 0x87;
  B_7ba = 0x91;
  B_7b8 = 0x16;
  B_7b6 = 0xdb;
  B_7b4 = 0xb3;
  B_7b2 = 0x1a;
  B_7b0 = 4;
  B_7ae = 0x9c;
  B_7ac = 0x96;
  B_7aa = 0x16;
  B_7a8 = 0;
  B_7a6 = 0;
  B_7a4 = 0;
  B_7a2 = 0;
  B_7a0 = 0;
  B_79e = 0;
  B_79c = 0xf;
  B_79a = 6;
  B_798 = 0xc;
  B_796 = 0x19;
  B_794 = 0x17;
  B_792 = 0x9b;
  B_790 = 0x8e;
  B_78e = 0xf;
  B_78c = 8;
  B_78a = 0x2d;
  B_788 = 0x17;
  B_786 = 0x22;
  B_784 = 0x9b;
  B_782 = 0x82;
  B_780 = 0xf;
  B_77e = 10;
  B_77c = 0x58;
  B_77a = 0x15;
  B_778 = 0xe;
  B_776 = 0xe0;
  B_774 = 0x9c;
  B_772 = 0xf;
  B_770 = 0x6a;
  B_76e = 0x10;
  B_76c = 0xe;
  B_76a = 0xc;
  B_768 = 0xa0;
  B_766 = 0;
  B_764 = 0xf;
  B_762 = 0x80;
  B_760 = 0x10;
  B_75e = 0xd;
  B_75c = 0xc;
  B_75a = 0xa1;
  B_758 = 0;
  B_756 = 0xf;
  B_754 = 0x95;
  B_752 = 0x11;
  B_750 = 0xc;
  B_74e = 10;
  B_74c = 0xa1;
  B_74a = 0;
  B_748 = 0xf;
  B_746 = 0xaa;
  B_744 = 0x11;
  B_742 = 0xc;
  B_740 = 9;
  B_73e = 0xa1;
  B_73c = 0;
  B_73a = 0xf;
  B_738 = 0xbd;
  B_736 = 0x11;
  B_734 = 0xb;
  B_732 = 9;
  B_730 = 0xa2;
  B_72e = 0;
  B_72c = 0xf;
  B_72a = 0xcf;
  B_728 = 0x12;
  B_726 = 10;
  B_724 = 7;
  B_722 = 0xa2;
  B_720 = 0;
  B_71e = 0xf;
  B_71c = 0xe1;
  B_71a = 0x12;
  B_718 = 9;
  B_716 = 7;
  B_714 = 0xa3;
  B_712 = 0;
  B_710 = 0xf;
  B_70e = 0xf2;
  B_70c = 0x13;
  B_70a = 8;
  B_708 = 6;
  B_706 = 0xa3;
  B_704 = 0;
  B_702 = 0xf;
  B_700 = 0x101;
  B_6fe = 0x14;
  B_6fc = 5;
  B_6fa = 5;
  B_6f8 = 0xa5;
  B_6f6 = 0;
  B_6f4 = 0xf;
  B_6f2 = 0x10b;
  B_6f0 = 0x14;
  B_6ee = 5;
  B_6ec = 4;
  B_6ea = 0xa5;
  B_6e8 = 0;
  B_6e6 = 0xf;
  B_6e4 = 0x115;
  B_6e2 = 0x14;
  B_6e0 = 4;
  B_6de = 3;
  B_6dc = 0xa5;
  B_6da = 0;
  B_6d8 = 0xf;
  B_6d6 = 0x11d;
  B_6d4 = 0x14;
  B_6d2 = 4;
  B_6d0 = 2;
  B_6ce = 0xa6;
  B_6cc = 0;
  B_6ca = 0xf;
  B_6c8 = 0x27;
  B_6c6 = 0x10;
  B_6c4 = 0x19;
  B_6c2 = 0x12;
  B_6c0 = 0x9b;
  B_6be = 0x92;
  B_6bc = 0xf;
  B_6ba = 0x29;
  B_6b8 = 0x2e;
  B_6b6 = 0x17;
  B_6b4 = 0x23;
  B_6b2 = 0x9b;
  B_6b0 = 0x83;
  B_6ae = 0xf;
  B_6ac = 0x29;
  B_6aa = 0x5b;
  B_6a8 = 0x14;
  B_6a6 = 0xb;
  B_6a4 = 0x44;
  B_6a2 = 0xb7;
  B_6a0 = 0xf;
  B_69e = 4;
  B_69c = 0x9e;
  B_69a = 0xe;
  B_698 = 9;
  B_696 = 0x9e;
  B_694 = 0;
  B_692 = 0xf;
  B_690 = 0x1f;
  B_68e = 0x9d;
  B_68c = 0xd;
  B_68a = 0xb;
  B_688 = 0x9d;
  B_686 = 0;
  B_684 = 0xf;
  B_682 = 0x3a;
  B_680 = 0x9c;
  B_67e = 9;
  B_67c = 0xc;
  B_67a = 0xa2;
  B_678 = 0;
  B_676 = 0xf;
  B_674 = 0x54;
  B_672 = 0x9b;
  B_670 = 8;
  B_66e = 10;
  B_66c = 0xa2;
  B_66a = 0;
  B_668 = 0xf;
  B_666 = 0x6e;
  B_664 = 0x9a;
  B_662 = 9;
  B_660 = 10;
  B_65e = 0xa2;
  B_65c = 0;
  B_65a = 0xf;
  B_658 = 0x83;
  B_656 = 0x99;
  B_654 = 10;
  B_652 = 9;
  B_650 = 0xa2;
  B_64e = 0;
  B_64c = 0xf;
  B_64a = 0x96;
  B_648 = 0x9c;
  B_646 = 8;
  B_644 = 6;
  B_642 = 0xa3;
  B_640 = 0;
  B_63e = 0xf;
  B_63c = 0xa5;
  B_63a = 0x9d;
  B_638 = 8;
  B_636 = 5;
  B_634 = 0xa3;
  B_632 = 0;
  B_630 = 0xf;
  B_62e = 0xb4;
  B_62c = 0x9e;
  B_62a = 6;
  B_628 = 3;
  B_626 = 0xa4;
  B_624 = 0;
  B_622 = 0xf;
  B_620 = 0xc0;
  B_61e = 0x9e;
  B_61c = 3;
  B_61a = 4;
  B_618 = 0xa6;
  B_616 = 0;
  B_614 = 0xf;
  B_612 = 0xcb;
  B_610 = 0x9f;
  B_60e = 1;
  B_60c = 2;
  B_60a = 0xa7;
  B_608 = 0;
  B_606 = 0xf;
  B_604 = 0xd4;
  B_602 = 0xa0;
  B_600 = 1;
  B_5fe = 1;
  B_5fc = 0xa7;
  B_5fa = 0;
  B_5f8 = 0xf;
  B_5f6 = 0x48;
  B_5f4 = 5;
  B_5f2 = 0x19;
  B_5f0 = 0x20;
  B_5ee = 0x9b;
  B_5ec = 0x87;
  B_5ea = 0xf;
  B_5e8 = 0x49;
  B_5e6 = 0x26;
  B_5e4 = 0x17;
  B_5e2 = 0x2a;
  B_5e0 = 0x9b;
  B_5de = 0x7b;
  B_5dc = 0xf;
  B_5da = 0x4b;
  B_5d8 = 0x54;
  B_5d6 = 0x15;
  B_5d4 = 0x14;
  B_5d2 = 0x5b;
  B_5d0 = 0xb2;
  B_5ce = 0xf;
  B_5cc = 4;
  B_5ca = 0xae;
  B_5c8 = 0xe;
  B_5c6 = 0x14;
  B_5c4 = 0x9f;
  B_5c2 = 0;
  B_5c0 = 0xf;
  B_5be = 0x1f;
  B_5bc = 0xb0;
  B_5ba = 0xd;
  B_5b8 = 0x13;
  B_5b6 = 0x9f;
  B_5b4 = 0;
  B_5b2 = 0xf;
  B_5b0 = 0x34;
  B_5ae = 0xb6;
  B_5ac = 0xf;
  B_5aa = 0xd;
  B_5a8 = 0x9a;
  B_5a6 = 0;
  B_5a4 = 0xf;
  B_5a2 = 0x4b;
  B_5a0 = 0xb6;
  B_59e = 0x11;
  B_59c = 10;
  B_59a = 0x98;
  B_598 = 0;
  B_596 = 0xf;
  B_594 = 0x68;
  B_592 = 0xb5;
  B_590 = 0xf;
  B_58e = 0xc;
  B_58c = 0x99;
  B_58a = 0;
  B_588 = 0xf;
  B_586 = 0x83;
  B_584 = 0xb4;
  B_582 = 10;
  B_580 = 0xd;
  B_57e = 0xa0;
  B_57c = 0;
  B_57a = 0xf;
  B_578 = 0x96;
  B_576 = 0xb7;
  B_574 = 8;
  B_572 = 0xd;
  B_570 = 0xa2;
  B_56e = 0;
  B_56c = 0xf;
  B_56a = 0xa5;
  B_568 = 0xb8;
  B_566 = 8;
  B_564 = 9;
  B_562 = 0xa2;
  B_560 = 0;
  B_55e = 0xf;
  B_55c = 0xb4;
  B_55a = 0xb9;
  B_558 = 5;
  B_556 = 5;
  B_554 = 0xa4;
  B_552 = 0;
  B_550 = 0xf;
  B_54e = 0xc0;
  B_54c = 0xb9;
  B_54a = 5;
  B_548 = 4;
  B_546 = 0xa4;
  B_544 = 0;
  B_542 = 0xf;
  B_540 = 0xcb;
  B_53e = 0xba;
  B_53c = 3;
  B_53a = 2;
  B_538 = 0xa5;
  B_536 = 0;
  B_534 = 0xf;
  B_532 = 0xd4;
  B_530 = 0xba;
  B_52e = 1;
  B_52c = 2;
  B_52a = 0xa6;
  B_528 = 0;
  B_526 = 0xf;
  B_524 = 0x7e;
  B_522 = 0x4c;
  B_520 = 0x16;
  B_51e = 0xc;
  B_51c = 0x9c;
  B_51a = 0x4c;
  B_518 = 0xf;
  B_516 = 0x9c;
  B_514 = 0x4c;
  B_512 = 0x16;
  B_510 = 0xf;
  B_50e = 0x9c;
  B_50c = 0x4c;
  B_50a = 0xf;
  B_508 = 0x6b;
  B_506 = 0x2b;
  B_504 = 0x16;
  B_502 = 0xe;
  B_500 = 0x9c;
  B_4fe = 0x4c;
  B_4fc = 0xf;
  B_4fa = 0x88;
  B_4f8 = 0x2b;
  B_4f6 = 0x16;
  B_4f4 = 0x12;
  B_4f2 = 0x9c;
  B_4f0 = 0x4c;
  B_4ee = 0xf;
  B_4ec = 0xa5;
  B_4ea = 0x2b;
  B_4e8 = 0x16;
  B_4e6 = 0x1c;
  B_4e4 = 0x9c;
  B_4e2 = 0x4c;
  B_4e0 = 0xf;
  B_4de = 0xc2;
  B_4dc = 0x2b;
  B_4da = 0x16;
  B_4d8 = 0x26;
  B_4d6 = 0x9c;
  B_4d4 = 0x4c;
  B_4d2 = 0xf;
  B_4d0 = 0xe0;
  B_4ce = 0x2b;
  B_4cc = 0x16;
  B_4ca = 0x27;
  B_4c8 = 0x9c;
  B_4c6 = 0x4c;
  B_4c4 = 0xf;
  B_4c2 = 0xfd;
  B_4c0 = 0x2b;
  B_4be = 0x16;
  B_4bc = 0x2b;
  B_4ba = 0x9c;
  B_4b8 = 0x4c;
  B_4b6 = 0xf;
  B_4b4 = 0xed;
  B_4b2 = 0x69;
  B_4b0 = 0x19;
  B_4ae = 10;
  B_4ac = 0x9b;
  B_4aa = 0x9a;
  B_4a8 = 0x1a;
  B_4a6 = 0x11d;
  B_4a4 = 0x65;
  B_4a2 = 0x22;
  B_4a0 = 0x61;
  B_49e = 0;
  B_49c = 0;
  B_107a = 1;
  B_107c = 0x47d;
  B_1090 = 0;
  B_1092 = 0;
  B_1094 = 0;
  B_1096 = 0;
  B_10c6 = 0;
  B_10c4 = 0;
  B_10c2 = 0xef;
  B_10c0 = 0x8f;
  B_10be = 0x28;
  B_10bc = 0x14;
  B_10ba = 0x18;
  B_10b8 = 8;
  B_10b6 = 0;
  B_10b4 = 0x90;
  B_10b2 = 0x13f;
  B_10b0 = 0x37;
  B_10ae = 0;
  B_10ac = 0x78;
  B_10aa = 0x18;
  B_10a8 = 8;
  B_10a6 = 0;
  B_10a4 = 0;
  B_10a2 = 0xef;
  B_10a0 = 0x8f;
  B_109e = 0;
  B_109c = 0;
  B_109a = 0x10;
  B_1098 = 8;
  B_10fa = 5;
  B_10f8 = 5;
  B_10f6 = 5;
  B_10f4 = 5;
  B_10f2 = 5;
  B_10f0 = 5;
  B_10ee = 5;
  B_10ec = 5;
  B_10ea = 4;
  B_10e8 = 5;
  B_10e6 = 5;
  B_10e4 = 5;
  B_10e2 = 6;
  B_10e0 = 5;
  B_10de = 5;
  B_10dc = 5;
  B_10da = 5;
  B_10d8 = 5;
  B_10d6 = 5;
  B_10d4 = 6;
  B_10d2 = 5;
  B_10d0 = 4;
  B_10ce = 6;
  B_10cc = 5;
  B_10ca = 5;
  B_10c8 = 5;
  B_112e = 5;
  B_112c = 5;
  B_112a = 4;
  B_1128 = 5;
  B_1126 = 4;
  B_1124 = 4;
  B_1122 = 5;
  B_1120 = 5;
  B_111e = 2;
  B_111c = 4;
  B_111a = 5;
  B_1118 = 3;
  B_1116 = 6;
  B_1114 = 5;
  B_1112 = 5;
  B_1110 = 5;
  B_110e = 5;
  B_110c = 5;
  B_110a = 4;
  B_1108 = 4;
  B_1106 = 5;
  B_1104 = 4;
  B_1102 = 6;
  B_1100 = 4;
  B_10fe = 4;
  B_10fc = 5;
  B_1130 = 0;
  B_1154 = 1;
  B_1328 = 0;
  B_1324 = 0xfffe;
  B_1322 = 0;
  B_131e = 0xffff;
  B_131c = 0;
  B_1318 = 0xffff;
  B_1316 = 0;
  B_1312 = 0xffff;
  B_1310 = 0;
  B_130c = 0xffff;
  B_130a = 0;
  B_1306 = 0xffff;
  B_1304 = 0;
  B_1300 = 0xffff;
  B_12fe = 0;
  B_12fa = 0xffff;
  B_12f8 = 0;
  B_12f4 = 0xffff;
  B_12f2 = 0;
  B_12ee = 0xffff;
  B_12ec = 0;
  B_12e8 = 0xffff;
  B_12e6 = 0;
  B_12e2 = 0xffff;
  B_12e0 = 0;
  B_12dc = 0xffff;
  B_12da = 0;
  B_12d6 = 0xffff;
  B_12d4 = 0;
  B_12d0 = 0xffff;
  B_12ce = 0;
  B_12ca = 0xffff;
  B_12c8 = 0;
  B_12c4 = 0xffff;
  B_12c2 = 0;
  B_12be = 0xffff;
  B_12bc = 0;
  B_12b8 = 0xffff;
  B_12b6 = 0;
  B_12b2 = 0xffff;
  B_12b0 = 0;
  B_12ac = 0xffff;
  B_12aa = 0;
  B_12a6 = 0xffff;
  B_12a4 = 0;
  B_12a0 = 0xffff;
  B_129e = 0;
  B_129a = 0xffff;
  B_1298 = 0;
  B_1294 = 0xffff;
  B_132e = 0;
  B_1330 = 0;
  B_1332 = 0;
  B_1336 = 0;
  B_1338 = 0;
  B_133a = 0;
  B_133c = 0;
  B_133e = 0;
  B_1340 = 0;
  B_1342 = 6;
  B_1346 = 0;
  B_134a = 0;
  B_134e = 0;
  B_1352 = 0;
  B_1356 = 0;
  B_142e = 0;
  B_1430 = 0;
  B_1432 = 0;
  B_1434 = 0;
  B_1438 = 0;
  B_149c = 0xffff;
  B_1536 = s_Rosalind_of_Bedford_0001c024;
  B_1532 = 0xffff;
  B_1530 = 0;
  B_152e = 0;
  B_152c = 0x25;
  B_152a = 0x532;
  B_1528 = 0x24;
  B_1526 = 0;
  B_1524 = 0x10c;
  B_1522 = 0x42;
  B_1520 = 0x33;
  B_151e = 0x2d;
  B_151c = 0x7c;
  B_151a = 4;
  B_1518 = 0x5d;
  B_1516 = 0x3f;
  B_1514 = s_Rebecca_of_York_0001c038;
  B_1510 = 0xffff;
  B_150e = 0;
  B_150c = 0;
  B_150a = 0x25;
  B_1508 = 0x532;
  B_1506 = 0x322;
  B_1504 = 9;
  B_1502 = 0x114;
  B_1500 = 0x87;
  B_14fe = 0x28;
  B_14fc = 0x33;
  B_14fa = 0x7f;
  B_14f8 = 0x45;
  B_14f6 = 0x5d;
  B_14f4 = 0x40;
  B_14f2 = s_Katharine_of_Nottingham_0001c048;
  B_14ee = 0xffff;
  B_14ec = 0;
  B_14ea = 0;
  B_14e8 = 0x26;
  B_14e6 = 0;
  B_14e4 = 0x543;
  B_14e2 = 0x12;
  B_14e0 = 0xe0;
  B_14de = 0x85;
  B_14dc = 0x2f;
  B_14da = 0x3b;
  B_14d8 = 0xdd;
  B_14d6 = 4;
  B_14d4 = 0x5d;
  B_14d2 = 0x47;
  B_14d0 = s_Anne_of_Lancashire_0001c060;
  B_14cc = 0xffff;
  B_14ca = 0;
  B_14c8 = 0;
  B_14c6 = 0x26;
  B_14c4 = 0x24;
  B_14c2 = 0x752;
  B_14c0 = 0x1b;
  B_14be = 0x10c;
  B_14bc = 4;
  B_14ba = 0x2a;
  B_14b8 = 0x2e;
  B_14b6 = 0x7f;
  B_14b4 = 0x87;
  B_14b2 = 0x5d;
  B_14b0 = 0x40;
  B_172e = 0x25;
  B_172c = 1;
  B_172a = 0;
  B_1728 = 0x77;
  B_1726 = 0x5e;
  B_1724 = 0x82;
  B_1722 = 0x14;
  B_1720 = 0x25;
  B_171e = 0x80;
  B_171c = 0;
  B_171a = 0x9f;
  B_1718 = 0x54;
  B_1716 = 0xffec;
  B_1714 = 0x5f;
  B_1712 = 0x25;
  B_1710 = 0x8b;
  B_170e = 0x55;
  B_170c = 0x2f;
  B_170a = 6;
  B_1708 = 0x1c;
  B_1706 = 0x28;
  B_1704 = 0x25;
  B_1702 = 0xbf;
  B_1700 = 0x55;
  B_16fe = 0x2f;
  B_16fc = 6;
  B_16fa = 0x1c;
  B_16f8 = 0x28;
  B_16f6 = 0x25;
  B_16f4 = 0xbf;
  B_16f2 = 0x5d;
  B_16f0 = 0x2f;
  B_16ee = 6;
  B_16ec = 0x1c;
  B_16ea = 0x28;
  B_16e8 = 0x25;
  B_16e6 = 0xf2;
  B_16e4 = 0x55;
  B_16e2 = 0x2f;
  B_16e0 = 6;
  B_16de = 0x1c;
  B_16dc = 0x28;
  B_16da = 0x25;
  B_16d8 = 0xf2;
  B_16d6 = 0x5d;
  B_16d4 = 0x2f;
  B_16d2 = 6;
  B_16d0 = 0x1c;
  B_16ce = 0x28;
  B_16cc = 0x25;
  B_16ca = 0x128;
  B_16c8 = 5;
  B_16c6 = 0x17;
  B_16c4 = 8;
  B_16c2 = 0xd;
  B_16c0 = 0x17;
  B_16be = 0x25;
  B_16bc = 0x128;
  B_16ba = 0xf;
  B_16b8 = 0x17;
  B_16b6 = 8;
  B_16b4 = 0xd;
  B_16b2 = 0x17;
  B_16b0 = 0x25;
  B_16ae = 0x19;
  B_16ac = 99;
  B_16aa = 0x74;
  B_16a8 = 100;
  B_16a6 = 0x78;
  B_16a4 = 0xf;
  B_16a2 = 0x25;
  B_16a0 = 0x98;
  B_169e = 0x74;
  B_169c = 0xa7;
  B_169a = 0x53;
  B_1698 = 0xffe8;
  B_1696 = 0x65;
  B_1694 = 0x25;
  B_1692 = 0xa1;
  B_1690 = 0x65;
  B_168e = 0x2f;
  B_168c = 6;
  B_168a = 0x1a;
  B_1688 = 0x2a;
  B_1686 = 0x25;
  B_1684 = 0xd8;
  B_1682 = 0x65;
  B_1680 = 0x2f;
  B_167e = 6;
  B_167c = 0x1a;
  B_167a = 0x2a;
  B_1678 = 0x25;
  B_1676 = 0xd8;
  B_1674 = 0x6d;
  B_1672 = 0x2f;
  B_1670 = 6;
  B_166e = 0x1a;
  B_166c = 0x2a;
  B_166a = 0x25;
  B_1668 = 0x10b;
  B_1666 = 0x65;
  B_1664 = 0x2f;
  B_1662 = 6;
  B_1660 = 0x1a;
  B_165e = 0x2a;
  B_165c = 0x25;
  B_165a = 0x10b;
  B_1658 = 0x6d;
  B_1656 = 0x2f;
  B_1654 = 6;
  B_1652 = 0x1a;
  B_1650 = 0x2a;
  B_164e = 0x25;
  B_164c = 0x128;
  B_164a = 0x51;
  B_1648 = 0x17;
  B_1646 = 8;
  B_1644 = 0xc;
  B_1642 = 0x18;
  B_1640 = 0x25;
  B_163e = 0x128;
  B_163c = 0x5b;
  B_163a = 0x17;
  B_1638 = 8;
  B_1636 = 0xc;
  B_1634 = 0x18;
  B_1632 = 0x26;
  B_1630 = 0;
  B_162e = 0;
  B_162c = 0x78;
  B_162a = 0x68;
  B_1628 = 0x74;
  B_1626 = 0x10;
  B_1624 = 0x26;
  B_1622 = 0x82;
  B_1620 = 2;
  B_161e = 0xa6;
  B_161c = 0x4e;
  B_161a = 0xffea;
  B_1618 = 0x69;
  B_1616 = 0x26;
  B_1614 = 0x10f;
  B_1612 = 0x57;
  B_1610 = 0x2f;
  B_160e = 6;
  B_160c = 0x1b;
  B_160a = 0x2a;
  B_1608 = 0x26;
  B_1606 = 0x10f;
  B_1604 = 0x5f;
  B_1602 = 0x2f;
  B_1600 = 6;
  B_15fe = 0x1b;
  B_15fc = 0x2a;
  B_15fa = 0x26;
  B_15f8 = 0x10f;
  B_15f6 = 0x67;
  B_15f4 = 0x2f;
  B_15f2 = 6;
  B_15f0 = 0x1b;
  B_15ee = 0x2a;
  B_15ec = 0x26;
  B_15ea = 0x10f;
  B_15e8 = 0x6f;
  B_15e6 = 0x2f;
  B_15e4 = 6;
  B_15e2 = 0x1b;
  B_15e0 = 0x2a;
  B_15de = 0x26;
  B_15dc = 0x10f;
  B_15da = 0x77;
  B_15d8 = 0x2f;
  B_15d6 = 6;
  B_15d4 = 0x1b;
  B_15d2 = 0x2a;
  B_15d0 = 0x26;
  B_15ce = 0xab;
  B_15cc = 0x56;
  B_15ca = 0x17;
  B_15c8 = 8;
  B_15c6 = 0xc;
  B_15c4 = 0x16;
  B_15c2 = 0x26;
  B_15c0 = 0x91;
  B_15be = 0x56;
  B_15bc = 0x17;
  B_15ba = 8;
  B_15b8 = 0xc;
  B_15b6 = 0x16;
  B_15b4 = 0x26;
  B_15b2 = 0;
  B_15b0 = 0x6a;
  B_15ae = 100;
  B_15ac = 0x5d;
  B_15aa = 0x78;
  B_15a8 = 0x17;
  B_15a6 = 0x26;
  B_15a4 = 0x6c;
  B_15a2 = 0x75;
  B_15a0 = 0x9a;
  B_159e = 0x52;
  B_159c = 0xffe4;
  B_159a = 0x5e;
  B_1598 = 0x26;
  B_1596 = 0x10f;
  B_1594 = 0xa0;
  B_1592 = 0x2f;
  B_1590 = 6;
  B_158e = 0x14;
  B_158c = 0x28;
  B_158a = 0x26;
  B_1588 = 0x10f;
  B_1586 = 0xa8;
  B_1584 = 0x2f;
  B_1582 = 6;
  B_1580 = 0x14;
  B_157e = 0x28;
  B_157c = 0x26;
  B_157a = 0x10f;
  B_1578 = 0xb0;
  B_1576 = 0x2f;
  B_1574 = 6;
  B_1572 = 0x14;
  B_1570 = 0x28;
  B_156e = 0x26;
  B_156c = 0x10f;
  B_156a = 0xb8;
  B_1568 = 0x2f;
  B_1566 = 6;
  B_1564 = 0x14;
  B_1562 = 0x28;
  B_1560 = 0x26;
  B_155e = 0x10f;
  B_155c = 0xc0;
  B_155a = 0x2f;
  B_1558 = 6;
  B_1556 = 0x14;
  B_1554 = 0x28;
  B_1552 = 0x26;
  B_1550 = 0x127;
  B_154e = 0x95;
  B_154c = 0x17;
  B_154a = 8;
  B_1548 = 0xc;
  B_1546 = 0x17;
  B_1544 = 0x26;
  B_1542 = 0x10d;
  B_1540 = 0x95;
  B_153e = 0x17;
  B_153c = 8;
  B_153a = 0xc;
  B_1538 = 0x17;
  B_17c4 = s_Wilfred_of_Ivanhoe_0001c074;
  B_17c0 = 7;
  B_17be = 8;
  B_17bc = 6;
  B_17ba = 5;
  B_17b8 = 8;
  B_17b6 = 0x84;
  B_17b4 = 0;
  B_17b2 = 0xb1;
  B_17b0 = 0;
  B_17ae = 0xdd;
  B_17ac = 0;
  B_17aa = 0x29;
  B_17a8 = 0x34;
  B_17a6 = s_Geoffrey_Longsword_0001c088;
  B_17a2 = 6;
  B_17a0 = 6;
  B_179e = 9;
  B_179c = 5;
  B_179a = 9;
  B_1798 = 0x84;
  B_1796 = 0x40;
  B_1794 = 0xb1;
  B_1792 = 0x40;
  B_1790 = 0xdd;
  B_178e = 0x40;
  B_178c = 0x2b;
  B_178a = 0x33;
  B_1788 = s_Cedric_of_Rotherwood_0001c09c;
  B_1784 = 10;
  B_1782 = 7;
  B_1780 = 4;
  B_177e = 6;
  B_177c = 7;
  B_177a = 0;
  B_1778 = 0;
  B_1776 = 0x2b;
  B_1774 = 0;
  B_1772 = 0x57;
  B_1770 = 0;
  B_176e = 0x28;
  B_176c = 0x38;
  B_176a = s_Wolfric_the_Wild_0001c0b2;
  B_1766 = 5;
  B_1764 = 10;
  B_1762 = 5;
  B_1760 = 7;
  B_175e = 7;
  B_175c = 0;
  B_175a = 0x42;
  B_1758 = 0x2b;
  B_1756 = 0x42;
  B_1754 = 0x56;
  B_1752 = 0x42;
  B_1750 = 0x28;
  B_174e = 0x30;
  B_174c = s_Robin_of_Locksley_0001c0c4;
  B_1748 = 8;
  B_1746 = 3;
  B_1744 = 10;
  B_1742 = 0xffff;
  B_1740 = 0;
  B_173e = 0x5c;
  B_173c = 9;
  B_173a = 0x2f;
  B_1738 = 9;
  B_1736 = 1;
  B_1734 = 9;
  B_1732 = 0x31;
  B_1730 = 0x3a;
  B_185a = s_Brian_de_Bois_Guilbert_0001c0d6;
  B_1856 = 8;
  B_1854 = 10;
  B_1852 = 8;
  B_1850 = 8;
  B_184e = 0xf;
  B_184c = 0x2f;
  B_184a = 0x81;
  B_1848 = 0x2f;
  B_1846 = 0x81;
  B_1844 = 0x2f;
  B_1842 = 0x81;
  B_1840 = 0x25;
  B_183e = 0x38;
  B_183c = s_Phillip_Malvoisin_0001c0ee;
  B_1838 = 7;
  B_1836 = 8;
  B_1834 = 6;
  B_1832 = 10;
  B_1830 = 0x12;
  B_182e = 1;
  B_182c = 0x82;
  B_182a = 1;
  B_1828 = 0x82;
  B_1826 = 1;
  B_1824 = 0x82;
  B_1822 = 0x28;
  B_1820 = 0x34;
  B_181e = s_Reginald_Font_deBoeuf_0001c100;
  B_181a = 5;
  B_1818 = 7;
  B_1816 = 10;
  B_1814 = 6;
  B_1812 = 0x11;
  B_1810 = 0x59;
  B_180e = 0x84;
  B_180c = 0x59;
  B_180a = 0x84;
  B_1808 = 0x59;
  B_1806 = 0x84;
  B_1804 = 0x2c;
  B_1802 = 0x2f;
  B_1800 = s_Edmund_the_Grim_0001c116;
  B_17fc = 10;
  B_17fa = 5;
  B_17f8 = 8;
  B_17f6 = 8;
  B_17f4 = 0x10;
  B_17f2 = 0xb6;
  B_17f0 = 0x82;
  B_17ee = 0xb6;
  B_17ec = 0x82;
  B_17ea = 0xb6;
  B_17e8 = 0x82;
  B_17e6 = 0x24;
  B_17e4 = 0x33;
  B_17e2 = s_Roger_Falconbridge_0001c126;
  B_17de = 8;
  B_17dc = 8;
  B_17da = 9;
  B_17d8 = 7;
  B_17d6 = 0xf;
  B_17d4 = 0x8a;
  B_17d2 = 0x81;
  B_17d0 = 0x8a;
  B_17ce = 0x81;
  B_17cc = 0x8a;
  B_17ca = 0x81;
  B_17c8 = 0x22;
  B_17c6 = 0x33;
  B_1cdc = s_Sherwood_Forest_0001c13a;
  B_1cd8 = 0xf;
  B_1cd6 = 0;
  B_1cd4 = 0;
  B_1cd2 = 0xffff;
  B_1cd0 = 0x7d;
  B_1cce = 7;
  B_1ccc = 0x19;
  B_1cca = 0xb;
  B_1cc8 = 0xc1;
  B_1cc6 = 0x2f;
  B_1cc4 = 0;
  B_1cc2 = 0;
  B_1cc0 = 0;
  B_1cbe = 0;
  B_1cbc = 0;
  B_1cba = 0;
  B_1cb8 = 0;
  B_1cb6 = 0;
  B_1cb4 = 0;
  B_1cb2 = 0;
  B_1cb0 = 0;
  B_1cae = s_Cumbria_0001c14a;
  B_1caa = 1;
  B_1ca8 = 1;
  B_1ca6 = 5;
  B_1ca4 = 3;
  B_1ca2 = 0x43;
  B_1ca0 = 3;
  B_1c9e = 0x31;
  B_1c9c = 0x1b;
  B_1c9a = 0x90;
  B_1c98 = 0xc;
  B_1c96 = 0xa9;
  B_1c94 = 0x12;
  B_1c92 = 0xb1;
  B_1c90 = 0x17;
  B_1c8e = 2;
  B_1c8c = 4;
  B_1c8a = 0;
  B_1c88 = 0;
  B_1c86 = 0;
  B_1c84 = 0;
  B_1c82 = 0;
  B_1c80 = s_Yorkshire_0001c152;
  B_1c7c = 0xffff;
  B_1c7a = 0;
  B_1c78 = 6;
  B_1c76 = 2;
  B_1c74 = 0xfc;
  B_1c72 = 7;
  B_1c70 = 0x3d;
  B_1c6e = 0x28;
  B_1c6c = 0xb6;
  B_1c6a = 0xc;
  B_1c68 = 0xd5;
  B_1c66 = 0x11;
  B_1c64 = 0xcb;
  B_1c62 = 0x20;
  B_1c60 = 1;
  B_1c5e = 4;
  B_1c5c = 5;
  B_1c5a = 6;
  B_1c58 = 0;
  B_1c56 = 0;
  B_1c54 = 0;
  B_1c52 = s_Gwynedd_0001c15c;
  B_1c4e = 0xffff;
  B_1c4c = 0;
  B_1c4a = 8;
  B_1c48 = 2;
  B_1c46 = 0x49;
  B_1c44 = 0x25;
  B_1c42 = 0x35;
  B_1c40 = 0x28;
  B_1c3e = 0x73;
  B_1c3c = 0x3c;
  B_1c3a = 0x8e;
  B_1c38 = 0x59;
  B_1c36 = 0x87;
  B_1c34 = 0x45;
  B_1c32 = 4;
  B_1c30 = 7;
  B_1c2e = 8;
  B_1c2c = 0;
  B_1c2a = 0;
  B_1c28 = 0;
  B_1c26 = 0;
  B_1c24 = s_Lancashire_0001c164;
  B_1c20 = 0xffff;
  B_1c1e = 0;
  B_1c1c = 3;
  B_1c1a = 4;
  B_1c18 = 0xd;
  B_1c16 = 3;
  B_1c14 = 0x25;
  B_1c12 = 0x29;
  B_1c10 = 0x9b;
  B_1c0e = 0x22;
  B_1c0c = 0xaa;
  B_1c0a = 0x3e;
  B_1c08 = 0xaa;
  B_1c06 = 0x2e;
  B_1c04 = 1;
  B_1c02 = 2;
  B_1c00 = 3;
  B_1bfe = 5;
  B_1bfc = 8;
  B_1bfa = 9;
  B_1bf8 = 0;
  B_1bf6 = s_Nottingham_0001c170;
  B_1bf2 = 2;
  B_1bf0 = 1;
  B_1bee = 7;
  B_1bec = 2;
  B_1bea = 0x8b;
  B_1be8 = 0x19;
  B_1be6 = 0x23;
  B_1be4 = 0x1d;
  B_1be2 = 0xbc;
  B_1be0 = 0x38;
  B_1bde = 0xc9;
  B_1bdc = 0x3a;
  B_1bda = 0xd0;
  B_1bd8 = 0x3d;
  B_1bd6 = 2;
  B_1bd4 = 4;
  B_1bd2 = 6;
  B_1bd0 = 9;
  B_1bce = 0;
  B_1bcc = 0;
  B_1bca = 0;
  B_1bc8 = s_Lincolnshire_0001c17c;
  B_1bc4 = 0xffff;
  B_1bc2 = 0;
  B_1bc0 = 6;
  B_1bbe = 3;
  B_1bbc = 0xc3;
  B_1bba = 2;
  B_1bb8 = 0x20;
  B_1bb6 = 0x2b;
  B_1bb4 = 0xd9;
  B_1bb2 = 0x2e;
  B_1bb0 = 0xe6;
  B_1bae = 0x4d;
  B_1bac = 0xe6;
  B_1baa = 0x39;
  B_1ba8 = 2;
  B_1ba6 = 5;
  B_1ba4 = 9;
  B_1ba2 = 10;
  B_1ba0 = 0xb;
  B_1b9e = 0;
  B_1b9c = 0;
  B_1b9a = s_Glamorgan_0001c18a;
  B_1b96 = 0xffff;
  B_1b94 = 0;
  B_1b92 = 8;
  B_1b90 = 1;
  B_1b8e = 2;
  B_1b8c = 0x3b;
  B_1b8a = 0x49;
  B_1b88 = 0x2d;
  B_1b86 = 0x5f;
  B_1b84 = 0x5b;
  B_1b82 = 0x77;
  B_1b80 = 0x71;
  B_1b7e = 0x86;
  B_1b7c = 0x6f;
  B_1b7a = 3;
  B_1b78 = 8;
  B_1b76 = 0xc;
  B_1b74 = 0;
  B_1b72 = 0;
  B_1b70 = 0;
  B_1b6e = 0;
  B_1b6c = s_Clwyd_0001c194;
  B_1b68 = 3;
  B_1b66 = 1;
  B_1b64 = 7;
  B_1b62 = 3;
  B_1b60 = 0x5b;
  B_1b5e = 0x5d;
  B_1b5c = 0x1a;
  B_1b5a = 0x2e;
  B_1b58 = 0x99;
  B_1b56 = 0x4b;
  B_1b54 = 0xa8;
  B_1b52 = 0x4f;
  B_1b50 = 0xa2;
  B_1b4e = 0x66;
  B_1b4c = 3;
  B_1b4a = 4;
  B_1b48 = 7;
  B_1b46 = 9;
  B_1b44 = 0xc;
  B_1b42 = 0;
  B_1b40 = 0;
  B_1b3e = s_Leicester_0001c19a;
  B_1b3a = 0xffff;
  B_1b38 = 0;
  B_1b36 = 5;
  B_1b34 = 2;
  B_1b32 = 0xd2;
  B_1b30 = 0x36;
  B_1b2e = 0x30;
  B_1b2c = 0x32;
  B_1b2a = 0xaf;
  B_1b28 = 0x41;
  B_1b26 = 0xb8;
  B_1b24 = 0x4f;
  B_1b22 = 0xc1;
  B_1b20 = 0x59;
  B_1b1e = 4;
  B_1b1c = 5;
  B_1b1a = 6;
  B_1b18 = 8;
  B_1b16 = 10;
  B_1b14 = 0xc;
  B_1b12 = 0xd;
  B_1b10 = s_Cambridge_0001c1a4;
  B_1b0c = 0xffff;
  B_1b0a = 0;
  B_1b08 = 3;
  B_1b06 = 5;
  B_1b04 = 0x112;
  B_1b02 = 0x69;
  B_1b00 = 0x24;
  B_1afe = 0x25;
  B_1afc = 0xdd;
  B_1afa = 0x55;
  B_1af8 = 0xf5;
  B_1af6 = 0x68;
  B_1af4 = 0xe5;
  B_1af2 = 0x5e;
  B_1af0 = 6;
  B_1aee = 9;
  B_1aec = 0xb;
  B_1aea = 0xd;
  B_1ae8 = 0xe;
  B_1ae6 = 0;
  B_1ae4 = 0;
  B_1ae2 = s_Norfolk_0001c1ae;
  B_1ade = 4;
  B_1adc = 1;
  B_1ada = 5;
  B_1ad8 = 6;
  B_1ad6 = 0x114;
  B_1ad4 = 0x37;
  B_1ad2 = 0x28;
  B_1ad0 = 0x2a;
  B_1ace = 0xf8;
  B_1acc = 0x4b;
  B_1aca = 0;
  B_1ac8 = 0;
  B_1ac6 = 0x108;
  B_1ac4 = 0x62;
  B_1ac2 = 6;
  B_1ac0 = 10;
  B_1abe = 0xe;
  B_1abc = 0;
  B_1aba = 0;
  B_1ab8 = 0;
  B_1ab6 = 0;
  B_1ab4 = s_Gloucester_0001c1b6;
  B_1ab0 = 0xffff;
  B_1aae = 0;
  B_1aac = 6;
  B_1aaa = 7;
  B_1aa8 = 0x80;
  B_1aa6 = 0x61;
  B_1aa4 = 0x1a;
  B_1aa2 = 0x28;
  B_1aa0 = 0xa8;
  B_1a9e = 0x62;
  B_1a9c = 0xb4;
  B_1a9a = 0x69;
  B_1a98 = 0xb0;
  B_1a96 = 0x74;
  B_1a94 = 7;
  B_1a92 = 8;
  B_1a90 = 9;
  B_1a8e = 0xd;
  B_1a8c = 0x10;
  B_1a8a = 0x11;
  B_1a88 = 0;
  B_1a86 = s_Buckingham_0001c1c2;
  B_1a82 = 5;
  B_1a80 = 1;
  B_1a7e = 2;
  B_1a7c = 8;
  B_1a7a = 0xb0;
  B_1a78 = 0x60;
  B_1a76 = 0x23;
  B_1a74 = 0x26;
  B_1a72 = 0xc1;
  B_1a70 = 0x61;
  B_1a6e = 0;
  B_1a6c = 0;
  B_1a6a = 200;
  B_1a68 = 0x72;
  B_1a66 = 9;
  B_1a64 = 10;
  B_1a62 = 0xc;
  B_1a60 = 0xe;
  B_1a5e = 0x11;
  B_1a5c = 0;
  B_1a5a = 0;
  B_1a58 = s_Essex_0001c1ce;
  B_1a54 = 0xffff;
  B_1a52 = 0;
  B_1a50 = 4;
  B_1a4e = 6;
  B_1a4c = 200;
  B_1a4a = 0x8b;
  B_1a48 = 0x36;
  B_1a46 = 0x1b;
  B_1a44 = 0xdd;
  B_1a42 = 0x70;
  B_1a40 = 0xea;
  B_1a3e = 0x80;
  B_1a3c = 0xf5;
  B_1a3a = 0x77;
  B_1a38 = 10;
  B_1a36 = 0xb;
  B_1a34 = 0xd;
  B_1a32 = 0x11;
  B_1a30 = 0x12;
  B_1a2e = 0;
  B_1a2c = 0;
  B_1a2a = s_Cornwall_0001c1d4;
  B_1a26 = 6;
  B_1a24 = 1;
  B_1a22 = 6;
  B_1a20 = 8;
  B_1a1e = 9;
  B_1a1c = 0x7b;
  B_1a1a = 0x4e;
  B_1a18 = 0x25;
  B_1a16 = 0x52;
  B_1a14 = 0x95;
  B_1a12 = 0;
  B_1a10 = 0;
  B_1a0e = 0x7e;
  B_1a0c = 0x9c;
  B_1a0a = 0x10;
  B_1a08 = 0;
  B_1a06 = 0;
  B_1a04 = 0;
  B_1a02 = 0;
  B_1a00 = 0;
  B_19fe = 0;
  B_19fc = s_Dorset_0001c1de;
  B_19f8 = 0xffff;
  B_19f6 = 0;
  B_19f4 = 3;
  B_19f2 = 4;
  B_19f0 = 0x44;
  B_19ee = 0x9b;
  B_19ec = 0x3b;
  B_19ea = 0x2c;
  B_19e8 = 0x8e;
  B_19e6 = 0x82;
  B_19e4 = 0xbc;
  B_19e2 = 0x89;
  B_19e0 = 0xa5;
  B_19de = 0x95;
  B_19dc = 0xc;
  B_19da = 0xf;
  B_19d8 = 0x11;
  B_19d6 = 0;
  B_19d4 = 0;
  B_19d2 = 0;
  B_19d0 = 0;
  B_19ce = s_Hampshire_0001c1e6;
  B_19ca = 0xffff;
  B_19c8 = 0;
  B_19c6 = 4;
  B_19c4 = 3;
  B_19c2 = 0x85;
  B_19c0 = 0x9c;
  B_19be = 0x39;
  B_19bc = 0x29;
  B_19ba = 0xbd;
  B_19b8 = 0x7f;
  B_19b6 = 0xe2;
  B_19b4 = 0x8f;
  B_19b2 = 0xcd;
  B_19b0 = 0x8d;
  B_19ae = 0xc;
  B_19ac = 0xd;
  B_19aa = 0xe;
  B_19a8 = 0x10;
  B_19a6 = 0x12;
  B_19a4 = 0;
  B_19a2 = 0;
  B_19a0 = s_Sussex_0001c1f0;
  B_199c = 0xffff;
  B_199a = 0;
  B_1998 = 4;
  B_1996 = 7;
  B_1994 = 0xf8;
  B_1992 = 0x9c;
  B_1990 = 0x42;
  B_198e = 0x1c;
  B_198c = 0xd8;
  B_198a = 0x8a;
  B_1988 = 0xee;
  B_1986 = 0x9a;
  B_1984 = 0xfb;
  B_1982 = 0x90;
  B_1980 = 0xe;
  B_197e = 0x11;
  B_197c = 0;
  B_197a = 0;
  B_1978 = 0;
  B_1976 = 0;
  B_1974 = 0;
  B_1cea = 0xf;
  B_1ce8 = 1;
  B_1ce6 = 3;
  B_1ce4 = 5;
  B_1ce2 = 4;
  B_1ce0 = 6;
  B_1cde = 7;
  B_1cf8 = 0;
  B_1d18 = 0;
  B_1d28 = 0;
  B_236a = 0;
  B_2366 = 0;
  B_2364 = 0;
  B_2360 = 9;
  B_235e = 0x8300;
  B_235c = 0;
  B_2358 = 0;
  B_2356 = 0;
  B_2352 = 0;
  B_2350 = 0;
  B_234c = 0x102;
  B_234a = 0x8300;
  B_2348 = 0;
  B_2344 = 0x200;
  B_2342 = 0;
  B_233e = 0;
  B_233c = 0;
  B_2338 = 0x102;
  B_2336 = 0x8300;
  B_2334 = 0;
  B_2330 = 0x200;
  B_236c = 0x200;
  B_23be = D_3878;
  B_23ba = D_387c;
  B_23c2 = D_3880;
  B_23ca = D_3884;
  B_23c6 = D_3888;
  B_23cc = 7;
  B_23f4 = 0x2a;
  B_23f0 = 0x1bc;
  B_23ec = 0x1b6;
  B_23e8 = 0x1c8;
  B_23e4 = 0x1da;
  B_23e0 = 0x108;
  B_23dc = 0x48;
  return;
}


// ---------------------------------------- f_a93e @ 0000a93e

undefined2 f_a93e(void)

{
  undefined2 uVar1;
  ushort uVar2;
  undefined2 local_6;
  
  music_stop();
  local_6 = 0;
  if (B_c == 0) {
    f_e69c();
  }
  B_c = 0;
  uVar1 = pic_slot();
  uVar2 = pic_slot();
  f_47e2((uint)uVar2 << 0x10,0x86,0x41,0x86);
  f_48d0(CONCAT22(uVar1,uVar2),0x85,0x41,0x86);
  wait_release();
  pointer_show();
  f_5f12(6);
  while ((B_1432 == 0 || (local_6 == 0))) {
    local_6 = f_5f62(0x8e,0xc0,5);
  }
  pointer_hide();
  f_123ee();
  f_47e2(uVar2,0x86,0x41,0x86);
  slot_forget();
  slot_forget();
  if (local_6 == 1) {
    uVar1 = 1;
  }
  else if (local_6 == 2) {
    uVar1 = 2;
  }
  else if (local_6 == 3) {
    uVar1 = 3;
  }
  else if (local_6 == 4) {
    uVar1 = 4;
  }
  else if (local_6 == 5) {
    uVar1 = 8;
  }
  else if (local_6 == 6) {
    uVar1 = 7;
  }
  else {
    uVar1 = 7;
  }
  return uVar1;
}


// ---------------------------------------- f_aaf4 @ 0000aaf4

short f_aaf4(undefined4 param_11)

{
  bool bVar1;
  short local_6;
  
  bVar1 = true;
  B_c = 0;
  if (param_11._0_2_ == 1) {
    local_6 = f_14a86();
  }
  else if (param_11._0_2_ == 2) {
    local_6 = f_3054();
    bVar1 = false;
  }
  else if (param_11._0_2_ == 3) {
    local_6 = f_afc4();
    bVar1 = false;
  }
  else if (param_11._0_2_ == 4) {
    local_6 = f_da6e();
    B_c = 1;
  }
  else if (param_11._0_2_ == 8) {
    local_6 = f_3472();
    B_c = 1;
  }
  else {
    local_6 = 1;
  }
  if ((local_6 == 0) && (bVar1)) {
    B_c = 1;
  }
  return local_6;
}


// ---------------------------------------- f_abdc @ 0000abdc

undefined4 f_abdc(undefined4 param_11)

{
  sprintf((short)B_176,0x8bdc /* D_0 "%d " */);
  if ((param_11._0_2_ < 2) && (0 < param_11._0_2_)) {
    strcat((short)B_176,0x8bf0 /* D_14 "piece of gold" */);
  }
  else {
    strcat((short)B_176,0x8be0 /* D_4 "pieces of gold" */);
  }
  return B_176;
}


// ---------------------------------------- f_ac34 @ 0000ac34

undefined4 f_ac34(undefined4 param_11)

{
  sprintf((short)B_176,0x8bfe /* D_22 "%d " */);
  if ((param_11._0_2_ < 2) && (0 < param_11._0_2_)) {
    strcat((short)B_176,0x8c06 /* D_2a "man" */);
  }
  else {
    strcat((short)B_176,0x8c02 /* D_26 "men" */);
  }
  return B_176;
}


// ---------------------------------------- f_ac8c @ 0000ac8c

short f_ac8c(void)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 local_6;
  
  local_6 = 0;
  uVar1 = pic_slot();
  uVar2 = pic_slot();
  show_picture(uVar2);
  f_48d0(CONCAT22(uVar1,uVar2),0x53,0x2e,0x53);
  wait_release();
  pointer_show();
  f_5f12(2);
  while ((B_1432 == 0 || (local_6 == 0))) {
    local_6 = f_5f62(0x5b,0x7e,5);
  }
  pointer_hide();
  f_123ee();
  slot_forget();
  slot_forget();
  return local_6;
}


// ---------------------------------------- f_ad58 @ 0000ad58

undefined2 f_ad58(void)

{
  short sVar1;
  short sVar2;
  
  sVar2 = *(short *)((int)&B_1530 + (int)(short)(B_178 * 0x22));
  if (B_178 == -1) {
    return 0;
  }
  sVar1 = f_5b92();
  if (sVar1 == 0) {
    music_stop();
    sprintf(B_1352,s_Saxon_Lady__s_has_been_kidnapped_00018c0a,
                       (short)*(undefined4 *)
                               ((int)&B_1536 + (int)(short)(B_178 * 0x22)),
                       (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(sVar2 * 0x2e)));
    text_page();
    sVar2 = f_ac8c();
    if (sVar2 == 3) {
      f_d550();
    }
    else if (sVar2 != 1) {
      f_1522c(0xfffe);
      f_ae70();
      B_178 = 0xffff;
      return 0;
    }
    f_aec4();
    B_178 = 0xffff;
    return 1;
  }
  f_57c8();
  return 0;
}


// ---------------------------------------- f_ae70 @ 0000ae70

void f_ae70(undefined4 param_11)

{
  f_b408(*(undefined2 *)((int)&B_1532 + (int)(short)(param_11._0_2_ * 0x22)));
  f_b2bc(*(undefined2 *)((int)&B_1532 + (int)(short)(param_11._0_2_ * 0x22)));
  return;
}


// ---------------------------------------- f_aec4 @ 0000aec4

void f_aec4(void)

{
  B_17a = 1;
  f_b014();
  return;
}


// ---------------------------------------- f_aedc @ 0000aedc

undefined4 f_aedc(undefined4 param_11)

{
  short sVar1;
  short local_6;
  
  sVar1 = *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28));
  if (sVar1 < 0x14) {
    if ((sVar1 < 0x14) && (0xf < sVar1)) {
      local_6 = 0xf;
    }
    else if (*(short *)(&B_4a + (short)(param_11._0_2_ * 10)) < 1) {
      if (sVar1 < 0x10) {
        local_6 = sVar1;
      }
    }
    else {
      *(short *)(&B_4a + (short)(param_11._0_2_ * 10)) =
           *(short *)(&B_4a + (short)(param_11._0_2_ * 10)) + -1;
      if (param_11._0_2_ == B_1cf6) {
        sprintf((short)B_1352,0x8c44 /* D_68 "You must liquidate a catapult for 15 gold." */);
        text_page();
      }
      local_6 = 0xf;
    }
  }
  else {
    local_6 = (short)(sVar1 * 4) / 5;
  }
  *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) =
       *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) - local_6;
  if (local_6 == 0) {
    local_6 = 2;
  }
  return CONCAT22((short)((uint)(param_11._0_2_ * 0x28) >> 0x10),local_6);
}


// ---------------------------------------- f_afc4 @ 0000afc4

bool f_afc4(void)

{
  short sVar1;
  
  sVar1 = f_d168();
  if (sVar1 != -1) {
    f_b014();
  }
  else {
    sprintf((short)B_1352,0x8c70 /* D_94 "Raid aborted." */);
    text_page();
  }
  return sVar1 != -1;
}


// ---------------------------------------- f_b014 @ 0000b014

void f_b014(undefined4 param_11)

{
  short sVar1;
  short sVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  short local_6;
  
  sVar1 = *(short *)((int)&B_1cd8 + (int)(short)(param_11._0_2_ * 0x2e));
  if (B_17a == 0) {
    local_6 = -1;
  }
  else {
    local_6 = f_5782();
  }
  f_12396();
  f_124cc();
  sprintf((short)B_1352,0x8c7e /* D_a2 "- THE RAID -\n\nGathering your best swordsmen, y" */,
                     (short)*(undefined4 *)(&B_1972 + (short)(sVar1 * 0x28)));
  text_page();
  f_54d8(B_1cf6);
  sVar2 = local_6;
  f_b5e0(sVar1);
  sVar2 = f_b4bc(sVar2);
  if (sVar2 == 3) {
    f_c478(local_6);
    sVar2 = f_b4bc();
    if (sVar2 == 3) {
      if (local_6 == -1) {
        B_17c = B_17c + -2;
        uVar3 = f_d2fa(sVar1);
        uVar4 = (undefined2)*(undefined4 *)(&B_1972 + (short)(sVar1 * 0x28));
        uVar3 = f_abdc((short)((uint)*(undefined4 *)(&B_1972 + (short)(sVar1 * 0x28)) >>
                                    0x10),uVar3);
        sprintf(B_1352,0x9016 /* D_43a "- THE ENEMY'S GOLD -\n\nSlowly advancing into th" */,uVar3,uVar4);
        strcat((short)B_1352,0x90f4 /* D_518 "'s treasure and fight your way through the castl" */);
        f_132ca();
      }
      else {
        B_17c = B_107a + 8;
        sVar2 = *(short *)((int)&B_1532 + (int)(short)(local_6 * 0x22));
        if (*(short *)(&B_196e + (short)(B_1cf6 * 0x28)) == -1) {
          f_1409a();
          f_56f6(B_1cf6);
          f_5b48(B_1cf6);
          sprintf(B_1352,0x8d28 /* D_14c "- THE WEDDING -\n\nYour marriage to the fair Lad" */,
                             (short)*(undefined4 *)
                                     ((int)&B_1536 + (int)(short)(local_6 * 0x22)),
                             (short)*(undefined4 *)(&B_1972 + (short)(sVar2 * 0x28)));
          strcat((short)B_1352,0x8dae /* D_1d2 "You return to battle with renewed strength and d" */);
          strcat((short)B_1352,0x8dec /* D_210 " for you have found a power in love as mighty as" */);
        }
        else if (local_6 == *(short *)(&B_196e + (short)(B_1cf6 * 0x28))) {
          sprintf(B_1352,0x8e48 /* D_26c "- REUNION -\n\nYour sword exacts payment in full" */,
                             (short)*(undefined4 *)(&B_1972 + (short)(sVar1 * 0x28)),
                             (short)*(undefined4 *)
                                     ((int)&B_1536 + (int)(short)(local_6 * 0x22)));
          strcat((short)B_1352,0x8ec0 /* D_2e4 "captor.  The reunion is sweet, but you must not " */);
          f_57c8();
        }
        else {
          sprintf(B_1352,0x8f3c /* D_360 "- THE RESCUE -\n\nSir %s has paid dearly for thi" */,
                             (short)*(undefined4 *)(&B_1972 + (short)(sVar1 * 0x28)),
                             (short)*(undefined4 *)
                                     ((int)&B_1536 + (int)(short)(local_6 * 0x22)));
          strcat((short)B_1352,0x8fa4 /* D_3c8 "chamber.  Assuring her of your friendship, you e" */);
          f_57c8();
          f_b344(sVar2);
        }
        f_132ca();
        music_stop();
        B_17a = 0;
      }
      f_33e6();
    }
  }
  return;
}


// ---------------------------------------- f_b2bc @ 0000b2bc

void f_b2bc(undefined4 param_1)

{
  f_57c8();
  if (param_1._2_2_ == B_1cf6) {
    sprintf(B_1352,0x9172 /* D_596 "Your fair Lady %s is returned to you safely." */,
                       (short)*(undefined4 *)
                               ((int)&B_1536 + (int)(short)(param_1._0_2_ * 0x22)));
  }
  else {
    sprintf(B_1352,s_Saxon_Lady__s_is_returned_to_her_000191a0,
                       (short)*(undefined4 *)
                               ((int)&B_1536 + (int)(short)(param_1._0_2_ * 0x22)),
                       (short)*(undefined4 *)
                               (&B_1972 +
                               (short)(*(short *)((int)&B_1532 +
                                                 (int)(short)(param_1._0_2_ * 0x22)) * 0x28)));
  }
  text_page();
  return;
}


// ---------------------------------------- f_b344 @ 0000b344

short f_b344(short param_1)

{
  short sVar1;
  
  text_page();
  f_54d8(B_1cf6);
  sVar1 = f_e47a();
  if (sVar1 == 0) {
    f_12482();
    sprintf((short)B_1352,0x9220 /* D_644 "News of your daring rescue spreads throughout th" */);
    f_1522c(3);
  }
  else {
    *(undefined2 *)((int)&B_1cd8 + (int)(short)(sVar1 * 0x2e)) = B_1cf6;
    sprintf(B_1352,0x91d4 /* D_5f8 "In gratitude for his ward's return,  Sir %s give" */,
                       (short)*(undefined4 *)(&B_1972 + (short)(param_1 * 0x28)),
                       (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(sVar1 * 0x2e)));
  }
  text_page();
  if (sVar1 != 0) {
    sVar1 = f_12538(B_1cf6);
  }
  return sVar1;
}


// ---------------------------------------- f_b408 @ 0000b408

void f_b408(undefined4 param_1)

{
  short sVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  
  sVar1 = f_aedc();
  *(short *)(&B_195e + (short)(param_1._0_2_ * 0x28)) =
       sVar1 + *(short *)(&B_195e + (short)(param_1._0_2_ * 0x28));
  if (B_1cf6 == param_1._0_2_) {
    uVar3 = (undefined2)*(undefined4 *)(&B_1972 + (short)(param_1._2_2_ * 0x28));
    uVar2 = f_abdc((short)((uint)*(undefined4 *)
                                        (&B_1972 + (short)(param_1._2_2_ * 0x28)) >> 0x10));
    sprintf(B_1352,0x92b0 /* D_6d4 "You have ransomed %s from Sir %s for the return " */,uVar2,uVar3);
    text_page();
  }
  else if (B_1cf6 == param_1._2_2_) {
    uVar2 = f_abdc();
    sprintf(B_1352,0x92ee /* D_712 "Sir %s has ransomed %s from you for the return o" */,
                       (short)*(undefined4 *)(&B_1972 + (short)(param_1._0_2_ * 0x28)),uVar2);
    text_page();
  }
  return;
}


// ---------------------------------------- f_b4bc @ 0000b4bc

short f_b4bc(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  char *local_a;
  
  if (param_1._0_2_ == 1) {
    f_aedc();
    uVar1 = f_abdc();
    sprintf(B_1352,s___CAPTURED___You_fight_to_the_be_0001932c,
                       (short)*(undefined4 *)(&B_1972 + (short)(param_2._0_2_ * 0x28)),uVar1);
    strcat((short)B_1352,0x93ea /* D_80e ".  You wearily begin the long journey home, some" */);
    f_132ca();
    if ((B_17a != 0) && (param_1._2_2_ != -1)) {
      f_ae70();
    }
  }
  else if (param_1._0_2_ == 2) {
    sprintf((short)B_1352,0x9438 /* D_85c "- THE RETREAT -\n\nYou flee like a cowardly cur," */);
    if ((B_17a != 0) && (param_1._2_2_ != -1)) {
      for (local_a = B_1352; *local_a != '\0'; local_a = local_a + 1) {
      }
      sprintf((short)local_a,0x94fa /* D_91e "The taste of defeat is bitter.  This is not the " */);
      f_ae70();
    }
    f_132ca();
  }
  return param_1._0_2_;
}


// ---------------------------------------- f_b5e0 @ 0000b5e0

/* WARNING: Heritage AFTER dead removal. Example location: s0xffffffc6 : 0x0000be4a */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

undefined4 f_b5e0(void)

{
  undefined2 extraout_D0u;
  short sVar2;
  undefined4 uVar1;
  short *psVar3;
  bool bVar4;
  undefined4 auStackY_8096 [9];
  short asStackY_8070 [46];
  short asStackY_8014 [16311];
  undefined4 local_96 [2];
  short local_8e;
  short local_8c;
  short local_8a;
  ushort local_88;
  short local_86;
  short local_84;
  short local_82;
  short local_80;
  ushort local_7e;
  short local_7a;
  short local_78;
  short local_76;
  short local_74;
  short local_72;
  short asStack_70 [42];
  short local_1c;
  undefined2 local_1a;
  ushort local_18;
  undefined2 local_16;
  short local_14 [6];
  undefined4 local_8;
  
  B_1408 = 0;
  f_33e6();
  local_16 = pic_slot();
  local_14[0] = pic_slot();
  show_picture();
  local_96[0] = *(undefined4 *)((int)&B_1328 + (int)(short)(local_14[0] * 6));
  local_14[1] = copy_slot();
  local_96[1] = *(undefined4 *)((int)&B_1328 + (int)(short)(local_14[1] * 6));
  local_8 = B_1328;
  sVar2 = xbios();
  f_6d84(100);
  B_184 = sVar2 + 100;
  local_74 = 0;
  local_72 = 0;
  asStack_70[0x28] = 0;
  asStack_70[0x27] = 0;
  local_1c = 0;
  local_1a = 0;
  local_76 = 0x78;
  B_188 = 0x78;
  local_8a = 0;
  B_17e = 0;
  local_7e = 0;
  local_8c = 0;
  local_88 = 0;
  local_78 = *(short *)(&B_1962 + (short)(B_1cf6 * 0x28)) / 2 + 1;
  sVar2 = xbios();
  f_6d84(4);
  local_8e = sVar2 + 2;
  bVar4 = B_1ca != 1;
  if (bVar4) {
    local_86 = 8;
    asStack_70[0x25] = 8;
    local_82 = 0xb;
    asStack_70[0x22] = 0xb;
    local_84 = 10;
    local_80 = 0xd;
  }
  else {
    local_78 = local_78 + 2;
    B_1ca = 0;
    local_86 = 0;
    asStack_70[0x25] = 0;
    local_82 = 3;
    asStack_70[0x22] = 3;
    local_84 = 2;
    local_80 = 5;
  }
  B_186 = (ushort)!bVar4;
  asStack_70[0x24] = 0x12;
  asStack_70[0x21] = 0x15;
  asStack_70[0x12] = 0xa3;
  asStack_70[0x18] = 0x3c;
  asStack_70[3] = 0x10e;
  asStack_70[0x13] = 0xa1;
  asStack_70[0x19] = 0x1e;
  asStack_70[4] = 0x118;
  asStack_70[0x10] = 0x22;
  asStack_70[0xf] = 0x22;
  asStack_70[0xd] = 0x26;
  asStack_70[0xc] = 0x26;
  asStack_70[6] = 1;
  asStack_70[9] = 1;
  asStack_70[0x1b] = 1;
  asStack_70[0x1e] = 1;
  asStack_70[7] = 1;
  asStack_70[10] = 1;
  asStack_70[0x1c] = 1;
  asStack_70[0x1f] = 1;
  f_5cac(0x38,(short)local_8,(short)local_96[0]);
  local_18 = 1;
  while (((asStack_70[0x18] < 0x122 && (local_74 == 0)) && (0 < asStack_70[0x18]))) {
    f_5d26(0x38,(short)local_8,
                       (short)*(undefined4 *)((int)local_96 + (int)(short)(local_18 << 2)));
    for (local_14[2] = 1; (ushort)local_14[2] < 0x8000; local_14[2] = local_14[2] - 1) {
      *(undefined2 *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x2a) =
           *(undefined2 *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x30);
      if (local_14[2] == 0) {
        if (local_74 == 0) {
          if (asStack_70[0x18] < B_142e) {
            asStack_70[0x18] = asStack_70[0x18] + 1;
          }
          else if (B_142e < asStack_70[0x18]) {
            asStack_70[0x18] = asStack_70[0x18] + -1;
          }
        }
        else if ((local_74 == 0) && (10 < asStack_70[0x18])) {
          asStack_70[0x18] = asStack_70[0x18] + -1;
        }
      }
      else {
        local_1c = local_1c + 1;
        if ((local_1c == 6) && (asStack_70[0x19] < 0x50)) {
          asStack_70[0x19] = asStack_70[0x19] + 1;
          local_1c = 0;
        }
      }
      if ((0xd2 < asStack_70[0x18]) && (local_72 == 0)) {
        asStack_70[0x18] = 0xd2;
      }
      f_48d0(CONCAT22(local_16,*(undefined2 *)
                                            ((int)local_14 + (int)(short)(local_18 << 1))),
                         *(undefined2 *)
                          ((int)&B_1074 +
                          (int)(short)(*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x18
                                                 ) * 0xe)),
                         *(undefined2 *)
                          ((int)&B_1070 +
                          (int)(short)(*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x18
                                                 ) * 0xe)),
                         *(short *)((int)&B_106c +
                                   (int)(short)(*(short *)((int)asStack_70 +
                                                          (short)(local_14[2] << 1) + 0x18) * 0xe))
                         + *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x24));
      if ((local_72 == 0) || (local_14[2] != 0)) {
        f_48d0(CONCAT22(local_16,*(undefined2 *)
                                              ((int)local_14 + (int)(short)(local_18 << 1))),
                           *(undefined2 *)
                            ((int)&B_1074 +
                            (int)(short)(*(short *)((int)asStack_70 +
                                                   (short)(local_14[2] << 1) + 0x1e) * 0xe)),
                           *(undefined2 *)
                            ((int)&B_1070 +
                            (int)(short)(*(short *)((int)asStack_70 +
                                                   (short)(local_14[2] << 1) + 0x1e) * 0xe)),
                           *(short *)((int)&B_106c +
                                     (int)(short)(*(short *)((int)asStack_70 +
                                                            (short)(local_14[2] << 1) + 0x1e) * 0xe)
                                     ) +
                           *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x24));
      }
      f_48d0(CONCAT22(local_16,*(undefined2 *)
                                            ((int)local_14 + (int)(short)(local_18 << 1))),
                         *(undefined2 *)
                          ((int)&B_1074 +
                          (int)(short)(*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x48
                                                 ) * 0xe)),
                         *(undefined2 *)
                          ((int)&B_1070 +
                          (int)(short)(*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x48
                                                 ) * 0xe)),
                         *(short *)((int)&B_106c +
                                   (int)(short)(*(short *)((int)asStack_70 +
                                                          (short)(local_14[2] << 1) + 0x48) * 0xe))
                         + *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x24));
      f_48d0(CONCAT22(local_16,*(undefined2 *)
                                            ((int)local_14 + (int)(short)(local_18 << 1))),
                         *(undefined2 *)
                          ((int)&B_1074 +
                          (int)(short)(*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x42
                                                 ) * 0xe)),
                         *(undefined2 *)
                          ((int)&B_1070 +
                          (int)(short)(*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x42
                                                 ) * 0xe)),
                         *(short *)((int)&B_106c +
                                   (int)(short)(*(short *)((int)asStack_70 +
                                                          (short)(local_14[2] << 1) + 0x42) * 0xe))
                         + *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x24));
      if (B_1d26 != 0) {
        f_10598();
      }
    }
    f_48d0(CONCAT22(local_16,*(undefined2 *)
                                          ((int)local_14 + (int)(short)(local_18 << 1))),
                       B_d2c,B_d28,B_d24);
    f_c294(local_76,(short)*(undefined4 *)((int)local_96 + (int)(short)(local_18 << 2)));
    f_c31c(*(undefined2 *)((int)local_14 + (int)(short)(local_18 << 1)));
    xbios((short)((uint)*(undefined4 *)((int)local_96 + (int)(short)(local_18 << 2)) >>
                              0x10),
                       (short)((uint)*(undefined4 *)((int)local_96 + (int)(short)(local_18 << 2)) >>
                              0x10),0xffff);
    xbios();
    local_18 = local_18 ^ 1;
    f_4d26();
    if (B_1432 < 2) {
      if (((B_1432 == 0) || (local_74 != 0)) || (local_7a != 0)) {
        if (local_8a == 0) {
          asStack_70[0x24] = 0x12;
          if (B_1432 == 0) {
            local_7a = 0;
          }
        }
        else {
          local_8a = local_8a + -1;
        }
      }
      else {
        local_8a = 1;
        if (B_1432 == 1) {
          asStack_70[0x24] = 0x14;
          local_7a = 1;
        }
      }
    }
    else {
      asStack_70[0x24] = 0x13;
    }
    for (local_14[2] = 0; local_14[2] < 2; local_14[2] = local_14[2] + 1) {
      if (*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x30) !=
          *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x2a)) {
        psVar3 = (short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x42);
        *psVar3 = *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x36) + *psVar3;
        if (local_14[2] == 0) {
          if ((asStack_70[0x21] == 0x15) || (asStack_70[0x21] == 0x17)) {
            asStack_70[0x1b] = -asStack_70[0x1b];
          }
        }
        else if ((*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x42) == local_82) ||
                (*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x42) == local_80)) {
          *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x36) =
               -*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x36);
        }
      }
      *(undefined2 *)((int)asStack_70 + (int)(short)(local_14[2] << 1)) =
           *(undefined2 *)((int)asStack_70 + (short)(local_14[2] << 1) + 6);
      *(short *)((int)local_14 + (short)(local_14[2] << 1) + 6) =
           *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x30) + 0x32;
      if ((local_72 == 0) || (local_14[2] != 0)) {
        if (*(short *)((int)local_14 + (short)(local_14[2] << 1) + 6) <
            *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 6)) {
          psVar3 = (short *)((int)asStack_70 + (short)(local_14[2] << 1) + 6);
          *psVar3 = *psVar3 + -1;
        }
        else if (*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 6) <
                 *(short *)((int)local_14 + (short)(local_14[2] << 1) + 6)) {
          psVar3 = (short *)((int)asStack_70 + (short)(local_14[2] << 1) + 6);
          *psVar3 = *psVar3 + 1;
        }
        if (*(short *)((int)local_14 + (short)(local_14[2] << 1) + 6) ==
            *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 6)) {
          if (local_14[2] == 0) {
            if (local_8c == 0) {
              if (asStack_70[0xf] == 0x25) {
                local_8c = 1;
                asStack_70[0xf] = 0x24;
              }
              else {
                local_7e = xbios();
                local_7e = local_7e & 7;
                if ((asStack_70[0x24] == 0x14) && (local_7e < 5)) {
                  asStack_70[0xf] = 0x23;
                }
                else {
                  local_8c = 2;
                  if (local_7e < 5) {
                    asStack_70[0xf] = 0x25;
                    local_8c = 4;
                  }
                  else {
                    asStack_70[0xf] = 0x22;
                  }
                }
              }
            }
            else {
              local_8c = local_8c + -1;
            }
          }
          else {
            local_88 = local_88 ^ 1;
            if (local_88 != 0) {
              psVar3 = (short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x1e);
              *psVar3 = *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x12) + *psVar3;
              if ((*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x1e) == 0x22) ||
                 (*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x1e) == 0x24)) {
                *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x12) =
                     -*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x12);
              }
              psVar3 = (short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x48);
              *psVar3 = *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x3c) + *psVar3;
              if ((*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x48) == local_86) ||
                 (*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x48) == local_84)) {
                *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x3c) =
                     -*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x3c);
              }
            }
          }
        }
        if ((*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 6) !=
             *(short *)((int)asStack_70 + (int)(short)(local_14[2] << 1))) &&
           ((psVar3 = (short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x18),
            *psVar3 = *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0xc) + *psVar3,
            *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x18) == 0x26 ||
            (*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0x18) == 0x28)))) {
          *(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0xc) =
               -*(short *)((int)asStack_70 + (short)(local_14[2] << 1) + 0xc);
        }
      }
      else if (local_72 == 1) {
        asStack_70[0xc] = 0x2a;
        local_72 = 2;
      }
      else {
        asStack_70[0xc] = 0x2b;
      }
    }
    if (local_14[3] == asStack_70[3]) {
      if (((local_72 == 0) && (asStack_70[0xf] == 0x24)) && (asStack_70[0x24] != 0x13)) {
        B_188 = B_188 - local_8e;
        f_10536();
        if (8 < asStack_70[0x18]) {
          asStack_70[0x18] = asStack_70[0x18] + -8;
        }
      }
      if (((asStack_70[0x24] == 0x14) && (asStack_70[0xf] != 0x23)) &&
         ((local_8a == 0 && (local_72 == 0)))) {
        local_76 = local_76 - local_78;
        f_10536();
        asStack_70[3] = asStack_70[3] + 8;
      }
      if ((asStack_70[0x24] == 0x14) && (asStack_70[0xf] == 0x24)) {
        f_10536();
      }
    }
    if ((local_74 == 0) && (B_188 < 1)) {
      local_74 = 1;
    }
    if ((local_72 == 0) && (local_76 < 1)) {
      local_72 = 1;
    }
  }
  f_10598();
  show_picture();
  slot_free();
  slot_free();
  B_1408 = 1;
  if (local_74 == 0) {
    if (asStack_70[0x18] < 10) {
      uVar1 = CONCAT22(extraout_D0u,2);
    }
    else {
      uVar1 = CONCAT22(extraout_D0u,3);
    }
  }
  else {
    uVar1 = CONCAT22(extraout_D0u,1);
  }
  return uVar1;
}


// ---------------------------------------- f_c294 @ 0000c294

void f_c294(void)

{
  f_5da0(0xc1,4);
  f_5da0(0xc2,2);
  f_5da0(0xc1,4);
  f_5da0(0xc2,2);
  return;
}


// ---------------------------------------- f_c31c @ 0000c31c

void f_c31c(undefined2 param_1)

{
  short sVar1;
  
  if (B_17e == 0) {
    B_184 = B_184 + -1;
    if (B_184 == 0) {
      sVar1 = xbios();
      f_6d84(300);
      B_184 = sVar1 + 400;
      B_182 = 0;
      B_17e = 1;
      sVar1 = xbios();
      f_6d84(0x3c);
      B_180 = sVar1 + 0xf;
      f_48d0(param_1,0x75,5,B_182);
    }
  }
  else {
    f_47e2();
    B_180 = B_180 + 9;
    B_182 = B_182 + 5;
    f_48d0(param_1,0x75,5,B_182);
    if (0x4f < B_182) {
      B_17e = 0;
      f_47e2(param_1,CONCAT22(B_180,B_182),5,B_182);
    }
    f_48d0(param_1,0x4c,0x27,0x2c);
  }
  return;
}


// ---------------------------------------- f_c478 @ 0000c478

undefined4 f_c478(void)

{
  undefined2 extraout_D0u;
  short sVar2;
  undefined4 uVar1;
  undefined4 auStackY_8064 [21];
  undefined2 auStackY_8010 [16332];
  undefined4 local_64 [2];
  short local_5c;
  short local_5a;
  short local_58;
  short local_56;
  short local_54;
  short local_52;
  ushort local_50;
  undefined2 local_4e;
  short local_4c;
  short local_4a;
  short local_48;
  short local_46;
  short local_44;
  short local_42;
  short local_40;
  short local_3e;
  short local_3c;
  short local_3a;
  undefined2 local_38;
  short local_36;
  short local_34;
  short local_32;
  short local_30;
  short local_2e;
  short local_2c;
  short local_2a;
  short local_28;
  short local_26;
  short local_24;
  undefined2 local_22;
  short local_20;
  short local_1e;
  undefined2 local_1c;
  undefined2 local_1a;
  undefined2 local_18;
  undefined2 local_16;
  ushort local_14;
  undefined2 local_12;
  short local_10 [4];
  undefined4 local_8;
  
  B_1408 = 0;
  f_33e6();
  local_12 = pic_slot();
  local_1c = pic_slot();
  local_10[0] = pic_slot();
  show_picture();
  local_64[0] = *(undefined4 *)((int)&B_1328 + (int)(short)(local_10[0] * 6));
  local_10[1] = copy_slot();
  local_64[1] = *(undefined4 *)((int)&B_1328 + (int)(short)(local_10[1] * 6));
  local_8 = B_1328;
  local_48 = 0;
  local_46 = 0;
  local_3e = 0;
  local_28 = 0;
  local_1a = 0;
  local_18 = 0;
  local_16 = 0;
  local_5a = 0;
  local_58 = 0;
  local_4e = 0;
  local_4c = 0;
  local_1e = 0x12;
  local_20 = 0x15;
  local_2a = 0xa3;
  local_26 = 0x14;
  local_3c = 0x10e;
  local_40 = 0x85;
  local_34 = 0x22;
  local_36 = 0x26;
  local_44 = 1;
  local_42 = 1;
  local_3a = 1;
  local_38 = 1;
  local_24 = 1;
  local_22 = 1;
  local_54 = 1;
  local_52 = 1;
  f_5cac(0x6b,(short)B_1328,(short)local_64[0]);
  local_4a = *(short *)(&B_1962 + (short)(B_1cf6 * 0x28)) / 3 + 1;
  sVar2 = xbios();
  f_6d84(4);
  local_5c = sVar2 + 3;
  if (B_186 != 0) {
    local_4a = local_4a + 2;
  }
  B_186 = 0;
  sVar2 = xbios();
  f_6d84(0x32);
  local_56 = sVar2 + 0x3c;
  local_14 = 1;
  while (((local_26 < 0x122 && (local_46 == 0)) && (0 < local_26))) {
    f_5d26(0x6b,(short)local_8,
                       (short)*(undefined4 *)((int)local_64 + (int)(short)(local_14 << 2)));
    local_28 = local_26;
    if (local_52 == 1) {
      if ((local_46 == 0) &&
         ((local_48 != 0 || ((short)(local_26 + 0x32) < (short)(local_3c - local_44))))) {
        if (local_26 < B_142e) {
          local_26 = local_42 + local_26;
        }
        else if (B_142e < local_26) {
          local_26 = local_26 - local_42;
        }
      }
      else if ((local_46 == 0) && ((short)(local_42 + 10) < local_26)) {
        local_26 = local_26 - local_42;
      }
    }
    else {
      local_52 = local_52 + -1;
    }
    local_30 = local_34 + 10;
    local_2c = local_1e + 0x21;
    if (local_36 < 0x29) {
      local_32 = local_36 + 10;
    }
    else {
      local_32 = 0x32;
    }
    if (((local_36 < 0x26) || (0x29 < local_36)) && (local_48 == 0)) {
      local_36 = 0x26;
      local_3a = 1;
      local_32 = 0x30;
    }
    if (local_20 < 0x18) {
      local_2e = local_20 + 0x21;
    }
    else {
      local_2e = 0x38;
    }
    if ((local_20 < 0x15) || (0x19 < local_20)) {
      local_20 = 0x15;
      local_24 = 1;
      local_2e = 0x36;
    }
    if ((0xd2 < local_26) && (local_48 == 0)) {
      local_26 = 0xd2;
    }
    if ((local_26 < 0x6c) && (local_2a == 0xa3)) {
      stencil_copy(CONCAT22(local_1c,*(undefined2 *)
                                            ((int)local_10 + (int)(short)(local_14 << 1))),
                         CONCAT22(*(undefined2 *)((int)&B_1076 + (int)(short)(local_2c * 0xe))
                                  ,*(undefined2 *)
                                    ((int)&B_1074 + (int)(short)(local_2c * 0xe))),
                         *(undefined2 *)((int)&B_1070 + (int)(short)(local_2c * 0xe)),
                         *(short *)((int)&B_106c + (int)(short)(local_2c * 0xe)) + 0xa5,0);
      stencil_copy(CONCAT22(local_1c,*(undefined2 *)
                                            ((int)local_10 + (int)(short)(local_14 << 1))),
                         CONCAT22(*(undefined2 *)((int)&B_1076 + (int)(short)(local_2e * 0xe))
                                  ,*(undefined2 *)
                                    ((int)&B_1074 + (int)(short)(local_2e * 0xe))),
                         *(undefined2 *)((int)&B_1070 + (int)(short)(local_2e * 0xe)),
                         *(short *)((int)&B_106c + (int)(short)(local_2e * 0xe)) +
                         local_2a + 2,0);
    }
    if (((local_3c < 0x6c) && (local_48 == 0)) && (local_40 == 0xa3)) {
      stencil_copy(CONCAT22(local_1c,*(undefined2 *)
                                            ((int)local_10 + (int)(short)(local_14 << 1))),
                         CONCAT22(*(undefined2 *)((int)&B_1076 + (int)(short)(local_30 * 0xe))
                                  ,*(undefined2 *)
                                    ((int)&B_1074 + (int)(short)(local_30 * 0xe))),
                         *(undefined2 *)((int)&B_1070 + (int)(short)(local_30 * 0xe)),
                         *(short *)((int)&B_106c + (int)(short)(local_30 * 0xe)) + 0xa5,0);
      stencil_copy(CONCAT22(local_1c,*(undefined2 *)
                                            ((int)local_10 + (int)(short)(local_14 << 1))),
                         CONCAT22(*(undefined2 *)((int)&B_1076 + (int)(short)(local_32 * 0xe))
                                  ,*(undefined2 *)
                                    ((int)&B_1074 + (int)(short)(local_32 * 0xe))),
                         *(undefined2 *)((int)&B_1070 + (int)(short)(local_32 * 0xe)),
                         *(short *)((int)&B_106c + (int)(short)(local_32 * 0xe)) +
                         local_40 + 2,0);
    }
    f_48d0(CONCAT22(local_1c,*(undefined2 *)
                                          ((int)local_10 + (int)(short)(local_14 << 1))),
                       B_d10,B_d0c,B_d08);
    f_48d0(CONCAT22(local_12,*(undefined2 *)
                                          ((int)local_10 + (int)(short)(local_14 << 1))),
                       *(undefined2 *)((int)&B_1074 + (int)(short)(local_36 * 0xe)),
                       *(undefined2 *)((int)&B_1070 + (int)(short)(local_36 * 0xe)),
                       *(short *)((int)&B_106c + (int)(short)(local_36 * 0xe)) + local_40);
    if (local_48 == 0) {
      f_48d0(CONCAT22(local_12,*(undefined2 *)
                                            ((int)local_10 + (int)(short)(local_14 << 1))),
                         *(undefined2 *)((int)&B_1074 + (int)(short)(local_34 * 0xe)),
                         *(undefined2 *)((int)&B_1070 + (int)(short)(local_34 * 0xe)),
                         *(short *)((int)&B_106c + (int)(short)(local_34 * 0xe)) + local_40);
    }
    if (B_1d26 != 0) {
      f_10598();
    }
    f_48d0(CONCAT22(local_12,*(undefined2 *)
                                          ((int)local_10 + (int)(short)(local_14 << 1))),
                       *(undefined2 *)((int)&B_1074 + (int)(short)(local_1e * 0xe)),
                       *(undefined2 *)((int)&B_1070 + (int)(short)(local_1e * 0xe)),
                       *(short *)((int)&B_106c + (int)(short)(local_1e * 0xe)) + local_2a);
    f_48d0(CONCAT22(local_12,*(undefined2 *)
                                          ((int)local_10 + (int)(short)(local_14 << 1))),
                       *(undefined2 *)((int)&B_1074 + (int)(short)(local_20 * 0xe)),
                       *(undefined2 *)((int)&B_1070 + (int)(short)(local_20 * 0xe)),
                       *(short *)((int)&B_106c + (int)(short)(local_20 * 0xe)) + local_2a);
    f_48d0(CONCAT22(local_1c,*(undefined2 *)
                                          ((int)local_10 + (int)(short)(local_14 << 1))),
                       B_d1e,B_d1a,B_d16);
    f_c294(local_56,(short)*(undefined4 *)((int)local_64 + (int)(short)(local_14 << 2)));
    xbios((short)((uint)*(undefined4 *)((int)local_64 + (int)(short)(local_14 << 2)) >>
                              0x10),
                       (short)((uint)*(undefined4 *)((int)local_64 + (int)(short)(local_14 << 2)) >>
                              0x10),0xffff);
    xbios();
    local_14 = local_14 ^ 1;
    f_4d26();
    if (B_1432 < 2) {
      if (((B_1432 == 0) || (local_46 != 0)) || (local_4c != 0)) {
        if (local_58 == 0) {
          local_1e = 0x12;
          if (B_1432 == 0) {
            local_4c = 0;
          }
        }
        else {
          local_58 = local_58 + -1;
        }
      }
      else {
        local_58 = 1;
        if (B_1432 == 1) {
          local_1e = 0x14;
          local_4c = 1;
        }
      }
    }
    else {
      local_1e = 0x13;
    }
    if (local_26 != local_28) {
      if ((local_26 < 0x70) || (0xd2 < local_26)) {
        local_42 = 1;
        local_52 = 1;
        if ((local_20 == 0x18) || (local_20 == 0x19)) {
          local_20 = 0x15;
          local_24 = 1;
        }
        local_20 = local_24 + local_20;
        if ((local_20 == 0x15) || (local_20 == 0x17)) {
          local_24 = -local_24;
        }
      }
      else {
        local_42 = 7;
        local_52 = 4;
        if (local_20 == 0x18) {
          local_20 = 0x19;
        }
        else {
          local_20 = 0x18;
        }
      }
    }
    local_3e = local_3c;
    local_10[3] = local_26 + 0x32;
    if ((local_54 == 1) && (local_48 == 0)) {
      if (local_10[3] < (short)(local_44 + local_3c)) {
        local_3c = local_3c - local_44;
      }
      else if ((short)(local_3c - local_44) < local_10[3]) {
        local_3c = local_44 + local_3c;
      }
    }
    else {
      local_54 = local_54 + -1;
    }
    if (local_48 == 0) {
      if ((short)(local_3c - local_44) < (short)(local_42 + local_10[3])) {
        if (local_5a == 0) {
          if (local_34 == 0x25) {
            local_5a = 1;
            local_34 = 0x24;
          }
          else {
            local_50 = xbios();
            local_50 = local_50 & 7;
            if ((local_1e == 0x14) && (local_50 < 5)) {
              local_34 = 0x23;
            }
            else {
              local_5a = 2;
              if (local_50 < 6) {
                local_34 = 0x25;
                local_5a = 4;
              }
              else {
                local_34 = 0x22;
              }
            }
          }
        }
        else {
          local_5a = local_5a + -1;
        }
      }
      if (local_3c != local_3e) {
        if ((local_3c < 0x70) || (0xd2 < local_3c)) {
          local_44 = 1;
          local_54 = 1;
          if (local_36 == 0x29) {
            local_36 = 0x26;
            local_3a = 1;
          }
          local_36 = local_3a + local_36;
          if ((local_36 == 0x26) || (local_36 == 0x28)) {
            local_3a = -local_3a;
          }
        }
        else {
          local_44 = 7;
          local_54 = 4;
          if (local_36 == 0x29) {
            local_36 = 0x26;
          }
          else {
            local_36 = 0x29;
          }
        }
      }
    }
    else if (local_48 == 1) {
      local_36 = 0x2a;
      local_48 = 2;
    }
    else {
      local_36 = 0x2b;
    }
    local_2a = *(short *)((int)&B_172 + (int)(short)(((int)local_26 / 0xe & 0xffffU) << 1));
    if (local_48 == 0) {
      local_40 = *(short *)((int)&B_172 + (int)(short)(((int)local_3c / 0xe & 0xffffU) << 1))
      ;
    }
    else if ((0x83 < local_40) && (local_40 < 0xa3)) {
      local_40 = local_40 + 4;
      local_36 = 0x2a;
    }
    if ((short)(local_3c - local_44) < (short)(local_42 + local_10[3])) {
      if (((local_48 == 0) && (local_34 == 0x24)) && (local_1e != 0x13)) {
        B_188 = B_188 - local_5c;
        f_10536();
        if (8 < local_26) {
          local_26 = local_26 + -8;
        }
      }
      if (((local_1e == 0x14) && (local_34 != 0x23)) && ((local_58 == 0 && (local_48 == 0)))) {
        local_56 = local_56 - local_4a;
        f_10536();
        local_3c = local_3c + 8;
      }
      if ((local_1e == 0x14) && (local_34 == 0x24)) {
        f_10536();
      }
    }
    if ((local_46 == 0) && (B_188 < 1)) {
      local_46 = 1;
    }
    if ((local_48 == 0) && (local_56 < 1)) {
      local_48 = 1;
    }
  }
  f_10598();
  show_picture();
  slot_free();
  slot_free();
  slot_free();
  B_1408 = 1;
  if (local_46 == 0) {
    if (local_26 < 10) {
      uVar1 = CONCAT22(extraout_D0u,2);
    }
    else {
      uVar1 = CONCAT22(extraout_D0u,3);
    }
  }
  else {
    uVar1 = CONCAT22(extraout_D0u,1);
  }
  return uVar1;
}


// ---------------------------------------- f_d168 @ 0000d168

short f_d168(void)

{
  bool bVar1;
  short local_6;
  
  bVar1 = false;
  while (!bVar1) {
    local_6 = f_4e0c();
    if (local_6 == -1) {
      f_123e6();
      bVar1 = true;
    }
    else if (local_6 == 0) {
      f_123ee();
      f_d550();
    }
    else if (*(short *)((int)&B_1cd8 + (int)(short)(local_6 * 0x2e)) == B_1cf6) {
      f_123e6();
      sprintf(B_1352,0x954e /* D_972 "Sir %s, that is your own castle.  Perhaps you've" */,
                         (short)*(undefined4 *)(&B_1972 + (short)(B_1cf6 * 0x28)));
      text_page();
    }
    else if (*(short *)(&B_196c +
                       (short)(*(short *)((int)&B_1cd8 + (int)(short)(local_6 * 0x2e)) * 0x28)
                       ) == local_6) {
      f_123ee();
      bVar1 = true;
    }
    else {
      f_123e6();
      sprintf((short)B_1352,0x958c /* D_9b0 "That territory does not have a home castle.  Cho" */);
      text_page();
    }
  }
  return local_6;
}


// ---------------------------------------- f_d262 @ 0000d262

uint f_d262(undefined4 param_11)

{
  uint uVar1;
  short sVar2;
  
  uVar1 = f_d404();
  sVar2 = (short)uVar1;
  if (sVar2 == -1) {
    uVar1 = uVar1 & 0xffff0000;
  }
  else {
    f_54d8(param_11._0_2_);
    if (((*(short *)(&B_196e + (short)(sVar2 * 0x28)) == -1) || (B_107a <= B_17c)
        ) || (B_178 != -1)) {
      f_d364(sVar2);
    }
    else {
      f_d4e4(sVar2);
      B_17c = B_107a + 1;
    }
    uVar1 = 1;
  }
  return uVar1;
}


// ---------------------------------------- f_d2fa @ 0000d2fa

undefined4 f_d2fa(undefined4 param_1)

{
  short local_6;
  
  local_6 = (short)(*(short *)(&B_195e + (short)(param_1._2_2_ * 0x28)) * 4) / 10;
  *(short *)(&B_195e + (short)(param_1._2_2_ * 0x28)) =
       *(short *)(&B_195e + (short)(param_1._2_2_ * 0x28)) - local_6;
  if (local_6 < 2) {
    local_6 = 2;
  }
  *(short *)(&B_195e + (short)(param_1._0_2_ * 0x28)) =
       local_6 + *(short *)(&B_195e + (short)(param_1._0_2_ * 0x28));
  return CONCAT22((short)((uint)(param_1._0_2_ * 0x28) >> 0x10),local_6);
}


// ---------------------------------------- f_d364 @ 0000d364

void f_d364(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  uVar1 = f_d2fa(param_1._2_2_);
  if (B_1cf6 == param_1._0_2_) {
    uVar2 = (undefined2)*(undefined4 *)(&B_1972 + (short)(param_1._2_2_ * 0x28));
    uVar1 = f_abdc((short)((uint)*(undefined4 *)
                                        (&B_1972 + (short)(param_1._2_2_ * 0x28)) >> 0x10));
    sprintf(B_1352,0x95c8 /* D_9ec "You have stolen %s from Sir %s." */,uVar1,uVar2);
    text_page();
  }
  else if (B_1cf6 == param_1._2_2_) {
    uVar1 = f_abdc(uVar1);
    sprintf(B_1352,0x95e8 /* D_a0c "- ROBBED -\n\nThe evil but cunning Sir %s raids " */,
                       (short)*(undefined4 *)(&B_1972 + (short)(param_1._0_2_ * 0x28)),uVar1);
    text_page();
  }
  return;
}


// ---------------------------------------- f_d404 @ 0000d404

short f_d404(undefined4 param_11)

{
  short sVar1;
  short asStackY_800e [16380];
  short local_10;
  short asStack_e [5];
  
  asStack_e[3] = 0;
  f_4542(asStack_e);
  for (local_10 = 0; (asStack_e[3] == 0 && (local_10 < 3)); local_10 = local_10 + 1) {
    sVar1 = f_5b92();
    if (sVar1 == 0) {
      asStack_e[4] = *(short *)((int)asStack_e + (int)(short)(local_10 << 1)) + 1;
    }
    else {
      asStack_e[4] = *(short *)((int)asStack_e + (int)(short)(local_10 << 1)) + 4;
    }
    sVar1 = f_5c04();
    if ((sVar1 == 0) &&
       ((*(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) <=
         *(short *)(&B_195e + (short)(asStack_e[4] * 0x28)) ||
        (*(short *)(&B_196e + (short)(asStack_e[4] * 0x28)) != -1)))) {
      asStack_e[3] = 1;
    }
  }
  if (asStack_e[3] == 0) {
    asStack_e[4] = -1;
  }
  return asStack_e[4];
}


// ---------------------------------------- f_d4e4 @ 0000d4e4

void f_d4e4(undefined4 param_1)

{
  B_178 = *(short *)(&B_196e + (short)(param_1._2_2_ * 0x28));
  *(undefined2 *)((int)&B_1530 + (int)(short)(B_178 * 0x22)) =
       *(undefined2 *)(&B_196c + (short)(param_1._0_2_ * 0x28));
  return;
}


// ---------------------------------------- f_d524 @ 0000d524

void f_d524(void)

{
  B_1c8 = 0;
  B_1ca = 0;
  return;
}


// ---------------------------------------- f_d534 @ 0000d534

undefined2 f_d534(void)

{
  return B_1ca;
}


// ---------------------------------------- f_d544 @ 0000d544

void f_d544(void)

{
  B_1ca = 0;
  return;
}


// ---------------------------------------- f_d550 @ 0000d550

void f_d550(undefined4 param_11)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  tune1_sherwood();
  uVar1 = pic_slot();
  show_picture();
  wait_click();
  uVar2 = (undefined2)B_1352;
  if (B_1ca == 0) {
    if (B_1c8 < 3) {
      sprintf(uVar2,0x990e /* D_d32 "Riding to Sherwood Forest, you seek Robin's aid " */,uVar1);
      if (param_11._0_2_ == 3) {
        strcat((short)B_1352,0x99aa /* D_dce "  Turning to the Friar he says "Fetch my sword. " */);
      }
      else {
        strcat((short)B_1352,0x9a00 /* D_e24 "  "I will send enough men to help you in this en" */);
      }
      text_page();
      B_1ca = 1;
      B_1c8 = B_1c8 + 1;
    }
    else {
      sprintf(uVar2,0x9a46 /* D_e6a "Robin welcomes you to Sherwood and orders a cele" */,uVar1);
      strcat((short)B_1352,0x9ad4 /* D_ef8 "  He replies, "I pledged to assist you three tim" */);
      text_page();
    }
  }
  else {
    sprintf(uVar2,0x9880 /* D_ca4 "You return to Sherwood unexpectedly.  "Why have " */,uVar1);
    text_page();
  }
  slot_forget();
  f_123de();
  return;
}


// ---------------------------------------- f_d630 @ 0000d630

short f_d630(undefined4 param_1)

{
  short sVar1;
  short local_6;
  
  local_6 = *(short *)(&B_10c + (short)(param_1._2_2_ * 10));
  if (*(short *)(&B_52 + (short)(param_1._0_2_ * 10)) == param_1._2_2_) {
    local_6 = *(short *)(&B_4e + (short)(param_1._0_2_ * 10)) + local_6;
  }
  sVar1 = (local_6 / 2 + local_6) - *(short *)(&B_4e + (short)(B_1cf6 * 10));
  if (sVar1 < 0x33) {
    if (sVar1 < 2) {
      sVar1 = 2;
    }
  }
  else {
    sVar1 = 0x32;
  }
  return sVar1;
}


// ---------------------------------------- f_d6ce @ 0000d6ce

void f_d6ce(void)

{
  short sVar1;
  short local_6;
  
  for (local_6 = 0; local_6 < 7; local_6 = local_6 + 1) {
    *(undefined2 *)(&B_108a + (short)(local_6 << 1)) = 0xffff;
  }
  sVar1 = random();
  B_108c = sVar1 + 1;
  return;
}


// ---------------------------------------- f_d70c @ 0000d70c

undefined2 f_d70c(void)

{
  return B_108c;
}


// ---------------------------------------- f_d71c @ 0000d71c

void f_d71c(void)

{
  B_108c = B_108c + 1;
  if (6 < B_108c) {
    B_108c = 1;
  }
  return;
}


// ---------------------------------------- f_d738 @ 0000d738

undefined4 f_d738(undefined4 param_11)

{
  int iVar1;
  undefined4 in_D0;
  
  iVar1 = CONCAT22((short)((uint)in_D0 >> 0x10),param_11._0_2_) << 1;
  return CONCAT22((short)((uint)iVar1 >> 0x10),*(undefined2 *)(&B_108a + (short)iVar1));
}


// ---------------------------------------- f_d752 @ 0000d752

void f_d752(undefined4 param_1)

{
  *(undefined2 *)(&B_108a + (short)(param_1._0_2_ << 1)) = param_1._2_2_;
  return;
}


// ---------------------------------------- f_d76a @ 0000d76a

void f_d76a(void)

{
  short sVar1;
  short sVar2;
  short local_6;
  
  f_5acc();
  f_d544();
  f_10286();
  B_140c = 0;
  local_6 = 0;
  do {
    sVar2 = B_108c;
    if (6 < local_6) {
LAB_0000d7f6:
      B_107a = B_107a + 1;
      return;
    }
    f_d71c();
    sVar1 = f_5acc();
    *(short *)(&B_195e + (short)(sVar2 * 0x28)) =
         sVar1 + *(short *)(&B_195e + (short)(sVar2 * 0x28));
    if (sVar2 == B_1cf6) {
      f_d7fe();
    }
    else {
      f_f72c();
    }
    sVar2 = f_52f2();
    if (sVar2 != 0) {
      B_132c = 1;
      goto LAB_0000d7f6;
    }
    local_6 = local_6 + 1;
  } while( true );
}


// ---------------------------------------- f_d7fe @ 0000d7fe

short f_d7fe(void)

{
  undefined2 local_8;
  
  f_f782();
  local_8 = f_ad58();
  B_c = 0;
  while (local_8 == 0) {
    f_a93e();
    local_8 = f_aaf4();
  }
  return local_8;
}


// ---------------------------------------- f_d83e @ 0000d83e

short f_d83e(short param_1)

{
  short local_6;
  
  local_6 = 0;
  if (B_115e == 0) {
    f_48d0(param_1,0x86,0x5a0040,0x86,
                       *(undefined4 *)((int)&B_1328 + (int)(short)(param_1 * 6)));
  }
  wait_release();
  f_5da0(0x98);
  f_50fc();
  f_50fc();
  f_50fc();
  pointer_show();
  f_5f12(0xffff0005);
  while ((B_1432 == 0 || (local_6 == 0))) {
    local_6 = f_5f62(0x98,0x5500c4,0x90005);
    if (((5 < B_142e) &&
        (((B_142e < 0x56 && (0x89 < B_1430)) && (B_1430 < 0x92)))) &&
       (B_1432 != 0)) {
      B_1154 = -B_1154;
      pointer_hide();
      if (B_1154 == 1) {
        f_48d0(param_1,0x89,0x5a000e,0x89);
      }
      else {
        f_48d0(param_1,0x7b,0x330007,0x4008b);
      }
      pointer_show();
      wait_release();
    }
  }
  pointer_hide();
  return local_6;
}


// ---------------------------------------- f_da2c @ 0000da2c

void f_da2c(undefined4 param_11)

{
  B_1156 = *(undefined2 *)(&B_10c + (short)(param_11._0_2_ * 10));
  B_1158 = *(undefined2 *)(&B_10a + (short)(param_11._0_2_ * 10));
  B_115a = *(undefined2 *)(&B_108 + (short)(param_11._0_2_ * 10));
  B_115c = 0;
  return;
}


// ---------------------------------------- f_da6e @ 0000da6e

undefined4 f_da6e(void)

{
  short sVar1;
  short sVar2;
  undefined2 uVar3;
  short local_10;
  short local_c;
  
  sVar1 = *(short *)(&B_196c + (short)(B_1cf6 * 0x28));
  pic_slot();
  local_c = pic_slot();
  f_da2c();
  B_1154 = 1;
  B_115e = 0;
  B_1d18 = 1;
  local_10 = *(short *)(&B_195e + (short)(B_1cf6 * 0x28));
  while (sVar2 = f_d83e(local_c), sVar2 < 5) {
    B_115e = 1;
    if (sVar2 == 1) {
      f_dd98();
    }
    else if (sVar2 == 2) {
      f_de08();
    }
    else if (sVar2 == 3) {
      f_de78();
    }
    else if ((sVar2 == 4) && (sVar2 = f_e008(), sVar2 != 0)) {
      f_e69c();
      pic_slot();
      B_115e = 0;
    }
    if (local_10 != *(short *)(&B_195e + (short)(B_1cf6 * 0x28))) {
      sample_play();
      local_10 = *(short *)(&B_195e + (short)(B_1cf6 * 0x28));
    }
    local_c = pic_slot();
    uVar3 = (undefined2)
            ((uint)*(undefined4 *)((int)&B_1328 + (int)(short)(local_c * 6)) >> 0x10);
    f_5da0(0xa0069,0x2d0006,uVar3);
    f_50fc(CONCAT22(*(undefined2 *)(&B_195e + (short)(B_1cf6 * 0x28)),0xe),
                       10);
    B_1cec = *(undefined2 *)(&B_195e + (short)(B_1cf6 * 0x28));
    f_5da0(0xa0078,0x2d0007,uVar3);
    f_50fc(CONCAT22(*(short *)(&B_10a + (short)(sVar1 * 10)) +
                                *(short *)(&B_10c + (short)(sVar1 * 10)) +
                                *(short *)(&B_4c + (short)(B_1cf6 * 10)) +
                                *(short *)(&B_4e + (short)(B_1cf6 * 10)),0xe),10);
  }
  B_1d18 = 0;
  slot_forget();
  slot_forget();
  return 1;
}


// ---------------------------------------- f_dcc4 @ 0000dcc4

undefined4 f_dcc4(undefined4 param_1,undefined2 param_2)

{
  undefined4 uVar1;
  
  if (*(short *)(&B_195e + (short)(param_1._0_2_ * 0x28)) < param_1._2_2_) {
    if (param_1._0_2_ == B_1cf6) {
      sprintf(B_1352,0xa6c6 /* D_1aea "You lack sufficient funds for %s." */,param_2);
    }
    text_page();
    uVar1 = 0;
  }
  else {
    *(short *)(&B_195e + (short)(param_1._0_2_ * 0x28)) =
         *(short *)(&B_195e + (short)(param_1._0_2_ * 0x28)) - param_1._2_2_;
    uVar1 = 1;
  }
  return uVar1;
}


// ---------------------------------------- f_dd38 @ 0000dd38

bool f_dd38(undefined4 param_1)

{
  short sVar1;
  
  sVar1 = *(short *)(&B_195e + (short)(B_1cf6 * 0x28));
  if (sVar1 < param_1._0_2_) {
    f_dd72();
  }
  return sVar1 >= param_1._0_2_;
}


// ---------------------------------------- f_dd72 @ 0000dd72

void f_dd72(undefined2 param_1)

{
  sprintf(B_1352,0xa6e8 /* D_1b0c "You don't have enough gold for %s." */,param_1);
  text_page();
  return;
}


// ---------------------------------------- f_dd98 @ 0000dd98

void f_dd98(void)

{
  if (B_1154 == -1) {
    f_e22a(*(short *)(&B_196c + (short)(B_1cf6 * 0x28)) * 10 + -30000,B_1156
                );
  }
  else {
    f_dee8(0xa70c /* D_1b30 "soldiers" */,*(short *)(&B_196c + (short)(B_1cf6 * 0x28)) * 10 + -30000);
  }
  return;
}


// ---------------------------------------- f_de08 @ 0000de08

void f_de08(void)

{
  if (B_1154 == -1) {
    f_e22a(*(short *)(&B_196c + (short)(B_1cf6 * 0x28)) * 10 + -0x752e,
                 B_1158);
  }
  else {
    f_dee8(0xa716 /* D_1b3a "knights" */,*(short *)(&B_196c + (short)(B_1cf6 * 0x28)) * 10 + -0x752e);
  }
  return;
}


// ---------------------------------------- f_de78 @ 0000de78

void f_de78(void)

{
  if (B_1154 == -1) {
    f_e22a(*(short *)(&B_196c + (short)(B_1cf6 * 0x28)) * 10 + -0x752c,
                 B_115a);
  }
  else {
    f_dee8(0xa71e /* D_1b42 "catapults" */,*(short *)(&B_196c + (short)(B_1cf6 * 0x28)) * 10 + -0x752c);
  }
  return;
}


// ---------------------------------------- f_dee8 @ 0000dee8

void f_dee8(undefined4 param_1,short *param_2,undefined4 param_11)

{
  short local_8;
  
  local_8 = *(short *)(&B_195e + (short)(B_1cf6 * 0x28));
  if ((B_1432 == 2) && ((short)(param_11._0_2_ * 5) <= local_8)) {
    local_8 = 5;
  }
  else if ((B_1432 == 1) && (param_11._0_2_ <= local_8)) {
    local_8 = 1;
  }
  else {
    local_8 = local_8 / param_11._0_2_;
  }
  if (local_8 == 0) {
    f_123e6();
    f_dd72(param_1);
  }
  else {
    f_123f6();
    *(short *)(&B_195e + (short)(B_1cf6 * 0x28)) =
         *(short *)(&B_195e + (short)(B_1cf6 * 0x28)) - local_8 * param_11._0_2_;
    *param_2 = local_8 + *param_2;
  }
  return;
}


// ---------------------------------------- f_dfa2 @ 0000dfa2

int f_dfa2(undefined4 param_11)

{
  ushort uVar1;
  uint in_D0;
  bool bVar2;
  short local_6;
  
  local_6 = 0;
  while( true ) {
    uVar1 = (ushort)(in_D0 >> 0x10);
    if (0x12 < local_6) {
      return (uint)uVar1 << 0x10;
    }
    bVar2 = param_11._0_2_ == 0;
    if (!bVar2) {
      bVar2 = *(short *)((int)&B_1cd6 + (int)(short)(local_6 * 0x2e)) != 0;
      uVar1 = (ushort)((uint)(local_6 * 0x2e) >> 0x10);
    }
    in_D0 = CONCAT22(uVar1,(ushort)(byte)-!bVar2) & 0xffff0001;
    *(short *)((int)&B_1cd8 + (int)(short)(local_6 * 0x2e)) = (short)in_D0;
    if ((short)in_D0 != 0) break;
    local_6 = local_6 + 1;
  }
  return CONCAT22((short)(in_D0 >> 0x10),1);
}


// ---------------------------------------- f_e008 @ 0000e008

undefined4 f_e008(void)

{
  short sVar1;
  
  sVar1 = f_dd38(1);
  if (sVar1 != 0) {
    sVar1 = f_dfa2();
    if (sVar1 != 0) {
      f_e076();
      return 1;
    }
    sprintf((short)B_1352,0xa73a /* D_1b5e "You don't have any lands available for a castle." */,
                       (short)*(undefined4 *)(&B_1972 + (short)(B_1cf6 * 0x28)));
    text_page();
  }
  return 0;
}


// ---------------------------------------- f_e076 @ 0000e076

short f_e076(void)

{
  bool bVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  short local_6;
  
  bVar1 = false;
  uVar2 = pic_slot();
  uVar3 = pic_slot();
  while (!bVar1) {
    local_6 = f_4e0c(uVar3);
    uVar4 = (undefined2)B_1352;
    if (local_6 == -1) {
      sprintf(uVar4,0xa76c /* D_1b90 "You have abandoned building this castle." */);
      text_page();
      bVar1 = true;
    }
    else if ((*(short *)((int)&B_1cd8 + (int)(short)(local_6 * 0x2e)) == B_1cf6) &&
            (local_6 != 0)) {
      if (*(short *)((int)&B_1cd6 + (int)(short)(local_6 * 0x2e)) == 0) {
        bVar1 = true;
        f_e180(B_1cf6,uVar2);
      }
      else {
        sprintf(uVar4,0xa7ba /* D_1bde "Choose a territory without a castle." */);
        text_page();
      }
    }
    else {
      sprintf(uVar4,0xa796 /* D_1bba "Choose one of your own territories." */);
      text_page();
    }
  }
  slot_forget();
  slot_forget();
  return local_6;
}


// ---------------------------------------- f_e180 @ 0000e180

void f_e180(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  short *psVar3;
  
  uVar1 = pic_slot();
  uVar2 = pic_slot();
  *(undefined2 *)((int)&B_1cd6 + (int)(short)(param_1._0_2_ * 0x2e)) = 1;
  psVar3 = (short *)((int)&B_1cd2 + (int)(short)(param_1._0_2_ * 0x2e));
  *psVar3 = *psVar3 + 2;
  *(short *)(&B_10c + (short)(param_1._0_2_ * 10)) =
       *(short *)(&B_10c + (short)(param_1._0_2_ * 10)) + 10;
  B_115c = 1;
  *(short *)(&B_195e + (short)(param_1._2_2_ * 0x28)) =
       *(short *)(&B_195e + (short)(param_1._2_2_ * 0x28)) + -0x14;
  f_f4f6(CONCAT22(uVar1,uVar2));
  sample_play();
  wait_ticks8();
  slot_forget();
  slot_forget();
  return;
}


// ---------------------------------------- f_e22a @ 0000e22a

void f_e22a(short *param_1,undefined4 param_2)

{
  short local_6;
  
  local_6 = *param_1 - param_2._2_2_;
  if ((B_1432 == 2) && (4 < local_6)) {
    local_6 = 5;
  }
  else if ((B_1432 == 1) && (0 < local_6)) {
    local_6 = 1;
  }
  if (local_6 == -1) {
    f_123e6();
  }
  else {
    f_123f6();
    *param_1 = *param_1 - local_6;
    *(short *)(&B_195e + (short)(B_1cf6 * 0x28)) =
         local_6 * param_2._0_2_ + *(short *)(&B_195e + (short)(B_1cf6 * 0x28));
  }
  return;
}


// ---------------------------------------- f_e2c6 @ 0000e2c6

void f_e2c6(void)

{
  short local_6;
  
  B_1cee = 0xffff;
  B_1cec = 0;
  for (local_6 = 1; local_6 < 0x13; local_6 = local_6 + 1) {
    *(undefined2 *)((int)&B_1cd8 + (int)(short)(local_6 * 0x2e)) = 0xffff;
  }
  B_1cd8 = 0xf;
  B_1caa = 1;
  B_1bf2 = 2;
  B_1b68 = 3;
  B_1ade = 4;
  B_1a82 = 5;
  B_1a26 = 6;
  for (local_6 = 1; local_6 < 0x13; local_6 = local_6 + 1) {
    if (*(short *)((int)&B_1cd8 + (int)(short)(local_6 * 0x2e)) == -1) {
      *(undefined2 *)((int)&B_1cd6 + (int)(short)(local_6 * 0x2e)) = 0;
    }
  }
  return;
}


// ---------------------------------------- f_e36a @ 0000e36a

void f_e36a(undefined4 param_11)

{
  int iVar1;
  undefined2 uVar2;
  char *pcVar3;
  
  if (param_11._0_2_ == 0) {
    param_11._0_2_ = f_4e0c();
  }
  if ((param_11._0_2_ == -1) || (param_11._0_2_ == 0)) {
    f_123e6();
  }
  else {
    f_123ee();
    sprintf((short)B_1352,0xc1f8 /* D_361c "The territory of %s:\n" */,
                       (short)*(undefined4 *)
                               ((int)&B_1cdc + (int)(short)(param_11._0_2_ * 0x2e)));
    for (pcVar3 = B_1352; *pcVar3 != '\0'; pcVar3 = pcVar3 + 1) {
    }
    iVar1 = f_e5b8();
    if (iVar1 == 0) {
      sprintf((short)pcVar3,0xc218 /* D_363c "Undefended\n" */,pcVar3,0);
      pcVar3 = B_1352;
    }
    else {
      sprintf((short)pcVar3,0xc20e /* D_3632 "Lord: %s\n" */,(short)iVar1);
      pcVar3 = B_1352;
    }
    for (; *pcVar3 != '\0'; pcVar3 = pcVar3 + 1) {
    }
    uVar2 = f_abdc(*(undefined2 *)((int)&B_1cd4 + (int)(short)(param_11._0_2_ * 0x2e)));
    sprintf((short)pcVar3,0xc224 /* D_3648 "%s per month,  %d Vassals." */,uVar2);
    text_page();
  }
  return;
}


// ---------------------------------------- f_e47a @ 0000e47a

short f_e47a(undefined4 param_11)

{
  short local_8;
  short local_6;
  
  local_8 = 0;
  for (local_6 = 1; local_6 < 0x13; local_6 = local_6 + 1) {
    if (((*(short *)((int)&B_1cd8 + (int)(short)(local_6 * 0x2e)) == param_11._0_2_) &&
        (local_6 != *(short *)(&B_196c + (short)(param_11._0_2_ * 0x28)))) &&
       ((local_8 == 0 ||
        (*(short *)((int)&B_1cd2 + (int)(short)(local_6 * 0x2e)) <
         *(short *)((int)&B_1cd2 + (int)(short)(local_8 * 0x2e)))))) {
      local_8 = local_6;
    }
  }
  return local_8;
}


// ---------------------------------------- f_e50a @ 0000e50a

short f_e50a(undefined4 param_1)

{
  short local_8;
  short local_6;
  
  local_8 = 0;
  for (local_6 = 1; local_6 < 0x13; local_6 = local_6 + 1) {
    if ((param_1._2_2_ == 0) || (*(short *)((int)&B_1cd6 + (int)(short)(local_6 * 0x2e)) == 0)
       ) {
      if (((*(short *)((int)&B_1cd8 + (int)(short)(local_6 * 0x2e)) == param_1._0_2_) &&
          (local_6 != *(short *)(&B_196c + (short)(param_1._0_2_ * 0x28)))) &&
         ((local_8 == 0 ||
          (*(short *)((int)&B_1cd2 + (int)(short)(local_8 * 0x2e)) <
           *(short *)((int)&B_1cd2 + (int)(short)(local_6 * 0x2e)))))) {
        local_8 = local_6;
      }
    }
  }
  return local_8;
}


// ---------------------------------------- f_e5b8 @ 0000e5b8

undefined4 f_e5b8(undefined4 param_11)

{
  undefined4 uVar1;
  
  if (*(short *)((int)&B_1cd8 + (int)(short)(param_11._0_2_ * 0x2e)) == -1) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined4 *)
             (&B_1972 +
             (short)(*(short *)((int)&B_1cd8 + (int)(short)(param_11._0_2_ * 0x2e)) * 0x28));
  }
  return uVar1;
}


// ---------------------------------------- f_e604 @ 0000e604

int f_e604(undefined4 param_1)

{
  short sVar1;
  int iVar2;
  undefined2 uVar3;
  ushort uVar4;
  undefined4 in_D0;
  short local_6;
  
  local_6 = 0;
  while( true ) {
    uVar4 = (ushort)((uint)in_D0 >> 0x10);
    if (6 < local_6) {
      return (uint)uVar4 << 0x10;
    }
    iVar2 = CONCAT22(uVar4,local_6) << 1;
    sVar1 = *(short *)((int)&B_1cbc + (int)(short)iVar2 + (int)(short)(param_1._0_2_ * 0x2e));
    uVar3 = (undefined2)((uint)iVar2 >> 0x10);
    in_D0 = CONCAT22(uVar3,sVar1);
    if (sVar1 == param_1._2_2_) break;
    local_6 = local_6 + 1;
  }
  return CONCAT22(uVar3,1);
}


// ---------------------------------------- f_e654 @ 0000e654

undefined2 f_e654(undefined4 param_11)

{
  short local_6;
  
  local_6 = 1;
  while( true ) {
    if (6 < local_6) {
      return 0;
    }
    if (param_11._0_2_ == *(short *)(&B_196c + (short)(local_6 * 0x28))) break;
    local_6 = local_6 + 1;
  }
  return 1;
}


// ---------------------------------------- f_e69c @ 0000e69c

void f_e69c(void)

{
  undefined4 auStackY_8026 [8187];
  undefined2 uVar1;
  undefined4 local_26 [2];
  short local_1e;
  short local_1c;
  ushort local_1a;
  short local_18;
  short local_16;
  short local_14;
  short local_12;
  short local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 local_a;
  short local_8;
  short local_6;
  
  f_f442();
  local_8 = pic_slot();
  local_a = pic_slot();
  local_c = pic_slot();
  local_e = pic_slot();
  local_14 = *(short *)(&B_196c + (short)(B_1cf6 * 0x28));
  local_10 = *(short *)(&B_10a + (short)(local_14 * 10)) +
             *(short *)(&B_10c + (short)(local_14 * 10)) +
             *(short *)(&B_4c + (short)(B_1cf6 * 10)) +
             *(short *)(&B_4e + (short)(B_1cf6 * 10));
  local_12 = f_15164();
  local_12 = local_12 + 1;
  wait_ticks8();
  f_48d0(local_8,0,0x82,0);
  if (B_107a < 3) {
    f_48d0(local_8,*(undefined2 *)(&B_195a + (short)(B_1cf6 * 0x28)),
                       *(undefined2 *)(&B_194e + (short)(B_1cf6 * 0x28)),0xc);
  }
  else if ((local_12 < 9) || (local_10 < 0xa1)) {
    if ((local_12 < 2) && (local_10 < 0x32)) {
      f_48d0(local_8,*(undefined2 *)(&B_1952 + (short)(B_1cf6 * 0x28)),
                         *(undefined2 *)(&B_194e + (short)(B_1cf6 * 0x28)),0xc);
    }
    else {
      f_48d0(local_8,*(undefined2 *)(&B_1956 + (short)(B_1cf6 * 0x28)),
                         *(undefined2 *)(&B_194e + (short)(B_1cf6 * 0x28)),0xc);
    }
  }
  else {
    f_48d0(local_8,*(undefined2 *)(&B_195a + (short)(B_1cf6 * 0x28)),
                       *(undefined2 *)(&B_194e + (short)(B_1cf6 * 0x28)),0xc);
  }
  f_137fc(0x41,local_8,
                     (short)*(undefined4 *)(&B_1972 + (short)(B_1cf6 * 0x28)),0x35);
  f_137fc(5,local_8,(short)*(undefined4 *)(&B_1972 + (short)(B_1cf6 * 0x28)),
                     0x35);
  f_137fc(0x13,local_8,
                     (short)*(undefined4 *)
                             ((int)&B_1cdc +
                             (int)(short)(*(short *)(&B_196a + (short)(B_1cf6 * 0x28)) *
                                         0x2e)),0x35);
  f_ed3c(5,local_8);
  f_ed3c(5,local_8);
  f_ed3c(5,local_8);
  f_50fc(0xe,10);
  local_1e = f_5acc();
  f_50fc(0xe,10);
  local_16 = *(short *)(&B_196e + (short)(B_1cf6 * 0x28));
  if (local_16 != -1) {
    f_48d0(local_8,*(undefined2 *)((int)&B_1522 + (int)(short)(local_16 * 0x22)),
                       *(undefined2 *)((int)&B_151e + (int)(short)(local_16 * 0x22)),0xc);
    stencil_copy(local_8,local_16 * 8 + 0x28,7,0x3e,0xe);
  }
  local_26[0] = *(undefined4 *)((int)&B_1328 + (int)(short)(local_8 * 6));
  f_5da0(0xb3,7,(short)((uint)local_26[0] >> 0x10));
  stencil_copy(local_8,((short)(B_107a + 9) % 0xc) * 8 + 0x28,7,0xb3,0xe);
  f_50fc(0x1e,0x108);
  slot_free();
  slot_free();
  slot_free();
  local_6 = copy_slot();
  local_26[1] = *(undefined4 *)((int)&B_1328 + (int)(short)(local_6 * 6));
  local_1a = 1;
  local_18 = *(short *)(&B_195e + (short)(B_1cf6 * 0x28));
  B_1438 = 1;
  local_1c = local_18 - B_1cec;
  if (local_1e < local_1c) {
    B_1cec = local_18 - local_1e;
  }
  else {
    if (local_1c < local_1e) {
      B_1cec = local_18 - local_1e;
    }
    if (B_1cec < 0) {
      B_1cec = 0;
    }
  }
  while ((B_1cec < local_18 && (B_1cee != B_107a))) {
    B_1cec = B_1cec + 1;
    f_50fc(0xe,10);
    xbios((short)((uint)*(undefined4 *)((int)local_26 + (int)(short)(local_1a << 2)) >>
                              0x10),
                       (short)((uint)*(undefined4 *)((int)local_26 + (int)(short)(local_1a << 2)) >>
                              0x10),0xffff);
    local_1a = local_1a ^ 1;
    f_10536();
    xbios();
  }
  f_50fc(0xe,10);
  uVar1 = (undefined2)((uint)local_26[0] >> 0x10);
  xbios(uVar1,uVar1,0xffff);
  f_10598();
  B_1438 = 0;
  B_1cee = B_107a;
  slot_forget();
  slot_forget();
  return;
}


// ---------------------------------------- f_ed3c @ 0000ed3c

void f_ed3c(undefined4 param_1)

{
  if (param_1._0_2_ < 9) {
    if (param_1._0_2_ < 7) {
      if (param_1._0_2_ < 5) {
        f_137fc();
      }
      else {
        f_137fc();
      }
    }
    else {
      f_137fc();
    }
  }
  else {
    f_137fc();
  }
  return;
}


// ---------------------------------------- f_edf6 @ 0000edf6

void f_edf6(undefined4 param_1)

{
  undefined2 uVar1;
  
  uVar1 = pic_slot();
  f_48d0(param_1._2_2_,*(undefined2 *)(&B_195a + (short)(param_1._0_2_ * 0x28)),
                     *(undefined2 *)(&B_194e + (short)(param_1._0_2_ * 0x28)),8,uVar1);
  f_137fc(0x3f,param_1._2_2_,
                     (short)*(undefined4 *)(&B_1972 + (short)(param_1._0_2_ * 0x28)),0x28);
  slot_forget();
  return;
}


// ---------------------------------------- f_ee9e @ 0000ee9e

undefined4 f_ee9e(undefined4 param_11)

{
  short sVar1;
  short sVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  f_47e2(0,8,0x3e,8);
  sVar2 = f_4e0c();
  sVar1 = *(short *)((int)&B_1cd8 + (int)(short)(sVar2 * 0x2e));
  if ((sVar2 == -1) || (sVar2 == 0)) {
    f_123e6();
  }
  else {
    f_123ee();
    if (sVar1 == -1) {
      sprintf((short)B_1352,0xc2da /* D_36fe "%s owes allegiance to no lord." */,
                         (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(sVar2 * 0x2e)));
    }
    else {
      f_edf6(param_11._0_2_);
      uVar3 = f_5404(B_1cf6);
      uVar5 = *(undefined2 *)(&B_1962 + (short)(sVar1 * 0x28));
      f_5acc(*(undefined2 *)(&B_1964 + (short)(sVar1 * 0x28)),
                         *(undefined2 *)(&B_1966 + (short)(sVar1 * 0x28)));
      uVar4 = f_abdc();
      sprintf(B_1352,s_Sir__s_s_home_is__s__His_current_0001c25c,
                         *(undefined4 *)(&B_1972 + (short)(sVar1 * 0x28)),
                         (short)*(undefined4 *)
                                 ((int)&B_1cdc +
                                 (int)(short)(*(short *)(&B_196c + (short)(sVar1 * 0x28)) *
                                             0x2e)),uVar4,uVar5,uVar3);
    }
    text_page();
  }
  uVar5 = pic_slot();
  f_47e2(uVar5,8,0x3e,8);
  return 0;
}


// ---------------------------------------- f_f01c @ 0000f01c

void f_f01c(undefined4 param_11)

{
  undefined4 uVar1;
  short sVar2;
  short sVar4;
  int iVar3;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  f_47e2(0,8,0x3e,8);
  sVar4 = f_dd38(1);
  if (sVar4 != 0) {
    sVar4 = f_4e0c();
    if ((sVar4 == -1) || (sVar4 == 0)) {
      f_123e6();
    }
    else {
      f_123ee();
      iVar3 = f_e5b8();
      if (iVar3 == 0) {
        uVar5 = f_abdc(*(undefined2 *)((int)&B_1cd4 + (int)(short)(sVar4 * 0x2e)),0);
        sprintf((short)B_1352,0xc356 /* D_377a "%s has no lord.  Income: %s per month, %d Vassal" */,
                           (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(sVar4 * 0x2e)),
                           uVar5);
        text_page();
        f_f9ac();
      }
      else {
        sVar2 = *(short *)((int)&B_1cd8 + (int)(short)(sVar4 * 0x2e));
        f_edf6(param_11._0_2_);
        uVar7 = (undefined2)iVar3;
        uVar1 = *(undefined4 *)
                 ((int)&B_1cdc +
                 (int)(short)(*(short *)(&B_52 + (short)(sVar2 * 10)) * 0x2e));
        uVar6 = (undefined2)uVar1;
        uVar5 = f_abdc((short)((uint)uVar1 >> 0x10));
        sprintf((short)B_1352,0xc300 /* D_3724 "%s is owned by Sir %s.  His treasury contains %s" */,
                           (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(sVar4 * 0x2e)),
                           uVar7,uVar5,uVar6);
        text_page();
        f_f9ac();
        f_fc42();
      }
      *(short *)(&B_195e + (short)(B_1cf6 * 0x28)) =
           *(short *)(&B_195e + (short)(B_1cf6 * 0x28)) + -5;
    }
  }
  f_47e2(param_11._0_2_,8,0x3e,8);
  return;
}


// ---------------------------------------- f_f1c8 @ 0000f1c8

undefined2 f_f1c8(void)

{
  bool bVar1;
  undefined2 uVar2;
  short sVar3;
  
  f_f442();
  uVar2 = pic_slot();
  bVar1 = false;
  while (!bVar1) {
    sVar3 = f_f2ac();
    if (sVar3 == 1) {
      f_e36a(uVar2);
    }
    else if (sVar3 == 2) {
      f_123ee();
      f_f01c();
    }
    else if (sVar3 == 3) {
      f_123ee();
      f_ee9e();
    }
    else if (sVar3 == 4) {
      f_123ee();
      bVar1 = true;
    }
    else {
      f_4efc();
      f_e36a(uVar2);
    }
  }
  return 0;
}


// ---------------------------------------- f_f2ac @ 0000f2ac

short f_f2ac(void)

{
  undefined2 uVar1;
  ushort uVar2;
  undefined2 local_6;
  
  uVar1 = pic_slot();
  uVar2 = pic_slot();
  local_6 = 0;
  while (local_6 == 0) {
    f_f442(uVar2);
    f_48d0((uint)uVar2 << 0x10,0,0x38,0x8c);
    f_48d0(CONCAT22(uVar1,uVar2),0,0x38,0);
    wait_release();
    pointer_show();
    f_5f12(4);
    while ((B_1432 == 0 || (local_6 == 0))) {
      local_6 = f_5f62(0xd,0x2c,5);
      if ((local_6 == 0) && (B_1432 != 0)) {
        pic_slot();
        local_6 = f_4caa();
      }
    }
    pointer_hide();
    f_48d0(uVar2,0x8c,0x38,0);
  }
  slot_forget();
  slot_forget();
  slot_forget();
  return local_6;
}


// ---------------------------------------- f_f3ea @ 0000f3ea

undefined2 f_f3ea(undefined4 param_11)

{
  undefined2 uVar1;
  
  if ((((param_11._0_2_ == 1) || (param_11._0_2_ == 5)) || (param_11._0_2_ == 8)) ||
     (((param_11._0_2_ == 0xb || (param_11._0_2_ == 0xd)) || (param_11._0_2_ == 0xf)))) {
    uVar1 = 1;
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}


// ---------------------------------------- f_f442 @ 0000f442

void f_f442(undefined4 param_11)

{
  undefined2 uVar1;
  short sVar2;
  short local_6;
  
  uVar1 = B_1408;
  B_1408 = 0;
  pointer_hide();
  if (param_11._0_2_ != 0) {
    f_33e6();
  }
  sVar2 = pic_slot();
  pic_slot();
  if (sVar2 == B_1330) {
    copy_slot();
    show_picture();
  }
  for (local_6 = 1; local_6 < 0x13; local_6 = local_6 + 1) {
    f_f4f6(sVar2);
  }
  show_picture();
  B_1408 = uVar1;
  pointer_show();
  slot_free();
  slot_forget();
  return;
}


// ---------------------------------------- f_f4f6 @ 0000f4f6

undefined4 f_f4f6(undefined4 param_1,undefined4 param_2)

{
  short sVar1;
  undefined4 uVar2;
  
  if (*(short *)((int)&B_1cd8 + (int)(short)(param_2._0_2_ * 0x2e)) == -1) {
    stencil_copy(param_1,*(undefined2 *)
                                ((int)&B_1cce + (int)(short)(param_2._0_2_ * 0x2e)),
                       *(undefined2 *)((int)&B_1cca + (int)(short)(param_2._0_2_ * 0x2e)));
  }
  else {
    stencil_copy(param_1,*(undefined2 *)
                                ((int)&B_1cce + (int)(short)(param_2._0_2_ * 0x2e)),
                       *(undefined2 *)((int)&B_1cca + (int)(short)(param_2._0_2_ * 0x2e)));
  }
  if (*(short *)(&B_196a + (short)(B_1cf6 * 0x28)) == param_2._0_2_) {
    f_48d0(param_1._2_2_,0xb6);
  }
  if (*(short *)(&B_196c + (short)(B_1cf6 * 0x28)) == param_2._0_2_) {
    f_48d0(param_1._2_2_,0xb7);
  }
  sVar1 = *(short *)((int)&B_1cd6 + (int)(short)(param_2._0_2_ * 0x2e));
  uVar2 = CONCAT22((short)((uint)(param_2._0_2_ * 0x2e) >> 0x10),sVar1);
  if (sVar1 != 0) {
    uVar2 = f_f3ea();
    if ((short)uVar2 == 0) {
      uVar2 = f_48d0(param_1._2_2_,0x58);
    }
  }
  return uVar2;
}


// ---------------------------------------- f_f72c @ 0000f72c

short f_f72c(undefined4 param_11)

{
  short sVar1;
  
  sVar1 = B_132a;
  if ((B_132a == 0) &&
     (sVar1 = *(short *)((int)&B_1cd8 +
                        (int)(short)(*(short *)(&B_196c + (short)(param_11._0_2_ * 0x28)) *
                                    0x2e)), sVar1 == param_11._0_2_)) {
    f_f782();
    f_fd02();
    sVar1 = f_fce6();
  }
  return sVar1;
}


// ---------------------------------------- f_f782 @ 0000f782

void f_f782(void)

{
  return;
}


// ---------------------------------------- f_f78a @ 0000f78a

undefined4 f_f78a(undefined4 param_11)

{
  short sVar2;
  undefined4 uVar1;
  short sVar3;
  bool bVar4;
  short local_e;
  
  sVar3 = *(short *)(&B_196c + (short)(param_11._0_2_ * 0x28));
  if (*(short *)(&B_4a + (short)(param_11._0_2_ * 10)) < 1) {
    if (*(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) < 0xf) {
      sVar3 = f_5b92();
      if (sVar3 != 0) {
        return 1;
      }
      return 0;
    }
    *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) =
         *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) + -0xf;
    *(short *)(&B_108 + (short)(sVar3 * 10)) =
         *(short *)(&B_108 + (short)(sVar3 * 10)) + 1;
    local_e = 1;
  }
  if (((local_e == 0) && (*(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) < 0x14)) &&
     (sVar2 = f_5b92(), sVar2 == 0)) {
    uVar1 = 0;
  }
  else {
    sVar2 = (short)(*(short *)(&B_1968 + (short)(param_11._0_2_ * 0x28)) *
                   *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28))) / 10;
    *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) =
         *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) - sVar2;
    *(short *)(&B_10a + (short)(sVar3 * 10)) =
         sVar2 / 0x10 + *(short *)(&B_10a + (short)(sVar3 * 10));
    *(short *)(&B_10c + (short)(sVar3 * 10)) =
         (sVar2 - sVar2 / 0x10) + *(short *)(&B_10c + (short)(sVar3 * 10));
    bVar4 = true;
    while (bVar4) {
      if (*(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) < 0x23) {
        bVar4 = false;
      }
      else {
        *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) =
             *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) + -0xf;
        *(short *)(&B_108 + (short)(sVar3 * 10)) =
             *(short *)(&B_108 + (short)(sVar3 * 10)) + 1;
        sVar2 = random();
        bVar4 = sVar2 == 0;
      }
    }
    while ((0x13 < *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) &&
           (sVar3 = f_fa0e(), sVar3 != 0))) {
      f_e180(param_11._0_2_);
    }
    uVar1 = 1;
  }
  return uVar1;
}


// ---------------------------------------- f_f988 @ 0000f988

void f_f988(undefined4 param_11)

{
  f_f9ac(*(undefined2 *)(&B_196c + (short)(param_11._0_2_ * 0x28)));
  return;
}


// ---------------------------------------- f_f9ac @ 0000f9ac

void f_f9ac(undefined4 param_11)

{
  sprintf(B_1352,s_Garrison_status_of__s__Soldiers___0001c392,
                     *(undefined4 *)((int)&B_1cdc + (int)(short)(param_11._0_2_ * 0x2e)),
                     CONCAT22(*(undefined2 *)(&B_10c + (short)(param_11._0_2_ * 10)),
                              *(undefined2 *)(&B_10a + (short)(param_11._0_2_ * 10))));
  text_page();
  return;
}


// ---------------------------------------- f_fa0e @ 0000fa0e

short f_fa0e(undefined4 param_11)

{
  short local_8;
  short local_6;
  
  local_8 = 0;
  for (local_6 = 0; local_6 < 0x13; local_6 = local_6 + 1) {
    if ((*(short *)((int)&B_1cd8 + (int)(short)(local_6 * 0x2e)) == param_11._0_2_) &&
       (*(short *)((int)&B_1cd6 + (int)(short)(local_6 * 0x2e)) == 0)) {
      if (local_8 == 0) {
        local_8 = local_6;
      }
      else if (*(short *)((int)&B_1cd2 + (int)(short)(local_8 * 0x2e)) <
               *(short *)((int)&B_1cd2 + (int)(short)(local_6 * 0x2e))) {
        local_8 = local_6;
      }
    }
  }
  return local_8;
}


// ---------------------------------------- f_faaa @ 0000faaa

bool f_faaa(undefined4 param_11)

{
  short sVar1;
  bool bVar2;
  
  if (*(short *)(&B_52 + (short)(param_11._0_2_ * 10)) ==
      *(short *)(&B_196c + (short)(param_11._0_2_ * 0x28))) {
    bVar2 = false;
  }
  else {
    sVar1 = f_e604(*(undefined2 *)(&B_196c + (short)(param_11._0_2_ * 0x28)));
    bVar2 = sVar1 == 0;
    f_5b0();
  }
  return bVar2;
}


// ---------------------------------------- f_fb2a @ 0000fb2a

undefined4 f_fb2a(undefined4 param_11)

{
  undefined2 uVar1;
  short sVar2;
  int iVar3;
  short sVar5;
  undefined4 uVar4;
  undefined2 uVar6;
  
  uVar1 = f_f78a();
  sVar2 = *(short *)(&B_196c + (short)(param_11._0_2_ * 0x28)) * 10;
  param_11._0_2_ = param_11._0_2_ * 10;
  uVar6 = 0x50;
  f_6df6(0x50,*(undefined2 *)(&B_10c + sVar2));
  sVar5 = 100;
  f_6d84(100,uVar6);
  *(short *)(&B_4e + param_11._0_2_) = sVar5 + *(short *)(&B_4e + param_11._0_2_);
  *(short *)(&B_10c + sVar2) = *(short *)(&B_10c + sVar2) - sVar5;
  uVar4 = 0x50;
  f_6df6(0x50,*(undefined2 *)(&B_10a + sVar2));
  iVar3 = 100;
  f_6d84(100,uVar4);
  *(short *)(&B_4c + param_11._0_2_) =
       (short)iVar3 + *(short *)(&B_4c + param_11._0_2_);
  sVar5 = *(short *)(&B_10a + sVar2);
  *(short *)(&B_10a + sVar2) = (short)(sVar5 - iVar3);
  *(short *)(&B_4a + param_11._0_2_) =
       *(short *)(&B_108 + sVar2) + *(short *)(&B_4a + param_11._0_2_);
  *(undefined2 *)(&B_108 + sVar2) = 0;
  return CONCAT22((short)((uint)(sVar5 - iVar3) >> 0x10),uVar1);
}


// ---------------------------------------- f_fc42 @ 0000fc42

void f_fc42(undefined4 param_11)

{
  sprintf(B_1352,s__s__Garrison_Campaign_Soldiers___0001c3d6,
                     *(undefined4 *)
                      ((int)&B_1cdc +
                      (int)(short)(*(short *)(&B_52 + (short)(param_11._0_2_ * 10)) * 0x2e))
                     ,*(undefined2 *)(&B_4e + (short)(param_11._0_2_ * 10)));
  text_page();
  return;
}


// ---------------------------------------- f_fce6 @ 0000fce6

void f_fce6(void)

{
  f_fe86();
  f_5acc();
  return;
}


// ---------------------------------------- f_fd02 @ 0000fd02

void f_fd02(undefined4 param_11)

{
  short sVar1;
  short local_a;
  short local_8;
  
  sVar1 = *(short *)(&B_52 + (short)(param_11._0_2_ * 10));
  if (sVar1 == *(short *)(&B_196c + (short)(param_11._0_2_ * 0x28))) {
    local_a = *(short *)(&B_4e + (short)(param_11._0_2_ * 10)) / 2;
  }
  else {
    local_a = *(short *)(&B_4e + (short)(param_11._0_2_ * 10)) / 5;
  }
  if ((sVar1 != *(short *)(&B_196c + (short)(param_11._0_2_ * 0x28))) &&
     (*(short *)(&B_10c + (short)(sVar1 * 10)) < local_a)) {
    if (local_a < 3) {
      if (*(short *)(&B_4e + (short)(param_11._0_2_ * 10)) < 3) {
        local_8 = *(short *)(&B_4e + (short)(param_11._0_2_ * 10));
      }
      else {
        local_8 = 2;
      }
    }
    else {
      local_8 = local_a;
    }
    *(short *)(&B_4e + (short)(param_11._0_2_ * 10)) =
         *(short *)(&B_4e + (short)(param_11._0_2_ * 10)) - local_8;
    *(short *)(&B_10c + (short)(sVar1 * 10)) =
         local_8 + *(short *)(&B_10c + (short)(sVar1 * 10));
  }
  return;
}


// ---------------------------------------- f_fe0e @ 0000fe0e

void f_fe0e(undefined2 param_1)

{
  f_564(param_1);
  return;
}


// ---------------------------------------- f_fe24 @ 0000fe24

undefined4 f_fe24(short param_1)

{
  undefined2 extraout_D0u;
  
  f_fe0e(param_1);
  f_235a(*(undefined2 *)((int)&B_1cd8 + (int)(short)(param_1 * 0x2e)));
  return CONCAT22(extraout_D0u,1);
}


// ---------------------------------------- f_fe68 @ 0000fe68

void f_fe68(undefined2 param_1)

{
  f_fe24(param_1);
  return;
}


// ---------------------------------------- f_fe86 @ 0000fe86

undefined2 f_fe86(undefined4 param_11)

{
  short sVar1;
  undefined auStack_14 [10];
  undefined2 local_a;
  short local_8;
  undefined2 local_6;
  
  local_6 = 0;
  local_8 = 0;
  sVar1 = f_5bd2();
  if (sVar1 != 0) {
    sVar1 = f_d738();
    if (sVar1 != 4) goto LAB_0000ff0a;
  }
  sVar1 = f_9ea((short)((uint)&local_a >> 0x10),(short)((uint)auStack_14 >> 0x10));
  if ((sVar1 == 0) || (local_8 != 0)) {
    local_6 = 9;
    local_8 = f_faaa();
  }
  else {
    local_6 = 2;
    local_8 = f_fe68(local_a,(short)auStack_14);
  }
LAB_0000ff0a:
  sVar1 = f_5bd2();
  if ((sVar1 != 0) && (local_8 == 0)) {
    sVar1 = f_d738();
    if (sVar1 != 4) {
      sVar1 = random();
      if (sVar1 != 0) {
        local_6 = 4;
        local_8 = f_fb2a();
      }
    }
  }
  if ((local_8 == 0) && (10 < *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)))) {
    sVar1 = f_d738();
    if (sVar1 != 1) {
      sVar1 = random();
      if (sVar1 < 3) {
        local_6 = 1;
        local_8 = f_1496e();
      }
    }
  }
  if (local_8 == 0) {
    sVar1 = f_5baa();
    if (sVar1 != 0) {
      sVar1 = f_d738();
      if (sVar1 != 3) {
        local_6 = 3;
        local_8 = f_d262();
      }
    }
  }
  if (local_8 == 0) {
    local_6 = 7;
    local_8 = 1;
  }
  f_d752(local_6);
  return local_6;
}


// ---------------------------------------- f_1001a @ 0001001a

uint f_1001a(void)

{
  return CONCAT22((short)((uint)(B_1cf6 * 0x28) >> 0x10),
                  (ushort)(byte)-(*(short *)(&B_196a + (short)(B_1cf6 * 0x28)) ==
                                 *(short *)(&B_196c + (short)(B_1cf6 * 0x28)))) &
         0xffff0001;
}


// ---------------------------------------- choose_character @ 0001004c

void choose_character(void)

{
  short sVar1;
  short local_8;
  
  pic_slot();
  show_picture();
  wait_release();
  pointer_show();
  local_8 = 0;
  while (local_8 == 0) {
    read_mouse();
    if (B_1432 != 0) {
      if (B_1430 < 100) {
        local_8 = 1;
      }
      else {
        local_8 = 2;
      }
      if (0xa0 < B_142e) {
        local_8 = local_8 + 2;
      }
    }
  }
  pointer_hide();
  f_123ee();
  sVar1 = random();
  B_1cf6 = sVar1 + 1;
  f_59e8(local_8 * 0x1e + 0x73fa,B_1cf6 * 0x28 + 0x726a);
  *(short *)(&B_194c + (short)(B_1cf6 * 0x28)) = local_8 + 3;
  sprintf(B_1352,0xc436 /* D_385a "Welcome, Sir %s!" */,
                     (short)*(undefined4 *)(&B_1972 + (short)(B_1cf6 * 0x28)));
  text_page();
  slot_free();
  return;
}


// ---------------------------------------- f_1013e @ 0001013e

void f_1013e(void)

{
  undefined2 uVar1;
  short local_6;
  
  for (local_6 = 1; local_6 < 7; local_6 = local_6 + 1) {
    uVar1 = f_5c6c(0x14);
    *(undefined2 *)(&B_1d06 + (short)(local_6 << 1)) = uVar1;
  }
  return;
}


// ---------------------------------------- f_1017a @ 0001017a

void f_1017a(undefined4 param_11)

{
  short sVar1;
  
  sVar1 = f_5bd2();
  if (sVar1 == 0) {
    *(short *)(&B_1d06 + (short)(param_11._0_2_ << 1)) =
         *(short *)(&B_1d06 + (short)(param_11._0_2_ << 1)) + -2;
  }
  else {
    *(short *)(&B_1d06 + (short)(param_11._0_2_ << 1)) =
         *(short *)(&B_1d06 + (short)(param_11._0_2_ << 1)) + -1;
  }
  if (*(short *)(&B_1d06 + (short)(param_11._0_2_ << 1)) < 1) {
    *(undefined2 *)(&B_1d06 + (short)(param_11._0_2_ << 1)) = 1;
  }
  return;
}


// ---------------------------------------- f_101d6 @ 000101d6

void f_101d6(void)

{
  undefined2 local_6;
  
  for (local_6 = 1; local_6 < 7; local_6 = local_6 + 1) {
    f_1017a();
  }
  return;
}


// ---------------------------------------- f_10200 @ 00010200

short f_10200(void)

{
  short sVar1;
  short local_8;
  short local_6;
  
  f_101d6();
  local_8 = f_d70c();
  local_6 = 0;
  while( true ) {
    if (5 < local_6) {
      return 0;
    }
    if (6 < local_8) {
      local_8 = 1;
    }
    sVar1 = f_5c6c(*(undefined2 *)(&B_1d06 + (short)(local_8 << 1)));
    if ((sVar1 == 1) && (sVar1 = f_5c04(), sVar1 == 0)) break;
    local_6 = local_6 + 1;
    local_8 = local_8 + 1;
  }
  return local_8;
}


// ---------------------------------------- f_10286 @ 00010286

void f_10286(void)

{
  short sVar1;
  short sVar2;
  undefined2 uVar3;
  short local_6;
  
  sVar1 = f_10200();
  if (sVar1 != 0) {
    local_6 = random();
    local_6 = local_6 + 1;
    sVar2 = random();
    if (sVar2 == 1) {
      local_6 = 0;
    }
    if (local_6 != 0) {
      if (local_6 == 1) {
        f_127c8();
      }
      else if (local_6 == 2) {
        f_12870();
      }
      else if (local_6 == 3) {
        f_12ad6();
      }
      else if (local_6 == 4) {
        f_1296c();
      }
      else if (local_6 == 5) {
        f_12c78();
      }
      else if (local_6 == 6) {
        f_12d5a();
      }
      else if (local_6 == 7) {
        f_12e9c();
      }
      else if (local_6 == 8) {
        f_12fc0();
      }
      else if (local_6 == 9) {
        f_13092();
      }
      else if (local_6 == 10) {
        f_13144();
      }
    }
    uVar3 = f_5c6c(0x14);
    *(undefined2 *)(&B_1d06 + (short)(sVar1 << 1)) = uVar3;
  }
  return;
}


// ---------------------------------------- music_load @ 00010438

void music_load(void)

{
  uint uVar1;
  undefined2 uVar2;
  short sVar3;
  uint *puVar4;
  
  gemdos(1);
  B_1d20 = (uint *)f_61ae();
  uVar2 = gemdos(1,0);
  gemdos(uVar2,0xcd00,(short)B_1d20);
  gemdos(uVar2);
  uVar1 = B_1406;
  sVar3 = 0x333f;
  puVar4 = B_1d20;
  do {
    *puVar4 = uVar1 ^ *puVar4;
    sVar3 = sVar3 + -1;
    puVar4 = puVar4 + 1;
  } while (sVar3 != -1);
  return;
}


// ---------------------------------------- music_play @ 000104aa

void music_play(void)

{
  (*(code *)(B_1d20 + 0xac6))();
  __m68k_trap(0xe);
  return;
}


// ---------------------------------------- music_stop @ 000104f6

void music_stop(void)

{
  __m68k_trap(0xe);
  return;
}


// ---------------------------------------- sample_play @ 00010512

void sample_play(void)

{
  B_1d28 = 1;
  f_10536();
  f_10598();
  B_1d28 = 0;
  return;
}


// ---------------------------------------- f_10536 @ 00010536

void f_10536(void)

{
  __m68k_trap(0xe);
  return;
}


// ---------------------------------------- f_10598 @ 00010598

void f_10598(void)

{
  __m68k_trap(0xe);
  return;
}


// ---------------------------------------- f_10614 @ 00010614

void f_10614(undefined4 param_1,undefined4 param_2)

{
  bool bVar1;
  undefined2 uVar2;
  ushort auStackY_800a [16360];
  short local_1c;
  short local_16;
  short local_12;
  ushort auStack_a [3];
  
  bVar1 = true;
  local_12 = f_10fa4();
  if (param_1._2_2_ == 1) {
    auStack_a[2] = *(short *)((int)&B_1c6 + (int)(short)(B_198 << 1)) + -1;
    local_1c = local_12 + 8;
  }
  else if (param_1._2_2_ == 2) {
    auStack_a[2] = *(short *)((int)&B_1c6 + (int)(short)(B_198 << 1));
    local_1c = local_12 + 10;
  }
  else if (param_1._2_2_ == 3) {
    auStack_a[2] = *(short *)((int)&B_1c6 + (int)(short)(B_198 << 1)) + 2;
    local_1c = local_12 + 0xd;
  }
  else if (param_1._2_2_ == 4) {
    auStack_a[2] = *(short *)((int)&B_1c4 + (int)(short)(B_198 << 1));
    local_1c = local_12 + 0xd;
  }
  *(undefined2 *)((int)auStack_a + (int)(short)(B_18a << 1)) = param_2._0_2_;
  *(undefined2 *)((int)auStack_a + (int)(short)((B_18a ^ 1) << 1)) = param_2._2_2_;
  uVar2 = pic_slot();
  B_18a = B_18a ^ 1;
  f_47e2(*(undefined2 *)((int)auStack_a + (int)(short)(B_18a << 1)));
  f_48d0(CONCAT22(uVar2,*(undefined2 *)
                                     ((int)auStack_a + (int)(short)(B_18a << 1))));
  B_1330 = *(undefined2 *)((int)auStack_a + (int)(short)(B_18a << 1));
  xbios();
  xbios();
  f_4dee();
  B_18a = B_18a ^ 1;
  f_47e2(*(undefined2 *)((int)auStack_a + (int)(short)(B_18a << 1)));
  local_12 = local_12 + 3;
  f_48d0(CONCAT22(uVar2,*(undefined2 *)
                                     ((int)auStack_a + (int)(short)(B_18a << 1))));
  local_16 = 0x75 - auStack_a[2];
  f_47e2((uint)*(ushort *)((int)auStack_a + (int)(short)(B_18a << 1)) << 0x10);
  f_48d0(CONCAT22(uVar2,*(undefined2 *)
                                     ((int)auStack_a + (int)(short)(B_18a << 1))));
  B_1330 = *(undefined2 *)((int)auStack_a + (int)(short)(B_18a << 1));
  xbios();
  B_18a = B_18a ^ 1;
  f_47e2(*(undefined2 *)((int)auStack_a + (int)(short)(B_18a << 1)));
  f_48d0(CONCAT22(uVar2,*(undefined2 *)
                                     ((int)auStack_a + (int)(short)(B_18a << 1))));
  f_47e2((uint)*(ushort *)((int)auStack_a + (int)(short)(B_18a << 1)) << 0x10);
  f_10536();
  while (local_12 != local_1c) {
    if ((((param_1._2_2_ == 1) || ((1 < param_1._0_2_ && (param_1._2_2_ == 2)))) &&
        (local_12 == (short)(local_1c + -1))) && (local_16 < 100)) {
      if (bVar1) {
        f_10536();
        bVar1 = false;
      }
      local_16 = local_16 + 2;
    }
    else {
      local_12 = local_12 + 1;
      auStack_a[2] = auStack_a[2] + -3;
      local_16 = (local_16 - auStack_a[2]) + -1;
    }
    f_48d0(CONCAT22(uVar2,*(undefined2 *)
                                       ((int)auStack_a + (int)(short)(B_18a << 1))));
    B_1330 = *(undefined2 *)((int)auStack_a + (int)(short)(B_18a << 1));
    xbios();
    f_4dee();
    B_18a = B_18a ^ 1;
    f_47e2(*(undefined2 *)((int)auStack_a + (int)(short)(B_18a << 1)));
  }
  f_10598();
  f_47e2(*(undefined2 *)((int)auStack_a + (int)(short)((B_18a ^ 1) << 1)));
  f_10598();
  B_1330 = *(undefined2 *)((int)auStack_a + (int)(short)(B_18a << 1));
  xbios();
  return;
}


// ---------------------------------------- f_10cc6 @ 00010cc6

undefined2 f_10cc6(undefined4 param_11)

{
  undefined2 uVar1;
  
  if (param_11._0_2_ == 1) {
    uVar1 = f_5c6c(0x19a);
  }
  else if ((param_11._0_2_ == 2) || (param_11._0_2_ == 3)) {
    uVar1 = f_5c6c(0x168);
  }
  else {
    uVar1 = 0xffff;
  }
  return uVar1;
}


// ---------------------------------------- f_10d2e @ 00010d2e

short f_10d2e(undefined2 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  short asStackY_800a [16365];
  undefined4 uVar2;
  short local_1c;
  short asStack_a [3];
  
  *(undefined2 *)((int)asStack_a + (int)(short)(B_18a << 1)) = param_1;
  *(undefined2 *)((int)asStack_a + (int)(short)((B_18a ^ 1) << 1)) = param_2._0_2_;
  uVar1 = pic_slot();
  f_10fa4();
  asStack_a[2] = random();
  f_47e2(*(undefined2 *)((int)asStack_a + (int)(short)(B_18a << 1)));
  f_48d0(CONCAT22(uVar1,*(undefined2 *)
                                     ((int)asStack_a + (int)(short)(B_18a << 1))));
  wait_release();
  f_4d6a();
  wait_release();
  while ((B_1432 == 0 && (asStack_a[2] < 0x14))) {
    B_18a = B_18a ^ 1;
    f_47e2(*(undefined2 *)((int)asStack_a + (int)(short)(B_18a << 1)));
    for (local_1c = 0; local_1c < 0x46; local_1c = local_1c + 1) {
      f_61ce();
    }
    f_48d0(CONCAT22(uVar1,*(undefined2 *)
                                       ((int)asStack_a + (int)(short)(B_18a << 1))));
    uVar2 = *(undefined4 *)
             ((int)&B_1328 +
             (int)(short)(*(short *)((int)asStack_a + (int)(short)(B_18a << 1)) * 6));
    B_1330 = *(undefined2 *)((int)asStack_a + (int)(short)(B_18a << 1));
    for (local_1c = 0; local_1c < 0x46; local_1c = local_1c + 1) {
      f_61ce(uVar2);
    }
    xbios();
    f_10536();
    asStack_a[2] = asStack_a[2] + 1;
    local_1c = 0xaa;
    while ((B_1432 == 0 && (local_1c != 0))) {
      f_61ce(uVar2);
      local_1c = local_1c + -1;
    }
  }
  f_10598();
  return asStack_a[2] + 0xb;
}


// ---------------------------------------- f_10fa4 @ 00010fa4

undefined2 f_10fa4(undefined4 param_11)

{
  undefined2 uVar1;
  
  if (param_11._0_2_ == 1) {
    uVar1 = 0xa2;
  }
  else if (param_11._0_2_ == 2) {
    uVar1 = 0xc0;
  }
  else if (param_11._0_2_ == 3) {
    uVar1 = 0xb1;
  }
  else {
    uVar1 = 0xd7;
  }
  return uVar1;
}


// ---------------------------------------- f_11004 @ 00011004

void f_11004(undefined4 param_1,undefined4 param_2)

{
  bool bVar1;
  short sVar2;
  short local_6;
  
  bVar1 = true;
  if ((param_1._0_2_ == B_1cf6) &&
     (param_1._2_2_ == *(short *)(&B_196c + (short)(B_1cf6 * 0x28)))) {
    sprintf(B_1352,0x968c /* D_ab0 "- BESIEGED -\n\nSuddenly your home castle is att" */,
                       (short)*(undefined4 *)(&B_1972 + (short)(param_2._0_2_ * 0x28)));
    text_page();
    bVar1 = false;
  }
  if (*(short *)(&B_52 + (short)(param_1._0_2_ * 10)) == param_1._2_2_) {
    f_6fc(param_1._0_2_ * 10 + -0x7476,param_1._2_2_ * 10 + -0x7534);
  }
  else {
    sVar2 = f_f3ea();
    if ((((sVar2 != 0) || (param_1._0_2_ == B_1cf6)) || (param_2._0_2_ == B_1cf6)) &&
       (sVar2 = f_e604(*(undefined2 *)(&B_52 + (short)(param_1._0_2_ * 10))),
       sVar2 != 0)) {
      if (param_1._0_2_ == B_1cf6) {
        if (bVar1) {
          sprintf(B_1352,s___THE_GARRISON___Your_garrison_i_00019738,
                             (short)*(undefined4 *)
                                     ((int)&B_1cdc + (int)(short)(param_1._2_2_ * 0x2e)),
                             (short)*(undefined4 *)(&B_1972 + (short)(param_2._0_2_ * 0x28)));
          text_page();
          local_6 = f_1125c(param_2._0_2_);
        }
        else {
          local_6 = 1;
        }
        *(short *)((int)&B_1cd8 + (int)(short)(param_1._2_2_ * 0x2e)) = param_1._0_2_;
        if (local_6 == 1) {
          f_564(param_1._2_2_);
          f_6fc(param_1._0_2_ * 10 + -0x7476,param_1._2_2_ * 10 + -0x7534);
        }
      }
      else {
        f_564(param_1._2_2_);
        f_6fc(param_1._0_2_ * 10 + -0x7476,param_1._2_2_ * 10 + -0x7534);
        if (param_2._0_2_ == B_1cf6) {
          sprintf(B_1352,0x97a2 /* D_bc6 "Sir %s has returned with his army to defend his " */,
                             (short)*(undefined4 *)(&B_1972 + (short)(param_1._0_2_ * 0x28)));
          text_page();
        }
      }
    }
  }
  return;
}


// ---------------------------------------- f_1125c @ 0001125c

short f_1125c(undefined4 param_1)

{
  undefined2 uVar1;
  ushort uVar2;
  short local_6;
  
  local_6 = 0;
  slot_free();
  f_12538(param_1._2_2_);
  uVar1 = pic_slot();
  uVar2 = pic_slot();
  f_47e2((uint)uVar2 << 0x10,0x54,0x1f,0x54);
  f_48d0(CONCAT22(uVar1,uVar2),0xa8,0x1f,0x54);
  pic_slot(uVar2,CONCAT22(0x100,(param_1._0_2_ + -1) * 8),7,0x67,8);
  stencil_copy();
  slot_free();
  wait_release();
  pointer_show();
  f_5f12(2);
  while ((B_1432 == 0 || (local_6 == 0))) {
    local_6 = f_5f62(0x5b,0x72,5);
  }
  pointer_hide();
  f_123ee();
  f_47e2(uVar2,0x54,0x1f,0x54);
  slot_forget();
  slot_forget();
  return local_6;
}


// ---------------------------------------- f_113c8 @ 000113c8

short f_113c8(undefined4 param_1,undefined2 param_2)

{
  short local_6;
  
  if (param_1._0_2_ == B_1cf6) {
    local_6 = f_119d2(param_1._2_2_);
  }
  else {
    local_6 = f_120d0(param_1._2_2_,param_2);
  }
  B_140c = 0;
  if (9 < local_6) {
    local_6 = f_169e(param_1._2_2_,local_6);
  }
  return local_6;
}


// ---------------------------------------- f_1147c @ 0001147c

void f_1147c(void)

{
  B_18e = 8;
  B_190 = 3;
  B_192 = 1;
  return;
}


// ---------------------------------------- f_11496 @ 00011496

short f_11496(void)

{
  short sVar1;
  
  sVar1 = B_192 + B_190 + B_18e;
  if (sVar1 < 2) {
    sVar1 = 0;
  }
  return sVar1;
}


// ---------------------------------------- f_114cc @ 000114cc

short f_114cc(undefined4 param_1,undefined4 param_2,undefined2 param_3)

{
  bool bVar1;
  undefined2 local_6;
  
  f_47e2(0,0x1b,0x72,0x1b);
  f_48d0(param_3,0,0x71,0x1c);
  f_50fc(3,0x61);
  f_50fc(3,0xab);
  f_50fc(3,0x61);
  f_50fc(3,0xab);
  f_50fc(3,0xab);
  f_50fc(3,0xa0);
  B_18c = B_18c + -1;
  bVar1 = false;
  while (!bVar1) {
    wait_release();
    local_6 = f_116fa();
    if (local_6 == 1) {
      if (B_18e != 0) {
        B_18e = B_18e + -1;
        bVar1 = true;
        f_117a6(B_18e,8);
      }
    }
    else if (local_6 == 2) {
      if (B_190 != 0) {
        B_190 = B_190 + -1;
        bVar1 = true;
        f_117a6(B_190,0xb);
      }
    }
    else if (local_6 == 3) {
      if (B_192 != 0) {
        B_192 = B_192 + -1;
        bVar1 = true;
        f_117a6(B_192,7);
      }
    }
    else {
      bVar1 = true;
    }
  }
  wait_ticks8();
  f_47e2(param_3,0x1b,0x72,0x1b);
  return local_6;
}


// ---------------------------------------- f_116fa @ 000116fa

short f_116fa(void)

{
  undefined2 local_6;
  
  local_6 = 0;
  wait_release();
  pointer_show();
  f_5f12(0xffff0005);
  while ((B_1432 == 0 || (local_6 == 0))) {
    read_mouse();
    if (B_1430 < 0x80) {
      local_6 = f_5f62(0x61,0x86007c,0xb0005);
    }
    else {
      local_6 = f_5f62(0x82,0xc4008c,0xb0005);
      if (local_6 != 0) {
        local_6 = local_6 + 3;
      }
    }
  }
  pointer_hide();
  music_stop();
  return local_6;
}


// ---------------------------------------- f_117a6 @ 000117a6

void f_117a6(void)

{
  f_5da0();
  return;
}


// ---------------------------------------- f_117f0 @ 000117f0

short f_117f0(undefined4 param_1)

{
  if ((param_1._0_2_ != 1) && (param_1._0_2_ == 2)) {
    if (param_1._2_2_ != 0) {
      param_1._2_2_ = f_10536();
    }
    if (B_194 < 0x32) {
      B_194 = 10;
    }
    else {
      B_194 = B_194 + -10;
    }
    B_196 = B_196 + -5;
    param_1._0_2_ = param_1._2_2_;
  }
  return param_1._0_2_;
}


// ---------------------------------------- f_11880 @ 00011880

void f_11880(undefined4 param_1,undefined4 param_2)

{
  short sVar1;
  
  if (param_1._0_2_ == 3) {
    if (param_2._0_2_ != 0) {
      sample_play();
    }
    sVar1 = f_5c6c(0xc);
    *(short *)(&B_10c + (short)(param_1._2_2_ * 10)) =
         *(short *)(&B_10c + (short)(param_1._2_2_ * 10)) -
         ((short)(*(short *)(&B_10c + (short)(param_1._2_2_ * 10)) * (sVar1 + 1)) / 100 + 1);
    if (*(short *)(&B_10c + (short)(param_1._2_2_ * 10)) < 0) {
      *(undefined2 *)(&B_10c + (short)(param_1._2_2_ * 10)) = 0;
    }
  }
  return;
}


// ---------------------------------------- f_1192a @ 0001192a

void f_1192a(undefined4 param_1,undefined4 param_2)

{
  short sVar1;
  short sVar2;
  
  if (param_1._0_2_ == 3) {
    if (param_2._0_2_ != 0) {
      sample_play();
    }
    sVar1 = f_11496();
    sVar2 = f_5c6c(0x18);
    *(short *)(&B_10c + (short)(param_1._2_2_ * 10)) =
         *(short *)(&B_10c + (short)(param_1._2_2_ * 10)) -
         sVar1 * (*(short *)(&B_10c + (short)(param_1._2_2_ * 10)) / sVar2);
    if (*(short *)(&B_10c + (short)(param_1._2_2_ * 10)) < 0) {
      *(undefined2 *)(&B_10c + (short)(param_1._2_2_ * 10)) = 0;
    }
  }
  return;
}


// ---------------------------------------- f_119d2 @ 000119d2

undefined2 f_119d2(undefined4 param_1,undefined4 param_2)

{
  undefined2 auStackY_8016 [16376];
  undefined2 uVar1;
  short local_16 [4];
  short local_e;
  undefined2 local_c;
  undefined2 local_a;
  undefined2 local_8;
  short local_6;
  
  B_18c = 7;
  f_11004();
  B_196 = 0x4b;
  B_194 = 100;
  local_6 = 0;
  B_1408 = 0;
  f_33e6();
  local_16[0] = f_11e4c(param_1._2_2_);
  sprintf((short)B_1352,0x97da /* D_bfe "- THE SIEGE -\n\nYou assemble your army and prep" */,
                     (short)*(undefined4 *)(&B_1972 + (short)(param_1._2_2_ * 0x28)));
  text_page();
  local_16[1] = copy_slot();
  show_picture();
  local_16[2] = pic_slot();
  f_1147c(local_16[2]);
  uVar1 = 0;
  B_18a = 1;
  while ((local_6 == 0 && (0 < B_18c))) {
    local_16[3] = f_114cc(param_1._0_2_ * 10 + -0x7476,param_2._0_2_ * 10 + -0x7534,
                               *(undefined2 *)((int)local_16 + (int)(short)(B_18a << 1)),
                               uVar1);
    if (local_16[3] == 1) {
      local_e = 1;
    }
    else if (local_16[3] == 2) {
      local_e = 2;
    }
    else if (local_16[3] == 3) {
      local_e = 3;
    }
    else if (local_16[3] == 4) {
      local_6 = 1;
    }
    if (local_6 == 0) {
      local_8 = f_10cc6();
      local_a = f_10d2e(*(undefined2 *)((int)local_16 + (int)(short)(B_18a << 1)));
      local_c = f_11c88(local_8);
      f_10614(local_c,*(undefined2 *)((int)local_16 + (int)(short)((B_18a ^ 1) << 1)));
      if (local_e == 1) {
        f_117f0(1);
        f_11d62();
        f_11d62();
        f_10598();
      }
      else if (local_e == 2) {
        f_11880(param_2._0_2_);
      }
      else if (local_e == 3) {
        f_1192a(param_2._0_2_);
      }
    }
    wait_ticks8();
  }
  B_1408 = 1;
  f_33e6();
  return B_194;
}


// ---------------------------------------- f_11c88 @ 00011c88

undefined4 f_11c88(undefined4 param_1)

{
  short sVar1;
  int iVar2;
  short sVar3;
  undefined4 uVar4;
  
  uVar4 = 1000;
  f_6df6(1000,(int)param_1._0_2_);
  iVar2 = (int)param_1._2_2_;
  f_6d84(iVar2,uVar4);
  sVar3 = (short)iVar2;
  sVar1 = sVar3 % 10;
  B_198 = sVar3 / 10 + -2;
  if ((sVar3 < (short)(B_196 + -2)) || ((short)(B_196 + 2) < sVar3)) {
    if ((short)(B_196 + -2) < sVar3) {
      if (((short)(B_196 + 2) < sVar3) && (sVar3 < 0x55)) {
        if (B_194 < 0x51) {
          uVar4 = CONCAT22(sVar1,3);
        }
        else {
          uVar4 = CONCAT22(sVar1,2);
        }
      }
      else {
        uVar4 = CONCAT22(sVar1,4);
      }
    }
    else {
      uVar4 = CONCAT22(sVar1,1);
    }
  }
  else {
    uVar4 = CONCAT22(sVar1,2);
  }
  return uVar4;
}


// ---------------------------------------- f_11d62 @ 00011d62

void f_11d62(undefined4 param_11)

{
  undefined2 uVar1;
  short local_6;
  
  uVar1 = pic_slot();
  local_6 = 10 - B_194 / 10;
  if (7 < local_6) {
    local_6 = 7;
  }
  if (local_6 != 0) {
    f_48d0(param_11._0_2_,
                       *(undefined2 *)((int)&B_1074 + (int)(short)((local_6 + 0xcf) * 0xe)));
    f_48d0(param_11._0_2_,0x2a);
  }
  slot_forget(uVar1);
  return;
}


// ---------------------------------------- f_11e4c @ 00011e4c

undefined2 f_11e4c(undefined4 param_1)

{
  undefined2 uVar1;
  short sVar2;
  undefined2 uVar3;
  
  f_33e6();
  f_12384();
  uVar1 = pic_slot();
  sVar2 = f_5b92();
  if (sVar2 == 0) {
    uVar3 = pic_slot();
    f_48d0(uVar3,0xab,0xf,0x72,uVar3,uVar1);
    show_picture();
    uVar1 = pic_slot();
    slot_free();
  }
  else {
    uVar3 = pic_slot();
    f_48d0(uVar3,0x4f,0x14,0x62,uVar3,uVar1);
    show_picture();
    uVar1 = pic_slot();
    slot_free();
  }
  uVar3 = pic_slot();
  f_48d0(uVar1,0x8f,0x38,0x8f);
  f_48d0(uVar1,0x8a,0x3d,0x5f);
  f_48d0(uVar1,0x94,0x33,0x8b);
  f_47e2(0,0x75,0x44,0x75);
  if (param_1._0_2_ == B_1cf6) {
    pic_slot(uVar1,0x69,10,0x9d);
    f_48d0();
  }
  else if (B_194 < 0x5a) {
    sample_play();
    f_10536();
    f_11d62();
    pic_slot();
    f_48d0(uVar1,0x2a,0x31,0x75);
    f_10598();
    slot_free();
  }
  slot_free();
  wait_ticks8();
  show_picture();
  sVar2 = f_5b92();
  if (sVar2 != 0) {
    B_140c = 1;
    B_1414 = uVar3;
  }
  wait_ticks8();
  return uVar1;
}


// ---------------------------------------- f_120d0 @ 000120d0

uint f_120d0(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  short sVar2;
  undefined2 uVar3;
  
  if ((*(short *)(&B_4a + (short)(param_1._0_2_ * 10)) == 0) &&
     (param_1._2_2_ == B_1cf6)) {
    uVar1 = CONCAT22((short)((uint)(param_1._0_2_ * 10) >> 0x10),6);
  }
  else {
    f_11004();
    f_1147c();
    B_196 = 0x4b;
    B_194 = 100;
    while ((sVar2 = f_11496(), sVar2 != 0 && (0 < (short)B_194))) {
      sVar2 = f_122b2();
      f_1222e();
      if (sVar2 == 1) {
        f_117f0(0);
      }
      else if (sVar2 == 2) {
        f_11880(param_2._0_2_);
      }
      else if (sVar2 == 3) {
        f_1192a(param_2._0_2_);
      }
    }
    if ((param_2._0_2_ == *(short *)(&B_52 + (short)(B_1cf6 * 10))) ||
       (*(short *)(&B_196c + (short)(B_1cf6 * 0x28)) == param_2._0_2_)) {
      uVar3 = f_11e4c(param_1._2_2_);
      slot_free(uVar3);
      slot_forget();
      wait_click();
    }
    uVar1 = (uint)B_194;
  }
  return uVar1;
}


// ---------------------------------------- f_1222e @ 0001222e

short f_1222e(undefined4 param_11)

{
  short sVar1;
  
  if (param_11._0_2_ == 1) {
    sVar1 = random();
    if (sVar1 == 0) {
      param_11._0_2_ = 1;
    }
    else {
      param_11._0_2_ = 2;
    }
  }
  else if ((param_11._0_2_ == 3) || (param_11._0_2_ == 2)) {
    sVar1 = random();
    if (sVar1 == 0) {
      param_11._0_2_ = 3;
    }
    else {
      param_11._0_2_ = 1;
    }
  }
  return param_11._0_2_;
}


// ---------------------------------------- f_122b2 @ 000122b2

short f_122b2(void)

{
  bool bVar1;
  short sVar2;
  short local_6;
  
  bVar1 = false;
  while (!bVar1) {
    sVar2 = random();
    local_6 = sVar2 + 1;
    if (local_6 == 1) {
      if (B_18e != 0) {
        B_18e = B_18e + -1;
        bVar1 = true;
      }
    }
    else if (local_6 == 2) {
      if (B_190 != 0) {
        B_190 = B_190 + -1;
        bVar1 = true;
      }
    }
    else if ((local_6 == 3) && (B_192 != 0)) {
      B_192 = B_192 + -1;
      bVar1 = true;
    }
  }
  return local_6;
}


// ---------------------------------------- tune0_opening @ 00012362

void tune0_opening(void)

{
  music_play();
  return;
}


// ---------------------------------------- f_12372 @ 00012372

void f_12372(void)

{
  music_play();
  return;
}


// ---------------------------------------- f_12384 @ 00012384

void f_12384(void)

{
  music_play();
  return;
}


// ---------------------------------------- f_12396 @ 00012396

void f_12396(void)

{
  music_play();
  return;
}


// ---------------------------------------- f_123a8 @ 000123a8

void f_123a8(void)

{
  music_play();
  return;
}


// ---------------------------------------- f_123ba @ 000123ba

void f_123ba(void)

{
  music_play();
  return;
}


// ---------------------------------------- tune1_sherwood @ 000123cc

void tune1_sherwood(void)

{
  music_play();
  return;
}


// ---------------------------------------- f_123de @ 000123de

void f_123de(void)

{
  return;
}


// ---------------------------------------- f_123e6 @ 000123e6

void f_123e6(void)

{
  return;
}


// ---------------------------------------- f_123ee @ 000123ee

void f_123ee(void)

{
  return;
}


// ---------------------------------------- f_123f6 @ 000123f6

void f_123f6(void)

{
  return;
}


// ---------------------------------------- f_123fe @ 000123fe

void f_123fe(void)

{
  return;
}


// ---------------------------------------- f_12406 @ 00012406

void f_12406(void)

{
  return;
}


// ---------------------------------------- f_1240e @ 0001240e

void f_1240e(void)

{
  return;
}


// ---------------------------------------- f_12416 @ 00012416

void f_12416(void)

{
  return;
}


// ---------------------------------------- f_1241e @ 0001241e

void f_1241e(void)

{
  return;
}


// ---------------------------------------- f_12426 @ 00012426

void f_12426(void)

{
  return;
}


// ---------------------------------------- f_1242e @ 0001242e

void f_1242e(void)

{
  return;
}


// ---------------------------------------- f_12436 @ 00012436

void f_12436(void)

{
  return;
}


// ---------------------------------------- f_1243e @ 0001243e

void f_1243e(undefined4 param_11)

{
  undefined2 uVar1;
  
  uVar1 = pic_slot();
  show_picture(uVar1);
  if (param_11._0_2_ == 0xc) {
    B_140c = 1;
  }
  slot_forget();
  wait_click();
  return;
}


// ---------------------------------------- f_12482 @ 00012482

void f_12482(void)

{
  short sVar1;
  
  f_33e6();
  sVar1 = f_5b92();
  if (sVar1 == 0) {
    f_1243e(4);
  }
  else {
    B_1414 = pic_slot();
    f_1243e(4);
  }
  return;
}


// ---------------------------------------- f_124cc @ 000124cc

void f_124cc(void)

{
  short sVar1;
  
  sVar1 = f_5b92();
  if (sVar1 == 0) {
    f_1243e(4);
  }
  else {
    f_1243e(4);
  }
  return;
}


// ---------------------------------------- f_12504 @ 00012504

void f_12504(void)

{
  f_1243e(4);
  return;
}


// ---------------------------------------- f_1251a @ 0001251a

void f_1251a(void)

{
  f_1243e(4);
  return;
}


// ---------------------------------------- f_12530 @ 00012530

void f_12530(void)

{
  return;
}


// ---------------------------------------- f_12538 @ 00012538

void f_12538(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  if (param_1._2_2_ == 9) {
    *(undefined2 *)((int)&B_1cd8 + (int)(short)(param_1._0_2_ * 0x2e)) = 0xffff;
  }
  else {
    *(short *)((int)&B_1cd8 + (int)(short)(param_1._0_2_ * 0x2e)) = param_1._2_2_;
  }
  uVar1 = *(undefined2 *)((int)&B_1cce + (int)(short)(param_1._0_2_ * 0x2e));
  uVar5 = *(undefined2 *)((int)&B_1cca + (int)(short)(param_1._0_2_ * 0x2e));
  uVar4 = *(undefined2 *)((int)&B_1cc6 + (int)(short)(param_1._0_2_ * 0x2e));
  f_f442();
  uVar2 = pic_slot();
  uVar3 = pic_slot();
  wait_ticks8(uVar3,uVar4,uVar5);
  stencil_copy(uVar3,uVar1);
  wait_ticks8();
  stencil_copy(uVar3,uVar1);
  wait_ticks8();
  stencil_copy(uVar3,uVar1);
  wait_ticks8();
  stencil_copy(uVar3,uVar1);
  wait_ticks8();
  f_f4f6(CONCAT22(uVar2,uVar3));
  wait_ticks8();
  slot_forget();
  slot_forget();
  return;
}


// ---------------------------------------- f_1276c @ 0001276c

uint f_1276c(undefined4 param_11)

{
  short sVar1;
  uint in_D0;
  uint uVar2;
  short local_6;
  
  local_6 = 1;
  do {
    if (0x12 < local_6) {
      return in_D0 & 0xffff0000;
    }
    sVar1 = *(short *)((int)&B_1cd8 + (int)(short)(local_6 * 0x2e));
    in_D0 = CONCAT22((short)((uint)(local_6 * 0x2e) >> 0x10),sVar1);
    if (sVar1 == param_11._0_2_) {
      uVar2 = local_6 * 0x2e;
      in_D0 = uVar2 & 0xffff0000;
      if (*(short *)((int)&B_1cd6 + (int)(short)uVar2) == 0) {
        return CONCAT22((short)(uVar2 >> 0x10),local_6);
      }
    }
    local_6 = local_6 + 1;
  } while( true );
}


// ---------------------------------------- f_127c8 @ 000127c8

undefined4 f_127c8(undefined4 param_11)

{
  short sVar2;
  undefined2 uVar3;
  undefined4 uVar1;
  
  sVar2 = *(short *)(&B_4e + (short)(param_11._0_2_ * 10)) / 3;
  *(short *)(&B_4e + (short)(param_11._0_2_ * 10)) =
       *(short *)(&B_4e + (short)(param_11._0_2_ * 10)) - sVar2;
  uVar1 = CONCAT22((short)((uint)(param_11._0_2_ * 10) >> 0x10),sVar2);
  if (sVar2 != 0) {
    f_124cc();
    if (param_11._0_2_ == B_1cf6) {
      sprintf((short)B_1352,0x9d52 /* D_1176 "A Viking raid threatens your lands. Your army re" */);
    }
    else {
      uVar3 = f_ac34();
      sprintf((short)B_1352,0x9dae /* D_11d2 "Sir %s loses %s to a Viking raid." */,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)),
                         uVar3);
    }
    uVar1 = text_page();
  }
  return uVar1;
}


// ---------------------------------------- f_12870 @ 00012870

short f_12870(undefined4 param_11)

{
  short sVar1;
  short local_6;
  
  sVar1 = f_1276c();
  local_6 = sVar1;
  if (*(short *)(&B_52 + (short)(param_11._0_2_ * 10)) == sVar1) {
    *(undefined2 *)((int)&B_1cd8 + (int)(short)(sVar1 * 0x2e)) = 0xffff;
    local_6 = f_1276c();
    *(short *)((int)&B_1cd8 + (int)(short)(sVar1 * 0x2e)) = param_11._0_2_;
  }
  if (local_6 != 0) {
    f_5acc();
    if (B_1cf6 == param_11._0_2_) {
      sprintf(B_1352,0x9dd0 /* D_11f4 "Danes invade England cutting a swath of destruct" */,
                         (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(local_6 * 0x2e)));
    }
    else {
      sprintf(B_1352,s_Danes_invade_and_capture_the_ter_00019e48,
                         (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(local_6 * 0x2e)),
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
    }
    text_page();
    local_6 = B_1cf6;
    if (B_1cf6 == param_11._0_2_) {
      local_6 = f_12538(9);
    }
  }
  return local_6;
}


// ---------------------------------------- f_1296c @ 0001296c

undefined4 f_1296c(undefined4 param_11)

{
  short sVar3;
  int iVar1;
  undefined4 uVar2;
  short local_a;
  short local_6;
  
  sVar3 = f_e47a();
  iVar1 = CONCAT22((short)((uint)(param_11._0_2_ * 10) >> 0x10),
                   *(short *)(&B_52 + (short)(param_11._0_2_ * 10)));
  local_6 = sVar3;
  if (*(short *)(&B_52 + (short)(param_11._0_2_ * 10)) == sVar3) {
    *(undefined2 *)((int)&B_1cd8 + (int)(short)(sVar3 * 0x2e)) = 0xffff;
    local_6 = f_e47a();
    iVar1 = sVar3 * 0x2e;
    *(short *)((int)&B_1cd8 + (int)(short)iVar1) = param_11._0_2_;
  }
  uVar2 = CONCAT22((short)((uint)iVar1 >> 0x10),local_6);
  if (local_6 != 0) {
    local_a = 0;
    while (local_a == 0) {
      sVar3 = f_5baa();
      if (sVar3 == 0) {
        local_a = random();
        local_a = local_a + 4;
      }
      else {
        local_a = B_1cf6;
      }
      sVar3 = f_5c04();
      if (sVar3 != 0) {
        local_a = 0;
      }
    }
    f_618(0);
    f_5acc();
    f_5acc();
    if (local_a == B_1cf6) {
      sprintf(B_1352,s_Fed_up_with_his_tyranny__vassals_00019e82,
                         (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(local_6 * 0x2e)),
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
    }
    else {
      sprintf(B_1352,s_Norman_plotters_plant_seeds_of_u_00019ee2,
                         (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(local_6 * 0x2e)),
                         (short)*(undefined4 *)(&B_1972 + (short)(local_a * 0x28)));
    }
    text_page();
    uVar2 = f_12538(local_a);
  }
  return uVar2;
}


// ---------------------------------------- f_12ad6 @ 00012ad6

void f_12ad6(undefined4 param_11)

{
  short sVar1;
  short local_6;
  
  sVar1 = f_e50a(0,0);
  local_6 = sVar1;
  if (sVar1 == *(short *)(&B_196a + (short)(param_11._0_2_ * 0x28))) {
    *(undefined2 *)((int)&B_1cd8 + (int)(short)(sVar1 * 0x2e)) = 0xffff;
    local_6 = f_e50a(0);
    *(short *)((int)&B_1cd8 + (int)(short)(sVar1 * 0x2e)) = param_11._0_2_;
  }
  if (local_6 == 0) {
    local_6 = *(short *)(&B_196c + (short)(param_11._0_2_ * 0x28));
  }
  *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) =
       *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) -
       *(short *)((int)&B_1cd2 + (int)(short)(local_6 * 0x2e));
  if (*(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) < 0) {
    *(undefined2 *)(&B_195e + (short)(param_11._0_2_ * 0x28)) = 0;
  }
  if (param_11._0_2_ == B_1cf6) {
    f_12504();
    sprintf(B_1352,s_Plotters_cause_uprising_in__s__T_00019f5c,
                       (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(local_6 * 0x2e)),
                       (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
  }
  else {
    sVar1 = f_5b92();
    if (sVar1 == 0) {
      f_124cc();
      sprintf(B_1352,s_Sir__s_tries_to_increase_taxes_i_0001a010,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)),
                         (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(local_6 * 0x2e)));
    }
    else {
      f_12504();
      sprintf(B_1352,s_Plotters_cause_uprising_in__s__T_00019fb4,
                         (short)*(undefined4 *)((int)&B_1cdc + (int)(short)(local_6 * 0x2e)),
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
    }
  }
  text_page();
  return;
}


// ---------------------------------------- f_12c78 @ 00012c78

void f_12c78(undefined4 param_11)

{
  undefined2 uVar1;
  short sVar2;
  
  *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) =
       *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) -
       (*(short *)(&B_1960 + (short)(param_11._0_2_ * 0x28)) >> 1);
  if (param_11._0_2_ == B_1cf6) {
    f_12504();
    uVar1 = f_abdc();
    sprintf(B_1352,0xa06c /* D_1490 "After collecting the taxes, your sheriff is wayl" */,uVar1);
  }
  else {
    sVar2 = f_5b92();
    if (sVar2 == 0) {
      f_1251a();
      uVar1 = f_abdc();
      sprintf(B_1352,s_Robin_s_men_strike_at_the_Norman_0001a13a,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)),
                         uVar1);
    }
    else {
      f_12504();
      uVar1 = f_abdc();
      sprintf(B_1352,s_Norman_outlaws_attack_a_Saxon_ta_0001a0de,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)),
                         uVar1);
    }
  }
  text_page();
  return;
}


// ---------------------------------------- f_12d5a @ 00012d5a

void f_12d5a(undefined4 param_11)

{
  short sVar1;
  
  sVar1 = f_12e06();
  if (sVar1 != 0) {
    if (param_11._0_2_ == B_1cf6) {
      f_12482();
      sprintf((short)B_1352,0xa18c /* D_15b0 "Norman spies sabotage your catapults.  The might" */);
    }
    else {
      sVar1 = f_5baa();
      if (sVar1 == 0) {
        f_12482();
        sprintf(B_1352,0xa248 /* D_166c "Norman spies sabotage catapults.  Sir %s loses a" */,
                           (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
      }
      else {
        f_1251a();
        sprintf(B_1352,0xa1f0 /* D_1614 "Robin and his men raid the castle of %s.  They s" */,
                           (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
      }
    }
    text_page();
  }
  return;
}


// ---------------------------------------- f_12e06 @ 00012e06

undefined4 f_12e06(undefined4 param_11)

{
  short sVar1;
  int iVar2;
  short local_8;
  short local_6;
  
  iVar2 = param_11._0_2_ * 10;
  local_8 = *(short *)(&B_4a + (short)iVar2);
  if (local_8 == 0) {
    for (local_6 = 1; local_6 < 0x13; local_6 = local_6 + 1) {
      sVar1 = *(short *)((int)&B_1cd8 + (int)(short)(local_6 * 0x2e));
      iVar2 = CONCAT22((short)((uint)(local_6 * 0x2e) >> 0x10),sVar1);
      if (sVar1 == param_11._0_2_) {
        local_8 = *(short *)(&B_108 + (short)(local_6 * 10));
        iVar2 = CONCAT22((short)((uint)(local_6 * 10) >> 0x10),local_8);
        if (local_8 != 0) {
          iVar2 = local_6 * 10;
          *(undefined2 *)(&B_108 + (short)iVar2) = 0;
        }
      }
    }
  }
  else {
    iVar2 = param_11._0_2_ * 10;
    *(undefined2 *)(&B_4a + (short)iVar2) = 0;
  }
  return CONCAT22((short)((uint)iVar2 >> 0x10),local_8);
}


// ---------------------------------------- f_12e9c @ 00012e9c

undefined4 f_12e9c(undefined4 param_11)

{
  undefined4 uVar1;
  undefined2 uVar2;
  short sVar3;
  
  uVar1 = f_12f72();
  if ((short)uVar1 != 0) {
    if (param_11._0_2_ == B_1cf6) {
      f_12504();
      uVar2 = f_ac34();
      sprintf(B_1352,0xa28e /* D_16b2 "Plotters lead a  revolt at home.  You lose %s re" */,uVar2);
    }
    else {
      sVar3 = f_5baa();
      if (sVar3 == 0) {
        f_12504();
        uVar2 = f_ac34();
        sprintf(B_1352,s_Rogues_break_into_the_castle_of_S_0001a31c,
                           (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)),
                           uVar2);
      }
      else {
        f_124cc();
        uVar2 = f_ac34();
        sprintf(B_1352,s_Vassals_rise_up_against_Sir__s__H_0001a2d6,
                           (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)),
                           uVar2);
      }
    }
    uVar1 = text_page();
  }
  return uVar1;
}


// ---------------------------------------- f_12f72 @ 00012f72

undefined4 f_12f72(undefined4 param_11)

{
  short sVar1;
  int iVar2;
  
  sVar1 = *(short *)(&B_10c +
                    (short)(*(short *)(&B_196c + (short)(param_11._0_2_ * 0x28)) * 10));
  iVar2 = *(short *)(&B_196c + (short)(param_11._0_2_ * 0x28)) * 10;
  *(short *)(&B_10c + (short)iVar2) = *(short *)(&B_10c + (short)iVar2) - (sVar1 >> 2)
  ;
  return CONCAT22((short)((uint)iVar2 >> 0x10),sVar1 >> 2);
}


// ---------------------------------------- f_12fc0 @ 00012fc0

void f_12fc0(undefined4 param_11)

{
  short sVar1;
  
  if (param_11._0_2_ == B_1cf6) {
    f_1251a();
    *(short *)(&B_195e + (short)(B_1cf6 * 0x28)) =
         *(short *)(&B_195e + (short)(B_1cf6 * 0x28)) + 0x14;
    sprintf((short)B_1352,0xa35e /* D_1782 "Robin sacks a Norman caravan.  He sends 20 gold " */);
  }
  else {
    sVar1 = f_5baa();
    if (sVar1 == 0) {
      f_124cc();
      *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) =
           *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) + 0x14;
      sprintf(B_1352,0xa3e0 /* D_1804 "Loyal vassals of Sir %s send him an annuity of 2" */,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
    }
    else {
      f_12482();
      *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) =
           *(short *)(&B_195e + (short)(param_11._0_2_ * 0x28)) + 0x14;
      sprintf(B_1352,0xa3a8 /* D_17cc "Sir %s melts down a family heirloom for 20 gold " */,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
    }
  }
  text_page();
  return;
}


// ---------------------------------------- f_13092 @ 00013092

void f_13092(undefined4 param_11)

{
  short sVar1;
  
  *(short *)(&B_4c + (short)(param_11._0_2_ * 10)) =
       *(short *)(&B_4c + (short)(param_11._0_2_ * 10)) + 3;
  if (B_1cf6 == param_11._0_2_) {
    f_124cc();
    sprintf((short)B_1352,0xa420 /* D_1844 "Three strong knights arrive, from Germany, to jo" */);
  }
  else {
    sVar1 = f_5b92();
    if (sVar1 == 0) {
      f_12482();
      sprintf(B_1352,0xa4bc /* D_18e0 "Three French knights arrive to join Sir %s and f" */,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
    }
    else {
      f_124cc();
      sprintf(B_1352,0xa476 /* D_189a "Three German knights arrive to join Sir %s and f" */,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
    }
  }
  text_page();
  return;
}


// ---------------------------------------- f_13144 @ 00013144

int f_13144(undefined4 param_11)

{
  int iVar1;
  short sVar2;
  short sVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  short local_6;
  
  iVar1 = param_11._0_2_ * 10;
  if (*(short *)(&B_4e + (short)iVar1) != 0) {
    sVar2 = random();
    local_6 = sVar2 + 1;
    sVar3 = f_5b92();
    if (sVar3 != 0) {
      local_6 = sVar2 + 4;
    }
    iVar1 = f_5c6c(*(short *)(&B_4e + (short)(param_11._0_2_ * 10)) >> 1);
    sVar2 = (short)iVar1;
    if (sVar2 != 0) {
      *(short *)(&B_4e + (short)(local_6 * 10)) =
           sVar2 + *(short *)(&B_4e + (short)(local_6 * 10));
      *(short *)(&B_4e + (short)(param_11._0_2_ * 10)) =
           *(short *)(&B_4e + (short)(param_11._0_2_ * 10)) - sVar2;
      if (param_11._0_2_ == B_1cf6) {
        f_12504();
        uVar5 = (undefined2)*(undefined4 *)(&B_1972 + (short)(local_6 * 0x28));
        uVar4 = f_ac34((short)((uint)*(undefined4 *)
                                                  (&B_1972 + (short)(local_6 * 0x28)) >> 0x10)
                                  );
        sprintf((short)B_1352,0xa502 /* D_1926 "Norman infiltrators sow disention in your ranks." */,uVar4,uVar5);
      }
      else if (local_6 == B_1cf6) {
        f_124cc();
        uVar5 = (undefined2)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28));
        uVar4 = f_ac34((short)((uint)*(undefined4 *)
                                                  (&B_1972 + (short)(param_11._0_2_ * 0x28))
                                          >> 0x10));
        sprintf((short)B_1352,0xa562 /* D_1986 "%s deserted Sir %s's ranks to join your army." */,uVar4,uVar5);
      }
      else {
        sVar2 = f_5b92();
        if (sVar2 != 0) {
          f_12482();
          uVar6 = (undefined2)*(undefined4 *)(&B_1972 + (short)(local_6 * 0x28));
          uVar5 = (undefined2)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28));
          uVar4 = f_ac34((short)((uint)*(undefined4 *)
                                                    (&B_1972 + (short)(param_11._0_2_ * 0x28))
                                            >> 0x10),
                                     (short)((uint)*(undefined4 *)
                                                    (&B_1972 + (short)(local_6 * 0x28)) >>
                                            0x10));
          sprintf(B_1352,0xa590 /* D_19b4 "%s deserted Sir %s's ranks to join the army of %" */,uVar4,uVar5,uVar6);
        }
      }
      iVar1 = text_page();
    }
  }
  return iVar1;
}


// ---------------------------------------- f_132ca @ 000132ca

void f_132ca(void)

{
  B_1090 = 1;
  text_page();
  B_1090 = 0;
  return;
}


// ---------------------------------------- text_page @ 000132e6

ushort text_page(undefined4 param_11)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  short sVar8;
  undefined2 uVar9;
  short sVar10;
  undefined2 uVar11;
  ushort uVar12;
  
  uVar9 = B_1408;
  B_1096 = 0;
  uVar12 = (ushort)(*B_1352 == '\0');
  if (uVar12 == 0) {
    B_1408 = 0;
    B_108e = param_11._0_2_;
    sVar8 = param_11._0_2_ * 8;
    sVar10 = *(short *)((int)&B_496 + (int)(short)(B_1332 * 0x10)) % 0x10;
    uVar1 = *(undefined2 *)((int)&B_494 + (int)(short)(B_1332 * 0x10));
    uVar2 = *(undefined2 *)((int)&B_492 + (int)(short)(B_1332 * 0x10));
    uVar11 = copy_slot();
    pic_slot();
    uVar3 = *(undefined2 *)((int)&B_10c6 + (int)(short)(param_11._0_2_ << 4));
    uVar4 = *(undefined2 *)((int)&B_10c6 + (int)(short)((sVar8 + 1) * 2));
    uVar5 = *(undefined2 *)((int)&B_10c6 + (int)(short)((sVar8 + 3) * 2));
    uVar6 = *(undefined2 *)((int)&B_10c6 + (int)(short)((sVar8 + 5) * 2));
    uVar7 = *(undefined2 *)((int)&B_10c6 + (int)(short)((sVar8 + 7) * 2));
    stencil_copy(uVar11,CONCAT22(uVar3,uVar4),uVar5,uVar6,sVar10,uVar12,
                       *(undefined2 *)((int)&B_10c6 + (int)(short)((sVar8 + 6) * 2)),
                       *(undefined2 *)((int)&B_10c6 + (int)(short)((sVar8 + 4) * 2)),
                       *(undefined2 *)((int)&B_10c6 + (int)(short)((sVar8 + 2) * 2)));
    stencil_copy(uVar11,CONCAT22(uVar3,uVar4),uVar5,uVar6,uVar2);
    stencil_copy(uVar11,CONCAT22(uVar3,uVar4),uVar5,uVar6,uVar1);
    slot_forget();
    text_layout(sVar10,uVar6,uVar7);
    if (param_11._0_2_ == 0) {
      B_1420 = 0x28;
    }
    show_picture();
    slot_free();
    if (B_1090 != 0) {
      wait_ticks8();
    }
    wait_click();
    if (B_1432 != 0) {
      B_1096 = 1;
    }
    if (B_1094 != 0) {
      f_4d6a();
    }
    uVar12 = show_picture();
    B_1420 = 0x42;
  }
  B_1408 = uVar9;
  return uVar12;
}


// ---------------------------------------- text_layout @ 00013580

short text_layout(undefined2 param_1,undefined4 param_2)

{
  short sVar1;
  short *psVar2;
  short asStackY_807a [28];
  short asStackY_8042 [16347];
  char *local_82;
  short local_7e;
  short asStack_7a [25];
  short local_48;
  short local_46;
  short local_44;
  short asStack_42 [25];
  short local_10;
  short local_e;
  short local_c;
  short local_a;
  short local_8;
  short local_6;
  
  local_7e = 0;
  if ((B_108e == 0) || (B_108e == 2)) {
    local_46 = 0x47;
    local_44 = 0xef;
  }
  else {
    local_46 = 0x19;
    local_44 = 0x13f;
  }
  local_48 = local_44 + -0x22;
  local_c = 0;
  asStack_7a[0] = 0;
  asStack_42[0] = 0;
  for (local_82 = B_1352; *local_82 != '\0'; local_82 = local_82 + 1) {
    local_a = (short)*local_82;
    sVar1 = letter_width();
    if (local_a == 10) {
      local_c = local_c + 1;
      *(undefined2 *)((int)asStack_42 + (int)(short)(local_c * 2)) = 0;
      *(undefined2 *)((int)asStack_7a + (int)(short)(local_c << 1)) = 0;
    }
    else {
      psVar2 = (short *)((int)asStack_7a + (int)(short)(local_c << 1));
      *psVar2 = sVar1 + *psVar2;
      if (local_48 <= *(short *)((int)asStack_7a + (int)(short)(local_c << 1))) {
        while (local_a != 0x20) {
          sVar1 = letter_width();
          psVar2 = (short *)((int)asStack_7a + (int)(short)(local_c << 1));
          *psVar2 = *psVar2 - sVar1;
          psVar2 = (short *)((int)asStack_42 + (int)(short)(local_c << 1));
          *psVar2 = *psVar2 + -1;
          local_82 = local_82 + -1;
          local_7e = local_7e + -1;
          local_a = (short)*local_82;
        }
        local_c = local_c + 1;
        *(undefined2 *)((int)asStack_42 + (int)(short)(local_c * 2)) = 0;
        *(undefined2 *)((int)asStack_7a + (int)(short)(local_c << 1)) = 0;
      }
    }
    psVar2 = (short *)((int)asStack_42 + (int)(short)(local_c << 1));
    *psVar2 = *psVar2 + 1;
    local_7e = local_7e + 1;
  }
  local_82 = B_1352;
  local_c = local_c + 1;
  local_46 = local_46 - (short)(local_c * 9) / 2;
  if (local_46 < 6) {
    local_46 = 6;
  }
  local_8 = local_46 + param_2._2_2_;
  for (local_e = 0; local_e < local_c; local_e = local_e + 1) {
    local_6 = (short)(local_44 - *(short *)((int)asStack_7a + (int)(short)(local_e << 1))) / 2 +
              param_2._0_2_;
    for (local_10 = 0; local_10 < *(short *)((int)asStack_42 + (int)(short)(local_e << 1));
        local_10 = local_10 + 1) {
      local_a = (short)*local_82;
      if (local_a != 10) {
        draw_letter(param_1);
      }
      sVar1 = letter_width();
      local_6 = sVar1 + local_6;
      local_82 = local_82 + 1;
    }
    local_8 = local_8 + 9;
  }
  slot_forget();
  if (*B_1352 != '\0') {
    *B_1352 = '\0';
  }
  return local_7e;
}


// ---------------------------------------- f_137fc @ 000137fc

short f_137fc(undefined4 param_1,undefined4 param_2,char *param_3,undefined4 param_4)

{
  char cVar1;
  char *pcVar2;
  char *pcVar3;
  short local_6;
  
  pcVar3 = param_3;
  cVar1 = *param_3;
  param_3 = param_3 + 1;
  while (cVar1 != '\0') {
    letter_width();
    pcVar2 = param_3 + 1;
    cVar1 = *param_3;
    param_3 = pcVar2;
    if ((param_4._0_2_ != 0) && (cVar1 == ' ')) {
      cVar1 = '\0';
    }
  }
  local_6 = (short)*pcVar3;
  param_3 = pcVar3 + 1;
  while (local_6 != 0) {
    draw_letter(param_2._0_2_);
    letter_width();
    pcVar3 = param_3 + 1;
    local_6 = (short)*param_3;
    param_3 = pcVar3;
    if ((param_4._0_2_ != 0) && (local_6 == 0x20)) {
      local_6 = 0;
    }
  }
  return local_6;
}


// ---------------------------------------- letter_width @ 000138fc

undefined2 letter_width(undefined4 param_11)

{
  undefined2 local_6;
  
  if ((param_11._0_2_ < 0x61) || (0x7a < param_11._0_2_)) {
    if ((param_11._0_2_ < 0x41) || (0x5a < param_11._0_2_)) {
      local_6 = 5;
    }
    else {
      local_6 = *(undefined2 *)(&B_117c + (short)(param_11._0_2_ << 1));
    }
  }
  else {
    local_6 = *(undefined2 *)(&B_11f0 + (short)(param_11._0_2_ << 1));
  }
  return local_6;
}


// ---------------------------------------- opening_credits @ 00013962

undefined2 opening_credits(void)

{
  undefined2 uVar1;
  
  B_142c = 0;
  tune0_opening();
  pic_slot();
  show_picture();
  sprintf((short)B_1352,0xaaaa /* D_1ece "Master Designer Software\n\nin association with\" */);
  strcat((short)B_1352,0xaada /* D_1efe "Jack M. Zufelt\nand\nAmerican Equity Resources\n" */);
  strcat((short)B_1352,0xab0a /* D_1f2e "Presents\n\nA\nCinemaware Production" */);
  text_page();
  wait_ticks8();
  wait_release();
  pic_slot();
  show_picture();
  wait_click();
  if (B_1432 == 0) {
    pic_slot();
    show_picture();
    sprintf((short)B_1352,0xab2c /* D_1f50 "Director:   Kellyn Beeck\n\nArt Director:   Jame" */);
    strcat((short)B_1352,0xab62 /* D_1f86 "\n\nComputography:\nRandy Platt and Bill Darrah" */);
    text_page();
    if (B_1096 == 0) {
      sprintf((short)B_1352,0xab90 /* D_1fb4 "Executive Producers:\nRobert and Phyllis Jacob" */);
      strcat((short)B_1352,0xabbe /* D_1fe2 "\n\nProducer:   John Cutter\n\nMusic:   Jim Cuom" */);
      text_page();
      if (B_1096 == 0) {
        sprintf((short)B_1352,0xac14 /* D_2038 "Artists:\n\nJeff Hilbers\nSteve Quinn\nRichard L" */);
        strcat((short)B_1352,0xac82 /* D_20a6 "\n\ncopyright 1986,1987\nMaster Designer Softwar" */);
        text_page();
        if (B_1096 == 0) {
          sprintf((short)B_1352,0xacb2 /* D_20d6 " - THE CAST -\n\nTHE SAXONS\n\nWilfred of Ivanho" */);
          strcat((short)B_1352,0xace2 /* D_2106 "Geoffrey Longsword\nCedric of Rotherwood\nWolfri" */);
          strcat((short)B_1352,0xad1c /* D_2140 "Robin of Locksley" */);
          text_page();
          if (B_1096 == 0) {
            sprintf((short)B_1352,0xad2e /* D_2152 "THE NORMANS\n\nBrian de Bois-Guilbert\nPhilip Ma" */);
            strcat((short)B_1352,0xad64 /* D_2188 "Reginald Font-de-Boeuf\nEdmund the Grim\nRoger F" */);
            text_page();
            if (B_1096 == 0) {
              sprintf((short)B_1352,0xad9e /* D_21c2 "THE LADIES\n\nRebecca of York\nKatherine of Nott" */);
              strcat((short)B_1352,0xadd4 /* D_21f8 "Anne of Lancashire\nRosalind of Bedford" */);
              text_page();
              if (B_1096 == 0) {
                sprintf((short)B_1352,0xadfc /* D_2220 "In the year of our Lord 1149 when the King retur" */);
                strcat((short)B_1352,0xae36 /* D_225a " the Holy Land, he knighted the six great warrio" */);
                strcat((short)B_1352,0xae72 /* D_2296 " carried him to victory over the infidels.  The " */);
                strcat((short)B_1352,0xaeaa /* D_22ce " subjects crowded into the palace to see him gra" */);
                strcat((short)B_1352,0xaee4 /* D_2308 ", wealth and vast dominions to each of the heroe" */);
                text_page();
                if (B_1096 == 0) {
                  sprintf((short)B_1352,0xaf18 /* D_233c "When the knights departed from the palace, five " */);
                  strcat((short)B_1352,0xaf50 /* D_2374 " their new lands.  One of the knights, a Saxon, " */);
                  strcat((short)B_1352,0xaf8c /* D_23b0 " horse toward Sherwood Forest..." */);
                  text_page();
                  if (B_1096 == 0) {
                    uVar1 = 0;
                  }
                  else {
                    uVar1 = 1;
                  }
                }
                else {
                  uVar1 = 1;
                }
              }
              else {
                uVar1 = 1;
              }
            }
            else {
              uVar1 = 1;
            }
          }
          else {
            uVar1 = 1;
          }
        }
        else {
          uVar1 = 1;
        }
      }
      else {
        uVar1 = 1;
      }
    }
    else {
      uVar1 = 1;
    }
  }
  else {
    uVar1 = 1;
  }
  return uVar1;
}


// ---------------------------------------- sherwood @ 00013bf0

short sherwood(void)

{
  undefined2 uVar1;
  short sVar2;
  
  sVar2 = B_142c;
  if (B_142c == 0) {
    tune1_sherwood();
    uVar1 = pic_slot();
    show_picture(uVar1);
    sprintf((short)B_1352,0xafae /* D_23d2 "- SHERWOOD FOREST -\n\nHere you visit your old f" */);
    strcat((short)B_1352,0xb00e /* D_2432 " since you served with Robin and his men, but di" */);
    strcat((short)B_1352,0xb08a /* D_24ae " the king's life.  The kingdom is in chaos becau" */);
    text_page();
    sprintf((short)B_1352,0xb110 /* D_2534 "Normans are assembling armies, and Saxons will f" */);
    strcat((short)B_1352,0xb174 /* D_2598 " the king and stealing the crown.  Robin tells y" */);
    strcat((short)B_1352,0xb1dc /* D_2600 " like you," he says.  "Only you can save England" */);
    strcat((short)B_1352,0xb210 /* D_2634 "  Robin urges you to raise an army and pledges h" */);
    sVar2 = text_page();
    B_142c = 1;
  }
  return sVar2;
}


// ---------------------------------------- f_13c94 @ 00013c94

void f_13c94(void)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  music_play();
  f_33e6();
  uVar1 = pic_slot();
  uVar2 = pic_slot();
  B_1414 = pic_slot();
  B_140c = 1;
  f_48d0(uVar1,0xec0011,0x23,0x28,uVar2);
  f_48d0(uVar1,0xe90043,0x22,0x2f);
  f_48d0(uVar1,0xca0022,0x12,0xd);
  show_picture();
  wait_click();
  slot_free();
  music_play();
  sprintf((short)B_1352,0xb282 /* D_26a6 "- THE LAST BATTLE -\n\nYour men fought bravely, " */);
  strcat((short)B_1352,0xb374 /* D_2798 "the castle, passing the word to meet in Sherwood" */);
  text_page();
  music_play();
  sprintf((short)B_1352,0xb3de /* D_2802 "   Together with Robin and the men of Sherwood, " */);
  text_page();
  wait_click();
  B_140c = 0;
  xbios();
  f_33e6();
  return;
}


// ---------------------------------------- f_13de0 @ 00013de0

void f_13de0(void)

{
  undefined2 uVar1;
  
  f_33e6();
  pic_slot();
  show_picture();
  music_play();
  sprintf((short)B_1352,0xb4bc /* D_28e0 "FINAL VICTORY\n\nYou have defeated the last enem" */);
  strcat((short)B_1352,0xb4f4 /* D_2918 " land.  Now it is time to crown a new king.  A S" */);
  strcat((short)B_1352,0xb530 /* D_2954 "   Robin and the men of Sherwood accompany you t" */);
  strcat((short)B_1352,0xb56e /* D_2992 " in triumph." */);
  text_page();
  sprintf((short)B_1352,0xb57c /* D_29a0 " Entering the crowded throne room, you recall" */);
  strcat((short)B_1352,0xb5aa /* D_29ce " the scene here so many months ago and remember " */);
  strcat((short)B_1352,0xb5e8 /* D_2a0c " who ruled the kingdom with fairness and compass" */);
  strcat((short)B_1352,0xb61e /* D_2a42 "  Suddenly the crowd is alive with whispers, a r" */);
  strcat((short)B_1352,0xb65e /* D_2a82 " that races through the crowded hall.\n" */);
  strcat((short)B_1352,0xb686 /* D_2aaa ""The crown has been found!"\n" */);
  text_page();
  sprintf((short)B_1352,0xb6a4 /* D_2ac8 "Robin has produced the crown as if by magic.  He" */);
  strcat((short)B_1352,0xb6de /* D_2b02 " "thief" who took the symbol of power after the " */);
  strcat((short)B_1352,0xb716 /* D_2b3a " death.  His men have been guarding the crown in" */);
  strcat((short)B_1352,0xb750 /* D_2b74 " Forest to prevent it from falling into the hand" */);
  strcat((short)B_1352,0xb78a /* D_2bae " Normans." */);
  text_page();
  sprintf((short)B_1352,0xb794 /* D_2bb8 "   Grinning broadly, the noble outlaw turns the " */);
  strcat((short)B_1352,0xb7d0 /* D_2bf4 " to the archbishop, who begins the ceremony that" */);
  strcat((short)B_1352,0xb80c /* D_2c30 " you king of England..." */);
  text_page();
  uVar1 = pic_slot();
  show_picture(uVar1);
  wait_ticks8();
  pic_slot(uVar1,0x40077,0x2a,0x32);
  f_48d0();
  slot_free();
  f_4d6a();
  f_33e6();
  return;
}


// ---------------------------------------- f_13f88 @ 00013f88

void f_13f88(void)

{
  undefined2 uVar1;
  undefined2 local_a;
  undefined2 local_8;
  
  slot_free();
  f_33e6();
  uVar1 = pic_slot();
  pic_slot();
  f_46f6(uVar1,0,199,0,3);
  f_430c(uVar1);
  show_picture();
  pic_slot();
  pic_slot();
  for (local_8 = 0; local_8 < 3; local_8 = local_8 + 1) {
    for (local_a = 0; local_a < 4; local_a = local_a + 1) {
      f_46f6(uVar1,0,199,0,3);
      f_4dee();
    }
  }
  slot_free();
  slot_free();
  slot_free();
  return;
}


// ---------------------------------------- f_1409a @ 0001409a

void f_1409a(undefined4 param_11)

{
  short local_6;
  
  f_33e6();
  for (local_6 = 0; local_6 < 1; local_6 = local_6 + 1) {
    sprintf(B_1352,0xb824 /* D_2c48 "- THE GREATEST TREASURE -\nYou creep into the di" */,
                       (short)*(undefined4 *)
                               ((int)&B_1536 + (int)(short)(param_11._0_2_ * 0x22)));
    strcat((short)B_1352,0xb8dc /* D_2d00 "  She is here!  In a rush of gratitude, she thro" */);
    text_page();
    B_1408 = 0;
    f_143f0();
    wait_click();
    f_14122();
    wait_click();
    f_13f88();
    B_1408 = 1;
  }
  return;
}


// ---------------------------------------- f_14122 @ 00014122

void f_14122(undefined4 param_11)

{
  short sVar1;
  undefined2 auStackY_8008 [16368];
  ushort local_1a;
  short local_18;
  short local_16;
  short local_14;
  short local_12;
  undefined2 local_8 [2];
  
  local_8[0] = pic_slot();
  sVar1 = *(short *)((int)&B_1526 + (int)(short)(param_11._0_2_ * 0x22));
  pic_slot();
  f_48d0(local_8[0],*(undefined2 *)((int)&B_172a + (int)(short)(sVar1 * 0xe)));
  f_48d0(local_8[0],
                     *(undefined2 *)((int)&B_172a + (int)(short)((sVar1 + 1) * 0xe)));
  local_12 = sVar1 + 2;
  show_picture();
  local_8[1] = copy_slot();
  slot_free();
  local_1a = 1;
  wait_ticks8();
  local_16 = 1;
  for (local_14 = 0; local_14 < 5; local_14 = local_14 + 1) {
    while ((local_12 != (short)(sVar1 + 1) && (local_12 != (short)(sVar1 + 7)))) {
      f_48d0(*(undefined2 *)((int)local_8 + (int)(short)(local_1a << 1)),
                         *(undefined2 *)((int)&B_172a + (int)(short)(local_12 * 0xe)));
      show_picture();
      local_1a = (byte)-(local_1a == 0) & 1;
      local_12 = local_16 + local_12;
      for (local_18 = 0; local_18 < 7; local_18 = local_18 + 1) {
        xbios();
      }
    }
    local_16 = -local_16;
    local_12 = local_16 + local_12;
  }
  show_picture();
  slot_free();
  slot_free();
  slot_free();
  return;
}


// ---------------------------------------- f_143f0 @ 000143f0

void f_143f0(void)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  
  f_33e6();
  uVar1 = pic_slot();
  uVar2 = copy_slot();
  uVar3 = pic_slot();
  B_142a = 1;
  f_1493e(0,0,uVar3);
  f_1493e(0,0xa0);
  f_14644(uVar1);
  f_14796(uVar1);
  f_123a8();
  f_1493e(0,0x50);
  f_1493e(0,0xf0);
  f_14644(uVar2);
  f_14796(uVar2);
  f_1493e(uVar1,0x38);
  f_1493e(uVar1,0xbd);
  f_1493e(0,0);
  f_1493e(0,0xa0);
  f_14644(uVar1);
  f_14796(uVar1);
  f_1493e(uVar2,0x3b);
  f_1493e(uVar2,0xba);
  f_1493e(0,0x50);
  f_1493e(0,0xf0);
  f_14644(uVar2);
  f_14796(uVar2);
  f_1493e(uVar1,0x3e);
  f_1493e(uVar1,0xb7);
  f_14644(uVar1);
  f_14796(uVar1);
  f_1493e(uVar2,0x41);
  f_1493e(uVar2,0xb4);
  f_14644(uVar2);
  f_14796(uVar2);
  f_33e6();
  return;
}


// ---------------------------------------- f_14644 @ 00014644

void f_14644(undefined2 param_1,undefined4 param_2)

{
  short sVar1;
  short sVar2;
  
  sVar2 = param_2._0_2_ * 3 + 0x50;
  f_48d0(param_1,0,0x3e,0x3b);
  sVar1 = param_2._0_2_ + 0x3f;
  param_2._0_2_ = param_2._0_2_ + 0x44;
  f_48d0(param_1,*(undefined2 *)((int)&B_1074 + (int)(short)(sVar1 * 0xe)),
                     *(undefined2 *)((int)&B_1070 + (int)(short)(sVar1 * 0xe)),
                     *(short *)((int)&B_106c + (int)(short)(sVar1 * 0xe)) + 0x3b,sVar1,sVar2);
  f_48d0(param_1,*(undefined2 *)((int)&B_1074 + (int)(short)(param_2._0_2_ * 0xe))
                     ,*(undefined2 *)((int)&B_1070 + (int)(short)(param_2._0_2_ * 0xe)),
                     *(short *)((int)&B_106c + (int)(short)(param_2._0_2_ * 0xe)) + 0x3b);
  return;
}


// ---------------------------------------- f_14796 @ 00014796

void f_14796(undefined4 param_1)

{
  f_48d0(param_1);
  f_48d0(param_1);
  f_48d0(param_1);
  if (B_142a == 0) {
    xbios();
    B_1330 = param_1._2_2_;
  }
  else {
    show_picture();
  }
  B_142a = 0;
  f_4dee();
  return;
}


// ---------------------------------------- f_1493e @ 0001493e

void f_1493e(undefined2 param_1)

{
  f_47e2(param_1,0x37,0x90,0x37);
  return;
}


// ---------------------------------------- f_1496e @ 0001496e

undefined2 f_1496e(undefined4 param_11)

{
  short sVar1;
  undefined2 uVar2;
  short local_c;
  short local_a;
  
  sVar1 = f_15282();
  if (sVar1 == 0) {
    if (param_11._0_2_ == B_1cf6) {
      sprintf((short)B_1352,0xb99e /* D_2dc2 "The lords have just returned home from the last " */);
      text_page();
    }
    uVar2 = 0;
  }
  else if (B_14ae == 1) {
    if (param_11._0_2_ == B_1cf6) {
      sprintf((short)B_1352,0xb9da /* D_2dfe "You may not attend the joust." */);
      text_page();
    }
    uVar2 = 0;
  }
  else {
    sVar1 = f_dcc4(5,0xb9f8 /* D_2e1c "a Joust" */);
    if (sVar1 == 0) {
      uVar2 = 0;
    }
    else {
      B_1408 = 0;
      f_154ca();
      for (local_a = 0; local_a < 3; local_a = local_a + 1) {
        local_c = f_14ab2();
        if (local_c != 1) break;
      }
      if (local_c == 1) {
        pic_slot();
        show_picture();
        sprintf((short)B_1352,0xba00 /* D_2e24 "- THE CHAMPION -\n\nThe day of jousting ends, an" */);
        text_page();
      }
      f_14a9c();
      B_1408 = 1;
      uVar2 = 1;
    }
  }
  return uVar2;
}


// ---------------------------------------- f_14a86 @ 00014a86

void f_14a86(void)

{
  f_1496e();
  return;
}


// ---------------------------------------- f_14a9c @ 00014a9c

void f_14a9c(void)

{
  f_33e6();
  B_149c = B_107a;
  f_123de();
  return;
}


// ---------------------------------------- f_14ab2 @ 00014ab2

undefined4 f_14ab2(undefined4 param_11)

{
  int iVar1;
  short sVar3;
  undefined4 uVar2;
  char *local_12;
  short local_e;
  undefined2 local_c;
  undefined2 local_a;
  short local_8;
  short local_6;
  
  if (param_11._0_2_ == B_1cf6) {
    param_11._0_2_ = f_15bc0();
  }
  sVar3 = f_15164();
  if (sVar3 != 0) {
    sVar3 = f_15164();
    if (sVar3 != 0) {
      uVar2 = f_15022();
      local_6 = (short)uVar2;
      goto LAB_00014b26;
    }
  }
  local_6 = 2;
  sprintf((short)B_1352,0xbaca /* D_2eee "You will joust for fame against Sir %s." */,
                     (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
  uVar2 = text_page();
LAB_00014b26:
  if (local_6 == 1) {
    uVar2 = f_14eac((short)((uint)&local_a >> 0x10),(short)((uint)&local_c >> 0x10));
  }
  local_8 = 3;
  B_14ac = 0;
  while (local_8 == 3) {
    local_8 = f_1554e(*(undefined2 *)(&B_1966 + (short)(param_11._0_2_ * 0x28)));
    B_14ac = B_14ac + 1;
    if (((2 < B_14ac) && (local_8 != 1)) && (local_8 != 6)) {
      if (local_8 == 3) {
        sprintf((short)B_1352,0xbaf2 /* D_2f16 "- A NEAR MISS -\n\nYou just miss the mark, but y" */);
      }
      local_8 = 2;
    }
    if ((local_8 == 4) || (local_8 == 5)) {
      sVar3 = random();
      if (sVar3 < *(short *)(&B_1966 + (short)(param_11._0_2_ * 0x28))) {
        local_8 = 2;
      }
      else {
        local_8 = 3;
      }
    }
    for (local_12 = B_1352; *local_12 != '\0'; local_12 = local_12 + 1) {
    }
    if (local_8 == 1) {
      f_16234(0x85);
      f_10536();
      wait_ticks8();
      f_10598();
      sprintf((short)B_1352,0xbb40 /* D_2f64 "The crowd cheers your victory over Sir %s at the" */,
                         (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
      text_page();
      uVar2 = f_151c0(param_11._0_2_,local_c);
    }
    else if (local_8 == 6) {
      f_16234(0x85);
      sprintf((short)B_1352,0xbb78 /* D_2f9c "- DISGRACE -\n\nA low blow slays your opponent's" */);
      *(undefined2 *)(&B_196a + (short)(B_1cf6 * 0x28)) =
           *(undefined2 *)(&B_196c + (short)(B_1cf6 * 0x28));
      *(undefined2 *)(&B_52 + (short)(B_1cf6 * 10)) =
           *(undefined2 *)(&B_196c + (short)(B_1cf6 * 0x28));
      f_151c0(B_1cf6,local_a);
      B_14ae = f_15164();
      for (local_e = 1; local_e < 0x13; local_e = local_e + 1) {
        if ((*(short *)((int)&B_1cd8 + (int)(short)(local_e * 0x2e)) == B_1cf6) &&
           (*(short *)((int)&B_1cd6 + (int)(short)(local_e * 0x2e)) == 0)) {
          *(undefined2 *)((int)&B_1cd8 + (int)(short)(local_e * 0x2e)) = 0xffff;
        }
      }
      sVar3 = f_15164();
      if (sVar3 < B_14ae) {
        for (local_12 = B_1352; *local_12 != '\0'; local_12 = local_12 + 1) {
        }
        sprintf((short)local_12,0xbc2a /* D_304e "  Stripped of your lands, you return to an empty" */);
      }
      B_14ae = 1;
      uVar2 = text_page();
    }
    else if (local_8 == 2) {
      f_16234(0x86);
      sprintf((short)local_12,0xbc64 /* D_3088 "  Thus ends your day in the lists of Ashby. You " */);
      text_page();
      uVar2 = f_151c0(B_1cf6,local_a);
    }
    else {
      local_8 = 3;
      f_16234(0x85);
      sprintf((short)local_12,0xbd16 /* D_313a "  The chargers round the lists to take position " */);
      uVar2 = text_page();
    }
  }
  iVar1 = CONCAT22((short)((uint)uVar2 >> 0x10),param_11._0_2_) << 1;
  *(undefined2 *)(&B_14aa + (short)iVar1) = 1;
  return CONCAT22((short)((uint)iVar1 >> 0x10),local_8);
}


// ---------------------------------------- f_14e64 @ 00014e64

void f_14e64(undefined4 param_11)

{
  short local_6;
  
  for (local_6 = 1; local_6 < 7; local_6 = local_6 + 1) {
    if (local_6 != param_11._0_2_) {
      xbios(*(undefined2 *)((int)&B_1cea + (int)(short)(local_6 << 1)));
    }
  }
  return;
}


// ---------------------------------------- f_14eac @ 00014eac
// decompile failed: 
Low-level Error: Cannot properly adjust input varnodes

// ---------------------------------------- f_15022 @ 00015022

short f_15022(void)

{
  short sVar1;
  
  while( true ) {
    sVar1 = f_1504e();
    if (sVar1 != 3) break;
    f_f1c8();
    f_152ae();
  }
  return sVar1;
}


// ---------------------------------------- f_1504e @ 0001504e

short f_1504e(void)

{
  undefined2 uVar1;
  ushort uVar2;
  undefined2 uVar3;
  short sVar4;
  
  uVar3 = 0;
  uVar1 = pic_slot();
  uVar2 = pic_slot();
  show_picture(uVar2,uVar3);
  f_47e2((uint)uVar2 << 0x10,0x53,0x2e,0x53);
  f_48d0(CONCAT22(uVar1,uVar2),0x5b,0x2e,0x53);
  sVar4 = 0;
  wait_release();
  pointer_show();
  f_5f12(2);
  while ((B_1432 == 0 || (sVar4 == 0))) {
    sVar4 = f_5f62(0x67,0x7e,5);
  }
  pointer_hide();
  f_47e2(uVar2,0x53,0x2e,0x53);
  slot_forget();
  slot_forget();
  return sVar4;
}


// ---------------------------------------- f_15164 @ 00015164

short f_15164(undefined4 param_11)

{
  short local_8;
  short local_6;
  
  local_8 = 0;
  for (local_6 = 1; local_6 < 0x13; local_6 = local_6 + 1) {
    if ((*(short *)((int)&B_1cd8 + (int)(short)(local_6 * 0x2e)) == param_11._0_2_) &&
       (*(short *)((int)&B_1cd6 + (int)(short)(local_6 * 0x2e)) == 0)) {
      local_8 = local_8 + 1;
    }
  }
  return local_8;
}


// ---------------------------------------- f_151c0 @ 000151c0

void f_151c0(short param_1,undefined4 param_2)

{
  if (param_2._0_2_ == 1) {
    f_12538();
    if (*(short *)(&B_52 + (short)(param_1 * 10)) == param_2._2_2_) {
      f_5b0();
    }
  }
  else if (param_2._0_2_ == 2) {
    f_1522c(1);
    f_1522c(0xffff);
  }
  return;
}


// ---------------------------------------- f_1522c @ 0001522c

void f_1522c(undefined4 param_1)

{
  short local_6;
  
  local_6 = param_1._2_2_ + *(short *)(&B_1964 + (short)(param_1._0_2_ * 0x28));
  if (local_6 < 0xb) {
    if (local_6 < 0) {
      local_6 = 0;
    }
  }
  else {
    local_6 = 10;
  }
  *(short *)(&B_1964 + (short)(param_1._0_2_ * 0x28)) = local_6;
  return;
}


// ---------------------------------------- f_15282 @ 00015282

bool f_15282(void)

{
  return B_149c <= (short)(B_107a + -2);
}


// ---------------------------------------- f_152ae @ 000152ae

undefined2 f_152ae(void)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  f_33e6();
  uVar1 = pic_slot();
  uVar2 = pic_slot();
  f_48d0(uVar1,0x17,0x9d,0x1f,uVar2);
  show_picture();
  wait_ticks8();
  uVar2 = copy_slot();
  f_48d0(uVar2,0x7d,0x11,0x7d);
  f_48d0(uVar2,0x30,0x19,0x6f);
  show_picture();
  f_4dee();
  show_picture();
  f_47e2(uVar2,0x7d,0x11,0x7d);
  f_47e2(uVar2,0x6f,0x19,0x6f);
  f_48d0(uVar2,0x5b,0xe,0x5b);
  show_picture();
  f_48d0(uVar2,0x88,0x27,0x93);
  f_4dee();
  f_48d0(uVar2,0x87,0x28,0x92);
  f_4dee();
  f_48d0(uVar2,0x88,0x27,0x93);
  f_4dee();
  show_picture();
  slot_free();
  slot_free();
  return uVar1;
}


// ---------------------------------------- f_154ca @ 000154ca

void f_154ca(undefined4 param_11)

{
  short local_6;
  
  f_565a();
  f_33e6();
  f_123ba();
  for (local_6 = 0; local_6 < 7; local_6 = local_6 + 1) {
    *(undefined2 *)(&B_14aa + (short)(local_6 << 1)) = 0;
  }
  *(undefined2 *)(&B_14aa + (short)(B_1cf6 << 1)) = 1;
  f_1243e(4);
  sprintf(B_1352,0xbe40 /* D_3264 "- THE TOURNAMENT -\n\nSir %s calls the knights t" */,
                     (short)*(undefined4 *)(&B_1972 + (short)(param_11._0_2_ * 0x28)));
  text_page();
  return;
}


// ---------------------------------------- f_1554e @ 0001554e

undefined4 f_1554e(undefined4 param_11)

{
  bool bVar1;
  undefined2 uVar3;
  undefined4 uVar2;
  undefined2 auStackY_8026 [11];
  undefined4 auStackY_8010 [8178];
  short local_34;
  short local_32;
  short local_30;
  ushort local_2c;
  short local_26 [11];
  undefined4 local_10 [3];
  
  f_33e6();
  local_26[0] = pic_slot();
  f_15df6();
  local_26[1] = copy_slot();
  f_47e2(CONCAT22(local_26[0],local_26[1]),0,0xc6,1);
  uVar3 = pic_slot();
  local_10[2] = B_1328;
  local_10[0] = *(undefined4 *)((int)&B_1328 + (int)(short)(local_26[0] * 6));
  local_10[1] = *(undefined4 *)((int)&B_1328 + (int)(short)(local_26[1] * 6));
  f_5cac(99,(short)B_1328,(short)local_10[0]);
  f_48d0(CONCAT22(uVar3,local_26[1]),0x24,0x2f,100);
  show_picture();
  local_30 = 0x72;
  local_2c = 0;
  local_26[10] = 0x65;
  local_26[9] = 0x66;
  while (B_1432 != 0) {
    read_mouse();
  }
  local_26[4] = 0;
  local_26[5] = 0;
  local_26[6] = 0;
  local_26[3] = 10;
  local_26[2] = param_11._0_2_ / 3;
  local_26[7] = 4;
  music_stop();
  f_10536();
  B_142e = 0xa0;
  B_1430 = 100;
  local_34 = 0;
  bVar1 = true;
  while ((local_30 < 0x85 && (bVar1))) {
    if (*(char *)(B_1d20 + 0x135) == '\0') {
      f_10536();
    }
    if (local_30 == (short)(0x84 - local_26[2])) {
      f_10536();
    }
    if (local_34 == 0) {
      if ((local_26[5] == B_142e) && (local_26[4] == B_1430)) {
        local_26[10] = local_26[3] / 3 + local_26[10];
        local_26[9] = local_26[3] + local_26[9];
      }
      else {
        local_26[10] = B_142e / 4 + 0x65;
        local_26[9] = B_1430 / 3 + 0x66;
      }
      if (local_26[9] < 0x66) {
        local_26[9] = 0x66;
        local_26[3] = 10;
      }
      else if (0xa0 < local_26[9]) {
        local_26[9] = 0xa0;
        local_26[3] = -10;
      }
      if (local_26[10] < 0x45) {
        local_26[10] = 0x45;
      }
      else if (0x85 < local_26[10]) {
        local_26[10] = 0x85;
      }
    }
    local_26[5] = B_142e;
    local_26[4] = B_1430;
    for (local_32 = 0; local_32 < 10; local_32 = local_32 + 1) {
      f_61ce();
    }
    f_5d26(99 - local_2c,(short)local_10[2],
                       (short)*(undefined4 *)((int)local_10 + (int)(short)(local_2c << 2)));
    for (local_32 = 0; local_32 < 10; local_32 = local_32 + 1) {
      f_61ce();
    }
    f_48d0(CONCAT22(uVar3,*(undefined2 *)((int)local_26 + (int)(short)(local_2c << 1))),
                       *(undefined2 *)((int)&B_1074 + (int)(short)(local_30 * 0xe)),
                       *(undefined2 *)((int)&B_1070 + (int)(short)(local_30 * 0xe)),
                       *(undefined2 *)((int)&B_106c + (int)(short)(local_30 * 0xe)));
    for (local_32 = 0; local_32 < 5; local_32 = local_32 + 1) {
      f_61ce();
    }
    f_48d0(CONCAT22(uVar3,*(undefined2 *)((int)local_26 + (int)(short)(local_2c << 1))),
                       B_4a4,B_4a0 - (local_26[9] + -0x66),local_26[9]);
    xbios((short)((uint)*(undefined4 *)((int)local_10 + (int)(short)(local_2c << 2)) >>
                              0x10),
                       (short)((uint)*(undefined4 *)((int)local_10 + (int)(short)(local_2c << 2)) >>
                              0x10),0xffff);
    for (local_32 = 0; local_32 < 0x28; local_32 = local_32 + 1) {
      f_61ce();
    }
    local_2c = local_2c ^ 1;
    if ((B_1432 != 0) && (local_34 == 0)) {
      local_34 = local_30;
      if ((short)(0x84 - local_26[2]) < local_30) {
        bVar1 = false;
      }
      else {
        f_10536();
      }
    }
    local_30 = local_30 + 1;
  }
  local_30 = local_30 + -1;
  f_5d26(99 - local_2c,(short)local_10[2],
                     (short)*(undefined4 *)((int)local_10 + (int)(short)(local_2c << 2)));
  f_48d0(CONCAT22(uVar3,*(undefined2 *)((int)local_26 + (int)(short)(local_2c << 1))),
                     *(undefined2 *)((int)&B_1074 + (int)(short)(local_30 * 0xe)),
                     *(undefined2 *)((int)&B_1070 + (int)(short)(local_30 * 0xe)),
                     *(undefined2 *)((int)&B_106c + (int)(short)(local_30 * 0xe)));
  f_48d0(CONCAT22(uVar3,*(undefined2 *)((int)local_26 + (int)(short)(local_2c << 1))),
                     B_4a4,B_4a0 - (local_26[9] + -0x66),local_26[9]);
  show_picture();
  if (((((short)(0x69 - local_26[7]) < local_26[10]) && (local_26[10] < (short)(local_26[7] + 0x69))
       ) && ((short)(0x90 - local_26[7]) < local_26[9])) &&
     (local_26[9] < (short)(local_26[7] + 0x90))) {
    local_26[8] = 1;
  }
  else {
    local_26[8] = 0;
  }
  wait_ticks8();
  f_10598();
  slot_free();
  slot_forget();
  slot_free();
  uVar3 = (undefined2)B_1352;
  if (local_34 == 0) {
    sprintf(uVar3,0xbee8 /* D_330c "- TOO LATE -\n\nA moment's hesitation lets your " */);
    uVar2 = 4;
  }
  else if ((short)(0x84 - local_26[2]) < local_34) {
    if ((short)(local_26[7] + 0x94) < local_26[9]) {
      uVar2 = 6;
    }
    else if ((((short)(local_26[7] + 0x6c) < local_26[10]) ||
             (local_26[10] < (short)(100 - local_26[7]))) ||
            (local_26[9] < (short)(0x8e - local_26[7]))) {
      sprintf(uVar3,0xbf70 /* D_3394 "- A WILD LANCE -\n\nYou swing the lance wildly a" */);
      uVar2 = 2;
    }
    else if (local_26[8] == 0) {
      sprintf(uVar3,0xbfc0 /* D_33e4 "- A NEAR MISS -\n\nThundering together, both kni" */);
      uVar2 = 3;
    }
    else {
      uVar2 = 1;
    }
  }
  else {
    sprintf(uVar3,0xbf30 /* D_3354 "- TOO EARLY -\n\nYour eagerness is wasted on a p" */);
    uVar2 = 5;
  }
  return uVar2;
}


// ---------------------------------------- f_15bc0 @ 00015bc0

undefined4 f_15bc0(void)

{
  int iVar1;
  short asStack_801a [16383];
  undefined4 uStack_1c;
  short asStack_18 [7];
  short local_a;
  short local_8;
  short local_6;
  
  local_a = 0;
  for (local_6 = 1; local_6 < 7; local_6 = local_6 + 1) {
    if (*(short *)(&B_14aa + (short)(local_6 << 1)) == 0) {
      *(short *)((int)asStack_18 + (int)(short)(local_a << 1)) = local_6;
      local_a = local_a + 1;
    }
  }
  while( true ) {
    uStack_1c = 0x15c16;
    iVar1 = f_15c38();
    local_8 = (short)iVar1;
    if ((short)iVar1 <= local_a) break;
    uStack_1c = 0x15c0e;
    f_f1c8();
    uStack_1c = 0x15c12;
    f_33e6();
  }
  return CONCAT22((short)((uint)(iVar1 << 1) >> 0x10),
                  *(undefined2 *)((int)asStack_18 + (short)(iVar1 << 1) + -2));
}


// ---------------------------------------- f_15c38 @ 00015c38

short f_15c38(void)

{
  ushort uVar1;
  undefined2 uVar2;
  short local_a;
  short local_8;
  short local_6;
  
  uVar1 = f_152ae();
  uVar2 = pic_slot();
  pic_slot();
  f_47e2((uint)uVar1 << 0x10,0x17,0x3f,0x17);
  f_48d0(CONCAT22(uVar2,uVar1),0x39,0x3f,0x17);
  local_8 = 0;
  local_6 = 0;
  for (local_a = 1; local_a < 7; local_a = local_a + 1) {
    if (*(short *)(&B_14aa + (short)(local_a << 1)) == 0) {
      f_137fc(CONCAT22(10,local_8 * 8 + 0x20),uVar1,
                   (short)*(undefined4 *)(&B_1972 + (short)(local_a * 0x28)),0x8f);
      local_8 = local_8 + 1;
      local_6 = local_6 + 1;
    }
  }
  f_137fc(CONCAT22(10,local_6 * 8 + 0x20),uVar1,0xc01a /* D_343e "READ MAP" */,0x8f);
  wait_release();
  pointer_show();
  f_5f12(1);
  while ((B_1432 == 0 || (local_6 == 0))) {
    local_6 = f_5f62(0x20,(local_8 + 1) * 8 + 0x1f,5);
  }
  pointer_hide();
  f_47e2(uVar1,0x17,0x3f,0x17);
  slot_forget();
  slot_forget();
  slot_forget();
  return local_6;
}


// ---------------------------------------- f_15df6 @ 00015df6

void f_15df6(void)

{
  undefined2 auStackY_8008 [16370];
  short local_14;
  short local_12;
  short local_e;
  undefined2 local_8 [2];
  
  local_8[0] = pic_slot();
  local_8[1] = copy_slot();
  pic_slot();
  local_12 = 0x57;
  local_14 = 0x6b;
  local_e = 0;
  f_47e2(0,0x4b);
  f_48d0(local_8[1],0xf);
  f_47e2(0,0x5f);
  f_48d0(local_8[1],0xd);
  f_47e2(0,0x5f);
  f_48d0(local_8[0],0xd);
  show_picture();
  while (local_12 < 0x6a) {
    local_12 = local_12 + 1;
    f_4dee();
    f_47e2(0,*(undefined2 *)((int)&B_106c + (int)(short)(local_12 * 0xe)));
    f_48d0(*(undefined2 *)((int)local_8 + (int)(short)(local_e << 1)),
                       *(undefined2 *)((int)&B_1074 + (int)(short)(local_12 * 0xe)));
    if (100 < local_12) {
      local_14 = local_14 + 1;
      f_47e2(0,*(undefined2 *)((int)&B_106c + (int)(short)(local_14 * 0xe)));
      f_48d0(*(undefined2 *)((int)local_8 + (int)(short)(local_e << 1)),
                         *(undefined2 *)((int)&B_1074 + (int)(short)(local_14 * 0xe)));
    }
    show_picture();
    local_e = 1 - local_e;
    if (99 < local_12) {
      f_47e2(*(undefined2 *)((int)local_8 + (int)(short)(local_e * 2)),99);
    }
    f_47e2(*(undefined2 *)((int)local_8 + (int)(short)(local_e * 2)),0);
  }
  slot_free();
  slot_free();
  slot_free();
  return;
}


// ---------------------------------------- f_16234 @ 00016234

void f_16234(undefined4 param_1)

{
  bool bVar1;
  bool bVar2;
  undefined2 uVar3;
  undefined2 auStackY_8014 [2];
  undefined4 auStackY_8010 [8179];
  short sVar4;
  short sVar5;
  undefined2 uVar6;
  short sVar7;
  short local_24;
  undefined2 uVar8;
  short local_20;
  short local_1e;
  ushort local_1a;
  short local_14 [2];
  undefined4 local_10 [3];
  
  local_14[0] = pic_slot();
  local_14[1] = copy_slot();
  uVar3 = pic_slot();
  local_10[2] = B_1328;
  local_10[0] = *(undefined4 *)((int)&B_1328 + (int)(short)(local_14[0] * 6));
  local_10[1] = *(undefined4 *)((int)&B_1328 + (int)(short)(local_14[1] * 6));
  local_1a = 1;
  f_5cac(0x50,(short)B_1328,(short)local_10[0]);
  local_24 = 0x96;
  sVar7 = 0x46;
  f_48d0(CONCAT22(uVar3,local_14[0]),B_92e,B_92a,B_926);
  f_48d0(CONCAT22(uVar3,local_14[0]),B_8a2,B_89e,B_89a);
  show_picture();
  sVar5 = 1;
  sVar4 = 1;
  bVar2 = true;
  local_1e = param_1._2_2_;
  uVar8 = 0x8f;
  local_20 = param_1._0_2_;
  bVar1 = false;
  uVar6 = B_89c;
  f_10536();
  while (sVar5 != 0) {
    f_4dee();
    if ((bVar1) && (*(char *)(B_1d20 + 0x135) == '\0')) {
      bVar1 = true;
      f_10536();
    }
    f_5d26(0x50,(short)local_10[2],
                       (short)*(undefined4 *)((int)local_10 + (int)(short)(local_1a << 2)),sVar4,
                       sVar5,uVar6,sVar7,uVar8);
    f_48d0(CONCAT22(uVar3,*(undefined2 *)((int)local_14 + (int)(short)(local_1a << 1))),
                       *(undefined2 *)((int)&B_1074 + (int)(short)(local_1e * 0xe)),
                       *(undefined2 *)((int)&B_1070 + (int)(short)(local_1e * 0xe)),
                       *(undefined2 *)((int)&B_106c + (int)(short)(local_1e * 0xe)));
    if (bVar2) {
      f_48d0(CONCAT22(uVar3,*(undefined2 *)((int)local_14 + (int)(short)(local_1a << 1))
                                 ),
                         *(undefined2 *)((int)&B_1074 + (int)(short)(local_20 * 0xe)),
                         *(undefined2 *)((int)&B_1070 + (int)(short)(local_20 * 0xe)),
                         *(undefined2 *)((int)&B_106c + (int)(short)(local_20 * 0xe)));
    }
    xbios((short)((uint)*(undefined4 *)((int)local_10 + (int)(short)(local_1a << 2)) >>
                              0x10),
                       (short)((uint)*(undefined4 *)((int)local_10 + (int)(short)(local_1a << 2)) >>
                              0x10),0xffff);
    xbios();
    local_1a = local_1a ^ 1;
    if ((param_1._0_2_ == 0x8f) || (sVar7 < 0x51)) {
      local_20 = local_1a + 0x8f;
    }
    else if (0x50 < sVar7) {
      if (param_1._0_2_ == 0x99) {
        if (local_20 < 0x99) {
          local_20 = 0x99;
        }
        else if (local_20 < 0x9e) {
          local_20 = local_20 + 1;
        }
        else {
          bVar2 = false;
        }
      }
      else {
        if (local_20 == 0x91) {
          f_10536();
          bVar1 = true;
        }
        if (local_20 < 0x98) {
          local_20 = local_20 + 1;
        }
        else {
          local_20 = 0x97;
        }
        if ((local_20 == 0x97) && (sVar4 != 0)) {
          sVar7 = sVar7 + 0x23;
          sVar4 = 0;
        }
      }
    }
    if ((param_1._2_2_ == 0x85) || (0x8b < local_24)) {
      local_1e = local_1a + 0x85;
    }
    else if (local_24 < 0x8c) {
      if (local_1e < 0x8d) {
        local_1e = local_1e + 1;
      }
      else {
        local_1e = 0x8c;
      }
    }
    sVar7 = sVar7 + 5;
    local_24 = local_24 + -5;
    if (local_24 < 0) {
      sVar5 = 0;
    }
  }
  show_picture();
  f_10598();
  slot_free();
  slot_free();
  return;
}

