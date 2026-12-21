namespace schema_cbind_core;

import std;

inline fn is_c_keyword(s: const u8[:]) -> bool {
    return s == "int" || s == "char" || s == "void" || s == "struct" || s == "return" || s == "typedef" || s == "static";
}

inline fn map_c_type(t: const u8[:]) -> const u8[:] {
    if t == "i64" { return "int64_t"; }
    if t == "u64" { return "uint64_t"; }
    if t == "u8" { return "uint8_t"; }
    if t == "bool" { return "bool"; }
    return "";
}
