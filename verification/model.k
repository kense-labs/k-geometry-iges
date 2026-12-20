import std;
import geometry_iges from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let secs:  const u8[:][2] = ["SGDPT", "SGDP"];
    let types: const i64[4]   = [128, 144, 100, 120];
    let degs:  const i64[2]   = [0, 3];
    for si in 0..2 {
        for ti in 0..4 {
            for di in 0..2 {
                let exp = si == 0 && types[ti] != 100 && degs[di] > 0;
                let r = geometry_iges::read_surface(secs[si], types[ti], degs[di], degs[di]);
                let post = if exp { r.rc == 0 && r.entity_type == types[ti] } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
