	.cpu cortex-m4
	.fpu fpv4-sp-d16
	.align	2
	.global	btfy_gf2t16_s4_asm
	.syntax unified
	.type	btfy_gf2t16_s4_asm, %function
btfy_gf2t16_s4_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16}
	add	r3, r0, #1024
	mov	r8, r0
	vmov	s4, r0
.L39:
	ldr	r4, [r8, #1040]
	ldr	fp, [r8, #1044]
	ldr	r6, [r8, #1036]
	ldr	r7, [r8, #12]
	ldr	r9, [r8, #1072]
	ldr	r1, [r8, #1076]
	ldr	r0, [r8, #1032]
	eor	r10, r9, r6
	eor	r2, r1, r0
	eor	r5, r2, r4
	eor	r7, r7, r6
	eor	r7, r7, r5
	str	r7, [r8, #12]
	eor	r7, r7, r6
	str	r7, [r8, #1036]
	eor	ip, r4, fp
	ldr	r7, [r8, #8]
	eor	lr, ip, r10
	eor	lr, lr, r7
	str	lr, [r8, #8]
	eor	lr, r0, lr
	str	lr, [r8, #1032]
	ldr	lr, [r8, #1084]
	vmov	s0, r5
	ldr	r7, [r8, #1028]
	vmov	s1, r4
	eor	r5, lr, r7
	eor	r5, r5, ip
	ldr	ip, [r8, #1048]
	vmov	s2, lr
	eor	r4, r9, ip
	ldr	ip, [r8]
	ldr	lr, [r8, #1024]
	eor	ip, r4, ip
	eor	ip, ip, r5
	str	ip, [r8]
	eor	ip, ip, lr
	str	ip, [r8, #1024]
	eor	r0, r0, lr
	ldr	ip, [r8, #1060]
	vmov	s3, r10
	eor	r10, ip, r9
	ldr	ip, [r8, #1064]
	vmov	s6, r10
	eor	r9, ip, r10
	eor	ip, r9, r7
	ldr	r10, [r8, #1068]
	vmov	s7, r9
	eor	r9, ip, r10
	eor	r2, r2, r9
	ldr	r10, [r8, #1080]
	vmov	s8, r4
	eor	r4, r10, fp
	eor	r4, r4, r0
	eor	r10, r4, r2
	vmov	s9, r2
	eor	r4, r4, r1
	ldr	r2, [r8, #1052]
	vmov	s10, r0
	eor	r0, r5, r2
	eor	r0, r0, r9
	eor	r9, r0, r10
	vmov	s11, r0
	ldr	r0, [r8, #4]
	vmov	r1, s0
	eor	r9, r9, r0
	str	r9, [r8, #4]
	eor	r9, r9, r7
	ldr	r0, [r8, #1056]
	str	r9, [r8, #1028]
	eor	lr, lr, r0
	eor	lr, lr, ip
	eor	r6, r6, lr
	vmov	r7, s8
	eor	r4, r4, r6
	vmov	ip, s7
	vmov	s12, r6
	eor	r9, lr, r7
	eor	r6, ip, r2
	ldr	r0, [r8, #20]
	vmov	s14, r4
	eor	r0, r6, r0
	eor	r0, r0, r9
	eor	r0, r0, r4
	str	r0, [r8, #20]
	eor	r0, r0, fp
	str	r0, [r8, #1044]
	vmov	fp, s3
	eor	fp, fp, r5
	eor	fp, fp, r10
	vmov	r0, s2
	eor	ip, ip, r0
	vmov	r5, s10
	eor	r5, r5, ip
	eor	r10, r10, r9
	vmov	r0, s6
	eor	lr, lr, r5
	vmov	s13, r5
	vmov	r5, s1
	eor	r0, r0, r5
	eor	lr, lr, r0
	eor	r4, lr, fp
	vmov	s15, fp
	ldr	fp, [r8, #16]
	ldr	r9, [r8, #24]
	eor	r1, r1, fp
	eor	r1, r1, ip
	eor	r1, r1, r6
	eor	r1, r1, r4
	str	r1, [r8, #16]
	eor	r1, r1, r5
	ldr	fp, [r8, #48]
	ldr	r6, [r8, #52]
	str	r1, [r8, #1040]
	eor	fp, fp, r2
	eor	fp, fp, r0
	eor	fp, fp, r10
	eor	r7, r7, r6
	vmov	r5, s9
	eor	r7, r7, r5
	eor	r7, r7, lr
	ldr	r1, [r8, #1076]
	vmov	r0, s15
	eor	r9, r9, r0
	ldr	lr, [r8, #32]
	eor	r1, r1, r7
	eor	lr, lr, r4
	str	r7, [r8, #52]
	str	r1, [r8, #1076]
	ldr	r7, [r8, #1056]
	ldr	r4, [r8, #56]
	eor	r7, r7, lr
	str	lr, [r8, #32]
	str	r7, [r8, #1056]
	eor	r4, r4, r10
	ldr	ip, [r8, #1072]
	str	fp, [r8, #48]
	eor	fp, fp, ip
	str	fp, [r8, #1072]
	ldr	ip, [r8, #1048]
	ldr	fp, [r8, #28]
	eor	ip, ip, r9
	str	r9, [r8, #24]
	str	ip, [r8, #1048]
	vmov	r6, s14
	eor	fp, fp, r6
	eor	r2, r2, fp
	str	r2, [r8, #1052]
	str	fp, [r8, #28]
	ldr	ip, [r8, #40]
	ldr	fp, [r8, #44]
	eor	r5, r5, ip
	ldr	r6, [r8, #1064]
	ldr	lr, [r8, #1068]
	eor	r6, r6, r5
	vmov	r2, s12
	eor	fp, fp, r2
	str	fp, [r8, #44]
	eor	fp, fp, lr
	ldr	r1, [r8, #36]
	vmov	r0, s13
	eor	r1, r1, r0
	str	r1, [r8, #36]
	ldr	r9, [r8, #1060]
	ldr	r0, [r8, #60]
	eor	r1, r1, r9
	str	r1, [r8, #1060]
	vmov	r9, s11
	eor	r9, r9, r0
	vmov	r1, s2
	eor	r1, r1, r9
	ldr	r7, [r8, #1080]
	str	r4, [r8, #56]
	eor	r4, r4, r7
	str	r5, [r8, #40]
	str	r6, [r8, #1064]
	str	r9, [r8, #60]
	str	fp, [r8, #1068]
	str	r4, [r8, #1080]
	str	r1, [r8, #1084]
	add	r8, r8, #64
	cmp	r3, r8
	bne	.L39
	vmov	r0, s4
	vmov	s11, r0
	mov	r9, r0
.L40:
	ldr	r2, [r9, #3092]
	ldr	r4, [r9, #3096]
	ldr	r5, [r9, #3100]
	ldr	r6, [r9, #3104]
	ldr	r7, [r9, #3108]
	ldr	r8, [r9, #3112]
	ldr	r10, [r9, #3116]
	ldr	fp, [r9, #3120]
	ldr	ip, [r9, #3124]
	ldr	lr, [r9, #3128]
	vmov	s0, fp
	ldr	fp, [r9, #3132]
	ldr	r0, [r9, #3084]
	ldr	r1, [r9, #3088]
	vmov	s1, r5
	vmov	s2, r6
	eor	r5, r0, r6
	eor	r6, fp, r4
	vmov	s3, r6
	eor	r6, r2, r7
	vmov	s4, r2
	vmov	s5, ip
	eor	r2, r1, ip
	ldr	ip, [r9, #2060]
	vmov	s8, fp
	eor	r2, r2, ip
	str	r2, [r9, #2060]
	eor	r2, r2, r0
	str	r2, [r9, #3084]
	ldr	r2, [r9, #3072]
	eor	ip, r8, fp
	eor	r0, r0, r2
	vmov	s6, r2
	eor	r2, r10, fp
	vmov	s7, r2
	vmov	r2, s1
	eor	fp, lr, r2
	eor	r5, r5, fp
	eor	fp, r1, fp
	eor	r2, fp, r0
	vmov	s9, r5
	eor	r5, r7, r8
	vmov	s10, r2
	eor	r6, r6, fp
	vmov	r2, s2
	eor	r8, fp, ip
	vmov	s12, fp
	eor	fp, r10, r2
	eor	r0, fp, r0
	eor	r8, r8, r0
	eor	fp, r4, fp
	vmov	s13, r8
	vmov	s14, r0
	eor	r6, r6, fp
	ldr	r8, [r9, #2096]
	vmov	r0, s4
	eor	r6, r6, r8
	vmov	r8, s0
	str	r6, [r9, #2096]
	eor	r6, r6, r8
	vmov	s15, r4
	str	r6, [r9, #3120]
	eor	r4, r0, r8
	eor	r0, lr, r4
	eor	r0, r0, fp
	eor	fp, r1, fp
	vmov	s16, lr
	ldr	r6, [r9, #3080]
	eor	fp, fp, ip
	ldr	lr, [r9, #2100]
	eor	fp, fp, lr
	str	fp, [r9, #2100]
	vmov	lr, s5
	eor	fp, fp, lr
	str	fp, [r9, #3124]
	eor	fp, r6, r8
	vmov	r8, s6
	eor	fp, fp, r8
	eor	fp, fp, r2
	eor	fp, fp, ip
	ldr	ip, [r9, #2084]
	eor	fp, fp, ip
	str	fp, [r9, #2084]
	eor	fp, fp, r7
	str	fp, [r9, #3108]
	eor	fp, r1, r4
	vmov	ip, s3
	ldr	r1, [r9, #2056]
	eor	ip, ip, fp
	eor	fp, fp, r1
	str	fp, [r9, #2056]
	ldr	r1, [r9, #2048]
	eor	fp, fp, r6
	eor	ip, ip, r1
	eor	r1, r10, r5
	str	ip, [r9, #2048]
	eor	ip, ip, r8
	str	fp, [r9, #3080]
	eor	r5, lr, r5
	vmov	fp, s7
	vmov	r8, s8
	eor	lr, lr, r8
	str	ip, [r9, #3072]
	eor	r0, r0, lr
	eor	r1, r1, r4
	eor	fp, fp, r5
	eor	r6, r6, r5
	vmov	r5, s12
	eor	r1, r1, r5
	eor	lr, r5, lr
	ldr	r5, [r9, #2108]
	eor	r1, r1, r5
	str	r1, [r9, #2108]
	eor	r1, r1, r8
	str	r1, [r9, #3132]
	ldr	r1, [r9, #2104]
	ldr	r5, [r9, #2068]
	ldr	r8, [r9, #2072]
	eor	r0, r0, r1
	vmov	r1, s16
	str	r0, [r9, #2104]
	eor	r0, r0, r1
	str	r0, [r9, #3128]
	ldr	r0, [r9, #2052]
	eor	r1, r1, r6
	eor	lr, lr, r0
	vmov	r0, s10
	eor	fp, fp, r0
	eor	fp, fp, r8
	str	lr, [r9, #2052]
	vmov	r8, s15
	str	fp, [r9, #2072]
	eor	fp, fp, r8
	str	fp, [r9, #3096]
	eor	r8, r8, r6
	eor	r0, r0, r8
	eor	r0, r0, r5
	vmov	r5, s4
	str	r0, [r9, #2068]
	eor	r0, r0, r5
	str	r0, [r9, #3092]
	ldr	r0, [r9, #3076]
	vmov	r5, s0
	eor	r5, r5, r0
	eor	lr, lr, r0
	vmov	fp, s14
	eor	fp, fp, r5
	eor	r0, r0, r4
	eor	r6, r6, r5
	ldr	r4, [r9, #2088]
	str	lr, [r9, #3076]
	eor	r6, r6, r4
	eor	r1, r1, fp
	eor	r7, r7, fp
	ldr	r4, [r9, #3112]
	str	r6, [r9, #2088]
	eor	r6, r6, r4
	ldr	r4, [r9, #2080]
	str	r6, [r9, #3112]
	eor	r1, r1, r4
	str	r1, [r9, #2080]
	eor	r1, r1, r2
	vmov	r2, s13
	str	r1, [r9, #3104]
	vmov	r1, s9
	eor	r1, r1, r0
	eor	r2, r2, r0
	eor	r1, r1, r8
	ldr	r0, [r9, #2076]
	eor	r1, r1, r0
	str	r1, [r9, #2076]
	vmov	r0, s1
	eor	r1, r1, r0
	ldr	r0, [r9, #2092]
	str	r1, [r9, #3100]
	eor	r7, r7, r0
	str	r7, [r9, #2092]
	eor	r7, r7, r10
	ldr	r0, [r9, #2064]
	str	r7, [r9, #3116]
	eor	r2, r2, r0
	str	r2, [r9, #2064]
	ldr	r0, [r9, #3088]
	eor	r2, r2, r0
	str	r2, [r9, #3088]
	add	r9, r9, #64
	cmp	r3, r9
	bne	.L40
	vmov	r0, s11
	add	r3, r0, #5120
	vmov	s14, r0
	add	lr, r0, #4096
.L41:
	ldr	r0, [lr, #1032]
	ldr	r1, [lr, #1036]
	ldr	r2, [lr, #1040]
	ldr	r4, [lr, #1044]
	ldr	r5, [lr, #1048]
	ldr	r6, [lr, #1052]
	ldr	r7, [lr, #1056]
	ldr	r8, [lr, #1060]
	ldr	r9, [lr, #1064]
	ldr	r10, [lr, #1068]
	ldr	fp, [lr, #1072]
	ldr	ip, [lr, #1076]
	vmov	s1, r5
	vmov	s0, r7
	ldr	r7, [lr, #1080]
	ldr	r5, [lr, #1084]
	vmov	s2, r9
	eor	r9, ip, r7
	vmov	s3, ip
	eor	ip, r8, r9
	vmov	s4, r9
	eor	r9, r0, fp
	vmov	s5, r0
	eor	r0, r4, r8
	vmov	s6, ip
	eor	r0, r0, r10
	eor	ip, r1, r4
	vmov	s7, r4
	eor	r4, r2, r5
	vmov	s9, r9
	eor	r9, r7, r4
	vmov	s8, r6
	eor	r0, r0, r6
	eor	ip, ip, fp
	ldr	r6, [lr, #0]
	vmov	s10, r9
	vmov	r7, s3
	vmov	s11, r2
	eor	r9, r2, r7
	vmov	r2, s2
	eor	r7, fp, r2
	eor	r0, r0, r7
	vmov	s12, r7
	eor	r0, r0, r9
	ldr	r7, [lr, #60]
	vmov	s13, r10
	eor	r0, r0, r7
	str	r0, [lr, #60]
	eor	r0, r0, r5
	str	r0, [lr, #1084]
	eor	r5, r10, r5
	ldr	r7, [lr, #1028]
	ldr	r0, [lr, #1024]
	eor	ip, ip, r7
	vmov	r10, s1
	eor	ip, ip, r10
	eor	ip, ip, r4
	eor	ip, ip, r6
	str	ip, [lr, #0]
	eor	ip, ip, r0
	eor	r6, r0, r8
	str	ip, [lr, #1024]
	eor	r6, r6, r5
	vmov	ip, s9
	eor	r6, r6, ip
	ldr	ip, [lr, #36]
	eor	r0, r0, r1
	eor	r6, r6, ip
	str	r6, [lr, #36]
	eor	r6, r6, r8
	str	r6, [lr, #1060]
	vmov	r6, s8
	eor	ip, r6, r0
	eor	ip, ip, r4
	vmov	s15, ip
	eor	ip, r2, r0
	vmov	r2, s6
	eor	ip, r2, ip
	eor	r5, r10, r5
	eor	r2, r6, r2
	eor	r4, r4, r2
	vmov	s6, r4
	eor	r5, r5, ip
	ldr	r4, [lr, #24]
	eor	r5, r5, r4
	str	r5, [lr, #24]
	eor	r5, r5, r10
	str	r5, [lr, #1048]
	vmov	r4, s3
	eor	r5, fp, r4
	eor	r5, r5, r8
	vmov	r8, s5
	eor	fp, r8, r7
	eor	r9, fp, r9
	ldr	r4, [lr, #12]
	vmov	r10, s9
	eor	r9, r9, r4
	str	r9, [lr, #12]
	eor	r9, r9, r1
	str	r9, [lr, #1036]
	vmov	r4, s0
	eor	r1, r1, r4
	vmov	r9, s12
	eor	r1, r1, r9
	eor	r1, r1, fp
	eor	r1, r1, r2
	ldr	r2, [lr, #28]
	eor	r1, r1, r2
	str	r1, [lr, #28]
	eor	r1, r1, r6
	str	r1, [lr, #1052]
	vmov	r1, s11
	vmov	r2, s7
	eor	r6, r1, r2
	eor	r6, r6, r0
	eor	r6, r6, r10
	ldr	r10, [lr, #8]
	eor	r0, r0, r9
	eor	r6, r6, r10
	str	r6, [lr, #8]
	eor	r6, r6, r8
	str	r6, [lr, #1032]
	eor	r8, r8, r2
	eor	r8, r8, ip
	ldr	r6, [lr, #20]
	ldr	r10, [lr, #4]
	eor	r8, r8, r6
	str	r8, [lr, #20]
	eor	r8, r8, r2
	str	r8, [lr, #1044]
	vmov	r6, s4
	eor	r8, r6, fp
	eor	r6, r1, r6
	eor	r6, r6, r9
	vmov	r9, s15
	eor	r9, r9, r8
	eor	r9, r9, r10
	str	r9, [lr, #4]
	eor	r9, r9, r7
	str	r9, [lr, #1028]
	vmov	r9, s13
	eor	r10, r9, r4
	eor	r7, r7, r10
	eor	r5, r5, r10
	eor	r5, r5, fp
	eor	r7, r0, r7
	vmov	fp, s1
	eor	fp, fp, r10
	eor	r0, r4, r0
	eor	r6, r6, fp
	ldr	r10, [lr, #52]
	eor	r2, r2, fp
	eor	r6, r6, r10
	vmov	r10, s10
	vmov	fp, s3
	str	r6, [lr, #52]
	eor	r6, r6, fp
	str	r6, [lr, #1076]
	eor	r10, r10, r7
	ldr	r6, [lr, #44]
	eor	fp, fp, r2
	eor	r7, r7, r6
	str	r7, [lr, #44]
	eor	r7, r7, r9
	vmov	r6, s6
	eor	r6, r6, r2
	ldr	r2, [lr, #16]
	str	r7, [lr, #1068]
	eor	r10, r10, r2
	ldr	r2, [lr, #40]
	str	r10, [lr, #16]
	eor	r5, r5, r2
	eor	r10, r10, r1
	str	r5, [lr, #40]
	vmov	r2, s2
	eor	r5, r5, r2
	ldr	r2, [lr, #48]
	eor	r0, r0, r8
	eor	r6, r6, r2
	ldr	r1, [lr, #32]
	str	r5, [lr, #1064]
	eor	r0, r0, r1
	str	r0, [lr, #32]
	eor	r0, r0, r4
	str	r0, [lr, #1056]
	ldr	r0, [lr, #56]
	str	r10, [lr, #1040]
	eor	fp, fp, r0
	str	r6, [lr, #48]
	ldr	r2, [lr, #1072]
	str	fp, [lr, #56]
	eor	r6, r6, r2
	ldr	r0, [lr, #1080]
	str	r6, [lr, #1072]
	eor	fp, fp, r0
	str	fp, [lr, #1080]
	add	lr, lr, #64
	cmp	r3, lr
	bne	.L41
	vmov	r0, s14
	add	r3, r0, #7168
	add	r9, r0, #6144
.L42:
	ldr	r5, [r9, #1032]
	ldr	r6, [r9, #1036]
	ldr	r7, [r9, #1040]
	ldr	r8, [r9, #1044]
	ldr	r10, [r9, #1048]
	ldr	fp, [r9, #1052]
	ldr	ip, [r9, #1056]
	ldr	lr, [r9, #1060]
	ldr	r2, [r9, #1064]
	ldr	r1, [r9, #1068]
	ldr	r0, [r9, #1072]
	vmov	s2, ip
	vmov	s0, r1
	ldr	ip, [r9, #1084]
	vmov	s3, r0
	vmov	s1, r2
	eor	r0, r7, r8
	ldr	r4, [r9, #1028]
	ldr	r1, [r9, #1076]
	ldr	r2, [r9, #1080]
	vmov	s4, r8
	eor	r8, lr, r2
	eor	r8, r8, r0
	vmov	s5, r0
	eor	r0, r6, r10
	vmov	s6, r0
	eor	r0, r7, r1
	vmov	s7, r7
	eor	r7, r5, r2
	eor	r7, r7, ip
	eor	r0, r6, r0
	eor	r7, r7, fp
	eor	r7, r7, r0
	vmov	s8, fp
	ldr	fp, [r9, #12]
	eor	r0, r4, r0
	eor	r0, r0, fp
	str	r0, [r9, #12]
	eor	r0, r0, r6
	ldr	fp, [r9, #4]
	str	r0, [r9, #1036]
	eor	r7, r7, fp
	str	r7, [r9, #4]
	eor	r7, r7, r4
	str	r7, [r9, #1028]
	vmov	fp, s2
	vmov	r7, s3
	eor	r0, r7, fp
	vmov	s9, r0
	eor	r4, r4, r0
	eor	r0, r5, r4
	vmov	s10, r5
	eor	r5, lr, r1
	eor	lr, r10, fp
	vmov	s11, r10
	vmov	r10, s1
	eor	fp, r10, r2
	eor	r2, fp, r5
	eor	r8, r8, lr
	eor	r5, r5, r0
	vmov	s12, r0
	ldr	r0, [r9, #40]
	vmov	s13, ip
	eor	r5, r5, r0
	str	r5, [r9, #40]
	eor	r5, r5, r10
	str	r5, [r9, #1064]
	vmov	r0, s7
	vmov	r5, s0
	eor	r10, r0, r5
	eor	r10, r10, fp
	eor	r10, r10, lr
	ldr	r0, [r9, #52]
	eor	r10, r10, r0
	str	r10, [r9, #52]
	eor	r10, r10, r1
	str	r10, [r9, #1076]
	ldr	r10, [r9, #1024]
	vmov	r0, s4
	eor	r6, r10, r6
	eor	r4, r6, r4
	vmov	s1, r10
	eor	r10, r5, ip
	eor	r1, r0, r1
	eor	r1, r1, r10
	eor	r1, r1, lr
	eor	r6, r6, r2
	vmov	ip, s5
	eor	fp, fp, r10
	eor	fp, fp, ip
	eor	ip, r7, ip
	eor	fp, fp, r4
	ldr	lr, [r9, #44]
	eor	r4, r4, lr
	str	r4, [r9, #44]
	eor	r4, r4, r5
	ldr	lr, [r9, #16]
	str	r4, [r9, #1068]
	eor	fp, fp, lr
	vmov	r4, s9
	ldr	lr, [r9, #56]
	vmov	r5, s8
	eor	r1, r1, lr
	eor	r4, r10, r4
	eor	r10, r5, r10
	str	fp, [r9, #16]
	eor	r8, r8, r10
	ldr	lr, [r9, #48]
	str	r1, [r9, #56]
	eor	r8, r8, lr
	str	r8, [r9, #48]
	eor	r8, r8, r7
	str	r8, [r9, #1072]
	ldr	r7, [r9, #1080]
	ldr	r8, [r9, #20]
	eor	r1, r1, r7
	str	r1, [r9, #1080]
	vmov	r1, s7
	eor	fp, fp, r1
	str	fp, [r9, #1040]
	vmov	r7, s10
	eor	r1, r7, r1
	eor	r1, r1, r6
	eor	r1, r1, r8
	str	r1, [r9, #20]
	eor	r1, r1, r0
	vmov	r0, s12
	str	r1, [r9, #1044]
	eor	r1, r0, r6
	ldr	r8, [r9, #32]
	eor	r0, r2, r0
	eor	r1, r1, r8
	vmov	r8, s6
	eor	r2, r2, r10
	vmov	fp, s2
	str	r1, [r9, #32]
	eor	r1, r1, fp
	str	r1, [r9, #1056]
	eor	r0, r0, r8
	ldr	r1, [r9, #60]
	eor	r2, r2, ip
	eor	r2, r2, r1
	ldr	r1, [r9, #28]
	str	r2, [r9, #60]
	eor	r0, r0, r1
	str	r0, [r9, #28]
	vmov	r1, s11
	eor	r0, r0, r5
	str	r0, [r9, #1052]
	vmov	r0, s13
	eor	r2, r2, r0
	str	r2, [r9, #1084]
	eor	r10, r1, r10
	eor	r0, r0, ip
	ldr	r2, [r9, #0]
	eor	r0, r0, r8
	eor	r0, r0, r2
	str	r0, [r9, #0]
	vmov	r2, s1
	eor	r0, r0, r2
	eor	r2, r2, r7
	str	r0, [r9, #1024]
	eor	r10, r10, r6
	ldr	r0, [r9, #36]
	eor	r4, r4, r2
	eor	r4, r4, r0
	ldr	r0, [r9, #24]
	eor	ip, ip, r2
	eor	r10, r10, r0
	str	r10, [r9, #24]
	eor	r10, r10, r1
	str	r4, [r9, #36]
	ldr	r0, [r9, #1060]
	str	r10, [r9, #1048]
	eor	r4, r4, r0
	ldr	r0, [r9, #8]
	str	r4, [r9, #1060]
	eor	ip, ip, r0
	str	ip, [r9, #8]
	eor	ip, ip, r7
	str	ip, [r9, #1032]
	add	r9, r9, #64
	cmp	r3, r9
	bne	.L42
	vpop	{s16}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	btfy_gf2t16_s4_asm, .-btfy_gf2t16_s4_asm
	.align	2
	.global	ibtfy_gf2t16_s4_asm
	.syntax unified
	.type	ibtfy_gf2t16_s4_asm, %function
ibtfy_gf2t16_s4_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16-s19}
	add	r3, r0, #1024
	mov	r10, r0
	vmov	s10, r0
.L49:
	ldr	lr, [r10, #8]
	ldr	fp, [r10, #60]
	ldr	r1, [r10, #1040]
	ldr	r4, [r10, #48]
	ldr	r2, [r10, #1072]
	ldr	r5, [r10, #36]
	ldr	r7, [r10, #40]
	ldr	r6, [r10, #1060]
	ldr	r8, [r10, #1064]
	eors	r2, r2, r4
	ldr	r9, [r10, #1084]
	ldr	r0, [r10, #16]
	eor	r8, r8, r7
	eors	r1, r1, r0
	str	r2, [r10, #1072]
	str	r1, [r10, #1040]
	eor	r9, fp, r9
	eors	r6, r6, r5
	ldr	fp, [r10, #1032]
	str	r6, [r10, #1060]
	eor	fp, fp, lr
	str	fp, [r10, #1032]
	eors	r6, r6, r2
	str	r8, [r10, #1064]
	ldr	r7, [r10, #1024]
	eor	r8, r8, r6
	vmov	s1, r8
	ldr	r4, [r10]
	eors	r6, r6, r1
	eors	r7, r7, r4
	eor	ip, r8, r9
	eor	r4, r7, fp
	str	r9, [r10, #1084]
	eor	r0, r4, ip
	eors	r5, r5, r0
	str	r5, [r10, #36]
	vmov	s0, ip
	str	r7, [r10, #1024]
	ldr	ip, [r10, #1056]
	ldr	r9, [r10, #1036]
	ldr	r5, [r10, #32]
	vmov	s2, r9
	eor	ip, ip, r5
	ldr	r5, [r10, #1028]
	str	ip, [r10, #1056]
	eor	ip, ip, r7
	vmov	s3, r4
	ldr	r7, [r10, #4]
	vmov	s5, r6
	eors	r5, r5, r7
	str	r5, [r10, #1028]
	eor	r7, r8, r5
	ldr	r8, [r10, #12]
	ldr	r5, [r10, #44]
	eor	r8, r9, r8
	eor	ip, r7, ip
	eor	r0, ip, r0
	str	r8, [r10, #1036]
	eor	r9, ip, r8
	eor	r4, r9, r5
	str	r4, [r10, #44]
	eors	r0, r0, r6
	vmov	s4, r9
	ldr	r4, [r10, #20]
	eor	r8, r8, r2
	ldr	r9, [r10, #1044]
	ldr	r6, [r10, #1048]
	eor	r9, r9, r4
	eor	r4, r9, r1
	str	r9, [r10, #1044]
	eor	r9, r4, r8
	eor	r9, r9, lr
	ldr	lr, [r10, #1068]
	str	r9, [r10, #8]
	ldr	r9, [r10, #52]
	eor	r5, r5, lr
	ldr	lr, [r10, #1076]
	str	r5, [r10, #1068]
	eors	r7, r7, r5
	eor	lr, lr, r9
	eor	fp, fp, lr
	str	lr, [r10, #1076]
	vmov	s6, r7
	eor	r1, r1, fp
	eor	r5, fp, r7
	ldr	r7, [r10, #1044]
	ldr	lr, [r10, #24]
	vmov	fp, s1
	eor	r6, r6, lr
	str	r6, [r10, #1048]
	eors	r6, r6, r2
	vmov	s8, r5
	eor	ip, r6, ip
	ldr	r2, [r10, #56]
	eor	r9, r6, r9
	eor	r9, r9, r5
	eor	r9, r9, r0
	str	r9, [r10, #52]
	ldr	r9, [r10, #1080]
	eor	r9, r9, r2
	str	r9, [r10, #1080]
	eor	r9, r9, r7
	vmov	r7, s3
	eor	r9, r9, r7
	vmov	s9, r9
	eor	r7, r9, r5
	ldr	r5, [r10, #1028]
	ldr	r9, [r10, #1084]
	eor	r5, r5, r9
	eors	r5, r5, r4
	eor	r4, ip, r7
	eor	r8, r8, r5
	eor	r8, r8, r7
	eor	r0, r8, r0
	ldr	r9, [r10, #32]
	eor	lr, lr, r8
	str	lr, [r10, #24]
	eors	r2, r2, r4
	ldr	lr, [r10, #28]
	str	r2, [r10, #56]
	eor	r9, r0, r9
	str	r9, [r10, #32]
	ldr	r9, [r10, #16]
	ldr	r8, [r10, #1052]
	vmov	r2, s0
	eor	r9, r1, r9
	eor	r8, lr, r8
	eor	r9, r9, r2
	str	r8, [r10, #1052]
	eor	fp, fp, r8
	eor	r9, r9, fp
	eor	r2, r5, r8
	eor	r9, r9, r0
	str	r9, [r10, #16]
	vmov	r0, s6
	eors	r2, r2, r0
	eors	r7, r7, r2
	ldr	r9, [r10, #4]
	ldr	r0, [r10, #48]
	eor	r7, r7, r9
	vmov	r9, s5
	eor	r8, r8, r0
	vmov	r0, s9
	eor	r8, r8, r9
	str	r7, [r10, #4]
	eor	r8, r8, r4
	vmov	r9, s4
	str	r8, [r10, #48]
	ldr	r7, [r10, #1076]
	vmov	r8, s2
	eors	r7, r7, r0
	eor	r7, r7, r9
	vmov	r9, s8
	ldr	r4, [r10]
	eor	r1, r1, r8
	eors	r6, r6, r4
	str	r1, [r10, #12]
	eor	lr, r7, lr
	eors	r6, r6, r5
	str	lr, [r10, #28]
	str	r6, [r10]
	ldr	r4, [r10, #60]
	ldr	lr, [r10, #40]
	eors	r2, r2, r4
	str	r2, [r10, #60]
	ldr	r0, [r10, #20]
	eor	r9, r9, lr
	str	r9, [r10, #40]
	eor	fp, fp, r0
	eor	fp, fp, ip
	eor	fp, fp, r7
	str	fp, [r10, #20]
	add	r10, r10, #64
	cmp	r3, r10
	bne	.L49
	vmov	r7, s10
	vmov	s18, r7
	mov	lr, r7
.L50:
	ldr	r7, [lr, #2096]
	ldr	r8, [lr, #2100]
	ldr	r9, [lr, #2104]
	ldr	r10, [lr, #2108]
	ldr	r4, [lr, #2084]
	ldr	r2, [lr, #2068]
	ldr	r0, [lr, #2072]
	ldr	fp, [lr, #3108]
	ldr	ip, [lr, #3112]
	ldr	r1, [lr, #3116]
	vmov	s0, r0
	eor	fp, r4, fp
	ldr	r0, [lr, #3120]
	ldr	r6, [lr, #3124]
	ldr	r5, [lr, #3128]
	vmov	s2, r2
	ldr	r2, [lr, #3100]
	vmov	s1, ip
	eors	r0, r0, r7
	eor	r6, r6, r8
	vmov	s3, r2
	ldr	r2, [lr, #3104]
	ldr	ip, [lr, #3132]
	str	fp, [lr, #3108]
	eor	ip, r10, ip
	str	r6, [lr, #3124]
	eors	r4, r4, r0
	ldr	r7, [lr, #3088]
	vmov	s4, r6
	str	r0, [lr, #3120]
	eor	r8, r1, r0
	vmov	s12, r4
	eor	r9, r9, r5
	vmov	s11, fp
	str	r9, [lr, #3128]
	vmov	s5, r7
	eors	r5, r5, r6
	vmov	s6, r5
	ldr	r7, [lr, #3092]
	vmov	r6, s2
	eors	r7, r7, r6
	ldr	r4, [lr, #2060]
	str	r7, [lr, #3092]
	vmov	s9, r0
	vmov	s13, r4
	ldr	r5, [lr, #2080]
	str	ip, [lr, #3132]
	eor	r6, r0, r7
	ldr	r4, [lr, #2048]
	vmov	s7, r2
	eors	r5, r5, r2
	str	r5, [lr, #3104]
	ldr	r2, [lr, #2088]
	vmov	s17, ip
	eor	r8, r8, r5
	vmov	s8, r8
	vmov	r8, s1
	eor	r2, r2, r8
	eor	r8, r8, fp
	vmov	s1, r8
	eor	fp, r9, r2
	str	r2, [lr, #3112]
	vmov	r8, s3
	eor	r0, r8, r5
	eors	r0, r0, r6
	vmov	s10, r0
	ldr	r8, [lr, #2052]
	ldr	r0, [lr, #2056]
	eor	r10, r10, r6
	vmov	s14, r0
	eor	r0, r8, r9
	vmov	s15, r0
	ldr	r0, [lr, #2096]
	eor	r0, r0, r9
	eors	r0, r0, r5
	eors	r0, r0, r7
	eor	r5, ip, r5
	ldr	r9, [lr, #2092]
	eor	r7, r4, ip
	eors	r2, r2, r5
	ldr	r4, [lr, #3096]
	eor	r1, r1, r9
	vmov	ip, s0
	eor	r4, r4, ip
	eors	r5, r5, r6
	eors	r7, r7, r4
	eor	ip, r1, r4
	str	r4, [lr, #3096]
	ldr	r9, [lr, #3080]
	vmov	s19, r5
	eor	r0, r0, ip
	vmov	s16, r2
	str	r1, [lr, #3116]
	eor	r4, r4, fp
	eor	r1, r1, fp
	ldr	r2, [lr, #3076]
	vmov	fp, s6
	eor	r8, r8, r2
	vmov	s6, r4
	vmov	r2, s8
	eor	r10, r10, r1
	eor	r2, r2, r8
	str	r8, [lr, #3076]
	vmov	r4, s5
	eor	fp, fp, ip
	vmov	s5, r2
	eor	fp, fp, r5
	str	fp, [lr, #2104]
	ldr	fp, [lr, #2064]
	vmov	r2, s15
	eor	fp, fp, r4
	eor	r6, fp, r6
	str	fp, [lr, #3088]
	ldr	r5, [lr, #2048]
	eors	r7, r7, r6
	str	r7, [lr, #2048]
	vmov	r7, s14
	eors	r6, r6, r7
	eor	r7, r7, r9
	str	r7, [lr, #3080]
	str	r6, [lr, #2056]
	ldr	r6, [lr, #2076]
	vmov	r9, s3
	vmov	s3, r1
	eor	r6, r6, r9
	vmov	r1, s4
	str	r6, [lr, #3100]
	eors	r4, r4, r6
	vmov	r9, s17
	eor	r6, fp, r6
	eor	r9, r9, r6
	eor	r9, r1, r9
	eor	r2, r2, r9
	vmov	s8, r9
	str	r2, [lr, #2052]
	eor	r2, r1, r7
	ldr	r9, [lr, #3072]
	eor	r5, r5, r9
	vmov	r9, s12
	eors	r4, r4, r5
	eor	r9, r9, r5
	vmov	s12, r2
	eor	r9, r9, r7
	vmov	r7, s16
	eor	r9, r9, r7
	str	r5, [lr, #3072]
	str	r9, [lr, #2084]
	vmov	r9, s13
	eor	r2, r9, fp
	eors	r2, r2, r1
	str	r2, [lr, #2060]
	ldr	r1, [lr, #3084]
	vmov	r2, s5
	eor	r9, r9, r1
	ldr	r1, [lr, #2100]
	eor	r4, r4, r9
	str	r9, [lr, #3084]
	eor	r1, r1, fp
	eor	r1, r1, ip
	eor	r4, r4, r8
	eors	r1, r1, r7
	str	r1, [lr, #2100]
	vmov	r1, s11
	eor	r9, r1, r9
	eors	r1, r1, r6
	eor	r5, r5, r9
	eors	r2, r2, r5
	str	r2, [lr, #2092]
	vmov	r2, s3
	eors	r0, r0, r1
	str	r0, [lr, #2096]
	eor	r10, r10, r1
	vmov	r0, s10
	vmov	r1, s2
	eors	r1, r1, r6
	str	r10, [lr, #2108]
	eors	r1, r1, r5
	eors	r5, r5, r2
	eors	r4, r4, r2
	vmov	r2, s19
	eor	r0, r0, r9
	eors	r4, r4, r2
	vmov	r2, s12
	str	r4, [lr, #2064]
	vmov	r4, s7
	eors	r4, r4, r5
	vmov	r6, s1
	eor	r8, r8, r2
	eor	r0, r0, r8
	eors	r1, r1, r2
	vmov	r2, s9
	eor	r2, r2, r8
	eors	r6, r6, r2
	str	r6, [lr, #2088]
	eors	r4, r4, r2
	vmov	r2, s0
	eors	r2, r2, r5
	str	r4, [lr, #2080]
	vmov	r4, s8
	eors	r2, r2, r4
	str	r2, [lr, #2072]
	vmov	r2, s6
	eors	r0, r0, r2
	eors	r1, r1, r2
	str	r0, [lr, #2076]
	str	r1, [lr, #2068]
	add	lr, lr, #64
	cmp	r3, lr
	bne	.L50
	vmov	r7, s18
	add	r3, r7, #5120
	add	r10, r7, #4096
	vmov	s17, r3
.L51:
	ldr	r4, [r10, #1056]
	ldr	r5, [r10, #1060]
	ldr	r6, [r10, #1064]
	ldr	r7, [r10, #1068]
	ldr	r8, [r10, #1072]
	ldr	r9, [r10, #1076]
	ldr	fp, [r10, #1080]
	ldr	r1, [r10, #52]
	ldr	r2, [r10, #56]
	ldr	r3, [r10, #60]
	eor	fp, r2, fp
	ldr	r0, [r10, #48]
	vmov	s0, r4
	eor	r8, r0, r8
	eor	r1, r1, r9
	ldr	lr, [r10, #12]
	vmov	s2, r3
	vmov	s1, lr
	ldr	r3, [r10, #40]
	ldr	ip, [r10, #44]
	eors	r6, r6, r3
	eor	ip, ip, r7
	ldr	lr, [r10, #36]
	eors	r7, r7, r6
	eor	lr, lr, r5
	vmov	s3, r7
	ldr	r3, [r10, #1048]
	ldr	r2, [r10, #1052]
	ldr	r4, [r10, #24]
	ldr	r0, [r10, #28]
	ldr	r7, [r10, #1040]
	eors	r0, r0, r2
	vmov	s4, r7
	eors	r4, r4, r3
	eor	r5, r5, r8
	vmov	s7, r5
	str	r6, [r10, #1064]
	str	ip, [r10, #1068]
	str	fp, [r10, #1080]
	ldr	r7, [r10, #1044]
	vmov	s5, r3
	eor	r3, r7, lr
	vmov	s6, r3
	str	r1, [r10, #1076]
	eor	r9, r9, r8
	str	lr, [r10, #1060]
	str	r4, [r10, #1048]
	str	r8, [r10, #1072]
	vmov	s9, r8
	ldr	r8, [r10, #1032]
	vmov	r3, s2
	ldr	r5, [r10, #1084]
	vmov	s8, r0
	eors	r5, r5, r3
	eors	r3, r3, r6
	str	r0, [r10, #1052]
	vmov	s10, r8
	eor	r6, r6, fp
	eor	r3, r3, ip
	eor	r8, ip, r5
	eor	fp, fp, r5
	vmov	s2, fp
	vmov	s11, r3
	ldr	fp, [r10, #56]
	vmov	s12, r8
	ldr	r0, [r10, #1028]
	str	r5, [r10, #1084]
	vmov	s14, r5
	eor	fp, fp, r1
	vmov	r3, s1
	ldr	r8, [r10, #1036]
	vmov	r5, s0
	eor	r8, r3, r8
	eor	r2, r2, r8
	str	r8, [r10, #1036]
	vmov	s13, r8
	ldr	r8, [r10, #20]
	vmov	s19, lr
	eor	r8, r8, r7
	ldr	r7, [r10, #32]
	eor	fp, fp, r8
	eors	r7, r7, r5
	eors	r2, r2, r7
	vmov	r5, s3
	eors	r5, r5, r7
	eors	r2, r2, r6
	vmov	s3, r2
	vmov	s15, r5
	str	r8, [r10, #1044]
	eor	ip, ip, r7
	str	r7, [r10, #1056]
	eor	r7, r4, ip
	eor	fp, fp, r7
	str	fp, [r10, #56]
	ldr	r2, [r10, #16]
	vmov	r5, s4
	eors	r2, r2, r5
	eor	r5, r5, ip
	vmov	s4, r5
	ldr	r5, [r10, #40]
	eor	r9, r9, r2
	eor	r5, r5, ip
	eor	r9, r9, r6
	eor	r9, r9, r7
	str	r9, [r10, #52]
	vmov	s16, r5
	ldr	ip, [r10, #4]
	vmov	r5, s9
	eor	ip, ip, r0
	eor	r9, r1, lr
	eor	r3, r3, ip
	vmov	s1, r3
	ldr	fp, [r10, #0]
	str	r2, [r10, #1040]
	eor	r8, r2, r8
	eor	lr, r5, ip
	str	ip, [r10, #1028]
	vmov	ip, s14
	eor	r5, r5, r8
	eor	ip, ip, lr
	vmov	r3, s13
	vmov	s9, r2
	eor	r2, fp, r3
	eors	r2, r2, r4
	eor	r2, r2, r8
	ldr	r4, [r10, #48]
	eor	r2, r2, ip
	eor	r4, r4, r8
	str	r2, [r10, #0]
	ldr	r2, [r10, #1024]
	eors	r4, r4, r7
	eor	fp, fp, r2
	eor	r3, r3, fp
	vmov	r2, s7
	vmov	r7, s15
	eors	r7, r7, r3
	eor	r7, r7, lr
	str	r7, [r10, #44]
	str	fp, [r10, #1024]
	eor	r2, r2, fp
	eors	r6, r6, r3
	vmov	r8, s0
	vmov	fp, s4
	eor	fp, fp, r6
	eor	fp, fp, ip
	str	fp, [r10, #16]
	vmov	fp, s5
	eor	fp, fp, r6
	eors	r0, r0, r3
	vmov	r7, s10
	eors	r3, r3, r7
	eor	r8, r8, r6
	eor	fp, fp, r9
	vmov	ip, s12
	eor	fp, fp, ip
	str	fp, [r10, #24]
	vmov	fp, s8
	eor	r9, fp, r9
	eor	r0, r0, fp
	vmov	fp, s11
	eor	fp, fp, r9
	eor	r4, r4, r9
	ldr	r9, [r10, #8]
	eors	r3, r3, r5
	eor	r9, r9, r7
	eor	fp, fp, r5
	str	r3, [r10, #8]
	eor	r1, r1, r9
	eor	r2, r2, r9
	eor	r2, r2, ip
	str	r2, [r10, #36]
	vmov	r2, s6
	eors	r2, r2, r1
	eors	r2, r2, r6
	eor	lr, lr, r1
	str	r2, [r10, #20]
	vmov	r2, s9
	eors	r2, r2, r1
	vmov	r1, s1
	eors	r1, r1, r2
	eors	r0, r0, r2
	str	r1, [r10, #12]
	eor	r8, r8, lr
	vmov	r1, s19
	str	fp, [r10, #60]
	str	r9, [r10, #1032]
	str	r8, [r10, #32]
	vmov	r2, s16
	eor	r1, r1, lr
	eors	r2, r2, r1
	str	r2, [r10, #40]
	vmov	r2, s3
	eors	r2, r2, r1
	vmov	r1, s2
	eors	r4, r4, r1
	eors	r0, r0, r1
	str	r2, [r10, #28]
	str	r0, [r10, #4]
	vmov	r3, s17
	str	r4, [r10, #48]
	add	r10, r10, #64
	cmp	r10, r3
	bne	.L51
	vmov	r7, s18
	add	r3, r7, #7168
	add	r10, r7, #6144
.L52:
	ldr	r0, [r10, #1036]
	ldr	r1, [r10, #1040]
	ldr	r2, [r10, #1044]
	ldr	r4, [r10, #1048]
	ldr	r6, [r10, #1056]
	ldr	r7, [r10, #1060]
	vmov	s0, r0
	ldr	r5, [r10, #1032]
	vmov	s1, r4
	ldr	r0, [r10, #1084]
	ldr	r4, [r10, #36]
	vmov	s4, r6
	eors	r7, r7, r4
	vmov	s2, r5
	vmov	s3, r0
	ldr	r0, [r10, #44]
	ldr	r6, [r10, #48]
	ldr	r9, [r10, #52]
	ldr	ip, [r10, #1076]
	ldr	lr, [r10, #1080]
	vmov	s5, r0
	ldr	r0, [r10, #56]
	ldr	r8, [r10, #28]
	ldr	fp, [r10, #16]
	ldr	r4, [r10, #20]
	eor	fp, fp, r1
	eor	ip, r9, ip
	eor	lr, lr, r0
	eors	r2, r2, r4
	vmov	s6, r8
	eor	r8, r6, r7
	str	r7, [r10, #1060]
	ldr	r6, [r10, #0]
	eor	r4, r4, fp
	vmov	s7, r6
	vmov	s9, r4
	ldr	r5, [r10, #40]
	eor	r7, ip, r7
	str	fp, [r10, #1040]
	str	lr, [r10, #1080]
	str	ip, [r10, #1076]
	eor	r0, r0, ip
	eor	ip, ip, fp
	vmov	s8, ip
	ldr	ip, [r10, #1064]
	ldr	r6, [r10, #4]
	eor	ip, ip, r5
	str	ip, [r10, #1064]
	eor	ip, lr, ip
	eors	r5, r5, r7
	eor	r7, ip, r7
	ldr	r4, [r10, #1028]
	eor	r1, r1, ip
	eors	r4, r4, r6
	vmov	s10, r5
	vmov	s11, r1
	eor	r9, r9, fp
	str	r2, [r10, #1044]
	vmov	r1, s5
	ldr	r5, [r10, #1068]
	str	r4, [r10, #1028]
	eors	r5, r5, r1
	vmov	s12, r4
	vmov	r4, s4
	ldr	r1, [r10, #32]
	str	r5, [r10, #1068]
	eors	r1, r1, r4
	vmov	r4, s3
	eor	r6, r4, r7
	vmov	s14, r6
	vmov	s13, r7
	str	r1, [r10, #1056]
	ldr	r7, [r10, #8]
	vmov	r6, s2
	eors	r7, r7, r6
	ldr	r6, [r10, #24]
	str	r7, [r10, #1032]
	vmov	s15, r7
	vmov	r7, s1
	eors	r6, r6, r7
	eor	r9, r9, ip
	eor	r8, r8, r6
	eors	r0, r0, r6
	vmov	s16, r0
	vmov	s17, r8
	str	r6, [r10, #1048]
	ldr	r8, [r10, #1052]
	vmov	r0, s6
	eor	r8, r0, r8
	eor	r0, fp, r2
	str	r8, [r10, #1052]
	eor	lr, lr, r8
	eor	r8, r5, r8
	eors	r5, r5, r1
	eor	r9, r9, r6
	eor	r9, r9, r5
	str	r9, [r10, #52]
	ldr	r9, [r10, #60]
	vmov	fp, s16
	eor	r9, r9, r4
	eor	r7, r7, r9
	eor	r5, r9, r5
	vmov	r4, s17
	eors	r4, r4, r5
	eors	r2, r2, r5
	eors	r4, r4, r0
	eor	fp, fp, r2
	str	fp, [r10, #56]
	str	r9, [r10, #1084]
	ldr	fp, [r10, #48]
	eor	r4, r4, lr
	str	r4, [r10, #48]
	ldr	r4, [r10, #1072]
	vmov	ip, s15
	eor	fp, fp, r4
	vmov	r4, s14
	eor	r0, fp, r0
	eors	r4, r4, r0
	eor	r4, r4, r8
	str	r4, [r10, #60]
	ldr	r4, [r10, #4]
	vmov	s1, r8
	eor	r4, r4, ip
	eor	r4, r4, lr
	vmov	lr, s8
	vmov	s14, r2
	str	fp, [r10, #1072]
	vmov	s3, r7
	vmov	r8, s12
	eor	r7, fp, r8
	vmov	r2, s0
	eor	r8, r2, r8
	eor	r4, r4, lr
	eor	r8, r8, lr
	ldr	lr, [r10, #12]
	str	r8, [r10, #12]
	eor	lr, lr, r2
	ldr	r8, [r10, #36]
	eor	r9, lr, r9
	vmov	r2, s4
	eor	r4, r4, r9
	str	r4, [r10, #4]
	eors	r2, r2, r7
	str	lr, [r10, #1036]
	eor	r8, r8, fp
	vmov	r4, s7
	eor	fp, r4, r6
	eor	fp, fp, r0
	eor	fp, fp, r9
	ldr	r9, [r10, #1024]
	eors	r1, r1, r7
	eor	r4, r4, r9
	eor	r8, r8, r4
	vmov	r9, s2
	eor	r9, r9, r4
	eor	r9, r9, r0
	str	r4, [r10, #1024]
	eor	r8, r8, ip
	eor	r8, r8, r5
	str	fp, [r10, #0]
	eor	r4, lr, r4
	vmov	r0, s11
	eors	r0, r0, r4
	eors	r0, r0, r7
	vmov	r5, s14
	eors	r0, r0, r5
	str	r0, [r10, #16]
	vmov	r0, s6
	eor	r0, r0, lr
	eors	r0, r0, r6
	vmov	r5, s13
	eors	r0, r0, r5
	vmov	r6, s5
	eors	r6, r6, r4
	eors	r5, r5, r4
	vmov	r4, s3
	eors	r4, r4, r5
	eor	r5, ip, r5
	vmov	r7, s1
	eors	r2, r2, r5
	eors	r4, r4, r7
	str	r2, [r10, #32]
	vmov	r2, s9
	eor	ip, ip, r1
	eor	r0, r0, ip
	str	r0, [r10, #28]
	eors	r6, r6, r1
	eors	r2, r2, r5
	vmov	r0, s10
	eor	r0, r0, ip
	str	r9, [r10, #8]
	str	r8, [r10, #36]
	str	r4, [r10, #24]
	str	r2, [r10, #20]
	str	r0, [r10, #40]
	str	r6, [r10, #44]
	add	r10, r10, #64
	cmp	r3, r10
	bne	.L52
	vpop	{s16-s19}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	ibtfy_gf2t16_s4_asm, .-ibtfy_gf2t16_s4_asm
