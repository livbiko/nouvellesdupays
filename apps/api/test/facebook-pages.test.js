// GET /api/facebook/pages filtering (2026-12-02) - pure, no database.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { parseParams, queryPages } = require('../src/facebook');

const page = (id, name, iso, country, continent, region, language = null) => ({
  key: `fbpage-${id}`, id, name, url: `https://www.facebook.com/${name.toLowerCase().replace(/\W+/g, '')}`,
  country_iso: iso, country_name: country, continent, region, language, languages: language ? [language] : [], categories: [],
});
const ENTRIES = [
  page(1, 'Abidjan.net', 'CI', 'Côte d’Ivoire', 'afrique', 'Western Africa', 'fr'),
  page(2, 'Fraternité Matin', 'CI', 'Côte d’Ivoire', 'afrique', 'Western Africa', 'fr'),
  page(3, 'Punch', 'NG', 'Nigeria', 'afrique', 'Western Africa', 'en'),
  page(4, 'The Citizen', 'TZ', 'Tanzania', 'afrique', 'Eastern Africa', 'en'),
  page(5, 'Le Monde', 'FR', 'France', 'europe', 'Western Europe', 'fr'),
];

test('no filter: every page, paged', () => {
  const r = queryPages(ENTRIES, { ...parseParams({}), per: 2 });
  assert.equal(r.total, 5);
  assert.deepEqual(r.items.map((e) => e.id), [1, 2]);
  const p3 = queryPages(ENTRIES, { ...parseParams({ page: '3' }), per: 2 });
  assert.deepEqual(p3.items.map((e) => e.id), [5]);
});

test('country, continent and language filters combine', () => {
  assert.deepEqual(queryPages(ENTRIES, parseParams({ country: 'ci' })).items.map((e) => e.id), [1, 2]);
  assert.deepEqual(queryPages(ENTRIES, parseParams({ continent: 'afrique', lang: 'en' })).items.map((e) => e.id), [3, 4]);
  assert.equal(queryPages(ENTRIES, parseParams({ continent: 'europe', lang: 'en' })).total, 0);
});

test('search ignores accents and case, and looks at the name and the country', () => {
  assert.deepEqual(queryPages(ENTRIES, parseParams({ q: 'fraternite' })).items.map((e) => e.id), [2]);
  assert.deepEqual(queryPages(ENTRIES, parseParams({ q: 'COTE D IVOIRE' })).items.map((e) => e.id), [1, 2]);
});

test('bad parameters are ignored, not errors', () => {
  // (country is cut to 2 letters by parseParams, so an invalid code is used here: '9x')
  const r = queryPages(ENTRIES, parseParams({ country: '9x', continent: 'mars', lang: 'xx', page: '-4', per: '9999' }));
  assert.equal(r.total, 5);
  assert.equal(r.items.length, 5);
});
