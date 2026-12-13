module ALU_8bit(
  input [7:0] A,
  input [7:0] B,
  input [3:0] sel,
  output reg [7:0] y
);
  always @(*)
   begin
     case(sel)
      4'b0000: y = A+B;
      4'b0001: y = A-B;
      4'b0010: y = A*B;
      4'b0011: y = A/B;
      4'b0100: y = A<<1;
      4'b0101: y = A>>1;
      4'b0110: y = {A[6:0],A[7]};
      4'b0111: y = {A[0],A[7:1]};
      4'b1000: y = A&B;
      4'b1001: y = A|B;
      4'b1010: y = A^B;
      4'b1011: y = ~(A&B);
      4'b1100: y = ~(A|B);
      4'b1101: y = ~(A^B);
      4'b1110: y = (A>B)? 8'd1:8'd0;
      4'b1111: y = (A==0)? 8'd1:8'd0;
      default: y = 8'bX;
     endcase
   end
endmodule
