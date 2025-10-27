// Define a structure to store point information
const Point = struct {
    x: f32,
    y: f32,
    
    // Method to create a new point
    pub fn init(x: f32, y: f32) Point {
        return Point{ .x = x, .y = y };
    }
    
    // Method to display point information
    pub fn display(self: Point) void {
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    // Create a point instance
    var point = Point.init(10.5, 20.3);
    
    // Display the point
    point.display();
    
    // Save point information to a file
    const file_name = "random_point_file_12345.zig";
    const file = std.fs.cwd().createFile(file_name, .{}) catch |err| {
        print("Error creating file: {}\n", .{err});
        return;
    };
    defer file.close();
    
    // Write point data to file
    file.writeAll("Point data:\n") catch |err| {
        print("Error writing to file: {}\n", .{err});
        return;
    };
    const point_str = std.fmt.allocPrint(std.heap.page_allocator, "x: {d}, y: {d}\n", .{ point.x, point.y }) catch |err| {
        print("Error formatting point: {}\n", .{err});
        return;
    };
    defer std.heap.page_allocator.free(point_str);
    
    file.writeAll(point_str) catch |err| {
        print("Error writing point to file: {}\n", .{err});
        return;
    };
    
    print("Point saved to file: {s}\n", .{file_name});
}