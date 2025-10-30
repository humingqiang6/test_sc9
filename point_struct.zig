const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Генерируем случайное имя файла
    var random_bytes: [8]u8 = undefined;
    std.crypto.random.bytes(&random_bytes);
    var file_name: [64]u8 = undefined;
    const len = try std.fmt.bufPrint(&file_name, "point_data_{}.dat", .{std.fmt.fmtSliceHexLower(&random_bytes)});
    
    var file = try std.fs.cwd().createFile(file_name[0..len], .{});
    defer file.close();
    
    // Записываем структуру в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Point {{x: {}, y: {}}} saved to file: {s}\n", .{ point.x, point.y, file_name[0..len] });
}