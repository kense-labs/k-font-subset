namespace font_subset_core;

inline fn estimate_bytes(glyphs: i64, avg_glyph_bytes: i64) -> i64 {
    return 128 + glyphs * avg_glyph_bytes;
}
