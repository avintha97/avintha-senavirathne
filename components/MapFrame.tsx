"use client";

import { useSize } from "@/components/useSize";
import { imageUrl } from "@/data/images";
import type { FramedMap } from "@/data/maps";

const INK = "#2e3b28";
const LEFT = 52, RIGHT = 8, TOP = 8, BOTTOM = 30, EDGE = 7;

// All multiples of "step" between two values.
function steps(from: number, to: number, step: number) {
  const list: number[] = [];
  for (let i = Math.ceil(from / step - 1e-6); i * step <= to + 1e-6; i++) list.push(i * step);
  return list;
}

// A map with a coordinate grid, north arrow and scale bar.
export default function MapFrame({ map }: { map: FramedMap }) {
  const [ref, size] = useSize<HTMLDivElement>();
  const total = Math.max(300, size.width || 600);
  const w = total - LEFT - RIGHT;
  const latitude = ((map.north + map.south) / 2) * (Math.PI / 180);
  const kx = w / (map.east - map.west);
  const ky = kx / Math.cos(latitude);
  const h = (map.north - map.south) * ky;
  const x = (lon: number) => LEFT + (lon - map.west) * kx;
  const y = (lat: number) => TOP + (map.north - lat) * ky;
  const digits = map.step < 1 ? 2 : 0;
  const half = map.step / 2;

  // Dark pieces of the black and white border
  const border: string[] = [];
  for (const v of steps(map.west - half, map.east, half)) {
    const a = Math.max(LEFT, x(v)), b = Math.min(LEFT + w, x(v + half));
    if (Math.round(v / half) % 2 === 0 && b > a) border.push(`M${a} ${TOP}H${b}v${EDGE}H${a}zM${a} ${TOP + h - EDGE}H${b}v${EDGE}H${a}z`);
  }
  for (const v of steps(map.south - half, map.north, half)) {
    const a = Math.max(TOP, y(v + half)), b = Math.min(TOP + h, y(v));
    if (Math.round(v / half) % 2 === 0 && b > a) border.push(`M${LEFT} ${a}h${EDGE}V${b}h${-EDGE}zM${LEFT + w - EDGE} ${a}h${EDGE}V${b}h${-EDGE}z`);
  }

  const bar = (map.scaleKm / (111.32 * Math.cos(latitude))) * kx;
  const barX = LEFT + w - 24 - bar, barY = TOP + h - 28, northX = LEFT + w - 34;
  const white = { fill: "#fff", stroke: "rgb(14 24 22 / 80%)", strokeWidth: 3, paintOrder: "stroke", fontWeight: 600 };

  return (
    <div ref={ref} className="map-frame">
      {size.width > 0 && (
        <svg viewBox={`0 0 ${total} ${TOP + h + BOTTOM}`} role="img" aria-label={map.alt} fontSize="12" fill={INK}>
          <image href={imageUrl(map.image)} x={LEFT} y={TOP} width={w} height={h} preserveAspectRatio="none" style={{ filter: `brightness(${map.light}%)` }} />
          {steps(map.west, map.east, map.step).map((v, i) => (
            <g key={v}>
              <path d={`M${x(v)} ${TOP}v${h}`} stroke="#fff" strokeOpacity="0.4" />
              {i % (w < 420 ? 2 : 1) === 0 && x(v) > LEFT + 20 && x(v) < LEFT + w - 20 && (
                <text x={x(v)} y={TOP + h + 20} textAnchor="middle">{v.toFixed(digits)}{"\u00B0E"}</text>
              )}
            </g>
          ))}
          {steps(map.south, map.north, map.step).map((v) => (
            <g key={v}>
              <path d={`M${LEFT} ${y(v)}h${w}`} stroke="#fff" strokeOpacity="0.4" />
              <text x={LEFT - 6} y={y(v) + 4} textAnchor="end">{v.toFixed(digits)}{"\u00B0N"}</text>
            </g>
          ))}
          <path
            d={`M${LEFT} ${TOP}h${w}v${h}h${-w}zM${LEFT + EDGE} ${TOP + EDGE}v${h - EDGE * 2}h${w - EDGE * 2}v${EDGE * 2 - h}z`}
            fill="#fefefb"
            fillRule="evenodd"
          />
          <path d={border.join("")} />
          <rect x={LEFT} y={TOP} width={w} height={h} fill="none" stroke={INK} />
          <path d={`M${northX} ${TOP + 22}l7 20-7-5-7 5z`} fill="#fff" stroke={INK} />
          <text x={northX} y={TOP + 57} textAnchor="middle" style={white}>N</text>
          <rect x={barX} y={barY} width={bar / 2} height="4" fill="#fff" stroke={INK} />
          <rect x={barX + bar / 2} y={barY} width={bar / 2} height="4" stroke="#fff" />
          <text x={barX + bar} y={barY - 8} textAnchor="end" style={white}>{map.scaleKm} km</text>
        </svg>
      )}
      <p className="small">{map.caption}</p>
    </div>
  );
}
