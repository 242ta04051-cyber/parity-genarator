module parity_generator (
    input  wire [3:0] data_in,
    output wire       even_parity,
    output wire       odd_parity
);

    // Even parity generation
    assign even_parity = data_in[3] ^
                         data_in[2] ^
                         data_in[1] ^
                         data_in[0];

    // Odd parity generation
    assign odd_parity = ~even_parity;

endmodule