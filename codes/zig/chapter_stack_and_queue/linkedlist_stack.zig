// File: linkedlist_stack.zig
// Created Time: 2023-01-08
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

// Stack based on linked list implementation
pub fn LinkedListStack(comptime T: type) type {
    return struct {
        const Self = @This();

        stack_top: ?*inc.ListNode(T) = null,             // Use head node as stack top
        stk_size: usize = 0,                             // Stack length
        mem_arena: ?std.heap.ArenaAllocator = null,
        mem_allocator: std.mem.Allocator = undefined,    // Memory allocator

        // Constructor (allocate memory + initialize stack)
        pub fn init(self: *Self, allocator: std.mem.Allocator) !void {
            if (self.mem_arena == null) {
                self.mem_arena = std.heap.ArenaAllocator.init(allocator);
                self.mem_allocator = self.mem_arena.?.allocator();
            }
            self.stack_top = null;
            self.stk_size = 0;
        }

        // Destructor (free memory)
        pub fn deinit(self: *Self) void {
            if (self.mem_arena == null) return;
            self.mem_arena.?.deinit();
        }

        // Element pop from stack
        pub fn size(self: *Self) usize {
            return self.stk_size;
        }

        // Check if the stack is empty
        pub fn isEmpty(self: *Self) bool {
            return self.size() == 0;
        }

        // Elements push onto stack
        pub fn peek(self: *Self) T {
            if (self.size() == 0) @panic("Stack is empty");
            return self.stack_top.?.val;
        }  

        // Push
        pub fn push(self: *Self, num: T) !void {
            var node = try self.mem_allocator.create(inc.ListNode(T));
            node.init(num);
            node.next = self.stack_top;
            self.stack_top = node;
            self.stk_size += 1;
        } 

        // Pop
        pub fn pop(self: *Self) T {
            var num = self.peek();
            self.stack_top = self.stack_top.?.next;
            self.stk_size -= 1;
            return num;
        } 

        // Convert stack to array
        pub fn toArray(self: *Self) ![]T {
            var node = self.stack_top;
            var res = try self.mem_allocator.alloc(T, self.size());
            @memset(res, @as(T, 0));
            var i: usize = 0;
            while (i < res.len) : (i += 1) {
                res[res.len - i - 1] = node.?.val;
                node = node.?.next;
            }
            return res;
        }
    };
}

// Driver Code
pub fn main() !void {
    // Driver Code
    var stack = LinkedListStack(i32){};
    try stack.init(std.heap.page_allocator);
    // Defer memory deallocation
    defer stack.deinit();

    // Python does not have a built-in stack class, we can use list as a stack
    try stack.push(1);
    try stack.push(3);
    try stack.push(2);
    try stack.push(5);
    try stack.push(4);
    std.debug.print("Stack stack = ", .{});
    inc.PrintUtil.printArray(i32, try stack.toArray());

    // Elements push onto stack
    var peek = stack.peek();
    std.debug.print("\nStack top element top = {}", .{peek});

    // Access top of the stack element
    var pop = stack.pop();
    std.debug.print("\nPopped element pop = {}, stack after pop = ", .{pop});
    inc.PrintUtil.printArray(i32, try stack.toArray());

    // Element pop from stack
    var size = stack.size();
    std.debug.print("\nStack size = {}", .{size});

    // Check if the stack is empty
    var is_empty = stack.isEmpty();
    std.debug.print("\nIs stack empty = {}", .{is_empty});

    _ = try std.io.getStdIn().reader().readByte();
}

