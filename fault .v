module fault (
    input wire clk,
    input wire rst,
    input wire [3:0] multiplier,
    input wire [7:0] multiplicand,
    input wire [7:0] fault_mask,   // Mask indicating which bits to force
    input wire [7:0] fault_value,  // Values to apply where mask is active
    output wire [7:0] result,
    
    // Monitoring outputs for testbench
    output wire [7:0] vrc_result_out,
    output wire [7:0] memory_result_out,
    output wire [7:0] active_config_out,
    output wire error_detected,
    output wire healing_active
);
    // Internal wires
    wire [7:0] conf_reg1;
    wire [0:0] conf_reg2;
    wire [7:0] vrc_result;
    wire [15:0] memory_result;
    wire [7:0] memory_result_truncated;
    wire comparator_equal;
    wire comparator_not_equal;
    wire error_ctrl_out;
    wire [7:0] new_config;
    wire config_valid;

    // Configuration Bitstream Register
    reg [7:0] active_config;
    wire [7:0] applied_config;

    // Apply fault mask to configuration - This is where stuck-at faults are injected
    assign applied_config = (active_config & ~fault_mask) | (fault_value & fault_mask);

    // Monitor outputs
    assign active_config_out = active_config;
    assign vrc_result_out = vrc_result;
    assign memory_result_out = memory_result_truncated;
    assign error_detected = comparator_not_equal;
    assign healing_active = error_ctrl_out;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            active_config <= 8'b11100100;  // Default configuration
        end
        else if (config_valid) begin
            active_config <= new_config;   // Use new config from CBG
        end
    end

    assign conf_reg1 = applied_config;  // Use fault-injected config
    assign conf_reg2 = 1'b1;            // Fixed value for simplicity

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

    // Comparator
    xor_comparator comp (
        .a(vrc_result),
        .b(memory_result_truncated),
        .equal(comparator_equal)
    );

    // Generate not-equal signal
    assign comparator_not_equal = ~comparator_equal;

    // Error Controller
    error_module error_ctrl (
        .clk(clk),
        .enable(comparator_not_equal),
        .result(error_ctrl_out)
    );

    // Configuration Bitstream Generator
    configuration_bitstream_generator cbg (
        .clk(clk),
        .enable(error_ctrl_out),
        .current_config(active_config),
        .new_config(new_config),
        .config_valid(config_valid)
    );

    // Final result selection based on comparator output
    assign result = comparator_equal ? vrc_result : memory_result_truncated;
endmodule