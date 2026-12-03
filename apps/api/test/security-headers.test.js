// Security headers on every API response (2026-12-03). Uses an unknown path: no database query is made.
const { test, after } = require('node:test');
const assert = require('node:assert/strict');
const { buildApp } = require('../src/app');

const app = buildApp({ logger: false });
after(() => app.close());

test('every response carries the security headers', async () => {
  const res = await app.inject({ method: 'GET', url: '/api/this-route-does-not-exist' });
  assert.equal(res.statusCode, 404);
  assert.equal(res.headers['x-content-type-options'], 'nosniff');
  assert.equal(res.headers['x-frame-options'], 'DENY');
  assert.equal(res.headers['referrer-policy'], 'strict-origin-when-cross-origin');
  assert.equal(res.headers['cross-origin-resource-policy'], 'same-site');
  assert.match(res.headers['content-security-policy'], /frame-ancestors 'none'/);
  assert.match(res.headers['content-security-policy'], /default-src 'none'/);
});
