# Recompile the fx layer, re-apply it to work_merged/ and install - the redesign edit loop.
# Run from repo root. Does not touch build/merged.patch; snapshot with build/snapshot_merged.py.
$ErrorActionPreference = "Stop"
$BTools = "$env:LOCALAPPDATA\Android\Sdk\build-tools\33.0.1"

.\build\fx_compile.ps1
python build\redesign_apply.py work_merged
if ($LASTEXITCODE -ne 0) { throw "redesign_apply failed" }

java -jar apktool.jar b work_merged/ -o build\merged.unsigned.apk
& "$BTools\zipalign.exe" -f 4 build\merged.unsigned.apk build\merged.aligned.apk
& "$BTools\apksigner.bat" sign --ks build\eldritch_merged.keystore --ks-key-alias eldritchmerged `
    --ks-pass pass:android --key-pass pass:android `
    --out eldritchCompanion.merged.apk build\merged.aligned.apk
adb install -r eldritchCompanion.merged.apk
