import std;
import mem_pin from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let offs = [0, 4, 8, 12, 16, 24];
    let lens = [0, 4, 8, 16];
    for oi in 0..6 {
        let off = offs[oi];
        for li in 0..4 {
            let ln = lens[li];
            var p = mem_pin::PinTable { buf_len: 32, .. };
            let _ = mem_pin::pin_range(p, 8, 8);
            let in_b = off >= 0 && ln > 0 && off + ln <= 32;
            let ov = off < 16 && 8 < off + ln;
            let exp = in_b && !ov;
            let r = mem_pin::pin_range(p, off, ln);
            let post = if exp {
                r.rc == 0 && r.active_pins == 2 && !mem_pin::can_relocate(p)
            } else {
                r.rc > 0 && p.count == 1
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
