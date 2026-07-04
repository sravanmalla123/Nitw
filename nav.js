/* ============================================
   NITW Shared Navigation JS
   Handles smooth 3D page transitions
   and dock active state detection
   ============================================ */

(function() {
  'use strict';

  const PAGES = [
    { href: 'indexnitw.html', label: 'Home',     icon: 'fa-house' },
    { href: 'ceremony.html',  label: 'Ceremony', icon: 'fa-graduation-cap' },
    { href: 'friends.html',   label: 'Friends',  icon: 'fa-user-friends' },
    { href: 'nature1.html',   label: 'Nature',   icon: 'fa-leaf' },
  ];

  /* Detect current page */
  const currentFile = window.location.pathname.split('/').pop() || 'indexnitw.html';

  /* ---- Inject transition overlay ---- */
  const overlay = document.createElement('div');
  overlay.className = 'page-transition-overlay';
  document.body.appendChild(overlay);

  /* ---- Inject floating bottom dock ---- */
  const dock = document.createElement('nav');
  dock.className = 'nav-dock';
  dock.setAttribute('role', 'navigation');
  dock.setAttribute('aria-label', 'Page navigation');

  PAGES.forEach((page, i) => {
    if (i > 0) {
      const sep = document.createElement('div');
      sep.className = 'dock-sep';
      dock.appendChild(sep);
    }

    const item = document.createElement('a');
    item.className = 'dock-item' + (page.href === currentFile ? ' active' : '');
    item.setAttribute('href', page.href);
    item.setAttribute('aria-label', page.label);
    item.innerHTML = `<i class="fas ${page.icon}"></i>${page.label}`;

    item.addEventListener('click', function(e) {
      if (page.href === currentFile) { e.preventDefault(); return; }
      e.preventDefault();
      navigateTo(page.href);
    });

    dock.appendChild(item);
  });

  document.body.appendChild(dock);

  /* ---- Smooth 3D transition ---- */
  function navigateTo(url) {
    overlay.classList.add('fade-out');

    // Zoom-out effect on main content
    const mainEl = document.querySelector('.scene, main, .hero, .page-enter, body > *:not(.page-transition-overlay):not(.nav-dock):not(#bgCanvas):not(.orb):not(header)');
    if (mainEl && mainEl !== overlay && mainEl !== dock) {
      mainEl.style.transition = 'transform 0.18s ease, opacity 0.18s ease, filter 0.18s ease';
      mainEl.style.transform = 'scale(0.96) translateY(-8px)';
      mainEl.style.opacity = '0';
      mainEl.style.filter = 'blur(4px)';
    }

    setTimeout(() => { window.location.href = url; }, 180);
  }

  /* ---- Page enter animation ---- */
  window.addEventListener('DOMContentLoaded', function() {
    document.body.classList.add('page-enter');
    // Fade out overlay if came via transition
    overlay.classList.remove('fade-out');
  });

  /* ---- Update top header page name ---- */
  const pageNameEl = document.querySelector('.top-page-name');
  if (pageNameEl) {
    const current = PAGES.find(p => p.href === currentFile);
    if (current) pageNameEl.textContent = current.label;
  }

  // Intercept all local page links for smooth transitions
  document.addEventListener('click', function(e) {
    const anchor = e.target.closest('a');
    if (!anchor) return;
    
    const href = anchor.getAttribute('href');
    if (!href) return;
    
    // Check if it's one of our transition pages
    const page = PAGES.find(p => p.href === href || (href === '' && p.href === 'indexnitw.html'));
    if (page) {
      if (page.href === currentFile) {
        e.preventDefault();
        return;
      }
      e.preventDefault();
      navigateTo(page.href);
    }
  });

  // Expose transition function globally for custom page buttons
  window.navigateTo = navigateTo;

})();
