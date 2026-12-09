# LineageOS 24.0 for Samsung Galaxy S21 Ultra 5G (Exynos)

Unofficial LineageOS 24.0 / Android 17 (`cp2a`) port for the Samsung Galaxy S21 Ultra 5G Exynos, codename **`p3s`** (SM-G998B).

## Status

**Device-verified:** the checkpoint build boots and runs on a physical SM-G998B (`p3s`). Feature-level verification is partial and listed below. The last verified build (`m -j64 bacon` via `./build-p3s.sh`, 18m52s incremental) completed and packaged: `check_target_files_vintf.py` reported **COMPATIBLE**, packaging reported **Package Complete**, and Ninja reported **Build Succeeded**. The ROM artifact is `lineage-24.0-20261208-UNOFFICIAL-p3s.zip`; see `artifacts-SHA256SUMS` and `docs/BUILD-CHECKPOINT-2026-12-08.md`.

Kernel: matching universal2100 Linux 5.4. No Floppy rebase is applied.

This is not a release. It boots and runs on the device, but several features are broken or unverified.

## Repository layout

| Path | Contents |
| --- | --- |
| `build-p3s.sh` | Build helper: `bacon` (default), `boot`, `sync`, `env`; ccache and `livelog`. |
| `roomservice.xml` | Local manifest for the matching LineageOS 24 / exy2100 projects. |
| `p3s-manifest.xml` | Saved `repo manifest` checkpoint inventory. |
| `p3s-changes.patch` | Repo-level tracked diff snapshot. Inspect before applying. |
| `project-patches/` | Per-project patches plus `project-map.txt` (apply inside each checkout). |
| `patches/` | Standalone patches, e.g. `kernel-cfi-initcall.patch`, `p3s-cs40l25a-firmware.patch`, `build-ram-ccache.patch`. |
| `extra-files/` | Curated untracked configs, `.disabled` files and Epic sources. |
| `docs/` | `REPRODUCE.md`, `BUILD-CHECKPOINT-2026-12-08.md` and the archived detailed `README-detailed.md`. |
| `artifacts-SHA256SUMS` | SHA-256 of the last verified build outputs (outputs are not in the repo). |
| `samfirm.py`, `p3s-build.log` | Samsung FUS helper; checkpoint build log snapshot. |

The full Android tree, `out/`, generated vendor trees, proprietary blobs and ROM images are **not** included.

## Build

Requires a matching LineageOS 24 (`cp2a`, Android 17) checkout with the exy2100 device/kernel/vendor projects synced, plus the usual Android build dependencies, `repo`, Git and ccache.

```bash
# Copy build-p3s.sh to the Android root, then:
./build-p3s.sh          # m -j64 bacon (ROM + recovery/OTA packaging)
./build-p3s.sh boot     # m -j64 bootimage vendorbootimage dtboimage
./build-p3s.sh sync     # repo sync -c -j64 --force-sync --no-clone-bundle
./build-p3s.sh env      # lunch lineage_p3s-cp2a-userdebug + shell
```

The script `cd`s to its own directory, sources `build/envsetup.sh` and lunches `lineage_p3s-cp2a-userdebug`.

**ccache:** builds use the RAM cache at `/dev/shm/ccache` uncompressed when available: it is seeded from `/mnt/sdb1/ccache` when empty, and new entries are flushed back to disk every 5 minutes and on exit. Otherwise it falls back to the compressed disk cache. Override with `CCACHE_DIR`, `CCACHE_COMPRESS` and `_JAVA_OPTIONS`. Build output is appended to `livelog`.

## Patches and docs

- Apply standalone patches inside their matching roots only if not already present (kernel patch in `kernel/samsung/universal2100`, `p3s-cs40l25a-firmware.patch` at the Android root). Never apply both a standalone and an equivalent project patch.
- Full instructions: `docs/REPRODUCE.md`. Checkpoint details: `docs/BUILD-CHECKPOINT-2026-12-08.md`. The previous detailed README is kept at `docs/README-detailed.md`.

## Device verification status

**Verified on a physical SM-G998B:** the checkpoint build boots and runs.

**Broken or not verified on device:** storage/media visibility and saving, media audio (dialer audio works), vibration, camera, gyroscope, adaptive brightness, screen lock/FRP, Wi-Fi stability, suspend/resume, recovery, encryption, OTA, restore and SELinux enforcing at runtime. Fixes in this tree are build-tested only until flashed and retested; packaging checks are not runtime proof.

No Floppy rebase or runtime feature fix is claimed. Flashing requires a matching SM-G998B `p3s` with matching `G998BXXSJHZC2` firmware, an unlocked bootloader, verified backups and a known-good restore; build success alone does not make an image flash-ready.
