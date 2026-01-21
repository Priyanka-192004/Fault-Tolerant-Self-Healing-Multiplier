module selfhealingmultiplier (
    input wire clk,
    input wire rst,
    input wire [3:0] multiplier,
    input wire [7:0] multiplicand,
    output wire [7:0] result
);
    // Internal wires for connecting modules
    wire [7:0] conf_reg1;
    wire [0:0] conf_reg2;
    wire [7:0] vrc_result;      // r1 from diagram
    wire [15:0] memory_result;  // r2 from diagram (full result)
    wire [7:0] memory_result_truncated;  // Lower 8 bits for comparison
    wire comparator_equal;      // r3 from diagram
    wire comparator_not_equal;  // Inverted r3
    wire error_ctrl_out;        // Error controller output
    wire [7:0] new_config;      // New configuration from CBG
    wire config_valid;          // Configuration valid signal

    // Configuration Bitstream Register
    reg [7:0] active_config;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            active_config <= 8'b11100100;  // Default configuration
        end
        else if (config_valid) begin
            active_config <= new_config;   // Use new config from CBG
        end
    end

    assign conf_reg1 = active_config;
    assign conf_reg2 = 1'b1;  // Fixed value for simplicity

    // VRC Based Multiplier
    vrcmultiplier vrc_mult (
        .A(multiplier),
        .B(multiplicand[3:0]),
        .conf_reg1(conf_reg1),
        .conf_reg2(conf_reg2),
        .Product(vrc_result)
    );

    // Memory Based Multiplier (reference model)
    memorybasedmultplier mem_mult (
        .clk(clk),
        .multiplier(multiplier),
        .multiplicand(multiplicand),
        .result(memory_result)
    );

    // Take only lower 8 bits of memory result to match VRC result width
    assign memory_result_truncated = memory_result[7:0];

    // Comparator - compare r1 (VRC result) and r2 (Memory result)
    xor_comparator comp (
        .a(vrc_result),
        .b(memory_result_truncated),
        .equal(comparator_equal)
    );

    // Generate not-equal signal
    assign comparator_not_equal = ~comparator_equal;

    // Error Controller - activates when comparator shows inequality
    error_module error_ctrl (
        .clk(clk),
        .enable(comparator_not_equal),
        .result(error_ctrl_out)
    );

    // Configuration Bitstream Generator
    configuration_bitstream_generator cbg (
        .clk(clk),
        .enable(error_ctrl_out),
        .current_config(conf_reg1),
        .new_config(new_config),
        .config_valid(config_valid)
    );

    // Final result selection based on comparator output
    assign result = comparator_equal ? vrc_result : memory_result_truncated;
endmodule