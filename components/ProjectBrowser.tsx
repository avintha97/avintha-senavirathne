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
