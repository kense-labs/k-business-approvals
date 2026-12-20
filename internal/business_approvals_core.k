namespace business_approvals_core;

import std;

fn already_approved(arr: const i64[:], n: i64, uid: i64) -> bool {
    for i in 0..n {
        if arr[i] == uid { return true; }
    }
    return false;
}
