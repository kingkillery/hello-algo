// File: list.zig
// Created Time: 2023-01-07
// Author: codingonion (coderonion@gmail.com), CreatorMetaSky (creator_meta_sky@163.com)

const std = @import("std");
const utils = @import("utils");

// Driver Code
pub fn run() !void {
    // Driver Code
    var nums = std.ArrayList(i32).init(std.heap.page_allocator);
    defer nums.deinit(); // Defer memory deallocation

    try nums.appendSlice(&[_]i32{ 1, 3, 2, 5, 4 });
    std.debug.print("List nums = {}\n", .{utils.fmt.slice(nums.items)});

    // Initialize double-ended queue
    const num = nums.items[1];
    std.debug.print("Accessing element at index 1, num = {}\n", .{num});

    // Access element
    nums.items[1] = 0;
    std.debug.print("After updating element at index 1 to 0, nums = {}\n", .{utils.fmt.slice(nums.items)});

    // Update element
    nums.clearRetainingCapacity();
    std.debug.print("After clearing the list, nums = {}\n", .{utils.fmt.slice(nums.items)});

    // Initialize list
    try nums.append(1);
    try nums.append(3);
    try nums.append(2);
    try nums.append(5);
    try nums.append(4);
    std.debug.print("After appending elements, nums = {}\n", .{utils.fmt.slice(nums.items)});

    // Add elements at the end
    try nums.insert(3, 6);
    std.debug.print("After inserting 6 at index 3, nums = {}\n", .{utils.fmt.slice(nums.items)});

    // Insert element in the middle
    _ = nums.orderedRemove(3);
    std.debug.print("After removing element at index 3, nums = {}\n", .{utils.fmt.slice(nums.items)});

    // Remove element
    var count: i32 = 0;
    var i: usize = 0;
    while (i < nums.items.len) : (i += 1) {
        count += nums.items[i];
    }

    // Traverse list by index
    count = 0;
    for (nums.items) |x| {
        count += x;
    }

    // Direct traversal of list elements
    var nums1 = std.ArrayList(i32).init(std.heap.page_allocator);
    defer nums1.deinit();
    try nums1.appendSlice(&[_]i32{ 6, 8, 7, 10, 9 });
    try nums.insertSlice(nums.items.len, nums1.items);
    std.debug.print("After concatenating nums1 to nums, nums = {}\n", .{utils.fmt.slice(nums.items)});

    // Concatenate two lists
    std.mem.sort(i32, nums.items, {}, comptime std.sort.asc(i32));
    std.debug.print("After sorting, nums = {}\n", .{utils.fmt.slice(nums.items)});

    std.debug.print("\n", .{});
}

pub fn main() !void {
    try run();
}

test "list" {
    try run();
}
