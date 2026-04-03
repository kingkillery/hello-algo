// File: array.zig
// Created Time: 2023-01-07
// Author: codingonion (coderonion@gmail.com), CreatorMetaSky (creator_meta_sky@163.com)

const std = @import("std");
const utils = @import("utils");

// Random access to element
pub fn randomAccess(nums: []const i32) i32 {
    // Randomly select an integer from the interval [0, nums.len)
    const random_index = std.crypto.random.intRangeLessThan(usize, 0, nums.len);
    // Retrieve and return the random element
    const randomNum = nums[random_index];
    return randomNum;
}

// Extend array length
pub fn extend(allocator: std.mem.Allocator, nums: []const i32, enlarge: usize) ![]i32 {
    // Initialize an array with extended length
    const res = try allocator.alloc(i32, nums.len + enlarge);
    @memset(res, 0);

    // Copy all elements from the original array to the new array
    std.mem.copyForwards(i32, res, nums);

    // Return the extended new array
    return res;
}

// Insert element num at index index in the array
pub fn insert(nums: []i32, num: i32, index: usize) void {
    // Move all elements at and after index index backward by one position
    var i = nums.len - 1;
    while (i > index) : (i -= 1) {
        nums[i] = nums[i - 1];
    }
    // Assign num to the element at index index
    nums[index] = num;
}

// Remove the element at index index
pub fn remove(nums: []i32, index: usize) void {
    // Move all elements after index index forward by one position
    var i = index;
    while (i < nums.len - 1) : (i += 1) {
        nums[i] = nums[i + 1];
    }
}

// Traverse the array
pub fn traverse(nums: []const i32) void {
    var count: i32 = 0;

    // Traverse array by index
    var i: usize = 0;
    while (i < nums.len) : (i += 1) {
        count += nums[i];
    }

    // Direct traversal of array elements
    count = 0;
    for (nums) |num| {
        count += num;
    }

    // Traverse simultaneously data index and elements
    for (nums, 0..) |num, index| {
        count += nums[index];
        count += num;
    }
}

// Find the specified element in the array
pub fn find(nums: []i32, target: i32) i32 {
    for (nums, 0..) |num, i| {
        if (num == target) return @intCast(i);
    }
    return -1;
}

// Driver Code
pub fn run() !void {
    // Driver Code
    const arr = [_]i32{0} ** 5;
    std.debug.print("Array arr = {}\n", .{utils.fmt.slice(&arr)});

    // Array slice
    var array = [_]i32{ 1, 3, 2, 5, 4 };
    var known_at_runtime_zero: usize = 0;
    _ = &known_at_runtime_zero;
    var nums = array[known_at_runtime_zero..array.len]; // Convert pointer to slice using known_at_runtime_zero runtime variable
    std.debug.print("Array nums = {}\n", .{utils.fmt.slice(nums)});

    // Initialize array
    const randomNum = randomAccess(nums);
    std.debug.print("Random element from nums = {}\n", .{randomNum});

    // Initialize memory allocator
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();

    // Random access
    nums = try extend(allocator, nums, 3);
    std.debug.print("After extending the array length to 8, nums = {}\n", .{utils.fmt.slice(nums)});

    // Length extension
    insert(nums, 6, 3);
    std.debug.print("After inserting 6 at index 3, nums = {}\n", .{utils.fmt.slice(nums)});

    // Insert element in the middle
    remove(nums, 2);
    std.debug.print("After removing the element at index 2, nums = {}\n", .{utils.fmt.slice(nums)});

    // Traverse the array
    traverse(nums);

    // Traverse array
    const index = find(nums, 3);
    std.debug.print("Finding element 3 in nums, index = {}\n", .{index});

    std.debug.print("\n", .{});
}

pub fn main() !void {
    try run();
}

test "array" {
    try run();
}
