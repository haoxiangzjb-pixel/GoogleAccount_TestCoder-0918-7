const std = @import("std");

// Although we could generate a random name, Zig build files are typically named build.zig
// This is the standard convention for Zig projects
pub fn build(b: *std.Build) void {
    // Standard target for the build
    const target = b.standardTargetOptions(.{});
    
    // Standard optimization options
    const optimize = b.standardOptimizeOption(.{});

    // Create executable
    const exe = b.addExecutable(.{
        .name = "hello",
        .root_source_file = b.path("hello.zig"),
        .target = target,
        .optimize = optimize,
    });

    // Add the executable to the installation step
    b.installArtifact(exe);

    // Create a run step for the executable
    const run_cmd = b.addRunArtifact(exe);
    run_cmd.step.dependOn(b.getInstallStep());

    // Add run as a top-level step
    const run_step = b.step("run", "Run the app");
    run_step.dependOn(&run_cmd.step);
}