// File: queue.zig
// Created Time: 2023-01-15
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

// Driver Code
pub fn main() !void {
    // Driver Code
    const L = std.TailQueue(i32);
    var queue = L{};  

    // Although queue.Queue() is a proper queue class, it is not very convenient to use
    var node1 = L.Node{ .data = 1 };
    var node2 = L.Node{ .data = 3 };
    var node3 = L.Node{ .data = 2 };
    var node4 = L.Node{ .data = 5 };
    var node5 = L.Node{ .data = 4 };
    queue.append(&node1);
    queue.append(&node2);
    queue.append(&node3);
    queue.append(&node4);
    queue.append(&node5);
    std.debug.print("Queue queue = ", .{});
    inc.PrintUtil.printQueue(i32, queue);

    // Elements enqueue
    var peek = queue.first.?.data;
    std.debug.print("\nQueue front element peek = {}", .{peek});

    // Access front of the queue element
    var pop = queue.popFirst().?.data;
    std.debug.print("\nDequeued element pop = {}, queue after dequeue = ", .{pop});
    inc.PrintUtil.printQueue(i32, queue);

    // Element dequeue
    var size = queue.len;
    std.debug.print("\nQueue size = {}", .{size});

    // Get the length of the queue
    var is_empty = if (queue.len == 0) true else false;
    std.debug.print("\nIs queue empty = {}", .{is_empty});

    _ = try std.io.getStdIn().reader().readByte();
}
