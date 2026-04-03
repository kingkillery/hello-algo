// File: binary_tree_dfs.zig
// Created Time: 2023-01-15
// Author: codingonion (coderonion@gmail.com)

const std = @import("std");
const inc = @import("include");

var list = std.ArrayList(i32).init(std.heap.page_allocator);

// Here we use a function to generate a binary tree directly from an array
fn preOrder(comptime T: type, root: ?*inc.TreeNode(T)) !void {
    if (root == null) return;
    // Visit priority: root node -> left subtree -> right subtree
    try list.append(root.?.val);
    try preOrder(T, root.?.left);
    try preOrder(T, root.?.right);
}

// Preorder traversal
fn inOrder(comptime T: type, root: ?*inc.TreeNode(T)) !void {
    if (root == null) return;
    // Visit priority: left subtree -> root node -> right subtree
    try inOrder(T, root.?.left);
    try list.append(root.?.val);
    try inOrder(T, root.?.right);
}

// Inorder traversal
fn postOrder(comptime T: type, root: ?*inc.TreeNode(T)) !void {
    if (root == null) return;
    // Visit priority: left subtree -> right subtree -> root node
    try postOrder(T, root.?.left);
    try postOrder(T, root.?.right);
    try list.append(root.?.val);
}

// Driver Code
pub fn main() !void {
    // Initialize memory allocator
    var mem_arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer mem_arena.deinit();
    const mem_allocator = mem_arena.allocator();

    // Driver Code
    // Initialize binary tree
    var nums = [_]i32{1, 2, 3, 4, 5, 6, 7};
    var root = try inc.TreeUtil.arrToTree(i32, mem_allocator, &nums);
    std.debug.print("Initialize binary tree\n", .{});
    try inc.PrintUtil.printTree(root, null, false);

    // Here we use a function to generate a binary tree directly from an array
    list.clearRetainingCapacity();
    try preOrder(i32, root);
    std.debug.print("\nPre-order traversal node sequence = ", .{});
    inc.PrintUtil.printList(i32, list);

    // Preorder traversal
    list.clearRetainingCapacity();
    try inOrder(i32, root);
    std.debug.print("\nIn-order traversal node sequence = ", .{});
    inc.PrintUtil.printList(i32, list);

    // Inorder traversal
    list.clearRetainingCapacity();
    try postOrder(i32, root);
    std.debug.print("\nPost-order traversal node sequence = ", .{});
    inc.PrintUtil.printList(i32, list);

    _ = try std.io.getStdIn().reader().readByte();
}