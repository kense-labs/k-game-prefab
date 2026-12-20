import std;
import game_prefab from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let insts: i64[3] = [0, 3, 6];
    let masks: i64[2] = [0, 7];
    for ii in 0..3 {
        for mi in 0..2 {
            let ic = insts[ii];
            let mk = masks[mi];
            var p = game_prefab::PrefabSpec { component_mask: mk, nodes_per_prefab: 2, instances: ic, available_slots: 10 };
            let res = game_prefab::instantiate(p);
            let exp = (mk > 0) && (ic > 0) && (ic * 2 <= 10);
            let post = if exp {
                res.rc == 0 && res.spawned_entities == ic * 2 && res.components_per_node == 3
            } else {
                res.rc > 0 && res.spawned_entities == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
