// File: linkedlist_deque.zig
// Created Time: 2023-01-15
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

// Doubly linked list node
pub fn ListNode(comptime T: type) type {
    return struct {
        const Self = @This();
        
        val: T = undefined,     // Node value
        next: ?*Self = null,    // Successor node pointer
        prev: ?*Self = null,    // Predecessor node pointer

        // Initialize a list node with specific value
        pub fn init(self: *Self, x: i32) void {
            self.val = x;
            self.next = null;
            self.prev = null;
        }
    };
}

// Double-ended queue based on doubly linked list implementation
pub fn LinkedListDeque(comptime T: type) type {
    return struct {
        const Self = @This();

        front: ?*ListNode(T) = null,                    // Head node front
        rear: ?*ListNode(T) = null,                     // Tail node rear
        que_size: usize = 0,                             // Length of the double-ended queue
        mem_arena: ?std.heap.ArenaAllocator = null,
        mem_allocator: std.mem.Allocator = undefined,   // Memory allocator

        // Constructor (allocate memory + initialize queue)
        pub fn init(self: *Self, allocator: std.mem.Allocator) !void {
            if (self.mem_arena == null) {
                self.mem_arena = std.heap.ArenaAllocator.init(allocator);
                self.mem_allocator = self.mem_arena.?.allocator();
            }
            self.front = null;
            self.rear = null;
            self.que_size = 0;
        }

        // Destructor (free memory)
        pub fn deinit(self: *Self) void {
            if (self.mem_arena == null) return;
            self.mem_arena.?.deinit();
        }

        // Elements dequeue
        pub fn size(self: *Self) usize {
            return self.que_size;
        }

        // Get the length of the double-ended queue
        pub fn isEmpty(self: *Self) bool {
            return self.size() == 0;
        }

        // Enqueue operation
        pub fn push(self: *Self, num: T, is_front: bool) !void {
            var node = try self.mem_allocator.create(ListNode(T));
            node.init(num);
            // If the linked list is empty, make both front and rear point to node
            if (self.isEmpty()) {
                self.front = node;
                self.rear = node;
            // Front of the queue enqueue operation
            } else if (is_front) {
                // Add node to the head of the linked list
                self.front.?.prev = node;
                node.next = self.front;
                self.front = node;  // Update head node
            // Rear of the queue enqueue operation
            } else {
                // Add node to the tail of the linked list
                self.rear.?.next = node;
                node.prev = self.rear;
                self.rear = node;   // Update tail node
            }
            self.que_size += 1;      // Update queue length
        } 

        // Front of the queue enqueue
        pub fn pushFirst(self: *Self, num: T) !void {
            try self.push(num, true);
        } 

        // Rear of the queue enqueue
        pub fn pushLast(self: *Self, num: T) !void {
            try self.push(num, false);
        } 
        
        // Dequeue operation
        pub fn pop(self: *Self, is_front: bool) T {
            if (self.isEmpty()) @panic("Double-ended queue is empty");
            var val: T = undefined;
            // Front of the queue dequeue operation
            if (is_front) {
                val = self.front.?.val;     // Temporarily store head node value
                // Delete head node
                var fNext = self.front.?.next;
                if (fNext != null) {
                    fNext.?.prev = null;
                    self.front.?.next = null;
                }
                self.front = fNext;         // Update head node
            // Rear of the queue dequeue operation
            } else {
                val = self.rear.?.val;      // Temporarily store tail node value
                // Delete tail node
                var rPrev = self.rear.?.prev;
                if (rPrev != null) {
                    rPrev.?.next = null;
                    self.rear.?.prev = null;
                }
                self.rear = rPrev;          // Update tail node
            }
            self.que_size -= 1;              // Update queue length
            return val;
        } 

        // Front of the queue dequeue
        pub fn popFirst(self: *Self) T {
            return self.pop(true);
        } 

        // Rear of the queue dequeue
        pub fn popLast(self: *Self) T {
            return self.pop(false);
        } 

        // Elements enqueue
        pub fn peekFirst(self: *Self) T {
            if (self.isEmpty()) @panic("Double-ended queue is empty");
            return self.front.?.val;
        }  

        // Access rear of the queue element
        pub fn peekLast(self: *Self) T {
            if (self.isEmpty()) @panic("Double-ended queue is empty");
            return self.rear.?.val;
        }

        // Return array for printing
        pub fn toArray(self: *Self) ![]T {
            var node = self.front;
            var res = try self.mem_allocator.alloc(T, self.size());
            @memset(res, @as(T, 0));
            var i: usize = 0;
            while (i < res.len) : (i += 1) {
                res[i] = node.?.val;
                node = node.?.next;
            }
            return res;
        }
    };
}

// Driver Code
pub fn main() !void {
    // Driver Code
    var deque = LinkedListDeque(i32){};
    try deque.init(std.heap.page_allocator);
    defer deque.deinit();
    try deque.pushLast(3);
    try deque.pushLast(2);
    try deque.pushLast(5);
    std.debug.print("Double-ended queue deque = ", .{});
    inc.PrintUtil.printArray(i32, try deque.toArray());

    // Initialize double-ended queue
    var peek_first = deque.peekFirst();
    std.debug.print("\nQueue front element peek_first = {}", .{peek_first});
    var peek_last = deque.peekLast();
    std.debug.print("\nQueue rear element peek_last = {}", .{peek_last});

    // Although queue.Queue() is a proper queue class, it is not very convenient to use
    try deque.pushLast(4);
    std.debug.print("\nAfter adding element 4 to the rear, deque = ", .{});
    inc.PrintUtil.printArray(i32, try deque.toArray());
    try deque.pushFirst(1);
    std.debug.print("\nAfter adding element 1 to the front, deque = ", .{});
    inc.PrintUtil.printArray(i32, try deque.toArray());

    // Access front of the queue element
    var pop_last = deque.popLast();
    std.debug.print("\nRear dequeue element = {}, deque after rear dequeue = ", .{pop_last});
    inc.PrintUtil.printArray(i32, try deque.toArray());
    var pop_first = deque.popFirst();
    std.debug.print("\nFront dequeue element = {}, deque after front dequeue = ", .{pop_first});
    inc.PrintUtil.printArray(i32, try deque.toArray());

    // Elements dequeue
    var size = deque.size();
    std.debug.print("\nDouble-ended queue size = {}", .{size});

    // Get the length of the double-ended queue
    var is_empty = deque.isEmpty();
    std.debug.print("\nIs double-ended queue empty = {}", .{is_empty});

    _ = try std.io.getStdIn().reader().readByte();
}
