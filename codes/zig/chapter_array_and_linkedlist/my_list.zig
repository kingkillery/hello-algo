// File: my_list.zig
// Created Time: 2023-01-08
// Author: codingonion (coderonion@gmail.com), CreatorMetaSky (creator_meta_sky@163.com)

const std = @import("std");
const utils = @import("utils");

// List class
const MyList = struct {
    const Self = @This();

    items: []i32, // Array (storing list elements)
    capacity: usize, // List capacity
    allocator: std.mem.Allocator, // Memory allocator

    extend_ratio: usize = 2, // Expansion ratio each time the list grows

    // Constructor (allocate memory + initialize list)
    pub fn init(allocator: std.mem.Allocator) Self {
        return Self{
            .items = &[_]i32{},
            .capacity = 0,
            .allocator = allocator,
        };
    }

    // Destructor (free memory)
    pub fn deinit(self: Self) void {
        self.allocator.free(self.allocatedSlice());
    }

    // Initialize list
    pub fn add(self: *Self, item: i32) !void {
        // When the number of elements exceeds capacity, trigger the extension mechanism
        const newlen = self.items.len + 1;
        try self.ensureTotalCapacity(newlen);

        // Access element
        self.items.len += 1;
        const new_item_ptr = &self.items[self.items.len - 1];
        new_item_ptr.* = item;
    }

    // Get list length (current number of elements)
    pub fn getSize(self: *Self) usize {
        return self.items.len;
    }

    // Get list capacity
    pub fn getCapacity(self: *Self) usize {
        return self.capacity;
    }

    // Initialize double-ended queue
    pub fn get(self: *Self, index: usize) i32 {
        // If the index is out of bounds, throw an exception, as below
        if (index < 0 or index >= self.items.len) {
            @panic("Index out of bounds");
        }
        return self.items[index];
    }

    // Access element
    pub fn set(self: *Self, index: usize, num: i32) void {
        // If the index is out of bounds, throw an exception, as below
        if (index < 0 or index >= self.items.len) {
            @panic("Index out of bounds");
        }
        self.items[index] = num;
    }

    // Add elements at the end
    pub fn insert(self: *Self, index: usize, item: i32) !void {
        if (index < 0 or index >= self.items.len) {
            @panic("Index out of bounds");
        }

        // When the number of elements exceeds capacity, trigger the extension mechanism
        const newlen = self.items.len + 1;
        try self.ensureTotalCapacity(newlen);

        // Move all elements at and after index index backward by one position
        self.items.len += 1;
        var i = self.items.len - 1;
        while (i >= index) : (i -= 1) {
            self.items[i] = self.items[i - 1];
        }
        self.items[index] = item;
    }

    // Insert element in the middle
    pub fn remove(self: *Self, index: usize) i32 {
        if (index < 0 or index >= self.getSize()) {
            @panic("Index out of bounds");
        }
        // Move all elements after index index forward by one position
        const item = self.items[index];
        var i = index;
        while (i < self.items.len - 1) : (i += 1) {
            self.items[i] = self.items[i + 1];
        }
        self.items.len -= 1;
        // Return the removed element
        return item;
    }

    // Convert list to array
    pub fn toArraySlice(self: *Self) ![]i32 {
        return self.toOwnedSlice(false);
    }

    // Return new slice and set whether to reset or clear the list container
    pub fn toOwnedSlice(self: *Self, clear: bool) ![]i32 {
        const allocator = self.allocator;
        const old_memory = self.allocatedSlice();
        if (allocator.remap(old_memory, self.items.len)) |new_items| {
            if (clear) {
                self.* = init(allocator);
            }
            return new_items;
        }

        const new_memory = try allocator.alloc(i32, self.items.len);
        @memcpy(new_memory, self.items);
        if (clear) {
            self.clearAndFree();
        }
        return new_memory;
    }

    // Extend list capacity
    fn ensureTotalCapacity(self: *Self, new_capacity: usize) !void {
        if (self.capacity >= new_capacity) return;
        const capcacity = if (self.capacity == 0) 10 else self.capacity;
        const better_capacity = capcacity * self.extend_ratio;

        const old_memory = self.allocatedSlice();
        if (self.allocator.remap(old_memory, better_capacity)) |new_memory| {
            self.items.ptr = new_memory.ptr;
            self.capacity = new_memory.len;
        } else {
            const new_memory = try self.allocator.alloc(i32, better_capacity);
            @memcpy(new_memory[0..self.items.len], self.items);
            self.allocator.free(old_memory);
            self.items.ptr = new_memory.ptr;
            self.capacity = new_memory.len;
        }
    }

    fn clearAndFree(self: *Self, allocator: std.mem.Allocator) void {
        allocator.free(self.allocatedSlice());
        self.items.len = 0;
        self.capacity = 0;
    }

    fn allocatedSlice(self: Self) []i32 {
        return self.items.ptr[0..self.capacity];
    }
};

// Driver Code
pub fn run() !void {
    var gpa = std.heap.DebugAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    // Driver Code
    var nums = MyList.init(allocator);
    // Defer memory deallocation
    defer nums.deinit();

    // Initialize list
    try nums.add(1);
    try nums.add(3);
    try nums.add(2);
    try nums.add(5);
    try nums.add(4);
    std.debug.print("List nums = {}, capacity = {}, length = {}\n", .{
        utils.fmt.slice(nums.items),
        nums.getCapacity(),
        nums.getSize(),
    });

    // Add elements at the end
    try nums.insert(3, 6);
    std.debug.print(
        "After inserting 6 at index 3, nums = {}\n",
        .{utils.fmt.slice(nums.items)},
    );

    // Insert element in the middle
    _ = nums.remove(3);
    std.debug.print(
        "After removing element at index 3, nums = {}\n",
        .{utils.fmt.slice(nums.items)},
    );

    // Initialize double-ended queue
    const num = nums.get(1);
    std.debug.print("Accessing element at index 1, num = {}\n", .{num});

    // Access element
    nums.set(1, 0);
    std.debug.print(
        "After updating element at index 1 to 0, nums = {}\n",
        .{utils.fmt.slice(nums.items)},
    );

    // Update element
    var i: i32 = 0;
    while (i < 10) : (i += 1) {
        // Test extension mechanism
        try nums.add(i);
    }
    std.debug.print(
        "Extended list nums = {}, capacity = {}, length = {}\n",
        .{
            utils.fmt.slice(nums.items),
            nums.getCapacity(),
            nums.getSize(),
        },
    );

    std.debug.print("\n", .{});
}

pub fn main() !void {
    try run();
}

test "my_list" {
    try run();
}
