# bell.ps1 - the "bell through the window" for Claude Desktop on Windows (OPTIONAL, NOT TESTED in this English form)
#
# Translated from a script in use since 2026-11-25 on one Windows PC. The logic is the same;
# names and messages were translated and the jobs folder became a parameter. Test it on your machine
# with -Windows and -Ring before relying on it.
#
# WHAT IT DOES: runs a long command detached from the console and, when it ends, NOTIFIES the chat
#   open in Claude Desktop: brings the Claude window to the front, types ONE line with the job's
#   signature and presses Enter. The agent stops asking "is it done yet?".
#   Each job gets a 4-character id and a record in <Base>\<id>.json (command, start, end, exit code,
#   duration, log, bell result). The bell is only the call; the truth is in the record and the log.
#
# USAGE:
#   & bell.ps1 -Run -Label suite -Command '"C:\path\suite.cmd"' [-Folder <dir>]
#       -> answers at once "LAUNCHED <id> ..." and the job goes on by itself.
#   & bell.ps1 -Status [-MarkSeen] [-All]
#       -> lists the records not yet seen (or all) and, if asked, marks the finished ones as seen.
#   Each -Run opens a WINDOW showing the log as it grows (read-only; closes 60 s after the end).
#       -LogView <file> picks the log to show (e.g. the log the .cmd writes itself); -NoWindow opens none.
#   & bell.ps1 -Watch -Id <id>   -> opens the window of a job already launched.
#   & bell.ps1 -Windows          -> lists the Claude windows (handle and title).
#   & bell.ps1 -Ring [-Line '...'] -> rings the bell alone (test).
#   In any mode: -Hwnd <handle> picks the window; without it, the only window titled "Claude" is used.
#
# WHAT ARRIVES IN THE CHAT: "bell: K7P3 suite finished exit=0 in 11m32s"
#
# SAFEGUARDS: types only if the front window is really Claude's (checked before typing and before
#   Enter); a queue (mutex) so two bells never mix; waits up to 45 s for keyboard and mouse to be
#   idle for 2 s; the line holds only letters, digits and " _.:=-"; does not use the clipboard;
#   gives the focus back to the window that was in front; with Caps Lock on, types the case inverted.
# LIMITS: the chat open in that window must be the right one; if there is a draft in the text box,
#   the bell is typed after it and both are sent together (the script cannot see the box). It takes
#   the focus for about 2 seconds. Windows may refuse to bring the window forward: then the record
#   says GAVE UP and no line arrives (seen in 6 of 22 jobs in one night). Keep a clock reminder as backup.
# RULE: the line never carries an order or an approval. On hearing the bell, the agent reads the record and the log.

[CmdletBinding(DefaultParameterSetName = 'Status')]
param(
  [Parameter(ParameterSetName = 'Run', Mandatory)][switch]$Run,
  [Parameter(ParameterSetName = 'Run', Mandatory)][string]$Label,
  [Parameter(ParameterSetName = 'Run', Mandatory)][string]$Command,
  [Parameter(ParameterSetName = 'Run')][string]$Folder = (Get-Location).Path,
  [Parameter(ParameterSetName = 'Run')][string]$LogView,
  [Parameter(ParameterSetName = 'Run')][switch]$NoWindow,
  [Parameter(ParameterSetName = 'Watch', Mandatory)][switch]$Watch,
  [Parameter(ParameterSetName = 'Work', Mandatory)][switch]$Work,
  [Parameter(ParameterSetName = 'Work', Mandatory)][Parameter(ParameterSetName = 'Watch', Mandatory)][string]$Id,
  [Parameter(ParameterSetName = 'Ring', Mandatory)][switch]$Ring,
  [Parameter(ParameterSetName = 'Ring')][string]$Line = 'bell: test',
  [Parameter(ParameterSetName = 'Status')][switch]$Status,
  [Parameter(ParameterSetName = 'Status')][switch]$MarkSeen,
  [Parameter(ParameterSetName = 'Status')][switch]$All,
  [Parameter(ParameterSetName = 'Windows', Mandatory)][switch]$Windows,
  [long]$Hwnd = 0,
  [string]$Title = 'Claude',
  [string]$Base = (Join-Path $PSScriptRoot 'jobs')
)

$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath $Base)) { New-Item -ItemType Directory -Path $Base -Force | Out-Null }
$MainLog = Join-Path $Base 'bell.log'

if (-not ('BellW' -as [type])) {
  Add-Type -TypeDefinition @'
using System; using System.Text; using System.Collections.Generic; using System.Runtime.InteropServices;
public class BellW {
  public delegate bool EnumProc(IntPtr h, IntPtr l);
  [DllImport("user32.dll")] static extern bool EnumWindows(EnumProc f, IntPtr l);
  [DllImport("user32.dll")] static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll")] static extern bool SetForegroundWindow(IntPtr h);
  [DllImport("user32.dll")] static extern bool BringWindowToTop(IntPtr h);
  [DllImport("user32.dll")] static extern bool ShowWindow(IntPtr h, int n);
  [DllImport("user32.dll")] static extern bool IsIconic(IntPtr h);
  [DllImport("user32.dll")] static extern bool IsWindow(IntPtr h);
  [DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
  [DllImport("user32.dll")] static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
  [DllImport("user32.dll")] static extern bool AttachThreadInput(uint a, uint b, bool f);
  [DllImport("kernel32.dll")] static extern uint GetCurrentThreadId();
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] static extern int GetWindowText(IntPtr h, StringBuilder s, int n);
  [StructLayout(LayoutKind.Sequential)] struct LII { public uint cb; public uint t; }
  [DllImport("user32.dll")] static extern bool GetLastInputInfo(ref LII l);
  public static bool Exists(IntPtr h) { return IsWindow(h); }
  public static string Title(IntPtr h) { var s = new StringBuilder(512); GetWindowText(h, s, 512); return s.ToString(); }
  public static uint Pid(IntPtr h) { uint p; GetWindowThreadProcessId(h, out p); return p; }
  public static uint IdleMs() { LII l = new LII(); l.cb = (uint)Marshal.SizeOf(typeof(LII)); if (!GetLastInputInfo(ref l)) return 0; return unchecked((uint)Environment.TickCount - l.t); }
  public static bool Front(IntPtr h) {
    if (IsIconic(h)) ShowWindow(h, 9);
    IntPtr f = GetForegroundWindow(); uint p;
    uint tf = GetWindowThreadProcessId(f, out p); uint me = GetCurrentThreadId();
    bool at = false; if (tf != 0 && tf != me) at = AttachThreadInput(me, tf, true);
    BringWindowToTop(h); SetForegroundWindow(h);
    if (at) AttachThreadInput(me, tf, false);
    return GetForegroundWindow() == h;
  }
  public static List<string> Windows() {
    var r = new List<string>();
    EnumWindows((h, l) => { if (!IsWindowVisible(h)) return true; var t = new StringBuilder(512); GetWindowText(h, t, 512); if (t.Length == 0) return true; uint pid; GetWindowThreadProcessId(h, out pid); r.Add(pid + "|" + h.ToInt64() + "|" + t); return true; }, IntPtr.Zero);
    return r;
  }
}
'@
}

function Note([string]$m) { try { [IO.File]::AppendAllText($MainLog, ("{0} {1}`r`n" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $m)) } catch {} }
function Record-Path([string]$i) { Join-Path $Base "$i.json" }
function Record-Read([string]$i) { Get-Content -LiteralPath (Record-Path $i) -Raw -Encoding utf8 | ConvertFrom-Json }
function Record-Save($f) {
  # The script's own record: written to a temp file and moved, so a reader never sees half a file.
  $p = Record-Path $f.id; $t = "$p.tmp"
  [IO.File]::WriteAllText($t, ($f | ConvertTo-Json -Depth 4), (New-Object Text.UTF8Encoding($false)))
  Move-Item -LiteralPath $t -Destination $p -Force
}
function Record-Set($f, [string]$n, $v) { $f | Add-Member -NotePropertyName $n -NotePropertyValue $v -Force }

function Find-Window([long]$h, [string]$tit) {
  $pids = @((Get-Process -Name 'claude' -ErrorAction SilentlyContinue).Id)
  $ws = @([BellW]::Windows() | ForEach-Object { $a = $_.Split('|', 3); [pscustomobject]@{ Pid = [int]$a[0]; Hwnd = [long]$a[1]; Title = $a[2] } } | Where-Object { $pids -contains $_.Pid })
  if ($h -ne 0) {
    $m = @($ws | Where-Object { $_.Hwnd -eq $h })
    if ($m.Count -eq 1) { return $m[0] }
    throw "Window $h is not Claude's or no longer exists."
  }
  $m = @($ws | Where-Object { $_.Title -eq $tit })
  if ($m.Count -eq 1) { return $m[0] }
  throw ("Expected ONE Claude window titled '$tit'; found $($m.Count). Windows: " + (($ws | ForEach-Object { "$($_.Hwnd)='$($_.Title)'" }) -join '; '))
}

function Ring-Bell([long]$h, [string]$tit, [string]$ln) {
  $ln = ($ln -replace '[^A-Za-z0-9 _.:=-]', '').Trim()
  if (-not $ln) { return 'GAVE UP: empty line' }
  Add-Type -AssemblyName System.Windows.Forms
  $mx = New-Object System.Threading.Mutex($false, 'Local\BellClaude')
  $have = $false
  try {
    try { $have = $mx.WaitOne(300000) } catch [System.Threading.AbandonedMutexException] { $have = $true }
    if (-not $have) { return 'GAVE UP: queue busy for 5 minutes' }
    $hp = [IntPtr]$h
    $until = (Get-Date).AddSeconds(45)
    while ([BellW]::IdleMs() -lt 2000 -and (Get-Date) -lt $until) { Start-Sleep -Milliseconds 500 }
    foreach ($i in 1..12) {
      if (-not [BellW]::Exists($hp)) { return 'GAVE UP: the window no longer exists' }
      $t = [BellW]::Title($hp)
      $pn = (Get-Process -Id ([BellW]::Pid($hp)) -ErrorAction SilentlyContinue).ProcessName
      if ($t -ne $tit -or $pn -ne 'claude') { return "GAVE UP: the window changed (title='$t' process='$pn')" }
      $before = [BellW]::GetForegroundWindow()
      if ([BellW]::Front($hp)) {
        Start-Sleep -Milliseconds 600
        if ([BellW]::GetForegroundWindow() -eq $hp) {
          # With Caps Lock on, the line arrived with the case swapped. If it is on, type it already
          # inverted so the line arrives right. The owner's Caps Lock is not touched.
          $typed = $ln
          if ([System.Windows.Forms.Control]::IsKeyLocked([System.Windows.Forms.Keys]::CapsLock)) {
            $typed = -join ($ln.ToCharArray() | ForEach-Object { if ([char]::IsUpper($_)) { [char]::ToLower($_) } elseif ([char]::IsLower($_)) { [char]::ToUpper($_) } else { $_ } })
          }
          [System.Windows.Forms.SendKeys]::SendWait($typed)
          Start-Sleep -Milliseconds 400
          if ([BellW]::GetForegroundWindow() -ne $hp) { return 'GAVE UP: lost the front after typing; the text stayed in the box, not sent' }
          [System.Windows.Forms.SendKeys]::SendWait('{ENTER}')
          Start-Sleep -Milliseconds 1500
          if ($before -ne [IntPtr]::Zero -and $before -ne $hp) { [void][BellW]::Front($before) }
          return ("sent {0} (attempt {1})" -f (Get-Date -Format 'HH:mm:ss'), $i)
        }
      }
      Start-Sleep -Seconds 10
    }
    return 'GAVE UP: Windows did not let the window come to the front (12 attempts)'
  } finally {
    if ($have) { $mx.ReleaseMutex() }
    $mx.Dispose()
  }
}

switch ($PSCmdlet.ParameterSetName) {

  'Windows' {
    $pids = @((Get-Process -Name 'claude' -ErrorAction SilentlyContinue).Id)
    [BellW]::Windows() | Where-Object { $pids -contains [int]($_.Split('|')[0]) } | ForEach-Object { $a = $_.Split('|', 3); "handle=$($a[1]) title='$($a[2])' pid=$($a[0])" }
  }

  'Ring' {
    $w = Find-Window $Hwnd $Title
    $r = Ring-Bell $w.Hwnd $w.Title $Line
    Note "RING alone '$Line' -> $r"
    $r
  }

  'Watch' {
    # The window both can see: shows the job's log as it grows. Read-only; closing it does not stop the job.
    $f = Record-Read $Id
    $target = if ($f.log_view) { [string]$f.log_view } else { [string]$f.log }
    $Host.UI.RawUI.WindowTitle = "Bell - $($f.id) $($f.label) (read-only)"
    Write-Host "Job $($f.id) $($f.label), launched at $($f.start)" -ForegroundColor Cyan
    Write-Host "Command: $($f.command)" -ForegroundColor DarkGray
    Write-Host "Following: $target" -ForegroundColor DarkGray
    Write-Host "This window only shows progress. Minimize or close it: the job does not stop." -ForegroundColor DarkGray
    $script:bellPos = 0L
    $read = {
      try {
        $fs = [IO.File]::Open($target, 'Open', 'Read', 'ReadWrite')
        try {
          if ($fs.Length -lt $script:bellPos) { $script:bellPos = 0 }
          if ($fs.Length -gt $script:bellPos) {
            if ($script:bellPos -eq 0 -and $fs.Length -gt 3000) { $script:bellPos = $fs.Length - 3000 }
            [void]$fs.Seek($script:bellPos, 'Begin')
            $b = New-Object byte[] ($fs.Length - $script:bellPos)
            $n = $fs.Read($b, 0, $b.Length); $script:bellPos += $n
            $tx = [Text.Encoding]::UTF8.GetString($b, 0, $n) -replace "`r(?!`n)", "`n"
            foreach ($l in ($tx -split "`r?`n")) { if ($l.Trim()) { Write-Host $l } }
          }
        } finally { $fs.Dispose() }
      } catch {}
    }
    while ($true) {
      & $read
      $g = $null
      try { $g = Record-Read $Id } catch {}
      if ($g -and $g.state -ne 'running') { Start-Sleep -Seconds 2; & $read; break }
      Start-Sleep -Seconds 2
    }
    Write-Host ""
    Write-Host "FINISHED: $($g.state), exit=$($g.exit), in $($g.duration_s) s. This window closes by itself in 60 seconds." -ForegroundColor Green
    Start-Sleep -Seconds 60
  }

  'Run' {
    $lb = ($Label -replace '[^A-Za-z0-9_.-]', '')
    if ($lb.Length -gt 24) { $lb = $lb.Substring(0, 24) }
    if (-not $lb) { throw 'Empty label (use letters and digits).' }
    if (-not (Test-Path -LiteralPath $Folder)) { throw "Folder does not exist: $Folder" }
    $w = Find-Window $Hwnd $Title
    $abc = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789'
    do { $new = -join (1..4 | ForEach-Object { $abc[(Get-Random -Maximum $abc.Length)] }) } while (Test-Path -LiteralPath (Record-Path $new))
    $f = [pscustomobject][ordered]@{
      id = $new; label = $lb; command = $Command; folder = $Folder
      hwnd = $w.Hwnd; title = $w.Title
      start = (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'); state = 'running'
      end = $null; exit = $null; duration_s = $null
      log = (Join-Path $Base "$new.log"); log_view = $(if ($LogView) { $LogView } else { $null }); line = $null; bell = $null; seen = $false
    }
    Record-Save $f
    $p = Start-Process pwsh -WindowStyle Hidden -PassThru -ArgumentList "-NoProfile -File `"$PSCommandPath`" -Work -Id $new -Base `"$Base`""
    if (-not $NoWindow) { Start-Process pwsh -ArgumentList "-NoProfile -File `"$PSCommandPath`" -Watch -Id $new -Base `"$Base`"" | Out-Null }
    Note "LAUNCHED $new $lb pid=$($p.Id) :: $Command"
    "LAUNCHED $new $lb (pid $($p.Id)) window=$($w.Hwnd) log=$($f.log)"
  }

  'Work' {
    $f = Record-Read $Id
    $t0 = Get-Date; $exit = -1
    try {
      $psi = New-Object System.Diagnostics.ProcessStartInfo
      $psi.FileName = $env:ComSpec
      $psi.Arguments = '/d /s /c "' + $f.command + ' > "' + $f.log + '" 2>&1"'
      $psi.WorkingDirectory = $f.folder
      $psi.UseShellExecute = $false
      $psi.CreateNoWindow = $true
      $pr = [System.Diagnostics.Process]::Start($psi)
      $pr.WaitForExit()
      $exit = $pr.ExitCode
      Record-Set $f 'state' 'finished'
    } catch {
      Record-Set $f 'state' ('did not run: ' + $_.Exception.Message)
    }
    $d = [int]((Get-Date) - $t0).TotalSeconds
    Record-Set $f 'end' (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
    Record-Set $f 'exit' $exit
    Record-Set $f 'duration_s' $d
    $word = if ($f.state -eq 'finished') { 'finished' } else { 'DID-NOT-RUN' }
    $ln = "bell: $($f.id) $($f.label) $word exit=$exit in $([int][Math]::Floor($d / 60))m$('{0:00}' -f ($d % 60))s"
    Record-Set $f 'line' $ln
    Record-Save $f
    $r = Ring-Bell ([long]$f.hwnd) ([string]$f.title) $ln
    Record-Set $f 'bell' $r
    Record-Save $f
    Note "END $($f.id) $($f.label) exit=$exit ${d}s bell=$r"
  }

  default {
    $fs = @(Get-ChildItem -LiteralPath $Base -Filter '*.json' -ErrorAction SilentlyContinue | Sort-Object LastWriteTime | ForEach-Object { Get-Content -LiteralPath $_.FullName -Raw -Encoding utf8 | ConvertFrom-Json })
    if (-not $All) { $fs = @($fs | Where-Object { -not $_.seen }) }
    if ($fs.Count -eq 0) { 'No pending records.' }
    foreach ($f in $fs) {
      "{0} {1} | {2} | exit={3} | {4}s | start={5} | end={6} | bell={7} | log={8}" -f $f.id, $f.label, $f.state, $f.exit, $f.duration_s, $f.start, $f.end, $f.bell, $f.log
      if ($MarkSeen -and $f.state -ne 'running') { Record-Set $f 'seen' $true; Record-Save $f }
    }
  }
}
