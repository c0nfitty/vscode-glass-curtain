param([string]$Root = "$env:LOCALAPPDATA\Programs\Microsoft VS Code")

$files = Get-ChildItem $Root -Recurse -Filter *.js -ErrorAction SilentlyContinue |
  Where-Object FullName -match 'resources\\app\\out\\[^\\]+\.js$' |
  Select-String -Pattern 'experimentalDarkMode' -List |
  Select-Object -ExpandProperty Path

if (-not $files) { "experimentalDarkMode not found under $Root. Nothing changed."; return }

foreach ($f in $files) {
    $t = [IO.File]::ReadAllText($f)
    if ($t.Contains('transparent:true,experimentalDarkMode')) { "Already patched: $f"; continue }
    Copy-Item $f "$f.bak" -Force
    $n = ([regex]::Matches($t, 'experimentalDarkMode')).Count
    [IO.File]::WriteAllText($f, $t.Replace('experimentalDarkMode', 'frame:false,transparent:true,experimentalDarkMode'))
    "Patched $n spot(s): $f"
}