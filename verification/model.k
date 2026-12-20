import std;
import business_approvals from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let uids:  const i64[4]  = [0, 10, 20, 30];
    let quors: const i64[2]  = [2, 3];
    let dones: const bool[2] = [false, true];
    for ui in 0..4 {
        for qi in 0..2 {
            for di in 0..2 {
                var f = business_approvals::ApprovalFlow { required_quorum: quors[qi], count: 1, approved: dones[di], .. };
                f.approvers[0] = 10;
                let exp = uids[ui] > 0 && !dones[di] && uids[ui] != 10;
                let r = business_approvals::approve(f, uids[ui]);
                let post = if exp {
                    r.rc == 0 && f.count == 2 && f.approved == (2 >= quors[qi])
                } else {
                    r.rc > 0 && f.count == 1
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
