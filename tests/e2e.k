import std;
import embedded_firmware from "..";

fn main() {
    let v = embedded_firmware::read_version(2, 1, 5, 4, 4);
    assert(v.ok && v.packed == 20105 && v.sec_counter == 4);

    let rb = embedded_firmware::read_version(2, 1, 4, 3, 4);
    assert(!rb.ok && rb.rc == 2);
    assert(embedded_firmware::firmware_diagnostic(rb.rc) == "anti-rollback violation: firmware security counter below hardware fuse");
    let e1 = embedded_firmware::read_version(-1, 0, 0, 0, 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
