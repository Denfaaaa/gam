# Pack the .hmod: a zip holding horizon-mod.toml, Cargo.toml, src/, assets/,
# LICENSE and README.md, with forward-slash entry names. Usage: ./pack.ps1
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem

$root = $PSScriptRoot
$text = Get-Content (Join-Path $root 'horizon-mod.toml') -Raw
$id = [regex]::Match($text, '(?m)^id\s*=\s*"([^"]+)"').Groups[1].Value
$version = [regex]::Match($text, '(?m)^version\s*=\s*"([^"]+)"').Groups[1].Value
if (-not $id) { $id = 'gammaboost' }
if (-not $version) { $version = '1.0.0' }
$out = Join-Path $root "dist\$id-$version.hmod"
New-Item -ItemType Directory -Force (Split-Path $out) | Out-Null
if (Test-Path $out) { Remove-Item $out }

$names = @('horizon-mod.toml', 'Cargo.toml', 'LICENSE', 'README.md') +
    (Get-ChildItem (Join-Path $root 'src'), (Join-Path $root 'assets') -Recurse -File |
        ForEach-Object { $_.FullName.Substring($root.Length + 1).Replace('\', '/') })

$zip = [IO.Compression.ZipFile]::Open($out, 'Create')
try {
    foreach ($name in ($names | Sort-Object -Unique)) {
        $entry = $zip.CreateEntry($name, 'Optimal')
        $entry.LastWriteTime = [DateTimeOffset]'2026-01-01T00:00:00Z'
        $bytes = [IO.File]::ReadAllBytes((Join-Path $root $name))
        $s = $entry.Open(); $s.Write($bytes, 0, $bytes.Length); $s.Dispose()
    }
} finally {
    $zip.Dispose()
}
"$out ($($names.Count) files)"
