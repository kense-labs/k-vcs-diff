namespace vcs_diff;

import std;
import .internal.vcs_diff_core;

struct DiffStats {
    ok:        bool = false,
    rc:        i64  = 0,
    unchanged: i64  = 0,
    added:     i64  = 0,
    deleted:   i64  = 0,
}

fn diff_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "line_sequence_too_large"; }
    return "unknown_error";
}

fn compare_lines(a: const i64[:], b: const i64[:]) -> DiffStats {
    if a.len > 8 || b.len > 8 {
        return DiffStats { ok: false, rc: 1, .. };
    }
    var dp: i64[81] = [0; 81]; // (8+1)*(8+1)
    let cols: i64 = 9;
    for i in 0..a.len {
        for j in 0..b.len {
            let cur = (i + 1) * cols + (j + 1);
            if a[i] == b[j] {
                dp[cur] = dp[i * cols + j] + 1;
            } else {
                dp[cur] = vcs_diff_core::max2(dp[i * cols + (j + 1)], dp[(i + 1) * cols + j]);
            }
        }
    }
    let lcs = dp[a.len * cols + b.len];
    return DiffStats {
        ok:        true,
        rc:        0,
        unchanged: lcs,
        added:     b.len - lcs,
        deleted:   a.len - lcs,
    };
}
