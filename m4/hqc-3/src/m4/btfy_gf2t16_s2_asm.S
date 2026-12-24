	.cpu cortex-m4
	.fpu fpv4-sp-d16
	.text
	.align	2
	.global	btfy_gf2t16_s2_asm
	.syntax unified
	.type	btfy_gf2t16_s2_asm, %function
btfy_gf2t16_s2_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16-s28}
	add	r3, r0, #256
	vmov	s0, r3
	mov	ip, r0
	vmov	s8, r0
.L2:
	ldr	r2, [ip, #44]
	ldr	r10, [ip, #280]
	ldr	r1, [ip, #272]
	ldr	r0, [ip, #312]
	ldr	r7, [ip, #316]
	ldr	r8, [ip, #292]
	ldr	r3, [ip, #288]
	eor	fp, r10, r1
	ldr	lr, [ip, #260]
	eor	r4, r0, r3
	ldr	r5, [ip, #308]
	eor	fp, fp, lr
	eor	r6, r4, r5
	ldr	r3, [ip, #268]
	ldr	r5, [ip, #264]
	eor	lr, r6, r3
	vmov	s1, fp
	ldr	r3, [ip, #304]
	eor	r4, r4, fp
	eor	fp, r3, lr
	ldr	r3, [ip, #276]
	eor	r9, r7, r8
	eor	r7, r3, r5
	ldr	r3, [ip, #256]
	eor	r1, r10, r3
	ldr	r10, [ip, #296]
	eor	r1, r1, r7
	eor	r5, r0, r10
	eor	r0, r6, r3
	ldr	r10, [ip, #300]
	vmov	s2, r0
	eor	r0, r8, r10
	eor	r0, r0, r4
	eor	r2, r0, r2
	str	r2, [ip, #44]
	eor	r2, r2, r10
	str	r2, [ip, #300]
	ldr	r2, [ip]
	eor	r10, lr, r10
	eor	r2, r7, r2
	eor	r2, r2, r6
	eor	lr, lr, r5
	eor	r2, r2, r0
	str	r2, [ip]
	eor	r2, r2, r3
	eor	r5, r9, r5
	str	r2, [ip, #256]
	eor	r7, fp, r7
	eor	r5, r5, r1
	ldr	r6, [ip, #60]
	ldr	r3, [ip, #284]
	ldr	r2, [ip, #264]
	eor	r6, r1, r6
	eor	r8, r3, r2
	eor	r8, r8, r5
	eor	r0, r0, r5
	vmov	s3, r7
	eor	fp, fp, r3
	ldr	r5, [ip, #272]
	eor	lr, lr, r8
	eor	r8, r8, r5
	eor	r5, r9, r4
	eor	r5, r5, r7
	vmov	r7, s2
	vmov	s5, r5
	eor	r9, r9, r7
	vmov	s4, r7
	ldr	r7, [ip, #296]
	eor	r4, r4, r7
	eor	r7, fp, r9
	eor	r6, r6, r7
	eor	r4, r4, r7
	ldr	r7, [ip, #20]
	str	r6, [ip, #60]
	eor	r1, r1, r7
	eor	r1, r1, r10
	ldr	r7, [ip, #316]
	eor	r9, lr, r9
	eor	r6, r6, r7
	str	r6, [ip, #316]
	ldr	r7, [ip, #52]
	str	r1, [ip, #20]
	eor	r7, r7, r10
	ldr	r6, [ip, #276]
	eor	r7, r7, r4
	eor	r1, r1, r6
	str	r1, [ip, #276]
	eor	r1, r5, r0
	str	r7, [ip, #52]
	ldr	r6, [ip, #308]
	ldr	r5, [ip, #260]
	eor	r7, r7, r6
	ldr	r6, [ip, #4]
	str	r7, [ip, #308]
	vmov	r7, s1
	eor	r6, r6, r3
	eor	r6, r6, r7
	eor	r6, r6, r1
	str	r6, [ip, #4]
	eor	r6, r6, r5
	str	r6, [ip, #260]
	ldr	r5, [ip, #8]
	ldr	r6, [ip, #12]
	eor	r0, r0, r5
	str	r0, [ip, #8]
	eor	r0, r0, r2
	str	r0, [ip, #264]
	eor	r6, r6, r8
	ldr	r2, [ip, #16]
	eor	r6, r6, r9
	eor	r2, r2, r4
	str	r6, [ip, #12]
	ldr	r5, [ip, #268]
	ldr	r0, [ip, #272]
	eor	r6, r6, r5
	str	r2, [ip, #16]
	str	r6, [ip, #268]
	eor	r2, r2, r0
	str	r2, [ip, #272]
	ldr	r2, [ip, #28]
	ldr	r5, [ip, #24]
	ldr	r4, [ip, #280]
	eor	lr, lr, r5
	str	lr, [ip, #24]
	eor	lr, lr, r4
	str	lr, [ip, #280]
	ldr	r5, [ip, #56]
	eor	r2, r2, r7
	eor	r0, r0, r5
	eor	r0, r0, fp
	vmov	r5, s3
	eor	r2, r2, r5
	str	r2, [ip, #28]
	eor	r2, r2, r3
	str	r2, [ip, #284]
	ldr	fp, [ip, #48]
	str	r0, [ip, #56]
	eor	r7, r7, fp
	eor	r7, r7, r10
	eor	r7, r7, r9
	ldr	lr, [ip, #312]
	vmov	r3, s5
	eor	r0, r0, lr
	str	r0, [ip, #312]
	ldr	lr, [ip, #32]
	ldr	r6, [ip, #36]
	vmov	r4, s4
	eor	r6, r6, r4
	eor	r6, r6, r8
	ldr	r4, [ip, #40]
	eor	r6, r6, r3
	eor	r8, r8, r4
	eor	r1, r1, lr
	ldr	r5, [ip, #304]
	str	r7, [ip, #48]
	eor	r7, r7, r5
	str	r7, [ip, #304]
	str	r6, [ip, #36]
	ldr	r2, [ip, #292]
	ldr	fp, [ip, #296]
	eor	r6, r6, r2
	str	r8, [ip, #40]
	eor	r8, r8, fp
	str	r6, [ip, #292]
	str	r8, [ip, #296]
	str	r1, [ip, #32]
	ldr	r0, [ip, #288]
	eor	r1, r1, r0
	str	r1, [ip, #288]
	add	ip, ip, #64
	vmov	r3, s0
	cmp	r3, ip
	bne	.L2
	vmov	r8, s8
	mov	r9, r8
	vmov	s16, r8
.L3:
	ldr	r1, [r9, #776]
	ldr	r2, [r9, #780]
	ldr	r3, [r9, #784]
	ldr	r4, [r9, #788]
	ldr	r5, [r9, #792]
	ldr	r6, [r9, #796]
	ldr	r7, [r9, #800]
	ldr	r8, [r9, #804]
	ldr	r10, [r9, #808]
	ldr	fp, [r9, #812]
	ldr	ip, [r9, #816]
	ldr	lr, [r9, #820]
	vmov	s1, r6
	vmov	s2, r1
	ldr	r6, [r9, #824]
	ldr	r1, [r9, #828]
	vmov	s3, r6
	eor	r6, ip, r10
	vmov	s5, r6
	vmov	s4, ip
	eor	r6, r5, fp
	vmov	s6, r6
	ldr	r0, [r9, #772]
	ldr	ip, [r9, #768]
	vmov	s7, fp
	eor	r6, r3, fp
	eor	fp, r10, r0
	vmov	s8, r3
	eor	r3, r5, r4
	eor	fp, fp, r4
	vmov	s9, r4
	eor	r4, r7, r2
	vmov	s10, r2
	eor	r2, r1, ip
	vmov	s11, r1
	eor	fp, fp, r4
	eor	fp, fp, r2
	eor	r1, lr, r4
	vmov	s12, r4
	eor	r4, r8, r10
	eor	r10, r1, r2
	vmov	s13, r7
	eor	r2, r4, r2
	eor	r7, r3, r2
	vmov	s14, r7
	eor	r7, r0, r4
	eor	r3, r8, r3
	vmov	s15, r7
	eor	r8, lr, r3
	vmov	r7, s3
	eor	r3, r7, r3
	vmov	s17, r3
	eor	r10, r10, r3
	ldr	r3, [r9, #536]
	eor	r10, r10, r3
	str	r10, [r9, #536]
	eor	r10, r10, r5
	vmov	r3, s2
	str	r10, [r9, #792]
	eor	r10, r3, r6
	eor	r8, r8, r10
	eor	fp, fp, r10
	ldr	r10, [r9, #512]
	eor	r8, r8, r10
	str	r8, [r9, #512]
	eor	r8, r8, ip
	str	r8, [r9, #768]
	ldr	r8, [r9, #520]
	vmov	r10, s5
	eor	fp, fp, r8
	str	fp, [r9, #520]
	eor	fp, fp, r3
	str	fp, [r9, #776]
	eor	ip, ip, r1
	vmov	r8, s6
	eor	r8, r8, ip
	eor	r10, r10, r8
	ldr	fp, [r9, #544]
	eor	ip, r5, r0
	eor	r10, r10, fp
	vmov	fp, s13
	str	r10, [r9, #544]
	eor	r5, fp, r5
	eor	r10, r10, fp
	vmov	s5, r0
	str	r10, [r9, #800]
	vmov	r0, s1
	eor	ip, ip, r0
	eor	ip, ip, r2
	eor	r10, r4, r6
	eor	r5, r5, r4
	ldr	r4, [r9, #564]
	eor	ip, ip, r6
	eor	ip, ip, r4
	str	ip, [r9, #564]
	vmov	r4, s8
	eor	ip, ip, lr
	eor	r6, r7, r4
	str	ip, [r9, #820]
	eor	ip, r3, r6
	eor	r8, ip, r8
	eor	r2, r2, ip
	ldr	ip, [r9, #524]
	eor	r2, r2, ip
	ldr	ip, [r9, #532]
	str	r2, [r9, #524]
	eor	r8, r8, ip
	str	r8, [r9, #532]
	vmov	ip, s9
	eor	r8, r8, ip
	str	r8, [r9, #788]
	vmov	r8, s10
	eor	r2, r2, r8
	str	r2, [r9, #780]
	vmov	r2, s4
	eor	lr, r2, r0
	vmov	r2, s12
	eor	r3, r3, lr
	eor	r8, r8, r3
	eor	r3, r1, r3
	vmov	r0, s15
	eor	r1, r1, lr
	eor	r2, r2, lr
	vmov	lr, s17
	eor	r0, r0, r8
	eor	lr, r8, lr
	eor	r10, r10, r1
	ldr	r8, [r9, #516]
	eor	r10, r10, r8
	str	r10, [r9, #516]
	vmov	r8, s5
	eor	r10, r10, r8
	eor	r8, r8, r6
	eor	ip, ip, r8
	str	r10, [r9, #772]
	ldr	r10, [r9, #572]
	eor	r5, r5, r8
	eor	lr, lr, r10
	ldr	r10, [r9, #548]
	str	lr, [r9, #572]
	eor	r0, r0, r10
	ldr	r10, [r9, #804]
	str	r0, [r9, #548]
	eor	r0, r0, r10
	str	r0, [r9, #804]
	vmov	r0, s11
	eor	lr, lr, r0
	eor	r0, r0, r6
	eor	r0, r0, r1
	ldr	r1, [r9, #568]
	str	lr, [r9, #828]
	eor	r0, r0, r1
	str	r0, [r9, #568]
	eor	r0, r0, r7
	str	r0, [r9, #824]
	vmov	r0, s14
	eor	r2, r2, r8
	ldr	r1, [r9, #556]
	eor	fp, fp, ip
	eor	r5, r5, r1
	eor	r3, r3, ip
	eor	r2, r2, r0
	eor	r6, r6, r0
	ldr	r0, [r9, #528]
	vmov	r1, s7
	eor	r2, r2, r0
	ldr	r0, [r9, #540]
	str	r2, [r9, #528]
	eor	r3, r3, r0
	eor	r2, r2, r4
	str	r5, [r9, #556]
	eor	r5, r5, r1
	str	r3, [r9, #540]
	vmov	r0, s1
	eor	r3, r3, r0
	eor	r0, r1, r0
	str	r2, [r9, #784]
	str	r3, [r9, #796]
	eor	fp, fp, r0
	eor	r6, r6, r0
	ldr	r0, [r9, #552]
	str	r5, [r9, #812]
	eor	r6, r6, r0
	ldr	r0, [r9, #560]
	str	r6, [r9, #552]
	eor	fp, fp, r0
	vmov	r0, s4
	str	fp, [r9, #560]
	eor	fp, fp, r0
	ldr	r0, [r9, #808]
	str	fp, [r9, #816]
	eor	r6, r6, r0
	str	r6, [r9, #808]
	add	r9, r9, #64
	vmov	r3, s0
	cmp	r3, r9
	bne	.L3
	vmov	r8, s16
	mov	r6, r8
	vmov	s17, r8
.L4:
	ldr	r0, [r6, #1284]
	ldr	r1, [r6, #1288]
	ldr	r2, [r6, #1292]
	ldr	r3, [r6, #1296]
	ldr	r4, [r6, #1300]
	ldr	r5, [r6, #1304]
	ldr	r7, [r6, #1308]
	ldr	r8, [r6, #1312]
	ldr	r9, [r6, #1316]
	ldr	r10, [r6, #1320]
	ldr	fp, [r6, #1324]
	ldr	ip, [r6, #1328]
	ldr	lr, [r6, #1332]
	vmov	s1, r2
	vmov	s3, lr
	ldr	r2, [r6, #1336]
	eor	lr, r8, r10
	vmov	s2, r2
	ldr	r2, [r6, #1340]
	vmov	s4, r10
	eor	r10, r4, r2
	vmov	s5, r2
	vmov	s6, r4
	eor	lr, lr, fp
	eor	r4, r3, r0
	eor	lr, lr, r4
	ldr	r2, [r6, #1032]
	eor	lr, lr, r10
	eor	lr, lr, r2
	str	lr, [r6, #1032]
	eor	lr, lr, r1
	str	lr, [r6, #1288]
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
	ldr	lr, [r6, #1084]
	vmov	s18, r1
	eor	r8, r8, lr
	str	r8, [r6, #1084]
	vmov	lr, s5
	eor	r8, r8, lr
	str	r8, [r6, #1340]
	eor	r8, r4, r1
	vmov	r1, s2
	eor	r4, r1, r4
	eor	lr, lr, r4
	vmov	s5, lr
	eor	r10, r10, r4
	ldr	lr, [r6, #1068]
	vmov	s19, r8
	eor	r10, r10, lr
	eor	lr, r5, r8
	str	r10, [r6, #1068]
	eor	r10, r10, fp
	str	r10, [r6, #1324]
	eor	lr, lr, r2
	ldr	r10, [r6, #1024]
	ldr	r2, [r6, #1280]
	eor	lr, lr, r10
	eor	r10, r3, r4
	str	lr, [r6, #1024]
	eor	lr, lr, r2
	eor	fp, fp, r10
	str	lr, [r6, #1280]
	eor	r4, r4, r0
	eor	r4, r4, ip
	ldr	r10, [r6, #1052]
	vmov	ip, s18
	eor	r4, r4, r10
	str	r4, [r6, #1052]
	eor	r4, r4, r7
	str	r4, [r6, #1308]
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
	ldr	lr, [r6, #1060]
	eor	r9, r9, fp
	eor	r10, r10, lr
	ldr	lr, [r6, #1072]
	str	r10, [r6, #1060]
	eor	r9, r9, lr
	str	r9, [r6, #1072]
	eor	r9, r9, r3
	vmov	lr, s11
	eor	r10, r10, lr
	str	r10, [r6, #1316]
	str	r9, [r6, #1328]
	vmov	r10, s6
	eor	lr, r2, lr
	eor	r2, r10, r2
	eor	r2, r2, r1
	eor	r2, r2, ip
	vmov	r3, s9
	eor	r2, r2, r0
	ldr	r9, [r6, #1044]
	eor	r0, r3, r0
	eor	r2, r2, r9
	str	r2, [r6, #1044]
	eor	r2, r2, r10
	str	r2, [r6, #1300]
	eor	r4, r4, r0
	ldr	r2, [r6, #1080]
	eor	r0, r0, r2
	str	r0, [r6, #1080]
	eor	r0, r0, r1
	eor	r1, r1, lr
	str	r0, [r6, #1336]
	vmov	r0, s4
	eor	r4, r4, r1
	eor	r8, r8, r1
	ldr	r1, [r6, #1048]
	eor	lr, r0, lr
	eor	r4, r4, r1
	str	r4, [r6, #1048]
	eor	r4, r4, r5
	ldr	r1, [r6, #1064]
	str	r4, [r6, #1304]
	eor	r8, r8, r1
	str	r8, [r6, #1064]
	eor	r8, r8, r0
	vmov	r1, s8
	eor	r1, lr, r1
	eor	r7, r7, r1
	str	r8, [r6, #1320]
	eor	r7, r7, fp
	ldr	r0, [r6, #1076]
	vmov	r2, s19
	eor	r7, r7, r0
	str	r7, [r6, #1076]
	vmov	r0, s3
	eor	r7, r7, r0
	str	r7, [r6, #1332]
	eor	r0, r0, lr
	eor	r0, r0, r2
	vmov	r2, s10
	eor	r0, r0, r2
	vmov	r2, s5
	ldr	r5, [r6, #1028]
	ldr	r4, [r6, #1036]
	eor	r0, r0, r5
	eor	lr, lr, r2
	eor	lr, lr, r4
	vmov	r5, s15
	str	lr, [r6, #1036]
	vmov	r4, s1
	eor	lr, lr, r4
	eor	r1, r5, r1
	vmov	r7, s14
	eor	r4, r4, r1
	eor	r7, r7, r1
	str	lr, [r6, #1292]
	str	r0, [r6, #1028]
	eor	r4, r4, r2
	ldr	r1, [r6, #1040]
	eor	r4, r4, r1
	str	r4, [r6, #1040]
	eor	r4, r4, r3
	vmov	r1, s13
	eor	r0, r0, r1
	str	r0, [r6, #1284]
	ldr	r0, [r6, #1056]
	str	r4, [r6, #1296]
	eor	r7, r7, r0
	str	r7, [r6, #1056]
	eor	r7, r7, r5
	str	r7, [r6, #1312]
	adds	r6, r6, #64
	vmov	r3, s0
	cmp	r3, r6
	bne	.L4
	vmov	r8, s17
	mov	ip, r8
	vmov	s25, r8
.L5:
	ldr	r1, [ip, #1816]
	ldr	r2, [ip, #1820]
	ldr	r3, [ip, #1824]
	ldr	r4, [ip, #1828]
	ldr	r5, [ip, #1832]
	ldr	r6, [ip, #1836]
	ldr	r7, [ip, #1840]
	ldr	r8, [ip, #1844]
	ldr	r9, [ip, #1848]
	ldr	r10, [ip, #1852]
	vmov	s1, r4
	eor	fp, r3, r5
	ldr	r0, [ip, #1812]
	vmov	s4, fp
	eor	r4, r8, r5
	eor	lr, r7, r1
	vmov	s2, r7
	ldr	r7, [ip, #1808]
	vmov	s3, r5
	eor	fp, r0, r10
	eor	r5, r0, r7
	eor	r0, r9, r2
	eor	r0, r0, fp
	eor	r0, r0, lr
	vmov	s5, r0
	eor	r0, r3, r7
	eor	r4, r4, r0
	vmov	s6, r4
	eor	r4, r1, r6
	vmov	s8, r1
	ldr	r1, [ip, #1804]
	vmov	s9, r7
	eor	r7, r8, r1
	eor	r8, r6, r0
	eor	r8, r8, fp
	vmov	s11, r1
	vmov	s10, r8
	vmov	r1, s4
	ldr	r8, [ip, #1792]
	vmov	s12, r6
	eor	r1, r1, r8
	eor	r1, r1, r7
	eor	r5, r5, r4
	vmov	s7, r4
	ldr	r4, [ip, #1800]
	eor	r1, r1, lr
	vmov	s4, lr
	ldr	lr, [ip, #1568]
	vmov	r6, s5
	eor	r1, r1, lr
	str	r1, [ip, #1568]
	eor	r1, r1, r3
	str	r1, [ip, #1824]
	eor	r1, r9, r0
	eor	lr, r10, r2
	eor	lr, lr, r0
	eor	fp, r1, fp
	eor	r3, r4, r7
	ldr	r0, [ip, #1592]
	eor	lr, lr, r7
	eor	lr, lr, r0
	str	lr, [ip, #1592]
	eor	lr, lr, r9
	str	lr, [ip, #1848]
	vmov	r0, s1
	eor	lr, r0, r3
	eor	r5, r5, lr
	eor	r6, r6, lr
	ldr	lr, [ip, #1536]
	eor	r3, r1, r3
	eor	r5, r5, lr
	ldr	lr, [ip, #1596]
	str	r5, [ip, #1536]
	eor	r6, r6, lr
	str	r6, [ip, #1596]
	eor	r6, r6, r10
	eor	r5, r5, r8
	str	r5, [ip, #1792]
	eor	r10, r4, r10
	str	r6, [ip, #1852]
	eor	r5, r0, r8
	eor	r9, r9, r5
	eor	r5, r5, fp
	vmov	r6, s9
	eor	r9, r6, r9
	vmov	s13, r10
	eor	r7, r7, r5
	ldr	lr, [ip, #1560]
	ldr	r10, [ip, #1564]
	eor	r7, r7, lr
	str	r7, [ip, #1560]
	vmov	lr, s8
	eor	r7, r7, lr
	str	r7, [ip, #1816]
	vmov	s5, r5
	vmov	r6, s2
	ldr	r7, [ip, #1796]
	eor	r5, r6, r7
	eor	r5, r5, r3
	eor	r5, r5, r10
	str	r5, [ip, #1564]
	eor	r5, r5, r2
	str	r5, [ip, #1820]
	vmov	r5, s12
	eor	r2, r5, r2
	eor	r8, r8, r2
	eor	r8, r8, r3
	ldr	r3, [ip, #1556]
	eor	lr, lr, r2
	eor	r8, r8, r3
	ldr	r3, [ip, #1812]
	str	r8, [ip, #1556]
	eor	r8, r8, r3
	eor	r3, r7, r2
	eor	r2, r6, r2
	str	r8, [ip, #1812]
	eor	r2, r4, r2
	eor	r3, r3, fp
	ldr	r8, [ip, #1584]
	eor	r2, r0, r2
	eor	r3, r3, r8
	vmov	r8, s6
	str	r3, [ip, #1584]
	eor	r3, r3, r6
	str	r3, [ip, #1840]
	eor	r8, r8, r2
	ldr	r3, [ip, #1540]
	eor	r8, r8, r3
	str	r8, [ip, #1540]
	eor	r8, r8, r7
	str	r8, [ip, #1796]
	vmov	r3, s11
	eor	r6, r7, r3
	eor	r6, r6, r2
	vmov	r2, s3
	eor	r7, r2, r7
	vmov	r8, s7
	eor	r1, r1, r7
	eor	r1, r1, r8
	ldr	r8, [ip, #1580]
	eor	r1, r1, r8
	str	r1, [ip, #1580]
	eor	r1, r1, r5
	str	r1, [ip, #1836]
	ldr	r1, [ip, #1572]
	vmov	r5, s13
	eor	r6, r6, r1
	str	r6, [ip, #1572]
	eor	r6, r6, r0
	eor	r0, r7, r9
	str	r6, [ip, #1828]
	eor	r7, r3, r7
	vmov	r1, s10
	eor	r5, r5, r7
	vmov	r6, s4
	eor	r0, r0, lr
	eor	r1, r1, r7
	eor	r6, r6, r7
	ldr	r7, [ip, #1588]
	eor	r5, r5, r9
	eor	r0, r0, r7
	vmov	r7, s5
	eor	r6, r6, r7
	ldr	r8, [ip, #1548]
	eor	r7, r7, lr
	eor	r5, r5, r8
	str	r5, [ip, #1548]
	eor	r5, r5, r3
	str	r0, [ip, #1588]
	ldr	r8, [ip, #1844]
	str	r5, [ip, #1804]
	eor	r0, r0, r8
	str	r0, [ip, #1844]
	ldr	r0, [ip, #1576]
	eor	r7, r7, r0
	ldr	r0, [ip, #1552]
	str	r7, [ip, #1576]
	eor	r6, r6, r0
	ldr	r0, [ip, #1544]
	eor	r7, r7, r2
	eor	r1, r1, r0
	str	r1, [ip, #1544]
	eor	r1, r1, r4
	str	r6, [ip, #1552]
	vmov	r0, s9
	eor	r6, r6, r0
	str	r7, [ip, #1832]
	str	r6, [ip, #1808]
	str	r1, [ip, #1800]
	add	ip, ip, #64
	vmov	r3, s0
	cmp	r3, ip
	bne	.L5
	vmov	r8, s25
	mov	ip, r8
	vmov	s19, r8
.L6:
	ldr	r0, [ip, #2304]
	ldr	r1, [ip, #2308]
	ldr	r2, [ip, #2312]
	ldr	r3, [ip, #2316]
	ldr	r4, [ip, #2320]
	ldr	r5, [ip, #2324]
	ldr	r6, [ip, #2328]
	ldr	r7, [ip, #2332]
	ldr	r8, [ip, #2336]
	ldr	r9, [ip, #2340]
	ldr	r10, [ip, #2344]
	ldr	fp, [ip, #2348]
	ldr	lr, [ip, #2352]
	vmov	s1, r1
	vmov	s2, r7
	vmov	s4, r5
	vmov	s3, r6
	ldr	r6, [ip, #2364]
	ldr	r1, [ip, #2356]
	ldr	r7, [ip, #2360]
	vmov	s5, r0
	eor	r5, r8, r0
	eor	r0, r6, r2
	eor	r0, r0, r10
	vmov	s6, r6
	eor	r6, r1, r3
	vmov	s7, r3
	eor	r3, r9, lr
	eor	r1, r7, r5
	vmov	s9, r1
	vmov	s10, r8
	eor	r0, r0, r5
	vmov	s8, r10
	eor	r3, r3, r10
	eor	r1, r4, fp
	ldr	r10, [ip, #2068]
	eor	r3, r3, r1
	vmov	r8, s4
	eor	r1, r8, r1
	eor	r0, r0, r1
	vmov	s11, r1
	eor	r1, r2, r6
	eor	r3, r3, r1
	vmov	s12, r0
	vmov	r0, s3
	eor	r6, r0, r6
	eor	r0, r7, r4
	eor	r4, fp, r0
	eor	r1, r5, r1
	eor	r1, r1, r4
	eor	r1, r1, r10
	str	r1, [ip, #2068]
	eor	r1, r1, r8
	str	r1, [ip, #2324]
	eor	r1, lr, r6
	eor	r6, r9, r6
	vmov	s13, r6
	vmov	r10, s10
	vmov	s14, r0
	vmov	r6, s2
	eor	r0, r10, r6
	vmov	s16, lr
	vmov	s15, r0
	eor	r3, r3, r0
	eor	r0, r7, r2
	vmov	r7, s1
	eor	lr, r10, r7
	eor	r0, r0, lr
	vmov	s17, lr
	eor	r0, r0, r1
	ldr	lr, [ip, #2076]
	eor	r1, r5, r1
	eor	r0, r0, lr
	str	r0, [ip, #2076]
	eor	r0, r0, r6
	str	r0, [ip, #2332]
	ldr	r0, [ip, #2080]
	eor	r5, r8, r5
	eor	r1, r1, r0
	str	r1, [ip, #2080]
	eor	r1, r1, r10
	str	r1, [ip, #2336]
	vmov	r0, s6
	eor	r1, r0, r6
	ldr	r10, [ip, #2056]
	vmov	lr, s12
	eor	lr, lr, r10
	str	lr, [ip, #2056]
	eor	lr, lr, r2
	eor	r6, r2, r6
	str	lr, [ip, #2312]
	eor	r2, r8, r2
	ldr	lr, [ip, #2052]
	vmov	s1, r2
	eor	r3, r3, lr
	str	r3, [ip, #2052]
	eor	r3, r3, r7
	str	r3, [ip, #2308]
	eor	r3, r9, r7
	vmov	lr, s3
	eor	r7, lr, r7
	eor	r7, r7, r4
	ldr	r4, [ip, #2092]
	eor	r6, r6, r3
	eor	r7, r7, r4
	str	r7, [ip, #2092]
	eor	r7, r7, fp
	str	r7, [ip, #2348]
	vmov	r7, s16
	vmov	r4, s7
	eor	r10, r4, r7
	eor	r6, r6, r10
	ldr	r2, [ip, #2084]
	eor	r5, r5, r10
	eor	r6, r6, r2
	vmov	r2, s14
	str	r6, [ip, #2084]
	eor	r6, r6, r9
	str	r6, [ip, #2340]
	eor	r10, r2, r10
	vmov	r6, s15
	eor	r10, r10, r6
	ldr	r6, [ip, #2104]
	ldr	r9, [ip, #2360]
	eor	r10, r10, r6
	vmov	r6, s8
	eor	r2, r6, r2
	eor	r8, r8, r2
	eor	r2, r2, r3
	str	r10, [ip, #2104]
	eor	r10, r10, r9
	eor	fp, fp, r2
	eor	r2, r0, r2
	eor	r5, r5, r2
	ldr	r3, [ip, #2064]
	str	r10, [ip, #2360]
	eor	r5, r5, r3
	eor	r2, r4, r2
	ldr	r3, [ip, #2060]
	str	r5, [ip, #2064]
	eor	r2, r2, r3
	str	r2, [ip, #2060]
	eor	r2, r2, r4
	str	r2, [ip, #2316]
	ldr	r2, [ip, #2320]
	vmov	r3, s5
	eor	r5, r5, r2
	eor	r2, lr, r1
	eor	r2, r3, r2
	str	r5, [ip, #2320]
	eor	fp, fp, r2
	eor	r8, r8, r2
	ldr	r2, [ip, #2088]
	vmov	r5, s17
	eor	r8, r8, r2
	ldr	r2, [ip, #2100]
	str	r8, [ip, #2088]
	eor	fp, fp, r2
	eor	r8, r8, r6
	str	r8, [ip, #2344]
	str	fp, [ip, #2100]
	ldr	r2, [ip, #2356]
	eor	fp, fp, r2
	vmov	r2, s11
	eor	r4, r1, r2
	eor	r4, r4, r5
	ldr	r5, [ip, #2096]
	str	fp, [ip, #2356]
	eor	r4, r4, r5
	str	r4, [ip, #2096]
	eor	r4, r4, r7
	str	r4, [ip, #2352]
	vmov	r4, s13
	eor	r2, r2, r4
	eor	r1, r1, r4
	vmov	r4, s1
	vmov	r5, s9
	eor	r4, r4, r1
	eor	r5, r5, r1
	ldr	r1, [ip, #2048]
	eor	r2, r2, r1
	str	r2, [ip, #2048]
	ldr	r1, [ip, #2108]
	eor	r2, r2, r3
	eor	r4, r4, r1
	str	r4, [ip, #2108]
	eor	r4, r4, r0
	ldr	r0, [ip, #2072]
	str	r2, [ip, #2304]
	eor	r5, r5, r0
	str	r5, [ip, #2072]
	eor	r5, r5, lr
	str	r4, [ip, #2364]
	str	r5, [ip, #2328]
	add	ip, ip, #64
	vmov	r3, s0
	cmp	r3, ip
	bne	.L6
	vmov	r8, s19
	mov	r9, r8
	vmov	s21, r8
.L7:
	ldr	r0, [r9, #2828]
	ldr	r1, [r9, #2832]
	ldr	r2, [r9, #2836]
	ldr	r3, [r9, #2840]
	ldr	r4, [r9, #2844]
	ldr	r5, [r9, #2848]
	ldr	r6, [r9, #2852]
	ldr	r7, [r9, #2856]
	ldr	r8, [r9, #2860]
	ldr	r10, [r9, #2864]
	ldr	fp, [r9, #2868]
	ldr	ip, [r9, #2872]
	ldr	lr, [r9, #2876]
	vmov	s3, r10
	vmov	s2, r0
	vmov	s1, r6
	ldr	r0, [r9, #2820]
	ldr	r10, [r9, #2824]
	ldr	r6, [r9, #2816]
	vmov	s4, r1
	eor	r1, fp, r5
	vmov	s6, r5
	eor	r5, r2, r3
	eor	r5, r5, r4
	vmov	s7, r5
	eor	r5, r6, r8
	vmov	s9, r5
	vmov	s8, r6
	eor	r5, fp, ip
	vmov	s10, fp
	vmov	s11, r5
	eor	r5, r0, ip
	vmov	s5, lr
	eor	r1, r1, lr
	eor	r6, r0, r4
	ldr	lr, [r9, #2604]
	eor	r1, r1, r6
	eor	fp, r2, r10
	eor	r5, r5, r3
	vmov	s12, r3
	vmov	s13, r0
	vmov	r3, s4
	eor	r0, r3, r7
	eor	r5, r5, r0
	eor	r5, r5, lr
	str	r5, [r9, #2604]
	eor	r5, r5, r8
	eor	r8, r3, r8
	eor	r8, r2, r8
	str	r5, [r9, #2860]
	ldr	r5, [r9, #2608]
	eor	r1, r1, r8
	eor	r1, r1, r5
	vmov	r5, s3
	str	r1, [r9, #2608]
	eor	lr, r5, r6
	eor	r1, r1, r5
	str	r1, [r9, #2864]
	eor	r1, ip, r4
	eor	r1, r1, fp
	vmov	s14, r1
	vmov	s15, r8
	vmov	r1, s6
	vmov	s16, lr
	vmov	r8, s2
	eor	lr, r1, r8
	eor	r5, r5, lr
	eor	r1, r10, r5
	eor	r6, r6, r1
	eor	fp, lr, fp
	ldr	r8, [r9, #2588]
	vmov	r1, s11
	vmov	s3, r10
	eor	r10, r6, r1
	eor	r10, r10, r8
	vmov	r8, s9
	eor	r1, r8, r1
	str	r10, [r9, #2588]
	eor	r10, r10, r4
	str	r10, [r9, #2844]
	eor	r4, r3, r4
	ldr	r10, [r9, #2580]
	eor	r1, r1, fp
	eor	r1, r1, r10
	str	r1, [r9, #2580]
	eor	r1, r1, r2
	str	r1, [r9, #2836]
	vmov	r1, s5
	eor	r2, ip, r1
	eor	r4, r4, r2
	eor	lr, lr, r2
	eor	r2, r0, r2
	eor	r0, r0, r8
	eor	r4, r4, r5
	ldr	r10, [r9, #2616]
	eor	r8, r8, r2
	eor	r4, r4, r10
	str	r4, [r9, #2616]
	eor	r4, r4, ip
	str	r4, [r9, #2872]
	vmov	r4, s13
	vmov	ip, s7
	eor	r2, r4, r2
	vmov	r10, s1
	eor	r2, r10, r2
	ldr	r3, [r9, #2600]
	eor	ip, ip, r8
	eor	ip, ip, r3
	str	ip, [r9, #2600]
	eor	ip, ip, r7
	str	ip, [r9, #2856]
	ldr	r3, [r9, #2596]
	vmov	r7, s12
	eor	r3, r6, r3
	str	r3, [r9, #2596]
	eor	r3, r3, r10
	str	r3, [r9, #2852]
	vmov	r3, s10
	eor	r10, r3, r10
	eor	r6, r10, r6
	eor	r6, r6, r0
	eor	r0, r1, r0
	eor	r0, r0, fp
	vmov	s1, r0
	vmov	fp, s16
	eor	r10, r7, r10
	eor	fp, fp, r10
	eor	fp, fp, r8
	ldr	r8, [r9, #2612]
	vmov	ip, s15
	eor	fp, fp, r8
	str	fp, [r9, #2612]
	eor	fp, fp, r3
	ldr	r8, [r9, #2564]
	str	fp, [r9, #2868]
	eor	r6, r6, r8
	str	r6, [r9, #2564]
	eor	r6, r6, r4
	vmov	r8, s2
	str	r6, [r9, #2820]
	eor	fp, r8, r10
	eor	r4, r4, fp
	eor	r4, r4, ip
	ldr	r3, [r9, #2560]
	vmov	ip, s14
	eor	ip, ip, fp
	vmov	fp, s8
	ldr	r0, [r9, #2620]
	eor	r10, fp, r10
	eor	ip, ip, r0
	eor	lr, lr, r10
	eor	r4, r4, r3
	str	r4, [r9, #2560]
	str	ip, [r9, #2620]
	eor	ip, ip, r1
	ldr	r0, [r9, #2584]
	eor	r10, r5, r10
	eor	lr, lr, r0
	eor	r5, fp, r5
	str	lr, [r9, #2584]
	eor	r4, r4, fp
	eor	lr, lr, r7
	ldr	r6, [r9, #2572]
	ldr	r0, [r9, #2576]
	eor	r5, r5, r2
	eor	r5, r5, r0
	str	ip, [r9, #2876]
	str	r4, [r9, #2816]
	str	lr, [r9, #2840]
	str	r5, [r9, #2576]
	vmov	r0, s4
	eor	r5, r5, r0
	ldr	r0, [r9, #2592]
	str	r5, [r9, #2832]
	eor	r10, r10, r0
	vmov	r0, s3
	eor	r2, r0, r2
	eor	r2, r2, r6
	str	r2, [r9, #2572]
	eor	r2, r2, r8
	str	r2, [r9, #2828]
	str	r10, [r9, #2592]
	vmov	r1, s6
	eor	r10, r10, r1
	str	r10, [r9, #2848]
	ldr	r1, [r9, #2568]
	vmov	r2, s1
	eor	r2, r2, r1
	str	r2, [r9, #2568]
	eor	r2, r2, r0
	str	r2, [r9, #2824]
	add	r9, r9, #64
	vmov	r3, s0
	cmp	r3, r9
	bne	.L7
	vmov	r8, s21
	mov	ip, r8
	vmov	s18, r8
.L8:
	ldr	r8, [ip, #3340]
	ldr	r9, [ip, #3344]
	ldr	r10, [ip, #3348]
	ldr	fp, [ip, #3352]
	ldr	lr, [ip, #3356]
	ldr	r0, [ip, #3360]
	ldr	r4, [ip, #3364]
	ldr	r5, [ip, #3368]
	ldr	r1, [ip, #3372]
	ldr	r3, [ip, #3376]
	vmov	s1, r5
	ldr	r6, [ip, #3384]
	ldr	r7, [ip, #3388]
	ldr	r5, [ip, #3380]
	vmov	s2, r7
	ldr	r2, [ip, #3116]
	eor	r7, r9, lr
	vmov	s3, lr
	eor	lr, r4, fp
	vmov	s7, r4
	eor	r4, r3, r5
	vmov	s8, r3
	vmov	s4, r9
	eor	lr, r9, lr
	eor	r9, fp, r8
	vmov	s5, r8
	eor	r8, r10, r1
	vmov	s6, r8
	eor	r8, r0, r7
	vmov	s10, r8
	vmov	s9, r10
	ldr	r8, [ip, #3332]
	ldr	r3, [ip, #3336]
	ldr	r10, [ip, #3328]
	vmov	s11, r5
	eor	r5, r0, r10
	eor	r5, r5, r9
	eor	r4, r4, r0
	vmov	s12, r0
	eor	r0, r6, r8
	eor	r4, r4, r0
	eor	r0, r0, lr
	eor	r0, r0, r2
	str	r0, [ip, #3116]
	eor	r0, r0, r1
	str	r0, [ip, #3372]
	eor	r0, fp, r10
	eor	r0, r0, r1
	eor	r0, r0, r7
	vmov	r2, s3
	eor	r7, r2, r3
	eor	r7, r7, r1
	vmov	s13, r7
	vmov	r7, s11
	eor	r1, r7, r1
	eor	r9, r3, r9
	vmov	r7, s10
	vmov	s14, r0
	eor	r0, r10, r7
	vmov	s15, r6
	eor	r0, r6, r0
	vmov	r6, s9
	vmov	s16, fp
	eor	fp, r6, r1
	eor	fp, fp, lr
	ldr	lr, [ip, #3072]
	eor	fp, fp, lr
	str	fp, [ip, #3072]
	eor	fp, fp, r10
	vmov	r10, s8
	str	fp, [ip, #3328]
	eor	fp, r10, r1
	eor	r1, r0, r1
	eor	r1, r1, r9
	vmov	lr, s2
	eor	r9, r6, r9
	eor	r9, r2, r9
	eor	r0, lr, r0
	vmov	s17, fp
	eor	r5, r5, fp
	ldr	fp, [ip, #3092]
	eor	r4, r4, r9
	eor	r1, r1, fp
	ldr	fp, [ip, #3104]
	str	r1, [ip, #3092]
	eor	r5, r5, fp
	eor	r1, r1, r6
	str	r1, [ip, #3348]
	str	r5, [ip, #3104]
	vmov	fp, s12
	eor	r5, r5, fp
	str	r5, [ip, #3360]
	ldr	r5, [ip, #3100]
	vmov	r1, s1
	eor	r4, r4, r5
	str	r4, [ip, #3100]
	eor	r4, r4, r2
	str	r4, [ip, #3356]
	vmov	r2, s7
	eor	r9, r2, r9
	ldr	r4, [ip, #3132]
	eor	r6, r6, r0
	eor	r9, r9, r4
	str	r9, [ip, #3132]
	eor	r9, r9, lr
	vmov	r4, s4
	str	r9, [ip, #3388]
	eor	fp, fp, r1
	eor	lr, lr, r4
	eor	fp, fp, lr
	vmov	r5, s6
	eor	fp, fp, r5
	ldr	r9, [ip, #3080]
	eor	fp, fp, r9
	str	fp, [ip, #3080]
	eor	fp, fp, r3
	str	fp, [ip, #3336]
	eor	r3, r8, r7
	eor	r3, r3, r5
	ldr	r5, [ip, #3120]
	ldr	r9, [ip, #3112]
	eor	r3, r3, r5
	str	r3, [ip, #3120]
	eor	r3, r3, r10
	str	r3, [ip, #3376]
	vmov	r3, s16
	eor	r5, r3, r6
	eor	r5, r5, r9
	str	r5, [ip, #3112]
	eor	r5, r5, r1
	str	r5, [ip, #3368]
	eor	r1, r2, r1
	eor	r5, r7, r1
	vmov	r9, s17
	eor	r5, r5, r9
	ldr	r9, [ip, #3076]
	ldr	fp, [ip, #3128]
	eor	r5, r5, r9
	str	r5, [ip, #3076]
	vmov	r9, s5
	eor	r7, r9, r7
	eor	r7, r7, fp
	eor	r5, r5, r8
	str	r5, [ip, #3332]
	str	r7, [ip, #3128]
	vmov	fp, s15
	eor	r7, r7, fp
	eor	fp, fp, r1
	str	r7, [ip, #3384]
	eor	fp, fp, lr
	ldr	lr, [ip, #3124]
	eor	r1, r8, r1
	vmov	r7, s14
	eor	r7, r7, r1
	eor	r7, r7, lr
	ldr	lr, [ip, #3084]
	eor	r1, r9, r1
	eor	r10, r10, r1
	eor	fp, fp, lr
	str	fp, [ip, #3084]
	eor	fp, fp, r9
	vmov	r1, s13
	str	r7, [ip, #3124]
	vmov	r5, s11
	eor	r7, r7, r5
	eor	r5, r5, r2
	eor	r5, r5, r9
	eor	r5, r5, r0
	str	fp, [ip, #3340]
	eor	r6, r10, r6
	eor	r1, r1, r10
	ldr	r0, [ip, #3108]
	str	r7, [ip, #3380]
	eor	r1, r1, r0
	str	r1, [ip, #3108]
	ldr	r0, [ip, #3096]
	eor	r1, r1, r2
	eor	r5, r5, r0
	str	r5, [ip, #3096]
	eor	r5, r5, r3
	ldr	r0, [ip, #3088]
	str	r1, [ip, #3364]
	eor	r6, r6, r0
	str	r6, [ip, #3088]
	eor	r6, r6, r4
	str	r6, [ip, #3344]
	str	r5, [ip, #3352]
	add	ip, ip, #64
	vmov	r3, s0
	cmp	r3, ip
	bne	.L8
	vmov	r8, s18
	mov	lr, r8
.L9:
	ldr	r0, [lr, #3900]
	ldr	r6, [lr, #3892]
	ldr	r7, [lr, #3896]
	ldr	r3, [lr, #3860]
	ldr	r10, [lr, #3864]
	ldr	fp, [lr, #3868]
	ldr	r8, [lr, #3872]
	ldr	r2, [lr, #3888]
	ldr	r9, [lr, #3856]
	vmov	s1, r8
	ldr	r8, [lr, #3876]
	ldr	ip, [lr, #3880]
	ldr	r4, [lr, #3884]
	eor	r1, r6, r3
	eor	r1, r1, r7
	vmov	s2, r1
	ldr	r1, [lr, #3848]
	vmov	s3, r6
	vmov	s4, r2
	eor	r5, r2, r8
	eor	r2, r3, ip
	eor	r2, r2, r4
	vmov	s5, r2
	ldr	r6, [lr, #3852]
	eor	r2, r9, r8
	vmov	s6, r9
	eor	r9, r10, r4
	eor	r5, r5, r9
	vmov	s7, r5
	vmov	s8, r10
	eor	r5, r3, r10
	vmov	s9, r3
	eor	r3, r1, r5
	vmov	s10, r1
	eor	r1, r8, fp
	eor	r10, r7, r0
	vmov	s11, r3
	eor	r1, r1, r3
	eor	r3, r6, r10
	ldr	r8, [lr, #3844]
	eor	r1, r1, r3
	vmov	s12, r3
	ldr	r3, [lr, #3644]
	vmov	s13, r0
	eor	r1, r1, r3
	str	r1, [lr, #3644]
	eor	r1, r1, r0
	str	r1, [lr, #3900]
	eor	r1, r7, r8
	eor	r3, ip, r2
	eor	r1, r1, r3
	eor	r1, r1, r9
	ldr	r9, [lr, #3628]
	vmov	s14, fp
	eor	r1, r1, r9
	str	r1, [lr, #3628]
	eor	r1, r1, r4
	str	r1, [lr, #3884]
	eor	r1, r4, fp
	eor	r4, r4, r2
	vmov	r9, s3
	eor	r4, r4, r5
	eor	r0, r9, r8
	eor	r2, r2, r10
	eor	r4, r4, r0
	vmov	fp, s9
	eor	r0, fp, r0
	ldr	fp, [lr, #3584]
	vmov	s16, r7
	eor	r4, r4, fp
	ldr	fp, [lr, #3840]
	str	r4, [lr, #3584]
	eor	r10, fp, r10
	eor	r4, r4, fp
	str	r4, [lr, #3840]
	eor	r5, r5, r10
	vmov	s15, r10
	vmov	r10, s10
	eor	r7, r10, r3
	vmov	r10, s12
	eor	r7, r7, r10
	ldr	r10, [lr, #3596]
	eor	fp, r9, fp
	eor	r7, r7, r10
	vmov	r4, s1
	str	r7, [lr, #3596]
	eor	r7, r7, r6
	eor	r9, r4, r6
	eor	r6, r9, fp
	str	r7, [lr, #3852]
	vmov	r7, s7
	eor	fp, r1, fp
	eor	r2, r2, r6
	eor	r7, r7, r6
	ldr	r6, [lr, #3608]
	vmov	r10, s11
	eor	r2, r2, r6
	str	r2, [lr, #3608]
	vmov	r6, s8
	eor	r2, r2, r6
	str	r2, [lr, #3864]
	ldr	r2, [lr, #3616]
	eor	r7, r7, r2
	str	r7, [lr, #3616]
	eor	r7, r7, r4
	str	r7, [lr, #3872]
	vmov	r2, s6
	eor	r7, r2, r1
	eor	r7, r4, r7
	eor	r5, r5, r7
	eor	r0, r0, r7
	ldr	r7, [lr, #3624]
	eor	r1, ip, r1
	eor	r5, r5, r7
	str	r5, [lr, #3624]
	eor	r5, r5, ip
	ldr	r7, [lr, #3632]
	str	r5, [lr, #3880]
	eor	r0, r0, r7
	str	r0, [lr, #3632]
	vmov	r7, s4
	eor	r0, r0, r7
	str	r0, [lr, #3888]
	vmov	r0, s16
	eor	r5, r0, r9
	eor	r5, r5, fp
	eor	r7, r7, r8
	eor	fp, r7, fp
	eor	fp, r3, fp
	eor	r5, r5, r10
	ldr	r10, [lr, #3604]
	eor	r7, r9, r7
	eor	r5, r5, r10
	vmov	r10, s9
	str	r5, [lr, #3604]
	eor	r5, r5, r10
	str	r5, [lr, #3860]
	vmov	r5, s14
	eor	r3, r5, r3
	eor	r4, r4, fp
	eor	r6, r6, fp
	eor	r9, r2, r9
	vmov	r10, s13
	eor	r10, r10, r9
	vmov	r9, s5
	eor	r9, r9, r10
	eor	r3, r3, r7
	vmov	fp, s15
	eor	r3, r3, fp
	ldr	fp, [lr, #3600]
	eor	r10, r5, r10
	eor	r3, r3, fp
	ldr	fp, [lr, #3588]
	str	r3, [lr, #3600]
	eor	r4, r4, fp
	str	r4, [lr, #3588]
	vmov	fp, s10
	eor	r7, fp, r7
	vmov	ip, s2
	eor	r3, r3, r2
	eor	r4, r4, r8
	eor	r1, r1, r7
	eor	ip, ip, r7
	ldr	r7, [lr, #3620]
	str	r3, [lr, #3856]
	eor	r1, r1, r7
	str	r1, [lr, #3620]
	ldr	r7, [lr, #3876]
	str	r4, [lr, #3844]
	eor	r1, r1, r7
	str	r1, [lr, #3876]
	ldr	r1, [lr, #3612]
	eor	ip, ip, r1
	str	ip, [lr, #3612]
	eor	ip, ip, r5
	ldr	r1, [lr, #3636]
	str	ip, [lr, #3868]
	eor	r6, r6, r1
	ldr	r1, [lr, #3592]
	str	r6, [lr, #3636]
	eor	r9, r9, r1
	vmov	r1, s3
	eor	r6, r6, r1
	str	r9, [lr, #3592]
	ldr	r1, [lr, #3640]
	eor	r9, r9, fp
	eor	r10, r10, r1
	str	r10, [lr, #3640]
	eor	r10, r10, r0
	str	r6, [lr, #3892]
	str	r9, [lr, #3848]
	str	r10, [lr, #3896]
	add	lr, lr, #64
	vmov	r3, s0
	cmp	r3, lr
	bne	.L9
	vmov	r8, s18
	add	r9, r8, #4096
	add	r3, r8, #4352
	vmov	s24, r3
	vmov	s25, r8
.L10:
	ldr	r3, [r9, #276]
	ldr	r4, [r9, #280]
	ldr	r5, [r9, #284]
	ldr	r6, [r9, #288]
	ldr	r7, [r9, #292]
	ldr	r8, [r9, #296]
	ldr	r10, [r9, #300]
	ldr	fp, [r9, #304]
	ldr	ip, [r9, #308]
	ldr	lr, [r9, #312]
	ldr	r2, [r9, #316]
	vmov	s3, r3
	vmov	s0, r7
	vmov	s4, r5
	vmov	s14, r6
	vmov	s13, lr
	vmov	s1, r8
	ldr	r1, [r9, #260]
	ldr	r7, [r9, #264]
	ldr	r0, [r9, #268]
	ldr	r8, [r9, #272]
	vmov	s2, r7
	vmov	s6, r2
	vmov	s7, r8
	eor	r7, r10, r5
	eor	r10, ip, r3
	ldr	r3, [r9, #52]
	vmov	s5, r10
	ldr	r5, [r9, #256]
	vmov	s10, r0
	eor	r10, r6, r2
	vmov	s9, r5
	vmov	s12, r4
	eor	r2, r8, r1
	eor	r8, fp, lr
	vmov	s8, r1
	eor	r8, r8, r5
	eor	r8, r8, r4
	vmov	r1, s2
	eor	r5, r0, r1
	vmov	s2, r5
	eor	r0, r7, r2
	eor	r7, r7, r5
	vmov	s11, r7
	vmov	r7, s1
	eor	r2, r4, r2
	eor	r4, r7, r0
	eor	r8, r8, r4
	eor	r8, r8, r3
	eor	r10, r10, r4
	ldr	r3, [r9, #8]
	str	r8, [r9, #52]
	eor	r10, r10, r3
	str	r10, [r9, #8]
	eor	r8, r8, ip
	str	r8, [r9, #308]
	eor	r10, r10, r1
	eor	ip, ip, r6
	str	r10, [r9, #264]
	vmov	r3, s0
	eor	r8, r3, r0
	eor	r1, fp, r1
	eor	r0, lr, r0
	ldr	r6, [r9, #28]
	vmov	r10, s5
	eor	r8, r8, r5
	eor	r8, r8, r10
	vmov	s15, r1
	ldr	r5, [r9, #0]
	eor	r8, r8, r5
	str	r8, [r9, #0]
	vmov	r5, s9
	eor	r8, r8, r5
	str	r8, [r9, #256]
	eor	r8, lr, ip
	eor	lr, r8, r2
	eor	lr, lr, r1
	eor	lr, lr, r6
	vmov	r6, s4
	str	lr, [r9, #28]
	eor	lr, lr, r6
	str	lr, [r9, #284]
	vmov	lr, s10
	eor	r1, r7, lr
	vmov	s5, r1
	ldr	r1, [r9, #48]
	vmov	r7, s12
	eor	lr, r3, r7
	vmov	r7, s6
	eor	r3, fp, r7
	eor	r10, r3, r10
	eor	r0, r0, r10
	eor	r0, r0, r1
	eor	r1, r5, lr
	str	r0, [r9, #48]
	eor	r0, r0, fp
	str	r0, [r9, #304]
	vmov	r0, s11
	eor	fp, fp, r0
	vmov	s16, fp
	vmov	fp, s8
	eor	r5, fp, r5
	eor	r5, r5, r8
	ldr	fp, [r9, #20]
	eor	r5, r5, r0
	eor	r5, r5, fp
	str	r5, [r9, #20]
	eor	r0, lr, r0
	eor	r0, r0, r10
	ldr	r10, [r9, #60]
	eor	r0, r0, r10
	str	r0, [r9, #60]
	eor	r0, r0, r7
	str	r0, [r9, #316]
	vmov	r10, s2
	vmov	r0, s3
	eor	r5, r5, r0
	eor	r0, r0, r1
	eor	r0, r6, r0
	eor	r7, r7, r0
	str	r5, [r9, #276]
	eor	r5, ip, r3
	eor	ip, ip, r1
	eor	r5, r5, r2
	eor	r1, r8, r1
	eor	ip, ip, r4
	vmov	r2, s15
	ldr	r4, [r9, #300]
	eor	ip, ip, r2
	ldr	r2, [r9, #4]
	eor	ip, ip, r2
	ldr	r2, [r9, #44]
	str	ip, [r9, #4]
	eor	r5, r5, r2
	str	r5, [r9, #44]
	vmov	r2, s5
	eor	r5, r5, r4
	eor	r3, r3, r2
	str	r5, [r9, #300]
	eor	lr, lr, r3
	ldr	r4, [r9, #32]
	eor	r1, r1, r3
	eor	r1, r1, r4
	vmov	r4, s14
	vmov	r3, s8
	str	r1, [r9, #32]
	eor	r1, r1, r4
	eor	ip, ip, r3
	str	r1, [r9, #288]
	vmov	r1, s7
	eor	r8, r1, r8
	eor	r6, r6, r8
	eor	r10, r10, r8
	str	ip, [r9, #260]
	eor	r6, r6, r2
	vmov	r5, s13
	eor	r0, r0, r8
	ldr	r2, [r9, #40]
	eor	r10, r10, r7
	eor	r3, r5, r3
	eor	r0, r0, r2
	eor	r4, r4, r3
	vmov	r2, s16
	eor	lr, lr, r4
	eor	r2, r2, r4
	vmov	r4, s1
	str	r0, [r9, #40]
	eor	r0, r0, r4
	eor	r4, r4, r3
	str	r0, [r9, #296]
	ldr	r0, [r9, #36]
	eor	r4, r4, r7
	eor	r2, r2, r0
	vmov	r0, s0
	str	r2, [r9, #36]
	eor	r2, r2, r0
	ldr	r0, [r9, #56]
	str	r2, [r9, #292]
	eor	r6, r6, r0
	ldr	r0, [r9, #12]
	str	r6, [r9, #56]
	eor	r4, r4, r0
	str	r4, [r9, #12]
	ldr	r0, [r9, #24]
	eor	r6, r6, r5
	eor	r10, r10, r0
	vmov	r0, s12
	str	r10, [r9, #24]
	eor	r10, r10, r0
	str	r6, [r9, #312]
	vmov	r0, s10
	str	r10, [r9, #280]
	eor	r4, r4, r0
	ldr	r0, [r9, #16]
	str	r4, [r9, #268]
	eor	lr, lr, r0
	str	lr, [r9, #16]
	eor	lr, lr, r1
	str	lr, [r9, #272]
	add	r9, r9, #64
	vmov	r3, s24
	cmp	r3, r9
	bne	.L10
	vmov	r8, s25
	add	r10, r8, #4608
	add	r3, r8, #4864
	vmov	s25, r3
	vmov	s26, r8
.L11:
	ldr	r4, [r10, #312]
	ldr	fp, [r10, #316]
	ldr	r8, [r10, #304]
	ldr	r3, [r10, #308]
	ldr	r9, [r10, #300]
	ldr	r7, [r10, #272]
	ldr	r6, [r10, #276]
	ldr	r2, [r10, #280]
	vmov	s0, r6
	ldr	lr, [r10, #268]
	ldr	r6, [r10, #284]
	ldr	r5, [r10, #288]
	ldr	r1, [r10, #292]
	ldr	ip, [r10, #296]
	eor	r0, r8, r3
	vmov	s5, r6
	vmov	s1, r3
	ldr	r3, [r10, #256]
	vmov	s2, r0
	ldr	r0, [r10, #260]
	eor	r6, r5, ip
	vmov	s3, r3
	eor	r6, r6, lr
	eor	r6, r6, r0
	eor	r6, r6, r7
	vmov	s4, r9
	ldr	r3, [r10, #264]
	vmov	s6, r7
	eor	r7, r1, r3
	vmov	s7, r7
	eor	r9, r4, r3
	eor	r6, r6, fp
	vmov	s8, lr
	eor	r7, r4, lr
	eor	lr, fp, r7
	vmov	s9, r4
	eor	r4, ip, lr
	vmov	s10, r4
	eor	r4, r8, r0
	eor	r9, r9, r4
	vmov	s11, r9
	eor	r9, fp, r4
	vmov	s13, r8
	eor	r8, ip, r2
	vmov	s12, r0
	eor	r0, r2, r7
	vmov	s14, r2
	vmov	ip, s4
	vmov	r2, s5
	vmov	s15, r9
	eor	r9, ip, r2
	ldr	ip, [r10, #8]
	eor	r6, r6, r9
	eor	r6, r6, ip
	str	r6, [r10, #8]
	eor	r6, r6, r3
	eor	r3, r3, r7
	eor	r7, r7, r4
	str	r6, [r10, #264]
	vmov	ip, s0
	vmov	s18, r3
	eor	r6, r5, r8
	vmov	s16, r8
	eor	r4, r1, r4
	eor	r2, ip, lr
	vmov	r8, s3
	eor	lr, r8, lr
	eor	r4, r4, r2
	eor	r3, ip, r9
	eor	lr, lr, r6
	eor	r4, r4, r6
	ldr	r6, [r10, #16]
	ldr	r8, [r10, #32]
	ldr	ip, [r10, #36]
	eor	r4, r4, r6
	vmov	r6, s7
	eor	r2, r6, r2
	vmov	s17, r2
	vmov	r2, s2
	eor	lr, lr, r2
	eor	lr, lr, r8
	str	lr, [r10, #32]
	eor	lr, lr, r5
	str	r4, [r10, #16]
	vmov	r8, s6
	eor	r4, r4, r8
	str	r4, [r10, #272]
	vmov	r4, s9
	str	lr, [r10, #288]
	eor	lr, r4, r9
	eor	r9, r9, r6
	eor	r7, r7, r9
	eor	r7, r7, ip
	str	r7, [r10, #36]
	eor	r6, r6, r3
	eor	r0, r0, r6
	eor	r7, r7, r1
	eor	r0, r0, r2
	ldr	r2, [r10, #60]
	str	r7, [r10, #292]
	eor	r0, r0, r2
	str	r0, [r10, #60]
	eor	r0, r0, fp
	str	r0, [r10, #316]
	eor	r0, r4, r3
	eor	r1, r1, r0
	eor	r0, r8, r0
	vmov	r2, s15
	eor	r0, r0, r2
	ldr	r7, [r10, #48]
	vmov	fp, s13
	eor	r0, r0, r7
	str	r0, [r10, #48]
	vmov	r7, s1
	eor	r8, r7, r8
	eor	r0, r0, fp
	str	r0, [r10, #304]
	eor	lr, lr, r8
	eor	r5, r5, r8
	vmov	r0, s8
	eor	r8, r0, r8
	eor	r8, r8, r6
	ldr	r6, [r10, #0]
	vmov	ip, s14
	eor	r8, r8, r6
	vmov	r6, s18
	eor	r6, r6, r5
	eor	r6, r6, r3
	str	r8, [r10, #0]
	vmov	r3, s3
	eor	r8, r8, r3
	str	r8, [r10, #256]
	eor	r8, r3, r5
	vmov	r4, s12
	eor	r3, r4, r3
	eor	r8, ip, r8
	eor	r1, r1, r8
	vmov	r4, s17
	ldr	r0, [r10, #24]
	eor	r8, r4, r8
	eor	r8, r8, r0
	str	r8, [r10, #24]
	eor	r8, r8, ip
	vmov	r0, s16
	eor	r6, r6, r3
	eor	r3, r0, r3
	ldr	r7, [r10, #20]
	eor	r0, r5, r0
	eor	r6, r6, r7
	vmov	r7, s5
	eor	fp, fp, r0
	eor	lr, lr, r3
	eor	fp, fp, r9
	ldr	r9, [r10, #40]
	eor	r3, r7, r3
	eor	r1, r1, r9
	str	r6, [r10, #20]
	vmov	r9, s0
	eor	r6, r6, r9
	str	r6, [r10, #276]
	vmov	r6, s4
	eor	r0, r6, r0
	eor	r0, r0, r2
	eor	r5, r7, r5
	str	r1, [r10, #40]
	ldr	r2, [r10, #296]
	eor	r3, r3, r4
	eor	r1, r1, r2
	str	r1, [r10, #296]
	ldr	r1, [r10, #4]
	vmov	r2, s11
	eor	fp, fp, r1
	ldr	r1, [r10, #44]
	str	r8, [r10, #280]
	eor	r0, r0, r1
	str	r0, [r10, #44]
	ldr	r1, [r10, #52]
	eor	r0, r0, r6
	eor	lr, lr, r1
	ldr	r1, [r10, #12]
	str	r0, [r10, #300]
	eor	r3, r3, r1
	str	fp, [r10, #4]
	vmov	r1, s1
	str	lr, [r10, #52]
	eor	lr, lr, r1
	str	r3, [r10, #12]
	vmov	r1, s8
	eor	r3, r3, r1
	str	r3, [r10, #268]
	vmov	r3, s12
	vmov	r1, s10
	eor	fp, fp, r3
	str	lr, [r10, #308]
	eor	r1, r1, r5
	eor	r2, r2, r5
	ldr	r0, [r10, #28]
	str	fp, [r10, #260]
	eor	r2, r2, r0
	str	r2, [r10, #28]
	eor	r2, r2, r7
	ldr	r0, [r10, #56]
	str	r2, [r10, #284]
	eor	r1, r1, r0
	str	r1, [r10, #56]
	vmov	r0, s9
	eor	r1, r1, r0
	str	r1, [r10, #312]
	add	r10, r10, #64
	vmov	r3, s25
	cmp	r3, r10
	bne	.L11
	vmov	r8, s26
	add	r9, r8, #5120
	add	r3, r8, #5376
	vmov	s18, r3
	vmov	s19, r8
.L12:
	ldr	r5, [r9, #260]
	ldr	r6, [r9, #264]
	ldr	r7, [r9, #268]
	ldr	r8, [r9, #272]
	ldr	r10, [r9, #276]
	ldr	fp, [r9, #280]
	ldr	ip, [r9, #284]
	ldr	lr, [r9, #288]
	ldr	r0, [r9, #292]
	ldr	r4, [r9, #296]
	ldr	r1, [r9, #300]
	ldr	r2, [r9, #304]
	vmov	s2, r1
	vmov	s1, r10
	vmov	s0, fp
	ldr	fp, [r9, #308]
	ldr	r10, [r9, #312]
	ldr	r1, [r9, #316]
	eor	r3, fp, r2
	vmov	s3, r2
	eor	r3, r3, r4
	vmov	s4, r4
	ldr	r2, [r9, #256]
	vmov	s5, r7
	eor	r4, lr, r7
	eor	r7, lr, r6
	vmov	s6, r7
	eor	r7, r6, r5
	vmov	s7, r5
	eor	r5, lr, r8
	eor	r5, r5, r1
	vmov	s8, r5
	eor	r5, r8, ip
	eor	r8, r0, r6
	eor	r8, r8, fp
	vmov	s9, r6
	eor	r6, r5, r4
	eor	r4, r10, r4
	vmov	s10, r6
	eor	r3, r3, r6
	ldr	r6, [r9, #56]
	eor	r8, r8, r1
	eor	r3, r3, r6
	str	r3, [r9, #56]
	eor	r3, r3, r10
	str	r3, [r9, #312]
	eor	r3, lr, r7
	vmov	r6, s2
	eor	lr, r6, fp
	eor	r7, lr, r7
	vmov	s11, lr
	vmov	s12, r3
	vmov	lr, s4
	eor	r3, r2, lr
	vmov	lr, s1
	eor	r6, lr, r5
	vmov	s13, r5
	eor	r5, r2, r4
	vmov	s14, r4
	eor	r4, ip, lr
	eor	r8, r8, r4
	vmov	s15, r4
	eor	r8, r8, r5
	ldr	r4, [r9, #24]
	eor	r8, r8, r4
	str	r8, [r9, #24]
	vmov	r4, s0
	eor	r8, r8, r4
	str	r8, [r9, #280]
	eor	r8, r4, r7
	eor	r8, r8, r5
	ldr	r5, [r9, #20]
	eor	r8, r8, r5
	eor	r5, r0, r6
	str	r8, [r9, #20]
	eor	r6, r10, r6
	eor	r8, r8, lr
	str	r8, [r9, #276]
	eor	r5, r5, r7
	ldr	r8, [r9, #0]
	eor	r7, r0, r4
	eor	r5, r5, r8
	str	r5, [r9, #0]
	eor	r5, r5, r2
	str	r5, [r9, #256]
	vmov	r5, s3
	vmov	r2, s7
	eor	r8, r2, r5
	vmov	r2, s6
	eor	lr, fp, r6
	vmov	s0, r6
	eor	r4, r4, r8
	eor	r2, r2, lr
	ldr	r6, [r9, #28]
	eor	r2, r2, r4
	eor	r2, r2, r6
	str	r2, [r9, #28]
	eor	r2, r2, ip
	str	r2, [r9, #284]
	eor	r2, r1, r3
	eor	r10, r10, r2
	eor	ip, ip, r8
	vmov	s6, r8
	vmov	s1, r10
	vmov	r6, s2
	vmov	r8, s13
	eor	r10, r6, r2
	eor	r8, r8, r10
	vmov	r10, s12
	eor	r10, r10, r8
	eor	r8, r8, r4
	ldr	r4, [r9, #8]
	eor	r10, r10, r4
	ldr	r4, [r9, #52]
	str	r10, [r9, #8]
	eor	r8, r8, r4
	str	r8, [r9, #52]
	eor	r8, r8, fp
	str	r8, [r9, #308]
	vmov	r4, s9
	eor	r10, r10, r4
	str	r10, [r9, #264]
	eor	r10, r7, r3
	ldr	fp, [r9, #40]
	eor	r10, r10, lr
	eor	r10, r10, fp
	eor	r8, r1, r7
	vmov	fp, s4
	str	r10, [r9, #40]
	eor	r10, r10, fp
	str	r10, [r9, #296]
	vmov	r10, s14
	eor	fp, fp, r10
	eor	r10, r5, r10
	eor	fp, fp, ip
	eor	r8, r8, fp
	eor	r10, r10, r2
	ldr	r2, [r9, #16]
	eor	fp, r4, fp
	eor	r8, r8, r2
	eor	r4, r6, r4
	ldr	r2, [r9, #36]
	str	r8, [r9, #16]
	eor	fp, fp, r2
	str	fp, [r9, #36]
	eor	fp, fp, r0
	ldr	r0, [r9, #272]
	str	fp, [r9, #292]
	eor	r8, r8, r0
	str	r8, [r9, #272]
	vmov	r0, s6
	vmov	r2, s11
	eor	r8, r0, r2
	eor	r2, r7, r2
	vmov	fp, s0
	eor	r8, r8, fp
	ldr	fp, [r9, #48]
	eor	r0, r0, r2
	eor	r8, r8, fp
	str	r8, [r9, #48]
	eor	r10, r10, r2
	eor	r8, r8, r5
	eor	r4, r4, r5
	vmov	r2, s8
	eor	r2, r2, r0
	eor	r3, r3, r0
	vmov	r0, s10
	eor	r3, r3, r0
	vmov	r0, s5
	str	r8, [r9, #304]
	vmov	r5, s15
	eor	r7, r0, r7
	eor	r5, r5, r7
	vmov	r7, s1
	eor	r4, r4, r5
	eor	r7, r7, r5
	ldr	r5, [r9, #60]
	eor	r4, r4, r5
	str	r4, [r9, #60]
	ldr	r5, [r9, #4]
	eor	r4, r4, r1
	eor	r3, r3, r5
	ldr	r5, [r9, #12]
	str	r3, [r9, #4]
	eor	r7, r7, r5
	str	r7, [r9, #12]
	eor	r7, r7, r0
	ldr	r0, [r9, #44]
	str	r4, [r9, #316]
	eor	r2, r2, r0
	str	r2, [r9, #44]
	ldr	r0, [r9, #32]
	eor	r2, r2, r6
	eor	r10, r10, r0
	str	r7, [r9, #268]
	ldr	r0, [r9, #288]
	str	r10, [r9, #32]
	eor	r10, r10, r0
	vmov	r0, s7
	eor	r3, r3, r0
	str	r10, [r9, #288]
	str	r2, [r9, #300]
	str	r3, [r9, #260]
	add	r9, r9, #64
	vmov	r3, s18
	cmp	r3, r9
	bne	.L12
	vmov	r8, s19
	add	lr, r8, #5632
	add	r3, r8, #5888
	vmov	s24, r3
	vmov	s25, r8
.L13:
	ldr	r0, [lr, #276]
	ldr	r1, [lr, #280]
	ldr	r2, [lr, #284]
	ldr	r3, [lr, #288]
	ldr	r4, [lr, #292]
	ldr	r5, [lr, #296]
	ldr	r6, [lr, #300]
	ldr	r7, [lr, #304]
	ldr	r8, [lr, #308]
	ldr	r9, [lr, #312]
	ldr	r10, [lr, #316]
	ldr	fp, [lr, #264]
	eor	ip, r4, r1
	vmov	s0, r1
	vmov	s2, r3
	ldr	r1, [lr, #260]
	vmov	s1, r0
	vmov	s3, r1
	ldr	r3, [lr, #272]
	ldr	r0, [lr, #268]
	eor	r1, r10, ip
	vmov	s4, r10
	eor	r10, r5, r1
	vmov	s6, r10
	vmov	s5, ip
	eor	r10, r6, r7
	eor	ip, r0, r9
	vmov	s7, r9
	eor	r9, r4, r8
	vmov	s8, r9
	eor	r9, r3, r8
	vmov	s9, r8
	eor	r8, r7, r0
	vmov	s10, r8
	eor	r8, fp, r3
	vmov	s11, r8
	vmov	s12, r9
	vmov	s13, fp
	eor	r9, fp, r4
	vmov	s14, r3
	vmov	fp, s3
	eor	r3, r7, fp
	eor	fp, r5, r2
	vmov	s15, r5
	eor	ip, ip, fp
	eor	ip, ip, r3
	eor	r8, r6, r2
	eor	ip, ip, r9
	ldr	r5, [lr, #36]
	vmov	s18, fp
	eor	ip, ip, r5
	str	ip, [lr, #36]
	eor	ip, ip, r4
	ldr	r4, [lr, #256]
	str	ip, [lr, #292]
	vmov	r5, s2
	eor	ip, r0, r5
	eor	r10, r10, ip
	vmov	s16, r10
	vmov	s17, ip
	eor	ip, fp, r1
	vmov	fp, s14
	eor	r2, fp, r8
	vmov	fp, s1
	vmov	s19, ip
	vmov	r0, s12
	eor	ip, fp, r0
	eor	ip, ip, r8
	eor	ip, ip, r9
	ldr	r9, [lr, #0]
	eor	r10, r6, r4
	eor	ip, ip, r9
	str	ip, [lr, #0]
	eor	ip, ip, r4
	vmov	r9, s7
	str	ip, [lr, #256]
	eor	ip, r9, fp
	eor	fp, r5, r0
	eor	fp, r3, fp
	eor	r3, ip, r3
	vmov	r5, s6
	eor	r2, r2, r3
	ldr	r9, [lr, #48]
	eor	r5, r5, fp
	eor	r2, r2, r9
	str	r2, [lr, #48]
	ldr	r9, [lr, #44]
	eor	r2, r2, r7
	eor	r5, r5, r9
	vmov	r9, s5
	str	r5, [lr, #44]
	eor	r5, r5, r6
	str	r5, [lr, #300]
	str	r2, [lr, #304]
	eor	r2, ip, r10
	vmov	r5, s13
	eor	ip, r5, ip
	vmov	r6, s10
	eor	r6, r6, ip
	eor	r6, r6, r1
	eor	r6, r6, r8
	ldr	r1, [lr, #60]
	eor	r3, r9, r3
	eor	r6, r6, r1
	eor	r4, r4, ip
	ldr	r8, [lr, #12]
	ldr	r5, [lr, #16]
	vmov	r1, s4
	str	r6, [lr, #60]
	eor	r6, r6, r1
	str	r6, [lr, #316]
	vmov	r6, s19
	eor	r6, r6, r4
	eor	r6, r6, r8
	eor	fp, ip, fp
	str	r6, [lr, #12]
	ldr	r8, [lr, #268]
	eor	r6, r6, r8
	str	r6, [lr, #268]
	ldr	r6, [lr, #28]
	eor	fp, fp, r6
	str	fp, [lr, #28]
	ldr	r6, [lr, #284]
	eor	fp, fp, r6
	vmov	r6, s17
	eor	r8, r1, r6
	str	fp, [lr, #284]
	eor	r6, r0, r6
	vmov	fp, s18
	eor	r0, fp, r0
	eor	fp, fp, r8
	eor	r9, r9, r0
	eor	r6, r6, ip
	vmov	ip, s16
	eor	r3, r3, fp
	eor	r3, r3, r5
	eor	ip, ip, r9
	eor	r2, r2, r9
	ldr	r9, [lr, #40]
	str	r3, [lr, #16]
	eor	r2, r2, r9
	ldr	r9, [lr, #4]
	vmov	r5, s14
	eor	ip, ip, r9
	eor	r3, r3, r5
	str	r3, [lr, #272]
	vmov	r3, s8
	eor	r3, r3, r8
	eor	r7, r7, r8
	eor	r3, r3, r4
	eor	r1, r1, r0
	ldr	r8, [lr, #24]
	str	r2, [lr, #40]
	eor	r3, r3, r8
	vmov	r9, s15
	eor	r2, r2, r9
	str	r2, [lr, #296]
	vmov	r2, s7
	str	ip, [lr, #4]
	vmov	r8, s3
	eor	ip, ip, r8
	eor	r9, r2, r9
	vmov	r4, s0
	str	r3, [lr, #24]
	eor	r3, r3, r4
	vmov	r5, s9
	eor	r9, r9, r4
	eor	r9, r9, r5
	eor	r9, r9, r10
	eor	r8, r8, r10
	eor	r9, r9, r7
	eor	r0, r0, r7
	ldr	r10, [lr, #56]
	vmov	r7, s11
	eor	r7, r7, r8
	eor	r8, r4, r8
	eor	r0, r0, r10
	str	r0, [lr, #56]
	eor	r0, r0, r2
	str	r0, [lr, #312]
	str	ip, [lr, #260]
	eor	r7, r7, fp
	ldr	r0, [lr, #8]
	eor	r6, r6, r8
	eor	r7, r7, r0
	ldr	r0, [lr, #20]
	str	r7, [lr, #8]
	eor	r6, r6, r0
	eor	r1, r1, r8
	ldr	r0, [lr, #52]
	str	r6, [lr, #20]
	eor	r1, r1, r0
	str	r1, [lr, #52]
	ldr	r0, [lr, #32]
	eor	r1, r1, r5
	eor	r9, r9, r0
	vmov	r0, s13
	eor	r7, r7, r0
	str	r9, [lr, #32]
	vmov	r0, s2
	eor	r9, r9, r0
	vmov	r0, s1
	eor	r6, r6, r0
	str	r7, [lr, #264]
	str	r9, [lr, #288]
	str	r6, [lr, #276]
	str	r1, [lr, #308]
	str	r3, [lr, #280]
	add	lr, lr, #64
	vmov	r3, s24
	cmp	r3, lr
	bne	.L13
	vmov	r8, s25
	add	lr, r8, #6144
	add	r3, r8, #6400
	vmov	s24, r3
.L14:
	ldr	r2, [lr, #264]
	ldr	r3, [lr, #268]
	ldr	r4, [lr, #272]
	ldr	r5, [lr, #276]
	ldr	r6, [lr, #280]
	ldr	r7, [lr, #284]
	ldr	r8, [lr, #288]
	ldr	r9, [lr, #292]
	ldr	r10, [lr, #296]
	ldr	fp, [lr, #300]
	ldr	ip, [lr, #304]
	vmov	s3, r6
	vmov	s1, r2
	vmov	s10, r7
	ldr	r0, [lr, #256]
	ldr	r1, [lr, #260]
	vmov	s11, r8
	vmov	s0, r0
	vmov	s7, fp
	vmov	s9, r10
	vmov	s2, r4
	vmov	s5, r1
	ldr	r0, [lr, #308]
	ldr	r2, [lr, #312]
	ldr	r4, [lr, #316]
	vmov	s4, r5
	eor	r6, r5, r7
	eor	r5, ip, r1
	eor	r1, ip, fp
	eor	fp, r9, r0
	vmov	s8, fp
	eor	r1, r1, r3
	eor	fp, r10, r2
	eor	r1, r1, r4
	vmov	s6, r1
	eor	r1, r10, r3
	eor	r10, ip, r9
	eor	ip, r9, r7
	eor	r7, r8, r2
	eor	r8, r9, r4
	eor	r1, r7, r1
	eor	r6, r8, r6
	vmov	s12, r8
	vmov	r2, s3
	eor	r8, r0, r2
	eor	r10, r10, r8
	eor	r7, r8, r7
	vmov	s14, r10
	vmov	s13, r7
	ldr	r10, [lr, #16]
	eor	ip, ip, r5
	eor	r7, r5, r6
	eor	r7, r7, r1
	eor	r7, r7, r10
	str	r7, [lr, #16]
	vmov	r10, s2
	eor	ip, ip, fp
	eor	r7, r7, r10
	eor	r6, r2, r6
	str	r7, [lr, #272]
	ldr	r7, [lr, #12]
	eor	fp, fp, r6
	eor	fp, fp, r7
	str	fp, [lr, #12]
	vmov	r7, s1
	eor	fp, fp, r3
	str	fp, [lr, #268]
	eor	r3, r7, r3
	vmov	fp, s7
	eor	r2, fp, r3
	eor	r6, r6, r2
	eor	ip, ip, r2
	ldr	r2, [lr, #36]
	eor	ip, ip, r2
	ldr	r2, [lr, #60]
	str	ip, [lr, #36]
	eor	r6, r6, r2
	str	r6, [lr, #60]
	eor	r6, r6, r4
	str	r6, [lr, #316]
	eor	ip, ip, r9
	vmov	r2, s5
	vmov	r6, s0
	str	ip, [lr, #292]
	vmov	ip, s10
	eor	r9, r2, r6
	eor	r9, r9, r8
	eor	r8, r10, r8
	ldr	r2, [lr, #44]
	eor	r8, r8, r5
	eor	r10, r10, ip
	eor	r1, r10, r1
	vmov	ip, s12
	eor	r8, r8, ip
	eor	r8, r8, r2
	ldr	r2, [lr, #56]
	eor	ip, r10, ip
	eor	r1, r1, r2
	vmov	r2, s4
	str	r8, [lr, #44]
	eor	r8, r8, fp
	str	r8, [lr, #300]
	eor	fp, fp, r10
	str	r1, [lr, #56]
	ldr	r8, [lr, #312]
	eor	r10, r2, r10
	eor	r1, r1, r8
	str	r1, [lr, #312]
	vmov	r1, s9
	eor	r8, r1, fp
	ldr	r1, [lr, #52]
	eor	r9, r9, r8
	eor	r9, r9, r1
	str	r9, [lr, #52]
	eor	fp, r2, fp
	eor	r9, r9, r0
	str	r9, [lr, #308]
	vmov	r1, s14
	ldr	r9, [lr, #8]
	vmov	r0, s11
	eor	r8, r0, r8
	eor	r4, r4, r8
	eor	r4, r4, r9
	eor	r1, r1, r8
	ldr	r8, [lr, #4]
	ldr	r9, [lr, #0]
	eor	r1, r1, r8
	vmov	r8, s8
	str	r4, [lr, #8]
	eor	r8, r8, fp
	str	r1, [lr, #4]
	eor	r8, r8, r9
	eor	r4, r4, r7
	str	r4, [lr, #264]
	eor	r7, r7, r2
	eor	r7, r7, r5
	str	r8, [lr, #0]
	eor	r8, r8, r6
	str	r8, [lr, #256]
	vmov	r4, s13
	eor	r6, r6, r4
	eor	r3, r3, r6
	eor	ip, ip, r3
	eor	r5, r5, fp
	vmov	r8, s6
	eor	r10, r10, r6
	eor	r7, r7, r4
	eor	r8, r8, r6
	ldr	r6, [lr, #40]
	eor	r10, r10, r6
	ldr	r6, [lr, #32]
	str	r10, [lr, #40]
	eor	r8, r8, r6
	str	r8, [lr, #32]
	eor	r8, r8, r0
	str	r8, [lr, #288]
	vmov	r0, s9
	eor	r10, r10, r0
	ldr	r0, [lr, #24]
	str	r10, [lr, #296]
	eor	ip, ip, r0
	str	ip, [lr, #24]
	vmov	r0, s3
	eor	ip, ip, r0
	str	ip, [lr, #280]
	ldr	r0, [lr, #28]
	eor	r7, r7, r0
	str	r7, [lr, #28]
	vmov	r0, s5
	eor	r1, r1, r0
	eor	r0, r0, fp
	eor	r0, r0, r3
	str	r1, [lr, #260]
	vmov	r1, s10
	eor	r7, r7, r1
	ldr	r1, [lr, #20]
	str	r7, [lr, #284]
	eor	r0, r0, r1
	str	r0, [lr, #20]
	eor	r0, r0, r2
	ldr	r1, [lr, #48]
	str	r0, [lr, #276]
	ldr	r0, [lr, #304]
	eor	r5, r5, r1
	str	r5, [lr, #48]
	eor	r5, r5, r0
	str	r5, [lr, #304]
	add	lr, lr, #64
	vmov	r3, s24
	cmp	r3, lr
	bne	.L14
	vmov	r8, s25
	add	r9, r8, #6656
	add	r3, r8, #6912
	vmov	s22, r3
	vmov	s23, r8
.L15:
	ldr	r0, [r9, #296]
	ldr	r1, [r9, #300]
	ldr	r2, [r9, #304]
	ldr	r3, [r9, #308]
	ldr	r4, [r9, #312]
	ldr	r5, [r9, #316]
	ldr	lr, [r9, #272]
	ldr	ip, [r9, #276]
	ldr	r7, [r9, #260]
	ldr	r6, [r9, #264]
	ldr	r8, [r9, #268]
	ldr	fp, [r9, #288]
	vmov	s0, r6
	eor	r10, r1, lr
	vmov	s1, r8
	ldr	r8, [r9, #284]
	ldr	r6, [r9, #280]
	vmov	s2, r4
	eor	r10, r10, r3
	ldr	r4, [r9, #292]
	vmov	s3, r10
	eor	r10, r1, r8
	vmov	s4, r8
	vmov	s6, r6
	eor	r8, fp, r3
	vmov	s5, fp
	eor	fp, r4, r6
	vmov	s8, r10
	vmov	s7, r0
	eor	r6, r0, r5
	eor	r0, lr, r10
	vmov	s9, lr
	eor	r10, r7, r4
	vmov	s10, r4
	eor	r4, r2, r7
	vmov	s11, r7
	vmov	r7, s3
	eor	r7, r7, r4
	eor	r7, r7, fp
	vmov	s3, fp
	eor	lr, ip, r0
	eor	r7, r7, r6
	ldr	fp, [r9, #44]
	vmov	s12, r5
	eor	r7, r7, fp
	str	r7, [r9, #44]
	eor	r7, r7, r1
	str	r7, [r9, #300]
	eor	r1, r1, r2
	eor	r1, r1, r5
	vmov	fp, s2
	eor	r5, fp, lr
	eor	lr, r3, lr
	vmov	s13, r5
	eor	r10, r10, lr
	ldr	r5, [r9, #0]
	ldr	r7, [r9, #256]
	eor	r10, r10, r5
	str	r10, [r9, #0]
	eor	r10, r10, r7
	str	r10, [r9, #256]
	eor	r10, r7, r8
	vmov	s15, r10
	eor	lr, r4, lr
	ldr	r5, [r9, #48]
	ldr	r10, [r9, #8]
	eor	lr, lr, r5
	str	lr, [r9, #48]
	eor	lr, lr, r2
	vmov	r2, s1
	str	lr, [r9, #304]
	eor	r5, r2, fp
	eor	r1, r1, r5
	vmov	lr, s6
	vmov	s14, r1
	eor	r7, r7, lr
	vmov	r1, s5
	eor	lr, r2, r1
	eor	lr, lr, r0
	eor	lr, lr, r6
	eor	lr, lr, r10
	vmov	r2, s4
	eor	r6, r2, r6
	vmov	r10, s0
	str	lr, [r9, #8]
	eor	lr, lr, r10
	str	lr, [r9, #264]
	eor	lr, fp, r10
	eor	r10, r10, r5
	eor	lr, lr, ip
	eor	r5, r5, r6
	eor	lr, lr, r2
	eor	lr, lr, r4
	eor	lr, lr, r8
	ldr	r8, [r9, #28]
	eor	r5, r1, r5
	eor	lr, lr, r8
	str	lr, [r9, #28]
	eor	lr, lr, r2
	str	lr, [r9, #284]
	vmov	r2, s7
	eor	r8, r2, r4
	eor	r0, r0, r8
	vmov	lr, s10
	eor	r4, lr, r4
	eor	r8, r1, r8
	eor	r7, r7, r0
	ldr	lr, [r9, #52]
	eor	r4, r4, r5
	eor	r7, r7, lr
	str	r7, [r9, #52]
	eor	r7, r7, r3
	str	r7, [r9, #308]
	vmov	r3, s9
	ldr	r7, [r9, #16]
	eor	r5, r3, r5
	eor	r4, r4, r7
	str	r4, [r9, #16]
	eor	r4, r4, r3
	str	r4, [r9, #272]
	ldr	r4, [r9, #56]
	vmov	r7, s15
	eor	r5, r5, r4
	vmov	r4, s12
	str	r5, [r9, #56]
	eor	r3, r3, r4
	eor	r5, r5, fp
	str	r5, [r9, #312]
	vmov	r5, s8
	eor	fp, r5, r10
	vmov	lr, s3
	eor	r10, lr, r10
	eor	r3, r3, r7
	eor	lr, lr, r7
	eor	r3, r3, r10
	eor	r10, ip, r10
	ldr	r1, [r9, #24]
	eor	r5, r5, r10
	eor	r3, r3, r1
	vmov	r1, s6
	str	r3, [r9, #24]
	eor	r6, r6, r10
	eor	r3, r3, r1
	eor	r7, r1, r7
	str	r3, [r9, #280]
	vmov	r3, s13
	eor	r8, r8, fp
	vmov	r1, s11
	eor	fp, r1, fp
	eor	fp, fp, r7
	eor	r3, r3, r7
	vmov	r7, s14
	ldr	r10, [r9, #40]
	eor	r0, lr, r0
	eor	r3, r3, r10
	str	r3, [r9, #40]
	eor	r3, r3, r2
	ldr	r2, [r9, #4]
	ldr	r10, [r9, #60]
	eor	r0, r0, r2
	eor	r5, r5, r10
	str	r5, [r9, #60]
	str	r0, [r9, #4]
	ldr	r2, [r9, #36]
	eor	r5, r5, r4
	eor	r8, r8, r2
	eor	r0, r0, r1
	str	r0, [r9, #260]
	eor	r7, r7, lr
	ldr	r2, [r9, #32]
	str	r3, [r9, #296]
	eor	r7, r7, r2
	ldr	r2, [r9, #12]
	str	r5, [r9, #316]
	eor	r6, r6, r2
	str	r8, [r9, #36]
	str	r7, [r9, #32]
	vmov	r0, s1
	str	r6, [r9, #12]
	eor	r6, r6, r0
	ldr	r0, [r9, #20]
	str	r6, [r9, #268]
	eor	fp, fp, r0
	vmov	r0, s5
	eor	r7, r7, r0
	vmov	r0, s10
	eor	r8, r8, r0
	str	fp, [r9, #20]
	eor	fp, fp, ip
	str	fp, [r9, #276]
	str	r8, [r9, #292]
	str	r7, [r9, #288]
	add	r9, r9, #64
	vmov	r3, s22
	cmp	r3, r9
	bne	.L15
	vmov	r8, s23
	add	r9, r8, #7168
	add	r3, r8, #7424
	vmov	s27, r3
	vmov	s28, r8
.L16:
	ldr	r10, [r9, #296]
	ldr	r1, [r9, #300]
	ldr	r4, [r9, #304]
	ldr	r8, [r9, #308]
	ldr	ip, [r9, #312]
	ldr	r5, [r9, #316]
	ldr	r7, [r9, #272]
	ldr	fp, [r9, #276]
	ldr	r6, [r9, #280]
	ldr	r0, [r9, #284]
	vmov	s0, ip
	ldr	ip, [r9, #288]
	ldr	lr, [r9, #292]
	eor	r2, r6, r0
	vmov	s3, r6
	vmov	s1, r2
	ldr	r3, [r9, #260]
	ldr	r6, [r9, #268]
	vmov	s4, fp
	eor	fp, lr, r6
	eor	r2, r8, r0
	vmov	s2, r8
	ldr	r8, [r9, #264]
	vmov	s5, r6
	eor	r6, ip, r2
	vmov	s6, r3
	eor	lr, r4, r3
	eor	r3, r1, r7
	eor	lr, r3, lr
	vmov	s7, r7
	eor	r7, r4, r0
	vmov	s8, r7
	eor	r7, r10, r5
	vmov	s9, r10
	eor	r10, r8, fp
	vmov	s10, r7
	vmov	r7, s4
	eor	r6, r6, r10
	vmov	s12, r8
	vmov	s11, r6
	eor	lr, r5, lr
	eor	fp, r7, fp
	vmov	s13, r5
	vmov	r6, s2
	vmov	r8, s3
	eor	r5, r6, r8
	eor	r6, r4, ip
	vmov	s14, ip
	eor	ip, r3, r2
	vmov	s15, r3
	eor	r2, r8, r2
	eor	r8, r7, r0
	eor	r8, r8, lr
	ldr	r3, [r9, #48]
	eor	ip, ip, fp
	eor	r8, r8, r3
	str	r8, [r9, #48]
	eor	r8, r8, r4
	str	r8, [r9, #304]
	eor	lr, r5, lr
	ldr	r3, [r9, #44]
	vmov	r8, s6
	eor	lr, lr, r3
	str	lr, [r9, #44]
	eor	lr, lr, r1
	str	lr, [r9, #300]
	vmov	r4, s0
	eor	lr, r4, r8
	vmov	r8, s8
	eor	r8, r8, lr
	eor	r8, r8, r10
	ldr	r4, [r9, #36]
	eor	r1, r1, r7
	eor	r8, r8, r4
	eor	r10, r2, r10
	eor	r3, r2, r6
	ldr	r4, [r9, #292]
	str	r8, [r9, #36]
	eor	r8, r8, r4
	ldr	r4, [r9, #60]
	eor	r1, r1, r10
	eor	r1, r1, r4
	str	r8, [r9, #292]
	vmov	r4, s13
	str	r1, [r9, #60]
	eor	r1, r1, r4
	str	r1, [r9, #316]
	ldr	r1, [r9, #0]
	vmov	r4, s10
	eor	ip, ip, r1
	vmov	r1, s12
	eor	r8, r1, lr
	eor	lr, lr, r4
	eor	fp, fp, lr
	eor	lr, r2, lr
	str	ip, [r9, #0]
	vmov	s8, ip
	ldr	ip, [r9, #28]
	eor	r3, r3, r8
	eor	r3, r3, ip
	str	r3, [r9, #28]
	eor	r3, r3, r0
	str	r3, [r9, #284]
	vmov	r3, s1
	eor	r3, r3, fp
	ldr	ip, [r9, #12]
	vmov	s1, lr
	eor	r3, r3, ip
	ldr	ip, [r9, #16]
	eor	fp, r6, fp
	eor	fp, fp, ip
	str	r3, [r9, #12]
	vmov	lr, s5
	eor	r3, r3, lr
	str	r3, [r9, #268]
	str	fp, [r9, #16]
	vmov	ip, s7
	eor	fp, fp, ip
	eor	r2, r7, r2
	str	fp, [r9, #272]
	vmov	fp, s9
	eor	ip, fp, ip
	vmov	r3, s15
	vmov	s7, r2
	eor	r2, fp, r3
	eor	r2, r2, r6
	eor	r2, r2, r10
	eor	r6, lr, r6
	vmov	r10, s2
	eor	lr, r10, lr
	eor	lr, lr, r7
	eor	lr, lr, r8
	eor	r8, r1, r0
	eor	r8, r8, r4
	eor	r0, r0, ip
	eor	r5, r5, r6
	eor	r0, r0, r6
	ldr	r4, [r9, #56]
	vmov	r6, s11
	eor	r0, r0, r4
	vmov	r4, s0
	str	r0, [r9, #56]
	eor	r0, r0, r4
	str	r0, [r9, #312]
	ldr	r0, [r9, #4]
	eor	r2, r2, r0
	vmov	r0, s6
	str	r2, [r9, #4]
	eor	r2, r2, r0
	str	r2, [r9, #260]
	ldr	r0, [r9, #256]
	vmov	r2, s8
	eor	r2, r2, r0
	str	r2, [r9, #256]
	eor	r4, r4, r0
	vmov	r2, s7
	eor	r0, r0, r3
	eor	r2, r2, r4
	vmov	r3, s13
	eor	r3, r3, r4
	vmov	r4, s1
	eor	r2, r2, ip
	eor	r6, r6, r3
	eor	r5, r5, r3
	ldr	r3, [r9, #32]
	eor	r4, r4, r0
	eor	r5, r5, r3
	vmov	r3, s14
	eor	r0, r3, r0
	str	r5, [r9, #32]
	eor	r5, r5, r3
	eor	lr, lr, r0
	eor	r8, r8, r0
	ldr	r0, [r9, #8]
	str	r5, [r9, #288]
	eor	r8, r8, r0
	str	r8, [r9, #8]
	ldr	r0, [r9, #20]
	eor	r8, r8, r1
	eor	lr, lr, r0
	str	lr, [r9, #20]
	ldr	r0, [r9, #52]
	eor	lr, lr, r7
	eor	r4, r4, r0
	str	r4, [r9, #52]
	ldr	r0, [r9, #40]
	eor	r4, r4, r10
	eor	r2, r2, r0
	str	r2, [r9, #40]
	ldr	r0, [r9, #24]
	eor	r2, r2, fp
	eor	r6, r6, r0
	str	r4, [r9, #308]
	str	lr, [r9, #276]
	str	r8, [r9, #264]
	str	r2, [r9, #296]
	vmov	r0, s3
	str	r6, [r9, #24]
	eor	r6, r6, r0
	str	r6, [r9, #280]
	add	r9, r9, #64
	vmov	r3, s27
	cmp	r3, r9
	bne	.L16
	vmov	r8, s28
	add	r6, r8, #7680
	add	r3, r8, #7936
	vmov	s23, r3
.L17:
	ldr	r4, [r6, #260]
	ldr	r5, [r6, #264]
	ldr	r7, [r6, #268]
	ldr	r8, [r6, #272]
	ldr	r9, [r6, #276]
	ldr	r10, [r6, #280]
	ldr	fp, [r6, #284]
	ldr	ip, [r6, #288]
	ldr	lr, [r6, #292]
	ldr	r0, [r6, #296]
	ldr	r3, [r6, #300]
	ldr	r1, [r6, #304]
	vmov	s1, fp
	ldr	fp, [r6, #316]
	vmov	s0, r9
	ldr	r9, [r6, #308]
	ldr	r2, [r6, #312]
	vmov	s2, r3
	eor	r3, r2, r10
	eor	r3, r3, r1
	vmov	s3, r3
	eor	r3, r0, fp
	vmov	s4, fp
	ldr	fp, [r6, #256]
	vmov	s6, ip
	vmov	s5, fp
	eor	fp, ip, r7
	eor	ip, lr, r9
	vmov	s7, r7
	eor	r7, r8, r9
	vmov	s8, ip
	eor	ip, r0, r9
	eor	ip, ip, r10
	vmov	s9, r0
	vmov	s10, ip
	eor	r7, r7, r3
	eor	ip, r4, r1
	eor	r0, r1, fp
	eor	r1, r9, ip
	vmov	s12, r4
	eor	r4, r10, ip
	vmov	s11, r1
	eor	r1, r5, r2
	vmov	s13, r10
	vmov	s14, r9
	eor	r7, r7, r4
	ldr	r10, [r6, #44]
	eor	ip, fp, ip
	eor	r7, r7, r10
	str	r7, [r6, #44]
	vmov	r10, s2
	eor	r7, r7, r10
	str	r7, [r6, #300]
	vmov	r7, s5
	eor	fp, r7, fp
	vmov	r9, s4
	vmov	s15, fp
	eor	fp, r9, r10
	vmov	s16, fp
	vmov	fp, s1
	eor	r9, fp, r1
	vmov	s17, r1
	eor	r1, r2, r7
	eor	r7, r2, ip
	vmov	s18, r9
	eor	ip, r9, ip
	ldr	r9, [r6, #36]
	eor	ip, ip, r9
	str	ip, [r6, #36]
	eor	ip, ip, lr
	str	ip, [r6, #292]
	eor	lr, lr, r3
	eor	r7, r7, lr
	ldr	r9, [r6, #16]
	vmov	ip, s18
	eor	r7, r7, r9
	str	r7, [r6, #16]
	eor	r7, r7, r8
	eor	r8, r8, fp
	eor	r0, r0, r8
	eor	r8, r10, r8
	str	r7, [r6, #272]
	eor	r0, r0, r3
	ldr	r7, [r6, #56]
	eor	r4, r8, r4
	eor	r0, r0, r7
	str	r0, [r6, #56]
	eor	r0, r0, r2
	str	r0, [r6, #312]
	eor	r0, r5, r3
	eor	r3, r3, r1
	vmov	r2, s15
	eor	r0, r0, r8
	ldr	r7, [r6, #8]
	eor	r0, r0, r2
	eor	r0, r0, r7
	vmov	r7, s0
	str	r0, [r6, #8]
	eor	r8, r7, r8
	eor	r0, r0, r5
	str	r0, [r6, #264]
	eor	r3, r3, r4
	ldr	r9, [r6, #52]
	vmov	r0, s14
	eor	r3, r3, r9
	vmov	r9, s10
	str	r3, [r6, #52]
	eor	r9, r9, r8
	eor	r9, r9, r1
	ldr	r1, [r6, #40]
	eor	r3, r3, r0
	eor	r9, r9, r1
	str	r3, [r6, #308]
	vmov	r3, s12
	eor	r0, r0, r3
	eor	r0, r0, r10
	vmov	s0, r8
	str	r9, [r6, #40]
	vmov	r1, s9
	eor	r9, r9, r1
	eor	r1, r1, r5
	str	r9, [r6, #296]
	vmov	r5, s17
	eor	r0, r0, r5
	eor	r0, r0, r2
	vmov	r9, s8
	eor	r2, r9, r2
	eor	r1, r1, r2
	eor	r1, r1, r4
	ldr	r4, [r6, #20]
	ldr	r10, [r6, #4]
	eor	r0, r0, r4
	eor	r1, r1, r10
	str	r0, [r6, #20]
	eor	r0, r0, r7
	str	r0, [r6, #276]
	vmov	r0, s7
	vmov	r4, s4
	eor	r9, r0, r9
	str	r1, [r6, #4]
	eor	r1, r1, r3
	str	r1, [r6, #260]
	vmov	r10, s13
	eor	r7, r10, r7
	eor	ip, ip, r7
	vmov	r7, s16
	eor	r7, r7, ip
	eor	ip, r3, ip
	eor	r2, r4, r2
	vmov	r1, s3
	eor	r1, r1, r2
	ldr	r8, [r6, #32]
	eor	r2, r5, r2
	ldr	r0, [r6, #24]
	eor	r1, r1, r8
	eor	r2, r2, r0
	str	r2, [r6, #24]
	vmov	r0, s6
	str	r1, [r6, #32]
	eor	r1, r1, r0
	eor	r5, r0, r5
	str	r1, [r6, #288]
	vmov	r0, s11
	eor	r2, r2, r10
	eor	r7, r7, r9
	ldr	r1, [r6, #60]
	eor	r5, r5, r0
	eor	r7, r7, r1
	str	r7, [r6, #60]
	eor	r7, r7, r4
	str	r7, [r6, #316]
	str	r2, [r6, #280]
	ldr	r1, [r6, #12]
	eor	ip, ip, lr
	eor	ip, ip, r1
	ldr	r1, [r6, #28]
	str	ip, [r6, #12]
	eor	r5, r5, r1
	vmov	r1, s0
	str	r5, [r6, #28]
	eor	r5, r5, fp
	eor	r4, r4, r1
	eor	r3, r3, r1
	eor	r4, r4, r0
	vmov	r0, s7
	eor	ip, ip, r0
	ldr	r0, [r6, #48]
	eor	r3, r3, r9
	eor	r4, r4, r0
	str	r5, [r6, #284]
	str	ip, [r6, #268]
	ldr	r0, [r6, #304]
	str	r4, [r6, #48]
	eor	r4, r4, r0
	ldr	r0, [r6, #0]
	str	r4, [r6, #304]
	eor	r3, r3, r0
	str	r3, [r6, #0]
	vmov	r0, s5
	eor	r3, r3, r0
	str	r3, [r6, #256]
	adds	r6, r6, #64
	vmov	r3, s23
	cmp	r3, r6
	bne	.L17
	vpop	{s16-s28}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	btfy_gf2t16_s2_asm, .-btfy_gf2t16_s2_asm
	.align	2
	.global	ibtfy_gf2t16_s2_asm
	.syntax unified
	.type	ibtfy_gf2t16_s2_asm, %function
ibtfy_gf2t16_s2_asm:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush	{s16-s29}
	add	r3, r0, #256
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
	ldr	r10, [r7, #280]
	ldr	lr, [r7, #292]
	ldr	r5, [r7, #304]
	eor	lr, lr, r8
	eor	r5, r5, fp
	vmov	s5, r6
	vmov	s7, r9
	vmov	s6, r0
	eor	r10, r4, r10
	ldr	r9, [r7, #4]
	ldr	ip, [r7, #60]
	ldr	r0, [r7, #316]
	vmov	s8, r9
	eor	r0, r0, ip
	ldr	ip, [r7, #272]
	ldr	r9, [r7, #276]
	eor	ip, r2, ip
	eor	r9, r3, r9
	str	r0, [r7, #316]
	ldr	r3, [r7, #268]
	ldr	r6, [r7, #296]
	eors	r3, r3, r1
	vmov	r2, s7
	eors	r6, r6, r2
	str	r5, [r7, #304]
	vmov	s10, r5
	str	r9, [r7, #276]
	ldr	r5, [r7, #264]
	vmov	r4, s6
	eors	r5, r5, r4
	ldr	fp, [r7, #260]
	eor	r0, r0, lr
	str	lr, [r7, #292]
	vmov	s12, lr
	vmov	lr, s8
	eor	fp, fp, lr
	str	fp, [r7, #260]
	eor	fp, fp, ip
	str	r10, [r7, #280]
	str	ip, [r7, #272]
	str	r3, [r7, #268]
	vmov	s11, r3
	str	r6, [r7, #296]
	eor	r9, r5, r9
	ldr	r1, [r7, #288]
	vmov	r4, s5
	eors	r1, r1, r4
	str	r5, [r7, #264]
	ldr	r4, [r7, #0]
	str	r1, [r7, #288]
	vmov	r8, s4
	ldr	r3, [r7, #284]
	eor	fp, fp, r10
	eor	r3, r8, r3
	eor	r2, lr, r3
	eor	r2, r2, fp
	vmov	lr, s3
	vmov	s8, r2
	eor	r2, ip, lr
	vmov	s13, r2
	ldr	r2, [r7, #312]
	eor	r8, fp, r8
	eor	lr, lr, r2
	ldr	r2, [r7, #256]
	vmov	s14, r8
	eors	r2, r2, r4
	eor	r10, r2, r10
	eors	r5, r5, r3
	str	r3, [r7, #284]
	str	lr, [r7, #312]
	eor	r1, r1, lr
	vmov	s3, r3
	eor	r3, r1, fp
	eor	lr, r6, lr
	eors	r6, r6, r3
	vmov	s4, r6
	ldr	r6, [r7, #48]
	str	r2, [r7, #256]
	eor	fp, fp, r6
	vmov	s16, fp
	eor	r10, r10, r9
	eor	r6, r0, lr
	eor	r6, r6, r10
	eors	r5, r5, r6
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
	ldr	r8, [r7, #300]
	vmov	ip, s2
	eor	r8, r8, ip
	vmov	fp, s12
	eor	fp, fp, r8
	eor	fp, fp, r3
	eor	r6, fp, r6
	eor	ip, fp, ip
	str	ip, [r7, #44]
	vmov	s2, r6
	str	r8, [r7, #300]
	eors	r3, r3, r0
	ldr	ip, [r7, #308]
	vmov	r6, s1
	eor	ip, ip, r6
	eor	r1, r1, ip
	eors	r2, r2, r1
	str	ip, [r7, #308]
	vmov	ip, s11
	eor	ip, ip, r1
	eors	r4, r4, r1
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
	eors	r4, r4, r1
	eor	r1, r1, r9
	vmov	r9, s14
	eor	r9, r9, r1
	eors	r3, r3, r1
	str	r9, [r7, #28]
	vmov	r1, s13
	eors	r1, r1, r4
	eors	r0, r0, r2
	str	r1, [r7, #56]
	eors	r4, r4, r0
	vmov	r9, s15
	vmov	r1, s4
	eor	r9, r9, r4
	eors	r1, r1, r4
	ldr	r4, [r7, #36]
	eor	r8, r8, r6
	eor	r0, r0, lr
	eors	r2, r2, r4
	eors	r5, r5, r0
	vmov	r4, s7
	str	r5, [r7, #48]
	eors	r2, r2, r4
	eor	r8, r8, r1
	eors	r2, r2, r3
	str	r2, [r7, #36]
	vmov	r2, s2
	str	r10, [r7, #20]
	str	r9, [r7, #60]
	eors	r3, r3, r2
	vmov	r5, s8
	eors	r5, r5, r3
	str	r5, [r7, #4]
	vmov	r5, s6
	eors	r2, r2, r5
	str	r2, [r7, #8]
	ldr	r2, [r7, #12]
	str	r8, [r7, #52]
	eors	r4, r4, r2
	eors	r4, r4, r0
	ldr	r0, [r7, #24]
	str	r4, [r7, #12]
	eor	lr, lr, r0
	vmov	r0, s5
	eors	r3, r3, r0
	ldr	r0, [r7, #16]
	str	lr, [r7, #24]
	eors	r1, r1, r0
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
	ldr	r0, [lr, #804]
	ldr	r1, [lr, #808]
	ldr	r2, [lr, #812]
	ldr	r3, [lr, #816]
	ldr	r4, [lr, #820]
	ldr	r5, [lr, #824]
	ldr	r6, [lr, #828]
	ldr	r7, [lr, #512]
	ldr	r8, [lr, #516]
	ldr	ip, [lr, #532]
	vmov	s2, r0
	ldr	r10, [lr, #524]
	ldr	fp, [lr, #556]
	vmov	s1, r8
	vmov	s4, ip
	vmov	s3, r7
	ldr	r7, [lr, #560]
	ldr	ip, [lr, #564]
	vmov	s5, r10
	ldr	r10, [lr, #572]
	vmov	s6, r1
	eor	r6, r10, r6
	eor	r4, r4, ip
	ldr	r1, [lr, #784]
	eors	r3, r3, r7
	vmov	s7, r1
	ldr	r1, [lr, #792]
	eor	r2, r2, fp
	vmov	s8, r1
	eor	ip, r5, r6
	ldr	r9, [lr, #540]
	ldr	r8, [lr, #544]
	ldr	r0, [lr, #800]
	ldr	r1, [lr, #796]
	eor	r8, r0, r8
	eor	r9, r1, r9
	eors	r1, r1, r3
	eor	fp, fp, r8
	vmov	s9, fp
	eor	r7, r7, r8
	vmov	s13, r1
	str	r3, [lr, #816]
	str	r9, [lr, #796]
	str	r4, [lr, #820]
	str	r6, [lr, #828]
	str	r2, [lr, #812]
	str	r8, [lr, #800]
	ldr	r5, [lr, #552]
	vmov	r10, s6
	eor	r5, r10, r5
	ldr	r10, [lr, #780]
	vmov	fp, s5
	eor	r10, r10, fp
	eor	r0, r0, r10
	eors	r0, r0, r5
	eors	r0, r0, r2
	eors	r0, r0, r4
	eors	r0, r0, r3
	eor	r3, r9, r3
	vmov	s10, r0
	eor	ip, ip, r3
	vmov	s11, ip
	eor	r8, r10, r8
	str	r5, [lr, #808]
	str	r10, [lr, #780]
	ldr	r0, [lr, #788]
	vmov	ip, s4
	eor	r0, r0, ip
	vmov	ip, s3
	eor	fp, ip, r0
	eor	fp, fp, r4
	vmov	s12, fp
	str	r0, [lr, #788]
	vmov	s18, r0
	ldr	r1, [lr, #528]
	vmov	fp, s7
	eor	r1, fp, r1
	eor	fp, fp, r8
	eor	fp, fp, r3
	vmov	s7, fp
	ldr	fp, [lr, #768]
	str	r1, [lr, #784]
	eor	fp, fp, ip
	eors	r2, r2, r1
	eor	r7, r7, r9
	eors	r7, r7, r2
	vmov	s16, r9
	vmov	s14, r7
	vmov	s15, r1
	eor	r4, r4, r8
	vmov	s17, r8
	ldr	r7, [lr, #772]
	ldr	r1, [lr, #776]
	vmov	r0, s1
	vmov	s19, r10
	eor	r10, r0, r2
	eors	r7, r7, r0
	eor	r10, r10, r3
	ldr	r0, [lr, #520]
	vmov	r9, s2
	ldr	r8, [lr, #548]
	eors	r0, r0, r1
	eor	r8, r9, r8
	str	r8, [lr, #804]
	eor	r10, r10, r4
	str	fp, [lr, #768]
	eor	r6, fp, r6
	vmov	ip, s8
	vmov	s3, fp
	eor	fp, ip, r8
	eor	ip, r8, r5
	eor	r10, r10, ip
	str	r10, [lr, #516]
	eors	r5, r5, r7
	vmov	r10, s19
	eor	r10, r10, r0
	eor	r3, r3, r10
	eor	r9, r9, r5
	vmov	r10, s18
	vmov	s1, r8
	eor	r9, r9, r3
	str	r9, [lr, #548]
	vmov	s2, r3
	vmov	r3, s5
	eor	r9, r2, r0
	eors	r3, r3, r0
	eors	r3, r3, r6
	eor	r3, r3, ip
	str	r7, [lr, #772]
	eor	fp, fp, r4
	eor	r1, r1, r10
	vmov	r8, s17
	eor	r1, r1, r8
	vmov	r8, s13
	str	r0, [lr, #776]
	eor	r8, r8, r0
	eors	r1, r1, r5
	eors	r2, r2, r6
	eors	r1, r1, r2
	str	r1, [lr, #520]
	vmov	r0, s16
	eors	r0, r0, r2
	vmov	r1, s15
	eor	r2, r1, r4
	vmov	ip, s11
	eor	r8, r8, r2
	eor	ip, ip, r2
	ldr	r2, [lr, #568]
	str	ip, [lr, #568]
	ldr	ip, [lr, #824]
	eor	ip, ip, r2
	eor	r10, ip, r10
	eor	r1, r1, ip
	eors	r3, r3, r1
	str	r3, [lr, #524]
	eor	r7, r7, r10
	vmov	r2, s14
	eors	r2, r2, r7
	eor	r8, r8, r7
	str	r2, [lr, #560]
	eor	r6, r6, r10
	str	ip, [lr, #824]
	eor	fp, fp, r6
	ldr	r2, [lr, #536]
	vmov	r3, s8
	eors	r3, r3, r2
	vmov	r2, s1
	eors	r2, r2, r3
	vmov	r7, s3
	str	fp, [lr, #536]
	str	r8, [lr, #540]
	eors	r7, r7, r3
	str	r3, [lr, #792]
	vmov	r3, s10
	eors	r3, r3, r7
	str	r3, [lr, #544]
	vmov	r3, s4
	eor	r3, r3, ip
	eors	r3, r3, r4
	eor	r3, r3, r9
	eors	r3, r3, r7
	str	r3, [lr, #532]
	eors	r5, r5, r2
	vmov	r3, s9
	eors	r3, r3, r5
	eors	r3, r3, r1
	vmov	r1, s12
	eors	r1, r1, r2
	str	r3, [lr, #556]
	eor	r10, r2, r10
	eor	r1, r1, r9
	str	r1, [lr, #512]
	vmov	r1, s6
	eor	r1, r1, r10
	ldr	r2, [lr, #572]
	eors	r1, r1, r0
	eor	r2, r2, r10
	vmov	r3, s2
	eors	r2, r2, r3
	str	r2, [lr, #572]
	vmov	r2, s7
	eors	r2, r2, r5
	eors	r2, r2, r6
	str	r2, [lr, #528]
	ldr	r2, [lr, #564]
	str	r1, [lr, #552]
	eors	r2, r2, r5
	eors	r2, r2, r0
	str	r2, [lr, #564]
	add	lr, lr, #64
	vmov	r3, s0
	cmp	lr, r3
	bne	.L38
	vmov	ip, s23
	mov	r10, ip
.L39:
	ldr	r5, [r10, #1332]
	ldr	r9, [r10, #1300]
	ldr	r8, [r10, #1296]
	ldr	ip, [r10, #1308]
	ldr	lr, [r10, #1312]
	ldr	r2, [r10, #1316]
	ldr	fp, [r10, #1080]
	ldr	r1, [r10, #1084]
	ldr	r4, [r10, #1072]
	vmov	s2, fp
	vmov	s1, r4
	vmov	s4, r1
	vmov	s3, r9
	ldr	r9, [r10, #1040]
	vmov	s6, r5
	ldr	r1, [r10, #1048]
	ldr	r5, [r10, #1056]
	ldr	r4, [r10, #1060]
	ldr	r3, [r10, #1064]
	eors	r2, r2, r4
	vmov	s5, r1
	ldr	r1, [r10, #1052]
	vmov	s7, r3
	eor	r1, r1, ip
	vmov	s8, ip
	eor	r5, r5, lr
	eor	r9, r8, r9
	ldr	r6, [r10, #1288]
	ldr	r7, [r10, #1292]
	ldr	r0, [r10, #1036]
	ldr	fp, [r10, #1032]
	eors	r7, r7, r0
	eor	r6, r6, fp
	eor	r0, r0, r9
	ldr	r3, [r10, #1068]
	ldr	fp, [r10, #1024]
	ldr	r4, [r10, #1280]
	ldr	ip, [r10, #1284]
	eor	r4, r4, fp
	str	r6, [r10, #1288]
	vmov	s9, r6
	ldr	r6, [r10, #1324]
	str	r1, [r10, #1308]
	eors	r6, r6, r3
	str	r7, [r10, #1292]
	str	r2, [r10, #1316]
	str	r5, [r10, #1312]
	str	r6, [r10, #1324]
	vmov	s10, r6
	str	r9, [r10, #1296]
	ldr	r3, [r10, #1076]
	vmov	r6, s6
	eors	r3, r3, r6
	eor	r6, r6, r9
	vmov	s6, r6
	vmov	s11, r8
	vmov	r6, s4
	eor	r8, r6, r1
	vmov	s12, r8
	str	r3, [r10, #1332]
	vmov	r8, s3
	vmov	s13, r0
	eor	r0, r8, r5
	eor	r8, r5, r7
	eors	r7, r7, r3
	eor	r5, r9, r5
	eor	r9, fp, r9
	ldr	fp, [r10, #1028]
	str	r4, [r10, #1280]
	eor	fp, ip, fp
	eor	ip, ip, r5
	vmov	s14, ip
	eor	lr, lr, r7
	str	fp, [r10, #1284]
	vmov	ip, s2
	vmov	s15, r8
	eor	r8, ip, r1
	eor	r8, r8, r5
	eor	r8, r8, r7
	str	r8, [r10, #1080]
	ldr	r8, [r10, #1336]
	eor	ip, ip, r8
	eor	r0, r0, ip
	eors	r0, r0, r4
	eors	r4, r4, r2
	vmov	s2, r4
	str	ip, [r10, #1336]
	ldr	r8, [r10, #1328]
	vmov	r4, s1
	eor	r8, r8, r4
	ldr	r4, [r10, #1340]
	str	r8, [r10, #1328]
	eors	r4, r4, r6
	vmov	r6, s11
	eors	r6, r6, r4
	vmov	s4, r6
	vmov	r6, s13
	vmov	s13, ip
	eors	r6, r6, r4
	vmov	s11, r6
	vmov	r6, s3
	ldr	ip, [r10, #1044]
	str	r4, [r10, #1340]
	eor	r6, r6, ip
	str	r6, [r10, #1300]
	vmov	ip, s5
	vmov	s3, r0
	eor	r0, ip, r7
	vmov	s16, r0
	vmov	r0, s9
	eors	r7, r7, r0
	eors	r2, r2, r7
	eors	r2, r2, r6
	eors	r6, r6, r5
	eors	r4, r4, r6
	ldr	r6, [r10, #1304]
	eor	r0, r8, r0
	eor	r6, r6, ip
	eor	r8, r6, r8
	vmov	ip, s12
	eor	r9, r9, r6
	eor	ip, ip, r8
	eor	ip, ip, r2
	eor	r9, r9, r2
	vmov	r2, s8
	str	ip, [r10, #1084]
	eor	lr, lr, r8
	eor	r2, r2, r8
	vmov	s8, lr
	str	r6, [r10, #1304]
	vmov	ip, s10
	vmov	s5, r8
	eor	r8, r1, ip
	vmov	lr, s3
	eor	ip, fp, ip
	eor	lr, lr, r8
	eor	lr, lr, r7
	eors	r2, r2, r7
	str	lr, [r10, #1044]
	vmov	r7, s13
	eors	r1, r1, r7
	eor	r7, fp, r7
	eors	r5, r5, r7
	eors	r2, r2, r5
	vmov	lr, s6
	eor	r9, r9, ip
	str	r2, [r10, #1052]
	ldr	r2, [r10, #1060]
	eor	r3, r3, r8
	eor	r2, r2, fp
	ldr	fp, [r10, #1068]
	eor	lr, lr, r8
	eor	r2, r2, r8
	vmov	r8, s15
	eor	r2, r2, r8
	eors	r2, r2, r0
	str	r2, [r10, #1060]
	vmov	r2, s1
	eors	r2, r2, r7
	eors	r2, r2, r4
	eor	fp, fp, r6
	eor	fp, fp, r5
	eors	r2, r2, r3
	str	r2, [r10, #1072]
	str	r9, [r10, #1024]
	vmov	r2, s7
	ldr	r5, [r10, #1320]
	str	fp, [r10, #1068]
	eors	r5, r5, r2
	eor	r9, r2, r6
	vmov	r2, s2
	eor	r6, r2, r4
	eors	r1, r1, r6
	eors	r2, r2, r5
	vmov	r6, s8
	eors	r6, r6, r2
	str	r6, [r10, #1056]
	vmov	r6, s16
	eor	r9, r9, r1
	eors	r6, r6, r1
	ldr	r1, [r10, #1032]
	str	r5, [r10, #1320]
	eors	r1, r1, r5
	eors	r1, r1, r4
	eor	r1, r1, ip
	str	r1, [r10, #1032]
	vmov	r1, s14
	eors	r1, r1, r2
	eors	r1, r1, r0
	eors	r1, r1, r3
	str	r1, [r10, #1028]
	str	r6, [r10, #1048]
	str	r9, [r10, #1064]
	vmov	r0, s11
	eors	r7, r7, r2
	eors	r0, r0, r7
	str	r0, [r10, #1036]
	vmov	r0, s5
	eors	r0, r0, r7
	vmov	r1, s4
	eor	lr, lr, r0
	eors	r1, r1, r0
	eor	r1, r1, r8
	str	lr, [r10, #1076]
	str	r1, [r10, #1040]
	add	r10, r10, #64
	vmov	r3, s0
	cmp	r10, r3
	bne	.L39
	vmov	ip, s23
	mov	lr, ip
	vmov	s26, ip
.L40:
	ldr	r1, [lr, #1824]
	ldr	r2, [lr, #1828]
	ldr	r8, [lr, #1852]
	ldr	fp, [lr, #1560]
	ldr	ip, [lr, #1564]
	ldr	r3, [lr, #1568]
	ldr	r7, [lr, #1572]
	ldr	r0, [lr, #1576]
	vmov	s2, ip
	vmov	s1, r0
	ldr	ip, [lr, #1584]
	ldr	r6, [lr, #1588]
	ldr	r0, [lr, #1804]
	ldr	r5, [lr, #1808]
	ldr	r9, [lr, #1552]
	ldr	r10, [lr, #1556]
	vmov	s3, r6
	ldr	r6, [lr, #1592]
	vmov	s6, fp
	vmov	s4, r6
	vmov	s5, ip
	ldr	r6, [lr, #1596]
	eors	r7, r7, r2
	eor	r6, r8, r6
	ldr	ip, [lr, #1812]
	ldr	fp, [lr, #1816]
	eors	r3, r3, r1
	eor	r9, r5, r9
	vmov	s7, r2
	ldr	r2, [lr, #1548]
	eor	ip, ip, r10
	vmov	s9, r8
	eors	r2, r2, r0
	eors	r5, r5, r3
	str	r3, [lr, #1824]
	vmov	s12, r0
	ldr	r4, [lr, #1836]
	ldr	r0, [lr, #1840]
	vmov	s8, r1
	str	r7, [lr, #1828]
	str	r6, [lr, #1852]
	str	ip, [lr, #1812]
	eor	r8, r7, ip
	eor	ip, ip, r6
	eor	r3, r9, r3
	vmov	s10, r6
	eor	r6, r4, r3
	vmov	s11, r6
	vmov	r6, s6
	eor	fp, fp, r6
	vmov	r6, s5
	eors	r0, r0, r6
	eors	r5, r5, r2
	eor	r1, r3, ip
	eors	r5, r5, r0
	vmov	s13, r5
	vmov	s15, ip
	str	r9, [lr, #1808]
	str	r2, [lr, #1804]
	str	fp, [lr, #1816]
	str	r0, [lr, #1840]
	ldr	r5, [lr, #1540]
	ldr	r6, [lr, #1544]
	vmov	s14, r1
	eor	r1, r5, r3
	ldr	r5, [lr, #1580]
	eors	r1, r1, r7
	eors	r4, r4, r5
	str	r4, [lr, #1836]
	ldr	r5, [lr, #1844]
	vmov	ip, s3
	eor	r5, r5, ip
	eors	r1, r1, r5
	str	r5, [lr, #1844]
	eors	r5, r5, r2
	eor	ip, ip, r9
	vmov	s3, ip
	eor	ip, r6, r4
	vmov	s16, ip
	ldr	ip, [lr, #1800]
	eors	r3, r3, r5
	eor	ip, ip, r6
	eor	r8, r5, r8
	ldr	r6, [lr, #1536]
	vmov	s17, r1
	eor	r1, r6, r4
	eor	r1, r1, fp
	eor	r9, r9, ip
	eor	r1, r1, r8
	eor	r1, r1, r9
	str	r1, [lr, #1536]
	ldr	r1, [lr, #1792]
	str	ip, [lr, #1800]
	eors	r1, r1, r6
	eor	r10, r10, ip
	vmov	r6, s8
	eors	r6, r6, r1
	eors	r6, r6, r5
	vmov	s8, r9
	eor	ip, ip, r0
	eors	r6, r6, r0
	vmov	r9, s9
	vmov	s9, r6
	str	r1, [lr, #1792]
	eors	r7, r7, r1
	vmov	r0, s15
	eor	r10, r10, r1
	eors	r0, r0, r7
	vmov	r6, s4
	vmov	r5, s2
	ldr	r1, [lr, #1820]
	vmov	s4, r0
	eors	r1, r1, r5
	eors	r4, r4, r1
	eor	r9, r9, r1
	str	r1, [lr, #1820]
	eor	r9, r9, ip
	eors	r1, r1, r6
	vmov	r5, s10
	eors	r1, r1, r5
	eors	r1, r1, r3
	str	r1, [lr, #1592]
	ldr	r1, [lr, #1848]
	eor	r10, r10, r4
	eors	r1, r1, r6
	eor	r6, r1, r3
	eor	r10, r10, r6
	str	r10, [lr, #1556]
	vmov	r10, s6
	eor	r10, r10, r6
	eor	r10, r10, r0
	str	r10, [lr, #1560]
	str	r1, [lr, #1848]
	eor	r6, r4, r7
	vmov	s6, r7
	eor	r10, r4, ip
	ldr	r7, [lr, #1540]
	ldr	r0, [lr, #1796]
	eors	r0, r0, r7
	str	r0, [lr, #1796]
	eors	r2, r2, r0
	vmov	r7, s7
	eors	r0, r0, r1
	eors	r7, r7, r2
	eor	r7, r7, r10
	eor	r1, r1, fp
	str	r7, [lr, #1572]
	vmov	r7, s5
	eor	r9, r9, r1
	eor	r9, r9, r8
	eors	r7, r7, r0
	eors	r7, r7, r4
	vmov	r4, s14
	eors	r7, r7, r4
	str	r7, [lr, #1584]
	vmov	r7, s2
	eors	r7, r7, r0
	eors	r7, r7, r3
	eor	r7, r7, ip
	str	r9, [lr, #1596]
	str	r7, [lr, #1564]
	vmov	r3, s1
	eor	r7, r3, r4
	eors	r7, r7, r6
	eors	r7, r7, r1
	ldr	r1, [lr, #1832]
	str	r7, [lr, #1576]
	eors	r1, r1, r3
	vmov	r3, s17
	eors	r3, r3, r1
	eor	r3, r3, r10
	str	r3, [lr, #1540]
	vmov	r3, s12
	eors	r3, r3, r1
	eors	r3, r3, r5
	vmov	r5, s16
	eors	r5, r5, r1
	eors	r5, r5, r4
	eors	r5, r5, r2
	str	r1, [lr, #1832]
	eor	fp, r1, fp
	vmov	r1, s9
	eor	r1, r1, fp
	str	r1, [lr, #1568]
	eors	r3, r3, r0
	eor	fp, r0, fp
	vmov	r0, s6
	eors	r3, r3, r0
	vmov	r0, s8
	eors	r3, r3, r0
	vmov	r0, s13
	str	r5, [lr, #1544]
	str	r3, [lr, #1548]
	eor	r0, r0, fp
	vmov	r1, s4
	eors	r0, r0, r1
	str	r0, [lr, #1552]
	vmov	r0, s11
	eor	r0, r0, fp
	str	r0, [lr, #1580]
	vmov	r0, s3
	eor	r0, r0, fp
	eors	r0, r0, r6
	str	r0, [lr, #1588]
	add	lr, lr, #64
	vmov	r3, s0
	cmp	lr, r3
	bne	.L40
	vmov	ip, s26
	mov	r9, ip
.L41:
	ldr	fp, [r9, #2096]
	ldr	r0, [r9, #2100]
	ldr	r1, [r9, #2104]
	ldr	r2, [r9, #2108]
	ldr	r10, [r9, #2092]
	ldr	r5, [r9, #2356]
	ldr	r6, [r9, #2360]
	ldr	r7, [r9, #2364]
	eors	r1, r1, r6
	eors	r2, r2, r7
	ldr	ip, [r9, #2336]
	ldr	lr, [r9, #2340]
	eors	r5, r5, r0
	str	r1, [r9, #2360]
	ldr	r0, [r9, #2080]
	ldr	r3, [r9, #2348]
	ldr	r8, [r9, #2088]
	eor	r0, ip, r0
	vmov	s3, fp
	vmov	s9, r0
	vmov	s6, ip
	vmov	s2, r1
	vmov	s4, r5
	vmov	s7, r7
	ldr	r1, [r9, #2076]
	str	r5, [r9, #2356]
	ldr	r7, [r9, #2048]
	vmov	s5, r1
	eor	r1, r10, r3
	vmov	s1, lr
	ldr	r10, [r9, #2064]
	ldr	ip, [r9, #2068]
	ldr	r5, [r9, #2072]
	ldr	r4, [r9, #2324]
	ldr	fp, [r9, #2328]
	ldr	lr, [r9, #2344]
	str	r1, [r9, #2348]
	eor	r4, r4, ip
	str	r2, [r9, #2364]
	eor	r5, fp, r5
	str	r0, [r9, #2336]
	str	r4, [r9, #2324]
	eor	fp, fp, r0
	vmov	s8, r7
	ldr	r7, [r9, #2052]
	ldr	r1, [r9, #2056]
	vmov	s11, fp
	ldr	fp, [r9, #2320]
	vmov	ip, s11
	vmov	s10, r7
	eor	r10, fp, r10
	eor	r8, lr, r8
	ldr	r0, [r9, #2316]
	eor	lr, lr, r10
	str	r10, [r9, #2320]
	eor	r3, r3, r10
	ldr	r7, [r9, #2312]
	eor	r6, r6, r10
	str	r5, [r9, #2328]
	eors	r1, r1, r7
	str	r8, [r9, #2344]
	eor	r10, r0, r10
	eor	r7, r7, r8
	vmov	s13, r1
	vmov	s16, r7
	eor	r10, r10, r2
	str	r1, [r9, #2312]
	vmov	s12, r10
	vmov	r10, s7
	vmov	s7, r6
	ldr	r6, [r9, #2332]
	eor	r10, r10, r4
	eor	r10, r10, r1
	vmov	r1, s5
	eors	r6, r6, r1
	ldr	r1, [r9, #2060]
	str	r6, [r9, #2332]
	eors	r0, r0, r1
	eor	fp, fp, r0
	eor	lr, lr, r6
	str	r0, [r9, #2316]
	vmov	r1, s4
	eor	fp, fp, r4
	eor	lr, lr, r5
	eor	lr, lr, r4
	eors	r1, r1, r0
	vmov	s14, lr
	eors	r0, r0, r6
	eor	ip, ip, r1
	vmov	s4, ip
	ldr	ip, [r9, #2352]
	vmov	s11, r0
	vmov	r0, s3
	eor	ip, ip, r0
	eors	r0, r0, r6
	vmov	s15, ip
	eor	r7, r5, r1
	eors	r0, r0, r2
	str	ip, [r9, #2352]
	eor	r10, r10, r7
	ldr	lr, [r9, #2308]
	vmov	ip, s10
	vmov	s10, r10
	eor	lr, lr, ip
	ldr	r10, [r9, #2100]
	eor	ip, ip, r8
	vmov	s3, ip
	eor	ip, r5, r3
	eor	r10, r10, r5
	eor	r0, r0, lr
	str	lr, [r9, #2308]
	ldr	r5, [r9, #2092]
	eors	r5, r5, r3
	ldr	r3, [r9, #2304]
	eor	r10, r10, r5
	eors	r1, r1, r5
	eors	r4, r4, r5
	vmov	r5, s8
	eors	r3, r3, r5
	vmov	r5, s16
	vmov	s16, r6
	str	r3, [r9, #2304]
	eors	r2, r2, r3
	eor	r10, r10, r2
	vmov	r6, s6
	vmov	s17, r10
	eor	fp, fp, r2
	vmov	r10, s14
	eors	r6, r6, r3
	vmov	s6, fp
	eors	r5, r5, r2
	vmov	fp, s15
	eor	r6, r6, fp
	eors	r6, r6, r7
	str	r6, [r9, #2080]
	vmov	r6, s2
	eors	r2, r2, r6
	eor	r10, r10, r2
	str	r10, [r9, #2088]
	vmov	s14, r2
	ldr	r10, [r9, #2068]
	vmov	r2, s9
	eor	r10, r10, r2
	eor	r10, r10, r6
	eor	r10, r10, r3
	vmov	r3, s13
	eor	r6, r6, lr
	eor	ip, ip, r6
	eor	r10, r10, r3
	eor	r10, r10, r1
	str	r10, [r9, #2068]
	eor	r8, r8, r6
	vmov	r10, s1
	str	ip, [r9, #2092]
	eor	lr, r10, lr
	eor	lr, lr, fp
	eor	fp, r2, fp
	eors	r2, r2, r4
	eors	r0, r0, r2
	eor	lr, lr, r3
	str	r0, [r9, #2096]
	eors	r5, r5, r2
	vmov	r2, s7
	str	r5, [r9, #2056]
	eor	r3, r3, fp
	vmov	r0, s5
	vmov	r5, s11
	eors	r0, r0, r6
	eor	r2, r2, fp
	eor	lr, lr, r5
	vmov	r6, s3
	eors	r0, r0, r7
	eors	r2, r2, r5
	vmov	r5, s10
	eors	r0, r0, r3
	str	r2, [r9, #2104]
	ldr	r2, [r9, #2084]
	str	lr, [r9, #2084]
	eor	r10, r10, r2
	str	r0, [r9, #2076]
	vmov	r0, s16
	str	r10, [r9, #2340]
	eor	r0, r0, r10
	eors	r5, r5, r0
	vmov	r2, s6
	eor	r2, r2, fp
	eors	r6, r6, r0
	str	r5, [r9, #2108]
	eors	r6, r6, r1
	eors	r6, r6, r3
	str	r6, [r9, #2052]
	vmov	r1, s4
	vmov	r5, s17
	eors	r1, r1, r0
	eors	r5, r5, r0
	eor	r5, r5, r8
	str	r5, [r9, #2100]
	vmov	r0, s14
	eors	r1, r1, r0
	vmov	r0, s8
	eor	r8, r10, r8
	eor	r0, r0, r10
	eors	r0, r0, r7
	str	r1, [r9, #2072]
	eor	r2, r2, r8
	eors	r0, r0, r4
	str	r0, [r9, #2048]
	vmov	r0, s12
	eor	r0, r0, r8
	str	r2, [r9, #2064]
	str	r0, [r9, #2060]
	add	r9, r9, #64
	vmov	r3, s0
	cmp	r9, r3
	bne	.L41
	vmov	ip, s26
	mov	r8, ip
	vmov	s25, ip
.L42:
	ldr	r0, [r8, #2832]
	ldr	r1, [r8, #2560]
	ldr	ip, [r8, #2824]
	ldr	lr, [r8, #2828]
	ldr	r2, [r8, #2572]
	vmov	s1, r1
	eor	lr, lr, r2
	ldr	r1, [r8, #2868]
	ldr	r10, [r8, #2872]
	vmov	s2, r1
	ldr	r1, [r8, #2836]
	vmov	s4, r10
	vmov	s3, r1
	vmov	s5, r0
	ldr	r10, [r8, #2844]
	ldr	r0, [r8, #2848]
	ldr	r9, [r8, #2852]
	ldr	r2, [r8, #2856]
	ldr	r4, [r8, #2596]
	ldr	r5, [r8, #2600]
	ldr	r6, [r8, #2604]
	ldr	r7, [r8, #2608]
	eors	r5, r5, r2
	eor	r9, r9, r4
	ldr	r3, [r8, #2592]
	vmov	s6, ip
	ldr	ip, [r8, #2860]
	vmov	s7, r10
	eor	ip, ip, r6
	vmov	s8, r2
	ldr	r10, [r8, #2864]
	eors	r3, r3, r0
	eor	r10, r10, r7
	ldr	fp, [r8, #2820]
	ldr	r6, [r8, #2564]
	ldr	r4, [r8, #2568]
	eor	r6, fp, r6
	ldr	r1, [r8, #2840]
	ldr	r2, [r8, #2584]
	str	lr, [r8, #2828]
	eors	r2, r2, r1
	vmov	s10, r0
	eor	r0, r10, r2
	vmov	s19, r0
	str	r5, [r8, #2856]
	vmov	s9, r5
	str	r3, [r8, #2848]
	eors	r7, r7, r3
	eor	r3, lr, r3
	str	r10, [r8, #2864]
	ldr	r5, [r8, #2588]
	str	ip, [r8, #2860]
	str	r2, [r8, #2840]
	vmov	s11, r2
	vmov	r2, s7
	eors	r5, r5, r2
	vmov	r2, s6
	eors	r4, r4, r2
	eors	r2, r2, r3
	vmov	s6, r2
	ldr	r2, [r8, #2572]
	str	r6, [r8, #2820]
	eors	r2, r2, r4
	str	r9, [r8, #2852]
	eor	r10, r3, r10
	vmov	s12, r3
	str	r5, [r8, #2844]
	str	r4, [r8, #2824]
	eor	r3, r5, r4
	vmov	s13, r5
	eor	r5, r6, ip
	vmov	s14, r5
	vmov	s20, ip
	vmov	r5, s5
	vmov	s15, r2
	eor	r2, r5, r10
	vmov	s16, r2
	vmov	r2, s4
	vmov	s17, r6
	eor	r6, r2, r10
	vmov	s18, r6
	ldr	r2, [r8, #2576]
	vmov	ip, s2
	eors	r5, r5, r2
	ldr	r0, [r8, #2612]
	ldr	r6, [r8, #2620]
	eor	r0, r0, ip
	eors	r7, r7, r0
	vmov	s21, r7
	eor	r7, r6, r3
	str	r0, [r8, #2868]
	eors	r4, r4, r0
	eor	r0, r0, r9
	eor	lr, lr, r0
	eor	r7, r7, lr
	eor	fp, fp, r5
	vmov	s5, r7
	eors	r1, r1, r0
	eor	fp, fp, r0
	eor	r3, r10, r3
	eor	fp, fp, r3
	vmov	r7, s20
	vmov	s20, fp
	vmov	fp, s10
	str	r5, [r8, #2832]
	vmov	r2, s1
	ldr	r0, [r8, #2816]
	vmov	s10, lr
	eors	r0, r0, r2
	eor	fp, fp, r0
	eor	fp, fp, lr
	vmov	lr, s19
	eor	fp, fp, lr
	str	fp, [r8, #2592]
	eors	r2, r2, r5
	vmov	s1, r2
	str	r0, [r8, #2816]
	eors	r7, r7, r0
	vmov	lr, s17
	ldr	fp, [r8, #2596]
	ldr	r2, [r8, #2616]
	eor	fp, fp, lr
	eor	fp, fp, r3
	ldr	r3, [r8, #2876]
	str	fp, [r8, #2596]
	eors	r3, r3, r6
	vmov	fp, s13
	str	r3, [r8, #2876]
	eors	r0, r0, r3
	eors	r3, r3, r5
	vmov	r6, s15
	eor	fp, fp, r3
	eors	r6, r6, r3
	vmov	s13, r3
	vmov	r3, s18
	eor	r3, r3, fp
	vmov	s15, fp
	ldr	fp, [r8, #2604]
	str	r3, [r8, #2616]
	eor	fp, fp, r5
	vmov	r3, s4
	eors	r2, r2, r3
	vmov	r5, s11
	eor	fp, fp, r5
	str	r2, [r8, #2872]
	eor	lr, r2, lr
	vmov	r3, s7
	eor	r3, r3, lr
	eor	r3, r3, r10
	vmov	r10, s12
	eor	r10, r2, r10
	eor	r1, r1, r10
	eors	r3, r3, r4
	str	r3, [r8, #2588]
	vmov	r3, s9
	eor	lr, r3, lr
	eor	r9, r9, lr
	eors	r1, r1, r0
	eor	fp, fp, lr
	eor	r6, r6, r9
	str	r1, [r8, #2584]
	str	r6, [r8, #2572]
	vmov	r1, s16
	eor	r1, r1, r9
	eors	r1, r1, r0
	str	fp, [r8, #2604]
	eor	ip, ip, r9
	eors	r3, r3, r7
	vmov	r0, s20
	eors	r0, r0, r3
	str	r0, [r8, #2564]
	str	r1, [r8, #2576]
	vmov	r0, s15
	eor	r1, r7, r0
	vmov	r6, s19
	eor	ip, ip, r1
	eor	ip, ip, r6
	vmov	r6, s3
	eors	r7, r7, r6
	eors	r7, r7, r4
	ldr	r4, [r8, #2580]
	eor	r7, r7, r10
	eors	r6, r6, r4
	vmov	r4, s21
	eors	r4, r4, r6
	eors	r5, r5, r6
	eors	r4, r4, r0
	vmov	r0, s14
	eors	r4, r4, r0
	str	r4, [r8, #2608]
	vmov	r4, s6
	str	r7, [r8, #2580]
	str	ip, [r8, #2612]
	str	r6, [r8, #2836]
	eors	r4, r4, r6
	vmov	r6, s13
	eors	r4, r4, r6
	eors	r4, r4, r3
	str	r4, [r8, #2568]
	vmov	r3, s1
	vmov	r4, s10
	eors	r3, r3, r5
	eors	r3, r3, r4
	eors	r3, r3, r0
	str	r3, [r8, #2560]
	eors	r2, r2, r5
	vmov	r3, s8
	vmov	r0, s5
	eors	r0, r0, r2
	eors	r3, r3, r2
	eors	r3, r3, r1
	str	r3, [r8, #2600]
	str	r0, [r8, #2620]
	add	r8, r8, #64
	vmov	r3, s0
	cmp	r8, r3
	bne	.L42
	vmov	ip, s25
	mov	lr, ip
	vmov	s29, ip
.L43:
	ldr	r0, [lr, #3088]
	ldr	r1, [lr, #3092]
	ldr	r2, [lr, #3096]
	ldr	r3, [lr, #3100]
	ldr	r4, [lr, #3104]
	ldr	r5, [lr, #3108]
	ldr	r6, [lr, #3112]
	ldr	r7, [lr, #3116]
	ldr	r8, [lr, #3120]
	ldr	r9, [lr, #3124]
	ldr	r10, [lr, #3128]
	ldr	fp, [lr, #3132]
	vmov	s1, r9
	vmov	s2, r5
	vmov	s3, r8
	ldr	ip, [lr, #3356]
	ldr	r9, [lr, #3360]
	eor	ip, ip, r3
	eor	r9, r4, r9
	ldr	r8, [lr, #3372]
	vmov	s4, r0
	eor	r8, r7, r8
	ldr	r5, [lr, #3368]
	ldr	r0, [lr, #3384]
	eors	r5, r5, r6
	eor	r0, r10, r0
	vmov	s5, r1
	ldr	r1, [lr, #3388]
	ldr	r10, [lr, #3352]
	eor	r1, fp, r1
	eor	r10, r10, r2
	str	r9, [lr, #3360]
	str	r8, [lr, #3372]
	ldr	r4, [lr, #3348]
	vmov	fp, s5
	eor	r4, fp, r4
	str	r0, [lr, #3384]
	str	ip, [lr, #3356]
	ldr	r7, [lr, #3084]
	ldr	r3, [lr, #3344]
	vmov	r6, s4
	eors	r3, r3, r6
	str	r1, [lr, #3388]
	str	r10, [lr, #3352]
	eor	fp, r3, r1
	vmov	s6, r1
	str	r4, [lr, #3348]
	str	r5, [lr, #3368]
	vmov	r2, s3
	ldr	r6, [lr, #3376]
	str	r3, [lr, #3344]
	eors	r6, r6, r2
	ldr	r2, [lr, #3076]
	ldr	r1, [lr, #3080]
	vmov	s7, r2
	str	r6, [lr, #3376]
	vmov	s8, r6
	ldr	r2, [lr, #3364]
	vmov	r6, s2
	eors	r2, r2, r6
	eor	r6, r9, r5
	vmov	s9, r9
	eor	r9, r4, r8
	eor	r6, r6, fp
	eor	r6, r6, r9
	eors	r6, r6, r1
	vmov	s10, r9
	str	r6, [lr, #3080]
	eors	r5, r5, r2
	str	r2, [lr, #3364]
	vmov	r6, s1
	ldr	r9, [lr, #3380]
	vmov	s11, r4
	eor	r9, r6, r9
	eor	r6, r4, r10
	eor	r4, r3, ip
	vmov	s12, r10
	vmov	s13, r4
	ldr	r4, [lr, #3336]
	ldr	r10, [lr, #3340]
	eors	r1, r1, r4
	eor	ip, r1, ip
	vmov	s14, ip
	eor	ip, r0, r5
	eor	ip, ip, fp
	eor	ip, ip, r7
	eor	r7, r7, r10
	eors	r3, r3, r2
	str	r1, [lr, #3336]
	eors	r2, r2, r7
	str	r9, [lr, #3380]
	ldr	r4, [lr, #3072]
	eors	r1, r1, r7
	str	r7, [lr, #3340]
	str	ip, [lr, #3084]
	vmov	fp, s8
	eor	r10, r8, r9
	vmov	s15, r2
	eor	r2, r6, r10
	eors	r2, r2, r3
	eors	r2, r2, r4
	str	r2, [lr, #3072]
	ldr	r2, [lr, #3328]
	vmov	s16, r6
	eors	r2, r2, r4
	eor	ip, r7, fp
	str	r2, [lr, #3328]
	vmov	r4, s9
	vmov	s17, r8
	vmov	r6, s13
	eor	r8, r4, r6
	eor	fp, fp, r8
	eor	fp, fp, r5
	eor	r4, r4, ip
	eor	r7, r7, r8
	ldr	r6, [lr, #3128]
	eor	fp, fp, r10
	eors	r7, r7, r6
	vmov	r6, s12
	str	r7, [lr, #3128]
	vmov	r7, s7
	eor	fp, fp, r7
	str	fp, [lr, #3076]
	ldr	fp, [lr, #3332]
	eor	r10, r6, r10
	eor	r7, r7, fp
	eors	r5, r5, r7
	eor	fp, r2, r10
	eor	fp, fp, r4
	eor	ip, ip, r5
	vmov	s7, r5
	ldr	r5, [lr, #3104]
	str	r7, [lr, #3332]
	eor	fp, fp, r5
	str	fp, [lr, #3104]
	eor	r5, r7, r8
	vmov	fp, s10
	eors	r7, r7, r0
	eor	r4, r9, r4
	eor	r0, r0, r8
	eors	r0, r0, r2
	eors	r4, r4, r7
	eors	r7, r7, r6
	eors	r2, r2, r6
	eors	r7, r7, r3
	ldr	r3, [lr, #3116]
	eors	r1, r1, r0
	eors	r7, r7, r3
	vmov	r3, s6
	eors	r3, r3, r0
	eor	r5, r5, fp
	vmov	r0, s3
	eors	r5, r5, r0
	str	r5, [lr, #3120]
	vmov	r0, s11
	eors	r0, r0, r3
	eor	r1, r1, r10
	str	r7, [lr, #3116]
	eor	r9, r9, r3
	eor	r0, r0, ip
	vmov	r5, s4
	eors	r0, r0, r5
	str	r0, [lr, #3088]
	vmov	r0, s17
	eors	r2, r2, r0
	vmov	r5, s13
	eors	r2, r2, r5
	vmov	r5, s7
	eors	r2, r2, r5
	vmov	r5, s15
	ldr	r6, [lr, #3096]
	eor	r9, r9, r5
	eor	r9, r9, r6
	vmov	r6, s5
	eors	r1, r1, r6
	str	r1, [lr, #3092]
	vmov	r1, s1
	eors	r2, r2, r1
	vmov	r1, s16
	str	r2, [lr, #3124]
	vmov	r2, s14
	eors	r3, r3, r1
	eors	r1, r1, r2
	eors	r0, r0, r2
	str	r9, [lr, #3096]
	eor	r0, r0, ip
	vmov	r2, s2
	eors	r0, r0, r2
	str	r0, [lr, #3108]
	ldr	r0, [lr, #3112]
	eors	r5, r5, r1
	eors	r3, r3, r0
	ldr	r0, [lr, #3100]
	eors	r4, r4, r1
	eors	r4, r4, r0
	ldr	r0, [lr, #3132]
	str	r3, [lr, #3112]
	eors	r5, r5, r0
	str	r4, [lr, #3100]
	str	r5, [lr, #3132]
	add	lr, lr, #64
	vmov	r3, s0
	cmp	lr, r3
	bne	.L43
	vmov	ip, s29
	mov	r7, ip
	vmov	s23, ip
.L44:
	ldr	r6, [r7, #3608]
	ldr	r8, [r7, #3612]
	ldr	r9, [r7, #3616]
	ldr	r10, [r7, #3620]
	ldr	fp, [r7, #3624]
	ldr	ip, [r7, #3628]
	ldr	lr, [r7, #3632]
	ldr	r3, [r7, #3596]
	ldr	r4, [r7, #3600]
	ldr	r5, [r7, #3604]
	vmov	s1, r8
	vmov	s3, r6
	vmov	s6, r4
	vmov	s4, r3
	vmov	s2, r5
	vmov	s5, lr
	ldr	lr, [r7, #3876]
	ldr	r4, [r7, #3880]
	eor	lr, r10, lr
	vmov	s7, r9
	eor	r4, r4, fp
	ldr	r9, [r7, #3884]
	ldr	r3, [r7, #3888]
	ldr	r0, [r7, #3892]
	ldr	r1, [r7, #3896]
	ldr	r2, [r7, #3900]
	ldr	r8, [r7, #3636]
	ldr	r5, [r7, #3640]
	ldr	r6, [r7, #3644]
	eor	r0, r8, r0
	eors	r2, r2, r6
	eors	r1, r1, r5
	ldr	r6, [r7, #3592]
	eor	r9, ip, r9
	vmov	s9, r6
	vmov	s8, r2
	str	r2, [r7, #3900]
	ldr	r2, [r7, #3864]
	str	r0, [r7, #3892]
	str	lr, [r7, #3876]
	ldr	r8, [r7, #3588]
	str	r9, [r7, #3884]
	str	r1, [r7, #3896]
	ldr	r5, [r7, #3856]
	ldr	r10, [r7, #3860]
	str	r4, [r7, #3880]
	vmov	fp, s7
	ldr	r6, [r7, #3872]
	vmov	s19, r0
	eor	r6, fp, r6
	eor	fp, r6, r9
	vmov	s10, fp
	vmov	fp, s6
	eor	r5, fp, r5
	str	r6, [r7, #3872]
	vmov	s11, r6
	vmov	r6, s5
	eors	r3, r3, r6
	ldr	fp, [r7, #3852]
	vmov	r6, s4
	eor	fp, r6, fp
	eor	r6, lr, r3
	vmov	s12, r6
	vmov	r6, s3
	eors	r2, r2, r6
	ldr	r6, [r7, #3844]
	str	r5, [r7, #3856]
	eor	r6, r6, r8
	str	r3, [r7, #3888]
	eor	r8, r5, lr
	eor	lr, r2, lr
	str	r2, [r7, #3864]
	eor	r2, r2, r9
	vmov	s14, lr
	eor	lr, r6, r9
	eor	r9, r4, r9
	eor	lr, lr, r0
	str	fp, [r7, #3852]
	vmov	s13, fp
	ldr	fp, [r7, #3848]
	str	r6, [r7, #3844]
	eors	r3, r3, r6
	vmov	s15, lr
	eor	r4, r4, r8
	eors	r6, r6, r2
	eor	lr, r1, r4
	eor	lr, lr, r6
	eor	lr, lr, ip
	vmov	ip, s2
	eor	r10, ip, r10
	str	lr, [r7, #3628]
	vmov	lr, s9
	eor	fp, lr, fp
	vmov	s18, r2
	str	r10, [r7, #3860]
	ldr	lr, [r7, #3840]
	str	fp, [r7, #3848]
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
	eors	r2, r2, r0
	eors	r6, r6, r5
	eor	r8, r8, r5
	eor	r10, r10, r1
	vmov	s12, r1
	vmov	r1, s1
	eor	r10, r10, r1
	str	r10, [r7, #3612]
	ldr	r10, [r7, #3868]
	eor	r10, r10, r1
	eor	r3, r10, r3
	eor	fp, r3, fp
	eors	r3, r3, r4
	eor	fp, fp, r9
	ldr	r1, [r7, #3620]
	str	r10, [r7, #3868]
	eor	fp, fp, r1
	str	fp, [r7, #3620]
	vmov	r1, s4
	eors	r4, r4, r6
	eors	r4, r4, r1
	ldr	r1, [r7, #3584]
	str	r4, [r7, #3596]
	eor	lr, lr, r1
	eor	ip, ip, r1
	str	lr, [r7, #3840]
	eor	r5, lr, r5
	vmov	r1, s19
	eor	lr, lr, r1
	vmov	r1, s10
	eor	r1, r1, lr
	str	ip, [r7, #3584]
	eor	r8, r8, lr
	vmov	fp, s3
	vmov	r4, s18
	eor	lr, r4, lr
	eor	r8, r8, fp
	str	r8, [r7, #3608]
	eors	r1, r1, r3
	vmov	r8, s7
	eor	r2, r2, lr
	eor	r2, r2, r8
	str	r2, [r7, #3616]
	ldr	r2, [r7, #3588]
	eors	r4, r4, r5
	eors	r1, r1, r2
	str	r1, [r7, #3588]
	vmov	r1, s16
	eor	r2, r1, r0
	eors	r0, r0, r3
	vmov	r8, s8
	eor	r8, r8, r2
	vmov	r2, s6
	eors	r0, r0, r5
	eors	r0, r0, r2
	str	r0, [r7, #3600]
	eor	r3, lr, r3
	ldr	r0, [r7, #3636]
	vmov	r2, s17
	eors	r3, r3, r0
	eor	r0, r10, r8
	eor	r10, r2, r10
	str	r3, [r7, #3636]
	eor	r2, r2, r8
	eor	lr, r10, lr
	vmov	r3, s12
	eor	lr, lr, r3
	vmov	r3, s2
	eor	lr, lr, r3
	eor	r2, r2, r9
	vmov	r3, s9
	eors	r2, r2, r3
	str	r2, [r7, #3592]
	ldr	r2, [r7, #3640]
	str	lr, [r7, #3604]
	eors	r0, r0, r2
	str	r0, [r7, #3640]
	vmov	r0, s11
	eor	r0, r0, r10
	eors	r1, r1, r0
	vmov	r0, s14
	eor	r0, r0, r10
	vmov	r2, s15
	eors	r2, r2, r1
	eors	r4, r4, r1
	vmov	r1, s5
	eors	r2, r2, r1
	ldr	r1, [r7, #3624]
	eors	r0, r0, r6
	eors	r4, r4, r1
	ldr	r1, [r7, #3644]
	str	r2, [r7, #3632]
	eors	r0, r0, r1
	str	r4, [r7, #3624]
	str	r0, [r7, #3644]
	adds	r7, r7, #64
	vmov	r3, s0
	cmp	r7, r3
	bne	.L44
	vmov	ip, s23
	add	r8, ip, #4096
	add	r3, ip, #4352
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
	ldr	r0, [r8, #304]
	ldr	r1, [r8, #308]
	ldr	r2, [r8, #312]
	ldr	r3, [r8, #316]
	eor	lr, r0, lr
	vmov	s7, r5
	vmov	s0, ip
	vmov	s3, r2
	vmov	s6, r3
	vmov	s1, fp
	vmov	s5, r0
	str	lr, [r8, #304]
	ldr	r5, [r8, #8]
	ldr	fp, [r8, #12]
	ldr	r4, [r8, #16]
	vmov	s2, r7
	ldr	r3, [r8, #288]
	ldr	r7, [r8, #292]
	ldr	r2, [r8, #260]
	vmov	s8, fp
	eor	r9, r3, r9
	str	r9, [r8, #288]
	eor	r7, r7, r10
	vmov	s4, r2
	eor	fp, r10, r9
	eor	fp, fp, lr
	ldr	r2, [r8, #264]
	ldr	r0, [r8, #280]
	vmov	s9, fp
	eors	r2, r2, r5
	str	r2, [r8, #264]
	ldr	r10, [r8, #0]
	eor	fp, r4, r7
	str	r7, [r8, #292]
	vmov	s10, fp
	ldr	fp, [r8, #276]
	eors	r6, r6, r0
	str	r6, [r8, #280]
	eor	lr, r6, lr
	ldr	ip, [r8, #52]
	ldr	r4, [r8, #60]
	eor	r1, r1, ip
	eors	r3, r3, r1
	vmov	s11, r3
	vmov	r3, s7
	eor	fp, fp, r3
	str	fp, [r8, #276]
	eor	r6, r6, fp
	vmov	s12, r6
	eor	r0, r0, fp
	eor	fp, r1, fp
	vmov	r6, s6
	eors	r4, r4, r6
	str	r1, [r8, #308]
	eor	r6, r6, lr
	vmov	s14, r6
	str	r4, [r8, #316]
	vmov	s15, r4
	ldr	r6, [r8, #284]
	eor	r1, r1, r9
	eor	r9, r9, r4
	vmov	s13, r9
	vmov	r9, s5
	eor	r9, r9, r4
	eor	r9, r9, fp
	vmov	s5, r9
	ldr	r9, [r8, #56]
	vmov	r4, s2
	eors	r6, r6, r4
	eor	fp, r7, fp
	eors	r4, r4, r2
	vmov	s6, fp
	vmov	fp, s3
	eor	r9, r9, fp
	vmov	s2, r4
	str	r9, [r8, #312]
	vmov	s16, r9
	ldr	r4, [r8, #268]
	vmov	r9, s8
	vmov	s3, r6
	eor	r4, r4, r9
	eor	ip, r9, r6
	eor	fp, fp, r4
	eor	r9, lr, r1
	str	r4, [r8, #268]
	str	r6, [r8, #284]
	vmov	s8, r9
	ldr	r6, [r8, #296]
	vmov	r9, s1
	eor	r6, r6, r9
	eor	fp, fp, r6
	eor	lr, r6, lr
	eors	r5, r5, r6
	vmov	s17, r5
	eor	ip, ip, r6
	vmov	s7, ip
	ldr	ip, [r8, #52]
	eor	r5, r4, lr
	eors	r4, r4, r2
	str	r6, [r8, #296]
	eors	r0, r0, r4
	vmov	s18, r5
	ldr	r6, [r8, #256]
	vmov	r5, s4
	eor	r6, r6, r10
	str	r6, [r8, #256]
	eor	ip, ip, r6
	eor	ip, ip, lr
	eors	r2, r2, r5
	eors	r3, r3, r6
	vmov	s19, ip
	eors	r3, r3, r1
	eors	r7, r7, r6
	ldr	ip, [r8, #16]
	eors	r2, r2, r1
	ldr	r6, [r8, #272]
	eors	r2, r2, r7
	vmov	s1, r3
	ldr	r3, [r8, #300]
	eor	r6, r6, ip
	str	r6, [r8, #272]
	vmov	ip, s8
	eor	ip, r6, ip
	vmov	s8, ip
	eor	r10, r10, r4
	vmov	ip, s3
	eor	r6, ip, r6
	eors	r1, r1, r6
	eor	fp, fp, r1
	str	fp, [r8, #56]
	vmov	fp, s16
	eor	r9, r9, fp
	eor	r9, r9, r7
	eor	r9, r9, r1
	eors	r0, r0, r1
	vmov	r1, s15
	eors	r7, r7, r1
	vmov	r1, s12
	eor	r9, r9, r1
	str	r9, [r8, #40]
	vmov	r9, s0
	eor	r3, r9, r3
	eor	ip, ip, r3
	str	r3, [r8, #300]
	eors	r3, r3, r6
	ldr	r6, [r8, #4]
	eors	r2, r2, r3
	eor	r2, r2, lr
	eors	r5, r5, r6
	str	r2, [r8, #4]
	str	r5, [r8, #260]
	vmov	r2, s14
	eor	ip, r4, ip
	vmov	r6, s6
	vmov	r4, s7
	eor	r2, r2, ip
	eors	r2, r2, r6
	str	r2, [r8, #60]
	eor	r2, fp, r5
	eors	r4, r4, r2
	eors	r4, r4, r7
	eor	fp, fp, r7
	eors	r4, r4, r1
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
	eors	r0, r0, r1
	str	r0, [r8, #32]
	vmov	r0, s2
	eors	r0, r0, r2
	eors	r0, r0, r4
	str	r0, [r8, #28]
	vmov	r0, s10
	eors	r0, r0, r2
	eors	r2, r2, r3
	eors	r0, r0, r1
	vmov	r1, s17
	eors	r3, r3, r5
	eor	r10, r10, r3
	eor	r10, r10, r6
	eors	r1, r1, r3
	str	r10, [r8, #0]
	vmov	r3, s15
	eor	r9, r9, r3
	eor	r9, r9, r4
	str	r9, [r8, #44]
	vmov	r3, s5
	eors	r3, r3, r2
	str	r3, [r8, #48]
	vmov	r3, s19
	eors	r3, r3, r2
	vmov	r2, s13
	str	r3, [r8, #52]
	eors	r1, r1, r2
	eors	r0, r0, r2
	str	r1, [r8, #8]
	str	r0, [r8, #16]
	add	r8, r8, #64
	vmov	r3, s24
	cmp	r8, r3
	bne	.L45
	vmov	ip, s25
	add	r8, ip, #4608
	add	r3, ip, #4864
	vmov	s26, r3
	vmov	s27, ip
.L46:
	ldr	r9, [r8, #56]
	ldr	r10, [r8, #60]
	ldr	r3, [r8, #292]
	ldr	r5, [r8, #300]
	ldr	r6, [r8, #304]
	ldr	r7, [r8, #308]
	ldr	r0, [r8, #312]
	ldr	r1, [r8, #316]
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
	str	r1, [r8, #316]
	ldr	r7, [r8, #264]
	ldr	r3, [r8, #268]
	eors	r4, r4, r6
	ldr	r2, [r8, #288]
	vmov	s5, r3
	ldr	r3, [r8, #276]
	ldr	fp, [r8, #280]
	str	r4, [r8, #304]
	eors	r6, r6, r1
	eor	lr, r5, lr
	vmov	s6, r6
	vmov	s7, r3
	vmov	s3, fp
	ldr	r3, [r8, #8]
	ldr	r6, [r8, #4]
	vmov	s9, r9
	ldr	fp, [r8, #284]
	eors	r7, r7, r3
	str	r9, [r8, #312]
	vmov	r3, s4
	ldr	ip, [r8, #28]
	str	lr, [r8, #300]
	eor	ip, fp, ip
	eor	fp, fp, r7
	eor	lr, ip, lr
	eor	fp, fp, r4
	vmov	s8, fp
	str	r7, [r8, #264]
	eor	r0, r0, ip
	eor	fp, r2, r9
	vmov	r9, s5
	vmov	s5, r5
	str	ip, [r8, #284]
	vmov	s11, r0
	eor	ip, r9, ip
	vmov	r5, s1
	eor	ip, ip, r1
	ldr	r0, [r8, #52]
	eor	ip, ip, r7
	vmov	s10, ip
	eors	r0, r0, r3
	eor	fp, fp, r0
	ldr	ip, [r8, #36]
	vmov	s12, fp
	ldr	r2, [r8, #24]
	eor	ip, r5, ip
	ldr	fp, [r8, #12]
	vmov	r5, s3
	vmov	r3, s2
	eors	r2, r2, r5
	eors	r5, r5, r7
	eor	r9, r9, fp
	ldr	fp, [r8, #296]
	str	r2, [r8, #280]
	str	r9, [r8, #268]
	str	r0, [r8, #308]
	eor	fp, fp, r3
	vmov	s3, r0
	str	fp, [r8, #296]
	str	ip, [r8, #292]
	eor	r7, lr, r7
	eor	r3, r3, lr
	eors	r3, r3, r2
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
	ldr	r10, [r8, #272]
	eor	r9, r9, r5
	eors	r4, r4, r0
	vmov	s16, r4
	vmov	r0, s0
	eor	r10, r10, r0
	eor	r4, r6, ip
	eor	lr, r10, lr
	str	r10, [r8, #272]
	eors	r4, r4, r7
	vmov	r7, s3
	ldr	r3, [r8, #60]
	eor	r10, r10, r7
	eors	r3, r3, r7
	eors	r3, r3, r2
	ldr	r2, [r8, #288]
	ldr	r7, [r8, #32]
	vmov	s0, r10
	eors	r2, r2, r7
	str	r2, [r8, #288]
	eor	r7, r2, r10
	eors	r0, r0, r2
	eors	r5, r5, r7
	vmov	r10, s4
	eors	r4, r4, r5
	str	r4, [r8, #4]
	ldr	r4, [r8, #260]
	eors	r4, r4, r6
	str	r4, [r8, #260]
	vmov	r6, s5
	eors	r6, r6, r4
	eors	r6, r6, r1
	eors	r6, r6, r5
	str	r6, [r8, #44]
	vmov	r6, s6
	vmov	r1, s11
	eors	r1, r1, r7
	eor	r1, r1, fp
	ldr	r5, [r8, #20]
	str	r1, [r8, #56]
	vmov	r1, s7
	eors	r5, r5, r1
	str	r5, [r8, #276]
	eors	r6, r6, r5
	eor	ip, ip, r5
	ldr	r5, [r8, #8]
	eors	r5, r5, r2
	eors	r5, r5, r4
	vmov	r2, s9
	eors	r4, r4, r2
	eor	r5, r5, lr
	eor	r5, r5, fp
	str	r5, [r8, #8]
	eor	lr, r4, lr
	eor	r2, r2, ip
	vmov	fp, s1
	eor	r6, r6, lr
	vmov	r5, s8
	eors	r5, r5, r4
	eors	r5, r5, r7
	str	r6, [r8, #48]
	vmov	r6, s10
	str	r5, [r8, #28]
	eors	r3, r3, r2
	eor	fp, fp, r4
	eors	r1, r1, r4
	eor	r4, r4, ip
	eors	r0, r0, r4
	eor	r10, r10, lr
	eor	r0, r0, r9
	eors	r6, r6, r4
	vmov	r4, s0
	str	r0, [r8, #16]
	vmov	r0, s16
	eors	r3, r3, r0
	eor	fp, fp, r0
	vmov	r0, s15
	eors	r1, r1, r0
	str	r3, [r8, #60]
	ldr	r3, [r8, #0]
	str	fp, [r8, #36]
	eors	r4, r4, r3
	eor	r4, r4, ip
	eors	r4, r4, r0
	str	r4, [r8, #0]
	ldr	r0, [r8, #256]
	vmov	r4, s12
	eors	r0, r0, r3
	str	r0, [r8, #256]
	vmov	r3, s14
	eors	r3, r3, r0
	eors	r4, r4, r0
	eors	r0, r0, r7
	eor	r4, r4, r9
	eors	r1, r1, r0
	eor	r10, r10, r3
	str	r1, [r8, #20]
	eors	r2, r2, r0
	eors	r6, r6, r3
	str	r4, [r8, #32]
	vmov	r0, s13
	eors	r0, r0, r2
	str	r0, [r8, #24]
	str	r10, [r8, #52]
	vmov	r0, s2
	str	r6, [r8, #12]
	eors	r0, r0, r2
	str	r0, [r8, #40]
	add	r8, r8, #64
	vmov	r3, s26
	cmp	r8, r3
	bne	.L46
	vmov	ip, s27
	add	r8, ip, #5120
	add	r3, ip, #5376
	vmov	s23, r3
	vmov	s24, ip
.L47:
	ldr	r9, [r8, #300]
	ldr	r0, [r8, #16]
	ldr	r1, [r8, #20]
	ldr	r2, [r8, #24]
	ldr	r3, [r8, #28]
	ldr	r4, [r8, #32]
	ldr	r5, [r8, #36]
	ldr	r7, [r8, #44]
	ldr	fp, [r8, #56]
	ldr	r6, [r8, #312]
	vmov	s0, r0
	eor	r6, r6, fp
	eor	r7, r9, r7
	ldr	r10, [r8, #52]
	vmov	s1, r5
	str	r6, [r8, #312]
	vmov	s2, r10
	ldr	ip, [r8, #280]
	ldr	lr, [r8, #284]
	ldr	r0, [r8, #288]
	vmov	s6, r9
	eor	ip, ip, r2
	vmov	s11, ip
	eor	r3, lr, r3
	ldr	r5, [r8, #296]
	str	r3, [r8, #284]
	str	r7, [r8, #300]
	eors	r4, r4, r0
	vmov	s3, r5
	ldr	r5, [r8, #60]
	eor	lr, lr, r6
	ldr	fp, [r8, #0]
	str	r4, [r8, #288]
	ldr	r10, [r8, #304]
	vmov	s4, r5
	ldr	r9, [r8, #260]
	vmov	s9, fp
	ldr	r5, [r8, #276]
	str	ip, [r8, #280]
	vmov	s7, r9
	eors	r5, r5, r1
	ldr	r9, [r8, #264]
	vmov	s5, r4
	eor	lr, lr, r5
	ldr	r4, [r8, #12]
	vmov	s8, r9
	ldr	r9, [r8, #268]
	vmov	s12, lr
	eor	fp, r10, r6
	str	r5, [r8, #276]
	vmov	lr, s3
	vmov	s10, r6
	eor	r6, r9, ip
	eors	r1, r1, r7
	eors	r6, r6, r5
	eor	r9, r9, r4
	eors	r5, r5, r3
	vmov	ip, s4
	vmov	s15, r5
	str	r9, [r8, #268]
	eor	fp, fp, r5
	vmov	s13, fp
	ldr	fp, [r8, #40]
	vmov	r5, s2
	eor	fp, lr, fp
	eor	r3, r3, fp
	eors	r6, r6, r3
	vmov	s14, r6
	ldr	r6, [r8, #316]
	vmov	s16, r3
	eor	r6, r6, ip
	str	r6, [r8, #316]
	ldr	ip, [r8, #308]
	str	fp, [r8, #296]
	eor	r4, r7, r6
	eor	ip, ip, r5
	str	ip, [r8, #308]
	eor	r0, r0, ip
	eor	r0, r0, fp
	vmov	fp, s5
	eor	r5, fp, r3
	vmov	s17, r5
	eor	r2, r2, fp
	vmov	r5, s1
	vmov	s3, r0
	ldr	r3, [r8, #292]
	ldr	r0, [r8, #4]
	eors	r3, r3, r5
	eor	lr, lr, r3
	vmov	r5, s7
	vmov	s7, r3
	eors	r0, r0, r5
	eor	fp, r0, fp
	vmov	s5, fp
	eors	r6, r6, r3
	eors	r5, r5, r3
	str	r3, [r8, #292]
	ldr	r3, [r8, #48]
	str	r0, [r8, #260]
	eor	r10, r10, r3
	str	r10, [r8, #304]
	vmov	s18, r10
	vmov	r10, s0
	vmov	s0, r2
	vmov	r2, s6
	ldr	r3, [r8, #272]
	eor	r2, r2, fp
	eors	r2, r2, r6
	vmov	s19, r2
	eor	fp, ip, r9
	ldr	r2, [r8, #256]
	eor	r1, r1, fp
	eor	r3, r3, r10
	eor	ip, ip, r3
	vmov	s6, fp
	eor	lr, lr, ip
	vmov	fp, s15
	str	r3, [r8, #272]
	eor	r10, r10, r6
	eor	lr, lr, fp
	eor	fp, r7, ip
	vmov	s20, ip
	vmov	ip, s9
	eor	r2, r2, ip
	eors	r3, r3, r2
	eors	r5, r5, r2
	eors	r4, r4, r3
	vmov	ip, s11
	vmov	r3, s10
	str	r2, [r8, #256]
	eors	r2, r2, r3
	eors	r6, r6, r2
	vmov	r3, s3
	eor	r2, ip, r2
	eors	r1, r1, r2
	vmov	s3, r4
	eor	lr, lr, r2
	vmov	r4, s18
	vmov	r2, s14
	str	lr, [r8, #40]
	eors	r3, r3, r6
	eors	r2, r2, r6
	vmov	lr, s3
	eor	ip, ip, r4
	str	r2, [r8, #12]
	eor	r4, r4, r9
	eor	r9, r9, ip
	eor	r5, r5, r9
	eor	r5, r5, fp
	vmov	r2, s17
	eors	r5, r5, r2
	eor	r7, r7, r9
	str	r5, [r8, #4]
	eor	r10, r10, r9
	eors	r3, r3, r7
	vmov	r9, s19
	vmov	r5, s13
	str	r3, [r8, #32]
	vmov	r3, s20
	eor	fp, r0, fp
	eor	r5, r5, fp
	str	r5, [r8, #48]
	vmov	r5, s2
	eors	r5, r5, r0
	vmov	r0, s16
	eor	r5, r5, ip
	eor	ip, ip, r3
	eors	r5, r5, r0
	eor	r5, r5, lr
	eor	r9, r9, ip
	str	r9, [r8, #44]
	vmov	r9, s5
	str	r5, [r8, #52]
	ldr	r5, [r8, #56]
	eor	r0, r0, r9
	eors	r5, r5, r3
	eors	r5, r5, r2
	vmov	r2, s10
	vmov	r3, s8
	eors	r2, r2, r0
	eors	r5, r5, r4
	eors	r0, r0, r3
	str	r5, [r8, #56]
	eor	r10, r10, r2
	str	r10, [r8, #16]
	eor	r0, r0, lr
	ldr	r5, [r8, #8]
	str	r0, [r8, #8]
	vmov	r0, s15
	eors	r3, r3, r5
	vmov	r10, s7
	eor	r9, r3, r9
	eor	r1, r1, r9
	str	r1, [r8, #20]
	eors	r0, r0, r3
	str	r3, [r8, #264]
	eor	r10, r10, r0
	vmov	r5, s0
	eors	r5, r5, r0
	vmov	r0, s6
	eors	r5, r5, r6
	eors	r5, r5, r0
	vmov	r0, s12
	str	r5, [r8, #24]
	eor	r0, r0, r9
	eor	r0, r0, ip
	str	r0, [r8, #28]
	vmov	r0, s1
	eors	r0, r0, r3
	eors	r0, r0, r2
	eors	r0, r0, r4
	str	r0, [r8, #36]
	vmov	r0, s9
	eor	r0, r0, r10
	eor	r0, r0, fp
	str	r0, [r8, #0]
	vmov	r0, s4
	eor	r0, r0, r10
	eors	r0, r0, r7
	str	r0, [r8, #60]
	add	r8, r8, #64
	vmov	r3, s23
	cmp	r3, r8
	bne	.L47
	vmov	ip, s24
	add	r8, ip, #5632
	add	r3, ip, #5888
	vmov	s26, r3
	vmov	s27, ip
.L48:
	ldr	r4, [r8, #276]
	ldr	r5, [r8, #28]
	ldr	r6, [r8, #32]
	ldr	r7, [r8, #36]
	ldr	r9, [r8, #40]
	ldr	r0, [r8, #44]
	ldr	r3, [r8, #56]
	ldr	r10, [r8, #260]
	ldr	fp, [r8, #264]
	vmov	s2, r5
	ldr	ip, [r8, #296]
	ldr	r5, [r8, #300]
	vmov	s1, r4
	vmov	s0, fp
	ldr	fp, [r8, #304]
	ldr	r1, [r8, #308]
	vmov	s4, fp
	eor	r9, r9, ip
	ldr	r4, [r8, #288]
	ldr	r2, [r8, #292]
	eors	r6, r6, r4
	vmov	s7, r4
	str	r6, [r8, #288]
	vmov	s3, r1
	ldr	r4, [r8, #24]
	eors	r7, r7, r2
	ldr	r1, [r8, #312]
	ldr	fp, [r8, #316]
	str	r9, [r8, #296]
	eors	r5, r5, r0
	eors	r1, r1, r3
	vmov	s8, r4
	str	r7, [r8, #292]
	vmov	s6, r6
	vmov	s5, fp
	eors	r2, r2, r1
	eor	r0, r0, r9
	ldr	r4, [r8, #0]
	ldr	r6, [r8, #16]
	str	r5, [r8, #300]
	ldr	fp, [r8, #12]
	ldr	lr, [r8, #272]
	vmov	s14, r0
	vmov	s9, fp
	vmov	s10, r4
	eor	lr, lr, r6
	ldr	r0, [r8, #268]
	vmov	s13, r1
	str	r1, [r8, #312]
	ldr	r4, [r8, #284]
	ldr	fp, [r8, #4]
	str	lr, [r8, #272]
	vmov	s11, r2
	eor	r3, r3, lr
	vmov	r1, s2
	eors	r4, r4, r1
	vmov	r1, s10
	vmov	r6, s4
	str	r4, [r8, #284]
	eor	r10, r10, fp
	ldr	fp, [r8, #48]
	str	r10, [r8, #260]
	eor	fp, r6, fp
	str	fp, [r8, #304]
	eor	r2, lr, fp
	vmov	s12, r2
	ldr	r2, [r8, #256]
	eor	lr, lr, r5
	eors	r2, r2, r1
	vmov	s4, lr
	vmov	r1, s9
	eors	r0, r0, r1
	str	r2, [r8, #256]
	vmov	s17, r2
	vmov	r1, s7
	str	r0, [r8, #268]
	eor	fp, r0, fp
	vmov	s15, fp
	eor	r3, r3, fp
	eor	r5, r5, fp
	ldr	fp, [r8, #52]
	vmov	s16, r5
	vmov	r5, s3
	eor	fp, fp, r5
	str	fp, [r8, #308]
	eor	ip, ip, fp
	vmov	s21, r10
	ldr	r5, [r8, #20]
	eor	r1, r1, fp
	eor	r1, r1, r9
	vmov	s7, r1
	eor	r9, r4, r9
	vmov	r1, s1
	eors	r5, r5, r1
	eor	r1, r2, lr
	eor	ip, ip, r1
	vmov	s18, ip
	str	r5, [r8, #276]
	vmov	r2, s8
	eor	r1, r10, r1
	eor	ip, r2, r0
	eor	ip, ip, r7
	eors	r0, r0, r1
	vmov	s20, r0
	vmov	s19, r1
	eor	r1, r4, lr
	eors	r6, r6, r1
	vmov	lr, s6
	eor	r0, fp, lr
	vmov	lr, s10
	eor	lr, lr, fp
	eor	lr, lr, r5
	vmov	fp, s13
	eor	lr, lr, r7
	eors	r3, r3, r0
	eor	r5, fp, r5
	vmov	s10, r3
	eor	r3, r10, r5
	eor	ip, ip, r5
	ldr	r10, [r8, #8]
	eors	r6, r6, r3
	str	r6, [r8, #48]
	vmov	r6, s0
	eor	r10, r6, r10
	eor	lr, lr, r10
	eor	lr, lr, r1
	ldr	r1, [r8, #280]
	vmov	r6, s11
	eors	r1, r1, r2
	str	r1, [r8, #280]
	eor	r6, r6, r10
	vmov	r2, s3
	eor	fp, fp, r1
	str	r10, [r8, #264]
	str	lr, [r8, #0]
	vmov	lr, s2
	eors	r2, r2, r1
	eors	r7, r7, r1
	eors	r5, r5, r7
	eors	r7, r7, r0
	eor	r0, r10, r0
	vmov	r1, s18
	eor	ip, ip, r0
	eors	r4, r4, r5
	eors	r1, r1, r4
	str	r1, [r8, #40]
	vmov	r1, s1
	eor	r6, r6, r9
	vmov	s1, r6
	eor	lr, lr, r0
	eors	r1, r1, r0
	ldr	r6, [r8, #60]
	vmov	r0, s12
	eor	lr, lr, r0
	eor	lr, lr, r3
	str	lr, [r8, #28]
	vmov	r3, s20
	eors	r1, r1, r3
	eor	r1, r1, fp
	vmov	r3, s7
	str	r1, [r8, #20]
	vmov	r1, s5
	eor	lr, r1, r10
	eors	r6, r6, r1
	eor	lr, lr, r4
	str	r6, [r8, #316]
	vmov	r1, s14
	vmov	r4, s9
	eors	r1, r1, r6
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
	eors	r4, r4, r6
	eor	r3, r3, r10
	str	ip, [r8, #24]
	eor	r3, r3, fp
	eors	r4, r4, r5
	str	r3, [r8, #32]
	ldr	r3, [r8, #4]
	str	r4, [r8, #12]
	eor	r3, r3, r9
	eors	r2, r2, r6
	vmov	r9, s4
	eor	r3, r3, r9
	vmov	r9, s10
	eor	r9, r9, r6
	str	r9, [r8, #56]
	vmov	r9, s21
	eor	r1, r1, r9
	eors	r1, r1, r7
	eors	r1, r1, r0
	vmov	r0, s15
	eor	r9, r9, r0
	eors	r3, r3, r0
	vmov	r0, s6
	str	r1, [r8, #44]
	eors	r0, r0, r6
	eors	r3, r3, r7
	vmov	r1, s19
	eors	r2, r2, r1
	str	r3, [r8, #4]
	vmov	r1, s0
	str	r2, [r8, #52]
	eors	r1, r1, r0
	vmov	r2, s20
	eors	r1, r1, r2
	str	r1, [r8, #8]
	vmov	r1, s1
	eor	r1, r1, r9
	str	r1, [r8, #36]
	ldr	r1, [r8, #16]
	eors	r1, r1, r5
	eors	r1, r1, r0
	eor	r1, r1, r9
	str	r1, [r8, #16]
	add	r8, r8, #64
	vmov	r3, s26
	cmp	r3, r8
	bne	.L48
	vmov	ip, s27
	add	r8, ip, #6144
	add	r3, ip, #6400
	vmov	s25, r3
	vmov	s26, ip
.L49:
	ldr	r9, [r8, #40]
	ldr	r0, [r8, #44]
	ldr	r1, [r8, #48]
	ldr	r2, [r8, #52]
	ldr	r5, [r8, #308]
	ldr	ip, [r8, #0]
	ldr	lr, [r8, #4]
	ldr	r3, [r8, #8]
	ldr	r10, [r8, #12]
	ldr	r6, [r8, #16]
	ldr	r7, [r8, #20]
	vmov	s0, lr
	vmov	s5, ip
	ldr	lr, [r8, #276]
	ldr	fp, [r8, #280]
	ldr	ip, [r8, #304]
	vmov	s2, r6
	eors	r2, r2, r5
	eor	r7, lr, r7
	vmov	s17, r7
	str	r2, [r8, #308]
	eor	r4, ip, r7
	eor	r1, r1, ip
	vmov	s9, r4
	ldr	r6, [r8, #264]
	str	r7, [r8, #276]
	vmov	s1, r5
	eors	r6, r6, r3
	vmov	s14, r1
	vmov	s8, r6
	str	r1, [r8, #304]
	ldr	r5, [r8, #268]
	str	r6, [r8, #264]
	eor	r5, r5, r10
	str	r5, [r8, #268]
	vmov	s6, r5
	ldr	r5, [r8, #28]
	ldr	r10, [r8, #288]
	ldr	r6, [r8, #316]
	vmov	s7, r5
	ldr	r5, [r8, #24]
	vmov	s3, r10
	eor	r5, fp, r5
	eor	r4, r5, r2
	eor	ip, r9, r4
	eor	lr, lr, r4
	vmov	s12, ip
	vmov	s10, lr
	vmov	s13, r5
	str	r5, [r8, #280]
	ldr	r10, [r8, #292]
	ldr	lr, [r8, #60]
	vmov	ip, s5
	eors	r4, r4, r1
	ldr	r9, [r8, #36]
	eor	lr, r6, lr
	str	lr, [r8, #316]
	vmov	r1, s2
	vmov	s18, lr
	vmov	s4, r10
	ldr	r10, [r8, #300]
	eor	fp, fp, r2
	eor	r10, r10, r0
	eor	r6, r6, r10
	eor	r3, r3, r10
	eors	r6, r6, r5
	str	r10, [r8, #300]
	eor	r3, r3, lr
	eor	r5, ip, r10
	vmov	s11, r3
	vmov	r3, s6
	eor	ip, r10, r4
	eors	r5, r5, r2
	ldr	r2, [r8, #272]
	eors	r6, r6, r3
	eors	r2, r2, r1
	vmov	r3, s8
	eors	r6, r6, r3
	eors	r0, r0, r2
	vmov	r1, s4
	str	r2, [r8, #272]
	eor	r9, r1, r9
	vmov	s16, ip
	eor	fp, fp, r9
	eor	ip, r7, r9
	vmov	r7, s0
	vmov	s15, fp
	eor	r0, r0, r9
	eor	r0, r0, lr
	str	r9, [r8, #292]
	eor	r9, r7, r9
	ldr	lr, [r8, #260]
	ldr	fp, [r8, #284]
	eor	lr, lr, r7
	vmov	r7, s5
	eor	r4, lr, r4
	eors	r0, r0, r4
	str	lr, [r8, #260]
	str	r0, [r8, #44]
	eor	r10, r10, lr
	vmov	r0, s7
	eor	fp, fp, r0
	eor	r1, r1, fp
	eor	r2, fp, r2
	str	fp, [r8, #284]
	eor	fp, fp, ip
	eors	r1, r1, r3
	eors	r5, r5, r2
	vmov	s0, r1
	eor	r6, r6, fp
	ldr	r1, [r8, #40]
	eor	r5, r5, ip
	str	r5, [r8, #0]
	str	r6, [r8, #60]
	vmov	r6, s9
	ldr	ip, [r8, #296]
	eor	r5, r2, r10
	eors	r6, r6, r5
	eor	ip, ip, r1
	str	r6, [r8, #48]
	ldr	r6, [r8, #256]
	str	ip, [r8, #296]
	eors	r6, r6, r7
	str	r6, [r8, #256]
	vmov	r7, s1
	vmov	r1, s14
	eor	r1, ip, r1
	vmov	s1, r1
	vmov	r1, s13
	eors	r7, r7, r6
	eor	r1, r1, ip
	eors	r7, r7, r1
	eors	r7, r7, r5
	str	r7, [r8, #52]
	ldr	r7, [r8, #32]
	vmov	r5, s3
	eors	r7, r7, r5
	eors	r5, r5, r6
	vmov	s3, r5
	vmov	r5, s10
	str	r7, [r8, #288]
	eors	r0, r0, r7
	eors	r0, r0, r3
	eors	r0, r0, r4
	eors	r2, r2, r7
	eor	ip, ip, r2
	eors	r2, r2, r6
	vmov	r6, s12
	ldr	r4, [r8, #312]
	eors	r6, r6, r2
	eors	r2, r2, r3
	vmov	r3, s2
	eors	r5, r5, r2
	eor	r9, r9, ip
	eors	r3, r3, r7
	eor	r3, r3, lr
	vmov	s4, r2
	eor	r3, r3, fp
	vmov	r2, s16
	eor	r9, r9, r2
	str	r9, [r8, #4]
	vmov	r7, s6
	vmov	r9, s11
	eor	r9, r9, ip
	str	r9, [r8, #8]
	eor	r9, r4, r7
	eor	r9, r9, ip
	ldr	ip, [r8, #56]
	str	r9, [r8, #56]
	vmov	r9, s17
	eor	r4, r4, ip
	ldr	ip, [r8, #12]
	eor	r9, r4, r9
	eor	r6, r6, r9
	eor	ip, ip, r4
	str	r6, [r8, #40]
	eor	r0, r0, r9
	eors	r7, r7, r4
	str	r4, [r8, #312]
	eor	r10, r7, r10
	eor	r5, r5, r10
	str	r5, [r8, #20]
	vmov	r4, s18
	eors	r7, r7, r4
	str	r0, [r8, #28]
	eors	r3, r3, r7
	vmov	r0, s0
	eor	r0, r0, r10
	eor	ip, ip, r4
	eor	ip, ip, fp
	eor	ip, ip, r1
	str	ip, [r8, #12]
	vmov	r1, s1
	eors	r3, r3, r1
	eors	r0, r0, r1
	str	r3, [r8, #16]
	vmov	r1, s4
	str	r0, [r8, #36]
	vmov	r0, s3
	eors	r0, r0, r7
	eors	r0, r0, r2
	str	r0, [r8, #32]
	vmov	r0, s15
	eors	r0, r0, r7
	eors	r0, r0, r1
	str	r0, [r8, #24]
	add	r8, r8, #64
	vmov	r3, s25
	cmp	r3, r8
	bne	.L49
	vmov	ip, s26
	add	lr, ip, #6656
	add	r3, ip, #6912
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
	ldr	r5, [lr, #284]
	ldr	r2, [lr, #288]
	vmov	s0, ip
	eors	r7, r7, r5
	vmov	s2, r10
	ldr	r1, [lr, #300]
	ldr	r9, [lr, #304]
	ldr	ip, [lr, #56]
	ldr	r3, [lr, #60]
	str	r7, [lr, #284]
	vmov	s8, r5
	ldr	r10, [lr, #280]
	eor	r8, r2, r8
	vmov	s4, r0
	ldr	r0, [lr, #316]
	vmov	s6, r9
	eor	fp, fp, r1
	ldr	r5, [lr, #268]
	ldr	r9, [lr, #312]
	eor	r6, r10, r6
	eor	ip, r9, ip
	vmov	s9, ip
	str	r6, [lr, #280]
	str	ip, [lr, #312]
	eor	r2, r2, fp
	eor	r2, r2, ip
	vmov	s7, r2
	eors	r0, r0, r3
	eor	ip, r4, r7
	vmov	s10, ip
	str	r8, [lr, #288]
	str	r0, [lr, #316]
	str	fp, [lr, #300]
	eor	r9, r9, r7
	eor	fp, r7, fp
	ldr	ip, [lr, #292]
	eors	r7, r7, r5
	vmov	r5, s5
	eor	ip, r5, ip
	ldr	r5, [lr, #260]
	eor	r3, r3, ip
	eor	r2, r5, r8
	eor	r2, r2, ip
	vmov	s16, r3
	vmov	s11, r2
	vmov	r3, s1
	str	ip, [lr, #292]
	ldr	r2, [lr, #272]
	eors	r2, r2, r4
	eor	r10, r10, r2
	str	r2, [lr, #272]
	eors	r1, r1, r2
	eor	r9, r9, r2
	eors	r1, r1, r6
	eor	r2, r2, fp
	vmov	r4, s4
	vmov	s12, r1
	vmov	s14, r10
	eor	r1, r4, ip
	vmov	s15, r2
	vmov	s13, r1
	vmov	r10, s3
	ldr	r2, [lr, #264]
	ldr	r1, [lr, #276]
	eors	r2, r2, r3
	str	r2, [lr, #264]
	eor	r1, r1, r10
	vmov	r4, s2
	ldr	r3, [lr, #4]
	eor	r10, ip, r0
	eors	r5, r5, r3
	ldr	ip, [lr, #296]
	vmov	s17, r5
	eor	ip, ip, r4
	eors	r4, r4, r1
	eor	r7, r7, ip
	vmov	r3, s9
	vmov	s9, r10
	str	ip, [lr, #296]
	eor	r7, r7, r10
	str	r5, [lr, #260]
	vmov	r10, s10
	eor	r5, r8, r3
	eors	r3, r3, r1
	eors	r4, r4, r5
	eor	r10, r10, r5
	str	r1, [lr, #276]
	eors	r5, r5, r2
	eors	r2, r2, r6
	eors	r2, r2, r3
	ldr	r3, [lr, #12]
	eors	r7, r7, r2
	str	r7, [lr, #12]
	ldr	r7, [lr, #268]
	eors	r7, r7, r3
	str	r7, [lr, #268]
	eor	r8, r8, r7
	eor	r0, r0, r8
	vmov	r8, s16
	vmov	r3, s9
	eor	r0, ip, r0
	eor	fp, r7, fp
	eors	r7, r7, r3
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
	eors	r2, r2, r0
	str	r2, [lr, #8]
	str	r9, [lr, #56]
	ldr	r9, [lr, #256]
	vmov	r0, s0
	eor	r9, r9, r4
	ldr	r4, [lr, #308]
	eor	r6, r6, r9
	str	r9, [lr, #256]
	eor	r2, r0, r8
	eors	r2, r2, r6
	eors	r4, r4, r0
	vmov	r0, s14
	str	r4, [lr, #308]
	vmov	s0, r2
	eors	r0, r0, r4
	eor	r0, r0, r9
	ldr	r9, [lr, #48]
	vmov	r2, s7
	eors	r0, r0, r5
	eors	r0, r0, r7
	str	r0, [lr, #24]
	vmov	r0, s6
	eor	r9, r0, r9
	vmov	r0, s8
	str	r9, [lr, #304]
	eor	ip, ip, r9
	eor	r0, r0, r9
	eors	r0, r0, r5
	vmov	r5, s11
	eor	r5, r5, ip
	eor	r2, r2, r9
	vmov	r9, s12
	eor	r9, r9, ip
	eor	r9, r9, r3
	vmov	r3, s17
	eor	ip, r3, ip
	eors	r3, r3, r4
	eor	r10, r10, ip
	eor	r9, r9, r3
	eors	r4, r4, r6
	eors	r2, r2, r4
	str	r10, [lr, #16]
	eor	r4, r8, r4
	eors	r1, r1, r3
	eors	r0, r0, r1
	eors	r5, r5, r4
	str	r9, [lr, #44]
	eors	r2, r2, r7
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
	eors	r0, r0, r4
	str	r0, [lr, #40]
	add	lr, lr, #64
	vmov	r3, s24
	cmp	r3, lr
	bne	.L50
	vmov	ip, s25
	add	r4, ip, #7168
	add	r3, ip, #7424
	vmov	s28, r3
	vmov	s29, ip
.L51:
	ldr	r1, [r4, #300]
	ldr	r2, [r4, #304]
	ldr	r3, [r4, #308]
	ldr	r5, [r4, #312]
	ldr	r8, [r4, #276]
	ldr	r9, [r4, #280]
	ldr	r10, [r4, #284]
	ldr	fp, [r4, #288]
	ldr	ip, [r4, #292]
	ldr	lr, [r4, #296]
	ldr	r0, [r4, #28]
	ldr	r6, [r4, #36]
	eor	r0, r10, r0
	eor	r6, ip, r6
	vmov	s0, r1
	vmov	s1, fp
	ldr	fp, [r4, #52]
	ldr	r7, [r4, #56]
	ldr	r1, [r4, #60]
	eors	r5, r5, r7
	vmov	s2, r10
	ldr	r10, [r4, #20]
	vmov	s3, r1
	eor	ip, ip, r0
	vmov	s4, ip
	ldr	r1, [r4, #24]
	ldr	ip, [r4, #264]
	eor	r9, r9, r1
	vmov	s5, ip
	eor	r10, r8, r10
	vmov	s6, r8
	eor	fp, r3, fp
	vmov	s10, r3
	eor	r3, lr, fp
	eor	r3, r3, r9
	str	r0, [r4, #284]
	str	r6, [r4, #292]
	vmov	s7, r6
	ldr	r6, [r4, #16]
	str	r10, [r4, #276]
	vmov	s8, r6
	eor	r6, r1, r0
	vmov	s9, r6
	ldr	ip, [r4, #268]
	ldr	r8, [r4, #12]
	str	r9, [r4, #280]
	eor	r8, ip, r8
	str	r5, [r4, #312]
	vmov	s11, r5
	eor	r5, r2, r10
	ldr	r1, [r4, #4]
	str	fp, [r4, #308]
	str	r8, [r4, #268]
	eor	r3, r3, r10
	vmov	r6, s7
	eor	r10, r10, r6
	ldr	r6, [r4, #48]
	vmov	s14, r5
	eors	r2, r2, r6
	ldr	r6, [r4, #40]
	str	r2, [r4, #304]
	eor	lr, lr, r6
	eor	r6, r9, r2
	eor	r2, r8, r2
	eor	r8, r8, fp
	eor	fp, fp, r6
	vmov	s12, fp
	vmov	s13, r2
	vmov	r2, s1
	eor	r5, r2, r8
	eors	r5, r5, r6
	vmov	s15, r5
	str	lr, [r4, #296]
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
	ldr	lr, [r4, #260]
	eor	ip, r10, ip
	eor	lr, lr, r1
	ldr	r1, [r4, #0]
	str	ip, [r4, #300]
	vmov	s1, r1
	eor	r8, r8, ip
	str	lr, [r4, #260]
	vmov	s21, lr
	str	r2, [r4, #288]
	ldr	r1, [r4, #272]
	vmov	lr, s8
	eor	r1, r1, lr
	eors	r0, r0, r1
	vmov	lr, s6
	eors	r3, r3, r0
	eor	lr, lr, r1
	eor	lr, lr, ip
	eor	ip, ip, r0
	eor	fp, fp, ip
	eors	r7, r7, r0
	vmov	r0, s14
	vmov	s0, r3
	vmov	s3, lr
	str	r1, [r4, #272]
	eor	r10, r10, r1
	eor	r0, r0, ip
	eor	fp, fp, r6
	vmov	r1, s5
	eor	r6, r1, r2
	ldr	r3, [r4, #8]
	vmov	lr, s13
	eors	r1, r1, r3
	str	r1, [r4, #264]
	vmov	r3, s16
	eor	r8, r8, r1
	eor	r8, r8, r3
	eor	r8, r8, r9
	str	r8, [r4, #60]
	vmov	r8, s4
	eor	r8, r8, r1
	eors	r1, r1, r2
	eor	r2, r2, lr
	ldr	r9, [r4, #316]
	eors	r7, r7, r2
	eor	r9, r9, r5
	vmov	r5, s20
	str	r7, [r4, #56]
	eor	r5, r9, r5
	eors	r6, r6, r5
	vmov	s4, r6
	str	r9, [r4, #316]
	vmov	r7, s11
	vmov	r6, s21
	vmov	s5, r2
	eor	r2, r7, r6
	eor	r6, r6, r9
	eors	r0, r0, r6
	str	r0, [r4, #48]
	eor	r10, r10, r6
	vmov	r6, s2
	eors	r6, r6, r2
	vmov	r0, s12
	eors	r6, r6, r1
	eor	r10, r10, r0
	eors	r6, r6, r0
	eor	r8, r8, r2
	eor	r8, r8, lr
	str	r10, [r4, #44]
	str	r8, [r4, #36]
	str	r6, [r4, #28]
	eors	r5, r5, r2
	vmov	r8, s17
	eor	r8, r8, r5
	vmov	lr, s19
	vmov	r10, s10
	eor	lr, lr, r8
	eor	r10, r10, r8
	str	lr, [r4, #12]
	vmov	r0, s7
	eors	r1, r1, r3
	eors	r0, r0, r1
	eor	fp, fp, r0
	vmov	r6, s1
	eors	r3, r3, r6
	str	fp, [r4, #4]
	vmov	r8, s18
	eor	r3, r3, ip
	eor	r3, r3, r8
	str	r3, [r4, #0]
	vmov	r3, s8
	eor	r3, r3, r8
	eors	r3, r3, r5
	vmov	r5, s5
	eors	r3, r3, r5
	str	r3, [r4, #16]
	ldr	r3, [r4, #256]
	vmov	r5, s3
	eors	r3, r3, r6
	eors	r5, r5, r3
	eors	r5, r5, r2
	eors	r5, r5, r1
	eors	r7, r7, r3
	eor	ip, r3, ip
	vmov	r1, s0
	eors	r1, r1, r7
	str	r1, [r4, #40]
	eor	r10, r10, ip
	str	r5, [r4, #20]
	str	r3, [r4, #256]
	eor	r9, r9, r7
	vmov	r1, s9
	eor	r1, r1, r9
	eors	r1, r1, r0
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
	add	r8, ip, #7680
	add	r3, ip, #7936
	vmov	s28, r3
.L52:
	ldr	r4, [r8, #316]
	ldr	r1, [r8, #304]
	ldr	r2, [r8, #308]
	ldr	r6, [r8, #20]
	ldr	r7, [r8, #24]
	ldr	r9, [r8, #28]
	ldr	r10, [r8, #32]
	ldr	fp, [r8, #36]
	ldr	r5, [r8, #16]
	ldr	ip, [r8, #284]
	vmov	s4, r5
	vmov	s6, r1
	eor	ip, ip, r9
	vmov	s0, r4
	ldr	r4, [r8, #52]
	ldr	r0, [r8, #56]
	eors	r2, r2, r4
	vmov	s3, r0
	ldr	r0, [r8, #276]
	ldr	r5, [r8, #280]
	ldr	lr, [r8, #44]
	vmov	s7, ip
	ldr	r1, [r8, #292]
	ldr	r3, [r8, #296]
	str	r2, [r8, #308]
	str	ip, [r8, #284]
	eor	r9, r9, r2
	eors	r5, r5, r7
	vmov	s15, r5
	ldr	ip, [r8, #4]
	eor	r1, fp, r1
	ldr	r4, [r8, #260]
	eors	r0, r0, r6
	vmov	s5, r4
	vmov	s1, lr
	ldr	r4, [r8, #288]
	vmov	s8, r3
	str	r0, [r8, #276]
	ldr	lr, [r8, #264]
	str	r1, [r8, #292]
	ldr	r3, [r8, #12]
	eor	r10, r4, r10
	eor	r9, r9, r10
	vmov	s2, lr
	str	r5, [r8, #280]
	vmov	s9, r9
	str	r10, [r8, #288]
	ldr	lr, [r8, #268]
	vmov	r9, s6
	eor	lr, lr, r3
	eors	r3, r3, r1
	eor	r7, lr, r10
	eor	fp, fp, r7
	ldr	r10, [r8, #48]
	str	lr, [r8, #268]
	eor	r10, r10, r9
	eor	lr, lr, r1
	str	r10, [r8, #304]
	eor	r4, r4, r10
	vmov	s11, lr
	eor	r4, r4, lr
	vmov	s10, r4
	ldr	lr, [r8, #272]
	vmov	r4, s5
	eor	ip, r4, ip
	str	ip, [r8, #260]
	eor	r6, r6, ip
	eor	r4, r4, r10
	vmov	s5, r4
	eor	r4, ip, r0
	vmov	s12, r4
	eors	r6, r6, r7
	vmov	r4, s4
	eor	lr, lr, r4
	eor	r4, r1, r7
	vmov	s13, r4
	str	lr, [r8, #272]
	vmov	r1, s3
	eor	r4, r1, r10
	eor	r10, ip, r10
	eor	fp, fp, r10
	ldr	r1, [r8, #300]
	vmov	s14, fp
	vmov	ip, s8
	ldr	fp, [r8, #40]
	eor	fp, ip, fp
	eor	ip, ip, r0
	str	fp, [r8, #296]
	vmov	s8, ip
	vmov	ip, s1
	vmov	s1, r10
	eor	r1, ip, r1
	str	r1, [r8, #300]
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
	str	r10, [r8, #316]
	vmov	s6, r9
	eor	r9, r2, r10
	eor	r10, r10, fp
	eors	r2, r2, r1
	eor	r3, r3, r10
	eors	r6, r6, r2
	vmov	s17, r9
	eors	r5, r5, r2
	eors	r5, r5, r0
	eor	r2, lr, r2
	vmov	r0, s11
	ldr	r9, [r8, #52]
	eors	r5, r5, r0
	eor	r9, r9, r1
	vmov	r1, s12
	eors	r3, r3, r1
	vmov	s0, r3
	eors	r1, r1, r2
	eor	r9, r9, lr
	eor	lr, lr, r10
	ldr	r3, [r8, #312]
	eor	r7, r7, lr
	vmov	lr, s3
	eors	r4, r4, r7
	str	r4, [r8, #56]
	vmov	r4, s1
	eor	r10, r10, r4
	eor	ip, ip, r10
	eor	r9, r9, r10
	vmov	s3, r10
	eor	lr, lr, r3
	vmov	r3, s8
	eors	r3, r3, r2
	str	ip, [r8, #44]
	vmov	r10, s13
	vmov	ip, s6
	vmov	s6, r5
	eor	ip, ip, r1
	ldr	r5, [r8, #0]
	str	lr, [r8, #312]
	eors	r0, r0, r5
	eors	r0, r0, r1
	str	r0, [r8, #0]
	str	ip, [r8, #48]
	ldr	r0, [r8, #256]
	vmov	r1, s16
	eors	r0, r0, r5
	eors	r1, r1, r0
	str	r0, [r8, #256]
	ldr	r5, [r8, #8]
	eors	r1, r1, r7
	ldr	ip, [r8, #24]
	str	r1, [r8, #8]
	eor	ip, ip, r10
	vmov	r7, s9
	vmov	r1, s2
	eors	r1, r1, r5
	vmov	r5, s5
	str	r1, [r8, #264]
	eors	r5, r5, r1
	eor	r5, r5, fp
	eor	r1, lr, r1
	eors	r7, r7, r1
	eors	r7, r7, r4
	str	r7, [r8, #28]
	vmov	r7, s15
	vmov	r4, s7
	eors	r4, r4, r1
	eors	r1, r1, r0
	eors	r0, r0, r7
	eors	r5, r5, r0
	eors	r6, r6, r1
	str	r6, [r8, #20]
	eor	r0, lr, r0
	eor	r9, r9, r0
	eors	r7, r7, r4
	eors	r5, r5, r2
	eor	r5, r5, r10
	str	r5, [r8, #4]
	eor	ip, ip, r1
	vmov	r1, s14
	eors	r3, r3, r0
	eors	r1, r1, r4
	str	r3, [r8, #40]
	str	r1, [r8, #36]
	vmov	r1, s10
	eors	r1, r1, r0
	vmov	r0, s17
	str	r9, [r8, #52]
	eors	r1, r1, r0
	str	r1, [r8, #32]
	eor	ip, ip, r0
	str	ip, [r8, #24]
	vmov	r0, s6
	eors	r0, r0, r7
	vmov	r1, s3
	str	r0, [r8, #60]
	vmov	r0, s0
	eors	r0, r0, r7
	str	r0, [r8, #12]
	vmov	r0, s4
	eor	r0, r0, lr
	eors	r0, r0, r1
	eor	r0, r0, r10
	str	r0, [r8, #16]
	add	r8, r8, #64
	vmov	r3, s28
	cmp	r3, r8
	bne	.L52
	vpop	{s16-s29}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	ibtfy_gf2t16_s2_asm, .-ibtfy_gf2t16_s2_asm
	.ident	"GCC: (Arm GNU Toolchain 12.2 (Build arm-12.24)) 12.2.1 20221205"
