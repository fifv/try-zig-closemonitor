const std = @import("std");
const toWinStr = std.unicode.utf8ToUtf16LeStringLiteral;

const windows = @cImport({
    @cDefine("WIN32_LEAN_AND_MEAN", "1");
    @cInclude("windows.h");
});

pub fn main() void {
    // _ = windows.MessageBoxW(null, toWinStr("Hello, world!u"), toWinStr("Hello"), windows.MB_OK);
    // windows.PostMessageA(windows.HWND_BROADCAST, windows.WM_SYSCOMMAND, windows.SC_MONITORPOWER, 2);

    const HWND_BROADCAST: windows.HWND = @ptrCast(@alignCast(@as(?*anyopaque, @ptrFromInt(0xFFFF))));
    _ = windows.PostMessageA(
        HWND_BROADCAST,
        windows.WM_SYSCOMMAND,
        windows.SC_MONITORPOWER,
        2,
    );

    // const hwnd_val: usize = 0xffff;
    // const hwnd: windows.HWND =
    //     @alignCast(@ptrCast(@as(*anyopaque, @ptrFromInt(hwnd_val))));
    // _ = windows.PostMessageA(
    //     hwnd,
    //     windows.WM_SYSCOMMAND,
    //     windows.SC_MONITORPOWER,
    //     2,
    // );
}

test "simple test" {
    const gpa = std.testing.allocator;
    var list: std.ArrayList(i32) = .empty;
    defer list.deinit(gpa); // Try commenting this out and see if zig detects the memory leak!
    try list.append(gpa, 42);
    try std.testing.expectEqual(@as(i32, 42), list.pop());
}

test "fuzz example" {
    const Context = struct {
        fn testOne(context: @This(), input: []const u8) anyerror!void {
            _ = context;
            // Try passing `--fuzz` to `zig build test` and see if it manages to fail this test case!
            try std.testing.expect(!std.mem.eql(u8, "canyoufindme", input));
        }
    };
    try std.testing.fuzz(Context{}, Context.testOne, .{});
}

test "win32api" {
    windows.PostMessage();
}
