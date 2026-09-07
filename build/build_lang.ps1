# Rebuild the single-language (RU / BG) app from its shipped APK plus the redesign shell.
# Run from repo root:  .\build\build_lang.ps1 ru      ->  eldritchCompanion.ru.apk
#                      .\build\build_lang.ps1 bg      ->  eldritchCompanion.bg.apk
#
# Unlike the merged app there is no patch: the shipped APK is the source of everything but the
# card text, and build/redesign_apply.py is idempotent, so decompile -> apply -> build
# round-trips. Card text comes from build/cards/ instead, as it does for the merged app, so a
# correction to a translation reaches all three apps. work/ and work_bg/ are disposable output.

param(
    [Parameter(Mandatory = $true)][ValidateSet("ru", "bg")][string]$Lang,
    [string]$BtVer = "33.0.1"
)

$ErrorActionPreference = "Stop"
$BTools = "$env:LOCALAPPDATA\Android\Sdk\build-tools\$BtVer"

$cfg = @{
    ru = @{ tree = "work";    keystore = "build\debug.keystore";        alias = "androiddebugkey" }
    bg = @{ tree = "work_bg"; keystore = "build\eldritch_bg.keystore";  alias = "eldritchbg" }
}[$Lang]

$apk  = "eldritchCompanion.$Lang.apk"
$tree = $cfg.tree

if (-not (Test-Path $cfg.keystore)) { throw "missing $($cfg.keystore) - the signing keys are not in the repo" }

# 1. Fresh decompile of the shipped app
java -jar apktool.jar d $apk -o "$tree/" --force

# 2. Expedition Deck screen. Already present in the shipped APK, so this is a no-op apart from
#    its repair pass for the null-unsafe Card.encountered comparison shipped in 8.0.
python build\customize_expedition.py $tree
if ($LASTEXITCODE -ne 0) { throw "customize_expedition failed" }

# 3. Redesign shell (fx smali, resources, hooks, minSdk 21, version 9.0; no language footer)
python build\redesign_apply.py $tree
if ($LASTEXITCODE -ne 0) { throw "redesign_apply failed" }

# 3b. Validated card text (build/validate_variants.py). The single-language apps have no terms
#     toggle, so they ship the localized-terms variant.
Copy-Item "build\cards\cards.$Lang.on.xml" "$tree\assets\cards.xml" -Force

# 4. Build, align, sign in place over the shipped APK (same key = installs as an upgrade)
java -jar apktool.jar b "$tree/" -o "build\$Lang.unsigned.apk"
& "$BTools\zipalign.exe" -f 4 "build\$Lang.unsigned.apk" "build\$Lang.aligned.apk"
& "$BTools\apksigner.bat" sign `
    --ks $cfg.keystore `
    --ks-key-alias $cfg.alias `
    --ks-pass pass:android --key-pass pass:android `
    --out $apk `
    "build\$Lang.aligned.apk"

& "$BTools\apksigner.bat" verify --verbose $apk
Write-Host "Done -> $apk"
