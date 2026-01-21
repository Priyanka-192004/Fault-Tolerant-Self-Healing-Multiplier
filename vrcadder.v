module vrcadder(
    input [3:0] a,    // 4-bit input a
    input [3:0] b,    // 4-bit input b
    input cin,        // Carry input
    output [3:0] sum, // 4-bit sum output
    output cout       // Carry output
);
    // Internal carry wires
    wire c1, c2, c3;
    
    // First bit adder
    full_adder_bit bit0(
        .a(a[0]),
        .b(b[0]),
        .cin(cin),
        .sum(sum[0]),
        .cout(c1)
    );
    
    // Second bit adder
    full_adder_bit bit1(
        .a(a[1]),
        .b(b[1]),
        .cin(c1),
        .sum(sum[1]),
        .cout(c2)
    );
    
    // Third bit adder
    full_adder_bit bit2(
        .a(a[2]),
        .b(b[2]),
        .cin(c2),
        .sum(sum[2]),
        .cout(c3)
    );
    
    // Fourth bit adder
    full_adder_bit bit3(
        .a(a[3]),
        .b(b[3]),
        .cin(c3),
        .sum(sum[3]),
        .cout(cout)
    );
endmodule
module full_adder_bit(
    input a, b, cin,
    output sum, cout
);
    // First, calculate a XOR b
    wire a_xor_b;
    
    pe pe_xor_ab(
        .A({1'b0, 1'b0, 1'b0, a}),
        .B({1'b0, 1'b0, 1'b0, b}),
        .sel_in1(3'b000),  // Select a[0] from A
        .sel_in2(3'b000),  // Select b[0] from B
        .sel_func(2'b00),  // Select XOR function
        .out(a_xor_b)
    );
    
    // Calculate sum = (a XOR b) XOR cin
    pe pe_sum(
        .A({1'b0, 1'b0, 1'b0, a_xor_b}),
        .B({1'b0, 1'b0, 1'b0, cin}),
        .sel_in1(3'b000),  // Select a_xor_b
        .sel_in2(3'b000),  // Select cin
        .sel_func(2'b00),  // Select XOR function
        .out(sum)
    );
    
    // Calculate (a XOR b) AND cin
    wire xor_and_cin;
    pe pe_xor_and_cin(
        .A({1'b0, 1'b0, 1'b0, a_xor_b}),
        .B({1'b0, 1'b0, 1'b0, cin}),
        .sel_in1(3'b000),  // Select a_xor_b
        .sel_in2(3'b000),  // Select cin
        .sel_func(2'b01),  // Select AND function
        .out(xor_and_cin)
    );
    
    // Calculate a AND b
    wire a_and_b;
    pe pe_a_and_b(
        .A({1'b0, 1'b0, 1'b0, a}),
        .B({1'b0, 1'b0, 1'b0, b}),
        .sel_in1(3'b000),  // Select a
        .sel_in2(3'b000),  // Select b
        .sel_func(2'b01),  // Select AND function
        .out(a_and_b)
    );
    
    // Calculate cout = (a AND b) OR ((a XOR b) AND cin)
    pe pe_cout(
        .A({1'b0, 1'b0, 1'b0, a_and_b}),
        .B({1'b0, 1'b0, 1'b0, xor_and_cin}),
        .sel_in1(3'b000),  // Select a_and_b
        .sel_in2(3'b000),  // Select xor_and_cin
        .sel_func(2'b10),  // Select OR function
        .out(cout)
    );
endmodule
module pe(
    input [3:0] A,           // First input set (A0-A3)
    input [3:0] B,           // Second input set (B0-B3)
    input [2:0] sel_in1,     // 3 selection bits for first input
    input [2:0] sel_in2,     // 3 selection bits for second input 
    input [1:0] sel_func,    // 2 selection bits for function (from Table 1)
    output reg out           // Output of the programmable element
);
    // Internal wires
    wire in1, in2;
    wire xor_out, and_out, or_out;
    
    // 5:1 MUX for first input selection (implemented as 4:1 + 2:1)
    reg mux1_out;
    always @(*) begin
        case(sel_in1[1:0])
            2'b00: mux1_out = A[0];
            2'b01: mux1_out = A[1];
            2'b10: mux1_out = A[2];
            2'b11: mux1_out = A[3];
        endcase
    end
    assign in1 = (sel_in1[2]) ? 1'b0 : mux1_out; // External wire when sel_in1[2]=1
    
    // 5:1 MUX for second input selection
    reg mux2_out;
    always @(*) begin
        case(sel_in2[1:0])
            2'b00: mux2_out = B[0];
            2'b01: mux2_out = B[1];
            2'b10: mux2_out = B[2];
            2'b11: mux2_out = B[3];
        endcase
    end
    assign in2 = (sel_in2[2]) ? 1'b0 : mux2_out; // External wire when sel_in2[2]=1
    
    // Logic functions
    assign xor_out = in1 ^ in2;  // XOR operation
    assign and_out = in1 & in2;  // AND operation  
    assign or_out = in1 | in2;   // OR operation
    
    // Function selection MUX
    always @(*) begin
        case(sel_func)
            2'b00: out = xor_out;  // XOR (from Table 1)
            2'b01: out = and_out;  // AND (from Table 1)
            2'b10: out = or_out;   // OR (from Table 1)
            default: out = 1'b0;
        endcase
    end
endmodule