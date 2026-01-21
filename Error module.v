// Error module
module error_module (
    input wire clk,
    input wire enable,
    output reg result
);
    always @(posedge clk) begin
        if (enable)
            result <= 1;
        else
            result <= 0;
    end
endmodule