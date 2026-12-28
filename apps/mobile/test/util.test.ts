import assert from 'node:assert/strict';
import { test } from 'node:test';
import { age, appendUnique, channelUrl, continentOf, fold, imageUrl, isRecent, isRestricted, safeUrl, touch, uniqueBy } from '../src/lib/util.ts';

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

test('Russian state channels are left out, and names that only look alike stay', () => {
  assert.ok(isRestricted({ name: 'RT International', urls: ['https://rt-glb.rttv.com/dvr/rtnews/playlist.m3u8', 'https://www.rt.com/on-air/'] }));
  assert.ok(isRestricted({ name: 'Russia Today', urls: ['https://francais.rt.com/'] }));
  assert.ok(isRestricted({ name: 'Sputnik Afrique', urls: [] }));
  for (const [name, url] of [['RTI 1', 'https://rtiplay.ci/rti1/direct'], ['RTS', 'https://www.rts.ch'], ['ART TV', 'https://art.com'], ['RTB', null]] as const) {
    assert.equal(isRestricted({ name, urls: [url] }), false, name);
  }
});

test('a channel opens its live player, else the live stream on YouTube, never a raw video stream', () => {
  const yt = { platform: 'youtube', channel_url: 'https://www.youtube.com/@FRANCE24/', page_url: null };
  assert.equal(channelUrl(yt, true), 'https://www.youtube.com/@FRANCE24/live');
  assert.equal(channelUrl(yt, false), 'https://www.youtube.com/@FRANCE24/');
  assert.equal(channelUrl({ ...yt, page_url: 'https://rtiplay.ci/rti1/direct' }, true), 'https://rtiplay.ci/rti1/direct');
  assert.equal(channelUrl({ platform: 'satellite', channel_url: 'https://www.7info.ci', page_url: null }, true), 'https://www.7info.ci');
  const stream = { platform: 'streaming', channel_url: 'https://cdn.example.com/a.m3u8', page_url: null };
  assert.equal(channelUrl(stream, true), null);
  assert.equal(channelUrl({ ...stream, page_url: 'https://www.nci.ci/direct' }, true), 'https://www.nci.ci/direct');
});

test('two media with the same account are listed once', () => {
  assert.deepEqual(uniqueBy([{ h: '@SenewebTV', n: 1 }, { h: '@senewebtv', n: 2 }, { h: '@x', n: 3 }], (x) => x.h).map((x) => x.n), [1, 3]);
});
