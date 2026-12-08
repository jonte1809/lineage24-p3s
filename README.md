# p3s Android 17 / LineageOS 24.0 (`cp2a`) port — work backup

Temporary backup of in-progress work on **Samsung Galaxy S21 Ultra Exynos `p3s` / SM-G998B**, target `lineage_p3s-cp2a-userdebug`, Android 17, kernel 5.4.

Base trees are exy2100 LineageOS 23.2 + Samsung SLSI + LineageOS 24.0 platform pieces; device `p3s` scaffold; `hardware/samsung` exy2100 fork; Samsung SLSI exynos exy2100 fork. See `roomservice.xml` + `p3s-manifest.xml`.

## Status

- **Kernel + `boot` artifacts built:** `boot.img`, `vendor_boot.img`, `dtbo.img`.
- **272 / 272 `modules.load` verified staged.**
- **Stock `G998BXXSJHZC2` p3s vendor blobs extracted**; p3s vendor makefiles regenerated.
- **Stock audio/sensor configs:** `mixer_paths.xml`, `mixer_gains.xml`, `sensors/hals.conf`; stock `mixer_gains` include preserved.
- **Firmware additions:** `p3_*`, `w9020_p3_c0..c3`, `p3_vl53l5`, `p3_00_generic_xtalk_shape`, `y792_p3`; `y792_o1→y792_p3`; `libtriplecam→libmulticam`.
- **DTBO `p3s.cfg` corrected:** custom revision fields match stock 8-entry table; `custom0/custom1`.
- **Corrected DTBO + boot + vendor_boot targets.**
- **Repaired numerous newer-Clang kernel errors.**
- **Repaired Android 17 Soong issues:** `c2`, namespaces, Epic, `protobuf_vendorcompat`, `hardware/samsung` `sysinput`, ConsumerIR disable, Lineage `WirelessFastCharge` disable, etc.
- **Repaired many Android 17 SELinux collisions** in `samsung_slsi`, `universal2100`, `sysfs`, `epic`, `genfs`, `vertex10`, property contexts.
- **Display / framework:** Ultra `config.xml` auto-brightness arrays corrected; `displayconfig` uses `default.xml`, not real panel id; `mixer`; `modules`; p3s vs o1s confusion reduced.
- **Removed duplicate vendor modules:** `libivp.elf`, `liblog.elf`, `libnn.elf`, etc. **`librecordalive` resolved correctly:** keep real p3s prebuilt; remove common empty stub.
- **Fingerprint / IDs:** real stock fingerprint `samsung/p3sxxx/essi:15/AP3A.240905.015.A2/G998BXXSJHZC2:user/release-keys`; `SM-G998B`; stock PDA `G998BXXSJHZC2`.

## Latest checkpoint — **not phone tested**

**Repo:** <https://github.com/jonte1809/lineage24-p3s>

- **`m -j64 bacon` completed successfully** for patched Linux 5.4 `p3s`; VINTF **`COMPATIBLE`**; `Package Complete`; `Build Succeeded`.
- **CFI initcall patch:** `patches/kernel-cfi-initcall.patch`. Narrow `__nocfi` call only for exact built-in init or exact `MODULE_STATE_COMING` module `mod->init`; original `s3c2410_wdt` strict-CFI panic addressed **in build**, runtime not verified. Applies inside `kernel/samsung/universal2100`.
- **Vibration patch:** `patches/p3s-cs40l25a-firmware.patch`. Adds verified stock p3s CS40L25A `cs40l20.bin`, `cs40l25a.wmfw`, `cs40l25a_exc.bin`, `cs40l25a_f0.bin` + matching vendor copy rules; no runtime haptic test. Requires matching stock `G998BXXSJHZC2` + don't add duplicates.
- **RAM cache:** `patches/build-ram-ccache.patch`. Optional `CCACHE_DIR`, `CCACHE_COMPRESS`, `_JAVA_OPTIONS`; `/dev/shm/ccache`, `CCACHE_COMPRESS=0`, `_JAVA_OPTIONS=-Xmx256g`, `CCACHE_DIR=... ccache -M 256G`, `m -j64`. No speedup benchmark.
- **Not applied / verified:** **Floppy rebase to `FlopKernel-Series/flop_exynos2100_kernel`**, **Sound**, **Vibration runtime**, **Screenlocks**, **Camera**, screenshot/download, SELinux enforcing + matching full-partition test. Kernel remains matching universal2100 Linux 5.4; don't rebase to FloppyKernel 5.10.
- **Sound finding:** verbatim stock `mixer_paths`, `mixer_gains`, `mixer`, CS35L40 + matching audio firmware present; no output-routing change; keypad/dialer tones only through earpiece + no other sound requires `AudioFlinger`, `AudioPolicy`, HAL, routing + SELinux + hardware diagnostics.
- **Screenlock finding:** PINs don't work + “Screen lock has already been changed”; no reset/wipe; need correct current PIN + error stage + `LockSettings`, Keyguard, CE/FBE, SELinux + matching `rom.patch` diagnostics.
- **Reproducibility:** `docs/REPRODUCE.md`; full matching stock + proprietary + generated vendor + outputs remain off GitHub.

## Current blocker / progress

- **`m -j64 bacon` completed successfully**; runtime blocker originally `s3c2410_wdt` strict CFI `__cfi_check_fail` + `__cfi_check`, `do_one_initcall`, `do_init_module`, `load_module`, before Android `init`; CFI patch built, phone verification pending.
- `checkpolicy` passed; `file_contexts`, `genfs_contexts`, property/domain collision fixes in.
- `file_contexts` duplicates removed: `/dev/goodix_fp`, `samsung.hardware.media.c2-service`.
- `genfs_contexts` duplicates removed: `gpu_freq_table`, `npu_exynos/version`.
- Type collisions fixed: `sysfs_block`, `sysfs_npu_version`, `hal_vendor_epic_service`, etc.
- `build-manifest.xml` required checked-out `hardware/samsung/nfc`; synced; `repo manifest -o - -r` verified.
- **`audio.primary.exynos2100.so` `PreProcess*` issue fixed correctly:** p3s `vendor/lib/librecordalive.so` restored; empty `librecordalive` `cc_library_shared` removed from `universal2100-common`; exactly one real p3s `librecordalive`; stock `PreProcess*` symbols verified.
- `check_target_files_vintf.py` output: **`COMPATIBLE`**.
- Packaging: `Package Complete`; Lineage recovery zip + `boot` + `vendor_boot` + `dtbo` + `recovery` + `vbmeta`.
- `artifacts-SHA256SUMS`.
- Build outputs (not included in GitHub repo):
  - `out/target/product/p3s/lineage-24.0-20261208-UNOFFICIAL-p3s.zip`
  - `out/target/product/p3s/lineage_p3s-ota.zip`
  - `out/target/product/p3s/boot.img`
  - `out/target/product/p3s/vendor_boot.img`
  - `out/target/product/p3s/dtbo.img`
  - `out/target/product/p3s/recovery.img`
  - `out/target/product/p3s/vbmeta.img`
- **No on-device testing.**

## Known limitations

- `vendor.lineage.health-service.samsung` disabled because Android 17 `vendor.lineage.health` no longer has `WirelessFastCharge` AIDL V3; only default Lineage health. No Samsung charging/fast-charge/wireless-fast-charge.
- Brightness/panel-specific tuning incomplete; `displayconfig` `default.xml`; real panel `display_id` not known; panel peak nits / `displayconfig` curves need tuning; status-bar height TODO.
- SELinux not confirmed enforcing; policy is incomplete.
- Stock `G998BXXSJHZC2` matching vendor/modem/firmware required.
- `vendor.lineage.health` AIDL `frozen:true`; disabled Samsung health service `Android.bp` saved as `.disabled`, not active.
- `prebuilts/misc/protobuf_vendorcompat/Android.bp` disabled/saved `.disabled`.
- `hardware/samsung/hidl/consumerir/Android.bp` disabled/saved `.disabled`.
- `hardware/samsung/aidl/lineage_health/Android.bp` disabled/saved `.disabled`.
- `hardware/samsung_slsi-linaro/exynos/epic` kang'd untracked Epic tree saved here.
- Displayconfig source `device/samsung/p3s/configs/display/displayconfig.xml`.
- `mixer_gains` `mixer_paths` sensors files are stock verbatim except p3s `mixer_gains` + packaging edits.
- Full runtime unknown: boot, display, touch + S Pen, camera, audio, RIL, Wi-Fi/BT, UWB, sensors, FOD, charging, S Pen charging, recovery, encryption, OTA, battery, suspend, Samsung specifics.
- Flashing caveats: unlocked Samsung bootloader; custom recovery; matching `vbmeta` disable verity/verification; testkey AVB `--flags 3`; correct super layout; full stock + current custom ROM backup; EFS safe; stock restore.

## Contents

- `p3s-changes.patch` — repo-level tracked diff snapshot.
- `project-patches/` — per-project tracked `git diff --binary` patches + `project-map.txt`.
- `extra-files/p3s-configs/` — p3s device `configs/` snapshot incl. untracked `mixer_gains`, `mixer_paths`, `hals`, display.
- `extra-files/disabled/` — `.disabled` files created by disabling broken modules.
- `extra-files/epic/` — kang'd Epic source tree.
- `roomservice.xml` — `.repo/local_manifests/roomservice.xml`.
- `p3s-manifest.xml` — `repo manifest -o`, not revision-as-HEAD because an unrelated `hardware/samsung/nfc` project wasn't synced.
- `build-p3s.sh` — Android build helper logging to `livelog`, `m -j64`, `ccache`, `lunch lineage_p3s-cp2a-userdebug`, `boot`/`bacon`.
- `samfirm.py` — Samsung FUS downloader/decryptor.
- `p3s-build.log` — `livelog` snapshot.
- **Not included:** full Android tree, `out/`, generated `vendor/samsung/p3s` proprietary vendor blobs, stock Samsung FUS firmware, downloaded `super`, caches, secrets. Re-extract p3s vendor from stock `G998BXXSJHZC2` if needed; common vendor tree required separately.

## Reapply roughly

```bash
cd /path/to/lineage-24.0
mkdir -p .repo/local_manifests
cp roomservice.xml .repo/local_manifests/roomservice.xml
# repo sync -c -j64 --force-sync --no-clone-bundle

# Apply per-project patches from inside the matching checkout, e.g.:
cd device/samsung/p3s
git apply /path/to/device_samsung_p3s.patch

# Or inspect combined patch `p3s-changes.patch`.
# Copy curated untracked extras as appropriate:
#   extra-files/p3s-configs/*        -> device/samsung/p3s/configs/
#   extra-files/disabled/*           -> matching `.disabled` locations
#   extra-files/epic/*               -> hardware/samsung_slsi-linaro/exynos/epic/
```

## Build

```bash
source build/envsetup.sh
lunch lineage_p3s-cp2a-userdebug
m -j64 bootimage vendorbootimage dtboimage   # boot test
m -j64 bacon                                 # full ROM
```

Or `./build-p3s.sh boot` / `./build-p3s.sh`. Output appends to `livelog`.

## Source tree edits summary

- `device/samsung/p3s`: device, overlay, proprietary list, configs, modules/firmware packaging, display/brightness.
- `device/samsung/universal2100-common`: packages, SELinux, DTBO `p3s.cfg`, kernel module lists? inspect patch.
- `device/samsung_slsi/sepolicy`: policy collision fixes.
- `hardware/samsung`: Soong `sysinput`, ConsumerIR disabled, Lineage health disabled.
- `hardware/samsung_slsi-linaro/exynos`: Epic kang.
- `kernel/samsung/universal2100`: Clang-17+ `-Werror` source + `-Wno-uninitialized-const-pointer`, real uninitialized fixes, Wacom/Broadcom/Samsung driver forward-port fixes.
- `vendor/samsung/p3s` generated + cleaned; **not included** here.
- `vendor/samsung/universal2100-common` restored + used; **not included** here.
- `build-p3s.sh`, `tools/samfirm.py`.
- `prebuilts/misc/protobuf_vendorcompat` disabled.
- `hardware/lineage/interfaces/health/aidl` reverted `frozen:true` earlier but no current diff; don't lose on reapply if needed.
