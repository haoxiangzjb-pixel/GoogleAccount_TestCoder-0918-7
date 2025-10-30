// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Пример использования
pub fn main() void {
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Запись в файл со случайным именем
    const std = @import("std");
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    // Генерация случайного имени файла
    var random_name: [16]u8 = undefined;
    const random = std.crypto.random;
    for (&random_name) |*byte| {
        byte.* = random.intRangeAtMost(u8, 'a', 'z');
    }
    const file_name = std.fmt.allocPrint(allocator, "point_{}.dat", .{std.fmt.fmtSliceHexLower(&random_name)}) catch |err| {
        std.debug.print("Error generating filename: {}\n", .{err});
        return;
    };
    
    var file = std.fs.cwd().createFile(file_name, .{}) catch |err| {
        std.debug.print("Error creating file: {}\n", .{err});
        return;
    };
    defer file.close();
    
    // Записываем данные точки в файл
    file.writeAll("Point coordinates:\n") catch |err| {
        std.debug.print("Error writing to file: {}\n", .{err});
        return;
    };
    
    const point_str = std.fmt.bufPrint(allocator, "x: {d}, y: {d}\n", .{ point.x, point.y }) catch |err| {
        std.debug.print("Error formatting: {}\n", .{err});
        return;
    };
    
    file.writeAll(point_str) catch |err| {
        std.debug.print("Error writing to file: {}\n", .{err});
        return;
    };
    
    std.debug.print("Point data saved to {s}\n", .{file_name});
}