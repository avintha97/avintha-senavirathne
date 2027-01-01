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
