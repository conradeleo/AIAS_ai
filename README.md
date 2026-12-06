# RISC-V AI engineering platform: recorded runs

This branch hosts a static page that replays recorded runs of a RISC-V RTL engineering platform:
- agents and approval gates;
- real EDA tool runs (Verilator, Icarus/cocotb, Yosys, yosys-smtbmc/Z3, riscv-tests);
- an evidence review that rejects any pass without an executed tool behind it.

The page is generated from recorded run data. The platform's source code is kept in a private course repository.

`run/` holds copies of two MIT-licensed web tools by other authors (co's nand2tetris web environment and the
rueda web IDE), with this project's programs preloaded. Each keeps its LICENSE; `run/NOTICE.md` lists every change
and links the originals.
