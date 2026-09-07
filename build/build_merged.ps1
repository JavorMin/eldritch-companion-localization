# Build the merged-language APK from scratch.
# Run from repo root. Requires: java (apktool.jar at root), python, git, Android SDK build-tools.
#
# Source of truth for the merged app is build/merged.patch (regenerate with
# build/snapshot_merged.py after editing work_merged/). work_merged/ is disposable output.
#
# Package: reynier.eldritchcompanion.merged
# Icon:    #BF00FF electric purple (carried in the patch)
# Keystore: build/eldritch_merged.keystore (alias eldritchmerged, pass android)

param(
    [string]$BtVer = "33.0.1"
)

$ErrorActionPreference = "Stop"
$BTools = "$env:LOCALAPPDATA\Android\Sdk\build-tools\$BtVer"

# 1. Fresh decompile of the English APK (work_orig/ is the pristine reference for snapshots)
java -jar apktool.jar d eldritchCompanion.apk -o work_merged/ --force
if (-not (Test-Path work_orig)) { java -jar apktool.jar d eldritchCompanion.apk -o work_orig/ }

# 2. Apply the merged-app patch (manifest, icons, layouts, strings, smali)
#    Must run from repo root with --directory: inside work_merged/, git apply resolves paths
#    against the repo root and silently skips every file.
git -c core.autocrlf=false apply -p2 --directory=work_merged build\merged.patch
if ($LASTEXITCODE -ne 0) { throw "merged.patch did not apply cleanly" }

# 3. Card variants (validated by validate_variants.py into build/cards/) and the redesign art
#    (staged by build/redesign/art_stage.py). Both are kept out of the patch - see
#    build/snapshot_merged.py.
Copy-Item build\cards\cards.*.xml work_merged\assets\
New-Item -ItemType Directory -Force -Path work_merged\res\drawable-nodpi | Out-Null
Copy-Item build\redesign\res\drawable-nodpi\* work_merged\res\drawable-nodpi\

# 4. Guard: no English UI literals left in bytecode
python build\assert_bytecode_localized.py
if ($LASTEXITCODE -ne 0) { throw "bytecode localization check failed" }

# 5. Create keystore (skip if already exists)
if (-not (Test-Path build\eldritch_merged.keystore)) {
    keytool -genkeypair -v `
        -keystore build\eldritch_merged.keystore `
        -alias eldritchmerged `
        -keyalg RSA -keysize 2048 -validity 10000 `
        -storepass android -keypass android `
        -dname "CN=Eldritch Merged, OU=Unknown, O=Unknown, L=Unknown, ST=Unknown, C=Unknown"
}

# 6. Build, align, sign
java -jar apktool.jar b work_merged/ -o build\merged.unsigned.apk
& "$BTools\zipalign.exe" -f 4 build\merged.unsigned.apk build\merged.aligned.apk
& "$BTools\apksigner.bat" sign `
    --ks build\eldritch_merged.keystore `
    --ks-key-alias eldritchmerged `
    --ks-pass pass:android --key-pass pass:android `
    --out eldritchCompanion.merged.apk `
    build\merged.aligned.apk

# 7. Verify
& "$BTools\apksigner.bat" verify --verbose eldritchCompanion.merged.apk
Write-Host "Done -> eldritchCompanion.merged.apk"
