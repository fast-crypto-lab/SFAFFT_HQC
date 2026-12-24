	.cpu	cortex-m4
	.fpu	fpv4-sp-d16
	.align	2
	.global	btfy_gf2t16_s1_asm
	.syntax unified
	.type	btfy_gf2t16_s1_asm, %function
btfy_gf2t16_s1_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	ip, r0
	ldr	r6, [ip, #140]
	ldr	r7, [ip, #144]
	ldr	r8, [ip, #148]
	ldr	r9, [ip, #152]
	ldr	r10, [ip, #156]
	ldr	fp, [ip, #160]
	ldr	lr, [ip, #164]
	ldr	r0, [ip, #172]
	ldr	r1, [ip, #176]
	ldr	r2, [ip, #180]
	ldr	r3, [ip, #184]
	ldr	r4, [ip, #188]
	vmov	s12, r7
	vmov	s0, r4
	vmov	s9, fp
	vmov	s1, r8
	vmov	s4, r0
	ldr	r5, [ip, #136]
	ldr	r4, [ip, #168]
	ldr	r8, [ip, #132]
	vmov	s6, r4
	vmov	s2, r8
	vmov	s8, r5
	vmov	s7, lr
	vmov	s11, r9
	eor	r8, r3, r0
	eor	r8, r10, r8
	vmov	s3, r10
	eor	r10, r0, r1
	eor	r8, lr, r8
	eor	r0, r4, r5
	vmov	s5, r0
	eor	r5, r3, fp
	eor	r0, r6, r10
	eor	r3, r9, r5
	ldr	lr, [ip, #24]
	eor	r10, r4, r10
	eor	fp, r2, r7
	eor	fp, fp, r0
	eor	lr, r8, lr
	vmov	s10, r0
	str	lr, [ip, #24]
	ldr	r0, [ip, #48]
	eor	lr, lr, r9
	str	lr, [ip, #152]
	eor	fp, fp, r0
	vmov	lr, s8
	str	fp, [ip, #48]
	ldr	r4, [ip, #16]
	eor	fp, fp, r1
	vmov	r0, s1
	eor	r1, r1, r6
	str	fp, [ip, #176]
	eor	fp, r0, r10
	eor	fp, fp, r4
	str	fp, [ip, #16]
	eor	fp, fp, r7
	vmov	r4, s2
	str	fp, [ip, #144]
	eor	fp, r4, r6
	eor	fp, fp, r8
	ldr	r8, [ip, #60]
	eor	fp, fp, r8
	str	fp, [ip, #60]
	vmov	r8, s0
	eor	fp, fp, r8
	str	fp, [ip, #188]
	eor	fp, r6, r10
	eor	r10, r4, r10
	eor	r9, lr, fp
	eor	lr, r4, r7
	eor	lr, lr, r3
	ldr	r7, [ip, #52]
	eor	lr, lr, r9
	eor	r9, r0, r9
	eor	r9, r9, r7
	ldr	r7, [ip, #36]
	str	r9, [ip, #52]
	eor	r9, r9, r2
	eor	lr, lr, r7
	str	r9, [ip, #180]
	ldr	r9, [ip, #0]
	str	lr, [ip, #36]
	vmov	r7, s7
	eor	lr, lr, r7
	eor	r7, r8, r7
	eor	r1, r1, r7
	str	lr, [ip, #164]
	ldr	lr, [ip, #12]
	eor	r1, r1, r5
	eor	r5, r5, r10
	eor	r5, r5, r9
	vmov	r9, s5
	eor	r1, r1, r9
	eor	r1, r1, lr
	str	r5, [ip, #0]
	str	r1, [ip, #12]
	eor	r1, r1, r6
	str	r1, [ip, #140]
	ldr	r1, [ip, #128]
	vmov	r6, s6
	eor	r3, r1, r3
	eor	r8, r8, r3
	eor	r8, r8, r9
	eor	r5, r5, r1
	ldr	r9, [ip, #56]
	eor	r1, r4, r1
	eor	r8, r8, r9
	ldr	r9, [ip, #184]
	str	r8, [ip, #56]
	eor	r8, r8, r9
	str	r8, [ip, #184]
	eor	r8, r2, r7
	eor	r1, r1, r6
	eor	r2, r2, r0
	ldr	r9, [ip, #4]
	str	r5, [ip, #128]
	vmov	r5, s10
	eor	r5, r3, r5
	eor	r1, r1, r8
	eor	r1, r1, r9
	eor	fp, fp, r8
	str	r1, [ip, #4]
	eor	r1, r1, r4
	vmov	r4, s4
	vmov	r8, s3
	str	r1, [ip, #132]
	ldr	r1, [ip, #8]
	eor	r7, r8, r7
	eor	fp, fp, r1
	vmov	r1, s8
	str	fp, [ip, #8]
	eor	fp, fp, r1
	str	fp, [ip, #136]
	vmov	r9, s11
	vmov	r1, s12
	eor	r1, r1, r2
	eor	r2, r4, r2
	eor	r2, r2, r3
	ldr	r3, [ip, #40]
	eor	r2, r2, r3
	vmov	r3, s9
	str	r2, [ip, #40]
	eor	r2, r2, r6
	str	r2, [ip, #168]
	eor	r2, r6, r1
	eor	r1, r7, r1
	eor	r10, r10, r1
	eor	r6, r3, r6
	eor	r5, r5, r1
	eor	r6, r6, r4
	eor	r6, r6, r9
	ldr	r1, [ip, #28]
	eor	r6, r6, r7
	eor	r6, r6, r1
	ldr	r1, [ip, #44]
	str	r6, [ip, #28]
	eor	r10, r10, r1
	eor	r6, r6, r8
	ldr	r1, [ip, #20]
	str	r10, [ip, #44]
	eor	r2, r2, r1
	ldr	r1, [ip, #32]
	eor	r10, r10, r4
	str	r2, [ip, #20]
	eor	r5, r5, r1
	str	r10, [ip, #172]
	eor	r2, r2, r0
	str	r6, [ip, #156]
	str	r5, [ip, #32]
	eor	r5, r5, r3
	str	r2, [ip, #148]
	str	r5, [ip, #160]
	add	ip, ip, #64
	ldr	r0, [ip, #144]
	ldr	r1, [ip, #148]
	ldr	r2, [ip, #152]
	ldr	r3, [ip, #156]
	ldr	r4, [ip, #160]
	ldr	r5, [ip, #164]
	ldr	r6, [ip, #168]
	ldr	r7, [ip, #172]
	ldr	r8, [ip, #176]
	ldr	r9, [ip, #180]
	ldr	r10, [ip, #184]
	ldr	fp, [ip, #188]
	vmov	s0, r0
	vmov	s1, r8
	eor	r8, r9, r7
	eor	r8, r8, r1
	vmov	s2, r8
	vmov	s3, r1
	eor	r8, r10, r4
	eor	r0, r10, r5
	eor	r10, r2, r8
	eor	r1, r7, r3
	eor	r0, r1, r0
	ldr	lr, [ip, #24]
	vmov	s4, r3
	eor	lr, r0, lr
	str	lr, [ip, #24]
	eor	lr, lr, r2
	eor	r2, r4, r2
	str	lr, [ip, #152]
	eor	r2, r2, r1
	vmov	s7, r0
	ldr	r3, [ip, #140]
	eor	r1, fp, r5
	vmov	r4, s1
	eor	r5, r4, r8
	vmov	s5, r8
	eor	r8, r7, r4
	vmov	s8, r5
	eor	r5, r3, r8
	eor	lr, fp, r6
	vmov	r7, s0
	vmov	s6, r10
	eor	fp, r7, r10
	eor	r10, r9, r7
	vmov	r0, s3
	eor	r7, r0, r10
	vmov	s9, r5
	eor	r10, r10, r5
	ldr	r5, [ip, #48]
	eor	r8, r6, r8
	eor	r10, r10, r5
	str	r10, [ip, #48]
	eor	r10, r10, r4
	str	r10, [ip, #176]
	eor	r4, r6, r7
	vmov	r5, s4
	ldr	r10, [ip, #20]
	eor	r7, r5, r7
	eor	r4, r4, r10
	str	r4, [ip, #20]
	eor	r4, r4, r0
	str	r4, [ip, #148]
	eor	r4, r9, r3
	eor	r4, r4, r1
	eor	r7, r1, r7
	eor	r1, r6, r1
	eor	r4, r4, r8
	ldr	r10, [ip, #8]
	eor	r0, r0, r8
	eor	r4, r4, r10
	ldr	r10, [ip, #28]
	eor	r2, r2, r1
	eor	r2, r2, r10
	str	r2, [ip, #28]
	eor	r2, r2, r5
	str	r2, [ip, #156]
	ldr	r2, [ip, #136]
	str	r4, [ip, #8]
	eor	r4, r4, r2
	eor	lr, lr, r2
	str	r4, [ip, #136]
	eor	r2, r3, r2
	vmov	r4, s8
	eor	r4, r4, r2
	eor	fp, fp, r2
	ldr	r5, [ip, #52]
	eor	r2, r2, r0
	eor	r2, r2, r5
	str	r2, [ip, #52]
	eor	r2, r2, r9
	str	r2, [ip, #180]
	eor	r4, r4, r1
	ldr	r5, [ip, #12]
	vmov	r2, s0
	eor	r4, r4, r5
	str	r4, [ip, #12]
	ldr	r5, [ip, #16]
	eor	r4, r4, r3
	eor	r0, r0, r5
	str	r0, [ip, #16]
	eor	r0, r0, r2
	str	r4, [ip, #140]
	str	r0, [ip, #144]
	ldr	r0, [ip, #132]
	vmov	r2, s7
	eor	r3, r0, r3
	eor	r8, r0, r8
	eor	r3, r3, r2
	ldr	r2, [ip, #60]
	eor	fp, fp, r8
	eor	r3, r3, r2
	ldr	r2, [ip, #188]
	str	r3, [ip, #60]
	eor	r3, r3, r2
	str	r3, [ip, #188]
	ldr	r2, [ip, #36]
	ldr	r3, [ip, #0]
	eor	fp, fp, r2
	ldr	r2, [ip, #164]
	str	fp, [ip, #36]
	eor	fp, fp, r2
	vmov	r2, s5
	eor	r2, r2, r8
	eor	r2, r2, r3
	str	fp, [ip, #164]
	str	r2, [ip, #0]
	ldr	r3, [ip, #44]
	eor	r8, r8, r7
	eor	r8, r8, r3
	str	r8, [ip, #44]
	ldr	r3, [ip, #172]
	vmov	r5, s2
	eor	r8, r8, r3
	ldr	r3, [ip, #128]
	str	r8, [ip, #172]
	vmov	r4, s6
	eor	r4, r3, r4
	eor	r2, r2, r3
	eor	r3, r0, r3
	str	r2, [ip, #128]
	eor	r3, r3, r9
	eor	r3, r3, r1
	eor	r5, r5, r4
	ldr	r8, [ip, #40]
	eor	lr, lr, r4
	eor	r5, r5, r8
	str	r5, [ip, #40]
	eor	r5, r5, r6
	vmov	r2, s9
	eor	r4, r4, r7
	eor	r4, r4, r2
	ldr	r1, [ip, #32]
	str	r5, [ip, #168]
	eor	r4, r4, r1
	ldr	r1, [ip, #160]
	str	r4, [ip, #32]
	eor	r4, r4, r1
	ldr	r1, [ip, #56]
	str	r4, [ip, #160]
	eor	lr, lr, r1
	ldr	r1, [ip, #184]
	str	lr, [ip, #56]
	eor	lr, lr, r1
	ldr	r1, [ip, #4]
	str	lr, [ip, #184]
	eor	r3, r3, r1
	str	r3, [ip, #4]
	eor	r3, r3, r0
	str	r3, [ip, #132]
	add	ip, ip, #192
	ldr	r3, [ip, #168]
	ldr	r4, [ip, #172]
	ldr	r5, [ip, #176]
	ldr	r6, [ip, #180]
	ldr	r7, [ip, #184]
	ldr	r8, [ip, #188]
	ldr	r2, [ip, #164]
	ldr	r0, [ip, #156]
	ldr	r1, [ip, #160]
	eor	r9, r8, r2
	eor	r10, r0, r9
	eor	r9, r3, r9
	vmov	s0, r3
	eor	r3, r7, r2
	eor	r2, r1, r4
	ldr	fp, [ip, #24]
	ldr	lr, [ip, #28]
	eor	r2, r2, r9
	eor	r2, r2, lr
	str	r2, [ip, #28]
	eor	r2, r2, r0
	eor	r0, r8, r0
	str	r2, [ip, #156]
	eor	r2, r4, r3
	eor	r2, r2, fp
	vmov	s1, r3
	ldr	fp, [ip, #144]
	ldr	lr, [ip, #148]
	ldr	r3, [ip, #152]
	str	r2, [ip, #24]
	eor	r2, r2, r3
	str	r2, [ip, #152]
	vmov	s2, r0
	ldr	r0, [ip, #132]
	vmov	s4, r3
	eor	r3, r5, fp
	vmov	s6, fp
	ldr	r2, [ip, #128]
	eor	r10, r0, r10
	vmov	s3, r0
	eor	r0, r6, lr
	eor	r3, r3, r0
	vmov	s5, r0
	eor	r3, r3, r10
	ldr	r0, [ip, #44]
	ldr	fp, [ip, #20]
	eor	r3, r3, r0
	str	r3, [ip, #44]
	eor	r3, r3, r4
	vmov	r0, s0
	str	r3, [ip, #172]
	eor	r3, r6, r0
	eor	r3, r3, fp
	str	r3, [ip, #20]
	eor	r3, r3, lr
	str	r3, [ip, #148]
	eor	lr, r6, r9
	ldr	fp, [ip, #4]
	ldr	r3, [ip, #140]
	eor	r6, r7, r1
	eor	r7, r4, r3
	vmov	s7, r7
	eor	r10, r7, r10
	ldr	r7, [ip, #60]
	eor	r4, r4, r5
	eor	r10, r10, r7
	str	r10, [ip, #60]
	eor	r10, r10, r8
	str	r10, [ip, #188]
	eor	r7, r0, r4
	eor	r10, r6, r7
	ldr	r8, [ip, #0]
	eor	r10, r10, r8
	ldr	r8, [ip, #16]
	str	r10, [ip, #0]
	eor	r10, r10, r2
	eor	r7, r7, r8
	eor	r2, r2, r6
	str	r10, [ip, #128]
	eor	r6, r5, r6
	vmov	r8, s6
	str	r7, [ip, #16]
	eor	r7, r7, r8
	str	r7, [ip, #144]
	ldr	r7, [ip, #12]
	eor	r6, r6, r9
	eor	r6, r6, r7
	str	r6, [ip, #12]
	eor	r6, r6, r3
	eor	r3, r3, r4
	eor	r4, r4, lr
	str	r6, [ip, #140]
	eor	r8, r8, r3
	eor	lr, lr, fp
	vmov	r3, s4
	ldr	r6, [ip, #8]
	str	lr, [ip, #4]
	eor	r4, r4, r6
	vmov	r6, s3
	eor	lr, lr, r6
	str	lr, [ip, #132]
	eor	r2, r3, r2
	eor	r6, r6, r3
	vmov	r3, s2
	vmov	r7, s5
	eor	r9, r7, r2
	eor	r3, r3, r8
	str	r4, [ip, #8]
	eor	r3, r3, r9
	ldr	r10, [ip, #40]
	eor	r9, r9, r10
	str	r9, [ip, #40]
	eor	r9, r9, r0
	str	r9, [ip, #168]
	ldr	r9, [ip, #32]
	eor	r3, r3, r9
	str	r3, [ip, #32]
	eor	r3, r3, r1
	ldr	r1, [ip, #136]
	str	r3, [ip, #160]
	eor	r0, r0, r1
	eor	r4, r4, r1
	eor	r6, r6, r0
	eor	r6, r6, r8
	vmov	r1, s1
	eor	r6, r6, r1
	str	r4, [ip, #136]
	eor	r2, r0, r2
	eor	r7, r7, r0
	vmov	r0, s7
	eor	r7, r7, r0
	ldr	r0, [ip, #52]
	eor	r7, r7, r0
	ldr	r0, [ip, #36]
	str	r7, [ip, #52]
	eor	r6, r6, r0
	ldr	r0, [ip, #56]
	str	r6, [ip, #36]
	eor	r2, r2, r0
	ldr	r0, [ip, #184]
	str	r2, [ip, #56]
	eor	r2, r2, r0
	ldr	r0, [ip, #180]
	str	r2, [ip, #184]
	eor	r7, r7, r0
	ldr	r0, [ip, #164]
	str	r7, [ip, #180]
	eor	r6, r6, r0
	ldr	r0, [ip, #48]
	str	r6, [ip, #164]
	eor	r8, r8, r0
	str	r8, [ip, #48]
	eor	r8, r8, r5
	str	r8, [ip, #176]
	add	ip, ip, #64
	ldr	r2, [ip, #176]
	ldr	r1, [ip, #180]
	ldr	r6, [ip, #184]
	ldr	r3, [ip, #188]
	ldr	lr, [ip, #156]
	ldr	r8, [ip, #160]
	ldr	r5, [ip, #164]
	ldr	r7, [ip, #168]
	ldr	r9, [ip, #172]
	ldr	r4, [ip, #20]
	vmov	s0, lr
	eor	r10, r3, lr
	eor	lr, r3, r5
	vmov	s1, r5
	vmov	s7, r2
	vmov	s5, lr
	vmov	s4, r9
	ldr	r0, [ip, #148]
	ldr	fp, [ip, #152]
	vmov	s2, r6
	vmov	s6, fp
	vmov	s3, r8
	ldr	lr, [ip, #140]
	ldr	fp, [ip, #144]
	ldr	r3, [ip, #0]
	eor	r5, r6, r8
	eor	r6, r9, r2
	eor	r2, r1, r7
	ldr	r9, [ip, #16]
	eor	r8, r7, r6
	eor	r2, r2, r4
	eor	r9, r8, r9
	eor	r8, r5, r8
	ldr	r4, [ip, #132]
	str	r9, [ip, #16]
	eor	r8, r8, r3
	eor	r9, r9, fp
	str	r9, [ip, #144]
	str	r8, [ip, #0]
	vmov	r3, s7
	vmov	s7, r8
	str	r2, [ip, #20]
	vmov	r8, s5
	eor	r2, r2, r0
	str	r2, [ip, #148]
	eor	r2, lr, r6
	eor	r0, r1, r0
	vmov	s5, r0
	eor	r2, fp, r2
	eor	r10, r10, r2
	eor	fp, r3, fp
	eor	fp, fp, r0
	vmov	s10, r2
	ldr	r9, [ip, #48]
	vmov	s8, r10
	eor	r9, r2, r9
	ldr	r10, [ip, #136]
	str	r9, [ip, #48]
	ldr	r2, [ip, #12]
	vmov	r0, s0
	eor	r9, r9, r3
	eor	r3, r3, r5
	str	r9, [ip, #176]
	vmov	r9, s6
	eor	r5, r9, r5
	vmov	s9, r5
	eor	r5, r7, r8
	eor	r8, r4, r8
	eor	r8, r0, r8
	eor	r3, r3, r5
	eor	fp, fp, r8
	eor	r3, r3, r2
	ldr	r2, [ip, #44]
	str	r3, [ip, #12]
	eor	r3, r3, lr
	str	r3, [ip, #140]
	ldr	r3, [ip, #60]
	eor	fp, fp, r2
	vmov	r2, s4
	eor	lr, r2, lr
	eor	r8, lr, r8
	str	fp, [ip, #44]
	eor	r8, r8, r3
	eor	fp, fp, r2
	str	fp, [ip, #172]
	str	r8, [ip, #60]
	ldr	r3, [ip, #188]
	ldr	fp, [ip, #28]
	eor	r8, r8, r3
	vmov	r3, s3
	str	r8, [ip, #188]
	eor	r8, r3, r2
	eor	r8, r8, r5
	eor	r8, r8, fp
	str	r8, [ip, #28]
	eor	r8, r8, r0
	ldr	r0, [ip, #4]
	ldr	fp, [ip, #8]
	str	r8, [ip, #156]
	eor	r5, r1, r5
	eor	r6, r6, r5
	eor	r6, r6, fp
	eor	r5, r5, r0
	str	r6, [ip, #8]
	vmov	r0, s10
	eor	r6, r6, r10
	str	r6, [ip, #136]
	eor	r10, r7, r10
	str	r5, [ip, #4]
	eor	r5, r5, r4
	eor	r4, r4, r9
	eor	r4, r4, r10
	eor	r4, r4, r0
	str	r5, [ip, #132]
	vmov	r0, s5
	ldr	r6, [ip, #52]
	eor	r5, r0, r10
	eor	r5, r5, lr
	eor	r5, r5, r6
	str	r5, [ip, #52]
	eor	r5, r5, r1
	str	r5, [ip, #180]
	ldr	r1, [ip, #128]
	vmov	r5, s9
	eor	r5, r1, r5
	eor	r0, r0, r5
	eor	r10, r10, r5
	vmov	r5, s7
	eor	r5, r5, r1
	str	r5, [ip, #128]
	ldr	r1, [ip, #56]
	vmov	r6, s1
	vmov	r5, s8
	eor	r10, r10, r1
	eor	r5, r5, r0
	vmov	r1, s2
	str	r10, [ip, #56]
	eor	r10, r10, r1
	eor	r1, r1, r6
	eor	r4, r4, r1
	eor	r2, r2, r1
	ldr	r1, [ip, #40]
	str	r10, [ip, #184]
	eor	r0, r0, r1
	ldr	r1, [ip, #32]
	str	r0, [ip, #40]
	eor	r5, r5, r1
	ldr	r1, [ip, #24]
	str	r5, [ip, #32]
	eor	r2, r2, r1
	eor	r5, r5, r3
	str	r5, [ip, #160]
	eor	r0, r0, r7
	str	r0, [ip, #168]
	ldr	r1, [ip, #36]
	str	r2, [ip, #24]
	eor	r2, r2, r9
	eor	r4, r4, r1
	str	r2, [ip, #152]
	str	r4, [ip, #36]
	eor	r4, r4, r6
	str	r4, [ip, #164]
	add	ip, ip, #192
	ldr	r0, [ip, #164]
	ldr	r1, [ip, #168]
	ldr	r2, [ip, #172]
	ldr	r3, [ip, #176]
	ldr	r4, [ip, #180]
	ldr	r5, [ip, #184]
	ldr	r6, [ip, #188]
	ldr	r10, [ip, #140]
	ldr	r7, [ip, #144]
	ldr	r8, [ip, #148]
	ldr	r9, [ip, #152]
	ldr	lr, [ip, #156]
	ldr	fp, [ip, #160]
	vmov	s0, r7
	ldr	r7, [ip, #136]
	vmov	s2, r5
	vmov	s1, r7
	eor	r7, r5, r2
	eor	r5, r4, r2
	eor	r5, r5, r6
	vmov	s3, r6
	eor	r6, lr, r7
	eor	r6, r0, r6
	vmov	s4, r0
	eor	r0, r1, fp
	vmov	s5, r0
	eor	r0, r3, r10
	vmov	s6, r10
	eor	r10, lr, r8
	eor	lr, r1, r10
	vmov	s7, r10
	vmov	r10, s0
	vmov	s8, fp
	eor	fp, r10, r9
	vmov	s9, r1
	vmov	s10, r6
	eor	r1, fp, r6
	ldr	r6, [ip, #24]
	eor	r1, r1, r6
	str	r1, [ip, #24]
	eor	r1, r1, r9
	str	r1, [ip, #152]
	eor	r1, r3, r10
	vmov	s11, r1
	eor	r1, r3, r2
	eor	r1, r1, lr
	eor	lr, r4, lr
	eor	lr, lr, fp
	ldr	fp, [ip, #20]
	eor	r6, r2, r8
	eor	lr, lr, fp
	ldr	fp, [ip, #16]
	str	lr, [ip, #20]
	eor	r1, r1, fp
	eor	lr, lr, r8
	str	r1, [ip, #16]
	eor	r1, r1, r10
	str	r1, [ip, #144]
	eor	r10, r10, r0
	str	lr, [ip, #148]
	vmov	fp, s9
	ldr	r1, [ip, #48]
	eor	r5, r5, r10
	eor	r5, r5, r1
	vmov	r1, s2
	eor	r10, r1, r10
	str	r5, [ip, #48]
	vmov	s0, r10
	eor	r5, r5, r3
	str	r5, [ip, #176]
	eor	r5, r2, r0
	eor	r8, r8, r7
	eor	lr, fp, r9
	vmov	r10, s8
	eor	r9, r10, r9
	vmov	s12, r5
	vmov	r2, s3
	eor	r5, fp, r2
	vmov	fp, s11
	vmov	s11, lr
	eor	r6, r6, r5
	vmov	lr, s7
	eor	fp, fp, r5
	eor	fp, fp, lr
	vmov	lr, s1
	eor	r5, lr, r5
	vmov	lr, s6
	vmov	s13, fp
	eor	fp, lr, r2
	vmov	lr, s4
	eor	r2, lr, r9
	eor	r6, r6, r2
	vmov	s14, r2
	ldr	r2, [ip, #28]
	vmov	lr, s5
	eor	r6, r6, r2
	ldr	r2, [ip, #156]
	str	r6, [ip, #28]
	eor	r6, r6, r2
	str	r6, [ip, #156]
	ldr	r6, [ip, #132]
	ldr	r2, [ip, #128]
	eor	lr, lr, r6
	eor	lr, lr, r0
	eor	r0, r0, r5
	eor	lr, lr, r7
	ldr	r7, [ip, #0]
	eor	r0, r0, r8
	eor	lr, lr, r7
	str	lr, [ip, #0]
	eor	lr, lr, r2
	str	lr, [ip, #128]
	ldr	r7, [ip, #52]
	ldr	lr, [ip, #56]
	eor	r0, r0, r7
	str	r0, [ip, #52]
	eor	r0, r0, r4
	str	r0, [ip, #180]
	eor	r0, r1, r3
	eor	r3, r3, r2
	eor	r2, r4, r2
	eor	r3, r3, r5
	eor	r4, r4, r6
	vmov	r7, s11
	eor	r7, r7, r2
	eor	r7, r7, r8
	eor	r3, r3, r9
	eor	r3, r3, lr
	ldr	r8, [ip, #40]
	str	r3, [ip, #56]
	eor	r7, r7, r8
	eor	r3, r3, r1
	vmov	r8, s13
	str	r3, [ip, #184]
	eor	r0, r0, r10
	str	r7, [ip, #40]
	eor	fp, fp, r4
	eor	r8, r8, r4
	vmov	r4, s10
	eor	fp, fp, r4
	ldr	lr, [ip, #60]
	vmov	r4, s4
	eor	fp, fp, lr
	ldr	r1, [ip, #44]
	eor	r5, r4, r5
	eor	r8, r8, r1
	vmov	r1, s9
	eor	r7, r7, r1
	str	r7, [ip, #168]
	vmov	r1, s12
	eor	r1, r1, r2
	eor	r1, r1, r5
	ldr	r7, [ip, #8]
	eor	r5, r6, r5
	eor	r1, r1, r7
	vmov	lr, s3
	str	fp, [ip, #60]
	eor	fp, fp, lr
	str	r8, [ip, #44]
	str	fp, [ip, #188]
	vmov	r3, s7
	eor	lr, lr, r2
	eor	lr, lr, r3
	vmov	r3, s6
	eor	r2, r3, r2
	str	r1, [ip, #8]
	eor	r0, r0, r5
	eor	r2, r2, r5
	ldr	r5, [ip, #12]
	vmov	r7, s14
	eor	r0, r0, r5
	ldr	r5, [ip, #172]
	str	r0, [ip, #12]
	eor	r8, r8, r5
	vmov	r5, s0
	eor	lr, lr, r5
	eor	lr, lr, r7
	ldr	r7, [ip, #32]
	eor	r0, r0, r3
	eor	lr, lr, r7
	vmov	r7, s1
	eor	r1, r1, r7
	str	lr, [ip, #32]
	eor	r7, r6, r7
	eor	r7, r7, r9
	eor	lr, lr, r10
	str	r0, [ip, #140]
	ldr	r0, [ip, #4]
	str	r8, [ip, #172]
	eor	r2, r2, r0
	str	r2, [ip, #4]
	eor	r2, r2, r6
	eor	r7, r7, r5
	ldr	r0, [ip, #36]
	str	r1, [ip, #136]
	eor	r7, r7, r0
	str	r7, [ip, #36]
	eor	r7, r7, r4
	str	lr, [ip, #160]
	str	r2, [ip, #132]
	str	r7, [ip, #164]
	add	ip, ip, #64
	ldr	r4, [ip, #144]
	ldr	r0, [ip, #148]
	ldr	r9, [ip, #152]
	ldr	r10, [ip, #156]
	ldr	r7, [ip, #160]
	ldr	r5, [ip, #164]
	ldr	lr, [ip, #168]
	ldr	fp, [ip, #172]
	ldr	r8, [ip, #176]
	ldr	r1, [ip, #180]
	ldr	r3, [ip, #184]
	ldr	r6, [ip, #188]
	eor	r2, r8, lr
	vmov	s3, fp
	vmov	s1, r1
	vmov	s0, r2
	ldr	r2, [ip, #128]
	ldr	r1, [ip, #132]
	vmov	s2, r2
	ldr	r2, [ip, #136]
	ldr	fp, [ip, #140]
	vmov	s6, r2
	vmov	s4, fp
	eor	fp, r10, r0
	vmov	s5, fp
	eor	fp, r1, r2
	vmov	s7, fp
	eor	fp, r8, r4
	eor	r2, lr, r0
	vmov	s8, r7
	eor	r8, r7, r9
	eor	r7, r3, r8
	eor	r7, fp, r7
	vmov	s9, r7
	eor	r7, r5, r10
	eor	r8, r6, r8
	vmov	s10, fp
	eor	r7, r7, r4
	vmov	s13, r4
	vmov	fp, s3
	vmov	s11, r0
	eor	r0, r3, fp
	vmov	s12, r3
	vmov	r3, s1
	vmov	r4, s2
	vmov	s14, r6
	eor	r6, r3, r4
	eor	r4, r9, r0
	eor	r6, r6, r2
	eor	r7, r7, r4
	eor	r6, r6, r4
	ldr	r4, [ip, #24]
	vmov	s15, r8
	eor	r7, r7, r4
	str	r7, [ip, #24]
	eor	r7, r7, r9
	ldr	r4, [ip, #40]
	eor	r9, lr, r9
	eor	r6, r6, r4
	str	r6, [ip, #40]
	eor	r6, r6, lr
	str	r6, [ip, #168]
	eor	r6, fp, r5
	eor	r6, r6, r2
	eor	r4, r1, r10
	str	r7, [ip, #152]
	eor	r4, r4, r0
	eor	r6, r6, r8
	ldr	r2, [ip, #28]
	eor	r6, r6, r2
	str	r6, [ip, #28]
	eor	r6, r6, r10
	str	r6, [ip, #156]
	vmov	r10, s5
	eor	r8, r3, r10
	vmov	r10, s13
	eor	r8, r10, r8
	vmov	r2, s4
	vmov	r6, s14
	eor	r7, r2, r6
	eor	r9, r9, r8
	ldr	r10, [ip, #20]
	eor	r9, r9, r10
	str	r9, [ip, #20]
	vmov	r10, s11
	eor	r9, r9, r10
	eor	r10, r10, r7
	eor	r7, r3, r7
	str	r9, [ip, #148]
	eor	r9, fp, r7
	vmov	r3, s10
	eor	r9, r9, r3
	ldr	r3, [ip, #48]
	eor	r7, r5, r7
	eor	r9, r9, r3
	eor	r10, r10, r0
	ldr	r3, [ip, #176]
	str	r9, [ip, #48]
	eor	r9, r9, r3
	str	r9, [ip, #176]
	eor	r4, r4, r7
	ldr	r3, [ip, #60]
	ldr	r9, [ip, #4]
	eor	r4, r4, r3
	str	r4, [ip, #60]
	eor	r4, r4, r6
	vmov	r3, s2
	eor	r7, r3, r7
	str	r4, [ip, #188]
	eor	lr, lr, r7
	vmov	r4, s7
	eor	lr, lr, r4
	eor	lr, lr, r9
	str	lr, [ip, #4]
	eor	lr, lr, r1
	str	lr, [ip, #132]
	eor	r4, r2, r4
	vmov	r9, s9
	ldr	lr, [ip, #36]
	eor	r4, r4, r9
	eor	r4, r4, lr
	str	r4, [ip, #36]
	eor	r4, r4, r5
	str	r4, [ip, #164]
	vmov	r4, s12
	eor	r5, r4, r5
	eor	r5, r5, r6
	vmov	lr, s8
	eor	r6, r1, r6
	eor	r1, lr, r1
	vmov	lr, s0
	eor	r6, r6, lr
	eor	r6, r6, r8
	ldr	r8, [ip, #44]
	eor	r6, r6, r8
	str	r6, [ip, #44]
	eor	r6, r6, fp
	str	r6, [ip, #172]
	eor	r6, r2, lr
	eor	r6, r6, r0
	eor	r6, r6, r1
	ldr	r0, [ip, #0]
	vmov	r8, s5
	eor	r6, r6, r0
	str	r6, [ip, #0]
	eor	r6, r6, r3
	str	r6, [ip, #128]
	eor	r0, fp, lr
	vmov	r6, s6
	eor	lr, r6, lr
	eor	r5, r5, lr
	eor	r0, r0, r8
	eor	r5, r5, r1
	eor	fp, fp, lr
	eor	r8, r8, r7
	eor	r10, r10, lr
	eor	r3, r3, lr
	vmov	r1, s15
	eor	r3, r3, r1
	ldr	r1, [ip, #56]
	eor	r8, r8, r9
	eor	r3, r3, r1
	str	r3, [ip, #56]
	ldr	r1, [ip, #52]
	eor	r3, r3, r4
	eor	r10, r10, r1
	ldr	r1, [ip, #16]
	str	r10, [ip, #52]
	eor	r0, r0, r1
	ldr	r1, [ip, #12]
	eor	fp, fp, r7
	eor	r5, r5, r1
	str	r5, [ip, #12]
	ldr	r1, [ip, #32]
	eor	r5, r5, r2
	eor	r8, r8, r1
	ldr	r1, [ip, #8]
	str	r0, [ip, #16]
	eor	fp, fp, r1
	str	fp, [ip, #8]
	vmov	r1, s1
	eor	r10, r10, r1
	eor	fp, fp, r6
	vmov	r1, s13
	eor	r0, r0, r1
	str	r0, [ip, #144]
	str	r8, [ip, #32]
	vmov	r0, s8
	eor	r8, r8, r0
	str	r5, [ip, #140]
	str	r10, [ip, #180]
	str	fp, [ip, #136]
	str	r3, [ip, #184]
	str	r8, [ip, #160]
	add	ip, ip, #192
	ldr	r7, [ip, #144]
	ldr	r8, [ip, #148]
	ldr	r0, [ip, #152]
	ldr	r4, [ip, #156]
	ldr	r6, [ip, #160]
	ldr	r10, [ip, #164]
	ldr	r1, [ip, #168]
	ldr	fp, [ip, #172]
	ldr	r5, [ip, #176]
	ldr	r3, [ip, #180]
	ldr	r9, [ip, #184]
	vmov	s2, r7
	vmov	s1, r3
	eor	r3, r0, r7
	ldr	lr, [ip, #140]
	eor	r7, fp, r8
	vmov	s7, r7
	eor	r7, r1, r0
	ldr	r2, [ip, #24]
	vmov	s10, r7
	vmov	s0, r4
	vmov	s3, r8
	ldr	r7, [ip, #132]
	eor	r8, r5, r6
	ldr	r4, [ip, #188]
	vmov	s8, r1
	vmov	s4, r8
	eor	r8, r1, r4
	vmov	s5, r4
	eor	r1, r9, fp
	eor	r1, r1, r10
	eor	r1, r1, r3
	eor	r1, r1, r2
	vmov	s11, r9
	vmov	r2, s1
	str	r1, [ip, #24]
	eor	r4, fp, lr
	eor	r1, r1, r0
	vmov	s6, r4
	str	r1, [ip, #152]
	eor	r0, r9, lr
	eor	r9, r6, r0
	vmov	s12, r9
	eor	r9, r5, r0
	ldr	r4, [ip, #136]
	eor	r0, r0, r8
	eor	r1, r5, fp
	vmov	s9, r1
	eor	fp, r4, r2
	eor	r3, r9, r3
	eor	r0, r0, fp
	vmov	r5, s7
	eor	r8, r10, r8
	eor	r9, r7, r9
	ldr	r1, [ip, #12]
	eor	r0, r0, r5
	eor	fp, r8, fp
	eor	r8, r6, r8
	eor	r9, r9, r8
	vmov	s13, fp
	eor	r9, r9, r1
	vmov	fp, s0
	ldr	r1, [ip, #52]
	str	r9, [ip, #12]
	eor	r5, fp, r5
	eor	r0, r0, r1
	eor	r9, r9, lr
	str	r0, [ip, #52]
	ldr	r1, [ip, #28]
	eor	r0, r0, r2
	str	r0, [ip, #180]
	str	r9, [ip, #140]
	eor	r5, r5, r8
	eor	r0, r6, r3
	eor	r5, r5, r1
	ldr	r9, [ip, #36]
	str	r5, [ip, #28]
	eor	r3, r4, r3
	eor	r8, r10, r7
	eor	r5, r5, fp
	vmov	r1, s3
	eor	r3, r3, r8
	eor	r3, r3, r9
	str	r3, [ip, #36]
	str	r5, [ip, #156]
	eor	r3, r3, r10
	eor	r5, r7, r1
	vmov	r10, s10
	vmov	r9, s6
	str	r3, [ip, #164]
	eor	r3, r2, fp
	eor	r9, r9, r3
	eor	r9, r9, r8
	vmov	fp, s5
	ldr	r8, [ip, #60]
	eor	r9, r9, r8
	vmov	r8, s11
	str	r9, [ip, #60]
	eor	r2, r8, r2
	eor	r2, r2, r10
	eor	r9, r9, fp
	str	r9, [ip, #188]
	vmov	r9, s13
	eor	r6, lr, r9
	ldr	r9, [ip, #4]
	eor	lr, lr, fp
	eor	r6, r6, r9
	str	r6, [ip, #4]
	eor	r6, r6, r7
	eor	fp, fp, r3
	str	r6, [ip, #132]
	ldr	r6, [ip, #20]
	eor	r3, r3, r10
	eor	r3, r3, r6
	str	r3, [ip, #20]
	eor	r5, r5, fp
	vmov	r6, s4
	eor	r3, r3, r1
	str	r3, [ip, #148]
	ldr	r3, [ip, #128]
	eor	r1, r3, r1
	eor	r0, r0, r1
	eor	r2, r2, r1
	eor	r6, r6, r3
	eor	r0, r0, fp
	ldr	r1, [ip, #56]
	eor	r6, r6, r4
	eor	r6, r6, r10
	eor	r6, r6, r1
	ldr	r1, [ip, #40]
	str	r6, [ip, #56]
	eor	r2, r2, r1
	eor	r6, r6, r8
	str	r2, [ip, #40]
	ldr	r1, [ip, #32]
	str	r6, [ip, #184]
	eor	r0, r0, r1
	ldr	r1, [ip, #160]
	vmov	r6, s12
	str	r0, [ip, #32]
	eor	r0, r0, r1
	str	r0, [ip, #160]
	vmov	r0, s8
	vmov	r1, s9
	eor	r2, r2, r0
	eor	r0, r0, r1
	str	r2, [ip, #168]
	vmov	r2, s0
	eor	r6, r6, r0
	eor	r2, r2, r0
	ldr	r0, [ip, #0]
	eor	r6, r6, r0
	str	r6, [ip, #0]
	eor	r6, r6, r3
	ldr	r0, [ip, #16]
	str	r6, [ip, #128]
	eor	r2, r2, r0
	str	r2, [ip, #16]
	vmov	r0, s2
	eor	r2, r2, r0
	eor	r0, r0, r1
	eor	lr, lr, r0
	eor	r5, r5, r0
	eor	r3, r3, r1
	ldr	r0, [ip, #48]
	str	r2, [ip, #144]
	eor	lr, lr, r0
	vmov	r0, s13
	eor	r3, r3, r0
	ldr	r0, [ip, #8]
	str	lr, [ip, #48]
	eor	r3, r3, r0
	str	r3, [ip, #8]
	ldr	r0, [ip, #44]
	eor	r3, r3, r4
	eor	r5, r5, r0
	ldr	r0, [ip, #172]
	str	r3, [ip, #136]
	str	r5, [ip, #44]
	eor	r5, r5, r0
	ldr	r0, [ip, #176]
	str	r5, [ip, #172]
	eor	lr, lr, r0
	str	lr, [ip, #176]
	add	ip, ip, #64
	ldr	r0, [ip, #188]
	ldr	r4, [ip, #160]
	ldr	r5, [ip, #164]
	ldr	r6, [ip, #168]
	ldr	r7, [ip, #172]
	ldr	r8, [ip, #176]
	ldr	r9, [ip, #180]
	ldr	r10, [ip, #184]
	ldr	r3, [ip, #156]
	vmov	s0, r8
	ldr	r2, [ip, #152]
	vmov	s1, r0
	ldr	r1, [ip, #148]
	ldr	fp, [ip, #20]
	ldr	lr, [ip, #24]
	eor	r8, r6, r9
	eor	r0, r3, r2
	eor	r0, r0, r8
	eor	r0, r0, fp
	str	r0, [ip, #20]
	eor	r0, r0, r1
	eor	fp, r9, r3
	str	r0, [ip, #148]
	eor	r0, r10, r2
	vmov	s4, r10
	vmov	s2, fp
	vmov	s3, r3
	ldr	r3, [ip, #144]
	vmov	s5, r4
	eor	r10, r6, r4
	eor	r4, r7, r5
	eor	r4, r4, r3
	eor	r4, r4, r0
	eor	r4, r4, lr
	str	r4, [ip, #24]
	eor	r4, r4, r2
	str	r4, [ip, #152]
	ldr	r4, [ip, #128]
	ldr	lr, [ip, #132]
	eor	r9, r8, r0
	vmov	s6, r0
	ldr	r0, [ip, #136]
	ldr	fp, [ip, #140]
	eor	r2, r0, r2
	eor	r2, r2, r10
	vmov	s7, r2
	eor	r2, r5, lr
	vmov	s8, lr
	eor	r8, r0, r8
	eor	lr, r0, r2
	vmov	r0, s1
	vmov	s9, r2
	eor	r2, r7, r0
	eor	r0, r1, r2
	eor	r1, r4, r1
	vmov	s10, r1
	eor	r9, r9, r1
	ldr	r1, [ip, #40]
	vmov	s11, r6
	eor	r9, r9, r1
	str	r9, [ip, #40]
	eor	r9, r9, r6
	str	r9, [ip, #168]
	vmov	r1, s0
	eor	r9, r1, fp
	vmov	s12, r4
	vmov	r6, s4
	eor	r4, r6, fp
	eor	r4, r4, r8
	eor	r8, r5, r8
	vmov	s13, r8
	eor	r4, r4, r0
	ldr	r8, [ip, #52]
	vmov	s14, r0
	eor	r4, r4, r8
	ldr	r8, [ip, #180]
	str	r4, [ip, #52]
	eor	r4, r4, r8
	str	r4, [ip, #180]
	vmov	r4, s3
	eor	r8, r5, r4
	eor	r8, r8, r10
	eor	r8, r8, r0
	ldr	r0, [ip, #28]
	eor	r8, r8, r0
	eor	r0, r3, r9
	str	r8, [ip, #28]
	eor	r9, r6, r9
	eor	r8, r8, r4
	str	r8, [ip, #156]
	eor	r10, r10, r9
	vmov	r8, s6
	eor	r8, r8, r0
	eor	r0, r2, r0
	ldr	r9, [ip, #48]
	eor	lr, lr, r8
	eor	r0, r0, r9
	str	r0, [ip, #48]
	ldr	r9, [ip, #36]
	eor	r0, r0, r1
	eor	lr, lr, r9
	str	lr, [ip, #36]
	eor	lr, lr, r5
	str	lr, [ip, #164]
	str	r0, [ip, #176]
	eor	r0, r7, fp
	vmov	r5, s9
	eor	r0, r0, r5
	vmov	r9, s1
	eor	r5, r9, r5
	eor	r5, r5, r10
	ldr	lr, [ip, #12]
	eor	r10, r7, r10
	eor	r5, r5, lr
	str	r5, [ip, #12]
	eor	r5, r5, fp
	str	r5, [ip, #140]
	ldr	lr, [ip, #0]
	vmov	r5, s2
	eor	r10, r10, lr
	eor	r0, r0, r5
	str	r10, [ip, #0]
	vmov	lr, s12
	eor	r10, r10, lr
	str	r10, [ip, #128]
	eor	lr, r1, lr
	eor	fp, fp, r9
	vmov	r10, s13
	eor	r2, r2, lr
	eor	r2, r2, r10
	eor	fp, fp, r10
	vmov	r10, s7
	eor	r10, r10, lr
	ldr	lr, [ip, #8]
	eor	r2, r2, lr
	ldr	lr, [ip, #56]
	str	r2, [ip, #8]
	eor	r10, r10, lr
	str	r10, [ip, #56]
	ldr	lr, [ip, #4]
	eor	r10, r10, r6
	eor	fp, fp, lr
	str	fp, [ip, #4]
	vmov	lr, s8
	eor	fp, fp, lr
	eor	lr, r1, lr
	str	fp, [ip, #132]
	ldr	fp, [ip, #136]
	str	r10, [ip, #184]
	eor	r2, r2, fp
	str	r2, [ip, #136]
	ldr	r2, [ip, #60]
	eor	lr, lr, r3
	eor	r0, r0, r2
	str	r0, [ip, #60]
	eor	r0, r0, r9
	str	r0, [ip, #188]
	vmov	r0, s14
	eor	lr, lr, r0
	eor	r1, r1, r7
	vmov	r0, s11
	eor	r1, r1, r0
	eor	r1, r1, r4
	ldr	r0, [ip, #16]
	eor	lr, lr, r5
	eor	r1, r1, r0
	str	r1, [ip, #16]
	eor	r1, r1, r3
	str	r1, [ip, #144]
	ldr	r0, [ip, #44]
	vmov	r1, s10
	eor	lr, lr, r0
	str	lr, [ip, #44]
	eor	lr, lr, r7
	vmov	r0, s5
	eor	r9, r0, r9
	eor	r9, r9, r5
	eor	r9, r9, r1
	str	lr, [ip, #172]
	eor	r9, r9, r8
	ldr	r1, [ip, #32]
	eor	r9, r9, r1
	str	r9, [ip, #32]
	eor	r9, r9, r0
	str	r9, [ip, #160]
	add	ip, ip, #192
	ldr	r1, [ip, #148]
	ldr	r2, [ip, #152]
	ldr	r3, [ip, #156]
	ldr	r4, [ip, #160]
	ldr	r5, [ip, #164]
	ldr	r6, [ip, #168]
	ldr	r7, [ip, #172]
	ldr	r8, [ip, #176]
	ldr	r9, [ip, #180]
	ldr	r10, [ip, #184]
	ldr	fp, [ip, #188]
	vmov	s2, r9
	eor	r9, r8, r7
	ldr	r0, [ip, #144]
	vmov	s0, r10
	eor	lr, r10, r7
	vmov	s3, r7
	ldr	r7, [ip, #140]
	vmov	s1, r4
	eor	r4, r7, r8
	vmov	s4, r7
	vmov	s6, r4
	eor	r4, r6, r2
	eor	r4, r4, r3
	ldr	r10, [ip, #16]
	eor	r4, r4, r9
	eor	r4, r4, r10
	str	r4, [ip, #16]
	eor	r4, r4, r0
	str	r4, [ip, #144]
	eor	r7, r3, r1
	vmov	s5, r1
	eor	r1, r0, r7
	eor	r8, r2, r0
	eor	r10, r5, lr
	eor	r8, r8, r10
	vmov	s7, r8
	eor	r0, fp, r0
	eor	r7, r7, r10
	ldr	r8, [ip, #24]
	vmov	r4, s1
	eor	r7, r7, r8
	str	r7, [ip, #24]
	eor	r7, r7, r2
	str	r7, [ip, #152]
	eor	r8, r6, r5
	vmov	r7, s2
	vmov	s8, r5
	vmov	s12, r6
	eor	r10, r7, r10
	eor	r8, fp, r8
	vmov	r5, s6
	vmov	s9, r9
	eor	r9, r5, r1
	vmov	s10, r9
	eor	r9, r4, r2
	ldr	r4, [ip, #128]
	vmov	s11, r2
	ldr	r2, [ip, #132]
	ldr	r6, [ip, #136]
	vmov	s13, r4
	eor	r7, r4, r9
	vmov	r4, s3
	eor	r9, r4, r9
	eor	r9, r9, r1
	vmov	s14, r1
	eor	r1, r5, lr
	ldr	r4, [ip, #28]
	eor	r9, r9, r8
	eor	r9, r9, r4
	str	r9, [ip, #28]
	eor	r9, r9, r3
	eor	r5, r2, r5
	vmov	s6, r2
	eor	r3, r3, r5
	vmov	r4, s4
	str	r9, [ip, #156]
	eor	r9, r6, r4
	vmov	r4, s5
	eor	r9, r9, r4
	eor	r0, r0, r1
	ldr	r2, [ip, #48]
	eor	r3, r3, r10
	eor	r0, r0, r2
	ldr	r2, [ip, #176]
	str	r0, [ip, #48]
	eor	r0, r0, r2
	str	r0, [ip, #176]
	ldr	r0, [ip, #60]
	vmov	r2, s2
	eor	r3, r3, r0
	str	r3, [ip, #60]
	eor	r3, r3, fp
	str	r3, [ip, #188]
	vmov	r0, s12
	eor	r3, r0, r2
	eor	r9, r9, r3
	eor	r9, r9, lr
	vmov	lr, s11
	eor	fp, fp, r3
	eor	lr, lr, r3
	ldr	r3, [ip, #20]
	eor	lr, lr, r3
	ldr	r3, [ip, #52]
	str	lr, [ip, #20]
	eor	r9, r9, r3
	eor	lr, lr, r4
	eor	r4, r4, r7
	str	r9, [ip, #52]
	eor	r9, r9, r2
	str	r9, [ip, #180]
	str	lr, [ip, #148]
	eor	r7, fp, r7
	vmov	r2, s0
	vmov	r3, s10
	eor	r7, r2, r7
	eor	r3, r3, r7
	eor	r4, r4, r10
	ldr	r9, [ip, #40]
	eor	r7, r6, r7
	eor	r4, r4, r9
	str	r4, [ip, #40]
	eor	r4, r4, r0
	str	r4, [ip, #168]
	ldr	r4, [ip, #32]
	eor	r0, r6, r0
	eor	r3, r3, r4
	ldr	r4, [ip, #56]
	str	r3, [ip, #32]
	eor	r7, r7, r4
	vmov	r4, s1
	eor	r3, r3, r4
	eor	r0, r0, r4
	str	r7, [ip, #56]
	str	r3, [ip, #160]
	eor	r0, r0, r1
	eor	r7, r7, r2
	ldr	r1, [ip, #0]
	str	r7, [ip, #184]
	eor	r0, r0, r1
	vmov	r1, s13
	str	r0, [ip, #0]
	eor	r0, r0, r1
	eor	r2, r2, r1
	eor	r2, r2, r4
	str	r0, [ip, #128]
	vmov	r0, s6
	eor	r4, r0, r4
	eor	r2, r2, r8
	vmov	r1, s14
	eor	r4, r4, fp
	eor	r4, r4, r1
	vmov	r1, s9
	eor	r4, r4, r1
	ldr	r1, [ip, #44]
	vmov	r3, s8
	eor	r4, r4, r1
	str	r4, [ip, #44]
	vmov	r1, s3
	eor	r4, r4, r1
	eor	r1, r1, r5
	str	r4, [ip, #172]
	eor	fp, r3, fp
	eor	r1, r1, fp
	ldr	r4, [ip, #8]
	eor	r5, r6, r5
	eor	r1, r1, r4
	str	r1, [ip, #8]
	eor	r1, r1, r6
	str	r1, [ip, #136]
	vmov	r4, s7
	eor	r2, r2, r5
	ldr	r1, [ip, #12]
	eor	fp, r6, fp
	eor	r2, r2, r1
	ldr	r1, [ip, #4]
	eor	r4, r4, r5
	eor	fp, fp, r1
	str	fp, [ip, #4]
	ldr	r1, [ip, #36]
	eor	fp, fp, r0
	eor	r4, r4, r1
	str	r4, [ip, #36]
	eor	r4, r4, r3
	str	r2, [ip, #12]
	vmov	r1, s4
	eor	r2, r2, r1
	str	fp, [ip, #132]
	str	r2, [ip, #140]
	str	r4, [ip, #164]
	add	ip, ip, #64
	ldr	r0, [ip, #144]
	ldr	r1, [ip, #148]
	ldr	r2, [ip, #152]
	ldr	r3, [ip, #156]
	ldr	r4, [ip, #160]
	ldr	r5, [ip, #164]
	ldr	r6, [ip, #168]
	ldr	r7, [ip, #172]
	ldr	r8, [ip, #176]
	ldr	r9, [ip, #180]
	ldr	r10, [ip, #184]
	ldr	fp, [ip, #188]
	vmov	s0, r1
	eor	r1, r6, r2
	vmov	s1, r2
	vmov	s3, r1
	vmov	s4, r3
	ldr	lr, [ip, #132]
	ldr	r1, [ip, #136]
	ldr	r3, [ip, #140]
	vmov	s5, r6
	eor	r6, r10, r3
	eor	r2, fp, r0
	vmov	s2, r0
	vmov	s6, r10
	eor	r10, r3, fp
	vmov	s7, r10
	eor	r2, r2, r6
	ldr	r0, [ip, #48]
	vmov	s9, lr
	eor	r10, r9, r6
	vmov	s8, r9
	eor	r9, lr, r5
	vmov	s10, r5
	eor	r5, r8, r7
	eor	r2, r2, r5
	eor	r2, r2, r0
	vmov	s11, r7
	str	r2, [ip, #48]
	eor	r2, r2, r8
	ldr	lr, [ip, #128]
	str	r2, [ip, #176]
	eor	r8, lr, r8
	eor	r2, r4, fp
	eor	r10, r10, r9
	vmov	s12, r6
	eor	r7, r1, r6
	eor	r6, r5, r9
	ldr	r0, [ip, #0]
	eor	r9, r2, r9
	vmov	s13, r2
	vmov	r2, s5
	vmov	s14, r1
	eor	r1, r2, r7
	eor	r9, r9, r1
	vmov	s15, r8
	eor	r9, r9, r8
	ldr	r8, [ip, #12]
	eor	r9, r9, r8
	str	r9, [ip, #12]
	eor	r9, r9, r3
	eor	r3, r4, r5
	eor	r3, r3, r1
	eor	r3, r3, r0
	str	r3, [ip, #0]
	vmov	r1, s4
	eor	r5, r1, r5
	eor	r3, r3, lr
	vmov	r0, s3
	str	r3, [ip, #128]
	str	r9, [ip, #140]
	eor	r10, r10, r5
	ldr	r3, [ip, #60]
	eor	r0, r0, r5
	eor	r10, r10, r3
	ldr	r3, [ip, #16]
	str	r10, [ip, #60]
	eor	r0, r0, r3
	eor	r10, r10, fp
	str	r10, [ip, #188]
	vmov	r3, s2
	vmov	r8, s1
	str	r0, [ip, #16]
	eor	r0, r0, r3
	str	r0, [ip, #144]
	vmov	r0, s10
	eor	r9, r8, r3
	eor	r9, r9, r7
	ldr	r10, [ip, #36]
	eor	r9, r9, r6
	eor	r9, r9, r10
	str	r9, [ip, #36]
	eor	r9, r9, r0
	str	r9, [ip, #164]
	vmov	r9, s8
	eor	r10, r2, r9
	vmov	r2, s7
	eor	r2, r2, r10
	eor	r2, r2, r6
	ldr	r6, [ip, #8]
	eor	fp, fp, r0
	eor	r2, r2, r6
	eor	r7, r10, r7
	vmov	r6, s14
	str	r2, [ip, #8]
	eor	r2, r2, r6
	str	r2, [ip, #136]
	eor	r6, r6, r10
	eor	fp, fp, r6
	ldr	r2, [ip, #4]
	eor	fp, fp, r2
	vmov	r2, s9
	str	fp, [ip, #4]
	eor	fp, fp, r2
	eor	r2, r2, r3
	str	fp, [ip, #132]
	vmov	fp, s13
	eor	r2, r2, fp
	eor	r2, r2, r5
	eor	fp, r8, fp
	eor	r3, r1, r3
	vmov	r5, s6
	eor	r1, r5, lr
	eor	r1, r1, fp
	eor	r3, fp, r3
	eor	lr, lr, r4
	eor	r1, r1, r6
	ldr	r6, [ip, #56]
	eor	lr, lr, r9
	eor	r1, r1, r6
	str	r1, [ip, #56]
	eor	r1, r1, r5
	str	r1, [ip, #184]
	vmov	r1, s0
	eor	r6, r1, r10
	vmov	fp, s12
	eor	lr, lr, r8
	eor	r2, r2, r6
	eor	fp, fp, r6
	vmov	r6, s15
	eor	fp, fp, r6
	ldr	r6, [ip, #44]
	eor	r10, r8, r10
	eor	r2, r2, r6
	str	r2, [ip, #44]
	vmov	r6, s11
	eor	r2, r2, r6
	eor	r6, r6, r1
	str	r2, [ip, #172]
	ldr	r2, [ip, #20]
	eor	r0, r0, r6
	eor	r10, r10, r2
	str	r10, [ip, #20]
	eor	r10, r10, r1
	eor	r5, r5, r0
	vmov	r2, s5
	eor	r0, r2, r0
	eor	fp, fp, r3
	ldr	r1, [ip, #32]
	eor	r0, r0, r3
	eor	fp, fp, r1
	str	fp, [ip, #32]
	eor	fp, fp, r4
	str	r10, [ip, #148]
	eor	r7, r7, r6
	ldr	r1, [ip, #52]
	str	fp, [ip, #160]
	eor	r7, r7, r1
	str	r7, [ip, #52]
	eor	r7, r7, r9
	eor	lr, lr, r5
	ldr	r3, [ip, #40]
	vmov	r1, s4
	eor	lr, lr, r3
	str	lr, [ip, #40]
	eor	lr, lr, r2
	ldr	r3, [ip, #28]
	str	r7, [ip, #180]
	eor	r0, r0, r3
	str	r0, [ip, #28]
	eor	r0, r0, r1
	eor	r5, r1, r5
	ldr	r2, [ip, #24]
	str	lr, [ip, #168]
	eor	r5, r5, r2
	str	r5, [ip, #24]
	eor	r5, r5, r8
	str	r5, [ip, #152]
	str	r0, [ip, #156]
	add	ip, ip, #192
	ldr	r0, [ip, #148]
	ldr	r1, [ip, #152]
	ldr	r2, [ip, #156]
	ldr	r3, [ip, #160]
	ldr	r4, [ip, #164]
	ldr	r5, [ip, #168]
	ldr	r6, [ip, #172]
	ldr	r7, [ip, #176]
	ldr	r8, [ip, #180]
	ldr	r9, [ip, #184]
	ldr	r10, [ip, #188]
	ldr	lr, [ip, #140]
	ldr	fp, [ip, #144]
	vmov	s0, lr
	ldr	lr, [ip, #132]
	vmov	s2, r4
	vmov	s1, lr
	ldr	lr, [ip, #136]
	vmov	s6, r1
	eor	r4, lr, r5
	vmov	s3, r4
	ldr	r4, [ip, #128]
	vmov	s5, lr
	vmov	s4, r4
	eor	lr, r1, fp
	eor	r4, r2, r1
	vmov	s7, lr
	eor	r1, r9, r8
	eor	lr, r6, r9
	vmov	s9, r1
	vmov	s8, lr
	eor	lr, r10, fp
	vmov	s10, r5
	eor	r1, r5, r0
	eor	r5, r7, r3
	eor	r5, r5, r2
	vmov	s11, r0
	eor	r5, r5, r0
	eor	r0, r9, r1
	vmov	s12, r9
	vmov	r9, s2
	vmov	s13, r0
	eor	r0, r10, r9
	vmov	r9, s0
	eor	r10, r9, r2
	vmov	s14, r10
	eor	r10, r7, r6
	eor	r4, r4, r10
	ldr	r9, [ip, #16]
	eor	r4, r4, r1
	eor	r4, r4, r9
	str	r4, [ip, #16]
	eor	r4, r4, fp
	eor	fp, fp, r1
	str	r4, [ip, #144]
	vmov	r1, s1
	eor	r4, r1, r8
	eor	r5, r5, r4
	eor	r4, r0, r4
	ldr	r9, [ip, #44]
	eor	r5, r5, lr
	eor	r5, r5, r9
	str	r5, [ip, #44]
	eor	r5, r5, r6
	str	r5, [ip, #172]
	eor	r6, r6, r3
	eor	r6, r6, r0
	ldr	r5, [ip, #28]
	eor	r6, r6, fp
	eor	r6, r6, r5
	str	r6, [ip, #28]
	eor	r6, r6, r2
	str	r6, [ip, #156]
	vmov	r5, s0
	eor	r6, r5, r10
	eor	r2, r2, r6
	eor	r0, r7, r0
	eor	r2, r2, r4
	ldr	r9, [ip, #60]
	vmov	r5, s13
	eor	r2, r2, r9
	vmov	r9, s9
	eor	r9, r9, r6
	eor	r9, r9, lr
	ldr	lr, [ip, #188]
	str	r2, [ip, #60]
	eor	r2, r2, lr
	str	r2, [ip, #188]
	ldr	r2, [ip, #48]
	vmov	lr, s7
	eor	r9, r9, r2
	str	r9, [ip, #48]
	eor	r9, r9, r7
	vmov	r2, s10
	eor	r10, r2, r10
	str	r9, [ip, #176]
	eor	r10, r10, r4
	ldr	r7, [ip, #8]
	vmov	r9, s4
	eor	r10, r10, r7
	vmov	r7, s5
	str	r10, [ip, #8]
	eor	r10, r10, r7
	eor	r7, r7, r6
	str	r10, [ip, #136]
	vmov	r10, s3
	eor	r4, r9, r4
	eor	r4, r4, r10
	eor	r5, r5, r7
	eor	lr, lr, r7
	ldr	r7, [ip, #52]
	eor	r6, r6, r10
	eor	r5, r5, r7
	str	r5, [ip, #52]
	ldr	r7, [ip, #4]
	eor	r5, r5, r8
	eor	r4, r4, r7
	str	r4, [ip, #4]
	eor	r4, r4, r1
	str	r5, [ip, #180]
	str	r4, [ip, #132]
	vmov	r4, s6
	vmov	r5, s12
	eor	r8, r8, r4
	eor	r7, r3, r5
	eor	r4, r9, r7
	eor	r7, r1, r7
	eor	r1, r1, r2
	eor	r1, r1, r4
	eor	r4, r8, r4
	eor	lr, lr, r7
	eor	r6, r6, r7
	ldr	r7, [ip, #36]
	eor	r10, r10, r4
	eor	lr, lr, r7
	ldr	r7, [ip, #0]
	eor	r1, r1, r0
	eor	r6, r6, r7
	ldr	r7, [ip, #56]
	str	r6, [ip, #0]
	eor	r10, r10, r7
	str	r10, [ip, #56]
	eor	r10, r10, r5
	ldr	r5, [ip, #12]
	eor	r6, r6, r9
	eor	r1, r1, r5
	str	lr, [ip, #36]
	eor	r8, r8, fp
	ldr	r7, [ip, #20]
	vmov	r5, s11
	eor	r8, r8, r7
	str	r8, [ip, #20]
	vmov	r7, s2
	eor	lr, lr, r7
	eor	r8, r8, r5
	eor	r7, r7, r5
	str	lr, [ip, #164]
	str	r1, [ip, #12]
	vmov	r5, s0
	eor	r1, r1, r5
	str	r1, [ip, #140]
	vmov	r1, s14
	eor	r1, r1, r4
	eor	r1, r1, fp
	eor	r1, r1, r0
	ldr	r0, [ip, #32]
	str	r10, [ip, #184]
	eor	r1, r1, r0
	str	r1, [ip, #32]
	eor	r1, r1, r3
	str	r1, [ip, #160]
	vmov	r0, s8
	str	r6, [ip, #128]
	str	r8, [ip, #148]
	eor	r0, r0, r7
	eor	r4, r4, r7
	ldr	r1, [ip, #40]
	eor	r4, r4, r1
	str	r4, [ip, #40]
	eor	r4, r4, r2
	ldr	r1, [ip, #24]
	str	r4, [ip, #168]
	eor	r0, r0, r1
	vmov	r1, s6
	str	r0, [ip, #24]
	eor	r0, r0, r1
	str	r0, [ip, #152]
	add	ip, ip, #64
	ldr	r0, [ip, #152]
	ldr	r1, [ip, #156]
	ldr	r2, [ip, #160]
	ldr	r3, [ip, #164]
	ldr	r4, [ip, #168]
	ldr	r5, [ip, #172]
	ldr	r6, [ip, #176]
	ldr	r7, [ip, #180]
	ldr	r8, [ip, #184]
	ldr	r9, [ip, #188]
	vmov	s0, r7
	ldr	r7, [ip, #136]
	ldr	lr, [ip, #140]
	ldr	r10, [ip, #144]
	ldr	fp, [ip, #148]
	vmov	s1, r7
	eor	r7, r8, fp
	vmov	s2, r7
	eor	r7, r6, r4
	vmov	s5, r9
	vmov	s3, r7
	eor	r7, r4, r1
	vmov	s4, r3
	eor	r7, r7, r0
	eor	r9, r6, r5
	eor	r7, r7, fp
	ldr	r3, [ip, #16]
	eor	r7, r7, r9
	eor	r7, r7, r3
	str	r7, [ip, #16]
	eor	r7, r7, r10
	str	r7, [ip, #144]
	eor	r7, r8, r10
	eor	r3, r0, r10
	eor	r10, fp, r10
	vmov	s6, r0
	eor	r0, r6, r10
	eor	r0, r1, r0
	eor	r6, r5, r4
	vmov	s7, r5
	eor	r5, lr, r9
	eor	r7, r7, r5
	vmov	s8, r9
	vmov	s9, r0
	eor	r6, r6, r2
	vmov	s10, r7
	vmov	r0, s4
	vmov	r9, s5
	eor	r7, r9, r0
	eor	r6, r6, r7
	eor	r6, r6, r10
	vmov	s11, r10
	ldr	r10, [ip, #28]
	vmov	s12, r8
	eor	r6, r6, r10
	str	r6, [ip, #28]
	eor	r6, r6, r1
	str	r6, [ip, #156]
	vmov	r6, s0
	eor	r1, r6, r1
	vmov	r10, s1
	eor	r1, r1, r5
	eor	r5, r10, r5
	eor	r3, r3, r5
	vmov	r10, s2
	eor	r5, r4, r5
	vmov	s2, r4
	eor	r10, r10, r5
	ldr	r4, [ip, #52]
	eor	r10, r10, r4
	str	r10, [ip, #52]
	eor	r10, r10, r6
	str	r10, [ip, #180]
	eor	r6, r2, r8
	ldr	r10, [ip, #132]
	ldr	r4, [ip, #128]
	eor	r8, r10, r2
	eor	r2, r10, r6
	eor	r3, r3, r2
	eor	r5, r5, r2
	ldr	r2, [ip, #36]
	eor	r6, r4, r6
	eor	r3, r3, r2
	str	r3, [ip, #36]
	eor	r3, r3, r0
	str	r3, [ip, #164]
	ldr	r2, [ip, #0]
	eor	r0, r0, fp
	eor	r5, r5, r2
	eor	r2, lr, r7
	str	r5, [ip, #0]
	eor	r7, r10, r7
	eor	r5, r5, r4
	str	r5, [ip, #128]
	vmov	r3, s3
	eor	r3, r3, r7
	eor	r4, r4, r7
	ldr	r5, [ip, #12]
	eor	r3, r3, r6
	eor	r3, r3, r5
	str	r3, [ip, #12]
	eor	r3, r3, lr
	str	r3, [ip, #140]
	ldr	r5, [ip, #60]
	eor	r1, r1, r7
	eor	r1, r1, r5
	str	r1, [ip, #60]
	eor	r1, r1, r9
	str	r1, [ip, #188]
	vmov	r1, s6
	vmov	r3, s0
	eor	r9, r9, r3
	vmov	r5, s10
	eor	r6, r1, r6
	eor	r5, r5, r9
	eor	r8, r8, r9
	vmov	r9, s9
	ldr	lr, [ip, #48]
	eor	r8, r8, r9
	eor	r5, r5, lr
	ldr	lr, [ip, #44]
	str	r5, [ip, #48]
	eor	r8, r8, lr
	str	r8, [ip, #44]
	vmov	lr, s7
	eor	r8, r8, lr
	str	r8, [ip, #172]
	ldr	r8, [ip, #176]
	eor	r5, r5, r8
	str	r5, [ip, #176]
	vmov	r5, s12
	eor	lr, lr, r5
	eor	lr, lr, r0
	ldr	r8, [ip, #24]
	eor	lr, lr, r8
	str	lr, [ip, #24]
	eor	lr, lr, r1
	str	lr, [ip, #152]
	vmov	r8, s2
	eor	lr, r8, r3
	eor	r2, r2, lr
	eor	r2, r2, r6
	eor	r2, r2, r9
	ldr	r9, [ip, #32]
	eor	r3, r3, r6
	eor	r2, r2, r9
	eor	r3, r3, r0
	vmov	r0, s8
	eor	r0, r0, lr
	eor	r0, r0, r7
	str	r2, [ip, #32]
	ldr	r7, [ip, #160]
	eor	r1, r1, lr
	eor	r2, r2, r7
	str	r2, [ip, #160]
	ldr	r2, [ip, #8]
	eor	r0, r0, r2
	str	r0, [ip, #8]
	vmov	r2, s1
	eor	r0, r0, r2
	eor	r2, r2, lr
	str	r0, [ip, #136]
	vmov	r0, s11
	eor	r1, r1, r0
	ldr	r0, [ip, #40]
	eor	r6, r6, r2
	eor	r3, r3, r0
	str	r3, [ip, #40]
	eor	r3, r3, r8
	ldr	r0, [ip, #20]
	str	r3, [ip, #168]
	eor	r1, r1, r0
	str	r1, [ip, #20]
	eor	r1, r1, fp
	str	r1, [ip, #148]
	eor	r4, r4, r2
	ldr	r0, [ip, #4]
	eor	r4, r4, r0
	str	r4, [ip, #4]
	eor	r4, r4, r10
	ldr	r0, [ip, #56]
	str	r4, [ip, #132]
	eor	r6, r6, r0
	str	r6, [ip, #56]
	eor	r6, r6, r5
	str	r6, [ip, #184]
	add	ip, ip, #192
	ldr	r1, [ip, #168]
	ldr	r2, [ip, #172]
	ldr	r3, [ip, #176]
	ldr	r4, [ip, #180]
	ldr	r5, [ip, #184]
	ldr	r6, [ip, #188]
	vmov	s0, r4
	ldr	r8, [ip, #132]
	ldr	r9, [ip, #136]
	ldr	r10, [ip, #140]
	ldr	fp, [ip, #144]
	ldr	lr, [ip, #148]
	ldr	r4, [ip, #152]
	vmov	s3, r9
	vmov	s2, lr
	vmov	s10, r10
	ldr	lr, [ip, #160]
	ldr	r0, [ip, #164]
	vmov	s6, lr
	eor	r9, r1, r3
	eor	r7, r5, r3
	vmov	s1, r5
	vmov	s9, r7
	vmov	s7, r8
	ldr	r5, [ip, #156]
	vmov	s4, r1
	eor	r1, r6, lr
	eor	r1, r1, r3
	eor	r1, r1, r4
	vmov	s5, r1
	eor	r1, r0, r6
	vmov	s8, r1
	eor	lr, r8, r1
	eor	r8, fp, r1
	eor	r1, r10, r7
	eor	r7, r10, r2
	eor	r10, r5, lr
	eor	lr, r3, lr
	vmov	s11, lr
	eor	lr, fp, r5
	vmov	s12, r7
	vmov	s13, lr
	ldr	lr, [ip, #60]
	eor	r7, r2, r1
	eor	r10, r10, r7
	eor	r10, r10, lr
	vmov	lr, s7
	str	r10, [ip, #60]
	eor	r10, r10, r6
	eor	r7, fp, r7
	str	r10, [ip, #188]
	ldr	r10, [ip, #48]
	eor	r7, r7, r10
	str	r7, [ip, #48]
	eor	r7, r7, r3
	str	r7, [ip, #176]
	eor	r3, r2, r4
	ldr	r7, [ip, #16]
	eor	r9, r9, r3
	eor	r9, r9, r7
	vmov	r7, s4
	eor	r8, r8, r3
	vmov	r10, s3
	str	r9, [ip, #16]
	eor	r9, r9, fp
	str	r9, [ip, #144]
	eor	r9, r0, r7
	eor	r9, r9, r10
	eor	r9, r9, lr
	vmov	lr, s9
	eor	r9, r9, fp
	eor	r9, r9, r4
	ldr	fp, [ip, #36]
	eor	r9, r9, r1
	eor	r9, r9, fp
	str	r9, [ip, #36]
	eor	r9, r9, r0
	str	r9, [ip, #164]
	vmov	r9, s6
	eor	fp, r7, r9
	eor	lr, lr, fp
	eor	r8, r8, fp
	vmov	s9, lr
	ldr	fp, [ip, #28]
	eor	r8, r8, fp
	eor	fp, r10, r2
	eor	fp, fp, lr
	str	r8, [ip, #28]
	eor	r8, r8, r5
	ldr	lr, [ip, #0]
	str	r8, [ip, #156]
	vmov	r2, s2
	ldr	r8, [ip, #128]
	eor	fp, fp, lr
	str	fp, [ip, #0]
	eor	fp, fp, r8
	str	fp, [ip, #128]
	eor	r10, r8, r3
	eor	r10, r10, r1
	vmov	r1, s1
	eor	r3, r1, r3
	eor	r0, r0, r3
	vmov	fp, s13
	ldr	r3, [ip, #24]
	eor	lr, r9, fp
	eor	fp, r2, fp
	eor	fp, fp, r0
	eor	fp, fp, r3
	str	fp, [ip, #24]
	eor	fp, fp, r4
	str	fp, [ip, #152]
	ldr	fp, [ip, #20]
	vmov	r3, s0
	eor	r4, r7, r3
	eor	r5, r5, r4
	eor	r5, r5, fp
	str	r5, [ip, #20]
	eor	r5, r5, r2
	eor	r2, r2, r4
	str	r5, [ip, #148]
	eor	r6, r6, r2
	eor	r10, r10, r6
	ldr	r5, [ip, #32]
	eor	r10, r10, lr
	eor	r10, r10, r5
	str	r10, [ip, #32]
	vmov	r5, s3
	eor	r6, r5, r6
	eor	r10, r10, r9
	vmov	r9, s12
	str	r10, [ip, #160]
	ldr	r10, [ip, #52]
	eor	r6, r6, r9
	eor	r6, r6, r10
	str	r6, [ip, #52]
	eor	r6, r6, r3
	str	r6, [ip, #180]
	ldr	r6, [ip, #44]
	eor	r3, r8, r2
	eor	r8, r8, r5
	eor	r3, r3, r0
	vmov	r0, s11
	eor	r2, r2, r0
	eor	r2, r2, lr
	eor	r2, r2, r6
	ldr	r6, [ip, #172]
	str	r2, [ip, #44]
	eor	r2, r2, r6
	str	r2, [ip, #172]
	ldr	r2, [ip, #40]
	vmov	r6, s9
	eor	r3, r3, r2
	str	r3, [ip, #40]
	eor	r3, r3, r7
	str	r3, [ip, #168]
	vmov	r2, s8
	eor	r3, r2, r8
	eor	r3, r3, r6
	eor	r8, r4, r8
	ldr	r6, [ip, #12]
	eor	r3, r3, r6
	vmov	r6, s10
	str	r3, [ip, #12]
	eor	r3, r3, r6
	eor	r6, r6, r4
	eor	r6, r6, r2
	vmov	r2, s5
	eor	r2, r2, r8
	str	r3, [ip, #140]
	eor	r8, r8, r0
	ldr	r0, [ip, #56]
	eor	r8, r8, r9
	eor	r2, r2, r0
	str	r2, [ip, #56]
	ldr	r0, [ip, #8]
	eor	r2, r2, r1
	str	r2, [ip, #184]
	eor	r8, r8, r0
	str	r8, [ip, #8]
	eor	r8, r8, r5
	ldr	r0, [ip, #4]
	str	r8, [ip, #136]
	eor	r6, r6, r0
	vmov	r0, s7
	str	r6, [ip, #4]
	eor	r6, r6, r0
	str	r6, [ip, #132]
	add	ip, ip, #64
	ldr	r0, [ip, #164]
	ldr	r1, [ip, #168]
	ldr	r2, [ip, #172]
	ldr	r3, [ip, #176]
	ldr	r4, [ip, #180]
	ldr	r5, [ip, #184]
	ldr	r6, [ip, #188]
	eor	r10, r2, r1
	ldr	r7, [ip, #140]
	ldr	r8, [ip, #144]
	vmov	s0, r0
	ldr	r0, [ip, #148]
	ldr	r9, [ip, #152]
	vmov	s1, r6
	ldr	r6, [ip, #156]
	vmov	s3, r0
	vmov	s2, r6
	ldr	r6, [ip, #160]
	ldr	lr, [ip, #16]
	ldr	fp, [ip, #48]
	vmov	s4, r7
	eor	r0, r3, r7
	eor	r7, r3, r6
	vmov	s5, r6
	eor	r6, r1, r4
	vmov	s7, r7
	ldr	r7, [ip, #136]
	eor	r4, r5, r2
	vmov	s6, r1
	ldr	r1, [ip, #132]
	vmov	s11, r5
	vmov	s8, r1
	eor	r1, r8, r4
	eor	r1, r1, r0
	eor	r1, r1, fp
	str	r1, [ip, #48]
	eor	r1, r1, r3
	eor	r3, r3, r9
	str	r1, [ip, #176]
	eor	r3, r3, r10
	eor	r3, r3, lr
	str	r3, [ip, #16]
	eor	r3, r3, r8
	vmov	fp, s1
	eor	lr, r5, fp
	vmov	s12, r10
	vmov	r1, s3
	str	r3, [ip, #144]
	eor	r3, r9, r1
	eor	r3, r3, r6
	eor	r3, r3, r4
	vmov	s9, r3
	vmov	s10, lr
	vmov	r3, s2
	eor	lr, fp, r3
	eor	r5, fp, r6
	eor	lr, lr, r4
	ldr	r10, [ip, #20]
	eor	r6, r3, r6
	eor	r6, r6, r10
	str	r6, [ip, #20]
	eor	r6, r6, r1
	str	r6, [ip, #148]
	eor	r6, r7, r2
	eor	r6, r6, r1
	vmov	s3, r6
	vmov	r10, s8
	vmov	s13, r7
	vmov	r6, s0
	eor	r7, r10, r6
	eor	r0, r7, r0
	eor	r1, r3, r1
	eor	lr, lr, r0
	ldr	r10, [ip, #60]
	vmov	s14, r4
	eor	lr, lr, r10
	str	lr, [ip, #60]
	eor	r10, r8, r5
	eor	lr, lr, fp
	str	lr, [ip, #188]
	vmov	lr, s7
	eor	r10, r10, lr
	eor	r10, r10, r7
	eor	r10, r10, r1
	ldr	r7, [ip, #44]
	eor	r8, r9, r8
	eor	r1, r4, r1
	eor	r10, r10, r7
	eor	r1, r8, r1
	str	r10, [ip, #44]
	eor	r10, r10, r2
	str	r10, [ip, #172]
	eor	r7, r6, r1
	ldr	r10, [ip, #24]
	eor	r2, r2, r0
	eor	r7, r7, r10
	str	r7, [ip, #24]
	eor	r7, r7, r9
	str	r7, [ip, #152]
	vmov	r10, s5
	eor	r4, r6, r10
	eor	r4, r4, fp
	vmov	fp, s12
	eor	r4, r4, r8
	eor	r4, r4, fp
	ldr	fp, [ip, #28]
	eor	r9, r9, lr
	eor	r4, r4, fp
	ldr	r7, [ip, #128]
	str	r4, [ip, #28]
	eor	r4, r4, r3
	vmov	r3, s11
	eor	r8, r3, r8
	eor	r8, r8, r0
	str	r4, [ip, #156]
	vmov	r0, s4
	eor	fp, r7, r5
	eor	r4, r0, lr
	eor	r4, r4, fp
	eor	r4, r4, r1
	vmov	r1, s13
	eor	fp, r1, fp
	eor	r2, r2, fp
	eor	r9, r9, fp
	ldr	fp, [ip, #56]
	eor	r5, r0, r5
	eor	r9, r9, fp
	str	r9, [ip, #56]
	eor	r9, r9, r3
	ldr	fp, [ip, #8]
	str	r9, [ip, #184]
	ldr	r3, [ip, #32]
	eor	r2, r2, fp
	eor	r4, r4, r3
	str	r4, [ip, #32]
	str	r2, [ip, #8]
	eor	r2, r2, r1
	str	r2, [ip, #136]
	vmov	r2, s3
	eor	r2, r2, r5
	ldr	r3, [ip, #52]
	eor	r4, r4, r10
	eor	r2, r2, r3
	vmov	r3, s6
	eor	r1, r1, r3
	str	r4, [ip, #160]
	ldr	r9, [ip, #4]
	eor	r5, r6, r5
	eor	r5, r5, r9
	eor	lr, lr, r1
	eor	r8, r8, r1
	str	r2, [ip, #52]
	ldr	r4, [ip, #180]
	str	r5, [ip, #4]
	eor	r2, r2, r4
	vmov	r1, s8
	eor	r5, r5, r1
	vmov	r1, s10
	str	r5, [ip, #132]
	vmov	r5, s14
	str	r2, [ip, #180]
	eor	r1, r1, lr
	eor	r5, r5, lr
	ldr	r9, [ip, #0]
	vmov	r2, s9
	eor	r5, r5, r9
	ldr	r9, [ip, #36]
	ldr	r4, [ip, #40]
	eor	r8, r8, r9
	str	r5, [ip, #0]
	eor	r5, r5, r7
	eor	r7, r7, r6
	str	r8, [ip, #36]
	eor	r8, r8, r6
	eor	r2, r2, r7
	eor	r2, r2, r4
	str	r2, [ip, #40]
	eor	r2, r2, r3
	str	r2, [ip, #168]
	str	r8, [ip, #164]
	str	r5, [ip, #128]
	eor	r1, r1, r7
	ldr	r2, [ip, #12]
	eor	r1, r1, r2
	str	r1, [ip, #12]
	eor	r1, r1, r0
	str	r1, [ip, #140]
	add	ip, ip, #192
	ldr	lr, [ip, #188]
	ldr	r4, [ip, #156]
	ldr	r5, [ip, #160]
	ldr	r6, [ip, #164]
	ldr	r7, [ip, #168]
	ldr	r8, [ip, #172]
	ldr	r9, [ip, #176]
	ldr	r10, [ip, #180]
	ldr	fp, [ip, #184]
	ldr	r0, [ip, #140]
	ldr	r1, [ip, #144]
	ldr	r2, [ip, #148]
	ldr	r3, [ip, #152]
	vmov	s13, r6
	vmov	s4, fp
	vmov	s1, r0
	vmov	s11, r10
	vmov	s7, r4
	vmov	s2, lr
	vmov	s3, r7
	eor	r0, r7, r2
	vmov	s0, r9
	eor	r7, r1, r4
	eor	r9, fp, r1
	eor	r1, fp, r6
	ldr	lr, [ip, #24]
	ldr	fp, [ip, #136]
	eor	r1, r1, r0
	vmov	s5, fp
	vmov	s8, r9
	ldr	fp, [ip, #132]
	vmov	s6, r1
	eor	r1, r2, r4
	eor	r4, r3, r9
	eor	r9, r8, r6
	eor	r9, r9, r2
	eor	r9, r9, r4
	eor	r9, r9, lr
	eor	lr, r10, r5
	str	r9, [ip, #24]
	eor	r9, r9, r3
	str	r9, [ip, #152]
	ldr	r9, [ip, #128]
	eor	lr, lr, r2
	vmov	s9, lr
	eor	lr, r10, r9
	vmov	s10, r9
	eor	r9, r10, r0
	ldr	r10, [ip, #20]
	eor	r9, r9, r7
	eor	r9, r9, r10
	str	r9, [ip, #20]
	vmov	r10, s3
	eor	r9, r9, r2
	str	r9, [ip, #148]
	vmov	r2, s2
	eor	r9, r6, r2
	eor	r7, r9, r7
	vmov	s12, r9
	eor	r2, r10, r5
	eor	r1, r1, r2
	eor	r1, r1, r9
	vmov	r9, s1
	eor	r6, fp, r9
	eor	r6, r6, r4
	vmov	s14, r6
	eor	r4, r8, r2
	ldr	r6, [ip, #28]
	eor	r4, r4, r7
	eor	r4, r4, r6
	str	r4, [ip, #28]
	vmov	r6, s7
	eor	r4, r4, r6
	str	r4, [ip, #156]
	eor	r4, r3, lr
	ldr	r6, [ip, #40]
	eor	lr, r10, lr
	eor	r1, r1, r4
	vmov	s15, lr
	vmov	lr, s6
	eor	lr, lr, r4
	eor	lr, lr, r6
	str	lr, [ip, #40]
	vmov	r6, s0
	eor	lr, lr, r10
	str	lr, [ip, #168]
	ldr	lr, [ip, #16]
	eor	r10, r6, r8
	eor	r3, r3, r10
	eor	r3, r3, r0
	eor	r3, r3, lr
	ldr	lr, [ip, #144]
	str	r3, [ip, #16]
	eor	r3, r3, lr
	str	r3, [ip, #144]
	eor	r3, r9, r10
	vmov	lr, s9
	eor	r10, fp, r10
	eor	lr, lr, r10
	eor	lr, lr, r7
	ldr	r7, [ip, #44]
	eor	lr, lr, r7
	str	lr, [ip, #44]
	vmov	r7, s8
	eor	lr, lr, r8
	ldr	r8, [ip, #32]
	str	lr, [ip, #172]
	eor	r7, r7, r3
	ldr	lr, [ip, #0]
	eor	r1, r1, r7
	eor	r1, r1, r8
	str	r1, [ip, #32]
	eor	r1, r1, r5
	str	r1, [ip, #160]
	ldr	r5, [ip, #48]
	vmov	r1, s11
	eor	r7, r1, r7
	eor	r7, r7, r5
	str	r7, [ip, #48]
	eor	r7, r7, r6
	eor	r6, r6, r2
	vmov	r5, s4
	str	r7, [ip, #176]
	eor	r2, r5, r2
	vmov	r7, s5
	eor	r8, r7, r10
	eor	r2, r2, r8
	eor	r2, r2, lr
	vmov	lr, s10
	str	r2, [ip, #0]
	eor	r2, r2, lr
	eor	lr, r5, lr
	str	r2, [ip, #128]
	vmov	r2, s14
	eor	lr, lr, r6
	eor	r6, r7, r6
	eor	r4, r4, r6
	eor	r2, r2, r6
	ldr	r6, [ip, #36]
	eor	r2, r2, r6
	ldr	r6, [ip, #56]
	str	r2, [ip, #36]
	eor	r4, r4, r6
	str	r4, [ip, #56]
	eor	r4, r4, r5
	str	r4, [ip, #184]
	vmov	r4, s13
	eor	r2, r2, r4
	str	r2, [ip, #164]
	vmov	r2, s7
	eor	r4, r4, r9
	eor	r4, r4, r2
	eor	r4, r4, r10
	ldr	r2, [ip, #60]
	eor	r4, r4, r2
	str	r4, [ip, #60]
	vmov	r2, s2
	eor	r4, r4, r2
	eor	r2, r7, r2
	eor	r2, r2, r0
	ldr	r0, [ip, #52]
	eor	r2, r2, r3
	eor	r2, r2, r0
	str	r2, [ip, #52]
	str	r4, [ip, #188]
	vmov	r0, s12
	eor	r2, r2, r1
	str	r2, [ip, #180]
	vmov	r1, s15
	eor	r2, r0, r1
	eor	r0, r9, r0
	eor	r2, r2, r8
	eor	lr, lr, r0
	eor	r0, fp, r0
	eor	r0, r0, r1
	ldr	r1, [ip, #8]
	eor	r2, r2, r1
	str	r2, [ip, #8]
	ldr	r1, [ip, #12]
	eor	r2, r2, r7
	str	r2, [ip, #136]
	eor	lr, lr, r1
	ldr	r1, [ip, #4]
	str	lr, [ip, #12]
	eor	r0, r0, r1
	eor	lr, lr, r9
	str	lr, [ip, #140]
	str	r0, [ip, #4]
	eor	r0, r0, fp
	str	r0, [ip, #132]
	add	ip, ip, #64
	ldr	r0, [ip, #128]
	ldr	r1, [ip, #132]
	ldr	r2, [ip, #136]
	ldr	r3, [ip, #140]
	ldr	r4, [ip, #144]
	ldr	r5, [ip, #148]
	ldr	r6, [ip, #152]
	ldr	r7, [ip, #156]
	ldr	r8, [ip, #160]
	ldr	r9, [ip, #164]
	ldr	r10, [ip, #168]
	ldr	fp, [ip, #172]
	ldr	lr, [ip, #176]
	vmov	s0, r8
	vmov	s1, lr
	ldr	lr, [ip, #184]
	vmov	s2, r1
	ldr	r1, [ip, #188]
	vmov	s3, fp
	ldr	r8, [ip, #180]
	eor	fp, lr, r9
	vmov	s4, r9
	eor	r9, r10, r2
	eor	r9, r9, r1
	eor	r9, r9, r3
	vmov	s5, r2
	eor	r9, r9, r5
	vmov	s6, r1
	ldr	r2, [ip, #20]
	vmov	s7, r9
	eor	r1, r8, r10
	eor	r9, r0, r1
	vmov	s8, r0
	eor	r0, r8, r5
	vmov	s9, r0
	eor	r0, lr, r10
	vmov	s10, lr
	eor	lr, r4, r7
	eor	r1, r5, r1
	eor	r1, r1, lr
	eor	r1, r1, r2
	str	r1, [ip, #20]
	eor	r1, r1, r5
	eor	r5, r6, r5
	str	r1, [ip, #148]
	vmov	r1, s3
	vmov	s11, lr
	eor	fp, r5, fp
	eor	r2, r1, r4
	eor	r2, r2, fp
	ldr	lr, [ip, #24]
	eor	fp, r9, fp
	eor	r2, r2, lr
	str	r2, [ip, #24]
	eor	r2, r2, r6
	str	r2, [ip, #152]
	ldr	r2, [ip, #40]
	vmov	lr, s4
	eor	fp, fp, r2
	str	fp, [ip, #40]
	eor	fp, fp, r10
	vmov	r2, s2
	str	fp, [ip, #168]
	eor	fp, r2, r4
	vmov	s12, fp
	eor	fp, lr, r3
	eor	fp, fp, r7
	vmov	s13, r6
	vmov	r7, s1
	eor	r6, r7, r1
	vmov	r1, s7
	eor	r5, r6, r5
	vmov	s7, r5
	ldr	r5, [ip, #52]
	eor	r1, r1, r6
	eor	r1, r1, r5
	str	r1, [ip, #52]
	eor	r1, r1, r8
	eor	r8, r8, r4
	str	r1, [ip, #180]
	eor	r8, r8, r6
	eor	r6, r2, r6
	vmov	r4, s10
	eor	r2, r4, r3
	eor	fp, fp, r6
	ldr	r1, [ip, #60]
	eor	r0, r0, r6
	eor	fp, fp, r1
	vmov	r1, s9
	eor	r1, r1, r6
	str	fp, [ip, #60]
	vmov	r5, s6
	eor	fp, fp, r5
	eor	r5, lr, r5
	str	fp, [ip, #188]
	vmov	fp, s5
	eor	r6, fp, r6
	ldr	lr, [ip, #48]
	eor	r8, r8, r2
	eor	r8, r8, lr
	str	r8, [ip, #48]
	eor	r8, r8, r7
	str	r8, [ip, #176]
	eor	r8, r10, r2
	eor	r8, r7, r8
	eor	r7, r7, r9
	eor	r2, r9, r2
	eor	r9, r5, r9
	eor	r6, r6, r9
	ldr	lr, [ip, #8]
	eor	r6, r6, lr
	str	r6, [ip, #8]
	eor	r6, r6, fp
	str	r6, [ip, #136]
	vmov	r6, s0
	eor	fp, r6, fp
	vmov	lr, s13
	eor	lr, lr, fp
	eor	r0, r0, fp
	ldr	fp, [ip, #0]
	eor	r5, r6, r5
	eor	r0, r0, fp
	vmov	fp, s12
	eor	fp, fp, lr
	eor	r7, r7, lr
	ldr	lr, [ip, #56]
	str	r0, [ip, #0]
	eor	r7, r7, lr
	str	r7, [ip, #56]
	eor	r7, r7, r4
	str	r7, [ip, #184]
	vmov	r7, s8
	vmov	r4, s11
	eor	r4, r5, r4
	eor	r5, r7, r5
	eor	r0, r0, r7
	str	r0, [ip, #128]
	eor	r2, r2, r4
	eor	fp, fp, r8
	eor	r5, r5, r8
	ldr	r0, [ip, #12]
	eor	r1, r1, r4
	eor	r5, r5, r0
	str	r5, [ip, #12]
	ldr	r0, [ip, #36]
	eor	r5, r5, r3
	eor	fp, fp, r0
	ldr	r0, [ip, #44]
	str	r5, [ip, #140]
	eor	r1, r1, r0
	vmov	r0, s7
	str	fp, [ip, #36]
	vmov	r5, s4
	eor	fp, fp, r5
	vmov	r5, s2
	eor	r3, r5, r3
	eor	r2, r2, r0
	str	r1, [ip, #44]
	vmov	r7, s3
	eor	r1, r1, r7
	eor	r7, r7, r10
	str	r1, [ip, #172]
	ldr	r1, [ip, #32]
	eor	r10, r10, r0
	eor	r2, r2, r1
	str	r2, [ip, #32]
	eor	r2, r2, r6
	str	fp, [ip, #164]
	eor	r3, r3, r9
	ldr	r1, [ip, #4]
	eor	r7, r7, r4
	eor	r3, r3, r1
	str	r3, [ip, #4]
	eor	r3, r3, r5
	ldr	r0, [ip, #28]
	str	r3, [ip, #132]
	eor	r7, r7, r0
	ldr	r0, [ip, #16]
	str	r7, [ip, #28]
	eor	r10, r10, r0
	str	r10, [ip, #16]
	ldr	r0, [ip, #144]
	str	r2, [ip, #160]
	eor	r10, r10, r0
	ldr	r0, [ip, #156]
	str	r10, [ip, #144]
	eor	r7, r7, r0
	str	r7, [ip, #156]
	add	ip, ip, #192
	ldr	r0, [ip, #160]
	ldr	r1, [ip, #164]
	ldr	r2, [ip, #168]
	ldr	r3, [ip, #172]
	ldr	r4, [ip, #176]
	ldr	r5, [ip, #180]
	ldr	r6, [ip, #184]
	ldr	r7, [ip, #188]
	ldr	r8, [ip, #156]
	vmov	s1, r1
	vmov	s4, r4
	ldr	r4, [ip, #136]
	ldr	r10, [ip, #140]
	vmov	s6, r0
	eor	r0, r4, r7
	ldr	lr, [ip, #20]
	eor	r9, r6, r3
	vmov	s0, r6
	vmov	s5, r3
	ldr	r3, [ip, #144]
	ldr	r6, [ip, #148]
	ldr	fp, [ip, #152]
	eor	r1, r8, r2
	vmov	s2, r8
	ldr	r8, [ip, #128]
	vmov	s9, r2
	vmov	s3, r8
	ldr	r8, [ip, #132]
	vmov	s7, r0
	eor	r0, r8, r2
	vmov	s8, r0
	eor	r0, r8, r3
	eor	r2, fp, r5
	eor	r2, r2, r1
	eor	r2, r2, r0
	eor	r2, r2, lr
	str	r2, [ip, #20]
	eor	r2, r2, r6
	str	r2, [ip, #148]
	eor	r2, r8, r1
	eor	r1, r6, r1
	vmov	s11, r1
	vmov	lr, s6
	vmov	s10, r0
	eor	r2, r2, r9
	eor	r0, lr, r10
	vmov	r1, s5
	eor	r0, r0, r1
	eor	r0, r0, r7
	eor	r0, r0, r5
	eor	r0, r0, r3
	ldr	r1, [ip, #48]
	vmov	s12, r8
	eor	r0, r0, r1
	vmov	r1, s4
	str	r0, [ip, #48]
	eor	r0, r0, r1
	str	r0, [ip, #176]
	vmov	r0, s2
	eor	r8, r0, r4
	vmov	s13, r4
	vmov	r4, s1
	eor	r8, r8, r4
	eor	r8, r8, r3
	eor	r8, r8, r9
	ldr	r0, [ip, #24]
	vmov	s14, r3
	eor	r8, r8, r0
	str	r8, [ip, #24]
	eor	r8, r8, fp
	str	r8, [ip, #152]
	vmov	r0, s9
	eor	r8, r0, r6
	eor	r9, r9, r8
	vmov	r8, s3
	eor	r6, r8, r6
	eor	r6, r6, r3
	eor	r3, lr, fp
	eor	r0, r10, r4
	eor	r4, r1, r3
	eor	r1, r5, r0
	eor	r0, r7, r0
	eor	r0, r0, r3
	eor	r3, r10, r4
	eor	fp, r8, fp
	eor	r6, r6, r4
	eor	r2, r2, r3
	ldr	r10, [ip, #0]
	eor	r2, r2, r10
	str	r2, [ip, #0]
	vmov	r10, s0
	eor	r2, r2, r8
	str	r2, [ip, #128]
	vmov	r2, s7
	eor	r4, r10, r4
	vmov	s7, r3
	eor	r4, r2, r4
	vmov	r3, s2
	eor	r2, r2, r1
	eor	r1, r3, r1
	vmov	r3, s8
	eor	r3, r3, r2
	vmov	s8, r0
	eor	r6, r6, r1
	ldr	r0, [ip, #32]
	eor	r3, r3, fp
	eor	r6, r6, r0
	str	r6, [ip, #32]
	eor	r6, r6, lr
	ldr	r0, [ip, #4]
	str	r6, [ip, #160]
	eor	r3, r3, r0
	vmov	r0, s12
	str	r3, [ip, #4]
	eor	r3, r3, r0
	str	r3, [ip, #132]
	eor	r0, r10, r0
	eor	r0, r0, r1
	ldr	r1, [ip, #60]
	ldr	r3, [ip, #52]
	eor	r0, r0, r1
	str	r0, [ip, #60]
	eor	r0, r0, r7
	eor	r7, r7, r9
	str	r0, [ip, #188]
	ldr	r0, [ip, #40]
	eor	r7, r7, fp
	eor	r7, r7, r0
	vmov	r0, s9
	str	r7, [ip, #40]
	eor	r7, r7, r0
	str	r7, [ip, #168]
	ldr	r1, [ip, #56]
	eor	r0, r8, r4
	eor	r0, r0, r1
	vmov	r1, s4
	str	r0, [ip, #56]
	eor	r8, r8, r1
	eor	r1, r1, r2
	eor	r1, r1, r9
	eor	r0, r0, r10
	str	r0, [ip, #184]
	eor	r1, r1, r3
	str	r1, [ip, #52]
	eor	r1, r1, r5
	str	r1, [ip, #180]
	vmov	r1, s10
	vmov	r0, s11
	eor	r3, r0, r1
	vmov	r5, s5
	eor	r0, r5, r0
	eor	r8, r0, r8
	vmov	r7, s13
	vmov	r6, s1
	eor	r10, r10, r3
	eor	r3, r6, r3
	eor	r3, r3, r4
	vmov	r4, s8
	eor	r4, r4, r0
	ldr	r0, [ip, #44]
	eor	r2, r2, r8
	eor	r10, r10, r0
	str	r10, [ip, #44]
	ldr	r0, [ip, #8]
	eor	r10, r10, r5
	eor	r2, r2, r0
	str	r2, [ip, #8]
	vmov	r0, s14
	eor	r2, r2, r7
	eor	r8, r0, r8
	eor	r1, r7, r1
	vmov	r9, s7
	eor	r1, r1, r9
	ldr	r9, [ip, #16]
	str	r10, [ip, #172]
	eor	r8, r8, r9
	ldr	r9, [ip, #28]
	str	r8, [ip, #16]
	eor	r8, r8, r0
	eor	r4, r4, r9
	ldr	r0, [ip, #36]
	str	r4, [ip, #28]
	eor	r1, r1, r0
	str	r1, [ip, #36]
	eor	r1, r1, r6
	ldr	r0, [ip, #12]
	str	r8, [ip, #144]
	eor	r3, r3, r0
	vmov	r0, s2
	eor	r4, r4, r0
	str	r2, [ip, #136]
	str	r1, [ip, #164]
	str	r3, [ip, #12]
	ldr	r0, [ip, #140]
	str	r4, [ip, #156]
	eor	r3, r3, r0
	str	r3, [ip, #140]
	add	ip, ip, #64
	ldr	fp, [ip, #172]
	ldr	r9, [ip, #176]
	ldr	r4, [ip, #180]
	ldr	r3, [ip, #184]
	ldr	r5, [ip, #188]
	ldr	r7, [ip, #148]
	ldr	r1, [ip, #152]
	ldr	r0, [ip, #156]
	ldr	r2, [ip, #160]
	ldr	r6, [ip, #164]
	ldr	lr, [ip, #168]
	vmov	s0, r1
	eor	r1, r0, r3
	vmov	s1, r1
	eor	r1, fp, r6
	vmov	s2, r1
	eor	r1, lr, r7
	vmov	s3, r7
	vmov	s6, r0
	ldr	r8, [ip, #48]
	ldr	r10, [ip, #144]
	eor	r7, fp, r5
	vmov	s4, r5
	eor	r5, r1, r7
	vmov	s5, r1
	vmov	s7, fp
	ldr	r1, [ip, #128]
	ldr	r0, [ip, #132]
	ldr	fp, [ip, #136]
	vmov	s8, r5
	vmov	s9, r1
	ldr	r5, [ip, #140]
	vmov	s10, fp
	eor	r1, r3, fp
	eor	fp, r2, r5
	eor	fp, fp, r4
	eor	fp, fp, r10
	eor	fp, fp, r7
	eor	fp, fp, r8
	str	fp, [ip, #48]
	eor	fp, fp, r9
	eor	r7, r5, r6
	vmov	s12, r5
	str	fp, [ip, #176]
	vmov	s13, r6
	eor	r8, r0, lr
	vmov	fp, s9
	vmov	s11, r7
	eor	r7, r3, fp
	vmov	s14, r3
	vmov	r5, s0
	eor	r7, r7, r5
	vmov	r6, s8
	eor	r7, r7, r6
	ldr	r3, [ip, #40]
	eor	r7, r7, r3
	str	r7, [ip, #40]
	eor	r7, r7, lr
	str	r7, [ip, #168]
	eor	r3, r5, r8
	vmov	r7, s7
	eor	lr, fp, r9
	eor	fp, r9, r6
	vmov	s15, fp
	vmov	fp, s6
	eor	r6, fp, r10
	vmov	fp, s2
	eor	fp, fp, r6
	eor	r8, r7, r8
	eor	lr, lr, r7
	vmov	s2, r1
	eor	fp, fp, r1
	ldr	r1, [ip, #24]
	vmov	s0, r3
	eor	fp, fp, r1
	str	fp, [ip, #24]
	eor	fp, fp, r5
	eor	r5, r2, r5
	str	fp, [ip, #152]
	vmov	r1, s5
	eor	r1, r1, r6
	eor	lr, lr, r1
	ldr	fp, [ip, #16]
	eor	r9, r9, r5
	eor	lr, lr, fp
	str	lr, [ip, #16]
	eor	lr, lr, r10
	str	lr, [ip, #144]
	vmov	fp, s3
	eor	lr, fp, r6
	eor	r6, r4, r6
	eor	lr, lr, r9
	eor	r6, r6, r3
	ldr	r3, [ip, #20]
	vmov	s3, lr
	eor	r6, r6, r3
	str	r6, [ip, #20]
	eor	r6, r6, fp
	eor	r1, r0, r1
	vmov	fp, s13
	vmov	r3, s14
	str	r6, [ip, #148]
	eor	r6, r3, r1
	ldr	r2, [ip, #44]
	eor	r1, fp, r1
	eor	r6, r6, r2
	str	r6, [ip, #44]
	eor	r6, r6, r7
	vmov	r2, s12
	str	r6, [ip, #172]
	eor	r6, r2, r9
	vmov	r7, s1
	eor	r8, r8, r6
	eor	r8, r8, r7
	ldr	r7, [ip, #0]
	vmov	lr, s4
	eor	r8, r8, r7
	vmov	r7, s9
	str	r8, [ip, #0]
	eor	r8, r8, r7
	str	r8, [ip, #128]
	vmov	r8, s2
	eor	r9, r9, r8
	eor	r9, lr, r9
	eor	r1, r1, r9
	ldr	lr, [ip, #12]
	eor	r9, r7, r9
	eor	r1, r1, lr
	str	r1, [ip, #12]
	eor	r1, r1, r2
	str	r1, [ip, #140]
	ldr	r1, [ip, #56]
	eor	r9, r9, r1
	str	r9, [ip, #56]
	eor	r9, r9, r3
	vmov	r1, s10
	str	r9, [ip, #184]
	eor	r2, r0, r1
	eor	r2, r2, r10
	eor	r2, r2, r6
	ldr	r3, [ip, #36]
	vmov	r6, s6
	eor	r2, r2, r3
	str	r2, [ip, #36]
	eor	r2, r2, fp
	str	r2, [ip, #164]
	vmov	r2, s11
	eor	r3, r4, r2
	eor	r2, r6, r2
	eor	r2, r2, r5
	vmov	r5, s8
	eor	r2, r2, r5
	ldr	r5, [ip, #28]
	eor	r8, r3, r8
	eor	r2, r2, r5
	str	r2, [ip, #28]
	eor	r2, r2, r6
	str	r2, [ip, #156]
	eor	r7, r7, r3
	vmov	r2, s3
	vmov	r5, s15
	eor	r2, r2, r7
	eor	r7, r1, r7
	eor	r6, r6, r7
	eor	r3, r0, r3
	vmov	r9, s1
	eor	r3, r3, r9
	ldr	r9, [ip, #32]
	eor	r8, r8, r5
	eor	r2, r2, r9
	ldr	r9, [ip, #52]
	eor	r6, r6, r5
	eor	r8, r8, r9
	ldr	r9, [ip, #60]
	str	r8, [ip, #52]
	eor	r3, r3, r9
	eor	r8, r8, r4
	str	r2, [ip, #32]
	ldr	r9, [ip, #160]
	str	r3, [ip, #60]
	eor	r2, r2, r9
	str	r2, [ip, #160]
	vmov	r2, s4
	eor	r3, r3, r2
	vmov	r5, s0
	eor	r7, r2, r7
	eor	r7, r7, r5
	ldr	r5, [ip, #8]
	str	r8, [ip, #180]
	eor	r6, r6, r5
	str	r6, [ip, #8]
	ldr	r5, [ip, #4]
	eor	r6, r6, r1
	eor	r7, r7, r5
	str	r7, [ip, #4]
	eor	r7, r7, r0
	str	r7, [ip, #132]
	str	r3, [ip, #188]
	str	r6, [ip, #136]
	add	ip, ip, #192
	ldr	r1, [ip, #132]
	ldr	r2, [ip, #136]
	ldr	r3, [ip, #140]
	ldr	r4, [ip, #144]
	ldr	r5, [ip, #148]
	ldr	r6, [ip, #152]
	ldr	r7, [ip, #156]
	ldr	r8, [ip, #160]
	ldr	r9, [ip, #164]
	ldr	r10, [ip, #168]
	ldr	fp, [ip, #172]
	ldr	lr, [ip, #176]
	vmov	s0, r1
	ldr	r1, [ip, #180]
	vmov	s2, r5
	vmov	s1, r1
	ldr	r5, [ip, #188]
	ldr	r0, [ip, #128]
	vmov	s3, fp
	ldr	r1, [ip, #184]
	vmov	s4, r7
	eor	fp, r7, r0
	eor	r7, r2, r9
	vmov	s6, r7
	vmov	s5, r9
	eor	r9, r1, r0
	eor	r9, r9, r5
	eor	r9, r9, r6
	vmov	s7, r9
	eor	r9, lr, r6
	vmov	s8, r6
	vmov	s9, r9
	eor	r6, r8, r9
	vmov	s10, r8
	eor	r8, r1, r6
	eor	r6, r3, r6
	vmov	s11, r3
	ldr	r7, [ip, #16]
	eor	r9, r10, r4
	vmov	r3, s3
	vmov	s12, r6
	eor	r6, r3, fp
	eor	r6, lr, r6
	eor	r9, r9, r6
	eor	r9, r9, r7
	str	r9, [ip, #16]
	eor	r7, r0, r2
	eor	r9, r9, r4
	str	r9, [ip, #144]
	eor	r7, r7, r8
	ldr	r9, [ip, #56]
	vmov	s13, r8
	eor	r7, r7, r9
	str	r7, [ip, #56]
	eor	r7, r7, r1
	str	r7, [ip, #184]
	vmov	r7, s6
	eor	r9, r5, r7
	vmov	r8, s2
	vmov	s14, r5
	eor	r1, r1, r3
	vmov	r5, s7
	eor	lr, r10, r8
	eor	r5, r5, lr
	ldr	r7, [ip, #40]
	eor	r5, r5, r7
	str	r5, [ip, #40]
	eor	r5, r5, r10
	str	r5, [ip, #168]
	vmov	r5, s4
	eor	r7, r5, r10
	vmov	r5, s8
	eor	r10, r10, r5
	eor	r10, r10, r2
	vmov	s7, r10
	eor	r7, r7, r1
	vmov	r10, s12
	ldr	r5, [ip, #0]
	eor	r7, r7, r10
	eor	r7, r7, r5
	str	r7, [ip, #0]
	eor	r7, r7, r0
	vmov	r0, s1
	eor	r5, r0, lr
	eor	r9, r9, r5
	eor	r9, r9, r6
	ldr	r6, [ip, #8]
	str	r7, [ip, #128]
	eor	r9, r9, r6
	str	r9, [ip, #8]
	eor	r9, r9, r2
	str	r9, [ip, #136]
	vmov	r6, s10
	eor	r2, r2, r1
	eor	r1, r4, r1
	eor	r9, r0, r8
	eor	r9, r9, r4
	eor	r9, r9, fp
	eor	r9, r9, r10
	ldr	r10, [ip, #32]
	eor	r7, r6, r3
	eor	r9, r9, r10
	str	r9, [ip, #32]
	eor	r9, r9, r6
	vmov	r6, s6
	str	r9, [ip, #160]
	ldr	r10, [ip, #24]
	eor	r9, r6, r1
	eor	r9, r9, r10
	vmov	s10, r1
	vmov	r10, s8
	str	r9, [ip, #24]
	eor	r9, r9, r10
	str	r9, [ip, #152]
	vmov	r9, s0
	vmov	fp, s11
	eor	r3, r9, fp
	eor	r3, r3, r4
	vmov	r1, s9
	eor	r3, r3, r1
	ldr	r1, [ip, #36]
	eor	r3, r3, r6
	eor	r3, r3, r1
	str	r3, [ip, #36]
	vmov	r1, s5
	eor	r3, r3, r1
	str	r3, [ip, #164]
	vmov	r3, s14
	eor	r6, r3, fp
	eor	r1, r1, r6
	eor	lr, lr, r1
	eor	r6, r4, r6
	eor	r6, r6, r7
	ldr	r3, [ip, #48]
	vmov	fp, s7
	eor	r6, r6, r3
	eor	r1, r0, r1
	eor	r2, r2, lr
	eor	fp, fp, r1
	str	r6, [ip, #48]
	eor	r7, lr, r7
	ldr	r3, [ip, #28]
	eor	r7, r7, r3
	str	r7, [ip, #28]
	vmov	r3, s4
	eor	r7, r7, r3
	eor	r3, r3, r9
	str	r7, [ip, #156]
	ldr	r7, [ip, #4]
	eor	r10, r10, r3
	eor	fp, fp, r7
	str	fp, [ip, #4]
	ldr	r7, [ip, #176]
	eor	r10, r10, r5
	eor	r6, r6, r7
	eor	r4, r4, r3
	eor	fp, fp, r9
	eor	r1, r3, r1
	str	fp, [ip, #132]
	str	r6, [ip, #176]
	eor	r4, r4, lr
	vmov	r5, s13
	eor	r4, r4, r5
	eor	r3, r8, r3
	vmov	r5, s10
	eor	r3, r3, r5
	ldr	r5, [ip, #52]
	eor	r2, r2, r5
	str	r2, [ip, #52]
	eor	r2, r2, r0
	ldr	r0, [ip, #20]
	str	r2, [ip, #180]
	eor	r10, r10, r0
	ldr	r0, [ip, #44]
	str	r10, [ip, #20]
	eor	r3, r3, r0
	eor	r10, r10, r8
	str	r10, [ip, #148]
	vmov	r0, s3
	str	r3, [ip, #44]
	eor	r3, r3, r0
	ldr	r0, [ip, #60]
	str	r3, [ip, #172]
	eor	r1, r1, r0
	vmov	r0, s14
	str	r1, [ip, #60]
	eor	r1, r1, r0
	ldr	r0, [ip, #12]
	str	r1, [ip, #188]
	eor	r4, r4, r0
	vmov	r0, s11
	str	r4, [ip, #12]
	eor	r4, r4, r0
	str	r4, [ip, #140]
	add	ip, ip, #64
	ldr	r0, [ip, #148]
	ldr	r1, [ip, #152]
	ldr	r2, [ip, #156]
	ldr	r3, [ip, #160]
	ldr	r4, [ip, #164]
	ldr	r5, [ip, #168]
	ldr	r6, [ip, #172]
	ldr	r7, [ip, #176]
	ldr	r8, [ip, #180]
	ldr	r9, [ip, #184]
	ldr	r10, [ip, #188]
	ldr	fp, [ip, #136]
	ldr	lr, [ip, #140]
	vmov	s0, r10
	ldr	r10, [ip, #144]
	vmov	s1, r4
	eor	r4, r7, fp
	vmov	s3, r7
	vmov	s2, r4
	eor	r7, r0, r10
	vmov	s4, r7
	vmov	s5, r0
	eor	r0, r6, r10
	vmov	s6, r10
	vmov	s7, r6
	ldr	r4, [ip, #24]
	ldr	r7, [ip, #4]
	eor	r10, lr, fp
	eor	r6, r3, lr
	vmov	s8, r3
	eor	r3, r5, r1
	vmov	s10, r2
	vmov	s9, r8
	eor	r3, r3, r8
	eor	r8, r2, r0
	vmov	s11, fp
	eor	r2, r9, fp
	vmov	fp, s1
	eor	r2, r2, fp
	eor	r2, r2, r0
	eor	r2, r2, r4
	str	r2, [ip, #24]
	eor	r2, r2, r1
	str	r2, [ip, #152]
	vmov	r2, s0
	eor	r4, r2, fp
	eor	r3, r3, r4
	eor	r3, r3, r10
	eor	r3, r3, r7
	eor	r7, r2, r6
	eor	r7, r7, r0
	ldr	r0, [ip, #48]
	str	r3, [ip, #4]
	eor	r7, r7, r0
	vmov	r0, s3
	str	r7, [ip, #48]
	eor	r7, r7, r0
	str	r7, [ip, #176]
	vmov	s12, r3
	vmov	r7, s5
	eor	r3, r5, r7
	vmov	r7, s7
	eor	r2, r7, r5
	eor	r7, lr, r4
	vmov	lr, s4
	vmov	s4, r7
	eor	r4, r4, r3
	eor	r3, r1, r3
	eor	r1, r0, r1
	eor	lr, lr, r1
	ldr	r7, [ip, #128]
	eor	lr, lr, r6
	eor	r0, r7, r0
	eor	r0, r0, r5
	vmov	s3, r8
	eor	r0, r0, r8
	ldr	r8, [ip, #16]
	eor	r0, r0, r8
	str	r0, [ip, #16]
	vmov	r8, s6
	eor	r0, r0, r8
	str	r0, [ip, #144]
	eor	r0, r9, r1
	eor	r1, fp, r1
	eor	r1, r1, r10
	vmov	s13, r1
	eor	fp, r6, r0
	vmov	r1, s10
	eor	fp, r1, fp
	eor	r2, r2, fp
	vmov	s14, fp
	ldr	fp, [ip, #0]
	eor	r2, r2, fp
	str	r2, [ip, #0]
	eor	r2, r2, r7
	str	r2, [ip, #128]
	vmov	r2, s7
	eor	fp, r2, r4
	vmov	r2, s2
	eor	r6, r6, fp
	eor	r2, r2, fp
	eor	fp, r9, fp
	eor	fp, fp, r10
	ldr	r10, [ip, #52]
	eor	fp, fp, r10
	vmov	r10, s9
	str	fp, [ip, #52]
	eor	fp, fp, r10
	str	fp, [ip, #180]
	ldr	fp, [ip, #28]
	eor	r10, r1, r10
	eor	r6, r6, fp
	str	r6, [ip, #28]
	eor	r6, r6, r1
	str	r6, [ip, #156]
	vmov	r6, s0
	eor	r1, r9, r7
	eor	r1, r1, r6
	eor	r1, r1, r3
	ldr	fp, [ip, #40]
	eor	r1, r1, fp
	str	r1, [ip, #40]
	eor	r1, r1, r5
	str	r1, [ip, #168]
	vmov	r1, s8
	eor	r5, r1, r7
	eor	r7, r7, r10
	vmov	fp, s11
	eor	r5, r5, fp
	eor	r5, r5, r0
	ldr	r0, [ip, #56]
	eor	r2, r2, r7
	eor	r5, r5, r0
	str	r5, [ip, #56]
	ldr	r0, [ip, #8]
	eor	r5, r5, r9
	eor	r2, r2, r0
	str	r2, [ip, #8]
	eor	r2, r2, fp
	str	r2, [ip, #136]
	str	r5, [ip, #184]
	eor	lr, lr, r7
	ldr	r0, [ip, #32]
	ldr	r2, [ip, #20]
	eor	lr, lr, r0
	ldr	r0, [ip, #132]
	str	lr, [ip, #32]
	eor	lr, lr, r1
	eor	r10, r0, r10
	vmov	r1, s4
	eor	r3, r10, r3
	eor	r3, r3, r2
	eor	r8, r0, r8
	eor	r9, r9, r0
	vmov	r2, s5
	str	r3, [ip, #20]
	eor	r3, r3, r2
	str	r3, [ip, #148]
	eor	r9, r9, r2
	vmov	r2, s3
	eor	r9, r9, r2
	ldr	r2, [ip, #44]
	str	lr, [ip, #160]
	eor	r9, r9, r2
	eor	r1, r1, r10
	eor	r4, r4, r8
	vmov	r2, s14
	eor	r4, r4, r2
	vmov	r2, s13
	ldr	r3, [ip, #12]
	str	r9, [ip, #44]
	eor	r4, r4, r3
	eor	r2, r2, r8
	ldr	r3, [ip, #36]
	str	r4, [ip, #12]
	eor	r2, r2, r3
	ldr	r3, [ip, #60]
	str	r2, [ip, #36]
	eor	r1, r1, r3
	vmov	r3, s1
	eor	r2, r2, r3
	str	r1, [ip, #60]
	str	r2, [ip, #164]
	vmov	r2, s12
	eor	r2, r2, r0
	ldr	r0, [ip, #140]
	eor	r1, r1, r6
	eor	r4, r4, r0
	vmov	r0, s7
	eor	r9, r9, r0
	str	r4, [ip, #140]
	str	r2, [ip, #132]
	str	r1, [ip, #188]
	str	r9, [ip, #172]
	add	ip, ip, #192
	ldr	r0, [ip, #136]
	ldr	r1, [ip, #140]
	ldr	r2, [ip, #144]
	ldr	r3, [ip, #148]
	ldr	r4, [ip, #152]
	ldr	r5, [ip, #156]
	ldr	r6, [ip, #160]
	ldr	r7, [ip, #164]
	ldr	r8, [ip, #168]
	ldr	r9, [ip, #172]
	ldr	r10, [ip, #176]
	ldr	fp, [ip, #180]
	ldr	lr, [ip, #184]
	vmov	s0, r7
	ldr	r7, [ip, #188]
	vmov	s3, r4
	eor	r4, r6, r9
	vmov	s1, r7
	eor	r7, r9, r0
	vmov	s2, r0
	ldr	r0, [ip, #48]
	eor	r4, r4, r1
	vmov	s4, r1
	eor	r1, r5, lr
	eor	r7, r7, r1
	vmov	s5, r7
	ldr	r7, [ip, #132]
	vmov	s6, lr
	vmov	s7, r5
	eor	r5, fp, r2
	eor	r4, r4, r5
	eor	r4, r4, r0
	eor	r0, r8, r1
	str	r4, [ip, #48]
	eor	r4, r4, r10
	str	r4, [ip, #176]
	vmov	s8, r0
	ldr	lr, [ip, #128]
	eor	r1, r7, r1
	vmov	r0, s3
	eor	r4, r3, r2
	vmov	s9, r2
	eor	r2, r6, r0
	eor	r6, r7, r8
	vmov	s10, r7
	eor	r5, r5, r6
	ldr	r7, [ip, #20]
	vmov	r0, s1
	eor	r5, r5, r7
	eor	r7, r9, r8
	eor	r8, lr, r0
	str	r5, [ip, #20]
	eor	r5, r5, r3
	str	r5, [ip, #148]
	vmov	s11, r3
	vmov	r0, s2
	eor	r3, r0, r2
	eor	r0, fp, r8
	eor	r0, r0, r6
	eor	r6, r10, r7
	eor	r10, r10, r4
	vmov	s12, r10
	ldr	r5, [ip, #0]
	vmov	s13, r0
	vmov	r10, s7
	eor	r0, r10, lr
	eor	r10, r2, r6
	eor	r10, r10, r1
	eor	r10, r10, r5
	str	r10, [ip, #0]
	eor	r10, r10, lr
	str	r10, [ip, #128]
	eor	lr, lr, r6
	eor	r10, r9, r2
	eor	r0, r0, fp
	eor	lr, lr, r4
	ldr	r5, [ip, #16]
	eor	r2, r7, r2
	eor	lr, lr, r5
	str	lr, [ip, #16]
	vmov	r5, s9
	eor	lr, lr, r5
	str	lr, [ip, #144]
	vmov	lr, s0
	eor	r7, lr, r7
	eor	r7, r7, r4
	eor	r7, r7, r1
	ldr	r4, [ip, #44]
	eor	r7, r7, r4
	str	r7, [ip, #44]
	eor	r7, r7, r9
	str	r7, [ip, #172]
	vmov	r4, s11
	eor	r7, r4, r6
	eor	r7, fp, r7
	vmov	r9, s6
	eor	r4, r9, r4
	eor	r4, r4, r8
	eor	r8, r3, r8
	ldr	fp, [ip, #56]
	eor	r4, r4, r10
	eor	r8, r8, fp
	str	r8, [ip, #56]
	eor	r8, r8, r9
	str	r8, [ip, #184]
	ldr	r8, [ip, #40]
	vmov	fp, s13
	eor	r4, r4, r8
	str	r4, [ip, #40]
	ldr	r8, [ip, #168]
	vmov	r9, s5
	eor	r4, r4, r8
	str	r4, [ip, #168]
	vmov	r4, s3
	eor	r8, r4, lr
	eor	r9, r9, r8
	eor	fp, fp, r8
	ldr	r8, [ip, #24]
	eor	r9, r9, r8
	str	r9, [ip, #24]
	eor	r9, r9, r4
	ldr	r4, [ip, #4]
	str	r9, [ip, #152]
	eor	fp, fp, r4
	vmov	r4, s10
	str	fp, [ip, #4]
	eor	fp, fp, r4
	vmov	r8, s4
	eor	r4, r4, r8
	eor	r4, r4, r5
	eor	r4, r4, r6
	str	fp, [ip, #132]
	eor	r4, r4, r3
	ldr	r5, [ip, #36]
	vmov	r6, s1
	eor	r4, r4, r5
	str	r4, [ip, #36]
	eor	r4, r4, lr
	str	r4, [ip, #164]
	eor	lr, lr, r8
	vmov	r4, s12
	eor	r0, r0, lr
	eor	r0, r0, r4
	ldr	r5, [ip, #32]
	eor	r0, r0, r10
	eor	r0, r0, r5
	str	r0, [ip, #32]
	ldr	r5, [ip, #160]
	ldr	r9, [ip, #60]
	eor	r0, r0, r5
	str	r0, [ip, #160]
	vmov	r0, s2
	eor	r5, r0, lr
	eor	lr, r6, lr
	eor	r1, lr, r1
	eor	r1, r1, r9
	str	r1, [ip, #60]
	eor	r1, r1, r6
	str	r1, [ip, #188]
	vmov	r1, s8
	eor	r1, r1, lr
	eor	r1, r1, r3
	eor	r1, r1, r4
	eor	r5, r5, r7
	eor	r2, r2, lr
	ldr	r9, [ip, #28]
	vmov	r3, s7
	eor	r2, r2, r9
	ldr	r9, [ip, #52]
	str	r2, [ip, #28]
	eor	r5, r5, r9
	eor	lr, r3, lr
	eor	r2, r2, r3
	str	r5, [ip, #52]
	ldr	r4, [ip, #180]
	eor	lr, lr, r7
	eor	r5, r5, r4
	ldr	r4, [ip, #12]
	str	r5, [ip, #180]
	eor	r1, r1, r4
	ldr	r4, [ip, #8]
	str	r1, [ip, #12]
	eor	lr, lr, r4
	str	lr, [ip, #8]
	eor	lr, lr, r0
	eor	r1, r1, r8
	str	lr, [ip, #136]
	str	r2, [ip, #156]
	str	r1, [ip, #140]
	add	ip, ip, #64
	ldr	r4, [ip, #132]
	ldr	r9, [ip, #136]
	ldr	r5, [ip, #140]
	ldr	r6, [ip, #144]
	ldr	r10, [ip, #148]
	ldr	r8, [ip, #152]
	ldr	r7, [ip, #156]
	ldr	r2, [ip, #184]
	ldr	r3, [ip, #188]
	vmov	s4, r5
	vmov	s0, r9
	ldr	lr, [ip, #128]
	ldr	r0, [ip, #176]
	ldr	r1, [ip, #180]
	ldr	r9, [ip, #160]
	vmov	s2, r0
	vmov	s1, r9
	ldr	r9, [ip, #164]
	ldr	r0, [ip, #168]
	ldr	fp, [ip, #172]
	vmov	s7, r8
	vmov	s3, r7
	ldr	r7, [ip, #20]
	vmov	s10, fp
	vmov	s9, lr
	vmov	s6, r1
	vmov	s8, r0
	eor	r5, fp, r2
	eor	r5, r5, r10
	vmov	s5, r5
	eor	r5, r4, r1
	eor	r1, r8, lr
	eor	r5, r0, r5
	eor	r1, r1, r3
	eor	r8, fp, r0
	eor	r0, lr, r6
	eor	r1, r1, r9
	eor	r1, r1, r5
	eor	r5, r6, r5
	eor	r0, r0, r8
	eor	r5, r5, r7
	vmov	r7, s4
	vmov	lr, s3
	eor	fp, lr, r9
	eor	lr, r7, r6
	vmov	s12, fp
	vmov	s11, lr
	eor	lr, r2, fp
	str	r5, [ip, #20]
	eor	r5, r5, r10
	str	r5, [ip, #148]
	eor	r5, r4, r3
	eor	r5, r5, r7
	ldr	fp, [ip, #60]
	eor	r5, r5, lr
	eor	r5, r5, fp
	str	r5, [ip, #60]
	ldr	fp, [ip, #4]
	eor	r5, r5, r3
	eor	r1, r1, fp
	vmov	fp, s2
	str	r5, [ip, #188]
	str	r1, [ip, #4]
	eor	r1, r1, r4
	eor	r4, r4, r8
	eor	r8, r7, r8
	ldr	r7, [ip, #16]
	vmov	r5, s7
	str	r1, [ip, #132]
	eor	r1, r9, r8
	eor	r8, r3, r8
	eor	r9, fp, r10
	vmov	s14, r8
	vmov	r8, s11
	vmov	s13, r1
	eor	r0, r0, r9
	eor	r10, r10, r6
	eor	r0, r0, r7
	vmov	r7, s1
	str	r0, [ip, #16]
	eor	r0, r0, r6
	eor	r10, r10, lr
	eor	r10, r10, r4
	ldr	r6, [ip, #44]
	str	r0, [ip, #144]
	eor	r10, r10, r6
	vmov	r6, s10
	str	r10, [ip, #44]
	vmov	r0, s0
	eor	r10, r10, r6
	eor	lr, r0, lr
	str	r10, [ip, #172]
	vmov	s10, lr
	vmov	r10, s6
	eor	r1, r7, r10
	eor	r10, r6, r8
	eor	r6, r5, r6
	eor	r6, r6, lr
	ldr	lr, [ip, #24]
	eor	r1, r1, r10
	eor	r6, r6, lr
	ldr	lr, [ip, #48]
	str	r6, [ip, #24]
	eor	r6, r6, r5
	eor	r5, r7, r5
	eor	r3, r3, r5
	eor	r4, r5, r4
	eor	r1, r1, lr
	str	r6, [ip, #152]
	ldr	lr, [ip, #56]
	vmov	r6, s5
	str	r1, [ip, #48]
	eor	r1, r1, fp
	str	r1, [ip, #176]
	eor	fp, fp, r4
	vmov	r1, s9
	eor	r4, r1, r3
	eor	r6, r6, r4
	eor	r4, r0, r4
	eor	r4, r4, lr
	ldr	lr, [ip, #40]
	str	r4, [ip, #56]
	eor	r4, r4, r2
	eor	r6, r6, lr
	str	r6, [ip, #40]
	str	r4, [ip, #184]
	vmov	r4, s3
	eor	r2, r4, r2
	vmov	lr, s8
	eor	r6, r6, lr
	str	r6, [ip, #168]
	eor	lr, lr, r9
	eor	r2, r2, fp
	eor	lr, lr, r8
	ldr	r6, [ip, #0]
	eor	r8, r0, r8
	eor	r5, r1, r5
	eor	r2, r2, r6
	str	r2, [ip, #0]
	eor	r2, r2, r1
	vmov	r1, s6
	eor	r9, r1, r9
	str	r2, [ip, #128]
	vmov	r6, s14
	eor	r8, r8, fp
	vmov	r2, s12
	eor	lr, lr, r3
	eor	r2, r2, r9
	eor	r9, r0, r9
	eor	r6, r6, r2
	eor	r5, r5, r2
	eor	r5, r5, r10
	vmov	r2, s13
	eor	r9, r9, r2
	ldr	r10, [ip, #36]
	eor	r2, r3, r2
	vmov	r3, s10
	eor	r8, r8, r10
	ldr	r10, [ip, #52]
	eor	lr, lr, r3
	ldr	r3, [ip, #32]
	eor	r9, r9, r10
	str	r9, [ip, #52]
	eor	r5, r5, r3
	ldr	r3, [ip, #12]
	str	r5, [ip, #32]
	eor	lr, lr, r3
	str	r8, [ip, #36]
	eor	r5, r5, r7
	ldr	r3, [ip, #8]
	str	r5, [ip, #160]
	eor	r6, r6, r3
	eor	r9, r9, r1
	str	lr, [ip, #12]
	str	r6, [ip, #8]
	eor	r6, r6, r0
	ldr	r0, [ip, #28]
	str	r9, [ip, #180]
	eor	r2, r2, r0
	vmov	r0, s4
	eor	lr, lr, r0
	str	lr, [ip, #140]
	str	r2, [ip, #28]
	ldr	r0, [ip, #164]
	eor	r2, r2, r4
	str	r2, [ip, #156]
	str	r6, [ip, #136]
	eor	r8, r8, r0
	str	r8, [ip, #164]
	add	ip, ip, #192
	ldr	r10, [ip, #156]
	ldr	fp, [ip, #160]
	ldr	lr, [ip, #164]
	ldr	r2, [ip, #168]
	ldr	r7, [ip, #172]
	ldr	r0, [ip, #176]
	ldr	r8, [ip, #136]
	ldr	r3, [ip, #140]
	ldr	r9, [ip, #152]
	vmov	s0, r0
	eor	r0, fp, r9
	vmov	s1, r0
	vmov	s2, fp
	ldr	r5, [ip, #4]
	ldr	r4, [ip, #132]
	ldr	r0, [ip, #180]
	ldr	fp, [ip, #184]
	ldr	r6, [ip, #188]
	eor	r1, lr, r8
	vmov	s3, r8
	eor	r8, r7, r3
	vmov	s4, r8
	vmov	s6, r3
	vmov	s5, r7
	ldr	r7, [ip, #148]
	eor	r3, r9, r1
	eor	r1, r7, r1
	vmov	s7, r1
	ldr	r8, [ip, #144]
	eor	r1, fp, r7
	vmov	s8, r7
	ldr	r7, [ip, #128]
	vmov	s9, r3
	eor	r3, r7, r6
	vmov	s10, r3
	eor	r3, r9, r2
	eor	r3, r3, r0
	eor	r3, r3, r6
	eor	r3, r3, lr
	eor	r3, r3, r5
	str	r3, [ip, #4]
	eor	r3, r3, r4
	str	r3, [ip, #132]
	eor	r3, r10, lr
	eor	r5, r4, r3
	eor	r1, r1, r8
	vmov	s11, r7
	vmov	s12, r10
	eor	r1, r1, r5
	vmov	r7, s6
	eor	r3, r6, r3
	eor	r5, r7, r5
	ldr	r10, [ip, #60]
	eor	r5, r5, r10
	str	r5, [ip, #60]
	ldr	r10, [ip, #44]
	eor	r5, r5, r6
	eor	r1, r1, r10
	vmov	r10, s5
	str	r1, [ip, #44]
	eor	r1, r1, r10
	str	r1, [ip, #172]
	eor	r6, r10, r2
	vmov	r1, s0
	str	r5, [ip, #188]
	eor	r5, r1, r8
	vmov	s5, r8
	eor	r10, fp, r10
	vmov	r1, s9
	ldr	r8, [ip, #24]
	eor	r10, r10, r1
	eor	r10, r10, r8
	str	r10, [ip, #24]
	eor	r10, r10, r9
	str	r10, [ip, #152]
	eor	r8, r7, r6
	vmov	r9, s7
	ldr	r10, [ip, #52]
	eor	r9, r9, r8
	eor	r9, r9, r10
	eor	r10, r4, r5
	str	r9, [ip, #52]
	eor	r9, r9, r0
	str	r9, [ip, #180]
	vmov	r9, s8
	eor	r10, r10, r8
	eor	r10, r10, r1
	vmov	r1, s2
	ldr	r7, [ip, #36]
	eor	r8, r1, r8
	eor	r10, r10, r7
	str	r10, [ip, #36]
	eor	r10, r10, lr
	eor	r0, r0, r9
	eor	r4, r4, r2
	eor	r8, r8, r3
	str	r10, [ip, #164]
	ldr	r7, [ip, #20]
	eor	r4, r4, r0
	eor	r4, r4, r7
	str	r4, [ip, #20]
	eor	r4, r4, r9
	str	r4, [ip, #148]
	ldr	r4, [ip, #28]
	vmov	r7, s11
	eor	r8, r8, r4
	vmov	r4, s12
	str	r8, [ip, #28]
	eor	r8, r8, r4
	str	r8, [ip, #156]
	vmov	r8, s1
	eor	r10, r7, r8
	eor	r8, fp, r8
	eor	r9, r9, r8
	vmov	lr, s10
	eor	lr, lr, r9
	eor	r8, r4, r8
	eor	r4, r4, r5
	eor	r4, r4, r0
	vmov	s1, lr
	eor	r4, r4, r10
	vmov	lr, s3
	eor	r10, lr, r10
	ldr	lr, [ip, #56]
	eor	r0, r0, r3
	eor	r10, r10, lr
	str	r10, [ip, #56]
	eor	r10, r10, fp
	str	r10, [ip, #184]
	vmov	r10, s4
	ldr	fp, [ip, #32]
	eor	r4, r4, r10
	eor	r4, r4, fp
	str	r4, [ip, #32]
	eor	r4, r4, r1
	str	r4, [ip, #160]
	vmov	r4, s5
	eor	r1, r1, r4
	eor	r1, r1, r10
	ldr	r10, [ip, #48]
	eor	r1, r1, r10
	str	r1, [ip, #48]
	vmov	r10, s0
	eor	r1, r1, r10
	eor	r10, r10, r6
	str	r1, [ip, #176]
	eor	r6, r7, r6
	eor	r6, r6, r5
	eor	r5, r2, r5
	eor	r5, r5, r3
	eor	r8, r8, r10
	eor	r0, r0, r10
	ldr	r1, [ip, #8]
	eor	r5, r5, r9
	eor	r0, r0, r1
	ldr	r1, [ip, #0]
	str	r0, [ip, #8]
	eor	r8, r8, r1
	str	r8, [ip, #0]
	eor	r8, r8, r7
	vmov	r1, s3
	eor	r0, r0, r1
	str	r0, [ip, #136]
	ldr	r0, [ip, #12]
	str	r8, [ip, #128]
	eor	r5, r5, r0
	str	r5, [ip, #12]
	vmov	r0, s6
	eor	r5, r5, r0
	ldr	r0, [ip, #16]
	str	r5, [ip, #140]
	eor	r6, r6, r0
	str	r6, [ip, #16]
	eor	r6, r6, r4
	str	r6, [ip, #144]
	vmov	r1, s1
	ldr	r0, [ip, #40]
	eor	r1, r1, r0
	str	r1, [ip, #40]
	eor	r1, r1, r2
	str	r1, [ip, #168]
	add	ip, ip, #64
	ldr	r5, [ip, #148]
	ldr	r6, [ip, #152]
	ldr	r7, [ip, #156]
	ldr	r8, [ip, #160]
	ldr	r9, [ip, #164]
	ldr	r10, [ip, #168]
	ldr	fp, [ip, #172]
	ldr	lr, [ip, #176]
	ldr	r2, [ip, #180]
	ldr	r3, [ip, #184]
	ldr	r1, [ip, #188]
	vmov	s0, r5
	eor	r5, r6, r10
	eor	r5, r5, r2
	eor	r5, r5, r1
	vmov	s2, r1
	eor	r1, r8, r6
	eor	r0, lr, r10
	vmov	s3, r6
	eor	r5, r5, r9
	ldr	r4, [ip, #4]
	vmov	s1, r9
	eor	r5, r5, r4
	eor	r4, r7, r9
	str	r5, [ip, #4]
	ldr	r9, [ip, #132]
	eor	r6, fp, r10
	eor	r5, r5, r9
	str	r5, [ip, #132]
	vmov	s4, fp
	eor	fp, r3, r7
	vmov	s6, r3
	ldr	r3, [ip, #144]
	ldr	r5, [ip, #0]
	vmov	s7, r3
	vmov	s5, r1
	eor	r0, r0, r1
	eor	fp, fp, r1
	eor	r1, r9, r10
	eor	r3, lr, r6
	ldr	r10, [ip, #140]
	eor	fp, fp, r3
	eor	fp, fp, r5
	eor	r6, r10, r6
	str	fp, [ip, #0]
	vmov	s8, fp
	vmov	fp, s0
	eor	r5, r7, lr
	eor	lr, r2, fp
	eor	r5, r5, lr
	eor	r1, r1, lr
	ldr	r2, [ip, #20]
	vmov	s9, r5
	eor	r1, r1, r2
	str	r1, [ip, #20]
	eor	r1, r1, fp
	str	r1, [ip, #148]
	vmov	r1, s2
	eor	r2, r1, r4
	eor	lr, r3, lr
	eor	r4, r9, r4
	eor	lr, lr, r2
	ldr	r5, [ip, #8]
	eor	r0, r0, r2
	eor	lr, lr, r5
	eor	r2, r8, r2
	str	lr, [ip, #8]
	eor	r9, r9, r3
	ldr	r5, [ip, #28]
	eor	r2, r2, r6
	eor	r2, r2, r5
	str	r2, [ip, #28]
	eor	r2, r2, r7
	str	r2, [ip, #156]
	eor	r2, r10, r4
	ldr	r5, [ip, #60]
	vmov	r7, s7
	eor	r2, r2, r5
	str	r2, [ip, #60]
	eor	r2, r2, r1
	str	r2, [ip, #188]
	vmov	r2, s6
	eor	r5, r2, fp
	eor	r1, r1, r5
	eor	r5, r7, r5
	eor	r4, r4, r5
	eor	r0, r0, r5
	ldr	r5, [ip, #44]
	eor	r4, r4, r5
	ldr	r5, [ip, #12]
	str	r4, [ip, #44]
	eor	r0, r0, r5
	str	r0, [ip, #12]
	eor	r0, r0, r10
	str	r0, [ip, #140]
	vmov	r0, s4
	eor	r4, r4, r0
	eor	r10, r10, r7
	eor	r9, r9, r10
	eor	r10, r0, r10
	str	r4, [ip, #172]
	eor	r0, r2, r0
	vmov	s2, r0
	eor	r4, r8, r10
	ldr	r5, [ip, #48]
	vmov	r0, s9
	eor	r4, r4, r5
	str	r4, [ip, #48]
	ldr	r5, [ip, #176]
	eor	r4, r4, r5
	str	r4, [ip, #176]
	ldr	r4, [ip, #128]
	vmov	r5, s5
	eor	r5, r4, r5
	eor	r0, r0, r5
	eor	r0, r0, r10
	vmov	r10, s8
	eor	r10, r10, r4
	eor	r4, r4, r7
	eor	r4, r4, r3
	ldr	r3, [ip, #16]
	eor	r1, r1, r5
	eor	r4, r4, r3
	str	r4, [ip, #16]
	eor	r4, r4, r7
	ldr	r3, [ip, #40]
	str	r10, [ip, #128]
	eor	r1, r1, r3
	ldr	r3, [ip, #32]
	str	r4, [ip, #144]
	eor	r0, r0, r3
	str	r0, [ip, #32]
	eor	r0, r0, r8
	str	r0, [ip, #160]
	ldr	r0, [ip, #136]
	ldr	r3, [ip, #168]
	str	r1, [ip, #40]
	eor	r1, r1, r3
	str	r1, [ip, #168]
	eor	lr, lr, r0
	str	lr, [ip, #136]
	ldr	r3, [ip, #56]
	eor	r5, r0, r5
	eor	r5, r5, r3
	str	r5, [ip, #56]
	eor	r5, r5, r2
	vmov	r1, s1
	eor	r0, r1, r0
	eor	fp, fp, r0
	vmov	r2, s3
	eor	r0, r2, r0
	ldr	r3, [ip, #52]
	eor	fp, fp, r6
	eor	fp, fp, r3
	ldr	r3, [ip, #180]
	str	fp, [ip, #52]
	eor	fp, fp, r3
	vmov	r3, s2
	str	fp, [ip, #180]
	str	r5, [ip, #184]
	eor	r9, r9, r0
	eor	r3, r3, r0
	ldr	r0, [ip, #36]
	eor	r9, r9, r0
	str	r9, [ip, #36]
	eor	r9, r9, r1
	ldr	r0, [ip, #24]
	str	r9, [ip, #164]
	eor	r3, r3, r0
	str	r3, [ip, #24]
	eor	r3, r3, r2
	str	r3, [ip, #152]
	add	ip, ip, #192
	ldr	r4, [ip, #148]
	ldr	fp, [ip, #152]
	ldr	lr, [ip, #156]
	ldr	r3, [ip, #160]
	ldr	r9, [ip, #164]
	ldr	r8, [ip, #168]
	ldr	r2, [ip, #172]
	ldr	r6, [ip, #176]
	ldr	r0, [ip, #180]
	ldr	r1, [ip, #184]
	ldr	r5, [ip, #188]
	vmov	s12, r2
	ldr	r7, [ip, #48]
	vmov	s4, r4
	vmov	s1, fp
	ldr	r10, [ip, #60]
	vmov	s10, r8
	vmov	s7, lr
	vmov	s11, r3
	vmov	s0, r5
	vmov	s6, r0
	eor	r5, lr, r3
	eor	r5, r5, fp
	eor	fp, r1, r2
	vmov	s2, fp
	eor	fp, lr, r4
	ldr	r4, [ip, #144]
	vmov	s3, fp
	vmov	s15, r4
	ldr	fp, [ip, #140]
	eor	r5, r5, r4
	vmov	s5, r5
	eor	r5, r0, fp
	vmov	s8, r5
	eor	r0, lr, r1
	ldr	lr, [ip, #136]
	eor	r0, r0, r6
	eor	r5, lr, r9
	vmov	s14, lr
	vmov	s9, r5
	eor	r5, r8, r9
	eor	r8, r3, r1
	eor	r1, lr, r4
	eor	r3, r2, fp
	eor	r0, r0, r9
	eor	r2, r4, r3
	vmov	s13, r3
	eor	r1, r1, r5
	eor	r2, r2, r8
	eor	r2, r2, r7
	ldr	r7, [ip, #132]
	str	r2, [ip, #48]
	eor	r2, r2, r6
	eor	r3, r7, fp
	eor	r0, r0, r3
	str	r2, [ip, #176]
	eor	r0, r0, r10
	str	r0, [ip, #60]
	ldr	r2, [ip, #128]
	vmov	r10, s0
	eor	r0, r0, r10
	str	r0, [ip, #188]
	vmov	r0, s4
	eor	fp, r2, r0
	eor	r0, lr, r8
	vmov	lr, s1
	eor	r4, r6, lr
	eor	r1, r1, r4
	eor	r1, r1, r3
	ldr	r3, [ip, #36]
	eor	r6, r6, r2
	eor	r1, r1, r3
	str	r1, [ip, #36]
	eor	r1, r1, r9
	ldr	r9, [ip, #4]
	str	r1, [ip, #164]
	eor	r1, r7, r5
	eor	r5, r10, r5
	eor	r1, r1, r8
	eor	r3, lr, r5
	eor	r10, r10, r0
	vmov	r8, s8
	eor	fp, fp, r3
	eor	r8, r8, r3
	eor	r8, r8, r9
	str	r8, [ip, #4]
	vmov	r3, s2
	vmov	s0, r10
	eor	fp, fp, r3
	eor	r8, r8, r7
	ldr	r9, [ip, #40]
	vmov	r10, s15
	eor	fp, fp, r9
	vmov	r9, s10
	str	r8, [ip, #132]
	vmov	r8, s6
	str	fp, [ip, #40]
	eor	fp, fp, r9
	eor	r7, r7, r8
	str	fp, [ip, #168]
	vmov	fp, s3
	eor	r7, fp, r7
	eor	fp, r10, fp
	eor	r6, r6, r7
	eor	r1, r1, fp
	eor	r7, r9, r7
	vmov	r10, s9
	eor	r10, r10, fp
	eor	r10, r10, r3
	ldr	r3, [ip, #24]
	eor	r10, r10, r3
	ldr	r3, [ip, #20]
	str	r10, [ip, #24]
	eor	r7, r7, r3
	str	r7, [ip, #20]
	ldr	r3, [ip, #44]
	eor	r10, r10, lr
	str	r10, [ip, #152]
	ldr	lr, [ip, #28]
	eor	r1, r1, r3
	str	r1, [ip, #44]
	vmov	r3, s4
	eor	r7, r7, r3
	str	r7, [ip, #148]
	vmov	r7, s12
	vmov	r10, s13
	eor	r1, r1, r7
	str	r1, [ip, #172]
	vmov	r1, s11
	eor	r7, r7, r9
	eor	r9, r1, r9
	eor	r9, r9, r10
	eor	r9, r9, fp
	eor	fp, r5, fp
	eor	r5, r5, r10
	vmov	r10, s5
	eor	r10, r10, r5
	eor	r10, r10, lr
	vmov	lr, s14
	eor	r5, lr, r5
	eor	r3, r3, r5
	eor	r6, r6, r5
	ldr	r5, [ip, #52]
	str	r10, [ip, #28]
	eor	r3, r3, r5
	str	r3, [ip, #52]
	ldr	r5, [ip, #8]
	eor	r3, r3, r8
	eor	r6, r6, r5
	str	r3, [ip, #180]
	ldr	r5, [ip, #0]
	vmov	r3, s7
	str	r6, [ip, #8]
	eor	r10, r10, r3
	eor	r3, r3, r4
	eor	r3, r3, r0
	str	r10, [ip, #156]
	eor	r6, r6, lr
	eor	r3, r3, r7
	eor	r4, r2, r4
	eor	r8, r8, r4
	eor	r3, r3, r5
	eor	fp, fp, r4
	str	r6, [ip, #136]
	ldr	r5, [ip, #56]
	eor	fp, fp, r0
	eor	r9, r9, r8
	ldr	r6, [ip, #184]
	ldr	r0, [ip, #12]
	str	r3, [ip, #0]
	eor	r3, r3, r2
	str	r3, [ip, #128]
	eor	fp, fp, r0
	str	fp, [ip, #12]
	ldr	r0, [ip, #140]
	eor	fp, fp, r0
	vmov	r0, s0
	eor	r0, r0, r8
	eor	r0, r0, r5
	str	fp, [ip, #140]
	str	r0, [ip, #56]
	eor	r0, r0, r6
	str	r0, [ip, #184]
	vmov	r5, s15
	ldr	r0, [ip, #32]
	eor	r4, r5, r4
	eor	r9, r9, r0
	str	r9, [ip, #32]
	ldr	r0, [ip, #16]
	eor	r9, r9, r1
	eor	r4, r4, r7
	str	r9, [ip, #160]
	eor	r4, r4, r0
	str	r4, [ip, #16]
	eor	r4, r4, r5
	str	r4, [ip, #144]
	add	ip, ip, #64
	ldr	r7, [ip, #144]
	ldr	r8, [ip, #148]
	ldr	r9, [ip, #152]
	ldr	r10, [ip, #156]
	ldr	fp, [ip, #160]
	ldr	lr, [ip, #164]
	ldr	r2, [ip, #168]
	ldr	r4, [ip, #172]
	ldr	r3, [ip, #176]
	ldr	r0, [ip, #180]
	ldr	r5, [ip, #184]
	ldr	r6, [ip, #188]
	vmov	s2, r0
	vmov	s4, r6
	vmov	s10, r10
	eor	r1, r5, r4
	vmov	s12, r9
	vmov	s0, r1
	eor	r1, r6, r0
	vmov	s11, r4
	vmov	s1, r1
	ldr	r0, [ip, #136]
	vmov	s9, fp
	vmov	s3, r0
	ldr	r0, [ip, #140]
	ldr	r1, [ip, #132]
	vmov	s8, r0
	eor	r6, r0, r7
	vmov	s5, r6
	eor	r6, r1, r3
	eor	r0, fp, r5
	vmov	s6, r6
	eor	fp, r3, r9
	eor	r6, r10, r4
	eor	r3, r10, r8
	eor	r10, r4, r7
	eor	r9, r7, r3
	eor	r6, r6, r2
	vmov	r7, s4
	vmov	s7, r6
	eor	r4, r2, lr
	eor	r6, r1, r2
	vmov	s13, r9
	eor	r9, r7, r4
	eor	r4, r1, r4
	vmov	r7, s3
	eor	r1, r7, r3
	vmov	s14, r9
	vmov	r9, s2
	eor	r3, r9, r3
	eor	r1, r1, r10
	ldr	r9, [ip, #20]
	eor	r6, r6, r3
	eor	r6, r6, r9
	str	r6, [ip, #20]
	eor	r6, r6, r8
	str	r6, [ip, #148]
	vmov	r6, s8
	eor	r9, r6, r10
	eor	r6, r7, fp
	eor	fp, r2, fp
	vmov	r7, s5
	eor	r7, r7, r6
	eor	r7, r7, r4
	vmov	s5, fp
	eor	r6, r0, r6
	ldr	fp, [ip, #36]
	eor	r7, r7, fp
	str	r7, [ip, #36]
	ldr	fp, [ip, #0]
	eor	r7, r7, lr
	eor	lr, r5, lr
	eor	r1, r1, lr
	str	r7, [ip, #164]
	vmov	r7, s7
	eor	r7, r7, r6
	eor	r7, r7, fp
	ldr	fp, [ip, #24]
	vmov	s7, r9
	eor	r1, r1, fp
	str	r7, [ip, #0]
	str	r1, [ip, #24]
	vmov	fp, s12
	eor	r1, r1, fp
	str	r1, [ip, #152]
	eor	r1, r0, r9
	ldr	r9, [ip, #48]
	eor	r1, r1, r9
	vmov	r9, s13
	eor	r0, r0, r9
	eor	r0, r0, r4
	ldr	r4, [ip, #44]
	str	r1, [ip, #48]
	eor	r0, r0, r4
	vmov	r4, s11
	str	r0, [ip, #44]
	eor	r0, r0, r4
	str	r0, [ip, #172]
	ldr	r0, [ip, #176]
	eor	r1, r1, r0
	ldr	r0, [ip, #128]
	str	r1, [ip, #176]
	vmov	r1, s1
	eor	r7, r7, r0
	eor	r6, r0, r6
	str	r7, [ip, #128]
	eor	r1, r1, r6
	ldr	r7, [ip, #56]
	eor	r3, r0, r3
	eor	r1, r1, r7
	str	r1, [ip, #56]
	vmov	r7, s0
	eor	r1, r1, r5
	ldr	r5, [ip, #40]
	eor	r7, r7, r0
	eor	r0, r0, r10
	str	r1, [ip, #184]
	eor	r7, r7, fp
	eor	r7, r7, r8
	vmov	r1, s14
	eor	r6, r1, r6
	eor	r7, r7, r1
	eor	r6, r6, r9
	eor	r7, r7, r5
	ldr	r9, [ip, #16]
	vmov	r5, s5
	eor	r0, r0, r5
	eor	r0, r0, r9
	str	r0, [ip, #16]
	str	r7, [ip, #40]
	eor	r7, r7, r2
	ldr	r2, [ip, #12]
	ldr	r9, [ip, #144]
	eor	r6, r6, r2
	str	r6, [ip, #12]
	vmov	r2, s8
	eor	r1, r2, r1
	eor	r6, r6, r2
	str	r6, [ip, #140]
	vmov	r6, s10
	eor	r0, r0, r9
	str	r7, [ip, #168]
	eor	r2, r6, r2
	vmov	r7, s3
	eor	r2, r2, lr
	str	r0, [ip, #144]
	eor	fp, fp, r1
	eor	r1, r7, r1
	eor	r4, r4, r1
	ldr	r0, [ip, #60]
	eor	r8, r8, r4
	vmov	r1, s6
	eor	r2, r2, r1
	eor	r2, r2, r0
	vmov	r0, s9
	eor	r1, r3, r1
	eor	r3, r0, r3
	eor	r1, r1, r4
	str	r2, [ip, #60]
	eor	r3, r3, r5
	ldr	r5, [ip, #32]
	vmov	r4, s7
	eor	r3, r3, r4
	eor	r3, r3, r5
	str	r3, [ip, #32]
	eor	r3, r3, r0
	eor	r0, r6, r0
	ldr	r4, [ip, #52]
	str	r3, [ip, #160]
	eor	r0, r0, r10
	ldr	r3, [ip, #8]
	eor	r8, r8, r4
	vmov	r4, s2
	eor	r1, r1, r3
	str	r1, [ip, #8]
	eor	r1, r1, r7
	str	r8, [ip, #52]
	eor	r8, r8, r4
	str	r1, [ip, #136]
	ldr	r1, [ip, #4]
	eor	r0, r0, fp
	eor	r4, r4, fp
	str	r8, [ip, #180]
	eor	r4, r4, r1
	ldr	r1, [ip, #132]
	str	r4, [ip, #4]
	eor	r4, r4, r1
	ldr	r1, [ip, #28]
	str	r4, [ip, #132]
	eor	r0, r0, r1
	str	r0, [ip, #28]
	eor	r0, r0, r6
	str	r0, [ip, #156]
	vmov	r0, s4
	eor	r2, r2, r0
	str	r2, [ip, #188]
	add	ip, ip, #192
	ldr	r4, [ip, #132]
	ldr	r9, [ip, #136]
	ldr	r10, [ip, #140]
	ldr	fp, [ip, #144]
	ldr	lr, [ip, #148]
	ldr	r0, [ip, #152]
	ldr	r5, [ip, #156]
	ldr	r8, [ip, #160]
	ldr	r6, [ip, #164]
	vmov	s0, lr
	vmov	s1, r6
	vmov	s8, r10
	ldr	lr, [ip, #168]
	ldr	r2, [ip, #172]
	ldr	r1, [ip, #176]
	vmov	s12, r4
	ldr	r3, [ip, #128]
	vmov	s6, fp
	eor	r7, r9, r1
	vmov	s2, r0
	eor	r6, lr, r0
	eor	r0, r3, r6
	vmov	s4, r0
	vmov	s3, r7
	eor	r0, r9, fp
	vmov	s5, r0
	ldr	r9, [ip, #188]
	ldr	r0, [ip, #184]
	eor	r6, r6, r7
	eor	r7, r8, fp
	eor	fp, r8, r0
	vmov	s14, fp
	ldr	r8, [ip, #36]
	vmov	s7, r0
	eor	r0, r10, r7
	eor	r10, r5, r4
	eor	r7, r7, r10
	vmov	s9, r7
	eor	r7, r2, r0
	vmov	s10, r7
	eor	r7, r1, r10
	vmov	s11, r7
	eor	r7, r4, r0
	eor	r7, r7, r6
	eor	r7, r7, r8
	str	r7, [ip, #36]
	vmov	r8, s1
	eor	r4, lr, r10
	eor	r7, r7, r8
	eor	r10, r2, r10
	eor	r10, r10, r6
	str	r7, [ip, #164]
	vmov	r6, s4
	ldr	r7, [ip, #0]
	eor	r10, r10, fp
	eor	r10, r10, r7
	eor	r7, r1, r6
	str	r10, [ip, #0]
	eor	r0, r0, r7
	vmov	fp, s3
	vmov	s13, r7
	eor	r10, r10, r3
	str	r10, [ip, #128]
	eor	r10, r9, r8
	eor	r1, lr, r10
	vmov	r7, s10
	eor	r1, r1, r7
	ldr	r7, [ip, #28]
	eor	r0, r5, r0
	eor	r1, r1, r7
	vmov	r7, s11
	vmov	s3, r0
	str	r1, [ip, #28]
	eor	r1, r1, r5
	str	r1, [ip, #156]
	vmov	r1, s8
	eor	r5, r1, r10
	eor	r7, r7, r5
	vmov	s11, r5
	ldr	r5, [ip, #60]
	eor	r7, r7, r5
	str	r7, [ip, #60]
	eor	r7, r7, r9
	str	r7, [ip, #188]
	vmov	r9, s0
	vmov	r5, s7
	eor	r7, r5, r10
	ldr	r5, [ip, #180]
	eor	r7, r9, r7
	eor	r8, r0, r7
	ldr	r0, [ip, #12]
	eor	fp, r5, fp
	eor	r7, r6, r7
	eor	r8, r8, r0
	eor	r3, r3, fp
	str	r8, [ip, #12]
	ldr	r0, [ip, #40]
	eor	r8, r8, r1
	eor	r7, r7, r0
	vmov	r0, s6
	eor	r1, r5, r0
	str	r7, [ip, #40]
	eor	r1, r1, r4
	eor	r7, r7, lr
	str	r7, [ip, #168]
	str	r8, [ip, #140]
	ldr	r7, [ip, #20]
	eor	r1, r1, r7
	str	r1, [ip, #20]
	vmov	r7, s14
	eor	r1, r1, r9
	eor	r9, r2, r9
	eor	r10, r10, r9
	str	r1, [ip, #148]
	eor	lr, lr, r9
	ldr	r1, [ip, #8]
	eor	lr, lr, fp
	eor	r10, r10, r3
	eor	r10, r10, r4
	vmov	r4, s2
	eor	r10, r10, r1
	eor	r3, r4, r3
	ldr	r1, [ip, #136]
	eor	r3, r3, r7
	vmov	r7, s13
	str	r10, [ip, #8]
	eor	r10, r10, r1
	vmov	r1, s1
	eor	r1, r1, r9
	str	r10, [ip, #136]
	eor	r9, r0, r9
	eor	r9, r9, r7
	ldr	r7, [ip, #16]
	eor	r9, r9, r7
	str	r9, [ip, #16]
	vmov	r7, s7
	eor	r9, r9, r0
	ldr	r0, [ip, #56]
	str	r9, [ip, #144]
	eor	r3, r3, r0
	vmov	r0, s11
	str	r3, [ip, #56]
	eor	r3, r3, r7
	str	r3, [ip, #184]
	eor	lr, lr, r0
	ldr	r3, [ip, #52]
	eor	lr, lr, r3
	vmov	r3, s12
	eor	r8, r3, r5
	str	lr, [ip, #52]
	eor	lr, lr, r5
	eor	r8, r8, r6
	eor	r8, r8, r0
	ldr	r6, [ip, #48]
	ldr	r0, [ip, #4]
	str	lr, [ip, #180]
	eor	r8, r8, r0
	eor	r0, r7, r5
	str	r8, [ip, #4]
	eor	r8, r8, r3
	vmov	r3, s10
	eor	r0, r0, r3
	eor	r0, r0, r6
	str	r8, [ip, #132]
	eor	r7, r7, r1
	vmov	r3, s9
	eor	r3, r3, r7
	ldr	r6, [ip, #176]
	eor	r5, r5, r1
	vmov	r1, s3
	str	r0, [ip, #48]
	eor	r5, r5, r1
	eor	r0, r0, r6
	str	r0, [ip, #176]
	vmov	r1, s5
	ldr	r0, [ip, #32]
	eor	r1, r1, r7
	eor	r5, r5, r0
	ldr	r0, [ip, #24]
	str	r5, [ip, #32]
	eor	r1, r1, r0
	ldr	r0, [ip, #160]
	str	r1, [ip, #24]
	eor	r1, r1, r4
	str	r1, [ip, #152]
	eor	r5, r5, r0
	str	r5, [ip, #160]
	ldr	r0, [ip, #44]
	eor	r3, r3, r0
	str	r3, [ip, #44]
	eor	r3, r3, r2
	str	r3, [ip, #172]
	add	ip, ip, #64
	ldr	r10, [ip, #128]
	ldr	fp, [ip, #132]
	ldr	lr, [ip, #136]
	ldr	r7, [ip, #140]
	ldr	r9, [ip, #144]
	ldr	r6, [ip, #148]
	ldr	r0, [ip, #168]
	ldr	r1, [ip, #172]
	ldr	r2, [ip, #176]
	ldr	r3, [ip, #180]
	ldr	r4, [ip, #184]
	ldr	r5, [ip, #188]
	vmov	s8, r1
	vmov	s5, r10
	vmov	s1, r2
	vmov	s0, lr
	vmov	s6, fp
	ldr	lr, [ip, #152]
	ldr	r2, [ip, #156]
	vmov	s3, r7
	vmov	s2, r2
	vmov	s14, r0
	ldr	r8, [ip, #164]
	ldr	r2, [ip, #160]
	eor	r7, r5, r8
	vmov	s15, r3
	vmov	s4, r7
	eor	r7, r10, lr
	eor	r10, fp, lr
	vmov	s7, r10
	eor	fp, r8, r6
	eor	r10, r1, r9
	eor	r1, r2, r4
	eor	r8, r3, fp
	vmov	s9, r1
	eor	r1, r6, r10
	eor	r6, r0, r7
	vmov	s10, r6
	vmov	r6, s3
	vmov	s11, r1
	eor	r1, r2, r6
	eor	r6, r5, fp
	vmov	s12, r6
	eor	r6, r4, r10
	eor	r10, r10, r1
	eor	r8, r8, r10
	eor	r5, r9, r1
	vmov	s13, r10
	eor	r1, r3, r1
	eor	fp, fp, r6
	vmov	r10, s0
	eor	r1, r1, r6
	ldr	r6, [ip, #48]
	ldr	r3, [ip, #24]
	eor	r1, r1, r6
	str	r1, [ip, #48]
	vmov	r6, s1
	eor	r1, r1, r6
	str	r1, [ip, #176]
	eor	r1, r6, r0
	eor	r0, r10, fp
	eor	r0, r0, r3
	vmov	r3, s7
	str	r0, [ip, #24]
	eor	r0, r0, lr
	str	r0, [ip, #152]
	vmov	s7, r7
	eor	r0, r1, r7
	eor	r1, r10, r1
	vmov	r7, s11
	eor	r7, r7, r0
	eor	r3, r3, r1
	ldr	r10, [ip, #16]
	eor	r3, r3, r5
	eor	r7, r7, r10
	vmov	r10, s2
	str	r7, [ip, #16]
	eor	r0, r10, r0
	eor	r8, r8, r0
	eor	r7, r7, r9
	eor	r5, r0, r5
	str	r7, [ip, #144]
	ldr	r0, [ip, #164]
	ldr	r7, [ip, #36]
	eor	r3, r3, r7
	str	r3, [ip, #36]
	vmov	r7, s8
	eor	r3, r3, r0
	ldr	r0, [ip, #32]
	eor	r1, r7, r1
	eor	r8, r8, r0
	str	r8, [ip, #32]
	eor	r8, r8, r2
	str	r8, [ip, #160]
	str	r3, [ip, #164]
	vmov	r0, s6
	eor	r3, r10, r0
	eor	r9, r9, r3
	vmov	r10, s14
	eor	lr, lr, r3
	eor	r2, r2, r3
	eor	lr, lr, r1
	eor	r2, r2, fp
	ldr	fp, [ip, #0]
	ldr	r8, [ip, #44]
	eor	r2, r2, r8
	vmov	r8, s9
	eor	lr, lr, r8
	eor	lr, lr, fp
	str	r2, [ip, #44]
	eor	r2, r2, r7
	str	r2, [ip, #172]
	ldr	r7, [ip, #12]
	vmov	r2, s10
	vmov	fp, s5
	str	lr, [ip, #0]
	eor	lr, lr, fp
	eor	fp, fp, r3
	str	lr, [ip, #128]
	vmov	lr, s12
	eor	r3, r6, r3
	eor	r1, lr, r1
	eor	lr, r4, lr
	eor	r5, r5, lr
	eor	r2, r2, lr
	eor	r5, r5, r7
	vmov	lr, s15
	eor	r1, lr, r1
	ldr	r7, [ip, #40]
	str	r5, [ip, #12]
	eor	r2, r2, r7
	vmov	r7, s0
	eor	fp, fp, r1
	str	r2, [ip, #40]
	eor	r6, r7, r6
	eor	r2, r2, r10
	eor	r6, r6, lr
	str	r2, [ip, #168]
	vmov	r2, s3
	eor	r5, r5, r2
	str	r5, [ip, #140]
	eor	r1, r2, r1
	vmov	r5, s7
	eor	r6, r6, r5
	eor	r6, r6, r8
	ldr	r8, [ip, #56]
	eor	r5, r0, r5
	eor	r6, r6, r8
	str	r6, [ip, #56]
	ldr	r8, [ip, #8]
	eor	r6, r6, r4
	vmov	r4, s13
	str	r6, [ip, #184]
	eor	fp, fp, r8
	str	fp, [ip, #8]
	vmov	r8, s4
	eor	r2, r2, r8
	eor	r3, r3, r2
	eor	r8, r10, r8
	eor	r10, r10, lr
	eor	fp, fp, r7
	eor	r9, r9, r10
	eor	r8, r8, r4
	eor	r5, r5, r10
	ldr	r4, [ip, #52]
	str	fp, [ip, #136]
	eor	r5, r5, r2
	eor	r1, r1, r4
	ldr	r2, [ip, #60]
	str	r1, [ip, #52]
	eor	r3, r3, r2
	ldr	r2, [ip, #188]
	str	r3, [ip, #60]
	eor	r3, r3, r2
	ldr	r2, [ip, #28]
	str	r3, [ip, #188]
	eor	r1, r1, lr
	str	r1, [ip, #180]
	eor	r8, r8, r2
	ldr	r2, [ip, #4]
	str	r8, [ip, #28]
	eor	r5, r5, r2
	vmov	r2, s2
	eor	r8, r8, r2
	str	r8, [ip, #156]
	ldr	r2, [ip, #20]
	str	r5, [ip, #4]
	eor	r9, r9, r2
	str	r9, [ip, #20]
	eor	r5, r5, r0
	ldr	r0, [ip, #148]
	str	r5, [ip, #132]
	eor	r9, r9, r0
	str	r9, [ip, #148]
	add	ip, ip, #192
	ldr	r5, [ip, #156]
	ldr	r4, [ip, #160]
	ldr	r8, [ip, #164]
	ldr	r9, [ip, #168]
	ldr	r10, [ip, #172]
	ldr	fp, [ip, #176]
	ldr	lr, [ip, #180]
	ldr	r2, [ip, #184]
	ldr	r0, [ip, #188]
	vmov	s6, r2
	vmov	s15, r8
	vmov	s4, fp
	vmov	s8, r0
	ldr	r7, [ip, #144]
	ldr	r1, [ip, #148]
	ldr	r3, [ip, #152]
	vmov	s0, r5
	ldr	r6, [ip, #136]
	eor	r5, lr, r1
	vmov	s9, r9
	ldr	fp, [ip, #4]
	vmov	s1, r5
	vmov	s7, r4
	vmov	s11, r3
	vmov	s2, r7
	eor	r5, r10, r7
	eor	r7, r4, r0
	vmov	s3, r5
	ldr	r5, [ip, #140]
	vmov	s5, r7
	vmov	s10, r5
	eor	r7, r10, r5
	eor	r7, r2, r7
	eor	r2, r4, r6
	eor	r4, r6, r0
	eor	r4, r4, lr
	eor	r0, r10, r1
	eor	r10, r9, r3
	ldr	r9, [ip, #128]
	eor	r4, r4, r8
	eor	r4, r4, r10
	eor	r4, r4, fp
	eor	fp, r5, r8
	vmov	r5, s5
	eor	r5, r9, r5
	str	r4, [ip, #4]
	vmov	s5, r5
	ldr	r5, [ip, #132]
	vmov	s14, fp
	eor	r4, r4, r5
	str	r4, [ip, #132]
	eor	r4, r6, r3
	vmov	r3, s4
	vmov	s12, r0
	eor	r0, r3, r5
	vmov	s13, r4
	eor	r0, r0, fp
	ldr	fp, [ip, #36]
	eor	r0, r0, r4
	vmov	r4, s3
	eor	r0, r0, r4
	eor	r0, r0, fp
	str	r0, [ip, #36]
	eor	r0, r0, r8
	str	r0, [ip, #164]
	eor	r8, r5, r10
	vmov	r0, s0
	eor	fp, r0, r3
	vmov	r3, s1
	eor	r8, r8, r3
	ldr	r0, [ip, #20]
	eor	r8, r8, r0
	eor	r0, r10, fp
	eor	fp, lr, fp
	str	r8, [ip, #20]
	vmov	s3, fp
	eor	r8, r8, r1
	eor	r2, r2, r0
	eor	r2, r2, r7
	eor	r0, r9, r0
	eor	r4, r0, r4
	ldr	fp, [ip, #0]
	str	r8, [ip, #148]
	eor	r1, r6, r1
	eor	r2, r2, fp
	str	r2, [ip, #0]
	eor	r2, r2, r9
	vmov	r8, s12
	ldr	fp, [ip, #28]
	eor	r10, r10, r8
	str	r2, [ip, #128]
	ldr	r2, [ip, #16]
	vmov	r9, s10
	eor	r4, r4, r2
	str	r4, [ip, #16]
	vmov	r2, s2
	eor	r4, r4, r2
	str	r4, [ip, #144]
	vmov	r4, s7
	eor	r2, r4, r2
	eor	r0, r2, r0
	eor	r10, r10, r2
	eor	r1, r1, r0
	eor	r0, r9, r0
	eor	r0, r0, r3
	ldr	r3, [ip, #32]
	ldr	r9, [ip, #56]
	eor	r0, r0, r3
	vmov	r3, s14
	str	r0, [ip, #32]
	eor	r0, r0, r4
	str	r0, [ip, #160]
	vmov	r0, s8
	eor	r4, r0, r3
	eor	r3, r6, r3
	eor	r10, r10, r4
	eor	r4, r5, r4
	eor	r10, r10, fp
	str	r10, [ip, #28]
	vmov	fp, s0
	eor	r5, fp, r5
	eor	r5, r5, r2
	eor	r10, r10, fp
	eor	r2, r0, r2
	str	r10, [ip, #156]
	vmov	r10, s13
	eor	fp, fp, r10
	eor	r10, lr, r10
	eor	r2, r2, r7
	vmov	lr, s5
	eor	r10, r10, lr
	ldr	r7, [ip, #48]
	eor	r10, r10, r9
	eor	r2, r2, r7
	str	r2, [ip, #48]
	vmov	r7, s4
	str	r10, [ip, #56]
	eor	r2, r2, r7
	str	r2, [ip, #176]
	vmov	r9, s6
	eor	r10, r10, r9
	vmov	r2, s9
	str	r10, [ip, #184]
	eor	r7, r2, r8
	eor	r8, r9, r8
	eor	r7, r7, r4
	eor	r9, r9, r4
	vmov	r4, s15
	eor	r4, r4, r8
	vmov	r10, s11
	eor	r8, r2, r8
	eor	r1, r1, r9
	eor	r5, r5, r8
	eor	r3, r3, r8
	eor	fp, fp, r4
	eor	r4, r10, r4
	ldr	r8, [ip, #40]
	eor	r4, r4, lr
	eor	r4, r4, r8
	str	r4, [ip, #40]
	eor	r4, r4, r2
	vmov	lr, s3
	ldr	r2, [ip, #60]
	eor	r7, r7, lr
	str	r4, [ip, #168]
	eor	lr, r9, lr
	eor	lr, lr, r2
	ldr	r2, [ip, #24]
	str	lr, [ip, #60]
	eor	fp, fp, r2
	eor	lr, lr, r0
	ldr	r2, [ip, #8]
	ldr	r0, [ip, #12]
	str	fp, [ip, #24]
	eor	r7, r7, r2
	eor	r1, r1, r0
	vmov	r0, s10
	str	r7, [ip, #8]
	str	lr, [ip, #188]
	eor	r7, r7, r6
	eor	fp, fp, r10
	str	fp, [ip, #152]
	str	r1, [ip, #12]
	eor	r1, r1, r0
	str	r1, [ip, #140]
	ldr	r0, [ip, #44]
	str	r7, [ip, #136]
	eor	r5, r5, r0
	ldr	r0, [ip, #172]
	str	r5, [ip, #44]
	eor	r5, r5, r0
	ldr	r0, [ip, #52]
	str	r5, [ip, #172]
	eor	r3, r3, r0
	ldr	r0, [ip, #180]
	str	r3, [ip, #52]
	eor	r3, r3, r0
	str	r3, [ip, #180]
	add	ip, ip, #64
	ldr	r6, [ip, #164]
	ldr	r7, [ip, #168]
	ldr	r8, [ip, #172]
	ldr	r9, [ip, #176]
	ldr	r10, [ip, #180]
	ldr	fp, [ip, #184]
	ldr	lr, [ip, #188]
	ldr	r2, [ip, #148]
	ldr	r3, [ip, #152]
	ldr	r4, [ip, #156]
	ldr	r5, [ip, #160]
	eor	r1, r4, r9
	vmov	s1, r9
	vmov	s10, r7
	eor	r0, fp, r2
	vmov	s4, r3
	vmov	s14, r6
	vmov	s5, r8
	vmov	s9, r5
	eor	r9, r8, r7
	vmov	s0, r0
	vmov	s8, r10
	eor	r0, r8, r3
	vmov	s2, r9
	eor	r9, r4, r8
	vmov	s3, r9
	eor	r8, r5, r10
	eor	r9, r7, r2
	eor	r4, r3, r10
	vmov	s15, r9
	eor	r10, r5, fp
	ldr	r5, [ip, #40]
	vmov	s6, r8
	ldr	r3, [ip, #128]
	eor	r8, lr, r6
	eor	r0, r0, r3
	vmov	s11, r10
	eor	r0, r0, r2
	eor	r0, r0, r8
	vmov	s7, r8
	eor	r0, r0, r10
	eor	r0, r0, r5
	ldr	r8, [ip, #144]
	str	r0, [ip, #40]
	eor	r0, r0, r7
	ldr	r7, [ip, #140]
	eor	r2, r8, r10
	ldr	r5, [ip, #136]
	eor	r10, r3, r1
	vmov	s12, r8
	vmov	r8, s2
	str	r0, [ip, #168]
	eor	r8, r8, r10
	ldr	r0, [ip, #132]
	vmov	s2, r8
	eor	r8, lr, r3
	vmov	s13, r8
	eor	r8, fp, r5
	eor	r10, r7, r10
	eor	r8, r8, r6
	eor	r6, fp, r0
	eor	fp, r0, r9
	eor	r8, r8, r9
	eor	r4, r4, fp
	ldr	r9, [ip, #20]
	eor	r6, r6, r7
	eor	r4, r4, r9
	str	r4, [ip, #20]
	ldr	r9, [ip, #148]
	eor	r6, r6, r1
	eor	r4, r4, r9
	str	r4, [ip, #148]
	vmov	r4, s5
	eor	r9, r4, r7
	eor	r8, r8, r9
	ldr	r7, [ip, #52]
	ldr	r4, [ip, #60]
	eor	r8, r8, r7
	str	r8, [ip, #52]
	vmov	r7, s8
	eor	r1, r9, r1
	eor	r8, r8, r7
	str	r8, [ip, #180]
	vmov	r8, s7
	eor	r7, r7, r8
	eor	r6, r6, r7
	eor	r6, r6, r4
	str	r6, [ip, #60]
	ldr	r4, [ip, #48]
	eor	r6, r6, lr
	eor	lr, lr, r9
	eor	lr, lr, r2
	str	r6, [ip, #188]
	vmov	r6, s12
	eor	lr, lr, r4
	str	lr, [ip, #48]
	eor	r2, fp, r2
	eor	fp, fp, r7
	vmov	r4, s1
	eor	lr, lr, r4
	str	lr, [ip, #176]
	eor	fp, fp, r1
	ldr	lr, [ip, #8]
	eor	r4, r4, r0
	eor	r4, r4, r6
	eor	r4, r4, r9
	eor	fp, fp, lr
	str	fp, [ip, #8]
	vmov	lr, s9
	eor	fp, fp, r5
	str	fp, [ip, #136]
	eor	r9, lr, r9
	vmov	fp, s4
	eor	r5, r5, fp
	vmov	lr, s10
	eor	r9, r9, r8
	eor	r8, r5, r8
	vmov	s1, r9
	vmov	r9, s11
	eor	lr, lr, r5
	eor	r9, r9, lr
	eor	r9, r9, r1
	eor	r7, r7, lr
	eor	r8, r8, r2
	ldr	r1, [ip, #0]
	ldr	lr, [ip, #4]
	eor	r8, r8, r10
	eor	r9, r9, r1
	vmov	r1, s3
	eor	r7, r7, lr
	str	r7, [ip, #4]
	ldr	lr, [ip, #12]
	eor	r2, r2, r1
	str	r9, [ip, #0]
	eor	r9, r9, r3
	vmov	r3, s13
	eor	r7, r7, r0
	ldr	r0, [ip, #140]
	eor	r8, r8, lr
	str	r7, [ip, #132]
	eor	r3, r3, r5
	str	r8, [ip, #12]
	eor	r8, r8, r0
	vmov	lr, s5
	vmov	r0, s6
	str	r9, [ip, #128]
	ldr	r9, [ip, #44]
	eor	r3, r3, r0
	eor	r2, r2, r9
	str	r2, [ip, #44]
	eor	r2, r2, lr
	str	r2, [ip, #172]
	vmov	r2, s0
	vmov	r9, s14
	str	r8, [ip, #140]
	eor	r5, r9, r5
	eor	r4, r4, r5
	eor	r2, r2, r5
	eor	r2, r2, r1
	ldr	r1, [ip, #56]
	eor	r3, r3, r1
	ldr	r1, [ip, #24]
	str	r3, [ip, #56]
	eor	r2, r2, r1
	ldr	r1, [ip, #36]
	str	r2, [ip, #24]
	eor	r2, r2, fp
	eor	fp, fp, r6
	eor	r4, r4, r1
	str	r4, [ip, #36]
	ldr	r1, [ip, #184]
	eor	r4, r4, r9
	eor	r3, r3, r1
	str	r4, [ip, #164]
	vmov	r1, s2
	str	r2, [ip, #152]
	eor	r1, r1, fp
	vmov	r2, s15
	str	r3, [ip, #184]
	eor	r2, r2, fp
	vmov	r3, s1
	eor	r3, r3, r2
	eor	r2, r2, r10
	eor	r2, r2, r0
	ldr	r0, [ip, #16]
	eor	r1, r1, r0
	ldr	r0, [ip, #28]
	str	r1, [ip, #16]
	eor	r3, r3, r0
	str	r3, [ip, #28]
	eor	r1, r1, r6
	ldr	r0, [ip, #156]
	str	r1, [ip, #144]
	eor	r3, r3, r0
	ldr	r0, [ip, #32]
	str	r3, [ip, #156]
	eor	r2, r2, r0
	str	r2, [ip, #32]
	vmov	r0, s9
	eor	r2, r2, r0
	str	r2, [ip, #160]
	add	ip, ip, #192
	ldr	r0, [ip, #168]
	ldr	r1, [ip, #172]
	ldr	r2, [ip, #176]
	ldr	r3, [ip, #180]
	ldr	r4, [ip, #184]
	ldr	r5, [ip, #188]
	ldr	fp, [ip, #152]
	ldr	r9, [ip, #156]
	ldr	lr, [ip, #160]
	vmov	s0, r4
	ldr	r8, [ip, #148]
	eor	r7, lr, r9
	eor	r7, r7, r8
	vmov	s1, r7
	eor	r7, fp, r0
	eor	r7, r7, r3
	vmov	s3, fp
	ldr	r6, [ip, #140]
	ldr	r10, [ip, #144]
	vmov	s2, r7
	eor	r7, r6, r1
	ldr	r4, [ip, #164]
	eor	fp, r0, r2
	vmov	s4, r2
	eor	r2, r3, fp
	eor	r2, r2, r7
	eor	fp, r9, fp
	vmov	s5, r2
	vmov	s6, r1
	eor	r2, r1, fp
	eor	r1, r10, fp
	vmov	s7, fp
	vmov	s8, r1
	eor	fp, r4, r8
	vmov	s9, r0
	eor	r1, r9, r0
	eor	r0, lr, r10
	vmov	s10, r7
	eor	r0, r7, r0
	eor	r7, r5, fp
	eor	r1, r1, r7
	eor	r2, r2, r7
	vmov	s11, r7
	eor	r1, r1, r0
	ldr	r7, [ip, #28]
	vmov	s12, lr
	eor	r1, r1, r7
	str	r1, [ip, #28]
	eor	r1, r1, r9
	str	r1, [ip, #156]
	vmov	r7, s0
	eor	lr, r7, r5
	eor	lr, lr, r3
	eor	lr, lr, r0
	ldr	r0, [ip, #48]
	eor	r9, r9, r6
	eor	lr, lr, r0
	vmov	r1, s4
	str	lr, [ip, #48]
	eor	lr, lr, r1
	str	lr, [ip, #176]
	eor	r9, r9, r1
	ldr	r7, [ip, #136]
	ldr	r0, [ip, #128]
	ldr	lr, [ip, #132]
	eor	r1, r7, r1
	vmov	s4, r1
	eor	r1, lr, r3
	eor	r2, r2, r1
	eor	r1, r4, r1
	ldr	r4, [ip, #8]
	eor	r9, r9, r1
	eor	r2, r2, r4
	str	r2, [ip, #8]
	eor	r2, r2, r7
	ldr	r4, [ip, #60]
	str	r2, [ip, #136]
	eor	r9, r9, r4
	str	r9, [ip, #60]
	eor	r9, r9, r5
	str	r9, [ip, #188]
	vmov	r2, s6
	eor	r9, r6, fp
	vmov	s13, fp
	eor	r4, r2, r8
	vmov	s14, r9
	vmov	fp, s9
	eor	r9, r7, fp
	eor	r9, r9, r5
	vmov	r5, s3
	eor	fp, r5, r0
	eor	r9, r9, fp
	eor	r9, r9, r1
	eor	r4, r4, fp
	vmov	r1, s8
	ldr	fp, [ip, #4]
	eor	r4, r4, r1
	eor	r9, r9, fp
	str	r9, [ip, #4]
	eor	r9, r9, lr
	str	r9, [ip, #132]
	ldr	r9, [ip, #16]
	vmov	fp, s4
	eor	r4, r4, r9
	str	r4, [ip, #16]
	eor	r4, r4, r10
	str	r4, [ip, #144]
	eor	r10, lr, r10
	vmov	r9, s7
	vmov	r4, s2
	eor	lr, lr, r9
	vmov	s2, lr
	eor	r4, r4, r10
	ldr	lr, [ip, #20]
	eor	fp, fp, r10
	eor	r4, r4, lr
	str	r4, [ip, #20]
	eor	r4, r4, r8
	str	r4, [ip, #148]
	vmov	r4, s0
	ldr	lr, [ip, #44]
	vmov	r8, s1
	eor	r10, r4, r10
	eor	r8, r8, r10
	eor	r8, r8, lr
	str	r8, [ip, #44]
	eor	r8, r8, r2
	str	r8, [ip, #172]
	vmov	r8, s12
	eor	r2, r5, r2
	eor	lr, r8, r5
	vmov	r5, s10
	eor	r5, lr, r5
	eor	lr, r0, lr
	vmov	r0, s11
	eor	r0, lr, r0
	eor	r9, r9, r0
	eor	r9, r9, r10
	ldr	r10, [ip, #12]
	eor	lr, r3, lr
	eor	r9, r9, r10
	str	r9, [ip, #12]
	eor	r9, r9, r6
	vmov	r6, s14
	eor	r6, r6, lr
	eor	r6, r6, r1
	ldr	r1, [ip, #32]
	eor	lr, r7, lr
	eor	r6, r6, r1
	str	r6, [ip, #32]
	eor	r6, r6, r8
	str	r9, [ip, #140]
	eor	r0, r4, r0
	ldr	r1, [ip, #40]
	str	r6, [ip, #160]
	eor	r0, r0, r1
	eor	fp, fp, r5
	str	r0, [ip, #40]
	vmov	r1, s9
	eor	r0, r0, r1
	str	r0, [ip, #168]
	ldr	r0, [ip, #56]
	eor	r7, r4, r7
	eor	lr, lr, r0
	str	lr, [ip, #56]
	eor	lr, lr, r4
	vmov	r0, s2
	eor	r0, r0, r7
	ldr	r4, [ip, #36]
	vmov	r1, s13
	eor	fp, fp, r4
	eor	r1, r1, r7
	vmov	r4, s5
	str	lr, [ip, #184]
	eor	r0, r0, r5
	eor	r4, r4, r1
	eor	r2, r2, r1
	ldr	r1, [ip, #52]
	str	fp, [ip, #36]
	eor	r4, r4, r1
	str	r4, [ip, #52]
	ldr	r1, [ip, #24]
	eor	r4, r4, r3
	eor	r2, r2, r1
	ldr	r1, [ip, #0]
	str	r2, [ip, #24]
	eor	r0, r0, r1
	str	r0, [ip, #0]
	ldr	r1, [ip, #128]
	str	r4, [ip, #180]
	eor	r0, r0, r1
	str	r0, [ip, #128]
	vmov	r0, s3
	eor	r2, r2, r0
	ldr	r0, [ip, #164]
	str	r2, [ip, #152]
	eor	fp, fp, r0
	str	fp, [ip, #164]
	add	ip, ip, #64
	ldr	r9, [ip, #136]
	ldr	r10, [ip, #140]
	ldr	fp, [ip, #144]
	ldr	lr, [ip, #148]
	ldr	r2, [ip, #152]
	ldr	r6, [ip, #156]
	ldr	r0, [ip, #160]
	ldr	r7, [ip, #164]
	ldr	r1, [ip, #168]
	ldr	r5, [ip, #172]
	ldr	r4, [ip, #176]
	vmov	s1, r10
	ldr	r10, [ip, #184]
	ldr	r3, [ip, #188]
	vmov	s0, r4
	ldr	r4, [ip, #180]
	vmov	s2, r10
	ldr	r8, [ip, #132]
	eor	r10, r0, fp
	vmov	s3, r0
	eor	r0, r2, r9
	eor	r0, r0, r5
	vmov	s4, r9
	eor	r9, r1, r4
	vmov	s6, r9
	eor	r9, r6, r8
	vmov	s5, r0
	vmov	s7, r2
	eor	r2, r3, r4
	vmov	s8, r4
	eor	r0, r7, lr
	eor	r9, r9, lr
	vmov	r4, s2
	vmov	s9, r3
	eor	r3, r4, r10
	ldr	r4, [ip, #44]
	eor	r9, r9, r3
	eor	r9, r9, r4
	str	r9, [ip, #44]
	eor	r9, r9, r5
	eor	r4, r5, lr
	str	r9, [ip, #172]
	eor	r4, r4, fp
	vmov	s10, r4
	vmov	r9, s1
	eor	r4, r9, r0
	eor	r4, r4, r10
	vmov	s11, r4
	eor	r4, r9, r5
	eor	r2, r2, r4
	eor	r2, r2, r3
	ldr	r3, [ip, #48]
	eor	r2, r2, r3
	vmov	r3, s0
	str	r2, [ip, #48]
	eor	r2, r2, r3
	str	r2, [ip, #176]
	eor	r2, r6, r9
	eor	r2, r2, r7
	vmov	s12, r2
	eor	r2, r8, r3
	vmov	s13, r2
	vmov	r2, s7
	eor	r3, r2, r8
	eor	r3, r3, fp
	vmov	fp, s6
	eor	r3, r3, fp
	ldr	fp, [ip, #20]
	eor	r9, r6, r1
	eor	r3, r3, fp
	str	r3, [ip, #20]
	eor	r3, r3, lr
	str	r3, [ip, #148]
	eor	r3, r8, r1
	vmov	fp, s9
	eor	r3, r3, fp
	vmov	lr, s2
	eor	r8, lr, r0
	vmov	r1, s5
	eor	r3, r3, r7
	vmov	s5, r3
	eor	r3, fp, r9
	eor	r0, r0, r3
	ldr	lr, [ip, #24]
	eor	r1, r1, r8
	eor	r1, r1, lr
	str	r1, [ip, #24]
	eor	r1, r1, r2
	str	r1, [ip, #152]
	eor	r1, r10, r4
	vmov	lr, s4
	eor	r4, lr, r4
	eor	r5, r5, r0
	eor	r1, r1, r0
	ldr	r0, [ip, #28]
	eor	r1, r1, r0
	str	r1, [ip, #28]
	eor	r1, r1, r6
	vmov	r0, s0
	str	r1, [ip, #156]
	eor	r1, r0, r9
	eor	r0, r0, r8
	vmov	s0, r9
	eor	r0, r0, r4
	vmov	r6, s6
	eor	r0, r0, r6
	vmov	r6, s13
	eor	r4, r6, r4
	ldr	r9, [ip, #52]
	eor	r4, r2, r4
	eor	r0, r0, r9
	vmov	r9, s8
	str	r0, [ip, #52]
	eor	r0, r0, r9
	str	r0, [ip, #180]
	eor	r0, r9, r6
	eor	r6, r10, r6
	eor	r6, r6, r3
	vmov	r3, s12
	eor	r5, r5, r0
	eor	r3, r3, r0
	ldr	r0, [ip, #36]
	eor	r10, r10, r4
	eor	r10, r10, r0
	str	r10, [ip, #36]
	eor	r10, r10, r7
	ldr	r0, [ip, #8]
	str	r10, [ip, #164]
	eor	r5, r5, r0
	str	r5, [ip, #8]
	ldr	r0, [ip, #60]
	eor	r5, r5, lr
	eor	r3, r3, r0
	str	r3, [ip, #60]
	eor	r3, r3, fp
	vmov	r0, s3
	str	r3, [ip, #188]
	ldr	r3, [ip, #128]
	str	r5, [ip, #136]
	eor	r2, r2, r3
	vmov	r5, s10
	eor	r5, r5, r2
	eor	r9, r9, r2
	eor	r2, r2, r8
	eor	fp, r0, fp
	vmov	r7, s11
	eor	r7, r7, r9
	eor	lr, lr, r9
	eor	r6, r6, r2
	eor	fp, fp, r2
	ldr	r2, [ip, #32]
	eor	r7, r7, r1
	eor	r7, r7, r2
	eor	r5, r5, r1
	ldr	r1, [ip, #16]
	str	r7, [ip, #32]
	eor	r5, r5, r1
	vmov	r1, s5
	eor	r1, r1, lr
	eor	r7, r7, r0
	str	r5, [ip, #16]
	ldr	r2, [ip, #56]
	eor	lr, r0, lr
	eor	lr, lr, r2
	str	lr, [ip, #56]
	vmov	r2, s2
	eor	lr, lr, r2
	eor	r2, r0, r2
	vmov	r8, s0
	eor	r2, r2, r8
	eor	r2, r2, r4
	ldr	r4, [ip, #144]
	ldr	r0, [ip, #12]
	eor	r5, r5, r4
	eor	r6, r6, r0
	ldr	r4, [ip, #40]
	str	lr, [ip, #184]
	eor	fp, fp, r4
	ldr	r4, [ip, #0]
	str	r5, [ip, #144]
	eor	r2, r2, r4
	str	r2, [ip, #0]
	eor	r2, r2, r3
	ldr	r4, [ip, #4]
	str	fp, [ip, #40]
	eor	r1, r1, r4
	ldr	r4, [ip, #168]
	str	r1, [ip, #4]
	eor	fp, fp, r4
	str	fp, [ip, #168]
	str	r2, [ip, #128]
	str	r6, [ip, #12]
	vmov	r0, s1
	eor	r6, r6, r0
	ldr	r0, [ip, #132]
	str	r7, [ip, #160]
	eor	r1, r1, r0
	str	r6, [ip, #140]
	str	r1, [ip, #132]
	add	ip, ip, #192
	ldr	r7, [ip, #128]
	ldr	r8, [ip, #132]
	ldr	r9, [ip, #136]
	ldr	r10, [ip, #140]
	ldr	fp, [ip, #144]
	ldr	lr, [ip, #148]
	ldr	r0, [ip, #152]
	ldr	r1, [ip, #156]
	ldr	r2, [ip, #160]
	ldr	r3, [ip, #164]
	ldr	r6, [ip, #168]
	vmov	s0, fp
	ldr	fp, [ip, #172]
	eor	r4, r8, r6
	eor	r4, r4, r1
	vmov	s1, r1
	ldr	r5, [ip, #56]
	vmov	s3, r2
	eor	r1, r2, r9
	vmov	s2, r9
	vmov	s4, r0
	eor	r2, r7, r0
	eor	r0, r7, r6
	vmov	s5, r7
	ldr	r7, [ip, #176]
	vmov	s7, r0
	vmov	s6, r7
	ldr	r7, [ip, #180]
	ldr	r0, [ip, #184]
	ldr	r9, [ip, #188]
	vmov	s8, r4
	eor	r4, r8, r9
	vmov	s9, r4
	vmov	s11, r6
	eor	r4, r3, r10
	vmov	s10, r10
	eor	r10, fp, r6
	eor	r6, r0, r10
	eor	r2, r2, r6
	eor	r2, r2, r1
	eor	r2, r2, r5
	str	r2, [ip, #56]
	eor	r2, r2, r0
	str	r2, [ip, #184]
	eor	r2, r7, lr
	eor	r2, r2, r4
	eor	r1, r10, r1
	eor	r2, r2, r1
	ldr	r5, [ip, #52]
	vmov	s13, fp
	eor	r2, r2, r5
	eor	r5, fp, r4
	str	r2, [ip, #52]
	eor	r2, r2, r7
	str	r2, [ip, #180]
	eor	r4, r9, r4
	eor	r2, r9, lr
	vmov	s12, r2
	vmov	r2, s8
	vmov	s8, r10
	ldr	fp, [ip, #60]
	eor	r2, r2, r4
	eor	r2, r2, fp
	str	r2, [ip, #60]
	eor	r2, r2, r9
	str	r2, [ip, #188]
	eor	r1, r4, r1
	vmov	r10, s0
	ldr	r2, [ip, #28]
	eor	r4, r10, r4
	eor	r1, r1, r2
	vmov	r2, s1
	str	r1, [ip, #28]
	eor	r1, r1, r2
	str	r1, [ip, #156]
	eor	r2, r7, r2
	eor	r7, r7, r8
	vmov	r1, s7
	eor	r7, r7, r1
	ldr	r9, [ip, #20]
	ldr	fp, [ip, #48]
	eor	r7, r7, r9
	str	r7, [ip, #20]
	eor	r7, r7, lr
	eor	lr, lr, r2
	str	r7, [ip, #148]
	vmov	r7, s9
	eor	r2, r3, r2
	eor	r2, r2, r7
	eor	r2, r2, r1
	ldr	r1, [ip, #4]
	eor	r7, r6, r7
	eor	r2, r2, r1
	str	r2, [ip, #4]
	eor	r2, r2, r8
	vmov	r1, s6
	str	r2, [ip, #132]
	eor	r2, r1, r10
	eor	r2, r2, r5
	eor	r2, r2, fp
	str	r2, [ip, #48]
	eor	r2, r2, r1
	str	r2, [ip, #176]
	eor	r5, r0, r5
	vmov	r9, s11
	eor	r0, r0, r9
	ldr	r2, [ip, #24]
	eor	r0, r0, r4
	eor	r5, r5, r2
	eor	r4, r4, lr
	eor	r7, r10, r7
	eor	lr, r3, lr
	str	r5, [ip, #24]
	vmov	r2, s4
	eor	r5, r5, r2
	eor	r2, r1, r2
	str	r5, [ip, #152]
	eor	lr, lr, r7
	ldr	r5, [ip, #44]
	eor	r1, r1, r8
	eor	lr, lr, r5
	vmov	fp, s8
	eor	r1, r1, fp
	eor	fp, fp, r2
	vmov	r5, s13
	str	lr, [ip, #44]
	eor	lr, lr, r5
	str	lr, [ip, #172]
	vmov	lr, s3
	eor	r2, lr, r2
	eor	r8, r8, r2
	eor	r8, r8, r6
	ldr	r6, [ip, #0]
	eor	fp, fp, r4
	eor	r8, r8, r6
	ldr	r6, [ip, #16]
	str	r8, [ip, #0]
	eor	r1, r1, r6
	str	r1, [ip, #16]
	vmov	r6, s5
	eor	r8, r8, r6
	eor	r6, r6, r2
	eor	r5, r5, r6
	vmov	r6, s12
	eor	r1, r1, r10
	str	r1, [ip, #144]
	ldr	r1, [ip, #8]
	str	r8, [ip, #128]
	eor	fp, fp, r1
	eor	r6, r6, r5
	eor	r4, r4, r5
	ldr	r5, [ip, #32]
	str	fp, [ip, #8]
	eor	r4, r4, r5
	str	r4, [ip, #32]
	ldr	r5, [ip, #40]
	eor	r4, r4, lr
	eor	r6, r6, r5
	vmov	r5, s2
	eor	r2, r5, r2
	str	r6, [ip, #40]
	eor	r6, r6, r9
	eor	fp, fp, r5
	str	r4, [ip, #160]
	str	r6, [ip, #168]
	eor	r0, r0, r2
	vmov	r1, s10
	eor	r2, r1, r2
	str	fp, [ip, #136]
	eor	r2, r2, r7
	ldr	r4, [ip, #36]
	eor	r2, r2, r4
	ldr	r4, [ip, #12]
	str	r2, [ip, #36]
	eor	r2, r2, r3
	eor	r0, r0, r4
	str	r0, [ip, #12]
	eor	r0, r0, r1
	str	r2, [ip, #164]
	str	r0, [ip, #140]
	add	ip, ip, #64
	ldr	r1, [ip, #144]
	ldr	r2, [ip, #148]
	ldr	r3, [ip, #152]
	ldr	r4, [ip, #156]
	ldr	r5, [ip, #160]
	ldr	r6, [ip, #164]
	ldr	r7, [ip, #168]
	ldr	r8, [ip, #172]
	ldr	r9, [ip, #176]
	ldr	r10, [ip, #180]
	ldr	fp, [ip, #184]
	ldr	lr, [ip, #188]
	vmov	s0, r4
	vmov	s1, r7
	eor	r7, r10, r2
	vmov	s3, r7
	vmov	s2, r10
	ldr	r10, [ip, #132]
	ldr	r7, [ip, #136]
	ldr	r0, [ip, #140]
	vmov	s5, r7
	vmov	s4, r10
	ldr	r4, [ip, #40]
	eor	r7, r9, r3
	vmov	s6, r9
	ldr	r10, [ip, #128]
	vmov	s7, r5
	eor	r9, r5, r7
	vmov	s8, r6
	eor	r5, r6, r0
	eor	r6, fp, r9
	vmov	s9, r6
	vmov	s10, r1
	eor	r6, r1, r5
	eor	r1, r8, r10
	eor	r1, r1, r2
	vmov	s11, r2
	eor	r2, r10, r9
	eor	r9, lr, r9
	eor	r1, r1, r9
	eor	r1, r1, r4
	vmov	s12, r2
	vmov	s13, lr
	vmov	r4, s1
	str	r1, [ip, #40]
	eor	r1, r1, r4
	str	r1, [ip, #168]
	eor	r1, fp, r4
	vmov	r2, s5
	eor	r1, r1, r2
	eor	r1, r1, r6
	eor	r1, r1, r9
	ldr	lr, [ip, #12]
	eor	r1, r1, lr
	str	r1, [ip, #12]
	eor	r1, r1, r0
	str	r1, [ip, #140]
	vmov	r1, s4
	eor	lr, r8, r6
	vmov	s14, lr
	eor	lr, r1, r4
	eor	r4, r8, r4
	eor	r7, r4, r7
	eor	r7, r7, r6
	eor	r6, fp, r10
	vmov	s1, r7
	eor	r7, r2, r4
	eor	r0, r1, r0
	eor	r0, r0, r7
	eor	r0, r0, r9
	vmov	r9, s7
	eor	r7, r9, r7
	eor	r6, r6, r3
	eor	r6, r6, r7
	eor	r4, r1, r4
	vmov	r2, s9
	eor	r2, r2, r4
	ldr	r9, [ip, #0]
	eor	r7, r5, r7
	eor	r2, r2, r9
	str	r2, [ip, #0]
	eor	r2, r2, r10
	str	r2, [ip, #128]
	ldr	r2, [ip, #56]
	eor	r10, r10, lr
	eor	r6, r6, r2
	vmov	r2, s3
	str	r6, [ip, #56]
	eor	r6, r6, fp
	str	r6, [ip, #184]
	eor	r2, r2, r7
	ldr	r6, [ip, #52]
	vmov	r9, s2
	eor	r2, r2, r6
	vmov	r6, s13
	str	r2, [ip, #52]
	eor	r2, r2, r9
	str	r2, [ip, #180]
	ldr	r2, [ip, #28]
	eor	r7, r6, r7
	eor	r7, r7, r2
	str	r7, [ip, #28]
	vmov	r2, s0
	eor	r7, r7, r2
	str	r7, [ip, #156]
	vmov	r7, s10
	eor	r1, fp, r7
	eor	fp, r8, fp
	eor	r2, r6, r2
	eor	fp, fp, r5
	eor	r5, r5, r2
	eor	r2, r9, r2
	eor	r0, r0, r1
	ldr	r7, [ip, #36]
	eor	r5, r5, lr
	eor	r0, r0, r7
	ldr	r7, [ip, #24]
	str	r0, [ip, #36]
	eor	fp, fp, r7
	str	fp, [ip, #24]
	eor	fp, fp, r3
	ldr	r3, [ip, #60]
	str	fp, [ip, #152]
	eor	r5, r5, r3
	str	r5, [ip, #60]
	eor	r5, r5, r6
	vmov	r3, s8
	eor	r0, r0, r3
	str	r0, [ip, #164]
	str	r5, [ip, #188]
	eor	r9, r9, r10
	ldr	r0, [ip, #20]
	vmov	r5, s12
	eor	r9, r9, r0
	vmov	r0, s11
	str	r9, [ip, #20]
	eor	r9, r9, r0
	eor	r0, r0, r2
	eor	r2, r3, r2
	eor	r3, r3, r4
	vmov	r6, s1
	eor	r3, r3, r0
	eor	r3, r3, r1
	str	r9, [ip, #148]
	eor	r2, r2, r10
	ldr	r1, [ip, #4]
	eor	r5, r5, r0
	eor	r2, r2, r1
	eor	r6, r6, r0
	vmov	r0, s6
	vmov	r7, s14
	eor	r5, r5, r7
	eor	r4, r0, r4
	ldr	r1, [ip, #16]
	str	r2, [ip, #4]
	eor	r4, r4, r1
	ldr	r1, [ip, #44]
	str	r4, [ip, #16]
	eor	r3, r3, r1
	str	r3, [ip, #44]
	eor	r3, r3, r8
	vmov	r1, s4
	eor	r2, r2, r1
	vmov	r1, s10
	eor	r4, r4, r1
	ldr	r1, [ip, #32]
	eor	r7, r0, r7
	eor	r5, r5, r1
	ldr	r1, [ip, #8]
	str	r3, [ip, #172]
	eor	r6, r6, r1
	str	r2, [ip, #132]
	str	r4, [ip, #144]
	str	r6, [ip, #8]
	vmov	r1, s7
	str	r5, [ip, #32]
	eor	r5, r5, r1
	ldr	r1, [ip, #48]
	str	r5, [ip, #160]
	eor	r7, r7, r1
	str	r7, [ip, #48]
	eor	r7, r7, r0
	vmov	r0, s5
	eor	r6, r6, r0
	str	r7, [ip, #176]
	str	r6, [ip, #136]
	add	ip, ip, #192
	ldr	r0, [ip, #172]
	ldr	r1, [ip, #176]
	ldr	r2, [ip, #180]
	ldr	r3, [ip, #184]
	ldr	r4, [ip, #188]
	ldr	r5, [ip, #136]
	ldr	r6, [ip, #140]
	ldr	r7, [ip, #144]
	ldr	r8, [ip, #148]
	ldr	r9, [ip, #152]
	ldr	r10, [ip, #156]
	ldr	fp, [ip, #160]
	ldr	lr, [ip, #164]
	vmov	s2, r4
	vmov	s0, r2
	vmov	s1, r5
	ldr	r4, [ip, #128]
	eor	r5, r1, r0
	vmov	s3, r4
	vmov	s4, r0
	ldr	r4, [ip, #132]
	ldr	r2, [ip, #168]
	vmov	s5, r10
	eor	r0, r6, r10
	eor	r10, r3, r4
	vmov	s6, r4
	eor	r4, fp, r9
	eor	r4, r4, r5
	vmov	s8, r5
	vmov	s7, r4
	vmov	s9, fp
	eor	r5, fp, r6
	eor	fp, r1, r8
	vmov	s10, fp
	eor	fp, r7, r3
	eor	r4, lr, r3
	vmov	s11, r3
	eor	r3, lr, r2
	eor	fp, fp, r1
	eor	r1, r3, r0
	eor	fp, fp, r3
	vmov	s12, r10
	eor	r1, r1, r10
	ldr	r10, [ip, #60]
	vmov	s13, lr
	eor	r1, r1, r10
	str	r1, [ip, #60]
	vmov	r10, s2
	eor	r1, r1, r10
	str	r1, [ip, #188]
	vmov	r1, s4
	eor	lr, r1, r0
	ldr	r1, [ip, #24]
	eor	r4, r4, lr
	eor	r4, r4, r1
	str	r4, [ip, #24]
	eor	r4, r4, r9
	vmov	r1, s8
	str	r4, [ip, #152]
	eor	r4, r6, r1
	eor	r1, r8, r1
	eor	r9, r10, r9
	eor	r5, r5, r1
	vmov	s8, r1
	vmov	s14, r8
	vmov	r1, s9
	eor	r8, r1, r9
	ldr	r1, [ip, #12]
	eor	fp, fp, r8
	eor	fp, fp, r1
	str	fp, [ip, #12]
	eor	fp, fp, r6
	vmov	r1, s1
	eor	r6, r1, r3
	str	fp, [ip, #140]
	vmov	fp, s5
	eor	r5, r5, r6
	ldr	r1, [ip, #52]
	eor	r3, fp, r3
	eor	r5, r5, r1
	str	r5, [ip, #52]
	vmov	r1, s0
	eor	r5, r5, r1
	str	r5, [ip, #180]
	eor	r5, r8, r6
	eor	r5, r5, lr
	vmov	lr, s3
	eor	r8, lr, r8
	ldr	lr, [ip, #28]
	eor	r0, r0, r8
	eor	r5, r5, lr
	str	r5, [ip, #28]
	eor	r5, r5, fp
	str	r5, [ip, #156]
	vmov	r5, s10
	eor	r5, r5, r8
	ldr	lr, [ip, #40]
	eor	r5, r5, lr
	str	r5, [ip, #40]
	eor	r5, r5, r2
	str	r5, [ip, #168]
	eor	r5, r7, r1
	eor	r1, r10, r1
	eor	r1, r1, r3
	eor	r3, r9, r3
	eor	r9, r7, r9
	eor	r9, r9, r6
	vmov	r6, s13
	eor	r10, r6, r10
	eor	r10, r10, fp
	vmov	fp, s12
	eor	r9, r9, fp
	eor	r10, r10, fp
	eor	r9, r9, r4
	ldr	fp, [ip, #36]
	vmov	lr, s8
	eor	r9, r9, fp
	ldr	fp, [ip, #4]
	str	r9, [ip, #36]
	eor	r9, r9, r6
	str	r9, [ip, #164]
	eor	r1, r1, fp
	eor	r6, r6, r5
	eor	r6, r6, r4
	str	r1, [ip, #4]
	vmov	r9, s6
	eor	r1, r1, r9
	str	r1, [ip, #132]
	ldr	r1, [ip, #48]
	eor	r9, r2, r9
	eor	r6, r6, r1
	ldr	r1, [ip, #176]
	str	r6, [ip, #48]
	eor	r6, r6, r1
	str	r6, [ip, #176]
	vmov	r1, s11
	vmov	r6, s14
	eor	fp, r6, r5
	eor	r5, r5, lr
	eor	r2, r1, r2
	vmov	r4, s7
	eor	r4, r4, r2
	eor	r0, r0, r5
	eor	r3, r3, r5
	ldr	r5, [ip, #32]
	eor	lr, lr, r9
	eor	r0, r0, r5
	ldr	r5, [ip, #8]
	str	r0, [ip, #32]
	eor	r3, r3, r5
	vmov	r5, s9
	eor	r0, r0, r5
	str	r0, [ip, #160]
	eor	r10, r10, fp
	ldr	r0, [ip, #44]
	str	r3, [ip, #8]
	eor	r10, r10, r0
	vmov	r0, s3
	eor	fp, r0, fp
	str	r10, [ip, #44]
	eor	fp, fp, r9
	ldr	r5, [ip, #20]
	eor	fp, fp, r5
	vmov	r5, s1
	eor	r3, r3, r5
	str	r3, [ip, #136]
	str	fp, [ip, #20]
	ldr	r3, [ip, #16]
	eor	fp, fp, r6
	eor	lr, lr, r3
	vmov	r3, s4
	str	lr, [ip, #16]
	eor	r10, r10, r3
	eor	r5, r5, r3
	eor	r5, r5, r8
	eor	lr, lr, r7
	eor	r5, r5, r2
	ldr	r2, [ip, #56]
	str	fp, [ip, #148]
	eor	r5, r5, r2
	str	r5, [ip, #56]
	eor	r5, r5, r1
	ldr	r1, [ip, #0]
	str	r10, [ip, #172]
	eor	r4, r4, r1
	str	r4, [ip, #0]
	eor	r4, r4, r0
	str	lr, [ip, #144]
	str	r5, [ip, #184]
	str	r4, [ip, #128]
	add	ip, ip, #64
	ldr	r1, [ip, #160]
	ldr	r2, [ip, #164]
	ldr	r3, [ip, #168]
	ldr	r4, [ip, #172]
	ldr	r5, [ip, #176]
	ldr	r6, [ip, #180]
	ldr	r7, [ip, #184]
	ldr	r8, [ip, #188]
	ldr	r10, [ip, #132]
	ldr	fp, [ip, #136]
	ldr	lr, [ip, #140]
	ldr	r9, [ip, #128]
	vmov	s4, r3
	vmov	s1, r5
	vmov	s0, r9
	ldr	r9, [ip, #144]
	ldr	r5, [ip, #148]
	eor	r3, r4, r2
	vmov	s2, r5
	vmov	s3, r10
	ldr	r0, [ip, #156]
	eor	r3, r3, r7
	eor	r3, r3, r0
	ldr	r5, [ip, #152]
	ldr	r10, [ip, #24]
	eor	r3, r3, lr
	eor	r3, r3, r10
	str	r3, [ip, #24]
	eor	r3, r3, r5
	str	r3, [ip, #152]
	eor	r3, r5, r8
	vmov	s5, r1
	eor	r5, r5, r1
	ldr	r10, [ip, #4]
	eor	r1, r6, r8
	vmov	s6, r6
	eor	r6, r9, r3
	vmov	s7, r9
	eor	r9, r4, fp
	vmov	s8, r9
	vmov	s10, r3
	vmov	s9, fp
	vmov	r9, s4
	eor	fp, r2, r9
	vmov	s11, lr
	vmov	r3, s3
	eor	lr, r3, r9
	eor	r9, r2, r8
	vmov	s12, r2
	eor	r2, r0, fp
	eor	r1, r1, r2
	eor	r1, r1, r10
	str	r1, [ip, #4]
	eor	r1, r1, r3
	eor	r3, r3, r7
	str	r1, [ip, #132]
	vmov	r1, s1
	eor	r10, r4, r1
	eor	r5, r5, r10
	vmov	s3, r5
	vmov	r5, s11
	eor	r4, r5, r2
	eor	r6, r6, r3
	eor	r9, r9, r3
	eor	r3, r3, r4
	vmov	s13, r4
	ldr	r4, [ip, #60]
	eor	r3, r3, r4
	vmov	r4, s10
	str	r3, [ip, #60]
	eor	r3, r3, r8
	str	r3, [ip, #188]
	vmov	r3, s5
	eor	r8, r3, r4
	eor	r4, r10, r4
	eor	r4, r4, r2
	vmov	s10, r7
	eor	r2, r1, r7
	vmov	r7, s7
	eor	r2, r2, r7
	eor	r2, r2, fp
	eor	r2, r2, r8
	vmov	s14, r8
	ldr	r8, [ip, #12]
	ldr	r3, [ip, #48]
	eor	r2, r2, r8
	str	r2, [ip, #12]
	eor	r2, r2, r5
	str	r2, [ip, #140]
	eor	r5, r5, r10
	vmov	r2, s2
	eor	r10, r2, r10
	eor	r10, r10, lr
	ldr	r8, [ip, #16]
	eor	r10, r10, r8
	str	r10, [ip, #16]
	eor	r10, r10, r7
	str	r10, [ip, #144]
	vmov	r8, s6
	eor	r7, r8, r7
	vmov	r10, s12
	eor	r8, r10, r7
	eor	r7, r2, r7
	eor	r8, r8, r5
	eor	r8, r8, r3
	str	r8, [ip, #48]
	eor	r8, r8, r1
	ldr	r3, [ip, #8]
	eor	r4, r4, r7
	eor	r4, r4, r3
	eor	r1, r1, r2
	str	r8, [ip, #176]
	vmov	r3, s9
	str	r4, [ip, #8]
	eor	r4, r4, r3
	str	r4, [ip, #136]
	eor	r3, r3, r5
	eor	fp, fp, r3
	ldr	r3, [ip, #36]
	eor	r6, r6, fp
	eor	r6, r6, r3
	eor	r3, r0, r7
	str	r6, [ip, #36]
	eor	r6, r6, r10
	str	r6, [ip, #164]
	vmov	r4, s0
	eor	r7, r4, r7
	ldr	r6, [ip, #44]
	eor	r9, r9, r3
	eor	r9, r9, r6
	eor	r7, r7, lr
	ldr	r6, [ip, #20]
	str	r9, [ip, #44]
	eor	r7, r7, r6
	str	r7, [ip, #20]
	ldr	r6, [ip, #172]
	eor	r7, r7, r2
	eor	r9, r9, r6
	str	r7, [ip, #148]
	str	r9, [ip, #172]
	vmov	r6, s5
	eor	r2, r6, r2
	ldr	r7, [ip, #52]
	eor	r2, r2, fp
	eor	r2, r2, r7
	str	r2, [ip, #52]
	vmov	r7, s6
	eor	r2, r2, r7
	str	r2, [ip, #180]
	vmov	r7, s8
	vmov	r2, s14
	eor	r8, r2, r7
	eor	r2, r4, r2
	vmov	r9, s13
	eor	r8, r8, r9
	ldr	r9, [ip, #28]
	eor	r5, r5, r2
	eor	r8, r8, r9
	str	r8, [ip, #28]
	eor	r8, r8, r0
	eor	r5, r5, r3
	eor	r1, r1, r2
	eor	r7, r2, r7
	ldr	r0, [ip, #40]
	str	r8, [ip, #156]
	eor	r1, r1, r0
	ldr	r0, [ip, #32]
	str	r1, [ip, #40]
	eor	r5, r5, r0
	str	r5, [ip, #32]
	eor	r5, r5, r6
	vmov	r0, s4
	eor	r1, r1, r0
	str	r1, [ip, #168]
	vmov	r1, s10
	eor	r0, r0, r1
	vmov	r2, s3
	str	r5, [ip, #160]
	eor	r7, r7, r0
	eor	r2, r2, r0
	ldr	r0, [ip, #56]
	eor	r7, r7, r0
	str	r7, [ip, #56]
	ldr	r0, [ip, #0]
	eor	r7, r7, r1
	eor	r2, r2, r0
	str	r2, [ip, #0]
	eor	r2, r2, r4
	str	r7, [ip, #184]
	str	r2, [ip, #128]
	add	ip, ip, #192
	ldr	r0, [ip, #160]
	ldr	r1, [ip, #164]
	ldr	r2, [ip, #168]
	ldr	r3, [ip, #172]
	ldr	r4, [ip, #176]
	ldr	r5, [ip, #180]
	ldr	r6, [ip, #184]
	ldr	r7, [ip, #188]
	vmov	s0, r4
	vmov	s1, r3
	ldr	r8, [ip, #136]
	ldr	r10, [ip, #140]
	ldr	r4, [ip, #144]
	ldr	fp, [ip, #148]
	ldr	r3, [ip, #152]
	vmov	s10, r6
	vmov	s3, r1
	ldr	lr, [ip, #44]
	vmov	s9, r0
	vmov	s2, r3
	ldr	r3, [ip, #156]
	vmov	s4, r10
	vmov	s13, r2
	vmov	s5, r8
	eor	r9, r10, r1
	eor	r10, r8, r9
	eor	r8, r0, r10
	eor	r0, r6, r4
	vmov	s6, r8
	eor	r8, r6, r5
	vmov	s7, r8
	eor	r6, r7, r0
	eor	r8, r5, r3
	eor	r10, r7, r10
	vmov	s11, r6
	ldr	r6, [ip, #128]
	ldr	r5, [ip, #132]
	ldr	r1, [ip, #4]
	vmov	s8, r3
	eor	r3, r7, fp
	eor	r0, r3, r0
	vmov	s12, r3
	eor	r3, r5, r2
	eor	r2, r6, r8
	eor	r8, r3, r8
	eor	r0, r0, r8
	eor	r0, r0, lr
	ldr	lr, [ip, #60]
	str	r0, [ip, #44]
	eor	r8, r9, r8
	eor	r9, r4, r9
	eor	r8, r8, lr
	str	r8, [ip, #60]
	eor	r8, r8, r7
	eor	r7, r7, r9
	vmov	lr, s1
	str	r8, [ip, #188]
	eor	r0, r0, lr
	str	r0, [ip, #172]
	vmov	r0, s2
	eor	r8, r0, r9
	eor	r9, r9, r2
	eor	r2, r3, r2
	eor	r10, r10, r2
	eor	r10, r10, r1
	ldr	r1, [ip, #20]
	eor	r2, r0, r2
	eor	r2, r2, r1
	str	r10, [ip, #4]
	str	r2, [ip, #20]
	eor	r2, r2, fp
	ldr	fp, [ip, #48]
	eor	r10, r10, r5
	vmov	r1, s4
	str	r2, [ip, #148]
	eor	r5, r5, r1
	str	r10, [ip, #132]
	vmov	r2, s0
	vmov	s0, r5
	eor	r5, r1, r3
	vmov	r1, s3
	eor	r10, lr, r2
	eor	r7, r7, r10
	eor	r7, r7, fp
	str	r7, [ip, #48]
	eor	r7, r7, r2
	str	r7, [ip, #176]
	vmov	r7, s9
	eor	r2, r0, r2
	eor	fp, r7, r2
	eor	r7, r1, r3
	eor	r5, r5, fp
	vmov	r1, s8
	eor	r3, r1, r3
	eor	r3, r3, r10
	ldr	r10, [ip, #16]
	eor	r3, r3, r10
	str	r3, [ip, #16]
	vmov	r10, s10
	eor	r3, r3, r4
	str	r3, [ip, #144]
	vmov	r3, s13
	eor	r4, lr, r3
	eor	lr, lr, r10
	eor	r5, r5, lr
	eor	r8, r8, lr
	ldr	lr, [ip, #0]
	eor	r5, r5, lr
	str	r5, [ip, #0]
	ldr	lr, [ip, #24]
	eor	r5, r5, r6
	eor	r8, r8, lr
	str	r5, [ip, #128]
	str	r8, [ip, #24]
	eor	r8, r8, r0
	str	r8, [ip, #152]
	eor	r0, r6, r4
	ldr	lr, [ip, #52]
	vmov	r8, s6
	vmov	r5, s12
	eor	r4, r5, r4
	eor	r5, r5, fp
	eor	r8, r4, r8
	eor	r2, r2, r4
	ldr	r4, [ip, #40]
	eor	r6, r6, r2
	eor	r5, r5, r9
	eor	r6, r6, r4
	vmov	r4, s7
	eor	r4, r4, r8
	eor	r4, r4, lr
	ldr	lr, [ip, #180]
	str	r6, [ip, #40]
	str	r4, [ip, #52]
	eor	r4, r4, lr
	eor	r6, r6, r3
	vmov	r3, s5
	eor	fp, r3, fp
	eor	r2, r3, r2
	str	r4, [ip, #180]
	ldr	r4, [ip, #32]
	eor	r8, r1, r8
	eor	r5, r5, r4
	eor	r2, r2, r9
	ldr	r4, [ip, #28]
	eor	r0, r0, fp
	eor	r8, r8, r4
	str	r5, [ip, #32]
	str	r6, [ip, #168]
	str	r8, [ip, #28]
	vmov	r4, s9
	eor	r5, r5, r4
	ldr	r4, [ip, #8]
	eor	r8, r8, r1
	eor	r2, r2, r4
	str	r8, [ip, #156]
	str	r5, [ip, #160]
	str	r2, [ip, #8]
	eor	r2, r2, r3
	vmov	r1, s11
	str	r2, [ip, #136]
	eor	r1, fp, r1
	vmov	r2, s0
	eor	r7, r7, r1
	eor	r2, r2, r1
	ldr	r1, [ip, #36]
	eor	r2, r2, r1
	ldr	r1, [ip, #12]
	str	r2, [ip, #36]
	eor	r7, r7, r1
	ldr	r1, [ip, #56]
	str	r7, [ip, #12]
	eor	r0, r0, r1
	str	r0, [ip, #56]
	eor	r0, r0, r10
	str	r0, [ip, #184]
	vmov	r0, s3
	eor	r2, r2, r0
	vmov	r0, s4
	str	r2, [ip, #164]
	eor	r7, r7, r0
	str	r7, [ip, #140]
	add	ip, ip, #64
	ldr	r7, [ip, #140]
	ldr	r8, [ip, #144]
	ldr	r9, [ip, #148]
	ldr	r10, [ip, #152]
	ldr	fp, [ip, #156]
	ldr	lr, [ip, #160]
	ldr	r4, [ip, #164]
	ldr	r5, [ip, #168]
	ldr	r2, [ip, #172]
	ldr	r6, [ip, #176]
	ldr	r3, [ip, #180]
	ldr	r0, [ip, #184]
	ldr	r1, [ip, #188]
	vmov	s9, r2
	vmov	s4, r0
	vmov	s8, r5
	vmov	s6, r4
	vmov	s0, r3
	vmov	s10, lr
	vmov	s5, r7
	eor	r3, r2, r6
	vmov	s1, r3
	eor	r3, lr, r0
	vmov	s2, r3
	eor	r3, r10, r6
	eor	r0, r7, r4
	vmov	s3, r3
	eor	r7, r5, fp
	eor	r4, r1, r9
	eor	r5, r2, r0
	vmov	s7, r4
	eor	r3, r1, r8
	ldr	r2, [ip, #48]
	eor	r4, r6, r3
	eor	r4, r4, r5
	eor	r4, r4, r2
	eor	r2, lr, fp
	ldr	fp, [ip, #132]
	ldr	lr, [ip, #136]
	str	r4, [ip, #48]
	eor	r4, r4, r6
	eor	r2, r2, r0
	vmov	s11, r2
	eor	r2, r7, r5
	eor	r7, fp, r7
	str	r4, [ip, #176]
	vmov	s12, r2
	ldr	r6, [ip, #128]
	vmov	r2, s1
	eor	r2, r2, r7
	eor	r4, r1, r5
	vmov	s1, r3
	ldr	r3, [ip, #16]
	eor	r2, r2, r3
	str	r2, [ip, #16]
	eor	r2, r2, r8
	str	r2, [ip, #144]
	vmov	r2, s4
	eor	r3, r10, r2
	eor	r3, r3, r8
	eor	r3, r3, r5
	ldr	r5, [ip, #24]
	eor	r8, lr, r1
	eor	r3, r3, r5
	vmov	r5, s0
	eor	r8, r8, r0
	str	r3, [ip, #24]
	eor	r3, r3, r10
	str	r3, [ip, #152]
	eor	r3, r2, r7
	ldr	r2, [ip, #60]
	eor	r7, r5, r7
	eor	r0, r0, r7
	eor	r7, r6, r7
	eor	r0, r0, r2
	str	r0, [ip, #60]
	eor	r10, r10, r7
	eor	r0, r0, r1
	vmov	r1, s1
	ldr	r2, [ip, #4]
	str	r0, [ip, #188]
	vmov	r0, s3
	eor	r8, r8, r7
	vmov	r7, s2
	eor	r8, r8, r2
	str	r8, [ip, #4]
	eor	r8, r8, fp
	ldr	r2, [ip, #20]
	eor	fp, fp, r0
	eor	r10, r10, r2
	eor	r0, r6, r0
	str	r8, [ip, #132]
	ldr	r2, [ip, #44]
	ldr	r8, [ip, #32]
	str	r10, [ip, #20]
	eor	r10, r10, r9
	eor	r9, r5, r9
	str	r10, [ip, #148]
	vmov	r5, s5
	eor	r4, r4, r9
	eor	r9, r1, r9
	eor	r3, r3, r9
	eor	r9, r0, r9
	eor	r3, r3, r2
	vmov	r2, s9
	str	r3, [ip, #44]
	eor	r3, r3, r2
	str	r3, [ip, #172]
	vmov	r3, s8
	eor	r2, r2, r3
	eor	r0, r0, r2
	eor	r7, r7, r2
	vmov	r2, s11
	eor	r2, r2, r9
	eor	r2, r2, r8
	vmov	r8, s10
	str	r2, [ip, #32]
	eor	r2, r2, r8
	eor	r8, r8, lr
	str	r2, [ip, #160]
	vmov	r2, s6
	eor	r10, r2, r1
	eor	r10, r10, fp
	eor	fp, r5, fp
	ldr	r5, [ip, #0]
	eor	r7, r7, fp
	eor	r7, r7, r5
	str	r7, [ip, #0]
	eor	r7, r7, r6
	str	r7, [ip, #128]
	ldr	r7, [ip, #8]
	vmov	r5, s12
	eor	r6, lr, r5
	eor	r6, r6, r9
	eor	r6, r6, r7
	eor	r5, r8, r5
	ldr	r9, [ip, #40]
	str	r6, [ip, #8]
	vmov	r7, s4
	eor	r6, r6, lr
	str	r6, [ip, #136]
	vmov	r6, s7
	eor	r5, r5, r6
	eor	r6, r0, r6
	eor	r6, r6, r9
	eor	r0, r8, r0
	eor	r8, r7, r8
	ldr	r9, [ip, #56]
	str	r6, [ip, #40]
	eor	r6, r6, r3
	eor	r1, r1, r8
	str	r6, [ip, #168]
	eor	r3, r3, r8
	eor	r0, r0, r9
	eor	r4, r4, r3
	str	r0, [ip, #56]
	ldr	r6, [ip, #36]
	eor	r0, r0, r7
	eor	r1, r1, fp
	str	r0, [ip, #184]
	eor	r1, r1, r6
	eor	r10, r10, r3
	str	r1, [ip, #36]
	ldr	r0, [ip, #12]
	eor	r1, r1, r2
	eor	r10, r10, r0
	str	r1, [ip, #164]
	ldr	r1, [ip, #28]
	str	r10, [ip, #12]
	eor	r5, r5, r1
	ldr	r0, [ip, #52]
	str	r5, [ip, #28]
	eor	r4, r4, r0
	vmov	r0, s0
	str	r4, [ip, #52]
	eor	r4, r4, r0
	str	r4, [ip, #180]
	vmov	r0, s5
	eor	r10, r10, r0
	ldr	r0, [ip, #156]
	str	r10, [ip, #140]
	eor	r5, r5, r0
	str	r5, [ip, #156]
	add	ip, ip, #192
	ldr	lr, [ip, #152]
	ldr	r1, [ip, #156]
	ldr	r3, [ip, #160]
	ldr	r9, [ip, #164]
	ldr	r4, [ip, #168]
	ldr	r7, [ip, #172]
	ldr	r5, [ip, #176]
	ldr	fp, [ip, #180]
	ldr	r6, [ip, #184]
	ldr	r2, [ip, #188]
	ldr	r0, [ip, #140]
	eor	r10, r5, r6
	vmov	s0, r10
	ldr	r10, [ip, #136]
	ldr	r8, [ip, #148]
	vmov	s1, lr
	vmov	s2, r8
	eor	r8, r3, r7
	vmov	s3, r3
	eor	r8, r8, r10
	vmov	s7, r8
	vmov	s6, r10
	ldr	r10, [ip, #128]
	ldr	r8, [ip, #132]
	vmov	s8, r10
	eor	r10, r6, r8
	vmov	s9, r10
	eor	r10, r7, r6
	vmov	s10, r6
	eor	r6, r1, fp
	vmov	s11, r6
	ldr	lr, [ip, #144]
	eor	r3, r0, r9
	vmov	s4, r9
	vmov	s5, r0
	eor	r0, r5, fp
	eor	r9, lr, r3
	eor	r0, r0, r2
	eor	fp, r5, r1
	eor	r10, r10, r4
	vmov	r6, s2
	vmov	s12, r1
	eor	r1, r7, r6
	vmov	s13, r1
	eor	fp, fp, r1
	eor	r1, r7, r9
	eor	r0, r0, r1
	ldr	r7, [ip, #48]
	eor	r0, r0, r7
	eor	r7, r8, r4
	str	r0, [ip, #48]
	eor	r0, r0, r5
	str	r0, [ip, #176]
	vmov	r0, s1
	eor	r5, r0, r5
	vmov	s14, r7
	eor	fp, fp, r7
	ldr	r7, [ip, #16]
	eor	r10, r10, r5
	eor	fp, fp, r7
	eor	r7, r4, r2
	str	fp, [ip, #16]
	eor	fp, fp, lr
	str	fp, [ip, #144]
	vmov	fp, s8
	eor	r8, fp, r5
	eor	r3, r7, r3
	eor	r7, r7, r8
	vmov	fp, s7
	eor	r8, r2, r8
	vmov	s7, r2
	eor	fp, fp, r7
	ldr	r2, [ip, #56]
	eor	fp, fp, r2
	str	fp, [ip, #56]
	vmov	r2, s10
	eor	fp, fp, r2
	str	fp, [ip, #184]
	eor	r2, r0, r2
	vmov	fp, s12
	eor	r2, r2, fp
	eor	r2, r2, r1
	ldr	r1, [ip, #24]
	vmov	fp, s3
	eor	r2, r2, r1
	str	r2, [ip, #24]
	eor	r2, r2, r0
	str	r2, [ip, #152]
	eor	r1, r6, r7
	ldr	r2, [ip, #40]
	ldr	r0, [ip, #12]
	eor	r1, r1, r2
	str	r1, [ip, #40]
	eor	r1, r1, r4
	str	r1, [ip, #168]
	vmov	r1, s6
	eor	r2, r1, r5
	eor	r2, r2, r9
	vmov	r9, s9
	eor	r5, lr, r5
	vmov	r4, s11
	eor	lr, lr, r4
	eor	r4, r4, r3
	eor	r5, r5, r9
	eor	r3, fp, r3
	eor	r5, r5, r3
	eor	r5, r5, r0
	str	r5, [ip, #12]
	vmov	r0, s5
	eor	r5, r5, r0
	eor	r0, fp, r0
	str	r5, [ip, #140]
	eor	r8, r8, r0
	eor	r10, r10, r0
	eor	r0, r9, r4
	ldr	r5, [ip, #60]
	eor	r4, r1, r4
	eor	r0, r0, r5
	str	r0, [ip, #60]
	vmov	r5, s7
	eor	r0, r0, r5
	str	r0, [ip, #188]
	eor	r5, r5, r9
	ldr	r0, [ip, #36]
	eor	r2, r2, r5
	eor	r2, r2, r0
	str	r2, [ip, #36]
	vmov	r0, s4
	eor	r2, r2, r0
	str	r2, [ip, #164]
	ldr	r2, [ip, #4]
	eor	r0, r0, lr
	eor	r4, r4, r2
	str	r4, [ip, #4]
	ldr	r2, [ip, #132]
	eor	r0, r0, r7
	eor	r4, r4, r2
	str	r4, [ip, #132]
	eor	r2, r6, lr
	vmov	r4, s13
	eor	lr, r4, lr
	eor	r4, r1, r4
	eor	lr, lr, r5
	ldr	r5, [ip, #44]
	eor	r8, r8, r2
	eor	lr, lr, r5
	ldr	r5, [ip, #32]
	str	lr, [ip, #44]
	eor	r8, r8, r5
	ldr	r5, [ip, #172]
	str	r8, [ip, #32]
	eor	lr, lr, r5
	eor	r8, r8, fp
	eor	r3, r3, r4
	eor	r0, r0, r4
	ldr	r4, [ip, #8]
	str	r8, [ip, #160]
	eor	r0, r0, r4
	str	r0, [ip, #8]
	eor	r0, r0, r1
	str	r0, [ip, #136]
	vmov	r0, s0
	str	lr, [ip, #172]
	vmov	r1, s1
	eor	r0, r0, r3
	ldr	r4, [ip, #52]
	eor	r3, r1, r3
	eor	r0, r0, r4
	str	r0, [ip, #52]
	ldr	r4, [ip, #180]
	eor	r0, r0, r4
	str	r0, [ip, #180]
	ldr	r0, [ip, #28]
	eor	r3, r3, r0
	str	r3, [ip, #28]
	vmov	r0, s12
	eor	r3, r3, r0
	vmov	r0, s8
	eor	r1, r1, r0
	eor	r1, r1, r2
	vmov	r2, s14
	eor	r1, r1, r2
	ldr	r2, [ip, #20]
	str	r3, [ip, #156]
	eor	r1, r1, r2
	str	r1, [ip, #20]
	eor	r1, r1, r6
	str	r1, [ip, #148]
	ldr	r1, [ip, #0]
	eor	r10, r10, r1
	str	r10, [ip, #0]
	eor	r10, r10, r0
	str	r10, [ip, #128]
	add	ip, ip, #64
	ldr	r7, [ip, #132]
	ldr	r8, [ip, #136]
	ldr	r9, [ip, #140]
	ldr	r10, [ip, #144]
	ldr	fp, [ip, #148]
	ldr	lr, [ip, #152]
	ldr	r5, [ip, #156]
	ldr	r1, [ip, #160]
	ldr	r4, [ip, #164]
	ldr	r0, [ip, #168]
	ldr	r3, [ip, #172]
	ldr	r2, [ip, #176]
	vmov	s0, fp
	vmov	s1, r7
	ldr	fp, [ip, #180]
	ldr	r6, [ip, #184]
	ldr	r7, [ip, #188]
	vmov	s2, r1
	eor	r1, r2, r7
	vmov	s3, r1
	vmov	s4, r4
	eor	r1, r9, r4
	eor	r4, r2, r0
	eor	r4, r4, r5
	vmov	s6, r9
	vmov	s5, r4
	eor	r9, r7, r1
	vmov	s7, r9
	eor	r9, r3, fp
	eor	r9, r9, r1
	vmov	s8, r9
	eor	r9, r6, r1
	ldr	r4, [ip, #24]
	vmov	s9, r8
	eor	r1, r8, r1
	eor	r8, r5, fp
	eor	fp, r7, r8
	vmov	s10, r8
	eor	r8, lr, r3
	eor	r8, r8, r5
	eor	r8, r8, r10
	eor	r8, r8, r9
	eor	r8, r8, r4
	str	r8, [ip, #24]
	eor	r8, r8, lr
	eor	r4, r6, r10
	eor	r4, r4, fp
	eor	fp, r0, fp
	str	r8, [ip, #152]
	eor	r8, r3, r2
	eor	r8, r8, r6
	vmov	r6, s6
	eor	r8, r8, r6
	vmov	r5, s2
	eor	r6, lr, r5
	vmov	s11, r6
	vmov	s12, r8
	eor	r1, r1, fp
	ldr	r6, [ip, #4]
	ldr	r8, [ip, #60]
	eor	r1, r1, r6
	vmov	r6, s1
	str	r1, [ip, #4]
	eor	r1, r1, r6
	str	r1, [ip, #132]
	eor	r1, r6, r9
	eor	fp, r1, fp
	eor	fp, fp, r8
	str	fp, [ip, #60]
	eor	fp, fp, r7
	str	fp, [ip, #188]
	eor	r7, r6, r10
	vmov	r8, s10
	eor	r7, r7, r8
	vmov	s13, r7
	vmov	r7, s0
	eor	r5, r3, r7
	eor	r6, r6, r5
	vmov	r7, s5
	eor	r9, r0, r9
	eor	fp, lr, r0
	vmov	r0, s9
	eor	r5, r0, r5
	eor	lr, lr, r0
	eor	r7, r7, r6
	eor	r4, r4, r6
	ldr	r6, [ip, #16]
	eor	r9, r9, r5
	eor	r7, r7, r6
	str	r7, [ip, #16]
	ldr	r6, [ip, #44]
	eor	r7, r7, r10
	eor	r4, r4, r6
	str	r4, [ip, #44]
	eor	r4, r4, r3
	str	r4, [ip, #172]
	str	r7, [ip, #144]
	vmov	r4, s3
	eor	r10, r10, r4
	vmov	r6, s8
	eor	r3, r3, r0
	eor	r8, r8, r10
	eor	r6, r6, r10
	eor	r10, r10, r1
	ldr	r1, [ip, #48]
	eor	lr, lr, r10
	eor	r6, r6, r1
	str	r6, [ip, #48]
	eor	r6, r6, r2
	ldr	r1, [ip, #36]
	str	r6, [ip, #176]
	eor	lr, lr, r1
	vmov	r2, s2
	vmov	r1, s4
	str	lr, [ip, #36]
	eor	lr, lr, r1
	str	lr, [ip, #164]
	vmov	lr, s12
	eor	r6, r2, fp
	vmov	r7, s7
	eor	r7, r7, r6
	eor	lr, lr, r6
	eor	r6, r6, r10
	ldr	r10, [ip, #12]
	eor	r7, r7, r5
	eor	r6, r6, r10
	ldr	r10, [ip, #28]
	str	r6, [ip, #12]
	eor	r7, r7, r10
	vmov	r10, s6
	eor	r6, r6, r10
	str	r6, [ip, #140]
	ldr	r6, [ip, #0]
	str	r7, [ip, #28]
	eor	lr, lr, r6
	ldr	r6, [ip, #156]
	str	lr, [ip, #0]
	eor	r7, r7, r6
	str	r7, [ip, #156]
	eor	r6, r2, r4
	eor	r9, r9, r6
	ldr	r7, [ip, #52]
	eor	r9, r9, r7
	str	r9, [ip, #52]
	ldr	r7, [ip, #180]
	eor	r9, r9, r7
	ldr	r7, [ip, #128]
	str	r9, [ip, #180]
	eor	fp, r7, fp
	vmov	r9, s11
	eor	r1, r1, fp
	eor	r1, r1, r5
	eor	r9, r9, r7
	eor	lr, lr, r7
	eor	r3, r3, fp
	eor	r3, r3, r6
	eor	r1, r1, r8
	ldr	r5, [ip, #8]
	eor	r9, r9, r10
	eor	r1, r1, r5
	vmov	r5, s0
	eor	fp, r5, fp
	str	r1, [ip, #8]
	eor	r1, r1, r0
	eor	r9, r9, r5
	vmov	r6, s13
	str	lr, [ip, #128]
	ldr	r7, [ip, #40]
	eor	r4, r4, fp
	eor	r4, r4, r7
	str	r4, [ip, #40]
	eor	r6, r6, fp
	str	r1, [ip, #136]
	eor	r9, r9, r8
	ldr	r0, [ip, #32]
	eor	r9, r9, r0
	str	r9, [ip, #32]
	ldr	r0, [ip, #56]
	eor	r9, r9, r2
	eor	r3, r3, r0
	str	r3, [ip, #56]
	ldr	r0, [ip, #184]
	str	r9, [ip, #160]
	eor	r3, r3, r0
	ldr	r0, [ip, #20]
	str	r3, [ip, #184]
	eor	r6, r6, r0
	str	r6, [ip, #20]
	eor	r6, r6, r5
	ldr	r0, [ip, #168]
	str	r6, [ip, #148]
	eor	r4, r4, r0
	str	r4, [ip, #168]
	add	ip, ip, #192
	ldr	r0, [ip, #128]
	ldr	r1, [ip, #132]
	ldr	r2, [ip, #136]
	ldr	r3, [ip, #140]
	ldr	r4, [ip, #144]
	ldr	r5, [ip, #148]
	ldr	r6, [ip, #152]
	ldr	r7, [ip, #156]
	ldr	r8, [ip, #160]
	ldr	r9, [ip, #164]
	ldr	r10, [ip, #168]
	ldr	fp, [ip, #172]
	ldr	lr, [ip, #176]
	vmov	s0, r4
	vmov	s1, r0
	vmov	s2, lr
	ldr	r0, [ip, #184]
	ldr	lr, [ip, #188]
	vmov	s4, r7
	vmov	s3, r8
	eor	r8, fp, r2
	ldr	r4, [ip, #180]
	eor	r8, r8, r3
	eor	r7, r0, fp
	vmov	s5, r0
	eor	r0, r1, r7
	vmov	s6, r0
	vmov	s7, fp
	eor	r0, r1, r6
	vmov	s8, r1
	eor	r1, lr, r9
	eor	r8, r8, r1
	vmov	s9, r8
	vmov	s10, lr
	eor	r8, r3, r9
	eor	lr, r2, r7
	vmov	s11, r2
	eor	r8, r8, r5
	vmov	s14, r5
	eor	fp, r4, r7
	eor	r8, r8, r7
	ldr	r7, [ip, #24]
	eor	r2, r10, r6
	eor	r8, r8, r7
	str	r8, [ip, #24]
	eor	r8, r8, r6
	eor	r0, r0, lr
	str	r8, [ip, #152]
	vmov	r7, s4
	eor	r8, r4, r7
	eor	r7, r10, r1
	vmov	s12, r10
	eor	r6, r6, r1
	eor	r7, r8, r7
	vmov	s13, r8
	vmov	r10, s3
	eor	r8, r10, r2
	eor	r8, lr, r8
	vmov	s15, r8
	vmov	r5, s2
	eor	r10, r5, r3
	vmov	r8, s1
	eor	r3, r8, r4
	vmov	r4, s0
	eor	r8, r4, r10
	eor	r1, r1, r8
	eor	r0, r0, r1
	ldr	r4, [ip, #36]
	eor	fp, fp, r1
	eor	r0, r0, r4
	str	r0, [ip, #36]
	eor	r0, r0, r9
	eor	r9, r9, r10
	str	r0, [ip, #164]
	ldr	r0, [ip, #48]
	eor	r9, r9, lr
	eor	fp, fp, r0
	str	fp, [ip, #48]
	eor	fp, fp, r5
	str	fp, [ip, #176]
	vmov	fp, s11
	vmov	r4, s7
	eor	r5, r4, r5
	vmov	s2, r9
	eor	r8, r2, r8
	vmov	r0, s8
	eor	r6, r6, r5
	eor	lr, fp, r7
	ldr	r9, [ip, #4]
	eor	r2, r0, r2
	eor	lr, lr, r9
	str	lr, [ip, #4]
	eor	lr, lr, r0
	str	lr, [ip, #132]
	eor	r0, r0, r10
	eor	r0, r0, r7
	ldr	r7, [ip, #60]
	ldr	r9, [ip, #56]
	eor	r0, r0, r7
	vmov	r7, s15
	eor	r10, r10, r7
	eor	r7, r7, r3
	eor	r7, r7, r9
	vmov	r9, s5
	str	r7, [ip, #56]
	eor	r7, r7, r9
	str	r7, [ip, #184]
	vmov	r7, s3
	vmov	s5, r6
	ldr	r6, [ip, #0]
	str	r0, [ip, #60]
	eor	r10, r10, r6
	vmov	r6, s10
	eor	r0, r0, r6
	str	r0, [ip, #188]
	eor	r9, r7, r9
	vmov	lr, s1
	eor	r9, r9, lr
	eor	r9, r9, fp
	str	r10, [ip, #0]
	eor	r10, r10, lr
	str	r10, [ip, #128]
	eor	r9, r9, r2
	vmov	r10, s13
	eor	r6, r6, r10
	vmov	r0, s14
	eor	r10, r4, r10
	eor	r2, r0, r2
	eor	r10, r10, r1
	eor	r9, r9, r1
	vmov	r1, s6
	eor	r8, r8, r6
	eor	r1, r1, r6
	ldr	r6, [ip, #12]
	eor	r10, r10, r2
	eor	r9, r9, r6
	ldr	r6, [ip, #8]
	str	r9, [ip, #12]
	eor	r10, r10, r6
	str	r10, [ip, #8]
	eor	r10, r10, fp
	ldr	r6, [ip, #140]
	str	r10, [ip, #136]
	eor	r9, r9, r6
	vmov	r6, s4
	str	r9, [ip, #140]
	eor	r9, r6, r2
	eor	r9, r9, r5
	ldr	r5, [ip, #16]
	eor	r9, r9, r5
	vmov	r5, s0
	eor	r2, r5, r2
	str	r9, [ip, #16]
	eor	r9, r9, r5
	eor	r2, r2, r3
	ldr	r3, [ip, #20]
	str	r9, [ip, #144]
	eor	r2, r2, r3
	str	r2, [ip, #20]
	eor	r2, r2, r0
	eor	r0, r7, r0
	str	r2, [ip, #148]
	eor	lr, lr, r0
	vmov	r2, s5
	eor	r8, r8, lr
	ldr	r3, [ip, #32]
	eor	r2, r2, lr
	eor	r8, r8, r3
	str	r8, [ip, #32]
	eor	r8, r8, r7
	vmov	r3, s12
	eor	r0, r3, r0
	eor	r5, r5, r0
	vmov	r7, s2
	eor	r7, r7, r0
	vmov	r0, s9
	str	r8, [ip, #160]
	eor	r1, r1, r5
	eor	r0, r0, r5
	ldr	r5, [ip, #40]
	eor	r2, r2, r5
	ldr	r5, [ip, #52]
	str	r2, [ip, #40]
	eor	r7, r7, r5
	ldr	r5, [ip, #44]
	eor	r2, r2, r3
	eor	r1, r1, r5
	str	r1, [ip, #44]
	eor	r1, r1, r4
	str	r1, [ip, #172]
	ldr	r1, [ip, #28]
	ldr	r5, [ip, #180]
	str	r7, [ip, #52]
	eor	r7, r7, r5
	eor	r0, r0, r1
	str	r0, [ip, #28]
	eor	r0, r0, r6
	str	r7, [ip, #180]
	str	r2, [ip, #168]
	str	r0, [ip, #156]
	add	ip, ip, #64
	ldr	r0, [ip, #156]
	ldr	r1, [ip, #160]
	ldr	r2, [ip, #164]
	ldr	r3, [ip, #168]
	ldr	r4, [ip, #172]
	ldr	r5, [ip, #176]
	ldr	r6, [ip, #180]
	ldr	r7, [ip, #184]
	ldr	r8, [ip, #188]
	eor	r9, r6, r0
	vmov	s0, r0
	ldr	fp, [ip, #148]
	vmov	s5, r9
	eor	r10, r8, r2
	vmov	s1, r2
	vmov	s3, r8
	ldr	r8, [ip, #152]
	ldr	r0, [ip, #144]
	vmov	s4, r8
	ldr	r8, [ip, #132]
	ldr	r9, [ip, #136]
	eor	lr, r8, r3
	vmov	s2, r1
	eor	r2, r1, r3
	ldr	r1, [ip, #140]
	vmov	s6, lr
	eor	lr, r5, r1
	vmov	s7, r1
	eor	r1, r5, fp
	vmov	s8, r1
	eor	r1, r4, r10
	vmov	s9, r1
	eor	r1, r9, r2
	vmov	s10, r1
	vmov	s11, r6
	eor	r1, r6, r0
	eor	r6, r9, r10
	eor	r10, lr, r10
	vmov	s12, lr
	eor	lr, fp, r0
	vmov	s13, fp
	eor	fp, r7, r4
	eor	r1, r1, fp
	vmov	s14, r7
	eor	r1, r1, r10
	ldr	r7, [ip, #48]
	eor	r10, r8, r10
	eor	r1, r1, r7
	str	r1, [ip, #48]
	eor	r1, r1, r5
	str	r1, [ip, #176]
	vmov	r1, s5
	eor	r5, lr, r1
	eor	r2, r2, r5
	eor	r1, r3, r1
	vmov	r5, s3
	eor	r6, r6, r1
	eor	r1, r10, r1
	ldr	r7, [ip, #4]
	eor	r2, r5, r2
	eor	r6, r6, r7
	str	r6, [ip, #4]
	eor	r6, r6, r8
	str	r6, [ip, #132]
	eor	r8, r8, fp
	eor	r10, r0, r10
	eor	r8, r8, r2
	ldr	r6, [ip, #44]
	eor	r8, r8, r6
	str	r8, [ip, #44]
	eor	r8, r8, r4
	vmov	r6, s4
	str	r8, [ip, #172]
	eor	r4, r4, r6
	eor	r7, lr, r4
	ldr	r8, [ip, #8]
	eor	r7, r7, r1
	eor	r7, r7, r8
	str	r7, [ip, #8]
	eor	r7, r7, r9
	eor	r9, r9, r6
	eor	r9, r9, fp
	str	r7, [ip, #136]
	ldr	r7, [ip, #60]
	eor	r9, r9, r10
	eor	r1, r1, r7
	str	r1, [ip, #60]
	eor	r1, r1, r5
	str	r1, [ip, #188]
	ldr	r1, [ip, #36]
	vmov	r5, s0
	eor	r9, r9, r1
	vmov	r1, s1
	str	r9, [ip, #36]
	eor	r9, r9, r1
	str	r9, [ip, #164]
	vmov	r7, s13
	eor	r1, r1, r7
	vmov	s1, r10
	eor	r4, r5, r4
	vmov	r8, s6
	eor	r4, r4, r8
	vmov	r9, s8
	eor	r4, r4, r9
	ldr	r7, [ip, #16]
	eor	r8, lr, r8
	eor	r4, r4, r7
	str	r4, [ip, #16]
	eor	r4, r4, r0
	vmov	r7, s7
	str	r4, [ip, #144]
	eor	lr, r7, lr
	vmov	r10, s10
	eor	lr, lr, r10
	vmov	r0, s9
	ldr	r4, [ip, #28]
	eor	lr, lr, r0
	eor	lr, lr, r4
	eor	r4, r7, fp
	str	lr, [ip, #28]
	eor	lr, lr, r5
	str	lr, [ip, #156]
	ldr	r5, [ip, #24]
	eor	r4, r4, r1
	eor	r4, r4, r5
	str	r4, [ip, #24]
	eor	r4, r4, r6
	str	r4, [ip, #152]
	eor	fp, fp, r10
	vmov	r5, s12
	eor	lr, r5, fp
	eor	r1, r1, lr
	ldr	r7, [ip, #52]
	ldr	r4, [ip, #128]
	eor	r1, r1, r7
	eor	lr, r6, lr
	ldr	r7, [ip, #0]
	eor	r6, r4, r6
	eor	lr, lr, r7
	eor	r5, r5, r6
	str	lr, [ip, #0]
	eor	r5, r5, r2
	eor	lr, lr, r4
	str	r1, [ip, #52]
	vmov	r2, s11
	eor	r1, r1, r2
	eor	r2, r2, r6
	str	r1, [ip, #180]
	ldr	r1, [ip, #32]
	eor	fp, fp, r2
	eor	r5, r5, r1
	vmov	r1, s2
	str	r5, [ip, #32]
	eor	r5, r5, r1
	eor	r1, r1, r6
	eor	r1, r1, r0
	str	r5, [ip, #160]
	ldr	r0, [ip, #40]
	eor	r1, r1, r9
	eor	r1, r1, r0
	str	r1, [ip, #40]
	eor	r1, r1, r3
	str	r1, [ip, #168]
	ldr	r0, [ip, #56]
	str	lr, [ip, #128]
	eor	fp, fp, r0
	str	fp, [ip, #56]
	vmov	r0, s14
	eor	fp, fp, r0
	eor	r0, r0, r6
	vmov	r1, s1
	eor	r0, r0, r10
	eor	r0, r0, r1
	ldr	r1, [ip, #12]
	eor	r8, r8, r2
	eor	r0, r0, r1
	str	fp, [ip, #184]
	str	r0, [ip, #12]
	vmov	r1, s7
	eor	r0, r0, r1
	str	r0, [ip, #140]
	ldr	r0, [ip, #20]
	eor	r8, r8, r0
	vmov	r0, s13
	str	r8, [ip, #20]
	eor	r8, r8, r0
	str	r8, [ip, #148]
	add	ip, ip, #192
	ldr	r1, [ip, #156]
	ldr	r2, [ip, #160]
	ldr	r3, [ip, #164]
	ldr	r4, [ip, #168]
	ldr	r5, [ip, #172]
	ldr	r6, [ip, #176]
	ldr	r7, [ip, #180]
	ldr	r8, [ip, #184]
	ldr	r9, [ip, #188]
	ldr	fp, [ip, #148]
	ldr	r0, [ip, #152]
	eor	lr, r3, fp
	vmov	s2, r6
	vmov	s0, lr
	eor	lr, r4, r0
	ldr	r10, [ip, #140]
	ldr	r6, [ip, #144]
	vmov	s3, r4
	vmov	s1, lr
	ldr	lr, [ip, #136]
	eor	r4, r8, r5
	vmov	s4, r8
	eor	r8, r10, r4
	eor	r4, lr, r4
	vmov	s5, r4
	vmov	s6, r5
	eor	r4, r5, lr
	eor	r5, r9, r6
	vmov	s7, lr
	eor	lr, r0, r5
	vmov	s8, r9
	eor	r9, r1, r3
	eor	r6, r2, r10
	vmov	s9, r10
	eor	r10, r3, r5
	eor	r5, fp, r5
	eor	r4, r4, r9
	vmov	s10, lr
	vmov	r3, s3
	eor	lr, r3, r7
	vmov	s12, r10
	vmov	s11, r1
	vmov	r3, s2
	eor	r1, r3, r10
	eor	r1, r1, r8
	ldr	r10, [ip, #48]
	vmov	s14, r2
	eor	r1, r1, r10
	str	r1, [ip, #48]
	ldr	r10, [ip, #132]
	eor	r1, r1, r3
	str	r1, [ip, #176]
	vmov	s13, r10
	eor	r10, fp, r9
	eor	r10, r10, r8
	ldr	r8, [ip, #24]
	ldr	fp, [ip, #28]
	eor	r10, r10, r8
	ldr	r1, [ip, #128]
	str	r10, [ip, #24]
	eor	r10, r10, r0
	str	r10, [ip, #152]
	eor	r9, r7, r9
	vmov	r10, s5
	eor	r8, r2, r1
	eor	r2, r6, r10
	eor	r0, r3, r0
	vmov	s15, r5
	eor	r6, r6, r5
	vmov	r5, s1
	eor	r6, r5, r6
	eor	r4, r4, r6
	eor	r4, r4, fp
	eor	r6, r3, r6
	vmov	s2, r6
	str	r4, [ip, #28]
	vmov	fp, s11
	eor	r4, r4, fp
	vmov	fp, s13
	str	r4, [ip, #156]
	eor	lr, lr, r2
	vmov	r4, s0
	eor	lr, lr, r4
	ldr	r10, [ip, #52]
	vmov	r6, s10
	eor	lr, lr, r10
	eor	r3, r3, fp
	eor	r6, r6, r3
	str	lr, [ip, #52]
	eor	lr, lr, r7
	eor	r6, r6, r2
	ldr	r10, [ip, #36]
	str	lr, [ip, #180]
	eor	r6, r6, r10
	ldr	r10, [ip, #164]
	str	r6, [ip, #36]
	eor	r6, r6, r10
	str	r6, [ip, #164]
	vmov	r6, s4
	vmov	r10, s9
	eor	lr, r6, r10
	vmov	r10, s3
	eor	lr, lr, r10
	eor	lr, lr, r3
	eor	r3, r5, r3
	eor	r2, r3, r2
	ldr	r6, [ip, #60]
	eor	lr, lr, r9
	eor	lr, lr, r6
	ldr	r6, [ip, #0]
	str	lr, [ip, #60]
	eor	r2, r2, r6
	str	r2, [ip, #0]
	vmov	r6, s8
	eor	r2, r2, r1
	str	r2, [ip, #128]
	eor	lr, lr, r6
	eor	r2, r6, r8
	eor	r0, r0, r2
	eor	r0, r0, r4
	ldr	r4, [ip, #40]
	str	lr, [ip, #188]
	eor	r0, r0, r4
	str	r0, [ip, #40]
	eor	r0, r0, r10
	str	r0, [ip, #168]
	vmov	r0, s7
	eor	r4, fp, r0
	eor	r4, r4, r10
	eor	r4, r4, r6
	eor	r6, fp, r7
	eor	r7, r7, r5
	eor	r5, r1, r5
	vmov	r10, s5
	eor	r7, r7, r10
	eor	r7, r7, r2
	ldr	r2, [ip, #56]
	eor	r1, r1, r9
	eor	r7, r7, r2
	ldr	r2, [ip, #20]
	eor	r5, r5, r6
	eor	r5, r5, r2
	vmov	r2, s2
	str	r7, [ip, #56]
	str	r5, [ip, #20]
	eor	r2, r2, r1
	eor	r4, r4, r1
	ldr	r1, [ip, #148]
	eor	r5, r5, r1
	str	r5, [ip, #148]
	ldr	r1, [ip, #4]
	ldr	r5, [ip, #32]
	eor	r4, r4, r1
	eor	r2, r2, r5
	vmov	r1, s15
	str	r4, [ip, #4]
	eor	r4, r4, fp
	str	r4, [ip, #132]
	vmov	r4, s4
	eor	r7, r7, r4
	vmov	r5, s14
	str	r2, [ip, #32]
	eor	r2, r2, r5
	str	r2, [ip, #160]
	eor	r5, r5, r4
	eor	r4, r4, r3
	str	r7, [ip, #184]
	eor	r9, r1, r9
	eor	r4, r4, r8
	vmov	r2, s12
	eor	r4, r4, r2
	vmov	r2, s11
	eor	r5, r5, r2
	eor	r5, r5, r1
	ldr	r1, [ip, #44]
	eor	r5, r5, r6
	eor	r5, r5, r1
	ldr	r1, [ip, #12]
	str	r5, [ip, #44]
	eor	r4, r4, r1
	vmov	r1, s6
	eor	r5, r5, r1
	eor	r1, r1, r3
	str	r4, [ip, #12]
	vmov	r3, s9
	eor	r4, r4, r3
	str	r5, [ip, #172]
	eor	r9, r9, r1
	eor	r2, r2, r1
	ldr	r1, [ip, #16]
	str	r4, [ip, #140]
	eor	r2, r2, r1
	ldr	r1, [ip, #144]
	str	r2, [ip, #16]
	eor	r2, r2, r1
	ldr	r1, [ip, #8]
	str	r2, [ip, #144]
	eor	r9, r9, r1
	str	r9, [ip, #8]
	eor	r9, r9, r0
	str	r9, [ip, #136]
	add	ip, ip, #64
	ldr	r3, [ip, #132]
	ldr	r4, [ip, #136]
	ldr	r7, [ip, #140]
	ldr	r5, [ip, #144]
	ldr	r6, [ip, #148]
	ldr	r8, [ip, #152]
	ldr	fp, [ip, #156]
	ldr	r1, [ip, #160]
	ldr	lr, [ip, #164]
	ldr	r2, [ip, #168]
	vmov	s2, r5
	vmov	s0, r7
	ldr	r0, [ip, #176]
	ldr	r7, [ip, #172]
	vmov	s4, fp
	vmov	s1, r7
	ldr	r7, [ip, #180]
	ldr	r5, [ip, #184]
	ldr	r10, [ip, #128]
	vmov	s3, r5
	eor	fp, r2, r8
	vmov	s5, fp
	eor	fp, r2, r7
	ldr	r5, [ip, #188]
	vmov	s6, r7
	eor	r9, r10, r7
	eor	r7, r0, r10
	vmov	s7, r8
	eor	r7, r7, r8
	eor	r8, r0, lr
	vmov	s8, r8
	vmov	s9, r0
	eor	r0, r10, lr
	eor	r10, r3, r4
	eor	r10, r10, r2
	vmov	s10, r0
	eor	r0, r1, r5
	vmov	s11, r1
	ldr	r8, [ip, #4]
	eor	r10, r10, r5
	eor	r1, lr, r6
	eor	r7, r7, r0
	eor	r7, r7, r1
	eor	r1, r1, fp
	vmov	s12, fp
	ldr	fp, [ip, #40]
	vmov	s13, r6
	eor	r7, r7, fp
	str	r7, [ip, #40]
	eor	r7, r7, r2
	vmov	fp, s4
	eor	r6, fp, lr
	eor	r10, r10, r6
	eor	r10, r10, r9
	eor	r10, r10, r8
	str	r10, [ip, #4]
	eor	r10, r10, r3
	str	r10, [ip, #132]
	vmov	r10, s2
	vmov	r2, s5
	str	r7, [ip, #168]
	eor	r7, r2, r9
	vmov	r8, s9
	eor	r9, r8, r3
	vmov	s14, r3
	eor	fp, r5, r10
	vmov	r3, s1
	eor	r5, r3, r4
	eor	r4, r10, r0
	vmov	r10, s3
	eor	r0, r10, r0
	eor	r0, r0, r5
	eor	lr, r10, r4
	eor	r0, r0, r7
	vmov	s15, r7
	ldr	r7, [ip, #56]
	vmov	r8, s0
	eor	r0, r0, r7
	str	r0, [ip, #56]
	eor	r0, r0, r10
	str	r0, [ip, #184]
	eor	r0, r2, r5
	eor	r10, r10, r8
	eor	r2, r2, r9
	vmov	r7, s10
	eor	r7, r7, r2
	vmov	s3, lr
	eor	r7, r7, lr
	ldr	lr, [ip, #12]
	eor	r5, r10, r5
	eor	r7, r7, lr
	str	r7, [ip, #12]
	eor	r7, r7, r8
	str	r7, [ip, #140]
	vmov	r7, s11
	eor	lr, r7, r5
	eor	r1, r1, lr
	eor	lr, r2, lr
	ldr	r7, [ip, #0]
	eor	r2, r3, r2
	eor	lr, lr, r7
	ldr	r7, [ip, #52]
	str	lr, [ip, #0]
	eor	r1, r1, r7
	str	r1, [ip, #52]
	vmov	r7, s6
	eor	r1, r1, r7
	str	r1, [ip, #180]
	ldr	r1, [ip, #128]
	eor	lr, lr, r1
	vmov	r1, s13
	str	lr, [ip, #128]
	eor	lr, r1, r6
	eor	r6, r6, r10
	eor	r8, r8, lr
	eor	r10, r3, r10
	vmov	r3, s8
	eor	r3, r3, r10
	eor	r8, r4, r8
	eor	r10, lr, r10
	eor	lr, r7, lr
	eor	lr, lr, r2
	vmov	r1, s12
	eor	r6, r6, r9
	eor	r6, r6, r1
	ldr	r1, [ip, #60]
	eor	r3, r3, fp
	eor	r6, r6, r1
	vmov	r1, s7
	eor	r9, r1, r9
	eor	r9, r9, r4
	eor	r9, r9, r5
	ldr	r4, [ip, #48]
	str	r6, [ip, #60]
	eor	r3, r3, r4
	ldr	r4, [ip, #36]
	ldr	r5, [ip, #188]
	eor	r9, r9, r4
	eor	r6, r6, r5
	str	r6, [ip, #188]
	ldr	r6, [ip, #24]
	ldr	r5, [ip, #28]
	eor	r10, r10, r6
	eor	r0, r0, r8
	eor	r0, r0, r5
	str	r10, [ip, #24]
	eor	r10, r10, r1
	str	r3, [ip, #48]
	vmov	r4, s9
	eor	r3, r3, r4
	str	r3, [ip, #176]
	str	r9, [ip, #36]
	ldr	r3, [ip, #164]
	str	r0, [ip, #28]
	eor	r9, r9, r3
	vmov	r3, s15
	eor	r4, r4, r3
	vmov	r5, s14
	eor	r3, r5, r3
	eor	r5, r5, r7
	ldr	r6, [ip, #20]
	str	r9, [ip, #164]
	eor	r3, r3, r6
	eor	r4, r4, r8
	ldr	r1, [ip, #32]
	str	r10, [ip, #152]
	eor	r4, r4, r1
	vmov	r1, s4
	eor	r0, r0, r1
	str	r0, [ip, #156]
	eor	r5, r5, r1
	str	r4, [ip, #32]
	str	r3, [ip, #20]
	ldr	r6, [ip, #8]
	eor	lr, lr, fp
	eor	lr, lr, r6
	vmov	r6, s13
	eor	r3, r3, r6
	str	lr, [ip, #8]
	eor	r5, r5, r6
	vmov	r7, s3
	eor	r5, r5, r7
	eor	r2, r1, r2
	ldr	r7, [ip, #16]
	vmov	r0, s2
	eor	r2, r2, r7
	str	r2, [ip, #16]
	eor	r2, r2, r0
	vmov	r0, s11
	eor	r4, r4, r0
	ldr	r0, [ip, #44]
	str	r4, [ip, #160]
	eor	r5, r5, r0
	ldr	r0, [ip, #136]
	str	r2, [ip, #144]
	eor	lr, lr, r0
	str	r5, [ip, #44]
	vmov	r0, s1
	eor	r5, r5, r0
	str	r3, [ip, #148]
	str	r5, [ip, #172]
	str	lr, [ip, #136]
	add	ip, ip, #192
	ldr	r0, [ip, #128]
	ldr	r1, [ip, #132]
	ldr	r2, [ip, #136]
	ldr	r3, [ip, #140]
	ldr	r4, [ip, #144]
	ldr	r5, [ip, #148]
	ldr	r6, [ip, #152]
	ldr	r7, [ip, #156]
	ldr	r8, [ip, #160]
	ldr	r9, [ip, #164]
	ldr	r10, [ip, #168]
	ldr	fp, [ip, #172]
	ldr	lr, [ip, #176]
	vmov	s1, r1
	vmov	s0, r7
	ldr	r1, [ip, #184]
	vmov	s3, r4
	eor	r4, lr, r10
	vmov	s2, r1
	vmov	s5, r10
	vmov	s4, lr
	eor	r10, fp, r5
	vmov	s6, r5
	eor	r5, r0, r9
	vmov	s7, r5
	eor	r5, r8, r2
	eor	r5, r5, r4
	vmov	s8, r4
	ldr	r7, [ip, #180]
	ldr	r1, [ip, #188]
	ldr	lr, [ip, #52]
	eor	r5, r5, r10
	vmov	s9, r10
	eor	r4, r6, r10
	vmov	s10, r3
	eor	r10, r3, r9
	eor	r3, r1, r10
	eor	r5, r5, r3
	eor	r5, r5, lr
	str	r5, [ip, #52]
	eor	r5, r5, r7
	str	r5, [ip, #180]
	vmov	s11, r3
	eor	r5, r8, r0
	eor	lr, r8, fp
	vmov	r3, s3
	vmov	s12, r0
	eor	r0, r1, r3
	vmov	s13, lr
	eor	lr, r8, r0
	vmov	s14, r5
	vmov	r8, s1
	eor	r5, r8, r10
	eor	r0, r0, r5
	vmov	s15, r0
	eor	r8, fp, r2
	vmov	r0, s5
	eor	r8, r8, r0
	vmov	r0, s0
	eor	r8, r8, r0
	eor	r8, r8, r10
	eor	r10, r3, r10
	eor	r8, r8, lr
	ldr	r3, [ip, #28]
	eor	r8, r8, r3
	str	r8, [ip, #28]
	vmov	r3, s2
	eor	r8, r8, r0
	eor	r10, r3, r10
	str	r8, [ip, #156]
	eor	r4, r4, r10
	ldr	r8, [ip, #24]
	eor	r4, r4, r8
	str	r4, [ip, #24]
	eor	r4, r4, r6
	str	r4, [ip, #152]
	vmov	r4, s8
	eor	r6, r6, r4
	eor	r4, r0, r4
	eor	r4, r4, r5
	eor	r0, r7, r0
	ldr	r5, [ip, #60]
	ldr	r8, [ip, #48]
	eor	r4, r4, r5
	str	r4, [ip, #60]
	eor	r4, r4, r1
	str	r4, [ip, #188]
	eor	r7, fp, r7
	vmov	r4, s4
	eor	r5, r4, r7
	eor	r5, r5, r10
	eor	r5, r5, r8
	str	r5, [ip, #48]
	eor	r5, r5, r4
	str	r5, [ip, #176]
	eor	r4, r3, r9
	eor	r4, r4, r0
	eor	r4, r4, lr
	vmov	r5, s10
	vmov	r10, s9
	eor	fp, r6, r10
	eor	r6, r2, r6
	vmov	s0, r4
	eor	r8, r5, lr
	eor	r1, r1, fp
	vmov	r4, s7
	eor	r1, r1, r4
	ldr	r2, [ip, #40]
	eor	r10, r10, r6
	eor	r1, r1, r2
	str	r1, [ip, #40]
	vmov	r2, s5
	eor	r1, r1, r2
	str	r1, [ip, #168]
	vmov	r1, s14
	eor	r1, r1, r6
	eor	r1, r1, r7
	ldr	r7, [ip, #56]
	eor	r1, r1, r7
	str	r1, [ip, #56]
	eor	r1, r1, r3
	str	r1, [ip, #184]
	eor	r3, r3, r6
	vmov	r1, s13
	eor	lr, lr, r3
	eor	lr, lr, r4
	ldr	r4, [ip, #12]
	eor	r1, r1, r3
	eor	lr, lr, r4
	str	lr, [ip, #12]
	eor	lr, lr, r5
	vmov	r4, s15
	eor	r3, r3, r4
	ldr	r5, [ip, #36]
	str	lr, [ip, #140]
	eor	r3, r3, r5
	str	r3, [ip, #36]
	eor	r3, r3, r9
	str	r3, [ip, #164]
	ldr	r3, [ip, #0]
	ldr	r5, [ip, #136]
	eor	r1, r1, r3
	str	r1, [ip, #0]
	vmov	r3, s12
	eor	r1, r1, r3
	eor	r3, r3, r0
	str	r1, [ip, #128]
	eor	r8, r8, r3
	eor	r10, r10, r3
	eor	r10, r10, r4
	eor	r0, r2, r0
	vmov	r1, s11
	eor	r0, r0, r1
	ldr	r1, [ip, #4]
	eor	r8, r8, fp
	eor	r0, r0, r1
	vmov	r1, s1
	str	r0, [ip, #4]
	eor	r0, r0, r1
	eor	r2, r1, r2
	str	r0, [ip, #132]
	ldr	r4, [ip, #32]
	vmov	r0, s6
	eor	r8, r8, r4
	ldr	r4, [ip, #8]
	eor	r2, r0, r2
	eor	r10, r10, r4
	str	r10, [ip, #8]
	eor	r10, r10, r5
	eor	r1, r1, fp
	ldr	r4, [ip, #160]
	str	r8, [ip, #32]
	eor	r8, r8, r4
	vmov	r4, s0
	str	r8, [ip, #160]
	eor	r4, r4, r2
	ldr	r5, [ip, #44]
	str	r10, [ip, #136]
	eor	r4, r4, r5
	ldr	r5, [ip, #16]
	str	r4, [ip, #44]
	eor	r1, r1, r5
	vmov	r5, s3
	str	r1, [ip, #16]
	eor	r1, r1, r5
	eor	r5, r5, r3
	str	r1, [ip, #144]
	ldr	r1, [ip, #172]
	eor	r5, r5, r2
	eor	r4, r4, r1
	ldr	r1, [ip, #20]
	str	r4, [ip, #172]
	eor	r5, r5, r1
	str	r5, [ip, #20]
	eor	r5, r5, r0
	str	r5, [ip, #148]
	add	ip, ip, #64
	ldr	r0, [ip, #136]
	ldr	r1, [ip, #140]
	ldr	r2, [ip, #144]
	ldr	r3, [ip, #148]
	ldr	r4, [ip, #152]
	ldr	r5, [ip, #156]
	ldr	r6, [ip, #160]
	ldr	r7, [ip, #164]
	ldr	r8, [ip, #168]
	ldr	r9, [ip, #172]
	ldr	r10, [ip, #176]
	ldr	fp, [ip, #180]
	ldr	lr, [ip, #184]
	vmov	s0, r5
	vmov	s2, r10
	ldr	r5, [ip, #188]
	eor	r10, r6, r0
	vmov	s1, r8
	vmov	s3, r0
	eor	r8, lr, r10
	vmov	s5, r8
	ldr	r8, [ip, #132]
	eor	r0, r4, r3
	vmov	s4, r4
	eor	r4, r1, r7
	vmov	s6, r8
	vmov	s7, r9
	eor	r8, r9, r4
	vmov	s8, r4
	ldr	r9, [ip, #128]
	eor	r4, r6, lr
	eor	r4, r4, r7
	vmov	s9, r4
	vmov	s10, r7
	eor	r4, r9, r7
	eor	r7, r5, r3
	vmov	s11, r9
	eor	r9, r6, r1
	eor	r6, r10, r8
	eor	r10, fp, r10
	vmov	s12, r10
	eor	r8, lr, r8
	eor	r8, r2, r8
	ldr	r10, [ip, #24]
	eor	r0, r0, r8
	eor	r0, r0, r10
	vmov	r10, s4
	str	r0, [ip, #24]
	eor	r0, r0, r10
	str	r0, [ip, #152]
	vmov	r0, s2
	vmov	s13, lr
	eor	lr, r0, fp
	eor	lr, lr, r8
	ldr	r8, [ip, #48]
	vmov	s4, r3
	eor	lr, lr, r8
	str	lr, [ip, #48]
	eor	lr, lr, r0
	str	lr, [ip, #176]
	vmov	r8, s1
	eor	r0, r0, r8
	eor	r10, r10, r0
	vmov	s2, r10
	eor	r4, r4, r10
	vmov	lr, s6
	vmov	r10, s0
	eor	r3, lr, r10
	eor	r3, r3, r0
	eor	r0, r0, r7
	vmov	s14, r7
	vmov	r7, s8
	eor	r3, r3, r7
	ldr	r1, [ip, #60]
	eor	r0, r0, r6
	eor	r3, r3, r1
	str	r3, [ip, #60]
	eor	r3, r3, r5
	str	r3, [ip, #188]
	ldr	r1, [ip, #52]
	ldr	r3, [ip, #12]
	eor	r0, r0, r1
	str	r0, [ip, #52]
	eor	r0, r0, fp
	str	r0, [ip, #180]
	eor	r0, r5, r2
	eor	r5, r8, r5
	eor	fp, fp, r10
	eor	r5, r5, r7
	eor	r9, r9, r0
	vmov	r1, s5
	eor	r4, r4, r0
	eor	r4, r4, r1
	eor	r4, r4, r3
	eor	r5, r5, fp
	ldr	r3, [ip, #4]
	str	r4, [ip, #12]
	eor	r5, r5, r3
	ldr	r3, [ip, #140]
	str	r5, [ip, #4]
	eor	r4, r4, r3
	eor	r5, r5, lr
	str	r5, [ip, #132]
	vmov	r3, s4
	eor	r5, r8, r10
	eor	r5, r5, r0
	eor	r5, r5, r6
	ldr	r6, [ip, #28]
	eor	r0, lr, r0
	eor	r5, r5, r6
	str	r5, [ip, #28]
	eor	r5, r5, r10
	str	r5, [ip, #156]
	vmov	r5, s9
	str	r4, [ip, #140]
	eor	fp, r3, fp
	eor	r4, r8, fp
	eor	r5, r5, r0
	eor	r7, r7, r0
	vmov	r0, s3
	eor	r7, r0, r7
	eor	r5, r5, r4
	ldr	r6, [ip, #44]
	ldr	r10, [ip, #0]
	eor	r5, r5, r6
	str	r5, [ip, #44]
	vmov	r6, s7
	eor	r5, r5, r6
	str	r5, [ip, #172]
	vmov	r5, s2
	eor	r6, r6, r5
	eor	r1, r6, r1
	eor	r1, r1, r10
	vmov	r10, s11
	str	r1, [ip, #0]
	eor	r1, r1, r10
	str	r1, [ip, #128]
	vmov	r1, s13
	eor	r5, r1, r5
	ldr	r0, [ip, #36]
	eor	r5, r5, r7
	eor	r5, r5, r0
	vmov	r0, s10
	str	r5, [ip, #36]
	eor	r5, r5, r0
	str	r5, [ip, #164]
	eor	r5, lr, r10
	eor	r10, r10, r6
	eor	fp, fp, r10
	eor	lr, lr, r3
	eor	lr, lr, r6
	eor	r5, r5, r2
	eor	r5, r5, r4
	vmov	r4, s12
	ldr	r6, [ip, #20]
	eor	r4, r4, r10
	eor	r5, r5, r6
	str	r5, [ip, #20]
	eor	r5, r5, r3
	ldr	r6, [ip, #16]
	str	r5, [ip, #148]
	eor	lr, lr, r6
	str	lr, [ip, #16]
	eor	lr, lr, r2
	eor	r7, r7, fp
	vmov	r3, s14
	eor	r0, r0, r10
	eor	r0, r0, r3
	ldr	r3, [ip, #40]
	eor	r9, r9, fp
	eor	r0, r0, r3
	str	r0, [ip, #40]
	ldr	r3, [ip, #56]
	eor	r0, r0, r8
	eor	r4, r4, r3
	str	r4, [ip, #56]
	ldr	r3, [ip, #8]
	str	r0, [ip, #168]
	eor	r7, r7, r3
	eor	r4, r4, r1
	str	r7, [ip, #8]
	vmov	r0, s3
	eor	r7, r7, r0
	ldr	r0, [ip, #32]
	str	lr, [ip, #144]
	eor	r9, r9, r0
	str	r4, [ip, #184]
	ldr	r0, [ip, #160]
	str	r9, [ip, #32]
	eor	r9, r9, r0
	str	r9, [ip, #160]
	str	r7, [ip, #136]
	add	ip, ip, #192
	ldr	r1, [ip, #156]
	ldr	r4, [ip, #160]
	ldr	r5, [ip, #164]
	ldr	r6, [ip, #168]
	ldr	r7, [ip, #172]
	ldr	r8, [ip, #176]
	ldr	r9, [ip, #180]
	ldr	r10, [ip, #184]
	ldr	fp, [ip, #188]
	vmov	s0, r10
	ldr	r0, [ip, #140]
	ldr	r2, [ip, #144]
	ldr	r3, [ip, #148]
	ldr	r10, [ip, #152]
	vmov	s4, r0
	vmov	s5, r6
	vmov	s3, r5
	vmov	s7, r3
	ldr	lr, [ip, #136]
	vmov	s2, r2
	vmov	s9, r7
	vmov	s1, lr
	vmov	s10, r4
	vmov	s8, r8
	eor	lr, r9, fp
	eor	lr, lr, r2
	eor	r2, r0, r5
	eor	r0, r6, fp
	eor	r6, r4, r7
	eor	fp, r10, r8
	eor	lr, lr, r6
	ldr	r8, [ip, #132]
	eor	r7, r0, r2
	vmov	r4, s2
	eor	r5, r9, r3
	eor	r2, r4, r2
	vmov	s6, lr
	eor	lr, r1, r3
	vmov	s11, lr
	ldr	r3, [ip, #128]
	vmov	r4, s1
	vmov	s14, r7
	eor	lr, r4, r6
	eor	r6, r6, r2
	eor	r5, r5, lr
	eor	r5, r5, r7
	ldr	r4, [ip, #52]
	vmov	s12, r3
	eor	r5, r5, r4
	str	r5, [ip, #52]
	eor	r5, r5, r9
	str	r5, [ip, #180]
	eor	r9, r3, r9
	vmov	r4, s0
	eor	r3, r4, r2
	eor	r5, r4, lr
	vmov	s13, r5
	eor	r5, r8, r1
	eor	r7, r4, r5
	eor	r5, r9, r5
	vmov	s15, r5
	eor	r5, r10, r0
	eor	r0, r0, fp
	eor	r5, r5, r2
	ldr	r2, [ip, #28]
	eor	r9, r0, r9
	eor	r5, r5, lr
	eor	r6, r6, r9
	eor	lr, lr, r9
	eor	r5, r5, r2
	ldr	r9, [ip, #32]
	str	r5, [ip, #28]
	eor	r5, r5, r1
	vmov	r1, s4
	str	r5, [ip, #156]
	ldr	r2, [ip, #56]
	vmov	r5, s9
	eor	lr, lr, r2
	vmov	r2, s11
	eor	r6, r6, r2
	eor	r6, r6, r9
	eor	r2, r10, r2
	str	lr, [ip, #56]
	eor	lr, lr, r4
	str	r6, [ip, #32]
	vmov	r9, s10
	eor	r4, r9, r4
	str	lr, [ip, #184]
	eor	r4, r4, r8
	eor	r4, r4, r1
	eor	r6, r6, r9
	eor	r9, r9, r3
	str	r6, [ip, #160]
	eor	r3, r5, r3
	ldr	r6, [ip, #24]
	eor	r2, r2, r3
	eor	r2, r2, r6
	str	r2, [ip, #24]
	eor	r2, r2, r10
	str	r2, [ip, #152]
	ldr	r6, [ip, #48]
	ldr	r10, [ip, #60]
	vmov	r2, s8
	eor	r3, r2, r3
	eor	r3, r3, r6
	str	r3, [ip, #48]
	vmov	r6, s15
	eor	r3, r3, r2
	str	r3, [ip, #176]
	vmov	r3, s14
	eor	r2, r2, r3
	eor	r2, r2, r7
	eor	r3, r3, r6
	eor	r2, r2, r10
	ldr	r10, [ip, #4]
	str	r2, [ip, #60]
	eor	r3, r3, r10
	ldr	r10, [ip, #188]
	str	r3, [ip, #4]
	eor	r2, r2, r10
	vmov	r10, s12
	eor	r3, r3, r8
	str	r3, [ip, #132]
	vmov	r3, s5
	eor	r8, r8, r3
	eor	fp, fp, r8
	str	r2, [ip, #188]
	ldr	r2, [ip, #0]
	vmov	r8, s13
	eor	r8, r8, fp
	eor	r8, r8, r2
	str	r8, [ip, #0]
	eor	fp, r5, fp
	eor	r8, r8, r10
	eor	r10, r10, r0
	str	r8, [ip, #128]
	vmov	r8, s1
	ldr	r2, [ip, #16]
	eor	r0, r8, r0
	eor	r9, r9, r10
	eor	fp, fp, r2
	vmov	r2, s2
	str	fp, [ip, #16]
	eor	fp, fp, r2
	eor	r2, r2, r0
	ldr	r0, [ip, #12]
	str	fp, [ip, #144]
	eor	r9, r9, r0
	eor	r4, r4, r2
	str	r9, [ip, #12]
	eor	r9, r9, r1
	ldr	r0, [ip, #36]
	str	r9, [ip, #140]
	eor	r4, r4, r0
	vmov	r0, s3
	vmov	r1, s7
	str	r4, [ip, #36]
	eor	r4, r4, r0
	eor	r0, r0, r1
	str	r4, [ip, #164]
	vmov	r4, s6
	eor	r4, r4, r0
	eor	r4, r4, r7
	ldr	r7, [ip, #40]
	eor	r10, r0, r10
	eor	r10, r10, r7
	str	r10, [ip, #40]
	eor	r10, r10, r3
	ldr	r7, [ip, #44]
	str	r10, [ip, #168]
	eor	r3, r3, r6
	eor	r4, r4, r7
	str	r4, [ip, #44]
	eor	r4, r4, r5
	eor	r5, r5, r6
	eor	r5, r5, r0
	eor	r5, r5, r2
	ldr	r0, [ip, #8]
	str	r4, [ip, #172]
	eor	r5, r5, r0
	ldr	r0, [ip, #20]
	str	r5, [ip, #8]
	eor	r5, r5, r8
	str	r5, [ip, #136]
	eor	r3, r3, r0
	str	r3, [ip, #20]
	eor	r3, r3, r1
	str	r3, [ip, #148]
	add	ip, ip, #64
	ldr	r1, [ip, #148]
	ldr	r2, [ip, #152]
	ldr	r3, [ip, #156]
	ldr	r4, [ip, #160]
	ldr	r5, [ip, #164]
	ldr	r6, [ip, #168]
	ldr	r7, [ip, #172]
	ldr	r8, [ip, #176]
	ldr	r9, [ip, #180]
	ldr	r10, [ip, #184]
	ldr	fp, [ip, #188]
	vmov	s1, r9
	eor	lr, fp, r5
	eor	lr, lr, r1
	vmov	s0, fp
	vmov	s2, lr
	ldr	lr, [ip, #136]
	ldr	fp, [ip, #140]
	ldr	r0, [ip, #144]
	ldr	r9, [ip, #132]
	vmov	s3, r1
	eor	r1, r4, r9
	eor	r1, r1, lr
	eor	r1, r1, fp
	vmov	s5, lr
	vmov	s4, r1
	vmov	s6, r4
	eor	r4, r2, r8
	eor	lr, r10, r0
	vmov	s7, r10
	eor	r10, r9, r4
	vmov	s8, r4
	eor	r4, fp, r5
	vmov	s9, r5
	eor	r5, r2, r0
	ldr	r1, [ip, #24]
	eor	r10, r6, r10
	vmov	s10, r6
	eor	r6, r4, lr
	vmov	s11, r5
	vmov	s13, lr
	ldr	fp, [ip, #16]
	vmov	s12, r6
	eor	r5, r7, r6
	eor	r6, r2, r3
	vmov	lr, s3
	eor	r6, r6, lr
	eor	r6, r6, r5
	eor	r6, r6, r1
	str	r6, [ip, #24]
	eor	r6, r6, r2
	str	r6, [ip, #152]
	eor	r6, r7, r10
	eor	r6, r6, fp
	str	r6, [ip, #16]
	eor	r6, r6, r0
	str	r6, [ip, #144]
	vmov	r6, s6
	eor	fp, r6, r7
	vmov	r6, s2
	ldr	r1, [ip, #48]
	eor	r5, r8, r5
	eor	r5, r5, r1
	str	r5, [ip, #48]
	eor	r5, r5, r8
	vmov	r1, s7
	str	r5, [ip, #176]
	eor	r5, r0, r4
	eor	r8, r8, r1
	eor	r8, r8, r9
	vmov	s2, r9
	ldr	r2, [ip, #128]
	eor	r8, r8, r3
	eor	r6, r6, fp
	vmov	r9, s13
	eor	r6, r6, r9
	vmov	s14, r6
	eor	r5, r5, fp
	vmov	lr, s5
	vmov	r6, s11
	eor	fp, lr, fp
	vmov	s11, r5
	eor	r5, r7, lr
	eor	r5, r5, r0
	vmov	r0, s1
	eor	lr, r0, fp
	eor	r6, r6, fp
	eor	fp, r1, fp
	eor	fp, fp, r10
	ldr	r10, [ip, #0]
	vmov	s15, lr
	eor	fp, fp, r10
	str	fp, [ip, #0]
	eor	fp, fp, r2
	str	fp, [ip, #128]
	vmov	fp, s0
	vmov	r10, s10
	eor	r1, r10, fp
	eor	r4, r1, r4
	vmov	lr, s8
	eor	r1, r1, lr
	eor	r8, r8, r4
	eor	r6, r6, r4
	ldr	lr, [ip, #28]
	eor	r6, r6, lr
	str	r6, [ip, #28]
	eor	r6, r6, r3
	ldr	lr, [ip, #60]
	str	r6, [ip, #156]
	eor	r8, r8, lr
	str	r8, [ip, #60]
	eor	r8, r8, fp
	str	r8, [ip, #188]
	vmov	r8, s4
	eor	r8, r8, r1
	eor	r8, r8, r9
	ldr	r6, [ip, #36]
	eor	r1, r2, r1
	eor	r8, r8, r6
	str	r8, [ip, #36]
	vmov	r6, s9
	eor	r8, r8, r6
	str	r8, [ip, #164]
	vmov	r8, s11
	eor	r3, r0, r3
	vmov	r9, s2
	eor	r8, r8, r3
	eor	r3, r9, r3
	vmov	fp, s14
	eor	r5, r5, r3
	eor	r2, r2, r3
	eor	fp, fp, r3
	ldr	r3, [ip, #44]
	eor	fp, fp, r3
	str	fp, [ip, #44]
	eor	fp, fp, r7
	vmov	r3, s3
	eor	r7, r3, r1
	eor	r6, r6, r7
	eor	r8, r8, r7
	str	fp, [ip, #172]
	ldr	r7, [ip, #40]
	eor	r5, r5, r6
	eor	r6, r6, r7
	str	r6, [ip, #40]
	eor	r6, r6, r10
	eor	r10, r10, r2
	eor	r2, r4, r2
	str	r6, [ip, #168]
	ldr	r6, [ip, #32]
	eor	r4, r3, r4
	eor	r8, r8, r6
	ldr	r6, [ip, #8]
	str	r8, [ip, #32]
	eor	r5, r5, r6
	ldr	r6, [ip, #4]
	str	r5, [ip, #8]
	eor	r2, r2, r6
	str	r2, [ip, #4]
	ldr	r6, [ip, #20]
	vmov	r7, s5
	eor	r5, r5, r7
	eor	r10, r10, r6
	str	r5, [ip, #136]
	str	r10, [ip, #20]
	vmov	r6, s6
	eor	r8, r8, r6
	vmov	r5, s15
	eor	r4, r4, r5
	eor	r10, r10, r3
	ldr	r7, [ip, #52]
	eor	r2, r2, r9
	eor	r4, r4, r7
	str	r4, [ip, #52]
	eor	r4, r4, r0
	str	r8, [ip, #160]
	eor	r5, r1, r5
	eor	r6, r6, r1
	vmov	r1, s12
	eor	r6, r6, r1
	ldr	r1, [ip, #56]
	str	r2, [ip, #132]
	eor	r5, r5, r1
	str	r10, [ip, #148]
	str	r4, [ip, #180]
	str	r5, [ip, #56]
	vmov	r0, s7
	eor	r5, r5, r0
	ldr	r0, [ip, #12]
	str	r5, [ip, #184]
	eor	r6, r6, r0
	str	r6, [ip, #12]
	ldr	r0, [ip, #140]
	eor	r6, r6, r0
	str	r6, [ip, #140]
	add	ip, ip, #192
	ldr	r0, [ip, #156]
	ldr	r1, [ip, #160]
	ldr	r2, [ip, #164]
	ldr	r3, [ip, #168]
	ldr	r4, [ip, #172]
	ldr	r5, [ip, #176]
	ldr	r6, [ip, #180]
	ldr	r7, [ip, #184]
	ldr	r8, [ip, #188]
	ldr	r9, [ip, #144]
	ldr	lr, [ip, #148]
	vmov	s0, r0
	ldr	r0, [ip, #140]
	vmov	s2, r3
	vmov	s1, lr
	ldr	r3, [ip, #132]
	ldr	r10, [ip, #136]
	vmov	s5, r8
	vmov	s3, r2
	eor	r2, r1, r9
	vmov	s4, r2
	ldr	lr, [ip, #152]
	eor	r8, r1, r3
	eor	r8, r8, lr
	vmov	s6, r3
	vmov	s8, r8
	ldr	fp, [ip, #56]
	ldr	r3, [ip, #128]
	eor	r2, r1, r7
	vmov	s7, r1
	eor	r1, r3, lr
	eor	r8, r4, r10
	eor	r8, r8, r1
	eor	r1, r6, r1
	vmov	s9, r6
	eor	r6, r7, r10
	eor	r6, r6, r9
	vmov	s10, r9
	eor	r9, r4, r0
	vmov	s11, r0
	eor	r0, r3, r4
	eor	r3, r5, r2
	eor	r8, r8, r3
	eor	r8, r8, fp
	str	r8, [ip, #56]
	eor	r8, r8, r7
	vmov	s13, r0
	vmov	r7, s5
	str	r8, [ip, #184]
	eor	r8, r10, r7
	vmov	s12, r3
	vmov	fp, s3
	eor	r3, fp, r9
	ldr	r0, [ip, #24]
	eor	r6, r6, r3
	eor	r6, r6, r0
	str	r6, [ip, #24]
	eor	r6, r6, lr
	vmov	r0, s2
	eor	lr, r0, r8
	str	r6, [ip, #152]
	eor	r6, r4, r0
	eor	lr, lr, r1
	vmov	r4, s10
	vmov	s14, r9
	eor	r9, r5, r4
	eor	lr, lr, r9
	eor	lr, lr, r3
	ldr	r4, [ip, #8]
	eor	r3, r7, r3
	eor	lr, lr, r4
	vmov	r4, s8
	str	lr, [ip, #8]
	eor	lr, lr, r10
	vmov	r10, s4
	str	lr, [ip, #136]
	ldr	lr, [ip, #48]
	eor	r10, r10, r3
	eor	r10, r10, lr
	str	r10, [ip, #48]
	eor	r10, r10, r5
	str	r10, [ip, #176]
	vmov	s4, r3
	eor	r4, r4, r9
	vmov	r10, s0
	vmov	lr, s11
	eor	r7, r10, lr
	eor	r7, r7, fp
	eor	r7, r7, r2
	vmov	r3, s1
	eor	r7, r7, r9
	vmov	s8, r9
	eor	r9, r3, r8
	eor	r8, lr, r8
	eor	r4, r4, r8
	ldr	lr, [ip, #36]
	eor	r4, r4, lr
	str	r4, [ip, #36]
	eor	r4, r4, fp
	str	r4, [ip, #164]
	eor	r4, r3, r1
	eor	r5, r5, r4
	ldr	lr, [ip, #32]
	eor	r7, r7, r4
	eor	r7, r7, lr
	vmov	lr, s7
	str	r7, [ip, #32]
	eor	r7, r7, lr
	str	r7, [ip, #160]
	eor	lr, lr, fp
	eor	lr, lr, r9
	eor	r5, r5, r6
	eor	lr, lr, r6
	ldr	r6, [ip, #40]
	ldr	r7, [ip, #20]
	eor	r5, r5, r6
	ldr	r6, [ip, #28]
	str	r5, [ip, #40]
	eor	lr, lr, r6
	eor	r5, r5, r0
	str	lr, [ip, #28]
	eor	lr, lr, r10
	str	lr, [ip, #156]
	str	r5, [ip, #168]
	eor	r10, r10, r0
	eor	r4, r10, r4
	eor	r4, r4, r7
	vmov	r5, s14
	eor	r0, r0, r5
	eor	r0, r0, r2
	str	r4, [ip, #20]
	eor	r4, r4, r3
	ldr	r2, [ip, #52]
	eor	r0, r0, r9
	eor	r0, r0, r2
	str	r0, [ip, #52]
	vmov	r2, s9
	eor	r0, r0, r2
	str	r0, [ip, #180]
	vmov	r0, s6
	eor	r10, r0, r10
	vmov	r6, s8
	eor	fp, fp, r10
	eor	r1, r1, fp
	vmov	r7, s13
	eor	r6, r10, r6
	eor	r7, r7, r6
	ldr	lr, [ip, #16]
	eor	r6, r3, r6
	eor	r7, r7, lr
	vmov	lr, s12
	eor	r9, r9, lr
	eor	r5, r5, r10
	eor	r5, r5, lr
	ldr	lr, [ip, #0]
	str	r7, [ip, #16]
	eor	r5, r5, lr
	str	r5, [ip, #0]
	ldr	lr, [ip, #128]
	eor	r2, r2, r10
	eor	r5, r5, lr
	str	r5, [ip, #128]
	ldr	r5, [ip, #44]
	vmov	r3, s4
	eor	r6, r6, r5
	eor	r2, r2, r3
	ldr	r3, [ip, #60]
	str	r6, [ip, #44]
	eor	r2, r2, r3
	str	r4, [ip, #148]
	eor	r1, r1, r8
	str	r2, [ip, #60]
	vmov	r3, s5
	eor	r2, r2, r3
	str	r2, [ip, #188]
	vmov	r2, s10
	eor	r7, r7, r2
	eor	r9, r9, fp
	ldr	r2, [ip, #12]
	str	r7, [ip, #144]
	eor	r9, r9, r2
	ldr	r2, [ip, #172]
	str	r9, [ip, #12]
	eor	r6, r6, r2
	ldr	r2, [ip, #4]
	str	r6, [ip, #172]
	eor	r1, r1, r2
	str	r1, [ip, #4]
	vmov	r2, s11
	eor	r9, r9, r2
	eor	r1, r1, r0
	str	r9, [ip, #140]
	str	r1, [ip, #132]
	add	ip, ip, #64
	ldr	r0, [ip, #128]
	ldr	r1, [ip, #132]
	ldr	r2, [ip, #136]
	ldr	r3, [ip, #140]
	ldr	r4, [ip, #144]
	ldr	r5, [ip, #148]
	ldr	r6, [ip, #152]
	ldr	r7, [ip, #156]
	ldr	r8, [ip, #160]
	ldr	r9, [ip, #164]
	ldr	r10, [ip, #168]
	ldr	fp, [ip, #172]
	ldr	lr, [ip, #176]
	vmov	s2, r10
	vmov	s0, r7
	vmov	s1, r5
	vmov	s3, r3
	ldr	r7, [ip, #180]
	ldr	r5, [ip, #184]
	ldr	r10, [ip, #188]
	vmov	s4, r4
	eor	r4, r10, r9
	vmov	s5, r4
	eor	r4, r1, r2
	eor	r4, r4, r10
	vmov	s6, r1
	vmov	s9, r10
	ldr	r3, [ip, #56]
	eor	r4, r4, r6
	vmov	s8, r8
	eor	r1, r8, lr
	vmov	s7, lr
	eor	r8, fp, r2
	eor	r10, r0, r6
	eor	r8, r8, r10
	eor	lr, r5, r1
	eor	r8, r8, lr
	eor	r8, r8, r3
	str	r8, [ip, #56]
	eor	r8, r8, r5
	str	r8, [ip, #184]
	eor	r5, r5, r2
	eor	r10, r7, r10
	eor	r3, r9, r5
	vmov	r8, s5
	vmov	s10, r0
	eor	r0, r2, r8
	vmov	r2, s3
	vmov	s11, r7
	vmov	r8, s4
	eor	r7, r2, r8
	eor	r4, r4, r7
	eor	r4, r4, r1
	ldr	r1, [ip, #36]
	vmov	s14, r7
	eor	r4, r4, r1
	str	r4, [ip, #36]
	eor	r4, r4, r9
	eor	r9, r9, r7
	eor	r9, r9, lr
	vmov	s12, r9
	str	r4, [ip, #164]
	vmov	r1, s2
	vmov	r9, s1
	eor	r4, fp, r1
	eor	r1, r9, r10
	eor	r10, r10, r0
	vmov	s13, r1
	eor	r1, fp, r7
	eor	r3, r3, r1
	ldr	fp, [ip, #24]
	eor	r0, r9, r0
	eor	r3, r3, fp
	str	r3, [ip, #24]
	eor	r3, r3, r6
	str	r3, [ip, #152]
	vmov	r6, s9
	vmov	r3, s8
	eor	fp, r3, r6
	eor	fp, fp, r9
	vmov	r9, s0
	vmov	r7, s6
	vmov	s15, r10
	eor	r10, r9, r7
	eor	r9, r2, r4
	eor	fp, fp, r9
	eor	fp, fp, r5
	ldr	r5, [ip, #52]
	eor	r9, r10, r9
	eor	fp, fp, r5
	vmov	r5, s11
	str	fp, [ip, #52]
	eor	fp, fp, r5
	str	fp, [ip, #180]
	vmov	s11, r4
	vmov	fp, s5
	eor	r5, r5, fp
	eor	r5, r5, r9
	ldr	r4, [ip, #60]
	eor	fp, r3, fp
	eor	r5, r5, r4
	str	r5, [ip, #60]
	eor	r5, r5, r6
	str	r5, [ip, #188]
	eor	fp, fp, r1
	ldr	r1, [ip, #48]
	ldr	r4, [ip, #0]
	eor	fp, fp, r1
	eor	r9, lr, r9
	eor	r9, r9, r4
	str	fp, [ip, #48]
	vmov	r1, s7
	eor	fp, fp, r1
	str	fp, [ip, #176]
	vmov	r4, s10
	str	r9, [ip, #0]
	eor	r9, r9, r4
	eor	r4, r4, r8
	str	r9, [ip, #128]
	eor	r4, r4, r10
	vmov	r5, s2
	eor	r10, r5, r10
	eor	lr, lr, r10
	ldr	r6, [ip, #12]
	eor	lr, lr, r0
	eor	lr, lr, r6
	str	lr, [ip, #12]
	eor	lr, lr, r2
	eor	r2, r2, r10
	vmov	r6, s15
	eor	r2, r2, r6
	ldr	r9, [ip, #4]
	str	lr, [ip, #140]
	eor	r2, r2, r9
	str	r2, [ip, #4]
	eor	r2, r2, r7
	str	r2, [ip, #132]
	vmov	r2, s11
	eor	r7, r1, r2
	eor	r2, r3, r2
	eor	r2, r2, r0
	vmov	r0, s14
	eor	r0, r0, r7
	eor	r0, r0, r6
	ldr	r6, [ip, #8]
	eor	r1, r1, r8
	eor	r0, r0, r6
	ldr	r6, [ip, #28]
	str	r0, [ip, #8]
	eor	r2, r2, r6
	vmov	r6, s1
	eor	r1, r1, r6
	str	r2, [ip, #28]
	vmov	r9, s0
	eor	r2, r2, r9
	str	r2, [ip, #156]
	ldr	r2, [ip, #136]
	eor	r1, r1, r10
	eor	r0, r0, r2
	str	r0, [ip, #136]
	ldr	r0, [ip, #44]
	eor	r4, r4, r7
	eor	r1, r1, r0
	ldr	r0, [ip, #16]
	str	r1, [ip, #44]
	eor	r4, r4, r0
	ldr	r0, [ip, #172]
	str	r4, [ip, #16]
	eor	r1, r1, r0
	vmov	r0, s13
	eor	r4, r4, r8
	str	r1, [ip, #172]
	str	r4, [ip, #144]
	eor	r9, r9, r0
	eor	r7, r7, r0
	vmov	r0, s12
	eor	r0, r0, r9
	ldr	r1, [ip, #32]
	eor	r9, r5, r9
	eor	r0, r0, r1
	str	r0, [ip, #32]
	eor	r0, r0, r3
	str	r0, [ip, #160]
	ldr	r0, [ip, #20]
	eor	r9, r9, r0
	str	r9, [ip, #20]
	ldr	r0, [ip, #40]
	eor	r9, r9, r6
	eor	r7, r7, r0
	str	r7, [ip, #40]
	eor	r7, r7, r5
	str	r9, [ip, #148]
	str	r7, [ip, #168]
	add	ip, ip, #192
	ldr	r0, [ip, #184]
	ldr	r1, [ip, #188]
	ldr	r6, [ip, #140]
	ldr	r9, [ip, #144]
	ldr	r7, [ip, #148]
	ldr	r4, [ip, #152]
	ldr	r5, [ip, #156]
	ldr	fp, [ip, #160]
	ldr	r10, [ip, #164]
	ldr	r8, [ip, #168]
	ldr	lr, [ip, #180]
	vmov	s0, fp
	vmov	s1, lr
	ldr	fp, [ip, #172]
	ldr	lr, [ip, #176]
	ldr	r2, [ip, #24]
	vmov	s2, lr
	ldr	r3, [ip, #136]
	eor	lr, r6, r10
	vmov	s3, r6
	eor	r6, r5, r8
	vmov	s4, r6
	eor	r6, fp, lr
	vmov	s5, fp
	eor	fp, r8, r10
	vmov	s7, r10
	vmov	s6, r8
	eor	r10, r5, r0
	eor	r10, r10, r3
	eor	r10, r10, r9
	eor	r10, r10, r6
	eor	r10, r10, r2
	vmov	r2, s1
	str	r10, [ip, #24]
	eor	r10, r10, r4
	str	r10, [ip, #152]
	eor	r8, r1, r7
	vmov	s8, r7
	eor	r10, r2, r4
	eor	r7, r3, r1
	eor	r4, r4, r7
	vmov	s9, r4
	eor	r4, r2, r7
	eor	r6, r2, r6
	vmov	s10, r4
	vmov	r4, s0
	eor	r3, r4, r0
	eor	r8, r8, r3
	vmov	s11, r8
	vmov	s14, r3
	ldr	r2, [ip, #132]
	vmov	r8, s2
	vmov	s12, r0
	eor	r0, r8, lr
	vmov	s13, r0
	vmov	r0, s4
	eor	lr, r0, lr
	eor	lr, lr, r7
	eor	lr, lr, r10
	ldr	r3, [ip, #4]
	eor	lr, lr, r3
	ldr	r3, [ip, #128]
	str	lr, [ip, #4]
	eor	lr, lr, r2
	str	lr, [ip, #132]
	eor	lr, r5, r2
	vmov	s15, lr
	eor	lr, r4, r1
	eor	lr, lr, r9
	eor	r10, r3, r10
	ldr	r4, [ip, #48]
	eor	lr, lr, r6
	eor	lr, lr, r4
	str	lr, [ip, #48]
	eor	lr, lr, r8
	str	lr, [ip, #176]
	eor	r4, r9, r10
	eor	r10, r8, r10
	vmov	lr, s5
	eor	r8, r8, lr
	eor	fp, fp, r8
	eor	fp, fp, r7
	eor	fp, fp, r4
	ldr	r7, [ip, #8]
	vmov	s2, r10
	eor	fp, fp, r7
	eor	r4, r0, r4
	ldr	r7, [ip, #20]
	str	fp, [ip, #8]
	eor	r4, r4, r7
	str	r4, [ip, #20]
	vmov	r7, s8
	eor	r4, r4, r7
	str	r4, [ip, #148]
	ldr	r4, [ip, #136]
	vmov	lr, s3
	eor	fp, fp, r4
	str	fp, [ip, #136]
	vmov	fp, s14
	eor	r4, r3, r8
	eor	r4, r4, fp
	vmov	s14, r8
	vmov	r10, s9
	eor	fp, lr, fp
	eor	r4, r4, r10
	ldr	r8, [ip, #56]
	eor	r4, r4, r8
	str	r4, [ip, #56]
	vmov	r8, s12
	eor	r4, r4, r8
	str	r4, [ip, #184]
	eor	r4, r9, r7
	eor	r7, r2, r0
	eor	r2, r2, r9
	eor	r8, r8, r7
	eor	r8, r8, r6
	ldr	r6, [ip, #60]
	eor	r2, r2, r10
	eor	r8, r8, r6
	str	r8, [ip, #60]
	eor	r8, r8, r1
	str	r8, [ip, #188]
	vmov	r6, s13
	vmov	r1, s11
	eor	r1, r1, r7
	eor	r1, r1, r6
	eor	r2, r2, r6
	ldr	r6, [ip, #12]
	eor	r7, r3, r7
	eor	r1, r1, r6
	str	r1, [ip, #12]
	eor	r1, r1, lr
	str	r1, [ip, #140]
	ldr	r1, [ip, #36]
	vmov	r6, s14
	eor	r2, r2, r1
	str	r2, [ip, #36]
	vmov	r1, s7
	eor	r2, r2, r1
	str	r2, [ip, #164]
	eor	r2, r5, r4
	eor	r2, r2, fp
	eor	fp, r6, fp
	eor	r6, r6, r4
	vmov	r8, s15
	vmov	r4, s2
	eor	r2, r2, r4
	eor	r7, r7, r6
	eor	r8, r8, r6
	ldr	r6, [ip, #32]
	ldr	lr, [ip, #44]
	eor	r2, r2, r6
	eor	r8, r8, lr
	vmov	r6, s0
	str	r2, [ip, #32]
	eor	r2, r2, r6
	str	r2, [ip, #160]
	vmov	r2, s5
	eor	r6, r6, r2
	eor	r6, r6, r1
	str	r8, [ip, #44]
	eor	r8, r8, r2
	ldr	r1, [ip, #16]
	str	r8, [ip, #172]
	eor	r7, r7, r1
	vmov	r1, s8
	eor	r6, r6, r1
	eor	r6, r6, r0
	str	r7, [ip, #16]
	eor	r7, r7, r9
	str	r7, [ip, #144]
	vmov	r2, s6
	eor	r1, r2, r1
	vmov	r7, s10
	eor	r7, r7, r1
	eor	r4, r1, r4
	eor	r0, r0, fp
	eor	r6, r6, r10
	ldr	r1, [ip, #52]
	eor	r7, r7, fp
	eor	r7, r7, r1
	ldr	r1, [ip, #0]
	str	r7, [ip, #52]
	eor	r0, r0, r1
	str	r0, [ip, #0]
	ldr	r1, [ip, #40]
	eor	r0, r0, r3
	eor	r4, r4, r1
	str	r4, [ip, #40]
	str	r0, [ip, #128]
	eor	r4, r4, r2
	vmov	r0, s1
	eor	r7, r7, r0
	ldr	r0, [ip, #28]
	str	r4, [ip, #168]
	eor	r6, r6, r0
	str	r6, [ip, #28]
	eor	r6, r6, r5
	str	r7, [ip, #180]
	str	r6, [ip, #156]
	add	ip, ip, #64
	ldr	r8, [ip, #128]
	ldr	r0, [ip, #132]
	ldr	r2, [ip, #156]
	ldr	r5, [ip, #160]
	ldr	r3, [ip, #164]
	ldr	fp, [ip, #168]
	ldr	lr, [ip, #172]
	ldr	r1, [ip, #176]
	ldr	r7, [ip, #180]
	ldr	r6, [ip, #184]
	ldr	r10, [ip, #188]
	vmov	s4, fp
	vmov	s0, r2
	ldr	r9, [ip, #56]
	vmov	s1, r0
	ldr	r2, [ip, #136]
	ldr	r4, [ip, #140]
	ldr	r0, [ip, #144]
	vmov	s11, r5
	eor	fp, r6, r4
	vmov	s9, lr
	vmov	s2, r0
	ldr	r0, [ip, #148]
	vmov	s6, r8
	vmov	s5, fp
	eor	fp, r5, r6
	vmov	s7, r4
	eor	fp, fp, r8
	eor	r8, r5, r4
	vmov	s3, r0
	eor	r8, r8, r7
	eor	r4, lr, r2
	ldr	r0, [ip, #152]
	eor	fp, fp, r1
	eor	r4, r10, r4
	eor	fp, fp, r0
	eor	fp, fp, r4
	eor	fp, fp, r9
	eor	r9, r7, r0
	str	fp, [ip, #56]
	eor	fp, fp, r6
	str	fp, [ip, #184]
	vmov	fp, s4
	eor	r6, r10, r3
	eor	r8, r8, r6
	vmov	s8, r8
	eor	r8, fp, r7
	eor	r8, r8, r4
	vmov	r4, s5
	eor	r10, r3, r4
	vmov	s5, r10
	eor	r4, r5, r4
	vmov	r5, s2
	vmov	r10, s1
	vmov	s10, r8
	vmov	r8, s7
	eor	lr, r10, r1
	eor	lr, lr, r8
	eor	lr, lr, r5
	eor	r5, r10, r7
	vmov	s12, r5
	eor	r5, r1, r4
	vmov	s13, r5
	eor	r5, r2, r6
	vmov	s15, r5
	eor	r6, r6, r4
	vmov	s14, r6
	eor	r6, r0, r5
	ldr	r0, [ip, #36]
	eor	lr, lr, r6
	eor	lr, lr, r0
	vmov	r0, s0
	str	lr, [ip, #36]
	eor	lr, lr, r3
	eor	r3, r0, fp
	str	lr, [ip, #164]
	eor	lr, r8, r3
	eor	lr, lr, r9
	eor	lr, lr, r5
	ldr	r5, [ip, #4]
	vmov	r8, s6
	eor	r9, r8, r9
	eor	lr, lr, r5
	vmov	r5, s2
	str	lr, [ip, #4]
	ldr	r8, [ip, #20]
	eor	lr, lr, r10
	str	lr, [ip, #132]
	eor	lr, r5, r9
	eor	r5, r3, lr
	eor	r9, fp, r9
	vmov	s1, r9
	eor	r5, r5, r8
	vmov	r8, s3
	str	r5, [ip, #20]
	eor	lr, r0, lr
	eor	r5, r5, r8
	str	r5, [ip, #148]
	vmov	r5, s11
	eor	r0, r5, r8
	eor	r8, r1, r8
	eor	r4, r8, r4
	eor	r10, r10, r8
	eor	lr, lr, r4
	eor	r8, r8, r9
	vmov	r9, s10
	eor	r9, r9, r4
	ldr	r4, [ip, #52]
	eor	r9, r9, r4
	str	r9, [ip, #52]
	ldr	r4, [ip, #32]
	eor	r9, r9, r7
	str	r9, [ip, #180]
	vmov	r7, s9
	eor	lr, lr, r4
	ldr	r4, [ip, #40]
	vmov	r9, s12
	eor	r8, r8, r4
	str	lr, [ip, #32]
	str	r8, [ip, #40]
	eor	r8, r8, fp
	ldr	fp, [ip, #12]
	eor	lr, lr, r5
	str	r8, [ip, #168]
	ldr	r4, [ip, #0]
	vmov	r8, s13
	eor	r5, r3, r10
	eor	r3, r7, r3
	eor	r8, r8, r3
	eor	r8, r8, r4
	str	r8, [ip, #0]
	str	lr, [ip, #160]
	eor	r0, r0, r3
	eor	r0, r0, r6
	eor	r9, r9, r3
	vmov	r4, s7
	vmov	r6, s14
	eor	r6, r6, r5
	vmov	r3, s5
	eor	r6, r6, fp
	str	r6, [ip, #12]
	eor	r6, r6, r4
	ldr	fp, [ip, #28]
	eor	r9, r9, r3
	eor	r0, r0, fp
	ldr	fp, [ip, #60]
	str	r6, [ip, #140]
	vmov	r4, s0
	ldr	r6, [ip, #188]
	eor	r3, r2, r3
	str	r0, [ip, #28]
	eor	r9, r9, fp
	eor	r0, r0, r4
	str	r9, [ip, #60]
	eor	r9, r9, r6
	str	r9, [ip, #188]
	vmov	r6, s2
	str	r0, [ip, #156]
	vmov	r0, s6
	eor	r8, r8, r0
	str	r8, [ip, #128]
	eor	r8, r7, r6
	eor	r4, r4, r8
	eor	r3, r3, r4
	eor	r0, r0, r8
	eor	r0, r0, r5
	eor	r10, r10, r4
	ldr	r4, [ip, #44]
	ldr	r5, [ip, #16]
	eor	r10, r10, r4
	ldr	r4, [ip, #48]
	eor	r0, r0, r5
	str	r10, [ip, #44]
	eor	r10, r10, r7
	str	r0, [ip, #16]
	vmov	r5, s8
	eor	r0, r0, r6
	str	r0, [ip, #144]
	str	r10, [ip, #172]
	eor	r5, r5, r8
	ldr	r0, [ip, #24]
	eor	r5, r5, r4
	eor	r3, r3, r0
	str	r5, [ip, #48]
	ldr	r0, [ip, #152]
	str	r3, [ip, #24]
	eor	r5, r5, r1
	vmov	r4, s15
	str	r5, [ip, #176]
	eor	r3, r3, r0
	eor	r1, r1, r8
	str	r3, [ip, #152]
	ldr	r0, [ip, #8]
	eor	r1, r1, r4
	vmov	r4, s1
	eor	r1, r1, r4
	eor	r1, r1, r0
	str	r1, [ip, #8]
	eor	r1, r1, r2
	str	r1, [ip, #136]
	add	ip, ip, #192
	ldr	r0, [ip, #180]
	ldr	r1, [ip, #184]
	ldr	r2, [ip, #188]
	ldr	r6, [ip, #136]
	ldr	r8, [ip, #140]
	ldr	r10, [ip, #128]
	ldr	r3, [ip, #132]
	vmov	s0, r6
	ldr	r9, [ip, #160]
	ldr	r6, [ip, #164]
	ldr	r5, [ip, #168]
	ldr	r7, [ip, #60]
	ldr	lr, [ip, #156]
	vmov	s1, r0
	vmov	s2, r6
	eor	r0, lr, r6
	eor	r6, lr, r1
	eor	lr, r5, r8
	vmov	s3, r6
	vmov	s4, r10
	eor	r10, r2, r0
	ldr	r6, [ip, #144]
	ldr	r4, [ip, #148]
	ldr	fp, [ip, #152]
	vmov	s5, r10
	eor	r10, r9, r4
	vmov	s6, r9
	vmov	s8, r8
	eor	r9, r3, lr
	vmov	s7, lr
	eor	lr, r8, r6
	eor	r8, r1, r0
	eor	r8, r8, lr
	vmov	s9, r8
	ldr	r8, [ip, #172]
	vmov	s10, r1
	eor	r0, r8, r0
	eor	r9, r9, r0
	eor	r9, r9, r7
	str	r9, [ip, #60]
	eor	r9, r9, r2
	ldr	r7, [ip, #176]
	str	r9, [ip, #188]
	eor	r9, r7, r5
	vmov	s12, r7
	eor	r10, r10, r9
	vmov	r1, s5
	eor	r10, r10, r1
	eor	r1, r5, r1
	vmov	s5, r1
	eor	r2, fp, r2
	eor	r0, r4, r0
	vmov	r1, s4
	vmov	s13, lr
	vmov	s11, r10
	eor	lr, r1, fp
	vmov	s14, lr
	eor	r10, r1, r8
	ldr	r7, [ip, #0]
	vmov	s15, r3
	eor	lr, r3, r9
	eor	r3, r6, lr
	eor	r10, r10, r3
	eor	r0, r0, r3
	ldr	r3, [ip, #44]
	eor	r0, r0, r3
	ldr	r3, [ip, #16]
	str	r0, [ip, #44]
	eor	r10, r10, r3
	str	r10, [ip, #16]
	eor	r10, r10, r6
	eor	r0, r0, r8
	str	r10, [ip, #144]
	str	r0, [ip, #172]
	vmov	r0, s1
	eor	r3, r0, r8
	eor	r3, r3, r9
	eor	r6, r1, r0
	eor	r6, r6, r5
	eor	r3, r3, r2
	ldr	r9, [ip, #20]
	eor	r6, r6, r4
	eor	r6, r6, r9
	str	r6, [ip, #20]
	eor	r6, r6, r4
	str	r6, [ip, #148]
	vmov	r6, s6
	eor	r9, r6, r8
	vmov	r10, s2
	vmov	r6, s3
	eor	r8, r8, r10
	eor	r6, r6, r9
	eor	r6, r6, lr
	eor	r6, r6, r7
	str	r6, [ip, #0]
	eor	r6, r6, r1
	eor	r8, r8, fp
	str	r6, [ip, #128]
	vmov	r1, s0
	eor	r6, r1, r9
	eor	lr, r6, lr
	vmov	r7, s13
	eor	lr, lr, r7
	eor	lr, lr, r2
	ldr	r2, [ip, #36]
	eor	r7, r10, r7
	eor	lr, lr, r2
	str	lr, [ip, #36]
	eor	lr, lr, r10
	eor	r3, r3, r7
	eor	r7, r9, r7
	ldr	r2, [ip, #48]
	eor	r9, r4, r9
	eor	r7, r7, r2
	str	lr, [ip, #164]
	vmov	r2, s12
	str	r7, [ip, #48]
	eor	r7, r7, r2
	str	r7, [ip, #176]
	ldr	r7, [ip, #8]
	eor	r2, r2, r9
	eor	r3, r3, r7
	str	r3, [ip, #8]
	eor	r3, r3, r1
	str	r3, [ip, #136]
	vmov	r3, s10
	vmov	r7, s7
	eor	r4, r4, r6
	eor	r4, r4, r7
	ldr	r7, [ip, #52]
	eor	r1, r3, r1
	eor	r4, r4, r7
	str	r4, [ip, #52]
	eor	r4, r4, r0
	str	r4, [ip, #180]
	vmov	r4, s8
	eor	r1, r4, r1
	vmov	r7, s11
	eor	r8, r8, r1
	eor	r7, r7, r1
	ldr	r1, [ip, #24]
	eor	r8, r8, r1
	ldr	r1, [ip, #12]
	str	r8, [ip, #24]
	eor	r7, r7, r1
	vmov	r1, s14
	eor	r0, r0, r1
	str	r7, [ip, #12]
	eor	r8, r8, fp
	str	r8, [ip, #152]
	eor	r7, r7, r4
	ldr	r8, [ip, #56]
	eor	r1, r6, r1
	eor	r1, r1, r8
	str	r1, [ip, #56]
	eor	r1, r1, r3
	str	r1, [ip, #184]
	vmov	r1, s5
	str	r7, [ip, #140]
	eor	r6, r6, r1
	ldr	r3, [ip, #28]
	eor	r2, r0, r2
	eor	r6, r6, r3
	ldr	r3, [ip, #156]
	str	r6, [ip, #28]
	eor	r6, r6, r3
	vmov	r3, s15
	eor	r0, r3, r0
	eor	r0, r0, r1
	ldr	r1, [ip, #4]
	str	r6, [ip, #156]
	eor	r0, r0, r1
	str	r0, [ip, #4]
	eor	r0, r0, r3
	str	r0, [ip, #132]
	vmov	r0, s9
	eor	r0, r0, r2
	ldr	r1, [ip, #40]
	eor	r2, r2, r1
	str	r2, [ip, #40]
	eor	r2, r2, r5
	ldr	r1, [ip, #32]
	str	r2, [ip, #168]
	eor	r0, r0, r1
	str	r0, [ip, #32]
	vmov	r1, s6
	eor	r0, r0, r1
	str	r0, [ip, #160]
	add	ip, ip, #64
	ldr	r0, [ip, #188]
	ldr	r3, [ip, #132]
	ldr	r7, [ip, #136]
	ldr	r4, [ip, #140]
	ldr	r9, [ip, #144]
	ldr	lr, [ip, #148]
	ldr	r6, [ip, #152]
	ldr	r1, [ip, #156]
	ldr	fp, [ip, #160]
	ldr	r8, [ip, #164]
	vmov	s0, r9
	vmov	s1, r3
	ldr	r3, [ip, #172]
	ldr	r2, [ip, #176]
	ldr	r9, [ip, #168]
	ldr	r10, [ip, #56]
	vmov	s2, r9
	ldr	r9, [ip, #180]
	vmov	s4, r6
	vmov	s3, r9
	ldr	r9, [ip, #184]
	eor	r5, r3, r6
	eor	r6, r1, r9
	vmov	s5, r6
	eor	r6, fp, r7
	vmov	s6, r7
	eor	r7, fp, r3
	vmov	s7, r7
	vmov	s8, r3
	eor	r3, r4, r6
	vmov	s9, r3
	ldr	r3, [ip, #128]
	eor	r7, r1, r0
	vmov	s10, r0
	eor	r0, r2, lr
	vmov	s11, r2
	eor	r2, r6, r7
	eor	r6, r3, r6
	eor	r6, r6, r5
	eor	r6, r6, r10
	str	r6, [ip, #56]
	eor	r6, r6, r9
	str	r6, [ip, #184]
	eor	r6, r8, r4
	eor	r9, r9, r6
	vmov	s12, r3
	vmov	r10, s6
	eor	r3, r10, r5
	eor	r3, r3, r9
	ldr	r10, [ip, #24]
	eor	r3, r3, r10
	vmov	r10, s4
	str	r3, [ip, #24]
	eor	r3, r3, r10
	str	r3, [ip, #152]
	eor	r3, fp, r0
	eor	r5, r5, r3
	vmov	r3, s2
	eor	r0, r3, r0
	eor	r0, r0, r2
	eor	r0, r0, r9
	ldr	r9, [ip, #12]
	vmov	s4, fp
	eor	r0, r0, r9
	str	r0, [ip, #12]
	eor	r0, r0, r4
	str	r0, [ip, #140]
	eor	r0, r1, r8
	eor	r0, r0, lr
	vmov	r4, s1
	vmov	s13, r0
	eor	r0, r4, r8
	eor	r0, r0, r10
	eor	r0, r0, r7
	vmov	r7, s10
	eor	r9, r1, r4
	eor	r10, r10, r7
	vmov	fp, s8
	vmov	s14, r0
	eor	r0, fp, r3
	eor	r9, r9, r0
	vmov	fp, s0
	eor	r9, r9, r6
	eor	r6, fp, r6
	ldr	fp, [ip, #60]
	eor	r9, r9, fp
	str	r9, [ip, #60]
	eor	r9, r9, r7
	vmov	r7, s7
	str	r9, [ip, #188]
	ldr	r9, [ip, #48]
	eor	r7, r7, r6
	eor	r7, r7, r9
	str	r7, [ip, #48]
	vmov	r9, s11
	eor	r7, r7, r9
	str	r7, [ip, #176]
	eor	r9, r9, r0
	vmov	r7, s3
	eor	fp, r7, r9
	eor	fp, fp, r6
	eor	r9, r4, r9
	eor	fp, fp, r10
	vmov	s7, r10
	vmov	r10, s5
	eor	r6, r6, r10
	ldr	r10, [ip, #8]
	eor	fp, fp, r10
	vmov	r10, s6
	str	fp, [ip, #8]
	eor	fp, fp, r10
	eor	r10, r8, r0
	eor	r10, r10, r2
	ldr	r2, [ip, #28]
	str	fp, [ip, #136]
	eor	r10, r10, r2
	str	r10, [ip, #28]
	eor	r10, r10, r1
	str	r10, [ip, #156]
	vmov	r1, s9
	eor	r0, lr, r0
	ldr	r2, [ip, #52]
	eor	r0, r0, r1
	eor	r0, r0, r2
	str	r0, [ip, #52]
	eor	r0, r0, r7
	str	r0, [ip, #180]
	vmov	r0, s12
	eor	r7, r0, r7
	eor	r5, r7, r5
	eor	r6, r6, r5
	ldr	r2, [ip, #40]
	eor	r7, r3, r7
	eor	r5, r5, r2
	str	r5, [ip, #40]
	eor	r5, r5, r3
	vmov	r2, s14
	eor	r2, r2, r7
	str	r5, [ip, #168]
	ldr	r3, [ip, #20]
	eor	r7, lr, r7
	eor	r7, r7, r3
	str	r7, [ip, #20]
	ldr	r3, [ip, #32]
	eor	r7, r7, lr
	eor	r6, r6, r3
	ldr	r3, [ip, #4]
	str	r6, [ip, #32]
	eor	r2, r2, r3
	str	r2, [ip, #4]
	eor	r2, r2, r4
	str	r2, [ip, #132]
	vmov	r2, s4
	eor	r6, r6, r2
	eor	r2, r2, r9
	vmov	r3, s5
	eor	r2, r2, r3
	ldr	r3, [ip, #0]
	str	r6, [ip, #160]
	eor	r2, r2, r3
	str	r2, [ip, #0]
	vmov	r3, s0
	eor	r2, r2, r0
	str	r2, [ip, #128]
	eor	r9, r3, r9
	str	r7, [ip, #148]
	eor	r0, r0, r9
	ldr	r2, [ip, #16]
	eor	r0, r0, r2
	str	r0, [ip, #16]
	eor	r0, r0, r3
	str	r0, [ip, #144]
	vmov	r0, s13
	eor	r0, r0, r9
	eor	r9, r9, r1
	vmov	r1, s7
	eor	r9, r9, r1
	ldr	r1, [ip, #36]
	eor	r9, r9, r1
	str	r9, [ip, #36]
	ldr	r1, [ip, #44]
	eor	r9, r9, r8
	eor	r0, r0, r1
	str	r0, [ip, #44]
	vmov	r1, s8
	eor	r0, r0, r1
	str	r9, [ip, #164]
	str	r0, [ip, #172]
	add	ip, ip, #192
	ldr	lr, [ip, #164]
	ldr	r5, [ip, #168]
	ldr	r8, [ip, #172]
	ldr	r10, [ip, #176]
	ldr	r3, [ip, #180]
	ldr	r4, [ip, #184]
	ldr	fp, [ip, #188]
	ldr	r1, [ip, #136]
	ldr	r6, [ip, #140]
	ldr	r2, [ip, #144]
	ldr	r0, [ip, #148]
	ldr	r7, [ip, #152]
	vmov	s0, r4
	vmov	s1, r2
	ldr	r2, [ip, #160]
	eor	r9, r6, r1
	vmov	s3, r1
	vmov	s2, r6
	eor	r1, r7, r3
	vmov	s4, r1
	ldr	r4, [ip, #156]
	eor	r6, r7, r10
	vmov	s5, fp
	eor	r1, lr, fp
	vmov	s6, r7
	eor	r7, r5, r1
	vmov	s7, r7
	eor	r7, r10, r0
	eor	r9, r9, r3
	eor	fp, r10, r2
	vmov	s8, r10
	eor	r10, r2, r7
	vmov	s9, r2
	eor	r2, lr, r4
	vmov	s10, lr
	vmov	s11, r2
	eor	r2, r8, r5
	eor	r9, r9, r2
	vmov	s12, r5
	eor	r1, r2, r1
	ldr	r0, [ip, #0]
	ldr	lr, [ip, #8]
	ldr	r5, [ip, #52]
	eor	r9, r9, r10
	eor	r9, r9, r5
	str	r9, [ip, #52]
	eor	r9, r9, r3
	str	r9, [ip, #180]
	vmov	r5, s1
	eor	r3, r5, r3
	eor	r6, r6, r3
	eor	r6, r6, r1
	eor	r6, r6, lr
	eor	fp, fp, r2
	vmov	r9, s3
	str	r6, [ip, #8]
	eor	r6, r6, r9
	str	r6, [ip, #136]
	vmov	r6, s6
	eor	r9, r9, r6
	vmov	lr, s0
	eor	r6, r4, lr
	eor	fp, fp, r6
	eor	fp, fp, r0
	ldr	r0, [ip, #132]
	str	fp, [ip, #0]
	eor	lr, r5, r0
	vmov	s3, lr
	eor	r7, r7, lr
	vmov	lr, s11
	vmov	s11, r9
	eor	lr, lr, r7
	ldr	r9, [ip, #44]
	vmov	s13, r1
	eor	lr, lr, r9
	str	lr, [ip, #44]
	eor	lr, lr, r8
	vmov	r9, s2
	str	lr, [ip, #172]
	eor	lr, r9, r1
	ldr	r1, [ip, #128]
	eor	fp, fp, r1
	eor	r2, r1, r2
	eor	r2, r2, r7
	ldr	r7, [ip, #16]
	str	fp, [ip, #128]
	eor	r2, r2, r7
	str	r2, [ip, #16]
	eor	r2, r2, r5
	str	r2, [ip, #144]
	eor	r2, r1, r10
	vmov	r5, s4
	eor	r2, r2, r5
	eor	r5, r4, r5
	vmov	r7, s7
	eor	r10, r6, r10
	eor	r5, r5, r7
	eor	r7, r10, r7
	ldr	fp, [ip, #12]
	eor	r7, r7, fp
	str	r7, [ip, #12]
	eor	r7, r7, r9
	ldr	fp, [ip, #40]
	str	r7, [ip, #140]
	eor	r2, r2, fp
	str	r2, [ip, #40]
	vmov	fp, s12
	eor	r2, r2, fp
	str	r2, [ip, #168]
	eor	fp, fp, r1
	ldr	r2, [ip, #4]
	vmov	r7, s5
	eor	r5, r5, r2
	eor	r9, r9, r8
	eor	r8, r8, r7
	eor	fp, fp, r3
	ldr	r2, [ip, #20]
	str	r5, [ip, #4]
	eor	r5, r5, r0
	eor	fp, fp, r2
	str	r5, [ip, #132]
	eor	r0, r0, r6
	eor	r3, r3, r9
	eor	r8, r8, r1
	str	fp, [ip, #20]
	ldr	r2, [ip, #148]
	eor	r0, r0, lr
	eor	fp, fp, r2
	vmov	r2, s10
	str	fp, [ip, #148]
	ldr	fp, [ip, #60]
	vmov	r5, s11
	eor	r6, r2, r6
	eor	r6, r6, r5
	eor	r6, r6, r9
	ldr	r9, [ip, #24]
	eor	r0, r0, fp
	eor	r6, r6, r9
	vmov	r9, s6
	str	r6, [ip, #24]
	str	r0, [ip, #60]
	eor	r1, r9, r1
	eor	r6, r6, r9
	eor	r1, r1, r3
	str	r6, [ip, #152]
	eor	r0, r0, r7
	str	r0, [ip, #188]
	eor	r1, r1, r10
	ldr	r6, [ip, #32]
	vmov	r0, s9
	eor	r1, r1, r6
	str	r1, [ip, #32]
	eor	r1, r1, r0
	str	r1, [ip, #160]
	eor	r1, r2, r0
	eor	r0, r0, r5
	eor	r1, r1, r3
	vmov	r3, s13
	eor	r8, r8, r0
	eor	r3, r3, r0
	ldr	r0, [ip, #28]
	vmov	r6, s3
	eor	r3, r3, r0
	str	r3, [ip, #28]
	ldr	r0, [ip, #56]
	eor	r3, r3, r4
	eor	r8, r8, r0
	ldr	r0, [ip, #48]
	str	r8, [ip, #56]
	eor	r1, r1, r0
	vmov	r0, s8
	str	r1, [ip, #48]
	eor	r5, r0, r5
	eor	r1, r1, r0
	eor	r5, r5, r6
	str	r1, [ip, #176]
	eor	r5, r5, lr
	ldr	r0, [ip, #36]
	str	r3, [ip, #156]
	eor	r5, r5, r0
	str	r5, [ip, #36]
	vmov	r0, s0
	eor	r8, r8, r0
	eor	r5, r5, r2
	str	r8, [ip, #184]
	str	r5, [ip, #164]
	add	ip, ip, #64
	ldr	r0, [ip, #152]
	ldr	r1, [ip, #156]
	ldr	r2, [ip, #160]
	ldr	r3, [ip, #164]
	ldr	r4, [ip, #168]
	ldr	r5, [ip, #172]
	ldr	r6, [ip, #176]
	ldr	r7, [ip, #180]
	ldr	r8, [ip, #184]
	ldr	r9, [ip, #188]
	vmov	s1, r1
	ldr	r1, [ip, #132]
	vmov	s2, r3
	vmov	s3, r9
	ldr	r9, [ip, #140]
	ldr	r10, [ip, #144]
	vmov	s4, r0
	vmov	s0, r8
	ldr	lr, [ip, #128]
	ldr	fp, [ip, #20]
	eor	r8, lr, r4
	eor	r8, r8, r7
	eor	r8, r8, r10
	eor	r8, r8, fp
	ldr	r3, [ip, #136]
	ldr	r0, [ip, #148]
	str	r8, [ip, #20]
	eor	r8, r8, r0
	str	r8, [ip, #148]
	eor	fp, r6, r10
	vmov	s5, r4
	eor	r0, r6, r0
	eor	r8, r5, r4
	eor	r4, r2, r0
	eor	r0, r10, r0
	eor	r0, r1, r0
	vmov	s6, r1
	eor	r1, r7, r9
	eor	r1, r1, r3
	eor	r1, r1, r8
	vmov	s7, r4
	eor	r1, r1, r4
	ldr	r4, [ip, #52]
	vmov	s8, r9
	eor	r1, r1, r4
	str	r1, [ip, #52]
	eor	r1, r1, r7
	str	r1, [ip, #180]
	eor	r1, r2, r6
	vmov	s9, r7
	eor	r1, r1, r8
	vmov	s10, r2
	eor	r4, r9, r10
	vmov	r7, s4
	eor	r9, r7, r3
	eor	r3, r2, r9
	eor	r2, r6, r9
	eor	r2, r2, r4
	eor	r4, r5, r4
	eor	r6, lr, r8
	vmov	s11, r4
	vmov	s12, r9
	eor	r6, r6, r0
	ldr	r4, [ip, #16]
	vmov	r9, s5
	eor	r6, r6, r4
	str	r6, [ip, #16]
	eor	r6, r6, r10
	str	r6, [ip, #144]
	vmov	r4, s2
	vmov	r6, s3
	eor	r10, r4, r6
	eor	r8, r8, r10
	eor	r10, r9, r10
	eor	r9, lr, r5
	eor	r9, r9, r6
	eor	r9, r9, r3
	ldr	r6, [ip, #56]
	eor	fp, fp, r8
	eor	r9, r9, r6
	eor	r3, r8, r3
	ldr	r6, [ip, #28]
	str	r9, [ip, #56]
	eor	r3, r3, r6
	vmov	r6, s6
	eor	r8, r6, r8
	str	r3, [ip, #28]
	vmov	s13, r8
	eor	r2, r2, r8
	vmov	r8, s1
	eor	r3, r3, r8
	str	r3, [ip, #156]
	vmov	r3, s0
	eor	r9, r9, r3
	eor	r3, r8, r3
	str	r9, [ip, #184]
	ldr	r9, [ip, #36]
	eor	r1, r1, r3
	eor	r2, r2, r9
	str	r2, [ip, #36]
	eor	r2, r2, r4
	str	r2, [ip, #164]
	ldr	r2, [ip, #0]
	ldr	r9, [ip, #8]
	eor	r1, r1, r2
	str	r1, [ip, #0]
	eor	r1, r1, lr
	str	r1, [ip, #128]
	vmov	r1, s9
	eor	r2, r1, r7
	eor	fp, fp, r2
	eor	fp, fp, r9
	str	fp, [ip, #8]
	ldr	r9, [ip, #136]
	eor	fp, fp, r9
	eor	r9, r8, r4
	eor	r9, r9, r0
	ldr	r0, [ip, #44]
	eor	r8, r8, r2
	eor	r9, r9, r0
	str	r9, [ip, #44]
	eor	r9, r9, r5
	str	fp, [ip, #136]
	eor	r8, r8, r10
	ldr	r0, [ip, #4]
	str	r9, [ip, #172]
	eor	r8, r8, r0
	str	r8, [ip, #4]
	eor	r8, r8, r6
	vmov	r6, s7
	eor	r2, r2, r6
	eor	lr, lr, r2
	eor	r6, r3, r6
	eor	r5, r5, r4
	vmov	r0, s12
	eor	r5, r5, r0
	vmov	r0, s10
	eor	r4, r0, r4
	eor	r4, r4, r1
	vmov	r1, s11
	eor	r4, r4, r1
	ldr	r2, [ip, #48]
	str	r8, [ip, #132]
	eor	r4, r4, r2
	str	r4, [ip, #48]
	ldr	r2, [ip, #176]
	eor	r6, r6, r10
	eor	r4, r4, r2
	str	r4, [ip, #176]
	ldr	r2, [ip, #12]
	vmov	r4, s13
	eor	r6, r6, r2
	str	r6, [ip, #12]
	vmov	r2, s8
	eor	r6, r6, r2
	eor	r2, r2, r3
	eor	r5, r5, r2
	eor	r2, r2, r4
	eor	r3, r3, lr
	eor	r3, r3, r1
	ldr	r4, [ip, #24]
	ldr	r1, [ip, #40]
	eor	r5, r5, r4
	eor	lr, lr, r1
	str	r5, [ip, #24]
	ldr	r1, [ip, #32]
	eor	r5, r5, r7
	eor	r3, r3, r1
	str	r3, [ip, #32]
	eor	r3, r3, r0
	str	r6, [ip, #140]
	vmov	r1, s5
	str	lr, [ip, #40]
	eor	lr, lr, r1
	ldr	r1, [ip, #60]
	str	lr, [ip, #168]
	eor	r2, r2, r1
	str	r2, [ip, #60]
	vmov	r1, s3
	eor	r2, r2, r1
	str	r5, [ip, #152]
	str	r2, [ip, #188]
	str	r3, [ip, #160]
	add	ip, ip, #192
	ldr	r0, [ip, #136]
	ldr	r1, [ip, #140]
	ldr	r2, [ip, #144]
	ldr	r3, [ip, #148]
	ldr	r4, [ip, #152]
	ldr	r5, [ip, #156]
	ldr	r6, [ip, #160]
	ldr	r7, [ip, #164]
	ldr	r8, [ip, #168]
	ldr	r9, [ip, #172]
	ldr	r10, [ip, #176]
	ldr	fp, [ip, #180]
	ldr	lr, [ip, #184]
	vmov	s1, r9
	vmov	s0, lr
	ldr	lr, [ip, #188]
	vmov	s2, r1
	eor	r9, r5, r1
	vmov	s3, r5
	eor	r5, r4, r3
	vmov	s4, r5
	ldr	r1, [ip, #4]
	vmov	s5, r0
	eor	r5, r0, r6
	vmov	s6, r6
	eor	r6, fp, r7
	vmov	s7, r6
	eor	r0, lr, r7
	vmov	s8, lr
	eor	lr, r10, r8
	eor	r6, fp, r4
	vmov	s9, fp
	eor	fp, r8, r2
	vmov	s10, fp
	eor	fp, r8, r0
	eor	fp, fp, r6
	eor	fp, fp, r9
	eor	fp, fp, r1
	eor	r1, r7, r3
	eor	r7, r4, lr
	vmov	s11, r7
	vmov	s12, r1
	vmov	r7, s1
	str	fp, [ip, #4]
	ldr	r1, [ip, #132]
	ldr	r8, [ip, #128]
	eor	fp, fp, r1
	str	fp, [ip, #132]
	eor	fp, r1, r0
	eor	r0, r0, r5
	eor	r4, r7, lr
	vmov	s13, lr
	eor	lr, r8, r10
	eor	lr, lr, r6
	eor	lr, lr, r5
	vmov	s15, lr
	eor	r1, r1, r2
	eor	r10, r7, r0
	vmov	s14, r0
	vmov	r0, s10
	eor	r5, r4, r5
	eor	r10, r10, r0
	ldr	lr, [ip, #28]
	eor	r10, r10, lr
	str	r10, [ip, #28]
	vmov	lr, s3
	eor	r10, r10, lr
	str	r10, [ip, #156]
	eor	r10, r8, lr
	vmov	lr, s9
	eor	r10, r10, lr
	eor	r10, r10, r0
	ldr	r0, [ip, #20]
	eor	r10, r10, r0
	eor	r0, r4, fp
	str	r10, [ip, #20]
	eor	r10, r10, r3
	str	r10, [ip, #148]
	eor	r0, r0, r9
	eor	r4, r8, r4
	vmov	r9, s4
	eor	r9, r9, r4
	eor	r6, r6, r4
	ldr	r4, [ip, #60]
	eor	r9, r9, r1
	eor	r0, r0, r4
	ldr	r4, [ip, #16]
	str	r0, [ip, #60]
	eor	r9, r9, r4
	str	r9, [ip, #16]
	eor	r9, r9, r2
	vmov	r4, s8
	eor	r0, r0, r4
	str	r0, [ip, #188]
	str	r9, [ip, #144]
	vmov	r0, s2
	eor	r4, lr, r4
	eor	r4, r4, r0
	eor	r4, r4, r3
	eor	r4, r4, r5
	ldr	r9, [ip, #52]
	eor	r2, r0, r2
	eor	r4, r4, r9
	str	r4, [ip, #52]
	eor	r4, r4, lr
	str	r4, [ip, #180]
	vmov	r4, s0
	vmov	r10, s15
	eor	r9, r4, r7
	vmov	lr, s7
	eor	lr, lr, r9
	vmov	s4, lr
	eor	r10, r10, r9
	ldr	lr, [ip, #56]
	eor	r10, r10, lr
	str	r10, [ip, #56]
	eor	r10, r10, r4
	str	r10, [ip, #184]
	vmov	r10, s3
	eor	r4, r10, r4
	vmov	lr, s6
	eor	r10, lr, r10
	eor	r3, r3, r4
	eor	r4, r4, r5
	ldr	r5, [ip, #0]
	vmov	lr, s12
	eor	r4, r4, r5
	str	r4, [ip, #0]
	vmov	r5, s13
	eor	r10, r10, r5
	eor	r10, r10, lr
	eor	r4, r4, r8
	eor	r10, r10, r1
	str	r4, [ip, #128]
	vmov	r1, s14
	eor	r5, r8, r5
	eor	r5, r5, r1
	ldr	r1, [ip, #44]
	eor	r5, r5, r3
	eor	r10, r10, r1
	ldr	r1, [ip, #12]
	str	r10, [ip, #44]
	eor	r5, r5, r1
	str	r5, [ip, #12]
	eor	r5, r5, r0
	eor	r10, r10, r7
	str	r5, [ip, #140]
	eor	r3, r6, r3
	str	r10, [ip, #172]
	ldr	r1, [ip, #40]
	eor	r0, r6, lr
	eor	r0, r0, r1
	str	r0, [ip, #40]
	ldr	r1, [ip, #168]
	ldr	r4, [ip, #24]
	eor	r0, r0, r1
	str	r0, [ip, #168]
	vmov	r0, s5
	eor	r1, r0, r2
	eor	fp, fp, r1
	eor	r1, r1, r9
	eor	r1, r1, lr
	eor	r1, r1, r4
	ldr	r4, [ip, #152]
	str	r1, [ip, #24]
	eor	r1, r1, r4
	str	r1, [ip, #152]
	vmov	r1, s6
	eor	r2, r1, r2
	vmov	r4, s11
	eor	r6, r6, fp
	eor	r4, r4, fp
	ldr	r5, [ip, #36]
	eor	r3, r3, r2
	eor	r4, r4, r5
	vmov	r5, s4
	eor	r5, r5, r2
	ldr	r2, [ip, #48]
	str	r4, [ip, #36]
	eor	r5, r5, r2
	ldr	r2, [ip, #32]
	str	r5, [ip, #48]
	eor	r3, r3, r2
	str	r3, [ip, #32]
	eor	r3, r3, r1
	ldr	r1, [ip, #8]
	str	r3, [ip, #160]
	eor	r6, r6, r1
	str	r6, [ip, #8]
	eor	r6, r6, r0
	ldr	r1, [ip, #176]
	ldr	r0, [ip, #164]
	eor	r5, r5, r1
	eor	r4, r4, r0
	str	r6, [ip, #136]
	str	r5, [ip, #176]
	str	r4, [ip, #164]
	add	ip, ip, #64
	ldr	r5, [ip, #140]
	ldr	r8, [ip, #144]
	ldr	r1, [ip, #148]
	ldr	r0, [ip, #152]
	ldr	fp, [ip, #156]
	ldr	r6, [ip, #160]
	ldr	r2, [ip, #164]
	ldr	lr, [ip, #168]
	ldr	r3, [ip, #172]
	ldr	r9, [ip, #176]
	ldr	r7, [ip, #180]
	ldr	r10, [ip, #184]
	ldr	r4, [ip, #188]
	vmov	s0, r0
	vmov	s4, fp
	eor	fp, r3, lr
	vmov	s1, r4
	eor	r0, r7, r4
	eor	r4, r5, r2
	vmov	s3, r2
	vmov	s2, r5
	eor	r5, r9, lr
	vmov	s5, lr
	eor	lr, r1, r5
	eor	fp, fp, r8
	ldr	r2, [ip, #136]
	vmov	s6, lr
	eor	lr, r2, r6
	eor	fp, fp, lr
	vmov	s7, fp
	vmov	s8, r7
	eor	fp, r6, r7
	eor	r7, r8, r4
	eor	fp, fp, r7
	eor	r7, r2, r7
	eor	r2, r10, lr
	eor	lr, lr, r0
	vmov	s9, lr
	vmov	s10, r2
	eor	r2, r9, r3
	vmov	s12, r2
	eor	lr, r1, r7
	vmov	s11, r1
	vmov	r1, s4
	vmov	s13, r7
	vmov	r2, s5
	eor	r7, r1, r2
	vmov	r2, s0
	eor	r7, r7, r2
	eor	r7, r7, r4
	eor	r7, r7, r0
	ldr	r0, [ip, #4]
	eor	r7, r7, r0
	eor	r0, r1, r8
	eor	r1, r10, r3
	str	r7, [ip, #4]
	eor	lr, lr, r1
	eor	fp, fp, r1
	ldr	r1, [ip, #24]
	eor	lr, lr, r1
	str	lr, [ip, #24]
	eor	lr, lr, r2
	str	lr, [ip, #152]
	ldr	r1, [ip, #48]
	ldr	lr, [ip, #132]
	eor	fp, fp, r1
	str	fp, [ip, #48]
	eor	fp, fp, r9
	str	fp, [ip, #176]
	eor	r9, r2, r5
	ldr	fp, [ip, #128]
	eor	r7, r7, lr
	str	r7, [ip, #132]
	eor	r1, r6, r0
	vmov	r7, s1
	eor	r6, lr, r7
	eor	r5, r3, r5
	vmov	r7, s13
	eor	r4, r4, r6
	eor	r6, r6, r7
	vmov	s13, r4
	eor	r9, r9, r6
	ldr	r7, [ip, #36]
	vmov	r4, s6
	eor	r9, r9, r7
	str	r9, [ip, #36]
	vmov	r7, s3
	eor	r9, r9, r7
	str	r9, [ip, #164]
	eor	r9, lr, fp
	eor	r9, r9, r2
	eor	lr, lr, r7
	eor	lr, lr, r4
	eor	r9, r9, r8
	eor	lr, lr, r1
	ldr	r4, [ip, #44]
	vmov	s0, fp
	eor	lr, lr, r4
	str	lr, [ip, #44]
	eor	lr, lr, r3
	vmov	r3, s8
	eor	r4, fp, r3
	str	lr, [ip, #172]
	eor	r2, r2, r4
	vmov	fp, s5
	vmov	lr, s12
	eor	r4, fp, r4
	eor	r4, r4, r0
	ldr	r0, [ip, #20]
	eor	lr, lr, r2
	eor	r4, r4, r0
	str	r4, [ip, #20]
	vmov	r0, s11
	eor	r4, r4, r0
	str	r4, [ip, #148]
	vmov	r4, s10
	eor	lr, lr, r4
	eor	r0, r0, r5
	ldr	r4, [ip, #56]
	eor	r9, r9, r0
	eor	lr, lr, r4
	str	lr, [ip, #56]
	eor	lr, lr, r10
	ldr	r4, [ip, #16]
	eor	r10, r10, r2
	eor	r9, r9, r4
	str	r9, [ip, #16]
	eor	r9, r9, r8
	eor	r10, r10, r1
	vmov	r1, s2
	eor	r4, r1, r0
	vmov	r8, s9
	str	lr, [ip, #184]
	eor	r10, r10, r4
	eor	r8, r8, r4
	ldr	r4, [ip, #32]
	str	r9, [ip, #144]
	eor	r10, r10, r4
	str	r10, [ip, #32]
	ldr	r4, [ip, #160]
	eor	r10, r10, r4
	ldr	r4, [ip, #52]
	str	r10, [ip, #160]
	eor	r8, r8, r4
	str	r8, [ip, #52]
	eor	r8, r8, r3
	vmov	r3, s4
	eor	r4, r3, r5
	eor	r5, r5, r2
	eor	r2, r7, r2
	eor	r5, r5, r6
	ldr	r6, [ip, #8]
	eor	r2, r2, r0
	eor	r5, r5, r6
	vmov	r0, s13
	str	r8, [ip, #180]
	str	r5, [ip, #8]
	ldr	r6, [ip, #136]
	eor	r0, r0, r4
	eor	r5, r5, r6
	str	r5, [ip, #136]
	ldr	r5, [ip, #60]
	ldr	r6, [ip, #28]
	eor	r0, r0, r5
	ldr	r5, [ip, #40]
	str	r0, [ip, #60]
	eor	r2, r2, r5
	vmov	r5, s1
	eor	r0, r0, r5
	str	r2, [ip, #40]
	str	r0, [ip, #188]
	eor	r2, r2, fp
	str	r2, [ip, #168]
	vmov	r2, s10
	eor	r5, r5, r7
	vmov	r0, s7
	eor	r0, r0, r5
	eor	r0, r0, r6
	str	r0, [ip, #28]
	eor	r0, r0, r3
	str	r0, [ip, #156]
	vmov	r0, s0
	eor	r3, r0, r3
	eor	r3, r3, r2
	eor	r4, r2, r4
	eor	r3, r3, r5
	vmov	r2, s6
	eor	r3, r3, r2
	ldr	r2, [ip, #12]
	eor	r3, r3, r2
	str	r3, [ip, #12]
	eor	r3, r3, r1
	ldr	r1, [ip, #0]
	str	r3, [ip, #140]
	eor	r4, r4, r1
	str	r4, [ip, #0]
	eor	r4, r4, r0
	str	r4, [ip, #128]
	add	ip, ip, #192
	ldr	r5, [ip, #164]
	ldr	r6, [ip, #168]
	ldr	r7, [ip, #172]
	ldr	r2, [ip, #152]
	ldr	r10, [ip, #156]
	ldr	r4, [ip, #160]
	ldr	fp, [ip, #136]
	ldr	r0, [ip, #140]
	ldr	r8, [ip, #144]
	ldr	lr, [ip, #128]
	ldr	r1, [ip, #132]
	vmov	s2, r2
	vmov	s7, r10
	vmov	s0, r8
	vmov	s3, r5
	vmov	s9, fp
	vmov	s1, r1
	ldr	r8, [ip, #148]
	eor	r1, lr, r2
	vmov	s12, r6
	eor	r9, r10, r8
	ldr	r3, [ip, #20]
	eor	r2, lr, r5
	vmov	s8, r4
	vmov	s4, r9
	eor	r5, lr, r6
	ldr	lr, [ip, #180]
	vmov	s5, r8
	eor	r5, r5, lr
	eor	r5, r5, r9
	eor	r9, r4, r10
	eor	r5, r5, r3
	str	r5, [ip, #20]
	eor	r5, r5, r8
	str	r5, [ip, #148]
	ldr	r5, [ip, #188]
	eor	r3, r6, r0
	eor	r3, r3, r8
	ldr	r8, [ip, #184]
	vmov	s14, r5
	eor	r9, r9, r8
	eor	r9, r9, r7
	vmov	s6, r9
	eor	r9, r10, r6
	eor	r10, r4, r5
	eor	r4, r7, r1
	eor	r1, lr, r1
	eor	r2, r2, r10
	vmov	s10, r4
	eor	r10, fp, r10
	ldr	fp, [ip, #176]
	vmov	s11, r2
	vmov	r2, s3
	eor	r6, r2, r1
	vmov	s13, r1
	eor	r4, r8, fp
	eor	r4, r4, r1
	vmov	r1, s1
	eor	r2, r1, r5
	ldr	r5, [ip, #4]
	eor	r2, r2, r0
	eor	r2, r2, r9
	eor	r2, r2, r6
	eor	r2, r2, r5
	str	r2, [ip, #4]
	vmov	r5, s5
	eor	r2, r2, r1
	str	r2, [ip, #132]
	eor	r2, r7, r10
	eor	r4, r4, r2
	eor	r3, r3, r2
	ldr	r2, [ip, #56]
	eor	r4, r4, r2
	vmov	r2, s2
	str	r4, [ip, #56]
	eor	r4, r4, r8
	str	r4, [ip, #184]
	eor	r8, r8, r0
	ldr	r4, [ip, #52]
	eor	r10, r2, r10
	eor	r3, r3, r4
	str	r3, [ip, #52]
	eor	r3, r3, lr
	str	r3, [ip, #180]
	vmov	r3, s12
	eor	r4, fp, r3
	ldr	lr, [ip, #12]
	eor	r5, r5, r4
	eor	r5, r5, r6
	ldr	r6, [ip, #40]
	eor	r5, r5, r6
	str	r5, [ip, #40]
	eor	r5, r5, r3
	eor	r3, r1, r4
	eor	r1, r1, fp
	str	r5, [ip, #168]
	vmov	r6, s11
	vmov	r5, s4
	vmov	fp, s10
	eor	r1, r1, r5
	eor	r5, r5, r8
	eor	r4, r4, r5
	eor	r6, r6, r4
	eor	r6, r6, lr
	str	r6, [ip, #12]
	eor	r6, r6, r0
	str	r6, [ip, #140]
	vmov	r6, s0
	eor	r0, r0, r10
	eor	lr, r6, r3
	eor	r0, r0, lr
	eor	fp, fp, lr
	ldr	lr, [ip, #16]
	eor	fp, fp, lr
	ldr	lr, [ip, #36]
	str	fp, [ip, #16]
	eor	r0, r0, lr
	str	r0, [ip, #36]
	eor	fp, fp, r6
	str	fp, [ip, #144]
	vmov	lr, s6
	vmov	fp, s3
	eor	r0, r0, fp
	eor	fp, r7, fp
	eor	r6, r6, fp
	str	r0, [ip, #164]
	vmov	r0, s7
	eor	fp, r0, fp
	eor	fp, fp, r3
	eor	fp, fp, r8
	ldr	r0, [ip, #0]
	eor	r9, r6, r9
	eor	r9, r9, r10
	vmov	r10, s9
	eor	r3, r10, r3
	eor	lr, lr, r3
	eor	lr, lr, r0
	ldr	r0, [ip, #128]
	str	lr, [ip, #0]
	eor	lr, lr, r0
	ldr	r0, [ip, #60]
	str	lr, [ip, #128]
	eor	fp, fp, r0
	str	fp, [ip, #60]
	vmov	r0, s14
	eor	fp, fp, r0
	str	fp, [ip, #188]
	vmov	fp, s13
	eor	r0, r0, r6
	eor	r0, r0, fp
	eor	r0, r0, r3
	ldr	r3, [ip, #8]
	eor	r0, r0, r3
	str	r0, [ip, #8]
	eor	r0, r0, r10
	eor	r10, r10, r6
	str	r0, [ip, #136]
	ldr	r0, [ip, #24]
	eor	r10, r10, r5
	eor	r10, r10, r0
	str	r10, [ip, #24]
	eor	r10, r10, r2
	vmov	r0, s8
	ldr	r2, [ip, #48]
	eor	r6, r0, r6
	eor	fp, fp, r6
	eor	r8, r8, r6
	eor	r8, r8, r2
	eor	r1, r1, r6
	ldr	r2, [ip, #44]
	eor	fp, fp, r4
	str	r8, [ip, #48]
	eor	r1, r1, r2
	ldr	r2, [ip, #176]
	str	r1, [ip, #44]
	eor	r1, r1, r7
	eor	r8, r8, r2
	ldr	r2, [ip, #32]
	str	r8, [ip, #176]
	eor	fp, fp, r2
	str	fp, [ip, #32]
	str	r1, [ip, #172]
	eor	fp, fp, r0
	ldr	r0, [ip, #28]
	str	fp, [ip, #160]
	eor	r9, r9, r0
	str	r9, [ip, #28]
	str	r10, [ip, #152]
	vmov	r0, s7
	eor	r9, r9, r0
	str	r9, [ip, #156]
	add	ip, ip, #64
	ldr	lr, [ip, #136]
	ldr	r4, [ip, #140]
	ldr	r6, [ip, #144]
	ldr	r10, [ip, #148]
	ldr	r1, [ip, #152]
	ldr	r0, [ip, #156]
	ldr	r5, [ip, #160]
	ldr	r2, [ip, #164]
	ldr	r3, [ip, #168]
	ldr	r9, [ip, #172]
	vmov	s1, r1
	vmov	s0, r9
	ldr	r9, [ip, #176]
	ldr	fp, [ip, #180]
	ldr	r7, [ip, #184]
	ldr	r1, [ip, #188]
	vmov	s2, fp
	vmov	s3, lr
	vmov	s9, r3
	vmov	s12, r1
	eor	fp, r7, r0
	eor	fp, fp, lr
	ldr	r8, [ip, #132]
	vmov	s6, r6
	vmov	s10, r7
	ldr	lr, [ip, #128]
	vmov	s4, fp
	vmov	s15, r10
	eor	fp, r6, r2
	vmov	s5, fp
	eor	fp, r4, r3
	vmov	s13, r2
	eor	r6, r8, r1
	vmov	s7, fp
	eor	fp, r0, r10
	eor	fp, fp, r3
	vmov	s8, fp
	eor	fp, r9, r3
	eor	r3, r4, r7
	eor	r7, r8, fp
	eor	fp, r10, fp
	vmov	s11, r7
	eor	r7, r1, r5
	eor	r7, r7, lr
	eor	r7, r7, fp
	eor	r1, r2, r0
	eor	r6, r6, r1
	vmov	r0, s2
	eor	r2, r0, lr
	vmov	r0, s8
	eor	r0, r0, r2
	vmov	s8, lr
	vmov	lr, s1
	eor	r2, lr, r2
	eor	r6, r6, r2
	eor	fp, r2, fp
	vmov	lr, s7
	eor	r6, r6, lr
	ldr	lr, [ip, #4]
	eor	r6, r6, lr
	ldr	lr, [ip, #20]
	str	r6, [ip, #4]
	eor	r0, r0, lr
	str	r0, [ip, #20]
	vmov	lr, s6
	eor	r6, r6, r8
	str	r6, [ip, #132]
	eor	r6, r1, r3
	eor	r8, r8, r9
	eor	r0, r0, r10
	vmov	s14, r6
	eor	r7, r7, r6
	eor	r1, lr, r1
	str	r0, [ip, #148]
	eor	r8, r8, r10
	vmov	r6, s0
	ldr	lr, [ip, #12]
	eor	r10, r6, r5
	eor	r7, r7, lr
	ldr	r0, [ip, #0]
	eor	r8, r8, r10
	str	r7, [ip, #12]
	eor	r8, r8, r1
	eor	r7, r7, r4
	str	r7, [ip, #140]
	eor	r4, r4, r5
	vmov	r5, s5
	vmov	s5, fp
	eor	r5, r5, r10
	vmov	r7, s10
	eor	r5, r5, r3
	ldr	fp, [ip, #48]
	eor	r3, r3, r1
	eor	lr, r7, r9
	eor	r5, r5, fp
	str	r5, [ip, #48]
	eor	lr, lr, r2
	eor	r5, r5, r9
	ldr	r9, [ip, #44]
	str	r5, [ip, #176]
	vmov	r5, s4
	eor	r8, r8, r9
	eor	r5, r5, r10
	str	r8, [ip, #44]
	eor	r8, r8, r6
	str	r8, [ip, #172]
	vmov	r9, s11
	eor	r5, r5, r9
	eor	r5, r5, r0
	vmov	r0, s8
	vmov	r8, s3
	str	r5, [ip, #0]
	eor	r5, r5, r0
	str	r5, [ip, #128]
	eor	r0, r6, r0
	vmov	r5, s12
	eor	fp, r5, r8
	eor	r4, r4, fp
	vmov	s4, r0
	vmov	s8, r4
	vmov	r0, s13
	eor	r4, r6, r0
	eor	r4, r4, fp
	eor	fp, r10, fp
	eor	r4, r4, r2
	eor	lr, lr, fp
	eor	r10, r10, r3
	ldr	r2, [ip, #56]
	eor	lr, lr, r2
	str	lr, [ip, #56]
	vmov	r2, s5
	eor	r10, r10, r2
	eor	lr, lr, r7
	ldr	r7, [ip, #32]
	eor	r2, r0, r2
	eor	r10, r10, r7
	str	r10, [ip, #32]
	ldr	r7, [ip, #160]
	str	lr, [ip, #184]
	eor	r10, r10, r7
	ldr	r7, [ip, #40]
	str	r10, [ip, #160]
	eor	r2, r2, r7
	str	r2, [ip, #40]
	vmov	r7, s9
	eor	r2, r2, r7
	str	r2, [ip, #168]
	vmov	r2, s1
	eor	r7, r7, r2
	eor	r7, r7, r1
	eor	r7, r7, fp
	ldr	r1, [ip, #28]
	eor	r7, r7, r1
	ldr	r1, [ip, #156]
	str	r7, [ip, #28]
	eor	r7, r7, r1
	vmov	r1, s15
	str	r7, [ip, #156]
	vmov	r7, s7
	eor	fp, r1, fp
	eor	r1, r6, r1
	eor	fp, fp, r7
	eor	r1, r1, r8
	eor	r1, r1, r3
	vmov	r7, s14
	ldr	r3, [ip, #60]
	eor	r6, r6, r9
	eor	r6, r6, r7
	eor	r6, r6, r3
	str	r6, [ip, #60]
	ldr	r3, [ip, #52]
	eor	r6, r6, r5
	str	r6, [ip, #188]
	eor	fp, fp, r3
	vmov	r3, s2
	str	fp, [ip, #52]
	ldr	r5, [ip, #24]
	eor	fp, fp, r3
	eor	r1, r1, r5
	str	fp, [ip, #180]
	str	r1, [ip, #24]
	ldr	r5, [ip, #8]
	vmov	r3, s6
	eor	r1, r1, r2
	eor	r9, r3, r9
	eor	r4, r4, r9
	eor	r4, r4, r5
	str	r4, [ip, #8]
	str	r1, [ip, #152]
	eor	r4, r4, r8
	str	r4, [ip, #136]
	vmov	r1, s8
	eor	r2, r2, r9
	vmov	r5, s4
	eor	r1, r1, r2
	eor	r5, r5, r2
	ldr	r2, [ip, #36]
	eor	r1, r1, r2
	str	r1, [ip, #36]
	eor	r1, r1, r0
	str	r1, [ip, #164]
	ldr	r0, [ip, #16]
	eor	r5, r5, r0
	str	r5, [ip, #16]
	eor	r5, r5, r3
	str	r5, [ip, #144]
	add	ip, ip, #192
	ldr	r1, [ip, #176]
	ldr	r2, [ip, #180]
	ldr	r3, [ip, #184]
	ldr	r4, [ip, #188]
	ldr	r5, [ip, #136]
	ldr	r6, [ip, #140]
	ldr	r7, [ip, #144]
	ldr	r8, [ip, #148]
	ldr	r9, [ip, #152]
	ldr	r10, [ip, #156]
	ldr	fp, [ip, #160]
	ldr	lr, [ip, #164]
	vmov	s0, r7
	ldr	r7, [ip, #168]
	ldr	r0, [ip, #172]
	vmov	s1, r9
	eor	r9, r3, r6
	vmov	s2, r6
	eor	r6, fp, r5
	eor	r6, r6, r0
	vmov	s3, r6
	eor	r6, r10, r7
	eor	r3, r7, r2
	eor	r10, r5, r9
	vmov	s4, r5
	vmov	s7, r7
	ldr	r7, [ip, #132]
	eor	r3, r3, r10
	vmov	s8, r7
	eor	r7, r0, lr
	eor	r7, r7, r10
	vmov	s9, r7
	vmov	s5, r8
	eor	r5, fp, r8
	vmov	s6, r1
	eor	r8, r0, r1
	eor	r1, r4, lr
	eor	r4, fp, r8
	eor	r4, r4, r6
	eor	r4, r4, r10
	ldr	r7, [ip, #0]
	ldr	r10, [ip, #128]
	eor	r4, r4, r7
	eor	r7, r6, r5
	eor	r5, r8, r5
	str	r4, [ip, #0]
	eor	r4, r4, r10
	str	r4, [ip, #128]
	eor	r4, fp, r2
	eor	r4, r4, r1
	vmov	fp, s8
	eor	r4, r4, r9
	eor	r3, r3, r5
	vmov	s10, r5
	ldr	r5, [ip, #52]
	eor	r8, fp, r8
	eor	r3, r3, r5
	str	r3, [ip, #52]
	eor	r3, r3, r2
	str	r3, [ip, #180]
	vmov	r5, s7
	vmov	s11, r9
	eor	r9, r5, r1
	vmov	r5, s4
	eor	r1, r5, r1
	eor	r3, r10, r6
	vmov	r5, s1
	vmov	s12, r7
	eor	r7, r2, r5
	eor	r9, r9, r7
	vmov	r5, s2
	eor	r2, r5, r2
	eor	r2, r2, lr
	eor	r2, r2, r6
	eor	r6, r6, r7
	vmov	s13, lr
	vmov	s14, r9
	eor	r7, r10, r7
	eor	r10, r10, fp
	eor	r6, r6, r1
	eor	r2, r2, r8
	vmov	lr, s0
	eor	r8, lr, r8
	ldr	r9, [ip, #60]
	eor	r3, r3, r8
	eor	r2, r2, r9
	str	r2, [ip, #60]
	ldr	r9, [ip, #188]
	eor	r10, r10, r1
	eor	r2, r2, r9
	str	r2, [ip, #188]
	ldr	r2, [ip, #4]
	vmov	r9, s11
	eor	r6, r6, r2
	vmov	r2, s3
	str	r6, [ip, #4]
	eor	r6, r6, fp
	str	r6, [ip, #132]
	ldr	r6, [ip, #56]
	eor	r2, r2, r7
	eor	r2, r2, r6
	ldr	r6, [ip, #184]
	str	r2, [ip, #56]
	eor	r2, r2, r6
	str	r2, [ip, #184]
	eor	r2, r0, lr
	eor	r4, r4, r2
	ldr	r6, [ip, #48]
	eor	r4, r4, r6
	str	r4, [ip, #48]
	vmov	r6, s6
	eor	r4, r4, r6
	str	r4, [ip, #176]
	vmov	r4, s12
	eor	r6, r6, r4
	eor	r9, r9, r6
	ldr	r6, [ip, #12]
	eor	r10, r10, r9
	eor	r10, r10, r6
	str	r10, [ip, #12]
	eor	r10, r10, r5
	str	r10, [ip, #140]
	eor	r5, r5, r8
	vmov	r6, s14
	eor	r8, r4, r8
	eor	r4, r4, r1
	eor	r4, r4, r2
	vmov	r2, s1
	eor	r1, r2, r1
	eor	r6, r6, r5
	ldr	r10, [ip, #8]
	eor	r1, r1, r5
	eor	r6, r6, r10
	ldr	r5, [ip, #28]
	str	r6, [ip, #8]
	eor	r4, r4, r5
	vmov	r10, s4
	eor	r6, r6, r10
	ldr	r5, [ip, #44]
	str	r6, [ip, #136]
	eor	r8, r8, r5
	str	r8, [ip, #44]
	eor	r8, r8, r0
	str	r4, [ip, #28]
	ldr	r0, [ip, #156]
	str	r8, [ip, #172]
	eor	r4, r4, r0
	ldr	r0, [ip, #36]
	str	r4, [ip, #156]
	eor	r1, r1, r0
	vmov	r0, s13
	str	r1, [ip, #36]
	eor	r1, r1, r0
	eor	r0, r0, r7
	str	r1, [ip, #164]
	vmov	r1, s10
	eor	r0, r0, r1
	ldr	r1, [ip, #40]
	eor	r7, lr, r7
	eor	r0, r0, r1
	vmov	r1, s7
	str	r0, [ip, #40]
	eor	r0, r0, r1
	str	r0, [ip, #168]
	eor	r9, r7, r9
	ldr	r0, [ip, #32]
	eor	r1, r1, r7
	eor	r9, r9, r0
	str	r9, [ip, #32]
	ldr	r0, [ip, #160]
	eor	r9, r9, r0
	ldr	r0, [ip, #20]
	str	r9, [ip, #160]
	eor	r1, r1, r0
	str	r1, [ip, #20]
	vmov	r0, s5
	eor	r1, r1, r0
	str	r1, [ip, #148]
	eor	r0, r2, r0
	vmov	r1, s9
	eor	r3, r3, r0
	eor	r1, r1, r0
	ldr	r0, [ip, #16]
	eor	r3, r3, r0
	str	r3, [ip, #16]
	eor	r3, r3, lr
	ldr	r0, [ip, #24]
	str	r3, [ip, #144]
	eor	r1, r1, r0
	str	r1, [ip, #24]
	eor	r1, r1, r2
	str	r1, [ip, #152]
	add	ip, ip, #64
	ldr	fp, [ip, #140]
	ldr	lr, [ip, #144]
	ldr	r0, [ip, #148]
	ldr	r7, [ip, #152]
	ldr	r2, [ip, #156]
	ldr	r8, [ip, #160]
	ldr	r3, [ip, #164]
	ldr	r1, [ip, #168]
	ldr	r5, [ip, #172]
	ldr	r4, [ip, #176]
	ldr	r6, [ip, #180]
	ldr	r9, [ip, #184]
	vmov	s0, lr
	vmov	s1, r4
	eor	r4, r8, r0
	vmov	s2, r0
	vmov	s3, r4
	eor	r4, r6, r7
	vmov	s4, r7
	eor	r7, r8, r5
	vmov	s5, r7
	eor	r7, r9, fp
	ldr	r10, [ip, #136]
	ldr	lr, [ip, #188]
	eor	r9, r1, r4
	vmov	s6, r4
	eor	r4, lr, r3
	eor	r9, r9, r4
	vmov	s7, r9
	eor	r9, r2, r1
	vmov	s8, r1
	eor	r1, fp, r6
	vmov	s9, fp
	eor	fp, r8, r9
	eor	r1, r1, r3
	ldr	r0, [ip, #132]
	eor	r1, r1, r9
	eor	r2, r5, r3
	eor	r8, r10, r7
	eor	r2, r2, r8
	vmov	s10, r2
	vmov	r2, s1
	vmov	s11, r7
	eor	r7, r5, r2
	eor	r8, r7, r8
	vmov	s13, r5
	vmov	s12, r8
	eor	fp, fp, r8
	ldr	r8, [ip, #0]
	vmov	r5, s3
	eor	fp, fp, r8
	eor	r8, r0, r7
	eor	r7, r3, r7
	eor	r7, r7, r5
	vmov	s14, r7
	str	fp, [ip, #0]
	eor	r1, r1, r8
	vmov	r3, s0
	ldr	r7, [ip, #60]
	eor	r8, r3, r8
	eor	r1, r1, r7
	ldr	r7, [ip, #128]
	str	r1, [ip, #60]
	eor	r1, r1, lr
	str	r1, [ip, #188]
	eor	fp, fp, r7
	str	fp, [ip, #128]
	eor	fp, r7, r9
	eor	fp, fp, r8
	vmov	s15, fp
	vmov	fp, s11
	eor	lr, r6, r3
	eor	lr, lr, fp
	vmov	s11, r6
	eor	r1, r10, r4
	eor	lr, lr, r4
	vmov	r4, s5
	eor	lr, lr, r4
	ldr	r6, [ip, #48]
	eor	fp, r2, fp
	eor	lr, lr, r6
	str	lr, [ip, #48]
	eor	lr, lr, r2
	str	lr, [ip, #176]
	eor	r2, r7, r0
	vmov	r6, s6
	eor	r7, r7, r6
	eor	r6, r9, r6
	eor	r9, r9, r5
	eor	r6, r6, r1
	ldr	lr, [ip, #4]
	eor	r2, r2, r1
	eor	r6, r6, lr
	vmov	lr, s14
	str	r6, [ip, #4]
	eor	r6, r6, r0
	eor	fp, r9, fp
	str	r6, [ip, #132]
	ldr	r5, [ip, #40]
	eor	lr, lr, r7
	eor	lr, lr, r5
	str	lr, [ip, #40]
	ldr	r0, [ip, #12]
	eor	r2, r2, fp
	eor	r2, r2, r0
	vmov	r0, s9
	str	r2, [ip, #12]
	eor	r2, r2, r0
	str	r2, [ip, #140]
	vmov	r2, s8
	eor	lr, lr, r2
	eor	r0, r0, r8
	str	lr, [ip, #168]
	ldr	r5, [ip, #44]
	eor	r8, r8, r9
	eor	r8, r8, r5
	vmov	r5, s7
	vmov	r6, s13
	str	r8, [ip, #44]
	eor	r8, r8, r6
	str	r8, [ip, #172]
	eor	r6, r6, r3
	eor	r6, r6, r1
	vmov	r8, s4
	eor	r1, r8, r1
	eor	r5, r5, r0
	eor	r1, r1, r0
	ldr	r0, [ip, #8]
	eor	r6, r6, r9
	eor	r5, r5, r0
	str	r5, [ip, #8]
	eor	r5, r5, r10
	eor	r10, r10, r7
	ldr	r0, [ip, #28]
	eor	r7, r3, r7
	eor	r6, r6, r0
	eor	fp, r7, fp
	str	r5, [ip, #136]
	str	r6, [ip, #28]
	ldr	r0, [ip, #156]
	eor	r10, r10, r4
	eor	r6, r6, r0
	ldr	r0, [ip, #36]
	str	r6, [ip, #156]
	eor	r1, r1, r0
	ldr	r0, [ip, #56]
	str	r1, [ip, #36]
	eor	r10, r10, r0
	ldr	r0, [ip, #164]
	str	r10, [ip, #56]
	eor	r1, r1, r0
	str	r1, [ip, #164]
	ldr	r0, [ip, #184]
	eor	r7, r2, r7
	eor	r10, r10, r0
	ldr	r0, [ip, #32]
	str	r10, [ip, #184]
	eor	fp, fp, r0
	vmov	r0, s11
	eor	r2, r2, r0
	vmov	r1, s3
	eor	r2, r2, r1
	vmov	r1, s12
	eor	r2, r2, r1
	str	fp, [ip, #32]
	ldr	r1, [ip, #160]
	eor	fp, fp, r1
	ldr	r1, [ip, #52]
	str	fp, [ip, #160]
	eor	r2, r2, r1
	ldr	r1, [ip, #20]
	str	r2, [ip, #52]
	eor	r2, r2, r0
	eor	r7, r7, r1
	str	r2, [ip, #180]
	str	r7, [ip, #20]
	vmov	r0, s2
	eor	r7, r7, r0
	str	r7, [ip, #148]
	eor	r0, r8, r0
	vmov	r2, s15
	vmov	r1, s10
	eor	r1, r1, r0
	eor	r2, r2, r0
	ldr	r0, [ip, #16]
	eor	r2, r2, r0
	ldr	r0, [ip, #24]
	str	r2, [ip, #16]
	eor	r1, r1, r0
	eor	r2, r2, r3
	str	r1, [ip, #24]
	eor	r1, r1, r8
	str	r2, [ip, #144]
	str	r1, [ip, #152]
	add	ip, ip, #192
	ldr	r9, [ip, #136]
	ldr	r10, [ip, #140]
	ldr	fp, [ip, #144]
	ldr	lr, [ip, #148]
	ldr	r1, [ip, #152]
	ldr	r3, [ip, #156]
	ldr	r7, [ip, #160]
	ldr	r6, [ip, #164]
	ldr	r0, [ip, #168]
	ldr	r8, [ip, #172]
	ldr	r4, [ip, #176]
	ldr	r2, [ip, #180]
	vmov	s2, r0
	vmov	s1, r4
	eor	r0, r10, fp
	vmov	s0, r2
	vmov	s3, r0
	eor	r0, r9, r8
	vmov	s4, fp
	eor	fp, r6, r1
	eor	r0, r0, lr
	ldr	r2, [ip, #184]
	ldr	r4, [ip, #188]
	ldr	r5, [ip, #24]
	eor	r0, r0, fp
	vmov	s5, fp
	eor	fp, r7, lr
	vmov	s6, lr
	eor	lr, r7, r8
	eor	r7, r2, r10
	eor	r10, r3, r7
	eor	r0, r0, r10
	eor	r0, r0, r5
	str	r0, [ip, #24]
	eor	r0, r0, r1
	str	r0, [ip, #152]
	vmov	s7, fp
	vmov	s9, r10
	eor	r0, r4, r6
	ldr	r5, [ip, #132]
	eor	fp, r9, lr
	vmov	s8, r9
	vmov	r9, s4
	eor	lr, r9, lr
	eor	lr, lr, r7
	vmov	r10, s2
	eor	r7, r10, r7
	vmov	s10, r7
	ldr	r7, [ip, #48]
	eor	lr, lr, r0
	eor	lr, lr, r7
	vmov	r7, s1
	str	lr, [ip, #48]
	eor	lr, lr, r7
	str	lr, [ip, #176]
	ldr	lr, [ip, #128]
	vmov	s11, r3
	eor	r9, r2, lr
	eor	r9, r9, r10
	eor	r2, r5, r7
	vmov	r7, s3
	vmov	s3, r5
	eor	r5, r3, r2
	eor	r3, lr, r8
	vmov	s12, lr
	eor	lr, r10, r1
	eor	r1, r4, r1
	eor	r1, fp, r1
	eor	r7, r7, r2
	eor	r9, r9, r0
	eor	r3, r3, r5
	ldr	r10, [ip, #36]
	eor	r7, r7, r1
	eor	r7, r7, r10
	str	r7, [ip, #36]
	eor	r7, r7, r6
	str	r7, [ip, #164]
	vmov	r7, s4
	eor	r10, r7, lr
	vmov	s13, r1
	vmov	s4, lr
	eor	r2, r2, r10
	vmov	r1, s9
	eor	r6, r6, r10
	eor	r6, r6, r1
	eor	r3, r3, r10
	ldr	r1, [ip, #16]
	eor	r10, r0, r10
	eor	r3, r3, r1
	str	r3, [ip, #16]
	eor	r3, r3, r7
	str	r3, [ip, #144]
	vmov	r1, s7
	eor	r3, r5, r1
	eor	r9, r9, r3
	eor	r7, r7, r3
	ldr	lr, [ip, #12]
	vmov	r3, s10
	eor	r9, r9, lr
	ldr	lr, [ip, #44]
	eor	r5, r5, r3
	eor	r7, r7, lr
	str	r7, [ip, #44]
	eor	r7, r7, r8
	str	r7, [ip, #172]
	str	r9, [ip, #12]
	ldr	lr, [ip, #140]
	vmov	r7, s0
	eor	r9, r9, lr
	str	r9, [ip, #140]
	eor	r9, r7, r0
	eor	r8, r8, r9
	eor	r2, r2, r8
	ldr	r9, [ip, #8]
	eor	r8, r5, r8
	eor	r2, r2, r9
	str	r2, [ip, #8]
	vmov	r9, s8
	eor	r2, r2, r9
	str	r2, [ip, #136]
	ldr	r2, [ip, #60]
	eor	r5, fp, r5
	eor	r8, r8, r2
	str	r8, [ip, #60]
	eor	r8, r8, r4
	str	r8, [ip, #188]
	vmov	r2, s6
	eor	fp, r2, fp
	eor	r3, r3, fp
	ldr	r4, [ip, #28]
	eor	r10, r10, fp
	eor	r10, r10, r4
	ldr	r4, [ip, #52]
	str	r10, [ip, #28]
	eor	r3, r3, r4
	str	r3, [ip, #52]
	vmov	r4, s11
	eor	r10, r10, r4
	eor	r3, r3, r7
	str	r3, [ip, #180]
	vmov	r3, s3
	eor	r4, r4, r3
	eor	r4, r4, r9
	eor	r4, r4, r0
	vmov	r0, s12
	str	r10, [ip, #156]
	vmov	r8, s1
	eor	r7, r0, r7
	eor	r8, r8, r7
	eor	r1, r1, r8
	vmov	r8, s5
	eor	r6, r6, r1
	eor	r8, r8, r1
	vmov	r1, s4
	eor	r1, r1, r7
	vmov	r9, s13
	eor	r7, r7, r9
	ldr	r9, [ip, #56]
	eor	r4, r4, r1
	eor	r7, r7, r9
	ldr	r9, [ip, #40]
	str	r7, [ip, #56]
	eor	r8, r8, r9
	ldr	r9, [ip, #32]
	str	r8, [ip, #40]
	eor	r6, r6, r9
	str	r6, [ip, #32]
	ldr	r9, [ip, #160]
	eor	r1, r2, r1
	eor	r6, r6, r9
	str	r6, [ip, #160]
	ldr	r6, [ip, #184]
	eor	r7, r7, r6
	ldr	r6, [ip, #4]
	str	r7, [ip, #184]
	eor	r4, r4, r6
	str	r4, [ip, #4]
	eor	r4, r4, r3
	vmov	r6, s2
	eor	r8, r8, r6
	ldr	r3, [ip, #20]
	str	r8, [ip, #168]
	eor	r1, r1, r3
	str	r1, [ip, #20]
	eor	r1, r1, r2
	str	r1, [ip, #148]
	ldr	r1, [ip, #0]
	str	r4, [ip, #132]
	eor	r5, r5, r1
	str	r5, [ip, #0]
	eor	r5, r5, r0
	str	r5, [ip, #128]
	add	ip, ip, #64
	ldr	fp, [ip, #140]
	ldr	r9, [ip, #144]
	ldr	r2, [ip, #148]
	ldr	r1, [ip, #152]
	ldr	r7, [ip, #156]
	ldr	r10, [ip, #160]
	ldr	r8, [ip, #164]
	ldr	r6, [ip, #168]
	ldr	r4, [ip, #172]
	ldr	lr, [ip, #176]
	vmov	s0, r10
	ldr	r5, [ip, #188]
	vmov	s5, r8
	vmov	s1, r5
	ldr	r0, [ip, #136]
	vmov	s3, r2
	eor	r2, r0, r6
	ldr	r10, [ip, #180]
	ldr	r3, [ip, #184]
	eor	r5, r4, r1
	vmov	s2, r1
	ldr	r1, [ip, #132]
	vmov	s4, r2
	eor	r2, r1, r0
	eor	r8, r7, r6
	eor	r2, r2, r8
	vmov	s6, r2
	vmov	s7, r6
	eor	r2, r9, r8
	vmov	s8, fp
	eor	r6, r3, fp
	eor	fp, r1, lr
	eor	r1, r10, fp
	eor	r8, fp, r8
	eor	fp, r9, fp
	eor	r1, r1, r5
	vmov	s9, r1
	vmov	s10, lr
	vmov	s11, fp
	eor	fp, r4, r6
	vmov	r4, s5
	eor	r6, r4, r6
	eor	r2, r2, r6
	vmov	s12, r2
	ldr	r1, [ip, #128]
	eor	lr, r0, r5
	eor	r2, r0, r8
	vmov	r0, s3
	eor	r4, r7, r0
	eor	r4, r4, lr
	eor	r4, r4, r6
	ldr	r6, [ip, #24]
	vmov	s13, r7
	eor	r4, r4, r6
	str	r4, [ip, #24]
	vmov	r6, s2
	eor	r4, r4, r6
	str	r4, [ip, #152]
	vmov	r4, s7
	eor	r7, r4, r0
	eor	r4, r1, r9
	eor	r4, r4, r5
	eor	r4, r4, r8
	ldr	r5, [ip, #16]
	eor	r4, r4, r5
	str	r4, [ip, #16]
	eor	r4, r4, r9
	str	r4, [ip, #144]
	vmov	r4, s0
	eor	r5, r4, fp
	eor	r2, r2, r5
	vmov	s14, r5
	ldr	r5, [ip, #0]
	eor	r2, r2, r5
	str	r2, [ip, #0]
	vmov	r5, s4
	eor	r2, r2, r1
	str	r2, [ip, #128]
	eor	r2, r4, r0
	vmov	s4, r9
	eor	r5, r5, r2
	eor	r5, r5, fp
	ldr	r9, [ip, #52]
	eor	fp, r10, fp
	eor	r5, r5, r9
	str	r5, [ip, #52]
	eor	r5, r5, r10
	eor	r10, r1, r10
	eor	r1, r3, r1
	str	r5, [ip, #180]
	eor	r6, r6, r10
	ldr	r5, [ip, #20]
	eor	r7, r7, r6
	eor	r7, r7, r5
	str	r7, [ip, #20]
	eor	r7, r7, r0
	str	r7, [ip, #148]
	eor	r1, r1, r2
	eor	r0, r2, lr
	vmov	r5, s1
	eor	lr, r5, lr
	eor	lr, r4, lr
	eor	r10, r10, lr
	ldr	r7, [ip, #56]
	vmov	r9, s11
	eor	r10, r10, r7
	vmov	r7, s8
	eor	lr, r7, lr
	str	r10, [ip, #56]
	eor	r10, r10, r3
	str	r10, [ip, #184]
	eor	lr, lr, r9
	ldr	r3, [ip, #36]
	vmov	r10, s10
	eor	lr, lr, r3
	str	lr, [ip, #36]
	vmov	r3, s5
	eor	lr, lr, r3
	str	lr, [ip, #164]
	eor	lr, r10, r6
	vmov	r10, s13
	eor	lr, r2, lr
	eor	r2, r10, r2
	eor	r2, r2, r9
	ldr	r9, [ip, #44]
	ldr	r10, [ip, #32]
	eor	r2, r2, r9
	vmov	r9, s12
	eor	r9, r9, lr
	eor	r9, r9, r10
	str	r9, [ip, #32]
	eor	r9, r9, r4
	eor	lr, r3, lr
	eor	r3, r5, r3
	eor	r8, r3, r8
	str	r2, [ip, #44]
	str	r9, [ip, #160]
	eor	fp, fp, r8
	ldr	r4, [ip, #60]
	eor	r1, r1, r8
	eor	fp, fp, r4
	str	fp, [ip, #60]
	ldr	r4, [ip, #172]
	eor	fp, fp, r5
	eor	r2, r2, r4
	str	r2, [ip, #172]
	vmov	r4, s6
	ldr	r2, [ip, #12]
	eor	r4, r4, r3
	eor	r1, r1, r2
	vmov	r2, s4
	str	r1, [ip, #12]
	eor	r2, r2, r3
	ldr	r3, [ip, #40]
	eor	r1, r1, r7
	eor	lr, lr, r3
	str	r1, [ip, #140]
	str	lr, [ip, #40]
	vmov	r3, s7
	eor	lr, lr, r3
	eor	r3, r3, r2
	vmov	r1, s14
	eor	r2, r2, r1
	ldr	r1, [ip, #48]
	eor	r4, r4, r6
	eor	r2, r2, r1
	vmov	r1, s9
	str	lr, [ip, #168]
	str	fp, [ip, #188]
	str	r2, [ip, #48]
	eor	r1, r1, r3
	eor	r0, r0, r3
	ldr	r3, [ip, #4]
	eor	r4, r4, r3
	ldr	r3, [ip, #8]
	str	r4, [ip, #4]
	eor	r1, r1, r3
	ldr	r3, [ip, #136]
	str	r1, [ip, #8]
	eor	r1, r1, r3
	str	r1, [ip, #136]
	vmov	r1, s10
	eor	r2, r2, r1
	ldr	r1, [ip, #28]
	str	r2, [ip, #176]
	eor	r0, r0, r1
	vmov	r1, s13
	str	r0, [ip, #28]
	eor	r0, r0, r1
	str	r0, [ip, #156]
	ldr	r0, [ip, #132]
	eor	r4, r4, r0
	str	r4, [ip, #132]
	add	ip, ip, #64
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	btfy_gf2t16_s1_asm, .-btfy_gf2t16_s1_asm
	.align	2
	.global	ibtfy_gf2t16_s1_asm
	.syntax unified
	.type	ibtfy_gf2t16_s1_asm, %function
ibtfy_gf2t16_s1_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	ip, r0
	ldr	r0, [ip, #12]
	ldr	r1, [ip, #16]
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
	vmov	s5, r2
	vmov	s2, fp
	vmov	s0, r0
	vmov	s4, r9
	ldr	fp, [ip, #4]
	ldr	r2, [ip, #8]
	vmov	s8, r5
	vmov	s7, r10
	vmov	s1, r1
	ldr	r1, [ip, #156]
	ldr	r5, [ip, #0]
	vmov	s6, r7
	ldr	r0, [ip, #152]
	ldr	r7, [ip, #188]
	eors	r1, r1, r4
	eors	r0, r0, r3
	eor	r7, r7, lr
	str	r0, [ip, #152]
	vmov	lr, s8
	ldr	r9, [ip, #128]
	ldr	r10, [ip, #132]
	str	r7, [ip, #188]
	eor	r9, r9, r5
	eor	r10, r10, fp
	str	r9, [ip, #128]
	vmov	r4, s6
	str	r1, [ip, #156]
	ldr	r5, [ip, #160]
	vmov	r3, s7
	eor	r5, r5, lr
	vmov	s3, r8
	ldr	lr, [ip, #180]
	str	r5, [ip, #160]
	eor	lr, lr, r3
	ldr	r3, [ip, #168]
	ldr	r8, [ip, #164]
	eors	r3, r3, r4
	eor	r8, r8, r6
	str	lr, [ip, #180]
	ldr	r6, [ip, #136]
	str	r3, [ip, #168]
	eors	r6, r6, r2
	eor	r2, r8, r7
	vmov	s10, r10
	vmov	r4, s5
	vmov	s9, r6
	str	r8, [ip, #164]
	str	r10, [ip, #132]
	str	r6, [ip, #136]
	eors	r7, r7, r3
	eors	r7, r7, r6
	eor	r6, r10, r9
	ldr	r10, [ip, #148]
	eor	r6, r6, lr
	eor	r10, r10, r4
	ldr	r4, [ip, #176]
	str	r10, [ip, #148]
	vmov	s11, r10
	vmov	r10, s4
	eor	r4, r4, r10
	str	r4, [ip, #176]
	vmov	s12, r4
	ldr	r10, [ip, #172]
	vmov	r4, s3
	eor	r10, r10, r4
	eor	r4, lr, r2
	str	r10, [ip, #172]
	vmov	s13, r4
	eor	r4, r3, r2
	eors	r2, r2, r1
	eor	r1, r1, r10
	eors	r6, r6, r4
	eor	r6, r6, fp
	vmov	fp, s2
	str	r6, [ip, #4]
	ldr	r6, [ip, #184]
	eor	r8, r8, r1
	eor	r6, r6, fp
	str	r6, [ip, #184]
	eor	r8, r6, r8
	eors	r6, r6, r5
	eors	r5, r5, r0
	eors	r5, r5, r1
	eors	r0, r0, r6
	ldr	r1, [ip, #28]
	eor	r9, r9, r0
	eor	r7, r7, r9
	eors	r5, r5, r4
	eor	r7, r7, fp
	vmov	fp, s6
	str	r7, [ip, #56]
	eors	r5, r5, r1
	vmov	r1, s11
	str	r5, [ip, #28]
	eor	r5, r10, r1
	vmov	r7, s12
	eor	r10, r10, r7
	eor	r5, r5, lr
	eor	r5, r5, r9
	eor	r5, r5, fp
	str	r5, [ip, #40]
	ldr	fp, [ip, #144]
	vmov	r5, s9
	eors	r7, r7, r5
	vmov	r5, s1
	eor	fp, fp, r5
	str	fp, [ip, #144]
	eor	lr, fp, lr
	vmov	r5, s10
	eor	fp, r5, fp
	eor	fp, fp, r0
	ldr	r0, [ip, #24]
	vmov	s2, fp
	eor	r0, r8, r0
	vmov	fp, s5
	str	r0, [ip, #24]
	eor	r0, r1, lr
	eors	r2, r2, r0
	eors	r0, r0, r3
	eor	r9, r9, r2
	eor	r0, r0, fp
	str	r0, [ip, #20]
	ldr	r0, [ip, #140]
	vmov	fp, s0
	eor	r0, r0, fp
	str	r0, [ip, #140]
	eors	r7, r7, r0
	eor	r3, r3, r10
	eors	r7, r7, r6
	eor	r10, r0, r10
	eors	r7, r7, r4
	eor	r7, r7, fp
	eor	lr, lr, r10
	vmov	r4, s8
	str	r7, [ip, #12]
	ldr	r7, [ip, #60]
	eor	r9, r9, r10
	eor	r9, r9, r4
	vmov	r4, s4
	str	r9, [ip, #32]
	eor	lr, lr, r4
	eor	r4, r5, r3
	eors	r5, r5, r0
	eors	r6, r6, r4
	str	lr, [ip, #48]
	eor	r5, r5, r8
	eors	r5, r5, r7
	eors	r4, r4, r2
	str	r5, [ip, #60]
	eors	r0, r0, r3
	vmov	r2, s1
	eors	r3, r3, r1
	eors	r3, r3, r2
	str	r3, [ip, #16]
	vmov	r2, s9
	vmov	r3, s13
	eors	r3, r3, r0
	eors	r2, r2, r0
	ldr	r0, [ip, #0]
	eors	r1, r1, r2
	eors	r6, r6, r0
	ldr	r0, [ip, #8]
	str	r6, [ip, #0]
	eors	r3, r3, r0
	vmov	r0, s2
	str	r3, [ip, #8]
	eors	r0, r0, r2
	vmov	r2, s3
	eors	r4, r4, r2
	ldr	r2, [ip, #36]
	str	r4, [ip, #44]
	eors	r0, r0, r2
	str	r0, [ip, #36]
	vmov	r0, s7
	eors	r1, r1, r0
	str	r1, [ip, #52]
	add	ip, ip, #64
	ldr	r0, [ip, #0]
	ldr	r1, [ip, #4]
	ldr	r2, [ip, #8]
	ldr	r3, [ip, #12]
	ldr	r4, [ip, #16]
	ldr	r5, [ip, #20]
	ldr	r6, [ip, #24]
	ldr	r7, [ip, #28]
	ldr	r8, [ip, #32]
	ldr	r9, [ip, #36]
	ldr	r10, [ip, #40]
	ldr	fp, [ip, #44]
	ldr	lr, [ip, #48]
	vmov	s1, r3
	vmov	s0, lr
	ldr	lr, [ip, #52]
	ldr	r3, [ip, #56]
	vmov	s2, r0
	vmov	s4, r1
	ldr	r0, [ip, #60]
	vmov	s3, lr
	vmov	s5, fp
	ldr	r1, [ip, #136]
	ldr	lr, [ip, #144]
	ldr	fp, [ip, #148]
	eors	r1, r1, r2
	vmov	s9, r9
	eor	fp, fp, r5
	vmov	s8, r7
	eor	lr, lr, r4
	ldr	r7, [ip, #160]
	vmov	s6, r10
	eor	r7, r7, r8
	vmov	s7, r0
	ldr	r10, [ip, #152]
	ldr	r9, [ip, #184]
	ldr	r0, [ip, #188]
	eor	r10, r10, r6
	eor	r9, r9, r3
	eor	r4, fp, lr
	str	r1, [ip, #136]
	str	r7, [ip, #160]
	str	r9, [ip, #184]
	str	r10, [ip, #152]
	str	fp, [ip, #148]
	str	lr, [ip, #144]
	vmov	r2, s9
	ldr	r8, [ip, #164]
	vmov	r5, s8
	eor	r8, r8, r2
	eor	r2, r7, r9
	eor	r7, r10, r7
	str	r8, [ip, #164]
	eor	r10, r10, r2
	vmov	s10, r2
	ldr	r2, [ip, #156]
	eor	r9, r9, r8
	eors	r2, r2, r5
	vmov	s11, fp
	eor	fp, r2, r4
	vmov	s13, r4
	vmov	s12, fp
	vmov	fp, s7
	eor	r0, r0, fp
	str	r2, [ip, #156]
	str	r0, [ip, #188]
	ldr	fp, [ip, #168]
	vmov	r4, s6
	eor	fp, fp, r4
	eor	r4, fp, r1
	vmov	s14, r1
	eor	r8, r8, r0
	eors	r4, r4, r0
	ldr	r0, [ip, #172]
	vmov	r1, s5
	eors	r0, r0, r1
	eors	r2, r2, r0
	eors	r7, r7, r2
	eor	r2, r2, r9
	eor	r1, fp, r8
	eors	r7, r7, r1
	eors	r7, r7, r5
	str	r7, [ip, #28]
	eors	r6, r6, r2
	vmov	s8, r1
	str	r6, [ip, #24]
	str	fp, [ip, #168]
	str	r0, [ip, #172]
	ldr	r9, [ip, #128]
	ldr	r5, [ip, #132]
	vmov	r7, s4
	eors	r5, r5, r7
	vmov	r1, s3
	ldr	r6, [ip, #180]
	str	r5, [ip, #132]
	eors	r6, r6, r1
	eor	r1, lr, r6
	eor	lr, lr, r10
	vmov	s15, lr
	vmov	lr, s2
	eor	r9, r9, lr
	eor	r10, r9, r10
	str	r9, [ip, #128]
	eor	r9, fp, r9
	eor	r4, r4, r10
	eors	r4, r4, r3
	str	r6, [ip, #180]
	eor	r8, r6, r8
	eor	r9, r9, r5
	eor	r9, r9, r8
	eor	r9, r9, r7
	str	r9, [ip, #4]
	vmov	r3, s11
	str	r4, [ip, #56]
	eor	r4, r3, r6
	eors	r4, r4, r0
	eor	r6, fp, r6
	vmov	r7, s13
	eors	r6, r6, r7
	ldr	r7, [ip, #20]
	eor	r4, r4, r10
	eors	r6, r6, r7
	str	r6, [ip, #20]
	vmov	r6, s6
	eors	r4, r4, r6
	str	r4, [ip, #40]
	ldr	r4, [ip, #140]
	vmov	r6, s1
	eors	r4, r4, r6
	vmov	r7, s14
	eor	r9, r4, r5
	eor	r9, r9, r2
	vmov	r2, s7
	eor	r9, r9, r2
	str	r9, [ip, #60]
	str	r4, [ip, #140]
	eors	r7, r7, r4
	eors	r1, r1, r4
	ldr	r2, [ip, #176]
	vmov	r9, s0
	eor	r2, r2, r9
	eors	r0, r0, r2
	eor	fp, fp, r0
	eors	r1, r1, r0
	eor	r1, r1, r9
	str	r1, [ip, #48]
	eor	r10, r0, r10
	eor	r4, r4, r8
	eor	r5, r5, fp
	eor	r3, r3, fp
	vmov	r1, s15
	eors	r1, r1, r5
	str	r2, [ip, #176]
	ldr	r0, [ip, #8]
	eor	fp, fp, r4
	eor	fp, fp, r0
	eor	r10, r10, r4
	vmov	r0, s10
	eors	r2, r2, r0
	eors	r0, r0, r5
	vmov	r4, s12
	eor	r8, r8, r5
	eor	r0, r0, lr
	str	r0, [ip, #0]
	str	fp, [ip, #8]
	eor	r10, r10, r4
	eor	r8, r8, r4
	ldr	r4, [ip, #32]
	eors	r2, r2, r7
	eor	r10, r10, r4
	eors	r1, r1, r7
	vmov	r4, s5
	eor	r8, r8, r4
	vmov	r4, s8
	eors	r2, r2, r4
	vmov	r4, s9
	eors	r1, r1, r4
	eors	r2, r2, r6
	str	r10, [ip, #32]
	str	r8, [ip, #44]
	str	r1, [ip, #36]
	ldr	r0, [ip, #16]
	eors	r7, r7, r3
	eors	r3, r3, r0
	vmov	r0, s3
	eors	r7, r7, r0
	str	r3, [ip, #16]
	str	r2, [ip, #12]
	str	r7, [ip, #52]
	add	ip, ip, #192
	ldr	r3, [ip, #40]
	ldr	r1, [ip, #44]
	vmov	s1, r3
	ldr	r2, [ip, #172]
	ldr	r9, [ip, #20]
	ldr	r10, [ip, #24]
	ldr	fp, [ip, #28]
	ldr	lr, [ip, #32]
	ldr	r4, [ip, #56]
	ldr	r7, [ip, #12]
	ldr	r8, [ip, #16]
	vmov	s4, r4
	eors	r2, r2, r1
	ldr	r3, [ip, #48]
	ldr	r6, [ip, #188]
	vmov	s5, r7
	vmov	s0, r8
	ldr	r8, [ip, #36]
	ldr	r5, [ip, #148]
	ldr	r4, [ip, #152]
	ldr	r7, [ip, #156]
	ldr	r1, [ip, #160]
	ldr	r0, [ip, #164]
	eor	r4, r4, r10
	vmov	s2, r3
	eor	r0, r0, r8
	eor	r7, r7, fp
	eor	r1, r1, lr
	str	r1, [ip, #160]
	ldr	r8, [ip, #8]
	str	r7, [ip, #156]
	ldr	r3, [ip, #52]
	str	r0, [ip, #164]
	str	r2, [ip, #172]
	ldr	r10, [ip, #132]
	vmov	s6, r4
	vmov	s8, r8
	vmov	s3, r3
	str	r4, [ip, #152]
	vmov	r8, s5
	ldr	r3, [ip, #60]
	eor	lr, r1, r2
	eor	r5, r5, r9
	str	r5, [ip, #148]
	eors	r6, r6, r3
	eor	r4, r7, r6
	vmov	s7, r4
	ldr	r4, [ip, #140]
	str	r6, [ip, #188]
	eor	r4, r4, r8
	eors	r6, r6, r0
	str	r4, [ip, #140]
	eors	r7, r7, r6
	ldr	r8, [ip, #4]
	vmov	s10, r4
	eor	r10, r10, r8
	eor	r7, r10, r7
	vmov	r8, s6
	str	r10, [ip, #132]
	eor	r10, r10, r8
	vmov	s9, r10
	ldr	r8, [ip, #184]
	eor	r10, r4, r2
	vmov	r4, s4
	eor	r8, r8, r4
	eor	r1, r1, r8
	eor	r0, r8, r0
	str	r8, [ip, #184]
	ldr	r8, [ip, #180]
	vmov	r4, s3
	eor	r8, r8, r4
	ldr	r4, [ip, #168]
	eor	r5, r5, r8
	str	r8, [ip, #180]
	vmov	s11, r5
	vmov	r5, s1
	eors	r4, r4, r5
	ldr	r5, [ip, #136]
	str	r4, [ip, #168]
	eors	r6, r6, r4
	eor	lr, lr, r6
	eor	lr, lr, fp
	str	lr, [ip, #28]
	eor	fp, r2, r0
	ldr	lr, [ip, #24]
	eor	fp, fp, lr
	str	fp, [ip, #24]
	eor	fp, r7, r10
	eor	fp, fp, r3
	eor	r3, r4, r8
	eor	r3, r3, r9
	str	fp, [ip, #60]
	vmov	r9, s2
	ldr	lr, [ip, #128]
	vmov	fp, s10
	eor	r8, r8, r6
	vmov	s10, r0
	str	r3, [ip, #20]
	ldr	r3, [ip, #176]
	ldr	r0, [ip, #4]
	eor	r3, r3, r9
	str	r3, [ip, #176]
	vmov	r9, s8
	eors	r2, r2, r3
	eor	r5, r5, r9
	str	r5, [ip, #136]
	eors	r5, r5, r4
	eors	r4, r4, r2
	eor	fp, fp, r2
	eor	r2, r2, r8
	eor	r8, r8, r0
	str	r8, [ip, #4]
	vmov	r8, s3
	eor	r2, r2, r9
	str	r2, [ip, #8]
	eor	r2, r3, r1
	ldr	r0, [ip, #0]
	eors	r2, r2, r6
	vmov	r6, s5
	eors	r2, r2, r6
	str	r2, [ip, #12]
	eor	lr, lr, r0
	vmov	r2, s11
	str	lr, [ip, #128]
	eor	r6, r2, r5
	eor	r6, r6, r10
	eor	r6, r6, r8
	str	r6, [ip, #52]
	vmov	r6, s6
	eor	r6, r6, lr
	vmov	r8, s0
	eors	r6, r6, r1
	eors	r1, r1, r4
	eor	r4, r4, r8
	eors	r1, r1, r0
	ldr	r0, [ip, #144]
	str	r1, [ip, #0]
	vmov	r1, s7
	eor	r0, r0, r8
	str	r0, [ip, #144]
	str	r4, [ip, #16]
	eors	r3, r3, r0
	eor	r0, r0, fp
	eors	r1, r1, r0
	ldr	r4, [ip, #44]
	eors	r3, r3, r2
	eors	r2, r2, r6
	eors	r3, r3, r7
	eors	r3, r3, r4
	eors	r1, r1, r2
	vmov	r4, s10
	str	r3, [ip, #44]
	vmov	r3, s9
	eors	r3, r3, r0
	eors	r3, r3, r5
	eors	r5, r5, r6
	eors	r3, r3, r4
	ldr	r4, [ip, #36]
	eors	r3, r3, r4
	str	r3, [ip, #36]
	vmov	r3, s2
	eors	r0, r0, r3
	str	r0, [ip, #48]
	vmov	r0, s4
	eors	r5, r5, r0
	vmov	r0, s1
	eors	r2, r2, r0
	ldr	r0, [ip, #32]
	str	r5, [ip, #56]
	str	r2, [ip, #40]
	eors	r1, r1, r0
	str	r1, [ip, #32]
	add	ip, ip, #64
	ldr	r6, [ip, #44]
	ldr	r7, [ip, #48]
	ldr	r8, [ip, #52]
	ldr	r9, [ip, #56]
	ldr	r10, [ip, #60]
	vmov	s0, r7
	ldr	r0, [ip, #20]
	ldr	r1, [ip, #24]
	ldr	r2, [ip, #28]
	ldr	r3, [ip, #32]
	ldr	r4, [ip, #36]
	ldr	r5, [ip, #40]
	vmov	s6, r8
	vmov	s1, r1
	vmov	s3, r9
	vmov	s4, r10
	ldr	fp, [ip, #8]
	ldr	lr, [ip, #12]
	ldr	r7, [ip, #16]
	ldr	r10, [ip, #172]
	vmov	s2, fp
	ldr	r8, [ip, #160]
	vmov	s5, r4
	ldr	r1, [ip, #168]
	eor	r8, r8, r3
	eors	r1, r1, r5
	ldr	r4, [ip, #148]
	eor	r10, r10, r6
	eors	r4, r4, r0
	ldr	r9, [ip, #156]
	str	r1, [ip, #168]
	ldr	r6, [ip, #140]
	ldr	r5, [ip, #144]
	eor	r6, r6, lr
	str	r6, [ip, #140]
	ldr	fp, [ip, #180]
	str	r4, [ip, #148]
	eor	r9, r9, r2
	str	r10, [ip, #172]
	eors	r5, r5, r7
	ldr	lr, [ip, #4]
	eor	r7, r10, r1
	vmov	r3, s6
	eor	fp, fp, r3
	str	r8, [ip, #160]
	str	r9, [ip, #156]
	vmov	s9, fp
	vmov	s8, lr
	vmov	r3, s4
	vmov	s7, r5
	str	r5, [ip, #144]
	vmov	s10, r7
	eor	r4, fp, r4
	str	fp, [ip, #180]
	ldr	r5, [ip, #164]
	vmov	lr, s5
	eor	r5, r5, lr
	ldr	lr, [ip, #188]
	str	r5, [ip, #164]
	eor	lr, lr, r3
	eor	r3, r1, fp
	eors	r3, r3, r0
	str	lr, [ip, #188]
	str	r3, [ip, #20]
	vmov	r3, s3
	ldr	r0, [ip, #184]
	ldr	fp, [ip, #136]
	eors	r0, r0, r3
	str	r0, [ip, #184]
	vmov	r3, s2
	eor	fp, fp, r3
	eor	r3, r5, lr
	eors	r5, r5, r0
	eor	r0, r8, r0
	eor	r8, r8, r3
	eor	r8, r8, r7
	eor	r8, r8, r2
	eor	r2, fp, r6
	str	r8, [ip, #28]
	eors	r2, r2, r7
	str	fp, [ip, #136]
	eor	fp, r1, fp
	eors	r1, r1, r3
	vmov	r8, s1
	eor	r6, r10, r6
	eor	r10, r10, r5
	vmov	s1, r5
	ldr	r5, [ip, #0]
	ldr	r7, [ip, #128]
	eor	r10, r10, r8
	str	r10, [ip, #24]
	eors	r7, r7, r5
	ldr	r5, [ip, #40]
	ldr	r10, [ip, #152]
	str	r7, [ip, #128]
	eor	r10, r10, r8
	eor	r7, r7, r10
	eors	r7, r7, r0
	eor	lr, lr, r7
	eor	fp, fp, r7
	eor	r8, r9, r4
	str	r10, [ip, #152]
	eor	lr, lr, r8
	eors	r7, r7, r4
	eor	r8, r3, r8
	eors	r4, r4, r2
	eors	r7, r7, r5
	vmov	r5, s3
	str	r7, [ip, #40]
	vmov	r7, s8
	eor	fp, fp, r5
	vmov	r5, s6
	eors	r4, r4, r5
	str	r4, [ip, #52]
	vmov	r4, s9
	str	fp, [ip, #56]
	vmov	fp, s7
	eor	r5, r4, r1
	eors	r5, r5, r7
	str	r5, [ip, #4]
	ldr	r5, [ip, #132]
	eors	r4, r4, r3
	eors	r5, r5, r7
	vmov	r7, s0
	eor	r9, r5, r9
	str	r5, [ip, #132]
	eor	r9, r9, r3
	vmov	r3, s4
	eor	r9, r9, r6
	eor	r9, r9, r3
	ldr	r3, [ip, #176]
	str	r9, [ip, #60]
	eors	r3, r3, r7
	eor	fp, fp, r3
	eor	r5, r5, fp
	eor	r10, r10, r5
	vmov	r9, s10
	eor	r6, fp, r6
	eor	r9, r3, r9
	vmov	fp, s2
	eor	r8, r8, r5
	eor	lr, lr, r6
	eor	r4, r4, r9
	str	r3, [ip, #176]
	eors	r6, r6, r7
	eor	r4, r4, fp
	str	r4, [ip, #8]
	eors	r3, r3, r0
	eors	r3, r3, r1
	eor	r0, r0, r9
	str	r6, [ip, #48]
	ldr	r1, [ip, #32]
	vmov	r4, s1
	eor	r10, r10, r4
	eor	r10, r10, r2
	eor	lr, lr, r1
	ldr	r1, [ip, #12]
	vmov	r2, s5
	eors	r3, r3, r1
	str	r3, [ip, #12]
	eor	r10, r10, r2
	str	lr, [ip, #32]
	str	r10, [ip, #36]
	ldr	r2, [ip, #44]
	ldr	r1, [ip, #0]
	eor	r8, r8, r2
	eors	r0, r0, r1
	str	r0, [ip, #0]
	ldr	r0, [ip, #16]
	str	r8, [ip, #44]
	eor	r9, r9, r0
	str	r9, [ip, #16]
	add	ip, ip, #192
	ldr	r3, [ip, #40]
	ldr	r9, [ip, #48]
	vmov	s0, r3
	vmov	s1, r9
	ldr	r9, [ip, #52]
	ldr	r6, [ip, #56]
	ldr	r7, [ip, #184]
	ldr	r8, [ip, #188]
	eors	r7, r7, r6
	vmov	s2, r9
	ldr	r9, [ip, #60]
	ldr	r6, [ip, #0]
	eor	r8, r8, r9
	vmov	s3, r6
	ldr	r6, [ip, #4]
	ldr	r4, [ip, #172]
	ldr	r3, [ip, #44]
	vmov	s5, r6
	eors	r4, r4, r3
	ldr	r3, [ip, #8]
	eor	r9, r4, r7
	vmov	s4, r3
	ldr	r0, [ip, #156]
	ldr	r1, [ip, #160]
	ldr	r2, [ip, #164]
	ldr	r10, [ip, #32]
	ldr	lr, [ip, #36]
	eor	r1, r1, r10
	eor	r2, r2, lr
	ldr	r5, [ip, #28]
	ldr	fp, [ip, #140]
	eors	r0, r0, r5
	ldr	r3, [ip, #12]
	ldr	r6, [ip, #16]
	ldr	r5, [ip, #20]
	eor	fp, fp, r3
	vmov	s6, r5
	eor	r3, r4, r0
	vmov	s7, r3
	eor	r3, fp, r4
	str	r4, [ip, #172]
	eors	r4, r4, r2
	eor	r4, r4, r8
	eor	lr, r0, r3
	vmov	s11, lr
	str	r7, [ip, #184]
	str	r0, [ip, #156]
	str	fp, [ip, #140]
	vmov	s8, fp
	ldr	r5, [ip, #24]
	str	r8, [ip, #188]
	str	r1, [ip, #160]
	str	r2, [ip, #164]
	eors	r4, r4, r1
	vmov	fp, s2
	ldr	r10, [ip, #180]
	vmov	s10, r1
	eor	r10, r10, fp
	eor	fp, r10, r8
	vmov	s9, r8
	ldr	r8, [ip, #152]
	str	r10, [ip, #180]
	eor	r8, r8, r5
	str	r8, [ip, #152]
	eor	r1, r2, r8
	vmov	s12, r2
	ldr	lr, [ip, #168]
	vmov	r2, s0
	eor	lr, lr, r2
	ldr	r2, [ip, #144]
	str	lr, [ip, #168]
	eors	r2, r2, r6
	eors	r0, r0, r2
	eors	r1, r1, r0
	eor	r1, r1, r9
	eors	r1, r1, r5
	str	r1, [ip, #24]
	str	r2, [ip, #144]
	ldr	r1, [ip, #148]
	vmov	r5, s6
	eors	r1, r1, r5
	vmov	s13, r9
	eor	r9, r8, r1
	eor	r5, lr, r9
	vmov	s14, r8
	str	r1, [ip, #148]
	ldr	r8, [ip, #176]
	vmov	r6, s1
	eor	r8, r8, r6
	str	r8, [ip, #176]
	eor	r10, r10, r5
	eors	r4, r4, r5
	ldr	r5, [ip, #28]
	eors	r4, r4, r5
	str	r4, [ip, #28]
	eor	r4, r7, r1
	eors	r4, r4, r3
	vmov	s15, r4
	ldr	r5, [ip, #132]
	vmov	r4, s5
	eors	r5, r5, r4
	eor	r4, r8, r2
	eor	r4, r4, fp
	eors	r4, r4, r3
	eors	r4, r4, r6
	str	r4, [ip, #48]
	str	r5, [ip, #132]
	eor	r4, r0, r10
	vmov	r6, s6
	eors	r4, r4, r6
	str	r4, [ip, #20]
	vmov	r4, s8
	eor	r6, r4, r8
	eor	r4, r4, lr
	eor	lr, lr, r8
	vmov	s1, r4
	ldr	r4, [ip, #16]
	vmov	r8, s7
	eor	r1, r1, lr
	eor	r8, r8, r1
	eor	r8, r8, r4
	str	r8, [ip, #16]
	vmov	r4, s12
	eor	r8, r4, fp
	vmov	r4, s11
	eor	fp, r5, fp
	eor	fp, fp, r0
	eor	fp, fp, r1
	ldr	r1, [ip, #44]
	eor	r4, r4, r8
	eor	fp, fp, r1
	str	fp, [ip, #44]
	eor	r1, r5, r7
	vmov	fp, s10
	eors	r4, r4, r1
	eor	r7, fp, r7
	eors	r7, r7, r0
	eor	r7, r7, r9
	ldr	r0, [ip, #60]
	eor	r1, fp, r1
	eors	r4, r4, r0
	str	r4, [ip, #60]
	eor	r0, lr, r3
	eors	r0, r0, r1
	vmov	r4, s3
	eors	r0, r0, r4
	str	r0, [ip, #0]
	ldr	r0, [ip, #128]
	ldr	r9, [ip, #32]
	eors	r0, r0, r4
	eor	r8, r0, r8
	eor	r7, r7, r8
	eors	r7, r7, r6
	eor	r7, r7, r9
	str	r7, [ip, #32]
	vmov	r4, s13
	eor	r10, r0, r10
	str	r0, [ip, #128]
	eor	r10, r10, r4
	vmov	r4, s0
	eor	r10, r10, r4
	eor	r0, r0, fp
	vmov	r4, s14
	str	r10, [ip, #40]
	eors	r0, r0, r4
	ldr	r7, [ip, #136]
	vmov	r9, s4
	eor	r7, r7, r9
	eors	r2, r2, r7
	eors	r2, r2, r4
	eor	lr, r7, lr
	vmov	r4, s1
	eors	r2, r2, r1
	eors	r4, r4, r7
	eors	r4, r4, r5
	eors	r2, r2, r6
	vmov	r5, s9
	eor	r3, r3, lr
	eor	r3, r3, r8
	eor	r5, r5, lr
	ldr	r6, [ip, #36]
	eor	r3, r3, r9
	str	r3, [ip, #8]
	eors	r2, r2, r6
	str	r2, [ip, #36]
	vmov	r2, s15
	str	r7, [ip, #136]
	vmov	r3, s2
	eors	r2, r2, r5
	eors	r2, r2, r3
	str	r2, [ip, #52]
	vmov	r2, s12
	eors	r2, r2, r5
	eors	r2, r2, r1
	eor	r4, r4, r8
	vmov	r1, s5
	eors	r4, r4, r1
	ldr	r1, [ip, #12]
	eors	r0, r0, r5
	eors	r2, r2, r1
	ldr	r1, [ip, #56]
	str	r4, [ip, #4]
	eors	r0, r0, r1
	str	r0, [ip, #56]
	str	r2, [ip, #12]
	add	ip, ip, #64
	ldr	r0, [ip, #36]
	ldr	r8, [ip, #136]
	ldr	r4, [ip, #52]
	ldr	r5, [ip, #56]
	ldr	r6, [ip, #60]
	ldr	r7, [ip, #188]
	ldr	fp, [ip, #148]
	ldr	lr, [ip, #152]
	ldr	r9, [ip, #156]
	eors	r6, r6, r7
	vmov	s0, lr
	ldr	lr, [ip, #160]
	vmov	s1, r0
	ldr	r0, [ip, #168]
	vmov	s3, lr
	vmov	s2, r0
	ldr	r10, [ip, #184]
	ldr	lr, [ip, #16]
	vmov	s4, r4
	vmov	s5, lr
	ldr	lr, [ip, #20]
	vmov	s6, r8
	eor	lr, lr, fp
	vmov	s7, fp
	ldr	fp, [ip, #132]
	eor	r10, r10, r5
	ldr	r4, [ip, #12]
	vmov	s13, fp
	ldr	r2, [ip, #44]
	ldr	r3, [ip, #48]
	ldr	r1, [ip, #176]
	ldr	r0, [ip, #172]
	eors	r3, r3, r1
	eors	r0, r0, r2
	ldr	r2, [ip, #28]
	ldr	r8, [ip, #32]
	eor	r9, r9, r2
	eors	r1, r1, r6
	eor	r7, r7, r9
	vmov	s8, r7
	str	r0, [ip, #172]
	str	lr, [ip, #148]
	str	r3, [ip, #176]
	str	r6, [ip, #188]
	vmov	s12, r6
	eors	r1, r1, r0
	str	r10, [ip, #184]
	eor	r5, r4, r10
	vmov	r7, s6
	eor	r4, r7, r0
	vmov	s9, r4
	eor	r4, r3, r10
	vmov	s10, r4
	ldr	r4, [ip, #44]
	str	r9, [ip, #156]
	eor	r4, r4, lr
	vmov	s11, r4
	eor	r10, r0, r10
	ldr	r4, [ip, #180]
	vmov	r7, s4
	eors	r4, r4, r7
	str	r4, [ip, #180]
	vmov	r7, s5
	ldr	r6, [ip, #144]
	ldr	fp, [ip, #164]
	eors	r6, r6, r7
	eors	r1, r1, r6
	vmov	s5, r1
	vmov	r1, s3
	eor	r8, r8, r1
	str	r6, [ip, #144]
	eors	r7, r7, r0
	vmov	s15, r0
	vmov	s14, r8
	str	r8, [ip, #160]
	vmov	r8, s1
	eor	fp, fp, r8
	eor	r5, r5, fp
	vmov	s1, r5
	eor	r8, r8, r6
	eor	r6, r6, r9
	eors	r1, r1, r6
	vmov	s3, r1
	str	fp, [ip, #164]
	ldr	r5, [ip, #40]
	vmov	r1, s2
	eors	r5, r5, r1
	vmov	r0, s7
	eors	r3, r3, r5
	eors	r1, r1, r4
	eors	r7, r7, r3
	eor	r7, r7, r9
	eor	r7, r7, lr
	str	r7, [ip, #16]
	vmov	r7, s0
	eor	r9, r7, fp
	eor	r9, r9, r10
	eor	r9, r9, r6
	vmov	s2, r1
	ldr	r1, [ip, #24]
	str	r9, [ip, #24]
	eors	r1, r1, r7
	eors	r0, r0, r5
	eors	r6, r6, r4
	eors	r0, r0, r1
	eors	r0, r0, r6
	str	r0, [ip, #20]
	ldr	r0, [ip, #56]
	vmov	s0, r6
	str	r5, [ip, #168]
	str	r1, [ip, #152]
	vmov	r7, s15
	eors	r2, r2, r5
	eors	r2, r2, r7
	vmov	r9, s13
	eor	r5, r9, r5
	vmov	r6, s12
	eor	r8, r8, r1
	eors	r0, r0, r1
	vmov	r7, s14
	eor	r2, r2, fp
	eors	r2, r2, r7
	eors	r0, r0, r7
	ldr	r7, [ip, #8]
	vmov	r9, s6
	eor	r7, r7, r9
	eors	r5, r5, r6
	eor	r8, r8, r7
	vmov	r9, s10
	eor	r8, r8, r9
	eor	r1, r1, lr
	vmov	s6, r8
	eor	r8, r6, r1
	eor	r2, r2, r8
	eors	r6, r6, r3
	str	r2, [ip, #28]
	vmov	r2, s9
	eors	r5, r5, r7
	str	r7, [ip, #136]
	vmov	s9, r5
	eors	r2, r2, r6
	eors	r7, r7, r6
	vmov	s7, r6
	ldr	r6, [ip, #12]
	ldr	r5, [ip, #140]
	eors	r6, r6, r5
	eors	r4, r4, r6
	vmov	r5, s5
	eors	r5, r5, r4
	eor	fp, fp, r4
	ldr	r4, [ip, #0]
	str	r5, [ip, #48]
	vmov	r5, s4
	eors	r3, r3, r4
	eors	r5, r5, r6
	eor	r5, r5, lr
	eor	r5, r5, r10
	eors	r5, r5, r7
	str	r5, [ip, #52]
	ldr	r5, [ip, #128]
	str	r6, [ip, #140]
	eors	r4, r4, r5
	eors	r0, r0, r4
	eors	r0, r0, r7
	str	r0, [ip, #56]
	vmov	r0, s2
	eors	r0, r0, r4
	str	r4, [ip, #128]
	eor	r0, r0, r10
	eors	r0, r0, r1
	eor	r4, r4, fp
	str	r0, [ip, #40]
	vmov	r0, s3
	eors	r2, r2, r4
	str	r2, [ip, #8]
	eors	r0, r0, r4
	eor	r0, r0, r8
	eor	r0, r0, r9
	str	r0, [ip, #32]
	vmov	r0, s9
	eor	r3, r3, r10
	ldr	r1, [ip, #4]
	eors	r0, r0, r4
	str	r0, [ip, #4]
	vmov	r0, s13
	eors	r0, r0, r1
	vmov	r1, s14
	eors	r1, r1, r0
	vmov	r2, s1
	eors	r6, r6, r1
	eors	r2, r2, r1
	eors	r2, r2, r7
	str	r2, [ip, #12]
	vmov	r1, s8
	vmov	r2, s11
	eors	r1, r1, r0
	eor	r1, r1, r10
	eor	r1, r1, fp
	eors	r3, r3, r6
	str	r0, [ip, #132]
	eors	r2, r2, r0
	vmov	r0, s7
	eors	r2, r2, r0
	vmov	r0, s0
	eors	r2, r2, r0
	vmov	r0, s6
	eors	r0, r0, r6
	str	r1, [ip, #60]
	str	r2, [ip, #44]
	str	r0, [ip, #36]
	str	r3, [ip, #0]
	add	ip, ip, #192
	ldr	r3, [ip, #60]
	ldr	r9, [ip, #16]
	ldr	r10, [ip, #20]
	vmov	s1, r9
	vmov	s0, r3
	ldr	r4, [ip, #176]
	ldr	r3, [ip, #180]
	ldr	r9, [ip, #184]
	ldr	r0, [ip, #48]
	ldr	r2, [ip, #56]
	eors	r0, r0, r4
	eor	r9, r9, r2
	ldr	r1, [ip, #152]
	ldr	r6, [ip, #44]
	vmov	s2, r1
	ldr	fp, [ip, #172]
	ldr	r1, [ip, #156]
	eor	r6, fp, r6
	vmov	s3, r1
	ldr	r1, [ip, #160]
	ldr	r8, [ip, #164]
	ldr	r7, [ip, #168]
	ldr	r5, [ip, #40]
	ldr	lr, [ip, #32]
	vmov	s4, r4
	eor	lr, lr, r1
	eors	r5, r5, r7
	vmov	s6, r1
	eor	r1, r3, r5
	vmov	s7, r1
	eor	r4, r8, r0
	str	r5, [ip, #168]
	str	r0, [ip, #176]
	vmov	s5, r0
	str	r9, [ip, #184]
	ldr	r2, [ip, #136]
	ldr	r0, [ip, #140]
	str	r6, [ip, #172]
	str	lr, [ip, #160]
	vmov	s8, lr
	ldr	lr, [ip, #52]
	eor	r1, r10, r5
	eor	lr, lr, r3
	eor	r3, r2, lr
	eor	r7, r7, lr
	vmov	s11, r3
	eor	r7, r7, r9
	vmov	s9, lr
	str	lr, [ip, #180]
	vmov	r2, s1
	ldr	lr, [ip, #144]
	vmov	r3, s4
	eor	lr, lr, r2
	eor	fp, fp, lr
	vmov	s10, fp
	str	lr, [ip, #144]
	vmov	r2, s0
	ldr	fp, [ip, #188]
	vmov	s13, r9
	eor	fp, r2, fp
	eor	r3, r3, fp
	eor	r3, r3, lr
	vmov	s4, r3
	eor	r3, r0, r9
	vmov	s12, r3
	ldr	r0, [ip, #36]
	eor	lr, r9, lr
	eor	r0, r0, r8
	vmov	r3, s2
	eor	r9, r3, r6
	eor	r9, r9, r0
	ldr	r8, [ip, #24]
	eor	r9, r9, lr
	eor	r3, r3, r8
	eors	r2, r2, r0
	eors	r1, r1, r3
	vmov	s2, r2
	str	fp, [ip, #188]
	str	r0, [ip, #164]
	eor	r8, fp, r0
	ldr	r0, [ip, #148]
	str	r3, [ip, #152]
	eor	r10, r10, r0
	str	r9, [ip, #24]
	vmov	r0, s5
	eor	r9, r5, r0
	eor	r5, r5, r8
	vmov	s14, r5
	ldr	r5, [ip, #4]
	eors	r4, r4, r3
	vmov	s15, r5
	eor	fp, fp, r10
	str	r10, [ip, #148]
	eor	r7, r7, r10
	vmov	s0, r1
	vmov	r0, s8
	eor	r1, r0, r9
	eor	r9, r6, r9
	ldr	r2, [ip, #0]
	ldr	r5, [ip, #128]
	vmov	r0, s11
	eors	r5, r5, r2
	eors	r3, r3, r5
	eors	r0, r0, r5
	str	r5, [ip, #128]
	vmov	r5, s6
	eor	r0, r0, r8
	eors	r7, r7, r3
	str	r7, [ip, #40]
	eors	r5, r5, r3
	eor	r0, r0, r9
	ldr	r7, [ip, #8]
	str	r0, [ip, #8]
	ldr	r0, [ip, #136]
	vmov	s6, fp
	eors	r7, r7, r0
	vmov	r0, s7
	eors	r0, r0, r7
	vmov	s7, r9
	eor	r0, r0, fp
	str	r7, [ip, #136]
	eors	r4, r4, r7
	eors	r2, r2, r1
	ldr	fp, [ip, #12]
	ldr	r9, [ip, #140]
	eor	fp, fp, r9
	eor	lr, fp, lr
	eor	r5, r5, lr
	vmov	s11, r5
	str	fp, [ip, #140]
	vmov	r5, s3
	eor	r9, r6, fp
	eors	r6, r6, r5
	eor	r6, r6, r10
	vmov	r10, s8
	eor	r6, r6, r10
	vmov	r10, s14
	eor	r6, r6, r10
	ldr	r10, [ip, #28]
	str	r6, [ip, #28]
	eor	r5, r5, r10
	vmov	r6, s4
	eor	r6, r6, r9
	str	r6, [ip, #48]
	vmov	r6, s13
	eor	r6, r6, r9
	eors	r0, r0, r6
	eors	r2, r2, r6
	str	r0, [ip, #52]
	str	r2, [ip, #0]
	str	r5, [ip, #156]
	ldr	r2, [ip, #132]
	vmov	r0, s15
	eors	r2, r2, r0
	eors	r4, r4, r2
	vmov	r6, s12
	eors	r6, r6, r2
	eor	r6, r6, r8
	eor	r4, r4, lr
	str	r4, [ip, #36]
	vmov	r4, s2
	eors	r6, r6, r1
	vmov	r8, s10
	eors	r4, r4, r2
	str	r2, [ip, #132]
	eor	r8, r8, r2
	ldr	r2, [ip, #56]
	eor	r4, r4, r9
	eors	r2, r2, r7
	eors	r2, r2, r3
	eors	r2, r2, r1
	vmov	r1, s1
	str	r2, [ip, #56]
	str	r6, [ip, #12]
	eors	r1, r1, r5
	vmov	r2, s7
	eors	r1, r1, r2
	str	r1, [ip, #16]
	vmov	r1, s9
	eors	r5, r5, r1
	eors	r0, r0, r1
	eors	r4, r4, r5
	vmov	r2, s0
	eors	r2, r2, r5
	str	r2, [ip, #20]
	vmov	r2, s5
	eor	r0, r0, fp
	str	r4, [ip, #60]
	eors	r2, r2, r5
	vmov	r3, s6
	eors	r3, r3, r2
	eor	r8, r8, r3
	eors	r0, r0, r7
	vmov	r1, s14
	eors	r0, r0, r1
	str	r0, [ip, #4]
	vmov	r0, s11
	eors	r0, r0, r3
	str	r8, [ip, #44]
	str	r0, [ip, #32]
	add	ip, ip, #64
	ldr	r10, [ip, #156]
	ldr	fp, [ip, #16]
	ldr	lr, [ip, #20]
	ldr	r5, [ip, #56]
	vmov	s1, fp
	ldr	r0, [ip, #148]
	ldr	r6, [ip, #152]
	eor	r0, lr, r0
	vmov	s3, r5
	vmov	s2, r6
	ldr	fp, [ip, #176]
	ldr	r2, [ip, #180]
	ldr	r6, [ip, #184]
	ldr	r3, [ip, #48]
	ldr	r4, [ip, #52]
	str	r0, [ip, #148]
	ldr	r8, [ip, #4]
	eors	r4, r4, r2
	eor	r3, fp, r3
	str	r4, [ip, #180]
	vmov	s6, fp
	ldr	r7, [ip, #0]
	vmov	s0, r10
	ldr	r10, [ip, #128]
	ldr	r9, [ip, #132]
	eor	r10, r7, r10
	eor	r9, r8, r9
	eor	r8, r3, r10
	vmov	s4, r2
	eors	r7, r7, r3
	vmov	s7, r0
	ldr	r2, [ip, #172]
	vmov	s9, r7
	vmov	lr, s3
	vmov	s8, r2
	str	r10, [ip, #128]
	str	r3, [ip, #176]
	ldr	r5, [ip, #168]
	eor	r6, lr, r6
	ldr	r1, [ip, #40]
	str	r9, [ip, #132]
	ldr	lr, [ip, #60]
	str	r6, [ip, #184]
	eors	r1, r1, r5
	vmov	s13, r1
	vmov	fp, s2
	str	r1, [ip, #168]
	eors	r5, r5, r4
	eors	r5, r5, r6
	ldr	r7, [ip, #160]
	vmov	s5, r4
	vmov	s10, r6
	vmov	s14, r8
	ldr	r4, [ip, #32]
	eors	r5, r5, r0
	eors	r4, r4, r7
	ldr	r0, [ip, #24]
	str	r4, [ip, #160]
	eor	r0, fp, r0
	eors	r5, r5, r0
	eor	r5, r5, r10
	ldr	r10, [ip, #44]
	str	r5, [ip, #40]
	eor	r10, r10, r2
	str	r0, [ip, #152]
	eor	fp, fp, r10
	vmov	s2, r10
	str	r10, [ip, #172]
	eor	fp, fp, r6
	vmov	r2, s1
	ldr	r5, [ip, #164]
	ldr	r10, [ip, #144]
	ldr	r6, [ip, #36]
	eor	r10, r10, r2
	str	r10, [ip, #144]
	eors	r6, r6, r5
	eor	fp, fp, r6
	str	r6, [ip, #164]
	eors	r2, r2, r3
	vmov	s11, r5
	eor	fp, fp, r10
	str	fp, [ip, #24]
	eor	fp, r1, r0
	eor	r1, r7, r10
	eor	r1, r1, r8
	vmov	s1, r1
	eor	r8, lr, r6
	vmov	r5, s0
	eor	r8, r8, r9
	vmov	s12, fp
	eor	fp, r5, r6
	eor	r9, r3, r9
	ldr	r7, [ip, #12]
	vmov	r1, s10
	ldr	r3, [ip, #140]
	vmov	s10, r4
	eors	r7, r7, r3
	eors	r3, r3, r1
	eors	r3, r3, r4
	eors	r1, r1, r7
	eors	r0, r0, r1
	eor	r3, r3, r9
	vmov	s0, r0
	vmov	r4, s9
	eors	r4, r4, r1
	vmov	s9, r4
	eor	r9, r10, r9
	vmov	r4, s8
	eor	r4, r4, r9
	vmov	s8, r9
	ldr	r9, [ip, #188]
	str	r7, [ip, #140]
	eor	r9, r9, lr
	vmov	lr, s7
	eor	lr, r9, lr
	str	r9, [ip, #188]
	vmov	s7, r1
	vmov	r1, s6
	vmov	s15, lr
	eor	fp, fp, lr
	vmov	s6, r4
	vmov	r0, s2
	eor	r1, r1, r9
	eor	r9, r9, r6
	ldr	r6, [ip, #28]
	eor	r1, r1, r10
	eors	r6, r6, r5
	vmov	lr, s4
	vmov	r10, s13
	vmov	r5, s5
	str	r6, [ip, #156]
	eors	r2, r2, r6
	eors	r6, r6, r5
	eor	r4, r10, r0
	eors	r0, r0, r7
	eor	r10, r10, r9
	eors	r2, r2, r4
	eor	r3, r3, r10
	str	r3, [ip, #12]
	str	r2, [ip, #16]
	eor	lr, lr, r4
	vmov	s2, lr
	ldr	lr, [ip, #4]
	eors	r1, r1, r0
	eor	lr, lr, r7
	eor	r8, r8, r6
	eor	r8, r8, r0
	str	r1, [ip, #48]
	vmov	r2, s9
	vmov	r7, s6
	vmov	r0, s10
	ldr	r3, [ip, #20]
	eor	r1, r4, r0
	eor	lr, lr, r5
	str	r8, [ip, #60]
	eor	fp, fp, r1
	eors	r2, r2, r1
	str	fp, [ip, #28]
	str	r2, [ip, #0]
	vmov	r1, s15
	eor	r2, r1, r6
	eors	r7, r7, r2
	str	r7, [ip, #44]
	ldr	r7, [ip, #8]
	eors	r3, r3, r6
	vmov	r6, s12
	eors	r3, r3, r6
	str	r3, [ip, #20]
	vmov	r3, s1
	eors	r3, r3, r2
	vmov	r2, s0
	eors	r3, r3, r2
	str	r3, [ip, #32]
	ldr	r3, [ip, #136]
	eors	r5, r5, r3
	eors	r3, r3, r7
	str	r3, [ip, #136]
	eor	lr, lr, r3
	eors	r5, r5, r4
	eor	lr, lr, r10
	vmov	r4, s14
	eors	r5, r5, r4
	str	lr, [ip, #4]
	eor	r5, r5, r9
	str	r5, [ip, #8]
	vmov	r5, s2
	eors	r5, r5, r3
	eors	r5, r5, r1
	vmov	r1, s7
	eors	r5, r5, r1
	vmov	r1, s11
	eors	r1, r1, r3
	str	r5, [ip, #52]
	vmov	r5, s8
	eors	r1, r1, r5
	eors	r1, r1, r2
	str	r1, [ip, #36]
	vmov	r1, s3
	eors	r1, r1, r3
	eors	r1, r1, r0
	eors	r1, r1, r4
	eors	r1, r1, r6
	str	r1, [ip, #56]
	add	ip, ip, #192
	ldr	r6, [ip, #48]
	ldr	r8, [ip, #28]
	ldr	r9, [ip, #32]
	ldr	r10, [ip, #36]
	ldr	fp, [ip, #40]
	ldr	lr, [ip, #44]
	ldr	r0, [ip, #168]
	ldr	r1, [ip, #172]
	vmov	s1, r8
	eor	r1, r1, lr
	ldr	r5, [ip, #60]
	vmov	s0, r10
	vmov	s4, r6
	vmov	s2, r5
	ldr	lr, [ip, #160]
	eor	r0, r0, fp
	eor	lr, lr, r9
	ldr	r3, [ip, #180]
	ldr	r4, [ip, #184]
	ldr	r10, [ip, #52]
	ldr	r8, [ip, #56]
	eor	r3, r3, r10
	eor	r4, r4, r8
	vmov	r10, s4
	ldr	r7, [ip, #24]
	ldr	r2, [ip, #152]
	str	r1, [ip, #172]
	eors	r2, r2, r7
	vmov	s3, r1
	ldr	r7, [ip, #176]
	ldr	r1, [ip, #148]
	ldr	r6, [ip, #20]
	eor	r7, r7, r10
	eors	r1, r1, r6
	ldr	r5, [ip, #140]
	ldr	r8, [ip, #12]
	ldr	r9, [ip, #16]
	eor	r5, r5, r8
	str	r4, [ip, #184]
	str	lr, [ip, #160]
	str	r1, [ip, #148]
	str	r2, [ip, #152]
	eor	r8, r5, r1
	str	r5, [ip, #140]
	eor	fp, r3, r0
	eor	r8, r8, fp
	vmov	s5, r8
	vmov	s11, r1
	str	r3, [ip, #180]
	str	r0, [ip, #168]
	str	r7, [ip, #176]
	eors	r5, r5, r7
	vmov	r8, s3
	eor	r7, r8, r7
	vmov	s6, r7
	eor	r7, lr, r0
	eors	r7, r7, r5
	vmov	s7, r7
	eor	r7, r2, lr
	vmov	s8, r7
	vmov	s9, lr
	ldr	lr, [ip, #8]
	ldr	r7, [ip, #4]
	vmov	s10, lr
	ldr	lr, [ip, #144]
	vmov	r1, s2
	eor	lr, lr, r9
	ldr	r9, [ip, #188]
	str	lr, [ip, #144]
	eor	r9, r9, r1
	eor	r1, r9, r0
	vmov	s12, r1
	str	r9, [ip, #188]
	eor	r1, lr, r9
	eor	r9, r9, fp
	eor	fp, r2, fp
	eor	fp, fp, r6
	eor	r6, r8, r4
	eors	r1, r1, r6
	str	fp, [ip, #20]
	eors	r1, r1, r5
	eor	r1, r1, r10
	str	r1, [ip, #48]
	vmov	s4, r4
	ldr	r1, [ip, #132]
	ldr	fp, [ip, #156]
	eors	r1, r1, r7
	vmov	r4, s1
	eor	fp, fp, r4
	vmov	r7, s11
	eor	r4, r3, r7
	eor	r3, r3, fp
	eor	r7, r7, fp
	str	fp, [ip, #156]
	eor	fp, r2, fp
	eor	fp, fp, r0
	eor	r2, lr, r2
	vmov	r0, s6
	vmov	s11, r4
	eor	r10, r8, r9
	str	r1, [ip, #132]
	eors	r3, r3, r6
	eor	lr, lr, r7
	vmov	s13, r7
	eor	fp, fp, r0
	ldr	r4, [ip, #16]
	vmov	r7, s9
	eor	fp, fp, r4
	str	fp, [ip, #16]
	eor	fp, r1, r5
	eor	r4, r9, lr
	eors	r1, r1, r7
	eors	r1, r1, r4
	eors	r5, r5, r4
	eors	r1, r1, r0
	ldr	r0, [ip, #44]
	vmov	s3, r5
	eors	r1, r1, r0
	str	r1, [ip, #44]
	ldr	r0, [ip, #164]
	vmov	r1, s0
	eors	r0, r0, r1
	eor	fp, r0, fp
	str	r0, [ip, #164]
	eor	r10, r10, fp
	eor	r8, r8, r0
	vmov	r4, s8
	eor	r8, r8, r4
	eor	r8, r8, lr
	vmov	lr, s10
	eor	r10, r10, lr
	str	r10, [ip, #8]
	ldr	r10, [ip, #136]
	eor	r2, r2, fp
	eor	r10, r10, lr
	vmov	lr, s12
	eor	r9, r10, r9
	eor	r8, r8, lr
	vmov	r5, s1
	eor	r8, r8, r5
	str	r8, [ip, #28]
	eor	r3, r3, fp
	vmov	r5, s2
	eors	r3, r3, r5
	str	r3, [ip, #60]
	eor	r3, r0, r9
	eors	r0, r0, r6
	eor	r6, r10, r6
	eors	r2, r2, r6
	eors	r2, r2, r1
	vmov	r8, s7
	vmov	r5, s5
	str	r2, [ip, #36]
	ldr	r2, [ip, #4]
	str	r10, [ip, #136]
	eors	r3, r3, r2
	str	r3, [ip, #4]
	eors	r5, r5, r6
	ldr	r1, [ip, #52]
	eor	r8, r8, r6
	eors	r5, r5, r1
	vmov	r1, s13
	str	r5, [ip, #52]
	eors	r1, r1, r0
	ldr	r2, [ip, #24]
	vmov	r3, s11
	eors	r1, r1, r2
	str	r1, [ip, #24]
	ldr	r1, [ip, #0]
	ldr	r2, [ip, #128]
	eor	r8, r8, r1
	eors	r2, r2, r1
	eors	r4, r4, r2
	eors	r3, r3, r4
	eors	r3, r3, r0
	ldr	r0, [ip, #40]
	str	r8, [ip, #0]
	eors	r3, r3, r0
	vmov	r1, s4
	str	r2, [ip, #128]
	eors	r2, r2, r1
	eors	r2, r2, r7
	eor	r2, r2, r10
	eor	r2, r2, fp
	eors	r1, r1, r4
	eor	r2, r2, lr
	ldr	r0, [ip, #12]
	str	r3, [ip, #40]
	eors	r2, r2, r0
	vmov	r0, s3
	str	r2, [ip, #12]
	eor	r9, r9, r1
	eors	r0, r0, r1
	ldr	r1, [ip, #32]
	eors	r0, r0, r1
	str	r0, [ip, #32]
	ldr	r0, [ip, #56]
	eor	r9, r9, r0
	str	r9, [ip, #56]
	add	ip, ip, #64
	ldr	r0, [ip, #0]
	ldr	r1, [ip, #4]
	ldr	r2, [ip, #8]
	ldr	r3, [ip, #12]
	ldr	r4, [ip, #16]
	ldr	r5, [ip, #20]
	ldr	r6, [ip, #24]
	ldr	r7, [ip, #28]
	ldr	r8, [ip, #32]
	ldr	r9, [ip, #36]
	ldr	r10, [ip, #40]
	ldr	fp, [ip, #44]
	ldr	lr, [ip, #48]
	vmov	s0, r2
	vmov	s1, r5
	vmov	s2, r9
	vmov	s3, r0
	vmov	s5, r4
	ldr	r0, [ip, #172]
	vmov	s4, r1
	eor	r0, r0, fp
	ldr	r1, [ip, #176]
	ldr	r4, [ip, #180]
	eor	r1, r1, lr
	ldr	r2, [ip, #52]
	ldr	r5, [ip, #56]
	ldr	r9, [ip, #60]
	eors	r4, r4, r2
	vmov	s6, r7
	ldr	r7, [ip, #184]
	vmov	s7, r6
	eors	r7, r7, r5
	ldr	r6, [ip, #188]
	ldr	fp, [ip, #168]
	eor	r6, r6, r9
	eor	fp, fp, r10
	ldr	r5, [ip, #160]
	eor	r10, fp, r6
	eor	r5, r5, r8
	vmov	s9, r10
	str	r0, [ip, #172]
	str	r7, [ip, #184]
	vmov	s8, r7
	ldr	r7, [ip, #140]
	ldr	lr, [ip, #152]
	eors	r7, r7, r3
	vmov	r8, s7
	eor	lr, lr, r8
	eor	r8, r0, fp
	eor	r8, r8, r1
	str	r1, [ip, #176]
	str	r4, [ip, #180]
	str	r6, [ip, #188]
	ldr	r2, [ip, #128]
	str	r7, [ip, #140]
	str	fp, [ip, #168]
	str	r5, [ip, #160]
	str	lr, [ip, #152]
	eor	r8, r8, lr
	ldr	r3, [ip, #156]
	vmov	r10, s6
	eor	r3, r3, r10
	str	r3, [ip, #156]
	eor	r8, r8, r3
	vmov	r10, s5
	eor	r8, r8, r10
	str	r8, [ip, #16]
	ldr	r8, [ip, #144]
	vmov	r9, s4
	eor	r8, r8, r10
	ldr	r10, [ip, #132]
	str	r8, [ip, #144]
	eor	r10, r10, r9
	vmov	r9, s3
	eor	r2, r2, r9
	str	r2, [ip, #128]
	eor	r9, r1, r10
	str	r10, [ip, #132]
	vmov	s5, r10
	eor	r10, fp, r5
	eors	r1, r1, r7
	eor	r10, r10, r1
	vmov	s10, r10
	eor	fp, r4, fp
	eors	r2, r2, r5
	vmov	s11, r5
	ldr	r10, [ip, #164]
	vmov	r5, s2
	eor	r10, r10, r5
	str	r10, [ip, #164]
	vmov	s12, r10
	ldr	r5, [ip, #148]
	vmov	r10, s1
	eor	r5, r5, r10
	eors	r7, r7, r5
	eor	r7, r7, fp
	vmov	s13, r7
	eor	r7, r6, fp
	eor	fp, lr, fp
	eor	fp, fp, r10
	eor	r6, r6, r8
	str	fp, [ip, #20]
	str	r5, [ip, #148]
	eor	r9, r9, r7
	ldr	r10, [ip, #136]
	vmov	fp, s0
	eor	r10, r10, fp
	eors	r6, r6, r1
	vmov	fp, s8
	str	r10, [ip, #136]
	vmov	s1, r10
	eor	r10, fp, r2
	vmov	s8, r10
	eor	fp, r0, fp
	ldr	r10, [ip, #48]
	eor	r6, r6, fp
	eor	r6, r6, r10
	str	r6, [ip, #48]
	eor	r6, r4, r5
	eors	r4, r4, r3
	eor	r6, r6, lr
	eors	r5, r5, r3
	vmov	r3, s11
	eors	r6, r6, r2
	eor	r2, r8, lr
	eor	r8, r8, r5
	eor	r3, r3, r8
	eors	r3, r3, r0
	vmov	s11, r5
	eor	r4, r4, fp
	eor	r8, r1, r8
	vmov	r10, s12
	eor	r1, r10, r1
	vmov	r5, s5
	eors	r5, r5, r1
	eors	r0, r0, r7
	eor	r9, r9, r3
	ldr	r1, [ip, #60]
	eors	r4, r4, r5
	eors	r4, r4, r1
	ldr	r1, [ip, #44]
	str	r4, [ip, #60]
	eor	r9, r9, r1
	str	r9, [ip, #44]
	vmov	r1, s1
	eors	r2, r2, r5
	eors	r0, r0, r5
	vmov	r4, s0
	eors	r0, r0, r4
	str	r0, [ip, #8]
	eors	r5, r5, r1
	vmov	r0, s8
	eors	r5, r5, r0
	vmov	r4, s9
	eors	r0, r0, r7
	eor	r0, lr, r0
	eor	r8, r8, r0
	eor	lr, r10, lr
	eor	lr, lr, r3
	eors	r5, r5, r4
	ldr	r9, [ip, #12]
	eor	lr, lr, r4
	eor	r5, r5, r9
	str	r5, [ip, #12]
	vmov	r3, s6
	eor	lr, lr, r3
	ldr	r5, [ip, #32]
	ldr	r3, [ip, #56]
	eor	r8, r8, r5
	eors	r0, r0, r1
	eors	r0, r0, r3
	str	r0, [ip, #56]
	eor	r0, r1, fp
	eor	r1, r10, r1
	eor	r10, r10, fp
	vmov	r3, s11
	str	r8, [ip, #32]
	str	lr, [ip, #28]
	eors	r1, r1, r7
	eor	r3, r3, r10
	vmov	r4, s7
	eors	r3, r3, r4
	str	r3, [ip, #24]
	vmov	r3, s13
	vmov	r4, s10
	eor	r6, r6, r10
	eors	r3, r3, r0
	eors	r2, r2, r0
	eors	r4, r4, r0
	vmov	r0, s4
	eors	r1, r1, r0
	ldr	r0, [ip, #52]
	str	r1, [ip, #4]
	eors	r3, r3, r0
	vmov	r0, s2
	eors	r2, r2, r0
	ldr	r0, [ip, #40]
	str	r3, [ip, #52]
	eors	r6, r6, r0
	vmov	r0, s3
	eors	r4, r4, r0
	str	r2, [ip, #36]
	str	r6, [ip, #40]
	str	r4, [ip, #0]
	add	ip, ip, #192
	ldr	r7, [ip, #12]
	ldr	r8, [ip, #16]
	ldr	r9, [ip, #20]
	ldr	r10, [ip, #24]
	ldr	fp, [ip, #28]
	ldr	lr, [ip, #32]
	vmov	s1, fp
	vmov	s0, r7
	ldr	r2, [ip, #52]
	vmov	s2, r10
	vmov	s3, r2
	ldr	fp, [ip, #44]
	ldr	r10, [ip, #48]
	ldr	r1, [ip, #176]
	ldr	r2, [ip, #56]
	eor	r1, r1, r10
	vmov	s4, r2
	vmov	s5, lr
	ldr	lr, [ip, #144]
	ldr	r0, [ip, #148]
	eor	lr, lr, r8
	vmov	s6, fp
	eor	r0, r0, r9
	ldr	r5, [ip, #164]
	ldr	r6, [ip, #168]
	ldr	r7, [ip, #36]
	ldr	r3, [ip, #40]
	eors	r5, r5, r7
	eors	r6, r6, r3
	ldr	r4, [ip, #188]
	ldr	r2, [ip, #60]
	ldr	r10, [ip, #136]
	eors	r4, r4, r2
	ldr	r8, [ip, #8]
	eor	r3, r4, r5
	eor	r10, r10, r8
	ldr	fp, [ip, #160]
	str	r1, [ip, #176]
	str	lr, [ip, #144]
	str	r5, [ip, #164]
	vmov	s7, r5
	ldr	r7, [ip, #132]
	ldr	r2, [ip, #4]
	str	r4, [ip, #188]
	eors	r7, r7, r2
	str	r0, [ip, #148]
	str	r6, [ip, #168]
	eor	r9, r6, r3
	ldr	r8, [ip, #172]
	vmov	r5, s6
	eor	r8, r8, r5
	vmov	r5, s5
	eor	fp, fp, r5
	ldr	r5, [ip, #0]
	str	r10, [ip, #136]
	vmov	s8, r5
	eor	r5, r6, r10
	vmov	s9, r10
	eor	r10, r0, r5
	vmov	s10, r5
	vmov	s11, r10
	str	r8, [ip, #172]
	str	fp, [ip, #160]
	vmov	r5, s3
	ldr	r2, [ip, #180]
	str	r7, [ip, #132]
	eors	r2, r2, r5
	str	r2, [ip, #180]
	vmov	r10, s2
	ldr	r5, [ip, #152]
	vmov	s14, r7
	eor	r5, r5, r10
	eor	r10, r4, r7
	eors	r4, r4, r2
	eor	r4, r4, lr
	vmov	s13, r4
	eor	r4, fp, lr
	str	r5, [ip, #152]
	vmov	s12, r5
	eors	r6, r6, r5
	eor	r5, r1, r8
	eor	r10, r10, fp
	eor	r8, r8, r0
	eor	r4, r4, r9
	eor	r4, r4, r8
	vmov	r7, s1
	eors	r4, r4, r7
	str	r4, [ip, #28]
	ldr	r4, [ip, #156]
	vmov	s15, r1
	eors	r4, r4, r7
	eor	r7, r2, r4
	eors	r7, r7, r3
	str	r4, [ip, #156]
	vmov	s1, r7
	vmov	r3, s9
	eor	r7, r3, lr
	eor	r3, r1, r4
	eors	r4, r4, r0
	eors	r4, r4, r5
	eors	r0, r0, r2
	eor	lr, lr, r0
	eor	r3, lr, r3
	ldr	r1, [ip, #16]
	eors	r4, r4, r6
	eors	r4, r4, r1
	str	r4, [ip, #16]
	vmov	r1, s7
	eor	lr, lr, r6
	eors	r0, r0, r1
	vmov	r4, s6
	eor	r10, r10, r3
	eor	r10, r10, r4
	ldr	r4, [ip, #20]
	str	r10, [ip, #44]
	eor	lr, lr, r4
	vmov	r6, s4
	ldr	r4, [ip, #184]
	str	lr, [ip, #20]
	eors	r4, r4, r6
	eors	r1, r1, r4
	eor	r1, r1, r8
	vmov	r8, s2
	eor	r1, r1, r8
	str	r1, [ip, #24]
	str	r4, [ip, #184]
	vmov	r1, s12
	eor	fp, r4, fp
	eor	r1, r1, fp
	eors	r7, r7, r1
	ldr	r8, [ip, #140]
	vmov	r10, s0
	eor	r8, r8, r10
	eor	lr, r8, r5
	str	r8, [ip, #140]
	vmov	r6, s14
	eor	r8, r8, r9
	eor	r9, r6, r9
	eor	r6, r6, lr
	eor	r4, r4, lr
	vmov	lr, s1
	vmov	r10, s11
	vmov	s1, r0
	vmov	r0, s13
	eors	r7, r7, r6
	eor	lr, lr, r6
	eor	r10, r10, r4
	eors	r0, r0, r4
	ldr	r4, [ip, #36]
	eors	r7, r7, r4
	str	r7, [ip, #36]
	ldr	r4, [ip, #60]
	vmov	r7, s15
	eor	lr, lr, r4
	ldr	r4, [ip, #48]
	str	lr, [ip, #60]
	eors	r0, r0, r4
	str	r0, [ip, #48]
	vmov	r0, s3
	eor	r10, r10, r0
	vmov	r0, s10
	eor	r4, fp, r0
	eors	r4, r4, r6
	vmov	r6, s8
	eors	r4, r4, r6
	str	r4, [ip, #0]
	eors	r0, r0, r2
	ldr	r4, [ip, #128]
	eor	r2, r2, r9
	eors	r4, r4, r6
	eors	r1, r1, r4
	vmov	r6, s9
	eors	r6, r6, r4
	eors	r7, r7, r4
	eor	r7, r7, fp
	eor	r8, r8, r1
	str	r10, [ip, #52]
	str	r4, [ip, #128]
	eor	r8, r8, r3
	eor	r7, r7, r9
	eors	r5, r5, r2
	eors	r6, r6, r2
	vmov	r2, s5
	eor	r8, r8, r2
	vmov	r2, s1
	str	r8, [ip, #32]
	eors	r2, r2, r1
	eors	r0, r0, r1
	vmov	r1, s0
	eors	r7, r7, r1
	ldr	r1, [ip, #4]
	str	r7, [ip, #12]
	eors	r6, r6, r1
	vmov	r1, s4
	eors	r0, r0, r1
	str	r0, [ip, #56]
	ldr	r0, [ip, #40]
	str	r6, [ip, #4]
	eors	r2, r2, r0
	ldr	r0, [ip, #8]
	str	r2, [ip, #40]
	eors	r5, r5, r0
	str	r5, [ip, #8]
	add	ip, ip, #64
	ldr	r3, [ip, #28]
	ldr	r9, [ip, #32]
	ldr	r1, [ip, #36]
	ldr	r8, [ip, #40]
	ldr	r4, [ip, #152]
	ldr	r5, [ip, #156]
	ldr	r6, [ip, #160]
	ldr	r2, [ip, #144]
	vmov	s0, r8
	ldr	fp, [ip, #180]
	ldr	lr, [ip, #184]
	ldr	r10, [ip, #188]
	ldr	r0, [ip, #56]
	ldr	r7, [ip, #60]
	eors	r5, r5, r3
	vmov	s5, r1
	eor	r6, r6, r9
	ldr	r1, [ip, #24]
	ldr	r8, [ip, #44]
	eor	r10, r10, r7
	str	r6, [ip, #160]
	vmov	r3, s5
	eor	lr, lr, r0
	ldr	r7, [ip, #164]
	eors	r4, r4, r1
	ldr	r9, [ip, #12]
	vmov	s1, r8
	ldr	r8, [ip, #48]
	ldr	r0, [ip, #136]
	eors	r7, r7, r3
	str	lr, [ip, #184]
	vmov	s2, r8
	ldr	r8, [ip, #52]
	str	r10, [ip, #188]
	ldr	r1, [ip, #4]
	eor	fp, fp, r8
	str	r5, [ip, #156]
	vmov	s4, r9
	ldr	r8, [ip, #8]
	vmov	s7, fp
	str	r4, [ip, #152]
	str	fp, [ip, #180]
	eor	r0, r0, r8
	str	r7, [ip, #164]
	ldr	r8, [ip, #168]
	str	r0, [ip, #136]
	vmov	s3, r6
	ldr	r6, [ip, #16]
	ldr	r9, [ip, #20]
	eors	r2, r2, r6
	ldr	r6, [ip, #148]
	str	r2, [ip, #144]
	eor	r3, r2, fp
	eor	r3, r3, r10
	vmov	s6, r3
	eor	r3, fp, r4
	vmov	fp, s0
	eor	r8, r8, fp
	vmov	s13, r0
	vmov	s8, r1
	ldr	fp, [ip, #140]
	vmov	r1, s4
	eor	r6, r6, r9
	eor	fp, fp, r1
	eor	r1, r8, r0
	str	r6, [ip, #148]
	str	r8, [ip, #168]
	str	fp, [ip, #140]
	vmov	s9, fp
	vmov	s12, r1
	eor	fp, r2, r0
	eors	r2, r2, r6
	eor	fp, fp, r4
	vmov	s10, fp
	eor	fp, r6, r1
	vmov	r1, s3
	vmov	s3, lr
	vmov	s11, fp
	eor	r0, lr, r1
	ldr	fp, [ip, #0]
	eor	lr, r6, r5
	eor	lr, lr, r8
	eors	r1, r1, r2
	eors	r6, r6, r7
	eor	r7, r10, r7
	eor	lr, lr, r4
	vmov	s14, r7
	eor	r4, r8, r7
	vmov	r7, s7
	eor	r8, r8, r3
	eor	r8, r8, r2
	eor	r8, r8, r9
	vmov	r9, s8
	str	r8, [ip, #20]
	vmov	s7, lr
	ldr	r8, [ip, #132]
	ldr	lr, [ip, #128]
	eor	r8, r8, r9
	eor	r7, r8, r7
	vmov	s15, r8
	str	r8, [ip, #132]
	eor	lr, lr, fp
	str	lr, [ip, #128]
	vmov	fp, s13
	vmov	s13, r0
	eor	fp, fp, lr
	eor	lr, lr, r0
	eor	r3, lr, r3
	vmov	r0, s12
	eor	lr, r8, lr
	eor	r8, r0, r3
	ldr	r0, [ip, #56]
	eor	r8, r8, r0
	str	r8, [ip, #56]
	eor	r0, r3, r6
	vmov	r8, s0
	eor	r0, r0, r8
	vmov	r8, s9
	str	r0, [ip, #40]
	eor	r0, r4, r7
	eors	r7, r7, r5
	eor	r5, r8, r5
	eors	r5, r5, r2
	eor	fp, fp, r0
	eor	fp, fp, r9
	eors	r5, r5, r3
	str	fp, [ip, #4]
	vmov	r3, s1
	vmov	fp, s2
	ldr	r2, [ip, #172]
	ldr	r9, [ip, #176]
	eors	r2, r2, r3
	str	r2, [ip, #172]
	eor	r9, r9, fp
	eor	r10, r9, r10
	eor	r10, r10, r1
	eor	r10, r10, r7
	eor	r10, r10, r3
	eor	r3, r2, r4
	eor	r4, r9, r4
	str	r9, [ip, #176]
	eor	r9, r2, r9
	eor	r0, r9, r0
	eors	r5, r5, r4
	eors	r3, r3, r1
	ldr	r1, [ip, #28]
	str	r10, [ip, #44]
	eor	lr, lr, r4
	eors	r3, r3, r1
	ldr	r1, [ip, #32]
	str	r3, [ip, #28]
	eors	r5, r5, r1
	str	r5, [ip, #32]
	vmov	r5, s12
	vmov	r3, s15
	eor	r8, r8, r9
	eor	r3, r3, r8
	vmov	r1, s4
	eor	lr, lr, r1
	vmov	r1, s7
	str	lr, [ip, #12]
	vmov	r4, s13
	eors	r4, r4, r3
	eors	r5, r5, r4
	eor	r1, r1, r9
	vmov	r3, s14
	eor	r3, r3, r8
	eors	r3, r3, r7
	vmov	r7, s10
	eors	r7, r7, r4
	vmov	r4, s5
	eors	r7, r7, r4
	ldr	r4, [ip, #0]
	str	r7, [ip, #36]
	eors	r5, r5, r4
	ldr	r4, [ip, #60]
	str	r5, [ip, #0]
	eors	r3, r3, r4
	str	r3, [ip, #60]
	ldr	r3, [ip, #16]
	eors	r1, r1, r3
	str	r1, [ip, #16]
	vmov	r3, s6
	ldr	r1, [ip, #8]
	eors	r0, r0, r1
	vmov	r1, s11
	str	r0, [ip, #8]
	vmov	r0, s3
	eors	r2, r2, r0
	eors	r2, r2, r6
	eor	r0, r0, r8
	eors	r1, r1, r0
	eors	r3, r3, r0
	ldr	r0, [ip, #52]
	eor	r3, r3, fp
	eors	r1, r1, r0
	str	r1, [ip, #52]
	str	r3, [ip, #48]
	ldr	r0, [ip, #24]
	eors	r2, r2, r0
	str	r2, [ip, #24]
	add	ip, ip, #192
	ldr	r8, [ip, #56]
	ldr	r10, [ip, #12]
	ldr	fp, [ip, #16]
	ldr	lr, [ip, #20]
	vmov	s0, r8
	ldr	r8, [ip, #188]
	ldr	r0, [ip, #176]
	ldr	r6, [ip, #48]
	vmov	s1, r10
	ldr	r9, [ip, #148]
	ldr	r10, [ip, #180]
	vmov	s3, r8
	vmov	s2, r10
	ldr	r10, [ip, #144]
	ldr	r4, [ip, #160]
	ldr	r3, [ip, #164]
	eor	r10, fp, r10
	ldr	r2, [ip, #32]
	ldr	r8, [ip, #152]
	eors	r2, r2, r4
	vmov	s4, r8
	vmov	s5, r3
	eors	r6, r6, r0
	vmov	s6, r4
	eor	r9, lr, r9
	ldr	r5, [ip, #44]
	ldr	r7, [ip, #172]
	ldr	r1, [ip, #28]
	eors	r7, r7, r5
	ldr	r8, [ip, #156]
	str	r6, [ip, #176]
	eor	r8, r1, r8
	vmov	s7, r0
	eor	r0, r10, r8
	eor	r0, r9, r0
	vmov	s8, r0
	eors	r1, r1, r7
	ldr	r0, [ip, #136]
	ldr	fp, [ip, #140]
	vmov	s11, r0
	vmov	r0, s1
	eor	fp, fp, r0
	ldr	r3, [ip, #168]
	str	r10, [ip, #144]
	eor	r1, r1, r10
	eor	r10, fp, r10
	vmov	s13, r10
	str	r8, [ip, #156]
	str	r2, [ip, #160]
	vmov	s9, r2
	str	r9, [ip, #148]
	ldr	r5, [ip, #36]
	vmov	r2, s5
	eors	r5, r5, r2
	ldr	r2, [ip, #40]
	str	r7, [ip, #172]
	eors	r2, r2, r3
	str	r5, [ip, #164]
	vmov	s10, r5
	str	r2, [ip, #168]
	vmov	r5, s3
	ldr	r4, [ip, #60]
	str	fp, [ip, #140]
	eors	r4, r4, r5
	str	r4, [ip, #188]
	eor	r5, r5, fp
	eor	r5, r5, r8
	vmov	s3, r5
	vmov	r5, s2
	eor	r0, r5, r7
	eors	r4, r4, r2
	eor	r0, r0, fp
	vmov	s12, fp
	eors	r0, r0, r4
	ldr	fp, [ip, #24]
	vmov	r10, s4
	eor	fp, fp, r10
	eor	r3, r3, fp
	eor	r3, r3, r9
	vmov	s14, r3
	ldr	r3, [ip, #52]
	str	fp, [ip, #152]
	eors	r3, r3, r5
	eor	lr, lr, r2
	eor	r1, r1, fp
	eor	lr, lr, r3
	eor	lr, lr, r8
	str	lr, [ip, #20]
	eor	fp, r6, fp
	vmov	r8, s11
	ldr	r5, [ip, #8]
	str	r3, [ip, #180]
	eor	r5, r5, r8
	eors	r0, r0, r5
	eor	r0, r0, r9
	vmov	lr, s9
	str	r0, [ip, #52]
	eor	r8, r8, r7
	ldr	r0, [ip, #0]
	ldr	r9, [ip, #4]
	vmov	s2, r7
	eor	r7, r0, r2
	eor	r2, r2, fp
	eor	fp, r4, fp
	vmov	s11, fp
	vmov	fp, s10
	eor	r4, fp, r4
	eor	r10, lr, r5
	eor	lr, lr, r4
	eor	r1, r1, lr
	str	r1, [ip, #28]
	str	r5, [ip, #136]
	ldr	r1, [ip, #184]
	eor	r8, r8, r4
	vmov	s9, r4
	vmov	r4, s0
	eors	r1, r1, r4
	vmov	r4, s5
	eors	r4, r4, r1
	eors	r4, r4, r5
	ldr	r5, [ip, #132]
	str	r1, [ip, #184]
	eor	r5, r5, r9
	str	r5, [ip, #132]
	eors	r4, r4, r5
	eors	r5, r5, r6
	vmov	r9, s13
	eor	r4, r4, r9
	eors	r4, r4, r2
	str	r4, [ip, #36]
	ldr	r4, [ip, #44]
	eor	r6, r6, r10
	eors	r4, r4, r3
	vmov	s5, r10
	eor	r8, r8, r5
	vmov	r10, s8
	eors	r4, r4, r5
	eor	r4, r4, r10
	eor	r4, r4, lr
	str	r4, [ip, #44]
	ldr	r4, [ip, #16]
	vmov	lr, s2
	eor	r4, r4, lr
	eors	r4, r4, r2
	eor	lr, lr, r1
	vmov	r2, s1
	str	r4, [ip, #16]
	eors	r2, r2, r1
	vmov	r1, s7
	eor	r7, r7, lr
	eor	r1, r1, lr
	eor	r1, r1, r9
	eors	r7, r7, r6
	str	r1, [ip, #48]
	vmov	r1, s6
	eor	r1, r1, lr
	ldr	r4, [ip, #128]
	eor	fp, fp, lr
	eors	r0, r0, r4
	vmov	r4, s3
	eor	r4, r4, fp
	eors	r4, r4, r5
	str	r4, [ip, #60]
	eor	r1, r1, r10
	str	r7, [ip, #0]
	str	r0, [ip, #128]
	eors	r2, r2, r0
	vmov	r4, s9
	eors	r2, r2, r4
	eors	r2, r2, r6
	str	r2, [ip, #12]
	vmov	r2, s4
	eor	r2, r2, fp
	eor	r2, r2, r10
	str	r2, [ip, #24]
	eors	r0, r0, r3
	vmov	r2, s14
	eors	r2, r2, r0
	eor	r2, r2, fp
	str	r2, [ip, #40]
	ldr	r2, [ip, #4]
	eors	r2, r2, r3
	vmov	r3, s12
	eors	r2, r2, r3
	eors	r3, r3, r0
	eors	r2, r2, r4
	str	r2, [ip, #4]
	eor	r8, r8, r3
	vmov	r2, s0
	eors	r2, r2, r0
	vmov	r0, s5
	eors	r2, r2, r0
	vmov	r0, s11
	eors	r1, r1, r3
	eors	r1, r1, r0
	eors	r2, r2, r0
	str	r8, [ip, #8]
	str	r1, [ip, #32]
	str	r2, [ip, #56]
	add	ip, ip, #64
	ldr	r9, [ip, #44]
	ldr	r10, [ip, #188]
	ldr	r6, [ip, #172]
	ldr	r8, [ip, #176]
	ldr	r7, [ip, #36]
	ldr	r4, [ip, #24]
	ldr	r5, [ip, #28]
	ldr	r1, [ip, #12]
	ldr	r2, [ip, #16]
	ldr	r3, [ip, #20]
	vmov	s2, r10
	vmov	s0, r8
	ldr	r8, [ip, #180]
	ldr	r0, [ip, #184]
	ldr	r10, [ip, #160]
	ldr	lr, [ip, #56]
	vmov	s4, r5
	vmov	s3, r10
	eor	r6, r9, r6
	ldr	r10, [ip, #164]
	ldr	r5, [ip, #168]
	eor	r7, r7, r10
	eor	r0, lr, r0
	str	r7, [ip, #164]
	ldr	fp, [ip, #52]
	str	r0, [ip, #184]
	eor	fp, fp, r8
	vmov	s6, r10
	eor	lr, r6, r0
	vmov	s7, r5
	vmov	s5, r7
	ldr	r7, [ip, #144]
	ldr	r10, [ip, #148]
	ldr	r5, [ip, #152]
	eor	r10, r10, r3
	eors	r7, r7, r2
	ldr	r9, [ip, #0]
	str	fp, [ip, #180]
	eors	r4, r4, r5
	vmov	s8, r5
	vmov	s10, r9
	ldr	r9, [ip, #4]
	vmov	s1, fp
	eor	r8, r8, r6
	str	r10, [ip, #148]
	str	r6, [ip, #172]
	vmov	r2, s4
	vmov	s14, r7
	ldr	r5, [ip, #136]
	ldr	fp, [ip, #156]
	str	r7, [ip, #144]
	vmov	s11, lr
	vmov	s9, r4
	str	r4, [ip, #152]
	eor	fp, fp, r2
	ldr	r4, [ip, #140]
	ldr	r2, [ip, #60]
	str	fp, [ip, #156]
	vmov	r3, s2
	vmov	lr, s9
	eors	r2, r2, r3
	eors	r4, r4, r1
	str	r2, [ip, #188]
	eors	r1, r1, r0
	eor	r3, r3, fp
	vmov	s2, r3
	ldr	r3, [ip, #8]
	str	r4, [ip, #140]
	eors	r3, r3, r5
	str	r3, [ip, #136]
	eors	r5, r5, r6
	eor	r6, r6, lr
	vmov	s12, r6
	eor	r6, r9, r4
	vmov	s13, r6
	ldr	r9, [ip, #40]
	vmov	r6, s7
	eor	r9, r6, r9
	eor	r6, r6, r10
	eor	r2, r9, r2
	eor	r8, r8, r2
	vmov	s7, r6
	vmov	r6, s6
	eor	r8, r8, r4
	str	r9, [ip, #168]
	eor	r8, r8, r10
	eor	r10, fp, r10
	eor	r10, r7, r10
	eor	r6, r6, r9
	eor	r8, r8, r3
	eors	r6, r6, r0
	vmov	r0, s8
	eors	r6, r6, r7
	eor	r6, r6, lr
	eors	r6, r6, r3
	eor	r0, r0, r10
	vmov	s8, r10
	str	r8, [ip, #52]
	vmov	r8, s5
	vmov	s5, r9
	vmov	r10, s11
	vmov	s6, r6
	eor	r6, r8, r2
	eor	r8, r8, r10
	eor	r0, r0, r8
	str	r0, [ip, #24]
	ldr	r0, [ip, #20]
	eors	r5, r5, r6
	eor	r0, r0, r9
	vmov	r9, s1
	eor	r0, r0, r9
	eor	r0, r0, fp
	str	r0, [ip, #20]
	ldr	fp, [ip, #128]
	vmov	r0, s4
	eors	r0, r0, r7
	vmov	s4, r3
	ldr	r3, [ip, #32]
	vmov	r7, s3
	eors	r3, r3, r7
	eors	r0, r0, r3
	str	r3, [ip, #160]
	eor	r7, r7, r10
	eors	r0, r0, r6
	vmov	s15, r3
	vmov	r3, s12
	eors	r0, r0, r3
	str	r0, [ip, #28]
	ldr	r3, [ip, #132]
	ldr	r0, [ip, #4]
	eors	r0, r0, r3
	vmov	r3, s10
	eor	fp, r3, fp
	eor	r1, r1, fp
	eors	r1, r1, r6
	str	r0, [ip, #132]
	str	fp, [ip, #128]
	eor	fp, r9, fp
	eor	r9, r9, r6
	eor	lr, lr, fp
	vmov	r6, s7
	eor	r5, r5, fp
	eor	r6, r6, lr
	eor	r2, r2, lr
	vmov	lr, s14
	eor	r6, r6, r8
	str	r6, [ip, #40]
	vmov	r6, s13
	eor	r6, r6, r9
	str	r6, [ip, #4]
	vmov	r6, s0
	eor	fp, r6, r4
	eor	fp, fp, lr
	ldr	lr, [ip, #48]
	eor	fp, fp, r10
	vmov	r10, s8
	eor	r6, r6, lr
	str	r6, [ip, #176]
	str	fp, [ip, #48]
	vmov	lr, s4
	eors	r4, r4, r6
	vmov	fp, s15
	eors	r7, r7, r4
	eor	fp, r6, fp
	eor	r7, r7, r10
	eors	r4, r4, r0
	eor	lr, lr, fp
	eors	r7, r7, r2
	str	r7, [ip, #32]
	eor	r1, r1, lr
	str	r1, [ip, #12]
	eors	r5, r5, r4
	vmov	r1, s2
	str	r5, [ip, #8]
	eors	r1, r1, r4
	eor	r1, r1, r8
	str	r1, [ip, #60]
	ldr	r1, [ip, #44]
	eors	r1, r1, r0
	eor	r1, r1, fp
	eor	r1, r1, r10
	eor	r1, r1, r9
	str	r1, [ip, #44]
	vmov	r1, s5
	eors	r3, r3, r1
	vmov	r0, s6
	eors	r0, r0, r4
	vmov	r4, s12
	str	r0, [ip, #36]
	ldr	r0, [ip, #16]
	eors	r0, r0, r1
	eors	r0, r0, r6
	eors	r0, r0, r4
	str	r0, [ip, #16]
	vmov	r0, s11
	eors	r3, r3, r0
	ldr	r0, [ip, #56]
	eor	r3, r3, lr
	str	r3, [ip, #0]
	eor	r0, r0, lr
	eors	r0, r0, r2
	str	r0, [ip, #56]
	add	ip, ip, #192
	ldr	r0, [ip, #132]
	ldr	r1, [ip, #136]
	ldr	r2, [ip, #140]
	ldr	r4, [ip, #148]
	ldr	r5, [ip, #152]
	ldr	r6, [ip, #156]
	ldr	r7, [ip, #160]
	ldr	r10, [ip, #172]
	ldr	fp, [ip, #176]
	ldr	lr, [ip, #180]
	vmov	s1, r7
	ldr	r9, [ip, #168]
	vmov	s2, r6
	vmov	s0, r1
	ldr	r6, [ip, #52]
	ldr	r8, [ip, #48]
	eor	lr, lr, r6
	eor	r8, r8, fp
	vmov	s3, r0
	vmov	s4, r9
	vmov	s5, r2
	vmov	s6, r10
	ldr	r2, [ip, #20]
	ldr	r10, [ip, #24]
	ldr	r9, [ip, #36]
	eor	r10, r10, r5
	eors	r2, r2, r4
	vmov	s7, r9
	vmov	s8, r4
	eor	r4, r2, r10
	ldr	r7, [ip, #188]
	ldr	r3, [ip, #60]
	ldr	r1, [ip, #184]
	eors	r7, r7, r3
	ldr	r0, [ip, #56]
	eors	r6, r6, r7
	eors	r1, r1, r0
	eors	r6, r6, r2
	vmov	s10, r6
	ldr	r9, [ip, #40]
	str	r10, [ip, #152]
	vmov	s9, r10
	str	r2, [ip, #148]
	eors	r5, r5, r2
	ldr	r3, [ip, #16]
	str	r7, [ip, #188]
	str	lr, [ip, #180]
	str	r1, [ip, #184]
	str	r8, [ip, #176]
	ldr	r6, [ip, #0]
	vmov	r0, s6
	ldr	r10, [ip, #44]
	vmov	s12, r4
	eor	r10, r10, r0
	eor	fp, fp, r10
	eor	fp, fp, lr
	vmov	s11, fp
	vmov	fp, s5
	eor	r4, fp, r1
	vmov	s13, lr
	str	r10, [ip, #172]
	ldr	fp, [ip, #164]
	vmov	lr, s7
	eor	fp, fp, lr
	vmov	lr, s4
	eor	r9, lr, r9
	eor	lr, lr, fp
	eor	lr, lr, r1
	vmov	s4, lr
	ldr	lr, [ip, #144]
	eor	r7, fp, r7
	eor	lr, lr, r3
	eor	r3, r6, r1
	str	fp, [ip, #164]
	eor	r0, r0, lr
	eors	r0, r0, r2
	vmov	s6, r3
	eor	r1, lr, r1
	str	lr, [ip, #144]
	str	r9, [ip, #168]
	eor	fp, fp, r10
	eors	r5, r5, r1
	eor	r5, r5, fp
	str	r5, [ip, #24]
	vmov	r5, s8
	eor	lr, r9, lr
	vmov	s8, fp
	eor	r2, r9, r8
	vmov	r3, s3
	eor	r9, r3, r9
	vmov	s14, r8
	vmov	fp, s2
	eor	r8, fp, r10
	eor	r5, r5, lr
	eor	r8, r8, lr
	ldr	lr, [ip, #128]
	eor	r10, r10, r2
	eor	r6, r6, lr
	eors	r4, r4, r6
	eors	r4, r4, r7
	vmov	s15, r4
	vmov	r4, s4
	vmov	s4, r2
	str	r6, [ip, #128]
	vmov	lr, s13
	eor	r6, lr, r6
	eors	r4, r4, r6
	vmov	r2, s12
	eors	r4, r4, r2
	str	r4, [ip, #40]
	ldr	r4, [ip, #28]
	eor	r2, r10, r2
	eor	r4, r4, fp
	eor	lr, lr, r4
	eor	r5, r5, lr
	eor	r0, r0, lr
	str	r5, [ip, #20]
	ldr	fp, [ip, #56]
	str	r4, [ip, #156]
	vmov	lr, s5
	eor	r5, r7, r6
	eor	fp, fp, r6
	ldr	r6, [ip, #12]
	eor	r6, r6, lr
	eors	r1, r1, r6
	vmov	lr, s11
	eor	lr, lr, r1
	eor	r9, r9, r6
	str	lr, [ip, #48]
	vmov	lr, s10
	eor	lr, lr, r6
	vmov	s2, lr
	ldr	lr, [ip, #4]
	eor	r9, r9, r5
	eor	lr, lr, r3
	str	r9, [ip, #4]
	ldr	r9, [ip, #60]
	str	r6, [ip, #140]
	eor	r9, r9, r6
	vmov	r6, s14
	str	lr, [ip, #132]
	eor	r9, r9, r4
	vmov	r3, s1
	eor	r6, r6, lr
	eors	r4, r4, r3
	eors	r4, r4, r5
	eors	r4, r4, r1
	vmov	s3, r1
	eor	r9, r9, r6
	vmov	r1, s8
	eor	r9, r9, r1
	ldr	r1, [ip, #32]
	eors	r4, r4, r2
	eors	r1, r1, r3
	eors	r7, r7, r1
	str	r4, [ip, #32]
	vmov	r3, s6
	eor	r8, r8, r7
	eors	r0, r0, r7
	eors	r0, r0, r6
	str	r0, [ip, #44]
	eors	r3, r3, r1
	vmov	r0, s4
	str	r1, [ip, #160]
	eors	r0, r0, r1
	vmov	r1, s9
	vmov	r4, s15
	eors	r4, r4, r0
	eors	r1, r1, r0
	ldr	r0, [ip, #16]
	str	r9, [ip, #60]
	eors	r0, r0, r2
	str	r0, [ip, #16]
	str	r8, [ip, #28]
	eor	r3, r3, lr
	str	r4, [ip, #12]
	ldr	r0, [ip, #8]
	vmov	r2, s0
	eors	r0, r0, r2
	eors	r1, r1, r0
	str	r0, [ip, #136]
	eor	fp, fp, r1
	eor	r0, r10, r0
	eors	r3, r3, r0
	eor	r2, r2, lr
	str	r3, [ip, #0]
	vmov	r3, s2
	eors	r3, r3, r0
	vmov	r0, s7
	eor	r2, r2, r10
	eors	r2, r2, r5
	str	r2, [ip, #8]
	str	fp, [ip, #56]
	str	r3, [ip, #52]
	vmov	r2, s3
	eor	r0, r0, lr
	eors	r0, r0, r2
	eors	r0, r0, r1
	str	r0, [ip, #36]
	add	ip, ip, #64
	ldr	r2, [ip, #36]
	ldr	r4, [ip, #168]
	ldr	lr, [ip, #136]
	ldr	fp, [ip, #140]
	ldr	r0, [ip, #184]
	ldr	r1, [ip, #188]
	vmov	s0, lr
	ldr	r6, [ip, #52]
	ldr	r7, [ip, #56]
	ldr	r8, [ip, #60]
	vmov	s5, fp
	eors	r0, r0, r7
	eor	r1, r8, r1
	ldr	r8, [ip, #12]
	ldr	fp, [ip, #16]
	str	r0, [ip, #184]
	ldr	r9, [ip, #148]
	ldr	r5, [ip, #152]
	ldr	lr, [ip, #156]
	ldr	r3, [ip, #160]
	vmov	s6, fp
	ldr	r10, [ip, #28]
	vmov	s2, r4
	ldr	r4, [ip, #172]
	eor	r10, lr, r10
	vmov	s8, r10
	vmov	s3, r4
	ldr	r4, [ip, #176]
	vmov	s1, r3
	str	r10, [ip, #156]
	ldr	r3, [ip, #164]
	str	r1, [ip, #188]
	eors	r3, r3, r2
	ldr	r2, [ip, #44]
	vmov	s4, r4
	ldr	r4, [ip, #20]
	str	r3, [ip, #164]
	ldr	r10, [ip, #40]
	eor	r4, r4, r9
	ldr	fp, [ip, #132]
	eor	r7, r5, r4
	eor	r5, r6, r1
	vmov	r6, s3
	eors	r1, r1, r3
	eors	r2, r2, r6
	eors	r6, r6, r4
	str	r2, [ip, #172]
	str	r4, [ip, #148]
	vmov	s3, r6
	vmov	s7, r1
	vmov	r6, s2
	eor	r10, r6, r10
	eor	r9, r9, r10
	vmov	r1, s5
	eors	r6, r6, r3
	eor	r8, r8, r1
	eor	lr, lr, r10
	str	r8, [ip, #140]
	eor	r5, r5, r8
	str	r10, [ip, #168]
	eors	r6, r6, r0
	vmov	s10, r9
	vmov	s5, r0
	vmov	s2, r6
	eor	r6, fp, r10
	eors	r3, r3, r2
	eor	r6, r6, r8
	vmov	s9, r6
	eors	r5, r5, r4
	ldr	r6, [ip, #144]
	vmov	r9, s6
	eor	lr, lr, r2
	eor	r6, r6, r9
	eor	lr, lr, r6
	vmov	s11, lr
	ldr	r9, [ip, #48]
	vmov	lr, s4
	eor	r9, lr, r9
	str	r6, [ip, #144]
	eor	r10, r10, r9
	vmov	s12, r10
	eor	r1, r1, r10
	eors	r1, r1, r0
	vmov	s4, r1
	eor	r1, r6, r0
	eors	r7, r7, r1
	eors	r7, r7, r3
	ldr	r0, [ip, #60]
	str	r9, [ip, #176]
	eor	r1, r8, r1
	eor	r0, r0, r8
	eor	lr, lr, r2
	eor	r2, r2, r10
	ldr	r8, [ip, #24]
	eors	r5, r5, r2
	str	r7, [ip, #24]
	ldr	r7, [ip, #152]
	eor	r8, r8, r7
	vmov	s14, r8
	vmov	r7, s8
	eor	r4, r4, r8
	eors	r0, r0, r7
	eor	r10, r2, r4
	str	r8, [ip, #152]
	vmov	s13, r4
	ldr	r4, [ip, #8]
	vmov	r8, s0
	eor	r4, r4, r8
	ldr	r8, [ip, #52]
	eors	r5, r5, r4
	str	r4, [ip, #136]
	str	r5, [ip, #52]
	ldr	r5, [ip, #180]
	eor	r5, r5, r8
	str	r5, [ip, #180]
	ldr	r8, [ip, #4]
	eor	lr, lr, r5
	eor	r8, r8, fp
	str	r8, [ip, #132]
	ldr	fp, [ip, #36]
	eor	r9, r9, r8
	eor	r0, r0, r9
	eor	r2, r8, r2
	eor	lr, lr, r1
	str	lr, [ip, #48]
	eors	r0, r0, r3
	vmov	lr, s11
	str	r0, [ip, #60]
	vmov	r3, s6
	eor	r0, r5, r7
	eor	fp, fp, r8
	eor	fp, fp, r1
	vmov	r8, s12
	eors	r6, r6, r0
	eor	r3, r3, r10
	str	r3, [ip, #16]
	ldr	r3, [ip, #32]
	vmov	r0, s10
	eors	r0, r0, r6
	str	r0, [ip, #20]
	vmov	r0, s1
	eors	r3, r3, r0
	eors	r7, r7, r0
	str	r3, [ip, #160]
	vmov	r0, s14
	eors	r4, r4, r3
	eors	r0, r0, r4
	eor	r8, r8, r0
	eor	fp, fp, r8
	vmov	r0, s7
	eors	r3, r3, r0
	eor	lr, lr, r3
	str	lr, [ip, #28]
	vmov	lr, s3
	str	fp, [ip, #36]
	eor	lr, lr, r3
	eor	lr, lr, r9
	eor	lr, lr, r6
	vmov	r9, s5
	str	lr, [ip, #44]
	ldr	r6, [ip, #0]
	eor	r9, r6, r9
	eor	r9, r9, r4
	ldr	r4, [ip, #128]
	eor	r9, r9, r2
	eors	r6, r6, r4
	eors	r5, r5, r6
	str	r9, [ip, #0]
	vmov	r4, s4
	eors	r0, r0, r5
	eors	r4, r4, r6
	eors	r4, r4, r3
	eors	r7, r7, r0
	eors	r7, r7, r1
	eor	r7, r7, r10
	str	r4, [ip, #12]
	str	r6, [ip, #128]
	vmov	r1, s0
	vmov	r4, s13
	vmov	r3, s2
	str	r7, [ip, #32]
	eors	r1, r1, r0
	eors	r3, r3, r5
	eors	r3, r3, r4
	eors	r1, r1, r2
	str	r3, [ip, #40]
	str	r1, [ip, #8]
	vmov	r3, s9
	eors	r3, r3, r0
	str	r3, [ip, #4]
	ldr	r3, [ip, #56]
	eors	r3, r3, r5
	eor	r3, r3, r8
	str	r3, [ip, #56]
	add	ip, ip, #192
	ldr	r0, [ip, #184]
	ldr	r1, [ip, #56]
	ldr	r2, [ip, #4]
	eors	r0, r0, r1
	ldr	r3, [ip, #132]
	ldr	r5, [ip, #28]
	eors	r3, r3, r2
	eor	r4, r0, r3
	ldr	r6, [ip, #156]
	vmov	s9, r3
	eors	r6, r6, r5
	ldr	r9, [ip, #52]
	ldr	r10, [ip, #180]
	ldr	r8, [ip, #140]
	ldr	r3, [ip, #144]
	eor	r10, r10, r9
	ldr	r7, [ip, #12]
	ldr	r5, [ip, #164]
	eor	r8, r8, r7
	ldr	lr, [ip, #36]
	eor	fp, r8, r10
	eor	r5, r5, lr
	eor	r1, r5, fp
	eor	r7, r6, r1
	vmov	s2, r8
	vmov	s4, r10
	eors	r7, r7, r4
	vmov	s0, r4
	ldr	r4, [ip, #60]
	ldr	r9, [ip, #128]
	eors	r7, r7, r4
	str	r7, [ip, #60]
	ldr	r7, [ip, #0]
	vmov	s1, r1
	eor	r9, r9, r7
	eor	r7, r9, r1
	vmov	s3, r9
	ldr	lr, [ip, #152]
	ldr	r1, [ip, #24]
	ldr	r8, [ip, #32]
	eor	lr, lr, r1
	ldr	r9, [ip, #160]
	ldr	r10, [ip, #148]
	eor	r9, r9, r8
	eor	r2, lr, r9
	vmov	s5, lr
	ldr	lr, [ip, #20]
	vmov	s6, r2
	eor	r10, r10, lr
	eor	lr, r10, r2
	vmov	s7, r10
	eor	lr, lr, r7
	vmov	s8, r7
	ldr	r7, [ip, #16]
	ldr	r2, [ip, #48]
	eors	r3, r3, r7
	ldr	r10, [ip, #176]
	eor	r7, r3, r6
	eor	r10, r10, r2
	vmov	s10, r6
	eor	r6, r10, r7
	eor	lr, lr, r6
	eor	lr, lr, r8
	str	lr, [ip, #32]
	vmov	s12, r10
	ldr	lr, [ip, #8]
	ldr	r8, [ip, #136]
	str	r3, [ip, #144]
	eor	r8, r8, lr
	eor	lr, r8, r5
	vmov	s11, r5
	ldr	r5, [ip, #44]
	ldr	r10, [ip, #172]
	eor	lr, lr, r7
	eor	r10, r10, r5
	eor	r5, r10, r0
	eor	lr, lr, r5
	eor	lr, lr, r1
	ldr	r1, [ip, #188]
	str	lr, [ip, #24]
	eors	r1, r1, r4
	eor	r4, r9, r10
	eors	r4, r4, r1
	eors	r4, r4, r3
	eor	r4, r4, fp
	eors	r4, r4, r2
	str	r4, [ip, #48]
	vmov	r2, s10
	str	r2, [ip, #156]
	vmov	lr, s9
	ldr	r4, [ip, #168]
	ldr	fp, [ip, #40]
	vmov	s13, r5
	eor	r4, r4, fp
	eor	fp, r4, lr
	vmov	r2, s5
	eor	r3, r3, lr
	str	r9, [ip, #160]
	vmov	s14, fp
	eor	r5, r2, fp
	vmov	fp, s4
	eor	r2, fp, r7
	eors	r2, r2, r5
	ldr	fp, [ip, #20]
	str	r4, [ip, #168]
	eor	r2, r2, fp
	str	r2, [ip, #20]
	eor	r2, r1, r8
	vmov	fp, s8
	eor	r2, r2, fp
	eors	r2, r2, r5
	ldr	r5, [ip, #4]
	str	r0, [ip, #184]
	eors	r2, r2, r5
	str	r2, [ip, #4]
	vmov	r2, s7
	vmov	s15, r0
	vmov	r5, s3
	eors	r4, r4, r2
	eor	r0, r5, r10
	eors	r0, r0, r4
	eors	r0, r0, r6
	ldr	r6, [ip, #16]
	str	r2, [ip, #148]
	eors	r0, r0, r6
	str	r0, [ip, #16]
	vmov	r0, s2
	vmov	r2, s3
	str	r0, [ip, #140]
	vmov	r6, s6
	eors	r0, r0, r6
	vmov	r6, s12
	eor	r5, r8, r6
	eors	r3, r3, r5
	eors	r3, r3, r0
	ldr	lr, [ip, #36]
	str	r1, [ip, #188]
	eor	r3, r3, lr
	str	r3, [ip, #36]
	vmov	r3, s1
	vmov	r9, s13
	str	r6, [ip, #176]
	str	r10, [ip, #172]
	eor	r3, r3, r9
	vmov	s1, r0
	eor	lr, r1, r4
	eor	r0, lr, r5
	vmov	s2, r5
	ldr	r5, [ip, #52]
	eors	r3, r3, r0
	eors	r3, r3, r5
	str	r3, [ip, #52]
	vmov	r3, s0
	eors	r7, r7, r3
	ldr	r3, [ip, #44]
	eors	r4, r4, r7
	eors	r4, r4, r3
	str	r4, [ip, #44]
	vmov	r3, s11
	vmov	r4, s10
	eor	r5, r10, r4
	eor	r5, r5, fp
	eor	r10, r10, r3
	str	r3, [ip, #164]
	ldr	fp, [ip, #8]
	eors	r5, r5, r0
	eor	r5, r5, fp
	str	r5, [ip, #8]
	vmov	r5, s4
	str	r5, [ip, #180]
	vmov	r5, s5
	eor	fp, r2, r5
	eor	fp, fp, lr
	eor	fp, fp, r9
	ldr	r5, [ip, #40]
	str	r8, [ip, #136]
	eor	fp, fp, r5
	vmov	r5, s6
	eor	r8, r3, r5
	eor	r8, r8, r0
	eor	r8, r8, r7
	ldr	r0, [ip, #12]
	str	fp, [ip, #40]
	eor	r8, r8, r0
	vmov	r0, s15
	eors	r0, r0, r2
	eors	r0, r0, r1
	eors	r0, r0, r5
	vmov	r1, s2
	eors	r0, r0, r1
	ldr	r1, [ip, #56]
	str	r8, [ip, #12]
	eors	r0, r0, r1
	str	r0, [ip, #56]
	vmov	r0, s1
	eors	r4, r4, r0
	eor	r10, r10, lr
	ldr	r0, [ip, #28]
	eor	r10, r10, r4
	eor	r10, r10, r0
	eor	r6, r6, r9
	vmov	r0, s14
	eors	r6, r6, r0
	str	r10, [ip, #28]
	ldr	r0, [ip, #0]
	eors	r6, r6, r4
	eors	r6, r6, r0
	vmov	r0, s5
	str	r0, [ip, #152]
	vmov	r0, s9
	str	r2, [ip, #128]
	str	r6, [ip, #0]
	str	r0, [ip, #132]
	add	ip, ip, #64
	ldr	r8, [ip, #180]
	ldr	r9, [ip, #184]
	ldr	r10, [ip, #188]
	ldr	r6, [ip, #36]
	ldr	r7, [ip, #144]
	ldr	r0, [ip, #148]
	ldr	r1, [ip, #152]
	ldr	r2, [ip, #156]
	ldr	r3, [ip, #160]
	ldr	lr, [ip, #52]
	vmov	s1, r2
	ldr	r2, [ip, #44]
	eor	lr, r8, lr
	ldr	r4, [ip, #32]
	vmov	s4, r8
	ldr	r8, [ip, #20]
	ldr	fp, [ip, #24]
	vmov	s2, r2
	eors	r4, r4, r3
	ldr	r5, [ip, #168]
	eor	r0, r8, r0
	eor	r1, r1, fp
	ldr	fp, [ip, #132]
	str	lr, [ip, #180]
	vmov	s7, fp
	ldr	r2, [ip, #48]
	vmov	s0, r6
	ldr	r6, [ip, #60]
	str	r4, [ip, #160]
	vmov	s3, r5
	str	r0, [ip, #148]
	eor	r10, r6, r10
	ldr	r6, [ip, #12]
	vmov	s6, r10
	vmov	s8, r0
	ldr	r5, [ip, #56]
	str	r10, [ip, #188]
	ldr	r10, [ip, #16]
	eor	r5, r5, r9
	str	r5, [ip, #184]
	eor	r10, r7, r10
	str	r1, [ip, #152]
	str	r10, [ip, #144]
	vmov	s5, r9
	ldr	r0, [ip, #176]
	vmov	s14, r1
	eors	r0, r0, r2
	str	r0, [ip, #176]
	eors	r3, r3, r0
	ldr	fp, [ip, #136]
	ldr	r9, [ip, #140]
	vmov	s9, r0
	ldr	r0, [ip, #40]
	eor	r9, r9, r6
	eor	r2, r2, lr
	str	r9, [ip, #140]
	eors	r2, r2, r4
	eors	r4, r4, r1
	vmov	s10, r4
	vmov	r4, s3
	eors	r0, r0, r4
	eors	r4, r4, r5
	str	r0, [ip, #168]
	vmov	s12, r4
	eor	r8, r8, r0
	vmov	s11, r2
	vmov	r4, s2
	eor	r8, r8, r1
	vmov	r2, s1
	vmov	s3, r5
	vmov	r1, s0
	ldr	r5, [ip, #28]
	eors	r5, r5, r2
	eor	r6, r5, r10
	ldr	r2, [ip, #172]
	str	r5, [ip, #156]
	vmov	s15, r5
	eors	r2, r2, r4
	eors	r7, r7, r2
	str	r2, [ip, #172]
	vmov	s13, r7
	eor	r10, r9, r10
	eors	r3, r3, r6
	ldr	r5, [ip, #4]
	ldr	r7, [ip, #8]
	ldr	r4, [ip, #164]
	eor	r7, r7, fp
	str	r7, [ip, #136]
	eors	r4, r4, r1
	vmov	r1, s7
	eors	r5, r5, r1
	eor	r8, r8, r5
	eor	r8, r8, lr
	vmov	s7, r6
	str	r4, [ip, #164]
	str	r5, [ip, #132]
	eor	r8, r8, r6
	eors	r1, r1, r0
	str	r8, [ip, #20]
	vmov	r8, s6
	vmov	s6, r2
	eor	r6, r2, r8
	eor	fp, fp, r6
	vmov	r2, s12
	eor	r8, r8, r7
	eors	r2, r2, r6
	vmov	s12, r2
	vmov	r2, s11
	eors	r2, r2, r6
	eor	r2, r2, r10
	str	r2, [ip, #48]
	eor	r2, r9, r4
	eor	lr, lr, r2
	eor	r3, r3, lr
	eors	r2, r2, r6
	eor	r1, r1, lr
	ldr	r6, [ip, #60]
	vmov	s11, r3
	eor	fp, fp, lr
	eor	r6, r6, lr
	vmov	lr, s3
	eor	r3, lr, r7
	eor	lr, lr, r5
	eor	r1, r1, r8
	vmov	s3, r1
	vmov	r1, s0
	vmov	s0, fp
	eors	r1, r1, r5
	ldr	r5, [ip, #0]
	eors	r1, r1, r7
	eor	r9, r5, r9
	vmov	fp, s10
	vmov	r7, s8
	eor	r9, r9, r0
	eors	r0, r0, r7
	vmov	r7, s1
	eors	r7, r7, r0
	vmov	s1, r2
	eor	r7, r7, fp
	eors	r7, r7, r2
	str	r7, [ip, #28]
	vmov	r7, s6
	ldr	r2, [ip, #24]
	eor	r9, r9, r7
	eors	r2, r2, r7
	eors	r2, r2, r4
	vmov	r7, s7
	eors	r2, r2, r7
	eor	r7, r7, lr
	vmov	s6, r7
	ldr	r7, [ip, #12]
	eors	r2, r2, r3
	str	r2, [ip, #24]
	eors	r7, r7, r4
	eor	r7, r7, fp
	vmov	r4, s15
	eor	lr, r4, lr
	eor	r6, r6, lr
	vmov	r2, s9
	eor	fp, r2, fp
	str	r6, [ip, #60]
	eor	r9, r9, fp
	vmov	r6, s14
	eor	r1, r1, fp
	eors	r2, r2, r0
	eor	r1, r1, r10
	str	r1, [ip, #36]
	eor	r9, r9, lr
	ldr	r1, [ip, #128]
	eors	r7, r7, r2
	eors	r5, r5, r1
	eor	r7, r7, r8
	eors	r4, r4, r5
	str	r5, [ip, #128]
	str	r9, [ip, #0]
	vmov	r1, s2
	eors	r6, r6, r5
	eors	r1, r1, r0
	eors	r4, r4, r2
	vmov	r0, s5
	eors	r0, r0, r5
	eor	r0, r0, fp
	eor	r0, r0, r8
	str	r0, [ip, #56]
	vmov	r0, s4
	eors	r0, r0, r2
	vmov	r2, s1
	eors	r0, r0, r2
	vmov	r2, s3
	eors	r0, r0, r3
	str	r0, [ip, #52]
	vmov	r0, s13
	eors	r2, r2, r6
	eors	r0, r0, r4
	str	r0, [ip, #16]
	vmov	r0, s0
	str	r2, [ip, #4]
	eors	r0, r0, r4
	str	r0, [ip, #8]
	vmov	r0, s8
	vmov	r2, s12
	eors	r0, r0, r6
	eors	r2, r2, r0
	str	r2, [ip, #40]
	vmov	r2, s11
	eors	r2, r2, r0
	vmov	r0, s6
	eors	r1, r1, r0
	str	r2, [ip, #32]
	eors	r7, r7, r0
	str	r1, [ip, #44]
	str	r7, [ip, #12]
	add	ip, ip, #192
	ldr	r2, [ip, #160]
	ldr	r3, [ip, #164]
	ldr	r4, [ip, #168]
	ldr	r5, [ip, #172]
	vmov	s0, r3
	ldr	r3, [ip, #40]
	ldr	lr, [ip, #44]
	ldr	fp, [ip, #48]
	ldr	r6, [ip, #52]
	ldr	r7, [ip, #180]
	ldr	r8, [ip, #184]
	ldr	r9, [ip, #188]
	eors	r7, r7, r6
	vmov	s1, r2
	vmov	s2, fp
	ldr	r2, [ip, #56]
	ldr	fp, [ip, #60]
	eor	r2, r2, r8
	eors	r3, r3, r4
	eor	fp, r9, fp
	eor	lr, lr, r5
	eor	r4, r4, fp
	vmov	s8, r5
	ldr	r0, [ip, #152]
	ldr	r1, [ip, #156]
	ldr	r10, [ip, #28]
	str	r2, [ip, #184]
	eor	r1, r10, r1
	vmov	s3, r2
	ldr	r2, [ip, #24]
	str	r1, [ip, #156]
	eors	r0, r0, r2
	vmov	s4, r1
	ldr	r1, [ip, #136]
	ldr	r10, [ip, #20]
	vmov	s5, r1
	ldr	r1, [ip, #140]
	str	r3, [ip, #168]
	vmov	s6, r1
	ldr	r1, [ip, #144]
	eor	r8, r8, r0
	vmov	s7, r1
	ldr	r1, [ip, #148]
	str	r7, [ip, #180]
	eor	r10, r1, r10
	eors	r1, r1, r3
	eors	r1, r1, r0
	str	r10, [ip, #148]
	str	r0, [ip, #152]
	str	fp, [ip, #188]
	vmov	s9, r1
	vmov	r5, s2
	eor	r1, r5, fp
	vmov	s10, r1
	str	lr, [ip, #172]
	vmov	r1, s1
	vmov	s11, r4
	eor	r4, r1, r10
	vmov	s12, r10
	vmov	s13, r4
	ldr	r4, [ip, #176]
	ldr	r10, [ip, #4]
	eors	r4, r4, r5
	ldr	r5, [ip, #32]
	eor	r8, r8, r4
	eors	r5, r5, r1
	eor	r8, r8, r5
	vmov	s1, r8
	str	r4, [ip, #176]
	str	r5, [ip, #160]
	vmov	r8, s0
	ldr	r1, [ip, #36]
	vmov	s14, r7
	eor	r1, r1, r8
	eor	r8, r8, r4
	vmov	s0, r8
	eors	r2, r2, r1
	vmov	r8, s4
	eor	r4, r8, r4
	str	r1, [ip, #164]
	eor	r2, r2, lr
	vmov	r8, s3
	eor	r2, r2, r8
	vmov	s2, r2
	eor	r2, r10, r7
	eor	r7, r3, r1
	eor	fp, fp, r7
	eor	r2, r2, fp
	vmov	r8, s5
	ldr	r7, [ip, #8]
	ldr	r10, [ip, #12]
	eor	r7, r7, r8
	eors	r6, r6, r7
	vmov	s15, r2
	vmov	r2, s6
	eor	r10, r10, r2
	eor	r9, r9, r10
	eor	r9, r9, r1
	vmov	s6, r9
	str	r7, [ip, #136]
	eors	r2, r2, r5
	str	r10, [ip, #140]
	eor	r1, r0, r10
	eor	r10, r10, lr
	eor	lr, lr, r4
	vmov	s5, r4
	vmov	r9, s13
	eor	r6, r6, fp
	eor	r9, r9, r1
	eor	r8, r8, lr
	eor	r3, r3, lr
	eor	lr, r7, r1
	vmov	r4, s15
	eor	r4, r4, lr
	vmov	s13, lr
	ldr	lr, [ip, #4]
	str	r4, [ip, #4]
	ldr	r4, [ip, #132]
	eor	lr, lr, r4
	vmov	r4, s4
	eor	r2, r2, lr
	eor	r2, r2, fp
	vmov	s15, r2
	str	lr, [ip, #132]
	vmov	s4, lr
	eor	r4, r4, lr
	vmov	lr, s12
	eor	fp, lr, fp
	vmov	r2, s3
	eor	lr, lr, r2
	eor	r6, r6, lr
	eor	r6, r6, r10
	str	r6, [ip, #52]
	ldr	r6, [ip, #0]
	eor	r0, r0, lr
	eors	r2, r2, r6
	eors	r2, r2, r5
	eors	r2, r2, r1
	eor	r10, r5, r10
	eors	r2, r2, r3
	ldr	r1, [ip, #128]
	str	r2, [ip, #0]
	eors	r6, r6, r1
	vmov	r1, s11
	eors	r1, r1, r6
	eors	r1, r1, r0
	str	r1, [ip, #40]
	vmov	r1, s1
	eors	r1, r1, r6
	eors	r1, r1, r7
	str	r1, [ip, #56]
	vmov	r1, s14
	eor	r2, r1, r6
	eor	r8, r8, r2
	eor	r9, r9, r2
	eor	r8, r8, fp
	str	r6, [ip, #128]
	vmov	r5, s9
	eors	r1, r1, r4
	eors	r5, r5, r1
	str	r5, [ip, #20]
	vmov	r5, s6
	eors	r5, r5, r1
	str	r5, [ip, #60]
	vmov	r1, s7
	eors	r6, r6, r1
	eors	r6, r6, r3
	ldr	r2, [ip, #16]
	str	r6, [ip, #16]
	eors	r1, r1, r2
	vmov	r2, s5
	eors	r2, r2, r1
	ldr	r3, [ip, #28]
	vmov	r5, s2
	eors	r5, r5, r1
	eors	r5, r5, r7
	str	r5, [ip, #24]
	eor	r3, r3, fp
	vmov	r5, s10
	vmov	r6, s15
	eors	r6, r6, r2
	eors	r6, r6, r0
	eor	r9, r9, r2
	eors	r5, r5, r1
	vmov	r0, s0
	vmov	r2, s8
	eors	r2, r2, r1
	eor	r2, r2, lr
	eors	r2, r2, r4
	eor	r5, r5, r10
	eor	r3, r3, r10
	str	r1, [ip, #144]
	eors	r0, r0, r1
	vmov	r1, s4
	eors	r0, r0, r1
	vmov	r1, s13
	eors	r0, r0, r1
	str	r8, [ip, #8]
	str	r6, [ip, #12]
	str	r9, [ip, #32]
	str	r2, [ip, #44]
	str	r3, [ip, #28]
	str	r5, [ip, #48]
	str	r0, [ip, #36]
	add	ip, ip, #64
	ldr	r1, [ip, #140]
	ldr	r2, [ip, #144]
	ldr	r3, [ip, #148]
	ldr	r7, [ip, #164]
	ldr	r8, [ip, #168]
	ldr	r9, [ip, #172]
	ldr	r6, [ip, #160]
	ldr	lr, [ip, #184]
	ldr	r0, [ip, #188]
	vmov	s1, r8
	vmov	s0, r6
	ldr	r8, [ip, #56]
	ldr	r4, [ip, #60]
	eor	r8, r8, lr
	ldr	r6, [ip, #136]
	vmov	s2, lr
	ldr	lr, [ip, #48]
	ldr	r10, [ip, #52]
	vmov	s3, lr
	ldr	lr, [ip, #36]
	eors	r4, r4, r0
	eor	lr, r7, lr
	vmov	s6, r6
	eor	r0, r0, lr
	vmov	s4, r7
	ldr	r7, [ip, #20]
	ldr	fp, [ip, #24]
	eors	r7, r7, r3
	vmov	s5, r0
	vmov	s7, r2
	ldr	r0, [ip, #12]
	ldr	r5, [ip, #156]
	ldr	r2, [ip, #28]
	eors	r0, r0, r1
	eors	r5, r5, r2
	vmov	s8, r1
	eor	r1, r10, r8
	vmov	s9, r1
	eor	r1, fp, lr
	str	lr, [ip, #164]
	eor	r2, r9, r7
	eor	r9, r5, r8
	vmov	s10, r9
	str	r8, [ip, #184]
	str	r4, [ip, #188]
	str	r0, [ip, #140]
	str	r7, [ip, #148]
	vmov	s11, r7
	eor	lr, lr, r4
	str	r5, [ip, #156]
	ldr	r6, [ip, #4]
	eor	r1, r1, r8
	ldr	r7, [ip, #16]
	vmov	r9, s7
	eor	r7, r9, r7
	eor	r9, r9, r5
	vmov	s12, r9
	str	r7, [ip, #144]
	vmov	s7, r7
	eors	r2, r2, r7
	ldr	r7, [ip, #180]
	ldr	r9, [ip, #8]
	eor	r7, r7, r10
	eors	r5, r5, r7
	eor	r10, r0, r5
	vmov	s13, r10
	vmov	r10, s6
	eor	r9, r9, r10
	eor	r10, r10, r5
	vmov	s6, r10
	ldr	r10, [ip, #152]
	str	r7, [ip, #180]
	eor	fp, fp, r10
	eor	r3, r3, fp
	eors	r3, r3, r5
	vmov	r5, s1
	eor	r10, r5, fp
	eor	r10, r10, r4
	eor	r10, r10, r8
	vmov	s14, r10
	vmov	r8, s3
	ldr	r10, [ip, #40]
	eor	r1, r1, r9
	eor	r5, r5, r10
	eor	r10, r6, r5
	eor	r10, r10, fp
	eor	r10, r10, r7
	str	r9, [ip, #136]
	str	fp, [ip, #152]
	eor	r4, r8, r4
	str	r5, [ip, #168]
	vmov	r7, s11
	eor	r10, r10, lr
	eor	lr, r7, lr
	eor	r7, r0, r9
	vmov	s1, r9
	eor	r10, r10, r7
	str	r10, [ip, #4]
	ldr	r10, [ip, #132]
	vmov	r9, s4
	eor	r6, r6, r10
	vmov	r10, s5
	vmov	s4, r4
	eor	r10, r10, r6
	vmov	r4, s13
	eor	r10, r10, r4
	str	r10, [ip, #60]
	str	r6, [ip, #132]
	eors	r2, r2, r6
	eor	r9, r9, r6
	vmov	r10, s10
	eors	r6, r6, r5
	eor	r2, r2, r10
	ldr	r10, [ip, #44]
	str	r2, [ip, #44]
	ldr	r2, [ip, #172]
	eors	r3, r3, r6
	eor	r10, r10, r2
	str	r3, [ip, #20]
	str	r10, [ip, #172]
	eor	r5, r5, r10
	vmov	r3, s7
	vmov	r2, s12
	eor	r10, r10, r3
	eor	r1, r1, r10
	str	r1, [ip, #24]
	ldr	r1, [ip, #176]
	eors	r2, r2, r5
	eor	r1, r1, r8
	eor	fp, fp, r1
	eor	r3, r3, fp
	vmov	r8, s0
	eor	r9, r9, r3
	eor	r9, r9, r7
	str	r9, [ip, #36]
	eor	r9, r8, r3
	eor	r9, r9, r4
	ldr	r4, [ip, #32]
	vmov	s0, r2
	eor	r4, r4, r8
	vmov	r8, s8
	eor	r8, r8, r4
	eor	r8, r8, lr
	str	r1, [ip, #176]
	str	r4, [ip, #160]
	eor	lr, r5, lr
	vmov	r2, s6
	eor	r2, r2, lr
	vmov	s3, r2
	vmov	r2, s10
	eor	r8, r8, r2
	eor	r8, r8, r3
	eor	r8, r8, r6
	eors	r0, r0, r4
	vmov	r3, s4
	eors	r3, r3, r0
	eor	r3, r3, r10
	str	r3, [ip, #48]
	vmov	r3, s9
	eor	r3, r3, lr
	eors	r3, r3, r7
	str	r3, [ip, #52]
	ldr	r3, [ip, #28]
	str	r8, [ip, #12]
	eor	r3, r3, lr
	eors	r3, r3, r0
	str	r3, [ip, #28]
	ldr	r3, [ip, #0]
	eors	r5, r5, r3
	eor	r5, r5, fp
	eors	r5, r5, r2
	eors	r5, r5, r0
	ldr	r0, [ip, #128]
	str	r5, [ip, #0]
	eors	r3, r3, r0
	vmov	r0, s2
	eors	r0, r0, r3
	vmov	r2, s1
	eors	r0, r0, r2
	eors	r0, r0, r4
	eor	r0, r0, fp
	str	r0, [ip, #56]
	vmov	r0, s11
	eors	r0, r0, r3
	vmov	r2, s14
	eors	r2, r2, r0
	eor	r9, r9, r0
	str	r3, [ip, #128]
	eors	r1, r1, r3
	vmov	r0, s3
	eors	r0, r0, r1
	str	r0, [ip, #8]
	vmov	r0, s0
	eors	r0, r0, r1
	str	r2, [ip, #40]
	str	r9, [ip, #32]
	str	r0, [ip, #16]
	add	ip, ip, #192
	ldr	r5, [ip, #180]
	ldr	r6, [ip, #184]
	ldr	r0, [ip, #188]
	ldr	r7, [ip, #152]
	ldr	r8, [ip, #156]
	ldr	r9, [ip, #160]
	vmov	s1, r7
	vmov	s4, r0
	ldr	r1, [ip, #140]
	ldr	r10, [ip, #4]
	ldr	fp, [ip, #8]
	ldr	r7, [ip, #28]
	vmov	s2, fp
	vmov	s0, r9
	ldr	lr, [ip, #56]
	ldr	r2, [ip, #36]
	ldr	fp, [ip, #40]
	ldr	r9, [ip, #20]
	ldr	r3, [ip, #172]
	vmov	s3, fp
	eor	r6, lr, r6
	vmov	s14, r6
	str	r6, [ip, #184]
	ldr	r4, [ip, #16]
	eor	r8, r7, r8
	ldr	fp, [ip, #44]
	ldr	r0, [ip, #48]
	eor	fp, r3, fp
	vmov	s5, r0
	ldr	r0, [ip, #52]
	vmov	s7, r8
	eors	r0, r0, r5
	vmov	s6, r3
	eor	lr, fp, r6
	vmov	s11, lr
	str	r0, [ip, #180]
	ldr	r7, [ip, #144]
	ldr	r3, [ip, #148]
	str	r8, [ip, #156]
	eors	r4, r4, r7
	eor	r7, r7, fp
	vmov	s8, r7
	str	r4, [ip, #144]
	str	fp, [ip, #172]
	eor	r3, r3, r9
	eor	r7, r1, r4
	ldr	lr, [ip, #12]
	vmov	s9, r7
	eor	r1, r1, lr
	ldr	r8, [ip, #132]
	ldr	r7, [ip, #164]
	vmov	lr, s4
	str	r1, [ip, #140]
	vmov	s4, r3
	str	r3, [ip, #148]
	eor	fp, fp, r1
	eor	r1, lr, r1
	eor	r10, r10, r8
	eors	r7, r7, r2
	eors	r5, r5, r7
	eor	r8, r8, r7
	eors	r5, r5, r3
	eor	r2, r4, r10
	vmov	s10, r5
	eors	r4, r4, r0
	eors	r1, r1, r6
	ldr	r6, [ip, #60]
	vmov	s13, fp
	eor	r6, r6, lr
	eor	r4, fp, r4
	str	r7, [ip, #164]
	vmov	lr, s7
	ldr	r5, [ip, #0]
	ldr	fp, [ip, #136]
	eor	r9, r9, r2
	str	r10, [ip, #132]
	eor	r8, r8, r6
	vmov	s12, r4
	eor	r3, r7, lr
	str	r6, [ip, #188]
	eor	r1, r1, r10
	vmov	r4, s2
	eor	fp, r4, fp
	eors	r4, r4, r6
	vmov	s2, fp
	eors	r1, r1, r3
	str	r1, [ip, #60]
	eor	lr, r5, lr
	str	fp, [ip, #136]
	eor	lr, lr, r10
	ldr	r10, [ip, #168]
	eors	r4, r4, r0
	vmov	r1, s3
	eor	r10, r1, r10
	eor	r0, r10, r0
	vmov	r1, s6
	eor	r1, r1, r10
	eor	r9, r9, r0
	vmov	s6, r2
	str	r10, [ip, #168]
	eors	r1, r1, r2
	str	r9, [ip, #20]
	vmov	r2, s11
	eor	r8, r8, r0
	vmov	r0, s1
	eor	r9, r0, r3
	eor	r9, r9, fp
	vmov	fp, s4
	eor	r9, r9, r2
	ldr	r2, [ip, #24]
	eor	r3, fp, r3
	eors	r2, r2, r0
	ldr	r0, [ip, #28]
	str	r9, [ip, #24]
	eor	r0, r0, r10
	str	r2, [ip, #152]
	eors	r0, r0, r7
	ldr	r7, [ip, #128]
	vmov	r9, s14
	eors	r5, r5, r7
	ldr	r7, [ip, #56]
	eor	r9, r9, r3
	eors	r4, r4, r3
	eors	r7, r7, r5
	vmov	s1, r9
	eor	r1, r1, r9
	ldr	r9, [ip, #32]
	str	r5, [ip, #128]
	str	r1, [ip, #44]
	eor	fp, fp, r5
	vmov	s4, r7
	vmov	r7, s5
	eors	r5, r5, r2
	vmov	r1, s13
	eors	r0, r0, r1
	eor	r8, r8, r5
	str	r8, [ip, #4]
	vmov	r8, s0
	eor	r9, r8, r9
	eor	r2, r2, r9
	eors	r6, r6, r2
	str	r9, [ip, #160]
	eors	r0, r0, r6
	str	r0, [ip, #28]
	vmov	r0, s12
	eor	r9, r7, r9
	eor	r9, r9, r0
	str	r9, [ip, #48]
	ldr	r9, [ip, #176]
	eor	r9, r9, r7
	eor	r8, r8, r9
	eor	r8, r8, r3
	eor	r10, r10, r9
	str	r9, [ip, #176]
	eor	r1, r1, r10
	eor	lr, lr, r10
	vmov	r3, s8
	eors	r4, r4, r1
	eor	lr, lr, r2
	eor	r3, r3, r10
	eor	r3, r3, fp
	str	r3, [ip, #16]
	str	r4, [ip, #8]
	ldr	r3, [ip, #36]
	eor	r8, r8, r5
	eor	r8, r8, r0
	vmov	r0, s9
	str	r8, [ip, #32]
	eors	r3, r3, r2
	vmov	r2, s6
	eors	r3, r3, r2
	vmov	r2, s2
	eor	r0, r0, r10
	eors	r1, r1, r2
	eors	r2, r2, r6
	eors	r0, r0, r2
	eors	r3, r3, r1
	str	r3, [ip, #36]
	vmov	r3, s10
	eors	r3, r3, r1
	str	r3, [ip, #52]
	vmov	r1, s4
	eors	r1, r1, r2
	str	r1, [ip, #56]
	vmov	r1, s1
	eors	r0, r0, r1
	str	r0, [ip, #12]
	vmov	r0, s11
	vmov	r1, s3
	eors	r1, r1, r6
	eor	lr, lr, r0
	str	lr, [ip, #0]
	eors	r1, r1, r0
	eor	r1, r1, fp
	str	r1, [ip, #40]
	add	ip, ip, #64
	ldr	r6, [ip, #180]
	ldr	r7, [ip, #184]
	ldr	r8, [ip, #188]
	ldr	r4, [ip, #56]
	ldr	r5, [ip, #60]
	eors	r7, r7, r4
	eor	r5, r5, r8
	ldr	r3, [ip, #52]
	ldr	r9, [ip, #20]
	ldr	r10, [ip, #24]
	ldr	fp, [ip, #28]
	ldr	lr, [ip, #32]
	eors	r3, r3, r6
	vmov	s0, r9
	ldr	r9, [ip, #36]
	ldr	r0, [ip, #40]
	ldr	r1, [ip, #44]
	ldr	r2, [ip, #48]
	vmov	s1, r9
	ldr	r9, [ip, #8]
	vmov	s5, fp
	vmov	s2, r9
	vmov	s4, r6
	ldr	r9, [ip, #160]
	ldr	r6, [ip, #172]
	ldr	fp, [ip, #176]
	eor	lr, lr, r9
	eor	fp, r2, fp
	eors	r1, r1, r6
	eor	r9, r9, fp
	vmov	s11, r9
	str	r3, [ip, #180]
	vmov	s3, r3
	ldr	r3, [ip, #156]
	str	fp, [ip, #176]
	vmov	s6, lr
	str	lr, [ip, #160]
	ldr	r2, [ip, #0]
	str	r1, [ip, #172]
	ldr	lr, [ip, #148]
	vmov	s7, r5
	str	r5, [ip, #188]
	ldr	r5, [ip, #152]
	vmov	s9, r7
	eor	r10, r5, r10
	eors	r5, r5, r1
	eors	r5, r5, r7
	str	r7, [ip, #184]
	vmov	s12, r5
	str	r10, [ip, #152]
	vmov	s8, r10
	eor	r10, r0, r1
	vmov	s10, r10
	vmov	r10, s5
	eor	r3, r3, r10
	vmov	r10, s0
	eor	lr, r10, lr
	ldr	r4, [ip, #140]
	ldr	r7, [ip, #144]
	str	lr, [ip, #148]
	str	r3, [ip, #156]
	vmov	r5, s4
	ldr	r10, [ip, #164]
	vmov	r9, s1
	eor	r10, r10, r9
	eor	r5, r5, r10
	eor	r5, r5, lr
	vmov	s4, r5
	vmov	s13, lr
	ldr	r5, [ip, #12]
	ldr	lr, [ip, #168]
	eors	r5, r5, r4
	eor	r0, r0, lr
	eors	r6, r6, r0
	eor	fp, r0, fp
	ldr	lr, [ip, #16]
	vmov	s1, r6
	eor	lr, lr, r7
	eor	r6, r2, r3
	str	r10, [ip, #164]
	eor	r3, r10, r3
	eor	r8, r8, r5
	str	r5, [ip, #140]
	eors	r5, r5, r1
	eor	r10, r0, r10
	vmov	s15, r10
	eor	r4, r4, fp
	eor	r1, r1, fp
	str	r0, [ip, #168]
	eor	fp, fp, r5
	vmov	s14, r5
	vmov	r5, s12
	eor	r8, r8, r3
	vmov	s12, r8
	str	lr, [ip, #144]
	eor	r9, r9, lr
	eors	r5, r5, r3
	vmov	r8, s13
	eor	r3, r8, r3
	vmov	r10, s11
	eor	r10, r10, r3
	vmov	s11, r10
	vmov	r10, s0
	eor	r10, r10, r0
	ldr	r0, [ip, #128]
	vmov	s0, r10
	eors	r2, r2, r0
	eor	r8, r8, r2
	vmov	r0, s10
	eor	r7, r7, r8
	eors	r7, r7, r1
	vmov	s10, r1
	str	r7, [ip, #16]
	ldr	r10, [ip, #132]
	str	r2, [ip, #128]
	vmov	r7, s3
	eor	r0, r0, r8
	eor	r8, lr, r7
	vmov	r1, s7
	vmov	s3, r0
	eor	lr, lr, r3
	vmov	r0, s2
	eors	r3, r3, r0
	eors	r7, r7, r1
	eor	r3, r3, fp
	eors	r3, r3, r7
	str	r3, [ip, #8]
	ldr	r3, [ip, #136]
	eor	r7, r10, r7
	eors	r0, r0, r3
	eors	r5, r5, r0
	str	r5, [ip, #24]
	eors	r4, r4, r0
	vmov	r3, s4
	eor	fp, r0, fp
	eor	r3, r3, fp
	str	r3, [ip, #52]
	vmov	s4, fp
	ldr	fp, [ip, #56]
	str	r0, [ip, #136]
	eor	fp, fp, r2
	eor	fp, fp, r0
	vmov	s2, lr
	vmov	r3, s8
	eor	r4, r4, lr
	vmov	r5, s6
	eor	lr, r3, r5
	eors	r3, r3, r2
	ldr	r0, [ip, #48]
	eor	r1, r1, lr
	eor	fp, fp, r1
	eors	r0, r0, r5
	ldr	r5, [ip, #4]
	eor	r9, r9, lr
	eor	r5, r5, r10
	eor	r6, r6, lr
	str	fp, [ip, #56]
	eors	r7, r7, r3
	vmov	r2, s15
	eors	r7, r7, r2
	str	r7, [ip, #4]
	vmov	r7, s0
	eors	r7, r7, r5
	eor	r7, r7, r8
	str	r7, [ip, #20]
	vmov	r7, s14
	eor	r8, r7, r8
	vmov	r10, s11
	eor	r0, r0, r8
	str	r0, [ip, #48]
	eor	r10, r10, r8
	eor	r10, r10, r3
	vmov	r0, s5
	eors	r0, r0, r7
	eors	r0, r0, r1
	eors	r0, r0, r2
	str	r0, [ip, #28]
	vmov	r0, s9
	eors	r1, r1, r0
	eors	r4, r4, r1
	vmov	r2, s3
	eors	r2, r2, r1
	str	r2, [ip, #40]
	eors	r0, r0, r5
	vmov	r2, s12
	eors	r2, r2, r0
	str	r5, [ip, #132]
	str	r10, [ip, #32]
	str	r4, [ip, #12]
	eor	r9, r9, r5
	vmov	r1, s4
	eor	r9, r9, r1
	vmov	r1, s10
	eors	r6, r6, r0
	eors	r6, r6, r1
	vmov	r1, s1
	eors	r1, r1, r0
	vmov	r0, s2
	eors	r1, r1, r0
	str	r9, [ip, #36]
	str	r6, [ip, #0]
	str	r2, [ip, #60]
	str	r1, [ip, #44]
	add	ip, ip, #192
	ldr	r4, [ip, #36]
	ldr	r5, [ip, #40]
	ldr	r6, [ip, #44]
	ldr	r7, [ip, #48]
	ldr	r8, [ip, #52]
	ldr	r9, [ip, #56]
	ldr	r10, [ip, #60]
	ldr	r3, [ip, #156]
	ldr	r1, [ip, #24]
	vmov	s0, r3
	ldr	fp, [ip, #168]
	ldr	lr, [ip, #148]
	ldr	r2, [ip, #152]
	eor	fp, fp, r5
	ldr	r5, [ip, #144]
	vmov	s3, r9
	ldr	r0, [ip, #188]
	eors	r1, r1, r2
	str	fp, [ip, #168]
	ldr	r9, [ip, #180]
	eor	r0, r10, r0
	str	r1, [ip, #152]
	vmov	s2, r6
	eor	r9, r8, r9
	vmov	s5, r5
	ldr	r6, [ip, #176]
	ldr	r3, [ip, #160]
	str	r0, [ip, #188]
	str	r9, [ip, #180]
	ldr	r8, [ip, #132]
	vmov	s7, r1
	vmov	s1, r3
	ldr	r3, [ip, #164]
	vmov	s8, r9
	ldr	r5, [ip, #20]
	eors	r6, r6, r7
	eors	r4, r4, r3
	eor	r5, lr, r5
	eors	r3, r3, r1
	str	r6, [ip, #176]
	eor	lr, lr, fp
	vmov	s6, r5
	eor	lr, lr, r9
	ldr	r9, [ip, #8]
	ldr	r7, [ip, #12]
	ldr	r1, [ip, #4]
	vmov	s11, r6
	eor	r8, r8, r1
	eor	lr, lr, r8
	eor	r1, r1, fp
	str	lr, [ip, #20]
	vmov	s4, r4
	str	r5, [ip, #148]
	str	r4, [ip, #164]
	ldr	lr, [ip, #136]
	ldr	r4, [ip, #140]
	str	r8, [ip, #132]
	eors	r4, r4, r7
	ldr	r5, [ip, #0]
	str	r4, [ip, #140]
	vmov	s10, r4
	eor	lr, r9, lr
	eor	r10, r10, r4
	eor	r3, r3, lr
	eor	r7, r7, fp
	eor	r10, r10, r8
	str	lr, [ip, #136]
	vmov	r4, s3
	eors	r7, r7, r6
	vmov	s12, r7
	vmov	s9, r10
	eor	r3, r3, r8
	vmov	s3, r3
	vmov	r6, s2
	vmov	r7, s4
	eors	r1, r1, r7
	ldr	r3, [ip, #172]
	eor	r9, r9, r0
	ldr	r10, [ip, #184]
	eors	r3, r3, r6
	eor	r10, r10, r4
	eor	r4, r4, lr
	str	r10, [ip, #184]
	eor	r6, r6, r10
	eor	r6, r6, r8
	str	r3, [ip, #172]
	eors	r2, r2, r3
	vmov	s13, r3
	vmov	s2, r6
	eors	r1, r1, r0
	eor	fp, fp, r3
	vmov	r3, s7
	vmov	r6, s6
	eors	r2, r2, r7
	vmov	r8, s5
	eor	r2, r2, r10
	eor	r2, r2, lr
	str	r2, [ip, #24]
	ldr	r2, [ip, #128]
	eors	r2, r2, r5
	eors	r4, r4, r2
	str	r2, [ip, #128]
	vmov	r5, s8
	eor	r9, r9, r5
	eors	r5, r5, r3
	eors	r1, r1, r5
	str	r1, [ip, #4]
	ldr	r1, [ip, #16]
	vmov	s5, r5
	ldr	r5, [ip, #52]
	eor	r1, r1, r8
	str	r1, [ip, #144]
	eors	r5, r5, r6
	eor	r5, r5, lr
	eor	r8, r8, r2
	eors	r2, r2, r6
	vmov	r6, s1
	ldr	lr, [ip, #32]
	eor	lr, lr, r6
	eor	r3, r3, lr
	eor	r10, r10, r3
	vmov	s7, r10
	eors	r4, r4, r3
	eor	r3, r0, r10
	ldr	r10, [ip, #40]
	str	r4, [ip, #56]
	eor	r10, r10, r3
	eor	r10, r10, r2
	vmov	r4, s12
	eors	r4, r4, r3
	str	lr, [ip, #160]
	str	r10, [ip, #40]
	vmov	r3, s11
	eor	r10, r3, fp
	eor	r8, r8, r10
	eor	fp, r7, fp
	str	r8, [ip, #16]
	vmov	r8, s3
	eor	r9, r9, r10
	eor	r8, r8, r10
	vmov	s3, r10
	vmov	r10, s10
	eor	fp, r10, fp
	eor	r5, r5, fp
	eor	r10, r10, r1
	str	r5, [ip, #52]
	eor	r8, r8, r10
	str	r8, [ip, #36]
	vmov	r8, s13
	ldr	r5, [ip, #48]
	eor	r8, r8, r10
	eor	r5, r5, lr
	vmov	r10, s9
	eor	r5, r5, r8
	str	r5, [ip, #48]
	vmov	r5, s0
	eor	lr, r5, lr
	eor	lr, lr, r0
	ldr	r0, [ip, #28]
	eor	lr, lr, fp
	eors	r5, r5, r0
	eors	r6, r6, r5
	str	lr, [ip, #28]
	eors	r6, r6, r3
	vmov	r3, s5
	vmov	r0, s6
	eors	r7, r7, r5
	eors	r0, r0, r7
	eors	r6, r6, r3
	eor	r10, r10, r7
	str	r5, [ip, #156]
	eors	r1, r1, r0
	eors	r6, r6, r2
	eors	r4, r4, r1
	eor	r6, r6, r8
	eor	r9, r9, r0
	vmov	r0, s2
	str	r9, [ip, #8]
	str	r10, [ip, #60]
	eors	r0, r0, r1
	str	r0, [ip, #44]
	vmov	r1, s3
	ldr	r0, [ip, #0]
	str	r6, [ip, #32]
	str	r4, [ip, #12]
	eors	r0, r0, r5
	eors	r0, r0, r1
	vmov	r1, s7
	eors	r0, r0, r1
	str	r0, [ip, #0]
	add	ip, ip, #64
	ldr	r0, [ip, #12]
	ldr	r10, [ip, #52]
	ldr	fp, [ip, #56]
	ldr	lr, [ip, #60]
	ldr	r6, [ip, #144]
	vmov	s0, r0
	ldr	r0, [ip, #148]
	ldr	r1, [ip, #152]
	ldr	r2, [ip, #20]
	ldr	r3, [ip, #24]
	vmov	s1, r6
	eors	r3, r3, r1
	ldr	r5, [ip, #164]
	vmov	s2, r10
	ldr	r10, [ip, #160]
	vmov	s3, r5
	ldr	r4, [ip, #188]
	vmov	s4, r10
	eor	r4, lr, r4
	eors	r2, r2, r0
	ldr	r10, [ip, #184]
	ldr	r7, [ip, #40]
	ldr	r8, [ip, #44]
	ldr	r9, [ip, #48]
	ldr	r5, [ip, #172]
	eor	r10, r10, fp
	eor	r5, r8, r5
	vmov	s5, r0
	eor	r8, r7, r2
	eor	r0, r9, r5
	ldr	r6, [ip, #156]
	ldr	lr, [ip, #28]
	str	r4, [ip, #188]
	eor	lr, lr, r6
	str	r10, [ip, #184]
	str	r5, [ip, #172]
	str	r2, [ip, #148]
	str	r3, [ip, #152]
	vmov	s6, r3
	eors	r1, r1, r5
	str	lr, [ip, #156]
	eor	r8, r8, r4
	vmov	r9, s4
	ldr	r3, [ip, #32]
	vmov	s8, lr
	eor	r3, r3, r9
	eor	r9, r9, r5
	eors	r0, r0, r3
	vmov	s4, r9
	str	r3, [ip, #160]
	eors	r6, r6, r3
	eor	fp, fp, r3
	eor	r3, r3, r10
	eor	r8, r8, r3
	vmov	s10, r3
	vmov	s9, r8
	vmov	s7, r0
	vmov	r9, s2
	eor	r0, r9, r2
	eor	r2, r2, lr
	ldr	lr, [ip, #168]
	vmov	r3, s1
	eor	lr, lr, r7
	ldr	r7, [ip, #4]
	ldr	r8, [ip, #8]
	vmov	s11, r7
	ldr	r7, [ip, #16]
	eor	r5, lr, r5
	eors	r7, r7, r3
	ldr	r3, [ip, #136]
	str	lr, [ip, #168]
	eor	r3, r8, r3
	eor	fp, fp, r3
	vmov	s12, fp
	str	r7, [ip, #144]
	str	r3, [ip, #136]
	eors	r1, r1, r3
	eors	r3, r3, r5
	vmov	r8, s3
	ldr	fp, [ip, #36]
	vmov	s2, r3
	eor	fp, fp, r8
	eor	r10, fp, r10
	eor	r1, r1, r10
	vmov	s13, r10
	str	r1, [ip, #24]
	str	fp, [ip, #164]
	eor	r4, fp, r4
	vmov	r1, s0
	ldr	r10, [ip, #140]
	eor	r10, r1, r10
	eor	fp, fp, r10
	eor	r0, r0, fp
	eors	r0, r0, r3
	str	r0, [ip, #52]
	ldr	r0, [ip, #180]
	eor	r6, r6, r10
	eor	r0, r0, r9
	str	r10, [ip, #140]
	eors	r6, r6, r5
	eors	r6, r6, r4
	str	r6, [ip, #28]
	eor	r10, r10, r7
	vmov	r6, s7
	eors	r7, r7, r2
	eor	r1, r1, lr
	eors	r2, r2, r0
	str	r0, [ip, #180]
	eor	r0, lr, r0
	ldr	lr, [ip, #8]
	eors	r1, r1, r4
	eor	lr, lr, r4
	eor	r6, r6, r10
	ldr	r9, [ip, #48]
	str	r6, [ip, #48]
	ldr	r6, [ip, #176]
	eors	r1, r1, r7
	eor	r6, r6, r9
	str	r6, [ip, #176]
	ldr	r9, [ip, #0]
	vmov	s0, r2
	eor	lr, lr, r2
	vmov	s7, r7
	vmov	r2, s11
	vmov	r3, s6
	eor	r7, r2, r3
	eors	r7, r7, r4
	eors	r7, r7, r0
	str	r7, [ip, #4]
	vmov	r4, s8
	eor	r7, r9, r4
	eors	r7, r7, r5
	eors	r5, r5, r6
	eor	lr, lr, r5
	ldr	r9, [ip, #60]
	str	lr, [ip, #8]
	eor	r9, r9, r4
	eors	r6, r6, r3
	vmov	r4, s10
	eors	r4, r4, r6
	eors	r1, r1, r4
	str	r1, [ip, #12]
	eors	r7, r7, r4
	ldr	r1, [ip, #0]
	ldr	r4, [ip, #132]
	eor	r6, r6, r10
	eors	r4, r4, r2
	eor	r9, r9, r4
	eor	r8, r8, r4
	eor	r9, r9, fp
	vmov	r2, s5
	eors	r2, r2, r4
	eors	r2, r2, r0
	str	r2, [ip, #20]
	ldr	r0, [ip, #44]
	str	r7, [ip, #0]
	str	r4, [ip, #132]
	str	r9, [ip, #60]
	eors	r0, r0, r4
	vmov	r2, s7
	eors	r0, r0, r2
	vmov	r2, s13
	eors	r0, r0, r2
	str	r0, [ip, #44]
	eor	r8, r8, r6
	vmov	r0, s2
	eor	r8, r8, r0
	ldr	r0, [ip, #128]
	str	r8, [ip, #36]
	eors	r1, r1, r0
	vmov	r0, s4
	vmov	r2, s1
	eors	r2, r2, r1
	eors	r2, r2, r5
	str	r1, [ip, #128]
	eors	r3, r3, r1
	eors	r0, r0, r1
	vmov	r1, s0
	eors	r0, r0, r1
	eors	r0, r0, r6
	str	r0, [ip, #32]
	vmov	r0, s9
	eors	r0, r0, r3
	str	r0, [ip, #40]
	vmov	r0, s12
	eors	r0, r0, r3
	str	r2, [ip, #16]
	str	r0, [ip, #56]
	add	ip, ip, #192
	ldr	r0, [ip, #32]
	ldr	r1, [ip, #160]
	ldr	lr, [ip, #164]
	eors	r1, r1, r0
	ldr	r0, [ip, #36]
	ldr	r2, [ip, #28]
	ldr	r3, [ip, #156]
	eor	lr, lr, r0
	eors	r3, r3, r2
	eor	r4, r3, r1
	vmov	s1, r3
	ldr	r5, [ip, #16]
	ldr	r6, [ip, #144]
	ldr	r10, [ip, #152]
	eors	r6, r6, r5
	ldr	fp, [ip, #24]
	ldr	r8, [ip, #172]
	eor	r10, r10, fp
	ldr	r7, [ip, #44]
	ldr	fp, [ip, #168]
	eor	r8, r8, r7
	eor	r9, r6, r8
	vmov	s0, r8
	ldr	r8, [ip, #40]
	eor	r4, r4, r9
	eor	fp, fp, r8
	ldr	r3, [ip, #188]
	ldr	r7, [ip, #60]
	eor	r8, fp, lr
	eors	r3, r3, r7
	vmov	s2, lr
	eor	r7, r3, r8
	vmov	s3, r3
	ldr	lr, [ip, #140]
	ldr	r3, [ip, #12]
	vmov	s4, r7
	eor	lr, lr, r3
	eor	r3, lr, r7
	eor	r7, r10, r3
	eors	r4, r4, r7
	eors	r4, r4, r2
	str	r4, [ip, #28]
	ldr	r4, [ip, #132]
	ldr	r2, [ip, #4]
	vmov	s5, r3
	eors	r4, r4, r2
	eor	r3, r6, r4
	eor	r8, r8, r3
	vmov	s8, r6
	ldr	r3, [ip, #48]
	ldr	r2, [ip, #176]
	vmov	s6, r7
	eors	r2, r2, r3
	vmov	s7, r10
	eor	r7, r2, r10
	ldr	r10, [ip, #136]
	ldr	r6, [ip, #8]
	vmov	s11, r1
	eor	r10, r10, r6
	eor	r6, r10, r7
	vmov	s9, r10
	eor	r10, lr, r6
	eor	r10, r10, r8
	eor	r10, r10, r0
	str	r10, [ip, #36]
	ldr	r10, [ip, #184]
	ldr	r0, [ip, #56]
	vmov	s10, r8
	eor	r10, r10, r0
	eor	r8, r1, r10
	eor	r1, lr, r9
	eor	r1, r1, r8
	eors	r1, r1, r3
	str	r1, [ip, #48]
	eor	r6, r8, r6
	ldr	r1, [ip, #0]
	ldr	r3, [ip, #128]
	eor	r7, r7, r9
	eors	r3, r3, r1
	eors	r7, r7, r3
	eor	r7, fp, r7
	eors	r5, r5, r7
	str	r5, [ip, #16]
	vmov	s12, r7
	ldr	r7, [ip, #52]
	ldr	r1, [ip, #180]
	eor	r5, r3, r6
	eors	r1, r1, r7
	vmov	r7, s3
	vmov	s13, r6
	eor	r6, r1, r7
	eors	r6, r6, r5
	eors	r6, r6, r0
	vmov	r0, s2
	str	r6, [ip, #56]
	str	r0, [ip, #164]
	str	r7, [ip, #188]
	str	r2, [ip, #176]
	vmov	s2, r10
	eor	r0, r0, r10
	vmov	r10, s1
	eor	r6, r2, r4
	eor	r6, r6, r10
	eor	r6, r6, lr
	vmov	s14, lr
	eors	r6, r6, r0
	ldr	lr, [ip, #60]
	str	r10, [ip, #156]
	eor	r6, r6, lr
	str	r6, [ip, #60]
	vmov	r6, s9
	str	r3, [ip, #128]
	ldr	r7, [ip, #20]
	ldr	lr, [ip, #148]
	str	r6, [ip, #136]
	eor	lr, lr, r7
	eor	r7, lr, r10
	vmov	r10, s10
	eor	r8, r7, r8
	eor	r8, r8, r10
	ldr	r10, [ip, #44]
	str	fp, [ip, #168]
	eor	r8, r8, r10
	str	r8, [ip, #44]
	vmov	r8, s8
	eor	r10, r8, r7
	vmov	r8, s4
	eor	r10, r10, r8
	eor	r10, r10, r5
	ldr	r5, [ip, #12]
	str	lr, [ip, #148]
	eor	r10, r10, r5
	eor	r5, r6, r7
	eor	r5, r5, r9
	eors	r5, r5, r0
	ldr	r0, [ip, #24]
	str	r10, [ip, #12]
	eors	r5, r5, r0
	str	r5, [ip, #24]
	vmov	r0, s6
	ldr	r5, [ip, #4]
	ldr	r9, [ip, #8]
	eors	r0, r0, r1
	eors	r0, r0, r5
	str	r0, [ip, #4]
	vmov	r0, s0
	vmov	r5, s5
	eors	r6, r6, r5
	eors	r7, r7, r1
	eors	r3, r3, r0
	eors	r2, r2, r6
	eors	r2, r2, r3
	eor	r5, r4, r7
	eors	r2, r2, r5
	eor	r2, r2, r9
	str	r2, [ip, #8]
	vmov	r2, s1
	eor	r2, fp, r2
	eors	r2, r2, r0
	vmov	r9, s13
	eor	r2, r2, r9
	ldr	r9, [ip, #0]
	str	r0, [ip, #172]
	eor	r2, r2, r9
	str	r2, [ip, #0]
	vmov	r2, s11
	vmov	r9, s14
	str	r2, [ip, #160]
	eor	r2, r9, r2
	eors	r2, r2, r7
	vmov	r7, s12
	eors	r2, r2, r7
	ldr	r7, [ip, #32]
	str	r9, [ip, #140]
	vmov	r9, s2
	eors	r2, r2, r7
	str	r2, [ip, #32]
	vmov	r2, s7
	eor	r7, lr, r2
	eor	lr, lr, r0
	eor	r7, r7, r9
	eor	r7, r7, r8
	eors	r7, r7, r3
	ldr	r3, [ip, #40]
	str	r2, [ip, #152]
	eors	r7, r7, r3
	vmov	r2, s8
	str	r4, [ip, #132]
	str	r7, [ip, #40]
	str	r2, [ip, #144]
	str	r9, [ip, #184]
	eor	lr, lr, r6
	ldr	r0, [ip, #52]
	eor	fp, fp, r5
	eor	lr, lr, r0
	ldr	r0, [ip, #20]
	str	lr, [ip, #52]
	eor	fp, fp, r0
	str	r1, [ip, #180]
	str	fp, [ip, #20]
	add	ip, ip, #64
	ldr	r9, [ip, #40]
	ldr	r10, [ip, #44]
	ldr	fp, [ip, #48]
	ldr	lr, [ip, #52]
	vmov	s0, r10
	ldr	r2, [ip, #176]
	ldr	r6, [ip, #180]
	ldr	r5, [ip, #184]
	eor	r6, r6, lr
	ldr	r10, [ip, #56]
	vmov	s2, r9
	eor	r5, r5, r10
	ldr	r9, [ip, #60]
	eor	r2, r2, fp
	vmov	s4, r9
	ldr	r3, [ip, #160]
	ldr	r4, [ip, #164]
	ldr	r10, [ip, #168]
	ldr	r8, [ip, #36]
	ldr	r7, [ip, #32]
	eor	r4, r4, r8
	eors	r3, r3, r7
	ldr	r1, [ip, #152]
	ldr	r8, [ip, #24]
	ldr	r0, [ip, #148]
	eor	r1, r1, r8
	ldr	r7, [ip, #8]
	str	r4, [ip, #164]
	vmov	s3, r4
	ldr	r4, [ip, #20]
	vmov	s1, r3
	eors	r0, r0, r4
	str	r3, [ip, #160]
	ldr	r4, [ip, #136]
	ldr	r9, [ip, #140]
	eors	r4, r4, r7
	ldr	r3, [ip, #12]
	eor	r8, r0, r1
	eor	r9, r9, r3
	eor	fp, r6, r1
	eor	fp, fp, r9
	ldr	r7, [ip, #0]
	vmov	s5, r8
	vmov	s6, r7
	vmov	r7, s2
	eor	r10, r10, r7
	vmov	s8, fp
	str	r0, [ip, #148]
	str	r1, [ip, #152]
	str	r9, [ip, #140]
	str	r4, [ip, #136]
	ldr	r3, [ip, #132]
	ldr	r8, [ip, #4]
	str	r2, [ip, #176]
	eor	r3, r3, r8
	str	r6, [ip, #180]
	vmov	s7, r6
	str	r10, [ip, #168]
	str	r5, [ip, #184]
	vmov	lr, s4
	ldr	r7, [ip, #188]
	ldr	fp, [ip, #156]
	eor	r7, r7, lr
	ldr	r6, [ip, #28]
	str	r7, [ip, #188]
	eor	fp, fp, r6
	eor	r6, r10, fp
	vmov	s9, r6
	vmov	r6, s3
	vmov	s10, r7
	eor	r7, fp, r6
	eor	r8, r10, r6
	eor	r7, r7, r9
	str	fp, [ip, #156]
	str	r3, [ip, #132]
	eors	r7, r7, r5
	vmov	s11, r5
	vmov	r6, s0
	ldr	r5, [ip, #172]
	eors	r5, r5, r6
	str	r5, [ip, #172]
	eor	r6, r5, r9
	vmov	s12, r5
	eor	r5, r3, r2
	eors	r7, r7, r5
	eor	r7, r7, lr
	eors	r2, r2, r1
	str	r7, [ip, #60]
	eor	r1, fp, r1
	eor	fp, r0, fp
	eor	r7, r10, r3
	vmov	s4, r5
	eor	r3, r3, r8
	vmov	lr, s10
	vmov	r5, s8
	eor	r8, lr, r8
	eors	r0, r0, r4
	eor	r5, r5, r8
	ldr	lr, [ip, #4]
	vmov	s8, r10
	eor	r5, r5, lr
	str	r5, [ip, #4]
	vmov	lr, s7
	eor	r10, lr, fp
	eor	r7, r7, r10
	ldr	lr, [ip, #20]
	ldr	r5, [ip, #16]
	eor	r7, r7, lr
	str	r7, [ip, #20]
	eor	r7, r8, r6
	eor	r10, r6, r10
	eors	r0, r0, r7
	ldr	lr, [ip, #52]
	vmov	s13, r3
	eor	r0, r0, lr
	vmov	lr, s3
	str	r0, [ip, #52]
	ldr	r0, [ip, #144]
	vmov	s3, fp
	eors	r0, r0, r5
	eor	lr, r0, lr
	eor	lr, lr, r4
	eor	lr, lr, fp
	str	r0, [ip, #144]
	eor	r9, r0, r9
	eor	fp, r4, r2
	eor	r9, r9, fp
	eor	r9, r9, r3
	ldr	r3, [ip, #36]
	ldr	r5, [ip, #28]
	eor	r9, r9, r3
	vmov	r3, s1
	str	r9, [ip, #36]
	eor	r9, r0, r3
	eor	r1, r1, r9
	eors	r1, r1, r7
	eors	r1, r1, r5
	vmov	s1, r6
	vmov	r7, s12
	str	r1, [ip, #28]
	eor	r3, r3, fp
	eors	r0, r0, r7
	vmov	r6, s11
	eors	r7, r7, r6
	vmov	r6, s9
	eors	r6, r6, r7
	vmov	r1, s6
	eors	r6, r6, r3
	eors	r6, r6, r1
	str	r6, [ip, #0]
	ldr	r5, [ip, #128]
	eor	lr, lr, r7
	eors	r5, r5, r1
	eor	r8, r5, r8
	ldr	r1, [ip, #24]
	vmov	r6, s7
	eor	lr, lr, r1
	vmov	r1, s8
	eors	r1, r1, r5
	eors	r2, r2, r1
	str	lr, [ip, #24]
	str	r5, [ip, #128]
	eors	r6, r6, r5
	vmov	r1, s10
	eors	r6, r6, r1
	vmov	r1, s5
	eor	r1, r1, r8
	vmov	r5, s4
	eor	r4, r4, r8
	eors	r4, r4, r5
	eor	r4, r4, r10
	eor	r10, r9, r10
	eors	r1, r1, r7
	vmov	r5, s2
	eors	r1, r1, r5
	str	r1, [ip, #40]
	ldr	r1, [ip, #8]
	eor	fp, fp, r8
	eors	r4, r4, r1
	eors	r0, r0, r2
	ldr	r1, [ip, #16]
	eor	r10, r10, r2
	eors	r0, r0, r1
	str	r0, [ip, #16]
	vmov	r0, s11
	eors	r6, r6, r0
	ldr	r1, [ip, #32]
	str	r4, [ip, #8]
	eor	r10, r10, r1
	eors	r6, r6, r3
	ldr	r1, [ip, #56]
	eor	r0, r0, r9
	eors	r6, r6, r1
	vmov	r2, s3
	eors	r2, r2, r0
	vmov	r1, s1
	eors	r1, r1, r0
	vmov	r0, s13
	str	r10, [ip, #32]
	str	r6, [ip, #56]
	eors	r0, r0, r2
	eor	fp, fp, r2
	vmov	r2, s0
	eors	r0, r0, r2
	str	r0, [ip, #44]
	ldr	r0, [ip, #12]
	eor	fp, fp, r0
	ldr	r0, [ip, #48]
	str	fp, [ip, #12]
	eors	r1, r1, r0
	str	r1, [ip, #48]
	add	ip, ip, #192
	ldr	r9, [ip, #176]
	ldr	r10, [ip, #180]
	ldr	fp, [ip, #184]
	ldr	lr, [ip, #188]
	vmov	s4, fp
	ldr	r3, [ip, #132]
	ldr	r2, [ip, #136]
	ldr	r0, [ip, #140]
	ldr	r1, [ip, #144]
	vmov	s5, r2
	ldr	fp, [ip, #48]
	ldr	r2, [ip, #52]
	ldr	r5, [ip, #160]
	eor	r9, fp, r9
	vmov	s2, r1
	ldr	r4, [ip, #156]
	ldr	r7, [ip, #168]
	ldr	r8, [ip, #172]
	vmov	s0, r0
	vmov	s3, r7
	str	r9, [ip, #176]
	ldr	r6, [ip, #60]
	eor	r2, r10, r2
	vmov	s12, r2
	str	r2, [ip, #180]
	ldr	r0, [ip, #24]
	eor	fp, r6, lr
	ldr	r1, [ip, #36]
	ldr	r2, [ip, #40]
	ldr	r7, [ip, #44]
	vmov	s7, r8
	str	fp, [ip, #188]
	eor	r7, r7, r8
	ldr	fp, [ip, #0]
	vmov	s1, r0
	vmov	s6, r7
	ldr	r8, [ip, #16]
	ldr	r0, [ip, #28]
	vmov	s9, fp
	eors	r4, r4, r0
	str	r7, [ip, #172]
	eor	fp, r5, r4
	ldr	r7, [ip, #20]
	vmov	s10, fp
	str	r4, [ip, #156]
	vmov	s8, r7
	ldr	fp, [ip, #164]
	ldr	r0, [ip, #4]
	ldr	r7, [ip, #8]
	eor	fp, fp, r1
	eors	r0, r0, r3
	vmov	s11, fp
	str	r0, [ip, #132]
	vmov	r1, s5
	eor	lr, lr, fp
	eor	r6, r6, lr
	str	fp, [ip, #164]
	vmov	fp, s4
	eors	r7, r7, r1
	ldr	r1, [ip, #56]
	str	r7, [ip, #136]
	eor	r1, r1, fp
	str	r1, [ip, #184]
	eor	fp, fp, r9
	vmov	s13, r1
	vmov	s4, fp
	vmov	fp, s3
	eor	r2, fp, r2
	eor	fp, fp, r1
	vmov	s3, fp
	ldr	r1, [ip, #12]
	vmov	fp, s2
	eor	r8, fp, r8
	vmov	fp, s0
	eor	r1, r1, fp
	eor	r10, r10, r1
	str	r2, [ip, #168]
	str	r8, [ip, #144]
	vmov	s0, r0
	eor	fp, fp, r4
	eors	r4, r4, r0
	vmov	r0, s7
	eor	r10, r10, r7
	eors	r0, r0, r4
	vmov	s7, r10
	eor	r10, r2, r9
	eor	fp, fp, r10
	vmov	s14, r10
	str	r1, [ip, #140]
	vmov	r10, s8
	eor	r9, r9, r1
	eor	r9, r9, lr
	eor	lr, r2, r6
	eor	r9, r9, r4
	eor	r3, r3, lr
	vmov	s15, lr
	vmov	lr, s12
	str	r9, [ip, #60]
	eor	r2, r10, r2
	ldr	r9, [ip, #32]
	eor	r2, r2, r8
	eor	r2, r2, lr
	eors	r2, r2, r4
	str	r2, [ip, #20]
	ldr	r2, [ip, #148]
	eor	r9, r9, r5
	str	r9, [ip, #160]
	ldr	r5, [ip, #128]
	eor	r10, r10, r2
	vmov	r2, s2
	str	r10, [ip, #148]
	eor	r2, r2, r10
	vmov	s2, r4
	eor	r6, r10, r6
	vmov	r4, s11
	eor	r4, r4, r10
	eors	r0, r0, r4
	vmov	r10, s1
	eor	r4, r8, r4
	vmov	s8, r0
	eor	r8, r8, r9
	vmov	r0, s6
	vmov	s1, r7
	eor	r9, r9, r7
	vmov	s11, r8
	eor	r8, r10, r0
	vmov	r0, s13
	eor	r8, r8, r0
	eor	r8, r8, r7
	eor	r8, r8, r4
	str	r8, [ip, #24]
	ldr	r8, [ip, #152]
	eor	r10, r10, r8
	vmov	r8, s9
	eor	r5, r8, r5
	vmov	r8, s5
	str	r10, [ip, #152]
	str	r5, [ip, #128]
	eor	r8, r8, r5
	vmov	s5, r10
	eor	r5, r10, r5
	vmov	r10, s3
	eor	r8, r8, lr
	eor	r7, r5, r6
	eors	r2, r2, r5
	eor	r8, r8, r6
	eor	fp, fp, r7
	eor	r5, lr, r5
	eor	r10, r10, r7
	vmov	r7, s4
	str	r10, [ip, #40]
	eors	r7, r7, r5
	eors	r5, r5, r1
	eors	r3, r3, r5
	str	r3, [ip, #4]
	vmov	r3, s11
	eors	r1, r1, r3
	eor	r7, r7, r9
	eors	r3, r3, r0
	str	r7, [ip, #56]
	vmov	r7, s8
	eor	fp, fp, r3
	str	fp, [ip, #12]
	vmov	fp, s2
	eors	r7, r7, r3
	vmov	r3, s6
	str	r7, [ip, #44]
	vmov	r7, s14
	eor	r10, r3, r7
	eor	r2, r2, r10
	str	r2, [ip, #16]
	eor	fp, r10, fp
	eor	r8, r8, fp
	vmov	r2, s7
	str	r8, [ip, #8]
	eors	r3, r3, r1
	eor	r2, r2, r10
	eors	r2, r2, r6
	str	r2, [ip, #52]
	vmov	r2, s10
	eor	r2, r2, r10
	eors	r2, r2, r4
	eors	r2, r2, r5
	vmov	r5, s0
	str	r2, [ip, #32]
	ldr	r2, [ip, #28]
	vmov	r4, s15
	eors	r2, r2, r3
	eors	r2, r2, r4
	str	r2, [ip, #28]
	vmov	r4, s5
	ldr	r2, [ip, #36]
	eors	r2, r2, r4
	eors	r2, r2, r7
	eors	r2, r2, r5
	vmov	r5, s1
	eors	r2, r2, r5
	eors	r2, r2, r1
	vmov	r1, s9
	str	r2, [ip, #36]
	eors	r1, r1, r4
	eors	r1, r1, r0
	eor	r1, r1, fp
	eor	r1, r1, r9
	str	r1, [ip, #0]
	ldr	r1, [ip, #48]
	eors	r1, r1, r0
	eor	r1, r1, lr
	eors	r1, r1, r3
	str	r1, [ip, #48]
	add	ip, ip, #64
	ldr	r8, [ip, #24]
	ldr	r5, [ip, #28]
	ldr	lr, [ip, #156]
	ldr	r3, [ip, #160]
	ldr	r2, [ip, #164]
	eor	lr, r5, lr
	vmov	s0, r3
	ldr	r3, [ip, #168]
	ldr	fp, [ip, #0]
	ldr	r5, [ip, #4]
	vmov	s1, r8
	vmov	s2, fp
	ldr	fp, [ip, #136]
	ldr	r4, [ip, #40]
	vmov	s3, fp
	eors	r4, r4, r3
	vmov	s6, r3
	ldr	r1, [ip, #12]
	ldr	r6, [ip, #16]
	ldr	r7, [ip, #20]
	ldr	r9, [ip, #144]
	ldr	r10, [ip, #148]
	eor	r6, r6, r9
	eor	r10, r7, r10
	eor	r9, r9, r10
	vmov	s4, r9
	eors	r7, r7, r4
	eors	r7, r7, r6
	vmov	s10, r7
	ldr	r8, [ip, #184]
	ldr	r0, [ip, #188]
	ldr	fp, [ip, #140]
	str	r6, [ip, #144]
	str	lr, [ip, #156]
	str	r10, [ip, #148]
	vmov	s5, r10
	ldr	r10, [ip, #180]
	ldr	r9, [ip, #48]
	ldr	r3, [ip, #176]
	vmov	s7, r10
	ldr	r10, [ip, #132]
	eor	r3, r3, r9
	eor	r9, r8, r3
	eor	r5, r5, r10
	vmov	s9, r9
	vmov	s8, r10
	ldr	r10, [ip, #36]
	eor	r8, fp, lr
	eor	fp, fp, r1
	eor	r2, r10, r2
	vmov	r1, s5
	str	r4, [ip, #168]
	str	r5, [ip, #132]
	str	r3, [ip, #176]
	eor	r9, r0, r3
	eors	r3, r3, r4
	eor	r8, r8, r3
	vmov	s5, r8
	eor	r8, lr, r5
	eors	r1, r1, r2
	str	r2, [ip, #164]
	eor	r2, r2, fp
	eor	r9, r9, r8
	str	fp, [ip, #140]
	eor	r9, r9, r2
	eors	r4, r4, r2
	ldr	r2, [ip, #60]
	str	r9, [ip, #60]
	eors	r2, r2, r0
	eors	r4, r4, r2
	str	r2, [ip, #188]
	eors	r2, r2, r1
	vmov	s11, r2
	vmov	s12, r4
	ldr	r9, [ip, #128]
	vmov	r0, s2
	eor	r9, r0, r9
	str	r9, [ip, #128]
	vmov	r7, s3
	ldr	r2, [ip, #8]
	vmov	r4, s1
	eors	r2, r2, r7
	eor	r7, r7, r9
	vmov	s3, r7
	ldr	r7, [ip, #152]
	str	r2, [ip, #136]
	eors	r7, r7, r4
	eor	r10, r10, r7
	eor	r10, r10, r5
	eor	r9, r7, r9
	vmov	r4, s4
	eor	r4, r4, r9
	vmov	s13, r4
	vmov	s4, r9
	str	r7, [ip, #152]
	ldr	r9, [ip, #32]
	vmov	s14, r2
	eors	r0, r0, r7
	vmov	r4, s0
	eor	r2, r4, fp
	eor	r4, r4, r9
	eor	r2, r2, lr
	eor	r5, r6, r1
	ldr	lr, [ip, #172]
	eors	r6, r6, r4
	eor	r1, lr, r1
	eor	r10, r10, r3
	eor	r1, r1, r8
	ldr	r9, [ip, #44]
	vmov	s0, r1
	eor	r9, r9, lr
	eor	r3, r9, r3
	vmov	lr, s13
	eor	lr, lr, r3
	str	lr, [ip, #16]
	ldr	lr, [ip, #28]
	str	r4, [ip, #160]
	vmov	r7, s14
	eor	lr, lr, r9
	eors	r4, r4, r7
	eor	r10, r10, r6
	str	r9, [ip, #172]
	eors	r2, r2, r3
	eor	lr, lr, r6
	vmov	r1, s12
	eor	lr, lr, r1
	str	lr, [ip, #28]
	vmov	s2, r6
	vmov	r6, s1
	eor	lr, fp, r7
	eor	r10, r10, lr
	str	r10, [ip, #36]
	vmov	r10, s7
	vmov	s1, r0
	ldr	r0, [ip, #48]
	eor	r6, r6, r9
	eor	r0, r0, r9
	vmov	r9, s11
	eor	r0, r0, fp
	eor	lr, r10, lr
	eor	fp, r3, r9
	vmov	s13, r3
	ldr	r3, [ip, #52]
	eor	lr, lr, fp
	eor	r3, r3, r10
	vmov	r10, s4
	eor	r9, r10, r9
	str	lr, [ip, #52]
	eor	r10, r3, r10
	eor	r2, r2, r10
	eors	r2, r2, r5
	str	r2, [ip, #32]
	vmov	r2, s8
	eor	r2, r2, r10
	eors	r2, r2, r1
	str	r2, [ip, #4]
	str	r3, [ip, #180]
	eors	r0, r0, r3
	vmov	lr, s10
	eor	r3, r3, r8
	eor	lr, lr, r3
	str	lr, [ip, #20]
	vmov	lr, s3
	eor	lr, lr, r3
	eor	lr, lr, fp
	vmov	r3, s9
	eor	r3, r3, r10
	str	lr, [ip, #8]
	eors	r3, r3, r4
	ldr	r1, [ip, #56]
	str	r3, [ip, #56]
	ldr	r2, [ip, #184]
	vmov	r3, s13
	eors	r2, r2, r1
	eors	r6, r6, r2
	eors	r6, r6, r7
	vmov	r1, s1
	eors	r6, r6, r5
	eors	r1, r1, r2
	eors	r1, r1, r3
	eor	r1, r1, r8
	eors	r1, r1, r4
	str	r1, [ip, #0]
	vmov	r1, s6
	eors	r1, r1, r2
	eor	r1, r1, r9
	str	r2, [ip, #184]
	vmov	r3, s2
	eors	r2, r2, r3
	vmov	r3, s5
	vmov	r4, s0
	eors	r0, r0, r2
	eors	r3, r3, r2
	eors	r4, r4, r2
	eor	r3, r3, r9
	str	r6, [ip, #24]
	str	r0, [ip, #48]
	str	r4, [ip, #44]
	str	r1, [ip, #40]
	str	r3, [ip, #12]
	add	ip, ip, #192
	ldr	r0, [ip, #184]
	ldr	r1, [ip, #56]
	ldr	r3, [ip, #168]
	eors	r0, r0, r1
	ldr	r2, [ip, #40]
	str	r0, [ip, #184]
	eors	r3, r3, r2
	ldr	r5, [ip, #152]
	ldr	r7, [ip, #156]
	ldr	r4, [ip, #24]
	ldr	r8, [ip, #28]
	eors	r4, r4, r5
	eor	r7, r8, r7
	eor	r6, r3, r4
	vmov	s1, r4
	ldr	r8, [ip, #128]
	ldr	r10, [ip, #48]
	ldr	r9, [ip, #176]
	ldr	r4, [ip, #172]
	eor	r9, r10, r9
	eor	fp, r7, r9
	eor	lr, r6, fp
	ldr	r10, [ip, #0]
	vmov	s0, r9
	eor	r8, r10, r8
	eor	r1, r8, lr
	ldr	r9, [ip, #44]
	vmov	s2, r8
	eor	r9, r4, r9
	ldr	r8, [ip, #144]
	vmov	s4, lr
	eor	r2, r8, r9
	vmov	s5, r6
	eor	r5, r5, r9
	vmov	s3, r1
	eors	r2, r2, r1
	ldr	r1, [ip, #16]
	ldr	r8, [ip, #20]
	str	r2, [ip, #16]
	ldr	r2, [ip, #8]
	ldr	lr, [ip, #136]
	ldr	r10, [ip, #36]
	eor	lr, r2, lr
	ldr	r6, [ip, #164]
	vmov	s6, r1
	eor	r10, r6, r10
	ldr	r6, [ip, #148]
	str	r9, [ip, #172]
	eor	r8, r8, r6
	eor	r6, r8, r10
	eor	r1, lr, r6
	vmov	s7, lr
	vmov	s8, r8
	eors	r1, r1, r0
	eors	r5, r5, r7
	eors	r5, r5, r1
	str	r5, [ip, #24]
	str	r7, [ip, #156]
	ldr	lr, [ip, #4]
	ldr	r5, [ip, #132]
	ldr	r8, [ip, #52]
	eor	r5, r5, lr
	ldr	lr, [ip, #180]
	vmov	s9, r7
	eor	lr, lr, r8
	eor	r7, lr, r5
	vmov	s10, lr
	eor	fp, fp, r7
	vmov	s11, r7
	ldr	lr, [ip, #188]
	ldr	r7, [ip, #60]
	vmov	s12, fp
	eor	r7, r7, lr
	eors	r6, r6, r7
	eors	r2, r2, r6
	eor	r2, r2, fp
	vmov	s13, r9
	ldr	lr, [ip, #140]
	ldr	fp, [ip, #12]
	eors	r4, r4, r3
	eor	fp, lr, fp
	eor	lr, r9, fp
	eor	r9, r3, lr
	eor	r8, r8, r9
	eor	r8, r8, r1
	ldr	r1, [ip, #164]
	str	r8, [ip, #52]
	eor	r2, r2, r9
	str	r2, [ip, #8]
	vmov	s14, r1
	str	r3, [ip, #168]
	ldr	r8, [ip, #160]
	ldr	r2, [ip, #32]
	str	r10, [ip, #164]
	eor	r2, r2, r8
	vmov	r8, s9
	eor	r4, r4, r8
	vmov	r8, s8
	ldr	r3, [ip, #148]
	eor	r4, r4, r8
	eor	r9, r0, r2
	vmov	s9, r2
	vmov	r2, s6
	ldr	r1, [ip, #144]
	str	r8, [ip, #148]
	eors	r2, r2, r1
	vmov	r8, s4
	eor	r1, r2, r5
	eor	r4, r4, r9
	eors	r4, r4, r1
	str	r4, [ip, #44]
	vmov	r4, s5
	eors	r3, r3, r4
	vmov	r4, s11
	eors	r3, r3, r4
	str	r3, [ip, #20]
	vmov	r4, s7
	ldr	r3, [ip, #0]
	vmov	s11, r7
	eors	r3, r3, r4
	eor	r3, r3, lr
	eor	r3, r3, r9
	eor	r3, r3, r8
	ldr	r8, [ip, #188]
	str	r3, [ip, #0]
	ldr	r3, [ip, #140]
	str	r7, [ip, #188]
	eor	r8, r8, fp
	eor	r8, r8, r10
	eor	r8, r8, r0
	vmov	r0, s12
	eor	r8, r8, r0
	str	r8, [ip, #60]
	vmov	r8, s0
	vmov	s12, r10
	str	fp, [ip, #140]
	eors	r3, r3, r4
	vmov	s4, r6
	eor	r7, r9, r6
	vmov	r6, s3
	eors	r3, r3, r6
	eors	r3, r3, r7
	eors	r3, r3, r1
	str	r3, [ip, #12]
	ldr	r0, [ip, #40]
	vmov	r1, s13
	eors	r0, r0, r1
	vmov	r1, s1
	eors	r0, r0, r7
	vmov	r3, s2
	eor	r7, r1, r3
	eors	r0, r0, r7
	str	r0, [ip, #40]
	vmov	r0, s14
	eors	r0, r0, r1
	eor	r0, r0, r8
	eors	r0, r0, r4
	str	r1, [ip, #152]
	eors	r0, r0, r5
	vmov	s6, r5
	eor	lr, r2, lr
	eor	r0, r0, lr
	str	r0, [ip, #36]
	ldr	r0, [ip, #56]
	vmov	r5, s9
	eors	r0, r0, r5
	eors	r0, r0, r7
	vmov	r7, s10
	vmov	r10, s11
	eor	r3, r4, r7
	eor	r3, r10, r3
	eors	r0, r0, r3
	str	r0, [ip, #56]
	ldr	r0, [ip, #160]
	vmov	r1, s8
	eors	r0, r0, r1
	eor	r0, r0, fp
	eors	r0, r0, r7
	eors	r0, r0, r2
	eors	r0, r0, r6
	str	r2, [ip, #144]
	str	r0, [ip, #32]
	ldr	r0, [ip, #48]
	str	r7, [ip, #180]
	eor	r0, r0, r10
	eor	r0, r0, r9
	eor	r0, r0, lr
	str	r0, [ip, #48]
	ldr	r0, [ip, #28]
	str	r4, [ip, #136]
	str	r5, [ip, #160]
	str	r8, [ip, #176]
	vmov	r1, s5
	eors	r0, r0, r5
	eors	r0, r0, r1
	vmov	r2, s4
	eors	r0, r0, r2
	eor	r0, r0, lr
	str	r0, [ip, #28]
	ldr	r0, [ip, #4]
	vmov	r2, s12
	eors	r0, r0, r2
	eors	r0, r0, r1
	eors	r0, r0, r3
	str	r0, [ip, #4]
	vmov	r0, s2
	str	r0, [ip, #128]
	vmov	r0, s6
	str	r0, [ip, #132]
	add	ip, ip, #64
	ldr	lr, [ip, #48]
	ldr	r5, [ip, #188]
	ldr	r6, [ip, #152]
	ldr	r7, [ip, #156]
	ldr	r8, [ip, #160]
	ldr	r9, [ip, #164]
	ldr	r10, [ip, #168]
	ldr	r1, [ip, #172]
	ldr	r2, [ip, #176]
	ldr	r3, [ip, #180]
	ldr	r0, [ip, #60]
	ldr	fp, [ip, #44]
	vmov	s1, r5
	eor	r2, r2, lr
	eors	r0, r0, r5
	eor	fp, r1, fp
	str	r2, [ip, #176]
	str	r0, [ip, #188]
	vmov	s0, r8
	ldr	r8, [ip, #52]
	ldr	r5, [ip, #56]
	eor	r3, r8, r3
	vmov	s2, r3
	vmov	s4, r0
	str	r3, [ip, #180]
	ldr	r0, [ip, #24]
	ldr	r4, [ip, #28]
	eors	r0, r0, r6
	str	r0, [ip, #152]
	eors	r7, r7, r4
	ldr	r8, [ip, #36]
	vmov	s3, r5
	eor	r8, r8, r9
	ldr	r3, [ip, #12]
	ldr	r5, [ip, #40]
	eor	r6, r6, fp
	str	r7, [ip, #156]
	eor	r9, r9, r0
	eor	r10, r5, r10
	eors	r6, r6, r7
	ldr	r5, [ip, #144]
	eor	r1, r1, r10
	eor	r9, r9, r2
	vmov	s6, r1
	ldr	r1, [ip, #140]
	vmov	s14, r0
	str	r8, [ip, #164]
	str	fp, [ip, #172]
	vmov	s5, r5
	vmov	s8, r6
	eor	r6, r0, r10
	eors	r3, r3, r1
	eors	r2, r2, r7
	vmov	s9, r2
	ldr	r5, [ip, #148]
	ldr	r2, [ip, #20]
	vmov	s13, r6
	eors	r2, r2, r5
	eors	r5, r5, r6
	vmov	r4, s6
	eors	r4, r4, r2
	eors	r4, r4, r7
	str	r2, [ip, #148]
	vmov	s6, r5
	vmov	s7, r1
	vmov	s10, r4
	vmov	r5, s5
	ldr	r4, [ip, #16]
	str	r10, [ip, #168]
	ldr	r6, [ip, #184]
	str	r3, [ip, #140]
	eor	r1, fp, r3
	eors	r4, r4, r5
	eor	r5, r5, fp
	str	r4, [ip, #144]
	vmov	s12, r5
	ldr	r7, [ip, #52]
	eor	r9, r9, r4
	vmov	r5, s3
	eors	r6, r6, r5
	vmov	r5, s1
	str	r6, [ip, #184]
	vmov	r0, s0
	vmov	s5, r9
	eors	r5, r5, r6
	eors	r5, r5, r3
	ldr	r9, [ip, #40]
	eor	r7, r7, r10
	eor	r5, r5, r8
	vmov	s11, r7
	vmov	s1, r5
	ldr	r5, [ip, #32]
	eor	r9, r9, fp
	eors	r5, r5, r0
	eors	r0, r0, r2
	eors	r0, r0, r3
	eor	r2, r2, r8
	ldr	fp, [ip, #128]
	str	r5, [ip, #160]
	vmov	r7, s4
	eor	lr, lr, r7
	vmov	r3, s2
	eors	r0, r0, r3
	eor	lr, lr, r1
	eor	r3, r6, r2
	eors	r6, r6, r5
	eors	r2, r2, r7
	eors	r0, r0, r4
	eor	r9, r9, r6
	eor	r7, r1, r2
	eor	r9, r9, r2
	vmov	s0, r2
	ldr	r2, [ip, #8]
	eor	r10, r2, r10
	eor	r10, r10, r7
	vmov	s15, r10
	eor	r10, r4, r6
	eor	lr, lr, r10
	str	lr, [ip, #48]
	ldr	lr, [ip, #0]
	eor	r6, lr, r6
	eor	lr, lr, fp
	vmov	fp, s14
	str	lr, [ip, #128]
	eor	fp, fp, lr
	eor	r9, r9, fp
	str	r9, [ip, #40]
	vmov	r9, s3
	vmov	s3, r10
	eor	r9, r9, r5
	ldr	r10, [ip, #28]
	eor	r10, r10, r5
	vmov	r5, s9
	eor	r10, r10, r4
	vmov	r4, s13
	eor	r10, r10, r4
	eor	r10, r10, r7
	eor	r7, r4, r5
	eor	lr, lr, r7
	eors	r6, r6, r7
	vmov	r7, s12
	eor	r7, r7, lr
	str	r10, [ip, #28]
	eor	r0, r0, lr
	str	r0, [ip, #32]
	ldr	r0, [ip, #4]
	str	r7, [ip, #16]
	eor	r8, r0, r8
	eor	r8, r8, r4
	ldr	r4, [ip, #136]
	eors	r2, r2, r4
	eors	r1, r1, r2
	str	r2, [ip, #136]
	vmov	r4, s11
	eors	r4, r4, r1
	eors	r4, r4, r3
	str	r4, [ip, #52]
	eors	r6, r6, r1
	vmov	r4, s0
	str	r6, [ip, #0]
	vmov	r6, s8
	eors	r6, r6, r2
	eors	r6, r6, r3
	vmov	r3, s7
	eors	r3, r3, r2
	str	r6, [ip, #24]
	vmov	r6, s4
	eors	r3, r3, r4
	eor	r3, r3, lr
	vmov	r4, s2
	eors	r2, r2, r4
	eors	r6, r6, r2
	eor	r9, r9, r6
	eor	r8, r8, r6
	eor	r9, r9, fp
	str	r9, [ip, #56]
	ldr	r2, [ip, #132]
	str	r8, [ip, #4]
	eors	r2, r2, r0
	eors	r4, r4, r2
	eors	r5, r5, r4
	str	r2, [ip, #132]
	vmov	r0, s3
	eors	r0, r0, r2
	eors	r3, r3, r0
	str	r3, [ip, #12]
	vmov	r3, s10
	eors	r3, r3, r0
	vmov	r0, s5
	str	r3, [ip, #44]
	eors	r0, r0, r2
	eors	r0, r0, r1
	str	r0, [ip, #36]
	vmov	r0, s6
	eors	r0, r0, r4
	str	r0, [ip, #20]
	vmov	r0, s15
	eors	r0, r0, r5
	str	r0, [ip, #8]
	vmov	r0, s1
	eors	r0, r0, r5
	str	r0, [ip, #60]
	add	ip, ip, #192
	ldr	r9, [ip, #172]
	ldr	r10, [ip, #176]
	ldr	fp, [ip, #180]
	ldr	lr, [ip, #184]
	ldr	r5, [ip, #48]
	ldr	r6, [ip, #52]
	ldr	r7, [ip, #56]
	ldr	r8, [ip, #60]
	ldr	r0, [ip, #28]
	ldr	r1, [ip, #32]
	ldr	r2, [ip, #36]
	ldr	r3, [ip, #40]
	ldr	r4, [ip, #44]
	vmov	s0, r0
	eor	r10, r10, r5
	eor	fp, fp, r6
	vmov	s2, fp
	ldr	r5, [ip, #148]
	ldr	r0, [ip, #188]
	ldr	r6, [ip, #24]
	vmov	s3, r2
	ldr	r2, [ip, #16]
	str	fp, [ip, #180]
	vmov	s4, r2
	vmov	s5, r6
	vmov	s1, r10
	ldr	r2, [ip, #20]
	ldr	fp, [ip, #168]
	str	r10, [ip, #176]
	ldr	r10, [ip, #160]
	eor	lr, lr, r7
	eors	r5, r5, r2
	eor	r0, r0, r8
	str	r5, [ip, #148]
	eor	r10, r10, r1
	eor	fp, fp, r3
	vmov	r6, s2
	eor	r9, r9, r4
	str	fp, [ip, #168]
	ldr	r3, [ip, #12]
	eor	r7, r6, r0
	str	lr, [ip, #184]
	str	r0, [ip, #188]
	ldr	r1, [ip, #164]
	vmov	s7, r10
	vmov	r2, s3
	vmov	s6, r7
	eors	r1, r1, r2
	eor	r4, r1, r5
	str	r10, [ip, #160]
	ldr	r7, [ip, #4]
	ldr	r2, [ip, #8]
	vmov	s8, r5
	eors	r0, r0, r4
	str	r1, [ip, #164]
	ldr	r10, [ip, #156]
	vmov	s13, r0
	str	r9, [ip, #172]
	vmov	r5, s0
	eor	r10, r10, r5
	vmov	s9, r10
	vmov	r5, s1
	str	r10, [ip, #156]
	eor	r8, r10, r5
	ldr	r5, [ip, #132]
	ldr	r10, [ip, #136]
	eors	r5, r5, r7
	eor	r7, r5, r8
	str	r5, [ip, #132]
	vmov	s10, r8
	eor	r8, r6, r7
	eor	r10, r10, r2
	vmov	s11, r7
	eor	r7, r5, r10
	vmov	s12, r7
	eor	r7, fp, r0
	eor	r0, r6, r10
	str	r10, [ip, #136]
	eor	r10, lr, r10
	vmov	s15, r10
	vmov	s14, r0
	eor	r0, r9, r7
	eor	r0, r0, r8
	eors	r0, r0, r2
	eor	r2, r4, r10
	str	r0, [ip, #8]
	ldr	r10, [ip, #140]
	eor	r0, r6, fp
	eor	r10, r10, r3
	str	r10, [ip, #140]
	eor	r3, r10, r1
	eor	r3, r3, r8
	ldr	r8, [ip, #60]
	eors	r0, r0, r2
	eor	r3, r3, r8
	str	r3, [ip, #60]
	eor	r3, r10, r9
	vmov	r8, s1
	eor	r10, r10, r6
	eor	r8, r8, r3
	eors	r6, r6, r5
	vmov	s1, r1
	eor	r10, r10, r4
	eor	r0, r0, r8
	vmov	s2, r8
	vmov	r1, s13
	ldr	r4, [ip, #52]
	eor	r8, lr, r1
	eors	r0, r0, r4
	vmov	r4, s8
	vmov	s8, r8
	vmov	r8, s11
	str	r0, [ip, #52]
	eor	r1, r8, r1
	ldr	r8, [ip, #144]
	vmov	s13, r1
	vmov	r0, s9
	eors	r5, r5, r0
	eors	r5, r5, r4
	vmov	r1, s4
	eor	r8, r8, r1
	eor	r6, r6, r8
	eor	r4, r9, r4
	vmov	r1, s7
	eor	r4, r4, r8
	str	r8, [ip, #144]
	eor	r8, r8, r1
	eor	r10, r10, r8
	eor	r0, r0, r8
	eors	r0, r0, r3
	eor	lr, lr, r8
	eors	r0, r0, r7
	vmov	r7, s0
	eors	r0, r0, r7
	str	r0, [ip, #28]
	ldr	r0, [ip, #44]
	eor	r5, r5, lr
	eors	r5, r5, r0
	ldr	r0, [ip, #0]
	str	r5, [ip, #44]
	ldr	r5, [ip, #128]
	ldr	r7, [ip, #152]
	eors	r5, r5, r0
	vmov	r0, s5
	eors	r7, r7, r0
	str	r5, [ip, #128]
	eor	fp, fp, r7
	eor	r8, r7, r8
	str	r7, [ip, #152]
	eor	r6, r6, fp
	eor	r9, r9, r7
	eor	r9, r9, r2
	eors	r7, r7, r5
	eor	r9, r9, r0
	vmov	r0, s12
	eors	r7, r7, r1
	eor	r5, r5, fp
	eor	r8, r8, r0
	vmov	r2, s2
	str	r9, [ip, #24]
	vmov	r9, s1
	eor	r9, r9, r5
	eor	r1, r1, fp
	eors	r1, r1, r3
	eor	r8, r8, r2
	vmov	r2, s3
	eor	r8, r8, r2
	str	r8, [ip, #36]
	vmov	r2, s13
	eor	r3, r3, lr
	eors	r2, r2, r5
	eor	r9, r9, r0
	ldr	r0, [ip, #20]
	eor	r2, r2, lr
	eors	r6, r6, r0
	str	r6, [ip, #20]
	vmov	r8, s10
	eor	r8, r8, r5
	vmov	r0, s4
	vmov	r5, s11
	eor	r10, r10, r8
	eor	r4, r4, r8
	eors	r4, r4, r0
	eors	r1, r1, r5
	ldr	r0, [ip, #32]
	str	r4, [ip, #16]
	vmov	r5, s15
	vmov	r4, s14
	eors	r4, r4, r7
	eor	r10, r10, r0
	eors	r1, r1, r5
	ldr	r0, [ip, #12]
	str	r10, [ip, #32]
	eors	r2, r2, r0
	vmov	r0, s6
	eors	r3, r3, r0
	str	r2, [ip, #12]
	vmov	r2, s8
	eors	r2, r2, r7
	eor	r9, r9, r0
	ldr	r0, [ip, #48]
	eors	r3, r3, r0
	ldr	r0, [ip, #56]
	str	r3, [ip, #48]
	eors	r4, r4, r0
	ldr	r0, [ip, #40]
	str	r4, [ip, #56]
	eors	r2, r2, r0
	ldr	r0, [ip, #4]
	str	r2, [ip, #40]
	eor	r9, r9, r0
	str	r9, [ip, #4]
	ldr	r0, [ip, #0]
	eors	r1, r1, r0
	str	r1, [ip, #0]
	add	ip, ip, #64
	ldr	r10, [ip, #36]
	ldr	r2, [ip, #40]
	ldr	r0, [ip, #44]
	ldr	r1, [ip, #48]
	ldr	r9, [ip, #180]
	ldr	r4, [ip, #60]
	ldr	r5, [ip, #164]
	ldr	r6, [ip, #168]
	ldr	r7, [ip, #172]
	eors	r6, r6, r2
	vmov	s3, r9
	eors	r7, r7, r0
	ldr	lr, [ip, #12]
	ldr	fp, [ip, #16]
	eor	r5, r10, r5
	ldr	r9, [ip, #144]
	ldr	r3, [ip, #56]
	str	r6, [ip, #168]
	eor	fp, fp, r9
	vmov	s0, r3
	vmov	s4, r1
	str	r5, [ip, #164]
	vmov	s1, r4
	ldr	r1, [ip, #148]
	ldr	r8, [ip, #152]
	vmov	s9, fp
	vmov	s10, r6
	ldr	r3, [ip, #20]
	vmov	s5, r8
	eors	r1, r1, r3
	str	fp, [ip, #144]
	vmov	r10, s5
	ldr	r4, [ip, #132]
	ldr	r8, [ip, #156]
	vmov	fp, s3
	str	r1, [ip, #148]
	vmov	s6, r8
	vmov	s2, r4
	ldr	r4, [ip, #140]
	eors	r0, r0, r1
	eor	r9, r9, r1
	eor	r9, r9, r7
	vmov	s8, r9
	eors	r1, r1, r5
	str	r7, [ip, #172]
	eor	r4, r4, lr
	vmov	r9, s4
	ldr	r8, [ip, #160]
	str	r4, [ip, #140]
	eor	lr, r8, r4
	eor	lr, lr, r1
	vmov	s7, lr
	ldr	lr, [ip, #176]
	eor	r8, r10, r7
	eor	lr, lr, r9
	eor	r9, fp, r6
	vmov	s15, lr
	vmov	r6, s1
	eor	r3, r6, r5
	str	lr, [ip, #176]
	eors	r3, r3, r4
	vmov	s11, r3
	vmov	r6, s2
	ldr	r3, [ip, #8]
	eors	r5, r5, r6
	eors	r4, r4, r7
	eors	r7, r7, r3
	vmov	s13, r4
	vmov	s12, r7
	ldr	r7, [ip, #4]
	ldr	r4, [ip, #52]
	eors	r7, r7, r6
	eor	fp, fp, r4
	str	fp, [ip, #180]
	vmov	r6, s9
	ldr	r4, [ip, #136]
	vmov	s2, r7
	eors	r3, r3, r4
	str	r3, [ip, #136]
	vmov	s3, r3
	vmov	r4, s0
	eor	r8, r8, r3
	ldr	r3, [ip, #184]
	str	r7, [ip, #132]
	eors	r3, r3, r4
	eor	r4, r3, r1
	eor	r8, r8, r4
	str	r3, [ip, #184]
	eor	r9, r9, r4
	vmov	s14, r9
	ldr	r4, [ip, #24]
	str	r8, [ip, #24]
	eor	r4, r4, r10
	eors	r2, r2, r4
	vmov	r10, s6
	ldr	r8, [ip, #28]
	vmov	s5, r2
	str	r4, [ip, #152]
	ldr	r2, [ip, #20]
	ldr	r9, [ip, #188]
	eor	r8, r8, r10
	str	r8, [ip, #156]
	eor	r0, r0, r8
	eor	r8, lr, r8
	vmov	lr, s1
	vmov	s1, fp
	eor	r9, r9, lr
	vmov	lr, s4
	eor	r1, r9, r1
	str	r9, [ip, #188]
	eor	lr, lr, r9
	eor	r5, r5, r9
	vmov	s4, r8
	eor	r9, fp, r6
	ldr	r8, [ip, #32]
	eor	r2, r2, fp
	eor	fp, r7, r6
	ldr	r7, [ip, #160]
	eor	r7, r7, r8
	eors	r3, r3, r7
	eor	r10, r10, r7
	eor	r10, r10, r6
	str	r7, [ip, #160]
	eors	r0, r0, r3
	eor	r0, r0, fp
	vmov	r6, s13
	eor	r10, r10, r6
	eors	r7, r7, r4
	eor	lr, lr, r3
	eor	lr, lr, r6
	str	r0, [ip, #44]
	vmov	r0, s12
	eor	lr, lr, r9
	str	lr, [ip, #48]
	vmov	r8, s3
	eor	r6, r8, r6
	ldr	lr, [ip, #12]
	vmov	r8, s10
	eor	r4, r4, r8
	eor	r8, r8, r1
	eors	r2, r2, r4
	eor	r2, r2, fp
	eor	r10, r10, r8
	eor	r0, r0, r8
	str	r10, [ip, #28]
	eors	r1, r1, r3
	vmov	r8, s4
	eors	r5, r5, r4
	vmov	r10, s14
	eor	lr, lr, fp
	str	r2, [ip, #20]
	vmov	r2, s15
	eors	r2, r2, r6
	eor	r10, r10, r2
	str	r10, [ip, #52]
	ldr	r10, [ip, #36]
	eor	r4, r4, r8
	eor	r10, r10, fp
	eor	r10, r10, r7
	eor	r10, r10, r2
	str	r10, [ip, #36]
	vmov	r2, s0
	vmov	r10, s2
	eors	r2, r2, r7
	vmov	r7, s1
	eor	fp, r7, r10
	eor	r8, r8, fp
	eor	r0, r0, r8
	vmov	fp, s11
	str	r0, [ip, #8]
	eor	fp, fp, r8
	ldr	r0, [ip, #0]
	str	fp, [ip, #60]
	eor	r10, r0, r10
	eor	r10, r10, r3
	ldr	r3, [ip, #128]
	eor	r10, r10, r4
	eors	r0, r0, r3
	vmov	r3, s8
	str	r0, [ip, #128]
	eor	r10, r10, r6
	str	r10, [ip, #0]
	eors	r4, r4, r0
	eor	lr, lr, r4
	eor	lr, lr, r1
	eors	r3, r3, r4
	str	r3, [ip, #16]
	vmov	r3, s7
	eors	r3, r3, r4
	eor	r3, r3, r9
	str	r3, [ip, #32]
	vmov	r3, s5
	eors	r3, r3, r0
	vmov	r4, s3
	eors	r3, r3, r1
	eors	r0, r0, r4
	eors	r7, r7, r0
	str	lr, [ip, #12]
	eors	r5, r5, r7
	eors	r2, r2, r7
	str	r2, [ip, #56]
	str	r3, [ip, #40]
	str	r5, [ip, #4]
	add	ip, ip, #192
	ldr	r9, [ip, #172]
	ldr	r10, [ip, #176]
	ldr	fp, [ip, #180]
	ldr	lr, [ip, #184]
	ldr	r1, [ip, #140]
	ldr	r2, [ip, #144]
	ldr	r8, [ip, #48]
	vmov	s1, lr
	ldr	lr, [ip, #24]
	ldr	r0, [ip, #36]
	vmov	s3, r9
	ldr	r4, [ip, #152]
	ldr	r5, [ip, #156]
	ldr	r6, [ip, #160]
	ldr	r7, [ip, #164]
	eor	r4, r4, lr
	eors	r7, r7, r0
	ldr	r9, [ip, #12]
	ldr	r3, [ip, #16]
	vmov	s0, fp
	eor	r9, r9, r1
	ldr	fp, [ip, #188]
	vmov	s2, r6
	eor	r8, r8, r10
	ldr	r6, [ip, #28]
	eor	r0, fp, r7
	vmov	fp, s3
	str	r4, [ip, #152]
	str	r7, [ip, #164]
	str	r8, [ip, #176]
	str	r9, [ip, #140]
	eors	r5, r5, r6
	eors	r2, r2, r3
	vmov	s5, r5
	eor	r10, r10, r2
	str	r5, [ip, #156]
	str	r2, [ip, #144]
	eor	r0, r0, r9
	eors	r0, r0, r5
	vmov	s4, r0
	ldr	r5, [ip, #44]
	ldr	r0, [ip, #20]
	eor	r5, r5, fp
	eors	r3, r3, r5
	eor	r9, r5, r9
	str	r5, [ip, #172]
	eor	fp, fp, r2
	eor	r6, r6, r9
	vmov	s6, r0
	eor	r3, r3, r8
	vmov	s3, fp
	ldr	fp, [ip, #32]
	vmov	s9, r6
	vmov	r0, s2
	eor	r8, r4, r8
	eor	fp, fp, r0
	eor	r2, r2, r8
	eor	r8, fp, r8
	str	fp, [ip, #160]
	eor	r8, r5, r8
	ldr	r0, [ip, #136]
	vmov	s7, r3
	vmov	s8, r8
	eor	r8, r7, r9
	ldr	r6, [ip, #56]
	vmov	r3, s1
	eors	r5, r5, r3
	eor	r9, r9, r2
	eors	r5, r5, r4
	ldr	r4, [ip, #132]
	eors	r3, r3, r6
	eors	r1, r1, r3
	eor	lr, lr, r3
	eors	r1, r1, r2
	eor	lr, lr, r8
	vmov	s1, r1
	ldr	r1, [ip, #8]
	vmov	s10, r5
	vmov	s11, r3
	eors	r0, r0, r1
	str	r3, [ip, #184]
	eor	r10, r10, r8
	str	r0, [ip, #136]
	str	r10, [ip, #48]
	eor	fp, fp, r0
	ldr	r6, [ip, #4]
	ldr	r2, [ip, #0]
	eor	r5, r6, r4
	str	lr, [ip, #24]
	ldr	r0, [ip, #168]
	ldr	lr, [ip, #148]
	ldr	r10, [ip, #40]
	str	r5, [ip, #132]
	eor	r0, r0, r10
	str	r0, [ip, #168]
	eor	r5, r0, fp
	vmov	r3, s0
	eors	r1, r1, r0
	eors	r4, r4, r0
	vmov	s0, r4
	ldr	r4, [ip, #36]
	vmov	r0, s6
	eor	lr, r0, lr
	str	lr, [ip, #148]
	eor	r6, r3, lr
	eors	r6, r6, r5
	eor	r6, r6, r8
	ldr	r8, [ip, #52]
	str	r6, [ip, #52]
	eor	r3, r3, r8
	ldr	r8, [ip, #60]
	ldr	r6, [ip, #188]
	str	r3, [ip, #180]
	eor	r6, r6, r8
	ldr	r8, [ip, #128]
	eors	r7, r7, r6
	eor	r8, r2, r8
	eors	r4, r4, r6
	eor	r10, r10, r6
	eor	r10, r10, r8
	eor	r0, r0, r8
	str	r6, [ip, #188]
	vmov	r6, s10
	eor	r4, r4, fp
	str	r8, [ip, #128]
	vmov	fp, s8
	eor	r6, r6, r8
	eors	r6, r6, r5
	eor	r4, r4, r9
	str	r6, [ip, #56]
	vmov	r6, s5
	eor	r10, r10, lr
	eors	r5, r5, r7
	eor	r10, r10, fp
	str	r10, [ip, #40]
	eors	r7, r7, r3
	vmov	r10, s2
	eors	r6, r6, r7
	eor	lr, lr, r6
	eor	r10, r10, r8
	vmov	r7, s1
	eor	r9, r9, lr
	eor	r1, r1, r9
	eor	r10, r10, r9
	eors	r7, r7, r5
	str	r10, [ip, #32]
	str	r1, [ip, #8]
	vmov	r1, s0
	eor	r8, r1, r8
	eor	r8, r8, r6
	str	r7, [ip, #12]
	ldr	r6, [ip, #4]
	vmov	r7, s9
	eors	r6, r6, r1
	eors	r7, r7, r5
	vmov	r5, s3
	str	r7, [ip, #28]
	eors	r0, r0, r6
	vmov	r1, s7
	eors	r1, r1, r6
	str	r1, [ip, #16]
	eors	r0, r0, r3
	eor	r5, r5, lr
	vmov	r1, s4
	eors	r1, r1, r6
	str	r1, [ip, #60]
	str	r0, [ip, #20]
	str	r8, [ip, #4]
	vmov	r1, s11
	eors	r1, r1, r6
	eors	r2, r2, r1
	eors	r5, r5, r1
	eor	r2, r2, fp
	str	r2, [ip, #0]
	str	r5, [ip, #44]
	eors	r4, r4, r1
	str	r4, [ip, #36]
	add	ip, ip, #64
	ldr	r0, [ip, #176]
	ldr	r1, [ip, #180]
	ldr	r2, [ip, #184]
	ldr	r3, [ip, #188]
	ldr	fp, [ip, #52]
	ldr	r5, [ip, #28]
	eor	fp, r1, fp
	ldr	r8, [ip, #40]
	ldr	r9, [ip, #44]
	vmov	s0, r8
	ldr	r8, [ip, #60]
	vmov	s2, r0
	eor	r8, r8, r3
	ldr	r0, [ip, #156]
	vmov	s6, r5
	vmov	s5, r0
	ldr	r0, [ip, #172]
	vmov	s7, r2
	eor	r9, r9, r0
	ldr	r7, [ip, #36]
	ldr	r4, [ip, #24]
	ldr	r10, [ip, #152]
	str	fp, [ip, #180]
	vmov	s1, fp
	eor	r10, r4, r10
	str	r8, [ip, #188]
	vmov	s3, r8
	ldr	r8, [ip, #160]
	ldr	fp, [ip, #144]
	ldr	r6, [ip, #148]
	ldr	r2, [ip, #20]
	vmov	s4, r8
	eors	r6, r6, r2
	ldr	r8, [ip, #164]
	ldr	lr, [ip, #16]
	eor	r8, r7, r8
	eor	fp, fp, lr
	ldr	r5, [ip, #12]
	ldr	r7, [ip, #140]
	str	fp, [ip, #144]
	eors	r5, r5, r7
	eors	r3, r3, r5
	vmov	s8, r3
	str	r5, [ip, #140]
	ldr	lr, [ip, #8]
	ldr	r2, [ip, #136]
	str	r8, [ip, #164]
	eor	r2, lr, r2
	str	r10, [ip, #152]
	eors	r1, r1, r6
	vmov	r3, s7
	vmov	s7, r1
	str	r9, [ip, #172]
	str	r6, [ip, #148]
	vmov	s9, r6
	eor	r6, r3, r9
	eor	r6, r6, r10
	vmov	s10, r6
	ldr	r6, [ip, #56]
	eor	r7, r7, r8
	eors	r6, r6, r3
	eor	r5, r9, r5
	eors	r7, r7, r6
	vmov	r1, s6
	eor	r3, r8, r5
	eor	r8, r1, r8
	vmov	r1, s5
	eor	r4, r1, r8
	vmov	s11, r4
	vmov	r4, s3
	eor	r1, r4, fp
	eors	r0, r0, r1
	vmov	s13, r0
	str	r6, [ip, #184]
	vmov	s12, r6
	vmov	r6, s2
	eor	fp, r6, fp
	ldr	r0, [ip, #48]
	eor	fp, fp, r3
	eors	r6, r6, r0
	str	fp, [ip, #48]
	eor	r10, r10, r6
	eor	r1, r10, r1
	eors	r7, r7, r1
	eors	r1, r1, r5
	eors	r5, r5, r4
	ldr	r0, [ip, #16]
	eor	r5, r5, r8
	eor	r0, r0, r9
	eor	r10, r9, r10
	str	r6, [ip, #176]
	eors	r0, r0, r6
	str	r2, [ip, #136]
	vmov	r8, s12
	ldr	r6, [ip, #24]
	vmov	r9, s4
	eor	r6, r6, r8
	eors	r6, r6, r3
	str	r6, [ip, #24]
	ldr	r6, [ip, #32]
	ldr	r4, [ip, #36]
	eor	r6, r6, r9
	eors	r2, r2, r6
	str	r6, [ip, #160]
	eor	r6, r6, r10
	vmov	fp, s0
	ldr	r10, [ip, #168]
	eors	r4, r4, r2
	eor	r10, r10, fp
	eor	r2, r10, r2
	eors	r5, r5, r2
	eors	r7, r7, r2
	str	r7, [ip, #12]
	str	r5, [ip, #28]
	str	r10, [ip, #168]
	vmov	r7, s5
	vmov	r5, s6
	eors	r5, r5, r7
	str	r5, [ip, #156]
	vmov	r5, s7
	eors	r5, r5, r2
	eors	r5, r5, r3
	str	r5, [ip, #52]
	vmov	s2, r2
	ldr	r3, [ip, #4]
	ldr	r5, [ip, #132]
	eor	lr, lr, r10
	eor	r10, r5, r10
	eors	r5, r5, r3
	eor	r3, r3, r10
	str	r5, [ip, #132]
	eors	r0, r0, r3
	str	r0, [ip, #16]
	eor	r8, r3, r8
	vmov	r0, s8
	eor	r4, r4, r8
	eors	r4, r4, r1
	str	r4, [ip, #36]
	vmov	r7, s1
	vmov	r2, s11
	eor	r9, r7, r2
	vmov	r7, s9
	eor	fp, fp, r7
	eor	r7, r7, r9
	eor	fp, fp, r6
	vmov	s0, fp
	vmov	fp, s13
	eor	fp, fp, r7
	eors	r7, r7, r1
	eor	lr, lr, r7
	eors	r0, r0, r3
	eors	r0, r0, r2
	str	r0, [ip, #60]
	eor	fp, fp, r8
	ldr	r0, [ip, #0]
	ldr	r5, [ip, #128]
	eor	r8, r0, r8
	eors	r0, r0, r5
	eor	r8, r8, r6
	vmov	r1, s4
	eors	r1, r1, r0
	eors	r1, r1, r7
	vmov	r2, s10
	str	r1, [ip, #32]
	vmov	r1, s3
	eor	r9, r10, r9
	eors	r1, r1, r0
	eor	r9, r9, r1
	str	lr, [ip, #8]
	str	fp, [ip, #44]
	str	r8, [ip, #0]
	str	r0, [ip, #128]
	eors	r2, r2, r0
	vmov	r4, s2
	eors	r2, r2, r4
	str	r2, [ip, #56]
	vmov	r2, s0
	eors	r2, r2, r1
	ldr	r1, [ip, #20]
	str	r9, [ip, #4]
	eors	r1, r1, r0
	eors	r1, r1, r3
	vmov	r0, s1
	eors	r1, r1, r0
	str	r2, [ip, #40]
	str	r1, [ip, #20]
	add	ip, ip, #192
	ldr	lr, [ip, #56]
	ldr	r8, [ip, #60]
	ldr	r3, [ip, #188]
	ldr	r2, [ip, #16]
	eor	r3, r3, r8
	ldr	r8, [ip, #4]
	vmov	s3, lr
	vmov	s2, r2
	vmov	s0, r8
	ldr	r8, [ip, #8]
	ldr	r2, [ip, #20]
	ldr	lr, [ip, #24]
	ldr	r4, [ip, #152]
	ldr	r5, [ip, #156]
	ldr	r6, [ip, #160]
	ldr	r7, [ip, #164]
	vmov	s1, r8
	ldr	r8, [ip, #12]
	vmov	s5, r2
	vmov	s4, r8
	ldr	r2, [ip, #32]
	ldr	r9, [ip, #36]
	eors	r6, r6, r2
	eor	r7, r7, r9
	ldr	r8, [ip, #28]
	eor	r4, r4, lr
	eor	r5, r5, r8
	ldr	r0, [ip, #176]
	ldr	r1, [ip, #180]
	ldr	fp, [ip, #52]
	ldr	r10, [ip, #48]
	eor	r1, r1, fp
	eor	r0, r0, r10
	ldr	fp, [ip, #44]
	eor	r8, r5, r3
	eor	r8, r8, r1
	vmov	s6, fp
	vmov	s7, r8
	ldr	fp, [ip, #40]
	ldr	r8, [ip, #0]
	vmov	s9, fp
	eor	fp, r4, r3
	str	r4, [ip, #152]
	vmov	s8, r8
	vmov	s10, fp
	str	r1, [ip, #180]
	str	r3, [ip, #188]
	str	r5, [ip, #156]
	str	r0, [ip, #176]
	ldr	r8, [ip, #148]
	str	r7, [ip, #164]
	ldr	r2, [ip, #140]
	ldr	r9, [ip, #144]
	eors	r4, r4, r6
	str	r6, [ip, #160]
	vmov	s11, r6
	vmov	r6, s6
	ldr	fp, [ip, #172]
	vmov	s13, r0
	eor	fp, fp, r6
	vmov	r6, s5
	eor	r8, r8, r6
	eor	r3, r8, r3
	vmov	s12, r3
	vmov	r3, s4
	eors	r2, r2, r3
	str	fp, [ip, #172]
	str	r8, [ip, #148]
	str	r2, [ip, #140]
	ldr	r3, [ip, #184]
	vmov	r6, s3
	eors	r3, r3, r6
	eor	r6, fp, r0
	str	r3, [ip, #184]
	eor	r0, fp, r3
	vmov	s14, r3
	vmov	r3, s2
	eor	r9, r9, r3
	eor	r3, r7, r2
	eor	r1, r9, r1
	eors	r6, r6, r3
	eors	r6, r6, r1
	eor	r6, r6, r10
	str	r6, [ip, #48]
	eor	r6, r5, r3
	eors	r0, r0, r6
	eor	r0, r0, lr
	str	r0, [ip, #24]
	vmov	s15, r3
	str	r9, [ip, #144]
	eor	r2, fp, r2
	vmov	r10, s9
	ldr	r0, [ip, #168]
	vmov	r3, s13
	eor	r0, r0, r10
	eor	lr, r8, r0
	eor	fp, fp, r0
	str	r0, [ip, #168]
	eor	r4, r4, fp
	vmov	r10, s14
	eor	r8, r8, r3
	eor	r3, r10, r3
	eors	r4, r4, r3
	eor	r9, r9, r3
	vmov	r3, s8
	eors	r4, r4, r3
	str	r4, [ip, #0]
	ldr	r4, [ip, #128]
	vmov	s8, r6
	eors	r4, r4, r3
	str	r4, [ip, #128]
	vmov	r3, s11
	vmov	r6, s10
	eor	r10, r3, r6
	eor	r3, r3, r8
	vmov	s11, r3
	eor	r3, r5, r1
	eor	r5, r5, r10
	eors	r2, r2, r3
	vmov	s13, r5
	vmov	r5, s7
	eors	r3, r3, r7
	eors	r7, r7, r0
	vmov	s7, r2
	eors	r5, r5, r7
	vmov	r2, s0
	eors	r5, r5, r2
	str	r5, [ip, #4]
	ldr	r5, [ip, #132]
	eors	r5, r5, r2
	eor	lr, lr, r5
	eor	lr, lr, r4
	eor	r4, r4, r10
	eor	r10, r10, r7
	eor	lr, lr, r1
	vmov	r1, s5
	eor	lr, lr, r1
	eor	r2, fp, r8
	str	r5, [ip, #132]
	str	lr, [ip, #20]
	vmov	r1, s4
	eor	r10, r10, r9
	eor	r10, r10, r1
	eor	r1, r5, r6
	eors	r6, r6, r2
	str	r10, [ip, #12]
	eor	r8, r8, r4
	eors	r6, r6, r3
	vmov	r7, s2
	eors	r2, r2, r5
	eors	r2, r2, r7
	str	r2, [ip, #16]
	vmov	r2, s1
	eors	r6, r6, r2
	str	r6, [ip, #8]
	vmov	r6, s14
	eors	r5, r5, r6
	eors	r0, r0, r5
	vmov	r7, s8
	eors	r0, r0, r7
	vmov	r7, s12
	eors	r7, r7, r5
	eors	r7, r7, r3
	vmov	r3, s6
	eors	r7, r7, r3
	ldr	r3, [ip, #136]
	str	r7, [ip, #44]
	eors	r3, r3, r2
	str	r3, [ip, #136]
	eor	r3, r3, fp
	vmov	r2, s7
	eors	r6, r6, r3
	eors	r6, r6, r4
	vmov	r5, s9
	eor	r2, r2, r8
	eor	r8, r8, r5
	ldr	r5, [ip, #60]
	str	r8, [ip, #40]
	eors	r0, r0, r5
	str	r0, [ip, #60]
	vmov	r0, s15
	eors	r0, r0, r3
	vmov	r3, s11
	eors	r1, r1, r0
	vmov	r4, s13
	eor	r1, r1, r9
	eors	r3, r3, r0
	eors	r4, r4, r0
	ldr	r0, [ip, #28]
	eors	r4, r4, r0
	vmov	r0, s3
	eors	r6, r6, r0
	ldr	r0, [ip, #32]
	str	r4, [ip, #28]
	eors	r2, r2, r0
	ldr	r0, [ip, #52]
	str	r6, [ip, #56]
	eors	r3, r3, r0
	ldr	r0, [ip, #36]
	str	r3, [ip, #52]
	eors	r1, r1, r0
	str	r2, [ip, #32]
	str	r1, [ip, #36]
	add	ip, ip, #64
	ldr	r0, [ip, #4]
	ldr	r1, [ip, #8]
	ldr	r2, [ip, #12]
	ldr	r3, [ip, #16]
	ldr	r4, [ip, #20]
	ldr	r5, [ip, #24]
	ldr	r6, [ip, #28]
	ldr	r7, [ip, #32]
	ldr	r8, [ip, #36]
	ldr	r9, [ip, #40]
	ldr	r10, [ip, #44]
	ldr	fp, [ip, #48]
	ldr	lr, [ip, #52]
	vmov	s3, r6
	vmov	s0, r2
	ldr	r2, [ip, #56]
	ldr	r6, [ip, #164]
	vmov	s1, r2
	vmov	s2, r1
	vmov	s5, r0
	ldr	r0, [ip, #172]
	vmov	s4, r3
	eor	r0, r0, r10
	vmov	s6, r7
	ldr	r7, [ip, #176]
	ldr	r1, [ip, #180]
	eor	r7, r7, fp
	eor	r1, r1, lr
	eor	r6, r6, r8
	ldr	r3, [ip, #168]
	vmov	s7, r4
	eor	r3, r3, r9
	eor	r8, r6, r7
	ldr	r2, [ip, #60]
	ldr	r4, [ip, #188]
	str	r7, [ip, #176]
	eors	r4, r4, r2
	eor	r2, r3, r0
	vmov	s9, r2
	vmov	s11, r7
	str	r3, [ip, #168]
	str	r4, [ip, #188]
	ldr	fp, [ip, #148]
	str	r0, [ip, #172]
	vmov	s8, r0
	ldr	r0, [ip, #152]
	ldr	r10, [ip, #144]
	eors	r0, r0, r5
	vmov	r5, s7
	eor	fp, fp, r5
	str	r1, [ip, #180]
	ldr	r2, [ip, #132]
	ldr	lr, [ip, #128]
	str	r6, [ip, #164]
	str	r0, [ip, #152]
	vmov	s10, r4
	eor	r9, r0, r4
	ldr	r4, [ip, #160]
	vmov	r7, s6
	eors	r4, r4, r7
	eors	r0, r0, r4
	vmov	s12, r0
	vmov	r0, s5
	eors	r2, r2, r0
	vmov	r0, s4
	eor	r10, r10, r0
	eor	r7, r3, r1
	str	fp, [ip, #148]
	str	r4, [ip, #160]
	str	r10, [ip, #144]
	eor	r1, r1, r10
	eor	r10, r10, r8
	vmov	s13, r10
	ldr	r10, [ip, #0]
	str	r2, [ip, #132]
	eor	lr, lr, r10
	eor	r10, r4, r6
	eor	r4, r4, r9
	vmov	s14, r8
	str	lr, [ip, #128]
	eor	r8, lr, r4
	eor	lr, lr, r3
	vmov	s15, r4
	vmov	s7, r3
	eor	lr, lr, r2
	eor	r4, fp, r1
	eor	lr, lr, r4
	eor	lr, lr, r5
	str	lr, [ip, #20]
	vmov	r5, s11
	eor	fp, r5, fp
	ldr	lr, [ip, #156]
	vmov	r3, s3
	eor	lr, lr, r3
	vmov	r3, s10
	eor	r6, lr, r6
	vmov	s10, r4
	eors	r3, r3, r6
	vmov	r4, s5
	eors	r7, r7, r3
	eors	r7, r7, r4
	str	r7, [ip, #4]
	eor	r10, r10, fp
	str	lr, [ip, #156]
	eor	r4, fp, r8
	vmov	s5, r8
	vmov	r7, s9
	eor	fp, r7, fp
	eor	lr, lr, r4
	ldr	r8, [ip, #40]
	eor	r4, r4, r8
	str	r4, [ip, #40]
	eor	r4, r2, fp
	eors	r4, r4, r0
	str	r4, [ip, #16]
	eor	r0, r9, r6
	eors	r0, r0, r1
	eor	r0, r0, fp
	vmov	r4, s2
	eors	r0, r0, r4
	str	r0, [ip, #8]
	ldr	r0, [ip, #136]
	ldr	r8, [ip, #140]
	eors	r0, r0, r4
	vmov	r4, s8
	str	r0, [ip, #136]
	vmov	fp, s0
	eor	r8, r8, fp
	eors	r1, r1, r4
	eor	r1, r8, r1
	vmov	fp, s14
	eors	r0, r0, r7
	str	r8, [ip, #140]
	eor	r6, r8, r6
	eor	r8, r8, r0
	eor	fp, fp, r1
	eor	lr, lr, r1
	vmov	r1, s6
	eor	lr, lr, r1
	ldr	r1, [ip, #48]
	str	lr, [ip, #32]
	eor	fp, fp, r1
	str	fp, [ip, #48]
	eor	r10, r10, r8
	ldr	r1, [ip, #52]
	vmov	fp, s12
	eor	r10, r10, r1
	str	r10, [ip, #52]
	ldr	r1, [ip, #184]
	vmov	r10, s1
	eor	r1, r1, r10
	eors	r2, r2, r1
	eors	r4, r4, r1
	eor	fp, fp, r1
	eor	fp, fp, r5
	eor	r9, r9, r2
	str	r1, [ip, #184]
	eors	r4, r4, r6
	ldr	r5, [ip, #24]
	eor	fp, fp, r7
	eors	r4, r4, r5
	str	r4, [ip, #24]
	ldr	r4, [ip, #0]
	eor	r9, r9, r8
	eor	fp, fp, r4
	str	fp, [ip, #0]
	vmov	r4, s10
	eors	r3, r3, r2
	eors	r3, r3, r4
	ldr	r4, [ip, #44]
	ldr	r5, [ip, #36]
	eors	r3, r3, r4
	str	r3, [ip, #44]
	vmov	r3, s13
	vmov	r4, s7
	eors	r2, r2, r4
	eors	r4, r4, r1
	eor	r9, r9, r3
	eor	r9, r9, r5
	eors	r2, r2, r6
	str	r9, [ip, #36]
	eors	r1, r1, r0
	vmov	r5, s5
	eors	r1, r1, r5
	vmov	r5, s15
	eors	r4, r4, r5
	eors	r5, r5, r0
	eor	r1, r1, r10
	eors	r4, r4, r3
	eors	r5, r5, r6
	vmov	r0, s3
	eors	r5, r5, r0
	vmov	r0, s0
	eors	r4, r4, r0
	ldr	r0, [ip, #60]
	str	r5, [ip, #28]
	eors	r2, r2, r0
	str	r4, [ip, #12]
	str	r2, [ip, #60]
	str	r1, [ip, #56]
	add	ip, ip, #192
	ldr	r4, [ip, #160]
	ldr	r5, [ip, #12]
	ldr	r0, [ip, #16]
	ldr	fp, [ip, #20]
	ldr	r1, [ip, #148]
	ldr	r2, [ip, #152]
	ldr	r3, [ip, #156]
	vmov	s0, r4
	eor	r1, r1, fp
	ldr	r6, [ip, #168]
	ldr	r7, [ip, #172]
	ldr	r8, [ip, #176]
	ldr	r9, [ip, #180]
	ldr	r10, [ip, #184]
	vmov	s2, r6
	vmov	s4, r0
	ldr	lr, [ip, #60]
	vmov	s1, r3
	ldr	r3, [ip, #52]
	ldr	r6, [ip, #56]
	ldr	r0, [ip, #36]
	vmov	s3, lr
	ldr	r4, [ip, #48]
	vmov	s6, r1
	eor	r10, r6, r10
	eor	r4, r8, r4
	eor	r3, r3, r9
	ldr	lr, [ip, #24]
	vmov	s8, r8
	eor	lr, r2, lr
	vmov	s5, r0
	str	r1, [ip, #148]
	ldr	r6, [ip, #132]
	ldr	r1, [ip, #136]
	eor	r8, r9, r10
	vmov	s7, r1
	vmov	s9, r8
	eor	fp, fp, lr
	ldr	r1, [ip, #140]
	str	lr, [ip, #152]
	eor	r2, r2, r10
	eors	r1, r1, r5
	vmov	s11, r2
	str	r1, [ip, #140]
	vmov	s10, r3
	ldr	r0, [ip, #44]
	str	r3, [ip, #180]
	vmov	r8, s5
	eors	r7, r7, r0
	vmov	r0, s4
	str	r4, [ip, #176]
	str	r10, [ip, #184]
	eor	r3, r8, r1
	eor	r2, r0, r7
	eor	lr, lr, r4
	str	r7, [ip, #172]
	ldr	r9, [ip, #4]
	eors	r2, r2, r4
	vmov	r4, s3
	eor	r9, r9, r6
	eor	r3, r3, r9
	eor	r3, r3, r10
	vmov	s12, r3
	ldr	r3, [ip, #188]
	str	r9, [ip, #132]
	eors	r3, r3, r4
	vmov	r4, s6
	eors	r4, r4, r3
	str	r3, [ip, #188]
	vmov	s13, r3
	vmov	s6, r2
	vmov	r2, s8
	eors	r2, r2, r3
	ldr	r3, [ip, #144]
	vmov	s8, r2
	eors	r3, r3, r0
	ldr	r2, [ip, #0]
	eor	r0, r3, lr
	str	r3, [ip, #144]
	vmov	s4, r0
	ldr	r0, [ip, #164]
	eor	lr, r7, lr
	eor	r0, r0, r8
	str	r0, [ip, #164]
	vmov	r8, s2
	eors	r5, r5, r0
	eors	r0, r0, r1
	eors	r7, r7, r0
	eors	r1, r1, r2
	vmov	s5, r1
	eor	r1, r8, r4
	vmov	s14, r1
	ldr	r1, [ip, #40]
	eor	r1, r1, r8
	eors	r6, r6, r1
	vmov	r8, s13
	eor	r9, r1, r9
	eor	fp, fp, r9
	eor	r6, r6, r8
	str	r1, [ip, #168]
	eors	r6, r6, r0
	vmov	r8, s11
	eor	r10, r10, r9
	eor	r5, r5, r10
	vmov	s2, r5
	eor	r5, r4, r7
	eors	r7, r7, r3
	eor	r8, r8, r7
	str	r8, [ip, #24]
	vmov	r8, s8
	eor	r8, r8, r7
	ldr	r7, [ip, #44]
	str	r8, [ip, #48]
	eors	r7, r7, r3
	ldr	r3, [ip, #28]
	vmov	r8, s1
	eor	r3, r3, r8
	vmov	r8, s6
	str	r3, [ip, #156]
	eor	r8, r8, r3
	eor	r8, r8, r9
	vmov	s6, r5
	vmov	r5, s10
	str	r8, [ip, #16]
	eors	r3, r3, r5
	eors	r7, r7, r3
	vmov	r8, s6
	vmov	r5, s0
	eors	r7, r7, r4
	eor	r7, r7, r10
	str	r7, [ip, #44]
	eor	r7, r5, r0
	eors	r7, r7, r4
	vmov	r4, s3
	eors	r4, r4, r0
	ldr	r0, [ip, #128]
	eors	r4, r4, r3
	eor	r4, r4, r9
	eors	r2, r2, r0
	str	r4, [ip, #60]
	eors	r3, r3, r2
	ldr	r9, [ip, #32]
	str	r2, [ip, #128]
	eor	r2, r2, lr
	vmov	r0, s14
	eor	r9, r9, r5
	eors	r0, r0, r2
	eor	fp, fp, r3
	str	r0, [ip, #40]
	str	fp, [ip, #20]
	vmov	r4, s7
	str	r9, [ip, #160]
	ldr	r0, [ip, #8]
	eors	r0, r0, r4
	eors	r4, r4, r1
	eors	r6, r6, r0
	str	r0, [ip, #136]
	eor	r0, r0, r9
	eors	r6, r6, r3
	str	r6, [ip, #4]
	eor	r4, r4, r8
	vmov	r6, s4
	eors	r3, r3, r6
	eors	r4, r4, r3
	eors	r6, r6, r0
	eors	r7, r7, r3
	str	r7, [ip, #32]
	eors	r1, r1, r0
	str	r4, [ip, #8]
	eor	r8, r1, r8
	vmov	r3, s5
	eor	r3, r3, r9
	eor	r3, r3, r10
	eor	r3, r3, lr
	str	r3, [ip, #0]
	vmov	r0, s12
	vmov	r3, s13
	eors	r3, r3, r6
	eors	r0, r0, r3
	str	r0, [ip, #36]
	vmov	r0, s2
	eors	r0, r0, r3
	str	r0, [ip, #12]
	vmov	r0, s1
	eor	r0, r0, r8
	str	r0, [ip, #28]
	vmov	r0, s9
	eor	r0, r0, r8
	str	r0, [ip, #52]
	ldr	r0, [ip, #56]
	eors	r0, r0, r1
	eors	r0, r0, r2
	str	r0, [ip, #56]
	add	ip, ip, #64
	ldr	r1, [ip, #44]
	ldr	r8, [ip, #180]
	ldr	r9, [ip, #184]
	ldr	r4, [ip, #56]
	vmov	s0, r1
	eor	r9, r4, r9
	ldr	r7, [ip, #176]
	ldr	lr, [ip, #132]
	ldr	r1, [ip, #136]
	ldr	r6, [ip, #140]
	ldr	r3, [ip, #144]
	ldr	r0, [ip, #148]
	vmov	s1, lr
	ldr	lr, [ip, #8]
	ldr	r10, [ip, #12]
	ldr	fp, [ip, #16]
	eor	r6, r6, r10
	vmov	s2, r8
	vmov	s3, r7
	ldr	r8, [ip, #20]
	eor	r3, fp, r3
	eor	lr, lr, r1
	eor	r0, r0, r8
	ldr	r5, [ip, #0]
	eors	r1, r1, r3
	vmov	s4, r1
	ldr	r1, [ip, #152]
	ldr	r7, [ip, #36]
	vmov	s5, r1
	ldr	r1, [ip, #156]
	ldr	r4, [ip, #160]
	ldr	r2, [ip, #32]
	str	r3, [ip, #144]
	eors	r2, r2, r4
	eor	r8, r5, r6
	eor	r8, r8, r2
	str	r2, [ip, #160]
	eors	r4, r4, r0
	eor	r2, r2, lr
	eor	r8, r8, r9
	vmov	s7, r4
	vmov	s8, r8
	str	r9, [ip, #184]
	str	r0, [ip, #148]
	str	r6, [ip, #140]
	vmov	s6, r6
	ldr	r6, [ip, #164]
	ldr	r10, [ip, #168]
	eors	r6, r6, r7
	str	lr, [ip, #136]
	ldr	r8, [ip, #48]
	vmov	r4, s3
	eor	r8, r4, r8
	str	r8, [ip, #176]
	vmov	s9, r2
	vmov	r4, s2
	eor	r2, r4, r9
	vmov	s10, r2
	ldr	r2, [ip, #128]
	eor	r9, r3, r9
	eors	r5, r5, r2
	ldr	r2, [ip, #28]
	vmov	s12, r9
	eors	r2, r2, r1
	vmov	s11, r1
	eor	fp, fp, r8
	eor	fp, fp, r2
	vmov	s14, fp
	vmov	fp, s6
	str	r5, [ip, #128]
	str	r2, [ip, #156]
	vmov	r4, s1
	ldr	r9, [ip, #4]
	ldr	r1, [ip, #60]
	eor	r9, r4, r9
	eors	r4, r4, r5
	eor	r4, r4, lr
	ldr	lr, [ip, #188]
	str	r9, [ip, #132]
	eor	lr, r1, lr
	eor	r3, lr, r3
	vmov	s1, r3
	ldr	r3, [ip, #40]
	eor	r7, r7, fp
	eor	r3, r3, r10
	eor	r10, r10, lr
	eor	r10, r10, r0
	vmov	s13, r10
	ldr	r10, [ip, #12]
	str	r6, [ip, #164]
	eor	r10, r10, r6
	eor	r6, fp, r6
	ldr	fp, [ip, #56]
	str	lr, [ip, #188]
	eor	r7, r7, lr
	eor	lr, r3, lr
	eor	r4, r4, lr
	vmov	s15, r4
	str	r3, [ip, #168]
	eor	fp, fp, r3
	eor	r3, r3, r9
	eor	r10, r10, lr
	eor	r0, r0, lr
	vmov	lr, s12
	eor	r9, r9, lr
	vmov	lr, s9
	eor	fp, fp, lr
	vmov	s6, fp
	vmov	r4, s2
	ldr	fp, [ip, #52]
	eors	r1, r1, r3
	eor	fp, fp, r4
	str	fp, [ip, #180]
	eor	r2, r2, fp
	eor	fp, lr, r9
	vmov	r4, s4
	eors	r4, r4, r2
	vmov	s2, r4
	vmov	r4, s0
	ldr	lr, [ip, #172]
	vmov	s0, r0
	eor	lr, lr, r4
	eors	r4, r4, r2
	eors	r4, r4, r0
	eor	r4, r4, r9
	str	r4, [ip, #44]
	str	lr, [ip, #172]
	ldr	r4, [ip, #24]
	vmov	r9, s5
	eor	r4, r4, r9
	eor	r8, r8, r4
	eor	fp, r8, fp
	ldr	r0, [ip, #20]
	eor	r7, r7, fp
	eors	r0, r0, r4
	eors	r0, r0, r5
	eors	r0, r0, r2
	eors	r0, r0, r3
	eors	r2, r2, r6
	str	r4, [ip, #152]
	str	r7, [ip, #36]
	vmov	r4, s8
	eor	r10, r10, fp
	str	r0, [ip, #20]
	vmov	r0, s15
	eors	r0, r0, r2
	str	r0, [ip, #4]
	eors	r1, r1, r2
	str	r1, [ip, #60]
	eor	r6, lr, r6
	eor	r5, r5, r8
	vmov	r7, s7
	eors	r7, r7, r5
	eors	r7, r7, r2
	eor	r3, lr, r3
	eor	r4, r4, r8
	eors	r4, r4, r3
	vmov	r0, s14
	eors	r0, r0, r3
	str	r0, [ip, #16]
	vmov	r0, s2
	vmov	r2, s3
	vmov	r3, s1
	eors	r2, r2, r6
	eors	r2, r2, r3
	eors	r7, r7, r3
	str	r2, [ip, #48]
	str	r10, [ip, #12]
	str	r4, [ip, #0]
	vmov	r1, s6
	eor	lr, lr, r5
	eor	r1, r1, lr
	str	r1, [ip, #56]
	vmov	r1, s13
	eor	r1, r1, lr
	str	r1, [ip, #40]
	eors	r0, r0, r5
	vmov	r1, s12
	eor	r9, r9, r6
	eor	r9, r9, r1
	vmov	r1, s0
	eors	r1, r1, r6
	eors	r0, r0, r1
	vmov	r2, s9
	str	r0, [ip, #8]
	str	r9, [ip, #24]
	str	r7, [ip, #32]
	vmov	r0, s10
	eors	r2, r2, r1
	eors	r0, r0, r2
	str	r0, [ip, #52]
	vmov	r0, s11
	eors	r0, r0, r2
	str	r0, [ip, #28]
	add	ip, ip, #192
	ldr	r0, [ip, #152]
	ldr	r2, [ip, #136]
	ldr	r7, [ip, #140]
	ldr	r1, [ip, #24]
	ldr	r3, [ip, #8]
	ldr	r6, [ip, #12]
	eors	r1, r1, r0
	eors	r3, r3, r2
	eors	r6, r6, r7
	ldr	r8, [ip, #164]
	str	r1, [ip, #152]
	eor	r9, r8, r6
	ldr	r4, [ip, #52]
	ldr	r5, [ip, #180]
	str	r3, [ip, #136]
	eors	r5, r5, r4
	str	r5, [ip, #180]
	ldr	r10, [ip, #188]
	ldr	fp, [ip, #60]
	eor	r9, r9, r3
	eor	fp, fp, r10
	vmov	s0, r3
	ldr	lr, [ip, #176]
	ldr	r3, [ip, #48]
	vmov	s1, r2
	eor	r3, r3, lr
	eor	r4, fp, r3
	eor	r2, r1, r4
	vmov	s2, r4
	vmov	s3, r1
	vmov	s4, r3
	ldr	r4, [ip, #132]
	ldr	r1, [ip, #4]
	ldr	r10, [ip, #184]
	eors	r4, r4, r1
	ldr	lr, [ip, #56]
	ldr	r1, [ip, #16]
	eor	r10, r10, lr
	ldr	r3, [ip, #144]
	vmov	s6, r4
	eors	r3, r3, r1
	eor	r1, r3, r4
	ldr	r4, [ip, #36]
	vmov	s5, r1
	eor	r8, r8, r4
	eor	lr, r10, r1
	eor	r1, r2, lr
	eor	r9, r9, r1
	vmov	s7, r2
	str	r9, [ip, #36]
	ldr	r2, [ip, #148]
	ldr	r9, [ip, #20]
	vmov	s8, r2
	eor	r9, r2, r9
	ldr	r2, [ip, #172]
	vmov	s9, r0
	eor	r0, r2, fp
	vmov	s10, fp
	str	r9, [ip, #148]
	vmov	s11, r9
	eor	r0, r0, r9
	ldr	fp, [ip, #28]
	ldr	r9, [ip, #156]
	vmov	s12, r5
	eor	r9, r9, fp
	eor	fp, r9, r5
	eor	r0, r0, fp
	eor	r0, r0, lr
	ldr	lr, [ip, #44]
	str	r0, [ip, #44]
	eor	r2, r2, lr
	ldr	r0, [ip, #32]
	ldr	r5, [ip, #160]
	ldr	r4, [ip, #40]
	eors	r0, r0, r5
	ldr	r5, [ip, #168]
	vmov	s13, r10
	eors	r4, r4, r5
	eors	r7, r7, r4
	eor	r7, r7, r8
	eors	r7, r7, r0
	eors	r7, r7, r1
	str	r7, [ip, #12]
	eor	r7, r6, r8
	vmov	s14, r8
	str	r10, [ip, #184]
	eor	lr, r10, r7
	vmov	r10, s9
	eor	r10, r10, r9
	vmov	s9, r0
	eor	r1, r2, r3
	eor	r10, r10, lr
	eor	r10, r10, r1
	str	r10, [ip, #24]
	str	r2, [ip, #172]
	ldr	r10, [ip, #128]
	ldr	r0, [ip, #0]
	vmov	r8, s11
	eor	r10, r0, r10
	vmov	r0, s7
	eor	r0, r10, r0
	eor	r5, fp, r0
	vmov	s7, r0
	ldr	r0, [ip, #160]
	eors	r5, r5, r3
	eors	r0, r0, r6
	eor	r0, r0, r8
	eors	r0, r0, r5
	str	r3, [ip, #144]
	str	r0, [ip, #32]
	vmov	r3, s6
	ldr	r0, [ip, #188]
	str	r6, [ip, #140]
	eors	r0, r0, r3
	vmov	s15, r6
	eor	fp, r4, fp
	eor	r0, r0, lr
	eor	r0, r0, fp
	str	r0, [ip, #60]
	vmov	r0, s10
	eors	r7, r7, r0
	str	r9, [ip, #156]
	ldr	r6, [ip, #176]
	vmov	r0, s12
	eors	r6, r6, r0
	eors	r6, r6, r7
	eors	r6, r6, r1
	str	r6, [ip, #48]
	eors	r2, r2, r4
	vmov	r1, s4
	ldr	r0, [ip, #16]
	eor	r6, r8, r2
	eors	r0, r0, r1
	eor	r0, r0, r9
	eors	r0, r0, r3
	eors	r0, r0, r6
	str	r0, [ip, #16]
	str	r3, [ip, #132]
	vmov	r0, s8
	vmov	r9, s3
	eor	r0, r0, r9
	eor	r0, r0, r10
	vmov	r1, s5
	eors	r0, r0, r1
	eor	r0, r0, fp
	str	r0, [ip, #20]
	vmov	r1, s14
	vmov	r0, s1
	eors	r0, r0, r1
	eors	r0, r0, r6
	eors	r0, r0, r5
	str	r0, [ip, #8]
	ldr	r0, [ip, #168]
	str	r1, [ip, #164]
	eor	r0, r0, r8
	vmov	r5, s7
	eors	r0, r0, r5
	str	r0, [ip, #40]
	vmov	r8, s9
	ldr	r0, [ip, #52]
	vmov	r1, s2
	eors	r0, r0, r1
	eor	r0, r0, lr
	vmov	r1, s0
	eor	lr, r1, r8
	eor	r6, r6, lr
	eors	r0, r0, r6
	str	r0, [ip, #52]
	ldr	r0, [ip, #4]
	str	r10, [ip, #128]
	eors	r0, r0, r1
	eors	r0, r0, r7
	eor	r0, r0, fp
	str	r0, [ip, #4]
	ldr	r0, [ip, #28]
	str	r4, [ip, #168]
	eor	r0, r0, r9
	eors	r0, r0, r7
	eors	r0, r0, r6
	str	r0, [ip, #28]
	vmov	r0, s10
	str	r0, [ip, #188]
	ldr	r0, [ip, #56]
	vmov	r1, s15
	eors	r0, r0, r2
	eors	r0, r0, r5
	eor	r0, r0, lr
	str	r0, [ip, #56]
	ldr	r0, [ip, #0]
	vmov	r3, s13
	eors	r0, r0, r1
	vmov	r1, s4
	eor	r0, r0, r9
	eors	r0, r0, r1
	eors	r0, r0, r3
	eors	r0, r0, r2
	eor	r0, r0, r8
	str	r8, [ip, #160]
	str	r1, [ip, #176]
	str	r0, [ip, #0]
	add	ip, ip, #64
	ldr	fp, [ip, #24]
	ldr	lr, [ip, #28]
	ldr	r6, [ip, #4]
	ldr	r7, [ip, #8]
	ldr	r8, [ip, #12]
	ldr	r9, [ip, #16]
	ldr	r10, [ip, #20]
	vmov	s0, r6
	ldr	r6, [ip, #32]
	ldr	r2, [ip, #36]
	vmov	s3, r6
	vmov	s1, lr
	ldr	r6, [ip, #48]
	vmov	s5, fp
	vmov	s2, r2
	vmov	s6, r9
	vmov	s4, r6
	ldr	r5, [ip, #188]
	ldr	r9, [ip, #60]
	ldr	r3, [ip, #180]
	ldr	r4, [ip, #184]
	eor	r5, r5, r9
	ldr	r6, [ip, #52]
	ldr	fp, [ip, #56]
	eors	r3, r3, r6
	eor	r4, r4, fp
	ldr	r6, [ip, #0]
	ldr	fp, [ip, #136]
	vmov	s7, r6
	eor	fp, fp, r7
	ldr	r6, [ip, #140]
	ldr	r9, [ip, #144]
	eor	r6, r6, r8
	vmov	r7, s6
	eor	r9, r9, r7
	ldr	r0, [ip, #168]
	ldr	r1, [ip, #172]
	ldr	lr, [ip, #40]
	ldr	r2, [ip, #44]
	eor	r0, r0, lr
	eors	r1, r1, r2
	eor	r7, r1, fp
	str	r4, [ip, #184]
	vmov	s9, r4
	ldr	r4, [ip, #148]
	vmov	s8, r3
	eor	r4, r4, r10
	str	r3, [ip, #180]
	str	r6, [ip, #140]
	ldr	r3, [ip, #164]
	str	r1, [ip, #172]
	str	fp, [ip, #136]
	vmov	s12, fp
	str	r0, [ip, #168]
	vmov	s11, r0
	str	r5, [ip, #188]
	str	r4, [ip, #148]
	str	r9, [ip, #144]
	vmov	r2, s5
	ldr	r10, [ip, #152]
	ldr	lr, [ip, #160]
	eor	r10, r10, r2
	vmov	r8, s3
	eor	lr, lr, r8
	eor	r8, r10, r9
	vmov	s10, r7
	str	lr, [ip, #160]
	eor	r7, r10, lr
	str	r10, [ip, #152]
	vmov	fp, s9
	eor	r0, r1, r6
	eor	r0, fp, r0
	vmov	fp, s2
	eor	r3, r3, fp
	eor	fp, r10, r5
	vmov	s13, fp
	eor	fp, r4, r1
	vmov	s15, r10
	vmov	s14, r4
	str	r3, [ip, #164]
	vmov	r10, s1
	ldr	r4, [ip, #156]
	eor	r7, r7, fp
	eor	r4, r4, r10
	eor	r10, r5, r3
	eors	r3, r3, r4
	eor	r3, r3, r8
	eors	r3, r3, r0
	eors	r3, r3, r2
	str	r3, [ip, #24]
	vmov	s5, r8
	str	r4, [ip, #156]
	vmov	r3, s4
	ldr	r2, [ip, #176]
	vmov	r8, s8
	eors	r2, r2, r3
	eors	r1, r1, r2
	eor	r1, r1, r9
	eor	r9, r5, r9
	eor	r1, r1, r8
	eor	r9, r9, fp
	vmov	s8, r9
	eor	r9, r2, lr
	eor	r9, r9, r5
	eor	r9, r9, r6
	eor	r6, r6, r10
	vmov	r5, s12
	eor	r10, r5, r10
	eors	r1, r1, r6
	eors	r1, r1, r3
	str	r1, [ip, #48]
	vmov	s4, r9
	str	r2, [ip, #176]
	eor	r8, r4, r8
	eors	r5, r5, r6
	vmov	r1, s11
	eor	r3, r1, r5
	eors	r7, r7, r3
	vmov	r9, s1
	eor	r7, r7, r9
	str	r7, [ip, #28]
	vmov	r7, s0
	eor	r3, r8, r3
	eors	r3, r3, r7
	str	r3, [ip, #4]
	ldr	r3, [ip, #132]
	vmov	s0, r10
	eors	r3, r3, r7
	eor	r7, r2, r5
	eors	r2, r2, r1
	eors	r4, r4, r3
	str	r3, [ip, #132]
	eor	lr, lr, r2
	vmov	r9, s10
	vmov	r10, s15
	eor	r10, r10, lr
	eor	r10, r10, r0
	vmov	r0, s7
	eor	r10, r10, r0
	str	r10, [ip, #0]
	ldr	r10, [ip, #128]
	eor	r9, r9, lr
	eor	r10, r10, r0
	vmov	r0, s13
	eor	r0, r10, r0
	vmov	s1, r10
	str	r10, [ip, #128]
	eor	r9, r9, r0
	ldr	r10, [ip, #56]
	eor	r9, r9, r10
	str	r9, [ip, #56]
	eor	r9, r6, lr
	eors	r6, r6, r1
	eors	r1, r1, r3
	vmov	r10, s9
	eor	r3, r3, r10
	eor	r10, r10, fp
	eor	r10, r10, lr
	eor	r10, r10, r5
	eor	fp, r2, fp
	ldr	r5, [ip, #52]
	eor	r4, r4, fp
	eor	r10, r10, r5
	vmov	r5, s14
	eors	r2, r2, r5
	eors	r2, r2, r0
	ldr	r0, [ip, #40]
	str	r10, [ip, #52]
	eors	r2, r2, r0
	vmov	r0, s6
	eors	r4, r4, r0
	str	r2, [ip, #40]
	vmov	r0, s5
	eor	r2, r0, r3
	eor	r3, r8, r3
	eor	r8, r8, r0
	vmov	r0, s1
	eor	r0, r0, r8
	eors	r5, r5, r0
	str	r4, [ip, #16]
	eor	r9, r9, r2
	eors	r7, r7, r2
	ldr	r2, [ip, #12]
	eors	r6, r6, r3
	eor	r9, r9, r2
	vmov	r2, s8
	eors	r2, r2, r3
	ldr	r3, [ip, #44]
	str	r9, [ip, #12]
	eors	r2, r2, r3
	str	r2, [ip, #44]
	vmov	r2, s0
	eors	r2, r2, r0
	vmov	r0, s4
	eors	r0, r0, r5
	vmov	r3, s3
	eors	r0, r0, r3
	str	r0, [ip, #32]
	vmov	r0, s2
	eors	r7, r7, r0
	eor	r2, r2, fp
	eors	r1, r1, r5
	ldr	r0, [ip, #20]
	str	r7, [ip, #36]
	eors	r1, r1, r0
	ldr	r0, [ip, #8]
	str	r1, [ip, #20]
	eors	r2, r2, r0
	ldr	r0, [ip, #60]
	str	r2, [ip, #8]
	eors	r6, r6, r0
	str	r6, [ip, #60]
	add	ip, ip, #192
	ldr	r0, [ip, #148]
	ldr	r1, [ip, #20]
	ldr	r3, [ip, #172]
	eors	r1, r1, r0
	ldr	r2, [ip, #44]
	ldr	lr, [ip, #48]
	eors	r2, r2, r3
	ldr	r4, [ip, #16]
	ldr	r7, [ip, #168]
	eor	r5, r4, r2
	ldr	r8, [ip, #40]
	ldr	r6, [ip, #156]
	eor	r7, r8, r7
	ldr	r9, [ip, #28]
	eors	r5, r5, r1
	eor	r10, r9, r7
	eor	fp, r6, r10
	vmov	s0, r10
	ldr	r10, [ip, #176]
	eor	r5, r5, fp
	eor	lr, r10, lr
	ldr	r10, [ip, #24]
	ldr	r6, [ip, #152]
	ldr	r8, [ip, #4]
	eor	r6, r10, r6
	eor	r9, lr, r6
	ldr	r10, [ip, #132]
	vmov	s4, lr
	eor	r10, r8, r10
	eor	r8, r10, r9
	eor	r5, r5, r8
	vmov	s1, r9
	str	r5, [ip, #16]
	ldr	r5, [ip, #184]
	ldr	lr, [ip, #188]
	ldr	r9, [ip, #56]
	str	r7, [ip, #168]
	eor	r9, r5, r9
	eor	r3, r3, r9
	vmov	s2, r9
	ldr	r5, [ip, #160]
	ldr	r9, [ip, #32]
	eor	r3, r3, r10
	eor	r9, r9, r5
	eor	r3, r3, r9
	vmov	s3, r9
	ldr	r9, [ip, #52]
	ldr	r5, [ip, #180]
	str	r1, [ip, #148]
	eor	r5, r5, r9
	ldr	r9, [ip, #144]
	eor	fp, r5, fp
	eor	r4, r4, r9
	ldr	r9, [ip, #60]
	eors	r0, r0, r7
	eor	r9, lr, r9
	eor	lr, r9, r4
	vmov	s5, r9
	eors	r0, r0, r4
	vmov	s13, r7
	str	r4, [ip, #144]
	eor	r9, lr, fp
	vmov	s6, lr
	eor	lr, r1, r9
	eor	r3, r3, lr
	str	r3, [ip, #44]
	vmov	s7, lr
	ldr	r3, [ip, #8]
	str	r5, [ip, #180]
	eor	lr, r3, r8
	eor	lr, lr, r9
	vmov	s8, r8
	ldr	r9, [ip, #36]
	ldr	r8, [ip, #164]
	ldr	r3, [ip, #140]
	eor	r9, r9, r8
	ldr	r8, [ip, #12]
	eor	r1, r9, r1
	eor	r8, r3, r8
	ldr	r4, [ip, #24]
	vmov	s9, r2
	eor	r3, r2, r8
	eor	r2, r3, r1
	eor	lr, lr, r2
	vmov	s10, r2
	ldr	r2, [ip, #8]
	str	lr, [ip, #8]
	eor	lr, r6, r5
	vmov	s12, r6
	str	r10, [ip, #132]
	eor	r0, r0, r10
	ldr	r6, [ip, #128]
	ldr	r7, [ip, #0]
	eor	fp, r9, fp
	eors	r6, r6, r7
	eors	r0, r0, r6
	eor	r0, r0, lr
	str	r0, [ip, #20]
	vmov	s14, lr
	vmov	r7, s4
	ldr	r0, [ip, #188]
	vmov	lr, s5
	eors	r0, r0, r7
	eor	r0, r0, r8
	eor	r0, r0, r10
	eor	r0, r0, fp
	str	r0, [ip, #60]
	ldr	r0, [ip, #40]
	vmov	r10, s9
	eor	r0, r0, r10
	vmov	r10, s3
	eor	r0, r0, lr
	eor	r0, r0, r10
	eors	r0, r0, r1
	vmov	r7, s1
	vmov	s15, r8
	eor	r8, r7, r6
	eor	r0, r0, r8
	str	r0, [ip, #40]
	ldr	r0, [ip, #136]
	eors	r4, r4, r1
	eors	r2, r2, r0
	ldr	r0, [ip, #4]
	str	lr, [ip, #188]
	eor	r0, r0, lr
	eors	r0, r0, r2
	eor	r0, r0, fp
	str	r0, [ip, #4]
	vmov	r0, s2
	eors	r3, r3, r0
	eors	r4, r4, r3
	str	r4, [ip, #24]
	ldr	r4, [ip, #164]
	ldr	fp, [ip, #160]
	str	r10, [ip, #160]
	eors	r4, r4, r2
	ldr	lr, [ip, #156]
	ldr	r7, [ip, #28]
	str	r9, [ip, #164]
	eor	lr, lr, r7
	ldr	r7, [ip, #176]
	str	lr, [ip, #156]
	eor	r7, r7, r9
	eors	r7, r7, r5
	vmov	r5, s6
	eors	r7, r7, r5
	eors	r7, r7, r3
	str	r7, [ip, #48]
	vmov	r7, s15
	vmov	s3, r9
	vmov	lr, s7
	eor	fp, fp, r7
	eor	fp, fp, lr
	eor	fp, fp, r8
	ldr	r8, [ip, #140]
	str	r7, [ip, #140]
	str	fp, [ip, #32]
	vmov	r7, s13
	eor	r10, r10, r2
	eor	r7, r7, r10
	eor	fp, r3, r7
	str	r2, [ip, #136]
	vmov	r2, s0
	eors	r2, r2, r5
	eors	r4, r4, r3
	ldr	lr, [ip, #52]
	vmov	r9, s4
	eor	lr, lr, r9
	eor	lr, lr, r1
	eor	lr, lr, fp
	str	lr, [ip, #52]
	ldr	r1, [ip, #184]
	vmov	lr, s9
	vmov	r9, s14
	eor	r1, r1, lr
	eors	r7, r7, r6
	eors	r1, r1, r7
	eor	r1, r1, r9
	str	r1, [ip, #56]
	vmov	r1, s12
	str	r1, [ip, #152]
	vmov	r1, s8
	eors	r1, r1, r5
	eors	r4, r4, r1
	str	r6, [ip, #128]
	str	r0, [ip, #184]
	str	lr, [ip, #172]
	str	r4, [ip, #36]
	vmov	r3, s10
	eor	r2, r2, r10
	eors	r2, r2, r3
	str	r2, [ip, #28]
	vmov	r3, s1
	ldr	r2, [ip, #0]
	eors	r2, r2, r3
	eor	r2, r2, fp
	str	r2, [ip, #0]
	vmov	r2, s3
	eor	r8, r8, r2
	eor	r8, r8, r0
	vmov	r0, s4
	eor	r8, r8, r7
	eor	r8, r8, r1
	str	r8, [ip, #12]
	str	r0, [ip, #176]
	add	ip, ip, #64
	ldr	r2, [ip, #160]
	ldr	r3, [ip, #164]
	ldr	r4, [ip, #168]
	ldr	r5, [ip, #172]
	ldr	r6, [ip, #176]
	ldr	r7, [ip, #180]
	ldr	r8, [ip, #184]
	ldr	r9, [ip, #188]
	ldr	fp, [ip, #8]
	ldr	r1, [ip, #16]
	vmov	s0, fp
	ldr	fp, [ip, #24]
	ldr	lr, [ip, #36]
	ldr	r0, [ip, #40]
	vmov	s3, r1
	vmov	s1, fp
	ldr	fp, [ip, #28]
	ldr	r1, [ip, #44]
	vmov	s2, fp
	ldr	fp, [ip, #60]
	vmov	s4, r6
	vmov	s5, r2
	ldr	r6, [ip, #52]
	ldr	r2, [ip, #56]
	eors	r7, r7, r6
	eor	r2, r8, r2
	eors	r1, r1, r5
	eors	r4, r4, r0
	eor	r8, r8, r1
	vmov	s6, r8
	eor	fp, fp, r9
	eor	lr, lr, r3
	eors	r0, r0, r1
	ldr	r10, [ip, #4]
	ldr	r8, [ip, #132]
	str	r1, [ip, #172]
	eor	r8, r10, r8
	eors	r5, r5, r2
	str	r2, [ip, #184]
	vmov	s7, r2
	ldr	r2, [ip, #140]
	str	fp, [ip, #188]
	vmov	s8, r2
	ldr	r2, [ip, #148]
	str	r8, [ip, #132]
	eor	r5, r5, r8
	vmov	s9, r8
	str	r4, [ip, #168]
	str	lr, [ip, #164]
	str	r7, [ip, #180]
	eor	r0, r0, fp
	vmov	r6, s5
	ldr	r8, [ip, #32]
	vmov	s14, r2
	eor	r8, r6, r8
	eor	r5, r5, r8
	vmov	s10, r5
	vmov	r5, s4
	eor	r10, r5, lr
	eor	r10, r10, r7
	eors	r7, r7, r4
	vmov	s11, r10
	str	r8, [ip, #160]
	eor	r0, r0, r8
	vmov	s12, r7
	vmov	r10, s3
	eor	r7, r10, r4
	ldr	r10, [ip, #20]
	eors	r7, r7, r1
	eor	r10, r10, r2
	eor	r7, r7, r10
	vmov	s13, r7
	str	r10, [ip, #148]
	vmov	r2, s8
	ldr	r7, [ip, #12]
	eors	r7, r7, r2
	eors	r6, r6, r7
	vmov	s5, r6
	eor	r2, r2, lr
	eor	r9, r9, r7
	str	r7, [ip, #140]
	eors	r1, r1, r7
	vmov	r7, s7
	eors	r2, r2, r7
	eors	r7, r7, r1
	vmov	s7, r2
	ldr	r6, [ip, #136]
	vmov	r2, s0
	eors	r6, r6, r2
	eor	r8, r8, r6
	vmov	r2, s6
	eor	r2, r2, r8
	eor	r4, r4, r8
	eor	r8, lr, r10
	eor	r0, r0, r8
	vmov	s6, r0
	eor	r1, r1, r8
	ldr	r0, [ip, #4]
	vmov	s4, r2
	eor	r0, r0, fp
	vmov	r2, s1
	vmov	s1, r10
	eors	r3, r3, r6
	str	r6, [ip, #136]
	eors	r0, r0, r6
	ldr	r6, [ip, #48]
	eor	r8, r8, r7
	eors	r6, r6, r5
	vmov	r5, s9
	eor	r9, r9, r6
	vmov	s8, r7
	eor	r7, r2, r8
	str	r7, [ip, #24]
	ldr	r7, [ip, #152]
	eor	r9, r9, r5
	eors	r2, r2, r7
	str	r6, [ip, #176]
	vmov	r7, s3
	ldr	r10, [ip, #144]
	str	r2, [ip, #152]
	eor	r7, r7, r10
	vmov	r10, s14
	eor	r10, r10, r7
	eor	r10, r10, r5
	vmov	s3, r10
	ldr	r10, [ip, #52]
	eor	fp, fp, r7
	eor	r10, r10, r6
	str	r7, [ip, #144]
	eors	r6, r6, r2
	eors	r5, r5, r6
	eor	r10, r10, r4
	eor	r10, r10, r8
	str	r10, [ip, #52]
	ldr	r7, [ip, #0]
	eor	r8, fp, r4
	vmov	r10, s2
	vmov	s9, r4
	eor	r4, r10, r8
	eors	r4, r4, r1
	str	r4, [ip, #28]
	ldr	r4, [ip, #156]
	eors	r3, r3, r5
	eor	r10, r10, r4
	vmov	r4, s13
	eor	r4, r4, r10
	eors	r4, r4, r5
	str	r4, [ip, #16]
	str	r10, [ip, #156]
	vmov	r4, s12
	eor	r10, r4, r10
	eor	lr, lr, r10
	eor	r9, r9, lr
	eor	r0, r0, lr
	str	r9, [ip, #60]
	str	r0, [ip, #4]
	eor	r10, fp, r10
	vmov	r0, s1
	vmov	r9, s8
	eor	fp, fp, r9
	eor	r3, r3, fp
	str	r3, [ip, #36]
	vmov	r3, s11
	eor	r3, r3, fp
	str	r3, [ip, #48]
	eor	r0, r0, r10
	vmov	r3, s10
	eors	r3, r3, r0
	str	r3, [ip, #44]
	vmov	r3, s0
	eors	r3, r3, r5
	eor	r3, r3, r10
	eors	r3, r3, r1
	str	r3, [ip, #8]
	ldr	r1, [ip, #128]
	vmov	r3, s7
	eors	r1, r1, r7
	eors	r3, r3, r1
	eors	r2, r2, r1
	eors	r3, r3, r5
	str	r1, [ip, #128]
	eor	r3, r3, r8
	eors	r4, r4, r2
	vmov	r2, s3
	eors	r2, r2, r4
	str	r2, [ip, #20]
	vmov	r2, s4
	eors	r2, r2, r4
	str	r2, [ip, #56]
	eors	r7, r7, r6
	str	r3, [ip, #12]
	vmov	r2, s6
	eors	r1, r1, r6
	eors	r2, r2, r1
	str	r2, [ip, #40]
	vmov	r2, s5
	eors	r2, r2, r1
	eors	r2, r2, r0
	str	r2, [ip, #32]
	eor	r7, r7, r9
	vmov	r0, s9
	eors	r7, r7, r0
	str	r7, [ip, #0]
	add	ip, ip, #192
	ldr	r0, [ip, #12]
	ldr	r2, [ip, #140]
	ldr	r1, [ip, #136]
	eors	r2, r2, r0
	ldr	r7, [ip, #8]
	ldr	r3, [ip, #148]
	eors	r1, r1, r7
	eor	r8, r1, r2
	ldr	r9, [ip, #20]
	ldr	r4, [ip, #168]
	ldr	r5, [ip, #172]
	ldr	r6, [ip, #176]
	eor	r3, r3, r9
	ldr	fp, [ip, #40]
	ldr	lr, [ip, #44]
	eor	r4, r4, fp
	eor	r5, r5, lr
	eor	r10, r8, r3
	ldr	lr, [ip, #48]
	eor	r10, r10, r4
	eor	r6, r6, lr
	eor	r10, r10, r5
	vmov	s2, r8
	str	r2, [ip, #140]
	str	r1, [ip, #136]
	str	r3, [ip, #148]
	str	r4, [ip, #168]
	vmov	s3, r4
	ldr	lr, [ip, #36]
	ldr	r0, [ip, #164]
	str	r5, [ip, #172]
	eor	r0, r0, lr
	eor	r10, r10, r6
	str	r6, [ip, #176]
	ldr	r7, [ip, #160]
	ldr	lr, [ip, #32]
	str	r0, [ip, #164]
	eor	r7, r7, lr
	eor	lr, r7, r0
	vmov	s0, r2
	vmov	s1, lr
	eor	r2, lr, r6
	str	r7, [ip, #160]
	ldr	lr, [ip, #52]
	ldr	r9, [ip, #56]
	ldr	r8, [ip, #180]
	ldr	r4, [ip, #184]
	eor	r8, r8, lr
	eor	r4, r4, r9
	eor	r2, r2, r8
	eors	r2, r2, r4
	eor	r2, r2, r10
	eor	lr, lr, r2
	str	r8, [ip, #180]
	ldr	r2, [ip, #0]
	ldr	r10, [ip, #128]
	str	r4, [ip, #184]
	eor	r10, r10, r2
	str	lr, [ip, #52]
	str	r10, [ip, #128]
	eor	lr, r10, r3
	vmov	s4, r3
	ldr	r3, [ip, #152]
	ldr	r2, [ip, #24]
	vmov	s5, r6
	eors	r3, r3, r2
	eor	lr, lr, r3
	eor	lr, lr, r7
	eor	r2, r0, r5
	eors	r2, r2, r6
	eor	lr, lr, r5
	eor	lr, lr, r8
	eor	r2, r2, r8
	vmov	s6, r0
	str	r3, [ip, #152]
	ldr	r6, [ip, #60]
	ldr	r0, [ip, #188]
	eor	lr, lr, r4
	eors	r0, r0, r6
	eors	r2, r2, r4
	eors	r2, r2, r0
	eor	r2, r2, lr
	eor	fp, fp, r2
	str	fp, [ip, #40]
	eor	r2, r10, r1
	eors	r2, r2, r3
	str	r0, [ip, #188]
	eors	r2, r2, r7
	vmov	fp, s3
	eor	r2, r2, fp
	eors	r2, r2, r4
	eor	lr, r5, r8
	eors	r2, r2, r0
	eor	lr, lr, r2
	eor	r9, r9, lr
	str	r9, [ip, #56]
	vmov	s9, r5
	ldr	r2, [ip, #4]
	ldr	r9, [ip, #132]
	vmov	s7, r10
	eor	r9, r9, r2
	vmov	r6, s6
	eor	lr, r10, r9
	eor	r10, lr, r6
	eor	r10, r10, fp
	eor	r10, r10, r8
	str	r9, [ip, #132]
	vmov	s8, r9
	eor	r10, r10, r0
	ldr	r9, [ip, #28]
	ldr	r5, [ip, #156]
	vmov	s10, r8
	eor	r5, r5, r9
	eor	r9, r1, r5
	eor	r9, r9, r10
	eor	r2, r2, r9
	str	r2, [ip, #4]
	str	r5, [ip, #156]
	ldr	r2, [ip, #16]
	ldr	r9, [ip, #144]
	vmov	r10, s4
	eor	r9, r9, r2
	eor	r2, r9, r10
	eor	r2, r2, fp
	eor	r2, r2, r8
	eor	r8, lr, r9
	eor	r8, r8, r10
	eor	r8, r8, r3
	eor	r8, r8, r2
	ldr	r2, [ip, #20]
	str	r9, [ip, #144]
	eor	r2, r2, r8
	str	r2, [ip, #20]
	vmov	r2, s2
	eor	r8, r2, r7
	eor	r8, r8, r6
	vmov	s12, r7
	vmov	r2, s5
	eor	r8, r8, fp
	eor	r8, r8, r2
	eor	r8, r8, r4
	eor	r8, r8, r0
	eor	lr, lr, r1
	vmov	s11, r1
	vmov	r1, s0
	eor	lr, lr, r1
	eor	lr, lr, r9
	eor	lr, lr, r3
	eor	lr, lr, r8
	ldr	r8, [ip, #12]
	vmov	r7, s8
	eor	r8, r8, lr
	str	r8, [ip, #12]
	vmov	s13, r9
	eor	r9, r7, r10
	eor	r9, r9, r3
	eor	r8, r10, fp
	vmov	lr, s9
	eor	r8, r8, lr
	eor	r8, r8, r2
	eor	r9, r9, r5
	eor	r9, r9, r8
	ldr	r8, [ip, #16]
	vmov	s14, r0
	eor	r8, r8, r9
	str	r8, [ip, #16]
	eor	r8, r5, r6
	eor	r8, r8, lr
	eor	r8, r8, r4
	eor	r9, r1, r10
	eor	r9, r9, r8
	ldr	r8, [ip, #24]
	eor	r8, r8, r9
	str	r8, [ip, #24]
	eor	r8, r1, r6
	eor	r8, r8, fp
	eor	r8, r8, lr
	eor	fp, r7, r1
	eor	r8, r8, r2
	vmov	r9, s10
	eor	r8, r8, r9
	eor	r8, r8, r0
	vmov	r7, s13
	eor	r0, fp, r7
	eor	r0, r0, r10
	eors	r0, r0, r3
	eors	r0, r0, r5
	eor	r0, r0, r8
	ldr	r8, [ip, #8]
	eor	r8, r8, r0
	vmov	r0, s7
	eors	r0, r0, r1
	str	r8, [ip, #8]
	eors	r0, r0, r7
	eor	r0, r0, r10
	eors	r0, r0, r3
	eors	r0, r0, r5
	vmov	r8, s12
	eor	r0, r0, r8
	eors	r0, r0, r6
	eor	r0, r0, lr
	eors	r0, r0, r2
	eor	r0, r0, r9
	eors	r0, r0, r4
	vmov	r1, s14
	eors	r0, r0, r1
	vmov	r9, s3
	vmov	s7, fp
	eor	fp, r9, lr
	eor	r2, fp, r4
	eors	r2, r2, r0
	ldr	r0, [ip, #32]
	eors	r0, r0, r2
	str	r0, [ip, #32]
	eor	r0, r3, r5
	eor	r0, r0, r8
	eors	r0, r0, r6
	vmov	r2, s2
	eor	r0, r0, r9
	eor	r0, r0, lr
	eors	r0, r0, r1
	eor	r1, r2, r7
	eor	r1, r1, r10
	eors	r1, r1, r0
	ldr	r0, [ip, #28]
	vmov	r10, s5
	eors	r0, r0, r1
	str	r0, [ip, #28]
	vmov	r0, s8
	eor	r1, r0, r8
	eor	r1, r1, r9
	eor	r1, r1, lr
	eor	r1, r1, r10
	eors	r1, r1, r4
	eors	r2, r2, r3
	eors	r2, r2, r1
	ldr	r1, [ip, #0]
	eor	fp, fp, r10
	eors	r1, r1, r2
	str	r1, [ip, #0]
	vmov	r2, s10
	vmov	r1, s7
	eors	r1, r1, r5
	eors	r1, r1, r6
	eor	r1, r1, lr
	vmov	s2, r5
	eor	r5, r6, r2
	eors	r1, r1, r4
	eor	fp, fp, r2
	eor	fp, fp, r1
	ldr	r1, [ip, #60]
	eors	r5, r5, r4
	eor	r1, r1, fp
	str	r1, [ip, #60]
	vmov	r1, s0
	eor	fp, r1, r7
	eor	fp, fp, lr
	eor	fp, fp, r10
	eor	fp, fp, r2
	vmov	r2, s14
	eors	r5, r5, r2
	eor	r5, r5, fp
	ldr	fp, [ip, #48]
	eor	fp, fp, r5
	vmov	r5, s11
	eors	r5, r5, r0
	eors	r5, r5, r1
	eors	r5, r5, r7
	eors	r5, r5, r3
	eor	r5, r5, r8
	eor	r5, r5, r9
	eor	r5, r5, lr
	eor	r5, r5, r10
	str	fp, [ip, #48]
	eors	r5, r5, r4
	eor	r1, r9, r2
	eors	r0, r0, r7
	ldr	r3, [ip, #36]
	eors	r1, r1, r5
	eors	r3, r3, r1
	vmov	r1, s4
	eors	r0, r0, r1
	vmov	r1, s2
	eors	r0, r0, r1
	eors	r0, r0, r6
	eor	r0, r0, r9
	eor	r0, r0, lr
	str	r3, [ip, #36]
	eor	r0, r0, r10
	vmov	r1, s10
	eors	r0, r0, r1
	vmov	r1, s1
	eor	r1, r1, r9
	eor	r1, r1, lr
	eor	r1, r1, r10
	eors	r0, r0, r2
	eors	r1, r1, r4
	eors	r1, r1, r0
	ldr	r0, [ip, #44]
	eors	r0, r0, r1
	str	r0, [ip, #44]
	add	ip, ip, #64
	ldr	r0, [ip, #44]
	ldr	r9, [ip, #176]
	ldr	r10, [ip, #180]
	ldr	fp, [ip, #184]
	ldr	lr, [ip, #188]
	ldr	r2, [ip, #52]
	ldr	r4, [ip, #60]
	eor	r2, r2, r10
	eor	lr, r4, lr
	ldr	r5, [ip, #160]
	ldr	r6, [ip, #164]
	ldr	r7, [ip, #168]
	vmov	s0, r9
	ldr	r1, [ip, #132]
	ldr	r3, [ip, #36]
	vmov	s1, r1
	eors	r6, r6, r3
	vmov	s2, r5
	vmov	s3, r0
	ldr	r4, [ip, #8]
	ldr	r0, [ip, #40]
	vmov	s4, r4
	eors	r7, r7, r0
	ldr	r8, [ip, #16]
	vmov	s7, fp
	vmov	s5, r8
	ldr	r8, [ip, #20]
	eor	r10, r10, r7
	vmov	s6, r8
	ldr	r1, [ip, #140]
	ldr	r4, [ip, #12]
	ldr	r5, [ip, #152]
	ldr	r9, [ip, #156]
	ldr	r8, [ip, #24]
	ldr	fp, [ip, #28]
	eor	r5, r8, r5
	eors	r1, r1, r4
	eor	fp, fp, r9
	eor	r4, r7, r5
	str	r7, [ip, #168]
	eor	r9, r9, r1
	str	lr, [ip, #188]
	str	r2, [ip, #180]
	str	r1, [ip, #140]
	str	r5, [ip, #152]
	eors	r7, r7, r6
	str	r6, [ip, #164]
	vmov	s12, r6
	str	fp, [ip, #156]
	eor	r9, r9, r4
	vmov	s8, r4
	vmov	s9, r10
	vmov	r4, s7
	eor	r10, r4, lr
	vmov	s10, r10
	ldr	r10, [ip, #172]
	vmov	r8, s3
	eor	r10, r10, r8
	str	r10, [ip, #172]
	eors	r0, r0, r5
	eors	r3, r3, r5
	vmov	r5, s5
	eor	r8, r5, fp
	vmov	s11, r8
	ldr	r8, [ip, #148]
	vmov	r6, s6
	eor	r8, r8, r6
	ldr	r6, [ip, #144]
	str	r8, [ip, #148]
	eors	r5, r5, r6
	str	r5, [ip, #144]
	eor	r5, lr, r5
	eors	r3, r3, r5
	vmov	s5, r3
	vmov	r3, s2
	ldr	r6, [ip, #32]
	vmov	s2, lr
	eors	r6, r6, r3
	ldr	lr, [ip, #56]
	eor	r9, r9, r5
	eor	r4, r4, lr
	eors	r3, r3, r1
	str	r6, [ip, #160]
	str	r4, [ip, #184]
	eors	r1, r1, r4
	ldr	lr, [ip, #60]
	eors	r4, r4, r6
	eor	lr, lr, r1
	vmov	s7, r4
	vmov	s13, lr
	eors	r0, r0, r6
	eor	r1, r10, r1
	ldr	r4, [ip, #136]
	vmov	lr, s4
	eor	r4, r4, lr
	str	r4, [ip, #136]
	vmov	lr, s1
	eors	r6, r6, r4
	eor	r4, lr, r4
	eor	lr, r2, fp
	eor	r7, lr, r7
	vmov	s14, r2
	eor	lr, r5, lr
	vmov	r2, s12
	eors	r5, r5, r2
	eor	r2, r2, r8
	eor	r9, r9, r2
	eors	r4, r4, r7
	vmov	s15, r7
	ldr	r7, [ip, #24]
	eor	r7, r7, fp
	vmov	fp, s9
	eors	r7, r7, r2
	eors	r7, r7, r1
	str	r7, [ip, #24]
	eor	r7, r10, r6
	eor	r9, r9, r7
	str	r9, [ip, #28]
	vmov	r9, s0
	eors	r6, r6, r1
	eor	fp, fp, r2
	eor	fp, fp, r6
	str	fp, [ip, #52]
	ldr	fp, [ip, #48]
	eor	r1, r9, r1
	eor	fp, fp, r9
	eors	r1, r1, r5
	str	r1, [ip, #48]
	vmov	r1, s4
	eor	r0, r0, fp
	eors	r0, r0, r2
	eor	r2, r2, lr
	vmov	s4, r8
	vmov	r8, s2
	vmov	s0, lr
	vmov	s2, r5
	eor	r3, r3, fp
	str	fp, [ip, #176]
	eors	r1, r1, r2
	ldr	lr, [ip, #128]
	ldr	r9, [ip, #0]
	ldr	r5, [ip, #4]
	eor	lr, r9, lr
	eor	r8, r8, lr
	eor	r4, r4, r8
	eor	r0, r0, r8
	str	r4, [ip, #4]
	str	r0, [ip, #40]
	vmov	r0, s1
	eors	r0, r0, r5
	str	lr, [ip, #128]
	str	r0, [ip, #132]
	eor	fp, r0, fp
	vmov	r4, s13
	vmov	r5, s15
	eor	r4, r4, fp
	eors	r4, r4, r5
	str	r4, [ip, #60]
	vmov	r4, s5
	eor	r4, r4, fp
	eors	r4, r4, r6
	str	r4, [ip, #36]
	vmov	r4, s8
	eor	fp, r4, fp
	eor	r10, r10, fp
	eor	r4, r4, lr
	vmov	r5, s14
	eors	r3, r3, r4
	eors	r3, r3, r2
	str	r3, [ip, #32]
	vmov	r2, s11
	eor	r1, r1, r10
	str	r1, [ip, #8]
	eor	r2, r2, r10
	str	r2, [ip, #16]
	ldr	r1, [ip, #12]
	eor	r9, r9, fp
	eor	r9, r9, r6
	eor	r1, r1, lr
	eors	r5, r5, r4
	vmov	r2, s10
	eors	r2, r2, r5
	eors	r2, r2, r7
	str	r2, [ip, #56]
	str	r9, [ip, #0]
	eor	r1, r1, fp
	vmov	r2, s7
	eors	r1, r1, r2
	vmov	r3, s2
	eors	r1, r1, r3
	str	r1, [ip, #12]
	vmov	r1, s3
	vmov	r3, s4
	eors	r1, r1, r0
	eors	r1, r1, r3
	vmov	r3, s0
	eors	r1, r1, r3
	eors	r1, r1, r2
	str	r1, [ip, #44]
	vmov	r1, s6
	eors	r1, r1, r0
	eors	r1, r1, r5
	str	r1, [ip, #20]
	add	ip, ip, #192
	ldr	r9, [ip, #136]
	ldr	r2, [ip, #140]
	ldr	r3, [ip, #144]
	ldr	r4, [ip, #8]
	ldr	r5, [ip, #12]
	ldr	r6, [ip, #16]
	eors	r2, r2, r5
	ldr	fp, [ip, #52]
	ldr	r0, [ip, #56]
	ldr	r1, [ip, #60]
	eors	r3, r3, r6
	ldr	r7, [ip, #188]
	eor	r4, r4, r9
	ldr	r8, [ip, #24]
	vmov	s5, r0
	ldr	r5, [ip, #152]
	ldr	r6, [ip, #156]
	str	r2, [ip, #140]
	vmov	s2, r6
	str	r3, [ip, #144]
	eor	r8, r5, r8
	eors	r7, r7, r1
	str	r8, [ip, #152]
	ldr	r0, [ip, #128]
	vmov	s6, r5
	ldr	r6, [ip, #168]
	ldr	r10, [ip, #44]
	str	r4, [ip, #136]
	vmov	s0, r3
	vmov	s10, r2
	ldr	r3, [ip, #160]
	ldr	lr, [ip, #40]
	vmov	s1, r3
	vmov	s7, r4
	vmov	s3, r10
	ldr	r10, [ip, #176]
	eor	lr, r6, lr
	str	lr, [ip, #168]
	vmov	s4, r10
	ldr	r10, [ip, #180]
	str	r7, [ip, #188]
	ldr	r3, [ip, #164]
	eor	r10, r10, fp
	str	r10, [ip, #180]
	eor	r5, r3, r2
	eor	fp, fp, r7
	vmov	r2, s4
	eors	r5, r5, r4
	vmov	s8, r5
	vmov	r4, s5
	eor	r5, r4, r10
	vmov	s9, r5
	ldr	r4, [ip, #172]
	vmov	r5, s3
	eors	r4, r4, r5
	str	r4, [ip, #172]
	ldr	r5, [ip, #48]
	vmov	s11, r4
	eors	r5, r5, r2
	str	r5, [ip, #176]
	eors	r6, r6, r5
	eors	r2, r2, r4
	eor	r5, lr, r5
	eor	fp, fp, r5
	vmov	s4, fp
	eors	r1, r1, r5
	vmov	fp, s2
	eor	r5, r8, r5
	eor	r4, fp, lr
	vmov	s12, r4
	eor	r2, r2, r10
	ldr	r4, [ip, #28]
	eor	r4, r4, fp
	eor	r10, r10, r4
	str	r4, [ip, #156]
	eor	lr, lr, r10
	ldr	fp, [ip, #0]
	eor	r9, r9, r10
	vmov	s14, r9
	eors	r1, r1, r4
	eor	r0, fp, r0
	ldr	fp, [ip, #132]
	vmov	s2, r10
	ldr	r10, [ip, #4]
	vmov	r9, s10
	ldr	r4, [ip, #36]
	eor	fp, fp, r10
	str	r0, [ip, #128]
	eors	r3, r3, r4
	eors	r6, r6, r3
	str	r3, [ip, #164]
	vmov	s15, fp
	eors	r6, r6, r7
	eor	r6, r6, r8
	eor	r4, r10, r7
	str	fp, [ip, #132]
	vmov	r8, s0
	ldr	r10, [ip, #148]
	eors	r6, r6, r0
	eor	r1, r1, fp
	eor	r7, r8, r7
	vmov	s13, r6
	vmov	r6, s1
	eor	fp, r6, r9
	eor	r9, r3, r9
	eor	r1, r1, r9
	eor	r2, r2, r9
	str	r1, [ip, #60]
	eor	r4, r4, r9
	vmov	r1, s12
	eor	r4, r4, lr
	str	r4, [ip, #4]
	vmov	r4, s5
	eor	r1, r1, r9
	eors	r1, r1, r7
	vmov	s10, r1
	ldr	r1, [ip, #184]
	eors	r4, r4, r1
	str	r4, [ip, #184]
	eors	r3, r3, r4
	vmov	s5, r3
	eor	r1, r4, r5
	eor	r4, r8, r4
	vmov	s0, r4
	eors	r2, r2, r4
	eor	r8, r10, r8
	str	r2, [ip, #48]
	ldr	r4, [ip, #16]
	ldr	r3, [ip, #20]
	vmov	r2, s15
	eor	r3, r3, r10
	vmov	r10, s11
	eor	r8, r8, r0
	eor	r8, r8, r2
	str	r3, [ip, #148]
	eors	r4, r4, r5
	eor	r8, r8, lr
	str	r8, [ip, #20]
	eors	r4, r4, r2
	vmov	r8, s9
	eors	r0, r0, r5
	eors	r2, r2, r7
	eor	r8, r8, r0
	vmov	r5, s14
	eors	r5, r5, r0
	eors	r5, r5, r2
	eors	r7, r7, r0
	vmov	r0, s8
	eors	r0, r0, r2
	eors	r0, r0, r1
	str	r0, [ip, #36]
	vmov	r0, s3
	vmov	s3, r1
	vmov	r1, s13
	eors	r0, r0, r3
	eor	r3, r10, r3
	eor	r9, r9, r3
	eors	r4, r4, r3
	eors	r1, r1, r3
	eor	r5, r5, r9
	str	r1, [ip, #40]
	str	r4, [ip, #16]
	str	r5, [ip, #8]
	eor	fp, fp, r3
	vmov	r1, s2
	vmov	r3, s7
	eor	fp, fp, r1
	eor	fp, fp, r7
	ldr	r1, [ip, #32]
	str	fp, [ip, #32]
	eors	r1, r1, r6
	eors	r0, r0, r1
	eors	r0, r0, r2
	vmov	r2, s0
	str	r1, [ip, #160]
	eor	r0, r0, lr
	eors	r3, r3, r1
	eor	r10, r10, r3
	vmov	r1, s5
	eors	r0, r0, r1
	eor	r8, r8, r10
	str	r0, [ip, #44]
	vmov	r0, s6
	str	r8, [ip, #56]
	eor	r0, r0, r9
	eors	r0, r0, r2
	str	r0, [ip, #24]
	vmov	r0, s4
	eors	r0, r0, r3
	eor	r0, r0, r9
	str	r0, [ip, #52]
	vmov	r0, s10
	eor	r0, r0, r10
	str	r0, [ip, #28]
	ldr	r0, [ip, #12]
	eors	r0, r0, r3
	eors	r0, r0, r7
	eors	r0, r0, r1
	str	r0, [ip, #12]
	ldr	r0, [ip, #0]
	vmov	r1, s3
	eor	r0, r0, r10
	eors	r0, r0, r1
	str	r0, [ip, #0]
	add	ip, ip, #64
	ldr	r1, [ip, #156]
	ldr	r2, [ip, #160]
	ldr	r3, [ip, #164]
	ldr	r4, [ip, #168]
	ldr	r5, [ip, #172]
	ldr	r6, [ip, #176]
	ldr	r7, [ip, #180]
	ldr	r8, [ip, #184]
	ldr	r0, [ip, #188]
	ldr	fp, [ip, #52]
	ldr	lr, [ip, #56]
	eor	r7, r7, fp
	eor	fp, lr, r7
	eor	lr, lr, r8
	ldr	r9, [ip, #44]
	vmov	s0, r1
	eor	r5, r5, r9
	ldr	r1, [ip, #60]
	vmov	s1, fp
	eors	r0, r0, r1
	vmov	s5, r4
	vmov	s4, r6
	ldr	r6, [ip, #32]
	ldr	r10, [ip, #36]
	ldr	r9, [ip, #148]
	eors	r6, r6, r2
	vmov	s8, r9
	eor	r10, r3, r10
	ldr	r8, [ip, #44]
	str	r7, [ip, #180]
	vmov	s2, r7
	eor	r8, r8, r10
	str	r5, [ip, #172]
	vmov	s3, r5
	vmov	s11, r8
	ldr	r7, [ip, #12]
	ldr	r5, [ip, #16]
	ldr	r4, [ip, #144]
	ldr	fp, [ip, #4]
	eors	r4, r4, r5
	ldr	r1, [ip, #132]
	str	r0, [ip, #188]
	eor	r1, fp, r1
	vmov	s6, r0
	ldr	r0, [ip, #136]
	str	r4, [ip, #144]
	vmov	s7, r0
	ldr	r0, [ip, #140]
	ldr	r9, [ip, #152]
	eors	r0, r0, r7
	eors	r2, r2, r0
	eors	r3, r3, r0
	str	r0, [ip, #140]
	vmov	s9, r2
	str	lr, [ip, #184]
	str	r6, [ip, #160]
	str	r10, [ip, #164]
	eor	r0, r10, r0
	str	r1, [ip, #132]
	eors	r3, r3, r1
	ldr	r2, [ip, #40]
	vmov	r5, s5
	eors	r2, r2, r5
	eor	r7, r7, r10
	eor	r5, r5, r10
	vmov	fp, s4
	str	r2, [ip, #168]
	vmov	s5, r7
	vmov	r10, s8
	eor	r7, r10, r2
	eors	r7, r7, r4
	vmov	s10, r7
	ldr	r7, [ip, #48]
	vmov	r8, s3
	eor	r7, r7, fp
	eor	fp, fp, r8
	vmov	r10, s2
	eor	fp, fp, r10
	eors	r5, r5, r7
	str	r7, [ip, #176]
	vmov	r8, s6
	eor	r5, r5, r8
	eors	r7, r7, r2
	vmov	s4, r2
	eor	fp, fp, r0
	ldr	r10, [ip, #8]
	vmov	r2, s7
	eor	r10, r10, r2
	eor	r3, r3, r10
	str	r10, [ip, #136]
	vmov	s7, r3
	ldr	r3, [ip, #24]
	eor	r10, r10, r6
	eor	r3, r9, r3
	eors	r5, r5, r3
	str	r3, [ip, #152]
	vmov	s12, r5
	eor	r5, r8, r4
	eor	r4, r4, lr
	eor	r9, r9, r4
	eor	fp, fp, r4
	str	fp, [ip, #48]
	ldr	r4, [ip, #60]
	vmov	s13, r9
	eors	r4, r4, r7
	eors	r2, r2, r0
	vmov	r9, s8
	ldr	fp, [ip, #20]
	vmov	s8, r2
	eor	fp, fp, r9
	vmov	r9, s11
	eor	r9, r9, fp
	vmov	r2, s3
	str	fp, [ip, #148]
	eor	fp, r2, fp
	eor	r9, r9, lr
	eor	r9, r9, r6
	vmov	s3, lr
	vmov	lr, s4
	ldr	r6, [ip, #4]
	vmov	s11, r9
	eor	r6, r6, lr
	eor	r6, r6, r8
	ldr	r9, [ip, #52]
	eors	r3, r3, r7
	eor	r9, r9, r8
	eor	r9, r9, r7
	vmov	r7, s0
	eor	lr, lr, r5
	eors	r4, r4, r1
	eor	r2, r2, r10
	eor	r8, r7, r0
	eor	r8, r8, r2
	eors	r6, r6, r0
	eors	r5, r5, r3
	eor	r8, r8, lr
	eor	r9, r9, r10
	vmov	s4, r10
	ldr	r10, [ip, #28]
	str	r8, [ip, #28]
	eor	r10, r10, r7
	vmov	r7, s2
	eor	r4, r4, r10
	eors	r4, r4, r0
	eor	r7, r7, r10
	eors	r6, r6, r7
	str	r6, [ip, #4]
	str	r4, [ip, #60]
	vmov	r4, s9
	eors	r4, r4, r7
	eor	r0, r0, fp
	eor	r9, r9, r0
	vmov	r8, s13
	eor	r8, r8, r0
	str	r8, [ip, #24]
	str	r10, [ip, #156]
	eors	r7, r7, r1
	vmov	r6, s8
	vmov	r0, s11
	eors	r0, r0, r7
	eor	r0, r0, lr
	str	r0, [ip, #44]
	ldr	r0, [ip, #16]
	eors	r6, r6, r7
	eors	r0, r0, r1
	eors	r0, r0, r3
	eor	r0, r0, fp
	eors	r2, r2, r3
	str	r0, [ip, #16]
	vmov	r0, s3
	str	r9, [ip, #52]
	eor	r1, r0, r5
	vmov	r3, s7
	eors	r3, r3, r1
	str	r3, [ip, #36]
	ldr	r3, [ip, #0]
	vmov	r8, s4
	eors	r0, r0, r3
	eors	r0, r0, r2
	str	r0, [ip, #0]
	ldr	r0, [ip, #128]
	eors	r3, r3, r0
	eor	fp, r3, fp
	eor	r5, r5, fp
	vmov	r0, s5
	eors	r0, r0, r3
	eor	r0, r0, r8
	eors	r0, r0, r1
	str	r0, [ip, #12]
	vmov	r0, s12
	eor	r0, r0, fp
	str	r0, [ip, #40]
	vmov	r0, s1
	eors	r6, r6, r5
	eors	r0, r0, r3
	eors	r0, r0, r2
	str	r0, [ip, #56]
	vmov	r0, s10
	eors	r0, r0, r3
	eors	r0, r0, r7
	eors	r4, r4, r5
	str	r3, [ip, #128]
	str	r0, [ip, #20]
	str	r6, [ip, #8]
	str	r4, [ip, #32]
	add	ip, ip, #192
	ldr	r2, [ip, #152]
	ldr	r3, [ip, #156]
	ldr	r4, [ip, #160]
	ldr	r6, [ip, #168]
	ldr	r7, [ip, #172]
	ldr	r8, [ip, #176]
	ldr	r9, [ip, #180]
	ldr	r10, [ip, #184]
	ldr	fp, [ip, #188]
	ldr	r0, [ip, #136]
	vmov	s0, r4
	ldr	r1, [ip, #40]
	vmov	s1, r0
	eors	r1, r1, r6
	vmov	s2, r2
	ldr	r5, [ip, #48]
	vmov	s3, r9
	eor	r5, r8, r5
	ldr	r9, [ip, #56]
	ldr	r2, [ip, #60]
	eor	r10, r10, r9
	eor	r2, r2, fp
	vmov	s4, r6
	ldr	r6, [ip, #16]
	ldr	r4, [ip, #132]
	vmov	s5, r6
	ldr	r6, [ip, #20]
	ldr	lr, [ip, #36]
	vmov	s6, r6
	ldr	r6, [ip, #28]
	ldr	r0, [ip, #140]
	ldr	r9, [ip, #12]
	eors	r3, r3, r6
	eor	r9, r9, r0
	eor	r0, r0, r10
	eor	fp, fp, r5
	vmov	s10, r0
	vmov	s9, r8
	str	r10, [ip, #184]
	str	r1, [ip, #168]
	vmov	s7, r1
	eor	r1, r7, r2
	ldr	r7, [ip, #0]
	str	r2, [ip, #188]
	vmov	s8, r7
	ldr	r7, [ip, #4]
	str	r5, [ip, #176]
	eors	r7, r7, r4
	eor	r8, lr, r9
	eor	r8, r8, r7
	vmov	s11, r8
	vmov	s13, r5
	vmov	r5, s7
	str	r7, [ip, #132]
	eors	r1, r1, r7
	str	r9, [ip, #140]
	str	r3, [ip, #156]
	eor	fp, fp, r3
	vmov	r8, s3
	ldr	r0, [ip, #52]
	vmov	s7, r7
	eor	r0, r0, r8
	eor	r6, r3, r0
	vmov	s12, r0
	str	r0, [ip, #180]
	vmov	r0, s2
	eors	r3, r3, r0
	eor	r0, r5, r7
	eors	r5, r5, r2
	eors	r4, r4, r5
	vmov	r7, s6
	vmov	s14, r5
	eor	r5, r7, r0
	vmov	s15, r5
	ldr	r5, [ip, #164]
	eor	lr, lr, r5
	eor	r9, lr, r9
	vmov	r5, s4
	eor	r5, r5, lr
	eors	r5, r5, r2
	ldr	r2, [ip, #148]
	str	lr, [ip, #164]
	eors	r7, r7, r2
	eors	r1, r1, r7
	eor	r4, r4, r9
	eor	r8, r8, r7
	eor	fp, fp, r9
	str	r7, [ip, #148]
	eors	r1, r1, r6
	eors	r3, r3, r7
	vmov	r2, s5
	vmov	s3, lr
	eor	lr, r2, r0
	eor	r0, r10, r0
	eor	fp, fp, r0
	vmov	s4, r0
	str	fp, [ip, #60]
	vmov	fp, s2
	vmov	s2, r3
	ldr	r0, [ip, #24]
	ldr	r3, [ip, #28]
	eor	fp, fp, r0
	vmov	r0, s13
	eor	r0, fp, r0
	str	fp, [ip, #152]
	eor	r3, r3, fp
	vmov	fp, s11
	eor	fp, fp, r0
	eor	fp, fp, r10
	vmov	s6, fp
	vmov	s11, r1
	vmov	s13, r10
	ldr	r1, [ip, #128]
	vmov	fp, s8
	eor	r1, fp, r1
	str	r1, [ip, #128]
	ldr	fp, [ip, #44]
	ldr	r10, [ip, #172]
	eor	fp, fp, r10
	eor	r10, r1, r0
	eor	r9, fp, r9
	eor	r0, fp, r0
	eors	r1, r1, r6
	eor	r7, r7, r10
	eors	r5, r5, r7
	str	r5, [ip, #40]
	eors	r6, r6, r7
	eors	r4, r4, r1
	eor	lr, lr, r0
	str	r4, [ip, #4]
	vmov	r4, s15
	eors	r4, r4, r1
	str	r4, [ip, #20]
	str	lr, [ip, #16]
	ldr	r4, [ip, #144]
	vmov	r1, s10
	eors	r2, r2, r4
	vmov	r4, s13
	vmov	s5, r0
	eor	r8, r8, r9
	str	fp, [ip, #172]
	eor	r3, r3, r9
	vmov	lr, s0
	vmov	s0, r3
	str	r2, [ip, #144]
	eor	r1, r1, r10
	eors	r4, r4, r2
	vmov	r7, s14
	eors	r2, r2, r7
	vmov	r5, s11
	eors	r5, r5, r4
	eor	r4, r9, r4
	eor	r9, lr, r9
	ldr	r0, [ip, #32]
	eors	r6, r6, r2
	eor	lr, lr, r0
	eor	r9, r9, r6
	str	r9, [ip, #32]
	vmov	r9, s2
	eor	r9, r9, r4
	str	r9, [ip, #24]
	vmov	r9, s9
	eor	r9, r9, r4
	eors	r1, r1, r2
	str	r9, [ip, #48]
	vmov	r0, s1
	vmov	r4, s3
	eor	r9, r0, r4
	eor	r4, r4, lr
	eors	r1, r1, r4
	str	r1, [ip, #12]
	eors	r5, r5, r4
	str	lr, [ip, #160]
	vmov	r3, s7
	eor	r9, r9, fp
	eor	r9, r9, r3
	eor	r9, r9, r6
	ldr	r3, [ip, #8]
	str	r9, [ip, #8]
	eors	r3, r3, r0
	eor	lr, lr, r3
	ldr	r6, [ip, #56]
	eor	r7, r7, lr
	eor	r8, r8, r7
	vmov	r9, s12
	eor	r6, r6, fp
	eor	r6, r6, r9
	eor	r6, r6, r10
	eors	r6, r6, r7
	str	r3, [ip, #136]
	str	r5, [ip, #44]
	str	r6, [ip, #56]
	str	r8, [ip, #52]
	vmov	r0, s6
	eor	r2, r2, lr
	eors	r0, r0, r2
	str	r0, [ip, #36]
	vmov	r0, s0
	eors	r0, r0, r2
	str	r0, [ip, #28]
	vmov	r0, s8
	eor	r0, r0, lr
	vmov	r1, s5
	eors	r0, r0, r1
	vmov	r1, s4
	eors	r0, r0, r1
	str	r0, [ip, #0]
	add	ip, ip, #64
	ldr	r0, [ip, #132]
	ldr	r1, [ip, #136]
	ldr	r2, [ip, #140]
	ldr	r3, [ip, #144]
	ldr	r4, [ip, #148]
	ldr	r5, [ip, #152]
	ldr	r9, [ip, #168]
	ldr	r10, [ip, #172]
	ldr	fp, [ip, #176]
	ldr	lr, [ip, #180]
	ldr	r7, [ip, #160]
	ldr	r8, [ip, #164]
	vmov	s1, r10
	vmov	s0, r0
	ldr	r6, [ip, #28]
	vmov	s2, r9
	ldr	r10, [ip, #188]
	vmov	s3, r6
	vmov	s4, r10
	ldr	r9, [ip, #24]
	ldr	r10, [ip, #36]
	ldr	r6, [ip, #32]
	eor	r8, r8, r10
	vmov	s5, r2
	vmov	s6, lr
	ldr	r2, [ip, #48]
	eors	r6, r6, r7
	ldr	r10, [ip, #8]
	ldr	r0, [ip, #12]
	vmov	s8, r7
	ldr	r7, [ip, #20]
	eor	r9, r5, r9
	eors	r4, r4, r7
	eor	r2, r2, fp
	eor	r10, r1, r10
	vmov	s9, fp
	str	r10, [ip, #136]
	ldr	lr, [ip, #56]
	str	r6, [ip, #160]
	str	r2, [ip, #176]
	str	r8, [ip, #164]
	vmov	s7, r8
	ldr	r8, [ip, #16]
	str	r4, [ip, #148]
	eor	r3, r8, r3
	eor	r10, r6, r10
	eors	r1, r1, r3
	eors	r6, r6, r3
	vmov	s10, r6
	ldr	r6, [ip, #184]
	vmov	s11, r1
	eor	r6, lr, r6
	vmov	r1, s5
	eors	r0, r0, r1
	str	r3, [ip, #144]
	vmov	s5, r10
	str	r9, [ip, #152]
	ldr	r8, [ip, #52]
	vmov	lr, s6
	eor	r8, lr, r8
	eors	r3, r3, r0
	vmov	fp, s8
	eors	r1, r1, r6
	vmov	s8, r1
	str	r6, [ip, #184]
	str	r8, [ip, #180]
	str	r0, [ip, #140]
	eor	fp, fp, r3
	vmov	r10, s4
	vmov	r1, s7
	vmov	s12, r6
	eor	r6, r10, r1
	vmov	r1, s3
	ldr	r10, [ip, #156]
	eors	r6, r6, r2
	eor	r10, r1, r10
	eor	r5, r5, r10
	eors	r5, r5, r4
	vmov	s14, r4
	vmov	s13, r10
	str	r10, [ip, #156]
	ldr	r4, [ip, #40]
	vmov	r10, s2
	eor	r4, r10, r4
	eor	r10, r10, r9
	eors	r0, r0, r4
	eors	r6, r6, r0
	eor	r9, r4, r9
	eor	r10, r10, r2
	vmov	s2, r6
	str	r4, [ip, #168]
	eors	r7, r7, r4
	eor	r1, r1, r9
	eor	r2, r2, r9
	vmov	r9, s1
	ldr	r6, [ip, #44]
	ldr	r4, [ip, #0]
	eor	r6, r9, r6
	vmov	s1, r10
	str	r6, [ip, #172]
	eor	r9, r9, r8
	eor	lr, lr, r6
	eor	r10, r6, r3
	eors	r6, r6, r2
	vmov	s6, r3
	vmov	r3, s4
	eor	fp, fp, r6
	vmov	s3, fp
	ldr	fp, [ip, #60]
	vmov	s4, r2
	eor	fp, fp, r3
	vmov	r3, s7
	eor	r2, r3, fp
	vmov	s7, r8
	vmov	r8, s8
	eor	r8, r8, r2
	vmov	s8, r8
	str	fp, [ip, #188]
	vmov	s15, fp
	vmov	fp, s12
	eor	r3, r3, fp
	eor	r3, r10, r3
	eors	r5, r5, r3
	str	r5, [ip, #24]
	eors	r1, r1, r2
	vmov	r8, s5
	eor	r1, r1, r8
	eor	r1, r1, r10
	str	r1, [ip, #28]
	vmov	r1, s9
	eors	r1, r1, r3
	str	r1, [ip, #48]
	vmov	r1, s14
	eors	r1, r1, r2
	vmov	r3, s0
	eor	lr, lr, r1
	eor	lr, lr, r8
	eor	lr, lr, r0
	str	lr, [ip, #52]
	ldr	r5, [ip, #4]
	eors	r2, r2, r3
	eors	r5, r5, r3
	eor	r9, r9, r1
	str	r5, [ip, #132]
	vmov	r3, s11
	eor	fp, fp, r5
	eors	r7, r7, r5
	eors	r5, r5, r6
	ldr	r10, [ip, #16]
	eors	r3, r3, r5
	eor	r10, r10, r5
	str	r10, [ip, #16]
	ldr	r5, [ip, #128]
	vmov	s0, r3
	eors	r5, r5, r4
	vmov	lr, s1
	vmov	r10, s7
	eor	lr, lr, r5
	vmov	r3, s8
	eor	lr, lr, r1
	str	lr, [ip, #40]
	str	r5, [ip, #128]
	eor	r10, r5, r10
	eors	r3, r3, r5
	vmov	r5, s4
	eors	r3, r3, r5
	vmov	lr, s10
	eor	r3, r3, lr
	str	r3, [ip, #12]
	vmov	r4, s15
	ldr	r3, [ip, #36]
	eors	r3, r3, r4
	eors	r3, r3, r5
	vmov	r5, s6
	eors	r3, r3, r5
	ldr	r5, [ip, #56]
	eors	r5, r5, r4
	eor	r5, r5, r8
	eor	r8, r8, fp
	vmov	r4, s13
	eor	fp, r4, fp
	eor	r4, r4, r10
	eors	r7, r7, r4
	eors	r2, r2, r4
	eors	r2, r2, r0
	eors	r5, r5, r6
	eor	r5, r5, r10
	eor	r3, r3, r8
	eor	r9, r9, fp
	vmov	r0, s2
	eor	r0, r0, fp
	eor	r9, r9, lr
	str	r0, [ip, #60]
	ldr	r0, [ip, #0]
	str	r7, [ip, #20]
	eors	r0, r0, r6
	eor	r0, r0, r8
	str	r0, [ip, #0]
	eors	r1, r1, r4
	vmov	r0, s3
	eors	r0, r0, r1
	str	r0, [ip, #32]
	vmov	r0, s0
	eors	r0, r0, r1
	str	r2, [ip, #4]
	str	r3, [ip, #36]
	str	r5, [ip, #56]
	str	r9, [ip, #44]
	str	r0, [ip, #8]
	add	ip, ip, #192
	ldr	r2, [ip, #24]
	ldr	r3, [ip, #28]
	ldr	r4, [ip, #32]
	ldr	r5, [ip, #36]
	ldr	r9, [ip, #52]
	ldr	r10, [ip, #56]
	ldr	fp, [ip, #60]
	vmov	s0, r3
	ldr	r3, [ip, #160]
	ldr	r1, [ip, #164]
	vmov	s1, r9
	eors	r1, r1, r5
	vmov	s2, r2
	ldr	r9, [ip, #168]
	ldr	r2, [ip, #172]
	ldr	r6, [ip, #176]
	ldr	r7, [ip, #44]
	ldr	r8, [ip, #48]
	eors	r2, r2, r7
	eor	r6, r6, r8
	eors	r4, r4, r3
	vmov	s3, r9
	ldr	r9, [ip, #184]
	ldr	lr, [ip, #188]
	eor	r10, r10, r9
	vmov	s6, r9
	ldr	r7, [ip, #148]
	ldr	r9, [ip, #144]
	ldr	r0, [ip, #16]
	vmov	s7, r7
	eor	r7, lr, r2
	eor	lr, lr, fp
	eor	r0, r0, r9
	vmov	s8, r9
	eors	r3, r3, r6
	vmov	s9, r3
	str	r1, [ip, #164]
	vmov	s5, r1
	str	r10, [ip, #184]
	vmov	s4, r10
	str	r2, [ip, #172]
	ldr	r1, [ip, #140]
	ldr	r10, [ip, #12]
	str	r0, [ip, #144]
	eor	r1, r1, r10
	eors	r5, r5, r1
	vmov	s15, r5
	str	r1, [ip, #140]
	str	r6, [ip, #176]
	ldr	r10, [ip, #136]
	str	lr, [ip, #188]
	ldr	r9, [ip, #132]
	ldr	fp, [ip, #40]
	vmov	r3, s3
	eor	fp, fp, r3
	vmov	s10, r6
	eor	r6, r10, fp
	eor	r6, r6, lr
	vmov	s11, r6
	ldr	r6, [ip, #8]
	str	r4, [ip, #160]
	eor	r6, r6, r10
	vmov	r10, s6
	eor	r10, r10, r6
	eor	r10, r10, r4
	vmov	s6, r10
	str	fp, [ip, #168]
	ldr	r3, [ip, #0]
	vmov	r10, s5
	vmov	s12, fp
	eor	fp, r1, r10
	eor	r10, r9, r6
	eor	r10, r10, lr
	eor	lr, lr, r4
	eor	r8, r8, lr
	eor	r10, r10, fp
	eor	lr, r6, lr
	vmov	s14, lr
	vmov	s13, r10
	str	r6, [ip, #136]
	vmov	r10, s2
	vmov	lr, s4
	eor	r6, r10, r6
	vmov	r5, s1
	ldr	r9, [ip, #180]
	eor	r6, r6, lr
	eor	r9, r9, r5
	eor	r7, r7, r9
	eor	r7, r7, fp
	eors	r5, r5, r1
	eors	r1, r1, r3
	eors	r1, r1, r4
	eor	r1, r1, lr
	eor	fp, r0, fp
	eor	r4, r2, fp
	eors	r6, r6, r4
	eor	r8, r8, r4
	str	r8, [ip, #48]
	str	r6, [ip, #24]
	ldr	r4, [ip, #152]
	vmov	r8, s5
	eor	r10, r10, r4
	vmov	r4, s15
	eor	r4, r4, r10
	vmov	s5, r5
	vmov	r5, s10
	vmov	s10, fp
	str	r9, [ip, #180]
	str	r10, [ip, #152]
	eors	r4, r4, r0
	vmov	s1, r1
	vmov	r6, s0
	eor	r1, r6, r8
	vmov	s2, r1
	ldr	r1, [ip, #12]
	ldr	lr, [ip, #132]
	eor	r1, r1, r8
	ldr	r8, [ip, #44]
	vmov	fp, s12
	eor	r8, r8, r5
	eor	r8, r8, r0
	ldr	r0, [ip, #4]
	vmov	s15, r8
	eor	r0, r0, lr
	vmov	lr, s14
	eor	r8, r5, lr
	eors	r4, r4, r0
	eor	r4, r4, r8
	str	r4, [ip, #36]
	str	r0, [ip, #132]
	eors	r5, r5, r2
	eor	lr, fp, lr
	vmov	r4, s11
	eor	r2, r2, lr
	ldr	lr, [ip, #156]
	eors	r4, r4, r5
	eor	r6, r6, lr
	vmov	lr, s9
	eor	fp, fp, r6
	eor	r0, fp, r0
	eors	r7, r7, r0
	str	r7, [ip, #60]
	str	r6, [ip, #156]
	eor	lr, lr, r6
	ldr	r6, [ip, #128]
	eors	r1, r1, r0
	eors	r3, r3, r6
	eor	r10, r3, r10
	vmov	r6, s8
	eor	r9, r9, r10
	str	r3, [ip, #128]
	eors	r6, r6, r3
	vmov	r3, s6
	eor	r3, r3, r10
	eors	r3, r3, r5
	str	r3, [ip, #56]
	vmov	r3, s10
	eor	r3, r9, r3
	eors	r4, r4, r3
	str	r4, [ip, #8]
	eor	fp, fp, r9
	vmov	r4, s13
	eor	r4, r4, fp
	str	r4, [ip, #4]
	vmov	r4, s7
	ldr	r7, [ip, #20]
	eor	fp, r4, fp
	eors	r7, r7, r4
	vmov	r4, s15
	eors	r4, r4, r7
	eors	r4, r4, r0
	vmov	r10, s4
	eor	r10, r7, r10
	eor	r1, r1, r10
	eor	r1, r1, r8
	eor	lr, lr, r10
	eor	lr, lr, r3
	str	r1, [ip, #12]
	vmov	r1, s5
	eor	r1, r1, r10
	str	r4, [ip, #44]
	vmov	r3, s3
	vmov	r4, s2
	eors	r3, r3, r7
	eors	r1, r1, r2
	eors	r4, r4, r7
	eor	r3, r3, r9
	str	r1, [ip, #52]
	eors	r4, r4, r2
	eors	r0, r0, r5
	eors	r3, r3, r5
	vmov	r1, s1
	eors	r6, r6, r0
	eors	r1, r1, r0
	str	r7, [ip, #148]
	str	fp, [ip, #20]
	str	lr, [ip, #32]
	str	r4, [ip, #28]
	str	r3, [ip, #40]
	str	r6, [ip, #16]
	str	r1, [ip, #0]
	add	ip, ip, #64
	ldr	r0, [ip, #168]
	ldr	r1, [ip, #172]
	ldr	r2, [ip, #176]
	ldr	lr, [ip, #52]
	ldr	r10, [ip, #56]
	ldr	r4, [ip, #184]
	ldr	r5, [ip, #188]
	eor	r10, r10, r4
	ldr	r8, [ip, #24]
	ldr	r9, [ip, #28]
	vmov	s0, r0
	ldr	r6, [ip, #44]
	ldr	r0, [ip, #48]
	eors	r1, r1, r6
	eors	r2, r2, r0
	vmov	s1, r8
	ldr	r3, [ip, #12]
	vmov	s3, lr
	vmov	s2, r3
	ldr	r3, [ip, #156]
	ldr	r0, [ip, #160]
	ldr	lr, [ip, #164]
	eor	r3, r3, r9
	ldr	fp, [ip, #36]
	ldr	r9, [ip, #132]
	eor	lr, fp, lr
	ldr	r7, [ip, #4]
	ldr	r8, [ip, #8]
	eor	r7, r9, r7
	vmov	s10, r9
	str	r2, [ip, #176]
	str	r3, [ip, #156]
	str	lr, [ip, #164]
	vmov	s4, lr
	eor	lr, r0, r3
	vmov	s7, lr
	vmov	s6, r3
	ldr	r3, [ip, #136]
	ldr	r0, [ip, #140]
	ldr	lr, [ip, #144]
	eor	r8, r8, r3
	eors	r4, r4, r2
	vmov	s8, lr
	str	r10, [ip, #184]
	vmov	s5, r10
	ldr	r10, [ip, #0]
	ldr	r6, [ip, #128]
	str	r1, [ip, #172]
	eor	r6, r10, r6
	ldr	lr, [ip, #148]
	ldr	r10, [ip, #20]
	str	r7, [ip, #132]
	vmov	s9, r7
	eor	r7, r5, r1
	eor	r10, lr, r10
	str	r8, [ip, #136]
	ldr	r9, [ip, #180]
	vmov	r5, s3
	eor	r9, r5, r9
	eor	r7, r7, r9
	vmov	s11, r7
	vmov	r7, s1
	eor	r5, r7, r1
	eor	r5, r5, r8
	vmov	s12, r5
	ldr	r5, [ip, #152]
	vmov	s1, r1
	eors	r7, r7, r5
	vmov	r5, s2
	eors	r0, r0, r5
	vmov	r5, s7
	eor	fp, fp, r2
	vmov	s7, lr
	str	r9, [ip, #180]
	eor	r4, r4, r8
	str	r7, [ip, #152]
	str	r6, [ip, #128]
	str	r0, [ip, #140]
	eor	fp, fp, r0
	str	r10, [ip, #148]
	eor	r5, r5, r10
	ldr	r1, [ip, #32]
	ldr	lr, [ip, #160]
	eor	r1, r1, lr
	eor	fp, fp, r1
	eor	fp, fp, r7
	eors	r7, r7, r6
	vmov	s13, fp
	str	r1, [ip, #160]
	eors	r4, r4, r7
	eor	r9, r9, r7
	vmov	r7, s0
	ldr	lr, [ip, #40]
	vmov	fp, s6
	eor	lr, r7, lr
	vmov	s6, r4
	vmov	r4, s3
	eor	r4, r4, lr
	str	lr, [ip, #168]
	eor	r3, r3, lr
	vmov	s0, r10
	eor	r7, r7, r10
	ldr	r10, [ip, #28]
	eor	fp, lr, fp
	eor	r10, r10, lr
	vmov	lr, s4
	vmov	s3, r4
	eor	r4, r0, lr
	vmov	lr, s11
	vmov	s11, r0
	vmov	r0, s10
	eors	r0, r0, r4
	vmov	s10, r4
	eor	lr, lr, r4
	vmov	s14, r10
	vmov	r4, s9
	eor	r10, fp, r4
	eor	fp, fp, r9
	eor	r9, r2, r9
	eor	lr, lr, r10
	ldr	r4, [ip, #60]
	eor	r2, r2, r10
	ldr	r10, [ip, #188]
	str	lr, [ip, #60]
	eor	r4, r4, r10
	vmov	r10, s7
	eor	r8, r4, r8
	eor	r10, r10, fp
	str	r10, [ip, #20]
	eor	r0, r0, r8
	eor	r0, r0, fp
	str	r0, [ip, #4]
	vmov	r0, s2
	str	r4, [ip, #188]
	eor	r5, r5, r9
	vmov	r10, s1
	eor	r9, r10, r9
	eor	r7, r7, r9
	str	r7, [ip, #40]
	eor	r3, r3, r9
	eors	r0, r0, r1
	vmov	r7, s5
	eors	r0, r0, r7
	vmov	r9, s8
	eor	r1, r10, r1
	eor	r10, r9, r10
	eor	r10, r10, r6
	ldr	r6, [ip, #16]
	eor	r10, r10, r2
	eor	r6, r6, r9
	str	r10, [ip, #16]
	vmov	r9, s10
	vmov	r10, s14
	eor	r9, r6, r9
	eor	r4, r4, r9
	eor	r9, r7, r9
	vmov	fp, s6
	eor	fp, fp, r1
	eor	r5, r5, r9
	eors	r3, r3, r4
	str	r3, [ip, #8]
	str	r5, [ip, #32]
	vmov	r5, s12
	vmov	r3, s13
	eor	r5, r5, r9
	str	r5, [ip, #24]
	eors	r0, r0, r2
	eor	r10, r10, r1
	str	r6, [ip, #144]
	str	fp, [ip, #56]
	eors	r3, r3, r6
	vmov	r5, s9
	eors	r3, r3, r5
	eor	r3, r3, r8
	str	r3, [ip, #36]
	vmov	r5, s11
	eors	r7, r7, r1
	eors	r5, r5, r7
	ldr	r7, [ip, #48]
	ldr	r3, [ip, #44]
	eors	r7, r7, r1
	eors	r7, r7, r4
	vmov	r1, s0
	eors	r3, r3, r1
	eor	r8, r1, r8
	eors	r3, r3, r6
	vmov	r4, s4
	eor	r4, r4, r8
	vmov	r1, s3
	eor	r1, r1, r8
	eors	r1, r1, r5
	eors	r0, r0, r4
	eors	r3, r3, r2
	str	r0, [ip, #12]
	eor	r10, r10, r4
	ldr	r0, [ip, #0]
	str	r7, [ip, #48]
	eors	r0, r0, r2
	eors	r0, r0, r5
	str	r1, [ip, #52]
	str	r10, [ip, #28]
	str	r0, [ip, #0]
	str	r3, [ip, #44]
	add	ip, ip, #192
	ldr	r0, [ip, #36]
	ldr	r1, [ip, #40]
	ldr	r2, [ip, #44]
	ldr	r3, [ip, #48]
	ldr	r4, [ip, #52]
	ldr	r5, [ip, #56]
	ldr	r6, [ip, #60]
	ldr	r7, [ip, #168]
	vmov	s0, r0
	eors	r7, r7, r1
	ldr	r0, [ip, #172]
	ldr	r9, [ip, #180]
	eors	r0, r0, r2
	ldr	fp, [ip, #188]
	vmov	s1, r3
	eor	fp, fp, r6
	eor	r9, r9, r4
	ldr	r3, [ip, #184]
	ldr	r1, [ip, #28]
	ldr	r6, [ip, #32]
	eors	r3, r3, r5
	ldr	lr, [ip, #160]
	vmov	s2, r1
	eor	lr, lr, r6
	ldr	r10, [ip, #152]
	ldr	r1, [ip, #24]
	ldr	r8, [ip, #144]
	eor	r10, r10, r1
	ldr	r2, [ip, #16]
	ldr	r6, [ip, #20]
	eor	r8, r8, r2
	str	lr, [ip, #160]
	str	fp, [ip, #188]
	str	r7, [ip, #168]
	str	r0, [ip, #172]
	str	r10, [ip, #152]
	vmov	s3, r10
	ldr	r1, [ip, #136]
	ldr	r2, [ip, #8]
	ldr	r10, [ip, #12]
	eors	r1, r1, r2
	str	r3, [ip, #184]
	str	r9, [ip, #180]
	str	r8, [ip, #144]
	ldr	r5, [ip, #176]
	vmov	r4, s1
	eors	r5, r5, r4
	ldr	r4, [ip, #148]
	str	r1, [ip, #136]
	eors	r4, r4, r6
	str	r5, [ip, #176]
	str	r4, [ip, #148]
	vmov	s6, r4
	vmov	s4, r7
	vmov	r2, s0
	ldr	r6, [ip, #164]
	ldr	r4, [ip, #4]
	eors	r6, r6, r2
	eor	r2, r7, r5
	eor	r7, r6, fp
	eor	fp, r1, fp
	vmov	s5, r7
	ldr	r7, [ip, #132]
	vmov	s7, r2
	eors	r7, r7, r4
	ldr	r2, [ip, #140]
	eor	r4, r7, r5
	eor	r2, r2, r10
	str	r6, [ip, #164]
	eors	r1, r1, r6
	str	r2, [ip, #140]
	str	r7, [ip, #132]
	eor	r10, lr, r0
	vmov	s8, lr
	eor	lr, r3, fp
	vmov	s9, lr
	eor	lr, r7, r0
	eor	lr, lr, r6
	eor	r0, r0, r8
	eors	r1, r1, r0
	vmov	s10, r1
	eor	lr, lr, r9
	eor	r4, r4, r8
	eors	r3, r3, r2
	eor	r6, r6, fp
	vmov	r1, s7
	eors	r1, r1, r6
	eors	r1, r1, r0
	vmov	s7, r1
	vmov	r1, s3
	eors	r6, r6, r1
	eor	r1, r5, r10
	vmov	s11, r1
	vmov	r1, s6
	eors	r5, r5, r1
	eors	r7, r7, r5
	eor	fp, r3, fp
	vmov	s12, r7
	eors	r0, r0, r7
	eor	r7, r2, r6
	vmov	s13, r7
	eors	r4, r4, r7
	vmov	r7, s0
	eors	r4, r4, r7
	str	r4, [ip, #36]
	ldr	r4, [ip, #0]
	eor	r2, r2, r8
	vmov	s14, r4
	vmov	s0, r8
	ldr	r7, [ip, #156]
	vmov	r8, s2
	eor	r7, r7, r8
	str	r7, [ip, #156]
	vmov	s15, lr
	vmov	r4, s4
	eor	lr, r4, r7
	eor	r1, r1, lr
	eor	r1, r1, r10
	eors	r1, r1, r6
	eor	r1, r1, r8
	eors	r4, r4, r5
	vmov	r6, s8
	eor	r10, r9, r10
	eor	fp, fp, r4
	str	r1, [ip, #28]
	eors	r5, r5, r6
	eor	fp, fp, r10
	eor	r2, r2, r10
	ldr	r8, [ip, #52]
	vmov	r1, s5
	eor	fp, fp, r8
	vmov	r8, s1
	eors	r2, r2, r1
	eor	r2, r2, r8
	str	r2, [ip, #48]
	eor	r2, r7, r0
	ldr	r8, [ip, #44]
	eors	r7, r7, r3
	eor	r2, r2, r8
	str	r2, [ip, #44]
	vmov	r8, s10
	eor	r3, lr, r3
	vmov	r2, s15
	str	fp, [ip, #52]
	eor	r8, r8, r7
	vmov	r10, s12
	eors	r6, r6, r3
	eor	r6, r6, r10
	eors	r6, r6, r1
	ldr	r1, [ip, #12]
	eors	r2, r2, r3
	eors	r6, r6, r1
	str	r6, [ip, #12]
	ldr	r6, [ip, #24]
	vmov	r1, s11
	eor	r8, r8, r6
	ldr	r6, [ip, #60]
	eors	r3, r3, r1
	eors	r2, r2, r6
	str	r2, [ip, #60]
	vmov	r2, s14
	eors	r3, r3, r2
	str	r3, [ip, #0]
	ldr	r3, [ip, #128]
	str	r8, [ip, #24]
	eors	r3, r3, r2
	vmov	r2, s3
	eors	r2, r2, r3
	str	r3, [ip, #128]
	eor	r3, r3, lr
	eors	r3, r3, r0
	vmov	r0, s9
	eors	r0, r0, r2
	eor	r2, r9, r2
	eors	r0, r0, r1
	ldr	r1, [ip, #56]
	eor	r9, r9, lr
	eors	r0, r0, r1
	str	r0, [ip, #56]
	vmov	r0, s13
	eor	r9, r9, r0
	vmov	r1, s0
	eors	r1, r1, r2
	eors	r5, r5, r1
	eor	lr, lr, r1
	eors	r4, r4, r2
	ldr	r0, [ip, #40]
	eors	r5, r5, r7
	eors	r4, r4, r0
	ldr	r0, [ip, #16]
	str	r4, [ip, #40]
	eors	r3, r3, r0
	vmov	r0, s7
	str	r3, [ip, #16]
	eors	r0, r0, r2
	ldr	r1, [ip, #8]
	eors	r0, r0, r1
	str	r0, [ip, #8]
	ldr	r0, [ip, #32]
	eors	r5, r5, r0
	ldr	r0, [ip, #4]
	str	r5, [ip, #32]
	eor	r9, r9, r0
	ldr	r0, [ip, #20]
	str	r9, [ip, #4]
	eor	lr, lr, r0
	str	lr, [ip, #20]
	add	ip, ip, #64
	ldr	r4, [ip, #40]
	ldr	r5, [ip, #44]
	ldr	r6, [ip, #48]
	ldr	r7, [ip, #52]
	ldr	r8, [ip, #56]
	ldr	r0, [ip, #60]
	ldr	r1, [ip, #176]
	ldr	r2, [ip, #180]
	ldr	r3, [ip, #184]
	vmov	s2, r0
	eor	r3, r3, r8
	ldr	r10, [ip, #140]
	vmov	s1, r3
	eors	r1, r1, r6
	str	r3, [ip, #184]
	eors	r2, r2, r7
	ldr	r8, [ip, #152]
	ldr	fp, [ip, #156]
	ldr	lr, [ip, #160]
	vmov	s0, r5
	ldr	r7, [ip, #24]
	ldr	r9, [ip, #28]
	ldr	r3, [ip, #32]
	ldr	r0, [ip, #36]
	eor	lr, lr, r3
	str	r1, [ip, #176]
	str	lr, [ip, #160]
	eor	fp, fp, r9
	eor	r8, r8, r7
	str	r8, [ip, #152]
	vmov	s3, lr
	ldr	lr, [ip, #12]
	ldr	r5, [ip, #16]
	str	fp, [ip, #156]
	ldr	r6, [ip, #0]
	ldr	r7, [ip, #4]
	ldr	r3, [ip, #136]
	vmov	s5, r7
	str	r2, [ip, #180]
	eor	r10, r10, lr
	ldr	r7, [ip, #8]
	vmov	s4, r5
	ldr	r9, [ip, #128]
	ldr	lr, [ip, #164]
	str	r10, [ip, #140]
	eors	r3, r3, r7
	ldr	r7, [ip, #168]
	eor	lr, lr, r0
	eor	r9, r9, r6
	vmov	r0, s3
	str	r3, [ip, #136]
	ldr	r5, [ip, #20]
	str	r9, [ip, #128]
	vmov	s6, r5
	eors	r7, r7, r4
	eor	r5, r8, r2
	str	r7, [ip, #168]
	eor	r6, r10, r0
	str	lr, [ip, #164]
	ldr	r4, [ip, #188]
	vmov	s7, r5
	eor	r5, lr, r2
	vmov	s8, r7
	vmov	r7, s2
	eors	r4, r4, r7
	vmov	r7, s1
	str	r4, [ip, #188]
	eor	r0, r7, r9
	eors	r6, r6, r4
	vmov	s1, r9
	eors	r6, r6, r5
	vmov	s10, r4
	eor	r9, r3, r4
	eor	r8, r8, r9
	vmov	s12, r8
	eor	r0, r0, r8
	eor	r7, r7, r10
	vmov	r4, s0
	eor	r10, r10, r8
	eor	r2, r2, r9
	vmov	s11, r2
	eor	r9, lr, r1
	vmov	r2, s6
	vmov	s9, r9
	eor	r9, lr, fp
	eor	r9, r9, r3
	ldr	r3, [ip, #172]
	eor	r9, r9, r7
	eors	r3, r3, r4
	str	r3, [ip, #172]
	eor	lr, lr, r3
	vmov	s13, lr
	ldr	r4, [ip, #148]
	vmov	lr, s4
	eors	r4, r4, r2
	eor	r2, r8, r5
	ldr	r8, [ip, #144]
	str	r4, [ip, #148]
	eor	r8, r8, lr
	str	r8, [ip, #144]
	eor	lr, r3, r8
	eor	r6, r6, lr
	eor	r9, r9, lr
	ldr	lr, [ip, #24]
	eor	r9, r9, lr
	str	r9, [ip, #24]
	ldr	r9, [ip, #48]
	eor	lr, r3, r1
	eors	r3, r3, r7
	eor	r6, r6, r9
	eors	r3, r3, r5
	str	r6, [ip, #48]
	vmov	r6, s3
	eor	r9, r4, r6
	eor	r6, r6, lr
	vmov	s3, r3
	vmov	r3, s7
	eors	r0, r0, r6
	eors	r1, r1, r3
	ldr	r3, [ip, #56]
	vmov	s14, r1
	eors	r0, r0, r3
	str	r0, [ip, #56]
	vmov	r0, s1
	eor	r3, r8, r0
	eors	r2, r2, r3
	eors	r0, r0, r4
	eor	r4, r4, lr
	vmov	s1, r3
	vmov	r3, s8
	eors	r0, r0, r3
	eor	lr, r3, lr
	eor	r2, r2, lr
	eors	r0, r0, r1
	ldr	r1, [ip, #40]
	eor	r3, fp, r3
	eors	r0, r0, r1
	vmov	r1, s12
	eors	r5, r5, r3
	str	r0, [ip, #40]
	eor	r5, r5, r10
	vmov	r0, s13
	eors	r0, r0, r3
	eors	r0, r0, r1
	eor	r0, r0, r9
	eor	r9, r7, r9
	vmov	r1, s5
	eors	r5, r5, r1
	str	r5, [ip, #4]
	eors	r7, r7, r3
	vmov	r5, s11
	eor	r5, r5, r9
	eors	r7, r7, r6
	eor	r5, r5, lr
	ldr	r6, [ip, #132]
	eors	r6, r6, r1
	str	r6, [ip, #132]
	eor	r8, r8, r6
	ldr	r1, [ip, #28]
	eors	r6, r6, r3
	eor	r10, r10, r8
	eor	r8, fp, r8
	eors	r0, r0, r1
	str	r0, [ip, #28]
	ldr	r0, [ip, #0]
	vmov	r1, s7
	eors	r7, r7, r0
	str	r7, [ip, #0]
	ldr	r0, [ip, #8]
	eor	r8, r8, r4
	eors	r2, r2, r0
	vmov	r0, s1
	eor	fp, fp, r0
	str	r2, [ip, #8]
	vmov	r2, s3
	eors	r3, r3, r0
	eors	r0, r0, r6
	eors	r3, r3, r1
	ldr	r1, [ip, #52]
	eors	r0, r0, r4
	eors	r5, r5, r1
	eor	fp, fp, r9
	eors	r2, r2, r6
	str	r5, [ip, #52]
	vmov	r1, s6
	eors	r3, r3, r1
	vmov	r1, s10
	eors	r1, r1, r6
	eor	r1, r1, r9
	str	r3, [ip, #20]
	vmov	r3, s2
	eors	r2, r2, r3
	str	r2, [ip, #60]
	vmov	r2, s14
	eor	fp, fp, r2
	vmov	r2, s9
	eor	r10, r10, r2
	eors	r1, r1, r2
	ldr	r2, [ip, #32]
	eor	fp, fp, r2
	ldr	r2, [ip, #36]
	str	fp, [ip, #32]
	eor	r10, r10, r2
	str	r10, [ip, #36]
	vmov	r2, s0
	eor	r8, r8, r2
	ldr	r2, [ip, #12]
	str	r8, [ip, #44]
	eors	r1, r1, r2
	str	r1, [ip, #12]
	vmov	r1, s4
	eors	r0, r0, r1
	str	r0, [ip, #16]
	add	ip, ip, #192
	ldr	r5, [ip, #56]
	ldr	r10, [ip, #36]
	ldr	fp, [ip, #40]
	ldr	lr, [ip, #44]
	ldr	r7, [ip, #48]
	ldr	r8, [ip, #52]
	ldr	r1, [ip, #168]
	ldr	r2, [ip, #172]
	eor	r1, r1, fp
	ldr	r4, [ip, #180]
	ldr	r0, [ip, #156]
	eor	r4, r4, r8
	vmov	s0, r5
	vmov	s1, r0
	vmov	s7, r10
	vmov	s8, r7
	eor	lr, r2, lr
	ldr	r6, [ip, #188]
	ldr	r5, [ip, #60]
	ldr	r9, [ip, #32]
	eors	r6, r6, r5
	ldr	r0, [ip, #160]
	ldr	r5, [ip, #144]
	eor	r9, r9, r0
	vmov	s4, r5
	ldr	r5, [ip, #152]
	str	r6, [ip, #188]
	vmov	s2, r6
	ldr	r6, [ip, #140]
	vmov	s5, r5
	vmov	s3, r6
	ldr	r5, [ip, #132]
	ldr	r6, [ip, #148]
	vmov	s6, r5
	ldr	r3, [ip, #20]
	ldr	fp, [ip, #128]
	ldr	r7, [ip, #0]
	eors	r3, r3, r6
	eor	fp, r7, fp
	ldr	r10, [ip, #8]
	eor	r8, r8, r1
	eor	r7, r10, r4
	ldr	r5, [ip, #136]
	str	r4, [ip, #180]
	eor	r10, r10, r5
	eor	r5, r6, r1
	eor	r4, fp, r4
	eors	r5, r5, r4
	eor	r8, r8, r3
	str	r5, [ip, #20]
	vmov	s9, r8
	str	r1, [ip, #168]
	str	fp, [ip, #128]
	str	r9, [ip, #160]
	str	lr, [ip, #172]
	str	r10, [ip, #136]
	str	r3, [ip, #148]
	ldr	r5, [ip, #176]
	vmov	r6, s8
	eors	r5, r5, r6
	str	r5, [ip, #176]
	eors	r2, r2, r5
	vmov	r8, s7
	ldr	r6, [ip, #164]
	vmov	s10, r7
	eor	r6, r8, r6
	vmov	r8, s4
	eor	r7, r8, lr
	eors	r7, r7, r5
	eor	r7, r7, fp
	vmov	s11, r7
	vmov	r7, s0
	eor	fp, r7, fp
	vmov	s12, fp
	ldr	fp, [ip, #184]
	str	r6, [ip, #164]
	eor	r7, r7, fp
	ldr	fp, [ip, #16]
	str	r7, [ip, #184]
	eor	fp, fp, r8
	eor	r2, r2, fp
	eors	r2, r2, r3
	str	fp, [ip, #144]
	vmov	s4, fp
	vmov	r8, s5
	vmov	s0, r2
	eor	r2, r8, r10
	vmov	r8, s1
	ldr	fp, [ip, #28]
	eors	r2, r2, r7
	eor	fp, fp, r8
	eor	r7, fp, r7
	eors	r0, r0, r7
	eors	r7, r7, r5
	vmov	s13, r7
	str	fp, [ip, #156]
	vmov	s14, fp
	vmov	fp, s3
	eor	r7, lr, r9
	eor	r9, fp, r9
	eor	r9, r9, r10
	eor	r9, r9, r3
	eor	r10, r10, r7
	vmov	s1, r4
	eors	r3, r3, r4
	eor	r8, r8, r10
	eor	r4, r1, r6
	vmov	s15, r1
	ldr	r1, [ip, #12]
	eor	fp, fp, r1
	vmov	r1, s10
	eor	lr, lr, fp
	vmov	s10, r8
	eor	r1, r1, lr
	vmov	s3, r1
	eor	r1, r6, lr
	vmov	r8, s8
	eor	r8, r8, r6
	eor	r8, r8, fp
	str	fp, [ip, #140]
	ldr	r6, [ip, #60]
	eors	r2, r2, r1
	eor	r6, r6, lr
	ldr	lr, [ip, #24]
	str	r2, [ip, #24]
	vmov	r2, s5
	eor	r2, r2, lr
	eor	r8, r8, r7
	vmov	lr, s4
	eor	r8, r8, lr
	str	r8, [ip, #48]
	eors	r5, r5, r2
	eor	lr, lr, r5
	eor	r0, r0, lr
	eors	r0, r0, r1
	eors	r0, r0, r3
	str	r0, [ip, #32]
	str	r2, [ip, #152]
	eor	fp, fp, r10
	vmov	r8, s9
	eor	r8, r8, fp
	str	r8, [ip, #52]
	vmov	r8, s12
	eor	r8, r8, r2
	eor	r8, r8, r10
	str	r8, [ip, #56]
	vmov	r8, s6
	vmov	r10, s2
	vmov	r0, s7
	vmov	s2, r3
	eor	r0, r0, r10
	eor	r10, r4, r10
	eor	r2, r8, r2
	vmov	r1, s14
	eors	r2, r2, r1
	eor	r9, r9, r10
	vmov	r3, s13
	eor	r9, r9, r3
	str	r9, [ip, #12]
	vmov	r9, s10
	eor	r9, r9, r10
	str	r9, [ip, #28]
	vmov	r9, s3
	eor	r9, r9, r10
	eor	r2, r2, r10
	vmov	r10, s1
	eor	r2, r2, r10
	ldr	r10, [ip, #4]
	str	r2, [ip, #4]
	eor	r10, r10, r8
	vmov	r2, s15
	eor	r1, r1, r10
	eors	r4, r4, r1
	eor	r2, r2, r10
	eor	r9, r9, lr
	eors	r0, r0, r2
	eors	r6, r6, r4
	vmov	r1, s0
	eors	r1, r1, r4
	str	r1, [ip, #44]
	eor	r0, r0, lr
	eor	r0, r0, fp
	str	r0, [ip, #36]
	vmov	r0, s11
	eors	r0, r0, r2
	str	r0, [ip, #16]
	ldr	r0, [ip, #0]
	str	r10, [ip, #132]
	eors	r0, r0, r7
	eors	r0, r0, r2
	eors	r0, r0, r3
	str	r0, [ip, #0]
	ldr	r0, [ip, #40]
	str	r6, [ip, #60]
	eors	r0, r0, r7
	str	r9, [ip, #8]
	eors	r0, r0, r5
	vmov	r1, s2
	eors	r0, r0, r1
	str	r0, [ip, #40]
	add	ip, ip, #64
	ldr	r0, [ip, #172]
	ldr	r7, [ip, #36]
	ldr	r8, [ip, #40]
	ldr	r9, [ip, #44]
	ldr	r10, [ip, #48]
	ldr	fp, [ip, #52]
	ldr	lr, [ip, #56]
	ldr	r1, [ip, #60]
	eor	r9, r0, r9
	ldr	r2, [ip, #180]
	ldr	r3, [ip, #184]
	eor	r2, fp, r2
	eor	r3, lr, r3
	vmov	s0, r10
	vmov	s3, r1
	ldr	r5, [ip, #144]
	vmov	s6, r7
	vmov	s4, r5
	ldr	r5, [ip, #148]
	ldr	r7, [ip, #168]
	vmov	s5, r5
	eor	r7, r8, r7
	ldr	r6, [ip, #32]
	ldr	r10, [ip, #12]
	ldr	r1, [ip, #140]
	str	r2, [ip, #180]
	eor	r10, r1, r10
	vmov	s1, r2
	ldr	r2, [ip, #132]
	str	r10, [ip, #140]
	vmov	s2, r2
	ldr	r2, [ip, #160]
	ldr	r4, [ip, #24]
	ldr	r5, [ip, #152]
	ldr	fp, [ip, #156]
	eors	r4, r4, r5
	vmov	s7, r0
	eor	r10, r9, r10
	eors	r6, r6, r2
	str	r9, [ip, #172]
	eor	r0, fp, r9
	eor	lr, lr, r9
	vmov	s9, r9
	str	r3, [ip, #184]
	str	r4, [ip, #152]
	vmov	s8, r4
	str	r6, [ip, #160]
	eor	r5, r5, r10
	eors	r1, r1, r3
	vmov	r8, s6
	ldr	r9, [ip, #164]
	str	r7, [ip, #168]
	eor	r9, r8, r9
	ldr	r4, [ip, #8]
	ldr	r8, [ip, #136]
	str	r9, [ip, #164]
	eor	r8, r8, r4
	ldr	r4, [ip, #0]
	str	r8, [ip, #136]
	eor	r5, r5, r8
	eor	r8, r6, r8
	eor	lr, lr, r8
	vmov	s10, lr
	ldr	lr, [ip, #52]
	vmov	s11, r4
	eor	r4, r9, r3
	eors	r5, r5, r4
	eor	lr, lr, r7
	str	r5, [ip, #24]
	ldr	r5, [ip, #28]
	eor	lr, lr, r10
	eor	r5, r5, fp
	eors	r2, r2, r5
	vmov	fp, s3
	vmov	s13, r2
	vmov	s12, r4
	eor	r4, fp, r10
	vmov	s3, r10
	ldr	r2, [ip, #188]
	str	r5, [ip, #156]
	eor	fp, fp, r2
	str	fp, [ip, #188]
	vmov	r2, s5
	ldr	r10, [ip, #20]
	eor	r10, r2, r10
	eors	r2, r2, r7
	eor	lr, lr, r10
	eor	lr, lr, r8
	eor	r8, fp, r8
	str	lr, [ip, #52]
	vmov	lr, s0
	vmov	s5, r2
	eor	r2, lr, r9
	eor	r9, r7, r9
	eor	r0, r0, r9
	eor	r0, r0, r8
	str	r0, [ip, #28]
	vmov	r0, s6
	eors	r2, r2, r6
	vmov	s6, r2
	str	r10, [ip, #148]
	eor	r1, r1, r8
	eor	r0, r0, r8
	vmov	r8, s2
	ldr	r2, [ip, #4]
	vmov	s2, r1
	eor	r2, r8, r2
	eors	r4, r4, r2
	eor	r1, r5, r9
	eors	r4, r4, r1
	eor	r8, r8, fp
	str	r4, [ip, #60]
	ldr	r4, [ip, #176]
	eor	r8, r8, r1
	eor	r4, r4, lr
	eors	r7, r7, r4
	eor	r10, r4, r10
	eors	r7, r7, r2
	ldr	lr, [ip, #8]
	eors	r0, r0, r7
	vmov	s0, r0
	str	r2, [ip, #132]
	eor	lr, lr, r4
	str	r4, [ip, #176]
	vmov	r4, s9
	vmov	r0, s1
	eor	lr, lr, r0
	eor	lr, lr, fp
	eor	lr, lr, r9
	ldr	r9, [ip, #40]
	eors	r7, r7, r4
	eor	r9, r9, r4
	vmov	r4, s11
	eor	r9, r9, r6
	eors	r6, r6, r4
	eors	r6, r6, r5
	eors	r6, r6, r3
	eors	r6, r6, r7
	str	r6, [ip, #0]
	vmov	r3, s2
	eor	r1, r1, r10
	eors	r3, r3, r1
	str	r3, [ip, #12]
	ldr	r3, [ip, #128]
	ldr	r6, [ip, #16]
	eors	r4, r4, r3
	vmov	r3, s5
	eors	r3, r3, r4
	eors	r3, r3, r0
	str	r3, [ip, #20]
	vmov	r3, s4
	eor	r5, r3, r4
	eors	r6, r6, r3
	eors	r5, r5, r7
	str	r5, [ip, #16]
	vmov	r3, s3
	vmov	r5, s7
	eors	r5, r5, r6
	eors	r5, r5, r2
	eors	r5, r5, r1
	str	r5, [ip, #44]
	str	r4, [ip, #128]
	eors	r3, r3, r6
	vmov	r1, s13
	str	r6, [ip, #144]
	vmov	r2, s12
	eors	r1, r1, r3
	eors	r1, r1, r2
	vmov	r2, s8
	eors	r4, r4, r2
	eors	r0, r0, r4
	eor	r10, r10, r0
	eor	r8, r8, r0
	vmov	r5, s10
	eors	r5, r5, r4
	eors	r2, r2, r3
	eor	r9, r9, r10
	vmov	r0, s6
	eors	r0, r0, r3
	eor	r1, r1, r10
	str	r0, [ip, #48]
	eor	lr, lr, r2
	vmov	r0, s0
	eors	r0, r0, r2
	str	r8, [ip, #4]
	str	r5, [ip, #56]
	str	r1, [ip, #32]
	str	r9, [ip, #40]
	str	r0, [ip, #36]
	str	lr, [ip, #8]
	add	ip, ip, #192
	ldr	r2, [ip, #24]
	ldr	r3, [ip, #28]
	ldr	r4, [ip, #32]
	ldr	r5, [ip, #36]
	ldr	r6, [ip, #40]
	ldr	r7, [ip, #44]
	ldr	r8, [ip, #48]
	ldr	r9, [ip, #52]
	ldr	r10, [ip, #56]
	ldr	fp, [ip, #60]
	vmov	s3, r7
	vmov	s0, fp
	vmov	s2, r10
	vmov	s1, r2
	vmov	s4, r3
	ldr	r3, [ip, #160]
	vmov	s5, r9
	eors	r3, r3, r4
	vmov	s7, r5
	vmov	s6, r6
	ldr	r6, [ip, #176]
	ldr	r0, [ip, #16]
	ldr	r1, [ip, #20]
	eor	r6, r6, r8
	ldr	r10, [ip, #144]
	ldr	r7, [ip, #148]
	eor	r10, r10, r0
	eors	r7, r7, r1
	str	r7, [ip, #148]
	ldr	lr, [ip, #132]
	ldr	fp, [ip, #136]
	ldr	r1, [ip, #4]
	ldr	r9, [ip, #8]
	ldr	r2, [ip, #12]
	eor	lr, lr, r1
	eor	fp, fp, r9
	ldr	r9, [ip, #140]
	ldr	r5, [ip, #0]
	eor	r9, r9, r2
	ldr	r1, [ip, #128]
	str	r3, [ip, #160]
	eors	r1, r1, r5
	str	lr, [ip, #132]
	str	r10, [ip, #144]
	str	r1, [ip, #128]
	str	r9, [ip, #140]
	str	r6, [ip, #176]
	eors	r7, r7, r6
	eor	r2, lr, r10
	vmov	s8, lr
	vmov	s10, r6
	str	fp, [ip, #136]
	eors	r2, r2, r7
	vmov	r4, s7
	ldr	lr, [ip, #164]
	vmov	r6, s5
	eor	lr, lr, r4
	vmov	r5, s6
	ldr	r4, [ip, #168]
	str	lr, [ip, #164]
	eors	r4, r4, r5
	eor	r5, r9, fp
	vmov	s9, fp
	ldr	fp, [ip, #180]
	str	r4, [ip, #168]
	eor	fp, fp, r6
	eor	r8, fp, r4
	eor	r8, r8, r1
	str	fp, [ip, #180]
	eor	r8, r8, r10
	vmov	s11, r10
	ldr	r10, [ip, #20]
	vmov	s13, r3
	eor	r8, r8, r10
	str	r8, [ip, #20]
	ldr	r8, [ip, #156]
	vmov	r10, s4
	eor	r8, r8, r10
	eor	r10, fp, r3
	vmov	s12, fp
	vmov	r3, s3
	eor	fp, r8, lr
	eor	fp, fp, r2
	eor	fp, fp, r3
	str	fp, [ip, #44]
	ldr	fp, [ip, #172]
	vmov	s3, r9
	eor	fp, fp, r3
	str	r8, [ip, #156]
	str	fp, [ip, #172]
	ldr	r3, [ip, #184]
	vmov	r9, s2
	eor	r3, r3, r9
	str	r3, [ip, #184]
	eor	r9, fp, r4
	vmov	s14, r4
	eor	r4, lr, r10
	eor	r5, r5, r9
	eor	r10, r7, r10
	eor	r5, r5, r10
	eors	r5, r5, r6
	str	r5, [ip, #52]
	eor	r5, r1, r9
	eors	r5, r5, r2
	eors	r5, r5, r0
	eor	r3, r8, r3
	vmov	r2, s11
	str	r5, [ip, #16]
	vmov	r0, s3
	eor	r5, r0, r2
	eors	r0, r0, r3
	eor	r6, fp, r5
	vmov	s3, r5
	eors	r4, r4, r6
	ldr	r5, [ip, #48]
	eors	r6, r6, r3
	eors	r4, r4, r5
	str	r4, [ip, #48]
	vmov	r4, s13
	eors	r3, r3, r4
	vmov	r5, s10
	vmov	s5, r0
	eor	r0, r5, r9
	eors	r7, r7, r3
	eors	r0, r0, r3
	ldr	r3, [ip, #0]
	vmov	r5, s12
	eors	r0, r0, r3
	str	r0, [ip, #0]
	ldr	r0, [ip, #152]
	vmov	r3, s1
	eors	r0, r0, r3
	eors	r5, r5, r0
	eor	r8, r8, r5
	eors	r2, r2, r5
	vmov	r5, s9
	eors	r5, r5, r0
	str	r0, [ip, #152]
	eors	r0, r0, r1
	eor	r10, r10, r0
	eor	fp, fp, r5
	vmov	r0, s6
	eor	r6, r6, r10
	eor	r10, r10, r0
	ldr	r0, [ip, #32]
	str	r10, [ip, #40]
	eors	r6, r6, r0
	str	r6, [ip, #32]
	ldr	r0, [ip, #188]
	vmov	r6, s0
	eors	r0, r0, r6
	eor	r10, lr, r0
	str	r0, [ip, #188]
	eors	r0, r0, r4
	eors	r0, r0, r1
	vmov	r1, s14
	eor	r1, r1, r10
	eor	r9, r9, r10
	eor	r4, r4, r9
	eor	r0, r0, fp
	eor	r8, r8, r1
	eors	r7, r7, r1
	ldr	r1, [ip, #12]
	eor	lr, lr, fp
	eors	r7, r7, r1
	vmov	r1, s5
	eor	lr, lr, r1
	eor	lr, lr, r3
	vmov	r3, s2
	eors	r0, r0, r3
	str	r0, [ip, #56]
	str	r7, [ip, #12]
	str	lr, [ip, #24]
	vmov	r0, s8
	eors	r4, r4, r5
	eors	r5, r5, r0
	eor	r0, r0, r9
	vmov	r3, s3
	eors	r0, r0, r1
	eors	r5, r5, r3
	vmov	r3, s10
	eor	r3, r3, r9
	eors	r0, r0, r6
	str	r0, [ip, #60]
	vmov	r0, s4
	eors	r4, r4, r0
	ldr	r0, [ip, #4]
	str	r4, [ip, #28]
	eor	r8, r8, r0
	eors	r2, r2, r3
	str	r8, [ip, #4]
	eors	r5, r5, r3
	vmov	r0, s7
	eors	r5, r5, r0
	ldr	r0, [ip, #8]
	str	r5, [ip, #36]
	eors	r2, r2, r0
	str	r2, [ip, #8]
	add	ip, ip, #64
	ldr	r2, [ip, #32]
	ldr	r3, [ip, #36]
	ldr	r4, [ip, #40]
	ldr	r5, [ip, #44]
	ldr	r6, [ip, #48]
	ldr	r7, [ip, #52]
	ldr	r0, [ip, #56]
	ldr	r1, [ip, #60]
	ldr	r10, [ip, #180]
	ldr	fp, [ip, #184]
	ldr	lr, [ip, #188]
	eor	fp, fp, r0
	eor	r10, r10, r7
	vmov	s1, r3
	vmov	s2, r6
	vmov	s0, r2
	vmov	s3, r4
	vmov	s4, r5
	eor	lr, lr, r1
	ldr	r2, [ip, #144]
	ldr	r3, [ip, #148]
	ldr	r6, [ip, #152]
	ldr	r9, [ip, #156]
	ldr	r5, [ip, #16]
	ldr	r8, [ip, #20]
	ldr	r0, [ip, #24]
	ldr	r4, [ip, #28]
	eor	r3, r3, r8
	eor	r9, r9, r4
	eors	r6, r6, r0
	eors	r2, r2, r5
	str	fp, [ip, #184]
	str	r10, [ip, #180]
	str	r3, [ip, #148]
	str	lr, [ip, #188]
	eor	fp, fp, r9
	str	r9, [ip, #156]
	vmov	s5, r9
	ldr	r8, [ip, #172]
	vmov	r5, s4
	eor	r8, r8, r5
	str	r2, [ip, #144]
	str	r6, [ip, #152]
	str	r8, [ip, #172]
	ldr	r5, [ip, #168]
	vmov	r4, s3
	eors	r5, r5, r4
	str	r5, [ip, #168]
	ldr	r9, [ip, #4]
	ldr	r4, [ip, #8]
	ldr	r0, [ip, #12]
	ldr	r7, [ip, #132]
	vmov	s7, r8
	eor	r7, r7, r9
	eor	r9, r8, lr
	vmov	s6, r9
	eor	r9, r5, r8
	eor	r8, r5, r10
	vmov	s8, r8
	ldr	r8, [ip, #136]
	str	r7, [ip, #132]
	eor	r8, r8, r4
	eor	r4, r8, r9
	str	r8, [ip, #136]
	eor	r8, r6, r8
	eor	r6, r10, r6
	vmov	s9, r6
	vmov	s10, r4
	ldr	r6, [ip, #176]
	vmov	r4, s2
	eors	r6, r6, r4
	str	r6, [ip, #176]
	vmov	s11, r6
	eors	r3, r3, r6
	ldr	r6, [ip, #0]
	vmov	s12, r6
	ldr	r6, [ip, #140]
	eors	r6, r6, r0
	eor	r10, r10, r6
	str	r6, [ip, #140]
	eor	r4, r6, r8
	eor	r0, r7, r2
	eors	r4, r4, r0
	eors	r0, r0, r3
	vmov	s14, r0
	vmov	s13, r4
	eor	r6, r6, fp
	ldr	r4, [ip, #164]
	vmov	r0, s1
	eors	r4, r4, r0
	eor	lr, r4, lr
	eor	r5, r5, lr
	eor	lr, r9, lr
	eor	r7, r7, lr
	eors	r7, r7, r6
	eors	r7, r7, r1
	str	r7, [ip, #60]
	vmov	r1, s7
	str	r4, [ip, #164]
	eors	r6, r6, r1
	vmov	r0, s0
	ldr	r7, [ip, #160]
	eors	r7, r7, r0
	eors	r1, r1, r7
	eors	r1, r1, r2
	eors	r1, r1, r4
	eors	r3, r3, r7
	vmov	r0, s10
	eors	r0, r0, r3
	str	r7, [ip, #160]
	eor	r0, r0, r10
	eor	r1, r1, r10
	vmov	r10, s2
	eor	r1, r1, r10
	str	r1, [ip, #48]
	ldr	r1, [ip, #52]
	vmov	r10, s5
	eors	r0, r0, r1
	str	r0, [ip, #52]
	eor	r0, fp, r3
	eors	r0, r0, r5
	ldr	r1, [ip, #12]
	eors	r0, r0, r1
	eor	r1, r4, r8
	str	r0, [ip, #12]
	vmov	r0, s9
	eor	r4, r10, r4
	eor	r10, r10, r0
	eors	r3, r3, r0
	eors	r1, r1, r6
	eors	r6, r6, r3
	eor	r10, r10, r5
	ldr	r5, [ip, #24]
	vmov	s2, r6
	eors	r1, r1, r5
	str	r1, [ip, #24]
	vmov	r1, s14
	ldr	r6, [ip, #4]
	eors	r0, r0, r2
	eor	r10, r10, r6
	eor	r8, r7, r8
	vmov	r5, s11
	eors	r7, r7, r5
	eor	r5, r5, lr
	vmov	r6, s13
	eor	r7, r7, r9
	eors	r4, r4, r1
	str	r10, [ip, #4]
	eor	lr, lr, r8
	eors	r6, r6, r5
	eors	r0, r0, r5
	ldr	r5, [ip, #28]
	eor	r7, r7, fp
	eor	lr, lr, r5
	vmov	r5, s4
	eors	r4, r4, r5
	str	r4, [ip, #44]
	ldr	r4, [ip, #8]
	str	lr, [ip, #28]
	eors	r0, r0, r4
	str	r0, [ip, #8]
	vmov	r0, s1
	eors	r6, r6, r0
	vmov	r0, s12
	eors	r7, r7, r0
	ldr	r4, [ip, #128]
	str	r7, [ip, #0]
	eors	r4, r4, r0
	eor	r9, r4, r9
	eor	r9, r9, r1
	ldr	r0, [ip, #16]
	str	r6, [ip, #36]
	eor	r9, r9, r0
	vmov	r0, s6
	eors	r0, r0, r4
	str	r4, [ip, #128]
	eors	r2, r2, r4
	eors	r4, r4, r3
	vmov	r3, s8
	vmov	r1, s2
	eors	r3, r3, r2
	eors	r1, r1, r2
	str	r9, [ip, #16]
	eor	r0, r0, r8
	ldr	r2, [ip, #56]
	eors	r0, r0, r2
	str	r0, [ip, #56]
	vmov	r0, s3
	eors	r4, r4, r0
	ldr	r0, [ip, #20]
	str	r4, [ip, #40]
	eors	r3, r3, r0
	vmov	r0, s0
	eors	r1, r1, r0
	str	r3, [ip, #20]
	str	r1, [ip, #32]
	add	ip, ip, #192
	ldr	r0, [ip, #160]
	ldr	r1, [ip, #32]
	ldr	r3, [ip, #24]
	eors	r1, r1, r0
	ldr	r2, [ip, #152]
	vmov	s10, r0
	eors	r2, r2, r3
	str	r1, [ip, #160]
	ldr	r4, [ip, #48]
	ldr	r5, [ip, #176]
	ldr	r7, [ip, #168]
	eors	r5, r5, r4
	ldr	r6, [ip, #40]
	ldr	r9, [ip, #132]
	eors	r6, r6, r7
	ldr	r10, [ip, #4]
	eor	r8, r6, r5
	eor	r9, r10, r9
	eor	fp, r8, r9
	eor	lr, r2, fp
	vmov	s0, fp
	vmov	s1, r9
	vmov	s2, r6
	ldr	r4, [ip, #20]
	ldr	r3, [ip, #148]
	ldr	fp, [ip, #128]
	ldr	r10, [ip, #0]
	eors	r3, r3, r4
	eor	fp, r10, fp
	eor	r4, r3, fp
	ldr	r9, [ip, #44]
	ldr	r6, [ip, #172]
	vmov	s3, lr
	eor	r6, r9, r6
	ldr	r9, [ip, #144]
	str	fp, [ip, #128]
	eor	r7, r9, r6
	eors	r7, r7, r4
	eor	r7, r7, lr
	ldr	lr, [ip, #16]
	str	r7, [ip, #16]
	ldr	r7, [ip, #136]
	vmov	s4, r4
	ldr	r4, [ip, #8]
	ldr	r0, [ip, #12]
	eors	r4, r4, r7
	vmov	s5, r7
	str	r4, [ip, #136]
	eor	r7, r4, r1
	vmov	s6, r4
	vmov	s7, r1
	ldr	r1, [ip, #188]
	eor	r4, r8, r7
	vmov	s8, r8
	ldr	r8, [ip, #60]
	eor	r10, r10, r6
	eor	r8, r8, r1
	eor	r1, r8, r4
	vmov	s9, r8
	ldr	r8, [ip, #140]
	eor	r10, r10, r4
	eor	r8, r8, r0
	vmov	s11, r8
	eor	r0, r6, r8
	ldr	r8, [ip, #180]
	vmov	s12, r1
	eor	r9, r8, r3
	eor	r9, r9, r0
	eor	r9, r9, r1
	ldr	r1, [ip, #52]
	str	r9, [ip, #52]
	eor	r8, r8, r1
	eor	r1, r8, r2
	eor	r9, r6, r1
	vmov	s13, r2
	eor	r9, r5, r9
	str	r5, [ip, #176]
	ldr	r2, [ip, #184]
	vmov	s14, r8
	eor	r8, r2, fp
	eor	r8, r8, r7
	vmov	s15, fp
	ldr	fp, [ip, #56]
	eor	r8, r8, r9
	eor	fp, fp, r2
	str	r8, [ip, #56]
	ldr	r2, [ip, #156]
	ldr	r4, [ip, #28]
	str	r6, [ip, #172]
	eors	r2, r2, r4
	eor	r8, r2, fp
	eor	r10, r10, r8
	str	r10, [ip, #0]
	ldr	r10, [ip, #144]
	ldr	r5, [ip, #164]
	eor	r10, r10, lr
	vmov	lr, s10
	vmov	s10, r7
	vmov	r7, s8
	eor	lr, lr, r10
	eor	lr, lr, r7
	eor	lr, lr, r0
	vmov	r7, s4
	eor	lr, lr, r1
	eor	lr, lr, r7
	eor	lr, lr, r8
	str	lr, [ip, #32]
	ldr	lr, [ip, #36]
	str	fp, [ip, #184]
	eor	lr, lr, r5
	ldr	r5, [ip, #168]
	eor	r7, lr, r7
	eors	r5, r5, r7
	eor	r5, r5, r9
	str	r5, [ip, #40]
	vmov	r5, s2
	eors	r4, r4, r5
	str	r5, [ip, #168]
	eors	r4, r4, r6
	vmov	r6, s9
	str	r2, [ip, #156]
	vmov	s8, r2
	str	r3, [ip, #148]
	vmov	r5, s10
	eors	r4, r4, r6
	eor	r9, lr, r10
	eor	r4, r4, r9
	eors	r4, r4, r5
	str	r4, [ip, #28]
	vmov	r4, s1
	str	r4, [ip, #132]
	vmov	r4, s14
	ldr	r5, [ip, #48]
	vmov	s1, lr
	eor	lr, r0, r9
	vmov	s4, r0
	str	r10, [ip, #144]
	str	r4, [ip, #180]
	eors	r5, r5, r4
	vmov	r4, s7
	eors	r5, r5, r4
	eor	fp, fp, lr
	eor	r5, r5, fp
	str	r5, [ip, #48]
	vmov	r0, s6
	ldr	r5, [ip, #24]
	vmov	r2, s15
	eors	r5, r5, r0
	eors	r5, r5, r3
	eor	r5, r5, fp
	str	r5, [ip, #24]
	vmov	fp, s5
	vmov	r5, s11
	eor	fp, fp, r2
	vmov	r2, s0
	eor	fp, fp, r2
	eor	fp, fp, lr
	eors	r1, r1, r6
	eor	fp, fp, r1
	str	fp, [ip, #8]
	ldr	lr, [ip, #12]
	ldr	fp, [ip, #188]
	eor	lr, lr, r8
	eor	lr, lr, r7
	vmov	r7, s12
	eor	lr, lr, r7
	ldr	r7, [ip, #164]
	str	r5, [ip, #140]
	eor	r7, r7, r10
	eors	r7, r7, r5
	eors	r7, r7, r0
	str	r6, [ip, #188]
	eors	r7, r7, r6
	vmov	r0, s3
	eors	r7, r7, r0
	ldr	r0, [ip, #44]
	str	lr, [ip, #12]
	eors	r0, r0, r4
	eors	r0, r0, r3
	vmov	r3, s8
	ldr	r4, [ip, #20]
	str	r7, [ip, #36]
	eor	r0, r0, r9
	eors	r2, r2, r3
	eors	r0, r0, r2
	str	r0, [ip, #44]
	vmov	r0, s13
	str	r0, [ip, #152]
	vmov	r0, s1
	str	r0, [ip, #164]
	vmov	r6, s14
	eor	r4, r4, r10
	eors	r4, r4, r6
	vmov	r6, s15
	eors	r4, r4, r6
	vmov	r6, s2
	eors	r6, r6, r3
	eors	r4, r4, r6
	ldr	r3, [ip, #4]
	str	r4, [ip, #20]
	eors	r3, r3, r0
	eor	fp, fp, r0
	eors	r3, r3, r5
	eors	r3, r3, r1
	eors	r3, r3, r6
	vmov	r0, s4
	eor	fp, fp, r0
	eor	fp, fp, r2
	str	r3, [ip, #4]
	str	fp, [ip, #60]
	add	ip, ip, #64
	ldr	r1, [ip, #16]
	ldr	r2, [ip, #20]
	ldr	r7, [ip, #36]
	ldr	r3, [ip, #40]
	ldr	r4, [ip, #44]
	ldr	r5, [ip, #168]
	ldr	r6, [ip, #172]
	eors	r5, r5, r3
	eors	r6, r6, r4
	vmov	s0, r7
	ldr	r10, [ip, #148]
	ldr	r9, [ip, #60]
	eor	r10, r10, r2
	vmov	s3, r9
	vmov	s1, r1
	ldr	r0, [ip, #12]
	ldr	fp, [ip, #140]
	ldr	r8, [ip, #180]
	ldr	r7, [ip, #184]
	eor	fp, fp, r0
	ldr	r1, [ip, #52]
	ldr	lr, [ip, #56]
	eor	r8, r8, r1
	eor	r7, r7, lr
	ldr	r3, [ip, #4]
	ldr	r4, [ip, #132]
	str	r5, [ip, #168]
	eors	r4, r4, r3
	vmov	s2, r5
	str	fp, [ip, #140]
	ldr	r5, [ip, #8]
	ldr	r9, [ip, #32]
	str	r10, [ip, #148]
	str	r7, [ip, #184]
	ldr	r0, [ip, #0]
	str	r8, [ip, #180]
	str	r6, [ip, #172]
	vmov	lr, s1
	ldr	r1, [ip, #144]
	str	r4, [ip, #132]
	eor	r1, r1, lr
	ldr	lr, [ip, #136]
	vmov	r2, s3
	eor	lr, lr, r5
	ldr	r5, [ip, #188]
	str	r1, [ip, #144]
	eors	r5, r5, r2
	ldr	r2, [ip, #128]
	str	lr, [ip, #136]
	eors	r2, r2, r0
	str	r5, [ip, #188]
	vmov	s4, r5
	eor	r5, r6, r1
	vmov	s5, r6
	vmov	s7, r1
	eor	r6, lr, r7
	ldr	r3, [ip, #48]
	vmov	r1, s0
	eor	r6, r6, r10
	vmov	s6, r10
	ldr	r10, [ip, #164]
	vmov	s8, fp
	eor	r10, r10, r1
	eor	r1, fp, r10
	eor	fp, r1, r5
	vmov	s9, r5
	ldr	r5, [ip, #160]
	str	r10, [ip, #164]
	eor	r5, r5, r9
	eors	r7, r7, r5
	eor	r9, r8, r7
	eor	r9, r9, fp
	eor	r6, r6, fp
	eor	r9, r9, r3
	str	r9, [ip, #48]
	ldr	r9, [ip, #176]
	eor	fp, r4, r1
	eor	r9, r9, r3
	vmov	s10, r4
	vmov	s13, fp
	ldr	fp, [ip, #24]
	str	r5, [ip, #160]
	eor	r3, r5, r10
	vmov	r4, s4
	vmov	s11, r10
	eor	r10, lr, r4
	eor	r5, r5, r8
	eor	r5, r5, r10
	vmov	s12, r5
	eor	r6, r6, fp
	str	r6, [ip, #24]
	ldr	r6, [ip, #152]
	str	r9, [ip, #176]
	eor	r6, r6, fp
	str	r2, [ip, #128]
	ldr	r5, [ip, #28]
	str	r6, [ip, #152]
	vmov	s14, r2
	vmov	fp, s2
	vmov	s15, r10
	eor	r2, fp, r10
	vmov	r10, s9
	eor	r2, r2, r10
	eors	r2, r2, r3
	eors	r2, r2, r5
	str	r2, [ip, #28]
	ldr	r2, [ip, #156]
	vmov	s4, r3
	eors	r2, r2, r5
	eor	r3, lr, r9
	vmov	r10, s7
	eors	r4, r4, r2
	eor	r5, r2, r7
	str	r2, [ip, #156]
	eor	r2, r2, r10
	eor	r10, r10, r6
	vmov	s7, r10
	vmov	r10, s5
	eor	r3, r3, r10
	eors	r3, r3, r7
	eor	r9, fp, r9
	eor	r10, r10, r9
	eor	lr, lr, r10
	eor	lr, lr, r5
	eor	lr, lr, r0
	str	lr, [ip, #0]
	eor	r0, fp, r6
	eor	r0, r0, r8
	eors	r0, r0, r1
	vmov	r1, s14
	eor	r8, r1, r8
	eor	fp, fp, r8
	eor	r6, r6, r8
	eors	r0, r0, r4
	ldr	r7, [ip, #4]
	eor	fp, fp, r2
	eors	r0, r0, r7
	str	r0, [ip, #4]
	ldr	r0, [ip, #20]
	eors	r3, r3, r6
	eor	fp, fp, r0
	ldr	r0, [ip, #56]
	str	fp, [ip, #20]
	eors	r3, r3, r0
	str	r3, [ip, #56]
	vmov	r0, s7
	eor	r3, r8, r0
	vmov	r7, s13
	eor	fp, r0, r7
	eor	r7, r10, r7
	eors	r7, r7, r4
	vmov	r4, s15
	vmov	lr, s3
	eor	r7, r7, lr
	str	r7, [ip, #60]
	eors	r3, r3, r5
	eor	r8, r10, r8
	vmov	r7, s6
	eor	fp, r4, fp
	eor	r10, r7, r10
	eor	r7, r7, r9
	eor	r9, r9, fp
	eor	r8, r8, fp
	ldr	lr, [ip, #8]
	vmov	fp, s8
	eor	r8, r8, lr
	eor	fp, fp, r10
	str	r8, [ip, #8]
	vmov	r8, s12
	eor	r8, r8, fp
	eor	r3, r3, fp
	ldr	fp, [ip, #32]
	eor	r3, r3, fp
	str	r3, [ip, #32]
	vmov	r3, s0
	eor	r9, r9, r3
	ldr	r3, [ip, #52]
	str	r9, [ip, #36]
	eor	r8, r8, r3
	str	r8, [ip, #52]
	vmov	r3, s11
	eor	r8, r3, r1
	eor	r8, r8, r4
	vmov	r4, s10
	eors	r1, r1, r4
	eors	r1, r1, r0
	eor	r8, r8, r5
	eor	r3, r3, r10
	eor	r1, r1, r10
	eors	r3, r3, r6
	eor	r8, r8, r7
	eors	r4, r4, r7
	vmov	r0, s4
	eors	r4, r4, r0
	vmov	r0, s1
	eors	r1, r1, r0
	ldr	r0, [ip, #44]
	eors	r4, r4, r2
	eors	r4, r4, r0
	ldr	r0, [ip, #40]
	str	r1, [ip, #16]
	eors	r3, r3, r0
	ldr	r0, [ip, #12]
	str	r3, [ip, #40]
	eor	r8, r8, r0
	str	r4, [ip, #44]
	str	r8, [ip, #12]
	add	ip, ip, #192
	ldr	r9, [ip, #20]
	ldr	r10, [ip, #24]
	ldr	fp, [ip, #28]
	ldr	r0, [ip, #156]
	ldr	r1, [ip, #160]
	ldr	lr, [ip, #148]
	ldr	r8, [ip, #152]
	ldr	r2, [ip, #52]
	eor	r8, r10, r8
	vmov	s0, r1
	ldr	r1, [ip, #184]
	ldr	r5, [ip, #188]
	eor	fp, fp, r0
	ldr	r3, [ip, #168]
	ldr	r4, [ip, #172]
	ldr	r10, [ip, #176]
	vmov	s3, r0
	vmov	s2, r2
	str	fp, [ip, #156]
	ldr	r7, [ip, #36]
	ldr	r2, [ip, #56]
	ldr	r6, [ip, #60]
	eors	r2, r2, r1
	eor	r9, r9, lr
	str	r2, [ip, #184]
	vmov	s6, r2
	vmov	s1, r3
	eors	r5, r5, r6
	vmov	s5, fp
	str	r8, [ip, #152]
	ldr	r3, [ip, #48]
	vmov	s4, r1
	eor	r10, r10, r3
	eor	r6, r4, r10
	eor	r3, r7, r8
	ldr	r7, [ip, #0]
	str	r5, [ip, #188]
	ldr	r4, [ip, #40]
	vmov	s8, r3
	str	r10, [ip, #176]
	str	r9, [ip, #148]
	vmov	r1, s1
	eors	r4, r4, r1
	ldr	r1, [ip, #136]
	vmov	s7, r6
	eor	lr, lr, r4
	eor	lr, lr, fp
	vmov	s12, r1
	str	r4, [ip, #168]
	vmov	s9, r4
	ldr	r3, [ip, #180]
	ldr	r6, [ip, #128]
	ldr	fp, [ip, #140]
	ldr	r2, [ip, #144]
	eors	r6, r6, r7
	vmov	r7, s2
	eors	r3, r3, r7
	eor	lr, lr, r6
	eor	r7, r7, r9
	eor	lr, lr, r3
	vmov	s2, r7
	str	lr, [ip, #20]
	eor	lr, r4, r10
	str	r6, [ip, #128]
	vmov	s13, lr
	ldr	r7, [ip, #8]
	vmov	r4, s0
	eor	r0, r4, lr
	eor	r4, r8, r6
	eors	r7, r7, r1
	str	r7, [ip, #136]
	ldr	r1, [ip, #16]
	str	r3, [ip, #180]
	eors	r1, r1, r2
	eor	r6, fp, r6
	eors	r3, r3, r4
	eors	r0, r0, r3
	eors	r4, r4, r2
	str	r1, [ip, #144]
	vmov	s11, r4
	eor	r6, r6, r9
	ldr	r4, [ip, #132]
	eor	r6, r6, lr
	vmov	r2, s8
	vmov	s10, r0
	eor	r10, r10, r3
	eors	r2, r2, r1
	eors	r3, r3, r5
	ldr	r0, [ip, #44]
	vmov	s14, r4
	vmov	s8, r3
	vmov	r4, s5
	ldr	r3, [ip, #32]
	vmov	lr, s0
	eor	r3, r3, lr
	eors	r5, r5, r3
	str	r3, [ip, #160]
	eors	r6, r6, r5
	eors	r5, r5, r7
	vmov	lr, s7
	eor	lr, lr, r3
	vmov	s0, lr
	vmov	lr, s6
	eor	r3, r3, lr
	vmov	s7, r3
	ldr	r3, [ip, #0]
	eors	r3, r3, r4
	eors	r3, r3, r7
	vmov	s15, r3
	ldr	r3, [ip, #24]
	eors	r3, r3, r7
	ldr	r7, [ip, #172]
	eors	r7, r7, r0
	str	r7, [ip, #172]
	vmov	r0, s4
	vmov	s4, r3
	vmov	r3, s3
	eors	r0, r0, r7
	eors	r0, r0, r5
	eor	r0, r0, r10
	str	r0, [ip, #56]
	ldr	r0, [ip, #36]
	eors	r3, r3, r7
	eor	r3, r3, r8
	ldr	r8, [ip, #164]
	eor	r0, r0, r8
	str	r0, [ip, #164]
	ldr	r8, [ip, #12]
	eors	r4, r4, r0
	eor	lr, lr, r4
	eor	r8, r8, fp
	str	r8, [ip, #140]
	eor	r2, r2, r8
	vmov	fp, s13
	eor	r6, r6, lr
	str	r6, [ip, #12]
	vmov	r6, s1
	eors	r6, r6, r0
	eors	r0, r0, r1
	eor	r6, r6, r9
	eor	r6, r6, r10
	str	r6, [ip, #40]
	eors	r3, r3, r0
	eor	r1, r1, r9
	ldr	r9, [ip, #4]
	vmov	r10, s9
	vmov	r6, s14
	eor	r9, r6, r9
	eor	r6, r6, r10
	vmov	s1, r1
	eor	fp, fp, r9
	eor	r2, r2, fp
	eors	r2, r2, r5
	eor	r6, r6, r8
	eor	r10, r10, r5
	str	r2, [ip, #36]
	eor	r8, r7, r8
	vmov	r2, s8
	eor	r3, r3, r10
	str	r3, [ip, #28]
	ldr	r5, [ip, #60]
	eor	lr, r8, lr
	eor	r7, r7, fp
	eors	r6, r6, r4
	eor	r5, r5, fp
	vmov	r1, s0
	eor	r5, r5, lr
	eor	r1, r1, r9
	eors	r1, r1, r4
	eors	r6, r6, r2
	str	r6, [ip, #4]
	vmov	r4, s15
	vmov	r3, s11
	eors	r4, r4, r7
	str	r9, [ip, #132]
	eors	r3, r3, r7
	str	r5, [ip, #60]
	str	r3, [ip, #16]
	vmov	r3, s12
	eors	r3, r3, r7
	eors	r3, r3, r0
	eors	r3, r3, r2
	vmov	r2, s1
	eors	r1, r1, r2
	str	r3, [ip, #8]
	vmov	r3, s10
	eor	r2, r2, lr
	str	r1, [ip, #44]
	eors	r3, r3, r2
	str	r3, [ip, #32]
	vmov	r3, s4
	eors	r3, r3, r2
	vmov	r2, s2
	vmov	r1, s7
	eor	r2, r2, r8
	eor	r2, r2, r10
	eors	r4, r4, r1
	str	r2, [ip, #52]
	ldr	r2, [ip, #48]
	str	r4, [ip, #0]
	str	r3, [ip, #24]
	eor	r2, r2, r8
	eors	r2, r2, r0
	eors	r2, r2, r1
	str	r2, [ip, #48]
	add	ip, ip, #64
	ldr	r0, [ip, #132]
	ldr	r1, [ip, #136]
	ldr	r2, [ip, #140]
	ldr	r3, [ip, #144]
	ldr	r4, [ip, #148]
	ldr	r5, [ip, #152]
	ldr	r6, [ip, #156]
	ldr	r7, [ip, #160]
	vmov	s1, r4
	ldr	r9, [ip, #168]
	ldr	r10, [ip, #172]
	vmov	s0, r9
	vmov	s3, r3
	vmov	s2, r7
	ldr	r7, [ip, #44]
	ldr	r9, [ip, #48]
	ldr	r3, [ip, #52]
	eor	r7, r10, r7
	ldr	lr, [ip, #180]
	ldr	r8, [ip, #184]
	eor	lr, r3, lr
	vmov	s5, r0
	vmov	s4, r6
	ldr	r6, [ip, #56]
	ldr	r0, [ip, #60]
	vmov	s7, r2
	vmov	s6, r0
	ldr	r0, [ip, #24]
	ldr	r2, [ip, #8]
	ldr	fp, [ip, #12]
	eor	r6, r6, r8
	eors	r2, r2, r1
	eors	r5, r5, r0
	vmov	s8, r1
	eors	r0, r0, r2
	ldr	r4, [ip, #36]
	vmov	s9, r0
	eor	r0, r4, r5
	ldr	r4, [ip, #176]
	str	r7, [ip, #172]
	eor	r4, r4, r9
	eor	r8, r8, r4
	str	lr, [ip, #180]
	eors	r3, r3, r7
	str	r2, [ip, #136]
	str	r6, [ip, #184]
	ldr	r1, [ip, #0]
	str	r5, [ip, #152]
	eor	r8, r8, r7
	vmov	s10, r7
	vmov	r7, s7
	eor	fp, fp, r7
	eor	r3, r3, fp
	str	fp, [ip, #140]
	str	r4, [ip, #176]
	vmov	s11, r4
	vmov	r4, s5
	vmov	s12, r3
	eor	r3, r4, fp
	vmov	s13, fp
	ldr	fp, [ip, #128]
	vmov	r4, s4
	eor	fp, r1, fp
	ldr	r1, [ip, #28]
	str	fp, [ip, #128]
	eors	r1, r1, r4
	eors	r4, r4, r5
	vmov	s4, r4
	vmov	s14, r1
	eor	r10, r10, r1
	str	r1, [ip, #156]
	vmov	r4, s3
	ldr	r1, [ip, #16]
	eor	r5, fp, r5
	eors	r1, r1, r4
	eors	r4, r4, r5
	eor	r5, lr, r5
	vmov	s3, r4
	eors	r3, r3, r5
	vmov	s15, r3
	eors	r0, r0, r1
	str	r1, [ip, #144]
	ldr	r4, [ip, #32]
	vmov	r3, s2
	eors	r4, r4, r3
	eor	r10, r10, r4
	eors	r7, r7, r4
	eors	r3, r3, r5
	vmov	s2, r3
	vmov	r3, s1
	eor	r7, r7, fp
	eor	r9, r9, r4
	eor	r9, r9, r6
	eor	fp, r3, fp
	eor	fp, fp, lr
	vmov	s7, r9
	vmov	lr, s0
	vmov	s0, r7
	ldr	r9, [ip, #40]
	ldr	r7, [ip, #20]
	eor	r9, lr, r9
	eors	r3, r3, r7
	vmov	r7, s12
	eor	r8, r8, r5
	eors	r2, r2, r4
	str	r4, [ip, #160]
	vmov	r4, s14
	eors	r6, r6, r4
	eor	r4, r9, r4
	eor	fp, fp, r4
	str	fp, [ip, #20]
	eor	r10, r10, r1
	vmov	s12, r1
	str	r9, [ip, #168]
	eor	lr, lr, r5
	vmov	s1, r5
	str	r3, [ip, #148]
	eors	r7, r7, r3
	vmov	fp, s6
	ldr	r5, [ip, #188]
	ldr	r1, [ip, #4]
	eor	r5, fp, r5
	vmov	fp, s8
	eor	fp, fp, r5
	vmov	s8, fp
	vmov	fp, s5
	eor	fp, fp, r1
	eor	r10, r10, fp
	vmov	s5, r10
	str	r5, [ip, #188]
	str	fp, [ip, #132]
	ldr	r1, [ip, #36]
	ldr	r10, [ip, #164]
	eor	r1, r1, r10
	eor	r10, r5, r2
	eor	r8, r8, r10
	eor	r0, r0, r10
	str	r8, [ip, #56]
	eor	r10, r9, r10
	eor	r7, r7, r10
	str	r7, [ip, #52]
	vmov	r7, s11
	eor	r9, r9, r7
	eors	r7, r7, r3
	eors	r7, r7, r1
	eor	lr, lr, r7
	str	r1, [ip, #164]
	eors	r5, r5, r1
	eor	fp, r9, fp
	eors	r3, r3, r6
	vmov	r8, s9
	eor	r8, r8, r3
	eor	r9, r9, r3
	vmov	r3, s15
	eors	r3, r3, r5
	eors	r3, r3, r4
	str	r3, [ip, #4]
	vmov	r3, s5
	eors	r3, r3, r7
	str	r3, [ip, #44]
	vmov	r3, s10
	eors	r1, r1, r3
	vmov	r4, s12
	str	lr, [ip, #40]
	vmov	r7, s4
	eors	r4, r4, r1
	eors	r7, r7, r4
	eor	r7, r7, r10
	str	r7, [ip, #28]
	vmov	r7, s8
	eor	r3, r3, fp
	eors	r7, r7, r4
	vmov	r10, s1
	eor	r7, r7, r10
	vmov	r10, s3
	eor	r10, r10, r3
	str	r10, [ip, #16]
	vmov	r10, s13
	eor	r4, r10, r4
	eor	r10, r10, fp
	eor	r7, r7, fp
	str	r7, [ip, #8]
	vmov	r7, s0
	eor	r7, r7, r9
	eors	r7, r7, r5
	vmov	r5, s6
	eors	r5, r5, r1
	vmov	r1, s7
	eors	r1, r1, r4
	str	r1, [ip, #48]
	vmov	r1, s2
	eors	r1, r1, r4
	eor	r0, r0, r10
	eor	r8, r8, r4
	str	r0, [ip, #36]
	eor	r1, r1, r9
	ldr	r0, [ip, #0]
	eors	r5, r5, r6
	eors	r0, r0, r6
	eor	r5, r5, r10
	eors	r0, r0, r2
	eors	r0, r0, r3
	str	r7, [ip, #12]
	str	r8, [ip, #24]
	str	r1, [ip, #32]
	str	r5, [ip, #60]
	str	r0, [ip, #0]
	add	ip, ip, #192
	ldr	r1, [ip, #28]
	ldr	r2, [ip, #32]
	ldr	r3, [ip, #36]
	ldr	r4, [ip, #40]
	ldr	r5, [ip, #44]
	ldr	r6, [ip, #48]
	ldr	r7, [ip, #52]
	ldr	r8, [ip, #56]
	ldr	r9, [ip, #60]
	vmov	s2, r1
	ldr	r1, [ip, #168]
	ldr	r10, [ip, #172]
	eors	r1, r1, r4
	eor	r10, r10, r5
	vmov	s1, r6
	vmov	s0, r7
	ldr	r6, [ip, #164]
	vmov	s3, r2
	eors	r6, r6, r3
	ldr	r2, [ip, #184]
	ldr	r7, [ip, #188]
	eor	r2, r2, r8
	eor	r7, r7, r9
	ldr	r4, [ip, #16]
	str	r7, [ip, #188]
	vmov	s4, r4
	ldr	r8, [ip, #4]
	ldr	r9, [ip, #8]
	ldr	r3, [ip, #136]
	vmov	s5, r8
	eor	r3, r3, r9
	ldr	r0, [ip, #24]
	ldr	fp, [ip, #152]
	ldr	lr, [ip, #148]
	eor	fp, fp, r0
	ldr	r4, [ip, #20]
	str	r1, [ip, #168]
	eor	lr, lr, r4
	eor	r5, lr, fp
	vmov	s6, r5
	str	lr, [ip, #148]
	str	fp, [ip, #152]
	str	r6, [ip, #164]
	str	r2, [ip, #184]
	str	r10, [ip, #172]
	vmov	s8, r10
	eors	r7, r7, r6
	ldr	r4, [ip, #12]
	ldr	r9, [ip, #140]
	vmov	r0, s3
	eor	r9, r9, r4
	ldr	r8, [ip, #160]
	vmov	r5, s2
	eor	r8, r8, r0
	ldr	r0, [ip, #156]
	eor	r2, r9, r2
	eors	r0, r0, r5
	ldr	r5, [ip, #0]
	str	r0, [ip, #156]
	vmov	s7, r5
	str	r8, [ip, #160]
	eor	lr, lr, r8
	ldr	r5, [ip, #176]
	vmov	r10, s1
	eor	r5, r5, r10
	eors	r0, r0, r1
	vmov	s9, r5
	str	r5, [ip, #176]
	ldr	r10, [ip, #180]
	vmov	r5, s0
	eor	r10, r10, r5
	eor	r5, r1, r10
	vmov	s10, r1
	eor	r1, r3, fp
	vmov	s11, r1
	str	r10, [ip, #180]
	str	r3, [ip, #136]
	eors	r5, r5, r3
	eor	r1, r10, r7
	eor	fp, r10, fp
	eor	r10, r6, r10
	eor	r10, r10, r9
	eor	r10, r10, r0
	eor	r4, r8, r2
	vmov	s14, r8
	eors	r1, r1, r4
	vmov	s13, r1
	str	r9, [ip, #140]
	vmov	s12, r9
	eor	r9, r2, lr
	vmov	r1, s8
	vmov	r8, s9
	vmov	s15, r10
	eor	r10, r1, r8
	eors	r2, r2, r6
	eor	r5, r5, r10
	eor	r6, r6, r10
	eor	r5, r5, r9
	eor	r8, r8, r9
	vmov	r9, s0
	eor	r5, r5, r9
	str	r5, [ip, #52]
	eor	r5, r1, r3
	eors	r2, r2, r5
	vmov	r9, s6
	eor	r2, r2, r9
	ldr	r9, [ip, #24]
	eors	r3, r3, r0
	eor	r2, r2, r9
	str	r2, [ip, #24]
	eor	r2, r10, r3
	eors	r2, r2, r4
	vmov	r4, s7
	eors	r2, r2, r4
	str	r2, [ip, #0]
	ldr	r2, [ip, #128]
	vmov	s0, r0
	eors	r2, r2, r4
	eors	r3, r3, r7
	eor	r6, r6, lr
	str	r2, [ip, #128]
	vmov	r9, s5
	eor	r4, fp, r3
	eor	r4, r4, r9
	str	r4, [ip, #4]
	ldr	r4, [ip, #132]
	ldr	r0, [ip, #60]
	eor	r4, r4, r9
	str	r4, [ip, #132]
	eor	r10, r4, r10
	vmov	r9, s15
	eor	r9, r9, r10
	eor	r9, r9, r0
	eors	r4, r4, r2
	eors	r4, r4, r3
	str	r9, [ip, #60]
	ldr	r0, [ip, #12]
	eor	r4, r4, r8
	eors	r4, r4, r0
	eor	r3, lr, r3
	str	r4, [ip, #12]
	vmov	r0, s10
	eor	r4, r0, fp
	eor	fp, r2, fp
	eor	r6, r6, fp
	ldr	r9, [ip, #40]
	eor	r6, r6, r9
	str	r6, [ip, #40]
	vmov	r6, s14
	eor	r6, r6, fp
	eors	r6, r6, r5
	ldr	r5, [ip, #56]
	vmov	r9, s13
	eors	r6, r6, r5
	str	r6, [ip, #56]
	ldr	r5, [ip, #144]
	vmov	r6, s4
	eors	r5, r5, r6
	eors	r1, r1, r5
	eor	r10, r5, r10
	str	r5, [ip, #144]
	eor	r5, r5, fp
	eor	r9, r9, r1
	eors	r3, r3, r1
	vmov	r1, s1
	eor	r9, r9, r1
	str	r9, [ip, #48]
	eors	r0, r0, r5
	eor	r7, r7, r10
	vmov	r1, s12
	eors	r1, r1, r7
	vmov	r7, s11
	eors	r4, r4, r1
	eors	r7, r7, r1
	vmov	r1, s0
	eor	r10, r1, r10
	eors	r1, r1, r5
	vmov	r5, s3
	eor	r1, r1, r8
	eors	r1, r1, r5
	str	r1, [ip, #32]
	ldr	r1, [ip, #8]
	eor	r2, r2, r10
	eors	r4, r4, r1
	vmov	r1, s6
	eors	r2, r2, r1
	ldr	r1, [ip, #20]
	eors	r2, r2, r6
	eors	r0, r0, r1
	str	r0, [ip, #20]
	ldr	r0, [ip, #36]
	eor	lr, lr, r10
	eors	r7, r7, r0
	ldr	r0, [ip, #44]
	str	r4, [ip, #8]
	eor	lr, lr, r0
	vmov	r0, s2
	eors	r3, r3, r0
	str	lr, [ip, #44]
	str	r7, [ip, #36]
	str	r3, [ip, #28]
	str	r2, [ip, #16]
	add	ip, ip, #64
	ldr	r2, [ip, #156]
	ldr	r3, [ip, #160]
	ldr	r4, [ip, #164]
	vmov	s0, r2
	ldr	r6, [ip, #172]
	ldr	fp, [ip, #56]
	ldr	lr, [ip, #60]
	ldr	r2, [ip, #8]
	ldr	r10, [ip, #188]
	vmov	s2, r6
	eor	r10, lr, r10
	vmov	s1, r2
	vmov	s3, fp
	ldr	r9, [ip, #32]
	ldr	fp, [ip, #36]
	ldr	r6, [ip, #40]
	eor	r9, r3, r9
	eor	fp, r4, fp
	vmov	s4, r6
	ldr	r0, [ip, #148]
	ldr	r1, [ip, #152]
	ldr	r2, [ip, #24]
	ldr	r5, [ip, #20]
	eors	r2, r2, r1
	eors	r0, r0, r5
	eor	r1, r1, fp
	eors	r1, r1, r0
	vmov	s5, r1
	ldr	r8, [ip, #180]
	ldr	r7, [ip, #52]
	ldr	r6, [ip, #48]
	eor	r7, r7, r8
	str	r2, [ip, #152]
	str	r9, [ip, #160]
	eors	r3, r3, r0
	str	r7, [ip, #180]
	str	r0, [ip, #148]
	str	fp, [ip, #164]
	vmov	s10, fp
	eor	r5, r0, r9
	ldr	r1, [ip, #144]
	vmov	s7, r9
	vmov	s6, r10
	str	r10, [ip, #188]
	eor	r10, r6, r9
	ldr	r9, [ip, #176]
	ldr	lr, [ip, #140]
	eor	r9, r9, r6
	ldr	r6, [ip, #16]
	eor	r4, r4, r9
	eors	r6, r6, r1
	eors	r4, r4, r2
	eors	r4, r4, r6
	vmov	s8, r4
	eor	r4, r7, r2
	vmov	s9, r4
	str	r9, [ip, #176]
	str	r6, [ip, #144]
	vmov	r4, s3
	ldr	fp, [ip, #184]
	eor	fp, r4, fp
	ldr	r4, [ip, #4]
	eor	r10, r10, fp
	vmov	s11, r10
	ldr	r10, [ip, #12]
	vmov	s15, r4
	eor	r10, r10, lr
	eor	lr, lr, fp
	eor	r3, r3, r10
	eor	r3, r3, fp
	vmov	s12, lr
	vmov	s14, r3
	str	fp, [ip, #184]
	vmov	s13, fp
	str	r10, [ip, #140]
	ldr	lr, [ip, #168]
	vmov	fp, s4
	eor	lr, lr, fp
	ldr	r3, [ip, #44]
	vmov	r4, s2
	eors	r3, r3, r4
	eors	r1, r1, r3
	eors	r1, r1, r0
	eors	r1, r1, r2
	eor	r10, r3, r10
	eors	r4, r4, r6
	vmov	r2, s10
	eor	r0, lr, r9
	eor	fp, fp, r9
	eor	r8, r8, r0
	eor	fp, fp, r2
	eor	fp, fp, r5
	vmov	s4, r1
	str	lr, [ip, #168]
	str	r3, [ip, #172]
	eors	r4, r4, r5
	eor	r7, r7, r10
	eor	r8, r8, r5
	vmov	s10, r5
	vmov	r9, s15
	vmov	s2, fp
	ldr	r1, [ip, #132]
	eor	fp, r9, lr
	eor	r1, r1, r9
	vmov	r9, s8
	vmov	s8, r8
	eor	r9, r9, r1
	vmov	r8, s6
	eor	r9, r9, r8
	vmov	s6, r9
	ldr	r9, [ip, #60]
	str	r1, [ip, #132]
	eor	r9, r9, r2
	eor	r8, r2, r8
	eor	r2, r6, r8
	vmov	r5, s11
	eors	r5, r5, r2
	eors	r5, r5, r7
	str	r5, [ip, #48]
	vmov	s15, r2
	ldr	r2, [ip, #20]
	vmov	r5, s0
	eor	r2, r2, lr
	vmov	s11, r8
	eor	r8, r5, lr
	ldr	lr, [ip, #28]
	eor	r8, r8, r3
	eor	r5, r5, lr
	vmov	s0, r2
	vmov	lr, s14
	eor	r8, r8, r6
	str	r5, [ip, #156]
	eor	fp, fp, r5
	eors	r5, r5, r0
	eor	lr, lr, r5
	vmov	r2, s9
	vmov	s14, lr
	vmov	lr, s1
	eor	r0, lr, r0
	eors	r0, r0, r1
	eors	r1, r1, r5
	eor	r9, r9, r1
	eor	r9, r9, r7
	eors	r4, r4, r1
	str	r4, [ip, #44]
	eor	r0, r0, r10
	str	r9, [ip, #60]
	eor	fp, fp, r2
	eors	r0, r0, r2
	vmov	r4, s15
	eors	r0, r0, r4
	str	r0, [ip, #8]
	ldr	r0, [ip, #136]
	vmov	r7, s6
	eor	lr, lr, r0
	vmov	r0, s11
	eor	r0, lr, r0
	eor	fp, fp, r0
	vmov	r4, s10
	eors	r4, r4, r0
	eor	r10, lr, r10
	vmov	r0, s13
	eor	r7, r7, r10
	str	r7, [ip, #36]
	eor	r8, r8, r4
	str	r8, [ip, #28]
	str	lr, [ip, #136]
	str	fp, [ip, #4]
	eor	r0, r0, r10
	vmov	r7, s8
	eors	r7, r7, r0
	str	r7, [ip, #52]
	vmov	r7, s12
	eors	r7, r7, r4
	vmov	r8, s5
	vmov	r4, s3
	eor	r8, r8, r0
	str	r8, [ip, #24]
	eor	r4, r4, lr
	vmov	r8, s7
	ldr	r9, [ip, #0]
	eor	r4, r4, r8
	eor	r8, r9, r8
	eor	r8, r8, r5
	eor	r8, r8, r0
	ldr	r0, [ip, #128]
	str	r8, [ip, #0]
	eor	r9, r9, r0
	eor	r1, r9, r1
	str	r9, [ip, #128]
	eor	r9, r9, r2
	eors	r7, r7, r1
	vmov	r0, s4
	eor	r3, r3, r9
	eors	r0, r0, r1
	str	r0, [ip, #16]
	eors	r4, r4, r3
	vmov	r0, s2
	eors	r0, r0, r3
	str	r0, [ip, #40]
	str	r7, [ip, #12]
	str	r4, [ip, #56]
	eor	r6, r6, r9
	vmov	r0, s14
	eors	r0, r0, r6
	str	r0, [ip, #32]
	vmov	r0, s0
	eors	r0, r0, r6
	str	r0, [ip, #20]
	add	ip, ip, #192
	ldr	r4, [ip, #52]
	ldr	r5, [ip, #56]
	ldr	lr, [ip, #184]
	ldr	fp, [ip, #188]
	eor	lr, r5, lr
	vmov	s1, fp
	vmov	s0, r4
	ldr	r5, [ip, #152]
	ldr	r4, [ip, #156]
	ldr	r6, [ip, #160]
	ldr	r7, [ip, #164]
	ldr	r8, [ip, #168]
	ldr	r0, [ip, #36]
	ldr	r1, [ip, #40]
	ldr	r2, [ip, #44]
	ldr	r3, [ip, #48]
	eors	r7, r7, r0
	eor	r8, r8, r1
	ldr	r10, [ip, #176]
	ldr	r9, [ip, #148]
	eor	r10, r3, r10
	vmov	s2, r5
	ldr	fp, [ip, #144]
	eors	r1, r1, r7
	vmov	s4, r9
	vmov	s5, fp
	ldr	fp, [ip, #28]
	ldr	r9, [ip, #32]
	eor	r1, r1, r10
	eor	r9, r9, r6
	eor	r4, r4, fp
	eor	r6, r6, r10
	vmov	s9, r1
	str	lr, [ip, #184]
	ldr	r5, [ip, #140]
	ldr	r0, [ip, #12]
	str	r8, [ip, #168]
	eors	r5, r5, r0
	eor	r0, r0, lr
	eor	lr, lr, r5
	vmov	s6, r0
	eor	r0, r2, r4
	vmov	s10, r0
	vmov	s3, r7
	str	r7, [ip, #164]
	ldr	r7, [ip, #8]
	vmov	s7, r6
	eor	r6, r7, r8
	vmov	s8, r6
	str	r10, [ip, #176]
	str	r4, [ip, #156]
	str	r5, [ip, #140]
	str	r9, [ip, #160]
	ldr	r6, [ip, #16]
	vmov	r1, s5
	eors	r6, r6, r1
	str	r6, [ip, #144]
	vmov	r3, s2
	vmov	s11, r10
	vmov	r0, s4
	eor	r10, r0, r8
	vmov	s12, r10
	ldr	r10, [ip, #24]
	vmov	s13, r8
	eor	r10, r10, r3
	eors	r3, r3, r4
	vmov	s2, r3
	eor	r4, r8, r4
	ldr	r8, [ip, #36]
	eor	fp, fp, r10
	eor	r8, r8, r10
	str	r10, [ip, #152]
	ldr	r3, [ip, #0]
	eor	r8, r8, r5
	eor	r5, r3, r9
	ldr	r3, [ip, #136]
	vmov	s4, r10
	eors	r7, r7, r3
	ldr	r3, [ip, #172]
	str	r7, [ip, #136]
	eors	r3, r3, r2
	eors	r1, r1, r3
	eor	r1, r1, r10
	vmov	s5, r1
	ldr	r1, [ip, #20]
	str	r3, [ip, #172]
	eors	r1, r1, r0
	ldr	r2, [ip, #132]
	ldr	r10, [ip, #4]
	eor	fp, fp, r6
	eor	r10, r2, r10
	eors	r2, r2, r7
	eors	r7, r7, r3
	eor	r0, r6, lr
	vmov	s14, lr
	vmov	lr, s11
	eor	lr, lr, r10
	eor	r6, r6, lr
	str	r10, [ip, #132]
	eor	lr, lr, r4
	vmov	s11, r4
	vmov	r4, s10
	eor	r10, r9, r1
	eor	r4, r4, r10
	eors	r4, r4, r6
	str	r4, [ip, #44]
	str	r1, [ip, #148]
	vmov	r4, s3
	eor	r8, r8, r6
	eor	fp, fp, r7
	eor	r5, r5, lr
	vmov	s10, lr
	vmov	lr, s9
	eor	lr, lr, r10
	vmov	s9, lr
	vmov	lr, s7
	eors	r1, r1, r4
	eor	lr, lr, r1
	vmov	s7, r6
	vmov	r6, s13
	vmov	s13, r5
	vmov	r5, s6
	eor	lr, lr, r0
	vmov	s6, lr
	eor	r6, r6, r10
	eor	r5, r5, r10
	vmov	lr, s1
	ldr	r10, [ip, #60]
	eor	r10, r10, lr
	eor	lr, lr, r3
	eor	lr, lr, r4
	eor	r4, r4, r10
	str	r10, [ip, #188]
	eor	r10, r9, r10
	eors	r2, r2, r4
	vmov	s1, r2
	ldr	r2, [ip, #48]
	eor	fp, fp, r4
	eor	fp, fp, r6
	eor	r2, r2, r9
	eors	r2, r2, r0
	eors	r3, r3, r4
	eors	r5, r5, r4
	eor	r10, r7, r10
	eors	r2, r2, r3
	vmov	r0, s14
	eor	r8, r8, r10
	str	r2, [ip, #48]
	str	fp, [ip, #28]
	str	r8, [ip, #36]
	eors	r7, r7, r0
	vmov	r2, s2
	eors	r2, r2, r7
	eors	r2, r2, r1
	vmov	r1, s13
	str	r2, [ip, #24]
	ldr	r2, [ip, #0]
	eors	r1, r1, r7
	str	r1, [ip, #0]
	vmov	r1, s0
	eors	r7, r7, r1
	eors	r7, r7, r6
	ldr	r4, [ip, #180]
	str	r7, [ip, #52]
	eors	r1, r1, r4
	eor	lr, lr, r1
	eor	lr, lr, r0
	vmov	r0, s4
	str	r1, [ip, #180]
	eors	r0, r0, r1
	vmov	r1, s8
	eors	r1, r1, r0
	vmov	r4, s7
	eors	r1, r1, r4
	eors	r1, r1, r3
	str	r1, [ip, #8]
	vmov	r1, s10
	eor	lr, lr, r1
	ldr	r3, [ip, #128]
	str	lr, [ip, #60]
	eors	r2, r2, r3
	eors	r1, r1, r2
	str	r2, [ip, #128]
	eors	r2, r2, r0
	vmov	r0, s5
	eors	r0, r0, r1
	eors	r5, r5, r1
	str	r0, [ip, #16]
	vmov	r1, s12
	vmov	r0, s11
	eors	r1, r1, r2
	str	r1, [ip, #20]
	eors	r0, r0, r2
	vmov	r1, s1
	eors	r1, r1, r0
	str	r1, [ip, #4]
	vmov	r1, s6
	eors	r1, r1, r0
	vmov	r0, s9
	eors	r0, r0, r2
	str	r0, [ip, #40]
	ldr	r0, [ip, #56]
	str	r5, [ip, #12]
	eors	r0, r0, r2
	eor	r0, r0, r10
	str	r1, [ip, #32]
	str	r0, [ip, #56]
	add	ip, ip, #64
	ldr	r6, [ip, #144]
	ldr	r7, [ip, #148]
	ldr	r8, [ip, #152]
	ldr	r9, [ip, #156]
	ldr	r10, [ip, #160]
	ldr	lr, [ip, #36]
	ldr	r0, [ip, #40]
	ldr	r1, [ip, #44]
	ldr	r2, [ip, #48]
	ldr	r3, [ip, #52]
	ldr	r4, [ip, #56]
	vmov	s6, lr
	ldr	r5, [ip, #180]
	ldr	fp, [ip, #12]
	vmov	s0, r0
	eors	r5, r5, r3
	vmov	s5, fp
	ldr	fp, [ip, #20]
	ldr	lr, [ip, #24]
	vmov	s1, r10
	str	r5, [ip, #180]
	eor	fp, r7, fp
	eor	lr, lr, r8
	str	lr, [ip, #152]
	ldr	r0, [ip, #172]
	vmov	s2, r2
	eors	r0, r0, r1
	ldr	r10, [ip, #184]
	ldr	r2, [ip, #188]
	ldr	r1, [ip, #16]
	eor	r10, r10, r4
	str	r0, [ip, #172]
	str	fp, [ip, #148]
	vmov	s3, r10
	vmov	s10, r7
	str	r10, [ip, #184]
	eors	r1, r1, r6
	str	r1, [ip, #144]
	vmov	s14, fp
	ldr	r4, [ip, #132]
	ldr	r10, [ip, #136]
	ldr	r7, [ip, #164]
	eor	r3, r3, fp
	eors	r6, r6, r0
	vmov	s11, r3
	eor	r6, r6, lr
	vmov	r3, s2
	vmov	s4, r4
	vmov	s7, r6
	ldr	r4, [ip, #28]
	eor	r6, r2, r5
	eor	r9, r4, r9
	vmov	s9, r9
	eor	r5, lr, r5
	vmov	s8, r5
	ldr	r4, [ip, #176]
	ldr	r5, [ip, #8]
	eor	r8, r8, r9
	eors	r4, r4, r3
	str	r9, [ip, #156]
	eor	r10, r10, r5
	eor	r3, r0, r10
	vmov	r5, s6
	eors	r7, r7, r5
	eors	r0, r0, r7
	str	r7, [ip, #164]
	str	r4, [ip, #176]
	ldr	r9, [ip, #4]
	eors	r6, r6, r0
	eor	r8, r8, r3
	vmov	s13, r8
	str	r10, [ip, #136]
	vmov	s12, r6
	ldr	r8, [ip, #32]
	vmov	r6, s1
	eor	r8, r6, r8
	eors	r6, r6, r1
	str	r8, [ip, #160]
	eor	r3, r8, r3
	vmov	s1, r3
	vmov	r3, s4
	eor	r9, r9, r3
	eors	r3, r3, r7
	eor	r7, r7, fp
	eor	r3, r3, r10
	ldr	r10, [ip, #60]
	str	r9, [ip, #132]
	eor	r10, r10, r2
	eor	r3, r3, r10
	vmov	s4, r3
	eor	r9, r4, r9
	vmov	r2, s5
	str	r10, [ip, #188]
	vmov	fp, s3
	eors	r4, r4, r7
	eor	r3, r2, r8
	eor	r3, r3, fp
	eor	r3, r3, r10
	eors	r3, r3, r7
	vmov	s15, r3
	ldr	r3, [ip, #56]
	eor	r3, r3, r10
	eor	r10, r10, r1
	vmov	s5, r3
	eor	lr, lr, r10
	vmov	r3, s10
	eor	r10, r10, r0
	ldr	r0, [ip, #140]
	eors	r0, r0, r2
	str	r0, [ip, #140]
	eors	r5, r5, r0
	vmov	r2, s13
	eor	fp, fp, r0
	eor	r6, r6, fp
	vmov	r0, s11
	eor	r2, r2, fp
	eor	r5, r5, r9
	eors	r2, r2, r7
	str	r2, [ip, #24]
	eors	r6, r6, r4
	ldr	r2, [ip, #28]
	vmov	s3, r6
	eors	r2, r2, r7
	vmov	r7, s0
	eor	r0, r0, fp
	vmov	r6, s1
	eors	r5, r5, r6
	eor	r5, r5, lr
	vmov	s0, r4
	str	r5, [ip, #36]
	ldr	r5, [ip, #168]
	eors	r5, r5, r7
	eor	r4, r5, r6
	eors	r2, r2, r4
	eors	r0, r0, r4
	eors	r3, r3, r5
	str	r0, [ip, #52]
	ldr	r4, [ip, #8]
	eor	r2, r2, lr
	eors	r4, r4, r5
	str	r5, [ip, #168]
	str	r2, [ip, #28]
	vmov	r0, s9
	eor	r4, r4, r9
	eor	r2, r5, r0
	eor	r7, r7, r8
	vmov	r5, s8
	eors	r4, r4, r5
	eor	r4, r4, r10
	str	r4, [ip, #8]
	ldr	r4, [ip, #44]
	eor	r4, r4, r8
	eors	r4, r4, r0
	vmov	r0, s14
	eors	r4, r4, r0
	vmov	r0, s2
	eor	r0, r0, r8
	eor	r0, r0, fp
	eor	r0, r0, r10
	eors	r4, r4, r1
	str	r0, [ip, #48]
	vmov	r0, s12
	eor	r4, r4, r9
	eor	r9, r9, r2
	eor	fp, fp, r9
	eor	r0, r0, fp
	str	r4, [ip, #44]
	str	r0, [ip, #60]
	ldr	r0, [ip, #0]
	eor	r1, r0, r6
	eor	r1, r1, fp
	str	r1, [ip, #0]
	ldr	r1, [ip, #128]
	eors	r0, r0, r1
	str	r0, [ip, #128]
	eor	r9, r0, r9
	vmov	r1, s0
	eors	r0, r0, r5
	eors	r2, r2, r0
	eors	r3, r3, r0
	str	r3, [ip, #20]
	eors	r7, r7, r0
	eors	r7, r7, r1
	vmov	r1, s15
	eor	r1, r1, r9
	str	r1, [ip, #12]
	vmov	r1, s7
	str	r7, [ip, #40]
	eor	r1, r1, r9
	str	r1, [ip, #16]
	vmov	r1, s5
	eors	r1, r1, r0
	vmov	r0, s4
	eors	r1, r1, r6
	str	r1, [ip, #56]
	eors	r0, r0, r2
	str	r0, [ip, #4]
	vmov	r0, s3
	eors	r0, r0, r2
	str	r0, [ip, #32]
	add	ip, ip, #64
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	ibtfy_gf2t16_s1_asm, .-ibtfy_gf2t16_s1_asm
