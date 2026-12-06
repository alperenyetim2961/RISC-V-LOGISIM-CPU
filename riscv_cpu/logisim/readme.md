# Single-Cycle RV32I CPU

A 32-bit RISC-V (RV32I) processor built in Logisim-evolution. Every instruction completes in exactly one clock cycle (CPI = 1).

## Datapath

PC → instruction ROM → register file → ALU → data RAM → write-back

| Component | Role |
|---|---|
| PC + adder | Selects `PC + 4` or a branch/jump target |
| Instruction ROM | Stores the program |
| Control unit | ROM-based; decodes the instruction and drives all control signals |
| Register file | 32 × 32-bit registers, `x0` fixed to zero |
| Immediate generator | I, S, B, U and J formats |
| ALU | Add, sub, shifts, `slt`/`sltu`, logic ops, `lui` |
| Branch comparator | Signed and unsigned equal / less-than |
| Data RAM | Byte, half and word access with sign/zero extension |

## Supported instructions

- **R-type:** `add` `sub` `sll` `slt` `sltu` `xor` `srl` `sra` `or` `and`
- **I-type:** `addi` `slti` `sltiu` `xori` `ori` `andi` `slli` `srli` `srai`
- **Loads / stores:** `lb` `lh` `lw` `lbu` `lhu` / `sb` `sh` `sw`
- **Branches:** `beq` `bne` `blt` `bge` `bltu` `bgeu`
- **Jumps and upper immediates:** `jal` `jalr` `lui` `auipc`

Not implemented: `FENCE`, `ECALL`, `EBREAK`, CSRs, interrupts.

## Usage

1. Open `single_cycle.circ` in Logisim-evolution (v5.0.0).
2. Right-click the instruction ROM, choose **Load Image…**, and select one of the three test ROMs.
3. If the control-logic ROM is empty, load the control ROM image into it the same way.
4. Reset the simulation (`Ctrl+R`) and enable **Simulate → Ticks Enabled**.

Since CPI = 1, the cycles needed to run a program equal the instructions executed.

## Performance

One instruction per cycle with no stalls, but the clock period equals the sum of all stage delays, so it is long. The pipelined design uses more cycles but a much shorter period, and finishes the same program sooner.

## License

MIT
