# Build checkpoint - 2026-12-08

Verified on this host for `lineage_p3s-cp2a-userdebug` (SM-G998B / p3s, Exynos 2100).

## Result

- Command: `m -j64 bacon` via `./build-p3s.sh`
- Kernel: universal2100 Linux `5.4.302-g34237952ad8c-dirty`
- RAM ccache: `/dev/shm/ccache`, limit 300G, uncompressed
- Incremental build time: 18m52s
- `check_target_files_vintf.py`: **COMPATIBLE**
- Packaging: **Package Complete**
- Ninja: **Build Succeeded**
- Historical CFI boot blocker: initcall dispatch patch included in build (`patches/kernel-cfi-initcall.patch`); **runtime boot not verified on a phone**.

## ROM artifact

```text
out/target/product/p3s/lineage-24.0-20261208-UNOFFICIAL-p3s.zip
SHA256 1bfe57692f085b7cd2d31924cc779a767c3d8d1ec4572990010203af32b59edf
```

`lineage_p3s-ota.zip` has the same SHA-256. `unzip -t` reports no compressed-data errors.

## Verified packaging contents

- `vendor/firmware/APVD_AUDIO_SLSI.bin` matches stock p3s FUS SHA-256 `c38f37fc1083a475d74a3d034b75e9c9cc5195a0dd2e2935ea8750325316eb1b`.
- `vendor/firmware/txse4.bin` matches stock p3s FUS SHA-256 `68e449f625036c9d2ad9fbd45e7bd25c66d603de68811669716e0c02447208f7`.
- CS40L25A haptic firmware (`cs40l20.bin`, `cs40l25a.wmfw`, `cs40l25a_exc.bin`, `cs40l25a_f0.bin`) is packaged in `vendor/firmware`.
- The built `vendor/etc/init/init.exynos2100.rc` contains the added `rear4`/OIS `chown` lines.
- `s3c2410_wdt`, `cs40l2x_vib`, `sec_vibrator`, CS35L41 and Samsung A-Box sound modules are in the 272-entry vendor ramdisk `modules.load`.

## Not verified

- On-device boot, SELinux enforcing at runtime, sound, vibration, camera, screen lock / FRP, screenshots, downloads, Wi-Fi stability, suspend/resume, recovery, encryption, OTA and restore.
- No Floppy rebase is applied.
- No runtime claim is made from packaging checks alone.

## Flashing safety

This is a build-tested checkpoint, not a release. Flash only on a matching SM-G998B p3s with matching `G998BXXSJHZC2` firmware, unlocked bootloader, verified off-device backup, matching recovery and a verified known-good restore. Do not mix kernels, modules, vendor partitions or slots. FRP and screen-lock state are separate from this build.

## Repository boundary

No proprietary vendor blobs, generated vendor tree, stock FUS archive, ROM images or `out/` tree are included in this repository.
