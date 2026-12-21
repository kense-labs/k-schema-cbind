namespace schema_cbind;

import std;
import .internal.schema_cbind_core;

struct CField {
    name:   u8[..23] = "",
    k_type: u8[..15] = "",
}

struct CHeaderOut {
    header:         u8[..255] = "",
    fields_emitted: i64       = 0,
}

inline fn cbind_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "c_keyword_collision"; }
    if rc == 2 { return "unsupported_abi_type"; }
    return "empty_name_or_overflow";
}

inline fn bind_header(struct_name: const u8[:], fields: const CField[:], out: CHeaderOut&) -> i64 {
    out = CHeaderOut { .. };
    if struct_name.len == 0 {
        return 3;
    }
    if schema_cbind_core::is_c_keyword(struct_name) {
        return 1;
    }
    var buf = str("typedef struct {\n");
    for i in fields.len {
        let f = fields[i];
        if f.name.len == 0 {
            return 3;
        }
        if schema_cbind_core::is_c_keyword(f.name[..]) {
            return 1;
        }
        let ct = schema_cbind_core::map_c_type(f.k_type[..]);
        if ct.len == 0 {
            return 2;
        }
        buf.append("  ");
        buf.append(ct);
        buf.push(32);
        buf.append(f.name[..]);
        buf.append(";\n");
    }
    buf.append("} ");
    buf.append(struct_name);
    buf.append(";\n");
    if buf.len > 255 {
        return 3;
    }
    out = CHeaderOut { header: buf[..], fields_emitted: fields.len };
    return 0;
}
