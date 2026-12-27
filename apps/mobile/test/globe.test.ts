import assert from 'node:assert/strict';
import { test } from 'node:test';
import { CLOSEST, facing, pick } from '../src/lib/globe.ts';

test('only the side of the globe that faces the reader can be tapped', () => {
  const camera = { lat: 5, lng: 10, altitude: 1.75 };
  assert.equal(facing({ lat: 5.4, lng: -4 }, camera), true); // Abidjan
  assert.equal(facing({ lat: -41, lng: 175 }, camera), false); // Wellington
  assert.equal(facing({ lat: 5, lng: 10 + 80 }, camera), false); // just over the horizon
  assert.equal(facing({ lat: 0, lng: -179 }, { ...camera, lat: 0, lng: 179 }), true); // across the date line
});

test('a tap opens the dot under the finger, or brings crowded dots closer', () => {
  const dots = [{ iso: 'TG', x: 100, y: 100 }, { iso: 'BJ', x: 105, y: 100 }, { iso: 'BR', x: 20, y: 200 }];
  assert.deepEqual(pick(dots, 30, 205, 1.75), { open: 'BR' });
  assert.equal(pick(dots, 101, 100, 1.75), 'closer');
  assert.deepEqual(pick(dots, 101, 100, CLOSEST), { open: 'TG' });
  assert.equal(pick(dots, 300, 300, 1.75), null);
});
