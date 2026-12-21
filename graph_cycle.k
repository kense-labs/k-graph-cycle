namespace graph_cycle;

import std;
import .internal.graph_cycle_core;

struct CycleReport {
    ok:            bool = false,
    rc:            i64  = 0,
    has_cycle:     bool = false,
    blocked_nodes: i64  = 0,
}

fn cycle_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid graph vertex count";
}

fn find_cycle(adj: const bool[:], n: i64) -> CycleReport {
    if !graph_cycle_core::valid_n(n) || adj.len < 64 {
        return CycleReport { ok: false, rc: 1, has_cycle: false, blocked_nodes: 0 };
    }
    var indeg: i64[8] = [0; 8];
    for u in 0..n {
        for v in 0..n {
            if adj[u * 8 + v] { indeg[(v) & 7] += 1; }
        }
    }
    var cleared: i64 = 0;
    for step in 0..n {
        var picked: i64 = -1;
        for i in 0..n {
            if indeg[i] == 0 { picked = i; break; }
        }
        if picked < 0 { break; }
        indeg[(picked) & 7] = -1;
        cleared += 1;
        for v in 0..n {
            if adj[picked * 8 + v] { indeg[(v) & 7] -= 1; }
        }
    }
    let blocked = n - cleared;
    return CycleReport { ok: true, rc: 0, has_cycle: blocked > 0, blocked_nodes: blocked };
}
