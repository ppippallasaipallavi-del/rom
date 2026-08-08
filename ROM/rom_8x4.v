// 8 x 4 ROM
// 8 memory locations
// 4-bit data at each location

module rom_8x4 (
    input  [2:0] address,
    output reg  [3:0] data
);

    always @(*) begin
        case (address)

            3'b000: data = 4'b1010;
            3'b001: data = 4'b0101;
            3'b010: data = 4'b1100;
            3'b011: data = 4'b0011;
            3'b100: data = 4'b1001;
            3'b101: data = 4'b0110;
            3'b110: data = 4'b1111;
            3'b111: data = 4'b0000;

            default: data = 4'b0000;

        endcase
    end

endmodule