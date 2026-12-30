/* Home page (the app demo is in app-demo.js): recently confirmed games, apps by the same maker and the version posters. */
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
  const RELEASED = ['1.0', '1.1', '1.2', '1.3', '2.0.0', '2.1.0', '2.2.0', '2.3.0', '2.4.0', 'VR', '2.5.0', '3.0.0'];
  const UPCOMING = ['VM'];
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

  document.addEventListener('forgeplay:localechange', () => { drawGames(); });
})();
