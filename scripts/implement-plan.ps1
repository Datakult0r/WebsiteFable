# Photos everywhere (local), pricing per industry, contact on booking, footers, SEO meta
$root = Split-Path -Parent $PSScriptRoot
$enc = New-Object System.Text.UTF8Encoding($true)
$rxOpt = [System.Text.RegularExpressions.RegexOptions]::Singleline

function ReadF($p) { [System.IO.File]::ReadAllText($p) }
function WriteF($p, $t) { [System.IO.File]::WriteAllText($p, $t, $enc) }
function RxReplaceOnce($text, $pattern, $replacement) {
  $rx = [regex]::new($pattern, $rxOpt)
  return $rx.Replace($text, $replacement.Replace('$', '$$'), 1)
}

# ----------------------------------------------------------------
# 1) point existing Unsplash URLs at the downloaded local files
# ----------------------------------------------------------------
$urlMap = [ordered]@{
  'https://images.unsplash.com/photo-1551218808-94e220e084d2?auto=format&fit=crop&w=1000&q=80' = 'assets/img/gastronomy-card.jpg';
  'https://images.unsplash.com/photo-1560518883-ce09059eeffa?auto=format&fit=crop&w=1000&q=80' = 'assets/img/realestate-card.jpg';
  'https://images.unsplash.com/photo-1563911302283-d2bc129e7570?auto=format&fit=crop&w=1000&q=80' = 'assets/img/hospitality-card.jpg';
  'https://images.unsplash.com/photo-1625246333195-78d9c38ad449?auto=format&fit=crop&w=1000&q=80' = 'assets/img/agriculture-card.jpg';
  'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?auto=format&fit=crop&w=1000&q=80' = 'assets/img/manufacturing-card.jpg';
  'https://images.unsplash.com/photo-1556761175-5973dc0f32e7?auto=format&fit=crop&w=1000&q=80' = 'assets/img/professional-card.jpg';
  'https://images.unsplash.com/photo-1521017432531-fbd92d768814?auto=format&fit=crop&w=1100&q=80' = '../assets/img/gastronomy-hero.jpg';
  'https://images.unsplash.com/photo-1560520653-9e0e4c89eb11?auto=format&fit=crop&w=1100&q=80' = '../assets/img/realestate-hero.jpg';
  'https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=1100&q=80' = '../assets/img/hospitality-hero.jpg';
  'https://images.unsplash.com/photo-1500937386664-56d1dfef3854?auto=format&fit=crop&w=1100&q=80' = '../assets/img/agriculture-hero.jpg';
  'https://images.unsplash.com/photo-1565043666747-69f6646db940?auto=format&fit=crop&w=1100&q=80' = '../assets/img/manufacturing-hero.jpg';
  'https://images.unsplash.com/photo-1521791136064-7986c2920216?auto=format&fit=crop&w=1100&q=80' = '../assets/img/professional-hero.jpg'
}

$files = Get-ChildItem -Path $root -Filter *.html -Recurse | Where-Object { $_.FullName -notmatch '\\\.claude\\' }
foreach ($f in $files) {
  $t = ReadF $f.FullName
  foreach ($k in $urlMap.Keys) { $t = $t.Replace($k, $urlMap[$k]) }
  WriteF $f.FullName $t
}
Write-Output 'local image paths applied'

# ----------------------------------------------------------------
# 2) replace remaining SVG-people scenes with photos
# ----------------------------------------------------------------
# index.html
$p = Join-Path $root 'index.html'
$t = ReadF $p
$t = RxReplaceOnce $t '<div class="hero-art">.*?</svg>\s*</div>' ('<div class="hero-art hero-photo"><img src="assets/img/home-hero.jpg" alt="A small team working together around laptops, smiling" loading="eager" />' +
  '<div class="float-panel fp-tl"><strong>3.2&#215;</strong><span>average growth, year one</span></div>' +
  '<div class="float-panel fp-br"><strong>14 days</strong><span>to first deployment</span></div></div>')
$t = RxReplaceOnce $t '<svg viewBox="0 0 960 420".*?</svg>' '<div class="video-photo"><img src="assets/img/home-video.jpg" alt="A team planning a project around a table" loading="lazy" /></div>'
WriteF $p $t
Write-Output 'done: index.html'

# solutions.html
$p = Join-Path $root 'solutions.html'
$t = ReadF $p
$t = RxReplaceOnce $t '<div class="hero-art">.*?</svg>\s*</div>' ('<div class="hero-art hero-photo"><img src="assets/img/solutions-hero.jpg" alt="Two colleagues sketching a product plan on a whiteboard" loading="eager" />' +
  '<div class="float-panel fp-tl"><strong>3 pillars</strong><span>apps &#183; platform &#183; custom</span></div>' +
  '<div class="float-panel fp-br"><strong>0 lock-in</strong><span>your data, your code</span></div></div>')
$t = RxReplaceOnce $t '<div class="feature-art">\s*<svg viewBox="0 0 520 400" role="img" aria-label="A specialist tailoring.*?</svg>\s*</div>' '<div class="feature-art photo-side"><img src="assets/img/solutions-custom.jpg" alt="An engineer reviewing a custom build on a tablet" loading="lazy" /></div>'
WriteF $p $t
Write-Output 'done: solutions.html'

# booking.html
$p = Join-Path $root 'booking.html'
$t = ReadF $p
$t = RxReplaceOnce $t '<div class="feature-art" style="margin-top:2.2rem;">.*?</svg>\s*</div>' '<div class="feature-art photo-side" style="margin-top:2.2rem;"><img src="assets/img/booking-side.jpg" alt="People planning together at a table with laptops and notes" loading="lazy" /></div>'
WriteF $p $t
Write-Output 'done: booking.html'

# executive-cohort.html
$p = Join-Path $root 'executive-cohort.html'
$t = ReadF $p
$t = RxReplaceOnce $t '<div class="hero-art">.*?</svg>\s*</div>' ('<div class="hero-art hero-photo"><img src="assets/img/cohort-hero.jpg" alt="A group of professionals in a workshop session" loading="eager" />' +
  '<div class="float-panel fp-tl"><strong>60 seats</strong><span>founding cohort &#183; free</span></div>' +
  '<div class="float-panel fp-br"><strong>1&#215;/month</strong><span>live briefing, plain language</span></div></div>')
WriteF $p $t
Write-Output 'done: executive-cohort.html'

# industry pages: video scene + feature scene -> photos
$ind = @(
  @{ f='gastronomy-retail.html';      n='gastronomy';    va='A shopkeeper serving a customer at the counter';        fa='A grocery store owner arranging fresh produce' },
  @{ f='real-estate.html';            n='realestate';    va='A bright modern house exterior at dusk';                fa='A bright, styled apartment interior' },
  @{ f='hospitality.html';            n='hospitality';   va='A hotel with a pool at golden hour';                    fa='A freshly prepared hotel room' },
  @{ f='agriculture.html';            n='agriculture';   va='A farmer checking crops with a tablet in the field';    fa='Rows of plants growing in a greenhouse' },
  @{ f='manufacturing.html';          n='manufacturing'; va='A production line in a modern plant';                   fa='An engineer inspecting industrial equipment' },
  @{ f='professional-services.html';  n='professional';  va='A professional working through documents at a desk';    fa='A lawyer reviewing case files in an office' }
)
foreach ($i in $ind) {
  $p = Join-Path $root ('industries\' + $i.f)
  $t = ReadF $p
  $t = RxReplaceOnce $t '<svg viewBox="0 0 960 420".*?</svg>' ('<div class="video-photo"><img src="../assets/img/' + $i.n + '-video.jpg" alt="' + $i.va + '" loading="lazy" /></div>')
  $t = RxReplaceOnce $t '<div class="feature-art">\s*<svg viewBox="0 0 520 360".*?</svg>\s*</div>' ('<div class="feature-art photo-side"><img src="../assets/img/' + $i.n + '-feature.jpg" alt="' + $i.fa + '" loading="lazy" /></div>')
  WriteF $p $t
  Write-Output ('done: ' + $i.f)
}

# ----------------------------------------------------------------
# 3) pricing sections on each industry page (inserted before CTA)
# ----------------------------------------------------------------
function PriceSection($industry, $s) {
  $h = '
<!-- PRICING -->
<section id="pricing">
  <div class="wrap">
    <div class="section-head reveal">
      <span class="kicker">Pricing</span>
      <h2>Plans for <span class="grad-text">' + $industry + '</span></h2>
      <p>Start small, upgrade when it pays for itself. No setup fees, cancel monthly, prices exclude VAT.</p>
    </div>
    <div class="pricing-grid">
      <div class="price-card reveal">
        <h3>Starter</h3>
        <div class="price">' + $s.p1 + '<small>/month</small></div>
        <p class="price-note">' + $s.n1 + '</p>
        <ul class="checklist">' + $s.f1 + '</ul>
        <a class="btn btn-ghost" href="../booking.html">Start with a free session</a>
      </div>
      <div class="price-card featured reveal">
        <span class="plan-tag">Most popular</span>
        <h3>Growth</h3>
        <div class="price">' + $s.p2 + '<small>/month</small></div>
        <p class="price-note">' + $s.n2 + '</p>
        <ul class="checklist">' + $s.f2 + '</ul>
        <a class="btn btn-primary" href="../booking.html">Start with a free session</a>
      </div>
      <div class="price-card reveal">
        <h3>Partner</h3>
        <div class="price">Custom</div>
        <p class="price-note">' + $s.n3 + '</p>
        <ul class="checklist">' + $s.f3 + '</ul>
        <a class="btn btn-ghost" href="../booking.html">Talk to us</a>
      </div>
    </div>
    <p class="pricing-foot">Every plan includes onboarding, support in Portuguese and English, and your data stays yours &#8212; always.</p>
  </div>
</section>

<!-- CTA -->'
  return $h
}

$pricing = @{
  'gastronomy-retail.html' = @{ industry='Gastronomy &amp; Small Retail';
    p1='&#8364;59'; n1='One location, the essentials.';
    f1='<li>Pulse demand forecasting, per item and hour</li><li>Daily brief by WhatsApp at 05:00</li><li>POS connection and CSV import</li>';
    p2='&#8364;149'; n2='Up to 3 locations, the full counter toolkit.';
    f2='<li>Everything in Starter</li><li>Dial smart pricing &amp; menu engineering</li><li>Front Desk customer messaging, 24/7</li><li>Delivery platform sync (Uber Eats, Glovo, Bolt)</li>';
    n3='Chains, franchises and ambitious groups.';
    f3='<li>Unlimited locations and users</li><li>Custom integrations and reports</li><li>Dedicated success manager</li>' };
  'real-estate.html' = @{ industry='Real Estate';
    p1='&#8364;69'; n1='For the independent agent.';
    f1='<li>20 instant valuations per month</li><li>Listing copilot in 3 languages</li><li>Viewing scheduler</li>';
    p2='&#8364;179'; n2='For growing agencies.';
    f2='<li>Everything in Starter</li><li>Unlimited valuations</li><li>Lead triage &amp; scoring on every portal ping</li><li>24/7 assistant on portals and WhatsApp</li>';
    n3='Multi-office groups and networks.';
    f3='<li>Unlimited agents and offices</li><li>CRM and portal integrations</li><li>Market intelligence dashboards</li>' };
  'hospitality.html' = @{ industry='Hospitality';
    p1='&#8364;79'; n1='One property, up to 10 rooms.';
    f1='<li>Dial dynamic pricing on all channels</li><li>Overbooking protection</li><li>Morning operations view</li>';
    p2='&#8364;199'; n2='Up to 40 rooms, full guest journey.';
    f2='<li>Everything in Starter</li><li>Front Desk digital concierge, 30+ languages</li><li>Compass review intelligence</li><li>Upsell engine (late checkout, transfers, extras)</li>';
    n3='Groups, resorts and management companies.';
    f3='<li>Multiple properties, one dashboard</li><li>PMS &amp; channel manager integrations</li><li>Staffing forecasts per season</li>' };
  'agriculture.html' = @{ industry='Agriculture';
    p1='&#8364;39'; n1='Up to 20 hectares, satellite only.';
    f1='<li>Weekly vigor &amp; stress maps</li><li>Yield forecast per plot</li><li>WhatsApp alerts</li>';
    p2='&#8364;119'; n2='Up to 100 hectares, full field intelligence.';
    f2='<li>Everything in Starter</li><li>Irrigation &amp; input planner</li><li>Pest and disease early warning</li><li>Harvest &amp; market timing signals</li>';
    n3='Co-ops and large estates.';
    f3='<li>Unlimited hectares, member accounts</li><li>Co-op mode for collective selling</li><li>Subsidy &amp; compliance paperwork pre-filled</li>' };
  'manufacturing.html' = @{ industry='Manufacturing';
    p1='&#8364;99'; n1='Your most critical machine, covered.';
    f1='<li>Sentinel predictive maintenance, 1 machine</li><li>Retrofit sensor kit included</li><li>Operator app in plain language</li>';
    p2='&#8364;299'; n2='Up to 5 machines plus quality and planning.';
    f2='<li>Everything in Starter</li><li>Inspector visual quality control, 1 line</li><li>Tempo production planning</li><li>Monthly ROI report</li>';
    n3='Full plants and multi-site operations.';
    f3='<li>Unlimited machines and lines</li><li>ERP / MES integration</li><li>On-site engineering support</li>' };
  'professional-services.html' = @{ industry='Professional Services';
    p1='&#8364;49'; n1='Per professional, drafting essentials.';
    f1='<li>Scribe drafting copilot on your precedents</li><li>Source-linked output, always</li><li>Time capture to matters</li>';
    p2='&#8364;99'; n2='Per professional, the full back office.';
    f2='<li>Everything in Starter</li><li>Counsel research engine with citations</li><li>Front Desk client intake &amp; conflict checks</li><li>Matter-walled access controls</li>';
    n3='Firms with special confidentiality needs.';
    f3='<li>Private deployment for your firm</li><li>Custom precedent bank onboarding</li><li>Audit and compliance reporting</li>' }
}

foreach ($file in $pricing.Keys) {
  $p = Join-Path $root ('industries\' + $file)
  $t = ReadF $p
  $sec = PriceSection $pricing[$file].industry $pricing[$file]
  $t = RxReplaceOnce $t '\n<!-- CTA -->' $sec
  WriteF $p $t
  Write-Output ('pricing: ' + $file)
}

# ----------------------------------------------------------------
# 4) contact strip on booking page
# ----------------------------------------------------------------
$p = Join-Path $root 'booking.html'
$t = ReadF $p
$contact = '
<!-- CONTACT -->
<section style="padding-top:0;">
  <div class="wrap">
    <div class="section-head reveal">
      <span class="kicker">Contact</span>
      <h2>Or reach us <span class="grad-text">directly</span></h2>
    </div>
    <div class="contact-strip">
      <div class="contact-item reveal"><span class="ci-label">Email</span><a href="mailto:hello@clinicofai.com">hello@clinicofai.com</a></div>
      <div class="contact-item reveal"><span class="ci-label">Phone / WhatsApp</span><a href="tel:+351210000000">+351 210 000 000</a></div>
      <div class="contact-item reveal"><span class="ci-label">Office</span><p>Av. da Liberdade 110<br/>1269-046 Lisboa, Portugal</p></div>
      <div class="contact-item reveal"><span class="ci-label">Hours</span><p>Mon&#8211;Fri &#183; 9:00&#8211;18:00 WET</p></div>
    </div>
  </div>
</section>

<footer class="site-footer">'
$t = $t.Replace('<footer class="site-footer">', $contact)
WriteF $p $t
Write-Output 'contact strip: booking.html'

# ----------------------------------------------------------------
# 5) footer links: About, Privacy, Terms
# ----------------------------------------------------------------
foreach ($f in $files) {
  $t = ReadF $f.FullName
  $isInd = $f.DirectoryName -match 'industries$'
  $pre = ''
  if ($isInd) { $pre = '../' }
  $t = $t.Replace('<li><a href="' + $pre + 'executive-cohort.html">Executive Cohort</a></li><li><a href="mailto:hello@clinicofai.com">',
                  '<li><a href="' + $pre + 'about.html">About us</a></li><li><a href="' + $pre + 'executive-cohort.html">Executive Cohort</a></li><li><a href="mailto:hello@clinicofai.com">')
  $t = $t.Replace('<span>&#169; 2026 Clinic of AI. All rights reserved.</span>',
                  '<span>&#169; 2026 Clinic of AI. All rights reserved. &#183; <a href="' + $pre + 'privacy.html">Privacy</a> &#183; <a href="' + $pre + 'terms.html">Terms</a></span>')
  $t = $t.Replace([string][char]0x00A9 + ' 2026 Clinic of AI. All rights reserved.</span>',
                  [string][char]0x00A9 + ' 2026 Clinic of AI. All rights reserved. &#183; <a href="' + $pre + 'privacy.html">Privacy</a> &#183; <a href="' + $pre + 'terms.html">Terms</a></span>')
  WriteF $f.FullName $t
}
Write-Output 'footer links updated'

# ----------------------------------------------------------------
# 6) SEO: canonical + Open Graph + Twitter meta on every page
# ----------------------------------------------------------------
$domain = 'https://clinicofai.com/'
foreach ($f in $files) {
  $t = ReadF $f.FullName
  if ($t.Contains('property="og:title"')) { continue }
  $title = [regex]::Match($t, '<title>(.*?)</title>').Groups[1].Value
  $desc = [regex]::Match($t, '<meta name="description" content="(.*?)"').Groups[1].Value
  $rel = $f.FullName.Substring($root.Length + 1).Replace('\', '/')
  $url = $domain + $rel
  if ($rel -eq 'index.html') { $url = $domain }
  $block = '<link rel="canonical" href="' + $url + '" />' + "`n" +
    '<meta property="og:type" content="website" />' + "`n" +
    '<meta property="og:site_name" content="Clinic of AI" />' + "`n" +
    '<meta property="og:title" content="' + $title + '" />' + "`n" +
    '<meta property="og:description" content="' + $desc + '" />' + "`n" +
    '<meta property="og:url" content="' + $url + '" />' + "`n" +
    '<meta property="og:image" content="' + $domain + 'assets/img/home-hero.jpg" />' + "`n" +
    '<meta name="twitter:card" content="summary_large_image" />' + "`n"
  if ($rel -eq 'index.html') {
    $block += '<script type="application/ld+json">{"@context":"https://schema.org","@type":"Organization","name":"Clinic of AI","url":"https://clinicofai.com","email":"hello@clinicofai.com","description":"Software that helps people and small businesses grow and develop faster.","sameAs":[]}</script>' + "`n"
  }
  $t = $t.Replace('</head>', $block + '</head>')
  WriteF $f.FullName $t
}
Write-Output 'SEO meta injected'

# ----------------------------------------------------------------
# 7) bump cache version
# ----------------------------------------------------------------
foreach ($f in $files) {
  $t = ReadF $f.FullName
  $t = $t.Replace('style.css?v=5', 'style.css?v=6').Replace('main.js?v=5', 'main.js?v=6')
  WriteF $f.FullName $t
}
Write-Output 'cache bumped to v=6'