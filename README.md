# 2:4 Decoder using Verilog HDL

## 1. Project Overview

This project implements a 2:4 binary decoder using Verilog HDL.

A 2:4 decoder is a combinational logic circuit that takes 2 binary inputs and generates 4 outputs. For every input combination, exactly one output is HIGH (1), while the remaining outputs are LOW (0).

## 2. Tools Used

- Verilog HDL
- Icarus Verilog – Simulation
- GTKWave – Waveform Analysis
- Visual Studio Code – Code Editor

## 3. Truth Table

| A | B | Y0 | Y1 | Y2 | Y3 |
|---|---|----|----|----|----|
| 0 | 0 | 1  | 0  | 0  | 0  |
| 0 | 1 | 0  | 1  | 0  | 0  |
| 1 | 0 | 0  | 0  | 1  | 0  |
| 1 | 1 | 0  | 0  | 0  | 1  |

## 4. Boolean Expressions

The output equations are:

- Y0 = ~A & ~B
- Y1 = ~A & B
- Y2 = A & ~B
- Y3 = A & B

Here:
- `~` represents NOT.
- `&` represents AND.

## 5. Design Implementation

The decoder was implemented using Verilog's continuous assignment statement (`assign`).

The circuit is combinational, so the outputs depend directly on the current input values. No clock signal is required.

## 6. Testbench Development

A self-checking testbench was developed to verify the decoder functionality.

- All four possible input combinations are generated automatically using a `for` loop.
- The actual outputs are compared with the expected outputs.
- The testbench displays PASS or FAIL for each test case.

## 7. Simulation Results

All four test cases passed successfully.

| Test Case | A | B | Expected Output | Result |
|---|---|---|---|---|
| 1 | 0 | 0 | 1000 | PASS |
| 2 | 0 | 1 | 0100 | PASS |
| 3 | 1 | 0 | 0010 | PASS |
| 4 | 1 | 1 | 0001 | PASS |

## 8. How to Run the Project

Compile the Verilog files:

```bash
iverilog -o simulation/decoder.vvp decoder.v decoder_tb.v
```

Run the simulation:

```bash
vvp simulation/decoder.vvp
```

Open the waveform:

```bash
gtkwave simulation/decoder.vcd
```

## 9. Conclusion

Successfully designed and simulated a 2:4 decoder using Verilog HDL. The project helped develop practical understanding of combinational logic design, Verilog coding, testbench development, automated verification and waveform analysis.

## 10. Waveform

The following waveform shows the decoder response
for all four possible input combinations.

![Decoder Waveform](decoder_waveform.png)