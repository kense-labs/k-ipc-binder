import std;
import ipc_binder from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let codes = [0, 1, 2000];
    let sizes = [-1, 0, 512, 1024, 1025];
    for alive in 0..2 {
        for ci in 0..3 {
            for si in 0..5 {
                let c = codes[ci];
                let sz = sizes[si];
                var n = ipc_binder::BinderNode { alive: alive == 1, max_parcel: 1024, tx_count: 0 };
                let exp = alive == 1 && c >= 1 && c <= 1024 && sz >= 0 && sz <= 1024;
                let r = ipc_binder::transact(n, c, sz, false);
                let post = if exp { r.rc == 0 && r.tx_id == 1 && n.tx_count == 1 } else { r.rc > 0 && n.tx_count == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
