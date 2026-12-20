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
    assert(render_mesh::mesh_diagnostic(0) == "ok");
    assert(render_mesh::mesh_diagnostic(1) == "invalid_vertex_layout");
    assert(render_mesh::mesh_diagnostic(2) == "invalid_triangle_index_count");
    assert(render_mesh::mesh_diagnostic(3) == "index_out_of_vertex_bounds");
    assert(render_mesh::mesh_diagnostic(99) == "unknown_error");
    var cov_s_1 = render_mesh::MeshSpec { vertex_count: 0, vertex_stride: 32, index_count: 6, max_index: 3, index_bytes: 2 };
    let cov_r_1 = render_mesh::upload_mesh(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = render_mesh::MeshSpec { vertex_count: 4, vertex_stride: 32, index_count: 0, max_index: 3, index_bytes: 2 };
    let cov_r_2 = render_mesh::upload_mesh(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    print("E2E OK");
}
