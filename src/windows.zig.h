// OH!!! THIS!!!!!
// if not define NO_STRICT, the HWND is a pointer to a larger struct
// which seems IMPOSSIBLE to case a odd number windows.HWND_BROADCAST (0xFFFF) to the pointer
// but NO_STRICT make HWND just a ?*anyopaque
#define NO_STRICT           1
#define WIN32_LEAN_AND_MEAN 1
#include <windows.h>

#include <stdio.h>