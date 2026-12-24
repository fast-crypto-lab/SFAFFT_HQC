	.cpu	cortex-m4
	.fpu	fpv4-sp-d16
	.align	2
	.global	btfy_gf2t16_s0_full_asm
	.syntax unified
	.type	btfy_gf2t16_s0_full_asm, %function
btfy_gf2t16_s0_full_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16-s28}
	mov	r4, r0
	ldr	r9, [r4, #68]
	ldr	r10, [r4, #72]
	ldr	fp, [r4, #76]
	ldr	ip, [r4, #80]
	ldr	lr, [r4, #84]
	ldr	r3, [r4, #88]
	ldr	r5, [r4, #92]
	ldr	r6, [r4, #96]
	ldr	r7, [r4, #100]
	ldr	r1, [r4, #104]
	ldr	r0, [r4, #108]
	ldr	r2, [r4, #112]
	vmov	s0, r7
	uxth	r7, r2
	vmov	s1, r7
	ldr	r8, [r4, #64]
	uxth	r7, r3
	vmov	s2, r3
	uxth	r3, ip
	vmov	s3, ip
	uxth	ip, r5
	eor	r7, r7, ip
	eor	ip, ip, r8
	eor	r7, r7, r2
	eor	ip, ip, fp
	vmov	s4, ip
	eor	ip, r10, lr
	vmov	s5, r7
	uxth	r7, r6
	vmov	s11, ip
	vmov	s8, r10
	vmov	s6, r6
	eor	r7, r7, r6
	eor	r6, fp, lr
	vmov	s7, fp
	eor	fp, r10, r5
	vmov	s9, r5
	eor	r5, r0, r2
	vmov	s10, r2
	ldr	r2, [r4, #116]
	uxth	r10, r1
	eor	r3, r3, r2
	uxth	ip, r9
	vmov	s12, r9
	vmov	r9, s0
	vmov	s14, r5
	vmov	s13, r1
	eor	r5, r2, r9
	eor	r1, r9, r6
	vmov	s15, r5
	uxth	r5, r8
	eor	r5, r5, ip
	eor	ip, ip, lr
	eor	ip, ip, r0
	eor	ip, ip, r2
	vmov	s16, lr
	ldr	lr, [r4, #124]
	vmov	s18, ip
	eor	r7, r7, lr
	vmov	s17, lr
	ldr	lr, [r4, #120]
	uxth	ip, r0
	eor	r3, r3, lr
	eor	r10, r10, ip
	eor	ip, ip, fp
	vmov	s20, lr
	eor	r7, r7, r1
	eor	r3, r3, r6
	eor	ip, ip, r6
	vmov	r6, s14
	eor	ip, ip, r6
	vmov	s19, ip
	vmov	lr, s3
	eor	r6, lr, r6
	vmov	ip, s13
	eor	r5, r5, r6
	eor	r3, r3, r6
	vmov	s14, r3
	eor	r10, r10, ip
	vmov	s21, r5
	vmov	r3, s2
	eor	r5, r8, r3
	eor	r10, r10, r5
	vmov	s22, r6
	eor	r10, r10, r6
	vmov	r6, s11
	eor	r10, r10, r6
	ldr	r6, [r4, #44]
	vmov	s24, r0
	eor	r10, r10, r6
	str	r10, [r4, #44]
	eor	r10, r10, r0
	str	r10, [r4, #108]
	vmov	r6, s7
	uxth	r10, r6
	eor	r10, r10, r5
	vmov	s25, r10
	uxth	r6, r9
	eor	r5, r2, r5
	vmov	s23, r2
	vmov	r2, s6
	eor	r6, r6, r3
	vmov	r10, s10
	eor	r6, r10, r6
	eor	r0, r2, fp
	eor	r7, r7, r6
	ldr	r10, [r4, #36]
	vmov	s0, r1
	eor	r7, r7, r10
	str	r7, [r4, #36]
	eor	r7, r7, r9
	str	r7, [r4, #100]
	vmov	r7, s9
	eor	r9, r7, ip
	vmov	r10, s20
	eor	r9, r1, r9
	eor	r1, lr, r10
	eor	r1, r1, fp
	vmov	fp, s15
	eor	r1, r1, fp
	eor	r1, r1, r6
	ldr	r6, [r4, #32]
	vmov	lr, s18
	eor	r1, r1, r6
	str	r1, [r4, #32]
	eor	r1, r1, r2
	str	r1, [r4, #96]
	vmov	r1, s12
	eor	r6, r1, r0
	eor	r0, r0, r5
	eor	r5, r1, r5
	eor	lr, lr, r6
	ldr	r10, [r4, #0]
	eor	r9, r5, r9
	eor	lr, lr, r10
	vmov	r10, s5
	str	lr, [r4, #0]
	eor	lr, lr, r8
	str	lr, [r4, #64]
	eor	r10, r10, r0
	ldr	lr, [r4, #28]
	eor	r10, r10, lr
	str	r10, [r4, #28]
	eor	r10, r10, r7
	vmov	r7, s19
	eor	r7, r7, r5
	ldr	r5, [r4, #40]
	str	r10, [r4, #92]
	eor	r7, r7, r5
	vmov	r5, s4
	str	r7, [r4, #40]
	eor	r5, r5, r6
	eor	r7, r7, ip
	str	r7, [r4, #104]
	eor	r5, r5, fp
	ldr	r7, [r4, #24]
	vmov	lr, s11
	eor	r5, r5, r7
	str	r5, [r4, #24]
	eor	r5, r5, r3
	vmov	r3, s21
	str	r5, [r4, #88]
	eor	r3, r3, r9
	ldr	r5, [r4, #4]
	eor	r3, r3, r5
	str	r3, [r4, #4]
	eor	r3, r3, r1
	ldr	r5, [r4, #20]
	str	r3, [r4, #68]
	vmov	r1, s16
	uxth	r3, r1
	eor	r3, r3, r2
	vmov	r2, s14
	eor	r2, r2, r3
	eor	r2, r2, r5
	vmov	r5, s17
	str	r2, [r4, #20]
	eor	r2, r2, r1
	eor	r7, r5, r6
	vmov	r1, s20
	str	r2, [r4, #84]
	eor	r10, r5, r1
	eor	ip, ip, r10
	eor	fp, fp, ip
	eor	fp, fp, lr
	eor	fp, fp, r3
	ldr	r3, [r4, #16]
	uxth	r2, r1
	eor	fp, fp, r3
	str	fp, [r4, #16]
	vmov	r3, s3
	eor	fp, fp, r3
	str	fp, [r4, #80]
	vmov	lr, s25
	eor	fp, r3, r7
	vmov	s2, r7
	eor	fp, fp, lr
	ldr	r7, [r4, #8]
	eor	fp, fp, r7
	str	fp, [r4, #8]
	vmov	r7, s8
	eor	fp, fp, r7
	str	fp, [r4, #72]
	vmov	fp, s0
	uxth	r7, r7
	eor	r7, r7, fp
	eor	r7, r7, r10
	ldr	r10, [r4, #12]
	eor	r7, r7, lr
	eor	r7, r7, r10
	vmov	r10, s7
	str	r7, [r4, #12]
	eor	r7, r7, r10
	str	r7, [r4, #76]
	uxth	r7, r5
	vmov	r10, s24
	eor	r2, r2, r7
	eor	r2, r2, r10
	eor	r2, r2, r9
	ldr	r9, [r4, #60]
	eor	r2, r2, r9
	str	r2, [r4, #60]
	eor	r2, r2, r5
	str	r2, [r4, #124]
	vmov	r2, s22
	eor	r7, r7, r2
	eor	r7, r7, r6
	ldr	r5, [r4, #56]
	vmov	r6, s1
	eor	r7, r7, r5
	str	r7, [r4, #56]
	eor	r7, r7, r1
	vmov	r1, s23
	uxth	r5, r1
	eor	r6, r6, r5
	eor	r5, r5, r8
	eor	r5, r5, r2
	eor	r6, r6, r10
	eor	r6, r6, r3
	eor	r6, r6, ip
	eor	r6, r6, r0
	str	r7, [r4, #120]
	eor	r5, r5, fp
	vmov	r0, s2
	eor	r5, r5, r0
	ldr	r0, [r4, #52]
	eor	r6, r6, r0
	str	r6, [r4, #52]
	ldr	r0, [r4, #48]
	eor	r6, r6, r1
	eor	r5, r5, r0
	str	r6, [r4, #116]
	str	r5, [r4, #48]
	vmov	r0, s10
	eor	r5, r5, r0
	str	r5, [r4, #112]
	add	r4, r4, #128
	ldr	r0, [r4, #88]
	ldr	r1, [r4, #92]
	ldr	r2, [r4, #96]
	ldr	r3, [r4, #100]
	ldr	r5, [r4, #104]
	ldr	r6, [r4, #108]
	ldr	r7, [r4, #112]
	ldr	r8, [r4, #116]
	ldr	r9, [r4, #120]
	ldr	r10, [r4, #124]
	eor	fp, r1, r6
	vmov	s1, r9
	ldr	r9, [r4, #64]
	vmov	s0, fp
	vmov	s2, r5
	ldr	ip, [r4, #72]
	ldr	r5, [r4, #76]
	ldr	lr, [r4, #80]
	vmov	s4, ip
	eor	ip, r2, r8
	vmov	s3, lr
	ldr	lr, [r4, #84]
	vmov	s5, r2
	eor	r2, lr, r7
	vmov	s6, r7
	eor	r7, r5, r2
	vmov	s8, r2
	ldr	fp, [r4, #68]
	vmov	s7, r7
	uxth	r7, fp
	uxth	r2, r9
	eor	r2, r2, r7
	eor	r7, r7, lr
	vmov	s9, lr
	uxth	lr, r1
	eor	lr, lr, ip
	eor	r2, r2, r8
	vmov	s11, r8
	uxth	r8, r6
	eor	r7, r7, ip
	vmov	s10, ip
	uxth	ip, r3
	vmov	s12, ip
	eor	ip, r9, r0
	vmov	s13, r9
	eor	r9, fp, r5
	vmov	s14, r5
	uxth	r5, r10
	vmov	s15, r5
	vmov	r5, s4
	vmov	s16, r10
	vmov	s17, r8
	uxth	r8, r5
	vmov	s18, r8
	uxth	r8, r0
	eor	r8, r8, r5
	vmov	s19, r0
	eor	r10, r5, r1
	vmov	s20, lr
	eor	r8, r8, ip
	vmov	r0, s8
	eor	r8, r8, r0
	eor	r8, r8, lr
	ldr	lr, [r4, #28]
	vmov	s22, r9
	eor	r8, r8, lr
	str	r8, [r4, #28]
	eor	r8, r8, r1
	str	r8, [r4, #92]
	vmov	r8, s3
	vmov	s21, r1
	eor	r1, r6, r10
	eor	r7, r7, r1
	eor	r7, r7, r9
	eor	lr, fp, r8
	eor	r9, r3, ip
	vmov	s23, ip
	vmov	s24, r7
	vmov	ip, s2
	eor	r7, ip, r9
	eor	r0, r0, r7
	vmov	s8, r7
	eor	r7, r1, lr
	vmov	s25, r1
	eor	r2, r2, r7
	vmov	r1, s5
	eor	r7, r1, r7
	vmov	s26, r7
	eor	r2, r2, r0
	ldr	r7, [r4, #4]
	eor	r2, r2, r7
	str	r2, [r4, #4]
	vmov	r7, s17
	eor	r2, r2, fp
	str	r2, [r4, #68]
	uxth	r2, ip
	eor	r2, r2, r7
	vmov	s17, r3
	eor	r2, r2, r5
	eor	r2, r2, r8
	eor	r2, r2, r0
	ldr	r0, [r4, #44]
	eor	r7, r7, fp
	eor	r2, r2, r0
	vmov	r3, s7
	eor	r7, r7, r3
	str	r2, [r4, #44]
	eor	r2, r2, r6
	vmov	s27, r7
	str	r2, [r4, #108]
	vmov	r0, s14
	uxth	r2, r0
	vmov	r3, s18
	eor	r3, r3, r2
	vmov	r7, s21
	eor	r7, r2, r7
	eor	r3, r3, fp
	eor	r3, r3, r9
	vmov	r2, s1
	eor	fp, r8, r2
	eor	r2, r0, r10
	vmov	s18, r3
	eor	r2, r2, lr
	eor	r7, r7, lr
	eor	r2, r2, r9
	vmov	r3, s19
	vmov	r9, s20
	eor	r2, r2, r9
	ldr	r9, [r4, #24]
	eor	fp, r3, fp
	eor	r2, r2, r9
	str	r2, [r4, #24]
	eor	r2, r2, r3
	str	r2, [r4, #88]
	uxth	r2, r1
	vmov	r9, s12
	eor	r2, r2, r9
	eor	r2, r2, r6
	vmov	r6, s11
	eor	r9, r9, r6
	vmov	lr, s17
	eor	r2, r2, ip
	eor	r9, r9, lr
	vmov	r6, s6
	eor	r9, r9, r6
	vmov	r6, s25
	eor	r9, r9, r6
	eor	r9, r9, fp
	ldr	r0, [r4, #32]
	eor	r9, r9, r0
	str	r9, [r4, #32]
	eor	r9, r9, r1
	str	r9, [r4, #96]
	vmov	r0, s16
	eor	r1, r1, r0
	eor	r3, r3, r1
	ldr	r1, [r4, #8]
	eor	r7, r7, r3
	eor	r7, r7, r1
	str	r7, [r4, #8]
	eor	r7, r7, r5
	eor	r2, r2, r3
	ldr	r3, [r4, #0]
	vmov	r5, s24
	eor	r5, r5, r3
	str	r7, [r4, #72]
	uxth	r1, r8
	vmov	r3, s13
	str	r5, [r4, #0]
	eor	r5, r5, r3
	str	r5, [r4, #64]
	vmov	r5, s9
	uxth	r7, r5
	eor	r1, r1, r7
	vmov	r9, s10
	eor	r1, r1, r9
	eor	r7, r7, lr
	eor	r7, r7, r10
	eor	r9, ip, r9
	vmov	r10, s7
	eor	r1, r1, r10
	eor	r10, lr, r10
	eor	r1, r1, fp
	eor	r6, r6, r9
	eor	r7, r7, r9
	vmov	r9, s23
	eor	r9, r9, r6
	eor	r2, r2, r10
	ldr	r6, [r4, #36]
	vmov	fp, s18
	eor	r2, r2, r6
	str	r2, [r4, #36]
	vmov	r6, s27
	eor	r2, r2, lr
	str	r2, [r4, #100]
	eor	r6, r6, r9
	ldr	r2, [r4, #40]
	eor	r6, r6, r2
	vmov	r2, s0
	str	r6, [r4, #40]
	eor	r6, r6, ip
	str	r6, [r4, #104]
	ldr	r6, [r4, #20]
	eor	r1, r1, r2
	eor	r1, r1, r6
	str	r1, [r4, #20]
	eor	r1, r1, r5
	str	r1, [r4, #84]
	eor	r5, r5, r0
	vmov	r1, s1
	eor	r6, r1, r5
	eor	fp, fp, r6
	eor	r7, r7, r6
	ldr	r6, [r4, #12]
	eor	fp, fp, r6
	str	fp, [r4, #12]
	vmov	r6, s14
	eor	fp, fp, r6
	ldr	r6, [r4, #16]
	str	fp, [r4, #76]
	eor	r7, r7, r6
	str	r7, [r4, #16]
	eor	r7, r7, r8
	str	r7, [r4, #80]
	vmov	r6, s11
	uxth	r7, r6
	eor	r3, r7, r3
	eor	r3, r3, r10
	vmov	r10, s26
	ldr	fp, [r4, #48]
	eor	r3, r3, r10
	eor	r3, r3, fp
	str	r3, [r4, #48]
	vmov	fp, s6
	eor	r3, r3, fp
	uxth	fp, fp
	eor	fp, fp, r7
	str	r3, [r4, #112]
	eor	fp, fp, r8
	ldr	r3, [r4, #52]
	ldr	r7, [r4, #56]
	eor	fp, fp, r9
	eor	fp, fp, r3
	str	fp, [r4, #52]
	eor	fp, fp, r6
	vmov	r3, s15
	eor	r6, r3, r1
	eor	r6, r6, r10
	eor	r6, r6, r7
	str	r6, [r4, #56]
	eor	r6, r6, r1
	uxth	r1, r1
	eor	r1, r1, r3
	str	fp, [r4, #116]
	eor	r1, r1, r5
	vmov	r3, s8
	eor	r1, r1, r3
	vmov	r3, s22
	eor	r1, r1, r3
	eor	r1, r1, r2
	ldr	r2, [r4, #60]
	str	r6, [r4, #120]
	eor	r1, r1, r2
	str	r1, [r4, #60]
	eor	r1, r1, r0
	str	r1, [r4, #124]
	add	r4, r4, #128
	ldr	lr, [r4, #64]
	ldr	r10, [r4, #68]
	ldr	r6, [r4, #72]
	ldr	ip, [r4, #76]
	ldr	r0, [r4, #80]
	ldr	r5, [r4, #84]
	ldr	fp, [r4, #88]
	ldr	r8, [r4, #92]
	ldr	r7, [r4, #96]
	ldr	r3, [r4, #100]
	ldr	r9, [r4, #104]
	vmov	s1, lr
	vmov	s2, r3
	vmov	s0, r9
	ldr	r2, [r4, #112]
	ldr	lr, [r4, #116]
	ldr	r3, [r4, #120]
	ldr	r1, [r4, #124]
	vmov	s3, r7
	eor	r7, r6, r8
	vmov	s4, r5
	uxth	r5, r10
	vmov	s5, r10
	uxth	r10, r6
	eor	r10, r10, r3
	vmov	s6, r6
	vmov	s7, r10
	eor	r6, lr, r7
	uxth	r10, r0
	eor	r10, r10, ip
	eor	r10, r10, lr
	vmov	s9, r7
	vmov	s8, r5
	uxth	r7, r3
	vmov	s10, r7
	uxth	r7, ip
	eor	r7, r7, r1
	eor	r7, fp, r7
	vmov	s11, r1
	vmov	s13, r7
	ldr	r9, [r4, #108]
	uxth	r5, r2
	eor	r10, r10, fp
	vmov	s12, fp
	uxth	r1, fp
	uxth	r7, r8
	eor	r1, r1, r7
	eor	fp, r9, r2
	eor	r7, r7, r6
	vmov	s14, r7
	vmov	r7, s4
	eor	r1, r1, r7
	eor	r1, r1, r2
	vmov	s15, r2
	vmov	s16, r1
	eor	r10, r10, fp
	uxth	r1, r7
	vmov	r2, s3
	eor	r1, r1, r2
	eor	r1, r3, r1
	vmov	s17, r1
	eor	r10, r10, r1
	ldr	r1, [r4, #20]
	vmov	s19, r0
	eor	r10, r10, r1
	str	r10, [r4, #20]
	eor	r10, r10, r7
	vmov	r1, s2
	str	r10, [r4, #84]
	eor	r10, r1, r6
	vmov	s18, r10
	eor	r10, r0, fp
	uxth	r0, lr
	vmov	s20, r6
	eor	r5, r5, r0
	vmov	r6, s9
	eor	r5, r5, r6
	vmov	s21, r5
	uxth	r5, r2
	eor	r0, r0, r3
	vmov	s22, r3
	vmov	r3, s8
	vmov	s23, r5
	eor	r5, r3, r8
	eor	r5, r5, r2
	eor	r5, r5, r9
	eor	r5, r5, lr
	uxth	lr, r9
	eor	r9, ip, r7
	eor	r5, r5, r9
	vmov	s24, r9
	eor	r7, r1, r9
	vmov	r9, s1
	uxth	r1, r9
	eor	r1, r1, r3
	eor	r1, r1, r7
	vmov	r3, s5
	eor	r7, r3, r7
	eor	fp, fp, r7
	vmov	s8, r1
	vmov	r1, s7
	eor	fp, r9, fp
	vmov	s7, fp
	eor	r1, r1, r7
	vmov	r3, s13
	ldr	fp, [r4, #12]
	eor	r1, r1, r3
	eor	r1, r1, fp
	str	r1, [r4, #12]
	eor	r1, r1, ip
	str	r1, [r4, #76]
	ldr	r1, [r4, #0]
	vmov	fp, s20
	eor	r5, r5, r1
	str	r5, [r4, #0]
	eor	r5, r5, r9
	str	r5, [r4, #64]
	eor	r9, r9, r2
	ldr	r5, [r4, #24]
	eor	r7, r9, r7
	vmov	r1, s14
	eor	r1, r1, r7
	eor	r1, r1, r5
	vmov	r5, s12
	str	r1, [r4, #24]
	eor	r1, r1, r5
	str	r1, [r4, #88]
	eor	r1, r9, r10
	eor	r10, fp, r10
	eor	r0, r0, r10
	eor	r0, r0, r7
	ldr	ip, [r4, #48]
	vmov	r7, s19
	eor	r9, r7, r9
	eor	r0, r0, ip
	eor	r6, r6, r9
	vmov	s1, r10
	eor	r6, r6, r3
	eor	fp, r5, fp
	vmov	r7, s0
	vmov	ip, s16
	eor	ip, ip, fp
	eor	ip, ip, r9
	str	r0, [r4, #48]
	vmov	r10, s15
	eor	r0, r0, r10
	str	r0, [r4, #112]
	ldr	r0, [r4, #28]
	eor	r5, r5, r7
	eor	ip, ip, r0
	str	ip, [r4, #28]
	ldr	r0, [r4, #8]
	eor	ip, ip, r8
	eor	r6, r6, r0
	str	ip, [r4, #92]
	str	r6, [r4, #8]
	vmov	r0, s6
	eor	r6, r6, r0
	str	r6, [r4, #72]
	ldr	r6, [r4, #40]
	vmov	r3, s7
	eor	fp, lr, fp
	eor	fp, fp, r3
	eor	fp, fp, r6
	str	fp, [r4, #40]
	eor	fp, fp, r7
	uxth	r7, r7
	eor	r7, r7, lr
	eor	r7, r7, r0
	vmov	r0, s4
	eor	r7, r7, r0
	vmov	r0, s2
	eor	r7, r7, r0
	eor	r7, r7, r5
	str	fp, [r4, #104]
	eor	r7, r7, r1
	ldr	r6, [r4, #44]
	vmov	r9, s24
	eor	r7, r7, r6
	ldr	r6, [r4, #108]
	str	r7, [r4, #44]
	eor	r7, r7, r6
	str	r7, [r4, #108]
	uxth	r6, r0
	vmov	r7, s23
	eor	r7, r7, r6
	eor	r7, r7, r10
	eor	r7, r7, r9
	vmov	r9, s22
	vmov	r10, s11
	uxth	fp, r10
	vmov	ip, s10
	eor	ip, ip, fp
	eor	ip, ip, r8
	eor	ip, ip, r5
	eor	ip, ip, r3
	eor	r6, r6, r9
	vmov	r8, s5
	eor	fp, fp, r2
	eor	fp, fp, r8
	vmov	lr, s1
	eor	fp, fp, lr
	eor	lr, r5, lr
	vmov	r3, s8
	eor	r5, r10, r5
	eor	r3, r3, lr
	eor	r6, r6, lr
	ldr	lr, [r4, #56]
	eor	r7, r7, r5
	eor	fp, fp, lr
	str	fp, [r4, #56]
	ldr	lr, [r4, #32]
	eor	fp, fp, r9
	eor	r6, r6, lr
	str	r6, [r4, #32]
	eor	r6, r6, r2
	vmov	r2, s21
	eor	r2, r2, r5
	eor	r2, r2, r1
	vmov	r1, s18
	str	r6, [r4, #96]
	eor	r1, r1, r5
	vmov	r6, s17
	ldr	r5, [r4, #4]
	eor	r1, r1, r6
	eor	r3, r3, r5
	str	r3, [r4, #4]
	ldr	r5, [r4, #16]
	eor	r3, r3, r8
	eor	r1, r1, r5
	ldr	r5, [r4, #60]
	str	fp, [r4, #120]
	eor	ip, ip, r5
	str	ip, [r4, #60]
	ldr	r5, [r4, #36]
	eor	ip, ip, r10
	eor	r7, r7, r5
	str	r7, [r4, #36]
	eor	r7, r7, r0
	str	r1, [r4, #16]
	vmov	r5, s19
	eor	r1, r1, r5
	str	r1, [r4, #80]
	ldr	r1, [r4, #52]
	str	r3, [r4, #68]
	eor	r2, r2, r1
	str	r2, [r4, #52]
	ldr	r0, [r4, #116]
	str	r7, [r4, #100]
	eor	r2, r2, r0
	str	ip, [r4, #124]
	str	r2, [r4, #116]
	add	r4, r4, #128
	ldr	r9, [r4, #88]
	ldr	r7, [r4, #92]
	ldr	r1, [r4, #112]
	ldr	r2, [r4, #116]
	ldr	r3, [r4, #120]
	ldr	r5, [r4, #124]
	ldr	fp, [r4, #100]
	vmov	s2, r1
	vmov	s1, r7
	ldr	r6, [r4, #64]
	ldr	lr, [r4, #68]
	ldr	r10, [r4, #72]
	ldr	ip, [r4, #76]
	vmov	s0, r6
	ldr	r6, [r4, #80]
	ldr	r8, [r4, #84]
	vmov	s8, r2
	vmov	s3, lr
	vmov	s21, r3
	vmov	s18, r9
	ldr	r1, [r4, #104]
	ldr	r0, [r4, #108]
	ldr	r7, [r4, #96]
	vmov	s17, r0
	vmov	s15, r1
	vmov	s10, r5
	vmov	s12, ip
	vmov	s14, fp
	vmov	s6, r7
	uxth	lr, r1
	vmov	s4, lr
	uxth	lr, r2
	vmov	s5, lr
	uxth	lr, r7
	uxth	r7, fp
	eor	lr, lr, r7
	eor	r7, r7, r10
	eor	lr, lr, r0
	eor	lr, lr, r8
	eor	lr, lr, ip
	eor	lr, lr, r5
	eor	r7, r7, r6
	vmov	s7, r7
	uxth	r7, r9
	eor	r7, r7, r2
	uxth	r2, r3
	vmov	s9, r2
	vmov	r2, s3
	uxth	r5, r2
	vmov	s11, r5
	vmov	r5, s2
	uxth	r2, ip
	eor	ip, r9, r5
	eor	r7, r7, ip
	eor	lr, lr, ip
	eor	ip, r1, ip
	vmov	s13, r7
	ldr	r7, [r4, #36]
	uxth	r1, r10
	eor	lr, lr, r7
	eor	r1, r1, r3
	vmov	r7, s1
	str	lr, [r4, #36]
	eor	lr, lr, fp
	vmov	s19, ip
	vmov	fp, s6
	str	lr, [r4, #100]
	eor	lr, r6, r7
	vmov	s16, r1
	uxth	r1, r5
	eor	lr, lr, fp
	uxth	r5, r0
	eor	r1, r1, r7
	eor	r1, r1, r0
	vmov	r7, s4
	vmov	s4, r1
	eor	r7, r7, r5
	eor	r7, r7, r8
	vmov	r1, s10
	eor	r0, r9, r1
	uxth	r9, r6
	ldr	r1, [r4, #8]
	eor	r7, r7, ip
	eor	r2, r2, r0
	eor	lr, lr, r2
	eor	lr, lr, r1
	str	lr, [r4, #8]
	uxth	r1, r8
	eor	lr, lr, r10
	str	lr, [r4, #72]
	eor	lr, r3, ip
	vmov	ip, s15
	eor	r9, r9, r1
	eor	r9, r9, fp
	eor	r10, r10, fp
	eor	r1, r1, ip
	eor	r1, r1, r3
	vmov	ip, s12
	vmov	r3, s14
	eor	r9, r9, ip
	vmov	s20, r9
	vmov	r9, s8
	eor	r1, r1, r9
	eor	r1, r1, r3
	eor	r1, r1, r10
	eor	r1, r1, r0
	eor	r3, r8, r3
	vmov	r0, s16
	eor	r0, r0, r3
	eor	r0, r0, r2
	ldr	r2, [r4, #16]
	eor	r1, r1, r2
	ldr	r2, [r4, #12]
	str	r1, [r4, #16]
	eor	r1, r1, r6
	eor	r0, r0, r2
	str	r0, [r4, #12]
	str	r1, [r4, #80]
	eor	r0, r0, ip
	str	r0, [r4, #76]
	vmov	r0, s0
	eor	r1, r0, r10
	vmov	r2, s5
	eor	r5, r5, r1
	eor	r1, r6, r1
	vmov	s5, r1
	eor	r2, r2, r1
	eor	r7, r7, r1
	ldr	r1, [r4, #44]
	eor	r7, r7, r1
	vmov	r1, s17
	str	r7, [r4, #44]
	eor	r7, r7, r1
	str	r7, [r4, #108]
	vmov	r7, s4
	vmov	s4, r2
	eor	r7, r7, r2
	eor	r7, r7, lr
	ldr	r2, [r4, #52]
	eor	r7, r7, r2
	vmov	r2, s1
	str	r7, [r4, #52]
	eor	r7, r7, r9
	eor	r9, r2, r9
	str	r7, [r4, #116]
	vmov	r7, s7
	eor	r7, r7, r9
	eor	r1, r1, r9
	eor	r7, r7, lr
	vmov	r2, s21
	ldr	lr, [r4, #32]
	eor	r7, r7, lr
	str	r7, [r4, #32]
	eor	r7, r7, fp
	vmov	lr, s19
	str	r7, [r4, #96]
	vmov	r7, s11
	eor	lr, r1, lr
	eor	fp, r7, fp
	eor	fp, fp, r8
	eor	fp, fp, r1
	ldr	r8, [r4, #0]
	eor	r1, r2, r1
	eor	fp, fp, r8
	vmov	r8, s18
	str	fp, [r4, #0]
	eor	r9, r8, r9
	eor	fp, fp, r0
	str	fp, [r4, #64]
	vmov	fp, s10
	uxth	r8, fp
	vmov	fp, s9
	eor	fp, fp, r8
	eor	r8, r8, r6
	eor	fp, fp, r0
	uxth	r0, r0
	eor	fp, fp, lr
	eor	r0, r0, r7
	eor	r0, r0, r6
	ldr	r6, [r4, #56]
	eor	r0, r0, r3
	vmov	s6, fp
	vmov	fp, s3
	eor	r8, r8, fp
	eor	r0, r0, lr
	eor	r8, r8, r10
	eor	r3, fp, r3
	eor	ip, ip, r3
	eor	r8, r8, r1
	eor	r5, r5, ip
	eor	r5, r5, lr
	eor	r8, r8, r6
	vmov	r6, s4
	str	r8, [r4, #56]
	eor	r8, r8, r2
	ldr	r2, [r4, #4]
	vmov	r3, s10
	eor	r0, r0, r2
	vmov	r2, s2
	str	r8, [r4, #120]
	eor	r9, r9, ip
	str	r0, [r4, #4]
	eor	ip, r3, ip
	eor	r0, r0, fp
	eor	r1, r2, r1
	str	r0, [r4, #68]
	vmov	r0, s6
	eor	r0, r0, ip
	eor	ip, ip, r6
	vmov	r6, s20
	eor	r6, r6, r1
	eor	ip, ip, r1
	ldr	r1, [r4, #60]
	eor	r0, r0, r1
	ldr	r1, [r4, #20]
	str	r0, [r4, #60]
	eor	r0, r0, r3
	eor	r6, r6, r1
	ldr	r1, [r4, #40]
	str	r0, [r4, #124]
	eor	r5, r5, r1
	str	r5, [r4, #40]
	str	r6, [r4, #20]
	vmov	r0, s15
	eor	r5, r5, r0
	ldr	r0, [r4, #84]
	ldr	r1, [r4, #48]
	eor	r6, r6, r0
	str	r5, [r4, #104]
	vmov	r0, s1
	eor	ip, ip, r1
	str	ip, [r4, #48]
	uxth	r1, r0
	str	r6, [r4, #84]
	eor	ip, ip, r2
	vmov	r2, s5
	str	ip, [r4, #112]
	eor	r1, r1, r2
	vmov	r2, s13
	eor	r2, r2, r1
	eor	r9, r9, r1
	ldr	r1, [r4, #28]
	eor	r2, r2, r1
	str	r2, [r4, #28]
	eor	r2, r2, r0
	ldr	r0, [r4, #24]
	str	r2, [r4, #92]
	eor	r9, r9, r0
	str	r9, [r4, #24]
	vmov	r0, s18
	eor	r9, r9, r0
	str	r9, [r4, #88]
	add	r4, r4, #128
	ldr	r9, [r4, #64]
	ldr	r10, [r4, #68]
	ldr	r2, [r4, #72]
	ldr	r8, [r4, #76]
	ldr	r1, [r4, #80]
	ldr	r3, [r4, #84]
	ldr	r5, [r4, #88]
	ldr	ip, [r4, #92]
	ldr	r7, [r4, #96]
	ldr	fp, [r4, #100]
	ldr	r6, [r4, #104]
	ldr	lr, [r4, #112]
	ldr	r0, [r4, #116]
	vmov	s0, r6
	ldr	r6, [r4, #108]
	vmov	s1, fp
	vmov	s2, lr
	uxth	lr, r0
	eor	lr, lr, r6
	vmov	s3, lr
	eor	lr, r2, r3
	vmov	s4, r2
	uxth	fp, ip
	uxth	r2, r8
	vmov	s5, r8
	eor	r8, r2, r10
	eor	r8, r8, r3
	vmov	s7, r10
	eor	r8, r8, r1
	vmov	s6, r1
	uxth	r1, r5
	eor	r1, r1, fp
	eor	fp, fp, r7
	eor	r1, r1, r9
	eor	fp, fp, r0
	eor	r1, r1, ip
	vmov	r10, s2
	vmov	s8, fp
	eor	r1, r1, r10
	vmov	s9, r1
	eor	fp, r6, r10
	vmov	s10, r6
	eor	r6, r0, lr
	vmov	s12, r6
	vmov	s11, lr
	uxth	lr, r9
	eor	r1, r5, r7
	vmov	r6, s1
	vmov	s13, lr
	eor	lr, r9, r6
	vmov	s14, lr
	uxth	lr, r6
	eor	lr, lr, r6
	vmov	r6, s4
	vmov	s15, r9
	uxth	r9, r6
	eor	r9, r9, r2
	uxth	r2, r7
	eor	r2, r2, r3
	vmov	s16, r2
	vmov	s17, r9
	ldr	r9, [r4, #124]
	uxth	r2, r10
	eor	r2, r2, r1
	vmov	s18, r3
	eor	r8, r8, r9
	eor	r8, r8, r1
	ldr	r3, [r4, #8]
	vmov	s20, lr
	eor	r8, r8, r3
	str	r8, [r4, #8]
	vmov	r3, s5
	eor	r1, r3, r1
	eor	r8, r8, r6
	str	r8, [r4, #72]
	vmov	r8, s7
	eor	r10, r8, ip
	vmov	s19, r10
	eor	r10, r5, r0
	eor	r10, r10, r9
	eor	r10, r10, fp
	eor	r10, r10, lr
	vmov	s21, r5
	vmov	r5, s13
	uxth	lr, r8
	eor	r5, r5, lr
	vmov	s13, r0
	vmov	r3, s10
	eor	lr, lr, r8
	eor	lr, lr, r3
	vmov	r0, s0
	vmov	s22, r2
	uxth	r2, r0
	vmov	s23, r2
	vmov	r2, s12
	eor	r0, r1, r2
	vmov	r2, s9
	eor	r2, r2, r0
	eor	lr, lr, r0
	ldr	r0, [r4, #28]
	eor	r1, fp, r1
	eor	r2, r2, r0
	str	r2, [r4, #28]
	eor	r2, r2, ip
	vmov	r0, s6
	str	r2, [r4, #92]
	ldr	r2, [r4, #0]
	eor	ip, r0, ip
	eor	lr, lr, r2
	vmov	r2, s15
	str	lr, [r4, #0]
	eor	lr, lr, r2
	eor	r2, r6, ip
	str	lr, [r4, #64]
	uxth	lr, r0
	eor	r10, r10, r2
	ldr	r0, [r4, #32]
	vmov	s4, r9
	eor	r10, r10, r0
	str	r10, [r4, #32]
	eor	r10, r10, r7
	str	r10, [r4, #96]
	uxth	r10, r9
	eor	r0, r8, ip
	eor	r6, r10, r6
	eor	r5, r5, r0
	eor	r5, r5, fp
	eor	r6, r6, r7
	eor	r6, r6, r3
	vmov	fp, s0
	eor	r6, r6, fp
	vmov	s9, r10
	ldr	r3, [r4, #56]
	eor	r6, r6, r0
	eor	r6, r6, r3
	vmov	r3, s14
	eor	r9, fp, r3
	vmov	r10, s12
	eor	r10, r9, r10
	str	r6, [r4, #56]
	eor	r3, r3, r0
	eor	r5, r5, r10
	vmov	s12, r10
	ldr	r10, [r4, #4]
	eor	r5, r5, r10
	str	r5, [r4, #4]
	eor	r5, r5, r8
	str	r5, [r4, #68]
	vmov	r5, s22
	eor	r10, fp, r1
	vmov	r8, s3
	eor	r5, r5, r9
	eor	r5, r5, r8
	eor	r5, r5, r2
	ldr	r2, [r4, #52]
	vmov	s3, r10
	eor	r5, r5, r2
	vmov	r2, s13
	str	r5, [r4, #52]
	eor	r5, r5, r2
	str	r5, [r4, #116]
	vmov	r5, s11
	vmov	fp, s5
	eor	r8, r5, r8
	eor	r5, fp, r3
	vmov	r10, s8
	eor	r8, r8, r5
	eor	r10, r10, r5
	ldr	r5, [r4, #24]
	eor	r10, r10, r5
	vmov	r5, s21
	str	r10, [r4, #24]
	eor	r10, r10, r5
	str	r10, [r4, #88]
	ldr	r10, [r4, #48]
	eor	r8, r8, r10
	str	r8, [r4, #48]
	vmov	r10, s2
	eor	r8, r8, r10
	str	r8, [r4, #112]
	vmov	r8, s18
	uxth	r10, r8
	eor	r7, r10, r7
	eor	lr, lr, r10
	eor	lr, lr, r2
	ldr	r2, [r4, #120]
	eor	r7, r7, ip
	eor	lr, lr, r2
	eor	lr, lr, r0
	eor	lr, lr, r1
	ldr	r0, [r4, #20]
	eor	r6, r6, r2
	eor	lr, lr, r0
	str	lr, [r4, #20]
	eor	lr, lr, r8
	str	r6, [r4, #120]
	vmov	r1, s9
	uxth	r0, r2
	eor	r0, r0, r1
	eor	r0, r0, fp
	eor	r0, r0, r8
	vmov	r1, s4
	eor	r0, r0, r5
	eor	r0, r0, r9
	str	lr, [r4, #84]
	eor	r2, r1, r2
	vmov	r6, s17
	eor	r6, r6, r2
	eor	r6, r6, r3
	ldr	r3, [r4, #12]
	vmov	r8, s12
	eor	r6, r6, r3
	str	r6, [r4, #12]
	vmov	r3, s16
	eor	r3, r3, r2
	eor	r2, r2, r8
	eor	r6, r6, fp
	vmov	r8, s19
	str	r6, [r4, #76]
	vmov	r6, s3
	eor	r0, r0, r8
	eor	r3, r3, r6
	vmov	r9, s20
	eor	r3, r3, r9
	ldr	r9, [r4, #36]
	eor	r7, r7, r2
	eor	r3, r3, r9
	ldr	r9, [r4, #16]
	str	r3, [r4, #36]
	eor	r7, r7, r9
	ldr	r9, [r4, #60]
	str	r7, [r4, #16]
	eor	r0, r0, r9
	str	r0, [r4, #60]
	eor	r0, r0, r1
	str	r0, [r4, #124]
	vmov	r0, s6
	eor	r7, r7, r0
	str	r7, [r4, #80]
	vmov	r7, s1
	eor	r3, r3, r7
	str	r3, [r4, #100]
	vmov	r3, s10
	uxth	r7, r3
	vmov	r9, s23
	eor	r9, r9, r7
	eor	r9, r9, r5
	eor	r9, r9, r0
	vmov	r0, s15
	eor	r7, r7, r0
	eor	r9, r9, r2
	eor	r7, r7, r1
	vmov	r0, s11
	eor	r7, r7, r0
	eor	r7, r7, r8
	ldr	r0, [r4, #44]
	eor	r7, r7, r6
	eor	r9, r9, r0
	str	r9, [r4, #44]
	eor	r9, r9, r3
	ldr	r0, [r4, #40]
	str	r9, [r4, #108]
	eor	r7, r7, r0
	str	r7, [r4, #40]
	vmov	r0, s0
	eor	r7, r7, r0
	str	r7, [r4, #104]
	add	r4, r4, #128
	ldr	r1, [r4, #64]
	ldr	r2, [r4, #68]
	ldr	r3, [r4, #72]
	ldr	r5, [r4, #76]
	ldr	r6, [r4, #80]
	ldr	r7, [r4, #84]
	ldr	r8, [r4, #88]
	ldr	r9, [r4, #92]
	ldr	r10, [r4, #96]
	ldr	fp, [r4, #100]
	ldr	ip, [r4, #104]
	ldr	lr, [r4, #108]
	ldr	r0, [r4, #112]
	vmov	s0, ip
	vmov	s3, r8
	vmov	s1, r7
	ldr	r7, [r4, #120]
	ldr	ip, [r4, #116]
	vmov	s2, r7
	ldr	r7, [r4, #124]
	uxth	r8, fp
	eor	r8, r8, r7
	vmov	s4, r8
	vmov	s7, r2
	uxth	r2, r7
	eor	r8, r3, r6
	vmov	s6, r3
	eor	r3, r1, r7
	vmov	s5, r6
	uxth	r7, ip
	vmov	s8, r7
	eor	r7, r2, r10
	eor	r7, r7, r8
	eor	r6, ip, r8
	vmov	s9, r2
	vmov	s10, r7
	eor	r8, r3, r8
	uxth	r7, r10
	eor	r7, r7, r10
	eor	r7, r7, fp
	uxth	r2, lr
	vmov	s11, r8
	eor	r8, r2, r5
	eor	r7, r7, r0
	vmov	s12, r3
	eor	r8, r8, r3
	uxth	r3, r9
	eor	r3, r3, r1
	vmov	s13, r1
	eor	r1, r9, fp
	vmov	s14, r1
	eor	r6, r6, r1
	vmov	s15, r9
	vmov	r1, s7
	eor	r9, r1, lr
	vmov	s16, lr
	vmov	s17, r9
	vmov	lr, s3
	eor	r9, lr, r0
	vmov	s18, r9
	eor	r6, r6, r9
	vmov	r9, s4
	eor	r6, r6, r9
	ldr	r9, [r4, #32]
	vmov	s23, r10
	eor	r6, r6, r9
	eor	r9, r10, ip
	str	r6, [r4, #32]
	eor	r3, r9, r3
	eor	r6, r6, r10
	str	r6, [r4, #96]
	vmov	r6, s1
	vmov	s19, r9
	eor	r9, r6, fp
	vmov	s20, r9
	eor	r9, r6, lr
	eor	r7, r7, r9
	uxth	fp, r5
	vmov	s21, r7
	vmov	r6, s6
	eor	r7, r6, r9
	vmov	s22, r7
	eor	r8, r8, r7
	vmov	r7, s0
	uxth	r10, r7
	eor	r10, r10, r2
	eor	r10, r10, ip
	eor	r10, r10, r9
	eor	r9, r1, r9
	vmov	r2, s17
	eor	r1, r0, r2
	uxth	r2, lr
	eor	r2, r2, r6
	eor	r2, r2, r5
	vmov	s24, r5
	vmov	r5, s18
	eor	r2, r2, r5
	eor	r2, r2, r3
	ldr	r5, [r4, #28]
	vmov	s25, r3
	eor	r2, r2, r5
	vmov	r5, s15
	str	r2, [r4, #28]
	eor	r2, r2, r5
	eor	r5, r5, r1
	str	r2, [r4, #92]
	ldr	r2, [r4, #40]
	eor	r8, r8, r5
	eor	r8, r8, r2
	vmov	r2, s5
	str	r8, [r4, #40]
	eor	r8, r8, r7
	eor	r1, r2, r1
	str	r8, [r4, #104]
	uxth	r8, r2
	vmov	s18, r1
	vmov	s15, r8
	uxth	r8, r6
	eor	r8, r8, fp
	vmov	r1, s23
	eor	r8, r8, r2
	vmov	r2, s2
	eor	r8, r8, r2
	eor	fp, fp, r1
	vmov	r3, s11
	eor	fp, fp, r3
	vmov	s26, r9
	eor	fp, fp, r9
	ldr	r9, [r4, #8]
	eor	fp, fp, r9
	str	fp, [r4, #8]
	eor	fp, fp, r6
	eor	r6, r7, r2
	vmov	r9, s10
	eor	r9, r9, r6
	str	fp, [r4, #72]
	eor	r9, r9, r5
	ldr	r5, [r4, #56]
	eor	r7, ip, r7
	eor	r9, r9, r5
	str	r9, [r4, #56]
	eor	r9, r9, r2
	str	r9, [r4, #120]
	vmov	r5, s20
	eor	r6, r3, r6
	eor	r5, r5, r6
	vmov	r9, s16
	eor	r6, r9, r6
	vmov	s0, r5
	ldr	fp, [r4, #44]
	eor	r10, r10, r6
	eor	r10, r10, fp
	str	r10, [r4, #44]
	eor	r10, r10, r9
	str	r10, [r4, #108]
	vmov	r9, s13
	uxth	r10, r9
	uxth	fp, r0
	vmov	r5, s8
	eor	fp, fp, r5
	eor	fp, fp, lr
	eor	fp, fp, r1
	vmov	r1, s14
	eor	fp, fp, r1
	eor	fp, fp, r6
	ldr	r6, [r4, #52]
	eor	fp, fp, r6
	str	fp, [r4, #52]
	eor	fp, fp, ip
	vmov	r6, s17
	str	fp, [r4, #116]
	eor	r5, r5, r6
	eor	r5, r5, r3
	vmov	r3, s24
	eor	r1, r3, r1
	vmov	fp, s12
	eor	fp, fp, r1
	ldr	ip, [r4, #12]
	eor	r8, r8, fp
	eor	r8, r8, ip
	str	r8, [r4, #12]
	eor	r8, r8, r3
	eor	r3, r3, r2
	str	r8, [r4, #76]
	vmov	r8, s9
	uxth	r2, r2
	eor	r2, r2, r8
	eor	r2, r2, fp
	eor	r2, r2, r7
	vmov	r8, s26
	eor	r2, r2, r8
	vmov	r8, s21
	eor	r8, r8, r3
	vmov	fp, s4
	eor	r8, r8, fp
	ldr	fp, [r4, #36]
	eor	r8, r8, fp
	ldr	fp, [r4, #60]
	str	r8, [r4, #36]
	eor	r2, r2, fp
	ldr	fp, [r4, #100]
	str	r2, [r4, #60]
	eor	r8, r8, fp
	str	r8, [r4, #100]
	ldr	r8, [r4, #124]
	ldr	fp, [r4, #48]
	eor	r2, r2, r8
	str	r2, [r4, #124]
	vmov	r2, s1
	eor	r8, r2, r1
	eor	r5, r5, r8
	eor	r5, r5, fp
	str	r5, [r4, #48]
	eor	r5, r5, r0
	vmov	r0, s7
	str	r5, [r4, #112]
	eor	r5, r0, lr
	eor	r5, r5, r1
	vmov	r1, s25
	eor	r5, r5, r1
	ldr	r1, [r4, #24]
	eor	r5, r5, r1
	str	r5, [r4, #24]
	eor	r5, r5, lr
	str	r5, [r4, #88]
	uxth	r1, r0
	eor	r10, r10, r1
	eor	r1, r1, r6
	eor	r10, r10, r9
	vmov	r6, s19
	eor	r10, r10, r8
	eor	r10, r10, r7
	vmov	r5, s18
	eor	r10, r10, r5
	vmov	r7, s22
	eor	r1, r1, r6
	eor	r1, r1, r7
	ldr	r7, [r4, #4]
	eor	r10, r10, r7
	str	r10, [r4, #4]
	eor	r10, r10, r0
	ldr	r0, [r4, #0]
	str	r10, [r4, #68]
	eor	r1, r1, r0
	str	r1, [r4, #0]
	eor	r1, r1, r9
	uxth	r0, r2
	eor	r0, r0, r6
	str	r1, [r4, #64]
	vmov	r1, s0
	vmov	r6, s15
	eor	r6, r6, r0
	eor	r1, r1, r0
	eor	r6, r6, r3
	eor	r6, r6, r5
	ldr	r0, [r4, #20]
	eor	r6, r6, r0
	ldr	r0, [r4, #16]
	str	r6, [r4, #20]
	eor	r1, r1, r0
	eor	r6, r6, r2
	str	r1, [r4, #16]
	vmov	r0, s5
	eor	r1, r1, r0
	str	r6, [r4, #84]
	str	r1, [r4, #80]
	add	r4, r4, #128
	ldr	r0, [r4, #64]
	ldr	r1, [r4, #68]
	ldr	r2, [r4, #72]
	ldr	r3, [r4, #76]
	ldr	r5, [r4, #80]
	ldr	r6, [r4, #84]
	ldr	r7, [r4, #88]
	ldr	r8, [r4, #92]
	ldr	r9, [r4, #96]
	ldr	r10, [r4, #100]
	ldr	fp, [r4, #104]
	ldr	ip, [r4, #108]
	ldr	lr, [r4, #112]
	vmov	s0, r2
	ldr	r2, [r4, #116]
	vmov	s2, lr
	vmov	s3, r0
	vmov	s1, r8
	ldr	lr, [r4, #124]
	ldr	r8, [r4, #120]
	uxth	r0, r5
	vmov	s4, r0
	vmov	s5, lr
	uxth	r0, lr
	uxth	lr, r7
	vmov	s6, lr
	uxth	lr, r3
	eor	lr, lr, r5
	vmov	s7, lr
	uxth	lr, r10
	eor	lr, lr, r7
	vmov	s8, lr
	uxth	lr, r8
	eor	lr, lr, r0
	eor	lr, lr, r6
	eor	r0, r0, r9
	eor	lr, lr, r7
	eor	r0, r0, ip
	eor	r0, r0, fp
	eor	lr, lr, r2
	vmov	s9, lr
	eor	r0, r0, r1
	vmov	s11, r0
	vmov	s12, r3
	vmov	s10, r7
	vmov	lr, s3
	vmov	r3, s2
	vmov	r0, s1
	vmov	s13, r5
	eor	r5, r0, r3
	uxth	r7, lr
	uxth	r0, fp
	vmov	s14, fp
	uxth	fp, ip
	eor	r0, r0, fp
	eor	r0, r0, lr
	vmov	lr, s0
	eor	r0, r0, r6
	vmov	s15, r0
	uxth	r0, r1
	eor	r7, r7, r0
	vmov	s17, r0
	eor	fp, fp, lr
	vmov	s16, r10
	eor	r7, r7, r10
	vmov	r0, s4
	uxth	r10, r6
	eor	r0, r0, r10
	eor	r0, r0, r9
	eor	r0, r0, r8
	vmov	s4, r10
	vmov	r10, s13
	eor	r0, r0, r5
	vmov	s18, r5
	eor	r5, r10, r2
	vmov	r10, s12
	vmov	s19, r8
	eor	r8, r1, r10
	eor	r7, r7, r5
	eor	r0, r0, r8
	vmov	s20, r8
	eor	r8, lr, r5
	uxth	lr, r9
	eor	lr, lr, r3
	eor	r3, r6, ip
	eor	lr, lr, r10
	vmov	s21, ip
	eor	ip, r2, r3
	vmov	s22, r2
	vmov	s23, lr
	eor	r0, r0, ip
	ldr	r2, [r4, #20]
	eor	fp, fp, r3
	eor	r0, r0, r2
	str	r0, [r4, #20]
	eor	r0, r0, r6
	str	r0, [r4, #84]
	vmov	r0, s1
	eor	r7, r7, r3
	vmov	s24, r3
	eor	r2, r0, r8
	vmov	lr, s11
	vmov	s11, r2
	eor	lr, lr, r2
	ldr	r2, [r4, #56]
	vmov	r3, s18
	eor	lr, lr, r2
	vmov	r2, s19
	str	lr, [r4, #56]
	eor	lr, lr, r2
	str	lr, [r4, #120]
	vmov	lr, s14
	eor	r2, lr, r3
	eor	r7, r7, r2
	ldr	lr, [r4, #4]
	eor	r7, r7, lr
	str	r7, [r4, #4]
	eor	r7, r7, r1
	str	r7, [r4, #68]
	uxth	r1, r0
	vmov	r7, s6
	eor	r7, r7, r1
	eor	r1, r1, r6
	eor	r1, r1, r0
	eor	r1, r1, r9
	eor	r1, r1, r5
	vmov	r5, s3
	eor	r7, r7, r5
	eor	r7, r7, r10
	eor	r7, r7, r3
	vmov	r3, s5
	eor	lr, r3, r8
	vmov	r10, s8
	eor	lr, lr, r2
	eor	lr, lr, r10
	ldr	r10, [r4, #32]
	eor	lr, lr, r10
	str	lr, [r4, #32]
	eor	lr, lr, r9
	str	lr, [r4, #96]
	vmov	r10, s10
	eor	r9, r10, r9
	eor	r8, r9, r8
	eor	r7, r7, r8
	ldr	lr, [r4, #28]
	eor	r7, r7, lr
	vmov	lr, s17
	eor	lr, lr, r9
	eor	r9, r3, r9
	str	r7, [r4, #28]
	eor	lr, lr, ip
	ldr	ip, [r4, #0]
	eor	r7, r7, r0
	eor	lr, lr, ip
	str	lr, [r4, #0]
	str	r7, [r4, #92]
	eor	lr, lr, r5
	str	lr, [r4, #64]
	vmov	r7, s16
	eor	r5, r5, r7
	vmov	ip, s4
	eor	fp, fp, r9
	eor	r6, r6, r9
	vmov	r9, s20
	eor	r9, r5, r9
	vmov	lr, s7
	eor	ip, ip, r5
	vmov	s3, r5
	eor	r6, r6, lr
	ldr	r5, [r4, #24]
	eor	r1, r1, r9
	eor	r1, r1, r5
	str	r1, [r4, #24]
	eor	r1, r1, r10
	ldr	r5, [r4, #8]
	ldr	r10, [r4, #12]
	eor	r6, r6, r5
	str	r1, [r4, #88]
	str	r6, [r4, #8]
	vmov	r5, s0
	eor	r6, r6, r5
	uxth	r5, r5
	eor	r5, r5, r0
	str	r6, [r4, #72]
	eor	r0, r2, r9
	vmov	r1, s9
	eor	r1, r1, r0
	eor	fp, fp, r0
	ldr	r0, [r4, #40]
	eor	r5, r5, r7
	eor	fp, fp, r0
	ldr	r0, [r4, #60]
	str	fp, [r4, #40]
	eor	r1, r1, r0
	str	r1, [r4, #60]
	vmov	r0, s14
	eor	fp, fp, r0
	eor	r1, r1, r3
	str	r1, [r4, #124]
	vmov	r1, s19
	eor	r3, r3, r1
	vmov	r6, s24
	eor	r5, r5, r3
	eor	r6, r6, r3
	eor	r5, r5, lr
	eor	r5, r5, r10
	eor	r3, r3, r8
	eor	r0, r0, r3
	vmov	r3, s15
	str	fp, [r4, #104]
	str	r5, [r4, #12]
	eor	r3, r3, r0
	eor	ip, ip, r0
	ldr	r0, [r4, #44]
	eor	r3, r3, r0
	ldr	r0, [r4, #16]
	str	r3, [r4, #44]
	eor	ip, ip, r0
	vmov	r0, s12
	eor	r5, r5, r0
	str	r5, [r4, #76]
	str	ip, [r4, #16]
	vmov	r0, s13
	eor	ip, ip, r0
	vmov	r0, s23
	vmov	r5, s8
	eor	r0, r0, r6
	eor	r0, r0, r5
	ldr	r5, [r4, #36]
	str	ip, [r4, #80]
	eor	r0, r0, r5
	str	r0, [r4, #36]
	eor	r0, r0, r7
	vmov	r5, s21
	eor	r3, r3, r5
	str	r0, [r4, #100]
	vmov	r0, s22
	str	r3, [r4, #108]
	uxth	r3, r0
	eor	r9, r3, r9
	eor	r9, r9, r6
	vmov	r6, s11
	eor	r9, r9, r6
	ldr	r6, [r4, #48]
	eor	r9, r9, r6
	vmov	r6, s2
	str	r9, [r4, #48]
	eor	r9, r9, r6
	uxth	r6, r6
	eor	r6, r6, r3
	eor	r6, r6, r5
	eor	r6, r6, r1
	vmov	r1, s3
	eor	r6, r6, r1
	eor	r6, r6, r2
	str	r9, [r4, #112]
	eor	r6, r6, r8
	ldr	r1, [r4, #52]
	eor	r6, r6, r1
	str	r6, [r4, #52]
	eor	r6, r6, r0
	str	r6, [r4, #116]
	add	r4, r4, #128
	ldr	r0, [r4, #64]
	ldr	r1, [r4, #68]
	ldr	fp, [r4, #72]
	ldr	r9, [r4, #76]
	ldr	r8, [r4, #80]
	ldr	lr, [r4, #84]
	ldr	r6, [r4, #88]
	ldr	r7, [r4, #92]
	ldr	r3, [r4, #96]
	ldr	r5, [r4, #100]
	ldr	r2, [r4, #104]
	ldr	ip, [r4, #108]
	ldr	r10, [r4, #112]
	vmov	s1, ip
	vmov	s0, r6
	ldr	ip, [r4, #120]
	ldr	r6, [r4, #116]
	vmov	s2, ip
	vmov	s3, r3
	ldr	ip, [r4, #124]
	vmov	s4, r9
	eor	r9, fp, r8
	vmov	s7, ip
	uxth	r3, r8
	vmov	s5, r8
	vmov	s6, r9
	eor	r8, r6, r9
	uxth	ip, r1
	vmov	s8, r1
	vmov	s9, r10
	eor	r1, r2, r10
	uxth	r9, r10
	uxth	r10, r6
	vmov	s10, r6
	eor	r9, r9, r10
	uxth	r6, fp
	vmov	s11, r6
	uxth	r6, lr
	eor	r3, r3, r6
	vmov	s12, fp
	eor	fp, r7, r5
	eor	r9, r9, fp
	eor	r6, r6, r8
	eor	r6, r6, fp
	vmov	s13, r9
	vmov	s19, r7
	eor	r10, r10, r0
	vmov	s14, r6
	vmov	r9, s7
	uxth	r6, r9
	vmov	r9, s4
	vmov	s15, r5
	eor	r5, r9, lr
	vmov	s16, lr
	uxth	r9, r2
	vmov	s17, r2
	ldr	lr, [r4, #4]
	vmov	r7, s2
	vmov	s18, r9
	vmov	r2, s3
	uxth	r9, r2
	eor	r9, r9, r7
	eor	r9, r9, r5
	eor	r9, r9, r1
	vmov	s20, r9
	uxth	r9, r0
	vmov	s21, r0
	eor	r9, r9, ip
	vmov	r0, s1
	eor	ip, ip, r0
	vmov	s22, ip
	eor	ip, r6, r2
	uxth	r2, r7
	eor	r2, r2, r6
	eor	r2, r2, r1
	eor	r6, r5, fp
	vmov	s23, fp
	eor	r9, r9, r6
	vmov	s24, r2
	vmov	fp, s0
	uxth	r2, fp
	vmov	fp, s9
	eor	r2, r2, fp
	eor	r2, r2, r5
	eor	r2, r2, r8
	eor	r8, r0, r8
	eor	r1, r1, r8
	eor	r10, r10, r8
	eor	r9, r9, r1
	eor	r9, r9, lr
	str	r9, [r4, #4]
	vmov	lr, s8
	eor	r9, r9, lr
	eor	r10, r10, r6
	str	r9, [r4, #68]
	eor	r6, lr, r6
	eor	lr, lr, r7
	eor	r3, r3, lr
	eor	ip, ip, lr
	ldr	r9, [r4, #48]
	eor	r10, r10, lr
	eor	r10, r10, r9
	str	r10, [r4, #48]
	eor	r10, r10, fp
	eor	fp, r0, fp
	vmov	s8, lr
	eor	r3, r3, fp
	str	r10, [r4, #112]
	vmov	r9, s19
	eor	r10, r9, r1
	ldr	lr, [r4, #56]
	eor	ip, ip, r10
	eor	ip, ip, lr
	str	ip, [r4, #56]
	eor	ip, ip, r7
	str	ip, [r4, #120]
	vmov	lr, s3
	vmov	r7, s10
	vmov	s9, r1
	vmov	ip, s0
	eor	r1, ip, lr
	eor	r2, r2, r1
	eor	r1, r7, r1
	eor	r5, r5, r1
	vmov	r7, s22
	eor	r3, r3, r5
	eor	r7, r7, r5
	ldr	r5, [r4, #0]
	eor	r1, r1, r6
	eor	r7, r7, r5
	ldr	r5, [r4, #20]
	str	r7, [r4, #0]
	eor	r3, r3, r5
	vmov	r5, s21
	eor	r7, r7, r5
	str	r7, [r4, #64]
	str	r3, [r4, #20]
	vmov	r7, s16
	eor	r3, r3, r7
	str	r3, [r4, #84]
	uxth	r3, r0
	vmov	r0, s18
	eor	r0, r0, r3
	eor	r0, r0, r7
	vmov	r7, s15
	eor	r0, r0, r7
	eor	r0, r0, r8
	vmov	r8, s12
	eor	r3, r3, r8
	uxth	r8, r9
	eor	r8, r8, r5
	eor	r3, r3, fp
	uxth	fp, r7
	eor	r2, r2, r8
	eor	r1, r1, r8
	ldr	r8, [r4, #28]
	eor	r2, r2, r8
	str	r2, [r4, #28]
	eor	r2, r2, r9
	str	r2, [r4, #92]
	ldr	r2, [r4, #24]
	ldr	r8, [r4, #36]
	eor	r1, r1, r2
	str	r1, [r4, #24]
	eor	r1, r1, ip
	str	r1, [r4, #88]
	vmov	r1, s7
	eor	ip, ip, r1
	eor	r5, r5, ip
	eor	fp, fp, ip
	vmov	r2, s20
	eor	r2, r2, fp
	eor	r2, r2, r8
	str	r2, [r4, #36]
	eor	r2, r2, r7
	eor	r6, r5, r6
	str	r2, [r4, #100]
	vmov	r2, s24
	eor	r10, r10, fp
	ldr	r8, [r4, #32]
	eor	r3, r3, r6
	eor	r10, r10, r8
	str	r10, [r4, #32]
	eor	r10, r10, lr
	eor	lr, lr, r5
	eor	r2, r2, r6
	ldr	r5, [r4, #60]
	ldr	r6, [r4, #40]
	eor	r2, r2, r5
	eor	r3, r3, r6
	str	r2, [r4, #60]
	eor	r2, r2, r1
	str	r2, [r4, #124]
	vmov	r2, s2
	str	r10, [r4, #96]
	eor	r2, r2, lr
	vmov	r5, s17
	eor	r2, r5, r2
	str	r3, [r4, #40]
	eor	r3, r3, r5
	str	r3, [r4, #104]
	vmov	r3, s14
	eor	r0, r0, r2
	eor	r3, r3, r2
	ldr	r2, [r4, #44]
	vmov	r5, s9
	eor	r0, r0, r2
	vmov	r2, s13
	eor	r2, r2, lr
	eor	r2, r2, r5
	ldr	r5, [r4, #52]
	str	r0, [r4, #44]
	eor	r2, r2, r5
	vmov	r5, s10
	str	r2, [r4, #52]
	eor	r2, r2, r5
	str	r2, [r4, #116]
	vmov	r2, s1
	eor	r0, r0, r2
	str	r0, [r4, #108]
	ldr	r0, [r4, #16]
	vmov	r5, s16
	eor	r3, r3, r0
	str	r3, [r4, #16]
	vmov	r0, s5
	eor	r3, r3, r0
	str	r3, [r4, #80]
	vmov	r2, s4
	uxth	r3, r2
	vmov	r6, s11
	eor	r6, r6, r3
	eor	r5, r3, r5
	vmov	r3, s6
	eor	r5, r5, r3
	eor	r6, r6, r2
	eor	r6, r6, r0
	ldr	r3, [r4, #8]
	eor	r5, r5, lr
	eor	r5, r5, r3
	str	r5, [r4, #8]
	eor	r6, r6, r1
	vmov	r0, s23
	eor	r6, r6, r0
	vmov	r0, s8
	eor	r6, r6, r0
	vmov	r0, s12
	eor	r5, r5, r0
	ldr	r0, [r4, #12]
	str	r5, [r4, #72]
	eor	r6, r6, r0
	str	r6, [r4, #12]
	eor	r6, r6, r2
	str	r6, [r4, #76]
	add	r4, r4, #128
	ldr	r0, [r4, #104]
	ldr	r1, [r4, #108]
	ldr	r2, [r4, #112]
	ldr	r3, [r4, #116]
	ldr	r5, [r4, #120]
	ldr	r6, [r4, #124]
	ldr	r8, [r4, #64]
	ldr	r9, [r4, #68]
	ldr	r10, [r4, #72]
	ldr	fp, [r4, #76]
	ldr	ip, [r4, #80]
	ldr	lr, [r4, #84]
	ldr	r7, [r4, #88]
	vmov	s1, r0
	vmov	s2, lr
	vmov	s0, r6
	ldr	r6, [r4, #92]
	ldr	r0, [r4, #96]
	ldr	lr, [r4, #100]
	vmov	s3, r8
	eor	r8, r7, lr
	vmov	s4, r7
	uxth	r7, r6
	vmov	s5, r7
	eor	r7, r9, r10
	vmov	s6, r7
	eor	r7, r1, r5
	vmov	s8, r7
	vmov	s7, r1
	eor	r7, r3, r8
	vmov	s9, r5
	vmov	s10, r6
	eor	r6, r9, r7
	vmov	s11, r6
	eor	r6, ip, r2
	uxth	r1, r3
	eor	r1, r1, r6
	vmov	s12, r9
	vmov	s13, r1
	eor	r9, r0, r2
	uxth	r5, lr
	eor	r9, fp, r9
	uxth	r1, fp
	vmov	s14, fp
	vmov	s15, r2
	vmov	fp, s3
	uxth	r2, fp
	vmov	s16, r2
	eor	r2, fp, r3
	eor	r2, r9, r2
	vmov	s17, r2
	vmov	r2, s2
	vmov	s18, r3
	uxth	r3, r2
	vmov	fp, s1
	vmov	s19, r7
	eor	r7, r3, fp
	vmov	s20, r3
	uxth	r3, r10
	eor	r3, r3, r1
	eor	r3, r3, ip
	eor	r3, r3, lr
	vmov	s21, r3
	vmov	r3, s0
	vmov	s22, ip
	uxth	ip, r0
	eor	ip, ip, r5
	eor	ip, ip, r2
	eor	ip, ip, r8
	eor	ip, ip, r9
	ldr	r9, [r4, #36]
	eor	r1, r1, r3
	eor	ip, ip, r9
	str	ip, [r4, #36]
	eor	ip, ip, lr
	str	ip, [r4, #100]
	vmov	ip, s19
	vmov	s19, r7
	eor	r5, r5, r10
	vmov	r9, s10
	eor	r5, r5, r9
	eor	r5, r5, r6
	eor	r5, r5, ip
	ldr	ip, [r4, #32]
	vmov	r7, s15
	eor	r5, r5, ip
	str	r5, [r4, #32]
	eor	r5, r5, r0
	str	r5, [r4, #96]
	vmov	r5, s6
	vmov	s23, r6
	uxth	r6, r7
	vmov	r7, s3
	eor	r6, r6, r7
	eor	r6, r6, r8
	eor	r8, r7, r2
	vmov	ip, s9
	eor	r0, r0, r5
	eor	r1, r1, r8
	vmov	s24, r8
	uxth	r5, ip
	eor	r1, r1, r0
	ldr	r8, [r4, #8]
	eor	r1, r1, r8
	str	r1, [r4, #8]
	eor	r1, r1, r10
	str	r1, [r4, #72]
	eor	r10, r10, fp
	eor	r1, r9, r3
	eor	r6, r6, r1
	vmov	r8, s8
	eor	r6, r6, r8
	vmov	r8, s13
	eor	r6, r6, r8
	uxth	r8, r3
	eor	r5, r5, r8
	eor	r8, r8, r0
	eor	r6, r6, r10
	vmov	s25, r10
	ldr	r10, [r4, #52]
	eor	r8, r8, r1
	eor	r6, r6, r10
	str	r6, [r4, #52]
	vmov	r10, s18
	eor	r6, r6, r10
	eor	r10, r10, r0
	str	r6, [r4, #116]
	vmov	r0, s23
	eor	r8, r8, r0
	ldr	r0, [r4, #56]
	eor	lr, lr, r10
	eor	r8, r8, r0
	vmov	r6, s7
	str	r8, [r4, #56]
	eor	r8, r8, ip
	eor	r5, r5, ip
	eor	ip, r3, ip
	vmov	r0, s19
	str	r8, [r4, #120]
	eor	r0, r0, ip
	eor	r10, r6, r10
	eor	r0, r0, lr
	ldr	r8, [r4, #16]
	vmov	r3, s16
	eor	r0, r0, r8
	str	r0, [r4, #16]
	vmov	r8, s22
	eor	r0, r0, r8
	str	r0, [r4, #80]
	vmov	r0, s5
	eor	r8, r0, r7
	eor	r8, r8, lr
	ldr	lr, [r4, #24]
	eor	r8, r8, lr
	str	r8, [r4, #24]
	vmov	lr, s4
	eor	r8, r8, lr
	str	r8, [r4, #88]
	vmov	r8, s12
	uxth	r0, r8
	eor	r3, r3, r0
	eor	r3, r3, r6
	eor	r0, r0, r2
	eor	r0, r0, lr
	eor	r0, r0, r9
	eor	r0, r0, r10
	ldr	r6, [r4, #0]
	eor	r3, r3, fp
	eor	r0, r0, r6
	str	r0, [r4, #0]
	eor	r0, r0, r7
	str	r0, [r4, #64]
	vmov	r0, s14
	vmov	r6, s24
	eor	r7, r0, r6
	eor	r1, r7, r1
	eor	r5, r5, r1
	eor	r3, r3, r7
	vmov	r2, s23
	eor	r3, r3, r2
	vmov	r2, s21
	eor	r2, r2, r7
	vmov	r7, s11
	eor	r3, r3, r7
	eor	r5, r5, r7
	ldr	r7, [r4, #4]
	eor	r2, r2, ip
	eor	r3, r3, r7
	str	r3, [r4, #4]
	eor	r3, r3, r8
	vmov	r7, s6
	str	r3, [r4, #68]
	vmov	r3, s13
	eor	r3, r1, r3
	eor	r7, r7, r1
	ldr	r1, [r4, #60]
	eor	r3, r3, r10
	eor	r5, r5, r1
	str	r5, [r4, #60]
	vmov	r1, s0
	eor	r5, r5, r1
	ldr	r1, [r4, #12]
	str	r5, [r4, #124]
	eor	r2, r2, r1
	str	r2, [r4, #12]
	eor	r2, r2, r0
	str	r2, [r4, #76]
	ldr	r1, [r4, #48]
	vmov	r0, s15
	eor	r3, r3, r1
	str	r3, [r4, #48]
	eor	r3, r3, r0
	str	r3, [r4, #112]
	uxth	r0, lr
	vmov	r1, s5
	eor	r0, r0, r1
	vmov	r1, s17
	eor	r0, r0, r1
	ldr	r2, [r4, #28]
	vmov	r3, s20
	eor	r0, r0, r2
	str	r0, [r4, #28]
	eor	r0, r0, r9
	str	r0, [r4, #92]
	uxth	r0, fp
	vmov	r2, s22
	eor	r0, r0, r2
	uxth	r2, r2
	eor	r2, r2, r3
	eor	r0, r0, r6
	eor	r2, r2, r8
	vmov	r3, s8
	eor	r2, r2, r3
	eor	r2, r2, r1
	ldr	r1, [r4, #20]
	eor	r2, r2, r1
	vmov	r1, s2
	str	r2, [r4, #20]
	eor	r2, r2, r1
	str	r2, [r4, #84]
	vmov	r1, s7
	uxth	r2, r1
	eor	r2, r2, r3
	eor	lr, lr, r2
	eor	r0, r0, lr
	vmov	r2, s25
	eor	r0, r0, r2
	ldr	r2, [r4, #44]
	eor	r7, r7, lr
	eor	r0, r0, r2
	str	r0, [r4, #44]
	eor	r0, r0, r1
	str	r0, [r4, #108]
	ldr	r0, [r4, #40]
	eor	r7, r7, r0
	str	r7, [r4, #40]
	eor	r7, r7, fp
	str	r7, [r4, #104]
	add	r4, r4, #128
	ldr	r0, [r4, #68]
	ldr	r1, [r4, #72]
	ldr	r2, [r4, #76]
	ldr	r3, [r4, #80]
	ldr	r5, [r4, #84]
	ldr	r6, [r4, #88]
	ldr	r7, [r4, #92]
	ldr	r8, [r4, #96]
	ldr	r9, [r4, #100]
	ldr	r10, [r4, #104]
	ldr	fp, [r4, #108]
	ldr	ip, [r4, #112]
	ldr	lr, [r4, #116]
	vmov	s2, r10
	vmov	s0, r6
	vmov	s3, r2
	vmov	s6, fp
	uxth	r10, r2
	vmov	s8, r0
	vmov	s11, r8
	vmov	s9, ip
	uxth	r2, r0
	vmov	s7, r9
	vmov	s21, r3
	ldr	r6, [r4, #120]
	vmov	s4, r2
	vmov	s10, r7
	vmov	s1, r6
	ldr	r2, [r4, #64]
	eor	fp, r3, r9
	vmov	s24, lr
	eor	r9, r0, r8
	uxth	r0, ip
	ldr	r6, [r4, #124]
	eor	ip, r1, r7
	vmov	s5, r6
	eor	r10, r10, r6
	ldr	r6, [r4, #8]
	uxth	r7, r8
	eor	r8, r5, r9
	eor	r8, r8, r10
	eor	r8, r8, r6
	str	r8, [r4, #8]
	vmov	s15, r7
	vmov	s23, r5
	uxth	r6, r1
	vmov	r7, s0
	eor	r8, r8, r1
	str	r8, [r4, #72]
	uxth	r8, lr
	eor	r0, r0, r8
	eor	r6, r6, fp
	eor	r1, r1, fp
	eor	r0, r0, r2
	vmov	s13, r0
	vmov	r0, s2
	eor	fp, ip, fp
	vmov	s14, fp
	eor	ip, r9, ip
	eor	r9, r2, r9
	uxth	fp, r0
	vmov	s12, r9
	eor	fp, fp, r7
	vmov	r9, s6
	eor	fp, fp, r1
	eor	r1, lr, r1
	vmov	s16, r1
	eor	r8, r8, r9
	vmov	s18, fp
	eor	r8, r8, r3
	vmov	r1, s5
	eor	r7, r1, ip
	vmov	s17, r7
	vmov	r7, s4
	eor	fp, r7, r5
	vmov	s19, fp
	uxth	fp, r1
	uxth	r1, r3
	vmov	s20, r1
	vmov	s22, fp
	uxth	r3, r9
	eor	r1, r2, r5
	vmov	fp, s3
	eor	r5, fp, lr
	eor	ip, ip, r5
	vmov	lr, s10
	eor	r5, lr, r5
	eor	r8, r8, ip
	vmov	s25, r5
	vmov	r5, s9
	eor	lr, r5, r1
	eor	r8, r8, lr
	vmov	s26, lr
	ldr	lr, [r4, #48]
	eor	r8, r8, lr
	str	r8, [r4, #48]
	eor	r8, r8, r5
	str	r8, [r4, #112]
	uxth	r8, r2
	ldr	r2, [r4, #44]
	eor	r8, r8, r7
	vmov	lr, s1
	vmov	r7, s8
	eor	r8, r8, r7
	eor	r8, r8, r1
	eor	r1, lr, r1
	eor	r3, r3, r1
	eor	r3, r0, r3
	eor	r1, r7, r1
	vmov	s4, r1
	eor	r6, r6, r1
	eor	r6, r6, r10
	vmov	r1, s24
	vmov	r10, s18
	vmov	r7, s11
	eor	r10, r10, r3
	eor	r10, r10, r2
	vmov	r2, s0
	str	r10, [r4, #44]
	eor	r10, r10, r9
	str	r10, [r4, #108]
	eor	r9, r2, r9
	vmov	r10, s19
	vmov	r2, s14
	eor	r5, r5, r9
	eor	r10, r10, r9
	eor	r10, r10, ip
	vmov	ip, s17
	eor	r9, fp, r9
	eor	r9, r9, ip
	vmov	s3, r10
	eor	r9, r9, r3
	vmov	r10, s23
	eor	ip, lr, ip
	ldr	r3, [r4, #12]
	eor	r6, r6, r3
	str	r6, [r4, #12]
	eor	r6, r6, fp
	ldr	r3, [r4, #40]
	str	r6, [r4, #76]
	eor	r9, r9, r3
	vmov	r3, s7
	str	r9, [r4, #40]
	eor	r9, r9, r0
	uxth	r6, r3
	eor	fp, fp, r3
	str	r9, [r4, #104]
	ldr	r3, [r4, #32]
	vmov	r9, s15
	eor	r9, r9, r6
	eor	r6, r6, r1
	eor	r6, r6, r5
	eor	r6, r6, r2
	eor	r6, r6, r3
	vmov	r3, s22
	eor	r9, r9, r10
	str	r6, [r4, #32]
	eor	r6, r6, r7
	eor	r9, r9, r7
	str	r6, [r4, #96]
	vmov	r6, s21
	eor	r7, r3, r6
	eor	r7, r7, ip
	ldr	r6, [r4, #56]
	eor	r7, r7, r6
	str	r7, [r4, #56]
	eor	r7, r7, lr
	str	r7, [r4, #120]
	vmov	r6, s10
	uxth	r7, r6
	vmov	r6, s20
	vmov	s6, r7
	uxth	r7, r10
	eor	r6, r6, r7
	eor	r6, r6, lr
	uxth	lr, lr
	vmov	r10, s25
	eor	r7, r7, r1
	eor	lr, lr, r3
	vmov	r3, s13
	eor	r6, r6, r5
	eor	r5, r0, r5
	eor	r8, r8, r5
	eor	r9, r9, r5
	eor	r6, r6, r10
	eor	r3, r3, r5
	vmov	r5, s4
	eor	r3, r3, r2
	ldr	r2, [r4, #52]
	eor	r9, r9, fp
	eor	r3, r3, r2
	str	r3, [r4, #52]
	eor	r3, r3, r1
	ldr	r2, [r4, #20]
	str	r3, [r4, #116]
	ldr	r1, [r4, #36]
	vmov	r3, s23
	eor	r9, r9, r1
	vmov	r1, s7
	str	r9, [r4, #36]
	eor	r7, r7, r1
	eor	r7, r7, r0
	eor	r9, r9, r1
	str	r9, [r4, #100]
	vmov	r0, s16
	eor	r7, r7, ip
	eor	r8, r8, r0
	vmov	r1, s12
	eor	r6, r6, r1
	eor	r6, r6, r2
	str	r6, [r4, #20]
	eor	r6, r6, r3
	str	r6, [r4, #84]
	ldr	r3, [r4, #4]
	vmov	r6, s6
	eor	r8, r8, r3
	vmov	r3, s10
	vmov	r2, s0
	eor	lr, lr, r2
	eor	lr, lr, r3
	eor	lr, lr, fp
	str	r8, [r4, #4]
	eor	lr, lr, r5
	vmov	r5, s8
	eor	r8, r8, r5
	ldr	r5, [r4, #16]
	str	r8, [r4, #68]
	eor	r7, r7, r5
	ldr	r5, [r4, #60]
	str	r7, [r4, #16]
	eor	lr, lr, r5
	str	lr, [r4, #60]
	vmov	r5, s21
	eor	r7, r7, r5
	vmov	r5, s5
	eor	lr, lr, r5
	str	r7, [r4, #80]
	vmov	r7, s11
	str	lr, [r4, #124]
	uxth	r5, r2
	eor	r5, r5, r6
	eor	r6, r6, r2
	eor	r5, r5, r7
	vmov	r7, s26
	eor	r5, r5, r10
	eor	r6, r6, r0
	eor	r5, r5, r7
	eor	r6, r6, r1
	ldr	r0, [r4, #24]
	ldr	r7, [r4, #28]
	eor	r6, r6, r0
	str	r6, [r4, #24]
	eor	r5, r5, r7
	ldr	r0, [r4, #0]
	str	r5, [r4, #28]
	eor	r5, r5, r3
	str	r5, [r4, #92]
	vmov	r1, s3
	eor	r1, r1, r0
	eor	r6, r6, r2
	ldr	r0, [r4, #64]
	str	r1, [r4, #0]
	eor	r1, r1, r0
	str	r1, [r4, #64]
	str	r6, [r4, #88]
	add	r4, r4, #128
	ldr	fp, [r4, #68]
	ldr	ip, [r4, #72]
	ldr	lr, [r4, #76]
	ldr	r7, [r4, #80]
	ldr	r3, [r4, #84]
	ldr	r0, [r4, #104]
	ldr	r10, [r4, #108]
	ldr	r9, [r4, #112]
	ldr	r2, [r4, #116]
	ldr	r5, [r4, #120]
	eor	r8, lr, r3
	uxth	r1, fp
	eor	r1, r1, r8
	vmov	s1, r3
	uxth	r3, r10
	vmov	s2, r3
	vmov	s3, r10
	eor	r3, fp, r5
	vmov	s4, r5
	ldr	r10, [r4, #124]
	vmov	s5, lr
	uxth	lr, r2
	vmov	s6, lr
	vmov	s8, r10
	vmov	s7, r2
	vmov	s9, fp
	ldr	r10, [r4, #64]
	uxth	fp, ip
	ldr	r6, [r4, #100]
	vmov	s0, r1
	uxth	r1, r6
	eor	r1, r1, r0
	vmov	s10, r1
	eor	r5, r7, r9
	ldr	lr, [r4, #92]
	ldr	r2, [r4, #96]
	eor	fp, fp, r7
	vmov	s11, r3
	eor	r1, r8, r3
	eor	r3, r6, r0
	vmov	s12, r0
	eor	r0, ip, r5
	vmov	s13, r3
	eor	r3, r5, r1
	eor	r1, r6, r1
	vmov	s14, r3
	ldr	r3, [r4, #88]
	vmov	s16, ip
	vmov	s15, r1
	eor	fp, fp, r1
	eor	r1, r10, ip
	vmov	s17, r10
	eor	r10, r3, r9
	vmov	s18, r9
	uxth	r9, r7
	vmov	s19, r7
	uxth	r7, r2
	vmov	s20, r9
	eor	r7, r7, r8
	uxth	ip, lr
	eor	r7, r7, r10
	vmov	r9, s10
	eor	r7, r7, r9
	ldr	r9, [r4, #36]
	vmov	s23, r0
	eor	r7, r7, r9
	str	r7, [r4, #36]
	eor	r7, r7, r6
	str	r7, [r4, #100]
	uxth	r9, r3
	eor	r9, r9, ip
	eor	r9, r9, r8
	eor	r9, r9, r5
	vmov	r5, s8
	eor	r6, ip, r6
	vmov	r7, s9
	eor	r6, r6, r7
	vmov	s21, r9
	eor	r9, lr, r0
	vmov	s22, r9
	vmov	r9, s5
	uxth	r7, r9
	eor	r7, r7, r5
	eor	r6, r6, r1
	uxth	r8, r5
	eor	ip, lr, r5
	eor	r8, r8, ip
	eor	fp, fp, r7
	ldr	r0, [r4, #12]
	vmov	s5, r8
	eor	fp, fp, r0
	str	fp, [r4, #12]
	eor	fp, fp, r9
	vmov	r0, s4
	str	fp, [r4, #76]
	uxth	r9, r0
	vmov	fp, s17
	eor	r9, r9, fp
	vmov	fp, s15
	eor	r9, r9, fp
	eor	r9, r9, r10
	eor	r9, r9, r8
	ldr	r10, [r4, #60]
	ldr	r8, [r4, #24]
	eor	r9, r9, r10
	str	r9, [r4, #60]
	eor	r9, r9, r5
	eor	r10, r2, r1
	eor	r1, r1, ip
	str	r9, [r4, #124]
	vmov	r5, s7
	eor	r9, r2, r5
	vmov	r2, s1
	eor	r5, r2, r9
	eor	r6, r6, r5
	eor	r6, r6, r8
	str	r6, [r4, #24]
	eor	r6, r6, r3
	str	r6, [r4, #88]
	vmov	s8, r9
	eor	fp, fp, r1
	uxth	r6, r2
	vmov	r8, s20
	eor	r8, r8, r6
	vmov	r9, s16
	eor	r6, r6, r9
	vmov	r9, s11
	eor	r6, r6, r3
	eor	r6, r6, r9
	eor	r6, r6, ip
	vmov	r9, s3
	eor	r3, r3, r9
	vmov	ip, s13
	eor	r6, r6, ip
	eor	r6, r6, r5
	vmov	r5, s2
	eor	r8, r8, r3
	eor	r5, r5, r3
	vmov	s2, r8
	ldr	r8, [r4, #16]
	vmov	s11, r3
	eor	r6, r6, r8
	vmov	r8, s19
	str	r6, [r4, #16]
	eor	r6, r6, r8
	str	r6, [r4, #80]
	ldr	r6, [r4, #40]
	eor	fp, fp, r5
	eor	fp, fp, r6
	vmov	r6, s12
	str	fp, [r4, #40]
	eor	fp, fp, r6
	str	fp, [r4, #104]
	uxth	r6, r6
	eor	r6, r6, r8
	eor	r6, r6, r0
	eor	r6, r6, ip
	vmov	fp, s18
	vmov	r3, s6
	uxth	ip, fp
	eor	ip, ip, r3
	eor	ip, ip, r8
	eor	ip, ip, r1
	eor	r3, r3, lr
	eor	r3, r3, r9
	eor	r3, r3, r10
	eor	r10, r2, r10
	eor	r6, r6, r10
	eor	r6, r6, r5
	vmov	r1, s14
	eor	r10, r10, r7
	eor	r3, r3, r1
	ldr	r5, [r4, #48]
	vmov	r7, s0
	eor	r3, r3, r5
	str	r3, [r4, #48]
	eor	r3, r3, fp
	ldr	r5, [r4, #8]
	str	r3, [r4, #112]
	eor	r10, r10, r5
	str	r10, [r4, #8]
	vmov	r5, s16
	eor	r10, r10, r5
	ldr	r5, [r4, #44]
	str	r10, [r4, #72]
	eor	r6, r6, r5
	str	r6, [r4, #44]
	eor	r6, r6, r9
	str	r6, [r4, #108]
	vmov	r3, s17
	vmov	r6, s23
	uxth	r5, r3
	eor	r5, r5, r6
	eor	r5, r5, r7
	vmov	r8, s9
	vmov	r9, s8
	eor	r10, r8, r9
	eor	r10, r10, r6
	vmov	r6, s5
	eor	r10, r10, r6
	ldr	r6, [r4, #56]
	vmov	fp, s10
	eor	r10, r10, r6
	str	r10, [r4, #56]
	eor	r10, r10, r0
	vmov	r0, s11
	str	r10, [r4, #120]
	eor	r6, lr, r0
	eor	r6, r6, r9
	vmov	r10, s7
	eor	r6, r6, r7
	ldr	r7, [r4, #0]
	eor	r9, r3, r9
	eor	r6, r6, r7
	str	r6, [r4, #0]
	eor	r6, r6, r3
	eor	r0, r10, r0
	vmov	r7, s22
	eor	r7, r7, r0
	eor	r7, r7, fp
	vmov	fp, s13
	eor	fp, fp, r0
	eor	r5, r5, fp
	eor	ip, ip, fp
	ldr	r0, [r4, #52]
	vmov	fp, s21
	eor	ip, ip, r0
	str	ip, [r4, #52]
	vmov	r0, s2
	eor	r0, r0, r9
	eor	r0, r0, r1
	eor	ip, ip, r10
	eor	fp, fp, r9
	ldr	r1, [r4, #28]
	str	r6, [r4, #64]
	eor	fp, fp, r1
	ldr	r1, [r4, #4]
	str	fp, [r4, #28]
	eor	r5, r5, r1
	str	r5, [r4, #4]
	eor	r5, r5, r8
	eor	fp, fp, lr
	ldr	r1, [r4, #20]
	str	fp, [r4, #92]
	eor	r0, r0, r1
	str	r0, [r4, #20]
	ldr	r1, [r4, #32]
	eor	r0, r0, r2
	eor	r7, r7, r1
	str	r0, [r4, #84]
	str	ip, [r4, #116]
	str	r7, [r4, #32]
	ldr	r0, [r4, #96]
	str	r5, [r4, #68]
	eor	r7, r7, r0
	str	r7, [r4, #96]
	add	r4, r4, #128
	ldr	fp, [r4, #64]
	ldr	ip, [r4, #68]
	ldr	lr, [r4, #72]
	ldr	r3, [r4, #76]
	ldr	r2, [r4, #80]
	ldr	r10, [r4, #84]
	ldr	r5, [r4, #88]
	ldr	r0, [r4, #92]
	ldr	r8, [r4, #96]
	ldr	r7, [r4, #100]
	ldr	r9, [r4, #104]
	ldr	r1, [r4, #120]
	vmov	s1, lr
	ldr	r6, [r4, #112]
	ldr	lr, [r4, #116]
	vmov	s0, r7
	ldr	r7, [r4, #108]
	vmov	s2, lr
	ldr	lr, [r4, #124]
	vmov	s3, fp
	vmov	s4, lr
	uxth	lr, ip
	vmov	s5, lr
	eor	lr, r6, r3
	vmov	s6, lr
	eor	lr, r8, r1
	vmov	s7, r8
	eor	r8, r2, r6
	vmov	s8, r8
	vmov	s10, r6
	uxth	r6, r10
	uxth	fp, r7
	uxth	r8, r9
	eor	r8, r8, fp
	eor	fp, fp, r0
	eor	fp, fp, r7
	eor	fp, fp, r3
	vmov	s9, fp
	vmov	s14, r7
	vmov	s12, r8
	vmov	s18, r3
	uxth	r3, r2
	vmov	r8, s4
	eor	fp, ip, lr
	vmov	s11, lr
	eor	r3, r3, r6
	vmov	s19, r6
	eor	r3, r3, fp
	eor	fp, r8, fp
	vmov	s20, fp
	uxth	lr, r5
	vmov	s13, r5
	uxth	r5, r8
	uxth	r7, r1
	eor	r7, r7, r5
	eor	r7, r7, ip
	eor	r5, r5, r2
	vmov	s15, r1
	eor	r7, r7, r1
	vmov	s16, ip
	vmov	r1, s3
	eor	ip, r1, r2
	vmov	r1, s2
	vmov	s17, r10
	uxth	r10, r1
	uxth	r6, r0
	vmov	fp, s7
	eor	r6, r6, fp
	eor	fp, r0, r1
	eor	r6, ip, r6
	eor	r5, r5, fp
	vmov	s21, r5
	vmov	r1, s6
	eor	r5, fp, r1
	eor	lr, lr, r5
	eor	r7, r7, r5
	eor	r3, r3, r5
	eor	lr, lr, r6
	vmov	s22, r6
	ldr	r6, [r4, #28]
	vmov	r5, s1
	eor	lr, lr, r6
	str	lr, [r4, #28]
	eor	lr, lr, r0
	str	lr, [r4, #92]
	eor	r0, r10, r0
	vmov	s24, r7
	uxth	r7, r5
	vmov	lr, s18
	eor	r0, r0, r1
	uxth	r1, lr
	eor	r1, r1, r8
	vmov	r8, s17
	eor	r6, r9, r5
	vmov	s23, r9
	vmov	r9, s14
	eor	r1, r8, r1
	eor	lr, r9, ip
	eor	r7, r7, r2
	eor	r2, r8, lr
	eor	r0, r0, r2
	eor	r3, r3, r2
	ldr	r2, [r4, #20]
	vmov	s26, fp
	eor	r3, r3, r2
	str	r3, [r4, #20]
	eor	r3, r3, r8
	str	r3, [r4, #84]
	vmov	r3, s12
	vmov	r2, s13
	vmov	s12, r1
	eor	r8, r8, r2
	eor	r3, r3, r8
	vmov	r1, s11
	eor	r3, r3, r1
	eor	r3, r3, ip
	eor	r3, r3, r6
	ldr	r1, [r4, #44]
	vmov	ip, s16
	eor	r3, r3, r1
	str	r3, [r4, #44]
	eor	r3, r3, r9
	vmov	r1, s7
	str	r3, [r4, #108]
	uxth	r3, r1
	vmov	s11, r3
	eor	r3, ip, r5
	vmov	ip, s0
	vmov	s17, r3
	eor	r3, ip, r8
	eor	r8, r9, r8
	vmov	s25, r8
	eor	r8, fp, r6
	vmov	fp, s20
	eor	r6, r6, fp
	eor	fp, r5, fp
	vmov	r9, s21
	eor	r8, r2, r8
	eor	r0, r0, fp
	eor	r9, r9, fp
	ldr	fp, [r4, #56]
	eor	r9, r9, fp
	ldr	fp, [r4, #48]
	str	r9, [r4, #56]
	eor	r0, r0, fp
	vmov	fp, s15
	eor	r9, r9, fp
	eor	fp, ip, fp
	str	r9, [r4, #120]
	str	r0, [r4, #48]
	vmov	r9, s10
	eor	r0, r0, r9
	str	r0, [r4, #112]
	uxth	r9, r9
	eor	r9, r9, r10
	eor	r9, r9, lr
	eor	r9, r9, r8
	vmov	r0, s12
	eor	r7, r7, fp
	eor	r7, r7, r0
	eor	r9, r9, fp
	ldr	r10, [r4, #52]
	eor	r0, r1, r0
	eor	r9, r9, r10
	ldr	lr, [r4, #8]
	str	r9, [r4, #52]
	eor	r0, r0, lr
	vmov	r10, s2
	eor	r9, r9, r10
	str	r9, [r4, #116]
	str	r0, [r4, #8]
	eor	r0, r0, r5
	str	r0, [r4, #72]
	eor	r10, r10, r3
	vmov	fp, s3
	vmov	r9, s19
	eor	r9, r9, r10
	vmov	r0, s17
	eor	r3, fp, r3
	vmov	lr, s9
	eor	lr, lr, r3
	eor	r9, r9, r6
	eor	lr, lr, r6
	eor	r0, r0, r10
	vmov	r5, s22
	eor	r0, r0, r5
	ldr	r5, [r4, #12]
	vmov	r6, s14
	eor	r7, r7, r5
	vmov	r5, s24
	eor	r5, r5, r3
	ldr	r3, [r4, #24]
	str	r7, [r4, #12]
	eor	r0, r0, r3
	str	r0, [r4, #24]
	eor	r0, r0, r2
	ldr	r3, [r4, #16]
	str	r0, [r4, #88]
	eor	r9, r9, r3
	ldr	r3, [r4, #40]
	vmov	r0, s18
	eor	lr, lr, r3
	eor	r7, r7, r0
	ldr	r0, [r4, #60]
	str	r9, [r4, #16]
	eor	r5, r5, r0
	ldr	r2, [r4, #80]
	str	lr, [r4, #40]
	eor	r9, r9, r2
	vmov	r0, s23
	eor	lr, lr, r0
	str	r5, [r4, #60]
	vmov	r2, s4
	eor	r5, r5, r2
	str	r5, [r4, #124]
	str	r7, [r4, #76]
	str	lr, [r4, #104]
	str	r9, [r4, #80]
	ldr	r2, [r4, #0]
	vmov	r5, s5
	uxth	r3, fp
	eor	r3, r3, r5
	eor	r3, r3, r6
	eor	r3, r3, r0
	eor	r3, r3, r10
	vmov	r0, s8
	eor	r5, r5, r1
	vmov	r6, s26
	eor	r5, r5, r6
	vmov	r6, s25
	eor	r5, r5, r6
	eor	r5, r5, r2
	str	r5, [r4, #0]
	eor	r5, r5, fp
	eor	r3, r3, r0
	ldr	r2, [r4, #4]
	str	r5, [r4, #64]
	eor	r3, r3, r2
	vmov	r2, s16
	str	r3, [r4, #4]
	eor	r3, r3, r2
	str	r3, [r4, #68]
	uxth	r2, ip
	vmov	r3, s11
	eor	r3, r3, r2
	eor	r2, r2, r8
	eor	r2, r2, r0
	vmov	r0, s6
	eor	r3, r3, r0
	ldr	r0, [r4, #32]
	eor	r3, r3, r6
	eor	r2, r2, r0
	ldr	r0, [r4, #36]
	str	r2, [r4, #32]
	eor	r3, r3, r0
	str	r3, [r4, #36]
	eor	r3, r3, ip
	eor	r2, r2, r1
	str	r3, [r4, #100]
	str	r2, [r4, #96]
	add	r4, r4, #128
	ldr	r0, [r4, #124]
	ldr	r10, [r4, #64]
	ldr	fp, [r4, #68]
	ldr	ip, [r4, #72]
	ldr	lr, [r4, #76]
	ldr	r5, [r4, #80]
	ldr	r3, [r4, #84]
	ldr	r9, [r4, #88]
	ldr	r2, [r4, #92]
	ldr	r1, [r4, #96]
	ldr	r8, [r4, #100]
	ldr	r7, [r4, #108]
	ldr	r6, [r4, #112]
	vmov	s0, r8
	ldr	r8, [r4, #104]
	vmov	s2, r1
	vmov	s1, r8
	ldr	r8, [r4, #116]
	ldr	r1, [r4, #120]
	vmov	s3, ip
	uxth	ip, r1
	vmov	s4, ip
	eor	ip, r8, r0
	vmov	s5, ip
	vmov	s8, r1
	uxth	r1, lr
	vmov	s10, r1
	eor	r1, r3, r7
	vmov	s11, r1
	eor	r1, r2, r7
	vmov	s14, r1
	vmov	s12, r7
	uxth	r7, r9
	eor	r7, r7, r3
	eor	ip, r10, r8
	vmov	s6, r10
	uxth	r10, r8
	vmov	s7, r8
	eor	r8, fp, r2
	vmov	s9, lr
	eor	lr, r10, ip
	eor	lr, lr, r8
	eor	r7, r7, r6
	vmov	s13, r3
	vmov	r1, s3
	eor	r3, r1, r5
	eor	lr, lr, r3
	vmov	s15, lr
	uxth	lr, fp
	eor	lr, lr, fp
	vmov	s16, lr
	vmov	s17, fp
	uxth	fp, r6
	eor	fp, fp, r10
	uxth	lr, r5
	vmov	s19, r5
	eor	fp, fp, r9
	vmov	r10, s2
	vmov	s18, r9
	vmov	s21, r8
	uxth	r9, r10
	vmov	r5, s1
	eor	r9, r9, r5
	vmov	s20, r9
	eor	r9, r0, r8
	vmov	s23, r0
	vmov	s22, r9
	eor	r8, r10, r9
	uxth	r9, r2
	eor	r9, r9, r10
	eor	r9, ip, r9
	eor	r7, r7, r9
	ldr	r0, [r4, #28]
	eor	r7, r7, r0
	str	r7, [r4, #28]
	eor	r7, r7, r2
	str	r7, [r4, #92]
	uxth	r7, r1
	vmov	r0, s10
	eor	r7, r7, r0
	vmov	s10, r7
	eor	r0, r0, r8
	ldr	r7, [r4, #8]
	eor	r8, r3, r8
	eor	r0, r0, r7
	str	r0, [r4, #8]
	eor	r0, r0, r1
	str	r0, [r4, #72]
	eor	r3, r6, r3
	vmov	r7, s14
	eor	r7, r3, r7
	vmov	r1, s11
	vmov	r0, s9
	eor	r10, r0, r1
	vmov	r1, s15
	ldr	r0, [r4, #48]
	eor	r1, r1, r10
	eor	r1, r1, r0
	str	r1, [r4, #48]
	eor	r1, r1, r6
	str	r1, [r4, #112]
	vmov	r0, s13
	uxth	r1, r0
	eor	lr, lr, r1
	eor	lr, lr, r2
	vmov	r2, s8
	eor	lr, lr, ip
	eor	ip, r5, ip
	eor	fp, fp, ip
	eor	r1, r1, r2
	vmov	s14, r7
	eor	fp, fp, r7
	ldr	r7, [r4, #52]
	vmov	r5, s19
	eor	fp, fp, r7
	vmov	r7, s7
	str	fp, [r4, #52]
	eor	fp, fp, r7
	str	fp, [r4, #116]
	vmov	fp, s17
	eor	r0, fp, r5
	vmov	fp, s0
	eor	r0, r0, fp
	eor	r0, r0, r9
	ldr	r9, [r4, #24]
	vmov	s7, ip
	eor	r0, r0, r9
	str	r0, [r4, #24]
	vmov	r9, s18
	eor	r0, r0, r9
	str	r0, [r4, #88]
	eor	r0, r2, r9
	eor	r9, fp, ip
	eor	r1, r1, r9
	eor	r3, r3, r9
	eor	r1, r1, r8
	ldr	r9, [r4, #16]
	eor	lr, lr, r0
	eor	r1, r1, r9
	str	r1, [r4, #16]
	eor	r1, r1, r5
	str	r1, [r4, #80]
	vmov	r1, s2
	eor	r5, r1, r10
	eor	r6, r6, r5
	vmov	r9, s3
	eor	r9, r9, r5
	vmov	r5, s20
	eor	r5, r5, r6
	eor	lr, lr, r6
	ldr	r6, [r4, #20]
	eor	r7, r7, r9
	eor	lr, lr, r6
	str	lr, [r4, #20]
	vmov	r6, s13
	eor	lr, lr, r6
	str	lr, [r4, #84]
	vmov	lr, s16
	vmov	s3, r9
	vmov	r6, s23
	uxth	r9, r6
	vmov	ip, s4
	eor	ip, ip, r9
	eor	ip, ip, r10
	vmov	r10, s1
	eor	r9, r9, r10
	eor	r9, r9, r8
	ldr	r8, [r4, #56]
	eor	r7, r7, lr
	eor	r9, r9, r8
	str	r9, [r4, #56]
	eor	r9, r9, r2
	str	r9, [r4, #120]
	eor	r2, fp, r0
	uxth	r8, fp
	eor	r8, r8, r2
	vmov	r9, s5
	eor	r9, r9, r8
	eor	r5, r5, r8
	vmov	r8, s14
	eor	r9, r9, r8
	ldr	r8, [r4, #32]
	eor	r9, r9, r8
	ldr	r8, [r4, #36]
	str	r9, [r4, #32]
	eor	r9, r9, r1
	vmov	r1, s6
	eor	r5, r5, r8
	str	r5, [r4, #36]
	eor	r5, r5, fp
	str	r5, [r4, #100]
	eor	r2, r1, r2
	vmov	r5, s22
	eor	r5, r5, r2
	vmov	r2, s10
	str	r9, [r4, #96]
	eor	ip, ip, r5
	eor	r2, r2, r5
	ldr	r5, [r4, #12]
	eor	r2, r2, r5
	ldr	r5, [r4, #60]
	str	r2, [r4, #12]
	eor	ip, ip, r5
	str	ip, [r4, #60]
	vmov	r5, s9
	eor	r2, r2, r5
	eor	ip, ip, r6
	str	r2, [r4, #76]
	ldr	r2, [r4, #0]
	str	ip, [r4, #124]
	eor	r7, r7, r2
	str	r7, [r4, #0]
	eor	r7, r7, r1
	uxth	r1, r1
	vmov	r2, s11
	eor	r1, r1, r2
	eor	r1, r1, r3
	str	r7, [r4, #64]
	ldr	r2, [r4, #4]
	eor	r1, r1, lr
	eor	r1, r1, r2
	vmov	r2, s17
	str	r1, [r4, #4]
	eor	r1, r1, r2
	str	r1, [r4, #68]
	vmov	r1, s12
	vmov	r5, s21
	uxth	r2, r1
	eor	r5, r2, r5
	eor	r5, r5, r0
	vmov	r0, s7
	eor	r5, r5, r0
	vmov	r0, s3
	eor	r5, r5, r0
	ldr	r0, [r4, #40]
	eor	r5, r5, r0
	str	r5, [r4, #40]
	eor	r5, r5, r10
	uxth	r10, r10
	str	r5, [r4, #104]
	vmov	r0, s13
	eor	r10, r10, r2
	eor	r10, r10, r0
	eor	r10, r10, r6
	vmov	r0, s18
	eor	r10, r10, r0
	ldr	r0, [r4, #44]
	eor	r10, r10, r3
	eor	r10, r10, r0
	str	r10, [r4, #44]
	eor	r10, r10, r1
	str	r10, [r4, #108]
	add	r4, r4, #128
	ldr	r7, [r4, #76]
	ldr	r8, [r4, #80]
	ldr	r9, [r4, #84]
	ldr	r10, [r4, #88]
	ldr	fp, [r4, #92]
	ldr	ip, [r4, #96]
	ldr	lr, [r4, #100]
	ldr	r0, [r4, #104]
	ldr	r1, [r4, #108]
	ldr	r2, [r4, #112]
	vmov	s4, r10
	vmov	s2, fp
	vmov	s1, r8
	vmov	s0, ip
	ldr	r3, [r4, #64]
	ldr	r5, [r4, #68]
	ldr	r6, [r4, #72]
	ldr	ip, [r4, #116]
	ldr	r8, [r4, #120]
	ldr	fp, [r4, #124]
	vmov	s3, r0
	vmov	s14, r8
	vmov	s13, fp
	vmov	s15, r9
	eor	r0, r9, r1
	eor	r10, r7, r0
	vmov	s10, r1
	vmov	s17, r2
	vmov	s5, r0
	uxth	r0, lr
	vmov	s7, lr
	vmov	s16, r7
	eor	r0, r0, r2
	vmov	s6, r0
	eor	r0, r3, ip
	eor	lr, r5, r0
	vmov	s11, lr
	vmov	s8, r0
	uxth	r0, r6
	vmov	s22, ip
	eor	r0, r0, r7
	eor	r0, r0, fp
	vmov	s9, r0
	uxth	r0, r1
	eor	r1, lr, r10
	uxth	lr, r9
	eor	lr, lr, r8
	vmov	r9, s3
	vmov	s12, r0
	vmov	r0, s4
	eor	fp, r0, r8
	uxth	r8, r0
	eor	r7, r9, r2
	vmov	r9, s2
	uxth	r2, r9
	eor	r8, r8, r2
	eor	r2, r2, r0
	vmov	s18, r2
	eor	r8, r8, r9
	vmov	s19, lr
	vmov	r0, s1
	vmov	s21, r8
	uxth	r2, r0
	eor	r2, r2, r10
	eor	r2, r2, lr
	eor	lr, r9, fp
	uxth	r8, r3
	vmov	s20, r2
	ldr	r10, [r4, #4]
	uxth	r2, r5
	eor	r8, r8, r2
	eor	r2, r2, r6
	eor	r8, r8, r0
	vmov	r0, s5
	eor	r2, r2, ip
	eor	r2, r2, r0
	vmov	ip, s7
	eor	r8, r8, ip
	eor	r8, r8, r7
	eor	r8, r8, r1
	eor	r8, r8, r10
	str	r8, [r4, #4]
	eor	r8, r8, r5
	vmov	r0, s15
	str	r8, [r4, #68]
	vmov	r8, s0
	eor	r5, r5, r8
	eor	r2, r2, r5
	eor	r5, r9, r5
	eor	r9, ip, lr
	uxth	r10, r8
	vmov	ip, s9
	vmov	s23, r2
	eor	ip, ip, r9
	vmov	s26, r9
	vmov	s9, lr
	vmov	r2, s16
	eor	r10, r10, r2
	eor	r10, r10, r0
	vmov	r0, s17
	uxth	lr, r0
	eor	r10, r10, fp
	vmov	fp, s13
	vmov	s25, lr
	vmov	s24, r10
	vmov	lr, s14
	uxth	r10, fp
	uxth	r0, lr
	eor	r0, r0, r10
	eor	r0, r0, r1
	eor	r10, r10, lr
	eor	r0, r0, r9
	ldr	r9, [r4, #60]
	eor	r0, r0, r9
	str	r0, [r4, #60]
	eor	r0, r0, fp
	eor	fp, r6, fp
	ldr	r9, [r4, #12]
	str	r0, [r4, #124]
	uxth	r0, r2
	eor	r0, r0, r3
	eor	ip, ip, r0
	eor	ip, ip, r9
	str	ip, [r4, #12]
	eor	ip, ip, r2
	str	ip, [r4, #76]
	eor	r0, fp, r0
	vmov	r2, s1
	eor	fp, r2, fp
	ldr	r9, [r4, #8]
	eor	r7, fp, r7
	vmov	ip, s21
	eor	r0, r0, r5
	eor	r0, r0, r9
	vmov	r9, s17
	str	r0, [r4, #8]
	eor	r0, r0, r6
	eor	r10, r10, r7
	str	r0, [r4, #72]
	eor	r10, r10, r5
	vmov	r5, s8
	vmov	s8, r1
	eor	r7, r5, r7
	eor	r5, r8, r5
	vmov	r0, s12
	eor	r5, r9, r5
	eor	ip, ip, r5
	vmov	r9, s20
	eor	r9, r9, r5
	ldr	r5, [r4, #56]
	eor	r6, r0, r6
	eor	r10, r10, r5
	ldr	r5, [r4, #28]
	str	r10, [r4, #56]
	eor	ip, ip, r5
	vmov	r5, s9
	eor	r10, r10, lr
	str	r10, [r4, #120]
	str	ip, [r4, #28]
	ldr	r10, [r4, #20]
	vmov	lr, s26
	eor	r9, r9, r10
	ldr	r10, [r4, #40]
	eor	r6, r6, r5
	eor	r6, r6, r1
	eor	r6, r6, r10
	vmov	r5, s11
	ldr	r1, [r4, #32]
	vmov	r10, s15
	str	r9, [r4, #20]
	str	r6, [r4, #40]
	eor	r9, r9, r10
	str	r9, [r4, #84]
	vmov	r10, s3
	eor	r6, r6, r10
	vmov	r9, s2
	eor	ip, ip, r9
	str	r6, [r4, #104]
	vmov	r6, s22
	str	ip, [r4, #92]
	eor	ip, r6, fp
	eor	ip, ip, lr
	vmov	lr, s6
	eor	ip, ip, lr
	eor	ip, ip, r1
	str	ip, [r4, #32]
	vmov	r1, s7
	eor	ip, ip, r8
	eor	r8, r8, r1
	eor	r5, r5, r8
	str	ip, [r4, #96]
	vmov	ip, s24
	eor	ip, ip, r8
	eor	ip, ip, lr
	ldr	r8, [r4, #36]
	ldr	lr, [r4, #24]
	eor	ip, ip, r8
	vmov	r8, s18
	str	ip, [r4, #36]
	eor	r8, r8, r5
	eor	r8, r8, lr
	eor	ip, ip, r1
	eor	r1, r10, fp
	str	r8, [r4, #24]
	uxth	r10, r10
	eor	r10, r10, r0
	vmov	r0, s5
	vmov	lr, s4
	eor	r8, r8, lr
	str	ip, [r4, #100]
	eor	r10, r10, lr
	str	r8, [r4, #88]
	eor	r10, r10, r0
	eor	r10, r10, r7
	ldr	r0, [r4, #16]
	vmov	r8, s19
	eor	r1, r1, r8
	eor	r1, r1, r5
	eor	r1, r1, r0
	ldr	r0, [r4, #44]
	str	r1, [r4, #16]
	eor	r1, r1, r2
	eor	r10, r10, r0
	str	r10, [r4, #44]
	vmov	r2, s23
	str	r1, [r4, #80]
	ldr	r1, [r4, #0]
	vmov	r0, s10
	eor	r2, r2, r1
	str	r2, [r4, #0]
	eor	r2, r2, r3
	str	r2, [r4, #64]
	vmov	r2, s25
	eor	r10, r10, r0
	uxth	r1, r6
	str	r10, [r4, #108]
	eor	r2, r2, r1
	eor	r1, r1, r9
	eor	r2, r2, r0
	eor	r1, r1, fp
	vmov	r0, s9
	eor	r2, r2, r0
	vmov	r0, s8
	eor	r1, r1, r0
	eor	r2, r2, r7
	ldr	r0, [r4, #48]
	eor	r1, r1, r0
	vmov	r0, s17
	str	r1, [r4, #48]
	eor	r1, r1, r0
	ldr	r0, [r4, #52]
	str	r1, [r4, #112]
	eor	r2, r2, r0
	str	r2, [r4, #52]
	eor	r2, r2, r6
	str	r2, [r4, #116]
	add	r4, r4, #128
	ldr	r1, [r4, #84]
	ldr	r2, [r4, #88]
	ldr	r3, [r4, #92]
	ldr	r5, [r4, #96]
	ldr	r6, [r4, #100]
	ldr	r7, [r4, #104]
	ldr	r8, [r4, #108]
	ldr	r9, [r4, #112]
	ldr	r10, [r4, #116]
	ldr	fp, [r4, #120]
	ldr	ip, [r4, #124]
	vmov	s9, r3
	vmov	s1, r8
	eor	lr, r1, r8
	vmov	s8, r2
	ldr	r0, [r4, #80]
	vmov	s0, r1
	vmov	s11, ip
	ldr	r1, [r4, #72]
	ldr	r8, [r4, #76]
	vmov	s4, lr
	vmov	s7, r5
	vmov	s16, fp
	vmov	s2, r1
	vmov	s3, r8
	eor	r1, r8, lr
	vmov	s5, r1
	vmov	s18, r7
	uxth	r1, r10
	ldr	r8, [r4, #64]
	ldr	lr, [r4, #68]
	vmov	s10, r8
	vmov	s6, r1
	eor	r1, r5, r10
	vmov	s12, r1
	eor	r5, r2, fp
	eor	r2, r3, ip
	uxth	r3, r8
	eor	r3, r3, r0
	eor	r3, r3, r7
	uxth	r8, ip
	eor	r3, r3, r6
	uxth	ip, fp
	eor	ip, ip, r8
	eor	r8, r8, lr
	eor	r8, r8, r1
	eor	r1, r9, r10
	vmov	s14, r1
	eor	ip, ip, r2
	eor	ip, ip, r1
	vmov	s15, r8
	eor	r10, r6, r5
	eor	r3, r3, r1
	vmov	s22, r10
	vmov	r8, s2
	vmov	s13, r3
	vmov	r3, s9
	uxth	r1, r3
	eor	r3, r8, fp
	eor	fp, r8, r7
	eor	r8, r1, r6
	vmov	s17, r8
	eor	r3, r3, r2
	vmov	r8, s8
	uxth	r7, r8
	eor	r7, r7, r1
	vmov	s20, r7
	uxth	r1, r0
	vmov	s19, r1
	vmov	r1, s5
	eor	r7, lr, r1
	eor	r3, r3, r7
	vmov	s21, r3
	vmov	r3, s10
	eor	r7, r10, r7
	eor	r7, r3, r7
	ldr	r3, [r4, #60]
	eor	ip, ip, r7
	eor	ip, ip, r3
	vmov	r3, s11
	str	ip, [r4, #60]
	eor	ip, ip, r3
	str	ip, [r4, #124]
	eor	r3, r3, fp
	uxth	ip, r6
	eor	ip, ip, r5
	vmov	s5, r2
	vmov	s11, r3
	vmov	r3, s7
	uxth	r10, r3
	eor	r10, r10, r9
	eor	r10, r10, r1
	ldr	r1, [r4, #36]
	eor	r10, r10, ip
	eor	r10, r10, r1
	str	r10, [r4, #36]
	vmov	r1, s9
	eor	r10, r10, r6
	str	r10, [r4, #100]
	vmov	r10, s15
	eor	r6, r1, fp
	eor	fp, fp, r2
	vmov	r2, s14
	eor	fp, r0, fp
	eor	r10, r10, fp
	eor	r2, r2, fp
	eor	r2, r2, ip
	ldr	fp, [r4, #56]
	vmov	ip, s12
	eor	r10, r10, fp
	vmov	fp, s16
	str	r10, [r4, #56]
	eor	r10, r10, fp
	str	r10, [r4, #120]
	ldr	r10, [r4, #32]
	eor	r2, r2, r10
	str	r2, [r4, #32]
	vmov	r10, s4
	eor	r2, r2, r3
	ldr	r3, [r4, #4]
	str	r2, [r4, #96]
	uxth	r2, lr
	eor	r2, r2, r10
	vmov	r10, s13
	eor	r10, r10, r2
	eor	r10, r10, r3
	uxth	r3, r9
	str	r10, [r4, #4]
	eor	r10, r10, lr
	eor	r2, ip, r2
	str	r10, [r4, #68]
	vmov	r10, s1
	eor	r3, r3, r10
	eor	r3, r3, r5
	eor	r3, r3, r6
	uxth	r5, r10
	eor	fp, r5, ip
	eor	fp, fp, r6
	eor	fp, fp, r7
	ldr	r6, [r4, #40]
	eor	fp, fp, r6
	str	fp, [r4, #40]
	vmov	r6, s18
	eor	fp, fp, r6
	uxth	r6, r6
	str	fp, [r4, #104]
	eor	r6, r6, r5
	vmov	r5, s2
	eor	r6, r6, r8
	uxth	r7, r5
	eor	r6, r6, r9
	vmov	fp, s22
	ldr	r5, [r4, #0]
	eor	r7, r7, fp
	eor	r2, r2, r5
	vmov	r5, s10
	str	r2, [r4, #0]
	eor	r2, r2, r5
	str	r2, [r4, #64]
	vmov	r2, s6
	eor	r5, r0, r5
	eor	ip, ip, r5
	eor	r2, r2, r5
	vmov	r5, s21
	eor	r3, r3, r2
	eor	r5, r5, r2
	ldr	r2, [r4, #48]
	eor	r5, r5, r2
	ldr	r2, [r4, #52]
	str	r5, [r4, #48]
	eor	r3, r3, r2
	eor	r5, r5, r9
	eor	r9, r9, ip
	str	r3, [r4, #52]
	vmov	r2, s20
	eor	r2, r2, r9
	str	r5, [r4, #112]
	ldr	r5, [r4, #28]
	eor	r2, r2, r5
	str	r2, [r4, #28]
	eor	r2, r2, r1
	str	r2, [r4, #92]
	ldr	r2, [r4, #116]
	vmov	r5, s0
	eor	ip, r5, ip
	eor	r3, r3, r2
	str	r3, [r4, #116]
	ldr	r3, [r4, #24]
	eor	lr, lr, ip
	vmov	r2, s17
	eor	r6, r6, ip
	eor	r2, r2, lr
	eor	r2, r2, r3
	str	r2, [r4, #24]
	vmov	r3, s11
	eor	r2, r2, r8
	str	r2, [r4, #88]
	ldr	r2, [r4, #44]
	eor	r6, r6, r3
	eor	r6, r6, r2
	uxth	r2, r5
	str	r6, [r4, #44]
	eor	fp, r2, fp
	eor	r6, r6, r10
	str	r6, [r4, #108]
	eor	fp, fp, r3
	vmov	r3, s19
	eor	r3, r3, r2
	ldr	r2, [r4, #20]
	eor	r3, r3, r1
	vmov	r1, s16
	eor	r3, r3, r1
	eor	fp, fp, lr
	vmov	r1, s3
	eor	r3, r3, r1
	eor	r3, r3, r10
	eor	r3, r3, r9
	eor	r3, r3, r2
	str	r3, [r4, #20]
	eor	r3, r3, r5
	ldr	r2, [r4, #16]
	str	r3, [r4, #84]
	eor	fp, fp, r2
	vmov	r2, s5
	str	fp, [r4, #16]
	eor	fp, fp, r0
	uxth	r0, r1
	eor	r0, r0, r2
	str	fp, [r4, #80]
	vmov	r2, s7
	eor	r2, r2, r0
	eor	r7, r7, r0
	ldr	r0, [r4, #12]
	eor	r7, r7, r0
	ldr	r0, [r4, #8]
	str	r7, [r4, #12]
	eor	r2, r2, r0
	eor	r7, r7, r1
	str	r2, [r4, #8]
	vmov	r0, s2
	str	r7, [r4, #76]
	eor	r2, r2, r0
	str	r2, [r4, #72]
	add	r4, r4, #128
	ldr	r2, [r4, #116]
	ldr	r3, [r4, #120]
	ldr	r5, [r4, #124]
	ldr	r0, [r4, #108]
	ldr	r1, [r4, #112]
	ldr	r7, [r4, #96]
	ldr	r8, [r4, #100]
	ldr	r9, [r4, #104]
	ldr	lr, [r4, #64]
	ldr	fp, [r4, #68]
	ldr	ip, [r4, #72]
	vmov	s0, r9
	ldr	r9, [r4, #88]
	ldr	r10, [r4, #92]
	vmov	s1, lr
	uxth	r6, r2
	uxth	lr, r1
	eor	lr, lr, r6
	eor	r6, r6, r3
	eor	lr, lr, r9
	vmov	s2, lr
	vmov	s4, r6
	eor	lr, r2, r10
	vmov	s3, lr
	eor	lr, r7, r2
	vmov	s5, lr
	uxth	r6, ip
	uxth	lr, r5
	vmov	s6, r5
	uxth	r5, r3
	eor	r5, r5, lr
	eor	lr, lr, r3
	vmov	s7, r3
	vmov	s8, r9
	uxth	r3, r9
	vmov	s9, r7
	eor	r9, ip, r7
	uxth	r7, r0
	vmov	s10, r0
	eor	r0, fp, r10
	eor	lr, lr, r0
	vmov	s11, lr
	ldr	lr, [r4, #80]
	vmov	s12, r1
	eor	r3, r3, lr
	eor	r3, r3, r1
	uxth	r1, lr
	vmov	s13, r1
	eor	r1, r7, ip
	vmov	s14, r7
	ldr	r7, [r4, #76]
	eor	r1, r1, r2
	vmov	s17, lr
	vmov	s15, r2
	eor	r6, r6, r7
	ldr	r2, [r4, #84]
	vmov	s16, r1
	eor	r3, r3, r10
	eor	r6, r6, r8
	uxth	r1, r10
	vmov	lr, s5
	eor	r1, r1, lr
	vmov	lr, s1
	vmov	s18, ip
	eor	ip, lr, r2
	vmov	s19, r2
	vmov	r2, s4
	eor	r3, r3, ip
	eor	r2, r2, ip
	eor	ip, r8, ip
	eor	r3, r3, r1
	vmov	s4, r8
	ldr	r8, [r4, #28]
	eor	r5, r5, ip
	eor	r3, r3, r8
	str	r3, [r4, #28]
	eor	r3, r3, r10
	eor	r10, lr, r10
	str	r3, [r4, #92]
	vmov	r3, s8
	eor	r1, fp, r1
	eor	r9, r9, r10
	vmov	s20, fp
	vmov	r8, s7
	eor	fp, r3, r8
	eor	r6, r6, fp
	vmov	lr, s6
	uxth	r8, r7
	eor	r8, r8, lr
	eor	r6, r6, r0
	eor	r6, r6, r8
	eor	r9, r9, r8
	ldr	r8, [r4, #12]
	vmov	s8, r7
	eor	r6, r6, r8
	str	r6, [r4, #12]
	eor	r6, r6, r7
	str	r6, [r4, #76]
	vmov	r6, s12
	eor	r8, r6, fp
	eor	fp, fp, ip
	eor	ip, r3, ip
	eor	r1, r1, ip
	vmov	s21, ip
	ldr	ip, [r4, #24]
	eor	r5, r5, r8
	eor	r1, r1, ip
	str	r1, [r4, #24]
	eor	r1, r1, r3
	ldr	ip, [r4, #8]
	str	r1, [r4, #88]
	eor	r9, r9, ip
	vmov	r1, s10
	eor	r3, r7, r1
	vmov	ip, s18
	str	r9, [r4, #8]
	eor	r9, r9, ip
	str	r9, [r4, #72]
	vmov	r9, s17
	eor	ip, ip, r9
	vmov	r9, s0
	eor	r2, r2, ip
	vmov	s18, r10
	vmov	r7, s4
	uxth	r10, r7
	eor	ip, r9, ip
	vmov	s22, r8
	eor	r10, r10, r8
	eor	r8, r0, r3
	vmov	s23, r0
	vmov	r0, s16
	eor	r0, r0, r8
	eor	r2, r2, r8
	eor	r5, r5, r8
	ldr	r8, [r4, #48]
	eor	r0, r0, fp
	eor	r2, r2, r8
	str	r2, [r4, #48]
	ldr	r8, [r4, #60]
	eor	r2, r2, r6
	eor	r5, r5, r8
	str	r5, [r4, #60]
	eor	r5, r5, lr
	str	r5, [r4, #124]
	ldr	r5, [r4, #40]
	eor	lr, lr, ip
	eor	r0, r0, r5
	str	r0, [r4, #40]
	eor	r0, r0, r9
	str	r0, [r4, #104]
	str	r2, [r4, #112]
	vmov	r0, s5
	eor	r2, r0, lr
	eor	r0, r0, r3
	eor	lr, r1, lr
	vmov	r5, s3
	vmov	r8, s2
	eor	r5, r5, lr
	eor	r8, r8, lr
	vmov	lr, s18
	eor	r8, r8, lr
	ldr	lr, [r4, #52]
	eor	r5, r5, r10
	eor	r8, r8, lr
	ldr	lr, [r4, #32]
	str	r8, [r4, #52]
	eor	r5, r5, lr
	str	r5, [r4, #32]
	vmov	lr, s9
	eor	r5, r5, lr
	str	r5, [r4, #96]
	vmov	r5, s15
	eor	r8, r8, r5
	str	r8, [r4, #116]
	uxth	lr, lr
	vmov	r8, s8
	eor	lr, lr, r8
	vmov	r8, s19
	eor	lr, lr, r8
	eor	lr, lr, r9
	eor	lr, lr, r10
	ldr	r10, [r4, #36]
	uxth	r9, r9
	eor	lr, lr, r10
	str	lr, [r4, #36]
	vmov	r10, s14
	eor	r9, r9, r10
	eor	lr, lr, r7
	str	lr, [r4, #100]
	vmov	r10, s1
	uxth	lr, r10
	eor	lr, lr, r7
	eor	lr, lr, r5
	eor	lr, lr, r6
	eor	lr, lr, ip
	eor	lr, lr, r3
	eor	r9, r9, r1
	eor	r6, r6, r2
	vmov	r3, s11
	eor	r9, r9, r6
	vmov	r5, s21
	eor	r9, r9, r5
	ldr	r5, [r4, #44]
	eor	r3, r3, r6
	eor	r9, r9, r5
	str	r9, [r4, #44]
	eor	r9, r9, r1
	ldr	r1, [r4, #56]
	str	r9, [r4, #108]
	eor	r3, r3, r1
	str	r3, [r4, #56]
	vmov	r1, s7
	eor	r3, r3, r1
	str	r3, [r4, #120]
	vmov	r1, s20
	uxth	r3, r1
	eor	r3, r3, r8
	eor	lr, lr, r3
	ldr	r5, [r4, #4]
	eor	r3, r3, r0
	eor	lr, lr, r5
	str	lr, [r4, #4]
	eor	lr, lr, r1
	ldr	r1, [r4, #0]
	str	lr, [r4, #68]
	eor	r3, r3, r1
	str	r3, [r4, #0]
	eor	r3, r3, r10
	str	r3, [r4, #64]
	uxth	r1, r8
	vmov	r3, s13
	eor	r3, r3, r1
	vmov	r5, s23
	eor	r1, r1, r5
	eor	r1, r1, r2
	eor	r3, r3, r10
	vmov	r2, s17
	eor	r1, r1, fp
	eor	r3, r3, r2
	vmov	r5, s22
	eor	r3, r3, r5
	eor	r3, r3, r0
	ldr	r0, [r4, #16]
	eor	r1, r1, r0
	str	r1, [r4, #16]
	ldr	r0, [r4, #20]
	eor	r1, r1, r2
	eor	r3, r3, r0
	str	r3, [r4, #20]
	eor	r3, r3, r8
	str	r1, [r4, #80]
	str	r3, [r4, #84]
	add	r4, r4, #128
	ldr	r0, [r4, #76]
	ldr	r1, [r4, #80]
	ldr	r2, [r4, #84]
	ldr	r3, [r4, #88]
	ldr	r5, [r4, #92]
	ldr	r6, [r4, #96]
	ldr	r7, [r4, #100]
	ldr	r8, [r4, #104]
	ldr	r9, [r4, #108]
	ldr	r10, [r4, #112]
	ldr	fp, [r4, #116]
	ldr	ip, [r4, #120]
	ldr	lr, [r4, #124]
	vmov	s3, r1
	vmov	s0, r0
	eor	r0, r5, lr
	vmov	s1, r5
	ldr	r5, [r4, #64]
	ldr	r1, [r4, #72]
	vmov	s4, r10
	vmov	s2, r5
	ldr	r5, [r4, #68]
	uxth	r10, r1
	vmov	s5, r10
	uxth	r10, ip
	eor	r10, r10, r2
	vmov	s6, r10
	vmov	s7, r1
	uxth	r1, r2
	vmov	s8, r1
	uxth	r1, r5
	eor	r1, r1, fp
	vmov	s10, r5
	eor	r1, r9, r1
	vmov	s9, r1
	vmov	s13, r2
	eor	r10, r8, r0
	vmov	s11, r8
	uxth	r5, r8
	uxth	r1, r6
	uxth	r8, r7
	eor	r1, r1, r8
	eor	r8, r8, r3
	eor	r1, r1, r9
	eor	r1, r1, lr
	vmov	s12, r1
	vmov	r2, s4
	vmov	s14, r3
	uxth	r3, r2
	uxth	r1, fp
	eor	r3, r3, r1
	eor	r3, r3, r6
	eor	r8, r8, r10
	vmov	s15, r0
	eor	r3, r3, r0
	uxth	r0, r9
	eor	r5, r5, r0
	eor	r5, r5, lr
	vmov	s16, r0
	vmov	r2, s7
	eor	r1, r1, ip
	vmov	r0, s3
	vmov	s17, r5
	eor	r5, r0, r2
	eor	r1, r1, r5
	uxth	r2, lr
	vmov	s18, r1
	eor	r1, r7, r5
	vmov	r0, s5
	eor	r5, fp, r5
	eor	r2, r2, r10
	eor	r8, r8, r1
	eor	r0, r0, r1
	ldr	r1, [r4, #32]
	eor	r3, r3, r5
	eor	r8, r8, r1
	str	r8, [r4, #32]
	eor	r8, r8, r6
	str	r8, [r4, #96]
	vmov	r8, s14
	eor	r1, r9, r5
	vmov	s5, r5
	eor	r5, r8, ip
	vmov	ip, s0
	eor	lr, ip, r5
	eor	r0, r0, lr
	vmov	s19, r0
	vmov	r0, s2
	vmov	s20, r5
	eor	r5, r0, r8
	vmov	r8, s17
	eor	r8, r8, r5
	eor	r3, r3, r5
	ldr	r5, [r4, #52]
	eor	r3, r3, r5
	str	r3, [r4, #52]
	eor	r3, r3, fp
	str	r3, [r4, #116]
	uxth	r3, r0
	vmov	r5, s13
	eor	r3, r3, r5
	eor	r3, r3, r7
	vmov	s17, r3
	eor	r3, r5, r6
	eor	r5, r3, r1
	eor	r3, ip, r3
	eor	r8, r8, r5
	ldr	ip, [r4, #44]
	vmov	s21, r5
	eor	r8, r8, ip
	vmov	ip, s8
	eor	r5, ip, fp
	eor	r5, r5, r10
	str	r8, [r4, #44]
	eor	r8, r8, r9
	str	r8, [r4, #108]
	vmov	r8, s1
	uxth	r9, r8
	vmov	ip, s4
	vmov	r10, s10
	eor	r8, r10, ip
	eor	r1, r8, r1
	vmov	ip, s6
	eor	r8, r0, r8
	eor	ip, ip, r8
	eor	ip, ip, lr
	eor	r1, r1, r2
	eor	ip, ip, r2
	ldr	r2, [r4, #56]
	ldr	lr, [r4, #0]
	eor	r1, r1, r2
	ldr	r2, [r4, #60]
	str	r1, [r4, #56]
	eor	ip, ip, r2
	str	ip, [r4, #60]
	ldr	r2, [r4, #124]
	eor	ip, ip, r2
	str	ip, [r4, #124]
	ldr	r2, [r4, #120]
	vmov	ip, s14
	eor	r1, r1, r2
	str	r1, [r4, #120]
	eor	r1, r9, r10
	eor	r1, r1, fp
	vmov	r2, s3
	eor	fp, r10, r2
	eor	fp, fp, ip
	eor	fp, fp, r6
	vmov	r6, s9
	eor	fp, fp, r6
	eor	fp, fp, lr
	str	fp, [r4, #0]
	eor	fp, fp, r0
	str	fp, [r4, #64]
	eor	r0, r7, r3
	vmov	fp, s18
	eor	r1, r1, r0
	ldr	lr, [r4, #24]
	eor	fp, fp, r0
	eor	r1, r1, lr
	vmov	lr, s20
	str	r1, [r4, #24]
	eor	r1, r1, ip
	uxth	ip, ip
	eor	ip, ip, r9
	str	r1, [r4, #88]
	eor	ip, ip, r3
	eor	r0, lr, r0
	vmov	r1, s12
	ldr	r9, [r4, #36]
	eor	r1, r1, r0
	eor	r1, r1, r9
	vmov	r9, s7
	eor	r0, r9, r0
	str	r1, [r4, #36]
	vmov	r9, s5
	eor	ip, ip, r9
	vmov	r9, s16
	eor	r1, r1, r7
	str	r1, [r4, #100]
	eor	r9, r9, r0
	eor	r5, r5, r0
	ldr	r0, [r4, #16]
	eor	ip, ip, r8
	eor	r5, r5, r0
	str	r5, [r4, #16]
	ldr	r0, [r4, #28]
	eor	r5, r5, r2
	eor	ip, ip, r0
	vmov	r0, s1
	eor	r3, r2, r3
	str	ip, [r4, #28]
	eor	r8, r0, r8
	eor	ip, ip, r0
	vmov	r1, s8
	uxth	r2, r2
	eor	r2, r2, r1
	vmov	r0, s4
	eor	r2, r2, r0
	str	ip, [r4, #92]
	str	r5, [r4, #80]
	vmov	r1, s21
	eor	r2, r2, lr
	eor	r2, r2, r1
	ldr	r1, [r4, #20]
	eor	fp, fp, r8
	eor	r2, r2, r1
	str	r2, [r4, #20]
	vmov	r1, s13
	eor	r2, r2, r1
	str	r2, [r4, #84]
	ldr	r1, [r4, #48]
	vmov	r2, s17
	eor	fp, fp, r1
	str	fp, [r4, #48]
	eor	fp, fp, r0
	vmov	r1, s11
	eor	r8, r1, r8
	eor	r2, r2, r8
	eor	r9, r9, r8
	eor	r2, r2, r6
	ldr	r0, [r4, #4]
	str	fp, [r4, #112]
	eor	r2, r2, r0
	ldr	r0, [r4, #40]
	str	r2, [r4, #4]
	eor	r9, r9, r0
	eor	r2, r2, r10
	str	r2, [r4, #68]
	str	r9, [r4, #40]
	eor	r9, r9, r1
	vmov	r0, s0
	str	r9, [r4, #104]
	vmov	r2, s15
	uxth	r1, r0
	eor	r1, r1, r2
	vmov	r2, s19
	eor	r3, r3, r1
	eor	r2, r2, r1
	ldr	r1, [r4, #12]
	eor	r2, r2, r1
	str	r2, [r4, #12]
	eor	r2, r2, r0
	ldr	r0, [r4, #8]
	str	r2, [r4, #76]
	eor	r3, r3, r0
	str	r3, [r4, #8]
	vmov	r0, s7
	eor	r3, r3, r0
	str	r3, [r4, #72]
	add	r4, r4, #128
	ldr	fp, [r4, #64]
	ldr	ip, [r4, #68]
	ldr	lr, [r4, #72]
	ldr	r1, [r4, #76]
	ldr	r7, [r4, #80]
	ldr	r10, [r4, #84]
	ldr	r5, [r4, #88]
	ldr	r9, [r4, #92]
	ldr	r8, [r4, #96]
	ldr	r6, [r4, #100]
	ldr	r0, [r4, #104]
	ldr	r3, [r4, #108]
	vmov	s0, ip
	ldr	ip, [r4, #112]
	ldr	r2, [r4, #116]
	vmov	s2, r3
	vmov	s1, ip
	ldr	r3, [r4, #124]
	vmov	s6, r7
	vmov	s3, r3
	uxth	r3, r2
	vmov	s4, r3
	ldr	ip, [r4, #120]
	eor	r3, fp, r8
	vmov	s5, fp
	eor	fp, lr, r9
	eor	r7, r8, r2
	vmov	s7, r2
	eor	r2, r1, r10
	eor	r3, r3, r2
	vmov	s8, r3
	vmov	s9, r10
	uxth	r3, r5
	uxth	r10, r9
	eor	r3, r3, r10
	vmov	s11, r9
	eor	r3, r3, r1
	vmov	s10, r3
	vmov	s12, r1
	uxth	r3, r0
	vmov	s21, r3
	eor	r10, r10, r2
	eor	r1, ip, r2
	vmov	s13, r2
	uxth	r9, lr
	vmov	s14, lr
	eor	lr, r5, r6
	eor	r9, r9, lr
	vmov	s15, r9
	eor	r10, r10, lr
	uxth	r2, r6
	vmov	r9, s6
	vmov	s16, r10
	vmov	s17, fp
	eor	r10, r9, fp
	vmov	fp, s2
	eor	r9, fp, r0
	vmov	s18, r0
	eor	r0, r2, lr
	vmov	s19, lr
	uxth	lr, r8
	eor	lr, lr, r2
	eor	lr, lr, r8
	vmov	s20, lr
	vmov	r2, s1
	uxth	lr, r2
	vmov	r2, s4
	eor	lr, lr, r2
	vmov	r3, s5
	eor	lr, lr, r3
	eor	r2, r2, r8
	eor	lr, lr, r5
	vmov	s4, lr
	eor	lr, r10, r7
	vmov	s22, lr
	vmov	lr, s3
	eor	r2, r2, r6
	eor	r10, lr, r10
	eor	r2, r2, r10
	eor	r2, r2, r1
	vmov	s23, r2
	vmov	r2, s9
	vmov	s24, r5
	uxth	r5, r2
	vmov	s25, r5
	eor	r5, r10, r9
	vmov	s26, r9
	ldr	r9, [r4, #32]
	eor	r0, r0, r5
	eor	r0, r0, r9
	str	r0, [r4, #32]
	eor	r0, r0, r8
	str	r0, [r4, #96]
	vmov	r0, s0
	eor	r8, r0, ip
	eor	r5, r5, r8
	vmov	s27, r5
	vmov	r5, s21
	uxth	r9, fp
	eor	r5, r5, r9
	eor	r5, r5, r3
	vmov	s21, ip
	vmov	ip, s19
	eor	r9, r9, ip
	eor	r9, r9, r1
	eor	ip, lr, ip
	vmov	s28, r9
	vmov	r9, s18
	eor	r1, r9, r1
	vmov	r9, s20
	eor	r9, r9, r1
	eor	r5, r5, r2
	ldr	lr, [r4, #36]
	eor	r9, r9, ip
	eor	r9, r9, lr
	vmov	lr, s14
	str	r9, [r4, #36]
	eor	r9, r9, r6
	str	r9, [r4, #100]
	eor	ip, lr, ip
	vmov	r9, s6
	vmov	s19, r6
	eor	r6, r9, r7
	eor	r5, r5, r6
	vmov	r3, s25
	eor	r7, r3, r7
	eor	r7, r7, r1
	vmov	s20, r1
	eor	r6, r0, r6
	vmov	r1, s16
	eor	r1, r1, r6
	eor	r5, r5, ip
	eor	r7, r7, ip
	ldr	ip, [r4, #24]
	eor	r1, r1, ip
	str	r1, [r4, #24]
	vmov	ip, s24
	eor	r1, r1, ip
	str	r1, [r4, #88]
	ldr	r1, [r4, #44]
	eor	r5, r5, r1
	str	r5, [r4, #44]
	eor	r5, r5, fp
	ldr	r1, [r4, #16]
	str	r5, [r4, #108]
	eor	r7, r7, r1
	str	r7, [r4, #16]
	eor	r7, r7, r9
	str	r7, [r4, #80]
	uxth	r9, r9
	eor	r9, r9, r3
	eor	r9, r9, fp
	vmov	r3, s12
	uxth	r5, r3
	eor	r5, r5, r10
	vmov	r10, s15
	vmov	r7, s8
	eor	r10, r10, r5
	eor	r7, r7, r5
	eor	r10, r10, r8
	ldr	r5, [r4, #8]
	eor	r9, r9, r2
	eor	r7, r7, r5
	vmov	r1, s1
	str	r7, [r4, #8]
	eor	r7, r7, lr
	ldr	r5, [r4, #12]
	eor	r9, r9, r1
	eor	r10, r10, r5
	str	r10, [r4, #12]
	eor	r10, r10, r3
	str	r10, [r4, #76]
	str	r7, [r4, #72]
	vmov	r5, s5
	vmov	r8, s21
	vmov	r10, s22
	eor	lr, r8, r10
	vmov	r10, s4
	uxth	r7, r5
	eor	r10, r10, lr
	eor	r9, r9, lr
	ldr	lr, [r4, #20]
	eor	r9, r9, lr
	str	r9, [r4, #20]
	eor	r9, r9, r2
	ldr	r2, [r4, #52]
	str	r9, [r4, #84]
	eor	r10, r10, r2
	uxth	r9, r0
	eor	r3, r9, r3
	eor	r7, r7, r9
	vmov	r2, s7
	str	r10, [r4, #52]
	eor	r10, r10, r2
	eor	r3, r3, ip
	eor	r3, r3, fp
	eor	r3, r3, r6
	eor	r7, r7, r2
	vmov	r9, s19
	eor	r7, r7, r9
	vmov	r9, s13
	eor	r7, r7, r9
	vmov	r9, s26
	eor	r7, r7, r9
	str	r10, [r4, #116]
	vmov	r9, s3
	uxth	r10, r9
	eor	r10, r10, r2
	vmov	r2, s27
	ldr	r6, [r4, #4]
	eor	r2, r2, r10
	ldr	fp, [r4, #56]
	eor	r2, r2, fp
	str	r2, [r4, #56]
	eor	r2, r2, r8
	str	r2, [r4, #120]
	uxth	r8, r8
	eor	r8, r8, ip
	vmov	r2, s11
	ldr	fp, [r4, #0]
	eor	r8, r8, r2
	eor	r3, r3, fp
	str	r3, [r4, #0]
	eor	r3, r3, r5
	str	r3, [r4, #64]
	eor	r3, r0, r1
	eor	r5, r5, r3
	vmov	fp, s17
	vmov	r3, s23
	eor	fp, fp, r5
	eor	r7, r7, fp
	eor	r7, r7, r6
	vmov	ip, s28
	str	r7, [r4, #4]
	eor	r7, r7, r0
	eor	r3, r3, r5
	eor	ip, ip, fp
	ldr	r0, [r4, #40]
	vmov	r6, s20
	eor	ip, ip, r0
	eor	r8, r8, r5
	eor	r8, r8, r6
	vmov	r6, s10
	eor	r6, r6, r5
	vmov	r5, s22
	eor	r6, r6, r5
	eor	r8, r8, r10
	str	ip, [r4, #40]
	vmov	r0, s18
	eor	ip, ip, r0
	ldr	r0, [r4, #60]
	str	r7, [r4, #68]
	eor	r8, r8, r0
	ldr	r0, [r4, #48]
	str	r8, [r4, #60]
	eor	r3, r3, r0
	str	r3, [r4, #48]
	eor	r3, r3, r1
	eor	r8, r8, r9
	ldr	r0, [r4, #28]
	str	ip, [r4, #104]
	eor	r6, r6, r0
	str	r6, [r4, #28]
	eor	r6, r6, r2
	str	r3, [r4, #112]
	str	r8, [r4, #124]
	str	r6, [r4, #92]
	add	r4, r4, #128
	ldr	r7, [r4, #68]
	ldr	r9, [r4, #72]
	ldr	ip, [r4, #76]
	ldr	r3, [r4, #80]
	ldr	r6, [r4, #84]
	ldr	r2, [r4, #88]
	ldr	r0, [r4, #92]
	ldr	r1, [r4, #96]
	ldr	r10, [r4, #100]
	ldr	fp, [r4, #104]
	ldr	r5, [r4, #108]
	ldr	r8, [r4, #112]
	vmov	s0, r6
	vmov	s1, fp
	ldr	fp, [r4, #120]
	vmov	s2, r10
	ldr	r10, [r4, #124]
	ldr	lr, [r4, #64]
	vmov	s3, r10
	eor	r10, r9, r5
	vmov	s5, r10
	vmov	s4, r9
	eor	r10, r2, fp
	vmov	s6, fp
	ldr	r6, [r4, #116]
	uxth	r9, r7
	vmov	s7, r1
	uxth	fp, r1
	uxth	r1, lr
	eor	r1, r1, r9
	eor	r1, r1, r0
	eor	r1, r1, r8
	eor	r9, r9, r3
	eor	r9, r9, r2
	vmov	s8, r1
	eor	r9, r9, r6
	vmov	s9, r9
	uxth	r1, r5
	uxth	r9, r8
	eor	r9, r9, lr
	eor	r9, r9, r10
	vmov	s10, r9
	eor	r9, ip, r7
	vmov	s12, r9
	vmov	s13, r7
	vmov	s15, r8
	vmov	s11, r10
	vmov	r9, s2
	uxth	r10, r9
	eor	fp, fp, r10
	vmov	r7, s3
	eor	fp, fp, r7
	vmov	s16, ip
	vmov	s14, fp
	eor	r10, r10, r2
	eor	fp, r3, r7
	uxth	ip, r7
	uxth	r7, r3
	eor	r7, r7, r5
	eor	r7, r7, r6
	uxth	r8, r6
	vmov	s17, r7
	vmov	r3, s1
	uxth	r7, r3
	eor	r7, r7, r1
	vmov	s18, r1
	eor	r7, r7, lr
	vmov	r1, s0
	eor	r7, r7, r1
	eor	r7, r7, r2
	eor	r7, r7, fp
	eor	fp, r0, fp
	vmov	s19, r2
	eor	r8, r8, fp
	vmov	s20, r0
	eor	r2, r6, r9
	vmov	r0, s5
	vmov	s21, r8
	eor	r8, fp, r0
	eor	r0, r2, r0
	vmov	s22, r2
	vmov	s5, r0
	eor	r7, r7, r0
	ldr	r0, [r4, #44]
	eor	r10, r10, r8
	eor	r7, r7, r0
	str	r7, [r4, #44]
	eor	r7, r7, r5
	str	r7, [r4, #108]
	ldr	r7, [r4, #32]
	vmov	r0, s16
	eor	r10, r10, r7
	str	r10, [r4, #32]
	vmov	r7, s7
	eor	r10, r10, r7
	str	r10, [r4, #96]
	uxth	r10, r0
	eor	r10, r10, fp
	eor	r5, r0, r5
	vmov	r2, s6
	uxth	fp, r1
	eor	fp, fp, r2
	vmov	s23, fp
	uxth	fp, r2
	eor	fp, fp, ip
	eor	ip, ip, r3
	vmov	r3, s15
	eor	ip, ip, r3
	vmov	r3, s13
	eor	ip, ip, r3
	eor	ip, ip, r8
	ldr	r8, [r4, #56]
	eor	fp, fp, r6
	eor	ip, ip, r8
	str	ip, [r4, #56]
	eor	ip, ip, r2
	vmov	r8, s3
	str	ip, [r4, #120]
	vmov	r2, s4
	vmov	r3, s9
	eor	ip, r2, r7
	eor	r3, r3, ip
	eor	fp, fp, r8
	vmov	s6, r5
	eor	r3, r3, r5
	ldr	r5, [r4, #0]
	eor	r3, r3, r5
	str	r3, [r4, #0]
	vmov	r5, s12
	eor	r7, r7, r5
	eor	r3, r3, lr
	eor	r5, lr, r5
	str	r3, [r4, #64]
	eor	fp, fp, r5
	uxth	r3, r2
	eor	r3, r3, r2
	eor	r3, r3, r9
	vmov	s4, fp
	vmov	lr, s11
	eor	r3, r3, r5
	eor	r3, r3, lr
	eor	r3, r3, r10
	eor	r10, r1, r10
	ldr	r9, [r4, #12]
	eor	r10, r10, r7
	eor	r3, r3, r9
	str	r3, [r4, #12]
	eor	r3, r3, r0
	str	r3, [r4, #76]
	vmov	r3, s1
	ldr	r9, [r4, #8]
	eor	r0, r0, r3
	eor	r10, r10, r9
	eor	r0, r0, r8
	str	r10, [r4, #8]
	eor	r10, r10, r2
	str	r10, [r4, #72]
	eor	r0, r0, ip
	vmov	r2, s22
	vmov	r9, s15
	eor	ip, r9, ip
	vmov	r8, s17
	vmov	r9, s10
	eor	r5, r5, ip
	vmov	r10, s18
	eor	r0, r0, r2
	vmov	fp, s23
	eor	r8, r8, ip
	eor	r9, r9, ip
	vmov	ip, s21
	eor	r10, r10, r5
	eor	r9, r9, ip
	eor	r8, r8, fp
	eor	r0, r0, fp
	ldr	fp, [r4, #52]
	eor	r9, r9, fp
	str	r9, [r4, #52]
	eor	r9, r9, r6
	str	r9, [r4, #116]
	ldr	r9, [r4, #20]
	eor	r8, r8, r9
	str	r8, [r4, #20]
	eor	r8, r8, r1
	eor	r9, r1, r2
	str	r8, [r4, #84]
	ldr	r8, [r4, #16]
	eor	r1, r1, r3
	eor	r0, r0, r8
	eor	r9, r9, r5
	str	r0, [r4, #16]
	ldr	r8, [r4, #80]
	eor	lr, lr, r1
	eor	r0, r0, r8
	str	r0, [r4, #80]
	vmov	r0, s20
	uxth	r8, r0
	eor	r2, r8, r2
	eor	r2, r2, r7
	ldr	r7, [r4, #24]
	eor	r9, r9, ip
	eor	r2, r2, r7
	vmov	r7, s8
	eor	r7, r7, r1
	vmov	r1, s5
	eor	r7, r7, r1
	vmov	r1, s19
	str	r2, [r4, #24]
	eor	r2, r2, r1
	str	r2, [r4, #88]
	ldr	r2, [r4, #4]
	uxth	r1, r1
	eor	r7, r7, r2
	eor	r1, r1, r8
	eor	r1, r1, r6
	eor	r1, r1, r5
	ldr	r5, [r4, #28]
	str	r7, [r4, #4]
	vmov	r2, s13
	eor	r7, r7, r2
	str	r7, [r4, #68]
	vmov	r2, s14
	eor	r2, r2, lr
	vmov	r7, s6
	eor	lr, r0, lr
	eor	r2, r2, r7
	ldr	r7, [r4, #36]
	eor	r1, r1, r5
	eor	r2, r2, r7
	str	r1, [r4, #28]
	eor	r1, r1, r0
	str	r1, [r4, #92]
	vmov	r0, s4
	str	r2, [r4, #36]
	vmov	r1, s2
	eor	r2, r2, r1
	eor	r10, r10, lr
	eor	r0, r0, lr
	ldr	r1, [r4, #60]
	str	r2, [r4, #100]
	eor	r0, r0, r1
	ldr	r1, [r4, #48]
	str	r0, [r4, #60]
	eor	r9, r9, r1
	vmov	r1, s15
	str	r9, [r4, #48]
	eor	r9, r9, r1
	vmov	r1, s3
	eor	r0, r0, r1
	str	r0, [r4, #124]
	ldr	r0, [r4, #40]
	str	r9, [r4, #112]
	eor	r10, r10, r0
	str	r10, [r4, #40]
	eor	r10, r10, r3
	str	r10, [r4, #104]
	add	r4, r4, #128
	ldr	ip, [r4, #64]
	ldr	lr, [r4, #68]
	ldr	r7, [r4, #72]
	ldr	r6, [r4, #76]
	ldr	r1, [r4, #80]
	ldr	r8, [r4, #84]
	ldr	r0, [r4, #88]
	ldr	r2, [r4, #92]
	ldr	r9, [r4, #96]
	ldr	fp, [r4, #100]
	ldr	r3, [r4, #104]
	ldr	r5, [r4, #108]
	ldr	r10, [r4, #116]
	vmov	s0, r6
	vmov	s1, r10
	ldr	r6, [r4, #112]
	ldr	r10, [r4, #120]
	vmov	s3, r7
	vmov	s2, ip
	ldr	ip, [r4, #124]
	uxth	r7, r0
	vmov	s4, r7
	vmov	s5, r10
	eor	r7, ip, r10
	uxth	r10, lr
	eor	r10, r10, r5
	vmov	s6, r10
	uxth	r10, r6
	vmov	s7, r10
	eor	r10, r1, r9
	eor	r10, r10, ip
	vmov	s8, r10
	eor	r10, r1, lr
	vmov	s9, lr
	eor	r10, r10, r7
	vmov	s10, r10
	vmov	s12, r1
	uxth	r10, r9
	vmov	s11, r9
	eor	r9, r1, r0
	uxth	lr, r1
	vmov	s13, r9
	uxth	r1, fp
	uxth	r9, r8
	eor	lr, lr, r9
	eor	r10, r10, r1
	eor	lr, lr, r6
	vmov	s14, lr
	uxth	lr, ip
	eor	lr, lr, r3
	eor	r10, r10, r0
	eor	r9, r9, r3
	vmov	s15, r3
	vmov	r3, s3
	vmov	s16, ip
	eor	ip, r3, r2
	eor	r9, r9, ip
	eor	r9, r9, r7
	eor	r1, r1, ip
	vmov	s17, r9
	vmov	r9, s2
	vmov	s18, r1
	eor	r1, r9, ip
	vmov	s19, r5
	eor	ip, r5, ip
	vmov	r5, s10
	eor	r5, r5, ip
	vmov	s10, ip
	ldr	ip, [r4, #56]
	eor	r5, r5, lr
	eor	r5, r5, ip
	vmov	ip, s5
	str	r5, [r4, #56]
	eor	r5, r5, ip
	str	r5, [r4, #120]
	vmov	s21, r6
	vmov	r5, s0
	vmov	s20, lr
	uxth	lr, r5
	eor	lr, lr, r1
	eor	r1, r6, r1
	eor	r6, r5, r8
	eor	r10, r10, r6
	vmov	s22, r8
	ldr	r8, [r4, #36]
	eor	r10, r10, r7
	eor	r10, r10, r8
	uxth	r8, ip
	eor	r8, r8, r9
	str	r10, [r4, #36]
	eor	r10, r10, fp
	str	r10, [r4, #100]
	uxth	r10, r3
	eor	ip, r0, ip
	vmov	r9, s18
	eor	r8, r8, r2
	eor	r10, r10, fp
	vmov	r0, s13
	eor	r10, r10, r0
	eor	r10, r10, r7
	eor	r10, r10, lr
	ldr	r7, [r4, #12]
	vmov	s18, r6
	eor	r10, r10, r7
	str	r10, [r4, #12]
	eor	r10, r10, r5
	vmov	r7, s16
	str	r10, [r4, #76]
	eor	r10, r7, r0
	vmov	s5, r10
	eor	r9, r9, r10
	ldr	r10, [r4, #32]
	eor	r9, r9, r10
	str	r9, [r4, #32]
	vmov	r10, s11
	eor	r9, r9, r10
	str	r9, [r4, #96]
	vmov	r9, s9
	eor	r5, r9, r6
	eor	r8, r8, r5
	eor	r8, r8, ip
	vmov	r6, s20
	eor	r8, r8, r6
	ldr	r6, [r4, #60]
	eor	r8, r8, r6
	vmov	r6, s8
	eor	r6, r6, r5
	str	r8, [r4, #60]
	eor	r8, r8, r7
	str	r8, [r4, #124]
	eor	r5, r5, r1
	ldr	r7, [r4, #8]
	eor	r6, r6, lr
	eor	r6, r6, r7
	str	r6, [r4, #8]
	eor	r6, r6, r3
	str	r6, [r4, #72]
	vmov	r8, s1
	vmov	r7, s4
	uxth	r6, r2
	eor	r7, r7, r6
	eor	r6, r6, r9
	eor	r6, r6, r0
	vmov	s4, r6
	vmov	r6, s12
	vmov	r9, s7
	uxth	lr, r8
	eor	r9, r9, lr
	eor	r9, r9, r10
	eor	lr, lr, r6
	eor	r9, r9, r0
	eor	r9, r9, r1
	eor	r10, r10, r8
	ldr	r1, [r4, #52]
	eor	r7, r7, r10
	eor	r9, r9, r1
	vmov	r1, s14
	str	r9, [r4, #52]
	eor	r9, r9, r8
	str	r9, [r4, #116]
	eor	r1, r1, r10
	vmov	r9, s10
	eor	r1, r1, ip
	eor	r1, r1, r9
	ldr	r9, [r4, #28]
	eor	r7, r7, r5
	eor	r7, r7, r9
	str	r7, [r4, #28]
	eor	r7, r7, r2
	ldr	r9, [r4, #20]
	str	r7, [r4, #92]
	eor	r1, r1, r9
	eor	lr, lr, r5
	str	r1, [r4, #20]
	vmov	r7, s22
	eor	r1, r1, r7
	str	r1, [r4, #84]
	eor	r1, fp, r10
	eor	r10, r3, r10
	vmov	r9, s0
	eor	r10, r10, r0
	eor	lr, lr, r1
	eor	r9, r9, r1
	ldr	r0, [r4, #48]
	vmov	r7, s17
	eor	lr, lr, r0
	vmov	r0, s6
	str	lr, [r4, #48]
	ldr	r1, [r4, #0]
	eor	r10, r10, r0
	eor	r10, r10, r1
	vmov	r1, s4
	str	r10, [r4, #0]
	eor	r1, r1, r9
	eor	r7, r7, r9
	vmov	r9, s21
	eor	lr, lr, r9
	str	lr, [r4, #112]
	ldr	lr, [r4, #16]
	eor	r7, r7, lr
	str	r7, [r4, #16]
	eor	r7, r7, r6
	ldr	lr, [r4, #24]
	str	r7, [r4, #80]
	eor	r1, r1, lr
	vmov	lr, s2
	eor	r10, r10, lr
	str	r10, [r4, #64]
	str	r1, [r4, #24]
	ldr	r10, [r4, #88]
	vmov	r6, s18
	eor	r1, r1, r10
	str	r1, [r4, #88]
	uxth	r1, lr
	eor	r1, r1, r8
	eor	r1, r1, r2
	eor	r1, r1, fp
	vmov	r2, s15
	eor	r1, r1, r2
	eor	r1, r1, r9
	eor	r1, r1, r6
	eor	r1, r1, r0
	ldr	r0, [r4, #4]
	ldr	r6, [r4, #40]
	eor	r1, r1, r0
	vmov	r0, s9
	str	r1, [r4, #4]
	eor	r1, r1, r0
	str	r1, [r4, #68]
	vmov	r0, s19
	uxth	r1, r0
	eor	r5, r1, r5
	eor	r5, r5, ip
	eor	r5, r5, r6
	str	r5, [r4, #40]
	eor	r5, r5, r2
	uxth	r2, r2
	eor	r2, r2, r1
	eor	r2, r2, lr
	str	r5, [r4, #104]
	eor	r2, r2, r3
	vmov	r1, s22
	eor	r2, r2, r1
	eor	r2, r2, r8
	vmov	r1, s5
	eor	r2, r2, r1
	ldr	r1, [r4, #44]
	eor	r2, r2, r1
	str	r2, [r4, #44]
	eor	r2, r2, r0
	str	r2, [r4, #108]
	add	r4, r4, #128
	ldr	r0, [r4, #112]
	ldr	r1, [r4, #116]
	ldr	r2, [r4, #120]
	ldr	r3, [r4, #124]
	ldr	r10, [r4, #68]
	ldr	lr, [r4, #72]
	ldr	r9, [r4, #76]
	ldr	r8, [r4, #80]
	ldr	ip, [r4, #84]
	ldr	r6, [r4, #108]
	ldr	r5, [r4, #104]
	vmov	s0, r2
	ldr	r7, [r4, #92]
	ldr	r2, [r4, #88]
	vmov	s3, r5
	vmov	s1, r2
	uxth	r2, r1
	vmov	s2, r2
	ldr	r2, [r4, #100]
	eor	r5, lr, r8
	vmov	s4, r5
	vmov	s11, r8
	uxth	r8, ip
	vmov	s13, r8
	ldr	fp, [r4, #64]
	eor	r5, r10, r1
	vmov	s5, r1
	uxth	r1, r7
	eor	r1, r1, r5
	eor	r5, r7, r5
	vmov	s6, r7
	eor	r7, r6, r5
	vmov	s7, r6
	eor	r6, r0, r7
	vmov	s8, r7
	vmov	s9, r3
	eor	r7, fp, r3
	eor	r3, ip, r2
	vmov	s10, r2
	vmov	s12, ip
	uxth	ip, r10
	eor	r2, r9, r3
	vmov	r8, s3
	vmov	s14, r10
	uxth	r10, r8
	eor	r10, r10, r3
	vmov	s16, r10
	vmov	s15, r3
	eor	r3, r2, r7
	eor	r10, lr, r0
	eor	r10, r10, r5
	vmov	r5, s1
	vmov	s17, r0
	uxth	r0, r5
	eor	r0, r0, r1
	vmov	s18, r0
	uxth	r0, fp
	eor	r0, r0, ip
	eor	r0, r0, fp
	eor	r0, r0, lr
	eor	r7, r9, r7
	eor	r10, r10, r3
	eor	r0, r0, r6
	vmov	s19, r6
	eor	ip, ip, r9
	vmov	r6, s11
	eor	ip, ip, r6
	vmov	s20, r3
	vmov	r6, s7
	uxth	r3, r6
	eor	r6, r8, r2
	eor	r6, r5, r6
	eor	r0, r0, r6
	vmov	s21, r6
	ldr	r6, [r4, #4]
	vmov	r8, s8
	eor	r0, r0, r6
	str	r0, [r4, #4]
	vmov	r6, s14
	eor	r0, r0, r6
	str	r0, [r4, #68]
	vmov	r0, s0
	eor	r6, r6, r0
	vmov	s14, r6
	uxth	r6, r9
	ldr	r9, [r4, #96]
	vmov	s1, lr
	eor	ip, ip, r9
	eor	ip, ip, r8
	ldr	r8, [r4, #0]
	eor	ip, ip, r8
	str	ip, [r4, #0]
	eor	ip, ip, fp
	str	ip, [r4, #64]
	vmov	r8, s10
	uxth	ip, r8
	vmov	s22, ip
	vmov	r8, s4
	eor	ip, r9, r8
	eor	r2, ip, r2
	eor	r2, r2, r1
	vmov	r1, s13
	eor	fp, fp, ip
	eor	r1, r1, ip
	eor	ip, r6, ip
	vmov	s13, r6
	ldr	r6, [r4, #24]
	eor	ip, ip, r7
	eor	r2, r2, r6
	str	r2, [r4, #24]
	eor	r2, r2, r5
	str	r2, [r4, #88]
	eor	r5, r5, r0
	ldr	r2, [r4, #8]
	eor	r3, r3, r5
	eor	ip, ip, r2
	vmov	r2, s16
	str	ip, [r4, #8]
	eor	ip, ip, lr
	str	ip, [r4, #72]
	vmov	s16, fp
	eor	r10, r10, r3
	eor	r2, r2, r3
	ldr	r3, [r4, #40]
	uxth	r6, r9
	eor	r10, r10, r3
	vmov	r3, s3
	str	r10, [r4, #40]
	eor	r10, r10, r3
	str	r10, [r4, #104]
	vmov	r10, s22
	eor	r6, r6, r10
	vmov	ip, s7
	eor	r10, r10, ip
	vmov	lr, s10
	vmov	s3, r2
	eor	r3, r3, r5
	eor	r10, r10, lr
	eor	r6, r6, r9
	vmov	ip, s9
	eor	r10, r10, r3
	eor	r6, r6, ip
	vmov	r2, s21
	eor	r6, r6, r2
	ldr	r2, [r4, #36]
	vmov	fp, s2
	eor	r6, r6, r2
	str	r6, [r4, #36]
	eor	r6, r6, lr
	str	r6, [r4, #100]
	vmov	r2, s5
	eor	r6, r2, r3
	vmov	r2, s20
	eor	r6, r6, r2
	vmov	s20, r5
	ldr	r5, [r4, #16]
	eor	r6, r6, r1
	eor	r6, r6, r5
	eor	r2, fp, r2
	str	r6, [r4, #16]
	vmov	r5, s11
	eor	r6, r6, r5
	uxth	r5, r5
	str	r6, [r4, #80]
	eor	r5, r5, r0
	vmov	r6, s19
	eor	r5, r5, r6
	eor	r5, r5, r1
	ldr	r1, [r4, #20]
	uxth	lr, ip
	eor	r5, r5, r1
	vmov	r1, s12
	str	r5, [r4, #20]
	eor	r5, r5, r1
	str	r5, [r4, #84]
	uxth	r5, r0
	eor	r5, r5, lr
	eor	r5, r5, r1
	eor	r5, r5, r3
	eor	r5, r5, r6
	eor	lr, lr, ip
	eor	r5, r5, r7
	ldr	r1, [r4, #60]
	eor	lr, lr, r8
	eor	r5, r5, r1
	str	r5, [r4, #60]
	eor	r5, r5, ip
	str	r5, [r4, #124]
	vmov	r1, s8
	eor	lr, lr, r1
	vmov	r1, s6
	eor	r8, r1, r8
	eor	r2, r2, r8
	eor	r10, r10, r8
	ldr	r3, [r4, #32]
	ldr	r5, [r4, #48]
	eor	r10, r10, r3
	str	r10, [r4, #32]
	eor	r10, r10, r9
	vmov	r3, s14
	eor	r2, r2, r3
	eor	r2, r2, r5
	ldr	r5, [r4, #56]
	str	r2, [r4, #48]
	eor	lr, lr, r5
	str	lr, [r4, #56]
	eor	lr, lr, r0
	vmov	r0, s17
	eor	r2, r2, r0
	str	r2, [r4, #112]
	uxth	r2, r0
	eor	r2, r2, fp
	str	r10, [r4, #96]
	str	lr, [r4, #120]
	eor	r2, r2, r1
	vmov	r5, s10
	eor	r2, r2, r5
	vmov	r5, s20
	eor	r2, r2, r5
	vmov	r5, s16
	eor	r0, r0, r5
	vmov	r6, s18
	eor	r2, r2, r5
	vmov	r5, s3
	eor	r5, r5, r0
	eor	r6, r6, r0
	ldr	r0, [r4, #52]
	eor	r2, r2, r0
	ldr	r0, [r4, #44]
	str	r2, [r4, #52]
	eor	r5, r5, r0
	ldr	r0, [r4, #28]
	str	r5, [r4, #44]
	eor	r6, r6, r0
	str	r6, [r4, #28]
	vmov	r0, s7
	eor	r5, r5, r0
	eor	r6, r6, r1
	vmov	r0, s5
	eor	r2, r2, r0
	str	r2, [r4, #116]
	vmov	r0, s1
	str	r6, [r4, #92]
	str	r5, [r4, #108]
	vmov	r2, s13
	uxth	r1, r0
	eor	r1, r1, r2
	eor	r1, r1, r0
	vmov	r0, s15
	eor	r1, r1, ip
	eor	r1, r1, r0
	eor	r1, r1, r3
	ldr	r0, [r4, #12]
	eor	r1, r1, r0
	ldr	r0, [r4, #76]
	str	r1, [r4, #12]
	eor	r1, r1, r0
	str	r1, [r4, #76]
	add	r4, r4, #128
	ldr	r0, [r4, #64]
	ldr	ip, [r4, #68]
	ldr	lr, [r4, #72]
	ldr	r2, [r4, #76]
	ldr	r1, [r4, #80]
	ldr	r10, [r4, #84]
	ldr	fp, [r4, #88]
	ldr	r8, [r4, #92]
	ldr	r9, [r4, #96]
	ldr	r5, [r4, #100]
	ldr	r7, [r4, #104]
	ldr	r3, [r4, #108]
	ldr	r6, [r4, #116]
	vmov	s2, r9
	vmov	s0, ip
	vmov	s1, r6
	ldr	r6, [r4, #120]
	ldr	r9, [r4, #124]
	ldr	ip, [r4, #112]
	vmov	s3, r9
	eor	r9, lr, r6
	vmov	s4, r9
	uxth	r9, r0
	vmov	s5, r9
	uxth	r9, ip
	vmov	s6, r9
	uxth	r9, fp
	vmov	s7, r9
	uxth	r9, r8
	vmov	s15, r0
	vmov	r0, s2
	vmov	s8, lr
	eor	r9, r9, lr
	uxth	lr, r6
	vmov	s9, r6
	vmov	s10, lr
	eor	r6, r10, r2
	vmov	s11, r2
	vmov	s12, r10
	eor	lr, r1, r8
	uxth	r10, r3
	vmov	s16, r8
	vmov	s14, r7
	uxth	r2, r5
	vmov	s13, r10
	eor	r10, r2, r7
	vmov	r7, s4
	eor	r10, r10, r7
	eor	r7, fp, r5
	eor	r10, r10, r7
	eor	r8, r0, r6
	vmov	s17, lr
	eor	r10, r10, lr
	ldr	lr, [r4, #32]
	vmov	s20, r6
	eor	r10, r10, lr
	str	r10, [r4, #32]
	eor	r10, r10, r0
	str	r10, [r4, #96]
	vmov	r10, s3
	eor	lr, r10, r7
	uxth	r10, r0
	eor	r10, r10, r2
	eor	r2, fp, ip
	vmov	s18, r2
	uxth	r2, r1
	eor	r10, r10, r3
	eor	r2, r2, fp
	eor	r10, r10, r6
	vmov	s19, r2
	vmov	r2, s0
	vmov	r6, s1
	vmov	s21, r3
	eor	r3, r2, r6
	eor	r8, r8, r3
	eor	r8, r8, r7
	ldr	r6, [r4, #24]
	eor	r8, r8, r9
	eor	r8, r8, r6
	eor	r6, r0, lr
	str	r8, [r4, #24]
	eor	r8, r8, fp
	str	r8, [r4, #88]
	eor	r10, r10, r6
	ldr	r8, [r4, #36]
	vmov	s25, r6
	eor	r10, r10, r8
	str	r10, [r4, #36]
	eor	r10, r10, r5
	str	r10, [r4, #100]
	eor	r0, r1, r0
	vmov	s2, r1
	eor	r8, ip, r3
	vmov	fp, s4
	vmov	r10, s21
	eor	ip, r10, fp
	vmov	r1, s20
	eor	fp, fp, r1
	eor	r5, r5, fp
	vmov	s4, r5
	vmov	s23, fp
	vmov	r1, s15
	vmov	r5, s16
	vmov	s22, lr
	eor	lr, r1, r5
	vmov	s24, ip
	vmov	fp, s12
	eor	ip, fp, r8
	vmov	r6, s7
	eor	r6, r6, ip
	vmov	s7, ip
	uxth	ip, r2
	vmov	r2, s5
	eor	r2, r2, ip
	eor	r2, r2, r7
	eor	ip, ip, r5
	eor	ip, ip, r10
	eor	ip, ip, r3
	eor	r3, lr, r0
	eor	r6, r6, r3
	eor	r6, r6, r9
	ldr	r7, [r4, #28]
	eor	ip, ip, r0
	eor	r6, r6, r7
	str	r6, [r4, #28]
	eor	r6, r6, r5
	ldr	r5, [r4, #0]
	str	r6, [r4, #92]
	eor	ip, ip, r5
	str	ip, [r4, #0]
	eor	ip, ip, r1
	vmov	r5, s14
	str	ip, [r4, #64]
	uxth	r6, r5
	vmov	r7, s13
	eor	r6, r6, r7
	eor	r6, r6, r1
	eor	r6, r6, fp
	eor	r7, r7, r8
	vmov	r1, s25
	eor	r7, r7, r1
	vmov	r1, s24
	eor	r6, r6, r0
	eor	r6, r6, r1
	eor	r8, r8, r1
	vmov	r1, s18
	eor	r6, r6, r1
	ldr	r9, [r4, #44]
	eor	ip, r5, lr
	eor	r6, r6, r9
	str	r6, [r4, #44]
	eor	r6, r6, r10
	str	r6, [r4, #108]
	vmov	r6, s8
	uxth	r9, r6
	vmov	s5, r9
	eor	r10, r10, ip
	vmov	r9, s23
	eor	r9, r9, ip
	eor	r2, r2, r10
	vmov	ip, s7
	eor	r2, r2, ip
	ldr	ip, [r4, #4]
	eor	r7, r7, r9
	eor	r2, r2, ip
	vmov	ip, s0
	str	r2, [r4, #4]
	eor	r2, r2, ip
	str	r2, [r4, #68]
	ldr	r2, [r4, #40]
	eor	r7, r7, r2
	str	r7, [r4, #40]
	eor	r7, r7, r5
	vmov	r2, s1
	str	r7, [r4, #104]
	uxth	r5, r2
	vmov	r7, s6
	eor	r7, r7, r5
	eor	r7, r7, r6
	vmov	r6, s22
	eor	r7, r7, r6
	eor	r7, r7, r3
	eor	r5, r5, ip
	vmov	r3, s2
	eor	r5, r5, r3
	eor	r5, r5, lr
	ldr	lr, [r4, #52]
	eor	r6, r2, r6
	eor	r7, r7, lr
	str	r7, [r4, #52]
	eor	r7, r7, r2
	str	r7, [r4, #116]
	vmov	r2, s4
	ldr	r7, [r4, #48]
	eor	r5, r5, r2
	eor	r5, r5, r7
	str	r5, [r4, #48]
	ldr	r7, [r4, #112]
	eor	r5, r5, r7
	str	r5, [r4, #112]
	uxth	r5, fp
	eor	r5, r5, r0
	vmov	r7, s19
	eor	r6, r6, r5
	eor	r7, r7, r5
	eor	r6, r6, r9
	vmov	r5, s11
	ldr	r9, [r4, #16]
	eor	r0, r5, r0
	eor	r6, r6, r9
	str	r6, [r4, #16]
	eor	r6, r6, r3
	eor	r7, r7, r8
	ldr	r3, [r4, #20]
	str	r6, [r4, #80]
	eor	r7, r7, r3
	vmov	r3, s3
	str	r7, [r4, #20]
	eor	r7, r7, fp
	str	r7, [r4, #84]
	vmov	fp, s20
	uxth	r6, r3
	vmov	r7, s10
	eor	r7, r7, r6
	eor	r7, r7, ip
	vmov	r9, s9
	eor	r7, r7, r9
	eor	r7, r7, fp
	eor	r7, r7, r10
	eor	r7, r7, r1
	ldr	r1, [r4, #60]
	eor	r6, r6, r3
	eor	r7, r7, r1
	str	r7, [r4, #60]
	vmov	r1, s17
	eor	r6, r6, r1
	eor	r7, r7, r3
	ldr	r1, [r4, #56]
	eor	r6, r6, r8
	eor	r6, r6, r1
	str	r6, [r4, #56]
	uxth	r1, r5
	eor	r1, r1, r3
	eor	r6, r6, r9
	vmov	r3, s5
	eor	r3, r3, r1
	eor	r0, r0, r1
	str	r6, [r4, #120]
	eor	r3, r3, r2
	ldr	r1, [r4, #12]
	str	r7, [r4, #124]
	eor	r3, r3, r1
	str	r3, [r4, #12]
	ldr	r1, [r4, #8]
	eor	r3, r3, r5
	eor	r0, r0, r1
	str	r0, [r4, #8]
	vmov	r1, s8
	eor	r0, r0, r1
	str	r3, [r4, #76]
	str	r0, [r4, #72]
	add	r4, r4, #128
	ldr	r7, [r4, #64]
	ldr	r8, [r4, #68]
	ldr	r9, [r4, #72]
	ldr	r10, [r4, #76]
	ldr	fp, [r4, #80]
	ldr	ip, [r4, #84]
	ldr	lr, [r4, #88]
	ldr	r2, [r4, #92]
	ldr	r3, [r4, #96]
	ldr	r0, [r4, #100]
	ldr	r6, [r4, #104]
	vmov	s0, r10
	ldr	r5, [r4, #112]
	ldr	r1, [r4, #116]
	vmov	s2, fp
	ldr	fp, [r4, #124]
	vmov	s1, r9
	ldr	r9, [r4, #120]
	vmov	s3, fp
	eor	fp, r7, r9
	vmov	s4, fp
	eor	fp, r2, r1
	vmov	s6, r9
	eor	r9, r5, fp
	vmov	s7, fp
	uxth	fp, r1
	vmov	s8, fp
	uxth	fp, ip
	vmov	s9, fp
	ldr	r10, [r4, #108]
	vmov	s5, r2
	uxth	r2, r10
	eor	fp, ip, lr
	eor	r2, r2, fp
	vmov	s10, ip
	uxth	ip, r7
	vmov	s11, r7
	uxth	r7, r8
	eor	ip, ip, r7
	eor	ip, ip, r6
	eor	r7, r7, r10
	eor	ip, ip, r9
	vmov	s12, r9
	vmov	s13, r0
	uxth	r9, r0
	uxth	r0, r6
	vmov	s15, r6
	vmov	s14, r5
	eor	r0, r0, r5
	uxth	r5, r3
	eor	r5, r5, r9
	eor	r5, r5, fp
	eor	fp, r10, fp
	eor	ip, ip, fp
	eor	fp, r8, fp
	vmov	s17, r5
	vmov	s16, lr
	eor	r9, r9, lr
	vmov	lr, s6
	eor	r9, r9, lr
	vmov	r6, s2
	vmov	s18, fp
	vmov	r5, s1
	eor	fp, r5, r6
	vmov	r6, s4
	eor	r0, r0, fp
	eor	r0, r0, r6
	eor	r0, r0, r2
	vmov	s19, r2
	ldr	r2, [r4, #44]
	ldr	r6, [r4, #32]
	eor	r0, r0, r2
	str	r0, [r4, #44]
	eor	r0, r0, r10
	str	r0, [r4, #108]
	vmov	r0, s5
	uxth	r2, r0
	eor	r2, r2, r1
	eor	r1, r3, fp
	vmov	s20, r2
	eor	r2, r0, fp
	eor	r9, r9, r2
	eor	r9, r9, r6
	str	r9, [r4, #32]
	vmov	r6, s8
	eor	fp, r6, fp
	eor	r9, r9, r3
	vmov	r6, s7
	str	r9, [r4, #96]
	eor	fp, fp, r6
	eor	r6, r6, r1
	eor	r7, r7, r6
	vmov	r9, s12
	vmov	s7, r7
	eor	r7, r5, r9
	vmov	r9, s3
	vmov	s21, r1
	uxth	r1, r9
	eor	r10, r1, r10
	eor	r10, r10, r8
	eor	r10, r10, r9
	eor	r10, r10, r2
	ldr	r2, [r4, #56]
	vmov	s22, r8
	eor	r10, r10, r2
	str	r10, [r4, #56]
	eor	r10, r10, lr
	str	r10, [r4, #120]
	vmov	r10, s13
	vmov	r2, s0
	eor	r8, r2, r10
	eor	fp, fp, r8
	eor	ip, ip, r8
	vmov	s24, r8
	vmov	s25, fp
	vmov	r8, s2
	vmov	s23, ip
	uxth	ip, r8
	vmov	fp, s9
	eor	ip, ip, fp
	eor	ip, ip, lr
	uxth	lr, lr
	eor	lr, lr, r1
	eor	lr, lr, r0
	eor	fp, fp, r10
	vmov	r1, s18
	eor	ip, ip, r3
	eor	fp, fp, r6
	eor	ip, ip, r1
	eor	lr, lr, r1
	vmov	s6, r3
	ldr	r1, [r4, #20]
	eor	ip, ip, r7
	eor	ip, ip, r1
	str	ip, [r4, #20]
	vmov	r1, s10
	eor	ip, ip, r1
	str	ip, [r4, #84]
	uxth	ip, r2
	uxth	r6, r5
	eor	r6, r6, ip
	eor	r6, r6, r5
	vmov	r0, s21
	eor	r6, r6, r1
	eor	r6, r6, r9
	eor	r6, r6, r10
	vmov	r3, s4
	eor	ip, ip, r0
	ldr	r5, [r4, #12]
	eor	r6, r6, r3
	eor	r6, r6, r5
	str	r6, [r4, #12]
	eor	r6, r6, r2
	eor	r2, r2, r9
	str	r6, [r4, #76]
	vmov	r5, s17
	eor	ip, ip, r2
	eor	r3, r3, r2
	eor	r5, r5, r2
	ldr	r2, [r4, #36]
	vmov	r6, s22
	eor	r5, r5, r2
	str	r5, [r4, #36]
	eor	r5, r5, r10
	str	r5, [r4, #100]
	vmov	r2, s15
	eor	r5, r2, r3
	eor	r3, r6, r3
	eor	r3, r3, r7
	vmov	r7, s19
	eor	r3, r3, r7
	eor	fp, fp, r5
	eor	lr, lr, r5
	ldr	r5, [r4, #60]
	vmov	r7, s8
	eor	lr, lr, r5
	ldr	r5, [r4, #16]
	str	lr, [r4, #60]
	eor	fp, fp, r5
	eor	lr, lr, r9
	str	fp, [r4, #16]
	eor	fp, fp, r8
	ldr	r5, [r4, #40]
	str	lr, [r4, #124]
	eor	r3, r3, r5
	str	r3, [r4, #40]
	eor	r3, r3, r2
	str	r3, [r4, #104]
	ldr	r2, [r4, #0]
	vmov	r3, s7
	eor	r3, r3, r2
	str	fp, [r4, #80]
	str	r3, [r4, #0]
	vmov	r2, s11
	eor	r3, r3, r2
	str	r3, [r4, #64]
	vmov	r3, s14
	uxth	r5, r3
	eor	r5, r5, r7
	eor	r5, r5, r2
	eor	r2, r2, r6
	eor	ip, ip, r2
	eor	r1, r1, r2
	vmov	r2, s25
	ldr	r7, [r4, #8]
	eor	r2, r2, r1
	eor	ip, ip, r7
	vmov	r7, s16
	eor	r5, r5, r7
	eor	r5, r5, r10
	eor	r5, r5, r0
	vmov	r8, s12
	eor	r5, r5, r8
	ldr	r8, [r4, #52]
	str	ip, [r4, #8]
	eor	r5, r5, r8
	vmov	r8, s24
	eor	r0, r6, r0
	eor	r0, r0, r8
	vmov	r8, s1
	eor	ip, ip, r8
	vmov	r9, s20
	str	r5, [r4, #52]
	ldr	r10, [r4, #24]
	eor	r0, r0, r9
	eor	r0, r0, r10
	str	r0, [r4, #24]
	eor	r0, r0, r7
	uxth	r7, r7
	str	r0, [r4, #88]
	eor	r7, r7, r8
	ldr	r0, [r4, #48]
	str	ip, [r4, #72]
	eor	r2, r2, r0
	str	r2, [r4, #48]
	eor	r2, r2, r3
	str	r2, [r4, #112]
	eor	r7, r7, r3
	vmov	r0, s6
	eor	r7, r7, r0
	eor	r7, r7, r1
	ldr	r0, [r4, #116]
	eor	r7, r7, r9
	eor	r5, r5, r0
	ldr	r0, [r4, #28]
	str	r5, [r4, #116]
	eor	r7, r7, r0
	str	r7, [r4, #28]
	vmov	r0, s5
	eor	r7, r7, r0
	vmov	r1, s23
	ldr	r0, [r4, #4]
	str	r7, [r4, #92]
	eor	r1, r1, r0
	str	r1, [r4, #4]
	eor	r1, r1, r6
	str	r1, [r4, #68]
	add	r4, r4, #128
	ldr	r10, [r4, #68]
	ldr	fp, [r4, #72]
	ldr	ip, [r4, #76]
	ldr	lr, [r4, #80]
	ldr	r7, [r4, #84]
	ldr	r3, [r4, #88]
	ldr	r2, [r4, #92]
	ldr	r8, [r4, #96]
	ldr	r5, [r4, #100]
	ldr	r6, [r4, #104]
	ldr	r1, [r4, #108]
	vmov	s2, fp
	vmov	s1, r1
	vmov	s0, r7
	ldr	r1, [r4, #120]
	ldr	fp, [r4, #124]
	ldr	r0, [r4, #116]
	ldr	r7, [r4, #112]
	vmov	s3, fp
	uxth	fp, r7
	vmov	s4, fp
	eor	fp, ip, r6
	vmov	s7, fp
	ldr	r9, [r4, #64]
	vmov	s5, r7
	eor	r7, r9, r1
	vmov	s6, r7
	uxth	r7, r8
	vmov	s8, r8
	uxth	r8, r3
	uxth	fp, r2
	eor	r8, r8, fp
	eor	fp, fp, r3
	eor	fp, fp, r5
	eor	r8, r8, r9
	vmov	s10, r3
	eor	r8, r8, r2
	eor	r8, r8, r10
	vmov	s12, fp
	eor	fp, ip, r10
	vmov	s13, fp
	vmov	s9, r8
	vmov	s11, r2
	eor	r3, lr, r2
	vmov	r2, s2
	eor	r8, r2, r0
	uxth	fp, r10
	vmov	s14, r10
	uxth	r10, r0
	eor	r10, r10, r3
	vmov	s15, r0
	uxth	r0, r5
	eor	r7, r7, r0
	vmov	s17, r10
	eor	r10, r9, r8
	vmov	s18, r10
	uxth	r10, r6
	eor	r10, r10, r2
	eor	r10, r10, lr
	vmov	s19, r10
	uxth	r10, r9
	eor	r10, r10, fp
	eor	r10, r10, r8
	vmov	s21, r10
	vmov	r10, s12
	vmov	s12, r6
	vmov	s16, r1
	eor	r0, r0, r1
	vmov	r1, s3
	eor	r7, r7, r1
	eor	fp, fp, ip
	vmov	r1, s1
	vmov	s20, ip
	vmov	ip, s8
	eor	r8, ip, r8
	eor	fp, fp, r1
	eor	fp, fp, r8
	eor	fp, fp, r3
	eor	r3, r2, r3
	vmov	r6, s13
	eor	r10, r10, r8
	eor	r10, r10, r6
	ldr	r6, [r4, #24]
	vmov	s23, r3
	eor	r10, r10, r6
	vmov	r6, s10
	str	r10, [r4, #24]
	eor	r10, r10, r6
	str	r10, [r4, #88]
	ldr	r10, [r4, #0]
	eor	fp, fp, r10
	str	fp, [r4, #0]
	eor	fp, fp, r9
	eor	r9, r6, r1
	eor	r0, r0, r9
	eor	r0, r0, r3
	ldr	r10, [r4, #32]
	str	fp, [r4, #64]
	eor	r0, r0, r10
	str	r0, [r4, #32]
	eor	r0, r0, ip
	str	r0, [r4, #96]
	vmov	r10, s0
	eor	fp, r10, r9
	vmov	s22, r9
	uxth	r0, lr
	vmov	r1, s7
	eor	r7, r7, fp
	ldr	r9, [r4, #36]
	eor	r7, r7, r1
	eor	r7, r7, r9
	str	r7, [r4, #36]
	eor	r7, r7, r5
	str	r7, [r4, #100]
	uxth	r9, r10
	eor	r0, r0, r9
	eor	r9, r9, lr
	uxth	r7, r2
	eor	r0, r0, r10
	eor	r9, r9, r8
	vmov	r3, s5
	eor	r8, r3, r8
	eor	r0, r0, r8
	vmov	s24, r0
	vmov	r0, s9
	eor	r6, r6, r8
	eor	r0, r0, r8
	ldr	r8, [r4, #28]
	vmov	s9, r6
	eor	r0, r0, r8
	vmov	r6, s20
	uxth	r1, r6
	eor	r7, r7, r1
	eor	r1, r1, lr
	eor	r1, r1, ip
	vmov	ip, s3
	vmov	r8, s11
	str	r0, [r4, #28]
	eor	r0, r0, r8
	str	r0, [r4, #92]
	vmov	r0, s12
	eor	r8, r8, r0
	vmov	r0, s21
	eor	r0, r0, r8
	eor	r7, r7, r2
	eor	r1, r1, ip
	vmov	r6, s13
	eor	r1, r1, r6
	eor	r6, r10, r6
	ldr	lr, [r4, #8]
	eor	r8, r6, r8
	eor	r1, r1, lr
	str	r1, [r4, #8]
	eor	r1, r1, r2
	eor	r2, r5, r3
	eor	fp, fp, r2
	str	r1, [r4, #72]
	vmov	r1, s18
	eor	r7, r7, r6
	eor	r1, r1, r6
	eor	r5, r5, ip
	eor	r0, r0, fp
	ldr	r2, [r4, #4]
	eor	r1, r1, r5
	eor	r0, r0, r2
	str	r0, [r4, #4]
	vmov	r2, s14
	eor	r0, r0, r2
	str	r0, [r4, #68]
	vmov	r0, s6
	eor	r5, r0, r5
	eor	r7, r7, r5
	ldr	r6, [r4, #12]
	ldr	lr, [r4, #16]
	eor	r7, r7, r6
	vmov	r6, s4
	eor	r9, r9, r5
	eor	r6, r6, r5
	vmov	r5, s7
	eor	r9, r9, r5
	eor	r9, r9, lr
	vmov	r5, s17
	eor	r1, r1, r5
	str	r7, [r4, #12]
	str	r9, [r4, #16]
	ldr	lr, [r4, #80]
	eor	r9, r9, lr
	str	r9, [r4, #80]
	vmov	r9, s20
	eor	r7, r7, r9
	str	r7, [r4, #76]
	vmov	r7, s9
	eor	r6, r6, r7
	eor	r6, r6, r5
	ldr	r5, [r4, #52]
	eor	r7, ip, r7
	eor	r6, r6, r5
	ldr	r5, [r4, #48]
	str	r6, [r4, #52]
	eor	r1, r1, r5
	str	r1, [r4, #48]
	vmov	r5, s15
	eor	r6, r6, r5
	eor	r1, r1, r3
	uxth	r9, ip
	str	r1, [r4, #112]
	eor	r3, r9, r3
	vmov	r1, s16
	str	r6, [r4, #116]
	uxth	r6, r1
	eor	r6, r6, r9
	eor	r6, r6, r5
	vmov	r5, s23
	eor	r3, r3, ip
	eor	r3, r3, r5
	vmov	r5, s22
	eor	r6, r6, r0
	eor	r6, r6, r5
	ldr	r5, [r4, #60]
	eor	r6, r6, r8
	eor	r6, r6, r5
	str	r6, [r4, #60]
	eor	r6, r6, ip
	str	r6, [r4, #124]
	vmov	r5, s1
	uxth	r6, r5
	eor	r6, r6, r0
	vmov	r0, s19
	eor	r7, r7, r6
	eor	r0, r0, r6
	ldr	r6, [r4, #40]
	eor	r7, r7, r8
	eor	r7, r7, r6
	eor	r0, r0, fp
	vmov	r6, s12
	str	r7, [r4, #40]
	eor	r7, r7, r6
	ldr	r6, [r4, #44]
	str	r7, [r4, #104]
	eor	r0, r0, r6
	str	r0, [r4, #44]
	eor	r0, r0, r5
	str	r0, [r4, #108]
	eor	r5, r5, r1
	eor	r2, r2, r5
	vmov	r0, s24
	eor	r3, r3, r2
	eor	r0, r0, r2
	ldr	r2, [r4, #20]
	eor	r0, r0, r2
	ldr	r2, [r4, #56]
	str	r0, [r4, #20]
	eor	r3, r3, r2
	eor	r0, r0, r10
	str	r3, [r4, #56]
	eor	r3, r3, r1
	str	r0, [r4, #84]
	str	r3, [r4, #120]
	add	r4, r4, #128
	ldr	r0, [r4, #72]
	ldr	r1, [r4, #76]
	ldr	r2, [r4, #80]
	ldr	r3, [r4, #84]
	ldr	r5, [r4, #88]
	ldr	r6, [r4, #92]
	ldr	r7, [r4, #96]
	ldr	r8, [r4, #100]
	ldr	r9, [r4, #104]
	ldr	r10, [r4, #108]
	ldr	fp, [r4, #112]
	ldr	ip, [r4, #116]
	ldr	lr, [r4, #120]
	vmov	s0, r5
	ldr	r5, [r4, #124]
	vmov	s1, fp
	vmov	s2, ip
	uxth	fp, r8
	uxth	ip, r7
	eor	ip, ip, fp
	eor	fp, fp, r2
	eor	fp, fp, lr
	eor	ip, ip, r3
	vmov	s3, fp
	eor	ip, ip, r7
	vmov	s4, r7
	eor	ip, ip, r8
	ldr	r7, [r4, #68]
	ldr	fp, [r4, #64]
	vmov	s5, r7
	uxth	r7, r6
	eor	r7, r7, r6
	vmov	s6, ip
	eor	ip, r8, r7
	vmov	s9, r7
	vmov	s7, ip
	uxth	r7, r0
	vmov	s12, r7
	uxth	ip, r9
	vmov	s8, r9
	uxth	r9, r5
	vmov	s10, r5
	uxth	r5, r10
	eor	ip, ip, r5
	eor	r5, r5, fp
	eor	ip, ip, r2
	eor	r5, r5, r1
	vmov	s11, r5
	eor	ip, ip, r10
	vmov	r5, s2
	eor	ip, ip, r5
	uxth	r5, fp
	eor	r5, r5, r8
	vmov	s14, r9
	vmov	s13, r6
	eor	r7, r0, r6
	eor	r6, r9, r2
	vmov	r9, s1
	eor	r6, r6, r9
	eor	r6, r6, r7
	vmov	s15, r6
	uxth	r6, r3
	vmov	s16, r6
	vmov	s18, r0
	vmov	s17, r2
	eor	r0, fp, r9
	vmov	fp, s0
	ldr	r2, [r4, #12]
	ldr	r6, [r4, #8]
	vmov	s19, r10
	eor	r9, r10, fp
	eor	r10, r3, r0
	vmov	s20, r3
	eor	ip, ip, r10
	eor	r5, r5, r10
	vmov	s21, r10
	vmov	r10, s6
	eor	r3, r1, lr
	eor	r10, r10, r3
	eor	r10, r10, r9
	vmov	s6, r9
	ldr	r9, [r4, #36]
	eor	r10, r10, r9
	str	r10, [r4, #36]
	eor	r10, r10, r8
	str	r10, [r4, #100]
	vmov	r10, s12
	uxth	r9, r1
	eor	r10, r10, r9
	vmov	s12, r0
	vmov	r0, s10
	eor	r10, r10, r0
	eor	r8, r8, r7
	eor	r10, r10, r8
	eor	r10, r10, r3
	eor	r10, r10, r2
	eor	r2, fp, r0
	str	r10, [r4, #12]
	eor	r10, r10, r1
	str	r10, [r4, #76]
	uxth	r0, fp
	eor	r0, r0, fp
	vmov	fp, s9
	eor	r0, r0, fp
	eor	r9, r9, r1
	vmov	r10, s4
	eor	r8, r2, r8
	eor	r2, r10, r2
	eor	r9, r9, r2
	eor	r9, r9, r6
	eor	ip, ip, r2
	str	r9, [r4, #8]
	vmov	r2, s18
	eor	r9, r9, r2
	eor	r2, r2, lr
	str	r9, [r4, #72]
	eor	ip, ip, r2
	ldr	r6, [r4, #44]
	vmov	s18, r2
	eor	ip, ip, r6
	vmov	r2, s5
	str	ip, [r4, #44]
	vmov	r6, s19
	eor	ip, ip, r6
	uxth	fp, r2
	eor	fp, fp, r6
	str	ip, [r4, #108]
	vmov	r9, s2
	uxth	ip, r9
	eor	r7, ip, r7
	eor	r7, r7, r3
	vmov	s22, r7
	eor	r7, r2, r9
	eor	r5, r5, fp
	vmov	s9, r0
	vmov	r6, s1
	uxth	r0, r6
	eor	r0, r0, ip
	vmov	ip, s17
	vmov	r6, s12
	eor	r0, r0, ip
	eor	r0, r0, r6
	eor	r0, r0, r8
	ldr	r6, [r4, #52]
	eor	r0, r0, r6
	str	r0, [r4, #52]
	eor	r0, r0, r9
	str	r0, [r4, #116]
	vmov	r0, s8
	eor	r8, r0, r8
	vmov	r6, s11
	vmov	r9, s3
	eor	r6, r6, r8
	eor	r3, r3, r8
	eor	r9, r9, r8
	ldr	r8, [r4, #32]
	eor	r9, r9, r8
	str	r9, [r4, #32]
	eor	r9, r9, r10
	str	r9, [r4, #96]
	eor	r10, r10, r7
	eor	r7, r0, r7
	vmov	r8, s15
	eor	r8, r8, r7
	eor	r5, r5, r7
	ldr	r7, [r4, #4]
	vmov	r9, s7
	eor	r5, r5, r7
	str	r5, [r4, #4]
	eor	r5, r5, r2
	ldr	r7, [r4, #56]
	str	r5, [r4, #68]
	eor	r8, r8, r7
	str	r8, [r4, #56]
	eor	r8, r8, lr
	str	r8, [r4, #120]
	vmov	r5, s16
	eor	r5, r5, r10
	vmov	r7, s14
	uxth	lr, lr
	eor	lr, lr, r7
	eor	lr, lr, r2
	eor	lr, lr, r1
	vmov	r1, s13
	eor	r3, r3, r5
	eor	lr, lr, r1
	vmov	r2, s21
	eor	lr, lr, r2
	vmov	r7, s6
	eor	lr, lr, r7
	ldr	r8, [r4, #60]
	eor	lr, lr, r8
	ldr	r8, [r4, #16]
	str	lr, [r4, #60]
	eor	r3, r3, r8
	vmov	r8, s10
	eor	lr, lr, r8
	str	r3, [r4, #16]
	eor	r3, r3, ip
	str	r3, [r4, #80]
	vmov	r3, s20
	eor	r8, r3, r10
	eor	r10, ip, r10
	eor	r2, r2, r10
	str	lr, [r4, #124]
	eor	r9, r9, r8
	eor	r6, r6, r8
	ldr	r8, [r4, #40]
	eor	r10, r10, fp
	eor	r6, r6, r8
	str	r6, [r4, #40]
	eor	r6, r6, r0
	ldr	r0, [r4, #24]
	str	r6, [r4, #104]
	eor	r9, r9, r0
	vmov	r0, s9
	vmov	r6, s22
	str	r9, [r4, #24]
	eor	r0, r0, r2
	eor	r6, r6, r2
	ldr	r2, [r4, #28]
	uxth	ip, ip
	eor	r0, r0, r2
	str	r0, [r4, #28]
	vmov	r2, s0
	eor	r9, r9, r2
	eor	r0, r0, r1
	str	r0, [r4, #92]
	vmov	r0, s12
	eor	ip, ip, r0
	str	r9, [r4, #88]
	vmov	r0, s18
	eor	ip, ip, r7
	eor	ip, ip, r0
	ldr	r0, [r4, #48]
	eor	ip, ip, r5
	eor	r6, r6, r0
	vmov	r0, s1
	str	r6, [r4, #48]
	eor	r6, r6, r0
	ldr	r0, [r4, #20]
	str	r6, [r4, #112]
	eor	ip, ip, r0
	str	ip, [r4, #20]
	eor	ip, ip, r3
	ldr	r0, [r4, #0]
	str	ip, [r4, #84]
	eor	r10, r10, r0
	str	r10, [r4, #0]
	ldr	r0, [r4, #64]
	eor	r10, r10, r0
	str	r10, [r4, #64]
	add	r4, r4, #128
	ldr	r0, [r4, #108]
	ldr	r1, [r4, #112]
	ldr	r2, [r4, #116]
	ldr	r3, [r4, #120]
	ldr	r5, [r4, #124]
	ldr	r6, [r4, #72]
	ldr	r7, [r4, #76]
	ldr	r8, [r4, #80]
	ldr	r9, [r4, #84]
	ldr	r10, [r4, #88]
	ldr	fp, [r4, #92]
	ldr	ip, [r4, #96]
	ldr	lr, [r4, #100]
	vmov	s0, r1
	vmov	s1, r8
	ldr	r8, [r4, #64]
	vmov	s2, r9
	ldr	r1, [r4, #104]
	vmov	s3, r0
	eor	r0, r7, r1
	vmov	s4, r0
	uxth	r0, r5
	ldr	r9, [r4, #68]
	vmov	s5, r0
	eor	r0, r9, r2
	vmov	s6, r2
	uxth	r2, r8
	vmov	s7, r8
	eor	r8, lr, r10
	vmov	s8, r10
	eor	r10, ip, r0
	vmov	s9, r0
	eor	r0, r5, r8
	vmov	s10, r8
	vmov	s11, r3
	eor	r8, r6, r3
	uxth	r3, r7
	eor	r3, r3, r5
	vmov	s12, r5
	eor	r5, fp, r8
	vmov	s14, fp
	vmov	s13, r0
	eor	r8, r8, r0
	vmov	r0, s3
	uxth	fp, r0
	vmov	s15, fp
	vmov	r0, s2
	eor	fp, r7, r0
	vmov	s16, fp
	uxth	fp, r9
	eor	r2, r2, fp
	eor	r2, r2, r6
	eor	fp, fp, r7
	eor	r2, r2, lr
	eor	fp, fp, r10
	vmov	s17, fp
	eor	r2, r2, r1
	uxth	fp, r0
	vmov	s21, r2
	eor	fp, fp, r10
	vmov	s18, r10
	vmov	r10, s4
	eor	r10, r10, fp
	vmov	s4, fp
	eor	r10, r10, r8
	ldr	fp, [r4, #16]
	vmov	s19, r6
	eor	r10, r10, fp
	str	r10, [r4, #16]
	vmov	fp, s1
	eor	r10, r10, fp
	str	r10, [r4, #80]
	uxth	r10, r6
	eor	r10, r10, r9
	eor	r10, r10, lr
	eor	r10, r10, r5
	eor	r10, r10, r3
	ldr	r6, [r4, #12]
	vmov	r2, s11
	eor	r10, r10, r6
	str	r10, [r4, #12]
	eor	r10, r10, r7
	str	r10, [r4, #76]
	eor	r7, r7, ip
	vmov	r6, s8
	eor	r7, r7, r6
	eor	r7, r7, r3
	vmov	s20, r7
	vmov	r10, s0
	vmov	r3, s7
	eor	r6, r3, r10
	uxth	r10, lr
	vmov	r7, s9
	vmov	r3, s16
	eor	r9, r7, r3
	uxth	r7, ip
	eor	r7, r7, ip
	eor	r7, r7, r2
	vmov	r2, s10
	eor	r7, r7, r2
	eor	r10, r10, r1
	eor	r7, r7, r3
	vmov	r2, s12
	eor	r3, r2, r3
	vmov	s16, r3
	eor	r7, r7, r10
	ldr	r3, [r4, #36]
	vmov	r2, s6
	eor	r7, r7, r3
	str	r7, [r4, #36]
	eor	r7, r7, lr
	str	r7, [r4, #100]
	ldr	r3, [r4, #0]
	vmov	lr, s15
	uxth	r7, r1
	eor	r7, r7, lr
	eor	r7, r7, ip
	eor	r7, r7, r2
	vmov	r2, s14
	eor	lr, lr, r2
	vmov	r2, s13
	eor	lr, lr, r2
	eor	r2, r5, r2
	vmov	s13, r5
	eor	lr, lr, r9
	eor	r7, r7, r0
	vmov	r5, s3
	eor	r0, r5, r6
	eor	r6, fp, r6
	eor	r7, r7, r6
	eor	r7, r7, r8
	ldr	r8, [r4, #44]
	eor	r9, r9, r0
	eor	r7, r7, r8
	str	r7, [r4, #44]
	eor	r7, r7, r5
	vmov	r8, s21
	str	r7, [r4, #108]
	eor	r5, fp, r5
	eor	r2, r2, r5
	eor	r2, r2, r10
	ldr	r7, [r4, #4]
	eor	r8, r8, r9
	eor	r8, r8, r7
	str	r8, [r4, #4]
	ldr	r7, [r4, #68]
	vmov	r10, s2
	eor	r8, r8, r7
	vmov	r7, s17
	eor	r7, r7, r5
	eor	r7, r7, r3
	ldr	r5, [r4, #32]
	str	r8, [r4, #68]
	eor	r2, r2, r5
	str	r2, [r4, #32]
	eor	r2, r2, ip
	str	r2, [r4, #96]
	str	r7, [r4, #0]
	vmov	r2, s7
	eor	r7, r7, r2
	vmov	r3, s19
	eor	r2, r2, r3
	vmov	r5, s20
	eor	lr, lr, r2
	eor	r5, r5, r2
	ldr	r2, [r4, #40]
	str	r7, [r4, #64]
	eor	lr, lr, r2
	ldr	r2, [r4, #8]
	str	lr, [r4, #40]
	eor	r5, r5, r2
	str	r5, [r4, #8]
	eor	r5, r5, r3
	str	r5, [r4, #72]
	vmov	r2, s18
	eor	lr, lr, r1
	vmov	r5, s14
	uxth	r7, r5
	eor	r8, r7, fp
	eor	r8, r8, r10
	eor	r3, r2, r6
	str	lr, [r4, #104]
	vmov	ip, s10
	eor	r8, r8, r5
	eor	r8, r8, ip
	eor	r8, r8, r2
	ldr	r2, [r4, #24]
	eor	r8, r8, r2
	vmov	r2, s8
	str	r8, [r4, #24]
	eor	r8, r8, r2
	str	r8, [r4, #88]
	vmov	r8, s0
	uxth	lr, r8
	eor	lr, lr, ip
	eor	lr, lr, r6
	vmov	r6, s5
	eor	ip, r6, fp
	eor	ip, ip, r1
	vmov	r1, s9
	eor	ip, ip, r1
	vmov	r1, s13
	uxth	fp, fp
	eor	fp, fp, r1
	eor	fp, fp, r0
	vmov	r0, s4
	eor	fp, fp, r0
	ldr	r0, [r4, #20]
	ldr	r8, [r4, #56]
	eor	fp, fp, r0
	eor	ip, ip, r1
	eor	ip, ip, r8
	str	fp, [r4, #20]
	eor	fp, fp, r10
	str	ip, [r4, #56]
	vmov	r8, s11
	eor	ip, ip, r8
	uxth	r8, r8
	eor	r8, r8, r6
	str	ip, [r4, #120]
	str	fp, [r4, #84]
	eor	r8, r8, r2
	vmov	r0, s12
	eor	r8, r8, r0
	eor	r8, r8, r5
	ldr	r6, [r4, #60]
	eor	r8, r8, r9
	eor	r8, r8, r6
	str	r8, [r4, #60]
	eor	r8, r8, r0
	uxth	r0, r2
	eor	r0, r0, r7
	eor	r0, r0, r2
	eor	r0, r0, r3
	ldr	r2, [r4, #28]
	str	r8, [r4, #124]
	eor	r0, r0, r2
	str	r0, [r4, #28]
	eor	r0, r0, r5
	str	r0, [r4, #92]
	vmov	r0, s6
	uxth	r2, r0
	eor	r2, r2, r1
	vmov	r1, s16
	eor	r1, r1, r2
	eor	lr, lr, r2
	ldr	r2, [r4, #48]
	eor	r1, r1, r3
	eor	r1, r1, r2
	ldr	r2, [r4, #52]
	str	r1, [r4, #48]
	eor	lr, lr, r2
	str	lr, [r4, #52]
	eor	lr, lr, r0
	vmov	r0, s0
	eor	r1, r1, r0
	str	r1, [r4, #112]
	str	lr, [r4, #116]
	add	r4, r4, #128
	ldr	r0, [r4, #76]
	ldr	r1, [r4, #80]
	ldr	r2, [r4, #84]
	ldr	r3, [r4, #88]
	ldr	r5, [r4, #92]
	ldr	r6, [r4, #96]
	ldr	r7, [r4, #100]
	ldr	r8, [r4, #104]
	ldr	r9, [r4, #108]
	ldr	r10, [r4, #112]
	ldr	fp, [r4, #116]
	ldr	ip, [r4, #120]
	ldr	lr, [r4, #124]
	vmov	s0, r2
	eor	r2, r3, lr
	vmov	s1, r2
	ldr	r2, [r4, #72]
	vmov	s2, r10
	eor	r10, r5, r9
	vmov	s3, r9
	eor	r9, r2, r1
	vmov	s4, r1
	vmov	s5, r10
	ldr	r1, [r4, #68]
	ldr	r10, [r4, #64]
	vmov	s6, r9
	uxth	r9, lr
	vmov	s7, lr
	uxth	lr, r7
	eor	lr, lr, ip
	vmov	s8, lr
	eor	lr, r5, r10
	vmov	s9, r10
	eor	r10, r1, r6
	vmov	s10, r6
	uxth	r6, r2
	vmov	s11, r2
	eor	r2, r5, fp
	vmov	s12, r6
	eor	r2, r2, r7
	vmov	s13, r7
	eor	r7, r0, lr
	vmov	s14, r0
	uxth	r0, r5
	eor	r0, r0, r10
	eor	lr, fp, lr
	ldr	r6, [r4, #24]
	eor	r2, r2, r0
	eor	r2, r2, r6
	str	r2, [r4, #24]
	eor	r2, r2, r3
	str	r2, [r4, #88]
	uxth	r2, ip
	eor	r2, r2, r9
	eor	r9, r9, r1
	eor	r9, r9, r5
	eor	r2, r2, r3
	vmov	s15, r2
	eor	r9, r9, r8
	uxth	r6, r1
	vmov	s17, r1
	vmov	r2, s9
	vmov	s16, r10
	uxth	r10, r2
	vmov	r2, s10
	eor	r10, r10, r6
	eor	r6, r6, r2
	vmov	r1, s2
	eor	r6, r6, fp
	vmov	s18, fp
	eor	r10, r10, r1
	vmov	fp, s13
	eor	r10, r10, fp
	uxth	fp, r2
	vmov	s19, r10
	vmov	r10, s6
	eor	fp, fp, r8
	eor	r6, r6, r10
	vmov	s20, r6
	eor	fp, fp, r3
	vmov	r6, s0
	eor	fp, fp, r6
	vmov	s21, fp
	uxth	fp, r3
	eor	fp, fp, r1
	eor	fp, fp, r3
	eor	fp, fp, lr
	eor	fp, fp, r0
	ldr	r0, [r4, #28]
	vmov	s6, lr
	eor	fp, fp, r0
	str	fp, [r4, #28]
	eor	fp, fp, r5
	str	fp, [r4, #92]
	vmov	fp, s1
	eor	r5, r10, fp
	vmov	r3, s5
	eor	r10, r1, r10
	vmov	s5, r5
	eor	r3, r3, r5
	vmov	r5, s8
	eor	r3, r3, r5
	ldr	lr, [r4, #32]
	eor	r9, r9, r10
	eor	r3, r3, lr
	str	r3, [r4, #32]
	eor	r3, r3, r2
	str	r3, [r4, #96]
	ldr	r2, [r4, #56]
	vmov	r3, s17
	eor	r9, r9, r2
	str	r9, [r4, #56]
	eor	r9, r9, ip
	str	r9, [r4, #120]
	eor	r9, r3, r7
	vmov	lr, s16
	uxth	r1, r6
	eor	r1, r1, lr
	eor	r7, lr, r7
	vmov	s10, r1
	uxth	r2, r8
	vmov	r1, s14
	vmov	r3, s3
	vmov	s22, r8
	vmov	r0, s21
	eor	r8, r1, r3
	eor	r0, r0, r8
	eor	r0, r0, r5
	vmov	lr, s20
	ldr	r5, [r4, #36]
	eor	lr, lr, r8
	eor	r0, r0, r5
	vmov	r5, s13
	str	r0, [r4, #36]
	eor	r0, r0, r5
	eor	r5, ip, r5
	str	r0, [r4, #100]
	vmov	r0, s18
	eor	r8, r0, r6
	vmov	s13, lr
	vmov	lr, s19
	vmov	r6, s15
	eor	r0, r3, r8
	vmov	s15, ip
	eor	r6, r6, r0
	eor	r2, r2, r5
	vmov	s8, r5
	ldr	r5, [r4, #4]
	eor	r6, r6, r9
	eor	lr, lr, r0
	vmov	ip, s9
	eor	r0, ip, r0
	ldr	ip, [r4, #60]
	eor	r0, r10, r0
	eor	r6, r6, ip
	str	r6, [r4, #60]
	vmov	ip, s7
	eor	r6, r6, ip
	str	r6, [r4, #124]
	uxth	r6, r3
	eor	r6, r6, fp
	eor	r2, r2, r6
	eor	r6, r6, r7
	vmov	s19, r7
	ldr	r7, [r4, #44]
	eor	r2, r2, r0
	eor	r2, r2, r7
	str	r2, [r4, #44]
	eor	r2, r2, r3
	str	r2, [r4, #108]
	uxth	r2, r1
	vmov	r3, s12
	eor	r3, r3, r2
	vmov	r7, s16
	eor	r2, r2, r1
	eor	r2, r2, r7
	ldr	r7, [r4, #8]
	eor	r2, r2, fp
	eor	r2, r2, r7
	vmov	r7, s11
	str	r2, [r4, #8]
	eor	r2, r2, r7
	str	r2, [r4, #72]
	eor	r3, r3, r7
	vmov	r2, s22
	eor	r7, r7, r2
	eor	lr, lr, r7
	eor	lr, lr, r5
	eor	r8, r8, r7
	eor	r3, r3, r9
	vmov	r9, s8
	eor	fp, ip, r9
	eor	r3, r3, fp
	eor	r6, r6, r8
	ldr	r5, [r4, #40]
	str	lr, [r4, #4]
	eor	r6, r6, r5
	str	r6, [r4, #40]
	eor	r6, r6, r2
	str	r6, [r4, #104]
	vmov	r2, s17
	eor	lr, lr, r2
	vmov	r2, s4
	str	lr, [r4, #68]
	vmov	r6, s15
	uxth	r5, r2
	eor	r5, r5, r6
	vmov	r6, s10
	eor	r5, r5, r6
	eor	r5, r5, r0
	ldr	r0, [r4, #20]
	eor	fp, r1, fp
	eor	r5, r5, r0
	eor	fp, fp, r6
	vmov	r0, s0
	str	r5, [r4, #20]
	eor	r5, r5, r0
	str	r5, [r4, #84]
	ldr	r5, [r4, #0]
	vmov	r7, s13
	eor	r7, r7, r5
	str	r7, [r4, #0]
	vmov	r5, s9
	eor	r7, r7, r5
	str	r7, [r4, #64]
	vmov	r5, s18
	uxth	r7, r5
	eor	ip, r7, ip
	eor	ip, ip, r0
	eor	ip, ip, r10
	vmov	r0, s19
	eor	ip, ip, r0
	ldr	r0, [r4, #48]
	eor	fp, fp, r8
	eor	ip, ip, r0
	str	ip, [r4, #48]
	vmov	r0, s2
	eor	ip, ip, r0
	uxth	r0, r0
	eor	r0, r0, r7
	str	ip, [r4, #112]
	eor	r0, r0, r9
	vmov	r7, s6
	eor	r0, r0, r7
	vmov	r7, s5
	eor	r0, r0, r7
	ldr	r7, [r4, #52]
	eor	r0, r0, r7
	str	r0, [r4, #52]
	eor	r0, r0, r5
	str	r0, [r4, #116]
	ldr	r0, [r4, #12]
	eor	r3, r3, r0
	str	r3, [r4, #12]
	eor	r3, r3, r1
	ldr	r0, [r4, #16]
	str	r3, [r4, #76]
	eor	fp, fp, r0
	str	fp, [r4, #16]
	eor	fp, fp, r2
	str	fp, [r4, #80]
	add	r4, r4, #128
	ldr	r7, [r4, #88]
	ldr	r8, [r4, #92]
	ldr	r9, [r4, #96]
	ldr	r10, [r4, #100]
	ldr	fp, [r4, #104]
	ldr	ip, [r4, #108]
	ldr	lr, [r4, #112]
	ldr	r0, [r4, #120]
	ldr	r1, [r4, #124]
	vmov	s24, r8
	vmov	s3, lr
	vmov	s1, ip
	ldr	r3, [r4, #76]
	ldr	r5, [r4, #80]
	ldr	r6, [r4, #84]
	vmov	s18, r9
	vmov	s0, r3
	vmov	s2, r1
	ldr	r3, [r4, #116]
	ldr	r2, [r4, #72]
	ldr	r1, [r4, #64]
	ldr	lr, [r4, #68]
	eor	ip, r10, fp
	vmov	s5, fp
	vmov	s15, r10
	vmov	s8, r6
	vmov	s10, r5
	vmov	s12, r2
	vmov	s4, ip
	vmov	s17, lr
	uxth	ip, fp
	uxth	fp, r6
	eor	r6, r5, r3
	vmov	s6, ip
	uxth	ip, r0
	vmov	s7, ip
	uxth	ip, r5
	vmov	s19, r6
	eor	ip, ip, fp
	vmov	s9, ip
	eor	ip, r1, r5
	uxth	r5, r10
	vmov	s14, ip
	eor	ip, r10, r6
	uxth	r10, lr
	eor	r5, r5, r7
	vmov	r6, s9
	vmov	s16, r10
	eor	r10, r9, lr
	eor	fp, fp, r10
	vmov	s11, r5
	uxth	lr, r3
	vmov	s9, r0
	eor	r5, r2, r8
	vmov	s20, r5
	eor	lr, lr, r5
	uxth	r2, r9
	eor	r9, r0, r5
	eor	r2, r2, r0
	vmov	s13, r2
	uxth	r2, r8
	uxth	r0, r7
	vmov	s21, r10
	eor	r0, r0, r2
	eor	r2, r2, r7
	vmov	s22, r9
	ldr	r5, [r4, #24]
	eor	r2, r2, r8
	eor	r6, r6, r9
	eor	r0, r0, r3
	eor	r2, r2, r10
	eor	r2, r2, ip
	eor	r2, r2, r5
	str	r2, [r4, #24]
	eor	r2, r2, r7
	str	r2, [r4, #88]
	vmov	r2, s3
	uxth	r5, r2
	eor	r7, r1, r7
	eor	r5, r5, r7
	eor	r5, r5, ip
	ldr	ip, [r4, #52]
	eor	r5, r5, lr
	eor	r5, r5, ip
	str	r5, [r4, #52]
	eor	r5, r5, r3
	vmov	ip, s2
	str	r5, [r4, #116]
	eor	r5, r2, r10
	eor	r10, ip, r9
	vmov	s23, r10
	eor	r9, r7, r5
	eor	fp, fp, r10
	vmov	r10, s8
	eor	r7, ip, r7
	eor	r9, r10, r9
	eor	r6, r6, r9
	eor	r0, r0, r9
	ldr	r9, [r4, #28]
	vmov	ip, s6
	eor	r0, r0, r9
	str	r0, [r4, #28]
	eor	r0, r0, r8
	str	r0, [r4, #92]
	vmov	r8, s20
	vmov	r0, s1
	uxth	r9, r0
	eor	ip, ip, r9
	eor	r8, r9, r8
	vmov	r9, s9
	eor	ip, ip, r10
	eor	ip, ip, r2
	eor	ip, ip, r9
	vmov	r9, s19
	eor	ip, ip, r9
	eor	r9, r0, r9
	vmov	s6, ip
	ldr	ip, [r4, #20]
	eor	r6, r6, r9
	eor	r6, r6, ip
	str	r6, [r4, #20]
	vmov	ip, s14
	eor	r6, r6, r10
	str	r6, [r4, #84]
	vmov	r6, s0
	eor	r10, r6, r10
	eor	ip, ip, r10
	eor	ip, ip, r5
	vmov	r5, s4
	eor	r3, r3, r10
	eor	r5, r3, r5
	eor	r8, r8, r3
	vmov	r3, s13
	eor	ip, ip, lr
	vmov	s13, r7
	vmov	s8, r8
	ldr	lr, [r4, #48]
	vmov	s4, r10
	eor	ip, ip, lr
	eor	r3, r3, r10
	str	ip, [r4, #48]
	ldr	lr, [r4, #16]
	vmov	r7, s18
	eor	fp, fp, r5
	eor	fp, fp, lr
	eor	ip, ip, r2
	str	ip, [r4, #112]
	ldr	ip, [r4, #36]
	vmov	lr, s10
	vmov	r10, s12
	str	fp, [r4, #16]
	eor	fp, fp, lr
	str	fp, [r4, #80]
	vmov	fp, s11
	eor	r3, r3, fp
	eor	r3, r3, ip
	str	r3, [r4, #36]
	vmov	ip, s15
	eor	r3, r3, ip
	str	r3, [r4, #100]
	vmov	r3, s16
	eor	r8, r3, r10
	eor	r8, r8, r7
	eor	r8, r8, r9
	ldr	r9, [r4, #0]
	eor	r8, r8, r9
	str	r8, [r4, #0]
	eor	r8, r8, r1
	str	r8, [r4, #64]
	uxth	r8, r1
	eor	r8, r8, r3
	uxth	r3, r6
	eor	r8, r8, r0
	eor	r8, r8, r2
	eor	r8, r8, r5
	uxth	r5, r10
	eor	r5, r5, r3
	ldr	r2, [r4, #4]
	eor	r5, r5, r1
	eor	r5, r5, ip
	vmov	r1, s21
	eor	r8, r8, r2
	eor	r3, r3, r6
	vmov	r2, s17
	str	r8, [r4, #4]
	eor	r8, r8, r2
	str	r8, [r4, #68]
	eor	r3, r3, r1
	ldr	r8, [r4, #12]
	vmov	r1, s23
	eor	r5, r5, r1
	eor	r5, r5, r8
	str	r5, [r4, #12]
	eor	r5, r5, r6
	eor	r1, lr, r1
	vmov	r6, s6
	str	r5, [r4, #76]
	ldr	r5, [r4, #32]
	eor	r1, r1, fp
	eor	r1, r1, r5
	str	r1, [r4, #32]
	eor	r1, r1, r7
	vmov	r7, s7
	str	r1, [r4, #96]
	vmov	r1, s13
	eor	r5, r2, r1
	eor	r1, r10, r1
	eor	r6, r6, r1
	eor	r3, r3, r1
	ldr	r1, [r4, #44]
	eor	r6, r6, r1
	vmov	r1, s8
	str	r6, [r4, #44]
	eor	r1, r1, r5
	eor	r6, r6, r0
	str	r6, [r4, #108]
	ldr	r6, [r4, #8]
	eor	r3, r3, r6
	str	r3, [r4, #8]
	eor	r3, r3, r10
	str	r3, [r4, #72]
	ldr	r6, [r4, #40]
	vmov	r3, s5
	eor	r1, r1, r6
	str	r1, [r4, #40]
	eor	r1, r1, r3
	str	r1, [r4, #104]
	vmov	r1, s2
	uxth	r6, r1
	eor	lr, r6, lr
	eor	r7, r7, r6
	eor	r7, r7, r0
	eor	lr, lr, r3
	vmov	r0, s24
	eor	lr, lr, r2
	eor	r7, r7, r0
	vmov	r0, s22
	eor	lr, lr, r0
	vmov	r0, s4
	eor	r7, r7, r0
	eor	r7, r7, r5
	ldr	r0, [r4, #60]
	eor	r7, r7, r0
	ldr	r0, [r4, #56]
	str	r7, [r4, #60]
	eor	lr, lr, r0
	eor	r7, r7, r1
	str	lr, [r4, #56]
	str	r7, [r4, #124]
	vmov	r0, s9
	eor	lr, lr, r0
	str	lr, [r4, #120]
	add	r4, r4, #128
	ldr	r5, [r4, #64]
	ldr	r3, [r4, #68]
	ldr	r1, [r4, #72]
	ldr	fp, [r4, #76]
	ldr	r2, [r4, #80]
	ldr	r8, [r4, #84]
	ldr	r0, [r4, #88]
	ldr	ip, [r4, #92]
	ldr	r6, [r4, #96]
	ldr	r7, [r4, #100]
	ldr	lr, [r4, #104]
	ldr	r10, [r4, #108]
	ldr	r9, [r4, #116]
	vmov	s0, r7
	vmov	s1, r6
	ldr	r7, [r4, #112]
	vmov	s3, fp
	vmov	s2, r7
	uxth	fp, ip
	ldr	r7, [r4, #124]
	vmov	s4, fp
	eor	fp, r5, r0
	vmov	s5, r5
	eor	r5, r3, r9
	vmov	s6, fp
	ldr	r6, [r4, #120]
	eor	fp, r2, ip
	vmov	s7, r3
	eor	r3, r5, fp
	vmov	s8, r5
	uxth	r5, r2
	eor	r5, r5, ip
	eor	r5, r5, r10
	vmov	s9, r5
	uxth	r5, r9
	vmov	s10, r9
	uxth	r9, r0
	vmov	s11, r9
	uxth	r9, lr
	vmov	s12, lr
	vmov	s13, r9
	eor	r9, r1, r8
	vmov	s14, r9
	eor	lr, r7, r6
	vmov	s15, r0
	vmov	r9, s3
	eor	r0, r5, r9
	eor	r0, r0, r3
	eor	r0, r0, lr
	eor	lr, r2, lr
	vmov	s16, lr
	vmov	s19, r0
	vmov	s17, r2
	vmov	lr, s7
	uxth	r2, lr
	eor	r2, r2, r10
	vmov	s18, r2
	vmov	r2, s2
	uxth	lr, r2
	eor	lr, lr, r5
	eor	lr, lr, r1
	vmov	r5, s6
	eor	lr, lr, r5
	eor	lr, lr, fp
	uxth	r0, r7
	uxth	r5, r6
	eor	r5, r5, r0
	vmov	s21, r7
	eor	r0, r0, r1
	vmov	s20, r1
	eor	r5, r5, ip
	eor	r5, r5, r8
	vmov	s22, ip
	vmov	r1, s1
	eor	r0, r0, r3
	ldr	r7, [r4, #56]
	eor	r3, r1, r3
	eor	r0, r0, r7
	str	r0, [r4, #56]
	eor	r0, r0, r6
	str	r0, [r4, #120]
	vmov	r0, s4
	vmov	r7, s0
	eor	r0, r0, r3
	vmov	s4, r3
	uxth	r3, r7
	vmov	s23, r5
	vmov	ip, s15
	eor	r5, r3, ip
	eor	r5, r5, r10
	eor	r5, r5, fp
	vmov	fp, s10
	vmov	s24, r3
	eor	r3, fp, r2
	eor	r6, r6, r3
	eor	lr, lr, r6
	ldr	r3, [r4, #52]
	vmov	s10, r5
	eor	lr, lr, r3
	str	lr, [r4, #52]
	eor	lr, lr, fp
	str	lr, [r4, #116]
	uxth	r3, r9
	vmov	lr, s14
	vmov	fp, s5
	eor	r5, fp, lr
	vmov	fp, s19
	eor	fp, fp, r5
	ldr	r9, [r4, #48]
	vmov	s14, r3
	eor	fp, fp, r9
	str	fp, [r4, #48]
	eor	fp, fp, r2
	str	fp, [r4, #112]
	eor	r9, r3, r1
	vmov	fp, s21
	eor	r9, r9, fp
	eor	r9, r9, lr
	eor	lr, r7, lr
	eor	r3, lr, r0
	ldr	r7, [r4, #24]
	eor	r3, r3, r7
	str	r3, [r4, #24]
	eor	r3, r3, ip
	str	r3, [r4, #88]
	vmov	r7, s9
	uxth	r3, r8
	eor	r3, r3, r1
	eor	r7, r7, r3
	eor	r7, r7, r6
	eor	r7, r7, r5
	ldr	r5, [r4, #20]
	vmov	r6, s13
	eor	r7, r7, r5
	str	r7, [r4, #20]
	eor	r7, r7, r8
	str	r7, [r4, #84]
	uxth	r5, r10
	vmov	s9, r8
	vmov	r7, s17
	eor	r6, r6, r5
	eor	r6, r6, r7
	eor	r6, r6, r1
	vmov	r8, s6
	eor	r6, r6, r8
	vmov	r1, s3
	eor	r8, r1, r8
	eor	r6, r6, lr
	ldr	r7, [r4, #44]
	eor	r2, r2, r8
	eor	r6, r6, r7
	str	r6, [r4, #44]
	eor	r6, r6, r10
	str	r6, [r4, #108]
	vmov	r6, s11
	eor	r6, r6, r2
	eor	r6, r6, r0
	vmov	r0, s8
	eor	r2, r0, r2
	vmov	r7, s23
	eor	r7, r7, r2
	ldr	r10, [r4, #60]
	eor	r0, r0, r8
	eor	r7, r7, r10
	str	r7, [r4, #60]
	eor	r7, r7, fp
	str	r7, [r4, #124]
	ldr	r7, [r4, #28]
	vmov	r10, s7
	eor	r6, r6, r7
	vmov	r7, s22
	eor	r8, r7, r8
	str	r6, [r4, #28]
	eor	r6, r6, r7
	str	r6, [r4, #92]
	eor	r9, r9, r8
	ldr	r6, [r4, #8]
	eor	r5, r5, r8
	eor	r9, r9, r6
	vmov	r7, s5
	str	r9, [r4, #8]
	vmov	r6, s20
	eor	r9, r9, r6
	str	r9, [r4, #72]
	uxth	r8, r7
	vmov	r9, s12
	eor	r8, r8, r9
	eor	r8, r8, lr
	eor	lr, r10, lr
	eor	r5, r5, lr
	ldr	fp, [r4, #40]
	eor	r5, r5, fp
	str	r5, [r4, #40]
	vmov	fp, s18
	eor	r8, r8, fp
	eor	r8, r8, r2
	eor	r5, r5, r9
	ldr	r2, [r4, #4]
	str	r5, [r4, #104]
	eor	r8, r8, r2
	str	r8, [r4, #4]
	eor	r8, r8, r10
	str	r8, [r4, #68]
	vmov	r2, s0
	eor	r9, r2, r9
	eor	r5, r6, r9
	eor	r0, r0, r5
	eor	r0, r0, r3
	vmov	r3, s10
	eor	r3, r3, r5
	vmov	r5, s16
	uxth	r6, r6
	vmov	r8, s14
	eor	r6, r6, r8
	eor	r6, r6, ip
	eor	r6, r6, lr
	eor	r6, r6, r5
	eor	r0, r0, r5
	ldr	r5, [r4, #12]
	eor	ip, r1, ip
	eor	r6, r6, r5
	str	r6, [r4, #12]
	ldr	r5, [r4, #16]
	eor	r6, r6, r1
	eor	r0, r0, r5
	vmov	r5, s4
	eor	r5, r5, ip
	vmov	r8, s17
	str	r0, [r4, #16]
	eor	r0, r0, r8
	str	r0, [r4, #80]
	eor	r5, r5, fp
	ldr	r0, [r4, #0]
	str	r6, [r4, #76]
	eor	r5, r5, r0
	str	r5, [r4, #0]
	eor	r5, r5, r7
	ldr	r0, [r4, #32]
	str	r5, [r4, #64]
	eor	r3, r3, r0
	vmov	r0, s1
	str	r3, [r4, #32]
	eor	r3, r3, r0
	str	r3, [r4, #96]
	uxth	r1, r0
	vmov	r3, s24
	eor	r1, r1, r3
	eor	r1, r1, r0
	vmov	r0, s9
	eor	r1, r1, r0
	eor	r1, r1, r9
	ldr	r0, [r4, #36]
	eor	r1, r1, ip
	eor	r1, r1, r0
	str	r1, [r4, #36]
	eor	r1, r1, r2
	str	r1, [r4, #100]
	add	r4, r4, #128
	ldr	r2, [r4, #64]
	ldr	r3, [r4, #68]
	ldr	r5, [r4, #72]
	ldr	r6, [r4, #76]
	ldr	r7, [r4, #80]
	ldr	r8, [r4, #84]
	ldr	r9, [r4, #88]
	ldr	r10, [r4, #92]
	ldr	fp, [r4, #96]
	ldr	ip, [r4, #100]
	ldr	lr, [r4, #104]
	ldr	r0, [r4, #108]
	ldr	r1, [r4, #112]
	vmov	s0, r6
	ldr	r6, [r4, #116]
	vmov	s1, r2
	ldr	r2, [r4, #120]
	vmov	s2, r6
	ldr	r6, [r4, #124]
	vmov	s3, r3
	uxth	r3, r6
	eor	r3, r3, r1
	vmov	s4, r1
	uxth	r1, r8
	vmov	s5, r1
	eor	r1, r8, r9
	vmov	s6, r8
	uxth	r8, lr
	vmov	s7, r3
	vmov	s8, r6
	eor	r6, ip, lr
	vmov	s9, r6
	uxth	r3, r9
	eor	r8, r8, r0
	vmov	s11, r0
	uxth	r0, r5
	vmov	s12, r0
	eor	r0, r9, fp
	vmov	s13, r0
	eor	r0, r7, r5
	eor	r6, fp, r1
	vmov	s10, r1
	eor	r1, r9, r10
	eor	r8, r8, r0
	eor	r1, r0, r1
	eor	r0, r2, r0
	vmov	s14, r1
	eor	r8, r8, r6
	ldr	lr, [r4, #24]
	vmov	s15, r8
	vmov	r1, s3
	vmov	s16, r0
	eor	r8, r1, r10
	eor	r0, r5, r8
	vmov	s17, r5
	uxth	r5, r10
	vmov	s18, r10
	eor	r3, r3, r5
	vmov	r10, s2
	eor	r3, r3, r1
	eor	r5, r5, r10
	eor	r5, r5, ip
	eor	r5, r5, r6
	eor	r5, r5, r0
	eor	r5, r5, lr
	str	r5, [r4, #24]
	eor	r5, r5, r9
	str	r5, [r4, #88]
	vmov	r5, s1
	uxth	lr, r2
	eor	lr, lr, r5
	vmov	s19, r2
	uxth	r2, fp
	vmov	s20, r0
	eor	r3, r3, r7
	uxth	r9, r5
	uxth	r0, r1
	eor	r9, r9, r0
	eor	r9, r9, r1
	vmov	r1, s10
	eor	lr, lr, r8
	vmov	s21, r7
	eor	r0, r0, r7
	vmov	r7, s11
	eor	r0, r0, r7
	eor	r0, r0, r10
	eor	r0, r0, r8
	vmov	fp, s16
	eor	r8, r8, fp
	vmov	s24, r8
	eor	r9, r9, r1
	vmov	fp, s9
	eor	r9, r9, fp
	vmov	s22, r9
	vmov	r9, s13
	eor	r0, r0, r9
	vmov	s23, r0
	uxth	r0, r7
	eor	r0, r0, r5
	vmov	r8, s15
	ldr	r9, [r4, #44]
	eor	r8, r8, r0
	eor	r8, r8, r9
	str	r8, [r4, #44]
	eor	r8, r8, r7
	str	r8, [r4, #108]
	vmov	r9, s8
	vmov	r8, s0
	vmov	s15, r0
	eor	r0, r8, r9
	eor	r1, r1, r0
	eor	lr, lr, r1
	vmov	s10, r1
	vmov	r1, s7
	eor	lr, lr, r1
	ldr	r1, [r4, #60]
	eor	lr, lr, r1
	str	lr, [r4, #60]
	eor	lr, lr, r9
	str	lr, [r4, #124]
	eor	lr, r8, r6
	eor	r1, r5, r10
	uxth	r5, ip
	eor	r2, r2, r5
	eor	r2, r2, r7
	eor	r2, r2, ip
	eor	r3, r3, lr
	vmov	r9, s14
	eor	r5, r5, fp
	eor	r5, r5, r9
	ldr	r9, [r4, #32]
	eor	r2, r2, lr
	eor	r5, r5, r9
	str	r5, [r4, #32]
	ldr	r9, [r4, #96]
	eor	r5, r5, r9
	str	r5, [r4, #96]
	ldr	r5, [r4, #36]
	vmov	r9, s19
	eor	r2, r2, r5
	str	r2, [r4, #36]
	eor	r2, r2, ip
	str	r2, [r4, #100]
	vmov	r5, s20
	eor	r2, lr, fp
	eor	r2, r2, r5
	vmov	r5, s15
	eor	r2, r2, r5
	vmov	r5, s5
	eor	fp, r5, fp
	eor	fp, fp, r0
	vmov	r0, s13
	eor	fp, fp, r0
	ldr	r0, [r4, #40]
	eor	r2, r2, r0
	str	r2, [r4, #40]
	ldr	r0, [r4, #104]
	eor	r2, r2, r0
	vmov	r0, s21
	str	r2, [r4, #104]
	uxth	r2, r0
	eor	r2, r2, r5
	vmov	r5, s17
	eor	r2, r2, r5
	eor	r2, r2, r9
	eor	r2, r2, r6
	vmov	r6, s24
	eor	r5, r10, r6
	eor	r6, r1, r6
	vmov	r10, s7
	eor	r5, r5, r10
	ldr	r10, [r4, #56]
	eor	fp, fp, r6
	eor	r5, r5, r10
	str	r5, [r4, #56]
	vmov	r10, s4
	eor	r1, r10, r1
	eor	r5, r5, r9
	eor	r7, r7, r1
	str	r5, [r4, #120]
	ldr	r5, [r4, #28]
	eor	r3, r3, r1
	eor	r3, r3, r5
	vmov	r5, s22
	eor	r5, r5, r7
	eor	r2, r2, r7
	ldr	r7, [r4, #4]
	str	r3, [r4, #28]
	eor	r5, r5, r7
	ldr	r7, [r4, #20]
	str	r5, [r4, #4]
	eor	r2, r2, r7
	ldr	r7, [r4, #16]
	str	r2, [r4, #20]
	eor	fp, fp, r7
	vmov	r7, s18
	str	fp, [r4, #16]
	eor	fp, fp, r0
	eor	r3, r3, r7
	str	r3, [r4, #92]
	vmov	r3, s6
	eor	r2, r2, r3
	str	r2, [r4, #84]
	vmov	r2, s3
	eor	r5, r5, r2
	str	r5, [r4, #68]
	uxth	r0, r8
	vmov	r2, s12
	eor	r2, r2, r0
	eor	r7, r0, r7
	str	fp, [r4, #80]
	vmov	r0, s16
	eor	r2, r2, ip
	eor	r2, r2, r0
	vmov	r0, s10
	eor	r2, r2, r0
	vmov	r0, s8
	eor	r7, r7, r0
	eor	r7, r7, lr
	ldr	r5, [r4, #8]
	eor	r7, r7, r5
	str	r7, [r4, #8]
	vmov	r5, s17
	eor	r7, r7, r5
	ldr	r5, [r4, #12]
	str	r7, [r4, #72]
	eor	r2, r2, r5
	str	r2, [r4, #12]
	vmov	r5, s2
	eor	r2, r2, r8
	str	r2, [r4, #76]
	uxth	r7, r5
	eor	r3, r7, r3
	uxth	r2, r10
	eor	r2, r2, r7
	eor	r2, r2, r0
	eor	r3, r3, r8
	eor	r2, r2, r1
	vmov	r0, s14
	eor	r2, r2, r0
	ldr	r0, [r4, #52]
	eor	r3, r3, r6
	eor	r2, r2, r0
	str	r2, [r4, #52]
	ldr	r0, [r4, #48]
	eor	r2, r2, r5
	eor	r3, r3, r0
	str	r3, [r4, #48]
	eor	r3, r3, r10
	ldr	r0, [r4, #0]
	vmov	r1, s23
	eor	r1, r1, r0
	str	r2, [r4, #116]
	str	r1, [r4, #0]
	vmov	r0, s1
	eor	r1, r1, r0
	str	r3, [r4, #112]
	str	r1, [r4, #64]
	add	r4, r4, #128
	ldr	r7, [r4, #88]
	ldr	r8, [r4, #92]
	ldr	r9, [r4, #96]
	ldr	r10, [r4, #100]
	ldr	fp, [r4, #104]
	ldr	ip, [r4, #108]
	ldr	lr, [r4, #112]
	vmov	s7, r7
	ldr	r0, [r4, #64]
	ldr	r1, [r4, #68]
	ldr	r2, [r4, #72]
	ldr	r3, [r4, #76]
	ldr	r5, [r4, #80]
	ldr	r6, [r4, #84]
	vmov	s4, r5
	vmov	s1, r2
	eor	r5, r0, r7
	vmov	s3, ip
	vmov	s5, r0
	uxth	r0, r3
	vmov	s18, r1
	vmov	s0, fp
	ldr	fp, [r4, #116]
	ldr	r2, [r4, #120]
	vmov	s9, r8
	vmov	s2, r2
	uxth	ip, r7
	vmov	s12, fp
	ldr	r2, [r4, #124]
	vmov	s17, r10
	eor	r0, r0, r2
	vmov	s6, r2
	uxth	r2, r10
	eor	r2, r2, r7
	uxth	r7, r8
	eor	ip, ip, r7
	vmov	s13, r2
	eor	r8, r9, fp
	eor	ip, ip, lr
	vmov	s10, r8
	eor	r7, r7, r1
	eor	ip, ip, r8
	eor	r7, r7, r10
	vmov	s8, r7
	vmov	s11, ip
	vmov	r8, s5
	uxth	ip, r8
	eor	ip, ip, fp
	vmov	fp, s4
	eor	ip, ip, lr
	eor	r7, r6, r5
	uxth	r2, fp
	vmov	r8, s3
	eor	r2, r2, lr
	eor	r2, r2, r8
	uxth	r8, lr
	vmov	lr, s1
	eor	r8, r8, r5
	eor	r2, r2, r5
	vmov	s14, r8
	vmov	s15, r2
	vmov	r2, s2
	uxth	r8, lr
	eor	r8, r8, r10
	eor	r8, r8, r2
	eor	r10, lr, fp
	eor	r7, r7, r10
	vmov	s20, r7
	uxth	r10, r6
	eor	r10, r10, r2
	eor	r8, r8, r0
	eor	r0, r9, r0
	vmov	s16, r0
	ldr	r0, [r4, #12]
	eor	r8, r8, r7
	eor	r8, r8, r0
	vmov	r7, s11
	str	r8, [r4, #12]
	eor	r8, r8, r3
	eor	r3, r3, r6
	eor	ip, ip, r3
	eor	r0, r1, r3
	ldr	r1, [r4, #36]
	eor	r5, r5, r0
	str	r8, [r4, #76]
	vmov	r8, s5
	eor	r0, r8, r0
	uxth	r8, r9
	eor	r8, r8, r3
	vmov	r3, s13
	eor	r8, r8, r3
	eor	r8, r8, r1
	vmov	r1, s17
	str	r8, [r4, #36]
	eor	r8, r8, r1
	vmov	s19, r0
	str	r8, [r4, #100]
	vmov	r8, s0
	eor	r1, r1, r8
	eor	ip, ip, r1
	vmov	s17, ip
	vmov	ip, s6
	eor	r1, ip, r1
	eor	r1, r1, r0
	vmov	r0, s9
	eor	ip, r0, r5
	eor	r7, r7, ip
	vmov	s11, ip
	ldr	ip, [r4, #28]
	eor	r7, r7, ip
	ldr	ip, [r4, #32]
	str	r7, [r4, #28]
	eor	r7, r7, r0
	eor	r0, lr, r0
	eor	r5, r0, r5
	eor	r0, fp, r0
	eor	r3, r0, r3
	eor	r3, r3, ip
	str	r3, [r4, #32]
	eor	r3, r3, r9
	str	r7, [r4, #92]
	vmov	ip, s15
	str	r3, [r4, #96]
	vmov	r7, s10
	ldr	r9, [r4, #16]
	ldr	r3, [r4, #20]
	eor	r7, r0, r7
	eor	r10, r7, r10
	eor	ip, ip, r10
	eor	r1, r1, r10
	eor	ip, ip, r3
	eor	r1, r1, r9
	vmov	r3, s16
	str	r1, [r4, #16]
	str	ip, [r4, #20]
	eor	ip, ip, r6
	eor	r1, r1, fp
	vmov	r6, s8
	str	ip, [r4, #84]
	eor	r3, r3, r5
	str	r1, [r4, #80]
	ldr	r9, [r4, #24]
	ldr	r10, [r4, #40]
	eor	r6, r6, r7
	eor	r6, r6, r9
	uxth	r1, r2
	ldr	r9, [r4, #8]
	str	r6, [r4, #24]
	eor	r3, r3, r9
	vmov	r9, s7
	str	r3, [r4, #8]
	eor	r6, r6, r9
	eor	r3, r3, lr
	str	r3, [r4, #72]
	vmov	r3, s3
	str	r6, [r4, #88]
	uxth	r6, r3
	eor	r5, r6, r5
	eor	r5, r5, r10
	str	r5, [r4, #40]
	eor	r5, r5, r8
	str	r5, [r4, #104]
	vmov	r5, s20
	uxth	r8, r8
	eor	r8, r8, r6
	eor	r8, r8, r5
	ldr	r5, [r4, #44]
	eor	r8, r8, r5
	str	r8, [r4, #44]
	eor	r8, r8, r3
	vmov	r5, s6
	str	r8, [r4, #108]
	vmov	r8, s11
	uxth	r6, r5
	eor	r1, r1, r6
	eor	r1, r1, r8
	ldr	r8, [r4, #60]
	eor	r1, r1, r8
	str	r1, [r4, #60]
	vmov	r8, s18
	eor	r1, r1, r5
	eor	r6, r6, r8
	str	r1, [r4, #124]
	ldr	r1, [r4, #56]
	eor	r6, r6, r0
	eor	r6, r6, r1
	str	r6, [r4, #56]
	eor	r6, r6, r2
	ldr	r2, [r4, #4]
	uxth	r1, r8
	eor	r1, r1, r3
	str	r6, [r4, #120]
	eor	r9, r9, r1
	eor	r7, r7, r9
	vmov	r3, s19
	vmov	r1, s17
	eor	r1, r1, r9
	eor	r1, r1, r2
	ldr	r2, [r4, #0]
	str	r1, [r4, #4]
	eor	r7, r7, r2
	eor	r1, r1, r8
	str	r1, [r4, #68]
	vmov	r1, s12
	vmov	r2, s5
	str	r7, [r4, #0]
	eor	r7, r7, r2
	str	r7, [r4, #64]
	uxth	r2, r1
	eor	r2, r2, r0
	vmov	r0, s14
	eor	r0, r0, r2
	eor	r2, r2, r3
	ldr	r3, [r4, #52]
	eor	r0, r0, r3
	str	r0, [r4, #52]
	ldr	r3, [r4, #48]
	eor	r0, r0, r1
	eor	r2, r2, r3
	str	r2, [r4, #48]
	str	r0, [r4, #116]
	ldr	r0, [r4, #112]
	eor	r2, r2, r0
	str	r2, [r4, #112]
	add	r4, r4, #128
	ldr	r3, [r4, #112]
	ldr	r5, [r4, #116]
	ldr	r9, [r4, #72]
	ldr	r10, [r4, #76]
	ldr	fp, [r4, #80]
	ldr	ip, [r4, #84]
	ldr	lr, [r4, #88]
	ldr	r1, [r4, #92]
	ldr	r6, [r4, #96]
	ldr	r2, [r4, #100]
	ldr	r7, [r4, #64]
	ldr	r8, [r4, #68]
	vmov	s1, r5
	ldr	r0, [r4, #108]
	vmov	s0, fp
	uxth	r5, r9
	ldr	fp, [r4, #104]
	vmov	s2, r9
	eor	r9, r2, fp
	vmov	s3, r9
	uxth	r9, r8
	vmov	s4, r8
	uxth	r8, r6
	vmov	s5, r8
	eor	r8, lr, r0
	eor	r8, ip, r8
	vmov	s6, ip
	vmov	s7, r0
	uxth	ip, r0
	uxth	r0, r10
	eor	r5, r5, r0
	eor	r5, r5, lr
	eor	r5, r5, r2
	eor	r0, r0, r6
	vmov	s8, r0
	vmov	s9, r5
	uxth	r5, lr
	eor	r5, r5, r7
	eor	r5, r5, r3
	uxth	r0, r1
	vmov	s12, r1
	eor	r1, ip, r7
	eor	r1, r1, r6
	vmov	s11, r2
	vmov	s10, lr
	eor	r5, r5, lr
	vmov	lr, s1
	eor	r2, r6, lr
	uxth	r6, r3
	vmov	s13, r6
	uxth	r6, r7
	eor	r6, r6, r9
	eor	r9, r9, r10
	vmov	s14, r7
	vmov	r7, s2
	eor	r6, r6, r7
	eor	r6, r6, r3
	eor	r6, r6, lr
	eor	r9, r9, r2
	vmov	s15, r9
	eor	r0, r0, r2
	eor	r1, r1, fp
	eor	r6, r6, r8
	vmov	lr, s3
	vmov	s16, r8
	ldr	r9, [r4, #4]
	eor	r6, r6, lr
	eor	r6, r6, r9
	vmov	r8, s0
	eor	lr, r7, r8
	vmov	s17, lr
	uxth	lr, r8
	vmov	r9, s4
	str	r6, [r4, #4]
	eor	r6, r6, r9
	str	r6, [r4, #68]
	ldr	r6, [r4, #124]
	eor	r8, r9, r10
	eor	r5, r5, r8
	vmov	s18, r3
	eor	lr, lr, r3
	vmov	r3, s7
	eor	lr, lr, r3
	vmov	s19, lr
	ldr	lr, [r4, #28]
	eor	r5, r5, r0
	eor	r5, r5, lr
	vmov	lr, s12
	str	r5, [r4, #28]
	eor	r5, r5, lr
	str	r5, [r4, #92]
	vmov	r5, s6
	eor	r8, r5, r8
	eor	r1, r1, r8
	eor	r8, r6, r8
	vmov	s20, r6
	uxth	r6, fp
	eor	r6, r6, ip
	vmov	ip, s11
	vmov	s21, r8
	eor	r8, r9, ip
	eor	r8, r8, r0
	ldr	r0, [r4, #120]
	eor	r6, r6, ip
	vmov	s22, r0
	vmov	r9, s10
	eor	r0, lr, r9
	eor	lr, r7, r0
	eor	r1, r1, lr
	eor	r8, r8, lr
	ldr	lr, [r4, #24]
	eor	r8, r8, lr
	ldr	lr, [r4, #40]
	str	r8, [r4, #24]
	eor	r1, r1, lr
	eor	r8, r8, r9
	str	r1, [r4, #40]
	str	r8, [r4, #88]
	eor	r1, r1, fp
	str	r1, [r4, #104]
	uxth	r1, r5
	eor	r1, r1, r2
	vmov	r2, s3
	eor	r2, r2, r1
	vmov	r9, s5
	uxth	r8, ip
	eor	r9, r9, r8
	eor	r9, r9, r10
	eor	r9, r9, fp
	vmov	fp, s16
	eor	r9, r9, fp
	ldr	lr, [r4, #36]
	eor	r9, r9, lr
	str	r9, [r4, #36]
	eor	r9, r9, ip
	str	r9, [r4, #100]
	vmov	r9, s14
	vmov	ip, s17
	eor	lr, r9, ip
	eor	r6, r6, lr
	eor	r6, r6, fp
	ldr	fp, [r4, #44]
	vmov	s3, lr
	eor	r6, r6, fp
	str	r6, [r4, #44]
	eor	r6, r6, r3
	str	r6, [r4, #108]
	vmov	r6, s22
	eor	fp, r6, lr
	vmov	lr, s19
	eor	lr, lr, fp
	eor	lr, lr, r1
	ldr	r1, [r4, #20]
	eor	lr, lr, r1
	str	lr, [r4, #20]
	eor	lr, lr, r5
	str	lr, [r4, #84]
	vmov	r1, s21
	eor	r5, r1, fp
	vmov	lr, s9
	eor	r2, r2, r5
	eor	lr, lr, r5
	ldr	r5, [r4, #16]
	eor	r2, r2, r5
	ldr	r5, [r4, #12]
	str	r2, [r4, #16]
	eor	lr, lr, r5
	vmov	r5, s0
	str	lr, [r4, #12]
	eor	lr, lr, r10
	str	lr, [r4, #76]
	eor	r2, r2, r5
	str	r2, [r4, #80]
	vmov	r2, s20
	vmov	s0, fp
	vmov	r10, s4
	uxth	r5, r2
	vmov	lr, s12
	eor	r10, r5, r10
	eor	r10, r10, lr
	vmov	fp, s18
	eor	r10, r10, fp
	eor	r10, r10, r6
	eor	r10, r10, ip
	eor	ip, ip, r0
	eor	r3, r3, ip
	vmov	ip, s15
	eor	r8, r8, r3
	eor	ip, ip, r3
	ldr	r3, [r4, #32]
	eor	r8, r8, r3
	ldr	r3, [r4, #0]
	str	r8, [r4, #32]
	eor	ip, ip, r3
	ldr	r3, [r4, #96]
	str	ip, [r4, #0]
	eor	r8, r8, r3
	str	r8, [r4, #96]
	ldr	r3, [r4, #56]
	eor	ip, ip, r9
	eor	r10, r10, r3
	str	r10, [r4, #56]
	eor	r10, r10, r6
	uxth	r6, r6
	eor	r6, r6, r5
	str	r10, [r4, #120]
	str	ip, [r4, #64]
	eor	r6, r6, r9
	vmov	r3, s1
	vmov	r8, s8
	eor	r5, r0, r1
	eor	r6, r6, r3
	eor	r6, r6, r5
	eor	r8, r8, r5
	ldr	r5, [r4, #60]
	eor	r6, r6, r5
	ldr	r5, [r4, #8]
	str	r6, [r4, #60]
	eor	r8, r8, r5
	eor	r6, r6, r2
	str	r8, [r4, #8]
	str	r6, [r4, #124]
	eor	r8, r8, r7
	uxth	r5, r3
	eor	lr, r5, lr
	vmov	r6, s3
	eor	lr, lr, r6
	eor	lr, lr, r1
	vmov	r1, s13
	eor	r1, r1, r5
	eor	r1, r1, r2
	eor	r1, r1, r0
	vmov	r0, s0
	eor	r1, r1, r0
	ldr	r0, [r4, #52]
	str	r8, [r4, #72]
	eor	r1, r1, r0
	ldr	r0, [r4, #48]
	str	r1, [r4, #52]
	eor	r1, r1, r3
	eor	lr, lr, r0
	str	lr, [r4, #48]
	eor	lr, lr, fp
	str	r1, [r4, #116]
	str	lr, [r4, #112]
	vpop	{s16-s28}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	btfy_gf2t16_s0_full_asm, .-btfy_gf2t16_s0_full_asm
	.align	2
	.global	ibtfy_gf2t16_s0_full_asm
	.syntax unified
	.type	ibtfy_gf2t16_s0_full_asm, %function
ibtfy_gf2t16_s0_full_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16-s31}
	mov	r4, r0
	ldr	r0, [r4, #108]
	ldr	r3, [r4, #112]
	ldr	r1, [r4, #44]
	ldr	r5, [r4, #48]
	eor	r2, r1, r0
	eor	r6, r5, r3
	ldr	r9, [r4, #88]
	ldr	r7, [r4, #24]
	uxth	r10, r9
	uxth	r8, r7
	eor	r8, r8, r10
	ldr	r10, [r4, #92]
	ldr	fp, [r4, #96]
	ldr	ip, [r4, #32]
	vmov	s0, r0
	eor	lr, ip, fp
	vmov	s3, r3
	eor	r9, r7, r9
	str	r2, [r4, #108]
	str	r6, [r4, #112]
	eor	r8, r8, r10
	vmov	s1, r2
	ldr	r0, [r4, #8]
	ldr	r1, [r4, #72]
	ldr	r3, [r4, #64]
	eor	r2, r0, r1
	eor	r5, r2, lr
	vmov	s4, r2
	eor	r8, r8, r5
	vmov	s2, r5
	ldr	r5, [r4, #0]
	uxth	fp, fp
	eor	r2, r3, r5
	eor	r3, r9, r2
	eor	r7, r6, r3
	vmov	s5, r2
	uxth	r2, r10
	vmov	s6, r5
	eor	r8, r8, r7
	ldr	r5, [r4, #28]
	vmov	s7, r7
	uxth	r7, r5
	eors	r7, r7, r2
	ldr	r2, [r4, #116]
	ldr	r10, [r4, #52]
	vmov	s11, r2
	eor	r5, r10, r2
	eors	r7, r7, r5
	uxth	r2, ip
	vmov	s10, r5
	eor	r2, r2, fp
	ldr	fp, [r4, #100]
	ldr	ip, [r4, #84]
	eor	r2, r2, fp
	eor	r2, r2, lr
	eor	r8, r8, r7
	vmov	s8, r7
	ldr	r7, [r4, #28]
	str	r8, [r4, #28]
	vmov	s9, r7
	ldr	r8, [r4, #12]
	ldr	r5, [r4, #76]
	vmov	s12, r6
	eor	r10, r8, r5
	eors	r2, r2, r6
	eor	r2, r2, r10
	vmov	s13, r10
	ldr	r6, [r4, #20]
	vmov	s14, ip
	eor	r10, r6, ip
	ldr	r6, [r4, #60]
	ldr	ip, [r4, #124]
	vmov	s15, r6
	eor	r7, r6, ip
	eor	ip, r10, r7
	vmov	s17, r7
	eor	r2, r2, ip
	ldr	r6, [r4, #36]
	vmov	s16, r10
	uxth	r10, r6
	uxth	r7, fp
	eor	r10, r10, r7
	eor	r10, r9, r10
	eor	r6, r6, fp
	eor	r2, r2, r10
	str	r2, [r4, #36]
	vmov	s19, r10
	uxth	r10, r1
	uxth	r0, r0
	eor	r0, r0, r10
	eors	r0, r0, r5
	ldr	r10, [r4, #56]
	ldr	r2, [r4, #4]
	vmov	s18, r9
	ldr	r7, [r4, #68]
	eors	r0, r0, r6
	eor	r9, r2, r7
	str	r9, [r4, #68]
	ldr	fp, [r4, #120]
	vmov	s20, r6
	eor	r6, r10, fp
	eors	r0, r0, r6
	vmov	s21, r10
	uxth	r5, r5
	uxth	r8, r8
	eor	r8, r8, r5
	eor	r0, r0, ip
	eor	r8, r3, r8
	eor	r0, r0, r8
	str	r0, [r4, #12]
	ldr	r0, [r4, #40]
	ldr	r5, [r4, #104]
	eor	r1, r1, lr
	eor	fp, r0, r5
	vmov	s22, lr
	ldr	lr, [r4, #16]
	str	fp, [r4, #104]
	ldr	r10, [r4, #80]
	vmov	s23, ip
	eor	ip, lr, r10
	vmov	s24, lr
	vmov	r10, s9
	ldr	lr, [r4, #92]
	eor	r1, r1, ip
	eor	r10, r10, lr
	eor	r9, r10, r9
	vmov	lr, s17
	eor	r1, r1, r9
	eor	r1, r1, lr
	eor	r1, r1, r8
	eor	r2, lr, r6
	str	r1, [r4, #8]
	vmov	r1, s4
	vmov	s9, r7
	vmov	r8, s3
	uxth	r7, r8
	ldr	r8, [r4, #48]
	str	r1, [r4, #72]
	uxth	r8, r8
	eor	r8, r8, r7
	vmov	r7, s11
	eor	r8, r8, r7
	eor	r8, r8, r10
	eor	r8, r8, r3
	vmov	s25, r3
	vmov	r3, s2
	eor	r8, r8, r3
	eor	r8, r8, fp
	eor	r8, r8, r2
	vmov	s27, r2
	ldr	r2, [r4, #52]
	vmov	lr, s1
	vmov	s26, r6
	eor	r6, lr, ip
	uxth	r2, r2
	uxth	r7, r7
	eors	r2, r2, r6
	eors	r7, r7, r2
	eor	r8, r8, r7
	uxth	r2, r0
	str	r8, [r4, #52]
	uxth	r5, r5
	eors	r2, r2, r5
	vmov	r5, s0
	vmov	s11, r6
	eors	r2, r2, r5
	vmov	r8, s16
	eor	r2, r2, r8
	eor	r6, r1, ip
	eor	r2, r2, fp
	vmov	s29, fp
	eors	r0, r0, r1
	vmov	s28, r6
	eors	r2, r2, r6
	ldr	r6, [r4, #44]
	uxth	r5, r5
	uxth	r6, r6
	vmov	fp, s7
	eor	r6, r6, fp
	eors	r5, r5, r6
	eors	r2, r2, r5
	str	r2, [r4, #44]
	vmov	r2, s13
	eor	r6, r2, r9
	vmov	r1, s10
	str	r10, [r4, #92]
	vmov	s0, r10
	eor	fp, r8, r1
	str	r8, [r4, #84]
	vmov	r8, s29
	eors	r0, r0, r6
	eor	r10, lr, fp
	eor	r0, r0, r10
	eors	r0, r0, r5
	str	r0, [r4, #40]
	vmov	r0, s6
	eor	r9, r3, r9
	eor	r5, r0, r9
	eor	r5, r5, r10
	ldr	r10, [r4, #4]
	vmov	r0, s9
	uxth	lr, r0
	uxth	r10, r10
	eor	r10, r10, lr
	eor	r5, r5, r10
	str	r5, [r4, #0]
	vmov	r5, s20
	vmov	lr, s5
	vmov	s2, r10
	eors	r3, r3, r5
	eor	r10, lr, r6
	vmov	s4, r6
	vmov	r0, s3
	vmov	r6, s23
	eors	r0, r0, r6
	eors	r0, r0, r7
	eor	r10, r3, r10
	eor	r0, r0, r10
	str	r0, [r4, #48]
	vmov	r7, s24
	eors	r3, r3, r7
	eor	r8, r8, fp
	vmov	r6, s8
	ldr	r0, [r4, #24]
	eor	r3, r3, r8
	eors	r0, r0, r6
	ldr	r6, [r4, #80]
	eor	r0, r0, r10
	str	r0, [r4, #24]
	vmov	r0, s22
	vmov	r10, s27
	str	ip, [r4, #80]
	eor	r3, r3, r10
	vmov	r10, s14
	ldr	ip, [r4, #20]
	str	r0, [r4, #96]
	uxth	ip, ip
	uxth	fp, r10
	eor	ip, ip, fp
	eor	r3, r3, ip
	str	r3, [r4, #16]
	ldr	r3, [r4, #64]
	str	lr, [r4, #64]
	vmov	s8, r3
	vmov	fp, s12
	vmov	lr, s26
	eor	r3, fp, lr
	eors	r3, r3, r1
	str	r2, [r4, #76]
	vmov	r1, s11
	eors	r2, r2, r1
	uxth	r7, r7
	uxth	r6, r6
	eors	r7, r7, r6
	eor	r7, r7, r10
	eors	r7, r7, r0
	eors	r7, r7, r2
	eors	r7, r7, r3
	eor	r7, r7, ip
	str	r7, [r4, #20]
	vmov	r0, s21
	eor	fp, r0, fp
	eor	fp, fp, r1
	vmov	r1, s15
	eor	fp, fp, r9
	ldr	r7, [r4, #124]
	uxth	r6, r1
	uxth	r7, r7
	eors	r6, r6, r7
	eor	fp, fp, r6
	vmov	r7, s0
	str	fp, [r4, #56]
	eors	r7, r7, r5
	ldr	r9, [r4, #32]
	vmov	r10, s28
	eor	r9, r9, r7
	eor	r9, r9, r10
	vmov	r10, s19
	eor	r9, r9, r10
	eor	r9, r9, r3
	ldr	r3, [r4, #120]
	str	r9, [r4, #32]
	uxth	r3, r3
	uxth	r0, r0
	eors	r0, r0, r3
	eors	r0, r0, r1
	vmov	r1, s1
	eors	r0, r0, r1
	vmov	r1, s25
	eors	r0, r0, r1
	eors	r0, r0, r5
	vmov	r1, s4
	eors	r0, r0, r1
	eor	r0, r0, r8
	eors	r0, r0, r6
	str	r0, [r4, #60]
	vmov	r0, s18
	vmov	r1, s8
	str	r0, [r4, #88]
	vmov	r0, s6
	str	r5, [r4, #100]
	uxth	r0, r0
	uxth	r1, r1
	eors	r0, r0, r1
	vmov	r1, s9
	eors	r0, r0, r1
	vmov	r1, s7
	eors	r0, r0, r1
	eor	r0, r0, r8
	eors	r0, r0, r7
	eors	r0, r0, r2
	vmov	r1, s2
	eors	r0, r0, r1
	str	r0, [r4, #4]
	vmov	r0, s10
	str	r0, [r4, #116]
	vmov	r0, s17
	str	lr, [r4, #120]
	str	r0, [r4, #124]
	add	r4, r4, #128
	ldr	r10, [r4, #0]
	ldr	r8, [r4, #16]
	ldr	r5, [r4, #48]
	ldr	r7, [r4, #80]
	ldr	r0, [r4, #56]
	ldr	r3, [r4, #112]
	eor	r9, r7, r8
	eor	r6, r3, r5
	ldr	ip, [r4, #64]
	ldr	r1, [r4, #120]
	uxth	fp, r10
	eor	r2, r1, r0
	vmov	s8, r8
	vmov	s26, r6
	vmov	s9, r2
	vmov	s1, r5
	uxth	lr, ip
	str	r9, [r4, #80]
	eor	ip, ip, r10
	vmov	s0, r3
	vmov	s4, r1
	vmov	s6, r7
	ldr	r5, [r4, #4]
	ldr	r8, [r4, #8]
	eor	fp, fp, lr
	str	r6, [r4, #112]
	vmov	s13, r9
	ldr	lr, [r4, #68]
	vmov	s2, r0
	vmov	s24, ip
	vmov	s10, r8
	uxth	r3, lr
	uxth	r0, r5
	eors	r0, r0, r3
	eor	lr, lr, r5
	eor	fp, fp, r0
	vmov	s3, r0
	eor	r10, ip, lr
	vmov	s7, lr
	ldr	lr, [r4, #72]
	vmov	s12, r10
	ldr	r0, [r4, #52]
	str	r2, [r4, #120]
	ldr	r3, [r4, #116]
	eor	r2, lr, r8
	vmov	s5, r0
	vmov	s30, r2
	eor	r1, r3, r0
	eor	lr, r10, r2
	ldr	r10, [r4, #84]
	ldr	r3, [r4, #104]
	ldr	r0, [r4, #40]
	eor	r8, lr, r9
	eor	r7, r3, r0
	vmov	s21, r7
	vmov	s11, lr
	ldr	lr, [r4, #20]
	uxth	r3, r3
	vmov	s14, lr
	eor	r9, r10, lr
	eor	r8, r8, r9
	ldr	r10, [r4, #24]
	ldr	lr, [r4, #88]
	vmov	s15, r9
	eor	r9, lr, r10
	eor	r8, r8, r9
	vmov	s16, r10
	ldr	lr, [r4, #92]
	ldr	r10, [r4, #28]
	vmov	s17, r9
	eor	r9, lr, r10
	eor	r8, r8, r9
	vmov	s19, r10
	vmov	s18, r9
	ldr	lr, [r4, #36]
	ldr	r9, [r4, #100]
	vmov	s20, lr
	eor	r10, r9, lr
	ldr	r9, [r4, #108]
	eor	r8, r8, r10
	eor	r8, r8, r7
	ldr	lr, [r4, #44]
	vmov	s28, r10
	eor	r7, r9, lr
	eor	r8, r8, r7
	eor	r8, r8, r6
	str	r7, [r4, #108]
	eor	r8, r8, r1
	eor	r5, r5, r8
	eor	r5, r5, fp
	uxth	r8, r0
	str	r5, [r4, #4]
	uxth	r9, r9
	eor	r8, r8, r3
	uxth	r5, lr
	eor	r3, ip, r2
	eor	r5, r5, r9
	vmov	r9, s13
	vmov	ip, s21
	eor	r8, r8, r5
	vmov	s22, r5
	eor	fp, r3, r9
	vmov	s23, fp
	vmov	r5, s15
	eor	r0, fp, r5
	vmov	fp, s17
	eors	r3, r3, r5
	eor	r3, r3, fp
	eor	r0, r0, fp
	eor	r0, r0, r10
	eor	r0, r0, ip
	eors	r0, r0, r6
	eor	lr, lr, r0
	ldr	r0, [r4, #116]
	eor	lr, lr, r8
	ldr	r8, [r4, #32]
	str	lr, [r4, #44]
	str	r1, [r4, #116]
	ldr	lr, [r4, #96]
	vmov	s25, r0
	eor	r0, lr, r8
	vmov	lr, s19
	vmov	s19, r8
	eors	r3, r3, r0
	eors	r3, r3, r6
	ldr	r8, [r4, #92]
	vmov	r6, s16
	eors	r3, r3, r1
	uxth	r8, r8
	uxth	r9, r6
	eor	r3, lr, r3
	uxth	lr, lr
	eor	lr, lr, r8
	vmov	s27, lr
	ldr	r6, [r4, #84]
	ldr	r8, [r4, #88]
	uxth	r6, r6
	str	fp, [r4, #88]
	uxth	r8, r8
	eor	r9, r9, r8
	ldr	r8, [r4, #124]
	eor	r9, r9, lr
	vmov	s29, r8
	eor	r3, r3, r9
	str	r3, [r4, #28]
	vmov	r3, s18
	str	r5, [r4, #84]
	ldr	r9, [r4, #60]
	str	r3, [r4, #92]
	eor	lr, r8, r9
	eor	r8, r2, r5
	vmov	r2, s9
	str	lr, [r4, #124]
	eor	r8, r8, r3
	eor	r8, r8, r0
	vmov	s31, lr
	eor	r8, r8, r10
	eor	r8, r8, ip
	vmov	ip, s14
	uxth	r10, ip
	eor	r10, r10, r6
	eor	r8, r8, r1
	vmov	r6, s6
	eor	r8, r8, r2
	eor	r8, r8, lr
	vmov	lr, s8
	uxth	r6, r6
	eor	r8, lr, r8
	eor	r8, r8, r10
	str	r8, [r4, #16]
	ldr	r8, [r4, #12]
	uxth	lr, lr
	vmov	s6, r8
	eor	lr, lr, r6
	ldr	r6, [r4, #76]
	eor	lr, lr, r10
	eor	r10, r6, r8
	vmov	r6, s13
	eor	r8, r10, r6
	vmov	r6, s26
	eor	r8, r8, r5
	eor	r8, r8, fp
	eor	r8, r8, r3
	eor	r8, r8, r0
	eor	r8, r8, r7
	eor	r8, r8, r6
	eor	r8, r8, r1
	eor	r8, r8, r2
	eor	ip, ip, r8
	eor	ip, ip, lr
	str	ip, [r4, #20]
	ldr	r8, [r4, #96]
	str	r0, [r4, #96]
	vmov	s8, r8
	vmov	lr, s29
	uxth	lr, lr
	uxth	ip, r9
	eor	ip, ip, lr
	vmov	r8, s2
	vmov	lr, s4
	uxth	lr, lr
	uxth	r6, r8
	vmov	s4, ip
	eor	r6, r6, lr
	eor	r6, r6, ip
	vmov	lr, s12
	eor	ip, lr, r10
	eor	ip, ip, r5
	eor	ip, ip, fp
	eor	ip, ip, r3
	vmov	fp, s28
	vmov	lr, s21
	eor	ip, ip, fp
	str	lr, [r4, #104]
	eor	ip, ip, lr
	vmov	fp, s31
	eor	ip, ip, r7
	eor	ip, ip, fp
	eor	r9, r9, ip
	eor	r9, r9, r6
	str	r9, [r4, #60]
	vmov	r9, s30
	vmov	r6, s7
	eor	ip, r6, r9
	eor	r9, ip, r10
	eor	r9, r9, r5
	eor	r9, r9, r3
	eor	r9, r9, r0
	ldr	r6, [r4, #0]
	eor	r9, r9, r7
	eor	r9, r9, r1
	eor	r6, r6, r9
	vmov	r9, s3
	eor	r6, r6, r9
	str	r6, [r4, #0]
	vmov	r9, s4
	vmov	r6, s13
	vmov	s3, r7
	eor	ip, ip, r6
	eor	ip, ip, r3
	eor	ip, ip, r0
	eor	ip, ip, r7
	eor	ip, ip, r2
	eor	r8, r8, ip
	eor	r8, r8, r9
	vmov	ip, s12
	str	r8, [r4, #56]
	ldr	r9, [r4, #100]
	eor	ip, ip, r5
	vmov	r8, s24
	vmov	s2, r9
	str	r8, [r4, #64]
	vmov	r8, s28
	vmov	r9, s17
	str	r8, [r4, #100]
	eor	ip, ip, r9
	eor	ip, ip, r8
	eor	ip, ip, r2
	vmov	r2, s6
	eor	ip, ip, fp
	ldr	fp, [r4, #76]
	eor	ip, r2, ip
	vmov	s6, r0
	uxth	r2, r2
	uxth	fp, fp
	str	r10, [r4, #76]
	eor	r2, r2, fp
	vmov	fp, s10
	uxth	r7, fp
	ldr	fp, [r4, #72]
	uxth	fp, fp
	eor	r7, r7, fp
	eors	r7, r7, r2
	eor	ip, ip, r7
	str	ip, [r4, #12]
	vmov	r7, s11
	eor	r7, r7, r10
	eor	fp, r7, r6
	eor	ip, fp, r9
	vmov	s4, fp
	vmov	fp, s16
	eors	r7, r7, r5
	eor	ip, ip, r3
	eor	r10, r10, r5
	eor	r10, r10, r9
	eor	r7, r7, r9
	eors	r7, r7, r3
	eor	ip, ip, r0
	eor	ip, ip, r8
	eors	r7, r7, r0
	eor	ip, ip, r1
	eor	fp, fp, ip
	eor	r7, r7, lr
	ldr	lr, [r4, #40]
	vmov	ip, s27
	eor	fp, fp, ip
	str	fp, [r4, #24]
	vmov	fp, s3
	eor	r7, r7, fp
	vmov	ip, s26
	eor	r7, r7, ip
	eors	r7, r7, r1
	eor	lr, lr, r7
	vmov	r7, s22
	eor	lr, lr, r7
	vmov	r7, s7
	str	lr, [r4, #40]
	eor	lr, r7, r6
	str	r7, [r4, #68]
	vmov	r7, s25
	eor	lr, lr, r9
	eor	lr, lr, r3
	uxth	r7, r7
	eor	lr, lr, r0
	vmov	r0, s31
	eor	lr, lr, r0
	vmov	r0, s10
	eor	r0, r0, lr
	vmov	lr, s20
	eors	r0, r0, r2
	str	r0, [r4, #8]
	vmov	r0, s30
	eors	r6, r6, r0
	eor	r6, r6, r9
	vmov	r2, s9
	eors	r6, r6, r3
	vmov	s9, r1
	vmov	r0, s2
	eor	r6, r6, r8
	eor	r6, r6, fp
	eor	r6, r6, ip
	eors	r6, r6, r1
	uxth	r1, lr
	eors	r6, r6, r2
	vmov	r2, s19
	uxth	r0, r0
	eors	r6, r6, r2
	uxth	r2, r2
	eors	r1, r1, r0
	vmov	r0, s5
	eors	r6, r6, r1
	str	r6, [r4, #32]
	uxth	r6, r0
	eors	r6, r6, r7
	vmov	r7, s4
	vmov	r0, s6
	eor	r10, r10, r0
	eors	r7, r7, r5
	eor	r10, r10, r8
	vmov	r5, s21
	eors	r7, r7, r3
	eors	r7, r7, r0
	eor	r7, r7, r8
	eor	r7, r7, fp
	vmov	r3, s1
	eor	r10, r10, r5
	eor	r7, r7, ip
	eor	r10, r10, fp
	eor	r10, r10, ip
	eors	r7, r7, r3
	eors	r7, r7, r6
	str	r7, [r4, #48]
	vmov	r7, s31
	eor	r10, r10, r7
	eor	lr, lr, r10
	uxth	r3, r3
	vmov	r7, s8
	uxth	r7, r7
	eors	r2, r2, r7
	eors	r2, r2, r1
	eor	lr, lr, r2
	vmov	r2, s18
	vmov	r1, s30
	str	lr, [r4, #36]
	str	r1, [r4, #72]
	vmov	r1, s23
	eor	r1, r1, r9
	eors	r1, r1, r2
	eors	r1, r1, r0
	eors	r1, r1, r5
	eor	r1, r1, fp
	vmov	r0, s9
	eors	r1, r1, r0
	vmov	r0, s5
	eors	r0, r0, r1
	vmov	r1, s0
	uxth	r1, r1
	eors	r3, r3, r1
	eors	r3, r3, r6
	eors	r0, r0, r3
	str	r0, [r4, #52]
	add	r4, r4, #128
	ldr	r0, [r4, #124]
	ldr	r7, [r4, #32]
	ldr	r8, [r4, #36]
	ldr	r9, [r4, #40]
	ldr	r10, [r4, #44]
	ldr	fp, [r4, #48]
	ldr	ip, [r4, #52]
	ldr	lr, [r4, #56]
	uxth	r1, r0
	ldr	r3, [r4, #112]
	ldr	r5, [r4, #116]
	ldr	r6, [r4, #120]
	vmov	s0, r1
	ldr	r1, [r4, #60]
	vmov	s2, r8
	vmov	s1, r10
	vmov	s5, r9
	ldr	r8, [r4, #68]
	uxth	r9, r7
	vmov	s3, r8
	ldr	r8, [r4, #72]
	vmov	s6, r7
	eor	r7, fp, r3
	vmov	s4, r8
	ldr	r8, [r4, #76]
	ldr	r2, [r4, #80]
	vmov	s7, r3
	uxth	r3, r2
	vmov	s8, r3
	vmov	s9, r9
	eor	r9, lr, r7
	vmov	s10, r9
	ldr	r9, [r4, #0]
	eors	r0, r0, r1
	vmov	s11, r9
	eor	r9, ip, r5
	uxth	r5, r5
	uxth	fp, fp
	vmov	s15, fp
	ldr	r10, [r4, #64]
	vmov	s14, ip
	uxth	ip, r10
	uxth	r10, r8
	vmov	s21, r8
	str	r7, [r4, #112]
	ldr	r3, [r4, #84]
	ldr	r2, [r4, #88]
	vmov	s13, r5
	uxth	r5, r3
	uxth	r3, r6
	eor	r6, lr, r6
	uxth	lr, lr
	str	r0, [r4, #124]
	str	r9, [r4, #116]
	vmov	s12, r9
	uxth	r9, r2
	vmov	fp, s5
	vmov	s16, ip
	uxth	ip, fp
	vmov	s17, ip
	ldr	ip, [r4, #100]
	vmov	s19, r10
	vmov	s18, ip
	vmov	ip, s2
	uxth	r10, ip
	vmov	s20, r10
	ldr	r10, [r4, #24]
	ldr	r8, [r4, #28]
	eor	r2, r10, r2
	vmov	s22, r1
	uxth	r1, r10
	eor	r1, r1, r9
	uxth	r9, r8
	ldr	fp, [r4, #96]
	vmov	s23, r9
	vmov	r9, s9
	uxth	r8, fp
	eor	r9, r9, r8
	eor	r9, r9, ip
	ldr	r8, [r4, #20]
	eors	r7, r7, r2
	str	r2, [r4, #88]
	vmov	s24, r7
	vmov	s9, r1
	ldr	r1, [r4, #108]
	eor	lr, lr, r3
	vmov	r3, s22
	eor	lr, lr, r3
	vmov	r3, s10
	vmov	s10, r9
	str	r6, [r4, #120]
	eors	r5, r5, r6
	uxth	r7, r8
	eors	r7, r7, r5
	vmov	s26, r7
	vmov	r7, s6
	eor	fp, r7, fp
	ldr	r10, [r4, #16]
	ldr	ip, [r4, #12]
	eors	r2, r2, r0
	vmov	r5, s4
	vmov	s25, lr
	uxth	lr, r5
	vmov	s28, lr
	vmov	r9, s1
	vmov	s27, r8
	eor	r8, r9, r1
	eor	r3, r3, fp
	str	fp, [r4, #96]
	eor	r3, r3, r8
	vmov	lr, s3
	ldr	r7, [r4, #4]
	str	r8, [r4, #108]
	eor	r5, r7, lr
	uxth	lr, lr
	eors	r3, r3, r5
	vmov	s3, r3
	vmov	s30, lr
	vmov	lr, s19
	str	r5, [r4, #68]
	vmov	r3, s21
	vmov	s29, r5
	eor	r5, ip, r3
	uxth	ip, ip
	eor	ip, ip, lr
	str	r5, [r4, #76]
	eor	ip, r2, ip
	vmov	s19, r2
	ldr	r2, [r4, #80]
	uxth	lr, r1
	eor	r2, r10, r2
	uxth	r9, r9
	eor	r9, r9, lr
	vmov	s31, r1
	vmov	r1, s16
	vmov	s16, r9
	vmov	s1, r2
	vmov	lr, s11
	str	r2, [r4, #80]
	uxth	r2, lr
	eors	r2, r2, r1
	eors	r2, r2, r7
	eor	r1, r10, fp
	vmov	r10, s7
	eor	lr, r10, r8
	eor	lr, lr, r6
	vmov	s7, lr
	vmov	lr, s15
	uxth	r10, r10
	eor	lr, lr, r10
	vmov	r10, s14
	eor	lr, lr, r10
	eor	lr, lr, r0
	vmov	s14, lr
	vmov	s15, r0
	eors	r2, r2, r5
	ldr	r9, [r4, #8]
	uxth	r10, r10
	vmov	lr, s13
	eor	r10, r10, lr
	vmov	s13, r10
	vmov	lr, s4
	eor	r10, r9, lr
	uxth	r9, r9
	vmov	r0, s28
	eor	r9, r9, r0
	eor	r9, r9, r3
	vmov	r0, s6
	eors	r0, r0, r6
	eor	r9, r9, r6
	vmov	s6, r0
	str	r10, [r4, #72]
	vmov	s21, r10
	vmov	r6, s30
	uxth	r7, r7
	eors	r7, r7, r6
	vmov	r10, s10
	vmov	s10, r7
	eor	r3, fp, r5
	vmov	r6, s27
	ldr	r0, [r4, #84]
	vmov	r7, s24
	eors	r0, r0, r6
	eor	r10, r10, r0
	eor	r10, r10, r5
	eor	r10, r10, r7
	vmov	s28, r10
	str	r0, [r4, #84]
	vmov	r10, s2
	vmov	lr, s18
	eor	r10, r10, lr
	eor	r1, r1, r10
	str	r10, [r4, #100]
	eor	r10, r0, r10
	vmov	s2, r1
	eor	r2, r2, r10
	vmov	s18, r2
	uxth	lr, lr
	vmov	r1, s20
	eor	r1, r1, lr
	vmov	lr, s29
	eor	lr, lr, r10
	eor	r9, r9, lr
	eor	r5, r5, lr
	eor	r9, r9, ip
	vmov	lr, s9
	str	r9, [r4, #12]
	ldr	r9, [r4, #92]
	vmov	s9, ip
	eor	lr, lr, r9
	vmov	s20, r1
	eor	lr, lr, r0
	vmov	ip, s11
	eor	r0, ip, r0
	eor	r0, r0, r8
	eor	r8, r8, r7
	vmov	r2, s12
	vmov	r7, s22
	uxth	r7, r7
	vmov	r1, s0
	eors	r7, r7, r1
	ldr	r1, [r4, #16]
	vmov	s0, r7
	eor	lr, lr, r2
	vmov	r7, s8
	uxth	r1, r1
	eors	r1, r1, r7
	eors	r1, r1, r6
	eors	r1, r1, r2
	eor	r1, r1, r8
	eors	r1, r1, r3
	vmov	r6, s26
	eors	r1, r1, r6
	str	r1, [r4, #20]
	uxth	r1, r9
	vmov	r7, s23
	eors	r7, r7, r1
	eor	lr, lr, r7
	ldr	r1, [r4, #64]
	vmov	s8, lr
	eor	r1, r1, ip
	vmov	ip, s25
	eor	ip, ip, r1
	vmov	s11, r7
	ldr	r7, [r4, #28]
	eor	ip, ip, r5
	eor	r7, r7, r9
	eors	r2, r2, r7
	vmov	r9, s4
	eor	r9, r9, r7
	vmov	s4, r9
	str	r1, [r4, #64]
	eor	fp, fp, r1
	vmov	lr, s5
	eor	r1, lr, r1
	eor	r1, r1, r8
	vmov	r9, s10
	eors	r0, r0, r2
	eor	r0, r0, r9
	eors	r0, r0, r3
	str	r0, [r4, #0]
	vmov	r0, s21
	eors	r2, r2, r0
	eors	r5, r5, r2
	str	r7, [r4, #92]
	eors	r1, r1, r5
	vmov	r3, s16
	eors	r1, r1, r3
	str	r1, [r4, #40]
	ldr	r1, [r4, #104]
	vmov	s5, r5
	eor	lr, lr, r1
	str	lr, [r4, #104]
	vmov	r5, s17
	uxth	r1, r1
	eors	r5, r5, r1
	vmov	r1, s31
	eors	r5, r5, r1
	eor	r5, r5, lr
	eor	r5, r5, r10
	vmov	r1, s28
	eors	r5, r5, r3
	eor	r1, r1, lr
	vmov	r3, s15
	eors	r1, r1, r3
	vmov	r3, s20
	eors	r1, r1, r3
	str	r1, [r4, #36]
	vmov	r1, s2
	eor	r1, r1, lr
	eor	lr, lr, r8
	eor	r7, r7, lr
	eors	r1, r1, r2
	vmov	r8, s19
	eor	r1, r1, r8
	eors	r1, r1, r6
	str	r1, [r4, #16]
	vmov	r1, s1
	eors	r2, r2, r1
	vmov	r6, s3
	eor	r1, r1, fp
	vmov	r8, s4
	eor	lr, lr, r2
	eors	r6, r6, r2
	vmov	r2, s18
	eor	r2, r2, lr
	eor	r2, r2, r9
	str	r2, [r4, #4]
	vmov	r2, s6
	eor	r2, r2, lr
	eors	r2, r2, r3
	str	r2, [r4, #32]
	vmov	r3, s7
	ldr	r2, [r4, #24]
	eor	ip, ip, r7
	eor	r2, r2, fp
	eors	r3, r3, r1
	eors	r0, r0, r1
	eor	r8, r8, r1
	vmov	r1, s9
	eor	r8, r8, r1
	vmov	r1, s24
	eors	r1, r1, r0
	str	r8, [r4, #8]
	vmov	r8, s14
	eor	r8, r8, r0
	vmov	r0, s5
	eors	r5, r5, r1
	eor	r8, r8, r7
	eors	r3, r3, r0
	eors	r2, r2, r0
	vmov	r0, s11
	eors	r2, r2, r0
	vmov	r0, s13
	eors	r3, r3, r0
	eor	r8, r8, r0
	vmov	r0, s0
	eor	ip, ip, r0
	eors	r6, r6, r0
	vmov	r0, s8
	eors	r0, r0, r1
	str	r2, [r4, #24]
	str	r8, [r4, #52]
	str	ip, [r4, #60]
	str	r3, [r4, #48]
	str	r6, [r4, #56]
	str	r0, [r4, #28]
	str	r5, [r4, #44]
	add	r4, r4, #128
	ldr	r0, [r4, #84]
	ldr	r1, [r4, #88]
	ldr	r2, [r4, #92]
	ldr	r3, [r4, #96]
	ldr	r5, [r4, #100]
	ldr	r6, [r4, #104]
	ldr	r7, [r4, #108]
	ldr	r8, [r4, #112]
	ldr	r9, [r4, #116]
	ldr	r10, [r4, #120]
	ldr	fp, [r4, #124]
	vmov	s0, r7
	vmov	s1, r5
	vmov	s8, r0
	ldr	lr, [r4, #32]
	ldr	r7, [r4, #36]
	ldr	r5, [r4, #40]
	vmov	s2, r6
	uxth	r6, r5
	ldr	r5, [r4, #24]
	ldr	ip, [r4, #28]
	vmov	s4, r1
	vmov	s3, r6
	uxth	r1, r7
	ldr	r6, [r4, #20]
	vmov	s5, r1
	vmov	s6, r5
	ldr	r5, [r4, #76]
	uxth	r0, r9
	vmov	s7, r5
	ldr	r1, [r4, #72]
	vmov	s9, r8
	uxth	r8, r1
	vmov	s10, r8
	eor	r8, ip, r2
	uxth	r9, ip
	uxth	r2, r2
	eor	r9, r9, r2
	vmov	s11, r9
	uxth	r2, r3
	eor	r3, lr, r3
	uxth	r9, lr
	eor	r9, r9, r2
	eor	r9, r9, r7
	ldr	ip, [r4, #12]
	ldr	r2, [r4, #16]
	ldr	r7, [r4, #8]
	uxth	r1, r6
	vmov	s12, r7
	uxth	r7, ip
	vmov	s13, ip
	ldr	ip, [r4, #48]
	vmov	s14, r7
	ldr	r7, [r4, #52]
	vmov	s17, r9
	vmov	s16, r1
	vmov	s19, r7
	vmov	s18, r6
	ldr	r7, [r4, #4]
	ldr	r5, [r4, #80]
	str	r8, [r4, #92]
	vmov	s15, r8
	ldr	r9, [r4, #64]
	ldr	r6, [r4, #68]
	ldr	r8, [r4, #56]
	ldr	r1, [r4, #60]
	uxth	lr, ip
	vmov	s20, r3
	str	r3, [r4, #96]
	eor	r3, r8, r10
	eor	r8, r2, r5
	eors	r0, r0, r3
	vmov	s21, r0
	uxth	r0, r1
	eor	r1, r1, fp
	vmov	s22, r0
	eor	r0, r7, r6
	uxth	r6, r6
	vmov	s24, r6
	uxth	r6, r9
	vmov	s25, r6
	vmov	s26, r7
	vmov	s27, fp
	str	r8, [r4, #80]
	vmov	s29, r8
	str	r3, [r4, #120]
	uxth	r5, r5
	vmov	s23, r0
	str	r0, [r4, #68]
	vmov	r0, s9
	eor	ip, ip, r0
	str	r1, [r4, #124]
	str	ip, [r4, #112]
	ldr	r9, [r4, #116]
	vmov	r6, s19
	eor	r9, r6, r9
	str	r9, [r4, #116]
	vmov	r7, s18
	vmov	s28, r9
	vmov	fp, s8
	eor	r9, r7, fp
	vmov	r8, s17
	eor	r8, r8, r9
	vmov	s8, r8
	uxth	fp, fp
	vmov	r8, s16
	eor	r8, r8, fp
	eor	fp, r0, r1
	eor	r8, r3, r8
	uxth	r0, r0
	eor	lr, lr, r0
	eor	lr, lr, r6
	vmov	r0, s15
	vmov	s9, fp
	eor	lr, lr, r0
	vmov	s16, r8
	str	r9, [r4, #84]
	vmov	r8, s4
	vmov	s17, lr
	vmov	fp, s6
	eor	lr, fp, r8
	uxth	r8, r2
	eor	r8, r8, r5
	eor	r8, r8, r7
	vmov	r5, s20
	eor	r8, r8, r5
	eor	r8, r8, ip
	vmov	s6, r8
	str	lr, [r4, #88]
	eor	ip, lr, ip
	eor	lr, lr, r1
	uxth	fp, fp
	uxth	r7, r10
	vmov	r8, s29
	eor	r10, r10, r8
	vmov	s18, r10
	vmov	r10, s2
	vmov	s30, r1
	eor	r1, r10, ip
	vmov	s31, r1
	vmov	r2, s21
	uxth	r6, r6
	eors	r6, r6, r2
	vmov	r2, s12
	vmov	s19, r6
	ldr	r6, [r4, #72]
	ldr	r1, [r4, #44]
	eors	r6, r6, r2
	str	r6, [r4, #72]
	vmov	s21, r6
	ldr	r6, [r4, #40]
	vmov	s15, r9
	eor	r6, r6, r10
	vmov	s2, r6
	str	r6, [r4, #104]
	vmov	r6, s3
	uxth	r10, r10
	eor	r6, r6, r10
	eor	r10, r2, r0
	eor	r10, r10, r5
	eors	r6, r6, r1
	eor	r6, r6, r9
	vmov	s3, r6
	vmov	r6, s28
	eor	r10, r10, r8
	eors	r0, r0, r6
	vmov	r5, s1
	uxth	r9, r5
	vmov	r5, s5
	eor	r5, r5, r9
	uxth	r8, r1
	vmov	r6, s22
	vmov	s5, r5
	vmov	r9, s27
	uxth	r5, r9
	eors	r6, r6, r5
	vmov	r5, s7
	vmov	s22, r6
	uxth	r6, r5
	vmov	r5, s14
	eors	r5, r5, r6
	eor	r5, lr, r5
	eor	r10, r10, r5
	str	r10, [r4, #8]
	vmov	r6, s10
	uxth	r2, r2
	eors	r2, r2, r6
	vmov	r6, s13
	vmov	s10, lr
	eors	r2, r2, r6
	vmov	lr, s0
	eor	r1, r1, lr
	uxth	lr, lr
	eor	r8, r8, lr
	eors	r2, r2, r3
	vmov	s12, r3
	vmov	r3, s8
	eors	r3, r3, r1
	vmov	s8, r5
	vmov	r5, s17
	eors	r5, r5, r1
	str	r1, [r4, #108]
	vmov	s14, r5
	ldr	r10, [r4, #0]
	eors	r1, r1, r0
	vmov	lr, s26
	vmov	s0, r8
	eor	r3, r3, ip
	uxth	r8, lr
	vmov	r5, s24
	eor	r8, r8, r5
	ldr	r5, [r4, #56]
	eor	r8, r1, r8
	uxth	r5, r5
	eors	r5, r5, r7
	vmov	r7, s4
	eor	r5, r5, r9
	eor	r9, r7, r0
	uxth	r7, r7
	eor	fp, fp, r7
	ldr	r7, [r4, #28]
	vmov	s4, r8
	eor	fp, fp, r7
	vmov	r7, s28
	eor	fp, fp, r7
	ldr	r8, [r4, #16]
	eor	fp, fp, ip
	eor	r8, r8, r7
	vmov	s17, fp
	vmov	r7, s2
	ldr	fp, [r4, #64]
	eor	ip, ip, r7
	eor	fp, r10, fp
	eor	r5, r5, fp
	str	fp, [r4, #64]
	eor	r5, r5, ip
	vmov	s24, ip
	vmov	ip, s7
	eor	r6, r6, ip
	str	r6, [r4, #76]
	vmov	ip, s30
	eors	r3, r3, r6
	eor	r3, r3, ip
	eor	r9, r9, r6
	vmov	ip, s6
	eors	r6, r6, r1
	vmov	s6, r1
	vmov	r1, s5
	eors	r3, r3, r1
	ldr	r1, [r4, #36]
	str	r3, [r4, #36]
	eor	ip, ip, r6
	vmov	r3, s16
	eor	ip, ip, r3
	str	ip, [r4, #20]
	vmov	ip, s1
	eor	r1, r1, ip
	vmov	s1, fp
	str	r1, [r4, #100]
	vmov	ip, s15
	eor	r8, r8, r1
	eor	r1, ip, r1
	eors	r2, r2, r1
	vmov	fp, s8
	eor	r2, r2, fp
	str	r2, [r4, #12]
	vmov	fp, s25
	uxth	r2, r10
	eor	r2, r2, fp
	eor	r2, r2, lr
	vmov	fp, s23
	eors	r2, r2, r1
	eor	r1, r1, fp
	eors	r6, r6, r1
	eor	r9, r9, r1
	vmov	r1, s22
	eors	r5, r5, r6
	eors	r5, r5, r1
	str	r5, [r4, #60]
	vmov	r5, s20
	eor	r10, r10, r5
	eor	r10, r10, ip
	vmov	ip, s21
	eor	r5, r5, ip
	ldr	lr, [r4, #32]
	eor	r8, r8, r5
	eor	lr, lr, ip
	eor	lr, lr, r0
	vmov	r0, s12
	eor	lr, lr, r0
	vmov	r0, s4
	eor	r10, r10, r0
	eor	r8, r8, r7
	vmov	r7, s10
	eor	r8, r8, r7
	eor	r8, r8, r3
	str	r8, [r4, #16]
	vmov	r3, s18
	vmov	r7, s1
	str	r10, [r4, #0]
	eors	r7, r7, r5
	eors	r3, r3, r5
	vmov	r5, s6
	eors	r3, r3, r5
	eor	r3, r3, fp
	eors	r3, r3, r1
	str	r3, [r4, #56]
	vmov	r1, s31
	eors	r1, r1, r7
	vmov	r3, s29
	eors	r7, r7, r3
	vmov	r5, s24
	eors	r3, r3, r5
	vmov	r8, s9
	eors	r2, r2, r3
	eors	r2, r2, r0
	eor	r8, r8, r7
	eor	lr, lr, r3
	str	r2, [r4, #4]
	vmov	r0, s5
	eor	lr, lr, r0
	vmov	r0, s11
	eors	r0, r0, r7
	eors	r7, r7, r5
	vmov	r3, s14
	vmov	r2, s3
	vmov	r5, s17
	eors	r5, r5, r0
	eor	r9, r9, r0
	str	lr, [r4, #32]
	eors	r2, r2, r7
	vmov	r0, s0
	eors	r1, r1, r6
	eors	r2, r2, r0
	eors	r1, r1, r0
	eors	r3, r3, r7
	vmov	r0, s19
	eor	r8, r8, r6
	eor	r8, r8, r0
	eors	r3, r3, r0
	str	r9, [r4, #24]
	str	r5, [r4, #28]
	str	r1, [r4, #40]
	str	r2, [r4, #44]
	str	r3, [r4, #52]
	str	r8, [r4, #48]
	add	r4, r4, #128
	ldr	r3, [r4, #24]
	ldr	r5, [r4, #28]
	ldr	r0, [r4, #32]
	vmov	s10, r3
	vmov	s0, r5
	ldr	r7, [r4, #16]
	ldr	r2, [r4, #20]
	ldr	r9, [r4, #64]
	ldr	r10, [r4, #68]
	ldr	fp, [r4, #72]
	ldr	ip, [r4, #76]
	ldr	lr, [r4, #80]
	ldr	r5, [r4, #84]
	vmov	s1, lr
	vmov	s2, ip
	ldr	lr, [r4, #88]
	ldr	ip, [r4, #92]
	uxth	r6, r0
	ldr	r1, [r4, #0]
	vmov	s5, r9
	vmov	s4, r1
	vmov	s12, lr
	eor	lr, r2, r5
	vmov	s3, ip
	ldr	r3, [r4, #124]
	ldr	ip, [r4, #96]
	ldr	r1, [r4, #100]
	ldr	r9, [r4, #104]
	vmov	s11, r3
	ldr	r8, [r4, #60]
	vmov	s6, r9
	ldr	r9, [r4, #108]
	vmov	s18, r8
	uxth	r5, r5
	vmov	s15, lr
	str	lr, [r4, #84]
	vmov	s13, r5
	vmov	s14, r2
	vmov	s7, r9
	uxth	r5, r10
	ldr	r3, [r4, #12]
	ldr	r9, [r4, #112]
	uxth	r2, r3
	vmov	s17, r3
	uxth	r3, r8
	vmov	s8, r9
	eor	r8, r0, ip
	ldr	r9, [r4, #116]
	vmov	s16, r5
	ldr	r5, [r4, #8]
	vmov	s9, r9
	ldr	lr, [r4, #4]
	uxth	ip, ip
	eor	r6, r6, ip
	eor	ip, r5, fp
	str	r8, [r4, #96]
	str	ip, [r4, #72]
	eors	r6, r6, r1
	vmov	s19, r6
	eor	r6, lr, r10
	ldr	r9, [r4, #120]
	uxth	r0, r7
	str	r6, [r4, #68]
	vmov	s20, r6
	eors	r2, r2, r6
	vmov	r7, s4
	uxth	fp, fp
	uxth	lr, lr
	vmov	s28, ip
	uxth	r6, r9
	vmov	s21, r6
	uxth	r6, r1
	vmov	s22, r6
	vmov	s23, r0
	vmov	r6, s12
	vmov	s12, r8
	vmov	r1, s10
	vmov	r8, s11
	uxth	r0, r8
	eor	r9, r1, r6
	vmov	s25, r9
	eors	r3, r3, r0
	ldr	r0, [r4, #40]
	uxth	r6, r6
	uxth	r8, r7
	vmov	s24, r3
	vmov	r3, s5
	str	r9, [r4, #88]
	uxth	r9, r3
	eors	r3, r3, r7
	eor	r8, r8, r9
	eor	r8, r8, r10
	vmov	r9, s6
	eor	r10, r0, r9
	str	r3, [r4, #64]
	vmov	r7, s1
	str	r10, [r4, #104]
	vmov	s26, r8
	uxth	r8, r5
	eor	r8, r8, fp
	vmov	fp, s17
	eor	r8, r8, fp
	vmov	s27, r8
	uxth	r8, r1
	uxth	r0, r0
	eor	r8, r8, r6
	vmov	r6, s3
	eor	r8, r8, r6
	eor	r8, r8, ip
	vmov	ip, s16
	eor	r8, r8, r3
	vmov	s5, r8
	eor	lr, lr, ip
	vmov	s3, r10
	ldr	r8, [r4, #16]
	uxth	ip, r9
	eor	r0, r0, ip
	vmov	s16, r0
	eor	r8, r8, r7
	vmov	r0, s25
	vmov	ip, s2
	eor	fp, fp, ip
	str	r8, [r4, #80]
	str	fp, [r4, #76]
	vmov	s2, lr
	uxth	r1, r6
	uxth	ip, ip
	eor	ip, ip, r2
	vmov	lr, s11
	vmov	r2, s18
	eor	lr, r2, lr
	vmov	r2, s15
	eor	r5, r2, r0
	vmov	r0, s0
	vmov	s17, r5
	uxth	r5, r0
	str	lr, [r4, #124]
	eors	r5, r5, r1
	eors	r0, r0, r6
	uxth	r1, r7
	eors	r7, r7, r0
	str	r0, [r4, #92]
	vmov	s11, ip
	eor	r9, r9, r0
	eor	r9, r9, r3
	eors	r7, r7, r2
	vmov	s29, r5
	ldr	ip, [r4, #56]
	vmov	r5, s23
	vmov	s31, r7
	eors	r5, r5, r1
	vmov	r1, s14
	eors	r5, r5, r1
	eor	r9, r9, lr
	vmov	r6, s8
	vmov	r1, s12
	eors	r5, r5, r1
	vmov	s23, r5
	vmov	r7, s16
	vmov	r1, s20
	vmov	r2, s7
	ldr	r5, [r4, #52]
	vmov	s30, r5
	eor	r5, ip, r1
	eor	r1, r1, fp
	eor	r5, r5, r10
	vmov	s0, r5
	uxth	r5, r6
	vmov	s1, r5
	uxth	r10, r2
	ldr	r2, [r4, #8]
	ldr	r5, [r4, #120]
	eor	r2, r2, r8
	eor	r2, r2, lr
	eor	r5, ip, r5
	str	r5, [r4, #120]
	uxth	ip, ip
	vmov	s6, r5
	vmov	r5, s14
	vmov	s14, lr
	vmov	lr, s13
	uxth	r5, r5
	vmov	s13, r3
	eor	r5, r5, lr
	vmov	s20, r5
	ldr	lr, [r4, #36]
	ldr	r5, [r4, #44]
	ldr	r3, [r4, #48]
	eors	r7, r7, r5
	vmov	s8, r3
	eors	r6, r6, r3
	eor	r9, r9, r6
	eor	r7, r7, r8
	eor	r8, r0, r8
	vmov	s16, r8
	vmov	r8, s22
	uxth	r3, lr
	eor	r3, r3, r8
	vmov	r8, s21
	eor	ip, ip, r8
	vmov	r8, s18
	eor	ip, ip, r8
	vmov	s18, r3
	str	r6, [r4, #112]
	eor	ip, ip, r0
	vmov	r8, s30
	uxth	r3, r8
	vmov	r0, s17
	eor	ip, ip, r0
	eor	ip, ip, r1
	vmov	s21, ip
	vmov	ip, s9
	uxth	lr, ip
	eor	ip, r8, ip
	eor	r7, r7, ip
	vmov	r8, s11
	eor	r3, r3, lr
	vmov	lr, s12
	str	ip, [r4, #116]
	eors	r7, r7, r0
	eor	r0, lr, r0
	eor	fp, fp, r0
	eors	r2, r2, r0
	vmov	s17, fp
	eor	r2, r2, r8
	str	r2, [r4, #8]
	eors	r0, r0, r1
	uxth	r2, r5
	eor	r2, r2, r10
	eor	r9, r9, r2
	eor	r10, ip, r6
	eors	r7, r7, r2
	vmov	r2, s4
	vmov	s4, r3
	vmov	r3, s5
	eor	r3, r3, r10
	eor	r2, r2, ip
	eor	ip, lr, ip
	vmov	lr, s31
	eor	lr, lr, ip
	vmov	s5, ip
	vmov	ip, s29
	eor	r3, r3, ip
	vmov	ip, s20
	eor	r3, r3, fp
	eor	lr, lr, ip
	str	r3, [r4, #28]
	vmov	s9, lr
	ldr	r3, [r4, #36]
	vmov	fp, s14
	vmov	ip, s16
	vmov	s14, r1
	ldr	lr, [r4, #100]
	eor	r3, r3, lr
	vmov	lr, s13
	vmov	s13, r7
	eor	lr, lr, r3
	ldr	r7, [r4, #32]
	str	r3, [r4, #100]
	eors	r7, r7, r3
	vmov	r3, s27
	eor	r3, r3, lr
	eor	r7, r7, fp
	eor	r3, r3, ip
	vmov	s22, r7
	vmov	r7, s6
	eor	fp, fp, r7
	eor	r3, r3, fp
	eor	r3, r3, r8
	vmov	r8, s3
	str	r3, [r4, #12]
	eor	r3, lr, r1
	vmov	s11, r3
	vmov	r1, s21
	vmov	r3, s26
	eor	lr, r8, lr
	eor	r1, r1, lr
	eor	r3, r3, lr
	eor	r3, r3, r10
	vmov	s21, r3
	vmov	r3, s25
	eor	r10, r3, r10
	vmov	r3, s24
	eors	r1, r1, r3
	vmov	r3, s19
	str	r1, [r4, #60]
	vmov	r1, s7
	eors	r5, r5, r1
	eors	r3, r3, r5
	vmov	r1, s23
	eors	r1, r1, r5
	eor	r3, r3, r8
	str	r5, [r4, #108]
	eors	r3, r3, r6
	eor	r1, r1, ip
	eor	r3, r3, fp
	eor	fp, lr, fp
	vmov	r6, s28
	eors	r1, r1, r7
	eor	fp, r6, fp
	eors	r6, r6, r5
	eors	r0, r0, r6
	eor	r6, ip, r6
	eors	r2, r2, r0
	eor	r9, r9, r0
	vmov	r5, s17
	vmov	r0, s14
	str	r9, [r4, #40]
	eors	r1, r1, r0
	vmov	r0, s20
	eors	r1, r1, r0
	vmov	r0, s18
	eor	r1, r1, r10
	eors	r3, r3, r0
	eors	r3, r3, r5
	str	r1, [r4, #20]
	str	r3, [r4, #36]
	vmov	r3, s13
	vmov	r5, s15
	eors	r5, r5, r6
	vmov	r1, s22
	eor	r3, r3, fp
	str	r3, [r4, #44]
	eors	r1, r1, r6
	eors	r1, r1, r0
	eor	r1, r1, r10
	vmov	r0, s10
	str	r1, [r4, #32]
	eor	r0, r0, ip
	vmov	r3, s9
	eor	r3, r3, fp
	vmov	r1, s5
	eors	r0, r0, r1
	str	r3, [r4, #16]
	vmov	r1, s11
	vmov	r3, s2
	eors	r2, r2, r3
	eors	r0, r0, r1
	str	r2, [r4, #0]
	vmov	r2, s12
	eors	r2, r2, r6
	vmov	r6, s29
	eors	r0, r0, r6
	str	r0, [r4, #24]
	vmov	r0, s8
	eors	r1, r1, r0
	vmov	r6, s21
	uxth	r0, r0
	eors	r1, r1, r5
	eors	r6, r6, r5
	eors	r6, r6, r3
	str	r6, [r4, #4]
	vmov	r3, s0
	eors	r3, r3, r2
	vmov	r5, s24
	eors	r3, r3, r5
	str	r3, [r4, #56]
	vmov	r3, s4
	eors	r1, r1, r3
	str	r1, [r4, #48]
	vmov	r1, s1
	eors	r0, r0, r1
	vmov	r1, s30
	eors	r0, r0, r1
	vmov	r1, s25
	eors	r0, r0, r1
	eor	r0, r0, lr
	eors	r0, r0, r2
	eors	r0, r0, r3
	str	r0, [r4, #52]
	add	r4, r4, #128
	ldr	r1, [r4, #48]
	ldr	r0, [r4, #112]
	ldr	r3, [r4, #76]
	eor	r2, r1, r0
	ldr	r8, [r4, #20]
	ldr	fp, [r4, #32]
	ldr	r9, [r4, #84]
	ldr	r5, [r4, #12]
	eor	r10, r8, r9
	eor	r6, r5, r3
	ldr	lr, [r4, #96]
	vmov	s0, r1
	uxth	r0, lr
	uxth	ip, fp
	eor	lr, fp, lr
	eor	ip, ip, r0
	ldr	r1, [r4, #124]
	ldr	r0, [r4, #100]
	ldr	fp, [r4, #120]
	eor	ip, ip, r0
	eor	r7, r6, r2
	eor	ip, ip, r10
	ldr	r5, [r4, #60]
	vmov	s1, r3
	eor	r3, r5, r1
	vmov	s2, r1
	eor	ip, ip, r3
	ldr	r5, [r4, #24]
	vmov	s3, r8
	ldr	r1, [r4, #88]
	vmov	s5, fp
	eor	r8, r5, r1
	eor	ip, ip, r8
	ldr	r9, [r4, #56]
	vmov	s4, r6
	eor	r6, r9, fp
	eor	fp, lr, r6
	eor	ip, ip, r7
	ldr	r9, [r4, #36]
	vmov	s7, r6
	vmov	s6, fp
	eor	ip, ip, fp
	uxth	fp, r0
	uxth	r6, r9
	eor	r6, r6, fp
	ldr	fp, [r4, #112]
	eor	ip, ip, r6
	vmov	s9, r6
	str	ip, [r4, #36]
	ldr	r6, [r4, #72]
	str	r2, [r4, #112]
	vmov	s8, fp
	ldr	ip, [r4, #8]
	vmov	s11, r2
	eor	fp, ip, r6
	vmov	s10, r6
	eor	r6, fp, r8
	ldr	ip, [r4, #0]
	vmov	s12, r8
	eor	r2, ip, r10
	vmov	s13, fp
	ldr	r8, [r4, #108]
	eors	r2, r2, r6
	vmov	s15, r8
	vmov	s14, r10
	ldr	fp, [r4, #44]
	vmov	s16, r9
	eor	r10, fp, r8
	ldr	r8, [r4, #68]
	ldr	fp, [r4, #4]
	vmov	s19, r3
	eor	r0, fp, r8
	eor	r9, r0, r10
	vmov	s18, r0
	eor	r2, r2, r9
	vmov	s17, r9
	ldr	r9, [r4, #52]
	ldr	r0, [r4, #116]
	uxth	fp, fp
	eor	r3, r9, r0
	eor	r0, r3, lr
	vmov	s20, r9
	uxth	r9, r8
	vmov	s21, lr
	eors	r2, r2, r0
	eor	fp, fp, r9
	eor	r2, r2, fp
	str	r2, [r4, #0]
	uxth	r5, r5
	uxth	r2, r1
	eors	r5, r5, r2
	ldr	r2, [r4, #28]
	ldr	lr, [r4, #92]
	eors	r5, r5, r2
	uxth	r9, r2
	eors	r5, r5, r6
	vmov	s22, r6
	vmov	s23, r0
	eor	r9, r9, r0
	ldr	r0, [r4, #64]
	uxth	r6, lr
	eor	r1, r0, ip
	eors	r6, r6, r1
	eor	r9, r9, r6
	eors	r5, r5, r7
	eor	r5, r5, r9
	str	r5, [r4, #28]
	vmov	r5, s19
	str	r5, [r4, #124]
	eor	r2, r2, lr
	vmov	r6, s16
	ldr	r5, [r4, #100]
	str	r10, [r4, #108]
	eors	r6, r6, r5
	eor	r5, r2, r6
	vmov	s16, r2
	ldr	lr, [r4, #16]
	uxth	r0, r0
	uxth	ip, ip
	eor	ip, ip, r0
	ldr	r2, [r4, #80]
	vmov	s24, r6
	eor	r6, lr, r2
	eor	ip, ip, r8
	eor	ip, ip, r6
	vmov	r0, s14
	eor	ip, ip, r10
	eor	ip, ip, r5
	eor	r8, r1, r0
	vmov	s25, r10
	eor	ip, ip, r7
	ldr	r10, [r4, #40]
	ldr	r0, [r4, #104]
	vmov	s26, r1
	eor	r1, r10, r0
	vmov	s27, r1
	eor	r0, r8, r1
	eor	r1, r3, r0
	eor	ip, ip, r1
	eor	ip, ip, fp
	str	ip, [r4, #4]
	vmov	ip, s4
	vmov	fp, s18
	vmov	s28, r3
	eor	r3, fp, ip
	ldr	fp, [r4, #88]
	eors	r3, r3, r5
	eor	fp, fp, r3
	eor	fp, fp, r9
	vmov	r9, s24
	str	fp, [r4, #24]
	str	r9, [r4, #100]
	vmov	fp, s13
	vmov	s29, r5
	eor	r5, r2, fp
	vmov	fp, s19
	eor	r5, r5, fp
	eor	r5, r5, r9
	eors	r5, r5, r0
	ldr	r0, [r4, #84]
	vmov	r9, s3
	vmov	s24, r8
	uxth	r0, r0
	uxth	r8, r9
	eor	r8, r8, r0
	vmov	r0, s23
	eor	r0, r0, r8
	vmov	r8, s7
	eor	r0, r8, r0
	eors	r5, r5, r0
	str	r5, [r4, #16]
	vmov	r5, s17
	str	ip, [r4, #76]
	str	r6, [r4, #80]
	uxth	lr, lr
	uxth	r2, r2
	eor	lr, lr, r2
	eor	lr, lr, r9
	vmov	r2, s5
	eors	r7, r7, r5
	eor	lr, lr, r6
	eor	lr, lr, r7
	eor	lr, lr, r0
	ldr	r0, [r4, #56]
	str	lr, [r4, #20]
	uxth	r9, r2
	uxth	r0, r0
	eor	r0, r0, r9
	vmov	r9, s2
	eor	r0, r0, r9
	vmov	lr, s12
	eor	r0, r0, lr
	eors	r0, r0, r1
	eors	r0, r0, r3
	ldr	r3, [r4, #60]
	vmov	s2, r1
	uxth	r9, r9
	uxth	r3, r3
	eor	r3, r3, r9
	eors	r0, r0, r3
	str	r0, [r4, #60]
	vmov	r0, s16
	eor	r9, r10, r0
	vmov	r10, s15
	uxth	lr, r10
	eors	r2, r2, r0
	eors	r2, r2, r6
	vmov	r10, s21
	str	r0, [r4, #92]
	eor	r9, r9, fp
	vmov	r1, s24
	eor	r9, r9, r1
	eor	r9, r9, r7
	ldr	r7, [r4, #44]
	eor	r6, r6, fp
	uxth	r7, r7
	eor	r7, r7, lr
	vmov	lr, s22
	eor	r7, lr, r7
	vmov	lr, s13
	vmov	fp, s29
	vmov	s3, r7
	eor	r9, r9, r7
	ldr	r7, [r4, #40]
	str	r9, [r4, #40]
	vmov	s23, r7
	vmov	r9, s26
	str	r9, [r4, #64]
	vmov	r7, s11
	eor	r2, r2, r10
	eors	r2, r2, r7
	vmov	r7, s27
	eor	r5, lr, r5
	eors	r2, r2, r7
	eors	r2, r2, r5
	eors	r2, r2, r3
	str	r2, [r4, #56]
	ldr	r2, [r4, #8]
	vmov	r3, s10
	uxth	r2, r2
	uxth	lr, r3
	eor	r2, r2, lr
	vmov	lr, s1
	eor	r2, r2, lr
	eor	r2, r2, r9
	eor	r2, r2, r8
	eor	fp, fp, r6
	ldr	r8, [r4, #12]
	vmov	r0, s22
	uxth	lr, lr
	uxth	r8, r8
	eor	r8, r8, lr
	ldr	lr, [r4, #116]
	eor	r2, r2, fp
	eor	r2, r2, r8
	str	r2, [r4, #12]
	vmov	r2, s28
	str	r2, [r4, #116]
	ldr	r2, [r4, #104]
	str	r7, [r4, #104]
	vmov	s5, r2
	vmov	r2, s0
	eor	ip, r2, ip
	eor	ip, ip, r1
	eor	ip, ip, fp
	eor	ip, ip, r5
	vmov	r5, s20
	uxth	r7, r5
	uxth	lr, lr
	eor	r7, r7, lr
	eor	ip, ip, r7
	str	ip, [r4, #48]
	vmov	ip, s12
	eor	r3, r3, ip
	vmov	lr, s18
	eor	r3, r3, r10
	eor	r3, r3, lr
	eors	r3, r3, r1
	eors	r3, r3, r6
	eor	r3, r3, r8
	str	r3, [r4, #8]
	vmov	r1, s8
	str	lr, [r4, #68]
	uxth	r2, r2
	uxth	r1, r1
	eors	r2, r2, r1
	eors	r2, r2, r5
	eor	r0, r0, fp
	vmov	r1, s25
	eor	r2, r2, r9
	eors	r2, r2, r1
	vmov	r1, s27
	eors	r2, r2, r1
	vmov	r1, s6
	eors	r2, r2, r0
	eors	r2, r2, r1
	vmov	r1, s23
	eors	r2, r2, r7
	str	r2, [r4, #52]
	vmov	r2, s5
	uxth	r1, r1
	uxth	r2, r2
	eors	r1, r1, r2
	vmov	r2, s15
	eors	r1, r1, r2
	vmov	r2, s7
	eors	r1, r1, r2
	eors	r1, r1, r6
	vmov	r3, s2
	eors	r1, r1, r3
	vmov	r3, s3
	eors	r1, r1, r3
	str	r1, [r4, #44]
	vmov	r1, s14
	str	r1, [r4, #84]
	vmov	r3, s28
	ldr	r1, [r4, #32]
	str	r10, [r4, #96]
	eors	r1, r1, r3
	vmov	r3, s11
	eors	r1, r1, r3
	eors	r1, r1, r0
	vmov	r0, s9
	eors	r1, r1, r0
	vmov	r0, s13
	str	r1, [r4, #32]
	str	r2, [r4, #120]
	str	r0, [r4, #72]
	str	ip, [r4, #88]
	add	r4, r4, #128
	ldr	r0, [r4, #36]
	ldr	r1, [r4, #40]
	ldr	r2, [r4, #44]
	ldr	r3, [r4, #48]
	ldr	r5, [r4, #52]
	ldr	r6, [r4, #56]
	ldr	r7, [r4, #60]
	ldr	r8, [r4, #64]
	ldr	r9, [r4, #68]
	ldr	r10, [r4, #72]
	ldr	fp, [r4, #76]
	ldr	ip, [r4, #80]
	ldr	lr, [r4, #84]
	vmov	s1, r8
	vmov	s0, ip
	ldr	r8, [r4, #92]
	vmov	s2, r10
	vmov	s3, r8
	ldr	r8, [r4, #100]
	vmov	s5, fp
	vmov	s6, r2
	vmov	s4, r8
	vmov	s8, lr
	ldr	r8, [r4, #104]
	ldr	fp, [r4, #108]
	ldr	r2, [r4, #112]
	vmov	s7, r8
	vmov	s9, r9
	vmov	s10, r5
	uxth	r5, r1
	eor	r1, r3, r2
	uxth	r2, r2
	vmov	s12, r3
	ldr	ip, [r4, #88]
	vmov	s14, r5
	uxth	r5, ip
	vmov	s15, r5
	uxth	r5, fp
	ldr	r10, [r4, #96]
	vmov	s11, r2
	uxth	r2, r10
	ldr	r10, [r4, #32]
	vmov	s16, r5
	uxth	r5, r10
	eors	r5, r5, r2
	ldr	r3, [r4, #28]
	vmov	s18, r10
	uxth	r2, r3
	eors	r5, r5, r0
	vmov	s20, r0
	vmov	s17, r5
	vmov	s19, r2
	ldr	r2, [r4, #24]
	ldr	r0, [r4, #8]
	ldr	r5, [r4, #12]
	ldr	fp, [r4, #16]
	ldr	r10, [r4, #20]
	vmov	s21, r0
	uxth	r0, fp
	ldr	r8, [r4, #116]
	ldr	lr, [r4, #120]
	ldr	r9, [r4, #124]
	vmov	s22, r0
	uxth	r0, r9
	eor	r9, r6, lr
	eor	ip, r2, ip
	str	r1, [r4, #112]
	vmov	s13, r1
	uxth	r1, r6
	uxth	lr, lr
	eor	r1, r1, lr
	vmov	lr, s10
	uxth	r6, lr
	uxth	fp, r8
	eor	r6, r6, fp
	eor	lr, lr, r8
	eors	r1, r1, r7
	eor	r1, r1, lr
	vmov	s10, r8
	vmov	s26, r1
	ldr	r3, [r4, #4]
	str	r9, [r4, #120]
	vmov	fp, s9
	vmov	s23, r6
	vmov	r8, s8
	vmov	s24, r9
	eor	r9, r10, r8
	str	lr, [r4, #116]
	uxth	r6, fp
	str	r9, [r4, #84]
	vmov	s25, r9
	vmov	r9, s7
	uxth	fp, r9
	vmov	r1, s14
	eor	r1, r1, fp
	vmov	fp, s6
	eor	r1, r1, fp
	vmov	s14, r1
	ldr	r1, [r4, #40]
	uxth	fp, r3
	eor	r1, r1, r9
	eor	fp, fp, r6
	str	r1, [r4, #104]
	vmov	s27, r1
	vmov	r1, s5
	uxth	r9, r1
	eors	r1, r1, r5
	vmov	s5, fp
	uxth	fp, r7
	eor	fp, fp, r0
	vmov	r0, s26
	vmov	s26, fp
	eor	r0, r0, ip
	vmov	fp, s4
	str	r1, [r4, #76]
	uxth	r6, r8
	uxth	r10, r10
	eor	r10, r10, r6
	eor	r10, lr, r10
	vmov	r7, s15
	vmov	s15, r10
	vmov	s4, lr
	uxth	lr, r2
	eor	lr, lr, r7
	vmov	r7, s3
	vmov	s3, r9
	str	ip, [r4, #88]
	vmov	s28, r0
	vmov	r6, s20
	eor	r0, r6, fp
	uxth	fp, fp
	eor	fp, fp, ip
	str	r0, [r4, #100]
	eor	lr, lr, r7
	vmov	r10, s13
	eor	lr, lr, r10
	eor	lr, lr, r1
	vmov	s29, lr
	ldr	lr, [r4, #28]
	vmov	r9, s19
	eor	lr, lr, r7
	uxth	r7, r7
	eor	r9, r9, r7
	vmov	s19, r9
	ldr	r9, [r4, #96]
	vmov	r7, s18
	eor	r9, r7, r9
	eor	r7, r7, lr
	eor	r7, r7, r10
	vmov	s18, r7
	vmov	r7, s2
	uxth	r10, r7
	str	lr, [r4, #92]
	str	r9, [r4, #96]
	eor	ip, r9, ip
	eor	r2, r2, r9
	eor	r9, r9, lr
	vmov	r7, s1
	vmov	s30, fp
	uxth	fp, r7
	vmov	s31, fp
	vmov	fp, s9
	eor	fp, r3, fp
	vmov	r3, s0
	eor	lr, lr, r0
	eors	r0, r0, r3
	vmov	s9, r2
	vmov	s8, r0
	eor	r9, fp, r9
	str	fp, [r4, #68]
	vmov	r7, s22
	uxth	r2, r3
	eors	r7, r7, r2
	eor	r7, r7, r8
	eors	r7, r7, r1
	vmov	r2, s25
	vmov	r8, s24
	eor	r7, r7, r8
	eor	fp, lr, fp
	eors	r1, r1, r2
	eor	fp, r1, fp
	uxth	r0, r5
	vmov	s22, fp
	vmov	r8, s21
	uxth	fp, r8
	eor	fp, fp, r10
	eor	fp, fp, r5
	eor	r5, r2, ip
	vmov	s0, ip
	eor	fp, fp, lr
	vmov	r10, s30
	uxth	r6, r6
	eor	r6, r6, r10
	ldr	r10, [r4, #16]
	ldr	r2, [r4, #108]
	eor	r10, r10, r3
	vmov	r3, s3
	eor	r3, r3, r10
	eors	r0, r0, r3
	vmov	r3, s6
	eors	r2, r2, r3
	uxth	r3, r3
	str	r10, [r4, #80]
	str	r2, [r4, #108]
	vmov	s3, r10
	vmov	ip, s12
	eor	r10, ip, r2
	vmov	s20, r10
	vmov	r10, s17
	vmov	s6, r3
	vmov	ip, s13
	eor	r3, r2, ip
	eor	r10, r10, r3
	eor	r10, r10, r1
	eor	lr, lr, r3
	eors	r7, r7, r3
	vmov	r1, s15
	eors	r7, r7, r1
	eor	r7, r7, r9
	vmov	s17, r9
	str	r7, [r4, #20]
	ldr	r7, [r4, #0]
	ldr	r9, [r4, #60]
	ldr	r1, [r4, #124]
	eor	r9, r9, r1
	vmov	r1, s7
	eor	r1, r1, r9
	eors	r1, r1, r3
	vmov	r3, s22
	eors	r1, r1, r3
	vmov	s7, r1
	vmov	r1, s18
	eor	r1, r1, r9
	vmov	s18, r1
	vmov	r1, s24
	eor	r3, r9, r1
	str	r9, [r4, #124]
	vmov	r1, s14
	eors	r1, r1, r3
	eor	fp, fp, r3
	eor	r10, r10, r3
	vmov	s14, r1
	vmov	r1, s8
	eor	r9, r8, r9
	eor	r10, r10, r6
	str	r10, [r4, #36]
	eor	fp, fp, r0
	eor	r9, r9, r0
	vmov	r0, s2
	eor	r8, r8, r0
	eor	r9, r9, r5
	str	fp, [r4, #12]
	eors	r1, r1, r3
	vmov	r0, s4
	str	r9, [r4, #8]
	eor	r9, r7, r0
	vmov	r10, s3
	eor	r0, r0, r10
	vmov	fp, s29
	str	r8, [r4, #72]
	eor	fp, fp, r0
	eor	r9, r9, r2
	vmov	r10, s5
	eor	r9, r9, r10
	eor	r9, r9, r5
	ldr	r5, [r4, #56]
	str	r9, [r4, #0]
	eors	r5, r5, r2
	vmov	r2, s1
	eors	r2, r2, r7
	vmov	r9, s9
	eor	r9, r9, r2
	vmov	s1, r9
	str	r2, [r4, #64]
	vmov	r9, s31
	uxth	r7, r7
	eor	r7, r7, r9
	ldr	r9, [r4, #4]
	vmov	s2, lr
	eor	r7, r7, r9
	eor	r7, r7, r10
	eor	r7, r7, lr
	vmov	r9, s28
	eor	r9, r9, r2
	eor	r9, r9, ip
	vmov	r10, s27
	eor	r2, r2, r8
	vmov	lr, s20
	eor	lr, lr, r2
	eor	lr, lr, r3
	vmov	r3, s0
	eors	r3, r3, r2
	eor	r9, r9, r10
	vmov	ip, s22
	eor	r9, r9, ip
	eor	ip, r0, ip
	eor	r0, r10, r0
	vmov	r2, s26
	eor	r9, r9, r2
	str	r9, [r4, #60]
	eor	r10, r10, r3
	eor	r8, r8, r0
	eor	r5, r5, r8
	eors	r5, r5, r2
	eor	fp, fp, r3
	vmov	r9, s19
	eor	fp, fp, r9
	str	fp, [r4, #28]
	vmov	fp, s16
	eor	fp, fp, r3
	vmov	r3, s6
	eor	r3, r3, fp
	vmov	fp, s15
	eor	r1, r1, r10
	eor	r1, r1, fp
	str	r1, [r4, #16]
	vmov	r1, s25
	eors	r1, r1, r0
	vmov	r0, s14
	eors	r0, r0, r1
	eors	r7, r7, r1
	vmov	r1, s18
	eor	r1, r1, r8
	eors	r1, r1, r6
	str	r1, [r4, #32]
	vmov	r1, s17
	eors	r5, r5, r1
	vmov	r1, s1
	eor	r1, r1, ip
	eor	r1, r1, r9
	eors	r0, r0, r3
	str	r1, [r4, #24]
	vmov	r1, s7
	eors	r1, r1, r3
	str	r0, [r4, #44]
	str	r1, [r4, #40]
	vmov	r1, s12
	str	r7, [r4, #4]
	eor	lr, lr, ip
	vmov	r0, s23
	eor	lr, lr, r0
	str	r5, [r4, #56]
	uxth	r1, r1
	vmov	r2, s11
	eors	r1, r1, r2
	vmov	r2, s10
	eors	r1, r1, r2
	vmov	r2, s3
	eors	r1, r1, r2
	vmov	r2, s24
	eors	r1, r1, r2
	eor	r1, r1, r10
	eors	r1, r1, r0
	vmov	r0, s2
	eors	r1, r1, r0
	str	lr, [r4, #48]
	str	r1, [r4, #52]
	add	r4, r4, #128
	ldrh	r0, [r4, #0]
	ldrh	r1, [r4, #64]
	ldrh	r2, [r4, #68]
	eors	r0, r0, r1
	ldrh	r1, [r4, #4]
	ldr	r5, [r4, #8]
	eors	r1, r1, r2
	eors	r0, r0, r1
	vmov	s16, r1
	vmov	s17, r0
	ldr	r6, [r4, #72]
	ldrh	r1, [r4, #72]
	eors	r6, r6, r5
	ldrh	r0, [r4, #8]
	ldrh	r2, [r4, #76]
	eors	r0, r0, r1
	ldrh	r1, [r4, #12]
	ldr	r8, [r4, #16]
	eors	r1, r1, r2
	eors	r0, r0, r1
	vmov	s19, r0
	vmov	s18, r1
	ldr	r9, [r4, #80]
	ldrh	r0, [r4, #16]
	eor	r9, r9, r8
	ldrh	r1, [r4, #80]
	ldrh	r2, [r4, #84]
	eors	r0, r0, r1
	ldrh	r1, [r4, #20]
	ldr	lr, [r4, #32]
	eors	r1, r1, r2
	eors	r0, r0, r1
	vmov	s21, r0
	vmov	s20, r1
	ldr	fp, [r4, #96]
	ldrh	r0, [r4, #24]
	eor	fp, fp, lr
	ldrh	r1, [r4, #88]
	ldrh	r2, [r4, #92]
	eors	r0, r0, r1
	ldrh	r1, [r4, #28]
	ldr	r10, [r4, #28]
	eors	r1, r1, r2
	eors	r0, r0, r1
	vmov	s22, r1
	vmov	s23, r0
	ldrh	r1, [r4, #96]
	ldrh	r0, [r4, #32]
	ldr	ip, [r4, #92]
	eors	r0, r0, r1
	eor	ip, ip, r10
	ldrh	r2, [r4, #100]
	ldrh	r1, [r4, #36]
	ldr	r3, [r4, #68]
	eors	r1, r1, r2
	eors	r0, r0, r1
	vmov	s24, r1
	vmov	s25, r0
	ldrh	r0, [r4, #40]
	ldrh	r1, [r4, #104]
	ldrh	r2, [r4, #108]
	eors	r0, r0, r1
	ldrh	r1, [r4, #44]
	str	r6, [r4, #72]
	eors	r1, r1, r2
	eors	r0, r0, r1
	vmov	s27, r0
	vmov	s26, r1
	ldrh	r0, [r4, #48]
	ldrh	r1, [r4, #112]
	ldrh	r2, [r4, #116]
	eors	r0, r0, r1
	ldrh	r1, [r4, #52]
	str	r9, [r4, #80]
	eors	r1, r1, r2
	eors	r0, r0, r1
	vmov	s28, r1
	vmov	s29, r0
	ldrh	r2, [r4, #124]
	ldrh	r0, [r4, #56]
	ldrh	r1, [r4, #120]
	str	fp, [r4, #96]
	eors	r0, r0, r1
	ldrh	r1, [r4, #60]
	str	ip, [r4, #92]
	eors	r1, r1, r2
	eors	r0, r0, r1
	vmov	s31, r0
	vmov	s30, r1
	ldr	r2, [r4, #4]
	ldr	r0, [r4, #52]
	eors	r3, r3, r2
	ldr	r1, [r4, #116]
	eor	r7, r3, r6
	eors	r1, r1, r0
	eor	r7, r7, r9
	eor	r7, r7, ip
	str	r3, [r4, #68]
	vmov	s0, r3
	str	r1, [r4, #116]
	eor	r7, r7, fp
	ldr	r2, [r4, #48]
	ldr	lr, [r4, #108]
	ldr	r10, [r4, #44]
	ldr	r5, [r4, #40]
	ldr	r8, [r4, #104]
	eor	lr, lr, r10
	eor	r8, r8, r5
	ldr	r5, [r4, #112]
	eor	r7, r7, r8
	eors	r5, r5, r2
	eor	r7, r7, lr
	eors	r7, r7, r5
	str	r8, [r4, #104]
	str	lr, [r4, #108]
	str	r5, [r4, #112]
	vmov	s2, r5
	eors	r7, r7, r1
	ldr	r2, [r4, #56]
	ldr	r3, [r4, #120]
	vmov	r0, s30
	eors	r3, r3, r2
	eors	r7, r7, r3
	eors	r2, r2, r7
	eors	r2, r2, r0
	str	r2, [r4, #56]
	str	r3, [r4, #120]
	ldr	r7, [r4, #12]
	ldr	r2, [r4, #76]
	ldr	r0, [r4, #84]
	ldr	r5, [r4, #88]
	eors	r2, r2, r7
	ldr	r7, [r4, #20]
	str	r2, [r4, #76]
	eors	r0, r0, r7
	str	r0, [r4, #84]
	eor	r7, r2, r0
	vmov	s1, r2
	ldr	r2, [r4, #24]
	vmov	s30, r0
	eors	r5, r5, r2
	eors	r7, r7, r5
	eor	r2, r7, fp
	vmov	s3, r7
	eor	r2, r2, lr
	str	r5, [r4, #88]
	ldr	r7, [r4]
	eors	r2, r2, r1
	eors	r2, r2, r7
	vmov	r0, s16
	eors	r2, r2, r0
	str	r2, [r4]
	vmov	r0, s30
	ldr	r2, [r4, #64]
	vmov	s4, r6
	eors	r2, r2, r7
	eor	r7, r2, r6
	str	r2, [r4, #64]
	eor	r6, r7, r9
	vmov	s5, r7
	eor	r7, r6, r0
	vmov	s6, r9
	eors	r7, r7, r5
	eor	r7, r7, fp
	vmov	s7, r0
	eors	r6, r6, r5
	eor	r6, r6, ip
	ldr	r0, [r4, #100]
	ldr	r9, [r4, #36]
	vmov	s8, r7
	eor	r0, r0, r9
	eor	r9, r7, r0
	eor	r9, r9, r8
	eor	r9, r9, lr
	eor	r9, r9, r1
	eor	r6, r6, fp
	eors	r6, r6, r0
	eor	r6, r6, r8
	str	r0, [r4, #100]
	vmov	s9, r3
	eor	r9, r9, r3
	ldr	r3, [r4, #124]
	ldr	r7, [r4, #60]
	vmov	s10, r6
	eors	r3, r3, r7
	eor	r9, r9, r3
	eor	r10, r10, r9
	vmov	r9, s27
	eor	r10, r10, r9
	str	r10, [r4, #44]
	eor	r9, r6, lr
	vmov	r10, s2
	eor	r9, r9, r10
	eor	r9, r9, r1
	vmov	s12, r1
	str	r3, [r4, #124]
	eor	r9, r9, r3
	ldr	r6, [r4, #52]
	vmov	s11, fp
	eor	r6, r6, r9
	vmov	r9, s29
	eor	r6, r6, r9
	str	r6, [r4, #52]
	vmov	r9, s0
	eor	r2, r2, r9
	vmov	r6, s4
	eor	fp, r2, r6
	vmov	r9, s1
	eor	fp, fp, r9
	vmov	r1, s7
	eor	r6, fp, r1
	eors	r6, r6, r5
	eor	r6, r6, ip
	eors	r6, r6, r0
	eor	r6, r6, lr
	vmov	s13, fp
	eor	r6, r6, r10
	eor	r2, r2, r9
	eors	r2, r2, r1
	eors	r2, r2, r5
	eor	r2, r2, ip
	eors	r6, r6, r3
	ldr	fp, [r4, #40]
	vmov	s14, r2
	eor	fp, fp, r6
	vmov	r6, s26
	eor	fp, fp, r6
	eor	r6, r2, r0
	str	fp, [r4, #40]
	eor	r6, r6, r8
	eor	r6, r6, r10
	eors	r6, r6, r3
	eors	r7, r7, r6
	vmov	r6, s31
	eors	r7, r7, r6
	str	r7, [r4, #60]
	vmov	fp, s4
	eor	r6, fp, r9
	vmov	r7, s6
	eors	r6, r6, r7
	eors	r6, r6, r1
	eor	r6, r6, ip
	eors	r6, r6, r0
	eor	r6, r6, r8
	eor	r6, r6, lr
	eor	fp, fp, r7
	eor	fp, fp, r5
	eor	fp, fp, ip
	eor	fp, fp, r8
	eor	fp, fp, lr
	vmov	r2, s12
	eor	r6, r6, r10
	eor	fp, fp, r10
	eor	fp, fp, r2
	eors	r6, r6, r2
	ldr	r1, [r4, #4]
	eor	fp, fp, r3
	eors	r1, r1, r6
	vmov	r6, s17
	eors	r1, r1, r6
	str	r1, [r4, #4]
	ldr	r6, [r4, #32]
	vmov	r1, s24
	eor	r6, r6, fp
	eors	r6, r6, r1
	vmov	r1, s0
	eor	r1, r1, r9
	eor	fp, r1, r7
	str	r6, [r4, #32]
	eor	fp, fp, ip
	eor	fp, fp, r0
	vmov	r6, s9
	eor	fp, fp, r6
	eor	fp, fp, r3
	ldr	r9, [r4, #12]
	eor	r9, r9, fp
	vmov	fp, s19
	eor	r9, r9, fp
	vmov	fp, s3
	eor	fp, fp, r8
	eor	fp, fp, r10
	str	r9, [r4, #12]
	eor	fp, fp, r6
	vmov	r8, s25
	eor	fp, fp, r3
	ldr	r9, [r4, #36]
	eor	r9, r9, fp
	eor	r9, r9, r8
	vmov	r8, s7
	eor	r1, r1, r8
	str	r9, [r4, #36]
	vmov	fp, s11
	eors	r1, r1, r5
	eor	r1, r1, fp
	eor	r1, r1, lr
	eor	r1, r1, r10
	eors	r1, r1, r2
	ldr	r9, [r4, #20]
	eors	r1, r1, r6
	eor	r9, r9, r1
	vmov	r1, s21
	eor	r9, r9, r1
	str	r9, [r4, #20]
	vmov	r1, s13
	eors	r1, r1, r7
	eor	r1, r1, r8
	eor	r1, r1, ip
	eors	r1, r1, r0
	eor	r1, r1, lr
	vmov	ip, s14
	eors	r1, r1, r2
	eor	ip, ip, fp
	eor	ip, ip, r0
	eors	r1, r1, r6
	ldr	r9, [r4, #48]
	ldr	lr, [r4, #24]
	eor	r9, r9, r1
	vmov	r1, s28
	eor	r9, r9, r1
	str	r9, [r4, #48]
	eor	ip, ip, r2
	eor	lr, lr, ip
	vmov	r0, s22
	eor	lr, lr, r0
	str	lr, [r4, #24]
	vmov	ip, s10
	eor	ip, ip, r2
	eor	ip, ip, r6
	vmov	r1, s5
	vmov	r9, s1
	eor	r1, r1, r9
	eors	r1, r1, r7
	eor	r1, r1, r8
	eors	r1, r1, r5
	eor	r1, r1, fp
	eor	r1, r1, r10
	vmov	r9, s8
	ldr	lr, [r4, #16]
	eor	ip, ip, r3
	ldr	r7, [r4, #8]
	eor	r9, r9, r3
	ldr	r0, [r4, #28]
	eors	r1, r1, r2
	eors	r0, r0, r1
	vmov	r1, s23
	eors	r0, r0, r1
	str	r0, [r4, #28]
	eor	r7, r7, r9
	vmov	r0, s20
	eor	lr, lr, ip
	eor	lr, lr, r0
	vmov	r0, s18
	eors	r7, r7, r0
	str	lr, [r4, #16]
	str	r7, [r4, #8]
	add	r4, r4, #128
	ldr	r9, [r4, #52]
	ldr	r10, [r4, #56]
	ldr	fp, [r4, #60]
	ldr	ip, [r4, #64]
	ldr	lr, [r4, #68]
	ldr	r1, [r4, #72]
	ldr	r2, [r4, #76]
	ldr	r5, [r4, #80]
	ldr	r6, [r4, #84]
	ldr	r7, [r4, #88]
	ldr	r0, [r4, #92]
	vmov	s2, fp
	uxth	r3, r0
	ldr	fp, [r4, #48]
	vmov	s1, ip
	vmov	s0, r3
	ldr	r3, [r4, #40]
	ldr	ip, [r4, #44]
	uxth	r8, r6
	vmov	s19, lr
	ldr	r0, [r4, #36]
	vmov	s3, r1
	uxth	r1, r0
	vmov	s6, r9
	uxth	r0, ip
	vmov	s4, r0
	ldr	ip, [r4, #16]
	vmov	s11, r7
	uxth	r9, r3
	vmov	s8, r9
	vmov	s5, r1
	uxth	r0, r10
	vmov	s7, r3
	vmov	s16, ip
	ldr	r1, [r4, #20]
	ldr	r3, [r4, #112]
	ldr	r9, [r4, #116]
	eors	r6, r6, r1
	vmov	s10, r3
	vmov	s9, r9
	ldr	r9, [r4, #120]
	ldr	r3, [r4, #124]
	eor	r7, r10, r9
	str	r6, [r4, #84]
	str	r7, [r4, #120]
	uxth	r9, r9
	eor	r0, r0, r9
	vmov	s12, r7
	vmov	s13, r6
	eor	r6, ip, r5
	uxth	r5, r5
	ldr	r9, [r4, #4]
	ldr	r10, [r4, #8]
	ldr	r7, [r4, #12]
	vmov	s14, r5
	uxth	r5, r9
	eor	r9, r9, lr
	vmov	s18, r5
	vmov	s15, r9
	ldr	r5, [r4, #108]
	str	r6, [r4, #80]
	vmov	s28, r6
	str	r9, [r4, #68]
	uxth	r9, r2
	uxth	lr, fp
	vmov	s20, lr
	vmov	s17, r9
	ldr	r9, [r4, #104]
	ldr	ip, [r4, #100]
	uxth	lr, r1
	eor	lr, lr, r8
	vmov	s21, lr
	eors	r0, r0, r3
	vmov	r8, s11
	uxth	lr, r8
	vmov	r8, s10
	vmov	s22, lr
	eor	fp, fp, r8
	str	fp, [r4, #112]
	vmov	lr, s6
	uxth	r8, lr
	vmov	s23, r8
	uxth	r8, r3
	vmov	s24, r8
	vmov	lr, s8
	uxth	r8, r9
	eor	lr, lr, r8
	eor	lr, lr, r5
	uxth	r8, ip
	vmov	s8, lr
	vmov	lr, s5
	eor	lr, lr, r8
	vmov	s5, lr
	ldr	lr, [r4, #32]
	uxth	r8, r5
	vmov	s25, r8
	vmov	r8, s3
	uxth	r5, r8
	eor	r8, r6, fp
	vmov	s26, r8
	uxth	r8, r10
	uxth	r10, lr
	eor	r8, r8, r5
	eor	r8, r8, r2
	eors	r2, r2, r7
	eors	r0, r0, r2
	eor	fp, r2, fp
	vmov	r5, s12
	str	r2, [r4, #76]
	vmov	s27, r2
	vmov	r6, s19
	vmov	r2, s7
	eors	r0, r0, r5
	vmov	s29, r0
	eor	r9, r2, r9
	uxth	r0, r6
	uxth	r7, r7
	vmov	r6, s18
	str	r9, [r4, #104]
	eors	r6, r6, r0
	vmov	s18, r6
	vmov	r0, s2
	vmov	r6, s17
	eors	r7, r7, r6
	eors	r3, r3, r0
	str	r3, [r4, #124]
	vmov	s17, r7
	uxth	r0, r0
	eor	r6, r5, r3
	eors	r2, r2, r6
	vmov	s7, r2
	vmov	r7, s16
	uxth	r5, r7
	vmov	r7, s14
	eors	r5, r5, r7
	eors	r5, r5, r1
	vmov	r1, s1
	vmov	s14, r5
	uxth	r7, r1
	vmov	r5, s10
	eor	r1, r5, r3
	uxth	r5, r5
	vmov	s10, r7
	vmov	r7, s20
	eors	r7, r7, r5
	vmov	r5, s6
	vmov	s6, r1
	eors	r7, r7, r5
	vmov	s20, r7
	vmov	r1, s23
	vmov	r7, s9
	eors	r5, r5, r7
	uxth	r7, r7
	eors	r1, r1, r7
	ldr	r7, [r4, #0]
	vmov	s9, r1
	ldr	r1, [r4, #36]
	str	r5, [r4, #116]
	eor	r1, r1, ip
	str	r1, [r4, #100]
	vmov	s23, r1
	eor	r8, r8, r1
	ldr	r1, [r4, #96]
	eor	r8, r8, r6
	vmov	s30, r8
	eor	r8, r9, r6
	vmov	s2, r8
	vmov	r6, s24
	vmov	r8, s15
	eors	r0, r0, r6
	eor	r6, lr, r1
	str	r6, [r4, #96]
	uxth	r1, r1
	eor	r2, r6, r8
	eors	r3, r3, r2
	eor	r10, r10, r1
	eors	r2, r2, r5
	vmov	lr, s6
	eor	r10, r10, ip
	ldr	r1, [r4, #24]
	ldr	ip, [r4, #28]
	eor	r6, r6, fp
	vmov	s6, r3
	ldr	r3, [r4, #44]
	eor	r10, r10, r6
	vmov	s24, r10
	ldr	r10, [r4, #108]
	eor	lr, lr, r2
	eor	r3, r3, r10
	eor	fp, r3, fp
	str	r3, [r4, #108]
	vmov	s31, r3
	vmov	r3, s22
	vmov	s22, r0
	vmov	r0, s10
	uxth	r10, r1
	eor	r10, r10, r3
	uxth	r3, r7
	eor	r10, r10, ip
	eor	r10, r10, r5
	eors	r3, r3, r0
	vmov	r0, s19
	eors	r3, r3, r0
	uxth	r0, ip
	vmov	s10, r3
	eor	r3, r7, r2
	vmov	s19, r3
	vmov	r3, s11
	vmov	s11, r5
	eors	r3, r3, r1
	vmov	r5, s25
	vmov	s25, fp
	eors	r5, r5, r3
	vmov	fp, s4
	eor	fp, fp, r5
	str	r3, [r4, #88]
	vmov	r5, s1
	eors	r5, r5, r7
	str	r5, [r4, #64]
	vmov	r7, s0
	eors	r0, r0, r5
	eors	r7, r7, r0
	eors	r1, r1, r7
	vmov	r0, s20
	eors	r0, r0, r5
	vmov	s0, r1
	vmov	r1, s29
	vmov	s1, fp
	eor	r10, r10, r7
	eor	r10, r10, r6
	str	r10, [r4, #28]
	vmov	fp, s28
	ldr	r10, [r4, #92]
	vmov	r7, s13
	eor	ip, ip, r10
	eor	r1, r1, ip
	vmov	r6, s14
	vmov	r10, s12
	str	ip, [r4, #92]
	eors	r6, r6, r5
	eors	r5, r5, r7
	eor	r8, r8, r5
	eors	r7, r7, r3
	eor	fp, fp, r5
	eor	lr, lr, fp
	eor	r6, r6, r10
	vmov	s4, lr
	eor	r9, r9, fp
	vmov	lr, s30
	eor	lr, lr, fp
	eors	r6, r6, r2
	vmov	fp, s21
	eor	r6, r6, fp
	vmov	r10, s3
	vmov	fp, s25
	eor	r6, r6, fp
	eor	r5, r10, r5
	str	r6, [r4, #20]
	vmov	r6, s23
	eors	r3, r3, r6
	eors	r0, r0, r3
	vmov	r6, s17
	eors	r5, r5, r6
	eor	lr, lr, r6
	str	lr, [r4, #12]
	vmov	r6, s11
	vmov	lr, s18
	eors	r6, r6, r3
	vmov	r3, s10
	eors	r3, r3, r6
	vmov	s10, r8
	eors	r1, r1, r6
	eor	r1, r1, r8
	eor	r3, r3, lr
	ldr	r8, [r4, #8]
	eor	r3, r3, fp
	eor	r8, r8, r10
	eor	r3, r3, r9
	str	r8, [r4, #72]
	str	r3, [r4, #4]
	vmov	fp, s6
	eor	r5, r5, fp
	eor	ip, r8, ip
	vmov	r3, s22
	str	r5, [r4, #8]
	eor	r2, r8, r2
	eors	r1, r1, r3
	str	r1, [r4, #60]
	ldr	r5, [r4, #32]
	vmov	r1, s24
	eors	r1, r1, r7
	eors	r5, r5, r6
	vmov	r6, s5
	eors	r1, r1, r6
	str	r1, [r4, #36]
	vmov	r1, s23
	eors	r1, r1, r2
	vmov	r2, s8
	eor	r2, r2, r8
	vmov	r8, s12
	eor	r2, r2, r8
	vmov	r8, s1
	eor	r2, r2, r8
	eor	r2, r2, r9
	str	r2, [r4, #44]
	vmov	r9, s26
	vmov	r2, s31
	eor	r2, r2, ip
	eors	r0, r0, r2
	eor	ip, ip, r9
	eor	r5, r5, ip
	eor	r0, r0, r9
	eors	r5, r5, r6
	str	r5, [r4, #32]
	ldr	r5, [r4, #56]
	eor	r5, r5, ip
	eors	r5, r5, r3
	eor	r5, r5, fp
	vmov	r3, s0
	str	r5, [r4, #56]
	eors	r3, r3, r1
	vmov	r5, s19
	eors	r5, r5, r2
	str	r3, [r4, #24]
	vmov	r3, s27
	eor	r5, r5, lr
	eors	r3, r3, r2
	vmov	r2, s4
	eors	r2, r2, r3
	eors	r5, r5, r7
	str	r5, [r4, #0]
	vmov	r5, s7
	eors	r5, r5, r3
	vmov	r3, s10
	eors	r5, r5, r3
	vmov	r3, s16
	eor	r5, r5, r8
	str	r5, [r4, #40]
	eors	r3, r3, r1
	vmov	r1, s21
	eors	r3, r3, r1
	vmov	r1, s2
	eors	r3, r3, r1
	eors	r0, r0, r1
	vmov	r1, s9
	eors	r2, r2, r1
	eors	r0, r0, r1
	str	r2, [r4, #48]
	str	r3, [r4, #16]
	str	r0, [r4, #52]
	add	r4, r4, #128
	ldr	r0, [r4, #88]
	ldr	fp, [r4, #92]
	ldr	r3, [r4, #96]
	ldr	r5, [r4, #32]
	ldr	r1, [r4, #24]
	ldr	ip, [r4, #28]
	eor	r2, r1, r0
	eor	r6, r5, r3
	eor	lr, ip, fp
	vmov	s0, fp
	ldr	fp, [r4, #8]
	ldr	r1, [r4, #72]
	ldr	r3, [r4, #20]
	eor	ip, fp, r1
	vmov	s1, r0
	eor	r0, ip, lr
	str	r2, [r4, #88]
	ldr	r7, [r4, #4]
	ldr	r8, [r4, #68]
	vmov	s2, r6
	eor	r9, r7, r8
	eor	r10, r6, r9
	eor	r6, r10, r0
	vmov	s3, r10
	vmov	s4, r0
	vmov	s7, r9
	ldr	r10, [r4, #0]
	ldr	r0, [r4, #84]
	vmov	s5, r5
	eor	r5, r3, r0
	vmov	s6, r3
	ldr	r0, [r4, #108]
	ldr	r9, [r4, #44]
	eor	r3, r10, r5
	eor	r1, r9, r0
	vmov	s8, fp
	eor	fp, r2, r1
	eor	r3, r3, fp
	vmov	s9, r1
	vmov	s10, r2
	ldr	r2, [r4, #12]
	eors	r3, r3, r6
	ldr	r1, [r4, #76]
	vmov	s11, lr
	eor	lr, r2, r1
	ldr	r1, [r4, #52]
	vmov	s12, r2
	vmov	s13, ip
	ldr	r2, [r4, #116]
	uxth	r7, r7
	eor	ip, r1, r2
	eor	r2, ip, lr
	vmov	s14, r1
	uxth	r1, r8
	eors	r7, r7, r1
	eors	r3, r3, r2
	eors	r3, r3, r7
	str	r3, [r4, #0]
	vmov	s19, r7
	uxth	r0, r0
	uxth	r1, r9
	eors	r1, r1, r0
	ldr	r0, [r4, #60]
	ldr	r3, [r4, #124]
	vmov	s15, r2
	eor	r2, r0, r3
	eor	r3, r2, r6
	vmov	s16, r6
	vmov	s17, r0
	ldr	r6, [r4, #104]
	ldr	r7, [r4, #56]
	eor	r0, r6, fp
	vmov	s20, fp
	eors	r0, r0, r3
	vmov	s18, r3
	ldr	r3, [r4, #120]
	vmov	s22, ip
	eor	fp, r7, r3
	vmov	s21, r3
	ldr	r7, [r4, #64]
	vmov	s24, fp
	eor	r3, r10, r7
	eor	ip, r5, r3
	vmov	s23, r5
	eor	r5, fp, ip
	eor	fp, lr, r5
	eor	r0, r0, fp
	vmov	s26, lr
	vmov	s25, fp
	ldr	fp, [r4, #40]
	eors	r0, r0, r1
	ldr	lr, [r4, #72]
	vmov	s28, ip
	vmov	ip, s11
	str	r0, [r4, #40]
	vmov	r0, s13
	uxth	r8, fp
	str	ip, [r4, #92]
	uxth	ip, r6
	eor	r8, r8, ip
	eor	r8, r8, r9
	ldr	ip, [r4, #16]
	eor	fp, fp, r6
	str	r0, [r4, #72]
	eor	r8, r8, r0
	vmov	r9, s10
	eor	r8, r8, r9
	ldr	r9, [r4, #80]
	eor	r8, r8, r5
	eor	r0, ip, r9
	vmov	s29, ip
	ldr	r9, [r4, #36]
	ldr	ip, [r4, #100]
	vmov	s31, r0
	eor	r7, r9, ip
	eor	r9, r7, r0
	eor	r6, r9, fp
	eor	r8, r8, r6
	eor	r8, r8, r1
	ldr	r1, [r4, #124]
	str	r8, [r4, #44]
	ldr	r8, [r4, #76]
	vmov	s30, r1
	vmov	r0, s12
	str	r2, [r4, #124]
	uxth	r1, r0
	uxth	r8, r8
	eor	r1, r1, r8
	eors	r2, r2, r1
	vmov	r1, s8
	uxth	r8, r1
	uxth	lr, lr
	eor	r8, r8, lr
	eor	r8, r8, r0
	vmov	r0, s7
	eor	r8, r8, r0
	eor	r8, r8, r9
	eor	r8, r8, r5
	ldr	r5, [r4, #64]
	eor	r8, r8, r2
	str	r8, [r4, #12]
	vmov	r8, s22
	vmov	s12, r2
	str	r3, [r4, #64]
	uxth	r5, r5
	uxth	r10, r10
	eor	r10, r10, r5
	ldr	r5, [r4, #68]
	vmov	lr, s28
	eor	r10, r10, r5
	vmov	r5, s13
	eor	r10, r10, r5
	eor	r10, r10, r8
	eor	r10, r10, lr
	ldr	r2, [r4, #112]
	ldr	r1, [r4, #48]
	str	fp, [r4, #104]
	eor	lr, r1, r2
	vmov	r1, s20
	eor	r1, r1, lr
	eors	r6, r6, r1
	vmov	s27, lr
	ldr	lr, [r4, #56]
	vmov	s20, r6
	eor	r10, r10, r6
	vmov	r6, s19
	eor	r10, r10, r6
	vmov	s19, r2
	ldr	r2, [r4, #96]
	vmov	r6, s5
	str	r10, [r4, #4]
	uxth	r2, r2
	uxth	r10, r6
	eor	r10, r10, r2
	eor	r10, r10, ip
	vmov	r2, s23
	eor	r10, r10, r2
	vmov	r2, s2
	eor	r10, r10, r2
	vmov	r2, s26
	eor	r10, r10, r2
	ldr	r2, [r4, #36]
	eor	r10, r10, fp
	uxth	ip, ip
	uxth	r2, r2
	eor	r2, r2, ip
	eors	r2, r2, r1
	eor	r10, r10, r2
	str	r10, [r4, #36]
	vmov	r10, s21
	uxth	ip, r10
	uxth	lr, lr
	eor	lr, lr, ip
	vmov	ip, s17
	eor	lr, lr, ip
	eor	lr, lr, r0
	vmov	r10, s11
	eor	lr, lr, r10
	vmov	r0, s10
	eor	lr, lr, r0
	vmov	r0, s25
	eor	lr, lr, r7
	eor	lr, lr, r0
	vmov	r0, s30
	uxth	ip, ip
	uxth	r0, r0
	eor	ip, ip, r0
	eor	lr, lr, ip
	str	lr, [r4, #60]
	vmov	r0, s4
	eors	r6, r6, r0
	eors	r6, r6, r2
	eor	r9, r8, r9
	eor	r6, r6, r9
	ldr	lr, [r4, #84]
	str	r6, [r4, #32]
	vmov	r2, s29
	eor	r6, r2, r8
	eors	r6, r6, r7
	eor	r6, r6, fp
	vmov	fp, s18
	vmov	r0, s6
	uxth	r8, r0
	uxth	lr, lr
	eor	r8, r8, lr
	vmov	lr, s24
	eor	r6, r6, fp
	eor	r8, lr, r8
	str	lr, [r4, #120]
	eor	r6, r6, r8
	str	r6, [r4, #16]
	ldr	lr, [r4, #28]
	vmov	r6, s1
	eors	r5, r5, r6
	uxth	lr, lr
	vmov	r6, s0
	vmov	s5, ip
	uxth	ip, r6
	eor	lr, lr, ip
	vmov	s10, lr
	eor	r5, r5, lr
	vmov	ip, s3
	eor	lr, r3, ip
	eor	r5, r5, lr
	eor	r5, r5, r9
	ldr	r9, [r4, #24]
	str	r5, [r4, #24]
	ldr	r5, [r4, #80]
	uxth	r2, r2
	uxth	r5, r5
	eors	r2, r2, r5
	eors	r2, r2, r0
	eor	r2, r2, r10
	eors	r2, r2, r1
	vmov	r0, s15
	eors	r2, r2, r0
	eor	r2, r2, lr
	eor	r2, r2, r8
	str	r2, [r4, #20]
	vmov	r1, s7
	vmov	r2, s31
	str	r1, [r4, #68]
	vmov	r1, s21
	eors	r1, r1, r2
	vmov	r8, s9
	ldr	lr, [r4, #116]
	str	r7, [r4, #100]
	eor	r1, r1, fp
	vmov	r5, s5
	eors	r1, r1, r5
	str	r1, [r4, #56]
	vmov	r1, s27
	vmov	r5, s26
	str	r5, [r4, #76]
	vmov	r5, s28
	eors	r5, r5, r0
	vmov	r0, s19
	eor	r7, r0, r2
	str	r2, [r4, #80]
	str	r1, [r4, #112]
	eor	r7, r7, r8
	vmov	r10, s16
	eor	r7, r7, r10
	vmov	r10, s14
	uxth	lr, lr
	uxth	fp, r10
	eor	fp, fp, lr
	eors	r7, r7, r5
	ldr	lr, [r4, #48]
	eor	r7, r7, fp
	str	r7, [r4, #48]
	vmov	r7, s1
	uxth	r9, r9
	uxth	r7, r7
	eor	r9, r9, r7
	eor	r9, r9, r6
	vmov	r6, s2
	eor	r9, r9, r6
	eor	r9, r9, r1
	vmov	r1, s10
	eor	r9, r9, r1
	vmov	r1, s22
	eor	r9, r9, r5
	str	r1, [r4, #116]
	vmov	r1, s23
	vmov	r2, s8
	eors	r2, r2, r1
	str	r1, [r4, #84]
	str	r9, [r4, #28]
	str	r8, [r4, #108]
	eor	r2, r2, ip
	vmov	r1, s12
	eors	r2, r2, r1
	uxth	r0, r0
	uxth	lr, lr
	eor	lr, lr, r0
	eor	lr, lr, r10
	str	r2, [r4, #8]
	eor	lr, lr, r3
	vmov	r0, s4
	eor	lr, lr, r0
	vmov	r0, s20
	eor	lr, lr, r0
	eor	lr, lr, fp
	str	lr, [r4, #52]
	str	r6, [r4, #96]
	add	r4, r4, #128
	ldr	r1, [r4, #108]
	ldr	r0, [r4, #44]
	ldr	r6, [r4, #92]
	ldr	r8, [r4, #96]
	eor	r2, r0, r1
	ldr	r3, [r4, #28]
	ldr	r10, [r4, #0]
	vmov	s0, r1
	ldr	r0, [r4, #84]
	ldr	fp, [r4, #64]
	str	r2, [r4, #108]
	eor	ip, fp, r10
	uxth	r7, r6
	uxth	r5, r3
	eors	r5, r5, r7
	ldr	r7, [r4, #32]
	ldr	r1, [r4, #20]
	eor	r9, r7, r8
	eor	lr, r9, ip
	vmov	s1, r10
	eor	r10, r1, r0
	vmov	s2, r0
	eor	r1, r10, lr
	ldr	r0, [r4, #16]
	vmov	s3, lr
	ldr	lr, [r4, #80]
	vmov	s5, r9
	eor	fp, r0, lr
	vmov	s4, r0
	ldr	r0, [r4, #88]
	vmov	s6, ip
	ldr	r9, [r4, #24]
	uxth	lr, r0
	uxth	ip, r9
	eor	ip, ip, lr
	eor	r0, r9, r0
	ldr	lr, [r4, #116]
	eor	ip, ip, r3
	eor	ip, ip, fp
	ldr	r9, [r4, #40]
	vmov	s8, r2
	vmov	s7, r1
	eor	ip, ip, r1
	ldr	r1, [r4, #52]
	vmov	s9, lr
	eor	r2, r1, lr
	ldr	lr, [r4, #112]
	ldr	r1, [r4, #48]
	vmov	s10, lr
	eor	r3, r1, lr
	ldr	lr, [r4, #76]
	ldr	r1, [r4, #12]
	vmov	s12, r5
	eor	r6, r1, lr
	eor	r1, r6, r3
	vmov	s11, lr
	eor	lr, r2, r1
	eor	ip, ip, lr
	eor	ip, ip, r5
	ldr	r5, [r4, #28]
	str	ip, [r4, #28]
	vmov	s14, lr
	ldr	ip, [r4, #104]
	vmov	s15, r0
	eor	lr, r9, ip
	eor	ip, r0, lr
	uxth	r0, r7
	uxth	r8, r8
	eor	r0, r0, r8
	ldr	r8, [r4, #36]
	vmov	s17, r9
	eor	r0, r0, r8
	eor	r0, r0, r10
	eor	r0, r0, ip
	eors	r7, r7, r2
	vmov	s16, r1
	eors	r0, r0, r1
	ldr	r9, [r4, #100]
	vmov	s18, lr
	uxth	r1, r8
	eor	r8, r8, r9
	uxth	lr, r9
	eor	r1, r1, lr
	eors	r0, r0, r1
	str	r0, [r4, #36]
	ldr	r0, [r4, #72]
	vmov	s19, r3
	eors	r7, r7, r3
	ldr	lr, [r4, #8]
	vmov	s20, r0
	eor	r3, lr, r0
	eor	lr, fp, r3
	eor	r0, ip, lr
	vmov	s21, ip
	ldr	ip, [r4, #92]
	vmov	s22, r2
	eor	r5, r5, ip
	vmov	ip, s8
	vmov	s13, fp
	eor	fp, r5, ip
	eor	r2, fp, r0
	eors	r7, r7, r2
	eors	r7, r7, r1
	vmov	s23, r2
	ldr	r2, [r4, #52]
	str	r7, [r4, #32]
	vmov	r1, s9
	uxth	r7, r1
	uxth	r2, r2
	eors	r2, r2, r7
	vmov	r7, s10
	eor	r1, r7, lr
	vmov	s24, lr
	ldr	r7, [r4, #4]
	ldr	lr, [r4, #68]
	vmov	s25, r7
	eor	ip, r7, lr
	ldr	lr, [r4, #120]
	ldr	r7, [r4, #56]
	vmov	s26, r0
	eor	r0, r7, lr
	eor	lr, ip, r0
	eor	r1, r1, lr
	vmov	s27, lr
	vmov	lr, s7
	vmov	s28, r2
	eor	fp, r6, fp
	eor	r1, r1, lr
	eor	r1, r1, fp
	eors	r1, r1, r2
	ldr	r2, [r4, #48]
	str	r1, [r4, #48]
	vmov	s29, r2
	ldr	r2, [r4, #64]
	vmov	r1, s6
	str	r1, [r4, #64]
	str	r6, [r4, #76]
	vmov	r6, s5
	str	r5, [r4, #92]
	str	r8, [r4, #100]
	str	r6, [r4, #96]
	str	r3, [r4, #72]
	vmov	s31, r8
	eor	r9, r10, r8
	vmov	r8, s26
	vmov	s26, fp
	vmov	fp, s14
	vmov	r1, s8
	eor	r1, r1, fp
	vmov	fp, s1
	uxth	lr, fp
	ldr	fp, [r4, #68]
	uxth	r2, r2
	eor	lr, lr, r2
	vmov	r2, s25
	eor	lr, lr, r2
	eor	r8, r9, r8
	eor	lr, lr, r1
	eor	lr, lr, r8
	uxth	r2, r2
	uxth	fp, fp
	eor	r2, r2, fp
	eor	lr, lr, r2
	vmov	fp, s18
	str	lr, [r4, #4]
	ldr	lr, [r4, #104]
	str	fp, [r4, #104]
	vmov	fp, s22
	vmov	s5, r2
	eor	r2, r7, ip
	vmov	r7, s19
	eors	r2, r2, r7
	str	ip, [r4, #68]
	str	r10, [r4, #84]
	vmov	s14, r10
	str	fp, [r4, #116]
	eor	r6, r6, fp
	vmov	s18, r9
	ldr	r10, [r4, #124]
	ldr	r7, [r4, #60]
	uxth	lr, lr
	eor	r9, r7, r10
	eor	r2, r2, r9
	vmov	s25, r9
	vmov	r9, s24
	eor	r2, r2, r9
	uxth	r9, r10
	eor	r9, r9, r5
	uxth	r7, r7
	eor	r7, r7, r9
	eors	r2, r2, r6
	ldr	r9, [r4, #56]
	eors	r2, r2, r7
	str	r2, [r4, #56]
	vmov	s24, r9
	ldr	r9, [r4, #44]
	vmov	r2, s17
	vmov	s30, r7
	uxth	r7, r2
	eor	r7, r7, lr
	vmov	lr, s0
	eor	r7, r7, lr
	eors	r7, r7, r0
	vmov	r10, s3
	vmov	s0, r0
	vmov	r0, s15
	uxth	lr, lr
	uxth	r9, r9
	eor	r9, r9, lr
	eor	r7, r7, r10
	eor	r7, r7, r9
	eor	r7, r7, r8
	str	r7, [r4, #44]
	vmov	r8, s4
	ldr	r7, [r4, #80]
	uxth	lr, r8
	uxth	r7, r7
	eor	lr, lr, r7
	vmov	r7, s2
	eor	lr, lr, r7
	vmov	s8, r9
	vmov	r9, s13
	eor	lr, lr, r0
	eor	lr, lr, r9
	eor	r8, r8, r5
	vmov	r5, s21
	eor	r8, r8, r5
	uxth	r7, r7
	vmov	r2, s27
	eor	lr, lr, r10
	eor	lr, lr, r2
	eor	lr, lr, r1
	ldr	r1, [r4, #20]
	eor	r8, r8, r6
	uxth	r1, r1
	eors	r1, r1, r7
	eor	lr, lr, r1
	str	lr, [r4, #20]
	ldr	r7, [r4, #24]
	ldr	lr, [r4, #12]
	eors	r7, r7, r3
	eor	r7, r7, fp
	eor	r7, r7, ip
	vmov	fp, s18
	eor	r7, r7, fp
	eor	fp, fp, r2
	eor	r7, r7, r10
	vmov	r10, s12
	eor	r7, r7, r10
	vmov	r2, s25
	str	r7, [r4, #24]
	eor	r7, r2, fp
	eors	r3, r3, r7
	eor	r8, r8, r3
	eor	r8, r8, r1
	ldr	r1, [r4, #124]
	vmov	s4, fp
	vmov	s2, r1
	str	r8, [r4, #16]
	vmov	r5, s20
	eor	r8, r5, r2
	vmov	r10, s7
	eor	r8, r8, r10
	vmov	r10, s11
	uxth	lr, lr
	uxth	ip, r10
	eor	lr, lr, ip
	ldr	ip, [r4, #8]
	eor	r8, r8, lr
	str	r8, [r4, #8]
	str	r2, [r4, #124]
	str	r9, [r4, #80]
	vmov	fp, s14
	vmov	r8, s1
	eor	r8, r8, fp
	eor	r8, r8, r0
	eor	r8, r8, r6
	vmov	r6, s26
	vmov	r1, s17
	vmov	fp, s5
	eor	r8, r8, r6
	eor	r8, r8, fp
	str	r8, [r4, #0]
	vmov	r8, s6
	eors	r1, r1, r6
	eor	fp, r0, r8
	str	r0, [r4, #88]
	vmov	r0, s10
	eor	r1, r1, fp
	vmov	r6, s8
	eors	r1, r1, r6
	eors	r1, r1, r3
	str	r1, [r4, #40]
	vmov	r1, s19
	str	r1, [r4, #112]
	vmov	r1, s29
	uxth	ip, ip
	uxth	r5, r5
	eor	ip, ip, r5
	eor	ip, ip, r10
	eor	ip, ip, r9
	eor	ip, ip, r7
	eor	ip, ip, lr
	str	ip, [r4, #12]
	uxth	r0, r0
	uxth	r1, r1
	eors	r1, r1, r0
	vmov	r0, s9
	eors	r1, r1, r0
	vmov	r0, s31
	eor	r1, r1, r8
	eors	r1, r1, r0
	eors	r1, r1, r2
	vmov	r0, s28
	eors	r1, r1, r0
	vmov	r0, s23
	eors	r1, r1, r0
	str	r1, [r4, #52]
	ldr	r1, [r4, #120]
	vmov	r0, s0
	str	r0, [r4, #120]
	vmov	r0, s24
	uxth	r1, r1
	uxth	r0, r0
	eors	r0, r0, r1
	vmov	r1, s2
	eors	r0, r0, r1
	vmov	r1, s16
	eors	r0, r0, r1
	vmov	r1, s4
	eors	r0, r0, r1
	eor	r0, r0, fp
	vmov	r1, s30
	eors	r0, r0, r1
	str	r0, [r4, #60]
	add	r4, r4, #128
	ldr	r1, [r4, #12]
	ldr	r2, [r4, #16]
	ldr	r3, [r4, #20]
	ldr	r5, [r4, #24]
	ldr	r6, [r4, #28]
	ldr	r7, [r4, #32]
	ldr	r8, [r4, #36]
	ldr	r9, [r4, #40]
	ldr	r10, [r4, #44]
	ldr	lr, [r4, #68]
	vmov	s1, r6
	vmov	s3, r9
	vmov	s0, lr
	vmov	s4, r3
	ldr	r6, [r4, #104]
	uxth	r3, r7
	vmov	s2, r6
	vmov	s8, r3
	ldr	r3, [r4, #88]
	ldr	r0, [r4, #8]
	vmov	s9, r3
	ldr	r3, [r4, #92]
	vmov	s12, r1
	uxth	r1, r0
	vmov	s10, r3
	ldr	r3, [r4, #96]
	ldr	fp, [r4, #60]
	ldr	ip, [r4, #64]
	vmov	s11, r3
	ldr	lr, [r4, #72]
	ldr	r6, [r4, #108]
	ldr	r9, [r4, #112]
	vmov	s5, r7
	eor	r7, r10, r6
	str	r7, [r4, #108]
	vmov	s6, r7
	uxth	r7, r8
	vmov	s7, r8
	uxth	r6, r6
	uxth	r8, fp
	ldr	r3, [r4, #100]
	vmov	s13, r1
	uxth	r1, r3
	eors	r7, r7, r1
	vmov	s14, r7
	ldr	r3, [r4, #80]
	ldr	r7, [r4, #84]
	vmov	s15, r3
	uxth	r3, r2
	vmov	s16, r3
	ldr	r1, [r4, #124]
	uxth	r3, r5
	eor	r5, fp, r1
	uxth	r1, r1
	eor	r8, r8, r1
	vmov	s17, r8
	uxth	fp, r10
	ldr	r1, [r4, #48]
	ldr	r8, [r4, #52]
	eor	fp, fp, r6
	uxth	r6, ip
	vmov	s19, r6
	eor	r6, r0, lr
	vmov	r0, s13
	uxth	lr, lr
	eor	r0, r0, lr
	vmov	lr, s12
	vmov	s13, fp
	vmov	s18, r5
	str	r5, [r4, #124]
	uxth	r5, r9
	uxth	r10, r1
	eor	r10, r10, r5
	str	r6, [r4, #72]
	eor	r0, r0, lr
	vmov	fp, s4
	eor	lr, fp, r7
	ldr	r5, [r4, #76]
	eor	r1, r9, lr
	vmov	s20, r1
	vmov	r1, s3
	uxth	r9, r1
	vmov	s4, r5
	eor	r5, r2, r6
	vmov	s22, r5
	ldr	r5, [r4, #0]
	vmov	s23, r6
	ldr	r6, [r4, #4]
	vmov	s25, r5
	vmov	s24, r6
	vmov	r6, s11
	str	lr, [r4, #84]
	vmov	s21, r9
	vmov	r1, s1
	uxth	r9, r1
	uxth	fp, fp
	uxth	ip, r6
	vmov	r5, s8
	eor	r5, r5, ip
	vmov	ip, s7
	eor	r5, r5, ip
	vmov	ip, s6
	eor	r5, r5, ip
	vmov	s8, r5
	ldr	r5, [r4, #116]
	vmov	ip, s9
	uxth	r1, ip
	eors	r3, r3, r1
	vmov	r1, s10
	eors	r3, r3, r1
	vmov	s26, r3
	vmov	r3, s15
	eors	r2, r2, r3
	eors	r0, r0, r2
	vmov	s15, r0
	eor	r10, r10, r5
	uxth	r3, r3
	vmov	r0, s16
	eors	r0, r0, r3
	eors	r0, r0, r7
	uxth	r3, r5
	uxth	r7, r7
	eor	fp, fp, r7
	vmov	s16, fp
	uxth	r7, r1
	eor	r9, r9, r7
	ldr	fp, [r4, #24]
	ldr	r7, [r4, #120]
	eor	fp, fp, ip
	vmov	s9, r0
	uxth	r0, r8
	eors	r0, r0, r3
	vmov	s27, r0
	vmov	r0, s5
	eors	r6, r6, r0
	vmov	s11, r7
	vmov	r7, s1
	eors	r7, r7, r1
	ldr	r3, [r4, #56]
	str	r2, [r4, #80]
	uxth	r1, r3
	vmov	s1, r1
	str	fp, [r4, #88]
	eor	r10, r10, fp
	eor	ip, ip, lr
	str	r6, [r4, #96]
	vmov	s28, r6
	str	r7, [r4, #92]
	ldr	r3, [r4, #64]
	vmov	r1, s25
	eors	r3, r3, r1
	vmov	s10, r3
	eor	r9, r3, r9
	str	r3, [r4, #64]
	vmov	r3, s4
	uxth	r1, r3
	vmov	s29, r1
	vmov	s30, r7
	ldr	r6, [r4, #48]
	ldr	r1, [r4, #112]
	vmov	r5, s2
	eors	r6, r6, r1
	vmov	r1, s6
	eor	r8, r7, r1
	vmov	r1, s23
	eor	r7, r2, r1
	eors	r1, r1, r5
	vmov	r5, s20
	eors	r5, r5, r7
	eors	r2, r2, r6
	vmov	s20, r7
	vmov	s4, r5
	vmov	r7, s12
	eors	r3, r3, r7
	vmov	r5, s26
	eors	r5, r5, r3
	vmov	s23, r2
	vmov	r2, s8
	eor	r5, r5, r9
	vmov	s8, r5
	str	r6, [r4, #112]
	str	r3, [r4, #76]
	vmov	r5, s24
	eors	r2, r2, r3
	vmov	s26, r3
	vmov	r3, s0
	eor	r7, r5, r3
	uxth	r3, r3
	vmov	s0, r3
	eor	r3, lr, fp
	eors	r2, r2, r3
	eor	r0, r0, fp
	eors	r2, r2, r6
	vmov	fp, s14
	eor	r2, r2, fp
	str	r2, [r4, #36]
	vmov	r2, s7
	ldr	r5, [r4, #100]
	vmov	s7, r0
	eors	r2, r2, r5
	vmov	r5, s15
	eor	r10, r10, r2
	eor	ip, ip, r2
	eor	ip, ip, r9
	eor	r10, r10, r8
	vmov	s5, r10
	str	r7, [r4, #68]
	str	r2, [r4, #100]
	eors	r5, r5, r2
	eors	r2, r2, r3
	eors	r1, r1, r2
	vmov	r9, s13
	eor	r1, r1, r9
	ldr	r10, [r4, #116]
	ldr	r9, [r4, #52]
	vmov	fp, s29
	eor	r9, r9, r10
	vmov	r10, s12
	uxth	r10, r10
	eor	r10, r10, fp
	eor	lr, lr, r10
	vmov	r10, s2
	uxth	fp, r10
	vmov	r0, s21
	eor	r0, r0, fp
	ldr	fp, [r4, #44]
	vmov	r10, s1
	eor	r0, r0, fp
	vmov	fp, s28
	eor	r0, r0, fp
	eors	r0, r0, r3
	vmov	s12, r0
	vmov	r0, s25
	eors	r3, r3, r0
	str	r9, [r4, #116]
	vmov	r0, s11
	vmov	s15, ip
	uxth	ip, r0
	eor	r10, r10, ip
	ldr	ip, [r4, #60]
	vmov	s1, r1
	eor	r10, r10, ip
	vmov	ip, s30
	eor	r1, r0, ip
	eor	ip, r9, ip
	eor	r6, r6, ip
	vmov	ip, s18
	eor	r1, r1, ip
	vmov	s21, r1
	ldr	r1, [r4, #56]
	eors	r1, r1, r0
	vmov	r0, s10
	str	r1, [r4, #120]
	eors	r0, r0, r1
	eor	r1, r1, ip
	eors	r5, r5, r1
	eor	ip, fp, ip
	eor	fp, fp, r9
	eor	r3, r3, fp
	vmov	s10, r9
	eor	r5, r5, lr
	str	r5, [r4, #12]
	eor	r5, r7, fp
	vmov	r9, s26
	eors	r7, r7, r0
	eor	r9, r9, r7
	eor	r3, r3, r8
	eor	r10, r10, r9
	eor	r8, r8, r9
	vmov	r7, s9
	eor	r7, r7, r8
	eor	r10, r10, r2
	vmov	r9, s16
	vmov	s9, r3
	vmov	r3, s23
	eor	fp, fp, r3
	eor	r7, r7, r9
	vmov	r3, s4
	eor	r8, ip, r8
	vmov	s4, lr
	vmov	lr, s1
	eor	lr, lr, r8
	eor	r3, r3, r8
	vmov	r8, s22
	eor	r8, r8, r5
	eor	r8, r8, r1
	vmov	r1, s27
	eor	r8, r8, r9
	eors	r3, r3, r1
	str	r3, [r4, #48]
	eor	r7, r7, fp
	str	r7, [r4, #20]
	vmov	r7, s8
	eor	r7, r7, fp
	str	r7, [r4, #28]
	vmov	r7, s20
	eor	r10, r10, r6
	vmov	r3, s17
	eor	r10, r10, r3
	str	r10, [r4, #60]
	str	lr, [r4, #40]
	vmov	r9, s3
	vmov	r10, s2
	eor	r9, r9, r10
	eors	r5, r5, r7
	vmov	r10, s15
	eor	r10, r10, r5
	str	r10, [r4, #24]
	vmov	r10, s21
	eor	r7, r9, r7
	str	r9, [r4, #104]
	eor	r9, r9, r2
	eor	r10, r10, r5
	eor	r10, r10, r3
	vmov	r2, s7
	eor	r8, r8, r9
	str	r10, [r4, #56]
	eors	r2, r2, r7
	vmov	r3, s14
	eors	r2, r2, r3
	eors	r2, r2, r6
	str	r2, [r4, #32]
	eors	r0, r0, r7
	vmov	r2, s5
	eors	r2, r2, r0
	eors	r2, r2, r1
	vmov	r1, s12
	eors	r1, r1, r0
	str	r2, [r4, #52]
	vmov	r0, s13
	eors	r1, r1, r0
	ldr	r0, [r4, #8]
	str	r1, [r4, #44]
	vmov	r1, s4
	eor	r0, r0, ip
	eors	r0, r0, r1
	str	r0, [r4, #8]
	vmov	r0, s24
	str	r8, [r4, #16]
	uxth	r1, r0
	vmov	r2, s0
	eors	r1, r1, r2
	vmov	r2, s9
	eors	r2, r2, r1
	str	r2, [r4, #0]
	vmov	r2, s25
	uxth	r2, r2
	vmov	r3, s19
	eors	r2, r2, r3
	eors	r2, r2, r0
	vmov	r0, s10
	eors	r2, r2, r0
	vmov	r0, s6
	eors	r2, r2, r0
	vmov	r0, s23
	eors	r2, r2, r0
	eors	r2, r2, r1
	eor	r2, r2, r9
	str	r2, [r4, #4]
	add	r4, r4, #128
	ldr	r1, [r4, #116]
	ldr	lr, [r4, #120]
	ldr	r0, [r4, #52]
	ldr	r3, [r4, #104]
	eor	r2, r0, r1
	ldr	r8, [r4, #28]
	ldr	r7, [r4, #92]
	ldr	r5, [r4, #40]
	eor	r9, r8, r7
	eor	r6, r5, r3
	ldr	fp, [r4, #12]
	ldr	r10, [r4, #76]
	vmov	s1, r1
	eor	ip, fp, r10
	ldr	r1, [r4, #24]
	vmov	s8, r7
	str	r2, [r4, #116]
	str	r6, [r4, #104]
	str	r9, [r4, #92]
	str	ip, [r4, #76]
	vmov	s0, r3
	ldr	r5, [r4, #56]
	ldr	r0, [r4, #88]
	eor	r3, r5, lr
	vmov	s2, r8
	eor	r8, r1, r0
	vmov	s3, r8
	eor	r0, r8, r3
	vmov	s4, r3
	ldr	r3, [r4, #68]
	ldr	r8, [r4, #4]
	vmov	s5, r1
	eor	r1, r8, r3
	eor	r8, r9, r1
	vmov	s6, r1
	vmov	s7, r3
	eor	r1, r8, r0
	ldr	r3, [r4, #0]
	vmov	s19, r8
	ldr	r8, [r4, #44]
	vmov	s10, r3
	ldr	r7, [r4, #64]
	vmov	s9, r6
	eor	r6, r7, r3
	eor	r3, r6, r1
	vmov	s11, r1
	uxth	r1, r5
	ldr	r5, [r4, #100]
	uxth	lr, lr
	eor	r1, r1, lr
	ldr	lr, [r4, #124]
	ldr	r7, [r4, #36]
	vmov	s12, r10
	eor	r10, r7, r5
	eor	r1, r1, lr
	eor	r1, r1, r10
	eors	r1, r1, r3
	vmov	s13, r3
	vmov	s14, r10
	ldr	r3, [r4, #60]
	uxth	r7, lr
	uxth	r10, r3
	eor	r10, r10, r7
	vmov	s15, r10
	eor	r1, r1, r10
	ldr	r10, [r4, #20]
	vmov	s16, r5
	ldr	r7, [r4, #84]
	vmov	s17, fp
	eor	r5, r10, r7
	eor	fp, r5, ip
	vmov	s18, r5
	ldr	r5, [r4, #108]
	vmov	s20, r8
	eor	lr, r8, r5
	eor	r8, lr, fp
	eor	r1, r1, r8
	str	r1, [r4, #60]
	vmov	s21, fp
	ldr	fp, [r4, #80]
	uxth	r1, r7
	uxth	r10, r10
	eor	r10, r10, r1
	ldr	r1, [r4, #16]
	vmov	s24, r2
	uxth	r5, r1
	uxth	r1, fp
	eors	r5, r5, r1
	eors	r5, r5, r7
	eor	r5, r5, r9
	eor	r5, r5, lr
	eor	r5, r5, ip
	ldr	r1, [r4, #48]
	ldr	r7, [r4, #112]
	eors	r5, r5, r0
	eor	ip, r1, r7
	eor	r7, r6, r2
	vmov	s22, r6
	vmov	s23, r1
	vmov	s27, lr
	vmov	s31, fp
	vmov	fp, s12
	eor	r5, r5, r10
	vmov	s28, r10
	ldr	r6, [r4, #32]
	ldr	r1, [r4, #96]
	vmov	s26, r7
	eor	r2, r6, r1
	vmov	s25, r9
	eor	r9, r2, r7
	eor	r7, ip, r9
	eors	r5, r5, r7
	str	r5, [r4, #20]
	ldr	r5, [r4, #124]
	vmov	s30, r7
	eors	r3, r3, r5
	ldr	lr, [r4, #8]
	eor	r5, r2, r3
	vmov	r10, s19
	vmov	s29, r9
	vmov	r7, s17
	eor	r9, lr, r10
	uxth	r10, r7
	uxth	fp, fp
	eor	r10, r10, fp
	eor	r9, r9, r10
	eor	r9, r9, r5
	str	r9, [r4, #8]
	vmov	r9, s16
	uxth	fp, r9
	eor	fp, fp, r0
	ldr	r0, [r4, #36]
	uxth	r1, r1
	uxth	r0, r0
	eor	r0, r0, fp
	uxth	fp, r6
	eor	fp, fp, r1
	eor	fp, fp, r9
	eor	fp, fp, r2
	vmov	r1, s9
	eor	fp, fp, ip
	eor	fp, fp, r1
	eor	fp, fp, r0
	eor	fp, fp, r8
	str	fp, [r4, #36]
	vmov	r8, s14
	eor	r9, r8, r3
	vmov	s16, r3
	vmov	s12, r2
	ldr	fp, [r4, #72]
	uxth	r3, lr
	uxth	r2, fp
	eors	r3, r3, r2
	eors	r3, r3, r7
	eor	lr, lr, fp
	vmov	r2, s13
	eor	r3, r3, r9
	eors	r3, r3, r2
	eor	r3, r3, r10
	str	r3, [r4, #12]
	vmov	r3, s31
	ldr	r2, [r4, #16]
	vmov	r7, s19
	eors	r2, r2, r3
	eor	r10, r2, r7
	ldr	r8, [r4, #56]
	eor	fp, lr, r1
	eor	r8, r8, r10
	eor	r8, r8, fp
	eor	r8, r8, r5
	vmov	r5, s15
	eor	r8, r8, r5
	vmov	r5, s8
	str	r8, [r4, #56]
	vmov	r8, s2
	vmov	s8, r10
	uxth	r5, r5
	uxth	r10, r8
	eor	r10, r10, r5
	vmov	r5, s5
	uxth	r1, r5
	ldr	r5, [r4, #88]
	str	lr, [r4, #72]
	uxth	r5, r5
	eors	r1, r1, r5
	vmov	r5, s18
	eor	r1, r1, r8
	eors	r1, r1, r5
	eor	r1, r1, r10
	vmov	r8, s30
	eor	r1, r1, r8
	str	r1, [r4, #28]
	vmov	r1, s4
	eors	r3, r3, r1
	eors	r3, r3, r7
	vmov	r7, s29
	eors	r3, r3, r7
	eor	r3, r3, r9
	vmov	r8, s28
	eor	r3, r3, r8
	eor	r3, r3, fp
	str	r3, [r4, #16]
	vmov	r3, s27
	vmov	fp, s25
	vmov	s13, r9
	eor	r8, r3, lr
	vmov	s2, lr
	vmov	lr, s24
	eor	r6, r6, fp
	eor	r6, r6, lr
	eor	r6, r6, r8
	eor	r6, r6, r9
	eor	r9, ip, r2
	eor	r6, r6, r9
	eors	r6, r6, r0
	ldr	r0, [r4, #108]
	str	r3, [r4, #108]
	vmov	s15, r0
	vmov	r3, s9
	eor	r3, r3, r9
	str	r6, [r4, #32]
	ldr	r9, [r4, #64]
	ldr	lr, [r4, #4]
	eor	r6, r8, r3
	vmov	s9, r3
	vmov	r3, s10
	uxth	r1, r3
	uxth	r9, r9
	eor	r1, r1, r9
	vmov	r9, s7
	eor	r1, r1, r9
	vmov	r0, s14
	eors	r1, r1, r0
	uxth	r9, r9
	uxth	lr, lr
	eor	lr, lr, r9
	eors	r1, r1, r6
	vmov	r9, s26
	vmov	s7, lr
	eor	r1, r1, lr
	eor	lr, r5, r9
	eor	r1, r1, lr
	str	r1, [r4, #4]
	ldr	r1, [r4, #112]
	str	ip, [r4, #112]
	vmov	ip, s16
	str	r5, [r4, #84]
	str	ip, [r4, #124]
	vmov	ip, s6
	vmov	r5, s5
	eor	r5, r5, ip
	eors	r5, r5, r0
	eors	r5, r5, r2
	str	r2, [r4, #80]
	vmov	r2, s21
	eors	r5, r5, r7
	eor	r5, r5, r10
	eor	r8, r8, r2
	str	r5, [r4, #24]
	vmov	r2, s23
	eor	r9, r2, r9
	vmov	r10, s1
	vmov	r5, s8
	eor	r9, r9, r8
	eor	r9, r9, r5
	ldr	r5, [r4, #52]
	uxth	r0, r10
	uxth	r5, r5
	eors	r5, r5, r0
	eor	r9, r9, r5
	vmov	r0, s22
	str	r9, [r4, #48]
	uxth	r2, r2
	uxth	r1, r1
	eors	r2, r2, r1
	eor	r2, r2, r10
	eors	r2, r2, r0
	vmov	r1, s3
	eor	r2, r2, fp
	eors	r2, r2, r1
	eors	r2, r2, r6
	eors	r2, r2, r5
	str	r2, [r4, #52]
	vmov	r2, s24
	eors	r3, r3, r2
	vmov	r2, s12
	eor	r3, r3, ip
	eors	r3, r3, r2
	vmov	r5, s7
	eor	r3, r3, r8
	eors	r3, r3, r5
	str	r3, [r4, #0]
	vmov	r3, s0
	eors	r7, r7, r3
	vmov	r5, s11
	eors	r7, r7, r5
	vmov	r5, s15
	str	ip, [r4, #68]
	vmov	r6, s20
	eor	r7, r7, r8
	uxth	r8, r6
	uxth	r5, r5
	eor	r8, r8, r5
	ldr	r5, [r4, #40]
	eor	r7, r7, r8
	str	r7, [r4, #40]
	vmov	r7, s4
	uxth	r3, r3
	uxth	r5, r5
	eors	r5, r5, r3
	str	r7, [r4, #120]
	vmov	r3, s2
	eors	r5, r5, r6
	eors	r5, r5, r3
	vmov	r3, s13
	eors	r5, r5, r1
	eors	r5, r5, r3
	vmov	r3, s9
	eors	r5, r5, r3
	eor	r5, r5, r8
	eor	r5, r5, lr
	vmov	r3, s14
	str	r3, [r4, #100]
	str	r5, [r4, #44]
	str	r0, [r4, #64]
	str	r1, [r4, #88]
	str	r2, [r4, #96]
	add	r4, r4, #128
	ldr	r0, [r4, #48]
	ldr	r1, [r4, #112]
	ldr	r3, [r4, #80]
	ldr	r8, [r4, #84]
	eor	r2, r0, r1
	ldr	r5, [r4, #16]
	ldr	r7, [r4, #20]
	eor	r6, r5, r3
	eor	r9, r7, r8
	ldr	lr, [r4, #120]
	vmov	s0, r1
	vmov	s6, r8
	ldr	r8, [r4, #72]
	vmov	s7, r3
	ldr	r3, [r4, #92]
	str	r2, [r4, #112]
	str	r6, [r4, #80]
	str	r9, [r4, #84]
	ldr	r10, [r4, #36]
	ldr	fp, [r4, #100]
	ldr	r1, [r4, #56]
	eor	ip, r10, fp
	vmov	s1, r0
	eor	r0, r1, lr
	vmov	s2, lr
	ldr	r1, [r4, #88]
	ldr	lr, [r4, #24]
	vmov	s3, r1
	eor	r7, lr, r1
	eor	lr, r0, r7
	eor	r1, ip, lr
	vmov	s4, ip
	vmov	s5, r0
	ldr	ip, [r4, #8]
	uxth	r5, r8
	uxth	r0, ip
	eors	r0, r0, r5
	ldr	r5, [r4, #76]
	eor	ip, ip, r8
	eors	r0, r0, r5
	eors	r0, r0, r1
	vmov	s8, r1
	ldr	r1, [r4, #28]
	vmov	s9, r3
	eor	r10, r1, r3
	ldr	r1, [r4, #0]
	ldr	r3, [r4, #64]
	vmov	s10, lr
	eor	lr, r1, r3
	eor	r3, lr, r10
	vmov	s12, r1
	ldr	r1, [r4, #60]
	eors	r0, r0, r3
	vmov	s11, r3
	vmov	s13, r10
	ldr	r3, [r4, #124]
	vmov	s14, r1
	eor	r10, r1, r3
	ldr	r1, [r4, #12]
	vmov	s16, r6
	uxth	r3, r1
	str	r7, [r4, #88]
	eor	r3, r3, r10
	uxth	r1, r5
	eors	r1, r1, r3
	ldr	r3, [r4, #12]
	eors	r0, r0, r1
	eors	r3, r3, r5
	str	r0, [r4, #12]
	eor	r0, r2, r6
	eor	r6, r10, ip
	vmov	s17, r10
	vmov	s18, ip
	ldr	r10, [r4, #104]
	ldr	ip, [r4, #40]
	vmov	s19, r1
	eor	r1, ip, r10
	eor	r8, r6, r1
	vmov	s20, r1
	eor	r1, r0, r8
	vmov	s21, r8
	uxth	r8, ip
	uxth	r10, r10
	eor	r8, r8, r10
	ldr	r10, [r4, #108]
	ldr	ip, [r4, #116]
	eor	r8, r8, r10
	eor	r8, r8, r7
	vmov	s23, ip
	ldr	r7, [r4, #52]
	vmov	s22, r0
	eor	r0, r7, ip
	eor	ip, lr, r0
	eor	r7, ip, r9
	eor	r8, r8, r7
	vmov	s26, ip
	vmov	s24, r1
	eor	r8, r8, r1
	vmov	s25, r7
	ldr	r1, [r4, #44]
	uxth	ip, r10
	uxth	r7, r1
	eor	r7, r7, ip
	eor	r1, r1, r10
	eor	r8, r8, r7
	str	r8, [r4, #44]
	ldr	r8, [r4, #32]
	vmov	s27, r7
	uxth	ip, r8
	vmov	s28, lr
	ldr	r7, [r4, #96]
	vmov	r5, s10
	uxth	lr, r7
	eor	ip, ip, lr
	eor	r7, r8, r7
	eor	ip, ip, fp
	eor	ip, ip, r2
	eor	ip, ip, r3
	eor	r9, r7, r9
	eor	ip, ip, r5
	ldr	lr, [r4, #36]
	eor	ip, ip, r9
	vmov	s15, r9
	uxth	lr, lr
	uxth	fp, fp
	eor	lr, lr, fp
	eor	ip, ip, lr
	vmov	fp, s13
	str	ip, [r4, #36]
	eor	r8, r8, r0
	eor	r8, r8, fp
	vmov	s29, r0
	eor	r8, r8, r6
	vmov	ip, s22
	vmov	s31, r6
	ldr	r6, [r4, #16]
	vmov	r9, s8
	eor	r8, r8, ip
	eor	r8, r8, r9
	eor	r8, r8, lr
	str	r8, [r4, #32]
	str	r1, [r4, #108]
	ldr	r8, [r4, #4]
	ldr	r10, [r4, #68]
	ldr	r9, [r4, #72]
	eor	lr, r8, r10
	vmov	r0, s28
	eor	r9, r9, r0
	vmov	r0, s19
	eor	r9, r9, r0
	eor	r0, fp, lr
	eor	r5, r7, r0
	eor	r9, r9, r5
	str	r9, [r4, #8]
	vmov	r9, s26
	eor	r9, r7, r9
	vmov	s19, r7
	str	lr, [r4, #68]
	eor	r2, r2, r9
	eor	r7, r1, r3
	vmov	s26, r1
	vmov	s30, r3
	vmov	r1, s7
	uxth	r3, r1
	uxth	r6, r6
	eors	r6, r6, r3
	vmov	r3, s6
	eors	r6, r6, r3
	eors	r6, r6, r7
	eors	r6, r6, r2
	vmov	s6, r2
	vmov	r2, s5
	uxth	r3, r3
	eors	r3, r3, r2
	ldr	r2, [r4, #20]
	uxth	r8, r8
	uxth	r2, r2
	eors	r2, r2, r3
	vmov	r3, s25
	eors	r6, r6, r2
	str	r6, [r4, #20]
	vmov	s25, r0
	vmov	r0, s20
	eors	r3, r3, r7
	vmov	r6, s12
	uxth	r7, r6
	ldr	r6, [r4, #64]
	str	fp, [r4, #92]
	uxth	r6, r6
	eors	r7, r7, r6
	eor	r7, r7, r10
	vmov	r6, s4
	eors	r7, r7, r6
	eors	r7, r7, r0
	eor	r7, r7, ip
	uxth	r10, r10
	eor	r8, r8, r10
	eors	r7, r7, r3
	eor	r7, r7, r8
	str	r6, [r4, #100]
	eor	r6, r6, r9
	str	r7, [r4, #4]
	str	r0, [r4, #104]
	vmov	r7, s2
	vmov	r10, s24
	eor	fp, r7, r10
	eor	fp, fp, r5
	ldr	r5, [r4, #124]
	vmov	ip, s14
	uxth	r5, r5
	uxth	r10, ip
	eor	r10, r10, r5
	ldr	r5, [r4, #56]
	eor	fp, fp, r10
	str	fp, [r4, #56]
	vmov	fp, s21
	eor	r1, r1, fp
	eors	r1, r1, r2
	eor	r6, lr, r6
	eors	r1, r1, r6
	str	r1, [r4, #16]
	vmov	r1, s25
	eors	r1, r1, r3
	vmov	r9, s31
	vmov	r2, s1
	vmov	r3, s16
	eors	r3, r3, r2
	eor	r3, r3, r9
	vmov	fp, s23
	ldr	r9, [r4, #52]
	eors	r3, r3, r1
	uxth	r9, r9
	uxth	r2, fp
	eor	r9, r9, r2
	eor	r3, r3, r9
	str	r3, [r4, #48]
	vmov	r3, s18
	ldr	r2, [r4, #40]
	vmov	s4, r9
	eors	r2, r2, r3
	vmov	r9, s10
	eor	r2, r2, r9
	eors	r2, r2, r1
	vmov	r9, s27
	eor	r2, r2, r9
	str	r2, [r4, #40]
	vmov	r2, s30
	str	r2, [r4, #76]
	vmov	r2, s29
	vmov	r0, s12
	eors	r0, r0, r2
	str	r2, [r4, #116]
	eors	r0, r0, r3
	vmov	r9, s15
	eor	r0, r0, lr
	vmov	r2, s26
	eors	r0, r0, r2
	eor	r0, r0, r9
	eor	r0, r0, r8
	str	r0, [r4, #0]
	vmov	r0, s17
	str	r0, [r4, #124]
	vmov	r0, s5
	str	r0, [r4, #120]
	ldr	r0, [r4, #28]
	vmov	r8, s9
	uxth	r9, r8
	uxth	r0, r0
	eor	r0, r0, r9
	vmov	r9, s3
	eor	lr, r9, r0
	eor	lr, lr, r6
	ldr	r6, [r4, #24]
	str	lr, [r4, #24]
	uxth	r7, r7
	uxth	r5, r5
	eors	r5, r5, r7
	eor	r5, r5, ip
	vmov	r7, s8
	eors	r5, r5, r7
	eors	r5, r5, r1
	eor	r5, r5, r10
	str	r5, [r4, #60]
	uxth	r9, r9
	uxth	r6, r6
	eor	r6, r6, r9
	eor	r6, r6, r8
	vmov	r1, s6
	eors	r6, r6, r1
	eors	r6, r6, r0
	vmov	r0, s0
	vmov	r1, s1
	str	r3, [r4, #72]
	uxth	r0, r0
	uxth	r1, r1
	eors	r1, r1, r0
	eor	r1, r1, fp
	str	r6, [r4, #28]
	vmov	r0, s10
	eors	r1, r1, r2
	eors	r1, r1, r0
	vmov	r0, s24
	eors	r1, r1, r0
	vmov	r0, s11
	eors	r1, r1, r0
	vmov	r0, s4
	eors	r1, r1, r0
	vmov	r0, s19
	str	r0, [r4, #96]
	vmov	r0, s28
	str	r1, [r4, #52]
	str	r0, [r4, #64]
	add	r4, r4, #128
	ldr	r3, [r4, #104]
	ldr	r5, [r4, #108]
	ldr	r6, [r4, #112]
	ldr	r7, [r4, #116]
	ldr	r8, [r4, #120]
	ldr	r9, [r4, #124]
	uxth	fp, r5
	ldr	r1, [r4, #96]
	ldr	r2, [r4, #100]
	uxth	r10, r3
	ldr	ip, [r4, #24]
	ldr	lr, [r4, #28]
	vmov	s0, fp
	ldr	fp, [r4, #32]
	vmov	s2, r3
	vmov	s1, r10
	ldr	r3, [r4, #40]
	ldr	r10, [r4, #36]
	vmov	s3, r3
	ldr	r3, [r4, #44]
	vmov	s4, r10
	ldr	r10, [r4, #48]
	ldr	r5, [r4, #52]
	vmov	s6, r8
	vmov	s7, r1
	vmov	s5, r3
	ldr	r3, [r4, #56]
	ldr	r8, [r4, #60]
	ldr	r1, [r4, #64]
	vmov	s9, r3
	vmov	s8, fp
	vmov	s11, ip
	ldr	r3, [r4, #72]
	ldr	ip, [r4, #80]
	vmov	s10, r3
	vmov	s12, ip
	vmov	s13, r7
	ldr	r7, [r4, #88]
	ldr	r0, [r4, #92]
	vmov	s14, r7
	uxth	r7, r8
	eor	r8, r8, r9
	vmov	s15, r7
	uxth	r7, r2
	uxth	r2, r1
	eor	r1, r10, r6
	uxth	r6, r6
	vmov	s17, r7
	ldr	fp, [r4, #68]
	vmov	s19, r10
	uxth	r10, fp
	ldr	ip, [r4, #84]
	vmov	s16, r2
	uxth	r2, ip
	eor	ip, lr, r0
	ldr	r3, [r4, #76]
	vmov	s18, r6
	uxth	r6, r3
	vmov	s23, r6
	ldr	r6, [r4, #12]
	ldr	r3, [r4, #16]
	ldr	r7, [r4, #20]
	str	r1, [r4, #112]
	uxth	r0, r0
	str	ip, [r4, #92]
	vmov	fp, s13
	vmov	s20, r10
	eor	r10, r5, fp
	uxth	fp, fp
	vmov	s13, fp
	vmov	s21, r5
	str	r8, [r4, #124]
	str	r10, [r4, #116]
	vmov	s22, r8
	vmov	r5, s14
	vmov	fp, s11
	eor	r8, fp, r5
	vmov	s24, r6
	str	r8, [r4, #88]
	vmov	s14, r8
	ldr	r8, [r4, #8]
	uxth	r5, r5
	uxth	r6, fp
	eors	r6, r6, r5
	eor	r6, r6, lr
	uxth	lr, lr
	eor	lr, lr, r0
	vmov	r0, s9
	vmov	s26, r6
	vmov	s25, lr
	uxth	r5, r0
	vmov	lr, s8
	vmov	r6, s7
	eor	fp, lr, r6
	uxth	r6, r6
	vmov	s7, r6
	vmov	r6, s12
	eor	lr, r3, r6
	uxth	r3, r3
	str	fp, [r4, #96]
	str	lr, [r4, #80]
	vmov	s27, lr
	vmov	s28, r3
	vmov	lr, s6
	eor	r3, r0, lr
	uxth	lr, lr
	eor	r5, r5, lr
	eor	r5, r5, r9
	eors	r5, r5, r1
	vmov	s9, r5
	str	r3, [r4, #120]
	vmov	lr, s15
	uxth	r9, r9
	eor	lr, lr, r9
	vmov	r9, s10
	vmov	s6, lr
	eor	lr, r8, r9
	vmov	s10, r1
	str	lr, [r4, #72]
	uxth	r9, r9
	eor	r0, r0, ip
	vmov	r5, s5
	ldr	r1, [r4, #108]
	vmov	s31, r10
	eors	r1, r1, r5
	eor	r5, r10, fp
	eor	fp, r8, fp
	eor	fp, fp, ip
	eors	r0, r0, r5
	vmov	s15, r5
	uxth	r5, r7
	eors	r5, r5, r2
	vmov	s29, r5
	uxth	r8, r8
	str	r1, [r4, #108]
	eor	ip, r3, ip
	ldr	r5, [r4, #76]
	vmov	r2, s24
	vmov	s30, r0
	eors	r5, r5, r2
	eor	r8, r8, r9
	str	r5, [r4, #76]
	vmov	r10, s23
	uxth	r0, r2
	eor	r0, r0, r10
	vmov	r10, s22
	eor	r0, r10, r0
	eor	r10, r10, lr
	eor	fp, fp, r0
	str	fp, [r4, #8]
	eor	r8, r8, r2
	vmov	r2, s19
	uxth	r9, r2
	vmov	fp, s18
	eor	r9, r9, fp
	vmov	fp, s21
	eor	r9, r9, fp
	vmov	s18, r9
	vmov	s22, r10
	vmov	r9, s8
	uxth	r10, r9
	vmov	r9, s7
	vmov	s7, r0
	eor	r10, r10, r9
	vmov	r9, s4
	eor	r10, r10, r9
	eor	r10, r10, r3
	eors	r3, r3, r6
	vmov	s23, r3
	vmov	r0, s14
	eor	r10, r10, r0
	vmov	r3, s10
	eor	r10, r10, r3
	uxth	r6, r6
	vmov	r3, s28
	eors	r3, r3, r6
	eors	r3, r3, r7
	eors	r3, r3, r1
	eor	r3, r3, ip
	eors	r3, r3, r5
	vmov	s12, r3
	uxth	r6, r9
	vmov	r3, s17
	eors	r6, r6, r3
	ldr	r3, [r4, #84]
	uxth	fp, fp
	eors	r7, r7, r3
	vmov	r3, s27
	eors	r2, r2, r3
	eor	r2, r2, ip
	eor	ip, r0, ip
	eors	r0, r0, r7
	vmov	s14, r0
	vmov	r0, s13
	eor	fp, fp, r0
	vmov	r0, s11
	eor	lr, lr, ip
	vmov	s11, lr
	eors	r0, r0, r7
	str	r7, [r4, #84]
	vmov	lr, s20
	eors	r7, r7, r1
	eor	lr, lr, r7
	eors	r7, r7, r5
	ldr	r5, [r4, #100]
	eor	r10, r10, r7
	eor	r9, r9, r5
	eor	r10, r10, r6
	str	r10, [r4, #36]
	eor	r8, r8, r9
	vmov	s21, r2
	eors	r0, r0, r3
	vmov	r5, s7
	eor	r8, r8, ip
	eor	r8, r8, r5
	str	r8, [r4, #12]
	vmov	r5, s31
	eor	ip, r5, ip
	vmov	s7, r0
	vmov	s13, ip
	str	r9, [r4, #100]
	vmov	r8, s3
	vmov	s4, lr
	vmov	r10, s2
	eor	lr, r8, r10
	vmov	r0, s23
	eor	r0, r0, lr
	str	lr, [r4, #104]
	eor	lr, r3, lr
	vmov	ip, s30
	eor	ip, ip, lr
	vmov	s17, ip
	vmov	ip, s22
	eor	r0, r0, ip
	vmov	s2, r0
	vmov	r0, s10
	eors	r3, r3, r0
	eor	r10, r10, r7
	vmov	s10, r10
	vmov	s19, r3
	ldr	r10, [r4, #0]
	ldr	r3, [r4, #4]
	vmov	s20, r6
	eor	r0, r0, lr
	uxth	r6, r10
	vmov	r2, s16
	eors	r6, r6, r2
	eors	r6, r6, r3
	eors	r6, r6, r5
	eor	r6, r6, r9
	eors	r6, r6, r0
	vmov	r2, s1
	uxth	r8, r8
	eor	r8, r8, r2
	ldr	r5, [r4, #64]
	vmov	r2, s5
	eor	r5, r10, r5
	eor	r8, r8, r2
	vmov	s1, r6
	vmov	r6, s18
	eors	r6, r6, r5
	eors	r6, r6, r1
	eor	r6, r6, lr
	vmov	r1, s15
	eor	r10, r10, r1
	vmov	s3, r10
	eor	r0, ip, r0
	str	r5, [r4, #64]
	eors	r7, r7, r5
	eors	r5, r5, r1
	vmov	lr, s21
	eor	lr, lr, r7
	vmov	r1, s8
	eor	r8, r8, r5
	eor	r6, r6, fp
	eor	lr, lr, fp
	vmov	fp, s11
	eor	r6, r6, fp
	str	r6, [r4, #52]
	eors	r1, r1, r0
	eor	r8, r8, r0
	vmov	r0, s20
	vmov	r6, s14
	eors	r1, r1, r0
	vmov	r0, s13
	eors	r1, r1, r0
	str	r1, [r4, #32]
	eor	r8, r8, r6
	vmov	r1, s19
	eors	r1, r1, r5
	vmov	r10, s26
	vmov	r6, s12
	eor	r10, r10, r1
	eors	r6, r6, r1
	vmov	r1, s29
	eors	r6, r6, r1
	str	r6, [r4, #20]
	vmov	r6, s25
	eor	r10, r10, r6
	str	r10, [r4, #28]
	uxth	r2, r2
	vmov	r10, s0
	eor	r2, r2, r10
	eor	r8, r8, r2
	str	r8, [r4, #44]
	ldr	r8, [r4, #68]
	vmov	r10, s9
	eor	r8, r3, r8
	eor	r9, r9, r8
	eor	ip, r8, ip
	str	r8, [r4, #68]
	vmov	r8, s17
	eor	lr, lr, ip
	eor	r10, r10, r9
	eor	r10, r10, r7
	eor	r10, r10, r0
	vmov	r0, s6
	eor	r8, r8, ip
	eor	r8, r8, r0
	eor	r10, r10, r0
	eor	r5, r5, r9
	vmov	r0, s10
	eors	r0, r0, r5
	eors	r0, r0, r2
	eor	r0, r0, fp
	str	r0, [r4, #40]
	vmov	r0, s7
	eors	r0, r0, r5
	eors	r0, r0, r6
	str	r0, [r4, #24]
	vmov	r0, s2
	eors	r0, r0, r5
	eors	r0, r0, r1
	vmov	r1, s14
	eors	r0, r0, r1
	str	r0, [r4, #16]
	str	lr, [r4, #48]
	str	r10, [r4, #60]
	str	r8, [r4, #56]
	vmov	r0, s4
	uxth	r3, r3
	eors	r3, r3, r0
	vmov	r0, s3
	eors	r0, r0, r3
	str	r0, [r4, #0]
	vmov	r0, s1
	eors	r0, r0, r3
	str	r0, [r4, #4]
	add	r4, r4, #128
	ldrh	r0, [r4, #0]
	ldrh	r1, [r4, #64]
	ldrh	r2, [r4, #68]
	eors	r0, r0, r1
	ldrh	r1, [r4, #4]
	ldr	r9, [r4, #8]
	eors	r1, r1, r2
	eors	r0, r0, r1
	vmov	s16, r1
	vmov	s17, r0
	ldr	r10, [r4, #72]
	ldrh	r1, [r4, #72]
	eor	r10, r10, r9
	ldrh	r0, [r4, #8]
	ldrh	r2, [r4, #76]
	eors	r0, r0, r1
	ldrh	r1, [r4, #12]
	ldr	r7, [r4, #16]
	eors	r1, r1, r2
	eors	r0, r0, r1
	vmov	s19, r0
	vmov	s18, r1
	ldr	r8, [r4, #80]
	ldrh	r1, [r4, #80]
	eor	r8, r8, r7
	ldrh	r0, [r4, #16]
	ldrh	r2, [r4, #84]
	eors	r0, r0, r1
	ldrh	r1, [r4, #20]
	ldr	r5, [r4, #44]
	eors	r1, r1, r2
	eors	r0, r0, r1
	vmov	s21, r0
	vmov	s20, r1
	ldr	r6, [r4, #108]
	ldr	r3, [r4, #112]
	eors	r6, r6, r5
	ldrh	r2, [r4, #92]
	ldrh	r0, [r4, #24]
	ldrh	r1, [r4, #88]
	ldr	lr, [r4, #24]
	ldr	r9, [r4, #28]
	eors	r0, r0, r1
	ldrh	r1, [r4, #28]
	ldr	fp, [r4, #88]
	ldr	r5, [r4, #92]
	eors	r1, r1, r2
	eor	r5, r5, r9
	eor	fp, fp, lr
	eors	r0, r0, r1
	vmov	s22, r1
	vmov	s23, r0
	eor	ip, r10, r8
	eor	ip, ip, fp
	ldrh	r1, [r4, #96]
	ldrh	r0, [r4, #32]
	ldrh	r2, [r4, #100]
	eors	r0, r0, r1
	ldrh	r1, [r4, #36]
	str	r8, [r4, #80]
	eors	r1, r1, r2
	eors	r0, r0, r1
	vmov	s25, r0
	vmov	s24, r1
	ldrh	r2, [r4, #108]
	ldrh	r0, [r4, #40]
	ldrh	r1, [r4, #104]
	str	r6, [r4, #108]
	eors	r0, r0, r1
	ldrh	r1, [r4, #44]
	str	r10, [r4, #72]
	eors	r1, r1, r2
	eors	r0, r0, r1
	vmov	s26, r1
	vmov	s27, r0
	ldrh	r0, [r4, #48]
	ldrh	r1, [r4, #112]
	ldrh	r2, [r4, #116]
	eors	r0, r0, r1
	ldrh	r1, [r4, #52]
	str	fp, [r4, #88]
	eors	r1, r1, r2
	eors	r0, r0, r1
	vmov	s28, r1
	vmov	s29, r0
	ldrh	r1, [r4, #120]
	ldrh	r0, [r4, #56]
	ldrh	r2, [r4, #124]
	eors	r0, r0, r1
	ldrh	r1, [r4, #60]
	str	r5, [r4, #92]
	eors	r1, r1, r2
	eors	r0, r0, r1
	vmov	s30, r1
	vmov	s31, r0
	ldr	r2, [r4, #48]
	ldr	r7, [r4, #52]
	eors	r3, r3, r2
	ldr	r2, [r4, #116]
	ldr	r0, [r4, #4]
	eors	r2, r2, r7
	ldr	r1, [r4, #68]
	str	r3, [r4, #112]
	eors	r1, r1, r0
	str	r1, [r4, #68]
	ldr	r9, [r4, #40]
	ldr	lr, [r4, #104]
	eor	ip, ip, r5
	eor	lr, lr, r9
	eor	ip, ip, lr
	eor	ip, ip, r6
	eor	ip, ip, r3
	vmov	s0, r5
	str	lr, [r4, #104]
	str	r2, [r4, #116]
	eor	ip, ip, r2
	ldr	r9, [r4, #120]
	ldr	r5, [r4, #124]
	ldr	r7, [r4, #56]
	eor	r9, r9, r7
	ldr	r7, [r4, #60]
	str	r9, [r4, #120]
	eors	r5, r5, r7
	eor	ip, ip, r9
	str	r5, [r4, #124]
	eor	ip, ip, r5
	ldr	r7, [r4, #32]
	eor	ip, r7, ip
	push	{r0}
	vmov	r0, s24
	eor	ip, ip, r0
	pop	{r0}
	vmov	s1, r0
	ldr	r0, [r4, #96]
	vmov	s2, r6
	eors	r0, r0, r7
	vmov	s3, fp
	eor	r7, r5, r10
	ldr	r6, [r4, #8]
	ldr	fp, [r4, #0]
	eors	r7, r7, r6
	vmov	r6, s18
	eors	r7, r7, r6
	ldr	r6, [r4, #64]
	eors	r7, r7, r0
	eor	r6, fp, r6
	vmov	fp, s0
	vmov	s4, ip
	eor	ip, fp, r6
	eor	r7, r7, ip
	str	r7, [r4, #8]
	vmov	s5, r6
	vmov	r6, s23
	ldr	r7, [r4, #28]
	ldr	fp, [r4, #84]
	eors	r7, r7, r6
	ldr	r6, [r4, #20]
	vmov	s7, r0
	eor	fp, r6, fp
	eor	r6, r2, r0
	vmov	s6, r2
	eor	r2, r3, r6
	eor	r7, r7, fp
	vmov	s8, r6
	eor	r0, r8, r2
	eor	r7, r7, ip
	eors	r7, r7, r0
	str	r7, [r4, #28]
	ldr	r7, [r4, #56]
	vmov	r6, s30
	eors	r7, r7, r6
	eor	r8, r10, r8
	eor	r6, lr, r8
	vmov	s10, r10
	eors	r7, r7, r2
	vmov	s9, r2
	eor	r2, r5, r6
	vmov	s11, r6
	eors	r7, r7, r2
	vmov	s12, r2
	ldr	r2, [r4, #76]
	eor	r10, r1, r9
	vmov	r6, s0
	eor	r6, r6, r10
	eors	r7, r7, r6
	str	r7, [r4, #56]
	vmov	r7, s4
	str	r7, [r4, #32]
	ldr	r7, [r4, #36]
	vmov	s13, r1
	eor	lr, r7, lr
	vmov	s14, r6
	vmov	r1, s3
	eors	r5, r5, r2
	eor	lr, lr, r3
	vmov	s4, r3
	vmov	r3, s25
	eor	lr, lr, r3
	ldr	r3, [r4, #12]
	eor	lr, lr, fp
	eors	r3, r3, r2
	eor	lr, lr, r3
	eor	r9, r1, r9
	eor	lr, lr, r9
	str	lr, [r4, #36]
	vmov	r6, s28
	ldr	lr, [r4, #48]
	eor	r10, ip, r10
	eor	lr, lr, r6
	eor	lr, lr, r8
	vmov	r6, s2
	eor	lr, lr, r10
	vmov	s15, ip
	eor	r8, r6, r3
	eor	ip, fp, r8
	eor	lr, lr, ip
	str	lr, [r4, #48]
	str	r3, [r4, #76]
	ldr	r3, [r4, #100]
	vmov	lr, s21
	eors	r7, r7, r3
	ldr	r3, [r4, #20]
	str	r7, [r4, #100]
	eor	r3, r3, lr
	vmov	lr, s5
	eor	r3, r3, lr
	eor	r3, r3, r8
	eors	r3, r3, r0
	eor	r3, r3, r9
	str	r3, [r4, #20]
	eors	r5, r5, r1
	vmov	r0, s19
	eors	r5, r5, r0
	eors	r5, r5, r7
	vmov	r0, s14
	eors	r5, r5, r0
	eor	r7, fp, r7
	str	r5, [r4, #12]
	eor	r3, r1, r7
	eor	r5, lr, r3
	eor	r3, r3, r10
	vmov	r2, s13
	ldr	r0, [r4, #24]
	vmov	r9, s20
	eors	r2, r2, r0
	vmov	r0, s22
	eors	r2, r2, r0
	vmov	r0, s8
	eors	r2, r2, r0
	eors	r2, r2, r5
	str	r2, [r4, #24]
	ldr	r2, [r4, #16]
	vmov	r10, s31
	eor	r2, r2, r9
	vmov	r9, s12
	eors	r2, r2, r0
	eor	r2, r2, r9
	eors	r2, r2, r3
	str	r2, [r4, #16]
	ldr	r2, [r4, #60]
	str	fp, [r4, #84]
	eor	r2, r2, r10
	vmov	r10, s4
	vmov	s4, r5
	eors	r2, r2, r3
	eor	r10, r10, r8
	eor	r2, r2, r10
	str	r2, [r4, #60]
	ldr	r2, [r4, #0]
	vmov	r5, s16
	eors	r2, r2, r5
	eors	r2, r2, r0
	eor	r2, r2, ip
	vmov	r0, s7
	str	r2, [r4, #0]
	str	r0, [r4, #96]
	ldr	r0, [r4, #52]
	eor	r6, r6, r9
	eors	r1, r1, r0
	vmov	r0, s29
	eors	r1, r1, r0
	vmov	r0, s15
	eors	r1, r1, r0
	eors	r1, r1, r6
	str	r1, [r4, #52]
	vmov	r2, s17
	vmov	r0, s6
	vmov	r1, s1
	eors	r1, r1, r0
	eors	r1, r1, r2
	eors	r1, r1, r7
	vmov	r2, s11
	eors	r1, r1, r2
	eor	r1, r1, r10
	str	r1, [r4, #4]
	vmov	r1, s10
	eors	r1, r1, r0
	ldr	r0, [r4, #40]
	str	lr, [r4, #64]
	eors	r1, r1, r0
	vmov	r0, s26
	eors	r1, r1, r0
	eor	r1, r1, r8
	eors	r1, r1, r3
	str	r1, [r4, #40]
	vmov	r1, s27
	ldr	r0, [r4, #44]
	eors	r0, r0, r1
	vmov	r1, s9
	eors	r0, r0, r1
	vmov	r1, s4
	eors	r0, r0, r1
	eors	r0, r0, r6
	str	r0, [r4, #44]
	add	r4, r4, #128
	ldr	r0, [r4, #100]
	ldr	r5, [r4, #104]
	ldr	r1, [r4, #36]
	ldr	r3, [r4, #40]
	eor	r2, r1, r0
	eor	r6, r3, r5
	ldr	r9, [r4, #64]
	ldr	r8, [r4, #68]
	eor	r7, r2, r6
	ldr	fp, [r4, #0]
	uxth	r10, r9
	uxth	ip, fp
	eor	ip, ip, r10
	eor	r9, r9, fp
	ldr	r10, [r4, #84]
	ldr	lr, [r4, #20]
	vmov	s0, r5
	eor	r3, lr, r10
	eor	ip, ip, r8
	eor	ip, ip, r3
	vmov	s1, r0
	ldr	r0, [r4, #112]
	ldr	r5, [r4, #48]
	vmov	s9, r6
	eor	r1, r5, r0
	eor	r5, r9, r1
	eor	ip, ip, r7
	vmov	s2, r7
	ldr	r7, [r4, #28]
	vmov	s4, r5
	vmov	s3, r0
	ldr	fp, [r4, #92]
	vmov	s6, r10
	eor	r0, r7, fp
	eor	lr, r0, r5
	ldr	r5, [r4, #116]
	vmov	s5, r0
	ldr	r0, [r4, #52]
	eor	ip, ip, lr
	eor	r10, r0, r5
	vmov	s7, r5
	uxth	r5, r8
	ldr	r0, [r4, #4]
	vmov	s8, lr
	uxth	lr, r0
	eor	r5, r5, r10
	eor	lr, lr, r5
	ldr	r5, [r4, #108]
	eor	r0, r0, r8
	ldr	r6, [r4, #44]
	vmov	s10, r9
	eor	r9, r6, r5
	eor	lr, r9, lr
	eor	ip, ip, lr
	str	r1, [r4, #112]
	str	ip, [r4, #4]
	ldr	ip, [r4, #76]
	ldr	r6, [r4, #12]
	vmov	s11, r5
	eor	r5, r6, ip
	ldr	r6, [r4, #32]
	vmov	s12, ip
	eor	ip, r3, r5
	vmov	s18, r5
	vmov	s13, ip
	eor	r8, ip, r0
	vmov	s22, r0
	ldr	ip, [r4, #96]
	vmov	s14, r3
	eor	r3, r6, ip
	eor	ip, r3, r8
	vmov	s15, r6
	eor	r6, r2, ip
	vmov	s16, ip
	ldr	ip, [r4, #24]
	vmov	s17, lr
	eor	lr, ip, r10
	vmov	s23, r2
	vmov	r2, s9
	uxth	r5, r7
	uxth	fp, fp
	eor	r5, r5, fp
	eor	lr, lr, r6
	vmov	fp, s10
	eor	lr, lr, r5
	vmov	s19, r5
	str	lr, [r4, #24]
	vmov	s20, r6
	str	fp, [r4, #64]
	ldr	r6, [r4, #88]
	ldr	lr, [r4, #56]
	ldr	r0, [r4, #60]
	ldr	r5, [r4, #120]
	eor	fp, ip, r6
	eor	r7, lr, r5
	vmov	s21, ip
	uxth	ip, lr
	uxth	r5, r5
	eor	ip, ip, r5
	ldr	r5, [r4, #124]
	uxth	lr, r0
	eor	ip, ip, r5
	eor	ip, ip, fp
	eors	r0, r0, r5
	uxth	r6, r5
	eor	lr, lr, r2
	eor	r6, r6, lr
	eor	ip, ip, r7
	vmov	lr, s8
	eor	r8, r8, lr
	eor	ip, ip, r6
	eor	ip, ip, r8
	str	ip, [r4, #60]
	str	r2, [r4, #104]
	eor	r2, r3, fp
	eor	r5, r7, r2
	vmov	s9, r2
	vmov	r2, s6
	vmov	s24, fp
	uxth	fp, r2
	ldr	lr, [r4, #16]
	ldr	ip, [r4, #80]
	vmov	s8, r8
	eor	r8, lr, ip
	str	r8, [r4, #80]
	str	r0, [r4, #124]
	vmov	s25, r5
	eor	fp, fp, r5
	ldr	r5, [r4, #20]
	eor	r1, r1, r9
	uxth	r5, r5
	eor	r5, r5, fp
	vmov	s26, r9
	ldr	r9, [r4, #8]
	vmov	s27, r3
	ldr	fp, [r4, #72]
	vmov	s28, r9
	eor	r3, r9, fp
	eor	fp, r3, r8
	eor	r9, r10, fp
	eor	r1, r9, r1
	vmov	s29, r9
	uxth	r9, lr
	uxth	ip, ip
	eor	r9, r9, ip
	eor	r9, r9, r2
	eor	r9, r9, r1
	vmov	r2, s23
	str	r2, [r4, #100]
	eor	r9, r9, r5
	str	r9, [r4, #20]
	vmov	r9, s5
	vmov	r2, s22
	eor	lr, lr, r3
	vmov	s6, r0
	eor	ip, r9, r0
	ldr	r0, [r4, #56]
	str	r7, [r4, #120]
	eors	r0, r0, r2
	eor	r0, r0, ip
	eors	r0, r0, r1
	eors	r0, r0, r6
	str	r0, [r4, #56]
	ldr	r1, [r4, #96]
	vmov	r0, s27
	vmov	s30, r1
	ldr	r1, [r4, #88]
	vmov	r6, s24
	vmov	s31, r1
	str	r9, [r4, #92]
	vmov	r1, s3
	eor	r9, r1, r9
	eor	r9, r9, r7
	eor	r9, r9, fp
	ldr	r1, [r4, #52]
	vmov	s5, r7
	str	r0, [r4, #96]
	str	r6, [r4, #88]
	eor	fp, fp, ip
	uxth	r1, r1
	vmov	r7, s10
	eors	r1, r1, r7
	vmov	r7, s7
	uxth	r0, r7
	eors	r0, r0, r1
	eor	r9, r9, r0
	vmov	r1, s20
	eor	r9, r9, r1
	ldr	r1, [r4, #48]
	str	r9, [r4, #48]
	vmov	r9, s18
	str	r9, [r4, #76]
	vmov	s18, r0
	ldr	r9, [r4, #0]
	vmov	s20, r1
	eor	r9, r9, r8
	vmov	r7, s1
	str	r2, [r4, #68]
	eor	r9, r9, r2
	vmov	r2, s9
	vmov	r0, s17
	eor	r9, r9, r2
	eor	r9, r9, r0
	str	r9, [r4, #0]
	vmov	r9, s2
	vmov	r0, s15
	eor	r2, r0, r9
	ldr	r0, [r4, #36]
	eor	lr, lr, r10
	eor	lr, lr, r9
	str	r10, [r4, #116]
	ldr	r10, [r4, #40]
	uxth	r0, r0
	uxth	r1, r7
	eors	r0, r0, r1
	vmov	r1, s14
	eors	r2, r2, r0
	eor	r6, r6, fp
	eors	r2, r2, r6
	str	r2, [r4, #32]
	vmov	r2, s13
	eor	ip, r2, ip
	eor	lr, lr, ip
	eor	lr, lr, r5
	ldr	r5, [r4, #12]
	vmov	s2, r0
	str	r1, [r4, #84]
	vmov	r9, s12
	str	lr, [r4, #16]
	uxth	r5, r5
	uxth	lr, r9
	eor	r5, r5, lr
	vmov	lr, s28
	vmov	r0, s27
	eor	r0, lr, r0
	eor	r0, r0, r8
	ldr	r8, [r4, #72]
	eors	r0, r0, r5
	eor	r0, r0, ip
	str	r0, [r4, #8]
	vmov	r0, s26
	str	r0, [r4, #108]
	uxth	lr, lr
	uxth	r8, r8
	eor	lr, lr, r8
	eor	lr, lr, r9
	vmov	r8, s5
	eor	lr, lr, r8
	vmov	r8, s23
	eor	lr, lr, r8
	eor	lr, lr, r5
	eor	lr, lr, r6
	vmov	r5, s3
	vmov	r6, s20
	str	lr, [r4, #12]
	uxth	r6, r6
	uxth	r5, r5
	eors	r6, r6, r5
	vmov	r5, s7
	eors	r6, r6, r5
	vmov	r5, s9
	eors	r6, r6, r5
	eor	r6, r6, fp
	vmov	r9, s18
	eor	r6, r6, r9
	str	r6, [r4, #52]
	vmov	r6, s0
	uxth	r9, r6
	uxth	r10, r10
	eor	r10, r10, r9
	vmov	r9, s11
	eor	r10, r10, r9
	eor	r10, r10, r1
	vmov	r1, s6
	eors	r6, r6, r3
	str	r3, [r4, #72]
	eor	r10, r10, r1
	vmov	fp, s10
	eor	r10, r10, fp
	eor	r10, r10, r5
	ldr	fp, [r4, #44]
	vmov	r5, s29
	eor	r10, r10, r5
	uxth	r9, r9
	uxth	fp, fp
	eor	fp, fp, r9
	vmov	r9, s30
	eor	r10, r10, fp
	str	r10, [r4, #44]
	vmov	r10, s15
	uxth	r10, r10
	uxth	r9, r9
	eor	r10, r10, r9
	eor	r10, r10, r7
	eor	r10, r10, r1
	eor	r10, r10, r2
	eor	r10, r10, r0
	vmov	r0, s25
	eor	r6, r6, r8
	eors	r6, r6, r0
	eor	r10, r10, r0
	vmov	r1, s2
	eor	r10, r10, r1
	vmov	r1, s21
	str	r10, [r4, #36]
	vmov	r0, s8
	eor	r6, r6, fp
	eors	r6, r6, r0
	vmov	r0, s31
	uxth	r0, r0
	uxth	r1, r1
	eors	r1, r1, r0
	ldr	r0, [r4, #28]
	str	r6, [r4, #40]
	eors	r1, r1, r0
	vmov	r0, s4
	eors	r1, r1, r0
	eors	r1, r1, r5
	vmov	r0, s16
	eors	r1, r1, r0
	vmov	r0, s19
	eors	r1, r1, r0
	str	r1, [r4, #28]
	add	r4, r4, #128
	ldr	r0, [r4, #44]
	ldr	r1, [r4, #48]
	ldr	r2, [r4, #52]
	ldr	r3, [r4, #56]
	ldr	r5, [r4, #60]
	ldr	r6, [r4, #64]
	ldr	r7, [r4, #68]
	ldr	r8, [r4, #72]
	ldr	r9, [r4, #76]
	ldr	r10, [r4, #80]
	ldr	fp, [r4, #84]
	ldr	ip, [r4, #88]
	ldr	lr, [r4, #92]
	vmov	s0, r9
	vmov	s1, r0
	ldr	r9, [r4, #96]
	ldr	r0, [r4, #100]
	vmov	s3, r9
	vmov	s4, lr
	vmov	s2, r7
	vmov	s5, ip
	ldr	lr, [r4, #112]
	ldr	ip, [r4, #116]
	vmov	s7, r10
	vmov	s6, ip
	ldr	ip, [r4, #120]
	ldr	r10, [r4, #124]
	ldr	r9, [r4, #108]
	vmov	s8, r10
	eor	r10, r1, lr
	vmov	s10, lr
	ldr	lr, [r4, #28]
	ldr	r1, [r4, #24]
	vmov	s13, lr
	vmov	s11, r1
	ldr	r1, [r4, #32]
	ldr	lr, [r4, #40]
	vmov	s12, r1
	vmov	s14, lr
	uxth	lr, fp
	vmov	s19, lr
	ldr	r7, [r4, #104]
	vmov	s15, r3
	uxth	r3, r7
	vmov	s17, r3
	ldr	r3, [r4, #12]
	str	r10, [r4, #112]
	vmov	s9, r10
	ldr	r10, [r4, #20]
	ldr	r1, [r4, #36]
	eor	r7, r10, fp
	vmov	s18, fp
	str	r7, [r4, #84]
	vmov	s16, r7
	ldr	r7, [r4, #8]
	ldr	fp, [r4, #16]
	vmov	s20, ip
	uxth	lr, ip
	uxth	ip, r5
	vmov	s21, ip
	eor	ip, r1, r0
	uxth	r1, r6
	vmov	s22, r1
	uxth	r1, r9
	uxth	r9, r7
	uxth	r6, r8
	eor	r9, r9, r6
	eor	r9, r9, r3
	vmov	s23, r9
	vmov	s25, r3
	str	ip, [r4, #100]
	uxth	r6, fp
	uxth	r9, r2
	vmov	r3, s8
	vmov	s8, r9
	vmov	r7, s19
	uxth	r10, r10
	eor	r10, r10, r7
	vmov	s19, r10
	ldr	r7, [r4, #4]
	vmov	r10, s15
	vmov	s24, r8
	uxth	r8, r10
	eor	r8, r8, lr
	eor	r8, r8, r5
	eors	r5, r5, r3
	vmov	lr, s7
	uxth	r10, lr
	eor	lr, fp, lr
	eor	r6, r6, r10
	vmov	r10, s18
	eor	r6, r6, r10
	vmov	s27, r8
	vmov	r8, s4
	vmov	r10, s5
	vmov	s18, r6
	uxth	r6, r10
	str	r5, [r4, #124]
	uxth	r3, r3
	vmov	r9, s21
	eor	r9, r9, r3
	vmov	r3, s6
	eors	r2, r2, r3
	vmov	s21, r9
	uxth	r9, r3
	vmov	s26, r9
	vmov	s28, r1
	vmov	r9, s13
	eor	r1, r9, r8
	str	r1, [r4, #92]
	str	lr, [r4, #80]
	vmov	fp, s3
	vmov	s7, r1
	uxth	r1, fp
	vmov	s29, r2
	str	r2, [r4, #116]
	vmov	r2, s12
	vmov	s30, lr
	uxth	lr, r2
	eor	lr, lr, r1
	eor	fp, r2, fp
	eor	lr, lr, r0
	uxth	r0, r0
	eor	lr, lr, fp
	vmov	r1, s2
	vmov	s31, r0
	vmov	r2, s11
	vmov	s3, lr
	uxth	lr, r2
	eor	r2, r2, r10
	eor	lr, lr, r6
	eor	lr, lr, r8
	uxth	r6, r7
	uxth	r0, r1
	eors	r7, r7, r1
	eors	r6, r6, r0
	vmov	r10, s17
	vmov	r1, s27
	str	fp, [r4, #96]
	uxth	r8, r8
	uxth	r9, r9
	eor	r9, r9, r8
	vmov	r0, s10
	uxth	r8, r0
	ldr	r0, [r4, #48]
	str	r2, [r4, #88]
	uxth	r0, r0
	eor	r0, r0, r8
	eors	r0, r0, r3
	vmov	r3, s14
	uxth	r8, r3
	eor	r8, r8, r10
	vmov	r10, s1
	eor	r8, r8, r10
	vmov	s6, r0
	eor	r8, r8, r2
	vmov	r3, s16
	eor	r8, r8, r3
	eor	r8, r8, r5
	vmov	s11, r2
	eor	r8, r8, ip
	vmov	s4, ip
	uxth	ip, r10
	vmov	r10, s28
	eor	ip, ip, r10
	ldr	r10, [r4, #0]
	str	r7, [r4, #68]
	eors	r1, r1, r7
	vmov	r0, s9
	eors	r1, r1, r0
	vmov	r2, s21
	eors	r1, r1, r2
	vmov	s13, r1
	vmov	r1, s30
	eor	r2, r1, fp
	vmov	s17, fp
	vmov	fp, s26
	eor	fp, fp, r2
	vmov	r1, s8
	eor	r1, r1, fp
	vmov	s8, r1
	vmov	fp, s25
	vmov	r1, s0
	vmov	s26, r6
	eor	r6, fp, r1
	eor	lr, lr, r6
	eor	lr, lr, r0
	eors	r3, r3, r6
	str	r6, [r4, #76]
	vmov	r0, s3
	eors	r0, r0, r3
	vmov	s0, r3
	uxth	r1, r1
	uxth	fp, fp
	eor	fp, fp, r1
	ldr	r1, [r4, #64]
	eor	r6, r10, r6
	eor	r1, r10, r1
	vmov	r3, s24
	vmov	s3, r0
	eor	r0, r3, r5
	eors	r0, r0, r2
	vmov	s16, r0
	vmov	r0, s29
	eors	r2, r2, r0
	eor	r8, r8, r2
	ldr	r0, [r4, #8]
	eor	r8, r8, ip
	eors	r0, r0, r3
	eor	r3, r7, r2
	eors	r6, r6, r3
	eor	r3, r3, r9
	vmov	r9, s26
	eor	r6, r6, r9
	vmov	s24, r2
	str	r0, [r4, #72]
	eor	lr, lr, r3
	str	r1, [r4, #64]
	vmov	r9, s15
	vmov	r2, s20
	eor	r9, r9, r2
	vmov	r2, s18
	eor	r2, r2, r9
	vmov	s15, r2
	vmov	r2, s10
	vmov	s10, fp
	vmov	s18, r3
	vmov	fp, s11
	str	r9, [r4, #120]
	eor	r2, r2, r9
	vmov	r3, s23
	eor	r9, fp, r9
	eor	r3, r3, r9
	vmov	s23, r3
	vmov	r3, s3
	eor	r3, r3, r9
	vmov	s3, r3
	vmov	r3, s6
	eor	r3, r3, r9
	vmov	s6, r3
	eor	r3, r0, r1
	eor	lr, lr, r3
	eor	r8, r8, r3
	str	lr, [r4, #28]
	str	r8, [r4, #44]
	vmov	r3, s1
	ldr	r8, [r4, #108]
	uxth	r10, r10
	eor	r3, r3, r8
	eor	fp, fp, r3
	eor	r6, r6, fp
	str	r6, [r4, #0]
	vmov	r6, s22
	eor	r10, r10, r6
	vmov	r6, s2
	eor	r10, r10, r6
	eor	r6, r7, r5
	vmov	r8, s14
	eor	r7, r8, r7
	vmov	s1, r10
	eor	r7, r7, r9
	eor	r7, r7, ip
	vmov	ip, s23
	vmov	r10, s0
	vmov	s0, r7
	str	r3, [r4, #108]
	vmov	lr, s7
	vmov	s2, r9
	eor	r9, lr, r10
	vmov	r8, s4
	eor	r9, r1, r9
	eor	lr, r0, lr
	eors	r2, r2, r6
	vmov	r7, s5
	eor	r10, r8, r10
	vmov	s5, r2
	eor	ip, ip, r6
	vmov	r2, s18
	eor	r7, r7, r10
	eors	r7, r7, r2
	vmov	r2, s16
	str	r7, [r4, #24]
	eor	r2, r2, r9
	vmov	r7, s10
	eors	r2, r2, r7
	str	r2, [r4, #8]
	vmov	r2, s30
	eor	r2, r2, lr
	vmov	s4, r9
	vmov	r9, s20
	eor	r9, r9, r2
	eor	r8, r8, r2
	eor	r9, r9, r6
	ldr	r2, [r4, #16]
	eor	ip, ip, r8
	eor	ip, ip, r7
	eors	r2, r2, r0
	vmov	r0, s17
	eors	r2, r2, r0
	vmov	r0, s15
	eor	r0, r0, lr
	eors	r2, r2, r5
	eors	r0, r0, r3
	eor	r1, r1, lr
	eor	r2, r2, r10
	vmov	r6, s6
	eor	r10, r10, r1
	eors	r6, r6, r1
	vmov	r1, s12
	eor	r1, r1, r8
	vmov	r8, s9
	vmov	r7, s5
	eor	r0, r0, r8
	str	ip, [r4, #12]
	eor	r7, r7, r10
	eor	r8, r8, r10
	vmov	r10, s24
	eor	r0, r0, r10
	vmov	r10, s8
	eor	r7, r7, r10
	eor	r6, r6, r10
	str	r7, [r4, #48]
	str	r6, [r4, #52]
	vmov	r6, s19
	eors	r0, r0, r6
	str	r0, [r4, #20]
	vmov	r0, s0
	eor	r0, r0, r8
	str	r0, [r4, #40]
	eor	r1, r1, fp
	vmov	r0, s14
	ldr	r7, [r4, #104]
	vmov	r10, s2
	eors	r0, r0, r7
	vmov	r7, s29
	eors	r7, r7, r0
	eor	r10, r10, r7
	eors	r3, r3, r7
	vmov	r7, s1
	eors	r7, r7, r3
	eor	r9, r9, r3
	vmov	r3, s21
	eor	r9, r9, r3
	eor	r2, r2, r10
	eors	r2, r2, r6
	str	r2, [r4, #16]
	ldr	r2, [r4, #36]
	str	r0, [r4, #104]
	uxth	r2, r2
	eors	r2, r2, r5
	eors	r0, r0, r2
	vmov	r2, s31
	eors	r2, r2, r0
	eors	r1, r1, r2
	vmov	r0, s3
	eors	r0, r0, r2
	eor	r7, r7, r8
	vmov	r3, s26
	eors	r7, r7, r3
	vmov	r3, s13
	str	r7, [r4, #4]
	str	r9, [r4, #56]
	eor	r3, r3, r10
	vmov	r7, s4
	eors	r3, r3, r7
	str	r3, [r4, #60]
	str	r1, [r4, #32]
	str	r0, [r4, #36]
	add	r4, r4, #128
	ldr	r0, [r4, #8]
	ldr	r1, [r4, #72]
	ldr	r5, [r4, #112]
	ldr	r8, [r4, #116]
	eor	r2, r0, r1
	ldr	r9, [r4, #52]
	ldr	r3, [r4, #48]
	eor	r10, r9, r8
	eor	r6, r3, r5
	eor	r7, r2, r6
	ldr	ip, [r4, #16]
	eor	fp, r10, r7
	ldr	r1, [r4, #80]
	vmov	s0, r9
	uxth	r3, r1
	eor	r1, ip, r1
	uxth	lr, ip
	eor	lr, lr, r3
	ldr	r3, [r4, #20]
	ldr	r8, [r4, #32]
	vmov	s4, r6
	vmov	s5, r7
	ldr	r7, [r4, #56]
	ldr	r9, [r4, #96]
	vmov	s1, r5
	eor	r5, r8, r9
	eor	lr, lr, r3
	vmov	s2, r8
	ldr	r9, [r4, #108]
	eor	lr, lr, r5
	vmov	s3, r0
	ldr	r8, [r4, #44]
	ldr	r6, [r4, #120]
	eor	r0, r8, r9
	eor	lr, lr, r0
	vmov	s6, r0
	eor	r0, r7, r6
	vmov	s7, r7
	ldr	r6, [r4, #84]
	vmov	s8, r0
	uxth	r7, r6
	eors	r7, r7, r0
	uxth	r0, r3
	eors	r0, r0, r7
	eors	r3, r3, r6
	eor	lr, lr, r0
	eor	lr, lr, fp
	str	lr, [r4, #20]
	ldr	r7, [r4, #124]
	vmov	s11, r0
	ldr	r6, [r4, #104]
	str	r1, [r4, #80]
	ldr	r0, [r4, #0]
	ldr	lr, [r4, #60]
	ldr	ip, [r4, #64]
	vmov	s9, fp
	eor	fp, lr, r7
	eor	lr, r2, fp
	vmov	s10, r7
	eor	r7, r1, lr
	vmov	s12, lr
	eor	lr, r0, ip
	eor	ip, lr, r7
	vmov	s14, lr
	vmov	s13, r7
	ldr	r7, [r4, #36]
	ldr	lr, [r4, #100]
	vmov	s15, r1
	eor	r1, r7, lr
	eor	lr, r1, ip
	vmov	s16, ip
	vmov	s17, r7
	uxth	ip, r6
	ldr	r7, [r4, #40]
	vmov	s18, r6
	uxth	r6, r7
	eor	r6, r6, ip
	eor	r6, r6, r9
	eor	r6, r6, r10
	ldr	ip, [r4, #88]
	ldr	r7, [r4, #24]
	vmov	s19, r2
	eor	r2, r7, ip
	eors	r6, r6, r2
	eors	r6, r6, r3
	uxth	r9, r9
	uxth	r8, r8
	eor	r8, r8, r9
	eor	r6, r6, lr
	eor	r6, r6, r8
	str	r6, [r4, #44]
	ldr	r6, [r4, #76]
	ldr	r9, [r4, #12]
	vmov	s20, r8
	eor	r8, r9, r6
	vmov	s21, lr
	eor	lr, r5, r8
	vmov	s22, r5
	vmov	s23, r6
	vmov	s26, r8
	ldr	r8, [r4, #92]
	ldr	r9, [r4, #68]
	eor	r5, r10, lr
	ldr	r6, [r4, #4]
	vmov	s24, lr
	eor	lr, r6, r9
	vmov	s25, r10
	uxth	ip, r8
	eor	r10, lr, r5
	eor	ip, ip, r10
	ldr	r10, [r4, #28]
	str	r3, [r4, #84]
	uxth	r8, r10
	eor	r8, r8, ip
	eor	ip, r7, r1
	eor	ip, ip, r8
	str	ip, [r4, #24]
	str	lr, [r4, #68]
	vmov	ip, s19
	str	fp, [r4, #124]
	vmov	s27, fp
	eor	fp, r0, ip
	vmov	ip, s15
	eor	fp, fp, ip
	eor	fp, fp, r5
	uxth	r9, r9
	uxth	ip, r6
	eor	ip, ip, r9
	vmov	r9, s6
	vmov	s28, lr
	eor	lr, r2, r9
	eor	fp, fp, ip
	eor	fp, fp, lr
	str	fp, [r4, #0]
	vmov	s29, lr
	vmov	lr, s12
	ldr	fp, [r4, #16]
	vmov	s12, r2
	eor	fp, fp, lr
	eor	fp, fp, r1
	ldr	lr, [r4, #40]
	vmov	r2, s18
	eor	lr, lr, r2
	eor	fp, fp, lr
	vmov	r2, s11
	eor	fp, fp, r5
	eor	fp, fp, r2
	ldr	r2, [r4, #64]
	vmov	s11, r5
	str	fp, [r4, #16]
	uxth	r0, r0
	uxth	r2, r2
	eors	r0, r0, r2
	eors	r0, r0, r6
	eor	r6, r9, lr
	ldr	r2, [r4, #92]
	eor	fp, r3, r6
	eor	r2, r10, r2
	eors	r0, r0, r2
	eors	r0, r0, r1
	eor	r0, r0, fp
	eor	r0, r0, ip
	vmov	ip, s9
	eor	r0, r0, ip
	str	r0, [r4, #4]
	ldr	r9, [r4, #88]
	vmov	ip, s5
	vmov	r0, s14
	eor	ip, r0, ip
	uxth	r9, r9
	uxth	r7, r7
	eor	r7, r7, r9
	eor	r7, r7, r10
	eor	r7, r7, ip
	eor	r7, r7, r8
	vmov	r8, s12
	str	r7, [r4, #28]
	ldr	r7, [r4, #100]
	str	r1, [r4, #100]
	vmov	s5, r7
	vmov	r1, s26
	vmov	r9, s4
	vmov	s9, ip
	ldr	ip, [r4, #120]
	vmov	r10, s8
	str	r8, [r4, #88]
	str	r9, [r4, #112]
	str	r1, [r4, #76]
	eor	r8, r8, r10
	str	r10, [r4, #120]
	ldr	r10, [r4, #60]
	vmov	r7, s7
	vmov	s30, fp
	uxth	fp, r7
	uxth	ip, ip
	eor	fp, fp, ip
	vmov	ip, s10
	eor	fp, fp, ip
	vmov	r5, s25
	eor	fp, fp, r5
	eor	fp, fp, r0
	vmov	r0, s28
	eors	r0, r0, r2
	eors	r3, r3, r0
	eor	fp, fp, lr
	eor	fp, fp, r3
	eor	r1, r1, r8
	vmov	s10, r8
	uxth	r10, r10
	uxth	ip, ip
	eor	r10, r10, ip
	eor	fp, fp, r1
	eor	fp, fp, r10
	ldr	ip, [r4, #72]
	str	fp, [r4, #60]
	vmov	s8, ip
	vmov	fp, s19
	str	fp, [r4, #72]
	vmov	fp, s24
	eor	fp, fp, r3
	vmov	ip, s3
	vmov	r8, s27
	vmov	s12, lr
	eor	lr, ip, r8
	vmov	ip, s15
	eor	lr, lr, ip
	vmov	ip, s23
	uxth	r5, ip
	ldr	ip, [r4, #12]
	eor	r7, r7, r9
	uxth	ip, ip
	eor	ip, ip, r5
	eor	lr, lr, ip
	vmov	r5, s13
	eor	lr, lr, fp
	str	lr, [r4, #8]
	eors	r7, r7, r5
	eors	r7, r7, r0
	eors	r7, r7, r6
	eor	r7, r7, r10
	str	r7, [r4, #56]
	ldr	r10, [r4, #116]
	str	r2, [r4, #92]
	vmov	r7, s11
	vmov	r6, s1
	eors	r7, r7, r6
	eors	r7, r7, r3
	vmov	r3, s21
	eors	r7, r7, r3
	ldr	r3, [r4, #96]
	uxth	r10, r10
	vmov	lr, s0
	vmov	s7, fp
	uxth	fp, lr
	eor	fp, fp, r10
	ldr	r10, [r4, #48]
	eor	r7, r7, fp
	str	r7, [r4, #48]
	vmov	r7, s2
	vmov	s15, ip
	uxth	ip, r7
	uxth	r3, r3
	eor	ip, ip, r3
	vmov	r3, s17
	eor	ip, ip, r3
	eor	ip, ip, r8
	vmov	r8, s30
	eor	ip, ip, r8
	eor	ip, ip, r1
	vmov	r1, s5
	eors	r7, r7, r2
	uxth	r3, r3
	uxth	r1, r1
	eors	r3, r3, r1
	vmov	r1, s25
	str	r1, [r4, #116]
	eor	ip, ip, r3
	vmov	r1, s6
	str	r1, [r4, #108]
	vmov	r1, s12
	str	r1, [r4, #104]
	vmov	r1, s22
	eors	r7, r7, r5
	eors	r7, r7, r3
	vmov	r3, s3
	str	ip, [r4, #36]
	uxth	r6, r6
	uxth	r10, r10
	eor	r10, r10, r6
	eor	r10, r10, lr
	eor	r10, r10, r2
	eor	r10, r10, r1
	vmov	r2, s29
	eors	r7, r7, r2
	vmov	r2, s8
	str	r1, [r4, #96]
	eor	r10, r10, r9
	vmov	r6, s10
	eor	r10, r10, r6
	vmov	r8, s16
	eor	r10, r10, r8
	eor	r10, r10, fp
	str	r10, [r4, #52]
	str	r7, [r4, #32]
	uxth	r2, r2
	uxth	r3, r3
	eors	r3, r3, r2
	vmov	r2, s23
	eors	r3, r3, r2
	eors	r3, r3, r0
	eors	r3, r3, r6
	vmov	r0, s21
	eors	r3, r3, r0
	vmov	r0, s15
	eors	r3, r3, r0
	vmov	r0, s14
	str	r0, [r4, #64]
	vmov	r0, s18
	str	r3, [r4, #12]
	vmov	r1, s9
	eors	r0, r0, r6
	eors	r0, r0, r1
	vmov	r1, s7
	eors	r0, r0, r1
	vmov	r1, s20
	eors	r0, r0, r1
	str	r0, [r4, #40]
	add	r4, r4, #128
	ldr	r0, [r4, #8]
	ldr	r1, [r4, #12]
	ldr	r2, [r4, #16]
	ldr	r3, [r4, #20]
	ldr	r5, [r4, #24]
	ldr	r6, [r4, #28]
	ldr	r7, [r4, #32]
	ldr	r8, [r4, #36]
	ldr	r9, [r4, #40]
	ldr	r10, [r4, #44]
	ldr	fp, [r4, #48]
	ldr	ip, [r4, #52]
	ldr	lr, [r4, #56]
	vmov	s0, r6
	vmov	s1, r0
	ldr	r0, [r4, #64]
	vmov	s5, r8
	vmov	s2, r0
	ldr	r0, [r4, #68]
	vmov	s6, r9
	vmov	s3, r0
	ldr	r0, [r4, #72]
	vmov	s7, r5
	vmov	s4, r0
	ldr	r0, [r4, #76]
	ldr	r8, [r4, #80]
	ldr	r9, [r4, #84]
	ldr	r5, [r4, #88]
	vmov	s12, ip
	vmov	s8, r5
	ldr	r5, [r4, #92]
	vmov	s15, r10
	vmov	s9, r5
	ldr	r5, [r4, #96]
	ldr	ip, [r4, #108]
	vmov	s10, r5
	vmov	s13, ip
	ldr	r5, [r4, #100]
	ldr	ip, [r4, #112]
	vmov	s11, r5
	vmov	s14, ip
	ldr	r10, [r4, #120]
	vmov	s16, r0
	ldr	r0, [r4, #124]
	ldr	r6, [r4, #60]
	ldr	ip, [r4, #116]
	ldr	r5, [r4, #104]
	vmov	s17, r0
	uxth	r0, r5
	vmov	s18, r0
	uxth	r0, r7
	vmov	s19, r0
	uxth	r0, ip
	uxth	ip, fp
	eor	fp, lr, r10
	vmov	s22, r7
	uxth	r5, r10
	uxth	lr, lr
	eor	lr, lr, r5
	eor	r5, r2, r8
	vmov	s20, r10
	eor	lr, lr, r6
	str	fp, [r4, #120]
	uxth	r10, r2
	uxth	r8, r8
	eor	r10, r10, r8
	uxth	r8, r9
	vmov	s21, r8
	eor	r9, r3, r9
	eor	r10, r10, r3
	str	r5, [r4, #80]
	vmov	r7, s16
	vmov	s23, r0
	eor	r0, r1, r7
	uxth	r8, r1
	uxth	r7, r7
	eor	r8, r8, r7
	vmov	r3, s14
	uxth	r1, r3
	eor	ip, ip, r1
	vmov	r1, s12
	str	r0, [r4, #76]
	vmov	r7, s15
	vmov	s16, r8
	uxth	r8, r7
	str	r9, [r4, #84]
	vmov	r3, s13
	eor	ip, ip, r1
	eor	r1, r7, r3
	uxth	r3, r3
	eor	r8, r8, r3
	uxth	r3, r6
	vmov	s13, r8
	vmov	r8, s17
	eor	r6, r6, r8
	eor	r10, r10, r1
	uxth	r8, r8
	vmov	s17, r10
	vmov	r10, s7
	eors	r2, r2, r0
	eors	r2, r2, r6
	eor	r2, r2, fp
	vmov	s28, r2
	str	r1, [r4, #108]
	vmov	s24, r1
	str	r6, [r4, #124]
	vmov	s25, r3
	vmov	r1, s8
	eor	r3, r10, r1
	eor	fp, r3, fp
	eor	ip, ip, r3
	eor	lr, lr, fp
	vmov	s26, lr
	str	r3, [r4, #88]
	vmov	lr, s6
	vmov	s27, r8
	eor	ip, ip, r5
	uxth	r8, lr
	vmov	r2, s18
	eor	r8, r8, r2
	eor	r8, r8, r7
	eor	r2, r0, r9
	eors	r0, r0, r1
	uxth	r10, r10
	uxth	r1, r1
	eor	r10, r10, r1
	vmov	r1, s9
	eor	r10, r10, r1
	vmov	s8, r10
	vmov	r1, s23
	vmov	s7, r9
	vmov	r7, s11
	uxth	r9, r7
	vmov	s15, r0
	vmov	r10, s12
	uxth	r0, r10
	eors	r0, r0, r1
	vmov	s18, r0
	vmov	r1, s22
	vmov	r0, s10
	vmov	s23, r8
	eor	r8, r1, r0
	eor	ip, ip, r8
	vmov	s10, ip
	vmov	ip, s19
	uxth	r0, r0
	eor	ip, ip, r0
	vmov	r0, s5
	eor	ip, ip, r0
	eor	ip, ip, r6
	eor	ip, ip, r2
	eors	r1, r1, r3
	vmov	s22, r1
	str	r8, [r4, #96]
	eor	ip, ip, fp
	vmov	s19, fp
	uxth	fp, r0
	eor	fp, fp, r9
	eors	r0, r0, r7
	eor	ip, ip, fp
	str	ip, [r4, #36]
	eors	r6, r6, r5
	vmov	r1, s27
	str	r0, [r4, #100]
	vmov	r9, s14
	ldr	r7, [r4, #48]
	vmov	ip, s1
	eor	r7, r7, r9
	vmov	s5, fp
	uxth	fp, ip
	vmov	r9, s4
	uxth	ip, r9
	eor	fp, fp, ip
	ldr	ip, [r4, #12]
	str	r7, [r4, #112]
	eor	fp, fp, ip
	eor	ip, r9, r8
	eor	ip, ip, r6
	vmov	s11, ip
	ldr	ip, [r4, #104]
	vmov	s27, r6
	eor	ip, lr, ip
	vmov	lr, s28
	eor	lr, lr, ip
	vmov	s28, lr
	ldr	lr, [r4, #116]
	vmov	s12, fp
	eor	r10, r10, lr
	eor	r8, r8, r10
	vmov	fp, s23
	vmov	lr, s21
	eor	fp, fp, r10
	vmov	s21, fp
	str	ip, [r4, #104]
	vmov	r6, s25
	eor	r1, r1, ip
	eors	r6, r6, r1
	vmov	s25, r6
	ldr	r1, [r4, #0]
	ldr	r6, [r4, #4]
	eor	r5, r5, r8
	str	r10, [r4, #116]
	eor	lr, lr, r8
	vmov	s29, r8
	ldr	r8, [r4, #20]
	vmov	fp, s9
	vmov	s23, r3
	uxth	r8, r8
	eor	r8, r8, lr
	vmov	lr, s0
	uxth	r3, fp
	eor	fp, lr, fp
	vmov	s9, r8
	vmov	r8, s3
	uxth	r9, r8
	vmov	s30, r9
	uxth	lr, lr
	eor	r8, r6, r8
	eor	lr, lr, r3
	vmov	r3, s15
	eor	r3, r3, r8
	eors	r3, r3, r0
	eors	r3, r3, r5
	eor	r3, r3, lr
	str	r3, [r4, #24]
	vmov	s0, r5
	str	fp, [r4, #92]
	vmov	s31, ip
	vmov	r9, s2
	uxth	ip, r9
	vmov	r9, s20
	uxth	r3, r1
	eor	r3, r3, ip
	eors	r3, r3, r6
	eor	r3, r3, fp
	eor	r3, r3, r10
	eors	r3, r3, r2
	eors	r3, r3, r7
	str	r8, [r4, #68]
	eor	r9, r9, r8
	vmov	r5, s24
	eor	r9, r9, r5
	eors	r3, r3, r0
	vmov	r10, s31
	eor	r3, r3, r10
	vmov	r10, s1
	vmov	ip, s4
	eor	r10, r10, ip
	vmov	ip, s8
	vmov	s1, lr
	eor	ip, ip, r10
	vmov	lr, s29
	eor	ip, ip, lr
	vmov	lr, s23
	eor	lr, r10, lr
	str	r10, [r4, #72]
	vmov	s3, lr
	eor	ip, ip, r7
	eor	r10, r10, fp
	vmov	lr, s30
	uxth	r6, r6
	eor	r6, r6, lr
	eors	r5, r5, r6
	eors	r3, r3, r5
	str	r3, [r4, #4]
	vmov	r3, s2
	eors	r3, r3, r1
	vmov	r6, s10
	vmov	lr, s12
	eor	lr, lr, r3
	eor	lr, lr, r0
	vmov	s2, r5
	vmov	r5, s19
	eors	r2, r2, r3
	eor	r8, r8, r2
	eor	r7, r10, r7
	eors	r6, r6, r3
	eors	r6, r6, r7
	str	r3, [r4, #64]
	eor	r0, r10, r0
	vmov	r1, s28
	eors	r7, r7, r5
	eor	lr, lr, r5
	vmov	r5, s18
	eors	r6, r6, r5
	str	r6, [r4, #52]
	vmov	r6, s17
	vmov	r5, s9
	eors	r6, r6, r7
	eors	r6, r6, r5
	eors	r1, r1, r0
	eors	r1, r1, r5
	str	r6, [r4, #20]
	str	r1, [r4, #16]
	vmov	r1, s27
	eor	r10, r10, r1
	vmov	r5, s21
	eors	r5, r5, r3
	vmov	r3, s7
	eors	r5, r5, r3
	vmov	r2, s22
	eors	r5, r5, r1
	vmov	r1, s14
	eor	r9, r9, r10
	eor	r1, r1, r8
	eor	fp, fp, r8
	eor	r2, r2, r10
	vmov	r3, s5
	eors	r2, r2, r3
	str	r2, [r4, #32]
	vmov	r3, s11
	vmov	r2, s26
	eor	lr, lr, r10
	vmov	r6, s16
	eor	r3, r3, fp
	eor	lr, lr, r6
	eors	r3, r3, r6
	str	r3, [r4, #8]
	vmov	r3, s25
	eor	r2, r2, fp
	eor	r9, r9, r3
	eors	r2, r2, r3
	str	r2, [r4, #60]
	vmov	r3, s6
	eor	r3, r3, r8
	str	lr, [r4, #12]
	str	r9, [r4, #56]
	eor	ip, ip, r8
	vmov	r2, s1
	eor	ip, ip, r2
	vmov	r2, s3
	str	ip, [r4, #28]
	eors	r5, r5, r2
	vmov	r6, s13
	eors	r3, r3, r7
	eors	r5, r5, r6
	eors	r3, r3, r6
	str	r3, [r4, #40]
	vmov	r3, s0
	eors	r1, r1, r3
	eors	r1, r1, r0
	vmov	r0, s18
	eors	r1, r1, r0
	str	r1, [r4, #48]
	ldr	r0, [r4, #0]
	str	r5, [r4, #44]
	eors	r0, r0, r3
	eors	r0, r0, r2
	vmov	r1, s2
	eors	r0, r0, r1
	str	r0, [r4, #0]
	add	r4, r4, #128
	ldr	r6, [r4, #80]
	ldr	r7, [r4, #84]
	ldr	r8, [r4, #88]
	ldr	r9, [r4, #92]
	ldr	r10, [r4, #96]
	ldr	r5, [r4, #16]
	ldr	r0, [r4, #0]
	ldr	r1, [r4, #4]
	ldr	r2, [r4, #8]
	ldr	r3, [r4, #12]
	eor	ip, r5, r6
	uxth	fp, r6
	vmov	s2, fp
	ldr	lr, [r4, #120]
	vmov	s0, r8
	vmov	s1, r6
	ldr	r5, [r4, #52]
	ldr	fp, [r4, #48]
	vmov	s3, r0
	uxth	r0, r5
	vmov	s4, r5
	ldr	r5, [r4, #20]
	vmov	s7, r9
	vmov	s6, r0
	vmov	s5, r10
	uxth	r10, r7
	vmov	s9, fp
	vmov	s10, lr
	ldr	lr, [r4, #112]
	vmov	s14, r5
	vmov	s11, lr
	ldr	lr, [r4, #116]
	ldr	r5, [r4, #36]
	ldr	r8, [r4, #40]
	ldr	r6, [r4, #44]
	vmov	s12, lr
	vmov	s15, r5
	ldr	r5, [r4, #100]
	str	ip, [r4, #80]
	vmov	s8, ip
	vmov	s19, r5
	uxth	r5, r6
	vmov	s20, r5
	ldr	r0, [r4, #72]
	ldr	r9, [r4, #76]
	vmov	s13, r10
	uxth	lr, r2
	eors	r2, r2, r0
	ldr	fp, [r4, #108]
	ldr	r7, [r4, #68]
	ldr	ip, [r4, #104]
	uxth	r10, r9
	uxth	r5, r3
	eor	r5, r5, r10
	uxth	r10, ip
	eor	ip, r8, ip
	vmov	s21, r5
	eor	r5, r1, r7
	str	r2, [r4, #72]
	vmov	s16, r2
	uxth	r2, r0
	eor	lr, lr, r2
	eor	lr, lr, r3
	eor	r3, r3, r9
	eor	r2, r6, fp
	uxth	fp, fp
	vmov	s18, lr
	ldr	lr, [r4, #32]
	vmov	s17, fp
	eors	r0, r0, r3
	str	r2, [r4, #108]
	ldr	fp, [r4, #28]
	str	r5, [r4, #68]
	str	r3, [r4, #76]
	vmov	s25, r3
	str	ip, [r4, #104]
	vmov	s23, ip
	vmov	ip, s13
	vmov	s13, r10
	vmov	s22, r0
	vmov	r9, s14
	uxth	r0, r9
	eor	r0, r0, ip
	vmov	ip, s10
	uxth	r1, ip
	vmov	s26, r0
	vmov	r9, s7
	uxth	ip, r9
	eor	r9, fp, r9
	vmov	s24, r1
	vmov	r10, s12
	uxth	r1, r10
	uxth	r6, lr
	vmov	s27, r5
	vmov	r3, s9
	vmov	r0, s8
	eor	r5, r3, r0
	vmov	r0, s11
	eor	r10, r3, r0
	uxth	r0, r0
	uxth	r3, r3
	eors	r3, r3, r0
	vmov	r0, s4
	vmov	s11, r10
	str	r10, [r4, #112]
	uxth	r10, fp
	eor	r10, r10, ip
	vmov	s7, r10
	eor	r2, r9, r2
	str	r9, [r4, #92]
	eor	r1, r1, r9
	eor	r9, r8, r9
	vmov	ip, s6
	eor	ip, ip, r1
	vmov	r1, s5
	vmov	s6, ip
	eor	ip, lr, r1
	uxth	r1, r1
	eors	r6, r6, r1
	vmov	r1, s19
	eors	r6, r6, r1
	eor	r6, r6, ip
	vmov	s5, r6
	ldr	r6, [r4, #60]
	ldr	fp, [r4, #64]
	ldr	lr, [r4, #56]
	str	ip, [r4, #96]
	vmov	s28, r9
	vmov	r10, s3
	vmov	s29, r6
	eor	r6, r10, fp
	uxth	r9, r10
	uxth	fp, fp
	eor	r9, r9, fp
	eor	r9, r9, r7
	uxth	fp, r1
	vmov	s9, fp
	vmov	fp, s10
	eor	fp, lr, fp
	eors	r3, r3, r0
	vmov	s10, r3
	ldr	r3, [r4, #16]
	str	r6, [r4, #64]
	eors	r5, r5, r6
	vmov	s30, r6
	vmov	r6, s2
	uxth	r3, r3
	eors	r3, r3, r6
	vmov	r6, s14
	vmov	s2, r5
	eors	r3, r3, r6
	vmov	r6, s15
	eors	r1, r1, r6
	vmov	r5, s16
	str	r1, [r4, #100]
	vmov	r6, s12
	eors	r0, r0, r6
	vmov	r6, s1
	eors	r6, r6, r0
	eor	r6, r6, ip
	vmov	s1, r6
	vmov	r6, s8
	eor	ip, r6, ip
	eors	r3, r3, r5
	eors	r1, r1, r5
	eor	r9, r9, r0
	eors	r6, r6, r2
	vmov	s4, r6
	vmov	r6, s25
	eor	r3, r3, ip
	eor	r10, r10, r6
	uxth	r7, r7
	str	fp, [r4, #120]
	str	r0, [r4, #116]
	vmov	r5, s27
	eors	r0, r0, r5
	vmov	r5, s26
	eors	r3, r3, r2
	eors	r3, r3, r5
	eor	r9, r9, r1
	vmov	r5, s11
	eor	r9, r9, r5
	vmov	s3, r9
	uxth	r9, lr
	ldr	lr, [r4, #4]
	vmov	s8, r2
	eor	r10, r10, r2
	vmov	r2, s24
	eor	r9, r9, r2
	vmov	s12, r9
	uxth	lr, lr
	eor	lr, lr, r7
	uxth	r8, r8
	vmov	r9, s13
	ldr	r2, [r4, #24]
	eor	r8, r8, r9
	ldr	r9, [r4, #44]
	vmov	r7, s29
	eor	r8, r8, r9
	eor	r9, fp, r1
	eors	r1, r1, r2
	vmov	s13, r2
	uxth	r2, r7
	vmov	s19, r2
	eor	r7, r5, r0
	eor	fp, fp, r7
	eor	r3, r3, fp
	str	r3, [r4, #20]
	vmov	r3, s14
	ldr	r2, [r4, #84]
	vmov	s24, fp
	eors	r3, r3, r2
	vmov	r2, s18
	eor	r8, r8, r3
	eor	r8, r8, r5
	str	r3, [r4, #84]
	eors	r2, r2, r3
	eors	r3, r3, r6
	vmov	r5, s28
	eors	r5, r5, r3
	vmov	r6, s21
	eors	r2, r2, r6
	vmov	s11, r2
	vmov	r2, s2
	eors	r5, r5, r7
	eors	r2, r2, r3
	vmov	s2, r5
	eor	r6, ip, r9
	vmov	s18, r9
	vmov	r9, s30
	eor	fp, r9, ip
	eor	ip, ip, r0
	eors	r1, r1, r3
	vmov	r5, s23
	eors	r3, r3, r5
	eor	r10, r10, ip
	eor	r1, r1, ip
	eor	r10, r10, lr
	str	r10, [r4, #0]
	vmov	r10, s7
	eor	r1, r1, r10
	str	r1, [r4, #24]
	vmov	r5, s0
	vmov	s14, r2
	uxth	r2, r5
	vmov	r1, s13
	eors	r5, r5, r1
	uxth	r1, r1
	eors	r1, r1, r2
	ldr	r2, [r4, #28]
	eor	r8, r8, r6
	eors	r1, r1, r2
	vmov	r2, s16
	eors	r1, r1, r2
	eors	r1, r1, r7
	eor	r1, r1, fp
	eor	r1, r1, r10
	str	r1, [r4, #28]
	str	r5, [r4, #88]
	eor	r9, r9, r5
	vmov	r7, s10
	eor	r7, r7, r9
	eors	r7, r7, r6
	ldr	r6, [r4, #56]
	vmov	ip, s20
	eors	r6, r6, r2
	vmov	r2, s6
	eors	r7, r7, r2
	str	r7, [r4, #52]
	vmov	r7, s17
	eor	r7, r7, r9
	eor	ip, ip, r7
	eor	r8, r8, ip
	str	r8, [r4, #44]
	vmov	r7, s3
	eor	r9, r9, r3
	vmov	r1, s8
	eor	r1, r1, r9
	eors	r7, r7, r1
	eor	r7, r7, lr
	str	r7, [r4, #4]
	ldr	r7, [r4, #124]
	vmov	r8, s12
	eor	r8, r8, r7
	eor	r8, r8, r1
	vmov	r1, s24
	eor	r8, r8, r1
	vmov	r1, s15
	vmov	r10, s9
	uxth	r1, r1
	eor	r1, r1, r10
	eors	r5, r5, r1
	vmov	r10, s19
	uxth	r1, r7
	eor	r10, r10, r1
	eor	r8, r8, r10
	vmov	r1, s29
	eors	r1, r1, r7
	eors	r6, r6, r1
	eors	r6, r6, r0
	vmov	r0, s22
	str	r8, [r4, #60]
	str	r1, [r4, #124]
	vmov	r7, s21
	eors	r0, r0, r1
	eors	r0, r0, r7
	eor	r0, r0, fp
	str	r0, [r4, #8]
	vmov	r0, s5
	eors	r0, r0, r1
	eors	r0, r0, r3
	eors	r0, r0, r5
	str	r0, [r4, #36]
	vmov	r3, s18
	vmov	r0, s4
	eors	r6, r6, r0
	eor	r6, r6, r10
	str	r6, [r4, #56]
	eors	r1, r1, r3
	vmov	r6, s27
	eors	r6, r6, r1
	vmov	r7, s11
	eors	r7, r7, r6
	str	r7, [r4, #12]
	vmov	r7, s14
	eors	r7, r7, r6
	eors	r7, r7, r2
	vmov	r2, s2
	eors	r2, r2, r1
	eor	r2, r2, ip
	str	r2, [r4, #40]
	vmov	r2, s1
	eors	r2, r2, r1
	str	r7, [r4, #48]
	vmov	r1, s26
	eor	r2, r2, r9
	eors	r2, r2, r1
	str	r2, [r4, #16]
	ldr	r1, [r4, #32]
	vmov	r2, s23
	eors	r1, r1, r3
	eors	r1, r1, r2
	eors	r1, r1, r0
	eors	r1, r1, r5
	str	r1, [r4, #32]
	add	r4, r4, #128
	ldr	r0, [r4, #8]
	ldr	lr, [r4, #12]
	ldr	r5, [r4, #60]
	ldr	r2, [r4, #72]
	ldr	r6, [r4, #124]
	uxth	r3, r2
	uxth	r1, r0
	eors	r2, r2, r0
	eors	r1, r1, r3
	ldr	r3, [r4, #76]
	eor	r7, r5, r6
	eors	r1, r1, r3
	ldr	r9, [r4, #120]
	ldr	r8, [r4, #56]
	uxth	ip, r3
	eor	r10, r8, r9
	eor	fp, r2, r10
	eors	r1, r1, r7
	uxth	r8, lr
	eor	r8, r8, ip
	vmov	s0, r10
	eor	r1, r1, fp
	ldr	r3, [r4, #100]
	ldr	r10, [r4, #20]
	ldr	r0, [r4, #36]
	vmov	s5, fp
	eor	lr, r0, r3
	vmov	s2, r3
	ldr	r3, [r4, #12]
	ldr	fp, [r4, #68]
	ldr	ip, [r4, #84]
	eor	r1, r1, r8
	vmov	s1, r8
	eor	r8, r10, ip
	eor	r0, r8, lr
	eors	r1, r1, r0
	str	r1, [r4, #12]
	vmov	s4, r0
	ldr	r1, [r4, #112]
	ldr	r6, [r4, #116]
	ldr	r0, [r4, #48]
	vmov	s3, r3
	eor	r3, r0, r1
	vmov	s6, r10
	ldr	ip, [r4, #4]
	str	r3, [r4, #112]
	eor	r10, ip, fp
	vmov	s7, fp
	ldr	fp, [r4, #0]
	vmov	s8, r9
	ldr	ip, [r4, #64]
	str	r10, [r4, #68]
	eor	r9, ip, fp
	eor	ip, r8, r9
	vmov	s9, r8
	eor	r8, r3, ip
	vmov	s10, fp
	vmov	s12, r3
	vmov	s11, ip
	ldr	fp, [r4, #88]
	vmov	s13, r5
	ldr	r3, [r4, #24]
	uxth	ip, fp
	uxth	r5, r3
	eor	r5, r5, ip
	ldr	ip, [r4, #92]
	eor	r3, r3, fp
	eor	r5, r5, ip
	eor	r5, r5, r8
	vmov	s14, r8
	ldr	r8, [r4, #52]
	vmov	s15, r0
	eor	r0, r8, r6
	eor	r6, r0, r10
	vmov	s16, r10
	ldr	r10, [r4, #80]
	vmov	s17, r8
	ldr	r8, [r4, #16]
	vmov	s18, r1
	eor	r1, r8, r10
	eor	r8, r1, r6
	vmov	s19, r6
	vmov	s20, r10
	ldr	r10, [r4, #32]
	ldr	r6, [r4, #96]
	eor	r5, r5, r8
	vmov	s21, r8
	eor	r8, r10, r6
	vmov	s22, r10
	uxth	r6, ip
	eor	r6, r6, r8
	eors	r6, r6, r2
	vmov	s23, r1
	ldr	r10, [r4, #28]
	str	lr, [r4, #100]
	uxth	r1, r10
	eors	r1, r1, r6
	ldr	r6, [r4, #64]
	eor	r10, r10, ip
	eors	r5, r5, r1
	str	r5, [r4, #28]
	ldr	r5, [r4, #116]
	vmov	s25, r6
	str	r0, [r4, #116]
	eor	lr, r10, lr
	vmov	s27, r3
	vmov	s26, r2
	eor	r6, r2, r7
	eor	r2, r8, r3
	vmov	r3, s18
	vmov	s18, r1
	vmov	r1, s15
	uxth	fp, r1
	uxth	r3, r3
	eor	fp, fp, r3
	vmov	r3, s17
	eor	fp, fp, r3
	eor	fp, fp, r9
	str	r9, [r4, #64]
	vmov	r9, s23
	eor	ip, r9, lr
	eor	fp, fp, r2
	eor	fp, fp, ip
	vmov	s28, ip
	uxth	r3, r3
	uxth	r5, r5
	eors	r3, r3, r5
	eor	fp, fp, r3
	eor	fp, fp, r6
	str	fp, [r4, #52]
	ldr	fp, [r4, #108]
	vmov	s17, r3
	ldr	r5, [r4, #44]
	vmov	r1, s21
	eor	r3, r5, fp
	vmov	ip, s13
	uxth	r5, ip
	eors	r1, r1, r3
	vmov	s21, r3
	eor	r3, r10, r1
	vmov	s24, r10
	ldr	r10, [r4, #124]
	vmov	ip, s12
	uxth	r10, r10
	eor	r5, r5, r10
	vmov	r10, s8
	vmov	s29, fp
	eor	fp, r10, ip
	eor	fp, fp, r5
	eor	fp, fp, r3
	eor	fp, fp, r6
	ldr	r6, [r4, #56]
	str	fp, [r4, #56]
	vmov	s30, r6
	ldr	r6, [r4, #16]
	ldr	r10, [r4, #8]
	uxth	r6, r6
	eor	r10, r10, r8
	vmov	s31, r5
	vmov	fp, s20
	uxth	r5, fp
	eors	r6, r6, r5
	vmov	r5, s6
	eors	r6, r6, r5
	eor	r6, r6, ip
	eors	r6, r6, r1
	vmov	r1, s5
	eor	ip, r1, r2
	vmov	s6, r2
	ldr	r2, [r4, #84]
	vmov	r1, s1
	uxth	r5, r5
	uxth	r2, r2
	eors	r5, r5, r2
	eor	r5, ip, r5
	vmov	r2, s3
	eors	r6, r6, r5
	str	r6, [r4, #20]
	ldr	r6, [r4, #76]
	str	r9, [r4, #80]
	eors	r2, r2, r6
	eor	r10, r10, r9
	eor	r6, r2, r7
	vmov	r9, s11
	eor	r10, r10, r6
	eor	r10, r10, r1
	str	r10, [r4, #8]
	str	r7, [r4, #124]
	vmov	r7, s14
	ldr	r10, [r4, #104]
	ldr	r1, [r4, #40]
	vmov	s1, r3
	eor	r3, r1, r10
	eor	fp, fp, r9
	eor	fp, fp, r3
	eor	fp, fp, r6
	eor	fp, fp, r5
	eor	r0, r0, lr
	ldr	r5, [r4, #88]
	eor	fp, fp, r0
	vmov	s3, lr
	str	fp, [r4, #16]
	vmov	fp, s19
	eors	r5, r5, r2
	eor	r5, r5, fp
	vmov	lr, s18
	eor	r5, r5, lr
	vmov	lr, s4
	eor	r5, r5, lr
	str	r5, [r4, #24]
	ldr	r5, [r4, #96]
	vmov	lr, s29
	str	r8, [r4, #96]
	str	r3, [r4, #104]
	eor	ip, r7, ip
	uxth	fp, lr
	eor	fp, fp, ip
	ldr	ip, [r4, #44]
	uxth	r1, r1
	uxth	ip, ip
	eor	ip, ip, fp
	uxth	fp, r10
	eor	r1, r1, fp
	eor	r1, r1, lr
	vmov	fp, s23
	eor	r1, r1, fp
	eor	r1, r1, ip
	str	r1, [r4, #44]
	ldr	fp, [r4, #4]
	vmov	r1, s10
	eor	r8, r1, r8
	vmov	s12, ip
	vmov	lr, s7
	uxth	ip, lr
	uxth	fp, fp
	eor	fp, fp, ip
	vmov	ip, s1
	eor	r8, r8, fp
	eor	r8, r8, ip
	str	r8, [r4, #0]
	vmov	r8, s5
	vmov	ip, s28
	eor	r8, r8, ip
	vmov	ip, s15
	eor	ip, ip, r9
	vmov	s1, r10
	vmov	r10, s27
	eor	r3, r10, r3
	vmov	r9, s17
	eor	ip, ip, r8
	eor	ip, ip, r9
	vmov	r9, s16
	eor	r9, r9, r2
	eor	ip, ip, r9
	str	ip, [r4, #48]
	vmov	ip, s0
	str	r2, [r4, #76]
	vmov	r2, s30
	str	ip, [r4, #120]
	vmov	r10, s22
	vmov	s5, r6
	eor	r6, r10, r3
	eor	r6, r6, r8
	vmov	r8, s2
	uxth	r10, r8
	ldr	r8, [r4, #36]
	uxth	r1, r1
	uxth	r8, r8
	eor	r8, r8, r10
	vmov	r10, s21
	eor	r6, r6, r8
	str	r6, [r4, #32]
	vmov	r6, s9
	vmov	s10, r8
	vmov	r8, s25
	uxth	r8, r8
	eor	r7, r10, r7
	eor	r1, r1, r8
	eor	r1, r1, lr
	eor	r1, r1, fp
	eors	r1, r1, r0
	vmov	r0, s24
	eors	r3, r3, r7
	eors	r1, r1, r3
	str	r1, [r4, #4]
	vmov	r1, s8
	str	r6, [r4, #84]
	str	r10, [r4, #108]
	str	r0, [r4, #92]
	uxth	r2, r2
	uxth	r1, r1
	eors	r2, r2, r1
	vmov	r1, s13
	eors	r2, r2, r1
	eors	r2, r2, r0
	eor	r2, r2, ip
	vmov	r0, s31
	eors	r2, r2, r0
	eors	r2, r2, r3
	vmov	r0, s22
	eor	r2, r2, r9
	str	r2, [r4, #60]
	uxth	r0, r0
	uxth	r5, r5
	vmov	r1, s2
	eors	r0, r0, r5
	eors	r0, r0, r1
	eors	r0, r0, r6
	eor	r0, r0, r10
	vmov	r1, s6
	eors	r0, r0, r1
	vmov	r1, s5
	eors	r0, r0, r1
	vmov	r2, s10
	eors	r0, r0, r2
	str	r0, [r4, #36]
	vmov	r2, s19
	vmov	r0, s1
	eors	r0, r0, r2
	vmov	r2, s3
	eors	r0, r0, r2
	eors	r0, r0, r1
	vmov	r1, s12
	eors	r0, r0, r1
	str	r0, [r4, #40]
	vmov	r0, s26
	str	r0, [r4, #72]
	vmov	r0, s27
	str	r0, [r4, #88]
	add	r4, r4, #128
	ldr	r1, [r4, #124]
	ldr	r0, [r4, #60]
	ldr	r7, [r4, #4]
	eor	r2, r0, r1
	ldr	r8, [r4, #68]
	ldr	lr, [r4, #80]
	eor	r9, r7, r8
	ldr	ip, [r4, #16]
	vmov	s2, r7
	eor	r8, ip, lr
	ldr	r3, [r4, #12]
	ldr	r5, [r4, #76]
	ldr	ip, [r4, #72]
	eor	r6, r3, r5
	eor	r10, r9, r6
	vmov	s0, lr
	eor	fp, r2, r10
	eor	lr, ip, r8
	vmov	s7, r8
	ldr	r8, [r4, #24]
	ldr	r7, [r4, #64]
	eor	lr, lr, fp
	vmov	s1, fp
	ldr	fp, [r4, #0]
	vmov	s3, r10
	eor	r10, r7, fp
	vmov	s4, fp
	ldr	r7, [r4, #96]
	ldr	fp, [r4, #32]
	vmov	s5, r1
	eor	r1, fp, r7
	eor	r0, r10, r1
	vmov	s6, r0
	eor	lr, lr, r0
	uxth	r5, r5
	uxth	r0, r3
	eors	r0, r0, r5
	ldr	r5, [r4, #8]
	eor	lr, lr, r0
	str	lr, [r4, #8]
	uxth	lr, fp
	uxth	r7, r7
	eor	lr, lr, r7
	ldr	r7, [r4, #36]
	vmov	s13, r1
	eor	lr, lr, r7
	vmov	s8, r9
	ldr	fp, [r4, #88]
	vmov	s10, r8
	eor	r9, r8, fp
	eor	lr, lr, r9
	vmov	s9, r9
	ldr	r9, [r4, #84]
	ldr	r8, [r4, #20]
	eor	lr, lr, r2
	eor	fp, r8, r9
	eor	r8, r6, fp
	eor	lr, lr, r8
	vmov	s11, r8
	ldr	r8, [r4, #100]
	vmov	s12, r9
	uxth	r1, r7
	uxth	r9, r8
	eor	r1, r1, r9
	eor	r7, r7, r8
	eor	lr, lr, r1
	str	lr, [r4, #36]
	uxth	r8, r5
	eor	r5, r5, ip
	ldr	r9, [r4, #120]
	ldr	lr, [r4, #56]
	vmov	s14, r1
	eor	r1, lr, r9
	eor	r9, r1, r2
	eor	r9, r7, r9
	vmov	s15, r7
	uxth	r7, ip
	eor	r8, r8, r7
	eor	r8, r8, r3
	eor	r8, r8, r0
	eor	r0, r10, fp
	vmov	s24, r1
	str	fp, [r4, #84]
	ldr	fp, [r4, #44]
	eor	r8, r8, r9
	vmov	s16, r9
	eor	r3, r5, r0
	eor	r8, r8, r3
	str	r8, [r4, #12]
	ldr	r8, [r4, #116]
	ldr	r7, [r4, #52]
	str	r6, [r4, #76]
	eor	ip, r7, r8
	vmov	s20, r8
	ldr	r8, [r4, #48]
	vmov	s17, r6
	vmov	r9, s13
	eor	r6, ip, r9
	ldr	r9, [r4, #92]
	vmov	s18, r10
	uxth	r10, r9
	vmov	s19, r6
	eor	r10, r10, r6
	ldr	r6, [r4, #28]
	vmov	s21, r0
	uxth	r7, r6
	eor	r7, r7, r10
	ldr	r10, [r4, #112]
	vmov	s22, r8
	eor	r0, r8, r10
	vmov	r10, s8
	eor	r8, r10, r0
	vmov	s23, r0
	ldr	r0, [r4, #88]
	vmov	r1, s10
	vmov	s25, r5
	uxth	r5, r1
	uxth	r0, r0
	eors	r5, r5, r0
	eors	r5, r5, r6
	eor	r5, r5, r8
	eors	r5, r5, r7
	eors	r5, r5, r3
	eor	r3, lr, r10
	vmov	r0, s7
	eor	r6, r6, r9
	vmov	s26, r7
	ldr	r7, [r4, #108]
	str	r0, [r4, #80]
	eor	r1, fp, r7
	str	r2, [r4, #124]
	eors	r3, r3, r2
	str	r5, [r4, #28]
	vmov	r2, s25
	eor	r5, r2, r6
	eor	r9, r0, r5
	eor	r0, r1, r9
	vmov	s29, r5
	str	ip, [r4, #116]
	vmov	s27, ip
	ldr	ip, [r4, #60]
	eors	r3, r3, r0
	vmov	s28, fp
	vmov	r7, s5
	uxth	ip, ip
	uxth	fp, r7
	eor	ip, ip, fp
	eor	r3, r3, ip
	str	r3, [r4, #56]
	vmov	r3, s9
	vmov	fp, s24
	eor	r2, r3, fp
	ldr	fp, [r4, #32]
	vmov	r5, s14
	eor	fp, fp, r2
	eor	fp, fp, r9
	eor	fp, fp, r5
	ldr	r5, [r4, #68]
	str	r10, [r4, #68]
	uxth	lr, lr
	str	fp, [r4, #32]
	vmov	r10, s21
	eor	fp, r10, r2
	ldr	r10, [r4, #120]
	vmov	s30, r6
	uxth	r10, r10
	eor	lr, lr, r10
	eor	lr, lr, r7
	vmov	r7, s3
	eor	lr, lr, r7
	eor	lr, lr, fp
	eor	lr, lr, ip
	ldr	ip, [r4, #40]
	ldr	r10, [r4, #104]
	vmov	s31, ip
	eor	r7, ip, r10
	eor	r10, r6, r7
	eor	r10, r1, r10
	vmov	s5, r7
	eor	lr, lr, r10
	str	lr, [r4, #60]
	vmov	lr, s15
	vmov	r7, s23
	vmov	s8, r10
	eor	r10, lr, r7
	eor	r10, r3, r10
	vmov	r6, s22
	uxth	r3, r6
	ldr	r6, [r4, #112]
	vmov	ip, s6
	uxth	r6, r6
	eors	r3, r3, r6
	vmov	r6, s20
	eors	r3, r3, r6
	uxth	r6, r6
	eor	r3, r3, ip
	eor	r6, r6, r9
	ldr	r9, [r4, #52]
	eor	r3, r3, r10
	uxth	r9, r9
	eor	r9, r9, r6
	eor	r3, r3, r9
	str	r3, [r4, #52]
	vmov	s6, r10
	vmov	r3, s4
	vmov	r6, s19
	vmov	r10, s2
	eor	ip, r3, r6
	uxth	r3, r10
	uxth	r5, r5
	eors	r3, r3, r5
	eor	ip, ip, r3
	eor	ip, ip, r0
	vmov	r0, s0
	str	ip, [r4, #0]
	ldr	ip, [r4, #16]
	str	lr, [r4, #100]
	uxth	r5, r0
	uxth	ip, ip
	eor	ip, ip, r5
	vmov	r5, s12
	eor	ip, ip, r5
	eor	ip, ip, r1
	eor	ip, ip, r2
	eor	ip, ip, r8
	ldr	r2, [r4, #20]
	vmov	r8, s29
	uxth	r2, r2
	eor	r2, r2, r8
	eors	r6, r6, r2
	uxth	r5, r5
	eors	r5, r5, r6
	eor	ip, ip, r5
	vmov	r2, s25
	vmov	r6, s28
	str	ip, [r4, #20]
	uxth	ip, r6
	eor	ip, ip, r7
	ldr	r7, [r4, #108]
	str	r1, [r4, #108]
	uxth	r7, r7
	eor	r7, r7, ip
	eor	fp, fp, r7
	str	r2, [r4, #72]
	vmov	ip, s27
	vmov	r1, s22
	vmov	r7, s31
	vmov	s12, r5
	eor	r5, r7, ip
	eor	r5, r5, r8
	vmov	r8, s1
	eor	r5, r5, r8
	eor	r5, r5, fp
	str	r5, [r4, #40]
	vmov	r5, s21
	eor	r1, r1, ip
	eors	r1, r1, r5
	vmov	r5, s3
	eor	lr, lr, r5
	eor	r1, r1, lr
	eor	r1, r1, r9
	str	r1, [r4, #48]
	vmov	r1, s7
	eors	r2, r2, r1
	vmov	r1, s10
	vmov	r5, s26
	eors	r1, r1, r2
	eors	r1, r1, r5
	eor	r1, r1, lr
	str	r1, [r4, #24]
	vmov	r1, s9
	str	r1, [r4, #88]
	vmov	r1, s24
	str	r1, [r4, #120]
	vmov	r1, s30
	str	r1, [r4, #92]
	ldr	r1, [r4, #104]
	uxth	r7, r7
	uxth	r1, r1
	eors	r7, r7, r1
	eors	r7, r7, r6
	eors	r7, r7, r2
	eor	r7, r7, fp
	vmov	r1, s4
	ldr	r2, [r4, #64]
	uxth	r1, r1
	uxth	r2, r2
	eors	r1, r1, r2
	eor	r1, r1, r10
	str	r7, [r4, #44]
	vmov	r2, s11
	eor	r1, r1, ip
	eors	r1, r1, r2
	vmov	r2, s6
	eors	r1, r1, r3
	eors	r1, r1, r2
	vmov	r2, s8
	eors	r1, r1, r2
	str	r1, [r4, #4]
	vmov	r1, s18
	vmov	r2, s13
	str	r2, [r4, #96]
	eors	r0, r0, r1
	str	r1, [r4, #64]
	vmov	r1, s17
	eors	r0, r0, r1
	vmov	r1, s5
	vmov	r2, s12
	eors	r0, r0, r1
	eors	r0, r0, r2
	vmov	r2, s16
	eors	r0, r0, r2
	str	r0, [r4, #16]
	vmov	r0, s23
	str	r0, [r4, #112]
	str	r1, [r4, #104]
	add	r4, r4, #128
	ldr	r1, [r4, #120]
	ldr	r5, [r4, #0]
	ldr	r9, [r4, #4]
	ldr	r0, [r4, #56]
	ldr	r3, [r4, #64]
	ldr	r8, [r4, #68]
	eor	r6, r3, r5
	eor	r2, r0, r1
	eor	r10, r9, r8
	eor	r7, r6, r2
	ldr	lr, [r4, #116]
	vmov	s0, r6
	ldr	r6, [r4, #88]
	ldr	r8, [r4, #104]
	uxth	fp, r1
	uxth	r0, r0
	eor	r0, r0, fp
	ldr	fp, [r4, #60]
	ldr	ip, [r4, #52]
	eor	r0, r0, fp
	eor	r1, ip, lr
	eors	r0, r0, r1
	eor	r0, r0, r10
	vmov	s2, r6
	ldr	r3, [r4, #24]
	vmov	s1, r5
	eor	r5, r3, r6
	ldr	r3, [r4, #84]
	eors	r0, r0, r7
	ldr	r6, [r4, #20]
	vmov	s3, r9
	eor	r9, r6, r3
	vmov	s4, r3
	eor	r3, r9, r5
	ldr	r6, [r4, #40]
	vmov	s5, r2
	eor	r2, r6, r8
	vmov	s6, r1
	eor	r1, r3, r2
	vmov	s7, r2
	vmov	s13, r3
	ldr	r3, [r4, #92]
	vmov	s17, r8
	ldr	r2, [r4, #12]
	vmov	s9, lr
	ldr	ip, [r4, #76]
	vmov	s8, r5
	eor	r5, r2, ip
	eor	lr, r5, r1
	vmov	s10, r1
	ldr	r1, [r4, #108]
	vmov	s11, r5
	eor	r0, r0, lr
	ldr	r5, [r4, #44]
	vmov	s12, lr
	eor	lr, r5, r1
	vmov	s15, r3
	ldr	r5, [r4, #28]
	vmov	s14, r1
	eor	r1, r5, r3
	eor	r5, r1, lr
	vmov	s16, lr
	ldr	r3, [r4, #124]
	uxth	r8, fp
	uxth	lr, r3
	eor	r8, r8, lr
	eor	r8, r5, r8
	eor	fp, fp, r3
	eor	r0, r0, r8
	str	r0, [r4, #60]
	eor	r3, r10, fp
	ldr	r0, [r4, #8]
	vmov	s19, r5
	vmov	s18, r8
	ldr	lr, [r4, #72]
	uxth	r5, r0
	eor	r8, r0, lr
	uxth	lr, lr
	eor	r5, r5, lr
	eor	r5, r5, ip
	eor	r5, r5, r8
	eor	r5, r5, r9
	ldr	r0, [r4, #36]
	vmov	s20, r3
	eors	r5, r5, r3
	ldr	lr, [r4, #100]
	vmov	s21, r10
	eor	r3, r0, lr
	eor	r10, r3, r7
	uxth	r2, r2
	uxth	ip, ip
	eor	r2, r2, ip
	eor	r5, r5, r10
	eors	r5, r5, r2
	str	r5, [r4, #12]
	ldr	ip, [r4, #80]
	vmov	s22, r2
	ldr	r5, [r4, #16]
	str	r1, [r4, #92]
	eor	r2, r5, ip
	vmov	s23, ip
	eor	r5, r8, r2
	vmov	s24, r2
	ldr	r2, [r4, #48]
	ldr	ip, [r4, #112]
	vmov	s25, r8
	eor	r8, r2, ip
	vmov	s26, r7
	eor	r7, r8, r5
	vmov	s27, r5
	vmov	s30, r8
	ldr	r8, [r4, #44]
	vmov	s28, r10
	eor	r5, r10, r7
	uxth	r6, r6
	vmov	r10, s17
	vmov	s29, r7
	uxth	r7, r10
	vmov	r10, s13
	eors	r6, r6, r7
	vmov	r7, s14
	eors	r6, r6, r7
	uxth	r8, r8
	eor	r8, r8, r10
	uxth	r7, r7
	eors	r6, r6, r5
	eor	r7, r7, r8
	eors	r6, r6, r7
	str	r6, [r4, #44]
	ldr	r6, [r4, #96]
	str	r9, [r4, #84]
	vmov	s13, r9
	ldr	r10, [r4, #32]
	uxth	r8, r6
	uxth	r9, r10
	eor	r9, r9, r8
	eor	r9, r9, r0
	eor	r6, r10, r6
	vmov	r8, s16
	eor	r9, r9, fp
	eor	r9, r9, r8
	vmov	r8, s12
	eor	r9, r9, r8
	uxth	lr, lr
	uxth	r0, r0
	eor	r0, r0, lr
	eor	r9, r9, r0
	str	r9, [r4, #36]
	ldr	r9, [r4, #68]
	vmov	r8, s21
	str	r8, [r4, #68]
	vmov	r8, s8
	str	r6, [r4, #96]
	str	r3, [r4, #100]
	uxth	lr, r2
	uxth	ip, ip
	eor	lr, lr, ip
	vmov	ip, s9
	eor	lr, lr, ip
	eor	lr, lr, r6
	eor	lr, lr, fp
	vmov	s9, r0
	ldr	r0, [r4, #52]
	uxth	ip, ip
	uxth	r0, r0
	eors	r0, r0, r1
	eor	ip, ip, r0
	vmov	r0, s6
	eor	lr, lr, r8
	eor	lr, lr, ip
	eor	lr, lr, r5
	str	lr, [r4, #52]
	vmov	r5, s17
	eors	r5, r5, r1
	vmov	r1, s30
	str	r0, [r4, #116]
	str	fp, [r4, #124]
	vmov	s14, fp
	vmov	fp, s25
	eor	r0, fp, r0
	eor	r10, r6, r0
	vmov	s6, r6
	vmov	r6, s11
	str	fp, [r4, #72]
	vmov	fp, s24
	eors	r5, r5, r1
	vmov	lr, s26
	eor	r5, r5, lr
	vmov	lr, s20
	eor	r5, r5, lr
	eor	lr, r6, r10
	eor	r5, r5, lr
	eors	r5, r5, r7
	vmov	s12, r10
	str	r5, [r4, #40]
	vmov	s26, lr
	ldr	r7, [r4, #120]
	vmov	r5, s5
	uxth	r9, r9
	vmov	r10, s19
	str	r8, [r4, #88]
	str	r5, [r4, #120]
	vmov	lr, s3
	eor	r9, r9, r10
	uxth	r10, lr
	eor	r10, r10, r9
	vmov	r9, s1
	uxth	r8, r9
	ldr	r9, [r4, #64]
	eors	r0, r0, r3
	uxth	r9, r9
	eor	r8, r8, r9
	eor	r8, r8, lr
	eor	r8, r8, r1
	vmov	r9, s10
	eor	r8, r8, r9
	eor	r8, r8, r0
	eor	r8, r8, r10
	str	r8, [r4, #4]
	vmov	r8, s0
	vmov	r9, s13
	eor	r2, r2, r8
	eor	r2, r2, r9
	eors	r2, r2, r0
	vmov	r0, s20
	eor	r9, r6, r0
	eor	r2, r2, ip
	eor	r9, fp, r9
	eor	r2, r2, r9
	eors	r7, r7, r0
	str	r2, [r4, #48]
	vmov	r0, s29
	eors	r7, r7, r0
	ldr	r2, [r4, #32]
	vmov	r0, s18
	eors	r7, r7, r0
	str	r7, [r4, #56]
	str	r8, [r4, #64]
	vmov	r0, s16
	vmov	ip, s15
	uxth	lr, ip
	vmov	r8, s21
	ldr	ip, [r4, #28]
	str	r6, [r4, #76]
	str	fp, [r4, #80]
	str	r0, [r4, #108]
	eors	r2, r2, r5
	vmov	r7, s8
	eors	r2, r2, r7
	vmov	r7, s19
	eors	r2, r2, r7
	vmov	r7, s27
	eors	r2, r2, r7
	vmov	r7, s9
	eors	r2, r2, r7
	str	r2, [r4, #32]
	vmov	r2, s2
	eors	r3, r3, r2
	vmov	r7, s26
	eors	r3, r3, r7
	eor	lr, lr, r8
	uxth	ip, ip
	eor	ip, ip, lr
	ldr	lr, [r4, #24]
	eor	r3, r3, ip
	str	r3, [r4, #24]
	vmov	r3, s1
	eor	r3, r3, fp
	eors	r3, r3, r7
	eor	r3, r3, r10
	str	r3, [r4, #0]
	vmov	r3, s7
	vmov	r10, s6
	ldr	r6, [r4, #8]
	str	r3, [r4, #104]
	eor	r6, r6, r10
	vmov	r10, s22
	eor	r6, r6, r10
	eor	r6, r6, r9
	str	r6, [r4, #8]
	str	r1, [r4, #112]
	vmov	r6, s23
	vmov	r9, s14
	eor	r9, r6, r9
	eor	r9, r9, r3
	eor	r9, r9, r7
	vmov	r7, s4
	vmov	r3, s28
	eor	r9, r9, r3
	ldr	r3, [r4, #20]
	uxth	r10, r7
	uxth	r3, r3
	eor	r3, r3, r10
	ldr	r10, [r4, #16]
	eor	r9, r9, r3
	uxth	r10, r10
	uxth	r6, r6
	eor	r10, r10, r6
	eor	r10, r10, r7
	eor	r10, r10, r8
	eor	r10, r10, r5
	eor	r10, r10, r0
	vmov	r0, s12
	eors	r1, r1, r0
	eor	r10, r10, r3
	eor	r10, r10, r1
	str	r9, [r4, #16]
	uxth	lr, lr
	uxth	r2, r2
	eor	lr, lr, r2
	vmov	r0, s15
	eor	lr, lr, r0
	vmov	r0, s0
	eor	lr, lr, r0
	eor	lr, lr, ip
	eor	lr, lr, r1
	str	r10, [r4, #20]
	str	lr, [r4, #28]
	add	r4, r4, #128
	ldr	r3, [r4, #92]
	ldr	r1, [r4, #96]
	ldr	r0, [r4, #32]
	ldr	r5, [r4, #28]
	eor	r2, r0, r1
	eor	r6, r5, r3
	ldr	r10, [r4, #120]
	ldr	r8, [r4, #64]
	ldr	r7, [r4, #0]
	ldr	ip, [r4, #56]
	eor	r9, r8, r7
	uxth	fp, r10
	vmov	s1, r7
	ldr	r7, [r4, #76]
	uxth	lr, ip
	eor	lr, lr, fp
	ldr	fp, [r4, #60]
	vmov	s0, r8
	eor	lr, lr, fp
	ldr	r5, [r4, #112]
	str	r2, [r4, #96]
	str	r9, [r4, #64]
	str	r6, [r4, #92]
	vmov	s2, r3
	ldr	r8, [r4, #12]
	eor	lr, lr, r6
	eor	r3, r8, r7
	eor	lr, lr, r3
	vmov	s3, r6
	ldr	r8, [r4, #48]
	vmov	s6, r9
	eor	r6, r8, r5
	eor	r8, r9, r6
	vmov	s4, r6
	ldr	r6, [r4, #24]
	vmov	s5, r5
	ldr	r5, [r4, #88]
	vmov	s7, r6
	eor	r9, r6, r5
	eor	r6, r9, r8
	eor	lr, lr, r6
	vmov	s8, r6
	ldr	r6, [r4, #108]
	ldr	r5, [r4, #44]
	vmov	s9, r8
	eor	r8, r5, r6
	vmov	s10, r6
	ldr	r6, [r4, #20]
	ldr	r5, [r4, #84]
	vmov	s11, r7
	eor	r7, r6, r5
	eor	r5, r7, r8
	vmov	s13, r6
	vmov	s12, r8
	ldr	r8, [r4, #68]
	eor	lr, lr, r5
	ldr	r6, [r4, #4]
	vmov	s14, r7
	eor	r7, r6, r8
	vmov	s15, r8
	uxth	r6, fp
	ldr	r8, [r4, #124]
	eor	r10, ip, r10
	uxth	fp, r8
	eor	r6, r6, fp
	eors	r6, r6, r7
	ldr	fp, [r4, #60]
	eor	lr, lr, r6
	str	lr, [r4, #60]
	vmov	s17, r6
	eor	lr, r2, r3
	eor	fp, fp, r8
	uxth	r6, r0
	uxth	r1, r1
	eors	r6, r6, r1
	ldr	r1, [r4, #100]
	vmov	s18, r5
	eors	r6, r6, r1
	eor	r6, r6, r9
	eor	r6, r6, r10
	eors	r6, r6, r5
	ldr	r5, [r4, #36]
	uxth	ip, r1
	uxth	r0, r5
	eor	r0, r0, ip
	eors	r6, r6, r0
	eor	r6, r6, lr
	str	r6, [r4, #36]
	ldr	r6, [r4, #16]
	ldr	ip, [r4, #80]
	vmov	s19, r0
	eor	r0, r6, ip
	vmov	s20, r6
	eors	r5, r5, r1
	str	r0, [r4, #80]
	vmov	s16, ip
	ldr	r8, [r4, #72]
	ldr	r6, [r4, #8]
	vmov	s21, lr
	uxth	ip, r8
	uxth	lr, r6
	eor	lr, lr, ip
	vmov	ip, s11
	eor	lr, lr, ip
	eor	r8, r6, r8
	eor	lr, lr, fp
	vmov	s22, r3
	vmov	r6, s3
	eor	r3, r8, r6
	ldr	r6, [r4, #104]
	eor	lr, lr, r10
	eor	r1, r5, r3
	vmov	s23, r5
	ldr	r5, [r4, #12]
	vmov	s25, r3
	uxth	ip, ip
	uxth	r5, r5
	eor	r5, r5, ip
	eor	lr, lr, r1
	eor	lr, lr, r5
	vmov	s24, r5
	str	lr, [r4, #12]
	ldr	ip, [r4, #40]
	vmov	s11, r8
	uxth	lr, ip
	uxth	ip, r6
	eor	lr, lr, ip
	vmov	ip, s10
	eor	lr, lr, ip
	eor	lr, lr, r8
	vmov	r8, s14
	eor	lr, lr, r8
	ldr	r3, [r4, #116]
	vmov	s26, r6
	ldr	r5, [r4, #52]
	uxth	ip, ip
	eor	r6, r5, r3
	eors	r2, r2, r6
	vmov	s27, r6
	str	r7, [r4, #68]
	vmov	r6, s9
	eor	lr, lr, r2
	eor	lr, lr, r6
	eor	r6, r9, fp
	vmov	s28, r9
	vmov	s10, fp
	ldr	fp, [r4, #44]
	eors	r7, r7, r2
	uxth	fp, fp
	eor	fp, fp, ip
	vmov	ip, s22
	eor	r2, r8, r7
	vmov	r8, s6
	eors	r1, r1, r6
	eor	lr, lr, r6
	eor	r9, r0, r10
	eor	lr, lr, r9
	eor	lr, lr, fp
	str	lr, [r4, #44]
	eor	lr, ip, r1
	vmov	s6, r1
	vmov	r1, s26
	eor	fp, r1, fp
	eor	r8, r8, r2
	eor	fp, fp, r8
	eor	fp, fp, lr
	vmov	s29, lr
	ldr	lr, [r4, #40]
	str	fp, [r4, #40]
	vmov	fp, s5
	eor	r1, fp, ip
	vmov	fp, s25
	eor	r1, r1, fp
	uxth	fp, r5
	uxth	r3, r3
	eor	fp, fp, r3
	eor	r1, r1, r9
	eor	r1, r1, fp
	eor	r1, r1, r8
	ldr	r3, [r4, #48]
	str	r1, [r4, #48]
	ldr	r1, [r4, #8]
	vmov	r8, s2
	eors	r1, r1, r6
	vmov	r6, s21
	eors	r1, r1, r6
	vmov	r6, s24
	eors	r1, r1, r6
	str	r1, [r4, #8]
	str	ip, [r4, #76]
	ldr	r6, [r4, #28]
	vmov	r1, s4
	str	r1, [r4, #112]
	uxth	r6, r6
	uxth	ip, r8
	eor	r6, r6, ip
	eors	r2, r2, r6
	ldr	r6, [r4, #88]
	vmov	ip, s7
	uxth	r1, ip
	uxth	r6, r6
	eors	r1, r1, r6
	eor	r1, r1, r8
	eors	r1, r1, r0
	vmov	r6, s8
	eors	r1, r1, r6
	eors	r1, r1, r2
	str	r1, [r4, #28]
	vmov	r1, s13
	uxth	r8, r1
	ldr	r6, [r4, #84]
	eor	r8, r8, r7
	uxth	r6, r6
	eor	r6, r6, r10
	eor	r6, r6, r8
	vmov	r8, s26
	eor	lr, lr, r8
	vmov	r8, s20
	vmov	s2, r10
	eor	r10, r8, lr
	eor	r10, r10, r6
	vmov	s21, r6
	vmov	r6, s29
	eor	r10, r10, r6
	str	r10, [r4, #16]
	vmov	r6, s5
	vmov	r10, s11
	uxth	r6, r6
	uxth	r3, r3
	eors	r3, r3, r6
	eors	r3, r3, r5
	eors	r3, r3, r0
	vmov	r5, s9
	eors	r3, r3, r5
	vmov	r6, s6
	eors	r3, r3, r6
	eor	r3, r3, fp
	str	r3, [r4, #52]
	vmov	r3, s10
	str	r3, [r4, #124]
	vmov	r3, s14
	str	r3, [r4, #84]
	vmov	r3, s28
	str	r3, [r4, #88]
	vmov	r3, s3
	eor	ip, ip, r3
	vmov	r3, s23
	eor	ip, ip, r3
	eor	ip, ip, r2
	vmov	r2, s12
	ldr	fp, [r4, #32]
	str	r2, [r4, #108]
	eor	fp, fp, lr
	eor	fp, fp, r6
	eor	fp, fp, r9
	vmov	r6, s19
	eor	fp, fp, r6
	vmov	r6, s27
	str	r6, [r4, #116]
	str	ip, [r4, #24]
	str	lr, [r4, #104]
	str	r10, [r4, #72]
	str	fp, [r4, #32]
	vmov	r9, s1
	eor	fp, r9, r0
	eor	fp, fp, r7
	vmov	r7, s15
	vmov	s3, r0
	ldr	r0, [r4, #4]
	eor	fp, fp, r2
	uxth	r0, r0
	uxth	ip, r7
	eor	r0, r0, ip
	eor	fp, fp, r0
	str	fp, [r4, #0]
	vmov	fp, s16
	uxth	r8, r8
	uxth	fp, fp
	eor	r8, r8, fp
	eor	r8, r8, r1
	eor	r8, r8, r10
	eor	r8, r8, r2
	vmov	r1, s8
	eor	r8, r8, r1
	vmov	r1, s21
	eor	r8, r8, r1
	vmov	r1, s2
	str	r1, [r4, #120]
	vmov	r1, s0
	str	r3, [r4, #100]
	str	r8, [r4, #20]
	uxth	r1, r1
	uxth	r9, r9
	eor	r9, r9, r1
	eor	r9, r9, r7
	eor	r9, r9, r3
	vmov	r1, s18
	eor	r9, r9, r5
	eor	r9, r9, r1
	eor	r6, r6, lr
	eor	r9, r9, r6
	eor	r9, r9, r0
	ldr	r0, [r4, #56]
	vmov	r1, s3
	eors	r0, r0, r1
	vmov	r1, s4
	eors	r0, r0, r1
	vmov	r1, s25
	eors	r0, r0, r1
	str	r9, [r4, #4]
	eors	r0, r0, r6
	vmov	r1, s17
	eors	r0, r0, r1
	str	r0, [r4, #56]
	add	r4, r4, #128
	ldr	r0, [r4, #16]
	ldr	r1, [r4, #80]
	ldr	r3, [r4, #40]
	ldr	r5, [r4, #104]
	eor	r2, r0, r1
	eor	r6, r3, r5
	ldr	r7, [r4, #88]
	ldr	r9, [r4, #24]
	ldr	fp, [r4, #52]
	uxth	r10, r9
	uxth	r8, r7
	eor	r9, r9, r7
	eor	r10, r10, r8
	ldr	r8, [r4, #28]
	ldr	ip, [r4, #116]
	eor	r10, r10, r8
	eor	lr, fp, ip
	vmov	s0, fp
	ldr	fp, [r4, #68]
	vmov	s3, r0
	vmov	s4, r1
	ldr	r0, [r4, #112]
	str	r2, [r4, #80]
	str	r6, [r4, #104]
	eor	r10, r10, r9
	ldr	ip, [r4, #4]
	vmov	s1, r3
	eor	r3, ip, fp
	vmov	s2, r5
	eor	r5, lr, r3
	eor	r10, r10, r5
	vmov	s5, r3
	ldr	r1, [r4, #48]
	vmov	s7, lr
	eor	r3, r1, r0
	ldr	r1, [r4, #0]
	vmov	s6, r0
	ldr	r0, [r4, #64]
	vmov	s8, r3
	eor	ip, r1, r0
	eor	lr, ip, r3
	vmov	s9, ip
	eor	r10, r10, lr
	ldr	r3, [r4, #96]
	vmov	s10, lr
	ldr	ip, [r4, #32]
	vmov	s12, r2
	eor	lr, ip, r3
	vmov	s11, fp
	eor	fp, lr, r2
	uxth	r2, r8
	vmov	s13, fp
	eor	r2, r2, fp
	ldr	fp, [r4, #92]
	vmov	s14, r1
	uxth	r1, fp
	eors	r1, r1, r2
	eor	r8, r8, fp
	eor	r10, r10, r1
	str	r10, [r4, #28]
	ldr	r10, [r4, #20]
	ldr	r2, [r4, #84]
	eor	fp, r8, r5
	eor	r0, r10, r2
	vmov	s15, r2
	vmov	s16, r10
	ldr	r2, [r4, #100]
	str	r0, [r4, #84]
	ldr	r10, [r4, #36]
	vmov	s17, r6
	eor	r6, r10, r2
	eors	r7, r7, r6
	eors	r7, r7, r0
	eor	r7, r7, fp
	eors	r7, r7, r1
	str	r7, [r4, #24]
	str	lr, [r4, #96]
	str	r6, [r4, #100]
	vmov	s18, r5
	ldr	r1, [r4, #76]
	ldr	r7, [r4, #12]
	vmov	s19, fp
	eor	r5, r7, r1
	eor	fp, r5, r0
	vmov	s20, r0
	vmov	s21, r5
	eor	r0, r9, fp
	vmov	s26, r9
	uxth	r3, r3
	uxth	r5, ip
	eors	r5, r5, r3
	eors	r5, r5, r2
	eors	r5, r5, r0
	vmov	s22, r0
	ldr	r0, [r4, #120]
	ldr	r3, [r4, #56]
	uxth	r2, r2
	eor	ip, r3, r0
	eor	r3, lr, ip
	vmov	s23, r0
	vmov	s25, lr
	ldr	lr, [r4, #64]
	uxth	r10, r10
	vmov	r0, s17
	eor	r10, r10, r0
	eor	r2, r2, r10
	eors	r5, r5, r3
	eors	r5, r5, r2
	str	r5, [r4, #36]
	ldr	r5, [r4, #72]
	ldr	r10, [r4, #8]
	vmov	s24, r2
	eor	r2, r10, r5
	eors	r6, r6, r2
	uxth	lr, lr
	vmov	s27, r3
	vmov	r9, s14
	uxth	r3, r9
	eor	r3, r3, lr
	vmov	lr, s11
	eor	r3, r3, lr
	vmov	r9, s7
	eor	r3, r3, r9
	eors	r3, r3, r6
	eors	r3, r3, r0
	ldr	r0, [r4, #44]
	eor	r3, r3, fp
	vmov	s28, fp
	ldr	fp, [r4, #108]
	vmov	s29, r0
	eor	r9, r0, fp
	vmov	fp, s10
	eor	r0, fp, r9
	ldr	fp, [r4, #4]
	eors	r3, r3, r0
	uxth	fp, fp
	uxth	lr, lr
	eor	fp, fp, lr
	eor	r3, r3, fp
	str	r3, [r4, #4]
	vmov	s11, fp
	uxth	r3, r5
	uxth	r10, r10
	eor	r10, r10, r3
	eor	r10, r10, r7
	vmov	r3, s5
	eor	r10, r10, r3
	eor	r10, r10, r8
	ldr	lr, [r4, #60]
	ldr	fp, [r4, #124]
	eor	r10, r10, r6
	eor	r3, lr, fp
	eor	lr, ip, r3
	uxth	r1, r1
	uxth	r7, r7
	eors	r7, r7, r1
	vmov	r1, s9
	eor	r10, r10, lr
	eor	r10, r10, r7
	str	r10, [r4, #12]
	str	r1, [r4, #64]
	eors	r5, r5, r1
	ldr	r1, [r4, #32]
	vmov	s30, ip
	vmov	r10, s19
	eor	ip, r2, r10
	vmov	s31, r2
	vmov	r2, s4
	uxth	r2, r2
	vmov	s4, fp
	vmov	r10, s3
	uxth	fp, r10
	eor	fp, fp, r2
	vmov	r2, s16
	eor	fp, fp, r2
	eor	fp, fp, ip
	vmov	r10, s27
	eor	fp, fp, r0
	eor	fp, fp, r10
	vmov	r10, s15
	uxth	r10, r10
	uxth	r2, r2
	eor	r2, r2, r10
	ldr	r10, [r4, #108]
	eor	fp, fp, r2
	str	fp, [r4, #20]
	vmov	fp, s26
	eor	r5, r5, fp
	eors	r5, r5, r3
	eors	r5, r5, r7
	vmov	s16, r3
	vmov	r3, s21
	vmov	r7, s25
	eors	r7, r7, r3
	eors	r5, r5, r7
	str	r8, [r4, #92]
	str	r9, [r4, #108]
	str	r5, [r4, #8]
	eor	r6, fp, r6
	eor	r5, lr, r6
	eor	r1, r1, r9
	vmov	s25, lr
	vmov	lr, s12
	vmov	s27, r9
	vmov	r9, s24
	eor	r8, r8, lr
	eors	r1, r1, r5
	eor	r1, r1, r8
	eor	r1, r1, r9
	str	r1, [r4, #32]
	vmov	r1, s2
	vmov	s2, r2
	vmov	r9, s1
	uxth	r2, r9
	uxth	r1, r1
	eors	r2, r2, r1
	vmov	r1, s29
	eors	r2, r2, r1
	vmov	r9, s7
	eor	r2, r2, r9
	vmov	r9, s20
	eor	r2, r2, r9
	vmov	r9, s10
	vmov	s20, r7
	eor	r2, r2, r9
	vmov	r7, s13
	eors	r2, r2, r7
	ldr	r7, [r4, #60]
	eors	r2, r2, r5
	uxth	r1, r1
	uxth	r10, r10
	eor	r1, r1, r10
	eors	r2, r2, r1
	str	r2, [r4, #44]
	vmov	r2, s5
	str	r2, [r4, #68]
	vmov	r2, s23
	eor	lr, r2, lr
	vmov	r10, s17
	eor	lr, lr, r10
	vmov	s5, r1
	vmov	r10, s30
	eor	lr, lr, ip
	vmov	r1, s4
	vmov	s12, ip
	uxth	ip, r1
	uxth	r7, r7
	eor	r7, r7, ip
	ldr	ip, [r4, #56]
	eor	lr, lr, r7
	str	lr, [r4, #56]
	vmov	lr, s6
	vmov	s24, r5
	uxth	r5, lr
	ldr	lr, [r4, #48]
	uxth	ip, ip
	uxth	lr, lr
	eor	lr, lr, r5
	vmov	r5, s0
	eor	lr, lr, r5
	eor	lr, lr, r10
	eor	lr, lr, r9
	ldr	r9, [r4, #116]
	uxth	r2, r2
	eor	ip, ip, r2
	eor	ip, ip, r1
	vmov	r1, s19
	eor	ip, ip, r1
	eor	ip, ip, r0
	vmov	r0, s22
	eor	ip, ip, r0
	eor	ip, ip, r7
	vmov	r0, s8
	str	r0, [r4, #112]
	vmov	r0, s31
	str	r0, [r4, #72]
	uxth	r5, r5
	uxth	r9, r9
	eor	lr, lr, r6
	eor	r5, r5, r9
	eor	lr, lr, r5
	eor	lr, lr, r8
	str	lr, [r4, #52]
	str	r3, [r4, #76]
	str	ip, [r4, #60]
	str	fp, [r4, #88]
	vmov	r2, s18
	vmov	r0, s3
	vmov	r7, s17
	eors	r0, r0, r2
	eors	r0, r0, r7
	vmov	r7, s24
	eors	r0, r0, r7
	vmov	r7, s20
	eors	r0, r0, r7
	vmov	r7, s2
	eors	r0, r0, r7
	str	r0, [r4, #16]
	vmov	r0, s14
	eors	r0, r0, r3
	eors	r0, r0, r2
	vmov	r2, s27
	eors	r0, r0, r2
	vmov	r2, s13
	eors	r0, r0, r2
	vmov	r3, s11
	eors	r0, r0, r3
	str	r0, [r4, #0]
	vmov	r0, s6
	eors	r0, r0, r2
	vmov	r2, s25
	eors	r0, r0, r2
	vmov	r2, s12
	eors	r0, r0, r2
	eors	r0, r0, r5
	vmov	r2, s9
	vmov	r3, s28
	eors	r2, r2, r3
	eors	r0, r0, r2
	str	r0, [r4, #48]
	vmov	r0, s16
	vmov	r3, s1
	eors	r3, r3, r0
	str	r0, [r4, #124]
	eors	r3, r3, r1
	eors	r3, r3, r6
	vmov	r0, s5
	eors	r3, r3, r0
	eors	r3, r3, r2
	vmov	r0, s7
	str	r10, [r4, #120]
	str	r3, [r4, #40]
	str	r0, [r4, #116]
	add	r4, r4, #128
	ldr	r0, [r4, #32]
	ldr	r5, [r4, #36]
	ldr	r1, [r4, #96]
	ldr	r3, [r4, #100]
	eor	r2, r0, r1
	eor	r6, r5, r3
	ldr	r10, [r4, #72]
	ldr	ip, [r4, #8]
	vmov	s0, r1
	uxth	fp, r10
	uxth	lr, ip
	eor	lr, lr, fp
	ldr	fp, [r4, #76]
	vmov	s1, r5
	ldr	r5, [r4, #4]
	ldr	r1, [r4, #68]
	vmov	s2, r0
	eor	r3, r5, r1
	eor	lr, lr, fp
	ldr	r0, [r4, #0]
	eor	r10, ip, r10
	str	r2, [r4, #96]
	ldr	r7, [r4, #56]
	ldr	r8, [r4, #120]
	eor	lr, lr, r3
	eor	r9, r7, r8
	ldr	r1, [r4, #64]
	vmov	s3, r5
	eor	r5, r1, r0
	eor	lr, lr, r5
	eor	lr, lr, r9
	vmov	s4, r0
	ldr	r0, [r4, #60]
	eor	lr, lr, r6
	ldr	r1, [r4, #124]
	vmov	s5, r6
	eor	r6, r0, r1
	ldr	r1, [r4, #92]
	vmov	s6, r9
	eor	r9, r10, r6
	vmov	s7, r10
	ldr	r10, [r4, #28]
	vmov	s8, r0
	eor	r0, r10, r1
	eor	r10, r0, r9
	vmov	s10, r1
	vmov	s9, r9
	eor	lr, lr, r10
	ldr	r1, [r4, #12]
	vmov	s11, r10
	uxth	r10, r1
	uxth	r9, fp
	eor	r10, r10, r9
	eor	lr, lr, r10
	str	lr, [r4, #12]
	eor	r9, r3, r2
	eor	r1, r1, fp
	eor	fp, r1, r9
	vmov	s12, r2
	ldr	lr, [r4, #24]
	eor	ip, ip, r6
	str	r1, [r4, #76]
	ldr	r2, [r4, #88]
	vmov	s13, r9
	eor	r9, lr, r2
	eor	ip, ip, r9
	eor	ip, ip, fp
	eor	ip, ip, r10
	str	ip, [r4, #8]
	ldr	r10, [r4, #84]
	ldr	ip, [r4, #20]
	vmov	s15, lr
	eor	r2, ip, r10
	ldr	ip, [r4, #116]
	vmov	s14, r10
	ldr	r10, [r4, #52]
	vmov	s16, ip
	eor	lr, r10, ip
	eor	r10, r5, r9
	vmov	s17, r9
	eor	ip, lr, r2
	vmov	s19, lr
	ldr	lr, [r4, #108]
	eor	r9, ip, r10
	vmov	s18, r10
	uxth	r10, r7
	uxth	r8, r8
	eor	r10, r10, r8
	vmov	r8, s8
	eor	r10, r10, r8
	ldr	r7, [r4, #44]
	vmov	s20, fp
	eor	fp, r7, lr
	eor	r1, r1, fp
	eor	r10, r10, r1
	vmov	s21, r1
	ldr	r1, [r4, #124]
	eor	r10, r10, r9
	uxth	r8, r8
	uxth	r1, r1
	eor	r8, r8, r1
	eor	r8, r3, r8
	eor	r8, r0, r8
	eor	r10, r10, r8
	str	r10, [r4, #60]
	vmov	r1, s6
	vmov	s8, r0
	vmov	r10, s5
	eor	ip, r10, ip
	vmov	r0, s4
	vmov	s22, r8
	ldr	r8, [r4, #64]
	uxth	r10, r0
	uxth	r8, r8
	eor	r10, r10, r8
	vmov	r8, s3
	eor	r10, r10, r8
	eor	r10, r10, fp
	str	r1, [r4, #120]
	eor	r10, r10, ip
	vmov	s23, ip
	ldr	ip, [r4, #112]
	ldr	r0, [r4, #48]
	vmov	s24, ip
	eor	r1, r0, ip
	vmov	r0, s7
	eor	ip, r0, r1
	vmov	s25, r1
	ldr	r0, [r4, #104]
	ldr	r1, [r4, #40]
	vmov	s26, r3
	eor	r3, r1, r0
	eor	r1, r3, ip
	vmov	s27, r1
	eor	r10, r10, r1
	ldr	r1, [r4, #68]
	uxth	r8, r8
	uxth	r1, r1
	eor	r8, r8, r1
	eor	r10, r10, r8
	str	r10, [r4, #4]
	str	r6, [r4, #124]
	vmov	r1, s11
	str	r2, [r4, #84]
	eor	r6, r0, r1
	vmov	r10, s20
	eor	r6, r6, r10
	str	r5, [r4, #64]
	uxth	r7, r7
	uxth	r10, lr
	eor	r7, r7, r10
	eors	r6, r6, r7
	eor	r6, r6, r9
	ldr	r9, [r4, #40]
	str	r6, [r4, #40]
	vmov	r6, s26
	vmov	s3, r9
	vmov	r10, s25
	str	r6, [r4, #68]
	vmov	r6, s19
	vmov	s26, r2
	vmov	r2, s18
	eor	r1, r10, r2
	vmov	r2, s13
	vmov	s13, r7
	ldr	r9, [r4, #28]
	str	r10, [r4, #112]
	str	fp, [r4, #108]
	str	r6, [r4, #116]
	eors	r2, r2, r6
	vmov	s28, lr
	vmov	r7, s10
	uxth	r9, r9
	uxth	lr, r7
	eor	r9, r9, lr
	vmov	lr, s15
	eor	r9, r2, r9
	uxth	r0, lr
	ldr	lr, [r4, #88]
	vmov	s29, r3
	uxth	lr, lr
	eor	r0, r0, lr
	eors	r0, r0, r7
	eor	r0, r0, r9
	eors	r0, r0, r1
	ldr	r7, [r4, #80]
	str	r0, [r4, #28]
	ldr	r0, [r4, #104]
	str	r3, [r4, #104]
	ldr	r3, [r4, #16]
	uxth	lr, r7
	vmov	s30, r9
	uxth	r9, r3
	eor	r9, r9, lr
	vmov	lr, s14
	eor	r9, r9, lr
	eor	r9, r9, r5
	eor	r9, r9, ip
	eor	r9, r9, r2
	ldr	r2, [r4, #20]
	eors	r7, r7, r3
	uxth	r2, r2
	uxth	lr, lr
	eor	r2, r2, lr
	vmov	ip, s6
	eor	lr, ip, r7
	eor	r9, r9, r2
	eor	fp, fp, lr
	eor	r9, r9, fp
	str	r9, [r4, #20]
	vmov	r9, s4
	vmov	r10, s7
	eor	r9, r9, r10
	eor	r9, r9, r6
	vmov	r6, s12
	eor	r9, r9, r6
	eor	r9, r9, r7
	vmov	r6, s21
	eor	r9, r9, r6
	eor	r9, r9, r8
	str	r9, [r4, #0]
	vmov	r8, s3
	vmov	r6, s17
	uxth	r0, r0
	uxth	r8, r8
	eor	r8, r8, r0
	vmov	r0, s28
	eor	r8, r8, r0
	vmov	r0, s13
	eor	r8, r8, lr
	eor	r8, r8, r0
	vmov	r0, s9
	vmov	r9, s23
	eor	r0, r0, r9
	eor	r8, r8, r0
	eor	r8, r8, r1
	str	r8, [r4, #44]
	vmov	s9, r0
	vmov	r1, s2
	vmov	r8, s11
	eor	r9, r1, r8
	eor	r9, r9, fp
	ldr	fp, [r4, #100]
	vmov	r1, s1
	uxth	fp, fp
	uxth	r10, r1
	eor	fp, fp, r6
	eor	r10, r10, fp
	eor	r9, r9, r10
	str	r9, [r4, #32]
	ldr	r9, [r4, #52]
	vmov	s3, r10
	uxth	r9, r9
	eor	r9, r9, r8
	vmov	r8, s16
	uxth	fp, r8
	eor	fp, fp, r9
	vmov	r9, s24
	eor	r5, r9, r5
	ldr	r1, [r4, #48]
	str	r6, [r4, #88]
	eors	r5, r5, r7
	vmov	r10, s26
	eor	r5, r5, r10
	vmov	r10, s20
	eor	r5, r5, r10
	eor	r5, r5, fp
	str	r5, [r4, #48]
	ldr	r5, [r4, #56]
	eor	r3, r3, r10
	eors	r5, r5, r7
	vmov	r0, s27
	eors	r5, r5, r0
	vmov	r0, s22
	eors	r5, r5, r0
	str	r5, [r4, #56]
	vmov	r0, s5
	uxth	r1, r1
	uxth	r9, r9
	eor	r1, r1, r9
	eor	r1, r1, r8
	eors	r1, r1, r0
	vmov	r5, s18
	eors	r1, r1, r5
	eor	r1, r1, lr
	eor	r1, r1, fp
	str	r1, [r4, #52]
	vmov	r5, s8
	vmov	r1, s15
	eors	r1, r1, r5
	eors	r1, r1, r0
	str	r0, [r4, #100]
	vmov	r6, s30
	eors	r1, r1, r6
	str	r1, [r4, #24]
	vmov	r0, s29
	eor	ip, ip, r0
	eors	r3, r3, r2
	vmov	r1, s0
	str	r5, [r4, #92]
	str	r7, [r4, #80]
	eor	r3, r3, ip
	vmov	r0, s9
	eors	r3, r3, r0
	vmov	r0, s7
	str	r0, [r4, #72]
	vmov	r0, s2
	str	r3, [r4, #16]
	uxth	r0, r0
	uxth	r1, r1
	eors	r0, r0, r1
	vmov	r1, s1
	eors	r0, r0, r1
	vmov	r1, s26
	eors	r0, r0, r1
	vmov	r1, s21
	eors	r0, r0, r1
	eor	r0, r0, ip
	vmov	r1, s3
	eors	r0, r0, r1
	str	r0, [r4, #36]
	add	r4, r4, #128
	ldr	r0, [r4, #4]
	ldr	r8, [r4, #28]
	ldr	r5, [r4, #32]
	ldr	r1, [r4, #68]
	ldr	r3, [r4, #96]
	eor	r2, r0, r1
	eor	r6, r5, r3
	eor	r7, r2, r6
	uxth	r9, r8
	ldr	r10, [r4, #92]
	ldr	r1, [r4, #112]
	vmov	s2, r6
	eor	r9, r9, r7
	uxth	fp, r10
	eor	fp, fp, r9
	ldr	r9, [r4, #88]
	ldr	lr, [r4, #24]
	vmov	s0, r0
	uxth	r0, lr
	uxth	ip, r9
	eor	r0, r0, ip
	eor	r0, r0, r8
	eor	r8, r8, r10
	eor	lr, lr, r9
	ldr	ip, [r4, #48]
	ldr	r6, [r4, #52]
	vmov	s1, r2
	eor	r2, ip, r1
	ldr	ip, [r4, #116]
	vmov	s3, r7
	eor	r7, r6, ip
	vmov	s4, ip
	ldr	r6, [r4, #0]
	ldr	ip, [r4, #64]
	vmov	s5, r1
	eor	r1, ip, r6
	eor	ip, r1, lr
	eor	r9, r7, ip
	vmov	s6, ip
	eor	ip, r2, r9
	vmov	s8, r7
	vmov	s7, r2
	ldr	r2, [r4, #84]
	ldr	r7, [r4, #20]
	vmov	s9, r6
	eor	r6, r7, r2
	eor	r7, r6, ip
	eors	r0, r0, r7
	eor	r0, r0, fp
	vmov	s10, fp
	str	r0, [r4, #28]
	ldr	fp, [r4, #120]
	vmov	s12, r2
	ldr	r0, [r4, #56]
	vmov	s11, ip
	eor	ip, r0, fp
	uxth	r0, r5
	uxth	r3, r3
	eors	r0, r0, r3
	ldr	r3, [r4, #36]
	ldr	r2, [r4, #76]
	eors	r0, r0, r3
	eor	r0, r0, ip
	vmov	s13, fp
	ldr	r5, [r4, #12]
	vmov	s14, r9
	eor	fp, r5, r2
	eor	r9, r6, fp
	vmov	s15, fp
	uxth	fp, r3
	str	r6, [r4, #84]
	eor	r0, r0, r9
	eor	fp, fp, lr
	vmov	s16, lr
	ldr	lr, [r4, #100]
	vmov	s17, r7
	uxth	r7, lr
	eor	r7, r7, fp
	eors	r0, r0, r7
	str	r0, [r4, #36]
	vmov	s18, r7
	ldr	r0, [r4, #124]
	ldr	r6, [r4, #60]
	eor	r3, r3, lr
	eor	fp, r6, r0
	vmov	s19, r0
	ldr	r0, [r4, #72]
	ldr	r7, [r4, #8]
	str	fp, [r4, #124]
	eor	r6, r7, r0
	str	r6, [r4, #72]
	vmov	s21, ip
	vmov	s20, r6
	eor	r10, r6, r8
	eor	r6, fp, ip
	eor	ip, r10, r6
	uxth	r7, r7
	uxth	lr, r0
	eor	r7, r7, lr
	eors	r7, r7, r5
	eors	r7, r7, r1
	uxth	r5, r5
	uxth	r2, r2
	eors	r5, r5, r2
	eors	r7, r7, r3
	eors	r7, r7, r5
	eor	r7, r7, ip
	vmov	r2, s5
	str	r7, [r4, #12]
	eor	r7, r2, r1
	vmov	s22, r1
	ldr	r2, [r4, #16]
	eor	r7, r7, r9
	vmov	lr, s3
	eor	r7, r7, lr
	vmov	s23, ip
	ldr	r1, [r4, #80]
	vmov	s24, r2
	eor	ip, r2, r1
	ldr	r2, [r4, #52]
	eor	r1, ip, r10
	uxth	r2, r2
	eors	r2, r2, r1
	vmov	s25, r1
	vmov	r1, s4
	vmov	s26, r5
	uxth	r5, r1
	eors	r5, r5, r2
	ldr	r2, [r4, #48]
	eors	r7, r7, r5
	str	r7, [r4, #48]
	vmov	r7, s2
	vmov	s28, r5
	ldr	r5, [r4, #80]
	vmov	s27, r2
	ldr	r1, [r4, #104]
	str	r7, [r4, #96]
	uxth	r2, r1
	ldr	r1, [r4, #108]
	vmov	s29, r5
	str	ip, [r4, #80]
	str	r8, [r4, #92]
	vmov	s30, r8
	vmov	r8, s20
	eor	r8, r8, ip
	vmov	s20, ip
	ldr	ip, [r4, #40]
	vmov	s31, r6
	uxth	r5, ip
	eors	r5, r5, r2
	ldr	r2, [r4, #44]
	eor	r10, ip, r10
	eors	r5, r5, r2
	eors	r5, r5, r6
	vmov	r6, s17
	eors	r5, r5, r6
	uxth	r6, r2
	uxth	lr, r1
	eors	r2, r2, r1
	eor	r6, r6, lr
	eor	r5, r5, r8
	eors	r5, r5, r6
	str	r5, [r4, #44]
	vmov	lr, s8
	ldr	r1, [r4, #68]
	eor	r10, r10, fp
	vmov	r5, s14
	eor	r10, r10, r5
	vmov	r5, s1
	eor	r10, r10, r6
	eor	r6, r5, r9
	eor	r10, r10, r6
	str	r10, [r4, #40]
	uxth	r1, r1
	vmov	s14, r6
	vmov	r10, s9
	eor	r6, r10, lr
	eors	r6, r6, r7
	str	lr, [r4, #116]
	ldr	r10, [r4, #60]
	eor	r6, r6, r8
	vmov	r7, s0
	uxth	r8, r7
	eors	r1, r1, r2
	eor	r8, r8, r1
	eor	r6, r6, r8
	vmov	r1, s15
	str	r6, [r4, #0]
	eors	r0, r0, r1
	vmov	s2, r8
	eor	r0, r0, fp
	vmov	r6, s6
	str	r3, [r4, #100]
	eors	r0, r0, r6
	vmov	fp, s3
	eor	r0, r0, fp
	vmov	r8, s26
	eor	r0, r0, r8
	str	r0, [r4, #8]
	ldr	r0, [r4, #104]
	vmov	r7, s25
	eor	ip, ip, r0
	vmov	r0, s13
	eor	r8, r0, r5
	eor	r8, r8, r7
	vmov	r0, s19
	str	r5, [r4, #68]
	uxth	r1, r0
	uxth	r10, r10
	eor	r10, r10, r1
	eor	r8, r8, ip
	ldr	r1, [r4, #56]
	eor	r8, r8, r10
	vmov	s26, r10
	str	r8, [r4, #56]
	ldr	r8, [r4, #32]
	vmov	r10, s31
	eor	r8, r8, r7
	eor	r8, r8, r10
	vmov	r10, s18
	eor	r8, r8, r10
	ldr	r10, [r4, #20]
	eor	r9, r9, ip
	eor	lr, lr, r3
	eor	r9, lr, r9
	str	ip, [r4, #104]
	vmov	ip, s27
	str	r8, [r4, #32]
	vmov	r5, s12
	uxth	r8, r5
	str	r2, [r4, #108]
	eor	r8, r8, fp
	uxth	r10, r10
	eor	r10, r10, r8
	vmov	r8, s24
	eor	fp, r8, r10
	vmov	s1, r9
	eor	fp, fp, r9
	vmov	r9, s23
	eor	fp, fp, r9
	vmov	r9, s21
	str	fp, [r4, #16]
	vmov	fp, s5
	str	r9, [r4, #120]
	uxth	fp, fp
	uxth	ip, ip
	eor	ip, ip, fp
	vmov	fp, s4
	eor	ip, ip, fp
	eor	ip, ip, r6
	eor	ip, ip, r3
	vmov	r3, s28
	eor	ip, ip, r3
	vmov	r3, s15
	vmov	fp, s29
	str	r3, [r4, #76]
	vmov	r3, s7
	str	ip, [r4, #52]
	uxth	fp, fp
	uxth	r8, r8
	eor	r8, r8, fp
	eor	r8, r8, r5
	eor	r8, r8, r9
	eor	r8, r8, r2
	str	r3, [r4, #112]
	eor	r8, r8, r7
	vmov	r5, s11
	eor	r8, r8, r5
	eor	r8, r8, r10
	vmov	r5, s13
	str	r8, [r4, #20]
	uxth	r5, r5
	uxth	r1, r1
	eors	r1, r1, r5
	eors	r1, r1, r0
	vmov	r0, s30
	eors	r1, r1, r0
	eors	r1, r1, r6
	eors	r1, r1, r2
	vmov	r2, s26
	eors	r1, r1, r2
	vmov	r2, s14
	eors	r1, r1, r2
	str	r1, [r4, #60]
	ldr	r2, [r4, #64]
	vmov	r1, s22
	str	r1, [r4, #64]
	ldr	r1, [r4, #88]
	uxth	r2, r2
	eors	r1, r1, r0
	vmov	r0, s20
	eors	r1, r1, r0
	eor	r1, r1, lr
	vmov	r0, s10
	eors	r1, r1, r0
	str	r1, [r4, #24]
	vmov	r0, s9
	uxth	r0, r0
	eors	r0, r0, r2
	vmov	r1, s0
	eors	r0, r0, r1
	eors	r0, r0, r3
	vmov	r1, s1
	eors	r0, r0, r1
	vmov	r1, s2
	eors	r0, r0, r1
	str	r0, [r4, #4]
	vmov	r0, s16
	str	r0, [r4, #88]
	add	r4, r4, #128
	ldr	r1, [r4, #80]
	ldr	r0, [r4, #16]
	ldr	ip, [r4, #68]
	eor	r2, r0, r1
	ldr	fp, [r4, #4]
	ldr	r9, [r4, #116]
	eor	lr, fp, ip
	ldr	r8, [r4, #52]
	ldr	r5, [r4, #28]
	eor	r10, r8, r9
	ldr	r3, [r4, #92]
	eor	r0, r10, lr
	eor	r6, r5, r3
	eor	r7, r6, r2
	vmov	s0, r1
	eor	r1, r0, r7
	vmov	s2, r7
	vmov	s5, r6
	ldr	r6, [r4, #72]
	vmov	s1, r9
	ldr	r8, [r4, #24]
	ldr	r7, [r4, #36]
	eor	r9, r8, r1
	vmov	s3, r1
	vmov	s6, r10
	ldr	fp, [r4, #8]
	ldr	r1, [r4, #100]
	eor	r10, fp, r6
	vmov	s4, lr
	eor	lr, r7, r1
	ldr	fp, [r4, #84]
	vmov	s7, r6
	eor	r6, r10, lr
	vmov	s8, lr
	vmov	s13, r10
	ldr	lr, [r4, #20]
	vmov	s9, ip
	eor	ip, lr, fp
	vmov	s10, fp
	eor	fp, ip, r6
	vmov	s11, r6
	eor	r9, r9, fp
	ldr	lr, [r4, #96]
	ldr	r6, [r4, #32]
	vmov	s12, fp
	eor	fp, r6, lr
	uxth	r10, r3
	uxth	r5, r5
	eor	r5, r5, r10
	eor	r5, fp, r5
	ldr	r10, [r4, #88]
	eor	r9, r9, r5
	str	r9, [r4, #24]
	uxth	r9, r8
	uxth	r7, r10
	eor	r9, r9, r7
	eor	r9, r9, r3
	eor	r8, r8, r10
	ldr	r7, [r4, #12]
	ldr	r3, [r4, #76]
	vmov	s14, r7
	eor	r10, r7, r3
	ldr	r7, [r4, #112]
	eor	r3, r8, r10
	eor	r9, r9, r2
	vmov	s16, r8
	vmov	s15, r10
	ldr	r10, [r4, #0]
	ldr	r8, [r4, #64]
	eor	r9, r9, r3
	vmov	s17, r3
	vmov	s18, r10
	eor	r3, r10, r8
	ldr	r10, [r4, #48]
	str	ip, [r4, #84]
	eor	r8, r10, r3
	vmov	s19, r10
	eor	r10, r7, r8
	vmov	s20, r8
	eor	r8, r0, r10
	eor	r9, r9, r8
	eor	r9, r9, r5
	str	r9, [r4, #28]
	uxth	r5, r6
	uxth	lr, lr
	eor	r5, r5, lr
	eors	r5, r5, r1
	str	r2, [r4, #80]
	ldr	r9, [r4, #40]
	eor	r5, r5, fp
	vmov	s21, r8
	ldr	lr, [r4, #104]
	vmov	s22, r0
	eor	r8, r9, lr
	vmov	r6, s17
	eor	r0, ip, r6
	eor	r5, r5, r8
	vmov	s23, ip
	ldr	ip, [r4, #36]
	uxth	r1, r1
	uxth	ip, ip
	eor	ip, ip, r1
	vmov	r1, s13
	eors	r5, r5, r0
	str	r1, [r4, #72]
	eor	r5, r5, ip
	str	r5, [r4, #36]
	vmov	s24, ip
	eor	r5, r3, fp
	uxth	r1, r9
	uxth	lr, lr
	ldr	ip, [r4, #44]
	eor	r1, r1, lr
	eor	r1, r1, ip
	eors	r1, r1, r5
	vmov	s25, r5
	vmov	s26, r7
	ldr	r5, [r4, #108]
	uxth	lr, ip
	uxth	r7, r5
	eor	lr, lr, r7
	vmov	r7, s16
	eors	r2, r2, r7
	vmov	r7, s12
	eors	r7, r7, r2
	eor	r1, r1, lr
	eors	r1, r1, r7
	str	r1, [r4, #44]
	ldr	r1, [r4, #64]
	vmov	r2, s18
	vmov	s12, r7
	uxth	r1, r1
	uxth	r7, r2
	eors	r7, r7, r1
	vmov	r6, s6
	eor	r2, r6, r10
	vmov	r1, s9
	eors	r7, r7, r1
	eors	r7, r7, r0
	vmov	r6, s11
	eors	r7, r7, r2
	vmov	s27, r2
	eor	r2, r6, r8
	eor	ip, ip, r5
	eor	r5, ip, r2
	str	fp, [r4, #96]
	str	r8, [r4, #104]
	vmov	s28, r5
	eors	r7, r7, r5
	ldr	r5, [r4, #4]
	uxth	r1, r1
	uxth	r5, r5
	eors	r5, r5, r1
	vmov	r1, s5
	eors	r7, r7, r5
	str	r7, [r4, #4]
	vmov	r7, s4
	eors	r0, r0, r1
	eor	r9, r9, r3
	eor	r9, r9, r7
	eor	r9, r9, r6
	eor	r9, r9, r0
	eor	r9, r9, lr
	str	r9, [r4, #40]
	str	r3, [r4, #64]
	vmov	r3, s16
	vmov	s9, r0
	ldr	r0, [r4, #56]
	vmov	r6, s18
	vmov	r8, s17
	eor	r6, r6, r8
	vmov	r9, s3
	eor	r6, r6, r9
	eor	fp, fp, ip
	eor	r6, r6, fp
	eors	r6, r6, r5
	vmov	r5, s2
	str	r6, [r4, #0]
	vmov	r6, s26
	uxth	lr, r6
	vmov	s2, ip
	vmov	r9, s19
	uxth	ip, r9
	eor	ip, ip, lr
	vmov	lr, s1
	eor	ip, ip, lr
	ldr	r6, [r4, #120]
	str	r1, [r4, #92]
	eor	r9, r0, r6
	eor	ip, ip, r9
	eor	ip, ip, r10
	eors	r5, r5, r3
	ldr	r10, [r4, #52]
	str	r3, [r4, #88]
	eor	ip, ip, r5
	uxth	lr, lr
	vmov	r6, s13
	uxth	r10, r10
	eor	lr, lr, r6
	eor	r10, r10, lr
	eor	ip, ip, r10
	str	ip, [r4, #52]
	vmov	ip, s0
	vmov	s1, r10
	eor	r8, ip, r8
	vmov	lr, s22
	eor	r8, r8, lr
	ldr	lr, [r4, #60]
	ldr	r10, [r4, #124]
	vmov	s11, r0
	eor	r0, lr, r10
	eor	r10, r9, r0
	vmov	s17, r0
	eor	r8, r8, r10
	vmov	r0, s25
	eor	r8, r8, r0
	eor	r8, r8, r2
	ldr	r2, [r4, #20]
	vmov	s18, r10
	vmov	r0, s10
	uxth	r2, r2
	uxth	r10, r0
	eor	r2, r2, r10
	ldr	r10, [r4, #16]
	eor	r8, r8, r2
	str	r8, [r4, #16]
	ldr	r8, [r4, #120]
	str	r9, [r4, #120]
	uxth	ip, ip
	uxth	r10, r10
	eor	r10, r10, ip
	eor	r10, r10, r0
	eor	r10, r10, r6
	eor	r10, r10, r1
	eor	r10, r10, r9
	vmov	r0, s27
	eor	r10, r10, r0
	eor	r10, r10, fp
	eor	r10, r10, r2
	str	r10, [r4, #20]
	ldr	r0, [r4, #32]
	str	r7, [r4, #68]
	eors	r0, r0, r5
	vmov	r1, s28
	eors	r0, r0, r1
	vmov	r1, s24
	eors	r0, r0, r1
	str	r0, [r4, #32]
	ldr	r5, [r4, #8]
	vmov	r1, s26
	vmov	r0, s19
	eors	r0, r0, r1
	str	r0, [r4, #112]
	vmov	r0, s8
	str	r0, [r4, #100]
	vmov	r0, s11
	uxth	r1, r0
	uxth	r8, r8
	eor	r1, r1, r8
	eor	r1, r1, lr
	vmov	r2, s9
	vmov	r8, s7
	eors	r1, r1, r2
	vmov	r3, s21
	eors	r1, r1, r3
	ldr	r3, [r4, #124]
	uxth	lr, lr
	uxth	r3, r3
	eor	lr, lr, r3
	eor	r1, r1, lr
	str	r1, [r4, #60]
	ldr	r3, [r4, #76]
	vmov	r1, s15
	str	r1, [r4, #76]
	uxth	r9, r8
	uxth	r5, r5
	eor	r5, r5, r9
	vmov	r9, s14
	eor	r5, r5, r9
	eors	r5, r5, r7
	vmov	r7, s18
	eors	r5, r5, r7
	vmov	r10, s12
	eor	r5, r5, r10
	uxth	r3, r3
	uxth	r9, r9
	eor	r9, r9, r3
	vmov	r3, s17
	eor	r5, r5, r9
	str	r5, [r4, #12]
	vmov	r5, s6
	str	r3, [r4, #124]
	eor	r8, r8, r3
	vmov	r3, s25
	eor	r8, r8, r3
	eor	r8, r8, r2
	vmov	r2, s2
	str	r2, [r4, #108]
	eor	r8, r8, r9
	str	r5, [r4, #116]
	eors	r0, r0, r6
	vmov	r2, s3
	eors	r0, r0, r2
	eor	r0, r0, lr
	str	r0, [r4, #56]
	vmov	r0, s23
	eors	r1, r1, r0
	vmov	r0, s20
	eors	r1, r1, r0
	eors	r1, r1, r2
	str	r8, [r4, #8]
	vmov	r0, s1
	eors	r1, r1, r7
	eors	r1, r1, r0
	str	r1, [r4, #48]
	add	r4, r4, #128
	ldr	ip, [r4, #84]
	ldr	r6, [r4, #88]
	ldr	fp, [r4, #20]
	ldr	r5, [r4, #24]
	vmov	s3, ip
	eor	lr, fp, ip
	eor	r7, r5, r6
	ldr	r2, [r4, #32]
	ldr	ip, [r4, #36]
	ldr	r0, [r4, #96]
	vmov	s22, lr
	ldr	r8, [r4, #108]
	uxth	r3, r2
	vmov	s0, r6
	ldr	r5, [r4, #12]
	vmov	s13, r8
	uxth	r1, r0
	eors	r3, r3, r1
	ldr	r1, [r4, #100]
	eors	r0, r0, r2
	ldr	r9, [r4, #44]
	eor	r6, lr, r0
	eor	r10, r9, r8
	ldr	r2, [r4, #76]
	vmov	s28, r10
	eor	fp, r5, r2
	eors	r3, r3, r1
	vmov	s1, r0
	vmov	s6, r2
	eor	r0, fp, r6
	vmov	s9, r6
	vmov	s8, r7
	uxth	r5, ip
	vmov	s2, r0
	eors	r3, r3, r7
	eor	r3, r3, r10
	eors	r3, r3, r0
	eor	ip, ip, r1
	vmov	s18, ip
	uxth	r0, r1
	vmov	s24, fp
	eors	r5, r5, r0
	vmov	s4, r5
	eors	r3, r3, r5
	str	r3, [r4, #36]
	ldr	r0, [r4, #116]
	ldr	r3, [r4, #52]
	vmov	s5, r0
	eor	r5, r3, r0
	eor	r1, lr, ip
	ldr	r0, [r4, #0]
	ldr	r3, [r4, #64]
	str	r5, [r4, #116]
	eor	r2, r0, r3
	eor	r9, r7, r2
	uxth	r3, r3
	vmov	s12, r9
	ldr	r7, [r4, #112]
	vmov	s7, r2
	ldr	r2, [r4, #48]
	vmov	s17, r5
	eor	r6, r2, r7
	ldr	r7, [r4, #104]
	vmov	s10, r2
	vmov	s11, r6
	eor	r2, r9, r6
	eor	r6, r5, r2
	ldr	r9, [r4, #40]
	ldr	r5, [r4, #92]
	vmov	s27, r6
	vmov	s25, r2
	vmov	s14, r7
	eor	r8, r9, r7
	uxth	r9, r0
	eor	r9, r9, r3
	vmov	s15, r8
	ldr	r0, [r4, #4]
	ldr	r7, [r4, #68]
	eor	r9, r9, r7
	eor	r9, r9, r8
	eor	r9, r9, r6
	uxth	r3, r7
	uxth	r8, r0
	eor	r3, r3, r10
	eor	r8, r8, r3
	vmov	s16, r8
	ldr	r10, [r4, #40]
	eors	r0, r0, r7
	eor	r9, r9, r1
	ldr	r7, [r4, #28]
	eor	r9, r9, r8
	eor	ip, r7, r5
	ldr	r3, [r4, #56]
	str	r9, [r4, #4]
	uxth	r10, r10
	ldr	r9, [r4, #120]
	vmov	s19, r7
	uxth	r7, r9
	eor	r8, r3, r9
	uxth	r3, r3
	eor	r5, ip, r0
	str	r0, [r4, #68]
	vmov	s26, ip
	eors	r3, r3, r7
	vmov	s21, r5
	ldr	r7, [r4, #124]
	vmov	s20, r9
	eors	r3, r3, r7
	eor	r3, r3, lr
	eor	r3, r3, fp
	eors	r3, r3, r5
	uxth	r9, r7
	ldr	fp, [r4, #80]
	eors	r3, r3, r2
	ldr	r2, [r4, #16]
	ldr	r5, [r4, #60]
	str	r8, [r4, #120]
	uxth	lr, r5
	eors	r5, r5, r7
	eor	lr, lr, r9
	ldr	r9, [r4, #8]
	ldr	r7, [r4, #12]
	vmov	s30, r8
	eor	ip, r2, fp
	str	ip, [r4, #80]
	vmov	s23, lr
	eor	r3, r3, lr
	str	r3, [r4, #60]
	ldr	r3, [r4, #72]
	uxth	r7, r7
	eor	lr, r9, r3
	vmov	s29, lr
	eor	r6, lr, ip
	vmov	lr, s14
	uxth	r2, lr
	uxth	r3, r3
	eor	r10, r10, r2
	vmov	r2, s13
	vmov	lr, s9
	eor	r10, r10, r2
	eor	r10, r10, r6
	eor	r10, r10, lr
	str	r5, [r4, #124]
	uxth	r2, r2
	vmov	lr, s12
	vmov	s13, fp
	eor	r2, r2, lr
	ldr	lr, [r4, #44]
	uxth	lr, lr
	eor	lr, lr, r2
	eor	r10, r10, lr
	vmov	r2, s8
	str	r2, [r4, #88]
	str	r10, [r4, #44]
	uxth	r10, r9
	eor	r10, r10, r3
	vmov	r3, s6
	eor	r10, r10, r3
	vmov	s6, lr
	eor	r10, r10, r2
	uxth	r3, r3
	vmov	lr, s1
	eors	r7, r7, r3
	eor	r10, r10, r6
	eor	r10, r10, r8
	eors	r7, r7, r5
	ldr	r3, [r4, #16]
	vmov	s31, r7
	eor	r10, r10, r7
	vmov	r7, s25
	uxth	r3, r3
	eor	r10, r10, r1
	uxth	r1, fp
	str	r10, [r4, #12]
	vmov	fp, s28
	vmov	r10, s29
	str	fp, [r4, #108]
	eors	r3, r3, r1
	vmov	r1, s3
	eors	r3, r3, r1
	eor	r3, r3, r10
	str	r10, [r4, #72]
	eor	r3, r3, lr
	uxth	r1, r1
	eor	r3, r3, r8
	ldr	lr, [r4, #20]
	vmov	r8, s27
	eor	r3, r3, fp
	eor	r3, r3, r8
	ldr	fp, [r4, #24]
	uxth	lr, lr
	eor	lr, lr, r1
	eor	r3, r3, lr
	ldr	r1, [r4, #112]
	str	r3, [r4, #20]
	vmov	s3, lr
	vmov	r3, s10
	uxth	fp, fp
	uxth	lr, r3
	uxth	r1, r1
	vmov	r3, s26
	eor	lr, lr, r1
	vmov	r1, s5
	eor	lr, lr, r1
	eor	lr, lr, r3
	vmov	s5, r6
	eor	lr, lr, r7
	eor	lr, lr, r5
	ldr	r7, [r4, #52]
	uxth	r1, r1
	uxth	r7, r7
	eors	r7, r7, r6
	eors	r1, r1, r7
	eor	lr, lr, r1
	str	lr, [r4, #52]
	ldr	r7, [r4, #32]
	vmov	lr, s18
	eor	r7, r7, lr
	eor	r10, r10, lr
	str	lr, [r4, #100]
	eors	r7, r7, r6
	vmov	r6, s15
	eors	r7, r7, r6
	vmov	r6, s4
	eors	r7, r7, r6
	vmov	s4, r1
	vmov	r1, s0
	eor	r6, r2, r3
	eors	r7, r7, r6
	str	r7, [r4, #32]
	vmov	r7, s24
	str	r7, [r4, #76]
	uxth	r7, r1
	eor	fp, fp, r7
	vmov	r7, s19
	eor	fp, fp, r7
	eor	fp, fp, ip
	eor	fp, fp, r0
	vmov	r0, s2
	uxth	r7, r7
	eor	fp, fp, r0
	eor	r9, r9, r0
	eor	fp, fp, r8
	ldr	r8, [r4, #92]
	str	r3, [r4, #92]
	uxth	r8, r8
	eor	r9, r9, r6
	vmov	r6, s31
	vmov	r3, s1
	eor	r7, r7, r8
	str	r3, [r4, #96]
	eor	r9, r9, r6
	eor	fp, fp, r7
	vmov	r8, s17
	str	r9, [r4, #8]
	str	fp, [r4, #28]
	vmov	r6, s22
	vmov	fp, s9
	str	r6, [r4, #84]
	vmov	r9, s21
	eor	r1, r1, fp
	eor	r8, r8, r9
	eor	r1, r1, r8
	eor	r1, r1, r10
	eors	r1, r1, r7
	str	r1, [r4, #24]
	ldr	r7, [r4, #0]
	eor	r3, r3, r8
	eors	r7, r7, r2
	vmov	r2, s16
	vmov	r1, s7
	str	r1, [r4, #64]
	eor	r7, r7, ip
	eors	r7, r7, r3
	eors	r7, r7, r2
	vmov	r2, s10
	str	r7, [r4, #0]
	eors	r2, r2, r6
	vmov	r6, s30
	eors	r2, r2, r1
	vmov	r1, s24
	vmov	r7, s12
	eor	r2, r2, r8
	eors	r1, r1, r6
	vmov	r6, s4
	eors	r2, r2, r1
	eors	r2, r2, r6
	str	r2, [r4, #48]
	vmov	r2, s11
	str	r2, [r4, #112]
	vmov	r6, s13
	eors	r6, r6, r7
	eors	r6, r6, r5
	vmov	r5, s15
	eors	r6, r6, r5
	eor	r6, r6, r10
	eors	r6, r6, r1
	str	r5, [r4, #104]
	vmov	r1, s3
	eors	r6, r6, r1
	vmov	r1, s14
	eors	r6, r6, r3
	eor	r1, r1, r9
	eors	r1, r1, r0
	vmov	r0, s6
	eor	r1, r1, r10
	str	r6, [r4, #16]
	eors	r1, r1, r0
	vmov	r0, s20
	eors	r0, r0, r2
	str	r1, [r4, #40]
	vmov	r1, s5
	eors	r0, r0, r1
	vmov	r1, s23
	eor	r0, r0, r8
	eors	r0, r0, r1
	str	r0, [r4, #56]
	add	r4, r4, #128
	ldr	r0, [r4, #60]
	ldr	r1, [r4, #124]
	ldr	r3, [r4, #36]
	ldr	r8, [r4, #8]
	ldr	r5, [r4, #100]
	ldr	r10, [r4, #72]
	eor	r6, r3, r5
	eor	r2, r0, r1
	eor	r7, r6, r2
	uxth	r9, r8
	uxth	fp, r10
	eor	r9, r9, fp
	ldr	fp, [r4, #12]
	ldr	ip, [r4, #56]
	vmov	s2, r6
	eor	r8, r8, r10
	vmov	s0, r3
	ldr	lr, [r4, #120]
	eor	r9, r9, fp
	eor	r3, ip, lr
	vmov	s1, r3
	eor	r9, r9, r3
	ldr	r3, [r4, #76]
	uxth	r6, fp
	uxth	r5, r3
	eors	r6, r6, r5
	eor	r9, r9, r6
	eor	fp, fp, r3
	eor	r9, r9, r7
	vmov	s3, r7
	ldr	r7, [r4, #20]
	ldr	r5, [r4, #84]
	vmov	s5, r0
	eor	r1, r7, r5
	vmov	s4, r7
	ldr	r7, [r4, #0]
	ldr	r5, [r4, #64]
	vmov	s6, r7
	eor	r0, r7, r5
	vmov	s7, r1
	eor	r5, r1, r0
	ldr	r1, [r4, #80]
	ldr	r7, [r4, #16]
	vmov	s8, r0
	eor	r0, r7, r1
	eor	r7, r0, r5
	vmov	s9, r1
	vmov	s10, r0
	ldr	r0, [r4, #88]
	ldr	r1, [r4, #24]
	vmov	s11, ip
	eor	ip, r1, r0
	eor	r0, ip, r8
	eors	r0, r0, r7
	eor	r9, r9, r0
	str	r9, [r4, #12]
	ldr	r7, [r4, #4]
	vmov	s12, r0
	ldr	r9, [r4, #68]
	eor	r5, fp, r5
	eor	r0, r7, r9
	eors	r5, r5, r0
	eor	r3, ip, r5
	vmov	s13, fp
	ldr	fp, [r4, #92]
	ldr	r9, [r4, #28]
	vmov	s14, r7
	eor	r7, r9, fp
	vmov	s17, fp
	vmov	s15, ip
	ldr	fp, [r4, #32]
	vmov	s16, r3
	eor	ip, r7, r3
	ldr	r3, [r4, #96]
	uxth	lr, lr
	eor	r9, fp, r3
	eor	r10, r10, r9
	eor	r10, r10, r2
	eor	r10, r10, r6
	eor	r10, r10, ip
	ldr	r3, [r4, #124]
	str	r10, [r4, #8]
	vmov	r6, s11
	uxth	r10, r6
	eor	r10, r10, lr
	vmov	lr, s5
	eor	r10, r10, lr
	uxth	lr, lr
	uxth	r3, r3
	eor	lr, lr, r3
	eor	r10, r10, lr
	eor	r3, r7, r8
	eor	r10, r10, ip
	str	r10, [r4, #60]
	vmov	r10, s10
	str	r8, [r4, #72]
	eor	ip, r10, r3
	vmov	s5, r2
	vmov	s18, r3
	str	r10, [r4, #80]
	eor	r2, r0, ip
	eor	r6, r6, lr
	eors	r6, r6, r2
	str	r6, [r4, #56]
	ldr	r6, [r4, #68]
	str	r0, [r4, #68]
	vmov	s11, r6
	ldr	r0, [r4, #112]
	ldr	r3, [r4, #116]
	ldr	r8, [r4, #48]
	ldr	r6, [r4, #52]
	eor	lr, r8, r0
	vmov	s19, r7
	eor	r7, r6, r3
	str	lr, [r4, #112]
	vmov	s20, lr
	eor	lr, r8, ip
	vmov	s21, r5
	eor	lr, lr, r5
	str	r7, [r4, #116]
	uxth	r5, r6
	uxth	r3, r3
	eors	r5, r5, r3
	eor	lr, lr, r5
	str	lr, [r4, #48]
	eor	r3, r9, r7
	eor	lr, r1, r3
	vmov	s23, r9
	vmov	s22, r7
	vmov	r7, s2
	eor	lr, lr, r7
	eor	lr, lr, r2
	ldr	r2, [r4, #28]
	vmov	r9, s17
	uxth	r2, r2
	uxth	r7, r9
	eors	r2, r2, r7
	eor	lr, lr, r2
	vmov	r7, s15
	eor	ip, r7, ip
	str	lr, [r4, #24]
	vmov	r10, s8
	eor	lr, r10, ip
	uxth	r0, r0
	uxth	r8, r8
	eor	r8, r8, r0
	eor	r8, r8, r6
	eor	r8, r8, lr
	eor	r8, r8, r5
	ldr	r5, [r4, #100]
	vmov	r6, s0
	str	r8, [r4, #52]
	uxth	r8, r6
	uxth	r5, r5
	eor	r8, r8, r5
	eor	r0, fp, ip
	eor	r0, r0, r8
	str	r0, [r4, #32]
	vmov	r0, s9
	uxth	r5, r0
	ldr	r0, [r4, #16]
	vmov	s10, r8
	uxth	r0, r0
	eors	r0, r0, r5
	vmov	r5, s4
	eors	r0, r0, r5
	vmov	s26, ip
	vmov	ip, s1
	ldr	r6, [r4, #108]
	vmov	s24, fp
	ldr	r8, [r4, #44]
	vmov	r10, s20
	eor	fp, r8, r6
	vmov	s25, fp
	eor	r0, r0, fp
	eor	fp, r3, r10
	ldr	r10, [r4, #84]
	eor	r0, r0, fp
	uxth	r10, r10
	eor	r10, r10, ip
	uxth	r5, r5
	eor	r5, r5, r10
	vmov	r10, s19
	eors	r0, r0, r5
	eor	r0, r0, lr
	str	r0, [r4, #20]
	ldr	r0, [r4, #88]
	str	r10, [r4, #92]
	ldr	r10, [r4, #104]
	vmov	s19, r5
	str	r7, [r4, #88]
	ldr	r5, [r4, #40]
	uxth	lr, r10
	uxth	r7, r5
	eor	r7, r7, lr
	eor	r7, r7, r8
	eor	r10, r5, r10
	ldr	lr, [r4, #64]
	uxth	r8, r8
	uxth	r6, r6
	eor	r8, r8, r6
	eor	r7, r7, r8
	vmov	r6, s12
	eors	r7, r7, r6
	str	r7, [r4, #44]
	vmov	r6, s7
	str	r6, [r4, #84]
	uxth	r1, r1
	uxth	r0, r0
	eors	r1, r1, r0
	eor	r1, r1, r9
	vmov	r0, s16
	eors	r1, r1, r0
	eor	r1, r1, fp
	eors	r1, r1, r2
	str	r1, [r4, #28]
	vmov	r1, s6
	eor	r2, r1, r3
	vmov	r7, s26
	eors	r2, r2, r7
	vmov	r7, s14
	vmov	fp, s11
	uxth	r9, r7
	uxth	fp, fp
	eor	r9, r9, fp
	vmov	fp, s25
	eor	r9, fp, r9
	eor	r2, r2, r9
	str	r2, [r4, #0]
	vmov	r2, s18
	eors	r5, r5, r2
	eors	r5, r5, r0
	eor	r5, r5, r8
	str	r5, [r4, #40]
	vmov	r0, s2
	vmov	r5, s13
	vmov	r8, s8
	str	r8, [r4, #64]
	vmov	r8, s5
	str	r8, [r4, #124]
	vmov	r8, s15
	eor	r8, r8, r5
	str	r5, [r4, #76]
	eor	r6, r6, r8
	vmov	r8, s24
	ldr	r5, [r4, #96]
	str	r10, [r4, #104]
	str	r0, [r4, #100]
	str	ip, [r4, #120]
	uxth	r5, r5
	uxth	r8, r8
	eor	r8, r8, r5
	vmov	r5, s0
	eor	r8, r8, r5
	vmov	r5, s10
	eor	r8, r8, r5
	eor	r8, r8, r6
	vmov	r5, s23
	str	r5, [r4, #96]
	str	r8, [r4, #36]
	str	fp, [r4, #108]
	uxth	r1, r1
	uxth	lr, lr
	eor	r1, r1, lr
	vmov	r5, s22
	eors	r1, r1, r7
	eors	r1, r1, r5
	eors	r1, r1, r0
	vmov	r0, s20
	eors	r1, r1, r0
	vmov	r0, s9
	eor	r1, r1, r10
	eor	r1, r1, r9
	eors	r1, r1, r6
	str	r1, [r4, #4]
	vmov	r1, s21
	eors	r0, r0, r2
	eors	r0, r0, r1
	eors	r0, r0, r3
	vmov	r1, s3
	eor	r0, r0, r10
	eors	r0, r0, r1
	vmov	r1, s19
	eors	r0, r0, r1
	str	r0, [r4, #16]
	add	r4, r4, #128
	ldr	r0, [r4, #80]
	ldr	r5, [r4, #8]
	ldr	r1, [r4, #16]
	ldr	ip, [r4, #88]
	ldr	r8, [r4, #92]
	ldr	r9, [r4, #28]
	eor	r2, r1, r0
	ldr	r3, [r4, #72]
	eor	r10, r9, r8
	eor	r6, r5, r3
	eor	r7, r6, r2
	eor	fp, r10, r7
	ldr	lr, [r4, #24]
	vmov	s2, r0
	eor	r3, lr, ip
	vmov	s0, r7
	eor	r7, r3, fp
	vmov	s1, fp
	ldr	fp, [r4, #108]
	ldr	r0, [r4, #44]
	vmov	s5, r5
	eor	r1, r0, fp
	ldr	r5, [r4, #100]
	vmov	s8, r6
	ldr	lr, [r4, #52]
	vmov	s3, r7
	eor	r0, r1, r7
	vmov	s4, fp
	ldr	r7, [r4, #36]
	uxth	r8, r5
	uxth	fp, r7
	eor	fp, fp, r8
	ldr	r6, [r4, #116]
	ldr	r8, [r4, #32]
	eor	r5, lr, r6
	vmov	s6, r9
	eor	r9, r8, fp
	eor	r9, r9, r0
	str	r9, [r4, #32]
	ldr	r6, [r4, #76]
	vmov	s7, ip
	ldr	r9, [r4, #96]
	str	r3, [r4, #88]
	eor	ip, r8, r9
	vmov	s9, lr
	eor	lr, r5, ip
	vmov	s10, ip
	vmov	s12, r6
	ldr	ip, [r4, #12]
	vmov	s11, r10
	eor	r10, ip, r6
	ldr	r6, [r4, #0]
	vmov	s13, lr
	eor	ip, r6, r10
	eor	ip, ip, lr
	ldr	lr, [r4, #4]
	vmov	s14, r5
	uxth	r5, lr
	vmov	s15, lr
	vmov	s16, fp
	ldr	lr, [r4, #68]
	str	r2, [r4, #80]
	uxth	fp, lr
	eor	r5, r5, fp
	eor	ip, ip, r5
	eor	ip, ip, r0
	str	ip, [r4, #0]
	ldr	r0, [r4, #64]
	ldr	ip, [r4, #20]
	eor	r2, r0, r6
	str	r2, [r4, #64]
	ldr	fp, [r4, #84]
	vmov	s17, r5
	eor	r5, ip, fp
	eor	fp, r3, r5
	vmov	s19, ip
	ldr	ip, [r4, #104]
	vmov	s18, r5
	ldr	r5, [r4, #40]
	vmov	s20, r3
	eor	r3, r5, ip
	eor	r5, fp, r3
	eors	r5, r5, r1
	vmov	s23, r1
	uxth	r8, r8
	uxth	r9, r9
	eor	r8, r8, r9
	eor	r8, r8, r7
	vmov	r9, s16
	eor	r8, r8, r10
	eor	r8, r8, r9
	eor	r8, r8, r5
	str	r8, [r4, #36]
	ldr	r8, [r4, #120]
	vmov	s16, r3
	uxth	r9, r8
	vmov	s22, r8
	ldr	r3, [r4, #56]
	ldr	r1, [r4, #60]
	vmov	s21, ip
	uxth	ip, r3
	eor	ip, ip, r9
	ldr	r9, [r4, #124]
	vmov	r8, s14
	eor	ip, ip, r9
	uxth	r3, r9
	uxth	r9, r1
	eor	r9, r9, r3
	eor	ip, ip, r8
	vmov	s25, fp
	eor	ip, ip, r9
	vmov	s24, r9
	vmov	r3, s11
	eor	r9, r3, fp
	vmov	fp, s15
	eor	lr, fp, lr
	eor	r3, r2, lr
	vmov	s26, r2
	eor	r2, r10, r3
	vmov	s27, r3
	eor	r3, r2, r9
	eor	ip, ip, r3
	str	ip, [r4, #60]
	ldr	ip, [r4, #100]
	vmov	s28, r3
	eor	r7, r7, ip
	vmov	ip, s8
	eor	r3, ip, r7
	uxth	r0, r0
	uxth	r6, r6
	eors	r6, r6, r0
	eor	r6, r6, fp
	ldr	fp, [r4, #48]
	ldr	r0, [r4, #112]
	eor	r6, r6, r8
	eor	ip, fp, r0
	eor	r6, r6, ip
	eors	r6, r6, r3
	vmov	s15, r3
	vmov	r3, s17
	eors	r6, r6, r3
	eors	r6, r6, r5
	ldr	r3, [r4, #24]
	str	r6, [r4, #4]
	vmov	r5, s7
	uxth	r6, r5
	uxth	r3, r3
	vmov	r5, s20
	eors	r3, r3, r6
	vmov	r6, s6
	eors	r3, r3, r6
	eors	r3, r3, r5
	vmov	s17, r2
	vmov	r5, s13
	eors	r3, r3, r2
	eor	r2, r5, ip
	ldr	r5, [r4, #92]
	vmov	s30, ip
	uxth	r6, r6
	uxth	r5, r5
	eors	r6, r6, r5
	eors	r3, r3, r2
	eors	r3, r3, r6
	str	r3, [r4, #28]
	vmov	s6, r6
	vmov	r6, s10
	vmov	r3, s5
	eor	r5, r3, lr
	vmov	s20, lr
	eor	r5, r5, r10
	ldr	lr, [r4, #124]
	vmov	s31, r10
	eor	r1, r1, lr
	eors	r5, r5, r6
	eors	r5, r5, r1
	eor	r5, r5, r9
	ldr	r9, [r4, #12]
	vmov	s29, fp
	vmov	lr, s12
	uxth	r9, r9
	uxth	fp, lr
	eor	r9, r9, fp
	eor	r5, r5, r9
	str	r5, [r4, #8]
	ldr	r5, [r4, #16]
	vmov	fp, s2
	uxth	r0, fp
	uxth	r5, r5
	eors	r5, r5, r0
	vmov	r0, s19
	eors	r5, r5, r0
	vmov	fp, s26
	eor	r5, r5, fp
	vmov	ip, s0
	vmov	fp, s23
	eor	r5, r5, ip
	eor	r5, r5, fp
	ldr	fp, [r4, #56]
	vmov	r10, s22
	eor	fp, fp, r10
	eor	r5, r5, fp
	eors	r5, r5, r2
	ldr	r2, [r4, #84]
	str	fp, [r4, #120]
	vmov	r10, s25
	eor	ip, ip, r10
	str	r7, [r4, #100]
	ldr	r10, [r4, #72]
	eor	r7, r7, ip
	ldr	ip, [r4, #44]
	uxth	r0, r0
	uxth	r2, r2
	eors	r0, r0, r2
	vmov	r2, s18
	eors	r5, r5, r0
	str	r5, [r4, #20]
	ldr	r5, [r4, #116]
	str	r8, [r4, #116]
	vmov	r8, s11
	str	r6, [r4, #96]
	str	r2, [r4, #84]
	str	r8, [r4, #92]
	str	r1, [r4, #124]
	eor	fp, r1, fp
	uxth	r10, r10
	uxth	r3, r3
	eor	r3, r3, r10
	eor	r3, r3, lr
	vmov	r10, s27
	eor	r3, r3, r10
	eor	r3, r3, fp
	eor	r3, r3, r9
	eors	r3, r3, r7
	str	r3, [r4, #12]
	vmov	r3, s31
	str	r3, [r4, #76]
	vmov	r3, s8
	str	r3, [r4, #72]
	vmov	r9, s21
	eor	r3, r9, r3
	eors	r3, r3, r6
	vmov	r6, s28
	eors	r3, r3, r6
	vmov	r6, s4
	uxth	r10, r6
	uxth	ip, ip
	eor	ip, ip, r10
	ldr	r10, [r4, #40]
	eor	r3, r3, ip
	str	r3, [r4, #40]
	uxth	r10, r10
	uxth	r9, r9
	eor	r10, r10, r9
	eor	r10, r10, r6
	vmov	r3, s26
	eor	r10, r10, r3
	eor	r10, r10, ip
	eor	r10, r10, r7
	ldr	r7, [r4, #112]
	vmov	r6, s30
	str	r6, [r4, #112]
	str	r10, [r4, #44]
	vmov	r9, s9
	uxth	r5, r5
	uxth	r10, r9
	eor	r10, r10, r5
	vmov	r5, s29
	uxth	ip, r5
	uxth	r7, r7
	eor	ip, ip, r7
	eor	ip, ip, r9
	eor	ip, ip, r3
	vmov	r7, s23
	str	r7, [r4, #108]
	eors	r5, r5, r1
	vmov	r7, s17
	eors	r2, r2, r7
	vmov	r1, s1
	eors	r5, r5, r1
	eor	r5, r5, r10
	eors	r5, r5, r2
	str	r5, [r4, #48]
	vmov	r5, s16
	eor	ip, ip, fp
	vmov	r3, s3
	eor	ip, ip, r3
	eor	ip, ip, r10
	vmov	r3, s20
	vmov	r7, s7
	eors	r7, r7, r3
	eor	r7, r7, r8
	str	r3, [r4, #68]
	str	ip, [r4, #52]
	vmov	r8, s13
	vmov	r9, s15
	eor	r8, r8, r9
	str	r5, [r4, #104]
	eor	r7, r7, r8
	vmov	r9, s6
	eor	r7, r7, r9
	str	r7, [r4, #24]
	vmov	r7, s2
	eors	r7, r7, r5
	eor	r7, r7, fp
	eor	r7, r7, r8
	eors	r7, r7, r0
	eors	r7, r7, r2
	vmov	r0, s22
	eors	r0, r0, r3
	eors	r0, r0, r1
	str	r7, [r4, #16]
	eors	r0, r0, r6
	vmov	r1, s24
	eors	r0, r0, r1
	str	r0, [r4, #56]
	vpop	{s16-s31}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	ibtfy_gf2t16_s0_full_asm, .-ibtfy_gf2t16_s0_full_asm
