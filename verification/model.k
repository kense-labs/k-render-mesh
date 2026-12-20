import std;
import render_mesh from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let mis: i64[3] = [2, 3, 4];
    let ics: i64[2] = [5, 6];
    for mi in 0..3 {
        for ii in 0..2 {
            for ib in 0..2 {
                let mx = mis[mi];
                let ic = ics[ii];
                let iby: i64 = if ib == 0 { 2 } else { 3 };
                var m = render_mesh::MeshSpec { vertex_count: 4, vertex_stride: 16, index_count: ic, max_index: mx, index_bytes: iby };
                let res = render_mesh::upload_mesh(m);
                let exp = (iby == 2) && (ic == 6) && (mx < 4);
                let post = if exp {
                    res.rc == 0 && res.triangle_count == 2 && res.total_bytes == 64 + 12
                } else {
                    res.rc > 0 && res.total_bytes == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
