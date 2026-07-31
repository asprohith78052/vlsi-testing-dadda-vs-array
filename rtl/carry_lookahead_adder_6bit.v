/* 
this module is not modular with BIT_WIDTH. my systolic array mesh generator (manual) approach is not required here
use a high level script to generate such combinational circuits is my suggestion.

TLDR ;
this only works for 6 bits.
*/
module cla_6bit_mono (
    input  wire [5:0] a,
    input  wire [5:0] b,
    input  wire       cin,
    output wire [5:0] sum,
    output wire       cout
);

    wire [5:0] g; // Generate
    wire [5:0] p; // Propagate
    wire [6:0] c; // Carries

    // 1. Generate (G) and Propagate (P) logic
    assign g = a & b;
    assign p = a ^ b;

    // 2. Monolithic Carry Look-ahead Logic
    assign c[0] = cin;
    assign c[1] = g[0] | (p[0] & c[0]);
    assign c[2] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & c[0]);
    assign c[3] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & c[0]);
    assign c[4] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0]) | (p[3] & p[2] & p[1] & p[0] & c[0]);
    assign c[5] = g[4] | (p[4] & g[3]) | (p[4] & p[3] & g[2]) | (p[4] & p[3] & p[2] & g[1]) | (p[4] & p[3] & p[2] & p[1] & g[0]) | (p[4] & p[3] & p[2] & p[1] & p[0] & c[0]);
    assign c[6] = g[5] | (p[5] & g[4]) | (p[5] & p[4] & g[3]) | (p[5] & p[4] & p[3] & g[2]) | (p[5] & p[4] & p[3] & p[2] & g[1]) | (p[5] & p[4] & p[3] & p[2] & p[1] & g[0]) | (p[5] & p[4] & p[3] & p[2] & p[1] & p[0] & c[0]);

    // 3. Sum Generation
    assign sum  = p ^ c[5:0];
    assign cout = c[6];

endmodule