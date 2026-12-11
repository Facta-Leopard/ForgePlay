/* Apps page: draw the cards, and keep the platform buttons on this page (the page has <base href="../">). */
(() => {
  'use strict';
  const el = document.getElementById('ap-list');
  if (window.FPApps && el) window.FPApps.renderCards(el);
  const jump = document.getElementById('ap-jump');
  if (jump) jump.addEventListener('click', (e) => {
    const a = e.target.closest('a[data-jump]'); if (!a) return;
    const t = document.getElementById(a.dataset.jump); if (!t) return;
    e.preventDefault();
    t.scrollIntoView({ behavior: matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth' });
    history.replaceState(null, '', location.pathname + location.search + '#' + a.dataset.jump);
  });
})();
