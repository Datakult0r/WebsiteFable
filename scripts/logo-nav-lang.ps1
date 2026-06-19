# New logo mark (filled gradient squircle + white C-node), About in navbar, FR translate button
$root = Split-Path -Parent $PSScriptRoot
$enc = New-Object System.Text.UTF8Encoding($true)

$langBtn = '<li><button class="lang-btn" type="button" title="Traduire en fran&#231;ais" aria-label="Traduire en fran&#231;ais"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3a14 14 0 0 1 0 18M12 3a14 14 0 0 0 0 18"/></svg><span>FR</span></button></li>'
$langBtn = $langBtn.Replace('&#231;', [string][char]0x00E7)

$map = [ordered]@{
  # ---------- logo: outline arrow -> filled squircle with white C-node ----------
  '<rect width="64" height="64" rx="15" fill="url(#lg-logo)" opacity="0.16"/>' = '<rect width="64" height="64" rx="16" fill="url(#lg-logo)"/>';
  '<rect x="2" y="2" width="60" height="60" rx="13" fill="none" stroke="url(#lg-logo)" stroke-width="2.5"/>' = '';
  '<path d="M16 42 L26 32 L34 38 L47 23" stroke="url(#lg-logo)" stroke-width="6" fill="none" stroke-linecap="round" stroke-linejoin="round"/><path d="M39 22 L48 22 L48 31" stroke="url(#lg-logo)" stroke-width="6" fill="none" stroke-linecap="round" stroke-linejoin="round"/>' = '<path d="M42 20.5 A15 15 0 1 0 42 43.5" fill="none" stroke="#ffffff" stroke-width="7" stroke-linecap="round"/>';
  '<circle cx="16" cy="42" r="3.4" fill="#4f46e5"/>' = '<circle cx="44.5" cy="32" r="4.6" fill="#ffffff"/>';
  # footer solid-color logo
  '<rect x="2" y="2" width="60" height="60" rx="13" fill="none" stroke="#4f46e5" stroke-width="3"/><path d="M16 42 L26 32 L34 38 L47 23" stroke="#4f46e5" stroke-width="6" fill="none" stroke-linecap="round" stroke-linejoin="round"/><path d="M39 22 L48 22 L48 31" stroke="#4f46e5" stroke-width="6" fill="none" stroke-linecap="round" stroke-linejoin="round"/>' = '<rect width="64" height="64" rx="16" fill="#4f46e5"/><path d="M42 20.5 A15 15 0 1 0 42 43.5" fill="none" stroke="#ffffff" stroke-width="7" stroke-linecap="round"/><circle cx="44.5" cy="32" r="4.6" fill="#ffffff"/>';
  # auth-page logo
  '<rect x="2" y="2" width="60" height="60" rx="13" fill="none" stroke="url(#lg-auth)" stroke-width="3"/>' = '<rect width="64" height="64" rx="16" fill="url(#lg-auth)"/>';
  '<path d="M16 42 L26 32 L34 38 L47 23" stroke="url(#lg-auth)" stroke-width="6" fill="none" stroke-linecap="round" stroke-linejoin="round"/><path d="M39 22 L48 22 L48 31" stroke="url(#lg-auth)" stroke-width="6" fill="none" stroke-linecap="round" stroke-linejoin="round"/>' = '<path d="M42 20.5 A15 15 0 1 0 42 43.5" fill="none" stroke="#ffffff" stroke-width="7" stroke-linecap="round"/><circle cx="44.5" cy="32" r="4.6" fill="#ffffff"/>';
  # favicon
  '<rect width="64" height="64" rx="14" fill="%23f8f9fb"/><path d="M14 44 L26 31 L35 38 L50 20" stroke="%234f46e5" stroke-width="7" fill="none" stroke-linecap="round" stroke-linejoin="round"/>' = '<rect width="64" height="64" rx="16" fill="%234f46e5"/><path d="M42 20.5 A15 15 0 1 0 42 43.5" fill="none" stroke="%23ffffff" stroke-width="8" stroke-linecap="round"/><circle cx="44.5" cy="32" r="5" fill="%23ffffff"/>'
}

$files = Get-ChildItem -Path $root -Filter *.html -Recurse | Where-Object { $_.FullName -notmatch '\\\.claude\\' }
foreach ($f in $files) {
  $t = [System.IO.File]::ReadAllText($f.FullName)
  $isInd = $f.DirectoryName -match 'industries$'
  $pre = ''
  if ($isInd) { $pre = '../' }

  foreach ($k in $map.Keys) { $t = $t.Replace($k, $map[$k]) }

  # About in the navbar (after Solutions), once per page
  if ($t -notmatch 'nav-links[\s\S]*?about\.html') {
    $t = $t.Replace('<li><a href="' + $pre + 'solutions.html" class="active">Solutions</a></li>',
                    '<li><a href="' + $pre + 'solutions.html" class="active">Solutions</a></li>
      <li><a href="' + $pre + 'about.html">About</a></li>')
    $t = $t.Replace('<li><a href="' + $pre + 'solutions.html">Solutions</a></li>',
                    '<li><a href="' + $pre + 'solutions.html">Solutions</a></li>
      <li><a href="' + $pre + 'about.html">About</a></li>')
  }

  # FR translate button as the last (top-right) nav item
  if ($t -notmatch 'lang-btn') {
    $t = $t.Replace('<li><a href="' + $pre + 'booking.html" class="btn btn-primary">Book a session</a></li>',
                    '<li><a href="' + $pre + 'booking.html" class="btn btn-primary">Book a session</a></li>
      ' + $langBtn)
  }

  $t = $t.Replace('style.css?v=6', 'style.css?v=7').Replace('main.js?v=6', 'main.js?v=7')
  [System.IO.File]::WriteAllText($f.FullName, $t, $enc)
  Write-Output ('done: ' + $f.Name)
}

# mark About as active on its own page
$p = Join-Path $root 'about.html'
$t = [System.IO.File]::ReadAllText($p)
$t = $t.Replace('<li><a href="about.html">About</a></li>', '<li><a href="about.html" class="active">About</a></li>')
[System.IO.File]::WriteAllText($p, $t, $enc)
Write-Output 'about.html nav set active'