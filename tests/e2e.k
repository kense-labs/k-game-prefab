import std;
import game_prefab from "..";

fn main() {
    var p = game_prefab::PrefabSpec { component_mask: 5, nodes_per_prefab: 2, instances: 3, available_slots: 10 };
    let r = game_prefab::instantiate(p);
    assert(r.ok && r.spawned_entities == 6 && r.components_per_node == 2);

    var over = game_prefab::PrefabSpec { component_mask: 5, nodes_per_prefab: 2, instances: 6, available_slots: 10 };
    let e = game_prefab::instantiate(over);
    assert(!e.ok && e.rc == 3);
    assert(game_prefab::prefab_diagnostic(e.rc) == "insufficient_entity_slots");
    print("E2E OK");
}
