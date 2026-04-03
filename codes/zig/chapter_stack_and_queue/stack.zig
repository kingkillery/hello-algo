// File: stack.zig
// Created Time: 2023-01-08
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

// Driver Code
pub fn main() !void {
    // Driver Code
    // In Zig, it's recommended to use ArrayList as a stack
    var stack = std.ArrayList(i32).init(std.heap.page_allocator);
    // Defer memory deallocation
    defer stack.deinit();

    // Python does not have a built-in stack class, we can use list as a stack
    try stack.append(1);
    try stack.append(3);
    try stack.append(2);
    try stack.append(5);
    try stack.append(4);
    std.debug.print("Stack stack = ", .{});
    inc.PrintUtil.printList(i32, stack);

    // Elements push onto stack
    var peek = stack.items[stack.items.len - 1];
    std.debug.print("\nStack top element peek = {}", .{peek});

    // Access top of the stack element
    var pop = stack.pop();
    std.debug.print("\nPopped element pop = {}, stack after pop = ", .{pop});
    inc.PrintUtil.printList(i32, stack);

    // Element pop from stack
    var size = stack.items.len;
    std.debug.print("\nStack size = {}", .{size});

    // Check if the stack is empty
    var is_empty = if (stack.items.len == 0) true else false;
    std.debug.print("\nIs stack empty = {}", .{is_empty});

    _ = try std.io.getStdIn().reader().readByte();
}
