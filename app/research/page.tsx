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
