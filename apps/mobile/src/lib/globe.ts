export interface Place { iso: string; name: string; lat: number; lng: number }

const RAD = Math.PI / 180;
/** Half a fingertip, in points. */
const TOUCH = 22;
/** Two dots nearer to each other than this cannot be told apart by a finger. */
const APART = 8;
/** Close enough: from here the nearest dot opens, however near its neighbours are. */
export const CLOSEST = 0.35;

/** Whether a place is on the side of the globe that faces the camera (altitude in globe radii, as in globe.gl). */
export function facing(p: { lat: number; lng: number }, camera: { lat: number; lng: number; altitude: number }): boolean {
  const cos = Math.sin(p.lat * RAD) * Math.sin(camera.lat * RAD)
    + Math.cos(p.lat * RAD) * Math.cos(camera.lat * RAD) * Math.cos((p.lng - camera.lng) * RAD);
  return cos > 1 / (1 + camera.altitude);
}

/** What a tap means: the country to open, or that the globe should come closer first because several are under the finger. */
export function pick(dots: { iso: string; x: number; y: number }[], x: number, y: number, altitude: number): { open: string } | 'closer' | null {
  const near = dots.map((d) => ({ iso: d.iso, far: Math.hypot(d.x - x, d.y - y) })).filter((d) => d.far <= TOUCH).sort((a, b) => a.far - b.far);
  if (!near.length) return null;
  if (near[1] && near[1].far - near[0].far < APART && altitude > CLOSEST) return 'closer';
  return { open: near[0].iso };
}
