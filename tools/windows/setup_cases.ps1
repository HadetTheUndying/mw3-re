# Runs the launcher Setup's cases (docs/launcher.md, The launcher's Setup) on a Windows machine, headless, each
# checked by check_install.ps1 -Breaks. Every Setup here is built with stand-in AppIds, so no real registration is
# read or changed: the "old shared" registration is a stand-in GUID too, installed first by the case that needs it.
# Shortcuts of the names the Setups use (BattleTech, MechWarrior 3, the read-mes) in the Start menu and desktop of
# both modes are saved first and put back at the end, byte for byte, with the install folders made by the cases
# removed; the real MechWarrior 3 Rebuild folder and its registration are compared before and after.
#
#   setup_cases.ps1 -Work <empty scratch folder> -New <package folder: ...\BattleTech-Launcher-<v>-win64\BattleTech>
#                   -Version <v> [-Cases 1,2,...] [-Mw3Setup <MechWarrior 3 alone's Setup (mech3-re) built with
#                   /DStem=MW3-alone /DSharedAppId=<$TS below> /DAloneAppId=<-Mw3AppId>> -Mw3AppId <its stand-in>]
# MechWarrior 3 alone's Setup installs in place in the old alone folder it finds by the old shared key (-Mw3Dir,
# the stand-in 1.8.2 folder unless given).
# Run it from the checkout (tools\windows is found beside it), in an administrator shell (the all-users cases).
param(
  [Parameter(Mandatory = $true)][string]$Work,
  [Parameter(Mandatory = $true)][string]$New,
  [Parameter(Mandatory = $true)][string]$Version,
  [int[]]$Cases = @(1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17),
  [string]$Mw3Setup,
  [string]$Mw3AppId = 'B7E5F003-1A2B-4C3D-8E4F-5A6B7C8D9E03',
  [string]$Mw3Dir,
  [string]$Iscc = 'iscc',
  [string]$AloneIss  # MechWarrior 3 alone 1.8.2's installer.iss, where the checkout has no v1.8.2 tag (mech3-re's)
)
$ErrorActionPreference = 'Stop'
$Here = Split-Path -Parent $MyInvocation.MyCommand.Path
$Repo = Resolve-Path (Join-Path $Here '..\..')
$TL = 'B7E5F001-1A2B-4C3D-8E4F-5A6B7C8D9E01'   # the launcher's AppId, stand-in
$TS = 'B7E5F002-1A2B-4C3D-8E4F-5A6B7C8D9E02'   # the old shared AppId, stand-in
$RealShared = '920C98A6-550D-41A3-839E-540B93B8F40D'
$Uninstall = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall'
$Check = Join-Path $Here 'check_install.ps1'

if (Test-Path $Work) { if (@(Get-ChildItem -Force $Work).Count) { throw "$Work is not empty" } }
New-Item -ItemType Directory -Force $Work | Out-Null
$PF = Join-Path $Work 'pf'                       # stand-in parent of the old installs
$OldDefault = Join-Path $PF 'MechWarrior 3 Rebuild'  # the old default folder's name, never the real one
$Chosen = Join-Path $PF 'Chosen Folder'
if (-not $Mw3Dir) { $Mw3Dir = $OldDefault }
$NewAll = Join-Path $env:ProgramFiles 'BattleTech'
$NewMe = Join-Path $env:LOCALAPPDATA 'Programs\BattleTech'
foreach ($d in $NewAll, $NewMe) { if (Test-Path $d) { throw "$d exists already: these cases install there; move it first" } }
foreach ($g in $TL, $TS) {
  foreach ($k in "HKLM:\$Uninstall\{$g}_is1", "HKCU:\$Uninstall\{$g}_is1") { if (Test-Path $k) { throw "a stand-in registration is left from an earlier run: $k" } }
}

function Log([string]$s) { Write-Host $s; Add-Content -LiteralPath (Join-Path $Work 'cases.log') -Value $s }

# --- The real install, compared at the end -------------------------------------------------------------
function Real-State() {
  $lines = @()
  foreach ($k in "HKLM:\$Uninstall\{$RealShared}_is1", "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\{$RealShared}_is1", "HKCU:\$Uninstall\{$RealShared}_is1") {
    if (Test-Path $k) { $p = Get-ItemProperty $k; $lines += "$k = $($p.'Inno Setup: App Path') $($p.DisplayVersion)" }
  }
  $real = Join-Path $env:ProgramFiles 'MechWarrior 3 Rebuild'
  if (Test-Path $real) {
    $lines += Get-ChildItem -LiteralPath $real -Recurse -File | ForEach-Object { "$($_.FullName) $($_.Length) $($_.LastWriteTimeUtc.Ticks)" }
  }
  return $lines
}
$RealBefore = Real-State

# --- Shortcuts saved, and put back ---------------------------------------------------------------------
$LinkDirs = @{
  'Programs' = [Environment]::GetFolderPath('Programs'); 'CommonPrograms' = [Environment]::GetFolderPath('CommonPrograms')
  'Desktop' = [Environment]::GetFolderPath('DesktopDirectory'); 'CommonDesktop' = [Environment]::GetFolderPath('CommonDesktopDirectory')
  'Pins' = (Join-Path $env:APPDATA 'Microsoft\Internet Explorer\Quick Launch\User Pinned\TaskBar')
}
$LinkNames = @('BattleTech.lnk', 'MechWarrior 3.lnk', 'MechWarrior 3 Rebuild - Read me.lnk', 'BattleTech - Read me.lnk', 'BattleTech setup-cases pin.lnk')
# The family folder's record (every Setup here writes it): saved, and put back after each case.
$RootRecord = Join-Path $env:APPDATA 'BattleTech\battletech-root.txt'
$RootSaved = Join-Path $Work 'saved-root.txt'
$RootHad = Test-Path -LiteralPath $RootRecord
if ($RootHad) { New-Item -ItemType Directory -Force $Work | Out-Null; Copy-Item -LiteralPath $RootRecord $RootSaved; $RootHash = (Get-FileHash -LiteralPath $RootRecord).Hash }
function Restore-Root() {
  if ($RootHad) { Copy-Item -LiteralPath $RootSaved $RootRecord -Force }
  elseif (Test-Path -LiteralPath $RootRecord) { Remove-Item -LiteralPath $RootRecord -Force }
}
$Saved = Join-Path $Work 'saved-links'
$SavedList = @()
foreach ($k in $LinkDirs.Keys) {
  foreach ($n in $LinkNames) {
    $f = Join-Path $LinkDirs[$k] $n
    if (Test-Path -LiteralPath $f) {
      New-Item -ItemType Directory -Force (Join-Path $Saved $k) | Out-Null
      Copy-Item -LiteralPath $f (Join-Path $Saved $k)
      $SavedList += [pscustomobject]@{ Dir = $k; Name = $n; Hash = (Get-FileHash -LiteralPath $f).Hash }
    }
  }
}
Log ("saved {0} shortcuts: {1}" -f $SavedList.Count, (($SavedList | ForEach-Object { "$($_.Dir)\$($_.Name)" }) -join ', '))
function Restore-Links() {
  foreach ($k in $LinkDirs.Keys) {
    foreach ($n in $LinkNames) { $f = Join-Path $LinkDirs[$k] $n; if (Test-Path -LiteralPath $f) { Remove-Item -LiteralPath $f -Force } }
  }
  foreach ($s in $SavedList) { Copy-Item -LiteralPath (Join-Path (Join-Path $Saved $s.Dir) $s.Name) $LinkDirs[$s.Dir] }
}

# --- The Setups ------------------------------------------------------------------------------------------
$Iss = Join-Path $Work 'iss'
New-Item -ItemType Directory -Force $Iss | Out-Null
Copy-Item (Join-Path $Here 'mw3.ico') $Iss
Copy-Item (Join-Path $Here 'installer.iss') (Join-Path $Iss 'new.iss')
# The launcher's Setup before 2.3.0 and MechWarrior 3 alone 1.8.2's, their AppId the stand-in.
function From-Git([string]$ref, [string]$to) {
  $ErrorActionPreference = 'Continue'
  $text = & git -C $Repo show "${ref}:tools/windows/installer.iss"
  $ErrorActionPreference = 'Stop'
  if ($LASTEXITCODE) { throw "git show ${ref} failed" }
  ($text -join "`r`n").Replace($RealShared, $TS) | Set-Content -LiteralPath $to -Encoding UTF8
}
From-Git 'cf38b1c2a' (Join-Path $Iss 'old-launcher.iss')
if ($AloneIss) { (Get-Content -Raw -LiteralPath $AloneIss).Replace($RealShared, $TS) | Set-Content -LiteralPath (Join-Path $Iss 'alone.iss') -Encoding UTF8 }
else { From-Git 'v1.8.2' (Join-Path $Iss 'alone.iss') }

# Package folders: the new one as built; the old launcher's (the same files: a real program for --version);
# 1.2.4's shape (the games beside it); MechWarrior 3 alone's (mw3.exe and its launcher, no mw3pm.exe).
function Dist([string]$name, [string[]]$extra) {
  $d = Join-Path $Work "dist-$name"
  Copy-Item -Recurse $New $d
  foreach ($e in $extra) { Copy-Item (Join-Path $New 'mw3launcher.exe') (Join-Path $d $e) }
  return $d
}
$DistOld = Dist 'old' @()
$Dist124 = Dist '124' @('mw3.exe', 'mw3pm.exe')
$DistAlone = Dist 'alone' @('mw3.exe')
function Build([string]$file, [string]$out, [string[]]$defs) {
  New-Item -ItemType Directory -Force $out | Out-Null
  $a = @('/Qp', "/O$out") + $defs + @((Join-Path $Iss $file))
  $ErrorActionPreference = 'Continue'  # iscc's stderr lines are not failures; its exit code says
  $said = & $Iscc @a 2>&1
  $ErrorActionPreference = 'Stop'
  if ($LASTEXITCODE) { Write-Host "iscc: $((Get-Command $Iscc).Source) $($a -join ' ')"; $said | ForEach-Object { Write-Host $_ }; throw "iscc $file failed ($LASTEXITCODE)" }
  return (Get-ChildItem -LiteralPath $out -Filter *.exe | Select-Object -First 1).FullName
}
$S = Join-Path $Work 'setups'
$SetupNew = Build 'new.iss' "$S\new" @("/DAppVersion=$Version", "/DDist=$New", "/DLauncherAppId=$TL", "/DSharedAppId=$TS")
$SetupFail = Build 'new.iss' "$S\fail" @("/DAppVersion=$Version", "/DDist=$New", "/DLauncherAppId=$TL", "/DSharedAppId=$TS", '/DFailForTest')
$SetupOld = Build 'old-launcher.iss' "$S\old" @('/DAppVersion=2.2.0-stand-in', "/DDist=$DistOld")
$Setup124 = Build 'old-launcher.iss' "$S\old124" @('/DAppVersion=1.2.4-stand-in', "/DDist=$Dist124")
$SetupAlone = Build 'alone.iss' "$S\alone" @('/DAppVersion=1.8.2-stand-in', "/DDist=$DistAlone", '/DStem=MW3-alone')
Log "built: $SetupNew, $SetupFail, $SetupOld, $Setup124, $SetupAlone"

# --- Running and cleaning ----------------------------------------------------------------------------------
$n = 0
function Run-Setup([string]$exe, [string]$mode, [string]$dir) {
  $script:n++
  $log = Join-Path $Work ("setup-{0:D2}.log" -f $script:n)
  $line = "/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /$mode /LOG=`"$log`""
  if (-not $mode) { $line = $line.Replace(' / ', ' ') }  # no mode given: the Setup's own default
  if ($dir) { $line += " /DIR=`"$dir`"" }
  $p = Start-Process -FilePath $exe -ArgumentList $line -Wait -PassThru
  Log "  ran $(Split-Path -Leaf (Split-Path -Parent $exe)) /$mode$(if ($dir) { " /DIR=$dir" }): exit $($p.ExitCode), log $log"
  return [pscustomobject]@{ Code = $p.ExitCode; Log = $log }
}
function Uninstall-All() {
  foreach ($g in @($TL, $TS) + $(if ($Mw3AppId) { @($Mw3AppId) } else { @() })) {
    foreach ($k in "HKLM:\$Uninstall\{$g}_is1", "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\{$g}_is1", "HKCU:\$Uninstall\{$g}_is1") {
      if (-not (Test-Path $k)) { continue }
      $u = ((Get-ItemProperty $k).UninstallString).Trim('"')
      if (Test-Path -LiteralPath $u) { Start-Process -FilePath $u -ArgumentList '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART' -Wait | Out-Null }
      for ($i = 0; $i -lt 120 -and (Test-Path $k); $i++) { Start-Sleep -Milliseconds 500 }
      if (Test-Path $k) { Remove-Item $k -Recurse -Force; Log "  (removed a stuck stand-in key $k)" }
    }
  }
  # Only the folders these cases make.
  foreach ($d in $PF, $NewAll, $NewMe, $(if ($Mw3Dir) { $Mw3Dir })) { if ($d -and (Test-Path -LiteralPath $d)) { Remove-Item -LiteralPath $d -Recurse -Force } }
  Restore-Links
  Restore-Root
}
function Pin-To([string]$exe) {
  New-Item -ItemType Directory -Force $LinkDirs['Pins'] | Out-Null
  $l = (New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path $LinkDirs['Pins'] 'BattleTech setup-cases pin.lnk'))
  $l.TargetPath = $exe; $l.Save()
}
$results = @()
function Expect([string]$name, [string[]]$checkArgs) {
  $a = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $Check, '-LauncherAppId', $TL, '-SharedAppId', $TS, '-Breaks') + $checkArgs
  $ErrorActionPreference = 'Continue'; $out = & powershell @a 2>&1; $ErrorActionPreference = 'Stop'
  $code = $LASTEXITCODE
  $out | ForEach-Object { Log "    $_" }
  $script:results += [pscustomobject]@{ Case = $name; Ok = ($code -eq 0) }
  Log ("  {0}: {1}" -f $name, $(if ($code -eq 0) { 'PASS' } else { 'FAIL' }))
}

try {
  foreach ($c in $Cases) {
    Uninstall-All
    switch ($c) {
      1 { Log 'case 1: all users, nothing before'
          $r = Run-Setup $SetupNew 'ALLUSERS' ''
          Expect '1 all users' @('-Hive', 'HKLM', '-Dir', $NewAll, '-Version', $Version, '-Desktop', '-OldGone', '-Recorded') }
      2 { Log 'case 2: just me, nothing before'
          $r = Run-Setup $SetupNew 'CURRENTUSER' ''
          Expect '2 just me' @('-Hive', 'HKCU', '-Dir', $NewMe, '-Version', $Version, '-Desktop', '-OldGone', '-Recorded') }
      3 { Log 'case 3: just me, then all users (one launcher left)'
          Run-Setup $SetupNew 'CURRENTUSER' '' | Out-Null
          $r = Run-Setup $SetupNew 'ALLUSERS' ''
          Expect '3 mode switch up' @('-Hive', 'HKLM', '-Dir', $NewAll, '-Version', $Version, '-Desktop', '-SetupLog', $r.Log, '-LogText', 'also installed in the other mode') }
      4 { Log 'case 4: all users, then just me (the all-users copy removed through one UAC prompt; none here, the shell is elevated)'
          Run-Setup $SetupNew 'ALLUSERS' '' | Out-Null
          $r = Run-Setup $SetupNew 'CURRENTUSER' ''
          Expect '4 mode switch down' @('-Hive', 'HKCU', '-Dir', $NewMe, '-Version', $Version, '-Desktop', '-SetupLog', $r.Log, '-LogText', 'asking Windows for rights') }
      5 { Log 'case 5: the launcher before 2.3.0, all users, its default folder: moved'
          Run-Setup $SetupOld 'ALLUSERS' $OldDefault | Out-Null
          Pin-To (Join-Path $OldDefault 'mw3launcher.exe')
          $r = Run-Setup $SetupNew 'ALLUSERS' ''
          Expect '5 old launcher moved (all users)' @('-Hive', 'HKLM', '-Dir', $NewAll, '-Version', $Version, '-Desktop', '-OldGone', '-OldDirGone', $OldDefault) }
      6 { Log 'case 6: the launcher before 2.3.0, just me, its default folder: moved'
          Run-Setup $SetupOld 'CURRENTUSER' $OldDefault | Out-Null
          Pin-To (Join-Path $OldDefault 'mw3launcher.exe')
          $r = Run-Setup $SetupNew 'CURRENTUSER' ''
          Expect '6 old launcher moved (just me)' @('-Hive', 'HKCU', '-Dir', $NewMe, '-Version', $Version, '-Desktop', '-OldGone', '-OldDirGone', $OldDefault) }
      7 { Log 'case 7: the launcher before 2.3.0 in a folder the player chose: updated in place'
          Run-Setup $SetupOld 'CURRENTUSER' $Chosen | Out-Null
          $r = Run-Setup $SetupNew 'CURRENTUSER' ''
          Expect '7 old launcher in place' @('-Hive', 'HKCU', '-Dir', $Chosen, '-Version', $Version, '-Desktop', '-OldGone', '-SetupLog', $r.Log, '-LogText', 'registration removed (the same folder)') }
      8 { Log 'case 8: 1.2.4 (the games beside the launcher), just me: moved, the games not carried'
          Run-Setup $Setup124 'CURRENTUSER' $OldDefault | Out-Null
          $r = Run-Setup $SetupNew 'CURRENTUSER' ''
          Expect '8 1.2.4 moved' @('-Hive', 'HKCU', '-Dir', $NewMe, '-Version', $Version, '-Desktop', '-OldGone', '-OldDirGone', $OldDefault) }
      9 { Log 'case 9: MechWarrior 3 alone 1.8.2, just me: handed back to it'
          Run-Setup $SetupAlone 'CURRENTUSER' $OldDefault | Out-Null
          Pin-To (Join-Path $OldDefault 'mw3launcher.exe')
          $r = Run-Setup $SetupNew 'CURRENTUSER' ''
          Expect '9 alone handed back' @('-Hive', 'HKCU', '-Dir', $NewMe, '-Version', $Version, '-Desktop', '-AloneKept', $OldDefault, '-SetupLog', $r.Log, '-LogText', 'alone''s own launcher removed') }
      10 { Log 'case 10: MechWarrior 3 alone 1.8.2, all users, then the launcher just me: no rights, left and logged'
          Run-Setup $SetupAlone 'ALLUSERS' $OldDefault | Out-Null
          $r = Run-Setup $SetupNew 'CURRENTUSER' ''
          Expect '10 alone, no rights' @('-Hive', 'HKCU', '-Dir', $NewMe, '-Version', $Version, '-Desktop', '-SetupLog', $r.Log, '-LogText', 'its launcher left (no administrator rights here)') }
      11 { Log 'case 11: a Setup that fails after its files: the old launcher kept'
          Run-Setup $SetupOld 'ALLUSERS' $OldDefault | Out-Null
          $r = Run-Setup $SetupFail 'ALLUSERS' ''
          Expect '11 failure rolled back' @('-Hive', 'None', '-Failed', '-OldDir', $OldDefault, '-Version', $Version, '-SetupLog', $r.Log, '-LogText', 'FailForTest') }
      12 { if (-not $Mw3Setup) { Log 'case 12: skipped (no -Mw3Setup)'; continue }
          Log 'case 12: the chain, silent: MechWarrior 3 alone 1.8.2, the launcher, then MechWarrior 3''s new Setup'
          Run-Setup $SetupAlone 'CURRENTUSER' $OldDefault | Out-Null
          Run-Setup $SetupNew 'CURRENTUSER' '' | Out-Null
          $r = Run-Setup $Mw3Setup 'CURRENTUSER' ''
          Expect '12 chain' @('-Hive', 'HKCU', '-Dir', $NewMe, '-Version', $Version, '-Desktop', '-OldGone', '-Mw3AppId', $Mw3AppId, '-Mw3Dir', $Mw3Dir) }
      13 { Log 'case 13: the portable zip unpacked (its top folder BattleTech)'
          $pkg = Split-Path -Parent $New  # ...\<name>-<v>-win64, its zip beside it
          $zip = Get-Item -LiteralPath "$pkg.zip"
          $into = Join-Path $PF 'portable'
          New-Item -ItemType Directory -Force $into | Out-Null
          $ErrorActionPreference = 'Continue'; & tar -x -f $zip.FullName -C $into 2>&1 | Out-Null; $ErrorActionPreference = 'Stop'
          Expect '13 portable layout' @('-Hive', 'None', '-Dir', (Join-Path $into 'BattleTech'), '-Version', $Version, '-Portable') }
      16 { Log 'case 16: 2.2.0''s path: the launcher before 2.3.0 for all users, then the new Setup with no mode asked (only for me): the old one removed through the UAC prompt'
          Run-Setup $SetupOld 'ALLUSERS' $OldDefault | Out-Null
          Pin-To (Join-Path $OldDefault 'mw3launcher.exe')
          $r = Run-Setup $SetupNew '' ''
          Expect '16 2.2.0 all users to the family folder' @('-Hive', 'HKCU', '-Dir', $NewMe, '-Version', $Version, '-Desktop', '-OldGone', '-OldDirGone', $OldDefault, '-SetupLog', $r.Log, '-LogText', 'asking Windows for rights') }
      17 { Log 'case 17: the family folder recorded (a non-ASCII path, UTF-8): the Setup goes there by default, and records it again'
          $fam = Join-Path $PF ("F{0}mily {1}n{2}code BattleTech" -f [char]0xE4, [char]0xDC, [char]0xEF)  # PowerShell 5.1 reads this file as ANSI
          New-Item -ItemType Directory -Force (Split-Path -Parent $RootRecord) | Out-Null
          [IO.File]::WriteAllText($RootRecord, "root=$fam`nscope=user`nby=mw3`nat=2026-11-28`n", (New-Object Text.UTF8Encoding $false))
          $r = Run-Setup $SetupNew 'CURRENTUSER' ''
          Expect '17 recorded family folder' @('-Hive', 'HKCU', '-Dir', $fam, '-Version', $Version, '-Desktop', '-Recorded', '-SetupLog', $r.Log, '-LogText', 'the recorded family folder') }
      14 { Log 'case 14: no mode asked: only for me, the default'
          $r = Run-Setup $SetupNew '' ''
          Expect '14 default is just me' @('-Hive', 'HKCU', '-Dir', $NewMe, '-Version', $Version, '-Desktop', '-OldGone') }
      15 { Log 'case 15: the uninstaller leaves the games'' subfolders (and so the folder)'
          Run-Setup $SetupNew 'CURRENTUSER' '' | Out-Null
          $game = Join-Path $NewMe 'MechWarrior 3'
          New-Item -ItemType Directory -Force (Join-Path $game 'install') | Out-Null
          Copy-Item (Join-Path $NewMe 'mw3launcher.exe') (Join-Path $game 'mw3.exe')
          'a game file' | Set-Content (Join-Path $game 'install\MECH3.ZBD')
          $u = ((Get-ItemProperty "HKCU:\$Uninstall\{$TL}_is1").UninstallString).Trim('"')
          Start-Process -FilePath $u -ArgumentList '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART' -Wait | Out-Null
          for ($i = 0; $i -lt 120 -and (Test-Path "HKCU:\$Uninstall\{$TL}_is1"); $i++) { Start-Sleep -Milliseconds 500 }
          $ok = (-not (Test-Path "HKCU:\$Uninstall\{$TL}_is1")) -and -not (Test-Path (Join-Path $NewMe 'mw3launcher.exe')) -and
                (Test-Path (Join-Path $game 'mw3.exe')) -and (Test-Path (Join-Path $game 'install\MECH3.ZBD'))
          # The break: the same test on the launcher's own file, which the uninstaller did remove.
          $broken = Test-Path (Join-Path $NewMe 'mw3launcher.exe')
          Log "    launcher removed, game subfolder kept: $ok; break (the launcher's exe still there) caught: $(-not $broken)"
          $script:results += [pscustomobject]@{ Case = '15 uninstall keeps games'; Ok = ($ok -and -not $broken) }
          Log ("  15 uninstall keeps games: {0}" -f $(if ($ok -and -not $broken) { 'PASS' } else { 'FAIL' })) }
    }
  }
} finally {
  Uninstall-All
  $bad = @()
  foreach ($s in $SavedList) {
    $f = Join-Path $LinkDirs[$s.Dir] $s.Name
    if (-not (Test-Path -LiteralPath $f) -or (Get-FileHash -LiteralPath $f).Hash -ne $s.Hash) { $bad += "$($s.Dir)\$($s.Name)" }
  }
  if ($RootHad -and (Get-FileHash -LiteralPath $RootRecord).Hash -ne $RootHash) { $bad += 'battletech-root.txt' }
  if (-not $RootHad -and (Test-Path -LiteralPath $RootRecord)) { $bad += 'battletech-root.txt (left behind)' }
  if ($bad.Count) { Log "SHORTCUTS NOT PUT BACK: $($bad -join ', ') (copies in $Saved)" } else { Log "shortcuts put back: $($SavedList.Count), byte for byte" }
  $RealAfter = Real-State
  if (Compare-Object @($RealBefore) @($RealAfter)) { Log 'THE REAL INSTALL CHANGED:'; Compare-Object @($RealBefore) @($RealAfter) | ForEach-Object { Log "  $($_.SideIndicator) $($_.InputObject)" } }
  else { Log "the real install unchanged ($($RealBefore.Count) lines)" }
}
$failed = @($results | Where-Object { -not $_.Ok })
Log ("{0} cases, {1} failed{2}" -f $results.Count, $failed.Count, $(if ($failed.Count) { ': ' + (($failed | ForEach-Object { $_.Case }) -join ', ') } else { '' }))
if ($failed.Count -or $bad.Count) { exit 1 }
exit 0
