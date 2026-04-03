// File: quick_sort.zig
// Created Time: 2023-01-15
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

// Quick sort class
const QuickSort = struct {

    // Swap elements
    pub fn swap(nums: []i32, i: usize, j: usize) void {
        var tmp = nums[i];
        nums[i] = nums[j];
        nums[j] = tmp;
    }

    // Sentinel partition
    pub fn partition(nums: []i32, left: usize, right: usize) usize {
        // Use nums[left] as the pivot
        var i = left;
        var j = right;
        while (i < j) {
            while (i < j and nums[j] >= nums[left]) j -= 1; // Find the first element less than the pivot from right to left
            while (i < j and nums[i] <= nums[left]) i += 1; // Find the first element greater than the pivot from left to right
            swap(nums, i, j);   // Swap these two elements
        }
        swap(nums, i, left);    // Swap the pivot to the boundary between the two subarrays
        return i;               // Return the index of the pivot
    }

    // Driver Code
    pub fn quickSort(nums: []i32, left: usize, right: usize) void {
        // Terminate recursion when subarray length is 1
        if (left >= right) return;
        // Sentinel partition
        var pivot = partition(nums, left, right);
        // Recursively process the left subarray and right subarray
        quickSort(nums, left, pivot - 1);
        quickSort(nums, pivot + 1, right);
    }
};

// Quick sort class (median pivot optimization)
const QuickSortMedian = struct {

    // Swap elements
    pub fn swap(nums: []i32, i: usize, j: usize) void {
        var tmp = nums[i];
        nums[i] = nums[j];
        nums[j] = tmp;
    }

    // Select the median of three candidate elements
    pub fn medianThree(nums: []i32, left: usize, mid: usize, right: usize) usize {
        var l = nums[left];
        var m = nums[mid];
        var r = nums[right];
        if ((l <= m && m <= r) || (r <= m && m <= l))
            return mid; // m is between l and r
        if ((m <= l && l <= r) || (r <= l && l <= m))
            return left; // l is between m and r
        return right;
    }

    // Sentinel partition (median of three)
    pub fn partition(nums: []i32, left: usize, right: usize) usize {
        // Select the median of three candidate elements
        var med = medianThree(nums, left, (left + right) / 2, right);
        // Swap the median to the array's leftmost position
        swap(nums, left, med);
        // Use nums[left] as the pivot
        var i = left;
        var j = right;
        while (i < j) {
            while (i < j and nums[j] >= nums[left]) j -= 1; // Find the first element less than the pivot from right to left
            while (i < j and nums[i] <= nums[left]) i += 1; // Find the first element greater than the pivot from left to right
            swap(nums, i, j);   // Swap these two elements
        }
        swap(nums, i, left);    // Swap the pivot to the boundary between the two subarrays
        return i;               // Return the index of the pivot
    }

    // Driver Code
    pub fn quickSort(nums: []i32, left: usize, right: usize) void {
        // Terminate recursion when subarray length is 1
        if (left >= right) return;
        // Sentinel partition
        var pivot = partition(nums, left, right);
        if (pivot == 0) return;
        // Recursively process the left subarray and right subarray
        quickSort(nums, left, pivot - 1);
        quickSort(nums, pivot + 1, right);
    }
};

// Quick sort class (recursion depth optimization)
const QuickSortTailCall = struct {

    // Swap elements
    pub fn swap(nums: []i32, i: usize, j: usize) void {
        var tmp = nums[i];
        nums[i] = nums[j];
        nums[j] = tmp;
    }

    // Sentinel partition
    pub fn partition(nums: []i32, left: usize, right: usize) usize {
        // Use nums[left] as the pivot
        var i = left;
        var j = right;
        while (i < j) {
            while (i < j and nums[j] >= nums[left]) j -= 1; // Find the first element less than the pivot from right to left
            while (i < j and nums[i] <= nums[left]) i += 1; // Find the first element greater than the pivot from left to right
            swap(nums, i, j);   // Swap these two elements
        }
        swap(nums, i, left);    // Swap the pivot to the boundary between the two subarrays
        return i;               // Return the index of the pivot
    }

    // Quick sort (median pivot optimization)
    pub fn quickSort(nums: []i32, left_: usize, right_: usize) void {
        var left = left_;
        var right = right_;
        // Terminate recursion when subarray length is 1
        while (left < right) {
            // Sentinel partition operation
            var pivot = partition(nums, left, right);
            // Perform quick sort on the shorter of the two subarrays
            if (pivot - left < right - pivot) {
                quickSort(nums, left, pivot - 1);   // Recursively sort the left subarray
                left = pivot + 1;                   // Remaining unsorted interval is [pivot + 1, right]
            } else {
                quickSort(nums, pivot + 1, right);  // Recursively sort the right subarray
                right = pivot - 1;                  // Remaining unsorted interval is [left, pivot - 1]
            }
        }
    }
};

// Driver Code
pub fn main() !void {
    // Driver Code
    var nums = [_]i32{ 2, 4, 1, 0, 3, 5 };
    QuickSort.quickSort(&nums, 0, nums.len - 1);
    std.debug.print("Quick sort completed, nums = ", .{});
    inc.PrintUtil.printArray(i32, &nums);

    // Quick sort
    var nums1 = [_]i32{ 2, 4, 1, 0, 3, 5 };
    QuickSortMedian.quickSort(&nums1, 0, nums1.len - 1);
    std.debug.print("\nQuick sort (median pivot) completed, nums = ", .{});
    inc.PrintUtil.printArray(i32, &nums1);

    // Quick sort (median pivot optimization)
    var nums2 = [_]i32{ 2, 4, 1, 0, 3, 5 };
    QuickSortTailCall.quickSort(&nums2, 0, nums2.len - 1);
    std.debug.print("\nQuick sort (tail recursion optimization) completed, nums = ", .{});
    inc.PrintUtil.printArray(i32, &nums2);
    
    _ = try std.io.getStdIn().reader().readByte();
}