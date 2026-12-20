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
    assert(font_subset::subset_diagnostic(0) == "ok");
    assert(font_subset::subset_diagnostic(1) == "invalid_subset_glyph_counts");
    assert(font_subset::subset_diagnostic(2) == "subset_exceeds_source_font");
    assert(font_subset::subset_diagnostic(99) == "unknown_error");
    let cov_r_1 = font_subset::export_subset(0, 20, false, 32);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
