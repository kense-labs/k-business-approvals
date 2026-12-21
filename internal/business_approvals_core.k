namespace business_approvals_core;

import std;

inline fn already_approved(arr: const i64[:], n: i64, uid: i64) -> bool {
    let lim = if n < arr.len { n } else { arr.len };
    for i in 0..lim {
        if arr[i] == uid { return true; }
    }
    return false;
}
