	.cpu cortex-m4
	.fpu fpv4-sp-d16
	.align	2
	.global	btfy_gf2t16_s5_asm
	.syntax unified
	.type	btfy_gf2t16_s5_asm, %function
btfy_gf2t16_s5_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16-s19}
	add	r3, r0, #1024
	vmov	d3, r3, r0
	mov	r9, r0
.L59:
	ldr	r7, [r9, #48]
	ldr	ip, [r9, #1056]
	ldr	r8, [r9, #1060]
	ldr	fp, [r9, #1064]
	ldr	r10, [r9, #1068]
	ldr	r0, [r9, #1072]
	ldr	r1, [r9, #1076]
	ldr	r2, [r9, #1080]
	vmov	d0, fp, r1
	ldr	fp, [r9, #1040]
	ldr	r1, [r9, #1044]
	ldr	lr, [r9, #1052]
	vmov	s2, fp
	eor	fp, r0, lr
	eor	r7, r7, ip
	eor	lr, fp, r1
	ldr	r4, [r9]
	eor	r1, r2, r8
	eor	r4, r4, r1
	ldr	r6, [r9, #1036]
	ldr	r5, [r9, #1032]
	vmov	d2, r4, ip
	eor	r4, ip, r6
	eor	ip, r10, lr
	eor	lr, lr, r5
	vmov	d4, r5, r6
	eor	r7, r7, fp
	vmov	s3, fp
	ldr	fp, [r9, #1048]
	vmov	r10, s2
	eor	r1, r1, lr
	eor	lr, lr, r10
	eor	r4, r4, ip
	ldr	r5, [r9, #60]
	ldr	r6, [r9, #44]
	eor	ip, ip, r5
	eor	r6, r6, r4
	vmov	s10, r6
	ldr	r5, [r9, #1084]
	str	ip, [r9, #60]
	eor	ip, r5, ip
	ldr	r6, [r9, #36]
	eor	r4, r1, r4
	eor	r6, r6, r4
	str	r6, [r9, #36]
	eor	r6, r6, r8
	str	r6, [r9, #1060]
	eor	r8, r5, r8
	eor	r5, lr, r5
	str	ip, [r9, #1084]
	vmov	r6, s1
	eor	ip, r2, r6
	eor	r4, r4, r5
	vmov	d9, r5, lr
	eor	r7, r7, ip
	str	r7, [r9, #48]
	eor	r7, r0, r7
	eor	r0, r0, r10
	vmov	r5, s0
	eor	lr, r5, r6
	str	r7, [r9, #1072]
	eor	r7, lr, fp
	vmov	r5, s3
	eor	r4, r4, ip
	ldr	r10, [r9, #24]
	eor	r5, r5, r7
	eor	r10, r5, r10
	eor	r10, r10, r1
	eor	lr, lr, r8
	str	r10, [r9, #24]
	eor	r10, fp, r10
	str	r10, [r9, #1048]
	ldr	r10, [r9, #56]
	eor	r5, lr, r5
	eor	r10, r10, r0
	eor	r10, r10, r7
	eor	r2, r2, r10
	str	r10, [r9, #56]
	ldr	r10, [r9, #28]
	str	r2, [r9, #1080]
	eor	r10, r4, r10
	ldr	r1, [r9, #1028]
	str	r10, [r9, #28]
	vmov	d8, r0, ip
	vmov	r2, s9
	eor	r0, ip, r2
	ldr	r2, [r9, #1052]
	eor	lr, r0, lr
	eor	r10, r10, r2
	ldr	r2, [r9, #32]
	str	r10, [r9, #1052]
	eor	r2, lr, r2
	ldr	r10, [r9, #52]
	vmov	d7, r5, r0
	eor	r10, r10, r5
	str	r10, [r9, #52]
	eor	r10, r10, r6
	str	r10, [r9, #1076]
	str	r2, [r9, #32]
	vmov	r5, s5
	vmov	r0, s8
	eor	ip, r5, r0
	eor	r5, r5, r2
	eor	ip, ip, r7
	ldr	r7, [r9, #1024]
	str	r5, [r9, #1056]
	eor	fp, r7, fp
	ldr	r2, [r9, #40]
	eor	r8, r8, fp
	ldr	r6, [r9, #16]
	vmov	r5, s0
	eor	r6, r8, r6
	eor	r6, r6, lr
	eor	r6, r6, r4
	eor	r8, r8, r2
	eor	r8, r8, ip
	eor	r5, r5, r8
	str	r5, [r9, #1064]
	str	r8, [r9, #40]
	vmov	r10, s2
	str	r6, [r9, #16]
	eor	r6, r6, r10
	str	r6, [r9, #1040]
	eor	lr, r0, r1
	vmov	r8, r4, d8
	eor	lr, lr, r4
	vmov	r10, s4
	eor	r10, r10, lr
	vmov	r2, r6, d7
	eor	r10, r10, r6
	eor	r10, r10, r2
	eor	r7, r7, r10
	eor	fp, fp, lr
	str	r10, [r9]
	eor	lr, lr, r8
	str	r7, [r9, #1024]
	ldr	r5, [r9, #12]
	vmov	r10, r4, d9
	eor	r5, r5, fp
	eor	r5, r5, r4
	ldr	r2, [r9, #4]
	ldr	r7, [r9, #8]
	eor	fp, fp, r2
	eor	r10, r10, lr
	eor	r1, r1, fp
	eor	r7, r7, r10
	str	r7, [r9, #8]
	eor	r7, r7, r0
	str	r5, [r9, #12]
	vmov	r6, s9
	eor	r5, r5, r6
	str	r5, [r9, #1036]
	vmov	r6, s10
	eor	r6, r6, r10
	ldr	r8, [r9, #20]
	eor	lr, lr, ip
	eor	lr, lr, r8
	str	fp, [r9, #4]
	str	r1, [r9, #1028]
	ldr	r5, [r9, #1068]
	str	r6, [r9, #44]
	eor	r6, r6, r5
	str	lr, [r9, #20]
	ldr	r4, [r9, #1044]
	str	r7, [r9, #1032]
	eor	lr, lr, r4
	str	r6, [r9, #1068]
	str	lr, [r9, #1044]
	add	r9, r9, #64
	cmp	r3, r9
	bne	.L59
	vmov	r0, s7
	add	r3, r0, #3072
	add	fp, r0, #2048
	vmov	s14, r3
.L60:
	ldr	r0, [fp, #1060]
	ldr	r1, [fp, #1064]
	ldr	r2, [fp, #1068]
	ldr	r3, [fp, #1072]
	ldr	r4, [fp, #1076]
	ldr	r5, [fp, #1080]
	ldr	r6, [fp, #1084]
	ldr	r7, [fp, #1044]
	ldr	r8, [fp, #1048]
	ldr	r9, [fp, #1052]
	ldr	r10, [fp, #1056]
	vmov	s2, r9
	eor	lr, r7, r10
	vmov	s0, r7
	vmov	s3, r10
	vmov	s4, r2
	eor	r10, r6, r4
	ldr	r2, [fp, #1032]
	ldr	ip, [fp, #56]
	eor	r7, r3, r8
	eor	lr, lr, r5
	eor	lr, lr, r7
	vmov	s1, lr
	ldr	lr, [fp, #1036]
	ldr	r9, [fp, #1040]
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
	str	lr, [fp, #1080]
	eor	lr, r2, r4
	vmov	s8, r1
	eor	r3, r3, r2
	ldr	r9, [fp, #1028]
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
	str	lr, [fp, #1076]
	eor	r3, r3, r10
	eor	r3, r3, r7
	ldr	r7, [fp, #0]
	ldr	r4, [fp, #1024]
	eor	r3, r3, r7
	str	r3, [fp, #0]
	eor	r3, r3, r4
	str	r3, [fp, #1024]
	eor	r8, r8, r10
	ldr	r3, [fp, #48]
	vmov	lr, s12
	eor	r8, r8, r3
	vmov	r3, s0
	eor	r7, r3, r10
	str	r8, [fp, #48]
	eor	r8, r8, r0
	str	r8, [fp, #1072]
	ldr	r8, [fp, #60]
	eor	r2, r2, r7
	eor	r2, r2, r8
	str	r2, [fp, #60]
	eor	r2, r2, r6
	str	r2, [fp, #1084]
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
	str	r8, [fp, #1048]
	eor	r7, ip, r7
	ldr	r8, [fp, #4]
	eor	r1, r1, lr
	eor	r1, r1, r8
	str	r1, [fp, #4]
	eor	r1, r1, r9
	str	r1, [fp, #1028]
	eor	r9, r2, r9
	vmov	r1, s1
	eor	r6, r6, r5
	eor	r1, r1, r9
	ldr	r8, [fp, #20]
	eor	r1, r1, r8
	str	r1, [fp, #20]
	eor	r1, r1, r3
	str	r1, [fp, #1044]
	ldr	r1, [fp, #32]
	eor	r3, ip, r3
	eor	r6, r6, r1
	str	r6, [fp, #32]
	vmov	r1, s3
	eor	r6, r6, r1
	str	r6, [fp, #1056]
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
	str	r6, [fp, #1032]
	vmov	r6, s4
	eor	r0, r0, r6
	str	r0, [fp, #1068]
	eor	r0, r6, r8
	eor	r0, r0, r5
	ldr	r5, [fp, #36]
	eor	r0, r0, r5
	vmov	r5, s9
	str	r0, [fp, #36]
	eor	r0, r0, r5
	eor	r6, r6, r5
	str	r0, [fp, #1060]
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
	str	r3, [fp, #1052]
	str	r8, [fp, #1064]
	str	r10, [fp, #16]
	ldr	r1, [fp, #1040]
	vmov	r3, s14
	eor	r10, r10, r1
	ldr	r1, [fp, #12]
	str	r10, [fp, #1040]
	eor	r0, r0, r1
	str	r0, [fp, #12]
	eor	r0, r0, ip
	str	r0, [fp, #1036]
	add	fp, fp, #64
	cmp	r3, fp
	bne	.L60
	vpop	{s16-s19}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	btfy_gf2t16_s5_asm, .-btfy_gf2t16_s5_asm
	.align	2
	.global	ibtfy_gf2t16_s5_asm
	.syntax unified
	.type	ibtfy_gf2t16_s5_asm, %function
ibtfy_gf2t16_s5_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16-s18}
	add	r3, r0, #1024
	vmov	d4, r3, r0
	mov	r8, r0
.L65:
	ldr	r10, [r8, #1024]
	ldr	fp, [r8, #1028]
	ldr	r0, [r8, #1032]
	ldr	r1, [r8, #1036]
	ldr	r5, [r8, #1040]
	ldr	r6, [r8, #1044]
	ldr	r7, [r8, #1048]
	ldr	ip, [r8, #1052]
	ldr	r4, [r8, #8]
	ldr	lr, [r8, #12]
	ldr	r2, [r8, #1064]
	eors	r0, r0, r4
	ldr	r9, [r8, #24]
	eor	r1, lr, r1
	vmov	d7, r1, r0
	str	r1, [r8, #1036]
	str	r0, [r8, #1032]
	ldr	r1, [r8, #16]
	ldr	lr, [r8, #52]
	eor	r7, r7, r9
	eors	r5, r5, r1
	ldr	r9, [r8, #1076]
	ldr	r4, [r8, #1080]
	str	r5, [r8, #1040]
	eor	r9, r9, lr
	ldr	lr, [r8]
	str	r9, [r8, #1076]
	eor	r10, r10, lr
	ldr	r1, [r8, #40]
	str	r7, [r8, #1048]
	str	r10, [r8, #1024]
	eors	r2, r2, r1
	eor	r10, r10, r7
	ldr	r1, [r8, #20]
	str	r2, [r8, #1064]
	eor	r2, r2, r9
	eors	r6, r6, r1
	eors	r7, r7, r2
	str	r6, [r8, #1044]
	ldr	r1, [r8, #56]
	vmov	d6, r10, r2
	ldr	r2, [r8, #32]
	eors	r4, r4, r1
	eor	r9, r9, r4
	ldr	r10, [r8, #28]
	str	r4, [r8, #1080]
	eor	ip, ip, r10
	ldr	r10, [r8, #4]
	str	ip, [r8, #1052]
	eor	fp, fp, r10
	ldr	r10, [r8, #1060]
	str	fp, [r8, #1028]
	eor	fp, fp, r0
	ldr	r0, [r8, #1056]
	eor	fp, fp, r9
	eors	r0, r0, r2
	ldr	r2, [r8, #36]
	str	r0, [r8, #1056]
	eor	r10, r2, r10
	eor	r4, r10, r4
	eor	lr, r4, lr
	str	r10, [r8, #1060]
	ldr	r10, [r8, #48]
	eor	lr, lr, fp
	vmov	s4, lr
	ldr	lr, [r8, #1072]
	eor	lr, lr, r10
	eor	ip, ip, lr
	eor	r2, ip, r9
	eor	r6, r6, ip
	str	lr, [r8, #1072]
	eor	ip, r7, ip
	eors	r2, r2, r0
	eor	lr, r5, lr
	eor	r1, lr, r1
	eor	lr, lr, fp
	eors	r1, r1, r7
	vmov	d5, lr, ip
	vmov	lr, s12
	eor	fp, lr, fp
	ldr	lr, [r8, #4]
	eor	r2, r2, r10
	str	r1, [r8, #56]
	ldr	r1, [r8, #24]
	str	r2, [r8, #48]
	vmov	r10, s15
	eor	r1, r1, ip
	eor	r2, r6, r10
	eor	r10, r10, r0
	ldr	ip, [r8, #12]
	eor	r10, r10, r7
	eors	r5, r5, r2
	eors	r2, r2, r4
	eor	ip, fp, ip
	ldr	r4, [r8, #36]
	eor	fp, fp, lr
	ldr	lr, [r8, #44]
	str	fp, [r8, #4]
	ldr	fp, [r8, #1068]
	eor	ip, ip, r5
	eor	fp, fp, lr
	str	ip, [r8, #12]
	ldr	ip, [r8, #60]
	vmov	r7, s4
	str	fp, [r8, #1068]
	eor	fp, fp, r6
	vmov	r6, s14
	eors	r0, r0, r6
	eor	r6, r9, r6
	eor	r0, r0, fp
	eor	lr, r0, lr
	eors	r0, r0, r2
	eors	r4, r4, r0
	eor	fp, fp, ip
	eors	r2, r2, r1
	str	r2, [r8, #24]
	str	fp, [r8, #60]
	eors	r7, r7, r6
	ldr	r2, [r8, #1060]
	ldr	r1, [r8, #1084]
	str	r4, [r8, #36]
	eor	ip, ip, r1
	eor	r5, r5, ip
	vmov	r1, s11
	eors	r0, r0, r5
	str	ip, [r8, #1084]
	eor	r2, r2, ip
	vmov	r4, s13
	vmov	fp, s12
	eors	r4, r4, r2
	eors	r1, r1, r4
	eors	r7, r7, r1
	eor	r2, r2, fp
	ldr	ip, [r8, #16]
	eor	r0, r0, r9
	ldr	r9, [r8, #32]
	ldr	fp, [r8, #40]
	eors	r6, r6, r4
	eor	ip, r2, ip
	eor	r2, r2, fp
	vmov	r4, s10
	ldr	fp, [r8, #52]
	eor	r2, r2, r10
	str	r2, [r8, #40]
	eor	ip, ip, r6
	eor	ip, ip, r0
	eor	r6, r6, r9
	eors	r5, r5, r4
	str	r6, [r8, #32]
	str	ip, [r8, #16]
	eor	r4, r4, r10
	eor	lr, lr, r5
	str	lr, [r8, #44]
	eor	r1, r1, fp
	ldr	fp, [r8, #8]
	str	r7, [r8]
	ldr	r7, [r8, #20]
	eor	fp, r5, fp
	str	r1, [r8, #52]
	ldr	r1, [r8, #28]
	str	fp, [r8, #8]
	eors	r4, r4, r7
	str	r4, [r8, #20]
	eors	r0, r0, r1
	str	r0, [r8, #28]
	add	r8, r8, #64
	cmp	r3, r8
	bne	.L65
	vmov	r4, s9
	add	r3, r4, #3072
	add	fp, r4, #2048
.L66:
	ldr	r2, [fp, #1060]
	ldr	r4, [fp, #1064]
	ldr	r0, [fp, #1052]
	ldr	r1, [fp, #1056]
	ldr	r6, [fp, #1072]
	ldr	r7, [fp, #1076]
	ldr	r8, [fp, #1080]
	ldr	r9, [fp, #1084]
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
	ldr	r5, [fp, #1044]
	eors	r0, r0, r6
	eor	r8, r8, ip
	eor	ip, ip, r7
	str	r0, [fp, #1052]
	eor	lr, lr, r8
	vmov	s6, r4
	str	r1, [fp, #1056]
	ldr	r6, [fp, #0]
	str	r2, [fp, #1060]
	str	r7, [fp, #1064]
	vmov	s11, ip
	vmov	s5, r6
	str	r8, [fp, #1080]
	ldr	ip, [fp, #60]
	ldr	r6, [fp, #1048]
	vmov	s10, r2
	eor	r4, r6, r7
	eor	r6, r5, r1
	eors	r4, r4, r2
	ldr	r5, [fp, #1036]
	ldr	r2, [fp, #1040]
	vmov	s7, r6
	vmov	s13, r5
	ldr	r6, [fp, #1068]
	vmov	s8, r4
	ldr	r4, [fp, #52]
	eor	r6, r10, r6
	eor	lr, lr, r6
	vmov	r5, s0
	str	r6, [fp, #1068]
	vmov	s9, lr
	vmov	lr, s2
	eor	r4, r4, lr
	str	r4, [fp, #1076]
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
	str	lr, [fp, #1072]
	eor	r4, r4, lr
	vmov	s16, r0
	eor	r10, r10, lr
	eors	r4, r4, r6
	eors	r5, r5, r0
	eors	r5, r5, r1
	vmov	s14, lr
	ldr	lr, [fp, #1028]
	str	r5, [fp, #48]
	vmov	s0, r4
	vmov	r5, s3
	eor	r4, r5, r8
	eor	r8, r8, r7
	str	ip, [fp, #1084]
	vmov	s15, r4
	eors	r7, r7, r2
	vmov	s1, r7
	eor	r5, r5, lr
	vmov	r7, s13
	ldr	r4, [fp, #12]
	str	r5, [fp, #1028]
	eors	r4, r4, r7
	eor	r9, r9, r4
	eor	r9, r9, r8
	str	r4, [fp, #1036]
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
	str	r0, [fp, #1040]
	ldr	r0, [fp, #1044]
	ldr	r2, [fp, #20]
	eors	r2, r2, r0
	ldr	r0, [fp, #1024]
	str	r2, [fp, #1044]
	eor	r9, r9, r0
	ldr	r0, [fp, #28]
	str	r9, [fp, #1024]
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
	ldr	r1, [fp, #1032]
	vmov	r6, s6
	eor	ip, ip, r1
	eor	r4, ip, r4
	eor	r10, r10, r4
	eor	r6, r6, ip
	str	ip, [fp, #1032]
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
	ldr	r4, [fp, #1048]
	eors	r6, r6, r4
	vmov	r4, s2
	eors	r4, r4, r6
	eor	r4, r4, ip
	str	r4, [fp, #52]
	vmov	r4, s15
	eors	r4, r4, r6
	eors	r4, r4, r1
	vmov	r1, s14
	str	r6, [fp, #1048]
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
