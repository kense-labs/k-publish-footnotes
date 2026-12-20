import std;
import publish_footnotes from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let p1s: const i64[4]  = [0, 1, 2, 3];
    let p2s: const i64[2]  = [2, 3];
    let pps: const bool[2] = [false, true];
    for a in 0..4 {
        for b in 0..2 {
            for c in 0..2 {
                let pgs: const i64[3] = [1, p1s[a], p2s[b]];
                let exp = p1s[a] >= 1 && p2s[b] >= p1s[a];
                let r = publish_footnotes::number_notes(pgs[..], 3, pps[c]);
                var wlast: i64 = 3;
                if pps[c] {
                    if p2s[b] != p1s[a] { wlast = 1; }
                    else if p1s[a] != 1 { wlast = 2; }
                    else { wlast = 3; }
                }
                let post = if exp { r.rc == 0 && r.last_number == wlast } else { r.rc == 2 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
