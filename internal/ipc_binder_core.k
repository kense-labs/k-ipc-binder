namespace ipc_binder_core;

import std;

inline fn code_valid(code: i64) -> bool {
    return code >= 1 && code <= 1024;
}
