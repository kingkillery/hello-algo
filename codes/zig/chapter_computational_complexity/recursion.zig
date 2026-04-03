// File: recursion.zig
// Created Time: 2023-09-27
// Author: QiLOL (pikaqqpika@gmail.com), CreatorMetaSky (creator_meta_sky@163.com)

const std = @import("std");

// Recursive function
fn recur(n: i32) i32 {
    // Termination condition
    if (n == 1) {
        return 1;
    }
    // Recurse: recursive call
    const res = recur(n - 1);
    // Return: return result
    return n + res;
}

// Simulate recursion using iteration
fn forLoopRecur(comptime n: i32) i32 {
    // Use an explicit stack to simulate the system call stack
    var stack: [n]i32 = undefined;
    var res: i32 = 0;
    // Recurse: recursive call
    var i: usize = n;
    while (i > 0) {
        stack[i - 1] = @intCast(i);
        i -= 1;
    }
    // Return: return result
    var index: usize = n;
    while (index > 0) {
        index -= 1;
        res += stack[index];
    }
    // res = 1+2+3+...+n
    return res;
}

// Tail recursion function
fn tailRecur(n: i32, res: i32) i32 {
    // Termination condition
    if (n == 0) {
        return res;
    }
    // Termination condition
    return tailRecur(n - 1, res + n);
}

// Fibonacci sequence
fn fib(n: i32) i32 {
    // Fibonacci sequence: recursion
    if (n == 1 or n == 2) {
        return n - 1;
    }
    // Termination condition f(1) = 0, f(2) = 1
    const res: i32 = fib(n - 1) + fib(n - 2);
    // Recursive call f(n) = f(n-1) + f(n-2)
    return res;
}

// Driver Code
pub fn run() void {
    const n: i32 = 5;
    var res: i32 = 0;

    res = recur(n);
    std.debug.print("Sum result of the recursive function, res = {}\n", .{recur(n)});

    res = forLoopRecur(n);
    std.debug.print("Sum result using iteration to simulate recursion, res = {}\n", .{forLoopRecur(n)});

    res = tailRecur(n, 0);
    std.debug.print("Sum result of the tail recursion function, res = {}\n", .{tailRecur(n, 0)});

    res = fib(n);
    std.debug.print("The {}th Fibonacci number is {}\n", .{ n, fib(n) });

    std.debug.print("\n", .{});
}

pub fn main() void {
    run();
}

test "recursion" {
    run();
}
