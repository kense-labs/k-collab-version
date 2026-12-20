namespace collab_version_core;

import std;

fn count_in_range(vers: const i64[:], n: i64, lo: i64, hi: i64) -> i64 {
    var c: i64 = 0;
    for i in 0..n {
        if vers[i] >= lo && vers[i] <= hi { c += 1; }
    }
    return c;
}
