# Zig Point Structure Implementation

This project contains implementation of a point structure in Zig programming language.

## Files

1. `point_definition.zig` - Contains the definition of Point struct with methods
2. `save_point_to_file.zig` - Contains code to create a point instance and save it to a file with a random name
3. `point_data_5vpf62mve5.bin` - Binary file containing point data (x=10.5, y=7.2) with random filename

## Structure Definition

The Point struct is defined as:
```zig
const Point = struct {
    x: f32,
    y: f32,
    
    // Method to create a new point
    pub fn init(x_val: f32, y_val: f32) Point {
        return Point{
            .x = x_val,
            .y = y_val,
        };
    }
    
    // Method to get distance from origin
    pub fn distance_from_origin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
};
```

## Binary Data Format

The binary file contains two 32-bit floating point values (f32) in IEEE 754 format:
- First 4 bytes: x coordinate (10.5)
- Next 4 bytes: y coordinate (7.2)