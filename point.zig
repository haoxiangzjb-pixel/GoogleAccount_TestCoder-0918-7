const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаём экземпляр структуры точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем "случайное" имя файла с использованием времени
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    // Вместо использования криптографически безопасного генератора случайных чисел,
    // используем менее безопасный, но работающий метод
    const seed: u64 = @intCast(std.time.milliTimestamp());
    var prng = std.rand.DefaultPrng.init(seed);
    const random_num = prng.random().int(u32);
    
    const file_name = try std.fmt.allocPrint(allocator, "point_{}.dat", .{random_num});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем структуру в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Структура точки сохранена в файл: {s}\n", .{file_name});
    std.debug.print("Координаты точки: x = {}, y = {}\n", .{ point.x, point.y });
}