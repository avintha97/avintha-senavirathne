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
