// File: hash_map.zig
// Created Time: 2023-01-13
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

// Driver Code
pub fn main() !void {
    // Hash search (linked list)
    var map = std.AutoHashMap(i32, []const u8).init(std.heap.page_allocator);
    // Defer memory deallocation
    defer map.deinit();

    // Initialize hash table
    // Add operation
    try map.put(12836, "Xiao Ha");
    try map.put(15937, "Xiao Luo");
    try map.put(16750, "Xiao Suan");
    try map.put(13276, "Xiao Fa");
    try map.put(10583, "Xiao Ya");
    std.debug.print("\nAfter adding elements, hash table is\nKey -> Value\n", .{});
    inc.PrintUtil.printHashMap(i32, []const u8, map);

    // Add key-value pair (key, val) to the hash table
    // Query operation
    var name = map.get(15937).?;
    std.debug.print("\nQueried name for student ID 15937 is {s}\n", .{name});

    // Input key into the hash table to get val
    // Remove operation
    _ = map.remove(10583);
    std.debug.print("\nAfter removing 10583, hash table is\nKey -> Value\n", .{});
    inc.PrintUtil.printHashMap(i32, []const u8, map);

    // Remove key-value pair (key, value) from the hash table
    std.debug.print("\nIterating key-value pairs Key->Value\n", .{});
    inc.PrintUtil.printHashMap(i32, []const u8, map);

    std.debug.print("\nIterating keys separately\n", .{});
    var it = map.iterator();
    while (it.next()) |kv| {
        std.debug.print("{}\n", .{kv.key_ptr.*});
    }

    std.debug.print("\nIterating values separately\n", .{});
    it = map.iterator();
    while (it.next()) |kv| {
        std.debug.print("{s}\n", .{kv.value_ptr.*});
    }

    _ = try std.io.getStdIn().reader().readByte();
}

