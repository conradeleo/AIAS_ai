# sum: from riscv-scalar-core's cross-simulator experiment
# (experiments/cross-sim/programs/sum.S), preprocessed for co's rvasm. Data base 0x20000; halt = ebreak.
_start:
    lui x8, 0x20
    addi x1, x0, 0
    addi x2, x0, 1
    addi x3, x0, 101
loop:
    add x1, x1, x2
    addi x2, x2, 1
    bne x2, x3, loop
    ebreak          # halt (the other targets use a jump-to-self here)
