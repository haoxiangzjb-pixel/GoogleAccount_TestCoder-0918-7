const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

pub const Point = struct {
    x: f64,
    y: f64,

    pub fn init(x_val: f64, y_val: f64) Point {
        return Point{ .x = x_val, .y = y_val };
    }
};

pub fn main() !void {
    // Создаем точку
    const point = Point.init(3.14, 2.71);
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    const rand = prng.random();
    
    var file_name: [16]u8 = undefined;
    const charset = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (&file_name) |*c| {
        c.* = charset[rand.uintAtMost(usize, charset.len - 1)];
    }
    
    // Добавляем расширение
    var full_file_name = try std.fmt.allocPrint(std.heap.page_allocator, "point_data_{}.dat", .{std.fmt.fmtSliceHexLower(&file_name)});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(full_file_name, .{});
    defer file.close();
    
    // Записываем точку в файл
    try file.writer().writeStruct(point);
    
    print("Точка {{x={}, y={}}} сохранена в файл {}\n", .{ point.x, point.y, full_file_name });
}