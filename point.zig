const std = @import("std");
const Point = struct {
    x: f64,
    y: f64,
};

pub fn main() !void {
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Генерируем случайное имя файла
    var buf: [16]u8 = undefined;
    _ = std.posix.getrandom(&buf) catch 0;
    var random_name = std.ArrayList(u8).init(std.heap.page_allocator);
    defer random_name.deinit();
    
    try random_name.appendSlice("point_");
    for (buf) |b| {
        try random_name.append("0123456789ABCDEF"[b % 16]);
    }
    try random_name.appendSlice(".dat");
    
    const file = try std.fs.cwd().createFile(random_name.items, .{});
    defer file.close();
    
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Point {{x: {d}, y: {d}}} saved to {s}\n", .{ point.x, point.y, random_name.items });
}