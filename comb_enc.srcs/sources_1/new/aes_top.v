module aes_top (
    input  [127:0] data_in,
    input  [127:0] key,
    output [127:0] data_out
);

// ---------------- ROUND KEYS ----------------
wire [127:0] round_key0;
wire [127:0] round_key1;
wire [127:0] round_key2;
wire [127:0] round_key3;
wire [127:0] round_key4;
wire [127:0] round_key5;
wire [127:0] round_key6;
wire [127:0] round_key7;
wire [127:0] round_key8;
wire [127:0] round_key9;
wire [127:0] round_key10;


// ---------------- KEY EXPANSION ----------------
key_expansion_6 KE (
    .key(key),
    .round_key0(round_key0),
    .round_key1(round_key1),
    .round_key2(round_key2),
    .round_key3(round_key3),
    .round_key4(round_key4),
    .round_key5(round_key5),
    .round_key6(round_key6),
    .round_key7(round_key7),
    .round_key8(round_key8),
    .round_key9(round_key9),
    .round_key10(round_key10)
);


// ---------------- INITIAL ROUND ----------------
wire [127:0] stage0;
assign stage0 = data_in ^ round_key0;


// ---------------- ROUND 1 ----------------
wire [127:0] stage1;
common_round r1 (
    .data_in(stage0),
    .round_key(round_key1),
    .data_out(stage1)
);


// ---------------- ROUND 2 ----------------
wire [127:0] stage2;
common_round r2 (
    .data_in(stage1),
    .round_key(round_key2),
    .data_out(stage2)
);


// ---------------- ROUND 3 ----------------
wire [127:0] stage3;
common_round r3 (
    .data_in(stage2),
    .round_key(round_key3),
    .data_out(stage3)
);


// ---------------- ROUND 4 ----------------
wire [127:0] stage4;
common_round r4 (
    .data_in(stage3),
    .round_key(round_key4),
    .data_out(stage4)
);


// ---------------- ROUND 5 ----------------
wire [127:0] stage5;
common_round r5 (
    .data_in(stage4),
    .round_key(round_key5),
    .data_out(stage5)
);


// ---------------- ROUND 6 ----------------
wire [127:0] stage6;
common_round r6 (
    .data_in(stage5),
    .round_key(round_key6),
    .data_out(stage6)
);


// ---------------- ROUND 7 ----------------
wire [127:0] stage7;
common_round r7 (
    .data_in(stage6),
    .round_key(round_key7),
    .data_out(stage7)
);


// ---------------- ROUND 8 ----------------
wire [127:0] stage8;
common_round r8 (
    .data_in(stage7),
    .round_key(round_key8),
    .data_out(stage8)
);


// ---------------- ROUND 9 ----------------
wire [127:0] stage9;
common_round r9 (
    .data_in(stage8),
    .round_key(round_key9),
    .data_out(stage9)
);


// ---------------- FINAL ROUND ----------------
aes_final_round r10 (
    .data_in(stage9),
    .round_key(round_key10),
    .data_out(data_out)
);

endmodule