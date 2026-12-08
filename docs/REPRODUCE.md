# Reproduce / build `lineage24-p3s` for Samsung Galaxy S21 Ultra Exynos `p3s`

Repo: <https://github.com/jonte1809/lineage24-p3s>

**Status: build-tested checkpoint, not phone-tested release.** A patched Linux **5.4** LineageOS **24.0 / Android 17 `cp2a`** `m -j64 bacon` rebuild was checked for compilation + packaging + VINTF. Sound, vibration, screen lock, camera, Floppy rebase, SELinux enforcing, encryption, and matching-flash runtime are **not verified**. Current added vibration patch only guarantees packaging of verified stock CS40L25A firmware.

## Target + base requirements

- Device: **Samsung Galaxy S21 Ultra Exynos**, model **SM-G998B**, codename **`p3s`** (not `o1s`, `t2s`, `r9s`, Snapdragon `p3q`, or `p3sx`).
- Target: `lineage_p3s-cp2a-userdebug`, `TARGET_PRODUCT=lineage_p3s`, Android **17**, LineageOS **24.0**.
- Build product: `lineage_p3s-cp2a-userdebug`; `m -j64 bacon`; append output to `livelog`.
- Kernel: matching **universal2100 Linux 5.4**, Samsung SLSI, matching hardware + vendor trees; not FloppyKernel 5.10; **Floppy `flop_exynos2100_kernel` rebase is not applied**.
- Stock firmware: official Samsung FUS **`G998BXXSJHZC2`** for matching SM-G998B, verified originals; no re-packed stock, no mixed BL/CP, no mismatched vendor/modem/firmware.
- Stock p3s + universal2100 vendor blobs extracted separately; **none are in this repo**.
- Verbatim p3s **`mixer_paths.xml`, `mixer_gains.xml`, `sensors/hals.conf`**, `mixer` + matching audio firmware; current `mixer_paths` + `mixer_gains` match stock. `mixer_paths.xml` includes `/vendor/etc/mixer_gains.xml`.
- **CS40L25A haptic firmware** from matching stock p3s, unmodified:
  - `vendor/firmware/cs40l20.bin`
  - `vendor/firmware/cs40l25a.wmfw`
  - `vendor/firmware/cs40l25a_exc.bin`
  - `vendor/firmware/cs40l25a_f0.bin`

  Patch `patches/p3s-cs40l25a-firmware.patch` adds these + matching copy rules; it adds no invented files.
- No duplicate kernel modules or vendor libs; check generated `modules.load`, `modules.dep`, `vendor_dlkm`, `system_dlkm`, `vendor_ramdisk`, `recovery`, `vendor`, `super`, `vbmeta`, `dtbo`, `boot`, `vendor_boot`, `recovery`.
- Host: Linux + `repo`, Git, Ccache, Android build tools + SDK + JDK + disk/RAM; output space for `out/`, full backups + stock restore. No secrets in repo.

## Fresh source checkout

Use your matching LineageOS 24 / Android 17 `repo` checkout + required exy2100 / Samsung SLSI hardware + vendor common. Do not substitute LineageOS 23.2 or FloppyKernel 5.10 kernel alone.

```bash
# Matching LineageOS 24 repo checkout; exact repo URL/branch from matching manifest.
repo sync -c -j64 --force-sync --no-clone-bundle

mkdir -p .repo/local_manifests
cp roomservice.xml .repo/local_manifests/roomservice.xml   # copy from this repo
# repo sync -c -j64 --force-sync --no-clone-bundle
```

The saved `roomservice.xml`, `p3s-manifest.xml`, `project-patches/`, `patches/`, `extra-files/`, `build-p3s.sh`, `samfirm.py`, and `artifacts-SHA256SUMS` are provided. `p3s-manifest.xml` is a checkpoint inventory, not proof that proprietary blobs are included.

### Apply curated source checkpoint

On matching base, inspect + apply relevant per-project patches inside their matching checkouts. Do not blindly apply conflicting patches over unrelated changes; preserve uncommitted work first.

```bash
# Example only; choose patches not already present in base:
cd device/samsung/p3s
git apply /path/to/lineage24-p3s/project-patches/device_samsung_p3s.patch

cd ../universal2100-common
git apply /path/to/lineage24-p3s/project-patches/device_samsung_universal2100-common.patch

cd ../../..  # Android root; actual path adjusted
```

Matching per-project patches include:
- `device_samsung_p3s.patch`
- `device_samsung_universal2100-common.patch`
- `device_samsung_slsi_sepolicy.patch`
- `hardware_samsung.patch`
- `kernel_samsung_universal2100.patch`
- `prebuilts_misc.patch`
- `vendor_samsung_universal2100-common.patch`

See `project-patches/project-map.txt`. If `patches/kernel-cfi-initcall.patch` is not already in `kernel_samsung_universal2100.patch`, apply **inside `kernel/samsung/universal2100`**:

```bash
git apply /path/to/lineage24-p3s/patches/kernel-cfi-initcall.patch
```

The CFI patch adds a narrowly scoped `__nocfi` call **only** for exact built-in init text or exact `mod->init` entries of `MODULE_STATE_COMING` modules currently loading. All other CFI checks remain. Original observed failure was strict Clang CFI `BRK`, `__cfi_check_fail`, called by `__cfi_check`, while loading `/lib/modules/s3c2410_wdt.ko`, before Android `init`; rebuild verified but phone boot not verified.

### Build-system + haptic + RAM-cache patches

Copy `build-p3s.sh` to Android root or `git apply patches/build-ram-ccache.patch` against your matching `build-p3s.sh`. **`patches/build-ram-ccache.patch` uses `/mnt/sdb1` timestamps and original repo-relative paths; inspect before applying**; don't apply if `CCACHE_DIR`, `CCACHE_COMPRESS`, `_JAVA_OPTIONS`, or `m -j64` changes conflict. Core added overrides:

```bash
export CCACHE_DIR="${CCACHE_DIR:-/mnt/sdb1/ccache}"
export CCACHE_COMPRESS="${CCACHE_COMPRESS:-1}"
export _JAVA_OPTIONS="${_JAVA_OPTIONS:--Xmx64g}"
```

Apply `patches/p3s-cs40l25a-firmware.patch` at **Android root**, not inside `device/samsung/p3s`; patch contains `device/...` + `vendor/...`. **Skip applying it if `./extract-files.py -m` already regenerated `p3s-vendor.mk` from patched `proprietary-files.txt`.** Stock extraction + `-m` can regenerate matching rules; don't add duplicates. Check `proprietary-files.txt`, `p3s-vendor.mk`, `modules.load`, `device.mk`, `common.mk`, `Android.bp`, `Android.mk` for existing `cs40l20`, `cs40l25a`, `cs40l25a_exc`, `cs40l25a_f0` entries. Don't apply standalone + regenerated versions together.

## Stock p3s / universal2100 vendor extraction

1. Preserve existing work + full stock/current backups + **EFS** safe; don't repack stock FUS; don't touch KNOX/SEANDROID/calibration secrets; don't mix CSC/BL/CP.
2. Obtain **original matching `G998BXXSJHZC2`** FUS archive from official Samsung FUS for SM-G998B. Verify version + checksum + source, not just filename. Keep stock + extracted images + generated vendor + patches + logs + outputs off temporary infrastructure.
3. Bundled `samfirm.py` can retrieve official FUS; verify `samfirm.py check`, `info`, `dl`; supply your matching **`-m MODEL`**, **`-r REGION`**, **`-v G998BXXSJHZC2`**, **`-o OUTDIR`**. Model `SM-G998B`; `G998BXXSJHZC2`; region = actual FUS region containing this firmware; don't invent region + don't claim success until output + checksum verified. Samsung FUS access + correct region/model may require account; official source may no longer serve this version.
4. Unpack stock `super` to matching `vendor`, `product`, `odm`, `system`, `system_ext`, plus boot/vendor_boot/dtbo/vbmeta/recovery + vendor_dlkm/system_dlkm as required. Keep verbatim p3s stock; separate **universal2100-common** vendor/common tree + matching hardware/vendor repos.
5. From `device/samsung/p3s`, extraction typical form:
   ```bash
   ./extract-files.py -m /path/to/stock-p3s-dump
   # or, when separately providing matching common dump:
   ./extract-files.py -m /path/to/stock-p3s-dump /path/to/stock-universal2100-common-dump
   ```
   Confirm exact source arguments with `./extract-files.py -h`; `-m` regenerates makefiles. Generated proprietary vendor + FUS + stock files are **not in GitHub**. Reapply packaging patches without duplicates. Regenerate modules + verified `super` layout; no mixed kernels.
6. p3s `mixer_paths.xml`, `mixer_gains.xml`, `sensors/hals.conf`, `mixer`, p3s firmware + CS35L40 + CS40L25A haptic + camera + S Pen + display + audio + sensor + NFC + radio + Wi-Fi/BT + UWB matching blobs required. CS40L25A four files above must remain unmodified stock p3s FUS. `mixer_paths` + `mixer_gains` are verbatim stock in current source.

## Build

```bash
cd /path/to/android-17-lineage24
source build/envsetup.sh
lunch lineage_p3s-cp2a-userdebug
m -j64 bacon
```

Or copy `build-p3s.sh` to Android root:

```bash
./build-p3s.sh
```

`build-p3s.sh` `cd`s to its own location; invoke from Android root after copying it. It sources envsetup, `lunch lineage_p3s-cp2a-userdebug`, `m -j64 bacon`, appends `livelog`, enables `USE_CCACHE=1`, `CCACHE_EXEC=/usr/bin/ccache`, `CCACHE_COMPRESS=1`, `_JAVA_OPTIONS=-Xmx64g`, `m -j64`, and default `CCACHE_DIR=/mnt/sdb1/ccache`. `CCACHE_DIR`, `CCACHE_COMPRESS`, `_JAVA_OPTIONS` can be overridden. `build-p3s.sh boot` runs `m -j64 bootimage vendorbootimage dtboimage`, not full `m -j64 bacon`. `m -j64 superimage` separately builds `super.img` when needed; recovery `lineage-*.zip` doesn't imply `super.img` was left at top level. Verify `Package Complete`, `Build Succeeded`, `COMPATIBLE`, checksums + actual outputs, not just old artifacts in `out`.

### RAM Ccache + larger heap

RAM tmpfs `CCACHE_DIR` works with Ccache file-storage; `/dev/shm` or `tmpfs`. Disk cache remains persistent; RAM cache is volatile + consumes RAM. Currently added script override doesn't automatically select RAM. Keep disk cache untouched. Seed **separate** RAM cache while no other build is reading/writing it:

```bash
mkdir -p /dev/shm/ccache
# Stop other builds + copying cache while active; don't overwrite authoritative cache.
cp -a /mnt/sdb1/ccache/. /dev/shm/ccache/
CCACHE_DIR=/dev/shm/ccache ccache -M 300G

CCACHE_DIR=/dev/shm/ccache \
CCACHE_COMPRESS=0 \
_JAVA_OPTIONS=-Xmx256g \
./build-p3s.sh
```

Uncompressed cache uses more RAM; `max_size` capacity doesn't mean reserved memory. Java heap maximum doesn't guarantee use. Leave headroom for native compiler/linker + Soong + OS + other jobs; `-j64` needs substantial RAM. `m -j64` retained. No measured speedup claimed. If build-p3s.sh hardcodes `CCACHE_DIR`, `CCACHE_COMPRESS`, `_JAVA_OPTIONS`, apply `patches/build-ram-ccache.patch`; **don't** try `CCACHE_DIR=... ./build-p3s.sh` on unmodified hardcoded `CCACHE_DIR=/mnt/sdb1/ccache`.

## Outputs + checksums + flash safety

Outputs (not in GitHub):
```text
out/target/product/p3s/lineage-24.0-*-UNOFFICIAL-p3s.zip
out/target/product/p3s/lineage_p3s-ota.zip
out/target/product/p3s/boot.img
out/target/product/p3s/vendor_boot.img
out/target/product/p3s/dtbo.img
out/target/product/p3s/recovery.img
out/target/product/p3s/vbmeta.img
out/target/product/p3s/super.img                 # only after m -j64 superimage
out/target/product/p3s/vendor_dlkm...            # matching generated partitions/modules
```
Run `unzip -t`, SHA-256, recovery/OTA + VINTF checks; copy source patches + generated `build-manifest.xml`, `p3s-changes.patch`, sanitized logs + checksums + off-server outputs; **never push proprietary blobs, generated vendor, FUS, ROM images, `out`, `livelog`, secrets**. See `artifacts-SHA256SUMS` for last verified checkpoint; don't reuse stale checksums for newly built outputs. Re-run `sha256sum`.

**Flashing requires separate explicit intent + backups.** Unlocked + matching SM-G998B `p3s` + matching `G998BXXSJHZC2` + correct recovery/Download mode + **full stock + current custom ROM backup + matching full stock restore + EFS safe + CSC + verified backups + no secrets in repo**. Preserve calibration + KNOX/SEANDROID + user data; test on spare first if possible; know known-good restore. Flash complete matching set, no mixed kernels/modules/vendor/firmware:
`boot`, `vendor_boot`, `dtbo`, `recovery`, `vbmeta`, `vendor`, `product`, `system`, `system_ext`, `odm`, `odm_dlkm`, `vendor_dlkm`, `system_dlkm`, `super` as required; `vendor` + `product` + `odm` + `system` + `system_ext` + `super` as packaging uses. `vbmeta` verification-disabled + testkey matching project `--flags 3`, correct partition sizes + slots + `BOARD_SUPER_PARTITION_SIZE`, `BOARD_SUPER_PARTITION_GROUPS`, `BOARD_SUPER_<group>_PARTITION_LIST`, `BOARD_SUPER_<group>_PARTITION_SIZE`, `BOARD_AVB_*`, `BOARD_BOOTIMAGE_PARTITION_SIZE`, `BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE`, `BOARD_DTBOIMG_PARTITION_SIZE`, `BOARD_RECOVERYIMAGE_PARTITION_SIZE`, verified super + partition layout; don't shrink super wrongly; verify slots + checksums + readback. No blind Odin `boot.img` only, no Floppy `Image`, no incomplete vendor_boot/vendor_dlkm pair. Lineage recovery zip vs OTA + matching vbmeta/dtbo/vendor_dlkm require matching paths. Do not flash on main without restore.

## Currently **not** fixed / verified

- **Sound:** keypad/dialer tones only through earpiece; no other sound; verify earpiece/speaker/headset + DTMF/keypad + ringtone + media + camera shutter; stock mixer + `cs35l40` + audio HAL matching not enough. No output-routing patch applied based on symptoms alone.
- **Vibration:** verified stock CS40L25A haptic firmware **packaging added**, not haptic runtime; check `dmesg` `cs40l2x`, `/sys`, `dumpsys vibrator`, `android.hardware.vibrator-service.samsung`, `sec_vibrator`, `cs40l2x_vib`, `libhapticgenerator`, actual vibration + intensity; no invented firmware.
- **Screenlocks:** PINs don't work; “Screen lock has already been changed”; verify correct PIN + current lock type + whether error is wrong PIN vs change-PIN flow vs `LockSettingsService` vs Keyguard vs CE/FBE; no reset `LockSettings`, no `locksettings clear`, no data wipe, no PIN changes without backup + explicit user decision; check SELinux denials + matching `rom.patch`, not kernel CFI. PIN-to-CE + screen-lock tests require phone. “Screen lock has already been changed” may mean confirming current lock rather than proof PIN is wrong; don't assert.
- **Camera + files:** camera not verified; screenshots can’t save; downloads don’t work; verify camera provider + permissions + output directory + `MediaStore` + `Downloads` + `Pictures` + `Documents` + screenshots + `Screenshots`, SELinux denials, FBE/CE + storage, app error + logs; don't conflate screen-lock + file-save + camera. No policy loosening.
- **Runtime:** original `s3c2410_wdt` CFI build patch not phone tested; first verify kernel + `vendor_dlkm` + `vendor_boot` + `vendor` + `super` + `dtbo` + `vbmeta` + matching firmware + recovery; then `dmesg`, `pstore`, `recovery.log`, sanitized `logcat`, `adb shell getprop`, `id`, `dumpsys`, `ls`, `stat`, `mount`, SELinux `getenforce`, `setenforce` only if user chooses + restorable test, correct locked/CE state. **Don't claim “Sound, Vibration, Screenlocks fixed.”**

## ADB diagnostic commands (non-destructive)

```bash
ADB=/mnt/sdb1/l24/prebuilts/runtime/adb   # or `adb`
"$ADB" devices -l
adb shell getprop ro.product.device
adb shell getprop ro.product.model
adb shell getprop ro.bootloader
adb shell getprop ro.build.fingerprint
adb shell getprop ro.build.version.release
adb shell id
adb shell getenforce
adb shell dmesg
adb logcat -d -b all > p3s-logcat.txt
adb shell dumpsys audio > p3s-dumpsys-audio.txt
adb shell dumpsys vibrator > p3s-dumpsys-vibrator.txt
adb shell dumpsys media.camera > p3s-dumpsys-camera.txt
adb shell dumpsys keyguard > p3s-dumpsys-keyguard.txt
adb shell cmd lock_settings list > p3s-lock-settings-list.txt   # if supported + permitted; inspect syntax first
adb shell ls -la /sdcard/Pictures/Screenshots /sdcard/Screenshots /sdcard/Download /sdcard/Downloads /sdcard/DCIM/Camera
```

Filter logs for `s3c2410`, `CFI`, `SELinux`, `avc`, `audio`, `AudioFlinger`, `AudioPolicy`, `audio.primary`, `CS40L`, `cs40l2x`, `Vibrator`, `Haptic`, `Camera`, `MediaStore`, `Keyguard`, `LockSettings`, `FBE`, `CE`, `screenshot`, `Download`. Retrieve `pstore` + `recovery.log` if recovery accessible. Keep logs sanitized before sharing; remove keys/tokens/PINs/personal data. No screen-lock changes + no wiping + no secret publishing.
