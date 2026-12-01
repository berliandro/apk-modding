# Generic parameterized patch+sign wrapper for a verified clean base APK or split bundle.
param(
  [Parameter(Mandatory = $true)][string]$InputApk,
  [Parameter(Mandatory = $true)][string]$Out,
  [Parameter(Mandatory = $true)][string]$ResultFile,
  [string]$Jar = 'tools/morphe-desktop-2.4.0-all.jar',
  [string[]]$Bundle = @('tools/patches-2.4.0.mpp'),
  [string]$BundleSpec = '',
  [string]$Keystore = 'workspace/keystore/apk-modding.keystore',
  [string]$PasswordFile = 'workspace/keystore/keystore.password',
  [string]$Alias = 'apkmodding',
  [string]$StripLibs = 'arm64-v8a',
  [string[]]$Extra = @()
)

$ErrorActionPreference = 'Stop'
foreach ($f in @($Jar, $InputApk, $Keystore, $PasswordFile)) {
  if (-not (Test-Path $f)) { throw "Missing required file: $f" }
}
if ($BundleSpec) {
  if (-not (Test-Path $BundleSpec)) { throw "Missing bundle spec: $BundleSpec" }
} else {
  foreach ($b in $Bundle) {
    if (-not (Test-Path $b)) { throw "Missing patch bundle: $b" }
  }
}
foreach ($d in @((Split-Path $Out), (Split-Path $ResultFile))) {
  if (-not (Test-Path $d)) { New-Item -ItemType Directory -Path $d -Force | Out-Null }
}
$pass = (Get-Content $PasswordFile -Raw).Trim()
if (-not $pass) { throw "Empty password in $PasswordFile" }

$arguments = @('patch')
if ($BundleSpec) {
  # Morphe scopes -e/-d/-O to the -p that precedes them, so bundle order and flags must stay interleaved.
  $spec = Get-Content $BundleSpec -Raw | ConvertFrom-Json
  foreach ($b in $spec) {
    if (-not (Test-Path $b.path)) { throw "Missing patch bundle: $($b.path)" }
    $arguments += @('-p', $b.path)
    foreach ($name in @($b.enable)) { if ($name) { $arguments += @('-e', $name) } }
    foreach ($name in @($b.disable)) { if ($name) { $arguments += @('-d', $name) } }
    if ($b.options) {
      foreach ($opt in $b.options.PSObject.Properties) { $arguments += @('-O', "$($opt.Name)=$($opt.Value)") }
    }
  }
} else {
  foreach ($b in $Bundle) { $arguments += @('-p', $b) }
}
$arguments += @(
  '-o', $Out,
  '--striplibs', $StripLibs,
  '--keystore', $Keystore,
  '--keystore-password', $pass,
  '--keystore-entry-alias', $Alias,
  '--keystore-entry-password', $pass,
  '-r', $ResultFile
)
$arguments += $Extra
$arguments += $InputApk

& java -jar $Jar @arguments
if ($LASTEXITCODE -ne 0) { throw "Patching failed (exit $LASTEXITCODE)" }
Get-Item $Out | Select-Object FullName, Length
