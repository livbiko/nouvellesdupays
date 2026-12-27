const Fastify = require('fastify');
const cors = require('@fastify/cors');
const rateLimit = require('@fastify/rate-limit');
const { getPool } = require('@nouvellesdupays/shared/src/db');
const routes = require('./routes');
const { registerCspReportRoute } = require('./cspReport');
const { ALLOWED_ORIGINS } = require('./origins');

// A direct call from the cluster pod network (10.42.0.0/16), without a proxy header. Uses the socket address, not
// req.ip (trustProxy would let a header choose it).
function isInClusterCall(req) {
  if (req.headers['x-forwarded-for'] || req.headers['x-real-ip']) return false;
  const addr = String(req.socket?.remoteAddress || '').replace(/^::ffff:/, '');
  return /^10\.42\.\d{1,3}\.\d{1,3}$/.test(addr);
}

// The OKE ingress hides visitors' addresses, so every reader arrives as one of a few 10.x addresses. A limit of 100 a
// minute would then be for all of them together, and a busy minute would refuse the news to everyone. Public reads
// from such an address get a larger allowance, counted apart; writes, admin and /health keep the normal limits. If
// the ingress starts passing real addresses, each reader is back to 100 without a change here.
const READS_PER_SHARED_ADDRESS = 1200;
function isSharedRead(req) {
  return (req.method === 'GET' || req.method === 'HEAD')
    && req.url.startsWith('/api/') && !req.url.startsWith('/api/admin')
    && /^(::ffff:)?10\./.test(req.ip || '');
}

// Split out from index.js so tests can build a fully-configured instance
// via fastify.inject() without binding a real port (the standard Fastify
// testing pattern) -- index.js is the only thing that calls .listen().
function buildApp(opts = {}) {
  // trustProxy is required for rate-limit to key off the real client IP --
  // requests arrive via ingress-nginx (X-Forwarded-For), not directly.
  const fastify = Fastify({ logger: true, trustProxy: true, ...opts });
  fastify.pg = getPool();

  // 2026-12-03: security headers on every API response (HSTS comes from the ingress). The API returns JSON and the
  // admin-uploaded thumbnails only, so nothing may frame it or run from it; a header a route set itself is kept.
  const SECURITY_HEADERS = {
    'content-security-policy': "default-src 'none'; frame-ancestors 'none'; base-uri 'none'",
    'x-frame-options': 'DENY',
    'x-content-type-options': 'nosniff',
    'referrer-policy': 'strict-origin-when-cross-origin',
    'cross-origin-resource-policy': 'same-site',
  };
  fastify.addHook('onSend', async (req, reply, payload) => {
    for (const [k, v] of Object.entries(SECURITY_HEADERS)) if (!reply.hasHeader(k)) reply.header(k, v);
    return payload;
  });

  fastify.register(cors, {
    origin: (origin, cb) => {
      // No Origin header means a non-browser request (curl, server-to-server,
      // health checks) -- CORS only governs browser fetches, so allow those.
      // For disallowed browser origins, resolve `false` (not an Error): the
      // request still completes normally, just without an
      // Access-Control-Allow-Origin header, so the browser's own same-origin
      // policy blocks JS from reading the response. Passing an Error here
      // instead turns every disallowed-origin request into a 500, which is
      // both the wrong status code and unnecessarily breaks any non-browser
      // caller that happens to send an Origin header.
      cb(null, !origin || ALLOWED_ORIGINS.includes(origin));
    },
  });
  fastify.register(rateLimit, {
    max: (req) => (isSharedRead(req) ? READS_PER_SHARED_ADDRESS : 100),
    keyGenerator: (req) => (isSharedRead(req) ? `read:${req.ip}` : req.ip),
    timeWindow: '1 minute',
    // CR-2026-11-18-05: the web pods' server-side rendering calls the API inside the cluster (API_INTERNAL_URL);
    // those calls must not share one bucket for every reader. Public traffic always comes through the ingress, which
    // adds X-Forwarded-For, so it stays limited.
    allowList: (req) => isInClusterCall(req),
  });
  fastify.register(routes);
  // 2026-12-03: CSP Report-Only trial reports (see cspReport.js).
  fastify.register(async (f) => registerCspReportRoute(f));

  return fastify;
}

module.exports = { buildApp, ALLOWED_ORIGINS, isInClusterCall, READS_PER_SHARED_ADDRESS };
