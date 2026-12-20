import std;
import publish_footnotes from "..";

fn main() {
    let pgs: const i64[3] = [1, 1, 2];
    let r1 = publish_footnotes::number_notes(pgs[..], 3, false);
    assert(r1.ok && r1.last_number == 3);
    let r2 = publish_footnotes::number_notes(pgs[..], 3, true);
    assert(r2.ok && r2.last_number == 1);

    let bad_pg: const i64[2] = [3, 2];
    let bad = publish_footnotes::number_notes(bad_pg[..], 2, false);
    assert(!bad.ok && bad.rc == 2);
    assert(publish_footnotes::footnotes_diagnostic(bad.rc) == "non_monotonic_or_invalid_page_numbers");

    let e1 = publish_footnotes::number_notes(pgs[..], 0, false);
    assert(!e1.ok && e1.rc == 1);
    assert(publish_footnotes::footnotes_diagnostic(0) == "ok");
    assert(publish_footnotes::footnotes_diagnostic(1) == "empty_footnote_list");
    print("E2E OK");
}
