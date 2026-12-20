import std;
import vcs_diff from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for b0 in 1..4 {
        for b1 in 1..4 {
            let a: i64[2] = [1, 2];
            let b: i64[2] = [b0, b1];
            let want_lcs = if b0 == 1 && b1 == 2 { 2 }
                else if b0 == 1 || b1 == 2 || b0 == 2 || b1 == 1 { 1 }
                else { 0 };
            let r = vcs_diff::compare_lines(a[..], b[..]);
            let post = r.rc == 0 && r.unchanged == want_lcs && r.added == 2 - want_lcs && r.deleted == 2 - want_lcs;
            law(idx, true, r.ok, post);
            idx += 1;
        }
    }
    // Negative cases: > 8 lines
    let big: i64[9] = [1; 9];
    let sm:  i64[2] = [1, 2];
    for k in 0..8 {
        let r = if k < 4 { vcs_diff::compare_lines(big[..], sm[..]) } else { vcs_diff::compare_lines(sm[..], big[..]) };
        law(idx, false, r.ok, r.rc == 1);
        idx += 1;
    }
}
