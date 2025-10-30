const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем точку
    const point = Point{ .x = 10.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    const allocator = gpa.allocator();
    
    // Для простоты, используем текущее время как часть имени файла
    const timestamp = std.time.milliTimestamp();
    var file_name_buffer: [100]u8 = undefined;
    const file_name = try std.fmt.bufPrint(&file_name_buffer, "point_data_{}.bin", .{timestamp});
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем точку в файл
    try file.writer().writeStruct(point);
    
    std.debug.print("Точка {{x: {}, y: {}}} сохранена в файл: {s}\n", .{ point.x, point.y, file_name });
}