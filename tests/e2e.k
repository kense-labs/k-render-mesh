import std;
import render_mesh from "..";

fn main() {
    var m = render_mesh::MeshSpec { vertex_count: 4, vertex_stride: 32, index_count: 6, max_index: 3, index_bytes: 2 };
    let r = render_mesh::upload_mesh(m);
    assert(r.ok && r.triangle_count == 2 && r.total_bytes == 140);

    var bad = render_mesh::MeshSpec { vertex_count: 4, vertex_stride: 32, index_count: 6, max_index: 4, index_bytes: 2 };
    let e = render_mesh::upload_mesh(bad);
    assert(!e.ok && e.rc == 3);
    assert(render_mesh::mesh_diagnostic(e.rc) == "index_out_of_vertex_bounds");
    print("E2E OK");
}
