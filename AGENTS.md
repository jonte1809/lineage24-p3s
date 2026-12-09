# AGENTS.md

Instructions for AI coding agents working in this repository. Read this first, then
`README.md` and `docs/REPRODUCE.md`.

## What this repository is

Unofficial LineageOS 24.0 / Android 17 (`cp2a`) port for the Samsung Galaxy S21 Ultra 5G
Exynos, codename **`p3s`** (SM-G998B), maintained by `jonte1809`.

This is a **patches and documentation repository**, not a full Android tree:

- Included: per-project patches (`project-patches/`), standalone patches (`patches/`),
  `roomservice.xml`, curated `extra-files/`, `build-p3s.sh`, docs and checksums.
- **Never included**: `out/`, ROM images or zips, proprietary Samsung/vendor blobs,
  stock firmware or FUS archives, signing keys, credentials, or other generated outputs.
  The repository is public; do not commit any of these.

## Non-negotiable rules

1. **No blobs, firmware, secrets or build outputs.** Check `git status` and
   `git diff --cached` before every commit.
2. **Device safety.** Never bypass FRP, verified boot or locks; never wipe/reset a device,
   reset a PIN or keystore, or relax SELinux (no permissive mode, no broad allow rules).
3. **No unapproved flashing.** Recovery/kernel/ROM flashes have caused bootloops before.
   Only flash after explicit owner approval and with a known-good backup/restore path.
4. **Kernel policy.** The in-tree `kernel/samsung/universal2100` 5.4 kernel bootloops on
   the device and is intentionally not being fixed. The device runs the **Floppy 5.4.305**
   kernel, which is the reference. Kernel-dependent fixes must target Floppy's tree, not
   the in-tree kernel, and the base must stay Linux 5.4 (never Floppy 5.10).
5. **Preserve existing work.** This tree may contain uncommitted user or other-agent
   changes. Investigate before deleting, reverting or reformatting anything, and never run
   destructive git commands without asking.

## Layout

| Path | Contents |
| --- | --- |
| `build-p3s.sh` | Build helper: `bacon` (default), `boot`, `sync`, `env`; ccache + `livelog`. |
| `roomservice.xml` | Local manifest for the matching LineageOS 24 / exy2100 projects. |
| `p3s-manifest.xml` | Saved `repo manifest` inventory at the checkpoint. |
| `p3s-changes.patch` | Repo-level tracked diff snapshot. Inspect before applying. |
| `project-patches/` | Per-project patches plus `project-map.txt` (apply in each checkout). |
| `patches/` | Standalone patches (kernel CFI, haptic firmware, RAM ccache, blur, ...). |
| `extra-files/` | Curated untracked configs, disabled files and Epic sources. |
| `docs/` | `REPRODUCE.md`, build checkpoints and the archived detailed README. |
| `artifacts-SHA256SUMS` | Hashes of a verified build's outputs (the outputs are not committed). |

## Building

Requires a matching LineageOS 24 (`cp2a`) checkout with the exy2100 device/kernel/vendor
projects synced, plus the usual Android build dependencies, `repo`, Git, ccache and a JDK.

```bash
./build-p3s.sh          # m -j64 bacon (ROM + recovery/OTA packaging)
./build-p3s.sh boot     # bootimage vendorbootimage dtboimage
./build-p3s.sh sync     # repo sync -c -j64 --force-sync --no-clone-bundle
./build-p3s.sh env      # lunch lineage_p3s-cp2a-userdebug + shell
```

`build-p3s.sh` uses a RAM ccache at `/dev/shm/ccache` (seeded from and flushed back to
`/mnt/sdb1/ccache`), which can be overridden with `CCACHE_DIR`/`CCACHE_DISK`; adjust those
paths for your machine. All output is appended to `livelog`.

A build is only considered successful when all of these appear:

- `check_target_files_vintf.py`: **COMPATIBLE**
- packaging: **Package Complete**
- Ninja: **Build Succeeded**

A successful build is **not** device verification. Flashing and retesting is required, and
the flasher must have a known-good backup/restore path.

## Working with the device

- ADB is available on the userdebug build (`adb root` works when enabled).
- Useful diagnostics: `dumpsys sensorservice`, `dumpsys fingerprint`,
  `dumpsys media.camera`, `adb shell dmesg | grep -iE 'ssp|qbt|fps_'`,
  `/proc/interrupts`, `getprop | grep -iE 'sensor|finger'`.
- Prefer read-only diagnostics. Do not change settings, restart services, clear log
  buffers or modify device state without explicit approval, and always disclose any
  mutation you made.
- The device may be reachable over Wi-Fi ADB rather than USB.

## Known device state (as of 2026-12-09)

- **Device-verified working:** boot, storage/media (C2 HAL selection + transcoding
  thread fix), sound, camera.
- **Kernel:** in-tree 5.4.302 bootloops; **Floppy 5.4.305** is flashed to every build and
  fixes Wi-Fi instability.
- **Sensors (gyro, light, proximity):** the vendor sensor HAL builds and caches its sensor
  list before the SSP MCU publishes sensor names; a bounded wait-shim fix is staged in
  recent work but not yet built/verified.
- **Fingerprint:** Qualcomm QBT2608 ultrasonic UDFPS. Touch forwarding is fixed by
  `ro.vendor.fingerprint.request_touch_event=true`, but enrollment still fails in the TEE
  trustlet at enroll stage 1 (wake-on-finger path); investigation ongoing.
- **FRP:** was active and has been resolved by the owner. Never attempt a bypass.
- Status text in `README.md` can lag behind the latest checkpoints; prefer `AGENTS.md`,
  `docs/` and recent commits.

## Applying and creating patches

- Apply patches inside their matching checkout (see `project-patches/project-map.txt`)
  and only if the change is not already present.
- Never apply both a standalone patch and an equivalent per-project patch.
- Inspect patches before applying; do not blindly apply over unrelated changes, and back
  up uncommitted work first.
- Keep new changes minimal and consistent with the existing device tree style. Split
  unrelated changes into separate patches/commits.
- When a duplicate fix is produced by multiple agents, verify the copies are identical
  and apply exactly one.

## Conventions

- Evidence first: every claim should cite a command output, log line or source reference.
  Label hypotheses as hypotheses.
- Commit messages describe the change and its verification. Do not add bot signatures or
  co-author trailers unless asked. Commits are authored as the repository owner
  (`jonte1809`).
- Before pushing: `git fetch`, check the remote state, then push to `origin` (never force
  push unless the owner explicitly asks).
