$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$name = "dunes-linux-26.04-build13-amd64.iso"
$out = Join-Path $here $name
$o = [System.IO.File]::Create($out)
foreach ($i in 0..2) { $p = Join-Path $here "$name.part$i"; $s = [System.IO.File]::OpenRead($p); $s.CopyTo($o); $s.Close() }
$o.Close()
$h = (Get-FileHash $out -Algorithm SHA256).Hash.ToLower()
if ($h -eq "cb3eebe488d75fe6afa7c368272ec4046269a058acdbae61dba6499441ddaa0a") { Write-Host "Done: $name is complete. You can delete the .part files." }
else { Write-Host "The ISO doesn't match. One of the parts didn't download fully: download it again." }
Read-Host "Press Enter to close"
