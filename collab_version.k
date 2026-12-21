namespace collab_version;

import std;
import .internal.collab_version_core;

struct VersionHistory {
    latest_ver: i64     = 1,
    count:      i64     = 1,
    vers:       i64[16] = [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
}

struct HistoryView {
    ok:            bool = false,
    rc:            i64  = 0,
    latest_ver:    i64  = 0,
    matched_count: i64  = 0,
}

inline fn version_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "stale_parent_version_conflict"; }
    if rc == 2 { return "history_capacity_full"; }
    return "invalid_version_query_range";
}

inline fn commit_version(h: VersionHistory&, parent_ver: i64) -> i64 {
    if parent_ver != h.latest_ver { return 1; }
    if h.count >= 16 { return 2; }
    let nv = h.latest_ver + 1;
    h.vers[h.count & 15] = nv;
    h.count += 1;
    h.latest_ver = nv;
    return 0;
}

inline fn list_versions(h: VersionHistory&, min_ver: i64, max_ver: i64) -> HistoryView {
    if min_ver < 1 || max_ver < min_ver {
        return HistoryView { ok: false, rc: 3, latest_ver: h.latest_ver, matched_count: 0 };
    }
    let cnt = collab_version_core::count_in_range(h.vers[..], h.count, min_ver, max_ver);
    return HistoryView { ok: true, rc: 0, latest_ver: h.latest_ver, matched_count: cnt };
}
