import std;
import vcs_diff from "..";

fn main() {
    let a: i64[3] = [1, 2, 3];
    let b: i64[3] = [1, 9, 3];
    let r = vcs_diff::compare_lines(a[..], b[..]);
    assert(r.ok && r.unchanged == 2 && r.added == 1 && r.deleted == 1);

    let big: i64[9] = [0; 9];
    let e = vcs_diff::compare_lines(big[..], b[..]);
    assert(!e.ok && e.rc == 1);
    assert(vcs_diff::diff_diagnostic(e.rc) == "line_sequence_too_large");
    assert(vcs_diff::diff_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
