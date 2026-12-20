import std;
import embedded_firmware from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for maj in -1..2 {
        for sc in 0..5 {
            for fuse in 1..4 {
                let exp = maj >= 0 && sc >= fuse;
                let r = embedded_firmware::read_version(maj, 1, 2, sc, fuse);
                let post = if exp { r.rc == 0 && r.packed == maj * 10000 + 102 && r.sec_counter == sc } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
