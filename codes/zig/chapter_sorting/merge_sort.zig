// File: merge_sort.zig
// Created Time: 2023-01-15
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

// Merge left subarray and right subarray
// Left subarray interval [left, mid]
// Right subarray interval [mid + 1, right]
fn merge(nums: []i32, left: usize, mid: usize, right: usize) !void {
    // Initialize auxiliary array
    var mem_arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer mem_arena.deinit();
    const mem_allocator = mem_arena.allocator();
    var tmp = try mem_allocator.alloc(i32, right + 1 - left);
    std.mem.copy(i32, tmp, nums[left..right+1]);
    // Start and end indices of the left subarray
    var leftStart = left - left;
    var leftEnd = mid - left;
    // Start and end indices of the right subarray
    var rightStart = mid + 1 - left;
    var rightEnd = right - left;
    // i, j point to the first elements of the left and right subarrays
    var i = leftStart;
    var j = rightStart;
    // Merge left and right subarrays by overwriting the original array nums
    var k = left;
    while (k <= right) : (k += 1) {
        // If the left subarray is fully merged, select right element and j++
        if (i > leftEnd) {
            nums[k] = tmp[j];
            j += 1;
        // Otherwise, if right subarray is fully merged or left element <= right element, select left element and i++
        } else if  (j > rightEnd or tmp[i] <= tmp[j]) {
            nums[k] = tmp[i];
            i += 1;
        // Otherwise, if neither subarray is fully merged and left element > right element, select right element and j++
        } else {
            nums[k] = tmp[j];
            j += 1;
        }
    }
}

// Merge sort
fn mergeSort(nums: []i32, left: usize, right: usize) !void {
    // Termination condition
    if (left >= right) return;              // Terminate recursion when subarray length is 1
    // Divide and conquer stage
    var mid = left + (right - left) / 2;    // Calculate midpoint
    try mergeSort(nums, left, mid);         // Recurse left subarray
    try mergeSort(nums, mid + 1, right);    // Recurse right subarray
    // Merge stage
    try merge(nums, left, mid, right);
}

// Driver Code
pub fn main() !void {
    // Merge sort
    var nums = [_]i32{ 7, 3, 2, 6, 0, 1, 5, 4 };
    try mergeSort(&nums, 0, nums.len - 1);
    std.debug.print("Merge sort completed, nums = ", .{});
    inc.PrintUtil.printArray(i32, &nums);

    _ = try std.io.getStdIn().reader().readByte();
}
