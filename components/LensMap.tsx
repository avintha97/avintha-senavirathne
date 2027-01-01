"use client";

/* eslint-disable @next/next/no-img-element -- the map images are positioned by hand, so next/image does not fit here */
import { useEffect, useRef, useState } from "react";
import * as map from "@/data/heroMap";
import styles from "./LensMap.module.css";

const { bounds, home, work, layers } = map;
const PASS = map.SECONDS_PER_PASS * 1000;
const INK = "#2e3b28";

type Point = { x: number; y: number };
type View = ReturnType<typeof getView>;

// Turns the box size into pixel positions for the map, the two markers and the lens.
function getView(w: number, h: number) {
  const small = w < 400 || h < 400;
  const workAt = small ? 0.24 : w < 700 ? 0.4 : 0.36; // share of the width where the work marker sits
  const scale = Math.max(h / (bounds.north - bounds.south), ((1 - workAt) * w) / (bounds.east - work.lon));
  const width = (bounds.east - bounds.west) * scale;
  const height = (bounds.north - bounds.south) * scale;
  const left = workAt * w - (work.lon - bounds.west) * scale;
  const top = (h - height) / 2;
  const toPoint = (p: { lat: number; lon: number }): Point => ({
    x: left + (p.lon - bounds.west) * scale,
    y: top + (bounds.north - p.lat) * scale,
  });
  const a = toPoint(work);
  const b = toPoint(home);
  const bend = { x: (a.x + b.x) / 2 + (b.y - a.y) * 0.2, y: (a.y + b.y) / 2 - (b.x - a.x) * 0.2 };
  const radius = Math.max(68, Math.min(180, w * 0.17)) * map.LENS_SIZE;
  return { w, h, small, workAt, width, height, left, top, toPoint, a, b, bend, radius };
}

// The opening layers in order, then shuffled rounds. The same layer never plays twice in a row.
function addRound(queue: number[]) {
  const all = layers.map((_, i) => i);
  if (queue.length === 0) {
    queue.push(...all.slice(0, map.PLAY_IN_ORDER));
    return;
  }
  const unseen = all.filter((i) => !queue.includes(i));
  const round = unseen.length ? unseen : all;
  for (let i = round.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [round[i], round[j]] = [round[j], round[i]];
  }
  if (round.length > 1 && round[0] === queue[queue.length - 1]) round.push(round.shift()!);
  queue.push(...round);
}

function Marker({ place, point, width }: { place: typeof home; point: Point; width: number }) {
  const flip = point.x + 20 + place.name.length * 12 > width;
  const x = point.x + (flip ? -16 : 16);
  const anchor = flip ? "end" : "start";
  return (
    <g>
      <circle data-pulse cx={point.x} cy={point.y} r="16" fill="none" stroke="#fff" strokeWidth="1.5" />
      <circle cx={point.x} cy={point.y} r="6" fill="#fff" stroke={INK} strokeWidth="2.5" />
      <text className={styles.markerName} x={x} y={point.y - 1} textAnchor={anchor}>{place.name}</text>
      <text className={styles.markerRole} x={x} y={point.y + 15} textAnchor={anchor}>{place.role}</text>
    </g>
  );
}

export default function LensMap() {
  const boxRef = useRef<HTMLDivElement>(null);
  const glassRef = useRef<HTMLDivElement>(null);
  const insideRef = useRef<HTMLDivElement>(null);
  const svgRef = useRef<SVGSVGElement>(null);
  const time = useRef(0);
  const queue = useRef<number[]>([]);

  const [view, setView] = useState<View | null>(null);
  const [playing, setPlaying] = useState(true);
  const [pair, setPair] = useState({ now: 0, next: 1 }); // the layer on show and the one loading next
  const [failed, setFailed] = useState<number[]>([]); // live services that did not answer

  // Measure the box, and again whenever its size changes.
  useEffect(() => {
    const box = boxRef.current!;
    const observer = new ResizeObserver(() => {
      if (box.clientWidth && box.clientHeight) setView(getView(box.clientWidth, box.clientHeight));
    });
    observer.observe(box);
    return () => observer.disconnect();
  }, []);

  // Move the satellite, the lens and the dot.
  useEffect(() => {
    if (!view) return;
    const { w, h, small, a, b, bend, radius: r, left, top } = view;
    const svg = svgRef.current!;
    const ring = svg.querySelector("[data-ring]")!;
    const satellite = svg.querySelector("[data-satellite]")!;
    const dot = svg.querySelector("[data-dot]")!;
    const pulses = svg.querySelectorAll("[data-pulse]");

    const draw = () => {
      const ms = time.current;
      const pass = Math.floor(ms / PASS);
      while (queue.current.length < pass + 2) addRound(queue.current);
      const now = queue.current[pass];
      const next = queue.current[pass + 1];
      setPair((old) => (old.now === now && old.next === next ? old : { now, next }));

      const over = layers[now].over ?? (pass % 2 ? "work" : "home");
      const target = over === "home" ? b : a;
      const y = -r - 20 + ((ms % PASS) / PASS) * (h + r * 2 + 40);
      const x = target.x + ((target.y - y) / h) * w * 0.1;
      const m = map.MAGNIFY;
      glassRef.current!.style.transform = `translate(${x - r}px, ${y - r}px)`;
      insideRef.current!.style.transform = `translate(${r + (left - x) * m}px, ${r + (top - y) * m}px) scale(${m})`;
      ring.setAttribute("transform", `translate(${x},${y})`);
      satellite.setAttribute("transform", `translate(${x},${y}) rotate(7) scale(${small ? 0.65 : 0.85})`);

      const u = 0.5 - 0.5 * Math.cos((ms / 9000) * Math.PI * 2); // 0 at work, 1 at home
      const v = 1 - u;
      dot.setAttribute("cx", String(v * v * a.x + 2 * v * u * bend.x + u * u * b.x));
      dot.setAttribute("cy", String(v * v * a.y + 2 * v * u * bend.y + u * u * b.y));
      pulses.forEach((pulse, i) => {
        const grow = ((ms + i * 1500) % 3200) / 3200;
        pulse.setAttribute("r", String(6 + grow * 22));
        pulse.setAttribute("opacity", String((1 - grow) * 0.85));
      });
    };

    let onScreen = true;
    let last = performance.now();
    let frame = 0;
    const tick = (now: number) => {
      const passed = Math.max(0, Math.min(60, now - last));
      last = now;
      if (onScreen) {
        time.current += passed;
        draw();
      }
      frame = requestAnimationFrame(tick);
    };
    const observer = new IntersectionObserver(([entry]) => {
      onScreen = entry.isIntersecting;
    });
    observer.observe(svg);

    // Visitors who ask for less motion get a still lens until they press play.
    const still = matchMedia("(prefers-reduced-motion: reduce)").matches && time.current === 0;
    if (still) time.current = PASS * 0.4;
    frame = requestAnimationFrame((now) => {
      last = now;
      draw();
      if (still) setPlaying(false);
      else if (playing) frame = requestAnimationFrame(tick);
    });
    return () => {
      cancelAnimationFrame(frame);
      observer.disconnect();
    };
  }, [view, playing]);

  const layer = layers[pair.now];
  const mapSize = view ? { width: view.width, height: view.height } : undefined;
  const size = view ? (view.small ? "small" : view.w < 560 ? "medium" : "large") : undefined;

  return (
    <div
      ref={boxRef}
      className={styles.box}
      data-size={size}
      role="group"
      aria-label={`Satellite scene of Sri Lanka. ${home.role}: ${home.name}. ${work.role}: ${work.name}.`}
    >
      {view && (
        <>
          <div className={styles.scene}>
            <img className={styles.base} src={map.baseImage} alt="" style={{ left: view.left, top: view.top, ...mapSize }} />
            {!view.small && (
              <div
                className={styles.sea}
                style={{ background: `linear-gradient(90deg, #1e5a60 ${view.workAt * 100 - 12}%, rgb(30 90 96 / 0%) ${view.workAt * 100 + 2}%)` }}
              />
            )}

            <div ref={glassRef} className={styles.glass} style={{ width: view.radius * 2, height: view.radius * 2 }}>
              <div ref={insideRef} className={styles.inside} style={mapSize}>
                {layers.map((item, i) => {
                  if (i !== pair.now && i !== pair.next) return null;
                  const live = item.live && !failed.includes(i);
                  return (
                    <img
                      key={item.name}
                      src={live ? item.live : item.image}
                      alt=""
                      onError={() => live && setFailed((list) => [...list, i])}
                      style={{
                        opacity: i === pair.now ? (item.opacity ?? 1) : 0,
                        filter: item.blur ? `blur(${item.blur}px)` : undefined,
                      }}
                    />
                  );
                })}
              </div>
            </div>

            <svg ref={svgRef} className={styles.drawing} viewBox={`0 0 ${view.w} ${view.h}`} aria-hidden="true">
              <g data-ring fill="none">
                <circle r={view.radius + 2} stroke="#16221a" strokeOpacity="0.45" strokeWidth="6" />
                <circle r={view.radius + 1} stroke="#fff" strokeWidth="3" />
                <path
                  d={`M0 ${-view.radius}v10M0 ${view.radius}v-10M${-view.radius} 0h10M${view.radius} 0h-10`}
                  stroke="#fff"
                  strokeWidth="2"
                />
              </g>

              {!view.small &&
                map.places.map((place) => {
                  const { x, y } = view.toPoint(place);
                  if (x < view.w * 0.3 || x > view.w - 70 || y < 24 || y > view.h - 90) return null;
                  return <text key={place.name} className={styles.place} x={x} y={y} textAnchor="middle">{place.name}</text>;
                })}

              <path
                d={`M${view.a.x} ${view.a.y}Q${view.bend.x} ${view.bend.y} ${view.b.x} ${view.b.y}`}
                fill="none"
                stroke="#fff"
                strokeWidth="1.5"
                strokeDasharray="5 6"
                strokeLinecap="round"
              />
              <Marker place={work} point={view.a} width={view.w} />
              <Marker place={home} point={view.b} width={view.w} />
              <circle data-dot cx={view.a.x} cy={view.a.y} r="4" fill="#fff" stroke={INK} strokeWidth="1.5" />

              <g data-satellite stroke="#16221a" strokeWidth="1.1">
                <rect x="-32" y="-6" width="21" height="12" fill="#dce8ee" />
                <rect x="11" y="-6" width="21" height="12" fill="#dce8ee" />
                <path d="M-25-6V6M-18-6V6M18-6V6M25-6V6M-11 0H11" fill="none" />
                <rect x="-7" y="-10" width="14" height="20" rx="2" fill="#fff" />
                <circle cy="12.5" r="3.5" fill={INK} />
              </g>
            </svg>
          </div>

          <div className={styles.panel}>
            <div className={styles.legend}>
              <strong>{layer.name}</strong>
              {layer.legend.map(([name, colour]) => (
                <span key={name}>
                  <i style={{ background: colour }} />
                  {name}
                </span>
              ))}
            </div>
            <p className={styles.credit}>{map.baseCredit} {layer.source}</p>
          </div>

          <button
            type="button"
            className={styles.play}
            aria-label={playing ? "Pause animation" : "Play animation"}
            onClick={() => setPlaying(!playing)}
          >
            <svg aria-hidden="true" width="12" height="12" viewBox="0 0 14 14" fill="currentColor">
              <path d={playing ? "M2 1h3.5v12H2zM8.5 1H12v12H8.5z" : "M3 1l9 6-9 6z"} />
            </svg>
          </button>
        </>
      )}
    </div>
  );
}
