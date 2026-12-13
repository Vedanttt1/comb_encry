module mix_columns_4 (data_in, data_out);

input  [127:0] data_in;
output [127:0] data_out;

// =====================
// Split bytes
// =====================
wire [7:0] b0  = data_in[127:120];
wire [7:0] b1  = data_in[119:112];
wire [7:0] b2  = data_in[111:104];
wire [7:0] b3  = data_in[103:96];

wire [7:0] b4  = data_in[95:88];
wire [7:0] b5  = data_in[87:80];
wire [7:0] b6  = data_in[79:72];
wire [7:0] b7  = data_in[71:64];

wire [7:0] b8  = data_in[63:56];
wire [7:0] b9  = data_in[55:48];
wire [7:0] b10 = data_in[47:40];
wire [7:0] b11 = data_in[39:32];

wire [7:0] b12 = data_in[31:24];
wire [7:0] b13 = data_in[23:16];
wire [7:0] b14 = data_in[15:8];
wire [7:0] b15 = data_in[7:0];

// =====================
// Multiply by 2
// =====================
wire [7:0] m2_b0  = (b0<<1)  ^ (8'h1b & {8{b0[7]}});
wire [7:0] m2_b1  = (b1<<1)  ^ (8'h1b & {8{b1[7]}});
wire [7:0] m2_b2  = (b2<<1)  ^ (8'h1b & {8{b2[7]}});
wire [7:0] m2_b3  = (b3<<1)  ^ (8'h1b & {8{b3[7]}});

wire [7:0] m2_b4  = (b4<<1)  ^ (8'h1b & {8{b4[7]}});
wire [7:0] m2_b5  = (b5<<1)  ^ (8'h1b & {8{b5[7]}});
wire [7:0] m2_b6  = (b6<<1)  ^ (8'h1b & {8{b6[7]}});
wire [7:0] m2_b7  = (b7<<1)  ^ (8'h1b & {8{b7[7]}});

wire [7:0] m2_b8  = (b8<<1)  ^ (8'h1b & {8{b8[7]}});
wire [7:0] m2_b9  = (b9<<1)  ^ (8'h1b & {8{b9[7]}});
wire [7:0] m2_b10 = (b10<<1) ^ (8'h1b & {8{b10[7]}});
wire [7:0] m2_b11 = (b11<<1) ^ (8'h1b & {8{b11[7]}});

wire [7:0] m2_b12 = (b12<<1) ^ (8'h1b & {8{b12[7]}});
wire [7:0] m2_b13 = (b13<<1) ^ (8'h1b & {8{b13[7]}});
wire [7:0] m2_b14 = (b14<<1) ^ (8'h1b & {8{b14[7]}});
wire [7:0] m2_b15 = (b15<<1) ^ (8'h1b & {8{b15[7]}});

// =====================
// Multiply by 3 = 2x ^ x
// =====================
wire [7:0] m3_b0  = m2_b0  ^ b0;
wire [7:0] m3_b1  = m2_b1  ^ b1;
wire [7:0] m3_b2  = m2_b2  ^ b2;
wire [7:0] m3_b3  = m2_b3  ^ b3;

wire [7:0] m3_b4  = m2_b4  ^ b4;
wire [7:0] m3_b5  = m2_b5  ^ b5;
wire [7:0] m3_b6  = m2_b6  ^ b6;
wire [7:0] m3_b7  = m2_b7  ^ b7;

wire [7:0] m3_b8  = m2_b8  ^ b8;
wire [7:0] m3_b9  = m2_b9  ^ b9;
wire [7:0] m3_b10 = m2_b10 ^ b10;
wire [7:0] m3_b11 = m2_b11 ^ b11;

wire [7:0] m3_b12 = m2_b12 ^ b12;
wire [7:0] m3_b13 = m2_b13 ^ b13;
wire [7:0] m3_b14 = m2_b14 ^ b14;
wire [7:0] m3_b15 = m2_b15 ^ b15;

// =====================
// COLUMN 0
// =====================
wire [7:0] o0 = m2_b0 ^ m3_b1 ^ b2 ^ b3;
wire [7:0] o1 = b0 ^ m2_b1 ^ m3_b2 ^ b3;
wire [7:0] o2 = b0 ^ b1 ^ m2_b2 ^ m3_b3;
wire [7:0] o3 = m3_b0 ^ b1 ^ b2 ^ m2_b3;

// COLUMN 1
wire [7:0] o4 = m2_b4 ^ m3_b5 ^ b6 ^ b7;
wire [7:0] o5 = b4 ^ m2_b5 ^ m3_b6 ^ b7;
wire [7:0] o6 = b4 ^ b5 ^ m2_b6 ^ m3_b7;
wire [7:0] o7 = m3_b4 ^ b5 ^ b6 ^ m2_b7;

// COLUMN 2
wire [7:0] o8  = m2_b8 ^ m3_b9 ^ b10 ^ b11;
wire [7:0] o9  = b8 ^ m2_b9 ^ m3_b10 ^ b11;
wire [7:0] o10 = b8 ^ b9 ^ m2_b10 ^ m3_b11;
wire [7:0] o11 = m3_b8 ^ b9 ^ b10 ^ m2_b11;

// COLUMN 3
wire [7:0] o12 = m2_b12 ^ m3_b13 ^ b14 ^ b15;
wire [7:0] o13 = b12 ^ m2_b13 ^ m3_b14 ^ b15;
wire [7:0] o14 = b12 ^ b13 ^ m2_b14 ^ m3_b15;
wire [7:0] o15 = m3_b12 ^ b13 ^ b14 ^ m2_b15;


assign data_out = {
    o0,o1,o2,o3,
    o4,o5,o6,o7,
    o8,o9,o10,o11,
    o12,o13,o14,o15
};

endmodule