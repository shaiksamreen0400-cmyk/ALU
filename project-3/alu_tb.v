module alu_tb;

parameter WIDTH = 4;

reg [WIDTH-1:0] A;
reg [WIDTH-1:0] B;
reg [1:0] Sel;

wire [WIDTH-1:0] Y;

alu #(WIDTH) uut (
.A(A),
.B(B),
.Sel(Sel),
.Y(Y)
);

initial begin

A = 4'b0101;
B = 4'b0011;

Sel = 2'b00;
#10;

Sel = 2'b01;
#10;

Sel = 2'b10;
#10;

Sel = 2'b11;
#10;

$finish;

end

endmodule
