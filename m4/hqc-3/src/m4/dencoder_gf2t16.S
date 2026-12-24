.syntax unified
.cpu cortex-m4
.fpu fpv4-sp-d16

.global encode_gf2t16_hqc3_asm
.type encode_gf2t16_hqc3_asm, %function
.align 2
encode_gf2t16_hqc3_asm:
push { r4-r12, r14 }
vpush {d8-d15}
    add r1, r1, #4
    mov r14, #128    @ counter
1:
    ldr r2, [r1, #3580]    @ x[7]=bitvec[128*7+i]
    ldr r3, [r1, #3068]    @ x[6]=bitvec[128*6+i]
    ldr r4, [r1, #2044]    @ x[4]=bitvec[128*4+i]
    ldr r5, [r1, #4092]    @ x[8]=bitvec[128*8+i]
    ldr r6, [r1, #1532]    @ x[3]=bitvec[128*3+i]
    ldr r7, [r1, #508]    @ x[1]=bitvec[128*1+i]
    ldr r8, [r1, #-4]    @ x[0]=bitvec[128*0+i]
    ldr r9, [r1, #1020]    @ x[2]=bitvec[128*2+i]
    ldr r10, [r1, #2556]    @ x[5]=bitvec[128*5+i]
    eor r11, r2, r3    @ x[12]=x[7,6]
    eor r4, r4, r5    @ x[4]^=x[8]
    mov r12, r2    @ x[15]=x[7]
    eor r2, r2, r6    @ x[7]^=x[3]
    eor r5, r5, r7    @ x[8]^=x[1]
    eor r8, r8, r4    @ x[0]^=x[4]
    eor r5, r5, r3    @ x[8]^=x[6]
    eor r8, r8, r2    @ x[0]^=x[7]
    str r8, [r0, #0]    @ out[0]=x[0]
    eor r3, r3, r4    @ x[6]^=x[4]
    eor r8, r9, r7    @ x[10]=x[2,1]
    str r8, [r0, #16]    @ out[4]=x[10]
    eor r9, r9, r2    @ x[2]^=x[7]
    str r2, [r0, #44]    @ out[11]=x[7]
    str r12, [r0, #36]    @ out[9]=x[15(direct)]
    vmov s0, r3    @ spill x[6]
    mov r3, r12    @ x[13]=x[15]
    eor r12, r12, r10    @ x[15]^=x[5]
    str r12, [r0, #56]    @ out[14]=x[15]
    vmov s1, r8    @ spill x[10]
    eor r8, r6, r11    @ x[14]=x[3,12]
    eor r7, r7, r10    @ x[1]^=x[5]
    str r7, [r0, #32]    @ out[8]=x[1]
    str r8, [r0, #4]    @ out[1]=x[14]
    eor r10, r10, r2    @ x[5]^=x[7]
    str r10, [r0, #40]    @ out[10]=x[5]
    str r2, [r0, #52]    @ out[13]=x[7]
    str r6, [r0, #48]    @ out[12]=x[3]
    eor r5, r5, r3    @ x[8]^=x[13]
    eor r9, r9, r12    @ x[2]^=x[15]
    str r9, [r0, #28]    @ out[7]=x[2]
    eor r4, r4, r5    @ x[4]^=x[8]
    str r4, [r0, #24]    @ out[6]=x[4]
    eor r5, r5, r9    @ x[8]^=x[2]
    str r5, [r0, #20]    @ out[5]=x[8]
    vmov r7, s1    @ unspill x[10]
    eor r11, r11, r7    @ x[12]^=x[10]
    str r11, [r0, #12]    @ out[3]=x[12]
    vmov r8, s0    @ unspill x[6]
    eor r8, r8, r7    @ x[6]^=x[10]
    str r8, [r0, #8]    @ out[2]=x[6]
    str r6, [r0, #60]    @ out[15]=x[3]
    add r0, r0, #64
    add r1, r1, #4
    subs r14, r14, #1
    bne 1b
vpop { d8-d15 }
pop { r4-r12, r14 }
bx lr
.size encode_gf2t16_hqc3_asm, .-encode_gf2t16_hqc3_asm


.global decode_gf2t16_hqc3_asm
.type decode_gf2t16_hqc3_asm, %function
.align 2
@ decode_gf2t16_n128(uint32_t *bitvec, const uint32_t *gfv)  n_2=128
decode_gf2t16_hqc3_asm:
push { r4-r12, r14 }
vpush {d8-d15}
    mov r14, #128    @ counter
1:
    add r12, r0, #4096
    ldr r2, [r1, #4]    @ x[1]=gfv[16*i+1]
    ldr r3, [r1, #12]    @ x[3]=gfv[16*i+3]
    ldr r4, [r1, #32]    @ x[8]=gfv[16*i+8]
    ldr r5, [r1, #56]    @ x[14]=gfv[16*i+14]
    ldr r6, [r1, #48]    @ x[12]=gfv[16*i+12]
    ldr r7, [r1, #24]    @ x[6]=gfv[16*i+6]
    ldr r8, [r1, #36]    @ x[9]=gfv[16*i+9]
    ldr r9, [r1, #20]    @ x[5]=gfv[16*i+5]
    ldr r10, [r1, #44]    @ x[11]=gfv[16*i+11]
    ldr r11, [r1, #28]    @ x[7]=gfv[16*i+7]
    eor r2, r2, r3    @ x[1]^=x[3]
    eor r4, r4, r5    @ x[8]^=x[14]
    eor r2, r2, r6    @ x[1]^=x[12]
    eor r7, r7, r2    @ x[6]^=x[1]
    eor r7, r7, r4    @ x[6]^=x[8]
    eor r5, r5, r8    @ x[14]^=x[9]
    eor r9, r9, r10    @ x[5]^=x[11]
    eor r8, r8, r10    @ x[9]^=x[11]
    eor r4, r4, r11    @ x[8]^=x[7]
    eor r3, r3, r7    @ x[3]^=x[6]
    vmov s0, r3    @ spill x[3]
    ldr r3, [r1, #0]    @ x[0]=gfv[16*i+0]
    eor r3, r3, r9    @ x[0]^=x[5]
    eor r10, r10, r5    @ x[11]^=x[14]
    vmov s1, r9    @ spill x[5]
    ldr r9, [r1, #60]    @ x[15]=gfv[16*i+15]
    eor r6, r6, r9    @ x[12]^=x[15]
    str r6, [r12, #1536]    @ bitvec[128*11+i]=x[12]
    eor r3, r3, r7    @ x[0]^=x[6]
    vmov s2, r9    @ spill x[15]
    ldr r9, [r1, #8]    @ x[2]=gfv[16*i+2]
    eor r7, r7, r9    @ x[6]^=x[2]
    vmov s3, r7    @ spill x[6]
    ldr r7, [r1, #16]    @ x[4]=gfv[16*i+4]
    eor r9, r9, r7    @ x[2]^=x[4]
    eor r7, r7, r4    @ x[4]^=x[8]
    vmov s4, r9    @ spill x[2]
    ldr r9, [r1, #52]    @ x[13]=gfv[16*i+13]
    eor r4, r4, r9    @ x[8]^=x[13]
    vmov s5, r4    @ spill x[8]
    ldr r4, [r1, #40]    @ x[10]=gfv[16*i+10]
    eor r7, r7, r4    @ x[4]^=x[10]
    str r7, [r12, #1024]    @ bitvec[128*10+i]=x[4]
    eor r11, r11, r8    @ x[7]^=x[9]
    eor r10, r10, r4    @ x[11]^=x[10]
    str r10, [r12, #512]    @ bitvec[128*9+i]=x[11]
    eor r4, r4, r6    @ x[10]^=x[12]
    eor r3, r3, r4    @ x[0]^=x[10]
    str r3, [r0, #0]    @ bitvec[128*0+i]=x[0]
    eor r4, r4, r9    @ x[10]^=x[13]
    str r4, [r0, #2560]    @ bitvec[128*5+i]=x[10]
    eor r2, r2, r5    @ x[1]^=x[14]
    vmov r7, s2    @ unspill x[15]
    eor r9, r9, r7    @ x[13]^=x[15]
    eor r8, r8, r7    @ x[9]^=x[15]
    str r8, [r12, #3584]    @ bitvec[128*15+i]=x[9]
    vmov r6, s0    @ unspill x[3]
    eor r6, r6, r9    @ x[3]^=x[13]
    vmov r3, s5    @ unspill x[8]
    eor r2, r2, r3    @ x[1]^=x[8]
    str r2, [r12, #3072]    @ bitvec[128*14+i]=x[1]
    vmov r2, s4    @ unspill x[2]
    eor r2, r2, r10    @ x[2]^=x[11]
    vmov s2, r7    @ spill x[15]
    vmov r7, s1    @ unspill x[5]
    eor r7, r7, r3    @ x[5]^=x[8]
    eor r2, r2, r7    @ x[2]^=x[5]
    str r2, [r0, #2048]    @ bitvec[128*4+i]=x[2]
    eor r9, r9, r10    @ x[13]^=x[11]
    str r9, [r0, #3584]    @ bitvec[128*7+i]=x[13]
    vmov r10, s3    @ unspill x[6]
    eor r7, r7, r10    @ x[5]^=x[6]
    str r7, [r0, #3072]    @ bitvec[128*6+i]=x[5]
    eor r10, r10, r8    @ x[6]^=x[9]
    str r10, [r12, #0]    @ bitvec[128*8+i]=x[6]
    eor r3, r3, r11    @ x[8]^=x[7]
    str r3, [r0, #512]    @ bitvec[128*1+i]=x[8]
    eor r5, r5, r4    @ x[14]^=x[10]
    str r5, [r12, #2560]    @ bitvec[128*13+i]=x[14]
    eor r6, r6, r2    @ x[3]^=x[2]
    str r6, [r12, #2048]    @ bitvec[128*12+i]=x[3]
    eor r11, r11, r4    @ x[7]^=x[10]
    str r11, [r0, #1024]    @ bitvec[128*2+i]=x[7]
    vmov r9, s2    @ unspill x[15]
    str r9, [r0, #1536]    @ bitvec[128*3+i]=x[15]
    add r0, r0, #4
    add r1, r1, #64
    subs r14, r14, #1
    bne 1b
vpop { d8-d15 }
pop { r4-r12, r14 }
bx lr
.size decode_gf2t16_hqc3_asm, .-decode_gf2t16_hqc3_asm
