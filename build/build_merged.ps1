# Build the merged-language APK from scratch.
# Run from repo root. Requires: java (apktool.jar at root), Android SDK build-tools.
#
# Package: reynier.eldritchcompanion.merged
# Icon:    #BF00FF electric purple
# Keystore: build/eldritch_merged.keystore (alias eldritchmerged, pass android)

param(
    [string]$BtVer = "33.0.1"
)

$ErrorActionPreference = "Stop"
$BTools = "$env:LOCALAPPDATA\Android\Sdk\build-tools\$BtVer"

# 1. Decompile English APK
java -jar apktool.jar d eldritchCompanion.apk -o work_merged/ --force

# 2. Set merged package identity
(Get-Content work_merged\AndroidManifest.xml) `
    -replace 'package="reynier.eldritchcompanion"', `
             'package="reynier.eldritchcompanion.merged"' |
    Set-Content work_merged\AndroidManifest.xml

# 3. Recolor icon to electric purple
Push-Location build
python icon_tint.py --color "#BF00FF" --work-dir "..\work_merged"
Pop-Location

# 4. Create keystore (skip if already exists)
if (-not (Test-Path build\eldritch_merged.keystore)) {
    keytool -genkeypair -v `
        -keystore build\eldritch_merged.keystore `
        -alias eldritchmerged `
        -keyalg RSA -keysize 2048 -validity 10000 `
        -storepass android -keypass android `
        -dname "CN=Eldritch Merged, OU=Unknown, O=Unknown, L=Unknown, ST=Unknown, C=Unknown"
}

# 5. Build, align, sign
java -jar apktool.jar b work_merged/ -o build\merged.unsigned.apk
& "$BTools\zipalign.exe" -f 4 build\merged.unsigned.apk build\merged.aligned.apk
& "$BTools\apksigner.bat" sign `
    --ks build\eldritch_merged.keystore `
    --ks-key-alias eldritchmerged `
    --ks-pass pass:android --key-pass pass:android `
    --out eldritchCompanion.merged.apk `
    build\merged.aligned.apk

# 6. Verify
& "$BTools\apksigner.bat" verify --verbose eldritchCompanion.merged.apk
Write-Host "Done -> eldritchCompanion.merged.apk"
