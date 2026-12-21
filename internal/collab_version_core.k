namespace collab_version_core;

import std;

inline fn count_in_range(vers: const i64[:], n: i64, lo: i64, hi: i64) -> i64 {
    let lim = if n < vers.len { n } else { vers.len };
    var c: i64 = 0;
    for i in 0..lim {
        if vers[i] >= lo && vers[i] <= hi { c += 1; }
    }
    return c;
}
