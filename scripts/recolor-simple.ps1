# Simplify palette: sage/terracotta -> single indigo accent; warm creams -> neutral grays
$root = Split-Path -Parent $PSScriptRoot
$enc = New-Object System.Text.UTF8Encoding($true)

$map = [ordered]@{
  # brand accent: sage -> indigo
  '#4f9d7e' = '#4f46e5'; '#74b694' = '#818cf8'; '#3f8268' = '#4338ca';
  '#468f72' = '#6366f1'; '#3e8166' = '#4f46e5'; '#3a7a61' = '#4338ca';
  '#63b393' = '#818cf8'; '#5fb091' = '#818cf8'; '#2f5d4a' = '#3730a3';
  '#b8ecd4' = '#c7d2fe'; '#9cc4ad' = '#a5b4fc';
  # terracotta/clay -> indigo family (gradient second stop & accents)
  '#d2825a' = '#6366f1'; '#c98d66' = '#a5b4fc'; '#c0744f' = '#6366f1'; '#a9603f' = '#4338ca';
  '#cf7e50' = '#6366f1'; '#b86a44' = '#6366f1';
  # warm creams/sands -> neutral grays
  '#faf6ec' = '#f8f9fb'; '#f7f1e4' = '#f4f5f8'; '#f3ecdb' = '#eef0f4'; '#fffdf8' = '#ffffff';
  '#fbf5e9' = '#f7f8fb'; '#f4ecdb' = '#f1f2f6'; '#fdfaf2' = '#ffffff';
  '#e9dcc1' = '#e8eaf0'; '#e7dcc4' = '#eceef3'; '#d9cbac' = '#d7dae2'; '#dccda9' = '#dde0e8';
  '#c9b894' = '#c6cbd6'; '#d2c2a0' = '#d0d4de'; '#d9c8a6' = '#dadde5'; '#c9b48b' = '#c2c7d2';
  '#e6d9bd' = '#e4e7ec'; '#eadfc6' = '#e8eaf0'; '#e8dcc2' = '#e6e8ee'; '#efe5d0' = '#edeff4';
  '#e3d7bf' = '#e6e8ef'; '#e6ddc9' = '#e5e7ee'; '#ece2cb' = '#eaecf2'; '#e2d3b0' = '#dfe2ea';
  '#f2e7cc' = '#eef0f5'; '#e3d4b1' = '#dfe2ea'; '#d4c098' = '#cdd2dd'; '#f7eed8' = '#f3f4f8';
  '#e0d0ab' = '#dbdfe8'; '#c6b28a' = '#b9bfcc'; '#b29c70' = '#a8aebc'; '#d8c7a1' = '#d3d7e0';
  '#c2ad82' = '#b5bbc9'; '#f2e9d4' = '#eef0f5'; '#b8a274' = '#b0b6c3'; '#cfc0a0' = '#ced3dc';
  '#d8c9aa' = '#d6dae2'; '#e0d4ba' = '#dee1e9'; '#d5c6a6' = '#d3d7e0'; '#dccfb2' = '#dadde6';
  # warm shadows / faint text -> neutral
  '#b9a888' = '#aab0bd'; '#b0a081' = '#a5abb8'; '#84714c' = '#9aa0ac';
  '#998b73' = '#8a909b'; '#6f6354' = '#5f6570'; '#b3a78f' = '#aeb4c0';
  '#3b3327' = '#20242b'; '#2f2922' = '#20242b';
  # favicon data-uri
  '%234f9d7e' = '%234f46e5'; '%23faf6ec' = '%23f8f9fb'
}

$files = Get-ChildItem -Path $root -Filter *.html -Recurse | Where-Object { $_.FullName -notmatch '\\\.claude\\' }
foreach ($f in $files) {
  $t = [System.IO.File]::ReadAllText($f.FullName)
  foreach ($k in $map.Keys) { $t = $t.Replace($k, $map[$k]) }
  $t = $t.Replace('style.css?v=4', 'style.css?v=5').Replace('main.js?v=4', 'main.js?v=5')
  [System.IO.File]::WriteAllText($f.FullName, $t, $enc)
  Write-Output ("done: " + $f.Name)
}