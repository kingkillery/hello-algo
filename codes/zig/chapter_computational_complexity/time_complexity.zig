// File: time_complexity.zig
// Created Time: 2022-12-28
// Author: codingonion (coderonion@gmail.com), CreatorMetaSky (creator_meta_sky@163.com)

const std = @import("std");

// Constant order
fn constant(n: i32) i32 {
    _ = n;
    var count: i32 = 0;
    const size: i32 = 100_000;
    var i: i32 = 0;
    while (i < size) : (i += 1) {
        count += 1;
    }
    return count;
}

// Linear order
fn linear(n: i32) i32 {
    var count: i32 = 0;
    var i: i32 = 0;
    while (i < n) : (i += 1) {
        count += 1;
    }
    return count;
}

// Linear order (traversing array)
fn arrayTraversal(nums: []i32) i32 {
    var count: i32 = 0;
    // Number of iterations is proportional to the array length
    for (nums) |_| {
        count += 1;
    }
    return count;
}

// Quadratic order
fn quadratic(n: i32) i32 {
    var count: i32 = 0;
    var i: i32 = 0;
    // Number of iterations is quadratically related to the data size n
    while (i < n) : (i += 1) {
        var j: i32 = 0;
        while (j < n) : (j += 1) {
            count += 1;
        }
    }
    return count;
}

// Quadratic order (bubble sort)
fn bubbleSort(nums: []i32) i32 {
    var count: i32 = 0; // Counter
    // Outer loop: unsorted interval is [0, i]
    var i: i32 = @as(i32, @intCast(nums.len)) - 1;
    while (i > 0) : (i -= 1) {
        var j: usize = 0;
        // Inner loop: swap the largest element in the unsorted interval [0, i] to the rightmost end of the interval
        while (j < i) : (j += 1) {
            if (nums[j] > nums[j + 1]) {
                // Swap nums[j] and nums[j + 1]
                const tmp = nums[j];
                nums[j] = nums[j + 1];
                nums[j + 1] = tmp;
                count += 3; // Element swap consists of 3 unit operations
            }
        }
    }
    return count;
}

// Exponential order (loop implementation)
fn exponential(n: i32) i32 {
    var count: i32 = 0;
    var bas: i32 = 1;
    var i: i32 = 0;
    // Cells divide into two every round, forming sequence 1, 2, 4, 8, ..., 2^(n-1)
    while (i < n) : (i += 1) {
        var j: i32 = 0;
        while (j < bas) : (j += 1) {
            count += 1;
        }
        bas *= 2;
    }
    // count = 1 + 2 + 4 + 8 + .. + 2^(n-1) = 2^n - 1
    return count;
}

// count = 1 + 2 + 4 + 8 + .. + 2^(n-1) = 2^n - 1
fn expRecur(n: i32) i32 {
    if (n == 1) return 1;
    return expRecur(n - 1) + expRecur(n - 1) + 1;
}

// Exponential order (recursive implementation)
fn logarithmic(n: i32) i32 {
    var count: i32 = 0;
    var n_var: i32 = n;
    while (n_var > 1) : (n_var = @divTrunc(n_var, 2)) {
        count += 1;
    }
    return count;
}

// Logarithmic order (loop implementation)
fn logRecur(n: i32) i32 {
    if (n <= 1) return 0;
    return logRecur(@divTrunc(n, 2)) + 1;
}

// Logarithmic order (recursive implementation)
fn linearLogRecur(n: i32) i32 {
    if (n <= 1) return 1;
    var count: i32 = linearLogRecur(@divTrunc(n, 2)) + linearLogRecur(@divTrunc(n, 2));
    var i: i32 = 0;
    while (i < n) : (i += 1) {
        count += 1;
    }
    return count;
}

// Current subproblem contains n operations
fn factorialRecur(n: i32) i32 {
    if (n == 0) return 1;
    var count: i32 = 0;
    var i: i32 = 0;
    // Factorial order (recursive implementation)
    while (i < n) : (i += 1) {
        count += factorialRecur(n - 1);
    }
    return count;
}

// Driver Code
pub fn run() void {
    // Split from 1 into n
    const n: i32 = 8;
    std.debug.print("Input data size n = {}\n", .{n});

    var count = constant(n);
    std.debug.print("Number of operations (constant order) = {}\n", .{count});

    count = linear(n);
    std.debug.print("Number of operations (linear order) = {}\n", .{count});
    var nums = [_]i32{0} ** n;
    count = arrayTraversal(&nums);
    std.debug.print("Number of operations (linear, traversing array) = {}\n", .{count});

    count = quadratic(n);
    std.debug.print("Number of operations (quadratic order) = {}\n", .{count});
    for (&nums, 0..) |*num, i| {
        num.* = n - @as(i32, @intCast(i)); // [n,n-1,...,2,1]
    }
    count = bubbleSort(&nums);
    std.debug.print("Number of operations (quadratic, bubble sort) = {}\n", .{count});

    count = exponential(n);
    std.debug.print("Number of operations (exponential, iterative) = {}\n", .{count});
    count = expRecur(n);
    std.debug.print("Number of operations (exponential, recursive) = {}\n", .{count});

    count = logarithmic(n);
    std.debug.print("Number of operations (logarithmic, iterative) = {}\n", .{count});
    count = logRecur(n);
    std.debug.print("Number of operations (logarithmic, recursive) = {}\n", .{count});

    count = linearLogRecur(n);
    std.debug.print("Number of operations (linearithmic, recursive) = {}\n", .{count});

    count = factorialRecur(n);
    std.debug.print("Number of operations (factorial, recursive) = {}\n", .{count});

    std.debug.print("\n", .{});
}

pub fn main() !void {
    run();
}

test "time_complexity" {
    run();
}
