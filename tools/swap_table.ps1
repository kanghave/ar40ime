# Swap array40.txt in System32 and SysWOW64 without rebooting.
# Old file is renamed (not deleted) so that processes still mapping it are unaffected;
# a new copy is placed at the original path. Locked leftovers are reported, not forced.
param([Parameter(Mandatory=$true)][string]$Src)

$ErrorActionPreference = 'Stop'
function Say($m) { Write-Host $m }

if (-not (Test-Path -LiteralPath $Src)) { throw "source not found: $Src" }
$srcHash = (Get-FileHash -LiteralPath $Src -Algorithm SHA256).Hash.ToUpper()
Say "source sha256 = $srcHash"

foreach ($dst in @("$env:SystemRoot\SysWOW64\array40.txt", "$env:SystemRoot\System32\array40.txt")) {
    $dir = Split-Path $dst -Parent
    if (-not (Test-Path -LiteralPath $dst)) {
        Copy-Item -LiteralPath $Src -Destination $dst -Force
        Say "copied (new): $dst"
        continue
    }
    $oldHash = (Get-FileHash -LiteralPath $dst -Algorithm SHA256).Hash.ToUpper()
    if ($oldHash -eq $srcHash) { Say "already current: $dst"; continue }

    $stamp = Get-Date -Format 'yyyyMMdd_HHmmss'
    $bak = "$dst.bak_$stamp"
    [IO.File]::Move($dst, $bak)
    Say "renamed old -> $(Split-Path $bak -Leaf)"

    Copy-Item -LiteralPath $Src -Destination $dst -Force
    icacls $dst /inheritance:r /grant:r '*S-1-5-18:(F)' '*S-1-5-32-544:(F)' '*S-1-5-32-545:(RX)' '*S-1-15-2-1:(RX)' '*S-1-15-2-2:(RX)' '*S-1-5-12:(RX)' | Out-Null
    Say "new sha256 = $((Get-FileHash -LiteralPath $dst -Algorithm SHA256).Hash.ToUpper())"

    Get-ChildItem -LiteralPath $dir -Filter 'array40.txt.bak*' -ErrorAction SilentlyContinue | ForEach-Object {
        try { Remove-Item -LiteralPath $_.FullName -Force -ErrorAction Stop; Say "removed $($_.Name)" }
        catch { Say "kept (file still mapped) $($_.Name)" }
    }
}
Say 'table swap done.'
