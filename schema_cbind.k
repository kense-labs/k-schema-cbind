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

inline fn is_c_keyword(name: const u8[:]) -> bool {
    return schema_cbind_core::is_c_keyword(name);
}

inline fn map_c_type(k_type: const u8[:]) -> const u8[:] {
    return schema_cbind_core::map_c_type(k_type);
}

inline fn bind_header(struct_name: const u8[:], fields: const CField[:], out: CHeaderOut&) -> i64 {
    out = CHeaderOut { .. };
    if struct_name.len == 0 {
        return 3;
    }
    if schema_cbind_core::is_c_keyword(struct_name) {
        return 1;
    }
    var buf: u8[..255] = "";
    if !schema_cbind_core::append_checked(buf, "typedef struct {\n") { return 3; }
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
        if !schema_cbind_core::append_checked(buf, "  ") { return 3; }
        if !schema_cbind_core::append_checked(buf, ct) { return 3; }
        if !schema_cbind_core::append_checked(buf, " ") { return 3; }
        if !schema_cbind_core::append_checked(buf, f.name[..]) { return 3; }
        if !schema_cbind_core::append_checked(buf, ";\n") { return 3; }
    }
    if !schema_cbind_core::append_checked(buf, "} ") { return 3; }
    if !schema_cbind_core::append_checked(buf, struct_name) { return 3; }
    if !schema_cbind_core::append_checked(buf, ";\n") { return 3; }
    out = CHeaderOut { header: buf[..], fields_emitted: fields.len };
    return 0;
}

inline fn bind_typedef(alias_name: const u8[:], k_type: const u8[:], out: CHeaderOut&) -> i64 {
    out = CHeaderOut { .. };
    if alias_name.len == 0 {
        return 3;
    }
    if schema_cbind_core::is_c_keyword(alias_name) {
        return 1;
    }
    let ct = schema_cbind_core::map_c_type(k_type);
    if ct.len == 0 {
        return 2;
    }
    var buf: u8[..255] = "";
    if !schema_cbind_core::append_checked(buf, "typedef ") { return 3; }
    if !schema_cbind_core::append_checked(buf, ct) { return 3; }
    if !schema_cbind_core::append_checked(buf, " ") { return 3; }
    if !schema_cbind_core::append_checked(buf, alias_name) { return 3; }
    if !schema_cbind_core::append_checked(buf, ";\n") { return 3; }
    out = CHeaderOut { header: buf[..], fields_emitted: 1 };
    return 0;
}

inline fn bind_forward_decl(struct_name: const u8[:], out: CHeaderOut&) -> i64 {
    out = CHeaderOut { .. };
    if struct_name.len == 0 {
        return 3;
    }
    if schema_cbind_core::is_c_keyword(struct_name) {
        return 1;
    }
    var buf: u8[..255] = "";
    if !schema_cbind_core::append_checked(buf, "typedef struct ") { return 3; }
    if !schema_cbind_core::append_checked(buf, struct_name) { return 3; }
    if !schema_cbind_core::append_checked(buf, " ") { return 3; }
    if !schema_cbind_core::append_checked(buf, struct_name) { return 3; }
    if !schema_cbind_core::append_checked(buf, ";\n") { return 3; }
    out = CHeaderOut { header: buf[..], fields_emitted: 0 };
    return 0;
}
