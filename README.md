# ALU_8bit_verilog
8-bit Arithmetic Logic Unit (ALU) in Verilog supporting 16 arithmetic, bitwise, shift, rotate, and comparison operations with a complete simulation testbench.
ALU contains two 8-bit inputs A,B, 4-bit Opcode sel, 8 bit output y, does not contain carry
Truth table for the ALU is as follows:
## ALU Truth Table

| `sel` (4-bit) | Operation | Verilog Logic | Sample Input (`A`, `B`) | Output (`y`) | Notes |
| :---: | :--- | :--- | :--- | :---: | :--- |
| `0000` | Addition | `A + B` | `A = 241`, `B = 128` | `113` (`8'b01110001`) | 8-bit wrapped overflow |
| `0001` | Subtraction | `A - B` | `A = 100`, `B = 223` | `133` (`8'b10000101`) | 8-bit wrapped underflow (`8'h85`) |
| `0010` | Multiplication | `A * B` | `A = 12`, `B = 10` | `120` (`8'b01111000`) | Truncated to lower 8 bits |
| `0011` | Division | `A / B` | `A = 100`, `B = 5` | `20` (`8'b00010100`) | Yields `8'bxxxxxxxx` if `B = 0` |
| `0100` | Logical Shift Left | `A << 1` | `A = 8'b10100101` | `8'b01001010` | Shifts left by 1, fills LSB with `0` |
| `0101` | Logical Shift Right | `A >> 1` | `A = 8'b10100101` | `8'b01010010` | Shifts right by 1, fills MSB with `0` |
| `0110` | Rotate Left | `{A[6:0], A[7]}` | `A = 8'b10000001` | `8'b00000011` | Circular left shift (MSB wraps to LSB) |
| `0111` | Rotate Right | `{A[0], A[7:1]}` | `A = 8'b10000001` | `8'b11000000` | Circular right shift (LSB wraps to MSB) |
| `1000` | Bitwise AND | `A & B` | `A = 8'b11110001`, `B = 8'b10000000` | `8'b10000000` | Bit-by-bit AND |
| `1001` | Bitwise OR | `A \| B` | `A = 8'b11110001`, `B = 8'b00001110` | `8'b11111111` | Bit-by-bit OR |
| `1010` | Bitwise XOR | `A ^ B` | `A = 8'b10101010`, `B = 8'b11110000` | `8'b01011010` | Bit-by-bit XOR |
| `1011` | Bitwise NAND | `~(A & B)` | `A = 8'b11110000`, `B = 8'b10101010` | `8'b01011111` | Inverted bit-by-bit AND |
| `1100` | Bitwise NOR | `~(A \| B)` | `A = 8'b11110000`, `B = 8'b00001111` | `8'b00000000` | Inverted bit-by-bit OR |
| `1101` | Bitwise XNOR | `~(A ^ B)` | `A = 8'b10101010`, `B = 8'b10101010` | `8'b11111111` | Inverted bit-by-bit XOR |
| `1110` | Greater Than | `(A > B) ? 8'd1 : 8'd0` | `A = 50`, `B = 20` | `8'd1` (`8'b00000001`) | `8'd1` if `A > B`, else `8'd0` |
| `1111` | Zero Check | `(A == 0) ? 8'd1 : 8'd0` | `A = 0`, `B = 99` | `8'd1` (`8'b00000001`) | `8'd1` if `A == 0`, else `8'd0` |
| `default` | Undefined Opcode | `8'bX` | `sel = 4'bxxxx` | `8'bxxxxxxxx` | Unknown output for invalid `sel` |

Waveform generated using testbench is as follows:
<img width="1807" height="220" alt="waveformALU" src="https://github.com/user-attachments/assets/aecfd8b0-b0de-49db-8559-558cbffa8341" />



