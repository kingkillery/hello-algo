// File: worst_best_time_complexity.zig
// Created Time: 2022-12-28
// Author: codingonion (coderonion@gmail.com), CreatorMetaSky (creator_meta_sky@163.com)

const std = @import("std");
const utils = @import("utils");

// Generate an array with elements { 1, 2, ..., n } in random order
pub fn randomNumbers(comptime n: usize) [n]i32 {
    var nums: [n]i32 = undefined;
    // File: worst_best_time_complexity.go
    for (&nums, 0..) |*num, i| {
        num.* = @as(i32, @intCast(i)) + 1;
    }
    // Randomly shuffle array elements
    const rand = std.crypto.random;
    rand.shuffle(i32, &nums);
    return nums;
}

// Find the index of number 1 in array nums
pub fn findOne(nums: []i32) i32 {
    for (nums, 0..) |num, i| {
        // When element 1 is at the head of the array, best time complexity O(1) is achieved
        // When element 1 is at the tail of the array, worst time complexity O(n) is achieved
        if (num == 1) return @intCast(i);
    }
    return -1;
}

// Driver Code
pub fn run() void {
    var i: i32 = 0;
    while (i < 10) : (i += 1) {
        const n: usize = 100;
        var nums = randomNumbers(n);
        const index = findOne(&nums);
        std.debug.print("Array [ 1, 2, ..., n ] shuffled = ", .{});
        std.debug.print("{}\n", .{utils.fmt.slice(nums)});

        std.debug.print("Index of number 1 = {}\n", .{index});
    }

    std.debug.print("\n", .{});
}

pub fn main() !void {
    run();
}

test "worst_best_time_complexity" {
    run();
}
