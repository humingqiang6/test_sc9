# test_sc9

# Zig Point Structure

This directory contains a Zig program that defines a structure for storing point information and saves it to a file with a random name.

## Files

- `point_struct.zig`: The main Zig program that defines a Point structure and saves it to a file
- `point_data_*.dat`: Generated binary file with point data (filename will have random number)

## Point Structure

The `Point` structure contains:
- `x`: f32 coordinate
- `y`: f32 coordinate

## Usage

To run the program, you need to have Zig installed:

```bash
# Install Zig (if not already installed)
curl -L https://ziglang.org/download/0.13.0/zig-linux-x86_64-0.13.0.tar.xz -o zig.tar.xz
tar -xf zig.tar.xz
export PATH=$PATH:$(pwd)/zig-linux-x86_64-0.13.0

# Run the program
cd /workspace
zig run point_struct.zig
```

The program will:
1. Create a Point instance with coordinates (3.5, 7.2)
2. Display the point information
3. Generate a random filename in the format `point_data_XXXXXX.dat`
4. Save the point data to the generated file