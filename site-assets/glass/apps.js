/* Apps by the same maker: shared by the home page icon groups and the Apps page.
   Reads site-data/developer-apps.json. One description card floats at the top layer (body),
   because each glass panel makes its own layer and would hide a card placed inside it. */
(() => {
  'use strict';
  const PLATS = [['mac', 'Mac'], ['ipad', 'iPad'], ['iphone', 'iPhone'], ['vision', 'Vision Pro']];
  const site = () => window.ForgePlaySite;
  const lang = () => (site() && site().getLocale && site().getLocale()) || document.documentElement.lang || 'en';
  const M = (key, fallback, vars) => {
    let s = (site() && site().message(key)) || fallback || '';
    if (vars) s = s.replace(/\{(\w+)\}/g, (m, k) => (k in vars ? vars[k] : m));
    return s;
  };
  const esc = (s) => String(s).replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
  const icon = (id) => 'site-assets/glass/img/apps/' + id + '.webp';
  const loc = (v) => { if (!v) return ''; const l = lang(); return v[l] || v.en || v.ko || ''; };
  const safeHref = (h) => (typeof h === 'string' && /^https:\/\/(apps\.apple\.com|facta-leopard\.github\.io)\//.test(h) ? h : '');
  let DATA = null;
  const load = () => DATA || (DATA = fetch(new URL('site-data/developer-apps.json', document.baseURI)).then((r) => { if (!r.ok) throw new Error('apps'); return r.json(); }));
  const platLabel = (p) => M({ mac: 'developerApps.platformMac', ipad: 'developerApps.platformIpad', iphone: 'developerApps.platformIphone', vision: 'developerApps.platformVision' }[p], (PLATS.find((x) => x[0] === p) || [p, p])[1]);
  const list = (d) => {
    const out = [];
    (d.apps || []).forEach((a) => { if (a.id !== 'forgeplay' && safeHref(a.href)) out.push({ id: a.id, n: a.name, plat: a.platform, href: safeHref(a.href), desc: loc(a.summaries), dev: false }); });
    (d.inDevelopment || []).forEach((a) => out.push({ id: a.id, n: a.name, plat: a.platform, href: safeHref(a.href), desc: loc(a.summaries), dev: true }));
    out.forEach((a) => { if (!a.desc) a.desc = M('glass.appComingSoon', 'Coming soon.'); });
    return out;
  };
  let byId = {};

  // the single floating card
  let card = null, owner = null, hideT = 0;
  const still = matchMedia('(prefers-reduced-motion: reduce)').matches;
  const ensure = () => {
    if (card) return card;
    card = document.createElement('div');
    card.className = 'app-float'; card.setAttribute('role', 'group'); card.dataset.open = 'false';
    document.body.appendChild(card);
    card.addEventListener('pointerenter', () => clearTimeout(hideT));
    card.addEventListener('pointerleave', (e) => { if (e.pointerType === 'mouse' && card.dataset.mode === 'tap') later(); });
    card.addEventListener('focusout', (e) => { if (!card.contains(e.relatedTarget) && !(owner && owner.contains(e.relatedTarget))) hide(); });
    return card;
  };
  const place = () => {
    if (!card || !owner) return;
    const r = owner.getBoundingClientRect();
    const w = card.offsetWidth || 232, m = 10;
    let left = r.left + r.width / 2 - w / 2;
    left = Math.max(m, Math.min(left, document.documentElement.clientWidth - w - m));
    card.style.left = (left + window.scrollX) + 'px';
    card.style.top = (r.top - 14 + window.scrollY) + 'px';
    card.style.setProperty('--ox', (r.left + r.width / 2 - left) + 'px');
  };
  const show = (cell, interactive) => {
    clearTimeout(hideT);
    const a = byId[cell.dataset.app]; if (!a) return;
    ensure();
    const mode = interactive ? 'tap' : 'peek';
    if (owner !== cell || card.dataset.mode !== mode) {
      if (owner) { owner.dataset.open = 'false'; const b = owner.querySelector('button.app-btn'); if (b) b.setAttribute('aria-expanded', 'false'); }
      card.setAttribute('aria-label', a.n);
      const linkText = a.dev ? M('glass.appIntroLink', 'Open the intro page ›') : M('glass.appStoreLink', 'View on the App Store ›');
      const tail = !a.href ? '' : interactive ? '<a class="lnk" href="' + a.href + '" target="_blank" rel="noopener noreferrer">' + esc(linkText) + '</a>'
        : '<span class="app-hint">' + esc(a.dev ? M('glass.appHintIntro', 'Click to open the intro page') : M('glass.appHintStore', 'Click to open it on the App Store')) + '</span>';
      card.innerHTML = '<img class="app-ic app-ic-l" src="' + icon(a.id) + '" alt=""><strong>' + esc(a.n) + '</strong><p>' + esc(a.desc) + '</p>' + tail;
      card.dataset.mode = mode;
      const moved = owner !== cell;
      owner = cell;
      if (moved && card.dataset.open === 'true' && !still) { card.dataset.open = 'false'; void card.offsetWidth; }
    }
    document.querySelectorAll('.app-cell[data-open="true"]').forEach((c) => { if (c !== cell) { c.dataset.open = 'false'; const x = c.querySelector('button.app-btn'); if (x) x.setAttribute('aria-expanded', 'false'); } });
    owner.dataset.open = 'true';
    const b = owner.querySelector('button.app-btn'); if (b) b.setAttribute('aria-expanded', 'true');
    place();
    card.dataset.open = 'true';
  };
  const hide = () => {
    clearTimeout(hideT);
    if (!card || !owner) return;
    card.dataset.open = 'false'; owner.dataset.open = 'false';
    const b = owner.querySelector('button.app-btn'); if (b) b.setAttribute('aria-expanded', 'false');
    owner = null;
  };
  const later = () => { clearTimeout(hideT); hideT = setTimeout(hide, 140); };
  window.addEventListener('resize', place);
  document.addEventListener('keydown', (e) => { if (e.key === 'Escape' && owner) { const b = owner.querySelector('.app-btn'); hide(); if (b) b.focus(); } });
  document.addEventListener('click', (e) => { if (owner && !e.target.closest('.app-cell') && !(card && card.contains(e.target))) hide(); });

  let lastType = 'mouse';
  const wired = new WeakSet();
  const wire = (host) => {
    if (wired.has(host)) return; wired.add(host);
    host.addEventListener('pointerdown', (e) => { lastType = e.pointerType || 'mouse'; });
    host.addEventListener('pointerover', (e) => {
      if (e.pointerType !== 'mouse') return;
      const c = e.target.closest('.app-cell'); if (c && host.contains(c) && (owner !== c || card.dataset.open !== 'true')) show(c, false);
    });
    host.addEventListener('pointerout', (e) => {
      if (e.pointerType !== 'mouse') return;
      const c = e.target.closest('.app-cell');
      if (c && !c.contains(e.relatedTarget) && !(card && card.contains(e.relatedTarget))) later();
    });
    host.addEventListener('click', (e) => {
      const b = e.target.closest('.app-btn'); if (!b || !host.contains(b)) return;
      const c = b.closest('.app-cell');
      const isLink = b.tagName === 'A';
      if (lastType === 'mouse' || e.detail === 0) { if (!isLink) { e.preventDefault(); show(c, false); } return; }
      const open = owner === c && card && card.dataset.open === 'true';
      if (!open) { e.preventDefault(); show(c, true); }
      else if (!isLink) { e.preventDefault(); hide(); }
    });
    host.addEventListener('focusin', (e) => { const c = e.target.closest('.app-cell'); if (c && e.target.matches(':focus-visible')) show(c, false); });
    host.addEventListener('focusout', (e) => { if (owner && !owner.contains(e.relatedTarget) && !(card && card.contains(e.relatedTarget))) later(); });
  };

  const cell = (a) => {
    const inner = '<img class="app-ic" src="' + icon(a.id) + '" alt="" loading="lazy"><span class="app-nm">' + esc(a.n) + '</span>';
    const open = a.href ? '<a class="app-btn" href="' + a.href + '" target="_blank" rel="noopener noreferrer" aria-label="' + esc(a.n + ', ' + a.desc) + '">' + inner + '</a>'
      : '<button type="button" class="app-btn" aria-expanded="false" aria-label="' + esc(a.n + ', ' + a.desc) + '">' + inner + '</button>';
    return '<div class="app-cell' + (a.dev ? ' app-dev' : '') + '" data-open="false" data-app="' + esc(a.id) + '">' + open + '</div>';
  };

  const fail = (el) => { if (el) el.innerHTML = '<p class="note center">' + esc(M('developerApps.dataError', 'The app list could not be loaded.')) + '</p>'; };

  // Home: icon groups per platform + in development
  const renderIcons = (groupsEl, devEl) => {
    const draw = () => load().then((d) => {
      hide();
      const all = list(d); byId = {}; all.forEach((a) => { byId[a.id] = a; });
      if (groupsEl) {
        groupsEl.innerHTML = PLATS.map(([p]) => {
          const items = all.filter((a) => !a.dev && a.plat === p);
          return items.length ? '<div class="app-group gcard"><h3 class="app-plat">' + esc(platLabel(p)) + '</h3><div class="app-grid">' + items.map(cell).join('') + '</div></div>' : '';
        }).join('');
        wire(groupsEl);
      }
      if (devEl) { devEl.innerHTML = all.filter((a) => a.dev).map(cell).join(''); wire(devEl); }
    }).catch(() => fail(groupsEl));
    draw();
    document.addEventListener('forgeplay:localechange', draw);
  };

  // Apps page: cards per platform, description and link visible
  const renderCards = (el, ids) => {
    const draw = () => load().then((d) => {
      const all = list(d);
      const groups = PLATS.map(([p]) => [p, platLabel(p), all.filter((a) => !a.dev && a.plat === p)]).filter((g) => g[2].length);
      groups.push(['dev', M('developerApps.inDevelopment', 'In development'), all.filter((a) => a.dev)]);
      el.innerHTML = groups.map(([p, label, items]) => '<section class="ap-group" id="ap-' + p + '" aria-label="' + esc(label) + '"><h2 class="ap-plat">' + esc(label) + '<span class="ap-n">' + items.length + '</span></h2>' +
        '<div class="ap-grid gcard">' + items.map((a) => {
          const inner = '<img class="ap-ic" src="' + icon(a.id) + '" alt="" loading="lazy"><span class="ap-txt"><strong>' + esc(a.n) + '</strong><span>' + esc(a.desc) + '</span>' +
            (a.href ? '<em>' + esc(a.dev ? M('glass.appIntroShort', 'Intro page ↗') : M('glass.appStoreShort', 'App Store ↗')) + '</em>' : '<em class="muted">' + esc(M('glass.appSoon', 'Coming soon')) + '</em>') + '</span>';
          return a.href ? '<a class="ap-item' + (a.dev ? ' ap-dev' : '') + '" href="' + a.href + '" target="_blank" rel="noopener noreferrer">' + inner + '</a>'
            : '<div class="ap-item ap-dev" tabindex="0">' + inner + '</div>';
        }).join('') + '</div></section>').join('');
      if (window.FPLens) el.querySelectorAll('.ap-grid').forEach((g) => window.FPLens(g, '.ap-item', { padX: 0, padY: 0, cls: 'lens-row lens-card', flow: 'apps' }));
      if (location.hash) { const t = document.getElementById(location.hash.slice(1)); if (t && el.contains(t)) t.scrollIntoView(); }
    }).catch(() => fail(el));
    draw();
    document.addEventListener('forgeplay:localechange', draw);
  };

  window.FPApps = { renderIcons, renderCards };
})();
