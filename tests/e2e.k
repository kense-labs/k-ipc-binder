import std;
import ipc_binder from "..";

fn main() {
    var n = ipc_binder::BinderNode { max_parcel: 512, .. };
    let r = ipc_binder::transact(n, 1, 512, false);
    assert(r.ok && r.tx_id == 1 && !r.oneway);

    n.alive = false;
    let dead = ipc_binder::transact(n, 1, 64, true);
    assert(!dead.ok && dead.rc == 1);
    assert(ipc_binder::binder_diagnostic(dead.rc) == "DEAD_OBJECT: remote binder node exited");
    print("E2E OK");
}
