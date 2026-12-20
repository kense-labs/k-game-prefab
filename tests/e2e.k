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
    assert(game_prefab::prefab_diagnostic(0) == "ok");
    assert(game_prefab::prefab_diagnostic(1) == "empty_prefab_definition");
    assert(game_prefab::prefab_diagnostic(2) == "invalid_instance_count");
    assert(game_prefab::prefab_diagnostic(3) == "insufficient_entity_slots");
    assert(game_prefab::prefab_diagnostic(99) == "unknown_error");
    var cov_s_1 = game_prefab::PrefabSpec { component_mask: 0, nodes_per_prefab: 2, instances: 3, available_slots: 10 };
    let cov_r_1 = game_prefab::instantiate(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = game_prefab::PrefabSpec { component_mask: 5, nodes_per_prefab: 2, instances: 0, available_slots: 10 };
    let cov_r_2 = game_prefab::instantiate(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    print("E2E OK");
}
