namespace geometry_iges;

import std;
import .internal.geometry_iges_core;

struct IgesSurface {
    ok:          bool = false,
    rc:          i64  = 0,
    entity_type: i64  = 0,
    u_degree:    i64  = 0,
    v_degree:    i64  = 0,
}

inline fn iges_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "incomplete_iges_sections"; }
    if rc == 2 { return "unsupported_iges_surface_type"; }
    return "invalid_surface_degree";
}

inline fn read_surface(sections: const u8[:], entity_type: i64, u_deg: i64, v_deg: i64) -> IgesSurface {
    var has_g = false; var has_d = false; var has_p = false; var has_t = false;
    for i in 0..sections.len {
        let c = sections[i];
        if c == 71 { has_g = true; }
        else if c == 68 { has_d = true; }
        else if c == 80 { has_p = true; }
        else if c == 84 { has_t = true; }
    }
    if !has_g || !has_d || !has_p || !has_t {
        return IgesSurface { ok: false, rc: 1, .. };
    }
    if !geometry_iges_core::is_surface_type(entity_type) {
        return IgesSurface { ok: false, rc: 2, .. };
    }
    if u_deg < 1 || u_deg > 7 || v_deg < 1 || v_deg > 7 {
        return IgesSurface { ok: false, rc: 3, .. };
    }
    return IgesSurface { ok: true, rc: 0, entity_type: entity_type, u_degree: u_deg, v_degree: v_deg };
}
