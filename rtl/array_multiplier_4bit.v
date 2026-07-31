module array_multiplier_4bit (p, a, b);
input  [3:0] a, b;
output [7:0] p;

wire pp [3:0][3:0];
wire s  [5:0][5:0];
wire c  [5:0][5:0];

genvar i, j;
generate
for (i = 0; i < 4; i = i + 1)
begin : g1
for (j = 0; j < 4; j = j + 1) 
begin : g2
and (pp[i][j], a[i], b[j]);
end
end
endgenerate

assign p[0] = pp[0][0];

half_adder H1  (p[1], c[1][1], pp[0][1], pp[1][0]);

full_adder F21 (s[2][1], c[2][1], pp[0][2], pp[1][1], c[1][1]);
half_adder H22 (p[2], c[2][2], s[2][1], pp[2][0]);

full_adder F31 (s[3][1], c[3][1], pp[0][3], pp[1][2], c[2][1]);
full_adder F32 (s[3][2], c[3][2], s[3][1], pp[2][1], c[2][2]);
half_adder H33 (p[3], c[3][3], s[3][2], pp[3][0]);

full_adder F41 (s[4][1], c[4][1], pp[1][3], pp[2][2], c[3][1]);
full_adder F42 (s[4][2], c[4][2], s[4][1], pp[3][1], c[3][2]);
full_adder F43 (p[4], c[4][3], s[4][2], c[3][3], pp[2][3]);

full_adder F51 (p[5], c[5][1], pp[3][2], c[4][1], c[4][2]);
full_adder F52 (p[6], p[7], pp[3][3], c[4][3], c[5][1]);
endmodule

module half_adder (sum, carry, a, b);
input a, b;
output sum, carry;

xor g1 (sum, a, b);
and g2 (carry, a, b);
endmodule

module full_adder (sum, carry, a, b, cin);
input a, b, cin;
output sum, carry;

wire x1, c1, c2;

xor g1 (x1, a, b);
xor g2 (sum, x1, cin);

and g3 (c1, a, b);
and g4 (c2, x1, cin);

or g5 (carry, c1, c2);
endmodule