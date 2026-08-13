`timescale 1ns/1ps

module water_level_indicator_tb;

    reg [3:0] water_sensor;
    wire [3:0] level_led;

    // Connect water level indicator
    water_level_indicator uut (
        .water_sensor(water_sensor),
        .level_led(level_led)
    );

    initial begin

        // Create waveform
        $dumpfile("output.vcd");
        $dumpvars(0, water_level_indicator_tb);

        // Empty
        water_sensor = 4'b0000;
        #10;

        // 25% water level
        water_sensor = 4'b0001;
        #10;

        // 50% water level
        water_sensor = 4'b0011;
        #10;

        // 75% water level
        water_sensor = 4'b0111;
        #10;

        // 100% water level
        water_sensor = 4'b1111;
        #10;

        // Empty again
        water_sensor = 4'b0000;
        #10;

        $finish;

    end

endmodule