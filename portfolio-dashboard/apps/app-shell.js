/**
 * Shared client-side API & UI helpers for the 5 SQLite-backed interactive web apps.
 */

export function escapeHtml(value) {
  return String(value)
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&#39;');
}

export function showToast(message) {
  let el = document.getElementById('app-toast');
  if (!el) {
    el = document.createElement('div');
    el.id = 'app-toast';
    el.className = 'toast';
    el.setAttribute('role', 'status');
    el.setAttribute('aria-live', 'polite');
    document.body.appendChild(el);
  }
  el.textContent = message;
  el.hidden = false;
  clearTimeout(showToast._timer);
  showToast._timer = setTimeout(() => {
    el.hidden = true;
  }, 2800);
}

export function connectAppApi(appId) {
  return {
    async load() {
      const res = await fetch(`/api/apps/${encodeURIComponent(appId)}`);
      if (!res.ok) throw new Error('Failed to load database state');
      return res.json();
    },
    async action(payload) {
      const res = await fetch(`/api/apps/${encodeURIComponent(appId)}/action`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload),
      });
      const data = await res.json();
      if (!res.ok) {
        const err = new Error(data.error || 'Action failed');
        err.data = data;
        throw err;
      }
      return data;
    },
    async reset() {
      const res = await fetch(`/api/apps/${encodeURIComponent(appId)}/reset`, { method: 'POST' });
      if (!res.ok) throw new Error('Failed to reset database');
      return res.json();
    },
  };
}

export function renderTopbar({ title, badge, onReset }) {
  const header = document.getElementById('app-topbar');
  if (!header) return;
  header.innerHTML = `
    <div class="topbar-inner">
      <div class="topbar-left">
        <a href="../index.html#projects" class="back-link">← Back to Portfolio</a>
        <h1 class="app-title">${escapeHtml(title)}</h1>
        <span class="app-badge">${escapeHtml(badge)}</span>
      </div>
      <div class="topbar-right">
        <button type="button" class="btn btn-ghost" id="reset-demo-btn">Reset Database</button>
      </div>
    </div>
  `;
  document.getElementById('reset-demo-btn')?.addEventListener('click', async () => {
    await onReset?.();
    showToast('SQLite database reset to initial state.');
  });
}
