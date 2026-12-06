# RISC-V AI engineering platform: recorded runs

This branch hosts a static page that replays recorded runs of a RISC-V RTL engineering platform:
- agents and approval gates;
- real EDA tool runs (Verilator, Icarus/cocotb, Yosys, yosys-smtbmc/Z3, riscv-tests);
- an evidence review that rejects any pass without an executed tool behind it.

The page is generated from recorded run data. The platform's source code is kept in a private course repository.
