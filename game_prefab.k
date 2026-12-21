namespace game_prefab;

import std;
import .internal.game_prefab_core;

struct PrefabSpec {
    component_mask:   i64 = 7,
    nodes_per_prefab: i64 = 2,
    instances:        i64 = 3,
    available_slots:  i64 = 10,
}

struct InstantiateResult {
    ok:                  bool = false,
    rc:                  i64  = 0,
    spawned_entities:    i64  = 0,
    components_per_node: i64  = 0,
}

inline fn prefab_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_prefab_definition"; }
    if rc == 2 { return "invalid_instance_count"; }
    if rc == 3 { return "insufficient_entity_slots"; }
    return "unknown_error";
}

inline fn instantiate(req: PrefabSpec&) -> InstantiateResult {
    if req.component_mask <= 0 || req.nodes_per_prefab <= 0 {
        return InstantiateResult { ok: false, rc: 1, .. };
    }
    if req.instances <= 0 || req.instances > 256 {
        return InstantiateResult { ok: false, rc: 2, .. };
    }
    let total_entities = req.nodes_per_prefab * req.instances;
    if total_entities > req.available_slots {
        return InstantiateResult { ok: false, rc: 3, .. };
    }
    return InstantiateResult {
        ok:                  true,
        rc:                  0,
        spawned_entities:    total_entities,
        components_per_node: game_prefab_core::count_components(req.component_mask),
    };
}
