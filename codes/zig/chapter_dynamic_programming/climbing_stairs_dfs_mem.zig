// File: climbing_stairs_dfs_mem.zig
// Created Time: 2023-07-15
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");

// Brute-force search
fn dfs(i: usize, mem: []i32) i32 {
    // Known dp[1] and dp[2], return them
    if (i == 1 or i == 2) {
        return @intCast(i);
    }
    // If record dp[i] exists, return it directly
    if (mem[i] != -1) {
        return mem[i];
    }
    // dp[i] = dp[i-1] + dp[i-2]
    var count = dfs(i - 1, mem) + dfs(i - 2, mem);
    // dp[i] = dp[i-1] + dp[i-2]
    mem[i] = count;
    return count;
}

// Record dp[i]
fn climbingStairsDFSMem(comptime n: usize) i32 {
    // Climbing stairs: Memoization search
    var mem = [_]i32{ -1 } ** (n + 1);
    return dfs(n, &mem);
}

// Driver Code
pub fn main() !void {
    comptime var n: usize = 9;

    var res = climbingStairsDFSMem(n);
    std.debug.print("There are {} ways to climb {} stairs\n", .{ n, res });

    _ = try std.io.getStdIn().reader().readByte();
}
