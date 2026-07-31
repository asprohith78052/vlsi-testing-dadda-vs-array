/* 
this module is not modular with BIT_WIDTH. my systolic array mesh generator (manual) approach is not required here
use a high level script to generate such combinational circuits is my suggestion. Same goes for the CLA

TLDR ;
 BIT_WIDTH = 4 is fixed. Other values wont work.
*/
module dadda_multiplier #(
    parameter BIT_WIDTH = 4
) (
    input wire [BIT_WIDTH-1:0] a,
    input wire [BIT_WIDTH-1:0] b,
    output wire [(2*BIT_WIDTH)-1:0] product
);
//first generate partial products.

wire [(BIT_WIDTH*BIT_WIDTH)-1:0] part_prod;

partial_product_generator #(
    .BIT_WIDTH_A(BIT_WIDTH),
    .BIT_WIDTH_B(BIT_WIDTH)
)ppgen_inst(
    .a(a),
    .b(b),
    .part_prod(part_prod)
);


//final decomposition k = 2 dadda rows
wire [((2*BIT_WIDTH)-1)-1:0] first_row;
wire [((2*BIT_WIDTH)-2)-1:0] second_row;

assign first_row[0] = part_prod[0];

assign first_row[1] = part_prod[1];

assign second_row[0] = part_prod[(1*BIT_WIDTH)];

assign second_row[1] = part_prod[(2*BIT_WIDTH)];

wire ha_c4_k4_sum;
wire ha_c4_k4_cout;
half_adder_1bit ha_c4_k4(
    .a(part_prod[3]),
    .b(part_prod[(1*BIT_WIDTH)+2]),
    .sum(ha_c4_k4_sum),
    .cout(ha_c4_k4_cout)
);

wire ha_c5_k4_sum;
wire ha_c5_k4_cout;
half_adder_1bit ha_c5_k4(
    .a(part_prod[(1*BIT_WIDTH)+3]),
    .b(part_prod[(2*BIT_WIDTH)+2]),
    .sum(ha_c5_k4_sum),
    .cout(ha_c5_k4_cout)
);

half_adder_1bit ha_c3_k3(
    .a(part_prod[2]),
    .b(part_prod[(1*BIT_WIDTH)+1]),
    .sum(first_row[2]),
    .cout(second_row[2])
);

full_adder_1bit fa_c4_k3(
    .a(ha_c4_k4_sum),
    .b(part_prod[(2*BIT_WIDTH)+1]),
    .cin(part_prod[3*BIT_WIDTH]),
    .sum(first_row[3]),
    .cout(second_row[3])
);

full_adder_1bit fa_c5_k3(
    .a(ha_c5_k4_sum),
    .b(ha_c4_k4_cout),
    .cin(part_prod[(3*BIT_WIDTH)+1]),
    .sum(first_row[4]),
    .cout(second_row[4])
);

full_adder_1bit fa_c6_k3(
    .a(ha_c5_k4_cout),
    .b(part_prod[(2*BIT_WIDTH)+3]),
    .cin(part_prod[(3*BIT_WIDTH)+2]),
    .sum(first_row[5]),
    .cout(second_row[5])
);

assign part_prod[(3*BIT_WIDTH)+3] = first_row[6];


cla_6bit_mono cla_inst(
    .a(first_row[((2*BIT_WIDTH)-1)-1:1]),
    .b(second_row[((2*BIT_WIDTH)-2)-1:0]),
    .cin(1'b0),
    .sum(product[(2*BIT_WIDTH)-2:1]),
    .cout(product[(2*BIT_WIDTH)-1])
);

assign product[0] = first_row[0];

endmodule
