// Behind the OKE ingress all readers share a few 10.x addresses. No database needed.
const { test, beforeEach, afterEach } = require('node:test');
const assert = require('node:assert/strict');
const { buildApp, READS_PER_SHARED_ADDRESS } = require('../src/app');

let app;
beforeEach(async () => {
  app = buildApp({ logger: false });
  app.register(async (f) => {
    f.get('/api/limit-test', async () => ({ ok: true }));
    f.post('/api/limit-test', async () => ({ ok: true }));
    f.get('/api/admin/limit-test', async () => ({ ok: true }));
    f.post('/api/limit-test-strict', { config: { rateLimit: { max: 5, timeWindow: '1 hour' } } }, async () => ({ ok: true }));
  });
  await app.ready();
});
afterEach(() => app.close());

const SHARED = '10.0.4.45';
async function allowed(method, url, ip, tries) {
  let ok = 0;
  for (let i = 0; i < tries; i += 1) {
    const res = await app.inject({ method, url, headers: { 'x-forwarded-for': ip } });
    if (res.statusCode === 200) ok += 1; else assert.equal(res.statusCode, 429);
  }
  return ok;
}

test('news reads from a shared address get the larger allowance, and still have a limit', async () => {
  assert.equal(await allowed('GET', '/api/limit-test', SHARED, READS_PER_SHARED_ADDRESS + 5), READS_PER_SHARED_ADDRESS);
});

test('a reader with a real address keeps 100 a minute', async () => {
  assert.equal(await allowed('GET', '/api/limit-test', '203.0.113.7', 105), 100);
});

test('writes and admin pages from a shared address keep 100, even after many reads', async () => {
  assert.equal(await allowed('GET', '/api/limit-test', SHARED, 300), 300);
  assert.equal(await allowed('POST', '/api/limit-test', SHARED, 60), 60);
  assert.equal(await allowed('GET', '/api/admin/limit-test', SHARED, 50), 40, 'admin shares the 100 with writes');
});

test('a route with its own stricter limit keeps it', async () => {
  assert.equal(await allowed('POST', '/api/limit-test-strict', SHARED, 8), 5);
});
