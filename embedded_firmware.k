namespace embedded_firmware;

import std;
import .internal.embedded_firmware_core;

struct FirmwareVersion {
    ok:          bool = false,
    rc:          i64  = 0,
    packed:      i64  = 0,
    sec_counter: i64  = 0,
}

inline fn firmware_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid firmware version tuple or negative fuse counter"; }
    return "anti-rollback violation: firmware security counter below hardware fuse";
}

inline fn read_version(maj: i64, min: i64, pat: i64, sec_counter: i64, min_fuse_counter: i64) -> FirmwareVersion {
    if !embedded_firmware_core::semver_ok(maj, min, pat) || sec_counter < 0 || min_fuse_counter < 0 {
        return FirmwareVersion { ok: false, rc: 1, .. };
    }
    if sec_counter < min_fuse_counter {
        return FirmwareVersion { ok: false, rc: 2, .. };
    }
    let pk = maj * 10000 + min * 100 + pat;
    return FirmwareVersion { ok: true, rc: 0, packed: pk, sec_counter: sec_counter };
}
