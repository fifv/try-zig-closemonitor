const std = @import("std");
const toWinStr = std.unicode.utf8ToUtf16LeStringLiteral;

const windows = @cImport({
    // OH!!! THIS!!!!!
    // if not define NO_STRICT, the HWND is a pointer to a larger struct
    // which seems IMPOSSIBLE to case a odd number windows.HWND_BROADCAST (0xFFFF) to the pointer
    // but NO_STRICT make HWND just a ?*anyopaque
    @cDefine("NO_STRICT", "1");
    @cDefine("WIN32_LEAN_AND_MEAN", "1");
    @cInclude("windows.h");
});

const win32 = @import("win32");

pub fn main() void {
    // _ = windows.MessageBoxW(null, toWinStr("Hello, world!u"), toWinStr("Hello"), windows.MB_OK);
    // windows.PostMessageA(windows.HWND_BROADCAST, windows.WM_SYSCOMMAND, windows.SC_MONITORPOWER, 2);
    // const wtf = windows.HWND_BROADCAST;
    _ = windows.PostMessageA(windows.HWND_BROADCAST, windows.WM_SYSCOMMAND, windows.SC_MONITORPOWER, 2);

    // const HWND_BROADCAST: windows.HWND = @ptrCast(@alignCast(@as(?*anyopaque, @ptrFromInt(0xFFFF))));
    // const HWND_BROADCAST = @as(windows.HWND, @ptrFromInt(@as(usize, 0xffff)));
    // const HWND_BROADCAST: windows.HWND = @ptrFromInt(@as(usize, 0xffff));
    // _ = windows.PostMessageA(
    //     HWND_BROADCAST,
    //     windows.WM_SYSCOMMAND,
    //     windows.SC_MONITORPOWER,
    //     2,
    // );

    // const hwnd_val: usize = 0xffff;
    // const hwnd: windows.HWND =
    //     @alignCast(@ptrCast(@as(*anyopaque, @ptrFromInt(hwnd_val))));
    // _ = windows.PostMessageA(
    //     hwnd,
    //     windows.WM_SYSCOMMAND,
    //     windows.SC_MONITORPOWER,
    //     2,
    // );

    // 1. Convert 0xffff to a pointer with alignment 1
    // 2. Disable runtime safety so @alignCast doesn't panic in Debug mode
    // 3. Cast it to the C-imported HWND type
    // const hwnd_broadcast = blk: {
    //     @setRuntimeSafety(false);
    //     const unaligned_ptr: *align(1) anyopaque = @ptrFromInt(0xffff);
    //     break :blk @as(windows.HWND, @ptrCast(@alignCast(unaligned_ptr)));
    // };

    // _ = windows.PostMessageA(hwnd_broadcast, windows.WM_SYSCOMMAND, windows.SC_MONITORPOWER, 2);
    try tryWin32();
}

fn tryWin32() !void {
    if (false) {
        _ = win32.ui.windows_and_messaging.MessageBoxA(
            null,
            "Hello from Zig!",
            "ZigWin32 Alert",
            win32.ui.windows_and_messaging.MB_OK,
        );
    }

    const ui = win32.ui.windows_and_messaging;
    _ = ui.PostMessageA(@ptrFromInt(0xffff), ui.WM_SYSCOMMAND, ui.SC_MONITORPOWER, 2);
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
