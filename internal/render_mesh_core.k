namespace render_mesh_core;

import std;

inline fn mesh_bytes(vcount: i64, vstride: i64, icount: i64, idx_bytes: i64) -> i64 {
    return vcount * vstride + icount * idx_bytes;
}
