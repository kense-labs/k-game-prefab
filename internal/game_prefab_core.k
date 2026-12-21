namespace game_prefab_core;

import std;

inline fn count_components(mask: i64) -> i64 {
    var n: i64 = 0;
    for i in 0..16 {
        if ((mask >> i) & 1) == 1 { n += 1; }
    }
    return n;
}
