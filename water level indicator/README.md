# Water Level Indicator

## Description

This project implements a simple Water Level Indicator using Verilog HDL.

The system checks the water level using four sensors and indicates the water level using four LEDs.

## Water Levels

| Sensor Input | Water Level |
|-------------|-------------|
| 0000 | Empty |
| 0001 | 25% |
| 0011 | 50% |
| 0111 | 75% |
| 1111 | 100% Full |

## Inputs

| Input | Description |
|------|-------------|
| `water_sensor` | 4-bit water level sensor input |

## Outputs

| Output | Description |
|--------|-------------|
| `level_led` | 4-bit LED indicator |

## Working

The water sensors detect the water level.

For example:

    0001 → 25% water level
    0011 → 50% water level
    0111 → 75% water level
    1111 → 100% water level

The LEDs indicate the current water level.

## Files

- `water_level_indicator.v` - Main Verilog code
- `water_level_indicator_tb.v` - Testbench
- `output.vcd` - Simulation waveform
- `README.md` - Project documentation

## How to Run

Compile:

    iverilog -o water_sim water_level_indicator.v water_level_indicator_tb.v

Run:

    vvp water_sim

Open waveform:

    gtkwave output.vcd

## Expected Result

The LED output changes according to the water sensor input.

## Conclusion

The Water Level Indicator successfully indicates the water level using Verilog HDL.