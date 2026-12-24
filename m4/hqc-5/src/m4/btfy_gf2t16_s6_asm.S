	.cpu cortex-m4
	.fpu fpv4-sp-d16
	.align	2
	.global	btfy_gf2t16_s6_asm
	.syntax unified
	.type	btfy_gf2t16_s6_asm, %function
btfy_gf2t16_s6_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r3, r0, #8192
	mov	r8, r0
	add	r4, r0, #4096
.L71:
	ldr	r0, [r4, #20]
	ldr	r10, [r4, #32]
	ldr	r5, [r4, #36]
	ldr	r6, [r4, #48]
	ldr	fp, [r4, #44]
	eor	r7, r6, r5
	vmov	s10, fp
	eor	ip, fp, r10
	ldr	r10, [r8, #48]
	ldr	r1, [r4, #56]
	ldr	lr, [r4, #60]
	eor	r2, r1, r0
	eor	r5, ip, lr
	vmov	s8, r2
	eor	r9, r7, r2
	eor	r0, r5, r9
	eor	r10, r0, r10
	str	r10, [r8, #48]
	eor	r10, r10, r6
	str	r10, [r4, #48]
	vmov	s0, r0
	vmov	s1, r9
	ldr	r10, [r4, #52]
	eor	r0, r10, r1
	eor	r7, r0, r7
	vmov	s5, r0
	ldr	r10, [r4, #28]
	eor	r9, r10, r0
	vmov	s2, r9
	vmov	s7, r10
	eor	r5, r5, r9
	ldr	r9, [r8, #56]
	vmov	s3, r5
	eor	r9, r5, r9
	str	r9, [r8, #56]
	eor	r9, r1, r9
	str	r9, [r4, #56]
	eor	r1, ip, r1
	ldr	r9, [r4, #40]
	ldr	r0, [r4, #24]
	eor	r7, r7, r9
	vmov	s6, r7
	eor	r1, r1, r7
	vmov	s4, r1
	ldr	r9, [r4, #12]
	eor	r5, r9, r1
	vmov	s9, r5
	ldr	r1, [r4, #0]
	eor	r7, r0, r1
	eor	r10, r2, r7
	eor	r10, r10, lr
	ldr	r2, [r8, #24]
	eor	r7, fp, r7
	eor	r2, r2, r10
	eor	r2, r2, r5
	str	r2, [r8, #24]
	eor	r0, r0, r2
	str	r0, [r4, #24]
	ldr	fp, [r8, #20]
	ldr	r2, [r4, #8]
	eor	fp, fp, lr
	eor	r6, r6, r2
	eor	r6, r6, ip
	eor	r0, r9, r6
	eor	r6, r6, r7
	eor	fp, fp, r6
	vmov	s11, r6
	vmov	r6, s7
	ldr	ip, [r4, #16]
	eor	r5, ip, r2
	eor	r2, r5, r0
	eor	fp, fp, r2
	str	fp, [r8, #20]
	eor	fp, r6, r1
	ldr	r6, [r8, #60]
	eor	fp, fp, r6
	eor	fp, fp, r7
	vmov	r7, s5
	eor	r7, r7, r5
	vmov	r6, s6
	eor	fp, fp, r6
	str	fp, [r8, #60]
	eor	fp, fp, lr
	str	fp, [r4, #60]
	eor	r7, r7, r1
	eor	r10, r10, r7
	ldr	lr, [r8]
	ldr	fp, [r8, #4]
	eor	r10, r10, lr
	str	r10, [r8]
	vmov	r5, s3
	eor	fp, fp, r5
	eor	fp, fp, r2
	str	fp, [r8, #4]
	ldr	lr, [r4, #4]
	ldr	r5, [r8, #12]
	eor	fp, fp, lr
	str	fp, [r4, #4]
	eor	r5, r5, r7
	str	r5, [r8, #12]
	eor	r5, r5, r9
	str	r5, [r4, #12]
	vmov	fp, s1
	eor	r10, r10, r1
	str	r10, [r4, #0]
	eor	fp, fp, ip
	vmov	r9, s8
	vmov	r5, s0
	ldr	r2, [r8, #32]
	eor	r6, lr, r6
	eor	lr, lr, r1
	eor	lr, lr, r9
	eor	lr, lr, r5
	vmov	r5, s2
	eor	r2, r6, r2
	str	r2, [r8, #32]
	eor	r7, fp, r0
	eor	r10, lr, r7
	ldr	r1, [r8, #8]
	ldr	r9, [r4, #8]
	eor	r10, r10, r1
	str	r10, [r8, #8]
	eor	r10, r10, r9
	str	r10, [r4, #8]
	vmov	r10, s7
	vmov	r1, s10
	eor	r5, r5, r1
	eor	r5, r5, r6
	ldr	r6, [r4, #32]
	eor	r5, r5, r7
	eor	r6, r6, r2
	str	r6, [r4, #32]
	ldr	r9, [r8, #28]
	ldr	r7, [r8, #40]
	eor	r9, r9, r5
	str	r9, [r8, #28]
	eor	r10, r10, r9
	str	r10, [r4, #28]
	eor	r7, r7, r1
	vmov	r9, s9
	eor	r7, r7, r9
	str	r7, [r8, #40]
	ldr	r9, [r8, #20]
	ldr	r10, [r8, #44]
	ldr	r2, [r8, #52]
	eor	r10, r10, r0
	str	r10, [r8, #44]
	eor	r10, r10, r1
	str	r10, [r4, #44]
	eor	r2, r2, fp
	vmov	r6, s4
	eor	r2, r2, r6
	str	r2, [r8, #52]
	ldr	r6, [r8, #36]
	ldr	r0, [r4, #20]
	ldr	fp, [r4, #52]
	eor	r9, r9, r0
	str	r9, [r4, #20]
	eor	r2, r2, fp
	str	r2, [r4, #52]
	eor	lr, lr, r6
	str	lr, [r8, #36]
	ldr	r0, [r4, #36]
	ldr	r2, [r4, #40]
	eor	lr, lr, r0
	str	lr, [r4, #36]
	eor	r2, r2, r7
	str	r2, [r4, #40]
	vmov	fp, s11
	ldr	r9, [r8, #16]
	eor	r9, r9, fp
	eor	r9, r9, r5
	str	r9, [r8, #16]
	eor	r9, r9, ip
	str	r9, [r4, #16]
	add	r8, r8, #64
	adds	r4, r4, #64
	cmp	r3, r4
	bne	.L71
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	btfy_gf2t16_s6_asm, .-btfy_gf2t16_s6_asm
	.align	2
	.global	ibtfy_gf2t16_s6_asm
	.syntax unified
	.type	ibtfy_gf2t16_s6_asm, %function
ibtfy_gf2t16_s6_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r3, r0, #8192
	mov	r10, r0
	add	fp, r0, #4096
.L75:
	ldr	r7, [r10, #36]
	ldr	lr, [r10, #40]
	ldr	r5, [r10, #48]
	ldr	r2, [r10, #52]
	ldr	r1, [r10, #56]
	ldr	r8, [fp, #36]
	ldr	ip, [fp, #40]
	ldr	r6, [fp, #48]
	ldr	r4, [fp, #52]
	ldr	r0, [fp, #56]
	eors	r0, r0, r1
	str	r0, [fp, #56]
	eors	r4, r4, r2
	str	r4, [fp, #52]
	eors	r4, r4, r0
	eors	r6, r6, r5
	str	r6, [fp, #48]
	eor	r8, r8, r7
	str	r8, [fp, #36]
	eor	r8, r8, r6
	eor	r9, r8, r4
	eor	ip, lr, ip
	str	ip, [fp, #40]
	eor	r9, r9, ip
	ldr	r2, [r10, #32]
	ldr	ip, [r10, #44]
	ldr	r1, [fp, #44]
	eor	r1, r1, ip
	str	r1, [fp, #44]
	ldr	r5, [r10, #12]
	ldr	r7, [fp, #12]
	ldr	ip, [fp, #32]
	eor	ip, ip, r2
	str	ip, [fp, #32]
	eor	ip, ip, r1
	eor	r2, r0, ip
	eor	r2, r2, r9
	eors	r7, r7, r5
	str	r7, [fp, #12]
	eor	r5, r2, r7
	eor	lr, lr, r1
	eor	lr, lr, r5
	str	lr, [r10, #40]
	ldr	lr, [fp, #60]
	vmov	s0, r2
	ldr	r2, [r10, #60]
	eor	lr, r2, lr
	str	lr, [fp, #60]
	vmov	s1, r5
	ldr	r2, [r10, #8]
	ldr	r5, [fp, #8]
	eors	r5, r5, r2
	str	r5, [fp, #8]
	eors	r6, r6, r5
	eor	r6, r6, ip
	eors	r7, r7, r6
	vmov	s2, r6
	ldr	r5, [r10, #20]
	ldr	r6, [fp, #20]
	eors	r6, r6, r5
	str	r6, [fp, #20]
	eors	r6, r6, r0
	eor	r8, r8, r6
	ldr	r0, [r10, #16]
	ldr	r5, [fp, #16]
	eors	r5, r5, r0
	str	r5, [fp, #16]
	eor	r0, r5, r8
	eor	r5, r0, r7
	eor	ip, ip, lr
	eor	r8, r8, ip
	vmov	s3, ip
	ldr	ip, [r10, #4]
	vmov	s4, r0
	ldr	r0, [fp, #4]
	eor	r0, r0, ip
	str	r0, [fp, #4]
	ldr	ip, [fp, #0]
	vmov	s5, lr
	ldr	lr, [r10]
	eor	ip, lr, ip
	str	ip, [fp, #0]
	eor	lr, ip, r0
	eor	lr, lr, r6
	eor	lr, lr, r8
	vmov	s6, r6
	eor	r6, lr, r5
	eors	r6, r6, r2
	str	r6, [r10, #8]
	eor	r0, r9, r0
	ldr	r6, [r10, #28]
	ldr	r2, [fp, #28]
	eors	r2, r2, r6
	str	r2, [fp, #28]
	vmov	s7, lr
	eor	lr, r4, r2
	vmov	s8, r4
	eor	r4, lr, r1
	eors	r4, r4, r0
	eors	r4, r4, r5
	eors	r6, r6, r4
	str	r6, [r10, #28]
	ldr	r5, [r10, #24]
	ldr	r6, [fp, #24]
	eors	r6, r6, r5
	str	r6, [fp, #24]
	eor	r6, ip, r6
	eors	r1, r1, r6
	eor	r2, ip, r2
	vmov	s9, lr
	ldr	lr, [r10, #60]
	eor	r2, r2, lr
	eors	r2, r2, r1
	eor	r2, r2, r9
	str	r2, [r10, #60]
	ldr	lr, [r10, #48]
	ldr	r9, [fp, #8]
	ldr	r2, [fp, #16]
	eor	lr, lr, r8
	str	lr, [r10, #48]
	eor	r9, r9, r2
	eor	r8, r7, r9
	vmov	lr, s2
	eor	lr, lr, r1
	ldr	r2, [r10, #20]
	vmov	r1, s5
	eors	r2, r2, r1
	eor	r2, r2, lr
	eor	r2, r2, r8
	str	r2, [r10, #20]
	vmov	r2, s8
	eor	r9, r9, r2
	eor	r9, r9, ip
	ldr	r2, [r10, #12]
	eor	r2, r9, r2
	str	r2, [r10, #12]
	vmov	ip, s7
	ldr	r2, [r10, #36]
	eor	ip, ip, r2
	str	ip, [r10, #36]
	vmov	r2, s6
	eors	r2, r2, r6
	eors	r2, r2, r1
	eors	r5, r5, r2
	vmov	ip, s1
	eor	r5, r5, ip
	str	r5, [r10, #24]
	ldr	r6, [r10, #44]
	ldr	r1, [r10, #52]
	eors	r6, r6, r7
	str	r6, [r10, #44]
	vmov	ip, s4
	eor	r1, r1, ip
	vmov	r5, s0
	eors	r1, r1, r5
	str	r1, [r10, #52]
	eor	r2, r2, r9
	ldr	r7, [r10]
	eors	r2, r2, r7
	str	r2, [r10]
	ldr	r9, [r10, #4]
	ldr	r6, [r10, #16]
	ldr	ip, [r10, #32]
	ldr	r7, [r10, #56]
	eor	lr, lr, r6
	eor	lr, lr, r4
	str	lr, [r10, #16]
	eor	r0, r0, ip
	str	r0, [r10, #32]
	vmov	r5, s3
	vmov	r1, s9
	eors	r5, r5, r1
	eor	r9, r5, r9
	eor	r9, r9, r8
	str	r9, [r10, #4]
	eors	r5, r5, r7
	str	r5, [r10, #56]
	add	fp, fp, #64
	cmp	r3, fp
	add	r10, r10, #64
	bne	.L75
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	ibtfy_gf2t16_s6_asm, .-ibtfy_gf2t16_s6_asm
	.ident	"GCC: (Arm GNU Toolchain 12.2 (Build arm-12.24)) 12.2.1 20221205"
