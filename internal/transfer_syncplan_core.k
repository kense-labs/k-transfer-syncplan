namespace transfer_syncplan_core;
import std;

// Actions: 0=NOOP, 1=PUSH_LOCAL, 2=PULL_REMOTE, 3=CONFLICT
inline fn classify_three_way(base_h: u64, local_h: u64, remote_h: u64) -> i64 {
    if local_h == remote_h { return 0; }
    if local_h == base_h { return 2; }
    return 1; // PUSH_LOCAL (conflicts already filtered by caller)
}
