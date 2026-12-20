import std;
import etl_catalog from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for a1 in 0..2 {
        for a2 in 0..2 {
            for qid in 0..4 {
                var cat = etl_catalog::DataCatalog { count: 2, .. };
                cat.ids[0] = 1; cat.schema_ver[0] = 2; cat.cols[0] = 5; cat.active[0] = a1 == 1;
                cat.ids[1] = 2; cat.schema_ver[1] = 4; cat.cols[1] = 9; cat.active[1] = a2 == 1;
                let exp = (qid == 1 && a1 == 1) || (qid == 2 && a2 == 1);
                let wv = if qid == 1 { 2 } else { 4 };
                let wc = if qid == 1 { 5 } else { 9 };
                let r = etl_catalog::describe_source(cat, qid);
                let post = if exp { r.rc == 0 && r.schema_ver == wv && r.cols == wc } else { r.rc > 0 && r.cols == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
