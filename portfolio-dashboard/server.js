/**
 * Portfolio Dashboard server:
 * - Serves static assets from portfolio-dashboard/
 * - Mounts safe sibling project previews & media under /projects/:slug/
 * - Supports HTTP Range requests for video playback (.mp4)
 * - Exposes /api/apps/:appId REST endpoints backed by node:sqlite databases
 * - Blocks raw database files, dotfiles, and node_modules from direct HTTP downloads
 */
const http = require('http');
const fs = require('fs');
const path = require('path');
const { handleApiRequest } = require('./src/db/api');

const PORT = Number(process.env.PORT) || 8080;
const HOST = process.env.HOST || '127.0.0.1';
const ROOT_DIR = __dirname;
const WORKSPACE_DIR = path.resolve(ROOT_DIR, '..');

const PROJECT_MOUNTS = {
  portfolio: path.join(WORKSPACE_DIR, 'portfolio'),
  'local-ai-chess': path.join(WORKSPACE_DIR, 'local-ai-chess', 'dist'),
  flappybird: path.join(WORKSPACE_DIR, 'flappybird'),
  'cebu-pics': path.join(WORKSPACE_DIR, 'pics from cebu'),
};

const MIME_TYPES = {
  '.html': 'text/html; charset=utf-8',
  '.css': 'text/css; charset=utf-8',
  '.js': 'application/javascript; charset=utf-8',
  '.mjs': 'application/javascript; charset=utf-8',
  '.json': 'application/json; charset=utf-8',
  '.svg': 'image/svg+xml',
  '.png': 'image/png',
  '.jpg': 'image/jpeg',
  '.jpeg': 'image/jpeg',
  '.webp': 'image/webp',
  '.gif': 'image/gif',
  '.mp4': 'video/mp4',
  '.ico': 'image/x-icon',
  '.woff': 'font/woff',
  '.woff2': 'font/woff2',
  '.ttf': 'font/ttf',
};

const BLOCKED_EXTENSIONS = new Set(['.ibd', '.frm', '.opt', '.TRG', '.TRN', '.sqlite', '.sql', '.env']);

function isWithinDir(parentDir, targetPath) {
  const rel = path.relative(parentDir, targetPath);
  return rel === '' || (!rel.startsWith('..') && !path.isAbsolute(rel));
}

function hasHiddenOrBlockedSegment(relPath) {
  const segments = relPath.split(path.sep).filter(Boolean);
  return segments.some((seg) => seg.startsWith('.') || seg === 'node_modules');
}

function serveStaticFile(req, res, baseDir, relRequestPath) {
  const cleanRel = path.normalize(relRequestPath).replace(/^(\.\.[/\\])+/, '');
  let filePath = path.join(baseDir, cleanRel === path.sep || cleanRel === '.' || cleanRel === '' ? 'index.html' : cleanRel);

  if (!isWithinDir(baseDir, filePath)) {
    res.writeHead(403, { 'Content-Type': 'text/plain; charset=utf-8' });
    res.end('403 Forbidden');
    return;
  }

  const relFromBase = path.relative(baseDir, filePath);
  if (hasHiddenOrBlockedSegment(relFromBase)) {
    res.writeHead(403, { 'Content-Type': 'text/plain; charset=utf-8' });
    res.end('403 Forbidden');
    return;
  }

  const ext = path.extname(filePath);
  if (BLOCKED_EXTENSIONS.has(ext) || path.basename(filePath).startsWith('.env')) {
    res.writeHead(403, { 'Content-Type': 'text/plain; charset=utf-8' });
    res.end('403 Forbidden: Protected files are not served publicly.');
    return;
  }

  fs.stat(filePath, (err, stats) => {
    if (!err && stats.isDirectory()) {
      filePath = path.join(filePath, 'index.html');
    }

    fs.stat(filePath, (fileErr, fileStats) => {
      if (fileErr || !fileStats.isFile()) {
        res.writeHead(404, { 'Content-Type': 'text/plain; charset=utf-8' });
        res.end('404 Not Found');
        return;
      }

      const fileExt = path.extname(filePath).toLowerCase();
      const contentType = MIME_TYPES[fileExt] || 'application/octet-stream';
      const total = fileStats.size;
      const range = req.headers.range;

      if (range && fileExt === '.mp4') {
        const match = /^bytes=(\d*)-(\d*)$/.exec(range);
        if (!match) {
          res.writeHead(416, { 'Content-Range': `bytes */${total}` });
          res.end();
          return;
        }
        const start = match[1] ? Number(match[1]) : 0;
        const end = match[2] ? Math.min(Number(match[2]), total - 1) : total - 1;
        if (start >= total || start > end) {
          res.writeHead(416, { 'Content-Range': `bytes */${total}` });
          res.end();
          return;
        }
        res.writeHead(206, {
          'Content-Range': `bytes ${start}-${end}/${total}`,
          'Accept-Ranges': 'bytes',
          'Content-Length': end - start + 1,
          'Content-Type': contentType,
        });
        fs.createReadStream(filePath, { start, end }).pipe(res);
        return;
      }

      res.writeHead(200, {
        'Content-Type': contentType,
        'Content-Length': total,
        'Accept-Ranges': 'bytes',
      });
      fs.createReadStream(filePath).pipe(res);
    });
  });
}

const server = http.createServer((req, res) => {
  const urlPath = decodeURIComponent((req.url || '/').split('?')[0]);

  if (urlPath.startsWith('/api/')) {
    handleApiRequest(req, res, urlPath);
    return;
  }

  if (urlPath.startsWith('/projects/')) {
    const rest = urlPath.slice('/projects/'.length);
    const slashIdx = rest.indexOf('/');
    const slug = slashIdx === -1 ? rest : rest.slice(0, slashIdx);
    const mountDir = PROJECT_MOUNTS[slug];

    if (!mountDir) {
      res.writeHead(404, { 'Content-Type': 'text/plain; charset=utf-8' });
      res.end('404 Project Not Found');
      return;
    }

    if (slashIdx === -1) {
      res.writeHead(302, { Location: `/projects/${slug}/` });
      res.end();
      return;
    }

    const subPath = rest.slice(slashIdx + 1) || 'index.html';
    serveStaticFile(req, res, mountDir, subPath);
    return;
  }

  serveStaticFile(req, res, ROOT_DIR, urlPath);
});

server.listen(PORT, HOST, () => {
  console.log(`Portfolio running at http://${HOST}:${PORT}`);
});
