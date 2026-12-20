import std;
import business_approvals from "..";

fn main() {
    var f = business_approvals::ApprovalFlow { required_quorum: 2, .. };
    let r1 = business_approvals::approve(f, 101);
    assert(r1.ok && r1.approvals_now == 1 && !r1.completed);

    let dup = business_approvals::approve(f, 101);
    assert(!dup.ok && dup.rc == 3 && !f.approved);
    assert(business_approvals::approvals_diagnostic(dup.rc) == "duplicate_approver_rejected");

    let r2 = business_approvals::approve(f, 102);
    assert(r2.ok && r2.approvals_now == 2 && r2.completed);
    print("E2E OK");
}
