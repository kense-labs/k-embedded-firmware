namespace embedded_firmware_core;

import std;

inline fn semver_ok(maj: i64, min: i64, pat: i64) -> bool {
    return maj >= 0 && min >= 0 && pat >= 0;
}
