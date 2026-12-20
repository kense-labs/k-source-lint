import std;
import source_lint from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ll_i in 0..2 {
        for ns_i in 0..2 {
            for uv in 0..2 {
                for dw_i in 0..2 {
                    let ll = if ll_i == 0 { 80 } else { 120 };
                    let ns = if ns_i == 0 { 4 } else { 8 };
                    let dw = dw_i == 1;
                    let w = ll_i + uv;
                    let e = ns_i;
                    let exp = e == 0 && (!dw || w == 0);
                    let r = source_lint::lint_file(ll, ns, uv, dw);
                    let post = r.warnings == w && r.errors == e && (if exp { r.rc == 0 } else { r.rc == 2 });
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
