module sub_bytes_2 (data_in, data_out);
input  [127:0] data_in;
output [127:0] data_out;


wire [7:0] b0,  b1,  b2,  b3;
wire [7:0] b4,  b5,  b6,  b7;
wire [7:0] b8,  b9,  b10, b11;
wire [7:0] b12, b13, b14, b15;

assign b0  = data_in[7:0];
assign b1  = data_in[15:8];
assign b2  = data_in[23:16];
assign b3  = data_in[31:24];
assign b4  = data_in[39:32];
assign b5  = data_in[47:40];
assign b6  = data_in[55:48];
assign b7  = data_in[63:56];
assign b8  = data_in[71:64];
assign b9  = data_in[79:72];
assign b10 = data_in[87:80];
assign b11 = data_in[95:88];
assign b12 = data_in[103:96];
assign b13 = data_in[111:104];
assign b14 = data_in[119:112];
assign b15 = data_in[127:120];

wire [7:0] o0,  o1,  o2,  o3;
wire [7:0] o4,  o5,  o6,  o7;
wire [7:0] o8,  o9,  o10, o11;
wire [7:0] o12, o13, o14, o15;

sbox s0  (b0,  o0);
sbox s1  (b1,  o1);
sbox s2  (b2,  o2);
sbox s3  (b3,  o3);
sbox s4  (b4,  o4);
sbox s5  (b5,  o5);
sbox s6  (b6,  o6);
sbox s7  (b7,  o7);
sbox s8  (b8,  o8);
sbox s9  (b9,  o9);
sbox s10 (b10, o10);
sbox s11 (b11, o11);
sbox s12 (b12, o12);
sbox s13 (b13, o13);
sbox s14 (b14, o14);
sbox s15 (b15, o15);

assign data_out = {
    o15, o14, o13, o12,
    o11, o10, o9,  o8,
    o7,  o6,  o5,  o4,
    o3,  o2,  o1,  o0
};

endmodule