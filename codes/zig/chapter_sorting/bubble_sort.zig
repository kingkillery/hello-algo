// File: bubble_sort.zig
// Created Time: 2023-01-08
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

// Bubble sort
fn bubbleSort(nums: []i32) void {
    // Outer loop: unsorted interval is [0, i]
    var i: usize = nums.len - 1;
    while (i > 0) : (i -= 1) {
        var j: usize = 0;
        // Inner loop: swap the largest element in the unsorted interval [0, i] to the rightmost end of the interval
        while (j < i) : (j += 1) {
            if (nums[j] > nums[j + 1]) {
                // Swap nums[j] and nums[j + 1]
                var tmp = nums[j];
                nums[j] = nums[j + 1];
                nums[j + 1] = tmp;
            }
        }
    }
}

// Bubble sort (flag optimization)
fn bubbleSortWithFlag(nums: []i32) void {
    // Outer loop: unsorted interval is [0, i]
    var i: usize = nums.len - 1;
    while (i > 0) : (i -= 1) {
        var flag = false;   // Initialize flag
        var j: usize = 0;
        // Inner loop: swap the largest element in the unsorted interval [0, i] to the rightmost end of the interval
        while (j < i) : (j += 1) {
            if (nums[j] > nums[j + 1]) {
                // Swap nums[j] and nums[j + 1]
                var tmp = nums[j];
                nums[j] = nums[j + 1];
                nums[j + 1] = tmp;
                flag = true;
            }
        }
        if (!flag) break;   // No swaps in this round of 'bubbling', exit directly
    }
}

// Driver Code
pub fn main() !void {
    var nums = [_]i32{ 4, 1, 3, 1, 5, 2 };
    bubbleSort(&nums);
    std.debug.print("Bubble sort completed, nums = ", .{});
    inc.PrintUtil.printArray(i32, &nums);

    var nums1 = [_]i32{ 4, 1, 3, 1, 5, 2 };
    bubbleSortWithFlag(&nums1);
    std.debug.print("\nBubble sort completed, nums1 = ", .{});
    inc.PrintUtil.printArray(i32, &nums1);
    
    _ = try std.io.getStdIn().reader().readByte();
}

