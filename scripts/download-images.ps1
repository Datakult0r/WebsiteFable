# Download all photography to assets/img so the site is self-contained
$root = Split-Path -Parent $PSScriptRoot
$dir = Join-Path $root 'assets\img'
New-Item -ItemType Directory -Force $dir | Out-Null

$imgs = [ordered]@{
  'home-hero'            = 'photo-1522071820081-009f0129c71c';
  'home-video'           = 'photo-1552664730-d307ca884978';
  'solutions-hero'       = 'photo-1531482615713-2afd69097998';
  'solutions-custom'     = 'photo-1581092918056-0c4c3acd3789';
  'booking-side'         = 'photo-1543269865-cbf427effbad';
  'cohort-hero'          = 'photo-1542744173-8e7e53415bb0';
  'about-team'           = 'photo-1522202176988-66273c2fd55f';
  'gastronomy-card'      = 'photo-1551218808-94e220e084d2';
  'gastronomy-hero'      = 'photo-1521017432531-fbd92d768814';
  'gastronomy-video'     = 'photo-1556740738-b6a63e27c4df';
  'gastronomy-feature'   = 'photo-1542838132-92c53300491e';
  'realestate-card'      = 'photo-1560518883-ce09059eeffa';
  'realestate-hero'      = 'photo-1560520653-9e0e4c89eb11';
  'realestate-video'     = 'photo-1600585154340-be6161a56a0c';
  'realestate-feature'   = 'photo-1560448204-e02f11c3d0e2';
  'hospitality-card'     = 'photo-1563911302283-d2bc129e7570';
  'hospitality-hero'     = 'photo-1590490360182-c33d57733427';
  'hospitality-video'    = 'photo-1551882547-ff40c63fe5fa';
  'hospitality-feature'  = 'photo-1578683010236-d716f9a3f461';
  'agriculture-card'     = 'photo-1625246333195-78d9c38ad449';
  'agriculture-hero'     = 'photo-1500937386664-56d1dfef3854';
  'agriculture-video'    = 'photo-1574943320219-553eb213f72d';
  'agriculture-feature'  = 'photo-1530836369250-ef72a3f5cda8';
  'manufacturing-card'   = 'photo-1581091226825-a6a2a5aee158';
  'manufacturing-hero'   = 'photo-1565043666747-69f6646db940';
  'manufacturing-video'  = 'photo-1504328345606-18bbc8c9d7d1';
  'manufacturing-feature'= 'photo-1581092160562-40aa08e78837';
  'professional-card'    = 'photo-1556761175-5973dc0f32e7';
  'professional-hero'    = 'photo-1521791136064-7986c2920216';
  'professional-video'   = 'photo-1454165804606-c3d57bc86b40';
  'professional-feature' = 'photo-1589829545856-d10d557cf95f'
}

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$failed = @()
foreach ($name in $imgs.Keys) {
  $url = 'https://images.unsplash.com/' + $imgs[$name] + '?auto=format&fit=crop&w=1200&q=75'
  $out = Join-Path $dir ($name + '.jpg')
  try {
    Invoke-WebRequest -Uri $url -OutFile $out -UseBasicParsing -TimeoutSec 30 -ErrorAction Stop
    $kb = [math]::Round((Get-Item $out).Length / 1KB)
    Write-Output ("ok: " + $name + " (" + $kb + " KB)")
  } catch {
    $failed += $name
    Write-Output ("FAILED: " + $name)
  }
}

# substitute failures with a sibling image from the same industry
foreach ($f in $failed) {
  $prefix = $f.Split('-')[0]
  $sub = Get-ChildItem $dir -Filter ($prefix + '-*.jpg') | Select-Object -First 1
  if (-not $sub) { $sub = Get-ChildItem $dir -Filter 'home-hero.jpg' | Select-Object -First 1 }
  if ($sub) { Copy-Item $sub.FullName (Join-Path $dir ($f + '.jpg')) -Force; Write-Output ("substituted: " + $f + " <- " + $sub.Name) }
}
Write-Output ("total files: " + (Get-ChildItem $dir -Filter *.jpg).Count)