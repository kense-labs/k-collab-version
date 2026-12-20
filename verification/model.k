import std;
import collab_version from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let pvers: const i64[4] = [0, 1, 2, 3];
    let his:   const i64[4] = [0, 1, 2, 5];
    for pi in 0..4 {
        for hi in 0..4 {
            var h = collab_version::VersionHistory { .. };
            collab_version::commit_version(h, 1); // now latest_ver = 2
            let rc_c = collab_version::commit_version(h, pvers[pi]);
            let c_ok = pvers[pi] == 2;
            let v = collab_version::list_versions(h, 1, his[hi]);
            let exp = c_ok && his[hi] >= 1;
            let act = (rc_c == 0) && v.ok;
            let post = if exp { h.latest_ver == 3 && v.matched_count >= 1 } else { !act };
            law(idx, exp, act, post);
            idx += 1;
        }
    }
}
