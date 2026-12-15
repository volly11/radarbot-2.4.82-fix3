# Radar Bot 2.4.82 fix3

Latest delivered build: radarbot-2.4.82-fix3.apk
MD5: d8ce3cc91116f24b8519fbeb38be0bea
Package: com.vialsoft.radarbot_free, versionCode 509, versionName 2.4.82

## Contents
- smali-classes14/ : full disassembly of classes14.dex (Ousha classes) as shipped in fix3
- residential.tsv : residential-area points (from places Neighbourhood, deduped ~500m grid, 6274 rows), shipped as assets/pack/residential.tsv
- warn_residential.mp3 : recorded clip, shipped as assets/warn_residential.mp3
- APK is attached to the GitHub Release (too large for git)

## Changes in fix3 vs 2.4.82
1. OushaPack.loadPackFile: was loading ONLY places.tsv (returned for every other kind), so schools/crossings/bumps/signals/zebra/cameras never loaded and never announced. Inverted: places is skipped, alert files load.
2. OushaPack.onFix clip selection: rail/school checks compared against clobbered registers (v12=0, v2=1) so they never matched; now const-string "rail"/"school".
3. Residential: new kind "residential", radius 300m, clip warn_residential.mp3; OushaPack$1 loads residential.tsv.
4. School time restriction removed (schoolTime always true) and stop/giveway/signal/zebra/camera conditions corrected (from fix, 2026-12-13).

## Known problem (phone test 2026-12-15, FAILED)
Even with fix3, on the user's phone demo drive to مدرسة التحرير, NOTHING was announced: no school, no residential, not even pack bump. Stock program bumps/traffic did announce. Demo arrow jumps back and forth (real GPS vs demo injection fighting).
Simulator logic test (python, real TSV data, approach routes) DID select school/rail/residential/bump/camera clips, so data+logic select correctly; failure is on-device: pack loading, onFix dispatch, pack_warn_on pref, OushaAudio.shouldPlaySound gate, or external pack dir stale files are suspects. Not yet diagnosed on device.

## Packaging rules (learned the hard way)
- Preserve each zip entry's compression type (resources.arsc MUST stay stored; recompressing it = App not installed)
- 0 data descriptors, zipalign -p 4, v3-only signing, same Egyptian key as installed build
- Install over existing, never uninstall (HERE data/bumps/teaching)
- Signing key/password are NOT in this repo
