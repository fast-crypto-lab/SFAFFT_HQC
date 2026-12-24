	.cpu cortex-m4
	.fpu fpv4-sp-d16
	.align	2
	.global	btfy_gf2t16_s5_asm
	.syntax unified
	.type	btfy_gf2t16_s5_asm, %function
btfy_gf2t16_s5_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16}
	add	r3, r0, #2048
	mov	r9, r0
	vmov	s7, r0
.L59:
	ldr	ip, [r9, #2080]
	ldr	r8, [r9, #2084]
	ldr	fp, [r9, #2088]
	ldr	r10, [r9, #2092]
	ldr	r0, [r9, #2096]
	ldr	r1, [r9, #2100]
	ldr	r2, [r9, #2104]
	ldr	r7, [r9, #48]
	ldr	r5, [r9, #2056]
	ldr	r6, [r9, #2060]
	ldr	lr, [r9, #2076]
	vmov	s5, ip
	vmov	s1, r1
	ldr	r4, [r9]
	vmov	s8, r5
	vmov	s9, r6
	vmov	s0, fp
	ldr	fp, [r9, #2064]
	ldr	r1, [r9, #2068]
	eor	r7, r7, ip
	vmov	s2, fp
	eor	fp, r0, lr
	eor	lr, fp, r1
	eor	r7, r7, fp
	eor	r1, r2, r8
	eor	r4, r4, r1
	vmov	s4, r4
	vmov	s3, fp
	ldr	fp, [r9, #2072]
	eor	r4, ip, r6
	ldr	r6, [r9, #44]
	eor	ip, r10, lr
	eor	lr, lr, r5
	vmov	r10, s2
	eor	r1, r1, lr
	eor	lr, lr, r10
	ldr	r5, [r9, #60]
	vmov	s12, lr
	eor	r4, r4, ip
	eor	r6, r6, r4
	eor	ip, ip, r5
	vmov	s10, r6
	str	ip, [r9, #60]
	ldr	r5, [r9, #2108]
	eor	r4, r1, r4
	ldr	r6, [r9, #36]
	eor	ip, r5, ip
	str	ip, [r9, #2108]
	eor	r6, r6, r4
	str	r6, [r9, #36]
	eor	r6, r6, r8
	str	r6, [r9, #2084]
	vmov	r6, s1
	eor	r8, r5, r8
	eor	ip, r2, r6
	eor	r5, lr, r5
	vmov	s16, ip
	vmov	s11, r5
	eor	r7, r7, ip
	eor	r4, r4, r5
	str	r7, [r9, #48]
	eor	r7, r0, r7
	vmov	r5, s0
	eor	r0, r0, r10
	eor	lr, r5, r6
	vmov	r5, s3
	eor	r4, r4, ip
	ldr	r10, [r9, #24]
	str	r7, [r9, #2096]
	vmov	s13, r0
	eor	r7, lr, fp
	eor	r5, r5, r7
	eor	lr, lr, r8
	eor	r10, r5, r10
	eor	r10, r10, r1
	str	r10, [r9, #24]
	eor	r10, fp, r10
	str	r10, [r9, #2072]
	ldr	r10, [r9, #56]
	eor	r5, lr, r5
	eor	r10, r10, r0
	eor	r10, r10, r7
	eor	r2, r2, r10
	str	r10, [r9, #56]
	ldr	r10, [r9, #28]
	str	r2, [r9, #2104]
	vmov	r2, s9
	ldr	r1, [r9, #2052]
	eor	r0, ip, r2
	eor	r10, r4, r10
	ldr	r2, [r9, #2076]
	str	r10, [r9, #28]
	eor	r10, r10, r2
	vmov	s15, r0
	eor	lr, r0, lr
	ldr	r2, [r9, #32]
	str	r10, [r9, #2076]
	ldr	r10, [r9, #52]
	vmov	s14, r5
	eor	r2, lr, r2
	eor	r10, r10, r5
	vmov	r5, s5
	vmov	r0, s8
	str	r10, [r9, #52]
	eor	ip, r5, r0
	eor	r10, r10, r6
	str	r2, [r9, #32]
	ldr	r6, [r9, #16]
	eor	ip, ip, r7
	eor	r5, r5, r2
	ldr	r7, [r9, #2048]
	str	r5, [r9, #2080]
	str	r10, [r9, #2100]
	eor	fp, r7, fp
	eor	r8, r8, fp
	vmov	r5, s0
	vmov	r10, s2
	eor	r6, r8, r6
	eor	r6, r6, lr
	eor	r6, r6, r4
	eor	lr, r0, r1
	ldr	r2, [r9, #40]
	str	r6, [r9, #16]
	eor	r8, r8, r2
	vmov	r4, s16
	eor	lr, lr, r4
	eor	r6, r6, r10
	eor	r8, r8, ip
	eor	r5, r5, r8
	str	r8, [r9, #40]
	str	r5, [r9, #2088]
	vmov	r10, s4
	ldr	r5, [r9, #12]
	vmov	r4, s12
	eor	r10, r10, lr
	vmov	r2, s14
	eor	fp, fp, lr
	str	r6, [r9, #2064]
	vmov	r6, s15
	vmov	r8, s13
	eor	lr, lr, r8
	eor	r5, r5, fp
	eor	r10, r10, r6
	eor	r5, r5, r4
	eor	r10, r10, r2
	str	r5, [r9, #12]
	vmov	r6, s9
	str	r10, [r9]
	eor	r7, r7, r10
	str	r7, [r9, #2048]
	vmov	r10, s11
	eor	r10, r10, lr
	ldr	r2, [r9, #4]
	ldr	r7, [r9, #8]
	ldr	r8, [r9, #20]
	eor	r7, r7, r10
	eor	lr, lr, ip
	str	r7, [r9, #8]
	eor	fp, fp, r2
	eor	r1, r1, fp
	str	r1, [r9, #2052]
	ldr	r4, [r9, #2068]
	eor	lr, lr, r8
	str	fp, [r9, #4]
	eor	r5, r5, r6
	vmov	r6, s10
	str	r5, [r9, #2060]
	str	lr, [r9, #20]
	eor	r7, r7, r0
	str	r7, [r9, #2056]
	eor	r6, r6, r10
	ldr	r5, [r9, #2092]
	eor	lr, lr, r4
	str	lr, [r9, #2068]
	str	r6, [r9, #44]
	eor	r6, r6, r5
	str	r6, [r9, #2092]
	add	r9, r9, #64
	cmp	r3, r9
	bne	.L59
	vmov	r0, s7
	add	r3, r0, #6144
	add	fp, r0, #4096
	vmov	s14, r3
.L60:
	ldr	r0, [fp, #2084]
	ldr	r1, [fp, #2088]
	ldr	r2, [fp, #2092]
	ldr	r3, [fp, #2096]
	ldr	r4, [fp, #2100]
	ldr	r5, [fp, #2104]
	ldr	r6, [fp, #2108]
	ldr	r7, [fp, #2068]
	ldr	r8, [fp, #2072]
	ldr	r9, [fp, #2076]
	ldr	r10, [fp, #2080]
	vmov	s2, r9
	eor	lr, r7, r10
	vmov	s0, r7
	vmov	s3, r10
	vmov	s4, r2
	eor	r10, r6, r4
	ldr	r2, [fp, #2056]
	ldr	ip, [fp, #56]
	eor	r7, r3, r8
	eor	lr, lr, r5
	eor	lr, lr, r7
	vmov	s1, lr
	ldr	lr, [fp, #2060]
	ldr	r9, [fp, #2064]
	vmov	s5, r3
	eor	r3, lr, r6
	vmov	s6, lr
	vmov	s7, r1
	eor	lr, r1, r10
	eor	r1, r9, r7
	eor	lr, lr, r1
	eor	lr, lr, ip
	str	lr, [fp, #56]
	eor	lr, lr, r5
	str	lr, [fp, #2104]
	eor	lr, r2, r4
	vmov	s8, r1
	eor	r3, r3, r2
	ldr	r9, [fp, #2052]
	eor	ip, r0, r8
	vmov	s9, r0
	vmov	s10, r2
	vmov	r1, s4
	vmov	r0, s5
	eor	r2, r1, r0
	eor	r2, r2, r6
	vmov	r1, s3
	vmov	s11, r8
	eor	r8, r1, r0
	vmov	r1, s2
	vmov	s12, lr
	eor	lr, r1, r10
	vmov	s13, r10
	ldr	r10, [fp, #52]
	eor	lr, lr, ip
	eor	lr, lr, r10
	eor	r10, r1, r5
	str	lr, [fp, #52]
	eor	lr, lr, r4
	str	lr, [fp, #2100]
	eor	r3, r3, r10
	eor	r3, r3, r7
	ldr	r7, [fp, #0]
	ldr	r4, [fp, #2048]
	eor	r3, r3, r7
	str	r3, [fp, #0]
	eor	r3, r3, r4
	str	r3, [fp, #2048]
	eor	r8, r8, r10
	ldr	r3, [fp, #48]
	vmov	lr, s12
	eor	r8, r8, r3
	vmov	r3, s0
	eor	r7, r3, r10
	str	r8, [fp, #48]
	eor	r8, r8, r0
	str	r8, [fp, #2096]
	ldr	r8, [fp, #60]
	eor	r2, r2, r7
	eor	r2, r2, r8
	str	r2, [fp, #60]
	eor	r2, r2, r6
	str	r2, [fp, #2108]
	vmov	r2, s7
	eor	r8, r2, r7
	eor	r8, r8, lr
	eor	r8, r8, ip
	ldr	r1, [fp, #24]
	eor	r6, r6, r2
	eor	r8, r8, r1
	eor	r7, r9, r7
	vmov	ip, s6
	vmov	r1, s11
	str	r8, [fp, #24]
	eor	r8, r8, r1
	eor	r1, r5, r1
	eor	r5, ip, r5
	str	r8, [fp, #2072]
	eor	r7, ip, r7
	ldr	r8, [fp, #4]
	eor	r1, r1, lr
	eor	r1, r1, r8
	str	r1, [fp, #4]
	eor	r1, r1, r9
	str	r1, [fp, #2052]
	eor	r9, r2, r9
	vmov	r1, s1
	eor	r6, r6, r5
	eor	r1, r1, r9
	ldr	r8, [fp, #20]
	eor	r1, r1, r8
	str	r1, [fp, #20]
	eor	r1, r1, r3
	str	r1, [fp, #2068]
	ldr	r1, [fp, #32]
	eor	r3, ip, r3
	eor	r6, r6, r1
	str	r6, [fp, #32]
	vmov	r1, s3
	eor	r6, r6, r1
	str	r6, [fp, #2080]
	vmov	r6, s13
	eor	r1, r1, r6
	eor	r0, r0, r1
	eor	r0, r0, r5
	ldr	r8, [fp, #44]
	eor	r0, r0, r9
	eor	r0, r0, r8
	str	r0, [fp, #44]
	eor	r6, r6, r7
	ldr	r8, [fp, #8]
	eor	r6, r6, r8
	str	r6, [fp, #8]
	vmov	r8, s10
	eor	r6, r6, r8
	str	r6, [fp, #2056]
	vmov	r6, s4
	eor	r0, r0, r6
	str	r0, [fp, #2092]
	eor	r0, r6, r8
	eor	r0, r0, r5
	ldr	r5, [fp, #36]
	eor	r0, r0, r5
	vmov	r5, s9
	str	r0, [fp, #36]
	eor	r0, r0, r5
	eor	r6, r6, r5
	str	r0, [fp, #2084]
	eor	r1, r1, r6
	vmov	r0, s8
	eor	r8, r8, r1
	eor	r1, r0, r1
	eor	r0, r4, r0
	eor	r4, r2, r4
	eor	r0, r0, lr
	eor	r10, r10, r4
	eor	r3, r3, r1
	ldr	r5, [fp, #28]
	eor	r10, r10, r1
	eor	r3, r3, r5
	ldr	r1, [fp, #16]
	eor	r0, r0, r7
	eor	r10, r10, r1
	eor	r8, r8, r4
	ldr	r1, [fp, #40]
	str	r3, [fp, #28]
	eor	r8, r8, r1
	str	r8, [fp, #40]
	eor	r8, r8, r2
	vmov	r1, s2
	eor	r3, r3, r1
	str	r3, [fp, #2076]
	str	r8, [fp, #2088]
	str	r10, [fp, #16]
	ldr	r1, [fp, #2064]
	vmov	r3, s14
	eor	r10, r10, r1
	ldr	r1, [fp, #12]
	str	r10, [fp, #2064]
	eor	r0, r0, r1
	str	r0, [fp, #12]
	eor	r0, r0, ip
	str	r0, [fp, #2060]
	add	fp, fp, #64
	cmp	r3, fp
	bne	.L60
	vpop	{s16}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	btfy_gf2t16_s5_asm, .-btfy_gf2t16_s5_asm
	.align	2
	.global	ibtfy_gf2t16_s5_asm
	.syntax unified
	.type	ibtfy_gf2t16_s5_asm, %function
ibtfy_gf2t16_s5_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16-s18}
	add	r3, r0, #2048
	mov	r8, r0
	vmov	s9, r0
.L65:
	ldr	r1, [r8, #2060]
	ldr	r5, [r8, #2064]
	ldr	r6, [r8, #2068]
	ldr	r7, [r8, #2072]
	ldr	ip, [r8, #2076]
	ldr	r4, [r8, #8]
	ldr	lr, [r8, #12]
	ldr	r10, [r8, #2048]
	ldr	fp, [r8, #2052]
	ldr	r0, [r8, #2056]
	ldr	r9, [r8, #24]
	eor	r1, lr, r1
	ldr	lr, [r8, #52]
	vmov	s0, r1
	ldr	r2, [r8, #2088]
	eors	r0, r0, r4
	eor	r7, r7, r9
	str	r1, [r8, #2060]
	str	r7, [r8, #2072]
	ldr	r9, [r8, #2100]
	ldr	r4, [r8, #2104]
	eor	r9, r9, lr
	ldr	r1, [r8, #16]
	ldr	lr, [r8]
	eors	r5, r5, r1
	ldr	r1, [r8, #40]
	str	r0, [r8, #2056]
	eor	r10, r10, lr
	eors	r2, r2, r1
	str	r9, [r8, #2100]
	ldr	r1, [r8, #20]
	str	r10, [r8, #2048]
	str	r5, [r8, #2064]
	eors	r6, r6, r1
	ldr	r1, [r8, #56]
	str	r6, [r8, #2068]
	eors	r4, r4, r1
	eor	r10, r10, r7
	str	r2, [r8, #2088]
	vmov	s1, r10
	ldr	r10, [r8, #28]
	vmov	s3, r0
	eor	r2, r2, r9
	eor	ip, ip, r10
	eor	r9, r9, r4
	eors	r7, r7, r2
	str	r4, [r8, #2104]
	ldr	r10, [r8, #4]
	vmov	s2, r2
	str	ip, [r8, #2076]
	eor	fp, fp, r10
	str	fp, [r8, #2052]
	eor	fp, fp, r0
	ldr	r2, [r8, #32]
	ldr	r0, [r8, #2080]
	ldr	r10, [r8, #2084]
	eors	r0, r0, r2
	eor	fp, fp, r9
	ldr	r2, [r8, #36]
	str	r0, [r8, #2080]
	eor	r10, r2, r10
	eor	r4, r10, r4
	eor	lr, r4, lr
	str	r10, [r8, #2084]
	eor	lr, lr, fp
	vmov	s4, lr
	ldr	lr, [r8, #2096]
	ldr	r10, [r8, #48]
	eor	lr, lr, r10
	str	lr, [r8, #2096]
	eor	ip, ip, lr
	eor	r2, ip, r9
	eor	lr, r5, lr
	eor	r6, r6, ip
	eors	r2, r2, r0
	eor	r2, r2, r10
	eor	r1, lr, r1
	eor	lr, lr, fp
	vmov	s5, lr
	vmov	lr, s1
	eor	fp, lr, fp
	vmov	r10, s3
	str	r2, [r8, #48]
	eors	r1, r1, r7
	ldr	lr, [r8, #4]
	eor	ip, r7, ip
	eor	r2, r6, r10
	eor	r10, r10, r0
	str	r1, [r8, #56]
	eor	r10, r10, r7
	ldr	r1, [r8, #24]
	vmov	r7, s4
	eors	r5, r5, r2
	eor	r1, r1, ip
	vmov	s6, ip
	ldr	ip, [r8, #12]
	eors	r2, r2, r4
	eor	ip, fp, ip
	eor	ip, ip, r5
	ldr	r4, [r8, #36]
	eor	fp, fp, lr
	str	fp, [r8, #4]
	ldr	lr, [r8, #44]
	str	ip, [r8, #12]
	ldr	fp, [r8, #2092]
	ldr	ip, [r8, #60]
	eor	fp, fp, lr
	str	fp, [r8, #2092]
	eor	fp, fp, r6
	vmov	r6, s0
	eors	r0, r0, r6
	eor	r0, r0, fp
	eor	lr, r0, lr
	eor	r6, r9, r6
	eors	r0, r0, r2
	eors	r7, r7, r6
	eors	r2, r2, r1
	eors	r4, r4, r0
	eor	fp, fp, ip
	str	fp, [r8, #60]
	vmov	fp, s1
	str	r4, [r8, #36]
	str	r2, [r8, #24]
	ldr	r1, [r8, #2108]
	vmov	r4, s2
	eor	ip, ip, r1
	ldr	r2, [r8, #2084]
	eor	r5, r5, ip
	eor	r2, r2, ip
	vmov	r1, s6
	eors	r4, r4, r2
	str	ip, [r8, #2108]
	eors	r1, r1, r4
	eors	r7, r7, r1
	eors	r0, r0, r5
	ldr	ip, [r8, #16]
	eor	r0, r0, r9
	str	r7, [r8]
	eors	r6, r6, r4
	eor	r2, r2, fp
	eor	ip, r2, ip
	vmov	r4, s5
	ldr	fp, [r8, #40]
	ldr	r7, [r8, #20]
	eor	ip, ip, r6
	eors	r5, r5, r4
	ldr	r9, [r8, #32]
	eor	r2, r2, fp
	ldr	fp, [r8, #52]
	eor	r4, r4, r10
	eor	r6, r6, r9
	eor	r1, r1, fp
	ldr	fp, [r8, #8]
	eor	r2, r2, r10
	eor	lr, lr, r5
	str	r2, [r8, #40]
	eor	ip, ip, r0
	str	lr, [r8, #44]
	eor	fp, r5, fp
	str	r6, [r8, #32]
	str	ip, [r8, #16]
	str	r1, [r8, #52]
	ldr	r1, [r8, #28]
	str	fp, [r8, #8]
	eors	r0, r0, r1
	eors	r4, r4, r7
	str	r4, [r8, #20]
	str	r0, [r8, #28]
	add	r8, r8, #64
	cmp	r3, r8
	bne	.L65
	vmov	r4, s9
	add	r3, r4, #6144
	add	fp, r4, #4096
.L66:
	ldr	r2, [fp, #2084]
	ldr	r4, [fp, #2088]
	ldr	r0, [fp, #2076]
	ldr	r1, [fp, #2080]
	ldr	r6, [fp, #2096]
	ldr	r7, [fp, #2100]
	ldr	r8, [fp, #2104]
	ldr	r9, [fp, #2108]
	ldr	r5, [fp, #4]
	vmov	s0, r6
	vmov	s1, r9
	vmov	s2, r7
	vmov	s3, r5
	ldr	ip, [fp, #56]
	ldr	r5, [fp, #8]
	ldr	r9, [fp, #32]
	ldr	lr, [fp, #36]
	ldr	r7, [fp, #40]
	ldr	r10, [fp, #44]
	vmov	s4, r5
	ldr	r6, [fp, #28]
	eors	r7, r7, r4
	eor	r2, lr, r2
	eor	r1, r9, r1
	ldr	r5, [fp, #2068]
	eors	r0, r0, r6
	eor	r8, r8, ip
	eor	ip, ip, r7
	str	r0, [fp, #2076]
	eor	lr, lr, r8
	vmov	s6, r4
	str	r1, [fp, #2080]
	ldr	r6, [fp, #0]
	str	r2, [fp, #2084]
	str	r7, [fp, #2088]
	vmov	s11, ip
	vmov	s5, r6
	str	r8, [fp, #2104]
	ldr	ip, [fp, #60]
	ldr	r6, [fp, #2072]
	vmov	s10, r2
	eor	r4, r6, r7
	eor	r6, r5, r1
	eors	r4, r4, r2
	ldr	r5, [fp, #2060]
	ldr	r2, [fp, #2064]
	vmov	s7, r6
	vmov	s13, r5
	ldr	r6, [fp, #2092]
	vmov	s8, r4
	ldr	r4, [fp, #52]
	eor	r6, r10, r6
	eor	lr, lr, r6
	vmov	r5, s0
	str	r6, [fp, #2092]
	vmov	s9, lr
	vmov	lr, s2
	eor	r4, r4, lr
	str	r4, [fp, #2100]
	vmov	s12, r4
	vmov	r4, s1
	eor	ip, ip, r4
	eor	lr, lr, ip
	eor	lr, lr, r0
	eor	r9, r9, ip
	vmov	s2, lr
	ldr	lr, [fp, #48]
	eor	r0, r8, r0
	eor	lr, lr, r5
	str	lr, [fp, #2096]
	eor	r4, r4, lr
	vmov	s16, r0
	eor	r10, r10, lr
	eors	r4, r4, r6
	eors	r5, r5, r0
	eors	r5, r5, r1
	vmov	s14, lr
	ldr	lr, [fp, #2052]
	str	r5, [fp, #48]
	vmov	s0, r4
	vmov	r5, s3
	eor	r4, r5, r8
	eor	r8, r8, r7
	str	ip, [fp, #2108]
	vmov	s15, r4
	eors	r7, r7, r2
	vmov	s1, r7
	eor	r5, r5, lr
	vmov	r7, s13
	ldr	r4, [fp, #12]
	str	r5, [fp, #2052]
	eors	r4, r4, r7
	eor	r9, r9, r4
	eor	r9, r9, r8
	str	r4, [fp, #2060]
	str	r9, [fp, #32]
	vmov	r9, s12
	eors	r7, r7, r5
	eor	r8, r5, r8
	eor	r0, r9, ip
	vmov	r9, s5
	eor	ip, r9, ip
	vmov	s17, ip
	eors	r1, r1, r0
	eor	r10, r10, r4
	eor	r10, r10, r1
	eor	r10, r10, r8
	vmov	ip, s11
	str	r10, [fp, #44]
	eor	ip, ip, r0
	vmov	s11, ip
	vmov	ip, s4
	eors	r6, r6, r1
	vmov	r1, s10
	vmov	r10, s17
	eors	r6, r6, r1
	eor	r1, ip, r4
	eors	r1, r1, r0
	eors	r1, r1, r5
	ldr	r0, [fp, #16]
	vmov	r5, s16
	eors	r0, r0, r2
	vmov	s18, r0
	str	r0, [fp, #2064]
	ldr	r0, [fp, #2068]
	ldr	r2, [fp, #20]
	eors	r2, r2, r0
	ldr	r0, [fp, #2048]
	str	r2, [fp, #2068]
	eor	r9, r9, r0
	ldr	r0, [fp, #28]
	str	r9, [fp, #2048]
	eor	r7, r7, r9
	eors	r0, r0, r4
	eor	r9, r9, r6
	eors	r0, r0, r2
	eors	r2, r2, r5
	eors	r0, r0, r6
	eors	r1, r1, r2
	str	r1, [fp, #8]
	vmov	r6, s0
	eors	r6, r6, r2
	str	r6, [fp, #60]
	ldr	r1, [fp, #2056]
	vmov	r6, s6
	eor	ip, ip, r1
	eor	r4, ip, r4
	eor	r10, r10, r4
	eor	r6, r6, ip
	str	ip, [fp, #2056]
	eor	r6, r6, r9
	str	r6, [fp, #40]
	ldr	r6, [fp, #24]
	vmov	r1, s12
	eor	r1, r1, ip
	vmov	ip, s9
	eor	ip, ip, r4
	str	ip, [fp, #36]
	eors	r2, r2, r1
	vmov	ip, s10
	vmov	r4, s8
	eors	r4, r4, r2
	str	r4, [fp, #24]
	ldr	r4, [fp, #2072]
	eors	r6, r6, r4
	vmov	r4, s2
	eors	r4, r4, r6
	eor	r4, r4, ip
	str	r4, [fp, #52]
	vmov	r4, s15
	eors	r4, r4, r6
	eors	r4, r4, r1
	vmov	r1, s14
	str	r6, [fp, #2072]
	str	r4, [fp, #4]
	eors	r6, r6, r1
	vmov	r1, s18
	eors	r1, r1, r6
	eors	r0, r0, r1
	vmov	r4, s7
	str	r0, [fp, #28]
	vmov	r0, s11
	eors	r0, r0, r1
	eors	r4, r4, r6
	eor	r4, r4, r8
	eors	r7, r7, r1
	eors	r7, r7, r2
	str	r4, [fp, #20]
	eors	r5, r5, r6
	str	r0, [fp, #56]
	vmov	r0, s1
	eor	r10, r10, r5
	str	r10, [fp, #0]
	eors	r0, r0, r5
	eor	r0, r0, r9
	str	r0, [fp, #16]
	str	r7, [fp, #12]
	add	fp, fp, #64
	cmp	fp, r3
	bne	.L66
	vpop	{s16-s18}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	ibtfy_gf2t16_s5_asm, .-ibtfy_gf2t16_s5_asm
