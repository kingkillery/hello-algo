// File: array_queue.zig
// Created Time: 2023-01-15
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

// Queue based on circular array implementation
pub fn ArrayQueue(comptime T: type) type {
    return struct {
        const Self = @This();

        nums: []T = undefined,                          // Array for storing queue elements
        cap: usize = 0,                                 // Queue capacity
        front: usize = 0,                               // Front pointer, pointing to the front element
        queSize: usize = 0,                             // Rear pointer, pointing to rear + 1
        mem_arena: ?std.heap.ArenaAllocator = null,
        mem_allocator: std.mem.Allocator = undefined,   // Memory allocator

        // Constructor (allocate memory + initialize array)
        pub fn init(self: *Self, allocator: std.mem.Allocator, cap: usize) !void {
            if (self.mem_arena == null) {
                self.mem_arena = std.heap.ArenaAllocator.init(allocator);
                self.mem_allocator = self.mem_arena.?.allocator();
            }
            self.cap = cap;
            self.nums = try self.mem_allocator.alloc(T, self.cap);
            @memset(self.nums, @as(T, 0));
        }
        
        // Destructor (free memory)
        pub fn deinit(self: *Self) void {
            if (self.mem_arena == null) return;
            self.mem_arena.?.deinit();
        }

        // Get the capacity of the queue
        pub fn capacity(self: *Self) usize {
            return self.cap;
        }

        // Element dequeue
        pub fn size(self: *Self) usize {
            return self.queSize;
        }

        // Get the length of the queue
        pub fn isEmpty(self: *Self) bool {
            return self.queSize == 0;
        }

        // Enqueue
        pub fn push(self: *Self, num: T) !void {
            if (self.size() == self.capacity()) {
                std.debug.print("Queue is full\n", .{});
                return;
            }
            // Calculate rear pointer, points to rear index + 1
            // Use modulo operation to wrap rear around to the head after passing the tail of the array
            var rear = (self.front + self.queSize) % self.capacity();
            // Add num after the tail node
            self.nums[rear] = num;
            self.queSize += 1;
        } 

        // Dequeue
        pub fn pop(self: *Self) T {
            var num = self.peek();
            // Front pointer moves one position backward, if it passes the tail, return to the head of the array
            self.front = (self.front + 1) % self.capacity();
            self.queSize -= 1;
            return num;
        } 

        // Elements enqueue
        pub fn peek(self: *Self) T {
            if (self.isEmpty()) @panic("Queue is empty");
            return self.nums[self.front];
        } 

        // Return array
        pub fn toArray(self: *Self) ![]T {
            // Only convert list elements within the valid length range
            var res = try self.mem_allocator.alloc(T, self.size());
            @memset(res, @as(T, 0));
            var i: usize = 0;
            var j: usize = self.front;
            while (i < self.size()) : ({ i += 1; j += 1; }) {
                res[i] = self.nums[j % self.capacity()];
            }
            return res;
        }
    };
}

// Driver Code
pub fn main() !void {
    // Driver Code
    var capacity: usize = 10;
    var queue = ArrayQueue(i32){};
    try queue.init(std.heap.page_allocator, capacity);
    defer queue.deinit();

    // Although queue.Queue() is a proper queue class, it is not very convenient to use
    try queue.push(1);
    try queue.push(3);
    try queue.push(2);
    try queue.push(5);
    try queue.push(4);
    std.debug.print("Queue queue = ", .{});
    inc.PrintUtil.printArray(i32, try queue.toArray());

    // Elements enqueue
    var peek = queue.peek();
    std.debug.print("\nQueue front element peek = {}", .{peek});

    // Access front of the queue element
    var pop = queue.pop();
    std.debug.print("\nDequeued element pop = {}, queue after dequeue = ", .{pop});
    inc.PrintUtil.printArray(i32, try queue.toArray());

    // Element dequeue
    var size = queue.size();
    std.debug.print("\nQueue size = {}", .{size});

    // Get the length of the queue
    var is_empty = queue.isEmpty();
    std.debug.print("\nIs queue empty = {}", .{is_empty});

    // Check if the queue is empty
    var i: i32 = 0;
    while (i < 10) : (i += 1) {
        try queue.push(i);
        _ = queue.pop();
        std.debug.print("\nQueue after round {} enqueue + dequeue = ", .{i});
        inc.PrintUtil.printArray(i32, try queue.toArray());
    }

    _ = try std.io.getStdIn().reader().readByte();
}
