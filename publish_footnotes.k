namespace publish_footnotes;

import std;
import .internal.publish_footnotes_core;

struct FootnoteNumbering {
    ok:          bool = false,
    rc:          i64  = 0,
    note_count:  i64  = 0,
    last_number: i64  = 0,
}

inline fn footnotes_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_footnote_list"; }
    return "non_monotonic_or_invalid_page_numbers";
}

inline fn number_notes(pages: const i64[:], n: i64, per_page: bool) -> FootnoteNumbering {
    if n <= 0 || n > 16 || n > pages.len {
        return FootnoteNumbering { ok: false, rc: 1, .. };
    }
    if !publish_footnotes_core::pages_monotonic(pages, n) {
        return FootnoteNumbering { ok: false, rc: 2, .. };
    }
    var cur:       i64 = 0;
    var prev_page: i64 = -1;
    for i in 0..n {
        if per_page && pages[i] != prev_page { cur = 1; }
        else { cur += 1; }
        prev_page = pages[i];
    }
    return FootnoteNumbering { ok: true, rc: 0, note_count: n, last_number: cur };
}
