import std;
import geometry_iges from "..";

fn main() {
    let s = geometry_iges::read_surface("SGDPT", 128, 3, 3);
    assert(s.ok && s.entity_type == 128 && s.u_degree == 3 && s.v_degree == 3);

    let bad = geometry_iges::read_surface("SGDP", 128, 3, 3);
    assert(!bad.ok && bad.rc == 1);
    assert(geometry_iges::iges_diagnostic(bad.rc) == "incomplete_iges_sections");

    let b2 = geometry_iges::read_surface("SGDPT", 999, 3, 3);
    assert(!b2.ok && b2.rc == 2);
    let b3 = geometry_iges::read_surface("SGDPT", 128, 0, 3);
    assert(!b3.ok && b3.rc == 3);
    assert(geometry_iges::iges_diagnostic(0) == "ok");
    assert(geometry_iges::iges_diagnostic(2) == "unsupported_iges_surface_type");
    assert(geometry_iges::iges_diagnostic(3) == "invalid_surface_degree");
    print("E2E OK");
}
