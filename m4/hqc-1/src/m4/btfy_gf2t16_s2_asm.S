	.cpu cortex-m4
	.fpu fpv4-sp-d16
	.text
	.align	2
	.global	btfy_gf2t16_s2_full_asm
	.syntax unified
	.type	btfy_gf2t16_s2_full_asm, %function
btfy_gf2t16_s2_full_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16-s28}
	add	r3, r0, #128
	vmov	s0, r3
	mov	ip, r0
	vmov	s8, r0
.L2:
	ldr	r6, [ip, #152]
	ldr	r7, [ip, #156]
	ldr	r8, [ip, #160]
	ldr	r9, [ip, #164]
	ldr	r10, [ip, #168]
	ldr	fp, [ip, #172]
	ldr	lr, [ip, #176]
	ldr	r0, [ip, #180]
	ldr	r5, [ip, #184]
	ldr	r3, [ip, #188]
	vmov	s1, lr
	vmov	s2, r0
	ldr	lr, [ip, #132]
	ldr	r1, [ip, #136]
	ldr	r0, [ip, #140]
	vmov	s4, lr
	eor	lr, r3, r9
	vmov	s3, r0
	ldr	r0, [ip, #144]
	ldr	r2, [ip, #148]
	ldr	r4, [ip, #56]
	eor	r3, r7, r1
	vmov	s5, r3
	eor	r3, r2, r1
	ldr	r2, [ip, #4]
	vmov	s6, r6
	ldr	r1, [ip, #0]
	eor	r4, r0, r4
	vmov	s7, r10
	eor	r6, r5, r10
	eor	r10, r9, fp
	eor	r9, r5, r8
	eor	r1, r3, r1
	eor	r8, lr, r6
	vmov	s9, lr
	vmov	lr, s6
	vmov	s10, r0
	eor	r5, lr, r0
	vmov	r0, s4
	eor	r5, r5, r0
	eor	r2, r2, r7
	ldr	r0, [ip, #48]
	eor	r2, r2, r5
	vmov	s11, r2
	eor	r0, r5, r0
	vmov	s12, r4
	vmov	r2, s2
	eor	r4, r9, r2
	eor	r9, r9, r5
	ldr	r2, [ip, #28]
	eor	r10, r10, r9
	eor	r2, r2, r5
	eor	r1, r1, r4
	eor	r1, r1, r10
	ldr	r5, [ip, #44]
	str	r1, [ip, #0]
	eor	r5, r10, r5
	str	r5, [ip, #44]
	eor	r5, r5, fp
	str	r5, [ip, #172]
	ldr	r5, [ip, #128]
	vmov	s13, r9
	eor	r1, r1, r5
	str	r1, [ip, #128]
	vmov	r1, s3
	eor	r9, r4, r1
	eor	r4, r4, r5
	eor	fp, r9, fp
	eor	r5, lr, r5
	eor	r5, r5, r3
	eor	r8, r8, r5
	vmov	r1, s1
	eor	r6, r9, r6
	eor	r9, r1, r9
	eor	r3, r9, r3
	eor	r2, r2, r3
	str	r2, [ip, #28]
	eor	r2, r2, r7
	eor	r9, r9, r7
	vmov	r1, s12
	eor	r1, r1, r9
	eor	r10, r10, r8
	vmov	s12, r10
	vmov	r10, s5
	eor	r10, r10, r8
	str	r2, [ip, #156]
	ldr	r7, [ip, #52]
	eor	r0, r0, fp
	str	r1, [ip, #56]
	ldr	r8, [ip, #184]
	eor	r6, r6, r10
	eor	r1, r1, r8
	str	r1, [ip, #184]
	vmov	r1, s10
	ldr	r2, [ip, #24]
	eor	r10, r10, r1
	eor	r2, r6, r2
	str	r2, [ip, #24]
	eor	r2, r2, lr
	str	r2, [ip, #152]
	ldr	r2, [ip, #20]
	ldr	r8, [ip, #148]
	eor	r2, r5, r2
	eor	r2, r2, fp
	str	r2, [ip, #20]
	eor	r2, r2, r8
	str	r2, [ip, #148]
	ldr	r2, [ip, #60]
	eor	r7, r7, fp
	eor	r5, r5, r2
	vmov	r8, s7
	vmov	r2, s13
	eor	fp, r2, r8
	vmov	lr, s9
	eor	r2, lr, r2
	eor	lr, lr, r4
	eor	r9, r9, lr
	eor	r2, r2, r3
	ldr	r3, [ip, #36]
	eor	fp, fp, r9
	eor	r3, r3, r4
	eor	r5, r5, r9
	eor	r3, r3, r10
	eor	r6, r6, lr
	eor	r7, r7, fp
	eor	r0, r0, r6
	ldr	r4, [ip, #16]
	eor	r3, r3, r2
	eor	r4, r4, fp
	str	r4, [ip, #16]
	eor	r4, r4, r1
	str	r5, [ip, #60]
	ldr	r9, [ip, #188]
	str	r7, [ip, #52]
	eor	r5, r5, r9
	str	r5, [ip, #188]
	str	r0, [ip, #48]
	vmov	r5, s1
	eor	r0, r0, r5
	str	r0, [ip, #176]
	ldr	r0, [ip, #164]
	str	r3, [ip, #36]
	eor	r3, r3, r0
	str	r3, [ip, #164]
	vmov	r0, s12
	ldr	r3, [ip, #8]
	eor	r2, r2, r0
	eor	r0, r0, r3
	vmov	r3, s2
	eor	r7, r7, r3
	vmov	r1, s11
	eor	r1, r1, r2
	ldr	r3, [ip, #32]
	str	r0, [ip, #8]
	eor	r2, r2, r3
	ldr	r3, [ip, #136]
	str	r4, [ip, #144]
	eor	r0, r0, r3
	str	r0, [ip, #136]
	str	r7, [ip, #180]
	str	r2, [ip, #32]
	ldr	r0, [ip, #160]
	str	r1, [ip, #4]
	eor	r2, r2, r0
	vmov	r0, s4
	eor	r1, r1, r0
	ldr	r0, [ip, #12]
	str	r1, [ip, #132]
	eor	r0, r0, r10
	eor	r0, r0, r6
	str	r2, [ip, #160]
	str	r0, [ip, #12]
	vmov	r1, s3
	eor	r0, r0, r1
	str	r0, [ip, #140]
	ldr	r0, [ip, #40]
	eor	r10, r10, r0
	str	r10, [ip, #40]
	eor	r10, r10, r8
	str	r10, [ip, #168]
	add	ip, ip, #64
	vmov	r3, s0
	cmp	r3, ip
	bne	.L2
	vmov	r8, s8
	mov	r9, r8
	vmov	s16, r8
.L3:
	ldr	r1, [r9, #400]
	ldr	r2, [r9, #404]
	ldr	r3, [r9, #408]
	ldr	r4, [r9, #412]
	ldr	r5, [r9, #416]
	ldr	r6, [r9, #420]
	ldr	r7, [r9, #424]
	ldr	r8, [r9, #428]
	ldr	r10, [r9, #432]
	ldr	fp, [r9, #436]
	ldr	ip, [r9, #440]
	ldr	lr, [r9, #444]
	vmov	s1, ip
	vmov	s2, lr
	eor	lr, r3, r8
	vmov	s3, lr
	vmov	s6, fp
	ldr	r0, [r9, #396]
	eor	lr, r1, r8
	vmov	s4, r1
	ldr	r1, [r9, #388]
	ldr	ip, [r9, #392]
	vmov	s5, r1
	eor	fp, r6, r3
	eor	r1, r7, r5
	eor	r1, r1, fp
	vmov	s7, r1
	eor	r1, r10, r4
	vmov	s8, r10
	eor	r10, r4, fp
	eor	r10, r10, lr
	vmov	s9, r10
	eor	r10, r8, r4
	eor	r3, ip, r1
	eor	fp, r2, fp
	vmov	s11, r5
	eor	r8, r5, r0
	vmov	s12, r10
	eor	r4, r7, r6
	vmov	s10, r7
	vmov	r7, s6
	eor	r5, r7, r8
	eor	r10, r2, r8
	eor	r8, r8, r1
	eor	r1, r1, r5
	vmov	s13, r8
	vmov	s14, r2
	eor	r2, r7, fp
	eor	r7, r5, r3
	vmov	s15, r7
	eor	r3, r0, r3
	vmov	r7, s5
	eor	r0, r7, r3
	eor	r0, r0, r4
	eor	r4, lr, r4
	eor	lr, ip, lr
	ldr	r8, [r9, #292]
	eor	r4, r4, r1
	eor	r0, r0, r8
	str	r0, [r9, #292]
	eor	r0, r0, r6
	str	r0, [r9, #420]
	vmov	s17, r4
	vmov	s19, r1
	eor	r10, r10, lr
	eor	r2, r2, lr
	ldr	r8, [r9, #256]
	ldr	r0, [r9, #384]
	eor	r2, r2, r8
	str	r2, [r9, #256]
	eor	r2, r2, r0
	str	r2, [r9, #384]
	vmov	r4, s10
	vmov	r2, s11
	vmov	r8, s12
	eor	lr, r2, r8
	vmov	s18, lr
	eor	lr, r4, r0
	vmov	r4, s2
	eor	r8, r4, lr
	vmov	r1, s8
	eor	lr, r1, lr
	eor	r0, r0, r5
	eor	lr, lr, r5
	vmov	r5, s3
	eor	lr, lr, r5
	ldr	r1, [r9, #288]
	eor	r6, r6, r8
	eor	lr, lr, r1
	str	lr, [r9, #288]
	eor	lr, lr, r2
	str	lr, [r9, #416]
	eor	r1, r8, fp
	vmov	r2, s1
	eor	fp, r2, fp
	eor	r8, r7, r8
	eor	r10, r10, r8
	eor	r3, r3, fp
	ldr	lr, [r9, #316]
	eor	r3, r3, lr
	vmov	lr, s9
	str	r3, [r9, #316]
	eor	r3, r3, r4
	str	r3, [r9, #444]
	eor	lr, lr, r8
	ldr	r3, [r9, #308]
	eor	lr, lr, r3
	ldr	r3, [r9, #264]
	str	lr, [r9, #308]
	eor	r10, r10, r3
	vmov	r3, s6
	eor	lr, lr, r3
	str	r10, [r9, #264]
	vmov	r3, s4
	eor	r10, r10, ip
	str	r10, [r9, #392]
	eor	r8, r2, r3
	eor	ip, ip, r8
	eor	r6, r6, ip
	eor	ip, r0, ip
	eor	r0, r4, r0
	ldr	r10, [r9, #268]
	eor	ip, ip, r5
	eor	r6, r6, r10
	str	lr, [r9, #436]
	str	r6, [r9, #268]
	ldr	r5, [r9, #396]
	eor	r0, r0, fp
	eor	r6, r6, r5
	str	r6, [r9, #396]
	ldr	r5, [r9, #276]
	ldr	r6, [r9, #280]
	eor	ip, ip, r5
	eor	r0, r0, r6
	str	ip, [r9, #276]
	vmov	r5, s14
	eor	ip, ip, r5
	str	r0, [r9, #280]
	ldr	r6, [r9, #408]
	str	ip, [r9, #404]
	eor	r0, r0, r6
	str	r0, [r9, #408]
	eor	r4, r4, r8
	vmov	r0, s19
	eor	r4, r4, r0
	ldr	r0, [r9, #312]
	eor	r4, r4, r0
	eor	r0, r7, r8
	str	r4, [r9, #312]
	eor	r4, r4, r2
	str	r4, [r9, #440]
	eor	r8, r8, r1
	vmov	r2, s12
	eor	r8, r8, r2
	ldr	r2, [r9, #296]
	vmov	r4, s18
	eor	r8, r8, r2
	eor	r5, r5, r0
	str	r8, [r9, #296]
	vmov	r2, s10
	eor	r8, r8, r2
	vmov	r2, s13
	eor	r2, r2, r0
	eor	r2, r2, r1
	vmov	r1, s7
	eor	r1, r1, r0
	vmov	r0, s15
	str	r8, [r9, #424]
	eor	r4, r4, r5
	eor	r0, r0, r5
	ldr	r5, [r9, #284]
	eor	r0, r0, r5
	ldr	r5, [r9, #304]
	str	r0, [r9, #284]
	eor	r4, r4, r5
	ldr	r5, [r9, #272]
	str	r4, [r9, #304]
	eor	r2, r2, r5
	str	r2, [r9, #272]
	vmov	r5, s8
	eor	r4, r4, r5
	eor	r2, r2, r3
	str	r2, [r9, #400]
	ldr	r2, [r9, #412]
	str	r4, [r9, #432]
	eor	r0, r0, r2
	str	r0, [r9, #412]
	ldr	r0, [r9, #300]
	eor	r1, r1, r0
	str	r1, [r9, #300]
	ldr	r0, [r9, #428]
	eor	r1, r1, r0
	str	r1, [r9, #428]
	ldr	r0, [r9, #260]
	vmov	r1, s17
	eor	r1, r1, r0
	str	r1, [r9, #260]
	eor	r1, r1, r7
	str	r1, [r9, #388]
	add	r9, r9, #64
	vmov	r3, s0
	cmp	r3, r9
	bne	.L3
	vmov	r8, s16
	mov	r6, r8
	vmov	s17, r8
.L4:
	ldr	r0, [r6, #644]
	ldr	r1, [r6, #648]
	ldr	r2, [r6, #652]
	ldr	r3, [r6, #656]
	ldr	r4, [r6, #660]
	ldr	r5, [r6, #664]
	ldr	r7, [r6, #668]
	ldr	r8, [r6, #672]
	ldr	r9, [r6, #676]
	ldr	r10, [r6, #680]
	ldr	fp, [r6, #684]
	ldr	ip, [r6, #688]
	ldr	lr, [r6, #692]
	vmov	s1, r2
	vmov	s3, lr
	ldr	r2, [r6, #696]
	eor	lr, r8, r10
	vmov	s2, r2
	ldr	r2, [r6, #700]
	vmov	s4, r10
	eor	r10, r4, r2
	vmov	s5, r2
	vmov	s6, r4
	eor	lr, lr, fp
	eor	r4, r3, r0
	eor	lr, lr, r4
	ldr	r2, [r6, #520]
	eor	lr, lr, r10
	eor	lr, lr, r2
	str	lr, [r6, #520]
	eor	lr, lr, r1
	str	lr, [r6, #648]
	eor	r2, ip, r5
	eor	lr, r8, r7
	vmov	s7, ip
	eor	ip, r1, r2
	eor	r1, r1, fp
	vmov	s8, r2
	eor	r2, r5, r3
	vmov	s9, r3
	vmov	s11, r9
	vmov	r3, s6
	vmov	s10, r2
	eor	r2, r3, r9
	vmov	r9, s1
	vmov	r3, s3
	vmov	s12, r10
	eor	r10, r3, r9
	vmov	s13, r0
	eor	r0, lr, r10
	vmov	s16, lr
	vmov	s14, r10
	eor	r2, r10, r2
	eor	r10, r8, r5
	vmov	s15, r8
	eor	r8, r7, r2
	eor	r8, r8, ip
	ldr	lr, [r6, #572]
	vmov	s18, r1
	eor	r8, r8, lr
	str	r8, [r6, #572]
	vmov	lr, s5
	eor	r8, r8, lr
	str	r8, [r6, #700]
	eor	r8, r4, r1
	vmov	r1, s2
	eor	r4, r1, r4
	eor	lr, lr, r4
	vmov	s5, lr
	eor	r10, r10, r4
	ldr	lr, [r6, #556]
	vmov	s19, r8
	eor	r10, r10, lr
	eor	lr, r5, r8
	str	r10, [r6, #556]
	eor	r10, r10, fp
	str	r10, [r6, #684]
	eor	lr, lr, r2
	ldr	r10, [r6, #512]
	ldr	r2, [r6, #640]
	eor	lr, lr, r10
	eor	r10, r3, r4
	str	lr, [r6, #512]
	eor	lr, lr, r2
	eor	fp, fp, r10
	str	lr, [r6, #640]
	eor	r4, r4, r0
	eor	r4, r4, ip
	ldr	r10, [r6, #540]
	vmov	ip, s18
	eor	r4, r4, r10
	str	r4, [r6, #540]
	eor	r4, r4, r7
	str	r4, [r6, #668]
	vmov	r4, s13
	eor	r10, r4, r9
	vmov	r4, s12
	vmov	lr, s16
	eor	r10, r10, ip
	eor	r9, lr, r4
	vmov	r3, s7
	vmov	r8, s10
	eor	lr, r3, lr
	eor	r8, r8, r9
	eor	r10, r10, lr
	vmov	s10, lr
	ldr	lr, [r6, #548]
	eor	r9, r9, fp
	eor	r10, r10, lr
	ldr	lr, [r6, #560]
	str	r10, [r6, #548]
	eor	r9, r9, lr
	str	r9, [r6, #560]
	eor	r9, r9, r3
	vmov	lr, s11
	eor	r10, r10, lr
	str	r10, [r6, #676]
	str	r9, [r6, #688]
	vmov	r10, s6
	eor	lr, r2, lr
	eor	r2, r10, r2
	eor	r2, r2, r1
	eor	r2, r2, ip
	vmov	r3, s9
	eor	r2, r2, r0
	ldr	r9, [r6, #532]
	eor	r0, r3, r0
	eor	r2, r2, r9
	str	r2, [r6, #532]
	eor	r2, r2, r10
	str	r2, [r6, #660]
	eor	r4, r4, r0
	ldr	r2, [r6, #568]
	eor	r0, r0, r2
	str	r0, [r6, #568]
	eor	r0, r0, r1
	eor	r1, r1, lr
	str	r0, [r6, #696]
	vmov	r0, s4
	eor	r4, r4, r1
	eor	r8, r8, r1
	ldr	r1, [r6, #536]
	eor	lr, r0, lr
	eor	r4, r4, r1
	str	r4, [r6, #536]
	eor	r4, r4, r5
	ldr	r1, [r6, #552]
	str	r4, [r6, #664]
	eor	r8, r8, r1
	str	r8, [r6, #552]
	eor	r8, r8, r0
	vmov	r1, s8
	eor	r1, lr, r1
	eor	r7, r7, r1
	str	r8, [r6, #680]
	eor	r7, r7, fp
	ldr	r0, [r6, #564]
	vmov	r2, s19
	eor	r7, r7, r0
	str	r7, [r6, #564]
	vmov	r0, s3
	eor	r7, r7, r0
	str	r7, [r6, #692]
	eor	r0, r0, lr
	eor	r0, r0, r2
	vmov	r2, s10
	eor	r0, r0, r2
	vmov	r2, s5
	ldr	r5, [r6, #516]
	ldr	r4, [r6, #524]
	eor	r0, r0, r5
	eor	lr, lr, r2
	eor	lr, lr, r4
	vmov	r5, s15
	str	lr, [r6, #524]
	vmov	r4, s1
	eor	lr, lr, r4
	eor	r1, r5, r1
	vmov	r7, s14
	eor	r4, r4, r1
	eor	r7, r7, r1
	str	lr, [r6, #652]
	str	r0, [r6, #516]
	eor	r4, r4, r2
	ldr	r1, [r6, #528]
	eor	r4, r4, r1
	str	r4, [r6, #528]
	eor	r4, r4, r3
	vmov	r1, s13
	eor	r0, r0, r1
	str	r0, [r6, #644]
	ldr	r0, [r6, #544]
	str	r4, [r6, #656]
	eor	r7, r7, r0
	str	r7, [r6, #544]
	eor	r7, r7, r5
	str	r7, [r6, #672]
	adds	r6, r6, #64
	vmov	r3, s0
	cmp	r3, r6
	bne	.L4
	vmov	r8, s17
	mov	ip, r8
	vmov	s25, r8
.L5:
	ldr	r3, [ip, #916]
	ldr	r7, [ip, #920]
	ldr	r1, [ip, #924]
	ldr	r2, [ip, #928]
	ldr	fp, [ip, #932]
	ldr	r9, [ip, #936]
	ldr	r10, [ip, #952]
	ldr	r5, [ip, #956]
	eor	r8, fp, r7
	ldr	r4, [ip, #912]
	vmov	s8, r5
	vmov	s13, r9
	eor	lr, r10, r1
	vmov	s3, fp
	vmov	s2, r10
	ldr	r10, [ip, #944]
	ldr	r0, [ip, #948]
	ldr	fp, [ip, #904]
	vmov	s6, r3
	vmov	s5, r8
	eor	r6, r10, r9
	eor	r6, r6, r2
	vmov	s4, r7
	eor	r6, r6, r7
	vmov	s1, lr
	vmov	s11, fp
	vmov	s7, r10
	eor	r10, r5, r1
	eor	r7, r3, r4
	ldr	lr, [ip, #940]
	ldr	r3, [ip, #908]
	eor	r7, r7, lr
	eor	r5, r0, r3
	vmov	s9, r3
	eor	r3, fp, r5
	eor	r7, r7, r8
	ldr	r8, [ip, #768]
	eor	r7, r7, r3
	eor	r7, r7, r8
	ldr	r8, [ip, #896]
	str	r7, [ip, #768]
	eor	r7, r7, r8
	str	r7, [ip, #896]
	vmov	fp, s7
	ldr	r7, [ip, #800]
	eor	r6, r6, r8
	eor	r6, r6, r5
	eor	r6, r6, r7
	str	r6, [ip, #800]
	eor	r6, r6, r2
	ldr	r7, [ip, #824]
	str	r6, [ip, #928]
	eor	r2, r2, r4
	eor	r10, r10, r2
	eor	r10, r10, r5
	eor	r10, r10, r7
	str	r10, [ip, #824]
	vmov	r7, s2
	vmov	r6, s3
	eor	r5, r6, r5
	eor	r6, r0, r9
	eor	r10, r10, r7
	str	r10, [ip, #952]
	eor	r6, r6, r2
	ldr	r9, [ip, #788]
	eor	r10, lr, r2
	vmov	s10, r6
	eor	r6, lr, r1
	eor	r2, r7, r2
	eor	r0, fp, r6
	vmov	s12, r0
	eor	r0, r8, r2
	eor	r8, r4, r8
	eor	r7, r7, r8
	eor	r8, fp, r3
	vmov	s2, r7
	ldr	r4, [ip, #900]
	eor	r7, r6, r0
	eor	r3, r3, r7
	eor	r3, r3, r9
	str	r3, [ip, #788]
	vmov	r9, s6
	eor	r3, r3, r9
	str	r3, [ip, #916]
	vmov	r3, s8
	eor	r9, r9, r3
	eor	r10, r10, r9
	vmov	s6, r10
	eor	r5, r5, r9
	ldr	r10, [ip, #792]
	eor	r5, r5, r0
	eor	r0, fp, r0
	eor	r5, r5, r10
	vmov	r10, s4
	vmov	s4, r0
	ldr	r0, [ip, #796]
	str	r5, [ip, #792]
	eor	r5, r5, r10
	eor	r10, r10, lr
	str	r5, [ip, #920]
	eor	r10, r10, r2
	eor	r2, r4, r2
	eor	r5, r8, r2
	eor	r5, r5, r0
	str	r5, [ip, #796]
	eor	r5, r5, r1
	vmov	r0, s5
	eor	r1, r6, r0
	str	r5, [ip, #924]
	eor	r0, r9, r0
	eor	r9, r9, r6
	ldr	r5, [ip, #828]
	eor	r9, r9, r2
	ldr	r6, [ip, #820]
	ldr	r2, [ip, #816]
	eor	r7, r0, r7
	eor	r9, r9, r2
	vmov	r2, s1
	eor	r2, r2, r0
	str	r9, [ip, #816]
	eor	r9, r9, fp
	eor	r2, r2, r8
	str	r9, [ip, #944]
	eor	r2, r2, r5
	ldr	r5, [ip, #808]
	str	r2, [ip, #828]
	eor	r7, r7, r5
	eor	r2, r2, r3
	str	r2, [ip, #956]
	vmov	r5, s13
	str	r7, [ip, #808]
	ldr	r2, [ip, #812]
	eor	r7, r7, r5
	eor	r5, r5, r4
	eor	r10, r10, r5
	eor	r1, r1, r5
	eor	r10, r10, r2
	str	r10, [ip, #812]
	eor	r10, r10, lr
	str	r7, [ip, #936]
	str	r10, [ip, #940]
	vmov	r2, s2
	eor	r1, r1, r2
	eor	r1, r1, r6
	ldr	r6, [ip, #948]
	str	r1, [ip, #820]
	eor	r1, r1, r6
	vmov	r6, s4
	str	r1, [ip, #948]
	vmov	r1, s9
	eor	r5, r1, r5
	eor	r3, r3, r5
	eor	r6, r6, r5
	eor	r6, r6, r0
	vmov	r0, s6
	eor	r0, r0, r5
	ldr	r5, [ip, #784]
	eor	r6, r6, r5
	ldr	r5, [ip, #776]
	str	r6, [ip, #784]
	eor	r0, r0, r5
	ldr	r5, [ip, #912]
	str	r0, [ip, #776]
	eor	r6, r6, r5
	vmov	r5, s11
	eor	r0, r0, r5
	str	r0, [ip, #904]
	vmov	r0, s3
	eor	r5, r0, r5
	str	r6, [ip, #912]
	vmov	r6, s12
	eor	r6, r5, r6
	eor	r3, r3, r5
	ldr	r5, [ip, #772]
	eor	r3, r3, r2
	vmov	r2, s10
	eor	r2, r2, r6
	eor	r2, r2, r5
	ldr	r5, [ip, #780]
	str	r2, [ip, #772]
	eor	r2, r2, r4
	eor	r3, r3, r5
	str	r2, [ip, #900]
	str	r3, [ip, #780]
	eor	r4, r4, r1
	eor	r3, r3, r1
	str	r3, [ip, #908]
	ldr	r1, [ip, #804]
	eor	r4, r4, r6
	eor	r4, r4, r1
	str	r4, [ip, #804]
	eor	r4, r4, r0
	str	r4, [ip, #932]
	add	ip, ip, #64
	vmov	r3, s0
	cmp	r3, ip
	bne	.L5
	vmov	r8, s25
	mov	ip, r8
	vmov	s19, r8
.L6:
	ldr	fp, [ip, #1204]
	ldr	r5, [ip, #1208]
	ldr	lr, [ip, #1212]
	ldr	r10, [ip, #1160]
	ldr	r2, [ip, #1164]
	ldr	r3, [ip, #1168]
	ldr	r9, [ip, #1172]
	ldr	r0, [ip, #1176]
	ldr	r7, [ip, #1180]
	ldr	r6, [ip, #1184]
	ldr	r1, [ip, #1188]
	ldr	r4, [ip, #1200]
	vmov	s1, r9
	eor	r8, r9, r10
	eor	r9, lr, r7
	eor	r8, r8, r9
	vmov	s2, r8
	eor	r8, r6, r9
	vmov	s3, r8
	eor	r8, r6, r2
	vmov	s4, r8
	eor	r9, r0, r9
	ldr	r8, [ip, #1152]
	vmov	s5, r9
	ldr	r9, [ip, #1156]
	vmov	s6, r8
	eor	r8, r6, r4
	vmov	s7, r6
	ldr	r6, [ip, #1196]
	vmov	s10, fp
	vmov	s8, r6
	eor	r6, r3, r5
	vmov	s9, r6
	eor	r6, fp, r0
	eor	fp, r9, r5
	vmov	s11, r0
	eor	r0, r9, r4
	vmov	s13, r9
	eor	r0, r0, r10
	eor	r4, r10, fp
	vmov	s12, r10
	ldr	r10, [ip, #1192]
	vmov	s14, r8
	eor	r9, r2, r8
	eor	r8, r1, r2
	eor	r2, r7, r8
	vmov	s15, r2
	eor	r0, r0, r2
	ldr	r2, [ip, #1060]
	vmov	s16, fp
	eor	r0, r0, r2
	str	r0, [ip, #1060]
	eor	r0, r0, r1
	str	r0, [ip, #1188]
	eor	r0, r8, fp
	eor	r8, r8, r6
	vmov	r2, s2
	eor	r6, r6, r9
	eor	r0, lr, r0
	eor	r2, r2, r8
	vmov	s2, r8
	ldr	r8, [ip, #1084]
	eor	r0, r3, r0
	eor	r2, r2, r8
	str	r2, [ip, #1084]
	eor	r2, r2, lr
	str	r2, [ip, #1212]
	eor	r4, r4, r6
	vmov	r2, s6
	ldr	fp, [ip, #1052]
	eor	r9, r7, r9
	eor	r4, r4, fp
	vmov	r8, s9
	str	r4, [ip, #1052]
	eor	r4, r4, r7
	str	r4, [ip, #1180]
	vmov	r4, s7
	eor	r9, r9, r8
	ldr	r7, [ip, #1056]
	eor	r6, r2, r6
	eor	r6, r6, r7
	str	r6, [ip, #1056]
	eor	r6, r6, r4
	eor	lr, lr, r4
	str	r6, [ip, #1184]
	ldr	r4, [ip, #1080]
	vmov	r6, s1
	eor	r9, r9, r4
	eor	r4, r2, r10
	eor	r1, r1, r4
	eor	r4, r6, r4
	str	r9, [ip, #1080]
	eor	r9, r9, r5
	str	r9, [ip, #1208]
	eor	lr, lr, r4
	eor	r5, r5, r2
	eor	r8, r4, r8
	vmov	r7, s5
	vmov	r9, s14
	eor	r4, r9, r4
	eor	r4, r4, r0
	ldr	fp, [ip, #1064]
	eor	r8, r8, r7
	eor	r8, r8, fp
	str	r8, [ip, #1064]
	ldr	fp, [ip, #1040]
	eor	r8, r8, r10
	eor	r4, r4, fp
	str	r4, [ip, #1040]
	str	r8, [ip, #1192]
	eor	r4, r4, r3
	str	r4, [ip, #1168]
	eor	r9, r10, r9
	eor	r0, r10, r0
	ldr	r8, [ip, #1036]
	vmov	r4, s16
	eor	r0, r0, r8
	ldr	r8, [ip, #1164]
	str	r0, [ip, #1036]
	eor	r0, r0, r8
	str	r0, [ip, #1164]
	vmov	r0, s8
	eor	r3, r3, r0
	eor	r4, r3, r4
	eor	r1, r1, r4
	eor	r1, r1, r7
	vmov	r7, s11
	eor	r4, r7, r4
	ldr	r8, [ip, #1068]
	vmov	r10, s2
	eor	r4, r4, r8
	str	r4, [ip, #1068]
	eor	r4, r4, r0
	ldr	r8, [ip, #1076]
	str	r4, [ip, #1196]
	eor	r1, r1, r8
	str	r1, [ip, #1076]
	vmov	r0, s10
	eor	r1, r1, r0
	str	r1, [ip, #1204]
	vmov	r4, s3
	vmov	r1, s13
	eor	r8, r1, r4
	eor	r4, r10, r4
	ldr	fp, [ip, #1048]
	eor	r4, r4, r5
	eor	r4, r4, fp
	str	r4, [ip, #1048]
	eor	r4, r4, r7
	str	r4, [ip, #1176]
	eor	r4, r6, r3
	vmov	r7, s12
	eor	r3, r7, r3
	eor	r0, r0, r3
	eor	lr, lr, r3
	ldr	r3, [ip, #1072]
	eor	r8, r8, r4
	eor	r8, r8, r3
	ldr	r3, [ip, #1032]
	eor	r10, r10, r4
	eor	lr, lr, r3
	str	lr, [ip, #1032]
	vmov	r3, s4
	eor	r3, r3, r0
	eor	r9, r9, r0
	vmov	r0, s15
	eor	r9, r9, r0
	eor	lr, lr, r7
	str	r8, [ip, #1072]
	eor	r3, r3, r5
	ldr	r0, [ip, #1044]
	str	lr, [ip, #1160]
	eor	r3, r3, r0
	str	r3, [ip, #1044]
	ldr	r0, [ip, #1024]
	eor	r3, r3, r6
	eor	r10, r10, r0
	str	r10, [ip, #1024]
	eor	r10, r10, r2
	ldr	r0, [ip, #1200]
	str	r3, [ip, #1172]
	eor	r8, r8, r0
	ldr	r0, [ip, #1028]
	str	r8, [ip, #1200]
	eor	r9, r9, r0
	str	r9, [ip, #1028]
	eor	r9, r9, r1
	str	r10, [ip, #1152]
	str	r9, [ip, #1156]
	add	ip, ip, #64
	vmov	r3, s0
	cmp	r3, ip
	bne	.L6
	vmov	r8, s19
	mov	r9, r8
	vmov	s21, r8
.L7:
	ldr	r1, [r9, #1416]
	ldr	r2, [r9, #1420]
	ldr	r3, [r9, #1424]
	ldr	r4, [r9, #1428]
	ldr	r5, [r9, #1432]
	ldr	r6, [r9, #1436]
	ldr	r7, [r9, #1440]
	ldr	r8, [r9, #1444]
	ldr	r10, [r9, #1448]
	ldr	fp, [r9, #1452]
	ldr	ip, [r9, #1456]
	ldr	lr, [r9, #1460]
	vmov	s2, r8
	vmov	s3, ip
	vmov	s1, r10
	ldr	r10, [r9, #1464]
	ldr	r8, [r9, #1468]
	eor	ip, r4, r1
	eor	ip, ip, r10
	eor	ip, ip, r6
	vmov	s4, ip
	ldr	r0, [r9, #1412]
	vmov	s5, r2
	eor	ip, r7, r2
	eor	r2, r3, r0
	vmov	s6, r3
	ldr	r3, [r9, #1408]
	vmov	s7, r2
	eor	r2, r3, r5
	eor	r2, r2, r6
	vmov	s8, r2
	eor	r2, r4, fp
	eor	r4, r1, r0
	eor	r0, lr, r7
	eor	r0, r0, r8
	eor	r0, r0, r6
	vmov	s9, r3
	eor	r7, r3, ip
	vmov	s10, r5
	eor	r3, r10, r5
	eor	r5, lr, r10
	vmov	s11, lr
	vmov	lr, s3
	vmov	s12, r10
	eor	r10, lr, r6
	eor	ip, ip, r10
	eor	r10, fp, r10
	vmov	s13, r10
	eor	r4, ip, r4
	vmov	s15, ip
	eor	r10, r1, r7
	vmov	s14, r1
	ldr	r1, [r9, #1316]
	vmov	ip, s2
	eor	r1, r4, r1
	str	r1, [r9, #1316]
	eor	r1, r1, ip
	str	r1, [r9, #1444]
	ldr	r1, [r9, #1308]
	eor	r4, r5, r4
	eor	r4, r4, r1
	eor	r1, r2, r10
	str	r4, [r9, #1308]
	eor	r4, r4, r6
	str	r4, [r9, #1436]
	eor	r1, r1, r5
	ldr	r4, [r9, #1300]
	vmov	r5, s1
	eor	r1, r1, r4
	ldr	r4, [r9, #1428]
	str	r1, [r9, #1300]
	eor	r1, r1, r4
	str	r1, [r9, #1428]
	vmov	r1, s7
	eor	r4, r1, r2
	eor	r1, r5, r1
	vmov	r6, s6
	eor	r2, r6, r2
	vmov	s7, r4
	eor	r0, r0, r4
	eor	r3, r3, r1
	ldr	r4, [r9, #1324]
	eor	r2, r5, r2
	eor	r3, r3, r4
	str	r3, [r9, #1324]
	eor	r3, r3, fp
	str	r3, [r9, #1452]
	ldr	r3, [r9, #1328]
	vmov	r4, s8
	eor	r0, r0, r3
	str	r0, [r9, #1328]
	eor	r0, r0, lr
	str	r0, [r9, #1456]
	vmov	r0, s12
	eor	r3, r0, r8
	eor	r4, r4, r3
	eor	lr, lr, r7
	eor	r4, r4, r2
	ldr	fp, [r9, #1320]
	eor	r7, r3, r7
	eor	r4, r4, fp
	str	r4, [r9, #1320]
	eor	r4, r4, r5
	str	r4, [r9, #1448]
	eor	r4, r6, r3
	vmov	r5, s15
	eor	r4, r4, r5
	ldr	r5, [r9, #1336]
	eor	r3, r3, r1
	eor	r4, r4, r5
	str	r4, [r9, #1336]
	eor	r4, r4, r0
	str	r4, [r9, #1464]
	vmov	r4, s11
	eor	r0, ip, r3
	eor	ip, r4, ip
	eor	r1, ip, r1
	vmov	r5, s10
	eor	ip, r5, ip
	eor	r1, r1, r10
	eor	r10, r8, r10
	eor	r10, r10, r2
	ldr	r2, [r9, #1288]
	eor	r7, r7, ip
	eor	r10, r10, r2
	ldr	fp, [r9, #1304]
	str	r10, [r9, #1288]
	eor	r7, r7, fp
	str	r7, [r9, #1304]
	eor	r7, r7, r5
	vmov	fp, s13
	vmov	r2, s14
	eor	r10, r10, r2
	eor	r2, r2, r0
	eor	r0, r0, lr
	str	r7, [r9, #1432]
	eor	r1, r1, fp
	ldr	r5, [r9, #1284]
	str	r10, [r9, #1416]
	eor	r1, r1, r5
	ldr	r5, [r9, #1412]
	str	r1, [r9, #1284]
	eor	r1, r1, r5
	str	r1, [r9, #1412]
	ldr	r1, [r9, #1292]
	eor	lr, ip, lr
	eor	r2, r2, r1
	str	r2, [r9, #1292]
	vmov	r1, s5
	eor	r2, r2, r1
	str	r2, [r9, #1420]
	ldr	r2, [r9, #1296]
	eor	r1, r1, ip
	eor	r0, r0, r2
	ldr	r2, [r9, #1312]
	str	r0, [r9, #1296]
	eor	lr, lr, r2
	eor	r0, r0, r6
	str	r0, [r9, #1424]
	ldr	r2, [r9, #1440]
	str	lr, [r9, #1312]
	eor	lr, lr, r2
	vmov	r2, s9
	eor	ip, r2, ip
	eor	ip, ip, r3
	vmov	r3, s4
	eor	ip, ip, fp
	str	lr, [r9, #1440]
	eor	r3, r3, r1
	vmov	r5, s7
	eor	r1, r1, r5
	ldr	r5, [r9, #1332]
	ldr	r0, [r9, #1340]
	eor	ip, ip, r5
	str	ip, [r9, #1332]
	ldr	r5, [r9, #1280]
	eor	ip, ip, r4
	eor	r1, r1, r5
	str	r1, [r9, #1280]
	eor	r1, r1, r2
	eor	r3, r3, r0
	str	r3, [r9, #1340]
	eor	r3, r3, r8
	str	r1, [r9, #1408]
	str	ip, [r9, #1460]
	str	r3, [r9, #1468]
	add	r9, r9, #64
	vmov	r3, s0
	cmp	r3, r9
	bne	.L7
	vmov	r8, s21
	mov	ip, r8
	vmov	s18, r8
.L8:
	ldr	r7, [ip, #1680]
	ldr	r8, [ip, #1684]
	ldr	r9, [ip, #1688]
	ldr	r10, [ip, #1692]
	ldr	fp, [ip, #1696]
	ldr	lr, [ip, #1700]
	ldr	r2, [ip, #1704]
	ldr	r6, [ip, #1708]
	ldr	r1, [ip, #1712]
	ldr	r0, [ip, #1716]
	ldr	r4, [ip, #1720]
	vmov	s3, r1
	vmov	s2, r2
	vmov	s1, lr
	ldr	lr, [ip, #1724]
	ldr	r2, [ip, #1664]
	ldr	r1, [ip, #1668]
	ldr	r3, [ip, #1672]
	vmov	s5, lr
	vmov	s4, r3
	ldr	r5, [ip, #1592]
	ldr	r3, [ip, #1676]
	eor	lr, r0, r6
	vmov	s6, r0
	eor	r0, r9, lr
	vmov	s7, r0
	eor	r0, r10, r7
	vmov	s8, r10
	eor	r10, r9, r2
	vmov	s9, r2
	eor	r10, r10, r0
	vmov	s11, fp
	eor	r0, fp, r0
	eor	fp, r3, r0
	eor	fp, fp, r5
	str	fp, [ip, #1592]
	eor	fp, fp, r4
	str	fp, [ip, #1720]
	eor	fp, r4, r0
	vmov	s12, fp
	vmov	s10, r9
	eor	r2, r9, r8
	eor	r9, r1, r8
	eor	r5, r1, r6
	vmov	fp, s5
	vmov	s13, r6
	eor	r6, r7, fp
	vmov	s14, r7
	eor	r7, r0, lr
	eor	r0, r8, r0
	eor	lr, r2, lr
	vmov	s15, lr
	ldr	lr, [ip, #1584]
	eor	r0, r0, r5
	eor	r0, r0, lr
	str	r0, [ip, #1584]
	vmov	lr, s3
	eor	r0, r0, lr
	str	r0, [ip, #1712]
	vmov	s16, r8
	vmov	r0, s1
	vmov	fp, s2
	eor	r8, r0, fp
	eor	r10, r10, r8
	ldr	fp, [ip, #1588]
	eor	r10, r10, r5
	eor	r10, r10, fp
	str	r10, [ip, #1588]
	vmov	fp, s6
	eor	r10, r10, fp
	str	r10, [ip, #1716]
	vmov	r10, s8
	eor	fp, r10, r3
	vmov	r10, s4
	eor	fp, r10, fp
	eor	r10, r4, r1
	eor	r4, r4, r8
	eor	r8, lr, r8
	eor	r5, r8, r5
	vmov	s3, r10
	eor	r5, r5, fp
	ldr	r10, [ip, #1572]
	eor	r9, r9, r8
	eor	r5, r5, r10
	eor	r7, r7, r8
	vmov	r8, s11
	str	r5, [ip, #1572]
	eor	r5, r5, r0
	str	r5, [ip, #1700]
	eor	r4, r4, r6
	ldr	r10, [ip, #1548]
	eor	lr, r8, lr
	eor	r4, r4, r10
	ldr	r10, [ip, #1540]
	str	r4, [ip, #1548]
	eor	r7, r7, r10
	str	r7, [ip, #1540]
	eor	r4, r4, r3
	str	r4, [ip, #1676]
	vmov	r4, s9
	eor	fp, r2, fp
	eor	r7, r7, r1
	str	r7, [ip, #1668]
	vmov	r5, s7
	eor	r3, r4, r3
	eor	r5, r3, r5
	eor	r2, r4, r2
	ldr	r7, [ip, #1568]
	eor	r1, lr, r5
	eor	r1, r1, r7
	str	r1, [ip, #1568]
	eor	r1, r1, r8
	str	r1, [ip, #1696]
	vmov	r1, s16
	vmov	r7, s2
	eor	r8, r8, r1
	eor	r8, r8, r7
	vmov	r10, s13
	eor	r8, r8, r10
	eor	r8, r8, r6
	ldr	r6, [ip, #1544]
	eor	r8, r8, r6
	str	r8, [ip, #1544]
	vmov	r6, s4
	eor	r8, r8, r6
	str	r8, [ip, #1672]
	vmov	r8, s12
	eor	r6, r6, r8
	eor	r6, r6, r5
	vmov	r5, s5
	eor	r8, r5, r8
	eor	r3, r3, r8
	eor	r2, r2, r8
	ldr	r8, [ip, #1576]
	eor	r9, r9, r3
	eor	r2, r2, r8
	ldr	r8, [ip, #1552]
	str	r2, [ip, #1576]
	eor	r2, r2, r7
	str	r2, [ip, #1704]
	eor	r9, r9, r8
	ldr	r7, [ip, #1556]
	str	r9, [ip, #1552]
	vmov	r2, s14
	eor	r9, r9, r2
	eor	r6, r6, r7
	str	r6, [ip, #1556]
	eor	r6, r6, r1
	str	r6, [ip, #1684]
	str	r9, [ip, #1680]
	eor	r2, r2, r0
	vmov	r1, s15
	ldr	r6, [ip, #1536]
	eor	r1, r1, r2
	eor	r1, r1, r6
	str	r1, [ip, #1536]
	eor	r1, r1, r4
	str	r1, [ip, #1664]
	vmov	r1, s6
	eor	r4, r1, r0
	eor	r4, r4, r3
	eor	r1, r1, fp
	ldr	r3, [ip, #1596]
	eor	r0, r0, fp
	eor	r0, r0, r3
	str	r0, [ip, #1596]
	eor	r0, r0, r5
	str	r0, [ip, #1724]
	eor	r1, r1, lr
	vmov	r3, s3
	eor	r1, r1, r3
	ldr	r0, [ip, #1564]
	eor	r1, r1, r0
	ldr	r0, [ip, #1560]
	str	r1, [ip, #1564]
	eor	r4, r4, r0
	vmov	r0, s8
	eor	r1, r1, r0
	vmov	r0, s10
	str	r4, [ip, #1560]
	str	r1, [ip, #1692]
	eor	r3, r0, r3
	eor	r4, r4, r0
	ldr	r1, [ip, #1580]
	eor	r3, r3, r2
	eor	r3, r3, r1
	str	r3, [ip, #1580]
	eor	r3, r3, r10
	str	r3, [ip, #1708]
	str	r4, [ip, #1688]
	add	ip, ip, #64
	vmov	r3, s0
	cmp	r3, ip
	bne	.L8
	vmov	r8, s18
	mov	lr, r8
.L9:
	ldr	r6, [lr, #1928]
	ldr	r7, [lr, #1932]
	ldr	r8, [lr, #1936]
	ldr	r9, [lr, #1940]
	ldr	r10, [lr, #1944]
	ldr	fp, [lr, #1948]
	ldr	ip, [lr, #1952]
	vmov	s4, r6
	ldr	r0, [lr, #1964]
	ldr	r1, [lr, #1968]
	ldr	r2, [lr, #1972]
	ldr	r3, [lr, #1976]
	ldr	r4, [lr, #1980]
	ldr	r6, [lr, #1920]
	ldr	r5, [lr, #1924]
	vmov	s7, r1
	vmov	s9, r10
	vmov	s8, r3
	vmov	s2, r5
	ldr	r5, [lr, #1960]
	vmov	s1, r2
	ldr	r2, [lr, #1956]
	vmov	s10, r0
	vmov	s6, r6
	vmov	s3, r5
	eor	r5, ip, r8
	eor	r5, r5, r6
	eor	r6, r8, r4
	vmov	s5, r5
	eor	r5, r1, r2
	vmov	s14, r9
	eor	r1, r3, r4
	eor	r3, r2, r10
	eor	r10, ip, r0
	eor	r0, r9, fp
	ldr	r9, [lr, #1852]
	vmov	s13, r0
	vmov	s11, r10
	eor	r10, r1, r0
	vmov	s12, r10
	eor	r3, r3, r10
	vmov	r10, s4
	eor	r0, r10, r7
	eor	r3, r3, r0
	eor	r3, r3, r9
	str	r3, [lr, #1852]
	eor	r3, r3, r4
	str	r3, [lr, #1980]
	eor	r3, r2, r8
	vmov	r4, s3
	eor	r9, r4, r3
	eor	r9, r9, r1
	eor	r9, r9, r0
	ldr	r0, [lr, #1804]
	eor	r9, r9, r0
	str	r9, [lr, #1804]
	eor	r9, r9, r7
	eor	r7, ip, r7
	eor	r1, r7, r1
	eor	r5, r5, r7
	eor	r6, r7, r6
	eor	r7, r10, r7
	eor	r0, fp, r6
	vmov	s16, r1
	str	r9, [lr, #1932]
	ldr	r9, [lr, #1848]
	vmov	r10, s13
	vmov	s15, r5
	vmov	s17, r6
	eor	r6, r8, r10
	eor	r0, r0, r9
	ldr	r10, [lr, #1840]
	vmov	r9, s8
	vmov	ip, s2
	str	r0, [lr, #1848]
	eor	r0, r0, r9
	str	r0, [lr, #1976]
	vmov	r0, s1
	eor	r5, r0, ip
	vmov	r0, s14
	eor	r6, r6, r5
	eor	r1, r0, r5
	vmov	r5, s11
	eor	r6, r6, r5
	eor	r6, r6, r10
	str	r6, [lr, #1840]
	vmov	r10, s7
	eor	r6, r6, r10
	str	r6, [lr, #1968]
	eor	r6, r4, ip
	eor	ip, r9, r7
	eor	r9, r9, r6
	eor	r5, r10, ip
	eor	r10, r10, fp
	eor	r6, r6, r10
	vmov	r10, s10
	vmov	s8, ip
	ldr	ip, [lr, #1820]
	eor	r5, r5, r1
	eor	r5, r5, ip
	str	r5, [lr, #1820]
	eor	r5, r5, fp
	vmov	ip, s12
	ldr	fp, [lr, #1808]
	str	r5, [lr, #1948]
	eor	r5, r3, r6
	eor	r6, r10, r6
	eor	r6, r6, r7
	ldr	r7, [lr, #1828]
	eor	r6, r6, r7
	vmov	r7, s16
	str	r6, [lr, #1828]
	eor	r6, r6, r2
	str	r6, [lr, #1956]
	eor	r2, r4, r0
	eor	r2, r2, r10
	vmov	r6, s17
	eor	r2, r2, r6
	ldr	r6, [lr, #1800]
	eor	r2, r2, r6
	str	r2, [lr, #1800]
	vmov	r6, s4
	eor	r2, r2, r6
	str	r2, [lr, #1928]
	vmov	r2, s6
	eor	r6, r2, r5
	eor	r6, r6, r7
	eor	r6, r6, fp
	str	r6, [lr, #1808]
	eor	r6, r6, r8
	str	r6, [lr, #1936]
	vmov	r6, s1
	eor	r8, r6, r2
	eor	fp, r3, r8
	eor	fp, fp, r7
	ldr	r7, [lr, #1816]
	eor	fp, fp, r7
	str	fp, [lr, #1816]
	vmov	r7, s9
	eor	fp, fp, r7
	eor	r7, r7, r10
	eor	r3, r3, r7
	str	fp, [lr, #1944]
	eor	r9, r9, r3
	vmov	fp, s5
	eor	r1, r1, r3
	ldr	r3, [lr, #1792]
	eor	fp, fp, r7
	eor	fp, fp, ip
	eor	r1, r1, r3
	str	r1, [lr, #1792]
	eor	r1, r1, r2
	str	r1, [lr, #1920]
	vmov	r2, s13
	eor	r7, r7, r8
	ldr	ip, [lr, #1832]
	ldr	r1, [lr, #1836]
	eor	fp, fp, ip
	str	fp, [lr, #1832]
	vmov	r3, s8
	eor	r8, r8, r5
	eor	r9, r9, r1
	str	r9, [lr, #1836]
	vmov	r1, s11
	eor	r8, r8, r1
	ldr	r1, [lr, #1796]
	eor	fp, fp, r4
	eor	r2, r2, r7
	str	fp, [lr, #1960]
	eor	r8, r8, r1
	eor	r9, r9, r10
	eor	r5, r5, r7
	eor	r2, r2, r3
	str	r8, [lr, #1796]
	str	r9, [lr, #1964]
	vmov	r3, s2
	eor	r8, r8, r3
	ldr	r1, [lr, #1844]
	ldr	r3, [lr, #1812]
	eor	r5, r5, r1
	eor	r2, r2, r3
	str	r5, [lr, #1844]
	ldr	r3, [lr, #1824]
	eor	r5, r5, r6
	vmov	r1, s15
	str	r2, [lr, #1812]
	eor	r1, r1, r7
	str	r8, [lr, #1924]
	eor	r2, r2, r0
	eor	r1, r1, r3
	str	r1, [lr, #1824]
	ldr	r3, [lr, #1952]
	str	r2, [lr, #1940]
	eor	r1, r1, r3
	str	r5, [lr, #1972]
	str	r1, [lr, #1952]
	add	lr, lr, #64
	vmov	r3, s0
	cmp	r3, lr
	bne	.L9
	vmov	r8, s18
	add	r9, r8, #2048
	add	r3, r8, #2176
	vmov	s24, r3
	vmov	s25, r8
.L10:
	ldr	r1, [r9, #136]
	ldr	r2, [r9, #140]
	ldr	r3, [r9, #144]
	ldr	r4, [r9, #148]
	ldr	r5, [r9, #152]
	ldr	r6, [r9, #156]
	ldr	r7, [r9, #160]
	ldr	r8, [r9, #164]
	ldr	r10, [r9, #168]
	ldr	fp, [r9, #172]
	ldr	ip, [r9, #176]
	ldr	lr, [r9, #180]
	vmov	s0, r8
	vmov	s4, r1
	vmov	s2, r4
	vmov	s1, r2
	ldr	r2, [r9, #188]
	eor	r1, r3, r6
	ldr	r0, [r9, #132]
	ldr	r8, [r9, #184]
	eor	r4, lr, r3
	vmov	s3, lr
	eor	r3, r8, r0
	eor	r3, r3, r6
	vmov	s5, r3
	vmov	s6, r6
	ldr	lr, [r9, #8]
	eor	r6, r7, r2
	eor	r3, ip, r0
	vmov	s7, r7
	vmov	s8, r2
	eor	r7, r2, r3
	eor	r2, r5, r3
	eor	r4, r2, r4
	vmov	s9, r2
	eor	r2, r10, fp
	eor	r2, r2, r0
	eor	r2, r2, r1
	eor	r2, r2, r6
	eor	r2, r2, lr
	str	r2, [r9, #8]
	vmov	lr, s4
	eor	r2, r2, lr
	str	r2, [r9, #136]
	eor	r6, r4, r6
	ldr	r2, [r9, #44]
	vmov	s10, r4
	eor	r6, r6, r2
	str	r6, [r9, #44]
	eor	r6, r6, fp
	eor	r4, r8, fp
	eor	fp, fp, lr
	eor	lr, r10, r3
	vmov	s11, lr
	vmov	r2, s3
	str	r6, [r9, #172]
	eor	r6, r2, r0
	eor	lr, r2, r1
	vmov	s12, r1
	vmov	r1, s2
	vmov	s13, r6
	eor	r6, r1, lr
	eor	r7, r7, r6
	eor	r7, r7, r4
	vmov	s14, r4
	ldr	r4, [r9, #48]
	vmov	s17, lr
	eor	r7, r7, r4
	str	r7, [r9, #48]
	eor	r7, r7, ip
	eor	ip, ip, r2
	vmov	r4, s6
	str	r7, [r9, #176]
	eor	r7, r4, fp
	vmov	r4, s7
	vmov	s15, ip
	eor	ip, r8, r4
	vmov	r4, s1
	eor	r2, r4, r7
	vmov	s16, r2
	eor	r2, r10, lr
	eor	lr, r4, ip
	vmov	s18, ip
	eor	r7, lr, r7
	eor	r2, r2, lr
	ldr	ip, [r9, #56]
	eor	r2, r2, ip
	str	r2, [r9, #56]
	eor	r2, r2, r8
	str	r2, [r9, #184]
	eor	r2, r3, r7
	ldr	r8, [r9, #36]
	ldr	ip, [r9, #0]
	eor	r2, r2, r8
	str	r2, [r9, #36]
	vmov	r8, s0
	eor	r2, r2, r8
	str	r2, [r9, #164]
	eor	r2, r8, r4
	eor	r2, r2, r0
	eor	r2, r2, fp
	eor	r2, r2, r6
	eor	r2, r2, ip
	ldr	ip, [r9, #128]
	str	r2, [r9, #0]
	eor	r2, r2, ip
	vmov	r0, s13
	eor	r0, r0, ip
	eor	r0, r0, r7
	str	r2, [r9, #128]
	eor	r6, ip, r6
	ldr	r2, [r9, #20]
	eor	r8, r8, r5
	eor	r0, r0, r2
	str	r0, [r9, #20]
	eor	r0, r0, r1
	str	r0, [r9, #148]
	vmov	r0, s5
	eor	ip, r10, ip
	vmov	r2, s12
	eor	r2, r2, ip
	vmov	r7, s9
	eor	r2, r2, r7
	vmov	r7, s14
	eor	r2, r2, r7
	ldr	r7, [r9, #52]
	eor	r0, r0, ip
	eor	r2, r2, r7
	vmov	r7, s3
	str	r2, [r9, #52]
	eor	r2, r2, r7
	str	r2, [r9, #180]
	vmov	r2, s8
	eor	r7, r2, r8
	eor	r1, r1, r7
	eor	lr, lr, r7
	vmov	r7, s16
	eor	r0, r0, r1
	eor	r7, r7, r1
	ldr	r1, [r9, #12]
	eor	r0, r0, r1
	str	r0, [r9, #12]
	eor	r0, r0, r4
	vmov	r1, s15
	str	r0, [r9, #140]
	vmov	r0, s11
	eor	r0, r0, lr
	ldr	r4, [r9, #16]
	eor	r7, r7, r1
	eor	r0, r0, r4
	ldr	r4, [r9, #60]
	str	r0, [r9, #16]
	eor	r7, r7, r4
	ldr	r4, [r9, #144]
	str	r7, [r9, #60]
	eor	r0, r0, r4
	str	r0, [r9, #144]
	eor	r7, r7, r2
	vmov	r0, s18
	eor	r2, r0, r8
	vmov	r4, s7
	eor	r8, r4, r8
	eor	r8, r8, r3
	vmov	r3, s17
	eor	r8, r8, r3
	eor	r8, r8, fp
	eor	r8, r8, ip
	ldr	r3, [r9, #4]
	eor	ip, ip, lr
	eor	r8, r8, r3
	eor	ip, ip, r1
	vmov	r1, s4
	eor	r0, r1, r0
	vmov	r3, s10
	eor	r0, r0, r3
	eor	r1, r1, lr
	ldr	r3, [r9, #32]
	str	r7, [r9, #188]
	eor	ip, ip, r3
	str	ip, [r9, #32]
	eor	ip, ip, r4
	str	r8, [r9, #4]
	eor	r2, r2, r6
	ldr	r3, [r9, #24]
	eor	r1, r1, r6
	eor	r1, r1, r3
	str	r1, [r9, #24]
	eor	r1, r1, r5
	str	r1, [r9, #152]
	ldr	r1, [r9, #28]
	str	ip, [r9, #160]
	eor	r0, r0, r1
	ldr	r1, [r9, #40]
	str	r0, [r9, #28]
	eor	r2, r2, r1
	str	r2, [r9, #40]
	eor	r2, r2, r10
	ldr	r1, [r9, #132]
	str	r2, [r9, #168]
	eor	r8, r8, r1
	vmov	r1, s6
	eor	r0, r0, r1
	str	r8, [r9, #132]
	str	r0, [r9, #156]
	add	r9, r9, #64
	vmov	r3, s24
	cmp	r3, r9
	bne	.L10
	vmov	r8, s25
	add	r10, r8, #2304
	add	r3, r8, #2432
	vmov	s25, r3
	vmov	s26, r8
.L11:
	ldr	r0, [r10, #132]
	ldr	r1, [r10, #136]
	ldr	r2, [r10, #140]
	ldr	r3, [r10, #144]
	ldr	r4, [r10, #148]
	ldr	r5, [r10, #152]
	ldr	r6, [r10, #156]
	ldr	r7, [r10, #160]
	ldr	r8, [r10, #164]
	ldr	r9, [r10, #168]
	ldr	fp, [r10, #172]
	ldr	ip, [r10, #176]
	ldr	lr, [r10, #180]
	vmov	s0, r2
	ldr	r2, [r10, #184]
	vmov	s1, r6
	vmov	s2, lr
	eor	lr, r9, r5
	vmov	s3, lr
	ldr	r6, [r10, #188]
	vmov	s4, r9
	eor	lr, r9, r6
	eor	r9, fp, r8
	eor	r9, r9, r1
	vmov	s5, r9
	eor	r9, r3, r6
	vmov	s7, r8
	vmov	s6, r9
	eor	r8, r0, ip
	vmov	s8, r0
	eor	r0, r2, r8
	ldr	r9, [r10, #44]
	eor	r8, r7, r8
	vmov	s9, r7
	eor	r7, r6, r4
	ldr	r6, [r10, #128]
	vmov	s10, r4
	vmov	s11, r6
	eor	r4, fp, r3
	vmov	r6, s2
	eor	r4, r4, r6
	eor	r4, r4, r5
	eor	r4, r4, lr
	eor	r4, r4, r8
	eor	r4, r4, r9
	str	r4, [r10, #44]
	eor	r4, r4, fp
	str	r4, [r10, #172]
	vmov	r4, s1
	eor	r9, r3, r4
	eor	r8, r1, r8
	vmov	s12, lr
	vmov	r3, s7
	eor	lr, r3, r5
	vmov	s13, r5
	eor	r5, r2, r6
	eor	r6, r9, r5
	eor	r9, fp, r9
	eor	fp, fp, ip
	eor	r7, r7, r9
	vmov	s14, r2
	ldr	r2, [r10, #48]
	eor	r7, r7, r0
	eor	r7, r7, r2
	str	r7, [r10, #48]
	eor	r7, r7, ip
	str	r7, [r10, #176]
	eor	r8, r8, r6
	ldr	r2, [r10, #28]
	eor	fp, fp, r5
	eor	r8, r8, r2
	str	r8, [r10, #28]
	eor	r8, r8, r4
	vmov	r2, s0
	str	r8, [r10, #156]
	vmov	r8, s11
	eor	r5, r8, r5
	eor	r4, r2, r4
	vmov	r7, s5
	eor	r7, r7, r4
	eor	r7, r7, r0
	ldr	r8, [r10, #36]
	vmov	s1, lr
	eor	r7, r7, r8
	str	r7, [r10, #36]
	eor	r7, r7, r3
	str	r7, [r10, #164]
	vmov	r7, s10
	eor	r8, r1, r7
	eor	r7, lr, r8
	eor	r4, r7, r4
	eor	r3, r3, r2
	eor	fp, fp, r4
	ldr	lr, [r10, #60]
	eor	r3, r3, r8
	eor	fp, fp, lr
	str	fp, [r10, #60]
	ldr	lr, [r10, #188]
	eor	fp, fp, lr
	str	fp, [r10, #188]
	vmov	fp, s9
	eor	lr, fp, r2
	eor	r8, lr, r8
	vmov	s5, r8
	vmov	r8, s6
	eor	r8, r8, lr
	vmov	r2, s12
	eor	lr, lr, r2
	eor	r8, r8, r5
	eor	r8, r8, r7
	ldr	r7, [r10, #24]
	eor	r6, lr, r6
	eor	r8, r8, r7
	vmov	r7, s13
	str	r8, [r10, #24]
	eor	r8, r8, r7
	eor	r7, ip, r7
	eor	r7, r7, r5
	str	r8, [r10, #152]
	eor	r5, r9, r5
	ldr	r8, [r10, #32]
	eor	r7, r7, lr
	eor	r7, r7, r8
	ldr	r8, [r10, #56]
	str	r7, [r10, #32]
	eor	r6, r6, r8
	eor	r7, r7, fp
	str	r7, [r10, #160]
	str	r6, [r10, #56]
	vmov	r7, s14
	eor	r6, r6, r7
	str	r6, [r10, #184]
	vmov	r6, s2
	eor	r8, r6, r9
	vmov	r6, s8
	eor	r9, r6, r9
	eor	r0, lr, r0
	eor	r9, r9, lr
	ldr	lr, [r10, #0]
	eor	r3, r3, r8
	eor	r3, r3, lr
	ldr	lr, [r10, #8]
	str	r3, [r10, #0]
	eor	r9, r9, lr
	str	r9, [r10, #8]
	eor	r9, r9, r1
	str	r9, [r10, #136]
	vmov	r9, s11
	eor	r3, r3, r9
	eor	r9, r6, r9
	eor	r9, r9, r7
	eor	r9, r9, r2
	str	r3, [r10, #128]
	eor	r9, r9, r4
	ldr	r2, [r10, #12]
	vmov	r3, s4
	eor	r9, r9, r2
	str	r9, [r10, #12]
	vmov	r2, s0
	eor	r9, r9, r2
	eor	r2, fp, r5
	eor	fp, r3, fp
	eor	fp, fp, r1
	str	r9, [r10, #140]
	eor	r5, r6, r5
	vmov	r7, s3
	eor	fp, fp, ip
	vmov	r1, s1
	eor	fp, fp, r1
	eor	fp, fp, r8
	ldr	r4, [r10, #4]
	eor	r7, r7, r5
	eor	fp, fp, r4
	vmov	r4, s5
	str	fp, [r10, #4]
	eor	r4, r4, r5
	ldr	r5, [r10, #20]
	eor	fp, fp, r6
	eor	r4, r4, r5
	ldr	r5, [r10, #52]
	str	r4, [r10, #20]
	eor	r7, r7, r5
	vmov	r5, s10
	eor	r1, r5, r1
	eor	r4, r4, r5
	str	r7, [r10, #52]
	eor	r2, r2, r1
	eor	r0, r0, r1
	vmov	r1, s2
	eor	r7, r7, r1
	ldr	r1, [r10, #40]
	str	fp, [r10, #132]
	eor	r2, r2, r1
	str	r2, [r10, #40]
	eor	r2, r2, r3
	ldr	r1, [r10, #16]
	str	r4, [r10, #148]
	eor	r0, r0, r1
	str	r7, [r10, #180]
	str	r2, [r10, #168]
	ldr	r1, [r10, #144]
	str	r0, [r10, #16]
	eor	r0, r0, r1
	str	r0, [r10, #144]
	add	r10, r10, #64
	vmov	r3, s25
	cmp	r3, r10
	bne	.L11
	vmov	r8, s26
	add	r9, r8, #2560
	add	r3, r8, #2688
	vmov	s18, r3
	vmov	s19, r8
.L12:
	ldr	r1, [r9, #180]
	ldr	r2, [r9, #184]
	ldr	r3, [r9, #188]
	ldr	fp, [r9, #152]
	ldr	r10, [r9, #156]
	ldr	r5, [r9, #160]
	ldr	r6, [r9, #164]
	ldr	ip, [r9, #168]
	ldr	r7, [r9, #172]
	ldr	r0, [r9, #176]
	ldr	r8, [r9, #148]
	vmov	s0, r3
	eor	r3, r2, r1
	vmov	s2, r3
	ldr	lr, [r9, #140]
	ldr	r4, [r9, #144]
	vmov	s1, r1
	vmov	s4, r6
	eor	r6, r10, ip
	vmov	s5, ip
	eor	r3, r10, r8
	vmov	s3, r8
	ldr	r8, [r9, #132]
	ldr	r1, [r9, #136]
	eor	ip, r5, r4
	eor	r10, r8, r2
	eor	ip, ip, r1
	vmov	s6, ip
	eor	ip, r4, r0
	eor	r10, r10, fp
	vmov	s7, fp
	eor	fp, r1, r3
	eor	r10, r10, fp
	vmov	s8, r10
	vmov	s9, r7
	eor	r10, r8, r7
	eor	r7, lr, r2
	eor	r2, lr, fp
	vmov	s10, r2
	vmov	s11, lr
	eor	lr, r5, r6
	eor	lr, r8, lr
	vmov	r2, s4
	eor	fp, r2, fp
	eor	r8, r10, ip
	eor	r8, r8, r3
	vmov	r3, s2
	eor	r8, r8, r3
	eor	r3, r4, r3
	vmov	s2, r3
	ldr	r3, [r9, #48]
	vmov	s13, r6
	eor	r8, r8, r3
	str	r8, [r9, #48]
	eor	r3, r1, r7
	eor	r8, r8, r0
	str	r8, [r9, #176]
	vmov	r8, s0
	vmov	r2, s1
	vmov	s12, lr
	eor	lr, r5, r2
	eor	r7, r8, r7
	vmov	r1, s7
	eor	r5, lr, ip
	vmov	r6, s8
	eor	ip, r1, ip
	vmov	s8, ip
	eor	r8, r1, r10
	eor	r6, r6, r5
	ldr	ip, [r9, #28]
	eor	r6, r6, ip
	ldr	ip, [r9, #156]
	str	r6, [r9, #28]
	eor	r6, r6, ip
	str	r6, [r9, #156]
	eor	r6, r4, r2
	eor	r6, r6, r10
	eor	r6, r6, fp
	ldr	ip, [r9, #0]
	ldr	r2, [r9, #36]
	eor	r6, r6, ip
	ldr	ip, [r9, #128]
	str	r6, [r9, #0]
	eor	r6, r6, ip
	eor	lr, ip, lr
	eor	r8, r8, lr
	eor	lr, r7, lr
	eor	r8, r8, r3
	str	r6, [r9, #128]
	ldr	r6, [r9, #24]
	eor	fp, fp, lr
	eor	fp, fp, r6
	str	fp, [r9, #24]
	ldr	r6, [r9, #20]
	eor	fp, fp, r1
	eor	r8, r8, r6
	str	fp, [r9, #152]
	vmov	r6, s13
	eor	r3, r0, r3
	vmov	fp, s12
	eor	r3, r3, fp
	eor	r3, r3, r2
	vmov	r2, s4
	str	r3, [r9, #36]
	eor	r3, r3, r2
	eor	r1, r2, r1
	str	r3, [r9, #164]
	str	r8, [r9, #20]
	vmov	r2, s3
	eor	r8, r8, r2
	str	r8, [r9, #148]
	eor	r0, r0, r1
	eor	ip, ip, r6
	eor	r2, r2, r1
	eor	r2, ip, r2
	vmov	r3, s2
	eor	r3, r3, r2
	ldr	r8, [r9, #40]
	eor	r2, r7, r2
	eor	r3, r3, r8
	eor	r7, r7, r0
	vmov	r8, s5
	str	r3, [r9, #40]
	eor	r3, r3, r8
	str	r3, [r9, #168]
	ldr	r3, [r9, #12]
	eor	ip, r10, ip
	eor	r2, r2, r3
	str	r2, [r9, #12]
	ldr	r3, [r9, #16]
	eor	r7, r7, fp
	eor	r7, r7, r3
	vmov	r3, s9
	eor	r0, r3, r0
	str	r7, [r9, #16]
	eor	r7, r7, r4
	eor	r8, r8, r0
	vmov	r4, s11
	eor	r2, r2, r4
	str	r2, [r9, #140]
	vmov	r2, s10
	eor	r2, r2, r0
	ldr	r0, [r9, #60]
	eor	r4, r4, r5
	eor	r2, r2, r0
	str	r7, [r9, #144]
	eor	r8, r8, lr
	vmov	r0, s0
	str	r2, [r9, #60]
	eor	r2, r2, r0
	str	r2, [r9, #188]
	ldr	r2, [r9, #32]
	eor	r6, r6, r4
	eor	r8, r8, r2
	str	r8, [r9, #32]
	ldr	r2, [r9, #160]
	eor	r8, r8, r2
	ldr	r2, [r9, #56]
	str	r8, [r9, #160]
	eor	r6, r6, r2
	ldr	r2, [r9, #184]
	str	r6, [r9, #56]
	eor	r6, r6, r2
	eor	r2, r0, r1
	eor	r2, r2, r10
	eor	r2, r2, r5
	eor	r1, r1, ip
	eor	r1, r1, r4
	str	r6, [r9, #184]
	vmov	r5, s6
	eor	r0, r0, ip
	vmov	r4, s8
	eor	r4, r4, r0
	eor	r5, r5, r0
	ldr	r0, [r9, #52]
	eor	r4, r4, r0
	ldr	r0, [r9, #4]
	str	r4, [r9, #52]
	eor	r1, r1, r0
	str	r1, [r9, #4]
	ldr	r0, [r9, #132]
	eor	r1, r1, r0
	ldr	r0, [r9, #44]
	str	r1, [r9, #132]
	eor	r2, r2, r0
	str	r2, [r9, #44]
	vmov	r0, s1
	eor	r4, r4, r0
	eor	r2, r2, r3
	ldr	r0, [r9, #8]
	str	r4, [r9, #180]
	eor	r5, r5, r0
	str	r2, [r9, #172]
	str	r5, [r9, #8]
	ldr	r0, [r9, #136]
	eor	r5, r5, r0
	str	r5, [r9, #136]
	add	r9, r9, #64
	vmov	r3, s18
	cmp	r3, r9
	bne	.L12
	vmov	r8, s19
	add	lr, r8, #2816
	add	r3, r8, #2944
	vmov	s24, r3
	vmov	s25, r8
.L13:
	ldr	r1, [lr, #172]
	ldr	r2, [lr, #176]
	ldr	r3, [lr, #180]
	ldr	r4, [lr, #184]
	ldr	r5, [lr, #188]
	ldr	r7, [lr, #144]
	ldr	r8, [lr, #148]
	ldr	r9, [lr, #152]
	ldr	r10, [lr, #156]
	ldr	fp, [lr, #160]
	ldr	ip, [lr, #164]
	ldr	r0, [lr, #168]
	vmov	s0, r1
	ldr	r6, [lr, #140]
	vmov	s1, r5
	eor	r1, r9, r5
	eor	r5, r4, r8
	vmov	s2, r9
	eor	r9, r5, r1
	vmov	s3, r5
	eor	r5, r0, r1
	vmov	s4, r5
	eor	r5, r4, r6
	vmov	s5, r5
	vmov	s7, r3
	vmov	s6, r7
	eor	r5, r7, r3
	ldr	r7, [lr, #136]
	vmov	s10, r10
	eor	r3, ip, r7
	vmov	s8, r7
	eor	r7, fp, r5
	vmov	s9, r7
	eor	r7, r0, r10
	eor	r10, r2, r6
	eor	r10, r10, r9
	vmov	s11, r10
	vmov	s14, r9
	eor	r10, r7, r3
	vmov	s12, r3
	eor	r3, r4, r2
	eor	r4, r7, r5
	eor	r4, r4, r1
	eor	r1, r8, r5
	vmov	s13, r1
	vmov	r8, s5
	ldr	r1, [lr, #128]
	ldr	r9, [lr, #132]
	eor	r0, fp, r6
	eor	r6, r2, r9
	eor	r8, r8, r6
	eor	r8, r8, r10
	vmov	s5, r10
	ldr	r10, [lr, #36]
	vmov	s16, r2
	eor	r8, r8, r10
	str	r8, [lr, #36]
	eor	r8, r8, ip
	str	r8, [lr, #164]
	vmov	r8, s0
	eor	r10, r8, r1
	eor	r8, r2, r5
	vmov	s15, r8
	vmov	r8, s2
	eor	r5, r8, r5
	eor	r8, r9, r10
	eor	r3, r3, r10
	eor	r4, r4, r8
	vmov	r9, s8
	ldr	r2, [lr, #52]
	eor	r8, r9, r8
	eor	r4, r4, r2
	str	r4, [lr, #52]
	vmov	r2, s7
	eor	r4, r4, r2
	eor	r2, r2, r0
	str	r4, [lr, #180]
	eor	r3, r3, r2
	vmov	r4, s4
	vmov	s7, r2
	ldr	r2, [lr, #32]
	eor	r3, r3, r4
	eor	r3, r3, r2
	str	r3, [lr, #32]
	eor	r3, r3, fp
	eor	fp, r7, r0
	eor	r7, ip, r7
	str	r3, [lr, #160]
	vmov	r2, s3
	eor	r7, r7, r10
	eor	r10, r2, r5
	eor	r3, r2, r6
	eor	r0, r0, r10
	eor	r7, r7, r10
	eor	r6, ip, r6
	eor	r0, r0, r8
	ldr	r10, [lr, #20]
	eor	r0, r0, r10
	ldr	r10, [lr, #148]
	str	r0, [lr, #20]
	eor	r0, r0, r10
	str	r0, [lr, #148]
	ldr	r0, [lr, #40]
	vmov	r10, s9
	eor	r7, r7, r0
	ldr	r0, [lr, #168]
	str	r7, [lr, #40]
	eor	r7, r7, r0
	str	r7, [lr, #168]
	vmov	r0, s14
	eor	r7, fp, r0
	eor	r7, r7, r6
	eor	r6, r6, r10
	eor	r10, r9, r10
	eor	r6, r6, r4
	eor	r0, r1, r0
	vmov	r4, s5
	eor	r0, r0, r4
	ldr	r4, [lr, #28]
	eor	r10, r10, r3
	eor	r10, r10, r4
	ldr	r4, [lr, #44]
	str	r10, [lr, #28]
	eor	r6, r6, r4
	str	r6, [lr, #44]
	vmov	r4, s0
	eor	r6, r6, r4
	str	r6, [lr, #172]
	vmov	r6, s10
	eor	r10, r10, r6
	str	r10, [lr, #156]
	ldr	r10, [lr, #12]
	eor	r6, r4, r6
	eor	r0, r0, r10
	ldr	r10, [lr, #16]
	str	r0, [lr, #12]
	eor	r7, r7, r10
	str	r7, [lr, #16]
	vmov	r10, s6
	eor	r7, r7, r10
	str	r7, [lr, #144]
	vmov	r7, s16
	eor	r4, r7, r4
	eor	r4, r4, ip
	eor	r4, r4, fp
	eor	r4, r4, r5
	ldr	r5, [lr, #4]
	eor	r4, r4, r5
	ldr	r5, [lr, #132]
	str	r4, [lr, #4]
	eor	r4, r4, r5
	str	r4, [lr, #132]
	ldr	r4, [lr, #140]
	ldr	r5, [lr, #56]
	eor	r0, r0, r4
	str	r0, [lr, #140]
	vmov	r0, s1
	vmov	r4, s15
	eor	fp, r0, fp
	eor	r4, r4, fp
	eor	r4, r4, r5
	eor	fp, r10, fp
	eor	r10, r10, r6
	eor	r10, r10, r3
	vmov	r3, s12
	str	r4, [lr, #56]
	ldr	r5, [lr, #184]
	eor	fp, fp, r8
	eor	r4, r4, r5
	str	r4, [lr, #184]
	ldr	r4, [lr, #48]
	eor	r6, r3, r6
	eor	r10, r10, r4
	vmov	r4, s11
	str	r10, [lr, #48]
	vmov	r5, s13
	eor	r10, r10, r7
	eor	r4, r4, r6
	eor	r5, r5, r6
	ldr	r6, [lr, #60]
	str	r10, [lr, #176]
	eor	r4, r4, r6
	str	r4, [lr, #60]
	eor	r4, r4, r0
	eor	r0, r1, r0
	eor	r0, r0, r2
	str	r4, [lr, #188]
	vmov	r2, s7
	eor	r0, r0, r3
	eor	r0, r0, r2
	ldr	r2, [lr, #8]
	eor	fp, fp, r2
	str	fp, [lr, #8]
	eor	fp, fp, r9
	ldr	r2, [lr, #24]
	str	fp, [lr, #136]
	eor	r0, r0, r2
	vmov	r2, s2
	str	r0, [lr, #24]
	eor	r0, r0, r2
	str	r0, [lr, #152]
	ldr	r0, [lr, #0]
	eor	r5, r5, r0
	str	r5, [lr, #0]
	eor	r5, r5, r1
	str	r5, [lr, #128]
	add	lr, lr, #64
	vmov	r3, s24
	cmp	r3, lr
	bne	.L13
	vmov	r8, s25
	add	lr, r8, #3072
	add	r3, r8, #3200
	vmov	s24, r3
.L14:
	ldr	r0, [lr, #136]
	ldr	r1, [lr, #140]
	ldr	r2, [lr, #144]
	ldr	r3, [lr, #148]
	ldr	r4, [lr, #152]
	ldr	r5, [lr, #156]
	ldr	r6, [lr, #160]
	ldr	r7, [lr, #164]
	ldr	r8, [lr, #168]
	ldr	r9, [lr, #172]
	ldr	r10, [lr, #176]
	ldr	fp, [lr, #180]
	ldr	ip, [lr, #184]
	vmov	s0, r1
	ldr	r1, [lr, #188]
	vmov	s1, r9
	eor	r9, fp, r4
	vmov	s2, fp
	vmov	s3, r4
	eor	r4, r8, ip
	vmov	s4, r4
	vmov	s6, r8
	ldr	fp, [lr, #132]
	eor	r4, r0, r3
	vmov	s5, r0
	ldr	r0, [lr, #28]
	eor	r8, r2, r9
	vmov	s7, r2
	eor	r2, r10, r7
	vmov	s9, r7
	eor	r2, r2, r9
	vmov	s8, r2
	ldr	r2, [lr, #128]
	eor	r7, r6, ip
	vmov	s10, r6
	eor	r6, r10, fp
	vmov	s11, fp
	eor	r8, r8, r6
	eor	r4, r4, r6
	eor	fp, r9, r7
	eor	r4, r4, fp
	eor	r4, r4, r0
	str	r4, [lr, #28]
	eor	r4, r4, r5
	str	r4, [lr, #156]
	eor	fp, r2, fp
	vmov	s13, r2
	vmov	r4, s9
	vmov	s12, r9
	eor	r9, r4, r1
	eor	r0, r3, r5
	vmov	s14, r1
	eor	r8, r8, r9
	ldr	r2, [lr, #44]
	eor	r0, r9, r0
	eor	r8, r8, r2
	str	r8, [lr, #44]
	vmov	r2, s1
	eor	r8, r8, r2
	str	r8, [lr, #172]
	vmov	r8, s6
	vmov	r1, s0
	vmov	s15, r10
	eor	r10, r8, r1
	eor	r7, r7, r10
	vmov	r10, s3
	eor	r8, r10, r0
	eor	r0, r6, r0
	ldr	r10, [lr, #16]
	eor	r0, r0, r7
	eor	r0, r0, r10
	vmov	r10, s7
	str	r0, [lr, #16]
	eor	r0, r0, r10
	eor	r10, r10, r5
	str	r0, [lr, #144]
	eor	r5, r4, r5
	eor	r9, r10, r9
	eor	r7, r10, r7
	ldr	r0, [lr, #56]
	eor	r5, r5, r6
	eor	r7, r7, r0
	str	r7, [lr, #56]
	eor	r7, r7, ip
	vmov	r0, s4
	str	r7, [lr, #184]
	eor	r5, r5, r0
	eor	r0, r0, r8
	ldr	r7, [lr, #12]
	vmov	ip, s14
	eor	r0, r0, r7
	str	r0, [lr, #12]
	eor	r0, r0, r1
	str	r0, [lr, #140]
	eor	r0, r3, r10
	ldr	r7, [lr, #40]
	eor	r0, r0, fp
	eor	r0, r0, r7
	str	r0, [lr, #40]
	vmov	r7, s6
	eor	r0, r0, r7
	eor	r10, r2, r10
	str	r0, [lr, #168]
	eor	r7, r7, r10
	eor	r10, r3, r10
	ldr	r0, [lr, #48]
	eor	r6, r6, r10
	eor	r6, r6, r0
	vmov	r0, s15
	str	r6, [lr, #48]
	eor	r6, r6, r0
	eor	r0, r0, r2
	eor	r0, r0, r1
	str	r6, [lr, #176]
	vmov	r6, s5
	eor	r1, r1, r6
	eor	r2, r2, r1
	eor	r0, r0, ip
	eor	r1, r1, fp
	eor	r9, r9, r1
	eor	r8, r8, r2
	eor	r5, r5, r2
	eor	r0, r0, fp
	ldr	r2, [lr, #32]
	eor	r0, r0, r2
	ldr	r2, [lr, #36]
	str	r0, [lr, #32]
	eor	r5, r5, r2
	str	r5, [lr, #36]
	vmov	r2, s10
	eor	r0, r0, r2
	str	r0, [lr, #160]
	ldr	r0, [lr, #60]
	eor	r5, r5, r4
	eor	r8, r8, r0
	str	r8, [lr, #60]
	ldr	r0, [lr, #24]
	eor	r8, r8, ip
	eor	r9, r9, r0
	eor	r2, r2, r7
	vmov	r0, s8
	str	r5, [lr, #164]
	eor	r0, r0, r2
	eor	ip, ip, r2
	str	r9, [lr, #24]
	vmov	r2, s3
	eor	r9, r9, r2
	ldr	r2, [lr, #8]
	str	r8, [lr, #188]
	eor	ip, ip, r2
	ldr	r2, [lr, #4]
	str	ip, [lr, #8]
	eor	r0, r0, r2
	eor	ip, ip, r6
	vmov	r2, s2
	eor	r4, r4, r2
	str	r9, [lr, #152]
	str	r0, [lr, #4]
	vmov	r5, s11
	eor	r4, r4, r10
	eor	r0, r0, r5
	str	r0, [lr, #132]
	eor	r10, r5, r10
	eor	r10, r10, r1
	ldr	r0, [lr, #0]
	str	ip, [lr, #136]
	eor	r4, r4, r0
	vmov	r0, s13
	str	r4, [lr, #0]
	eor	r4, r4, r0
	eor	r5, r5, r0
	vmov	r1, s12
	eor	r5, r5, r1
	ldr	r1, [lr, #20]
	eor	r5, r5, r7
	eor	r10, r10, r1
	str	r10, [lr, #20]
	eor	r10, r10, r3
	ldr	r0, [lr, #52]
	str	r4, [lr, #128]
	eor	r5, r5, r0
	str	r5, [lr, #52]
	eor	r5, r5, r2
	str	r10, [lr, #148]
	str	r5, [lr, #180]
	add	lr, lr, #64
	vmov	r3, s24
	cmp	r3, lr
	bne	.L14
	vmov	r8, s25
	add	r9, r8, #3328
	add	r3, r8, #3456
	vmov	s22, r3
	vmov	s23, r8
.L15:
	ldr	r10, [r9, #136]
	ldr	fp, [r9, #156]
	ldr	r7, [r9, #160]
	ldr	r5, [r9, #164]
	ldr	r1, [r9, #168]
	ldr	r6, [r9, #172]
	ldr	r3, [r9, #176]
	ldr	r4, [r9, #180]
	ldr	r0, [r9, #184]
	ldr	r8, [r9, #188]
	ldr	lr, [r9, #144]
	ldr	ip, [r9, #8]
	vmov	s6, r6
	vmov	s1, r4
	vmov	s4, lr
	eor	r2, r6, r5
	vmov	s0, r3
	eor	r2, r2, r3
	vmov	s3, r5
	ldr	r3, [r9, #140]
	vmov	s7, r7
	vmov	s5, r8
	eor	r5, r7, lr
	eor	lr, r1, r8
	eor	r2, r2, r4
	eor	r8, r6, fp
	eor	r5, r5, r3
	eor	r5, r5, r8
	eor	r5, r5, lr
	eor	r5, r5, ip
	vmov	s10, r8
	str	r5, [r9, #8]
	eor	ip, r3, r0
	eor	r5, r5, r10
	str	r5, [r9, #136]
	vmov	s8, lr
	eor	r5, r1, r8
	ldr	r4, [r9, #148]
	eor	r1, r7, r0
	vmov	s2, r4
	ldr	r4, [r9, #152]
	vmov	r8, s2
	vmov	s11, r4
	eor	r6, r4, ip
	eor	ip, r7, ip
	eor	r2, r2, ip
	eor	r7, fp, lr
	vmov	lr, s3
	vmov	s9, r2
	vmov	r4, s1
	eor	r2, lr, r10
	eor	r2, r2, r6
	vmov	s12, r2
	eor	r6, r10, ip
	eor	ip, ip, r7
	eor	r7, r8, r7
	eor	r7, r7, r2
	eor	r10, r10, r4
	ldr	r2, [r9, #12]
	eor	r10, r10, r8
	eor	r7, r7, r2
	eor	r10, r10, fp
	vmov	r2, s0
	str	r7, [r9, #12]
	eor	r7, r7, r3
	str	r7, [r9, #140]
	ldr	r7, [r9, #132]
	ldr	r3, [r9, #128]
	eor	r8, r7, r2
	eor	r10, r10, r8
	eor	r5, r8, r5
	eor	r10, r10, r1
	ldr	r2, [r9, #28]
	eor	r10, r10, r2
	str	r10, [r9, #28]
	eor	r2, lr, r8
	eor	r10, r10, fp
	str	r10, [r9, #156]
	ldr	r10, [r9, #16]
	eor	r2, r2, ip
	eor	r2, r2, r10
	vmov	r10, s4
	str	r2, [r9, #16]
	eor	r2, r2, r10
	str	r2, [r9, #144]
	ldr	r2, [r9, #56]
	eor	ip, r10, ip
	eor	ip, ip, r2
	ldr	r2, [r9, #36]
	str	ip, [r9, #56]
	eor	ip, ip, r0
	eor	r0, r6, r5
	str	ip, [r9, #184]
	ldr	ip, [r9, #52]
	eor	r0, r0, r2
	str	r0, [r9, #36]
	vmov	r2, s11
	eor	r0, r0, lr
	eor	fp, r3, r2
	ldr	r3, [r9, #20]
	str	r0, [r9, #164]
	eor	r1, fp, r1
	eor	r0, r10, r4
	eor	r5, fp, r5
	eor	lr, lr, r0
	eor	r10, r10, r5
	eor	r10, r10, ip
	str	r10, [r9, #52]
	vmov	ip, s5
	eor	r10, r10, r4
	str	r10, [r9, #180]
	eor	r4, r7, r4
	vmov	r10, s10
	eor	r4, r4, r10
	eor	r4, r4, fp
	eor	fp, ip, fp
	ldr	ip, [r9, #32]
	eor	r4, r4, r6
	eor	r4, r4, r3
	vmov	r3, s9
	eor	r3, r3, fp
	eor	r3, r3, ip
	str	r4, [r9, #20]
	eor	r6, lr, r6
	eor	r6, r6, fp
	vmov	fp, s2
	eor	r4, r4, fp
	eor	r10, fp, r10
	eor	r0, r0, r10
	str	r3, [r9, #32]
	str	r4, [r9, #148]
	eor	r1, r1, r0
	vmov	r4, s7
	eor	r3, r3, r4
	str	r3, [r9, #160]
	eor	r4, r4, lr
	ldr	r3, [r9, #24]
	eor	r4, r4, r5
	ldr	r5, [r9, #4]
	eor	r6, r6, r3
	eor	r4, r4, r5
	str	r4, [r9, #4]
	eor	r4, r4, r7
	ldr	r5, [r9, #48]
	str	r6, [r9, #24]
	eor	r6, r6, r2
	vmov	r3, s6
	eor	r2, r3, r2
	str	r6, [r9, #152]
	str	r4, [r9, #132]
	eor	r2, r2, r8
	ldr	r4, [r9, #0]
	eor	r8, r8, r0
	vmov	r0, s8
	eor	r2, r2, r0
	vmov	r0, s12
	eor	r2, r2, lr
	eor	r0, r10, r0
	ldr	r6, [r9, #60]
	eor	r8, r8, r5
	eor	lr, r7, lr
	str	r8, [r9, #48]
	eor	lr, lr, r10
	eor	r0, r0, r6
	eor	lr, lr, r4
	str	r0, [r9, #60]
	vmov	r4, s5
	eor	r0, r0, r4
	str	r0, [r9, #188]
	vmov	r5, s0
	ldr	r0, [r9, #40]
	eor	r8, r8, r5
	str	lr, [r9, #0]
	str	r8, [r9, #176]
	eor	r1, r1, r0
	str	r1, [r9, #40]
	ldr	r0, [r9, #168]
	ldr	r5, [r9, #44]
	eor	r1, r1, r0
	str	r1, [r9, #168]
	ldr	r0, [r9, #128]
	eor	r2, r2, r5
	eor	lr, lr, r0
	str	lr, [r9, #128]
	str	r2, [r9, #44]
	eor	r2, r2, r3
	str	r2, [r9, #172]
	add	r9, r9, #64
	vmov	r3, s22
	cmp	r3, r9
	bne	.L15
	vmov	r8, s23
	add	r9, r8, #3584
	add	r3, r8, #3712
	vmov	s27, r3
	vmov	s28, r8
.L16:
	ldr	r0, [r9, #172]
	ldr	r1, [r9, #176]
	ldr	r2, [r9, #180]
	ldr	r3, [r9, #184]
	ldr	r4, [r9, #188]
	ldr	r5, [r9, #140]
	ldr	r6, [r9, #144]
	ldr	r7, [r9, #148]
	ldr	r8, [r9, #152]
	ldr	r10, [r9, #156]
	ldr	fp, [r9, #160]
	ldr	ip, [r9, #164]
	ldr	lr, [r9, #168]
	vmov	s0, r4
	ldr	r4, [r9, #136]
	vmov	s2, r6
	eor	r6, r2, r5
	vmov	s1, r0
	eor	r6, r6, r7
	vmov	s3, r6
	vmov	s4, lr
	eor	r6, r1, r10
	ldr	r0, [r9, #36]
	eor	lr, ip, r5
	vmov	s5, r5
	eor	r5, r1, fp
	vmov	s6, fp
	eor	fp, r8, r10
	vmov	s7, fp
	eor	fp, r2, r10
	vmov	s8, r2
	eor	r2, r4, lr
	vmov	s10, r1
	eor	lr, r7, lr
	vmov	s9, lr
	eor	r1, r8, fp
	vmov	s11, r8
	eor	r8, r4, r10
	vmov	s12, fp
	vmov	s13, r4
	vmov	s14, r8
	ldr	r4, [r9, #132]
	eor	r8, r7, r10
	vmov	s15, r8
	eor	r8, r4, r3
	eor	r6, r6, r8
	eor	r6, r6, r2
	eor	r6, r6, r0
	vmov	s17, r4
	str	r6, [r9, #36]
	eor	r6, r6, ip
	str	r6, [r9, #164]
	vmov	s16, r8
	eor	r4, r7, r1
	eor	fp, r5, r1
	vmov	ip, s2
	vmov	r6, s4
	ldr	r8, [r9, #128]
	eor	r0, r6, ip
	vmov	s18, r1
	vmov	r7, s1
	eor	r1, r7, r2
	eor	r1, r1, r4
	ldr	lr, [r9, #60]
	eor	r1, r1, lr
	str	r1, [r9, #60]
	vmov	lr, s0
	eor	r1, r1, lr
	str	r1, [r9, #188]
	eor	r1, r7, ip
	vmov	r7, s5
	eor	ip, r7, r5
	eor	r7, r10, r0
	vmov	s19, ip
	eor	r7, r7, ip
	ldr	ip, [r9, #56]
	eor	r7, r7, ip
	str	r7, [r9, #56]
	eor	r7, r7, r3
	eor	r3, r8, r3
	eor	r0, r3, r0
	eor	r0, r0, r4
	str	r7, [r9, #184]
	ldr	r4, [r9, #40]
	eor	r3, lr, r3
	eor	r0, r0, r4
	str	r0, [r9, #40]
	eor	r0, r0, r6
	str	r0, [r9, #168]
	eor	r0, r6, lr
	eor	r6, r6, r1
	eor	r6, r6, r2
	vmov	r7, s14
	ldr	r4, [r9, #4]
	eor	r6, r6, fp
	eor	r6, r6, r4
	vmov	r4, s17
	str	r6, [r9, #4]
	eor	lr, r4, lr
	eor	r6, r6, r4
	str	r6, [r9, #132]
	eor	r7, r7, r0
	vmov	r4, s16
	eor	lr, r1, lr
	vmov	r6, s10
	eor	lr, r6, lr
	eor	r0, r4, r0
	vmov	ip, s13
	eor	r4, ip, r4
	vmov	ip, s15
	eor	fp, fp, r4
	eor	ip, ip, lr
	vmov	s0, lr
	ldr	lr, [r9, #28]
	eor	fp, fp, lr
	str	fp, [r9, #28]
	eor	fp, fp, r10
	ldr	lr, [r9, #48]
	str	fp, [r9, #156]
	eor	ip, ip, lr
	str	ip, [r9, #48]
	eor	ip, ip, r6
	str	ip, [r9, #176]
	vmov	r6, s12
	vmov	fp, s9
	eor	r10, r1, r6
	eor	r10, r10, fp
	ldr	ip, [r9, #0]
	eor	fp, fp, r0
	eor	r10, r10, ip
	vmov	ip, s7
	str	r10, [r9, #0]
	eor	r10, r10, r8
	eor	r8, r8, r1
	vmov	r1, s6
	eor	r6, r1, r6
	eor	r6, r6, r2
	vmov	r2, s18
	eor	r2, r2, r8
	eor	r2, r2, r0
	eor	r8, r1, r8
	eor	r5, r5, fp
	ldr	r0, [r9, #16]
	str	r10, [r9, #128]
	eor	r5, r5, r0
	eor	ip, ip, fp
	ldr	r0, [r9, #12]
	str	r5, [r9, #16]
	eor	ip, ip, r0
	str	ip, [r9, #12]
	vmov	r0, s5
	eor	ip, ip, r0
	vmov	r0, s2
	eor	r5, r5, r0
	str	r5, [r9, #144]
	str	ip, [r9, #140]
	ldr	r0, [r9, #24]
	eor	r6, r6, r3
	eor	r6, r6, r0
	vmov	r0, s3
	eor	r0, r0, r8
	eor	r0, r0, r4
	eor	r7, r7, r8
	ldr	r4, [r9, #8]
	str	r6, [r9, #24]
	eor	r7, r7, r4
	str	r7, [r9, #8]
	vmov	r4, s13
	eor	r7, r7, r4
	ldr	r4, [r9, #52]
	str	r7, [r9, #136]
	eor	r2, r2, r4
	ldr	r4, [r9, #20]
	str	r2, [r9, #52]
	eor	r0, r0, r4
	str	r0, [r9, #20]
	ldr	r4, [r9, #148]
	vmov	r5, s19
	eor	r0, r0, r4
	str	r0, [r9, #148]
	vmov	r4, s8
	vmov	r0, s11
	eor	r6, r6, r0
	eor	r0, r4, r0
	str	r6, [r9, #152]
	eor	r5, r5, r0
	eor	r5, r5, r3
	vmov	r6, s0
	eor	r2, r2, r4
	ldr	r3, [r9, #44]
	eor	r0, r0, r6
	eor	r0, r0, r3
	str	r0, [r9, #44]
	vmov	r3, s1
	eor	r0, r0, r3
	str	r0, [r9, #172]
	ldr	r0, [r9, #32]
	str	r2, [r9, #180]
	eor	r5, r5, r0
	str	r5, [r9, #32]
	eor	r5, r5, r1
	str	r5, [r9, #160]
	add	r9, r9, #64
	vmov	r3, s27
	cmp	r3, r9
	bne	.L16
	vmov	r8, s28
	add	r6, r8, #3840
	add	r3, r8, #3968
	vmov	s23, r3
.L17:
	ldr	r10, [r6, #132]
	ldr	fp, [r6, #136]
	ldr	ip, [r6, #140]
	ldr	lr, [r6, #144]
	ldr	r9, [r6, #148]
	ldr	r7, [r6, #152]
	ldr	r1, [r6, #156]
	ldr	r4, [r6, #160]
	ldr	r8, [r6, #164]
	ldr	r2, [r6, #168]
	ldr	r3, [r6, #172]
	ldr	r0, [r6, #176]
	vmov	s0, r10
	vmov	s1, r8
	ldr	r10, [r6, #180]
	ldr	r8, [r6, #184]
	vmov	s2, fp
	ldr	fp, [r6, #188]
	vmov	s3, r9
	eor	r5, fp, r9
	eor	r9, r8, r1
	vmov	s4, r9
	vmov	s5, r4
	eor	r9, r4, ip
	eor	r4, ip, r10
	vmov	s7, r10
	vmov	s6, ip
	eor	ip, lr, r7
	eor	r10, lr, r1
	vmov	s8, r1
	eor	r1, r0, r9
	vmov	s9, r0
	eor	r0, r3, r10
	eor	r4, r4, r0
	ldr	lr, [r6, #128]
	vmov	s10, r4
	eor	r4, lr, r7
	vmov	s11, r7
	eor	r7, r2, fp
	eor	r10, r10, r7
	vmov	s13, fp
	eor	r5, r5, r0
	eor	ip, ip, r7
	eor	r10, r10, r1
	vmov	s12, r1
	ldr	r1, [r6, #56]
	vmov	fp, s1
	eor	r10, r10, r1
	str	r10, [r6, #56]
	eor	r10, r10, r8
	str	r10, [r6, #184]
	vmov	r1, s2
	eor	r10, r1, r9
	vmov	s14, r2
	eor	r2, lr, r10
	eor	lr, r0, r7
	eor	r0, r0, r4
	vmov	s16, r4
	eor	r9, fp, r9
	vmov	s15, r2
	eor	lr, lr, r2
	ldr	r4, [r6, #8]
	vmov	r2, s7
	eor	lr, lr, r4
	eor	r7, r8, r7
	str	lr, [r6, #8]
	eor	lr, lr, r1
	str	lr, [r6, #136]
	eor	r8, r8, r2
	vmov	r4, s0
	vmov	lr, s9
	vmov	s17, r0
	eor	r0, r4, lr
	vmov	r4, s4
	eor	r4, r4, r0
	vmov	s4, r9
	eor	r4, r4, r10
	ldr	r9, [r6, #36]
	eor	r10, fp, r10
	eor	r4, r4, r9
	str	r4, [r6, #36]
	eor	r4, r4, fp
	str	r4, [r6, #164]
	eor	r4, r2, r0
	eor	ip, ip, r4
	eor	r10, r10, r4
	eor	r5, r5, r4
	ldr	r4, [r6, #48]
	eor	r5, r5, r4
	ldr	r4, [r6, #44]
	str	r5, [r6, #48]
	eor	ip, ip, r4
	eor	r5, r5, lr
	str	r5, [r6, #176]
	str	ip, [r6, #44]
	eor	ip, ip, r3
	str	ip, [r6, #172]
	vmov	r5, s8
	vmov	r4, s11
	eor	r9, r4, r5
	eor	r9, r1, r9
	vmov	ip, s5
	eor	r1, ip, r1
	eor	r1, r1, r0
	eor	r1, r1, r8
	ldr	lr, [r6, #28]
	eor	r0, r0, r7
	eor	r1, r1, lr
	str	r1, [r6, #28]
	eor	r1, r1, r5
	str	r1, [r6, #156]
	vmov	r1, s4
	ldr	r5, [r6, #16]
	ldr	ip, [r6, #20]
	eor	r1, r1, r0
	eor	r1, r1, r5
	str	r1, [r6, #16]
	ldr	r5, [r6, #144]
	ldr	lr, [r6, #52]
	eor	r1, r1, r5
	str	r1, [r6, #144]
	vmov	r1, s17
	eor	r0, r1, r0
	vmov	r5, s14
	eor	r1, r5, r1
	eor	r0, r0, lr
	str	r0, [r6, #52]
	eor	r0, r0, r2
	str	r0, [r6, #180]
	eor	r10, r10, r1
	ldr	r0, [r6, #4]
	vmov	r5, s10
	eor	r10, r10, r0
	vmov	r0, s0
	str	r10, [r6, #4]
	eor	r10, r10, r0
	str	r10, [r6, #132]
	vmov	r2, s3
	eor	r10, fp, r2
	eor	lr, r0, r10
	eor	r0, r0, r3
	eor	r7, r7, lr
	eor	r5, r5, lr
	ldr	lr, [r6, #0]
	eor	r0, r0, r8
	eor	r5, r5, lr
	eor	r7, r7, r9
	ldr	lr, [r6, #12]
	str	r5, [r6, #0]
	eor	r7, r7, lr
	vmov	lr, s15
	eor	r0, r0, lr
	eor	r0, r0, ip
	str	r0, [r6, #20]
	eor	r0, r0, r2
	str	r0, [r6, #148]
	ldr	r0, [r6, #128]
	eor	r2, r2, r8
	eor	r5, r5, r0
	str	r5, [r6, #128]
	vmov	r0, s6
	str	r7, [r6, #12]
	eor	r3, r0, r3
	eor	r7, r7, r0
	eor	r2, r2, r1
	ldr	r0, [r6, #40]
	eor	r3, r3, r10
	eor	r2, r2, r0
	vmov	r0, s13
	eor	r8, r0, r8
	eor	fp, fp, r8
	eor	r3, r3, r8
	vmov	r1, s16
	str	r7, [r6, #140]
	str	r2, [r6, #40]
	eor	lr, lr, fp
	eor	r1, r1, fp
	vmov	r5, s12
	eor	r1, r1, r5
	eor	r3, r3, r9
	ldr	r5, [r6, #60]
	eor	r3, r3, r5
	ldr	r5, [r6, #24]
	str	r3, [r6, #60]
	eor	r3, r3, r0
	eor	lr, lr, r5
	str	lr, [r6, #24]
	eor	lr, lr, r4
	ldr	r0, [r6, #32]
	str	r3, [r6, #188]
	eor	r1, r1, r0
	str	lr, [r6, #152]
	str	r1, [r6, #32]
	vmov	r0, s5
	eor	r1, r1, r0
	vmov	r0, s14
	eor	r2, r2, r0
	str	r1, [r6, #160]
	str	r2, [r6, #168]
	adds	r6, r6, #64
	vmov	r3, s23
	cmp	r3, r6
	bne	.L17
	vpop	{s16-s28}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	btfy_gf2t16_s2_full_asm, .-btfy_gf2t16_s2_full_asm
	.align	2
	.global	ibtfy_gf2t16_s2_full_asm
	.syntax unified
	.type	ibtfy_gf2t16_s2_full_asm, %function
ibtfy_gf2t16_s2_full_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16-s29}
	add	r3, r0, #128
	vmov	s0, r3
	mov	r7, r0
	vmov	s9, r0
.L37:
	ldr	r0, [r7, #8]
	ldr	r1, [r7, #12]
	ldr	r2, [r7, #16]
	ldr	r3, [r7, #20]
	ldr	r4, [r7, #24]
	ldr	r5, [r7, #28]
	ldr	r6, [r7, #32]
	ldr	r8, [r7, #36]
	ldr	r9, [r7, #40]
	ldr	r10, [r7, #44]
	ldr	fp, [r7, #48]
	ldr	ip, [r7, #52]
	ldr	lr, [r7, #56]
	vmov	s1, ip
	vmov	s3, lr
	vmov	s4, r5
	vmov	s2, r10
	ldr	r10, [r7, #152]
	ldr	lr, [r7, #164]
	ldr	r5, [r7, #176]
	eor	lr, lr, r8
	eor	r5, r5, fp
	vmov	s5, r6
	vmov	s7, r9
	vmov	s6, r0
	eor	r10, r4, r10
	ldr	r9, [r7, #4]
	ldr	ip, [r7, #60]
	ldr	r0, [r7, #188]
	vmov	s8, r9
	eor	r0, r0, ip
	ldr	ip, [r7, #144]
	ldr	r9, [r7, #148]
	eor	ip, r2, ip
	eor	r9, r3, r9
	str	r0, [r7, #188]
	ldr	r3, [r7, #140]
	ldr	r6, [r7, #168]
	eor	r3, r1, r3
	vmov	r2, s7
	eor	r6, r2, r6
	str	r5, [r7, #176]
	vmov	s10, r5
	str	r9, [r7, #148]
	ldr	r5, [r7, #136]
	vmov	r4, s6
	eor	r5, r4, r5
	ldr	fp, [r7, #132]
	eor	r0, r0, lr
	str	lr, [r7, #164]
	vmov	s12, lr
	vmov	lr, s8
	eor	fp, fp, lr
	str	fp, [r7, #132]
	eor	fp, fp, ip
	str	r10, [r7, #152]
	str	ip, [r7, #144]
	str	r3, [r7, #140]
	vmov	s11, r3
	str	r6, [r7, #168]
	eor	r9, r5, r9
	ldr	r1, [r7, #160]
	vmov	r4, s5
	eor	r1, r1, r4
	str	r5, [r7, #136]
	ldr	r4, [r7, #0]
	str	r1, [r7, #160]
	vmov	r8, s4
	ldr	r3, [r7, #156]
	eor	fp, fp, r10
	eor	r3, r8, r3
	eor	r2, lr, r3
	eor	r2, r2, fp
	vmov	lr, s3
	vmov	s8, r2
	eor	r2, ip, lr
	vmov	s13, r2
	ldr	r2, [r7, #184]
	eor	r8, fp, r8
	eor	lr, lr, r2
	ldr	r2, [r7, #128]
	vmov	s14, r8
	eor	r2, r4, r2
	eor	r10, r2, r10
	eor	r5, r5, r3
	str	r3, [r7, #156]
	str	lr, [r7, #184]
	eor	r1, r1, lr
	vmov	s3, r3
	eor	r3, r1, fp
	eor	lr, r6, lr
	eor	r6, r3, r6
	vmov	s4, r6
	ldr	r6, [r7, #48]
	str	r2, [r7, #128]
	eor	fp, fp, r6
	vmov	s16, fp
	eor	r10, r10, r9
	eor	r6, r0, lr
	eor	r6, r6, r10
	eor	r5, r5, r6
	ldr	r8, [r7, #60]
	eor	ip, r5, ip
	eor	r8, r8, r10
	vmov	s15, r8
	ldr	r8, [r7, #20]
	eor	r4, r9, r4
	eor	r10, r10, r8
	vmov	r8, s7
	eor	r8, ip, r8
	vmov	s7, ip
	str	r8, [r7, #40]
	ldr	r8, [r7, #172]
	vmov	ip, s2
	eor	r8, r8, ip
	vmov	fp, s12
	eor	fp, fp, r8
	eor	fp, fp, r3
	eor	r6, fp, r6
	eor	ip, fp, ip
	str	ip, [r7, #44]
	vmov	s2, r6
	str	r8, [r7, #172]
	eor	r3, r0, r3
	ldr	ip, [r7, #180]
	vmov	r6, s1
	eor	ip, ip, r6
	eor	r1, r1, ip
	eor	r2, r1, r2
	str	ip, [r7, #180]
	vmov	ip, s11
	eor	ip, ip, r1
	eor	r4, r4, r1
	eor	r4, r4, fp
	eor	lr, ip, lr
	str	r4, [r7, #0]
	vmov	r1, s10
	eor	lr, lr, r5
	eor	r8, r8, ip
	eor	r10, r10, r8
	vmov	r5, s16
	eor	r5, r5, r8
	eor	r1, r1, ip
	vmov	r4, s3
	eor	r4, r1, r4
	eor	r1, r1, r9
	vmov	r9, s14
	eor	r9, r9, r1
	eor	r3, r3, r1
	str	r9, [r7, #28]
	vmov	r1, s13
	eor	r1, r1, r4
	eor	r0, r0, r2
	str	r1, [r7, #56]
	eor	r4, r4, r0
	vmov	r9, s15
	vmov	r1, s4
	eor	r9, r9, r4
	eor	r1, r1, r4
	ldr	r4, [r7, #36]
	eor	r8, r8, r6
	eor	r0, r0, lr
	eor	r2, r2, r4
	eor	r5, r5, r0
	vmov	r4, s7
	str	r5, [r7, #48]
	eor	r2, r2, r4
	eor	r8, r8, r1
	eor	r2, r2, r3
	str	r2, [r7, #36]
	vmov	r2, s2
	str	r10, [r7, #20]
	str	r9, [r7, #60]
	eor	r3, r3, r2
	vmov	r5, s8
	eor	r5, r5, r3
	str	r5, [r7, #4]
	vmov	r5, s6
	eor	r2, r2, r5
	str	r2, [r7, #8]
	ldr	r2, [r7, #12]
	str	r8, [r7, #52]
	eor	r4, r4, r2
	eor	r4, r4, r0
	ldr	r0, [r7, #24]
	str	r4, [r7, #12]
	eor	lr, lr, r0
	vmov	r0, s5
	eor	r3, r3, r0
	ldr	r0, [r7, #16]
	str	lr, [r7, #24]
	eor	r1, r1, r0
	str	r3, [r7, #32]
	str	r1, [r7, #16]
	adds	r7, r7, #64
	vmov	r3, s0
	cmp	r7, r3
	bne	.L37
	vmov	ip, s9
	mov	lr, ip
	vmov	s23, ip
.L38:
	ldr	r0, [lr, #420]
	ldr	r1, [lr, #424]
	ldr	r2, [lr, #428]
	ldr	r3, [lr, #432]
	ldr	r4, [lr, #436]
	ldr	r5, [lr, #440]
	ldr	r6, [lr, #444]
	ldr	r7, [lr, #256]
	ldr	r8, [lr, #260]
	ldr	ip, [lr, #276]
	vmov	s2, r0
	ldr	r10, [lr, #268]
	ldr	fp, [lr, #300]
	vmov	s1, r8
	vmov	s4, ip
	vmov	s3, r7
	ldr	r7, [lr, #304]
	ldr	ip, [lr, #308]
	vmov	s5, r10
	ldr	r10, [lr, #316]
	vmov	s6, r1
	eor	r6, r10, r6
	eor	r4, r4, ip
	ldr	r1, [lr, #400]
	eor	r3, r3, r7
	vmov	s7, r1
	ldr	r1, [lr, #408]
	eor	r2, r2, fp
	vmov	s8, r1
	eor	ip, r5, r6
	ldr	r9, [lr, #284]
	ldr	r8, [lr, #288]
	ldr	r0, [lr, #416]
	ldr	r1, [lr, #412]
	eor	r8, r0, r8
	eor	r9, r1, r9
	eor	r1, r1, r3
	eor	fp, fp, r8
	vmov	s9, fp
	eor	r7, r7, r8
	vmov	s13, r1
	str	r3, [lr, #432]
	str	r9, [lr, #412]
	str	r4, [lr, #436]
	str	r6, [lr, #444]
	str	r2, [lr, #428]
	str	r8, [lr, #416]
	ldr	r5, [lr, #296]
	vmov	r10, s6
	eor	r5, r10, r5
	ldr	r10, [lr, #396]
	vmov	fp, s5
	eor	r10, r10, fp
	eor	r0, r0, r10
	eor	r0, r0, r5
	eor	r0, r0, r2
	eor	r0, r0, r4
	eor	r0, r0, r3
	eor	r3, r9, r3
	vmov	s10, r0
	eor	ip, ip, r3
	vmov	s11, ip
	eor	r8, r10, r8
	str	r5, [lr, #424]
	str	r10, [lr, #396]
	ldr	r0, [lr, #404]
	vmov	ip, s4
	eor	r0, r0, ip
	vmov	ip, s3
	eor	fp, ip, r0
	eor	fp, fp, r4
	vmov	s12, fp
	str	r0, [lr, #404]
	vmov	s18, r0
	ldr	r1, [lr, #272]
	vmov	fp, s7
	eor	r1, fp, r1
	eor	fp, fp, r8
	eor	fp, fp, r3
	vmov	s7, fp
	ldr	fp, [lr, #384]
	str	r1, [lr, #400]
	eor	fp, fp, ip
	eor	r2, r1, r2
	eor	r7, r7, r9
	eor	r7, r7, r2
	vmov	s16, r9
	vmov	s14, r7
	vmov	s15, r1
	eor	r4, r4, r8
	vmov	s17, r8
	ldr	r7, [lr, #388]
	ldr	r1, [lr, #392]
	vmov	r0, s1
	vmov	s19, r10
	eor	r10, r0, r2
	eor	r7, r7, r0
	eor	r10, r10, r3
	ldr	r0, [lr, #264]
	vmov	r9, s2
	ldr	r8, [lr, #292]
	eor	r0, r1, r0
	eor	r8, r9, r8
	str	r8, [lr, #420]
	eor	r10, r10, r4
	str	fp, [lr, #384]
	eor	r6, fp, r6
	vmov	ip, s8
	vmov	s3, fp
	eor	fp, ip, r8
	eor	ip, r8, r5
	eor	r10, r10, ip
	str	r10, [lr, #260]
	eor	r5, r5, r7
	vmov	r10, s19
	eor	r10, r10, r0
	eor	r3, r3, r10
	eor	r9, r9, r5
	vmov	r10, s18
	vmov	s1, r8
	eor	r9, r9, r3
	str	r9, [lr, #292]
	vmov	s2, r3
	vmov	r3, s5
	eor	r9, r2, r0
	eor	r3, r3, r0
	eor	r3, r3, r6
	eor	r3, r3, ip
	str	r7, [lr, #388]
	eor	fp, fp, r4
	eor	r1, r1, r10
	vmov	r8, s17
	eor	r1, r1, r8
	vmov	r8, s13
	str	r0, [lr, #392]
	eor	r8, r8, r0
	eor	r1, r1, r5
	eor	r2, r2, r6
	eor	r1, r1, r2
	str	r1, [lr, #264]
	vmov	r0, s16
	eor	r0, r0, r2
	vmov	r1, s15
	eor	r2, r1, r4
	vmov	ip, s11
	eor	r8, r8, r2
	eor	ip, ip, r2
	ldr	r2, [lr, #312]
	str	ip, [lr, #312]
	ldr	ip, [lr, #440]
	eor	ip, ip, r2
	eor	r10, ip, r10
	eor	r1, r1, ip
	eor	r3, r3, r1
	str	r3, [lr, #268]
	eor	r7, r7, r10
	vmov	r2, s14
	eor	r2, r2, r7
	eor	r8, r8, r7
	str	r2, [lr, #304]
	eor	r6, r6, r10
	str	ip, [lr, #440]
	eor	fp, fp, r6
	ldr	r2, [lr, #280]
	vmov	r3, s8
	eor	r3, r3, r2
	vmov	r2, s1
	eor	r2, r2, r3
	vmov	r7, s3
	str	fp, [lr, #280]
	str	r8, [lr, #284]
	eor	r7, r7, r3
	str	r3, [lr, #408]
	vmov	r3, s10
	eor	r3, r3, r7
	str	r3, [lr, #288]
	vmov	r3, s4
	eor	r3, r3, ip
	eor	r3, r3, r4
	eor	r3, r3, r9
	eor	r3, r3, r7
	str	r3, [lr, #276]
	eor	r5, r2, r5
	vmov	r3, s9
	eor	r3, r3, r5
	eor	r3, r3, r1
	vmov	r1, s12
	eor	r1, r1, r2
	str	r3, [lr, #300]
	eor	r10, r2, r10
	eor	r1, r1, r9
	str	r1, [lr, #256]
	vmov	r1, s6
	eor	r1, r1, r10
	ldr	r2, [lr, #316]
	eor	r1, r1, r0
	eor	r2, r2, r10
	vmov	r3, s2
	eor	r2, r2, r3
	str	r2, [lr, #316]
	vmov	r2, s7
	eor	r2, r2, r5
	eor	r2, r2, r6
	str	r2, [lr, #272]
	ldr	r2, [lr, #308]
	str	r1, [lr, #296]
	eor	r2, r2, r5
	eor	r2, r2, r0
	str	r2, [lr, #308]
	add	lr, lr, #64
	vmov	r3, s0
	cmp	lr, r3
	bne	.L38
	vmov	ip, s23
	mov	r10, ip
.L39:
	ldr	lr, [r10, #544]
	ldr	r8, [r10, #548]
	ldr	r2, [r10, #656]
	ldr	r3, [r10, #660]
	vmov	s1, r8
	ldr	r8, [r10, #552]
	ldr	ip, [r10, #556]
	ldr	r0, [r10, #560]
	ldr	r4, [r10, #564]
	ldr	r9, [r10, #572]
	ldr	r7, [r10, #672]
	vmov	s2, ip
	eor	lr, lr, r7
	ldr	r6, [r10, #700]
	ldr	r1, [r10, #652]
	vmov	s3, r0
	ldr	r5, [r10, #524]
	ldr	fp, [r10, #528]
	ldr	ip, [r10, #532]
	ldr	r0, [r10, #536]
	eor	r1, r1, r5
	eor	fp, r2, fp
	eor	r6, r6, r9
	vmov	s8, r8
	eor	r2, r2, lr
	str	fp, [r10, #656]
	str	lr, [r10, #672]
	eor	ip, ip, r3
	ldr	r9, [r10, #520]
	str	ip, [r10, #660]
	vmov	s4, r3
	eor	r2, r2, r1
	str	r6, [r10, #700]
	str	r1, [r10, #652]
	vmov	s9, r1
	eor	r5, r5, fp
	vmov	s14, r6
	vmov	s5, r2
	vmov	s6, r5
	ldr	r5, [r10, #568]
	ldr	r2, [r10, #692]
	ldr	r3, [r10, #648]
	vmov	s12, lr
	eor	r4, r4, r2
	eor	r8, r4, r1
	eor	r7, r7, r8
	eor	r3, r3, r9
	vmov	s10, r7
	str	r4, [r10, #692]
	str	r3, [r10, #648]
	eor	r2, r2, fp
	eor	r7, r0, r8
	vmov	s11, r7
	vmov	s7, r2
	eor	r7, r3, r8
	eor	r8, r5, r8
	ldr	r2, [r10, #512]
	vmov	s13, r8
	eor	r8, ip, r7
	eor	ip, r6, ip
	ldr	r6, [r10, #680]
	eor	r1, r2, fp
	ldr	r2, [r10, #688]
	eor	fp, fp, lr
	vmov	s15, r8
	ldr	lr, [r10, #668]
	vmov	r8, s8
	eor	r6, r6, r8
	vmov	r8, s3
	eor	r9, r9, fp
	eor	r2, r2, r8
	eor	r9, r9, r6
	eor	r9, r9, ip
	vmov	r8, s2
	str	r6, [r10, #680]
	eor	r3, r2, r3
	vmov	s18, r3
	str	r2, [r10, #688]
	eor	r3, lr, fp
	vmov	s16, r9
	ldr	r9, [r10, #684]
	eor	r3, r3, r7
	eor	r9, r8, r9
	eor	r4, r4, r9
	vmov	s17, r4
	ldr	r4, [r10, #696]
	str	r9, [r10, #684]
	eor	r5, r5, r4
	vmov	r4, s4
	str	r5, [r10, #696]
	vmov	s4, r5
	eor	r4, r4, r5
	vmov	s19, r3
	ldr	r3, [r10, #540]
	ldr	r5, [r10, #664]
	eor	r3, r3, lr
	vmov	lr, s8
	eor	r5, r5, r0
	eor	r8, r8, r5
	eor	r8, r8, fp
	str	r3, [r10, #668]
	ldr	r0, [r10, #644]
	eor	lr, lr, r5
	eor	r2, r5, r2
	eor	fp, r3, fp
	eor	ip, fp, ip
	vmov	s2, lr
	str	r5, [r10, #664]
	vmov	s8, ip
	eor	r1, r1, r5
	vmov	r5, s13
	ldr	ip, [r10, #640]
	vmov	lr, s12
	eor	r5, r5, fp
	str	r5, [r10, #568]
	ldr	r5, [r10, #572]
	eor	r5, r5, r3
	eor	r3, r3, r9
	vmov	s12, r3
	eor	r5, r5, r2
	eor	lr, lr, r3
	ldr	r3, [r10, #512]
	eor	ip, ip, r3
	eor	r4, r4, ip
	eor	r4, r4, r7
	eor	r4, r4, lr
	str	ip, [r10, #640]
	vmov	r7, s15
	vmov	r3, s1
	str	r4, [r10, #532]
	ldr	r4, [r10, #676]
	eor	r4, r3, r4
	str	r4, [r10, #676]
	eor	ip, r4, ip
	eor	r4, r4, r7
	eor	r1, r1, r4
	eor	r5, r5, r4
	vmov	r7, s14
	str	r5, [r10, #572]
	vmov	r4, s7
	vmov	r5, s10
	eor	r6, ip, r6
	eor	r5, r5, r6
	eor	r5, r5, r2
	eor	r4, r4, r6
	str	r5, [r10, #544]
	eor	r7, r7, r6
	vmov	r5, s18
	eor	r6, r0, r6
	eor	r6, r6, fp
	eor	r6, r6, r5
	vmov	fp, s17
	eor	r6, r6, fp
	ldr	fp, [r10, #516]
	str	r6, [r10, #516]
	eor	r0, r0, fp
	str	r0, [r10, #644]
	vmov	r6, s4
	eor	r9, r0, r9
	eor	ip, r6, ip
	eor	r1, r1, r9
	eor	r6, r0, r6
	str	r1, [r10, #512]
	eor	r2, r6, r2
	eor	r8, r8, r6
	eor	r4, r4, r2
	str	r8, [r10, #556]
	vmov	r1, s8
	eor	ip, r1, ip
	eor	r3, r3, r0
	vmov	r0, s9
	eor	r3, r3, r0
	vmov	r0, s19
	eor	r0, r0, r2
	eor	r3, r3, r5
	str	r0, [r10, #540]
	vmov	r0, s6
	eor	r0, r0, r6
	eor	r0, r0, r7
	eor	r3, r3, lr
	str	r0, [r10, #524]
	str	r3, [r10, #548]
	vmov	r3, s5
	eor	r3, r3, r2
	vmov	r0, s3
	eor	r3, r3, r7
	eor	r0, r0, r6
	eor	r0, r0, r1
	vmov	r1, s17
	vmov	r2, s12
	eor	r4, r4, r2
	vmov	r2, s16
	str	r4, [r10, #564]
	eor	r0, r0, r1
	str	r3, [r10, #528]
	str	r0, [r10, #560]
	eor	r2, r2, r9
	vmov	r0, s2
	str	r2, [r10, #520]
	eor	r0, r0, ip
	str	r0, [r10, #552]
	vmov	r0, s11
	eor	r0, r0, ip
	str	r0, [r10, #536]
	add	r10, r10, #64
	vmov	r3, s0
	cmp	r10, r3
	bne	.L39
	vmov	ip, s23
	mov	lr, ip
	vmov	s26, ip
.L40:
	ldr	r1, [lr, #928]
	ldr	r2, [lr, #932]
	ldr	r8, [lr, #956]
	ldr	fp, [lr, #792]
	ldr	ip, [lr, #796]
	ldr	r3, [lr, #800]
	ldr	r7, [lr, #804]
	ldr	r0, [lr, #808]
	vmov	s2, ip
	vmov	s1, r0
	ldr	ip, [lr, #816]
	ldr	r6, [lr, #820]
	ldr	r0, [lr, #908]
	ldr	r5, [lr, #912]
	ldr	r9, [lr, #784]
	ldr	r10, [lr, #788]
	vmov	s3, r6
	ldr	r6, [lr, #824]
	vmov	s6, fp
	vmov	s4, r6
	vmov	s5, ip
	ldr	r6, [lr, #828]
	eor	r7, r2, r7
	eor	r6, r8, r6
	ldr	ip, [lr, #916]
	ldr	fp, [lr, #920]
	eor	r3, r1, r3
	eor	r9, r5, r9
	vmov	s7, r2
	ldr	r2, [lr, #780]
	eor	ip, ip, r10
	vmov	s9, r8
	eor	r2, r0, r2
	eor	r5, r5, r3
	str	r3, [lr, #928]
	vmov	s12, r0
	ldr	r4, [lr, #940]
	ldr	r0, [lr, #944]
	vmov	s8, r1
	str	r7, [lr, #932]
	str	r6, [lr, #956]
	str	ip, [lr, #916]
	eor	r8, r7, ip
	eor	ip, ip, r6
	eor	r3, r9, r3
	vmov	s10, r6
	eor	r6, r4, r3
	vmov	s11, r6
	vmov	r6, s6
	eor	fp, fp, r6
	vmov	r6, s5
	eor	r0, r0, r6
	eor	r5, r5, r2
	eor	r1, r3, ip
	eor	r5, r5, r0
	vmov	s13, r5
	vmov	s15, ip
	str	r9, [lr, #912]
	str	r2, [lr, #908]
	str	fp, [lr, #920]
	str	r0, [lr, #944]
	ldr	r5, [lr, #772]
	ldr	r6, [lr, #776]
	vmov	s14, r1
	eor	r1, r5, r3
	ldr	r5, [lr, #812]
	eor	r1, r1, r7
	eor	r4, r4, r5
	str	r4, [lr, #940]
	ldr	r5, [lr, #948]
	vmov	ip, s3
	eor	r5, r5, ip
	eor	r1, r1, r5
	str	r5, [lr, #948]
	eor	r5, r2, r5
	eor	ip, ip, r9
	vmov	s3, ip
	eor	ip, r6, r4
	vmov	s16, ip
	ldr	ip, [lr, #904]
	eor	r3, r3, r5
	eor	ip, ip, r6
	eor	r8, r5, r8
	ldr	r6, [lr, #768]
	vmov	s17, r1
	eor	r1, r6, r4
	eor	r1, r1, fp
	eor	r9, r9, ip
	eor	r1, r1, r8
	eor	r1, r1, r9
	str	r1, [lr, #768]
	ldr	r1, [lr, #896]
	str	ip, [lr, #904]
	eor	r1, r1, r6
	eor	r10, r10, ip
	vmov	r6, s8
	eor	r6, r6, r1
	eor	r6, r6, r5
	vmov	s8, r9
	eor	ip, ip, r0
	eor	r6, r6, r0
	vmov	r9, s9
	vmov	s9, r6
	str	r1, [lr, #896]
	eor	r7, r7, r1
	vmov	r0, s15
	eor	r10, r10, r1
	eor	r0, r7, r0
	vmov	r6, s4
	vmov	r5, s2
	ldr	r1, [lr, #924]
	vmov	s4, r0
	eor	r1, r1, r5
	eor	r4, r4, r1
	eor	r9, r9, r1
	str	r1, [lr, #924]
	eor	r9, r9, ip
	eor	r1, r6, r1
	vmov	r5, s10
	eor	r1, r1, r5
	eor	r1, r1, r3
	str	r1, [lr, #824]
	ldr	r1, [lr, #952]
	eor	r10, r10, r4
	eor	r1, r1, r6
	eor	r6, r1, r3
	eor	r10, r10, r6
	str	r10, [lr, #788]
	vmov	r10, s6
	eor	r10, r10, r6
	eor	r10, r10, r0
	str	r10, [lr, #792]
	str	r1, [lr, #952]
	eor	r6, r4, r7
	vmov	s6, r7
	eor	r10, r4, ip
	ldr	r7, [lr, #772]
	ldr	r0, [lr, #900]
	eor	r0, r0, r7
	str	r0, [lr, #900]
	eor	r2, r2, r0
	vmov	r7, s7
	eor	r0, r1, r0
	eor	r7, r7, r2
	eor	r7, r7, r10
	eor	r1, r1, fp
	str	r7, [lr, #804]
	vmov	r7, s5
	eor	r9, r9, r1
	eor	r9, r9, r8
	eor	r7, r7, r0
	eor	r7, r7, r4
	vmov	r4, s14
	eor	r7, r7, r4
	str	r7, [lr, #816]
	vmov	r7, s2
	eor	r7, r7, r0
	eor	r7, r7, r3
	eor	r7, r7, ip
	str	r9, [lr, #828]
	str	r7, [lr, #796]
	vmov	r3, s1
	eor	r7, r3, r4
	eor	r7, r7, r6
	eor	r7, r7, r1
	ldr	r1, [lr, #936]
	str	r7, [lr, #808]
	eor	r1, r1, r3
	vmov	r3, s17
	eor	r3, r3, r1
	eor	r3, r3, r10
	str	r3, [lr, #772]
	vmov	r3, s12
	eor	r3, r3, r1
	eor	r3, r3, r5
	vmov	r5, s16
	eor	r5, r5, r1
	eor	r5, r5, r4
	eor	r5, r5, r2
	str	r1, [lr, #936]
	eor	fp, r1, fp
	vmov	r1, s9
	eor	r1, r1, fp
	str	r1, [lr, #800]
	eor	r3, r3, r0
	eor	fp, r0, fp
	vmov	r0, s6
	eor	r3, r3, r0
	vmov	r0, s8
	eor	r3, r3, r0
	vmov	r0, s13
	str	r5, [lr, #776]
	str	r3, [lr, #780]
	eor	r0, r0, fp
	vmov	r1, s4
	eor	r0, r0, r1
	str	r0, [lr, #784]
	vmov	r0, s11
	eor	r0, r0, fp
	str	r0, [lr, #812]
	vmov	r0, s3
	eor	r0, r0, fp
	eor	r0, r0, r6
	str	r0, [lr, #820]
	add	lr, lr, #64
	vmov	r3, s0
	cmp	lr, r3
	bne	.L40
	vmov	ip, s26
	mov	r9, ip
.L41:
	ldr	r1, [r9, #1156]
	ldr	r2, [r9, #1160]
	ldr	r3, [r9, #1164]
	ldr	r4, [r9, #1168]
	ldr	r0, [r9, #1212]
	ldr	r6, [r9, #1176]
	ldr	r8, [r9, #1184]
	ldr	r10, [r9, #1188]
	ldr	fp, [r9, #1192]
	ldr	ip, [r9, #1196]
	ldr	lr, [r9, #1200]
	ldr	r5, [r9, #1204]
	vmov	s5, r10
	vmov	s2, ip
	vmov	s4, r4
	ldr	ip, [r9, #1068]
	vmov	s6, r0
	ldr	r4, [r9, #1076]
	ldr	r7, [r9, #1080]
	ldr	r10, [r9, #1084]
	vmov	s1, r8
	eor	r10, r10, r0
	vmov	s3, ip
	ldr	r8, [r9, #1208]
	ldr	ip, [r9, #1072]
	vmov	s11, r8
	eor	r7, r8, r7
	eor	r5, r4, r5
	eor	lr, lr, ip
	str	r10, [r9, #1212]
	str	r7, [r9, #1208]
	vmov	s16, lr
	eor	r0, ip, r10
	ldr	r4, [r9, #1052]
	vmov	s8, r10
	vmov	s7, r0
	str	lr, [r9, #1200]
	ldr	ip, [r9, #1028]
	vmov	s10, r4
	ldr	r0, [r9, #1036]
	vmov	s14, r6
	eor	r0, r3, r0
	eor	r1, r1, ip
	str	r5, [r9, #1204]
	ldr	r10, [r9, #1044]
	vmov	s15, r0
	str	r0, [r9, #1164]
	vmov	s9, r10
	ldr	r4, [r9, #1064]
	ldr	r10, [r9, #1048]
	eor	r5, r0, r5
	eor	r4, fp, r4
	str	r1, [r9, #1156]
	eor	r10, r6, r10
	str	r10, [r9, #1176]
	str	r4, [r9, #1192]
	eor	ip, ip, r4
	eor	r8, r2, r4
	vmov	s12, r8
	eor	fp, fp, r7
	eor	fp, fp, r10
	vmov	s13, fp
	vmov	fp, s5
	ldr	r8, [r9, #1032]
	eor	r6, fp, r0
	eor	r6, r6, lr
	vmov	lr, s10
	ldr	r0, [r9, #1180]
	eor	r2, r2, r8
	eor	r0, r0, lr
	eor	r8, r7, r1
	vmov	s5, r7
	vmov	r7, s3
	eor	r6, r6, r2
	str	r2, [r9, #1160]
	eor	r1, r0, r1
	eor	lr, lr, r8
	str	r0, [r9, #1180]
	eor	r6, r6, r1
	vmov	s17, r1
	ldr	r1, [r9, #1060]
	str	r6, [r9, #1060]
	eor	fp, fp, r1
	str	fp, [r9, #1188]
	ldr	r6, [r9, #1040]
	vmov	r1, s4
	eor	r6, r1, r6
	str	r6, [r9, #1168]
	eor	r3, r3, r6
	vmov	r1, s8
	eor	r3, r3, r1
	vmov	s18, r3
	vmov	r3, s2
	eor	r1, r7, r3
	eor	r3, r3, r6
	eor	r7, r7, r3
	eor	r6, r6, r0
	eor	r0, r0, fp
	vmov	s10, r0
	eor	r0, r10, r3
	str	r1, [r9, #1196]
	vmov	s2, r6
	eor	r1, r5, r2
	eor	r0, r0, r8
	eor	r8, r4, r8
	ldr	r6, [r9, #1024]
	eor	r4, r10, r5
	str	r0, [r9, #1068]
	eor	ip, ip, r7
	vmov	s20, r4
	ldr	r0, [r9, #1152]
	vmov	r3, s8
	eor	r2, r2, r4
	eor	r0, r6, r0
	eor	r3, r0, r3
	vmov	s3, r3
	ldr	r3, [r9, #1076]
	eor	r6, r6, fp
	str	r0, [r9, #1152]
	eor	r3, r3, r10
	vmov	r10, s18
	vmov	s19, r6
	eor	r3, r3, r7
	eor	r3, r3, r8
	eor	r8, fp, r8
	eor	r10, r10, r8
	vmov	r6, s16
	str	r10, [r9, #1036]
	vmov	fp, s5
	vmov	r10, s9
	vmov	s18, r8
	vmov	r8, s1
	vmov	s8, r3
	eor	r3, r10, fp
	eor	r3, r3, r0
	eor	r0, r8, r0
	eor	r0, r0, r6
	eor	r0, r0, r4
	ldr	r4, [r9, #1056]
	str	r0, [r9, #1056]
	eor	r8, r8, r4
	eor	r6, r8, r6
	eor	ip, ip, r6
	eor	lr, lr, r6
	eor	lr, lr, r2
	str	lr, [r9, #1052]
	str	r8, [r9, #1184]
	vmov	r0, s14
	vmov	r4, s15
	eor	r4, r4, r6
	eor	r0, r0, r8
	eor	r0, r0, fp
	eor	r8, r8, r7
	eor	r0, r0, r5
	vmov	r5, s11
	eor	r3, r3, r8
	vmov	r6, s10
	eor	ip, ip, r6
	eor	r5, r5, r4
	eor	r3, r3, r1
	str	r3, [r9, #1044]
	eor	ip, ip, r1
	str	ip, [r9, #1028]
	ldr	r3, [r9, #1172]
	vmov	r1, s19
	eor	r3, r3, r10
	str	r3, [r9, #1172]
	vmov	r10, s3
	eor	r1, r1, r3
	eor	r1, r1, r7
	vmov	r7, s20
	eor	r1, r1, r7
	vmov	r7, s2
	eor	r5, r5, r7
	str	r5, [r9, #1080]
	vmov	r5, s6
	eor	r5, r5, r3
	str	r1, [r9, #1024]
	eor	r5, r5, r6
	eor	r5, r5, r2
	vmov	r2, s17
	str	r5, [r9, #1084]
	vmov	r1, s7
	eor	r1, r1, r3
	eor	r1, r1, r8
	eor	r3, r3, r10
	eor	r1, r1, r2
	str	r1, [r9, #1072]
	vmov	r1, s4
	eor	r1, r1, r3
	eor	r10, r10, r6
	eor	r0, r0, r10
	str	r0, [r9, #1048]
	vmov	r0, s13
	vmov	r2, s18
	eor	r0, r0, r3
	eor	r0, r0, r7
	str	r0, [r9, #1064]
	eor	r1, r1, r2
	eor	r1, r1, r4
	str	r1, [r9, #1040]
	vmov	r1, s8
	eor	r1, r1, r10
	str	r1, [r9, #1076]
	vmov	r1, s12
	eor	r1, r1, r3
	eor	r1, r1, r8
	str	r1, [r9, #1032]
	add	r9, r9, #64
	vmov	r3, s0
	cmp	r9, r3
	bne	.L41
	vmov	ip, s26
	mov	r8, ip
	vmov	s25, ip
.L42:
	ldr	r0, [r8, #1292]
	ldr	r1, [r8, #1296]
	ldr	r7, [r8, #1436]
	ldr	r2, [r8, #1440]
	ldr	r4, [r8, #1308]
	ldr	r5, [r8, #1312]
	ldr	r6, [r8, #1316]
	eor	r5, r2, r5
	ldr	lr, [r8, #1340]
	eor	r4, r7, r4
	vmov	s3, r0
	str	r4, [r8, #1436]
	vmov	s4, lr
	vmov	s9, r7
	ldr	r10, [r8, #1328]
	ldr	fp, [r8, #1332]
	vmov	s1, r6
	ldr	r9, [r8, #1324]
	ldr	ip, [r8, #1464]
	ldr	r7, [r8, #1280]
	ldr	r3, [r8, #1456]
	ldr	r6, [r8, #1416]
	vmov	s8, r4
	eor	r3, r3, r10
	vmov	s2, r6
	ldr	r6, [r8, #1428]
	ldr	lr, [r8, #1432]
	str	r3, [r8, #1456]
	vmov	s5, r6
	str	r5, [r8, #1440]
	eor	r10, r10, r5
	ldr	r6, [r8, #1448]
	ldr	r0, [r8, #1424]
	vmov	s6, r6
	eor	r1, r0, r1
	vmov	s7, lr
	ldr	r6, [r8, #1452]
	ldr	lr, [r8, #1460]
	eor	r6, r6, r9
	eor	fp, fp, lr
	eor	r10, r10, fp
	str	r1, [r8, #1424]
	str	fp, [r8, #1460]
	vmov	s11, fp
	vmov	s10, lr
	vmov	s13, r6
	eor	r4, r9, r1
	vmov	lr, s7
	str	r6, [r8, #1452]
	ldr	r9, [r8, #1336]
	ldr	fp, [r8, #1304]
	vmov	r6, s5
	eor	fp, lr, fp
	eor	r4, r4, fp
	eor	r9, r9, ip
	vmov	s14, r9
	str	fp, [r8, #1432]
	str	r9, [r8, #1464]
	vmov	s12, r4
	ldr	r4, [r8, #1408]
	ldr	lr, [r8, #1412]
	ldr	r9, [r8, #1300]
	eor	r4, r7, r4
	eor	r2, r2, r4
	vmov	s17, r2
	str	r4, [r8, #1408]
	eor	r9, r6, r9
	eor	r7, r7, r1
	eor	r2, fp, r9
	eor	r7, r7, r2
	str	r9, [r8, #1428]
	eor	fp, r3, fp
	eor	r10, r10, r9
	vmov	s18, fp
	vmov	s21, r7
	ldr	fp, [r8, #1420]
	ldr	r7, [r8, #1284]
	vmov	s15, r10
	eor	r10, lr, r1
	vmov	s16, r10
	ldr	r10, [r8, #1468]
	vmov	lr, s4
	eor	r10, r10, lr
	eor	r1, r1, r10
	vmov	lr, s3
	str	r10, [r8, #1468]
	eor	r10, r4, r10
	eor	fp, fp, lr
	str	fp, [r8, #1420]
	eor	r5, fp, r5
	eor	r3, r5, r3
	eor	r0, r0, r3
	vmov	s19, r0
	vmov	s20, r10
	vmov	r10, s13
	vmov	s13, fp
	eor	ip, ip, r3
	vmov	r0, s14
	eor	r4, r4, r10
	eor	r2, r0, r2
	vmov	s5, r2
	eor	r6, r6, r4
	vmov	s23, r6
	ldr	r2, [r8, #1412]
	vmov	r6, s15
	eor	r2, r2, r7
	vmov	r7, s2
	eor	r10, r2, r10
	str	r2, [r8, #1412]
	eor	fp, r7, r5
	eor	fp, fp, r9
	eor	fp, fp, r1
	eor	r5, r0, r5
	eor	r0, r0, r2
	vmov	s14, r0
	vmov	r9, s9
	vmov	s9, fp
	eor	r9, r9, r0
	eor	r9, r9, r3
	vmov	fp, s1
	eor	r2, fp, r2
	vmov	s22, r5
	vmov	r0, s8
	eor	r5, r0, r1
	eor	ip, ip, r5
	eor	r6, r6, r5
	eor	r6, r6, r10
	str	r6, [r8, #1328]
	ldr	r6, [r8, #1288]
	eor	r5, r4, r5
	eor	r7, r7, r6
	eor	r0, r0, r7
	eor	r3, r3, r0
	vmov	r6, s11
	eor	r2, r2, r3
	str	r7, [r8, #1416]
	eor	lr, lr, r7
	eor	lr, lr, r1
	vmov	r1, s23
	str	ip, [r8, #1336]
	str	r2, [r8, #1316]
	vmov	r2, s4
	eor	r2, r2, r0
	ldr	r0, [r8, #1444]
	eor	r0, r0, fp
	eor	fp, r6, r7
	str	r0, [r8, #1444]
	eor	r1, r1, fp
	vmov	r7, s22
	eor	r1, r1, r7
	eor	r6, r6, r0
	str	r1, [r8, #1300]
	vmov	r1, s7
	eor	r9, r9, fp
	eor	r1, r1, r6
	eor	r1, r1, r7
	str	r9, [r8, #1308]
	vmov	r9, s18
	vmov	r7, s16
	eor	r7, r7, r6
	eor	r7, r7, r3
	vmov	r3, s13
	eor	r3, r3, r6
	vmov	r6, s17
	eor	r2, r2, r3
	eor	r6, r6, r3
	eor	r6, r6, r9
	str	r6, [r8, #1312]
	vmov	r6, s21
	eor	r6, r6, r3
	vmov	r3, s5
	eor	r2, r2, r3
	eor	r6, r6, r10
	str	r2, [r8, #1340]
	vmov	r2, s6
	str	r6, [r8, #1280]
	eor	r3, r2, r3
	eor	r3, r3, r5
	ldr	r6, [r8, #1320]
	str	r3, [r8, #1320]
	vmov	r3, s14
	eor	r2, r2, r6
	eor	r4, r2, r4
	str	r2, [r8, #1448]
	eor	r2, r2, r3
	vmov	r3, s20
	eor	r0, r0, r2
	eor	r1, r1, r3
	eor	r7, r7, r4
	eor	lr, lr, r0
	str	r1, [r8, #1304]
	vmov	r1, s12
	eor	r1, r1, r2
	vmov	r2, s10
	eor	r2, r2, r0
	str	r1, [r8, #1324]
	eor	r2, r2, r5
	str	r7, [r8, #1284]
	vmov	r1, s9
	eor	r2, r2, r9
	eor	r1, r1, r4
	str	lr, [r8, #1292]
	str	r1, [r8, #1288]
	str	r2, [r8, #1332]
	vmov	r1, s19
	eor	r1, r1, r0
	eor	r1, r1, r3
	str	r1, [r8, #1296]
	add	r8, r8, #64
	vmov	r3, s0
	cmp	r8, r3
	bne	.L42
	vmov	ip, s25
	mov	lr, ip
	vmov	s29, ip
.L43:
	ldr	r0, [lr, #1552]
	ldr	r1, [lr, #1556]
	ldr	r2, [lr, #1560]
	ldr	r3, [lr, #1564]
	ldr	r4, [lr, #1568]
	ldr	r5, [lr, #1572]
	ldr	r6, [lr, #1576]
	ldr	r7, [lr, #1580]
	ldr	r8, [lr, #1584]
	ldr	r9, [lr, #1588]
	ldr	r10, [lr, #1592]
	ldr	fp, [lr, #1596]
	vmov	s1, r9
	vmov	s2, r5
	vmov	s3, r8
	ldr	ip, [lr, #1692]
	ldr	r9, [lr, #1696]
	eor	ip, ip, r3
	eor	r9, r4, r9
	ldr	r8, [lr, #1708]
	vmov	s4, r0
	eor	r8, r7, r8
	ldr	r5, [lr, #1704]
	ldr	r0, [lr, #1720]
	eor	r5, r5, r6
	eor	r0, r10, r0
	vmov	s5, r1
	ldr	r1, [lr, #1724]
	ldr	r10, [lr, #1688]
	eor	r1, fp, r1
	eor	r10, r10, r2
	str	r9, [lr, #1696]
	str	r8, [lr, #1708]
	ldr	r4, [lr, #1684]
	vmov	fp, s5
	eor	r4, fp, r4
	str	r0, [lr, #1720]
	str	ip, [lr, #1692]
	ldr	r7, [lr, #1548]
	ldr	r3, [lr, #1680]
	vmov	r6, s4
	eor	r3, r6, r3
	str	r1, [lr, #1724]
	str	r10, [lr, #1688]
	eor	fp, r3, r1
	vmov	s6, r1
	str	r4, [lr, #1684]
	str	r5, [lr, #1704]
	vmov	r2, s3
	ldr	r6, [lr, #1712]
	str	r3, [lr, #1680]
	eor	r6, r2, r6
	ldr	r2, [lr, #1540]
	ldr	r1, [lr, #1544]
	vmov	s7, r2
	str	r6, [lr, #1712]
	vmov	s8, r6
	ldr	r2, [lr, #1700]
	vmov	r6, s2
	eor	r2, r2, r6
	eor	r6, r9, r5
	vmov	s9, r9
	eor	r9, r4, r8
	eor	r6, r6, fp
	eor	r6, r6, r9
	eor	r6, r6, r1
	vmov	s10, r9
	str	r6, [lr, #1544]
	eor	r5, r2, r5
	str	r2, [lr, #1700]
	vmov	r6, s1
	ldr	r9, [lr, #1716]
	vmov	s11, r4
	eor	r9, r6, r9
	eor	r6, r4, r10
	eor	r4, r3, ip
	vmov	s12, r10
	vmov	s13, r4
	ldr	r4, [lr, #1672]
	ldr	r10, [lr, #1676]
	eor	r1, r1, r4
	eor	ip, r1, ip
	vmov	s14, ip
	eor	ip, r0, r5
	eor	ip, ip, fp
	eor	ip, ip, r7
	eor	r7, r7, r10
	eor	r3, r3, r2
	str	r1, [lr, #1672]
	eor	r2, r7, r2
	str	r9, [lr, #1716]
	ldr	r4, [lr, #1536]
	eor	r1, r1, r7
	str	r7, [lr, #1676]
	str	ip, [lr, #1548]
	vmov	fp, s8
	eor	r10, r8, r9
	vmov	s15, r2
	eor	r2, r6, r10
	eor	r2, r2, r3
	eor	r2, r2, r4
	str	r2, [lr, #1536]
	ldr	r2, [lr, #1664]
	vmov	s16, r6
	eor	r2, r2, r4
	eor	ip, r7, fp
	str	r2, [lr, #1664]
	vmov	r4, s9
	vmov	s17, r8
	vmov	r6, s13
	eor	r8, r4, r6
	eor	fp, fp, r8
	eor	fp, fp, r5
	eor	r4, r4, ip
	eor	r7, r7, r8
	ldr	r6, [lr, #1592]
	eor	fp, fp, r10
	eor	r7, r7, r6
	vmov	r6, s12
	str	r7, [lr, #1592]
	vmov	r7, s7
	eor	fp, fp, r7
	str	fp, [lr, #1540]
	ldr	fp, [lr, #1668]
	eor	r10, r6, r10
	eor	r7, r7, fp
	eor	r5, r7, r5
	eor	fp, r2, r10
	eor	fp, fp, r4
	eor	ip, ip, r5
	vmov	s7, r5
	ldr	r5, [lr, #1568]
	str	r7, [lr, #1668]
	eor	fp, fp, r5
	str	fp, [lr, #1568]
	eor	r5, r7, r8
	vmov	fp, s10
	eor	r7, r7, r0
	eor	r4, r9, r4
	eor	r0, r0, r8
	eor	r0, r2, r0
	eor	r4, r4, r7
	eor	r7, r6, r7
	eor	r2, r2, r6
	eor	r7, r7, r3
	ldr	r3, [lr, #1580]
	eor	r1, r1, r0
	eor	r7, r7, r3
	vmov	r3, s6
	eor	r3, r3, r0
	eor	r5, r5, fp
	vmov	r0, s3
	eor	r5, r5, r0
	str	r5, [lr, #1584]
	vmov	r0, s11
	eor	r0, r0, r3
	eor	r1, r1, r10
	str	r7, [lr, #1580]
	eor	r9, r9, r3
	eor	r0, r0, ip
	vmov	r5, s4
	eor	r0, r0, r5
	str	r0, [lr, #1552]
	vmov	r0, s17
	eor	r2, r2, r0
	vmov	r5, s13
	eor	r2, r2, r5
	vmov	r5, s7
	eor	r2, r2, r5
	vmov	r5, s15
	ldr	r6, [lr, #1560]
	eor	r9, r9, r5
	eor	r9, r9, r6
	vmov	r6, s5
	eor	r1, r1, r6
	str	r1, [lr, #1556]
	vmov	r1, s1
	eor	r2, r2, r1
	vmov	r1, s16
	str	r2, [lr, #1588]
	vmov	r2, s14
	eor	r3, r1, r3
	eor	r1, r1, r2
	eor	r0, r0, r2
	str	r9, [lr, #1560]
	eor	r0, r0, ip
	vmov	r2, s2
	eor	r0, r0, r2
	str	r0, [lr, #1572]
	ldr	r0, [lr, #1576]
	eor	r5, r5, r1
	eor	r3, r3, r0
	ldr	r0, [lr, #1564]
	eor	r4, r4, r1
	eor	r4, r4, r0
	ldr	r0, [lr, #1596]
	str	r3, [lr, #1576]
	eor	r5, r5, r0
	str	r4, [lr, #1564]
	str	r5, [lr, #1596]
	add	lr, lr, #64
	vmov	r3, s0
	cmp	lr, r3
	bne	.L43
	vmov	ip, s29
	mov	r7, ip
	vmov	s23, ip
.L44:
	ldr	r6, [r7, #1816]
	ldr	r8, [r7, #1820]
	ldr	r9, [r7, #1824]
	ldr	r10, [r7, #1828]
	ldr	fp, [r7, #1832]
	ldr	ip, [r7, #1836]
	ldr	lr, [r7, #1840]
	ldr	r3, [r7, #1804]
	ldr	r4, [r7, #1808]
	ldr	r5, [r7, #1812]
	vmov	s1, r8
	vmov	s3, r6
	vmov	s6, r4
	vmov	s4, r3
	vmov	s2, r5
	vmov	s5, lr
	ldr	lr, [r7, #1956]
	ldr	r4, [r7, #1960]
	eor	lr, r10, lr
	vmov	s7, r9
	eor	r4, r4, fp
	ldr	r9, [r7, #1964]
	ldr	r3, [r7, #1968]
	ldr	r0, [r7, #1972]
	ldr	r1, [r7, #1976]
	ldr	r2, [r7, #1980]
	ldr	r8, [r7, #1844]
	ldr	r5, [r7, #1848]
	ldr	r6, [r7, #1852]
	eor	r0, r8, r0
	eor	r2, r6, r2
	eor	r1, r5, r1
	ldr	r6, [r7, #1800]
	eor	r9, ip, r9
	vmov	s9, r6
	vmov	s8, r2
	str	r2, [r7, #1980]
	ldr	r2, [r7, #1944]
	str	r0, [r7, #1972]
	str	lr, [r7, #1956]
	ldr	r8, [r7, #1796]
	str	r9, [r7, #1964]
	str	r1, [r7, #1976]
	ldr	r5, [r7, #1936]
	ldr	r10, [r7, #1940]
	str	r4, [r7, #1960]
	vmov	fp, s7
	ldr	r6, [r7, #1952]
	vmov	s19, r0
	eor	r6, fp, r6
	eor	fp, r6, r9
	vmov	s10, fp
	vmov	fp, s6
	eor	r5, fp, r5
	str	r6, [r7, #1952]
	vmov	s11, r6
	vmov	r6, s5
	eor	r3, r6, r3
	ldr	fp, [r7, #1932]
	vmov	r6, s4
	eor	fp, r6, fp
	eor	r6, lr, r3
	vmov	s12, r6
	vmov	r6, s3
	eor	r2, r2, r6
	ldr	r6, [r7, #1924]
	str	r5, [r7, #1936]
	eor	r6, r6, r8
	str	r3, [r7, #1968]
	eor	r8, r5, lr
	eor	lr, r2, lr
	str	r2, [r7, #1944]
	eor	r2, r2, r9
	vmov	s14, lr
	eor	lr, r6, r9
	eor	r9, r4, r9
	eor	lr, lr, r0
	str	fp, [r7, #1932]
	vmov	s13, fp
	ldr	fp, [r7, #1928]
	str	r6, [r7, #1924]
	eor	r3, r6, r3
	vmov	s15, lr
	eor	r4, r4, r8
	eor	r6, r6, r2
	eor	lr, r1, r4
	eor	lr, lr, r6
	eor	lr, lr, ip
	vmov	ip, s2
	eor	r10, ip, r10
	str	lr, [r7, #1836]
	vmov	lr, s9
	eor	fp, lr, fp
	vmov	s18, r2
	str	r10, [r7, #1940]
	ldr	lr, [r7, #1920]
	str	fp, [r7, #1928]
	vmov	s16, r5
	vmov	ip, s8
	eor	r5, r1, ip
	eor	ip, r10, r0
	vmov	s17, r10
	eor	r10, r3, ip
	eor	ip, r8, ip
	eor	ip, ip, r6
	vmov	r6, s13
	vmov	r2, s11
	eor	r0, r6, r2
	eor	r6, fp, r6
	eor	r8, r0, r8
	vmov	r2, s12
	eor	fp, fp, r0
	eor	r1, r1, fp
	eor	r2, r2, r0
	eor	r6, r5, r6
	eor	r8, r8, r5
	eor	r10, r10, r1
	vmov	s12, r1
	vmov	r1, s1
	eor	r10, r10, r1
	str	r10, [r7, #1820]
	ldr	r10, [r7, #1948]
	eor	r10, r10, r1
	eor	r3, r10, r3
	eor	fp, r3, fp
	eor	r3, r4, r3
	eor	fp, fp, r9
	ldr	r1, [r7, #1828]
	str	r10, [r7, #1948]
	eor	fp, fp, r1
	str	fp, [r7, #1828]
	vmov	r1, s4
	eor	r4, r4, r6
	eor	r4, r4, r1
	ldr	r1, [r7, #1792]
	str	r4, [r7, #1804]
	eor	lr, lr, r1
	eor	ip, ip, r1
	str	lr, [r7, #1920]
	eor	r5, lr, r5
	vmov	r1, s19
	eor	lr, lr, r1
	vmov	r1, s10
	eor	r1, r1, lr
	str	ip, [r7, #1792]
	eor	r8, r8, lr
	vmov	fp, s3
	vmov	r4, s18
	eor	lr, r4, lr
	eor	r8, r8, fp
	str	r8, [r7, #1816]
	eor	r1, r1, r3
	vmov	r8, s7
	eor	r2, r2, lr
	eor	r2, r2, r8
	str	r2, [r7, #1824]
	ldr	r2, [r7, #1796]
	eor	r4, r4, r5
	eor	r1, r1, r2
	str	r1, [r7, #1796]
	vmov	r1, s16
	eor	r2, r1, r0
	eor	r0, r0, r3
	vmov	r8, s8
	eor	r8, r8, r2
	vmov	r2, s6
	eor	r0, r0, r5
	eor	r0, r0, r2
	str	r0, [r7, #1808]
	eor	r3, lr, r3
	ldr	r0, [r7, #1844]
	vmov	r2, s17
	eor	r3, r3, r0
	eor	r0, r10, r8
	eor	r10, r2, r10
	str	r3, [r7, #1844]
	eor	r2, r2, r8
	eor	lr, r10, lr
	vmov	r3, s12
	eor	lr, lr, r3
	vmov	r3, s2
	eor	lr, lr, r3
	eor	r2, r2, r9
	vmov	r3, s9
	eor	r2, r2, r3
	str	r2, [r7, #1800]
	ldr	r2, [r7, #1848]
	str	lr, [r7, #1812]
	eor	r0, r0, r2
	str	r0, [r7, #1848]
	vmov	r0, s11
	eor	r0, r0, r10
	eor	r1, r1, r0
	vmov	r0, s14
	eor	r0, r0, r10
	vmov	r2, s15
	eor	r2, r2, r1
	eor	r4, r4, r1
	vmov	r1, s5
	eor	r2, r2, r1
	ldr	r1, [r7, #1832]
	eor	r0, r0, r6
	eor	r4, r4, r1
	ldr	r1, [r7, #1852]
	str	r2, [r7, #1840]
	eor	r0, r0, r1
	str	r4, [r7, #1832]
	str	r0, [r7, #1852]
	adds	r7, r7, #64
	vmov	r3, s0
	cmp	r7, r3
	bne	.L44
	vmov	ip, s23
	add	r8, ip, #2048
	add	r3, ip, #2176
	vmov	s24, r3
	vmov	s25, ip
.L45:
	ldr	r5, [r8, #20]
	ldr	r6, [r8, #24]
	ldr	r7, [r8, #28]
	ldr	r9, [r8, #32]
	ldr	r10, [r8, #36]
	ldr	fp, [r8, #40]
	ldr	ip, [r8, #44]
	ldr	lr, [r8, #48]
	ldr	r0, [r8, #176]
	ldr	r1, [r8, #180]
	ldr	r2, [r8, #184]
	ldr	r3, [r8, #188]
	eor	lr, r0, lr
	vmov	s7, r5
	vmov	s0, ip
	vmov	s3, r2
	vmov	s6, r3
	vmov	s1, fp
	vmov	s5, r0
	str	lr, [r8, #176]
	ldr	r5, [r8, #8]
	ldr	fp, [r8, #12]
	ldr	r4, [r8, #16]
	vmov	s2, r7
	ldr	r3, [r8, #160]
	ldr	r7, [r8, #164]
	ldr	r2, [r8, #132]
	vmov	s8, fp
	eor	r9, r3, r9
	str	r9, [r8, #160]
	eor	r7, r7, r10
	vmov	s4, r2
	eor	fp, r10, r9
	eor	fp, fp, lr
	ldr	r2, [r8, #136]
	ldr	r0, [r8, #152]
	vmov	s9, fp
	eor	r2, r2, r5
	str	r2, [r8, #136]
	ldr	r10, [r8, #0]
	eor	fp, r4, r7
	str	r7, [r8, #164]
	vmov	s10, fp
	ldr	fp, [r8, #148]
	eor	r6, r0, r6
	str	r6, [r8, #152]
	eor	lr, r6, lr
	ldr	ip, [r8, #52]
	ldr	r4, [r8, #60]
	eor	r1, r1, ip
	eor	r3, r3, r1
	vmov	s11, r3
	vmov	r3, s7
	eor	fp, fp, r3
	str	fp, [r8, #148]
	eor	r6, r6, fp
	vmov	s12, r6
	eor	r0, r0, fp
	eor	fp, r1, fp
	vmov	r6, s6
	eor	r4, r6, r4
	str	r1, [r8, #180]
	eor	r6, r6, lr
	vmov	s14, r6
	str	r4, [r8, #188]
	vmov	s15, r4
	ldr	r6, [r8, #156]
	eor	r1, r1, r9
	eor	r9, r9, r4
	vmov	s13, r9
	vmov	r9, s5
	eor	r9, r9, r4
	eor	r9, r9, fp
	vmov	s5, r9
	ldr	r9, [r8, #56]
	vmov	r4, s2
	eor	r6, r6, r4
	eor	fp, r7, fp
	eor	r4, r4, r2
	vmov	s6, fp
	vmov	fp, s3
	eor	r9, r9, fp
	vmov	s2, r4
	str	r9, [r8, #184]
	vmov	s16, r9
	ldr	r4, [r8, #140]
	vmov	r9, s8
	vmov	s3, r6
	eor	r4, r4, r9
	eor	ip, r9, r6
	eor	fp, fp, r4
	eor	r9, lr, r1
	str	r4, [r8, #140]
	str	r6, [r8, #156]
	vmov	s8, r9
	ldr	r6, [r8, #168]
	vmov	r9, s1
	eor	r6, r6, r9
	eor	fp, fp, r6
	eor	lr, r6, lr
	eor	r5, r5, r6
	vmov	s17, r5
	eor	ip, ip, r6
	vmov	s7, ip
	ldr	ip, [r8, #52]
	eor	r5, r4, lr
	eor	r4, r4, r2
	str	r6, [r8, #168]
	eor	r0, r0, r4
	vmov	s18, r5
	ldr	r6, [r8, #128]
	vmov	r5, s4
	eor	r6, r6, r10
	str	r6, [r8, #128]
	eor	ip, ip, r6
	eor	ip, ip, lr
	eor	r2, r5, r2
	eor	r3, r3, r6
	vmov	s19, ip
	eor	r3, r3, r1
	eor	r7, r7, r6
	ldr	ip, [r8, #16]
	eor	r2, r2, r1
	ldr	r6, [r8, #144]
	eor	r2, r2, r7
	vmov	s1, r3
	ldr	r3, [r8, #172]
	eor	r6, r6, ip
	str	r6, [r8, #144]
	vmov	ip, s8
	eor	ip, r6, ip
	vmov	s8, ip
	eor	r10, r10, r4
	vmov	ip, s3
	eor	r6, ip, r6
	eor	r1, r6, r1
	eor	fp, fp, r1
	str	fp, [r8, #56]
	vmov	fp, s16
	eor	r9, r9, fp
	eor	r9, r9, r7
	eor	r9, r9, r1
	eor	r0, r0, r1
	vmov	r1, s15
	eor	r7, r1, r7
	vmov	r1, s12
	eor	r9, r9, r1
	str	r9, [r8, #40]
	vmov	r9, s0
	eor	r3, r9, r3
	eor	ip, ip, r3
	str	r3, [r8, #172]
	eor	r3, r3, r6
	ldr	r6, [r8, #4]
	eor	r2, r2, r3
	eor	r2, r2, lr
	eor	r5, r5, r6
	str	r2, [r8, #4]
	str	r5, [r8, #132]
	vmov	r2, s14
	eor	ip, r4, ip
	vmov	r6, s6
	vmov	r4, s7
	eor	r2, r2, ip
	eor	r2, r2, r6
	str	r2, [r8, #60]
	eor	r2, fp, r5
	eor	r4, r4, r2
	eor	r4, r4, r7
	eor	fp, fp, r7
	eor	r4, r4, r1
	eor	ip, r2, ip
	eor	r0, r0, fp
	vmov	r1, s1
	str	r0, [r8, #24]
	vmov	r0, s11
	str	r4, [r8, #12]
	eor	r0, r0, fp
	eor	r9, r9, r5
	vmov	r4, s8
	eor	r1, r1, ip
	str	r1, [r8, #20]
	vmov	r1, s9
	eor	r1, r1, ip
	str	r1, [r8, #36]
	vmov	r1, s18
	eor	r0, r0, r1
	str	r0, [r8, #32]
	vmov	r0, s2
	eor	r0, r0, r2
	eor	r0, r0, r4
	str	r0, [r8, #28]
	vmov	r0, s10
	eor	r0, r0, r2
	eor	r2, r2, r3
	eor	r0, r0, r1
	vmov	r1, s17
	eor	r3, r5, r3
	eor	r10, r10, r3
	eor	r10, r10, r6
	eor	r1, r1, r3
	str	r10, [r8, #0]
	vmov	r3, s15
	eor	r9, r9, r3
	eor	r9, r9, r4
	str	r9, [r8, #44]
	vmov	r3, s5
	eor	r3, r3, r2
	str	r3, [r8, #48]
	vmov	r3, s19
	eor	r3, r3, r2
	vmov	r2, s13
	str	r3, [r8, #52]
	eor	r1, r1, r2
	eor	r0, r0, r2
	str	r1, [r8, #8]
	str	r0, [r8, #16]
	add	r8, r8, #64
	vmov	r3, s24
	cmp	r8, r3
	bne	.L45
	vmov	ip, s25
	add	r8, ip, #2304
	add	r3, ip, #2432
	vmov	s26, r3
	vmov	s27, ip
.L46:
	ldr	r9, [r8, #56]
	ldr	r10, [r8, #60]
	ldr	r3, [r8, #164]
	ldr	r5, [r8, #172]
	ldr	r6, [r8, #176]
	ldr	r7, [r8, #180]
	ldr	r0, [r8, #184]
	ldr	r1, [r8, #188]
	ldr	ip, [r8, #16]
	vmov	s4, r7
	vmov	s1, r3
	vmov	s0, ip
	eor	r9, r0, r9
	ldr	r3, [r8, #40]
	ldr	lr, [r8, #44]
	ldr	r4, [r8, #48]
	vmov	s2, r3
	eor	r1, r1, r10
	str	r1, [r8, #188]
	ldr	r7, [r8, #136]
	ldr	r3, [r8, #140]
	eor	r4, r6, r4
	ldr	r2, [r8, #160]
	vmov	s5, r3
	ldr	r3, [r8, #148]
	ldr	fp, [r8, #152]
	str	r4, [r8, #176]
	eor	r6, r6, r1
	eor	lr, r5, lr
	vmov	s6, r6
	vmov	s7, r3
	vmov	s3, fp
	ldr	r3, [r8, #8]
	ldr	r6, [r8, #4]
	vmov	s9, r9
	ldr	fp, [r8, #156]
	eor	r7, r7, r3
	str	r9, [r8, #184]
	vmov	r3, s4
	ldr	ip, [r8, #28]
	str	lr, [r8, #172]
	eor	ip, fp, ip
	eor	fp, fp, r7
	eor	lr, ip, lr
	eor	fp, fp, r4
	vmov	s8, fp
	str	r7, [r8, #136]
	eor	r0, r0, ip
	eor	fp, r2, r9
	vmov	r9, s5
	vmov	s5, r5
	str	ip, [r8, #156]
	vmov	s11, r0
	eor	ip, r9, ip
	vmov	r5, s1
	eor	ip, ip, r1
	ldr	r0, [r8, #52]
	eor	ip, ip, r7
	vmov	s10, ip
	eor	r0, r3, r0
	eor	fp, fp, r0
	ldr	ip, [r8, #36]
	vmov	s12, fp
	ldr	r2, [r8, #24]
	eor	ip, r5, ip
	ldr	fp, [r8, #12]
	vmov	r5, s3
	vmov	r3, s2
	eor	r2, r5, r2
	eor	r5, r5, r7
	eor	r9, r9, fp
	ldr	fp, [r8, #168]
	str	r2, [r8, #152]
	str	r9, [r8, #140]
	str	r0, [r8, #180]
	eor	fp, fp, r3
	vmov	s3, r0
	str	fp, [r8, #168]
	str	ip, [r8, #164]
	eor	r7, lr, r7
	eor	r3, r3, lr
	eor	r3, r3, r2
	vmov	s2, r3
	eor	r0, r9, r7
	eor	r9, r9, r1
	eor	r5, r5, r9
	eor	r10, fp, r2
	vmov	s14, r10
	vmov	s15, r0
	vmov	s13, r5
	eor	fp, fp, r9
	eor	r5, r4, r10
	ldr	r10, [r8, #144]
	eor	r9, r9, r5
	eor	r4, r4, r0
	vmov	s16, r4
	vmov	r0, s0
	eor	r10, r10, r0
	eor	r4, r6, ip
	eor	lr, r10, lr
	str	r10, [r8, #144]
	eor	r4, r4, r7
	vmov	r7, s3
	ldr	r3, [r8, #60]
	eor	r10, r10, r7
	eor	r3, r3, r7
	eor	r3, r3, r2
	ldr	r2, [r8, #160]
	ldr	r7, [r8, #32]
	vmov	s0, r10
	eor	r2, r2, r7
	str	r2, [r8, #160]
	eor	r7, r2, r10
	eor	r0, r0, r2
	eor	r5, r7, r5
	vmov	r10, s4
	eor	r4, r4, r5
	str	r4, [r8, #4]
	ldr	r4, [r8, #132]
	eor	r4, r4, r6
	str	r4, [r8, #132]
	vmov	r6, s5
	eor	r6, r6, r4
	eor	r6, r6, r1
	eor	r6, r6, r5
	str	r6, [r8, #44]
	vmov	r6, s6
	vmov	r1, s11
	eor	r1, r1, r7
	eor	r1, r1, fp
	ldr	r5, [r8, #20]
	str	r1, [r8, #56]
	vmov	r1, s7
	eor	r5, r1, r5
	str	r5, [r8, #148]
	eor	r6, r6, r5
	eor	ip, ip, r5
	ldr	r5, [r8, #8]
	eor	r5, r5, r2
	eor	r5, r5, r4
	vmov	r2, s9
	eor	r4, r2, r4
	eor	r5, r5, lr
	eor	r5, r5, fp
	str	r5, [r8, #8]
	eor	lr, r4, lr
	eor	r2, r2, ip
	vmov	fp, s1
	eor	r6, r6, lr
	vmov	r5, s8
	eor	r5, r5, r4
	eor	r5, r5, r7
	str	r6, [r8, #48]
	vmov	r6, s10
	str	r5, [r8, #28]
	eor	r3, r3, r2
	eor	fp, fp, r4
	eor	r1, r1, r4
	eor	r4, r4, ip
	eor	r0, r0, r4
	eor	r10, r10, lr
	eor	r0, r0, r9
	eor	r6, r6, r4
	vmov	r4, s0
	str	r0, [r8, #16]
	vmov	r0, s16
	eor	r3, r3, r0
	eor	fp, fp, r0
	vmov	r0, s15
	eor	r1, r1, r0
	str	r3, [r8, #60]
	ldr	r3, [r8, #0]
	str	fp, [r8, #36]
	eor	r4, r3, r4
	eor	r4, r4, ip
	eor	r4, r4, r0
	str	r4, [r8, #0]
	ldr	r0, [r8, #128]
	vmov	r4, s12
	eor	r0, r0, r3
	str	r0, [r8, #128]
	vmov	r3, s14
	eor	r3, r0, r3
	eor	r4, r4, r0
	eor	r0, r0, r7
	eor	r4, r4, r9
	eor	r1, r1, r0
	eor	r10, r10, r3
	str	r1, [r8, #20]
	eor	r2, r2, r0
	eor	r6, r6, r3
	str	r4, [r8, #32]
	vmov	r0, s13
	eor	r0, r0, r2
	str	r0, [r8, #24]
	str	r10, [r8, #52]
	vmov	r0, s2
	str	r6, [r8, #12]
	eor	r0, r0, r2
	str	r0, [r8, #40]
	add	r8, r8, #64
	vmov	r3, s26
	cmp	r8, r3
	bne	.L46
	vmov	ip, s27
	add	r8, ip, #2560
	add	r3, ip, #2688
	vmov	s23, r3
	vmov	s24, ip
.L47:
	ldr	r9, [r8, #172]
	ldr	r0, [r8, #16]
	ldr	r1, [r8, #20]
	ldr	r2, [r8, #24]
	ldr	r3, [r8, #28]
	ldr	r4, [r8, #32]
	ldr	r5, [r8, #36]
	ldr	r7, [r8, #44]
	ldr	fp, [r8, #56]
	ldr	r6, [r8, #184]
	vmov	s0, r0
	eor	r6, r6, fp
	eor	r7, r9, r7
	ldr	r10, [r8, #52]
	vmov	s1, r5
	str	r6, [r8, #184]
	vmov	s2, r10
	ldr	ip, [r8, #152]
	ldr	lr, [r8, #156]
	ldr	r0, [r8, #160]
	vmov	s6, r9
	eor	ip, ip, r2
	vmov	s11, ip
	eor	r3, lr, r3
	ldr	r5, [r8, #168]
	str	r3, [r8, #156]
	str	r7, [r8, #172]
	eor	r4, r0, r4
	vmov	s3, r5
	ldr	r5, [r8, #60]
	eor	lr, lr, r6
	ldr	fp, [r8, #0]
	str	r4, [r8, #160]
	ldr	r10, [r8, #176]
	vmov	s4, r5
	ldr	r9, [r8, #132]
	vmov	s9, fp
	ldr	r5, [r8, #148]
	str	ip, [r8, #152]
	vmov	s7, r9
	eor	r5, r5, r1
	ldr	r9, [r8, #136]
	vmov	s5, r4
	eor	lr, lr, r5
	ldr	r4, [r8, #12]
	vmov	s8, r9
	ldr	r9, [r8, #140]
	vmov	s12, lr
	eor	fp, r10, r6
	str	r5, [r8, #148]
	vmov	lr, s3
	vmov	s10, r6
	eor	r6, r9, ip
	eor	r1, r1, r7
	eor	r6, r6, r5
	eor	r9, r9, r4
	eor	r5, r3, r5
	vmov	ip, s4
	vmov	s15, r5
	str	r9, [r8, #140]
	eor	fp, fp, r5
	vmov	s13, fp
	ldr	fp, [r8, #40]
	vmov	r5, s2
	eor	fp, lr, fp
	eor	r3, r3, fp
	eor	r6, r6, r3
	vmov	s14, r6
	ldr	r6, [r8, #188]
	vmov	s16, r3
	eor	r6, r6, ip
	str	r6, [r8, #188]
	ldr	ip, [r8, #180]
	str	fp, [r8, #168]
	eor	r4, r7, r6
	eor	ip, ip, r5
	str	ip, [r8, #180]
	eor	r0, r0, ip
	eor	r0, r0, fp
	vmov	fp, s5
	eor	r5, fp, r3
	vmov	s17, r5
	eor	r2, r2, fp
	vmov	r5, s1
	vmov	s3, r0
	ldr	r3, [r8, #164]
	ldr	r0, [r8, #4]
	eor	r3, r3, r5
	eor	lr, lr, r3
	vmov	r5, s7
	vmov	s7, r3
	eor	r0, r5, r0
	eor	fp, r0, fp
	vmov	s5, fp
	eor	r6, r3, r6
	eor	r5, r5, r3
	str	r3, [r8, #164]
	ldr	r3, [r8, #48]
	str	r0, [r8, #132]
	eor	r10, r10, r3
	str	r10, [r8, #176]
	vmov	s18, r10
	vmov	r10, s0
	vmov	s0, r2
	vmov	r2, s6
	ldr	r3, [r8, #144]
	eor	r2, r2, fp
	eor	r2, r2, r6
	vmov	s19, r2
	eor	fp, ip, r9
	ldr	r2, [r8, #128]
	eor	r1, r1, fp
	eor	r3, r3, r10
	eor	ip, ip, r3
	vmov	s6, fp
	eor	lr, lr, ip
	vmov	fp, s15
	str	r3, [r8, #144]
	eor	r10, r10, r6
	eor	lr, lr, fp
	eor	fp, r7, ip
	vmov	s20, ip
	vmov	ip, s9
	eor	r2, r2, ip
	eor	r3, r3, r2
	eor	r5, r5, r2
	eor	r4, r4, r3
	vmov	ip, s11
	vmov	r3, s10
	str	r2, [r8, #128]
	eor	r2, r3, r2
	eor	r6, r2, r6
	vmov	r3, s3
	eor	r2, ip, r2
	eor	r1, r1, r2
	vmov	s3, r4
	eor	lr, lr, r2
	vmov	r4, s18
	vmov	r2, s14
	str	lr, [r8, #40]
	eor	r3, r3, r6
	eor	r2, r2, r6
	vmov	lr, s3
	eor	ip, ip, r4
	str	r2, [r8, #12]
	eor	r4, r4, r9
	eor	r9, r9, ip
	eor	r5, r5, r9
	eor	r5, r5, fp
	vmov	r2, s17
	eor	r5, r5, r2
	eor	r7, r7, r9
	str	r5, [r8, #4]
	eor	r10, r10, r9
	eor	r3, r3, r7
	vmov	r9, s19
	vmov	r5, s13
	str	r3, [r8, #32]
	vmov	r3, s20
	eor	fp, r0, fp
	eor	r5, r5, fp
	str	r5, [r8, #48]
	vmov	r5, s2
	eor	r5, r5, r0
	vmov	r0, s16
	eor	r5, r5, ip
	eor	ip, ip, r3
	eor	r5, r5, r0
	eor	r5, r5, lr
	eor	r9, r9, ip
	str	r9, [r8, #44]
	vmov	r9, s5
	str	r5, [r8, #52]
	ldr	r5, [r8, #56]
	eor	r0, r0, r9
	eor	r5, r5, r3
	eor	r5, r5, r2
	vmov	r2, s10
	vmov	r3, s8
	eor	r2, r2, r0
	eor	r5, r5, r4
	eor	r0, r3, r0
	str	r5, [r8, #56]
	eor	r10, r10, r2
	str	r10, [r8, #16]
	eor	r0, r0, lr
	ldr	r5, [r8, #8]
	str	r0, [r8, #8]
	vmov	r0, s15
	eor	r3, r3, r5
	vmov	r10, s7
	eor	r9, r3, r9
	eor	r1, r1, r9
	str	r1, [r8, #20]
	eor	r0, r3, r0
	str	r3, [r8, #136]
	eor	r10, r10, r0
	vmov	r5, s0
	eor	r5, r5, r0
	vmov	r0, s6
	eor	r5, r5, r6
	eor	r5, r5, r0
	vmov	r0, s12
	str	r5, [r8, #24]
	eor	r0, r0, r9
	eor	r0, r0, ip
	str	r0, [r8, #28]
	vmov	r0, s1
	eor	r0, r0, r3
	eor	r0, r0, r2
	eor	r0, r0, r4
	str	r0, [r8, #36]
	vmov	r0, s9
	eor	r0, r0, r10
	eor	r0, r0, fp
	str	r0, [r8, #0]
	vmov	r0, s4
	eor	r0, r0, r10
	eor	r0, r0, r7
	str	r0, [r8, #60]
	add	r8, r8, #64
	vmov	r3, s23
	cmp	r3, r8
	bne	.L47
	vmov	ip, s24
	add	r8, ip, #2816
	add	r3, ip, #2944
	vmov	s26, r3
	vmov	s27, ip
.L48:
	ldr	r4, [r8, #148]
	ldr	r5, [r8, #28]
	ldr	r6, [r8, #32]
	ldr	r7, [r8, #36]
	ldr	r9, [r8, #40]
	ldr	r0, [r8, #44]
	ldr	r3, [r8, #56]
	ldr	r10, [r8, #132]
	ldr	fp, [r8, #136]
	vmov	s2, r5
	ldr	ip, [r8, #168]
	ldr	r5, [r8, #172]
	vmov	s1, r4
	vmov	s0, fp
	ldr	fp, [r8, #176]
	ldr	r1, [r8, #180]
	vmov	s4, fp
	eor	r9, r9, ip
	ldr	r4, [r8, #160]
	ldr	r2, [r8, #164]
	eor	r6, r4, r6
	vmov	s7, r4
	str	r6, [r8, #160]
	vmov	s3, r1
	ldr	r4, [r8, #24]
	eor	r7, r2, r7
	ldr	r1, [r8, #184]
	ldr	fp, [r8, #188]
	str	r9, [r8, #168]
	eor	r5, r5, r0
	eor	r1, r1, r3
	vmov	s8, r4
	str	r7, [r8, #164]
	vmov	s6, r6
	vmov	s5, fp
	eor	r2, r2, r1
	eor	r0, r0, r9
	ldr	r4, [r8, #0]
	ldr	r6, [r8, #16]
	str	r5, [r8, #172]
	ldr	fp, [r8, #12]
	ldr	lr, [r8, #144]
	vmov	s14, r0
	vmov	s9, fp
	vmov	s10, r4
	eor	lr, lr, r6
	ldr	r0, [r8, #140]
	vmov	s13, r1
	str	r1, [r8, #184]
	ldr	r4, [r8, #156]
	ldr	fp, [r8, #4]
	str	lr, [r8, #144]
	vmov	s11, r2
	eor	r3, r3, lr
	vmov	r1, s2
	eor	r4, r4, r1
	vmov	r1, s10
	vmov	r6, s4
	str	r4, [r8, #156]
	eor	r10, r10, fp
	ldr	fp, [r8, #48]
	str	r10, [r8, #132]
	eor	fp, r6, fp
	str	fp, [r8, #176]
	eor	r2, lr, fp
	vmov	s12, r2
	ldr	r2, [r8, #128]
	eor	lr, lr, r5
	eor	r2, r2, r1
	vmov	s4, lr
	vmov	r1, s9
	eor	r0, r0, r1
	str	r2, [r8, #128]
	vmov	s17, r2
	vmov	r1, s7
	str	r0, [r8, #140]
	eor	fp, r0, fp
	vmov	s15, fp
	eor	r3, r3, fp
	eor	r5, r5, fp
	ldr	fp, [r8, #52]
	vmov	s16, r5
	vmov	r5, s3
	eor	fp, fp, r5
	str	fp, [r8, #180]
	eor	ip, ip, fp
	vmov	s21, r10
	ldr	r5, [r8, #20]
	eor	r1, r1, fp
	eor	r1, r1, r9
	vmov	s7, r1
	eor	r9, r4, r9
	vmov	r1, s1
	eor	r5, r1, r5
	eor	r1, r2, lr
	eor	ip, ip, r1
	vmov	s18, ip
	str	r5, [r8, #148]
	vmov	r2, s8
	eor	r1, r10, r1
	eor	ip, r2, r0
	eor	ip, ip, r7
	eor	r0, r0, r1
	vmov	s20, r0
	vmov	s19, r1
	eor	r1, r4, lr
	eor	r6, r6, r1
	vmov	lr, s6
	eor	r0, fp, lr
	vmov	lr, s10
	eor	lr, lr, fp
	eor	lr, lr, r5
	vmov	fp, s13
	eor	lr, lr, r7
	eor	r3, r3, r0
	eor	r5, fp, r5
	vmov	s10, r3
	eor	r3, r10, r5
	eor	ip, ip, r5
	ldr	r10, [r8, #8]
	eor	r6, r6, r3
	str	r6, [r8, #48]
	vmov	r6, s0
	eor	r10, r6, r10
	eor	lr, lr, r10
	eor	lr, lr, r1
	ldr	r1, [r8, #152]
	vmov	r6, s11
	eor	r1, r1, r2
	str	r1, [r8, #152]
	eor	r6, r6, r10
	vmov	r2, s3
	eor	fp, fp, r1
	str	r10, [r8, #136]
	str	lr, [r8, #0]
	vmov	lr, s2
	eor	r2, r2, r1
	eor	r7, r1, r7
	eor	r5, r5, r7
	eor	r7, r0, r7
	eor	r0, r10, r0
	vmov	r1, s18
	eor	ip, ip, r0
	eor	r4, r4, r5
	eor	r1, r1, r4
	str	r1, [r8, #40]
	vmov	r1, s1
	eor	r6, r6, r9
	vmov	s1, r6
	eor	lr, lr, r0
	eor	r1, r1, r0
	ldr	r6, [r8, #60]
	vmov	r0, s12
	eor	lr, lr, r0
	eor	lr, lr, r3
	str	lr, [r8, #28]
	vmov	r3, s20
	eor	r1, r1, r3
	eor	r1, r1, fp
	vmov	r3, s7
	str	r1, [r8, #20]
	vmov	r1, s5
	eor	lr, r1, r10
	eor	r6, r6, r1
	eor	lr, lr, r4
	str	r6, [r8, #188]
	vmov	r1, s14
	vmov	r4, s9
	eor	r1, r1, r6
	eor	r4, r4, r10
	vmov	r10, s16
	eor	lr, lr, r10
	str	lr, [r8, #60]
	vmov	lr, s17
	eor	r4, r4, lr
	eor	lr, r6, lr
	eor	r6, r6, r9
	eor	ip, ip, lr
	eor	r3, r3, lr
	eor	r4, r4, r6
	eor	r3, r3, r10
	str	ip, [r8, #24]
	eor	r3, r3, fp
	eor	r4, r4, r5
	str	r3, [r8, #32]
	ldr	r3, [r8, #4]
	str	r4, [r8, #12]
	eor	r3, r3, r9
	eor	r2, r2, r6
	vmov	r9, s4
	eor	r3, r3, r9
	vmov	r9, s10
	eor	r9, r9, r6
	str	r9, [r8, #56]
	vmov	r9, s21
	eor	r1, r1, r9
	eor	r1, r1, r7
	eor	r1, r1, r0
	vmov	r0, s15
	eor	r9, r9, r0
	eor	r3, r3, r0
	vmov	r0, s6
	str	r1, [r8, #44]
	eor	r0, r0, r6
	eor	r3, r3, r7
	vmov	r1, s19
	eor	r2, r2, r1
	str	r3, [r8, #4]
	vmov	r1, s0
	str	r2, [r8, #52]
	eor	r1, r1, r0
	vmov	r2, s20
	eor	r1, r1, r2
	str	r1, [r8, #8]
	vmov	r1, s1
	eor	r1, r1, r9
	str	r1, [r8, #36]
	ldr	r1, [r8, #16]
	eor	r1, r1, r5
	eor	r1, r1, r0
	eor	r1, r1, r9
	str	r1, [r8, #16]
	add	r8, r8, #64
	vmov	r3, s26
	cmp	r3, r8
	bne	.L48
	vmov	ip, s27
	add	r8, ip, #3072
	add	r3, ip, #3200
	vmov	s25, r3
	vmov	s26, ip
.L49:
	ldr	r1, [r8, #16]
	ldr	r2, [r8, #20]
	ldr	r3, [r8, #24]
	ldr	r4, [r8, #28]
	ldr	r5, [r8, #32]
	ldr	r6, [r8, #36]
	ldr	r7, [r8, #40]
	ldr	r9, [r8, #44]
	ldr	r10, [r8, #48]
	ldr	fp, [r8, #52]
	ldr	ip, [r8, #56]
	ldr	lr, [r8, #60]
	vmov	s2, r10
	vmov	s1, r7
	vmov	s0, lr
	ldr	lr, [r8, #148]
	vmov	s3, r1
	eor	lr, r2, lr
	vmov	s5, r3
	ldr	r10, [r8, #156]
	ldr	r1, [r8, #160]
	ldr	r3, [r8, #180]
	ldr	r7, [r8, #184]
	vmov	s6, ip
	eor	r1, r5, r1
	vmov	s4, r9
	eor	r10, r10, r4
	ldr	r9, [r8, #164]
	vmov	r5, s6
	eor	r9, r6, r9
	eor	r3, fp, r3
	ldr	r2, [r8, #8]
	ldr	r0, [r8, #12]
	ldr	r6, [r8, #140]
	ldr	ip, [r8, #144]
	eor	r6, r0, r6
	eor	fp, r10, r9
	eor	r7, r7, r5
	vmov	s7, fp
	vmov	s8, r2
	str	r10, [r8, #156]
	str	r9, [r8, #164]
	str	r3, [r8, #180]
	str	r1, [r8, #160]
	str	r6, [r8, #140]
	str	lr, [r8, #148]
	str	r7, [r8, #184]
	ldr	r0, [r8, #152]
	vmov	fp, s5
	eor	r0, r0, fp
	str	r0, [r8, #152]
	eor	fp, r1, r7
	vmov	r4, s4
	ldr	r2, [r8, #172]
	vmov	s11, r6
	eor	r2, r2, r4
	vmov	r4, s3
	eor	ip, r4, ip
	eor	r4, ip, r10
	eor	r10, lr, r10
	vmov	s9, r10
	eor	r10, r6, fp
	eor	fp, lr, fp
	vmov	s10, fp
	str	r2, [r8, #172]
	str	ip, [r8, #144]
	vmov	s13, ip
	vmov	fp, s2
	ldr	r6, [r8, #176]
	vmov	s12, r0
	eor	r6, fp, r6
	eor	fp, r0, r3
	eor	r3, r9, r3
	str	r6, [r8, #176]
	vmov	r0, s1
	ldr	ip, [r8, #168]
	vmov	s14, r10
	eor	ip, r0, ip
	eor	r0, ip, r10
	eor	r10, r4, r0
	eor	r10, r10, r5
	eor	r5, r2, r4
	str	r10, [r8, #56]
	eor	lr, lr, r5
	eor	r3, r3, lr
	eor	r10, r9, r6
	vmov	s15, r3
	eor	r7, ip, r7
	str	ip, [r8, #168]
	eor	ip, ip, r5
	eor	r10, r10, fp
	eor	r1, r1, ip
	vmov	s6, ip
	ldr	r5, [r8, #4]
	eor	r10, r10, r1
	eor	r10, r10, r5
	str	r10, [r8, #4]
	ldr	r10, [r8, #132]
	ldr	ip, [r8, #188]
	eor	r10, r10, r5
	vmov	r5, s0
	eor	ip, r5, ip
	str	r10, [r8, #132]
	eor	r9, ip, r9
	vmov	r3, s13
	eor	r3, r3, r9
	vmov	s13, r3
	vmov	r3, s9
	eor	r3, r9, r3
	vmov	s9, fp
	str	ip, [r8, #188]
	eor	r1, ip, r1
	eor	ip, ip, r2
	vmov	fp, s8
	eor	r1, r1, fp
	str	r1, [r8, #8]
	vmov	r1, s12
	eor	ip, ip, r6
	eor	r9, r4, r9
	vmov	s12, r9
	ldr	r9, [r8, #136]
	eor	r1, r1, r3
	eor	fp, fp, r9
	eor	r6, r10, r6
	vmov	r9, s7
	eor	r9, r9, r6
	eor	r3, r6, r3
	eor	r9, r9, r7
	eor	r3, r3, r0
	vmov	r0, s3
	eor	r3, r3, r0
	str	r3, [r8, #16]
	vmov	r0, s11
	eor	r0, fp, r0
	eor	r2, r2, r0
	eor	r7, r7, r1
	eor	r1, r1, r2
	eor	r9, r9, r2
	ldr	r0, [r8, #36]
	eor	r1, r1, r5
	eor	r9, r9, r0
	ldr	r0, [r8, #12]
	str	r1, [r8, #60]
	eor	r7, r7, r0
	eor	r0, r10, lr
	str	fp, [r8, #136]
	str	r7, [r8, #12]
	str	r9, [r8, #36]
	eor	lr, r6, lr
	vmov	r1, s2
	eor	lr, lr, r1
	vmov	r1, s9
	eor	r6, r1, r6
	vmov	r2, s13
	str	lr, [r8, #48]
	vmov	r3, s4
	eor	r2, r2, r6
	eor	r2, r2, r3
	str	r2, [r8, #44]
	ldr	r2, [r8, #0]
	vmov	r3, s15
	eor	r3, r3, r2
	str	r3, [r8, #0]
	ldr	r3, [r8, #128]
	eor	r3, r3, r2
	str	r3, [r8, #128]
	eor	r3, r3, r1
	vmov	r1, s14
	eor	r1, r3, r1
	eor	r4, r4, r3
	eor	r10, r10, r3
	vmov	r2, s6
	eor	r10, r10, r2
	vmov	r2, s10
	ldr	r3, [r8, #52]
	eor	r4, r4, r2
	eor	r10, r10, r3
	eor	r2, fp, r2
	vmov	r3, s1
	eor	r4, r4, r3
	eor	fp, fp, r1
	eor	ip, ip, r1
	ldr	r1, [r8, #32]
	str	r4, [r8, #40]
	eor	ip, ip, r1
	vmov	r1, s12
	str	r10, [r8, #52]
	eor	r2, r2, r6
	ldr	r3, [r8, #28]
	str	ip, [r8, #32]
	eor	r2, r2, r3
	str	r2, [r8, #28]
	eor	r0, r0, fp
	vmov	r2, s5
	eor	r1, r1, fp
	eor	r1, r1, r2
	str	r1, [r8, #24]
	ldr	r1, [r8, #20]
	eor	r0, r0, r1
	str	r0, [r8, #20]
	add	r8, r8, #64
	vmov	r3, s25
	cmp	r3, r8
	bne	.L49
	vmov	ip, s26
	add	lr, ip, #3328
	add	r3, ip, #3456
	vmov	s24, r3
	vmov	s25, ip
.L50:
	ldr	r5, [lr, #20]
	ldr	r6, [lr, #24]
	ldr	r7, [lr, #28]
	ldr	r8, [lr, #32]
	ldr	r9, [lr, #36]
	ldr	r10, [lr, #40]
	ldr	fp, [lr, #44]
	vmov	s5, r9
	ldr	r2, [lr, #8]
	ldr	r0, [lr, #0]
	vmov	s1, r2
	ldr	r4, [lr, #16]
	ldr	ip, [lr, #52]
	vmov	s3, r5
	ldr	r5, [lr, #156]
	ldr	r2, [lr, #160]
	vmov	s0, ip
	eor	r7, r5, r7
	vmov	s2, r10
	ldr	r1, [lr, #172]
	ldr	r9, [lr, #176]
	ldr	ip, [lr, #56]
	ldr	r3, [lr, #60]
	str	r7, [lr, #156]
	vmov	s8, r5
	ldr	r10, [lr, #152]
	eor	r8, r2, r8
	vmov	s4, r0
	ldr	r0, [lr, #188]
	vmov	s6, r9
	eor	fp, fp, r1
	ldr	r5, [lr, #140]
	ldr	r9, [lr, #184]
	eor	r6, r10, r6
	eor	ip, r9, ip
	vmov	s9, ip
	str	r6, [lr, #152]
	str	ip, [lr, #184]
	eor	r2, r2, fp
	eor	r2, r2, ip
	vmov	s7, r2
	eor	r0, r0, r3
	eor	ip, r4, r7
	vmov	s10, ip
	str	r8, [lr, #160]
	str	r0, [lr, #188]
	str	fp, [lr, #172]
	eor	r9, r9, r7
	eor	fp, r7, fp
	ldr	ip, [lr, #164]
	eor	r7, r5, r7
	vmov	r5, s5
	eor	ip, r5, ip
	ldr	r5, [lr, #132]
	eor	r3, r3, ip
	eor	r2, r5, r8
	eor	r2, r2, ip
	vmov	s16, r3
	vmov	s11, r2
	vmov	r3, s1
	str	ip, [lr, #164]
	ldr	r2, [lr, #144]
	eor	r2, r2, r4
	eor	r10, r10, r2
	str	r2, [lr, #144]
	eor	r1, r1, r2
	eor	r9, r9, r2
	eor	r1, r1, r6
	eor	r2, r2, fp
	vmov	r4, s4
	vmov	s12, r1
	vmov	s14, r10
	eor	r1, r4, ip
	vmov	s15, r2
	vmov	s13, r1
	vmov	r10, s3
	ldr	r2, [lr, #136]
	ldr	r1, [lr, #148]
	eor	r2, r2, r3
	str	r2, [lr, #136]
	eor	r1, r1, r10
	vmov	r4, s2
	ldr	r3, [lr, #4]
	eor	r10, ip, r0
	eor	r5, r5, r3
	ldr	ip, [lr, #168]
	vmov	s17, r5
	eor	ip, ip, r4
	eor	r4, r4, r1
	eor	r7, r7, ip
	vmov	r3, s9
	vmov	s9, r10
	str	ip, [lr, #168]
	eor	r7, r7, r10
	str	r5, [lr, #132]
	vmov	r10, s10
	eor	r5, r8, r3
	eor	r3, r3, r1
	eor	r4, r4, r5
	eor	r10, r10, r5
	str	r1, [lr, #148]
	eor	r5, r2, r5
	eor	r2, r6, r2
	eor	r2, r2, r3
	ldr	r3, [lr, #12]
	eor	r7, r7, r2
	str	r7, [lr, #12]
	ldr	r7, [lr, #140]
	eor	r7, r7, r3
	str	r7, [lr, #140]
	eor	r8, r8, r7
	eor	r0, r0, r8
	vmov	r8, s16
	vmov	r3, s9
	eor	r0, ip, r0
	eor	fp, r7, fp
	eor	r7, r7, r3
	eor	r8, r8, fp
	eor	r8, r8, r2
	str	r8, [lr, #60]
	eor	r10, r10, r7
	vmov	r2, s1
	eor	fp, r5, fp
	vmov	s1, r4
	vmov	r8, s15
	eor	r2, r2, r8
	vmov	r4, s4
	eor	r9, r9, r0
	eor	r2, r2, r0
	str	r2, [lr, #8]
	str	r9, [lr, #56]
	ldr	r9, [lr, #128]
	vmov	r0, s0
	eor	r9, r9, r4
	ldr	r4, [lr, #180]
	eor	r6, r6, r9
	str	r9, [lr, #128]
	eor	r2, r0, r8
	eor	r2, r2, r6
	eor	r4, r4, r0
	vmov	r0, s14
	str	r4, [lr, #180]
	vmov	s0, r2
	eor	r0, r0, r4
	eor	r0, r0, r9
	ldr	r9, [lr, #48]
	vmov	r2, s7
	eor	r0, r0, r5
	eor	r0, r0, r7
	str	r0, [lr, #24]
	vmov	r0, s6
	eor	r9, r0, r9
	vmov	r0, s8
	str	r9, [lr, #176]
	eor	ip, ip, r9
	eor	r0, r0, r9
	eor	r0, r0, r5
	vmov	r5, s11
	eor	r5, r5, ip
	eor	r2, r2, r9
	vmov	r9, s12
	eor	r9, r9, ip
	eor	r9, r9, r3
	vmov	r3, s17
	eor	ip, r3, ip
	eor	r3, r4, r3
	eor	r10, r10, ip
	eor	r9, r9, r3
	eor	r4, r4, r6
	eor	r2, r2, r4
	str	r10, [lr, #16]
	eor	r4, r8, r4
	eor	r1, r1, r3
	eor	r0, r0, r1
	eor	r5, r5, r4
	str	r9, [lr, #44]
	eor	r2, r2, r7
	vmov	r10, s3
	str	r2, [lr, #32]
	eor	r10, r10, r6
	str	r0, [lr, #28]
	vmov	r0, s0
	str	r5, [lr, #4]
	eor	r10, r10, r3
	eor	r8, r8, r1
	eor	r10, r10, fp
	eor	r0, r0, ip
	str	r0, [lr, #52]
	vmov	r0, s5
	eor	r0, r0, ip
	eor	r0, r0, fp
	str	r0, [lr, #36]
	vmov	r0, s6
	eor	r0, r0, r8
	str	r0, [lr, #48]
	vmov	r0, s13
	eor	r0, r0, r8
	str	r0, [lr, #0]
	vmov	r0, s1
	str	r10, [lr, #20]
	eor	r0, r0, r4
	str	r0, [lr, #40]
	add	lr, lr, #64
	vmov	r3, s24
	cmp	r3, lr
	bne	.L50
	vmov	ip, s25
	add	r4, ip, #3584
	add	r3, ip, #3712
	vmov	s28, r3
	vmov	s29, ip
.L51:
	ldr	r1, [r4, #172]
	ldr	r2, [r4, #176]
	ldr	r3, [r4, #180]
	ldr	r5, [r4, #184]
	ldr	r8, [r4, #148]
	ldr	r9, [r4, #152]
	ldr	r10, [r4, #156]
	ldr	fp, [r4, #160]
	ldr	ip, [r4, #164]
	ldr	lr, [r4, #168]
	ldr	r0, [r4, #28]
	ldr	r6, [r4, #36]
	eor	r0, r10, r0
	eor	r6, ip, r6
	vmov	s0, r1
	vmov	s1, fp
	ldr	fp, [r4, #52]
	ldr	r7, [r4, #56]
	ldr	r1, [r4, #60]
	eor	r5, r5, r7
	vmov	s2, r10
	ldr	r10, [r4, #20]
	vmov	s3, r1
	eor	ip, ip, r0
	vmov	s4, ip
	ldr	r1, [r4, #24]
	ldr	ip, [r4, #136]
	eor	r9, r9, r1
	vmov	s5, ip
	eor	r10, r8, r10
	vmov	s6, r8
	eor	fp, r3, fp
	vmov	s10, r3
	eor	r3, lr, fp
	eor	r3, r3, r9
	str	r0, [r4, #156]
	str	r6, [r4, #164]
	vmov	s7, r6
	ldr	r6, [r4, #16]
	str	r10, [r4, #148]
	vmov	s8, r6
	eor	r6, r1, r0
	vmov	s9, r6
	ldr	ip, [r4, #140]
	ldr	r8, [r4, #12]
	str	r9, [r4, #152]
	eor	r8, ip, r8
	str	r5, [r4, #184]
	vmov	s11, r5
	eor	r5, r2, r10
	ldr	r1, [r4, #4]
	str	fp, [r4, #180]
	str	r8, [r4, #140]
	eor	r3, r3, r10
	vmov	r6, s7
	eor	r10, r10, r6
	ldr	r6, [r4, #48]
	vmov	s14, r5
	eor	r2, r2, r6
	ldr	r6, [r4, #40]
	str	r2, [r4, #176]
	eor	lr, lr, r6
	eor	r6, r9, r2
	eor	r2, r8, r2
	eor	r8, r8, fp
	eor	fp, fp, r6
	vmov	s12, fp
	vmov	s13, r2
	vmov	r2, s1
	eor	r5, r2, r8
	eor	r5, r5, r6
	vmov	s15, r5
	str	lr, [r4, #168]
	eor	fp, r1, lr
	vmov	s16, r8
	vmov	r5, s3
	vmov	s17, r9
	eor	r8, r5, r9
	eor	r9, r0, r10
	eor	ip, ip, r9
	vmov	s18, r10
	vmov	s19, ip
	eor	r7, r7, lr
	vmov	s20, lr
	ldr	lr, [r4, #32]
	vmov	r10, s0
	eor	r2, r2, lr
	ldr	ip, [r4, #44]
	ldr	lr, [r4, #132]
	eor	ip, r10, ip
	eor	lr, lr, r1
	ldr	r1, [r4, #0]
	str	ip, [r4, #172]
	vmov	s1, r1
	eor	r8, r8, ip
	str	lr, [r4, #132]
	vmov	s21, lr
	str	r2, [r4, #160]
	ldr	r1, [r4, #144]
	vmov	lr, s8
	eor	r1, r1, lr
	eor	r0, r0, r1
	vmov	lr, s6
	eor	r3, r3, r0
	eor	lr, lr, r1
	eor	lr, lr, ip
	eor	ip, ip, r0
	eor	fp, fp, ip
	eor	r7, r7, r0
	vmov	r0, s14
	vmov	s0, r3
	vmov	s3, lr
	str	r1, [r4, #144]
	eor	r10, r10, r1
	eor	r0, r0, ip
	eor	fp, fp, r6
	vmov	r1, s5
	eor	r6, r1, r2
	ldr	r3, [r4, #8]
	vmov	lr, s13
	eor	r1, r1, r3
	str	r1, [r4, #136]
	vmov	r3, s16
	eor	r8, r8, r1
	eor	r8, r8, r3
	eor	r8, r8, r9
	str	r8, [r4, #60]
	vmov	r8, s4
	eor	r8, r8, r1
	eor	r1, r2, r1
	eor	r2, r2, lr
	ldr	r9, [r4, #188]
	eor	r7, r7, r2
	eor	r9, r9, r5
	vmov	r5, s20
	str	r7, [r4, #56]
	eor	r5, r9, r5
	eor	r6, r6, r5
	vmov	s4, r6
	str	r9, [r4, #188]
	vmov	r7, s11
	vmov	r6, s21
	vmov	s5, r2
	eor	r2, r7, r6
	eor	r6, r6, r9
	eor	r0, r0, r6
	str	r0, [r4, #48]
	eor	r10, r10, r6
	vmov	r6, s2
	eor	r6, r6, r2
	vmov	r0, s12
	eor	r6, r6, r1
	eor	r10, r10, r0
	eor	r6, r6, r0
	eor	r8, r8, r2
	eor	r8, r8, lr
	str	r10, [r4, #44]
	str	r8, [r4, #36]
	str	r6, [r4, #28]
	eor	r5, r2, r5
	vmov	r8, s17
	eor	r8, r8, r5
	vmov	lr, s19
	vmov	r10, s10
	eor	lr, lr, r8
	eor	r10, r10, r8
	str	lr, [r4, #12]
	vmov	r0, s7
	eor	r1, r3, r1
	eor	r0, r0, r1
	eor	fp, fp, r0
	vmov	r6, s1
	eor	r3, r6, r3
	str	fp, [r4, #4]
	vmov	r8, s18
	eor	r3, r3, ip
	eor	r3, r3, r8
	str	r3, [r4, #0]
	vmov	r3, s8
	eor	r3, r3, r8
	eor	r3, r3, r5
	vmov	r5, s5
	eor	r3, r3, r5
	str	r3, [r4, #16]
	ldr	r3, [r4, #128]
	vmov	r5, s3
	eor	r3, r3, r6
	eor	r5, r5, r3
	eor	r5, r5, r2
	eor	r5, r5, r1
	eor	r7, r7, r3
	eor	ip, r3, ip
	vmov	r1, s0
	eor	r1, r1, r7
	str	r1, [r4, #40]
	eor	r10, r10, ip
	str	r5, [r4, #20]
	str	r3, [r4, #128]
	eor	r9, r9, r7
	vmov	r1, s9
	eor	r1, r1, r9
	eor	r1, r1, r0
	vmov	r0, s15
	eor	r0, r0, r9
	str	r0, [r4, #32]
	vmov	r0, s4
	eor	r0, r0, ip
	str	r1, [r4, #24]
	str	r0, [r4, #8]
	str	r10, [r4, #52]
	adds	r4, r4, #64
	vmov	r3, s28
	cmp	r3, r4
	bne	.L51
	vmov	ip, s29
	add	r8, ip, #3840
	add	r3, ip, #3968
	vmov	s28, r3
.L52:
	ldr	r4, [r8, #188]
	ldr	r1, [r8, #176]
	ldr	r2, [r8, #180]
	ldr	r6, [r8, #20]
	ldr	r7, [r8, #24]
	ldr	r9, [r8, #28]
	ldr	r10, [r8, #32]
	ldr	fp, [r8, #36]
	ldr	r5, [r8, #16]
	ldr	ip, [r8, #156]
	vmov	s4, r5
	vmov	s6, r1
	eor	ip, ip, r9
	vmov	s0, r4
	ldr	r4, [r8, #52]
	ldr	r0, [r8, #56]
	eor	r2, r4, r2
	vmov	s3, r0
	ldr	r0, [r8, #148]
	ldr	r5, [r8, #152]
	ldr	lr, [r8, #44]
	vmov	s7, ip
	ldr	r1, [r8, #164]
	ldr	r3, [r8, #168]
	str	r2, [r8, #180]
	str	ip, [r8, #156]
	eor	r9, r9, r2
	eor	r5, r5, r7
	vmov	s15, r5
	ldr	ip, [r8, #4]
	eor	r1, fp, r1
	ldr	r4, [r8, #132]
	eor	r0, r0, r6
	vmov	s5, r4
	vmov	s1, lr
	ldr	r4, [r8, #160]
	vmov	s8, r3
	str	r0, [r8, #148]
	ldr	lr, [r8, #136]
	str	r1, [r8, #164]
	ldr	r3, [r8, #12]
	eor	r10, r4, r10
	eor	r9, r9, r10
	vmov	s2, lr
	str	r5, [r8, #152]
	vmov	s9, r9
	str	r10, [r8, #160]
	ldr	lr, [r8, #140]
	vmov	r9, s6
	eor	lr, lr, r3
	eor	r3, r3, r1
	eor	r7, lr, r10
	eor	fp, fp, r7
	ldr	r10, [r8, #48]
	str	lr, [r8, #140]
	eor	r10, r10, r9
	eor	lr, lr, r1
	str	r10, [r8, #176]
	eor	r4, r4, r10
	vmov	s11, lr
	eor	r4, r4, lr
	vmov	s10, r4
	ldr	lr, [r8, #144]
	vmov	r4, s5
	eor	ip, r4, ip
	str	ip, [r8, #132]
	eor	r6, r6, ip
	eor	r4, r4, r10
	vmov	s5, r4
	eor	r4, ip, r0
	vmov	s12, r4
	eor	r6, r6, r7
	vmov	r4, s4
	eor	lr, lr, r4
	eor	r4, r1, r7
	vmov	s13, r4
	str	lr, [r8, #144]
	vmov	r1, s3
	eor	r4, r1, r10
	eor	r10, ip, r10
	eor	fp, fp, r10
	ldr	r1, [r8, #172]
	vmov	s14, fp
	vmov	ip, s8
	ldr	fp, [r8, #40]
	eor	fp, ip, fp
	eor	ip, ip, r0
	str	fp, [r8, #168]
	vmov	s8, ip
	vmov	ip, s1
	vmov	s1, r10
	eor	r1, ip, r1
	str	r1, [r8, #172]
	eor	ip, ip, r2
	eor	ip, ip, lr
	eor	ip, ip, r5
	vmov	r10, s7
	eor	lr, r10, lr
	vmov	r5, s2
	eor	r10, r5, r1
	vmov	s16, r10
	ldr	r10, [r8, #60]
	vmov	r5, s0
	eor	r10, r5, r10
	eor	r9, r9, r10
	str	r10, [r8, #188]
	vmov	s6, r9
	eor	r9, r2, r10
	eor	r10, r10, fp
	eor	r2, r2, r1
	eor	r3, r3, r10
	eor	r6, r6, r2
	vmov	s17, r9
	eor	r5, r5, r2
	eor	r5, r5, r0
	eor	r2, lr, r2
	vmov	r0, s11
	ldr	r9, [r8, #52]
	eor	r5, r5, r0
	eor	r9, r9, r1
	vmov	r1, s12
	eor	r3, r3, r1
	vmov	s0, r3
	eor	r1, r2, r1
	eor	r9, r9, lr
	eor	lr, lr, r10
	ldr	r3, [r8, #184]
	eor	r7, r7, lr
	vmov	lr, s3
	eor	r4, r4, r7
	str	r4, [r8, #56]
	vmov	r4, s1
	eor	r10, r10, r4
	eor	ip, ip, r10
	eor	r9, r9, r10
	vmov	s3, r10
	eor	lr, lr, r3
	vmov	r3, s8
	eor	r3, r3, r2
	str	ip, [r8, #44]
	vmov	r10, s13
	vmov	ip, s6
	vmov	s6, r5
	eor	ip, ip, r1
	ldr	r5, [r8, #0]
	str	lr, [r8, #184]
	eor	r0, r5, r0
	eor	r0, r0, r1
	str	r0, [r8, #0]
	str	ip, [r8, #48]
	ldr	r0, [r8, #128]
	vmov	r1, s16
	eor	r0, r0, r5
	eor	r1, r1, r0
	str	r0, [r8, #128]
	ldr	r5, [r8, #8]
	eor	r1, r1, r7
	ldr	ip, [r8, #24]
	str	r1, [r8, #8]
	eor	ip, ip, r10
	vmov	r7, s9
	vmov	r1, s2
	eor	r1, r1, r5
	vmov	r5, s5
	str	r1, [r8, #136]
	eor	r5, r5, r1
	eor	r5, r5, fp
	eor	r1, lr, r1
	eor	r7, r7, r1
	eor	r7, r7, r4
	str	r7, [r8, #28]
	vmov	r7, s15
	vmov	r4, s7
	eor	r4, r4, r1
	eor	r1, r0, r1
	eor	r0, r7, r0
	eor	r5, r5, r0
	eor	r6, r6, r1
	str	r6, [r8, #20]
	eor	r0, lr, r0
	eor	r9, r9, r0
	eor	r7, r7, r4
	eor	r5, r5, r2
	eor	r5, r5, r10
	str	r5, [r8, #4]
	eor	ip, ip, r1
	vmov	r1, s14
	eor	r3, r3, r0
	eor	r1, r1, r4
	str	r3, [r8, #40]
	str	r1, [r8, #36]
	vmov	r1, s10
	eor	r1, r1, r0
	vmov	r0, s17
	str	r9, [r8, #52]
	eor	r1, r1, r0
	str	r1, [r8, #32]
	eor	ip, ip, r0
	str	ip, [r8, #24]
	vmov	r0, s6
	eor	r0, r0, r7
	vmov	r1, s3
	str	r0, [r8, #60]
	vmov	r0, s0
	eor	r0, r0, r7
	str	r0, [r8, #12]
	vmov	r0, s4
	eor	r0, r0, lr
	eor	r0, r0, r1
	eor	r0, r0, r10
	str	r0, [r8, #16]
	add	r8, r8, #64
	vmov	r3, s28
	cmp	r3, r8
	bne	.L52
	vpop	{s16-s29}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	ibtfy_gf2t16_s2_full_asm, .-ibtfy_gf2t16_s2_full_asm
	.ident	"GCC: (Arm GNU Toolchain 12.2 (Build arm-12.24)) 12.2.1 20221205"
