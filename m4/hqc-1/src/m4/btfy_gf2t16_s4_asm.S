	.cpu cortex-m4
	.fpu fpv4-sp-d16
	.align	2
	.global	btfy_gf2t16_s4_asm
	.syntax unified
	.type	btfy_gf2t16_s4_asm, %function
btfy_gf2t16_s4_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16}
	add	r3, r0, #512
	mov	r8, r0
	vmov	s4, r0
.L39:
	ldr	r4, [r8, #528]
	ldr	fp, [r8, #532]
	ldr	r6, [r8, #524]
	ldr	r7, [r8, #12]
	ldr	r9, [r8, #560]
	ldr	r1, [r8, #564]
	ldr	r0, [r8, #520]
	eor	r10, r9, r6
	eor	r2, r1, r0
	eor	r5, r2, r4
	eor	r7, r7, r6
	eor	r7, r7, r5
	str	r7, [r8, #12]
	eor	r7, r7, r6
	str	r7, [r8, #524]
	eor	ip, r4, fp
	ldr	r7, [r8, #8]
	eor	lr, ip, r10
	eor	lr, lr, r7
	str	lr, [r8, #8]
	eor	lr, r0, lr
	str	lr, [r8, #520]
	ldr	lr, [r8, #572]
	vmov	s0, r5
	ldr	r7, [r8, #516]
	vmov	s1, r4
	eor	r5, lr, r7
	eor	r5, r5, ip
	ldr	ip, [r8, #536]
	vmov	s2, lr
	eor	r4, r9, ip
	ldr	ip, [r8]
	ldr	lr, [r8, #512]
	eor	ip, r4, ip
	eor	ip, ip, r5
	str	ip, [r8]
	eor	ip, ip, lr
	str	ip, [r8, #512]
	eor	r0, r0, lr
	ldr	ip, [r8, #548]
	vmov	s3, r10
	eor	r10, ip, r9
	ldr	ip, [r8, #552]
	vmov	s6, r10
	eor	r9, ip, r10
	eor	ip, r9, r7
	ldr	r10, [r8, #556]
	vmov	s7, r9
	eor	r9, ip, r10
	eor	r2, r2, r9
	ldr	r10, [r8, #568]
	vmov	s8, r4
	eor	r4, r10, fp
	eor	r4, r4, r0
	eor	r10, r4, r2
	vmov	s9, r2
	eor	r4, r4, r1
	ldr	r2, [r8, #540]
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
	ldr	r0, [r8, #544]
	str	r9, [r8, #516]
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
	str	r0, [r8, #532]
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
	str	r1, [r8, #528]
	eor	fp, fp, r2
	eor	fp, fp, r0
	eor	fp, fp, r10
	eor	r7, r7, r6
	vmov	r5, s9
	eor	r7, r7, r5
	eor	r7, r7, lr
	ldr	r1, [r8, #564]
	vmov	r0, s15
	eor	r9, r9, r0
	ldr	lr, [r8, #32]
	eor	r1, r1, r7
	eor	lr, lr, r4
	str	r7, [r8, #52]
	str	r1, [r8, #564]
	ldr	r7, [r8, #544]
	ldr	r4, [r8, #56]
	eor	r7, r7, lr
	str	lr, [r8, #32]
	str	r7, [r8, #544]
	eor	r4, r4, r10
	ldr	ip, [r8, #560]
	str	fp, [r8, #48]
	eor	fp, fp, ip
	str	fp, [r8, #560]
	ldr	ip, [r8, #536]
	ldr	fp, [r8, #28]
	eor	ip, ip, r9
	str	r9, [r8, #24]
	str	ip, [r8, #536]
	vmov	r6, s14
	eor	fp, fp, r6
	eor	r2, r2, fp
	str	r2, [r8, #540]
	str	fp, [r8, #28]
	ldr	ip, [r8, #40]
	ldr	fp, [r8, #44]
	eor	r5, r5, ip
	ldr	r6, [r8, #552]
	ldr	lr, [r8, #556]
	eor	r6, r6, r5
	vmov	r2, s12
	eor	fp, fp, r2
	str	fp, [r8, #44]
	eor	fp, fp, lr
	ldr	r1, [r8, #36]
	vmov	r0, s13
	eor	r1, r1, r0
	str	r1, [r8, #36]
	ldr	r9, [r8, #548]
	ldr	r0, [r8, #60]
	eor	r1, r1, r9
	str	r1, [r8, #548]
	vmov	r9, s11
	eor	r9, r9, r0
	vmov	r1, s2
	eor	r1, r1, r9
	ldr	r7, [r8, #568]
	str	r4, [r8, #56]
	eor	r4, r4, r7
	str	r5, [r8, #40]
	str	r6, [r8, #552]
	str	r9, [r8, #60]
	str	fp, [r8, #556]
	str	r4, [r8, #568]
	str	r1, [r8, #572]
	add	r8, r8, #64
	cmp	r3, r8
	bne	.L39
	vmov	r0, s4
	vmov	s11, r0
	mov	r9, r0
.L40:
	ldr	r2, [r9, #1556]
	ldr	r4, [r9, #1560]
	ldr	r5, [r9, #1564]
	ldr	r6, [r9, #1568]
	ldr	r7, [r9, #1572]
	ldr	r8, [r9, #1576]
	ldr	r10, [r9, #1580]
	ldr	fp, [r9, #1584]
	ldr	ip, [r9, #1588]
	ldr	lr, [r9, #1592]
	vmov	s0, fp
	ldr	fp, [r9, #1596]
	ldr	r0, [r9, #1548]
	ldr	r1, [r9, #1552]
	vmov	s1, r5
	vmov	s2, r6
	eor	r5, r0, r6
	eor	r6, fp, r4
	vmov	s3, r6
	eor	r6, r2, r7
	vmov	s4, r2
	vmov	s5, ip
	eor	r2, r1, ip
	ldr	ip, [r9, #1036]
	vmov	s8, fp
	eor	r2, r2, ip
	str	r2, [r9, #1036]
	eor	r2, r2, r0
	str	r2, [r9, #1548]
	ldr	r2, [r9, #1536]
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
	ldr	r8, [r9, #1072]
	vmov	r0, s4
	eor	r6, r6, r8
	vmov	r8, s0
	str	r6, [r9, #1072]
	eor	r6, r6, r8
	vmov	s15, r4
	str	r6, [r9, #1584]
	eor	r4, r0, r8
	eor	r0, lr, r4
	eor	r0, r0, fp
	eor	fp, r1, fp
	vmov	s16, lr
	ldr	r6, [r9, #1544]
	eor	fp, fp, ip
	ldr	lr, [r9, #1076]
	eor	fp, fp, lr
	str	fp, [r9, #1076]
	vmov	lr, s5
	eor	fp, fp, lr
	str	fp, [r9, #1588]
	eor	fp, r6, r8
	vmov	r8, s6
	eor	fp, fp, r8
	eor	fp, fp, r2
	eor	fp, fp, ip
	ldr	ip, [r9, #1060]
	eor	fp, fp, ip
	str	fp, [r9, #1060]
	eor	fp, fp, r7
	str	fp, [r9, #1572]
	eor	fp, r1, r4
	vmov	ip, s3
	ldr	r1, [r9, #1032]
	eor	ip, ip, fp
	eor	fp, fp, r1
	str	fp, [r9, #1032]
	ldr	r1, [r9, #1024]
	eor	fp, fp, r6
	eor	ip, ip, r1
	eor	r1, r10, r5
	str	ip, [r9, #1024]
	eor	ip, ip, r8
	str	fp, [r9, #1544]
	eor	r5, lr, r5
	vmov	fp, s7
	vmov	r8, s8
	eor	lr, lr, r8
	str	ip, [r9, #1536]
	eor	r0, r0, lr
	eor	r1, r1, r4
	eor	fp, fp, r5
	eor	r6, r6, r5
	vmov	r5, s12
	eor	r1, r1, r5
	eor	lr, r5, lr
	ldr	r5, [r9, #1084]
	eor	r1, r1, r5
	str	r1, [r9, #1084]
	eor	r1, r1, r8
	str	r1, [r9, #1596]
	ldr	r1, [r9, #1080]
	ldr	r5, [r9, #1044]
	ldr	r8, [r9, #1048]
	eor	r0, r0, r1
	vmov	r1, s16
	str	r0, [r9, #1080]
	eor	r0, r0, r1
	str	r0, [r9, #1592]
	ldr	r0, [r9, #1028]
	eor	r1, r1, r6
	eor	lr, lr, r0
	vmov	r0, s10
	eor	fp, fp, r0
	eor	fp, fp, r8
	str	lr, [r9, #1028]
	vmov	r8, s15
	str	fp, [r9, #1048]
	eor	fp, fp, r8
	str	fp, [r9, #1560]
	eor	r8, r8, r6
	eor	r0, r0, r8
	eor	r0, r0, r5
	vmov	r5, s4
	str	r0, [r9, #1044]
	eor	r0, r0, r5
	str	r0, [r9, #1556]
	ldr	r0, [r9, #1540]
	vmov	r5, s0
	eor	r5, r5, r0
	eor	lr, lr, r0
	vmov	fp, s14
	eor	fp, fp, r5
	eor	r0, r0, r4
	eor	r6, r6, r5
	ldr	r4, [r9, #1064]
	str	lr, [r9, #1540]
	eor	r6, r6, r4
	eor	r1, r1, fp
	eor	r7, r7, fp
	ldr	r4, [r9, #1576]
	str	r6, [r9, #1064]
	eor	r6, r6, r4
	ldr	r4, [r9, #1056]
	str	r6, [r9, #1576]
	eor	r1, r1, r4
	str	r1, [r9, #1056]
	eor	r1, r1, r2
	vmov	r2, s13
	str	r1, [r9, #1568]
	vmov	r1, s9
	eor	r1, r1, r0
	eor	r2, r2, r0
	eor	r1, r1, r8
	ldr	r0, [r9, #1052]
	eor	r1, r1, r0
	str	r1, [r9, #1052]
	vmov	r0, s1
	eor	r1, r1, r0
	ldr	r0, [r9, #1068]
	str	r1, [r9, #1564]
	eor	r7, r7, r0
	str	r7, [r9, #1068]
	eor	r7, r7, r10
	ldr	r0, [r9, #1040]
	str	r7, [r9, #1580]
	eor	r2, r2, r0
	str	r2, [r9, #1040]
	ldr	r0, [r9, #1552]
	eor	r2, r2, r0
	str	r2, [r9, #1552]
	add	r9, r9, #64
	cmp	r3, r9
	bne	.L40
	vmov	r0, s11
	add	r3, r0, #2560
	vmov	s14, r0
	add	lr, r0, #2048
.L41:
	ldr	r0, [lr, #520]
	ldr	r1, [lr, #524]
	ldr	r2, [lr, #528]
	ldr	r4, [lr, #532]
	ldr	r5, [lr, #536]
	ldr	r6, [lr, #540]
	ldr	r7, [lr, #544]
	ldr	r8, [lr, #548]
	ldr	r9, [lr, #552]
	ldr	r10, [lr, #556]
	ldr	fp, [lr, #560]
	ldr	ip, [lr, #564]
	vmov	s1, r5
	vmov	s0, r7
	ldr	r7, [lr, #568]
	ldr	r5, [lr, #572]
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
	str	r0, [lr, #572]
	eor	r5, r10, r5
	ldr	r7, [lr, #516]
	ldr	r0, [lr, #512]
	eor	ip, ip, r7
	vmov	r10, s1
	eor	ip, ip, r10
	eor	ip, ip, r4
	eor	ip, ip, r6
	str	ip, [lr, #0]
	eor	ip, ip, r0
	eor	r6, r0, r8
	str	ip, [lr, #512]
	eor	r6, r6, r5
	vmov	ip, s9
	eor	r6, r6, ip
	ldr	ip, [lr, #36]
	eor	r0, r0, r1
	eor	r6, r6, ip
	str	r6, [lr, #36]
	eor	r6, r6, r8
	str	r6, [lr, #548]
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
	str	r5, [lr, #536]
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
	str	r9, [lr, #524]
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
	str	r1, [lr, #540]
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
	str	r6, [lr, #520]
	eor	r8, r8, r2
	eor	r8, r8, ip
	ldr	r6, [lr, #20]
	ldr	r10, [lr, #4]
	eor	r8, r8, r6
	str	r8, [lr, #20]
	eor	r8, r8, r2
	str	r8, [lr, #532]
	vmov	r6, s4
	eor	r8, r6, fp
	eor	r6, r1, r6
	eor	r6, r6, r9
	vmov	r9, s15
	eor	r9, r9, r8
	eor	r9, r9, r10
	str	r9, [lr, #4]
	eor	r9, r9, r7
	str	r9, [lr, #516]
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
	str	r6, [lr, #564]
	eor	r10, r10, r7
	ldr	r6, [lr, #44]
	eor	fp, fp, r2
	eor	r7, r7, r6
	str	r7, [lr, #44]
	eor	r7, r7, r9
	vmov	r6, s6
	eor	r6, r6, r2
	ldr	r2, [lr, #16]
	str	r7, [lr, #556]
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
	str	r5, [lr, #552]
	eor	r0, r0, r1
	str	r0, [lr, #32]
	eor	r0, r0, r4
	str	r0, [lr, #544]
	ldr	r0, [lr, #56]
	str	r10, [lr, #528]
	eor	fp, fp, r0
	str	r6, [lr, #48]
	ldr	r2, [lr, #560]
	str	fp, [lr, #56]
	eor	r6, r6, r2
	ldr	r0, [lr, #568]
	str	r6, [lr, #560]
	eor	fp, fp, r0
	str	fp, [lr, #568]
	add	lr, lr, #64
	cmp	r3, lr
	bne	.L41
	vmov	r0, s14
	add	r3, r0, #3584
	add	r9, r0, #3072
.L42:
	ldr	r5, [r9, #520]
	ldr	r6, [r9, #524]
	ldr	r7, [r9, #528]
	ldr	r8, [r9, #532]
	ldr	r10, [r9, #536]
	ldr	fp, [r9, #540]
	ldr	ip, [r9, #544]
	ldr	lr, [r9, #548]
	ldr	r2, [r9, #552]
	ldr	r1, [r9, #556]
	ldr	r0, [r9, #560]
	vmov	s2, ip
	vmov	s0, r1
	ldr	ip, [r9, #572]
	vmov	s3, r0
	vmov	s1, r2
	eor	r0, r7, r8
	ldr	r4, [r9, #516]
	ldr	r1, [r9, #564]
	ldr	r2, [r9, #568]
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
	str	r0, [r9, #524]
	eor	r7, r7, fp
	str	r7, [r9, #4]
	eor	r7, r7, r4
	str	r7, [r9, #516]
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
	str	r5, [r9, #552]
	vmov	r0, s7
	vmov	r5, s0
	eor	r10, r0, r5
	eor	r10, r10, fp
	eor	r10, r10, lr
	ldr	r0, [r9, #52]
	eor	r10, r10, r0
	str	r10, [r9, #52]
	eor	r10, r10, r1
	str	r10, [r9, #564]
	ldr	r10, [r9, #512]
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
	str	r4, [r9, #556]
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
	str	r8, [r9, #560]
	ldr	r7, [r9, #568]
	ldr	r8, [r9, #20]
	eor	r1, r1, r7
	str	r1, [r9, #568]
	vmov	r1, s7
	eor	fp, fp, r1
	str	fp, [r9, #528]
	vmov	r7, s10
	eor	r1, r7, r1
	eor	r1, r1, r6
	eor	r1, r1, r8
	str	r1, [r9, #20]
	eor	r1, r1, r0
	vmov	r0, s12
	str	r1, [r9, #532]
	eor	r1, r0, r6
	ldr	r8, [r9, #32]
	eor	r0, r2, r0
	eor	r1, r1, r8
	vmov	r8, s6
	eor	r2, r2, r10
	vmov	fp, s2
	str	r1, [r9, #32]
	eor	r1, r1, fp
	str	r1, [r9, #544]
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
	str	r0, [r9, #540]
	vmov	r0, s13
	eor	r2, r2, r0
	str	r2, [r9, #572]
	eor	r10, r1, r10
	eor	r0, r0, ip
	ldr	r2, [r9, #0]
	eor	r0, r0, r8
	eor	r0, r0, r2
	str	r0, [r9, #0]
	vmov	r2, s1
	eor	r0, r0, r2
	eor	r2, r2, r7
	str	r0, [r9, #512]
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
	ldr	r0, [r9, #548]
	str	r10, [r9, #536]
	eor	r4, r4, r0
	ldr	r0, [r9, #8]
	str	r4, [r9, #548]
	eor	ip, ip, r0
	str	ip, [r9, #8]
	eor	ip, ip, r7
	str	ip, [r9, #520]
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
	add	r3, r0, #512
	mov	r10, r0
	vmov	s10, r0
.L49:
	ldr	lr, [r10, #8]
	ldr	r7, [r10, #40]
	ldr	r8, [r10, #552]
	ldr	r5, [r10, #36]
	eor	r8, r8, r7
	ldr	r6, [r10, #548]
	ldr	fp, [r10, #60]
	ldr	r9, [r10, #572]
	eors	r6, r6, r5
	eor	r9, fp, r9
	ldr	fp, [r10, #520]
	ldr	r0, [r10, #16]
	ldr	r1, [r10, #528]
	eor	fp, fp, lr
	eors	r1, r1, r0
	ldr	r4, [r10, #48]
	ldr	r2, [r10, #560]
	str	r1, [r10, #528]
	eors	r2, r2, r4
	str	r6, [r10, #548]
	str	r2, [r10, #560]
	str	r9, [r10, #572]
	eors	r6, r6, r2
	str	r8, [r10, #552]
	eor	r8, r8, r6
	eor	ip, r8, r9
	eors	r6, r6, r1
	ldr	r7, [r10, #512]
	ldr	r4, [r10]
	str	fp, [r10, #520]
	eors	r7, r7, r4
	eor	r4, r7, fp
	eor	r0, r4, ip
	vmov	d0, ip, r8
	eors	r5, r5, r0
	str	r5, [r10, #36]
	ldr	r9, [r10, #524]
	str	r7, [r10, #512]
	ldr	r5, [r10, #32]
	ldr	ip, [r10, #544]
	vmov	d1, r9, r4
	eor	ip, ip, r5
	str	ip, [r10, #544]
	eor	ip, ip, r7
	ldr	r5, [r10, #516]
	ldr	r7, [r10, #4]
	vmov	s5, r6
	eors	r5, r5, r7
	eor	r7, r8, r5
	str	r5, [r10, #516]
	ldr	r8, [r10, #12]
	eor	ip, r7, ip
	eor	r8, r9, r8
	eor	r9, ip, r8
	ldr	r5, [r10, #44]
	str	r8, [r10, #524]
	eor	r4, r9, r5
	str	r4, [r10, #44]
	vmov	s4, r9
	eor	r0, ip, r0
	eors	r0, r0, r6
	ldr	r4, [r10, #20]
	ldr	r9, [r10, #532]
	ldr	r6, [r10, #536]
	eor	r9, r9, r4
	eor	r8, r8, r2
	eor	r4, r9, r1
	str	r9, [r10, #532]
	eor	r9, r4, r8
	eor	r9, r9, lr
	str	r9, [r10, #8]
	ldr	lr, [r10, #556]
	ldr	r9, [r10, #52]
	eor	r5, r5, lr
	eors	r7, r7, r5
	ldr	lr, [r10, #564]
	str	r5, [r10, #556]
	eor	lr, lr, r9
	eor	fp, fp, lr
	str	lr, [r10, #564]
	ldr	lr, [r10, #24]
	eor	r5, fp, r7
	eor	r6, r6, lr
	str	r6, [r10, #536]
	eors	r6, r6, r2
	eor	r9, r6, r9
	eor	r9, r9, r5
	eor	r9, r9, r0
	str	r9, [r10, #52]
	vmov	s6, r7
	eor	r1, r1, fp
	ldr	r2, [r10, #56]
	ldr	r9, [r10, #568]
	ldr	r7, [r10, #532]
	eor	r9, r9, r2
	str	r9, [r10, #568]
	eor	r9, r9, r7
	vmov	r7, s3
	eor	r9, r9, r7
	vmov	d4, r5, r9
	eor	r7, r9, r5
	ldr	r9, [r10, #572]
	ldr	r5, [r10, #516]
	eor	ip, r6, ip
	eor	r5, r5, r9
	eors	r5, r5, r4
	eor	r8, r8, r5
	eor	r8, r8, r7
	eor	r4, ip, r7
	eor	lr, lr, r8
	eors	r2, r2, r4
	eor	r0, r8, r0
	ldr	r9, [r10, #32]
	str	r2, [r10, #56]
	eor	r9, r0, r9
	str	r9, [r10, #32]
	str	lr, [r10, #24]
	ldr	r9, [r10, #16]
	ldr	lr, [r10, #28]
	ldr	r8, [r10, #540]
	eor	r9, r1, r9
	vmov	r2, s0
	eor	r8, lr, r8
	eor	r9, r9, r2
	vmov	fp, s1
	eor	fp, fp, r8
	eor	r9, r9, fp
	eor	r9, r9, r0
	str	r9, [r10, #16]
	str	r8, [r10, #540]
	vmov	r0, s6
	eor	r2, r5, r8
	eors	r2, r2, r0
	ldr	r0, [r10, #48]
	eors	r7, r7, r2
	ldr	r9, [r10, #4]
	eor	r8, r8, r0
	eor	r7, r7, r9
	vmov	r9, s5
	eor	r8, r8, r9
	eor	r8, r8, r4
	str	r7, [r10, #4]
	str	r8, [r10, #48]
	ldr	r4, [r10]
	vmov	r8, s2
	eors	r6, r6, r4
	eor	r1, r1, r8
	eors	r6, r6, r5
	ldr	r4, [r10, #60]
	vmov	r0, s9
	ldr	r7, [r10, #564]
	eors	r2, r2, r4
	eors	r7, r7, r0
	vmov	r9, s4
	eor	r7, r7, r9
	eor	lr, r7, lr
	str	lr, [r10, #28]
	ldr	r0, [r10, #20]
	str	r6, [r10]
	eor	fp, fp, r0
	eor	fp, fp, ip
	eor	fp, fp, r7
	str	r1, [r10, #12]
	ldr	lr, [r10, #40]
	vmov	r9, s8
	eor	r9, r9, lr
	str	r9, [r10, #40]
	str	fp, [r10, #20]
	str	r2, [r10, #60]
	add	r10, r10, #64
	cmp	r3, r10
	bne	.L49
	vmov	r7, s10
	vmov	s18, r7
	mov	lr, r7
.L50:
	ldr	r7, [lr, #1072]
	ldr	r8, [lr, #1076]
	ldr	r9, [lr, #1080]
	ldr	r10, [lr, #1084]
	ldr	r4, [lr, #1060]
	ldr	r2, [lr, #1044]
	ldr	r0, [lr, #1048]
	ldr	fp, [lr, #1572]
	ldr	ip, [lr, #1576]
	ldr	r1, [lr, #1580]
	vmov	s0, r0
	eor	fp, r4, fp
	ldr	r0, [lr, #1584]
	ldr	r6, [lr, #1588]
	ldr	r5, [lr, #1592]
	vmov	s2, r2
	ldr	r2, [lr, #1564]
	vmov	s1, ip
	eors	r0, r0, r7
	eor	r6, r6, r8
	vmov	s3, r2
	ldr	r2, [lr, #1568]
	ldr	ip, [lr, #1596]
	str	fp, [lr, #1572]
	eor	ip, r10, ip
	str	r6, [lr, #1588]
	eors	r4, r4, r0
	ldr	r7, [lr, #1552]
	vmov	s4, r6
	str	r0, [lr, #1584]
	eor	r8, r1, r0
	vmov	s12, r4
	eor	r9, r9, r5
	vmov	s11, fp
	str	r9, [lr, #1592]
	vmov	s5, r7
	eors	r5, r5, r6
	vmov	s6, r5
	ldr	r7, [lr, #1556]
	vmov	r6, s2
	eors	r7, r7, r6
	ldr	r4, [lr, #1036]
	str	r7, [lr, #1556]
	vmov	s9, r0
	vmov	s13, r4
	ldr	r5, [lr, #1056]
	str	ip, [lr, #1596]
	eor	r6, r0, r7
	ldr	r4, [lr, #1024]
	vmov	s7, r2
	eors	r5, r5, r2
	str	r5, [lr, #1568]
	ldr	r2, [lr, #1064]
	vmov	s17, ip
	eor	r8, r8, r5
	vmov	s8, r8
	vmov	r8, s1
	eor	r2, r2, r8
	eor	r8, r8, fp
	vmov	s1, r8
	eor	fp, r9, r2
	str	r2, [lr, #1576]
	vmov	r8, s3
	eor	r0, r8, r5
	eors	r0, r0, r6
	vmov	s10, r0
	ldr	r8, [lr, #1028]
	ldr	r0, [lr, #1032]
	eor	r10, r10, r6
	vmov	s14, r0
	eor	r0, r8, r9
	vmov	s15, r0
	ldr	r0, [lr, #1072]
	eor	r0, r0, r9
	eors	r0, r0, r5
	eors	r0, r0, r7
	eor	r5, ip, r5
	ldr	r9, [lr, #1068]
	eor	r7, r4, ip
	eors	r2, r2, r5
	ldr	r4, [lr, #1560]
	eor	r1, r1, r9
	vmov	ip, s0
	eor	r4, r4, ip
	eors	r5, r5, r6
	eors	r7, r7, r4
	eor	ip, r1, r4
	str	r4, [lr, #1560]
	ldr	r9, [lr, #1544]
	vmov	s19, r5
	eor	r0, r0, ip
	vmov	s16, r2
	str	r1, [lr, #1580]
	eor	r4, r4, fp
	eor	r1, r1, fp
	ldr	r2, [lr, #1540]
	vmov	fp, s6
	eor	r8, r8, r2
	vmov	s6, r4
	vmov	r2, s8
	eor	r10, r10, r1
	eor	r2, r2, r8
	str	r8, [lr, #1540]
	vmov	r4, s5
	eor	fp, fp, ip
	vmov	s5, r2
	eor	fp, fp, r5
	str	fp, [lr, #1080]
	ldr	fp, [lr, #1040]
	vmov	r2, s15
	eor	fp, fp, r4
	eor	r6, fp, r6
	str	fp, [lr, #1552]
	ldr	r5, [lr, #1024]
	eors	r7, r7, r6
	str	r7, [lr, #1024]
	vmov	r7, s14
	eors	r6, r6, r7
	eor	r7, r7, r9
	str	r7, [lr, #1544]
	str	r6, [lr, #1032]
	ldr	r6, [lr, #1052]
	vmov	r9, s3
	vmov	s3, r1
	eor	r6, r6, r9
	vmov	r1, s4
	str	r6, [lr, #1564]
	eors	r4, r4, r6
	vmov	r9, s17
	eor	r6, fp, r6
	eor	r9, r9, r6
	eor	r9, r1, r9
	eor	r2, r2, r9
	vmov	s8, r9
	str	r2, [lr, #1028]
	eor	r2, r1, r7
	ldr	r9, [lr, #1536]
	eor	r5, r5, r9
	vmov	r9, s12
	eors	r4, r4, r5
	eor	r9, r9, r5
	vmov	s12, r2
	eor	r9, r9, r7
	vmov	r7, s16
	eor	r9, r9, r7
	str	r5, [lr, #1536]
	str	r9, [lr, #1060]
	vmov	r9, s13
	eor	r2, r9, fp
	eors	r2, r2, r1
	str	r2, [lr, #1036]
	ldr	r1, [lr, #1548]
	vmov	r2, s5
	eor	r9, r9, r1
	ldr	r1, [lr, #1076]
	eor	r4, r4, r9
	str	r9, [lr, #1548]
	eor	r1, r1, fp
	eor	r1, r1, ip
	eor	r4, r4, r8
	eors	r1, r1, r7
	str	r1, [lr, #1076]
	vmov	r1, s11
	eor	r9, r1, r9
	eors	r1, r1, r6
	eor	r5, r5, r9
	eors	r2, r2, r5
	str	r2, [lr, #1068]
	vmov	r2, s3
	eors	r0, r0, r1
	str	r0, [lr, #1072]
	eor	r10, r10, r1
	vmov	r0, s10
	vmov	r1, s2
	eors	r1, r1, r6
	str	r10, [lr, #1084]
	eors	r1, r1, r5
	eors	r5, r5, r2
	eors	r4, r4, r2
	vmov	r2, s19
	eor	r0, r0, r9
	eors	r4, r4, r2
	vmov	r2, s12
	str	r4, [lr, #1040]
	vmov	r4, s7
	eors	r4, r4, r5
	vmov	r6, s1
	eor	r8, r8, r2
	eor	r0, r0, r8
	eors	r1, r1, r2
	vmov	r2, s9
	eor	r2, r2, r8
	eors	r6, r6, r2
	str	r6, [lr, #1064]
	eors	r4, r4, r2
	vmov	r2, s0
	eors	r2, r2, r5
	str	r4, [lr, #1056]
	vmov	r4, s8
	eors	r2, r2, r4
	str	r2, [lr, #1048]
	vmov	r2, s6
	eors	r0, r0, r2
	eors	r1, r1, r2
	str	r0, [lr, #1052]
	str	r1, [lr, #1044]
	add	lr, lr, #64
	cmp	r3, lr
	bne	.L50
	vmov	r7, s18
	add	r3, r7, #2560
	add	r10, r7, #2048
	vmov	s17, r3
.L51:
	ldr	r4, [r10, #544]
	ldr	r5, [r10, #548]
	ldr	r6, [r10, #552]
	ldr	r7, [r10, #556]
	ldr	r8, [r10, #560]
	ldr	r9, [r10, #564]
	ldr	fp, [r10, #568]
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
	ldr	r3, [r10, #536]
	ldr	r2, [r10, #540]
	ldr	r4, [r10, #24]
	ldr	r0, [r10, #28]
	ldr	r7, [r10, #528]
	eors	r0, r0, r2
	vmov	s4, r7
	eors	r4, r4, r3
	eor	r5, r5, r8
	vmov	s7, r5
	str	r6, [r10, #552]
	str	ip, [r10, #556]
	str	fp, [r10, #568]
	ldr	r7, [r10, #532]
	vmov	s5, r3
	eor	r3, r7, lr
	vmov	s6, r3
	str	r1, [r10, #564]
	eor	r9, r9, r8
	str	lr, [r10, #548]
	str	r4, [r10, #536]
	str	r8, [r10, #560]
	vmov	s9, r8
	ldr	r8, [r10, #520]
	vmov	r3, s2
	ldr	r5, [r10, #572]
	vmov	s8, r0
	eors	r5, r5, r3
	eors	r3, r3, r6
	str	r0, [r10, #540]
	vmov	s10, r8
	eor	r6, r6, fp
	eor	r3, r3, ip
	eor	r8, ip, r5
	eor	fp, fp, r5
	vmov	s2, fp
	vmov	s11, r3
	ldr	fp, [r10, #56]
	vmov	s12, r8
	ldr	r0, [r10, #516]
	str	r5, [r10, #572]
	vmov	s14, r5
	eor	fp, fp, r1
	vmov	r3, s1
	ldr	r8, [r10, #524]
	vmov	r5, s0
	eor	r8, r3, r8
	eor	r2, r2, r8
	str	r8, [r10, #524]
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
	str	r8, [r10, #532]
	eor	ip, ip, r7
	str	r7, [r10, #544]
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
	str	r2, [r10, #528]
	eor	r8, r2, r8
	eor	lr, r5, ip
	str	ip, [r10, #516]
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
	ldr	r2, [r10, #512]
	eors	r4, r4, r7
	eor	fp, fp, r2
	eor	r3, r3, fp
	vmov	r2, s7
	vmov	r7, s15
	eors	r7, r7, r3
	eor	r7, r7, lr
	str	r7, [r10, #44]
	str	fp, [r10, #512]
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
	str	r9, [r10, #520]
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
	add	r3, r7, #3584
	add	r10, r7, #3072
.L52:
	ldr	r0, [r10, #524]
	ldr	r1, [r10, #528]
	ldr	r2, [r10, #532]
	ldr	r4, [r10, #536]
	ldr	r6, [r10, #544]
	ldr	r7, [r10, #548]
	vmov	s0, r0
	ldr	r5, [r10, #520]
	vmov	s1, r4
	ldr	r0, [r10, #572]
	ldr	r4, [r10, #36]
	vmov	s4, r6
	eors	r7, r7, r4
	vmov	s2, r5
	vmov	s3, r0
	ldr	r0, [r10, #44]
	ldr	r6, [r10, #48]
	ldr	r9, [r10, #52]
	ldr	ip, [r10, #564]
	ldr	lr, [r10, #568]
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
	str	r7, [r10, #548]
	ldr	r6, [r10, #0]
	eor	r4, r4, fp
	vmov	s7, r6
	vmov	s9, r4
	ldr	r5, [r10, #40]
	eor	r7, ip, r7
	str	fp, [r10, #528]
	str	lr, [r10, #568]
	str	ip, [r10, #564]
	eor	r0, r0, ip
	eor	ip, ip, fp
	vmov	s8, ip
	ldr	ip, [r10, #552]
	ldr	r6, [r10, #4]
	eor	ip, ip, r5
	str	ip, [r10, #552]
	eor	ip, lr, ip
	eors	r5, r5, r7
	eor	r7, ip, r7
	ldr	r4, [r10, #516]
	eor	r1, r1, ip
	eors	r4, r4, r6
	vmov	s10, r5
	vmov	s11, r1
	eor	r9, r9, fp
	str	r2, [r10, #532]
	vmov	r1, s5
	ldr	r5, [r10, #556]
	str	r4, [r10, #516]
	eors	r5, r5, r1
	vmov	s12, r4
	vmov	r4, s4
	ldr	r1, [r10, #32]
	str	r5, [r10, #556]
	eors	r1, r1, r4
	vmov	r4, s3
	eor	r6, r4, r7
	vmov	s14, r6
	vmov	s13, r7
	str	r1, [r10, #544]
	ldr	r7, [r10, #8]
	vmov	r6, s2
	eors	r7, r7, r6
	ldr	r6, [r10, #24]
	str	r7, [r10, #520]
	vmov	s15, r7
	vmov	r7, s1
	eors	r6, r6, r7
	eor	r9, r9, ip
	eor	r8, r8, r6
	eors	r0, r0, r6
	vmov	s16, r0
	vmov	s17, r8
	str	r6, [r10, #536]
	ldr	r8, [r10, #540]
	vmov	r0, s6
	eor	r8, r0, r8
	eor	r0, fp, r2
	str	r8, [r10, #540]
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
	str	r9, [r10, #572]
	ldr	fp, [r10, #48]
	eor	r4, r4, lr
	str	r4, [r10, #48]
	ldr	r4, [r10, #560]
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
	str	fp, [r10, #560]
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
	str	lr, [r10, #524]
	eor	r8, r8, fp
	vmov	r4, s7
	eor	fp, r4, r6
	eor	fp, fp, r0
	eor	fp, fp, r9
	ldr	r9, [r10, #512]
	eors	r1, r1, r7
	eor	r4, r4, r9
	eor	r8, r8, r4
	vmov	r9, s2
	eor	r9, r9, r4
	eor	r9, r9, r0
	str	r4, [r10, #512]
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
