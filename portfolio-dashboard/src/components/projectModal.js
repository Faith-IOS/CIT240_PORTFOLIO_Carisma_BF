import { escapeHtml, formatBytes } from '../utils/dom.js';

/**
 * Interactive accessible modal for exploring each project:
 * - Overview & Key Interactive Features + Launch Live App button
 * - Live Preview (embedded interactive iframe inside the modal)
 * - Architecture / Schema Explorer (tables for DB apps, modules for Web/Game/AI apps)
 * - Tech, Views, Triggers & Setup Notes
 */
export function createProjectModal({
  backdrop,
  dialog,
  titleEl,
  folderEl,
  launchLinkEl,
  bodyEl,
  closeBtn,
  tabButtons,
}) {
  let activeProject = null;
  let activeTab = 'overview';
  let selectedTableIndex = 0;
  let lastFocusedEl = null;

  function renderOverviewTab(project) {
    const isWeb = project.kind === 'web';
    const featureItems = (project.features || [])
      .map((item) => `<li>${escapeHtml(item)}</li>`)
      .join('');

    const metaLine = isWeb
      ? `<strong>Category:</strong> ${escapeHtml(project.categoryLabel)} · <strong>Type:</strong> ${escapeHtml(project.artifactType)} · <strong>Files:</strong> ${project.stats.files}`
      : `<strong>Category:</strong> ${escapeHtml(project.categoryLabel)} · <strong>Tables:</strong> ${project.stats.tables} · <strong>Charset:</strong> <code>${escapeHtml(project.charset)}</code> (${escapeHtml(project.collation)})`;

    return `
      <div style="display:grid; gap:1rem;">
        <div>
          <p style="margin-top:0; color:var(--ink-secondary);">${escapeHtml(project.summary)}</p>
          <p style="margin-bottom:0; font-size:0.88rem; color:var(--ink-muted);">
            ${metaLine}
          </p>
        </div>

        <div class="table-detail-card">
          <h3 style="margin:0 0 0.5rem; font-size:1rem;">Interactive Features</h3>
          <ul style="margin:0; padding-left:1.2rem; color:var(--ink-secondary); font-size:0.9rem;">
            ${featureItems}
          </ul>
        </div>

        <div class="table-detail-card" style="display:flex; justify-content:space-between; align-items:center; gap:1rem; flex-wrap:wrap;">
          <div>
            <h3 style="margin:0 0 0.2rem; font-size:1rem;">Interact Directly With This Project</h3>
            <p style="margin:0; font-size:0.86rem; color:var(--ink-secondary);">
              Switch to the <strong>Live Preview</strong> tab above to use it inside this modal, or open fullscreen in a new tab.
            </p>
          </div>
          <div style="display:flex; gap:0.5rem; flex-wrap:wrap;">
            <button type="button" class="btn btn-soft" data-switch-tab="preview">
              Preview Inline
            </button>
            <a href="${escapeHtml(project.liveUrl)}" target="_blank" rel="noopener noreferrer" class="btn btn-primary">
              Open Live App ↗
            </a>
          </div>
        </div>
      </div>
    `;
  }

  function renderPreviewTab(project) {
    const src = project.embedUrl || project.liveUrl;
    return `
      <div style="display:grid; gap:0.75rem;">
        <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:0.5rem;">
          <p style="margin:0; font-size:0.86rem; color:var(--ink-secondary);">
            Interactive live preview of <code>/${escapeHtml(project.folder)}</code> (${escapeHtml(project.artifactType)}).
          </p>
          <a href="${escapeHtml(project.liveUrl)}" target="_blank" rel="noopener noreferrer" class="btn-mini">
            Open Fullscreen ↗
          </a>
        </div>
        <iframe
          src="${escapeHtml(src)}"
          title="Live Preview: ${escapeHtml(project.title)}"
          style="width:100%; height:480px; border:1px solid var(--border-soft); border-radius:14px; background:#fff;"
        ></iframe>
      </div>
    `;
  }

  function renderModulesTab(project) {
    const modules = project.modules || [];
    return `
      <div style="display:grid; gap:0.85rem;">
        <p style="margin:0; font-size:0.88rem; color:var(--ink-secondary);">
          Observed files and core code modules inside <code>/${escapeHtml(project.folder)}</code>:
        </p>
        <div style="display:grid; gap:0.65rem;">
          ${modules
            .map(
              (m) => `
            <div class="table-detail-card" style="display:flex; justify-content:space-between; align-items:flex-start; gap:1rem; flex-wrap:wrap;">
              <div>
                <div style="font-family:var(--font-mono); font-weight:600; font-size:0.9rem;">${escapeHtml(m.name)}</div>
                <p style="margin:0.25rem 0 0; font-size:0.86rem; color:var(--ink-secondary);">${escapeHtml(m.role)}</p>
              </div>
              <span class="tech-tag">${escapeHtml(String(m.lines))} ${m.name.endsWith('/') ? 'assets' : 'lines'}</span>
            </div>`
            )
            .join('')}
        </div>
      </div>
    `;
  }

  function renderSchemaTab(project) {
    if (project.kind === 'web') {
      return renderModulesTab(project);
    }

    const safeIdx = Math.min(selectedTableIndex, Math.max(0, project.tables.length - 1));
    const table = project.tables[safeIdx];

    const tableButtons = project.tables
      .map(
        (t, idx) => `
        <button
          type="button"
          class="table-select-btn ${idx === safeIdx ? 'is-active' : ''}"
          data-select-table="${idx}"
        >
          <span>${escapeHtml(t.name)}</span>
          <span style="font-size:0.72rem; opacity:0.75;">${t.columns.length} cols</span>
        </button>`
      )
      .join('');

    const keySet = new Set(table.keys.map((k) => k.toLowerCase()));
    const columnPills = table.columns
      .map((col) => {
        const isKey = col === 'id' || col.endsWith('_id') || keySet.has(col.toLowerCase());
        return `<span class="col-pill ${isKey ? 'is-key' : ''}">${escapeHtml(col)}</span>`;
      })
      .join('');

    const enumEntries = Object.entries(table.enums || {});
    const enumSection =
      enumEntries.length > 0
        ? `
        <div style="margin-top:1rem;">
          <strong style="font-size:0.85rem;">Observed ENUM Values:</strong>
          <ul style="margin:0.4rem 0 0; padding-left:1.2rem; font-size:0.85rem; color:var(--ink-secondary);">
            ${enumEntries
              .map(
                ([col, vals]) =>
                  `<li><code>${escapeHtml(col)}</code>: ${vals.map((v) => `<code>${escapeHtml(v)}</code>`).join(', ')}</li>`
              )
              .join('')}
          </ul>
        </div>`
        : '';

    const keyBadges = table.keys
      .map((k) => `<span class="tech-tag">${escapeHtml(k)}</span>`)
      .join('');

    return `
      <div class="schema-explorer">
        <div>
          <p style="margin:0 0 0.5rem; font-size:0.82rem; font-weight:700; color:var(--ink-muted);">
            Tables (${project.tables.length})
          </p>
          <div class="table-list" role="listbox" aria-label="Database tables">
            ${tableButtons}
          </div>
        </div>

        <div class="table-detail-card">
          <div style="display:flex; justify-content:space-between; align-items:center; gap:0.5rem; flex-wrap:wrap;">
            <h3 style="margin:0; font-family:var(--font-mono); font-size:1.05rem;">
              ${escapeHtml(project.folder)}.${escapeHtml(table.name)}
            </h3>
            <span class="tech-tag">Tablespace: ${escapeHtml(formatBytes(table.ibdBytes))}</span>
          </div>

          <div style="margin-top:0.85rem;">
            <strong style="font-size:0.85rem;">Indexes / Foreign Keys:</strong>
            <div class="tech-tags" style="margin-top:0.35rem; margin-bottom:0;">
              ${keyBadges}
            </div>
          </div>

          <div style="margin-top:0.9rem;">
            <strong style="font-size:0.85rem;">Columns (${table.columns.length}):</strong>
            <div class="columns-grid">${columnPills}</div>
          </div>

          ${enumSection}
        </div>
      </div>
    `;
  }

  function renderSqlTab(project) {
    if (project.kind === 'web') {
      const notes = (project.runGuide || [])
        .map((line) => `<li>${escapeHtml(line)}</li>`)
        .join('');
      const techTags = (project.technologies || [])
        .map((t) => `<span class="tech-tag">${escapeHtml(t)}</span>`)
        .join('');

      return `
        <div style="display:grid; gap:1rem;">
          <div class="table-detail-card">
            <h3 style="margin:0 0 0.5rem; font-size:1rem;">Technology Stack</h3>
            <div class="tech-tags" style="margin-bottom:0;">${techTags}</div>
          </div>
          <div class="table-detail-card">
            <h3 style="margin:0 0 0.5rem; font-size:1rem;">Integration &amp; Run Notes</h3>
            <ul style="margin:0; padding-left:1.2rem; color:var(--ink-secondary); font-size:0.9rem;">
              ${notes}
            </ul>
          </div>
        </div>
      `;
    }

    const dbOptSnippet = `default-character-set=${project.charset}\ndefault-collation=${project.collation}`;
    const dumpCommand = `mysqldump -u root --no-data --routines --triggers ${project.folder} > ${project.folder}_schema.sql`;

    const viewsHtml =
      project.views.length > 0
        ? project.views
            .map(
              (v, i) => `
          <div style="margin-bottom:1rem;">
            <div style="display:flex; justify-content:space-between; align-items:center; gap:0.5rem;">
              <strong style="font-family:var(--font-mono); font-size:0.88rem;">VIEW ${escapeHtml(v.name)}</strong>
              <button type="button" class="btn-mini" data-copy-sql="view-${i}">Copy SQL</button>
            </div>
            <pre class="sql-block" id="sql-view-${i}">${escapeHtml(v.sql)}</pre>
          </div>`
            )
            .join('')
        : `<p style="font-size:0.88rem; color:var(--ink-muted);">No SQL views found in <code>${escapeHtml(project.folder)}/</code>.</p>`;

    const triggersHtml =
      project.triggers.length > 0
        ? project.triggers
            .map(
              (tr, i) => `
          <div style="margin-bottom:1rem;">
            <div style="display:flex; justify-content:space-between; align-items:center; gap:0.5rem;">
              <strong style="font-family:var(--font-mono); font-size:0.88rem;">TRIGGER ${escapeHtml(tr.name)} (on ${escapeHtml(tr.table)})</strong>
              <button type="button" class="btn-mini" data-copy-sql="trigger-${i}">Copy SQL</button>
            </div>
            <pre class="sql-block" id="sql-trigger-${i}">${escapeHtml(tr.sql)}</pre>
          </div>`
            )
            .join('')
        : `<p style="font-size:0.88rem; color:var(--ink-muted);">No SQL triggers found in <code>${escapeHtml(project.folder)}/</code>.</p>`;

    return `
      <div>
        <h3 style="margin:0 0 0.4rem; font-size:0.98rem;">Database Options (<code>db.opt</code>)</h3>
        <pre class="sql-block">${escapeHtml(dbOptSnippet)}</pre>

        <h3 style="margin:1rem 0 0.4rem; font-size:0.98rem;">SQL Views (${project.views.length})</h3>
        ${viewsHtml}

        <h3 style="margin:1rem 0 0.4rem; font-size:0.98rem;">SQL Triggers (${project.triggers.length})</h3>
        ${triggersHtml}

        <h3 style="margin:1rem 0 0.4rem; font-size:0.98rem;">Export Schema-Only SQL</h3>
        <pre class="sql-block">${escapeHtml(dumpCommand)}</pre>
      </div>
    `;
  }

  function syncTabLabels(project) {
    const isWeb = project.kind === 'web';
    const schemaBtn = tabButtons.find((b) => b.dataset.tab === 'schema');
    const sqlBtn = tabButtons.find((b) => b.dataset.tab === 'sql');
    if (schemaBtn) schemaBtn.textContent = isWeb ? 'Modules & Files' : 'Interactive Schema Explorer';
    if (sqlBtn) sqlBtn.textContent = isWeb ? 'Tech & Run Notes' : 'Views, Triggers & Config';
  }

  function renderBody() {
    if (!activeProject) return;
    syncTabLabels(activeProject);

    tabButtons.forEach((btn) => {
      const isSelected = btn.dataset.tab === activeTab;
      btn.classList.toggle('is-active', isSelected);
      btn.setAttribute('aria-selected', String(isSelected));
    });

    if (activeTab === 'overview') {
      bodyEl.innerHTML = renderOverviewTab(activeProject);
    } else if (activeTab === 'preview') {
      bodyEl.innerHTML = renderPreviewTab(activeProject);
    } else if (activeTab === 'schema') {
      bodyEl.innerHTML = renderSchemaTab(activeProject);
    } else {
      bodyEl.innerHTML = renderSqlTab(activeProject);
    }
  }

  function open(project, triggerEl) {
    activeProject = project;
    activeTab = 'overview';
    selectedTableIndex = 0;
    lastFocusedEl = triggerEl || document.activeElement;

    folderEl.textContent = `/${project.folder}`;
    titleEl.textContent = project.title;
    if (launchLinkEl) {
      launchLinkEl.href = project.liveUrl;
    }
    renderBody();

    backdrop.hidden = false;
    backdrop.setAttribute('aria-hidden', 'false');
    document.body.style.overflow = 'hidden';
    dialog.focus();
  }

  function close() {
    backdrop.hidden = true;
    backdrop.setAttribute('aria-hidden', 'true');
    document.body.style.overflow = '';
    bodyEl.innerHTML = '';
    if (lastFocusedEl && typeof lastFocusedEl.focus === 'function') {
      lastFocusedEl.focus();
    }
  }

  tabButtons.forEach((btn) => {
    btn.addEventListener('click', () => {
      activeTab = btn.dataset.tab;
      renderBody();
    });
  });

  bodyEl.addEventListener('click', async (event) => {
    const switchBtn = event.target.closest('[data-switch-tab]');
    if (switchBtn) {
      activeTab = switchBtn.dataset.switchTab;
      renderBody();
      return;
    }

    const tableBtn = event.target.closest('[data-select-table]');
    if (tableBtn) {
      selectedTableIndex = Number(tableBtn.dataset.selectTable);
      renderBody();
      return;
    }

    const copyBtn = event.target.closest('[data-copy-sql]');
    if (copyBtn) {
      const targetEl = document.getElementById(`sql-${copyBtn.dataset.copySql}`);
      if (!targetEl) return;
      try {
        await navigator.clipboard.writeText(targetEl.textContent);
        const original = copyBtn.textContent;
        copyBtn.textContent = 'Copied!';
        setTimeout(() => {
          copyBtn.textContent = original;
        }, 1500);
      } catch {
        copyBtn.textContent = 'Copy manually';
      }
    }
  });

  closeBtn.addEventListener('click', close);

  backdrop.addEventListener('click', (event) => {
    if (event.target === backdrop) close();
  });

  document.addEventListener('keydown', (event) => {
    if (event.key === 'Escape' && !backdrop.hidden) {
      close();
    }
  });

  return { open, close };
}
