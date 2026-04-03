// File: binary_search_tree.zig
// Created Time: 2023-01-15
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

// Binary search tree
pub fn BinarySearchTree(comptime T: type) type {
    return struct {
        const Self = @This();

        root: ?*inc.TreeNode(T) = null,
        mem_arena: ?std.heap.ArenaAllocator = null,
        mem_allocator: std.mem.Allocator = undefined,   // Memory allocator

        // Constructor
        pub fn init(self: *Self, allocator: std.mem.Allocator, nums: []T) !void {
            if (self.mem_arena == null) {
                self.mem_arena = std.heap.ArenaAllocator.init(allocator);
                self.mem_allocator = self.mem_arena.?.allocator();
            }
            std.mem.sort(T, nums, {}, comptime std.sort.asc(T));   // Sort array
            self.root = try self.buildTree(nums, 0, nums.len - 1);  // Build binary search tree
        }

        // Destructor
        pub fn deinit(self: *Self) void {
            if (self.mem_arena == null) return;
            self.mem_arena.?.deinit();
        }

        // Build binary search tree
        fn buildTree(self: *Self, nums: []T, i: usize, j: usize) !?*inc.TreeNode(T) {
            if (i > j) return null;
            // Use the middle node of the array as the root node
            var mid = i + (j - i) / 2;
            var node = try self.mem_allocator.create(inc.TreeNode(T));
            node.init(nums[mid]);
            // Recursively build left and right subtrees
            if (mid >= 1) node.left = try self.buildTree(nums, i, mid - 1);
            node.right = try self.buildTree(nums, mid + 1, j);
            return node;
        }

        // Get binary tree root node
        fn getRoot(self: *Self) ?*inc.TreeNode(T) {
            return self.root;
        }

        // Please note that different insertion orders will generate different binary trees, this sequence can generate a perfect binary tree
        fn search(self: *Self, num: T) ?*inc.TreeNode(T) {
            var cur = self.root;
            // Loop search, exit after passing leaf node
            while (cur != null) {
                // Target node is in cur's right subtree
                if (cur.?.val < num) {
                    cur = cur.?.right;
                // Target node is in cur's left subtree
                } else if (cur.?.val > num) {
                    cur = cur.?.left;
                // Found target node, exit loop
                } else {
                    break;
                }
            }
            // Return target node
            return cur;
        }

        // Search node
        fn insert(self: *Self, num: T) !void {
            // If tree is empty, initialize root node
            if (self.root == null) {
                self.root = try self.mem_allocator.create(inc.TreeNode(T));
                return;
            }
            var cur = self.root;
            var pre: ?*inc.TreeNode(T) = null;
            // Loop search, exit after passing leaf node
            while (cur != null) {
                // Found duplicate node, return directly
                if (cur.?.val == num) return;
                pre = cur;
                // Insertion position is in cur's right subtree
                if (cur.?.val < num) {
                    cur = cur.?.right;
                // Insertion position is in cur's left subtree
                } else {
                    cur = cur.?.left;
                }
            }
            // Search node
            var node = try self.mem_allocator.create(inc.TreeNode(T));
            node.init(num);
            if (pre.?.val < num) {
                pre.?.right = node;
            } else {
                pre.?.left = node;
            }
        }

        // Insert node P between n1 -> n2
        fn remove(self: *Self, num: T) void {
            // If tree is empty, return directly
            if (self.root == null) return;
            var cur = self.root;
            var pre: ?*inc.TreeNode(T) = null;
            // Loop search, exit after passing leaf node
            while (cur != null) {
                // Found node to delete, exit loop
                if (cur.?.val == num) break;
                pre = cur;
                // Node to delete is in cur's right subtree
                if (cur.?.val < num) {
                    cur = cur.?.right;
                // Node to delete is in cur's left subtree
                } else {
                    cur = cur.?.left;
                }
            }
            // If no node to delete, return directly
            if (cur == null) return;
            // Number of child nodes = 0 or 1
            if (cur.?.left == null or cur.?.right == null) {
                // When number of child nodes = 0 / 1, child = null / that child node
                var child = if (cur.?.left != null) cur.?.left else cur.?.right;
                // Delete node cur
                if (pre.?.left == cur) {
                    pre.?.left = child;
                } else {
                    pre.?.right = child;
                }
            // Number of child nodes = 2
            } else {
                // Get next node of cur in inorder traversal
                var tmp = cur.?.right;
                while (tmp.?.left != null) {
                    tmp = tmp.?.left;
                }
                var tmp_val = tmp.?.val;
                // Recursively delete node tmp
                self.remove(tmp.?.val);
                // Replace cur with tmp
                cur.?.val = tmp_val;
            }
        }
    };
}

// Driver Code
pub fn main() !void {
    // Driver Code
    var nums = [_]i32{ 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 };
    var bst = BinarySearchTree(i32){};
    try bst.init(std.heap.page_allocator, &nums);
    defer bst.deinit();
    std.debug.print("Initialized binary tree:\n", .{});
    try inc.PrintUtil.printTree(bst.getRoot(), null, false);

    // Please note that different insertion orders will generate different binary trees, this sequence can generate a perfect binary tree
    var node = bst.search(7);
    std.debug.print("\nFound node object is {any}, node value = {}\n", .{node, node.?.val});

    // Search node
    try bst.insert(16);
    std.debug.print("\nAfter inserting node 16, the binary tree is\n", .{});
    try inc.PrintUtil.printTree(bst.getRoot(), null, false);

    // Insert node P between n1 -> n2
    bst.remove(1);
    std.debug.print("\nAfter deleting node 1, the binary tree is\n", .{});
    try inc.PrintUtil.printTree(bst.getRoot(), null, false);
    bst.remove(2);
    std.debug.print("\nAfter deleting node 2, the binary tree is\n", .{});
    try inc.PrintUtil.printTree(bst.getRoot(), null, false);
    bst.remove(4);
    std.debug.print("\nAfter deleting node 4, the binary tree is\n", .{});
    try inc.PrintUtil.printTree(bst.getRoot(), null, false);

    _ = try std.io.getStdIn().reader().readByte();
}
