namespace geometry_iges_core;

import std;

inline fn is_surface_type(etype: i64) -> bool {
    return etype == 128 || etype == 144 || etype == 114 || etype == 120;
}
