// File: edit_distance.zig
// Created Time: 2023-07-15
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");

// Edit distance: Brute-force search
fn editDistanceDFS(comptime s: []const u8, comptime t: []const u8, i: usize, j: usize) i32 {
    // If both s and t are empty, return 0
    if (i == 0 and j == 0) {
        return 0;
    }
    // If s is empty, return length of t
    if (i == 0) {
        return @intCast(j);
    }
    // If t is empty, return length of s
    if (j == 0) {
        return @intCast(i);
    }
    // If two characters are equal, skip both characters
    if (s[i - 1] == t[j - 1]) {
        return editDistanceDFS(s, t, i - 1, j - 1);
    }
    // Minimum edit steps = minimum edit steps of insert, delete, replace + 1
    var insert = editDistanceDFS(s, t, i, j - 1);
    var delete = editDistanceDFS(s, t, i - 1, j);
    var replace = editDistanceDFS(s, t, i - 1, j - 1);
    // Return minimum edit steps
    return @min(@min(insert, delete), replace) + 1;
}

// Edit distance: Memoization search
fn editDistanceDFSMem(comptime s: []const u8, comptime t: []const u8, mem: anytype, i: usize, j: usize) i32 {
    // If both s and t are empty, return 0
    if (i == 0 and j == 0) {
        return 0;
    }
    // If s is empty, return length of t
    if (i == 0) {
        return @intCast(j);
    }
    // If t is empty, return length of s
    if (j == 0) {
        return @intCast(i);
    }
    // If there's a record, return it directly
    if (mem[i][j] != -1) {
        return mem[i][j];
    }
    // If two characters are equal, skip both characters
    if (s[i - 1] == t[j - 1]) {
        return editDistanceDFSMem(s, t, mem, i - 1, j - 1);
    }
    // Minimum edit steps = minimum edit steps of insert, delete, replace + 1
    var insert = editDistanceDFSMem(s, t, mem, i, j - 1);
    var delete = editDistanceDFSMem(s, t, mem, i - 1, j);
    var replace = editDistanceDFSMem(s, t, mem, i - 1, j - 1);
    // Record and return minimum edit steps
    mem[i][j] = @min(@min(insert, delete), replace) + 1;
    return mem[i][j];
}

// Edit distance: Dynamic programming
fn editDistanceDP(comptime s: []const u8, comptime t: []const u8) i32 {
    comptime var n = s.len;
    comptime var m = t.len;
    var dp = [_][m + 1]i32{[_]i32{0} ** (m + 1)} ** (n + 1);
    // State transition: first row and first column
    for (1..n + 1) |i| {
        dp[i][0] = @intCast(i);
    }
    for (1..m + 1) |j| {
        dp[0][j] = @intCast(j);
    }
    // State transition: rest of the rows and columns
    for (1..n + 1) |i| {
        for (1..m + 1) |j| {
            if (s[i - 1] == t[j - 1]) {
                // If two characters are equal, skip both characters
                dp[i][j] = dp[i - 1][j - 1];
            } else {
                // Minimum edit steps = minimum edit steps of insert, delete, replace + 1
                dp[i][j] = @min(@min(dp[i][j - 1], dp[i - 1][j]), dp[i - 1][j - 1]) + 1;
            }
        }
    }
    return dp[n][m];
}

// Edit distance: Space-optimized dynamic programming
fn editDistanceDPComp(comptime s: []const u8, comptime t: []const u8) i32 {
    comptime var n = s.len;
    comptime var m = t.len;
    var dp = [_]i32{0} ** (m + 1);
    // State transition: first row
    for (1..m + 1) |j| {
        dp[j] = @intCast(j);
    }
    // State transition: rest of the rows
    for (1..n + 1) |i| {
        // State transition: first column
        var leftup = dp[0]; // Temporarily store dp[i-1, j-1]
        dp[0] = @intCast(i);
        // State transition: rest of the columns
        for (1..m + 1) |j| {
            var temp = dp[j];
            if (s[i - 1] == t[j - 1]) {
                // If two characters are equal, skip both characters
                dp[j] = leftup;
            } else {
                // Minimum edit steps = minimum edit steps of insert, delete, replace + 1
                dp[j] = @min(@min(dp[j - 1], dp[j]), leftup) + 1;
            }
            leftup = temp; // Update to dp[i-1, j-1] for the next round
        }
    }
    return dp[m];
}

// Driver Code
pub fn main() !void {
    const s = "bag";
    const t = "pack";
    comptime var n = s.len;
    comptime var m = t.len;

    // Driver Code
    var res = editDistanceDFS(s, t, n, m);
    std.debug.print("Minimum edits to change {s} to {s} = {}\n", .{ s, t, res });

    // Memoization search
    var mem = [_][m + 1]i32{[_]i32{-1} ** (m + 1)} ** (n + 1);
    res = editDistanceDFSMem(s, t, @constCast(&mem), n, m);
    std.debug.print("Minimum edits to change {s} to {s} = {}\n", .{ s, t, res });

    // Driver Code
    res = editDistanceDP(s, t);
    std.debug.print("Minimum edits to change {s} to {s} = {}\n", .{ s, t, res });

    // Dynamic programming
    res = editDistanceDPComp(s, t);
    std.debug.print("Minimum edits to change {s} to {s} = {}\n", .{ s, t, res });

    _ = try std.io.getStdIn().reader().readByte();
}
