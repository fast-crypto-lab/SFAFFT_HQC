.syntax unified
.cpu cortex-m4
.fpu fpv4-sp-d16
.thumb
.text

.global gf216v_madd_0xbccc_batch64_asm
.type gf216v_madd_0xbccc_batch64_asm, %function
.align 2
@ gf216v_madd_0xbccc_batch64: 46 XOR, ~111 cyc. x[i]=in[i].
@ r0=out, r1=in. ldm r1! in[0..8] + vldm r1 in[9..15]. GP-cache+Belady.
gf216v_madd_0xbccc_batch64_asm:
    push {r4-r12, lr}
    sub sp, sp, #8
    lsls r2, r2, #6
    add r2, r2, r1
    str r2, [sp, #4]
.Lbccc_batch64_loop:
    ldm r1!, {r5,r6,r7,r8,r9,r10,r11,r12,r14}    @ in[0..8]
    vldm r1, {s9-s15}    @ in[9..15]
    str r1, [sp, #0]
    vmov r2, s13
    eor r2, r2, r14    @ x[13]^=x[8]
    vmov r3, s12
    vmov r4, s15
    eor r4, r4, r3    @ x[15]^=x[12]
    eor r3, r3, r2    @ x[12]^=x[13]
    eor r9, r9, r4    @ x[4]^=x[15]
    vmov s4, r9
    vmov r9, s11
    eor r3, r3, r9    @ x[12]^=x[11]
    eor r9, r9, r7    @ x[11]^=x[2]
    eor r12, r12, r9    @ x[7]^=x[11]
    eor r14, r14, r6    @ x[8]^=x[1]
    eor r6, r6, r5    @ x[1]^=x[0]
    eor r5, r5, r3    @ x[0]^=x[12]
    eor r9, r9, r5    @ x[11]^=x[0]
    ldr r1, [r0, #28]
    eor r1, r1, r9
    str r1, [r0, #28]    @ out[7]
    eor r14, r14, r12    @ x[8]^=x[7]
    eor r5, r5, r4    @ x[0]^=x[15]
    eor r7, r7, r2    @ x[2]^=x[13]
    vmov s12, r3
    vmov r3, s9
    eor r6, r6, r3    @ x[1]^=x[9]
    vmov s11, r9
    vmov r9, s14
    eor r3, r3, r9    @ x[9]^=x[14]
    eor r9, r9, r8    @ x[14]^=x[3]
    eor r2, r2, r10    @ x[13]^=x[5]
    eor r4, r4, r11    @ x[15]^=x[6]
    eor r12, r12, r2    @ x[7]^=x[13]
    ldr r1, [r0, #0]
    eor r1, r1, r12
    str r1, [r0, #0]    @ out[0]
    vmov s6, r11
    vmov r11, s10
    eor r11, r11, r5    @ x[10]^=x[0]
    eor r10, r10, r8    @ x[5]^=x[3]
    eor r8, r8, r6    @ x[3]^=x[1]
    eor r10, r10, r4    @ x[5]^=x[15]
    ldr r1, [r0, #36]
    eor r1, r1, r10
    str r1, [r0, #36]    @ out[9]
    eor r5, r5, r14    @ x[0]^=x[8]
    eor r7, r7, r8    @ x[2]^=x[3]
    ldr r1, [r0, #24]
    eor r1, r1, r7
    str r1, [r0, #24]    @ out[6]
    vmov r7, s4
    eor r14, r14, r7    @ x[8]^=x[4]
    ldr r1, [r0, #56]
    eor r1, r1, r14
    str r1, [r0, #56]    @ out[14]
    eor r8, r8, r7    @ x[3]^=x[4]
    eor r4, r4, r2    @ x[15]^=x[13]
    eor r2, r2, r7    @ x[13]^=x[4]
    eor r7, r7, r3    @ x[4]^=x[9]
    vmov r14, s11
    eor r3, r3, r14    @ x[9]^=x[11]
    vmov r14, s12
    eor r9, r9, r14    @ x[14]^=x[12]
    ldr r1, [r0, #20]
    eor r1, r1, r9
    str r1, [r0, #20]    @ out[5]
    eor r4, r4, r3    @ x[15]^=x[9]
    ldr r1, [r0, #12]
    eor r1, r1, r4
    str r1, [r0, #12]    @ out[3]
    eor r3, r3, r11    @ x[9]^=x[10]
    eor r6, r6, r7    @ x[1]^=x[4]
    eor r8, r8, r12    @ x[3]^=x[7]
    ldr r1, [r0, #48]
    eor r1, r1, r8
    str r1, [r0, #48]    @ out[12]
    vmov r8, s6
    eor r8, r8, r5    @ x[6]^=x[0]
    eor r8, r8, r6    @ x[6]^=x[1]
    ldr r1, [r0, #32]
    eor r1, r1, r8
    str r1, [r0, #32]    @ out[8]
    eor r7, r7, r4    @ x[4]^=x[15]
    ldr r1, [r0, #44]
    eor r1, r1, r7
    str r1, [r0, #44]    @ out[11]
    eor r14, r14, r3    @ x[12]^=x[9]
    ldr r1, [r0, #16]
    eor r1, r1, r14
    str r1, [r0, #16]    @ out[4]
    eor r11, r11, r8    @ x[10]^=x[6]
    ldr r1, [r0, #52]
    eor r1, r1, r11
    str r1, [r0, #52]    @ out[13]
    eor r5, r5, r10    @ x[0]^=x[5]
    ldr r1, [r0, #40]
    eor r1, r1, r5
    str r1, [r0, #40]    @ out[10]
    eor r3, r3, r5    @ x[9]^=x[0]
    ldr r1, [r0, #60]
    eor r1, r1, r3
    str r1, [r0, #60]    @ out[15]
    eor r2, r2, r5    @ x[13]^=x[0]
    ldr r1, [r0, #8]
    eor r1, r1, r2
    str r1, [r0, #8]    @ out[2]
    eor r6, r6, r3    @ x[1]^=x[9]
    ldr r1, [r0, #4]
    eor r1, r1, r6
    str r1, [r0, #4]    @ out[1]
    ldr r1, [sp, #0]
    adds r1, r1, #28
    adds r0, r0, #64
    ldr r2, [sp, #4]
    cmp r1, r2
    bne .Lbccc_batch64_loop
    add sp, sp, #8
    pop {r4-r12, pc}
.size gf216v_madd_0xbccc_batch64_asm, .-gf216v_madd_0xbccc_batch64_asm

.global gf216v_madd_0xbcec_batch64_asm
.type gf216v_madd_0xbcec_batch64_asm, %function
.align 2
@ gf216v_madd_0xbcec_batch64: 47 XOR, ~114 cyc. x[i]=in[i].
@ r0=out, r1=in. ldm r1! in[0..7] + vldm r1 in[8..15]. GP-cache+Belady.
gf216v_madd_0xbcec_batch64_asm:
    push {r4-r12, lr}
    sub sp, sp, #8
    lsls r2, r2, #6
    add r2, r2, r1
    str r2, [sp, #4]
.Lbcec_batch64_loop:
    ldm r1!, {r5,r6,r7,r8,r9,r10,r11,r12}    @ in[0..7]
    vldm r1, {s8-s15}    @ in[8..15]
    str r1, [sp, #0]
    vmov r14, s13
    eor r14, r14, r12    @ x[13]^=x[7]
    eor r11, r11, r14    @ x[6]^=x[13]
    eor r10, r10, r11    @ x[5]^=x[6]
    vmov r2, s12
    eor r9, r9, r2    @ x[4]^=x[12]
    vmov r3, s14
    eor r3, r3, r7    @ x[14]^=x[2]
    eor r5, r5, r8    @ x[0]^=x[3]
    eor r8, r8, r10    @ x[3]^=x[5]
    eor r6, r6, r10    @ x[1]^=x[5]
    vmov r4, s11
    eor r10, r10, r4    @ x[5]^=x[11]
    vmov r2, s15
    eor r2, r2, r14    @ x[15]^=x[13]
    eor r14, r14, r8    @ x[13]^=x[3]
    eor r4, r4, r12    @ x[11]^=x[7]
    eor r4, r4, r9    @ x[11]^=x[4]
    vmov s3, r8
    vmov r8, s8
    eor r7, r7, r8    @ x[2]^=x[8]
    eor r8, r8, r11    @ x[8]^=x[6]
    vmov s11, r4
    vmov r4, s9
    eor r11, r11, r4    @ x[6]^=x[9]
    eor r8, r8, r5    @ x[8]^=x[0]
    eor r9, r9, r5    @ x[4]^=x[0]
    eor r11, r11, r2    @ x[6]^=x[15]
    eor r5, r5, r6    @ x[0]^=x[1]
    eor r2, r2, r3    @ x[15]^=x[14]
    eor r3, r3, r9    @ x[14]^=x[4]
    eor r12, r12, r5    @ x[7]^=x[0]
    eor r5, r5, r4    @ x[0]^=x[9]
    ldr r1, [r0, #60]
    eor r1, r1, r5
    str r1, [r0, #60]    @ out[15]
    vmov s0, r5
    vmov r5, s10
    eor r4, r4, r5    @ x[9]^=x[10]
    eor r5, r5, r10    @ x[10]^=x[5]
    eor r9, r9, r7    @ x[4]^=x[2]
    eor r10, r10, r7    @ x[5]^=x[2]
    ldr r1, [r0, #0]
    eor r1, r1, r10
    str r1, [r0, #0]    @ out[0]
    eor r7, r7, r14    @ x[2]^=x[13]
    vmov s10, r5
    vmov r5, s12
    eor r14, r14, r5    @ x[13]^=x[12]
    ldr r1, [r0, #36]
    eor r1, r1, r14
    str r1, [r0, #36]    @ out[9]
    eor r9, r9, r8    @ x[4]^=x[8]
    ldr r1, [r0, #32]
    eor r1, r1, r9
    str r1, [r0, #32]    @ out[8]
    eor r5, r5, r8    @ x[12]^=x[8]
    ldr r1, [r0, #28]
    eor r1, r1, r5
    str r1, [r0, #28]    @ out[7]
    vmov r9, s11
    eor r6, r6, r9    @ x[1]^=x[11]
    eor r8, r8, r4    @ x[8]^=x[9]
    vmov r5, s3
    eor r4, r4, r5    @ x[9]^=x[3]
    eor r4, r4, r9    @ x[9]^=x[11]
    ldr r1, [r0, #4]
    eor r1, r1, r4
    str r1, [r0, #4]    @ out[1]
    eor r3, r3, r14    @ x[14]^=x[13]
    ldr r1, [r0, #44]
    eor r1, r1, r3
    str r1, [r0, #44]    @ out[11]
    eor r6, r6, r10    @ x[1]^=x[5]
    ldr r1, [r0, #56]
    eor r1, r1, r6
    str r1, [r0, #56]    @ out[14]
    eor r12, r12, r2    @ x[7]^=x[15]
    ldr r1, [r0, #40]
    eor r1, r1, r12
    str r1, [r0, #40]    @ out[10]
    eor r5, r5, r11    @ x[3]^=x[6]
    vmov r6, s0
    eor r7, r7, r6    @ x[2]^=x[0]
    ldr r1, [r0, #24]
    eor r1, r1, r7
    str r1, [r0, #24]    @ out[6]
    eor r5, r5, r7    @ x[3]^=x[2]
    ldr r1, [r0, #8]
    eor r1, r1, r5
    str r1, [r0, #8]    @ out[2]
    eor r8, r8, r12    @ x[8]^=x[7]
    ldr r1, [r0, #16]
    eor r1, r1, r8
    str r1, [r0, #16]    @ out[4]
    eor r11, r11, r3    @ x[6]^=x[14]
    ldr r1, [r0, #12]
    eor r1, r1, r11
    str r1, [r0, #12]    @ out[3]
    eor r9, r9, r5    @ x[11]^=x[3]
    ldr r1, [r0, #48]
    eor r1, r1, r9
    str r1, [r0, #48]    @ out[12]
    vmov r7, s10
    eor r7, r7, r11    @ x[10]^=x[6]
    ldr r1, [r0, #52]
    eor r1, r1, r7
    str r1, [r0, #52]    @ out[13]
    eor r2, r2, r9    @ x[15]^=x[11]
    ldr r1, [r0, #20]
    eor r1, r1, r2
    str r1, [r0, #20]    @ out[5]
    ldr r1, [sp, #0]
    adds r1, r1, #32
    adds r0, r0, #64
    ldr r2, [sp, #4]
    cmp r1, r2
    bne .Lbcec_batch64_loop
    add sp, sp, #8
    pop {r4-r12, pc}
.size gf216v_madd_0xbcec_batch64_asm, .-gf216v_madd_0xbcec_batch64_asm

.global gf216v_madd_0xbc80_batch64_asm
.type gf216v_madd_0xbc80_batch64_asm, %function
.align 2
@ gf216v_madd_0xbc80_batch64: 45 XOR, ~109 cyc. x[i]=in[i].
@ r0=out, r1=in. ldm r1! in[0..11] + vldm r1 in[12..15]. GP-cache+Belady.
gf216v_madd_0xbc80_batch64_asm:
    push {r4-r12, lr}
    sub sp, sp, #8
    lsls r2, r2, #6
    add r2, r2, r1
    str r2, [sp, #4]
.Lbc80_batch64_loop:
    ldm r1!, {r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r14}    @ in[0..11]
    vldm r1, {s12-s15}    @ in[12..15]
    str r1, [sp, #0]
    eor r4, r4, r12    @ x[2]^=x[10]
    eor r9, r9, r6    @ x[7]^=x[4]
    eor r7, r7, r9    @ x[5]^=x[7]
    vmov s0, r2
    vmov r2, s14
    eor r2, r2, r11    @ x[14]^=x[9]
    eor r6, r6, r10    @ x[4]^=x[8]
    eor r3, r3, r11    @ x[1]^=x[9]
    vmov s3, r5
    vmov r5, s13
    eor r6, r6, r5    @ x[4]^=x[13]
    eor r12, r12, r10    @ x[10]^=x[8]
    eor r11, r11, r14    @ x[9]^=x[11]
    vmov s1, r3
    vmov r3, s12
    eor r5, r5, r3    @ x[13]^=x[12]
    eor r2, r2, r8    @ x[14]^=x[6]
    vmov s14, r2
    vmov r2, s15
    eor r10, r10, r2    @ x[8]^=x[15]
    eor r2, r2, r9    @ x[15]^=x[7]
    eor r14, r14, r8    @ x[11]^=x[6]
    eor r5, r5, r11    @ x[13]^=x[9]
    eor r3, r3, r12    @ x[12]^=x[10]
    eor r5, r5, r4    @ x[13]^=x[2]
    eor r14, r14, r6    @ x[11]^=x[4]
    ldr r1, [r0, #0]
    eor r1, r1, r14
    str r1, [r0, #0]    @ out[0]
    eor r8, r8, r4    @ x[6]^=x[2]
    eor r8, r8, r2    @ x[6]^=x[15]
    ldr r1, [r0, #32]
    eor r1, r1, r8
    str r1, [r0, #32]    @ out[8]
    eor r4, r4, r6    @ x[2]^=x[4]
    eor r6, r6, r7    @ x[4]^=x[5]
    eor r10, r10, r7    @ x[8]^=x[5]
    ldr r1, [r0, #8]
    eor r1, r1, r10
    str r1, [r0, #8]    @ out[2]
    vmov r10, s1
    eor r9, r9, r10    @ x[7]^=x[1]
    eor r7, r7, r11    @ x[5]^=x[9]
    eor r9, r9, r5    @ x[7]^=x[13]
    ldr r1, [r0, #56]
    eor r1, r1, r9
    str r1, [r0, #56]    @ out[14]
    vmov r9, s14
    eor r2, r2, r9    @ x[15]^=x[14]
    ldr r1, [r0, #12]
    eor r1, r1, r2
    str r1, [r0, #12]    @ out[3]
    vmov s11, r14
    vmov r14, s3
    eor r10, r10, r14    @ x[1]^=x[3]
    eor r14, r14, r2    @ x[3]^=x[15]
    eor r10, r10, r6    @ x[1]^=x[4]
    ldr r1, [r0, #24]
    eor r1, r1, r10
    str r1, [r0, #24]    @ out[6]
    eor r6, r6, r3    @ x[4]^=x[12]
    vmov r2, s0
    eor r3, r3, r2    @ x[12]^=x[0]
    eor r2, r2, r10    @ x[0]^=x[1]
    eor r5, r5, r9    @ x[13]^=x[14]
    eor r12, r12, r5    @ x[10]^=x[13]
    ldr r1, [r0, #20]
    eor r1, r1, r12
    str r1, [r0, #20]    @ out[5]
    eor r3, r3, r8    @ x[12]^=x[6]
    ldr r1, [r0, #52]
    eor r1, r1, r3
    str r1, [r0, #52]    @ out[13]
    eor r5, r5, r2    @ x[13]^=x[0]
    ldr r1, [r0, #40]
    eor r1, r1, r5
    str r1, [r0, #40]    @ out[10]
    eor r7, r7, r14    @ x[5]^=x[3]
    ldr r1, [r0, #36]
    eor r1, r1, r7
    str r1, [r0, #36]    @ out[9]
    eor r11, r11, r6    @ x[9]^=x[4]
    ldr r1, [r0, #4]
    eor r1, r1, r11
    str r1, [r0, #4]    @ out[1]
    eor r14, r14, r4    @ x[3]^=x[2]
    ldr r1, [r0, #16]
    eor r1, r1, r14
    str r1, [r0, #16]    @ out[4]
    vmov r7, s11
    eor r2, r2, r7    @ x[0]^=x[11]
    eor r2, r2, r12    @ x[0]^=x[10]
    ldr r1, [r0, #48]
    eor r1, r1, r2
    str r1, [r0, #48]    @ out[12]
    eor r6, r6, r3    @ x[4]^=x[12]
    ldr r1, [r0, #44]
    eor r1, r1, r6
    str r1, [r0, #44]    @ out[11]
    eor r9, r9, r2    @ x[14]^=x[0]
    ldr r1, [r0, #28]
    eor r1, r1, r9
    str r1, [r0, #28]    @ out[7]
    eor r4, r4, r9    @ x[2]^=x[14]
    ldr r1, [r0, #60]
    eor r1, r1, r4
    str r1, [r0, #60]    @ out[15]
    ldr r1, [sp, #0]
    adds r1, r1, #16
    adds r0, r0, #64
    ldr r2, [sp, #4]
    cmp r1, r2
    bne .Lbc80_batch64_loop
    add sp, sp, #8
    pop {r4-r12, pc}
.size gf216v_madd_0xbc80_batch64_asm, .-gf216v_madd_0xbc80_batch64_asm

.global gf216v_madd_0xbca0_batch64_asm
.type gf216v_madd_0xbca0_batch64_asm, %function
.align 2
@ gf216v_madd_0xbca0_batch64: 46 XOR, ~110 cyc. x[i]=in[i].
@ r0=out, r1=in. ldm r1! in[0..11] + vldm r1 in[12..15]. GP-cache+Belady.
gf216v_madd_0xbca0_batch64_asm:
    push {r4-r12, lr}
    sub sp, sp, #8
    lsls r2, r2, #6
    add r2, r2, r1
    str r2, [sp, #4]
.Lbca0_batch64_loop:
    ldm r1!, {r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r14}    @ in[0..11]
    vldm r1, {s12-s15}    @ in[12..15]
    str r1, [sp, #0]
    vmov s2, r4
    vmov r4, s15
    eor r9, r9, r4    @ x[7]^=x[15]
    eor r7, r7, r5    @ x[5]^=x[3]
    vmov s5, r7
    vmov r7, s12
    eor r7, r7, r2    @ x[12]^=x[0]
    eor r3, r3, r7    @ x[1]^=x[12]
    eor r7, r7, r11    @ x[12]^=x[9]
    eor r5, r5, r7    @ x[3]^=x[12]
    vmov s3, r5
    vmov r5, s14
    eor r11, r11, r5    @ x[9]^=x[14]
    eor r7, r7, r6    @ x[12]^=x[4]
    eor r6, r6, r14    @ x[4]^=x[11]
    eor r4, r4, r10    @ x[15]^=x[8]
    vmov s12, r7
    vmov r7, s13
    eor r10, r10, r7    @ x[8]^=x[13]
    eor r4, r4, r8    @ x[15]^=x[6]
    ldr r1, [r0, #8]
    eor r1, r1, r4
    str r1, [r0, #8]    @ out[2]
    eor r8, r8, r14    @ x[6]^=x[11]
    eor r8, r8, r5    @ x[6]^=x[14]
    eor r14, r14, r2    @ x[11]^=x[0]
    eor r7, r7, r12    @ x[13]^=x[10]
    eor r2, r2, r11    @ x[0]^=x[9]
    eor r12, r12, r9    @ x[10]^=x[7]
    eor r12, r12, r6    @ x[10]^=x[4]
    eor r11, r11, r9    @ x[9]^=x[7]
    ldr r1, [r0, #12]
    eor r1, r1, r11
    str r1, [r0, #12]    @ out[3]
    eor r9, r9, r3    @ x[7]^=x[1]
    eor r3, r3, r10    @ x[1]^=x[8]
    eor r10, r10, r6    @ x[8]^=x[4]
    ldr r1, [r0, #0]
    eor r1, r1, r10
    str r1, [r0, #0]    @ out[0]
    vmov r10, s2
    eor r6, r6, r10    @ x[4]^=x[2]
    eor r10, r10, r8    @ x[2]^=x[6]
    vmov r11, s5
    eor r8, r8, r11    @ x[6]^=x[5]
    ldr r1, [r0, #36]
    eor r1, r1, r8
    str r1, [r0, #36]    @ out[9]
    vmov s6, r8
    vmov r8, s3
    eor r11, r11, r8    @ x[5]^=x[3]
    eor r5, r5, r14    @ x[14]^=x[11]
    eor r14, r14, r7    @ x[11]^=x[13]
    eor r3, r3, r11    @ x[1]^=x[5]
    ldr r1, [r0, #24]
    eor r1, r1, r3
    str r1, [r0, #24]    @ out[6]
    eor r11, r11, r14    @ x[5]^=x[11]
    ldr r1, [r0, #4]
    eor r1, r1, r11
    str r1, [r0, #4]    @ out[1]
    eor r14, r14, r6    @ x[11]^=x[4]
    eor r7, r7, r2    @ x[13]^=x[0]
    eor r6, r6, r4    @ x[4]^=x[15]
    vmov r4, s12
    eor r4, r4, r3    @ x[12]^=x[1]
    ldr r1, [r0, #28]
    eor r1, r1, r4
    str r1, [r0, #28]    @ out[7]
    eor r12, r12, r10    @ x[10]^=x[2]
    ldr r1, [r0, #32]
    eor r1, r1, r12
    str r1, [r0, #32]    @ out[8]
    eor r7, r7, r12    @ x[13]^=x[10]
    ldr r1, [r0, #52]
    eor r1, r1, r7
    str r1, [r0, #52]    @ out[13]
    eor r2, r2, r6    @ x[0]^=x[4]
    eor r8, r8, r12    @ x[3]^=x[10]
    eor r8, r8, r4    @ x[3]^=x[12]
    ldr r1, [r0, #16]
    eor r1, r1, r8
    str r1, [r0, #16]    @ out[4]
    eor r14, r14, r9    @ x[11]^=x[7]
    ldr r1, [r0, #56]
    eor r1, r1, r14
    str r1, [r0, #56]    @ out[14]
    vmov r3, s6
    eor r9, r9, r3    @ x[7]^=x[6]
    ldr r1, [r0, #60]
    eor r1, r1, r9
    str r1, [r0, #60]    @ out[15]
    eor r2, r2, r11    @ x[0]^=x[5]
    ldr r1, [r0, #44]
    eor r1, r1, r2
    str r1, [r0, #44]    @ out[11]
    eor r6, r6, r9    @ x[4]^=x[7]
    ldr r1, [r0, #48]
    eor r1, r1, r6
    str r1, [r0, #48]    @ out[12]
    eor r10, r10, r4    @ x[2]^=x[12]
    ldr r1, [r0, #20]
    eor r1, r1, r10
    str r1, [r0, #20]    @ out[5]
    eor r5, r5, r8    @ x[14]^=x[3]
    ldr r1, [r0, #40]
    eor r1, r1, r5
    str r1, [r0, #40]    @ out[10]
    ldr r1, [sp, #0]
    adds r1, r1, #16
    adds r0, r0, #64
    ldr r2, [sp, #4]
    cmp r1, r2
    bne .Lbca0_batch64_loop
    add sp, sp, #8
    pop {r4-r12, pc}
.size gf216v_madd_0xbca0_batch64_asm, .-gf216v_madd_0xbca0_batch64_asm
