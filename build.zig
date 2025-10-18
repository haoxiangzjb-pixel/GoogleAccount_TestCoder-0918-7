const std = @import("std");

// Although we could use any name for our build script, Zig conventionally uses "build.zig"
pub fn build(b: *std.Build) void {
    // Standard target options allows the person running `zig build` to choose
    // what target to build for (hence the "default" in `b.option`).
    // If not specified, it will default to the native target.
    const target = b.standardTargetOptions(.{});

    // Standard release options allow the person running `zig build` to specify
    // whether to build in Debug, ReleaseSafe, ReleaseFast, or ReleaseSmall mode.
    // If not specified, it will default to Debug.
    const optimize = b.standardOptimizeOption(.{});

    // Create a step for our program.
    const exe = b.addExecutable(.{
        .name = "hello",
        .root_source_file = b.path("hello.zig"),
        .target = target,
        .optimize = optimize,
    });

    // This declares intent for the executable to be installed into the
    // standard location when the user invokes the "install" step.
    b.installArtifact(exe);

    // This creates a 'run' step, which is executed when the user runs
    // `zig build run`.
    const run_cmd = b.addRunArtifact(exe);
    run_cmd.step.dependOn(b.getInstallStep());
    if (b.args) |args| {
        run_cmd.addArgs(args);
    }

    const run_step = b.step("run", "Run the app");
    run_step.dependOn(&run_cmd.step);

    // This creates the 'test' step for our program.
    const unit_tests = b.addTest(.{
        .root_source_file = b.path("hello.zig"),
        .target = target,
        .optimize = optimize,
    });

    const run_unit_tests = b.addRunArtifact(unit_tests);
    const test_step = b.step("test", "Run unit tests");
    test_step.dependOn(&run_unit_tests.step);
}