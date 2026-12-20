import std;
import geometry_iges from "..";

fn main() {
    let s = geometry_iges::read_surface("SGDPT", 128, 3, 3);
    assert(s.ok && s.entity_type == 128 && s.u_degree == 3 && s.v_degree == 3);

    let bad = geometry_iges::read_surface("SGDP", 128, 3, 3);
    assert(!bad.ok && bad.rc == 1);
    assert(geometry_iges::iges_diagnostic(bad.rc) == "incomplete_iges_sections");
    print("E2E OK");
}
