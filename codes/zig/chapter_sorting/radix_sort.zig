// File: radix_sort.zig
// Created Time: 2023-01-15
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

// Get the k-th digit of element num, where exp = 10^(k-1)
fn digit(num: i32, exp: i32) i32 {
    // Passing exp instead of k can avoid repeated expensive exponentiation here
    return @mod(@divFloor(num, exp), 10);
}

// Counting sort (based on nums k-th digit)
fn countingSortDigit(nums: []i32, exp: i32) !void {
    // Decimal digit range is 0~9, therefore need a bucket array of length 10
    var mem_arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    // defer mem_arena.deinit();
    const mem_allocator = mem_arena.allocator();
    var counter = try mem_allocator.alloc(usize, 10);
    @memset(counter, 0);
    var n = nums.len;
    // Count the occurrence of digits 0~9
    for (nums) |num| {
        var d: u32 = @bitCast(digit(num, exp)); // Get the k-th digit of nums[i], noted as d
        counter[d] += 1; // Count the occurrence of digit d
    }
    // Calculate prefix sum, converting "occurrence count" into "array index"
    var i: usize = 1;
    while (i < 10) : (i += 1) {
        counter[i] += counter[i - 1];
    }
    // Traverse in reverse, based on bucket statistics, place each element into res
    var res = try mem_allocator.alloc(i32, n);
    i = n - 1;
    while (i >= 0) : (i -= 1) {
        var d: u32 = @bitCast(digit(nums[i], exp));
        var j = counter[d] - 1; // Get index j of d in the array
        res[j] = nums[i];       // Fill current element at index j
        counter[d] -= 1;        // Decrement the count of d by 1
        if (i == 0) break;
    }
    // Use result to overwrite the original array nums
    i = 0;
    while (i < n) : (i += 1) {
        nums[i] = res[i];
    }
}

// k = 2 -> exp = 10
fn radixSort(nums: []i32) !void {
    // Get the maximum element of the array, used to determine the maximum number of digits
    var m: i32 = std.math.minInt(i32);
    for (nums) |num| {
        if (num > m) m = num;
    }
    // Traverse from the lowest to the highest digit
    var exp: i32 = 1;
    while (exp <= m) : (exp *= 10) {
        // Perform counting sort on the k-th digit of array elements
        // k = 1 -> exp = 1
        // k = 2 -> exp = 10
        // k = 1 -> exp = 1
        try countingSortDigit(nums, exp);    
    }
} 

// Driver Code
pub fn main() !void {
    // k = 2 -> exp = 10
    var nums = [_]i32{ 23, 12, 3, 4, 788, 192 };
    try radixSort(&nums);
    std.debug.print("Radix sort completed, nums = ", .{});
    inc.PrintUtil.printArray(i32, &nums);
    
    _ = try std.io.getStdIn().reader().readByte();
}