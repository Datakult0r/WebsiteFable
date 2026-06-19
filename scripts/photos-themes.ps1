# Real photos, industry color themes, detailed 3D homepage hero
$root = Split-Path -Parent $PSScriptRoot
$enc = New-Object System.Text.UTF8Encoding($true)
$rxOpt = [System.Text.RegularExpressions.RegexOptions]::Singleline

function Img([string]$id, [string]$alt) {
  return '<img src="https://images.unsplash.com/' + $id + '?auto=format&fit=crop&w=1000&q=80" alt="' + $alt + '" loading="lazy" onerror="this.closest(''.photo-thumb,.hero-photo'') &amp;&amp; this.parentElement.classList.add(''photo-missing'')" />'
}

# ---------------------------------------------------------------
# 1) index.html — photo thumbs, ind- classes, detailed 3D hero svg
# ---------------------------------------------------------------
$idx = Join-Path $root 'index.html'
$t = [System.IO.File]::ReadAllText($idx)

# ind- classes on the six industry cards
$t = $t.Replace('class="card industry-card reveal" href="industries/gastronomy-retail.html"', 'class="card industry-card reveal ind-gastronomy" href="industries/gastronomy-retail.html"')
$t = $t.Replace('class="card industry-card reveal" href="industries/real-estate.html"', 'class="card industry-card reveal ind-realestate" href="industries/real-estate.html"')
$t = $t.Replace('class="card industry-card reveal" href="industries/hospitality.html"', 'class="card industry-card reveal ind-hospitality" href="industries/hospitality.html"')
$t = $t.Replace('class="card industry-card reveal" href="industries/agriculture.html"', 'class="card industry-card reveal ind-agriculture" href="industries/agriculture.html"')
$t = $t.Replace('class="card industry-card reveal" href="industries/manufacturing.html"', 'class="card industry-card reveal ind-manufacturing" href="industries/manufacturing.html"')
$t = $t.Replace('class="card industry-card reveal" href="industries/professional-services.html"', 'class="card industry-card reveal ind-professional" href="industries/professional-services.html"')

# replace the six SVG thumbs with real photos (in card order)
$thumbImgs = @(
  (Img 'photo-1551218808-94e220e084d2' 'A chef plating a dish in a restaurant kitchen'),
  (Img 'photo-1560518883-ce09059eeffa' 'A real estate agent reviewing a contract with keys on the table'),
  (Img 'photo-1563911302283-d2bc129e7570' 'A hotel receptionist welcoming guests at the front desk'),
  (Img 'photo-1625246333195-78d9c38ad449' 'A farmer using a tablet in a green field'),
  (Img 'photo-1581091226825-a6a2a5aee158' 'An engineer working with equipment in a plant'),
  (Img 'photo-1556761175-5973dc0f32e7' 'Professionals collaborating around a laptop in a meeting')
)
$script:ti = 0
$thumbEval = [System.Text.RegularExpressions.MatchEvaluator]{
  param($m)
  $img = $thumbImgs[$script:ti]; $script:ti++
  return '<div class="thumb photo-thumb">' + $img + '</div>'
}
$t = [regex]::Replace($t, '<div class="thumb">.*?</div>', $thumbEval, $rxOpt)

# detailed 3D hero scene
$newHero = @'
<svg viewBox="0 0 560 440" role="img" aria-label="Detailed 3D illustration of a Clinic of AI specialist and a business owner around a glowing growth engine with floating dashboards">
        <defs>
          <linearGradient id="hx-brand" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#4f9d7e"/><stop offset="1" stop-color="#d2825a"/></linearGradient>
          <linearGradient id="hx-top" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#f2e7cc"/><stop offset="0.55" stop-color="#e3d4b1"/><stop offset="1" stop-color="#d4c098"/></linearGradient>
          <linearGradient id="hx-top2" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#f7eed8"/><stop offset="1" stop-color="#e0d0ab"/></linearGradient>
          <linearGradient id="hx-sideL" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#c6b28a"/><stop offset="1" stop-color="#b29c70"/></linearGradient>
          <linearGradient id="hx-sideR" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#d8c7a1"/><stop offset="1" stop-color="#c2ad82"/></linearGradient>
          <linearGradient id="hx-glass" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#ffffff" stop-opacity="0.9"/><stop offset="0.5" stop-color="#f2e9d4" stop-opacity="0.5"/><stop offset="1" stop-color="#d9c8a6" stop-opacity="0.3"/></linearGradient>
          <linearGradient id="hx-coat" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#63b393"/><stop offset="1" stop-color="#3a7a61"/></linearGradient>
          <linearGradient id="hx-apron" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#ea9270"/><stop offset="1" stop-color="#c1633f"/></linearGradient>
          <linearGradient id="hx-pants" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#6b5e4c"/><stop offset="1" stop-color="#544938"/></linearGradient>
          <radialGradient id="hx-skinA" cx="0.35" cy="0.3" r="0.95"><stop offset="0" stop-color="#f4cb93"/><stop offset="1" stop-color="#dfa45e"/></radialGradient>
          <radialGradient id="hx-skinB" cx="0.35" cy="0.3" r="0.95"><stop offset="0" stop-color="#ad6f36"/><stop offset="1" stop-color="#84501f"/></radialGradient>
          <radialGradient id="hx-orb" cx="0.35" cy="0.3" r="1"><stop offset="0" stop-color="#b8ecd4"/><stop offset="0.55" stop-color="#4f9d7e"/><stop offset="1" stop-color="#b86a44"/></radialGradient>
          <radialGradient id="hx-glow" cx="0.5" cy="0.5" r="0.5"><stop offset="0" stop-color="#4f9d7e" stop-opacity="0.45"/><stop offset="1" stop-color="#4f9d7e" stop-opacity="0"/></radialGradient>
          <filter id="hx-shadow" x="-30%" y="-30%" width="160%" height="170%"><feDropShadow dx="0" dy="9" stdDeviation="9" flood-color="#6b5b40" flood-opacity="0.35"/></filter>
          <filter id="hx-soft" x="-60%" y="-60%" width="220%" height="220%"><feGaussianBlur stdDeviation="7"/></filter>
        </defs>

        <!-- ambient glow -->
        <ellipse cx="280" cy="332" rx="245" ry="80" fill="url(#hx-glow)"/>

        <!-- lower platform tier -->
        <g>
          <polygon points="280,238 478,316 280,394 82,316" fill="url(#hx-top)"/>
          <polygon points="82,316 280,394 280,418 82,340" fill="url(#hx-sideL)"/>
          <polygon points="478,316 280,394 280,418 478,340" fill="url(#hx-sideR)"/>
          <polygon points="280,238 478,316 280,394 82,316" fill="none" stroke="#fdfaf2" stroke-width="1.6" opacity="0.55"/>
          <polygon points="280,238 478,316 280,394" fill="#ffffff" opacity="0.08"/>
          <g stroke="#b8a274" stroke-width="0.9" opacity="0.45">
            <line x1="181,277" x2="379" y1="277" y2="355"/>
            <line x1="181" y1="277" x2="379" y2="355"/>
            <line x1="379" y1="277" x2="181" y2="355"/>
          </g>
        </g>

        <!-- upper platform tier -->
        <g>
          <polygon points="280,212 416,266 280,320 144,266" fill="url(#hx-top2)"/>
          <polygon points="144,266 280,320 280,338 144,284" fill="url(#hx-sideL)"/>
          <polygon points="416,266 280,320 280,338 416,284" fill="url(#hx-sideR)"/>
          <polygon points="280,212 416,266 280,320 144,266" fill="none" stroke="#fdfaf2" stroke-width="1.4" opacity="0.6"/>
        </g>

        <!-- glass growth engine -->
        <g filter="url(#hx-shadow)">
          <polygon points="280,108 332,134 332,212 280,238 228,212 228,134" fill="url(#hx-glass)" stroke="url(#hx-brand)" stroke-width="2.6"/>
          <polygon points="280,108 332,134 280,160 228,134" fill="#ffffff" opacity="0.55"/>
          <polygon points="280,108 332,134 332,212 280,238" fill="#d9c8a6" opacity="0.18"/>
        </g>
        <circle cx="280" cy="186" r="23" fill="url(#hx-orb)">
          <animate attributeName="r" values="20;25;20" dur="3s" repeatCount="indefinite"/>
        </circle>
        <circle cx="280" cy="186" r="33" fill="none" stroke="#74b694" stroke-width="1.6" opacity="0.7">
          <animate attributeName="r" values="28;42;28" dur="3s" repeatCount="indefinite"/>
          <animate attributeName="opacity" values="0.7;0;0.7" dur="3s" repeatCount="indefinite"/>
        </circle>
        <!-- orbiting ring -->
        <g>
          <animateTransform attributeName="transform" type="rotate" from="0 280 186" to="360 280 186" dur="10s" repeatCount="indefinite"/>
          <ellipse cx="280" cy="186" rx="48" ry="14" fill="none" stroke="#d2825a" stroke-width="1.6" stroke-dasharray="8 7" opacity="0.8"/>
          <circle cx="328" cy="186" r="4" fill="#d2825a"/>
        </g>
        <ellipse cx="280" cy="252" rx="58" ry="16" fill="#4f9d7e" opacity="0.2" filter="url(#hx-soft)"/>

        <!-- rising data sparks -->
        <g fill="#4f9d7e">
          <circle cx="268" cy="0" r="2.8"><animate attributeName="cy" values="170;70" dur="3s" repeatCount="indefinite"/><animate attributeName="opacity" values="0;1;0" dur="3s" repeatCount="indefinite"/></circle>
          <circle cx="292" cy="0" r="2.2"><animate attributeName="cy" values="160;56" dur="3.6s" begin="0.9s" repeatCount="indefinite"/><animate attributeName="opacity" values="0;1;0" dur="3.6s" begin="0.9s" repeatCount="indefinite"/></circle>
          <circle cx="280" cy="0" r="1.8" fill="#d2825a"><animate attributeName="cy" values="166;48" dur="4s" begin="1.7s" repeatCount="indefinite"/><animate attributeName="opacity" values="0;1;0" dur="4s" begin="1.7s" repeatCount="indefinite"/></circle>
        </g>

        <!-- dashboard: bars (left) -->
        <g class="floaty" style="animation-delay:-2s" filter="url(#hx-shadow)">
          <rect x="52" y="86" width="156" height="106" rx="13" fill="#fffdf8" stroke="#e6d9bd" stroke-width="1.2"/>
          <rect x="52" y="86" width="156" height="26" rx="13" fill="#f4ecdb"/>
          <circle cx="68" cy="99" r="4" fill="#cf4a3c" opacity="0.7"/><circle cx="81" cy="99" r="4" fill="#e3a52f" opacity="0.7"/><circle cx="94" cy="99" r="4" fill="#4da45f" opacity="0.7"/>
          <g fill="url(#hx-brand)">
            <rect x="70" y="150" width="14" height="28" rx="3"><animate attributeName="height" values="16;28;16" dur="2.8s" repeatCount="indefinite"/><animate attributeName="y" values="162;150;162" dur="2.8s" repeatCount="indefinite"/></rect>
            <rect x="92" y="142" width="14" height="36" rx="3"><animate attributeName="height" values="22;36;22" dur="2.8s" begin="0.3s" repeatCount="indefinite"/><animate attributeName="y" values="156;142;156" dur="2.8s" begin="0.3s" repeatCount="indefinite"/></rect>
            <rect x="114" y="134" width="14" height="44" rx="3"><animate attributeName="height" values="28;44;28" dur="2.8s" begin="0.6s" repeatCount="indefinite"/><animate attributeName="y" values="150;134;150" dur="2.8s" begin="0.6s" repeatCount="indefinite"/></rect>
            <rect x="136" y="126" width="14" height="52" rx="3"><animate attributeName="height" values="34;52;34" dur="2.8s" begin="0.9s" repeatCount="indefinite"/><animate attributeName="y" values="144;126;144" dur="2.8s" begin="0.9s" repeatCount="indefinite"/></rect>
            <rect x="158" y="132" width="14" height="46" rx="3"><animate attributeName="height" values="30;46;30" dur="2.8s" begin="1.2s" repeatCount="indefinite"/><animate attributeName="y" values="148;132;148" dur="2.8s" begin="1.2s" repeatCount="indefinite"/></rect>
          </g>
          <line x1="66" y1="178" x2="194" y2="178" stroke="#e6d9bd" stroke-width="1.6"/>
        </g>

        <!-- dashboard: donut (right) -->
        <g class="floaty" style="animation-delay:-3.6s" filter="url(#hx-shadow)">
          <rect x="362" y="74" width="152" height="100" rx="13" fill="#fffdf8" stroke="#e6d9bd" stroke-width="1.2"/>
          <circle cx="402" cy="124" r="26" fill="none" stroke="#efe5d0" stroke-width="10"/>
          <circle cx="402" cy="124" r="26" fill="none" stroke="url(#hx-brand)" stroke-width="10" stroke-linecap="round" stroke-dasharray="122 163" transform="rotate(-90 402 124)">
            <animate attributeName="stroke-dasharray" values="40 163;122 163;40 163" dur="4s" repeatCount="indefinite"/>
          </circle>
          <text x="402" y="129" text-anchor="middle" font-family="Inter,Segoe UI,sans-serif" font-size="12.5" font-weight="900" fill="#3a3328">75%</text>
          <rect x="442" y="100" width="56" height="8" rx="4" fill="#d2825a" opacity="0.85"/>
          <rect x="442" y="118" width="44" height="7" rx="3.5" fill="#e6d9bd"/>
          <rect x="442" y="134" width="50" height="7" rx="3.5" fill="#e6d9bd"/>
          <rect x="442" y="150" width="38" height="7" rx="3.5" fill="#e6d9bd"/>
        </g>

        <!-- KPI chip -->
        <g class="floaty" style="animation-delay:-1.2s" filter="url(#hx-shadow)">
          <rect x="402" y="206" width="104" height="44" rx="12" fill="#fffdf8" stroke="#e6d9bd" stroke-width="1.2"/>
          <text x="418" y="226" font-family="Inter,Segoe UI,sans-serif" font-size="13" font-weight="900" fill="#37813f">+3.2&#215;</text>
          <text x="418" y="241" font-family="Inter,Segoe UI,sans-serif" font-size="8.5" font-weight="700" fill="#9a8d76">GROWTH, YEAR ONE</text>
          <path d="M474 234 l8 -9 l7 5 l9 -12" fill="none" stroke="#37813f" stroke-width="2.4" stroke-linecap="round"/>
        </g>

        <!-- SPECIALIST (left, detailed) -->
        <g transform="translate(168,242)">
          <ellipse cx="0" cy="98" rx="38" ry="10" fill="#84714c" opacity="0.4"/>
          <!-- shoes -->
          <ellipse cx="-8" cy="92" rx="10" ry="4.5" fill="#3b3327"/>
          <ellipse cx="9" cy="92" rx="10" ry="4.5" fill="#3b3327"/>
          <!-- legs -->
          <path d="M-13 46 L-12 88 L-4 88 L-3 50 Z" fill="url(#hx-pants)"/>
          <path d="M3 50 L4 88 L12 88 L13 46 Z" fill="url(#hx-pants)"/>
          <!-- coat -->
          <path d="M-20 4 Q0 -8 20 4 L17 54 Q0 61 -17 54 Z" fill="url(#hx-coat)"/>
          <path d="M-20 4 Q0 -8 20 4 L19 14 Q0 21 -19 14 Z" fill="#ffffff" opacity="0.18"/>
          <path d="M0 2 L5 10 L0 18 L-5 10 Z" fill="#fdfaf2"/>
          <rect x="-17" y="40" width="34" height="4" rx="2" fill="#2f5d4a" opacity="0.8"/>
          <!-- badge -->
          <rect x="-12" y="14" width="9" height="12" rx="2" fill="#e3a52f"/>
          <rect x="-10.4" y="17" width="6" height="2.6" rx="1.3" fill="#fffdf8"/>
          <!-- left arm with tablet -->
          <g>
            <animateTransform attributeName="transform" type="rotate" values="0 16 10;-6 16 10;0 16 10" dur="3.4s" repeatCount="indefinite"/>
            <path d="M16 10 Q36 18 38 34" fill="none" stroke="#3a7a61" stroke-width="9.5" stroke-linecap="round"/>
            <rect x="26" y="26" width="28" height="20" rx="3.5" fill="#fffdf8" stroke="#74b694" stroke-width="1.6" transform="rotate(-10 40 36)"/>
            <g transform="rotate(-10 40 36)" stroke="#74b694" stroke-width="1.4">
              <line x1="31" y1="33" x2="46" y2="33"><animate attributeName="opacity" values="1;0.2;1" dur="1.6s" repeatCount="indefinite"/></line>
              <line x1="31" y1="39" x2="42" y2="39"><animate attributeName="opacity" values="0.2;1;0.2" dur="1.6s" repeatCount="indefinite"/></line>
            </g>
            <circle cx="40" cy="48" r="5.5" fill="url(#hx-skinA)"/>
          </g>
          <!-- right arm -->
          <path d="M-16 10 Q-30 22 -27 42" fill="none" stroke="#3a7a61" stroke-width="9.5" stroke-linecap="round"/>
          <circle cx="-27" cy="44" r="5.5" fill="url(#hx-skinA)"/>
          <!-- head -->
          <circle cx="0" cy="-15" r="14" fill="url(#hx-skinA)"/>
          <path d="M-14 -18 Q-15 -34 0 -33 Q15 -34 14 -18 Q7 -27 0 -27 Q-7 -27 -14 -18 Z" fill="#4a3a28"/>
          <path d="M-10 -29 Q-3 -33 6 -30" stroke="#6b5639" stroke-width="1.6" fill="none" opacity="0.8"/>
          <circle cx="-4.6" cy="-15" r="1.4" fill="#3b3327"/><circle cx="5" cy="-15" r="1.4" fill="#3b3327"/>
          <path d="M-7 -19.5 L-2 -19.5 M2.4 -19.5 L7.4 -19.5" stroke="#4a3a28" stroke-width="1.3" stroke-linecap="round"/>
          <path d="M-4.5 -8.5 Q0 -5.5 4.5 -8.5" stroke="#a26b34" stroke-width="1.6" fill="none" stroke-linecap="round"/>
          <ellipse cx="-9" cy="-11" rx="2.4" ry="1.4" fill="#e89a64" opacity="0.45"/>
          <ellipse cx="9" cy="-11" rx="2.4" ry="1.4" fill="#e89a64" opacity="0.45"/>
        </g>

        <!-- OWNER (right, detailed) -->
        <g transform="translate(392,254)">
          <ellipse cx="0" cy="94" rx="36" ry="9" fill="#84714c" opacity="0.4"/>
          <ellipse cx="-8" cy="88" rx="9.5" ry="4.4" fill="#3b3327"/>
          <ellipse cx="9" cy="88" rx="9.5" ry="4.4" fill="#3b3327"/>
          <path d="M-12 44 L-11 84 L-4 84 L-3 48 Z" fill="#46506b"/>
          <path d="M3 48 L4 84 L11 84 L12 44 Z" fill="#3d4661"/>
          <path d="M-19 4 Q0 -8 19 4 L16 52 Q0 58 -16 52 Z" fill="url(#hx-apron)"/>
          <path d="M-11 8 L11 8 L9 48 L-9 48 Z" fill="#f6c4ab" opacity="0.5"/>
          <path d="M-9 8 Q0 4 9 8" stroke="#a14e2c" stroke-width="2" fill="none"/>
          <!-- pointing arm -->
          <g>
            <animateTransform attributeName="transform" type="rotate" values="0 -15 9;-8 -15 9;0 -15 9" dur="3.2s" repeatCount="indefinite"/>
            <path d="M-15 9 Q-40 0 -54 -12" fill="none" stroke="#c1633f" stroke-width="9.5" stroke-linecap="round"/>
            <circle cx="-56" cy="-14" r="5.5" fill="url(#hx-skinB)"/>
          </g>
          <!-- clipboard arm -->
          <path d="M15 9 Q28 20 25 38" fill="none" stroke="#c1633f" stroke-width="9.5" stroke-linecap="round"/>
          <rect x="14" y="30" width="22" height="28" rx="3" fill="#fffdf8" stroke="#c9b48b" stroke-width="1.4" transform="rotate(6 25 44)"/>
          <g transform="rotate(6 25 44)" fill="#d9c8a6"><rect x="18" y="36" width="14" height="3" rx="1.5"/><rect x="18" y="43" width="11" height="3" rx="1.5"/><rect x="18" y="50" width="13" height="3" rx="1.5"/></g>
          <circle cx="25" cy="40" r="5.5" fill="url(#hx-skinB)"/>
          <circle cx="0" cy="-15" r="14" fill="url(#hx-skinB)"/>
          <path d="M-14 -16 Q-15 -35 0 -34 Q15 -35 14 -16 Q12 -28 0 -28 Q-12 -28 -14 -16 Z" fill="#171310"/>
          <circle cx="-4.6" cy="-15" r="1.4" fill="#171310"/><circle cx="5" cy="-15" r="1.4" fill="#171310"/>
          <path d="M-7 -19.5 L-2 -19.5 M2.4 -19.5 L7.4 -19.5" stroke="#171310" stroke-width="1.3" stroke-linecap="round"/>
          <path d="M-4.5 -8.5 Q0 -5.5 4.5 -8.5" stroke="#5e3416" stroke-width="1.6" fill="none" stroke-linecap="round"/>
        </g>

        <!-- potted plant -->
        <g transform="translate(112,300)">
          <path d="M-10 0 L10 0 L7 16 L-7 16 Z" fill="#b86a44"/>
          <path d="M0 -2 Q-10 -16 -4 -26 Q2 -16 0 -2" fill="#4da45f"/>
          <path d="M0 -2 Q10 -14 16 -22 Q12 -6 2 -1" fill="#37813f"/>
          <path d="M0 -4 Q0 -20 6 -30 Q8 -16 2 -3" fill="#58b377"/>
        </g>

        <!-- coffee cup -->
        <g transform="translate(452,296)">
          <path d="M-7 0 L7 0 L5 12 L-5 12 Z" fill="#fffdf8" stroke="#c9b48b" stroke-width="1.2"/>
          <path d="M7 2 q6 1 0 7" fill="none" stroke="#c9b48b" stroke-width="1.6"/>
          <path d="M-3 -4 q2 -4 0 -7 M2 -4 q2 -4 0 -7" stroke="#9a8d76" stroke-width="1.2" fill="none" opacity="0.7">
            <animate attributeName="opacity" values="0;0.8;0" dur="2.6s" repeatCount="indefinite"/>
          </path>
        </g>

        <!-- sparkles -->
        <g fill="#e3a52f">
          <path d="M120 70 l2.4 5 5 1 -3.6 3.8 0.8 5.2 -4.6 -2.5 -4.6 2.5 0.8 -5.2 -3.6 -3.8 5 -1 z" opacity="0.9">
            <animate attributeName="opacity" values="0.2;1;0.2" dur="2.8s" repeatCount="indefinite"/>
          </path>
          <path d="M510 190 l1.8 3.8 3.8 0.8 -2.8 2.8 0.6 4 -3.4 -1.9 -3.4 1.9 0.6 -4 -2.8 -2.8 3.8 -0.8 z" opacity="0.8">
            <animate attributeName="opacity" values="1;0.2;1" dur="3.4s" repeatCount="indefinite"/>
          </path>
        </g>
      </svg>
'@
$t = [regex]::Replace($t, '<svg viewBox="0 0 560 440".*?</svg>', $newHero.Replace('$','$$'), $rxOpt)
[System.IO.File]::WriteAllText($idx, $t, $enc)
Write-Output 'done: index.html'

# ---------------------------------------------------------------
# 2) solutions.html — ind- classes on the pick-your-industry cards
# ---------------------------------------------------------------
$sol = Join-Path $root 'solutions.html'
$t = [System.IO.File]::ReadAllText($sol)
$t = $t.Replace('class="card reveal" href="industries/gastronomy-retail.html"', 'class="card reveal ind-gastronomy" href="industries/gastronomy-retail.html"')
$t = $t.Replace('class="card reveal" href="industries/real-estate.html"', 'class="card reveal ind-realestate" href="industries/real-estate.html"')
$t = $t.Replace('class="card reveal" href="industries/hospitality.html"', 'class="card reveal ind-hospitality" href="industries/hospitality.html"')
$t = $t.Replace('class="card reveal" href="industries/agriculture.html"', 'class="card reveal ind-agriculture" href="industries/agriculture.html"')
$t = $t.Replace('class="card reveal" href="industries/manufacturing.html"', 'class="card reveal ind-manufacturing" href="industries/manufacturing.html"')
$t = $t.Replace('class="card reveal" href="industries/professional-services.html"', 'class="card reveal ind-professional" href="industries/professional-services.html"')
[System.IO.File]::WriteAllText($sol, $t, $enc)
Write-Output 'done: solutions.html'

# ---------------------------------------------------------------
# 3) industry pages — theme class + photo hero with float panels
# ---------------------------------------------------------------
$pages = @(
  @{ file='gastronomy-retail.html'; theme='theme-gastronomy';
     img='photo-1521017432531-fbd92d768814'; alt='A smiling barista preparing coffee behind the counter of a cafe';
     s1='+28%'; l1="tomorrow's demand"; s2='-31%'; l2='food &amp; stock waste' },
  @{ file='real-estate.html'; theme='theme-realestate';
     img='photo-1560520653-9e0e4c89eb11'; alt='A real estate agent showing a home to a young couple';
     s1='&#8364;342 500'; l1='valuation &#183; 96% confidence'; s2='3&#215;'; l2='qualified viewings' },
  @{ file='hospitality.html'; theme='theme-hospitality';
     img='photo-1590490360182-c33d57733427'; alt='A hotel staff member preparing a welcoming guest room';
     s1='92%'; l1='occupancy tonight'; s2='&#8364;96 &#8593;'; l2='average daily rate' },
  @{ file='agriculture.html'; theme='theme-agriculture';
     img='photo-1500937386664-56d1dfef3854'; alt='A farmer harvesting fresh produce in the field';
     s1='8.4 t/ha'; l1='forecast yield &#183; +12%'; s2='-28%'; l2='water used' },
  @{ file='manufacturing.html'; theme='theme-manufacturing';
     img='photo-1565043666747-69f6646db940'; alt='A factory worker operating industrial machinery';
     s1='9 days'; l1='early failure warning'; s2='99.2%'; l2='defects caught' },
  @{ file='professional-services.html'; theme='theme-professional';
     img='photo-1521791136064-7986c2920216'; alt='Two professionals shaking hands across a desk';
     s1='+11 h/wk'; l1='billable hours back'; s2='2 min'; l2='intake response time' }
)

foreach ($p in $pages) {
  $f = Join-Path $root ('industries\' + $p.file)
  $t = [System.IO.File]::ReadAllText($f)
  $t = $t.Replace('<body>', '<body class="' + $p.theme + '">')
  $imgTag = '<img src="https://images.unsplash.com/' + $p.img + '?auto=format&fit=crop&w=1100&q=80" alt="' + $p.alt + '" loading="lazy" onerror="this.parentElement.classList.add(''photo-missing'')" />'
  $block = '<div class="hero-art hero-photo">' + $imgTag +
    '<div class="float-panel fp-tl"><strong>' + $p.s1 + '</strong><span>' + $p.l1 + '</span></div>' +
    '<div class="float-panel fp-br"><strong>' + $p.s2 + '</strong><span>' + $p.l2 + '</span></div>' +
    '</div>'
  $t = [regex]::Replace($t, '<div class="hero-art">.*?</svg>\s*</div>', $block.Replace('$','$$'), $rxOpt)
  [System.IO.File]::WriteAllText($f, $t, $enc)
  Write-Output ('done: ' + $p.file)
}

# bump cache version
Get-ChildItem -Path $root -Filter *.html -Recurse | Where-Object { $_.FullName -notmatch '\\\.claude\\' } | ForEach-Object {
  $t = [System.IO.File]::ReadAllText($_.FullName)
  $t = $t.Replace('style.css?v=3', 'style.css?v=4').Replace('main.js?v=3', 'main.js?v=4')
  [System.IO.File]::WriteAllText($_.FullName, $t, $enc)
}
Write-Output 'cache version bumped to v=4'
