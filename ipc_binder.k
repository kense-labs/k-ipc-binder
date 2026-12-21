namespace ipc_binder;

import std;
import .internal.ipc_binder_core;

struct BinderNode {
    alive:      bool = true,
    max_parcel: i64  = 1024,
    tx_count:   i64  = 0,
}

struct TransactResult {
    ok:     bool = false,
    rc:     i64  = 0,
    tx_id:  i64  = 0,
    oneway: bool = false,
}

inline fn binder_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "DEAD_OBJECT: remote binder node exited"; }
    return "invalid transaction code or parcel exceeds binder buffer";
}

inline fn transact(b: BinderNode&, code: i64, parcel_bytes: i64, oneway: bool) -> TransactResult {
    if !b.alive {
        return TransactResult { ok: false, rc: 1, .. };
    }
    if !ipc_binder_core::code_valid(code) {
        return TransactResult { ok: false, rc: 2, .. };
    }
    if parcel_bytes < 0 || parcel_bytes > b.max_parcel {
        return TransactResult { ok: false, rc: 2, .. };
    }
    b.tx_count += 1;
    return TransactResult { ok: true, rc: 0, tx_id: b.tx_count, oneway: oneway };
}
