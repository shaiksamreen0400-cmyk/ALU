module alu #(parameter WIDTH = 4)
(
input [WIDTH-1:0] A,
input [WIDTH-1:0] B,
input [1:0] Sel,
output reg [WIDTH-1:0] Y
);

always @(*)
begin
case(Sel)

2'b00: Y = A + B;
2'b01: Y = A - B;
2'b10: Y = A & B;
2'b11: Y = A | B;

endcase
end

endmodule
