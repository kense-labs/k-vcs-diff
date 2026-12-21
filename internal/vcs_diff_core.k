namespace vcs_diff_core;

import std;

inline fn _k_idx(i: i64, n: i64) -> i64 {
    return if i < 0 { 0 } else if i >= n { n - 1 } else { i };
}
inline fn max2(a: i64, b: i64) -> i64 { return if a > b { a } else { b }; }
