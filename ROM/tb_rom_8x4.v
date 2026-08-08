`timescale 1ns/1ps

module tb_rom_8x4;

    reg  [2:0] address;
    wire [3:0] data;

    // Instantiate ROM
    rom_8x4 DUT (
        .address(address),
        .data(data)
    );

    // Generate waveform
    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_rom_8x4);
    end

    initial begin

        $display("Address | Data");
        $display("----------------");

        address = 3'b000;
        #10;
        $display("  %b    | %b", address, data);

        address = 3'b001;
        #10;
        $display("  %b    | %b", address, data);

        address = 3'b010;
        #10;
        $display("  %b    | %b", address, data);

        address = 3'b011;
        #10;
        $display("  %b    | %b", address, data);

        address = 3'b100;
        #10;
        $display("  %b    | %b", address, data);

        address = 3'b101;
        #10;
        $display("  %b    | %b", address, data);

        address = 3'b110;
        #10;
        $display("  %b    | %b", address, data);

        address = 3'b111;
        #10;
        $display("  %b    | %b", address, data);

        $finish;

    end

endmodule