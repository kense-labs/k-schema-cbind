import std;
import schema_cbind from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for s_i in 3 {
        for f_i in 2 {
            for t_i in 4 {
                let sname = if s_i == 0 { "Packet" } else if s_i == 1 { "return" } else { "int" };
                let fname = if f_i == 0 { "seq" } else { "void" };
                let kt = if t_i == 0 { "i64" } else if t_i == 1 { "u64" } else if t_i == 2 { "u8" } else { "vec" };
                let flds: schema_cbind::CField[1] = [schema_cbind::CField { name: fname, k_type: kt }];
                let expected = s_i == 0 && f_i == 0 && t_i < 3;
                var out = schema_cbind::CHeaderOut { .. };
                let rc = schema_cbind::bind_header(sname, flds, out);
                let actual = rc == 0;
                let post = if expected {
                    out.fields_emitted == 1 && starts_with(out.header[..], "typedef struct {")
                } else {
                    out.fields_emitted == 0 && rc != 0
                };
                law(idx, expected, actual, post);
                idx += 1;
            }
        }
    }
}
