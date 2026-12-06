# dot: from riscv-scalar-core's cross-simulator experiment
# (experiments/cross-sim/programs/dot.S), preprocessed for co's rvasm. Data base 0x20000; halt = ebreak.
_start:
    lui x8, 0x20
    addi x5, x0, 3
    sw x5, 0(x8)
    addi x5, x0, -5
    sw x5, 4(x8)
    addi x5, x0, 11
    sw x5, 8(x8)
    addi x5, x0, 6
    sw x5, 12(x8)
    addi x5, x0, 9
    sw x5, 16(x8)
    addi x5, x0, 4
    sw x5, 20(x8)
    addi x5, x0, -2
    sw x5, 24(x8)
    addi x5, x0, 15
    sw x5, 28(x8)
    addi x10, x0, 0
    addi x6, x0, 0
    addi x7, x0, 4
vec:
    slli x9, x6, 2
    add x9, x9, x8
    lw x11, 0(x9)
    lw x12, 16(x9)
    addi x13, x0, 0
    bge x12, x0, mul
    sub x12, x0, x12
    sub x11, x0, x11
mul:
    andi x14, x12, 1
    beq x14, x0, skip
    add x13, x13, x11
skip:
    slli x11, x11, 1
    srli x12, x12, 1
    bne x12, x0, mul
    add x10, x10, x13
    addi x6, x6, 1
    bne x6, x7, vec
    sw x10, 32(x8)
    lw x15, 32(x8)
    ebreak          # halt (the other targets use a jump-to-self here)
