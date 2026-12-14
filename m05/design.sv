// Code your design here
module alu_8bit(
  input wire [7:0] a,
  input wire [7:0] b,
  input wire rst,
  input wire clk,
  input wire [2:0] opcode,
  output reg [7:0] y,
  output reg c_flag
);
  reg [7:0] result;
  reg carry;
  
  always@(*) begin
    c_flag = 1'b0;
    result = 8'b00000000;
    case(opcode)
      3'b000: begin
        	  {carry,result} = a + b;
                if(carry == 1'b1) begin
                  c_flag = 1'b1;
                end else begin
                  c_flag = 1'b0;
                end
              end
      3'b001: result = a - b;
      3'b010: result = a & b;
      3'b011: result = a | b;
      3'b100: result = a ^ b;
      3'b101: result = a<<1;
      3'b110: result = a>>1;
      3'b111: result = ~a;
      default: result = a + b;
    endcase
  end
  
  always@(posedge clk) begin
    if(rst)
      y <= 8'b00000000;
    else
      y <= result;
  end
  
  
endmodule
      