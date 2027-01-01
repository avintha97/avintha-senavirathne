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
