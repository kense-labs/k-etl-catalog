import std;
import etl_catalog from "..";

fn main() {
    var cat = etl_catalog::DataCatalog { count: 2, .. };
    cat.ids[0] = 10; cat.schema_ver[0] = 3; cat.cols[0] = 8; cat.active[0] = true;
    cat.ids[1] = 20; cat.schema_ver[1] = 1; cat.cols[1] = 4; cat.active[1] = false;

    let r = etl_catalog::describe_source(cat, 10);
    assert(r.ok && r.schema_ver == 3 && r.cols == 8);

    let inact = etl_catalog::describe_source(cat, 20);
    assert(!inact.ok && inact.rc == 2);
    assert(etl_catalog::catalog_diagnostic(inact.rc) == "source not found or inactive");
    // edge coverage
    let inv = etl_catalog::describe_source(cat, 0);
    assert(!inv.ok && inv.rc == 1 && etl_catalog::catalog_diagnostic(inv.rc) == "invalid source id");
    print("E2E OK");
}
