(() => {
  const industryKey = [...document.body.classList]
    .find((name) => name.startsWith("theme-"))
    ?.replace("theme-", "");

  const chains = {
    gastronomy: {
      name: "Gastronomy & Retail",
      modules: [
        ["POS & Reservations", "Live demand signals from every order and booking."],
        ["Demand Forecast", "Predict covers, footfall and product demand by hour."],
        ["Purchasing & Stock", "Buy the right quantities before service begins."],
        ["Menu & Pricing", "See margin, popularity and price opportunities clearly."],
        ["Staff Scheduling", "Match shifts to expected demand and team availability."],
        ["Guest Messaging", "Automate confirmations, offers and thoughtful follow-up."],
        ["Waste Tracking", "Spot recurring loss and turn leftovers into decisions."],
        ["Owner Dashboard", "One daily view of sales, margin, labour and waste."],
      ],
    },
    realestate: {
      name: "Real Estate",
      modules: [
        ["Portal Leads", "Unify inquiries from portals, web, email and WhatsApp."],
        ["Lead Scoring", "Surface the buyers and sellers most ready to move."],
        ["Instant Valuation", "Combine comparables and local signals into a clear range."],
        ["Listing Copilot", "Create, translate and improve listing content quickly."],
        ["Viewing Scheduler", "Coordinate calendars, reminders and follow-up automatically."],
        ["Market Intelligence", "Read street-level supply, demand and pricing signals."],
        ["Documents & CRM", "Keep every client, mandate and document in one flow."],
        ["Transaction Analytics", "Track conversion, velocity and revenue by office."],
      ],
    },
    hospitality: {
      name: "Hospitality",
      modules: [
        ["PMS & Channels", "Keep rooms, rates and availability synchronized."],
        ["Dynamic Pricing", "Adapt room rates to demand, events and booking pace."],
        ["Digital Concierge", "Answer guest questions and requests around the clock."],
        ["Housekeeping", "Prioritise rooms and coordinate turnarounds in real time."],
        ["Maintenance", "Catch issues early and route work to the right person."],
        ["Review Intelligence", "Turn guest feedback into precise operational actions."],
        ["Smart Upsell", "Offer relevant extras at the moments guests value them."],
        ["Owner Dashboard", "See occupancy, revenue and service quality together."],
      ],
    },
    agriculture: {
      name: "Agriculture",
      modules: [
        ["Field & Satellite Data", "Monitor crop health across every parcel."],
        ["Weather & Soil", "Combine forecasts with live ground conditions."],
        ["Smart Irrigation", "Apply water when and where crops need it."],
        ["Pest Detection", "Identify emerging threats before they spread."],
        ["Input Optimisation", "Target fertiliser and treatments with less waste."],
        ["Yield Forecast", "Plan capacity and cash flow with earlier estimates."],
        ["Harvest Planning", "Coordinate crews, equipment and the right harvest window."],
        ["Market Timing", "Match quality, demand and price signals before selling."],
      ],
    },
    manufacturing: {
      name: "Manufacturing",
      modules: [
        ["Machine Sensors", "Turn equipment signals into a live production picture."],
        ["Predictive Maintenance", "Service assets before failures interrupt the line."],
        ["Visual Quality", "Detect repeatable defects at production speed."],
        ["Production Planning", "Balance orders, capacity and changeovers intelligently."],
        ["Inventory & MRP", "Keep materials available without tying up excess cash."],
        ["Energy Intelligence", "Find avoidable consumption by machine and shift."],
        ["Safety Alerts", "Surface abnormal conditions before they become incidents."],
        ["Throughput Dashboard", "See bottlenecks, yield and delivery risk at a glance."],
      ],
    },
    professional: {
      name: "Professional Services",
      modules: [
        ["Client Intake", "Structure requests, checks and onboarding from first contact."],
        ["Document Ingest", "Turn files and correspondence into searchable matter context."],
        ["Assisted Drafting", "Build first drafts from approved firm knowledge."],
        ["Cited Research", "Return concise answers with sources your team can verify."],
        ["Workflow & Deadlines", "Route tasks and keep critical dates visible."],
        ["Time & Billing", "Capture work and reduce invoice friction."],
        ["Knowledge Search", "Find prior work without hunting across folders."],
        ["Human Approval", "Keep a named professional in control of every output."],
      ],
    },
  };

  const chain = chains[industryKey];
  if (!chain) return;

  const toolkit = [...document.querySelectorAll("section")].find((section) =>
    section.querySelector(".section-head .kicker")?.textContent.includes("toolkit")
  );
  if (!toolkit) return;

  const icon = (index) => {
    const paths = [
      '<path d="M4 7h16M6 7v12h12V7M9 4h6v3M9 11h6M9 15h4"/>',
      '<path d="M4 17l4-5 4 3 6-8M17 7h2v2"/><path d="M4 20h16"/>',
      '<circle cx="12" cy="12" r="7"/><path d="M12 8v4l3 2"/>',
      '<path d="M5 18V8l7-4 7 4v10M8 18v-6h8v6M3 20h18"/>',
      '<path d="M4 6h16v12H4zM8 10h8M8 14h5"/>',
      '<path d="M12 3v18M7 7l5-4 5 4M7 17l5 4 5-4"/>',
      '<path d="M4 19V9M10 19V5M16 19v-7M22 19H2"/>',
      '<circle cx="12" cy="12" r="8"/><path d="M8 12l2.5 2.5L16 9"/>',
    ];
    return `<svg viewBox="0 0 24 24" aria-hidden="true">${paths[index]}</svg>`;
  };

  const section = document.createElement("section");
  section.className = "value-chain-section";
  section.id = "value-chain";
  section.innerHTML = `
    <div class="wrap">
      <div class="section-head reveal">
        <span class="kicker">Connected value chain</span>
        <h2>One engine. <span class="grad-text">Every moving part connected.</span></h2>
        <p>Explore how the ${chain.name} system turns everyday operating signals into coordinated action.</p>
      </div>
      <div class="value-chain" aria-label="Clinic of AI ${chain.name} value chain">
        <svg class="chain-lines" viewBox="0 0 1000 620" preserveAspectRatio="none" aria-hidden="true">
          ${chain.modules.map((_, i) => {
            const end = [[140,120],[380,90],[620,90],[860,120],[140,500],[380,530],[620,530],[860,500]][i];
            return `<path class="chain-path chain-path-${i}" pathLength="1" d="M500 310 C500 ${end[1] < 310 ? 210 : 410}, ${end[0]} ${end[1] < 310 ? 210 : 410}, ${end[0]} ${end[1]}"/>`;
          }).join("")}
        </svg>
        <div class="chain-engine" tabindex="0">
          <span>Clinic of AI</span>
          <strong>${chain.name} Engine</strong>
          <i aria-hidden="true"></i>
        </div>
        <div class="chain-grid">
          ${chain.modules.map(([title, text], i) => `
            <article class="chain-card" tabindex="0" data-path="${i}">
              <div class="chain-icon">${icon(i)}</div>
              <h3>${title}</h3>
              <p>${text}</p>
            </article>`).join("")}
        </div>
      </div>
    </div>`;
  toolkit.before(section);

  const reduceMotion = matchMedia("(prefers-reduced-motion: reduce)").matches;
  const root = section.querySelector(".value-chain");
  const cards = [...root.querySelectorAll(".chain-card")];
  cards.forEach((card) => {
    const activate = () => root.dataset.active = card.dataset.path;
    const clear = () => delete root.dataset.active;
    card.addEventListener("mouseenter", activate);
    card.addEventListener("mouseleave", clear);
    card.addEventListener("focus", activate);
    card.addEventListener("blur", clear);
  });

  if (reduceMotion || !window.anime?.animate) {
    root.classList.add("chain-ready");
    return;
  }

  const run = () => {
    root.classList.add("chain-ready");
    anime.animate(root.querySelector(".chain-engine"), {
      opacity: [0, 1], scale: [0.86, 1], duration: 800, ease: "out(4)"
    });
    anime.animate(root.querySelectorAll(".chain-path"), {
      strokeDashoffset: [1, 0], opacity: [0, 0.5], delay: anime.stagger(70),
      duration: 950, ease: "inOut(3)"
    });
    anime.animate(cards, {
      opacity: [0, 1], translateY: [18, 0], scale: [0.96, 1],
      delay: anime.stagger(65, { start: 280 }), duration: 720, ease: "out(4)"
    });
    anime.animate(root.querySelector(".chain-engine i"), {
      scale: [0.6, 1.8], opacity: [0.5, 0], delay: 900, duration: 1700,
      loop: 3, ease: "out(3)"
    });
  };
  const reveal = new IntersectionObserver((entries) => {
    if (entries[0].isIntersecting) {
      reveal.disconnect();
      run();
    }
  }, { threshold: 0.22 });
  reveal.observe(root);
})();
