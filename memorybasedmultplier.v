module memorybasedmultplier(
    input clk,
    input [3:0] multiplier, // 4-bit to select 0-15
    input [7:0] multiplicand,
    output reg [15:0] result
);

// ROMs for storing multiplication tables
wire [15:0] rom0_data;
wire [15:0] rom1_data;
wire [15:0] rom2_data;
wire [15:0] rom3_data;
wire [15:0] rom4_data;
wire [15:0] rom5_data;
wire [15:0] rom6_data;
wire [15:0] rom7_data;
wire [15:0] rom8_data;
wire [15:0] rom9_data;
wire [15:0] rom10_data;
wire [15:0] rom11_data;
wire [15:0] rom12_data;
wire [15:0] rom13_data;
wire [15:0] rom14_data;
wire [15:0] rom15_data;


// ROM modules
ROM_0x8 ROM_0(
    .address(multiplicand),
    .data(rom0_data)
);
ROM_1x8 ROM_1(
    .address(multiplicand),
    .data(rom1_data)
);
ROM_2x8 ROM_2(
    .address(multiplicand),
    .data(rom2_data)
);

ROM_3x8 ROM_3(
    .address(multiplicand),
    .data(rom3_data)
);
ROM_4x8 ROM_4(
    .address(multiplicand),
    .data(rom4_data)
);
ROM_5x8 ROM_5(
	.address(multiplicand), 
	.data(rom5_data)
);
ROM_6x8 ROM_6(
	.address(multiplicand), 
	.data(rom6_data)
);
ROM_7x8 ROM_7(
	.address(multiplicand), 
	.data(rom7_data)
);
ROM_8x8 ROM_8(
	.address(multiplicand),
	.data(rom8_data)
	);
ROM_9x8 ROM_9(
	.address(multiplicand),
	.data(rom9_data)
);
ROM_10x8 ROM_10(
	.address(multiplicand),
	.data(rom10_data)
);
ROM_11x8 ROM_11(
	.address(multiplicand),
	.data(rom11_data)
);
ROM_12x8 ROM_12(
	.address(multiplicand),
	.data(rom12_data)
);
ROM_13x8 ROM_13(
	.address(multiplicand),
	.data(rom13_data)
);
ROM_14x8 ROM_14(
	.address(multiplicand),
	.data(rom14_data)
);
ROM_15x8 ROM_15(
	.address(multiplicand),
	.data(rom15_data)
);

// Process to select the ROM based on the multiplier
always @(posedge clk) begin
    if (multiplier == 4'b0000) begin // Assuming "10" for multiplier 2
        result <= rom0_data;
    end else if (multiplier == 4'b0001) begin // Assuming "11" for multiplier 3
        result <= rom1_data;
	 end else if (multiplier == 4'b0010) begin // Assuming "11" for multiplier 3
        result <= rom2_data;
    end else if (multiplier == 4'b0011) begin // Assuming "11" for multiplier 3
        result <= rom3_data;
    end else if (multiplier == 4'b0100) begin // Assuming "11" for multiplier 3
        result <= rom4_data;
    end else if (multiplier == 4'b0101) begin // Assuming "11" for multiplier 3
        result <= rom5_data;
    end else if (multiplier == 4'b0110) begin // Assuming "11" for multiplier 3
        result <= rom6_data;
    end else if (multiplier == 4'b0111) begin // Assuming "11" for multiplier 3
        result <= rom7_data;
    end else if (multiplier == 4'b1000) begin // Assuming "11" for multiplier 3
        result <= rom8_data;
    end else if (multiplier == 4'b1001) begin // Assuming "11" for multiplier 3
        result <= rom9_data;
    end else if (multiplier == 4'b1010) begin // Assuming "11" for multiplier 3
        result <= rom10_data;
    end else if (multiplier == 4'b1011) begin // Assuming "11" for multiplier 3
        result <= rom11_data;
    end else if (multiplier == 4'b1100) begin // Assuming "11" for multiplier 3
        result <= rom12_data;
    end else if (multiplier == 4'b1101) begin // Assuming "11" for multiplier 3
        result <= rom13_data;
    end else if (multiplier == 4'b1110) begin // Assuming "11" for multiplier 3
        result <= rom14_data;
    end else if (multiplier == 4'b1111) begin // Assuming "11" for multiplier 3
        result <= rom15_data;
    end else begin
        result <= 16'b0; // Default to zero if multiplier is not 2 or 3
    end
end

endmodule
module ROM_0x8(
    input [7:0] address,
    output reg [15:0] data // Output as reg
);

// Initialize the ROM with the multiplication table for 2 using $readmemh
reg [15:0] rom_data[0:255];

initial begin
    $readmemh("rom_0.hex", rom_data); // Use .hex file here instead of .mif file.
end

always @(address) begin
    data = rom_data[address];
end

endmodule
module ROM_1x8(
    input [7:0] address,
    output reg [15:0] data // Output as reg
);

// Initialize the ROM with the multiplication table for 2 using $readmemh
reg [15:0] rom_data[0:255];

initial begin
    $readmemh("rom_1.hex", rom_data); // Use .hex file here instead of .mif file.
end

always @(address) begin
    data = rom_data[address];
end

endmodule

// Example ROM module for multiplier 2
module ROM_2x8(
    input [7:0] address,
    output reg [15:0] data // Output as reg
);

// Initialize the ROM with the multiplication table for 2 using $readmemh
reg [15:0] rom_data[0:255];

initial begin
    $readmemh("rom_2.hex", rom_data); // Use .hex file here instead of .mif file.
end

always @(address) begin
    data = rom_data[address];
end

endmodule

// Example ROM module for multiplier 3
module ROM_3x8(
    input [7:0] address,
    output reg [15:0] data // Output as reg
);

// Initialize the ROM with the multiplication table for 3 using $readmemh
reg [15:0] rom_data[0:255];

initial begin
    $readmemh("rom_3.hex", rom_data); // Use .hex file here instead of .mif file.
end

always @(address) begin
    data = rom_data[address];
end

endmodule
module ROM_4x8(
    input [7:0] address,
    output reg [15:0] data // Output as reg
);

// Initialize the ROM with the multiplication table for 2 using $readmemh
reg [15:0] rom_data[0:255];

initial begin
    $readmemh("rom_4.hex", rom_data); // Use .hex file here instead of .mif file.
end

always @(address) begin
    data = rom_data[address];
end

endmodule
module ROM_5x8(
    input [7:0] address,
    output reg [15:0] data // Output as reg
);

// Initialize the ROM with the multiplication table for 2 using $readmemh
reg [15:0] rom_data[0:255];

initial begin
    $readmemh("rom_5.hex", rom_data); // Use .hex file here instead of .mif file.
end

always @(address) begin
    data = rom_data[address];
end

endmodule
module ROM_6x8(
    input [7:0] address,
    output reg [15:0] data // Output as reg
);

// Initialize the ROM with the multiplication table for 2 using $readmemh
reg [15:0] rom_data[0:255];

initial begin
    $readmemh("rom_6.hex", rom_data); // Use .hex file here instead of .mif file.
end

always @(address) begin
    data = rom_data[address];
end

endmodule
module ROM_7x8(
    input [7:0] address,
    output reg [15:0] data // Output as reg
);

// Initialize the ROM with the multiplication table for 2 using $readmemh
reg [15:0] rom_data[0:255];

initial begin
    $readmemh("rom_7.hex", rom_data); // Use .hex file here instead of .mif file.
end

always @(address) begin
    data = rom_data[address];
end

endmodule
module ROM_8x8(
    input [7:0] address,
    output reg [15:0] data // Output as reg
);

// Initialize the ROM with the multiplication table for 2 using $readmemh
reg [15:0] rom_data[0:255];

initial begin
    $readmemh("rom_8.hex", rom_data); // Use .hex file here instead of .mif file.
end

always @(address) begin
    data = rom_data[address];
end

endmodule
module ROM_9x8(
    input [7:0] address,
    output reg [15:0] data // Output as reg
);

// Initialize the ROM with the multiplication table for 2 using $readmemh
reg [15:0] rom_data[0:255];

initial begin
    $readmemh("rom_9.hex", rom_data); // Use .hex file here instead of .mif file.
end

always @(address) begin
    data = rom_data[address];
end

endmodule
module ROM_10x8(
    input [7:0] address,
    output reg [15:0] data // Output as reg
);

// Initialize the ROM with the multiplication table for 2 using $readmemh
reg [15:0] rom_data[0:255];

initial begin
    $readmemh("rom_10.hex", rom_data); // Use .hex file here instead of .mif file.
end

always @(address) begin
    data = rom_data[address];
end

endmodule
module ROM_11x8(
    input [7:0] address,
    output reg [15:0] data // Output as reg
);

// Initialize the ROM with the multiplication table for 2 using $readmemh
reg [15:0] rom_data[0:255];

initial begin
    $readmemh("rom_11.hex", rom_data); // Use .hex file here instead of .mif file.
end

always @(address) begin
    data = rom_data[address];
end

endmodule
module ROM_12x8(
    input [7:0] address,
    output reg [15:0] data // Output as reg
);

// Initialize the ROM with the multiplication table for 2 using $readmemh
reg [15:0] rom_data[0:255];

initial begin
    $readmemh("rom_12.hex", rom_data); // Use .hex file here instead of .mif file.
end

always @(address) begin
    data = rom_data[address];
end

endmodule
module ROM_13x8(
    input [7:0] address,
    output reg [15:0] data // Output as reg
);

// Initialize the ROM with the multiplication table for 2 using $readmemh
reg [15:0] rom_data[0:255];

initial begin
    $readmemh("rom_13.hex", rom_data); // Use .hex file here instead of .mif file.
end

always @(address) begin
    data = rom_data[address];
end

endmodule
module ROM_14x8(
    input [7:0] address,
    output reg [15:0] data // Output as reg
);

// Initialize the ROM with the multiplication table for 2 using $readmemh
reg [15:0] rom_data[0:255];

initial begin
    $readmemh("rom_14.hex", rom_data); // Use .hex file here instead of .mif file.
end

always @(address) begin
    data = rom_data[address];
end

endmodule
module ROM_15x8(
    input [7:0] address,
    output reg [15:0] data // Output as reg
);

// Initialize the ROM with the multiplication table for 2 using $readmemh
reg [15:0] rom_data[0:255];

initial begin
    $readmemh("rom_15.hex", rom_data); // Use .hex file here instead of .mif file.
end

always @(address) begin
    data = rom_data[address];
end

endmodule