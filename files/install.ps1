# Puts AC OS2 on a Rabbit R1, from a Windows PC. Start it with install-windows.bat.
$ErrorActionPreference = 'Continue'; $ProgressPreference = 'SilentlyContinue'; $here = $PSScriptRoot; Set-Location -LiteralPath $here; [Environment]::CurrentDirectory = $here
$win = $env:OS -eq 'Windows_NT'; $exe = if ($win) { '.exe' } else { '' }; $test = $env:ACOS_TEST
$work = [IO.Path]::GetFullPath((Join-Path $here '../downloads')); foreach ($d in $work, "$work/apps", "$work/voice") { [void][IO.Directory]::CreateDirectory($d) }
$log = "$work/log.txt"; $final = '0bdcc8d1cf8f4cacd83851292a76a47e24666b531011e346c1e77631d4a2c029'; $sys = "$work/acos2-system.img"
function Note($t) { Add-Content -LiteralPath $log -Value "$t" }
function Say($t, $c = 'Gray') { Write-Host $t -ForegroundColor $c; Note $t }
function Step($t) { Write-Host ''; Say $t 'White' }
function Ok { Say '  Done.' 'Green' }
function Stop-Here($t) { Write-Host ''; Say $t 'Red'; Write-Host ''; Write-Host "It's safe to run this again: it carries on from where it stopped."; Write-Host 'Stuck? guide\problems.md has the usual fixes. The details are in downloads\log.txt.'; exit 1 }
function Sum($f) { (Get-FileHash -LiteralPath $f -Algorithm SHA256).Hash.ToLower() }
function Fetch($url, $to) { & "curl$exe" -fL --retry 5 --retry-delay 3 -C - --progress-bar -o $to $url; $LASTEXITCODE -eq 0 }
function Get-Whole($url, $sha, $to) {
  if ((Test-Path -LiteralPath $to) -and ((Sum $to) -eq $sha)) { return $true }
  foreach ($i in 1..5) { $got = Fetch $url "$to.part"; if (-not $got) { Start-Sleep 3 }   # what did arrive stays, and the next try goes on from there
    if (-not (Test-Path -LiteralPath "$to.part")) { continue }
    if ((Sum "$to.part") -eq $sha) { Move-Item -LiteralPath "$to.part" $to -Force; return $true }
    if ($got) { Say '  That download came out damaged. Trying again.'; Remove-Item -LiteralPath "$to.part" } }
  return $false }
function Open-Gz($from, $to) { $i = [IO.File]::OpenRead($from); $z = New-Object IO.Compression.GzipStream($i, [IO.Compression.CompressionMode]::Decompress); $o = [IO.File]::Create($to); try { $z.CopyTo($o, 1048576) } finally { $o.Close(); $z.Close(); $i.Close() } }
function Build-System($android, $map, $data, $to) {   # pieces of the original Android, and what's new
  $B = 4096; $buf = New-Object byte[] (1024 * $B); $zero = New-Object byte[] (1024 * $B); $a = [IO.File]::OpenRead($android); $d = [IO.File]::OpenRead($data); $o = New-Object IO.FileStream($to, [IO.FileMode]::Create, [IO.FileAccess]::Write, [IO.FileShare]::None, 1048576)
  try { $ops = [IO.File]::ReadAllLines($map); $all = 0; foreach ($l in $ops) { $all += [int]($l.Split(' ')[-1]) }; $n = 0; $was = -1
    foreach ($l in $ops) { $x = $l.Split(' '); $left = [int]$x[-1]; $n += $left; $src = $null; if ($x[0] -eq 'c') { $src = $a; [void]$a.Seek([int64]$x[1] * $B, [IO.SeekOrigin]::Begin) } elseif ($x[0] -eq 'd') { $src = $d }
      while ($left -gt 0) { $w = [Math]::Min($left, 1024); $bytes = $w * $B; if ($src) { $got = 0; while ($got -lt $bytes) { $r = $src.Read($buf, $got, $bytes - $got); if ($r -le 0) { throw 'a file ended too soon' }; $got += $r }; $o.Write($buf, 0, $bytes) } else { $o.Write($zero, 0, $bytes) }; $left -= $w }
      $p = [Math]::Floor($n * 100 / $all); if ($p -ne $was) { Write-Host -NoNewline "`r  $p%"; $was = $p } } } finally { $o.Close(); $a.Close(); $d.Close() }; Write-Host '' }
Note "--- $(Get-Date) $([Environment]::OSVersion.VersionString)"

Write-Host 'AC OS2 for the Rabbit R1' -ForegroundColor White
Write-Host "`nThis takes about 45 minutes. Most of that is downloading, and you can do something else meanwhile."
Write-Host "`nBefore you start, know that this:"
Write-Host "  - deletes everything that's on the R1 now"
Write-Host '  - takes rabbitOS off it (you can put it back, see guide\go-back.md)'
Write-Host "  - ends the R1's warranty`n"
$name = ''
if (-not $test) { if ((Read-Host 'Type yes and press Enter to go on') -notmatch '^\s*(yes|y)\s*$') { Write-Host 'OK, nothing was changed.'; exit 0 }
  $name = (Read-Host "`nYour first name, so it can say good morning (or just press Enter)") -replace '[^A-Za-z0-9 .-]', ''; if ($name.Length -gt 24) { $name = $name.Substring(0, 24) } }

# ---- 1. Everything it needs -----------------------------------------------------------------------
Step '1 of 5  Downloading'
if (-not (Get-Command "curl$exe" -ErrorAction SilentlyContinue)) { Stop-Here 'This needs Windows 10 or 11 with its updates installed.' }
$free = [Math]::Floor((New-Object IO.DriveInfo([IO.Path]::GetPathRoot($work))).AvailableFreeSpace / 1GB); if ($test) { $free = 99 }
if (-not (Test-Path -LiteralPath $sys) -and $free -lt 10) { Stop-Here "Your computer needs 10 GB of free space, and it has $free GB. Make some room and run this again." }
$fb = "$work/platform-tools/fastboot$exe"; $adb = "$work/platform-tools/adb$exe"
if (-not (Test-Path -LiteralPath $fb)) { Say "  Google's USB tool"; if (-not (Fetch 'https://dl.google.com/android/repository/platform-tools-latest-windows.zip' "$work/tools.zip")) { Stop-Here "Couldn't download Google's USB tool. Is the internet working?" }; Expand-Archive -LiteralPath "$work/tools.zip" -DestinationPath $work -Force; Remove-Item -LiteralPath "$work/tools.zip" }
$links = @{}; foreach ($l in Get-Content -LiteralPath "$here/links.txt") { $x = $l.Split('|'); if ($x.Count -eq 3) { $links[$x[0]] = $x } }
Say '  The latest AC OS2 apps'
Remove-Item -LiteralPath "$work/latest.json" -ErrorAction SilentlyContinue; if (-not (Fetch 'https://raw.githubusercontent.com/potatoguy79/acos2-updates/main/acos2.json' "$work/latest.json")) { Stop-Here "Couldn't reach GitHub. Is the internet working?" }
$apps = @((Get-Content -Raw -LiteralPath "$work/latest.json" | ConvertFrom-Json).apps | Where-Object { $_.package -match '^[\w.]+$' }); if (-not ($apps | Where-Object { $_.package -eq 'os.ac.shell' })) { Stop-Here 'The list of apps came out wrong. Try again in a few minutes.' }
foreach ($p in $apps) { if (-not (Get-Whole $p.url $p.sha256 "$work/apps/$($p.package).apk")) { Stop-Here "Couldn't download $($p.package)." } }
if (-not $env:ACOS_SKIP_VOICE) { Say "  Jarvis's voice (400 MB)"
  foreach ($f in 'duration_predictor', 'text_encoder', 'vector_estimator', 'vocoder') { $l = $links["$f.onnx"]; if (-not (Get-Whole $l[1] $l[2] "$work/voice/$f.onnx")) { Say "  Couldn't download it. Jarvis will use Android's plain voice instead." 'Yellow'; Remove-Item "$work/voice/*" -ErrorAction SilentlyContinue; break } } }
if ((Test-Path -LiteralPath $sys) -and ((Sum $sys) -eq $final)) { Say '  The system is already here' }
else { Say '  Android itself (1.4 GB)'; $l = $links['android.img.gz']; if (-not (Get-Whole $l[1] $l[2] "$work/android.img.gz")) { Stop-Here "Couldn't download Android. SourceForge is sometimes slow; try again in a while." }
  Say '  Putting the system together (a few minutes)'
  try { Open-Gz "$work/android.img.gz" "$work/android.img"; Open-Gz "$here/system.data.gz" "$work/system.data"; Build-System "$work/android.img" "$here/system.map" "$work/system.data" $sys } catch { Note $_; Stop-Here "Couldn't put the system together. Is the disk full?" }
  if ((Sum $sys) -ne $final) { Remove-Item -LiteralPath $sys; Stop-Here "The system didn't come out right, so it won't be used. Run this again." }
  Remove-Item -LiteralPath "$work/android.img", "$work/system.data", "$work/android.img.gz" }
Ok; if ($test -eq 'build') { exit 0 }

# ---- 2. The R1 in its install mode ----------------------------------------------------------------
function Ask($k) { foreach ($l in (& $fb getvar $k 2>&1 | ForEach-Object { "$_" })) { if ($l.StartsWith("${k}:")) { return $l.Substring($k.Length + 1).Trim() } }; '' }
function There { [bool]((& $fb devices 2>$null) -match 'fastboot') }
function Run { & $fb @args 2>&1 | ForEach-Object { "$_" } | ForEach-Object { Write-Host "    $_"; Note $_ }; $script:good = $LASTEXITCODE -eq 0 }
# The R1 has no volume buttons, so you can't hold a key to get its install mode. For about a second after it gets power
# it listens on USB instead: it says READY, and if you answer FASTBOOT, that's where it goes.
function Knock($port) { try { $s = New-Object IO.Ports.SerialPort($port, 115200); $s.ReadTimeout = 3000; $s.WriteTimeout = 1000; $s.Open(); try { $got = ''; while ($got.Length -lt 64 -and $got -notmatch 'READY') { $got += [char]$s.ReadByte() }; if ($got -match 'READY') { $s.Write('FASTBOOT'); Start-Sleep -Milliseconds 300; return $true } } finally { $s.Close() } } catch { Note "${port}: $_" }; $false }
function Get-Mode { if (There) { return }
  Write-Host "`n  Unplug the R1 and turn it off (hold the side button, then choose power off)."; if (-not $test) { [void](Read-Host '  Is it off and unplugged? Press Enter') }
  $before = @([IO.Ports.SerialPort]::GetPortNames()); Write-Host "`n  Now plug the R1 into this computer." -ForegroundColor White; Write-Host "  Waiting for it. It can take a couple of tries: if nothing happens in 30 seconds, unplug it, make sure it's off, and plug it in again."
  $end = (Get-Date).AddMinutes(10); $tried = @(); $look = Get-Date; $hint = (Get-Date).AddMinutes(2)
  while ((Get-Date) -lt $end) { $now = @([IO.Ports.SerialPort]::GetPortNames()); $tried = @($tried | Where-Object { $now -contains $_ }); $before = @($before | Where-Object { $now -contains $_ })
    foreach ($p in $now) { if ($before -contains $p -or $tried -contains $p) { continue }; $tried += $p; if (Knock $p) { Say '  It answered.'; Start-Sleep 3 } }
    if ((Get-Date) -gt $look) { if (There) { break }; $look = (Get-Date).AddSeconds(2) }
    if ((Get-Date) -gt $hint) { Write-Host '  Nothing yet. If you skipped the driver in the guide, that is probably why. guide\problems.md, "It never sees my R1".' -ForegroundColor Yellow; $hint = $end }
    Start-Sleep -Milliseconds 40 }
  if (-not (There)) { Stop-Here "The R1 didn't answer. Look at ""It never sees my R1"" in guide\problems.md." }
  Say '  Found it. It should say FASTBOOT on its screen.' 'Green' }
function Online { [bool]((& $adb devices 2>$null) -match "`tdevice\s*$") }
function Installed { if (-not (Online)) { return $false }; $x = & $adb shell ls /system/product/priv-app/ACShell/ACShell.apk 2>$null; "$x" -match '^/system/product/priv-app/ACShell/ACShell.apk' }
function Wait-For($what, $seconds, $every = 2) { $end = (Get-Date).AddSeconds($seconds); while ((Get-Date) -lt $end) { if (& $what) { return $true }; Start-Sleep $every }; $false }

[void](& $adb start-server 2>&1)
if (Installed) { Step "2 to 4  AC OS2's system is already on this R1, so I'll go straight to the apps" }
else {
  Step '2 of 5  Connecting to the R1'; Get-Mode
  if (@((& $fb devices 2>$null) -match 'fastboot').Count -ne 1) { Stop-Here "There's more than one device plugged in. Unplug everything but the R1." }
  if ((Ask 'is-userspace') -eq 'yes') { Run reboot bootloader; Start-Sleep 8; Get-Mode }
  $prod = Ask 'product'; Note "product $prod, slot $(Ask 'current-slot'), unlocked $(Ask 'unlocked'), $(Ask 'version-bootloader')"
  if ($prod -notmatch 'k65|r1') { Say "  This says it's a '$prod', which doesn't sound like a Rabbit R1." 'Yellow'; if ((Read-Host '  Type yes only if it really is an R1') -ne 'yes') { Stop-Here 'Stopped. Nothing was changed.' } }

  # ---- 3. Unlocking -------------------------------------------------------------------------------
  Step '3 of 5  Unlocking'
  if ((Ask 'unlocked') -ne 'yes') {
    $can = ((& $fb flashing get_unlock_ability 2>&1 | ForEach-Object { "$_" }) -join "`n"); Note $can
    if ($can -match 'unlock_ability\s*[:=]\s*0\b') { Stop-Here 'Rabbit hasn''t allowed this R1 to be unlocked yet. Go back to step 1 of the guide ("Ask Rabbit to unlock it"), leave the R1 on and on Wi-Fi for a few minutes, then run this again.' }
    Write-Host "  From here on, what's on the R1 is deleted."; if (-not $test -and (Read-Host '  Type yes to unlock it') -ne 'yes') { Stop-Here 'Stopped. Nothing was changed.' }
    Write-Host '  Look at the R1. If it asks something, press the side button to say yes.'
    Run flashing unlock; $gone = 0; foreach ($i in 1..60) { if (There) { $gone = 0; if ((Ask 'unlocked') -eq 'yes') { break } } else { $gone++; if ($gone -ge 6) { break } }; Start-Sleep 2 }
    if (-not (There)) { Write-Host "  The R1 restarted. That's normal."; Get-Mode }
    if ((Ask 'unlocked') -ne 'yes') { Stop-Here "It's still locked. Run this again, and watch the R1's screen for a question." } }
  Ok

  # ---- 4. The system ------------------------------------------------------------------------------
  Step '4 of 5  Installing (about 10 minutes, leave it plugged in)'
  $slot = (Ask 'current-slot').TrimStart('_'); if ($slot -notin 'a', 'b') { Stop-Here "The R1 didn't say which half of its storage it uses ('$slot'), so nothing was written." }
  if ((Ask 'snapshot-update-status') -match 'merging') { Stop-Here 'rabbitOS is still finishing an update, so nothing was written. Look at "An update is in the way" in guide\problems.md.' }
  Run --disable-verity --disable-verification flash vbmeta "$here/vbmeta.img"; if (-not $good) { Stop-Here "Couldn't write to the R1. Nothing important has changed yet; try another cable or USB port and run this again." }
  Run erase userdata; Run erase md_udc
  Run reboot fastboot; Start-Sleep 5
  if (-not (Wait-For { (There) -and ((Ask 'is-userspace') -eq 'yes') } 60)) { Say "  Windows doesn't know what the R1 is right now. Look at ""Windows stops at 4 of 5"" in guide\problems.md. I'll keep waiting while you fix it." 'Yellow'
    if (-not (Wait-For { (There) -and ((Ask 'is-userspace') -eq 'yes') } 1200)) { Stop-Here "The R1 didn't get to the next part. Run this again." } }
  $snap = Ask 'snapshot-update-status'
  if ($snap -eq 'snapshotted') { Run snapshot-update cancel; if (-not $good) { Stop-Here 'A rabbitOS update is in the way. Look at "An update is in the way" in guide\problems.md.' } } elseif ($snap -and $snap -ne 'none') { Stop-Here 'rabbitOS is still finishing an update. Look at "An update is in the way" in guide\problems.md.' }
  foreach ($p in 'system', 'vendor', 'product') { foreach ($s in 'a', 'b') { if ((Ask "is-logical:${p}_$s-cow") -eq 'yes') { Run delete-logical-partition "${p}_$s-cow" } } }
  Run -S 100M flash "system_$slot" $sys
  if (-not $good) { if (((Get-Content -LiteralPath $log -Tail 12) -join ' ') -notmatch 'space|resize') { Stop-Here 'Writing the system failed. Try another cable or USB port, then run this again.' }
    # The other half's copy of rabbitOS is only there for its updates.
    $o = if ($slot -eq 'b') { 'a' } else { 'b' }; Say '  Making room'; foreach ($p in 'system', 'product') { if ((Ask "is-logical:${p}_$o") -eq 'yes') { Run delete-logical-partition "${p}_$o" } }
    Run -S 100M flash "system_$slot" $sys; if (-not $good) { Stop-Here 'Writing the system failed. Look at guide\problems.md.' } }
  Run reboot; Ok }

# ---- 5. The apps -----------------------------------------------------------------------------------
Step '5 of 5  The first start'
if (-not (Online)) { Write-Host "  The first start takes 3 to 6 minutes. A warning that it's unlocked, and then a long wait, is normal."; Write-Host "  You may see Android's welcome screens. Leave them alone, they go away by themselves."
  if (-not (Wait-For { Online } 720)) { Write-Host '  Still waiting. If the R1 is on and showing Android, unplug it and plug it back in.'; if (-not (Wait-For { Online } 900)) { Stop-Here "The R1 didn't come back. If it's stuck on the unlocked warning, look at ""It won't start"" in guide\problems.md." } } }
[void](Wait-For { "$(& $adb shell getprop sys.boot_completed 2>$null)".Trim() -eq '1' } 300); Start-Sleep 8
Say '  Installing the apps'
foreach ($p in @($apps | Where-Object { $_.package -eq 'os.ac.shell' }) + @($apps | Where-Object { $_.package -ne 'os.ac.shell' })) { Say "    $($p.package)"; $done = $false
  foreach ($i in 1..2) { $x = (& $adb install -r -g "$work/apps/$($p.package).apk" 2>&1 | ForEach-Object { "$_" }) -join ' '; Note $x; if ($LASTEXITCODE -eq 0) { $done = $true; break }; Start-Sleep 5 }; if (-not $done) { Stop-Here "Couldn't install $($p.package)." } }
Say '  Teaching Jarvis to hear and speak'
$d = '/sdcard/Android/data/os.ac.shell/files'; & $adb shell mkdir -p "$d/stt" "$d/voice"
function Push($f, $to) { $x = (& $adb push $f $to 2>&1 | ForEach-Object { "$_" }) -join ' '; Note $x; if ($LASTEXITCODE -ne 0) { Say "    $(Split-Path $f -Leaf) didn't copy" 'Yellow' } }
foreach ($f in 'encoder.onnx', 'decoder.onnx', 'joiner.onnx', 'tokens.txt') { Push "$here/jarvis/$f" "$d/stt/" }
if (Test-Path -LiteralPath "$work/voice/vocoder.onnx") { foreach ($f in Get-ChildItem "$work/voice/*.onnx") { Push $f.FullName "$d/voice/" }; foreach ($f in 'indexer.bin', 'voice_M2.bin', 'meta.json') { Push "$here/jarvis/$f" "$d/voice/" } }
Say '  Setting it up'
Note (& $adb root 2>&1); Start-Sleep 3; [void](Wait-For { Online } 30)
Push "$here/on-r1.sh" '/data/local/tmp/'; $x = (& $adb shell "sh /data/local/tmp/on-r1.sh '$name'" 2>&1 | ForEach-Object { "$_" }) -join ' '; Note $x; if ($x -notmatch 'ready') { Stop-Here "Setting it up didn't finish. Run this again." }
& $adb reboot; Write-Host '  One more restart'; Start-Sleep 20; [void](Wait-For { (Online) -and ("$(& $adb shell getprop sys.boot_completed 2>$null)".Trim() -eq '1') } 240); Start-Sleep 5
Note (& $adb shell 'settings put global adb_enabled 0' 2>&1)   # USB commands off again, so a stranger's computer can't use them
Write-Host "`nThat's it. Your R1 has AC OS2." -ForegroundColor Green
Write-Host "`nYou can unplug it. Swipe down from the top for the controls, and join your Wi-Fi in Settings."
Write-Host 'Updates come over Wi-Fi from now on: Settings, then Software update.'
Write-Host 'The "downloads" folder next to this isn''t needed anymore.'
