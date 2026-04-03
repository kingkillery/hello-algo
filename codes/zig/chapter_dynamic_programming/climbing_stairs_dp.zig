// File: climbing_stairs_dp.zig
// Created Time: 2023-07-15
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");

// Climbing stairs: Dynamic programming
fn climbingStairsDP(comptime n: usize) i32 {
    // Known dp[1] and dp[2], return them
    if (n == 1 or n == 2) {
        return @intCast(n);
    }
    // Initialize dp table, used to store solutions to subproblems
    var dp = [_]i32{-1} ** (n + 1);
    // Initial state: preset the solution to the smallest subproblem
    dp[1] = 1;
    dp[2] = 2;
    // State transition: gradually solve larger subproblems from smaller ones
    for (3..n + 1) |i| {
        dp[i] = dp[i - 1] + dp[i - 2];
    }
    return dp[n];
}

// Climbing stairs: Space-optimized dynamic programming
fn climbingStairsDPComp(comptime n: usize) i32 {
    if (n == 1 or n == 2) {
        return @intCast(n);
    }
    var a: i32 = 1;
    var b: i32 = 2;
    for (3..n + 1) |_| {
        var tmp = b;
        b = a + b;
        a = tmp;
    }
    return b;
}

// Driver Code
pub fn main() !void {
    comptime var n: usize = 9;

    var res = climbingStairsDP(n);
    std.debug.print("There are {} ways to climb {} stairs\n", .{ n, res });

    res = climbingStairsDPComp(n);
    std.debug.print("There are {} ways to climb {} stairs\n", .{ n, res });

    _ = try std.io.getStdIn().reader().readByte();
}
