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
