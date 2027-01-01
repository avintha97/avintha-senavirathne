import type { ImageName } from "./images";

export type StudyArea = { image: ImageName; caption: string; alt: string; width: number; light: number };

export type FramedMap = {
  image: ImageName;
  west: number;
  south: number;
  east: number;
  north: number;
  step: number; // degrees between grid lines
  scaleKm: number;
  light: number; // brightness in percent
  alt: string;
  caption: string;
};

// Study areas on the home page. "width" is the share of the row, "light" is the brightness in percent.
export const studyAreas: StudyArea[] = [
  { image: "sriLanka", caption: "Sri Lanka", alt: "Satellite image of Sri Lanka", width: 0.61, light: 135 },
  { image: "boengSneh", caption: "Boeng Sneh Lake, Cambodia", alt: "Satellite image of Boeng Sneh Lake", width: 1.45, light: 118 },
  { image: "huluElevation", caption: "Hulu Ganga, Sri Lanka", alt: "Elevation map of the Hulu Ganga area", width: 1.45, light: 112 },
  { image: "sriLankaElevation", caption: "Central highlands", alt: "Elevation map of Sri Lanka", width: 0.63, light: 120 }
];

// Maps with a coordinate border
export const jaffnaMap: FramedMap = { image: "jaffna", west: 79.6, south: 9.25, east: 80.7, north: 9.85, step: 0.25, scaleKm: 10, light: 120,
  alt: "Satellite map of the Jaffna peninsula and lagoon",
  caption: "Jaffna peninsula and lagoon. Sentinel-2 cloudless by EOX, Copernicus data 2016\u20132017" };

export const deltaMap: FramedMap = { image: "delta", west: 88.2, south: 21.4, east: 91.4, north: 23.6, step: 1, scaleKm: 50, light: 125,
  alt: "Satellite map of the Ganges delta",
  caption: "Ganges delta. Sentinel-2 cloudless by EOX, Copernicus data 2016\u20132017" };
