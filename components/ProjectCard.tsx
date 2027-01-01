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
