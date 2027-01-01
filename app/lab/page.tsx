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
