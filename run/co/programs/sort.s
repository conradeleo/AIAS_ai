# sort: from riscv-scalar-core's cross-simulator experiment
# (experiments/cross-sim/programs/sort.S), preprocessed for co's rvasm. Data base 0x20000; halt = ebreak.
_start:
    lui x8, 0x20
    addi x5, x0, 7
    sw x5, 0(x8)
    addi x5, x0, -3
    sw x5, 4(x8)
    addi x5, x0, 42
    sw x5, 8(x8)
    addi x5, x0, 0
    sw x5, 12(x8)
    addi x5, x0, 19
    sw x5, 16(x8)
    addi x5, x0, -8
    sw x5, 20(x8)
    addi x5, x0, 5
    sw x5, 24(x8)
    addi x5, x0, 13
    sw x5, 28(x8)
    addi x6, x0, 7
outer:
    addi x7, x8, 0
    addi x9, x0, 0
inner:
    lw x11, 0(x7)
    lw x12, 4(x7)
    bge x12, x11, noswap
    sw x12, 0(x7)
    sw x11, 4(x7)
noswap:
    addi x7, x7, 4
    addi x9, x9, 1
    bne x9, x6, inner
    addi x6, x6, -1
    bne x6, x0, outer
    lw x10, 0(x8)
    lw x11, 4(x8)
    lw x12, 8(x8)
    lw x13, 12(x8)
    lw x14, 16(x8)
    lw x15, 20(x8)
    lw x16, 24(x8)
    lw x17, 28(x8)
    addi x20, x0, 0
    addi x21, x8, 0
    addi x22, x0, 0
    addi x23, x0, 8
fold:
    lw x24, 0(x21)
    sll x24, x24, x22
    add x20, x20, x24
    addi x21, x21, 4
    addi x22, x22, 1
    bne x22, x23, fold
    ebreak          # halt (the other targets use a jump-to-self here)
