import type { Metadata } from "next";
import ContactForm from "@/components/ContactForm";
import { email, linkedin } from "@/data/site";

export const metadata: Metadata = {
  title: "Contact",
  description: "Get in touch about research, projects and collaborations.",
};

export default function ContactPage() {
  return (
    <section className="page-head">
      <div className="wrap halves">
        <div>
          <h1>Get in touch</h1>
          <p className="lead">For research, projects and collaborations.</p>
          <dl className="details">
            <dt>Email</dt>
            <dd><a className="text-link" href={`mailto:${email}`}>{email}</a></dd>
            <dt>Location</dt>
            <dd>Colombo, Sri Lanka</dd>
            <dt>Profile</dt>
            <dd><a className="text-link" href={linkedin} target="_blank" rel="noopener">LinkedIn</a></dd>
          </dl>
        </div>
        <ContactForm />
      </div>
    </section>
  );
}
