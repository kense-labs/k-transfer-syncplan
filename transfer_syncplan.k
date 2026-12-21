namespace transfer_syncplan;
import std;
import .internal.transfer_syncplan_core;

struct SyncPlanResult {
    ok:       bool = false,
    rc:       i64  = 0,
    action:   i64  = 0, // 0=NOOP, 1=PUSH_LOCAL, 2=PULL_REMOTE, 3=CONFLICT
    conflict: bool = false,
}

inline fn syncplan_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "divergent_conflict_requires_resolution"; }
    return "unknown_syncplan_error";
}

inline fn compare_trees(base_hash: u64, local_hash: u64, remote_hash: u64) -> SyncPlanResult {
    let local_changed = local_hash != base_hash;
    let remote_changed = remote_hash != base_hash;
    if local_changed && remote_changed && local_hash != remote_hash {
        return SyncPlanResult { ok: false, rc: 1, action: 3, conflict: true };
    }
    let act = transfer_syncplan_core::classify_three_way(base_hash, local_hash, remote_hash);
    return SyncPlanResult { ok: true, rc: 0, action: act, conflict: false };
}
