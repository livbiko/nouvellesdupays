'use dom';

import type { DOMProps } from 'expo/dom';
import { useEffect, useRef, useState } from 'react';
import GlobeGL, { type GlobeMethods } from 'react-globe.gl';
import earthNight from '../lib/earthNight';
import { CLOSEST, facing, pick, type Place } from '../lib/globe';

// The website's globe (apps/web/src/components/Globe.tsx): same library, picture, colours and rotation. It runs in a web
// view. What differs is for fingers: a tap near a dot counts, and where dots crowd together the globe comes closer first.
const START = { lat: 5, lng: 10, altitude: 1.75 };

export default function Globe({ places, selected, active, onOpen, onReady }: {
  places: Place[]; selected: string; active: boolean; onOpen: (iso: string) => Promise<void>; onReady: () => Promise<void>; dom?: DOMProps;
}) {
  const ref = useRef<GlobeMethods | undefined>(undefined);
  const [size, setSize] = useState({ width: window.innerWidth, height: window.innerHeight });
  const [ready, setReady] = useState(false);

  useEffect(() => {
    document.documentElement.style.cssText = document.body.style.cssText = 'margin:0;height:100%;overflow:hidden;background:#0a0a0a;touch-action:none;-webkit-tap-highlight-color:transparent';
    const resize = () => { if (window.innerWidth && window.innerHeight) setSize({ width: window.innerWidth, height: window.innerHeight }); };
    window.addEventListener('resize', resize);
    resize();
    return () => window.removeEventListener('resize', resize);
  }, []);

  // Off screen it stops drawing, to save the battery; coming back starts from the whole globe again.
  useEffect(() => {
    const globe = ref.current;
    if (!globe || !ready) return;
    if (!active) { globe.pauseAnimation(); return; }
    globe.resumeAnimation();
    const controls = globe.controls();
    controls.autoRotate = !window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    controls.autoRotateSpeed = 0.4;
    controls.enablePan = false;
    globe.pointOfView({ ...globe.pointOfView(), altitude: START.altitude }, 600);
  }, [active, ready]);

  function onTap(event: MouseEvent) {
    const globe = ref.current;
    if (!globe) return;
    const camera = globe.pointOfView();
    const box = globe.renderer().domElement.getBoundingClientRect();
    const dots = places.filter((p) => facing(p, camera)).map((p) => ({ iso: p.iso, ...globe.getScreenCoords(p.lat, p.lng, 0.01) }));
    const x = event.clientX - box.left, y = event.clientY - box.top;
    const hit = pick(dots, x, y, camera.altitude);
    if (!hit) return;
    globe.controls().autoRotate = false;
    if (hit === 'closer') {
      const at = globe.toGlobeCoords(x, y) ?? camera;
      globe.pointOfView({ lat: at.lat, lng: at.lng, altitude: Math.max(CLOSEST, camera.altitude / 2.5) }, 600);
      return;
    }
    const place = places.find((p) => p.iso === hit.open);
    if (place) globe.pointOfView({ lat: place.lat, lng: place.lng, altitude: Math.min(camera.altitude, 1.5) }, 500);
    setTimeout(() => onOpen(hit.open), 450);
  }

  return (
    <GlobeGL
      ref={ref} width={size.width} height={size.height}
      globeImageUrl={earthNight} backgroundColor="#0a0a0a"
      onGlobeReady={() => { ref.current?.pointOfView(START, 0); setReady(true); onReady(); }}
      pointsData={places} pointLat="lat" pointLng="lng" pointAltitude={0.01} pointsMerge={false}
      pointColor={(p) => ((p as Place).iso === selected ? '#F4A825' : '#F4600A')}
      pointRadius={(p) => ((p as Place).iso === selected ? 1 : 0.65)}
      onPointClick={(_, event) => onTap(event)} onGlobeClick={(_, event) => onTap(event)}
      showPointerCursor={false}
    />
  );
}
