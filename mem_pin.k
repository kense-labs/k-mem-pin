namespace mem_pin;

import std;
import .internal.mem_pin_core;

struct PinTable {
    buf_len: i64    = 64,
    count:   i64    = 0,
    offs:    i64[8] = [0; 8],
    lens:    i64[8] = [0; 8],
    active:  i64[8] = [0; 8],
}

struct PinResult {
    ok:          bool = false,
    rc:          i64  = 0,
    pin_id:      i64  = -1,
    active_pins: i64  = 0,
}

inline fn pin_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "pin range out of bounds"; }
    if rc == 2 { return "pin range overlaps existing pinned region"; }
    return "pin table full or invalid unpin id";
}

inline fn pin_range(p: PinTable&, offset: i64, len: i64) -> PinResult {
    if offset < 0 || len <= 0 || offset + len > p.buf_len {
        return PinResult { ok: false, rc: 1, pin_id: -1, active_pins: p.count };
    }
    for i in 0..8 {
        if p.active[i] == 1 {
            if mem_pin_core::ranges_overlap(offset, len, p.offs[i], p.lens[i]) {
                return PinResult { ok: false, rc: 2, pin_id: -1, active_pins: p.count };
            }
        }
    }
    for i in 0..8 {
        if p.active[i] == 0 {
            p.active[i] = 1;
            p.offs[i] = offset;
            p.lens[i] = len;
            p.count += 1;
            return PinResult { ok: true, rc: 0, pin_id: i, active_pins: p.count };
        }
    }
    return PinResult { ok: false, rc: 3, pin_id: -1, active_pins: p.count };
}

inline fn can_relocate(p: const PinTable&) -> bool {
    return p.count == 0;
}
