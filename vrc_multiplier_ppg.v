module vrc_multiplier_ppg(
    input [3:0] A,          // Multiplicand input
    input [3:0] B,          // Multiplier input
    input [7:0] conf_reg1,  // Configuration for input selection
    input [0:0] conf_reg2,  // Configuration for partial product generation
    output [15:0] partial_products // 16 partial products (4x4 matrix)
);
    wire [3:0] selected_A, selected_B;
    
    // Part-1: Input Selection using 4:1 multiplexers
    // Selection bits encoding as per Table 3:
    // 000: Zero bit, 001: First bit, 010: Second bit, 011: Third bit
    
    // Input selection for multiplicand (A)
    mux_4to1 mux_A0(.in(A), .sel(conf_reg1[1:0]), .out(selected_A[0]));
    mux_4to1 mux_A1(.in(A), .sel(conf_reg1[3:2]), .out(selected_A[1]));
    mux_4to1 mux_A2(.in(A), .sel(conf_reg1[5:4]), .out(selected_A[2]));
    mux_4to1 mux_A3(.in(A), .sel(conf_reg1[7:6]), .out(selected_A[3]));
    
    // Input selection for multiplier (B)
    mux_4to1 mux_B0(.in(B), .sel(conf_reg1[1:0]), .out(selected_B[0]));
    mux_4to1 mux_B1(.in(B), .sel(conf_reg1[3:2]), .out(selected_B[1]));
    mux_4to1 mux_B2(.in(B), .sel(conf_reg1[5:4]), .out(selected_B[2]));
    mux_4to1 mux_B3(.in(B), .sel(conf_reg1[7:6]), .out(selected_B[3]));
    
    // Part-2: Partial Product Generation using 2:1 MUXes (functioning as AND gates)
    // Generate 16 partial products using 2:1 multiplexers
    // Each 2:1 MUX acts as an AND gate: if A[i]=1, output=B[j], else output=0
    
    // Row 0 partial products
    and_using_mux pp_00(.A(selected_A[0]), .B(selected_B[0]), .enable(conf_reg2), .out(partial_products[0]));
    and_using_mux pp_01(.A(selected_A[0]), .B(selected_B[1]), .enable(conf_reg2), .out(partial_products[1]));
    and_using_mux pp_02(.A(selected_A[0]), .B(selected_B[2]), .enable(conf_reg2), .out(partial_products[2]));
    and_using_mux pp_03(.A(selected_A[0]), .B(selected_B[3]), .enable(conf_reg2), .out(partial_products[3]));
    
    // Row 1 partial products
    and_using_mux pp_10(.A(selected_A[1]), .B(selected_B[0]), .enable(conf_reg2), .out(partial_products[4]));
    and_using_mux pp_11(.A(selected_A[1]), .B(selected_B[1]), .enable(conf_reg2), .out(partial_products[5]));
    and_using_mux pp_12(.A(selected_A[1]), .B(selected_B[2]), .enable(conf_reg2), .out(partial_products[6]));
    and_using_mux pp_13(.A(selected_A[1]), .B(selected_B[3]), .enable(conf_reg2), .out(partial_products[7]));
    
    // Row 2 partial products
    and_using_mux pp_20(.A(selected_A[2]), .B(selected_B[0]), .enable(conf_reg2), .out(partial_products[8]));
    and_using_mux pp_21(.A(selected_A[2]), .B(selected_B[1]), .enable(conf_reg2), .out(partial_products[9]));
    and_using_mux pp_22(.A(selected_A[2]), .B(selected_B[2]), .enable(conf_reg2), .out(partial_products[10]));
    and_using_mux pp_23(.A(selected_A[2]), .B(selected_B[3]), .enable(conf_reg2), .out(partial_products[11]));
    
    // Row 3 partial products
    and_using_mux pp_30(.A(selected_A[3]), .B(selected_B[0]), .enable(conf_reg2), .out(partial_products[12]));
    and_using_mux pp_31(.A(selected_A[3]), .B(selected_B[1]), .enable(conf_reg2), .out(partial_products[13]));
    and_using_mux pp_32(.A(selected_A[3]), .B(selected_B[2]), .enable(conf_reg2), .out(partial_products[14]));
    and_using_mux pp_33(.A(selected_A[3]), .B(selected_B[3]), .enable(conf_reg2), .out(partial_products[15]));
    
endmodule

// 4:1 Multiplexer module
module mux_4to1(
    input [3:0] in,        // Input bits
    input [1:0] sel,       // Selection bits
    output reg out         // Output
);
    always @(*) begin
        case(sel)
            2'b00: out = in[0];  // Select first input bit
            2'b01: out = in[1];  // Select second input bit
            2'b10: out = in[2];  // Select third input bit
            2'b11: out = in[3];  // Select fourth input bit
        endcase
    end
endmodule

// 2:1 Multiplexer for AND gate implementation
module and_using_mux(
    input A,              // Select line (from multiplicand)
    input B,              // Data input (from multiplier)
    input enable,         // Enable from configuration register
    output out            // Output (partial product)
);
    // Implementation of AND using 2:1 MUX
    // When A=1, output=B; when A=0, output=0
    assign out = enable ? (A ? B : 1'b0) : 1'b0;
endmodule