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
    print("E2E OK");
}
