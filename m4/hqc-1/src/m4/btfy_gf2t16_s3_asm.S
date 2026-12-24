	.cpu cortex-m4
	.fpu fpv4-sp-d16
	.align	2
	.global	btfy_gf2t16_s3_full_asm
	.syntax unified
	.type	btfy_gf2t16_s3_full_asm, %function
btfy_gf2t16_s3_full_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16-s22}
	add	r3, r0, #256
	vmov	s4, r3
	mov	r9, r0
	vmov	s11, r0
.L2:
	ldr	r4, [r9, #284]
	ldr	ip, [r9, #288]
	ldr	r5, [r9, #308]
	ldr	r8, [r9, #264]
	ldr	r10, [r9, #316]
	eor	r6, r5, r4
	eor	fp, r10, r8
	eor	lr, fp, ip
	ldr	r0, [r9, #260]
	ldr	r1, [r9, #296]
	vmov	s1, lr
	eor	r2, r1, r0
	eor	r7, r6, r2
	eor	r10, r7, lr
	ldr	r5, [r9, #272]
	vmov	s5, r2
	eor	r1, r5, fp
	vmov	s3, fp
	ldr	lr, [r9, #292]
	vmov	s2, r4
	eor	r4, r1, lr
	ldr	lr, [r9, #256]
	ldr	r2, [r9, #16]
	eor	fp, r4, lr
	eor	r10, r10, fp
	eor	r2, r2, r10
	str	r2, [r9, #16]
	eor	r2, r2, r5
	vmov	s6, r10
	ldr	r5, [r9, #268]
	str	r2, [r9, #272]
	eor	r2, ip, r5
	eor	r7, r2, r7
	ldr	r10, [r9]
	vmov	s8, r7
	eor	r10, r10, r7
	str	r10, [r9]
	eor	r10, r10, lr
	str	r10, [r9, #256]
	vmov	s7, lr
	ldr	r10, [r9, #280]
	ldr	r5, [r9, #8]
	eor	lr, r2, r10
	ldr	r10, [r9, #300]
	eor	r2, r2, r4
	eor	r7, lr, r10
	eor	r5, r5, r7
	eor	r5, r5, fp
	str	r5, [r9, #8]
	eor	r1, r1, r10
	eor	r5, r5, r8
	str	r5, [r9, #264]
	ldr	r5, [r9, #304]
	eor	lr, r0, lr
	eor	r6, r6, r5
	eor	r5, r6, ip
	eor	r8, lr, r8
	eor	r5, r5, r1
	eor	r6, r6, r2
	vmov	s10, r2
	eor	r5, r5, r8
	vmov	s9, r8
	ldr	r8, [r9, #4]
	ldr	r4, [r9, #20]
	eor	r8, fp, r8
	eor	r8, r8, r5
	eor	r0, r0, r8
	str	r8, [r9, #4]
	str	r0, [r9, #260]
	ldr	r8, [r9, #276]
	eor	fp, fp, r6
	eor	r0, ip, r8
	eor	r4, r4, r0
	eor	r4, r4, r7
	vmov	r7, s5
	eor	r4, r4, fp
	str	r4, [r9, #20]
	eor	r4, r4, r8
	eor	r7, r7, r0
	str	r4, [r9, #276]
	vmov	s13, r6
	vmov	r2, s3
	ldr	r4, [r9, #312]
	eor	r8, r7, r10
	eor	r2, r4, r2
	vmov	s12, r1
	vmov	r4, s2
	eor	r1, r2, r4
	eor	r0, r0, r2
	ldr	r4, [r9, #12]
	eor	r8, r8, r1
	eor	r4, r8, r4
	ldr	r6, [r9, #268]
	str	r4, [r9, #12]
	eor	r6, r6, r4
	str	r6, [r9, #268]
	vmov	r6, s8
	ldr	r4, [r9, #44]
	vmov	r2, s13
	eor	r6, r6, r4
	eor	r6, r6, r8
	eor	r6, r6, r5
	vmov	r4, s1
	str	r6, [r9, #44]
	eor	r6, r6, r10
	str	r6, [r9, #300]
	eor	r4, r4, lr
	ldr	r5, [r9, #32]
	ldr	r10, [r9, #36]
	eor	r5, r5, r1
	eor	r5, r5, r4
	eor	ip, ip, r5
	str	r5, [r9, #32]
	vmov	r6, s7
	eor	r10, r10, r6
	str	ip, [r9, #288]
	eor	r10, r10, r4
	ldr	lr, [r9, #292]
	ldr	r5, [r9, #296]
	eor	lr, lr, r10
	str	r10, [r9, #36]
	str	lr, [r9, #292]
	ldr	ip, [r9, #48]
	ldr	lr, [r9, #52]
	ldr	r1, [r9, #40]
	eor	r4, r4, lr
	eor	r4, r4, r2
	eor	r1, r1, r0
	eor	r1, r1, fp
	str	r1, [r9, #40]
	eor	r1, r1, r5
	str	r1, [r9, #296]
	eor	ip, ip, r7
	vmov	r6, s6
	eor	ip, ip, r6
	ldr	r10, [r9, #304]
	ldr	fp, [r9, #308]
	ldr	r6, [r9, #312]
	ldr	lr, [r9, #316]
	eor	r10, r10, ip
	str	r10, [r9, #304]
	str	ip, [r9, #48]
	ldr	r2, [r9, #28]
	eor	fp, fp, r4
	str	r4, [r9, #52]
	str	fp, [r9, #308]
	vmov	ip, s9
	eor	r0, r0, r2
	ldr	r5, [r9, #56]
	ldr	r10, [r9, #60]
	vmov	r1, s2
	eor	ip, ip, r8
	eor	ip, ip, r10
	str	r0, [r9, #28]
	eor	lr, lr, ip
	eor	r0, r0, r1
	vmov	r7, s12
	eor	r5, r1, r5
	eor	r5, r5, r7
	eor	r6, r6, r5
	str	r6, [r9, #312]
	str	r5, [r9, #56]
	str	ip, [r9, #60]
	str	lr, [r9, #316]
	str	r0, [r9, #284]
	vmov	fp, s10
	ldr	r4, [r9, #24]
	ldr	r7, [r9, #280]
	eor	fp, fp, r4
	eor	r7, r7, fp
	str	fp, [r9, #24]
	str	r7, [r9, #280]
	add	r9, r9, #64
	cmp	r3, r9
	bne	.L2
	vmov	r0, s11
	vmov	s16, r0
	mov	lr, r0
.L3:
	ldr	fp, [lr, #788]
	ldr	ip, [lr, #792]
	ldr	r8, [lr, #796]
	ldr	r2, [lr, #800]
	ldr	r10, [lr, #804]
	ldr	r0, [lr, #808]
	ldr	r9, [lr, #812]
	ldr	r4, [lr, #816]
	ldr	r6, [lr, #820]
	ldr	r1, [lr, #824]
	ldr	r7, [lr, #828]
	vmov	s7, r9
	vmov	s0, r4
	ldr	r5, [lr, #780]
	ldr	r4, [lr, #784]
	eor	r3, fp, r1
	vmov	s11, r0
	vmov	s12, r6
	vmov	s2, r1
	eor	r1, r2, r6
	vmov	s9, r8
	vmov	s3, r1
	vmov	s1, r3
	vmov	s15, r4
	vmov	s5, r5
	eor	r1, r8, r5
	eor	r5, r0, fp
	eor	r5, r5, r9
	eor	r9, r8, r4
	ldr	r8, [lr, #572]
	vmov	s6, fp
	eor	r3, r2, ip
	vmov	s8, r9
	eor	fp, r7, r3
	eor	r3, r9, r3
	vmov	s13, fp
	eor	r9, ip, r1
	eor	r5, r5, r9
	eor	r9, r10, r9
	eor	r5, r5, r8
	str	r5, [lr, #572]
	eor	r5, r5, r7
	str	r5, [lr, #828]
	vmov	r5, s0
	eor	r8, ip, r5
	vmov	s10, r8
	eor	r8, r0, r6
	ldr	r0, [lr, #776]
	ldr	r5, [lr, #512]
	eor	r6, r0, fp
	vmov	s14, r6
	eor	r6, r2, r1
	eor	r8, r8, r6
	eor	r6, r7, r6
	eor	r8, r8, r5
	str	r8, [lr, #512]
	eor	r5, r0, r4
	ldr	fp, [lr, #772]
	eor	r5, r5, r10
	ldr	r4, [lr, #536]
	eor	r5, r5, r6
	eor	r5, r5, r4
	vmov	r4, s7
	str	r5, [lr, #536]
	eor	r6, r4, r6
	eor	r5, r5, ip
	str	r5, [lr, #792]
	vmov	r5, s2
	eor	ip, fp, r5
	eor	ip, ip, r9
	ldr	r5, [lr, #544]
	eor	ip, ip, r5
	str	ip, [lr, #544]
	eor	ip, ip, r2
	eor	r2, fp, r10
	str	ip, [lr, #800]
	ldr	r5, [lr, #564]
	ldr	ip, [lr, #768]
	eor	r2, r2, r3
	eor	r2, r2, r5
	eor	r8, r8, ip
	str	r8, [lr, #768]
	eor	r7, r7, ip
	str	r2, [lr, #564]
	vmov	r5, s12
	eor	r2, r2, r5
	vmov	r8, s11
	eor	r7, r7, r1
	str	r2, [lr, #820]
	vmov	r2, s0
	vmov	r1, s1
	eor	r5, r5, r2
	eor	r2, fp, r8
	vmov	r8, s3
	eor	r8, r8, r2
	vmov	s3, r8
	vmov	r8, s10
	eor	r2, r1, r2
	eor	r7, r7, r1
	eor	r8, r8, r2
	vmov	s1, r8
	eor	r6, r6, r2
	vmov	r2, s9
	vmov	r8, s14
	eor	r1, r2, r1
	eor	r1, r1, r8
	ldr	r8, [lr, #524]
	eor	r6, r6, r8
	str	r6, [lr, #524]
	vmov	r8, s5
	eor	r6, r6, r8
	eor	r8, fp, r8
	str	r6, [lr, #780]
	ldr	r6, [lr, #540]
	eor	r1, r1, r6
	vmov	r6, s1
	str	r1, [lr, #540]
	eor	r1, r1, r2
	str	r1, [lr, #796]
	eor	r1, r0, r4
	eor	r2, ip, r4
	eor	r2, r2, r5
	eor	ip, r10, ip
	eor	r2, r2, r3
	eor	r5, r1, r5
	ldr	r3, [lr, #532]
	eor	r7, r7, r5
	eor	r2, r2, r3
	str	r2, [lr, #532]
	eor	r8, r8, ip
	eor	r9, r9, r5
	ldr	r3, [lr, #516]
	vmov	r5, s3
	eor	r9, r9, r3
	str	r9, [lr, #516]
	vmov	r3, s14
	eor	r8, r8, r3
	eor	r9, r9, fp
	ldr	r3, [lr, #552]
	str	r9, [lr, #772]
	eor	r7, r7, r3
	vmov	r3, s11
	str	r7, [lr, #552]
	eor	r7, r7, r3
	str	r7, [lr, #808]
	vmov	r3, s6
	ldr	r7, [lr, #528]
	eor	r2, r2, r3
	str	r2, [lr, #788]
	vmov	r2, s8
	eor	r3, r3, ip
	eor	r3, r2, r3
	eor	r5, r5, r3
	eor	r5, r5, r7
	str	r5, [lr, #528]
	ldr	r7, [lr, #560]
	eor	r2, r2, r1
	eor	r6, r6, r2
	eor	r3, r3, r7
	vmov	r7, s15
	eor	r5, r5, r7
	eor	r7, r7, r1
	vmov	r1, s13
	eor	r7, r7, ip
	str	r5, [lr, #784]
	eor	r7, r7, r1
	ldr	r1, [lr, #520]
	str	r3, [lr, #560]
	eor	r7, r7, r1
	ldr	r1, [lr, #556]
	str	r7, [lr, #520]
	eor	r6, r6, r1
	eor	r7, r7, r0
	str	r6, [lr, #556]
	eor	r6, r6, r4
	str	r7, [lr, #776]
	str	r6, [lr, #812]
	ldr	r0, [lr, #548]
	ldr	r1, [lr, #568]
	eor	r8, r8, r0
	str	r8, [lr, #548]
	eor	r8, r8, r10
	eor	r2, r2, r1
	vmov	r0, s0
	eor	r3, r3, r0
	vmov	r1, s2
	str	r2, [lr, #568]
	str	r3, [lr, #816]
	eor	r2, r2, r1
	str	r8, [lr, #804]
	vmov	r3, s4
	str	r2, [lr, #824]
	add	lr, lr, #64
	cmp	r3, lr
	bne	.L3
	vmov	r0, s16
	vmov	s15, r0
	mov	fp, r0
.L4:
	ldr	r1, [fp, #1288]
	ldr	r2, [fp, #1292]
	ldr	r4, [fp, #1296]
	ldr	r5, [fp, #1300]
	ldr	r6, [fp, #1304]
	ldr	r7, [fp, #1308]
	ldr	r8, [fp, #1312]
	ldr	r9, [fp, #1316]
	ldr	r10, [fp, #1320]
	ldr	ip, [fp, #1324]
	ldr	lr, [fp, #1328]
	vmov	s11, r8
	ldr	r0, [fp, #1284]
	vmov	s8, r9
	vmov	s1, r4
	vmov	s0, r5
	vmov	s6, r10
	vmov	s5, r1
	ldr	r5, [fp, #1332]
	ldr	r4, [fp, #1336]
	vmov	s13, ip
	vmov	s2, r2
	ldr	r2, [fp, #1340]
	vmov	s3, r4
	vmov	s4, r5
	vmov	s10, r0
	vmov	s12, r2
	eor	r4, r6, r5
	eor	r5, r1, r2
	eor	r1, r0, r10
	vmov	s7, r1
	vmov	s9, lr
	ldr	r10, [fp, #1048]
	eor	r1, r6, r9
	eor	r9, r0, lr
	ldr	r0, [fp, #1280]
	eor	lr, r8, r5
	eor	r8, r2, r7
	eor	r2, r6, ip
	vmov	s14, r8
	vmov	ip, s3
	eor	r8, r7, ip
	eor	r4, r4, r8
	eor	r4, r4, r9
	vmov	s16, r4
	vmov	r4, s2
	eor	ip, r4, lr
	eor	r1, r1, ip
	eor	r1, r1, r10
	vmov	r10, s7
	eor	r9, r2, r9
	eor	r2, r4, r2
	str	r1, [fp, #1048]
	eor	r1, r1, r6
	eor	lr, r8, lr
	vmov	s17, ip
	vmov	s7, r2
	str	r1, [fp, #1304]
	ldr	r1, [fp, #1052]
	vmov	ip, s4
	eor	lr, lr, r1
	vmov	r1, s1
	str	lr, [fp, #1052]
	eor	r6, r1, r8
	eor	lr, lr, r7
	str	lr, [fp, #1308]
	ldr	lr, [fp, #1060]
	eor	r6, r6, r5
	eor	r5, r0, r5
	eor	r5, r5, r2
	eor	r5, r5, r10
	eor	r5, r5, lr
	vmov	lr, s8
	str	r5, [fp, #1060]
	eor	r5, r5, lr
	str	r5, [fp, #1316]
	vmov	r5, s11
	eor	r4, r5, r7
	eor	r7, lr, r7
	eor	lr, r1, lr
	vmov	r1, s14
	eor	r1, r1, lr
	eor	r4, r4, ip
	eor	r4, r4, r10
	vmov	s8, r4
	eor	r4, r0, ip
	eor	r7, r7, r4
	eor	r10, r4, r10
	eor	r7, r7, r9
	ldr	ip, [fp, #1056]
	ldr	r0, [fp, #1028]
	eor	r7, r7, r0
	str	r7, [fp, #1028]
	vmov	r0, s10
	eor	r7, r7, r0
	str	r7, [fp, #1284]
	vmov	r7, s0
	eor	r0, r0, r8
	eor	r0, r0, r2
	eor	r8, r7, r8
	eor	r0, r0, ip
	vmov	ip, s9
	str	r0, [fp, #1056]
	eor	r0, r0, r5
	str	r0, [fp, #1312]
	vmov	r0, s13
	eor	r2, r0, ip
	ldr	r0, [fp, #1080]
	eor	r6, r6, r2
	eor	r6, r6, r0
	str	r6, [fp, #1080]
	vmov	r0, s3
	eor	r6, r6, r0
	str	r6, [fp, #1336]
	ldr	r6, [fp, #1072]
	eor	r0, ip, r4
	eor	r4, r7, r4
	eor	r1, r1, r4
	eor	r4, r5, r4
	eor	r5, r5, lr
	eor	r1, r1, r6
	vmov	r6, s17
	eor	r10, r10, r5
	eor	r4, r4, r2
	ldr	r2, [fp, #1044]
	str	r1, [fp, #1072]
	eor	r1, r1, ip
	eor	r4, r4, r2
	ldr	ip, [fp, #1036]
	str	r4, [fp, #1044]
	eor	r4, r4, r7
	vmov	r7, s12
	str	r4, [fp, #1300]
	eor	r5, r7, r5
	str	r1, [fp, #1328]
	vmov	r1, s5
	eor	lr, r1, lr
	vmov	r4, s13
	eor	lr, lr, r8
	eor	lr, lr, r9
	ldr	r2, [fp, #1068]
	ldr	r9, [fp, #1076]
	eor	lr, lr, r2
	vmov	r2, s6
	eor	r8, r2, r8
	eor	r6, r6, r8
	str	lr, [fp, #1068]
	eor	lr, lr, r4
	eor	r4, r4, r6
	eor	r4, r4, ip
	eor	r0, r0, r6
	vmov	ip, s4
	vmov	r6, s16
	str	lr, [fp, #1324]
	eor	r6, r6, r5
	str	r4, [fp, #1036]
	eor	r6, r6, r9
	vmov	r9, s7
	eor	r5, r9, r5
	str	r6, [fp, #1076]
	eor	r9, ip, r9
	eor	r9, r9, r8
	ldr	r8, [fp, #1032]
	eor	r6, r6, ip
	eor	r5, r5, r8
	ldr	r8, [fp, #1064]
	str	r5, [fp, #1032]
	eor	r5, r5, r1
	eor	r0, r0, r8
	ldr	r1, [fp, #1040]
	ldr	r8, [fp, #1084]
	eor	r10, r10, r1
	str	r0, [fp, #1064]
	eor	r9, r9, r8
	eor	r0, r0, r2
	str	r0, [fp, #1320]
	ldr	r0, [fp, #1024]
	vmov	r8, s2
	str	r10, [fp, #1040]
	eor	r4, r4, r8
	str	r6, [fp, #1332]
	str	r5, [fp, #1288]
	str	r4, [fp, #1292]
	vmov	r1, s1
	eor	r10, r10, r1
	vmov	r1, s8
	str	r9, [fp, #1084]
	str	r10, [fp, #1296]
	eor	r9, r9, r7
	eor	r1, r1, r0
	str	r1, [fp, #1024]
	ldr	r0, [fp, #1280]
	str	r9, [fp, #1340]
	eor	r1, r1, r0
	str	r1, [fp, #1280]
	add	fp, fp, #64
	cmp	r3, fp
	bne	.L4
	vmov	r0, s15
	vmov	s18, r0
	mov	lr, r0
.L5:
	ldr	r1, [lr, #1812]
	ldr	r2, [lr, #1816]
	ldr	r4, [lr, #1820]
	ldr	r5, [lr, #1824]
	ldr	r6, [lr, #1828]
	ldr	r7, [lr, #1832]
	ldr	r8, [lr, #1836]
	ldr	r9, [lr, #1840]
	ldr	r10, [lr, #1844]
	ldr	fp, [lr, #1848]
	ldr	ip, [lr, #1852]
	vmov	s0, r10
	eor	r0, r4, r7
	vmov	s2, r0
	eor	r0, r2, r6
	vmov	s3, r6
	vmov	s4, r7
	vmov	s5, r9
	ldr	r9, [lr, #1808]
	vmov	s1, r1
	vmov	s6, r2
	ldr	r10, [lr, #1544]
	vmov	s7, r8
	eor	r2, r8, r9
	ldr	r7, [lr, #1804]
	ldr	r6, [lr, #1800]
	eor	r8, r4, r0
	vmov	s8, r9
	eor	r1, r9, r4
	eor	r9, r5, ip
	eor	r2, r2, r9
	eor	r2, r2, r0
	eor	r2, r2, r10
	str	r2, [lr, #1544]
	eor	r2, r2, r6
	str	r2, [lr, #1800]
	eor	r2, fp, r9
	eor	r9, r6, r9
	eor	r9, r7, r9
	vmov	s9, r5
	vmov	s11, fp
	eor	r8, r8, r9
	ldr	r10, [lr, #1560]
	ldr	r5, [lr, #1796]
	eor	r8, r8, r10
	vmov	r10, s6
	str	r8, [lr, #1560]
	eor	r8, r8, r10
	str	r8, [lr, #1816]
	eor	r8, r10, ip
	eor	r10, r6, r10
	vmov	s6, r9
	vmov	r9, s5
	eor	r6, r6, r9
	eor	r10, r10, r2
	ldr	r9, [lr, #1564]
	vmov	s12, r0
	eor	r10, r10, r9
	str	r10, [lr, #1564]
	eor	r10, r10, r4
	str	r10, [lr, #1820]
	vmov	r9, s7
	ldr	r10, [lr, #1792]
	eor	r4, r9, r4
	eor	r9, r10, r2
	vmov	s10, r10
	vmov	fp, s1
	vmov	r10, s4
	eor	r0, r10, fp
	vmov	fp, s0
	eor	r10, fp, r0
	eor	fp, r5, r0
	vmov	s13, fp
	eor	fp, r4, r0
	eor	r0, r0, r6
	eor	r9, r9, r6
	vmov	s14, r6
	eor	fp, fp, r2
	ldr	r6, [lr, #1548]
	eor	r0, r0, r1
	eor	fp, fp, r6
	str	fp, [lr, #1548]
	eor	fp, fp, r7
	str	fp, [lr, #1804]
	eor	r7, r7, r4
	eor	r10, r7, r10
	eor	r8, r8, r10
	eor	r9, r9, r10
	ldr	r6, [lr, #1576]
	ldr	fp, [lr, #1588]
	eor	r9, r9, r6
	ldr	r6, [lr, #1596]
	str	r9, [lr, #1576]
	eor	r8, r8, r6
	vmov	r6, s4
	str	r8, [lr, #1596]
	eor	r8, r8, ip
	str	r8, [lr, #1852]
	eor	r9, r9, r6
	vmov	r8, s1
	eor	ip, ip, r8
	str	r9, [lr, #1832]
	vmov	r9, s12
	eor	r10, r5, r9
	eor	r2, r2, r10
	eor	r2, r2, r1
	eor	r2, r2, fp
	eor	ip, ip, r1
	eor	r6, r6, r10
	vmov	r1, s11
	eor	r10, r1, r10
	eor	r0, r0, r10
	eor	r7, r7, r10
	ldr	r10, [lr, #1580]
	str	r2, [lr, #1588]
	eor	r0, r0, r10
	str	r0, [lr, #1580]
	vmov	r10, s7
	eor	r0, r0, r10
	str	r0, [lr, #1836]
	ldr	r0, [lr, #1568]
	vmov	fp, s9
	eor	r7, r7, r0
	vmov	r0, s10
	eor	r10, r0, r10
	str	r7, [lr, #1568]
	eor	r7, r7, fp
	str	r7, [lr, #1824]
	vmov	r7, s0
	eor	r2, r2, r7
	str	r2, [lr, #1844]
	eor	fp, fp, r7
	vmov	r8, s5
	eor	r6, r6, r10
	vmov	r2, s6
	eor	r6, r6, r2
	eor	r7, r7, r8
	eor	r7, r7, r9
	vmov	r2, s2
	ldr	r9, [lr, #1572]
	eor	r2, r2, fp
	eor	r6, r6, r9
	vmov	r9, s8
	ldr	r5, [lr, #1536]
	eor	fp, r9, fp
	eor	r2, r2, r5
	eor	r10, r8, r10
	str	r2, [lr, #1536]
	eor	r2, r2, r0
	str	r2, [lr, #1792]
	vmov	r5, s3
	str	r6, [lr, #1572]
	eor	r6, r6, r5
	vmov	r2, s13
	eor	r0, r0, r5
	eor	r2, r2, fp
	eor	r7, r7, r4
	eor	r10, r10, fp
	str	r6, [lr, #1828]
	eor	ip, ip, r0
	eor	r2, r2, r0
	ldr	r0, [lr, #1540]
	eor	r7, r7, r0
	ldr	r0, [lr, #1552]
	str	r7, [lr, #1540]
	eor	r2, r2, r0
	ldr	r0, [lr, #1584]
	str	r2, [lr, #1552]
	eor	ip, ip, r0
	eor	r2, r2, r9
	str	ip, [lr, #1584]
	eor	ip, ip, r8
	eor	r9, r9, r1
	str	ip, [lr, #1840]
	str	r2, [lr, #1808]
	eor	r9, r9, r4
	vmov	r0, s14
	eor	r9, r9, r0
	ldr	r0, [lr, #1592]
	eor	r9, r9, r0
	ldr	r0, [lr, #1796]
	str	r9, [lr, #1592]
	eor	r7, r7, r0
	ldr	r0, [lr, #1556]
	eor	r9, r9, r1
	eor	r10, r10, r0
	str	r7, [lr, #1796]
	str	r10, [lr, #1556]
	vmov	r0, s1
	eor	r10, r10, r0
	str	r9, [lr, #1848]
	str	r10, [lr, #1812]
	add	lr, lr, #64
	cmp	r3, lr
	bne	.L5
	vmov	r0, s18
	add	r3, r0, #2304
	vmov	s22, r0
	add	ip, r0, #2048
.L6:
	ldr	r9, [ip, #264]
	ldr	r10, [ip, #268]
	ldr	fp, [ip, #272]
	ldr	lr, [ip, #276]
	ldr	r5, [ip, #280]
	ldr	r2, [ip, #284]
	ldr	r8, [ip, #288]
	ldr	r4, [ip, #292]
	ldr	r6, [ip, #296]
	ldr	r1, [ip, #300]
	ldr	r0, [ip, #304]
	vmov	s1, lr
	ldr	lr, [ip, #312]
	vmov	s2, r0
	vmov	s3, lr
	vmov	s0, r6
	ldr	r6, [ip, #308]
	ldr	r0, [ip, #316]
	eor	lr, r10, r4
	vmov	s4, r10
	ldr	r7, [ip, #56]
	eor	r10, r2, r6
	vmov	s5, r6
	vmov	s7, r0
	eor	r6, r8, fp
	vmov	s6, r8
	eor	r8, r9, r0
	eor	r0, r5, r4
	vmov	s8, r4
	eor	r4, r1, fp
	eor	r4, r4, r8
	eor	r4, r4, r10
	eor	r4, r4, r7
	vmov	s9, fp
	str	r4, [ip, #56]
	vmov	r7, s3
	eor	r4, r4, r7
	str	r4, [ip, #312]
	eor	r4, r9, r10
	vmov	fp, s2
	eor	r10, fp, r10
	vmov	s12, r9
	vmov	s11, lr
	vmov	fp, s1
	vmov	s10, r4
	eor	r4, fp, lr
	eor	r9, r6, r8
	eor	r4, r4, r9
	eor	r9, r7, r9
	ldr	lr, [ip, #28]
	eor	r7, r2, r7
	eor	r9, r9, lr
	str	r9, [ip, #28]
	eor	r9, r9, r2
	ldr	lr, [ip, #24]
	str	r9, [ip, #284]
	eor	r4, r4, lr
	str	r4, [ip, #24]
	eor	r4, r4, r5
	str	r4, [ip, #280]
	ldr	r4, [ip, #256]
	vmov	r2, s7
	eor	r9, r4, r1
	eor	r5, r5, r2
	eor	r9, r9, r6
	eor	r9, r9, r10
	ldr	lr, [ip, #20]
	eor	r8, r4, r8
	eor	r9, r9, lr
	str	r9, [ip, #20]
	eor	r9, r9, fp
	str	r9, [ip, #276]
	vmov	r9, s0
	vmov	r2, s4
	vmov	s3, r4
	eor	r4, r2, r1
	eor	r5, r5, r4
	vmov	s14, r5
	eor	fp, r0, r4
	vmov	s13, r1
	ldr	r5, [ip, #260]
	eor	fp, fp, r10
	eor	r0, r5, r0
	eor	lr, r9, r7
	eor	lr, lr, r0
	eor	r6, r6, r0
	eor	r1, r4, r8
	eor	lr, lr, r4
	ldr	r4, [ip, #32]
	eor	r0, r2, r0
	eor	lr, lr, r4
	ldr	r4, [ip, #4]
	ldr	r10, [ip, #8]
	eor	fp, fp, r4
	eor	r1, r1, r6
	eor	r1, r1, r10
	str	fp, [ip, #4]
	eor	fp, fp, r5
	str	fp, [ip, #260]
	str	lr, [ip, #32]
	vmov	r4, s6
	eor	lr, lr, r4
	str	lr, [ip, #288]
	vmov	fp, s1
	eor	lr, fp, r7
	str	r1, [ip, #8]
	vmov	r10, s12
	eor	r1, r1, r10
	str	r1, [ip, #264]
	eor	r4, r4, r9
	vmov	r1, s10
	eor	r1, r1, r4
	eor	r4, r8, r4
	vmov	s6, r1
	vmov	r1, s3
	eor	fp, r1, fp
	eor	r10, r10, r6
	eor	r0, r0, r4
	ldr	r5, [ip, #36]
	eor	fp, fp, r6
	eor	r0, r0, r5
	eor	r7, r7, r6
	ldr	r6, [ip, #52]
	str	r0, [ip, #36]
	eor	r7, r7, r6
	vmov	r5, s8
	eor	r0, r0, r5
	str	r0, [ip, #292]
	vmov	r0, s5
	str	r7, [ip, #52]
	eor	r7, r7, r0
	eor	r8, r0, r8
	str	r7, [ip, #308]
	eor	r0, r9, r0
	eor	fp, fp, r0
	ldr	r6, [ip, #16]
	vmov	r7, s2
	eor	fp, fp, r6
	str	fp, [ip, #16]
	vmov	r6, s9
	eor	fp, fp, r6
	str	fp, [ip, #272]
	eor	fp, r7, lr
	eor	r8, r8, fp
	vmov	r7, s11
	eor	r8, r8, r7
	vmov	r7, s14
	eor	r7, r7, fp
	eor	r7, r7, r0
	eor	r10, r10, fp
	ldr	r0, [ip, #44]
	eor	r10, r10, r0
	ldr	r0, [ip, #60]
	str	r10, [ip, #44]
	eor	r7, r7, r0
	vmov	r0, s13
	eor	r10, r10, r0
	str	r10, [ip, #300]
	ldr	r10, [ip, #40]
	eor	r0, r0, lr
	eor	r8, r8, r10
	str	r8, [ip, #40]
	eor	r8, r8, r9
	eor	r0, r0, r4
	ldr	r4, [ip, #12]
	str	r7, [ip, #60]
	vmov	r10, s7
	eor	r7, r7, r10
	eor	r10, r1, r10
	eor	r10, r10, r6
	eor	r10, r10, r5
	eor	r0, r0, r4
	str	r0, [ip, #12]
	eor	r0, r0, r2
	str	r0, [ip, #268]
	str	r7, [ip, #316]
	str	r8, [ip, #296]
	eor	r10, r10, lr
	ldr	r0, [ip, #48]
	vmov	r2, s6
	eor	r10, r10, r0
	vmov	r0, s2
	str	r10, [ip, #48]
	eor	r10, r10, r0
	ldr	r0, [ip, #0]
	str	r10, [ip, #304]
	eor	r2, r2, r0
	str	r2, [ip, #0]
	eor	r2, r2, r1
	str	r2, [ip, #256]
	add	ip, ip, #64
	cmp	r3, ip
	bne	.L6
	vmov	r0, s22
	add	r3, r0, #2816
	vmov	s16, r0
	add	r5, r0, #2560
.L7:
	ldr	r0, [r5, #256]
	ldr	r1, [r5, #260]
	ldr	r2, [r5, #264]
	ldr	r4, [r5, #268]
	ldr	r6, [r5, #272]
	ldr	r7, [r5, #276]
	ldr	r8, [r5, #280]
	ldr	r9, [r5, #284]
	ldr	r10, [r5, #288]
	ldr	fp, [r5, #292]
	ldr	ip, [r5, #296]
	ldr	lr, [r5, #300]
	vmov	s0, r1
	vmov	s2, fp
	vmov	s1, r2
	vmov	s3, ip
	ldr	r2, [r5, #308]
	ldr	fp, [r5, #312]
	ldr	ip, [r5, #316]
	ldr	r1, [r5, #304]
	vmov	s4, r8
	eor	r8, r4, r7
	vmov	s5, r8
	vmov	s6, lr
	eor	r8, lr, r9
	vmov	s7, r2
	eor	r2, r4, r8
	vmov	s8, r2
	eor	r2, ip, r9
	vmov	s9, r2
	vmov	s10, r9
	eor	r9, r7, r8
	eor	r8, r6, r8
	vmov	s11, r8
	eor	r8, r1, r9
	vmov	s12, r1
	eor	r1, ip, r0
	eor	lr, r6, r7
	eor	lr, lr, r1
	vmov	s13, lr
	eor	r2, r10, r0
	eor	r9, fp, r9
	vmov	lr, s7
	vmov	s14, r0
	eor	r0, lr, r8
	vmov	s15, r8
	eor	r2, r2, r0
	ldr	r8, [r5, #20]
	vmov	s17, r1
	eor	r2, r2, r8
	str	r2, [r5, #20]
	eor	r2, r2, r7
	str	r2, [r5, #276]
	vmov	r2, s4
	vmov	r8, s3
	eor	r7, r4, r2
	eor	r7, r7, r8
	eor	r7, r7, r0
	ldr	r0, [r5, #60]
	eor	r7, r7, r0
	str	r7, [r5, #60]
	eor	r7, r7, ip
	str	r7, [r5, #316]
	vmov	r7, s2
	eor	r0, r10, r6
	vmov	r6, s1
	eor	ip, r7, lr
	eor	r7, r6, lr
	vmov	lr, s11
	vmov	s11, ip
	eor	lr, lr, r7
	ldr	ip, [r5, #56]
	eor	lr, lr, ip
	str	lr, [r5, #56]
	eor	lr, lr, fp
	vmov	ip, s0
	str	lr, [r5, #312]
	eor	lr, ip, r2
	eor	r2, r4, r1
	eor	r9, r9, r2
	eor	r1, r10, r8
	eor	r2, r6, r2
	ldr	r10, [r5, #12]
	eor	r9, r9, r1
	eor	r9, r9, r10
	eor	r10, r6, r0
	str	r9, [r5, #12]
	eor	r9, r9, r4
	str	r9, [r5, #268]
	vmov	r4, s12
	vmov	r6, s10
	vmov	s18, r10
	eor	r10, ip, r6
	eor	r10, r10, r1
	eor	r10, r10, r7
	vmov	r7, s11
	ldr	r1, [r5, #0]
	eor	r9, r4, lr
	eor	r10, r10, r1
	str	r10, [r5, #0]
	vmov	r1, s14
	eor	r10, r10, r1
	eor	r1, r1, r7
	str	r10, [r5, #256]
	eor	r7, fp, r7
	eor	r10, r6, r7
	vmov	r6, s13
	vmov	s11, fp
	eor	r6, r6, r10
	vmov	fp, s15
	eor	r7, fp, r7
	ldr	fp, [r5, #48]
	eor	r10, r0, r10
	eor	r6, r6, fp
	str	r6, [r5, #48]
	eor	r6, r6, r4
	str	r6, [r5, #304]
	eor	r7, r7, r2
	ldr	r4, [r5, #40]
	eor	r10, r10, r9
	eor	r7, r7, r4
	ldr	r4, [r5, #52]
	str	r7, [r5, #40]
	eor	r7, r7, r8
	eor	r10, r10, r4
	eor	r8, r8, lr
	str	r7, [r5, #296]
	vmov	r4, s8
	eor	r9, r4, r9
	eor	r0, r0, r8
	str	r10, [r5, #52]
	vmov	r6, s7
	eor	r10, r10, r6
	ldr	r6, [r5, #4]
	eor	r9, r9, r1
	eor	r9, r9, r6
	str	r9, [r5, #4]
	vmov	r6, s6
	eor	r9, r9, ip
	str	r9, [r5, #260]
	eor	r0, r0, r1
	ldr	r1, [r5, #16]
	str	r10, [r5, #308]
	eor	r0, r0, r1
	eor	lr, r6, lr
	vmov	r7, s17
	eor	lr, lr, r7
	eor	r2, r8, r2
	ldr	r7, [r5, #36]
	str	r0, [r5, #16]
	eor	r2, r2, r7
	ldr	r1, [r5, #272]
	str	r2, [r5, #36]
	eor	r0, r0, r1
	vmov	r7, s2
	eor	r2, r2, r7
	str	r2, [r5, #292]
	str	r0, [r5, #272]
	vmov	r1, s11
	eor	r8, r1, r8
	vmov	r0, s18
	eor	r7, r7, r0
	vmov	r2, s5
	vmov	r9, s15
	eor	r9, r9, r7
	eor	lr, lr, r7
	eor	r2, r2, r7
	vmov	r7, s4
	eor	r1, r7, r1
	eor	r1, r1, r0
	vmov	r0, s9
	eor	r1, r1, r0
	eor	r2, r2, r0
	ldr	r0, [r5, #28]
	eor	r9, r9, r8
	eor	r1, r1, r0
	ldr	r0, [r5, #8]
	str	r1, [r5, #28]
	eor	lr, lr, r0
	str	lr, [r5, #8]
	vmov	r0, s1
	eor	lr, lr, r0
	vmov	r0, s10
	eor	r1, r1, r0
	str	lr, [r5, #264]
	str	r1, [r5, #284]
	eor	r4, r4, r8
	ldr	r0, [r5, #32]
	eor	r4, r4, r0
	ldr	r0, [r5, #288]
	str	r4, [r5, #32]
	eor	r4, r4, r0
	ldr	r0, [r5, #44]
	str	r4, [r5, #288]
	eor	r9, r9, r0
	str	r9, [r5, #44]
	ldr	r0, [r5, #24]
	eor	r9, r9, r6
	eor	r2, r2, r0
	str	r2, [r5, #24]
	eor	r2, r2, r7
	str	r2, [r5, #280]
	str	r9, [r5, #300]
	adds	r5, r5, #64
	cmp	r3, r5
	bne	.L7
	vmov	r0, s16
	add	r3, r0, #3328
	vmov	s13, r0
	add	lr, r0, #3072
.L8:
	ldr	r6, [lr, #276]
	ldr	r2, [lr, #280]
	ldr	r4, [lr, #284]
	ldr	fp, [lr, #288]
	ldr	r10, [lr, #292]
	ldr	r7, [lr, #296]
	ldr	r8, [lr, #308]
	ldr	r0, [lr, #312]
	ldr	ip, [lr, #316]
	vmov	s0, r7
	ldr	r5, [lr, #304]
	ldr	r1, [lr, #268]
	ldr	r9, [lr, #272]
	vmov	s1, r6
	ldr	r6, [lr, #260]
	ldr	r7, [lr, #300]
	vmov	s2, r6
	ldr	r6, [lr, #264]
	vmov	s3, r4
	eor	r4, r7, r5
	vmov	s4, r5
	eor	r5, r2, r4
	vmov	s5, r5
	eor	r5, r2, r10
	eor	r2, fp, ip
	vmov	s6, r10
	eor	r10, r6, r8
	vmov	s7, r6
	eor	r6, r9, r2
	vmov	s8, r8
	eor	r8, r1, r2
	vmov	s11, r8
	vmov	s9, r2
	ldr	r8, [lr, #256]
	vmov	s12, r6
	eor	r4, r4, r10
	vmov	r2, s3
	vmov	s10, r1
	eor	r1, r2, r0
	vmov	s14, r8
	eor	r6, r8, r7
	eor	r8, ip, r9
	eor	r8, r8, r1
	ldr	ip, [lr, #56]
	eor	r8, r8, r4
	eor	r8, r8, ip
	str	r8, [lr, #56]
	eor	r8, r8, r0
	eor	r0, r2, r5
	eor	r0, r0, r4
	ldr	r4, [lr, #4]
	str	r8, [lr, #312]
	eor	r0, r0, r4
	vmov	r4, s2
	str	r0, [lr, #4]
	eor	r0, r0, r4
	str	r0, [lr, #260]
	eor	r0, fp, r2
	eor	r8, r4, r5
	vmov	ip, s1
	eor	r4, r2, r8
	vmov	r2, s12
	eor	r0, r0, r10
	eor	r5, ip, r5
	vmov	s12, r4
	eor	r2, r2, r4
	ldr	r4, [lr, #52]
	eor	r2, r2, r4
	str	r2, [lr, #52]
	vmov	r4, s8
	eor	r2, r2, r4
	str	r2, [lr, #308]
	eor	r2, ip, r1
	vmov	ip, s6
	eor	r4, ip, r2
	vmov	s15, r2
	eor	r2, r7, r9
	vmov	r7, s11
	eor	r2, r2, r7
	vmov	s16, r4
	eor	r1, r1, r8
	eor	r2, r2, r8
	ldr	r4, [lr, #8]
	eor	r2, r2, r4
	str	r2, [lr, #8]
	vmov	r4, s7
	eor	r2, r2, r4
	str	r2, [lr, #264]
	eor	r2, r4, r7
	eor	r5, r5, r2
	eor	r2, r2, r6
	ldr	r6, [lr, #36]
	eor	r8, r8, r2
	eor	r8, r8, r6
	str	r8, [lr, #36]
	eor	r8, r8, ip
	ldr	r6, [lr, #24]
	str	r8, [lr, #292]
	eor	r5, r5, r6
	ldr	r6, [lr, #280]
	str	r5, [lr, #24]
	eor	r5, r5, r6
	str	r5, [lr, #280]
	vmov	r5, s14
	vmov	r6, s4
	eor	ip, r5, ip
	eor	ip, ip, r6
	eor	ip, ip, r7
	eor	ip, ip, r10
	vmov	r8, s0
	vmov	r7, s10
	eor	r10, r7, r8
	eor	r0, r0, r10
	eor	r1, r1, r10
	ldr	r10, [lr, #32]
	eor	r1, r1, r10
	str	r1, [lr, #32]
	eor	r1, r1, fp
	str	r1, [lr, #288]
	ldr	r1, [lr, #0]
	ldr	r10, [lr, #20]
	eor	r0, r0, r1
	str	r0, [lr, #0]
	eor	r0, r0, r5
	str	r0, [lr, #256]
	ldr	r1, [lr, #48]
	vmov	r0, s16
	eor	r5, r5, r9
	eor	r0, r0, r5
	eor	r0, r0, r1
	str	r0, [lr, #48]
	eor	r0, r0, r6
	str	r0, [lr, #304]
	vmov	r0, s8
	eor	r5, fp, r5
	eor	r0, r0, r5
	vmov	r1, s2
	vmov	r5, s5
	eor	r6, r5, r0
	eor	r6, r6, r10
	eor	fp, r1, fp
	vmov	r10, s1
	str	r6, [lr, #20]
	eor	r6, r6, r10
	str	r6, [lr, #276]
	eor	fp, fp, r5
	eor	r10, r8, r10
	vmov	r6, s12
	eor	r10, r10, r6
	eor	r10, r10, r0
	ldr	r0, [lr, #16]
	eor	r10, r10, r0
	str	r10, [lr, #16]
	eor	r10, r10, r9
	vmov	r0, s15
	eor	r9, r9, r0
	eor	r0, r8, r0
	eor	r1, r1, r0
	eor	r4, r4, r9
	eor	r1, r1, r2
	vmov	r2, s9
	str	r10, [lr, #272]
	eor	r2, r2, r4
	eor	fp, fp, r4
	ldr	r4, [lr, #28]
	eor	ip, ip, r0
	eor	r2, r2, r4
	str	r2, [lr, #28]
	vmov	r4, s3
	eor	r2, r2, r4
	str	r2, [lr, #284]
	ldr	r2, [lr, #12]
	eor	r1, r1, r2
	str	r1, [lr, #12]
	eor	r1, r1, r7
	eor	r7, r7, r0
	ldr	r2, [lr, #44]
	eor	r7, r7, r5
	eor	fp, fp, r2
	str	r1, [lr, #268]
	str	fp, [lr, #44]
	ldr	r0, [lr, #300]
	eor	fp, fp, r0
	ldr	r0, [lr, #60]
	str	fp, [lr, #300]
	eor	r7, r7, r0
	ldr	r0, [lr, #40]
	str	r7, [lr, #60]
	eor	ip, ip, r0
	ldr	r0, [lr, #316]
	str	ip, [lr, #40]
	eor	ip, ip, r8
	eor	r7, r7, r0
	str	ip, [lr, #296]
	str	r7, [lr, #316]
	add	lr, lr, #64
	cmp	r3, lr
	bne	.L8
	vmov	r0, s13
	add	r3, r0, #3840
	add	r9, r0, #3584
.L9:
	ldr	r5, [r9, #264]
	ldr	r6, [r9, #268]
	ldr	r7, [r9, #272]
	ldr	r8, [r9, #276]
	ldr	r10, [r9, #280]
	ldr	fp, [r9, #284]
	ldr	ip, [r9, #288]
	ldr	lr, [r9, #292]
	ldr	r1, [r9, #296]
	ldr	r4, [r9, #300]
	ldr	r0, [r9, #304]
	vmov	s0, r1
	ldr	r1, [r9, #308]
	ldr	r2, [r9, #312]
	vmov	s1, r7
	ldr	r7, [r9, #316]
	vmov	s2, r2
	vmov	s5, lr
	eor	r2, r1, r0
	vmov	s3, r1
	eor	r1, ip, r8
	vmov	s4, ip
	eor	ip, lr, r1
	vmov	s6, r1
	eor	lr, r10, r1
	eor	r1, r2, lr
	eor	ip, ip, r2
	eor	r2, fp, r2
	eor	lr, r7, lr
	vmov	s7, r7
	vmov	s8, r2
	eor	r7, r4, r2
	vmov	s9, r6
	eor	r2, r5, r6
	eor	r6, r10, r0
	eor	r6, r6, r8
	vmov	s10, r6
	vmov	r6, s2
	vmov	s11, r0
	eor	r0, r5, r6
	vmov	s12, r5
	eor	ip, ip, r0
	vmov	s13, ip
	vmov	r5, s1
	eor	r0, r5, r0
	ldr	ip, [r9, #56]
	eor	r7, r7, r0
	eor	r7, r7, ip
	str	r7, [r9, #56]
	eor	r7, r7, r6
	str	r7, [r9, #312]
	vmov	r7, s5
	eor	ip, r7, fp
	vmov	s14, fp
	ldr	fp, [r9, #260]
	ldr	r7, [r9, #256]
	vmov	s15, fp
	eor	fp, r7, r4
	eor	r1, r1, fp
	vmov	s16, fp
	ldr	fp, [r9, #20]
	vmov	s2, r2
	eor	r1, r1, fp
	str	r1, [r9, #20]
	eor	r1, r1, r8
	eor	r8, r5, r8
	str	r1, [r9, #276]
	eor	r8, r8, r6
	eor	r8, r8, ip
	eor	ip, r2, ip
	eor	ip, ip, lr
	ldr	r1, [r9, #24]
	eor	lr, r0, lr
	eor	ip, ip, r1
	ldr	r1, [r9, #28]
	str	ip, [r9, #24]
	eor	lr, lr, r1
	eor	ip, ip, r10
	str	ip, [r9, #280]
	vmov	r1, s15
	str	lr, [r9, #28]
	vmov	fp, s14
	eor	lr, lr, fp
	str	lr, [r9, #284]
	vmov	ip, s0
	eor	r10, r1, r10
	eor	fp, ip, fp
	vmov	lr, s6
	vmov	r5, s3
	eor	ip, r7, r5
	eor	lr, fp, lr
	eor	r8, r8, ip
	vmov	s6, ip
	ldr	ip, [r9, #48]
	vmov	r2, s9
	eor	r8, r8, ip
	vmov	ip, s11
	str	r8, [r9, #48]
	eor	r8, r8, ip
	str	r8, [r9, #304]
	eor	ip, ip, r10
	eor	ip, ip, r0
	vmov	r8, s10
	eor	ip, ip, lr
	ldr	r0, [r9, #44]
	vmov	s11, fp
	eor	ip, ip, r0
	str	ip, [r9, #44]
	eor	ip, ip, r4
	vmov	r0, s7
	eor	r4, r4, r0
	str	ip, [r9, #300]
	eor	ip, r1, r6
	eor	r8, r8, r4
	eor	r6, r6, r10
	vmov	s10, r10
	eor	r10, r2, fp
	vmov	fp, s13
	eor	r8, r8, r10
	ldr	r2, [r9, #60]
	eor	fp, fp, r10
	eor	r8, r8, r2
	str	r8, [r9, #60]
	eor	r8, r8, r0
	str	r8, [r9, #316]
	vmov	r2, s8
	eor	r0, r0, r2
	ldr	r8, [r9, #32]
	eor	r6, r6, r10
	eor	r6, r6, r8
	str	r6, [r9, #32]
	vmov	r8, s4
	eor	r6, r6, r8
	str	r6, [r9, #288]
	vmov	r6, s12
	vmov	s7, r0
	eor	r0, r1, r6
	eor	r0, r0, r8
	eor	r0, r0, r5
	eor	r0, r0, r10
	ldr	r10, [r9, #0]
	eor	r0, r0, r10
	str	r0, [r9, #0]
	eor	r0, r0, r7
	eor	r7, r7, r4
	str	r0, [r9, #256]
	eor	ip, ip, r7
	eor	ip, ip, lr
	eor	fp, fp, r7
	vmov	r0, s10
	ldr	lr, [r9, #40]
	eor	r7, r0, r7
	eor	fp, fp, lr
	vmov	r10, s2
	eor	r7, r7, r10
	ldr	r10, [r9, #12]
	ldr	lr, [r9, #36]
	eor	ip, ip, r10
	eor	r7, r7, lr
	vmov	r10, s5
	str	r7, [r9, #36]
	eor	r7, r7, r10
	eor	r0, r10, r0
	str	r7, [r9, #292]
	eor	r7, r6, r0
	eor	r7, r7, r2
	vmov	r2, s16
	eor	r7, r7, r2
	ldr	r2, [r9, #4]
	str	ip, [r9, #12]
	eor	r7, r7, r2
	str	r7, [r9, #4]
	eor	r7, r7, r1
	str	r7, [r9, #260]
	vmov	r1, s1
	eor	r0, r1, r0
	eor	r8, r8, r0
	vmov	r2, s11
	vmov	r0, s7
	str	fp, [r9, #40]
	vmov	lr, s0
	eor	fp, fp, lr
	str	fp, [r9, #296]
	vmov	fp, s9
	eor	ip, ip, fp
	str	ip, [r9, #268]
	eor	r4, r4, r8
	eor	r0, r0, r8
	vmov	r7, s6
	eor	r2, r2, r8
	eor	r2, r2, r7
	ldr	r7, [r9, #16]
	eor	r2, r2, r7
	str	r2, [r9, #16]
	eor	r2, r2, r1
	ldr	r7, [r9, #52]
	ldr	r1, [r9, #8]
	eor	r0, r0, r7
	str	r0, [r9, #52]
	eor	r4, r4, r1
	str	r4, [r9, #8]
	eor	r0, r0, r5
	eor	r4, r4, r6
	str	r2, [r9, #272]
	str	r4, [r9, #264]
	str	r0, [r9, #308]
	add	r9, r9, #64
	cmp	r3, r9
	bne	.L9
	vpop	{s16-s22}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	btfy_gf2t16_s3_full_asm, .-btfy_gf2t16_s3_full_asm
	.global	ibtfy_gf2t16_s3_full_asm
	.syntax unified
	.thumb
	.thumb_func
	.type	ibtfy_gf2t16_s3_full_asm, %function
ibtfy_gf2t16_s3_full_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16-s22}
	add	r2, r0, #256
	vmov	s22, r0
	vmov	s0, r2
	mov	fp, r0
.L139:
	ldr	r3, [fp]
	ldr	r4, [fp, #284]
	ldr	r7, [fp, #256]
	ldr	r6, [fp, #260]
	ldr	r1, [fp, #264]
	eors	r7, r7, r3
	ldr	r9, [fp, #4]
	ldr	r3, [fp, #8]
	ldr	r2, [fp, #268]
	ldr	r0, [fp, #272]
	eors	r1, r1, r3
	ldr	r3, [fp, #12]
	eors	r2, r2, r3
	ldr	ip, [fp, #20]
	ldr	r3, [fp, #16]
	eor	r10, r0, r3
	ldr	r5, [fp, #276]
	ldr	r3, [fp, #280]
	ldr	r0, [fp, #24]
	str	r10, [fp, #272]
	eors	r3, r3, r0
	ldr	r0, [fp, #28]
	str	r3, [fp, #280]
	eor	lr, r0, r4
	ldr	r4, [fp, #288]
	ldr	r0, [fp, #32]
	str	lr, [fp, #284]
	eor	r8, r0, r4
	str	r1, [fp, #264]
	str	r2, [fp, #268]
	eor	r2, r2, r8
	eors	r3, r3, r2
	ldr	r4, [fp, #36]
	vmov	s1, r3
	eor	r5, r5, ip
	ldr	r3, [fp, #292]
	str	r5, [fp, #276]
	eor	r5, r5, r8
	eor	r6, r9, r6
	eor	r0, r5, ip
	eor	ip, r4, r3
	eor	r3, r7, r4
	str	r7, [fp, #256]
	str	r6, [fp, #260]
	str	r8, [fp, #288]
	str	ip, [fp, #292]
	vmov	s5, r0
	vmov	s6, r3
	ldr	r4, [fp, #296]
	ldr	r0, [fp, #40]
	eor	r3, r0, r4
	vmov	r4, s1
	ldr	r0, [fp, #60]
	str	r3, [fp, #296]
	eors	r3, r3, r6
	eors	r6, r6, r4
	ldr	r4, [fp, #316]
	eors	r4, r4, r0
	str	r4, [fp, #316]
	eors	r4, r4, r1
	eor	r10, r4, r10
	eor	r0, r10, ip
	eor	ip, r0, r7
	eor	r7, r6, r1
	eor	r1, ip, r9
	vmov	s4, r1
	ldr	r1, [fp, #24]
	vmov	s2, r7
	eors	r0, r0, r2
	eors	r1, r1, r0
	ldr	r7, [fp, #52]
	str	r1, [fp, #24]
	ldr	r1, [fp, #308]
	ldr	r9, [fp, #48]
	eors	r1, r1, r7
	ldr	r7, [fp, #304]
	str	r1, [fp, #308]
	eor	r7, r9, r7
	eor	r1, lr, r1
	str	r7, [fp, #304]
	eors	r7, r7, r1
	eors	r0, r0, r7
	eor	r7, r7, r8
	vmov	s3, r7
	eor	r8, r4, r8
	ldr	r7, [fp, #52]
	eor	r6, r6, r8
	eors	r1, r1, r3
	eors	r2, r2, r1
	eor	r1, r1, r8
	eor	r8, r6, r7
	ldr	r7, [fp]
	eors	r7, r7, r2
	str	r7, [fp]
	eors	r3, r3, r5
	ldr	r7, [fp, #16]
	eor	r1, r1, ip
	eor	r9, r3, r9
	eors	r7, r7, r1
	eor	r1, r9, r1
	str	r1, [fp, #48]
	vmov	r1, s6
	str	r7, [fp, #16]
	eors	r1, r1, r6
	str	r1, [fp, #36]
	eor	r1, r8, r0
	ldr	r7, [fp, #56]
	str	r1, [fp, #52]
	ldr	r1, [fp, #312]
	eors	r1, r1, r7
	str	r1, [fp, #312]
	eors	r4, r4, r1
	ldr	r1, [fp, #32]
	eors	r5, r5, r4
	eor	r4, r4, lr
	eors	r1, r1, r4
	eors	r1, r1, r6
	str	r1, [fp, #32]
	ldr	r1, [fp, #40]
	ldr	r6, [fp, #28]
	eor	r0, ip, r0
	eors	r1, r1, r5
	eors	r1, r1, r0
	eors	r5, r5, r6
	str	r5, [fp, #28]
	str	r1, [fp, #40]
	ldr	r5, [fp, #44]
	ldr	r1, [fp, #300]
	vmov	r6, s5
	eors	r2, r2, r5
	eors	r5, r5, r1
	eors	r3, r3, r5
	eors	r3, r3, r4
	vmov	r4, s1
	str	r5, [fp, #300]
	eor	r1, r10, r5
	eors	r4, r4, r5
	vmov	r5, s3
	eor	lr, lr, r7
	eors	r5, r5, r1
	eor	r1, lr, r1
	str	r1, [fp, #56]
	ldr	r1, [fp, #8]
	vmov	r7, s2
	eors	r1, r1, r4
	eors	r5, r5, r7
	eors	r4, r4, r6
	eor	r6, r1, ip
	eor	r1, r7, r3
	vmov	r7, s4
	eors	r7, r7, r5
	str	r7, [fp, #4]
	ldr	r7, [fp, #12]
	eors	r4, r4, r0
	ldr	r0, [fp, #60]
	str	r4, [fp, #20]
	eors	r2, r2, r3
	eors	r3, r3, r7
	str	r6, [fp, #8]
	str	r3, [fp, #12]
	eors	r2, r2, r5
	vmov	r3, s0
	str	r2, [fp, #44]
	eors	r1, r1, r0
	str	r1, [fp, #60]
	add	fp, fp, #64
	cmp	fp, r3
	bne	.L139
	vmov	fp, s22
.L140:
	ldr	r1, [fp, #784]
	vmov	s1, r1
	ldr	r5, [fp, #768]
	ldr	r4, [fp, #772]
	ldr	r2, [fp, #512]
	ldr	r1, [fp, #516]
	ldr	r7, [fp, #520]
	ldr	r0, [fp, #776]
	ldr	r6, [fp, #780]
	eors	r4, r4, r1
	ldr	r3, [fp, #528]
	ldr	r1, [fp, #524]
	vmov	s4, r4
	eors	r6, r6, r1
	vmov	r1, s1
	eors	r1, r1, r3
	eor	r10, r7, r0
	eors	r5, r5, r2
	str	r1, [fp, #784]
	eor	r0, r2, r4
	vmov	s6, r1
	ldr	r2, [fp, #532]
	ldr	r1, [fp, #788]
	vmov	s10, r0
	eors	r1, r1, r2
	eors	r7, r7, r6
	eors	r3, r3, r1
	vmov	s11, r7
	vmov	s13, r3
	ldr	r0, [fp, #536]
	ldr	r7, [fp, #540]
	ldr	r2, [fp, #796]
	ldr	r3, [fp, #792]
	str	r1, [fp, #788]
	str	r5, [fp, #768]
	str	r4, [fp, #772]
	eors	r2, r2, r7
	eor	r4, r0, r3
	str	r10, [fp, #776]
	str	r6, [fp, #780]
	str	r4, [fp, #792]
	vmov	s3, r5
	vmov	s7, r4
	str	r2, [fp, #796]
	ldr	r3, [fp, #800]
	vmov	s1, r2
	eors	r2, r2, r0
	ldr	r0, [fp, #544]
	ldr	r7, [fp, #548]
	vmov	s15, r2
	eors	r3, r3, r0
	eor	r4, r1, r3
	ldr	r1, [fp, #804]
	vmov	s2, r4
	eor	r4, r7, r1
	mov	r2, r4
	ldr	r1, [fp, #828]
	str	r4, [fp, #804]
	eors	r4, r4, r0
	ldr	r0, [fp, #572]
	ldr	r5, [fp, #820]
	vmov	s17, r4
	eor	lr, r0, r1
	ldr	r0, [fp, #564]
	ldr	r1, [fp, #560]
	ldr	r4, [fp, #556]
	ldr	ip, [fp, #552]
	ldr	r7, [fp, #808]
	str	r3, [fp, #800]
	eors	r5, r5, r0
	ldr	r0, [fp, #812]
	str	lr, [fp, #828]
	eors	r0, r0, r4
	eor	r4, ip, r0
	vmov	s18, r4
	ldr	r4, [fp, #816]
	str	r5, [fp, #820]
	eor	r9, r1, r4
	eor	r8, r1, r5
	ldr	r4, [fp, #568]
	ldr	r1, [fp, #824]
	str	r0, [fp, #812]
	eor	r7, ip, r7
	eor	ip, r4, r1
	ldr	r4, [fp, #524]
	str	ip, [fp, #824]
	vmov	s8, ip
	eor	ip, r6, r3
	eor	r6, r10, r6
	eors	r4, r4, r6
	str	r7, [fp, #808]
	str	r9, [fp, #816]
	vmov	s12, r4
	vmov	r4, s1
	eor	r6, r4, r5
	ldr	r4, [fp, #564]
	eor	r5, r9, r5
	eors	r4, r4, r5
	vmov	r5, s4
	vmov	s21, r4
	eor	r9, r6, r9
	eors	r5, r5, r7
	vmov	s5, r9
	eor	r9, r6, r5
	vmov	r6, s2
	ldr	r4, [fp, #556]
	eors	r5, r5, r6
	eors	r7, r7, r0
	vmov	r6, s6
	vmov	s6, r2
	eors	r7, r7, r4
	ldr	r4, [fp, #532]
	vmov	s19, r7
	eor	r8, r8, r5
	eor	r7, r6, r3
	eors	r7, r7, r4
	vmov	s20, r8
	vmov	r4, s1
	eor	r8, r5, r0
	vmov	r5, s7
	vmov	s9, r8
	eor	r1, r10, lr
	eor	r8, r1, r6
	eor	r6, ip, r5
	eors	r5, r5, r4
	ldr	r4, [fp, #540]
	eors	r5, r5, r4
	vmov	s16, r5
	vmov	r4, s4
	eor	r5, r8, r2
	vmov	r2, s3
	eor	r8, r8, r0
	eors	r0, r0, r6
	eors	r6, r6, r4
	eors	r4, r4, r2
	ldr	r2, [fp, #516]
	eors	r4, r4, r2
	vmov	r2, s11
	vmov	s7, r4
	eor	r4, r6, r10
	eor	r10, r2, r0
	vmov	r2, s8
	vmov	s11, r10
	eor	r10, r7, r0
	eor	r7, r1, r3
	eor	r0, r1, r2
	eors	r6, r6, r7
	eor	r1, r2, lr
	ldr	r2, [fp, #572]
	vmov	s4, r6
	vmov	r6, s2
	vmov	s14, r10
	eors	r1, r1, r2
	vmov	r2, s1
	eor	r10, r6, r0
	ldr	r6, [fp, #568]
	eors	r0, r0, r2
	eor	r2, r2, lr
	eors	r2, r2, r6
	vmov	r6, s9
	eor	lr, r6, r0
	vmov	r6, s17
	eors	r0, r0, r6
	vmov	s1, r0
	vmov	r0, s3
	vmov	r6, s6
	eor	r7, r9, r7
	eor	r9, ip, r9
	eor	ip, ip, r5
	eors	r5, r5, r0
	eors	r0, r0, r3
	eors	r0, r0, r6
	ldr	r6, [fp, #548]
	eors	r0, r0, r6
	vmov	s2, r0
	vmov	r0, s5
	vmov	r6, s15
	eors	r3, r3, r0
	eor	r2, r2, r8
	eor	r3, r3, r8
	str	r2, [fp, #568]
	eors	r3, r3, r4
	eor	r0, r0, ip
	vmov	r2, s19
	eor	ip, r6, ip
	eors	r4, r4, r1
	vmov	r6, s10
	vmov	r1, s7
	str	ip, [fp, #536]
	eor	r2, r2, r9
	eors	r1, r1, r5
	eor	r9, r6, r9
	vmov	r6, s18
	str	r9, [fp, #512]
	eors	r1, r1, r3
	eor	r2, r2, lr
	str	r1, [fp, #516]
	eor	ip, r6, r10
	vmov	r1, s11
	vmov	r6, s16
	eors	r2, r2, r3
	str	r2, [fp, #556]
	vmov	r2, s12
	eor	r9, r7, r5
	eor	r3, r1, r5
	vmov	r7, s4
	str	r3, [fp, #520]
	eor	r10, r6, r10
	vmov	r6, s21
	str	r10, [fp, #540]
	eor	r3, r2, lr
	str	r3, [fp, #524]
	eor	r8, r6, r7
	vmov	r3, s13
	vmov	r6, s2
	eors	r5, r5, r0
	mov	r2, r7
	eor	r0, r8, r0
	str	r0, [fp, #564]
	eor	r1, r3, r9
	vmov	r0, s14
	vmov	r3, s1
	eors	r2, r2, r6
	mov	r6, r2
	vmov	r2, s20
	eors	r3, r3, r7
	eors	r0, r0, r5
	str	r1, [fp, #528]
	str	r0, [fp, #532]
	eor	r4, r4, lr
	str	r3, [fp, #544]
	str	r6, [fp, #548]
	eor	r5, ip, r5
	vmov	r3, s0
	str	r5, [fp, #552]
	eor	r7, r9, r2
	str	r7, [fp, #560]
	str	r4, [fp, #572]
	add	fp, fp, #64
	cmp	fp, r3
	bne	.L140
	vmov	lr, s22
.L141:
	ldr	r7, [lr, #1032]
	ldr	r6, [lr, #1024]
	ldr	r8, [lr, #1052]
	ldr	r4, [lr, #1292]
	ldr	r2, [lr, #1296]
	ldr	r3, [lr, #1040]
	add	r0, lr, #1280
	ldm	r0, {r0, r1, r5}
	eors	r5, r5, r7
	ldr	r7, [lr, #1036]
	str	r5, [lr, #1288]
	eor	r10, r7, r4
	ldr	r4, [lr, #1028]
	ldr	r7, [lr, #1044]
	str	r10, [lr, #1292]
	eors	r1, r1, r4
	eor	r4, r6, r10
	vmov	s9, r4
	ldr	r4, [lr, #1308]
	str	r1, [lr, #1284]
	eor	r4, r8, r4
	vmov	s4, r1
	ldr	r1, [lr, #1300]
	str	r4, [lr, #1308]
	eor	fp, r3, r2
	eors	r3, r3, r4
	ldr	r2, [lr, #1048]
	vmov	s10, r3
	eors	r0, r0, r6
	ldr	r3, [lr, #1312]
	ldr	r6, [lr, #1056]
	str	r0, [lr, #1280]
	eors	r1, r1, r7
	ldr	r7, [lr, #1304]
	str	fp, [lr, #1296]
	eors	r7, r7, r2
	eors	r3, r3, r6
	str	r1, [lr, #1300]
	str	r7, [lr, #1304]
	vmov	s7, r0
	vmov	s2, r5
	vmov	s1, r3
	str	r3, [lr, #1312]
	ldr	r2, [lr, #1316]
	ldr	r3, [lr, #1060]
	ldr	r0, [lr, #1064]
	ldr	r5, [lr, #1340]
	eor	ip, r3, r2
	ldr	r2, [lr, #1320]
	ldr	r3, [lr, #1068]
	str	ip, [lr, #1316]
	eors	r2, r2, r0
	ldr	r0, [lr, #1084]
	str	r2, [lr, #1320]
	eors	r5, r5, r0
	vmov	s5, r2
	ldr	r0, [lr, #1076]
	ldr	r2, [lr, #1332]
	vmov	s8, ip
	eor	r9, r0, r2
	ldr	r2, [lr, #1324]
	ldr	r0, [lr, #1072]
	str	r9, [lr, #1332]
	eor	ip, r3, r2
	vmov	r3, s1
	ldr	r2, [lr, #1328]
	str	r5, [lr, #1340]
	eors	r3, r3, r1
	eor	r6, r6, ip
	eors	r1, r1, r4
	vmov	s6, r3
	vmov	r3, s1
	vmov	s14, r6
	eor	r8, r1, r8
	eor	r6, r0, r5
	eors	r2, r2, r0
	vmov	s15, r6
	ldr	r0, [lr, #1336]
	vmov	s13, r8
	eor	r8, r10, r3
	ldr	r6, [lr, #1080]
	ldr	r3, [lr, #1084]
	str	ip, [lr, #1324]
	eor	r1, r4, r9
	eor	r9, r9, r5
	eors	r0, r0, r6
	eor	r9, r9, r3
	vmov	r6, s2
	str	r2, [lr, #1328]
	str	r0, [lr, #1336]
	vmov	s3, r1
	vmov	s17, r9
	ldr	r3, [lr, #1076]
	eors	r6, r6, r5
	eors	r5, r5, r0
	eor	r9, r5, r3
	vmov	r5, r3, d2
	eors	r5, r5, r3
	ldr	r1, [lr, #1044]
	ldr	r3, [lr, #1048]
	vmov	s16, r9
	eor	r9, r6, fp
	eor	fp, fp, r7
	eor	fp, fp, r3
	vmov	r3, s6
	vmov	s12, fp
	eor	fp, r8, r7
	eors	r7, r7, r4
	eors	r7, r7, r3
	eors	r1, r1, r7
	vmov	s11, r1
	vmov	r1, s3
	eors	r1, r1, r2
	eors	r2, r2, r4
	mov	r7, r3
	eors	r2, r2, r0
	eors	r0, r0, r6
	eors	r4, r4, r0
	eors	r0, r0, r7
	vmov	r7, s14
	vmov	s6, r1
	eors	r7, r7, r4
	vmov	r1, s3
	vmov	s14, r7
	vmov	r7, s15
	eors	r1, r1, r5
	eors	r5, r5, r3
	eors	r7, r7, r5
	eor	r5, r5, ip
	eors	r4, r4, r5
	ldr	r3, [lr, #1080]
	vmov	s3, r4
	vmov	r4, s13
	vmov	s15, r7
	vmov	r7, s8
	vmov	r5, s2
	eors	r4, r4, r0
	eors	r2, r2, r3
	vmov	r3, s1
	str	r4, [lr, #1052]
	eor	r4, r9, r7
	eor	r9, r9, ip
	eors	r6, r6, r3
	eor	r2, r2, r9
	ldr	r3, [lr, #1068]
	str	r2, [lr, #1080]
	eor	r7, r7, ip
	vmov	r2, s4
	eors	r7, r7, r3
	ldr	r3, [lr, #1036]
	vmov	s13, r7
	eor	r7, fp, r2
	eor	r2, r2, r10
	eors	r2, r2, r3
	ldr	r3, [lr, #1028]
	eor	r10, r5, r10
	eor	r10, r10, r3
	vmov	r3, s11
	vmov	s4, r10
	eor	fp, fp, ip
	eor	r10, r3, fp
	vmov	s8, r10
	vmov	r5, s3
	ldr	r3, [lr, #1032]
	eors	r2, r2, r5
	str	r2, [lr, #1036]
	vmov	r5, s7
	vmov	r2, s2
	eor	r10, r8, r1
	eors	r1, r1, r6
	eors	r6, r6, r7
	eors	r7, r7, r2
	eors	r2, r2, r5
	eors	r2, r2, r3
	vmov	r3, s5
	eor	r8, r8, r4
	eor	r2, r2, fp
	eors	r4, r4, r5
	eor	fp, r5, r3
	ldr	r5, [lr, #1060]
	eor	fp, fp, ip
	eor	fp, fp, r5
	vmov	r5, s1
	eor	ip, r5, r3
	ldr	r3, [lr, #1064]
	eor	ip, ip, r3
	eor	ip, ip, r0
	mov	r3, r5
	vmov	r0, s6
	vmov	r5, s12
	eors	r3, r3, r0
	eor	r0, r0, r8
	eor	r8, r5, r8
	vmov	r5, s13
	str	r8, [lr, #1048]
	eor	r8, r5, r10
	vmov	r5, s9
	eor	r10, r5, r10
	vmov	r5, s17
	str	r10, [lr, #1024]
	eor	r3, r3, r9
	eors	r3, r3, r7
	eors	r7, r7, r5
	vmov	r5, s4
	eor	r9, r5, r4
	vmov	r5, s3
	eors	r7, r7, r5
	eor	r8, r8, r5
	str	r7, [lr, #1084]
	eor	r7, r9, r3
	eor	r3, r8, r3
	str	r3, [lr, #1068]
	eors	r2, r2, r4
	vmov	r3, s10
	str	r2, [lr, #1032]
	eors	r1, r1, r4
	vmov	r2, s15
	vmov	r5, s16
	str	r7, [lr, #1028]
	eors	r3, r3, r1
	str	r3, [lr, #1040]
	eors	r1, r1, r2
	vmov	r3, s14
	vmov	r2, s8
	eors	r4, r4, r0
	eors	r5, r5, r6
	eors	r5, r5, r0
	eor	r7, r2, r4
	eor	r0, r3, r6
	eor	r4, ip, r4
	eor	r6, fp, r6
	str	r7, [lr, #1044]
	str	r0, [lr, #1056]
	str	r6, [lr, #1060]
	str	r4, [lr, #1064]
	str	r1, [lr, #1072]
	vmov	r3, s0
	str	r5, [lr, #1076]
	add	lr, lr, #64
	cmp	lr, r3
	bne	.L141
	vmov	r7, s22
.L142:
	ldr	r4, [r7, #1540]
	ldr	r0, [r7, #1796]
	ldr	r2, [r7, #1792]
	ldr	r9, [r7, #1556]
	add	r1, r7, #1800
	ldm	r1, {r1, r3, r6}
	eors	r0, r0, r4
	ldr	r4, [r7, #1544]
	str	r0, [r7, #1796]
	eor	r5, r4, r1
	ldr	r1, [r7, #1536]
	ldr	r4, [r7, #1560]
	vmov	s3, r0
	eors	r2, r2, r1
	ldr	r1, [r7, #1548]
	ldr	r0, [r7, #1816]
	str	r2, [r7, #1792]
	eors	r1, r1, r3
	ldr	r3, [r7, #1552]
	str	r5, [r7, #1800]
	eors	r6, r6, r3
	ldr	r3, [r7, #1812]
	str	r1, [r7, #1804]
	eor	lr, r9, r3
	eors	r0, r0, r4
	ldr	r3, [r7, #1564]
	ldr	r4, [r7, #1820]
	str	r6, [r7, #1808]
	eors	r4, r4, r3
	str	r4, [r7, #1820]
	ldr	r3, [r7, #1824]
	vmov	s1, r4
	ldr	r4, [r7, #1568]
	str	lr, [r7, #1812]
	eor	r10, r4, r3
	str	r0, [r7, #1816]
	ldr	r3, [r7, #1828]
	str	r10, [r7, #1824]
	vmov	s2, r2
	vmov	s4, r1
	ldr	r4, [r7, #1572]
	ldr	r2, [r7, #1852]
	ldr	r1, [r7, #1844]
	vmov	s5, r5
	eors	r4, r4, r3
	str	r4, [r7, #1828]
	ldr	r3, [r7, #1832]
	vmov	s6, r4
	ldr	r4, [r7, #1576]
	eors	r4, r4, r3
	str	r4, [r7, #1832]
	vmov	s7, r4
	ldr	r4, [r7, #1596]
	ldr	r3, [r7, #1840]
	eors	r2, r2, r4
	ldr	r4, [r7, #1584]
	str	r2, [r7, #1852]
	eors	r3, r3, r4
	ldr	r4, [r7, #1588]
	str	r3, [r7, #1840]
	eor	ip, r4, r1
	ldr	r1, [r7, #1848]
	ldr	r4, [r7, #1592]
	vmov	s9, r3
	eor	r8, r4, r1
	ldr	r1, [r7, #1836]
	ldr	r4, [r7, #1580]
	vmov	r3, s4
	str	ip, [r7, #1844]
	eors	r1, r1, r4
	eor	fp, r5, r2
	vmov	r4, s1
	str	r8, [r7, #1848]
	eor	r5, r6, lr
	eors	r5, r5, r0
	eors	r5, r5, r4
	eor	r4, lr, r10
	eors	r5, r5, r4
	vmov	s10, r4
	vmov	r4, s1
	str	r1, [r7, #1836]
	eor	r9, r5, r9
	vmov	s15, r9
	eor	r5, r4, ip
	eor	r9, r3, r10
	vmov	r4, s7
	vmov	r3, s3
	vmov	s8, r9
	eor	r9, r3, r4
	eor	r4, fp, r6
	vmov	s11, r4
	vmov	r4, s1
	eors	r6, r6, r0
	eors	r6, r6, r4
	ldr	r4, [r7, #1560]
	eors	r6, r6, r4
	vmov	s16, r6
	vmov	r6, s2
	ldr	r4, [r7, #1540]
	eors	r6, r6, r3
	vmov	r3, s5
	eors	r6, r6, r3
	vmov	r3, s4
	eors	r6, r6, r3
	eors	r6, r6, r4
	vmov	s13, r6
	vmov	r6, s2
	vmov	r3, s6
	vmov	r4, s7
	eor	r6, r6, r10
	eors	r6, r6, r3
	eors	r6, r6, r4
	vmov	r3, s9
	ldr	r4, [r7, #1572]
	eors	r6, r6, r1
	eors	r4, r4, r6
	eor	r6, r3, ip
	vmov	s17, r4
	eor	r6, r6, r8
	ldr	r4, [r7, #1588]
	ldr	r3, [r7, #1564]
	eors	r6, r6, r2
	eors	r6, r6, r4
	vmov	s19, r6
	vmov	r6, s8
	eor	r4, r6, r0
	vmov	s12, r4
	eor	r0, lr, r0
	vmov	r4, s1
	vmov	r6, s10
	eors	r0, r0, r3
	ldr	r3, [r7, #1552]
	eor	lr, lr, r4
	eor	lr, lr, r3
	vmov	r3, s9
	vmov	s14, lr
	eor	lr, r5, r3
	eors	r3, r3, r4
	eor	r3, r3, r8
	ldr	r4, [r7, #1592]
	vmov	s9, lr
	eors	r3, r3, r2
	eors	r3, r3, r4
	ldr	r4, [r7, #1584]
	eor	r2, ip, r2
	eors	r2, r2, r4
	ldr	r4, [r7, #1596]
	eor	ip, ip, r8
	eor	ip, ip, r4
	vmov	r4, s1
	vmov	s20, ip
	eor	r8, fp, r8
	eor	r4, r8, r4
	eor	r5, r5, r9
	eor	r8, r6, r8
	eor	r9, r9, r6
	eor	r2, r2, r9
	eor	r0, r0, r8
	str	r0, [r7, #1564]
	vmov	s18, r2
	vmov	r2, s11
	vmov	r0, s6
	vmov	r6, s5
	eor	lr, r2, r0
	eor	r0, r2, r1
	eors	r3, r3, r0
	str	r3, [r7, #1592]
	vmov	r3, s2
	ldr	r2, [r7, #1544]
	eors	r3, r3, r6
	vmov	r6, s4
	eors	r3, r3, r6
	eor	ip, r3, r2
	vmov	r3, s2
	vmov	r2, s8
	vmov	s10, ip
	eor	r6, lr, r3
	vmov	s1, r6
	eor	r3, r2, r5
	eor	lr, r2, lr
	vmov	r6, s3
	vmov	r2, s4
	eor	ip, r6, r2
	ldr	r2, [r7, #1536]
	vmov	r6, s1
	eor	ip, ip, r2
	vmov	r2, s13
	eor	fp, fp, r10
	eors	r2, r2, r6
	eor	r5, r5, fp
	vmov	s2, r2
	vmov	r2, s14
	eors	r5, r5, r6
	eor	ip, ip, r3
	str	ip, [r7, #1536]
	eor	ip, r2, r5
	vmov	r2, s18
	str	ip, [r7, #1552]
	eors	r2, r2, r5
	str	r2, [r7, #1584]
	vmov	r5, s9
	vmov	r2, s16
	ldr	r6, [r7, #1580]
	eor	r2, r2, lr
	eor	ip, r5, r10
	str	r2, [r7, #1560]
	eor	ip, ip, r0
	vmov	r2, s7
	vmov	r0, s6
	eor	lr, r5, lr
	eor	r5, r10, r2
	eors	r2, r2, r0
	eors	r2, r2, r6
	eors	r2, r2, r3
	ldr	r3, [r7, #1568]
	eors	r0, r0, r1
	eors	r0, r0, r3
	eor	r3, r5, r1
	ldr	r5, [r7, #1576]
	eor	r9, r9, r1
	eor	r9, r9, r4
	eors	r0, r0, r4
	eors	r3, r3, r5
	vmov	r4, s12
	vmov	r5, s3
	vmov	r6, s5
	eors	r1, r1, r4
	eors	r4, r4, r5
	eor	fp, r4, fp
	eors	r5, r5, r6
	eors	r4, r4, r6
	ldr	r6, [r7, #1548]
	eors	r5, r5, r6
	vmov	r6, s20
	eor	ip, ip, r4
	eors	r4, r4, r6
	vmov	r6, s10
	eor	r10, r6, r1
	vmov	r6, s15
	eors	r1, r1, r6
	vmov	r6, s19
	eor	r3, r3, r8
	eor	r8, r6, fp
	vmov	r6, s2
	eor	r6, r6, ip
	str	r6, [r7, #1540]
	eor	r2, r2, r9
	vmov	r6, s1
	eor	r2, r2, ip
	eor	r5, r5, r9
	str	r2, [r7, #1580]
	str	r5, [r7, #1548]
	eor	r2, r10, r6
	vmov	r5, s17
	str	r2, [r7, #1544]
	eor	r6, r6, lr
	eors	r3, r3, r6
	str	r3, [r7, #1576]
	eor	r2, r8, lr
	vmov	r3, s0
	str	r2, [r7, #1588]
	eors	r1, r1, r6
	eor	r0, r0, fp
	eor	r5, r5, fp
	eor	r4, r4, r9
	str	r1, [r7, #1556]
	str	r0, [r7, #1568]
	str	r5, [r7, #1572]
	str	r4, [r7, #1596]
	adds	r7, r7, #64
	cmp	r7, r3
	bne	.L142
	vmov	ip, s22
.L143:
	ldr	r4, [ip, #2308]
	ldr	r1, [ip, #2304]
	ldr	r2, [ip, #2320]
	ldr	r3, [ip, #2316]
	ldr	r0, [ip, #2312]
	ldr	r6, [ip, #2052]
	ldr	r5, [ip, #2056]
	ldr	r7, [ip, #2076]
	eor	fp, r6, r4
	ldr	r4, [ip, #2048]
	str	fp, [ip, #2308]
	eors	r4, r4, r1
	ldr	r1, [ip, #2064]
	str	r4, [ip, #2304]
	eors	r1, r1, r2
	ldr	r2, [ip, #2060]
	vmov	s5, r4
	eors	r3, r3, r2
	eors	r0, r0, r5
	str	r3, [ip, #2316]
	eor	r4, fp, r5
	vmov	s6, r3
	ldr	r3, [ip, #2324]
	ldr	r5, [ip, #2068]
	ldr	r2, [ip, #2072]
	vmov	s15, r4
	eors	r5, r5, r3
	ldr	r3, [ip, #2328]
	str	r5, [ip, #2324]
	eor	r6, r2, r3
	ldr	r3, [ip, #2332]
	vmov	s8, r5
	eor	r4, r7, r3
	eors	r5, r5, r2
	str	r0, [ip, #2312]
	str	r1, [ip, #2320]
	str	r6, [ip, #2328]
	vmov	s1, r0
	vmov	s7, r1
	vmov	s9, r6
	vmov	s16, r5
	vmov	s2, r4
	str	r4, [ip, #2332]
	ldr	r3, [ip, #2336]
	ldr	r7, [ip, #2080]
	ldr	r0, [ip, #2104]
	ldr	r1, [ip, #2356]
	ldr	r6, [ip, #2352]
	ldr	r4, [ip, #2348]
	eor	r10, r7, r3
	ldr	r5, [ip, #2344]
	ldr	r3, [ip, #2340]
	ldr	r2, [ip, #2088]
	ldr	r7, [ip, #2084]
	str	r10, [ip, #2336]
	eors	r3, r3, r7
	eor	r7, r3, r2
	eors	r5, r5, r2
	vmov	s14, r7
	ldr	r2, [ip, #2364]
	ldr	r7, [ip, #2108]
	str	r3, [ip, #2340]
	eor	r8, r7, r2
	ldr	r2, [ip, #2360]
	ldr	r7, [ip, #2100]
	str	r5, [ip, #2344]
	eors	r2, r2, r0
	str	r2, [ip, #2360]
	vmov	s4, r2
	vmov	r2, s1
	str	r8, [ip, #2364]
	eors	r1, r1, r7
	ldr	r7, [ip, #2096]
	str	r1, [ip, #2356]
	eor	lr, r2, r8
	vmov	r2, s2
	eors	r6, r6, r7
	ldr	r7, [ip, #2092]
	str	r6, [ip, #2352]
	eor	r9, r2, r1
	eors	r4, r4, r7
	vmov	r2, s8
	str	r4, [ip, #2348]
	eor	r7, r9, r0
	vmov	r0, s6
	vmov	s20, r7
	eor	r2, r2, r10
	eor	r7, r0, r10
	vmov	s3, r7
	vmov	s10, r2
	vmov	r2, s7
	vmov	r7, s3
	eor	r2, lr, r2
	vmov	s11, r2
	vmov	r2, s9
	eors	r2, r2, r7
	vmov	s12, r2
	eor	r2, r9, r6
	vmov	s13, r2
	vmov	r2, s4
	vmov	r7, s10
	eors	r6, r6, r1
	eors	r1, r1, r2
	ldr	r2, [ip, #2096]
	eor	r1, r1, r8
	eors	r1, r1, r2
	ldr	r2, [ip, #2100]
	eor	r8, r6, r2
	ldr	r2, [ip, #2108]
	eors	r6, r6, r2
	vmov	r2, s4
	vmov	s21, r6
	vmov	r6, s2
	eor	r8, r8, r2
	eor	r2, lr, r2
	vmov	s19, r8
	eor	r8, r7, r2
	eors	r2, r2, r6
	vmov	r6, s14
	vmov	s14, r8
	eor	r0, fp, r5
	eor	r9, r9, r0
	eor	r8, r6, r8
	eors	r0, r0, r7
	vmov	r7, s11
	vmov	s17, r8
	eor	r8, r1, r0
	vmov	s18, r8
	eor	r1, r7, r3
	eor	r8, r7, r4
	eors	r0, r0, r4
	vmov	r7, s20
	vmov	s10, r8
	eor	r6, r0, r2
	vmov	r0, s5
	vmov	s4, r6
	eor	r6, r7, r8
	ldr	r7, [ip, #2052]
	str	r6, [ip, #2104]
	eor	r8, r0, fp
	eor	r6, r8, r7
	ldr	r7, [ip, #2060]
	vmov	r0, s1
	eor	r8, r8, r7
	vmov	r7, s4
	eor	r8, r8, r7
	str	r8, [ip, #2060]
	ldr	r7, [ip, #2080]
	eor	r8, r10, r3
	eors	r3, r3, r5
	eors	r3, r3, r4
	eors	r3, r3, r7
	eors	r2, r2, r3
	vmov	s11, r2
	vmov	r3, s5
	ldr	r7, [ip, #2092]
	eors	r5, r5, r3
	eor	r2, r8, r7
	ldr	r7, [ip, #2084]
	eor	r5, r5, r8
	eors	r5, r5, r7
	eors	r3, r3, r1
	vmov	s5, r5
	mov	r5, r3
	vmov	r3, s12
	vmov	r7, s3
	eors	r4, r4, r3
	eors	r6, r6, r0
	eor	r8, r3, fp
	eor	r3, fp, r0
	vmov	r0, s6
	eors	r3, r3, r0
	ldr	r0, [ip, #2048]
	eors	r1, r1, r7
	eors	r3, r3, r0
	eor	r7, r7, r9
	vmov	r0, s1
	eors	r3, r3, r7
	str	r3, [ip, #2048]
	eor	r3, r6, r5
	eor	fp, r8, r0
	eor	lr, lr, r10
	vmov	r0, s15
	vmov	s1, r3
	vmov	r3, s19
	vmov	r6, s4
	eor	r8, r8, lr
	eors	r2, r2, r7
	eor	r7, r0, r4
	eor	r0, r3, r8
	vmov	s3, r0
	vmov	r0, s21
	vmov	r3, s10
	eor	r9, r9, lr
	eor	lr, r0, fp
	eor	r0, lr, r6
	str	r0, [ip, #2108]
	vmov	r0, s16
	eors	r0, r0, r1
	str	r0, [ip, #2072]
	vmov	r0, s13
	eors	r1, r1, r0
	eor	r0, r0, r10
	eors	r0, r0, r3
	vmov	r3, s7
	eors	r7, r7, r5
	eors	r2, r2, r6
	vmov	r6, s9
	str	r7, [ip, #2056]
	eor	fp, r0, fp
	eor	r7, r3, r10
	ldr	r0, [ip, #2068]
	eors	r7, r7, r6
	eors	r7, r7, r0
	vmov	r0, s8
	eors	r7, r7, r4
	mov	r4, r0
	eors	r4, r4, r6
	vmov	r6, s2
	eor	lr, r3, r0
	ldr	r0, [ip, #2064]
	vmov	r3, s14
	eors	r4, r4, r6
	eors	r4, r4, r0
	ldr	r0, [ip, #2076]
	eor	lr, lr, r0
	eor	lr, lr, r3
	vmov	r3, s3
	str	lr, [ip, #2076]
	eors	r3, r3, r1
	str	r3, [ip, #2100]
	eor	r2, r2, fp
	vmov	r3, s1
	str	r2, [ip, #2092]
	vmov	r2, s11
	eor	r6, r3, fp
	vmov	r3, s18
	str	r6, [ip, #2052]
	eor	r9, r9, r5
	eor	r0, r2, r8
	vmov	r6, s17
	vmov	r2, s5
	str	r0, [ip, #2080]
	eors	r5, r5, r1
	eor	r3, r3, r9
	str	r3, [ip, #2096]
	eors	r7, r7, r5
	vmov	r3, s0
	str	r7, [ip, #2068]
	eor	r4, r4, r9
	eor	r1, r2, r8
	eors	r5, r5, r6
	str	r4, [ip, #2064]
	str	r1, [ip, #2084]
	str	r5, [ip, #2088]
	add	ip, ip, #64
	cmp	ip, r3
	bne	.L143
	vmov	lr, s22
.L144:
	ldr	r4, [lr, #2824]
	ldr	r1, [lr, #2828]
	ldr	r3, [lr, #2832]
	ldr	r6, [lr, #2568]
	ldr	r5, [lr, #2564]
	ldr	r2, [lr, #2816]
	ldr	r0, [lr, #2820]
	eor	r8, r6, r4
	ldr	r4, [lr, #2572]
	ldr	r6, [lr, #2580]
	str	r8, [lr, #2824]
	eors	r1, r1, r4
	ldr	r4, [lr, #2560]
	str	r1, [lr, #2828]
	eors	r2, r2, r4
	ldr	r4, [lr, #2576]
	str	r2, [lr, #2816]
	eors	r3, r3, r4
	str	r3, [lr, #2832]
	vmov	s10, r3
	ldr	r3, [lr, #2836]
	vmov	s7, r2
	eor	r7, r6, r3
	ldr	r6, [lr, #2584]
	ldr	r3, [lr, #2840]
	ldr	r2, [lr, #2844]
	str	r7, [lr, #2836]
	eors	r3, r3, r6
	ldr	r6, [lr, #2588]
	str	r3, [lr, #2840]
	eor	ip, r6, r2
	ldr	r6, [lr, #2592]
	ldr	r2, [lr, #2848]
	str	ip, [lr, #2844]
	eors	r2, r2, r6
	eors	r0, r0, r5
	eor	r4, r5, r8
	str	r0, [lr, #2820]
	vmov	s2, r0
	vmov	s1, r1
	vmov	s11, r4
	vmov	s8, r7
	str	r2, [lr, #2848]
	ldr	r6, [lr, #2596]
	ldr	r7, [lr, #2852]
	ldr	r1, [lr, #2856]
	ldr	r5, [lr, #2868]
	ldr	r4, [lr, #2864]
	eor	r0, r7, r6
	ldr	r6, [lr, #2600]
	ldr	fp, [lr, #2604]
	ldr	r9, [lr, #2612]
	ldr	r7, [lr, #2616]
	str	r0, [lr, #2852]
	eors	r6, r6, r1
	str	r6, [lr, #2856]
	vmov	s9, r0
	vmov	s3, r6
	ldr	r1, [lr, #2872]
	ldr	r0, [lr, #2876]
	ldr	r6, [lr, #2620]
	eor	r10, r7, r1
	eors	r0, r0, r6
	vmov	r7, s9
	ldr	r6, [lr, #2608]
	str	r0, [lr, #2876]
	eor	r5, r5, r9
	eor	r9, r9, r10
	eors	r4, r4, r6
	vmov	s16, r9
	ldr	r6, [lr, #2860]
	str	r5, [lr, #2868]
	eor	r9, r2, r7
	vmov	r7, s3
	str	r4, [lr, #2864]
	eor	r6, fp, r6
	eor	r9, r9, r7
	eor	r9, r9, r6
	eor	r9, r9, fp
	eor	fp, ip, r5
	eors	r5, r5, r4
	vmov	s14, r9
	eor	r5, r5, r10
	eor	r9, fp, r4
	ldr	r4, [lr, #2620]
	vmov	s5, r9
	eors	r5, r5, r0
	eor	r9, r5, r4
	ldr	r5, [lr, #2616]
	vmov	s18, r9
	eor	r4, fp, r5
	eor	r9, r4, r0
	str	r6, [lr, #2860]
	str	r10, [lr, #2872]
	vmov	s17, r9
	ldr	r4, [lr, #2608]
	vmov	r7, s8
	ldr	r5, [lr, #2580]
	eor	r9, r7, r2
	eor	r1, r8, r0
	eor	r5, r9, r5
	eor	r0, r10, r0
	eors	r0, r0, r4
	eor	r4, r1, r10
	eor	r10, r5, r3
	vmov	r5, s1
	vmov	s12, r10
	eor	r10, r5, r2
	vmov	r5, r7, d1
	eors	r5, r5, r7
	eor	fp, fp, r5
	eor	r5, r5, r9
	vmov	s4, r10
	eor	r9, r9, r4
	eor	r10, r0, r5
	eor	r4, r4, ip
	eor	r0, r5, r6
	eor	r5, r0, r4
	vmov	s6, r5
	vmov	r0, s5
	vmov	r5, s10
	vmov	r7, s8
	vmov	s15, r10
	eor	r10, r1, r5
	eors	r1, r1, r2
	eors	r2, r2, r0
	ldr	r0, [lr, #2584]
	eors	r5, r5, r7
	eor	r7, r7, ip
	eors	r7, r7, r0
	eors	r5, r5, r3
	vmov	s13, r7
	ldr	r7, [lr, #2588]
	vmov	r0, s9
	eor	r5, r5, ip
	eors	r5, r5, r7
	ldr	r7, [lr, #2576]
	eor	ip, r3, ip
	eor	ip, ip, r7
	eor	r5, r5, r9
	vmov	r7, s4
	str	r5, [lr, #2588]
	eor	r5, r10, r0
	eors	r0, r0, r6
	eors	r3, r3, r7
	mov	r7, r0
	ldr	r0, [lr, #2600]
	vmov	s10, ip
	eor	r10, r10, r6
	eors	r7, r7, r0
	eor	ip, r7, r9
	eor	r2, r2, r10
	vmov	r7, s17
	vmov	r0, s2
	vmov	s8, r2
	vmov	r2, s7
	vmov	s9, ip
	eor	r7, r7, r10
	str	r7, [lr, #2616]
	eor	r7, r2, r0
	vmov	r0, s1
	ldr	r2, [lr, #2572]
	eor	r7, r7, r8
	eors	r7, r7, r0
	vmov	r0, s6
	eors	r7, r7, r2
	eors	r7, r7, r0
	str	r7, [lr, #2572]
	vmov	r0, s2
	vmov	r2, s1
	eor	r7, r3, r0
	eor	ip, r0, r2
	ldr	r0, [lr, #2568]
	ldr	r2, [lr, #2592]
	eor	ip, ip, r0
	vmov	r0, s3
	eors	r3, r3, r6
	eors	r6, r6, r0
	eors	r6, r6, r2
	eors	r6, r6, r4
	vmov	r2, s1
	vmov	s2, r6
	ldr	r6, [lr, #2560]
	eor	r4, r8, r2
	eors	r4, r4, r6
	vmov	r2, s7
	vmov	r6, s4
	eor	r9, r7, r8
	eor	r10, r6, fp
	eor	r8, r6, r5
	eors	r5, r5, r2
	eor	r6, r2, r0
	ldr	r2, [lr, #2596]
	vmov	r0, s5
	eors	r6, r6, r2
	vmov	r2, s13
	eors	r7, r7, r1
	eor	r1, fp, r1
	eor	fp, r0, r8
	eor	r8, r2, r8
	vmov	r2, s14
	str	r8, [lr, #2584]
	vmov	r0, s18
	eor	r8, r2, r10
	vmov	r2, s8
	eor	r2, r2, r9
	eor	r9, r0, r9
	vmov	r0, s12
	eor	r4, r4, r10
	str	r4, [lr, #2560]
	eor	ip, ip, r3
	vmov	r4, s11
	eors	r3, r3, r0
	vmov	r0, s6
	eors	r4, r4, r5
	eor	r8, r8, r0
	eors	r4, r4, r2
	eor	r2, r8, r2
	str	r2, [lr, #2604]
	eor	r2, ip, r5
	str	r2, [lr, #2568]
	vmov	r2, s10
	str	r4, [lr, #2564]
	eors	r1, r1, r5
	eors	r2, r2, r1
	eor	r0, r9, r0
	str	r0, [lr, #2620]
	str	r2, [lr, #2576]
	vmov	r4, s15
	vmov	r0, s16
	vmov	r2, s2
	eors	r0, r0, r7
	eor	r5, r5, fp
	eors	r1, r1, r4
	eors	r6, r6, r7
	eor	r4, r2, r7
	vmov	r7, s9
	eors	r3, r3, r5
	str	r3, [lr, #2580]
	eor	r0, r0, fp
	str	r4, [lr, #2592]
	eors	r5, r5, r7
	vmov	r3, s0
	str	r6, [lr, #2596]
	str	r5, [lr, #2600]
	str	r1, [lr, #2608]
	str	r0, [lr, #2612]
	add	lr, lr, #64
	cmp	lr, r3
	bne	.L144
	vmov	r10, s22
.L145:
	ldr	r6, [r10, #3072]
	ldr	r4, [r10, #3328]
	ldr	r0, [r10, #3332]
	ldr	r3, [r10, #3352]
	vmov	s6, r3
	eors	r4, r4, r6
	ldr	r7, [r10, #3092]
	ldr	r1, [r10, #3344]
	ldr	r3, [r10, #3340]
	ldr	r5, [r10, #3336]
	ldr	lr, [r10, #3104]
	ldr	r6, [r10, #3076]
	ldr	r2, [r10, #3080]
	str	r4, [r10, #3328]
	eors	r0, r0, r6
	ldr	r6, [r10, #3088]
	str	r0, [r10, #3332]
	eors	r1, r1, r6
	ldr	r6, [r10, #3084]
	vmov	s2, r0
	eors	r6, r6, r3
	ldr	r3, [r10, #3348]
	str	r6, [r10, #3340]
	eor	r0, r7, r3
	ldr	r3, [r10, #3356]
	ldr	r7, [r10, #3100]
	vmov	s8, r6
	eor	r8, r7, r3
	ldr	r3, [r10, #3360]
	str	r1, [r10, #3344]
	eor	r6, lr, r3
	eors	r2, r2, r5
	str	r2, [r10, #3336]
	str	r0, [r10, #3348]
	str	r8, [r10, #3356]
	vmov	s15, r5
	vmov	s3, r4
	vmov	s7, r2
	vmov	s4, r1
	vmov	s1, r6
	str	r6, [r10, #3360]
	ldr	r2, [r10, #3364]
	ldr	r6, [r10, #3132]
	ldr	r7, [r10, #3108]
	ldr	r5, [r10, #3112]
	vmov	r1, s6
	eor	ip, r7, r2
	ldr	r7, [r10, #3368]
	ldr	r2, [r10, #3388]
	str	ip, [r10, #3364]
	mov	r4, r7
	eor	r9, r6, r2
	eors	r5, r5, r4
	ldr	r6, [r10, #3124]
	vmov	s16, r4
	ldr	r4, [r10, #3380]
	ldr	r7, [r10, #3096]
	ldr	r2, [r10, #3372]
	str	r9, [r10, #3388]
	eors	r4, r4, r6
	ldr	r6, [r10, #3116]
	vmov	s10, r9
	eors	r7, r7, r1
	eors	r2, r2, r6
	str	r7, [r10, #3352]
	ldr	r6, [r10, #3376]
	vmov	s9, r7
	ldr	r7, [r10, #3120]
	ldr	r1, [r10, #3384]
	str	r5, [r10, #3368]
	eor	r3, r6, r7
	str	r3, [r10, #3376]
	vmov	s5, r3
	vmov	r3, s7
	vmov	r6, s1
	ldr	r7, [r10, #3128]
	str	r4, [r10, #3380]
	eor	r9, r3, r9
	vmov	r3, s8
	str	r2, [r10, #3372]
	eor	fp, r3, r6
	eors	r1, r1, r7
	mov	r7, fp
	eor	fp, r8, r4
	str	r1, [r10, #3384]
	vmov	s11, fp
	vmov	r3, s2
	vmov	s13, r7
	eor	fp, r3, r5
	eor	r5, ip, r5
	eor	r5, r5, lr
	eor	lr, r0, r6
	vmov	r6, s9
	vmov	r3, s4
	vmov	s12, fp
	eors	r6, r6, r7
	vmov	r7, s9
	vmov	s14, r6
	ldr	r6, [r10, #3088]
	eors	r7, r7, r0
	eors	r6, r6, r7
	mov	r7, r3
	eors	r7, r7, r0
	vmov	r0, s6
	vmov	s17, r6
	eors	r0, r0, r7
	eor	fp, r9, r3
	vmov	s18, r0
	vmov	r3, s5
	vmov	r0, s11
	vmov	r7, s12
	eor	r6, r0, r3
	vmov	s6, r6
	eor	r6, fp, ip
	eors	r0, r0, r7
	vmov	s11, r6
	vmov	r6, s1
	vmov	s12, r0
	eor	r0, r7, lr
	vmov	r7, s16
	eor	ip, r6, ip
	vmov	s9, ip
	eor	ip, ip, r7
	eor	r7, r9, r1
	eor	lr, lr, r7
	eor	r7, r7, r8
	eor	r9, r9, r6
	eor	r6, r5, r7
	vmov	r3, r5, d1
	eor	ip, ip, lr
	vmov	s16, r6
	vmov	s19, ip
	ldr	r6, [r10, #3076]
	eor	ip, r5, r3
	vmov	r3, s15
	eor	r5, ip, r6
	eor	ip, ip, r3
	vmov	r3, s8
	vmov	s15, ip
	eor	ip, r5, r3
	vmov	r5, s3
	ldr	r6, [r10, #3084]
	vmov	s8, ip
	eors	r5, r5, r3
	vmov	r3, s5
	eors	r5, r5, r6
	ldr	r6, [r10, #3120]
	eor	ip, r3, r4
	eors	r4, r4, r1
	eors	r4, r4, r6
	ldr	r6, [r10, #3124]
	vmov	s20, r4
	eor	r4, ip, r6
	vmov	s21, r4
	eor	r1, r8, r1
	ldr	r4, [r10, #3128]
	vmov	r3, s10
	eor	r1, r1, ip
	eors	r1, r1, r4
	vmov	r4, s5
	eors	r4, r4, r3
	mov	r6, r4
	vmov	r4, s21
	eors	r4, r4, r3
	vmov	s10, r4
	ldr	r4, [r10, #3132]
	vmov	r3, s1
	eor	ip, r6, r4
	vmov	r4, s20
	vmov	s21, ip
	eor	fp, fp, r2
	eor	ip, r4, r0
	vmov	r4, s4
	ldr	r6, [r10, #3092]
	vmov	s5, ip
	eor	r1, r1, fp
	str	r1, [r10, #3128]
	eor	r1, r4, r3
	eor	r1, r1, r8
	eors	r1, r1, r6
	ldr	r6, [r10, #3100]
	vmov	s1, r1
	eor	r4, r4, r8
	eors	r4, r4, r6
	eor	r4, r4, lr
	ldr	r6, [r10, #3116]
	str	r4, [r10, #3100]
	eor	r4, r3, r2
	eors	r4, r4, r6
	vmov	r6, s6
	vmov	r1, s14
	eors	r0, r0, r2
	eors	r0, r0, r7
	eors	r3, r3, r6
	vmov	r6, s2
	vmov	r7, s3
	eors	r5, r5, r0
	str	r5, [r10, #3084]
	eor	r5, r1, r6
	eor	r6, r1, r2
	vmov	r1, s9
	eors	r2, r2, r7
	eors	r2, r2, r1
	ldr	r1, [r10, #3108]
	eors	r2, r2, r1
	vmov	s3, r2
	vmov	r1, s13
	vmov	r2, s11
	eors	r7, r7, r2
	eor	ip, r1, r2
	vmov	r2, s12
	eor	lr, r1, r2
	vmov	r1, s6
	eor	r8, r1, ip
	vmov	r1, s18
	eor	ip, r1, ip
	str	ip, [r10, #3096]
	vmov	r1, s7
	eor	ip, r2, r9
	vmov	r2, s2
	eor	r9, r5, r9
	eor	r3, r3, fp
	eors	r5, r5, r1
	eor	fp, r2, r1
	ldr	r2, [r10, #3072]
	vmov	r1, s21
	eors	r3, r3, r5
	eor	fp, fp, r2
	eors	r5, r5, r1
	vmov	r2, s15
	vmov	r1, s8
	eor	fp, fp, lr
	eor	r4, r4, lr
	str	fp, [r10, #3072]
	eor	lr, r2, r6
	eor	fp, r1, r7
	eors	r4, r4, r0
	eors	r5, r5, r0
	eors	r4, r4, r3
	eor	r0, fp, r3
	eor	r3, lr, r7
	str	r3, [r10, #3080]
	vmov	r3, s17
	vmov	r1, s1
	vmov	r2, s10
	str	r5, [r10, #3132]
	eor	ip, ip, r7
	eor	r3, r3, ip
	str	r3, [r10, #3088]
	vmov	r3, s16
	str	r0, [r10, #3076]
	str	r4, [r10, #3116]
	eor	r0, r3, r9
	vmov	r4, s5
	vmov	r3, s3
	vmov	r5, s19
	str	r0, [r10, #3104]
	eors	r6, r6, r1
	eor	r7, r7, r8
	eor	r1, r2, r9
	eors	r6, r6, r7
	eor	r2, r3, r9
	eor	r1, r1, r8
	vmov	r3, s0
	str	r6, [r10, #3092]
	eor	r4, r4, ip
	eors	r7, r7, r5
	str	r2, [r10, #3108]
	str	r7, [r10, #3112]
	str	r4, [r10, #3120]
	str	r1, [r10, #3124]
	add	r10, r10, #64
	cmp	r10, r3
	bne	.L145
	vmov	r3, s22
.L146:
	ldr	r6, [r3, #3840]
	ldr	r5, [r3, #3844]
	ldr	r7, [r3, #3848]
	ldr	r2, [r3, #3852]
	ldr	r1, [r3, #3584]
	ldr	r0, [r3, #3588]
	ldr	r4, [r3, #3592]
	vmov	s1, r2
	eor	r10, r4, r7
	ldr	r4, [r3, #3596]
	ldr	r2, [r3, #3600]
	str	r10, [r3, #3848]
	eor	r7, r1, r6
	eor	r6, r0, r5
	vmov	r5, s1
	str	r7, [r3, #3840]
	eor	r9, r4, r5
	ldr	r4, [r3, #3856]
	ldr	r5, [r3, #3604]
	str	r6, [r3, #3844]
	eor	lr, r2, r4
	eor	r0, r0, r9
	eor	r4, r1, r10
	vmov	s13, r0
	vmov	s12, r4
	ldr	r4, [r3, #3608]
	ldr	r0, [r3, #3864]
	ldr	r1, [r3, #3860]
	str	r9, [r3, #3852]
	eors	r0, r0, r4
	eors	r2, r2, r0
	ldr	r4, [r3, #3612]
	vmov	s15, r2
	ldr	r2, [r3, #3868]
	str	lr, [r3, #3856]
	eor	fp, r4, r2
	ldr	r4, [r3, #3616]
	ldr	r2, [r3, #3872]
	str	r0, [r3, #3864]
	eors	r5, r5, r1
	eors	r2, r2, r4
	str	r5, [r3, #3860]
	str	fp, [r3, #3868]
	vmov	s3, r7
	vmov	s2, r2
	ldr	r1, [r3, #3876]
	ldr	r7, [r3, #3620]
	str	r2, [r3, #3872]
	eor	ip, r7, r1
	ldr	r1, [r3, #3880]
	ldr	r7, [r3, #3624]
	str	ip, [r3, #3876]
	vmov	s10, ip
	eor	ip, r7, r1
	eor	r4, r4, ip
	ldr	r1, [r3, #3900]
	vmov	s19, r4
	ldr	r7, [r3, #3632]
	ldr	r4, [r3, #3644]
	ldr	r2, [r3, #3640]
	str	ip, [r3, #3880]
	eor	r8, r4, r1
	ldr	r1, [r3, #3888]
	ldr	r4, [r3, #3636]
	str	r8, [r3, #3900]
	eors	r7, r7, r1
	ldr	r1, [r3, #3892]
	str	r7, [r3, #3888]
	eors	r1, r1, r4
	str	r1, [r3, #3892]
	vmov	s4, r1
	ldr	r1, [r3, #3896]
	eors	r1, r1, r2
	ldr	r2, [r3, #3632]
	str	r1, [r3, #3896]
	eor	r4, r4, r8
	eors	r2, r2, r1
	vmov	s21, r4
	vmov	s20, r2
	ldr	r4, [r3, #3884]
	ldr	r2, [r3, #3628]
	vmov	s11, r1
	eors	r2, r2, r4
	str	r2, [r3, #3884]
	vmov	s1, r2
	eor	r2, r10, r8
	mov	r1, r2
	vmov	r2, s2
	eors	r2, r2, r5
	eor	r4, lr, r5
	vmov	s6, r2
	ldr	r5, [r3, #3604]
	eors	r5, r5, r2
	eor	r2, r5, fp
	eors	r4, r4, r0
	vmov	s16, r2
	eor	r5, r4, fp
	vmov	r4, s4
	vmov	s4, r1
	eor	r1, r1, lr
	vmov	s7, r1
	ldr	r2, [r3, #3608]
	ldr	r1, [r3, #3612]
	eors	r5, r5, r2
	eor	lr, lr, r0
	vmov	r2, s2
	vmov	s17, r5
	eor	lr, lr, r1
	vmov	r1, s3
	vmov	s18, lr
	eor	r5, r9, r2
	mov	r2, r5
	eor	lr, r1, r6
	eors	r0, r0, r2
	vmov	s8, r2
	eor	lr, lr, r10
	ldr	r2, [r3, #3592]
	vmov	r1, s7
	eor	lr, lr, r9
	eor	r5, fp, r4
	eor	lr, lr, r2
	vmov	r2, s1
	vmov	s5, r5
	eor	r9, r0, r6
	eor	r5, r6, ip
	vmov	r6, s16
	vmov	s9, r9
	eors	r0, r0, r2
	eor	lr, lr, r0
	vmov	r2, s2
	vmov	s14, lr
	eors	r0, r0, r6
	vmov	r6, s10
	vmov	s16, r0
	eor	lr, r1, r6
	eor	r0, r2, r6
	ldr	r6, [r3, #3628]
	eor	r0, r0, ip
	eor	ip, r2, ip
	vmov	r2, s1
	eor	ip, ip, r6
	ldr	r6, [r3, #3624]
	vmov	s7, ip
	eors	r0, r0, r2
	eor	r9, r1, r2
	eor	ip, r0, r6
	vmov	r1, s11
	ldr	r6, [r3, #3640]
	vmov	r2, s6
	eor	r0, fp, r7
	eors	r0, r0, r4
	eors	r0, r0, r1
	eor	r0, r0, r8
	eors	r0, r0, r6
	vmov	r6, s5
	eor	r0, r0, r9
	str	r0, [r3, #3640]
	eor	r8, r7, r1
	eor	r0, r6, r7
	ldr	r7, [r3, #3644]
	eor	r8, r8, r7
	vmov	s10, r8
	vmov	r7, s4
	vmov	r4, s2
	eors	r1, r1, r7
	eor	r8, r1, fp
	eors	r6, r6, r5
	eors	r1, r1, r2
	eors	r5, r5, r2
	mov	r2, r4
	eors	r2, r2, r0
	eor	r2, r2, r9
	vmov	s2, r2
	vmov	r2, s19
	eor	r9, r2, r8
	vmov	r2, s18
	vmov	s4, r9
	eor	ip, ip, r1
	eors	r1, r1, r2
	str	r1, [r3, #3612]
	vmov	r2, s1
	vmov	r1, s20
	vmov	s5, ip
	eors	r7, r7, r4
	eors	r1, r1, r5
	vmov	r4, s1
	vmov	s6, r1
	eors	r5, r5, r2
	vmov	r2, s3
	ldr	r1, [r3, #3620]
	eors	r4, r4, r2
	vmov	r2, s8
	eor	r5, r5, r8
	eor	ip, r2, r6
	eor	r8, r2, lr
	vmov	r2, s3
	eors	r4, r4, r1
	vmov	r1, s17
	eor	lr, lr, r2
	vmov	r2, s9
	eor	r0, r0, r8
	eor	r8, r1, r8
	str	r8, [r3, #3608]
	eors	r6, r6, r7
	eor	r8, r2, r10
	eors	r7, r7, r2
	vmov	r2, s3
	ldr	r1, [r3, #3596]
	eor	r9, r2, r10
	eor	r9, r9, r1
	vmov	r2, s12
	vmov	r1, s7
	eor	fp, r1, ip
	vmov	r1, s10
	eor	ip, r2, ip
	vmov	r2, s2
	str	ip, [r3, #3584]
	eor	r2, r2, r8
	eor	r8, r1, r8
	vmov	r1, s13
	eor	r10, r1, lr
	vmov	r1, s21
	eor	fp, fp, r5
	eor	ip, r1, r7
	vmov	r1, s14
	eor	r10, r10, r2
	eor	r2, fp, r2
	str	r2, [r3, #3628]
	eor	r2, r1, lr
	str	r2, [r3, #3592]
	eor	r6, r6, lr
	eor	r2, r9, r5
	eor	lr, lr, r0
	eor	r0, ip, r0
	str	r10, [r3, #3588]
	str	r0, [r3, #3636]
	str	r2, [r3, #3596]
	vmov	r2, s15
	vmov	r1, s6
	eor	r0, r8, r5
	eor	r5, r2, r6
	vmov	r2, s16
	str	r5, [r3, #3600]
	eor	ip, r2, lr
	vmov	r2, s4
	str	ip, [r3, #3604]
	eor	r8, r2, r7
	vmov	r2, s5
	str	r8, [r3, #3616]
	eor	r2, r2, lr
	str	r2, [r3, #3624]
	eors	r4, r4, r7
	vmov	r2, s0
	str	r4, [r3, #3620]
	eors	r1, r1, r6
	str	r1, [r3, #3632]
	str	r0, [r3, #3644]
	adds	r3, r3, #64
	cmp	r3, r2
	bne	.L146
	vpop	{s16-s22}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	ibtfy_gf2t16_s3_full_asm, .-ibtfy_gf2t16_s3_full_asm
