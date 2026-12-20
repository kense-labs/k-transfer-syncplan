import std;
import transfer_syncplan from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let hs: u64[3] = [0, 10, 20];
    for bi in 3 {
        for li in 3 {
            for ri in 3 {
                let b = hs[bi];
                let l = hs[li];
                let rm = hs[ri];
                let r = transfer_syncplan::compare_trees(b, l, rm);
                let conflict = l != b && rm != b && l != rm;
                let exp = !conflict;
                let want_act = if conflict { 3 } else if l == rm { 0 } else if l == b { 2 } else { 1 };
                let post = r.conflict == conflict && r.action == want_act && (r.rc == 0) == exp;
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
