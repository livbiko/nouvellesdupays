import { geoContains, geoDistance, geoOrthographic, geoPath, type GeoPermissibleObjects } from 'd3-geo';

/** A country's outline from world.json; `iso` is null for land the site has no page for. */
export interface Shape { iso: string | null; polygons: number[][][][] }
export interface Place { iso: string; lng: number; lat: number }
export interface View { lng: number; lat: number; zoom: number }

export const MAX_ZOOM = 8;
/** A fingertip, in points. */
const TOUCH = 14;
const RAD = Math.PI / 180;

const clamp = (x: number, min: number, max: number) => Math.min(max, Math.max(min, x));
export const zoomTo = (v: View, zoom: number): View => ({ ...v, zoom: clamp(zoom, 1, MAX_ZOOM) });

/** Turns the globe so that the ground follows the finger. */
export function drag(v: View, dx: number, dy: number, radius: number): View {
  const degrees = 1 / (RAD * radius * v.zoom);
  const lng = v.lng - (dx * degrees) / Math.max(0.3, Math.cos(v.lat * RAD));
  return { ...v, lng: ((lng + 540) % 360 + 360) % 360 - 180, lat: clamp(v.lat + dy * degrees, -80, 80) };
}

export function projection(v: View, width: number, height: number, radius: number) {
  return geoOrthographic()
    .rotate([-v.lng, -v.lat]).translate([width / 2, height / 2]).scale(radius * v.zoom)
    .clipAngle(90).clipExtent([[-2, -2], [width + 2, height + 2]]).precision(0);
}

const geometry = (polygons: number[][][][]): GeoPermissibleObjects => ({ type: 'MultiPolygon', coordinates: polygons });

/** SVG path of the outlines that face the reader. */
export function outline(shapes: Shape[], v: View, width: number, height: number, radius: number): string {
  return geoPath(projection(v, width, height, radius)).digits(1)(geometry(shapes.flatMap((s) => s.polygons))) ?? '';
}

export function visible(places: Place[], v: View, width: number, height: number, radius: number): (Place & { x: number; y: number })[] {
  const project = projection(v, width, height, radius);
  return places.flatMap((p) => {
    if (geoDistance([p.lng, p.lat], [v.lng, v.lat]) > 88 * RAD) return [];
    const at = project([p.lng, p.lat]);
    return at && at[0] >= 0 && at[0] <= width && at[1] >= 0 && at[1] <= height ? [{ ...p, x: at[0], y: at[1] }] : [];
  });
}

export type Tap = { open: string } | { zoom: View } | null;

/** One country under the finger opens; several bring the globe closer, so that a small country can be picked too. */
export function tap(x: number, y: number, shapes: Shape[], places: Place[], v: View, width: number, height: number, radius: number): Tap {
  if (Math.hypot(x - width / 2, y - height / 2) > radius * v.zoom + TOUCH) return null;
  const near = visible(places, v, width, height, radius)
    .map((p) => ({ iso: p.iso, distance: Math.hypot(p.x - x, p.y - y) }))
    .filter((p) => p.distance <= TOUCH).sort((a, b) => a.distance - b.distance);
  const spot = projection(v, width, height, radius).invert?.([x, y]);
  const onGlobe = spot && spot.every(Number.isFinite) ? spot : null;
  const under = onGlobe ? shapes.find((s) => s.iso && geoContains(geometry(s.polygons), onGlobe))?.iso : undefined;
  const found = new Set([...(under ? [under] : []), ...near.map((p) => p.iso)]);
  if (found.size === 0) return null;
  if (found.size > 1 && onGlobe && v.zoom < MAX_ZOOM) {
    return { zoom: zoomTo({ ...v, lng: onGlobe[0], lat: clamp(onGlobe[1], -80, 80) }, v.zoom * 2.5) };
  }
  // At the closest zoom, a dot right under the finger wins: it may be a tiny state inside a larger one.
  const open = near[0] && near[0].distance <= TOUCH / 2 ? near[0].iso : under ?? near[0]?.iso;
  return open ? { open } : null;
}

/** Outlines as points on a unit sphere, for quickOutline. */
export function prepare(shapes: Shape[]): Float32Array[] {
  return shapes.flatMap((s) => s.polygons.flat()).map((ring) => {
    const out = new Float32Array(ring.length * 3);
    ring.forEach(([lng, lat], i) => {
      const r = Math.cos(lat * RAD);
      out.set([r * Math.cos(lng * RAD), r * Math.sin(lng * RAD), Math.sin(lat * RAD)], i * 3);
    });
    return out;
  });
}

/**
 * The same picture as `outline`, several times faster and slightly less exact: whole points, and land that crosses the
 * edge is pressed against it instead of being cut there. Good enough while the globe is moving.
 */
export function quickOutline(rings: Float32Array[], v: View, width: number, height: number, radius: number): string {
  const size = radius * v.zoom, cx = width / 2, cy = height / 2;
  const cl = Math.cos(v.lng * RAD), sl = Math.sin(v.lng * RAD), cp = Math.cos(v.lat * RAD), sp = Math.sin(v.lat * RAD);
  let path = '';
  for (const ring of rings) {
    let part = '', facing = false, px = NaN, py = NaN, minX = Infinity, maxX = -Infinity, minY = Infinity, maxY = -Infinity;
    for (let i = 0; i < ring.length; i += 3) {
      const forward = ring[i] * cl + ring[i + 1] * sl;
      let x = ring[i + 1] * cl - ring[i] * sl;
      let y = ring[i + 2] * cp - forward * sp;
      if (forward * cp + ring[i + 2] * sp >= 0) facing = true;
      else {
        const edge = Math.hypot(x, y) || 1;
        x /= edge;
        y /= edge;
      }
      const sx = Math.round(cx + x * size), sy = Math.round(cy - y * size);
      if (sx === px && sy === py) continue;
      part += (part ? 'L' : 'M') + sx + ',' + sy;
      px = sx; py = sy;
      if (sx < minX) minX = sx;
      if (sx > maxX) maxX = sx;
      if (sy < minY) minY = sy;
      if (sy > maxY) maxY = sy;
    }
    if (facing && maxX >= 0 && minX <= width && maxY >= 0 && minY <= height) path += part + 'Z';
  }
  return path;
}
