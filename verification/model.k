import std;
import graph_cycle from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for n in 0..4 {
        for mask in 0..8 {
            if n < 2 && mask > 1 { continue; }
            var adj: bool[64] = [false; 64];
            if n == 1 && mask == 1 { adj[0] = true; }
            if n >= 2 {
                if (mask & 1) != 0 { adj[0 * 8 + 1] = true; }
                if (mask & 2) != 0 { adj[1 * 8 + 0] = true; }
                if n == 3 && (mask & 4) != 0 { adj[1 * 8 + 2] = true; adj[2 * 8 + 0] = true; }
            }
            let exp = n > 0;
            var wcyc = false;
            if n == 1 { wcyc = mask == 1; }
            else if n == 2 { wcyc = (mask & 1) != 0 && (mask & 2) != 0; }
            else if n == 3 { wcyc = ((mask & 1) != 0 && (mask & 2) != 0) || ((mask & 1) != 0 && (mask & 4) != 0); }
            let r = graph_cycle::find_cycle(adj[..], n);
            let post = if exp { r.rc == 0 && r.has_cycle == wcyc && (if wcyc { r.blocked_nodes > 0 } else { r.blocked_nodes == 0 }) } else { r.rc > 0 && !r.has_cycle };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
