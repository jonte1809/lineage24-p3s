# p3s LineageOS 24 / Android 17 (`cp2a`) — Galaxy S21 Ultra Exynos

> **Build-tested checkpoint, not phone-tested.** Full patched-CFI `m -j64 bacon`, VINTF `COMPATIBLE`, and packaging are verified. Sound, vibration, screen lock, camera, screenshots/downloads, SELinux enforcing, encryption, recovery, OTA, restore, and matching-flash runtime are **not verified**. No Floppy rebase, no Floppy 5.10, no incomplete flashing, no mixed firmware, no on-device claims.

**Repository:** <https://github.com/jonte1809/lineage24-p3s>
**Checkpoint:** `050ad2e`, pushed; worktree clean at launch. This README-only change verifies no new build outputs.

## Project facts

| Item | Value |
| --- | --- |
| Device | Samsung Galaxy S21 Ultra Exynos, **SM-G998B**, codename **`p3s`**; not `o1s`, `t2s`, `r9s`, Snapdragon `p3q`, `p3sx`, or another Samsung variant |
| Target | `lineage_p3s-cp2a-userdebug`; `TARGET_PRODUCT=lineage_p3s`; `lunch lineage_p3s-cp2a-userdebug` |
| Platform | **LineageOS 24.0**, **Android 17**, `cp2a`; matching LineageOS24 repo checkout; `lineage-24.0`; `android-17.0.0_r1` |
| Kernel | **Linux 5.4**, matching **universal2100** `kernel/samsung/universal2100`, Samsung SLSI, matching hardware + vendor trees |
| Stock | Official Samsung FUS **`G998BXXSJHZC2`** for matching **SM-G998B / `p3s`**; verified original matching firmware; no re-packed stock, no mixed BL/CP/CSC/vendor/modem/firmware, no invented files |
| Kernel policy | Matching universal2100 Linux 5.4. **Not Floppy rebased**; **not Floppy 5.10**. Requested rebase to `FlopKernel-Series/flop_exynos2100_kernel` is separate analysis **pending/failed**, not applied, not verified, not claimed. Don't rebase to FloppyKernel 5.10. |
| Product identity | `PRODUCT_MANUFACTURER=samsung`; `DeviceProduct=p3sxxx`; `SystemName=p3sxxx`; `ro.build.PDA=G998BXXSJHZC2`; `ro.build.fingerprint=samsung/p3sxxx/essi:15/AP3A.240905.015.A2/G998BXXSJHZC2:user/release-keys`; `BuildFingerprint` same; `BuildDesc="p3sxxx-user 15 AP3A.240905.015.A2 G998BXXSJHZC2 release-keys"`; `SM-G998B`; stock PDA `G998BXXSJHZC2`. |
| Base source | exy2100 LineageOS 23.2 `device/samsung/universal2100-common`, `kernel/samsung/universal2100`, `vendor/samsung/universal2100-common`, `hardware/samsung`; matching LineageOS24 Samsung SLSI + hardware + vendor + `hardware/samsung/nfc`; forward-ported `device/samsung/p3s`. See `roomservice.xml`, `p3s-manifest.xml`. |

## Verified at checkpoint — build-tested, not phone tested

### Build + packaging + VINTF

- [x] Full **patched-CFI** `m -j64 bacon` succeeded for patched Linux 5.4 `p3s`.
- [x] `check_target_files_vintf.py`: **`COMPATIBLE`**; checkpoint output `COMPATIBLE`.
- [x] **`Package Complete`**; **`Build Succeeded`**; Lineage recovery zip; `boot`, `vendor_boot`, `dtbo`, `recovery`, `vbmeta`; `lineage-24.0-20261208-UNOFFICIAL-p3s.zip`; `lineage_p3s-ota.zip`; testkey-signed OTA packaging in checkpoint log. Build outputs are not in GitHub.
- [x] `checkpolicy` passed; `file_contexts`, `genfs_contexts`, property/domain collision fixes. Removed duplicates `/dev/goodix_fp`, `samsung.hardware.media.c2-service`, `gpu_freq_table`, `npu_exynos/version`; fixed `sysfs_block`, `sysfs_npu_version`, `hal_vendor_epic_service`, etc.
- [x] **`272 / 272` `modules.load` verified staged** (checkpoint record; not re-run for this README-only change). No duplicate kernel modules or vendor libs; check `modules.load`, `modules.dep`, `vendor_dlkm`, `system_dlkm`, `vendor_ramdisk`, `recovery`, `vendor`, `super`, `vbmeta`, `dtbo`, `boot`, `vendor_boot`.
- [x] `build-manifest.xml` required checked-out `hardware/samsung/nfc`; synced; `repo manifest -o - -r` verified. Saved `p3s-manifest.xml` remains checkpoint inventory, not proof proprietary blobs are included.
- [x] `artifacts-SHA256SUMS` records last verified checkpoint checksums; outputs aren't included. Verify **new** outputs; don't reuse stale checksums; don't call newly built outputs checkpoint outputs.
- [x] Stock **`G998BXXSJHZC2` p3s vendor blobs extracted**; matching p3s + universal2100-common vendor restored + used; p3s vendor makefiles regenerated; matching proprietary vendor blobs remain **not in repo**.

### Matching stock + verbatim + firmware

- [x] Stock verbatim **`mixer_paths`**, **`mixer_gains`**, **`sensors/hals.conf`**, **`mixer`**; matching p3s + common vendor; matching `mixer_paths.xml`, `mixer_gains.xml`, `sensors/hals.conf`. `mixer_paths` includes **`mixer_gains`**: `<include name="/vendor/etc/mixer_gains.xml" />`. `mixer_paths.xml` -> `/vendor/etc/mixer_paths.xml`; `mixer_gains.xml` -> `/vendor/etc/mixer_gains.xml`.
- [x] Matching **CS35L40 + matching audio firmware** + matching `mixer` + `mixer_paths` + `mixer_gains` + matching audio HAL/firmware components staged in checkpoint; **not proof of audible output**. Checkpoint `mixer_paths`, `mixer_gains`, `sensors` files aren't invented.
- [x] **CS40L25A matching stock packaging**, matching FUS `G998BXXSJHZC2`, unmodified stock p3s `cs40l20.bin`, `cs40l25a.wmfw`, `cs40l25a_exc.bin`, `cs40l25a_f0.bin`. Checkpoint verified **source + build copy + sha256 source==dest + no duplicates**. Build-tested packaging only; **not runtime**.
- [x] Firmware additions preserved: `p3_*`, `w9020_p3_c0`, `w9020_p3_c1`, `w9020_p3_c2`, `w9020_p3_c3`, `w9020_p3_c0..c3`, `p3_vl53l5`, `p3_00_generic_xtalk_shape`, `p3_00_generic_xtalk_shape.bin`, `y792_p3`, `y792_p3.bin`; `y792_o1→y792_p3`; `libtriplecam→libmulticam`; `libmulticam_image_optical_zoom`; `libmulticam_video_optical_zoom`. Recovery/vendor_boot firmware includes matching touchscreen (`y792`), S Pen digitizer (`w9020`), laser AF (`vl53l5`); verify names against matching stock.
- [x] **DTBO `p3s.cfg` corrected:** custom revision fields match stock **8-entry** table; **`custom0` / `custom1`**; matching `p3s_eur_openx_w01_r*`; `mcd-panel-s6e3had`, `mcd-panel-s6e3hab`. **Corrected DTBO + boot + vendor_boot targets.** `m -j64 bootimage vendorbootimage dtboimage`. `boot.img`, `vendor_boot.img`, `dtbo.img`.

### Repairs preserved from checkpoint

- **Android 17 Soong:** `c2`, `samsung.hardware.media.c2@1.2-service` -> `samsung.hardware.media.c2-service`, namespaces, `hardware/google/pixel`, `hardware/google/pixel/usb`, `hardware/google/pixel/pixelstats`, `hardware/google/pixel/power-libperfmgr`, `hardware/google/pixel/thermal`, `hardware/samsung`, `hardware/samsung_slsi-linaro`, Epic kang + `hardware/samsung_slsi-linaro/exynos/epic`, `sysinput`, `protobuf_vendorcompat`, `libprotobuf-cpp-full-21.12-vendorcompat`, `libprotobuf-cpp-lite-21.12-vendorcompat`, **ConsumerIR disable**, **Lineage `WirelessFastCharge` disable**, `vendor.lineage.health-service.samsung`, `vendor.lineage.health-V3-ndk`, `vendor.lineage.health` `WirelessFastCharge` AIDL V3, `frozen:true`, `disable_configstore`, etc.
- **SELinux collisions:** `samsung_slsi`, `universal2100`, `sysfs`, `epic`, `genfs`, `vertex10`, property contexts, `file_contexts`, `genfs_contexts`, `sysfs_block`, `sysfs_npu_version`, `hal_vendor_epic_service`, `epic_service` -> `hal_vendor_epic_service`, `hal_vendor_epic_service` service_manager `add`, `hal_vendor_epic_service_default_exec`, `hal_lineage_health_default_exec`, `mediacodec_exec`, `npu_device`, `fp_sensor_device`. No blind policy loosening.
- **Kernel newer-Clang + source repairs:** Linux 5.4; `-Wno-uninitialized-const-pointer`; real uninitialized fixes; `OFFSETOF` -> `offsetof`; `(void)` prototypes; Samsung, Wacom, Broadcom driver forward-port fixes; `exynos-devfreq`; `is-notifier`; `vl53l5`; `exynos-cpupm`; `dhd_linux`; `dhd_linux_platdev`; `dhd_pno`; `wl_cfg_btcoex`; `wl_cfgscan`; `wacom_i2c_sec`. No Floppy.
- **Duplicates removed:** `libivp.elf`, `liblog.elf`, `libnn.elf`, `libivp`, `liblog`, `libnn`, `librecordalive`, `librecordalive` common empty stub, etc. **`librecordalive` resolved correctly:** keep real p3s `vendor/lib/librecordalive.so`; remove empty `cc_library_shared`; exactly one real p3s `librecordalive`. **`audio.primary.exynos2100.so` `PreProcess*` issue fixed correctly**; stock `PreProcess*` symbols verified.
- **Display / framework:** Ultra `config.xml` auto-brightness arrays corrected; `config_autoBrightnessLevels` + `999999`; `config_autoBrightnessDisplayValuesNits` matching length; `displayconfig` uses **`default.xml`**, not real panel id / `display_id_4633128672291735937.xml`; stock p3s ships no displayconfig; `displayconfig` source `device/samsung/p3s/configs/display/displayconfig.xml`; `mixer`, `modules`, p3s vs `o1s` confusion reduced. Brightness/panel tuning pending.

## Checkpoint patches + reproducibility additions

Checkpoint `050ad2e`; full instructions: [`docs/REPRODUCE.md`](docs/REPRODUCE.md).

### `patches/kernel-cfi-initcall.patch` — narrow CFI initcall `__nocfi`

- **Apply inside `kernel/samsung/universal2100`.** Apply only if not already in `kernel_samsung_universal2100.patch` / matching base; don't reapply; preserve uncommitted work first. No Floppy application claimed.
- `do_one_initcall` + `do_one_initcall_sec_debug` call **`call_initcall_target`** instead of raw `fn()`. `call_init_entry_nocfi` is **`noinline` `__nocfi`**. Route only narrow cases; **all other CFI checks remain**. No global CFI disable; no arbitrary initcall `__nocfi`.
- **Built-in condition:** `CONFIG_CFI_CLANG`; `addr`; **`__inittext_begin <= addr < __inittext_end`** (implemented as `addr >= __inittext_begin && addr < __inittext_end`); exact built-in init-text entry. Source comment says this tree marks `__init` functions `__nocfi`; raw init-text entry addresses can lack canonical CFI jump-table entries.
- **Module condition:** `CONFIG_CFI_CLANG` + `CONFIG_MODULES`; `initcall_is_loading_module_entry(fn)`. `__module_address(addr)` requires `module_mutex` or disabled preemption; **`preempt_disable()`**; **`preempt_enable()`**; `mod`; **`mod->state == MODULE_STATE_COMING`**; **`mod->init == fn`**; **`within_module_init(addr, mod)`**; **`addr < (unsigned long)mod->init_layout.base + mod->init_layout.text_size`**. Only exact `mod->init` entries of `MODULE_STATE_COMING` modules currently loading; no arbitrary `.ko`; loader owns this `COMING` module until init returns.
- **Original observed failure:** strict Clang CFI `BRK`, **`__cfi_check_fail`**, called by **`__cfi_check`**, while loading **`s3c2410_wdt`** / `/lib/modules/s3c2410_wdt.ko`, before Android **`init`**. Checkpoint `s3c2410_wdt` + `__cfi_check` + `__cfi_check_fail` + `do_one_initcall`; checkpoint notes also `do_init_module`, `load_module`. Build-tested; **not phone tested**. Matching vendor_ramdisk/recovery/vendor_dlkm + `vendor_boot`, `vendor_dlkm`, `super`, `dtbo`, `vbmeta`, `boot`, `recovery`, `vendor`, `product`, `system`, `system_ext`, `odm`, matching firmware + recovery required for phone diagnosis; don't claim.

### `patches/p3s-cs40l25a-firmware.patch` — verified stock CS40L25A packaging

- **Apply at Android root**, not inside `device/samsung/p3s`. Patch contains `device/...` + `vendor/...`. **Skip if already applied.** **Skip standalone if `./extract-files.py -m` already regenerated `p3s-vendor.mk` from patched `proprietary-files.txt`.** Reapply packaging patches **without duplicates**; **don't duplicate generated `p3s-vendor.mk`.** Don't apply standalone + regenerated versions together.
- Required unmodified matching stock p3s FUS `G998BXXSJHZC2` source `vendor/firmware/...`; no invented; no re-packed stock; no mixed. Required outputs: `vendor/firmware/cs40l20.bin`, `vendor/firmware/cs40l25a.wmfw`, `vendor/firmware/cs40l25a_exc.bin`, `vendor/firmware/cs40l25a_f0.bin`.
- Patch adds `cs40l20.bin`, `cs40l25a.wmfw`, `cs40l25a_exc.bin`, `cs40l25a_f0.bin` to **`device/samsung/p3s/proprietary-files.txt`**. Patch adds matching **`vendor/samsung/p3s/p3s-vendor.mk`** copy rules from `vendor/samsung/p3s/proprietary/vendor/firmware/<file>` to `$(TARGET_COPY_OUT_VENDOR)/firmware/<file>`.
- Check **`proprietary-files.txt`, `p3s-vendor.mk`, `modules.load`, `device.mk`, `common.mk`, `Android.bp`, `Android.mk`, `modules.dep`** for `cs40l20`, `cs40l25a`, `cs40l25a_exc`, `cs40l25a_f0`, `cs40l20.bin`, `cs40l25a.wmfw`, `cs40l25a_exc.bin`, `cs40l25a_f0.bin`. Check generated `p3s-vendor.mk`, duplicate copy rules, `PRODUCT_PACKAGES`, kernel `modules.load`.
- Build-tested **packaging only**; **not runtime**. Relevant components already listed: kernel **`cs40l2x_vib`**, **`sec_vibrator`**, **`android.hardware.vibrator-service.samsung`**, **`libhapticgenerator`**; no other invented components. Vibration runtime pending. Separate CS35L40 audio firmware isn't CS40L25A haptic firmware.

### `patches/build-ram-ccache.patch` + `build-p3s.sh` — `m -j64`, `CCACHE`, `livelog`

- Optional checkpoint patch; current `build-p3s.sh` already has result. It changes hardcoded `CCACHE_DIR=/mnt/sdb1/ccache` -> `CCACHE_DIR="${CCACHE_DIR:-/mnt/sdb1/ccache}"`, `CCACHE_COMPRESS=1` -> `CCACHE_COMPRESS="${CCACHE_COMPRESS:-1}"`, `_JAVA_OPTIONS="-Xmx64g"` -> `_JAVA_OPTIONS="${_JAVA_OPTIONS:--Xmx64g}"`. **`m -j64` retained.**
- **Apply only to matching unpatched `build-p3s.sh`, inspect first;** typically Android root after copying `build-p3s.sh`. Don't apply if `CCACHE_DIR`, `CCACHE_COMPRESS`, `_JAVA_OPTIONS`, `m -j64`, or other `m -j64` changes conflict; don't apply if already present. Patch notes `/mnt/sdb1` timestamps + original repo-relative paths. Syntax check: `bash -n build-p3s.sh`.
- `build-p3s.sh` `cd`s to script directory; copy to Android root; invoke from Android root. `source build/envsetup.sh`. `lunch`. `lunch lineage_p3s-cp2a-userdebug`.
- **Commands:** `m -j64`; `m -j64 bacon`; `m -j64 bootimage vendorbootimage dtboimage`; `m -j64 superimage`; `m -j64`. `m -j64 superimage` separately builds `super.img` when needed; recovery `lineage-*.zip` doesn't imply `super.img`.
- **Script subcommands:** `./build-p3s.sh` -> `m -j64 bacon`; `./build-p3s.sh boot` -> `m -j64 bootimage vendorbootimage dtboimage`; `./build-p3s.sh sync`; `./build-p3s.sh env`. `m -j64 superimage` is run separately after `lunch`, not via `./build-p3s.sh superimage`.
- **`CCACHE`:** `USE_CCACHE=1`; `CCACHE_EXEC=/usr/bin/ccache`; `CCACHE_DIR`; `CCACHE_COMPRESS`; `_JAVA_OPTIONS`; `LC_ALL=C`; 64 hardware threads; output appends to **`livelog`**.

### RAM `CCACHE_DIR` + `CCACHE_COMPRESS` + `_JAVA_OPTIONS` + `ccache -M`

**RAM cache** uses RAM tmpfs `CCACHE_DIR`; `/dev/shm` or `tmpfs`; example `/dev/shm/ccache`. **Optional.** Stop other builds + copying cache while active; seed separate RAM cache; don't overwrite authoritative disk cache. RAM volatile + consumes RAM.

**Disk cache fallback:** keep persistent disk `CCACHE_DIR`, don't require tmpfs; current default `/mnt/sdb1/ccache`, `CCACHE_COMPRESS=1`, `_JAVA_OPTIONS=-Xmx64g`; leave `CCACHE_DIR`, `CCACHE_COMPRESS`, `_JAVA_OPTIONS` unset for script defaults; keep disk cache untouched. On unmodified hardcoded `CCACHE_DIR=/mnt/sdb1/ccache`, `CCACHE_COMPRESS`, `_JAVA_OPTIONS`, don't try `CCACHE_DIR=... ./build-p3s.sh`; apply inspected patch or invoke matching build env.

```bash
mkdir -p /dev/shm/ccache
cp -a /mnt/sdb1/ccache/. /dev/shm/ccache/   # separate RAM cache; don't overwrite disk cache
CCACHE_DIR=/dev/shm/ccache ccache -M 300G

CCACHE_DIR=/dev/shm/ccache \
CCACHE_COMPRESS=0 \
_JAVA_OPTIONS=-Xmx256g \
./build-p3s.sh
```

`CCACHE_COMPRESS=0`; `_JAVA_OPTIONS=-Xmx256g`; `CCACHE_DIR=/dev/shm/ccache ccache -M 300G`; `ccache -M`. Uncompressed cache uses more RAM; `max_size` capacity isn't reserved memory; Java heap maximum doesn't guarantee use; leave headroom for native compiler/linker + Soong + OS + other jobs; `-j64` needs substantial RAM. **No measured speedup claimed.**

## Unverified symptoms + pending tests — no fixes claimed

### Sound — keypad/dialer-only earpiece + no other sound

- **Reported:** keypad/dialer tones only through earpiece; no other sound. Keypad + DTMF + dialer only earpiece; earpiece/speaker/headset; matching output. **No sound patch**; no output-routing change; no claim Sound fixed.
- Verbatim `mixer`, `mixer_paths`, `mixer_gains`, `sensors/hals.conf`, p3s + common vendor, matching audio firmware + CS35L40 + matching output **isn't active-output proof**. Check `AudioFlinger`, `AudioPolicy`, `audio.primary`, `audio.primary.exynos2100`, matching audio HAL, routing, **SELinux** `avc`, matching vendor + product + super + matching `G998BXXSJHZC2` + matching hardware diagnostics.
- [ ] earpiece / speaker / headset; matching output; keypad + dialer + **DTMF** + keypad tones + **ringtone** + **media** + **camera shutter**; app error.
- [ ] `dmesg`, sanitized `logcat`, `dumpsys audio`, `adb shell getprop`, `id`, `mount`, `getenforce`, filter `audio`, `AudioFlinger`, `AudioPolicy`, `audio.primary`, `CS35L40`, `SELinux`, `avc`, `screenshot`, `Camera`. `setenforce` only if user chooses + restorable test.

### Vibration — CS40L25A packaging only

- **Unverified:** actual haptic runtime pending; no claim vibration fixed. No actual vibration, intensity, duration, matching effect, or runtime SELinux test in build checkpoint.
- [ ] `dmesg` `cs40l2x`, `CS40L`, `CS40L25A`, `cs40l25a`; `/sys`; `dumpsys vibrator`; `android.hardware.vibrator-service.samsung`; `sec_vibrator`; `cs40l2x_vib`; `libhapticgenerator`; `Vibrator`; `Haptic`; actual vibration + intensity; matching output.
- [ ] `cs40l20.bin`, `cs40l25a.wmfw`, `cs40l25a_exc.bin`, `cs40l25a_f0.bin`; sha256 source==dest; no duplicate `cs40l20`, `cs40l25a`, `cs40l25a_exc`, `cs40l25a_f0`; matching kernel + vendor + firmware + SELinux + hardware; matching `G998BXXSJHZC2`.

### Screen locks — PINs + “Screen lock has already been changed”

- **Reported:** PINs don't work; **“Screen lock has already been changed”**. No reset, no wipe, no `locksettings clear`, no `LockSettings` reset, no data wipe, no PIN/password changes, no password changes without backup + explicit user decision; **no reset/wipe/clear PIN**; **no screenlock patch verified**; no claim Screenlocks / Screen locks fixed.
- “Screen lock has already been changed” may mean confirming current lock rather than proof PIN is wrong; **don't assert**. Check correct **PIN** + current lock + current lock type + incorrect PIN vs change PIN; `LockSettings`, `LockSettingsService`, **Keyguard**, CE/FBE, **FBE/CE**, **SELinux**, matching `rom.patch` diagnostics. Original checkpoint points to SELinux + matching `rom.patch`, not kernel CFI.
- [ ] correct PIN + current lock + current lock type; incorrect PIN vs change-PIN flow; confirming current lock vs entering new lock; `LockSettingsService` vs Keyguard; sanitized logs; `dumpsys keyguard`; `adb shell cmd lock_settings list` if supported + permitted + syntax checked; `getenforce`; `avc`; `FBE`, `CE`.
- [ ] PIN-to-CE + screen-lock tests require phone + matching backups + matching encrypted state + correct locked/CE state + matching CE/FBE + matching `LockSettings` + matching `Keyguard` + matching `super`, `vendor`, `system`, `system_ext`, `product`, `odm`, `vendor_dlkm`, `system_dlkm`, matching vbmeta/dtbo/vendor_boot/boot + matching recovery + matching `G998BXXSJHZC2`; no wipe; no reset; no PIN clear.

### Camera + screenshots + downloads + `MediaStore` + CE/FBE + SELinux + storage

- **Camera not verified + can't capture.** No camera patch; no claim Camera fixed; matching p3s + common proprietary camera + sensor + actuator + flash + S Pen + display + audio + NFC + radio + WiFi/BT + UWB + matching `fimc-is`, `is-cis-*`, `is-actuator-*`, `is-flash-*`, `is-laser-af-vl53l5`, `vl53l5`, `w9020`, `p3_vl53l5`, `p3_00_generic_xtalk_shape`, matching camera firmware required. `samsungCameraVars` `extra_ids` `50,52` doesn't prove camera.
- **Screenshots can't save; downloads can't work.** No conflation of screen lock + file save + camera + download + screenshot. Verify **`MediaStore`**; **`Pictures`**; **`Screenshots`**; `Pictures/Screenshots`; **`Download`**; **`Downloads`**; `Download/Downloads`; **`DCIM`**; `DCIM/Camera`; `Documents`; screenshots; app error; permissions; matching output.
- Check `MediaStore`, `MediaStore.Images`, `MediaStore.Video`, `MediaStore.Files`, `Screenshot`, `Screenshots`, `Download`, `Downloads`, `Pictures`, `DCIM`, `Documents`, `DownloadManager`, `ContentProvider`, `FileProvider`, `/sdcard`, `/storage/emulated`, `/data/media`, `/mnt/user`, CE + FBE + SELinux + storage + matching output + app error + logs. No blind policy.
  ```bash
  adb shell ls -la /sdcard/Pictures/Screenshots /sdcard/Screenshots /sdcard/Download /sdcard/Downloads /sdcard/DCIM/Camera
  ```
- Log filters: `MediaStore`, `Download`, `Downloads`, `Pictures`, `DCIM`, `Screenshot`, `Screenshots`, `Camera`, `avc`, `FBE`, `CE`, `SELinux`, `storage`.

### Runtime checklist + diagnostics

- [ ] Original `s3c2410_wdt` CFI **build patch**, not phone tested. Verify kernel + matching `vendor_dlkm` + `vendor_boot` + `vendor_ramdisk` + `vendor` + `product` + `system` + `system_ext` + `odm` + `super` + `dtbo` + `vbmeta` + `boot` + `recovery` + matching `super` + matching firmware + matching `G998BXXSJHZC2` + matching vendor/modem + matching hardware + matching full-partition test.
- [ ] `dmesg`, `pstore`, `recovery.log`, sanitized `logcat`, `adb shell getprop`, `adb shell id`, `adb shell dumpsys`, `adb shell ls`, `adb shell stat`, `adb shell mount`, SELinux `getenforce`; `setenforce` only if user chooses + restorable test; correct locked/CE state; retrieve `pstore` + `recovery.log` if recovery accessible; sanitize + remove keys/tokens/PINs/personal data.
- Filter logs for `s3c2410`, `s3c2410_wdt`, `CFI`, `__cfi_check`, `__cfi_check_fail`, `do_one_initcall`, `do_init_module`, `load_module`, `SELinux`, `avc`, `audio`, `AudioFlinger`, `AudioPolicy`, `audio.primary`, `CS40L`, `CS40L25A`, `cs40l2x`, `Vibrator`, `Haptic`, `Camera`, `MediaStore`, `Keyguard`, `LockSettings`, `FBE`, `CE`, `screenshot`, `Download`.
- [ ] **Runtime SELinux enforcing** + policy complete; boot; display + panel + brightness + status-bar; touch; **S Pen**; sensors; **FOD**; fingerprint; **RIL**; WiFi/BT; Wi-Fi; Bluetooth; **UWB**; charging; **S Pen charging**; Samsung charging; battery; encryption + CE/FBE; recovery; OTA; **restore**; matching full stock restore; current custom restore; **EFS safe**; CSC; KNOX/SEANDROID; calibration; suspend; Samsung specifics; sound; vibration; camera; screenshots; downloads; screen lock.
- [ ] **Not verified / pending:** display brightness/panel; matching `display_id`; matching `s6e3had`; matching output; matching panel peak nits + `displayconfig` curves; matching `LockSettings` + `Keyguard` + CE/FBE + SELinux; matching `MediaStore` + `Pictures` + `Screenshots` + `Download` + `Downloads` + `DCIM` + `Documents`; matching hardware + vendor + FUS + generated vendor + outputs.
- **No claims:** don't claim “Sound, Vibration, Screenlocks fixed.” Don't claim Floppy rebase; Floppy 5.10; `FlopKernel-Series/flop_exynos2100_kernel`; Floppy image; Floppy `Image`; latest result; phone tested; runtime; SELinux fixed; CE/FBE fixed; reset; wipe; PIN clear; release ready.
- **Latest checkpoint run:** `m -j64 bacon` with **CFI + verified CS40L25A packaging + ABOX firmware + rear4/OIS chown + RAM cache** completed: **COMPATIBLE**, **Package Complete**, **Build Succeeded**, 18m52s incremental. ROM SHA-256 `1bfe57692f085b7cd2d31924cc779a767c3d8d1ec4572990010203af32b59edf`; see `docs/BUILD-CHECKPOINT-2026-12-08.md` and `artifacts-SHA256SUMS`. **Packaging verified, phone runtime not verified.** Don't claim sound, vibration, camera, screen lock or boot fixed on a device.

### ADB diagnostics (non-destructive; sanitize)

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

No screen-lock changes; no wiping; no secret publishing; no password changes; no blind policy; logs sanitized.

## Known limitations — existing checkpoint; **not necessarily currently rechecked**

- `vendor.lineage.health-service.samsung` **disabled** because Android 17 `vendor.lineage.health` no longer has `WirelessFastCharge` AIDL V3; only default Lineage health; **no Samsung charging/fast-charge/wireless-fast-charge**; **`WirelessFastCharge` unavailable**. `vendor.lineage.health` AIDL `frozen:true`; disabled Samsung health `Android.bp` saved as `.disabled`, not active; `extra-files/disabled/hardware-samsung-lineage-health-Android.bp.disabled`.
- **ConsumerIR disabled.** `hardware/samsung/hidl/consumerir/Android.bp` disabled/saved `.disabled`; `extra-files/disabled/hardware-samsung-consumerir-Android.bp.disabled`; `android.hardware.ir@1.0-service.samsung`.
- **Protobuf disabled.** `prebuilts/misc/protobuf_vendorcompat/Android.bp` disabled/saved `.disabled`; `extra-files/disabled/protobuf-vendorcompat-Android.bp.disabled`; `protobuf_vendorcompat`; `libprotobuf-cpp-full-21.12-vendorcompat`; `libprotobuf-cpp-lite-21.12-vendorcompat`. Don't reapply if base has it.
- **Proprietary vendor separate.** No full Android tree; `vendor/samsung/p3s` generated + cleaned + regenerated but **not included**; `vendor/samsung/universal2100-common` restored + used but **not included**; matching generated `vendor/samsung/p3s`, matching common vendor + matching hardware + matching FUS + matching stock + generated vendor + outputs + caches + secrets not in GitHub. Re-extract p3s vendor from matching `G998BXXSJHZC2`; matching universal2100-common + matching hardware + matching vendor required separately.
- **Display brightness/panel pending.** Brightness/panel-specific tuning incomplete; `displayconfig` `default.xml`; real panel `display_id` not known; stock p3s ships no displayconfig; matching panel + real panel + peak nits + `displayconfig` curves; auto-brightness arrays corrected but output not verified; **status-bar height TODO**; matching `s6e3had`; `mcd-panel-s6e3had`; `mcd-panel-s6e3hab`.
- **SELinux not confirmed enforcing; policy incomplete.** No blind policy; matching diagnostics + matching full-partition test.
- **UWB etc pending.** UWB; S Pen; S Pen charging; FOD; RIL; WiFi/BT; sensors; charging; Samsung charging; encryption; recovery; OTA; restore; battery; suspend; matching display/touch; matching NFC; matching `nfc_sec`; matching `w9020`; matching `uwb`; matching vibration; matching audio; matching camera; matching output.
- **Epic kang.** `hardware/samsung_slsi-linaro/exynos`; matching `hardware/samsung_slsi-linaro/exynos/epic`; `extra-files/epic/`; kang'd untracked Epic tree saved in repo; matching hardware + vendor required; no claim stock provenance; generated vendor not included.
- **Stock verbatim doesn't prove runtime.** `mixer`, `mixer_paths`, `mixer_gains`, `sensors/hals.conf`, p3s + common vendor verbatim checkpoint facts don't prove output, SELinux, hardware, CE/FBE, matching vendor, or matching output. Don't invent changes.
- `hardware/samsung/aidl/lineage_health/Android.bp` disabled/saved `.disabled`. `hardware/samsung/hidl/consumerir/Android.bp` disabled/saved `.disabled`. `hardware/samsung` `WirelessFastCharge` disabled.
- `hardware/lineage/interfaces/health/aidl` reverted `frozen:true` earlier but no current diff; **don't lose on reapply if needed.**
- **Stock + matching + backups + no mixed.** Matching `G998BXXSJHZC2`, SM-G998B, p3s, matching `mixer`, `mixer_paths`, `mixer_gains`, sensors, audio, camera, S Pen, display, NFC, radio, WiFi/BT, UWB, vendor, modem, firmware, BL, CP, CSC, `vendor_dlkm`/`system_dlkm`, `super`, matching hardware + vendor + common; full stock backup + current custom ROM backup + matching full stock restore + EFS safe + known-good restore; no mixed kernels/modules/vendor/firmware; no mixed BL/CP; no re-packed stock; no invented checks; no secrets.

## Repository structure

| Path | Contents |
| --- | --- |
| `README.md` | Checkpoint overview + concise reproduce / patch / stock / build / output / flash / safety instructions. |
| `docs/REPRODUCE.md` | Full reproducibility: matching stock + proprietary + generated vendor off repo, patches + roots + no duplicates, `samfirm.py`, `extract-files.py`, verbatim files, build + RAM cache, outputs + checksums, flash safety, unverified symptoms + diagnostics. |
| `p3s-changes.patch` | Repo-level tracked diff snapshot. Inspect; don't blindly apply; don't reapply patches already present; don't combine blindly with `project-patches/`. |
| `project-patches/` | Per-project tracked `git diff --binary` patches + `project-map.txt`. |
| `patches/` | Standalone `kernel-cfi-initcall.patch`, `p3s-cs40l25a-firmware.patch`, `build-ram-ccache.patch`. Apply inside matching roots only if not already present. |
| `extra-files/p3s-configs/` | p3s `configs/` snapshot incl. `audio/mixer_paths.xml`, `audio/mixer_gains.xml`, `sensors/hals.conf`, `display/displayconfig.xml`; untracked `mixer_gains`, `mixer_paths`, `hals`, display; matching stock verification required. |
| `extra-files/disabled/` | `.disabled` saved files: `hardware-samsung-consumerir-Android.bp.disabled`, `hardware-samsung-lineage-health-Android.bp.disabled`, `protobuf-vendorcompat-Android.bp.disabled`. Restore only after fixing + checking duplicates. |
| `extra-files/epic/` | Kang'd Epic source tree. |
| `roomservice.xml` | `.repo/local_manifests/roomservice.xml`; matching LineageOS24 + exy2100 + Samsung SLSI + matching hardware + vendor + kernel + p3s projects. |
| `p3s-manifest.xml` | Saved `repo manifest -o`, **not `repo manifest -r` revision-as-HEAD**. Unrelated `hardware/samsung/nfc` wasn't synced when saved; checkpoint separately checked it out + verified. Checkpoint inventory, not proprietary proof. |
| `build-p3s.sh` | Android-root helper; `m -j64 bacon`, `boot`, `sync`, `env`; `CCACHE`; `livelog`. |
| `samfirm.py` | Samsung FUS downloader/decryptor; verify source + version + checksum + output + model/region; no proprietary output in repo. `tools/samfirm.py` if copied into matching Android tree. |
| `p3s-build.log` | Checkpoint `livelog` snapshot; not proof for new outputs; don't add logs; don't publish secrets. |
| `artifacts-SHA256SUMS` | Last verified checkpoint SHA-256; outputs not in repo; `bcbe776e...`; `bcbe776e2dbd2d35b29c86a657ea23de9937016464042171504641656e90fd43`. |
| **Not included** | Full Android tree; `out/`; `out/target/product/p3s`; generated `vendor/samsung/p3s`; matching generated + matching `vendor/samsung/universal2100-common`; matching hardware + vendor + common; proprietary FUS/vendor/generated vendor; matching stock + stock FUS; ROM/OTA/recovery images; `boot.img`, `vendor_boot.img`, `dtbo.img`, `recovery.img`, `vbmeta.img`, `super.img`; `vendor_dlkm`, `system_dlkm`, `odm_dlkm`, `vendor_ramdisk`, `recovery`, `vendor`, `product`, `system`, `system_ext`, `odm`, `super`, `vbmeta`, `dtbo`, `boot`, `vendor_boot`; downloaded `super`; caches; `ccache`; `livelog`; secrets; `EFS`; `KNOX`; `SEANDROID`; calibration; PINs; keys/tokens. |

### Reapply roughly

```bash
cd /path/to/lineage-24.0
mkdir -p .repo/local_manifests
cp /path/to/lineage24-p3s/roomservice.xml .repo/local_manifests/roomservice.xml
# repo sync -c -j64 --force-sync --no-clone-bundle

# Per-project patch inside matching checkout:
cd device/samsung/p3s
git apply /path/to/lineage24-p3s/project-patches/device_samsung_p3s.patch

# Or inspect combined `p3s-changes.patch`; don't apply both blindly.
# Copy curated untracked extras only as appropriate:
#   extra-files/p3s-configs/*        -> device/samsung/p3s/configs/
#   extra-files/disabled/*           -> matching `.disabled` locations
#   extra-files/epic/*               -> hardware/samsung_slsi-linaro/exynos/epic/
```

**Per-project `project-patches/` roots** (`project-patches/project-map.txt`):

| Patch | Apply inside checkout |
| --- | --- |
| `device_samsung_p3s.patch` | `device/samsung/p3s` |
| `device_samsung_universal2100-common.patch` | `device/samsung/universal2100-common` |
| `device_samsung_slsi_sepolicy.patch` | `device/samsung_slsi/sepolicy` |
| `hardware_samsung.patch` | `hardware/samsung` |
| `kernel_samsung_universal2100.patch` | `kernel/samsung/universal2100` |
| `prebuilts_misc.patch` | `prebuilts/misc` |
| `vendor_samsung_universal2100-common.patch` | `vendor/samsung/universal2100-common` |

Generated `vendor/samsung/p3s` isn't in repo; generated `p3s-vendor.mk` isn't in repo; don't invent it; don't duplicate it.

## Reproduce

### Requirements + matching checkout

- Linux + `repo`, Git, Ccache, Android build tools + SDK + JDK, matching LineageOS24 / Android17 `cp2a`, matching exy2100 + Samsung SLSI + hardware + vendor + common + `hardware/samsung/nfc`, matching universal2100 Linux5.4, disk + RAM + `out/` space + backups + matching stock restore + no secrets.
- Matching `device/samsung/p3s`, `device/samsung/universal2100-common`, `device/samsung_slsi/sepolicy`, `hardware/samsung`, `hardware/samsung_slsi-linaro`, `kernel/samsung/universal2100`, `prebuilts/misc`, `vendor/samsung/p3s`, `vendor/samsung/universal2100-common`. Don't substitute LineageOS23.2 for Android tree; don't rebase Floppy.
- Fresh matching checkout + patches; preserve existing work; inspect `git status`, `git log`, `git diff`; don't blindly apply conflicting patches; don't reapply patches already present; don't reapply `patches/kernel-cfi-initcall.patch` if included in `kernel_samsung_universal2100.patch`; don't reapply generated vendor changes.

```bash
# Matching LineageOS24 repo root; exact repo URL/branch from matching manifest.
mkdir -p .repo/local_manifests
cp /path/to/lineage24-p3s/roomservice.xml .repo/local_manifests/roomservice.xml
repo sync -c -j64 --force-sync --no-clone-bundle
```

**`roomservice.xml` projects** include `exy2100/android_hardware_samsung`, `exy2100/android_device_samsung_universal2100-common`, `exy2100/proprietary_vendor_samsung_universal2100-common`, `exy2100/android_kernel_samsung_universal2100`, `sino-Git379/android_device_samsung_p3s`, matching Samsung SLSI `hardware/samsung_slsi-linaro/*`, `device/samsung_slsi/sepolicy`, matching LineageOS24 projects. `hardware/samsung` uses exy2100 fork `exy2100/android_hardware_samsung` revision `lineage-23.2`; `device/samsung/p3s` uses matching p3s scaffold revision + patches; don't invent URLs.

### Standalone patch application + roots

```bash
cd /path/to/android-17-lineage24
PATCHES=/path/to/lineage24-p3s

# Kernel CFI: inside matching kernel checkout, only if not already in.
cd kernel/samsung/universal2100
git apply "$PATCHES/patches/kernel-cfi-initcall.patch"
cd /path/to/android-17-lineage24

# CS40L25A packaging: Android root; patch has device/... + vendor/...
git apply "$PATCHES/patches/p3s-cs40l25a-firmware.patch"

# Optional RAM cache: Android root matching unpatched build-p3s.sh; inspect.
git apply "$PATCHES/patches/build-ram-ccache.patch"
```

- `patches/kernel-cfi-initcall.patch`: inside `kernel/samsung/universal2100`.
- `patches/p3s-cs40l25a-firmware.patch`: Android root. Skip if applied; skip if `extract-files.py -m` regenerated `p3s-vendor.mk` from patched `proprietary-files.txt`; check `cs40l20`, `cs40l25a`, `cs40l25a_exc`, `cs40l25a_f0`.
- `patches/build-ram-ccache.patch`: matching `build-p3s.sh`; apply `git apply patches/build-ram-ccache.patch` only after inspection; don't apply if `CCACHE_DIR`, `CCACHE_COMPRESS`, `_JAVA_OPTIONS`, `m -j64`, or `m -j64` changes conflict; current checkpoint script already patched.
- Per-project patches inside matching checkouts; standalone `patches/*.patch` to matching roots; don't paste patch text into files; don't claim generated vendor included.

### Stock FUS extraction + matching + verbatim + EFS + backups + no reapply

1. **Backups + safety.** Preserve existing work; full matching stock + current custom backups + matching full stock restore + known-good restore; **EFS safe**; `EFS` + `KNOX` + `SEANDROID` + calibration secrets + user data + PINs + keys safe; matching CSC + BL + CP + vendor/modem/firmware; no mixed. No reset/wipe/clear PIN; no data wipe; no PIN/password changes; no password changes; no secrets in repo; no re-packed stock; no invented; no blind recovery.
2. **Original matching FUS.** Obtain original matching **`G998BXXSJHZC2`** FUS for official Samsung FUS **SM-G998B** `p3s`; matching `G998BXXSJHZC2`; matching model/region; verify version + checksum + source + output; no invented region; no claim success from filename; official source may no longer serve version; Samsung FUS access + correct region/model may require account. Keep stock + extracted images + generated vendor + patches + logs + outputs off GitHub + temporary infrastructure.
3. **`samfirm.py`.** `check`, `info`, `dl`; `-m MODEL`, `-r REGION`, `-v G998BXXSJHZC2`, `-o OUTDIR`. `-m MODEL` = `SM-G998B`; `-v` = `G998BXXSJHZC2`; `-r` = actual FUS region containing `G998BXXSJHZC2`. Verify `check`, `info`, `dl`.
   ```bash
   ./samfirm.py check -m SM-G998B -r "$FUS_REGION" -v G998BXXSJHZC2
   ./samfirm.py info  -m SM-G998B -r "$FUS_REGION" -v G998BXXSJHZC2
   ./samfirm.py dl    -m SM-G998B -r "$FUS_REGION" -v G998BXXSJHZC2 -o "$OUTDIR"
   ```
4. **Unpack matching `super`.** Extract matching `vendor`, `product`, `odm`, `system`, `system_ext`, plus `boot`, `vendor_boot`, `dtbo`, `vbmeta`, `recovery`, `vendor_dlkm`, `system_dlkm`, `odm_dlkm`, `vendor_ramdisk`, `super`, as required. Keep verbatim p3s stock; separate matching universal2100-common + matching hardware + vendor; matching `mixer`, `mixer_paths`, `mixer_gains`, `sensors/hals.conf`, `mixer_paths.xml`, `mixer_gains.xml`, `sensors`, `mixer_gains`, matching `CS35L40`, matching `CS40L25A`, `cs40l20.bin`, `cs40l25a.wmfw`, `cs40l25a_exc.bin`, `cs40l25a_f0.bin`, matching camera + S Pen + display + audio + sensor + NFC + radio + WiFi/BT + UWB + matching `G998BXXSJHZC2` + matching blobs.
5. **`extract-files.py`.** From `device/samsung/p3s`, check `./extract-files.py -h`; `-m`. Typical one-source extraction:
   ```bash
   ./extract-files.py -m /path/to/stock-p3s-dump
   ```
   Or matching p3s + common:
   ```bash
   ./extract-files.py -m /path/to/stock-p3s-dump /path/to/stock-universal2100-common-dump
   ```
   Run matching form only; don't invent source arguments. `-m` regenerates makefiles. Check `proprietary-files.txt`, generated `p3s-vendor.mk`, `modules.load`, `modules.dep`, `device.mk`, `common.mk`, `Android.bp`, `Android.mk`, `extract-files.py`, `setup-makefiles.py`.
6. **Don't reapply + no duplicates + verbatim.** `mixer_paths`, `mixer_gains`, `sensors/hals.conf`, `mixer`, matching p3s + common `mixer_paths.xml`, `mixer_gains.xml`, `sensors/hals.conf`, `mixer`, `mixer_gains`, matching `hals`, matching `sensors`, matching `mixer`, matching `mixer_gains`, matching `mixer_paths`, matching `mixer` stock verbatim. `mixer_paths` includes `mixer_gains`. Don't replace verbatim configs; don't reapply patches already present; don't reapply `patches/p3s-cs40l25a-firmware.patch` + regenerated `p3s-vendor.mk`; don't duplicate generated `p3s-vendor.mk`; reapply packaging patches without duplicates. Check `cs40l20`, `cs40l25a`, `cs40l25a_exc`, `cs40l25a_f0`. Regenerate modules + verified `super` layout; no mixed kernels; matching `modules.load`, `modules.dep`, `modules.softdep`, `modules.alias`, `vendor_dlkm`, `system_dlkm`, `odm_dlkm`, `vendor_ramdisk`, `recovery`, `vendor`, `super`.

### Build commands

```bash
cd /path/to/android-17-lineage24
source build/envsetup.sh
lunch lineage_p3s-cp2a-userdebug

m -j64                                      # matching modules / incremental
m -j64 bacon                                # full ROM + matching recovery/OTA packaging
m -j64 bootimage vendorbootimage dtboimage  # boot test
m -j64 superimage                           # only when super.img needed; separate
```

Or matching `build-p3s.sh` copied to Android root:

```bash
./build-p3s.sh          # m -j64 bacon
./build-p3s.sh boot     # m -j64 bootimage vendorbootimage dtboimage
./build-p3s.sh sync     # repo sync -c -j64 --force-sync --no-clone-bundle
./build-p3s.sh env      # lunch + matching shell
```

**Verify `Package Complete`, `Build Succeeded`, `COMPATIBLE`, `check_target_files_vintf.py`, `unzip -t`, `sha256sum`, checksums, actual outputs, VINTF, recovery/OTA + matching paths;** don't trust old `out`; don't reuse stale checksums; don't call new outputs checkpoint outputs; `livelog`.

### Build outputs + `artifacts-SHA256SUMS`

Generated outputs, not in repo. `out/target/product/p3s`; matching `out`. Checkpoint outputs shown in `artifacts-SHA256SUMS`; last verified checkpoint; don't invent.

```text
out/target/product/p3s/lineage-24.0-20261208-UNOFFICIAL-p3s.zip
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
Also matching `vendor_dlkm`, `system_dlkm`, `odm_dlkm`, `vendor_ramdisk`, `recovery`, `vendor`, `product`, `system`, `system_ext`, `odm`, `super`, `vbmeta`, `dtbo`, `boot`, `vendor_boot`, `recovery`, `modules.load`, `modules.dep`.

Checkpoint checksums verbatim:

```text
bcbe776e2dbd2d35b29c86a657ea23de9937016464042171504641656e90fd43  out/target/product/p3s/lineage-24.0-20261208-UNOFFICIAL-p3s.zip
ca21d13a9198d2084a7e0fef667e6f30bdb82925216facfa75328dacd97aba10  out/target/product/p3s/boot.img
39e92354af5809fd278be3644ef99959f06d7264f1162083346e0fd49e334048  out/target/product/p3s/vendor_boot.img
c46010b8e1caf76599065f5b8385dd03f5bf2dbbeae3ab758c78791f13ccf907  out/target/product/p3s/dtbo.img
660e452a06ff8d06260fdc52c11b53ebeb471630aa6c78b54a510d3b93df50fd  out/target/product/p3s/recovery.img
e2ffdfdba7d14fab4b6186de9fe134ceddbd1063bca3457d49de766e0439284a  out/target/product/p3s/vbmeta.img
```

```bash
unzip -t /path/to/flashable.zip
sha256sum out/target/product/p3s/*.img out/target/product/p3s/*.zip   # adjust; inspect actual outputs
sha256sum -c artifacts-SHA256SUMS                                      # checkpoint outputs at matching Android root
# Re-run sha256sum for new outputs; don't reuse stale checksums.
```

Copy source patches + generated `build-manifest.xml`, `p3s-changes.patch`, `project-patches/`, `patches/`, `extra-files/`, sanitized logs + checksums + `artifacts-SHA256SUMS`, matching recovery/OTA + VINTF checks + outputs off-server; **don't push proprietary blobs, generated vendor, FUS, ROM images, `out`, `livelog`, secrets.** `p3s-build.log` not updated for this README-only task.

## Flash safety — explicit intent + backups + matching + verified + restore

**Flashing requires separate explicit intent + backups.** Not implied by build success; no phone tested. Don't flash incomplete output; don't flash old `out`; don't claim checkpoint images are flash-ready for your phone; matching outputs + checksums + readback required.

### Pre-flash checklist

- [ ] **Matching device:** Samsung Galaxy S21 Ultra Exynos `p3s` SM-G998B, not `p3q`, `o1s`, `t2s`, `r9s`, `p3sx`; matching model + bootloader + revision + region + slot + panel + hardware; matching `G998BXXSJHZC2`; matching BL/CP/CSC/vendor/modem/firmware; no mixed; no invented.
- [ ] **Backups + restore:** full matching stock + current custom ROM backup; matching full stock restore + current custom restore + known-good restore; **EFS safe**; EFS + KNOX/SEANDROID + calibration + user data + secrets preserved; matching CSC; backup PINs + keys + screen-lock + user data separately + securely; no wipe unless explicit + restore planned.
- [ ] **Mode + recovery:** correct recovery/Download mode; matching recovery/custom recovery; matching Download mode; unlocked matching Samsung bootloader; verification disabled + testkey matching project; no KNOX-safe claim; no secrets exposed.
- [ ] **Matching `vbmeta` verification-disabled + testkey matching project `--flags 3`.** `BOARD_AVB_*`; matching `vbmeta`; testkey AVB `--flags 3`; verification disabled + testkey; matching testkey `vbmeta` generated; project testkey `testkey.x509.pem`, `testkey.pk8`, `testkey`, `signapk`; don't invent keys; don't flash stock `vbmeta` blindly.
- [ ] **Verified super + matching partitions + correct sizes + slots + layout; don't shrink super wrongly.** `BOARD_SUPER_PARTITION_SIZE`, `BOARD_SUPER_PARTITION_GROUPS`, `BOARD_SUPER_<group>_PARTITION_LIST`, `BOARD_SUPER_<group>_PARTITION_SIZE`, `BOARD_SUPER_PARTITION_*`, `BOARD_AVB_*`, `BOARD_BOOTIMAGE_PARTITION_SIZE`, `BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE`, `BOARD_DTBOIMG_PARTITION_SIZE`, `BOARD_RECOVERYIMAGE_PARTITION_SIZE`; `super.img`; matching `super`; verified `super`; correct `super` layout; verify checksums + readback + slots.
- [ ] **Flash complete matching set; no mixed kernels/modules/vendor/firmware.** Partitions as packaging uses + recovery/OTA requires: `boot`, `vendor_boot`, `dtbo`, `recovery`, `vbmeta`, `vendor`, `product`, `system`, `system_ext`, `odm`, `odm_dlkm`, `vendor_dlkm`, `system_dlkm`, `super`, `vendor_ramdisk`; matching `vendor`, `product`, `odm`, `system`, `system_ext`, `super`; matching `vendor_dlkm`, `system_dlkm`, `odm_dlkm`; matching `vendor_boot` + `vendor_dlkm`; matching `vendor_boot` + `vendor_ramdisk`; matching `dtbo`, `vbmeta`, `boot`, `vendor_boot`, `recovery`, `super`; matching `modules.load`, `modules.dep`, `modules.softdep`, `modules.alias`; matching vendor/modem/firmware.
- [ ] **No blind Odin `boot.img` only.** No boot-only. **No Floppy `Image`.** No Floppy image; no FloppyKernel 5.10; no Floppy rebase; no `FlopKernel-Series/flop_exynos2100_kernel`; no Floppy `vendor_dlkm`. **No incomplete flashing.** No incomplete `vendor_boot` / `vendor_dlkm`; no recovery-only + vendor-only assumptions; no Floppy + matching-stock mixing.
- [ ] **Lineage recovery zip vs OTA + matching `vbmeta` / `dtbo` / `vendor_dlkm`.** Lineage recovery zip vs OTA + matching vbmeta/dtbo/vendor_dlkm require matching paths; `lineage-*.zip`, `lineage_p3s-ota.zip`, `recovery` vs OTA; matching `vbmeta`, `dtbo`, `vendor_dlkm`, `vendor_boot`, `super`, `vendor`, `product`, `system`, `system_ext`, `odm`, `system_dlkm`, `odm_dlkm`; `m -j64 superimage` only when matching; recovery `lineage-*.zip` doesn't imply `super.img`.
- [ ] **No testing on `main`.** No flash on `main`; no incomplete testing on `main`; test spare first if possible; matching known-good restore; preserve user changes; no secrets in logs; verify restore path.
- [ ] **Restore.** Before testing verify matching full stock restore + current custom restore + matching partitions + matching `super`, `vbmeta`, `dtbo`, `vendor_boot`, `recovery`, `vendor_dlkm`, `system_dlkm`, `odm_dlkm`, matching firmware + `G998BXXSJHZC2` + matching backups + EFS + CSC + KNOX/SEANDROID + calibration; restore on failure; no clear PIN; no wipe; no secret publishing.

**Shorthand:** explicit intent + backups + matching + verified + verification disabled + testkey + restore + no main + no incomplete + no Floppy + no mixed + no invented + no runtime claims.

## Safety

- **Scope + preservation.** Exclusive scope for this task: README only. Don't edit source, patches, docs, logs, artifacts, build outputs, vendor, stock; don't delete/overwrite unfamiliar files; inspect `git status`, `git log`, `git diff`; preserve user changes; no hidden actions; `git diff --check`.
- **Honesty + reproducibility.** Only report what was read / run / measured; no invented URLs, versions, checks, speedups, phone results, runtime claims, checksums, provenance, Floppy, latest result. Full instructions: `docs/REPRODUCE.md`. Verify source + generated `build-manifest.xml` + `p3s-changes.patch` + `p3s-manifest.xml` + `roomservice.xml` + `project-patches` + `patches` + `extra-files` + `artifacts-SHA256SUMS`.
- **Public repo safety.** No secrets; no keys/tokens/PINs/passwords/screen-lock data/personal data; no proprietary FUS/vendor/generated vendor/ROM/`out`; no matching stock; no ROM images; no FUS; no generated vendor; run secrets scans + sanitized logs; don't paste secrets; don't push `livelog`, `p3s-build.log`, `artifacts-SHA256SUMS` changes, generated `p3s-vendor.mk`, `modules.load`, build outputs.
- **Firmware safety.** Matching original `G998BXXSJHZC2` FUS for SM-G998B `p3s`; matching stock + matching common + matching hardware + matching vendor; no re-packed stock; no invented firmware; no invented checks; no mixed BL/CP/CSC; no mismatched vendor/modem/firmware; no mixed kernels/modules/vendor/firmware; no duplicate `p3s-vendor.mk`; no duplicate `cs40l20`, `cs40l25a`, `cs40l25a_exc`, `cs40l25a_f0`.
- **Device safety.** Don't reset/wipe/clear PIN; don't `locksettings clear`; don't change PIN/password; no screen-lock changes; no data wipe; no backup discard; no `EFS` damage; no `KNOX`/`SEANDROID` damage; no calibration changes; no blind policy; no blind flashing; no incomplete flash; no Floppy image; no `main` testing; matching known-good restore; ask explicit user decision before anything hard to undo.
- **Unverified symptoms.** Sound, vibration, screen locks, camera, screenshots, downloads, display, SELinux, runtime etc remain **unverified**; don't claim; no output-routing patch; no policy loosening; no FBE/CE change; no CFI workaround for unrelated symptoms; matching diagnostics + backups first.

## Source tree edits summary — checkpoint, not necessarily rechecked

- `device/samsung/p3s`: device + overlay + proprietary list; `proprietary-files.txt`; matching generated `p3s-vendor.mk` not in repo; `mixer_paths`, `mixer_gains`, `sensors`, `mixer`; display/brightness + `displayconfig` + `s6e3had` + auto-brightness + `config.xml`; modules/firmware packaging; recovery/vendor_boot firmware; `modules`, `modules.load`, `modules.dep`, `device.mk`, `common.mk`, `Android.bp`, `Android.mk`, `lineage_p3s.mk`, `extract-files.py`, `setup-makefiles.py`; stock fingerprint + PDA; `G998BXXSJHZC2`.
- `device/samsung/universal2100-common`: packages, SELinux, DTBO `p3s.cfg`, matching kernel module lists; inspect patch; `modules.load`, `modules.dep`, `modules.softdep`, `vendor_dlkm`, `vendor_ramdisk`, `recovery`, `common.mk`, `device.mk`, `Android.bp`, `Android.mk`; ConsumerIR disabled; `WirelessFastCharge` disabled; protobuf disabled; `sysinput`; `c2`; `c2-service`; `samsung.hardware.media.c2-service`; `librecordalive` common empty stub removed; Epic namespaces; `sysfs`, `epic`, `genfs`, `vertex10`.
- `device/samsung_slsi/sepolicy`: `file_contexts`, `genfs_contexts`, `property_contexts`, `file.te`, `hal_epic_default.te`, `sysfs_block`, `sysfs_npu_version`, `hal_vendor_epic_service`, `epic_service`, `/dev/vertex10`, `/dev/goodix_fp`, `gpu_freq_table`, `npu_exynos/version`, `ro.telephony.sim_slots.count`, `samsung.hardware.media.c2-service`, `samsung.hardware.media.c2@1.2-service`.
- `hardware/samsung`: `sysinput`, ConsumerIR disabled, Lineage health disabled, `WirelessFastCharge` disabled, `aidl/lineage_health`, `hidl/consumerir`, `nfc`, matching `hardware/samsung_slsi-linaro`.
- `hardware/samsung_slsi-linaro/exynos`: Epic kang + `epic`; matching `hardware/samsung_slsi-linaro` + `exynos5` + `graphics` + `codec2` + `sgpu` + `openmax` + `interfaces`.
- `kernel/samsung/universal2100`: matching Linux5.4; `init/main.c` `patches/kernel-cfi-initcall.patch`; `call_initcall_target`, `call_init_entry_nocfi`, `MODULE_STATE_COMING`, `__nocfi`, `__cfi_check`, `__cfi_check_fail`, `s3c2410_wdt`, `do_one_initcall`, `do_one_initcall_sec_debug`, `do_init_module`, `load_module`; `Makefile`; newer-Clang `-Werror` + `-Wno-uninitialized-const-pointer`; `modules.load`, `modules.dep`, `vendor_dlkm`, `vendor_ramdisk`, `recovery`.
- `prebuilts/misc`: `protobuf_vendorcompat` disabled/saved `.disabled`.
- `vendor/samsung/universal2100-common`: restored + used; matching common vendor; `librecordalive` common empty stub removed; `libivp.elf`, `liblog.elf`, `libnn.elf`, etc. removed.
- `vendor/samsung/p3s`: generated + cleaned + regenerated; matching `p3s-vendor.mk`, `proprietary-files.txt`, `proprietary`, `vendor/firmware`, `mixer`, `mixer_paths`, `mixer_gains`, `sensors`, CS35L40, CS40L25A `cs40l20.bin`, `cs40l25a.wmfw`, `cs40l25a_exc.bin`, `cs40l25a_f0.bin`, matching `modules.load`; **not included**; no duplicates.
- `build-p3s.sh`, `samfirm.py`, `tools/samfirm.py`; `patches/build-ram-ccache.patch`, `patches/kernel-cfi-initcall.patch`, `patches/p3s-cs40l25a-firmware.patch`, `docs/REPRODUCE.md`, `p3s-changes.patch`, `p3s-manifest.xml`, `roomservice.xml`, `project-patches`, `extra-files`, `artifacts-SHA256SUMS`, `p3s-build.log`, `livelog`.
- `hardware/lineage/interfaces/health/aidl`: reverted `frozen:true` earlier but no current diff; don't lose on reapply.

## Verification for this README edit

```bash
git diff --check
git diff --stat
git status
bash -n build-p3s.sh   # script unchanged; syntax sanity only
```
Validate Markdown rendering, balanced code fences, local links, tables, no trailing whitespace; no build re-run claimed; only README changed. Checkpoint build proof remains repo `p3s-build.log`, `artifacts-SHA256SUMS`, `docs/REPRODUCE.md`.
