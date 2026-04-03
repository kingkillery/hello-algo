// File: deque.zig
// Created Time: 2023-01-15
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

// Driver Code
pub fn main() !void {
    // Driver Code
    const L = std.TailQueue(i32);
    var deque = L{};  

    // Although queue.Queue() is a proper queue class, it is not very convenient to use
    var node1 = L.Node{ .data = 2 };
    var node2 = L.Node{ .data = 5 };
    var node3 = L.Node{ .data = 4 };
    var node4 = L.Node{ .data = 3 };
    var node5 = L.Node{ .data = 1 };
    deque.append(&node1);   // Add to the rear of the queue
    deque.append(&node2);
    deque.append(&node3);
    deque.prepend(&node4);  // Add to the front of the queue
    deque.prepend(&node5);
    std.debug.print("Double-ended queue deque = ", .{});
    inc.PrintUtil.printQueue(i32, deque);

    // Initialize double-ended queue
    var peek_first = deque.first.?.data; // Front element
    std.debug.print("\nQueue front element peek_first = {}", .{peek_first});
    var peek_last = deque.last.?.data;   // Rear element
    std.debug.print("\nQueue rear element peek_last = {}", .{peek_last});

    // Access front of the queue element
    var pop_first = deque.popFirst().?.data;    // Dequeue front element
    std.debug.print("\nFront dequeue element pop_first = {}, deque after front dequeue = ", .{pop_first});
    inc.PrintUtil.printQueue(i32, deque);
    var pop_last = deque.pop().?.data;          // Dequeue rear element
    std.debug.print("\nRear dequeue element pop_last = {}, deque after rear dequeue = ", .{pop_last});
    inc.PrintUtil.printQueue(i32, deque);

    // Elements dequeue
    var size = deque.len;
    std.debug.print("\nDouble-ended queue size = {}", .{size});

    // Get the length of the double-ended queue
    var is_empty = if (deque.len == 0) true else false;
    std.debug.print("\nIs double-ended queue empty = {}", .{is_empty});

    _ = try std.io.getStdIn().reader().readByte();
}
