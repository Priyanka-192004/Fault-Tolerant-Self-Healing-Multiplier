// XOR comparator module
module xor_comparator (
    input wire [7:0] a,
    input wire [7:0] b,
    output wire equal
);
    wire [7:0] xor_out;
    assign xor_out = a ^ b;
    assign equal = (xor_out == 8'b00000000);
endmodule