import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { test } from 'node:test';
import { geoArea } from 'd3-geo';
import { drag, MAX_ZOOM, outline, prepare, quickOutline, tap, visible, zoomTo, type Place, type Shape, type View } from '../src/lib/globe.ts';

const shapes: Shape[] = JSON.parse(readFileSync(new URL('../src/lib/world.json', import.meta.url), 'utf8'));
const coarse: Shape[] = JSON.parse(readFileSync(new URL('../src/lib/worldCoarse.json', import.meta.url), 'utf8'));
const W = 390, H = 320, R = 148;
const place = (iso: string, lat: number, lng: number): Place => ({ iso, lat, lng });
const places = [place('CI', 5.36, -4.0), place('GH', 5.6, -0.19), place('TG', 6.13, 1.22), place('BJ', 6.37, 2.39), place('BR', -15.8, -47.9), place('SG', 1.35, 103.8), place('NZ', -41.3, 174.8)];
const over = (lat: number, lng: number, zoom = 1): View => ({ lat, lng, zoom });

test('every outline is a small part of the globe, not everything around it', () => {
  for (const s of [...shapes, ...coarse]) for (const p of s.polygons) assert.ok(geoArea({ type: 'Polygon', coordinates: p }) < 1.5, String(s.iso));
});

test('only the side facing the reader is drawn', () => {
  const seen = visible(places, over(5, 0), W, H, R).map((p) => p.iso);
  assert.ok(seen.includes('CI') && !seen.includes('NZ'));
  assert.equal(outline(shapes.filter((s) => s.iso === 'NZ'), over(5, 0), W, H, R), '');
});

test('tapping a large country opens it, and the sea or the space around does nothing', () => {
  assert.deepEqual(tap(W / 2, H / 2, shapes, places, over(-8, -55), W, H, R), { open: 'BR' });
  assert.equal(tap(W / 2, H / 2, shapes, places, over(0, -25), W, H, R), null);
  assert.equal(tap(2, 2, shapes, places, over(0, 0), W, H, R), null);
});

test('small neighbours first zoom in, then each can be opened', () => {
  for (const p of places.filter((x) => ['TG', 'BJ', 'GH', 'CI'].includes(x.iso))) {
    let view = over(5, -4), x = 0, y = 0;
    for (let i = 0; i < 5; i++) {
      ({ x, y } = visible([p], view, W, H, R)[0]);
      const hit = tap(x, y, shapes, places, view, W, H, R);
      assert.ok(hit);
      if ('open' in hit) { assert.equal(hit.open, p.iso); view = over(0, 0, 99); break; }
      assert.ok(hit.zoom.zoom > view.zoom);
      view = hit.zoom;
    }
    assert.equal(view.zoom, 99, `${p.iso} never opened`);
  }
});

test('a state too small to have an outline opens from its dot', () => {
  const hit = tap(W / 2, H / 2, shapes, places, over(1.35, 103.8, MAX_ZOOM), W, H, R);
  assert.deepEqual(hit, { open: 'SG' });
});

test('the ground follows the finger, across the date line and never past the poles', () => {
  const v = drag(over(0, 0), 10, 0, R);
  assert.ok(Math.abs(visible([place('X', 0, 0)], v, W, H, R)[0].x - (W / 2 + 10)) < 0.1);
  assert.ok(drag(over(0, 179), -20, 0, R).lng < -170);
  assert.equal(drag(over(70, 0), 0, 500, R).lat, 80);
  assert.equal(zoomTo(over(0, 0), 50).zoom, MAX_ZOOM);
  assert.equal(zoomTo(over(0, 0), 0.2).zoom, 1);
});

test('the quick drawing used while turning matches the exact one', () => {
  const box = (path: string) => {
    const n = [...path.matchAll(/(-?[\d.]+),(-?[\d.]+)/g)].map((m) => [Number(m[1]), Number(m[2])]);
    return [Math.min(...n.map((p) => p[0])), Math.max(...n.map((p) => p[0])), Math.min(...n.map((p) => p[1])), Math.max(...n.map((p) => p[1]))];
  };
  const brazil = shapes.filter((s) => s.iso === 'BR');
  for (const view of [over(-8, -55), over(20, -30), over(-8, -55, 1.5)]) {
    const exact = box(outline(brazil, view, W, H, R)), quick = box(quickOutline(prepare(brazil), view, W, H, R));
    exact.forEach((x, i) => assert.ok(Math.abs(x - quick[i]) <= 1.5, `${exact} / ${quick}`));
  }
  assert.equal(quickOutline(prepare(brazil), over(10, 120), W, H, R), '');
});
