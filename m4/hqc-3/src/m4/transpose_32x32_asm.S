.syntax unified
    .cpu cortex-m4
    .thumb
    .text
    .align 2
    .global transpose_32x32_asm
    .thumb_func
    .type transpose_32x32_asm, %function
@ void transpose_32x32_asm(uint32_t *mat)  r0=mat, 32 u32, in-place
@ stage1,2: ldm load (3+3+2) + str store (r0-relative)
@ stage3-5: fused per 8-block (masks in r10/r11/r14)
transpose_32x32_asm:
    push    {r4-r11, lr}

@ ===== stage1: shift16, mask 0xffff0000 =====
    movw    r12, #0x0000
    movt    r12, #0xffff
    ldm     r0, {r1-r8}                   @ mat[0..7]
@ pair with mat[16..23]
    add     r14, r0, #64
    ldm     r14, {r9-r11}                 @ mat[16..18]
    eor     r14, r1, r9, lsl #16
    and     r14, r14, r12
    eor     r1, r1, r14
    eor     r9, r9, r14, lsr #16
    str     r9, [r0, #64]
    eor     r14, r2, r10, lsl #16
    and     r14, r14, r12
    eor     r2, r2, r14
    eor     r10, r10, r14, lsr #16
    str     r10, [r0, #68]
    eor     r14, r3, r11, lsl #16
    and     r14, r14, r12
    eor     r3, r3, r14
    eor     r11, r11, r14, lsr #16
    str     r11, [r0, #72]
    add     r14, r0, #76
    ldm     r14, {r9-r11}                 @ mat[19..21]
    eor     r14, r4, r9, lsl #16
    and     r14, r14, r12
    eor     r4, r4, r14
    eor     r9, r9, r14, lsr #16
    str     r9, [r0, #76]
    eor     r14, r5, r10, lsl #16
    and     r14, r14, r12
    eor     r5, r5, r14
    eor     r10, r10, r14, lsr #16
    str     r10, [r0, #80]
    eor     r14, r6, r11, lsl #16
    and     r14, r14, r12
    eor     r6, r6, r14
    eor     r11, r11, r14, lsr #16
    str     r11, [r0, #84]
    add     r14, r0, #88
    ldm     r14, {r9-r10}                 @ mat[22..23]
    eor     r14, r7, r9, lsl #16
    and     r14, r14, r12
    eor     r7, r7, r14
    eor     r9, r9, r14, lsr #16
    str     r9, [r0, #88]
    eor     r14, r8, r10, lsl #16
    and     r14, r14, r12
    eor     r8, r8, r14
    eor     r10, r10, r14, lsr #16
    str     r10, [r0, #92]
    stm     r0, {r1-r8}                   @ mat[0..7]
@ mat[8..15] with mat[24..31]
    add     r0, r0, #32                   @ -> mat[8]
    ldm     r0, {r1-r8}                   @ mat[8..15]
    add     r14, r0, #64
    ldm     r14, {r9-r11}                 @ mat[24..26]
    eor     r14, r1, r9, lsl #16
    and     r14, r14, r12
    eor     r1, r1, r14
    eor     r9, r9, r14, lsr #16
    str     r9, [r0, #64]
    eor     r14, r2, r10, lsl #16
    and     r14, r14, r12
    eor     r2, r2, r14
    eor     r10, r10, r14, lsr #16
    str     r10, [r0, #68]
    eor     r14, r3, r11, lsl #16
    and     r14, r14, r12
    eor     r3, r3, r14
    eor     r11, r11, r14, lsr #16
    str     r11, [r0, #72]
    add     r14, r0, #76
    ldm     r14, {r9-r11}                 @ mat[27..29]
    eor     r14, r4, r9, lsl #16
    and     r14, r14, r12
    eor     r4, r4, r14
    eor     r9, r9, r14, lsr #16
    str     r9, [r0, #76]
    eor     r14, r5, r10, lsl #16
    and     r14, r14, r12
    eor     r5, r5, r14
    eor     r10, r10, r14, lsr #16
    str     r10, [r0, #80]
    eor     r14, r6, r11, lsl #16
    and     r14, r14, r12
    eor     r6, r6, r14
    eor     r11, r11, r14, lsr #16
    str     r11, [r0, #84]
    add     r14, r0, #88
    ldm     r14, {r9-r10}                 @ mat[30..31]
    eor     r14, r7, r9, lsl #16
    and     r14, r14, r12
    eor     r7, r7, r14
    eor     r9, r9, r14, lsr #16
    str     r9, [r0, #88]
    eor     r14, r8, r10, lsl #16
    and     r14, r14, r12
    eor     r8, r8, r14
    eor     r10, r10, r14, lsr #16
    str     r10, [r0, #92]
    stm     r0, {r1-r8}                   @ mat[8..15]
    sub     r0, r0, #32                   @ restore r0

@ ===== stage2: shift8, mask 0xff00ff00 =====
    movw    r12, #0xff00
    movt    r12, #0xff00
@ mat[0..7] with mat[8..15]
    ldm     r0, {r1-r8}
    add     r14, r0, #32
    ldm     r14, {r9-r11}                 @ mat[8..10]
    eor     r14, r1, r9, lsl #8
    and     r14, r14, r12
    eor     r1, r1, r14
    eor     r9, r9, r14, lsr #8
    str     r9, [r0, #32]
    eor     r14, r2, r10, lsl #8
    and     r14, r14, r12
    eor     r2, r2, r14
    eor     r10, r10, r14, lsr #8
    str     r10, [r0, #36]
    eor     r14, r3, r11, lsl #8
    and     r14, r14, r12
    eor     r3, r3, r14
    eor     r11, r11, r14, lsr #8
    str     r11, [r0, #40]
    add     r14, r0, #44
    ldm     r14, {r9-r11}                 @ mat[11..13]
    eor     r14, r4, r9, lsl #8
    and     r14, r14, r12
    eor     r4, r4, r14
    eor     r9, r9, r14, lsr #8
    str     r9, [r0, #44]
    eor     r14, r5, r10, lsl #8
    and     r14, r14, r12
    eor     r5, r5, r14
    eor     r10, r10, r14, lsr #8
    str     r10, [r0, #48]
    eor     r14, r6, r11, lsl #8
    and     r14, r14, r12
    eor     r6, r6, r14
    eor     r11, r11, r14, lsr #8
    str     r11, [r0, #52]
    add     r14, r0, #56
    ldm     r14, {r9-r10}                 @ mat[14..15]
    eor     r14, r7, r9, lsl #8
    and     r14, r14, r12
    eor     r7, r7, r14
    eor     r9, r9, r14, lsr #8
    str     r9, [r0, #56]
    eor     r14, r8, r10, lsl #8
    and     r14, r14, r12
    eor     r8, r8, r14
    eor     r10, r10, r14, lsr #8
    str     r10, [r0, #60]
@ mat[0..7]: stage3-5 fused
    movw    r10, #0xf0f0
    movt    r10, #0xf0f0
    movw    r11, #0xcccc
    movt    r11, #0xcccc
    movw    r14, #0xaaaa
    movt    r14, #0xaaaa
    eor     r9, r1, r5, lsl #4
    and     r9, r9, r10
    eor     r1, r1, r9
    eor     r5, r5, r9, lsr #4
    eor     r9, r2, r6, lsl #4
    and     r9, r9, r10
    eor     r2, r2, r9
    eor     r6, r6, r9, lsr #4
    eor     r9, r3, r7, lsl #4
    and     r9, r9, r10
    eor     r3, r3, r9
    eor     r7, r7, r9, lsr #4
    eor     r9, r4, r8, lsl #4
    and     r9, r9, r10
    eor     r4, r4, r9
    eor     r8, r8, r9, lsr #4
    eor     r9, r1, r3, lsl #2
    and     r9, r9, r11
    eor     r1, r1, r9
    eor     r3, r3, r9, lsr #2
    eor     r9, r2, r4, lsl #2
    and     r9, r9, r11
    eor     r2, r2, r9
    eor     r4, r4, r9, lsr #2
    eor     r9, r5, r7, lsl #2
    and     r9, r9, r11
    eor     r5, r5, r9
    eor     r7, r7, r9, lsr #2
    eor     r9, r6, r8, lsl #2
    and     r9, r9, r11
    eor     r6, r6, r9
    eor     r8, r8, r9, lsr #2
    eor     r9, r1, r2, lsl #1
    and     r9, r9, r14
    eor     r1, r1, r9
    eor     r2, r2, r9, lsr #1
    eor     r9, r3, r4, lsl #1
    and     r9, r9, r14
    eor     r3, r3, r9
    eor     r4, r4, r9, lsr #1
    eor     r9, r5, r6, lsl #1
    and     r9, r9, r14
    eor     r5, r5, r9
    eor     r6, r6, r9, lsr #1
    eor     r9, r7, r8, lsl #1
    and     r9, r9, r14
    eor     r7, r7, r9
    eor     r8, r8, r9, lsr #1
    stm     r0, {r1-r8}                   @ mat[0..7]
@ mat[8..15]: stage3-5
    add     r0, r0, #32                   @ -> mat[8]
    ldm     r0, {r1-r8}
    eor     r9, r1, r5, lsl #4
    and     r9, r9, r10
    eor     r1, r1, r9
    eor     r5, r5, r9, lsr #4
    eor     r9, r2, r6, lsl #4
    and     r9, r9, r10
    eor     r2, r2, r9
    eor     r6, r6, r9, lsr #4
    eor     r9, r3, r7, lsl #4
    and     r9, r9, r10
    eor     r3, r3, r9
    eor     r7, r7, r9, lsr #4
    eor     r9, r4, r8, lsl #4
    and     r9, r9, r10
    eor     r4, r4, r9
    eor     r8, r8, r9, lsr #4
    eor     r9, r1, r3, lsl #2
    and     r9, r9, r11
    eor     r1, r1, r9
    eor     r3, r3, r9, lsr #2
    eor     r9, r2, r4, lsl #2
    and     r9, r9, r11
    eor     r2, r2, r9
    eor     r4, r4, r9, lsr #2
    eor     r9, r5, r7, lsl #2
    and     r9, r9, r11
    eor     r5, r5, r9
    eor     r7, r7, r9, lsr #2
    eor     r9, r6, r8, lsl #2
    and     r9, r9, r11
    eor     r6, r6, r9
    eor     r8, r8, r9, lsr #2
    eor     r9, r1, r2, lsl #1
    and     r9, r9, r14
    eor     r1, r1, r9
    eor     r2, r2, r9, lsr #1
    eor     r9, r3, r4, lsl #1
    and     r9, r9, r14
    eor     r3, r3, r9
    eor     r4, r4, r9, lsr #1
    eor     r9, r5, r6, lsl #1
    and     r9, r9, r14
    eor     r5, r5, r9
    eor     r6, r6, r9, lsr #1
    eor     r9, r7, r8, lsl #1
    and     r9, r9, r14
    eor     r7, r7, r9
    eor     r8, r8, r9, lsr #1
    stm     r0, {r1-r8}                   @ mat[8..15]

@ lower half mat[16..31]: stage2 + stage3-5
    add     r0, r0, #32                   @ -> mat[16]
    movw    r12, #0xff00
    movt    r12, #0xff00
    ldm     r0, {r1-r8}                   @ mat[16..23]
@ stage2: pair with mat[24..31]
    add     r14, r0, #32
    ldm     r14, {r9-r11}                 @ mat[24..26]
    eor     r14, r1, r9, lsl #8
    and     r14, r14, r12
    eor     r1, r1, r14
    eor     r9, r9, r14, lsr #8
    str     r9, [r0, #32]
    eor     r14, r2, r10, lsl #8
    and     r14, r14, r12
    eor     r2, r2, r14
    eor     r10, r10, r14, lsr #8
    str     r10, [r0, #36]
    eor     r14, r3, r11, lsl #8
    and     r14, r14, r12
    eor     r3, r3, r14
    eor     r11, r11, r14, lsr #8
    str     r11, [r0, #40]
    add     r14, r0, #44
    ldm     r14, {r9-r11}                 @ mat[27..29]
    eor     r14, r4, r9, lsl #8
    and     r14, r14, r12
    eor     r4, r4, r14
    eor     r9, r9, r14, lsr #8
    str     r9, [r0, #44]
    eor     r14, r5, r10, lsl #8
    and     r14, r14, r12
    eor     r5, r5, r14
    eor     r10, r10, r14, lsr #8
    str     r10, [r0, #48]
    eor     r14, r6, r11, lsl #8
    and     r14, r14, r12
    eor     r6, r6, r14
    eor     r11, r11, r14, lsr #8
    str     r11, [r0, #52]
    add     r14, r0, #56
    ldm     r14, {r9-r10}                 @ mat[30..31]
    eor     r14, r7, r9, lsl #8
    and     r14, r14, r12
    eor     r7, r7, r14
    eor     r9, r9, r14, lsr #8
    str     r9, [r0, #56]
    eor     r14, r8, r10, lsl #8
    and     r14, r14, r12
    eor     r8, r8, r14
    eor     r10, r10, r14, lsr #8
    str     r10, [r0, #60]
@ mat[16..23]: stage3-5 fused
    movw    r10, #0xf0f0
    movt    r10, #0xf0f0
    movw    r11, #0xcccc
    movt    r11, #0xcccc
    movw    r14, #0xaaaa
    movt    r14, #0xaaaa
    eor     r9, r1, r5, lsl #4
    and     r9, r9, r10
    eor     r1, r1, r9
    eor     r5, r5, r9, lsr #4
    eor     r9, r2, r6, lsl #4
    and     r9, r9, r10
    eor     r2, r2, r9
    eor     r6, r6, r9, lsr #4
    eor     r9, r3, r7, lsl #4
    and     r9, r9, r10
    eor     r3, r3, r9
    eor     r7, r7, r9, lsr #4
    eor     r9, r4, r8, lsl #4
    and     r9, r9, r10
    eor     r4, r4, r9
    eor     r8, r8, r9, lsr #4
    eor     r9, r1, r3, lsl #2
    and     r9, r9, r11
    eor     r1, r1, r9
    eor     r3, r3, r9, lsr #2
    eor     r9, r2, r4, lsl #2
    and     r9, r9, r11
    eor     r2, r2, r9
    eor     r4, r4, r9, lsr #2
    eor     r9, r5, r7, lsl #2
    and     r9, r9, r11
    eor     r5, r5, r9
    eor     r7, r7, r9, lsr #2
    eor     r9, r6, r8, lsl #2
    and     r9, r9, r11
    eor     r6, r6, r9
    eor     r8, r8, r9, lsr #2
    eor     r9, r1, r2, lsl #1
    and     r9, r9, r14
    eor     r1, r1, r9
    eor     r2, r2, r9, lsr #1
    eor     r9, r3, r4, lsl #1
    and     r9, r9, r14
    eor     r3, r3, r9
    eor     r4, r4, r9, lsr #1
    eor     r9, r5, r6, lsl #1
    and     r9, r9, r14
    eor     r5, r5, r9
    eor     r6, r6, r9, lsr #1
    eor     r9, r7, r8, lsl #1
    and     r9, r9, r14
    eor     r7, r7, r9
    eor     r8, r8, r9, lsr #1
    stm     r0, {r1-r8}                   @ mat[16..23]
@ mat[24..31]: stage3-5
    add     r0, r0, #32                   @ -> mat[24]
    ldm     r0, {r1-r8}
    eor     r9, r1, r5, lsl #4
    and     r9, r9, r10
    eor     r1, r1, r9
    eor     r5, r5, r9, lsr #4
    eor     r9, r2, r6, lsl #4
    and     r9, r9, r10
    eor     r2, r2, r9
    eor     r6, r6, r9, lsr #4
    eor     r9, r3, r7, lsl #4
    and     r9, r9, r10
    eor     r3, r3, r9
    eor     r7, r7, r9, lsr #4
    eor     r9, r4, r8, lsl #4
    and     r9, r9, r10
    eor     r4, r4, r9
    eor     r8, r8, r9, lsr #4
    eor     r9, r1, r3, lsl #2
    and     r9, r9, r11
    eor     r1, r1, r9
    eor     r3, r3, r9, lsr #2
    eor     r9, r2, r4, lsl #2
    and     r9, r9, r11
    eor     r2, r2, r9
    eor     r4, r4, r9, lsr #2
    eor     r9, r5, r7, lsl #2
    and     r9, r9, r11
    eor     r5, r5, r9
    eor     r7, r7, r9, lsr #2
    eor     r9, r6, r8, lsl #2
    and     r9, r9, r11
    eor     r6, r6, r9
    eor     r8, r8, r9, lsr #2
    eor     r9, r1, r2, lsl #1
    and     r9, r9, r14
    eor     r1, r1, r9
    eor     r2, r2, r9, lsr #1
    eor     r9, r3, r4, lsl #1
    and     r9, r9, r14
    eor     r3, r3, r9
    eor     r4, r4, r9, lsr #1
    eor     r9, r5, r6, lsl #1
    and     r9, r9, r14
    eor     r5, r5, r9
    eor     r6, r6, r9, lsr #1
    eor     r9, r7, r8, lsl #1
    and     r9, r9, r14
    eor     r7, r7, r9
    eor     r8, r8, r9, lsr #1
    stm     r0, {r1-r8}                   @ mat[24..31]

    sub     r0, r0, #96                   @ restore r0
    pop     {r4-r11, pc}
    .size transpose_32x32_asm, .-transpose_32x32_asm
