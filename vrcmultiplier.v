module vrcmultiplier(
    input [3:0] A,
    input [3:0] B,
    input [7:0] conf_reg1,
    input [0:0] conf_reg2,
    output [7:0] Product
);
    wire [15:0] partial_products;

    // Step 1: Generate Partial Products
    vrc_multiplier_ppg ppg(
        .A(A),
        .B(B),
        .conf_reg1(conf_reg1),
        .conf_reg2(conf_reg2),
        .partial_products(partial_products)
    );

    // Step 2: Add Partial Products with proper shifting
    wire [7:0] row0, row1, row2, row3;
    wire [7:0] sum1, sum2, sum3;
    wire c1, c2, c3;

    // Properly shift and align the partial product rows
    assign row0 = {4'b0000, partial_products[3:0]};
    assign row1 = {3'b000, partial_products[7:4], 1'b0};
    assign row2 = {2'b00, partial_products[11:8], 2'b00};
    assign row3 = {1'b0, partial_products[15:12], 3'b000};

    // First stage: Add row 0 and shifted row 1
    wire carry1;
    adder8bit add1(
        .a(row0),
        .b(row1),
        .cin(1'b0),
        .sum(sum1),
        .cout(carry1)
    );

    // Second stage: Add result with shifted row 2
    wire carry2;
    adder8bit add2(
        .a(sum1),
        .b(row2),
        .cin(1'b0),
        .sum(sum2),
        .cout(carry2)
    );

    // Third stage: Add result with shifted row 3
    wire carry3;
    adder8bit add3(
        .a(sum2),
        .b(row3),
        .cin(1'b0),
        .sum(Product),
        .cout(carry3)
    );
endmodule

// 8-bit adder for properly handling the full multiplication width
module adder8bit(
    input [7:0] a,
    input [7:0] b,
    input cin,
    output [7:0] sum,
    output cout
);
    wire c1, c2;
    
    // Use the existing 4-bit adder twice
    vrcadder lower_nibble(
        .a(a[3:0]),
        .b(b[3:0]),
        .cin(cin),
        .sum(sum[3:0]),
        .cout(c1)
    );
    
    vrcadder upper_nibble(
        .a(a[7:4]),
        .b(b[7:4]),
        .cin(c1),
        .sum(sum[7:4]),
        .cout(cout)
    );
endmodule