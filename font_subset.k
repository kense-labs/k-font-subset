namespace font_subset;

import std;
import .internal.font_subset_core;

struct SubsetPlan {
    ok:          bool = false,
    rc:          i64  = 0,
    kept_glyphs: i64  = 0,
    out_bytes:   i64  = 0,
}

inline fn subset_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_subset_glyph_counts"; }
    if rc == 2 { return "subset_exceeds_source_font"; }
    return "unknown_error";
}

inline fn export_subset(total_glyphs: i64, req_glyphs: i64, has_notdef: bool, avg_bytes: i64) -> SubsetPlan {
    if total_glyphs <= 0 || req_glyphs <= 0 || avg_bytes <= 0 {
        return SubsetPlan { ok: false, rc: 1, .. };
    }
    let kept = if has_notdef { req_glyphs } else { req_glyphs + 1 };
    if kept > total_glyphs {
        return SubsetPlan { ok: false, rc: 2, .. };
    }
    return SubsetPlan { ok: true, rc: 0, kept_glyphs: kept, out_bytes: font_subset_core::estimate_bytes(kept, avg_bytes) };
}
