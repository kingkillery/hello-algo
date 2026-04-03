// File: climbing_stairs_backtrack.zig
// Created Time: 2023-07-15
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");

// Backtracking
fn backtrack(choices: []i32, state: i32, n: i32, res: std.ArrayList(i32)) void {
    // When climbing to the n-th stair, add 1 to the solution count
    if (state == n) {
        res.items[0] = res.items[0] + 1;
    }
    // Traverse all choices
    for (choices) |choice| {
        // Pruning: not allowed to go beyond the n-th stair
        if (state + choice > n) {
            continue;
        }
        // Attempt: make a choice, update state
        backtrack(choices, state + choice, n, res);
        // Backtrack
    }
}

// Climbing stairs: Backtracking
fn climbingStairsBacktrack(n: usize) !i32 {
    var choices = [_]i32{ 1, 2 }; // Pruning: not allowed to go beyond the n-th stair
    var state: i32 = 0; // Attempt: make choice, update state
    var res = std.ArrayList(i32).init(std.heap.page_allocator);
    defer res.deinit();
    try res.append(0); // Backtrack
    backtrack(&choices, state, @intCast(n), res);
    return res.items[0];
}

// Driver Code
pub fn main() !void {
    var n: usize = 9;

    var res = try climbingStairsBacktrack(n);
    std.debug.print("There are {} ways to climb {} stairs\n", .{ n, res });

    _ = try std.io.getStdIn().reader().readByte();
}
