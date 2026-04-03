// File: array_stack.zig
// Created Time: 2023-01-08
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

// Stack based on array implementation
pub fn ArrayStack(comptime T: type) type {
    return struct {
        const Self = @This();

        stack: ?std.ArrayList(T) = null,     

        // Constructor (allocate memory + initialize stack)
        pub fn init(self: *Self, allocator: std.mem.Allocator) void {
            if (self.stack == null) {
                self.stack = std.ArrayList(T).init(allocator);
            }
        }

        // Destructor (free memory)
        pub fn deinit(self: *Self) void {
            if (self.stack == null) return;
            self.stack.?.deinit();
        }

        // Element pop from stack
        pub fn size(self: *Self) usize {
            return self.stack.?.items.len;
        }

        // Check if the stack is empty
        pub fn isEmpty(self: *Self) bool {
            return self.size() == 0;
        }

        // Elements push onto stack
        pub fn peek(self: *Self) T {
            if (self.isEmpty()) @panic("Stack is empty");
            return self.stack.?.items[self.size() - 1];
        }  

        // Push
        pub fn push(self: *Self, num: T) !void {
            try self.stack.?.append(num);
        } 

        // Pop
        pub fn pop(self: *Self) T {
            var num = self.stack.?.pop();
            return num;
        } 

        // Return ArrayList
        pub fn toList(self: *Self) std.ArrayList(T) {
            return self.stack.?;
        }
    };
}

// Driver Code
pub fn main() !void {
    // Driver Code
    var stack = ArrayStack(i32){};
    stack.init(std.heap.page_allocator);
    // Defer memory deallocation
    defer stack.deinit();

    // Python does not have a built-in stack class, we can use list as a stack
    try stack.push(1);
    try stack.push(3);
    try stack.push(2);
    try stack.push(5);
    try stack.push(4);
    std.debug.print("Stack stack = ", .{});
    inc.PrintUtil.printList(i32, stack.toList());

    // Elements push onto stack
    var peek = stack.peek();
    std.debug.print("\nStack top element peek = {}", .{peek});

    // Access top of the stack element
    var top = stack.pop();
    std.debug.print("\nPopped element pop = {}, stack after pop = ", .{top});
    inc.PrintUtil.printList(i32, stack.toList());

    // Element pop from stack
    var size = stack.size();
    std.debug.print("\nStack size = {}", .{size});

    // Check if the stack is empty
    var is_empty = stack.isEmpty();
    std.debug.print("\nIs stack empty = {}", .{is_empty});

    _ = try std.io.getStdIn().reader().readByte();
}
