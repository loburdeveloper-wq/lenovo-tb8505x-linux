# Source audit — uploaded `tb8505x-port-source.zip` (2026-12-05)

**Scope:** eight text files supplied from `m8-build/port-tb8505x`. No `overlay/` directory, kernel source or compiled image bytes were included in the ZIP. No build or device boot was performed in this audit.

## Critical finding — target and source are different variants

The supplied upstream README explicitly says **TB-8505F** and `akita_row_wifi`. The target here is **TB-8505X** and `akita_row_call`. The community maintainer also describes the upstream port as **TB-8505F only** (see links below). Renaming codename and replacing paths does **not** establish display, modem, DTB/DTBO, vendor or boot compatibility.

**Upstream port and attribution:**
- https://gitlab.com/redstar-team/ubports/lenovo-tab-m8/lenovo-tab-m8
- https://forums.ubports.com/topic/11344/looking-for-testers-port-for-lenovo-tab-m8-hd-tb-8505f/
- Upstream README in the supplied archive states GPLv3; verify applicable per-file source licensing before redistribution.

## Files reviewed and import decisions

| ZIP member | Decision | Why |
|---|---|---|
| `deviceinfo` | Imported exactly to `port/deviceinfo` | Captures local attempted TB-8505X config; contains a machine-specific `file://` kernel path; **not portable** without adaptation |
| `deviceinfo.original` | Imported to `port/reference/deviceinfo.original` | Reference to compare local config against parent copy; upstream provenance needs review |
| `build.sh` | Imported to `port/build.sh` | Shell wrapper that clones UBports build tools and runs a build; **not yet reproduced/verified here** |
| `NEXT_STEPS_UA.txt` | Imported as dated historical note | Accurately captures earlier state but its `flash_attempted=false` era is now outdated |
| `TB8505X_PORT_PREP_REPORT.json` | Imported with local source/destination paths redacted | Records earlier substitutions and their hashes; historical snapshot, not current test result |
| `README.md` | Not copied into repo root | Describes TB-8505F, includes a different installation layout, and reports hardware checks for upstream device, not our TB-8505X |
| `.gitlab-ci.yml` | **Not activated/imported** | CI has a step that downloads a `kdrivetool` binary and uploads built images to an external destination. Requires independent trust, access and license review |
| `customizelk.py` | **Not imported** | It patches an LK/bootloader image to suppress Orange State warning; outside the Linux boot goal and risky if treated as ordinary setup step |

## Configuration conflicts to investigate

- `port/deviceinfo` uses `deviceinfo_kernel_source=file:///home/Windows-is-shit/m8-build/kernel` — this path works only on that build host and is not a reproducible public kernel URL.
- `port/deviceinfo` specifies `systempart=/dev/disk/by-partlabel/system` in cmdline and a `deviceinfo_system_partition_size` equal to 4,085,252,096 bytes.
- Upstream installation instructions put `ubuntu.img` in **system** with `fastboot flash system ubuntu.img`; the experimental workflow actually used here wrote a 25.19-GB ext4 container containing `/ubuntu.img` to **userdata**, and a candidate `boot_userdata.img` removed `systempart=`. **These methods are not interchangeable without boot testing.**
- `deviceinfo_bootimg_header_version="2"` and other device-tree/offset values should be independently checked against the actual board and built Android boot image.
- A previous `TB8505X_PORT_PREP_REPORT.json` records edits to `overlay/system/etc/deviceinfo/devices/halium.yaml`, but that overlay file was **not included** in the supplied archive.
- The source-preparation note recorded a locked bootloader and no verified native boot route. Later MTKClient BROM data writes do **not** prove that Android Verified Boot or the boot chain will accept the modified image.

## Evidence status

**Confirmed:** userdata write (100% and final "Wrote" output); source ZIP reviewed; images prepared locally; the source ZIP contains the reported files.

**Not confirmed:** successful modified boot image flash, successful kernel/Halium boot, device hardware working in Ubuntu, source kernel's true remote upstream, consistency of TB-8505X DTB/DTBO and vendor interface.

**Do not publish the archive's TB-8505F hardware checklist as tested TB-8505X support.**
