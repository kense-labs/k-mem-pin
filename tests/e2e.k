import std;
import mem_pin from "..";

fn main() {
    var p = mem_pin::PinTable { buf_len: 64, .. };
    assert(mem_pin::can_relocate(p));
    let r1 = mem_pin::pin_range(p, 8, 16);
    assert(r1.ok && r1.active_pins == 1 && !mem_pin::can_relocate(p));
    let r2 = mem_pin::pin_range(p, 24, 16);
    assert(r2.ok && r2.active_pins == 2);

    let ov = mem_pin::pin_range(p, 16, 8);
    assert(!ov.ok && ov.rc == 2);
    assert(mem_pin::pin_diagnostic(ov.rc) == "pin range overlaps existing pinned region");

    let oob = mem_pin::pin_range(p, 60, 8);
    assert(!oob.ok && oob.rc == 1);
    assert(mem_pin::pin_diagnostic(99) == "pin table full or invalid unpin id");
    var pf = mem_pin::PinTable { buf_len: 64, .. };
    for i in 0..8 {
        assert(mem_pin::pin_range(pf, i * 4, 4).ok);
    }
    let full = mem_pin::pin_range(pf, 40, 4);
    assert(!full.ok && full.rc == 3);
    print("E2E OK");
}
