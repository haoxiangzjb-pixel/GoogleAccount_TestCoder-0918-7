// Zig error handling using union types (enums)

// Define custom error set
const MyErrors = error{
    FileNotFound,
    PermissionDenied,
    OutOfMemory,
    InvalidInput,
};

// Define a union type that can hold either an error or a success value
const Result = union(enum) {
    ok: i32,      // Success case with an integer value
    err: MyErrors, // Error case with our custom error
};

// Function that demonstrates error handling with union enums
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .err = MyErrors.InvalidInput };
    }
    
    if (a < 0 or b < 0) {
        return Result{ .err = MyErrors.InvalidInput };
    }
    
    return Result{ .ok = a / b };
}

// Another function that returns different types of errors
fn processValue(value: i32) Result {
    if (value > 100) {
        return Result{ .err = MyErrors.OutOfMemory }; // Using a different error
    } else if (value < 0) {
        return Result{ .err = MyErrors.PermissionDenied };
    } else {
        return Result{ .ok = value * 2 };
    }
}

// Function that handles the Result union
fn handleResult(result: Result) void {
    // Use switch to handle different cases in the union
    switch (result) {
        .ok => |val| {
            std.debug.print("Success! Result value: {d}\n", .{val});
        },
        .err => |err| {
            std.debug.print("Error occurred: {any}\n", .{err});
        },
    }
}

const std = @import("std");

pub fn main() void {
    std.debug.print("Zig Union Enum Error Handling Example\n\n", .{});
    
    // Test the divide function with valid input
    std.debug.print("Testing divide(10, 2):\n", .{});
    const result1 = divide(10, 2);
    handleResult(result1);
    
    // Test the divide function with invalid input (division by zero)
    std.debug.print("\nTesting divide(10, 0) - should cause error:\n", .{});
    const result2 = divide(10, 0);
    handleResult(result2);
    
    // Test the divide function with negative input
    std.debug.print("\nTesting divide(-10, 2) - should cause error:\n", .{});
    const result3 = divide(-10, 2);
    handleResult(result3);
    
    // Test the processValue function
    std.debug.print("\nTesting processValue(50) - should succeed:\n", .{});
    const result4 = processValue(50);
    handleResult(result4);
    
    // Test the processValue function with value > 100
    std.debug.print("\nTesting processValue(150) - should cause OutOfMemory error:\n", .{});
    const result5 = processValue(150);
    handleResult(result5);
    
    // Test the processValue function with negative value
    std.debug.print("\nTesting processValue(-5) - should cause PermissionDenied error:\n", .{});
    const result6 = processValue(-5);
    handleResult(result6);
    
    std.debug.print("\nDemonstrating try operator for error propagation:\n", .{});
    
    // Using the try operator - this will either return the value or propagate the error
    const success_result = divide(20, 4);
    if (success_result) |value| {
        std.debug.print("Using try operator - successful division result: {d}\n", .{value});
    } else |err| {
        std.debug.print("Error using try operator: {any}\n", .{err});
    }
    
    // Example of error union syntax (more common in Zig)
    const ErrorOrInt = MyErrors!i32;
    
    // Function that returns an error union
    fn calculate(x: i32) ErrorOrInt {
        if (x == 0) return MyErrors.InvalidInput;
        return x * x;
    }
    
    std.debug.print("\nTesting error union syntax:\n", .{});
    const calc_result = calculate(5);
    handleResultUnion(calc_result);
    
    const calc_error = calculate(0);
    handleResultUnion(calc_error);
}

// Helper function to handle error union types
fn handleResultUnion(result: anytype) void {
    if (result) |value| {
        std.debug.print("Error union success: {d}\n", .{value});
    } else |err| {
        std.debug.print("Error union error: {any}\n", .{err});
    }
}