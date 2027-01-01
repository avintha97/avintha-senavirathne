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
