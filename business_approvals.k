namespace business_approvals;

import std;
import .internal.business_approvals_core;

struct ApprovalFlow {
    required_quorum: i64     = 2,
    count:           i64     = 0,
    approved:        bool    = false,
    approvers:       i64[16] = [0; 16],
}

struct ApproveResult {
    ok:            bool = false,
    rc:            i64  = 0,
    approvals_now: i64  = 0,
    completed:     bool = false,
}

inline fn approvals_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_approver_or_quorum"; }
    if rc == 2 { return "approval_already_completed"; }
    return "duplicate_approver_rejected";
}

inline fn approve(flow: ApprovalFlow&, approver_id: i64) -> ApproveResult {
    if approver_id <= 0 || flow.required_quorum <= 0 || flow.required_quorum > 16 {
        return ApproveResult { ok: false, rc: 1, approvals_now: flow.count, completed: flow.approved };
    }
    if flow.approved {
        return ApproveResult { ok: false, rc: 2, approvals_now: flow.count, completed: true };
    }
    if business_approvals_core::already_approved(flow.approvers[..], flow.count, approver_id) {
        return ApproveResult { ok: false, rc: 3, approvals_now: flow.count, completed: false };
    }
    flow.approvers[flow.count & 15] = approver_id;
    flow.count += 1;
    if flow.count >= flow.required_quorum { flow.approved = true; }
    return ApproveResult { ok: true, rc: 0, approvals_now: flow.count, completed: flow.approved };
}
