import std;
import font_subset from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for tot_i in 0..3 {
        for req_i in 0..4 {
            for nd in 0..2 {
                let tot = if tot_i == 0 { 0 } else if tot_i == 1 { 10 } else { 50 };
                let req = if req_i == 0 { 0 } else if req_i == 1 { 5 } else if req_i == 2 { 10 } else { 60 };
                let kept = if nd == 1 { req } else { req + 1 };
                let exp = tot > 0 && req > 0 && kept <= tot;
                let r = font_subset::export_subset(tot, req, nd == 1, 16);
                let post = if exp {
                    r.rc == 0 && r.kept_glyphs == kept && r.out_bytes == 128 + kept * 16
                } else {
                    r.rc > 0 && r.kept_glyphs == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
