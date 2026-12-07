import { escapeHtml, formatBytes } from '../utils/dom.js';

/**
 * Renders a reusable project card with live app preview link,
 * key database tables or source modules, tech badges, and explorer modal trigger.
 */
export function renderProjectCard(project) {
  const isWeb = project.kind === 'web';
  const nodesSource = isWeb ? project.modules || [] : project.tables || [];
  const previewNodesList = nodesSource.slice(0, 4);
  const remainingCount = Math.max(0, nodesSource.length - 4);

  const previewNodes = previewNodesList
    .map((item) => {
      const title = isWeb
        ? `${item.name}: ${item.role}`
        : `${item.name} (${item.columns.length} columns)`;
      return `
      <div class="schema-mini-node" title="${escapeHtml(title)}">
        ${escapeHtml(item.name)}
      </div>`;
    })
    .join('');

  const extraNode =
    remainingCount > 0
      ? `<div class="schema-mini-node">+${remainingCount} more ${isWeb ? 'modules' : 'tables'}</div>`
      : '';

  const techBadges = project.technologies
    .map((tech) => `<span class="tech-tag">${escapeHtml(tech)}</span>`)
    .join('');

  let metricText = `${project.stats.files} files`;
  if (!isWeb) {
    const viewTriggerText =
      project.stats.views || project.stats.triggers
        ? ` · ${project.stats.views} views · ${project.stats.triggers} trigger`
        : '';
    metricText = `${project.stats.tables} tables${viewTriggerText}`;
  } else {
    metricText = `${project.artifactType}`;
  }

  return `
    <article class="project-card" data-project-id="${escapeHtml(project.id)}">
      <div class="project-preview accent-${escapeHtml(project.accent)}">
        <div class="preview-top-bar">
          <span class="folder-code">/${escapeHtml(project.folder)}</span>
          <span class="screenshot-status">${isWeb ? 'Live Embedded App' : 'Interactive Web App'}</span>
        </div>
        <div class="schema-mini-canvas" aria-label="Core components in ${escapeHtml(project.folder)}">
          ${previewNodes}
          ${remainingCount > 0 && previewNodesList.length === 4 ? '' : extraNode}
        </div>
      </div>

      <div class="project-body">
        <div class="project-meta-row">
          <span>${escapeHtml(project.categoryLabel)}</span>
          <span>${escapeHtml(formatBytes(project.stats.totalBytes))}</span>
        </div>

        <h3 class="project-title">${escapeHtml(project.title)}</h3>
        <p class="project-summary">${escapeHtml(project.summary)}</p>

        <div class="tech-tags" aria-label="Detected technologies">
          ${techBadges}
        </div>

        <div class="project-footer">
          <span class="project-metrics">${escapeHtml(metricText)}</span>
          <div class="project-actions">
            <a
              href="${escapeHtml(project.liveUrl)}"
              target="_blank"
              rel="noopener noreferrer"
              class="btn-launch"
            >
              Open Live App ↗
            </a>
            <button
              type="button"
              class="btn-inspect"
              data-open-project="${escapeHtml(project.id)}"
            >
              Explore
            </button>
          </div>
        </div>
      </div>
    </article>
  `;
}
