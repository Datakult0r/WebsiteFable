# Remove medical theming: new growth-arrow logo, no clinic metaphors, add Executive Cohort nav links
$root = Split-Path -Parent $PSScriptRoot

$map = [ordered]@{
  # ---------- logo: medical cross -> rising growth arrow ----------
  '<path d="M32 16v32M16 32h32" stroke="url(#lg-logo)" stroke-width="9" stroke-linecap="round"/>' = '<path d="M16 42 L26 32 L34 38 L47 23" stroke="url(#lg-logo)" stroke-width="6" fill="none" stroke-linecap="round" stroke-linejoin="round"/><path d="M39 22 L48 22 L48 31" stroke="url(#lg-logo)" stroke-width="6" fill="none" stroke-linecap="round" stroke-linejoin="round"/>';
  '<path d="M32 16v32M16 32h32" stroke="url(#lg-auth)" stroke-width="9" stroke-linecap="round"/>' = '<path d="M16 42 L26 32 L34 38 L47 23" stroke="url(#lg-auth)" stroke-width="6" fill="none" stroke-linecap="round" stroke-linejoin="round"/><path d="M39 22 L48 22 L48 31" stroke="url(#lg-auth)" stroke-width="6" fill="none" stroke-linecap="round" stroke-linejoin="round"/>';
  '<path d="M32 16v32M16 32h32" stroke="#4f9d7e" stroke-width="9" stroke-linecap="round"/>' = '<path d="M16 42 L26 32 L34 38 L47 23" stroke="#4f9d7e" stroke-width="6" fill="none" stroke-linecap="round" stroke-linejoin="round"/><path d="M39 22 L48 22 L48 31" stroke="#4f9d7e" stroke-width="6" fill="none" stroke-linecap="round" stroke-linejoin="round"/>';
  '<circle cx="32" cy="32" r="5" fill="#f7f1e4"/><circle cx="32" cy="32" r="2.4" fill="#74b694"/>' = '<circle cx="16" cy="42" r="3.4" fill="#4f9d7e"/>';
  '<path d="M32 14v36M14 32h36" stroke="%234f9d7e" stroke-width="10" stroke-linecap="round"/>' = '<path d="M14 44 L26 31 L35 38 L50 20" stroke="%234f9d7e" stroke-width="7" fill="none" stroke-linecap="round" stroke-linejoin="round"/>';
  # ---------- stethoscopes -> ID badge ----------
  '<path d="M-8 4 Q-8 18 0 20 Q8 18 8 4" fill="none" stroke="#f3ecdb" stroke-width="2.4"/>' = '<rect x="-5" y="10" width="10" height="13" rx="2" fill="#e3a52f"/>';
  '<circle cx="0" cy="22" r="4" fill="#e3a52f"/>' = '<rect x="-3" y="13" width="6" height="3" rx="1.5" fill="#fffdf8"/>';
  '<path d="M-9 -2 Q-9 14 0 16 Q9 14 9 -2" fill="none" stroke="#f3ecdb" stroke-width="2.6"/>' = '<rect x="-5" y="4" width="10" height="13" rx="2" fill="#e3a52f"/>';
  '<circle cx="0" cy="18" r="4.4" fill="#e3a52f"/>' = '<rect x="-3" y="7" width="6" height="3" rx="1.5" fill="#fffdf8"/>';
  '<path d="M-8 2 Q-8 16 0 18 Q8 16 8 2" fill="none" stroke="#f3ecdb" stroke-width="2.4"/>' = '<rect x="-5" y="8" width="10" height="13" rx="2" fill="#e3a52f"/>';
  '<circle cx="0" cy="20" r="4" fill="#e3a52f"/>' = '<rect x="-3" y="11" width="6" height="3" rx="1.5" fill="#fffdf8"/>';
  # ---------- global copy ----------
  'Diagnose &#183; Prescribe &#183; Grow' = 'Learn &#183; Build &#183; Grow';
  '>Book a check-up</a>' = '>Book a session</a>';
  'Get your free check-up' = 'Get your free session';
  'Book a free check-up' = 'Book a free session';
  'free check-up?</span>' = 'free session?</span>';
  'Free check-up: ' = 'Free session: ';
  'Tell us in the free check-up.' = 'Tell us in the free session.';
  '<h4>Clinic</h4>' = '<h4>Company</h4>';
  # ---------- index ----------
  'The Growth Clinic for Small Business' = 'The Growth Studio for Small Business';
  'Your business has growing pains. <span class="grad-text">We prescribe growth.</span>' = 'Your business has big plans. <span class="grad-text">We build the engine.</span>';
  'grow and develop faster &#8212; diagnosed for your industry' = 'grow and develop faster &#8212; designed for your industry';
  'SaaS when you need a remedy. <span class="grad-text">PaaS when you need a backbone.</span>' = 'Apps when you need speed. <span class="grad-text">A platform when you need a backbone.</span>';
  'We build the same horsepower at clinic scale' = 'We build the same horsepower at human scale';
  'then prescribe only the tools that pay for themselves.' = 'then build only the tools that pay for themselves.';
  'We diagnose with your team' = 'We learn with your team';
  '>Meet the clinic</a>' = '>Meet the team</a>';
  'Specialist care for <span class="grad-text">six industries</span>' = 'Specialist tools for <span class="grad-text">six industries</span>';
  'Each practice area ships' = 'Each industry ships';
  '>Visit the practice</span>' = '>Explore the industry</span>';
  'How a <span class="grad-text">consultation</span> works' = 'From first call to <span class="grad-text">first win</span>';
  'From first symptoms to a running product &#8212; our four-step treatment, in motion.' = 'From first conversation to a running product &#8212; our four steps, in motion.';
  '1 &#183; SYMPTOMS' = '1 &#183; LISTEN';
  '2 &#183; DIAGNOSIS' = '2 &#183; PLAN';
  '3 &#183; TREATMENT' = '3 &#183; BUILD';
  '4 &#183; GROWTH' = '4 &#183; GROW';
  '<h4>Symptoms</h4><p>Tell us where it hurts &#8212; lost sales, wasted stock, slow paperwork, silent leads.</p>' = '<h4>Listen</h4><p>Tell us where you lose time and money &#8212; lost sales, wasted stock, slow paperwork, silent leads.</p>';
  '<h4>Diagnosis</h4><p>A free 60-minute clinic with your data. We find the highest-ROI treatment, not the trendiest one.</p>' = '<h4>Plan</h4><p>A free 60-minute session with your data. We find the highest-ROI move, not the trendiest one.</p>';
  '<h4>Treatment</h4><p>We deploy SaaS modules or stand up your PaaS &#8212; integrated with the tools you already use.</p>' = '<h4>Build</h4><p>We switch on ready-made modules or stand up your platform &#8212; integrated with the tools you already use.</p>';
  '<h4>Growth</h4><p>Measured monthly against the KPIs we agreed on. If it doesn''t move the needle, we adjust the dose.</p>' = '<h4>Grow</h4><p>Measured monthly against the KPIs we agreed on. If it doesn''t move the needle, we adjust the plan.</p>';
  'Clinic of AI &#8212; The Treatment, 0:12 loop' = 'Clinic of AI &#8212; Four Steps, 0:12 loop';
  # ---------- solutions ----------
  'One clinic. <span class="grad-text">Three prescriptions.</span>' = 'One studio. <span class="grad-text">Three ways to build.</span>';
  'Ready-made SaaS for fast relief, a managed PaaS for long-term strength, and custom builds when your case is unique.' = 'Ready-made apps for quick wins, a managed platform for long-term strength, and custom builds when your case is unique.';
  'Prescription 01' = 'Pillar 01'; 'Prescription 02' = 'Pillar 02'; 'Prescription 03' = 'Pillar 03';
  'Dose &#8212; Dynamic Pricing' = 'Dial &#8212; Dynamic Pricing';
  'Dose proposes, you approve' = 'Dial proposes, you approve';
  'Vitals &#8212; Growth Analytics' = 'Compass &#8212; Growth Analytics';
  'Bedside &#8212; Customer Messages' = 'Front Desk &#8212; Customer Messages';
  'Some problems need a specialist. Our build team' = 'Some challenges need a specialist. Our build team';
  'Some conditions need a specialist.' = 'Some challenges need a specialist.';
  'and a care plan.' = 'and a support plan.';
  'Care plan included: monitoring, retraining and improvements every quarter.' = 'Support plan included: monitoring, tuning and improvements every quarter.';
  '>Custom Care<' = '>Custom Builds<';
  'Pick your <span class="grad-text">practice area</span>' = 'Pick your <span class="grad-text">industry</span>';
  '>Open practice</span>' = '>Open the industry</span>';
  'Not sure which <span class="grad-text">prescription</span> fits?' = 'Not sure which <span class="grad-text">path</span> fits?';
  'That''s what the free check-up is for. Bring your symptoms; we''ll bring the treatment plan.' = 'That''s what the free session is for. Bring your goals; we''ll bring the plan.';
  # ---------- industry pages ----------
  '<span class="kicker">The treatment</span>' = '<span class="kicker">The toolkit</span>';
  '<h2>Where it hurts &#8212; and <span class="grad-text">what we prescribe</span></h2>' = '<h2>Where you lose money &#8212; and <span class="grad-text">what we build</span></h2>';
  'Bedside &#183; Customer Messages' = 'Front Desk &#183; Customer Messages';
  'Dose &#183; Smart Pricing &amp; Menus' = 'Dial &#183; Smart Pricing &amp; Menus';
  'Dose &#183; Dynamic Room Pricing' = 'Dial &#183; Dynamic Room Pricing';
  'Bedside &#183; Digital Concierge' = 'Front Desk &#183; Digital Concierge';
  'Vitals &#183; Review Intelligence' = 'Compass &#183; Review Intelligence';
  'Bedside &#183; Client Intake' = 'Front Desk &#183; Client Intake';
  'Next practice: ' = 'Next industry: ';
  'First practice: ' = 'First industry: ';
  # ---------- booking ----------
  '<title>Book a check-up &#8212; Clinic of AI</title>' = '<title>Book a session &#8212; Clinic of AI</title>';
  'Book your free 60-minute business check-up with Clinic of AI. Bring your symptoms; leave with a costed treatment plan.' = 'Book your free 60-minute growth session with Clinic of AI. Bring your goals; leave with a costed action plan.';
  '<span class="kicker">Free check-up</span>' = '<span class="kicker">Free session</span>';
  'Book your <span class="grad-text">60-minute check-up.</span>' = 'Book your <span class="grad-text">free 60-minute session.</span>';
  'Tell us where it hurts &#8212; lost sales, wasted stock, slow paperwork, silent leads. You leave with a diagnosis and a costed treatment plan, whether you hire us or not.' = 'Tell us where you lose time and money &#8212; lost sales, wasted stock, slow paperwork, silent leads. You leave with a clear, costed action plan, whether you hire us or not.';
  'YOUR CHECK-UP &#10003;' = 'YOUR SESSION &#10003;';
  'Book my free check-up' = 'Book my free session';
  'your check-up is requested!' = 'your session is requested!';
  'We''ll confirm your slot by email within one working day. In the meantime' = 'We''ll confirm your time by email within one working day. In the meantime';
  'reviewing a calendar to book a consultation' = 'reviewing a calendar to book a session';
  # ---------- auth ----------
  'New to the clinic? <a href="signup.html">Create an account</a>' = 'New here? <a href="signup.html">Create an account</a>';
  'Start your journey to a healthier business.' = 'Start your journey to a stronger business.';
  'welcome to the clinic!' = 'welcome aboard!'
}

# nav + footer: add Executive Cohort link
$rootNav = [ordered]@{
  '<li><a href="login.html" class="nav-login">Log in</a></li>' = '<li><a href="executive-cohort.html">Executive Cohort</a></li><li><a href="login.html" class="nav-login">Log in</a></li>';
  '<li><a href="mailto:hello@clinicofai.com">hello@clinicofai.com</a></li>' = '<li><a href="executive-cohort.html">Executive Cohort</a></li><li><a href="mailto:hello@clinicofai.com">hello@clinicofai.com</a></li>'
}
$indNav = [ordered]@{
  '<li><a href="../login.html" class="nav-login">Log in</a></li>' = '<li><a href="../executive-cohort.html">Executive Cohort</a></li><li><a href="../login.html" class="nav-login">Log in</a></li>';
  '<li><a href="mailto:hello@clinicofai.com">hello@clinicofai.com</a></li>' = '<li><a href="../executive-cohort.html">Executive Cohort</a></li><li><a href="mailto:hello@clinicofai.com">hello@clinicofai.com</a></li>'
}

$decoded = [ordered]@{}
foreach ($k in $map.Keys) {
  $nk = $k -replace '&#8212;', ([char]0x2014) -replace '&#183;', ([char]0x00B7) -replace '&#10003;', ([char]0x2713)
  $nv = $map[$k] -replace '&#8212;', ([char]0x2014) -replace '&#183;', ([char]0x00B7) -replace '&#10003;', ([char]0x2713)
  $decoded[$nk] = $nv
}

$files = Get-ChildItem -Path $root -Filter *.html -Recurse | Where-Object { $_.FullName -notmatch '\\\.claude\\' }
$enc = New-Object System.Text.UTF8Encoding($true)
$total = 0
foreach ($f in $files) {
  $t = [System.IO.File]::ReadAllText($f.FullName)
  $orig = $t
  foreach ($k in $decoded.Keys) {
    if ($t.Contains($k)) { $t = $t.Replace($k, $decoded[$k]); $total++ }
  }
  $nav = if ($f.DirectoryName -match 'industries$') { $indNav } else { $rootNav }
  foreach ($k in $nav.Keys) {
    if ($t.Contains($k)) { $t = $t.Replace($k, $nav[$k]); $total++ }
  }
  if ($t -ne $orig) {
    [System.IO.File]::WriteAllText($f.FullName, $t, $enc)
    Write-Output ("updated: " + $f.Name)
  }
}
Write-Output ("replacements applied: " + $total)
