$f = "$env:LOCALAPPDATA\Programs\Kiro\resources\app\out\mainImpl.js"
$t = [IO.File]::ReadAllText($f)

if ($t.Contains('transparent:true,experimentalDarkMode')) {
    'Already patched.'
} elseif (-not $t.Contains('experimentalDarkMode')) {
    'experimentalDarkMode not found - the update moved it again. Nothing changed.'
} else {
    Copy-Item $f "$f.bak" -Force   # fresh backup of THIS version
    $n = ([regex]::Matches($t, 'experimentalDarkMode')).Count
    [IO.File]::WriteAllText($f, $t.Replace('experimentalDarkMode', 'frame:false,transparent:true,experimentalDarkMode'))
    "Patched $n spot(s). Backup saved."
}