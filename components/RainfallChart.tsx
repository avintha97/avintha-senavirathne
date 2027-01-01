"use client";

import { useState, type KeyboardEvent, type PointerEvent } from "react";
import { useSize } from "@/components/useSize";
import { rainfall } from "@/data/rainfall";

const MONTHS = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
const rows = rainfall.values.map((value, i) => ({
  value,
  label: `${MONTHS[i % 12]} ${rainfall.startYear + Math.floor(i / 12)}`,
}));
const LAST = rows.length - 1;
const LEFT = 46, RIGHT = 14, TOP = 14, BOTTOM = 34, STEP = 200;
const MAX = Math.ceil(Math.max(...rainfall.values) / STEP) * STEP;
const TICKS = Array.from({ length: MAX / STEP + 1 }, (_, i) => i * STEP);
const limit = (i: number) => Math.max(0, Math.min(LAST, i));

// Hover, touch or use the arrow keys to read each month.
export default function RainfallChart() {
  const [ref, { width: w, height: h }] = useSize<SVGSVGElement>();
  const [active, setActive] = useState<number | null>(null);
  const current = active ?? LAST;

  const x = (i: number) => LEFT + (i * (w - LEFT - RIGHT)) / LAST;
  const y = (value: number) => TOP + (1 - value / MAX) * (h - TOP - BOTTOM);
  const line = rows.map((row, i) => `${i ? "L" : "M"}${x(i).toFixed(1)} ${y(row.value).toFixed(1)}`).join("");
  const every = Math.max(1, Math.ceil(rows.length / Math.max(2, Math.floor((w - LEFT) / 90))));

  const pick = (event: PointerEvent<SVGSVGElement>) => {
    const box = event.currentTarget.getBoundingClientRect();
    setActive(limit(Math.round(((event.clientX - box.left - LEFT) / (box.width - LEFT - RIGHT)) * LAST)));
  };
  const onKeyDown = (event: KeyboardEvent) => {
    if (event.key !== "ArrowLeft" && event.key !== "ArrowRight") return;
    event.preventDefault();
    setActive(limit(current + (event.key === "ArrowLeft" ? -1 : 1)));
  };

  return (
    <div className="chart">
      <div className="chart-head">
        <span>Rainfall</span>
        <span aria-live="polite">{rows[current].label}: {Math.round(rows[current].value)} mm</span>
      </div>
      <svg
        ref={ref}
        tabIndex={0}
        role="group"
        aria-label="Line chart of monthly rainfall. Use the left and right arrow keys to read each month."
        onPointerMove={pick}
        onPointerDown={pick}
        onPointerLeave={() => setActive(null)}
        onBlur={() => setActive(null)}
        onKeyDown={onKeyDown}
      >
        {w > 0 && (
          <>
            {TICKS.map((tick) => (
              <g key={tick}>
                <path d={`M${LEFT} ${y(tick)}H${w - RIGHT}`} stroke="#d7dfc9" />
                <text x={LEFT - 10} y={y(tick) + 4} textAnchor="end">{tick}</text>
              </g>
            ))}
            {rows.map((row, i) =>
              i % every === 0 && x(i) < w - 40 ? (
                <text key={row.label} x={x(i)} y={h - 8} textAnchor={i ? "middle" : "start"}>{row.label}</text>
              ) : null,
            )}
            <path d={`${line}L${x(LAST)} ${y(0)}L${x(0)} ${y(0)}Z`} fill="#e9eddf" />
            <path d={line} fill="none" stroke="#495a41" strokeWidth="2.25" strokeLinejoin="round" />
            {active !== null && <path d={`M${x(current)} ${TOP}V${h - BOTTOM}`} stroke="#495a41" />}
            <circle cx={x(current)} cy={y(rows[current].value)} r="5" fill="#495a41" stroke="#fefefb" strokeWidth="2" />
          </>
        )}
      </svg>
    </div>
  );
}
