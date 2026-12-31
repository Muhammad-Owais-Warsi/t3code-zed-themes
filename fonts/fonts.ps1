# Installs or removes IBM Plex Sans and Lilex for the current Windows user only.
#   powershell -ExecutionPolicy Bypass -File fonts.ps1            (install)
#   powershell -ExecutionPolicy Bypass -File fonts.ps1 -Remove    (remove)
param([switch]$Remove)
$ErrorActionPreference = 'Stop'

$fonts = [ordered]@{
  'IBMPlexSans-Regular.ttf'        = 'IBM Plex Sans (TrueType)'
  'IBMPlexSans-Italic.ttf'         = 'IBM Plex Sans Italic (TrueType)'
  'IBMPlexSans-SemiBold.ttf'       = 'IBM Plex Sans SemiBold (TrueType)'
  'IBMPlexSans-SemiBoldItalic.ttf' = 'IBM Plex Sans SemiBold Italic (TrueType)'
  'Lilex-Regular.ttf'              = 'Lilex (TrueType)'
  'Lilex-Italic.ttf'               = 'Lilex Italic (TrueType)'
  'Lilex-Bold.ttf'                 = 'Lilex Bold (TrueType)'
  'Lilex-BoldItalic.ttf'           = 'Lilex Bold Italic (TrueType)'
}
$dir = Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\Fonts'
$key = 'HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts'

Add-Type -Namespace Win -Name Font -MemberDefinition @'
[DllImport("gdi32.dll", CharSet = CharSet.Unicode)] public static extern int AddFontResourceW(string file);
[DllImport("gdi32.dll", CharSet = CharSet.Unicode)] public static extern bool RemoveFontResourceW(string file);
[DllImport("user32.dll")] public static extern IntPtr SendMessageTimeoutW(IntPtr hWnd, uint msg, IntPtr w, IntPtr l, uint flags, uint timeout, out IntPtr result);
'@

New-Item -ItemType Directory -Force $dir | Out-Null
if (-not (Test-Path $key)) { New-Item -Path $key -Force | Out-Null }

foreach ($file in $fonts.Keys) {
  $target = Join-Path $dir $file
  if ($Remove) {
    [void][Win.Font]::RemoveFontResourceW($target)
    Remove-ItemProperty -Path $key -Name $fonts[$file] -ErrorAction SilentlyContinue
    if (Test-Path $target) {
      try { Remove-Item $target -Force } catch { "In use, close apps and run again: $file"; continue }
    }
    "removed $file"
  } else {
    Copy-Item (Join-Path $PSScriptRoot $file) $target -Force
    New-ItemProperty -Path $key -Name $fonts[$file] -Value $target -PropertyType String -Force | Out-Null
    $n = [Win.Font]::AddFontResourceW($target)
    "installed $file (loaded: $n)"
  }
}
# Tell running apps that the font list changed (HWND_BROADCAST, WM_FONTCHANGE).
$r = [IntPtr]::Zero
[void][Win.Font]::SendMessageTimeoutW([IntPtr]0xffff, 0x1D, [IntPtr]::Zero, [IntPtr]::Zero, 2, 1000, [ref]$r)

Add-Type -AssemblyName System.Drawing
$names = (New-Object System.Drawing.Text.InstalledFontCollection).Families.Name
'Windows lists: ' + (($names | Where-Object { $_ -match 'Plex|Lilex' }) -join ', ')
'FONTS_DONE'
