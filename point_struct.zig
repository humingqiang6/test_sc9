const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    // Вывод в stderr для демонстрации значения
    std.debug.print("Point coordinates: x={d}, y={d}\n", .{ point.x, point.y });
}

const std = @import("std");