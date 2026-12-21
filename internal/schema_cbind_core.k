namespace schema_cbind_core;

import std;

inline fn is_c_keyword(s: const u8[:]) -> bool {
    return s == "int" || s == "char" || s == "void" || s == "struct" || s == "return" || s == "typedef" || s == "static" || s == "const" || s == "extern" || s == "union";
}

inline fn map_c_type(t: const u8[:]) -> const u8[:] {
    if t == "i64" { return "int64_t"; }
    if t == "u64" { return "uint64_t"; }
    if t == "i32" { return "int32_t"; }
    if t == "u32" { return "uint32_t"; }
    if t == "i16" { return "int16_t"; }
    if t == "u16" { return "uint16_t"; }
    if t == "u8" { return "uint8_t"; }
    if t == "bool" { return "bool"; }
    if t == "f64" { return "double"; }
    if t == "usize" { return "size_t"; }
    return "";
}

inline fn append_checked(dst: u8[..255]&, src: const u8[:]) -> bool {
    if dst.len + src.len > 255 {
        return false;
    }
    dst.append(src);
    return true;
}
