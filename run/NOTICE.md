# Third-party web tools hosted here

These directories are copies of other people's MIT-licensed projects, hosted so that the programs of
riscv-scalar-core's cross-simulator experiment can be opened in their web GUIs. Each directory keeps its
project's LICENSE file. Please use the original sites for anything else.

| Directory | Original | Upstream commit | Changes made here |
|---|---|---|---|
| `co/` | `nand2tetris/_web_eda/dist` of https://github.com/ccc115a/co (author: 陳鍾誠), live at https://ccc115a.github.io/co/nand2tetris/_web_eda/dist/ | 29c3262d99ab4a09c5534d98b6d8206656aeba61 | `rvemu.js`: about 40 added lines. In `applyWant()`, `rvemu.html?img=programs/X.json&run=1` loads a compiled program image (code at 0, data segments, its C source) and `?src=programs/X.s&run=1` loads an assembly file through the page's own load path; both name the program in the example list and point the memory view at 0x20000. Three one-line changes keep an image's data segments across Reset. Added `programs/*.s` and `programs/*.json` (the per-milestone demos). Added `programs/sum.s`, `sort.s`, `dot.s`. Nothing else changed. |
| `rueda/` | `web/dist` of https://github.com/ccc-eda/rueda (ccc-eda), live at https://ccc-eda.github.io/rueda/web/dist/index.html | 0a353ef28d3e87dc7c6973682b05438a5be26460 | `examples.js`: two examples appended, `xsim_veryl` and `xsim_fluxa`. They contain generated test files plus copies of the upstream `rv32i.veryl`, `rv32i_rom.veryl` and `rv32i.fx`. Nothing else changed. |
