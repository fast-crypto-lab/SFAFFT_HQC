.syntax unified
.cpu cortex-m4
.fpu fpv4-sp-d16

.global encode_gf2t16_hqc5
.type encode_gf2t16_hqc5, %function
.align 2
encode_gf2t16_hqc5:
    push {r4-r11, lr}
    vmov s14, r1
    vmov s15, r2
    movs r4, #0
    vmov s13, r4
    mov r1, r2
    mov.w r14, #128
.Lencode_half:
    add.w r12, r1, #4096
    ldr r2, [r12, #1024]
    ldr r3, [r12, #3072]
    str r3, [r0, #36]
    ldr r4, [r1, #3072]
    str r4, [r0, #48]
    str r4, [r0, #60]
    eor r5, r3, r2
    str r5, [r0, #56]
    ldr r6, [r1, #0]
    eor r7, r3, r4
    str r7, [r0, #44]
    str r7, [r0, #52]
    ldr r8, [r12, #2048]
    ldr r9, [r12, #0]
    eor r10, r3, r8
    eor r6, r6, r9
    eor r11, r2, r7
    str r11, [r0, #40]
    eor r6, r6, r7
    eor r4, r4, r10
    str r4, [r0, #4]
    ldr r11, [r1, #1024]
    eor r2, r11, r2
    str r2, [r0, #32]
    ldr r4, [r1, #2048]
    eor r7, r4, r7
    eor r7, r7, r5
    str r7, [r0, #28]
    eor r4, r4, r11
    str r4, [r0, #16]
    eor r11, r11, r8
    eor r8, r8, r9
    eor r11, r11, r3
    eor r9, r9, r11
    str r9, [r0, #24]
    eor r11, r11, r7
    str r11, [r0, #20]
    eor r10, r10, r4
    str r10, [r0, #12]
    eor r8, r8, r4
    str r8, [r0, #8]
    str r6, [r0], #64
    add r1, r1, #8
    subs r14, r14, #1
    bne .Lencode_half

    vmov r4, s13
    cmp r4, #0
    bne .Lencode_done
    movs r4, #1
    vmov s13, r4
    vmov r0, s14
    vmov r1, s15
    adds r1, r1, #4
    mov.w r14, #128
    b .Lencode_half
.Lencode_done:
    pop {r4-r11, pc}
.size encode_gf2t16_hqc5, .-encode_gf2t16_hqc5


.global decode_gf2t16_hqc5
.type decode_gf2t16_hqc5, %function
.align 2
decode_gf2t16_hqc5:
    push {r4-r11, lr}
    vmov s14, r0
    vmov s15, r2
    movs r4, #0
    vmov s13, r4
    mov.w r14, #128
.Ldecode_half:
    ldr r2, [r1, #4]
    ldr r3, [r1, #12]
    eor r2, r2, r3
    ldrd r4, r11, [r1, #32]
    ldr r5, [r1, #56]
    eor r4, r4, r5
    ldrd r7, r6, [r1, #44]
    eor r2, r2, r6
    ldrd r8, r10, [r1, #24]
    eor r8, r8, r2
    eor r8, r8, r4
    ldr r9, [r1, #0]
    eor r3, r3, r8
    eor r4, r4, r10
    eor r5, r5, r11
    eor r11, r11, r7
    eor r10, r10, r11
    vmov s0, r10
    ldr r10, [r1, #8]
    eor r2, r2, r5
    vmov s1, r2
    ldr r2, [r1, #20]
    eor r2, r2, r7
    eor r9, r9, r2
    eor r7, r7, r5
    eor r9, r9, r8
    eor r8, r8, r10
    vmov s2, r5
    ldr r5, [r1, #60]
    str r5, [r0, #3072]
    eor r11, r11, r5
    add.w r12, r0, #12288
    str r11, [r12, #3072]
    eor r6, r6, r5
    add.w r12, r0, #8192
    str r6, [r12, #3072]
    eor r11, r8, r11
    str r11, [r12, #0]
    ldr r11, [r1, #16]
    vmov s3, r8
    ldr r8, [r1, #40]
    eor r7, r7, r8
    str r7, [r12, #1024]
    eor r10, r10, r11
    eor r11, r11, r4
    eor r11, r11, r8
    str r11, [r12, #2048]
    eor r8, r8, r6
    eor r10, r10, r7
    eor r9, r9, r8
    ldr r11, [r1, #52]
    eor r8, r8, r11
    add.w r12, r0, #4096
    str r8, [r12, #1024]
    eor r4, r4, r11
    eor r11, r11, r5
    eor r7, r11, r7
    str r7, [r12, #3072]
    eor r3, r3, r11
    eor r2, r2, r4
    eor r10, r10, r2
    str r10, [r12, #0]
    vmov r6, s3
    eor r2, r2, r6
    str r2, [r12, #2048]
    vmov r5, s0
    eor r7, r5, r8
    str r7, [r0, #2048]
    vmov r11, s2
    eor r11, r11, r8
    add.w r12, r0, #12288
    str r11, [r12, #1024]
    eor r3, r3, r10
    str r3, [r12, #0]
    vmov r6, s1
    eor r6, r6, r4
    str r6, [r12, #2048]
    eor r4, r4, r5
    str r4, [r0, #1024]
    str r9, [r0], #8
    add r1, r1, #64
    subs r14, r14, #1
    bne .Ldecode_half

    vmov r4, s13
    cmp r4, #0
    bne .Ldecode_done
    movs r4, #1
    vmov s13, r4
    vmov r0, s14
    adds r0, r0, #4
    vmov r1, s15
    mov.w r14, #128
    b .Ldecode_half
.Ldecode_done:
    pop {r4-r11, pc}
.size decode_gf2t16_hqc5, .-decode_gf2t16_hqc5
