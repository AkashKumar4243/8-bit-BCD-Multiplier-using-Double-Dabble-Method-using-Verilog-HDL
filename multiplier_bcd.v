module multiplier (
    input [7:0] A, B,
    output reg [15:0] P
);

integer i;

always @(*) begin
    P = 0;

    for (i = 0; i < 8; i = i + 1) begin
        if (B[i] == 1'b1)
            P = P + ({8'b0, A} << i);
    end
end

endmodule


// 2. Binary-to-BCD Converter
// Double Dabble Algorithm

module double_dabble (
    input [15:0] binary,
    output reg [19:0] bcd
);

integer i;

always @(*) begin
    bcd = 20'b0;

    for (i = 15; i >= 0; i = i - 1) begin

        if (bcd[3:0] >= 5)
            bcd[3:0] = bcd[3:0] + 3;

        if (bcd[7:4] >= 5)
            bcd[7:4] = bcd[7:4] + 3;

        if (bcd[11:8] >= 5)
            bcd[11:8] = bcd[11:8] + 3;

        if (bcd[15:12] >= 5)
            bcd[15:12] = bcd[15:12] + 3;

        if (bcd[19:16] >= 5)
            bcd[19:16] = bcd[19:16] + 3;

        bcd = {bcd[18:0], binary[i]};
    end
end

endmodule


// 3. Top-Level Module

module multiplier_bcd (
    input [7:0] A, B,
    output [15:0] P,
    output [19:0] BCD
);

multiplier M1 (
    .A(A),
    .B(B),
    .P(P)
);

double_dabble D1 (
    .binary(P),
    .bcd(BCD)
);

endmodule
