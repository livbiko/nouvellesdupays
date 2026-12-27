import assert from 'node:assert/strict';
import { test } from 'node:test';
import { age, appendUnique, continentOf, fold, imageUrl, isRecent, safeUrl, touch } from '../src/lib/util.ts';

test('only web addresses are opened', () => {
  assert.equal(safeUrl(' https://7info.ci/a '), 'https://7info.ci/a');
  for (const bad of ['javascript:alert(1)', 'intent://x', 'file:///etc', 'https://', '', null]) assert.equal(safeUrl(bad), null);
});

test('pictures are asked for over https', () => {
  assert.equal(imageUrl('http://a.ci/x.jpg'), 'https://a.ci/x.jpg');
  assert.equal(imageUrl('data:image/png;base64,x'), null);
});

test('a page that repeats rows adds only the new ones', () => {
  assert.deepEqual(appendUnique([{ id: 1 }, { id: 2 }], [{ id: 2 }, { id: 3 }, { id: 3 }]).map((x) => x.id), [1, 2, 3]);
  const same = [{ id: 1 }];
  assert.equal(appendUnique(same, [{ id: 1 }]), same);
});

test('search ignores accents and case', () => {
  assert.ok(fold("Côte d'Ivoire").includes(fold('COTE')));
});

test('ages', () => {
  const now = Date.parse('2026-12-27T12:00:00Z');
  assert.deepEqual(age('2026-12-27T12:05:00Z', now), { unit: 'now', value: 0 });
  assert.deepEqual(age('2026-12-27T11:01:00Z', now), { unit: 'min', value: 59 });
  assert.deepEqual(age('2026-12-26T12:30:00Z', now), { unit: 'hour', value: 23 });
  assert.deepEqual(age('2026-12-21T12:00:00Z', now), { unit: 'day', value: 6 });
  assert.equal(age('2026-12-01T12:00:00Z', now)?.unit, 'date');
  assert.equal(age('nonsense', now), null);
  assert.equal(age(null, now), null);
});

test('recent means inside the window, and a missing date is not recent', () => {
  const now = Date.parse('2026-12-27T12:00:00Z');
  assert.equal(isRecent('2026-12-26T12:00:00Z', 48, now), true);
  assert.equal(isRecent('2026-12-20T12:00:00Z', 48, now), false);
  assert.equal(isRecent(null, 48, now), false);
});

test('the saved lists stay under the limit, oldest out first', () => {
  assert.deepEqual(touch(['b', 'a'], 'c', 2), { keep: ['c', 'b'], drop: ['a'] });
  assert.deepEqual(touch(['b', 'a'], 'a', 2), { keep: ['a', 'b'], drop: [] });
});

test('every region the site uses has the right continent', () => {
  const expected: Record<string, string> = {
    'West Africa': 'africa', 'North Africa': 'africa', 'Southern Europe': 'europe', Europe: 'europe', Caribbean: 'americas',
    'South America': 'americas', 'Central America': 'americas', 'Middle East': 'middleEast', Oceania: 'oceania',
    Caucasus: 'asia', 'Central Asia': 'asia', Asia: 'asia',
  };
  for (const [region, continent] of Object.entries(expected)) assert.equal(continentOf(region), continent, region);
});
