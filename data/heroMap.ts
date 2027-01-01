// Settings for the moving satellite map on the landing page.
import { imageUrl } from "./images";

export type Layer = {
  name: string;
  image: string;
  live?: string; // optional live map service, used first; "image" is the backup
  over?: "home" | "work"; // which place the satellite passes over; leave out to alternate
  opacity?: number;
  blur?: number;
  source: string;
  legend: [name: string, colour: string][];
};

// Every image covers exactly this area.
export const bounds = { west: 78.2, south: 6.656, east: 82.4, north: 8.15 };

export const baseImage = imageUrl("heroBase");
export const baseCredit = "Sentinel-2 cloudless by EOX.";

export const home = { name: "Galewela", role: "Home", lat: 7.76, lon: 80.57 };
export const work = { name: "Colombo", role: "Work", lat: 6.93, lon: 79.86 };

export const places = [
  { name: "Kurunegala", lat: 7.5, lon: 80.4 },
  { name: "Kandy", lat: 7.28, lon: 80.66 },
  { name: "Polonnaruwa", lat: 7.93, lon: 81.03 },
  { name: "Nuwara Eliya", lat: 6.95, lon: 80.8 },
  { name: "Mahiyanganaya", lat: 7.33, lon: 81.03 },
  { name: "Ampara", lat: 7.28, lon: 81.66 },
];

export const MAGNIFY = 1.4; // how much the lens enlarges the map
export const LENS_SIZE = 1; // 1 is normal, 1.3 is 30% larger
export const SECONDS_PER_PASS = 10;
export const PLAY_IN_ORDER = 3; // the first 3 layers play in this order, then the layers shuffle

export const layers: Layer[] = [
  {
    name: "Land cover 2025",
    image: imageUrl("heroLandCover"),
    live: "https://ic.imagery1.arcgis.com/arcgis/rest/services/Sentinel2_10m_LandCover/ImageServer/exportImage?bbox=78.2,6.656,82.4,8.15&bboxSR=4326&imageSR=4326&size=2400,854&format=png32&transparent=true&time=1751328000000&f=image",
    over: "home",
    opacity: 0.9,
    source: "Land cover by Impact Observatory, Microsoft, Esri.",
    legend: [["Trees", "#358221"], ["Crops", "#FFDB5C"], ["Built area", "#ED022A"], ["Water", "#1A5BAB"], ["Rangeland", "#EFCFA8"]],
  },
  {
    name: "False colour, 2000",
    image: imageUrl("heroFalseColour"),
    over: "work",
    source: "Landsat bands 7-4-3 by NASA GIBS.",
    legend: [["Vegetation", "#1FA23C"], ["Water", "#0A0A4A"], ["Bare or built", "#C9A9BD"]],
  },
  {
    name: "Night lights, 2016",
    image: imageUrl("heroNight"),
    over: "work",
    source: "VIIRS Black Marble by NASA GIBS.",
    legend: [["Bright", "#FFF6DC"], ["Lit", "#E8B468"], ["Dark", "#0B0D18"]],
  },
  {
    name: "Elevation",
    image: imageUrl("heroElevation"),
    over: "home",
    source: "ASTER GDEM by NASA GIBS.",
    legend: [["Lowland", "#47583A"], ["Hills", "#93A765"], ["Highland", "#8A6A4E"], ["Peaks", "#A79AA8"]],
  },
  {
    name: "Vegetation index, Feb 2025",
    image: imageUrl("heroVegetation"),
    source: "MODIS NDVI by NASA GIBS.",
    legend: [["Dense", "#006400"], ["Moderate", "#6E9E00"], ["Sparse", "#CBB7A2"]],
  },
  {
    name: "Rainfall, 20 Oct 2025",
    image: imageUrl("heroRainfall"),
    opacity: 0.78,
    blur: 14,
    source: "GPM IMERG by NASA GIBS.",
    legend: [["Lighter", "#2DB400"], ["Moderate", "#F0F000"], ["Heavier", "#FF6A20"]],
  },
];
