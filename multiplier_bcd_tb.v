
`timescale 1ns/1ps

module multiplier_bcd_tb;

reg [7:0] A, B;
wire [15:0] P;
wire [19:0] BCD;

multiplier_bcd DUT (
    .A(A),
    .B(B),
    .P(P),
    .BCD(BCD)
);

initial begin

    $dumpfile("multiplier_bcd.vcd");
    $dumpvars(0, multiplier_bcd_tb);

    $monitor("Time=%0t A=%0d B=%0d P=%0d BCD=%05h",
             $time, A, B, P, BCD);

    A = 5;   B = 13;  #10;
    A = 10;  B = 20;  #10;
    A = 25;  B = 25;  #10;
    A = 100; B = 100; #10;
    A = 255; B = 255; #10;
    A = 0;   B = 100; #10;
    A = 100; B = 0;   #10;
    A = 1;   B = 255; #10;

    $finish;

end

endmodule
