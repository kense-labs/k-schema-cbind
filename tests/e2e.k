import std;
import schema_cbind from "..";

fn main() {
    let flds: schema_cbind::CField[2] = [
        schema_cbind::CField { name: "len", k_type: "i64" },
        schema_cbind::CField { name: "flags", k_type: "u8" },
    ];
    var out = schema_cbind::CHeaderOut { .. };
    assert(schema_cbind::bind_header("k_slice_t", flds, out) == 0);
    assert(out.header[..] == "typedef struct {\n  int64_t len;\n  uint8_t flags;\n} k_slice_t;\n");

    let rc_kw = schema_cbind::bind_header("struct", flds, out);
    assert(rc_kw == 1 && schema_cbind::cbind_diagnostic(rc_kw) == "c_keyword_collision");

    assert(schema_cbind::bind_header("", flds, out) == 3);
    let f_bool: schema_cbind::CField[1] = [schema_cbind::CField { name: "ok", k_type: "bool" }];
    assert(schema_cbind::bind_header("k_flag_t", f_bool, out) == 0);
    let f_empty: schema_cbind::CField[1] = [schema_cbind::CField { name: "", k_type: "u8" }];
    assert(schema_cbind::bind_header("k_a_t", f_empty, out) == 3);
    let f_kw: schema_cbind::CField[1] = [schema_cbind::CField { name: "int", k_type: "i64" }];
    assert(schema_cbind::bind_header("k_a_t", f_kw, out) == 1);
    let f_badt: schema_cbind::CField[1] = [schema_cbind::CField { name: "x", k_type: "f32" }];
    assert(schema_cbind::bind_header("k_a_t", f_badt, out) == 2);
    let f_big: schema_cbind::CField[8] = [
        schema_cbind::CField { name: "long_abi_field_name_001", k_type: "u64" },
        schema_cbind::CField { name: "long_abi_field_name_002", k_type: "u64" },
        schema_cbind::CField { name: "long_abi_field_name_003", k_type: "u64" },
        schema_cbind::CField { name: "long_abi_field_name_004", k_type: "u64" },
        schema_cbind::CField { name: "long_abi_field_name_005", k_type: "u64" },
        schema_cbind::CField { name: "long_abi_field_name_006", k_type: "u64" },
        schema_cbind::CField { name: "long_abi_field_name_007", k_type: "u64" },
        schema_cbind::CField { name: "long_abi_field_name_008", k_type: "u64" },
    ];
    assert(schema_cbind::bind_header("k_big_t", f_big, out) == 3);
    assert(schema_cbind::cbind_diagnostic(2) == "unsupported_abi_type");
    assert(schema_cbind::cbind_diagnostic(3) == "empty_name_or_overflow");

    assert(schema_cbind::is_c_keyword("const"));
    assert(!schema_cbind::is_c_keyword("k_slice_t"));
    assert(schema_cbind::map_c_type("i32") == "int32_t");
    assert(schema_cbind::map_c_type("usize") == "size_t");
    assert(schema_cbind::bind_typedef("k_id_t", "u64", out) == 0);
    assert(out.header[..] == "typedef uint64_t k_id_t;\n");
    assert(schema_cbind::bind_typedef("int", "u64", out) == 1);
    assert(schema_cbind::bind_forward_decl("k_ctx_t", out) == 0);
    assert(out.header[..] == "typedef struct k_ctx_t k_ctx_t;\n");
    print("E2E OK");
}
