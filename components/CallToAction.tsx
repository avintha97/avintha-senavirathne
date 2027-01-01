import Link from "next/link";
import ArrowIcon from "@/components/ArrowIcon";

type Props = { title: string; text: string; label: string; href: string };

// The dark band at the end of a page.
export default function CallToAction({ title, text, label, href }: Props) {
  return (
    <section className="band">
      <div className="wrap">
        <h2>{title}</h2>
        <p className="lead">{text}</p>
        <div className="actions">
          <Link className="btn light" href="/contact">Get in touch <ArrowIcon /></Link>
          <Link className="btn soft" href={href}>{label}</Link>
        </div>
      </div>
    </section>
  );
}
