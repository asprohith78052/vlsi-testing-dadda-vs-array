module array_multiplier_2bit (p, a, b);
input  [1:0] a, b;
output [3:0] p;

wire pp00, pp01, pp10, pp11;
wire c1, c2;

and g1 (pp00, a[0], b[0]);
and g2 (pp01, a[0], b[1]);
and g3 (pp10, a[1], b[0]);
and g4 (pp11, a[1], b[1]);

assign p[0] = pp00;

half_adder H1 (p[1], c1, pp01, pp10);
half_adder H2 (p[2], c2, pp11, c1);

assign p[3] = c2;

endmodule


module half_adder (sum, carry, a, b);
input a, b;
output sum, carry;

xor g1 (sum, a, b);
and g2 (carry, a, b);

endmodule