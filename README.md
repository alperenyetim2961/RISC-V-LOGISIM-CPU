# RISC-V CPUs in Logisim-evolution

Three implementations of the RV32I instruction set built from scratch in
[Logisim-evolution](https://github.com/logisim-evolution/logisim-evolution):

| Design | Folder | Description |
|---|---|---|
| Single-cycle | [`riscv_cpu/logisim/single-cycle/`](single-cycle) | One instruction per clock cycle |
| 5-stage pipelined | [`riscv_cpu/logisim/pipelined/`](pipelined) | IF/ID/EX/MEM/WB with forwarding, load-use stall and branch/jump flush |
| Pipelined + M extension | [`riscv_cpu/logisim/pipelined-rv32im/`](pipelined-rv32im) | Pipelined CPU with multiply/divide (work in progress) |

## Features

- RV32I integer instructions: arithmetic/logic, shifts, comparisons, loads/stores
  (byte, half, word), branches, `jal`, `jalr`, `lui`, `auipc`
- ROM-based control unit
- Hazard handling in the pipelined design (see below)
- Self-checking test program with documented expected results

Not implemented: `FENCE`, `ECALL`, `EBREAK`, CSRs, interrupts.



## Roadmap

- [x] Single-cycle RV32I
- [x] 5-stage pipeline with hazard handling
- [ ] M extension (`mul`, `mulh`, `mulhsu`, `mulhu`, `div`, `divu`, `rem`, `remu`)
- [ ] Memory-mapped I/O demo
- [ ] Branch prediction

## License

MIT
