# Writes every file of the Next.js portfolio. Change $root if your project is in another folder.
$root = 'D:\Data\My_Documents\portfolio'
$files = @(
  'data\site.ts',
  'data\images.ts',
  'data\heroMap.ts',
  'data\projects.ts',
  'data\publications.ts',
  'data\about.ts',
  'data\services.ts',
  'data\maps.ts',
  'data\rainfall.ts',
  'components\Header.tsx',
  'components\Header.module.css',
  'components\Footer.tsx',
  'components\ArrowIcon.tsx',
  'components\Picture.tsx',
  'components\LensMap.tsx',
  'components\LensMap.module.css',
  'components\ProjectCard.tsx',
  'components\ProjectBrowser.tsx',
  'components\EntryRows.tsx',
  'components\PublicationRows.tsx',
  'components\CallToAction.tsx',
  'components\useSize.ts',
  'components\MapFrame.tsx',
  'components\ImageCompare.tsx',
  'components\RainfallChart.tsx',
  'components\MapLayers.tsx',
  'components\ContactForm.tsx',
  'app\layout.tsx',
  'app\globals.css',
  'app\page.tsx',
  'app\page.module.css',
  'app\not-found.tsx',
  'app\about\page.tsx',
  'app\projects\page.tsx',
  'app\projects\[slug]\page.tsx',
  'app\research\page.tsx',
  'app\lab\page.tsx',
  'app\services\page.tsx',
  'app\contact\page.tsx',
  'public\contours.svg'
)

if (-not (Test-Path -LiteralPath (Join-Path $root 'package.json'))) {
  Write-Host "No Next.js project found in $root. Nothing was changed."
  exit 1
}

# Keep a copy of the files that will be replaced, next to the project folder
$backup = $root + '-backup-' + (Get-Date -Format 'yyyyMMdd-HHmmss')
foreach ($name in $files) {
  $old = Join-Path $root $name
  if (Test-Path -LiteralPath $old) {
    $copy = Join-Path $backup $name
    [System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($copy)) | Out-Null
    Copy-Item -LiteralPath $old -Destination $copy -ErrorAction Stop
  }
}

# Your email goes only into data/site.ts on this computer
$email = (Read-Host "Email address to show on the site (press Enter to skip)").Trim()
if ($email -and $email -notmatch '^[\w.+-]+@[\w-]+(\.[\w-]+)+$') {
  Write-Host "That does not look like an email address, so it was skipped. You can add it in data/site.ts."
  $email = ''
}

$code = @'
// Name, contact details, menu and landing page text. Edit this file to change the wording.

// CHANGE THIS LINE: type your own email address between the quotes.
export const email = "your-email@example.com";
export const linkedin = "https://www.linkedin.com/in/avintha-senavirathne-96780b194/";

export const site = {
  name: "Avintha Senavirathne",
  role: "Remote sensing specialist",
  tagline: "Remote sensing for water, agriculture and climate",
  copyright: "\u00A9 2026 Avintha Senavirathne",
  title: "Avintha Senavirathne | Remote Sensing for Water, Agriculture and Climate",
  description:
    "Remote sensing specialist in Sri Lanka using satellite data for water resources, agriculture and climate.",
};

export const menu = [
  { label: "Projects", href: "/projects" },
  { label: "Research", href: "/research" },
  { label: "Lab", href: "/lab" },
  { label: "Services", href: "/services" },
  { label: "About", href: "/about" },
  { label: "Contact", href: "/contact" },
];

export const hero = {
  label: "Earth observation, GIS and GeoAI",
  title: "Geospatial science for water, agriculture and climate",
  text: "I\u2019m Avintha Senavirathne, a remote sensing specialist. I integrate Earth observation, GIS and machine learning to analyse water resources, agricultural systems and climate impacts.",
};

export const specialties = [
  { title: "Water resources", text: "Hydrological modelling, water yield" },
  { title: "Agriculture", text: "Crop season and irrigation mapping" },
  { title: "Climate", text: "Flood forecasting, river discharge" },
  { title: "Geospatial science", text: "Remote sensing, GIS, GeoAI" },
];

// Shown in the footer. The image licences ask for this credit, so please keep it.
export const imageCredit =
  "Imagery: Sentinel-2 cloudless, https://s2maps.eu, by EOX IT Services GmbH (contains modified Copernicus Sentinel data 2016 & 2017), CC BY 4.0. Elevation, vegetation, rainfall, night lights and Landsat: NASA GIBS. Land cover 2025: Impact Observatory, Microsoft and Esri, CC BY 4.0.";
'@
if ($email) { $code = $code.Replace('your-email@example.com', $email) }
$file = Join-Path $root 'data\site.ts'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
// Every picture on the site. The names on the left are used in the other data files.

const FOLDER = "https://framerusercontent.com/images/";

export const images = {
  portrait: "ma4XBUuzoUL66QiiH4RzxJ39U.webp", // your photo
  kalu: "P15pPr6vOntCTaNSr2c65ZjuBY.jpg",
  rice: "ymn5epsspSS9jXc5cHA0Vo7XArM.jpg",
  boengSneh: "dR00JPt2wWPK5XK8yttVCvpZc0g.jpg",
  delta: "F06R66wV8JgmljZx05xoPXxzxis.jpg",
  colombo: "AL1eDSdlxORhBhF7gjVV9ciAw.jpg",
  huluElevation: "TVTYgmmFLnd0n88KdoHkiOY0Dqs.jpg",
  huluSatellite: "1v9m3cXppIBeoRyQqx2Ma5hlbw8.jpg",
  sriLanka: "V4qq5YCHmvYBPfa7f9c74z52qk.jpg",
  sriLankaElevation: "lvV7BHfcR58MbNKXlfOTStaVnA.jpg",
  jaffna: "vKoGltJI5fTeSkoN3CU5z67r3Y.jpg",
  southSatellite: "uqzL49okDHOIlT44EatseKJshwM.jpg",
  southElevation: "Jzcc5ZJfYaIkHXzCRH3duk8U0.jpg",
  southVegetation: "PH6NlrEdvltoqS6gd38qyTbQNg.png",
  heroBase: "AppIuiDZ94SE6RcJrTsx1bSObtI.jpg",
  heroLandCover: "cCYU2abgwF6sShqNPeaweP50LdQ.png",
  heroFalseColour: "r7qADT0JozeszyntYBS6aBXcRBs.jpg",
  heroNight: "KuCZNYjuEBfQYMkErJaEMQS5VSI.png",
  heroElevation: "ZUBSd5TiC7CFkgWVlBK5zo0Jpw.jpg",
  heroVegetation: "zIlTGAkvArDSsAztRMs3Zm4xmY.png",
  heroRainfall: "oBaEepeLAE4GLvDZTy9edmMfSw.png"
} as const;

export type ImageName = keyof typeof images;

export const imageUrl = (name: ImageName) => FOLDER + images[name];
'@
$file = Join-Path $root 'data\images.ts'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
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
'@
$file = Join-Path $root 'data\heroMap.ts'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
import type { ImageName } from "./images";

export type Project = {
  slug: string; // the page address: /projects/slug
  title: string;
  summary: string;
  image: ImageName;
  alt: string;
  areas: string[]; // the first one is shown on the card
  tools: string;
  place: string;
  period: string;
  extent: string;
  overview: string;
  method: string;
  data?: string; // leave out to hide this part
  paper?: string;
};

export const specializations = [
  "Geospatial Data Engineering", "Earth Observation", "GeoAI", "Machine Learning",
  "WebGIS Development", "Environmental Data Analytics", "Hydrological Modelling"
];

// The first four projects appear on the home page.
export const projects: Project[] = [
  {
    slug: "flood-forecasting-kalu-ganga",
    title: "Flood forecasting, Kalu Ganga Basin",
    summary: "A deep learning framework that forecasts downstream water levels 10 hours ahead.",
    image: "kalu", alt: "Elevation map of the Kalu Ganga region in southwest Sri Lanka",
    areas: ["Hydrological Modelling", "Machine Learning", "GeoAI"],
    tools: "Python, deep learning", place: "Kalu Ganga Basin, Sri Lanka", period: "2026",
    overview: "Real-time water-level forecasts and flood decision support for the Kalu Ganga Basin.",
    method: "A lag-informed deep learning framework for real-time downstream water-level forecasting.",
    paper: "https://doi.org/10.3389/frwa.2026.1968925",
    extent: "6.38\u20136.93\u00B0N, 79.92\u201380.72\u00B0E"
  },
  {
    slug: "rice-growing-season-mapping",
    title: "Rice-growing season mapping",
    summary: "Season start dates for rice, detected from radar time series.",
    image: "rice", alt: "Sentinel-2 image of paddy land around Polonnaruwa and the Mahaweli river, Sri Lanka",
    areas: ["Earth Observation", "Environmental Data Analytics"],
    tools: "Sentinel-1 SAR, Google Earth Engine, Python", place: "Sri Lanka", period: "May to Aug 2025",
    overview: "Rice cultivation patterns across Sri Lanka, mapped from space.",
    data: "Sentinel-1 SAR time series and field observations.",
    method: "Time-series analysis identifies season start dates, checked against field observations.",
    extent: "7.83\u20138.05\u00B0N, 80.95\u201381.27\u00B0E"
  },
  {
    slug: "boeng-sneh-lake-monitoring",
    title: "Boeng Sneh Lake monitoring tool",
    summary: "A Google Earth Engine tool that tracks surface water to support lake management.",
    image: "boengSneh", alt: "Sentinel-2 image of Boeng Sneh Lake and the Prey Veng plain, Cambodia",
    areas: ["Earth Observation", "Hydrological Modelling", "WebGIS Development"],
    tools: "Google Earth Engine, satellite imagery", place: "Prey Veng, Cambodia", period: "Aug to Dec 2026",
    overview: "A decision-support tool for integrated water resources management of the lake.",
    data: "Satellite observations and hydrological data.",
    method: "Surface water dynamics are monitored in Google Earth Engine and combined with hydrological records.",
    paper: "https://doi.org/10.64202/wp.159.202608",
    extent: "11.32\u201311.57\u00B0N, 105.24\u2013105.60\u00B0E"
  },
  {
    slug: "hydrological-data-scarcity-index",
    title: "Global Hydrological Data Scarcity Index",
    summary: "A harmonised global river discharge database that shows where observations are missing.",
    image: "delta", alt: "Sentinel-2 image of the Ganges delta and its river channels",
    areas: ["Geospatial Data Engineering", "Hydrological Modelling", "Environmental Data Analytics"],
    tools: "Python, GIS, spatial databases", place: "Global", period: "Jan 2026 to present",
    overview: "The index measures spatial and temporal gaps in hydrological observations worldwide.",
    data: "River discharge records from multiple sources.",
    method: "Data integration, quality control and reproducible analysis in Python and spatial databases.",
    paper: "https://doi.org/10.31705/ICEWSE.2026.65",
    extent: "21.4\u201323.6\u00B0N, 88.2\u201391.4\u00B0E"
  },
  {
    slug: "geoai-wastewater-plant-mapping",
    title: "GeoAI wastewater plant mapping",
    summary: "A WebGIS platform that finds and validates wastewater treatment plants from imagery.",
    image: "colombo", alt: "Sentinel-2 image of Colombo, Sri Lanka",
    areas: ["GeoAI", "WebGIS Development", "Earth Observation"],
    tools: "GeoAI, AI APIs, WebGIS", place: "Map shows Colombo", period: "Sep 2026 to present",
    overview: "Interactive maps and satellite observations support evidence-based monitoring.",
    data: "Satellite imagery and geospatial data.",
    method: "AI APIs help identify candidate plants, which are then validated on the map.",
    extent: "6.85\u20136.99\u00B0N, 79.82\u201380.02\u00B0E"
  },
  {
    slug: "hulu-ganga-watershed-assessment",
    title: "Hulu Ganga watershed assessment",
    summary: "Soil erosion and water yield modelling for sustainable hydropower.",
    image: "huluElevation", alt: "Elevation map of the Hulu Ganga area and Knuckles range, Sri Lanka",
    areas: ["Hydrological Modelling", "Environmental Data Analytics", "Earth Observation"],
    tools: "GIS, InVEST", place: "Hulu Ganga, Sri Lanka", period: "Mar to Nov 2026",
    overview: "A watershed framework that compares alternative land-use scenarios for hydropower management.",
    method: "InVEST Sediment Delivery Ratio and Seasonal Water Yield models.",
    extent: "7.18\u20137.48\u00B0N, 80.55\u201380.99\u00B0E"
  }
];
'@
$file = Join-Path $root 'data\projects.ts'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
export type Publication = {
  type: "Journal article" | "Conference paper" | "Working paper";
  year: string;
  link: string; // leave empty if there is no link
  title: string;
  authors: string;
  venue: string;
};

// The first three papers appear on the home page.
export const publications: Publication[] = [
  { type: "Journal article", year: "2026", link: "https://doi.org/10.3389/frwa.2026.1968925",
    title: "A Lag-Informed Deep Learning Framework for Real-Time Downstream Water-Level Forecasting and Flood Decision Support in the Kalu Ganga Basin, Sri Lanka",
    authors: "Senavirathne, Fonseka, Attidiyage Don, Sajindra, Makumbura, Rathnayake", venue: "Frontiers in Water, 8" },
  { type: "Working paper", year: "2026", link: "https://doi.org/10.64202/wp.159.202608",
    title: "Hydrological Dynamics and Implications for Integrated Water Resources Management of Boeng Sneh Lake, Cambodia",
    authors: "Sao, Ang, Matheswaran, Senavirathne, Sean, Sok, Mak, De Silva", venue: "CDRI Working Paper 159" },
  { type: "Conference paper", year: "2026", link: "https://doi.org/10.31705/ICEWSE.2026.65",
    title: "Development of a Harmonized Long-Term Global River Discharge Database for Basin Water Resources Management",
    authors: "Senavirathne, Leh, Matheswaran, Prabhath, Velpuri, Seid", venue: "ICEWSE 2026" },
  { type: "Conference paper", year: "2026", link: "https://doi.org/10.31705/CERS.2026.38",
    title: "Optimising Sentinel-1 Backscatter Thresholds for Surface Water Mapping in Small Irrigation Tanks: A Google Earth Engine Web Application for Tank Water Management",
    authors: "Senavirathne, Dissanayake, Gunawardhana, Rajapakse", venue: "CERS 2026, pp. 149\u2013152" },
  { type: "Conference paper", year: "2026", link: "",
    title: "Enhancing Vertical Accuracy of SRTM DEMs in Undulated Terrain Using LiDAR-Derived GCPs and Multiple Linear Regression",
    authors: "Perera, Nalani, Senavirathna", venue: "AGSE 2025 Proceedings" }
];
'@
$file = Join-Path $root 'data\publications.ts'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
export type Entry = { period: string; title: string; place: string; text: string };

// Short list on the home page
export const homeExperience: Entry[] = [
  { period: "2025 to present", title: "Research Consultant", place: "IWMI, Colombo", text: "River discharge data, flood forecasting and decision-support tools." },
  { period: "2025", title: "Research Intern", place: "IWMI, Colombo", text: "Rice-season mapping with Sentinel-1 radar." },
  { period: "2026 to present", title: "MSc, Water Resources Management", place: "University of Moratuwa", text: "In progress." },
];

// Lists on the About page
export const experience: Entry[] = [
  { period: "Aug 2025 to present", title: "Research Consultant", place: "IWMI, Colombo", text: "River discharge data, watershed modelling, flood forecasting and decision-support tools." },
  { period: "May to Aug 2025", title: "Research Intern", place: "IWMI, Colombo", text: "Rice-season mapping with Sentinel-1 radar." },
];

export const education: Entry[] = [
  { period: "May 2026 to present", title: "MSc, Water Resources Management", place: "University of Moratuwa", text: "In progress." },
  { period: "2020 to 2025", title: "BSc (Honours), Surveying Sciences", place: "Sabaragamuwa University of Sri Lanka", text: "Specialised in remote sensing." },
];

export const awards: Entry[] = [
  { period: "2026", title: "Best Research Presentation Award", place: "CERS 2026, University of Moratuwa", text: "For Sentinel-1 surface water mapping." },
  { period: "2021", title: "Global Second Place", place: "SuperMap Global GIS Contest", text: "Development category, for a WebGIS dashboard." },
  { period: "2026", title: "Data-Driven Approaches to Hydrological Science", place: "UKCEH-led summer school, online", text: "Hydrological data, modelling and machine learning." },
];

export const skills = [
  { title: "Programming", text: "Python, SQL" },
  { title: "GIS", text: "QGIS, ArcGIS Pro, PostGIS, WebGIS" },
  { title: "Earth observation", text: "Google Earth Engine, Sentinel-1 radar" },
  { title: "Machine learning", text: "Deep learning, forecasting" },
  { title: "Hydrology", text: "InVEST, watershed modelling" },
  { title: "Languages", text: "Sinhala (native), English (C1)" },
];
'@
$file = Join-Path $root 'data\about.ts'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
export const services = [
  { title: "Water resources and hydrology", text: "Watershed, sediment and water yield models." },
  { title: "Agricultural monitoring", text: "Rice seasons and irrigation tanks mapped from satellite data." },
  { title: "Flood and climate analysis", text: "Water levels, rainfall and river flow over time." },
  { title: "Remote sensing and Earth observation", text: "Satellite imagery turned into clear map products." },
  { title: "GeoAI and machine learning", text: "Detection and prediction from imagery and location data." },
  { title: "WebGIS development", text: "Interactive maps and Google Earth Engine apps." },
  { title: "Geospatial data engineering", text: "Databases, pipelines and Python automation." }
];

// Short list on the home page
export const homeServices = [
  "Water resources and hydrology",
  "Agricultural monitoring",
  "Flood and climate analysis",
  "Remote sensing and Earth observation",
  "GeoAI, WebGIS and data engineering",
];
'@
$file = Join-Path $root 'data\services.ts'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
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
'@
$file = Join-Path $root 'data\maps.ts'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
// Monthly rainfall near Ratnapura in mm, January 2021 to December 2023. Source: NASA POWER.
export const rainfall = {
  startYear: 2021,
  values: [191.74, 48.8, 189.67, 154.65, 293.21, 161.48, 174.44, 174.19, 184.62, 327.99, 382.03, 164.12,
    129.09, 125.25, 107.31, 351.67, 243.73, 108.13, 134.88, 186.13, 68.2, 282.86, 264.53, 198.32,
    98.28, 157.13, 144.88, 172.61, 204.85, 135.97, 88.46, 96.68, 454.49, 678.06, 427.21, 430.98]
};
'@
$file = Join-Path $root 'data\rainfall.ts'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { useState } from "react";
import { menu, site } from "@/data/site";
import styles from "./Header.module.css";

export default function Header() {
  const [open, setOpen] = useState(false);
  const pathname = usePathname();

  return (
    <header className={styles.header}>
      <nav className={styles.nav} aria-label="Main">
        <Link href="/" className={styles.brand} onClick={() => setOpen(false)}>
          <span className={styles.name}>{site.name}</span>
          <span className={styles.role}>{site.role}</span>
        </Link>

        <button
          type="button"
          className={styles.menuButton}
          aria-label="Menu"
          aria-expanded={open}
          aria-controls="main-menu"
          onClick={() => setOpen(!open)}
        >
          <span />
          <span />
        </button>

        <ul id="main-menu" className={open ? `${styles.links} ${styles.open}` : styles.links}>
          {menu.map((item) => (
            <li key={item.href}>
              <Link
                href={item.href}
                aria-current={pathname.startsWith(item.href) ? "page" : undefined}
                onClick={() => setOpen(false)}
              >
                {item.label}
              </Link>
            </li>
          ))}
        </ul>
      </nav>
    </header>
  );
}
'@
$file = Join-Path $root 'components\Header.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
.header {
  position: sticky;
  top: 0;
  z-index: 10;
  background: var(--bg);
  border-bottom: 1px solid var(--line);
}

.nav {
  display: flex;
  align-items: center;
  justify-content: space-between;
  min-height: 76px;
  padding: 0 48px;
}

.brand {
  text-decoration: none;
}

.name {
  display: block;
  color: var(--deep);
  font: 600 23px/1.2 var(--serif);
}

.role {
  display: block;
  font: 500 11px/1.4 var(--mono);
  letter-spacing: 0.05em;
  text-transform: uppercase;
}

.links {
  display: flex;
  gap: 28px;
  padding: 0;
  list-style: none;
}

.links a {
  color: var(--deep);
  font-size: 15px;
  font-weight: 500;
  text-decoration: none;
  text-underline-offset: 7px;
}

.links a:hover,
.links a[aria-current] {
  text-decoration: underline;
}

.links a[aria-current] {
  text-decoration-thickness: 2px;
}

.menuButton {
  display: none;
  width: 44px;
  height: 44px;
  padding: 0;
  border: 0;
  background: none;
  cursor: pointer;
}

.menuButton span {
  display: block;
  width: 22px;
  height: 2px;
  margin: 6px auto;
  background: var(--deep);
  transition: transform 0.25s;
}

.menuButton[aria-expanded="true"] span:first-child {
  transform: translateY(4px) rotate(45deg);
}

.menuButton[aria-expanded="true"] span:last-child {
  transform: translateY(-4px) rotate(-45deg);
}

@media (max-width: 1100px) {
  .nav {
    padding: 0 32px;
  }

  .links {
    gap: 20px;
  }
}

@media (max-width: 760px) {
  .nav {
    flex-wrap: wrap;
    min-height: 68px;
    padding: 0 24px;
  }

  .menuButton {
    display: block;
  }

  .links {
    display: none;
    flex-direction: column;
    width: 100%;
    padding: 12px 0 28px;
  }

  .links.open {
    display: flex;
  }

  .links a {
    font: 500 25px/1.2 var(--serif);
  }
}
'@
$file = Join-Path $root 'components\Header.module.css'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
import { email, imageCredit, linkedin, site } from "@/data/site";

export default function Footer() {
  return (
    <footer className="footer">
      <div className="wrap">
        <div className="top">
          <div>
            <b>{site.name}</b>
            {site.tagline}
          </div>
          <div className="links">
            <a href={linkedin} target="_blank" rel="noopener">LinkedIn</a>
            <a href={`mailto:${email}`}>Email</a>
          </div>
        </div>
        <p className="credit">{imageCredit}</p>
        <p>{site.copyright}</p>
      </div>
    </footer>
  );
}
'@
$file = Join-Path $root 'components\Footer.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
export default function ArrowIcon() {
  return (
    <svg aria-hidden="true" width="20" height="12" viewBox="0 0 20 12" fill="none" stroke="currentColor" strokeWidth="1.6">
      <path d="M0 6h18M13 1l5 5-5 5" />
    </svg>
  );
}
'@
$file = Join-Path $root 'components\ArrowIcon.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
/* eslint-disable @next/next/no-img-element -- pictures load straight from the image folder set in data/images.ts */
import type { ComponentProps } from "react";
import { imageUrl, type ImageName } from "@/data/images";

type Props = Omit<ComponentProps<"img">, "src"> & { name: ImageName; alt: string };

// Shows a picture by its name in data/images.ts.
export default function Picture({ name, alt, ...rest }: Props) {
  return <img src={imageUrl(name)} alt={alt} loading="lazy" {...rest} />;
}
'@
$file = Join-Path $root 'components\Picture.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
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
'@
$file = Join-Path $root 'components\LensMap.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
.box {
  position: absolute;
  inset: 0;
  overflow: hidden;
}

/* The picture fades into the page: from the left on wide screens, at the bottom on phones. */
.scene {
  position: absolute;
  inset: 0;
  mask-image: linear-gradient(90deg, transparent 5%, rgb(0 0 0 / 40%) 16%, #000 32%);
}

.box[data-size="small"] .scene {
  mask-image: linear-gradient(180deg, #000 72%, transparent 100%);
}

.base {
  position: absolute;
  max-width: none;
  filter: brightness(165%) contrast(112%) saturate(125%);
}

.sea {
  position: absolute;
  inset: 0;
  mix-blend-mode: color;
}

.glass {
  position: absolute;
  top: 0;
  left: 0;
  overflow: hidden;
  border-radius: 50%;
  transform: translate(-999px, 0);
  will-change: transform;
}

.inside {
  position: absolute;
  top: 0;
  left: 0;
  transform-origin: 0 0;
}

.inside img {
  position: absolute;
  inset: 0;
  width: 100%;
  height: 100%;
  max-width: none;
}

.drawing {
  position: absolute;
  inset: 0;
  width: 100%;
  height: 100%;
}

.place,
.markerName,
.markerRole {
  fill: #fff;
  stroke: rgb(10 22 18 / 60%);
  stroke-width: 3;
  stroke-linejoin: round;
  paint-order: stroke;
  font-family: var(--sans);
}

.place {
  font-size: 11.5px;
  font-weight: 600;
  letter-spacing: 1.6px;
  text-transform: uppercase;
}

.markerName {
  font-size: 15px;
  font-weight: 600;
  letter-spacing: 1.8px;
  text-transform: uppercase;
}

.markerRole {
  font-size: 13px;
  font-weight: 500;
}

.panel {
  position: absolute;
  right: 54px;
  bottom: 16px;
  left: 12%;
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  gap: 6px;
}

.legend,
.credit,
.play {
  border-radius: 2px;
  background: var(--bg);
  color: var(--deep);
}

.legend {
  display: flex;
  flex-wrap: wrap;
  gap: 4px 12px;
  padding: 8px 11px;
  font: 500 12px/1.3 var(--sans);
}

.legend strong {
  font-weight: 600;
}

.legend span {
  display: inline-flex;
  align-items: center;
  gap: 5px;
  white-space: nowrap;
}

.legend i {
  width: 10px;
  height: 10px;
}

.credit {
  padding: 8px 11px;
  font: 400 11px/1.4 var(--mono);
}

.play {
  position: absolute;
  right: 16px;
  bottom: 16px;
  display: grid;
  place-items: center;
  width: 32px;
  height: 32px;
  padding: 0;
  border: 0;
  cursor: pointer;
}

/* Tablet: no room for the credit line here, so it is only under the page. */
.box[data-size="medium"] .credit,
.box[data-size="small"] .credit {
  display: none;
}

/* Phone: layer name at the top left, colours at the bottom. */
.box[data-size="small"] .panel {
  inset: 10px 12px 8px;
  align-items: flex-start;
  justify-content: flex-end;
}

.box[data-size="small"] .legend {
  gap: 4px 9px;
  padding: 6px 8px;
}

.box[data-size="small"] .legend strong {
  position: absolute;
  top: 0;
  left: 0;
  padding: 8px 10px;
  border-radius: 2px;
  background: var(--bg);
}

.box[data-size="small"] .play {
  top: 10px;
  right: 10px;
  bottom: auto;
}
'@
$file = Join-Path $root 'components\LensMap.module.css'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
import Link from "next/link";
import Picture from "@/components/Picture";
import type { Project } from "@/data/projects";

export default function ProjectCard({ project }: { project: Project }) {
  return (
    <Link className="card" href={`/projects/${project.slug}`}>
      <div className="pic">
        <Picture name={project.image} alt={project.alt} />
      </div>
      <p className="label">{project.areas[0]}</p>
      <h3>{project.title}</h3>
      <p>{project.summary}</p>
      <p className="small">{project.tools}</p>
    </Link>
  );
}
'@
$file = Join-Path $root 'components\ProjectCard.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
"use client";

import { useState } from "react";
import ProjectCard from "@/components/ProjectCard";
import { projects, specializations } from "@/data/projects";

// Filter buttons and the project cards on the Projects page.
export default function ProjectBrowser() {
  const [area, setArea] = useState("All");
  const shown = projects.filter((project) => area === "All" || project.areas.includes(area));

  return (
    <>
      <div className="filters" role="group" aria-label="Filter projects">
        {["All", ...specializations].map((name) => (
          <button key={name} type="button" className="chip" aria-pressed={name === area} onClick={() => setArea(name)}>
            {name}
          </button>
        ))}
      </div>
      <div className="grid">
        {shown.map((project) => (
          <ProjectCard key={project.slug} project={project} />
        ))}
      </div>
      {shown.length === 0 && <p>No projects in this specialization yet. Choose another filter or view all.</p>}
    </>
  );
}
'@
$file = Join-Path $root 'components\ProjectBrowser.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
import type { Entry } from "@/data/about";

// Rows for experience, education and awards.
export default function EntryRows({ entries }: { entries: Entry[] }) {
  return entries.map((entry) => (
    <div className="row entry" key={entry.period + entry.title}>
      <p className="label">{entry.period}</p>
      <div>
        <h3>{entry.title}</h3>
        <p className="small">{entry.place}</p>
      </div>
      <p>{entry.text}</p>
    </div>
  ));
}
'@
$file = Join-Path $root 'components\EntryRows.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
import type { Publication } from "@/data/publications";

export default function PublicationRows({ papers }: { papers: Publication[] }) {
  return papers.map((paper) => (
    <div className="row pub" key={paper.title}>
      <p className="label">{paper.type}</p>
      <div>
        <h3>{paper.title}</h3>
        <p className="small">{paper.authors}</p>
        <p className="small">{paper.venue}</p>
      </div>
      <p className="label">{paper.year}</p>
      <p>
        {paper.link && (
          <a className="text-link" href={paper.link} target="_blank" rel="noopener">View publication</a>
        )}
      </p>
    </div>
  ));
}
'@
$file = Join-Path $root 'components\PublicationRows.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
import Link from "next/link";
import ArrowIcon from "@/components/ArrowIcon";

type Props = { title: string; text: string; label: string; href: string };

// The dark band at the end of a page.
export default function CallToAction({ title, text, label, href }: Props) {
  return (
    <section className="band">
      <div className="wrap">
        <h2>{title}</h2>
        <p className="lead">{text}</p>
        <div className="actions">
          <Link className="btn light" href="/contact">Get in touch <ArrowIcon /></Link>
          <Link className="btn soft" href={href}>{label}</Link>
        </div>
      </div>
    </section>
  );
}
'@
$file = Join-Path $root 'components\CallToAction.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
"use client";

import { useEffect, useRef, useState } from "react";

// Measures an element and updates when its size changes.
export function useSize<T extends Element>() {
  const ref = useRef<T>(null);
  const [size, setSize] = useState({ width: 0, height: 0 });

  useEffect(() => {
    const element = ref.current;
    if (!element) return;
    const observer = new ResizeObserver(() => {
      const width = element.clientWidth;
      const height = element.clientHeight;
      setSize((old) => (old.width === width && old.height === height ? old : { width, height }));
    });
    observer.observe(element);
    return () => observer.disconnect();
  }, []);

  return [ref, size] as const;
}
'@
$file = Join-Path $root 'components\useSize.ts'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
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
'@
$file = Join-Path $root 'components\MapFrame.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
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
'@
$file = Join-Path $root 'components\ImageCompare.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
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
'@
$file = Join-Path $root 'components\RainfallChart.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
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
'@
$file = Join-Path $root 'components\MapLayers.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
"use client";

import { useState, type FormEvent } from "react";
import { email } from "@/data/site";

// Opens the visitor's email app with the message filled in, so no server is needed.
export default function ContactForm() {
  const [sent, setSent] = useState(false);

  const onSubmit = (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    const form = new FormData(event.currentTarget);
    const subject = encodeURIComponent(String(form.get("subject")));
    const body = encodeURIComponent(`${form.get("message")}\n\n${form.get("name")}\n${form.get("email")}`);
    window.location.href = `mailto:${email}?subject=${subject}&body=${body}`;
    setSent(true);
  };

  return (
    <form className="form" onSubmit={onSubmit}>
      <label>Name <input name="name" autoComplete="name" placeholder="Your name" required /></label>
      <label>Email <input name="email" type="email" autoComplete="email" placeholder="name@example.com" required /></label>
      <label>Subject <input name="subject" placeholder="What is this about?" required /></label>
      <label>Message <textarea name="message" rows={6} placeholder="Tell me about the data, the area and the goal." required /></label>
      <button className="btn" type="submit">Send message</button>
      <p className="note" role="status">
        {sent
          ? `Your email app should open now. If it doesn't, write to ${email}.`
          : "This opens your email app with the message ready to send."}
      </p>
    </form>
  );
}
'@
$file = Join-Path $root 'components\ContactForm.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
import type { Metadata } from "next";
import { EB_Garamond, IBM_Plex_Mono, Inter } from "next/font/google";
import Footer from "@/components/Footer";
import Header from "@/components/Header";
import { site } from "@/data/site";
import "./globals.css";

const serif = EB_Garamond({ subsets: ["latin"], variable: "--font-serif" });
const sans = Inter({ subsets: ["latin"], variable: "--font-sans" });
const mono = IBM_Plex_Mono({ subsets: ["latin"], weight: ["400", "500"], variable: "--font-mono" });

export const metadata: Metadata = {
  title: { default: site.title, template: `%s | ${site.name}` },
  description: site.description,
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en" className={`${serif.variable} ${sans.variable} ${mono.variable}`}>
      <body>
        <Header />
        <main>{children}</main>
        <Footer />
      </body>
    </html>
  );
}
'@
$file = Join-Path $root 'app\layout.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
:root {
  --bg: #fefefb;
  --section: #f5f6ef;
  --surface: #e9eddf;
  --line: #d7dfc9;
  --accent: #a7b698;
  --ink: #495a41;
  --deep: #2e3b28;
  --serif: var(--font-serif), Georgia, serif;
  --sans: var(--font-sans), system-ui, sans-serif;
  --mono: var(--font-mono), Consolas, monospace;
}

/* ---------- Base ---------- */
* { box-sizing: border-box; }
html { scroll-behavior: smooth; }
body { margin: 0; background: var(--bg); color: var(--ink); font: 400 16px/1.65 var(--sans); }
img { display: block; max-width: 100%; }
a { color: inherit; }
h1, h2, h3, p, ul, dl, dd { margin: 0; }
h1, h2, h3 { color: var(--deep); font-family: var(--serif); font-weight: 500; text-wrap: balance; }
h1 { font-size: clamp(42px, 5.4vw, 64px); line-height: 1; letter-spacing: -.025em; }
h2 { font-size: clamp(36px, 4vw, 48px); line-height: 1.1; letter-spacing: -.015em; }
h3 { font-size: 22px; line-height: 1.25; }
:focus-visible { outline: 3px solid var(--deep); outline-offset: 3px; }

section { padding: 112px 48px; }
.home section { padding-top: 72px; padding-bottom: 72px; }
.wrap { width: 100%; max-width: 1200px; margin: 0 auto; }
.wrap > h2 { margin-bottom: 32px; }
.rule { border-top: 1px solid var(--line); }
.tint { background: var(--section); }
.compact { padding-top: 64px; padding-bottom: 64px; }
.page-head { padding-top: 80px; }
.page-head.short { padding-bottom: 64px; }
.page-head h1 { margin-bottom: 20px; }
.lead { font-size: 20px; line-height: 1.55; max-width: 620px; }
.label { font: 500 13px/1.5 var(--mono); letter-spacing: .06em; text-transform: uppercase; }
.small { font-size: 14px; line-height: 1.55; }
.text-link { color: var(--deep); font-weight: 500; text-underline-offset: 4px; text-decoration-color: var(--accent); }
.text-link:hover { text-decoration-color: currentColor; }

/* ---------- Buttons ---------- */
.actions { display: flex; flex-wrap: wrap; gap: 12px; margin-top: 28px; }
.btn { display: inline-flex; align-items: center; justify-content: center; gap: 20px; min-height: 52px; padding: 0 24px; border: 0; border-radius: 2px; background: var(--deep); color: var(--bg); font: 500 15px/1.3 var(--sans); text-decoration: none; cursor: pointer; transition: background .25s, color .25s; }
.btn:hover { background: var(--ink); color: var(--bg); }
.btn.soft { background: var(--accent); color: var(--deep); }
.btn.soft:hover { background: var(--deep); color: var(--bg); }
.btn.light { background: var(--bg); color: var(--deep); }
.btn.light:hover { background: var(--line); }

/* ---------- Projects ---------- */
.section-head { display: flex; align-items: flex-end; justify-content: space-between; gap: 24px; margin-bottom: 32px; }
.grid { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 56px 32px; }
.card { display: block; text-decoration: none; }
.card .pic { aspect-ratio: 2.3; margin-bottom: 16px; overflow: hidden; background: var(--surface); }
.card img { width: 100%; height: 100%; object-fit: cover; filter: brightness(118%); transition: transform .6s; }
.card:hover img { transform: scale(1.03); }
.card h3 { margin: 6px 0; font-size: 28px; line-height: 1.2; }
.card:hover h3 { text-decoration: underline; text-decoration-thickness: 1px; text-underline-offset: 5px; }
.card .small { margin-top: 6px; }
.filters { display: flex; flex-wrap: wrap; gap: 8px; margin: 40px 0 48px; }
.chip { min-height: 44px; padding: 0 16px; border: 1px solid var(--ink); border-radius: 2px; background: var(--surface); color: var(--deep); font: 500 15px/1.3 var(--sans); cursor: pointer; }
.chip:hover { background: var(--accent); }
.chip[aria-pressed="true"] { border-color: var(--deep); background: var(--deep); color: var(--bg); }

/* ---------- Study areas ---------- */
.gallery { display: flex; gap: 24px; }
.gallery figure { min-width: 0; margin: 0; }
.gallery img { width: 100%; height: 250px; object-fit: cover; background: var(--surface); }
.gallery figcaption { margin-top: 10px; color: var(--deep); font-weight: 500; font-size: 15px; line-height: 1.3; }

/* ---------- Rows: experience, publications, services ---------- */
.split { display: grid; grid-template-columns: .6fr 1.4fr; gap: 72px; }
.split h2, .split p { margin-bottom: 16px; }
.split .row p { margin-bottom: 0; }
.halves { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 48px 64px; }
.middle { align-items: center; }
.row { display: grid; gap: 8px 32px; padding: 26px 0; border-top: 1px solid var(--line); }
.row .label { padding-top: 4px; }
.row.entry { grid-template-columns: 1fr 1.6fr 1.5fr; }
.row.pub { grid-template-columns: 160px 1fr 50px 130px; }
.row.pub .small { margin-top: 4px; }
.row.pub .text-link { font-size: 15px; }
.row.service { grid-template-columns: 1fr 1fr; }
.row.service h3 { font-size: 28px; }
.stack { display: grid; gap: 72px; }
.stack h2 { margin-bottom: 20px; }
.skills { display: grid; grid-template-columns: repeat(3, 1fr); gap: 32px; }
.plain { padding: 0; list-style: none; }
.plain li { margin: 14px 0; }
.plain.serif { color: var(--deep); font: 500 22px/1.25 var(--serif); }
.plain.serif li { margin: 20px 0; }

/* ---------- Dark contact band ---------- */
.band { position: relative; overflow: hidden; background: var(--ink); color: var(--bg); }
.band .wrap { position: relative; }
.contours::before { content: ""; position: absolute; top: 0; right: 0; width: 700px; height: 460px; background: url(/contours.svg) no-repeat; opacity: .7; }
.band h2, .band .text-link { color: var(--bg); }
.band .wrap h2 { margin-bottom: 20px; }
.band .lead { margin-bottom: 24px; }
.band :focus-visible { outline-color: var(--bg); }

/* ---------- About ---------- */
.about-head { display: flex; justify-content: space-between; gap: 72px; }
.about-head .lead { margin-bottom: 24px; }
.about-head p { max-width: 760px; }
.portrait { flex: none; align-self: flex-start; width: 260px; aspect-ratio: .766; border-radius: 2px; object-fit: cover; background: var(--surface); }

.btn svg { transition: transform .25s; }
.btn:hover svg { transform: translateX(4px); }

/* ---------- Case study ---------- */
.facts { display: grid; grid-template-columns: repeat(4, 1fr); gap: 24px; margin: 40px 0; padding-top: 22px; border-top: 1px solid var(--line); }
.facts dt { color: var(--deep); font-weight: 500; font-size: 15px; }
.facts dd { font-size: 14px; }
.cover { width: 100%; aspect-ratio: 1.4545; object-fit: cover; filter: brightness(118%); background: var(--surface); }
.extent { margin: 16px 0 64px; font-size: 14px; }
.case-row { display: grid; grid-template-columns: 1fr 2fr; gap: 12px; padding: 36px 0; border-top: 1px solid var(--line); }
.case-row h2 { font-size: 28px; }
.next { display: grid; grid-template-columns: 1fr 1fr; gap: 32px; padding-top: 48px; border-top: 1px solid var(--line); }
.next a { text-decoration: none; }
.next a:hover h3 { text-decoration: underline; text-underline-offset: 5px; text-decoration-thickness: 1px; }

/* ---------- Lab and framed maps ---------- */
.lab-head { margin-bottom: 28px; }
.compare { position: relative; height: 560px; overflow: hidden; border-radius: 4px; background: var(--surface); }
.compare img { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; }
.compare input { position: absolute; inset: 0; width: 100%; height: 100%; margin: 0; opacity: 0; cursor: ew-resize; touch-action: pan-y; }
.compare:focus-within { outline: 3px solid var(--ink); outline-offset: 3px; }
.compare .handle { position: absolute; top: 0; bottom: 0; width: 3px; margin-left: -1.5px; background: var(--bg); pointer-events: none; }
.compare .handle::after { content: "\2039\00A0\203A"; position: absolute; top: 50%; left: 50%; display: grid; place-items: center; width: 44px; height: 44px; transform: translate(-50%, -50%); border-radius: 50%; background: var(--bg); color: var(--ink); font-size: 20px; }
.compare .tag { position: absolute; top: 16px; padding: 7px 12px; border-radius: 4px; background: var(--bg); font-weight: 500; font-size: 14px; line-height: 1.3; pointer-events: none; }
.chart-head { display: flex; flex-wrap: wrap; justify-content: space-between; gap: 16px; margin-bottom: 16px; font-size: 15px; font-weight: 500; font-variant-numeric: tabular-nums; }
.chart svg { display: block; width: 100%; height: 400px; touch-action: pan-y; }
.chart text { fill: var(--ink); font: 13px var(--sans); }
.layer-buttons { display: flex; flex-wrap: wrap; gap: 8px; }
.layer-map { position: relative; margin-top: 16px; aspect-ratio: 16 / 9; overflow: hidden; border-radius: 4px; background: var(--surface); }
.layer-map img { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; transition: opacity .25s; }
.dashboard { width: 100%; height: 640px; border: 1px solid var(--line); border-radius: 4px; }
.map-frame { margin: 36px 0 48px; }
.middle .map-frame { margin: 0; }
.map-frame svg { display: block; width: 100%; height: auto; }
.map-frame p { margin: 4px 0 0 52px; }

/* ---------- Contact ---------- */
.details { margin-top: 36px; }
.details dt { color: var(--deep); font-weight: 500; font-size: 15px; }
.details dd { margin-bottom: 22px; }
.form { display: grid; gap: 20px; padding: 36px; border-radius: 4px; background: var(--surface); }
.form label { display: grid; gap: 8px; color: var(--deep); font-weight: 500; font-size: 15px; }
.form input, .form textarea { width: 100%; padding: 12px 14px; border: 1px solid #7E8D72; border-radius: 4px; background: var(--bg); color: var(--ink); font: 400 16px/1.5 var(--sans); resize: vertical; }
.form ::placeholder { color: #66755D; opacity: 1; }
.note { font-size: 14px; }

/* ---------- Footer ---------- */
.footer { padding: 36px 48px 28px; background: var(--deep); color: var(--line); font-size: 14px; line-height: 1.55; }
.footer .top { display: flex; justify-content: space-between; gap: 32px; margin-bottom: 24px; }
.footer b { display: block; margin-bottom: 6px; color: var(--bg); font: 600 23px/1.2 var(--serif); }
.footer .links { display: flex; gap: 24px; }
.footer a { color: var(--bg); text-decoration: none; }
.footer a:hover { text-decoration: underline; text-underline-offset: 4px; }
.footer :focus-visible { outline-color: var(--bg); }
.footer .credit { max-width: 760px; margin-bottom: 20px; }

/* ---------- Tablet ---------- */
@media (max-width: 1100px) {
  section { padding: 84px 32px; }
  .home section { padding-top: 60px; padding-bottom: 60px; }
  .split { grid-template-columns: 1fr; gap: 32px; }
  .row.pub { grid-template-columns: 130px 1fr 50px; }
  .row.pub > :last-child { grid-column: 2; }
  .portrait { width: 220px; }
  .footer { padding: 32px 32px 28px; }
}

/* ---------- Phone ---------- */
@media (max-width: 760px) {
  section { padding: 64px 24px; }
  .home section { padding-top: 52px; padding-bottom: 52px; }
  .grid, .halves, .split, .row.entry, .row.pub, .row.service, .case-row, .next { grid-template-columns: minmax(0, 1fr); }
  .row.pub > :last-child { grid-column: auto; }
  .section-head { flex-direction: column; align-items: flex-start; gap: 12px; }
  .gallery { display: grid; grid-template-columns: 1fr 1fr; gap: 28px 16px; }
  .gallery img { height: 140px; }
  .skills { grid-template-columns: 1fr; gap: 20px; }
  .facts { grid-template-columns: 1fr; gap: 16px; }
  .about-head { flex-direction: column; gap: 36px; }
  .portrait { width: 200px; }
  .compare { height: 380px; }
  .chart svg { height: 320px; }
  .layer-map { aspect-ratio: 4 / 3; }
  .form { padding: 24px; }
  .footer { padding: 36px 24px 28px; }
  .footer .top { flex-direction: column; }
}

@media (prefers-reduced-motion: reduce) {
  * { transition: none !important; scroll-behavior: auto !important; }
}
'@
$file = Join-Path $root 'app\globals.css'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
import Link from "next/link";
import ArrowIcon from "@/components/ArrowIcon";
import EntryRows from "@/components/EntryRows";
import LensMap from "@/components/LensMap";
import Picture from "@/components/Picture";
import ProjectCard from "@/components/ProjectCard";
import PublicationRows from "@/components/PublicationRows";
import { homeExperience } from "@/data/about";
import { studyAreas } from "@/data/maps";
import { projects } from "@/data/projects";
import { publications } from "@/data/publications";
import { homeServices } from "@/data/services";
import { hero, specialties } from "@/data/site";
import styles from "./page.module.css";

export default function HomePage() {
  return (
    <>
      <section className={styles.hero}>
        <div className={styles.map}>
          <LensMap />
        </div>
        <div className="wrap">
          <div className={styles.text}>
            <p className={styles.label}>{hero.label}</p>
            <h1>{hero.title}</h1>
            <p className={styles.lead}>{hero.text}</p>
            <div className={styles.actions}>
              <Link href="/projects" className="btn">
                View projects
                <ArrowIcon />
              </Link>
              <Link href="/contact" className="btn soft">
                Get in touch
              </Link>
            </div>
          </div>
        </div>
      </section>

      <section className={styles.strip} aria-label="Specialties">
        <div className={`wrap ${styles.columns}`}>
          {specialties.map((item) => (
            <div key={item.title}>
              <h2>{item.title}</h2>
              <p>{item.text}</p>
            </div>
          ))}
        </div>
      </section>

      <div className="home">
        <section>
          <div className="wrap">
            <div className="section-head">
              <h2>Selected projects</h2>
              <Link className="text-link" href="/projects">All projects</Link>
            </div>
            <div className="grid">
              {projects.slice(0, 4).map((project) => (
                <ProjectCard key={project.slug} project={project} />
              ))}
            </div>
          </div>
        </section>

        <section className="rule">
          <div className="wrap">
            <h2>Study areas</h2>
            <div className="gallery">
              {studyAreas.map((area) => (
                <figure key={area.caption} style={{ flex: `${area.width} 1 0` }}>
                  <Picture name={area.image} alt={area.alt} style={{ filter: `brightness(${area.light}%)` }} />
                  <figcaption>{area.caption}</figcaption>
                </figure>
              ))}
            </div>
          </div>
        </section>

        <section className="rule">
          <div className="wrap split">
            <div>
              <h2>Research background</h2>
              <p>Trained in remote sensing, with current research in water resources, agriculture and climate.</p>
              <Link className="text-link" href="/about">More about me</Link>
            </div>
            <div>
              <EntryRows entries={homeExperience} />
            </div>
          </div>
        </section>

        <section className="rule">
          <div className="wrap">
            <div className="section-head">
              <h2>Research and publications</h2>
              <Link className="text-link" href="/research">All publications</Link>
            </div>
            <PublicationRows papers={publications.slice(0, 3)} />
          </div>
        </section>

        <section className="band contours">
          <div className="wrap halves">
            <div>
              <h2>Services</h2>
              <ul className="plain">
                {homeServices.map((service) => (
                  <li key={service}>{service}</li>
                ))}
              </ul>
              <Link className="text-link" href="/services">All services</Link>
            </div>
            <div>
              <h2>Research collaboration and enquiries</h2>
              <p className="lead">Open to research and applied projects in water, agriculture and climate.</p>
              <Link className="btn light" href="/contact">Get in touch <ArrowIcon /></Link>
            </div>
          </div>
        </section>
      </div>
    </>
  );
}
'@
$file = Join-Path $root 'app\page.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
.hero {
  position: relative;
  display: flex;
  align-items: center;
  min-height: 640px;
  padding: 0 48px;
  overflow: hidden;
}

.map {
  position: absolute;
  top: 0;
  right: 0;
  bottom: 0;
  width: 60%;
}

.text {
  position: relative;
  z-index: 1;
  max-width: 560px;
}

.label {
  font: 500 13px/1.5 var(--mono);
  letter-spacing: 0.06em;
  text-transform: uppercase;
}

.text h1 {
  margin: 22px 0;
  font-size: clamp(47px, 5.4vw, 64px);
  line-height: 1;
  letter-spacing: -0.025em;
}

.lead {
  max-width: 490px;
  font-size: 20px;
  line-height: 1.55;
}

.actions {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  margin-top: 28px;
}

.strip {
  padding: 0 48px;
  background: var(--deep);
  color: var(--line);
}

.columns {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
}

.columns > div {
  padding: 24px 16px 24px 24px;
  border-left: 1px solid rgb(167 182 152 / 45%);
}

.columns > div:first-child {
  padding-left: 0;
  border-left: 0;
}

.columns h2 {
  margin-bottom: 4px;
  color: var(--bg);
  font-size: 22px;
  line-height: 1.25;
}

.columns p {
  font-size: 14px;
  line-height: 1.55;
}

@media (max-width: 1100px) {
  .hero {
    min-height: 560px;
    padding: 0 32px;
  }

  .map {
    width: 58%;
  }

  .text {
    max-width: 410px;
  }

  .text h1 {
    font-size: 47px;
  }

  .lead {
    max-width: 335px;
    font-size: 19px;
  }

  .strip {
    padding: 0 32px;
  }
}

@media (max-width: 760px) {
  .hero {
    display: block;
    min-height: 0;
    padding: 0 0 36px;
  }

  .map {
    position: relative;
    width: 100%;
    height: 360px;
  }

  .text {
    max-width: none;
    padding: 32px 24px 0;
  }

  .text h1 {
    font-size: 42px;
  }

  .lead {
    max-width: none;
  }

  .strip {
    padding: 0 24px;
  }

  .columns {
    grid-template-columns: 1fr 1fr;
  }

  .columns > div {
    padding: 18px 12px 18px 0;
    border-left: 0;
  }

  .columns > div:nth-child(even) {
    padding-left: 14px;
    border-left: 1px solid rgb(167 182 152 / 45%);
  }
}
'@
$file = Join-Path $root 'app\page.module.css'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
import Link from "next/link";

export default function NotFound() {
  return (
    <section className="page-head">
      <div className="wrap">
        <h1>Page not found</h1>
        <p className="lead">This page may have moved.</p>
        <div className="actions">
          <Link className="btn" href="/">Go to the home page</Link>
        </div>
      </div>
    </section>
  );
}
'@
$file = Join-Path $root 'app\not-found.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
import type { Metadata } from "next";
import Link from "next/link";
import ArrowIcon from "@/components/ArrowIcon";
import CallToAction from "@/components/CallToAction";
import EntryRows from "@/components/EntryRows";
import Picture from "@/components/Picture";
import { awards, education, experience, skills } from "@/data/about";

export const metadata: Metadata = {
  title: "About",
  description: "Background, experience, education and skills of a remote sensing specialist working on water, agriculture and climate.",
};

export default function AboutPage() {
  return (
    <>
      <section className="page-head">
        <div className="wrap about-head">
          <div>
            <h1>About</h1>
            <p className="lead">Remote sensing specialist with research in water resources, agriculture and climate.</p>
            <p>
              My degree is in surveying sciences, specialising in remote sensing. I am now studying for an MSc in Water
              Resources Management at the University of Moratuwa.
            </p>
            <div className="actions">
              <Link className="btn" href="/contact">Get in touch <ArrowIcon /></Link>
              <Link className="btn soft" href="/projects">View projects</Link>
            </div>
          </div>
          <Picture className="portrait" name="portrait" alt="Portrait of Avintha Senavirathne" loading="eager" />
        </div>
      </section>

      <section className="tint">
        <div className="wrap">
          <h2>Professional experience</h2>
          <EntryRows entries={experience} />
        </div>
      </section>

      <section>
        <div className="wrap">
          <h2>Education</h2>
          <EntryRows entries={education} />
        </div>
      </section>

      <section className="tint">
        <div className="wrap">
          <h2>Skills</h2>
          <div className="skills">
            {skills.map((skill) => (
              <div key={skill.title}>
                <h3>{skill.title}</h3>
                <p>{skill.text}</p>
              </div>
            ))}
          </div>
        </div>
      </section>

      <section>
        <div className="wrap">
          <h2>Awards and training</h2>
          <EntryRows entries={awards} />
        </div>
      </section>

      <CallToAction title="See the work" text="Six projects across Sri Lanka, Cambodia and beyond." label="View projects" href="/projects" />
    </>
  );
}
'@
$file = Join-Path $root 'app\about\page.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
import type { Metadata } from "next";
import ProjectBrowser from "@/components/ProjectBrowser";

export const metadata: Metadata = {
  title: "Projects",
  description: "Projects in flood forecasting, rice mapping, lake monitoring, river data, GeoAI and watershed modelling.",
};

export default function ProjectsPage() {
  return (
    <section className="page-head">
      <div className="wrap">
        <h1>Projects</h1>
        <p className="lead">Water, land and satellites, from Sri Lanka to Cambodia.</p>
        <ProjectBrowser />
      </div>
    </section>
  );
}
'@
$file = Join-Path $root 'app\projects\page.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import ArrowIcon from "@/components/ArrowIcon";
import Picture from "@/components/Picture";
import { projects } from "@/data/projects";

type Props = { params: Promise<{ slug: string }> };

// Makes one page for every project in data/projects.ts.
export function generateStaticParams() {
  return projects.map(({ slug }) => ({ slug }));
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { slug } = await params;
  const project = projects.find((item) => item.slug === slug);
  return { title: project?.title, description: project?.summary };
}

export default async function ProjectPage({ params }: Props) {
  const { slug } = await params;
  const index = projects.findIndex((item) => item.slug === slug);
  if (index < 0) notFound();

  const project = projects[index];
  const previous = projects[index - 1];
  const next = projects[index + 1];
  const facts = [
    ["Specialization", project.areas[0]],
    ["Technologies", project.tools],
    ["Study area", project.place],
    ["Period", project.period],
  ];
  const parts = [
    ["Overview", project.overview],
    ["Data sources", project.data],
    ["Methodology", project.method],
  ];

  return (
    <>
      <section className="page-head">
        <div className="wrap">
          <h1>{project.title}</h1>
          <p className="lead">{project.summary}</p>
          <dl className="facts">
            {facts.map(([name, value]) => (
              <div key={name}>
                <dt>{name}</dt>
                <dd>{value}</dd>
              </div>
            ))}
          </dl>
          <Picture className="cover" name={project.image} alt={project.alt} loading="eager" />
          <p className="extent">Map extent: {project.extent}</p>
          {parts.map(([name, text]) =>
            text ? (
              <div className="case-row" key={name}>
                <h2>{name}</h2>
                <p>{text}</p>
              </div>
            ) : null,
          )}
        </div>
      </section>

      {project.paper && (
        <section className="tint compact">
          <div className="wrap">
            <h2>Publication</h2>
            <a className="btn" href={project.paper} target="_blank" rel="noopener">Read the publication <ArrowIcon /></a>
          </div>
        </section>
      )}

      <section className="compact">
        <nav className="wrap next" aria-label="More projects">
          {previous ? (
            <Link href={`/projects/${previous.slug}`}>
              <p className="small">Previous project</p>
              <h3>{previous.title}</h3>
            </Link>
          ) : (
            <span />
          )}
          {next && (
            <Link href={`/projects/${next.slug}`}>
              <p className="small">Next project</p>
              <h3>{next.title}</h3>
            </Link>
          )}
        </nav>
      </section>
    </>
  );
}
'@
$file = Join-Path $root 'app\projects\[slug]\page.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
import type { Metadata } from "next";
import CallToAction from "@/components/CallToAction";
import MapFrame from "@/components/MapFrame";
import PublicationRows from "@/components/PublicationRows";
import { deltaMap } from "@/data/maps";
import { publications } from "@/data/publications";

export const metadata: Metadata = {
  title: "Research and publications",
  description: "Published work on floods, lakes, rivers and radar.",
};

const interests = [
  "Hydrological modelling",
  "Flood forecasting",
  "Earth observation",
  "Water resources management",
  "Data-driven environmental modelling",
];

const groups = [
  { title: "Journal publications", type: "Journal article" },
  { title: "Conference papers", type: "Conference paper" },
  { title: "Working papers", type: "Working paper" },
];

export default function ResearchPage() {
  return (
    <>
      <section className="page-head short">
        <div className="wrap">
          <h1>Research and publications</h1>
          <p className="lead">Published work on floods, lakes, rivers and radar.</p>
        </div>
      </section>

      <section className="tint">
        <div className="wrap halves middle">
          <div>
            <h2>Research interests</h2>
            <ul className="plain serif">
              {interests.map((interest) => (
                <li key={interest}>{interest}</li>
              ))}
            </ul>
          </div>
          <MapFrame map={deltaMap} />
        </div>
      </section>

      <section>
        <div className="wrap stack">
          {groups.map((group) => (
            <div key={group.type}>
              <h2>{group.title}</h2>
              <PublicationRows papers={publications.filter((paper) => paper.type === group.type)} />
            </div>
          ))}
        </div>
      </section>

      <CallToAction
        title="Interested in working together?"
        text="I welcome research collaborations and data questions."
        label="See services"
        href="/services"
      />
    </>
  );
}
'@
$file = Join-Path $root 'app\research\page.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
import type { Metadata } from "next";
import ImageCompare from "@/components/ImageCompare";
import MapLayers from "@/components/MapLayers";
import RainfallChart from "@/components/RainfallChart";

export const metadata: Metadata = {
  title: "Interactive Lab",
  description: "Interactive demos with real satellite and climate data.",
};

// Paste the address of a hosted dashboard or web map here to show it at the end of the page.
const dashboardUrl: string = "";

export default function LabPage() {
  return (
    <>
      <section className="page-head short">
        <div className="wrap">
          <h1>Interactive Lab</h1>
          <p className="lead">Working demos with real satellite and climate data.</p>
        </div>
      </section>

      <section className="tint">
        <div className="wrap">
          <div className="halves lab-head">
            <h2>Image and terrain</h2>
            <p>Drag to compare the Hulu Ganga area in a satellite image and an elevation model.</p>
          </div>
          <ImageCompare />
        </div>
      </section>

      <section>
        <div className="wrap">
          <div className="halves lab-head">
            <h2>Monthly rainfall</h2>
            <p>Rainfall near Ratnapura in the Kalu Ganga region, 2021 to 2023. Source: NASA POWER.</p>
          </div>
          <RainfallChart />
        </div>
      </section>

      <section className="tint">
        <div className="wrap">
          <div className="halves lab-head">
            <h2>Map layers</h2>
            <p>Switch elevation and vegetation on or off over southern Sri Lanka. Sources: ASTER GDEM and MODIS, NASA.</p>
          </div>
          <MapLayers />
        </div>
      </section>

      {dashboardUrl && (
        <section>
          <div className="wrap">
            <h2>Dashboard or live map</h2>
            <iframe className="dashboard" src={dashboardUrl} title="Dashboard or live map" loading="lazy" />
          </div>
        </section>
      )}
    </>
  );
}
'@
$file = Join-Path $root 'app\lab\page.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
import type { Metadata } from "next";
import CallToAction from "@/components/CallToAction";
import MapFrame from "@/components/MapFrame";
import { jaffnaMap } from "@/data/maps";
import { services } from "@/data/services";

export const metadata: Metadata = {
  title: "Services",
  description: "Satellite and spatial data services for water, agriculture and climate work.",
};

export default function ServicesPage() {
  return (
    <>
      <section className="page-head">
        <div className="wrap">
          <h1>Services</h1>
          <p className="lead">Satellite and spatial data for water, agriculture and climate work.</p>
          <MapFrame map={jaffnaMap} />
          {services.map((service) => (
            <div className="row service" key={service.title}>
              <h3>{service.title}</h3>
              <p>{service.text}</p>
            </div>
          ))}
        </div>
      </section>

      <CallToAction title="Have a project in mind?" text="Tell me about the data and the area." label="View projects" href="/projects" />
    </>
  );
}
'@
$file = Join-Path $root 'app\services\page.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
import type { Metadata } from "next";
import ContactForm from "@/components/ContactForm";
import { email, linkedin } from "@/data/site";

export const metadata: Metadata = {
  title: "Contact",
  description: "Get in touch about research, projects and collaborations.",
};

export default function ContactPage() {
  return (
    <section className="page-head">
      <div className="wrap halves">
        <div>
          <h1>Get in touch</h1>
          <p className="lead">For research, projects and collaborations.</p>
          <dl className="details">
            <dt>Email</dt>
            <dd><a className="text-link" href={`mailto:${email}`}>{email}</a></dd>
            <dt>Location</dt>
            <dd>Colombo, Sri Lanka</dd>
            <dt>Profile</dt>
            <dd><a className="text-link" href={linkedin} target="_blank" rel="noopener">LinkedIn</a></dd>
          </dl>
        </div>
        <ContactForm />
      </div>
    </section>
  );
}
'@
$file = Join-Path $root 'app\contact\page.tsx'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

$code = @'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 460" width="700" height="460" fill="none" stroke="#5F7156">
  <path d="M563 235L568 243L568 252L562 260L553 265L544 268L534 270L524 268L516 264L510 260L505 257L498 255L488 254L477 251L471 244L470 235L473 227L477 219L483 213L490 207L498 204L507 203L516 203L524 203L533 203L541 206L547 211L550 217L553 223L557 228Z"/>
  <path d="M608 235L616 249L617 264L611 278L598 289L583 297L567 301L550 303L534 302L520 297L508 289L499 282L490 278L477 277L461 276L443 271L428 262L421 249L420 235L425 221L432 209L440 197L450 187L462 179L477 174L492 172L506 172L520 172L534 171L548 172L561 176L572 185L578 195L583 205L589 214L598 224Z"/>
  <path d="M655 235L665 253L668 272L662 291L649 307L631 319L610 328L589 334L568 336L548 335L529 330L512 322L499 312L487 305L474 301L458 299L437 298L414 294L392 285L377 271L370 254L371 235L377 217L386 201L395 186L406 171L420 159L437 150L456 144L475 142L494 141L511 140L529 139L547 138L565 141L582 147L595 158L604 171L611 184L618 196L628 208L641 220Z"/>
  <path d="M703 235L715 256L719 279L714 301L701 321L682 337L660 350L636 359L612 365L587 369L563 368L540 363L520 354L503 344L488 334L474 327L458 323L438 323L414 322L387 319L361 311L339 297L325 278L320 257L322 235L329 214L339 195L349 177L361 160L375 144L393 131L413 121L435 115L458 112L479 110L500 109L520 107L541 106L562 106L583 110L602 118L617 131L629 146L637 161L645 176L656 189L670 202L686 217Z"/>
  <path d="M752 235L765 259L770 284L767 309L754 332L736 351L712 368L687 380L660 390L634 396L607 400L580 399L554 395L531 387L510 376L492 365L476 356L460 349L441 347L419 347L392 347L362 344L332 337L305 324L285 305L274 283L271 259L274 235L282 212L292 191L303 170L315 150L329 132L347 115L367 102L390 92L415 86L440 82L464 80L486 78L509 76L531 74L555 72L579 74L602 79L622 90L639 104L652 120L662 137L671 153L682 168L697 182L715 197L734 214Z"/>
  <path d="M803 235L817 261L823 288L820 315L808 340L790 363L767 382L740 398L712 410L684 420L655 427L626 430L597 430L569 426L543 418L520 408L499 396L481 386L464 377L445 373L424 371L399 372L369 373L337 371L304 364L274 352L249 334L232 312L223 287L222 261L227 235L235 210L245 187L256 165L269 143L283 122L300 103L320 87L343 73L368 63L395 57L421 53L447 51L472 48L496 45L520 42L545 40L571 39L596 42L621 50L642 61L660 77L674 95L685 113L696 130L708 146L723 161L741 176L762 193L784 212Z"/>
  <path d="M855 235L869 262L875 291L873 320L862 348L845 372L821 394L795 413L766 428L736 440L706 450L676 457L645 460L615 460L585 457L557 449L532 439L509 427L488 416L469 406L451 400L430 397L406 397L378 398L347 399L312 398L277 392L244 381L215 364L194 342L180 317L174 290L174 262L180 235L188 209L199 184L210 160L222 137L236 115L252 94L272 75L294 58L320 45L347 35L375 29L403 24L430 21L456 18L481 15L507 11L533 8L560 6L587 6L614 11L639 20L662 34L680 50L695 69L708 88L720 106L733 123L748 138L767 154L789 170L813 189L836 210Z"/>
  <path d="M909 235L923 264L929 294L927 324L916 354L899 380L877 404L850 425L821 442L790 457L759 469L728 479L696 486L664 489L633 489L602 486L572 479L545 469L520 458L497 446L477 436L457 428L436 424L414 422L387 424L357 426L323 427L287 426L250 421L215 411L183 395L158 374L140 349L129 321L126 292L128 263L134 235L142 208L153 182L164 157L176 132L189 108L205 86L224 65L245 46L270 30L298 17L326 8L356 1L384 -4L412 -8L440 -11L466 -15L493 -20L520 -24L548 -27L576 -28L605 -26L633 -19L658 -8L681 6L700 24L716 43L730 63L743 81L757 99L773 115L792 131L815 147L839 165L865 185L889 208Z"/>
  <path d="M963 235L977 265L983 297L981 328L971 359L954 387L932 412L905 435L876 455L845 472L814 486L781 498L749 507L716 514L683 518L651 518L619 514L588 508L559 499L532 488L508 476L486 465L465 457L444 451L421 449L396 449L368 451L336 455L300 457L262 456L223 451L186 441L152 426L124 406L102 381L88 354L80 324L78 294L81 264L88 235L97 207L107 180L118 154L129 128L143 103L158 79L176 56L197 35L221 17L247 2L276 -10L306 -20L336 -26L366 -32L395 -36L423 -41L450 -45L478 -50L506 -55L534 -60L564 -62L594 -61L623 -57L651 -49L677 -36L700 -20L719 -2L736 18L751 38L765 57L780 75L797 91L817 107L840 123L865 140L893 160L919 182L944 207Z"/>
  <path d="M1019 235L1032 266L1037 299L1035 331L1025 363L1008 392L986 420L960 444L931 465L900 484L868 500L836 514L802 526L769 535L735 542L702 545L668 545L635 542L604 536L574 527L546 516L520 505L496 494L474 485L452 479L430 475L405 475L378 477L347 481L313 485L275 487L236 487L196 482L157 473L122 458L91 439L66 415L48 387L37 357L32 327L32 295L36 265L43 235L52 206L62 178L72 151L83 124L96 98L111 73L128 49L148 27L171 7L197 -11L226 -26L256 -37L286 -46L317 -54L347 -59L377 -64L406 -70L434 -75L462 -81L491 -87L520 -92L550 -95L581 -96L611 -94L641 -88L669 -77L695 -64L718 -47L738 -28L755 -7L771 13L786 32L802 50L820 67L841 83L864 99L891 115L919 134L948 155L976 179L1000 205Z"/>
  <path d="M1075 235L1087 268L1092 301L1089 334L1079 367L1063 397L1041 426L1015 451L986 474L955 495L923 513L890 529L857 542L823 553L789 562L754 568L720 572L686 572L652 569L619 563L589 554L560 544L533 533L508 523L484 514L462 507L439 503L415 502L388 503L359 507L326 511L289 516L250 519L209 518L168 514L128 505L91 491L59 472L32 448L11 421L-4 392L-12 360L-15 328L-13 297L-8 265L-1 235L7 206L17 177L27 149L38 121L50 94L64 68L81 43L100 19L122 -2L147 -22L175 -39L205 -53L236 -64L267 -73L298 -80L329 -87L359 -93L388 -98L417 -105L446 -111L475 -118L505 -123L535 -128L567 -130L598 -129L629 -125L659 -117L687 -105L713 -90L736 -72L756 -53L774 -32L791 -12L807 7L824 25L843 42L865 58L889 74L916 90L945 108L976 128L1006 150L1033 176L1057 204Z"/>
  <path d="M1132 235L1143 269L1147 303L1143 337L1133 370L1117 401L1095 431L1069 458L1041 482L1010 504L978 523L944 541L911 556L877 569L842 580L807 588L773 594L737 597L703 597L669 594L635 589L604 581L574 571L546 561L520 551L496 542L472 535L449 530L424 528L398 530L370 533L338 538L303 544L265 548L224 551L182 551L140 547L99 538L61 524L27 506L-2 483L-25 456L-42 426L-53 395L-59 362L-60 330L-57 297L-52 266L-45 235L-37 205L-28 176L-18 147L-8 119L4 91L17 64L33 38L52 13L73 -10L98 -31L125 -50L154 -66L185 -79L216 -90L248 -99L280 -107L311 -114L341 -120L370 -127L400 -134L429 -141L459 -148L489 -155L520 -160L552 -164L584 -164L616 -162L647 -155L677 -146L705 -132L731 -116L754 -97L774 -78L793 -57L810 -37L828 -18L846 0L866 17L888 33L913 48L941 64L971 81L1003 100L1035 122L1065 146L1092 173L1115 203Z"/>
  <path d="M1190 235L1200 272L1202 309L1196 345L1183 381L1164 415L1139 446L1111 474L1080 500L1046 524L1011 545L975 563L939 579L902 593L865 605L828 614L790 619L752 622L715 622L678 618L643 612L609 604L577 594L548 583L520 573L494 565L468 559L442 556L415 556L386 559L354 564L319 571L279 577L237 583L192 586L147 585L101 579L57 568L17 552L-19 531L-48 505L-72 475L-88 442L-99 408L-104 372L-104 337L-101 302L-96 268L-88 235L-80 203L-71 171L-61 140L-50 109L-38 79L-23 50L-6 22L14 -5L38 -30L65 -52L94 -72L126 -89L159 -103L193 -115L227 -125L261 -134L294 -141L326 -149L358 -157L389 -165L421 -174L453 -182L486 -189L520 -195L555 -198L589 -198L624 -195L658 -187L690 -175L719 -160L746 -142L771 -122L793 -101L813 -79L833 -58L853 -38L874 -20L897 -2L923 14L952 30L983 47L1018 66L1053 86L1087 110L1120 137L1149 167L1173 200Z"/>
  <path d="M1247 235L1256 275L1256 315L1248 354L1232 392L1210 427L1183 461L1152 491L1117 518L1081 543L1044 565L1006 585L967 602L928 617L888 629L848 638L807 644L767 646L727 646L688 641L650 635L615 626L581 615L550 605L520 596L492 588L464 584L436 582L406 584L374 589L338 597L298 605L255 612L208 618L159 621L110 619L61 612L15 599L-27 580L-64 556L-94 526L-117 493L-134 457L-144 420L-148 382L-148 344L-144 307L-139 270L-131 235L-123 200L-114 166L-104 133L-93 100L-80 68L-64 36L-45 6L-23 -23L3 -49L32 -73L64 -94L98 -111L134 -127L170 -139L207 -150L242 -160L277 -169L312 -178L345 -187L379 -197L413 -206L448 -216L483 -224L520 -229L557 -232L595 -232L632 -227L668 -218L702 -205L733 -188L762 -168L788 -146L812 -123L834 -101L855 -79L878 -59L902 -40L928 -22L958 -6L991 11L1027 29L1065 49L1104 72L1142 98L1177 128L1207 161L1231 197Z"/>
  <path d="M1305 235L1312 278L1310 320L1299 362L1281 402L1256 440L1225 475L1191 507L1154 536L1116 562L1076 585L1035 606L994 624L952 640L910 652L867 661L824 667L781 670L739 668L697 664L657 656L620 647L584 637L551 627L520 618L490 612L460 610L429 610L396 615L360 622L320 631L277 640L229 649L178 655L125 658L72 654L20 645L-28 630L-72 608L-109 580L-140 548L-163 511L-178 473L-188 432L-191 392L-191 351L-187 311L-181 273L-174 235L-166 198L-157 162L-147 126L-136 91L-122 56L-105 22L-84 -10L-60 -40L-32 -68L-0 -93L34 -115L71 -134L109 -150L148 -163L186 -175L224 -186L261 -197L297 -207L333 -218L369 -229L405 -240L442 -250L481 -258L520 -264L560 -267L600 -265L640 -259L678 -248L714 -233L747 -215L777 -193L805 -170L830 -146L854 -123L878 -101L904 -80L931 -61L961 -43L995 -26L1033 -8L1073 11L1115 33L1157 57L1198 86L1234 118L1265 154L1289 194Z"/>
  <path d="M1363 235L1367 281L1363 326L1349 370L1328 413L1300 452L1267 489L1230 522L1190 553L1149 580L1107 605L1064 627L1020 646L976 662L931 675L885 684L840 690L794 692L750 690L706 685L664 677L625 668L588 658L553 649L520 642L488 637L456 636L422 640L386 646L346 656L302 667L254 678L202 687L147 693L90 695L34 690L-20 679L-71 661L-116 636L-154 605L-184 569L-207 529L-222 487L-231 444L-234 401L-233 358L-229 316L-223 275L-216 235L-209 196L-200 157L-190 119L-178 81L-163 44L-145 9L-123 -25L-97 -57L-66 -87L-32 -113L5 -136L44 -156L85 -173L125 -187L166 -200L205 -213L244 -224L282 -236L320 -249L358 -261L397 -273L437 -284L478 -293L520 -299L563 -301L605 -298L647 -291L687 -278L725 -261L760 -241L792 -218L821 -193L848 -169L875 -145L902 -122L930 -102L961 -83L996 -65L1034 -47L1076 -29L1121 -8L1166 15L1212 42L1255 73L1293 109L1325 148L1348 190Z"/>
  <path d="M1420 235L1422 284L1415 332L1398 378L1374 423L1343 464L1307 503L1267 538L1225 569L1182 598L1137 624L1092 647L1045 667L999 683L951 697L903 706L855 712L807 714L760 711L715 706L671 698L630 689L591 679L555 671L520 665L486 663L451 665L415 670L375 680L331 691L283 704L231 717L174 727L115 733L55 733L-5 727L-62 713L-114 692L-160 663L-198 629L-228 590L-250 547L-265 502L-273 456L-275 410L-274 365L-271 320L-265 277L-259 235L-251 193L-243 152L-233 112L-221 72L-205 33L-185 -5L-161 -41L-133 -75L-100 -105L-63 -133L-24 -157L18 -177L61 -195L103 -211L146 -225L187 -239L227 -252L267 -266L307 -280L348 -294L389 -307L431 -318L475 -328L520 -333L565 -334L611 -330L655 -321L697 -307L736 -289L773 -266L806 -242L837 -217L867 -191L896 -167L925 -145L957 -124L992 -105L1031 -87L1074 -69L1121 -50L1170 -28L1219 -3L1268 26L1313 60L1352 99L1384 142L1407 187Z"/>
  <path d="M1476 235L1476 286L1466 337L1446 386L1418 433L1384 476L1346 516L1303 552L1259 585L1213 615L1166 642L1119 666L1070 687L1021 704L971 718L921 728L870 733L820 734L770 732L723 726L678 718L635 709L595 701L557 694L520 690L484 690L446 694L407 703L364 715L316 729L264 744L206 757L146 768L82 773L18 772L-44 763L-103 747L-156 722L-203 691L-241 653L-271 610L-292 564L-306 516L-314 467L-316 419L-315 371L-312 325L-307 280L-301 235L-294 191L-286 148L-276 105L-263 63L-246 21L-225 -19L-199 -56L-169 -92L-133 -124L-94 -152L-52 -177L-8 -199L37 -218L81 -235L125 -250L168 -265L211 -280L252 -296L294 -311L337 -326L381 -341L426 -353L472 -362L520 -367L568 -368L616 -362L662 -352L706 -336L747 -315L785 -291L821 -266L854 -240L885 -214L917 -190L950 -168L985 -147L1025 -129L1069 -111L1116 -92L1167 -72L1221 -49L1274 -22L1325 10L1372 47L1412 89L1444 135L1465 184Z"/>
</svg>
'@
$file = Join-Path $root 'public\contours.svg'
[System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($file)) | Out-Null
[System.IO.File]::WriteAllText($file, $code.Replace("`r`n", "`n") + "`n")
Write-Host "Updated $file"

Write-Host "Done. Your old files are in $backup"
Write-Host "Open http://localhost:3000"
