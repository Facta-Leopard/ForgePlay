/* Home page: the ForgePlay launcher demo, recently confirmed games, apps by the same maker and the version posters. */
(() => {
  'use strict';
  const $ = (id) => document.getElementById(id);
  const site = () => window.ForgePlaySite;
  const M = (key, fallback, vars) => {
    let s = (site() && site().message(key)) || fallback || '';
    if (vars) s = s.replace(/\{(\w+)\}/g, (m, k) => (k in vars ? vars[k] : m));
    return s;
  };
  const lang = () => (site() && site().getLocale && site().getLocale()) || document.documentElement.lang || 'en';
  const esc = (s) => String(s).replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
  const S = { surface: 'launcher', view: 'steam', folded: false, paused: false, sheet: '' };

  /* ── Launcher demo ── */
  // [id, label key, fallback, link]
  const TILES = [['mac', '', 'Mac'], ['retro', '', 'VM'], ['vr', '', 'VR', 'site-assets/guide.html#app-vr'], ['console', '', 'Console Game'],
    ['catalog', 'glass.tileCatalog', 'Compatibility DB', 'compatibility.html'], ['like', 'glass.tileLike', 'Like', 'https://github.com/Facta-Leopard/ForgePlay'],
    ['sponsor', 'glass.tileSponsor', 'Sponsor', 'https://github.com/sponsors/facta-leopard'], ['diagnostics', 'glass.tileDiagnostics', 'Talk to Fopl (diagnostics)', 'site-assets/guide.html#app'],
    ['license', 'glass.tileLicense', 'License', 'license.html'], ['apps', 'glass.tileApps', 'More apps by the maker', '#apps'],
    ['founder', 'glass.tileFounder', 'Why I built it', 'why.html'], ['updates', 'glass.tileLupain', 'Lupain', 'site-assets/guide.html#app']];
  // [id, name, title key, launches, guide anchor]
  const VIEWS = [['steam', 'Steam', '', true, 'steam'], ['battlenet', 'Battle.net', '', true, 'platforms'], ['epic', 'Epic Games', '', true, 'platforms'],
    ['stove', 'STOVE', '', true, 'platforms'], ['exe', '.EXE', 'glass.viewExe', true, 'platforms'], ['profiles', '', 'glass.viewProfiles', false, 'profiles'],
    ['setup', '', 'glass.viewSetup', false, 'setup'], ['dashboard', '', 'glass.viewDashboard', false, 'settings']];
  const viewName = (v) => v[1] || M(v[2], v[0]);
  const withLang = (href) => {
    if (/^(https?:|#)/.test(href)) return href;
    const [p, h] = href.split('#');
    return p + '?lang=' + encodeURIComponent(lang()) + (h ? '#' + h : '');
  };

  const drawLauncher = () => {
    $('i-grid').innerHTML = TILES.map((t) => {
      const label = t[1] ? M(t[1], t[2]) : t[2];
      if (t[3]) {
        const ext = /^https?:/.test(t[3]);
        return '<a class="i-tile" href="' + esc(withLang(t[3])) + '"' + (ext ? ' target="_blank" rel="noopener noreferrer"' : '') + '>' + esc(label) + '</a>';
      }
      return '<button type="button" class="i-tile" data-id="' + t[0] + '" data-label="' + esc(label) + '">' + esc(label) + '</button>';
    }).join('');
    $('i-nav').innerHTML = VIEWS.map((v) => '<button type="button" data-view="' + v[0] + '" aria-pressed="false">' + esc(viewName(v)) + '</button>').join('');
    document.querySelectorAll('#island a[data-guide]').forEach((a) => { a.href = withLang('site-assets/guide.html#' + a.dataset.guide); });
  };

  const render = () => {
    const mac = S.surface === 'mac';
    $('i-title').textContent = mac ? 'ForgePlay Mac' : 'ForgePlay';
    $('i-grid').dataset.on = mac ? 'false' : 'true';
    $('i-mac').dataset.on = mac ? 'true' : 'false';
    $('i-body').dataset.on = S.folded ? 'false' : 'true';
    $('i-fold').setAttribute('aria-expanded', S.folded ? 'false' : 'true');
    $('i-fold').setAttribute('aria-label', S.folded ? M('glass.unfold', 'Unfold') : M('glass.fold', 'Fold'));
    $('i-ticker').dataset.paused = S.paused ? 'true' : 'false';
    $('i-pause').setAttribute('aria-pressed', S.paused ? 'true' : 'false');
    $('i-pause-ic').setAttribute('d', S.paused ? 'M3 1.5l7 4.5-7 4.5z' : 'M2.5 1.5h2.5v9H2.5zM7 1.5h2.5v9H7z');
    $('i-sheet').dataset.on = S.sheet ? 'true' : 'false';
    $('i-sheet').setAttribute('aria-label', S.sheet);
    $('i-sheet-t').textContent = S.sheet;
    const vd = VIEWS.find((v) => v[0] === S.view) || VIEWS[0];
    Array.from($('i-nav').children).forEach((b) => b.setAttribute('aria-pressed', b.dataset.view === vd[0] ? 'true' : 'false'));
    const launchText = vd[0] === 'exe' ? M('glass.runProgram', 'Run a program') : M('glass.launchApp', 'Launch {name}', { name: vd[1] });
    $('p-title').textContent = vd[3] ? (vd[0] === 'exe' ? M('glass.launchApp', 'Launch {name}', { name: 'EXE' }) : launchText) : viewName(vd);
    $('p-desc').textContent = vd[0] === 'profiles' ? M('glass.viewProfilesDesc', 'Check the profile and target in the full window.') : M('glass.viewReady', 'An example with the environment ready to run.');
    $('p-launch').dataset.on = vd[3] ? 'true' : 'false';
    $('p-launch').setAttribute('aria-disabled', vd[0] === 'exe' ? 'true' : 'false');
    $('p-launch').href = withLang('site-assets/guide.html#app');
    $('p-launch-t').textContent = launchText;
  };

  $('i-grid').addEventListener('click', (e) => {
    const b = e.target.closest('button.i-tile'); if (!b) return;
    if (b.dataset.id === 'mac') { S.surface = 'mac'; S.sheet = ''; } else S.sheet = b.dataset.label;
    render(); if (S.sheet) $('i-sheet-ok').focus();
  });
  $('i-nav').addEventListener('click', (e) => { const b = e.target.closest('button[data-view]'); if (b) { S.view = b.dataset.view; render(); } });
  $('i-fold').addEventListener('click', () => { S.folded = !S.folded; render(); });
  $('i-pause').addEventListener('click', () => { S.paused = !S.paused; render(); });
  $('i-home').addEventListener('click', () => { S.surface = 'launcher'; S.sheet = ''; S.folded = false; render(); });
  $('i-sheet-ok').addEventListener('click', () => { S.sheet = ''; render(); });
  document.addEventListener('keydown', (e) => { if (e.key === 'Escape' && S.sheet) { S.sheet = ''; render(); } });
  drawLauncher(); render();
  if (window.FPLens) window.FPLens($('i-nav'), 'button', { rest: '[aria-pressed="true"]', cls: 'lens-pill' });

  /* ── Supporter names in the demo ticker ── */
  fetch(new URL('site-data/supporters.json', document.baseURI)).then((r) => r.json()).then((d) => {
    if (d.schemaVersion !== 1 || !Array.isArray(d.names) || !d.names.length) return;
    document.querySelectorAll('[data-supporter-names]').forEach((el) => { el.textContent = d.names.join(' · '); });
  }).catch(() => { /* The names written in the page stay. */ });

  /* ── Recently confirmed games ── */
  const PLATFORM = { steam: 'Steam', epic: 'Epic Games', battlenet: 'Battle.net', stove: 'STOVE', exe: 'EXE', vr: 'VR' };
  let games = null;
  const ver = (s) => s.split('.').map(Number);
  const cmp = (a, b) => { const x = ver(a), y = ver(b); for (let i = 0; i < Math.max(x.length, y.length); i++) { const d = (x[i] || 0) - (y[i] || 0); if (d) return d; } return 0; };
  const drawGames = () => {
    if (!games) return;
    const byId = {}; games.games.forEach((g) => { byId[g.id] = g; });
    const reports = games.reports.map((r, i) => [r, i]).filter(([r]) => r.status === 'playable' && /^\d+(\.\d+)*$/.test(r.forgePlayVersion || '') && byId[r.gameId]);
    reports.sort((a, b) => cmp(b[0].forgePlayVersion, a[0].forgePlayVersion) || b[1] - a[1]);
    const seen = new Set(), pick = [];
    for (const [r] of reports) { if (seen.has(r.gameId)) continue; seen.add(r.gameId); pick.push(r); if (pick.length === 5) break; }
    const l = lang();
    $('games').innerHTML = pick.map((r) => {
      const t = byId[r.gameId].titles || {};
      const title = t[l] || t.en || t.ko || r.gameId;
      const src = r.source === 'project-test' ? M('glass.srcProject', 'Tested by the developer') : M('glass.srcCommunity', 'User report');
      const meta = [PLATFORM[r.launchPlatform], r.forgePlayVersion, src].filter(Boolean).join(' · ');
      return '<div class="row"><span class="g-name"><strong>' + esc(title) + '</strong><span>' + esc(meta) + '</span></span><span class="g-ok">' + esc(M('refresh.playable', 'Playable')) + '</span></div>';
    }).join('');
    $('games-more').textContent = M('glass.gamesMore', 'Check compatibility for all {count} games ›', { count: games.games.length });
  };
  fetch(new URL('site-data/compatibility-games.json', document.baseURI)).then((r) => r.json()).then((d) => { games = d; drawGames(); })
    .catch(() => { $('games').innerHTML = '<p class="note center">' + esc(M('glass.gamesError', 'The game list could not be loaded.')) + '</p>'; });

  /* ── Apps by the same maker ── */
  if (window.FPApps) window.FPApps.renderIcons($('apps-groups'), $('apps-dev'));

  /* ── Version posters ── */
  const RELEASED = ['1.0', '1.1', '1.2', '1.3', '2.0.0', '2.1.0', '2.2.0', '2.3.0', '2.4.0', 'VR', '2.5.0'];
  const UPCOMING = ['3.0.0', 'VM'];
  const drawPosters = (strip, posters) => {
    strip.innerHTML = posters.map((v) => '<button type="button" class="pt" data-poster="' + v + '" aria-haspopup="dialog" aria-label="ForgePlay ' + v + '"><span class="pt-box"><img src="site-assets/glass/img/posters/' + v.toLowerCase() + '.webp" alt="" loading="lazy"></span><span class="pt-lab">' + v + '</span></button>').join('');
  };
  const FULL = {
    '1.0': 'version-posters/forgeplay-1.0.png', '1.1': 'version-posters/forgeplay-1.1.png', '1.2': 'version-posters/forgeplay-1.2.png',
    '1.3': 'version-posters/forgeplay-1.3.jpg', '2.0.0': 'version-posters/forgeplay-2.0.0.png', '2.1.0': 'announcements/forgeplay-2-1-0-poster.png',
    '2.2.0': 'version-posters/forgeplay-2.2.0.jpg', '2.3.0': 'version-posters/forgeplay-2.3.0.png', '2.4.0': 'announcements/forgeplay-2-4-0-poster.jpg',
    'VR': 'version-posters/forgeplay-vr-preview.jpg', '2.5.0': 'version-posters/forgeplay-2.5.0.png',
    '3.0.0': 'version-posters/forgeplay-3.0.0.png', 'VM': 'version-posters/forgeplay-vm-preview.jpg'
  };
  const box = document.createElement('dialog');
  box.className = 'pt-view';
  box.innerHTML = '<button type="button" class="pt-x"><span aria-hidden="true">\u2715</span></button><img alt=""><p class="pt-cap"></p>';
  document.body.appendChild(box);
  const boxImg = box.querySelector('img');
  const boxX = box.querySelector('.pt-x');
  const openPoster = (v) => {
    boxImg.src = 'site-assets/' + FULL[v];
    const caption = 'ForgePlay ' + v + (UPCOMING.includes(v) ? ' · ' + M('posters.upcoming', 'Coming soon') : '');
    boxImg.alt = caption;
    box.querySelector('.pt-cap').textContent = caption;
    boxX.setAttribute('aria-label', M('refresh.close', 'Close'));
    box.showModal();
  };
  boxX.addEventListener('click', () => box.close());
  box.addEventListener('click', (e) => { if (e.target === box) box.close(); });
  box.addEventListener('close', () => { boxImg.removeAttribute('src'); });
  [['strip', RELEASED], ['strip-next', UPCOMING]].forEach(([id, posters]) => {
    const strip = $(id); if (!strip) return;
    drawPosters(strip, posters);
    strip.addEventListener('click', (e) => {
      const b = e.target.closest('.pt'); if (b) openPoster(b.dataset.poster);
    });
  });

  document.addEventListener('forgeplay:localechange', () => { drawLauncher(); render(); drawGames(); });
})();
