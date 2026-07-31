module partial_product_generator#(
    parameter BIT_WIDTH_A = 4,
    parameter BIT_WIDTH_B = 4
)(
    input wire [BIT_WIDTH_A-1:0] a,
    input wire [BIT_WIDTH_B-1:0] b,
    output wire [(BIT_WIDTH_A*BIT_WIDTH_B)-1:0] part_prod
);

genvar i,j;
generate
    for (i = 0; i < BIT_WIDTH_A; i = i + 1) begin
        for (j = 0; j < BIT_WIDTH_B; j = j + 1) begin
            assign part_prod[(j*BIT_WIDTH_A)+i] = a[i] & b[j];
        end
    end
endgenerate

endmodule
