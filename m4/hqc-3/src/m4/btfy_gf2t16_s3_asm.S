	.cpu cortex-m4
	.fpu fpv4-sp-d16
	.align	2
	.global	btfy_gf2t16_s3_asm
	.syntax unified
	.type	btfy_gf2t16_s3_asm, %function
btfy_gf2t16_s3_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16-s23}
	add	r3, r0, #512
	vmov	s4, r3
	mov	r9, r0
	vmov	s11, r0
.L2:
	ldr	r0, [r9, #516]
	ldr	r8, [r9, #520]
	ldr	r10, [r9, #572]
	ldr	r4, [r9, #540]
	ldr	ip, [r9, #544]
	eor	fp, r10, r8
	vmov	s2, r4
	eor	lr, fp, ip
	vmov	s1, lr
	ldr	r1, [r9, #552]
	ldr	r5, [r9, #564]
	eor	r2, r1, r0
	eor	r6, r5, r4
	eor	r7, r6, r2
	eor	r10, r7, lr
	ldr	r5, [r9, #528]
	ldr	lr, [r9, #548]
	eor	r1, r5, fp
	eor	r4, r1, lr
	ldr	lr, [r9, #512]
	vmov	s3, fp
	eor	fp, r4, lr
	vmov	s5, r2
	ldr	r2, [r9, #16]
	eor	r10, r10, fp
	eor	r2, r2, r10
	vmov	s6, r10
	str	r2, [r9, #16]
	eor	r2, r2, r5
	ldr	r5, [r9, #524]
	str	r2, [r9, #528]
	eor	r2, ip, r5
	ldr	r10, [r9]
	eor	r7, r2, r7
	eor	r10, r10, r7
	str	r10, [r9]
	eor	r10, r10, lr
	str	r10, [r9, #512]
	ldr	r10, [r9, #536]
	vmov	s7, lr
	eor	lr, r2, r10
	vmov	s8, r7
	ldr	r10, [r9, #556]
	ldr	r5, [r9, #8]
	eor	r7, lr, r10
	eor	r5, r5, r7
	eor	r5, r5, fp
	str	r5, [r9, #8]
	eor	r5, r5, r8
	str	r5, [r9, #520]
	ldr	r5, [r9, #560]
	eor	r1, r1, r10
	eor	r6, r6, r5
	eor	lr, r0, lr
	eor	r8, lr, r8
	vmov	s9, r8
	eor	r5, r6, ip
	eor	r5, r5, r1
	eor	r5, r5, r8
	ldr	r8, [r9, #4]
	eor	r2, r2, r4
	eor	r8, fp, r8
	vmov	s10, r2
	vmov	s12, r1
	eor	r6, r6, r2
	vmov	r2, s3
	vmov	s13, r6
	eor	r8, r8, r5
	eor	r0, r0, r8
	eor	fp, fp, r6
	str	r8, [r9, #4]
	str	r0, [r9, #516]
	ldr	r8, [r9, #532]
	ldr	r4, [r9, #20]
	eor	r0, ip, r8
	eor	r4, r4, r0
	eor	r4, r4, r7
	eor	r4, r4, fp
	vmov	r7, s5
	eor	r7, r7, r0
	str	r4, [r9, #20]
	eor	r4, r4, r8
	str	r4, [r9, #532]
	ldr	r4, [r9, #568]
	eor	r8, r7, r10
	eor	r2, r4, r2
	vmov	r4, s2
	eor	r1, r2, r4
	eor	r8, r8, r1
	ldr	r4, [r9, #12]
	ldr	r6, [r9, #524]
	eor	r4, r8, r4
	eor	r6, r6, r4
	str	r4, [r9, #12]
	str	r6, [r9, #524]
	ldr	r4, [r9, #44]
	vmov	r6, s8
	eor	r6, r6, r4
	eor	r6, r6, r8
	eor	r6, r6, r5
	str	r6, [r9, #44]
	eor	r6, r6, r10
	ldr	r5, [r9, #32]
	ldr	r10, [r9, #36]
	vmov	r4, s1
	eor	r4, r4, lr
	eor	r5, r5, r1
	eor	r5, r5, r4
	eor	ip, ip, r5
	str	r5, [r9, #32]
	ldr	lr, [r9, #548]
	ldr	r5, [r9, #552]
	eor	r0, r0, r2
	str	r6, [r9, #556]
	vmov	r6, s7
	eor	r10, r10, r6
	eor	r10, r10, r4
	ldr	r1, [r9, #40]
	eor	lr, lr, r10
	eor	r1, r1, r0
	eor	r1, r1, fp
	str	r1, [r9, #40]
	eor	r1, r1, r5
	str	ip, [r9, #544]
	str	lr, [r9, #548]
	ldr	ip, [r9, #48]
	ldr	lr, [r9, #52]
	ldr	r5, [r9, #56]
	eor	ip, ip, r7
	vmov	r6, s6
	eor	ip, ip, r6
	eor	r4, r4, lr
	str	r10, [r9, #36]
	ldr	lr, [r9, #572]
	ldr	r6, [r9, #568]
	ldr	fp, [r9, #564]
	ldr	r10, [r9, #560]
	vmov	r2, s13
	eor	r4, r4, r2
	eor	fp, fp, r4
	str	r4, [r9, #52]
	ldr	r2, [r9, #28]
	ldr	r4, [r9, #24]
	eor	r10, r10, ip
	vmov	r7, s12
	eor	r0, r0, r2
	str	r1, [r9, #552]
	vmov	r1, s2
	eor	r5, r1, r5
	eor	r5, r5, r7
	eor	r6, r6, r5
	str	ip, [r9, #48]
	vmov	ip, s9
	eor	ip, ip, r8
	str	fp, [r9, #564]
	vmov	fp, s10
	eor	fp, fp, r4
	str	r10, [r9, #560]
	ldr	r10, [r9, #60]
	ldr	r7, [r9, #536]
	eor	ip, ip, r10
	eor	r7, r7, fp
	eor	lr, lr, ip
	str	r0, [r9, #28]
	eor	r0, r0, r1
	str	r5, [r9, #56]
	str	r6, [r9, #568]
	str	ip, [r9, #60]
	str	lr, [r9, #572]
	str	r0, [r9, #540]
	str	fp, [r9, #24]
	str	r7, [r9, #536]
	add	r9, r9, #64
	cmp	r3, r9
	bne	.L2
	vmov	r0, s11
	vmov	s16, r0
	mov	lr, r0
.L3:
	ldr	r1, [lr, #1576]
	ldr	r0, [lr, #1540]
	ldr	r7, [lr, #1544]
	eor	r2, r1, r0
	vmov	s3, r1
	ldr	r1, [lr, #1572]
	ldr	r10, [lr, #1568]
	ldr	r3, [lr, #1564]
	vmov	s6, r1
	ldr	r4, [lr, #1588]
	ldr	r8, [lr, #1596]
	eor	r5, r4, r3
	eor	r9, r8, r7
	eor	fp, r9, r10
	vmov	s1, r8
	vmov	s5, fp
	eor	r6, r5, r2
	eor	ip, r6, fp
	ldr	r8, [lr, #1552]
	vmov	s2, r4
	eor	r4, r9, r8
	eor	fp, r4, r1
	ldr	r1, [lr, #1536]
	vmov	s7, r3
	eor	r3, fp, r1
	vmov	s9, r2
	vmov	s8, r9
	vmov	s11, r8
	vmov	s15, fp
	ldr	r9, [lr, #1556]
	ldr	r2, [lr, #1040]
	eor	ip, ip, r3
	eor	r2, r2, r9
	vmov	s10, ip
	vmov	s20, r1
	vmov	s14, r9
	eor	r2, r2, ip
	str	r2, [lr, #1040]
	eor	r2, r2, r8
	str	r2, [lr, #1552]
	ldr	r2, [lr, #1548]
	ldr	r8, [lr, #1024]
	eor	ip, r10, r2
	eor	r8, r0, r8
	eor	r6, ip, r6
	eor	r8, r8, r6
	str	r8, [lr, #1024]
	eor	r8, r8, r1
	str	r8, [lr, #1536]
	ldr	r8, [lr, #1560]
	vmov	s12, r6
	eor	r6, ip, r8
	vmov	s13, r8
	ldr	r8, [lr, #1580]
	ldr	fp, [lr, #1032]
	eor	r9, r6, r8
	eor	fp, fp, r2
	eor	fp, fp, r9
	eor	fp, fp, r3
	str	fp, [lr, #1032]
	eor	fp, fp, r7
	str	fp, [lr, #1544]
	ldr	fp, [lr, #1584]
	eor	r4, r4, r8
	eor	r5, r5, fp
	eor	r6, r6, r0
	vmov	s18, r4
	vmov	s17, fp
	eor	fp, r5, r10
	eor	fp, fp, r4
	eor	r4, r6, r7
	eor	fp, fp, r4
	vmov	s19, r4
	eor	r4, r0, r1
	ldr	r1, [lr, #1028]
	eor	r7, r2, r7
	eor	r4, r4, r1
	eor	r4, r4, r3
	eor	r4, r4, fp
	vmov	r1, s15
	eor	ip, ip, r1
	eor	r5, r5, ip
	eor	r3, r3, r5
	vmov	r1, s11
	vmov	s21, ip
	vmov	s23, r5
	str	r4, [lr, #1028]
	eor	r4, r4, r0
	vmov	r0, s14
	ldr	ip, [lr, #1044]
	eor	r1, r0, r1
	eor	r1, r1, ip
	vmov	ip, s9
	str	r4, [lr, #1540]
	eor	r4, r10, r0
	eor	r1, r1, r4
	eor	r1, r1, r9
	eor	r1, r1, r3
	eor	ip, ip, r4
	eor	r9, ip, r8
	str	r1, [lr, #1044]
	eor	r1, r1, r0
	str	r1, [lr, #1556]
	ldr	r0, [lr, #1592]
	vmov	r1, s8
	eor	r1, r1, r0
	vmov	s22, r0
	vmov	r0, s7
	eor	r5, r1, r0
	ldr	r0, [lr, #1036]
	eor	r9, r9, r5
	eor	r7, r7, r0
	eor	r7, r7, r9
	eor	r2, r2, r7
	vmov	r0, s5
	eor	r0, r0, r6
	str	r7, [lr, #1036]
	str	r2, [lr, #1548]
	ldr	r7, [lr, #1056]
	vmov	r2, s6
	eor	r7, r7, r2
	eor	r7, r7, r5
	eor	r7, r7, r0
	str	r7, [lr, #1056]
	eor	r7, r7, r10
	str	r7, [lr, #1568]
	ldr	r6, [lr, #1064]
	ldr	r7, [lr, #1068]
	eor	r4, r4, r1
	eor	r6, r6, r8
	eor	r6, r6, r4
	eor	r6, r6, r3
	vmov	r5, s3
	vmov	r1, s12
	str	r6, [lr, #1064]
	eor	r6, r6, r5
	eor	r5, r8, r5
	eor	r5, r5, r7
	eor	r5, r5, r1
	eor	r5, r5, r9
	eor	r5, r5, fp
	ldr	r3, [lr, #1072]
	ldr	fp, [lr, #1076]
	vmov	r7, s10
	vmov	r1, s17
	str	r6, [lr, #1576]
	vmov	r6, s2
	eor	r3, r3, r6
	eor	r3, r3, ip
	eor	r3, r3, r7
	str	r3, [lr, #1072]
	eor	r3, r3, r1
	eor	r1, r1, r6
	eor	r1, r1, fp
	str	r5, [lr, #1068]
	eor	r5, r5, r8
	str	r5, [lr, #1580]
	ldr	r5, [lr, #1048]
	ldr	fp, [lr, #1052]
	vmov	ip, s7
	eor	r5, r5, ip
	vmov	r7, s21
	eor	r5, r5, r7
	str	r3, [lr, #1584]
	vmov	r3, s13
	str	r5, [lr, #1048]
	eor	r5, r5, r3
	eor	r3, r3, ip
	eor	r3, r3, fp
	eor	r3, r3, r4
	str	r3, [lr, #1052]
	eor	r3, r3, ip
	str	r3, [lr, #1564]
	ldr	r3, [lr, #1080]
	ldr	fp, [lr, #1084]
	eor	r1, r1, r0
	vmov	r8, s23
	eor	r1, r1, r8
	eor	r10, r10, r2
	vmov	r8, s20
	str	r1, [lr, #1076]
	eor	r1, r1, r6
	ldr	r6, [lr, #1060]
	eor	r10, r10, r8
	eor	r10, r10, r6
	vmov	r7, s22
	vmov	r4, s19
	vmov	r8, s18
	str	r1, [lr, #1588]
	vmov	r1, s1
	eor	ip, r1, ip
	eor	ip, ip, r3
	eor	ip, ip, r8
	vmov	r3, s4
	str	r5, [lr, #1560]
	eor	r5, r1, r7
	eor	r5, r5, fp
	eor	r5, r5, r4
	eor	r5, r5, r9
	eor	r10, r10, r0
	eor	r2, r2, r10
	str	r5, [lr, #1084]
	eor	r5, r5, r1
	str	ip, [lr, #1080]
	eor	ip, ip, r7
	str	r10, [lr, #1060]
	str	r2, [lr, #1572]
	str	ip, [lr, #1592]
	str	r5, [lr, #1596]
	add	lr, lr, #64
	cmp	r3, lr
	bne	.L3
	vmov	r0, s16
	vmov	s15, r0
	mov	fp, r0
.L4:
	ldr	lr, [fp, #2572]
	ldr	r4, [fp, #2576]
	ldr	r7, [fp, #2580]
	ldr	r5, [fp, #2584]
	ldr	r9, [fp, #2588]
	ldr	r10, [fp, #2592]
	ldr	r6, [fp, #2596]
	ldr	r2, [fp, #2620]
	vmov	s7, r6
	ldr	r0, [fp, #2612]
	ldr	r1, [fp, #2616]
	vmov	s0, r2
	ldr	ip, [fp, #2564]
	ldr	r8, [fp, #2568]
	vmov	s3, lr
	vmov	s5, r8
	vmov	s9, r9
	vmov	s6, r5
	vmov	s1, ip
	vmov	s12, r7
	ldr	ip, [fp, #2600]
	ldr	r2, [fp, #2608]
	vmov	s2, ip
	ldr	ip, [fp, #2604]
	eor	lr, ip, r4
	vmov	s4, lr
	eor	lr, r8, r7
	eor	r8, r9, r1
	eor	r1, r5, ip
	eor	r5, r4, r6
	eor	lr, lr, r5
	eor	r6, r9, r0
	vmov	s8, r6
	eor	r4, r2, r8
	eor	lr, lr, r4
	vmov	s10, r4
	vmov	r6, s3
	vmov	r4, s1
	eor	r9, r6, r10
	eor	r9, r9, r1
	vmov	s11, r9
	eor	r9, r4, r1
	ldr	r4, [fp, #2092]
	eor	r1, r0, r1
	vmov	s13, r9
	eor	lr, lr, r9
	eor	lr, lr, r4
	eor	r4, r7, r8
	vmov	r7, s2
	str	lr, [fp, #2092]
	eor	lr, lr, ip
	str	lr, [fp, #2604]
	eor	lr, r6, r7
	ldr	r7, [fp, #2108]
	eor	r1, r1, lr
	eor	r1, r1, r4
	eor	r1, r1, r7
	vmov	r7, s0
	str	r1, [fp, #2108]
	vmov	s0, r2
	eor	r1, r1, r7
	str	r1, [fp, #2620]
	eor	r1, r6, r8
	eor	r1, r1, r9
	ldr	r9, [fp, #2080]
	eor	r1, r1, r9
	str	r1, [fp, #2080]
	eor	r1, r1, r10
	str	r1, [fp, #2592]
	eor	r1, r10, ip
	eor	ip, ip, r2
	vmov	s14, ip
	vmov	ip, s11
	eor	r9, r7, r5
	vmov	s11, r5
	eor	ip, ip, r9
	ldr	r5, [fp, #2056]
	ldr	r2, [fp, #2060]
	eor	ip, ip, r5
	vmov	r5, s5
	str	ip, [fp, #2056]
	eor	ip, ip, r5
	eor	r7, r5, r7
	ldr	r5, [fp, #2076]
	eor	lr, r7, lr
	eor	r1, r1, lr
	str	ip, [fp, #2568]
	eor	r1, r1, r4
	vmov	r4, s4
	eor	r4, r4, r7
	eor	r1, r1, r2
	vmov	r2, s10
	str	r1, [fp, #2060]
	eor	r1, r1, r6
	str	r1, [fp, #2572]
	eor	r7, r10, r7
	eor	r4, r4, r2
	eor	r8, r8, r7
	vmov	r1, s6
	eor	r8, r8, r5
	eor	r10, r10, r0
	eor	r6, r6, r1
	str	r8, [fp, #2076]
	vmov	r5, s9
	eor	r8, r8, r5
	str	r8, [fp, #2588]
	vmov	r8, s7
	eor	r6, r6, r8
	eor	r6, r6, r7
	ldr	r7, [fp, #2104]
	eor	r4, r4, r7
	ldr	r7, [fp, #2616]
	str	r4, [fp, #2104]
	eor	r4, r4, r7
	str	r4, [fp, #2616]
	vmov	r7, s1
	ldr	r4, [fp, #2072]
	eor	ip, r7, r10
	vmov	r7, s2
	eor	r6, r6, r4
	vmov	r4, s0
	str	r6, [fp, #2072]
	eor	r6, r6, r1
	eor	r1, r1, r2
	eor	r2, r2, lr
	eor	r1, r1, r9
	str	r6, [fp, #2584]
	eor	r6, r8, r4
	ldr	r4, [fp, #2100]
	eor	r1, r1, ip
	eor	ip, r7, ip
	eor	r1, r1, r4
	str	r1, [fp, #2100]
	eor	r1, r1, r0
	str	r1, [fp, #2612]
	vmov	r4, s12
	ldr	r0, [fp, #2048]
	vmov	r1, s13
	eor	r5, r5, ip
	eor	r5, r5, r0
	ldr	r0, [fp, #2560]
	str	r5, [fp, #2048]
	eor	r5, r5, r0
	eor	r1, r0, r1
	str	r5, [fp, #2560]
	eor	r6, r6, r1
	eor	lr, lr, r1
	ldr	r1, [fp, #2084]
	ldr	r5, [fp, #2068]
	eor	lr, lr, r1
	vmov	r1, s11
	eor	r1, r0, r1
	str	lr, [fp, #2084]
	eor	r0, r0, r4
	eor	lr, lr, r8
	eor	r1, r1, ip
	eor	r9, r9, r0
	eor	r10, r10, r0
	str	lr, [fp, #2596]
	vmov	r0, s14
	eor	r2, r2, r10
	eor	r0, r0, r10
	eor	r0, r0, r5
	str	r0, [fp, #2068]
	vmov	r5, s8
	eor	r6, r6, r5
	eor	r9, r9, r5
	eor	r0, r0, r4
	ldr	r5, [fp, #2064]
	str	r0, [fp, #2580]
	eor	r1, r1, r5
	str	r1, [fp, #2064]
	ldr	r5, [fp, #2576]
	ldr	r0, [fp, #2096]
	eor	r1, r1, r5
	str	r1, [fp, #2576]
	ldr	r1, [fp, #2088]
	eor	r9, r9, r0
	eor	r2, r2, r1
	vmov	r0, s0
	str	r9, [fp, #2096]
	eor	r9, r9, r0
	str	r2, [fp, #2088]
	eor	r2, r2, r7
	str	r9, [fp, #2608]
	ldr	r0, [fp, #2052]
	str	r2, [fp, #2600]
	eor	r6, r6, r0
	vmov	r0, s1
	str	r6, [fp, #2052]
	eor	r6, r6, r0
	str	r6, [fp, #2564]
	add	fp, fp, #64
	cmp	r3, fp
	bne	.L4
	vmov	r0, s15
	vmov	s18, r0
	mov	lr, r0
.L5:
	ldr	r5, [lr, #3636]
	ldr	r6, [lr, #3640]
	ldr	r7, [lr, #3644]
	ldr	r8, [lr, #3596]
	ldr	r9, [lr, #3600]
	ldr	r10, [lr, #3604]
	ldr	fp, [lr, #3608]
	ldr	ip, [lr, #3612]
	ldr	r4, [lr, #3616]
	ldr	r0, [lr, #3620]
	ldr	r2, [lr, #3624]
	ldr	r1, [lr, #3628]
	vmov	s0, r7
	vmov	s1, r10
	ldr	r7, [lr, #3632]
	eor	r10, ip, r5
	eor	r10, r10, r7
	vmov	s2, r10
	eor	r10, r4, r5
	vmov	s3, r5
	eor	r5, ip, r2
	vmov	s6, r2
	vmov	s5, r4
	eor	r5, r5, r10
	vmov	s4, r5
	ldr	r4, [lr, #3588]
	ldr	r2, [lr, #3592]
	ldr	r5, [lr, #3584]
	vmov	s7, r2
	eor	r2, r1, r9
	vmov	s8, r1
	eor	r1, r9, r4
	vmov	s9, r4
	eor	r4, r8, fp
	vmov	s10, r4
	eor	r4, ip, r6
	vmov	s11, r6
	vmov	s12, r8
	eor	r6, r8, r4
	vmov	s13, fp
	eor	r8, fp, r0
	eor	fp, ip, r8
	vmov	s14, ip
	vmov	s16, r4
	eor	r4, r8, r1
	vmov	s17, r4
	eor	r4, r5, r0
	eor	r0, r5, r7
	eor	r0, r0, r10
	vmov	s15, fp
	vmov	ip, s1
	eor	fp, r9, ip
	eor	fp, fp, r4
	eor	r4, r10, r4
	vmov	s1, fp
	ldr	r10, [lr, #3092]
	eor	r0, r0, r2
	eor	r0, r0, r10
	str	r0, [lr, #3092]
	eor	r0, r0, ip
	str	r0, [lr, #3604]
	vmov	r0, s6
	eor	ip, r0, ip
	eor	r1, ip, r1
	eor	r4, r4, r1
	vmov	r10, s8
	ldr	fp, [lr, #3088]
	eor	r1, r8, r1
	eor	r4, r4, fp
	str	r4, [lr, #3088]
	eor	r4, r4, r9
	str	r4, [lr, #3600]
	eor	ip, r10, ip
	eor	r8, r10, r8
	vmov	r4, s2
	eor	r4, r4, r8
	vmov	s2, r4
	vmov	r4, s0
	vmov	fp, s5
	vmov	s19, r5
	eor	r5, fp, r4
	eor	r9, r9, r5
	vmov	r4, s9
	eor	r9, r9, r8
	eor	r8, r4, r8
	eor	r6, r6, r8
	ldr	r4, [lr, #3104]
	eor	r8, r0, r8
	eor	r6, r6, r4
	str	r6, [lr, #3104]
	eor	r6, r6, fp
	ldr	r4, [lr, #3080]
	vmov	fp, s17
	eor	r9, r9, r4
	vmov	r4, s7
	str	r9, [lr, #3080]
	eor	r9, r9, r4
	str	r9, [lr, #3592]
	str	r6, [lr, #3616]
	eor	r6, r4, r5
	vmov	r9, s16
	eor	r5, r5, r9
	eor	r9, r7, r9
	eor	r4, r4, r9
	eor	fp, fp, r5
	eor	r1, r1, r4
	eor	r2, r2, r4
	ldr	r4, [lr, #3124]
	eor	r5, ip, r5
	eor	fp, fp, r4
	ldr	r4, [lr, #3116]
	str	fp, [lr, #3124]
	eor	r1, r1, r4
	str	r1, [lr, #3116]
	eor	r1, r1, r10
	str	r1, [lr, #3628]
	vmov	r1, s3
	ldr	r4, [lr, #3084]
	eor	fp, fp, r1
	eor	r5, r5, r4
	eor	ip, r1, ip
	str	r5, [lr, #3084]
	vmov	r4, s12
	eor	r5, r5, r4
	str	r5, [lr, #3596]
	vmov	r5, s19
	eor	r4, r4, r6
	vmov	r1, s15
	eor	r1, r1, r4
	eor	r4, r5, r4
	ldr	r10, [lr, #3096]
	eor	r9, r9, r4
	eor	r1, r1, r10
	ldr	r10, [lr, #3128]
	eor	r8, r8, r4
	eor	r2, r2, r10
	str	fp, [lr, #3636]
	str	r2, [lr, #3128]
	str	r1, [lr, #3096]
	vmov	r10, s13
	eor	r1, r1, r10
	str	r1, [lr, #3608]
	vmov	r1, s11
	eor	r10, r10, r1
	eor	r2, r2, r1
	str	r2, [lr, #3640]
	eor	r10, r10, r6
	ldr	r1, [lr, #3100]
	ldr	r2, [lr, #3108]
	eor	r10, r10, r1
	eor	r8, r8, r2
	str	r10, [lr, #3100]
	vmov	r1, s14
	eor	r10, r10, r1
	vmov	r2, s0
	str	r10, [lr, #3612]
	str	r8, [lr, #3108]
	eor	r9, r9, ip
	vmov	r4, s1
	eor	r1, r2, r1
	vmov	r6, s10
	eor	r6, r6, r1
	eor	r4, r4, r1
	ldr	r1, [lr, #3112]
	eor	r6, r6, ip
	eor	r9, r9, r1
	ldr	r1, [lr, #3120]
	str	r9, [lr, #3112]
	eor	r4, r4, r1
	eor	r9, r9, r0
	str	r4, [lr, #3120]
	ldr	r0, [lr, #3620]
	eor	r4, r4, r7
	eor	r8, r8, r0
	ldr	r0, [lr, #3132]
	str	r8, [lr, #3620]
	eor	r6, r6, r0
	str	r6, [lr, #3132]
	eor	r6, r6, r2
	str	r9, [lr, #3624]
	str	r6, [lr, #3644]
	str	r4, [lr, #3632]
	ldr	r0, [lr, #3072]
	vmov	r1, s4
	eor	r1, r1, r0
	str	r1, [lr, #3072]
	eor	r1, r1, r5
	str	r1, [lr, #3584]
	ldr	r0, [lr, #3076]
	vmov	r1, s2
	eor	r1, r1, r0
	str	r1, [lr, #3076]
	vmov	r0, s9
	eor	r1, r1, r0
	str	r1, [lr, #3588]
	add	lr, lr, #64
	cmp	r3, lr
	bne	.L5
	vmov	r0, s18
	add	r3, r0, #4608
	vmov	s22, r0
	add	ip, r0, #4096
.L6:
	ldr	r1, [ip, #532]
	ldr	r2, [ip, #536]
	ldr	r4, [ip, #540]
	ldr	r5, [ip, #544]
	ldr	r6, [ip, #548]
	ldr	r7, [ip, #552]
	ldr	r8, [ip, #556]
	ldr	r9, [ip, #560]
	ldr	r10, [ip, #564]
	ldr	fp, [ip, #568]
	ldr	lr, [ip, #572]
	vmov	s2, r9
	vmov	s0, fp
	eor	fp, r7, r8
	vmov	s1, fp
	ldr	fp, [ip, #524]
	ldr	r0, [ip, #528]
	vmov	s3, r2
	eor	r9, r2, lr
	eor	r2, r7, r10
	vmov	s4, r2
	eor	r2, fp, r6
	eor	r2, r2, r1
	vmov	s5, r1
	eor	r1, r10, r8
	eor	r9, r9, r1
	vmov	s6, r8
	eor	r8, fp, r7
	ldr	r7, [ip, #520]
	vmov	s8, fp
	eor	fp, r5, r0
	eor	r9, r9, r8
	vmov	s7, r8
	eor	r8, r7, lr
	vmov	s9, lr
	eor	lr, r10, r6
	vmov	s10, lr
	eor	lr, r7, r5
	vmov	s11, r5
	vmov	s12, r7
	eor	r1, r4, r1
	ldr	r10, [ip, #0]
	eor	lr, lr, r4
	vmov	r5, s4
	eor	lr, lr, r5
	eor	lr, lr, r10
	eor	r10, r0, r8
	str	lr, [ip, #0]
	vmov	r7, s2
	eor	r10, r10, r1
	ldr	r5, [ip, #56]
	eor	r1, r7, r1
	eor	r10, r10, r5
	vmov	r5, s0
	str	r10, [ip, #56]
	eor	r10, r10, r5
	str	r10, [ip, #568]
	eor	r10, r8, fp
	vmov	s13, fp
	eor	r2, r2, r10
	eor	r10, r5, r10
	ldr	fp, [ip, #28]
	eor	r10, r10, fp
	str	r10, [ip, #28]
	eor	r10, r10, r4
	eor	r4, r4, r5
	ldr	fp, [ip, #24]
	str	r10, [ip, #540]
	eor	r2, r2, fp
	vmov	fp, s1
	str	r2, [ip, #24]
	vmov	r5, s3
	eor	r2, r2, r5
	str	r2, [ip, #536]
	vmov	r2, s5
	eor	r10, r2, r4
	eor	fp, fp, r10
	vmov	s0, fp
	eor	fp, r7, r10
	vmov	s1, r4
	vmov	r4, s10
	eor	r4, r4, fp
	vmov	s3, r4
	eor	r5, r5, r6
	eor	r9, r9, fp
	ldr	r4, [ip, #60]
	vmov	s10, fp
	eor	r9, r9, r4
	ldr	fp, [ip, #512]
	str	r9, [ip, #60]
	vmov	r4, s9
	eor	r9, r9, r4
	str	r9, [ip, #572]
	eor	lr, lr, fp
	eor	r4, fp, r4
	eor	r4, r4, r0
	str	lr, [ip, #512]
	eor	r4, r4, r6
	eor	r4, r4, r10
	ldr	r10, [ip, #48]
	ldr	r9, [ip, #516]
	eor	r4, r4, r10
	str	r4, [ip, #48]
	eor	r4, r4, r7
	str	r4, [ip, #560]
	eor	r8, fp, r8
	eor	r4, r9, r5
	vmov	r10, s7
	vmov	r7, s8
	eor	r5, r7, r5
	eor	r5, r5, r1
	eor	r10, r4, r10
	vmov	lr, s13
	eor	r4, lr, r4
	eor	lr, fp, lr
	eor	lr, lr, r1
	ldr	r1, [ip, #4]
	eor	fp, fp, r2
	eor	r5, r5, r1
	ldr	r1, [ip, #20]
	str	r5, [ip, #4]
	eor	lr, lr, r1
	eor	r5, r5, r9
	str	lr, [ip, #20]
	eor	lr, lr, r2
	str	lr, [ip, #532]
	eor	fp, fp, r4
	vmov	r1, s4
	eor	fp, fp, r1
	ldr	r1, [ip, #16]
	str	r5, [ip, #516]
	eor	fp, fp, r1
	str	fp, [ip, #16]
	eor	fp, fp, r0
	str	fp, [ip, #528]
	vmov	r2, s1
	vmov	r0, s6
	eor	r5, r2, r4
	eor	r2, r0, r2
	eor	r1, r0, r4
	vmov	r9, s12
	eor	r4, r9, r4
	vmov	fp, s10
	eor	r4, r4, fp
	ldr	fp, [ip, #52]
	eor	r2, r2, r10
	eor	r5, r5, fp
	ldr	fp, [ip, #44]
	str	r5, [ip, #52]
	eor	r4, r4, fp
	str	r4, [ip, #44]
	eor	r4, r4, r0
	ldr	fp, [ip, #564]
	ldr	r0, [ip, #32]
	eor	r5, r5, fp
	eor	r2, r2, r0
	str	r5, [ip, #564]
	str	r2, [ip, #32]
	vmov	r0, s11
	eor	r2, r2, r0
	eor	r0, r0, r8
	str	r2, [ip, #544]
	vmov	r2, s0
	str	r4, [ip, #556]
	eor	r10, r10, r0
	eor	r2, r2, r0
	ldr	r0, [ip, #12]
	eor	r2, r2, r0
	ldr	r0, [ip, #36]
	str	r2, [ip, #12]
	eor	r10, r10, r0
	eor	r2, r2, r7
	str	r10, [ip, #36]
	str	r2, [ip, #524]
	eor	r7, r7, r8
	vmov	r0, s3
	eor	r10, r10, r6
	eor	r1, r1, r7
	ldr	r2, [ip, #8]
	eor	r0, r0, r7
	eor	r1, r1, r2
	str	r1, [ip, #8]
	eor	r1, r1, r9
	str	r1, [ip, #520]
	ldr	r1, [ip, #40]
	str	r10, [ip, #548]
	eor	r0, r0, r1
	str	r0, [ip, #40]
	ldr	r1, [ip, #552]
	eor	r0, r0, r1
	str	r0, [ip, #552]
	add	ip, ip, #64
	cmp	r3, ip
	bne	.L6
	vmov	r0, s22
	add	r3, r0, #5632
	vmov	s16, r0
	add	r5, r0, #5120
.L7:
	ldr	r0, [r5, #532]
	ldr	r1, [r5, #536]
	ldr	r2, [r5, #540]
	ldr	r4, [r5, #544]
	ldr	r6, [r5, #548]
	ldr	r7, [r5, #552]
	ldr	r8, [r5, #556]
	ldr	r9, [r5, #560]
	ldr	r10, [r5, #564]
	ldr	fp, [r5, #568]
	ldr	ip, [r5, #572]
	vmov	s2, r0
	vmov	s3, ip
	ldr	ip, [r5, #524]
	vmov	s1, r2
	eor	lr, r8, r2
	vmov	s0, r8
	vmov	s4, r1
	ldr	r0, [r5, #520]
	ldr	r2, [r5, #56]
	eor	r1, r0, r7
	vmov	s5, r1
	eor	r1, fp, lr
	ldr	r8, [r5, #528]
	eor	lr, r10, lr
	vmov	s6, r10
	vmov	s7, r1
	eor	r1, r9, lr
	vmov	s8, r9
	ldr	r10, [r5, #516]
	eor	r9, r4, r8
	vmov	s9, r9
	eor	r9, r0, r8
	eor	r9, r9, lr
	eor	r9, r9, r2
	str	r9, [r5, #56]
	eor	r9, r9, fp
	eor	lr, ip, r6
	vmov	r2, s4
	str	r9, [r5, #568]
	eor	r9, r2, fp
	vmov	s11, fp
	vmov	s10, r9
	eor	r9, r10, r2
	vmov	s12, r10
	vmov	fp, s3
	eor	r10, fp, r8
	eor	r10, r10, r6
	vmov	r8, s2
	vmov	s13, r10
	eor	r10, r2, r8
	eor	r2, ip, r7
	eor	r10, r10, r2
	vmov	s14, ip
	eor	r10, r10, r1
	ldr	ip, [r5, #60]
	vmov	s17, r1
	eor	r10, r10, ip
	str	r10, [r5, #60]
	eor	r10, r10, fp
	str	r10, [r5, #572]
	vmov	r10, s7
	eor	ip, r2, r10
	vmov	s7, r7
	eor	r2, r9, r2
	eor	r1, r0, fp
	eor	fp, fp, ip
	vmov	s15, r2
	eor	ip, r9, ip
	vmov	s3, fp
	ldr	fp, [r5, #32]
	eor	r10, r8, r10
	eor	ip, ip, fp
	vmov	r7, s5
	str	ip, [r5, #32]
	eor	ip, ip, r4
	str	ip, [r5, #544]
	eor	r10, r10, r7
	ldr	r2, [r5, #0]
	eor	r9, r6, r9
	vmov	s18, lr
	vmov	ip, s12
	eor	fp, r8, lr
	eor	lr, ip, r4
	vmov	s19, r4
	vmov	r4, s6
	vmov	ip, s1
	eor	r8, ip, r4
	eor	lr, lr, r8
	eor	lr, lr, r7
	eor	lr, lr, r2
	vmov	r7, s13
	eor	r7, r7, r8
	vmov	s5, r7
	vmov	r2, s11
	vmov	r7, s9
	eor	r8, r2, r8
	eor	r2, r7, r9
	eor	r7, r7, r1
	vmov	s9, r9
	eor	r7, ip, r7
	vmov	r9, s10
	str	lr, [r5, #0]
	eor	fp, fp, r7
	eor	r9, r9, r7
	ldr	r7, [r5, #28]
	eor	r9, r9, r7
	str	r9, [r5, #28]
	eor	r9, r9, ip
	ldr	r7, [r5, #24]
	str	r9, [r5, #540]
	eor	fp, fp, r7
	vmov	r7, s4
	str	fp, [r5, #24]
	eor	fp, fp, r7
	vmov	r7, s8
	eor	r9, r7, r2
	str	fp, [r5, #536]
	ldr	fp, [r5, #512]
	eor	r10, r10, r9
	eor	r8, r8, r9
	ldr	r9, [r5, #44]
	eor	lr, lr, fp
	eor	r10, r10, r9
	str	r10, [r5, #44]
	vmov	r9, s0
	eor	r10, r10, r9
	str	r10, [r5, #556]
	ldr	r10, [r5, #52]
	eor	r9, r9, r2
	eor	r8, r8, r10
	str	r8, [r5, #52]
	eor	r8, r8, r4
	str	r8, [r5, #564]
	vmov	r8, s17
	eor	r10, r1, r8
	eor	r1, fp, r1
	eor	r4, fp, r4
	vmov	ip, s7
	eor	r4, r4, ip
	eor	r4, r4, r2
	ldr	r2, [r5, #16]
	str	lr, [r5, #512]
	eor	r4, r4, r2
	ldr	r2, [r5, #528]
	str	r4, [r5, #16]
	eor	r4, r4, r2
	str	r4, [r5, #528]
	vmov	r2, s15
	eor	r2, r2, r1
	eor	r9, r9, r1
	ldr	r1, [r5, #8]
	vmov	r4, s9
	eor	r9, r9, r1
	str	r9, [r5, #8]
	eor	r9, r9, r0
	ldr	r0, [r5, #36]
	str	r9, [r5, #520]
	eor	r2, r2, r0
	str	r2, [r5, #36]
	eor	r2, r2, r6
	vmov	r0, s2
	str	r2, [r5, #548]
	vmov	r2, s14
	eor	r1, fp, r0
	eor	fp, r2, fp
	eor	fp, fp, r4
	vmov	r4, s19
	vmov	r6, s11
	eor	r6, r6, r1
	eor	r4, r4, r1
	eor	fp, fp, r8
	ldr	r1, [r5, #4]
	eor	r10, r10, r6
	eor	fp, fp, r1
	vmov	r1, s18
	eor	r10, r10, r1
	vmov	r1, s5
	eor	r1, r1, r6
	ldr	r6, [r5, #48]
	str	fp, [r5, #4]
	eor	r1, r1, r6
	vmov	r6, s12
	eor	fp, fp, r6
	str	r1, [r5, #48]
	vmov	r6, s3
	eor	r1, r1, r7
	str	r1, [r5, #560]
	eor	r6, r6, r4
	eor	r8, r8, r4
	ldr	r4, [r5, #40]
	ldr	r1, [r5, #12]
	eor	r10, r10, r4
	eor	r6, r6, r1
	str	r10, [r5, #40]
	eor	r10, r10, ip
	str	r6, [r5, #12]
	ldr	r1, [r5, #20]
	eor	r6, r6, r2
	eor	r8, r8, r1
	str	r8, [r5, #20]
	eor	r8, r8, r0
	str	fp, [r5, #516]
	str	r10, [r5, #552]
	str	r8, [r5, #532]
	str	r6, [r5, #524]
	adds	r5, r5, #64
	cmp	r3, r5
	bne	.L7
	vmov	r0, s16
	add	r3, r0, #6656
	vmov	s13, r0
	add	lr, r0, #6144
.L8:
	ldr	r6, [lr, #524]
	ldr	r9, [lr, #528]
	ldr	r7, [lr, #532]
	ldr	fp, [lr, #536]
	ldr	ip, [lr, #520]
	ldr	r0, [lr, #556]
	ldr	r1, [lr, #560]
	ldr	r2, [lr, #564]
	ldr	r4, [lr, #568]
	ldr	r5, [lr, #572]
	vmov	s5, r9
	vmov	s1, r6
	vmov	s9, fp
	vmov	s2, r4
	ldr	r8, [lr, #548]
	ldr	r4, [lr, #552]
	vmov	s0, r0
	vmov	s4, r2
	vmov	s10, r8
	eor	r10, r0, r1
	ldr	r0, [lr, #540]
	ldr	r6, [lr, #544]
	vmov	s3, r0
	vmov	s6, r6
	vmov	s7, ip
	eor	r0, r5, r9
	eor	r0, r0, r2
	eor	r2, r6, r9
	eor	r9, r8, r1
	ldr	r1, [lr, #516]
	eor	r6, ip, r10
	eor	ip, r4, r7
	vmov	r8, s2
	vmov	s8, r1
	eor	r10, fp, r10
	vmov	fp, s3
	ldr	r1, [lr, #512]
	vmov	s11, r10
	eor	r10, fp, r8
	ldr	fp, [lr, #56]
	eor	r0, r0, r10
	eor	r0, r0, r6
	eor	r0, r0, fp
	str	r0, [lr, #56]
	eor	r0, r0, r8
	vmov	fp, s0
	str	r0, [lr, #568]
	vmov	r0, s1
	eor	r8, r0, r4
	vmov	s12, r8
	eor	r4, r1, fp
	vmov	s2, r4
	eor	r4, r7, r10
	eor	r10, r10, r8
	eor	r8, r0, fp
	vmov	fp, s4
	eor	r8, r8, r5
	eor	r0, r1, fp
	eor	ip, ip, r0
	eor	r9, r9, r0
	eor	r0, r2, r0
	vmov	s14, r9
	vmov	r9, s11
	eor	r0, r0, r9
	ldr	r9, [lr, #20]
	eor	r0, r0, r9
	str	r0, [lr, #20]
	eor	r0, r0, r7
	str	r0, [lr, #532]
	vmov	r0, s10
	eor	r9, r1, r0
	vmov	r1, s9
	vmov	s15, r9
	eor	r9, r1, r0
	eor	r6, r9, r6
	eor	r7, r7, r9
	vmov	r0, s8
	eor	r9, r0, r9
	eor	r10, r10, r9
	ldr	r1, [lr, #32]
	eor	r2, r9, r2
	eor	r10, r10, r1
	eor	r8, r8, r2
	vmov	r1, s6
	str	r10, [lr, #32]
	eor	r10, r10, r1
	vmov	s6, r9
	str	r10, [lr, #544]
	vmov	r10, s7
	ldr	r9, [lr, #8]
	eor	r1, r10, r1
	eor	r8, r8, r9
	str	r8, [lr, #8]
	eor	r8, r8, r10
	str	r8, [lr, #520]
	vmov	r9, s3
	ldr	r10, [lr, #52]
	eor	r2, r9, r2
	eor	ip, ip, r2
	ldr	r8, [lr, #16]
	eor	r2, r5, r2
	eor	r2, r2, r10
	str	r2, [lr, #52]
	eor	ip, ip, r8
	ldr	r10, [lr, #48]
	eor	r2, r2, fp
	eor	fp, r9, fp
	str	r2, [lr, #564]
	vmov	r8, s5
	ldr	r2, [lr, #4]
	str	ip, [lr, #16]
	eor	ip, ip, r8
	str	ip, [lr, #528]
	eor	r6, r6, fp
	eor	r6, r6, r2
	str	r6, [lr, #4]
	eor	r6, r6, r0
	eor	r2, r8, r4
	str	r6, [lr, #516]
	vmov	r6, s15
	eor	r6, r6, r2
	eor	r6, r6, r10
	ldr	r10, [lr, #560]
	str	r6, [lr, #48]
	eor	r6, r6, r10
	vmov	r10, s1
	str	r6, [lr, #560]
	eor	r6, r5, r1
	eor	ip, r10, r6
	eor	r7, r7, ip
	vmov	r10, s6
	eor	r6, r4, r6
	eor	r10, r10, ip
	ldr	ip, [lr, #28]
	eor	r8, r8, r6
	eor	r8, r8, ip
	vmov	ip, s12
	str	r8, [lr, #28]
	eor	r6, ip, r6
	eor	r4, r4, ip
	eor	ip, r1, ip
	eor	r8, r8, r9
	eor	r1, r0, r1
	str	r8, [lr, #540]
	ldr	r8, [lr, #24]
	eor	ip, ip, fp
	eor	r7, r7, r8
	str	r7, [lr, #24]
	vmov	r8, s9
	eor	r7, r7, r8
	vmov	r8, s11
	eor	r4, r4, r8
	eor	r1, r1, r8
	eor	r1, r1, r2
	str	r7, [lr, #536]
	ldr	r7, [lr, #0]
	ldr	r2, [lr, #44]
	eor	ip, ip, r7
	vmov	r7, s14
	eor	r1, r1, r2
	ldr	r2, [lr, #60]
	eor	r7, r7, r6
	eor	r4, r4, r2
	str	r1, [lr, #44]
	vmov	r2, s0
	str	ip, [lr, #0]
	str	r4, [lr, #60]
	eor	r4, r4, r5
	eor	r1, r1, r2
	str	r1, [lr, #556]
	ldr	r1, [lr, #512]
	str	r4, [lr, #572]
	eor	ip, ip, r1
	str	ip, [lr, #512]
	vmov	r1, s2
	eor	r0, r0, r1
	eor	r0, r0, r6
	eor	r10, r10, r1
	ldr	r1, [lr, #40]
	eor	r7, r7, r1
	ldr	r1, [lr, #12]
	str	r7, [lr, #40]
	eor	r0, r0, r1
	str	r0, [lr, #12]
	vmov	r1, s1
	eor	r0, r0, r1
	str	r0, [lr, #524]
	ldr	r0, [lr, #36]
	eor	r10, r10, r0
	vmov	r0, s10
	str	r10, [lr, #36]
	eor	r10, r10, r0
	str	r10, [lr, #548]
	ldr	r0, [lr, #552]
	eor	r7, r7, r0
	str	r7, [lr, #552]
	add	lr, lr, #64
	cmp	r3, lr
	bne	.L8
	vmov	r0, s13
	add	r3, r0, #7680
	add	r9, r0, #7168
.L9:
	ldr	r2, [r9, #528]
	ldr	fp, [r9, #532]
	ldr	lr, [r9, #536]
	ldr	r5, [r9, #540]
	ldr	r1, [r9, #544]
	ldr	r4, [r9, #548]
	ldr	ip, [r9, #552]
	ldr	r6, [r9, #556]
	ldr	r7, [r9, #572]
	ldr	r10, [r9, #564]
	ldr	r0, [r9, #568]
	vmov	s0, r6
	eor	r8, ip, r5
	vmov	s6, ip
	ldr	ip, [r9, #524]
	ldr	r6, [r9, #560]
	vmov	s1, r8
	eor	r8, r7, r6
	vmov	s2, r8
	eor	r8, r5, r10
	vmov	s4, r8
	vmov	s3, r10
	eor	r8, r7, r4
	vmov	s5, r4
	eor	r10, r1, fp
	eor	r8, r8, r5
	vmov	s7, r1
	ldr	r4, [r9, #520]
	vmov	s8, r7
	eor	r1, r4, lr
	eor	r1, r1, r7
	eor	r7, ip, r4
	eor	r1, r1, r2
	vmov	s10, r2
	vmov	s9, r7
	eor	r8, r8, r7
	eor	r7, r4, r6
	eor	r4, r2, r0
	eor	r2, lr, r10
	eor	r10, r0, r10
	vmov	s11, r7
	vmov	s13, r4
	eor	r8, r8, r2
	eor	r1, r1, r10
	ldr	r7, [r9, #28]
	vmov	s14, r10
	eor	r1, r1, r7
	str	r1, [r9, #28]
	eor	r1, r1, r5
	str	r1, [r9, #540]
	ldr	r1, [r9, #24]
	eor	r7, ip, lr
	eor	r8, r8, r1
	str	r8, [r9, #24]
	eor	r8, r8, lr
	ldr	r5, [r9, #516]
	str	r8, [r9, #536]
	eor	r7, r7, r6
	eor	r7, r7, fp
	ldr	r1, [r9, #512]
	vmov	r8, s7
	vmov	s12, r7
	eor	lr, r5, lr
	vmov	r4, s6
	eor	r7, r5, r8
	eor	r7, r7, r4
	vmov	r4, s4
	eor	r7, r7, r4
	vmov	r10, s9
	eor	r7, r7, r10
	ldr	r10, [r9, #0]
	vmov	s15, ip
	eor	r7, r7, r10
	str	r7, [r9, #0]
	eor	r7, r7, r1
	str	r7, [r9, #512]
	eor	r7, ip, r0
	eor	r7, r7, lr
	vmov	r10, s1
	eor	r7, r7, r10
	ldr	ip, [r9, #32]
	vmov	r10, s3
	eor	r7, r7, ip
	str	r7, [r9, #32]
	eor	r7, r7, r8
	str	r7, [r9, #544]
	vmov	r7, s0
	eor	ip, r1, r7
	eor	ip, ip, r10
	eor	ip, ip, r6
	eor	ip, ip, r2
	ldr	r2, [r9, #20]
	vmov	r10, s14
	eor	ip, ip, r2
	str	ip, [r9, #20]
	eor	r2, r1, lr
	eor	ip, ip, fp
	str	ip, [r9, #532]
	vmov	s16, r2
	vmov	ip, s5
	eor	r2, ip, r4
	vmov	ip, s2
	eor	ip, ip, r2
	eor	r2, r1, r2
	eor	r1, r5, r1
	vmov	s17, ip
	eor	r1, r1, r10
	vmov	s2, r1
	vmov	r1, s13
	eor	fp, fp, r2
	eor	fp, fp, r1
	ldr	ip, [r9, #48]
	eor	fp, fp, ip
	str	fp, [r9, #48]
	eor	fp, fp, r6
	vmov	ip, s11
	eor	r10, ip, r10
	str	fp, [r9, #560]
	eor	ip, r7, ip
	eor	r4, r4, ip
	eor	r4, r4, r1
	ldr	r1, [r9, #56]
	vmov	r6, s1
	eor	r4, r4, r1
	str	r4, [r9, #56]
	eor	r4, r4, r0
	str	r4, [r9, #568]
	eor	r0, lr, r2
	eor	r0, r0, ip
	vmov	r1, s10
	eor	lr, r1, lr
	vmov	r4, s6
	eor	r8, r8, lr
	ldr	fp, [r9, #4]
	eor	lr, r6, lr
	eor	r0, r0, fp
	str	r0, [r9, #4]
	eor	r0, r0, r5
	str	r0, [r9, #516]
	vmov	r0, s17
	eor	r2, r4, r2
	eor	lr, lr, r10
	eor	r0, r0, r8
	ldr	r5, [r9, #52]
	vmov	fp, s9
	eor	r0, r0, r5
	vmov	r5, s3
	str	r0, [r9, #52]
	eor	r0, r0, r5
	str	r0, [r9, #564]
	ldr	r0, [r9, #44]
	vmov	r5, s16
	eor	lr, lr, r0
	str	lr, [r9, #44]
	eor	lr, lr, r7
	vmov	r0, s8
	eor	r7, r7, r0
	str	lr, [r9, #556]
	eor	r5, r5, r7
	eor	r5, r5, fp
	ldr	fp, [r9, #36]
	eor	r6, r7, r6
	eor	r5, r5, fp
	vmov	ip, s2
	vmov	fp, s5
	str	r5, [r9, #36]
	eor	r5, r5, fp
	eor	fp, fp, r7
	str	r5, [r9, #548]
	eor	fp, fp, r8
	ldr	r5, [r9, #8]
	eor	ip, ip, r6
	eor	fp, fp, r5
	vmov	r5, s12
	eor	r5, r5, r6
	ldr	r6, [r9, #12]
	str	fp, [r9, #8]
	eor	ip, ip, r6
	ldr	lr, [r9, #520]
	ldr	r6, [r9, #60]
	eor	fp, fp, lr
	eor	r5, r5, r6
	str	r5, [r9, #60]
	eor	r5, r5, r0
	vmov	r6, s15
	str	ip, [r9, #12]
	eor	r7, r6, r7
	eor	r7, r7, r2
	eor	ip, ip, r6
	str	fp, [r9, #520]
	ldr	r0, [r9, #16]
	eor	r8, r8, r2
	eor	r8, r8, r0
	str	r8, [r9, #16]
	eor	r8, r8, r1
	eor	r7, r7, r10
	ldr	r0, [r9, #40]
	str	r5, [r9, #572]
	eor	r7, r7, r0
	str	r7, [r9, #40]
	eor	r7, r7, r4
	str	ip, [r9, #524]
	str	r8, [r9, #528]
	str	r7, [r9, #552]
	add	r9, r9, #64
	cmp	r3, r9
	bne	.L9
	vpop	{s16-s23}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	btfy_gf2t16_s3_asm, .-btfy_gf2t16_s3_asm
	.align	2
	.global	ibtfy_gf2t16_s3_asm
	.syntax unified
	.type	ibtfy_gf2t16_s3_asm, %function
ibtfy_gf2t16_s3_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16-s23}
	add	r3, r0, #512
	mov	fp, r0
	vmov	s7, r0
.L21:
	ldr	r0, [fp, #512]
	ldr	r1, [fp, #516]
	ldr	r2, [fp, #520]
	ldr	r4, [fp, #524]
	ldr	r5, [fp, #528]
	ldr	r6, [fp, #532]
	ldr	r7, [fp, #536]
	ldr	r8, [fp, #540]
	ldr	r9, [fp, #544]
	ldr	r10, [fp, #548]
	ldr	ip, [fp, #4]
	ldr	lr, [fp]
	eor	r1, ip, r1
	eor	r0, r0, lr
	ldr	ip, [fp, #8]
	ldr	lr, [fp, #20]
	eor	r2, r2, ip
	eor	r6, r6, lr
	ldr	ip, [fp, #12]
	str	r0, [fp, #512]
	eor	r4, r4, ip
	ldr	ip, [fp, #16]
	str	r6, [fp, #532]
	eor	r5, r5, ip
	ldr	ip, [fp, #24]
	str	r1, [fp, #516]
	eor	r7, r7, ip
	ldr	ip, [fp, #28]
	str	r2, [fp, #520]
	eor	r8, ip, r8
	ldr	ip, [fp, #32]
	str	r4, [fp, #524]
	eor	r9, ip, r9
	eor	r6, r6, r9
	eor	lr, r6, lr
	vmov	s1, lr
	ldr	lr, [fp, #36]
	ldr	ip, [fp, #40]
	eor	r10, lr, r10
	eor	lr, r0, lr
	vmov	s2, lr
	ldr	lr, [fp, #552]
	str	r7, [fp, #536]
	eor	lr, ip, lr
	eor	r4, r4, r9
	eors	r7, r7, r4
	str	lr, [fp, #552]
	eor	lr, lr, r1
	str	r5, [fp, #528]
	str	r8, [fp, #540]
	str	r9, [fp, #544]
	str	r10, [fp, #548]
	vmov	s3, r7
	eors	r1, r1, r7
	ldr	r7, [fp, #60]
	ldr	ip, [fp, #572]
	vmov	s9, r8
	eor	ip, ip, r7
	str	ip, [fp, #572]
	eor	ip, ip, r2
	eor	r5, ip, r5
	eor	r10, r5, r10
	eor	r0, r10, r0
	eors	r2, r2, r1
	ldr	r7, [fp, #4]
	vmov	s6, r2
	eors	r7, r7, r0
	vmov	s5, r7
	vmov	s8, r5
	eor	r10, r10, r4
	ldr	r7, [fp, #24]
	ldr	r2, [fp, #564]
	eor	r7, r7, r10
	str	r7, [fp, #24]
	ldr	r7, [fp, #52]
	ldr	r5, [fp, #48]
	eors	r2, r2, r7
	str	r2, [fp, #564]
	eor	r2, r8, r2
	ldr	r8, [fp, #560]
	eor	r8, r5, r8
	str	r8, [fp, #560]
	eor	r8, r8, r2
	eor	r2, r2, lr
	eor	r10, r10, r8
	eor	r8, r8, r9
	eor	r9, ip, r9
	eor	r1, r1, r9
	eors	r4, r4, r2
	eor	r2, r2, r9
	eors	r7, r7, r1
	eor	r7, r7, r10
	ldr	r9, [fp]
	eor	lr, lr, r6
	eor	r9, r9, r4
	str	r9, [fp]
	str	r7, [fp, #52]
	eor	r5, lr, r5
	eors	r2, r2, r0
	eors	r5, r5, r2
	ldr	r9, [fp, #16]
	str	r5, [fp, #48]
	eor	r9, r9, r2
	str	r9, [fp, #16]
	vmov	r9, s2
	eor	r9, r9, r1
	str	r9, [fp, #36]
	eor	r10, r0, r10
	vmov	r9, s9
	ldr	r7, [fp, #32]
	ldr	r2, [fp, #56]
	ldr	r5, [fp, #568]
	eors	r5, r5, r2
	eor	ip, ip, r5
	str	r5, [fp, #568]
	eor	r6, r6, ip
	eor	ip, ip, r9
	eor	r7, r7, ip
	eors	r7, r7, r1
	str	r7, [fp, #32]
	ldr	r5, [fp, #40]
	ldr	r1, [fp, #44]
	eor	r9, r9, r2
	eors	r5, r5, r6
	ldr	r2, [fp, #28]
	eor	r5, r5, r10
	eors	r6, r6, r2
	str	r6, [fp, #28]
	str	r5, [fp, #40]
	ldr	r7, [fp, #556]
	eors	r4, r4, r1
	eors	r1, r1, r7
	eor	lr, lr, r1
	eor	lr, lr, ip
	vmov	r6, s3
	vmov	r2, s8
	eors	r2, r2, r1
	eor	r9, r9, r2
	eor	r8, r8, r2
	str	r9, [fp, #56]
	vmov	ip, s6
	eor	r8, r8, ip
	eor	r4, r4, lr
	eor	r4, r4, r8
	str	r1, [fp, #556]
	eors	r6, r6, r1
	ldr	r5, [fp, #8]
	ldr	r2, [fp, #12]
	eors	r5, r5, r6
	vmov	r7, s1
	eors	r5, r5, r0
	eors	r6, r6, r7
	eor	r6, r6, r10
	vmov	r1, s5
	eor	r1, r1, r8
	eor	ip, ip, lr
	ldr	r9, [fp, #60]
	eor	lr, lr, r2
	eor	ip, ip, r9
	str	r5, [fp, #8]
	str	r6, [fp, #20]
	str	r1, [fp, #4]
	str	r4, [fp, #44]
	str	ip, [fp, #60]
	str	lr, [fp, #12]
	add	fp, fp, #64
	cmp	fp, r3
	bne	.L21
	vmov	r6, s7
	vmov	s22, r6
	mov	fp, r6
.L22:
	ldr	r2, [fp, #1544]
	ldr	r7, [fp, #1044]
	ldr	r8, [fp, #1048]
	ldr	r0, [fp, #1072]
	vmov	s1, r7
	vmov	s0, r0
	ldr	r9, [fp, #1080]
	ldr	r7, [fp, #1084]
	vmov	s2, r9
	ldr	r0, [fp, #1076]
	ldr	r9, [fp, #1560]
	vmov	s3, r7
	eor	r9, r9, r8
	vmov	s5, r0
	vmov	s6, r2
	ldr	r7, [fp, #1564]
	ldr	r1, [fp, #1540]
	vmov	s4, r7
	ldr	r8, [fp, #1028]
	ldr	r5, [fp, #1036]
	ldr	r6, [fp, #1040]
	eor	r1, r8, r1
	ldr	r10, [fp, #1056]
	ldr	ip, [fp, #1060]
	ldr	lr, [fp, #1064]
	ldr	r2, [fp, #1576]
	ldr	r7, [fp, #1568]
	ldr	r0, [fp, #1572]
	eor	r2, r2, lr
	eor	r7, r10, r7
	str	r2, [fp, #1576]
	vmov	s7, r2
	ldr	r2, [fp, #1552]
	ldr	r4, [fp, #1556]
	eors	r6, r6, r2
	str	r7, [fp, #1568]
	vmov	s8, r7
	ldr	r7, [fp, #1548]
	ldr	lr, [fp, #1580]
	eors	r5, r5, r7
	eor	r10, r10, r9
	vmov	s9, r7
	eor	r7, r0, r1
	eor	r0, r0, ip
	ldr	ip, [fp, #1024]
	eor	r8, r8, r9
	eor	r8, r8, r0
	vmov	s10, r8
	ldr	r8, [fp, #1068]
	vmov	s16, r7
	eor	r8, r8, lr
	str	r9, [fp, #1560]
	eor	r10, r10, r5
	str	r1, [fp, #1540]
	str	r0, [fp, #1572]
	str	r5, [fp, #1548]
	str	r8, [fp, #1580]
	str	r6, [fp, #1552]
	vmov	s11, r6
	vmov	s12, ip
	vmov	r6, s6
	eor	ip, r6, r8
	eor	ip, ip, r0
	vmov	s13, ip
	vmov	r6, s5
	ldr	ip, [fp, #1588]
	ldr	r7, [fp, #1592]
	eor	ip, r6, ip
	eor	r2, r2, ip
	vmov	s14, r2
	vmov	r2, s3
	str	ip, [fp, #1588]
	vmov	s15, ip
	vmov	ip, s2
	eor	r7, ip, r7
	vmov	ip, s7
	eor	r6, r2, r9
	eor	r2, r5, ip
	vmov	s7, r5
	eor	ip, r1, ip
	vmov	r5, s1
	eors	r4, r4, r5
	vmov	s17, ip
	str	r7, [fp, #1592]
	eor	r10, r10, r7
	str	r4, [fp, #1556]
	eors	r7, r7, r4
	eors	r6, r6, r4
	vmov	ip, s4
	ldr	r5, [fp, #1052]
	eor	r5, r5, ip
	eor	r8, r5, r8
	vmov	ip, s9
	eors	r0, r0, r5
	eors	r1, r1, r0
	eor	r10, r10, r1
	eor	r6, r6, r8
	str	r10, [fp, #1056]
	eor	lr, lr, r5
	eors	r6, r6, r2
	str	r6, [fp, #1084]
	str	r5, [fp, #1564]
	eor	ip, ip, r8
	vmov	r6, s3
	eor	lr, lr, r9
	ldr	r10, [fp, #1596]
	vmov	s3, lr
	eor	r6, r6, r10
	vmov	r10, s8
	eor	r9, r9, r10
	vmov	lr, s16
	eor	lr, lr, r9
	vmov	s9, lr
	vmov	lr, s12
	eor	r5, lr, r5
	eor	r5, r5, r10
	vmov	r10, s15
	eor	r5, r5, r10
	eors	r5, r5, r2
	str	r5, [fp, #1024]
	ldr	r5, [fp, #1536]
	vmov	r2, s2
	eor	lr, lr, r5
	eor	r4, r4, lr
	eor	r10, r8, r10
	eor	r2, r2, r8
	vmov	s2, r10
	vmov	r5, s11
	vmov	r10, s5
	eor	r8, r5, r9
	eor	r10, r10, r8
	eor	r10, r10, r1
	eor	r1, r6, r7
	str	r10, [fp, #1076]
	vmov	s12, r2
	vmov	s5, r7
	str	r6, [fp, #1596]
	str	lr, [fp, #1536]
	eors	r4, r4, r0
	eor	ip, ip, r1
	ldr	r10, [fp, #1048]
	vmov	r7, s8
	eor	r10, r10, r7
	eor	r10, r10, r5
	eor	r10, r10, r6
	vmov	r2, s17
	eors	r7, r7, r2
	eor	r10, r10, r0
	eor	ip, ip, r7
	vmov	r0, s14
	eors	r0, r0, r7
	eors	r0, r0, r4
	str	r0, [fp, #1040]
	vmov	r7, s1
	eor	r7, r7, lr
	str	ip, [fp, #1036]
	eor	r6, r6, lr
	vmov	r0, s13
	eors	r0, r0, r6
	eor	r7, r7, r8
	eor	r0, r0, r8
	ldr	r8, [fp, #1032]
	str	r0, [fp, #1032]
	vmov	r0, s6
	eor	r8, r8, r0
	vmov	r0, s4
	eor	r0, r0, r8
	eor	r0, r0, r9
	eors	r0, r0, r1
	str	r0, [fp, #1052]
	vmov	r0, s7
	eor	r0, r8, r0
	str	r8, [fp, #1544]
	eor	r10, r10, r0
	vmov	r1, s9
	eors	r6, r6, r0
	eors	r1, r1, r6
	str	r1, [fp, #1060]
	eor	r8, r8, r5
	vmov	r1, s12
	eor	r1, r1, r8
	str	r1, [fp, #1080]
	vmov	r1, s10
	eors	r1, r1, r0
	vmov	r0, s0
	eors	r5, r5, r0
	eors	r5, r5, r4
	str	r5, [fp, #1072]
	ldr	r4, [fp, #1584]
	str	r10, [fp, #1048]
	eors	r0, r0, r4
	vmov	r4, s2
	eors	r4, r4, r0
	vmov	r5, s3
	eors	r7, r7, r4
	eors	r1, r1, r4
	str	r0, [fp, #1584]
	eors	r5, r5, r0
	vmov	r0, s5
	eors	r5, r5, r0
	eors	r5, r5, r2
	eor	r5, r5, r8
	ldr	r2, [fp, #1064]
	str	r5, [fp, #1068]
	eors	r2, r2, r0
	eors	r2, r2, r4
	eors	r2, r2, r6
	str	r2, [fp, #1064]
	str	r7, [fp, #1044]
	str	r1, [fp, #1028]
	add	fp, fp, #64
	cmp	fp, r3
	bne	.L22
	vmov	r6, s22
	vmov	s18, r6
	mov	lr, r6
.L23:
	ldr	r4, [lr, #2600]
	ldr	r5, [lr, #2604]
	ldr	r9, [lr, #2096]
	ldr	fp, [lr, #2068]
	ldr	ip, [lr, #2072]
	ldr	r1, [lr, #2076]
	ldr	r2, [lr, #2080]
	ldr	r0, [lr, #2588]
	ldr	r7, [lr, #2612]
	ldr	r8, [lr, #2616]
	vmov	s4, r5
	vmov	s9, r4
	eors	r1, r1, r0
	vmov	s2, r7
	ldr	r7, [lr, #2104]
	ldr	r6, [lr, #2108]
	ldr	r10, [lr, #2092]
	eor	r7, r7, r8
	eors	r0, r0, r7
	str	r7, [lr, #2616]
	vmov	s5, r0
	vmov	s0, r2
	vmov	s3, r6
	eor	r10, r10, r5
	eor	r6, r8, r1
	eors	r7, r7, r1
	vmov	s6, r1
	str	r1, [lr, #2588]
	ldr	r8, [lr, #2576]
	ldr	r0, [lr, #2580]
	ldr	r5, [lr, #2584]
	eor	r6, r6, r10
	ldr	r2, [lr, #2084]
	vmov	s8, r0
	eor	ip, ip, r5
	vmov	s1, r2
	ldr	r2, [lr, #2088]
	str	ip, [lr, #2584]
	eor	fp, fp, r0
	str	r10, [lr, #2604]
	eors	r2, r2, r4
	vmov	s11, r5
	ldr	r1, [lr, #2564]
	str	fp, [lr, #2580]
	str	r2, [lr, #2600]
	vmov	s7, r1
	eor	r4, r9, fp
	eor	r0, r10, ip
	ldr	r5, [lr, #2056]
	ldr	r1, [lr, #2572]
	eor	fp, fp, r7
	vmov	s12, fp
	ldr	fp, [lr, #2608]
	vmov	s10, r4
	eor	r9, r9, fp
	vmov	s13, r9
	str	r9, [lr, #2608]
	eor	r6, r6, r9
	eor	ip, ip, r9
	ldr	r9, [lr, #2100]
	vmov	s14, ip
	ldr	r4, [lr, #2052]
	vmov	fp, s2
	eor	r9, fp, r9
	vmov	s15, r9
	str	r9, [lr, #2612]
	vmov	ip, s3
	eor	fp, ip, r9
	eor	fp, fp, r2
	ldr	r9, [lr, #2620]
	vmov	s3, r8
	eor	ip, ip, r9
	ldr	r9, [lr, #2064]
	str	ip, [lr, #2620]
	eor	r9, r9, r8
	eor	r6, r6, r9
	str	r9, [lr, #2576]
	eor	r8, r1, r10
	eor	r8, r8, r2
	vmov	s16, r8
	ldr	r8, [lr, #2568]
	eor	r8, r5, r8
	vmov	r5, s7
	eors	r4, r4, r5
	eors	r2, r2, r4
	str	r8, [lr, #2568]
	eors	r5, r5, r0
	str	r4, [lr, #2564]
	vmov	s7, r5
	eors	r7, r7, r4
	vmov	r5, s2
	eors	r5, r5, r7
	vmov	s2, r7
	eor	r7, ip, r9
	vmov	s19, r7
	eor	ip, ip, r8
	eor	r6, r6, ip
	vmov	s17, r5
	str	r6, [lr, #2104]
	ldr	r6, [lr, #2048]
	ldr	r7, [lr, #2596]
	vmov	r5, s1
	eors	r7, r7, r5
	vmov	r5, s4
	eors	r5, r5, r7
	eor	r5, r5, r8
	vmov	r8, s14
	str	r7, [lr, #2596]
	eors	r5, r5, r4
	vmov	r4, s12
	eor	r5, r5, r9
	eors	r5, r5, r4
	eor	r5, r5, r8
	ldr	r8, [lr, #2060]
	str	r5, [lr, #2092]
	eor	r8, r8, r1
	eor	r0, r8, r0
	eor	fp, fp, r0
	eor	fp, fp, r4
	vmov	r1, s11
	vmov	r5, s6
	eor	r9, r6, r5
	str	fp, [lr, #2108]
	str	r8, [lr, #2572]
	eor	r1, r1, r8
	eors	r5, r5, r7
	vmov	s4, r5
	ldr	fp, [lr, #2592]
	vmov	r5, s9
	eor	r5, r5, r8
	vmov	r8, s0
	eor	fp, r8, fp
	eor	r9, r9, fp
	vmov	r8, s15
	eor	r9, r9, r8
	eor	r1, r1, ip
	str	fp, [lr, #2592]
	eor	r7, fp, r7
	eors	r1, r1, r7
	str	r1, [lr, #2072]
	eor	r9, r9, r2
	vmov	r1, s8
	eor	r1, r1, fp
	str	r9, [lr, #2048]
	eor	fp, fp, ip
	eor	r1, r1, r10
	eor	r4, r4, fp
	vmov	r10, s5
	eor	r10, r10, fp
	str	r10, [lr, #2076]
	vmov	fp, s13
	ldr	r9, [lr, #2560]
	vmov	r10, s16
	eor	r6, r6, r9
	str	r6, [lr, #2560]
	vmov	r9, s3
	eor	r10, r10, r4
	str	r10, [lr, #2060]
	eor	r8, r8, r6
	eor	r9, r9, r8
	eor	fp, fp, r8
	vmov	r10, s1
	eor	r5, r5, fp
	eors	r5, r5, r4
	eor	r10, r10, r6
	vmov	r6, s10
	eor	r9, r9, r7
	str	r5, [lr, #2088]
	vmov	r4, s7
	eor	r4, r4, fp
	eor	r1, r1, fp
	eor	r9, r9, r2
	str	r1, [lr, #2068]
	vmov	r1, s4
	eor	r6, r6, r8
	eors	r4, r4, r1
	eor	r10, r10, ip
	str	r4, [lr, #2052]
	str	r9, [lr, #2064]
	eor	r10, r10, r0
	eor	r10, r10, r2
	vmov	r2, s19
	eors	r7, r7, r2
	eors	r6, r6, r2
	eors	r6, r6, r1
	str	r6, [lr, #2096]
	str	r10, [lr, #2084]
	vmov	r2, s14
	vmov	r1, s17
	eors	r1, r1, r7
	eors	r1, r1, r2
	str	r1, [lr, #2100]
	vmov	r2, s2
	vmov	r1, s0
	eors	r1, r1, r0
	eors	r1, r1, r2
	str	r1, [lr, #2080]
	ldr	r1, [lr, #2056]
	eors	r1, r1, r0
	eors	r1, r1, r7
	str	r1, [lr, #2056]
	add	lr, lr, #64
	cmp	lr, r3
	bne	.L23
	vmov	r6, s18
	vmov	s21, r6
	mov	r7, r6
.L24:
	ldr	r1, [r7, #3100]
	ldr	r2, [r7, #3104]
	ldr	r4, [r7, #3108]
	ldr	r9, [r7, #3124]
	ldr	r10, [r7, #3128]
	ldr	fp, [r7, #3640]
	ldr	ip, [r7, #3644]
	vmov	s0, r9
	ldr	r0, [r7, #3608]
	ldr	lr, [r7, #3616]
	vmov	s2, r1
	eor	lr, r2, lr
	eor	r10, r10, fp
	vmov	s1, r0
	ldr	r0, [r7, #3624]
	ldr	r5, [r7, #3628]
	ldr	r6, [r7, #3116]
	ldr	r8, [r7, #3120]
	eors	r5, r5, r6
	ldr	r1, [r7, #3620]
	vmov	s3, r0
	ldr	r0, [r7, #3632]
	eors	r4, r4, r1
	eor	r0, r8, r0
	ldr	r8, [r7, #3076]
	vmov	s5, ip
	vmov	s6, r8
	ldr	ip, [r7, #3084]
	ldr	r8, [r7, #3088]
	ldr	r9, [r7, #3600]
	vmov	s8, fp
	eor	r8, r8, r9
	vmov	s7, ip
	eor	fp, r9, lr
	ldr	ip, [r7, #3092]
	str	r4, [r7, #3620]
	eor	r9, ip, lr
	eor	r9, r9, r5
	eor	r9, r9, r8
	vmov	s13, r9
	str	r0, [r7, #3632]
	vmov	s4, r0
	str	lr, [r7, #3616]
	vmov	s10, lr
	ldr	r0, [r7, #3080]
	ldr	r6, [r7, #3592]
	str	r10, [r7, #3640]
	eors	r6, r6, r0
	eor	fp, fp, r4
	str	r8, [r7, #3600]
	vmov	s12, r8
	str	r5, [r7, #3628]
	str	r6, [r7, #3592]
	vmov	s9, r6
	ldr	r6, [r7, #3604]
	eor	r2, r2, r10
	eor	ip, ip, r6
	str	ip, [r7, #3604]
	ldr	r6, [r7, #3112]
	vmov	lr, s3
	eor	r6, r6, lr
	eors	r1, r1, r6
	vmov	s11, r1
	str	r6, [r7, #3624]
	ldr	r9, [r7, #3612]
	vmov	r8, s2
	eor	r9, r8, r9
	vmov	r8, s7
	ldr	r1, [r7, #3596]
	str	r9, [r7, #3612]
	eor	r1, r8, r1
	eor	r8, r9, r5
	vmov	lr, s8
	eor	lr, lr, r8
	eor	r8, r10, r8
	vmov	s8, r8
	vmov	s14, lr
	str	r1, [r7, #3596]
	eor	r8, r9, r4
	eors	r0, r0, r4
	ldr	r4, [r7, #3096]
	vmov	lr, s1
	eor	r4, r4, lr
	eors	r5, r5, r4
	str	r4, [r7, #3608]
	eor	lr, lr, r8
	eor	r4, r4, r10
	eors	r0, r0, r5
	vmov	s15, lr
	vmov	s1, r0
	eor	r0, r1, r5
	vmov	s16, r1
	ldr	r10, [r7, #3072]
	eor	lr, r6, ip
	vmov	s18, ip
	vmov	ip, s5
	eors	r2, r2, r0
	vmov	s17, r6
	vmov	r1, s6
	eor	r6, r1, r8
	eors	r6, r6, r5
	ldr	r5, [r7, #3132]
	vmov	s5, r0
	eor	r5, r5, ip
	eor	ip, ip, lr
	eor	ip, ip, r0
	vmov	s19, r5
	str	r5, [r7, #3644]
	vmov	r5, s0
	ldr	r0, [r7, #3636]
	eors	r0, r0, r5
	eor	fp, fp, r0
	eor	r9, r9, r0
	eor	ip, ip, r9
	str	ip, [r7, #3132]
	eor	fp, fp, lr
	str	r0, [r7, #3636]
	vmov	ip, s4
	eor	r0, r0, ip
	eors	r6, r6, r0
	str	r6, [r7, #3076]
	vmov	r6, s3
	eors	r6, r6, r0
	vmov	s3, r6
	ldr	r6, [r7, #3588]
	eors	r1, r1, r6
	eor	r6, r8, r1
	eors	r2, r2, r6
	eors	r6, r6, r4
	str	r2, [r7, #3104]
	eors	r5, r5, r6
	ldr	r2, [r7, #3584]
	vmov	s0, r5
	eor	r2, r10, r2
	str	r1, [r7, #3588]
	vmov	r5, s13
	eors	r5, r5, r2
	eors	r5, r5, r0
	eors	r1, r1, r2
	str	r5, [r7, #3092]
	vmov	r0, s18
	eor	fp, fp, r1
	str	fp, [r7, #3088]
	str	r2, [r7, #3584]
	eors	r0, r0, r2
	ldr	r2, [r7, #3120]
	vmov	r5, s19
	vmov	fp, s12
	eors	r2, r2, r5
	eor	r2, r2, fp
	eor	r2, r2, r8
	vmov	r8, s10
	eors	r2, r2, r0
	str	r2, [r7, #3120]
	eor	r5, r8, r5
	eor	r10, r10, r8
	vmov	r2, s17
	eor	r10, r10, r2
	eor	r10, r10, r9
	vmov	r2, s9
	str	r10, [r7, #3072]
	eor	r8, r5, r2
	eor	r2, r2, fp
	vmov	r9, s11
	eor	ip, ip, r2
	ldr	r2, [r7, #3116]
	vmov	r10, s5
	eor	r9, r9, r8
	eor	r9, r9, r10
	eor	r9, r9, r1
	vmov	r1, s14
	eor	r1, r1, ip
	eor	r2, r2, lr
	eors	r2, r2, r6
	str	r1, [r7, #3128]
	vmov	r1, s7
	eor	r2, r2, ip
	eors	r1, r1, r5
	eor	fp, r5, fp
	str	r2, [r7, #3116]
	vmov	r2, s16
	str	r9, [r7, #3108]
	eor	r1, r1, lr
	vmov	r5, s8
	eors	r1, r1, r5
	str	r1, [r7, #3084]
	vmov	r1, s3
	eor	r2, r2, r8
	vmov	r6, s15
	eors	r6, r6, r2
	eors	r1, r1, r2
	eors	r1, r1, r5
	eors	r1, r1, r0
	vmov	r0, s2
	eor	r0, r0, r8
	eors	r0, r0, r4
	str	r0, [r7, #3100]
	vmov	r0, s1
	eor	r0, r0, fp
	str	r0, [r7, #3080]
	vmov	r0, s0
	eor	r0, r0, fp
	str	r1, [r7, #3112]
	str	r6, [r7, #3096]
	str	r0, [r7, #3124]
	adds	r7, r7, #64
	cmp	r7, r3
	bne	.L24
	vmov	r6, s21
	add	r3, r6, #4608
	vmov	s22, r6
	add	ip, r6, #4096
.L25:
	ldr	r1, [ip, #24]
	ldr	r2, [ip, #28]
	ldr	r4, [ip, #32]
	ldr	r7, [ip, #44]
	ldr	r8, [ip, #48]
	ldr	r9, [ip, #52]
	ldr	r10, [ip, #56]
	ldr	fp, [ip, #60]
	ldr	lr, [ip, #572]
	vmov	s0, r9
	ldr	r9, [ip, #568]
	eor	fp, fp, lr
	eor	r9, r10, r9
	vmov	s1, lr
	vmov	s3, r1
	ldr	lr, [ip, #544]
	vmov	s4, r2
	eor	lr, lr, r4
	vmov	s2, r7
	ldr	r7, [ip, #548]
	ldr	r1, [ip, #552]
	ldr	r6, [ip, #40]
	ldr	r2, [ip, #4]
	eors	r1, r1, r6
	vmov	s5, r2
	ldr	r6, [ip, #520]
	ldr	r4, [ip, #524]
	ldr	r2, [ip, #12]
	ldr	r5, [ip, #16]
	ldr	r0, [ip, #20]
	vmov	s8, r7
	vmov	s6, r6
	ldr	r6, [ip, #528]
	eors	r4, r4, r2
	eors	r5, r5, r6
	eor	r7, lr, r1
	str	lr, [ip, #544]
	vmov	s9, r7
	eor	r7, r8, r5
	eor	r10, r10, r5
	eor	r7, r7, fp
	vmov	s10, r7
	str	fp, [ip, #572]
	str	r9, [ip, #568]
	vmov	s7, r9
	ldr	r9, [ip, #532]
	str	r1, [ip, #552]
	eor	r9, r9, r0
	str	r4, [ip, #524]
	str	r9, [ip, #532]
	str	r5, [ip, #528]
	eor	lr, lr, r5
	vmov	r5, s8
	ldr	r7, [ip, #36]
	vmov	s12, r10
	eors	r7, r7, r5
	str	r7, [ip, #548]
	vmov	s11, r7
	ldr	r7, [ip, #516]
	vmov	r5, s5
	eor	r10, r5, r7
	vmov	s13, r7
	str	r10, [ip, #516]
	vmov	r10, s4
	vmov	r7, s7
	eor	r5, r10, r7
	vmov	r7, s3
	eor	r10, r7, lr
	vmov	s14, r10
	eor	r5, r5, lr
	vmov	s16, r5
	vmov	r7, s2
	ldr	r10, [ip, #556]
	ldr	r5, [ip, #564]
	eor	r10, r7, r10
	ldr	r7, [ip, #0]
	eor	r2, r2, r10
	vmov	s15, r7
	vmov	r7, s0
	eors	r5, r5, r7
	eors	r6, r6, r5
	vmov	s17, r6
	ldr	r6, [ip, #560]
	str	r10, [ip, #556]
	eor	r8, r8, r6
	eor	r2, r2, r9
	str	r5, [ip, #564]
	eor	r0, r0, r8
	str	r8, [ip, #560]
	vmov	r6, s6
	vmov	s18, r8
	vmov	s0, lr
	eor	r7, r7, lr
	eor	lr, r10, r4
	eor	r8, r6, fp
	eor	r1, r1, lr
	vmov	s19, r1
	ldr	r1, [ip, #8]
	eor	r8, r8, lr
	eors	r6, r6, r1
	vmov	r1, s12
	eor	fp, r6, fp
	vmov	s12, r7
	str	r6, [ip, #520]
	vmov	s6, r6
	vmov	r6, s16
	eor	r6, r6, fp
	str	r6, [ip, #28]
	eor	r1, r1, fp
	vmov	r6, s8
	eor	r4, r4, fp
	vmov	r7, s4
	eors	r6, r6, r4
	vmov	s8, r6
	ldr	r6, [ip, #540]
	vmov	s4, r4
	eors	r6, r6, r7
	vmov	r7, s7
	eors	r7, r7, r6
	str	r6, [ip, #540]
	eors	r6, r6, r5
	eor	r10, r10, r6
	eors	r2, r2, r7
	eor	r2, r2, fp
	eor	r1, r1, r10
	str	r1, [ip, #56]
	vmov	r1, s11
	eor	r0, r0, r10
	eor	r10, r1, r9
	vmov	fp, s14
	eor	fp, fp, r10
	eor	fp, fp, r4
	str	fp, [ip, #24]
	vmov	fp, s17
	eor	fp, fp, r10
	vmov	s7, fp
	ldr	r4, [ip, #536]
	vmov	fp, s3
	eor	r4, r4, fp
	vmov	fp, s1
	eor	fp, fp, r4
	vmov	s1, r2
	vmov	r2, s5
	eor	fp, fp, r5
	eor	fp, fp, r9
	str	r4, [ip, #536]
	eors	r2, r2, r4
	vmov	r4, s13
	eors	r4, r4, r2
	eors	r2, r2, r1
	vmov	r9, s18
	eor	r2, r2, r9
	eors	r1, r1, r4
	eor	r8, r8, r1
	eors	r2, r2, r6
	eor	r2, r2, lr
	str	r2, [ip, #4]
	eor	r9, r7, r9
	eor	fp, fp, r9
	vmov	r2, s12
	eors	r1, r1, r7
	eors	r2, r2, r1
	str	r2, [ip, #52]
	ldr	r2, [ip, #32]
	eor	r9, r10, r9
	eors	r2, r2, r1
	vmov	r1, s19
	eors	r2, r2, r1
	eor	fp, fp, r1
	str	r2, [ip, #32]
	str	fp, [ip, #60]
	vmov	r2, s6
	vmov	r1, s2
	eors	r1, r1, r2
	vmov	fp, s15
	eor	r2, fp, r2
	vmov	lr, s9
	eor	r2, r2, lr
	eors	r2, r2, r6
	str	r2, [ip, #0]
	eors	r1, r1, r4
	vmov	r2, s0
	eors	r1, r1, r2
	eor	r1, r1, r9
	str	r1, [ip, #44]
	ldr	r1, [ip, #512]
	vmov	r6, s10
	eor	r1, r1, fp
	eors	r2, r2, r1
	eors	r6, r6, r1
	eors	r6, r6, r7
	eor	r8, r8, r2
	eor	r6, r6, r10
	eors	r0, r0, r2
	eor	lr, r1, lr
	str	r0, [ip, #20]
	vmov	r0, s1
	eor	r0, r0, lr
	str	r0, [ip, #12]
	str	r1, [ip, #512]
	eor	r4, r4, lr
	vmov	r0, s8
	eors	r0, r0, r4
	str	r0, [ip, #36]
	vmov	r0, s7
	eors	r0, r0, r4
	str	r0, [ip, #16]
	ldr	r0, [ip, #40]
	str	r6, [ip, #48]
	eors	r0, r0, r1
	str	r8, [ip, #8]
	vmov	r1, s4
	eors	r0, r0, r5
	eors	r0, r0, r1
	eor	r0, r0, r9
	str	r0, [ip, #40]
	add	ip, ip, #64
	cmp	ip, r3
	bne	.L25
	vmov	r6, s22
	add	r3, r6, #5632
	vmov	s19, r6
	add	lr, r6, #5120
.L26:
	ldr	r2, [lr, #36]
	ldr	fp, [lr, #40]
	ldr	ip, [lr, #44]
	ldr	r7, [lr, #48]
	vmov	s5, fp
	ldr	r5, [lr, #528]
	vmov	s0, r7
	ldr	r6, [lr, #556]
	ldr	r7, [lr, #52]
	ldr	r4, [lr, #56]
	eor	ip, ip, r6
	str	ip, [lr, #556]
	ldr	r8, [lr, #564]
	ldr	r9, [lr, #568]
	ldr	r10, [lr, #572]
	vmov	s2, r2
	eor	r7, r7, r8
	vmov	s14, ip
	ldr	fp, [lr, #24]
	ldr	r2, [lr, #524]
	vmov	s6, fp
	ldr	r1, [lr, #540]
	eor	r9, r4, r9
	ldr	r0, [lr, #32]
	vmov	s3, r5
	eor	r4, r0, r9
	ldr	r5, [lr, #532]
	vmov	s1, r1
	eor	r8, r8, r9
	ldr	r1, [lr, #60]
	str	r7, [lr, #564]
	eor	r10, r1, r10
	vmov	s10, r10
	vmov	s4, r5
	ldr	r5, [lr, #12]
	str	r10, [lr, #572]
	ldr	fp, [lr, #516]
	eors	r5, r5, r2
	eors	r4, r4, r5
	vmov	s7, fp
	ldr	fp, [lr, #520]
	eor	r2, r2, r10
	vmov	s8, r4
	vmov	s9, r5
	str	r5, [lr, #524]
	vmov	s13, r7
	str	r9, [lr, #568]
	ldr	r4, [lr, #8]
	vmov	s20, r9
	eor	r4, r4, fp
	str	r4, [lr, #520]
	vmov	s18, r4
	vmov	r10, s5
	ldr	r5, [lr, #552]
	eor	fp, fp, ip
	eor	r5, r5, r10
	ldr	r10, [lr, #544]
	eors	r2, r2, r5
	eors	r1, r1, r5
	eor	r0, r0, r10
	vmov	s11, r2
	str	r5, [lr, #552]
	vmov	r10, s3
	eor	r2, r10, r0
	vmov	r10, s7
	eors	r2, r2, r7
	str	r0, [lr, #544]
	vmov	s12, r2
	vmov	s17, r1
	ldr	r2, [lr, #0]
	ldr	r7, [lr, #4]
	eor	ip, r2, r0
	eor	ip, ip, r5
	eor	r7, r7, r10
	eor	ip, ip, r4
	eor	ip, ip, r7
	eors	r6, r6, r4
	vmov	r10, s6
	vmov	s15, ip
	ldr	ip, [lr, #536]
	str	r7, [lr, #516]
	eor	ip, r10, ip
	vmov	s22, ip
	vmov	r10, s10
	eor	r1, r10, r4
	eor	r7, ip, r7
	eor	r8, r8, r7
	vmov	s21, r8
	ldr	r4, [lr, #512]
	eor	fp, fp, r7
	eors	r2, r2, r4
	str	ip, [lr, #536]
	eors	r7, r7, r5
	eor	r4, r0, r2
	vmov	r5, s1
	vmov	s23, r4
	eors	r6, r6, r7
	str	r2, [lr, #512]
	ldr	r8, [lr, #548]
	vmov	s16, r6
	eor	r6, r5, ip
	eor	r6, r6, r9
	vmov	r9, s2
	eor	r8, r9, r8
	str	r8, [lr, #548]
	ldr	r9, [lr, #560]
	vmov	r4, s3
	vmov	ip, s0
	eor	r9, ip, r9
	ldr	ip, [lr, #16]
	str	r9, [lr, #560]
	eor	ip, ip, r4
	ldr	r4, [lr, #28]
	str	ip, [lr, #528]
	eor	r0, r0, ip
	eor	fp, fp, r0
	eors	r5, r5, r4
	vmov	s1, ip
	eors	r6, r6, r0
	vmov	ip, s11
	eors	r6, r6, r1
	vmov	r4, s9
	str	r6, [lr, #28]
	eors	r1, r1, r4
	vmov	r6, s14
	vmov	r4, s15
	str	r5, [lr, #540]
	eors	r6, r6, r5
	eor	ip, ip, r6
	vmov	s3, ip
	vmov	ip, s8
	eor	ip, ip, r6
	eor	ip, ip, r7
	str	ip, [lr, #32]
	vmov	ip, s13
	eor	r6, ip, r6
	eor	ip, r5, ip
	eor	r4, r4, ip
	str	r4, [lr, #0]
	eor	r5, r5, r8
	vmov	r4, s12
	eor	r8, r8, r2
	eors	r0, r0, r5
	eor	r4, r4, r8
	eor	r10, r10, r8
	vmov	r5, s7
	eor	fp, fp, r10
	eor	r5, r5, r8
	eors	r4, r4, r7
	str	r4, [lr, #16]
	str	fp, [lr, #8]
	vmov	r4, s5
	vmov	fp, s23
	eor	r4, r4, r8
	vmov	r8, s2
	eor	r8, r8, r2
	eor	r8, r8, r7
	eor	r8, r8, r1
	vmov	s2, r6
	eor	r2, r9, r6
	eor	r9, r9, r0
	vmov	r7, s22
	eors	r7, r7, r2
	ldr	r6, [lr, #20]
	str	r8, [lr, #36]
	vmov	r8, s9
	eor	r8, r8, r7
	eor	r5, r5, r8
	str	r5, [lr, #4]
	vmov	r5, s21
	eor	r5, r5, r9
	str	r5, [lr, #52]
	vmov	r5, s4
	eors	r6, r6, r5
	eor	r7, r5, r2
	eor	r7, r7, fp
	str	r6, [lr, #532]
	str	r7, [lr, #20]
	vmov	r5, s20
	eors	r5, r5, r6
	eors	r4, r4, r5
	eors	r4, r4, r2
	eors	r4, r4, r1
	str	r4, [lr, #40]
	vmov	r2, s17
	eors	r2, r2, r6
	eor	r2, r2, r8
	str	r2, [lr, #60]
	vmov	r2, s3
	eors	r2, r2, r5
	eor	r2, r2, fp
	str	r2, [lr, #12]
	vmov	r2, s6
	eors	r2, r2, r6
	eors	r2, r2, r0
	eors	r2, r2, r1
	vmov	r0, s16
	eors	r0, r0, r5
	str	r2, [lr, #24]
	vmov	r1, s1
	eor	r0, r0, r9
	str	r0, [lr, #44]
	vmov	r0, s0
	eors	r0, r0, r1
	eors	r0, r0, r5
	eor	r0, r0, ip
	eor	r0, r0, r10
	str	r0, [lr, #48]
	ldr	r0, [lr, #56]
	eors	r0, r0, r1
	vmov	r1, s18
	eors	r0, r0, r1
	vmov	r1, s2
	eors	r0, r0, r1
	str	r0, [lr, #56]
	add	lr, lr, #64
	cmp	r3, lr
	bne	.L26
	vmov	r6, s19
	add	r3, r6, #6656
	vmov	s22, r6
	add	r10, r6, #6144
.L27:
	ldr	fp, [r10, #60]
	ldr	r7, [r10, #48]
	ldr	r8, [r10, #52]
	ldr	r9, [r10, #56]
	ldr	ip, [r10, #568]
	ldr	lr, [r10, #572]
	vmov	s0, r7
	ldr	r7, [r10, #524]
	ldr	r5, [r10, #528]
	vmov	s1, r7
	vmov	s2, r5
	ldr	r5, [r10, #536]
	ldr	r7, [r10, #540]
	ldr	r0, [r10, #544]
	ldr	r1, [r10, #28]
	ldr	r2, [r10, #32]
	vmov	s3, r5
	ldr	r5, [r10, #548]
	ldr	r4, [r10, #552]
	vmov	s5, r5
	vmov	s4, r4
	eors	r1, r1, r7
	eor	r9, r9, ip
	ldr	r5, [r10, #564]
	vmov	s6, fp
	eor	r5, r8, r5
	eor	r7, r7, r9
	vmov	s7, r7
	eor	r8, r2, r1
	eors	r0, r0, r2
	eor	r8, r8, r9
	vmov	s8, r8
	vmov	r8, s6
	eor	lr, r8, lr
	ldr	r6, [r10, #44]
	ldr	r4, [r10, #556]
	str	r1, [r10, #540]
	eors	r6, r6, r4
	eor	ip, ip, lr
	eor	ip, ip, r6
	str	lr, [r10, #572]
	vmov	s9, ip
	str	r9, [r10, #568]
	ldr	fp, [r10, #520]
	ldr	r2, [r10, #8]
	str	r5, [r10, #564]
	eor	fp, r2, fp
	eors	r4, r4, r0
	eor	r4, r4, fp
	vmov	s10, r4
	ldr	r7, [r10, #20]
	ldr	r4, [r10, #24]
	str	r0, [r10, #544]
	str	r6, [r10, #556]
	vmov	ip, s5
	ldr	r8, [r10, #36]
	eor	lr, r0, lr
	eor	r8, r8, ip
	vmov	ip, s3
	eor	r4, ip, r4
	eor	ip, r0, r5
	vmov	s11, ip
	ldr	ip, [r10, #532]
	vmov	s16, r5
	eor	ip, ip, r7
	eors	r0, r0, r7
	eor	r7, r4, r6
	vmov	s13, r7
	eor	r7, fp, lr
	str	fp, [r10, #520]
	eor	fp, r1, fp
	vmov	s15, fp
	str	r8, [r10, #548]
	eors	r2, r2, r6
	vmov	s12, r6
	ldr	r6, [r10, #52]
	str	r4, [r10, #536]
	eors	r6, r6, r1
	eor	r6, r6, r8
	eor	r1, r1, ip
	str	ip, [r10, #532]
	vmov	s17, r6
	vmov	r6, s5
	vmov	s5, lr
	eor	ip, ip, r7
	vmov	s14, r7
	vmov	r7, s2
	eor	r9, r9, r1
	ldr	lr, [r10, #16]
	vmov	fp, s1
	eor	lr, lr, r7
	eors	r1, r1, r7
	ldr	r5, [r10, #12]
	vmov	r7, s7
	eor	r5, fp, r5
	eor	r7, r7, lr
	eor	r7, r7, ip
	eor	r0, r0, lr
	str	r7, [r10, #28]
	vmov	r7, s9
	eor	r7, r7, lr
	vmov	s2, r0
	vmov	s7, r7
	vmov	r7, s4
	ldr	r0, [r10, #40]
	vmov	s9, r1
	eors	r0, r0, r7
	eors	r6, r6, r5
	str	r5, [r10, #524]
	str	lr, [r10, #528]
	vmov	s4, lr
	str	r0, [r10, #552]
	eor	r7, r7, r9
	ldr	lr, [r10, #4]
	ldr	r1, [r10, #516]
	eor	r1, lr, r1
	eor	fp, fp, r1
	eors	r4, r4, r1
	str	r1, [r10, #516]
	eor	r1, r5, r0
	eor	fp, fp, r0
	eor	r5, r8, r5
	eors	r6, r6, r4
	vmov	s1, r6
	vmov	r6, s8
	eor	fp, fp, r9
	vmov	s8, fp
	vmov	fp, s3
	eor	fp, fp, r5
	eor	fp, fp, ip
	str	fp, [r10, #24]
	eors	r6, r6, r5
	eors	r0, r0, r4
	eors	r6, r6, r0
	str	r6, [r10, #32]
	eors	r7, r7, r5
	eors	r2, r2, r5
	vmov	r5, s9
	eors	r5, r5, r0
	vmov	r0, s4
	eors	r4, r4, r0
	vmov	r6, s5
	eors	r6, r6, r4
	vmov	fp, s10
	eor	fp, fp, r4
	vmov	r4, s0
	eors	r0, r0, r4
	vmov	ip, s17
	eor	ip, ip, r6
	eors	r2, r2, r6
	str	r2, [r10, #8]
	ldr	r2, [r10, #560]
	str	ip, [r10, #52]
	eors	r4, r4, r2
	eor	r0, r0, r9
	eor	r9, r4, r9
	eor	fp, fp, r9
	str	fp, [r10, #44]
	str	r4, [r10, #560]
	vmov	r2, s16
	eors	r4, r4, r2
	vmov	r2, s7
	eors	r7, r7, r4
	eors	r2, r2, r4
	vmov	r6, s13
	vmov	fp, s6
	eor	fp, fp, r6
	eor	fp, fp, r9
	eors	r4, r4, r6
	vmov	r6, s15
	eors	r2, r2, r6
	eor	fp, fp, r1
	str	r2, [r10, #56]
	eor	lr, lr, r8
	eor	lr, lr, r6
	eor	lr, lr, r4
	ldr	r2, [r10, #0]
	str	fp, [r10, #60]
	str	lr, [r10, #4]
	eors	r6, r6, r2
	vmov	r9, s11
	eor	r6, r6, r9
	eors	r6, r6, r1
	str	r6, [r10, #0]
	ldr	r1, [r10, #512]
	vmov	r6, s2
	eors	r2, r2, r1
	eor	r8, r8, r2
	eors	r6, r6, r2
	vmov	r1, s14
	eors	r1, r1, r2
	eor	r5, r5, r8
	eor	r5, r5, r9
	eors	r6, r6, r4
	eors	r7, r7, r1
	eor	r0, r0, r8
	str	r0, [r10, #48]
	vmov	r0, s12
	eors	r0, r0, r1
	vmov	r1, s8
	eors	r1, r1, r0
	str	r1, [r10, #12]
	vmov	r1, s1
	eors	r1, r1, r0
	str	r2, [r10, #512]
	str	r6, [r10, #20]
	str	r5, [r10, #16]
	str	r7, [r10, #40]
	str	r1, [r10, #36]
	add	r10, r10, #64
	cmp	r3, r10
	bne	.L27
	vmov	r6, s22
	add	r3, r6, #7680
	add	r10, r6, #7168
.L28:
	ldr	r2, [r10, #528]
	ldr	r4, [r10, #532]
	ldr	r5, [r10, #536]
	ldr	r9, [r10, #552]
	ldr	fp, [r10, #556]
	ldr	lr, [r10, #564]
	ldr	r8, [r10, #568]
	ldr	r6, [r10, #572]
	ldr	ip, [r10, #20]
	vmov	s0, lr
	ldr	r1, [r10, #56]
	ldr	lr, [r10, #60]
	vmov	s2, r2
	eor	lr, lr, r6
	eor	ip, ip, r4
	vmov	s1, r4
	ldr	r2, [r10, #0]
	eor	r6, r6, ip
	vmov	s3, r2
	eor	r1, r1, r8
	vmov	s4, r6
	eor	r6, r5, lr
	vmov	s5, r8
	ldr	r8, [r10, #40]
	ldr	r4, [r10, #516]
	eor	r8, r8, r9
	ldr	r2, [r10, #4]
	ldr	r7, [r10, #8]
	ldr	r0, [r10, #12]
	eors	r2, r2, r4
	vmov	s9, r9
	ldr	r9, [r10, #520]
	str	ip, [r10, #532]
	eor	r9, r7, r9
	eor	r6, r6, ip
	eor	ip, ip, r1
	vmov	s7, ip
	eor	r4, r4, r9
	vmov	s10, r4
	str	r2, [r10, #516]
	vmov	s8, r2
	str	lr, [r10, #572]
	vmov	s6, lr
	ldr	lr, [r10, #44]
	ldr	ip, [r10, #48]
	ldr	r2, [r10, #52]
	eor	fp, lr, fp
	str	r1, [r10, #568]
	ldr	lr, [r10, #32]
	str	fp, [r10, #556]
	eor	r1, lr, r1
	str	r8, [r10, #552]
	ldr	r7, [r10, #16]
	vmov	r4, s2
	eors	r7, r7, r4
	eor	r4, r0, fp
	vmov	s11, r4
	vmov	r4, s0
	eors	r2, r2, r4
	str	r9, [r10, #520]
	str	r7, [r10, #528]
	vmov	lr, s3
	vmov	s12, fp
	eor	fp, lr, r2
	ldr	lr, [r10, #524]
	str	r2, [r10, #564]
	eor	r0, r0, lr
	eor	lr, r9, r7
	eor	r9, r9, r0
	str	r0, [r10, #524]
	eor	fp, fp, r9
	eor	r6, r6, r9
	vmov	s13, r9
	eor	r0, r8, r0
	ldr	r9, [r10, #24]
	vmov	s14, r6
	eor	r9, r9, r5
	ldr	r6, [r10, #560]
	vmov	s0, fp
	eor	r6, r6, ip
	eors	r4, r4, r6
	str	r9, [r10, #536]
	str	r6, [r10, #560]
	ldr	r5, [r10, #28]
	vmov	fp, s8
	vmov	s15, r8
	eor	r8, r9, fp
	eor	r1, r1, r8
	vmov	s17, r1
	ldr	r1, [r10, #44]
	eors	r4, r4, r7
	vmov	fp, s12
	vmov	s16, r2
	eors	r1, r1, r6
	eor	r2, fp, r6
	vmov	r6, s7
	eors	r1, r1, r6
	eor	r1, r1, lr
	vmov	s18, r1
	eor	ip, ip, r7
	eor	ip, ip, r6
	vmov	s7, ip
	vmov	r1, s6
	vmov	s19, r0
	eor	r0, r1, r8
	eors	r1, r1, r6
	eor	fp, fp, r0
	eors	r4, r4, r0
	vmov	s6, fp
	vmov	fp, s4
	eor	r0, r9, r2
	vmov	s4, r4
	vmov	r4, s10
	eor	r9, r5, r9
	eor	fp, fp, r0
	eors	r4, r4, r0
	ldr	r6, [r10, #32]
	ldr	ip, [r10, #544]
	eor	r6, r6, ip
	vmov	ip, s1
	eor	r9, r9, r6
	eor	r9, r9, r1
	eor	r9, r9, lr
	str	r9, [r10, #28]
	ldr	r9, [r10, #540]
	vmov	s1, r1
	eor	r5, r5, r9
	vmov	r9, s19
	eor	r9, r5, r9
	eor	fp, fp, r9
	str	fp, [r10, #60]
	vmov	fp, s17
	eor	fp, fp, r9
	str	fp, [r10, #32]
	vmov	r9, s5
	str	r6, [r10, #544]
	eor	ip, ip, r6
	str	r5, [r10, #540]
	eor	r9, r9, r5
	vmov	fp, s16
	eor	r9, r9, fp
	eor	r9, r9, r2
	eor	r9, r9, lr
	str	r9, [r10, #56]
	ldr	r9, [r10, #8]
	vmov	lr, s15
	eor	r9, r9, r6
	eors	r6, r6, r5
	eor	lr, lr, r6
	vmov	r1, s8
	eor	r8, r8, lr
	eor	r1, r1, lr
	vmov	lr, s0
	eor	lr, lr, r1
	str	lr, [r10, #0]
	vmov	lr, s18
	eor	lr, lr, r8
	str	lr, [r10, #44]
	vmov	lr, s9
	vmov	s0, r1
	eor	lr, lr, r6
	eor	lr, lr, r2
	ldr	r1, [r10, #548]
	ldr	r2, [r10, #36]
	eors	r1, r1, r2
	eor	r9, r9, r1
	eor	r9, r9, r7
	vmov	r2, s4
	eors	r6, r6, r1
	eors	r2, r2, r6
	str	r2, [r10, #52]
	vmov	r2, s14
	eors	r2, r2, r6
	str	r2, [r10, #24]
	vmov	r2, s6
	eor	r9, r9, r2
	str	r1, [r10, #548]
	str	r9, [r10, #8]
	ldr	r6, [r10, #512]
	vmov	r7, s3
	eors	r6, r6, r7
	eor	fp, fp, r6
	eor	r1, r1, fp
	eor	ip, ip, fp
	eor	ip, ip, r0
	vmov	r0, s2
	eors	r5, r5, r1
	eors	r0, r0, r1
	eor	lr, lr, r1
	eor	r0, r0, r8
	str	r0, [r10, #16]
	vmov	r0, s7
	eors	r0, r0, r5
	eors	r4, r4, r5
	str	r4, [r10, #4]
	str	r0, [r10, #48]
	vmov	r0, s11
	str	r6, [r10, #512]
	str	ip, [r10, #20]
	vmov	r1, s1
	eors	r0, r0, r6
	vmov	r4, s0
	eors	r0, r0, r1
	eors	r0, r0, r4
	str	r0, [r10, #12]
	vmov	r0, s13
	eor	lr, lr, r0
	eor	lr, lr, r1
	ldr	r1, [r10, #36]
	str	lr, [r10, #40]
	eors	r1, r1, r6
	eors	r1, r1, r0
	eors	r1, r1, r2
	str	r1, [r10, #36]
	add	r10, r10, #64
	cmp	r3, r10
	bne	.L28
	vpop	{s16-s23}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	ibtfy_gf2t16_s3_asm, .-ibtfy_gf2t16_s3_asm
