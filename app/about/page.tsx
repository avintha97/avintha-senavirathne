import type { Metadata } from "next";
import Link from "next/link";
import ArrowIcon from "@/components/ArrowIcon";
import CallToAction from "@/components/CallToAction";
import EntryRows from "@/components/EntryRows";
import Picture from "@/components/Picture";
import { awards, education, experience, skills } from "@/data/about";

export const metadata: Metadata = {
  title: "About",
  description: "Background, experience, education and skills of a remote sensing specialist working on water, agriculture and climate.",
};

export default function AboutPage() {
  return (
    <>
      <section className="page-head">
        <div className="wrap about-head">
          <div>
            <h1>About</h1>
            <p className="lead">Remote sensing specialist with research in water resources, agriculture and climate.</p>
            <p>
              My degree is in surveying sciences, specialising in remote sensing. I am now studying for an MSc in Water
              Resources Management at the University of Moratuwa.
            </p>
            <div className="actions">
              <Link className="btn" href="/contact">Get in touch <ArrowIcon /></Link>
              <Link className="btn soft" href="/projects">View projects</Link>
            </div>
          </div>
          <Picture className="portrait" name="portrait" alt="Portrait of Avintha Senavirathne" loading="eager" />
        </div>
      </section>

      <section className="tint">
        <div className="wrap">
          <h2>Professional experience</h2>
          <EntryRows entries={experience} />
        </div>
      </section>

      <section>
        <div className="wrap">
          <h2>Education</h2>
          <EntryRows entries={education} />
        </div>
      </section>

      <section className="tint">
        <div className="wrap">
          <h2>Skills</h2>
          <div className="skills">
            {skills.map((skill) => (
              <div key={skill.title}>
                <h3>{skill.title}</h3>
                <p>{skill.text}</p>
              </div>
            ))}
          </div>
        </div>
      </section>

      <section>
        <div className="wrap">
          <h2>Awards and training</h2>
          <EntryRows entries={awards} />
        </div>
      </section>

      <CallToAction title="See the work" text="Six projects across Sri Lanka, Cambodia and beyond." label="View projects" href="/projects" />
    </>
  );
}
