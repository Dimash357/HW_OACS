.data
a: .word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
.text
lui a0, 0x10000
addi t0, zero, 0
lw t1, 0(a0)
lw t2, 64(a0)
beqz t0, bit0
lw t3, 128(a0)
j probe
bit0:
    lw t3, 16(a0)
probe:
    lw t1, 0(a0)
    lw t2, 64(a0)
    addi a7, zero, 10
    ecall
