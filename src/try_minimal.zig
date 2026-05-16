const std = @import("std");
const windows = std.os.windows;

extern "user32" fn PostMessageA(hWnd: ?*anyopaque, Msg: c_uint, wParam: c_ulonglong, lParam: c_longlong) c_int;

pub fn wWinMain(_: windows.HINSTANCE, _: ?windows.HINSTANCE, _: windows.LPWSTR, _: c_int) windows.INT {
    _ = PostMessageA(@ptrFromInt(0xFFFF), 0x0112, 0xF170, 2);
    return 0;
}
