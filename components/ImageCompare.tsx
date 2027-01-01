"use client";

import { useState } from "react";
import Picture from "@/components/Picture";

// Drag, click or use the arrow keys to compare two images of the same area.
export default function ImageCompare() {
  const [value, setValue] = useState(50);

  return (
    <div className="compare">
      <Picture name="huluElevation" alt="Elevation model of the Hulu Ganga area" />
      <Picture
        name="huluSatellite"
        alt="Satellite image of the same area"
        style={{ clipPath: `inset(0 ${100 - value}% 0 0)`, filter: "brightness(145%)" }}
      />
      <div className="handle" style={{ left: `${value}%` }} />
      <span className="tag" style={{ left: 16 }}>Sentinel-2</span>
      <span className="tag" style={{ right: 16 }}>Elevation</span>
      <input
        type="range"
        min="0"
        max="100"
        value={value}
        aria-label="Compare Sentinel-2 with elevation"
        onChange={(event) => setValue(Number(event.target.value))}
      />
    </div>
  );
}
