/* ForgePlay Liquid Glass shell behaviour.
   The top bar and footer are plain HTML in every page (translated by site.js through data-i18n).
   This file adds: the sliding glass lens under the menu, the language list, Fopl's keyring,
   the floating back-to-top button, the FLEO board window behind the Feedback button,
   and window.FPLens for other button groups and lists. */
(() => {
  'use strict';
  const doc = document.documentElement;
  const page = document.body.dataset.page || 'home';
  const still = matchMedia('(prefers-reduced-motion: reduce)').matches;
  const LANGS = [['ko', '한국어'], ['en', 'English'], ['de', 'Deutsch'], ['es', 'Español'], ['fr', 'Français'], ['ja', '日本語'], ['zh-Hans', '简体中文'], ['zh-Hant', '繁體中文']];
  const currentLang = () => {
    const code = (window.ForgePlaySite && window.ForgePlaySite.getLocale && window.ForgePlaySite.getLocale()) || doc.lang || 'en';
    return LANGS.some((l) => l[0] === code) ? code : 'en';
  };
  const langName = (code) => (LANGS.find((l) => l[0] === code) || LANGS[1])[1];

  // Browser chrome colour follows the page background (site-theme.js paints its own colour; this runs after it)
  const darkQ = matchMedia('(prefers-color-scheme: dark)');
  const paintChrome = () => document.querySelectorAll('meta[name="theme-color"]').forEach((m) => {
    const media = m.getAttribute('media') || '';
    m.setAttribute('content', /dark/.test(media) || (!media && darkQ.matches) ? '#141618' : '#fefeff');
  });
  paintChrome();
  document.addEventListener('DOMContentLoaded', paintChrome);
  darkQ.addEventListener('change', () => setTimeout(paintChrome, 0));

  /* ── Raised buttons: keep the pressed look for at least 110ms, so a very quick tap still shows the key going down ── */
  document.addEventListener('pointerdown', (e) => {
    if (e.button !== 0 || !e.target.closest) return;
    const key = e.target.closest('button, a, [role="button"]');
    if (!key) return;
    const t0 = performance.now();
    key.classList.add('is-pressed');
    const up = () => {
      removeEventListener('pointerup', up, true); removeEventListener('pointercancel', up, true);
      setTimeout(() => key.classList.remove('is-pressed'), Math.max(0, 110 - (performance.now() - t0)));
    };
    addEventListener('pointerup', up, true); addEventListener('pointercancel', up, true);
  }, true);

  /* ── Menu: one glass lens slides under whichever item the pointer or focus is on ── */
  const links = document.querySelector('.navlinks');
  let moveTo = () => {};
  let cur = null;
  if (links) {
    const glass = links.querySelector('.nl-glass');
    const pills = Array.from(links.querySelectorAll('.pill'));
    pills.forEach((p) => p.removeAttribute('aria-current'));
    cur = pills.find((p) => p.dataset.navPage === page) || null;
    if (cur) cur.setAttribute('aria-current', 'page');
    const brand = document.querySelector('.navbar .brand');
    if (brand && page === 'home') brand.setAttribute('aria-current', 'page');
    let shown = null;
    moveTo = (el, instant) => {
      if (!glass) return;
      if (!el) { glass.classList.remove('on'); shown = null; pills.forEach((p) => p.classList.remove('lit')); return; }
      const x = el.offsetLeft, w = el.offsetWidth;
      if (instant || !glass.classList.contains('on')) {
        glass.style.transition = 'none';
        glass.style.transform = 'translateX(' + x + 'px)'; glass.style.width = w + 'px';
        void glass.offsetWidth; glass.style.transition = '';
      } else if (el !== shown) {
        glass.style.transform = 'translateX(' + x + 'px)'; glass.style.width = w + 'px';
        if (!still) { const i = glass.firstElementChild; i.classList.remove('wob'); void i.offsetWidth; i.classList.add('wob'); }
      }
      glass.classList.add('on');
      glass.classList.toggle('cur', el === cur);
      pills.forEach((p) => p.classList.toggle('lit', p === el));
      shown = el;
    };
    const rest = () => moveTo(cur, false);
    pills.forEach((p) => {
      p.addEventListener('pointerenter', () => moveTo(p));
      p.addEventListener('focus', () => moveTo(p));
      p.addEventListener('pointerdown', () => { moveTo(p); p.classList.add('down'); });
      ['pointerup', 'pointerleave', 'pointercancel'].forEach((ev) => p.addEventListener(ev, () => p.classList.remove('down')));
    });
    links.addEventListener('pointerleave', rest);
    links.addEventListener('focusout', (e) => { if (!links.contains(e.relatedTarget)) rest(); });
    const again = () => moveTo(shown || cur, true);
    window.addEventListener('resize', again);
    if (document.fonts && document.fonts.ready) document.fonts.ready.then(again);
    document.addEventListener('forgeplay:localechange', () => requestAnimationFrame(again));
    requestAnimationFrame(() => {
      if (cur) { links.scrollLeft = cur.offsetLeft - (links.clientWidth - cur.offsetWidth) / 2; moveTo(cur, true); }
    });
  }

  /* ── Language list: drives the site's own language select ── */
  const btn = document.querySelector('.lang-btn');
  const menu = document.getElementById('fp-lang-menu');
  const wrapEl = document.querySelector('.navwrap');
  const select = document.querySelector('.navbar [data-language-select]');
  if (btn && menu && wrapEl) {
    const opts = Array.from(menu.querySelectorAll('.lang-opt'));
    const label = btn.querySelector('.lang-cur');
    const sync = () => {
      const code = currentLang();
      if (label) label.textContent = langName(code);
      opts.forEach((o) => o.setAttribute('aria-selected', String(o.dataset.lang === code)));
    };
    const place = () => {
      const b = btn.getBoundingClientRect(), w = wrapEl.getBoundingClientRect();
      menu.style.right = Math.max(8, w.right - b.right - 8) + 'px';
      menu.style.top = (b.bottom - w.top + 10) + 'px';
    };
    const open = (focusSel) => {
      place(); menu.dataset.open = 'true'; btn.setAttribute('aria-expanded', 'true');
      const target = focusSel ? opts.find((o) => o.dataset.lang === currentLang()) : null;
      if (target) setTimeout(() => target.focus(), still ? 0 : 120);
    };
    const close = (back) => { menu.dataset.open = 'false'; btn.setAttribute('aria-expanded', 'false'); if (back) btn.focus(); };
    btn.addEventListener('click', (e) => { e.stopPropagation(); menu.dataset.open === 'true' ? close() : open(e.detail === 0); });
    btn.addEventListener('keydown', (e) => { if (e.key === 'ArrowDown') { e.preventDefault(); open(true); } });
    document.addEventListener('click', (e) => { if (menu.dataset.open === 'true' && !menu.contains(e.target)) close(); });
    window.addEventListener('resize', () => { if (menu.dataset.open === 'true') place(); });
    menu.addEventListener('keydown', (e) => {
      const i = opts.indexOf(document.activeElement);
      if (e.key === 'Escape') { e.preventDefault(); close(true); }
      else if (e.key === 'ArrowDown') { e.preventDefault(); opts[(i + 1) % opts.length].focus(); }
      else if (e.key === 'ArrowUp') { e.preventDefault(); opts[(i - 1 + opts.length) % opts.length].focus(); }
      else if (e.key === 'Tab') close();
    });
    opts.forEach((o) => o.addEventListener('click', (e) => {
      e.stopPropagation();
      const code = o.dataset.lang;
      close(true);
      if (select && select.value !== code) {
        select.value = code;
        select.dispatchEvent(new Event('change', { bubbles: true }));
      }
      sync();
    }));
    document.addEventListener('forgeplay:localechange', sync);
    sync();
  }

  /* ── Feedback: the top bar button opens the FLEO board in a window.
     The board is an old dial-up style BBS, so the window opens like a modem call: the screen powers on,
     the modem dials and connects, then the board is drawn. Click or press a key to skip.
     Opening a page at #board (the ForgePlay app's report button uses /ForgePlay/#board) opens the same window.
     The board follows the site language: ?lang= on first load, then a fleo-board-lang message on each change,
     and a language picked in the board's own menu switches the site too.
     The link still goes to GitHub Issues if this script does not run or the visitor opens it in a new tab. ── */
  const ask = document.querySelector('.navbar .nav-ask');
  const shellSrc = document.currentScript && document.currentScript.src;
  if (ask && shellSrc) {
    const BOARD = 'https://board.129-225-142-139.sslip.io/';
    const BOARD_ORIGIN = new URL(BOARD).origin;
    const BOARD_LANG = { ko: 'ko', en: 'en', de: 'de', es: 'es', fr: 'fr', ja: 'ja', 'zh-Hans': 'zh', 'zh-Hant': 'zh-TW' };
    // board title, status while dialling, connected line
    const DIAL_TEXT = {
      ko: ['FLEO 게시판', '접속', 'FLEO 게시판에 연결되었습니다.'],
      en: ['FLEO board', 'Connecting', 'Connected to the FLEO board.'],
      de: ['FLEO-Board', 'Verbinde', 'Mit dem FLEO-Board verbunden.'],
      es: ['Tablón de FLEO', 'Conectando', 'Conectado al tablón de FLEO.'],
      fr: ['Forum FLEO', 'Connexion', 'Connecté au forum FLEO.'],
      ja: ['FLEO掲示板', '接続中', 'FLEO掲示板に接続しました。'],
      'zh-Hans': ['FLEO 留言板', '连接中', '已连接到 FLEO 留言板。'],
      'zh-Hant': ['FLEO 留言板', '連線中', '已連線到 FLEO 留言板。']
    };
    const dialText = () => DIAL_TEXT[currentLang()] || DIAL_TEXT.en;
    const css = document.createElement('link');
    css.rel = 'stylesheet'; css.href = new URL('fleo-board.css?v=20261221-board3', shellSrc).href;
    document.head.appendChild(css);
    const msg = (key, fallback) => (window.ForgePlaySite && window.ForgePlaySite.message(key)) || fallback;
    // [text, ms per character (0 = all at once), pause after, colour class]
    const FIRST_CALL = [['ATZ', 45, 220], ['\nOK', 0, 300], ['\nATDT 01410', 60, 260], ['\nDIALING', 0, 120, 'dim'], ['......', 190, 240, 'dim'],
      ['\nCONNECT 14400/ARQ/V42BIS', 0, 420, 'hi'], ['\n\n', 0, 0], ['', 45, 0, 'cy']];
    const REDIAL = [['ATDT 01410', 30, 160], ['\nCONNECT 14400', 0, 260, 'hi']];
    let dlg = null, frame = null, title = null, x = null, board = null, dial = null, term = null;
    let calls = 0, loaded = false, waiting = false, timer = 0, run = 0;
    const label = () => {
      const [name, status] = dialText();
      title.textContent = ask.textContent.trim() || msg('glass.navFeedback', 'Feedback');
      x.setAttribute('aria-label', msg('compat.close', 'Close'));
      frame.title = name;
      dial.querySelector('.fb-bar-name').textContent = name;
      dial.querySelector('.fb-bar-status').textContent = status;
    };
    const boardSrc = () => BOARD + '?lang=' + encodeURIComponent(BOARD_LANG[currentLang()] || 'en');
    const tellBoard = () => {
      if (frame && frame.src && frame.contentWindow) frame.contentWindow.postMessage({ type: 'fleo-board-lang', lang: BOARD_LANG[currentLang()] || 'en' }, BOARD_ORIGIN);
    };
    const stop = () => { run++; clearTimeout(timer); waiting = false; };
    const reveal = () => {
      if (dial.hidden || dial.classList.contains('out')) return;
      stop();
      if (still) { dial.hidden = true; return; }
      dial.classList.add('out');
    };
    const play = (steps, done) => {
      const me = ++run;
      let i = 0, j = 0, span = null;
      const tick = () => {
        if (me !== run) return;
        const step = steps[i];
        if (!step) { done(); return; }
        const [line, per, pause, cls] = step;
        if (!j) { span = document.createElement('span'); if (cls) span.className = cls; term.appendChild(span); }
        if (!per) j = line.length; else j++;
        span.textContent = line.slice(0, j);
        if (j >= line.length) { i++; j = 0; timer = setTimeout(tick, pause); } else timer = setTimeout(tick, per);
      };
      tick();
    };
    const call = () => {
      stop();
      if (still) { dial.hidden = true; return; }
      term.textContent = '';
      dial.classList.remove('out');
      dial.hidden = false;
      board.classList.remove('fb-crt'); void board.offsetWidth; board.classList.add('fb-crt');
      const first = calls === 0;
      const me = run;
      timer = setTimeout(() => {
        if (me !== run) return;
        if (first) FIRST_CALL[FIRST_CALL.length - 1][0] = dialText()[2];
        play(first ? FIRST_CALL : REDIAL, () => {
          if (loaded) { timer = setTimeout(reveal, 300); return; }
          waiting = true; timer = setTimeout(reveal, 3000); // never hold the board back for long if it loads slowly
        });
      }, 280);
    };
    const build = () => {
      dlg = document.createElement('dialog');
      dlg.className = 'fb-modal';
      dlg.setAttribute('aria-labelledby', 'fb-title');
      dlg.innerHTML = '<div class="fb-card gcard"><div class="fb-head"><strong class="fb-title" id="fb-title"></strong>'
        + '<a class="fb-gh" href="' + ask.href + '" target="_blank" rel="noopener noreferrer">GitHub ↗</a>'
        + '<button type="button" class="fb-x"><span aria-hidden="true">✕</span></button></div>'
        + '<div class="fleo-board"><iframe title="FLEO 게시판" referrerpolicy="no-referrer"></iframe>'
        + '<div class="fb-dial" aria-hidden="true" hidden><div class="fb-scr"><div class="fb-bar"><span class="fb-bar-name"></span><span class="fb-bar-status"></span></div>'
        + '<pre class="fb-term"></pre></div></div></div></div>';
      document.body.appendChild(dlg);
      frame = dlg.querySelector('iframe'); title = dlg.querySelector('.fb-title'); x = dlg.querySelector('.fb-x');
      board = dlg.querySelector('.fleo-board'); dial = dlg.querySelector('.fb-dial'); term = dlg.querySelector('.fb-term');
      label();
      document.addEventListener('forgeplay:localechange', () => { label(); tellBoard(); });
      frame.addEventListener('load', () => { loaded = true; if (waiting) reveal(); });
      dial.addEventListener('click', reveal);
      dial.addEventListener('animationend', () => { if (dial.classList.contains('out')) { dial.hidden = true; dial.classList.remove('out'); } });
      dlg.addEventListener('keydown', (e) => { if (!dial.hidden && !['Tab', 'Escape', 'Shift'].includes(e.key)) reveal(); });
      x.addEventListener('click', () => dlg.close());
      dlg.addEventListener('click', (e) => { if (e.target === dlg) dlg.close(); });
      dlg.addEventListener('close', () => {
        stop(); doc.classList.remove('fb-open'); ask.focus();
        if (location.hash === '#board') history.replaceState(null, '', location.pathname + location.search);
      });
    };
    const openBoard = () => {
      if (typeof HTMLDialogElement !== 'function') return false;
      if (!dlg) build();
      if (dlg.open) return true;
      if (!frame.src) frame.src = boardSrc(); // loads on first open, then stays so a half-written post survives closing
      doc.classList.add('fb-open');
      dlg.showModal();
      x.focus();
      call();
      calls++;
      return true;
    };
    ask.addEventListener('click', (e) => {
      if (e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
      if (openBoard()) e.preventDefault();
    });
    window.addEventListener('message', (e) => {
      if (e.origin !== BOARD_ORIGIN || !e.data || e.data.type !== 'fleo-board-lang') return;
      const code = Object.keys(BOARD_LANG).find((k) => BOARD_LANG[k] === e.data.lang);
      const select = document.querySelector('.navbar [data-language-select]');
      if (!code || code === currentLang() || !select) return;
      select.value = code;
      select.dispatchEvent(new Event('change', { bubbles: true }));
    });
    const fromHash = () => { if (location.hash === '#board') openBoard(); };
    window.addEventListener('hashchange', fromHash);
    fromHash();
  }

  /* ── Back to top ── */
  const fab = document.createElement('a');
  fab.className = 'fab-top'; fab.href = '#main';
  const fabLabel = () => (window.ForgePlaySite && window.ForgePlaySite.message('glass.backToTop')) || 'Back to top';
  fab.setAttribute('aria-label', fabLabel());
  fab.innerHTML = '<svg width="18" height="18" viewBox="0 0 18 18" aria-hidden="true"><path d="M9 14.5V3.5M4 8.5 9 3.5l5 5" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"/></svg>';
  fab.addEventListener('click', (e) => { e.preventDefault(); window.scrollTo({ top: 0, behavior: still ? 'auto' : 'smooth' }); });
  document.body.appendChild(fab);
  document.addEventListener('forgeplay:localechange', () => fab.setAttribute('aria-label', fabLabel()));
  const topCheck = () => {
    const show = (window.scrollY || 0) > 560 || doc.scrollHeight <= window.innerHeight + 40;
    fab.dataset.show = show ? 'true' : 'false';
  };
  window.addEventListener('scroll', topCheck, { passive: true });
  window.addEventListener('resize', topCheck, { passive: true });
  window.addEventListener('load', topCheck);
  topCheck();
  document.addEventListener('touchstart', () => {}, { passive: true }); // lets :active show on touch

  /* ── Fopl keyring: a damped pendulum. A tap gives it a push; a change in scroll speed nudges it ── */
  const tap = document.querySelector('.kr-tap');
  if (tap && !still) {
    const k = { th: 0, w: 0, run: false, last: 0, sy: window.scrollY || 0, sv: 0, st: 0, dir: 1 };
    const G = 20, C = 1.3, WMAX = 1.1, THMAX = 0.28;
    const clamp = (v, a) => Math.max(-a, Math.min(a, v));
    const step = (t) => {
      const dt = Math.min(0.032, k.last ? (t - k.last) / 1000 : 0.016); k.last = t;
      k.w = clamp(k.w + (-G * Math.sin(k.th) - C * k.w) * dt, WMAX);
      k.th = clamp(k.th + k.w * dt, THMAX);
      if (Math.abs(k.th) < 0.0015 && Math.abs(k.w) < 0.004) { k.th = 0; k.w = 0; k.run = false; tap.style.transform = ''; return; }
      tap.style.transform = 'rotate(' + (k.th * 57.2958).toFixed(3) + 'deg)';
      requestAnimationFrame(step);
    };
    const kick = (dw) => { k.w = clamp(k.w + clamp(dw, 0.75), WMAX); if (!k.run) { k.run = true; k.last = 0; requestAnimationFrame(step); } };
    tap.addEventListener('click', () => { k.dir = -k.dir; kick(0.6 * k.dir); });
    window.addEventListener('scroll', () => {
      const now = performance.now(), y = window.scrollY || 0;
      const dtt = Math.max(16, now - (k.st || now - 16));
      const v = (y - k.sy) / dtt, a = v - k.sv;
      k.sy = y; k.sv = v; k.st = now;
      kick(clamp(a * 0.12, 0.18));
    }, { passive: true });
  }

  /* ── The same sliding glass for button groups and list rows ──
     host gets a lens behind its items; it follows pointer/focus and returns to `rest` (the selected item). */
  let lastLens = null;
  const lens = (host, sel, o) => {
    if (!host || host.__fpLens) return null;
    o = o || {};
    const padX = o.padX || 0, padY = o.padY || 0;
    host.__fpLens = true;
    host.classList.add('has-lens');
    const g = document.createElement('span');
    g.className = 'lens' + (o.cls ? ' ' + o.cls : ''); g.setAttribute('aria-hidden', 'true'); g.innerHTML = '<i></i>';
    const mount = () => { if (g.parentNode !== host) host.insertBefore(g, host.firstChild); };
    mount();
    let shown = null;
    const restEl = () => (o.rest ? host.querySelector(o.rest) : null);
    const items = () => Array.from(host.querySelectorAll(sel));
    const place = (el, instant) => {
      mount();
      if (!el || !host.contains(el) || !el.offsetWidth) {
        if (g.classList.contains('on') && o.flow) lastLens = { r: g.getBoundingClientRect(), t: performance.now(), flow: o.flow };
        g.classList.remove('on'); shown = null; items().forEach((x) => x.classList.remove('lens-lit')); return;
      }
      const h = host.getBoundingClientRect(), r = el.getBoundingClientRect();
      const x = r.left - h.left - host.clientLeft + host.scrollLeft - padX;
      const y = r.top - h.top - host.clientTop + host.scrollTop - padY;
      const w = r.width + padX * 2, hh = r.height + padY * 2;
      const set = () => { g.style.transform = 'translate(' + x + 'px,' + y + 'px)'; g.style.width = w + 'px'; g.style.height = hh + 'px'; };
      const from = !instant && !g.classList.contains('on') && o.flow && lastLens && lastLens.flow === o.flow && performance.now() - lastLens.t < 450 ? lastLens.r : null;
      if (from) {
        g.style.transition = 'none';
        g.style.transform = 'translate(' + (from.left - h.left - host.clientLeft + host.scrollLeft) + 'px,' + (from.top - h.top - host.clientTop + host.scrollTop) + 'px)';
        g.style.width = from.width + 'px'; g.style.height = from.height + 'px';
        g.classList.add('on'); void g.offsetWidth; g.style.transition = ''; set();
        lastLens = null;
      } else if (instant || !g.classList.contains('on')) {
        g.style.transition = 'none'; set(); void g.offsetWidth; g.style.transition = '';
      } else {
        const moved = el !== shown; set();
        if (moved && !still) { const i = g.firstElementChild; i.classList.remove('wob'); void i.offsetWidth; i.classList.add('wob'); }
      }
      g.classList.add('on');
      g.classList.toggle('cur', !!o.rest && el === restEl());
      items().forEach((x) => x.classList.toggle('lens-lit', x === el));
      shown = el;
    };
    const pick = (t) => { const el = t && t.closest ? t.closest(sel) : null; return el && host.contains(el) ? el : null; };
    const back = () => place(restEl(), false);
    host.addEventListener('pointerover', (e) => { const el = pick(e.target); if (el && el !== shown) place(el); });
    host.addEventListener('pointerleave', back);
    host.addEventListener('focusin', (e) => { const el = pick(e.target); if (el) place(el); });
    host.addEventListener('focusout', (e) => { if (!host.contains(e.relatedTarget)) back(); });
    host.addEventListener('pointerdown', (e) => { const el = pick(e.target); if (el) { place(el); host.classList.add('lens-down'); } });
    ['pointerup', 'pointercancel', 'pointerleave'].forEach((ev) => host.addEventListener(ev, () => host.classList.remove('lens-down')));
    let busy = false;
    const again = () => { if (busy) return; busy = true; requestAnimationFrame(() => { busy = false; const keep = shown && host.contains(shown) && host.matches(':hover') ? shown : restEl(); place(keep, !keep || keep !== shown); }); };
    new MutationObserver(again).observe(host, { subtree: true, childList: true, attributes: true, attributeFilter: ['aria-pressed', 'aria-selected', 'aria-current', 'hidden', 'open', 'aria-expanded'] });
    if (window.ResizeObserver) new ResizeObserver(again).observe(host);
    window.addEventListener('resize', again);
    if (document.fonts && document.fonts.ready) document.fonts.ready.then(again);
    requestAnimationFrame(() => place(restEl(), true));
    return { place, back };
  };
  window.FPLens = lens;
  document.querySelectorAll('.seg').forEach((s) => lens(s, 'button, a', { rest: '[aria-pressed="true"], [aria-selected="true"], [aria-current="true"], [aria-current="page"]', cls: 'lens-pill' }));
})();
