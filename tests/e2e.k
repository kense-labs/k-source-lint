import std;
import source_lint from "..";

fn main() {
    let ok = source_lint::lint_file(120, 3, 0, false);
    assert(ok.ok && ok.warnings == 1 && ok.errors == 0);

    let strict = source_lint::lint_file(120, 3, 0, true);
    assert(!strict.ok && strict.rc == 2 && strict.warnings == 1);
    assert(source_lint::lint_diagnostic(strict.rc) == "lint_violations_detected");
    print("E2E OK");
}
