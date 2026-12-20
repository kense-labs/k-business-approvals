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

    let b1 = business_approvals::approve(f, 0);
    assert(!b1.ok && b1.rc == 1);
    let b2 = business_approvals::approve(f, 103);
    assert(!b2.ok && b2.rc == 2 && b2.completed);
    assert(business_approvals::approvals_diagnostic(0) == "ok");
    assert(business_approvals::approvals_diagnostic(1) == "invalid_approver_or_quorum");
    assert(business_approvals::approvals_diagnostic(2) == "approval_already_completed");
    print("E2E OK");
}
