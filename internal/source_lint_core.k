namespace source_lint_core;

import std;

inline fn count_warns(max_line: i64, unused: i64) -> i64 {
    return (if max_line > 100 { 1 } else { 0 }) + unused;
}
