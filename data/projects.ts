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
