// File: avl_tree.zig
// Created Time: 2023-01-15
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

// AVL tree
pub fn AVLTree(comptime T: type) type {
    return struct {
        const Self = @This();

        root: ?*inc.TreeNode(T) = null,                 // File: avl_tree.go
        mem_arena: ?std.heap.ArenaAllocator = null,
        mem_allocator: std.mem.Allocator = undefined,   // Memory allocator

        // Constructor
        pub fn init(self: *Self, allocator: std.mem.Allocator) void {
            if (self.mem_arena == null) {
                self.mem_arena = std.heap.ArenaAllocator.init(allocator);
                self.mem_allocator = self.mem_arena.?.allocator();
            }
        }

        // Destructor
        pub fn deinit(self: *Self) void {
            if (self.mem_arena == null) return;
            self.mem_arena.?.deinit();
        }

        // Get node height
        fn height(self: *Self, node: ?*inc.TreeNode(T)) i32 {
            _ = self;
            // Empty node height is -1, leaf node height is 0
            return if (node == null) -1 else node.?.height;
        }

        // Update node height
        fn updateHeight(self: *Self, node: ?*inc.TreeNode(T)) void {
            // Node height equals the height of the tallest subtree + 1
            node.?.height = @max(self.height(node.?.left), self.height(node.?.right)) + 1;
        }

        // Get balance factor
        fn balanceFactor(self: *Self, node: ?*inc.TreeNode(T)) i32 {
            // Empty node balance factor is 0
            if (node == null) return 0;
            // Node balance factor = left subtree height - right subtree height
            return self.height(node.?.left) - self.height(node.?.right);
        }

        // Right rotation operation
        fn rightRotate(self: *Self, node: ?*inc.TreeNode(T)) ?*inc.TreeNode(T) {
            var child = node.?.left;
            var grandChild = child.?.right;
            // Using child as pivot, rotate node to the right
            child.?.right = node;
            node.?.left = grandChild;
            // Update node height
            self.updateHeight(node);
            self.updateHeight(child);
            // Return root node of subtree after rotation
            return child;
        }

        // Left rotation operation
        fn leftRotate(self: *Self, node: ?*inc.TreeNode(T)) ?*inc.TreeNode(T) {
            var child = node.?.right;
            var grandChild = child.?.left;
            // Using child as pivot, rotate node to the left
            child.?.left = node;
            node.?.right = grandChild;
            // Update node height
            self.updateHeight(node);
            self.updateHeight(child);
            // Return root node of subtree after rotation
            return child;
        }

        // Perform rotation operation to restore balance to this subtree
        fn rotate(self: *Self, node: ?*inc.TreeNode(T)) ?*inc.TreeNode(T) {
            // Get balance factor of node
            var balance_factor = self.balanceFactor(node);
            // Left-leaning tree
            if (balance_factor > 1) {
                if (self.balanceFactor(node.?.left) >= 0) {
                    // Right rotation
                    return self.rightRotate(node);
                } else {
                    // First left rotation then right rotation
                    node.?.left = self.leftRotate(node.?.left);
                    return self.rightRotate(node);
                }
            }
            // Right-leaning tree
            if (balance_factor < -1) {
                if (self.balanceFactor(node.?.right) <= 0) {
                    // Left rotation
                    return self.leftRotate(node);
                } else {
                    // First right rotation then left rotation
                    node.?.right = self.rightRotate(node.?.right);
                    return self.leftRotate(node);
                }
            }
            // Balanced tree, no rotation needed, return directly
            return node;
        }

        // Search node
        fn insert(self: *Self, val: T) !void {
            self.root = (try self.insertHelper(self.root, val)).?;
        }

        // Recursively insert node (helper method)
        fn insertHelper(self: *Self, node_: ?*inc.TreeNode(T), val: T) !?*inc.TreeNode(T) {
            var node = node_;
            if (node == null) {
                var tmp_node = try self.mem_allocator.create(inc.TreeNode(T));
                tmp_node.init(val);
                return tmp_node;
            }
            // 1. Find insertion position and insert node
            if (val < node.?.val) {
                node.?.left = try self.insertHelper(node.?.left, val);
            } else if (val > node.?.val) {
                node.?.right = try self.insertHelper(node.?.right, val);
            } else {
                return node;            // Duplicate node not inserted, return directly
            }
            self.updateHeight(node);    // Update node height
            // 2. Perform rotation operation to restore balance to this subtree
            node = self.rotate(node);
            // Balanced tree, no rotation needed, return directly
            return node;
        }

        // Insert node P between n1 -> n2
        fn remove(self: *Self, val: T) void {
           self.root = self.removeHelper(self.root, val).?;
        }

        // Recursively delete node (helper method)
        fn removeHelper(self: *Self, node_: ?*inc.TreeNode(T), val: T) ?*inc.TreeNode(T) {
            var node = node_;
            if (node == null) return null;
            // 1. Find node and delete
            if (val < node.?.val) {
                node.?.left = self.removeHelper(node.?.left, val);
            } else if (val > node.?.val) {
                node.?.right = self.removeHelper(node.?.right, val);
            } else {
                if (node.?.left == null or node.?.right == null) {
                    var child = if (node.?.left != null) node.?.left else node.?.right;
                    // Number of child nodes = 0, delete node directly and return
                    if (child == null) {
                        return null;
                    // Number of child nodes = 1, delete node directly
                    } else {
                        node = child;
                    }
                } else {
                    // Number of child nodes = 2, delete the next node in inorder traversal and replace current node with it
                    var temp = node.?.right;
                    while (temp.?.left != null) {
                        temp = temp.?.left;
                    }
                    node.?.right = self.removeHelper(node.?.right, temp.?.val);
                    node.?.val = temp.?.val;
                }
            }
            self.updateHeight(node); // Update node height
            // 2. Perform rotation operation to restore balance to this subtree
            node = self.rotate(node);
            // Balanced tree, no rotation needed, return directly
            return node;
        }

        // Please note that different insertion orders will generate different binary trees, this sequence can generate a perfect binary tree
        fn search(self: *Self, val: T) ?*inc.TreeNode(T) {
            var cur = self.root;
            // Loop search, exit after passing leaf node
            while (cur != null) {
                // Target node is in cur's right subtree
                if (cur.?.val < val) {
                    cur = cur.?.right;
                // Target node is in cur's left subtree
                } else if (cur.?.val > val) {
                    cur = cur.?.left;
                // Found target node, exit loop
                } else {
                    break;
                }
            }
            // Return target node
            return cur;
        }
    };   
}

pub fn testInsert(comptime T: type, tree_: *AVLTree(T), val: T) !void {
    var tree = tree_;
    try tree.insert(val);
    std.debug.print("\nAfter inserting node {}, the AVL tree is\n", .{val});
    try inc.PrintUtil.printTree(tree.root, null, false);
}

pub fn testRemove(comptime T: type, tree_: *AVLTree(T), val: T) void {
    var tree = tree_;
    tree.remove(val);
    std.debug.print("\nAfter deleting node {}, the AVL tree is\n", .{val});
    try inc.PrintUtil.printTree(tree.root, null, false);
}

// Driver Code
pub fn main() !void {
    // Driver Code
    var avl_tree = AVLTree(i32){};
    avl_tree.init(std.heap.page_allocator);
    defer avl_tree.deinit();

    // Search node
    // Insert nodes
    try testInsert(i32, &avl_tree, 1);
    try testInsert(i32, &avl_tree, 2);
    try testInsert(i32, &avl_tree, 3);
    try testInsert(i32, &avl_tree, 4);
    try testInsert(i32, &avl_tree, 5);
    try testInsert(i32, &avl_tree, 8);
    try testInsert(i32, &avl_tree, 7);
    try testInsert(i32, &avl_tree, 9);
    try testInsert(i32, &avl_tree, 10);
    try testInsert(i32, &avl_tree, 6);

    // Please pay attention to how the AVL tree maintains balance after inserting nodes
    try testInsert(i32, &avl_tree, 7);

    // Insert node P between n1 -> n2
    // Delete nodes
    testRemove(i32, &avl_tree, 8); // Delete node with degree 0
    testRemove(i32, &avl_tree, 5); // Delete node with degree 1
    testRemove(i32, &avl_tree, 4); // Delete node with degree 2

    // Please note that different insertion orders will generate different binary trees, this sequence can generate a perfect binary tree
    var node = avl_tree.search(7).?;
    std.debug.print("\nFound node object is {any}, node value = {}\n", .{node, node.val});

    _ = try std.io.getStdIn().reader().readByte();
}