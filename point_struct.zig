const std = @import("std");
const print = std.debug.print;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point({d}, {d})\n", .{ self.x, self.y });
    }
    
    // Метод для вычисления расстояния до начала координат
    pub fn distanceFromOrigin(self: Point) f64 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 4.2 };
    
    // Выводим информацию о точке
    point.display();
    
    // Выводим расстояние до начала координат
    print("Distance from origin: {d}\n", .{point.distanceFromOrigin()});
    
    // Сохраняем структуру в файл со случайным именем
    const random_name = try generateRandomName();
    var file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "{d},{d}", .{ point.x, point.y }));
    
    print("Point data saved to file: {s}\n", .{random_name});
}

// Функция для генерации случайного имени файла
fn generateRandomName() ![]u8 {
    const chars = "abcdefghijklmnopqrstuvwxyz0123456789";
    var buf: [16]u8 = undefined;
    
    // Простая генерация случайного имени (в реальном приложении используйте криптографически безопасный генератор)
    var i: usize = 0;
    while (i < buf.len) : (i += 1) {
        buf[i] = chars[@as(usize, @intFromFloat(@mod(@as(f64, @floatFromInt(i * 12345)) * 3.14159, @as(f64, @floatFromInt(chars.len)))) % chars.len];
    }
    
    // Добавляем расширение
    var name = try std.heap.page_allocator.alloc(u8, buf.len + 4);
    @memcpy(name[0..buf.len], &buf);
    @memcpy(name[buf.len..], ".txt");
    
    return name;
}