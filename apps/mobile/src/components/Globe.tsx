import { useEffect, useMemo, useRef, useState } from 'react';
import { PanResponder, StyleSheet, useWindowDimensions, View } from 'react-native';
import Svg, { Circle, Path } from 'react-native-svg';
import { drag, outline, prepare, quickOutline, tap, visible, zoomTo, type Place, type Shape, type View as Camera } from '../lib/globe';
import { useStore } from '../lib/store';
import { c } from '../lib/theme';
import type { Country } from '../lib/types';
import world from '../lib/world.json';
import coarseWorld from '../lib/worldCoarse.json';
import { IconButton } from './ui';

const shapes = world as Shape[];
/** A fifth of the points, drawn while the globe turns so that it keeps up with the finger on slower phones. */
const coarse = prepare(coarseWorld as Shape[]);
const HEIGHT = 320;
const RADIUS = 148;

/** Drawn on the phone from outlines in the app: no texture to download, and nothing moves unless the reader turns it. */
export function Globe({ countries, onOpen }: { countries: Country[]; onOpen: (iso: string) => void }) {
  const { t, country } = useStore();
  const { width } = useWindowDimensions();
  const places = useMemo<Place[]>(() => countries.map((x) => ({ iso: x.iso_code, lng: x.lng, lat: x.lat })), [countries]);
  const [camera, setCamera] = useState<Camera>({ lng: 10, lat: 5, zoom: 1 });

  // Starts on the reader's country, and goes back to it when they choose another one.
  const home = places.find((p) => p.iso === country);
  useEffect(() => {
    if (home) setCamera({ lng: home.lng, lat: home.lat, zoom: 1 });
  }, [home?.iso]); // eslint-disable-line react-hooks/exhaustive-deps

  // Fingers report faster than the screen draws: keep the newest position and draw it once per frame.
  const latest = useRef({ camera, places, width, onOpen });
  latest.current = { ...latest.current, places, width, onOpen };
  useEffect(() => { latest.current.camera = camera; }, [camera]);
  const [moving, setMoving] = useState(false);
  const settle = useRef<ReturnType<typeof setTimeout> | null>(null);
  const frame = useRef<number | null>(null);
  useEffect(() => () => {
    if (frame.current !== null) cancelAnimationFrame(frame.current);
    if (settle.current) clearTimeout(settle.current);
  }, []);

  const [pan] = useState(() => {
    let last = { x: 0, y: 0, spread: 0 };
    let moved = false;
    const move = (next: Camera) => {
      latest.current.camera = next;
      setMoving(true);
      if (settle.current) clearTimeout(settle.current);
      settle.current = setTimeout(() => setMoving(false), 160);
      frame.current ??= requestAnimationFrame(() => { frame.current = null; setCamera(latest.current.camera); });
    };
    return PanResponder.create({
      // Outside the disc, a finger scrolls the list as usual.
      onStartShouldSetPanResponder: ({ nativeEvent: e }) =>
        Math.hypot(e.locationX - latest.current.width / 2, e.locationY - HEIGHT / 2) <= RADIUS * latest.current.camera.zoom,
      onPanResponderTerminationRequest: () => false,
      onPanResponderGrant: () => { last = { x: 0, y: 0, spread: 0 }; moved = false; },
      onPanResponderMove: ({ nativeEvent: e }, g) => {
        const { camera: now } = latest.current;
        const [a, b] = e.touches;
        const spread = a && b ? Math.hypot(a.pageX - b.pageX, a.pageY - b.pageY) : 0;
        if (spread) {
          moved = true;
          if (last.spread) move(zoomTo(now, now.zoom * (spread / last.spread)));
        } else if (moved || Math.hypot(g.dx, g.dy) > 6) {
          // After a pinch, the finger that stays starts from where it is, without a jump.
          if (!last.spread) move(drag(now, g.dx - last.x, g.dy - last.y, RADIUS));
          moved = true;
        }
        last = { x: g.dx, y: g.dy, spread };
      },
      onPanResponderRelease: ({ nativeEvent: e }) => {
        if (moved) return;
        const now = latest.current;
        const hit = tap(e.locationX, e.locationY, shapes, now.places, now.camera, now.width, HEIGHT, RADIUS);
        if (hit && 'open' in hit) now.onOpen(hit.open);
        else if (hit) move(hit.zoom);
      },
    });
  });

  const land = useMemo(() => (moving ? quickOutline(coarse, camera, width, HEIGHT, RADIUS) : outline(shapes, camera, width, HEIGHT, RADIUS)), [camera, width, moving]);
  const own = useMemo(() => {
    const exact = shapes.filter((x) => x.iso === country);
    return { exact, quick: prepare(exact) };
  }, [country]);
  const mine = useMemo(() => (moving ? quickOutline(own.quick, camera, width, HEIGHT, RADIUS) : outline(own.exact, camera, width, HEIGHT, RADIUS)), [camera, width, moving, own]);
  const dots = useMemo(() => {
    const r = Math.min(4, 1.6 + camera.zoom * 0.4);
    return visible(places, camera, width, HEIGHT, RADIUS)
      .map(({ x, y }) => `M${(x - r).toFixed(1)},${y.toFixed(1)}a${r},${r} 0 1,0 ${2 * r},0a${r},${r} 0 1,0 ${-2 * r},0`).join('');
  }, [places, camera, width]);

  return (
    <View style={{ height: HEIGHT }}>
      <View {...pan.panHandlers} style={StyleSheet.absoluteFill} accessible accessibilityRole="image" accessibilityLabel={t('globe')}>
        <Svg width={width} height={HEIGHT} pointerEvents="none">
          <Circle cx={width / 2} cy={HEIGHT / 2} r={RADIUS * camera.zoom} fill={c.card} stroke={c.line} />
          <Path d={land} fill="#404040" stroke={c.bg} strokeWidth={0.7} />
          <Path d={mine} fill={c.accent} fillOpacity={0.45} />
          <Path d={dots} fill={c.accent} />
        </Svg>
      </View>
      <View style={s.zoom}>
        <IconButton icon="add" label={t('zoomIn')} onPress={() => setCamera((v) => zoomTo(v, v.zoom * 1.6))} />
        <IconButton icon="remove" label={t('zoomOut')} onPress={() => setCamera((v) => zoomTo(v, v.zoom / 1.6))} />
      </View>
    </View>
  );
}

const s = StyleSheet.create({
  zoom: { position: 'absolute', right: 8, bottom: 0, borderRadius: 8, backgroundColor: c.card },
});
