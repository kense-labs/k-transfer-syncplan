import std;
import transfer_syncplan from "..";

fn main() {
    // 01: noop, push local, pull remote, convergent same edit
    let r0 = transfer_syncplan::compare_trees(10, 10, 10);
    assert(r0.ok && r0.action == 0 && !r0.conflict);
    let r1 = transfer_syncplan::compare_trees(10, 20, 10);
    assert(r1.ok && r1.action == 1);
    let r2 = transfer_syncplan::compare_trees(10, 10, 30);
    assert(r2.ok && r2.action == 2);
    let r3 = transfer_syncplan::compare_trees(10, 40, 40);
    assert(r3.ok && r3.action == 0 && !r3.conflict);

    // 02: divergent modification raises conflict diagnostic
    let e1 = transfer_syncplan::compare_trees(10, 20, 30);
    assert(!e1.ok && e1.rc == 1 && e1.conflict && e1.action == 3);
    assert(transfer_syncplan::syncplan_diagnostic(e1.rc) == "divergent_conflict_requires_resolution");

    // 03: local create vs remote create conflict (base=0)
    let e2 = transfer_syncplan::compare_trees(0, 1, 2);
    assert(!e2.ok && e2.conflict);
    // diagnostic coverage
    assert(transfer_syncplan::syncplan_diagnostic(0) == "ok");
    assert(transfer_syncplan::syncplan_diagnostic(1) == "divergent_conflict_requires_resolution");
    assert(transfer_syncplan::syncplan_diagnostic(99) == "unknown_syncplan_error");
    assert(transfer_syncplan::syncplan_diagnostic(-1) == "unknown_syncplan_error");
    // edge coverage
    assert(transfer_syncplan::compare_trees(1, 2, 1).action == 1);
    print("E2E OK");
}
