# 5-Stage Pipelined RV32I CPU

Classic IF → ID → EX → MEM → WB pipeline.

## Hazard handling

| Hazard | Solution |
|---|---|
| WB → ID (register read same cycle as write) | Register file writes on the falling clock edge |
| Data hazard, producer in MEM or WB | Forwarding unit (MEM → EX, WB → EX); MEM has priority |
| Load-use | 1-cycle stall: PC and IF/ID frozen, bubble inserted into ID/EX |
| Control hazard (taken branch / `jal` / `jalr`) | Resolved in EX, flushes IF and ID (2-cycle penalty). Predicts not-taken |

Branches and jumps are decided in EX using the forwarded operands.
`x0` is never forwarded.

## Verification

`pipelined/test_rom/test_program.hex` is a self-checking program (40 checks). It covers
forwarding, load-use stalls, all branch types, `jal`/`jalr`, and byte/half memory access.

After running (~331 clock cycles), expect:

- `x31 = 40` (number of passed checks)
- `x30 = 0` (no wrong-path instruction executed)

If a check fails the program halts early and `x31` holds the index of the failing check.

## Performance (test program)

| | Cycles |
|---|---|
| Dynamic instructions | 235 |
| Pipelined (measured) | ~331 (CPI ≈ 1.41) |

The test program is branch-heavy (44 taken branches/jumps), so CPI here is worse than for typical programs.
