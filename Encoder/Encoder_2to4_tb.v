`timescale 1ns/1ps

module encoder_4to2_tb;

reg [3:0] D;

wire [1:0] Y;
wire Valid;

// Instantiate Encoder
encoder_4to2 uut (
    .D(D),
    .Y(Y),
    .Valid(Valid)
);

initial begin

    $display("------------------------------------");
    $display("          4-to-2 ENCODER");
    $display("------------------------------------");
    $display(" D3 D2 D1 D0 | Y1 Y0 | Valid");
    $display("------------------------------------");

    // Input D0 active
    D = 4'b0001;
    #10;
    $display("  %b  |  %b  |   %b", D, Y, Valid);

    // Input D1 active
    D = 4'b0010;
    #10;
    $display("  %b  |  %b  |   %b", D, Y, Valid);

    // Input D2 active
    D = 4'b0100;
    #10;
    $display("  %b  |  %b  |   %b", D, Y, Valid);

    // Input D3 active
    D = 4'b1000;
    #10;
    $display("  %b  |  %b  |   %b", D, Y, Valid);

    // Invalid input
    D = 4'b0000;
    #10;
    $display("  %b  |  %b  |   %b", D, Y, Valid);

    $display("------------------------------------");

    $finish;

end

endmodule