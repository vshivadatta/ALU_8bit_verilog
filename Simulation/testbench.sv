`timescale 1ns/1ps
module ALU_tb;
  reg [7:0] A,B;
  reg [3:0] sel;
  wire [7:0] y;
  
  Alu_8bit dut(
    .A(A),
    .B(B),
    .sel(sel),
    .y(y)
  );
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, ALU_tb);
    $monitor("Time=%0t | A=%b B=%b sel %b|y = %b", $time, A, B, sel, y);

    //1.Addition
    //0+0=0
    sel = 4'b0000;
    A=8'd0; B=8'd0;#10;
    //Random integer addition: 241+128 = 113 (no carry, overflow)
    sel = 4'b0000;
    A=8'd241; B=8'd128;#10;
    //255+255 = 254 (overflow)
    sel =4'b0000;
    A=8'd255;B=8'd255;#10;
    
    //2.Subtraction
    //random value - 0 (255-0)
    sel = 4'b0001;
    A=8'd255;B=8'd0;#10;
    // 100-223 = 133 (85 in hex, wrapped 8 bit y, unsigned)
    sel = 4'b0001;
    A=8'd100;B=8'd223;#10;

    //3.Multiplication
    //12*10 = 120
    sel = 4'b0010;
    A=8'd12;B=8'd10;#10;
    //20*20 = 144 (400 wrapped to 8 bits)
    sel = 4'b0010;
    A=8'd20;B=8'd20;#10;

    //4.Division
    //100/5 = 20
    sel = 4'b0011;
    A=8'd100;B=8'd5;#10;
    //10/0 = x (divide by zero)
    sel = 4'b0011;
    A=8'd10;B=8'd0;#10;

    //5.Logical Shift Left
    //shift left by 1
    sel = 4'b0100;
    A=8'b10100101;B=8'd0;#10;

    //6.Logical Shift Right
    //shift right by 1
    sel = 4'b0101;
    A=8'b10100101;B=8'd0;#10;

    //7.Rotate Left
    //MSB wraps to LSB
    sel = 4'b0110;
    A=8'b10000001;B=8'd0;#10;

    //8.Rotate Right
    //LSB wraps to MSB
    sel = 4'b0111;
    A=8'b10000001;B=8'd0;#10;

    //9.Bitwise AND
    sel = 4'b1000;
    A=8'b11110001;B=8'b10000000;#10;

    //10.Bitwise OR
    sel = 4'b1001;
    A=8'b11110001;B=8'b00001110;#10;

    //11.Bitwise XOR
    sel = 4'b1010;
    A=8'b10101010;B=8'b11110000;#10;

    //12.Bitwise NAND
    sel = 4'b1011;
    A=8'b11110000;B=8'b10101010;#10;

    //13.Bitwise NOR
    sel = 4'b1100;
    A=8'b11110000;B=8'b00001111;#10;

    //14.Bitwise XNOR
    sel = 4'b1101;
    A=8'b10101010;B=8'b10101010;#10;

    //15.Greater than (A>B)
    //50>20 = 1
    sel = 4'b1110;
    A=8'd50;B=8'd20;#10;
    //20>50 = 0
    sel = 4'b1110;
    A=8'd20;B=8'd50;#10;

    //16.Zero check (A==0)
    //0==0 = 1
    sel = 4'b1111;
    A=8'd0;B=8'd99;#10;
    //5==0 = 0
    sel = 4'b1111;
    A=8'd5;B=8'd0;#10;

    //Default case
    sel = 4'bxxxx;
    A=8'd10;B=8'd20;#10;

    $finish;
  end
endmodule
