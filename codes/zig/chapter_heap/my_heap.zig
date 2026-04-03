// File: my_heap.zig
// Created Time: 2023-01-14
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

// Simple heap implementation
pub fn MaxHeap(comptime T: type) type {
    return struct {
        const Self = @This();
        
        max_heap: ?std.ArrayList(T) = null,      // Use list instead of array, no need to consider capacity expansion

        // Constructor, build heap based on input list
        pub fn init(self: *Self, allocator: std.mem.Allocator, nums: []const T) !void {
            if (self.max_heap != null) return;
            self.max_heap = std.ArrayList(T).init(allocator);
            // Add list elements to heap as is
            try self.max_heap.?.appendSlice(nums);
            // Heapify all nodes except leaf nodes
            var i: usize = parent(self.size() - 1) + 1;
            while (i > 0) : (i -= 1) {
                try self.siftDown(i - 1);
            }
        }

        // Destructor, free memory
        pub fn deinit(self: *Self) void {
            if (self.max_heap != null) self.max_heap.?.deinit();
        }

        // Get index of left child node
        fn left(i: usize) usize {
            return 2 * i + 1;
        }

        // Get index of right child node
        fn right(i: usize) usize {
            return 2 * i + 2;
        }

        // Get index of parent node
        fn parent(i: usize) usize {
            // return (i - 1) / 2; // Use slice instead of array to avoid expansion issues
            return @divFloor(i - 1, 2);
        }

        // Swap elements
        fn swap(self: *Self, i: usize, j: usize) !void {
            var tmp = self.max_heap.?.items[i];
            try self.max_heap.?.replaceRange(i, 1, &[_]T{self.max_heap.?.items[j]});
            try self.max_heap.?.replaceRange(j, 1, &[_]T{tmp});
        }

        // Top element exits heap
        pub fn size(self: *Self) usize {
            return self.max_heap.?.items.len;
        }

        // Get heap size
        pub fn isEmpty(self: *Self) bool {
            return self.size() == 0;
        }

        // Access top element
        pub fn peek(self: *Self) T {
            return self.max_heap.?.items[0];
        }  

        // Get top element
        pub fn push(self: *Self, val: T) !void {
            // Add node
            try self.max_heap.?.append(val);
            // Heapify from bottom to top
            try self.siftUp(self.size() - 1);
        }  

        // Starting from node i, heapify from bottom to top
        fn siftUp(self: *Self, i_: usize) !void {
            var i = i_;
            while (true) {
                // Get parent node of node i
                var p = parent(i);
                // When "crossing root node" or "node needs no repair", end heapify
                if (p < 0 or self.max_heap.?.items[i] <= self.max_heap.?.items[p]) break;
                // Swap two nodes
                try self.swap(i, p);
                // Loop upward heapify
                i = p;
            }
        }

        // Element exits heap
        pub fn pop(self: *Self) !T {
            // Judgment handling
            if (self.isEmpty()) unreachable;
            // Swap the root node with the rightmost leaf node (swap the first element with the last element)
            try self.swap(0, self.size() - 1);
            // Insert node P between n1 -> n2
            var val = self.max_heap.?.pop();
            // Heapify from top to bottom
            try self.siftDown(0);
            // Return top element
            return val;
        } 

        // Starting from node i, heapify from top to bottom
        fn siftDown(self: *Self, i_: usize) !void {
            var i = i_;
            while (true) {
                // Determine the largest node among i, l, r, noted as ma
                var l = left(i);
                var r = right(i);
                var ma = i;
                if (l < self.size() and self.max_heap.?.items[l] > self.max_heap.?.items[ma]) ma = l;
                if (r < self.size() and self.max_heap.?.items[r] > self.max_heap.?.items[ma]) ma = r;
                // If node i is the largest or indices l, r are out of bounds, no further heapification needed, break
                if (ma == i) break;
                // Swap two nodes
                try self.swap(i, ma);
                // Loop downwards heapification
                i = ma;
            }
        }

        fn lessThan(context: void, a: T, b: T) std.math.Order {
            _ = context;
            return std.math.order(a, b);
        }

        fn greaterThan(context: void, a: T, b: T) std.math.Order {
            return lessThan(context, a, b).invert();
        }

        // Print heap (binary tree)
        pub fn print(self: *Self, mem_allocator: std.mem.Allocator) !void {
            const PQgt = std.PriorityQueue(T, void, greaterThan);
            var queue = PQgt.init(std.heap.page_allocator, {});
            defer queue.deinit();
            try queue.addSlice(self.max_heap.?.items);
            try inc.PrintUtil.printHeap(T, mem_allocator, queue);
        } 
    };
}

// Driver Code
pub fn main() !void {
    // Initialize memory allocator
    var mem_arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer mem_arena.deinit();
    const mem_allocator = mem_arena.allocator();

    // Driver Code
    var max_heap = MaxHeap(i32){};
    try max_heap.init(std.heap.page_allocator, &[_]i32{ 9, 8, 6, 6, 7, 5, 2, 1, 4, 3, 6, 2 });
    defer max_heap.deinit();
    std.debug.print("\nAfter building heap from input list\n", .{});
    try max_heap.print(mem_allocator);

    // Initialize max heap
    var peek = max_heap.peek();
    std.debug.print("\nTop element of heap = {}\n", .{peek});

    // Get top element
    const val = 7;
    try max_heap.push(val);
    std.debug.print("\nAfter adding element {} to the heap\n", .{val});
    try max_heap.print(mem_allocator);

    // Element enters heap
    peek = try max_heap.pop();
    std.debug.print("\nAfter popping element {} from heap\n", .{peek});
    try max_heap.print(mem_allocator);

    // Get heap size
    var size = max_heap.size();
    std.debug.print("\nHeap size = {}", .{size});

    // Get heap size
    var is_empty = max_heap.isEmpty();
    std.debug.print("\nIs heap empty {}\n", .{is_empty});

    _ = try std.io.getStdIn().reader().readByte();
}

