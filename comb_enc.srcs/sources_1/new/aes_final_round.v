module aes_final_round (
    input  [127:0] data_in,
    input  [127:0] round_key,
    output [127:0] data_out
);

wire [127:0] sb_out;
wire [127:0] sr_out;

sub_bytes_2 u1 (
    .data_in(data_in),
    .data_out(sb_out)
);

shift_rows_3 u2 (
    .data_in(sb_out),
    .data_out(sr_out)
);

addroundkeys_5 u3 (
    .data_in(sr_out),
    .key(round_key),
    .data_out(data_out)
);

endmodule