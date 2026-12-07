import { CATEGORIES, PROJECTS } from './data/projects.js';
import { renderProjectCard } from './components/projectCard.js';
import { createProjectModal } from './components/projectModal.js';
import { escapeHtml } from './utils/dom.js';

const state = {
  activeCategory: 'all',
  searchQuery: '',
};

const els = {
  navToggle: document.getElementById('nav-toggle'),
  primaryNav: document.getElementById('primary-nav'),
  statsGrid: document.getElementById('hero-stats-grid'),
  filters: document.getElementById('category-filters'),
  search: document.getElementById('project-search'),
  projectsGrid: document.getElementById('projects-grid'),
  photoImg: document.getElementById('profile-photo'),
  photoInput: document.getElementById('photo-preview-input'),
  photoReset: document.getElementById('photo-reset-btn'),
  copyEmailBtn: document.getElementById('copy-email-btn'),
  contactEmailText: document.getElementById('contact-email-text'),
  contactForm: document.getElementById('contact-form'),
  contactFormStatus: document.getElementById('contact-form-status'),
};

const modal = createProjectModal({
  backdrop: document.getElementById('project-modal-backdrop'),
  dialog: document.getElementById('project-modal'),
  titleEl: document.getElementById('modal-title'),
  folderEl: document.getElementById('modal-folder-badge'),
  launchLinkEl: document.getElementById('modal-launch-link'),
  bodyEl: document.getElementById('modal-body'),
  closeBtn: document.getElementById('modal-close'),
  tabButtons: Array.from(document.querySelectorAll('.modal-tab')),
});

function renderHeroStats() {
  const totals = PROJECTS.reduce(
    (acc, p) => {
      acc.tables += p.stats.tables;
      acc.views += p.stats.views;
      acc.triggers += p.stats.triggers;
      return acc;
    },
    { tables: 0, views: 0, triggers: 0 }
  );

  const items = [
    { label: 'Live Projects', value: PROJECTS.length },
    { label: 'Database Tables', value: totals.tables },
    { label: 'SQL Views', value: totals.views },
    { label: 'SQL Triggers', value: totals.triggers },
  ];

  els.statsGrid.innerHTML = items
    .map(
      (item) => `
      <div class="stat-tile">
        <dt>${escapeHtml(item.label)}</dt>
        <dd>${escapeHtml(item.value)}</dd>
      </div>`
    )
    .join('');
}

function renderCategoryFilters() {
  els.filters.innerHTML = CATEGORIES.map((cat) => {
    const count =
      cat.id === 'all'
        ? PROJECTS.length
        : PROJECTS.filter((p) => p.category === cat.id).length;
    const isActive = state.activeCategory === cat.id;

    return `
      <button
        type="button"
        class="filter-btn ${isActive ? 'is-active' : ''}"
        data-category="${escapeHtml(cat.id)}"
        aria-pressed="${String(isActive)}"
      >
        ${escapeHtml(cat.label)} (${count})
      </button>
    `;
  }).join('');
}

function getFilteredProjects() {
  const q = state.searchQuery.trim().toLowerCase();
  return PROJECTS.filter((project) => {
    const matchesCategory =
      state.activeCategory === 'all' || project.category === state.activeCategory;
    if (!matchesCategory) return false;
    if (!q) return true;

    const haystack = [
      project.title,
      project.folder,
      project.categoryLabel,
      project.summary,
      ...(project.technologies || []),
      ...(project.features || []),
      ...(project.tables || []).map((t) => t.name),
      ...(project.modules || []).map((m) => m.name),
    ]
      .join(' ')
      .toLowerCase();

    return haystack.includes(q);
  });
}

function renderProjects() {
  const filtered = getFilteredProjects();
  if (filtered.length === 0) {
    els.projectsGrid.innerHTML = `
      <div class="empty-state">
        No projects matched your filter. Try clearing the search box or choosing <strong>All Projects</strong>.
      </div>
    `;
    return;
  }

  els.projectsGrid.innerHTML = filtered.map(renderProjectCard).join('');
}

function initNavigation() {
  els.navToggle.addEventListener('click', () => {
    const isOpen = els.primaryNav.classList.toggle('is-open');
    els.navToggle.setAttribute('aria-expanded', String(isOpen));
  });

  els.primaryNav.addEventListener('click', (event) => {
    if (event.target.matches('.nav-link')) {
      els.primaryNav.classList.remove('is-open');
      els.navToggle.setAttribute('aria-expanded', 'false');
    }
  });
}

function initPhotoPreview() {
  let objectUrl = null;

  els.photoInput.addEventListener('change', () => {
    const file = els.photoInput.files?.[0];
    if (!file) return;

    if (objectUrl) URL.revokeObjectURL(objectUrl);
    objectUrl = URL.createObjectURL(file);
    els.photoImg.src = objectUrl;
    els.photoImg.alt = 'Local preview of portfolio owner portrait';
    els.photoReset.hidden = false;
  });

  els.photoReset.addEventListener('click', () => {
    if (objectUrl) {
      URL.revokeObjectURL(objectUrl);
      objectUrl = null;
    }
    els.photoImg.src = els.photoImg.dataset.placeholder;
    els.photoImg.alt = 'Portrait of the BSIT student portfolio owner';
    els.photoInput.value = '';
    els.photoReset.hidden = true;
  });
}

function initContactSection() {
  els.copyEmailBtn?.addEventListener('click', async () => {
    const email = els.contactEmailText?.textContent?.trim();
    if (!email) return;
    try {
      await navigator.clipboard.writeText(email);
      const original = els.copyEmailBtn.textContent;
      els.copyEmailBtn.textContent = 'Copied!';
      setTimeout(() => {
        els.copyEmailBtn.textContent = original;
      }, 1600);
    } catch {
      els.copyEmailBtn.textContent = 'Copy failed';
    }
  });

  els.contactForm?.addEventListener('submit', (event) => {
    event.preventDefault();
    const formData = new FormData(els.contactForm);
    const name = String(formData.get('name') || '').trim();
    const email = String(formData.get('email') || '').trim();
    const subject = String(formData.get('subject') || '').trim();
    const message = String(formData.get('message') || '').trim();

    if (!name || !email || !subject || !message) {
      els.contactFormStatus.classList.add('is-error');
      els.contactFormStatus.textContent = 'Please complete all fields before sending.';
      return;
    }

    els.contactFormStatus.classList.remove('is-error');
    els.contactFormStatus.textContent = `Thanks, ${name}! Your message has been prepared locally (update mailto/backend when deploying).`;
    els.contactForm.reset();
  });
}

function initScrollReveal() {
  const nodes = document.querySelectorAll('.reveal');
  const prefersReduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  if (prefersReduced || !('IntersectionObserver' in window)) {
    nodes.forEach((n) => n.classList.add('is-visible'));
    return;
  }

  const observer = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          entry.target.classList.add('is-visible');
          observer.unobserve(entry.target);
        }
      });
    },
    { threshold: 0.12 }
  );

  nodes.forEach((n) => observer.observe(n));
}

function initEvents() {
  els.filters.addEventListener('click', (event) => {
    const btn = event.target.closest('[data-category]');
    if (!btn) return;
    state.activeCategory = btn.dataset.category;
    renderCategoryFilters();
    renderProjects();
  });

  els.search.addEventListener('input', (event) => {
    state.searchQuery = event.target.value;
    renderProjects();
  });

  els.projectsGrid.addEventListener('click', (event) => {
    const openBtn = event.target.closest('[data-open-project]');
    if (!openBtn) return;
    const project = PROJECTS.find((p) => p.id === openBtn.dataset.openProject);
    if (project) modal.open(project, openBtn);
  });
}

function bootstrap() {
  renderHeroStats();
  renderCategoryFilters();
  renderProjects();
  initNavigation();
  initPhotoPreview();
  initContactSection();
  initEvents();
  initScrollReveal();
}

bootstrap();
