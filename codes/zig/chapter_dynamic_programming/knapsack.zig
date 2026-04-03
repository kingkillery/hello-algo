// File: knapsack.zig
// Created Time: 2023-07-15
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");

// 0-1 knapsack: Brute-force search
fn knapsackDFS(wgt: []i32, val: []i32, i: usize, c: usize) i32 {
    // If all items have been selected or knapsack has no remaining capacity, return value 0
    if (i == 0 or c == 0) {
        return 0;
    }
    // If exceeds knapsack capacity, can only choose not to put it in
    if (wgt[i - 1] > c) {
        return knapsackDFS(wgt, val, i - 1, c);
    }
    // Calculate the maximum value of not putting in and putting in item i
    var no = knapsackDFS(wgt, val, i - 1, c);
    var yes = knapsackDFS(wgt, val, i - 1, c - @as(usize, @intCast(wgt[i - 1]))) + val[i - 1];
    // Return the larger value of the two options
    return @max(no, yes);
}

// 0-1 knapsack: Memoization search
fn knapsackDFSMem(wgt: []i32, val: []i32, mem: anytype, i: usize, c: usize) i32 {
    // If all items have been selected or knapsack has no remaining capacity, return value 0
    if (i == 0 or c == 0) {
        return 0;
    }
    // If there's a record, return it directly
    if (mem[i][c] != -1) {
        return mem[i][c];
    }
    // If exceeds knapsack capacity, can only choose not to put it in
    if (wgt[i - 1] > c) {
        return knapsackDFSMem(wgt, val, mem, i - 1, c);
    }
    // Calculate the maximum value of not putting in and putting in item i
    var no = knapsackDFSMem(wgt, val, mem, i - 1, c);
    var yes = knapsackDFSMem(wgt, val, mem, i - 1, c - @as(usize, @intCast(wgt[i - 1]))) + val[i - 1];
    // Record and return the larger value of the two options
    mem[i][c] = @max(no, yes);
    return mem[i][c];
}

// 0-1 knapsack: Dynamic programming
fn knapsackDP(comptime wgt: []i32, val: []i32, comptime cap: usize) i32 {
    comptime var n = wgt.len;
    // Initialize dp table
    var dp = [_][cap + 1]i32{[_]i32{0} ** (cap + 1)} ** (n + 1);
    // State transition
    for (1..n + 1) |i| {
        for (1..cap + 1) |c| {
            if (wgt[i - 1] > c) {
                // If exceeds knapsack capacity, don't select item i
                dp[i][c] = dp[i - 1][c];
            } else {
                // The larger value between not selecting and selecting item i
                dp[i][c] = @max(dp[i - 1][c], dp[i - 1][c - @as(usize, @intCast(wgt[i - 1]))] + val[i - 1]);
            }
        }
    }
    return dp[n][cap];
}

// 0-1 knapsack: Space-optimized dynamic programming
fn knapsackDPComp(wgt: []i32, val: []i32, comptime cap: usize) i32 {
    var n = wgt.len;
    // Initialize dp table
    var dp = [_]i32{0} ** (cap + 1);
    // State transition
    for (1..n + 1) |i| {
        // Traverse in reverse order
        var c = cap;
        while (c > 0) : (c -= 1) {
            if (wgt[i - 1] < c) {
                // The larger value between not selecting and selecting item i
                dp[c] = @max(dp[c], dp[c - @as(usize, @intCast(wgt[i - 1]))] + val[i - 1]);
            }
        }
    }
    return dp[cap];
}

// Driver Code
pub fn main() !void {
    comptime var wgt = [_]i32{ 10, 20, 30, 40, 50 };
    comptime var val = [_]i32{ 50, 120, 150, 210, 240 };
    comptime var cap = 50;
    comptime var n = wgt.len;

    // Driver Code
    var res = knapsackDFS(&wgt, &val, n, cap);
    std.debug.print("Maximum item value within knapsack capacity = {}\n", .{res});

    // Memoization search
    var mem = [_][cap + 1]i32{[_]i32{-1} ** (cap + 1)} ** (n + 1);
    res = knapsackDFSMem(&wgt, &val, @constCast(&mem), n, cap);
    std.debug.print("Maximum item value within knapsack capacity = {}\n", .{res});

    // Driver Code
    res = knapsackDP(&wgt, &val, cap);
    std.debug.print("Maximum item value within knapsack capacity = {}\n", .{res});

    // Dynamic programming
    res = knapsackDPComp(&wgt, &val, cap);
    std.debug.print("Maximum item value within knapsack capacity = {}\n", .{res});

    _ = try std.io.getStdIn().reader().readByte();
}
