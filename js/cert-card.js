// Certification card, in both layouts (design/cert-card-mockup.html; styles in css/cert-card.css).
// Clicking a certification, or pressing Enter on it, opens a card with its badge enlarged, its name, who issued it
// and its credential ID. The Close button, a click on the page behind or Escape closes it, and focus goes back to the
// certification that opened it, if it was opened from the keyboard. A tap or click lights the certification up briefly instead,
// so nothing stays highlighted on a touch screen.
(function () {
  const LEAVE_MS = 200; // matches the closing animation in css/cert-card.css
  const CERTS = '.cert-item, .sb-cert';
  let openCard = null;

  function open(i, opener, byKey) {
    const c = RESUME_DATA.certifications[i];
    if (!c || openCard) return;
    const back = document.createElement('div');
    back.className = 'cert-card-backdrop';
    back.innerHTML = '<div class="cert-card" role="dialog" aria-modal="true" tabindex="-1">'
      + '<img class="cert-card-badge" alt=""><h2 class="cert-card-name"></h2><p class="cert-card-issuer"></p>'
      + '<p class="cert-card-id"><span>Credential ID</span><strong></strong></p>'
      + '<button type="button" class="cert-card-close">Close</button></div>';
    const card = back.firstElementChild;
    card.setAttribute('aria-label', c.name);
    card.querySelector('.cert-card-badge').src = c.badge;
    card.querySelector('.cert-card-name').textContent = c.name;
    card.querySelector('.cert-card-issuer').textContent = c.issuer;
    card.querySelector('.cert-card-id strong').textContent = c.id;

    // In the sidebar layout, everything outside #sidebar-root is hidden
    (document.getElementById('sidebar-root') || document.body).appendChild(back);
    document.documentElement.classList.add('cert-card-open');
    card.focus({ preventScroll: true });

    function close() {
      if (back.classList.contains('leaving')) return;
      back.classList.add('leaving');
      document.removeEventListener('keydown', onKey);
      setTimeout(() => {
        back.remove();
        openCard = null;
        document.documentElement.classList.remove('cert-card-open');
        if (opener && byKey) opener.focus({ preventScroll: true });
      }, LEAVE_MS);
    }
    function onKey(e) {
      if (e.key === 'Escape') close();
      // Keep Tab inside the card: the Close button is the only thing to reach
      if (e.key === 'Tab') { e.preventDefault(); card.querySelector('.cert-card-close').focus(); }
    }
    back.addEventListener('click', (e) => { if (e.target === back) close(); });
    card.querySelector('.cert-card-close').addEventListener('click', close);
    document.addEventListener('keydown', onKey);
    openCard = back;
  }

  // Each certification is drawn with data-cert, its place in RESUME_DATA.certifications (index.html, js/layout-sidebar.js)
  function certFrom(target) {
    const el = target.closest && target.closest(CERTS);
    return el && el.dataset.cert !== undefined ? el : null;
  }
  document.addEventListener('click', (e) => {
    const el = certFrom(e.target);
    if (!el) return;
    // Restarts the brief highlight (css/cert-card.css), even on a second tap straight after the first
    el.classList.remove('tapped');
    void el.offsetWidth;
    el.classList.add('tapped');
    el.addEventListener('animationend', () => el.classList.remove('tapped'), { once: true });
    open(Number(el.dataset.cert), el, false);
  });
  document.addEventListener('keydown', (e) => {
    if (e.key !== 'Enter' && e.key !== ' ') return;
    const el = certFrom(e.target);
    if (el) { e.preventDefault(); open(Number(el.dataset.cert), el, true); }
  });
})();
