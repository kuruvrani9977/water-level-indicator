module water_level_indicator (
    input [3:0] water_sensor,
    output reg [3:0] level_led
);

    always @(*) begin

        if (water_sensor == 4'b0000)
            level_led = 4'b0000;

        else if (water_sensor == 4'b0001)
            level_led = 4'b0001;

        else if (water_sensor == 4'b0011)
            level_led = 4'b0011;

        else if (water_sensor == 4'b0111)
            level_led = 4'b0111;

        else if (water_sensor == 4'b1111)
            level_led = 4'b1111;

        else
            level_led = 4'b0000;

    end

endmodule
