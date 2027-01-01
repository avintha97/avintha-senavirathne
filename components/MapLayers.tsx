"use client";

import { useState } from "react";
import Picture from "@/components/Picture";

const LAYERS = [
  { label: "Elevation", image: "southElevation" },
  { label: "Vegetation index", image: "southVegetation" },
] as const;

// Buttons that switch map layers on and off.
export default function MapLayers() {
  const [on, setOn] = useState<string[]>(["Elevation"]);
  const toggle = (label: string) =>
    setOn((list) => (list.includes(label) ? list.filter((item) => item !== label) : [...list, label]));

  return (
    <div>
      <div className="layer-buttons" role="group" aria-label="Map layers">
        {LAYERS.map(({ label }) => (
          <button key={label} type="button" className="chip" aria-pressed={on.includes(label)} onClick={() => toggle(label)}>
            {label}
          </button>
        ))}
      </div>
      <div className="layer-map">
        <Picture name="southSatellite" alt="Satellite image of southern Sri Lanka" />
        {LAYERS.map(({ label, image }) => (
          <Picture key={label} name={image} alt="" style={{ opacity: on.includes(label) ? 1 : 0 }} />
        ))}
      </div>
    </div>
  );
}
