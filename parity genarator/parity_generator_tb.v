`timescale 1ns/1ps

module parity_generator_tb;

    reg  [3:0] data_in;
    wire       even_parity;
    wire       odd_parity;

    // Instantiate Parity Generator
    parity_generator uut (
        .data_in(data_in),
        .even_parity(even_parity),
        .odd_parity(odd_parity)
    );

    initial begin

        // Generate waveform
        $dumpfile("parity_generator.vcd");
        $dumpvars(0, parity_generator_tb);

        // Test 1
        data_in = 4'b0000;
        #10;

        // Test 2
        data_in = 4'b0001;
        #10;

        // Test 3
        data_in = 4'b0011;
        #10;

        // Test 4
        data_in = 4'b0111;
        #10;

        // Test 5
        data_in = 4'b1010;
        #10;

        // Test 6
        data_in = 4'b1011;
        #10;

        // Test 7
        data_in = 4'b1100;
        #10;

        // Test 8
        data_in = 4'b1111;
        #10;

        $finish;
    end

    // Display simulation results
    initial begin
        $monitor(
            "Time=%0t | Data=%b | Even Parity=%b | Odd Parity=%b",
            $time,
            data_in,
            even_parity,
            odd_parity
        );
    end

endmodule