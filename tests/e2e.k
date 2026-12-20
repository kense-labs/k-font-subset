import std;
import font_subset from "..";

fn main() {
    let r = font_subset::export_subset(200, 20, false, 32);
    assert(r.ok && r.kept_glyphs == 21 && r.out_bytes == 800);

    let ov = font_subset::export_subset(20, 20, false, 32);
    assert(!ov.ok && ov.rc == 2);
    assert(font_subset::subset_diagnostic(ov.rc) == "subset_exceeds_source_font");

    let inc = font_subset::export_subset(20, 20, true, 32);
    assert(inc.ok && inc.kept_glyphs == 20);
    print("E2E OK");
}
