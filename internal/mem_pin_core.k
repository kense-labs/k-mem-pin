namespace mem_pin_core;

import std;

inline fn ranges_overlap(a0: i64, al: i64, b0: i64, bl: i64) -> bool {
    return a0 < b0 + bl && b0 < a0 + al;
}
