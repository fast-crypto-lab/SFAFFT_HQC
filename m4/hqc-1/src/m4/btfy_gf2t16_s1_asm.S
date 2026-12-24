	.cpu	cortex-m4
	.fpu	fpv4-sp-d16
	.align	2
	.global	btfy_gf2t16_s1_full_asm
	.syntax unified
	.type	btfy_gf2t16_s1_full_asm, %function
btfy_gf2t16_s1_full_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	ip, r0
	ldr	lr, [ip, #64]
	ldr	r2, [ip, #68]
	ldr	fp, [ip, #72]
	ldr	r10, [ip, #76]
	ldr	r3, [ip, #80]
	ldr	r4, [ip, #84]
	ldr	r6, [ip, #88]
	ldr	r5, [ip, #92]
	ldr	r7, [ip, #116]
	ldr	r8, [ip, #120]
	vmov	s5, lr
	vmov	s4, r4
	ldr	r9, [ip, #104]
	ldr	r0, [ip, #108]
	ldr	r1, [ip, #112]
	vmov	s8, r0
	vmov	s0, r6
	ldr	r6, [ip, #96]
	vmov	s2, r8
	vmov	s12, r1
	ldr	r8, [ip, #124]
	vmov	s1, r6
	ldr	r6, [ip, #100]
	vmov	s3, r5
	vmov	s10, r6
	vmov	s9, r8
	eor	r5, r7, r4
	eor	r4, r2, r7
	eor	r4, r4, lr
	eor	lr, r10, fp
	vmov	s6, lr
	vmov	s7, r5
	eor	lr, r3, r5
	eor	r5, r0, r1
	vmov	s11, lr
	eor	r0, r6, r8
	ldr	r6, [ip, #4]
	ldr	lr, [ip, #8]
	eor	r1, r10, r3
	eor	r8, r9, r5
	vmov	s13, r1
	eor	r5, r5, r1
	eor	r1, r7, r10
	eor	r1, r1, r8
	eor	r1, r1, r0
	eor	r1, r1, lr
	str	r1, [ip, #8]
	eor	r1, r1, fp
	str	r1, [ip, #72]
	vmov	r1, s3
	eor	lr, r1, r0
	ldr	r1, [ip, #48]
	eor	r0, r9, r0
	eor	r4, r4, r0
	eor	r4, r4, r6
	str	r4, [ip, #4]
	eor	r4, r4, r2
	vmov	r6, s4
	str	r4, [ip, #68]
	eor	r4, r2, r8
	eor	r2, r2, r10
	vmov	s14, r2
	eor	r8, r6, r8
	eor	r2, r7, r5
	eor	r5, lr, r5
	eor	r2, r2, r1
	str	r2, [ip, #48]
	vmov	r1, s12
	vmov	s15, r5
	eor	lr, r4, lr
	eor	r2, r2, r1
	ldr	r5, [ip, #44]
	str	r2, [ip, #112]
	vmov	r2, s11
	eor	lr, lr, r2
	eor	lr, lr, r5
	vmov	r5, s8
	eor	r2, r9, r2
	str	lr, [ip, #44]
	eor	lr, lr, r5
	str	lr, [ip, #108]
	ldr	lr, [ip, #20]
	eor	r2, r2, lr
	str	r2, [ip, #20]
	eor	r2, r2, r6
	str	r2, [ip, #84]
	ldr	r2, [ip, #16]
	vmov	r6, s0
	eor	r2, r8, r2
	str	r2, [ip, #16]
	eor	r2, r2, r3
	str	r2, [ip, #80]
	ldr	r3, [ip, #52]
	vmov	r2, s6
	eor	r8, r8, r2
	eor	r8, r8, r3
	vmov	r3, s1
	str	r8, [ip, #52]
	eor	r8, r8, r7
	eor	r7, r3, r6
	str	r8, [ip, #116]
	vmov	r8, s2
	eor	r7, r7, r0
	eor	lr, r3, r8
	eor	r1, r1, lr
	eor	r1, r1, r0
	eor	r1, r1, r2
	ldr	r0, [ip, #12]
	vmov	r2, s7
	eor	r1, r1, r0
	str	r1, [ip, #12]
	eor	r1, r1, r10
	vmov	r10, s13
	str	r1, [ip, #76]
	eor	r0, r6, lr
	ldr	r1, [ip, #0]
	eor	lr, lr, r4
	eor	lr, lr, r1
	vmov	r1, s5
	str	lr, [ip, #0]
	eor	lr, lr, r1
	str	lr, [ip, #64]
	eor	r1, r1, r0
	ldr	lr, [ip, #32]
	eor	r0, fp, r0
	eor	r0, r0, r10
	eor	r2, r2, r1
	eor	r0, r0, r4
	ldr	r10, [ip, #36]
	vmov	r4, s15
	eor	r4, r4, r2
	eor	r0, r0, r10
	eor	r2, r5, r2
	str	r0, [ip, #36]
	ldr	r10, [ip, #40]
	eor	r4, r4, lr
	eor	r2, r2, r10
	str	r4, [ip, #32]
	eor	r4, r4, r3
	vmov	r3, s10
	str	r4, [ip, #96]
	vmov	r10, s3
	eor	r5, r5, r10
	str	r2, [ip, #40]
	eor	r0, r0, r3
	str	r0, [ip, #100]
	eor	r3, r3, r5
	eor	r7, r7, r5
	ldr	r0, [ip, #28]
	eor	r2, r2, r9
	eor	r7, r7, r0
	vmov	r0, s9
	str	r2, [ip, #104]
	str	r7, [ip, #28]
	eor	r9, r9, r0
	eor	r7, r7, r10
	eor	r9, r9, fp
	str	r7, [ip, #92]
	eor	r9, r9, r1
	ldr	r1, [ip, #56]
	ldr	r2, [ip, #60]
	eor	r9, r9, r1
	str	r9, [ip, #56]
	eor	r9, r9, r8
	eor	r8, r8, r3
	str	r9, [ip, #120]
	vmov	r1, s14
	eor	r1, r1, r8
	eor	r1, r1, r2
	str	r1, [ip, #60]
	eor	r1, r1, r0
	str	r1, [ip, #124]
	ldr	r0, [ip, #24]
	eor	r8, r8, r0
	str	r8, [ip, #24]
	eor	r8, r8, r6
	str	r8, [ip, #88]
	add	ip, ip, #128
	ldr	r2, [ip, #84]
	ldr	r3, [ip, #88]
	ldr	r4, [ip, #92]
	ldr	r5, [ip, #96]
	ldr	r6, [ip, #100]
	ldr	r7, [ip, #104]
	ldr	r8, [ip, #108]
	ldr	r9, [ip, #112]
	ldr	r10, [ip, #116]
	ldr	fp, [ip, #120]
	ldr	lr, [ip, #124]
	vmov	s0, fp
	vmov	s2, r10
	ldr	r10, [ip, #64]
	ldr	r0, [ip, #76]
	ldr	r1, [ip, #80]
	vmov	s3, r10
	vmov	s1, r2
	ldr	fp, [ip, #72]
	ldr	r10, [ip, #68]
	eor	r2, r7, fp
	eor	fp, r10, r3
	vmov	s4, r3
	eor	fp, fp, r2
	vmov	s6, r2
	eor	r2, r9, r1
	vmov	s8, r2
	eor	r3, r5, r8
	vmov	s5, r5
	eor	r5, r8, r0
	vmov	s7, r5
	vmov	s9, r6
	eor	r2, r6, lr
	eor	r6, r7, r2
	eor	r5, lr, r4
	vmov	s10, r6
	eor	r3, r3, r6
	ldr	r6, [ip, #28]
	eor	r3, r3, r6
	str	r3, [ip, #28]
	eor	r3, r3, r4
	eor	r4, r4, r2
	str	r3, [ip, #92]
	eor	r2, r8, r9
	eor	r3, r0, r2
	eor	r3, r1, r3
	eor	fp, fp, r3
	vmov	s11, fp
	eor	r4, r10, r4
	eor	r5, r5, r3
	ldr	r6, [ip, #48]
	ldr	fp, [ip, #20]
	eor	r3, r3, r6
	str	r3, [ip, #48]
	eor	r3, r3, r9
	str	r3, [ip, #112]
	vmov	r3, s2
	eor	r6, r7, r3
	eor	r6, r6, fp
	vmov	fp, s1
	str	r6, [ip, #20]
	eor	r6, r6, fp
	str	r6, [ip, #84]
	vmov	s1, r5
	eor	fp, r3, fp
	vmov	r6, s8
	eor	r6, r6, fp
	eor	r6, r6, r4
	ldr	r5, [ip, #44]
	eor	r6, r6, r5
	str	r6, [ip, #44]
	eor	r6, r6, r8
	str	r6, [ip, #108]
	vmov	r5, s7
	ldr	r6, [ip, #60]
	eor	r4, r5, r4
	eor	r4, r4, r6
	str	r4, [ip, #60]
	eor	r4, r4, lr
	str	r4, [ip, #124]
	vmov	r4, s6
	eor	r6, fp, r4
	eor	r6, r6, r5
	ldr	r5, [ip, #52]
	ldr	lr, [ip, #8]
	eor	r6, r6, r5
	str	r6, [ip, #52]
	eor	r6, r6, r3
	vmov	r5, s10
	str	r6, [ip, #116]
	eor	r3, r3, r5
	eor	r6, r2, r3
	eor	r6, r6, lr
	ldr	lr, [ip, #4]
	str	r6, [ip, #8]
	eor	r3, r3, lr
	str	r3, [ip, #4]
	eor	r3, r3, r10
	str	r3, [ip, #68]
	ldr	r3, [ip, #72]
	eor	r2, r7, r2
	eor	r6, r6, r3
	ldr	r3, [ip, #16]
	str	r6, [ip, #72]
	eor	r3, r2, r3
	str	r3, [ip, #16]
	eor	r3, r3, r1
	str	r3, [ip, #80]
	vmov	r3, s0
	vmov	r1, s5
	eor	r6, r1, r3
	eor	r9, r9, r6
	eor	r9, r9, r5
	ldr	r10, [ip, #0]
	eor	r2, r6, r2
	eor	r2, r2, r10
	str	r2, [ip, #0]
	vmov	r5, s3
	eor	r2, r2, r5
	str	r2, [ip, #64]
	ldr	r2, [ip, #12]
	eor	r9, r9, r2
	str	r9, [ip, #12]
	eor	r9, r9, r0
	vmov	r0, s4
	eor	r6, r0, r6
	eor	r5, r5, r6
	eor	fp, fp, r5
	eor	r4, r4, r5
	vmov	r2, s1
	str	r9, [ip, #76]
	eor	r2, r2, fp
	ldr	r5, [ip, #32]
	eor	r2, r2, r5
	ldr	r5, [ip, #40]
	str	r2, [ip, #32]
	eor	r2, r2, r1
	eor	fp, fp, r5
	str	fp, [ip, #40]
	str	r2, [ip, #96]
	eor	fp, fp, r7
	ldr	r1, [ip, #56]
	str	fp, [ip, #104]
	eor	r4, r4, r1
	str	r4, [ip, #56]
	eor	r4, r4, r3
	vmov	r1, s9
	eor	r3, r1, r3
	vmov	r2, s11
	eor	r8, r8, r3
	eor	r2, r2, r3
	ldr	r3, [ip, #24]
	str	r4, [ip, #120]
	eor	r8, r8, r3
	str	r8, [ip, #24]
	eor	r8, r8, r0
	ldr	r0, [ip, #36]
	str	r8, [ip, #88]
	eor	r2, r2, r0
	str	r2, [ip, #36]
	eor	r2, r2, r1
	str	r2, [ip, #100]
	add	ip, ip, #128
	ldr	r5, [ip, #64]
	ldr	r6, [ip, #68]
	ldr	r7, [ip, #72]
	ldr	r8, [ip, #76]
	ldr	r9, [ip, #80]
	ldr	r10, [ip, #84]
	ldr	fp, [ip, #88]
	ldr	lr, [ip, #92]
	ldr	r0, [ip, #96]
	ldr	r4, [ip, #100]
	ldr	r2, [ip, #104]
	ldr	r3, [ip, #108]
	vmov	s0, r5
	vmov	s2, r0
	vmov	s1, r6
	ldr	r6, [ip, #116]
	ldr	r0, [ip, #120]
	vmov	s3, r4
	ldr	r4, [ip, #124]
	ldr	r5, [ip, #112]
	vmov	s4, fp
	eor	r1, r3, fp
	eor	fp, r8, r3
	eor	fp, fp, r6
	vmov	s5, r6
	eor	r6, lr, r9
	eor	r1, r1, r6
	eor	fp, fp, r9
	vmov	s6, r10
	eor	r6, r10, r6
	eor	r10, r3, r4
	eor	r10, r10, lr
	vmov	s7, r10
	eor	r10, r8, r0
	vmov	s8, r8
	eor	r8, r7, r9
	vmov	s9, r10
	eor	r10, r2, r3
	eor	r3, r5, r4
	ldr	r9, [ip, #48]
	eor	fp, fp, r3
	eor	fp, fp, r9
	eor	r9, r3, r6
	str	fp, [ip, #48]
	eor	fp, fp, r5
	str	fp, [ip, #112]
	eor	r6, r2, r6
	eor	fp, r7, r4
	eor	r3, r7, r3
	vmov	r7, s3
	vmov	s10, r4
	eor	r4, r7, r0
	vmov	s11, r4
	eor	r1, r1, r4
	ldr	r4, [ip, #24]
	vmov	s12, r9
	eor	r1, r1, r4
	str	r1, [ip, #24]
	vmov	r4, s4
	eor	r1, r1, r4
	str	r1, [ip, #88]
	vmov	r1, s2
	eor	r9, r1, r4
	eor	r8, r8, r9
	vmov	r1, s5
	vmov	s4, r8
	eor	r4, r1, r4
	eor	r6, r6, r4
	ldr	r8, [ip, #20]
	eor	r6, r6, r8
	vmov	r8, s6
	str	r6, [ip, #20]
	eor	r6, r6, r8
	str	r6, [ip, #84]
	eor	r8, r8, r10
	vmov	s6, r10
	vmov	r6, s1
	eor	r10, r6, r2
	eor	fp, fp, r10
	vmov	s13, r10
	vmov	r10, s0
	eor	r6, r0, r10
	eor	r6, r6, r8
	eor	r6, r6, r4
	ldr	r4, [ip, #40]
	eor	r6, r6, r4
	str	r6, [ip, #40]
	eor	r6, r6, r2
	eor	r2, r2, r10
	str	r6, [ip, #104]
	eor	r2, r2, r3
	eor	r2, r2, r9
	ldr	r4, [ip, #56]
	vmov	r6, s7
	eor	r2, r2, r4
	str	r2, [ip, #56]
	eor	r2, r2, r0
	str	r2, [ip, #120]
	eor	r0, r5, lr
	eor	r4, r7, r1
	eor	r6, r6, r4
	eor	r4, r10, r4
	ldr	r2, [ip, #16]
	eor	r0, r0, r8
	eor	r0, r0, r2
	str	r0, [ip, #16]
	ldr	r2, [ip, #80]
	vmov	r10, s8
	eor	r0, r0, r2
	str	r0, [ip, #80]
	vmov	r0, s9
	eor	r2, r0, r9
	eor	r2, r2, r4
	eor	r4, r10, r4
	vmov	r10, s12
	eor	r2, r2, r10
	ldr	r10, [ip, #32]
	eor	fp, fp, r4
	eor	r2, r2, r10
	vmov	r10, s2
	str	r2, [ip, #32]
	eor	r2, r2, r10
	str	r2, [ip, #96]
	ldr	r2, [ip, #4]
	eor	fp, fp, r2
	str	fp, [ip, #4]
	vmov	r2, s1
	eor	fp, fp, r2
	eor	r2, r2, r0
	str	fp, [ip, #68]
	eor	r0, r0, r8
	eor	r0, r0, r3
	ldr	fp, [ip, #52]
	eor	r5, r5, r2
	eor	r0, r0, fp
	eor	r6, r6, r2
	str	r0, [ip, #52]
	eor	r0, r0, r1
	str	r0, [ip, #116]
	ldr	r0, [ip, #60]
	vmov	r2, s4
	eor	r6, r6, r0
	str	r6, [ip, #60]
	vmov	r0, s10
	eor	r6, r6, r0
	str	r6, [ip, #124]
	eor	r0, r7, r0
	eor	r0, r0, r8
	eor	r0, r0, r9
	ldr	r6, [ip, #28]
	eor	r2, r2, r5
	eor	r0, r0, r6
	str	r0, [ip, #28]
	eor	r0, r0, lr
	str	r0, [ip, #92]
	vmov	r0, s13
	vmov	r6, s12
	eor	r1, r1, r0
	eor	r1, r1, r6
	ldr	r6, [ip, #36]
	eor	r2, r2, r6
	str	r2, [ip, #36]
	eor	r2, r2, r7
	str	r2, [ip, #100]
	ldr	r2, [ip, #44]
	eor	r1, r1, r2
	str	r1, [ip, #44]
	ldr	r2, [ip, #108]
	eor	r1, r1, r2
	str	r1, [ip, #108]
	vmov	r1, s6
	eor	r2, r10, r1
	eor	r2, r2, r5
	ldr	r5, [ip, #0]
	eor	r10, r10, r3
	eor	r2, r2, r5
	eor	r1, r1, r3
	eor	r10, r10, r0
	vmov	r0, s11
	eor	r10, r10, r0
	vmov	r5, s0
	str	r2, [ip, #0]
	eor	r2, r2, r5
	str	r2, [ip, #64]
	ldr	r0, [ip, #8]
	eor	r1, r1, r4
	eor	r1, r1, r0
	ldr	r0, [ip, #12]
	str	r1, [ip, #8]
	eor	r10, r10, r0
	ldr	r0, [ip, #72]
	str	r10, [ip, #12]
	eor	r1, r1, r0
	vmov	r0, s8
	eor	r10, r10, r0
	str	r1, [ip, #72]
	str	r10, [ip, #76]
	add	ip, ip, #128
	ldr	r7, [ip, #64]
	ldr	r8, [ip, #68]
	ldr	r9, [ip, #72]
	ldr	r10, [ip, #76]
	ldr	fp, [ip, #80]
	ldr	lr, [ip, #84]
	ldr	r2, [ip, #88]
	ldr	r3, [ip, #92]
	ldr	r0, [ip, #96]
	ldr	r6, [ip, #100]
	vmov	s0, fp
	ldr	r4, [ip, #112]
	ldr	r5, [ip, #108]
	vmov	s2, r4
	vmov	s1, r5
	ldr	r5, [ip, #116]
	ldr	r4, [ip, #120]
	ldr	r1, [ip, #124]
	vmov	s3, r7
	ldr	fp, [ip, #104]
	vmov	s4, r10
	ldr	r7, [ip, #20]
	vmov	s5, r5
	eor	r10, fp, r5
	eor	r5, r3, r2
	eor	r5, r5, r10
	eor	r5, r5, r7
	str	r5, [ip, #20]
	eor	r5, r5, lr
	str	r5, [ip, #84]
	eor	r5, r1, lr
	eor	r7, r8, r6
	eor	lr, r4, lr
	eor	lr, lr, r10
	eor	r7, r7, r9
	eor	r7, r7, r2
	vmov	s6, r7
	eor	r10, r9, r10
	vmov	s7, r9
	eor	r7, r0, r5
	vmov	r9, s4
	vmov	s8, r8
	eor	r8, r9, r4
	vmov	s9, r4
	vmov	r9, s3
	eor	r4, r9, r2
	eor	lr, lr, r4
	ldr	r9, [ip, #40]
	vmov	s11, r1
	eor	lr, lr, r9
	str	lr, [ip, #40]
	eor	lr, lr, fp
	str	lr, [ip, #104]
	vmov	r9, s2
	eor	lr, r9, r8
	vmov	s10, lr
	eor	lr, r6, r1
	eor	r1, r0, fp
	eor	fp, fp, r3
	vmov	s12, fp
	vmov	fp, s1
	eor	r0, fp, r8
	eor	r0, r0, r5
	eor	r0, r0, r10
	vmov	s13, r8
	ldr	r8, [ip, #52]
	eor	r10, lr, r10
	eor	r0, r0, r8
	vmov	r8, s5
	str	r0, [ip, #52]
	eor	r0, r0, r8
	str	r0, [ip, #116]
	eor	r8, r8, r3
	eor	r7, r7, r8
	vmov	r0, s8
	vmov	s5, lr
	eor	lr, r6, fp
	eor	fp, r3, r5
	eor	r8, r0, r8
	eor	fp, fp, r1
	eor	r5, r5, r8
	vmov	s14, r5
	eor	r7, r7, r4
	eor	fp, fp, lr
	ldr	r5, [ip, #28]
	eor	fp, fp, r5
	str	fp, [ip, #28]
	eor	fp, fp, r3
	str	fp, [ip, #92]
	vmov	r3, s7
	eor	r5, r9, r3
	eor	r5, r5, r1
	eor	r5, r5, r4
	ldr	r4, [ip, #56]
	ldr	fp, [ip, #24]
	eor	r5, r5, r4
	str	r5, [ip, #56]
	vmov	r4, s9
	eor	r5, r5, r4
	str	r5, [ip, #120]
	vmov	r5, s0
	eor	r4, r4, r5
	eor	r4, r4, r2
	eor	r4, r4, lr
	eor	r4, r4, fp
	vmov	fp, s4
	eor	lr, fp, lr
	eor	lr, lr, r8
	str	r4, [ip, #24]
	eor	r4, r4, r2
	ldr	r8, [ip, #60]
	str	r4, [ip, #88]
	eor	lr, lr, r8
	vmov	r4, s10
	eor	r8, r5, r4
	str	lr, [ip, #60]
	vmov	r2, s11
	eor	lr, lr, r2
	str	lr, [ip, #124]
	vmov	lr, s6
	eor	r2, fp, r2
	eor	r7, r7, r8
	eor	lr, lr, r8
	ldr	r8, [ip, #36]
	eor	lr, lr, r8
	str	lr, [ip, #36]
	eor	lr, lr, r6
	ldr	r6, [ip, #32]
	str	lr, [ip, #100]
	eor	r7, r7, r6
	ldr	r6, [ip, #96]
	str	r7, [ip, #32]
	eor	r7, r7, r6
	str	r7, [ip, #96]
	ldr	r7, [ip, #4]
	eor	r6, fp, r10
	eor	r6, r6, r7
	str	r6, [ip, #4]
	eor	r6, r6, r0
	str	r6, [ip, #68]
	vmov	r6, s5
	eor	r0, r0, r1
	eor	r0, r0, r6
	eor	r0, r0, r4
	ldr	r4, [ip, #12]
	ldr	r7, [ip, #16]
	eor	r0, r0, r4
	str	r0, [ip, #12]
	eor	r0, r0, fp
	str	r0, [ip, #76]
	vmov	r0, s1
	vmov	r6, s13
	eor	r4, r0, r9
	eor	r6, r6, r4
	eor	r6, r6, r1
	vmov	r1, s12
	eor	r1, r1, r4
	eor	r1, r1, r7
	str	r1, [ip, #16]
	eor	r1, r1, r5
	str	r1, [ip, #80]
	ldr	r1, [ip, #0]
	eor	r5, r5, r4
	eor	r6, r6, r1
	vmov	r1, s14
	eor	r2, r2, r5
	eor	r1, r1, r5
	str	r6, [ip, #0]
	vmov	r5, s3
	eor	r6, r6, r5
	eor	r5, r5, r4
	ldr	r4, [ip, #48]
	str	r6, [ip, #64]
	eor	r2, r2, r4
	ldr	r4, [ip, #44]
	str	r2, [ip, #48]
	eor	r2, r2, r9
	eor	r1, r1, r4
	str	r1, [ip, #44]
	str	r2, [ip, #112]
	eor	r1, r1, r0
	eor	r5, r5, r10
	ldr	r2, [ip, #8]
	str	r1, [ip, #108]
	eor	r5, r5, r2
	str	r5, [ip, #8]
	eor	r5, r5, r3
	str	r5, [ip, #72]
	add	ip, ip, #128
	ldr	r0, [ip, #80]
	ldr	r1, [ip, #84]
	ldr	r2, [ip, #88]
	ldr	r3, [ip, #92]
	ldr	r4, [ip, #96]
	ldr	r5, [ip, #100]
	ldr	r6, [ip, #104]
	ldr	r7, [ip, #108]
	ldr	r8, [ip, #112]
	ldr	r9, [ip, #116]
	ldr	r10, [ip, #120]
	ldr	fp, [ip, #124]
	vmov	s0, r7
	vmov	s6, r10
	vmov	s3, r4
	ldr	r4, [ip, #72]
	ldr	r10, [ip, #68]
	vmov	s1, r2
	eor	r7, r9, r2
	vmov	s7, r10
	eor	r10, r4, r5
	eor	r2, r1, r3
	vmov	s2, r3
	ldr	r3, [ip, #76]
	ldr	lr, [ip, #20]
	vmov	s4, r3
	eor	r3, r6, fp
	vmov	s5, fp
	eor	r10, r10, r9
	ldr	fp, [ip, #64]
	vmov	s8, r5
	eor	r5, fp, r7
	eor	r7, r6, r7
	eor	r7, r7, lr
	str	r7, [ip, #20]
	eor	r7, r7, r1
	str	r7, [ip, #84]
	eor	r7, r8, fp
	eor	r10, r10, r3
	vmov	fp, s6
	eor	lr, r0, r2
	vmov	s9, r0
	eor	r2, fp, r2
	vmov	r0, s4
	vmov	s10, r2
	eor	r2, r0, r3
	vmov	s11, r2
	vmov	r2, s3
	eor	r3, r2, r3
	eor	r7, r7, r3
	eor	lr, r3, lr
	vmov	s12, r7
	eor	r3, r4, r3
	eor	r7, fp, r5
	vmov	s13, r4
	ldr	r4, [ip, #56]
	eor	r3, r3, r7
	eor	r3, r3, r4
	str	r3, [ip, #56]
	eor	r3, r3, fp
	str	r3, [ip, #120]
	eor	fp, r0, fp
	eor	r3, r8, fp
	eor	r3, r3, r5
	vmov	r5, s2
	eor	r3, r3, lr
	ldr	r4, [ip, #32]
	eor	r0, r6, r5
	eor	r3, r3, r4
	str	r3, [ip, #32]
	eor	r3, r3, r2
	str	r3, [ip, #96]
	vmov	r3, s0
	eor	r4, r3, r9
	eor	r4, r4, r1
	vmov	s6, r4
	ldr	r4, [ip, #4]
	eor	r1, r2, r1
	eor	r10, r10, r4
	vmov	r4, s7
	str	r10, [ip, #4]
	eor	r10, r10, r4
	str	r10, [ip, #68]
	vmov	s14, r9
	vmov	r4, s8
	eor	r9, r3, r4
	vmov	r4, s10
	eor	r1, r1, r9
	eor	r1, r1, r7
	ldr	r10, [ip, #24]
	eor	r4, r4, r9
	eor	r4, r4, r10
	vmov	r10, s1
	str	r4, [ip, #24]
	eor	r9, r10, r9
	eor	r4, r4, r10
	str	r4, [ip, #88]
	ldr	r4, [ip, #40]
	eor	r9, r9, lr
	eor	r1, r1, r4
	ldr	r4, [ip, #28]
	str	r1, [ip, #40]
	eor	r9, r9, r4
	eor	r4, r3, r8
	str	r9, [ip, #28]
	eor	r9, r9, r5
	eor	r1, r1, r6
	str	r1, [ip, #104]
	str	r9, [ip, #92]
	eor	r10, r10, r4
	eor	r5, r5, fp
	eor	r2, r2, r4
	ldr	r1, [ip, #8]
	eor	r0, r0, r10
	vmov	r7, s9
	ldr	r9, [ip, #16]
	eor	r10, r7, r10
	eor	r0, r0, r9
	str	r0, [ip, #16]
	eor	r0, r0, r7
	str	r0, [ip, #80]
	vmov	r0, s5
	eor	r7, r0, r7
	eor	r7, r7, fp
	vmov	r9, s13
	eor	fp, r9, fp
	eor	r6, r6, fp
	eor	r7, r7, r4
	ldr	r9, [ip, #48]
	vmov	r0, s14
	eor	r7, r7, r9
	str	r7, [ip, #48]
	vmov	r9, s6
	eor	r7, r7, r8
	str	r7, [ip, #112]
	eor	r4, r0, r4
	eor	r9, r9, r6
	eor	r2, r2, r6
	ldr	r6, [ip, #52]
	ldr	r7, [ip, #44]
	eor	r9, r9, r6
	str	r9, [ip, #52]
	eor	r9, r9, r0
	ldr	r6, [ip, #0]
	ldr	r0, [ip, #64]
	eor	r2, r2, r6
	str	r2, [ip, #0]
	eor	r2, r2, r0
	str	r9, [ip, #116]
	str	r2, [ip, #64]
	vmov	r0, s7
	eor	r2, r0, r4
	eor	r2, r2, lr
	vmov	r6, s8
	eor	r0, r0, r6
	eor	fp, r0, fp
	eor	r2, r2, r7
	str	r2, [ip, #44]
	eor	r2, r2, r3
	str	r2, [ip, #108]
	eor	r0, r0, r4
	vmov	r2, s11
	eor	r2, r2, r0
	eor	r2, r2, r1
	eor	r5, r5, r0
	vmov	r0, s12
	ldr	r3, [ip, #60]
	eor	r0, r0, fp
	eor	r5, r5, r3
	eor	r10, r10, fp
	str	r2, [ip, #8]
	vmov	r1, s13
	eor	r2, r2, r1
	vmov	r1, s5
	str	r5, [ip, #60]
	eor	r5, r5, r1
	ldr	r1, [ip, #36]
	str	r2, [ip, #72]
	eor	r10, r10, r1
	ldr	r1, [ip, #12]
	str	r10, [ip, #36]
	eor	r0, r0, r1
	eor	r10, r10, r6
	str	r5, [ip, #124]
	vmov	r1, s4
	str	r0, [ip, #12]
	eor	r0, r0, r1
	str	r10, [ip, #100]
	str	r0, [ip, #76]
	add	ip, ip, #128
	ldr	r5, [ip, #64]
	ldr	r6, [ip, #68]
	ldr	r7, [ip, #72]
	ldr	r8, [ip, #76]
	ldr	r9, [ip, #80]
	ldr	r10, [ip, #84]
	ldr	fp, [ip, #88]
	ldr	lr, [ip, #92]
	ldr	r2, [ip, #96]
	ldr	r0, [ip, #124]
	ldr	r3, [ip, #120]
	ldr	r4, [ip, #112]
	vmov	s0, r8
	vmov	s3, r5
	vmov	s4, r7
	ldr	r7, [ip, #100]
	ldr	r1, [ip, #108]
	vmov	s1, r6
	vmov	s5, r3
	eor	r3, r1, r7
	vmov	s6, r3
	ldr	r8, [ip, #116]
	eor	r6, r1, r0
	vmov	s2, r0
	ldr	r0, [ip, #104]
	eor	r3, r1, r4
	eor	r1, r0, r7
	vmov	s7, r4
	eor	r4, r2, r9
	eor	r4, r10, r4
	eor	r6, r6, r1
	vmov	s8, r2
	ldr	r5, [ip, #28]
	eor	r6, r6, r4
	eor	r6, r6, r5
	str	r6, [ip, #28]
	eor	r6, r6, lr
	str	r6, [ip, #92]
	eor	r5, r10, fp
	eor	r6, r8, r5
	eor	r5, lr, r5
	vmov	r2, s5
	vmov	s9, r4
	eor	r4, r2, r10
	vmov	r2, s6
	eor	r2, r2, r4
	vmov	s6, r4
	ldr	r4, [ip, #24]
	vmov	s10, r7
	eor	r2, r2, r4
	str	r2, [ip, #24]
	eor	r2, r2, fp
	str	r2, [ip, #88]
	vmov	r4, s4
	vmov	r2, s3
	eor	r7, r4, r2
	eor	r2, r0, r9
	vmov	s11, r6
	eor	r2, r2, r6
	ldr	r6, [ip, #20]
	vmov	s12, r5
	eor	r2, r2, r6
	str	r2, [ip, #20]
	eor	r2, r2, r10
	str	r2, [ip, #84]
	vmov	r2, s2
	eor	r10, r0, r3
	eor	r10, r10, r5
	ldr	r5, [ip, #16]
	eor	r6, r8, r2
	eor	r10, r10, r5
	eor	r5, r4, r0
	eor	r5, r5, r8
	eor	r5, r5, fp
	str	r10, [ip, #16]
	eor	r10, r10, r9
	str	r10, [ip, #80]
	eor	fp, fp, r9
	vmov	s4, r0
	vmov	r10, s1
	eor	r9, r9, r6
	eor	r6, r10, r6
	eor	lr, lr, r6
	eor	r6, r1, r6
	eor	r7, r7, r6
	ldr	r8, [ip, #4]
	eor	r6, r3, r6
	eor	r7, r7, r8
	str	r7, [ip, #4]
	ldr	r8, [ip, #8]
	eor	r7, r7, r10
	eor	r6, r6, r8
	str	r6, [ip, #8]
	eor	r6, r6, r4
	str	r7, [ip, #68]
	str	r6, [ip, #72]
	vmov	r6, s0
	eor	r3, r6, r3
	vmov	r7, s10
	eor	r8, r7, r3
	eor	r4, r4, r3
	ldr	r7, [ip, #60]
	eor	r8, r8, lr
	eor	r8, r8, r7
	str	r8, [ip, #60]
	eor	r8, r8, r2
	vmov	r7, s7
	str	r8, [ip, #124]
	eor	lr, r7, lr
	vmov	r0, s9
	eor	lr, lr, r0
	vmov	r0, s5
	eor	r3, r0, r3
	eor	r3, r3, r9
	ldr	r8, [ip, #48]
	eor	r2, r10, r2
	eor	r3, r3, r8
	str	r3, [ip, #48]
	eor	r3, r3, r7
	str	r3, [ip, #112]
	ldr	r3, [ip, #44]
	vmov	r8, s12
	eor	lr, lr, r3
	eor	r9, r6, r9
	str	lr, [ip, #44]
	ldr	r3, [ip, #108]
	eor	r9, r9, r8
	eor	lr, lr, r3
	vmov	r3, s8
	str	lr, [ip, #108]
	eor	r8, r3, r0
	vmov	lr, s3
	eor	r3, lr, r8
	eor	r8, r8, r4
	eor	r10, r10, r8
	eor	r1, r1, r3
	eor	r7, r7, r1
	eor	r5, r5, r3
	ldr	lr, [ip, #56]
	eor	fp, fp, r10
	eor	r5, r5, lr
	str	r5, [ip, #56]
	eor	r5, r5, r0
	eor	r2, r2, r7
	ldr	r0, [ip, #32]
	eor	r9, r9, r7
	eor	r9, r9, r0
	vmov	r0, s4
	str	r5, [ip, #120]
	str	r9, [ip, #32]
	eor	r4, r0, r4
	vmov	r1, s6
	eor	r4, r4, r1
	ldr	r1, [ip, #12]
	eor	r10, r0, r10
	eor	r2, r2, r1
	vmov	r1, s10
	str	r2, [ip, #12]
	eor	r2, r2, r6
	str	r2, [ip, #76]
	vmov	r2, s11
	eor	r3, r1, r3
	eor	r3, r3, r2
	ldr	r2, [ip, #36]
	eor	fp, fp, r2
	ldr	r2, [ip, #0]
	str	fp, [ip, #36]
	eor	r10, r10, r2
	vmov	r2, s8
	eor	r9, r9, r2
	eor	fp, fp, r1
	str	r10, [ip, #0]
	vmov	r2, s3
	eor	r10, r10, r2
	ldr	r2, [ip, #52]
	str	r9, [ip, #96]
	eor	r4, r4, r2
	ldr	r2, [ip, #40]
	str	r10, [ip, #64]
	eor	r3, r3, r2
	str	r3, [ip, #40]
	eor	r3, r3, r0
	str	r4, [ip, #52]
	ldr	r0, [ip, #116]
	str	fp, [ip, #100]
	eor	r4, r4, r0
	str	r3, [ip, #104]
	str	r4, [ip, #116]
	add	ip, ip, #128
	ldr	r0, [ip, #76]
	ldr	r1, [ip, #80]
	ldr	r2, [ip, #84]
	ldr	r3, [ip, #88]
	ldr	r4, [ip, #92]
	ldr	r5, [ip, #96]
	ldr	r6, [ip, #100]
	ldr	r7, [ip, #104]
	ldr	r8, [ip, #108]
	ldr	r9, [ip, #112]
	ldr	r10, [ip, #116]
	ldr	fp, [ip, #120]
	ldr	lr, [ip, #124]
	vmov	s0, r2
	vmov	s1, r6
	ldr	r6, [ip, #72]
	vmov	s2, r7
	eor	r2, r7, r9
	ldr	r7, [ip, #64]
	vmov	s4, r6
	vmov	s3, r7
	ldr	r7, [ip, #68]
	vmov	s8, lr
	eor	r6, r7, r10
	eor	r6, r6, r1
	eor	r6, r6, r2
	vmov	s5, r7
	vmov	s6, r6
	eor	r6, fp, r8
	eor	r7, r5, lr
	vmov	s7, r5
	eor	r5, r8, r3
	vmov	s9, r8
	eor	lr, r9, r6
	eor	r5, r5, r2
	ldr	r8, [ip, #16]
	vmov	s11, r0
	eor	r5, r5, r8
	str	r5, [ip, #16]
	eor	r5, r5, r1
	str	r5, [ip, #80]
	eor	r5, r0, r1
	eor	r5, r5, lr
	eor	lr, r4, lr
	ldr	r8, [ip, #48]
	vmov	s10, lr
	eor	r5, r5, r8
	str	r5, [ip, #48]
	eor	r5, r5, r9
	str	r5, [ip, #112]
	eor	lr, r0, r2
	eor	r1, r1, r3
	vmov	r0, s4
	vmov	r5, s3
	eor	r8, r5, r10
	eor	r9, r3, r8
	eor	lr, lr, r1
	eor	r2, r0, r2
	eor	lr, lr, r8
	eor	lr, lr, r7
	eor	r7, r2, r7
	eor	r7, r7, r9
	ldr	r0, [ip, #56]
	vmov	r3, s0
	eor	r7, r7, r0
	str	r7, [ip, #56]
	eor	r7, r7, fp
	str	r7, [ip, #120]
	eor	fp, fp, r2
	vmov	s12, fp
	vmov	r7, s2
	vmov	r0, s1
	eor	fp, r0, r7
	eor	fp, fp, r3
	eor	fp, fp, r6
	eor	fp, fp, r9
	ldr	r9, [ip, #40]
	vmov	s13, r4
	eor	fp, fp, r9
	str	fp, [ip, #40]
	eor	fp, fp, r7
	str	fp, [ip, #104]
	eor	fp, r3, r4
	vmov	r3, s9
	eor	r4, r7, r3
	eor	r7, r7, r10
	eor	r4, r4, r1
	ldr	r9, [ip, #0]
	eor	r1, r0, r1
	vmov	s2, r7
	vmov	r10, s8
	eor	r7, r0, r10
	vmov	r0, s7
	eor	r10, r0, r6
	eor	r10, r10, r2
	eor	r10, r10, r9
	eor	r6, r6, fp
	eor	r2, r3, r2
	eor	lr, lr, r6
	eor	r2, r2, r8
	str	r10, [ip, #0]
	eor	r10, r10, r5
	eor	r6, r6, r1
	ldr	r8, [ip, #24]
	str	r10, [ip, #64]
	eor	r6, r6, r8
	str	r6, [ip, #24]
	ldr	r8, [ip, #88]
	vmov	r9, s0
	eor	r6, r6, r8
	str	r6, [ip, #88]
	ldr	r6, [ip, #32]
	ldr	r8, [ip, #44]
	eor	lr, lr, r6
	str	lr, [ip, #32]
	eor	lr, lr, r0
	eor	r0, r0, r7
	eor	r4, r4, r0
	ldr	r6, [ip, #28]
	str	lr, [ip, #96]
	eor	r4, r4, r6
	vmov	r6, s13
	str	r4, [ip, #28]
	eor	r4, r4, r6
	str	r4, [ip, #92]
	vmov	r4, s6
	eor	r4, r4, r0
	eor	r4, r4, fp
	eor	r4, r4, r8
	eor	r5, r5, r0
	vmov	r0, s12
	str	r4, [ip, #44]
	eor	r4, r4, r3
	str	r4, [ip, #108]
	vmov	r4, s2
	eor	r5, r5, r0
	ldr	r8, [ip, #20]
	eor	r6, r6, r4
	eor	r6, r6, r8
	str	r6, [ip, #20]
	vmov	r8, s11
	eor	r6, r6, r9
	str	r6, [ip, #84]
	ldr	r6, [ip, #12]
	eor	r4, r8, r4
	eor	r5, r5, r6
	str	r5, [ip, #12]
	eor	r5, r5, r8
	str	r5, [ip, #76]
	vmov	r5, s5
	eor	r8, r8, r5
	eor	r0, r8, r0
	eor	r8, r7, r8
	eor	r0, r0, r1
	ldr	r1, [ip, #36]
	ldr	r6, [ip, #8]
	eor	r0, r0, r1
	vmov	r1, s10
	eor	r2, r2, r8
	eor	r2, r2, r6
	str	r0, [ip, #36]
	eor	r1, r1, r8
	ldr	r6, [ip, #60]
	str	r2, [ip, #8]
	eor	r1, r1, r6
	str	r1, [ip, #60]
	ldr	r6, [ip, #4]
	eor	r7, r7, r4
	eor	r7, r7, r6
	str	r7, [ip, #4]
	vmov	r6, s8
	eor	r1, r1, r6
	str	r1, [ip, #124]
	vmov	r1, s4
	eor	r6, r1, r6
	eor	r6, r6, r3
	eor	r6, r6, r9
	eor	r7, r7, r5
	eor	r2, r2, r1
	ldr	r3, [ip, #52]
	eor	r6, r6, r4
	eor	r6, r6, r3
	vmov	r3, s1
	eor	r0, r0, r3
	str	r0, [ip, #100]
	str	r6, [ip, #52]
	ldr	r0, [ip, #116]
	str	r7, [ip, #68]
	eor	r6, r6, r0
	str	r2, [ip, #72]
	str	r6, [ip, #116]
	add	ip, ip, #128
	ldr	r1, [ip, #64]
	ldr	r2, [ip, #68]
	ldr	r3, [ip, #72]
	ldr	r4, [ip, #76]
	ldr	r5, [ip, #80]
	ldr	r6, [ip, #84]
	ldr	r7, [ip, #88]
	ldr	r8, [ip, #92]
	ldr	r9, [ip, #96]
	ldr	r10, [ip, #100]
	ldr	fp, [ip, #104]
	ldr	lr, [ip, #108]
	ldr	r0, [ip, #112]
	vmov	s1, lr
	ldr	lr, [ip, #120]
	vmov	s0, r0
	ldr	r0, [ip, #116]
	vmov	s2, lr
	vmov	s3, r3
	eor	r3, r2, r10
	ldr	lr, [ip, #124]
	eor	r3, r3, r0
	eor	r3, r3, lr
	vmov	s4, r3
	eor	r3, fp, lr
	eor	lr, r9, r5
	vmov	s5, r9
	vmov	s6, r5
	eor	r5, fp, r7
	vmov	s7, r7
	eor	r9, r2, r4
	eor	r7, r0, r1
	vmov	s8, r1
	eor	r1, fp, r6
	vmov	s9, fp
	eor	r1, r1, r8
	vmov	s10, r1
	vmov	fp, s3
	eor	r1, fp, r4
	eor	r1, r1, r3
	eor	r3, r10, r3
	vmov	s11, r0
	eor	r0, r7, r3
	eor	r7, r7, r5
	eor	r9, r9, r0
	vmov	s12, r0
	ldr	r0, [ip, #4]
	vmov	s14, r3
	eor	r9, r9, r0
	str	r9, [ip, #4]
	eor	r9, r9, r2
	str	r9, [ip, #68]
	eor	r0, r8, lr
	eor	lr, r2, lr
	vmov	s13, lr
	vmov	r9, s1
	eor	lr, r9, r3
	ldr	r3, [ip, #28]
	eor	lr, lr, r0
	eor	lr, lr, r3
	str	lr, [ip, #28]
	eor	lr, lr, r8
	str	lr, [ip, #92]
	vmov	lr, s2
	eor	r3, r10, r6
	eor	r3, lr, r3
	vmov	s15, r7
	vmov	lr, s0
	eor	r7, r9, lr
	eor	lr, r10, r4
	eor	lr, lr, r8
	eor	r2, r2, r7
	eor	lr, lr, r2
	ldr	r8, [ip, #60]
	eor	r2, fp, r2
	eor	lr, lr, r8
	ldr	r8, [ip, #124]
	str	lr, [ip, #60]
	eor	lr, lr, r8
	eor	r8, r6, r7
	str	lr, [ip, #124]
	eor	r1, r1, r8
	eor	r0, r8, r0
	ldr	lr, [ip, #52]
	vmov	r10, s10
	eor	r1, r1, lr
	str	r1, [ip, #52]
	vmov	lr, s11
	eor	r1, r1, lr
	str	r1, [ip, #116]
	vmov	r1, s6
	eor	lr, lr, r1
	eor	r10, r10, lr
	vmov	s10, lr
	ldr	lr, [ip, #20]
	eor	r8, r5, r8
	eor	r10, r10, lr
	str	r10, [ip, #20]
	eor	r10, r10, r6
	ldr	r6, [ip, #16]
	str	r10, [ip, #84]
	eor	r8, r8, r6
	str	r8, [ip, #16]
	eor	r8, r8, r1
	vmov	r6, s4
	str	r8, [ip, #80]
	eor	r6, r6, r0
	ldr	r8, [ip, #44]
	ldr	lr, [ip, #8]
	eor	r6, r6, r8
	str	r6, [ip, #44]
	eor	r6, r6, r9
	str	r6, [ip, #108]
	vmov	r6, s7
	eor	r9, r9, r6
	eor	r9, r9, r1
	ldr	r8, [ip, #24]
	eor	r9, r9, r3
	eor	r9, r9, r8
	vmov	r1, s15
	str	r9, [ip, #24]
	eor	r9, r9, r6
	str	r9, [ip, #88]
	eor	r3, r1, r3
	ldr	r8, [ip, #40]
	vmov	r9, s2
	eor	r3, r3, r8
	str	r3, [ip, #40]
	vmov	r8, s9
	eor	r3, r3, r8
	str	r3, [ip, #104]
	vmov	r3, s5
	eor	r8, r3, r8
	eor	r8, r8, r9
	eor	r8, r8, r2
	vmov	r10, s12
	eor	r2, r10, r2
	eor	r2, r2, lr
	str	r2, [ip, #8]
	eor	r2, r2, fp
	str	r2, [ip, #72]
	vmov	r2, s0
	eor	fp, fp, r2
	eor	lr, r3, fp
	eor	lr, lr, r1
	ldr	r1, [ip, #56]
	eor	lr, lr, r1
	str	lr, [ip, #56]
	eor	lr, lr, r9
	eor	r9, r9, r4
	vmov	r1, s13
	eor	r1, r1, r9
	eor	r1, r1, r5
	eor	r6, r6, r9
	eor	r6, r6, r10
	eor	r6, r6, r0
	ldr	r0, [ip, #32]
	eor	r1, r1, fp
	eor	r6, r6, r0
	str	r6, [ip, #32]
	eor	r6, r6, r3
	ldr	r0, [ip, #36]
	str	lr, [ip, #120]
	eor	r1, r1, r0
	str	r6, [ip, #96]
	str	r1, [ip, #36]
	vmov	r0, s10
	eor	r7, r7, r9
	eor	r7, r7, r0
	ldr	r0, [ip, #48]
	eor	r3, r3, r2
	eor	r7, r7, r0
	str	r7, [ip, #48]
	eor	r7, r7, r2
	vmov	r0, s8
	eor	r3, r3, r0
	vmov	r5, s14
	eor	r3, r3, r5
	eor	r3, r3, r9
	ldr	r2, [ip, #12]
	str	r7, [ip, #112]
	eor	r3, r3, r2
	str	r3, [ip, #12]
	ldr	r2, [ip, #100]
	eor	r3, r3, r4
	eor	r1, r1, r2
	str	r1, [ip, #100]
	ldr	r1, [ip, #0]
	str	r3, [ip, #76]
	eor	r8, r8, r1
	str	r8, [ip, #0]
	eor	r8, r8, r0
	str	r8, [ip, #64]
	add	ip, ip, #128
	ldr	r0, [ip, #64]
	ldr	r1, [ip, #68]
	ldr	lr, [ip, #72]
	ldr	fp, [ip, #76]
	ldr	r2, [ip, #80]
	ldr	r6, [ip, #84]
	ldr	r5, [ip, #88]
	ldr	r7, [ip, #92]
	ldr	r9, [ip, #96]
	ldr	r8, [ip, #100]
	ldr	r3, [ip, #104]
	vmov	s0, r1
	vmov	s2, r9
	ldr	r10, [ip, #112]
	ldr	r9, [ip, #120]
	vmov	s1, r10
	ldr	r10, [ip, #116]
	ldr	r4, [ip, #24]
	vmov	s3, r10
	ldr	r10, [ip, #124]
	ldr	r1, [ip, #108]
	vmov	s4, r10
	eor	r10, r3, r6
	vmov	s5, r10
	eor	r10, fp, r2
	vmov	s6, r6
	eor	r6, fp, r7
	eor	r6, r6, r3
	eor	r6, r6, r1
	vmov	s7, r6
	eor	r6, r1, r9
	vmov	s8, fp
	eor	fp, r5, r9
	eor	r6, r6, r8
	vmov	s9, r8
	eor	r8, r7, r2
	eor	r6, r6, lr
	eor	r6, r6, r8
	eor	r6, r6, r4
	str	r6, [ip, #24]
	eor	r6, r6, r5
	eor	fp, fp, r0
	str	r6, [ip, #88]
	vmov	r4, s3
	eor	r6, r4, r8
	vmov	r2, s2
	vmov	s10, r7
	eor	r7, r2, r1
	eor	r7, r7, r4
	vmov	r4, s4
	eor	r7, r7, r4
	eor	r7, r7, r10
	vmov	s11, r10
	ldr	r10, [ip, #48]
	vmov	s13, r9
	eor	r7, r7, r10
	vmov	r10, s1
	str	r7, [ip, #48]
	eor	r7, r7, r10
	str	r7, [ip, #112]
	vmov	s12, lr
	vmov	r7, s0
	eor	lr, r7, r9
	eor	r9, r5, r2
	eor	r5, r7, r5
	eor	r5, r3, r5
	vmov	s14, r5
	eor	r6, r6, r5
	ldr	r5, [ip, #20]
	eor	r2, r0, r8
	eor	r6, r6, r5
	vmov	s15, r0
	vmov	r0, s5
	eor	r8, r0, r8
	str	r6, [ip, #20]
	vmov	r5, s6
	eor	r6, r6, r5
	str	r6, [ip, #84]
	eor	r6, r10, r9
	eor	r0, r1, r0
	eor	r10, r10, r0
	eor	r0, r4, r0
	ldr	r4, [ip, #40]
	eor	fp, fp, r0
	eor	fp, fp, r4
	str	fp, [ip, #40]
	eor	fp, fp, r3
	eor	r3, lr, r8
	ldr	r4, [ip, #44]
	str	fp, [ip, #104]
	eor	r3, r3, r4
	str	r3, [ip, #44]
	eor	r3, r3, r1
	str	r3, [ip, #108]
	vmov	r1, s12
	eor	r3, r7, r1
	vmov	r4, s11
	eor	r3, r3, r6
	eor	r3, r3, r4
	ldr	r4, [ip, #36]
	vmov	r7, s10
	eor	r3, r3, r4
	vmov	r4, s9
	str	r3, [ip, #36]
	eor	r3, r3, r4
	str	r3, [ip, #100]
	vmov	r3, s8
	eor	fp, r3, r4
	eor	r3, r7, fp
	eor	r3, r3, r9
	eor	r3, r3, r0
	vmov	r0, s3
	eor	fp, r0, fp
	ldr	r9, [ip, #28]
	eor	r5, r5, fp
	eor	r3, r3, r9
	eor	r5, r5, r6
	str	r3, [ip, #28]
	eor	r3, r3, r7
	eor	r5, r5, r2
	str	r3, [ip, #92]
	ldr	r3, [ip, #32]
	eor	r7, r7, fp
	eor	r5, r5, r3
	str	r5, [ip, #32]
	eor	r2, r10, r2
	ldr	r3, [ip, #16]
	ldr	r9, [ip, #0]
	eor	r2, r2, r3
	str	r2, [ip, #16]
	ldr	r3, [ip, #80]
	eor	r2, r2, r3
	str	r2, [ip, #80]
	vmov	r2, s2
	eor	r5, r5, r2
	str	r5, [ip, #96]
	eor	r2, r6, lr
	vmov	r5, s7
	vmov	r3, s13
	eor	r5, r5, r2
	eor	r5, r5, r9
	eor	r6, r3, r6
	str	r5, [ip, #0]
	vmov	r9, s15
	eor	r5, r5, r9
	str	r5, [ip, #64]
	eor	lr, lr, r7
	ldr	r5, [ip, #60]
	eor	lr, lr, r5
	vmov	r5, s4
	str	lr, [ip, #60]
	eor	lr, lr, r5
	eor	r5, r5, r1
	eor	r4, r4, r5
	eor	r4, r4, r2
	eor	r9, r9, r5
	eor	r4, r4, r8
	str	lr, [ip, #124]
	ldr	r2, [ip, #56]
	eor	r6, r6, r9
	eor	r6, r6, r2
	str	r6, [ip, #56]
	eor	r6, r6, r3
	eor	r3, r3, fp
	eor	r3, r3, r5
	ldr	r2, [ip, #12]
	eor	fp, fp, r9
	eor	r4, r4, r2
	vmov	r2, s14
	eor	fp, fp, r2
	eor	r9, r9, r10
	str	r6, [ip, #120]
	eor	r3, r3, r10
	str	r4, [ip, #12]
	eor	r9, r9, r7
	ldr	r2, [ip, #8]
	eor	r9, r9, r2
	vmov	r2, s8
	eor	r4, r4, r2
	ldr	r2, [ip, #4]
	str	r9, [ip, #8]
	eor	fp, fp, r2
	eor	r9, r9, r1
	str	r4, [ip, #76]
	str	fp, [ip, #4]
	vmov	r2, s0
	eor	fp, fp, r2
	ldr	r2, [ip, #52]
	str	fp, [ip, #68]
	eor	r3, r3, r2
	str	r3, [ip, #52]
	eor	r3, r3, r0
	str	r3, [ip, #116]
	str	r9, [ip, #72]
	add	ip, ip, #128
	ldr	fp, [ip, #64]
	ldr	lr, [ip, #68]
	ldr	r3, [ip, #72]
	ldr	r9, [ip, #76]
	ldr	r1, [ip, #80]
	ldr	r4, [ip, #84]
	ldr	r7, [ip, #88]
	ldr	r8, [ip, #92]
	ldr	r6, [ip, #96]
	ldr	r0, [ip, #100]
	ldr	r10, [ip, #104]
	ldr	r2, [ip, #112]
	ldr	r5, [ip, #116]
	vmov	s0, r1
	ldr	r1, [ip, #108]
	vmov	s2, r2
	vmov	s1, fp
	ldr	fp, [ip, #120]
	ldr	r2, [ip, #124]
	vmov	s3, fp
	eor	fp, r0, r5
	eor	fp, fp, r3
	vmov	s4, r3
	eor	r3, lr, r2
	vmov	s5, lr
	vmov	s6, r10
	eor	lr, r10, r2
	eor	r10, r7, r5
	eor	r10, r10, lr
	eor	lr, r4, lr
	vmov	s7, r4
	eor	fp, fp, lr
	vmov	s8, r6
	eor	r4, r6, r1
	eor	r6, r2, r4
	vmov	s9, r6
	vmov	s10, r1
	eor	r6, r8, r1
	eor	r1, r9, r0
	vmov	s11, r0
	eor	r3, r3, r1
	vmov	s12, r9
	vmov	r0, s3
	eor	r9, r0, r6
	vmov	s13, r9
	vmov	r9, s2
	eor	r6, r9, r6
	vmov	r9, s1
	eor	r6, r9, r6
	vmov	s14, r6
	eor	fp, fp, r6
	ldr	r6, [ip, #8]
	eor	fp, fp, r6
	str	fp, [ip, #8]
	vmov	r6, s4
	eor	fp, fp, r6
	str	fp, [ip, #72]
	eor	fp, r7, r0
	eor	fp, fp, r9
	eor	fp, fp, lr
	eor	lr, r1, lr
	eor	r1, r6, r1
	ldr	r9, [ip, #40]
	eor	r4, lr, r4
	eor	fp, fp, r9
	str	fp, [ip, #40]
	vmov	r9, s6
	eor	fp, fp, r9
	str	fp, [ip, #104]
	ldr	fp, [ip, #28]
	eor	r10, r10, r1
	eor	r4, r4, fp
	str	r4, [ip, #28]
	eor	r4, r4, r8
	str	r4, [ip, #92]
	ldr	r4, [ip, #4]
	eor	r6, r0, r6
	eor	r10, r10, r4
	str	r10, [ip, #4]
	vmov	r4, s5
	eor	r10, r10, r4
	str	r10, [ip, #68]
	eor	r10, r4, r7
	vmov	fp, s0
	eor	r10, r10, r9
	eor	r9, r8, r0
	eor	r8, r8, r5
	vmov	s4, r9
	eor	r3, r3, r8
	vmov	r0, s7
	eor	r8, r0, r8
	ldr	r9, [ip, #60]
	eor	r4, r4, fp
	eor	r3, r3, r9
	str	r3, [ip, #60]
	eor	r3, r3, r2
	str	r3, [ip, #124]
	ldr	r2, [ip, #20]
	eor	r10, r10, r8
	eor	r10, r10, r2
	str	r10, [ip, #20]
	eor	r10, r10, r0
	str	r10, [ip, #84]
	eor	r0, r0, r4
	vmov	r2, s13
	eor	r0, r0, r2
	ldr	r3, [ip, #44]
	ldr	r10, [ip, #48]
	ldr	r9, [ip, #52]
	eor	r0, r0, r3
	vmov	r3, s10
	str	r0, [ip, #44]
	eor	r0, r0, r3
	eor	r3, r3, r6
	str	r0, [ip, #108]
	eor	r0, lr, r3
	eor	r0, r0, r9
	str	r0, [ip, #52]
	eor	r0, r0, r5
	str	r0, [ip, #116]
	vmov	r0, s12
	eor	r5, r0, fp
	vmov	r9, s9
	eor	r9, r9, r5
	eor	r9, r9, r10
	str	r9, [ip, #48]
	vmov	r10, s2
	eor	r9, r9, r10
	str	r9, [ip, #112]
	eor	r10, r7, r10
	eor	r9, r10, r4
	eor	r9, r9, r1
	vmov	r1, s8
	eor	r10, r1, r10
	ldr	r1, [ip, #36]
	eor	r9, r9, r1
	str	r9, [ip, #36]
	vmov	r1, s11
	eor	r9, r9, r1
	eor	r1, r1, fp
	eor	r1, r1, r3
	ldr	r3, [ip, #24]
	str	r9, [ip, #100]
	eor	r1, r1, r3
	str	r1, [ip, #24]
	eor	r1, r1, r7
	str	r1, [ip, #88]
	vmov	r1, s4
	eor	r1, r1, r10
	eor	r1, r1, r4
	ldr	r3, [ip, #12]
	eor	r1, r1, lr
	eor	r1, r1, r3
	str	r1, [ip, #12]
	eor	r1, r1, r0
	str	r1, [ip, #76]
	vmov	r1, s6
	eor	r0, r0, r1
	eor	r0, r0, r10
	eor	r0, r0, r2
	vmov	r2, s1
	eor	r10, r2, r10
	eor	r6, r6, r10
	eor	r10, r10, r8
	eor	r1, r1, fp
	vmov	r3, s14
	eor	r1, r1, r3
	ldr	r3, [ip, #16]
	eor	r10, r10, r5
	eor	r1, r1, r3
	str	r1, [ip, #16]
	ldr	r3, [ip, #56]
	eor	r1, r1, fp
	eor	r6, r6, r3
	ldr	r3, [ip, #0]
	str	r6, [ip, #56]
	eor	r0, r0, r3
	ldr	r3, [ip, #32]
	str	r0, [ip, #0]
	eor	r10, r10, r3
	eor	r0, r0, r2
	str	r0, [ip, #64]
	str	r1, [ip, #80]
	str	r10, [ip, #32]
	vmov	r0, s8
	eor	r10, r10, r0
	vmov	r0, s3
	eor	r6, r6, r0
	str	r6, [ip, #120]
	str	r10, [ip, #96]
	add	ip, ip, #128
	ldr	r6, [ip, #64]
	ldr	r7, [ip, #68]
	ldr	r8, [ip, #72]
	ldr	r9, [ip, #76]
	ldr	r10, [ip, #80]
	ldr	fp, [ip, #84]
	ldr	lr, [ip, #88]
	ldr	r3, [ip, #92]
	ldr	r5, [ip, #96]
	ldr	r1, [ip, #100]
	ldr	r2, [ip, #104]
	ldr	r0, [ip, #108]
	vmov	s2, r2
	vmov	s0, r0
	vmov	s3, r3
	ldr	r0, [ip, #112]
	ldr	r3, [ip, #124]
	vmov	s1, r0
	ldr	r0, [ip, #116]
	ldr	r2, [ip, #120]
	eor	r4, r6, r8
	vmov	s4, r8
	eor	r8, r7, r9
	vmov	s5, r9
	eor	r9, r6, r0
	vmov	s6, r6
	eor	r8, r8, r10
	eor	r9, r9, r3
	vmov	s8, r10
	eor	r6, r0, r10
	vmov	s7, r0
	eor	r0, lr, r5
	vmov	s10, r5
	eor	r8, r8, r0
	vmov	s9, r8
	eor	r10, r2, fp
	ldr	r8, [ip, #4]
	vmov	s11, r1
	eor	r5, lr, r1
	eor	r1, r3, fp
	vmov	s12, r1
	eor	r1, r3, r0
	vmov	s13, r0
	eor	r10, r10, r1
	eor	r4, r4, r1
	ldr	r0, [ip, #56]
	vmov	s14, r3
	eor	r4, r4, r0
	str	r4, [ip, #56]
	eor	r4, r4, r2
	vmov	r0, s3
	str	r4, [ip, #120]
	eor	r2, r0, r2
	vmov	r4, s2
	eor	r3, r7, r4
	eor	r9, r9, r3
	eor	r9, r9, r5
	eor	r9, r9, r8
	str	r9, [ip, #4]
	eor	r9, r9, r7
	str	r9, [ip, #68]
	eor	r3, r3, r6
	ldr	r0, [ip, #20]
	eor	r7, r7, r2
	eor	r3, r3, r0
	str	r3, [ip, #20]
	eor	r3, r3, fp
	str	r3, [ip, #84]
	vmov	r0, s4
	vmov	r3, s0
	eor	r2, r0, r2
	eor	r8, r3, r2
	eor	r8, r8, r5
	ldr	r5, [ip, #24]
	ldr	r9, [ip, #40]
	eor	r8, r8, r5
	str	r8, [ip, #24]
	eor	r8, r8, lr
	vmov	r5, s6
	str	r8, [ip, #88]
	eor	r8, r3, r5
	eor	r10, r10, r8
	eor	r10, r10, r9
	str	r10, [ip, #40]
	eor	r10, r10, r4
	vmov	r9, s10
	str	r10, [ip, #104]
	vmov	lr, s5
	eor	r10, r9, r3
	eor	r10, r10, lr
	eor	r10, r10, r6
	ldr	r6, [ip, #48]
	vmov	r5, s11
	eor	r10, r10, r6
	eor	r0, r5, lr
	str	r10, [ip, #48]
	vmov	r6, s1
	eor	r10, r10, r6
	str	r10, [ip, #112]
	vmov	r10, s8
	eor	r9, fp, r10
	eor	r10, r6, r9
	vmov	s15, r8
	eor	r1, r0, r1
	eor	r8, r4, r1
	eor	r4, r4, r3
	eor	r8, r8, r2
	vmov	r2, s12
	eor	r6, r6, r4
	eor	r1, r4, r1
	eor	r4, r5, r4
	eor	r4, r4, r9
	eor	r8, r8, r10
	ldr	r5, [ip, #12]
	eor	r2, r2, r6
	eor	r8, r8, r5
	str	r8, [ip, #12]
	ldr	r5, [ip, #28]
	eor	r8, r8, lr
	eor	r1, r1, r5
	str	r8, [ip, #76]
	str	r1, [ip, #28]
	vmov	r5, s3
	eor	r1, r1, r5
	str	r1, [ip, #92]
	eor	r4, r4, r7
	ldr	r1, [ip, #44]
	ldr	r8, [ip, #60]
	eor	r4, r4, r1
	str	r4, [ip, #44]
	eor	r4, r4, r3
	ldr	r1, [ip, #0]
	vmov	r3, s14
	str	r4, [ip, #108]
	eor	r4, r3, r0
	eor	r4, r4, r7
	eor	r4, r4, r8
	str	r4, [ip, #60]
	eor	r4, r4, r3
	str	r4, [ip, #124]
	vmov	r3, s7
	eor	r0, r3, r0
	eor	r5, r5, r0
	eor	fp, fp, r0
	vmov	r0, s13
	eor	r2, r2, r5
	eor	r5, r0, r5
	vmov	r4, s15
	eor	r5, r5, r4
	eor	r0, r0, r6
	eor	r0, r0, r7
	eor	r0, r0, r1
	ldr	r1, [ip, #8]
	eor	r5, r5, r10
	eor	r2, r2, r1
	str	r0, [ip, #0]
	vmov	r1, s4
	str	r2, [ip, #8]
	eor	r2, r2, r1
	eor	r1, r1, r6
	str	r2, [ip, #72]
	ldr	r2, [ip, #32]
	vmov	r4, s9
	eor	r5, r5, r2
	vmov	r2, s6
	eor	r6, r2, r6
	eor	r0, r0, r2
	str	r0, [ip, #64]
	str	r5, [ip, #32]
	vmov	r0, s10
	eor	r5, r5, r0
	eor	fp, fp, r1
	eor	r4, r4, r1
	ldr	r1, [ip, #36]
	eor	r6, r6, r9
	eor	r4, r4, r1
	ldr	r1, [ip, #16]
	str	r4, [ip, #36]
	eor	r6, r6, r1
	ldr	r1, [ip, #52]
	str	r6, [ip, #16]
	eor	fp, fp, r1
	str	fp, [ip, #52]
	vmov	r1, s11
	eor	r4, r4, r1
	eor	fp, fp, r3
	vmov	r0, s8
	eor	r6, r6, r0
	str	r4, [ip, #100]
	str	r5, [ip, #96]
	str	fp, [ip, #116]
	str	r6, [ip, #80]
	add	ip, ip, #128
	ldr	r1, [ip, #80]
	ldr	r2, [ip, #84]
	ldr	r3, [ip, #88]
	ldr	r4, [ip, #92]
	ldr	r5, [ip, #96]
	ldr	r6, [ip, #100]
	ldr	r7, [ip, #104]
	ldr	r8, [ip, #108]
	ldr	r9, [ip, #112]
	ldr	r0, [ip, #76]
	eor	fp, r3, r7
	eor	fp, fp, r6
	vmov	s1, fp
	vmov	s2, r2
	ldr	r2, [ip, #120]
	ldr	fp, [ip, #124]
	eor	lr, r0, r1
	vmov	s3, r1
	eor	r1, r4, r6
	vmov	s4, r6
	eor	r6, r8, lr
	vmov	s5, lr
	vmov	s0, r3
	eor	r10, r3, r5
	ldr	r3, [ip, #0]
	eor	lr, fp, r1
	vmov	s7, fp
	vmov	s6, r1
	eor	fp, r4, r2
	vmov	s8, r2
	vmov	s9, r8
	eor	r2, r7, r8
	eor	r1, r4, r9
	eor	r4, r9, r2
	eor	fp, fp, r10
	eor	fp, fp, r4
	eor	fp, fp, r3
	ldr	r8, [ip, #64]
	str	fp, [ip, #0]
	eor	fp, fp, r8
	str	fp, [ip, #64]
	eor	r2, r0, r2
	ldr	fp, [ip, #56]
	eor	r3, r5, r6
	vmov	s10, r6
	ldr	r6, [ip, #48]
	eor	r3, r3, r6
	str	r3, [ip, #48]
	eor	r3, r3, r9
	eor	r9, r7, r9
	eor	r9, r9, r10
	str	r3, [ip, #112]
	eor	r10, r8, r10
	vmov	r3, s3
	eor	r8, r8, r3
	eor	r1, r1, r10
	eor	r9, r9, lr
	eor	r8, r8, r4
	ldr	r6, [ip, #16]
	vmov	s11, r1
	eor	r8, r8, r6
	eor	r6, r5, lr
	str	r8, [ip, #16]
	eor	lr, r4, lr
	eor	r8, r8, r3
	str	r8, [ip, #80]
	vmov	s3, lr
	eor	r6, r6, r2
	ldr	r8, [ip, #28]
	vmov	r5, s2
	eor	r6, r6, r8
	ldr	r8, [ip, #92]
	str	r6, [ip, #28]
	eor	r6, r6, r8
	vmov	r8, s8
	str	r6, [ip, #92]
	eor	r1, r8, r5
	eor	r3, r3, r1
	ldr	r6, [ip, #72]
	ldr	lr, [ip, #12]
	eor	r9, r9, r3
	eor	r9, r9, lr
	str	r9, [ip, #12]
	eor	r9, r9, r0
	str	r9, [ip, #76]
	vmov	r9, s7
	eor	lr, r9, r10
	eor	r10, r6, r10
	eor	r10, r10, fp
	eor	lr, lr, r1
	ldr	r1, [ip, #40]
	str	r10, [ip, #56]
	eor	lr, lr, r1
	str	lr, [ip, #40]
	eor	lr, lr, r7
	eor	r10, r10, r8
	str	r10, [ip, #120]
	ldr	r10, [ip, #68]
	vmov	r1, s9
	str	lr, [ip, #104]
	eor	r8, r1, r8
	vmov	fp, s5
	eor	r4, r10, r4
	eor	r4, r4, fp
	vmov	fp, s6
	eor	fp, r10, fp
	eor	r3, r3, fp
	eor	r0, r0, fp
	ldr	fp, [ip, #60]
	eor	r7, r10, r7
	eor	r0, r0, fp
	str	r0, [ip, #60]
	ldr	fp, [ip, #44]
	eor	r0, r0, r9
	eor	r3, r3, fp
	str	r3, [ip, #44]
	eor	r3, r3, r1
	str	r3, [ip, #108]
	str	r0, [ip, #124]
	vmov	r1, s1
	ldr	r0, [ip, #116]
	ldr	r3, [ip, #4]
	eor	r1, r1, r0
	eor	r1, r1, r9
	eor	r1, r1, r3
	str	r1, [ip, #4]
	eor	r1, r1, r10
	str	r1, [ip, #68]
	vmov	r1, s4
	eor	r3, r1, r6
	vmov	r9, s0
	eor	r10, r9, r3
	eor	r3, r5, r3
	eor	r3, r3, r2
	eor	r8, r8, r10
	ldr	r2, [ip, #36]
	eor	r4, r4, r10
	eor	r4, r4, r2
	str	r4, [ip, #36]
	eor	r4, r4, r1
	ldr	r1, [ip, #24]
	str	r4, [ip, #100]
	eor	r8, r8, r1
	str	r8, [ip, #24]
	eor	r8, r8, r9
	ldr	r1, [ip, #52]
	str	r8, [ip, #88]
	eor	r3, r3, r1
	str	r3, [ip, #52]
	eor	r3, r3, r0
	eor	r0, r0, r5
	vmov	r2, s11
	vmov	r1, s3
	str	r3, [ip, #116]
	vmov	r3, s10
	eor	r2, r2, r0
	eor	r1, r1, r0
	eor	r7, r7, r0
	ldr	r0, [ip, #20]
	eor	r2, r2, r3
	eor	r7, r7, r0
	str	r7, [ip, #20]
	ldr	r0, [ip, #8]
	eor	r7, r7, r5
	eor	r1, r1, r0
	ldr	r0, [ip, #32]
	str	r1, [ip, #8]
	eor	r2, r2, r0
	eor	r1, r1, r6
	str	r7, [ip, #84]
	str	r2, [ip, #32]
	ldr	r0, [ip, #96]
	str	r1, [ip, #72]
	eor	r2, r2, r0
	str	r2, [ip, #96]
	add	ip, ip, #128
	ldr	r0, [ip, #100]
	ldr	r1, [ip, #104]
	ldr	r2, [ip, #108]
	ldr	r3, [ip, #112]
	ldr	r4, [ip, #116]
	ldr	r5, [ip, #120]
	ldr	r6, [ip, #124]
	ldr	r7, [ip, #64]
	ldr	lr, [ip, #68]
	vmov	s0, r6
	vmov	s2, r3
	ldr	r8, [ip, #84]
	vmov	s3, r7
	vmov	s1, r1
	ldr	r1, [ip, #88]
	ldr	r3, [ip, #92]
	ldr	r7, [ip, #96]
	ldr	r9, [ip, #24]
	vmov	s4, r7
	eor	r7, r3, r8
	ldr	r6, [ip, #72]
	ldr	r10, [ip, #76]
	ldr	fp, [ip, #80]
	vmov	s5, r8
	eor	r8, r6, r2
	eor	r8, r8, r5
	eor	r8, r8, r0
	eor	r8, r8, fp
	eor	r8, r8, r7
	eor	r8, r8, r9
	str	r8, [ip, #24]
	eor	r8, r8, r1
	str	r8, [ip, #88]
	eor	r8, r4, r10
	vmov	s7, r8
	eor	r9, lr, r0
	vmov	s6, r0
	vmov	r0, s2
	vmov	r8, s3
	vmov	s8, r1
	eor	r1, r0, r8
	eor	r8, r3, r0
	vmov	s9, r3
	vmov	r3, s1
	vmov	s10, r1
	vmov	s11, r7
	eor	r1, r3, r7
	vmov	r7, s4
	vmov	s12, r8
	eor	r8, r7, r5
	vmov	s13, r5
	vmov	r7, s5
	eor	r5, r3, r7
	eor	r3, r9, r1
	eor	r1, lr, r1
	vmov	s14, r5
	eor	r5, r2, r10
	eor	r9, r10, r9
	vmov	s15, r1
	eor	r10, r4, r1
	ldr	r1, [ip, #20]
	vmov	s2, r6
	eor	r10, r10, r1
	eor	r1, fp, r8
	str	r10, [ip, #20]
	eor	r10, r10, r7
	str	r10, [ip, #84]
	eor	r3, r3, r1
	ldr	r10, [ip, #44]
	eor	r8, r6, r8
	eor	r3, r3, r10
	str	r3, [ip, #44]
	eor	r3, r3, r2
	str	r3, [ip, #108]
	eor	r1, r5, r1
	ldr	r3, [ip, #48]
	eor	r1, r1, r3
	str	r1, [ip, #48]
	eor	r1, r1, r0
	str	r1, [ip, #112]
	eor	r0, r6, r0
	vmov	r1, s8
	vmov	s8, r5
	vmov	r3, s0
	eor	r10, r1, r3
	vmov	r6, s1
	eor	r1, r1, r6
	vmov	r5, s7
	vmov	r6, s6
	eor	r7, r6, r3
	eor	r5, r5, r1
	eor	r5, r5, r7
	vmov	s7, r7
	ldr	r7, [ip, #4]
	eor	r5, r5, r7
	str	r5, [ip, #4]
	eor	r5, r5, lr
	str	r5, [ip, #68]
	eor	r5, r2, r1
	eor	r1, fp, r1
	eor	r0, r0, r1
	ldr	r7, [ip, #36]
	eor	r0, r0, r9
	eor	r0, r0, r7
	str	r0, [ip, #36]
	eor	r0, r0, r6
	str	r0, [ip, #100]
	vmov	r0, s13
	eor	r9, r0, r9
	vmov	r6, s12
	eor	r9, r9, r6
	ldr	r7, [ip, #60]
	ldr	lr, [ip, #16]
	eor	r9, r9, r7
	str	r9, [ip, #60]
	eor	r9, r9, r3
	vmov	r3, s10
	eor	r7, r4, r3
	eor	r10, r10, r7
	str	r9, [ip, #124]
	eor	r3, r1, r3
	vmov	r9, s4
	eor	r2, r2, r3
	eor	r2, r2, lr
	str	r2, [ip, #16]
	eor	r2, r2, fp
	str	r2, [ip, #80]
	eor	r1, r9, r1
	eor	r10, r10, r8
	ldr	r2, [ip, #56]
	ldr	fp, [ip, #40]
	eor	r10, r10, r2
	str	r10, [ip, #56]
	eor	r10, r10, r0
	str	r10, [ip, #120]
	vmov	r2, s3
	eor	r0, r0, r2
	vmov	r10, s5
	eor	r0, r0, r10
	vmov	r10, s7
	eor	r0, r0, r10
	eor	r0, r0, r5
	eor	r0, r0, fp
	eor	r5, r8, r5
	str	r0, [ip, #40]
	vmov	fp, s1
	eor	r0, r0, fp
	str	r0, [ip, #104]
	eor	r5, r5, r6
	ldr	r0, [ip, #0]
	eor	r5, r5, r0
	str	r5, [ip, #0]
	eor	r5, r5, r2
	str	r5, [ip, #64]
	vmov	r0, s8
	eor	r2, r10, r0
	vmov	r5, s11
	eor	r0, r5, r0
	eor	r5, r5, r10
	eor	r0, r0, r7
	eor	r5, r5, r8
	eor	r5, r5, r3
	ldr	r3, [ip, #12]
	eor	r0, r0, r1
	eor	r5, r5, r3
	ldr	r3, [ip, #32]
	str	r5, [ip, #12]
	eor	r0, r0, r3
	str	r0, [ip, #32]
	eor	r0, r0, r9
	str	r0, [ip, #96]
	ldr	r0, [ip, #76]
	eor	r5, r5, r0
	vmov	r0, s9
	str	r5, [ip, #76]
	eor	r3, r0, r2
	eor	r3, r3, r1
	vmov	r1, s2
	eor	r2, r1, r2
	vmov	r5, s15
	eor	r7, r7, r2
	eor	r7, r7, r5
	vmov	r5, s14
	eor	r5, r5, r2
	ldr	r2, [ip, #8]
	eor	r7, r7, r2
	ldr	r2, [ip, #28]
	str	r7, [ip, #8]
	eor	r3, r3, r2
	ldr	r2, [ip, #52]
	str	r3, [ip, #28]
	eor	r5, r5, r2
	str	r5, [ip, #52]
	eor	r7, r7, r1
	eor	r3, r3, r0
	eor	r5, r5, r4
	str	r7, [ip, #72]
	str	r3, [ip, #92]
	str	r5, [ip, #116]
	add	ip, ip, #128
	ldr	r6, [ip, #88]
	ldr	r7, [ip, #92]
	ldr	r8, [ip, #96]
	ldr	r9, [ip, #100]
	ldr	r10, [ip, #104]
	ldr	fp, [ip, #108]
	ldr	lr, [ip, #112]
	ldr	r3, [ip, #116]
	ldr	r2, [ip, #120]
	ldr	r5, [ip, #124]
	vmov	s1, r8
	ldr	r8, [ip, #72]
	ldr	r4, [ip, #76]
	vmov	s2, r2
	ldr	r2, [ip, #80]
	vmov	s3, r9
	ldr	r0, [ip, #20]
	eor	r1, r6, r10
	vmov	s0, r6
	ldr	r6, [ip, #68]
	vmov	s4, r5
	ldr	r9, [ip, #84]
	eor	r5, r6, r7
	vmov	s5, r7
	vmov	s6, r4
	eor	r7, lr, r4
	eor	r4, r10, r3
	eor	r4, r4, r2
	eor	r4, r4, r5
	eor	r4, r4, r0
	str	r4, [ip, #20]
	eor	r4, r4, r9
	str	r4, [ip, #84]
	eor	r0, fp, r9
	eor	r4, r6, r8
	eor	r4, r4, r1
	vmov	s7, r6
	vmov	s8, r4
	vmov	s10, r0
	vmov	s9, r2
	vmov	r4, s4
	vmov	r6, s3
	eor	r2, r6, r4
	vmov	s11, r8
	vmov	r6, s2
	eor	r9, r9, r2
	eor	r9, r6, r9
	ldr	r6, [ip, #64]
	eor	r8, r3, r2
	vmov	s12, r3
	eor	r3, r6, r1
	eor	r1, fp, r1
	vmov	s13, fp
	eor	fp, lr, r6
	vmov	s14, r6
	ldr	r0, [ip, #60]
	eor	r1, r1, r5
	eor	fp, fp, r5
	eor	r6, r3, r9
	vmov	s15, r9
	ldr	r9, [ip, #40]
	eor	r6, r6, r9
	str	r6, [ip, #40]
	eor	r6, r6, r10
	str	r6, [ip, #104]
	eor	r6, r2, r7
	eor	r6, r6, r5
	eor	r6, r6, r0
	str	r6, [ip, #60]
	eor	r6, r6, r4
	vmov	r4, s10
	str	r6, [ip, #124]
	eor	r2, r10, r2
	vmov	r0, s11
	eor	r10, r0, r10
	eor	r10, r4, r10
	eor	r10, r8, r10
	eor	fp, fp, r10
	eor	r10, r7, r10
	ldr	r6, [ip, #8]
	vmov	s4, r10
	eor	fp, fp, r6
	str	fp, [ip, #8]
	eor	fp, fp, r0
	vmov	r6, s2
	vmov	s10, r8
	str	fp, [ip, #72]
	vmov	r9, s9
	eor	fp, lr, r9
	eor	fp, fp, r4
	vmov	r10, s3
	eor	r4, r10, r4
	eor	r0, r0, r6
	eor	fp, fp, r3
	ldr	r8, [ip, #16]
	eor	r5, r5, r4
	eor	fp, fp, r8
	str	fp, [ip, #16]
	eor	fp, fp, r9
	vmov	r8, s12
	str	fp, [ip, #80]
	eor	fp, r8, r4
	eor	r4, r9, r4
	vmov	s11, fp
	vmov	fp, s1
	eor	r9, fp, r9
	eor	r4, r4, r0
	eor	r0, fp, r0
	eor	r0, lr, r0
	ldr	fp, [ip, #24]
	eor	r7, r9, r7
	eor	r4, r4, fp
	eor	r2, r2, r9
	eor	r9, r6, r9
	eor	r1, r1, r0
	str	r4, [ip, #24]
	vmov	fp, s0
	eor	r4, r4, fp
	str	r4, [ip, #88]
	ldr	r4, [ip, #0]
	eor	r5, r5, r9
	eor	r1, r1, r4
	ldr	r4, [ip, #44]
	str	r1, [ip, #0]
	eor	r5, r5, r4
	vmov	r4, s13
	str	r5, [ip, #44]
	eor	r5, r5, r4
	str	r5, [ip, #108]
	vmov	r5, s14
	eor	r1, r1, r5
	eor	fp, fp, r5
	str	r1, [ip, #64]
	vmov	r5, s8
	vmov	r1, s6
	eor	r4, r4, r1
	eor	r5, r5, r7
	ldr	lr, [ip, #36]
	eor	r2, r2, r4
	eor	r5, r5, lr
	str	r5, [ip, #36]
	eor	fp, fp, r8
	eor	fp, fp, r0
	ldr	r0, [ip, #28]
	eor	r5, r5, r10
	eor	r2, r2, r0
	str	r5, [ip, #100]
	eor	r4, r8, r4
	eor	r7, r3, r7
	str	r2, [ip, #28]
	vmov	r0, s5
	eor	r2, r2, r0
	str	r2, [ip, #92]
	vmov	r2, s11
	eor	r0, r0, r7
	vmov	r5, s15
	eor	r4, r4, r9
	eor	r2, r2, r0
	eor	r5, r5, r0
	ldr	r0, [ip, #12]
	eor	r5, r5, r0
	ldr	r0, [ip, #32]
	str	r5, [ip, #12]
	eor	r2, r2, r0
	eor	r5, r5, r1
	vmov	r0, s7
	eor	r1, r0, r1
	eor	r1, r1, r3
	vmov	r3, s10
	eor	r1, r1, r3
	str	r2, [ip, #32]
	vmov	r3, s1
	eor	r2, r2, r3
	str	r2, [ip, #96]
	ldr	r2, [ip, #4]
	str	r5, [ip, #76]
	eor	r1, r1, r2
	str	r1, [ip, #4]
	eor	r1, r1, r0
	str	r1, [ip, #68]
	ldr	r0, [ip, #56]
	vmov	r1, s4
	eor	fp, fp, r0
	str	fp, [ip, #56]
	ldr	r0, [ip, #52]
	eor	fp, fp, r6
	eor	r1, r1, r0
	str	r1, [ip, #52]
	eor	r1, r1, r8
	ldr	r0, [ip, #48]
	str	fp, [ip, #120]
	eor	r4, r4, r0
	ldr	r0, [ip, #112]
	str	r4, [ip, #48]
	eor	r4, r4, r0
	str	r1, [ip, #116]
	str	r4, [ip, #112]
	add	ip, ip, #128
	ldr	r9, [ip, #84]
	ldr	r10, [ip, #88]
	ldr	fp, [ip, #92]
	ldr	lr, [ip, #96]
	ldr	r3, [ip, #100]
	ldr	r2, [ip, #104]
	ldr	r1, [ip, #108]
	ldr	r0, [ip, #112]
	ldr	r4, [ip, #64]
	ldr	r5, [ip, #68]
	ldr	r6, [ip, #72]
	ldr	r7, [ip, #76]
	ldr	r8, [ip, #80]
	vmov	s8, r4
	vmov	s2, r7
	vmov	s0, r3
	vmov	s5, lr
	ldr	r3, [ip, #116]
	vmov	s1, r6
	ldr	r6, [ip, #120]
	ldr	r7, [ip, #124]
	vmov	s4, r3
	vmov	s3, r7
	eor	r3, lr, r6
	ldr	r7, [ip, #16]
	vmov	s7, r3
	eor	lr, r10, r2
	eor	r3, r1, r4
	vmov	s9, lr
	eor	r3, r3, r8
	eor	r4, fp, r0
	vmov	s6, r6
	eor	r6, r2, r9
	eor	r3, r3, r4
	eor	r3, r3, lr
	eor	r3, r3, r7
	vmov	lr, s4
	eor	r7, r5, r10
	eor	r7, r7, lr
	ldr	lr, [ip, #20]
	eor	r7, r7, r6
	str	r3, [ip, #16]
	eor	r3, r3, r8
	eor	r7, r7, lr
	str	r7, [ip, #20]
	str	r3, [ip, #80]
	eor	r7, r7, r9
	eor	r9, r1, r9
	vmov	s10, r9
	str	r7, [ip, #84]
	eor	r9, r2, r4
	vmov	r7, s2
	eor	lr, r7, r1
	eor	r3, r5, fp
	eor	r2, r8, lr
	vmov	s12, lr
	eor	r3, r3, r1
	eor	r8, r8, r6
	eor	r6, r6, lr
	eor	r3, r3, r8
	ldr	lr, [ip, #44]
	vmov	s11, r6
	vmov	s15, r8
	vmov	r6, s7
	eor	r3, r3, r6
	eor	r3, r3, lr
	eor	lr, r5, r4
	str	r3, [ip, #44]
	eor	r3, r3, r1
	eor	r1, r7, r8
	vmov	s14, r1
	eor	r4, r4, r1
	ldr	r8, [ip, #36]
	vmov	s13, r4
	str	r3, [ip, #108]
	vmov	r3, s1
	eor	r4, r5, r3
	eor	r4, r4, r0
	vmov	r5, s0
	eor	r1, r10, r5
	eor	r4, r4, r1
	eor	r4, r4, r2
	eor	r4, r4, r8
	vmov	r8, s3
	str	r4, [ip, #36]
	eor	r4, r4, r5
	str	r4, [ip, #100]
	eor	r2, r8, r2
	ldr	r4, [ip, #48]
	eor	r2, r2, r6
	eor	r2, r2, r4
	str	r2, [ip, #48]
	ldr	r4, [ip, #24]
	eor	r2, r2, r0
	str	r2, [ip, #112]
	vmov	r0, s6
	eor	r2, r7, r0
	eor	r7, r3, r8
	eor	r6, r3, r0
	vmov	s7, r2
	eor	r2, fp, r6
	eor	r2, r2, r1
	eor	r9, r9, r6
	vmov	r1, s10
	eor	r2, r2, r1
	ldr	r1, [ip, #0]
	eor	r2, r2, r4
	vmov	r4, s12
	str	r2, [ip, #24]
	eor	r2, r2, r10
	str	r2, [ip, #88]
	vmov	r2, s5
	eor	r10, r10, r2
	vmov	r2, s8
	eor	r4, r4, r10
	eor	r9, r9, r4
	eor	r10, r2, r10
	eor	r9, r9, r1
	eor	r1, r5, r6
	eor	r6, r6, lr
	str	r9, [ip, #0]
	eor	r9, r9, r2
	str	r9, [ip, #64]
	vmov	r2, s11
	ldr	r9, [ip, #52]
	eor	r5, r5, r8
	eor	r1, r1, r2
	eor	r1, r1, r9
	vmov	r9, s15
	eor	r9, r5, r9
	eor	r9, r9, r4
	ldr	r4, [ip, #28]
	str	r1, [ip, #52]
	eor	r9, r9, r4
	str	r9, [ip, #28]
	vmov	r4, s4
	eor	r9, r9, fp
	str	r9, [ip, #92]
	eor	r1, r1, r4
	str	r1, [ip, #116]
	eor	r1, r4, r5
	vmov	r9, s9
	eor	r5, r5, r10
	eor	r4, r4, r10
	ldr	r10, [ip, #8]
	eor	r7, r7, r4
	eor	r6, r6, r5
	eor	lr, lr, r1
	eor	r1, r3, r1
	eor	r1, r1, r9
	eor	r2, r2, lr
	vmov	r9, s14
	eor	r6, r6, r9
	eor	r2, r2, r10
	vmov	r9, s13
	str	r2, [ip, #8]
	eor	r5, r0, r5
	ldr	r10, [ip, #56]
	eor	r9, r9, r4
	vmov	r4, s10
	eor	r5, r5, r4
	eor	r2, r2, r3
	eor	r7, r7, r10
	str	r7, [ip, #56]
	eor	r7, r7, r0
	str	r2, [ip, #72]
	ldr	r4, [ip, #32]
	ldr	r0, [ip, #104]
	eor	r9, r9, r4
	ldr	r10, [ip, #60]
	str	r9, [ip, #32]
	ldr	r4, [ip, #4]
	str	r7, [ip, #120]
	eor	r1, r1, r4
	str	r1, [ip, #4]
	vmov	r4, s7
	eor	r4, r4, lr
	eor	r4, r4, r10
	str	r4, [ip, #60]
	eor	r4, r4, r8
	str	r4, [ip, #124]
	ldr	r10, [ip, #12]
	eor	r6, r6, r10
	vmov	r10, s2
	str	r6, [ip, #12]
	eor	r6, r6, r10
	str	r6, [ip, #76]
	ldr	r6, [ip, #40]
	eor	r5, r5, r6
	ldr	r6, [ip, #68]
	str	r5, [ip, #40]
	eor	r1, r1, r6
	str	r1, [ip, #68]
	vmov	r1, s5
	eor	r9, r9, r1
	eor	r5, r5, r0
	str	r5, [ip, #104]
	str	r9, [ip, #96]
	add	ip, ip, #128
	ldr	r0, [ip, #72]
	ldr	r1, [ip, #76]
	ldr	r2, [ip, #80]
	ldr	r3, [ip, #84]
	ldr	r4, [ip, #88]
	ldr	r5, [ip, #92]
	ldr	r6, [ip, #96]
	ldr	r7, [ip, #100]
	ldr	r8, [ip, #104]
	ldr	r9, [ip, #108]
	ldr	r10, [ip, #112]
	ldr	fp, [ip, #116]
	ldr	lr, [ip, #120]
	vmov	s0, r6
	vmov	s2, lr
	ldr	r6, [ip, #124]
	vmov	s3, r0
	vmov	s1, r6
	ldr	r0, [ip, #68]
	vmov	s4, r5
	eor	r5, r0, fp
	ldr	lr, [ip, #64]
	vmov	s5, r0
	eor	r0, r4, lr
	eor	lr, r7, r5
	vmov	s6, lr
	eor	lr, r1, r9
	vmov	s7, r1
	eor	r1, r4, r8
	eor	r1, r1, r2
	ldr	r6, [ip, #20]
	eor	r1, r1, r5
	eor	r1, r1, r6
	str	r1, [ip, #20]
	eor	r1, r1, r3
	str	r1, [ip, #84]
	vmov	r1, s4
	eor	r6, r1, r10
	eor	r1, r7, r3
	vmov	s8, r6
	vmov	r7, s3
	eor	r6, r7, r8
	vmov	s9, r6
	vmov	s10, r5
	vmov	r6, s2
	vmov	s11, r1
	eor	r5, r6, r1
	eor	r1, r9, r3
	eor	r1, r1, r2
	vmov	s12, r3
	eor	r1, r1, r0
	eor	r3, r7, lr
	vmov	s13, lr
	eor	lr, r8, r10
	eor	lr, lr, fp
	eor	lr, lr, r5
	eor	lr, lr, r3
	eor	r3, r4, r3
	vmov	s14, r3
	ldr	r3, [ip, #52]
	eor	lr, lr, r3
	eor	r3, r7, r4
	str	lr, [ip, #52]
	eor	r3, r3, r9
	eor	lr, lr, fp
	str	lr, [ip, #116]
	eor	r3, r3, r5
	ldr	lr, [ip, #24]
	vmov	r7, s9
	eor	r3, r3, lr
	str	r3, [ip, #24]
	eor	r3, r3, r4
	str	r3, [ip, #88]
	vmov	r3, s1
	eor	r4, r9, r3
	vmov	lr, s10
	eor	r4, r4, lr
	eor	lr, r6, fp
	eor	fp, fp, r0
	eor	r0, r3, r0
	vmov	s9, fp
	vmov	s10, r4
	eor	r7, r7, r0
	eor	r5, r5, r0
	vmov	r0, s6
	ldr	fp, [ip, #4]
	eor	r7, r7, r0
	eor	r7, r7, fp
	str	r7, [ip, #4]
	vmov	fp, s5
	eor	r7, r7, fp
	str	r7, [ip, #68]
	vmov	r4, s8
	vmov	r7, s7
	eor	r9, r7, r4
	eor	r9, r9, r0
	ldr	r0, [ip, #60]
	eor	r4, r8, r4
	eor	r9, r9, r0
	str	r9, [ip, #60]
	eor	r9, r9, r3
	str	r9, [ip, #124]
	ldr	r0, [ip, #16]
	eor	r1, r1, r4
	eor	r1, r1, r0
	str	r1, [ip, #16]
	eor	r1, r1, r2
	vmov	r0, s0
	str	r1, [ip, #80]
	eor	r2, r0, r2
	vmov	r1, s13
	eor	r3, r3, r2
	eor	r1, r1, r3
	eor	lr, lr, r1
	ldr	r3, [ip, #48]
	vmov	s1, r1
	eor	lr, lr, r3
	str	lr, [ip, #48]
	eor	lr, lr, r10
	vmov	r3, s4
	str	lr, [ip, #112]
	eor	r9, r3, r6
	vmov	lr, s12
	eor	r9, r9, lr
	eor	lr, r7, r2
	eor	r2, fp, r2
	eor	fp, fp, r0
	eor	fp, fp, r6
	eor	r10, r10, r2
	eor	r9, r9, r2
	vmov	r1, s14
	eor	r2, r4, r2
	eor	r2, r2, r5
	eor	fp, fp, r4
	eor	r10, r10, r1
	ldr	r3, [ip, #36]
	eor	fp, fp, r1
	eor	r10, r10, r3
	str	r10, [ip, #36]
	ldr	r3, [ip, #100]
	eor	r5, r0, r5
	eor	r10, r10, r3
	ldr	r3, [ip, #44]
	str	r10, [ip, #100]
	eor	r9, r9, r3
	ldr	r3, [ip, #40]
	str	r9, [ip, #44]
	eor	r5, r5, r3
	str	r5, [ip, #40]
	ldr	r1, [ip, #108]
	eor	r5, r5, r8
	eor	r9, r9, r1
	ldr	r1, [ip, #0]
	str	r9, [ip, #108]
	eor	fp, fp, r1
	ldr	r1, [ip, #12]
	str	fp, [ip, #0]
	eor	r2, r2, r1
	str	r2, [ip, #12]
	vmov	r1, s11
	eor	r2, r2, r7
	str	r2, [ip, #76]
	eor	r4, r1, r4
	vmov	r2, s10
	eor	lr, lr, r4
	vmov	r3, s9
	eor	r2, r2, r4
	ldr	r4, [ip, #64]
	eor	lr, lr, r3
	eor	fp, fp, r4
	vmov	r4, s4
	eor	r8, r4, r8
	eor	r8, r8, r1
	vmov	r1, s1
	eor	r8, r8, r1
	ldr	r1, [ip, #8]
	str	r5, [ip, #104]
	eor	r2, r2, r1
	ldr	r1, [ip, #32]
	str	fp, [ip, #64]
	eor	lr, lr, r1
	str	lr, [ip, #32]
	eor	lr, lr, r0
	str	r2, [ip, #8]
	vmov	r1, s3
	eor	r2, r2, r1
	eor	r1, r1, r0
	str	r2, [ip, #72]
	ldr	r2, [ip, #28]
	eor	r1, r1, r3
	eor	r8, r8, r2
	str	r8, [ip, #28]
	eor	r8, r8, r4
	ldr	r0, [ip, #56]
	str	lr, [ip, #96]
	eor	r1, r1, r0
	str	r1, [ip, #56]
	eor	r1, r1, r6
	str	r8, [ip, #92]
	str	r1, [ip, #120]
	add	ip, ip, #128
	ldr	r1, [ip, #124]
	ldr	r5, [ip, #92]
	ldr	r6, [ip, #96]
	ldr	r7, [ip, #100]
	ldr	r8, [ip, #104]
	ldr	r9, [ip, #108]
	ldr	r10, [ip, #112]
	ldr	fp, [ip, #116]
	ldr	r0, [ip, #120]
	ldr	r3, [ip, #84]
	ldr	r4, [ip, #88]
	vmov	s0, r5
	ldr	lr, [ip, #68]
	ldr	r5, [ip, #72]
	vmov	s2, lr
	vmov	s1, fp
	ldr	fp, [ip, #76]
	ldr	r2, [ip, #80]
	vmov	s3, r5
	vmov	s4, r8
	ldr	r5, [ip, #64]
	ldr	lr, [ip, #24]
	vmov	s5, r5
	eor	r5, r7, fp
	vmov	s6, r7
	vmov	s7, fp
	eor	r7, r9, r10
	ldr	r8, [ip, #48]
	vmov	s8, r1
	eor	fp, r10, r1
	eor	r1, r3, fp
	vmov	s9, r3
	eor	r3, r9, r0
	eor	r3, r3, r5
	eor	r3, r3, lr
	str	r3, [ip, #24]
	eor	lr, r2, r5
	eor	r7, r7, lr
	eor	r7, r7, r8
	eor	r3, r3, r4
	str	r3, [ip, #88]
	str	r7, [ip, #48]
	eor	r7, r7, r10
	str	r7, [ip, #112]
	eor	r3, r4, r6
	eor	r8, r6, r5
	eor	lr, fp, lr
	vmov	r7, s7
	eor	fp, r7, fp
	vmov	s10, r5
	vmov	r6, s5
	eor	r5, r9, r6
	eor	r5, r3, r5
	vmov	s11, r5
	eor	r1, r1, r5
	ldr	r5, [ip, #40]
	eor	r3, r0, r3
	eor	r1, r1, r5
	vmov	r5, s4
	str	r1, [ip, #40]
	eor	r1, r1, r5
	str	r1, [ip, #104]
	eor	r1, r5, r9
	eor	r4, r4, r1
	vmov	s12, r4
	eor	r8, r1, r8
	vmov	r9, s3
	eor	r8, r9, r8
	vmov	r4, s2
	vmov	s13, r8
	eor	r8, r4, r1
	eor	r10, r10, r8
	eor	r8, r2, r8
	vmov	s14, r8
	eor	r8, r9, r3
	eor	r1, r6, r1
	eor	r3, r3, r10
	eor	r1, r1, r8
	ldr	r9, [ip, #56]
	eor	fp, fp, r8
	eor	r1, r1, r9
	eor	r8, r5, r8
	str	r1, [ip, #56]
	ldr	r9, [ip, #16]
	eor	r1, r1, r0
	eor	r10, r10, r9
	str	r10, [ip, #16]
	eor	r10, r10, r2
	str	r10, [ip, #80]
	ldr	r9, [ip, #0]
	str	r1, [ip, #120]
	eor	r3, r3, r9
	str	r3, [ip, #0]
	eor	r3, r3, r6
	vmov	r1, s1
	str	r3, [ip, #64]
	eor	r6, r1, r6
	eor	r5, r4, r5
	eor	r8, r8, lr
	ldr	r2, [ip, #12]
	eor	r6, r5, r6
	eor	r8, r8, r2
	str	r8, [ip, #12]
	eor	r8, r8, r7
	vmov	r2, s14
	str	r8, [ip, #76]
	eor	fp, fp, r2
	ldr	r3, [ip, #36]
	vmov	r7, s8
	eor	fp, fp, r3
	vmov	r8, s13
	vmov	r3, s6
	str	fp, [ip, #36]
	eor	fp, fp, r3
	str	fp, [ip, #100]
	eor	r9, r7, r8
	ldr	r10, [ip, #28]
	vmov	fp, s10
	eor	r9, r9, r10
	str	r9, [ip, #28]
	vmov	r10, s0
	eor	r9, r9, r10
	str	r9, [ip, #92]
	eor	r9, r10, r7
	eor	fp, fp, r9
	eor	fp, fp, r5
	ldr	r5, [ip, #60]
	eor	r3, r3, r9
	eor	fp, fp, r5
	ldr	r5, [ip, #20]
	str	fp, [ip, #60]
	eor	fp, fp, r7
	eor	r5, r6, r5
	str	fp, [ip, #124]
	vmov	r7, s9
	str	r5, [ip, #20]
	eor	r5, r5, r7
	eor	r7, r1, r7
	str	r5, [ip, #84]
	eor	r0, r0, r7
	eor	r10, r10, r7
	eor	r0, r0, r3
	eor	r6, r3, r6
	ldr	r5, [ip, #4]
	eor	r0, r0, r2
	eor	r6, r6, r5
	str	r6, [ip, #4]
	eor	r6, r6, r4
	str	r6, [ip, #68]
	eor	r8, r7, r8
	ldr	r4, [ip, #52]
	eor	lr, lr, r10
	eor	r8, r8, r4
	vmov	r3, s12
	str	r8, [ip, #52]
	eor	r8, r8, r1
	vmov	r2, s11
	ldr	r1, [ip, #44]
	ldr	r4, [ip, #8]
	eor	r0, r0, r1
	eor	r3, r3, lr
	eor	r3, r3, r4
	eor	r2, r2, lr
	str	r3, [ip, #8]
	vmov	r1, s3
	eor	r3, r3, r1
	str	r8, [ip, #116]
	str	r0, [ip, #44]
	ldr	r1, [ip, #108]
	str	r3, [ip, #72]
	eor	r0, r0, r1
	str	r0, [ip, #108]
	ldr	r0, [ip, #32]
	eor	r2, r2, r0
	ldr	r0, [ip, #96]
	str	r2, [ip, #32]
	eor	r2, r2, r0
	str	r2, [ip, #96]
	add	ip, ip, #128
	ldr	r1, [ip, #64]
	ldr	r2, [ip, #68]
	ldr	r3, [ip, #72]
	ldr	r4, [ip, #76]
	ldr	r5, [ip, #80]
	ldr	r6, [ip, #84]
	ldr	r7, [ip, #88]
	ldr	r8, [ip, #92]
	ldr	r9, [ip, #96]
	ldr	r10, [ip, #100]
	ldr	fp, [ip, #104]
	ldr	lr, [ip, #108]
	ldr	r0, [ip, #112]
	vmov	s0, r3
	vmov	s1, r4
	vmov	s2, r8
	vmov	s5, lr
	vmov	s3, r10
	eor	r10, fp, r1
	eor	r10, r10, r6
	eor	lr, r7, r9
	ldr	r3, [ip, #116]
	ldr	r4, [ip, #120]
	ldr	r8, [ip, #124]
	vmov	s4, r1
	eor	lr, lr, r0
	eor	lr, lr, r4
	vmov	s6, r9
	vmov	s8, lr
	eor	r10, r10, r2
	eor	r9, r5, r3
	vmov	s7, r5
	eor	r1, r8, r6
	eor	r10, r10, r9
	ldr	lr, [ip, #20]
	ldr	r5, [ip, #4]
	eor	r10, r10, lr
	eor	lr, r4, r2
	str	r10, [ip, #20]
	eor	r10, r10, r6
	str	r10, [ip, #84]
	eor	r6, r0, r6
	vmov	s9, r0
	eor	r0, fp, r8
	eor	r0, r0, r3
	eor	r10, r7, r8
	vmov	r3, s5
	eor	r8, r3, r9
	vmov	s10, r8
	eor	r1, r1, lr
	vmov	s11, lr
	vmov	lr, s2
	vmov	r8, s3
	vmov	s12, r6
	eor	r6, r8, lr
	eor	r0, r0, r6
	eor	r9, r6, r9
	eor	r1, r1, r9
	eor	r0, r0, r5
	ldr	r8, [ip, #44]
	str	r0, [ip, #4]
	eor	r1, r1, r8
	str	r1, [ip, #44]
	vmov	r8, s1
	eor	r0, r0, r2
	str	r0, [ip, #68]
	eor	r1, r1, r3
	eor	r0, r4, r3
	str	r1, [ip, #108]
	eor	r6, r8, r6
	eor	r9, r10, r9
	ldr	r1, [ip, #24]
	eor	r0, r0, r6
	eor	r0, r0, r1
	str	r0, [ip, #24]
	eor	r0, r0, r7
	str	r0, [ip, #88]
	vmov	r0, s8
	eor	r3, fp, r3
	vmov	r1, s0
	eor	r0, r0, r3
	eor	r5, r1, r3
	vmov	r7, s12
	eor	r3, r3, r7
	eor	r9, r9, r3
	eor	r2, r2, r3
	ldr	r3, [ip, #8]
	eor	r9, r9, r3
	str	r9, [ip, #8]
	eor	r9, r9, r1
	str	r9, [ip, #72]
	ldr	r1, [ip, #16]
	vmov	r9, s11
	eor	r2, r2, r1
	vmov	r1, s7
	str	r2, [ip, #16]
	eor	r2, r2, r1
	str	r2, [ip, #80]
	vmov	r2, s6
	eor	r3, r2, r10
	eor	r10, r1, r10
	eor	r10, r10, r5
	eor	r10, r10, r9
	eor	r1, r1, fp
	eor	r1, r1, r4
	vmov	s0, r10
	ldr	r10, [ip, #0]
	eor	r1, r1, r3
	eor	r0, r0, r10
	str	r0, [ip, #0]
	vmov	r10, s4
	eor	r0, r0, r10
	str	r0, [ip, #64]
	eor	r10, r10, r3
	eor	r3, r3, r5
	eor	r3, r3, r6
	eor	r6, fp, r6
	eor	r6, r6, r9
	ldr	r0, [ip, #60]
	eor	r6, r6, r0
	ldr	r0, [ip, #124]
	str	r6, [ip, #60]
	eor	r6, r6, r0
	ldr	r0, [ip, #28]
	str	r6, [ip, #124]
	eor	r3, r3, r0
	eor	r0, r7, r10
	str	r3, [ip, #28]
	eor	r3, r3, lr
	str	r3, [ip, #92]
	ldr	r3, [ip, #40]
	eor	lr, lr, r10
	eor	r0, r0, r3
	str	r0, [ip, #40]
	eor	r0, r0, fp
	str	r0, [ip, #104]
	eor	r7, r8, r7
	eor	lr, lr, r7
	vmov	r0, s10
	ldr	r3, [ip, #32]
	eor	lr, lr, r0
	eor	lr, lr, r3
	str	lr, [ip, #32]
	eor	lr, lr, r2
	vmov	r3, s3
	eor	r2, r2, r3
	eor	r2, r2, r5
	eor	r5, r4, r5
	eor	r2, r2, r7
	ldr	r6, [ip, #52]
	str	lr, [ip, #96]
	eor	r2, r2, r6
	ldr	r6, [ip, #116]
	str	r2, [ip, #52]
	eor	r2, r2, r6
	str	r2, [ip, #116]
	eor	r5, r5, r10
	ldr	r2, [ip, #56]
	eor	r5, r5, r2
	str	r5, [ip, #56]
	eor	r5, r5, r4
	vmov	r2, s9
	eor	r4, r3, r2
	str	r5, [ip, #120]
	eor	r1, r1, r4
	ldr	r5, [ip, #12]
	eor	r4, r8, r4
	eor	r1, r1, r5
	str	r1, [ip, #12]
	vmov	r5, s0
	eor	r5, r5, r4
	eor	r4, r4, r0
	ldr	r0, [ip, #48]
	eor	r1, r1, r8
	eor	r4, r4, r0
	ldr	r0, [ip, #36]
	str	r4, [ip, #48]
	eor	r5, r5, r0
	str	r5, [ip, #36]
	eor	r4, r4, r2
	eor	r5, r5, r3
	str	r4, [ip, #112]
	str	r1, [ip, #76]
	str	r5, [ip, #100]
	add	ip, ip, #128
	ldr	r4, [ip, #96]
	ldr	r5, [ip, #100]
	ldr	r2, [ip, #104]
	ldr	r3, [ip, #108]
	ldr	r6, [ip, #116]
	ldr	r7, [ip, #120]
	ldr	r8, [ip, #124]
	ldr	r9, [ip, #64]
	ldr	r10, [ip, #68]
	ldr	fp, [ip, #72]
	ldr	lr, [ip, #76]
	ldr	r0, [ip, #80]
	ldr	r1, [ip, #84]
	vmov	s1, r4
	vmov	s0, r7
	ldr	r7, [ip, #88]
	ldr	r4, [ip, #92]
	vmov	s2, fp
	eor	fp, r8, r1
	vmov	s3, fp
	vmov	s4, r1
	ldr	fp, [ip, #60]
	eor	r1, lr, r5
	vmov	s6, lr
	vmov	s5, r5
	eor	lr, r2, r3
	eor	r5, r6, r4
	vmov	s7, r4
	eor	r4, r10, r2
	vmov	s8, r6
	ldr	r2, [ip, #20]
	vmov	s9, r4
	eor	r6, r5, r4
	eor	r4, r1, r6
	eor	r4, r4, fp
	str	r4, [ip, #60]
	eor	r4, r4, r8
	eor	fp, r0, r5
	str	r4, [ip, #124]
	eor	r5, r9, r5
	vmov	s10, r5
	eor	r4, r9, r6
	vmov	s11, r9
	eor	r9, r7, r4
	eor	r9, r9, r2
	ldr	r5, [ip, #4]
	vmov	r2, s4
	str	r9, [ip, #20]
	eor	r9, r9, r2
	str	r9, [ip, #84]
	eor	r9, r8, r0
	vmov	s4, r9
	vmov	r9, s2
	eor	r8, r8, r9
	eor	r2, r2, r1
	vmov	r9, s1
	vmov	s12, r7
	eor	r7, r9, lr
	eor	r9, r3, r1
	eor	r1, r1, r8
	eor	r1, r1, r4
	eor	r1, r1, r5
	str	r1, [ip, #4]
	eor	r1, r1, r10
	str	r1, [ip, #68]
	vmov	r1, s0
	vmov	s13, lr
	vmov	r4, s8
	eor	lr, r1, r0
	eor	r5, r1, r4
	vmov	r1, s3
	eor	r6, r6, lr
	eor	r6, r6, r1
	ldr	r1, [ip, #44]
	eor	r6, r6, r1
	str	r6, [ip, #44]
	eor	r6, r6, r3
	eor	r3, r8, r2
	str	r6, [ip, #108]
	eor	r7, r3, r7
	eor	fp, fp, r3
	eor	r8, r8, lr
	vmov	r6, s12
	eor	lr, r6, lr
	vmov	s14, r8
	ldr	r1, [ip, #112]
	eor	r5, r5, r7
	ldr	r3, [ip, #52]
	ldr	r8, [ip, #28]
	eor	r5, r5, r3
	vmov	r3, s7
	str	r5, [ip, #52]
	eor	r5, r5, r4
	eor	r7, r3, r7
	eor	r7, r7, r8
	str	r7, [ip, #28]
	eor	r7, r7, r3
	str	r5, [ip, #116]
	eor	lr, lr, r9
	ldr	r4, [ip, #24]
	str	r7, [ip, #92]
	eor	lr, lr, r4
	str	lr, [ip, #24]
	eor	lr, lr, r6
	vmov	r5, s4
	str	lr, [ip, #88]
	eor	r7, r1, r5
	eor	r7, r7, r9
	ldr	r8, [ip, #48]
	eor	r6, r6, r1
	eor	r7, r7, r8
	str	r7, [ip, #48]
	eor	r7, r7, r1
	eor	r1, r10, r1
	eor	r1, r1, r3
	str	r7, [ip, #112]
	vmov	r3, s13
	ldr	r4, [ip, #0]
	ldr	r7, [ip, #16]
	eor	r1, r1, r3
	eor	r1, r1, r7
	str	r1, [ip, #16]
	eor	r1, r1, r0
	vmov	r0, s0
	str	r1, [ip, #80]
	vmov	r7, s11
	eor	r1, r0, r3
	eor	r3, r7, r3
	eor	r8, r6, r3
	vmov	r9, s1
	eor	r6, r9, r6
	vmov	lr, s10
	eor	lr, lr, r6
	eor	lr, lr, r2
	eor	lr, lr, r5
	vmov	r2, s3
	eor	fp, fp, r8
	eor	r2, r2, r8
	ldr	r5, [ip, #40]
	eor	r10, r10, r6
	eor	r2, r2, r5
	vmov	r5, s6
	eor	r10, r5, r10
	eor	r1, r1, r10
	eor	r1, r1, r4
	vmov	r8, s14
	ldr	r4, [ip, #8]
	str	r1, [ip, #0]
	eor	fp, fp, r4
	eor	r1, r1, r7
	str	r1, [ip, #64]
	ldr	r1, [ip, #32]
	str	r2, [ip, #40]
	ldr	r5, [ip, #104]
	eor	lr, lr, r1
	eor	r2, r2, r5
	str	r2, [ip, #104]
	str	lr, [ip, #32]
	eor	lr, lr, r9
	eor	r10, r10, r8
	ldr	r2, [ip, #36]
	str	fp, [ip, #8]
	eor	r10, r10, r2
	vmov	r4, s2
	eor	fp, fp, r4
	eor	r4, r4, r6
	eor	r4, r4, r3
	ldr	r3, [ip, #56]
	str	r10, [ip, #36]
	eor	r4, r4, r3
	vmov	r2, s5
	eor	r10, r10, r2
	str	r4, [ip, #56]
	eor	r4, r4, r0
	str	r10, [ip, #100]
	vmov	r5, s9
	eor	r2, r2, r6
	eor	r2, r2, r5
	str	fp, [ip, #72]
	eor	r2, r2, r8
	ldr	r3, [ip, #12]
	str	r4, [ip, #120]
	eor	r2, r2, r3
	str	r2, [ip, #12]
	vmov	r0, s6
	eor	r2, r2, r0
	str	lr, [ip, #96]
	str	r2, [ip, #76]
	add	ip, ip, #128
	ldr	r0, [ip, #108]
	ldr	r1, [ip, #112]
	ldr	r2, [ip, #116]
	ldr	r3, [ip, #120]
	ldr	r4, [ip, #124]
	ldr	r10, [ip, #64]
	ldr	fp, [ip, #68]
	ldr	lr, [ip, #72]
	ldr	r5, [ip, #76]
	ldr	r8, [ip, #80]
	vmov	s0, r10
	ldr	r10, [ip, #84]
	ldr	r6, [ip, #88]
	ldr	r9, [ip, #92]
	ldr	r7, [ip, #96]
	vmov	s1, r6
	ldr	r6, [ip, #100]
	vmov	s2, lr
	vmov	s3, r3
	ldr	lr, [ip, #104]
	vmov	s5, r10
	eor	r3, lr, r4
	vmov	s4, r3
	eor	r3, r0, r10
	eor	r10, r5, r7
	vmov	s7, r0
	eor	r10, r10, r4
	vmov	s6, r10
	eor	r0, r1, r2
	eor	r0, r0, r4
	vmov	s9, r4
	vmov	s8, r0
	eor	r0, r1, r9
	eor	r4, fp, lr
	eor	r0, r0, r3
	ldr	r10, [ip, #16]
	eor	r0, r0, r4
	eor	r0, r0, r10
	str	r0, [ip, #16]
	eor	r0, r0, r8
	str	r0, [ip, #80]
	vmov	s11, r4
	vmov	s10, r6
	vmov	r10, s7
	eor	r0, r5, r6
	eor	r6, r7, r10
	vmov	r4, s3
	vmov	s12, r6
	vmov	s13, r1
	eor	r6, r1, r4
	vmov	r1, s4
	eor	r10, r0, r1
	eor	r0, r8, r0
	eor	r1, r7, r8
	eor	r1, r1, r10
	vmov	s14, r1
	vmov	r1, s2
	vmov	s15, r0
	eor	r0, r1, r10
	eor	r1, r5, lr
	eor	lr, r7, r3
	eor	lr, r0, lr
	eor	r1, r1, r4
	ldr	r5, [ip, #28]
	eor	r6, r6, lr
	vmov	r7, s1
	eor	lr, r7, lr
	eor	lr, lr, r5
	str	lr, [ip, #28]
	eor	lr, lr, r9
	str	lr, [ip, #92]
	ldr	r5, [ip, #52]
	vmov	lr, s8
	eor	r6, r6, r5
	str	r6, [ip, #52]
	eor	r6, r6, r2
	eor	r2, r2, r9
	eor	r8, r8, r2
	str	r6, [ip, #116]
	eor	r0, r2, r0
	ldr	r5, [ip, #4]
	eor	r2, r2, r10
	eor	r0, r0, r5
	str	r0, [ip, #4]
	eor	r0, r0, fp
	eor	fp, fp, r4
	str	r0, [ip, #68]
	eor	r2, r2, fp
	ldr	r0, [ip, #60]
	eor	r3, r3, r8
	eor	r2, r2, r0
	vmov	r0, s5
	str	r2, [ip, #60]
	vmov	r5, s9
	eor	r2, r2, r5
	str	r2, [ip, #124]
	eor	r8, r0, r8
	vmov	r2, s7
	vmov	r6, s15
	eor	r10, r2, r6
	eor	lr, lr, r10
	ldr	r2, [ip, #48]
	eor	lr, lr, r2
	vmov	r2, s13
	str	lr, [ip, #48]
	eor	lr, lr, r2
	str	lr, [ip, #112]
	eor	r2, r7, r2
	vmov	lr, s12
	eor	r1, r1, r2
	eor	r1, r1, lr
	eor	lr, r7, r4
	eor	lr, lr, r9
	eor	lr, lr, r10
	ldr	r9, [ip, #24]
	vmov	r10, s11
	eor	lr, lr, r9
	str	lr, [ip, #24]
	eor	lr, lr, r7
	vmov	r9, s0
	eor	r7, r7, r9
	eor	r7, r7, r8
	eor	r7, r7, r10
	ldr	r10, [ip, #20]
	str	lr, [ip, #88]
	eor	r7, r7, r10
	str	r7, [ip, #20]
	eor	r7, r7, r0
	str	r7, [ip, #84]
	ldr	r7, [ip, #0]
	eor	r1, r1, r7
	str	r1, [ip, #0]
	eor	r1, r1, r9
	str	r1, [ip, #64]
	eor	r9, r9, r2
	vmov	r1, s6
	eor	r2, r2, fp
	vmov	r7, s4
	eor	r1, r1, r9
	eor	r7, r7, r9
	eor	r1, r1, r8
	vmov	r8, s14
	eor	fp, r5, fp
	ldr	r9, [ip, #12]
	eor	r8, r8, r2
	eor	r8, r8, r9
	vmov	r9, s2
	eor	r0, r0, r7
	eor	r5, r5, r9
	eor	r5, r5, r6
	eor	r5, r5, r2
	str	r8, [ip, #12]
	ldr	r2, [ip, #76]
	eor	fp, fp, r3
	eor	r8, r8, r2
	ldr	r2, [ip, #36]
	eor	r7, r9, r7
	eor	r5, r5, r2
	vmov	r2, s12
	str	r8, [ip, #76]
	str	r5, [ip, #36]
	eor	r2, r2, r7
	ldr	r6, [ip, #56]
	eor	r2, r2, r6
	vmov	r6, s10
	str	r2, [ip, #56]
	eor	r7, r6, r7
	eor	r7, r7, r3
	ldr	r3, [ip, #32]
	eor	r2, r2, r4
	eor	r1, r1, r3
	str	r2, [ip, #120]
	ldr	r2, [ip, #40]
	eor	r5, r5, r6
	eor	r0, r0, r2
	ldr	r2, [ip, #8]
	str	r1, [ip, #32]
	eor	r7, r7, r2
	str	r7, [ip, #8]
	eor	r7, r7, r9
	ldr	r2, [ip, #104]
	str	r0, [ip, #40]
	eor	r0, r0, r2
	str	r0, [ip, #104]
	ldr	r0, [ip, #44]
	str	r7, [ip, #72]
	eor	fp, fp, r0
	ldr	r0, [ip, #96]
	str	fp, [ip, #44]
	eor	r1, r1, r0
	vmov	r0, s7
	eor	fp, fp, r0
	str	r5, [ip, #100]
	str	r1, [ip, #96]
	str	fp, [ip, #108]
	add	ip, ip, #128
	ldr	r0, [ip, #68]
	ldr	fp, [ip, #72]
	ldr	r3, [ip, #76]
	ldr	r6, [ip, #80]
	ldr	lr, [ip, #84]
	ldr	r2, [ip, #88]
	ldr	r4, [ip, #92]
	ldr	r8, [ip, #96]
	ldr	r9, [ip, #100]
	ldr	r1, [ip, #104]
	ldr	r10, [ip, #108]
	ldr	r7, [ip, #112]
	vmov	s0, r10
	ldr	r10, [ip, #116]
	vmov	s3, r6
	vmov	s1, r10
	ldr	r10, [ip, #120]
	eor	r6, r0, r7
	vmov	s2, r10
	eor	r6, r6, r4
	vmov	s6, r0
	vmov	s4, r6
	eor	r0, r3, r9
	eor	r0, r0, lr
	ldr	r5, [ip, #64]
	ldr	r10, [ip, #124]
	vmov	s7, r0
	eor	r6, r8, lr
	vmov	s5, r8
	eor	r8, r1, r6
	vmov	s8, lr
	vmov	s9, r9
	eor	r0, r9, r10
	eor	r9, r2, r1
	vmov	s10, r9
	eor	r9, r2, r7
	eor	lr, r3, r7
	eor	r7, fp, r3
	vmov	r3, s3
	eor	r9, r9, r5
	vmov	s12, r2
	eor	r7, r7, r3
	eor	r7, r7, r8
	vmov	s11, r8
	eor	r9, r9, r6
	eor	r8, fp, r0
	vmov	s13, fp
	eor	r2, r0, lr
	vmov	fp, s0
	eor	r0, fp, r0
	eor	r9, r9, r0
	eor	r7, r7, r0
	ldr	r0, [ip, #28]
	eor	r7, r7, r0
	str	r7, [ip, #28]
	ldr	r0, [ip, #40]
	eor	r7, r7, r4
	eor	r9, r9, r0
	str	r9, [ip, #40]
	str	r7, [ip, #92]
	eor	r9, r9, r1
	str	r9, [ip, #104]
	vmov	r0, s1
	eor	r4, r0, r4
	eor	r1, r1, r4
	ldr	r7, [ip, #4]
	eor	r8, r8, r1
	eor	r8, r8, r7
	str	r8, [ip, #4]
	vmov	r7, s6
	eor	r8, r8, r7
	str	r8, [ip, #68]
	eor	r8, r3, lr
	eor	r8, r8, r6
	eor	r6, r7, r3
	eor	r7, r7, r2
	eor	r7, r7, r1
	ldr	r1, [ip, #60]
	ldr	r9, [ip, #32]
	eor	r7, r7, r1
	str	r7, [ip, #60]
	eor	r7, r7, r10
	eor	r10, r10, r4
	str	r7, [ip, #124]
	vmov	r1, s10
	eor	r7, r5, r1
	eor	r8, r8, r7
	eor	r8, r8, r10
	eor	r8, r8, r9
	vmov	r9, s5
	str	r8, [ip, #32]
	eor	r8, r8, r9
	str	r8, [ip, #96]
	eor	r8, r0, r3
	vmov	r5, s9
	vmov	s6, r10
	eor	r10, r5, lr
	eor	lr, lr, r1
	eor	r1, fp, r1
	vmov	r5, s8
	eor	r1, r5, r1
	vmov	r5, s4
	vmov	s4, r10
	eor	r5, r5, r1
	ldr	r10, [ip, #16]
	eor	r5, r5, r10
	str	r5, [ip, #16]
	eor	r5, r5, r3
	eor	r3, r0, r7
	str	r5, [ip, #80]
	eor	r5, r6, r2
	eor	r4, r4, r5
	eor	r4, r4, r1
	ldr	r1, [ip, #8]
	ldr	r0, [ip, #48]
	eor	r4, r4, r1
	str	r4, [ip, #8]
	vmov	r1, s13
	eor	r4, r4, r1
	str	r4, [ip, #72]
	vmov	r4, s2
	eor	r10, fp, r4
	eor	r8, r8, r10
	eor	r8, r8, r2
	eor	r8, r8, r0
	vmov	r2, s7
	eor	r2, r2, r10
	ldr	r0, [ip, #24]
	str	r8, [ip, #48]
	eor	r2, r2, r0
	str	r2, [ip, #24]
	vmov	r0, s12
	eor	r2, r2, r0
	str	r2, [ip, #88]
	ldr	r2, [ip, #112]
	eor	r8, r8, r2
	eor	r2, r1, r9
	eor	r1, r1, r10
	eor	r9, r9, r1
	eor	lr, lr, r9
	eor	r2, r2, r4
	eor	r2, r2, r7
	eor	r0, r0, r1
	str	r8, [ip, #112]
	eor	r10, r10, r6
	eor	r9, r9, r3
	ldr	r7, [ip, #56]
	eor	r0, r0, r5
	eor	r9, r9, r7
	vmov	r7, s4
	str	r9, [ip, #56]
	eor	r7, r7, r1
	vmov	r1, s11
	eor	r9, r9, r4
	eor	r7, r7, r1
	eor	r10, r10, r1
	vmov	r1, s6
	eor	r10, r10, r1
	ldr	r1, [ip, #44]
	eor	r2, r2, r5
	eor	r10, r10, r1
	vmov	r1, s8
	str	r10, [ip, #44]
	eor	r6, r1, r6
	eor	r6, r6, r3
	ldr	r3, [ip, #0]
	eor	r10, r10, fp
	eor	lr, lr, r3
	ldr	r3, [ip, #20]
	str	lr, [ip, #0]
	eor	r6, r6, r3
	str	r6, [ip, #20]
	ldr	r3, [ip, #36]
	eor	r6, r6, r1
	eor	r0, r0, r3
	ldr	r3, [ip, #12]
	str	r9, [ip, #120]
	eor	r2, r2, r3
	ldr	r3, [ip, #64]
	str	r0, [ip, #36]
	eor	lr, lr, r3
	vmov	r3, s9
	eor	r0, r0, r3
	str	r0, [ip, #100]
	str	r2, [ip, #12]
	ldr	r0, [ip, #76]
	str	r6, [ip, #84]
	eor	r2, r2, r0
	ldr	r0, [ip, #52]
	str	lr, [ip, #64]
	eor	r7, r7, r0
	str	r2, [ip, #76]
	str	r10, [ip, #108]
	vmov	r0, s1
	str	r7, [ip, #52]
	eor	r7, r7, r0
	str	r7, [ip, #116]
	add	ip, ip, #128
	ldr	r3, [ip, #80]
	ldr	lr, [ip, #84]
	ldr	r5, [ip, #88]
	ldr	r6, [ip, #92]
	ldr	r7, [ip, #96]
	ldr	r8, [ip, #100]
	ldr	r9, [ip, #104]
	ldr	r10, [ip, #108]
	ldr	fp, [ip, #112]
	vmov	s5, lr
	vmov	s7, r8
	vmov	s2, fp
	vmov	s10, r10
	eor	r4, r9, r8
	ldr	r2, [ip, #76]
	ldr	r0, [ip, #64]
	vmov	s4, r7
	vmov	s0, r4
	vmov	s11, r2
	vmov	s1, r0
	ldr	r1, [ip, #124]
	ldr	r0, [ip, #72]
	eor	r4, r5, fp
	vmov	s8, r0
	eor	fp, r1, r3
	vmov	s3, fp
	eor	fp, r7, lr
	ldr	lr, [ip, #120]
	eor	r7, r2, r10
	vmov	s12, lr
	eor	r7, r7, r6
	eor	r4, r4, fp
	eor	fp, lr, fp
	vmov	s6, fp
	eor	fp, r8, r1
	eor	r8, r0, r9
	eor	r0, r5, r9
	vmov	s9, r0
	eor	r7, r7, r0
	eor	r0, r10, lr
	eor	r10, r2, r0
	vmov	r2, s2
	eor	r0, r1, r0
	vmov	s13, r0
	eor	r0, r3, fp
	ldr	r1, [ip, #68]
	vmov	s15, r0
	vmov	r3, s1
	eor	fp, r3, fp
	eor	r8, r8, fp
	eor	lr, r2, r10
	eor	r4, r4, fp
	eor	lr, lr, r0
	ldr	fp, [ip, #48]
	vmov	s14, r8
	eor	lr, lr, fp
	ldr	r0, [ip, #24]
	ldr	fp, [ip, #40]
	str	lr, [ip, #48]
	eor	r4, r4, fp
	eor	lr, lr, r2
	vmov	fp, s7
	str	lr, [ip, #112]
	str	r4, [ip, #40]
	vmov	lr, s5
	eor	r4, r4, r9
	str	r4, [ip, #104]
	eor	r8, fp, lr
	eor	r4, r6, r10
	eor	r4, r4, r8
	eor	r4, r4, r0
	str	r4, [ip, #24]
	eor	r4, r4, r5
	str	r4, [ip, #88]
	eor	r0, r1, r2
	eor	r5, r5, r0
	vmov	r2, s4
	vmov	r4, s8
	eor	lr, r4, r2
	eor	r7, r7, lr
	vmov	r4, s13
	eor	r10, lr, r10
	eor	r4, r4, lr
	vmov	lr, s3
	eor	r5, r5, r10
	eor	r5, r5, lr
	ldr	lr, [ip, #36]
	eor	r5, r5, lr
	str	r5, [ip, #36]
	vmov	lr, s12
	eor	r5, r5, fp
	str	r5, [ip, #100]
	vmov	r5, s9
	eor	fp, r3, r5
	eor	r5, r5, r0
	eor	r0, lr, r0
	vmov	s7, r0
	ldr	r0, [ip, #116]
	eor	r9, r9, r0
	eor	r9, r9, r10
	eor	r9, r9, r8
	ldr	r8, [ip, #52]
	eor	r10, r5, r10
	eor	r9, r9, r8
	ldr	r8, [ip, #0]
	str	r9, [ip, #52]
	eor	r9, r9, r0
	str	r9, [ip, #116]
	ldr	r9, [ip, #16]
	eor	r10, r10, r8
	str	r10, [ip, #0]
	eor	r10, r10, r3
	vmov	r3, s10
	eor	r5, r3, r5
	eor	r8, r6, r5
	str	r10, [ip, #64]
	eor	r8, r8, r9
	ldr	r9, [ip, #80]
	str	r8, [ip, #16]
	eor	r8, r8, r9
	ldr	r9, [ip, #56]
	str	r8, [ip, #80]
	eor	r8, r0, r6
	eor	r0, r0, fp
	eor	r4, r4, r0
	eor	r0, r1, r0
	eor	fp, r2, fp
	eor	r4, r4, r9
	vmov	r9, s2
	str	r4, [ip, #56]
	eor	r4, r4, lr
	str	r4, [ip, #120]
	ldr	r4, [ip, #20]
	eor	r0, r0, r4
	str	r0, [ip, #20]
	vmov	r4, s5
	eor	r0, r0, r4
	str	r0, [ip, #84]
	vmov	r0, s15
	eor	r4, r4, r0
	eor	r7, r7, r4
	eor	r9, r9, r4
	eor	r4, r8, r4
	eor	r4, r4, r5
	ldr	r5, [ip, #28]
	eor	r0, r0, fp
	eor	r7, r7, r5
	str	r7, [ip, #28]
	eor	r7, r7, r6
	ldr	r5, [ip, #8]
	str	r7, [ip, #92]
	eor	r4, r4, r5
	vmov	r6, s3
	str	r4, [ip, #8]
	vmov	r5, s8
	eor	r4, r4, r5
	str	r4, [ip, #72]
	ldr	r5, [ip, #12]
	vmov	r4, s7
	eor	r0, r0, r4
	eor	r0, r0, r5
	str	r0, [ip, #12]
	vmov	r5, s11
	eor	r0, r0, r5
	eor	r5, r5, r8
	eor	r8, r1, r8
	eor	r9, r9, r5
	eor	r9, r9, fp
	str	r0, [ip, #76]
	vmov	r0, s0
	eor	r0, r0, r5
	eor	r0, r0, r4
	ldr	r4, [ip, #60]
	vmov	r5, s6
	eor	r0, r0, r4
	eor	r5, r5, r8
	eor	r5, r5, r6
	ldr	r4, [ip, #32]
	str	r0, [ip, #60]
	eor	r9, r9, r4
	vmov	r4, s14
	str	r9, [ip, #32]
	eor	r9, r9, r2
	str	r9, [ip, #96]
	eor	r4, r4, r8
	ldr	r2, [ip, #4]
	ldr	r6, [ip, #44]
	eor	r4, r4, r2
	eor	r5, r5, r6
	str	r5, [ip, #44]
	str	r4, [ip, #4]
	eor	r4, r4, r1
	eor	r5, r5, r3
	str	r5, [ip, #108]
	str	r4, [ip, #68]
	ldr	r1, [ip, #124]
	eor	r0, r0, r1
	str	r0, [ip, #124]
	add	ip, ip, #128
	ldr	r1, [ip, #64]
	ldr	r2, [ip, #68]
	ldr	r3, [ip, #72]
	ldr	r4, [ip, #76]
	ldr	r5, [ip, #80]
	ldr	r6, [ip, #84]
	ldr	r7, [ip, #88]
	ldr	r8, [ip, #92]
	ldr	r9, [ip, #96]
	ldr	r10, [ip, #100]
	ldr	fp, [ip, #104]
	ldr	lr, [ip, #108]
	vmov	s0, r1
	ldr	r1, [ip, #112]
	ldr	r0, [ip, #116]
	vmov	s1, lr
	ldr	lr, [ip, #120]
	vmov	s3, r2
	eor	r2, r1, r0
	vmov	s2, lr
	ldr	lr, [ip, #124]
	vmov	s5, r2
	eor	r2, r9, r10
	vmov	s4, r1
	vmov	s6, r2
	eor	r2, r10, r4
	vmov	s7, r4
	vmov	s10, r10
	eor	r10, r0, r8
	vmov	s11, r0
	eor	r1, fp, r8
	vmov	s8, r9
	eor	r4, r3, r9
	eor	r9, lr, r5
	eor	r1, r1, r9
	vmov	s9, r9
	eor	r9, r7, r6
	eor	r0, lr, r2
	vmov	s12, lr
	eor	lr, fp, r10
	eor	r0, r0, lr
	vmov	s13, r10
	ldr	r10, [ip, #4]
	eor	lr, r6, lr
	eor	r0, r0, r10
	vmov	r10, s3
	str	r0, [ip, #4]
	eor	r0, r0, r10
	str	r0, [ip, #68]
	vmov	r0, s2
	vmov	s14, r6
	eor	r6, r0, r5
	eor	lr, r10, lr
	eor	r0, r10, r2
	vmov	r10, s1
	eor	r2, r10, r2
	eor	r6, r2, r6
	vmov	r10, s5
	eor	r2, r4, r2
	eor	r9, r9, r6
	eor	r10, r10, r6
	ldr	r6, [ip, #48]
	eor	r1, r1, r2
	eor	r10, r10, r6
	vmov	r6, s4
	str	r10, [ip, #48]
	eor	r10, r10, r6
	eor	r6, fp, r6
	str	r10, [ip, #112]
	ldr	r10, [ip, #24]
	ldr	fp, [ip, #20]
	eor	r9, r9, r10
	ldr	r10, [ip, #28]
	str	r9, [ip, #24]
	eor	r9, r9, r7
	eor	r1, r1, r10
	str	r1, [ip, #28]
	eor	r1, r1, r8
	str	r1, [ip, #92]
	str	r9, [ip, #88]
	eor	r8, r8, r6
	eor	r8, r8, r0
	ldr	r1, [ip, #60]
	vmov	r9, s0
	eor	r8, r8, r1
	eor	r10, r9, r5
	eor	r10, r10, lr
	eor	r10, r10, fp
	eor	r7, r7, r6
	str	r8, [ip, #60]
	vmov	r1, s12
	eor	r8, r8, r1
	str	r8, [ip, #124]
	eor	r0, r3, r0
	str	r10, [ip, #20]
	vmov	fp, s14
	eor	r10, r10, fp
	str	r10, [ip, #84]
	vmov	r10, s10
	eor	r3, r10, r1
	eor	r1, r1, fp
	eor	r1, r1, r6
	eor	r1, r1, r2
	ldr	r2, [ip, #52]
	ldr	r8, [ip, #0]
	eor	r1, r1, r2
	vmov	r2, s11
	str	r1, [ip, #52]
	eor	r1, r1, r2
	str	r1, [ip, #116]
	eor	r1, r9, r4
	vmov	r10, s7
	vmov	s4, lr
	vmov	r6, s8
	eor	lr, r6, r10
	vmov	r6, s1
	eor	r10, r6, r7
	vmov	r6, s3
	eor	fp, fp, r10
	eor	r2, r2, r10
	vmov	s3, r7
	eor	r6, r6, fp
	ldr	r7, [ip, #16]
	eor	fp, r9, fp
	eor	r6, r6, r7
	str	r6, [ip, #16]
	eor	r6, r6, r5
	str	r6, [ip, #80]
	vmov	r5, s2
	eor	r10, r5, r10
	eor	r10, r10, r4
	eor	r10, r10, r8
	str	r10, [ip, #0]
	eor	r10, r10, r9
	eor	r2, r2, r1
	ldr	r7, [ip, #56]
	eor	r3, r3, fp
	eor	r2, r2, r7
	vmov	r4, s9
	str	r2, [ip, #56]
	eor	r2, r2, r5
	str	r2, [ip, #120]
	vmov	r6, s13
	eor	fp, r4, fp
	eor	r6, r6, fp
	eor	lr, lr, r6
	eor	r5, r5, r4
	vmov	r2, s3
	vmov	r4, s6
	eor	r6, r0, r6
	eor	r2, r2, r5
	eor	r4, r4, r5
	vmov	r5, s4
	eor	r4, r4, r5
	ldr	r5, [ip, #8]
	str	r10, [ip, #64]
	eor	r6, r6, r5
	str	r6, [ip, #8]
	ldr	r5, [ip, #72]
	eor	r0, r2, r0
	eor	r6, r6, r5
	ldr	r5, [ip, #44]
	str	r6, [ip, #72]
	eor	r4, r4, r5
	ldr	r5, [ip, #32]
	str	r4, [ip, #44]
	eor	lr, lr, r5
	vmov	r5, s1
	eor	r4, r4, r5
	str	r4, [ip, #108]
	ldr	r4, [ip, #36]
	str	lr, [ip, #32]
	eor	r0, r0, r4
	vmov	r4, s10
	eor	r2, r4, r2
	str	r0, [ip, #36]
	eor	r2, r2, r1
	ldr	r1, [ip, #12]
	eor	r0, r0, r4
	eor	r2, r2, r1
	ldr	r1, [ip, #40]
	str	r0, [ip, #100]
	eor	r3, r3, r1
	str	r2, [ip, #12]
	vmov	r0, s7
	eor	r2, r2, r0
	str	r3, [ip, #40]
	ldr	r0, [ip, #104]
	str	r2, [ip, #76]
	eor	r3, r3, r0
	vmov	r0, s8
	eor	lr, lr, r0
	str	r3, [ip, #104]
	str	lr, [ip, #96]
	add	ip, ip, #128
	ldr	r2, [ip, #104]
	ldr	r3, [ip, #108]
	ldr	r4, [ip, #112]
	ldr	r5, [ip, #116]
	ldr	r6, [ip, #120]
	ldr	r7, [ip, #124]
	ldr	r9, [ip, #64]
	ldr	fp, [ip, #68]
	ldr	lr, [ip, #72]
	ldr	r8, [ip, #76]
	ldr	r10, [ip, #80]
	vmov	s0, r9
	ldr	r9, [ip, #84]
	vmov	s2, r8
	vmov	s1, r9
	ldr	r9, [ip, #88]
	ldr	r8, [ip, #92]
	ldr	r0, [ip, #96]
	ldr	r1, [ip, #100]
	vmov	s3, r10
	eor	r10, r0, r6
	eor	r10, r10, r1
	eor	r10, r10, r7
	vmov	s4, r10
	eor	r10, r2, r7
	eor	r7, r2, r3
	vmov	s5, r2
	vmov	s6, r8
	eor	r2, fp, r8
	eor	r8, lr, r0
	vmov	s7, lr
	eor	lr, r9, r4
	vmov	s8, r9
	eor	r9, r4, r2
	eor	r2, r5, r2
	vmov	s10, r2
	vmov	s12, r5
	vmov	s9, r4
	vmov	r4, s2
	vmov	r2, s3
	vmov	s11, r9
	eor	r9, r4, r2
	eor	r9, r9, r10
	eor	r9, r9, r8
	eor	r5, r3, r8
	vmov	s13, r8
	vmov	r8, s0
	vmov	s14, r3
	eor	r3, r8, lr
	eor	lr, fp, lr
	eor	r7, r7, lr
	eor	lr, r6, lr
	ldr	fp, [ip, #16]
	eor	r9, r9, lr
	eor	r7, r7, fp
	str	r7, [ip, #16]
	eor	r7, r7, r2
	str	r7, [ip, #80]
	ldr	r7, [ip, #36]
	eor	fp, r1, r4
	eor	r9, r9, r7
	eor	r8, r6, fp
	str	r9, [ip, #36]
	eor	r9, r9, r1
	eor	fp, r10, fp
	eor	r10, r10, r3
	vmov	s15, r8
	vmov	r7, s1
	str	r9, [ip, #100]
	eor	r9, r7, r5
	vmov	r8, s12
	eor	r3, r0, r3
	eor	r0, r8, fp
	eor	r9, r9, r0
	ldr	r7, [ip, #52]
	eor	r0, r3, r0
	eor	r9, r9, r7
	str	r9, [ip, #52]
	eor	r9, r9, r8
	eor	r8, r8, r5
	str	r9, [ip, #116]
	eor	r1, r1, r10
	eor	r3, r2, r3
	vmov	r7, s14
	eor	r2, r7, r2
	eor	r8, r8, r10
	ldr	r9, [ip, #56]
	eor	r8, r8, r9
	str	r8, [ip, #56]
	eor	r8, r8, r6
	str	r8, [ip, #120]
	eor	r6, r6, fp
	vmov	r8, s11
	eor	r3, r3, r6
	eor	r8, r8, r6
	ldr	r6, [ip, #60]
	ldr	r9, [ip, #124]
	eor	r8, r8, r6
	str	r8, [ip, #60]
	eor	r8, r8, r9
	vmov	r6, s5
	eor	r5, r6, r5
	eor	r5, r5, lr
	str	r8, [ip, #124]
	ldr	r8, [ip, #12]
	ldr	r9, [ip, #40]
	eor	r3, r3, r8
	str	r3, [ip, #12]
	eor	r3, r3, r4
	str	r3, [ip, #76]
	vmov	r3, s7
	eor	r4, r3, r1
	vmov	r8, s1
	eor	r1, r8, r1
	eor	r1, r1, r9
	str	r1, [ip, #40]
	eor	r1, r1, r6
	str	r1, [ip, #104]
	vmov	r9, s10
	vmov	r1, s0
	eor	r10, r1, r9
	eor	r6, r6, r10
	eor	r10, fp, r10
	vmov	lr, s8
	eor	fp, lr, fp
	eor	fp, fp, r2
	vmov	r1, s13
	eor	fp, fp, r1
	ldr	r1, [ip, #4]
	eor	r10, r10, r1
	ldr	r1, [ip, #28]
	str	r10, [ip, #4]
	eor	fp, fp, r1
	ldr	r1, [ip, #20]
	str	fp, [ip, #28]
	eor	r6, r6, r1
	ldr	r1, [ip, #68]
	str	r6, [ip, #20]
	eor	r10, r10, r1
	eor	r6, r6, r8
	eor	r8, r8, r2
	str	r6, [ip, #84]
	str	r10, [ip, #68]
	eor	r9, r8, r9
	vmov	r1, s6
	vmov	r6, s4
	eor	r8, r1, r8
	eor	fp, fp, r1
	eor	r6, r6, r9
	eor	r4, r4, r9
	ldr	r10, [ip, #8]
	eor	r0, r0, r8
	eor	r4, r4, r10
	ldr	r9, [ip, #32]
	str	r4, [ip, #8]
	eor	r0, r0, r9
	vmov	r9, s9
	eor	r4, r4, r3
	str	r0, [ip, #32]
	ldr	r10, [ip, #96]
	eor	r2, r9, r2
	vmov	r1, s15
	eor	r2, r2, r1
	eor	r0, r0, r10
	str	r0, [ip, #96]
	ldr	r0, [ip, #48]
	eor	r1, lr, r1
	eor	r2, r2, r0
	str	r2, [ip, #48]
	eor	r2, r2, r9
	str	fp, [ip, #92]
	ldr	r0, [ip, #24]
	eor	r1, r1, r8
	eor	r1, r1, r0
	ldr	r0, [ip, #44]
	str	r1, [ip, #24]
	eor	r6, r6, r0
	str	r6, [ip, #44]
	eor	r6, r6, r7
	eor	r1, r1, lr
	ldr	r0, [ip, #0]
	str	r4, [ip, #72]
	eor	r5, r5, r0
	str	r6, [ip, #108]
	str	r2, [ip, #112]
	str	r5, [ip, #0]
	vmov	r0, s0
	eor	r5, r5, r0
	str	r1, [ip, #88]
	str	r5, [ip, #64]
	add	ip, ip, #128
	ldr	r9, [ip, #64]
	ldr	r10, [ip, #68]
	ldr	fp, [ip, #72]
	ldr	lr, [ip, #76]
	ldr	r4, [ip, #80]
	ldr	r0, [ip, #84]
	ldr	r3, [ip, #88]
	ldr	r1, [ip, #92]
	ldr	r6, [ip, #96]
	ldr	r2, [ip, #100]
	ldr	r8, [ip, #104]
	vmov	s1, r0
	vmov	s0, r8
	ldr	r0, [ip, #116]
	vmov	s3, r9
	vmov	s2, r0
	ldr	r0, [ip, #120]
	ldr	r9, [ip, #124]
	vmov	s4, r0
	eor	r0, r10, lr
	eor	r0, r0, r6
	eor	r0, r0, r3
	vmov	s5, r0
	ldr	r5, [ip, #48]
	ldr	r8, [ip, #108]
	ldr	r7, [ip, #112]
	eor	r0, lr, r2
	vmov	s6, r2
	vmov	s7, fp
	eor	r2, r8, fp
	eor	fp, r10, r1
	eor	r10, r6, r8
	vmov	s8, r1
	vmov	s9, r9
	eor	r10, r10, r9
	eor	r9, r4, r0
	eor	r10, r10, r9
	eor	r10, r10, r5
	str	r10, [ip, #48]
	eor	r10, r10, r7
	str	r10, [ip, #112]
	vmov	r5, s4
	eor	r9, r5, r9
	ldr	r1, [ip, #24]
	eor	r9, r9, r2
	eor	r9, r9, r1
	str	r9, [ip, #24]
	eor	r9, r9, r3
	vmov	r1, s3
	str	r9, [ip, #88]
	eor	r9, r6, r5
	vmov	s10, r6
	eor	r3, r1, r3
	vmov	r10, s1
	vmov	s11, r4
	eor	r4, lr, r10
	ldr	r6, [ip, #0]
	vmov	s12, r9
	eor	r10, r7, r9
	eor	r4, r4, r9
	eor	r9, r3, r10
	eor	r9, r9, r2
	ldr	r2, [ip, #56]
	eor	r9, r9, r2
	str	r9, [ip, #56]
	eor	r9, r9, r5
	vmov	r2, s2
	eor	r3, r2, r3
	str	r9, [ip, #120]
	vmov	r5, s0
	eor	r9, r5, r8
	vmov	s4, r3
	eor	r3, r5, fp
	eor	r8, lr, r10
	eor	fp, r9, fp
	eor	r8, r8, fp
	eor	r8, r8, r6
	str	r8, [ip, #0]
	eor	r8, r8, r1
	vmov	r6, s9
	str	r8, [ip, #64]
	eor	r8, r2, r6
	eor	r8, r8, r0
	eor	r8, r8, fp
	ldr	r5, [ip, #60]
	eor	r8, r8, r5
	str	r8, [ip, #60]
	eor	r8, r8, r6
	str	r8, [ip, #124]
	vmov	r5, s7
	eor	r6, r6, r5
	vmov	r8, s5
	eor	r8, r8, r6
	eor	r5, r6, r3
	eor	r6, r9, r6
	vmov	s5, r3
	vmov	r3, s11
	eor	r9, r7, r9
	eor	r7, r7, r3
	eor	r1, r1, r7
	eor	r1, r1, fp
	eor	r8, r8, r7
	ldr	fp, [ip, #36]
	eor	r4, r4, r6
	eor	r8, r8, fp
	ldr	fp, [ip, #16]
	str	r8, [ip, #36]
	eor	r1, r1, fp
	str	r1, [ip, #16]
	eor	r1, r1, r3
	ldr	fp, [ip, #52]
	str	r1, [ip, #80]
	eor	r4, r4, fp
	str	r4, [ip, #52]
	eor	r4, r4, r2
	vmov	r1, s6
	eor	r8, r8, r1
	vmov	r3, s1
	str	r8, [ip, #100]
	eor	r1, r1, r3
	eor	r10, r10, r1
	ldr	r2, [ip, #12]
	eor	r10, r10, r5
	eor	r10, r10, r2
	str	r10, [ip, #12]
	eor	r10, r10, lr
	str	r10, [ip, #76]
	str	r4, [ip, #116]
	vmov	r2, s4
	eor	r4, r0, r2
	eor	r2, r3, r2
	vmov	r8, s12
	eor	r0, r0, r7
	eor	r0, r0, r8
	eor	r5, r5, r4
	ldr	r10, [ip, #4]
	eor	r9, r9, r2
	eor	r5, r5, r10
	vmov	r8, s8
	eor	r2, r8, r2
	eor	r0, r0, r2
	ldr	r10, [ip, #32]
	str	r5, [ip, #4]
	eor	r0, r0, r10
	vmov	r10, s0
	eor	r2, r10, r2
	ldr	fp, [ip, #20]
	str	r0, [ip, #32]
	eor	r2, r2, fp
	str	r2, [ip, #20]
	eor	r2, r2, r3
	eor	r3, r3, r7
	str	r2, [ip, #84]
	eor	r7, r7, r6
	vmov	r2, s5
	eor	r3, r3, r2
	ldr	r2, [ip, #68]
	eor	r7, r7, r4
	eor	r5, r5, r2
	ldr	r2, [ip, #40]
	str	r5, [ip, #68]
	eor	r9, r9, r2
	str	r9, [ip, #40]
	eor	r9, r9, r10
	vmov	r2, s10
	eor	r0, r0, r2
	str	r0, [ip, #96]
	eor	r2, r2, r6
	str	r9, [ip, #104]
	eor	r2, r2, r1
	ldr	r0, [ip, #28]
	eor	r2, r2, r0
	str	r2, [ip, #28]
	ldr	r0, [ip, #44]
	eor	r2, r2, r8
	eor	r3, r3, r0
	ldr	r0, [ip, #8]
	str	r3, [ip, #44]
	eor	r7, r7, r0
	ldr	r0, [ip, #108]
	str	r7, [ip, #8]
	eor	r3, r3, r0
	vmov	r0, s7
	eor	r7, r7, r0
	str	r7, [ip, #72]
	str	r3, [ip, #108]
	str	r2, [ip, #92]
	add	ip, ip, #128
	ldr	r0, [ip, #84]
	ldr	r1, [ip, #88]
	ldr	r2, [ip, #92]
	ldr	r3, [ip, #96]
	ldr	r4, [ip, #100]
	ldr	r5, [ip, #104]
	ldr	r6, [ip, #108]
	ldr	r7, [ip, #112]
	ldr	r8, [ip, #116]
	ldr	r9, [ip, #120]
	ldr	r10, [ip, #124]
	ldr	lr, [ip, #68]
	ldr	fp, [ip, #64]
	vmov	s0, r3
	vmov	s1, r0
	ldr	r0, [ip, #76]
	vmov	s2, lr
	vmov	s3, r7
	eor	r7, r0, r8
	vmov	s4, r7
	eor	r7, r9, fp
	vmov	s5, r2
	ldr	r3, [ip, #72]
	ldr	lr, [ip, #80]
	eor	r2, fp, r8
	vmov	s7, r8
	vmov	s6, fp
	eor	fp, r4, r10
	eor	r7, r7, r10
	eor	r8, r3, r1
	eor	r7, r7, r8
	vmov	s8, r7
	eor	r7, r1, r2
	eor	r8, fp, r8
	vmov	s9, fp
	eor	fp, r5, r10
	eor	fp, fp, r3
	vmov	s10, fp
	eor	fp, r0, r9
	vmov	s11, fp
	eor	r10, r4, fp
	vmov	fp, s5
	eor	r4, fp, r5
	eor	r9, r6, lr
	vmov	s12, r7
	eor	r7, fp, r9
	vmov	s13, r0
	vmov	fp, s3
	eor	r0, fp, r8
	vmov	s14, r4
	eor	r8, r4, r8
	vmov	r4, s4
	vmov	s4, r8
	eor	r4, r4, r8
	ldr	r8, [ip, #4]
	vmov	s15, r6
	eor	r4, r4, r8
	vmov	r8, s2
	str	r4, [ip, #4]
	eor	r4, r4, r8
	str	r4, [ip, #68]
	vmov	r4, s7
	eor	r8, r6, r4
	eor	r4, r3, r10
	eor	r4, r4, r7
	ldr	r6, [ip, #24]
	eor	r4, r4, r6
	str	r4, [ip, #24]
	eor	r4, r4, r1
	str	r4, [ip, #88]
	vmov	r1, s1
	eor	r4, fp, r1
	vmov	r6, s6
	eor	fp, r6, r4
	eor	fp, fp, r9
	eor	r9, r5, r9
	eor	r9, r9, r2
	ldr	r2, [ip, #8]
	eor	r9, r9, r0
	eor	r9, r9, r2
	str	r9, [ip, #8]
	eor	r9, r9, r3
	str	r9, [ip, #72]
	vmov	r2, s13
	eor	r3, r2, lr
	ldr	r2, [ip, #40]
	vmov	r6, s12
	eor	r9, r5, r4
	eor	r9, r9, r6
	eor	r9, r9, r2
	str	r9, [ip, #40]
	eor	r9, r9, r5
	vmov	r2, s9
	str	r9, [ip, #104]
	eor	r6, lr, r6
	eor	r5, r2, r3
	vmov	r9, s2
	eor	r3, r9, r3
	eor	r3, r3, r0
	ldr	r0, [ip, #36]
	eor	r3, r3, r0
	ldr	r0, [ip, #100]
	str	r3, [ip, #36]
	eor	r3, r3, r0
	str	r3, [ip, #100]
	eor	r0, r9, r4
	eor	r0, r0, r7
	ldr	r3, [ip, #44]
	ldr	r7, [ip, #60]
	eor	r0, r0, r3
	vmov	r3, s14
	eor	r9, r9, r3
	eor	r8, r8, r9
	eor	r8, r8, r10
	eor	r8, r8, r7
	str	r0, [ip, #44]
	vmov	r7, s15
	eor	r0, r0, r7
	str	r0, [ip, #108]
	vmov	r0, s0
	eor	r2, r2, r9
	eor	fp, fp, r9
	vmov	r9, s11
	eor	r4, r4, r9
	eor	r9, r3, r9
	eor	r7, r0, r7
	str	r8, [ip, #60]
	ldr	r10, [ip, #124]
	eor	r3, r3, r6
	eor	r8, r8, r10
	str	r8, [ip, #124]
	ldr	r8, [ip, #16]
	ldr	r10, [ip, #20]
	eor	fp, fp, r8
	eor	r3, r3, r10
	str	fp, [ip, #16]
	vmov	r8, s5
	eor	fp, fp, lr
	str	r3, [ip, #20]
	eor	r3, r3, r1
	vmov	r10, s10
	eor	r10, r10, r4
	eor	r4, r0, r4
	eor	r6, r8, r6
	str	r3, [ip, #84]
	str	fp, [ip, #80]
	eor	r2, r2, r4
	ldr	r3, [ip, #32]
	eor	r6, r6, r4
	eor	r6, r6, r3
	str	r6, [ip, #32]
	eor	r6, r6, r0
	vmov	r3, s4
	eor	r1, r1, r7
	eor	r1, r1, r3
	ldr	r3, [ip, #12]
	str	r6, [ip, #96]
	eor	r2, r2, r3
	ldr	r3, [ip, #28]
	str	r2, [ip, #12]
	eor	r1, r1, r3
	vmov	r3, s13
	str	r1, [ip, #28]
	eor	r2, r2, r3
	eor	r1, r1, r8
	str	r2, [ip, #76]
	str	r1, [ip, #92]
	vmov	r0, s3
	eor	r1, r0, r7
	vmov	r2, s8
	eor	r9, r9, r1
	eor	r2, r2, r1
	ldr	r1, [ip, #56]
	eor	r2, r2, r1
	ldr	r1, [ip, #120]
	str	r2, [ip, #56]
	eor	r2, r2, r1
	str	r2, [ip, #120]
	ldr	r1, [ip, #0]
	ldr	r2, [ip, #48]
	eor	r9, r9, r1
	str	r9, [ip, #0]
	vmov	r1, s6
	eor	r9, r9, r1
	vmov	r1, s7
	eor	r7, r1, r7
	eor	r5, r5, r7
	eor	r5, r5, r2
	str	r5, [ip, #48]
	eor	r5, r5, r0
	str	r9, [ip, #64]
	eor	r10, r10, r7
	ldr	r0, [ip, #52]
	str	r5, [ip, #112]
	eor	r10, r10, r0
	str	r10, [ip, #52]
	eor	r10, r10, r1
	str	r10, [ip, #116]
	add	ip, ip, #128
	ldr	r0, [ip, #84]
	ldr	r1, [ip, #88]
	ldr	r2, [ip, #92]
	ldr	r3, [ip, #96]
	ldr	r4, [ip, #100]
	ldr	r5, [ip, #104]
	ldr	r6, [ip, #108]
	ldr	r9, [ip, #64]
	ldr	r7, [ip, #68]
	ldr	r10, [ip, #72]
	ldr	fp, [ip, #76]
	vmov	s1, r9
	vmov	s0, r0
	ldr	r0, [ip, #80]
	vmov	s4, r7
	ldr	r7, [ip, #124]
	ldr	r8, [ip, #48]
	eor	r9, r4, fp
	vmov	s2, fp
	eor	fp, r5, r6
	vmov	s3, r5
	ldr	r5, [ip, #120]
	eor	lr, r2, r0
	vmov	s5, r2
	eor	r2, r4, fp
	vmov	s6, r4
	vmov	s7, r2
	ldr	r4, [ip, #116]
	vmov	s11, r7
	eor	r2, r4, r9
	vmov	s8, r2
	eor	r2, r1, r7
	vmov	s9, r2
	eor	r2, fp, r9
	vmov	s10, r2
	eor	r2, r3, r6
	eor	r2, r2, r0
	eor	r2, r2, r9
	eor	r2, r2, r8
	str	r2, [ip, #48]
	eor	r9, r5, r9
	eor	r8, r6, r1
	eor	r6, r8, r9
	eor	lr, lr, r6
	eor	r6, r10, r6
	ldr	r7, [ip, #24]
	vmov	s12, r10
	eor	r6, r6, r7
	str	r6, [ip, #24]
	eor	r6, r6, r1
	ldr	r1, [ip, #112]
	str	r6, [ip, #88]
	eor	r2, r2, r1
	str	r2, [ip, #112]
	vmov	r6, s1
	vmov	r2, s4
	eor	r7, r2, r6
	vmov	r2, s0
	eor	r10, r2, fp
	eor	fp, r1, fp
	eor	r1, r1, r2
	eor	r2, r4, r6
	eor	r6, r3, r5
	eor	r6, r6, fp
	eor	fp, r0, fp
	vmov	s13, fp
	eor	r7, r7, fp
	ldr	fp, [ip, #16]
	eor	r7, r7, fp
	str	r7, [ip, #16]
	eor	r7, r7, r0
	str	r7, [ip, #80]
	vmov	r0, s3
	eor	r7, r0, r2
	eor	r2, r3, r2
	eor	r2, r1, r2
	eor	r1, r0, r1
	eor	lr, lr, r2
	eor	r1, r1, r9
	eor	r2, r8, r2
	ldr	r9, [ip, #40]
	vmov	fp, s5
	eor	r2, r2, r9
	str	r2, [ip, #40]
	eor	r2, r2, r0
	str	r2, [ip, #104]
	ldr	r0, [ip, #32]
	vmov	r2, s11
	eor	lr, lr, r0
	str	lr, [ip, #32]
	eor	lr, lr, r3
	vmov	r0, s12
	str	lr, [ip, #96]
	eor	r3, r3, r0
	eor	r9, r2, r3
	eor	r9, fp, r9
	vmov	lr, s7
	eor	r1, r1, r9
	eor	lr, lr, r9
	ldr	r9, [ip, #12]
	eor	r1, r1, r9
	str	r1, [ip, #12]
	vmov	r9, s2
	eor	r1, r1, r9
	eor	r9, r9, r3
	str	r1, [ip, #76]
	ldr	r1, [ip, #52]
	eor	r10, r10, r9
	eor	r10, r10, r1
	str	r10, [ip, #52]
	eor	r10, r10, r4
	str	r10, [ip, #116]
	vmov	r1, s4
	ldr	r4, [ip, #28]
	eor	r9, r1, r9
	eor	lr, lr, r4
	str	lr, [ip, #28]
	eor	lr, lr, fp
	eor	fp, r1, fp
	vmov	r4, s1
	eor	r3, r4, r3
	eor	r3, r3, r8
	ldr	r8, [ip, #56]
	str	lr, [ip, #92]
	eor	r3, r3, r8
	str	r3, [ip, #56]
	eor	r3, r3, r5
	vmov	r8, s10
	str	r3, [ip, #120]
	eor	r8, r8, fp
	ldr	r3, [ip, #60]
	eor	r6, r6, fp
	vmov	r10, s6
	eor	r8, r8, r3
	str	r8, [ip, #60]
	eor	r8, r8, r2
	ldr	r2, [ip, #0]
	eor	fp, r10, fp
	eor	r6, r6, r2
	str	r6, [ip, #0]
	eor	r6, r6, r4
	str	r6, [ip, #64]
	vmov	r2, s9
	eor	r3, r2, r7
	vmov	r4, s13
	eor	r2, r4, r2
	vmov	r5, s0
	vmov	r6, s8
	eor	r4, r5, r4
	str	r8, [ip, #124]
	eor	r7, r5, r7
	eor	r3, r3, fp
	eor	r6, r6, r2
	eor	r9, r9, r2
	ldr	r2, [ip, #4]
	eor	r4, r4, fp
	eor	r3, r3, r2
	str	r3, [ip, #4]
	eor	r3, r3, r1
	ldr	r1, [ip, #8]
	str	r3, [ip, #68]
	eor	r6, r6, r1
	ldr	r1, [ip, #36]
	str	r6, [ip, #8]
	eor	r6, r6, r0
	ldr	r0, [ip, #20]
	eor	r9, r9, r1
	eor	r7, r7, r0
	str	r9, [ip, #36]
	str	r7, [ip, #20]
	ldr	r0, [ip, #44]
	eor	r9, r9, r10
	eor	r4, r4, r0
	eor	r7, r7, r5
	str	r6, [ip, #72]
	str	r9, [ip, #100]
	str	r7, [ip, #84]
	str	r4, [ip, #44]
	ldr	r0, [ip, #108]
	eor	r4, r4, r0
	str	r4, [ip, #108]
	add	ip, ip, #128
	ldr	r6, [ip, #92]
	ldr	r1, [ip, #96]
	ldr	r5, [ip, #100]
	vmov	s8, r1
	eor	r4, r5, r6
	ldr	r8, [ip, #64]
	ldr	r9, [ip, #68]
	ldr	r10, [ip, #72]
	ldr	fp, [ip, #76]
	ldr	lr, [ip, #80]
	ldr	r0, [ip, #84]
	ldr	r7, [ip, #88]
	vmov	s1, r9
	ldr	r2, [ip, #20]
	vmov	s9, r5
	ldr	r3, [ip, #108]
	ldr	r9, [ip, #112]
	vmov	s0, r10
	vmov	s2, r6
	vmov	s3, fp
	vmov	s4, r3
	ldr	r10, [ip, #104]
	eor	r6, fp, r3
	eor	fp, r10, r3
	eor	r3, r8, fp
	vmov	s5, fp
	vmov	s6, r3
	eor	fp, lr, r10
	ldr	r3, [ip, #116]
	vmov	s7, r6
	eor	fp, fp, r3
	eor	fp, fp, r8
	eor	fp, fp, r2
	eor	r2, r5, r6
	vmov	s10, r2
	str	fp, [ip, #20]
	eor	r6, r3, r1
	eor	r5, lr, r6
	eor	fp, fp, r0
	eor	r0, r9, r0
	str	fp, [ip, #84]
	ldr	r1, [ip, #124]
	eor	r5, r5, r2
	ldr	r2, [ip, #48]
	eor	fp, r7, r8
	eor	r5, r5, r2
	eor	fp, r6, fp
	eor	r2, r0, fp
	str	r5, [ip, #48]
	eor	r5, r5, r9
	str	r5, [ip, #112]
	ldr	r5, [ip, #40]
	vmov	s11, fp
	eor	r2, r2, r5
	vmov	r5, s1
	str	r2, [ip, #40]
	eor	r2, r2, r10
	str	r2, [ip, #104]
	eor	r2, lr, r0
	eor	fp, r5, r2
	eor	r4, r4, fp
	vmov	s12, r2
	vmov	r2, s6
	eor	r2, r2, fp
	ldr	fp, [ip, #44]
	eor	r4, r4, fp
	ldr	fp, [ip, #16]
	str	r4, [ip, #44]
	eor	r2, r2, fp
	str	r2, [ip, #16]
	eor	r2, r2, lr
	eor	lr, lr, r9
	vmov	fp, s0
	str	r2, [ip, #80]
	vmov	r2, s4
	eor	r4, r4, r2
	eor	r2, r2, r1
	eor	r2, r2, r8
	eor	r8, fp, r7
	str	r4, [ip, #108]
	vmov	r4, s5
	eor	r9, r9, r4
	vmov	s4, r9
	vmov	r9, s3
	vmov	s6, r2
	eor	r2, fp, r9
	eor	r2, r2, r4
	eor	r2, r2, r0
	eor	r2, r2, r6
	ldr	r6, [ip, #52]
	eor	r2, r2, r6
	str	r2, [ip, #52]
	eor	r2, r2, r3
	str	r2, [ip, #116]
	eor	r3, r7, r3
	vmov	r2, s9
	eor	r6, r2, r1
	eor	r4, r4, r6
	eor	r7, r4, r3
	eor	r10, r10, r6
	eor	r0, r0, r10
	eor	r6, r8, lr
	vmov	s5, r0
	eor	r7, r7, lr
	vmov	lr, s2
	eor	r3, lr, r3
	eor	r3, r3, r10
	ldr	r0, [ip, #120]
	ldr	r10, [ip, #4]
	eor	r3, r3, r10
	ldr	r10, [ip, #8]
	str	r3, [ip, #4]
	eor	r7, r7, r10
	eor	r3, r3, r5
	str	r7, [ip, #8]
	eor	r7, r7, fp
	eor	r5, r5, r4
	eor	r5, r9, r5
	str	r7, [ip, #72]
	eor	r6, r6, r5
	str	r3, [ip, #68]
	ldr	r3, [ip, #36]
	eor	r6, r6, r3
	str	r6, [ip, #36]
	eor	r6, r6, r2
	str	r6, [ip, #100]
	vmov	r6, s6
	vmov	r2, s8
	eor	r3, r2, r8
	eor	r4, r4, r3
	eor	r6, r6, r3
	ldr	r3, [ip, #28]
	eor	r4, r4, r3
	str	r4, [ip, #28]
	ldr	r3, [ip, #56]
	eor	r4, r4, lr
	eor	lr, lr, r0
	str	r4, [ip, #92]
	eor	r6, r6, r3
	eor	r8, lr, r8
	str	r6, [ip, #56]
	eor	r6, r6, r0
	vmov	r0, s10
	eor	r5, lr, r5
	str	r6, [ip, #120]
	eor	r8, r8, r0
	ldr	r0, [ip, #60]
	vmov	r3, s5
	eor	r5, r5, r0
	str	r5, [ip, #60]
	ldr	r0, [ip, #24]
	eor	r5, r5, r1
	str	r5, [ip, #124]
	eor	r8, r8, r0
	ldr	r4, [ip, #12]
	vmov	r1, s7
	vmov	r0, s12
	str	r8, [ip, #24]
	eor	r0, lr, r0
	eor	lr, r2, lr
	eor	r0, r0, r1
	vmov	r1, s11
	eor	r0, r0, r1
	ldr	r1, [ip, #88]
	eor	r3, r3, lr
	eor	r3, r3, r4
	eor	r8, r8, r1
	vmov	r1, s4
	str	r8, [ip, #88]
	str	r3, [ip, #12]
	eor	r1, r1, lr
	eor	r3, r3, r9
	str	r3, [ip, #76]
	ldr	r3, [ip, #32]
	eor	r0, r0, r3
	str	r0, [ip, #32]
	ldr	r3, [ip, #0]
	eor	r0, r0, r2
	str	r0, [ip, #96]
	ldr	r0, [ip, #64]
	eor	r1, r1, r3
	str	r1, [ip, #0]
	eor	r1, r1, r0
	str	r1, [ip, #64]
	add	ip, ip, #128
	ldr	r0, [ip, #76]
	ldr	r1, [ip, #80]
	ldr	r2, [ip, #84]
	ldr	r3, [ip, #88]
	ldr	r4, [ip, #92]
	ldr	r5, [ip, #96]
	ldr	r6, [ip, #100]
	ldr	r7, [ip, #104]
	ldr	r8, [ip, #108]
	ldr	r9, [ip, #112]
	ldr	r10, [ip, #116]
	ldr	fp, [ip, #120]
	ldr	lr, [ip, #124]
	vmov	s0, r9
	vmov	s2, r10
	vmov	s5, r2
	ldr	r10, [ip, #68]
	vmov	s6, fp
	vmov	s3, r10
	ldr	r10, [ip, #72]
	eor	r9, r8, r1
	vmov	s1, r8
	ldr	r8, [ip, #64]
	eor	fp, r7, r6
	vmov	s4, r8
	vmov	s7, r7
	eor	r7, r3, r1
	vmov	s8, r7
	eor	r7, r10, lr
	eor	r2, r4, lr
	eor	lr, r6, r0
	eor	fp, fp, r9
	vmov	s9, r0
	eor	r0, r5, r7
	vmov	s11, r6
	vmov	s13, r7
	ldr	r8, [ip, #28]
	eor	fp, fp, r0
	eor	fp, fp, r8
	eor	r8, r4, r1
	str	fp, [ip, #28]
	eor	fp, fp, r4
	str	fp, [ip, #92]
	eor	r9, lr, r9
	eor	r2, lr, r2
	vmov	s10, r0
	vmov	fp, s6
	eor	r0, r10, fp
	vmov	r1, s5
	eor	r0, r0, r1
	eor	r0, r0, r9
	ldr	r6, [ip, #24]
	vmov	s12, lr
	eor	r0, r0, r6
	str	r0, [ip, #24]
	eor	r0, r0, r3
	str	r0, [ip, #88]
	vmov	r0, s4
	vmov	r6, s2
	eor	lr, r0, r6
	vmov	r7, s7
	eor	r0, r7, lr
	vmov	s14, r8
	eor	r0, r0, r8
	ldr	r8, [ip, #20]
	vmov	s15, r10
	eor	r0, r0, r8
	str	r0, [ip, #20]
	eor	r0, r0, r1
	vmov	r1, s0
	str	r0, [ip, #84]
	vmov	r0, s1
	eor	r8, r10, r0
	eor	r0, r5, fp
	eor	r8, r8, r1
	eor	r4, r4, r0
	eor	r8, r8, r0
	eor	r0, r6, r0
	eor	r0, r0, r9
	ldr	r9, [ip, #48]
	eor	r10, r7, r1
	eor	r0, r0, r9
	str	r0, [ip, #48]
	eor	r0, r0, r1
	str	r0, [ip, #112]
	eor	r0, r7, r6
	eor	r0, r0, r3
	eor	r3, r3, lr
	eor	r0, r0, r2
	ldr	r1, [ip, #4]
	eor	r8, r8, r3
	eor	r0, r0, r1
	str	r0, [ip, #4]
	vmov	r1, s3
	eor	r0, r0, r1
	str	r0, [ip, #68]
	ldr	r0, [ip, #56]
	vmov	s0, r5
	eor	r8, r8, r0
	str	r8, [ip, #56]
	eor	r8, r8, fp
	str	r8, [ip, #120]
	vmov	fp, s1
	eor	r6, fp, r10
	vmov	fp, s15
	eor	r5, fp, r6
	vmov	r0, s4
	vmov	r8, s13
	eor	r9, r0, r8
	eor	r9, r9, r4
	eor	r5, r5, r4
	ldr	r7, [ip, #0]
	eor	r5, r5, r7
	str	r5, [ip, #0]
	eor	r5, r5, r0
	str	r5, [ip, #64]
	vmov	r5, s8
	eor	r7, r1, r5
	eor	r5, lr, r5
	eor	r5, r5, r4
	vmov	s6, r7
	eor	r8, r8, r7
	vmov	r7, s12
	eor	r7, r7, r8
	eor	lr, r6, lr
	eor	lr, lr, r7
	ldr	r4, [ip, #8]
	vmov	r8, s11
	eor	lr, lr, r4
	str	lr, [ip, #8]
	eor	lr, lr, fp
	eor	r7, r10, r7
	vmov	r4, s5
	eor	r10, r4, r10
	eor	r4, r4, r6
	eor	r10, r8, r10
	eor	r6, r1, r6
	eor	r6, r6, r2
	ldr	r2, [ip, #60]
	eor	r9, r9, r10
	eor	r6, r6, r2
	str	r6, [ip, #60]
	ldr	r2, [ip, #124]
	str	lr, [ip, #72]
	eor	r6, r6, r2
	ldr	r2, [ip, #36]
	str	r6, [ip, #124]
	eor	r7, r7, r2
	str	r7, [ip, #36]
	eor	r7, r7, r8
	eor	r8, r8, r4
	eor	r8, r8, r3
	str	r7, [ip, #100]
	vmov	r2, s6
	eor	r0, r0, r4
	eor	r0, r0, r2
	ldr	r2, [ip, #12]
	vmov	r3, s14
	eor	r9, r9, r2
	ldr	r2, [ip, #40]
	str	r9, [ip, #12]
	eor	r8, r8, r2
	str	r8, [ip, #40]
	vmov	r2, s7
	eor	r8, r8, r2
	vmov	r2, s0
	eor	r1, r1, r2
	eor	r1, r1, r10
	eor	r1, r1, r3
	ldr	r3, [ip, #16]
	str	r8, [ip, #104]
	eor	r0, r0, r3
	vmov	r3, s9
	eor	r9, r9, r3
	eor	r3, r3, r4
	str	r0, [ip, #16]
	ldr	r4, [ip, #80]
	str	r9, [ip, #76]
	eor	r0, r0, r4
	str	r0, [ip, #80]
	ldr	r0, [ip, #44]
	eor	r5, r5, r3
	eor	r1, r1, r0
	vmov	r0, s2
	vmov	r4, s10
	eor	r3, r0, r3
	eor	r3, r3, r4
	str	r1, [ip, #44]
	vmov	r4, s1
	eor	r1, r1, r4
	str	r1, [ip, #108]
	ldr	r1, [ip, #32]
	eor	r5, r5, r1
	str	r5, [ip, #32]
	ldr	r1, [ip, #52]
	eor	r5, r5, r2
	eor	r3, r3, r1
	str	r3, [ip, #52]
	eor	r3, r3, r0
	str	r5, [ip, #96]
	str	r3, [ip, #116]
	add	ip, ip, #128
	ldr	r6, [ip, #92]
	ldr	r7, [ip, #96]
	ldr	r8, [ip, #100]
	ldr	r9, [ip, #104]
	ldr	r10, [ip, #108]
	ldr	fp, [ip, #112]
	ldr	lr, [ip, #116]
	ldr	r0, [ip, #120]
	ldr	r1, [ip, #124]
	ldr	r2, [ip, #76]
	ldr	r3, [ip, #80]
	ldr	r4, [ip, #84]
	ldr	r5, [ip, #88]
	vmov	s0, r2
	vmov	s1, r0
	vmov	s4, r7
	vmov	s2, r1
	eor	r7, r9, fp
	ldr	r1, [ip, #72]
	vmov	s5, fp
	vmov	s7, lr
	vmov	s3, r1
	ldr	r2, [ip, #64]
	ldr	r0, [ip, #68]
	vmov	s9, r4
	eor	fp, r6, r2
	ldr	r1, [ip, #20]
	vmov	s6, r6
	eor	fp, fp, lr
	eor	r6, r0, r7
	eor	lr, r9, r4
	vmov	s10, r0
	eor	fp, fp, lr
	vmov	s15, r6
	eor	fp, fp, r1
	eor	lr, r10, lr
	str	fp, [ip, #20]
	eor	fp, fp, r4
	str	fp, [ip, #84]
	eor	fp, r0, r9
	eor	r1, r2, r7
	vmov	s8, fp
	eor	fp, r8, r4
	eor	r0, r2, r5
	vmov	s14, r0
	eor	r2, r10, r3
	eor	r4, r9, r5
	eor	r4, r4, r2
	vmov	s11, r4
	eor	r4, r5, r3
	eor	r4, r4, r6
	vmov	r5, s7
	eor	r3, r5, r0
	eor	r7, r7, r3
	vmov	s12, r7
	eor	fp, fp, r7
	ldr	r7, [ip, #40]
	vmov	r0, s5
	eor	r6, r10, r0
	vmov	r0, s1
	eor	r6, r6, r0
	eor	fp, fp, r7
	vmov	r7, s4
	str	fp, [ip, #40]
	eor	r6, r6, r3
	eor	fp, fp, r9
	vmov	r9, s2
	eor	r3, r9, r3
	str	fp, [ip, #104]
	eor	fp, r7, r9
	eor	r1, r1, fp
	vmov	s13, r1
	vmov	r1, s3
	ldr	r9, [ip, #56]
	eor	fp, r1, fp
	eor	r6, r6, fp
	eor	r6, r6, r9
	str	r6, [ip, #56]
	eor	r6, r6, r0
	vmov	r9, s0
	str	r6, [ip, #120]
	eor	r6, r1, r8
	eor	r0, r9, fp
	eor	r4, r4, r0
	eor	lr, lr, r0
	ldr	r0, [ip, #52]
	eor	lr, lr, r0
	ldr	r0, [ip, #36]
	str	lr, [ip, #52]
	eor	r4, r4, r0
	eor	lr, lr, r5
	str	r4, [ip, #36]
	str	lr, [ip, #116]
	eor	r0, r7, r2
	eor	r4, r4, r8
	str	r4, [ip, #100]
	vmov	r4, s15
	eor	r5, r10, r4
	eor	r4, r2, r4
	vmov	lr, s14
	eor	lr, lr, r4
	eor	r2, r1, r2
	eor	r6, r6, r4
	ldr	r4, [ip, #8]
	eor	r6, r6, r3
	eor	r6, r6, r4
	ldr	r4, [ip, #16]
	str	r6, [ip, #8]
	eor	r6, r6, r1
	eor	lr, lr, r4
	str	lr, [ip, #16]
	ldr	r4, [ip, #80]
	str	r6, [ip, #72]
	eor	lr, lr, r4
	vmov	r4, s6
	eor	r1, r1, r4
	str	lr, [ip, #80]
	eor	r1, r1, r7
	vmov	r6, s1
	ldr	lr, [ip, #0]
	eor	r1, r1, r6
	eor	r1, r1, r5
	eor	r1, r1, lr
	ldr	lr, [ip, #64]
	str	r1, [ip, #0]
	eor	r1, r1, lr
	str	r1, [ip, #64]
	eor	r1, r6, r8
	eor	r1, r1, r9
	vmov	lr, s11
	eor	r1, r1, r0
	eor	r8, r4, r8
	eor	lr, lr, r8
	eor	lr, lr, fp
	ldr	fp, [ip, #28]
	eor	lr, lr, fp
	ldr	fp, [ip, #48]
	str	lr, [ip, #28]
	eor	lr, lr, r4
	eor	r1, r1, fp
	str	r1, [ip, #48]
	str	lr, [ip, #92]
	ldr	lr, [ip, #44]
	vmov	r4, s5
	eor	r1, r1, r4
	str	r1, [ip, #112]
	vmov	fp, s9
	vmov	r1, s10
	eor	r4, r1, r4
	eor	r4, r4, fp
	eor	r4, r4, r8
	eor	r4, r4, r0
	eor	r8, r9, r8
	eor	r6, r6, r8
	eor	r4, r4, lr
	eor	fp, fp, r6
	str	r4, [ip, #44]
	eor	r0, r0, fp
	eor	r6, r6, r5
	eor	r2, r2, fp
	eor	r4, r4, r10
	vmov	lr, s8
	str	r4, [ip, #108]
	eor	lr, lr, r8
	ldr	r4, [ip, #32]
	eor	lr, lr, r3
	vmov	r3, s12
	eor	r0, r0, r3
	eor	r0, r0, r4
	vmov	r3, s13
	str	r0, [ip, #32]
	eor	r3, r3, fp
	eor	r0, r0, r7
	str	r0, [ip, #96]
	ldr	r4, [ip, #12]
	ldr	r0, [ip, #4]
	eor	r3, r3, r4
	eor	lr, lr, r0
	ldr	r4, [ip, #24]
	str	r3, [ip, #12]
	eor	r3, r3, r9
	str	r3, [ip, #76]
	ldr	r0, [ip, #88]
	ldr	r3, [ip, #60]
	str	lr, [ip, #4]
	eor	lr, lr, r1
	eor	r2, r2, r4
	eor	r6, r6, r3
	str	lr, [ip, #68]
	str	r2, [ip, #24]
	eor	r2, r2, r0
	str	r2, [ip, #88]
	str	r6, [ip, #60]
	vmov	r3, s2
	eor	r6, r6, r3
	str	r6, [ip, #124]
	add	ip, ip, #128
	ldr	r2, [ip, #80]
	ldr	r3, [ip, #84]
	ldr	r4, [ip, #88]
	ldr	r5, [ip, #92]
	ldr	r6, [ip, #96]
	ldr	r7, [ip, #100]
	ldr	r8, [ip, #104]
	ldr	r9, [ip, #108]
	ldr	r10, [ip, #112]
	ldr	fp, [ip, #116]
	ldr	lr, [ip, #120]
	vmov	s0, r2
	ldr	r2, [ip, #124]
	vmov	s2, lr
	vmov	s1, r2
	ldr	lr, [ip, #68]
	ldr	r0, [ip, #72]
	ldr	r1, [ip, #76]
	vmov	s3, lr
	eor	lr, r5, r8
	vmov	s5, r8
	eor	r5, r9, r10
	vmov	s4, r10
	eor	r10, r7, r5
	vmov	s6, r10
	eor	r8, r7, r3
	vmov	s7, r8
	eor	r8, r0, r6
	eor	r8, r8, r9
	vmov	s10, r6
	ldr	r2, [ip, #64]
	vmov	s8, r8
	eor	r8, r2, r4
	eor	r10, r0, r4
	eor	r8, r8, r3
	vmov	s9, r3
	eor	r3, r1, r7
	vmov	s12, r5
	vmov	s11, fp
	vmov	r6, s3
	eor	r3, r3, fp
	eor	fp, r6, r5
	vmov	r5, s2
	vmov	s13, r4
	eor	r4, r1, r5
	eor	r5, lr, fp
	eor	fp, r1, fp
	ldr	r1, [ip, #60]
	eor	r3, r3, r5
	eor	r3, r3, r1
	vmov	r1, s1
	str	r3, [ip, #60]
	eor	r3, r3, r1
	str	r3, [ip, #124]
	vmov	r3, s0
	eor	r5, r3, r5
	eor	r1, r7, r1
	eor	r8, r8, r5
	vmov	s1, r5
	ldr	r5, [ip, #16]
	vmov	s0, r9
	eor	r8, r8, r5
	str	r8, [ip, #16]
	eor	r8, r8, r3
	str	r8, [ip, #80]
	eor	r8, r3, r1
	eor	fp, r8, fp
	vmov	s14, r8
	eor	r5, r6, r2
	eor	r8, r10, fp
	vmov	s15, fp
	ldr	fp, [ip, #36]
	eor	r8, r8, fp
	str	r8, [ip, #36]
	eor	r8, r8, r7
	eor	r7, r0, lr
	str	r8, [ip, #100]
	eor	r1, r1, r7
	eor	r8, r9, r4
	vmov	fp, s7
	eor	fp, fp, r8
	eor	fp, fp, r10
	ldr	r10, [ip, #24]
	vmov	s7, r8
	eor	fp, fp, r10
	eor	r5, r5, r1
	vmov	r10, s13
	str	fp, [ip, #24]
	eor	fp, fp, r10
	str	fp, [ip, #88]
	vmov	fp, s11
	eor	r10, fp, r10
	ldr	r8, [ip, #4]
	eor	r1, r10, r1
	eor	r1, r1, r8
	str	r1, [ip, #4]
	eor	r1, r1, r6
	str	r1, [ip, #68]
	vmov	r1, s10
	vmov	r6, s12
	eor	r8, r1, r6
	eor	r8, r8, r4
	eor	r8, r8, r7
	vmov	s3, r7
	ldr	r7, [ip, #0]
	vmov	r9, s15
	eor	r8, r8, r7
	str	r8, [ip, #0]
	eor	r8, r8, r2
	eor	r2, r2, r10
	str	r8, [ip, #64]
	vmov	r7, s8
	ldr	r8, [ip, #56]
	eor	r7, r7, r2
	eor	r7, r7, r8
	vmov	r8, s5
	eor	r10, r8, r10
	eor	r10, r10, r9
	eor	r3, r3, r2
	str	r7, [ip, #56]
	vmov	r9, s2
	eor	r7, r7, r9
	str	r7, [ip, #120]
	ldr	r7, [ip, #8]
	vmov	r9, s3
	eor	r10, r10, r7
	str	r10, [ip, #8]
	eor	r10, r10, r0
	eor	r0, r0, r8
	eor	r0, r0, fp
	eor	r0, r0, r6
	str	r10, [ip, #72]
	ldr	r7, [ip, #20]
	eor	r6, r8, r3
	eor	r6, r6, r7
	str	r6, [ip, #20]
	vmov	r7, s9
	eor	r6, r6, r7
	str	r6, [ip, #84]
	eor	r7, r1, r7
	eor	r4, r4, r7
	vmov	r6, s6
	eor	r6, r6, r7
	eor	r6, r6, r2
	vmov	r2, s4
	eor	r0, r0, r4
	eor	r4, r2, r4
	eor	lr, lr, r4
	eor	r5, r5, r4
	eor	lr, lr, r3
	ldr	r3, [ip, #40]
	vmov	r4, s0
	eor	r6, r6, r3
	str	r6, [ip, #40]
	vmov	r3, s1
	eor	r3, r7, r3
	eor	r7, r4, r7
	eor	r7, r7, r9
	ldr	r9, [ip, #12]
	eor	r6, r6, r8
	eor	r5, r5, r9
	str	r6, [ip, #104]
	ldr	r6, [ip, #44]
	str	r5, [ip, #12]
	eor	r3, r3, r6
	ldr	r9, [ip, #76]
	str	r3, [ip, #44]
	eor	r5, r5, r9
	str	r5, [ip, #76]
	ldr	r5, [ip, #52]
	eor	r3, r3, r4
	eor	r0, r0, r5
	ldr	r5, [ip, #32]
	str	r0, [ip, #52]
	eor	lr, lr, r5
	eor	r0, r0, fp
	str	lr, [ip, #32]
	vmov	r5, s14
	str	r0, [ip, #116]
	eor	fp, r1, fp
	eor	lr, lr, r1
	ldr	r6, [ip, #28]
	eor	r7, r7, r5
	eor	r7, r7, r6
	str	r7, [ip, #28]
	eor	fp, fp, r5
	vmov	r0, s7
	eor	fp, fp, r0
	ldr	r0, [ip, #48]
	str	r3, [ip, #108]
	eor	fp, fp, r0
	str	fp, [ip, #48]
	ldr	r0, [ip, #92]
	eor	fp, fp, r2
	eor	r7, r7, r0
	str	lr, [ip, #96]
	str	r7, [ip, #92]
	str	fp, [ip, #112]
	add	ip, ip, #128
	ldr	fp, [ip, #68]
	ldr	lr, [ip, #72]
	ldr	r0, [ip, #76]
	ldr	r3, [ip, #80]
	ldr	r1, [ip, #84]
	ldr	r9, [ip, #88]
	ldr	r5, [ip, #92]
	ldr	r6, [ip, #96]
	ldr	r7, [ip, #100]
	ldr	r4, [ip, #112]
	ldr	r2, [ip, #116]
	vmov	s1, r7
	vmov	s0, fp
	ldr	r10, [ip, #64]
	ldr	r8, [ip, #108]
	vmov	s2, r4
	eor	r4, r0, r8
	ldr	fp, [ip, #104]
	vmov	s3, r4
	ldr	r7, [ip, #120]
	vmov	s4, r9
	eor	r4, fp, r9
	eor	r9, r6, r3
	vmov	s5, r9
	ldr	r9, [ip, #124]
	vmov	s7, r1
	vmov	s6, r9
	eor	r9, r6, r1
	eor	r1, lr, fp
	eor	r1, r1, r9
	vmov	s8, r1
	eor	r1, r0, r5
	vmov	s9, r5
	eor	r5, r3, r4
	eor	r0, r10, r2
	eor	r4, r4, r0
	eor	r1, r1, r7
	vmov	s10, r4
	eor	r1, r1, r5
	eor	r5, r8, r5
	vmov	s12, r3
	vmov	r4, s2
	vmov	s11, r5
	vmov	r3, s1
	eor	r5, r4, r9
	eor	r4, r3, r0
	eor	r4, r4, r5
	eor	r0, r8, r0
	eor	r1, r1, r4
	ldr	r5, [ip, #32]
	eor	r1, r1, r5
	str	r1, [ip, #32]
	eor	r1, r1, r6
	str	r1, [ip, #96]
	vmov	r1, s4
	ldr	r5, [ip, #40]
	eor	r4, r1, r4
	eor	r4, r4, r5
	str	r4, [ip, #40]
	eor	r4, r4, fp
	str	r4, [ip, #104]
	vmov	r4, s6
	eor	r5, r3, r4
	vmov	r3, s5
	eor	r6, lr, r6
	vmov	s5, lr
	eor	lr, r1, r6
	eor	lr, r4, lr
	eor	r0, r0, lr
	ldr	r1, [ip, #56]
	vmov	s14, lr
	eor	r0, r0, r1
	str	r0, [ip, #56]
	eor	r0, r0, r7
	str	r0, [ip, #120]
	vmov	r0, s0
	eor	r1, r0, r5
	vmov	s13, r1
	eor	r3, r3, r5
	vmov	r4, s3
	eor	r1, r7, r10
	eor	r7, r7, r4
	vmov	lr, s8
	eor	lr, lr, r7
	ldr	r4, [ip, #52]
	eor	r3, r3, r7
	eor	lr, lr, r4
	str	lr, [ip, #52]
	eor	lr, lr, r2
	ldr	r4, [ip, #48]
	str	lr, [ip, #116]
	eor	r3, r3, r4
	eor	r2, r2, r5
	str	r3, [ip, #48]
	vmov	r4, s2
	eor	r3, r3, r4
	str	r3, [ip, #112]
	eor	r4, r0, r4
	vmov	lr, s9
	eor	r0, lr, r4
	eor	fp, fp, r0
	eor	r1, r1, fp
	eor	r5, r5, r9
	vmov	r3, s12
	eor	r9, r3, r9
	eor	r9, r9, r0
	ldr	lr, [ip, #44]
	eor	fp, r7, fp
	eor	r9, r9, lr
	str	r9, [ip, #44]
	eor	r9, r9, r8
	str	r9, [ip, #108]
	eor	r6, r6, fp
	eor	r1, r1, r5
	ldr	r9, [ip, #12]
	vmov	r8, s11
	eor	r1, r1, r9
	eor	r0, r10, r0
	ldr	r9, [ip, #0]
	str	r1, [ip, #12]
	eor	r6, r6, r9
	str	r6, [ip, #0]
	ldr	r9, [ip, #76]
	eor	r6, r6, r10
	eor	r1, r1, r9
	str	r1, [ip, #76]
	eor	r0, r0, r8
	ldr	r1, [ip, #16]
	eor	fp, r2, fp
	eor	r0, r0, r1
	str	r0, [ip, #16]
	eor	r0, r0, r3
	ldr	r1, [ip, #60]
	eor	r3, r3, r4
	eor	fp, fp, r1
	str	r0, [ip, #80]
	vmov	r0, s3
	eor	r3, r3, r0
	vmov	r0, s14
	eor	r3, r3, r0
	eor	r4, r4, r8
	eor	r4, r4, r2
	ldr	r1, [ip, #8]
	ldr	r2, [ip, #36]
	eor	r4, r4, r1
	eor	r3, r3, r2
	str	fp, [ip, #60]
	vmov	r0, s6
	eor	fp, fp, r0
	vmov	r0, s5
	eor	r8, r0, r8
	str	r4, [ip, #8]
	eor	r4, r4, r0
	str	r4, [ip, #72]
	str	r6, [ip, #64]
	str	fp, [ip, #124]
	eor	r8, r8, r5
	ldr	r1, [ip, #28]
	str	r3, [ip, #36]
	eor	r8, r8, r1
	vmov	r1, s9
	str	r8, [ip, #28]
	eor	r8, r8, r1
	eor	r0, r0, r1
	vmov	r1, s13
	vmov	r2, s1
	eor	r3, r3, r2
	str	r3, [ip, #100]
	vmov	r3, s4
	str	r8, [ip, #92]
	eor	r1, r1, r0
	eor	r2, r2, r3
	vmov	r4, s7
	eor	r2, r2, r4
	eor	r2, r2, r7
	eor	r2, r2, r0
	ldr	r0, [ip, #24]
	eor	r2, r2, r0
	str	r2, [ip, #24]
	vmov	r0, s10
	eor	r1, r1, r0
	eor	r2, r2, r3
	str	r2, [ip, #88]
	ldr	r2, [ip, #4]
	eor	r0, r4, r0
	eor	r1, r1, r2
	vmov	r2, s0
	str	r1, [ip, #4]
	eor	r1, r1, r2
	str	r1, [ip, #68]
	ldr	r1, [ip, #20]
	eor	r0, r0, r1
	str	r0, [ip, #20]
	eor	r0, r0, r4
	str	r0, [ip, #84]
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	btfy_gf2t16_s1_full_asm, .-btfy_gf2t16_s1_full_asm
	.align	2
	.global	ibtfy_gf2t16_s1_full_asm
	.syntax unified
	.type	ibtfy_gf2t16_s1_full_asm, %function
ibtfy_gf2t16_s1_full_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	ip, r0
	ldr	r0, [ip, #24]
	ldr	r1, [ip, #28]
	ldr	r2, [ip, #32]
	ldr	r3, [ip, #36]
	ldr	r4, [ip, #40]
	ldr	r5, [ip, #44]
	ldr	r6, [ip, #48]
	ldr	r7, [ip, #52]
	ldr	r8, [ip, #56]
	ldr	r9, [ip, #60]
	vmov	s1, r5
	vmov	s0, r7
	vmov	s3, r6
	ldr	r10, [ip, #92]
	vmov	s2, r0
	eor	r10, r10, r1
	ldr	r5, [ip, #104]
	ldr	r0, [ip, #96]
	ldr	fp, [ip, #100]
	eors	r0, r0, r2
	eors	r5, r5, r4
	ldr	r6, [ip, #120]
	vmov	s4, r3
	ldr	r3, [ip, #124]
	eor	r6, r6, r8
	eor	r3, r3, r9
	ldr	lr, [ip, #72]
	ldr	r7, [ip, #76]
	ldr	r2, [ip, #8]
	str	r10, [ip, #92]
	eor	lr, lr, r2
	vmov	s5, r10
	ldr	r10, [ip, #12]
	ldr	r9, [ip, #16]
	ldr	r1, [ip, #20]
	eor	r7, r7, r10
	vmov	r2, s4
	eor	fp, fp, r2
	str	r6, [ip, #120]
	str	r3, [ip, #124]
	str	r0, [ip, #96]
	ldr	r4, [ip, #4]
	str	r5, [ip, #104]
	str	r7, [ip, #76]
	ldr	r2, [ip, #112]
	vmov	r10, s3
	eor	r2, r2, r10
	eor	r10, r5, r3
	eor	r3, fp, r3
	str	fp, [ip, #100]
	eor	fp, fp, r6
	vmov	s6, fp
	ldr	fp, [ip, #80]
	str	lr, [ip, #72]
	eor	fp, fp, r9
	eor	r10, r10, lr
	str	r2, [ip, #112]
	vmov	s9, r2
	eors	r6, r6, r0
	eor	lr, lr, r7
	vmov	s7, r7
	str	fp, [ip, #80]
	ldr	r9, [ip, #0]
	eor	r7, r5, r3
	vmov	s8, r3
	vmov	r2, s2
	ldr	r3, [ip, #88]
	eors	r3, r3, r2
	eors	r0, r0, r3
	eors	r0, r0, r7
	str	r3, [ip, #88]
	ldr	r2, [ip, #84]
	eors	r3, r3, r6
	eors	r2, r2, r1
	vmov	s10, r0
	eor	r0, r5, r2
	ldr	r1, [ip, #68]
	vmov	s11, r0
	ldr	r0, [ip, #64]
	eors	r1, r1, r4
	eor	r0, r0, r9
	eor	r9, r0, r3
	eor	r10, r10, r9
	eor	r10, r10, r8
	str	r0, [ip, #64]
	eor	r3, fp, r3
	eor	r3, r3, lr
	vmov	s12, r3
	str	r2, [ip, #84]
	str	r1, [ip, #68]
	eors	r0, r0, r1
	str	r10, [ip, #56]
	vmov	r8, s9
	eor	r10, r8, r6
	eor	r10, r10, lr
	eor	r9, r2, r9
	ldr	r3, [ip, #12]
	eor	r10, r10, r7
	eor	r10, r10, r3
	str	r10, [ip, #12]
	ldr	r3, [ip, #108]
	vmov	r10, s1
	eor	r3, r3, r10
	eor	r8, r3, r8
	eor	r5, r5, r8
	eors	r2, r2, r5
	str	r3, [ip, #108]
	eor	lr, lr, r2
	vmov	r10, s0
	eor	lr, lr, r10
	str	lr, [ip, #52]
	ldr	lr, [ip, #116]
	eor	lr, lr, r10
	eor	fp, fp, lr
	eor	r0, r0, lr
	eors	r0, r0, r7
	eors	r0, r0, r4
	str	r0, [ip, #4]
	vmov	r0, s11
	str	lr, [ip, #116]
	eor	r8, r8, fp
	vmov	r4, s7
	eor	r0, r0, fp
	eor	fp, r1, fp
	ldr	r7, [ip, #20]
	eor	r8, r4, r8
	eors	r0, r0, r7
	str	r0, [ip, #20]
	eor	fp, fp, r2
	ldr	r0, [ip, #16]
	vmov	r10, s10
	eors	r2, r2, r0
	vmov	r0, s3
	eor	r0, r8, r0
	str	r2, [ip, #16]
	str	r0, [ip, #48]
	eor	r8, r9, r8
	vmov	r0, s5
	vmov	r2, s8
	eor	r7, r0, r2
	eors	r0, r0, r3
	eor	r3, r3, lr
	eor	lr, lr, r4
	eor	r3, r3, r9
	vmov	r9, s6
	eors	r4, r4, r1
	eor	r9, r0, r9
	eor	r10, r10, r0
	ldr	r0, [ip, #28]
	eor	lr, lr, r5
	eor	r10, r10, r0
	eors	r1, r1, r5
	eor	r8, r8, r7
	ldr	r0, [ip, #32]
	eor	fp, fp, r7
	eor	r8, r8, r0
	str	r10, [ip, #28]
	eor	lr, lr, r2
	ldr	r0, [ip, #8]
	str	r8, [ip, #32]
	eor	lr, lr, r0
	vmov	r0, s12
	eor	r4, r4, r9
	str	lr, [ip, #8]
	eors	r6, r6, r1
	eors	r0, r0, r1
	ldr	r1, [ip, #0]
	eors	r6, r6, r1
	ldr	r1, [ip, #60]
	str	r6, [ip, #0]
	eors	r4, r4, r1
	vmov	r1, s1
	eor	fp, fp, r1
	vmov	r1, s4
	eors	r0, r0, r1
	str	r0, [ip, #36]
	ldr	r0, [ip, #40]
	str	r4, [ip, #60]
	eors	r3, r3, r0
	vmov	r0, s2
	eor	r9, r9, r0
	str	r3, [ip, #40]
	str	fp, [ip, #44]
	str	r9, [ip, #24]
	add	ip, ip, #128
	ldr	r2, [ip, #20]
	ldr	r3, [ip, #24]
	ldr	r4, [ip, #28]
	ldr	r5, [ip, #32]
	ldr	r6, [ip, #36]
	ldr	r7, [ip, #40]
	ldr	r8, [ip, #44]
	ldr	r9, [ip, #48]
	ldr	r10, [ip, #52]
	ldr	fp, [ip, #56]
	ldr	lr, [ip, #60]
	vmov	s2, fp
	vmov	s0, r4
	vmov	s1, r2
	vmov	s3, r5
	vmov	s4, r6
	vmov	s6, r10
	ldr	r5, [ip, #88]
	ldr	r6, [ip, #104]
	eors	r5, r5, r3
	eors	r6, r6, r7
	ldr	r10, [ip, #124]
	vmov	s5, r8
	eor	r10, r10, lr
	ldr	r8, [ip, #112]
	ldr	r7, [ip, #4]
	ldr	lr, [ip, #8]
	ldr	r0, [ip, #12]
	ldr	r1, [ip, #16]
	ldr	r2, [ip, #72]
	ldr	fp, [ip, #76]
	ldr	r4, [ip, #80]
	eor	fp, fp, r0
	eors	r4, r4, r1
	eor	r2, r2, lr
	eor	r8, r8, r9
	eor	lr, r2, fp
	str	r2, [ip, #72]
	vmov	s7, lr
	vmov	s10, r7
	str	r8, [ip, #112]
	str	r10, [ip, #124]
	str	r6, [ip, #104]
	str	r5, [ip, #88]
	str	fp, [ip, #76]
	ldr	r3, [ip, #0]
	vmov	lr, s6
	ldr	r1, [ip, #116]
	eors	r2, r2, r6
	eor	r1, r1, lr
	vmov	r0, s5
	ldr	lr, [ip, #108]
	str	r4, [ip, #80]
	eor	lr, lr, r0
	str	r1, [ip, #116]
	vmov	s8, lr
	eor	fp, fp, lr
	str	lr, [ip, #108]
	ldr	lr, [ip, #100]
	vmov	r0, s4
	eor	lr, lr, r0
	eor	r0, lr, r10
	eor	r10, r10, fp
	vmov	s9, r10
	str	lr, [ip, #100]
	ldr	r10, [ip, #96]
	vmov	r7, s3
	eor	r10, r10, r7
	ldr	r7, [ip, #64]
	str	r10, [ip, #96]
	eors	r7, r7, r3
	str	r7, [ip, #64]
	eors	r7, r7, r5
	vmov	s11, r5
	ldr	r3, [ip, #120]
	vmov	r5, s2
	eors	r3, r3, r5
	eor	lr, r3, lr
	str	r3, [ip, #120]
	eor	r3, r10, r3
	eors	r7, r7, r3
	eors	r2, r2, r7
	eors	r2, r2, r5
	vmov	s12, lr
	str	r2, [ip, #56]
	eor	r2, r4, r8
	vmov	s13, r10
	eor	r10, fp, r2
	eor	r10, r10, r9
	str	r10, [ip, #48]
	eor	r5, r8, r3
	vmov	s2, r3
	eor	r9, r6, r0
	eor	r5, r5, r9
	ldr	r3, [ip, #84]
	vmov	lr, s1
	eor	r3, r3, lr
	str	r3, [ip, #84]
	eors	r3, r3, r1
	eors	r7, r7, r3
	eor	r9, r1, r9
	vmov	r10, s10
	eor	r9, r9, r10
	str	r9, [ip, #4]
	ldr	r9, [ip, #68]
	eor	r9, r9, r10
	str	r9, [ip, #68]
	eor	r4, r9, r4
	vmov	r10, s11
	eor	r4, r4, r10
	ldr	r10, [ip, #12]
	eor	r9, r9, r0
	eor	r5, r5, r10
	str	r5, [ip, #12]
	ldr	r5, [ip, #92]
	vmov	r10, s0
	eor	r5, r5, r10
	eors	r2, r2, r5
	str	r5, [ip, #92]
	eor	r5, r5, fp
	ldr	fp, [ip, #60]
	eor	r5, r5, r9
	eor	r5, r5, fp
	str	r5, [ip, #60]
	vmov	r5, s9
	eors	r5, r5, r2
	eors	r2, r2, r3
	eor	r2, r2, r9
	vmov	r9, s3
	eors	r5, r5, r7
	eor	r5, r5, r9
	str	r5, [ip, #32]
	ldr	r5, [ip, #40]
	eors	r7, r7, r5
	vmov	r5, s5
	eors	r2, r2, r5
	str	r2, [ip, #44]
	eor	r2, r1, r0
	eors	r1, r1, r6
	vmov	r5, s8
	eors	r6, r6, r5
	eor	r8, r8, r6
	eor	r1, r1, lr
	str	r1, [ip, #20]
	vmov	r1, s13
	eors	r1, r1, r6
	eors	r1, r1, r0
	vmov	r0, s12
	eor	r1, r1, r10
	str	r1, [ip, #28]
	str	r7, [ip, #40]
	eors	r3, r3, r6
	eor	r2, r2, r8
	ldr	r1, [ip, #8]
	eor	r4, r4, r8
	eors	r2, r2, r1
	ldr	r1, [ip, #24]
	eors	r5, r5, r0
	eors	r5, r5, r1
	vmov	r1, s7
	eors	r4, r4, r1
	eors	r4, r4, r0
	eors	r3, r3, r1
	vmov	r0, s4
	eors	r4, r4, r0
	vmov	r0, s6
	eors	r3, r3, r0
	vmov	r0, s2
	str	r2, [ip, #8]
	str	r5, [ip, #24]
	str	r4, [ip, #36]
	str	r3, [ip, #52]
	eor	r0, r0, r8
	ldr	r1, [ip, #0]
	eors	r0, r0, r1
	str	r0, [ip, #0]
	ldr	r0, [ip, #16]
	eor	r8, r8, r0
	str	r8, [ip, #16]
	add	ip, ip, #128
	ldr	r2, [ip, #52]
	ldr	r3, [ip, #56]
	ldr	r6, [ip, #68]
	ldr	r7, [ip, #72]
	ldr	r5, [ip, #96]
	ldr	r10, [ip, #84]
	ldr	fp, [ip, #88]
	vmov	s1, r10
	vmov	s0, r5
	ldr	r4, [ip, #112]
	vmov	s3, r2
	vmov	s5, r6
	vmov	s2, r4
	ldr	r4, [ip, #120]
	ldr	r2, [ip, #124]
	ldr	r6, [ip, #12]
	ldr	lr, [ip, #16]
	ldr	r9, [ip, #80]
	vmov	s4, r2
	vmov	s6, r6
	eors	r4, r4, r3
	eor	r9, lr, r9
	ldr	r0, [ip, #44]
	ldr	r10, [ip, #108]
	ldr	r1, [ip, #104]
	eor	r10, r10, r0
	ldr	r2, [ip, #40]
	eor	r0, r7, r10
	eors	r2, r2, r1
	ldr	r5, [ip, #100]
	ldr	r8, [ip, #36]
	ldr	r6, [ip, #28]
	eor	r5, r8, r5
	vmov	s7, r0
	eor	r0, r6, r5
	vmov	s8, r0
	str	r5, [ip, #100]
	str	r4, [ip, #120]
	str	r9, [ip, #80]
	str	r10, [ip, #108]
	eor	r3, fp, r5
	eor	r0, r10, r4
	vmov	s9, r10
	ldr	r10, [ip, #24]
	str	r2, [ip, #104]
	eor	r10, r10, fp
	vmov	fp, s6
	vmov	s10, r2
	eor	r2, fp, r4
	eors	r2, r2, r5
	vmov	s11, r5
	ldr	r5, [ip, #8]
	vmov	s12, r2
	eors	r7, r7, r5
	eor	r8, r8, r10
	eor	r8, r8, r9
	eors	r3, r3, r0
	str	r10, [ip, #88]
	str	r7, [ip, #72]
	ldr	r5, [ip, #4]
	vmov	r2, s5
	eors	r5, r5, r2
	ldr	r2, [ip, #76]
	str	r5, [ip, #68]
	eor	r2, r2, fp
	ldr	fp, [ip, #92]
	str	r2, [ip, #76]
	eor	r6, r6, fp
	vmov	s6, r4
	vmov	fp, s3
	eor	r4, fp, r2
	vmov	s13, r2
	eor	r2, r6, r9
	vmov	s14, r4
	eors	r3, r3, r2
	str	r3, [ip, #24]
	str	r6, [ip, #92]
	vmov	r4, s4
	ldr	r3, [ip, #60]
	eor	r8, r8, r7
	eors	r3, r3, r4
	eors	r4, r4, r6
	eor	lr, lr, r6
	ldr	r6, [ip, #116]
	eors	r4, r4, r5
	eor	r6, r6, fp
	eors	r1, r1, r6
	vmov	s3, r1
	vmov	s4, r8
	eors	r4, r4, r0
	vmov	r1, s1
	ldr	fp, [ip, #20]
	str	r3, [ip, #124]
	eor	fp, fp, r1
	vmov	r8, s10
	eor	r1, r1, r8
	eors	r1, r1, r6
	eor	r1, r1, r10
	eors	r1, r1, r2
	str	r1, [ip, #20]
	str	r6, [ip, #116]
	str	fp, [ip, #84]
	eor	r2, fp, r2
	vmov	s1, r4
	ldr	r1, [ip, #0]
	eor	r4, r1, r0
	vmov	s15, r4
	vmov	r4, s2
	vmov	r1, s9
	eor	r0, fp, r0
	eor	fp, r1, fp
	eors	r1, r1, r4
	eors	r1, r1, r3
	eor	r1, r1, r9
	ldr	r9, [ip, #48]
	eor	lr, lr, fp
	eor	r4, r4, r9
	vmov	r9, s6
	eor	r9, r4, r9
	vmov	s2, r9
	str	r4, [ip, #112]
	vmov	s6, fp
	vmov	r9, s0
	eor	fp, r9, r3
	eor	r3, r8, r3
	eor	r8, r8, r4
	vmov	r9, s8
	eor	r9, r9, r3
	eor	lr, lr, r8
	str	lr, [ip, #16]
	vmov	lr, s5
	eor	lr, lr, r3
	eors	r4, r4, r3
	vmov	r3, s7
	eors	r3, r3, r4
	eor	lr, lr, r7
	vmov	s5, r3
	eors	r7, r7, r4
	vmov	r3, s14
	eors	r3, r3, r7
	eors	r3, r3, r0
	str	r3, [ip, #52]
	vmov	r3, s12
	eor	r9, r9, r10
	eors	r3, r3, r7
	vmov	s7, r7
	ldr	r7, [ip, #44]
	eors	r7, r7, r6
	eors	r7, r7, r5
	eors	r7, r7, r4
	eors	r7, r7, r2
	vmov	r4, s13
	str	r7, [ip, #44]
	eors	r6, r6, r4
	eors	r1, r1, r6
	str	r1, [ip, #48]
	vmov	r1, s11
	eors	r1, r1, r6
	vmov	r6, s1
	eors	r6, r6, r1
	str	r6, [ip, #60]
	ldr	r6, [ip, #32]
	vmov	r7, s0
	eors	r6, r6, r7
	eors	r5, r5, r6
	eors	r3, r3, r5
	eors	r4, r4, r5
	str	r3, [ip, #12]
	vmov	r5, s4
	eor	fp, fp, r1
	str	r6, [ip, #96]
	eor	r9, r9, r6
	vmov	r3, s6
	eor	r9, r9, r3
	ldr	r3, [ip, #56]
	str	r9, [ip, #28]
	eors	r3, r3, r6
	vmov	r6, s15
	eors	r6, r6, r4
	eors	r5, r5, r4
	eor	r6, r6, r8
	ldr	r4, [ip, #0]
	str	r6, [ip, #0]
	ldr	r6, [ip, #64]
	eors	r4, r4, r6
	eor	r10, r10, r4
	eors	r1, r1, r4
	str	r4, [ip, #64]
	vmov	r4, s3
	eor	r4, r4, r10
	eors	r4, r4, r0
	vmov	r0, s5
	eor	lr, lr, r1
	eors	r0, r0, r1
	str	r0, [ip, #8]
	eor	fp, fp, r10
	str	r4, [ip, #40]
	str	lr, [ip, #4]
	eor	fp, fp, r2
	eor	r3, r3, r10
	vmov	r0, s7
	eors	r3, r3, r0
	vmov	r0, s2
	eor	fp, fp, r0
	eors	r5, r5, r0
	str	r3, [ip, #56]
	str	r5, [ip, #36]
	str	fp, [ip, #32]
	add	ip, ip, #128
	ldr	r0, [ip, #76]
	ldr	r6, [ip, #100]
	ldr	r7, [ip, #104]
	ldr	r8, [ip, #108]
	ldr	r9, [ip, #112]
	ldr	r10, [ip, #116]
	ldr	fp, [ip, #120]
	ldr	lr, [ip, #124]
	ldr	r5, [ip, #96]
	vmov	s0, r0
	ldr	r0, [ip, #20]
	ldr	r1, [ip, #24]
	ldr	r3, [ip, #88]
	ldr	r4, [ip, #92]
	vmov	s1, r8
	vmov	s3, r5
	ldr	r8, [ip, #28]
	ldr	r2, [ip, #52]
	eor	r8, r4, r8
	vmov	s2, r9
	vmov	s4, r0
	ldr	r0, [ip, #56]
	ldr	r9, [ip, #40]
	eor	fp, fp, r0
	eor	r9, r7, r9
	eor	r2, r2, r10
	ldr	r5, [ip, #72]
	vmov	s5, r6
	ldr	r6, [ip, #60]
	vmov	s8, r5
	eor	lr, r6, lr
	ldr	r6, [ip, #0]
	eor	r7, r7, fp
	eors	r1, r1, r3
	vmov	s7, r6
	str	lr, [ip, #124]
	vmov	s6, lr
	str	r2, [ip, #116]
	ldr	lr, [ip, #4]
	ldr	r6, [ip, #8]
	ldr	r0, [ip, #68]
	ldr	r5, [ip, #16]
	eor	r0, lr, r0
	str	r1, [ip, #88]
	eors	r7, r7, r2
	eor	r10, r10, fp
	str	r9, [ip, #104]
	str	fp, [ip, #120]
	vmov	s13, fp
	str	r0, [ip, #68]
	str	r8, [ip, #92]
	vmov	s9, r8
	ldr	lr, [ip, #36]
	vmov	r8, s5
	eor	lr, lr, r8
	eor	r8, r8, r1
	vmov	s10, r8
	str	lr, [ip, #100]
	vmov	s5, lr
	vmov	lr, s4
	ldr	r8, [ip, #84]
	vmov	fp, s3
	eor	r8, lr, r8
	eor	r10, r10, r8
	vmov	s11, r10
	vmov	r10, s8
	eor	r6, r6, r10
	eor	lr, lr, r9
	eor	r4, r4, r8
	str	r8, [ip, #84]
	str	r6, [ip, #72]
	vmov	s12, r6
	ldr	r6, [ip, #32]
	eor	lr, lr, r1
	eor	r6, r6, fp
	eors	r4, r4, r6
	vmov	s4, r4
	vmov	fp, s7
	ldr	r4, [ip, #64]
	str	r6, [ip, #96]
	eor	r4, fp, r4
	vmov	s14, r6
	str	r4, [ip, #64]
	eor	fp, r5, r9
	vmov	s15, r9
	eors	r1, r1, r4
	ldr	r6, [ip, #48]
	vmov	r9, s2
	eor	r6, r6, r9
	eor	r10, r10, r6
	eor	r10, r10, r2
	eor	r10, r10, r4
	eor	r4, r8, r1
	eors	r7, r7, r4
	str	r7, [ip, #40]
	vmov	r7, s1
	vmov	s8, r4
	ldr	r4, [ip, #44]
	vmov	s1, r10
	eors	r4, r4, r7
	eor	fp, fp, r6
	eors	r7, r7, r6
	eor	r7, r7, r8
	ldr	r10, [ip, #4]
	str	r6, [ip, #112]
	str	r4, [ip, #108]
	vmov	r8, s13
	eors	r3, r3, r4
	eor	r3, r3, r8
	vmov	r9, s9
	eors	r7, r7, r0
	eor	fp, fp, r4
	eor	fp, fp, r9
	str	fp, [ip, #16]
	ldr	fp, [ip, #56]
	eor	r9, r2, r9
	eor	lr, lr, r9
	str	lr, [ip, #20]
	eor	r10, r10, r2
	vmov	lr, s5
	vmov	r2, s6
	vmov	s6, r4
	vmov	s9, r7
	eor	r8, r6, r8
	eor	fp, fp, r6
	vmov	r6, s12
	eor	fp, fp, r6
	eor	fp, fp, r1
	ldr	r1, [ip, #80]
	eor	r3, r3, lr
	eors	r1, r1, r5
	vmov	r5, s10
	eors	r3, r3, r1
	str	r3, [ip, #24]
	str	r1, [ip, #80]
	eors	r5, r5, r1
	eors	r1, r1, r2
	vmov	r3, s15
	eors	r2, r2, r3
	vmov	r4, s14
	eors	r3, r3, r4
	eor	fp, fp, r3
	vmov	r7, s0
	str	fp, [ip, #56]
	vmov	fp, s11
	eor	fp, fp, r2
	eor	r2, lr, r2
	eors	r4, r4, r7
	vmov	s10, r3
	ldr	r3, [ip, #60]
	eor	r10, r10, r2
	eor	r3, r3, lr
	eors	r3, r3, r0
	eor	r0, r0, r8
	eor	r3, r3, r9
	eors	r4, r4, r2
	eor	fp, fp, r6
	eors	r5, r5, r0
	eors	r4, r4, r0
	ldr	r0, [ip, #12]
	str	r4, [ip, #12]
	eors	r0, r0, r7
	eor	r9, r9, r1
	vmov	r4, s9
	eor	r4, r4, r9
	str	r4, [ip, #44]
	vmov	r4, s6
	eors	r2, r2, r4
	eors	r4, r4, r0
	vmov	r7, s1
	eors	r7, r7, r2
	str	r7, [ip, #8]
	vmov	r7, s4
	eors	r7, r7, r2
	eors	r3, r3, r4
	vmov	r2, s3
	eor	fp, fp, r4
	eors	r2, r2, r0
	str	r0, [ip, #76]
	eors	r0, r0, r6
	eor	r10, r10, r0
	eors	r5, r5, r0
	vmov	r0, s2
	eors	r0, r0, r4
	eors	r0, r0, r1
	str	r0, [ip, #48]
	eor	r2, r2, r8
	str	r7, [ip, #28]
	str	r5, [ip, #36]
	str	r10, [ip, #4]
	str	r3, [ip, #60]
	str	fp, [ip, #52]
	vmov	r0, s8
	eor	r2, r2, r9
	eors	r2, r2, r0
	vmov	r0, s7
	eors	r0, r0, r4
	vmov	r1, s10
	eor	r0, r0, r8
	eors	r0, r0, r1
	str	r2, [ip, #32]
	str	r0, [ip, #0]
	add	ip, ip, #128
	ldr	lr, [ip, #4]
	ldr	r0, [ip, #108]
	ldr	r3, [ip, #56]
	ldr	r4, [ip, #60]
	ldr	r8, [ip, #76]
	vmov	s2, r0
	ldr	r6, [ip, #68]
	ldr	r7, [ip, #72]
	vmov	s0, r8
	ldr	r0, [ip, #112]
	ldr	fp, [ip, #116]
	ldr	r1, [ip, #48]
	vmov	s3, fp
	eor	r6, lr, r6
	vmov	s7, r6
	ldr	r10, [ip, #84]
	ldr	fp, [ip, #120]
	eors	r1, r1, r0
	eor	r3, fp, r3
	str	r6, [ip, #68]
	ldr	r5, [ip, #104]
	vmov	s5, fp
	ldr	r6, [ip, #44]
	ldr	r9, [ip, #20]
	ldr	r8, [ip, #24]
	eor	r10, r9, r10
	ldr	r2, [ip, #40]
	vmov	s12, r10
	eors	r5, r5, r2
	str	r10, [ip, #84]
	vmov	s6, r5
	vmov	s1, r8
	str	r1, [ip, #112]
	str	r5, [ip, #104]
	ldr	r2, [ip, #8]
	str	r3, [ip, #120]
	ldr	r8, [ip, #100]
	eors	r7, r7, r2
	vmov	s4, r8
	ldr	r8, [ip, #124]
	ldr	r2, [ip, #12]
	ldr	fp, [ip, #16]
	eor	r8, r4, r8
	vmov	r9, s4
	eor	r0, r0, r8
	ldr	r4, [ip, #96]
	str	r8, [ip, #124]
	eor	r8, r5, r8
	ldr	r5, [ip, #36]
	vmov	s8, r4
	eor	r5, r5, r9
	vmov	r9, s2
	eor	r6, r9, r6
	eor	lr, lr, r5
	ldr	r9, [ip, #32]
	str	r7, [ip, #72]
	eor	r9, r4, r9
	str	r9, [ip, #96]
	str	r6, [ip, #108]
	eor	r4, fp, r6
	eors	r4, r4, r1
	vmov	s9, r4
	str	r5, [ip, #100]
	eor	r4, r6, r5
	vmov	s10, r4
	vmov	r4, s0
	eors	r2, r2, r4
	eors	r6, r6, r3
	vmov	s0, r3
	eors	r0, r0, r2
	eors	r4, r4, r5
	str	r2, [ip, #76]
	eors	r4, r4, r7
	eor	r3, r6, r7
	eors	r0, r0, r6
	eors	r6, r6, r5
	vmov	r5, s3
	vmov	s11, r3
	eor	r3, r5, r2
	eors	r2, r2, r1
	eor	r1, r1, r9
	eor	r3, r3, r10
	eor	r4, r4, r8
	vmov	r10, s7
	eor	r1, r10, r1
	vmov	s7, r8
	eors	r4, r4, r1
	eor	r10, r10, r2
	vmov	s13, r4
	vmov	r4, s2
	eors	r4, r4, r1
	ldr	r1, [ip, #80]
	vmov	s2, r6
	eor	fp, fp, r1
	vmov	s3, r4
	str	fp, [ip, #80]
	eor	r0, r0, fp
	str	r0, [ip, #48]
	ldr	r0, [ip, #52]
	eors	r5, r5, r0
	ldr	r0, [ip, #20]
	str	r5, [ip, #116]
	eor	r1, r5, r6
	vmov	r6, s11
	eors	r0, r0, r5
	eor	r5, r5, r8
	ldr	r8, [ip, #88]
	eors	r7, r7, r5
	eor	lr, lr, r7
	str	lr, [ip, #4]
	vmov	lr, s6
	eor	r4, lr, r6
	eors	r3, r3, r4
	str	r3, [ip, #52]
	vmov	r3, s1
	eor	r8, r3, r8
	str	r8, [ip, #88]
	eor	lr, lr, r8
	vmov	r3, s8
	eor	r3, r3, r8
	eors	r3, r3, r2
	eor	r0, r0, lr
	str	r0, [ip, #20]
	vmov	r0, s4
	eor	r0, r0, r8
	eor	r0, r0, fp
	eors	r0, r0, r6
	eor	r0, r0, r10
	str	r0, [ip, #36]
	ldr	r0, [ip, #0]
	eor	r8, r8, r9
	eor	r9, r0, r9
	eor	r9, r9, r2
	eor	r9, r9, r4
	ldr	r2, [ip, #64]
	ldr	r6, [ip, #40]
	vmov	r4, s13
	eors	r0, r0, r2
	eors	r6, r6, r0
	str	r0, [ip, #64]
	vmov	r2, s0
	eors	r2, r2, r0
	eors	r4, r4, r2
	str	r4, [ip, #12]
	str	r9, [ip, #0]
	vmov	r4, s5
	eors	r4, r4, r0
	eor	r4, r4, r8
	eors	r4, r4, r7
	vmov	r0, s12
	str	r4, [ip, #56]
	eor	r8, r0, r8
	eor	r6, r6, r8
	eors	r6, r6, r1
	ldr	r4, [ip, #8]
	str	r6, [ip, #40]
	eors	r4, r4, r5
	vmov	r7, s7
	vmov	r6, s10
	eor	r4, r4, r10
	eors	r4, r4, r6
	str	r4, [ip, #8]
	ldr	r4, [ip, #92]
	eors	r7, r7, r4
	eor	r7, r7, fp
	eors	r7, r7, r6
	eor	r7, r7, r8
	ldr	r6, [ip, #28]
	str	r7, [ip, #28]
	eors	r6, r6, r4
	vmov	r4, s9
	eors	r4, r4, r6
	eor	r4, r4, lr
	str	r6, [ip, #92]
	eors	r0, r0, r6
	eor	fp, fp, r0
	eor	r5, r5, fp
	str	r4, [ip, #16]
	ldr	r4, [ip, #60]
	eors	r3, r3, r5
	eors	r3, r3, r2
	str	r3, [ip, #32]
	eors	r4, r4, r6
	eor	r4, r4, r10
	eors	r4, r4, r1
	vmov	r1, s3
	eors	r1, r1, r5
	str	r4, [ip, #60]
	str	r1, [ip, #44]
	vmov	r1, s1
	eors	r1, r1, r0
	vmov	r0, s2
	eors	r1, r1, r0
	str	r1, [ip, #24]
	add	ip, ip, #128
	ldr	r0, [ip, #44]
	ldr	r1, [ip, #48]
	ldr	r2, [ip, #52]
	ldr	r3, [ip, #56]
	ldr	r4, [ip, #60]
	ldr	r5, [ip, #112]
	ldr	r9, [ip, #116]
	eors	r5, r5, r1
	vmov	s0, r0
	vmov	s1, r3
	eor	r9, r9, r2
	ldr	r7, [ip, #124]
	ldr	r6, [ip, #32]
	eors	r7, r7, r4
	vmov	s2, r6
	ldr	r6, [ip, #36]
	ldr	r8, [ip, #76]
	vmov	s3, r6
	ldr	r10, [ip, #84]
	ldr	fp, [ip, #88]
	ldr	lr, [ip, #92]
	ldr	r0, [ip, #28]
	ldr	r3, [ip, #24]
	eor	lr, lr, r0
	eor	fp, fp, r3
	ldr	r0, [ip, #20]
	ldr	r3, [ip, #12]
	ldr	r4, [ip, #16]
	eor	r8, r8, r3
	eor	r10, r10, r0
	str	r7, [ip, #124]
	str	r5, [ip, #112]
	ldr	r6, [ip, #40]
	ldr	r3, [ip, #104]
	str	lr, [ip, #92]
	eors	r3, r3, r6
	str	fp, [ip, #88]
	str	r10, [ip, #84]
	str	r9, [ip, #116]
	str	r8, [ip, #76]
	str	r3, [ip, #104]
	vmov	r2, s1
	ldr	r6, [ip, #120]
	vmov	r1, s0
	eors	r6, r6, r2
	ldr	r2, [ip, #108]
	vmov	s4, lr
	eors	r2, r2, r1
	eor	r1, r10, lr
	eor	lr, r2, r10
	str	r2, [ip, #108]
	vmov	s5, lr
	eors	r2, r2, r5
	vmov	s6, r5
	ldr	lr, [ip, #4]
	ldr	r5, [ip, #8]
	vmov	s7, lr
	eor	lr, r3, fp
	eors	r1, r1, r2
	eor	r1, r1, lr
	eors	r1, r1, r4
	str	r1, [ip, #16]
	ldr	r1, [ip, #80]
	vmov	s8, lr
	eors	r1, r1, r4
	eor	r4, r9, r10
	eor	r10, r6, r10
	vmov	s9, r10
	str	r6, [ip, #120]
	str	r1, [ip, #80]
	vmov	r10, s3
	ldr	lr, [ip, #100]
	vmov	s10, r4
	eor	lr, lr, r10
	eor	r10, fp, r4
	eor	r4, r7, r6
	eor	r4, r4, r9
	vmov	s11, r6
	eor	r6, r3, r1
	eor	r6, r6, r10
	eors	r6, r6, r0
	str	r6, [ip, #20]
	ldr	r6, [ip, #72]
	str	lr, [ip, #100]
	eors	r6, r6, r5
	eor	fp, fp, r1
	eors	r4, r4, r1
	vmov	s12, lr
	eor	r0, r7, lr
	eor	lr, r8, r10
	vmov	s13, r10
	eor	r8, r8, r2
	eor	r4, r4, r8
	ldr	r10, [ip, #48]
	str	r6, [ip, #72]
	eor	r4, r4, r10
	str	r4, [ip, #48]
	vmov	r4, s4
	eor	r10, r4, r0
	eor	r10, r10, r8
	eor	r8, r6, r8
	eors	r0, r0, r3
	eor	r3, r3, r8
	eor	fp, fp, r8
	vmov	r8, s9
	vmov	s9, lr
	ldr	lr, [ip, #52]
	eor	r8, r8, r3
	eor	r8, r8, lr
	str	r8, [ip, #52]
	ldr	r8, [ip, #68]
	vmov	lr, s7
	eor	r8, r8, lr
	eor	lr, r9, r6
	eor	r9, r9, r8
	vmov	s14, lr
	eor	r10, r10, r9
	ldr	lr, [ip, #60]
	eor	r9, r0, r9
	eor	r10, r10, lr
	str	r10, [ip, #60]
	eor	r2, r2, r9
	eors	r2, r2, r5
	str	r2, [ip, #8]
	vmov	r2, s6
	eor	r5, r2, r8
	eors	r2, r2, r1
	eors	r4, r4, r2
	eor	r7, r7, r8
	str	r8, [ip, #68]
	vmov	r10, s2
	ldr	r2, [ip, #96]
	vmov	lr, s10
	eor	r2, r2, r10
	eors	r7, r7, r2
	eor	r7, r7, lr
	eors	r1, r1, r2
	str	r2, [ip, #96]
	vmov	lr, s11
	eor	r2, lr, r2
	eor	r8, r8, r2
	vmov	r10, s12
	eor	fp, fp, r8
	eor	r8, r8, r3
	vmov	r3, s3
	eor	fp, fp, r3
	eors	r7, r7, r4
	eors	r1, r1, r0
	vmov	r3, s5
	eor	lr, lr, r10
	eors	r1, r1, r3
	eor	lr, lr, r3
	vmov	r3, s0
	eors	r7, r7, r3
	ldr	r3, [ip, #24]
	str	fp, [ip, #36]
	eor	lr, lr, r3
	ldr	r3, [ip, #28]
	str	r7, [ip, #44]
	eors	r1, r1, r3
	str	r1, [ip, #28]
	ldr	r1, [ip, #0]
	ldr	r3, [ip, #64]
	eor	r8, r8, r1
	eors	r3, r3, r1
	eors	r6, r6, r3
	str	r3, [ip, #64]
	eors	r3, r3, r2
	eors	r0, r0, r3
	vmov	r1, s9
	eors	r1, r1, r0
	eors	r5, r5, r0
	str	r8, [ip, #0]
	str	lr, [ip, #24]
	eors	r1, r1, r4
	vmov	r0, s2
	eors	r1, r1, r0
	ldr	r0, [ip, #12]
	str	r1, [ip, #32]
	eors	r5, r5, r0
	vmov	r0, s14
	eor	r6, r6, r9
	str	r5, [ip, #12]
	eors	r0, r0, r3
	vmov	r1, s8
	eors	r0, r0, r1
	vmov	r1, s13
	eor	r10, r10, r3
	eor	r10, r10, r1
	ldr	r1, [ip, #40]
	eor	r10, r10, r1
	vmov	r1, s1
	eors	r0, r0, r1
	str	r0, [ip, #56]
	vmov	r0, s7
	eors	r6, r6, r0
	str	r10, [ip, #40]
	str	r6, [ip, #4]
	add	ip, ip, #128
	ldr	fp, [ip, #96]
	ldr	lr, [ip, #100]
	ldr	r4, [ip, #104]
	ldr	r6, [ip, #112]
	ldr	r3, [ip, #116]
	ldr	r7, [ip, #120]
	ldr	r0, [ip, #124]
	ldr	r1, [ip, #56]
	ldr	r2, [ip, #60]
	eors	r7, r7, r1
	vmov	s1, fp
	ldr	fp, [ip, #28]
	vmov	s0, r3
	ldr	r8, [ip, #40]
	ldr	r3, [ip, #44]
	ldr	r10, [ip, #48]
	vmov	s2, fp
	ldr	fp, [ip, #36]
	eor	r8, r4, r8
	eor	fp, fp, lr
	eor	lr, lr, r7
	eor	r10, r6, r10
	eors	r2, r2, r0
	vmov	s3, r6
	str	r2, [ip, #124]
	eor	r2, r8, r2
	ldr	r6, [ip, #16]
	ldr	r1, [ip, #20]
	eor	r0, r0, r10
	ldr	r9, [ip, #88]
	vmov	s4, lr
	eor	lr, r9, fp
	vmov	s5, lr
	ldr	r5, [ip, #72]
	str	r7, [ip, #120]
	str	fp, [ip, #100]
	str	r8, [ip, #104]
	str	r10, [ip, #112]
	eor	r0, r0, fp
	vmov	s6, r6
	ldr	lr, [ip, #12]
	vmov	s7, fp
	eor	r6, lr, fp
	ldr	lr, [ip, #4]
	eors	r6, r6, r7
	vmov	s8, lr
	vmov	s9, r6
	eor	r6, r8, r10
	ldr	lr, [ip, #8]
	ldr	fp, [ip, #0]
	eor	lr, lr, r5
	eor	r8, r1, r8
	eor	r10, r10, r2
	vmov	s10, r2
	ldr	r2, [ip, #108]
	str	lr, [ip, #72]
	eors	r2, r2, r3
	eors	r5, r5, r2
	eors	r7, r7, r2
	eors	r0, r0, r7
	vmov	s11, r0
	ldr	r0, [ip, #24]
	eor	r3, r3, r10
	eor	r0, r0, r9
	ldr	r9, [ip, #84]
	eors	r4, r4, r0
	eor	r1, r1, r9
	vmov	s13, r5
	vmov	s12, r3
	str	r2, [ip, #108]
	eors	r4, r4, r7
	str	r0, [ip, #88]
	ldr	r9, [ip, #32]
	vmov	r3, s1
	eor	r9, r9, r3
	str	r1, [ip, #84]
	ldr	r3, [ip, #52]
	vmov	r5, s0
	eors	r3, r3, r5
	eors	r5, r5, r2
	eor	r8, r8, r3
	eor	r5, r5, lr
	vmov	s14, r8
	eors	r5, r5, r1
	vmov	s0, r5
	vmov	s15, r2
	str	r9, [ip, #96]
	str	r3, [ip, #116]
	ldr	r8, [ip, #80]
	vmov	r5, s6
	eor	r8, r5, r8
	vmov	r2, s4
	eor	r2, r2, r8
	eor	r2, r2, lr
	eor	lr, lr, r9
	vmov	s4, r2
	str	r8, [ip, #80]
	eor	r9, r8, r9
	eor	r8, r8, r7
	vmov	r2, s5
	eor	r2, r2, r8
	eor	r7, fp, r7
	eor	r7, r7, lr
	eors	r7, r7, r6
	str	r7, [ip, #0]
	ldr	r7, [ip, #64]
	vmov	s5, r2
	eor	fp, fp, r7
	eor	r4, r4, fp
	eors	r6, r6, r0
	str	fp, [ip, #64]
	eor	r10, fp, r10
	vmov	fp, s13
	vmov	r7, s9
	eor	r7, r7, r10
	eor	fp, fp, r10
	eor	r10, r0, r10
	eor	r7, r7, lr
	ldr	r2, [ip, #12]
	str	r7, [ip, #12]
	ldr	r7, [ip, #76]
	eors	r4, r4, r1
	eors	r7, r7, r2
	ldr	r2, [ip, #56]
	str	r7, [ip, #76]
	eor	r2, r2, lr
	eor	r10, r3, r10
	eor	r2, r2, r10
	str	r2, [ip, #56]
	vmov	r2, s3
	eor	r8, r7, r8
	eor	r2, r2, r8
	str	r2, [ip, #48]
	vmov	r2, s7
	eors	r3, r3, r2
	eors	r4, r4, r3
	str	r4, [ip, #40]
	vmov	r4, s15
	eors	r5, r5, r4
	vmov	lr, s2
	eor	r4, lr, r4
	eors	r4, r4, r2
	vmov	r2, s10
	eors	r4, r4, r2
	eors	r4, r4, r0
	ldr	r0, [ip, #92]
	eors	r5, r5, r6
	eor	lr, lr, r0
	eor	r4, r4, r9
	str	r4, [ip, #28]
	vmov	r0, s14
	eor	r0, r0, lr
	str	r0, [ip, #20]
	vmov	r0, s11
	eor	fp, fp, r3
	str	r5, [ip, #16]
	str	lr, [ip, #92]
	eors	r2, r2, r7
	eor	r1, r1, lr
	vmov	r4, s5
	eors	r4, r4, r1
	str	r4, [ip, #24]
	vmov	r4, s1
	eors	r4, r4, r1
	eor	r4, r4, r10
	eor	r4, r4, r8
	str	r4, [ip, #32]
	vmov	r4, s0
	eors	r4, r4, r2
	str	r4, [ip, #52]
	vmov	r4, s8
	eor	r5, r4, r3
	eors	r5, r5, r2
	ldr	r2, [ip, #68]
	eor	r0, r0, lr
	eors	r2, r2, r4
	eors	r7, r7, r2
	vmov	r4, s12
	eors	r4, r4, r2
	eors	r4, r4, r3
	eors	r4, r4, r1
	eor	r4, r4, r9
	vmov	r1, s4
	eors	r1, r1, r7
	eors	r1, r1, r6
	eor	fp, fp, r7
	eors	r0, r0, r7
	str	r2, [ip, #68]
	str	r5, [ip, #4]
	str	r1, [ip, #36]
	str	r4, [ip, #44]
	str	fp, [ip, #8]
	str	r0, [ip, #60]
	add	ip, ip, #128
	ldr	r2, [ip, #108]
	ldr	r3, [ip, #112]
	ldr	r8, [ip, #36]
	ldr	r9, [ip, #40]
	ldr	r1, [ip, #104]
	ldr	fp, [ip, #48]
	ldr	lr, [ip, #52]
	ldr	r4, [ip, #56]
	ldr	r0, [ip, #60]
	eor	fp, fp, r3
	ldr	r6, [ip, #124]
	ldr	r5, [ip, #120]
	eors	r6, r6, r0
	vmov	s0, r8
	ldr	r8, [ip, #68]
	vmov	s4, r2
	eors	r5, r5, r4
	vmov	s1, r8
	ldr	r8, [ip, #72]
	ldr	r2, [ip, #88]
	vmov	s2, r8
	ldr	r8, [ip, #76]
	vmov	s5, r2
	vmov	s3, r8
	eor	r0, lr, r6
	eor	r9, r1, r9
	vmov	s10, r0
	ldr	r7, [ip, #32]
	ldr	r10, [ip, #96]
	ldr	r8, [ip, #84]
	eor	r7, r7, r10
	ldr	r2, [ip, #92]
	str	fp, [ip, #112]
	vmov	s6, fp
	ldr	fp, [ip, #16]
	str	r6, [ip, #124]
	vmov	s7, fp
	ldr	fp, [ip, #28]
	str	r7, [ip, #96]
	eor	fp, fp, r2
	eor	r10, r10, fp
	vmov	s8, r10
	eor	r10, r8, r9
	eor	r10, r10, fp
	vmov	s11, r10
	str	fp, [ip, #92]
	vmov	s9, fp
	str	r9, [ip, #104]
	eor	r2, r2, r9
	str	r5, [ip, #120]
	vmov	r4, s4
	ldr	fp, [ip, #44]
	ldr	r0, [ip, #8]
	eor	fp, fp, r4
	eor	r3, r3, fp
	vmov	r4, s2
	eors	r0, r0, r4
	eor	r2, r2, fp
	str	fp, [ip, #108]
	ldr	r4, [ip, #12]
	vmov	r8, s3
	eor	r4, r4, r8
	str	r0, [ip, #72]
	vmov	r10, s1
	vmov	s12, r3
	eor	r3, r10, r9
	vmov	r10, s6
	eor	r9, r9, r10
	eor	r8, r8, r9
	eor	r10, fp, r9
	eors	r3, r3, r4
	vmov	s3, r10
	vmov	s13, r3
	str	r4, [ip, #76]
	vmov	s14, r4
	eor	r8, r8, r5
	ldr	r10, [ip, #0]
	ldr	r3, [ip, #100]
	vmov	r4, s0
	eors	r3, r3, r4
	eors	r1, r1, r3
	str	r3, [ip, #100]
	eor	fp, r3, fp
	eors	r6, r6, r3
	ldr	r3, [ip, #80]
	vmov	r4, s7
	eors	r3, r3, r4
	eor	r4, r7, r6
	eors	r2, r2, r3
	eors	r2, r2, r4
	str	r2, [ip, #28]
	eors	r7, r7, r0
	ldr	r2, [ip, #116]
	eors	r1, r1, r5
	eor	r2, r2, lr
	vmov	lr, s12
	eor	r9, r9, r7
	vmov	s12, r9
	ldr	r9, [ip, #64]
	str	r3, [ip, #80]
	eor	r9, r10, r9
	eor	r8, r8, r9
	str	r9, [ip, #64]
	eor	r9, r2, r9
	eor	r8, r8, r4
	str	r8, [ip, #12]
	eor	r10, r10, r5
	eor	r10, r10, r7
	str	r2, [ip, #116]
	eor	lr, lr, r2
	eors	r2, r2, r3
	vmov	r8, s11
	eor	r1, r1, r9
	vmov	s11, r1
	eor	r8, r8, r2
	ldr	r1, [ip, #20]
	str	r8, [ip, #20]
	ldr	r8, [ip, #84]
	eor	r6, r6, r9
	eor	r1, r1, r8
	vmov	r8, s4
	eor	r8, r8, r1
	eor	r8, r8, r4
	eor	r8, r8, r2
	vmov	r2, s10
	vmov	s4, lr
	str	r1, [ip, #84]
	vmov	r4, s14
	eors	r2, r2, r1
	eors	r2, r2, r4
	eors	r2, r2, r0
	vmov	r0, s13
	ldr	r7, [ip, #60]
	eors	r0, r0, r6
	ldr	lr, [ip, #4]
	str	r0, [ip, #4]
	ldr	r0, [ip, #56]
	eors	r3, r3, r5
	eor	r0, r0, r9
	vmov	r9, s2
	eor	r9, r9, r6
	vmov	s2, r9
	vmov	r9, s1
	eor	lr, lr, r9
	vmov	r9, s3
	eor	r2, r2, r9
	str	r2, [ip, #52]
	vmov	r2, s9
	str	lr, [ip, #68]
	eor	r2, lr, r2
	vmov	s1, lr
	vmov	lr, s6
	eor	lr, lr, r2
	eor	r8, r8, lr
	eors	r7, r7, r4
	vmov	r2, s5
	eor	r5, r2, r1
	eors	r5, r5, r3
	eors	r3, r3, r4
	eor	r7, r7, lr
	ldr	r4, [ip, #24]
	eor	r7, r7, fp
	eors	r4, r4, r2
	eor	r5, r5, fp
	str	r5, [ip, #24]
	vmov	r5, s8
	eors	r5, r5, r3
	eors	r5, r5, r6
	vmov	r6, s4
	eors	r6, r6, r3
	vmov	r2, s12
	eors	r2, r2, r4
	eors	r0, r0, r2
	str	r0, [ip, #56]
	str	r8, [ip, #44]
	str	r4, [ip, #88]
	eors	r1, r1, r4
	vmov	r4, s11
	eors	r4, r4, r1
	str	r4, [ip, #40]
	eor	r1, r9, r1
	vmov	r0, s1
	eors	r5, r5, r1
	eor	r9, r0, r9
	eor	r10, r10, r9
	vmov	r4, s2
	eor	r4, r4, r9
	str	r4, [ip, #8]
	vmov	r4, s0
	eors	r4, r4, r0
	eors	r4, r4, r3
	vmov	r0, s7
	eors	r0, r0, r1
	eors	r4, r4, r2
	str	r7, [ip, #60]
	str	r6, [ip, #48]
	str	r10, [ip, #0]
	str	r5, [ip, #32]
	str	r4, [ip, #36]
	str	r0, [ip, #16]
	add	ip, ip, #128
	ldr	fp, [ip, #48]
	ldr	r1, [ip, #84]
	vmov	s0, fp
	ldr	r3, [ip, #92]
	ldr	r4, [ip, #96]
	ldr	r5, [ip, #100]
	ldr	r6, [ip, #104]
	ldr	r7, [ip, #108]
	ldr	lr, [ip, #32]
	ldr	r10, [ip, #36]
	ldr	r8, [ip, #40]
	ldr	r9, [ip, #44]
	eor	r6, r6, r8
	eor	r7, r7, r9
	eor	r4, r4, lr
	eor	r5, r5, r10
	ldr	fp, [ip, #28]
	ldr	lr, [ip, #20]
	ldr	r8, [ip, #24]
	eor	r3, r3, fp
	eor	r1, r1, lr
	str	r6, [ip, #104]
	ldr	r0, [ip, #68]
	str	r4, [ip, #96]
	ldr	r2, [ip, #76]
	ldr	r9, [ip, #12]
	ldr	r10, [ip, #16]
	eor	r2, r2, r9
	eor	r9, r2, r4
	vmov	s1, r9
	ldr	r9, [ip, #4]
	str	r5, [ip, #100]
	eor	r0, r0, r9
	str	r7, [ip, #108]
	vmov	s2, r7
	str	r2, [ip, #76]
	str	r1, [ip, #84]
	str	r3, [ip, #92]
	ldr	r7, [ip, #8]
	ldr	lr, [ip, #60]
	eor	fp, r6, r3
	vmov	s3, r3
	ldr	r3, [ip, #56]
	ldr	r9, [ip, #52]
	vmov	s4, r3
	str	r0, [ip, #68]
	vmov	s5, r1
	eor	r3, r1, fp
	ldr	r1, [ip, #88]
	vmov	s7, r6
	eor	r1, r1, r8
	eors	r4, r4, r1
	eor	r8, r5, r4
	vmov	s6, r8
	eor	r8, r1, r6
	ldr	r6, [ip, #80]
	str	r1, [ip, #88]
	eor	r6, r6, r10
	eor	r10, r0, r8
	vmov	s9, r10
	ldr	r10, [ip, #124]
	vmov	s8, r8
	eor	r10, r10, lr
	ldr	r8, [ip, #0]
	str	r6, [ip, #80]
	vmov	s10, r8
	eor	r8, r0, fp
	vmov	s11, r8
	vmov	s12, r0
	vmov	r8, s2
	eor	r0, r8, r10
	ldr	r8, [ip, #72]
	eor	lr, r2, r5
	eor	r8, r8, r7
	ldr	r7, [ip, #116]
	str	r10, [ip, #124]
	eor	r7, r7, r9
	vmov	r9, s1
	eor	r9, r9, r7
	eor	r9, r9, r6
	eors	r1, r1, r7
	str	r7, [ip, #116]
	eor	r1, r1, fp
	eor	r7, r7, lr
	vmov	s1, r1
	vmov	r1, s0
	eor	r9, r9, r0
	eor	r9, r9, r1
	str	r9, [ip, #48]
	ldr	r9, [ip, #112]
	eor	lr, lr, r4
	eor	r9, r9, r1
	eor	lr, lr, r3
	eor	lr, lr, r0
	ldr	r0, [ip, #28]
	vmov	s0, r3
	eor	lr, lr, r0
	vmov	r0, s5
	str	lr, [ip, #28]
	eor	r1, r0, r9
	str	r9, [ip, #112]
	eor	r9, r9, r4
	str	r8, [ip, #72]
	eor	fp, fp, r1
	eor	r2, r2, r9
	eor	lr, r8, r6
	vmov	r3, s3
	eor	lr, lr, r3
	eor	lr, lr, r5
	vmov	s3, lr
	eors	r4, r4, r1
	eors	r3, r3, r7
	ldr	r5, [ip, #64]
	vmov	lr, s10
	eor	r5, r5, lr
	eors	r0, r0, r5
	eor	r0, r0, r10
	eors	r4, r4, r3
	eor	r10, r10, r8
	vmov	lr, s7
	eor	lr, lr, r10
	eor	lr, lr, r1
	vmov	r1, s6
	eor	r1, r1, r10
	eor	lr, lr, r7
	vmov	s5, lr
	eor	r10, r5, r10
	str	r5, [ip, #64]
	eors	r5, r5, r6
	vmov	s6, r0
	eor	r1, r1, fp
	vmov	r0, s2
	eor	r7, r7, r10
	vmov	lr, s9
	eor	fp, r0, fp
	eors	r4, r4, r5
	eor	r5, fp, r5
	eor	lr, lr, r7
	eor	fp, fp, r7
	ldr	r7, [ip, #16]
	eors	r5, r5, r7
	str	r5, [ip, #16]
	ldr	r5, [ip, #4]
	ldr	r7, [ip, #20]
	eor	lr, lr, r5
	ldr	r5, [ip, #8]
	str	lr, [ip, #4]
	eor	fp, fp, r5
	ldr	r5, [ip, #32]
	str	fp, [ip, #8]
	eors	r4, r4, r5
	str	r4, [ip, #32]
	vmov	r4, s12
	eors	r6, r6, r4
	vmov	r5, s1
	eor	r8, r8, r6
	eors	r5, r5, r6
	eors	r5, r5, r7
	str	r5, [ip, #20]
	ldr	r5, [ip, #36]
	eor	r8, r8, r2
	eor	r8, r8, r5
	vmov	r7, s4
	ldr	r5, [ip, #120]
	str	r8, [ip, #36]
	eors	r5, r5, r7
	eors	r4, r4, r5
	eors	r6, r6, r5
	eors	r4, r4, r3
	ldr	r3, [ip, #60]
	str	r5, [ip, #120]
	eors	r4, r4, r3
	eors	r0, r0, r5
	eor	r5, r5, r9
	eor	r5, r5, r10
	str	r4, [ip, #60]
	vmov	r3, s11
	eors	r3, r3, r0
	vmov	r4, s6
	eors	r3, r3, r2
	vmov	r2, s0
	eors	r5, r5, r7
	eors	r2, r2, r6
	eors	r1, r1, r6
	eors	r4, r4, r0
	vmov	r6, s8
	eors	r4, r4, r6
	ldr	r6, [ip, #44]
	str	r5, [ip, #56]
	eors	r2, r2, r6
	str	r2, [ip, #44]
	vmov	r2, s10
	eors	r3, r3, r2
	str	r3, [ip, #0]
	vmov	r2, s3
	vmov	r3, s5
	eors	r2, r2, r0
	eors	r3, r3, r0
	ldr	r0, [ip, #52]
	eors	r3, r3, r0
	ldr	r0, [ip, #24]
	str	r3, [ip, #52]
	eors	r2, r2, r0
	ldr	r0, [ip, #12]
	str	r2, [ip, #24]
	eors	r1, r1, r0
	ldr	r0, [ip, #40]
	str	r1, [ip, #12]
	eors	r4, r4, r0
	str	r4, [ip, #40]
	add	ip, ip, #128
	ldr	r2, [ip, #20]
	ldr	r3, [ip, #24]
	ldr	r4, [ip, #28]
	ldr	r5, [ip, #32]
	ldr	r6, [ip, #36]
	ldr	r7, [ip, #40]
	ldr	r8, [ip, #44]
	ldr	r9, [ip, #48]
	ldr	r10, [ip, #52]
	ldr	fp, [ip, #56]
	ldr	lr, [ip, #60]
	vmov	s3, r3
	vmov	s1, r10
	vmov	s2, lr
	vmov	s0, r7
	ldr	r10, [ip, #92]
	vmov	s5, r5
	eor	r10, r10, r4
	vmov	s4, r8
	vmov	s6, r2
	ldr	r5, [ip, #100]
	ldr	r2, [ip, #112]
	ldr	r8, [ip, #120]
	eor	r2, r2, r9
	eor	r8, r8, fp
	eors	r5, r5, r6
	ldr	r1, [ip, #16]
	ldr	r7, [ip, #80]
	ldr	r0, [ip, #12]
	eors	r7, r7, r1
	ldr	r3, [ip, #76]
	str	r8, [ip, #120]
	eors	r3, r3, r0
	eor	r6, r3, r7
	vmov	s11, r6
	str	r5, [ip, #100]
	str	r3, [ip, #76]
	ldr	r0, [ip, #4]
	ldr	lr, [ip, #8]
	ldr	r4, [ip, #72]
	str	r7, [ip, #80]
	eor	r4, r4, lr
	eor	r1, r5, r4
	eors	r5, r5, r3
	vmov	s8, r1
	str	r4, [ip, #72]
	eor	lr, r2, r4
	eors	r4, r4, r5
	vmov	s7, r5
	vmov	s9, r4
	str	r2, [ip, #112]
	str	r10, [ip, #92]
	ldr	r5, [ip, #84]
	vmov	r1, s6
	eors	r5, r5, r1
	ldr	r1, [ip, #0]
	ldr	r4, [ip, #96]
	vmov	r9, s5
	eor	r4, r4, r9
	ldr	r9, [ip, #68]
	str	r5, [ip, #84]
	eor	r9, r9, r0
	str	r4, [ip, #96]
	str	r9, [ip, #68]
	vmov	s10, r5
	eor	r0, r5, r10
	eor	fp, r2, r10
	eor	r10, r9, r10
	eor	r9, r7, r9
	vmov	s12, r10
	ldr	r10, [ip, #64]
	vmov	s13, r7
	eor	r10, r10, r1
	vmov	r6, s4
	ldr	r5, [ip, #108]
	eor	r2, r2, r9
	eors	r5, r5, r6
	str	r5, [ip, #108]
	ldr	r1, [ip, #88]
	vmov	r7, s3
	eors	r1, r1, r7
	eor	r7, r1, r4
	eor	lr, lr, r7
	eor	r7, fp, r7
	eors	r3, r3, r7
	eor	r7, r8, r7
	str	r10, [ip, #64]
	eors	r4, r4, r5
	eor	fp, r5, fp
	eor	r5, r5, r8
	eor	r8, r10, r8
	eors	r0, r0, r5
	eor	r0, r0, r9
	eors	r0, r0, r6
	str	r0, [ip, #44]
	eor	r7, r7, r9
	vmov	r9, s11
	str	r1, [ip, #88]
	ldr	r0, [ip, #56]
	eor	lr, lr, r8
	eor	lr, lr, r0
	str	lr, [ip, #56]
	vmov	s4, r8
	vmov	r6, s2
	ldr	r0, [ip, #124]
	ldr	lr, [ip, #48]
	eors	r0, r0, r6
	eor	r9, r9, r0
	eor	r9, r9, r4
	eor	r9, r9, lr
	str	r9, [ip, #48]
	vmov	r9, s9
	eor	lr, r1, r9
	vmov	r9, s3
	vmov	s11, r1
	str	r0, [ip, #124]
	eor	r2, r2, lr
	ldr	r8, [ip, #36]
	vmov	r1, s8
	eor	r2, r2, r8
	str	r2, [ip, #36]
	vmov	r2, s13
	eor	r8, r2, r5
	eor	r8, r8, r1
	eor	r8, r8, r9
	vmov	s3, r5
	str	r8, [ip, #24]
	vmov	r9, s1
	ldr	r8, [ip, #116]
	eor	r2, r10, r2
	eor	r8, r8, r9
	eor	r10, r10, r8
	str	r8, [ip, #116]
	vmov	r1, s12
	eor	r9, r8, r0
	vmov	r5, s7
	eor	r9, r9, r5
	eor	r9, r9, r1
	eor	r9, r9, r6
	vmov	r6, s10
	str	r9, [ip, #60]
	eor	r9, r6, r8
	eor	r1, r9, r2
	vmov	s2, r9
	eors	r1, r1, r3
	vmov	r9, s5
	eor	r1, r1, r9
	str	r1, [ip, #32]
	ldr	r1, [ip, #104]
	vmov	r9, s0
	eor	r1, r1, r9
	eors	r0, r0, r1
	eors	r6, r6, r0
	eor	r8, r8, r0
	eors	r5, r5, r6
	eors	r2, r2, r1
	str	r1, [ip, #104]
	eor	r8, r8, lr
	ldr	r0, [ip, #4]
	eor	r2, r2, fp
	eor	r8, r8, r0
	ldr	r0, [ip, #16]
	str	r8, [ip, #4]
	eors	r2, r2, r0
	str	r2, [ip, #16]
	ldr	r0, [ip, #28]
	eors	r4, r4, r5
	eors	r4, r4, r0
	str	r4, [ip, #28]
	eors	r7, r7, r5
	ldr	r0, [ip, #12]
	eor	r10, r10, r6
	eors	r7, r7, r0
	vmov	r0, s8
	eor	r10, r10, r0
	str	r7, [ip, #12]
	ldr	r0, [ip, #8]
	eor	r10, r10, fp
	eor	r10, r10, r0
	vmov	r0, s3
	eor	r2, r1, r0
	eors	r2, r2, r3
	str	r10, [ip, #8]
	vmov	r3, s9
	eors	r0, r0, r6
	eors	r0, r0, r3
	vmov	r3, s11
	vmov	r4, s4
	eors	r6, r6, r3
	eors	r1, r1, r3
	vmov	r3, s2
	eors	r6, r6, r4
	eors	r1, r1, r3
	vmov	r3, s12
	eors	r1, r1, r3
	ldr	r3, [ip, #0]
	eor	r6, r6, r9
	eors	r2, r2, r3
	str	r2, [ip, #0]
	vmov	r2, s1
	eors	r0, r0, r2
	str	r0, [ip, #52]
	vmov	r0, s6
	eors	r1, r1, r0
	str	r6, [ip, #40]
	str	r1, [ip, #20]
	add	ip, ip, #128
	ldr	r9, [ip, #80]
	ldr	lr, [ip, #76]
	vmov	s0, r9
	ldr	r3, [ip, #40]
	ldr	r5, [ip, #48]
	ldr	r6, [ip, #52]
	ldr	r7, [ip, #56]
	ldr	r8, [ip, #60]
	ldr	r1, [ip, #120]
	vmov	s2, lr
	eors	r1, r1, r7
	vmov	s1, r3
	vmov	s3, r5
	ldr	r4, [ip, #96]
	ldr	lr, [ip, #100]
	vmov	s5, r4
	ldr	r4, [ip, #124]
	ldr	r7, [ip, #20]
	ldr	r9, [ip, #84]
	ldr	fp, [ip, #88]
	ldr	r3, [ip, #92]
	eor	r9, r9, r7
	ldr	r5, [ip, #108]
	ldr	r7, [ip, #8]
	str	r9, [ip, #84]
	ldr	r0, [ip, #28]
	eor	r8, r8, r4
	ldr	r2, [ip, #36]
	vmov	s4, r5
	ldr	r5, [ip, #116]
	eor	lr, r2, lr
	str	r8, [ip, #124]
	str	r1, [ip, #120]
	vmov	s6, r1
	vmov	s7, fp
	eor	r4, r4, lr
	eors	r6, r6, r5
	eors	r3, r3, r0
	ldr	r10, [ip, #68]
	vmov	s8, r6
	vmov	s10, r8
	ldr	r8, [ip, #32]
	ldr	r1, [ip, #24]
	str	lr, [ip, #100]
	str	r3, [ip, #92]
	str	r6, [ip, #116]
	vmov	r6, s7
	eor	r1, r1, fp
	str	r1, [ip, #88]
	eor	fp, r10, r1
	vmov	s9, fp
	vmov	r10, s3
	vmov	fp, s5
	eor	r8, fp, r8
	eor	fp, fp, lr
	str	r8, [ip, #96]
	eor	fp, fp, r1
	eor	r1, r1, r8
	eor	r8, r10, r8
	eor	fp, fp, r3
	vmov	s11, fp
	vmov	s5, r8
	ldr	fp, [ip, #12]
	vmov	r8, s2
	eor	fp, r8, fp
	vmov	r8, s4
	eor	r4, r4, fp
	vmov	s12, r4
	ldr	r4, [ip, #44]
	str	fp, [ip, #76]
	eor	r4, r8, r4
	eor	fp, r4, fp
	eors	r6, r6, r4
	vmov	s7, fp
	eor	r8, r8, r9
	eor	r6, r6, lr
	vmov	s4, r8
	ldr	r8, [ip, #112]
	str	r4, [ip, #108]
	eor	r8, r8, r10
	str	r8, [ip, #112]
	eor	r10, r8, r9
	vmov	s3, r10
	eor	r0, fp, r10
	vmov	r10, s1
	vmov	s13, r0
	eor	fp, r10, r4
	eor	fp, fp, r9
	eor	r2, r2, r8
	vmov	r9, s6
	eor	fp, fp, r9
	eor	r9, r3, r9
	eors	r3, r3, r7
	vmov	s6, r3
	ldr	r3, [ip, #104]
	eor	fp, fp, r1
	eor	r10, r10, r3
	eor	r4, r10, r4
	ldr	r3, [ip, #72]
	eor	lr, r10, lr
	eors	r7, r7, r3
	eors	r6, r6, r7
	ldr	r3, [ip, #28]
	str	r7, [ip, #72]
	eor	r5, r5, lr
	eor	r6, r6, r9
	str	r6, [ip, #24]
	eors	r5, r5, r7
	eors	r5, r5, r0
	ldr	r0, [ip, #68]
	eors	r7, r7, r1
	str	r10, [ip, #104]
	ldr	r6, [ip, #56]
	str	r5, [ip, #52]
	vmov	r5, s7
	eors	r3, r3, r5
	vmov	s1, r7
	eors	r6, r6, r7
	ldr	r7, [ip, #4]
	eors	r3, r3, r1
	eors	r7, r7, r0
	str	r7, [ip, #68]
	eor	r10, r10, r7
	vmov	r0, s12
	eor	r7, r7, r9
	vmov	s12, r10
	eors	r0, r0, r7
	str	r0, [ip, #60]
	vmov	r0, s10
	eor	r10, r0, lr
	eor	r3, r3, r10
	str	r3, [ip, #28]
	ldr	r3, [ip, #0]
	eor	r8, r3, r8
	eor	r8, r8, r1
	eor	r8, r8, r7
	ldr	r1, [ip, #64]
	eor	r8, r8, r4
	eors	r3, r3, r1
	str	r3, [ip, #64]
	eors	r0, r0, r3
	eors	r6, r6, r0
	str	r6, [ip, #56]
	vmov	r1, s9
	eors	r1, r1, r3
	str	r8, [ip, #0]
	eor	fp, fp, r0
	vmov	r0, s11
	str	fp, [ip, #40]
	vmov	r6, s0
	vmov	r8, s3
	eor	r3, r3, r8
	eors	r0, r0, r3
	eors	r3, r3, r6
	eors	r3, r3, r4
	ldr	r4, [ip, #16]
	str	r3, [ip, #16]
	vmov	r3, s2
	eors	r4, r4, r6
	eors	r5, r5, r4
	eors	r2, r2, r5
	str	r4, [ip, #80]
	vmov	r6, s4
	eors	r6, r6, r4
	eors	r3, r3, r4
	eor	r6, r6, lr
	eor	r3, r3, r8
	eors	r6, r6, r7
	str	r6, [ip, #44]
	ldr	r6, [ip, #20]
	eor	r3, r3, r9
	eors	r6, r6, r4
	vmov	r4, s8
	eors	r6, r6, r4
	eors	r5, r5, r4
	eors	r0, r0, r5
	eor	r3, r3, r10
	str	r0, [ip, #32]
	vmov	r0, s5
	eor	r10, r4, r10
	eor	r1, r1, r10
	eors	r0, r0, r5
	str	r1, [ip, #4]
	vmov	r1, s6
	str	r0, [ip, #48]
	vmov	r4, s13
	vmov	r0, s12
	eor	r1, r1, r10
	eors	r1, r1, r4
	eors	r6, r6, r0
	str	r1, [ip, #8]
	vmov	r1, s1
	str	r6, [ip, #20]
	eors	r3, r3, r1
	eors	r2, r2, r1
	eors	r2, r2, r0
	str	r3, [ip, #12]
	str	r2, [ip, #36]
	add	ip, ip, #128
	ldr	r0, [ip, #52]
	ldr	r1, [ip, #56]
	ldr	r2, [ip, #60]
	ldr	r7, [ip, #80]
	ldr	r8, [ip, #84]
	ldr	r9, [ip, #88]
	ldr	r10, [ip, #92]
	ldr	fp, [ip, #96]
	ldr	lr, [ip, #100]
	ldr	r3, [ip, #104]
	vmov	s0, r2
	ldr	r4, [ip, #36]
	vmov	s1, r10
	vmov	s2, r0
	ldr	r0, [ip, #120]
	vmov	s3, fp
	eors	r0, r0, r1
	ldr	r1, [ip, #40]
	ldr	r10, [ip, #44]
	ldr	fp, [ip, #48]
	eors	r3, r3, r1
	ldr	r2, [ip, #108]
	vmov	s4, fp
	eor	r2, r2, r10
	ldr	fp, [ip, #16]
	ldr	r1, [ip, #20]
	ldr	r5, [ip, #24]
	eor	fp, fp, r7
	eor	r1, r8, r1
	eor	r5, r5, r9
	eor	r4, lr, r4
	eor	r10, r9, r2
	eor	r10, r10, r4
	vmov	s6, r7
	vmov	s9, lr
	eor	r8, r8, r3
	vmov	s10, r8
	ldr	r6, [ip, #76]
	str	r0, [ip, #120]
	str	r3, [ip, #104]
	str	fp, [ip, #80]
	vmov	s5, fp
	ldr	fp, [ip, #12]
	str	r2, [ip, #108]
	eor	r6, fp, r6
	eor	r7, r2, r3
	vmov	s7, r2
	ldr	r2, [ip, #0]
	str	r4, [ip, #100]
	vmov	s8, r2
	eor	r10, r10, r0
	ldr	r2, [ip, #4]
	ldr	lr, [ip, #8]
	ldr	r8, [ip, #72]
	eor	fp, fp, r3
	eor	r8, lr, r8
	eor	r10, r10, r8
	eors	r3, r3, r2
	eors	r3, r3, r4
	str	r1, [ip, #84]
	str	r6, [ip, #76]
	str	r8, [ip, #72]
	str	r10, [ip, #24]
	vmov	r9, s3
	eor	r10, r9, r1
	ldr	r9, [ip, #40]
	str	r5, [ip, #88]
	eor	r9, r9, r1
	eor	lr, r4, r1
	eor	r9, r9, r0
	eor	r1, r4, r6
	vmov	s11, r9
	eors	r3, r3, r5
	vmov	r4, s4
	ldr	r9, [ip, #112]
	vmov	s12, r5
	eor	r9, r4, r9
	vmov	r4, s6
	eor	r4, r4, r9
	vmov	s6, r3
	ldr	r3, [ip, #68]
	str	r9, [ip, #112]
	eors	r3, r3, r2
	vmov	r2, s9
	eors	r4, r4, r7
	vmov	s9, r4
	vmov	r4, s10
	eors	r2, r2, r3
	vmov	s10, fp
	vmov	fp, s5
	eor	r5, fp, lr
	vmov	s5, r9
	str	r3, [ip, #68]
	eors	r4, r4, r3
	eor	r2, r2, r8
	eor	fp, r6, fp
	vmov	r9, s7
	eor	r9, r9, fp
	eor	r2, r2, fp
	vmov	fp, s2
	eor	r6, fp, r6
	eor	lr, r7, lr
	eor	r6, r6, r8
	eor	r6, r6, lr
	str	r6, [ip, #52]
	ldr	r6, [ip, #116]
	vmov	s2, r9
	eor	fp, fp, r6
	eor	r4, r4, fp
	str	r4, [ip, #20]
	vmov	r4, s1
	ldr	r6, [ip, #28]
	vmov	s1, r8
	eors	r6, r6, r4
	vmov	r8, s0
	eors	r4, r4, r7
	eors	r0, r0, r6
	vmov	s7, r4
	eor	r9, r8, r6
	ldr	r4, [ip, #44]
	eor	r9, r9, r3
	eor	r9, r9, r1
	eors	r4, r4, r3
	eors	r5, r5, r0
	str	r9, [ip, #60]
	eors	r4, r4, r5
	str	r4, [ip, #44]
	ldr	r3, [ip, #124]
	str	r6, [ip, #92]
	eor	r8, r8, r3
	str	fp, [ip, #116]
	eor	r10, r10, r6
	ldr	r3, [ip, #32]
	vmov	r4, s3
	eors	r3, r3, r4
	str	r3, [ip, #96]
	str	r8, [ip, #124]
	ldr	r4, [ip, #8]
	vmov	r9, s5
	eor	r4, r4, r9
	eors	r4, r4, r6
	eor	r4, r4, lr
	vmov	r6, s12
	eor	r9, r6, r9
	eor	r7, r7, r9
	eors	r2, r2, r7
	str	r2, [ip, #36]
	vmov	r2, s10
	vmov	lr, s8
	vmov	s0, r1
	eor	r1, lr, r3
	eors	r1, r1, r0
	eors	r1, r1, r7
	ldr	r0, [ip, #64]
	str	r1, [ip, #0]
	eor	lr, lr, r0
	vmov	r0, s9
	eor	r10, r10, lr
	eor	r10, r10, fp
	eor	fp, r8, fp
	eor	r0, r0, lr
	str	r0, [ip, #16]
	eor	r4, r4, fp
	vmov	r0, s6
	eor	r0, r0, fp
	str	r0, [ip, #4]
	eor	r2, r2, r9
	eor	r8, r3, r8
	eor	r2, r2, r8
	vmov	r0, s11
	eors	r2, r2, r5
	str	r2, [ip, #12]
	vmov	r1, s7
	str	lr, [ip, #64]
	eor	r6, r6, lr
	eor	r0, r0, r8
	eors	r0, r0, r6
	str	r0, [ip, #40]
	vmov	r0, s4
	str	r4, [ip, #8]
	eor	r10, r10, r9
	eor	r1, r1, r8
	vmov	r2, s0
	eors	r1, r1, r2
	str	r1, [ip, #28]
	vmov	r1, s2
	eor	r10, r10, r1
	eors	r0, r0, r3
	eors	r0, r0, r1
	str	r0, [ip, #48]
	ldr	r0, [ip, #56]
	str	r10, [ip, #32]
	vmov	r1, s1
	eors	r0, r0, r3
	eors	r0, r0, r1
	eors	r0, r0, r6
	str	r0, [ip, #56]
	add	ip, ip, #128
	ldr	r9, [ip, #52]
	ldr	r3, [ip, #72]
	ldr	r6, [ip, #76]
	ldr	r10, [ip, #80]
	ldr	r0, [ip, #16]
	vmov	s0, r3
	ldr	r3, [ip, #84]
	ldr	r4, [ip, #92]
	vmov	s4, r3
	vmov	s1, r4
	ldr	r4, [ip, #96]
	ldr	lr, [ip, #100]
	ldr	r5, [ip, #36]
	vmov	s2, r4
	ldr	r4, [ip, #104]
	vmov	s5, r9
	vmov	s3, r4
	ldr	r9, [ip, #120]
	eor	r0, r10, r0
	vmov	s6, r9
	eor	r5, r5, lr
	ldr	r8, [ip, #48]
	ldr	r1, [ip, #112]
	ldr	r3, [ip, #116]
	eor	r1, r8, r1
	ldr	r2, [ip, #24]
	ldr	fp, [ip, #60]
	ldr	r7, [ip, #44]
	ldr	r4, [ip, #108]
	str	r0, [ip, #80]
	eors	r4, r4, r7
	eor	r7, r2, r0
	eor	r10, r10, r4
	vmov	s7, r10
	eor	r10, fp, r1
	vmov	s8, r7
	ldr	fp, [ip, #12]
	vmov	s11, r10
	eor	r6, fp, r6
	eor	lr, lr, r6
	vmov	fp, s5
	eor	r3, r3, fp
	str	r4, [ip, #108]
	str	r5, [ip, #100]
	str	r1, [ip, #112]
	ldr	r7, [ip, #8]
	str	r6, [ip, #76]
	eor	lr, lr, r0
	str	r3, [ip, #116]
	vmov	r9, s4
	ldr	r8, [ip, #20]
	ldr	r10, [ip, #64]
	eor	r8, r9, r8
	vmov	r9, s2
	eor	fp, r9, r8
	str	r8, [ip, #84]
	eor	r8, r5, r8
	eor	fp, fp, r0
	vmov	s9, fp
	ldr	fp, [ip, #0]
	vmov	s10, r8
	eor	r10, fp, r10
	ldr	r8, [ip, #4]
	vmov	s12, r10
	str	r10, [ip, #64]
	ldr	r10, [ip, #32]
	vmov	s2, lr
	eor	r10, r10, r9
	vmov	r9, s0
	eor	r7, r7, r9
	eor	r9, r9, r1
	vmov	s0, r9
	vmov	r9, s1
	eor	lr, r9, r5
	eors	r5, r5, r6
	vmov	s13, r5
	ldr	r5, [ip, #88]
	str	r10, [ip, #96]
	eors	r2, r2, r5
	eor	r0, r0, r10
	str	r7, [ip, #72]
	eors	r6, r6, r4
	ldr	r5, [ip, #56]
	vmov	r9, s6
	eor	r5, r5, r9
	eor	r9, r9, r2
	eor	r9, r9, r1
	eor	r9, r9, r7
	eor	r9, r9, r10
	eor	fp, fp, r10
	eor	r9, r9, r3
	vmov	s6, r9
	str	r2, [ip, #88]
	str	r5, [ip, #120]
	vmov	r10, s3
	ldr	r9, [ip, #40]
	eor	r9, r10, r9
	eor	r10, r10, r2
	eor	r2, r9, r2
	eor	lr, lr, r2
	eor	r10, r10, r4
	eor	r10, r10, r5
	vmov	s3, r10
	ldr	r10, [ip, #68]
	eors	r1, r1, r2
	eor	r10, r8, r10
	vmov	s14, r2
	vmov	r2, s2
	vmov	r8, s11
	eor	r2, r2, r10
	vmov	s2, r2
	vmov	r2, s5
	vmov	s5, fp
	str	r9, [ip, #104]
	eor	lr, lr, r0
	str	r10, [ip, #68]
	eor	r8, r8, r10
	eor	r10, r9, r10
	eor	r2, r2, r9
	vmov	r9, s0
	eor	r9, r9, r10
	vmov	s0, r9
	ldr	r9, [ip, #48]
	ldr	fp, [ip, #124]
	eor	r9, r9, r5
	eor	r9, r9, r6
	eor	r9, r9, r0
	str	r9, [ip, #48]
	ldr	r9, [ip, #60]
	eor	r9, r9, fp
	eor	fp, r9, r6
	str	r9, [ip, #124]
	eor	lr, lr, fp
	eor	r2, r2, fp
	ldr	fp, [ip, #28]
	str	lr, [ip, #28]
	vmov	lr, s1
	eor	lr, lr, fp
	eor	r5, lr, r5
	str	lr, [ip, #92]
	eor	lr, lr, r3
	vmov	fp, s4
	eor	fp, fp, lr
	eor	fp, fp, r10
	str	fp, [ip, #20]
	eor	r8, r8, r5
	eors	r0, r0, r5
	eors	r4, r4, r5
	vmov	r5, s13
	eor	r8, r8, r5
	str	r8, [ip, #60]
	vmov	r8, s8
	eor	r6, r6, lr
	vmov	fp, s10
	eor	lr, r7, fp
	eor	r8, r8, r4
	eor	r8, r8, lr
	str	r8, [ip, #24]
	eor	r2, r2, lr
	str	r2, [ip, #52]
	eors	r7, r7, r1
	vmov	r2, s12
	eors	r1, r1, r2
	vmov	r8, s5
	eor	r8, r8, r7
	eor	r8, r8, r4
	vmov	r4, s2
	eors	r4, r4, r7
	str	r4, [ip, #36]
	vmov	r4, s7
	eors	r4, r4, r1
	str	r4, [ip, #16]
	vmov	r4, s9
	eors	r4, r4, r1
	eors	r4, r4, r6
	str	r4, [ip, #32]
	ldr	r1, [ip, #12]
	ldr	r4, [ip, #4]
	eors	r1, r1, r7
	str	r8, [ip, #0]
	eor	r2, r9, r2
	eor	r4, r4, r9
	vmov	r7, s14
	eors	r4, r4, r7
	eors	r4, r4, r3
	eors	r4, r4, r5
	vmov	r3, s6
	eors	r3, r3, r2
	eor	r2, fp, r2
	str	r3, [ip, #56]
	vmov	r3, s3
	eors	r3, r3, r2
	str	r3, [ip, #40]
	ldr	r3, [ip, #44]
	eors	r1, r1, r2
	eor	r3, r3, fp
	eor	r3, r3, r10
	eors	r3, r3, r0
	eors	r1, r1, r0
	str	r3, [ip, #44]
	vmov	r3, s0
	eors	r3, r3, r2
	eors	r3, r3, r6
	str	r4, [ip, #4]
	str	r3, [ip, #8]
	str	r1, [ip, #12]
	add	ip, ip, #128
	ldr	r9, [ip, #48]
	ldr	r0, [ip, #52]
	ldr	r1, [ip, #56]
	ldr	r2, [ip, #60]
	vmov	s5, r9
	vmov	s0, r0
	ldr	r9, [ip, #20]
	ldr	r4, [ip, #24]
	ldr	r3, [ip, #28]
	ldr	lr, [ip, #32]
	ldr	r0, [ip, #36]
	ldr	fp, [ip, #96]
	vmov	s3, r4
	ldr	r8, [ip, #108]
	vmov	s1, r0
	eor	fp, fp, lr
	ldr	r7, [ip, #80]
	vmov	s6, r9
	ldr	r6, [ip, #76]
	ldr	r0, [ip, #40]
	ldr	r10, [ip, #92]
	vmov	s2, r0
	ldr	r0, [ip, #44]
	ldr	r4, [ip, #120]
	ldr	r5, [ip, #124]
	eor	r8, r8, r0
	eor	r10, r10, r3
	str	r10, [ip, #92]
	ldr	r9, [ip, #8]
	eors	r4, r4, r1
	str	r8, [ip, #108]
	str	r4, [ip, #120]
	eors	r5, r5, r2
	vmov	s9, r8
	ldr	r0, [ip, #112]
	vmov	s4, r4
	ldr	r1, [ip, #12]
	ldr	r4, [ip, #16]
	vmov	r2, s5
	eors	r6, r6, r1
	eors	r0, r0, r2
	ldr	r1, [ip, #72]
	eors	r7, r7, r4
	str	r5, [ip, #124]
	str	r6, [ip, #76]
	eor	r1, r1, r9
	ldr	r2, [ip, #104]
	str	fp, [ip, #96]
	str	r0, [ip, #112]
	vmov	r9, s4
	vmov	s10, r7
	vmov	s8, r10
	eor	r10, fp, r9
	str	r7, [ip, #80]
	vmov	s11, r10
	str	r1, [ip, #72]
	vmov	r9, s1
	vmov	r4, s3
	vmov	s12, r0
	eor	lr, r6, fp
	vmov	s7, lr
	eor	lr, r7, r8
	ldr	r8, [ip, #88]
	ldr	r7, [ip, #0]
	eor	r8, r8, r4
	vmov	r4, s2
	eors	r2, r2, r4
	eor	fp, r2, fp
	vmov	s13, r2
	ldr	r4, [ip, #4]
	eor	r10, r2, r0
	eor	fp, fp, lr
	str	r2, [ip, #104]
	ldr	r0, [ip, #100]
	str	r8, [ip, #88]
	eor	r0, r0, r9
	str	r0, [ip, #100]
	eors	r5, r5, r0
	eor	r0, r0, lr
	eor	r9, r2, r5
	ldr	r2, [ip, #64]
	eors	r2, r2, r7
	eor	r7, r6, r5
	eor	fp, fp, r7
	str	r2, [ip, #64]
	eor	fp, fp, r3
	ldr	r3, [ip, #68]
	str	fp, [ip, #28]
	eors	r5, r5, r2
	ldr	fp, [ip, #84]
	eor	r2, r2, r8
	eor	r8, r8, r10
	eors	r3, r3, r4
	vmov	r4, s11
	eor	r8, r1, r8
	str	r3, [ip, #68]
	eor	r9, r9, r2
	vmov	s14, r8
	vmov	r8, s6
	eor	fp, fp, r8
	str	fp, [ip, #84]
	vmov	r8, s4
	vmov	s4, r5
	vmov	r5, s2
	eor	r8, fp, r8
	eor	r10, fp, r10
	eor	r9, r9, r8
	eor	fp, fp, r4
	eor	r9, r9, r5
	str	r9, [ip, #40]
	vmov	r5, s12
	eor	r9, r5, r7
	vmov	s2, fp
	eors	r5, r5, r2
	vmov	s12, r9
	vmov	fp, s10
	eor	r9, fp, r7
	eor	fp, r1, r0
	eor	r9, r9, r4
	eors	r5, r5, r4
	eor	fp, fp, r8
	vmov	r8, s3
	eor	fp, fp, r8
	ldr	r8, [ip, #116]
	str	fp, [ip, #24]
	vmov	fp, s0
	eor	r8, r8, fp
	str	r8, [ip, #116]
	eor	r1, r8, r1
	eors	r5, r5, r1
	eor	r6, r8, r6
	eor	r6, r6, lr
	eors	r6, r6, r4
	eor	r1, r10, r1
	eor	r10, r2, r10
	eors	r2, r2, r3
	eors	r2, r2, r7
	vmov	r4, s5
	eors	r6, r6, r4
	eor	lr, lr, r10
	ldr	r4, [ip, #56]
	str	r6, [ip, #48]
	vmov	r6, s8
	eors	r5, r5, r4
	eor	r10, r6, r10
	eors	r6, r6, r3
	str	r5, [ip, #56]
	eor	r9, r9, r10
	ldr	r4, [ip, #16]
	vmov	r5, s13
	eor	lr, lr, r4
	str	lr, [ip, #16]
	vmov	r4, s9
	eor	r5, r5, r8
	vmov	lr, s12
	eors	r2, r2, r5
	eors	r7, r7, r4
	eors	r4, r4, r6
	eors	r7, r7, r1
	eor	lr, lr, r6
	vmov	s3, lr
	eor	r7, r7, fp
	eor	r8, r8, r0
	vmov	lr, s2
	str	r7, [ip, #52]
	vmov	r7, s10
	eors	r3, r3, r7
	eors	r7, r7, r6
	eor	lr, lr, r6
	eor	lr, lr, r0
	eors	r7, r7, r5
	eor	r8, r8, r10
	vmov	r0, s4
	eors	r0, r0, r4
	vmov	r5, s11
	eors	r5, r5, r4
	eors	r0, r0, r1
	ldr	r1, [ip, #12]
	ldr	r4, [ip, #60]
	eor	r9, r9, r1
	vmov	r1, s3
	eors	r1, r1, r4
	str	r1, [ip, #60]
	vmov	r1, s7
	eor	r8, r8, r1
	eors	r3, r3, r1
	str	r9, [ip, #12]
	ldr	r1, [ip, #4]
	eors	r2, r2, r1
	ldr	r1, [ip, #44]
	str	r2, [ip, #4]
	eor	lr, lr, r1
	vmov	r1, s14
	str	lr, [ip, #44]
	eors	r3, r3, r1
	eors	r5, r5, r1
	ldr	r1, [ip, #8]
	eors	r0, r0, r1
	str	r0, [ip, #8]
	ldr	r0, [ip, #32]
	eor	r8, r8, r0
	vmov	r0, s6
	str	r8, [ip, #32]
	eors	r7, r7, r0
	str	r7, [ip, #20]
	ldr	r0, [ip, #0]
	eors	r5, r5, r0
	str	r5, [ip, #0]
	vmov	r0, s1
	eors	r3, r3, r0
	str	r3, [ip, #36]
	add	ip, ip, #128
	ldr	r9, [ip, #84]
	ldr	r10, [ip, #88]
	ldr	fp, [ip, #92]
	ldr	lr, [ip, #96]
	ldr	r5, [ip, #100]
	ldr	r4, [ip, #124]
	ldr	r7, [ip, #76]
	ldr	r8, [ip, #80]
	ldr	r1, [ip, #40]
	vmov	s0, lr
	vmov	s2, r9
	ldr	lr, [ip, #28]
	vmov	s1, r1
	eor	fp, lr, fp
	vmov	s4, r10
	ldr	r9, [ip, #48]
	vmov	s6, r5
	vmov	s3, r9
	vmov	s5, r4
	ldr	r4, [ip, #12]
	ldr	r5, [ip, #16]
	ldr	lr, [ip, #8]
	eor	r5, r5, r8
	eors	r4, r4, r7
	vmov	s8, r7
	ldr	r3, [ip, #120]
	ldr	r10, [ip, #56]
	ldr	r2, [ip, #116]
	eor	r3, r3, r10
	ldr	r9, [ip, #52]
	ldr	r0, [ip, #108]
	eor	r2, r2, r9
	ldr	r1, [ip, #44]
	ldr	r6, [ip, #24]
	eors	r1, r1, r0
	eor	r8, r8, r1
	vmov	s7, r8
	str	r3, [ip, #120]
	str	fp, [ip, #92]
	str	r1, [ip, #108]
	ldr	r10, [ip, #4]
	str	r4, [ip, #76]
	str	r5, [ip, #80]
	str	r2, [ip, #116]
	ldr	r9, [ip, #36]
	vmov	r8, s6
	eor	r9, r8, r9
	vmov	r7, s5
	vmov	s9, lr
	eor	lr, r7, r9
	eor	lr, lr, r3
	eor	lr, lr, r4
	vmov	s10, lr
	vmov	lr, s4
	eor	r6, lr, r6
	eor	lr, lr, r1
	eor	lr, lr, fp
	vmov	s4, lr
	str	r9, [ip, #100]
	str	r6, [ip, #88]
	eor	r8, r8, r6
	vmov	s6, r6
	vmov	r6, s2
	ldr	lr, [ip, #20]
	ldr	r7, [ip, #112]
	eor	lr, lr, r6
	vmov	r6, s3
	eors	r7, r7, r6
	eors	r6, r6, r3
	vmov	s3, r6
	str	lr, [ip, #84]
	eor	r8, r8, r7
	str	r7, [ip, #112]
	eor	r7, fp, r7
	vmov	s11, r7
	eor	r7, r10, r9
	vmov	s12, r7
	eor	r9, r9, lr
	ldr	r10, [ip, #104]
	vmov	r7, s1
	eor	r10, r10, r7
	eor	r0, r0, r10
	eor	r0, r0, fp
	eors	r0, r0, r3
	eors	r7, r7, r1
	eors	r7, r7, r3
	eor	r7, r7, r9
	vmov	s1, r7
	str	r10, [ip, #104]
	vmov	fp, s0
	eor	r0, r0, lr
	eor	lr, fp, lr
	eor	lr, lr, r4
	eor	lr, lr, r5
	eors	r4, r4, r1
	eor	lr, lr, r2
	ldr	r7, [ip, #72]
	vmov	r1, s9
	eors	r7, r7, r1
	eor	r8, r8, r7
	vmov	s13, lr
	str	r7, [ip, #72]
	eor	lr, r7, r2
	eors	r7, r7, r3
	vmov	r6, s5
	ldr	r3, [ip, #60]
	vmov	s5, r7
	eors	r3, r3, r6
	vmov	r6, s12
	eor	r7, r10, r4
	vmov	s12, r7
	vmov	r7, s6
	eor	r10, r7, r10
	vmov	r7, s2
	eors	r6, r6, r3
	eor	r6, r6, r10
	eors	r1, r1, r3
	eor	r8, r8, r4
	str	r3, [ip, #124]
	vmov	s2, lr
	eor	r6, r6, lr
	ldr	lr, [ip, #4]
	str	r6, [ip, #4]
	ldr	r6, [ip, #68]
	eor	r7, r7, r10
	eor	r6, r6, lr
	eors	r2, r2, r6
	str	r6, [ip, #68]
	eors	r6, r6, r5
	eors	r7, r7, r2
	str	r7, [ip, #20]
	vmov	r7, s11
	eor	r8, r8, r6
	str	r8, [ip, #36]
	eors	r2, r2, r7
	vmov	r8, s10
	ldr	lr, [ip, #28]
	eor	r8, r8, r2
	str	r8, [ip, #60]
	eor	lr, lr, r10
	eor	r7, r10, r7
	vmov	r8, s8
	eor	lr, lr, r9
	vmov	s8, lr
	ldr	lr, [ip, #32]
	eor	r1, r1, r9
	eor	lr, lr, fp
	eor	r0, r0, lr
	eors	r0, r0, r6
	str	r0, [ip, #44]
	vmov	r0, s5
	ldr	r10, [ip, #0]
	eor	r8, r8, r7
	eor	r9, r9, r0
	eor	r3, r3, lr
	str	lr, [ip, #96]
	eor	lr, r10, lr
	eor	lr, lr, r4
	eor	lr, lr, r0
	vmov	r0, s4
	eor	r0, r0, r9
	eor	lr, lr, r7
	str	r0, [ip, #24]
	eors	r4, r4, r3
	eors	r1, r1, r2
	vmov	r0, s12
	eors	r1, r1, r0
	str	r1, [ip, #8]
	str	lr, [ip, #0]
	eors	r5, r5, r4
	vmov	r1, s8
	eors	r1, r1, r5
	str	r1, [ip, #28]
	vmov	r1, s3
	eors	r1, r1, r5
	str	r1, [ip, #48]
	ldr	r1, [ip, #52]
	eor	r8, r8, r9
	eor	r1, r1, r9
	eors	r1, r1, r0
	ldr	r0, [ip, #64]
	str	r1, [ip, #52]
	eor	r10, r10, r0
	str	r10, [ip, #64]
	eor	r7, r10, r7
	vmov	r0, s13
	eor	r10, r10, r3
	eors	r0, r0, r7
	str	r0, [ip, #32]
	vmov	r0, s7
	eor	r8, r8, r10
	eors	r0, r0, r7
	str	r0, [ip, #16]
	vmov	r0, s6
	eor	r8, r8, r6
	eor	r0, r0, r10
	vmov	r1, s1
	eors	r1, r1, r0
	str	r1, [ip, #40]
	ldr	r1, [ip, #56]
	str	r8, [ip, #12]
	eors	r1, r1, r0
	vmov	r0, s2
	eors	r1, r1, r0
	str	r1, [ip, #56]
	add	ip, ip, #128
	ldr	r3, [ip, #12]
	ldr	r9, [ip, #36]
	ldr	r10, [ip, #40]
	ldr	fp, [ip, #44]
	ldr	lr, [ip, #48]
	ldr	r5, [ip, #20]
	vmov	s0, r3
	vmov	s3, r9
	vmov	s2, lr
	ldr	lr, [ip, #104]
	ldr	r6, [ip, #108]
	eor	lr, r10, lr
	eor	r6, r6, fp
	vmov	s1, r5
	ldr	r9, [ip, #116]
	ldr	r0, [ip, #0]
	ldr	r8, [ip, #64]
	ldr	r3, [ip, #68]
	ldr	r1, [ip, #72]
	eor	r8, r0, r8
	ldr	r2, [ip, #8]
	vmov	s4, r9
	eors	r1, r1, r2
	ldr	r4, [ip, #56]
	ldr	r7, [ip, #60]
	ldr	r9, [ip, #120]
	ldr	r5, [ip, #124]
	eor	r9, r9, r4
	eors	r5, r5, r7
	str	r5, [ip, #124]
	str	r6, [ip, #108]
	str	r9, [ip, #120]
	vmov	s5, r9
	ldr	r4, [ip, #84]
	ldr	r10, [ip, #88]
	ldr	r0, [ip, #92]
	ldr	fp, [ip, #96]
	ldr	r9, [ip, #100]
	vmov	r7, s3
	eor	r9, r9, r7
	eor	r2, r3, lr
	eor	r2, r2, r9
	vmov	r7, s2
	eors	r2, r2, r5
	vmov	s6, r2
	ldr	r2, [ip, #24]
	str	lr, [ip, #104]
	eor	r2, r2, r10
	str	r8, [ip, #64]
	eor	r10, r10, r6
	eor	r8, r2, r8
	vmov	s7, r8
	ldr	r8, [ip, #112]
	vmov	s8, r6
	eor	r8, r7, r8
	str	r1, [ip, #72]
	str	r9, [ip, #100]
	str	r2, [ip, #88]
	str	r8, [ip, #112]
	vmov	s9, r10
	vmov	r6, s1
	eor	r10, r6, r2
	eors	r6, r6, r4
	eors	r2, r2, r1
	vmov	s10, r2
	ldr	r2, [ip, #4]
	eor	r4, fp, lr
	eors	r3, r3, r2
	eor	r10, r10, r3
	str	r3, [ip, #68]
	vmov	s11, r3
	ldr	r3, [ip, #76]
	vmov	r2, s0
	eors	r3, r3, r2
	vmov	r2, s4
	vmov	s12, r1
	eor	r1, r2, r8
	vmov	s13, r8
	ldr	r8, [ip, #52]
	eors	r1, r1, r3
	eor	r2, r2, r8
	ldr	r8, [ip, #28]
	eors	r7, r7, r2
	eor	r8, r0, r8
	vmov	s2, r0
	eors	r7, r7, r5
	vmov	s1, r7
	eor	r7, r6, r9
	eors	r5, r5, r7
	ldr	r0, [ip, #60]
	str	r3, [ip, #76]
	eor	r0, r0, r9
	eors	r0, r0, r3
	eor	r10, r10, r2
	str	r8, [ip, #92]
	str	r6, [ip, #84]
	str	r2, [ip, #116]
	vmov	r9, s12
	eors	r4, r4, r7
	vmov	fp, s5
	eor	r7, r7, r9
	eor	r7, fp, r7
	vmov	fp, s9
	eor	fp, fp, r7
	str	fp, [ip, #24]
	eors	r0, r0, r2
	vmov	s4, r3
	vmov	fp, s8
	eor	r3, lr, fp
	eors	r1, r1, r3
	eors	r1, r1, r7
	str	r1, [ip, #52]
	vmov	r1, s7
	eor	r7, r1, r5
	vmov	s9, r7
	vmov	s14, r5
	ldr	r7, [ip, #44]
	vmov	r5, s11
	eors	r7, r7, r6
	eors	r7, r7, r5
	eor	r7, r7, r8
	vmov	s15, r7
	vmov	fp, s13
	vmov	r7, s3
	eor	r8, fp, r8
	eor	r7, r7, fp
	eor	fp, r5, r8
	eor	r0, r0, fp
	str	r0, [ip, #60]
	ldr	r0, [ip, #80]
	eor	r4, r4, r8
	eors	r6, r6, r0
	eors	r6, r6, r1
	eor	r6, r6, r8
	eors	r1, r1, r2
	ldr	r8, [ip, #16]
	eors	r6, r6, r3
	eor	r8, r8, r0
	str	r6, [ip, #16]
	eor	r9, r9, r1
	vmov	r0, s6
	eor	r0, r0, r9
	str	r0, [ip, #4]
	eor	lr, lr, r8
	eor	r10, r10, lr
	ldr	r0, [ip, #8]
	str	r10, [ip, #20]
	eors	r0, r0, r2
	vmov	r2, s15
	vmov	s3, r9
	str	r8, [ip, #80]
	vmov	r6, s4
	eor	r2, r2, r8
	eor	r8, r6, r8
	ldr	r9, [ip, #0]
	vmov	r10, s8
	eor	r9, r9, r6
	vmov	r6, s14
	eor	r4, r4, r8
	eors	r4, r4, r1
	ldr	r1, [ip, #32]
	str	r4, [ip, #32]
	ldr	r4, [ip, #96]
	eor	r10, r10, r8
	eors	r1, r1, r4
	vmov	r4, s2
	eors	r0, r0, r6
	vmov	s2, r0
	eors	r4, r4, r1
	eors	r4, r4, r3
	eor	r4, r4, r8
	vmov	r0, s5
	eors	r0, r0, r1
	eors	r4, r4, r6
	str	r4, [ip, #28]
	eors	r7, r7, r1
	eors	r7, r7, r5
	vmov	r4, s0
	eor	r4, r4, fp
	eors	r2, r2, r0
	str	r2, [ip, #44]
	str	r1, [ip, #96]
	eor	r9, r9, r0
	vmov	r5, s10
	eor	r7, r7, r10
	eors	r7, r7, r5
	eor	r4, r4, lr
	eor	r3, r3, fp
	eor	r9, r9, r5
	eor	r9, r9, r3
	vmov	r2, s2
	eors	r2, r2, r3
	str	r2, [ip, #8]
	vmov	r2, s1
	eors	r2, r2, r0
	eor	r2, r2, r10
	str	r2, [ip, #48]
	vmov	r2, s9
	eors	r0, r0, r2
	ldr	r2, [ip, #40]
	eors	r4, r4, r0
	eors	r2, r2, r0
	ldr	r0, [ip, #56]
	str	r7, [ip, #36]
	eors	r0, r0, r1
	vmov	r1, s3
	eors	r0, r0, r1
	str	r9, [ip, #0]
	str	r2, [ip, #40]
	str	r4, [ip, #12]
	str	r0, [ip, #56]
	add	ip, ip, #128
	ldr	r1, [ip, #8]
	ldr	r3, [ip, #16]
	ldr	r4, [ip, #20]
	vmov	s0, r1
	ldr	r6, [ip, #96]
	ldr	r7, [ip, #100]
	ldr	r8, [ip, #104]
	ldr	r9, [ip, #108]
	ldr	r10, [ip, #112]
	ldr	fp, [ip, #116]
	ldr	lr, [ip, #120]
	ldr	r1, [ip, #124]
	ldr	r2, [ip, #52]
	vmov	s7, fp
	ldr	fp, [ip, #64]
	ldr	r5, [ip, #40]
	vmov	s1, r9
	ldr	r9, [ip, #28]
	ldr	r0, [ip, #32]
	vmov	s3, r10
	vmov	s2, r9
	eor	r8, r8, r5
	ldr	r9, [ip, #36]
	eors	r0, r0, r6
	eor	r7, r7, r9
	str	r8, [ip, #104]
	vmov	s4, r0
	str	r0, [ip, #96]
	ldr	r0, [ip, #68]
	ldr	r10, [ip, #84]
	str	r7, [ip, #100]
	vmov	s5, r0
	ldr	r5, [ip, #76]
	ldr	r0, [ip, #80]
	eors	r6, r6, r7
	vmov	s6, r5
	eors	r0, r0, r3
	eor	r10, r4, r10
	ldr	r5, [ip, #60]
	str	r10, [ip, #84]
	str	r0, [ip, #80]
	eor	r3, lr, r8
	vmov	s9, r3
	eors	r5, r5, r1
	eor	r9, r9, r5
	str	r5, [ip, #124]
	vmov	s8, r6
	vmov	r3, s7
	vmov	s10, r0
	eors	r2, r2, r3
	eor	r6, r8, r7
	eors	r3, r3, r6
	eor	r3, r3, r10
	vmov	s7, r3
	vmov	r0, s6
	ldr	r3, [ip, #12]
	eors	r4, r4, r2
	str	r2, [ip, #116]
	eors	r3, r3, r0
	vmov	s11, r3
	str	r3, [ip, #76]
	eors	r1, r1, r3
	vmov	r3, s3
	ldr	r0, [ip, #48]
	vmov	s3, r7
	eors	r0, r0, r3
	eors	r1, r1, r6
	eors	r3, r3, r7
	vmov	r7, s2
	str	r0, [ip, #112]
	vmov	s12, r0
	eors	r6, r6, r5
	eor	r0, r7, r6
	vmov	s13, r0
	vmov	s14, r3
	ldr	r0, [ip, #0]
	vmov	r3, s5
	eor	fp, r0, fp
	vmov	s15, fp
	eor	r4, r4, fp
	vmov	s5, r10
	vmov	r0, s8
	eor	r5, r5, fp
	eors	r0, r0, r5
	str	fp, [ip, #64]
	vmov	s8, r5
	ldr	r5, [ip, #92]
	vmov	s2, r0
	eors	r7, r7, r5
	str	r7, [ip, #92]
	ldr	r0, [ip, #4]
	eors	r2, r2, r7
	ldr	r5, [ip, #44]
	eors	r0, r0, r3
	eors	r1, r1, r0
	eors	r1, r1, r7
	vmov	r7, s4
	eor	r8, r8, r0
	eor	r3, r3, fp
	str	r0, [ip, #68]
	eors	r3, r3, r6
	eors	r3, r3, r2
	eor	r2, r10, r2
	eor	r4, r4, r8
	str	r3, [ip, #4]
	vmov	r10, s10
	eor	r9, r9, r8
	str	r1, [ip, #60]
	vmov	r1, s1
	eors	r5, r5, r1
	eor	fp, r10, r6
	eors	r0, r0, r1
	str	r5, [ip, #108]
	ldr	r3, [ip, #56]
	str	r4, [ip, #20]
	ldr	r4, [ip, #72]
	eor	lr, lr, r3
	vmov	r3, s0
	eor	r0, r0, lr
	eors	r4, r4, r3
	eors	r3, r3, r6
	vmov	r1, s14
	str	lr, [ip, #120]
	eors	r0, r0, r2
	str	r4, [ip, #72]
	ldr	r6, [ip, #16]
	eor	r0, r0, fp
	eors	r4, r4, r7
	str	r0, [ip, #44]
	eors	r7, r7, r5
	vmov	r0, s11
	eors	r6, r6, r5
	eors	r0, r0, r5
	eor	r10, r10, r0
	eor	r1, r1, r10
	eor	r2, r10, r2
	eor	r9, r9, r10
	str	r1, [ip, #48]
	vmov	r10, s13
	vmov	r1, s9
	eors	r1, r1, r5
	vmov	r5, s12
	eors	r6, r6, r5
	eor	r6, r6, r8
	str	r6, [ip, #16]
	ldr	r6, [ip, #0]
	eor	r6, r6, r8
	eor	r8, r0, r4
	eor	r10, r10, r8
	str	r10, [ip, #28]
	vmov	r10, s7
	eor	r10, r10, r8
	str	r10, [ip, #52]
	vmov	r10, s3
	ldr	r8, [ip, #24]
	eor	r10, r8, r10
	eor	r10, r10, r0
	eor	r10, r10, lr
	ldr	r0, [ip, #88]
	str	r10, [ip, #24]
	eor	r0, r0, r8
	str	r0, [ip, #88]
	eors	r1, r1, r0
	vmov	r8, s15
	eor	r1, r1, r8
	eors	r0, r0, r5
	eors	r2, r2, r0
	eors	r1, r1, r4
	eors	r3, r3, r2
	str	r3, [ip, #8]
	str	r1, [ip, #56]
	vmov	r3, s2
	eors	r3, r3, r2
	str	r3, [ip, #32]
	eor	lr, lr, r0
	eor	r6, r6, lr
	eor	lr, r4, lr
	ldr	r1, [ip, #40]
	eors	r6, r6, r7
	eor	r9, r9, lr
	str	r9, [ip, #36]
	eors	r1, r1, r0
	vmov	r0, s5
	eors	r1, r1, r0
	str	r6, [ip, #0]
	vmov	r0, s8
	eors	r1, r1, r0
	eors	r1, r1, r7
	str	r1, [ip, #40]
	vmov	r0, s6
	eor	r0, r0, lr
	eor	r0, r0, fp
	str	r0, [ip, #12]
	add	ip, ip, #128
	ldr	r4, [ip, #92]
	ldr	r5, [ip, #96]
	ldr	r6, [ip, #100]
	ldr	r7, [ip, #104]
	ldr	r8, [ip, #108]
	ldr	r9, [ip, #112]
	ldr	r10, [ip, #116]
	ldr	fp, [ip, #120]
	vmov	s0, r6
	ldr	r6, [ip, #52]
	vmov	s1, r4
	eor	r10, r6, r10
	vmov	s2, fp
	ldr	lr, [ip, #44]
	ldr	r3, [ip, #16]
	eor	r8, lr, r8
	ldr	r4, [ip, #60]
	vmov	s3, r3
	vmov	s4, r4
	ldr	r4, [ip, #40]
	ldr	r2, [ip, #84]
	eors	r7, r7, r4
	ldr	r3, [ip, #20]
	ldr	r0, [ip, #24]
	eors	r3, r3, r2
	ldr	lr, [ip, #12]
	ldr	r1, [ip, #76]
	str	r8, [ip, #108]
	eor	r1, r1, lr
	eor	lr, r0, r8
	eor	r0, r5, r8
	eor	r4, r7, r8
	vmov	s6, r0
	eor	r8, r9, r8
	vmov	s7, r8
	vmov	r8, s4
	ldr	r0, [ip, #124]
	vmov	s8, lr
	eor	r0, r0, r8
	ldr	lr, [ip, #48]
	eor	r8, r8, r7
	eor	lr, lr, r9
	vmov	s10, r8
	ldr	fp, [ip, #72]
	str	r10, [ip, #116]
	vmov	s5, r10
	ldr	r10, [ip, #8]
	str	r1, [ip, #76]
	eor	fp, r10, fp
	str	fp, [ip, #72]
	vmov	s4, r1
	ldr	r1, [ip, #32]
	str	r3, [ip, #84]
	eors	r1, r1, r5
	str	r7, [ip, #104]
	eor	fp, r4, fp
	eors	r2, r2, r7
	vmov	s9, r7
	str	r0, [ip, #124]
	str	lr, [ip, #112]
	str	r1, [ip, #96]
	ldr	r9, [ip, #0]
	ldr	r10, [ip, #4]
	ldr	r8, [ip, #64]
	ldr	r7, [ip, #56]
	eor	r8, r9, r8
	vmov	r5, s2
	eors	r7, r7, r5
	eor	r2, r2, r8
	eor	r5, r5, r8
	eor	r5, r5, fp
	vmov	s2, r5
	vmov	s15, r2
	str	r8, [ip, #64]
	str	r7, [ip, #120]
	vmov	r5, s1
	ldr	r9, [ip, #28]
	vmov	s12, r0
	eor	r9, r5, r9
	eor	r5, lr, r3
	eor	lr, lr, r7
	eor	r8, r5, r8
	vmov	s11, r8
	ldr	r8, [ip, #44]
	eors	r6, r6, r1
	eor	r8, r8, r0
	vmov	s13, r1
	vmov	r1, s10
	str	r9, [ip, #92]
	eor	r7, r7, r9
	vmov	s14, r9
	eors	r6, r6, r5
	eor	r0, r4, r5
	ldr	r5, [ip, #68]
	vmov	s10, r4
	eor	r5, r10, r5
	eors	r1, r1, r5
	str	r5, [ip, #68]
	vmov	r4, s3
	ldr	r10, [ip, #80]
	vmov	r9, s0
	eor	r10, r4, r10
	ldr	r2, [ip, #36]
	eors	r4, r4, r5
	eor	r2, r9, r2
	eor	r9, r9, r5
	eor	r8, r8, r2
	eor	r8, r8, r3
	eor	r9, r9, fp
	vmov	r3, s9
	eors	r3, r3, r2
	vmov	s0, r9
	eors	r4, r4, r0
	str	r10, [ip, #80]
	eor	r8, r8, r7
	str	r2, [ip, #100]
	vmov	r9, s4
	vmov	s9, r3
	eor	r3, r2, r9
	ldr	r9, [ip, #8]
	eors	r7, r7, r3
	eor	fp, r3, fp
	eor	r6, r6, fp
	eors	r1, r1, r7
	eor	r9, r9, r2
	str	r1, [ip, #60]
	vmov	r1, s8
	str	r6, [ip, #52]
	ldr	r2, [ip, #24]
	eors	r1, r1, r7
	str	r1, [ip, #24]
	ldr	r1, [ip, #88]
	str	r4, [ip, #16]
	eors	r2, r2, r1
	vmov	r1, s5
	eor	r4, r10, r1
	vmov	r6, s7
	eors	r6, r6, r4
	eors	r6, r6, r3
	str	r6, [ip, #48]
	eors	r5, r5, r4
	eor	r8, r8, r5
	vmov	r3, s15
	eors	r3, r3, r5
	str	r3, [ip, #20]
	vmov	r3, s14
	str	r2, [ip, #88]
	str	r8, [ip, #44]
	eor	r10, r10, lr
	eors	r4, r4, r3
	ldr	r5, [ip, #4]
	vmov	r6, s12
	eors	r5, r5, r6
	eors	r5, r5, r3
	eors	r5, r5, r1
	vmov	r1, s9
	eors	r5, r5, r1
	eors	r6, r6, r2
	str	r5, [ip, #4]
	ldr	r3, [ip, #0]
	eor	r9, r9, r6
	eors	r3, r3, r2
	vmov	r2, s10
	eors	r3, r3, r2
	vmov	r2, s4
	vmov	r5, s13
	eors	r3, r3, r5
	eor	r3, r3, lr
	str	r3, [ip, #0]
	eor	r9, r9, r4
	eor	r9, r9, r0
	eors	r5, r5, r6
	eors	r2, r2, r6
	vmov	r3, s2
	eors	r3, r3, r5
	str	r3, [ip, #56]
	vmov	r6, s6
	vmov	r3, s0
	eors	r3, r3, r2
	eor	r3, r3, r10
	eors	r6, r6, r2
	vmov	r2, s1
	eors	r2, r2, r5
	eor	r2, r2, fp
	str	r2, [ip, #28]
	vmov	r0, s11
	eors	r6, r6, r0
	eors	r6, r6, r4
	ldr	r2, [ip, #12]
	str	r3, [ip, #36]
	eors	r2, r2, r5
	eor	r2, r2, r10
	eors	r2, r2, r1
	ldr	r1, [ip, #40]
	str	r9, [ip, #8]
	eors	r1, r1, r5
	eors	r1, r1, r0
	str	r6, [ip, #32]
	str	r2, [ip, #12]
	str	r1, [ip, #40]
	add	ip, ip, #128
	ldr	r5, [ip, #92]
	ldr	r6, [ip, #96]
	ldr	r2, [ip, #100]
	ldr	r3, [ip, #104]
	ldr	r1, [ip, #8]
	vmov	s1, r5
	vmov	s4, r6
	ldr	r5, [ip, #36]
	ldr	r10, [ip, #40]
	ldr	fp, [ip, #44]
	ldr	r7, [ip, #48]
	eor	r10, r10, r3
	ldr	r0, [ip, #4]
	eors	r2, r2, r5
	vmov	s6, r3
	ldr	lr, [ip, #84]
	ldr	r4, [ip, #88]
	ldr	r8, [ip, #112]
	ldr	r9, [ip, #116]
	vmov	s3, r2
	vmov	s2, fp
	str	r2, [ip, #100]
	ldr	r2, [ip, #72]
	vmov	s0, r8
	vmov	s5, r2
	eor	r7, r8, r7
	ldr	fp, [ip, #32]
	ldr	r3, [ip, #56]
	str	r7, [ip, #112]
	eor	fp, fp, r6
	ldr	r6, [ip, #68]
	eors	r1, r1, r2
	eors	r0, r0, r6
	vmov	s7, r6
	ldr	r6, [ip, #20]
	ldr	r5, [ip, #24]
	ldr	r2, [ip, #52]
	str	r0, [ip, #68]
	str	fp, [ip, #96]
	str	r10, [ip, #104]
	eor	r2, r2, r9
	eors	r5, r5, r4
	str	r1, [ip, #72]
	eor	lr, lr, r6
	vmov	s9, r1
	str	r5, [ip, #88]
	eors	r6, r6, r5
	vmov	s11, r2
	ldr	r8, [ip, #76]
	str	lr, [ip, #84]
	eors	r5, r5, r7
	str	r2, [ip, #116]
	vmov	s8, lr
	eor	lr, fp, r1
	ldr	r1, [ip, #108]
	eors	r6, r6, r0
	vmov	s12, r6
	vmov	r6, s3
	ldr	r2, [ip, #16]
	vmov	s10, lr
	ldr	lr, [ip, #12]
	eors	r7, r7, r2
	eor	r8, r8, lr
	str	r8, [ip, #76]
	eor	lr, lr, r10
	vmov	s13, r8
	eor	lr, lr, r6
	vmov	s3, lr
	eor	r6, r8, r6
	vmov	lr, s2
	vmov	r8, s5
	eor	r1, lr, r1
	str	r1, [ip, #108]
	vmov	lr, s6
	eor	lr, lr, r1
	vmov	s6, lr
	eor	lr, r10, r1
	eors	r1, r1, r6
	eor	r8, r8, lr
	vmov	s5, r8
	ldr	r8, [ip, #80]
	eor	r8, r8, r2
	eor	r4, r4, r8
	vmov	s14, r8
	str	r8, [ip, #80]
	ldr	r8, [ip, #120]
	ldr	r2, [ip, #0]
	eor	r8, r3, r8
	eor	r4, r4, r8
	eor	r9, r9, r8
	eors	r4, r4, r1
	eor	fp, r2, fp
	vmov	r3, s1
	str	r4, [ip, #24]
	str	r8, [ip, #120]
	eor	fp, fp, lr
	ldr	r4, [ip, #28]
	eor	r8, r0, r8
	eors	r4, r4, r3
	eors	r7, r7, r4
	vmov	r3, s11
	str	r4, [ip, #92]
	eors	r4, r4, r3
	vmov	r3, s10
	vmov	s11, r9
	eor	r9, r5, r8
	eors	r7, r7, r0
	vmov	s15, r8
	vmov	r8, s13
	eor	r8, r8, r9
	eor	r7, r7, lr
	eor	lr, lr, r3
	vmov	s13, lr
	eor	r10, r10, r4
	vmov	lr, s3
	eor	lr, lr, r9
	str	r7, [ip, #16]
	ldr	r7, [ip, #60]
	ldr	r9, [ip, #64]
	eor	fp, fp, r8
	eor	r2, r2, r9
	ldr	r9, [ip, #36]
	str	r2, [ip, #64]
	eor	r9, r9, r8
	str	fp, [ip, #0]
	eors	r5, r5, r2
	vmov	r8, s12
	eor	r2, r2, r10
	eor	r8, r8, r2
	vmov	s3, r10
	str	r8, [ip, #20]
	eor	r8, r7, r6
	eor	r8, r8, r0
	ldr	r0, [ip, #124]
	eor	r8, r8, r10
	str	r8, [ip, #60]
	eors	r7, r7, r0
	vmov	r10, s0
	vmov	r8, s8
	eor	r8, r7, r8
	vmov	r0, s7
	vmov	fp, s6
	eor	fp, fp, r8
	eors	r0, r0, r7
	eor	fp, fp, r5
	str	r7, [ip, #124]
	eors	r0, r0, r6
	str	fp, [ip, #40]
	eor	r6, r6, r8
	vmov	fp, s14
	eors	r4, r4, r6
	eor	r4, fp, r4
	eor	r7, r7, fp
	eors	r4, r4, r5
	eors	r3, r3, r7
	eor	lr, lr, r3
	eor	r10, r10, r7
	eor	r9, r9, r3
	eor	r10, r10, r1
	str	lr, [ip, #12]
	vmov	r1, s9
	eors	r0, r0, r1
	str	r10, [ip, #48]
	eors	r0, r0, r2
	str	r0, [ip, #4]
	vmov	r0, s13
	vmov	r1, s11
	eors	r6, r6, r0
	eors	r1, r1, r6
	str	r9, [ip, #36]
	str	r1, [ip, #52]
	vmov	r1, s1
	eors	r1, r1, r6
	str	r1, [ip, #28]
	vmov	r1, s4
	eors	r1, r1, r4
	str	r1, [ip, #32]
	vmov	r1, s5
	eors	r1, r1, r4
	str	r1, [ip, #8]
	ldr	r1, [ip, #56]
	eors	r1, r1, r5
	eors	r1, r1, r0
	vmov	r0, s2
	eor	r0, r0, fp
	str	r1, [ip, #56]
	vmov	r1, s15
	eor	r0, r0, r8
	eors	r0, r0, r1
	vmov	r1, s3
	eors	r0, r0, r1
	str	r0, [ip, #44]
	add	ip, ip, #128
	ldr	r2, [ip, #40]
	ldr	r3, [ip, #44]
	ldr	r4, [ip, #48]
	ldr	r5, [ip, #52]
	ldr	r6, [ip, #56]
	ldr	r7, [ip, #60]
	ldr	r8, [ip, #64]
	vmov	s0, r2
	vmov	s1, r5
	vmov	s2, r3
	ldr	r10, [ip, #112]
	ldr	r5, [ip, #124]
	eor	r10, r10, r4
	eors	r5, r5, r7
	ldr	r3, [ip, #120]
	ldr	fp, [ip, #24]
	eors	r3, r3, r6
	vmov	s3, fp
	ldr	r6, [ip, #0]
	ldr	r7, [ip, #4]
	eor	r8, r8, r6
	ldr	r0, [ip, #32]
	ldr	r1, [ip, #36]
	ldr	lr, [ip, #96]
	ldr	r2, [ip, #100]
	eor	lr, lr, r0
	eors	r2, r2, r1
	eor	r1, r10, r5
	ldr	r0, [ip, #8]
	vmov	s5, r1
	vmov	s4, r0
	ldr	r1, [ip, #16]
	ldr	r4, [ip, #20]
	vmov	s6, r1
	ldr	r9, [ip, #92]
	ldr	fp, [ip, #28]
	str	r10, [ip, #112]
	eor	r9, r9, fp
	str	r2, [ip, #100]
	str	r9, [ip, #92]
	str	r5, [ip, #124]
	eor	fp, r9, r10
	str	lr, [ip, #96]
	str	r3, [ip, #120]
	ldr	r0, [ip, #12]
	ldr	r6, [ip, #76]
	str	r8, [ip, #64]
	eors	r6, r6, r0
	str	r6, [ip, #76]
	ldr	r0, [ip, #108]
	vmov	r1, s2
	eors	r0, r0, r1
	ldr	r1, [ip, #84]
	str	r0, [ip, #108]
	eors	r1, r1, r4
	eor	r4, r6, r8
	eor	r4, r4, lr
	vmov	s7, r4
	eor	r4, r6, r2
	eors	r6, r6, r0
	eors	r6, r6, r3
	eor	r6, r6, r10
	vmov	s8, r6
	vmov	s11, r8
	str	r1, [ip, #84]
	vmov	r6, s1
	ldr	r10, [ip, #116]
	vmov	r8, s3
	eor	r10, r10, r6
	eor	r6, r9, r10
	str	r10, [ip, #116]
	eor	r10, r0, r10
	eor	r10, r10, r4
	eors	r2, r2, r6
	vmov	s9, r10
	vmov	s10, r2
	ldr	r10, [ip, #104]
	vmov	r2, s0
	eor	r10, r10, r2
	ldr	r2, [ip, #88]
	eor	r9, r9, r0
	eor	r2, r2, r8
	eor	r8, r3, r4
	vmov	s12, r8
	eor	r8, r5, r6
	eors	r5, r5, r4
	vmov	s13, r5
	vmov	s14, r4
	eor	r5, r0, lr
	eors	r0, r0, r1
	eors	r3, r3, r0
	eor	r3, r3, r8
	ldr	r4, [ip, #68]
	eor	fp, fp, r10
	eors	r4, r4, r7
	vmov	r7, s6
	eor	fp, fp, r4
	eor	fp, fp, r0
	eor	fp, fp, r7
	str	fp, [ip, #16]
	ldr	fp, [ip, #80]
	vmov	s6, r0
	eor	fp, fp, r7
	eor	r9, r9, fp
	str	r10, [ip, #104]
	str	r2, [ip, #88]
	eor	r8, r10, r8
	eors	r6, r6, r1
	str	r4, [ip, #68]
	str	fp, [ip, #80]
	eor	r9, r9, r2
	vmov	r7, s12
	eor	r9, r9, r7
	vmov	r0, s3
	eor	r9, r9, r0
	str	r9, [ip, #24]
	eor	r0, lr, r10
	vmov	r9, s5
	eor	r0, r0, r9
	eors	r0, r0, r7
	vmov	s3, r0
	eors	r7, r7, r4
	eor	r4, fp, r4
	eor	r10, r2, r10
	vmov	r0, s11
	eor	fp, fp, r9
	eor	r0, r0, r10
	eor	lr, lr, r10
	vmov	r10, s8
	vmov	s8, r5
	eors	r3, r3, r4
	eors	r4, r4, r0
	eor	r9, r9, r0
	ldr	r5, [ip, #0]
	eor	r10, r10, lr
	eor	r10, r10, r5
	vmov	r5, s2
	eors	r3, r3, r5
	str	r3, [ip, #44]
	str	r10, [ip, #0]
	eors	r4, r4, r6
	ldr	r3, [ip, #20]
	eor	r2, r2, fp
	eors	r4, r4, r3
	str	r4, [ip, #20]
	vmov	r3, s10
	vmov	r4, s7
	eor	r3, r3, fp
	eors	r3, r3, r0
	vmov	r0, s9
	eors	r4, r4, r2
	eor	r0, r0, fp
	ldr	r5, [ip, #48]
	eor	fp, fp, r7
	eors	r0, r0, r5
	str	r0, [ip, #48]
	eors	r4, r4, r6
	ldr	r0, [ip, #32]
	eor	r1, r1, r9
	eors	r4, r4, r0
	str	r4, [ip, #32]
	eor	fp, fp, lr
	ldr	r0, [ip, #12]
	vmov	r4, s8
	eor	fp, fp, r0
	vmov	r0, s0
	eors	r1, r1, r0
	str	r1, [ip, #40]
	ldr	r1, [ip, #60]
	eor	r0, r7, r8
	eors	r0, r0, r1
	str	r0, [ip, #60]
	str	fp, [ip, #12]
	ldr	r0, [ip, #72]
	vmov	r1, s4
	eors	r0, r0, r1
	eors	r4, r4, r0
	eors	r7, r7, r0
	eors	r7, r7, r2
	vmov	r2, s14
	eors	r2, r2, r0
	str	r0, [ip, #72]
	ldr	r5, [ip, #56]
	eor	r4, r4, r9
	eors	r4, r4, r5
	str	r4, [ip, #56]
	vmov	r4, s6
	eors	r0, r0, r4
	eors	r3, r3, r0
	eors	r3, r3, r1
	ldr	r4, [ip, #4]
	eor	r2, r2, r8
	eors	r2, r2, r4
	str	r2, [ip, #4]
	vmov	r2, s3
	vmov	r4, s13
	eors	r4, r4, r0
	eors	r2, r2, r0
	ldr	r0, [ip, #28]
	eor	r4, r4, lr
	eors	r4, r4, r0
	ldr	r0, [ip, #36]
	str	r4, [ip, #28]
	eors	r7, r7, r0
	vmov	r0, s1
	eors	r2, r2, r0
	str	r3, [ip, #8]
	str	r2, [ip, #52]
	str	r7, [ip, #36]
	add	ip, ip, #128
	ldr	r2, [ip, #100]
	ldr	r3, [ip, #104]
	ldr	r4, [ip, #108]
	ldr	r5, [ip, #112]
	ldr	r6, [ip, #116]
	ldr	r7, [ip, #120]
	ldr	r8, [ip, #124]
	vmov	s3, r2
	ldr	r10, [ip, #24]
	ldr	fp, [ip, #28]
	vmov	s4, r5
	ldr	lr, [ip, #88]
	ldr	r0, [ip, #92]
	ldr	r1, [ip, #96]
	vmov	s0, r4
	eor	r0, r0, fp
	eor	lr, r10, lr
	ldr	r2, [ip, #60]
	ldr	r5, [ip, #76]
	vmov	s2, r1
	str	r0, [ip, #92]
	vmov	s5, r5
	ldr	fp, [ip, #8]
	ldr	r1, [ip, #52]
	vmov	s1, r7
	eor	r2, r8, r2
	ldr	r7, [ip, #84]
	ldr	r4, [ip, #40]
	eors	r6, r6, r1
	vmov	s10, r0
	ldr	r5, [ip, #80]
	str	r2, [ip, #124]
	vmov	s7, fp
	ldr	fp, [ip, #16]
	ldr	r9, [ip, #20]
	eor	r1, r4, r2
	eors	r4, r4, r3
	vmov	s6, r1
	eor	r5, fp, r5
	ldr	r3, [ip, #0]
	ldr	r1, [ip, #4]
	eor	r9, r9, r7
	eor	r10, r2, r5
	str	r5, [ip, #80]
	eors	r5, r5, r7
	eors	r2, r2, r1
	ldr	r7, [ip, #64]
	str	r4, [ip, #104]
	vmov	s13, r4
	vmov	s9, r5
	str	r9, [ip, #84]
	str	r6, [ip, #116]
	ldr	r1, [ip, #52]
	str	lr, [ip, #88]
	eors	r7, r7, r3
	eor	fp, fp, r4
	vmov	s8, r7
	str	r7, [ip, #64]
	eor	r7, r4, r6
	eor	r5, lr, r7
	ldr	r4, [ip, #12]
	vmov	s11, r5
	ldr	r5, [ip, #48]
	eors	r7, r7, r0
	vmov	r0, s4
	vmov	s4, r10
	eors	r5, r5, r0
	eor	lr, lr, r5
	vmov	s12, lr
	str	r5, [ip, #112]
	eors	r1, r1, r5
	eor	r8, r8, r5
	eor	r3, r3, lr
	ldr	r5, [ip, #36]
	vmov	lr, s3
	eor	r5, r5, lr
	str	r5, [ip, #100]
	eors	r2, r2, r5
	eor	r8, r8, r5
	eors	r0, r0, r5
	eors	r0, r0, r6
	eor	r0, r0, r10
	eor	r6, r5, r9
	vmov	r10, s5
	eor	r5, r10, r5
	vmov	s5, r6
	eor	r10, r10, r4
	str	r10, [ip, #76]
	ldr	r6, [ip, #72]
	vmov	r4, s7
	eors	r6, r6, r4
	vmov	s3, r6
	vmov	r4, s8
	eors	r2, r2, r6
	eors	r2, r2, r7
	eor	lr, lr, r6
	str	r6, [ip, #72]
	ldr	r6, [ip, #4]
	str	r2, [ip, #4]
	ldr	r2, [ip, #68]
	eors	r6, r6, r2
	str	r6, [ip, #68]
	eor	r8, r8, r6
	vmov	r2, s9
	vmov	s9, r8
	eors	r2, r2, r6
	vmov	s14, r6
	eors	r2, r2, r4
	vmov	r8, s11
	eor	r2, r2, r8
	vmov	r8, s2
	str	r2, [ip, #20]
	eor	r2, r9, r6
	eor	r9, r8, r9
	ldr	r6, [ip, #56]
	eor	r9, r9, r4
	vmov	r8, s1
	eor	r6, r8, r6
	eors	r5, r5, r6
	ldr	r8, [ip, #44]
	str	r6, [ip, #120]
	eors	r5, r5, r4
	vmov	s15, r5
	vmov	r5, s0
	eor	r8, r5, r8
	str	r8, [ip, #108]
	eor	r4, r8, r4
	eor	fp, fp, r8
	eors	r5, r5, r6
	eor	r8, r8, r10
	eor	r6, r6, r8
	eors	r1, r1, r6
	vmov	s0, r1
	eors	r0, r0, r6
	str	r0, [ip, #48]
	eors	r3, r3, r6
	vmov	r0, s9
	eor	lr, lr, r6
	eor	r10, r10, r7
	eor	r0, r0, r10
	str	r0, [ip, #60]
	vmov	r0, s12
	eor	fp, fp, r0
	vmov	r1, s10
	eor	fp, fp, r1
	eor	fp, fp, r2
	str	fp, [ip, #16]
	ldr	r1, [ip, #24]
	vmov	fp, s4
	eors	r1, r1, r6
	vmov	r6, s5
	eors	r1, r1, r6
	str	r1, [ip, #24]
	ldr	r1, [ip, #28]
	eor	r1, r1, fp
	eor	r1, r1, r8
	vmov	s8, r1
	vmov	r1, s7
	eor	r1, r1, r8
	eor	r8, r0, fp
	eor	r9, r9, r8
	eors	r1, r1, r7
	eor	r9, r9, r10
	ldr	r10, [ip, #32]
	str	r9, [ip, #32]
	eors	r1, r1, r6
	vmov	r9, s14
	eor	r9, r9, r8
	eor	lr, lr, r9
	eor	r1, r1, r9
	str	r1, [ip, #8]
	vmov	r8, s2
	eor	r10, r10, r8
	str	lr, [ip, #36]
	vmov	r8, s1
	eor	r5, r5, r10
	eor	r5, r5, fp
	eors	r5, r5, r7
	eors	r5, r5, r2
	str	r5, [ip, #44]
	vmov	r1, s3
	vmov	lr, s13
	eor	r1, r1, r10
	eor	lr, lr, r1
	str	r10, [ip, #96]
	eor	r8, r8, r1
	eor	r3, r3, lr
	vmov	r1, s6
	eor	r1, r1, r10
	str	r3, [ip, #0]
	eors	r1, r1, r0
	eors	r1, r1, r6
	eor	r8, r8, r4
	vmov	r0, s11
	eor	r8, r8, r0
	eor	r6, r6, lr
	str	r8, [ip, #56]
	eors	r1, r1, r4
	vmov	r0, s15
	eor	r0, r0, lr
	eor	r0, r0, r9
	str	r0, [ip, #12]
	vmov	r0, s0
	str	r1, [ip, #40]
	eors	r0, r0, r6
	str	r0, [ip, #52]
	vmov	r0, s8
	eors	r0, r0, r6
	str	r0, [ip, #28]
	add	ip, ip, #128
	ldr	r9, [ip, #68]
	ldr	r10, [ip, #92]
	vmov	s1, r9
	ldr	r5, [ip, #112]
	vmov	s0, r10
	vmov	s2, r5
	ldr	r5, [ip, #116]
	ldr	r3, [ip, #44]
	ldr	r9, [ip, #108]
	vmov	s3, r5
	eor	r9, r9, r3
	ldr	r5, [ip, #120]
	ldr	fp, [ip, #124]
	ldr	r7, [ip, #60]
	ldr	r6, [ip, #56]
	eor	fp, r7, fp
	ldr	r7, [ip, #16]
	eors	r6, r6, r5
	vmov	s5, r7
	ldr	r7, [ip, #24]
	vmov	s7, r5
	vmov	s6, r7
	ldr	r0, [ip, #32]
	ldr	r1, [ip, #36]
	ldr	r2, [ip, #40]
	ldr	r4, [ip, #100]
	ldr	lr, [ip, #104]
	eors	r4, r4, r1
	eor	lr, lr, r2
	ldr	r10, [ip, #96]
	vmov	r3, s3
	eor	r0, r10, r0
	ldr	r8, [ip, #84]
	str	lr, [ip, #104]
	str	fp, [ip, #124]
	vmov	s4, fp
	ldr	fp, [ip, #20]
	ldr	r2, [ip, #12]
	eor	r8, r8, fp
	ldr	r1, [ip, #76]
	str	r6, [ip, #120]
	eors	r1, r1, r2
	ldr	r2, [ip, #52]
	ldr	r7, [ip, #28]
	eors	r2, r2, r3
	eor	r3, r3, lr
	vmov	s3, lr
	vmov	s9, r3
	vmov	r3, s1
	ldr	lr, [ip, #4]
	ldr	r5, [ip, #8]
	eor	lr, lr, r3
	str	r0, [ip, #96]
	str	r9, [ip, #108]
	str	r8, [ip, #84]
	vmov	s1, r8
	eor	r10, r10, r1
	str	r4, [ip, #100]
	str	r1, [ip, #76]
	str	r2, [ip, #116]
	vmov	s8, r2
	vmov	r2, s5
	eors	r3, r3, r4
	vmov	s5, r3
	eor	fp, r2, r9
	ldr	r8, [ip, #80]
	str	lr, [ip, #68]
	eor	r2, r2, r8
	str	r2, [ip, #80]
	vmov	r8, s4
	eor	r2, r8, r2
	vmov	r8, s2
	ldr	r3, [ip, #48]
	vmov	s10, r2
	eor	r3, r8, r3
	eor	r10, r10, r3
	eor	r8, r8, r4
	vmov	s2, r10
	eor	r8, r8, r2
	eor	r2, lr, r3
	eor	r10, r5, r9
	eor	r10, r10, r2
	vmov	s11, r10
	vmov	r10, s0
	eor	r7, r7, r10
	eor	r10, r10, r1
	eor	fp, fp, r7
	eors	r1, r1, r6
	vmov	s0, r10
	ldr	r10, [ip, #72]
	vmov	s12, fp
	eor	r10, r10, r5
	vmov	r5, s5
	eor	r5, r5, r10
	vmov	s5, r5
	str	r10, [ip, #72]
	str	r3, [ip, #112]
	eors	r6, r6, r0
	str	r7, [ip, #92]
	eor	r10, r0, r10
	eor	r5, r4, r2
	vmov	fp, s1
	vmov	s13, r2
	vmov	r2, s9
	eor	r4, r4, fp
	vmov	s9, r5
	eor	r5, r9, r10
	eor	r9, r9, r1
	eor	r8, r8, r9
	str	r8, [ip, #48]
	ldr	r8, [ip, #60]
	eors	r2, r2, r4
	eor	r8, r8, r1
	eor	r10, r10, r9
	eor	r2, r2, r10
	str	r2, [ip, #52]
	ldr	r1, [ip, #20]
	ldr	r2, [ip, #44]
	eor	r1, r1, lr
	eor	r2, r2, lr
	eor	r2, r2, fp
	vmov	fp, s10
	eor	r2, r2, fp
	vmov	s1, r1
	vmov	lr, s8
	eor	r1, r7, lr
	eors	r2, r2, r1
	eors	r2, r2, r6
	str	r2, [ip, #44]
	vmov	r2, s6
	eors	r7, r7, r2
	eors	r7, r7, r4
	eor	r7, r7, r9
	str	r7, [ip, #24]
	ldr	r7, [ip, #88]
	ldr	r9, [ip, #40]
	eors	r2, r2, r7
	eor	r9, r9, r2
	eor	r9, r9, r0
	eor	r9, r9, r3
	ldr	r7, [ip, #0]
	str	r2, [ip, #88]
	vmov	r3, s3
	vmov	s6, r6
	eor	r6, r3, r1
	eors	r3, r3, r2
	eor	r0, r7, r10
	eor	r9, r9, r4
	eor	r8, r8, r6
	vmov	s14, r6
	vmov	r6, s9
	eor	r8, r8, r6
	str	r8, [ip, #60]
	ldr	r8, [ip, #36]
	eor	lr, r3, lr
	eor	r8, r8, r2
	eor	r8, r8, fp
	eor	fp, r3, fp
	vmov	r2, s13
	eor	r4, r4, fp
	eor	r8, r8, r2
	eors	r3, r3, r2
	vmov	r2, s12
	eor	r8, r8, r10
	eors	r2, r2, r3
	eors	r0, r0, r3
	str	r2, [ip, #16]
	str	r0, [ip, #0]
	vmov	r0, s0
	ldr	r2, [ip, #64]
	eors	r0, r0, r4
	eors	r7, r7, r2
	eors	r0, r0, r5
	str	r0, [ip, #28]
	vmov	r0, s4
	eors	r0, r0, r7
	eor	r9, r9, r0
	vmov	r3, s5
	str	r8, [ip, #36]
	eors	r1, r1, r4
	vmov	r2, s11
	eors	r2, r2, r1
	str	r2, [ip, #8]
	vmov	r2, s7
	eors	r2, r2, r0
	eors	r3, r3, r0
	vmov	r0, s14
	eors	r3, r3, r0
	eor	r2, r2, lr
	eors	r2, r2, r5
	vmov	r0, s2
	eors	r0, r0, r7
	eors	r0, r0, r1
	str	r0, [ip, #32]
	vmov	r0, s1
	eors	r0, r0, r7
	eor	r0, r0, lr
	str	r0, [ip, #20]
	ldr	r0, [ip, #12]
	str	r7, [ip, #64]
	eors	r0, r0, r7
	eor	r0, r0, fp
	str	r9, [ip, #40]
	str	r3, [ip, #4]
	str	r2, [ip, #56]
	eors	r0, r0, r6
	vmov	r1, s6
	eors	r0, r0, r1
	str	r0, [ip, #12]
	add	ip, ip, #128
	ldr	lr, [ip, #48]
	ldr	fp, [ip, #52]
	ldr	r10, [ip, #56]
	vmov	s2, fp
	ldr	r9, [ip, #72]
	ldr	r0, [ip, #96]
	ldr	r1, [ip, #100]
	ldr	r2, [ip, #104]
	ldr	r3, [ip, #108]
	ldr	r4, [ip, #112]
	vmov	s1, r10
	eor	lr, lr, r4
	ldr	r8, [ip, #20]
	ldr	r5, [ip, #84]
	ldr	fp, [ip, #88]
	ldr	r10, [ip, #60]
	ldr	r6, [ip, #64]
	str	lr, [ip, #112]
	ldr	r7, [ip, #124]
	vmov	s3, fp
	ldr	fp, [ip, #92]
	eor	r7, r10, r7
	vmov	s0, r1
	eor	r8, r8, r5
	ldr	r10, [ip, #16]
	vmov	s5, fp
	vmov	s11, r4
	ldr	fp, [ip, #12]
	ldr	r1, [ip, #44]
	str	r7, [ip, #124]
	eors	r3, r3, r1
	vmov	s4, r10
	str	r3, [ip, #108]
	vmov	s7, r9
	ldr	r1, [ip, #4]
	ldr	r10, [ip, #8]
	vmov	s6, fp
	ldr	r4, [ip, #24]
	ldr	fp, [ip, #0]
	eor	r10, r10, r9
	eor	r6, fp, r6
	vmov	s8, r1
	str	r10, [ip, #72]
	eor	r1, r0, r7
	eor	r9, r2, lr
	eor	fp, fp, r3
	vmov	s9, fp
	str	r8, [ip, #84]
	vmov	s10, r1
	str	r6, [ip, #64]
	ldr	fp, [ip, #116]
	vmov	r1, s2
	eor	fp, fp, r1
	vmov	r1, s3
	eors	r4, r4, r1
	str	fp, [ip, #116]
	eor	r9, r9, r4
	vmov	s12, fp
	ldr	fp, [ip, #40]
	str	r4, [ip, #88]
	eor	r2, r2, fp
	ldr	fp, [ip, #28]
	vmov	s14, r2
	eors	r5, r5, r2
	eor	lr, r2, lr
	str	r2, [ip, #104]
	vmov	s13, lr
	eor	r4, r4, lr
	vmov	lr, s5
	eor	fp, fp, lr
	str	fp, [ip, #92]
	eors	r5, r5, r6
	eor	lr, lr, r2
	eor	lr, lr, r3
	vmov	s5, lr
	ldr	r2, [ip, #80]
	vmov	lr, s4
	eor	r2, lr, r2
	vmov	s15, r2
	str	r2, [ip, #80]
	ldr	r2, [ip, #32]
	ldr	lr, [ip, #36]
	eors	r2, r2, r0
	vmov	r0, s0
	str	r2, [ip, #96]
	eor	lr, r0, lr
	eors	r0, r0, r7
	vmov	s0, lr
	eor	r7, lr, r7
	eor	r9, r9, r7
	eor	r0, r0, r10
	str	lr, [ip, #100]
	eor	lr, r3, r8
	eor	r9, r9, r6
	eor	r9, r9, lr
	str	r9, [ip, #40]
	eors	r6, r6, r4
	vmov	r9, s11
	vmov	s11, fp
	eor	r10, r2, r10
	eor	r1, r1, lr
	vmov	s3, r1
	ldr	r1, [ip, #44]
	eor	r1, r1, r8
	vmov	r8, s12
	eor	r3, r3, r8
	eor	r8, r8, fp
	vmov	fp, s10
	eor	r5, r5, r8
	vmov	s10, r5
	eor	fp, fp, r8
	eor	r8, r7, r8
	vmov	r5, s14
	eor	r9, r9, r3
	eor	r7, r7, r10
	vmov	s12, r9
	eor	r5, r5, r8
	vmov	r9, s2
	eor	r9, r9, lr
	vmov	s2, r0
	vmov	r0, s4
	vmov	s4, fp
	eor	r0, r0, lr
	vmov	fp, s1
	eor	r9, r9, r7
	vmov	s14, r0
	ldr	r0, [ip, #120]
	eor	r0, fp, r0
	eor	fp, fp, r10
	eors	r1, r1, r0
	eors	r1, r1, r2
	vmov	r2, s9
	str	r0, [ip, #120]
	eor	fp, fp, r6
	eors	r2, r2, r0
	eor	fp, fp, r3
	eors	r2, r2, r4
	eor	r2, r2, r10
	ldr	r3, [ip, #76]
	eors	r1, r1, r5
	vmov	r10, s13
	str	r2, [ip, #0]
	str	fp, [ip, #56]
	vmov	r2, s6
	eors	r3, r3, r2
	eor	r10, r3, r10
	eor	r9, r9, r10
	str	r3, [ip, #76]
	str	r9, [ip, #52]
	vmov	r9, s8
	eor	fp, r9, r3
	eor	fp, fp, r5
	ldr	r5, [ip, #68]
	str	fp, [ip, #4]
	eor	r5, r5, r9
	str	r5, [ip, #68]
	vmov	fp, s5
	vmov	r9, s15
	eors	r4, r4, r5
	eor	r3, r3, r9
	eor	lr, r3, lr
	eor	r2, r2, r9
	eors	r2, r2, r0
	eor	lr, r6, lr
	eor	fp, fp, r3
	eors	r3, r3, r0
	eor	fp, fp, r7
	eors	r2, r2, r6
	eors	r2, r2, r7
	str	r2, [ip, #12]
	str	fp, [ip, #28]
	vmov	fp, s7
	eor	fp, fp, r5
	eor	fp, fp, r8
	vmov	r8, s14
	eor	r8, r8, r4
	str	r8, [ip, #16]
	eor	fp, fp, lr
	vmov	r8, s4
	eor	r8, r8, lr
	str	r8, [ip, #32]
	str	fp, [ip, #8]
	vmov	r8, s2
	eor	r8, r8, r3
	eor	r8, r8, r4
	vmov	r4, s0
	str	r8, [ip, #36]
	eors	r3, r3, r4
	vmov	r8, s3
	eor	r8, r8, r3
	str	r8, [ip, #24]
	vmov	r8, s12
	eor	r8, r8, r3
	ldr	r3, [ip, #60]
	str	r8, [ip, #48]
	eors	r3, r3, r4
	vmov	r4, s11
	eors	r3, r3, r4
	eors	r3, r3, r5
	eor	r5, r9, r5
	eor	r3, r3, r10
	eors	r1, r1, r5
	str	r1, [ip, #44]
	vmov	r1, s10
	eors	r1, r1, r5
	str	r3, [ip, #60]
	str	r1, [ip, #20]
	add	ip, ip, #128
	ldr	r5, [ip, #104]
	ldr	r6, [ip, #108]
	ldr	r7, [ip, #112]
	ldr	r8, [ip, #116]
	vmov	s0, r5
	vmov	s1, r8
	vmov	s3, r6
	ldr	lr, [ip, #68]
	ldr	r3, [ip, #96]
	ldr	r4, [ip, #100]
	ldr	r10, [ip, #36]
	ldr	r9, [ip, #32]
	vmov	s4, lr
	eor	r9, r3, r9
	eor	r4, r10, r4
	ldr	r1, [ip, #80]
	ldr	r5, [ip, #84]
	ldr	r0, [ip, #16]
	ldr	fp, [ip, #20]
	eors	r1, r1, r0
	eor	r5, fp, r5
	ldr	r8, [ip, #28]
	str	r5, [ip, #84]
	vmov	s2, r5
	ldr	fp, [ip, #8]
	ldr	r5, [ip, #12]
	ldr	lr, [ip, #72]
	ldr	r2, [ip, #76]
	eor	fp, fp, lr
	eors	r5, r5, r2
	str	fp, [ip, #72]
	eor	lr, lr, r1
	vmov	s5, lr
	ldr	r6, [ip, #60]
	ldr	r0, [ip, #124]
	eor	fp, r9, fp
	eors	r6, r6, r0
	str	r9, [ip, #96]
	eor	r9, r1, r9
	str	r1, [ip, #80]
	eors	r1, r1, r5
	eors	r3, r3, r1
	vmov	s7, r3
	vmov	s6, r9
	eor	r10, r10, r6
	vmov	s8, r10
	ldr	r10, [ip, #48]
	ldr	r9, [ip, #52]
	ldr	r3, [ip, #56]
	eor	r10, r7, r10
	eors	r0, r0, r4
	str	r4, [ip, #100]
	str	r5, [ip, #76]
	vmov	s9, r5
	str	r6, [ip, #124]
	eor	r5, r4, r6
	eors	r6, r6, r3
	vmov	s10, r6
	ldr	r6, [ip, #92]
	ldr	lr, [ip, #88]
	eor	r6, r8, r6
	eor	r0, r0, r10
	eors	r0, r0, r6
	vmov	s11, r0
	str	r10, [ip, #112]
	ldr	r0, [ip, #44]
	vmov	r8, s3
	eor	r0, r0, r8
	vmov	s12, r10
	eor	r10, r0, r1
	str	r6, [ip, #92]
	str	r0, [ip, #108]
	eor	r4, r4, r10
	vmov	s13, r10
	ldr	r10, [ip, #120]
	eor	r10, r10, r3
	eor	r4, r10, r4
	eors	r7, r7, r4
	str	r7, [ip, #48]
	eor	r2, r2, r10
	str	r10, [ip, #120]
	vmov	s14, r10
	ldr	r10, [ip, #24]
	ldr	r3, [ip, #0]
	eor	r10, lr, r10
	eors	r2, r2, r5
	eor	lr, lr, r6
	vmov	r7, s2
	eor	lr, lr, r7
	eor	lr, lr, r4
	eors	r7, r7, r5
	str	r10, [ip, #88]
	str	lr, [ip, #24]
	vmov	r4, s4
	eor	lr, r4, r5
	vmov	r4, s1
	eor	r9, r9, r4
	vmov	s2, lr
	eor	lr, r4, r0
	eor	lr, lr, r7
	eor	r6, r6, r9
	vmov	r4, s0
	eor	r8, r8, r6
	eor	r8, r8, r7
	vmov	s1, r8
	ldr	r8, [ip, #40]
	vmov	s0, r6
	eor	r8, r4, r8
	vmov	s3, r7
	vmov	r7, s12
	eors	r4, r4, r7
	vmov	r6, s9
	eor	r4, r4, r10
	eor	r10, r8, r10
	eor	r7, r7, r10
	str	r9, [ip, #116]
	eor	lr, lr, fp
	eor	r6, r8, r6
	eor	lr, lr, r6
	str	lr, [ip, #52]
	vmov	lr, s8
	eor	lr, lr, r7
	eor	lr, lr, r1
	ldr	r1, [ip, #28]
	str	r8, [ip, #104]
	eor	r1, r1, r10
	eors	r1, r1, r5
	eor	r1, r1, fp
	vmov	r5, s13
	eors	r1, r1, r5
	str	r1, [ip, #28]
	ldr	r5, [ip, #20]
	eor	lr, lr, fp
	eors	r0, r0, r7
	vmov	r1, s7
	eor	r5, r5, r8
	ldr	r8, [ip, #64]
	eor	fp, fp, r0
	eor	r8, r3, r8
	vmov	r10, s10
	eor	r2, r2, r8
	eor	r10, r10, r8
	eor	r10, r10, r9
	eors	r2, r2, r7
	eor	r10, r10, fp
	vmov	r7, s6
	eors	r2, r2, r7
	str	r2, [ip, #12]
	eors	r1, r1, r0
	str	r10, [ip, #56]
	eor	r4, r4, r8
	str	r8, [ip, #64]
	vmov	r2, s0
	eor	r8, r8, r2
	vmov	r2, s3
	eors	r4, r4, r2
	str	r4, [ip, #40]
	eor	r2, r2, r8
	eors	r1, r1, r2
	str	r1, [ip, #32]
	vmov	r1, s2
	eor	r1, r1, r8
	ldr	r4, [ip, #4]
	eors	r1, r1, r6
	str	r1, [ip, #4]
	vmov	r1, s4
	eors	r4, r4, r1
	vmov	r1, s14
	eors	r1, r1, r4
	eor	lr, lr, r1
	vmov	r9, s1
	eor	r9, r9, r1
	eor	r9, r9, r7
	eors	r5, r5, r4
	str	r4, [ip, #68]
	eors	r4, r4, r0
	vmov	r0, s5
	eors	r0, r0, r4
	eor	r5, r5, r8
	eors	r0, r0, r2
	str	r0, [ip, #8]
	vmov	r0, s11
	eors	r0, r0, r1
	eors	r0, r0, r6
	eors	r3, r3, r1
	str	r0, [ip, #60]
	ldr	r0, [ip, #16]
	eor	r3, r3, fp
	eors	r0, r0, r4
	str	lr, [ip, #36]
	str	r9, [ip, #44]
	str	r5, [ip, #20]
	str	r0, [ip, #16]
	str	r3, [ip, #0]
	add	ip, ip, #128
	ldr	r2, [ip, #12]
	ldr	r10, [ip, #44]
	ldr	fp, [ip, #48]
	ldr	lr, [ip, #52]
	vmov	s0, fp
	ldr	r1, [ip, #72]
	vmov	s1, r2
	vmov	s2, r1
	ldr	r1, [ip, #80]
	ldr	r3, [ip, #84]
	ldr	r4, [ip, #20]
	ldr	r5, [ip, #24]
	ldr	r6, [ip, #28]
	ldr	r7, [ip, #32]
	ldr	r8, [ip, #36]
	vmov	s4, r10
	vmov	s3, r1
	ldr	fp, [ip, #96]
	ldr	r9, [ip, #100]
	eor	r7, r7, fp
	eor	r9, r9, r8
	ldr	r10, [ip, #92]
	vmov	s5, lr
	ldr	lr, [ip, #104]
	eor	r10, r6, r10
	vmov	s6, lr
	ldr	lr, [ip, #120]
	eor	r8, r5, r9
	ldr	r1, [ip, #88]
	vmov	s7, lr
	eors	r5, r5, r1
	vmov	s8, r8
	ldr	r8, [ip, #0]
	ldr	r0, [ip, #4]
	ldr	r2, [ip, #68]
	eors	r4, r4, r3
	eors	r0, r0, r2
	vmov	s9, r3
	eor	r6, r8, r7
	vmov	s11, r6
	str	r7, [ip, #96]
	vmov	s10, r7
	ldr	lr, [ip, #124]
	str	r10, [ip, #92]
	str	r9, [ip, #100]
	str	r4, [ip, #84]
	str	r0, [ip, #68]
	str	r5, [ip, #88]
	vmov	r3, s5
	ldr	r1, [ip, #116]
	ldr	r7, [ip, #40]
	eors	r1, r1, r3
	vmov	r6, s6
	eors	r7, r7, r6
	eor	r3, r7, r10
	str	r1, [ip, #116]
	str	r7, [ip, #104]
	vmov	s12, r7
	eor	r7, lr, r9
	eors	r7, r7, r1
	eors	r7, r7, r3
	vmov	s13, r3
	ldr	r3, [ip, #64]
	eors	r7, r7, r0
	eor	r8, r8, r3
	vmov	s14, r0
	str	r8, [ip, #64]
	vmov	r0, s4
	ldr	r3, [ip, #108]
	eors	r3, r3, r0
	eors	r6, r6, r3
	eors	r6, r6, r4
	vmov	s6, r6
	vmov	r0, s3
	eor	r6, r0, r3
	eor	r6, r6, r8
	vmov	s15, r6
	eor	r8, r5, r8
	eor	r1, r1, r8
	ldr	r6, [ip, #16]
	vmov	s3, r1
	eors	r6, r6, r0
	ldr	r0, [ip, #60]
	str	r3, [ip, #108]
	eor	lr, lr, r0
	str	lr, [ip, #124]
	str	r6, [ip, #80]
	vmov	r1, s1
	ldr	r0, [ip, #76]
	eors	r0, r0, r1
	eor	fp, fp, r0
	eor	fp, fp, r10
	eor	fp, fp, r9
	ldr	r10, [ip, #36]
	eor	fp, fp, r4
	eor	r10, r10, r0
	eor	r10, r10, r5
	eor	r10, r10, lr
	vmov	r5, s5
	eor	r5, r5, lr
	eor	r9, r9, lr
	vmov	s5, r5
	str	r0, [ip, #76]
	eors	r2, r2, r0
	eors	r0, r0, r3
	eors	r7, r7, r0
	str	r7, [ip, #60]
	vmov	r1, s14
	ldr	r7, [ip, #112]
	vmov	lr, s0
	eor	r7, r7, lr
	ldr	lr, [ip, #28]
	eor	r10, r10, r6
	eor	lr, lr, r3
	str	r7, [ip, #112]
	eors	r1, r1, r7
	vmov	r5, s7
	vmov	s14, r0
	eor	r0, r5, r3
	eors	r0, r0, r7
	vmov	r3, s3
	eor	r0, r0, r8
	eor	lr, lr, r9
	vmov	s3, lr
	eors	r7, r7, r3
	vmov	r8, s6
	eor	r8, r8, r7
	str	r8, [ip, #40]
	vmov	r8, s13
	eor	r3, r8, r3
	vmov	lr, s9
	eor	lr, lr, r3
	str	lr, [ip, #20]
	eors	r7, r7, r6
	vmov	lr, s15
	eor	r8, r8, r1
	eor	lr, lr, r8
	str	lr, [ip, #16]
	vmov	lr, s11
	eor	lr, lr, r8
	vmov	s6, lr
	ldr	lr, [ip, #56]
	eor	lr, lr, r5
	vmov	r5, s4
	eor	fp, fp, lr
	eor	fp, fp, r7
	eors	r5, r5, r4
	str	fp, [ip, #32]
	eors	r5, r5, r6
	eor	r5, r5, r8
	str	r5, [ip, #44]
	vmov	s4, r8
	str	lr, [ip, #120]
	vmov	s7, lr
	ldr	r5, [ip, #8]
	vmov	fp, s2
	eor	r5, r5, fp
	vmov	r8, s8
	eors	r2, r2, r5
	eor	r8, r8, r5
	vmov	lr, s12
	eor	r2, r2, r9
	eor	fp, fp, lr
	eor	fp, fp, r7
	eors	r2, r2, r3
	str	r5, [ip, #72]
	vmov	r7, s10
	eors	r5, r5, r7
	eors	r0, r0, r5
	eor	r10, r10, r5
	eor	r10, r10, r1
	str	r0, [ip, #56]
	eors	r4, r4, r5
	str	r2, [ip, #4]
	vmov	r1, s14
	eor	r2, r1, r9
	eor	fp, fp, r2
	vmov	r0, s3
	eor	lr, lr, r4
	eor	r0, r0, lr
	str	r0, [ip, #28]
	vmov	r0, s0
	eors	r0, r0, r7
	eors	r0, r0, r6
	eors	r0, r0, r2
	str	r0, [ip, #48]
	vmov	r0, s7
	str	r10, [ip, #36]
	eor	r8, r8, r6
	eors	r1, r1, r0
	vmov	r2, s5
	eors	r2, r2, r1
	eor	r2, r2, lr
	str	r2, [ip, #52]
	vmov	r2, s6
	eors	r2, r2, r1
	eor	r8, r8, r1
	vmov	r1, s1
	eors	r1, r1, r0
	str	fp, [ip, #8]
	str	r2, [ip, #0]
	eor	r1, r1, r9
	vmov	r0, s4
	eors	r1, r1, r0
	eors	r1, r1, r4
	str	r8, [ip, #24]
	str	r1, [ip, #12]
	add	ip, ip, #128
	ldr	r8, [ip, #16]
	ldr	r5, [ip, #28]
	vmov	s3, r8
	vmov	s2, r5
	ldr	r10, [ip, #48]
	ldr	r2, [ip, #68]
	ldr	r3, [ip, #72]
	vmov	s5, r10
	ldr	r0, [ip, #60]
	ldr	r6, [ip, #124]
	ldr	r9, [ip, #96]
	eors	r6, r6, r0
	ldr	r0, [ip, #56]
	ldr	r5, [ip, #32]
	ldr	r8, [ip, #36]
	ldr	r1, [ip, #40]
	ldr	fp, [ip, #104]
	ldr	lr, [ip, #108]
	eor	fp, fp, r1
	vmov	s0, r0
	ldr	r0, [ip, #20]
	ldr	r1, [ip, #4]
	vmov	s1, r0
	eors	r2, r2, r1
	eor	r9, r9, r5
	ldr	r1, [ip, #100]
	ldr	r7, [ip, #88]
	eor	r1, r1, r8
	ldr	r0, [ip, #24]
	ldr	r4, [ip, #116]
	eors	r7, r7, r0
	ldr	r10, [ip, #52]
	ldr	r0, [ip, #8]
	eor	r4, r4, r10
	eors	r3, r3, r0
	str	r6, [ip, #124]
	vmov	s4, r6
	ldr	r6, [ip, #44]
	ldr	r10, [ip, #0]
	eor	lr, lr, r6
	eor	r0, r9, lr
	ldr	r8, [ip, #64]
	vmov	r6, s4
	eor	r8, r8, r10
	eor	r5, r1, r6
	eors	r6, r6, r3
	vmov	s8, r6
	vmov	s10, r0
	str	fp, [ip, #104]
	vmov	s6, fp
	str	r7, [ip, #88]
	str	r4, [ip, #116]
	ldr	fp, [ip, #12]
	str	r3, [ip, #72]
	str	r2, [ip, #68]
	str	r9, [ip, #96]
	str	lr, [ip, #108]
	str	r1, [ip, #100]
	vmov	s4, r8
	str	r8, [ip, #64]
	eor	r10, r8, r7
	eor	r8, r3, r5
	vmov	s11, r5
	vmov	s7, r8
	eor	r7, r7, r8
	ldr	r8, [ip, #80]
	vmov	r6, s3
	eor	r8, r8, r6
	eor	r6, r2, r8
	vmov	s9, r6
	ldr	r6, [ip, #120]
	vmov	r0, s0
	eors	r6, r6, r0
	str	r8, [ip, #80]
	str	r6, [ip, #120]
	vmov	r5, s1
	ldr	r0, [ip, #84]
	vmov	s13, r4
	eors	r0, r0, r5
	str	r0, [ip, #84]
	vmov	r5, s6
	vmov	s12, r0
	eor	r0, r5, r4
	eor	r5, r8, r4
	vmov	s14, r0
	ldr	r4, [ip, #92]
	vmov	r0, s2
	eors	r4, r4, r0
	eor	r8, r4, r8
	eor	r8, r8, r3
	ldr	r3, [ip, #76]
	str	r4, [ip, #92]
	eor	r3, r3, fp
	eor	fp, r3, r6
	eor	r1, r1, fp
	eor	r1, lr, r1
	eor	r6, r9, r6
	eor	r8, r8, r1
	eor	r9, r9, fp
	ldr	fp, [ip, #24]
	eor	r0, r10, r5
	eor	r8, r8, fp
	str	r8, [ip, #24]
	str	r3, [ip, #76]
	eors	r1, r1, r2
	eor	r8, r3, r7
	vmov	fp, s11
	eor	r3, r3, fp
	eors	r3, r3, r5
	vmov	r5, s10
	eors	r3, r3, r5
	vmov	r5, s5
	eors	r3, r3, r5
	str	r3, [ip, #48]
	ldr	r3, [ip, #112]
	vmov	s5, r7
	eors	r3, r3, r5
	eor	lr, lr, r3
	eor	r6, r6, lr
	vmov	r7, s0
	vmov	s0, r2
	str	r3, [ip, #112]
	vmov	r5, s8
	eor	r6, r6, r10
	eors	r6, r6, r5
	eors	r6, r6, r7
	str	r6, [ip, #56]
	vmov	r6, s9
	eor	r7, r3, r6
	eor	r7, r7, r8
	ldr	fp, [ip, #36]
	ldr	r2, [ip, #40]
	eor	r7, r7, fp
	str	r7, [ip, #36]
	vmov	r7, s12
	eors	r3, r3, r7
	eor	r10, r10, r3
	vmov	fp, s14
	eor	r10, r10, fp
	eor	r10, r10, r2
	str	r10, [ip, #40]
	eor	r2, r4, r0
	eor	r3, r9, r3
	eors	r2, r2, r3
	ldr	r10, [ip, #32]
	eor	r2, r2, r10
	str	r2, [ip, #32]
	eor	r2, r7, lr
	eors	r6, r6, r2
	eor	r2, r9, r2
	eors	r2, r2, r5
	eor	r2, r2, fp
	ldr	r5, [ip, #52]
	vmov	r10, s7
	eors	r2, r2, r5
	str	r2, [ip, #52]
	vmov	r5, s6
	eor	r2, r4, r6
	eors	r4, r4, r5
	eor	r5, r5, lr
	eor	r5, r5, r10
	vmov	r10, s13
	eor	r10, r10, r4
	vmov	fp, s4
	eor	fp, fp, r4
	eor	r1, r1, r10
	eor	fp, fp, r6
	eor	r10, r10, r8
	vmov	r6, s0
	eor	lr, r4, lr
	eors	r6, r6, r4
	vmov	r8, s11
	eor	r6, r6, r8
	eors	r6, r6, r3
	ldr	r3, [ip, #44]
	eors	r7, r7, r4
	eors	r2, r2, r3
	str	r2, [ip, #44]
	ldr	r2, [ip, #4]
	eor	lr, lr, r9
	eor	r10, r10, r2
	ldr	r2, [ip, #60]
	str	r10, [ip, #4]
	eors	r1, r1, r2
	str	r1, [ip, #60]
	ldr	r1, [ip, #0]
	eors	r5, r5, r0
	eor	lr, lr, r1
	vmov	r1, s3
	eor	fp, fp, r1
	vmov	r1, s5
	eors	r7, r7, r1
	vmov	r1, s10
	eors	r7, r7, r1
	ldr	r1, [ip, #12]
	eors	r4, r4, r0
	eors	r6, r6, r1
	vmov	r0, s2
	eors	r7, r7, r0
	ldr	r0, [ip, #8]
	str	lr, [ip, #0]
	eors	r5, r5, r0
	vmov	r0, s1
	eors	r4, r4, r0
	str	fp, [ip, #16]
	str	r6, [ip, #12]
	str	r5, [ip, #8]
	str	r7, [ip, #28]
	str	r4, [ip, #20]
	add	ip, ip, #128
	ldr	r1, [ip, #52]
	ldr	r2, [ip, #56]
	ldr	r3, [ip, #60]
	ldr	r0, [ip, #124]
	ldr	r10, [ip, #20]
	vmov	s0, r2
	vmov	s1, r1
	ldr	r1, [ip, #4]
	vmov	s3, r10
	vmov	s2, r1
	eors	r0, r0, r3
	ldr	r8, [ip, #12]
	ldr	r9, [ip, #16]
	ldr	r5, [ip, #76]
	ldr	r6, [ip, #80]
	eor	r5, r5, r8
	eor	r6, r6, r9
	ldr	lr, [ip, #104]
	ldr	r4, [ip, #108]
	ldr	r1, [ip, #40]
	ldr	r7, [ip, #44]
	eor	lr, lr, r1
	eors	r4, r4, r7
	ldr	fp, [ip, #100]
	ldr	r2, [ip, #36]
	ldr	r10, [ip, #96]
	eor	fp, fp, r2
	ldr	r2, [ip, #32]
	eor	r7, fp, r5
	eor	r10, r10, r2
	ldr	r2, [ip, #8]
	eors	r7, r7, r6
	vmov	s4, r2
	vmov	s7, r7
	str	r0, [ip, #124]
	str	fp, [ip, #100]
	str	r6, [ip, #80]
	str	r4, [ip, #108]
	str	r10, [ip, #96]
	str	r5, [ip, #76]
	ldr	r2, [ip, #28]
	ldr	r8, [ip, #92]
	str	lr, [ip, #104]
	eor	r8, r8, r2
	str	r8, [ip, #92]
	ldr	r1, [ip, #84]
	vmov	r9, s3
	eor	r1, r1, r9
	eor	r9, fp, r8
	vmov	s6, r8
	vmov	s5, fp
	eor	r2, r5, r4
	eor	r2, r2, r9
	str	r1, [ip, #84]
	ldr	fp, [ip, #68]
	vmov	r7, s2
	eor	fp, fp, r7
	str	fp, [ip, #68]
	eor	fp, lr, fp
	eor	r7, lr, r0
	eor	r2, r2, fp
	eors	r2, r2, r3
	str	r2, [ip, #60]
	eor	lr, lr, r1
	eor	r0, r0, fp
	vmov	s9, lr
	ldr	r8, [ip, #48]
	vmov	r3, s1
	ldr	r2, [ip, #116]
	vmov	s8, r0
	eors	r2, r2, r3
	eor	r0, r5, r2
	ldr	r3, [ip, #112]
	str	r2, [ip, #116]
	eor	r3, r3, r8
	eor	lr, r1, r9
	eors	r1, r1, r3
	vmov	s11, r9
	vmov	s10, r1
	eor	r1, r4, r10
	vmov	r9, s7
	eor	r9, r9, r1
	eor	r9, r9, r8
	eor	r10, r3, r10
	str	r9, [ip, #48]
	eor	r10, r10, r7
	str	r3, [ip, #112]
	eors	r0, r0, r7
	eors	r6, r6, r3
	ldr	r8, [ip, #120]
	vmov	r9, s0
	eor	r8, r8, r9
	eor	r10, r10, lr
	eor	r3, r3, r8
	vmov	r9, s6
	eor	r3, r3, r9
	eors	r3, r3, r1
	str	r8, [ip, #120]
	eor	r3, r3, fp
	ldr	r9, [ip, #0]
	eor	r3, r3, r9
	str	r3, [ip, #0]
	ldr	r3, [ip, #64]
	eor	r3, r3, r9
	eor	r9, r4, r6
	eor	r0, r0, r9
	eor	fp, fp, r9
	eor	r9, lr, fp
	vmov	s6, r0
	ldr	r0, [ip, #44]
	str	r3, [ip, #64]
	eor	r9, r9, r0
	str	r9, [ip, #44]
	eors	r2, r2, r3
	eor	fp, r3, fp
	ldr	r0, [ip, #16]
	ldr	r9, [ip, #72]
	eor	fp, fp, r0
	str	fp, [ip, #16]
	eor	r0, r5, r8
	eors	r0, r0, r6
	eor	r0, r0, lr
	vmov	fp, s4
	eor	r9, r9, fp
	eor	r5, r5, r9
	eor	r8, r8, r5
	eors	r6, r6, r5
	str	r9, [ip, #72]
	eor	r3, r9, r3
	vmov	lr, s11
	eor	r9, r9, r1
	eor	r9, r9, lr
	eor	r9, r9, r7
	ldr	r7, [ip, #28]
	eor	r10, r10, r8
	eor	r9, r9, r7
	str	r9, [ip, #28]
	ldr	r7, [ip, #12]
	eors	r5, r5, r1
	eor	r10, r10, r7
	vmov	r7, s9
	eors	r5, r5, r7
	vmov	r9, s1
	eor	r5, r5, r9
	str	r5, [ip, #52]
	str	r10, [ip, #12]
	vmov	r5, s3
	eors	r7, r7, r2
	eors	r7, r7, r5
	str	r7, [ip, #20]
	ldr	r7, [ip, #88]
	ldr	r5, [ip, #24]
	vmov	r9, s5
	eors	r7, r7, r5
	eors	r1, r1, r7
	eor	lr, r7, lr
	eor	r9, r9, r7
	eor	lr, lr, r2
	eors	r2, r2, r1
	eor	r4, r4, r9
	eor	r4, r4, r8
	eors	r4, r4, r5
	eors	r6, r6, r1
	eors	r3, r3, r1
	vmov	r1, s0
	eors	r3, r3, r1
	vmov	r1, s8
	str	r3, [ip, #56]
	vmov	r3, s10
	str	r7, [ip, #88]
	eor	lr, lr, r1
	eors	r6, r6, r1
	vmov	r1, s6
	eor	r1, r1, r9
	eor	r1, r1, fp
	str	r1, [ip, #8]
	eors	r3, r3, r2
	eors	r0, r0, r2
	ldr	r2, [ip, #36]
	ldr	r1, [ip, #32]
	eors	r6, r6, r2
	vmov	r2, s2
	eor	lr, lr, r2
	eors	r0, r0, r1
	str	r0, [ip, #32]
	ldr	r0, [ip, #40]
	str	r6, [ip, #36]
	eors	r3, r3, r0
	str	lr, [ip, #4]
	str	r4, [ip, #24]
	str	r3, [ip, #40]
	add	ip, ip, #128
	ldr	r4, [ip, #4]
	ldr	r5, [ip, #8]
	ldr	r6, [ip, #12]
	ldr	r7, [ip, #16]
	ldr	r8, [ip, #20]
	ldr	r9, [ip, #24]
	ldr	r10, [ip, #28]
	ldr	fp, [ip, #32]
	ldr	lr, [ip, #36]
	vmov	s1, fp
	vmov	s5, r6
	vmov	s2, r10
	vmov	s0, r9
	ldr	fp, [ip, #44]
	ldr	r10, [ip, #40]
	ldr	r0, [ip, #120]
	ldr	r1, [ip, #80]
	ldr	r2, [ip, #84]
	ldr	r3, [ip, #108]
	ldr	r9, [ip, #112]
	eor	r3, r3, fp
	eors	r1, r1, r7
	ldr	r7, [ip, #48]
	vmov	s4, lr
	str	r1, [ip, #80]
	eor	r9, r9, r7
	ldr	lr, [ip, #68]
	ldr	fp, [ip, #72]
	ldr	r6, [ip, #76]
	eor	fp, fp, r5
	eor	r2, r2, r8
	vmov	s11, r9
	ldr	r7, [ip, #100]
	str	r2, [ip, #84]
	eor	lr, lr, r4
	str	r9, [ip, #112]
	str	fp, [ip, #72]
	vmov	s8, fp
	ldr	fp, [ip, #52]
	str	r3, [ip, #108]
	vmov	s3, r3
	ldr	r3, [ip, #104]
	eor	r2, r9, r2
	ldr	r5, [ip, #124]
	vmov	s9, fp
	eor	r3, r3, r10
	str	r3, [ip, #104]
	ldr	fp, [ip, #56]
	ldr	r10, [ip, #60]
	str	lr, [ip, #68]
	eor	r0, r0, fp
	vmov	s6, r3
	str	r0, [ip, #120]
	vmov	s7, r10
	vmov	r4, s7
	eors	r5, r5, r4
	str	r5, [ip, #124]
	vmov	fp, s5
	eor	r6, r6, fp
	vmov	fp, s4
	eor	r7, r7, fp
	vmov	r9, s9
	str	r7, [ip, #100]
	ldr	r3, [ip, #64]
	ldr	r10, [ip, #0]
	eor	fp, r6, lr
	eor	r3, r3, r10
	str	r3, [ip, #64]
	vmov	s14, r7
	eor	lr, lr, r1
	eor	r10, r6, lr
	str	r6, [ip, #76]
	vmov	s10, r10
	vmov	s12, lr
	ldr	r10, [ip, #116]
	vmov	lr, s3
	eor	r10, r10, r9
	eor	r1, r10, r1
	str	r10, [ip, #116]
	vmov	s3, r10
	eor	r9, r7, r5
	eor	r5, lr, r5
	eors	r5, r5, r3
	vmov	s13, r5
	vmov	r5, s6
	eor	r7, r5, r3
	eors	r3, r3, r2
	eors	r7, r7, r1
	eor	r7, r7, r8
	str	r7, [ip, #20]
	vmov	r8, s2
	ldr	r7, [ip, #92]
	vmov	s6, r3
	eor	r7, r7, r8
	str	r7, [ip, #92]
	eor	r8, lr, r5
	eors	r0, r0, r7
	eor	fp, fp, r0
	eor	lr, r6, lr
	eor	r5, r5, r9
	eor	r9, r8, r9
	eor	fp, fp, r9
	eor	fp, fp, r4
	eor	r6, r10, r6
	vmov	r4, s8
	str	fp, [ip, #60]
	eors	r6, r6, r4
	vmov	fp, s14
	vmov	s7, r9
	eor	r4, r7, fp
	eors	r6, r6, r2
	eors	r4, r4, r2
	eor	r7, r10, r7
	eor	fp, fp, lr
	vmov	r10, s12
	eor	r4, r4, r10
	eor	r10, r8, r10
	eor	r10, r10, r3
	ldr	r3, [ip, #44]
	eors	r4, r4, r3
	str	r4, [ip, #44]
	ldr	r3, [ip, #16]
	eor	r10, r10, r3
	str	r10, [ip, #16]
	vmov	r3, s11
	eor	r4, r3, r0
	eor	r3, r3, r9
	vmov	r10, s10
	ldr	r9, [ip, #96]
	eor	r10, r10, r3
	vmov	s10, r10
	vmov	r10, s1
	eor	r9, r9, r10
	str	r9, [ip, #96]
	eor	r8, r9, r8
	eor	r2, r9, r2
	eor	r4, r4, r8
	eors	r2, r2, r0
	eors	r2, r2, r5
	eor	r6, r6, r8
	vmov	r8, s9
	eor	r6, r6, r8
	str	r6, [ip, #52]
	ldr	r6, [ip, #0]
	eors	r4, r4, r6
	str	r4, [ip, #0]
	vmov	r4, s5
	eors	r2, r2, r4
	ldr	r4, [ip, #48]
	str	r2, [ip, #12]
	eor	r2, r9, r1
	eor	r2, r2, fp
	vmov	r6, s7
	eors	r2, r2, r4
	vmov	r4, s0
	eor	fp, r0, fp
	eors	r0, r0, r1
	str	r2, [ip, #48]
	ldr	r2, [ip, #88]
	eor	r0, r0, lr
	eors	r2, r2, r4
	eors	r1, r1, r2
	eors	r7, r7, r2
	eors	r7, r7, r5
	str	r2, [ip, #88]
	eors	r1, r1, r3
	ldr	r3, [ip, #8]
	eor	r9, r2, r9
	ldr	r5, [ip, #4]
	eors	r1, r1, r3
	eors	r7, r7, r5
	vmov	r3, s8
	str	r7, [ip, #4]
	vmov	r5, s6
	str	r1, [ip, #8]
	eors	r2, r2, r3
	eor	r3, r3, r9
	eor	fp, fp, r2
	eor	r5, r9, r5
	vmov	r1, s3
	eor	fp, fp, r4
	str	fp, [ip, #24]
	eors	r0, r0, r5
	eor	r0, r0, r10
	str	r0, [ip, #32]
	ldr	r0, [ip, #56]
	eors	r1, r1, r5
	vmov	r5, s10
	eors	r5, r5, r2
	vmov	r2, s13
	eors	r2, r2, r3
	eors	r6, r6, r3
	vmov	r3, s2
	eors	r2, r2, r0
	eors	r6, r6, r3
	vmov	r0, s4
	eors	r5, r5, r0
	ldr	r0, [ip, #40]
	str	r5, [ip, #36]
	eors	r1, r1, r0
	str	r1, [ip, #40]
	str	r6, [ip, #28]
	str	r2, [ip, #56]
	add	ip, ip, #128
	ldr	r0, [ip, #88]
	ldr	r1, [ip, #24]
	ldr	r2, [ip, #108]
	ldr	r9, [ip, #112]
	eors	r0, r0, r1
	ldr	r3, [ip, #44]
	ldr	r10, [ip, #48]
	eors	r2, r2, r3
	eor	r9, r9, r10
	str	r0, [ip, #88]
	ldr	r4, [ip, #40]
	ldr	r5, [ip, #104]
	ldr	r6, [ip, #20]
	ldr	r7, [ip, #84]
	eors	r5, r5, r4
	eors	r7, r7, r6
	eor	r8, r7, r5
	eor	r8, r8, r2
	vmov	s3, r7
	eor	r8, r8, r9
	ldr	lr, [ip, #4]
	ldr	fp, [ip, #68]
	ldr	r7, [ip, #72]
	eor	fp, fp, lr
	ldr	r3, [ip, #64]
	ldr	r10, [ip, #0]
	ldr	r6, [ip, #80]
	eor	r3, r3, r10
	ldr	r10, [ip, #16]
	eor	r4, r3, fp
	eor	r6, r6, r10
	vmov	s0, fp
	eor	fp, r4, r6
	eor	fp, fp, r0
	eor	fp, fp, r8
	eor	r10, r10, fp
	str	r10, [ip, #16]
	vmov	s2, r3
	ldr	r8, [ip, #100]
	ldr	r10, [ip, #36]
	ldr	fp, [ip, #12]
	eor	r8, r8, r10
	ldr	r10, [ip, #76]
	ldr	r3, [ip, #116]
	eor	r10, r10, fp
	eor	fp, r10, r8
	eor	fp, fp, r5
	eor	fp, fp, r2
	eor	fp, fp, r9
	vmov	s1, r9
	ldr	r9, [ip, #52]
	ldr	r1, [ip, #60]
	eor	r3, r3, r9
	ldr	r9, [ip, #124]
	eor	fp, fp, r3
	eor	r9, r9, r1
	ldr	r1, [ip, #8]
	vmov	s4, r2
	eors	r7, r7, r1
	eor	r2, r4, r7
	eors	r2, r2, r6
	eor	fp, fp, r9
	eors	r2, r2, r0
	eor	r2, r2, fp
	eors	r1, r1, r2
	str	r1, [ip, #8]
	eor	r1, r4, r10
	eor	r4, r4, r8
	eors	r4, r4, r5
	eors	r4, r4, r3
	eors	r1, r1, r0
	ldr	r2, [ip, #92]
	ldr	fp, [ip, #28]
	eor	r4, r4, r9
	eor	r2, r2, fp
	eors	r1, r1, r2
	eors	r1, r1, r4
	eor	lr, lr, r1
	str	lr, [ip, #4]
	vmov	r4, s4
	eor	r1, r2, r8
	eors	r1, r1, r4
	ldr	fp, [ip, #120]
	ldr	lr, [ip, #56]
	vmov	s5, r7
	eor	fp, fp, lr
	eor	lr, r7, r10
	eor	r1, r1, fp
	vmov	s6, lr
	eor	r7, lr, r6
	vmov	lr, s3
	eor	r7, r7, lr
	eors	r7, r7, r2
	eors	r7, r7, r1
	ldr	r1, [ip, #24]
	str	lr, [ip, #84]
	eors	r1, r1, r7
	str	r1, [ip, #24]
	vmov	r1, s2
	eor	r7, r1, r10
	eor	r1, r7, r6
	eor	r1, r1, lr
	eors	r1, r1, r0
	vmov	s8, r6
	vmov	s7, r0
	eor	r7, r7, lr
	str	r8, [ip, #100]
	str	r9, [ip, #124]
	str	r4, [ip, #108]
	str	r2, [ip, #92]
	eors	r1, r1, r2
	ldr	r0, [ip, #96]
	ldr	r6, [ip, #32]
	vmov	s9, r3
	eors	r0, r0, r6
	eors	r1, r1, r0
	eor	r1, r1, r8
	eors	r1, r1, r4
	vmov	r4, s1
	eors	r1, r1, r4
	eors	r1, r1, r3
	eor	r1, r1, fp
	eor	r3, r8, r5
	eor	r3, r3, r9
	eor	r1, r1, r9
	eors	r3, r3, r1
	eors	r6, r6, r3
	str	r6, [ip, #32]
	vmov	r1, s6
	eor	r3, r1, r0
	eor	r3, r3, r8
	eors	r3, r3, r5
	eors	r3, r3, r4
	eor	r3, r3, fp
	eor	r6, r5, r4
	eor	r6, r6, fp
	str	fp, [ip, #120]
	eors	r7, r7, r2
	eor	r3, r3, r9
	eors	r7, r7, r3
	ldr	r3, [ip, #12]
	eor	r6, r6, r9
	eors	r3, r3, r7
	str	r3, [ip, #12]
	vmov	r3, s0
	eor	r7, r3, r10
	eors	r7, r7, r2
	str	r3, [ip, #68]
	eor	r7, r7, r8
	vmov	r1, s4
	eors	r7, r7, r1
	eor	r7, r7, fp
	eors	r6, r6, r7
	ldr	r7, [ip, #60]
	vmov	s10, r10
	eors	r7, r7, r6
	str	r7, [ip, #60]
	vmov	r6, s5
	eor	r7, r3, r6
	eor	r3, r7, r10
	vmov	r10, s8
	vmov	s11, r7
	eor	r3, r3, r10
	vmov	r7, s7
	eors	r3, r3, r7
	eors	r3, r3, r0
	eors	r3, r3, r5
	eors	r3, r3, r1
	eors	r3, r3, r4
	eor	r4, r0, r8
	eor	lr, r4, r1
	eor	lr, lr, fp
	eor	lr, lr, r9
	eor	r3, r3, fp
	eor	lr, lr, r3
	ldr	r3, [ip, #36]
	str	r0, [ip, #96]
	eor	r3, r3, lr
	str	r3, [ip, #36]
	eor	r3, r6, r10
	eors	r3, r3, r7
	eor	lr, r7, r2
	eor	lr, lr, r0
	eor	lr, lr, r8
	eor	lr, lr, r5
	eor	lr, lr, r1
	vmov	s12, r8
	vmov	r8, s9
	vmov	r6, s11
	eors	r3, r3, r2
	eor	lr, lr, r9
	eor	r3, r3, lr
	ldr	lr, [ip, #28]
	vmov	s13, r9
	eor	lr, lr, r3
	vmov	r3, s3
	str	lr, [ip, #28]
	eor	lr, r10, r3
	vmov	r10, s2
	eor	lr, lr, r5
	eor	r9, r10, r3
	eor	r3, r9, r2
	eor	lr, lr, r8
	eor	r3, r3, lr
	ldr	lr, [ip, #20]
	eor	r9, r9, r7
	eor	lr, lr, r3
	eor	r9, r9, r0
	eor	r9, r9, r1
	eor	r9, r9, r8
	str	lr, [ip, #20]
	vmov	r3, s0
	eor	lr, r3, r0
	eor	lr, lr, r5
	vmov	r3, s1
	eor	lr, lr, r1
	eor	lr, lr, r3
	eors	r6, r6, r2
	eor	lr, lr, fp
	eor	r6, r6, lr
	ldr	lr, [ip, #0]
	eor	r9, r9, fp
	eor	lr, lr, r6
	eor	r6, r4, r5
	str	lr, [ip, #0]
	eors	r6, r6, r3
	eor	r6, r6, fp
	eor	r6, r6, r9
	ldr	r9, [ip, #40]
	eor	lr, r5, r1
	eor	r9, r9, r6
	eor	lr, lr, r3
	eors	r4, r4, r3
	str	r9, [ip, #40]
	vmov	r6, s5
	eor	r9, r10, r6
	eor	r9, r9, r7
	eor	r9, r9, r0
	eor	r9, r9, r5
	str	r5, [ip, #104]
	str	r8, [ip, #116]
	vmov	r7, s13
	eor	r9, r9, fp
	eor	lr, lr, r8
	eor	r4, r4, fp
	vmov	fp, s8
	eor	r9, r9, r7
	eor	lr, lr, r7
	eor	lr, lr, r9
	ldr	r9, [ip, #56]
	vmov	r6, s3
	eor	r9, r9, lr
	str	r9, [ip, #56]
	eor	r9, r0, r8
	vmov	lr, s6
	eor	lr, lr, r6
	eor	lr, lr, r5
	eor	lr, lr, r1
	eors	r0, r0, r1
	eor	r0, r0, r8
	eor	r9, r9, r7
	eor	lr, lr, r3
	eor	r9, r9, lr
	ldr	lr, [ip, #52]
	str	r10, [ip, #64]
	eor	lr, lr, r9
	vmov	r9, s10
	str	lr, [ip, #52]
	eor	lr, r9, fp
	eor	lr, lr, r1
	eor	lr, lr, r3
	eor	lr, lr, r8
	eor	r4, r4, lr
	ldr	lr, [ip, #48]
	str	r9, [ip, #76]
	eor	lr, lr, r4
	vmov	r4, s0
	eor	r4, r4, fp
	eors	r4, r4, r6
	eors	r4, r4, r2
	vmov	r2, s12
	eors	r4, r4, r2
	eors	r4, r4, r5
	eors	r4, r4, r1
	eors	r4, r4, r3
	eor	r4, r4, r8
	str	lr, [ip, #48]
	eors	r0, r0, r7
	eors	r4, r4, r7
	eors	r0, r0, r4
	ldr	r1, [ip, #44]
	str	r3, [ip, #112]
	eors	r1, r1, r0
	vmov	r0, s5
	str	r1, [ip, #44]
	str	fp, [ip, #80]
	str	r0, [ip, #72]
	add	ip, ip, #128
	ldr	r7, [ip, #56]
	ldr	fp, [ip, #48]
	ldr	r6, [ip, #52]
	ldr	r10, [ip, #116]
	vmov	s0, r7
	eor	r10, r10, r6
	ldr	r7, [ip, #60]
	vmov	s1, fp
	ldr	r2, [ip, #36]
	vmov	s2, r7
	vmov	s3, r2
	ldr	r4, [ip, #92]
	ldr	r5, [ip, #96]
	ldr	lr, [ip, #28]
	ldr	r7, [ip, #32]
	eor	r4, r4, lr
	eors	r5, r5, r7
	ldr	r7, [ip, #20]
	ldr	fp, [ip, #24]
	ldr	r3, [ip, #88]
	vmov	s4, r7
	eor	r3, r3, fp
	ldr	r1, [ip, #80]
	ldr	r7, [ip, #16]
	ldr	r8, [ip, #108]
	eors	r1, r1, r7
	ldr	r9, [ip, #44]
	ldr	r0, [ip, #76]
	eor	r8, r8, r9
	ldr	r9, [ip, #12]
	str	r8, [ip, #108]
	eor	r0, r0, r9
	str	r5, [ip, #96]
	ldr	r2, [ip, #40]
	str	r10, [ip, #116]
	str	r0, [ip, #76]
	str	r1, [ip, #80]
	str	r4, [ip, #92]
	str	r3, [ip, #88]
	ldr	r9, [ip, #8]
	ldr	r7, [ip, #72]
	ldr	r6, [ip, #124]
	eor	r7, r7, r9
	vmov	r9, s2
	eor	r6, r6, r9
	eor	r9, r8, r1
	eors	r1, r1, r0
	vmov	s5, r1
	eor	lr, r5, r9
	vmov	s6, r9
	vmov	s8, lr
	ldr	lr, [ip, #104]
	str	r7, [ip, #72]
	eor	lr, lr, r2
	str	r6, [ip, #124]
	vmov	s7, r7
	eor	r9, r5, r7
	ldr	r1, [ip, #112]
	vmov	fp, s1
	eor	r1, r1, fp
	str	r1, [ip, #112]
	ldr	fp, [ip, #4]
	ldr	r2, [ip, #68]
	ldr	r7, [ip, #0]
	eor	r2, r2, fp
	eor	fp, r2, r1
	str	lr, [ip, #104]
	str	r2, [ip, #68]
	vmov	s9, r2
	ldr	r2, [ip, #64]
	vmov	s12, fp
	eors	r2, r2, r7
	eors	r5, r5, r2
	eors	r5, r5, r6
	vmov	s10, r5
	str	r2, [ip, #64]
	eor	r10, r2, r10
	eors	r2, r2, r3
	vmov	s11, r2
	ldr	r5, [ip, #100]
	vmov	r7, s3
	eors	r5, r5, r7
	vmov	r7, s0
	ldr	r2, [ip, #120]
	str	r5, [ip, #100]
	eors	r2, r2, r7
	eor	fp, r1, r2
	eor	r1, lr, r1
	vmov	s13, r1
	eor	r1, r2, r4
	eor	r1, r1, r9
	str	r2, [ip, #120]
	eor	r9, r6, r9
	vmov	s14, r1
	eor	r1, r8, r9
	eor	r9, r3, r9
	eor	r3, r3, r10
	eor	fp, fp, r3
	eor	fp, fp, r1
	eor	fp, fp, r7
	eor	r10, r4, r10
	eor	r7, r2, r0
	str	fp, [ip, #56]
	vmov	s0, r8
	vmov	r8, s1
	eors	r1, r1, r0
	eors	r4, r4, r5
	eors	r7, r7, r5
	vmov	fp, s8
	eor	r7, r7, fp
	eors	r0, r0, r4
	eor	r7, r7, r8
	str	r7, [ip, #48]
	vmov	r7, s6
	eor	r8, lr, r7
	eor	r8, r8, r4
	eors	r5, r5, r3
	eor	r8, r8, r9
	vmov	s1, r9
	ldr	r9, [ip, #28]
	eors	r2, r2, r0
	eor	r8, r8, r9
	str	r8, [ip, #28]
	vmov	r9, s4
	ldr	r8, [ip, #84]
	eor	r8, r8, r9
	vmov	r9, s12
	eor	r9, r9, r8
	eor	r9, r9, r4
	eor	r9, r9, fp
	ldr	r4, [ip, #44]
	str	r8, [ip, #84]
	eor	r9, r9, r4
	eor	fp, r3, fp
	vmov	r4, s7
	str	r9, [ip, #44]
	eor	r9, r4, r8
	eors	r4, r4, r6
	eor	r9, r9, r7
	vmov	s7, fp
	eor	r9, r9, r2
	ldr	fp, [ip, #24]
	eors	r4, r4, r5
	eor	r9, r9, fp
	str	r9, [ip, #24]
	vmov	r9, s13
	eor	fp, r8, r9
	eor	r8, lr, r8
	eor	r5, fp, r5
	eor	r1, r1, r8
	eor	r10, r10, r8
	vmov	r8, s9
	eor	lr, r8, lr
	eor	lr, lr, r6
	eor	lr, lr, r3
	eor	lr, lr, r0
	vmov	r0, s4
	eor	r10, r10, r0
	eor	r8, r8, r9
	vmov	r0, s5
	eor	r7, r7, r8
	str	r10, [ip, #20]
	eor	r0, r0, r8
	vmov	r3, s1
	eors	r0, r0, r3
	vmov	r3, s0
	vmov	r6, s3
	eors	r0, r0, r6
	str	r0, [ip, #36]
	vmov	r0, s11
	ldr	r6, [ip, #4]
	eor	r3, r3, r8
	eor	lr, lr, r6
	eor	fp, r2, fp
	vmov	r6, s14
	eors	r4, r4, r7
	eors	r0, r0, r7
	str	lr, [ip, #4]
	eors	r6, r6, r3
	eors	r2, r2, r3
	ldr	r3, [ip, #8]
	eors	r4, r4, r3
	ldr	r3, [ip, #0]
	str	r4, [ip, #8]
	eors	r6, r6, r3
	ldr	r3, [ip, #52]
	str	r6, [ip, #0]
	eors	r1, r1, r3
	str	r1, [ip, #52]
	ldr	r1, [ip, #40]
	ldr	r3, [ip, #32]
	eors	r5, r5, r1
	ldr	r1, [ip, #16]
	str	r5, [ip, #40]
	eors	r0, r0, r1
	str	r0, [ip, #16]
	vmov	r0, s7
	vmov	r1, s10
	eor	r0, r0, fp
	eors	r0, r0, r3
	str	r0, [ip, #32]
	vmov	r0, s2
	eors	r2, r2, r0
	eor	r1, r1, fp
	ldr	r0, [ip, #12]
	str	r2, [ip, #60]
	eors	r1, r1, r0
	str	r1, [ip, #12]
	add	ip, ip, #128
	ldr	r10, [ip, #56]
	ldr	fp, [ip, #60]
	ldr	lr, [ip, #64]
	ldr	r1, [ip, #20]
	ldr	r2, [ip, #24]
	ldr	r3, [ip, #28]
	ldr	r4, [ip, #32]
	vmov	s4, r10
	ldr	r0, [ip, #76]
	vmov	s0, r1
	ldr	r6, [ip, #40]
	ldr	r7, [ip, #96]
	ldr	r10, [ip, #100]
	ldr	r1, [ip, #124]
	ldr	r8, [ip, #48]
	ldr	r9, [ip, #52]
	ldr	r5, [ip, #112]
	vmov	s6, r10
	ldr	r10, [ip, #116]
	eors	r4, r4, r7
	vmov	s8, r7
	eor	r5, r5, r8
	vmov	s1, r0
	eor	r9, r9, r10
	vmov	s2, fp
	eor	r8, r8, r4
	vmov	s3, r6
	ldr	r6, [ip, #92]
	ldr	fp, [ip, #88]
	eor	r8, r8, r9
	eor	r7, r6, r3
	vmov	s12, r5
	eor	r2, r2, fp
	str	r5, [ip, #112]
	vmov	s9, r6
	str	r2, [ip, #88]
	ldr	r0, [ip, #80]
	ldr	r5, [ip, #36]
	vmov	s5, r0
	eor	r6, r9, r2
	str	r9, [ip, #116]
	vmov	s7, r10
	ldr	r0, [ip, #108]
	str	r7, [ip, #92]
	vmov	s11, r6
	eor	r7, r0, r4
	vmov	s14, r8
	ldr	r10, [ip, #4]
	ldr	r3, [ip, #8]
	vmov	s10, r7
	ldr	r7, [ip, #0]
	ldr	r8, [ip, #44]
	str	r4, [ip, #96]
	eor	lr, r7, lr
	eor	r8, r8, r0
	eor	r7, lr, r6
	str	lr, [ip, #64]
	ldr	r6, [ip, #72]
	str	r8, [ip, #108]
	eor	fp, fp, r8
	eors	r6, r6, r3
	vmov	s15, fp
	vmov	fp, s3
	vmov	r3, s6
	eors	r5, r5, r3
	eors	r3, r3, r6
	eor	r0, r4, r6
	str	r6, [ip, #72]
	eor	r4, fp, r4
	str	r5, [ip, #100]
	eors	r4, r4, r5
	eors	r3, r3, r2
	eors	r4, r4, r7
	vmov	s6, r3
	vmov	r3, s5
	eor	fp, r10, r6
	eors	r2, r2, r3
	eor	r2, r2, lr
	ldr	r3, [ip, #120]
	vmov	s13, r2
	vmov	r2, s4
	eors	r3, r3, r2
	eor	r2, r2, r8
	str	r3, [ip, #120]
	eors	r2, r2, r0
	eors	r2, r2, r7
	str	r2, [ip, #56]
	vmov	r2, s2
	vmov	s2, fp
	vmov	fp, s1
	eor	r10, r2, r5
	eor	r10, r10, r9
	ldr	r9, [ip, #12]
	eors	r2, r2, r1
	eor	r9, r9, fp
	str	r9, [ip, #76]
	vmov	s4, r9
	eor	r1, r5, r2
	eor	fp, fp, r3
	eor	fp, fp, lr
	eor	fp, fp, r0
	eor	r3, r9, r3
	eor	fp, fp, r1
	vmov	s1, fp
	vmov	lr, s14
	vmov	fp, s8
	eor	lr, lr, r3
	vmov	r9, s12
	eor	fp, fp, r3
	vmov	s14, r10
	vmov	s8, fp
	vmov	r10, s5
	str	r2, [ip, #124]
	eor	fp, r8, r9
	ldr	r9, [ip, #16]
	eor	r9, r9, r10
	str	r9, [ip, #80]
	eor	r7, r9, r7
	vmov	r10, s10
	eor	r10, r10, r9
	vmov	s5, r10
	vmov	r10, s6
	eor	r10, r10, r9
	eor	r10, r10, r2
	eor	r9, r9, r1
	eor	r8, r8, r9
	ldr	r2, [ip, #84]
	eor	lr, lr, r8
	str	lr, [ip, #48]
	vmov	lr, s0
	eor	r2, r2, lr
	str	r2, [ip, #84]
	vmov	lr, s15
	eor	lr, lr, r2
	eor	lr, lr, r6
	vmov	r6, s3
	eor	lr, lr, r5
	eor	lr, lr, r3
	eors	r3, r3, r0
	eor	r5, r2, fp
	eors	r4, r4, r5
	str	lr, [ip, #24]
	str	r4, [ip, #40]
	ldr	r4, [ip, #104]
	vmov	lr, s9
	eors	r4, r4, r6
	str	r4, [ip, #104]
	eor	lr, lr, r4
	vmov	r6, s7
	eors	r6, r6, r4
	eors	r6, r6, r3
	eors	r6, r6, r5
	eor	r5, r2, lr
	str	r6, [ip, #52]
	vmov	r6, s2
	eors	r5, r5, r0
	eor	r5, r5, r8
	ldr	r0, [ip, #28]
	str	r5, [ip, #28]
	ldr	r8, [ip, #0]
	eor	r0, r0, lr
	eor	r8, r8, r0
	eor	r8, r8, fp
	eor	r8, r8, r3
	eors	r2, r2, r0
	str	r8, [ip, #0]
	vmov	r5, s14
	eors	r5, r5, r0
	ldr	r8, [ip, #68]
	vmov	r3, s11
	eors	r6, r6, r0
	eors	r6, r6, r3
	eors	r6, r6, r1
	ldr	r1, [ip, #4]
	str	r6, [ip, #4]
	eor	r8, r8, r1
	vmov	r1, s13
	eor	fp, fp, r8
	eor	r1, r1, fp
	vmov	r0, s12
	eors	r1, r1, r2
	str	r1, [ip, #16]
	eors	r0, r0, r2
	vmov	r6, s8
	eors	r6, r6, r0
	str	r8, [ip, #68]
	eors	r6, r6, r7
	vmov	r1, s1
	eor	r0, r8, r0
	eors	r1, r1, r0
	str	r6, [ip, #32]
	str	r1, [ip, #12]
	vmov	r1, s5
	eors	r1, r1, r0
	str	r1, [ip, #44]
	vmov	r6, s4
	eor	r6, r6, fp
	eors	r5, r5, r6
	ldr	r0, [ip, #8]
	str	r5, [ip, #60]
	eor	r10, r10, r6
	eors	r0, r0, r4
	str	r10, [ip, #36]
	eors	r0, r0, r3
	eors	r0, r0, r6
	eor	r0, r0, r9
	str	r0, [ip, #8]
	vmov	r0, s0
	eors	r0, r0, r4
	eors	r0, r0, r7
	str	r0, [ip, #20]
	add	ip, ip, #128
	ldr	r1, [ip, #96]
	ldr	r8, [ip, #124]
	ldr	r9, [ip, #40]
	ldr	r2, [ip, #44]
	ldr	r7, [ip, #48]
	ldr	r4, [ip, #108]
	vmov	s0, r1
	eors	r4, r4, r2
	vmov	s2, r8
	ldr	fp, [ip, #56]
	ldr	r8, [ip, #68]
	vmov	s3, r7
	vmov	s1, fp
	vmov	s6, r8
	ldr	fp, [ip, #84]
	vmov	s5, r9
	vmov	s4, fp
	ldr	r10, [ip, #28]
	ldr	r0, [ip, #92]
	ldr	lr, [ip, #36]
	eor	r0, r0, r10
	ldr	r6, [ip, #116]
	ldr	r1, [ip, #52]
	ldr	r5, [ip, #76]
	ldr	r7, [ip, #80]
	ldr	r3, [ip, #12]
	ldr	r9, [ip, #16]
	eors	r5, r5, r3
	eors	r6, r6, r1
	ldr	fp, [ip, #88]
	eor	r9, r9, r7
	eor	r1, fp, r4
	eor	fp, lr, r5
	vmov	s7, fp
	eor	fp, r7, r4
	vmov	s8, fp
	ldr	fp, [ip, #0]
	ldr	r2, [ip, #4]
	ldr	r8, [ip, #8]
	vmov	r7, s6
	eors	r2, r2, r7
	vmov	s9, fp
	vmov	r10, s2
	str	r4, [ip, #108]
	str	r5, [ip, #76]
	str	r6, [ip, #116]
	str	r0, [ip, #92]
	eors	r1, r1, r0
	vmov	s10, r0
	str	r9, [ip, #80]
	str	r2, [ip, #68]
	vmov	r0, s5
	ldr	fp, [ip, #104]
	vmov	s2, r6
	eor	fp, fp, r0
	str	fp, [ip, #104]
	vmov	s11, fp
	ldr	fp, [ip, #72]
	eor	fp, r8, fp
	eor	r1, r1, fp
	vmov	s6, r1
	eor	r7, r7, fp
	str	fp, [ip, #72]
	vmov	r8, s3
	ldr	r1, [ip, #112]
	eor	r1, r8, r1
	eors	r2, r2, r1
	vmov	s12, r2
	ldr	r2, [ip, #60]
	str	r1, [ip, #112]
	eor	r2, r2, r10
	eors	r7, r7, r2
	vmov	s13, r7
	eor	r10, r10, r6
	ldr	r6, [ip, #32]
	vmov	r7, s0
	eors	r6, r6, r7
	eors	r7, r7, r1
	eors	r0, r0, r1
	eors	r3, r3, r2
	vmov	s0, r3
	str	r2, [ip, #124]
	eor	r7, r7, r9
	str	r6, [ip, #96]
	eor	r1, r2, r9
	vmov	r3, s1
	eors	r2, r2, r3
	vmov	s5, r2
	ldr	r2, [ip, #120]
	eors	r3, r3, r2
	eors	r5, r5, r3
	eor	r2, r4, r6
	eor	r8, r8, r2
	eor	fp, fp, r2
	ldr	r2, [ip, #100]
	str	r3, [ip, #120]
	eor	r2, r2, lr
	eors	r0, r0, r2
	ldr	lr, [ip, #28]
	vmov	s1, r3
	eor	lr, lr, r1
	vmov	s3, lr
	eor	r10, r10, r5
	eors	r7, r7, r5
	eor	r8, r8, r1
	vmov	r3, s12
	str	r2, [ip, #100]
	eors	r0, r0, r6
	eors	r1, r1, r3
	vmov	lr, s10
	eor	r3, lr, r3
	eors	r6, r6, r3
	vmov	s14, r6
	eor	r6, r5, fp
	eors	r5, r5, r2
	vmov	lr, s11
	eor	r10, r10, r3
	eor	r3, lr, r3
	vmov	s12, r3
	ldr	r3, [ip, #52]
	eor	r2, lr, r2
	eor	r8, r8, r5
	str	r8, [ip, #48]
	vmov	r8, s13
	eor	r8, r8, r2
	vmov	s13, r8
	eors	r4, r4, r2
	eor	r10, r10, r4
	str	r10, [ip, #60]
	eor	r3, r3, lr
	vmov	r8, s4
	eor	lr, r8, lr
	vmov	s11, lr
	ldr	r10, [ip, #24]
	ldr	lr, [ip, #88]
	eor	r10, r10, lr
	vmov	lr, s2
	vmov	s2, r4
	vmov	r4, s8
	eor	lr, r10, lr
	str	r10, [ip, #88]
	eor	r4, r4, r10
	eor	r10, r10, fp
	vmov	s8, fp
	vmov	fp, s7
	eor	fp, fp, r10
	eor	fp, fp, r1
	str	fp, [ip, #36]
	ldr	fp, [ip, #20]
	eor	fp, fp, r8
	eor	r3, r3, fp
	vmov	r8, s6
	eor	r8, r8, fp
	eor	r8, r8, r5
	ldr	r5, [ip, #44]
	str	r8, [ip, #24]
	eor	r2, fp, r2
	eor	r5, r5, fp
	vmov	r8, s3
	eor	r8, r8, r2
	eor	r5, r5, r9
	eor	r8, r8, r10
	str	r8, [ip, #28]
	eors	r3, r3, r6
	str	r3, [ip, #52]
	vmov	r3, s14
	eors	r5, r5, r3
	str	r5, [ip, #44]
	ldr	r5, [ip, #8]
	str	fp, [ip, #84]
	eor	r5, r5, lr
	eors	r5, r5, r1
	vmov	r1, s2
	eors	r5, r5, r1
	str	r5, [ip, #8]
	eor	r0, r0, fp
	eors	r7, r7, r2
	vmov	r1, s9
	ldr	r5, [ip, #64]
	vmov	r8, s0
	eors	r5, r5, r1
	vmov	r9, s1
	eor	r8, r8, r5
	eor	r8, r8, r9
	eor	r8, r8, r2
	eor	r8, r8, r3
	str	r5, [ip, #64]
	eors	r4, r4, r5
	eor	r5, r5, lr
	eors	r0, r0, r5
	str	r0, [ip, #40]
	vmov	r0, s11
	eors	r0, r0, r5
	str	r0, [ip, #20]
	vmov	r0, s12
	eors	r4, r4, r0
	eors	r1, r1, r0
	str	r4, [ip, #16]
	vmov	r2, s5
	vmov	r3, s10
	eors	r3, r3, r5
	eors	r1, r1, r6
	eors	r7, r7, r3
	vmov	r0, s13
	eors	r0, r0, r3
	str	r8, [ip, #12]
	eors	r2, r2, r5
	vmov	r4, s8
	eors	r2, r2, r4
	str	r2, [ip, #56]
	str	r7, [ip, #32]
	str	r1, [ip, #0]
	str	r0, [ip, #4]
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	ibtfy_gf2t16_s1_full_asm, .-ibtfy_gf2t16_s1_full_asm
