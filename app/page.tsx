import Link from "next/link";
import ArrowIcon from "@/components/ArrowIcon";
import EntryRows from "@/components/EntryRows";
import LensMap from "@/components/LensMap";
import Picture from "@/components/Picture";
import ProjectCard from "@/components/ProjectCard";
import PublicationRows from "@/components/PublicationRows";
import { homeExperience } from "@/data/about";
import { studyAreas } from "@/data/maps";
import { projects } from "@/data/projects";
import { publications } from "@/data/publications";
import { homeServices } from "@/data/services";
import { hero, specialties } from "@/data/site";
import styles from "./page.module.css";

export default function HomePage() {
  return (
    <>
      <section className={styles.hero}>
        <div className={styles.map}>
          <LensMap />
        </div>
        <div className="wrap">
          <div className={styles.text}>
            <p className={styles.label}>{hero.label}</p>
            <h1>{hero.title}</h1>
            <p className={styles.lead}>{hero.text}</p>
            <div className={styles.actions}>
              <Link href="/projects" className="btn">
                View projects
                <ArrowIcon />
              </Link>
              <Link href="/contact" className="btn soft">
                Get in touch
              </Link>
            </div>
          </div>
        </div>
      </section>

      <section className={styles.strip} aria-label="Specialties">
        <div className={`wrap ${styles.columns}`}>
          {specialties.map((item) => (
            <div key={item.title}>
              <h2>{item.title}</h2>
              <p>{item.text}</p>
            </div>
          ))}
        </div>
      </section>

      <div className="home">
        <section>
          <div className="wrap">
            <div className="section-head">
              <h2>Selected projects</h2>
              <Link className="text-link" href="/projects">All projects</Link>
            </div>
            <div className="grid">
              {projects.slice(0, 4).map((project) => (
                <ProjectCard key={project.slug} project={project} />
              ))}
            </div>
          </div>
        </section>

        <section className="rule">
          <div className="wrap">
            <h2>Study areas</h2>
            <div className="gallery">
              {studyAreas.map((area) => (
                <figure key={area.caption} style={{ flex: `${area.width} 1 0` }}>
                  <Picture name={area.image} alt={area.alt} style={{ filter: `brightness(${area.light}%)` }} />
                  <figcaption>{area.caption}</figcaption>
                </figure>
              ))}
            </div>
          </div>
        </section>

        <section className="rule">
          <div className="wrap split">
            <div>
              <h2>Research background</h2>
              <p>Trained in remote sensing, with current research in water resources, agriculture and climate.</p>
              <Link className="text-link" href="/about">More about me</Link>
            </div>
            <div>
              <EntryRows entries={homeExperience} />
            </div>
          </div>
        </section>

        <section className="rule">
          <div className="wrap">
            <div className="section-head">
              <h2>Research and publications</h2>
              <Link className="text-link" href="/research">All publications</Link>
            </div>
            <PublicationRows papers={publications.slice(0, 3)} />
          </div>
        </section>

        <section className="band contours">
          <div className="wrap halves">
            <div>
              <h2>Services</h2>
              <ul className="plain">
                {homeServices.map((service) => (
                  <li key={service}>{service}</li>
                ))}
              </ul>
              <Link className="text-link" href="/services">All services</Link>
            </div>
            <div>
              <h2>Research collaboration and enquiries</h2>
              <p className="lead">Open to research and applied projects in water, agriculture and climate.</p>
              <Link className="btn light" href="/contact">Get in touch <ArrowIcon /></Link>
            </div>
          </div>
        </section>
      </div>
    </>
  );
}
