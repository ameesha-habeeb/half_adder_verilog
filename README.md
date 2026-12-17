# Half Adder (Verilog RTL & Verification)

A 1-bit Half Adder designed and verified in Verilog HDL using `IIC-OSIC-TOOLS` (`iverilog` and `vvp`).

## Truth Table

| a | b | sum | carry |
|---|---|---|---|---|
| 0 | 0 |  0  |   0   |
| 0 | 1 |  1  |   0   |
| 1 | 0 |  1  |   0   |
| 1 | 1 |  0  |   1   |

- `sum = a ^ b`
- `carry = a & b`

## Verification & Run

All 4 input combinations (`00`, `01`, `10`, `11`) passed in simulation (`PASS`).

- Compile: `iverilog -o sim/half_adder_sim src/half_adder.v sim/half_adder_tb.v`
- Simulate: `vvp sim/half_adder_sim`
- Simulate: `vvp sim/half_adder_sim`
