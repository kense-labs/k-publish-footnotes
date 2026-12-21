namespace publish_footnotes_core;

import std;

inline fn pages_monotonic(pages: const i64[:], n: i64) -> bool {
    for i in 0..n {
        if pages[i] <= 0 { return false; }
        if i > 0 && pages[i] < pages[i - 1] { return false; }
    }
    return true;
}
