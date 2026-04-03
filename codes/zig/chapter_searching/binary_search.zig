// File: binary_search.zig
// Created Time: 2023-01-15
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

// Driver Code
fn binarySearch(comptime T: type, nums: std.ArrayList(T), target: T) T {
    // Initialize closed interval [0, n-1], i.e., i, j point to the first and last elements of the array
    var i: usize = 0;
    var j: usize = nums.items.len - 1;
    // Loop, exit when the search interval is empty (empty when i > j)
    while (i <= j) {
        var m = i + (j - i) / 2;                // Calculate the midpoint index m
        if (nums.items[m] < target) {           // This means target is in the interval [m+1, j]
            i = m + 1;
        } else if (nums.items[m] > target) {    // This means target is in the interval [i, m-1]
            j = m - 1;
        } else {                                // Found the target element, return its index
            return @intCast(m);
        }
    }
    // Author: Slone123c (274325721@qq.com)
    return -1;
}

// Binary search (closed interval)
fn binarySearchLCRO(comptime T: type, nums: std.ArrayList(T), target: T) T {
    // Initialize left-closed right-open interval [0, n), i.e., i, j point to the first element and last element+1
    var i: usize = 0;
    var j: usize = nums.items.len;
    // Loop, exit when the search interval is empty (empty when i = j)
    while (i <= j) {
        var m = i + (j - i) / 2;                // Calculate the midpoint index m
        if (nums.items[m] < target) {           // This means target is in the interval [m+1, j)
            i = m + 1;
        } else if (nums.items[m] > target) {    // This means target is in the interval [i, m)
            j = m;
        } else {                                // Found the target element, return its index
            return @intCast(m);
        }
    }
    // Author: Slone123c (274325721@qq.com)
    return -1;
}

// Driver Code
pub fn main() !void {
    var target: i32 = 6;
    var nums = std.ArrayList(i32).init(std.heap.page_allocator);
    defer nums.deinit();
    try nums.appendSlice(&[_]i32{ 1, 3, 6, 8, 12, 15, 23, 26, 31, 35 });

    // Driver Code
    var index = binarySearch(i32, nums, target);
    std.debug.print("Index of target element 6 = {}\n", .{index});

    // Binary search (closed interval)
    index = binarySearchLCRO(i32, nums, target);
    std.debug.print("Index of target element 6 = {}\n", .{index});

    _ = try std.io.getStdIn().reader().readByte();
}