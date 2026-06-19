# One-shot retheme: remap SVG palette to warm light colors + rewire booking/login links
$root = Split-Path -Parent $PSScriptRoot

$colorMap = [ordered]@{
  # structure / darks -> creams and warm browns
  '#070d1f' = '#f7f1e4'; '#0b1430' = '#f3ecdb'; '#0d1838' = '#e7dcc4'; '#0e1c3f' = '#fffdf8';
  '#11204a' = '#fbf5e9'; '#142450' = '#d9cbac'; '#16264f' = '#6a5d4a'; '#1b2f63' = '#e9dcc1';
  '#1d3163' = '#eadfc6'; '#1e2a4a' = '#5d5142'; '#22386e' = '#e8dcc2'; '#27314f' = '#564b3e';
  '#27407e' = '#dccda9'; '#2d3a5e' = '#6e6150'; '#33508f' = '#d9c8a6'; '#3a2a4f' = '#6b5a6e';
  '#46325e' = '#7d6a80'; '#3b5aa8' = '#c9b48b'; '#475c8f' = '#6e6555'; '#10131f' = '#2e2620';
  '#04091c' = '#b9a888'; '#020611' = '#b0a081'; '#04121c' = '#2f2922'; '#13234e' = '#c9b894';
  '#1a2c5e' = '#d2c2a0'; '#0f1d42' = '#cfc0a0'; '#162a58' = '#d8c9aa'; '#0a1330' = '#e0d4ba';
  '#101d42' = '#d5c6a6'; '#0e1a3e' = '#dccfb2';
  # accents -> sage / clay / softened
  '#2dd4bf' = '#4f9d7e'; '#5eead4' = '#74b694'; '#25b8a8' = '#468f72'; '#1b9e90' = '#3e8166';
  '#8b7cf6' = '#d2825a'; '#b1a6fb' = '#c98d66'; '#7667dd' = '#c0744f'; '#6354c4' = '#a9603f';
  '#fbbf24' = '#e3a52f'; '#d6a81e' = '#c9941c'; '#b08a18' = '#a87c14'; '#b78a14' = '#a87c14';
  '#fb7185' = '#e07069'; '#fda4af' = '#f0a8a0'; '#fb923c' = '#e08540'; '#38bdf8' = '#5aa7d8';
  # greens (fields)
  '#22c55e' = '#4da45f'; '#34d77a' = '#58b377'; '#16a34a' = '#3f8f4f'; '#14532d' = '#6fa377';
  '#11422a' = '#7fae87'; '#1c5e34' = '#67995f'; '#0d2c1c' = '#5d8a66'; '#123a24' = '#6fa071';
  '#3a4a2a' = '#5d6b3f'; '#46582f' = '#6e7d4a';
  # light text -> dark warm text
  '#e8edfb' = '#3b3327'; '#aab6d8' = '#6f6354'; '#7585ab' = '#998b73'; '#9aa6c8' = '#b3a78f';
  '#e2e6f5' = '#e6ddc9'; '#f5f7ff' = '#fdfaf2'; '#f0f3fc' = '#fffdf8'; '#e2e7f5' = '#ece2cb';
  # favicon data-uri
  '%230b1430' = '%23faf6ec'; '%232dd4bf' = '%234f9d7e'
}

# common copy / link rewires (all pages)
$commonMap = [ordered]@{
  'AI-powered SaaS &amp; PaaS that help people and small-to-mid companies grow and develop faster.' = 'Friendly software that helps people and small businesses grow and develop faster.';
  '>AI SaaS Suite<' = '>Product Suite<';
  '>Growth PaaS<' = '>Growth Platform<';
  '>Custom AI Care<' = '>Custom Care<'
}

# root-level pages (index, solutions)
$rootMap = [ordered]@{
  'href="#contact" class="btn btn-primary">Book a free diagnosis</a>' = 'href="booking.html" class="btn btn-primary">Book a check-up</a>';
  'href="index.html#contact" class="btn btn-primary">Book a free diagnosis</a>' = 'href="booking.html" class="btn btn-primary">Book a check-up</a>';
  'href="#contact" class="btn btn-primary">Get your free AI check-up</a>' = 'href="booking.html" class="btn btn-primary">Get your free check-up</a>';
  'href="mailto:hello@clinicofai.com">Book a free diagnosis</a>' = 'href="booking.html">Book a free check-up</a>';
  'href="#contact">Book a diagnosis</a>' = 'href="booking.html">Book a check-up</a>';
  'href="index.html#contact">Book a diagnosis</a>' = 'href="booking.html">Book a check-up</a>';
  '<li><a href="booking.html" class="btn btn-primary">Book a check-up</a></li>' = '<li><a href="login.html" class="nav-login">Log in</a></li>
      <li><a href="booking.html" class="btn btn-primary">Book a check-up</a></li>'
}

# industry pages (one level deep)
$indMap = [ordered]@{
  'href="../index.html#contact" class="btn btn-primary">Book a free diagnosis</a>' = 'href="../booking.html" class="btn btn-primary">Book a check-up</a>';
  'href="../index.html#contact" class="btn btn-primary">Get your free check-up</a>' = 'href="../booking.html" class="btn btn-primary">Get your free check-up</a>';
  'href="mailto:hello@clinicofai.com">Book a free diagnosis</a>' = 'href="../booking.html">Book a free check-up</a>';
  'href="../index.html#contact">Book a diagnosis</a>' = 'href="../booking.html">Book a check-up</a>';
  '<li><a href="../booking.html" class="btn btn-primary">Book a check-up</a></li>' = '<li><a href="../login.html" class="nav-login">Log in</a></li>
      <li><a href="../booking.html" class="btn btn-primary">Book a check-up</a></li>'
}

$files = Get-ChildItem -Path $root -Filter *.html -Recurse | Where-Object { $_.FullName -notmatch '\\\.claude\\' }
$enc = New-Object System.Text.UTF8Encoding($true)

foreach ($f in $files) {
  $t = [System.IO.File]::ReadAllText($f.FullName)
  foreach ($k in $colorMap.Keys)  { $t = $t.Replace($k, $colorMap[$k]) }
  foreach ($k in $commonMap.Keys) { $t = $t.Replace($k, $commonMap[$k]) }
  if ($f.DirectoryName -match 'industries$') {
    foreach ($k in $indMap.Keys) { $t = $t.Replace($k, $indMap[$k]) }
  } else {
    foreach ($k in $rootMap.Keys) { $t = $t.Replace($k, $rootMap[$k]) }
  }
  [System.IO.File]::WriteAllText($f.FullName, $t, $enc)
  Write-Output ("done: " + $f.Name)
}
