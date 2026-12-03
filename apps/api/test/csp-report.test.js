// POST /api/csp-report (2026-12-03) - no database.
const { test, after } = require('node:test');
const assert = require('node:assert/strict');
const { buildApp } = require('../src/app');
const { parseReports, stripUrl } = require('../src/cspReport');

const app = buildApp({ logger: false });
after(() => app.close());

test('legacy report-uri format: parsed, query strings dropped', () => {
  const r = parseReports({ 'csp-report': {
    'document-uri': 'https://nouvellesdupays.com/youtube?q=secret+search',
    'violated-directive': 'img-src',
    'effective-directive': 'img-src',
    'blocked-uri': 'https://cdn.example.org/pic.jpg?token=abc',
    'source-file': 'https://nouvellesdupays.com/_next/x.js?v=1',
  } });
  assert.deepEqual(r, [{ page: '/youtube', directive: 'img-src', blocked: 'https://cdn.example.org/pic.jpg', source: 'https://nouvellesdupays.com/_next/x.js', disposition: 'report' }]);
});

test('Reporting API format: csp-violation items only, from the first 20 items', () => {
  const item = { type: 'csp-violation', body: { documentURL: 'https://nouvellesdupays.com/', effectiveDirective: 'script-src-elem', blockedURL: 'inline', disposition: 'report' } };
  const r = parseReports([item, { type: 'deprecation', body: {} }, ...Array(30).fill(item)]);
  assert.equal(r.length, 19); // 20 items looked at, the deprecation one skipped
  assert.deepEqual(r[0], { page: '/', directive: 'script-src-elem', blocked: 'inline', source: '', disposition: 'report' });
});

test('stripUrl keeps keywords short and drops credentials-like parts', () => {
  assert.equal(stripUrl('eval'), 'eval');
  assert.equal(stripUrl('https://user:pw@host.example/a?b=c'), 'https://host.example/a');
});

test('endpoint: both content types give 204; junk and empty bodies too', async () => {
  for (const [type, payload] of [
    ['application/csp-report', JSON.stringify({ 'csp-report': { 'document-uri': 'https://nouvellesdupays.com/', 'violated-directive': 'img-src', 'blocked-uri': 'https://x.example/y' } })],
    ['application/reports+json', JSON.stringify([{ type: 'csp-violation', body: { documentURL: 'https://nouvellesdupays.com/', effectiveDirective: 'img-src', blockedURL: 'https://x.example/y' } }])],
    ['application/csp-report', 'not json'],
    ['application/json', '{}'],
  ]) {
    const res = await app.inject({ method: 'POST', url: '/api/csp-report', headers: { 'content-type': type }, payload });
    assert.equal(res.statusCode, 204, `${type} ${payload.slice(0, 20)}`);
  }
});

test('endpoint: bodies over 16 KB are refused', async () => {
  const res = await app.inject({ method: 'POST', url: '/api/csp-report', headers: { 'content-type': 'application/csp-report' }, payload: 'x'.repeat(20000) });
  assert.equal(res.statusCode, 413);
});
