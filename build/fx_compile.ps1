# Compile the redesign "fx" layer: Java -> class -> dex -> smali.
# Run from repo root. Output build/fx/smali/ is generated but checked in, so
# build/redesign_apply.py works without a JDK.
#
#   build/fx/src/     Java sources, dexed and shipped
#   build/fx/stubs/   compile-only declarations of app members the fx layer calls
#                     (on javac's classpath, never dexed)
#
# Any fx source with a `public static void main` is an Android-free self-check:
# it is run on the JVM with assertions on, and a failure fails this script.

param(
    [string]$BtVer   = "33.0.1",
    [string]$Api     = "33",
    [int]   $MinApi  = 21
)

$ErrorActionPreference = "Stop"
$Sdk        = "$env:LOCALAPPDATA\Android\Sdk"
$AndroidJar = "$Sdk\platforms\android-$Api\android.jar"
# d8.bat launches with -Djava.ext.dirs, which Java 9+ rejects; invoke the jar instead.
$D8Jar      = "$Sdk\build-tools\$BtVer\lib\d8.jar"

if (-not (Test-Path $AndroidJar)) { throw "missing $AndroidJar" }
if (-not (Test-Path $D8Jar))      { throw "missing $D8Jar" }

$classes = "build\fx\out\classes"
$stubOut = "build\fx\out\stubs"
$dexDir  = "build\fx\out\dex"
$smali   = "build\fx\smali"
foreach ($d in $classes, $stubOut, $dexDir, $smali) {
    if (Test-Path $d) { Remove-Item -Recurse -Force $d }
    New-Item -ItemType Directory -Force -Path $d | Out-Null
}

# 1a. Stubs compile to their own directory. javac's default source path is the class path, so
#     leaving them as .java beside the sources would compile them into $classes and dex them.
$stubs = @(Get-ChildItem -Recurse build\fx\stubs -Filter *.java | ForEach-Object { $_.FullName })
if ($stubs) {
    & javac -nowarn -encoding UTF-8 -source 8 -target 8 -bootclasspath $AndroidJar -d $stubOut @stubs
    if ($LASTEXITCODE -ne 0) { throw "javac failed on stubs" }
}

# 1b. javac against the SDK android.jar; stubs resolve app members but are not dexed.
$sources = Get-ChildItem -Recurse build\fx\src -Filter *.java | ForEach-Object { $_.FullName }
if (-not $sources) { throw "no sources under build/fx/src" }
& javac -nowarn -encoding UTF-8 -source 8 -target 8 -bootclasspath $AndroidJar -classpath $stubOut `
        -d $classes @sources
if ($LASTEXITCODE -ne 0) { throw "javac failed" }

# 2. JVM self-check: every fx class with a main() runs with assertions enabled.
$checks = Get-ChildItem -Recurse build\fx\src -Filter *.java |
    Where-Object { (Get-Content -Raw $_.FullName) -match 'public\s+static\s+void\s+main\s*\(' } |
    ForEach-Object {
        $rel = Resolve-Path -Relative $_.FullName
        ($rel -replace '^\.\\build\\fx\\src\\', '' -replace '\.java$', '' -replace '\\', '.')
    }
foreach ($c in $checks) {
    Write-Host "self-check $c"
    & java -ea -cp $classes $c
    if ($LASTEXITCODE -ne 0) { throw "self-check failed: $c" }
}
Write-Host "self-checks run: $($checks.Count)"

# 3. dex
$classFiles = Get-ChildItem -Recurse $classes -Filter *.class | ForEach-Object { $_.FullName }
& java -cp $D8Jar com.android.tools.r8.D8 --min-api $MinApi --lib $AndroidJar --output $dexDir @classFiles
if ($LASTEXITCODE -ne 0) { throw "d8 failed" }

# 4. baksmali (the copy shaded into apktool.jar; see build/fx/tools/DexToSmali.java)
& java -cp apktool.jar build\fx\tools\DexToSmali.java "$dexDir\classes.dex" $smali
if ($LASTEXITCODE -ne 0) { throw "baksmali failed" }

$n = (Get-ChildItem -Recurse $smali -Filter *.smali).Count
Write-Host "wrote $smali : $n smali files"
