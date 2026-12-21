namespace source_lint;

import std;
import .internal.source_lint_core;

struct LintReport {
    ok:       bool = false,
    rc:       i64  = 0,
    warnings: i64  = 0,
    errors:   i64  = 0,
}

inline fn lint_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_lint_metrics"; }
    if rc == 2 { return "lint_violations_detected"; }
    return "unknown_error";
}

inline fn lint_file(max_line_len: i64, max_nesting: i64, unused_vars: i64, deny_warnings: bool) -> LintReport {
    if max_line_len < 0 || max_nesting < 0 || unused_vars < 0 {
        return LintReport { ok: false, rc: 1, .. };
    }
    let warnings = source_lint_core::count_warns(max_line_len, unused_vars);
    let errors: i64 = if max_nesting > 6 { 1 } else { 0 };
    if errors > 0 || (deny_warnings && warnings > 0) {
        return LintReport { ok: false, rc: 2, warnings: warnings, errors: errors };
    }
    return LintReport { ok: true, rc: 0, warnings: warnings, errors: errors };
}
