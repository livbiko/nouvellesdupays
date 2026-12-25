// POST /api/csp-report (2026-12-03): violation reports for the web pages' Content-Security-Policy
// (apps/web/next.config.ts; a Report-Only trial until 2026-12-25, enforced since, so each report is now something a
// browser actually BLOCKED). Each report is written to the API log as one "csp-violation" line - read them with
//   kubectl -n nouvellesdupays logs -l app=nouvellesdupays-api --tail=-1 | grep csp-violation
// Privacy: only the page path (no query string), the directive and the blocked origin + path are kept - never query
// strings, which can carry search terms or tokens.

const MAX_BODY = 16 * 1024;

// "https://host/path?x=1" -> "https://host/path"; keywords ("inline", "eval", "data", "blob", ...) unchanged.
function stripUrl(u) {
  const s = String(u || '').slice(0, 500);
  if (!/^https?:\/\//i.test(s)) return s.slice(0, 40);
  try {
    const x = new URL(s);
    return `${x.origin}${x.pathname}`.slice(0, 200);
  } catch {
    return '';
  }
}

function pagePath(u) {
  try {
    return new URL(String(u || '')).pathname.slice(0, 120);
  } catch {
    return '';
  }
}

// Both formats: the legacy report-uri body { "csp-report": {...} } and the Reporting API array of
// { type: "csp-violation", body: {...} }. Returns the reports it understood (at most 20).
function parseReports(body) {
  const out = [];
  const add = (r, legacy) => {
    if (!r || typeof r !== 'object') return;
    const directive = String((legacy ? r['effective-directive'] || r['violated-directive'] : r.effectiveDirective) || '').split(' ')[0].slice(0, 40);
    if (!directive) return;
    out.push({
      page: pagePath(legacy ? r['document-uri'] : r.documentURL),
      directive,
      blocked: stripUrl(legacy ? r['blocked-uri'] : r.blockedURL),
      source: stripUrl(legacy ? r['source-file'] : r.sourceFile),
      disposition: String((legacy ? r.disposition : r.disposition) || 'report').slice(0, 10),
    });
  };
  if (Array.isArray(body)) {
    for (const item of body.slice(0, 20)) if (item && item.type === 'csp-violation') add(item.body, false);
  } else if (body && typeof body === 'object' && body['csp-report']) {
    add(body['csp-report'], true);
  }
  return out;
}

function registerCspReportRoute(fastify) {
  // Browsers send these content types; parse them as JSON, small bodies only.
  for (const type of ['application/csp-report', 'application/reports+json']) {
    fastify.addContentTypeParser(type, { parseAs: 'string', bodyLimit: MAX_BODY }, (req, body, done) => {
      try {
        done(null, JSON.parse(body));
      } catch {
        done(null, null);
      }
    });
  }
  fastify.post('/api/csp-report', { bodyLimit: MAX_BODY }, async (req, reply) => {
    for (const r of parseReports(req.body)) req.log.warn({ csp: r }, 'csp-violation');
    return reply.code(204).send();
  });
}

module.exports = { registerCspReportRoute, parseReports, stripUrl };
