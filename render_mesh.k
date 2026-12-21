namespace render_mesh;

import std;
import .internal.render_mesh_core;

struct MeshSpec {
    vertex_count:  i64 = 4,
    vertex_stride: i64 = 32,
    index_count:   i64 = 6,
    max_index:     i64 = 3,
    index_bytes:   i64 = 2,
}

struct MeshBuffer {
    ok:             bool = false,
    rc:             i64  = 0,
    triangle_count: i64  = 0,
    total_bytes:    i64  = 0,
}

inline fn mesh_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_vertex_layout"; }
    if rc == 2 { return "invalid_triangle_index_count"; }
    if rc == 3 { return "index_out_of_vertex_bounds"; }
    return "unknown_error";
}

inline fn upload_mesh(req: MeshSpec&) -> MeshBuffer {
    if req.vertex_count <= 0 || req.vertex_stride <= 0 || (req.index_bytes != 2 && req.index_bytes != 4) {
        return MeshBuffer { ok: false, rc: 1, .. };
    }
    if req.index_count <= 0 || (req.index_count % 3) != 0 {
        return MeshBuffer { ok: false, rc: 2, .. };
    }
    if req.max_index < 0 || req.max_index >= req.vertex_count {
        return MeshBuffer { ok: false, rc: 3, .. };
    }
    return MeshBuffer {
        ok:             true,
        rc:             0,
        triangle_count: req.index_count / 3,
        total_bytes:    render_mesh_core::mesh_bytes(req.vertex_count, req.vertex_stride, req.index_count, req.index_bytes),
    };
}
