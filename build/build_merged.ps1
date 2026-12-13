# Build the merged-language APK from scratch.
# Run from repo root. Requires: java (apktool.jar at root), python, git, Android SDK build-tools.
#
# Source of truth for the merged app is build/merged.patch (regenerate with
# build/snapshot_merged.py after editing work_merged/). work_merged/ is disposable output.
#
# Package: io.github.javormin.eldritchcompanion.merged
# Icon:    #BF00FF electric purple (carried in the patch)
# Keystore: build/eldritch.keystore (alias eldritch), password in $env:ELDRITCH_KEYSTORE_PASS

param(
    [string]$BtVer = "33.0.1"
)

$ErrorActionPreference = "Stop"
$BTools = "$env:LOCALAPPDATA\Android\Sdk\build-tools\$BtVer"

if (-not (Test-Path build\eldritch.keystore)) { throw "missing build\eldritch.keystore - the signing key is not in the repo" }
if (-not $env:ELDRITCH_KEYSTORE_PASS) { throw "set ELDRITCH_KEYSTORE_PASS to the keystore password" }

# 1. Fresh decompile of the English APK (work_orig/ is the pristine reference for snapshots)
java -jar apktool.jar d eldritchCompanion.apk -o work_merged/ --force
if (-not (Test-Path work_orig)) { java -jar apktool.jar d eldritchCompanion.apk -o work_orig/ }

#    The English APK keeps its author's package name; ours is applied to the decompile.
python build\rename_package.py work_merged
if ($LASTEXITCODE -ne 0) { throw "rename_package failed" }
python build\rename_package.py work_orig
if ($LASTEXITCODE -ne 0) { throw "rename_package failed" }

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

# 5. Build, align, sign
java -jar apktool.jar b work_merged/ -o build\merged.unsigned.apk
& "$BTools\zipalign.exe" -f 4 build\merged.unsigned.apk build\merged.aligned.apk
& "$BTools\apksigner.bat" sign `
    --ks build\eldritch.keystore `
    --ks-key-alias eldritch `
    --ks-pass env:ELDRITCH_KEYSTORE_PASS `
    --out eldritchCompanion.merged.apk `
    build\merged.aligned.apk

# 6. Verify
& "$BTools\apksigner.bat" verify --verbose eldritchCompanion.merged.apk
Write-Host "Done -> eldritchCompanion.merged.apk"
