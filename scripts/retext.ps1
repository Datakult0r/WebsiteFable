# Copy pass: sell the products and outcomes, not the technology
$root = Split-Path -Parent $PSScriptRoot

$map = [ordered]@{
  # ---------- index.html ----------
  '<title>Clinic of AI &#8212; AI SaaS &amp; PaaS for growing businesses</title>' = '<title>Clinic of AI &#8212; Software that grows small businesses</title>';
  'Clinic of AI builds AI-powered SaaS and PaaS that help people and small-to-mid companies grow and develop faster.' = 'Clinic of AI builds friendly software that helps people and small-to-mid companies grow and develop faster.';
  'AI SaaS &amp; PaaS Studio' = 'The Growth Clinic for Small Business';
  'We prescribe AI.' = 'We prescribe growth.';
  'Clinic of AI builds AI-powered SaaS and PaaS that help people and small-to-mid-sized companies grow and develop faster' = 'We build ready-to-use software that helps people and small-to-mid-sized companies grow and develop faster';
  'consultation around an AI core' = 'consultation around a growth engine';
  'around a glowing AI platform with floating dashboards' = 'around a glowing platform with floating dashboards';
  '<!-- AI core: 3D' = '<!-- engine core: 3D';
  '>AI products shipped for SMEs<' = '>Products shipped for small teams<';
  'Big-company AI is built for big-company budgets. We build the same intelligence at clinic scale' = 'Big-company software is built for big-company budgets. We build the same horsepower at clinic scale';
  '<h3>AI SaaS, ready on day one</h3>' = '<h3>Apps, ready on day one</h3>';
  '<h3>AI PaaS, built to grow on</h3>' = '<h3>A platform, built to grow on</h3>';
  'A managed platform with your data pipelines, models, and APIs in one place &#8212; so your team launches new AI features without hiring an ML department.' = 'A managed platform with your data, automations and integrations in one place &#8212; so your team launches new features without hiring a tech department.';
  'then prescribe only the AI that pays for itself.' = 'then prescribe only the tools that pay for themselves.';
  'with AI sized for counters, kitchens and corner shops.' = 'with tools sized for counters, kitchens and corner shops.';
  'give every listing a 24/7 AI agent that never misses a viewing request.' = 'give every listing a round-the-clock assistant that never misses a viewing request.';
  'dynamic pricing, AI concierges, and guest insights' = 'dynamic pricing, a digital concierge, and guest insights';
  'plan production with AI built for small plants.' = 'plan production with software built for small plants.';
  'A consultant reviewing AI-generated documents with a client' = 'A consultant reviewing finished documents with a client';
  'data flows into an AI core' = 'data flows into the growth engine';
  '<!-- Step 3: AI core machine' = '<!-- Step 3: growth engine machine';
  'free AI check-up?' = 'free check-up?';
  # ---------- solutions.html ----------
  'AI SaaS suite, Growth PaaS and custom AI care from Clinic of AI &#8212; intelligence sized for small and mid-sized businesses.' = 'Product suite, growth platform and custom builds from Clinic of AI &#8212; software sized for small and mid-sized businesses.';
  'and custom AI care when your case is unique' = 'and custom builds when your case is unique';
  '>AI SaaS APPS<' = '>YOUR APPS<';
  '>GROWTH PaaS<' = '>GROWTH PLATFORM<';
  '<h3>Bedside &#8212; Customer AI</h3>' = '<h3>Bedside &#8212; Customer Messages</h3>';
  'An AI front desk that answers WhatsApp, web chat and email in your tone of voice' = 'A digital front desk that answers WhatsApp, web chat and email in your tone of voice';
  '<h3>Scribe &#8212; Document AI</h3>' = '<h3>Scribe &#8212; Paperwork Reader</h3>';
  'Your data warehouse, model serving, vector search, and APIs &#8212; managed by us, owned by you. No ML team required to launch your first AI feature.' = 'Your data, dashboards, automations and integrations &#8212; managed by us, owned by you. No technical team required to launch your first feature.';
  'connectors feed a managed AI platform' = 'connectors feed a managed platform';
  'A specialist tailoring an AI model with a client' = 'A specialist tailoring a product with a client';
  'designs and ships bespoke AI products' = 'designs and ships bespoke products';
  'Model garden: tuned industry models plus bring-your-own &#8212; deployed behind one simple API.' = 'Industry playbooks ready to switch on &#8212; all behind one simple connection.';
  'your data never trains anyone else''s models' = 'your data stays yours, full stop';
  'models &#183; vectors &#183; workflows' = 'data &#183; workflows &#183; automations';
  # ---------- gastronomy-retail.html ----------
  'AI for restaurants, caf&#233;s, bakeries and corner shops: demand forecasting, waste reduction, smart pricing and customer AI.' = 'Software for restaurants, caf&#233;s, bakeries and corner shops: demand forecasting, waste reduction, smart pricing and customer messaging.';
  'corner shops: AI that predicts tomorrow''s demand' = 'corner shops: software that predicts tomorrow''s demand';
  '>Watch a day with AI</a>' = '>Watch a smarter day</a>';
  'with an AI panel forecasting demand' = 'with a panel forecasting demand';
  '<!-- AI forecast panel floating -->' = '<!-- forecast panel floating -->';
  '<span>Customer questions answered by AI</span>' = '<span>Customer questions answered automatically</span>';
  '<h3>Bedside &#183; Customer AI</h3>' = '<h3>Bedside &#183; Customer Messages</h3>';
  'morning, <span class="grad-text">with AI</span>' = 'morning, <span class="grad-text">on autopilot</span>';
  'a baker receiving an AI forecast' = 'a baker receiving a forecast';
  'and the AI starts learning from day one.' = 'and the system starts learning from day one.';
  'receiving a morning AI brief' = 'receiving a morning brief';
  'what AI would have saved you last month.' = 'what you could have saved last month.';
  # ---------- real-estate.html ----------
  'AI for agencies and independent agents: instant valuations' = 'Software for agencies and independent estate agents: instant valuations';
  'Every listing gets an agent that <span class="grad-text">never sleeps.</span>' = 'Every listing gets an assistant that <span class="grad-text">never sleeps.</span>';
  'independent agents: AI valuations you can defend' = 'independent agents: valuations you can defend';
  '>AI VALUATION<' = '>INSTANT VALUATION<';
  '<h3>Instant AI Valuations</h3>' = '<h3>Instant Valuations</h3>';
  'a night-time inquiry is answered by AI' = 'a night-time inquiry is answered instantly';
  '<!-- AI assistant bubble center -->' = '<!-- assistant bubble center -->';
  'we''ll run a live AI valuation on a property' = 'we''ll run a live valuation on a property';
  # ---------- hospitality.html ----------
  'AI for guesthouses, boutique hotels and local lodging: dynamic pricing, AI concierge, guest insights and review intelligence.' = 'Software for guesthouses, boutique hotels and local lodging: dynamic pricing, digital concierge, guest insights and review intelligence.';
  'with an AI occupancy panel' = 'with an occupancy panel';
  '<span>Languages the AI concierge speaks</span>' = '<span>Languages the concierge speaks</span>';
  '<h3>Bedside &#183; AI Concierge</h3>' = '<h3>Bedside &#183; Digital Concierge</h3>';
  'stay, <span class="grad-text">handled by AI</span>' = 'stay, <span class="grad-text">handled for you</span>';
  'AI concierge chat during the stay' = 'concierge chat during the stay';
  'with the AI flagging only what needs a human decision.' = 'with the system flagging only what needs a human decision.';
  # ---------- agriculture.html ----------
  'AI for family farms and co-ops: yield prediction' = 'Software for family farms and co-ops: yield prediction';
  '<span>Less water with AI-planned irrigation</span>' = '<span>Less water with planned irrigation</span>';
  # ---------- manufacturing.html ----------
  'AI for small plants and workshops: predictive maintenance' = 'Software for small plants and workshops: predictive maintenance';
  'plants: AI that hears a bearing failing' = 'plants: a system that hears a bearing failing';
  '<span>Defect catch rate with vision AI</span>' = '<span>Defect catch rate with camera inspection</span>';
  'Tuesday: the AI hears trouble.' = 'Tuesday: the system hears trouble.';
  '>without AI</text>' = '>the old way</text>';
  '<h3>Industrial AI without the <span class="grad-text">industrial price tag</span></h3>' = '<h3>Heavy-duty tools without the <span class="grad-text">heavy price tag</span></h3>';
  # ---------- professional-services.html ----------
  'AI for law firms, accountants and consultancies: drafting, research, client intake and an AI back office that returns billable hours.' = 'Software for law firms, accountants and consultancies: drafting, research, client intake and a back office that returns billable hours.';
  'consultancies of 1&#8211;50 people: an AI back office that drafts' = 'consultancies of 1&#8211;50 people: a back office that drafts';
  'while AI assembles documents above them' = 'while documents assemble themselves above them';
  '<span>Of AI output reviewed by a named human</span>' = '<span>Of drafts reviewed by a named human</span>';
  'The AI assembles the first draft from your precedents' = 'The first draft assembles itself from your precedents';
  'case files flow into an AI engine that types a draft' = 'case files flow into an engine that types a draft';
  '<!-- stage 2: AI typing document -->' = '<!-- stage 2: document typing itself -->';
  '<!-- AI orb working -->' = '<!-- orb working -->';
  'Every AI suggestion carries its sources' = 'Every suggestion carries its sources';
  'Time capture built in: AI work is logged to matters automatically for billing.' = 'Time capture built in: automated work is logged to matters automatically for billing.';
  'and get answers with citations, not hallucinations. Private to your firm.' = 'and get answers with citations attached. Private to your firm.'
}

# the &#8212;/&#183;/&#233;/&#8211; entities above are placeholders for literal chars; build real keys
$decoded = [ordered]@{}
foreach ($k in $map.Keys) {
  $nk = $k -replace '&#8212;', ([char]0x2014) -replace '&#183;', ([char]0x00B7) -replace '&#233;', ([char]0x00E9) -replace '&#8211;', ([char]0x2013)
  $nv = $map[$k] -replace '&#8212;', ([char]0x2014) -replace '&#183;', ([char]0x00B7) -replace '&#233;', ([char]0x00E9) -replace '&#8211;', ([char]0x2013)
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
  if ($t -ne $orig) {
    [System.IO.File]::WriteAllText($f.FullName, $t, $enc)
    Write-Output ("updated: " + $f.Name)
  }
}
Write-Output ("replacements applied: " + $total)
