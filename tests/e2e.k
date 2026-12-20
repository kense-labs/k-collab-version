import std;
import collab_version from "..";

fn main() {
    var h = collab_version::VersionHistory { .. };
    assert(collab_version::commit_version(h, 1) == 0);
    assert(collab_version::commit_version(h, 1) == 1); // stale rejected
    let v = collab_version::list_versions(h, 1, 2);
    assert(v.ok && v.latest_ver == 2 && v.matched_count == 2);

    let bad = collab_version::list_versions(h, 3, 1);
    assert(!bad.ok && bad.rc == 3);
    assert(collab_version::version_diagnostic(bad.rc) == "invalid_version_query_range");
    print("E2E OK");
}
