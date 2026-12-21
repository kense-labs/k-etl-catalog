namespace etl_catalog;

import std;
import .internal.etl_catalog_core;

struct DataCatalog {
    count:      i64     = 0,
    ids:        i64[8]  = [0; 8],
    schema_ver: i64[8]  = [0; 8],
    cols:       i64[8]  = [0; 8],
    active:     bool[8] = [false; 8],
}

struct SourceDesc {
    ok:         bool = false,
    rc:         i64  = 0,
    schema_ver: i64  = 0,
    cols:       i64  = 0,
}

fn catalog_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid source id"; }
    return "source not found or inactive";
}

fn describe_source(cat: DataCatalog&, src_id: i64) -> SourceDesc {
    if !etl_catalog_core::valid_source_id(src_id) {
        return SourceDesc { ok: false, rc: 1, schema_ver: 0, cols: 0 };
    }
    for i in 0..cat.count {
        if cat.ids[i] == src_id && cat.active[i] {
            return SourceDesc { ok: true, rc: 0, schema_ver: cat.schema_ver[(i) & 7], cols: cat.cols[(i) & 7] };
        }
    }
    return SourceDesc { ok: false, rc: 2, schema_ver: 0, cols: 0 };
}
