module key_expansion_6 (
    input  [127:0] key,

    output [127:0] round_key0,
    output [127:0] round_key1,
    output [127:0] round_key2,
    output [127:0] round_key3,
    output [127:0] round_key4,
    output [127:0] round_key5,
    output [127:0] round_key6,
    output [127:0] round_key7,
    output [127:0] round_key8,
    output [127:0] round_key9,
    output [127:0] round_key10
);

/* =========================================================
   ROUND KEY 0
========================================================= */

assign round_key0 = key;

/* =========================================================
   SPLIT ORIGINAL KEY
========================================================= */

wire [31:0] w0 = key[127:96];
wire [31:0] w1 = key[95:64];
wire [31:0] w2 = key[63:32];
wire [31:0] w3 = key[31:0];

/* =========================================================
   ROUND 1
========================================================= */

wire [31:0] rot1;
assign rot1 = {w3[23:0], w3[31:24]};

wire [7:0] r1b0 = rot1[31:24];
wire [7:0] r1b1 = rot1[23:16];
wire [7:0] r1b2 = rot1[15:8];
wire [7:0] r1b3 = rot1[7:0];

wire [7:0] r1s0, r1s1, r1s2, r1s3;

sbox s1_0(r1b0, r1s0);
sbox s1_1(r1b1, r1s1);
sbox s1_2(r1b2, r1s2);
sbox s1_3(r1b3, r1s3);

wire [31:0] temp1;

assign temp1 = {r1s0,r1s1,r1s2,r1s3} ^ 32'h01000000;

wire [31:0] r1w0 = w0 ^ temp1;
wire [31:0] r1w1 = w1 ^ r1w0;
wire [31:0] r1w2 = w2 ^ r1w1;
wire [31:0] r1w3 = w3 ^ r1w2;

assign round_key1 = {r1w0,r1w1,r1w2,r1w3};

/* =========================================================
   ROUND 2
========================================================= */

wire [31:0] rot2;
assign rot2 = {r1w3[23:0], r1w3[31:24]};

wire [7:0] r2b0 = rot2[31:24];
wire [7:0] r2b1 = rot2[23:16];
wire [7:0] r2b2 = rot2[15:8];
wire [7:0] r2b3 = rot2[7:0];

wire [7:0] r2s0, r2s1, r2s2, r2s3;

sbox s2_0(r2b0, r2s0);
sbox s2_1(r2b1, r2s1);
sbox s2_2(r2b2, r2s2);
sbox s2_3(r2b3, r2s3);

wire [31:0] temp2;

assign temp2 = {r2s0,r2s1,r2s2,r2s3} ^ 32'h02000000;

wire [31:0] r2w0 = r1w0 ^ temp2;
wire [31:0] r2w1 = r1w1 ^ r2w0;
wire [31:0] r2w2 = r1w2 ^ r2w1;
wire [31:0] r2w3 = r1w3 ^ r2w2;

assign round_key2 = {r2w0,r2w1,r2w2,r2w3};

/* =========================================================
   ROUND 3
========================================================= */

wire [31:0] rot3;
assign rot3 = {r2w3[23:0], r2w3[31:24]};

wire [7:0] r3b0 = rot3[31:24];
wire [7:0] r3b1 = rot3[23:16];
wire [7:0] r3b2 = rot3[15:8];
wire [7:0] r3b3 = rot3[7:0];

wire [7:0] r3s0, r3s1, r3s2, r3s3;

sbox s3_0(r3b0, r3s0);
sbox s3_1(r3b1, r3s1);
sbox s3_2(r3b2, r3s2);
sbox s3_3(r3b3, r3s3);

wire [31:0] temp3;

assign temp3 = {r3s0,r3s1,r3s2,r3s3} ^ 32'h04000000;

wire [31:0] r3w0 = r2w0 ^ temp3;
wire [31:0] r3w1 = r2w1 ^ r3w0;
wire [31:0] r3w2 = r2w2 ^ r3w1;
wire [31:0] r3w3 = r2w3 ^ r3w2;

assign round_key3 = {r3w0,r3w1,r3w2,r3w3};

/* =========================================================
   ROUND 4
========================================================= */

wire [31:0] rot4;
assign rot4 = {r3w3[23:0], r3w3[31:24]};

wire [7:0] r4b0 = rot4[31:24];
wire [7:0] r4b1 = rot4[23:16];
wire [7:0] r4b2 = rot4[15:8];
wire [7:0] r4b3 = rot4[7:0];

wire [7:0] r4s0, r4s1, r4s2, r4s3;

sbox s4_0(r4b0, r4s0);
sbox s4_1(r4b1, r4s1);
sbox s4_2(r4b2, r4s2);
sbox s4_3(r4b3, r4s3);

wire [31:0] temp4;

assign temp4 = {r4s0,r4s1,r4s2,r4s3} ^ 32'h08000000;

wire [31:0] r4w0 = r3w0 ^ temp4;
wire [31:0] r4w1 = r3w1 ^ r4w0;
wire [31:0] r4w2 = r3w2 ^ r4w1;
wire [31:0] r4w3 = r3w3 ^ r4w2;

assign round_key4 = {r4w0,r4w1,r4w2,r4w3};

/* =========================================================
   ROUND 5
========================================================= */

wire [31:0] rot5;
assign rot5 = {r4w3[23:0], r4w3[31:24]};

wire [7:0] r5b0 = rot5[31:24];
wire [7:0] r5b1 = rot5[23:16];
wire [7:0] r5b2 = rot5[15:8];
wire [7:0] r5b3 = rot5[7:0];

wire [7:0] r5s0, r5s1, r5s2, r5s3;

sbox s5_0(r5b0, r5s0);
sbox s5_1(r5b1, r5s1);
sbox s5_2(r5b2, r5s2);
sbox s5_3(r5b3, r5s3);

wire [31:0] temp5;

assign temp5 = {r5s0,r5s1,r5s2,r5s3} ^ 32'h10000000;

wire [31:0] r5w0 = r4w0 ^ temp5;
wire [31:0] r5w1 = r4w1 ^ r5w0;
wire [31:0] r5w2 = r4w2 ^ r5w1;
wire [31:0] r5w3 = r4w3 ^ r5w2;

assign round_key5 = {r5w0,r5w1,r5w2,r5w3};

/* =========================================================
   ROUND 6
========================================================= */

wire [31:0] rot6;
assign rot6 = {r5w3[23:0], r5w3[31:24]};

wire [7:0] r6b0 = rot6[31:24];
wire [7:0] r6b1 = rot6[23:16];
wire [7:0] r6b2 = rot6[15:8];
wire [7:0] r6b3 = rot6[7:0];

wire [7:0] r6s0, r6s1, r6s2, r6s3;

sbox s6_0(r6b0, r6s0);
sbox s6_1(r6b1, r6s1);
sbox s6_2(r6b2, r6s2);
sbox s6_3(r6b3, r6s3);

wire [31:0] temp6;

assign temp6 = {r6s0,r6s1,r6s2,r6s3} ^ 32'h20000000;

wire [31:0] r6w0 = r5w0 ^ temp6;
wire [31:0] r6w1 = r5w1 ^ r6w0;
wire [31:0] r6w2 = r5w2 ^ r6w1;
wire [31:0] r6w3 = r5w3 ^ r6w2;

assign round_key6 = {r6w0,r6w1,r6w2,r6w3};

/* =========================================================
   ROUND 7
========================================================= */

wire [31:0] rot7;
assign rot7 = {r6w3[23:0], r6w3[31:24]};

wire [7:0] r7b0 = rot7[31:24];
wire [7:0] r7b1 = rot7[23:16];
wire [7:0] r7b2 = rot7[15:8];
wire [7:0] r7b3 = rot7[7:0];

wire [7:0] r7s0, r7s1, r7s2, r7s3;

sbox s7_0(r7b0, r7s0);
sbox s7_1(r7b1, r7s1);
sbox s7_2(r7b2, r7s2);
sbox s7_3(r7b3, r7s3);

wire [31:0] temp7;

assign temp7 = {r7s0,r7s1,r7s2,r7s3} ^ 32'h40000000;

wire [31:0] r7w0 = r6w0 ^ temp7;
wire [31:0] r7w1 = r6w1 ^ r7w0;
wire [31:0] r7w2 = r6w2 ^ r7w1;
wire [31:0] r7w3 = r6w3 ^ r7w2;

assign round_key7 = {r7w0,r7w1,r7w2,r7w3};

/* =========================================================
   ROUND 8
========================================================= */

wire [31:0] rot8;
assign rot8 = {r7w3[23:0], r7w3[31:24]};

wire [7:0] r8b0 = rot8[31:24];
wire [7:0] r8b1 = rot8[23:16];
wire [7:0] r8b2 = rot8[15:8];
wire [7:0] r8b3 = rot8[7:0];

wire [7:0] r8s0, r8s1, r8s2, r8s3;

sbox s8_0(r8b0, r8s0);
sbox s8_1(r8b1, r8s1);
sbox s8_2(r8b2, r8s2);
sbox s8_3(r8b3, r8s3);

wire [31:0] temp8;

assign temp8 = {r8s0,r8s1,r8s2,r8s3} ^ 32'h80000000;

wire [31:0] r8w0 = r7w0 ^ temp8;
wire [31:0] r8w1 = r7w1 ^ r8w0;
wire [31:0] r8w2 = r7w2 ^ r8w1;
wire [31:0] r8w3 = r7w3 ^ r8w2;

assign round_key8 = {r8w0,r8w1,r8w2,r8w3};

/* =========================================================
   ROUND 9
========================================================= */

wire [31:0] rot9;
assign rot9 = {r8w3[23:0], r8w3[31:24]};

wire [7:0] r9b0 = rot9[31:24];
wire [7:0] r9b1 = rot9[23:16];
wire [7:0] r9b2 = rot9[15:8];
wire [7:0] r9b3 = rot9[7:0];

wire [7:0] r9s0, r9s1, r9s2, r9s3;

sbox s9_0(r9b0, r9s0);
sbox s9_1(r9b1, r9s1);
sbox s9_2(r9b2, r9s2);
sbox s9_3(r9b3, r9s3);

wire [31:0] temp9;

assign temp9 = {r9s0,r9s1,r9s2,r9s3} ^ 32'h1B000000;

wire [31:0] r9w0 = r8w0 ^ temp9;
wire [31:0] r9w1 = r8w1 ^ r9w0;
wire [31:0] r9w2 = r8w2 ^ r9w1;
wire [31:0] r9w3 = r8w3 ^ r9w2;

assign round_key9 = {r9w0,r9w1,r9w2,r9w3};

/* =========================================================
   ROUND 10
========================================================= */

wire [31:0] rot10;
assign rot10 = {r9w3[23:0], r9w3[31:24]};

wire [7:0] r10b0 = rot10[31:24];
wire [7:0] r10b1 = rot10[23:16];
wire [7:0] r10b2 = rot10[15:8];
wire [7:0] r10b3 = rot10[7:0];

wire [7:0] r10s0, r10s1, r10s2, r10s3;

sbox s10_0(r10b0, r10s0);
sbox s10_1(r10b1, r10s1);
sbox s10_2(r10b2, r10s2);
sbox s10_3(r10b3, r10s3);

wire [31:0] temp10;

assign temp10 = {r10s0,r10s1,r10s2,r10s3} ^ 32'h36000000;

wire [31:0] r10w0 = r9w0 ^ temp10;
wire [31:0] r10w1 = r9w1 ^ r10w0;
wire [31:0] r10w2 = r9w2 ^ r10w1;
wire [31:0] r10w3 = r9w3 ^ r10w2;

assign round_key10 = {r10w0,r10w1,r10w2,r10w3};

endmodule