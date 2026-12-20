import std;
import graph_cycle from "..";

fn main() {
    var dag: bool[64] = [false; 64];
    dag[0 * 8 + 1] = true; dag[1 * 8 + 2] = true;
    let r1 = graph_cycle::find_cycle(dag[..], 3);
    assert(r1.ok && !r1.has_cycle && r1.blocked_nodes == 0);

    dag[2 * 8 + 0] = true;
    let r2 = graph_cycle::find_cycle(dag[..], 3);
    assert(r2.ok && r2.has_cycle && r2.blocked_nodes == 3);

    let bad = graph_cycle::find_cycle(dag[..], 0);
    assert(!bad.ok && bad.rc == 1);
    assert(graph_cycle::cycle_diagnostic(bad.rc) == "invalid graph vertex count");
    print("E2E OK");
}
