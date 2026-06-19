// Clinic of AI — shared interactions

// Mobile nav toggle
const toggle = document.querySelector(".nav-toggle");
const links = document.querySelector(".nav-links");
if (toggle && links) {
  toggle.addEventListener("click", () => links.classList.toggle("open"));
}

// Scroll progress bar
const progress = document.createElement("div");
progress.className = "scroll-progress";
document.body.appendChild(progress);
window.addEventListener(
  "scroll",
  () => {
    const max = document.documentElement.scrollHeight - window.innerHeight;
    progress.style.transform = `scaleX(${max > 0 ? window.scrollY / max : 0})`;
  },
  { passive: true }
);

// Mouse tilt on hero illustrations / photos
document.querySelectorAll(".hero-art").forEach((art) => {
  art.addEventListener("mousemove", (e) => {
    const r = art.getBoundingClientRect();
    const x = (e.clientX - r.left) / r.width - 0.5;
    const y = (e.clientY - r.top) / r.height - 0.5;
    art.style.setProperty("--tiltY", `${x * 6}deg`);
    art.style.setProperty("--tiltX", `${-y * 6}deg`);
  });
  art.addEventListener("mouseleave", () => {
    art.style.setProperty("--tiltY", "0deg");
    art.style.setProperty("--tiltX", "0deg");
  });
});

// Stagger reveal animations inside grids
document.querySelectorAll(".grid-3, .grid-2, .stats, .steps, .pricing-grid").forEach((grid) => {
  [...grid.children].forEach((child, i) => {
    if (child.classList.contains("reveal")) {
      child.style.transitionDelay = `${Math.min(i * 0.1, 0.5)}s`;
    }
  });
});

// Reveal-on-scroll
const observer = new IntersectionObserver(
  (entries) => {
    for (const e of entries) {
      if (e.isIntersecting) {
        e.target.classList.add("in");
        observer.unobserve(e.target);
      }
    }
  },
  { threshold: 0.12 }
);
document.querySelectorAll(".reveal").forEach((el) => observer.observe(el));

// "Video" players — SVG scenes or Ken Burns photos with play/pause
document.querySelectorAll(".video-shell").forEach((shell) => {
  const svg = shell.querySelector("svg");
  const btn = shell.querySelector(".vbtn");
  if (!btn) return;
  let playing = true;
  btn.addEventListener("click", () => {
    playing = !playing;
    if (playing) {
      if (svg) svg.unpauseAnimations();
      shell.classList.remove("paused");
      btn.textContent = "❚❚";
    } else {
      if (svg) svg.pauseAnimations();
      shell.classList.add("paused");
      btn.textContent = "►";
    }
  });
});

// Forms: send via FormSubmit (static-site backend), then show the success state.
// Works offline/in-demo too — the success card shows even if the network call fails.
document.querySelectorAll(".form-card form").forEach((form) => {
  form.addEventListener("submit", (e) => {
    e.preventDefault();
    if (!form.checkValidity()) {
      form.reportValidity();
      return;
    }
    const card = form.closest(".form-card");
    const nameField = form.querySelector('input[name="name"]');
    const slot = card.querySelector(".success-name");
    if (slot && nameField && nameField.value.trim()) {
      slot.textContent = nameField.value.trim().split(" ")[0] + ", ";
    }

    // fire-and-forget delivery to hello@clinicofai.com
    try {
      const data = new FormData(form);
      data.append("_subject", "Clinic of AI — " + (document.title || "website form"));
      data.append("_template", "table");
      fetch("https://formsubmit.co/ajax/hello@clinicofai.com", {
        method: "POST",
        body: data,
        headers: { Accept: "application/json" },
      }).catch(() => {});
    } catch (_) {}

    card.classList.add("submitted");
    card.scrollIntoView({ behavior: "smooth", block: "center" });
  });
});

// Animated counters for .stat strong[data-count]
const counterObs = new IntersectionObserver(
  (entries) => {
    for (const e of entries) {
      if (!e.isIntersecting) continue;
      counterObs.unobserve(e.target);
      const el = e.target;
      const target = parseFloat(el.dataset.count);
      const suffix = el.dataset.suffix || "";
      const dur = 1400;
      const start = performance.now();
      const step = (now) => {
        const p = Math.min((now - start) / dur, 1);
        const eased = 1 - Math.pow(1 - p, 3);
        const val = target * eased;
        el.textContent =
          (Number.isInteger(target) ? Math.round(val) : val.toFixed(1)) + suffix;
        if (p < 1) requestAnimationFrame(step);
      };
      requestAnimationFrame(step);
    }
  },
  { threshold: 0.4 }
);
document.querySelectorAll(".stat strong[data-count]").forEach((el) => counterObs.observe(el));

// Language toggle (EN ⇄ FR) — uses the googtrans cookie, which Google
// Translate honors on page load. Click FR -> set cookie + reload (page
// arrives translated). Click EN -> clear cookie + reload (back to original).
(() => {
  const btn = document.querySelector(".lang-btn");
  if (!btn) return;
  const cookieVal = (document.cookie.match(/(?:^|;\s*)googtrans=([^;]+)/) || [])[1] || "";
  const isFr = decodeURIComponent(cookieVal).indexOf("/fr") !== -1;

  if (isFr) {
    btn.classList.add("active");
    btn.querySelector("span").textContent = "EN";
    btn.title = "Back to English";
    // load the engine so the cookie takes effect on this page
    const host = document.createElement("div");
    host.id = "google_translate_element";
    document.body.appendChild(host);
    window.googleTranslateElementInit = () => {
      new google.translate.TranslateElement(
        { pageLanguage: "en", includedLanguages: "en,fr", autoDisplay: true },
        "google_translate_element"
      );
    };
    const s = document.createElement("script");
    s.src = "https://translate.google.com/translate_a/element.js?cb=googleTranslateElementInit";
    document.head.appendChild(s);
  }

  btn.addEventListener("click", () => {
    if (isFr) {
      // overwrite rather than delete — the engine re-creates deleted cookies
      document.cookie = "googtrans=/en/en;path=/";
      document.cookie = "googtrans=/en/en;path=/;domain=" + location.hostname;
      document.cookie = "googtrans=/en/en;path=/;domain=." + location.hostname;
    } else {
      document.cookie = "googtrans=/en/fr;path=/";
    }
    location.reload();
  });
})();

// Cookie consent banner (GDPR)
(() => {
  if (localStorage.getItem("coai-cookie-consent")) return;
  const prefix = location.pathname.includes("/industries/") ? "../" : "";
  const banner = document.createElement("div");
  banner.className = "cookie-banner";
  banner.innerHTML =
    "<p>We use a few essential cookies and anonymous analytics to improve the site. " +
    'See our <a href="' + prefix + 'privacy.html">privacy policy</a>.</p>' +
    '<button class="btn btn-primary" type="button">Accept</button>' +
    '<button class="btn btn-ghost" type="button">Essential only</button>';
  const [accept, essential] = banner.querySelectorAll("button");
  accept.addEventListener("click", () => {
    localStorage.setItem("coai-cookie-consent", "all");
    banner.remove();
  });
  essential.addEventListener("click", () => {
    localStorage.setItem("coai-cookie-consent", "essential");
    banner.remove();
  });
  document.body.appendChild(banner);
})();
