import { email, imageCredit, linkedin, site } from "@/data/site";

export default function Footer() {
  return (
    <footer className="footer">
      <div className="wrap">
        <div className="top">
          <div>
            <b>{site.name}</b>
            {site.tagline}
          </div>
          <div className="links">
            <a href={linkedin} target="_blank" rel="noopener">LinkedIn</a>
            <a href={`mailto:${email}`}>Email</a>
          </div>
        </div>
        <p className="credit">{imageCredit}</p>
        <p>{site.copyright}</p>
      </div>
    </footer>
  );
}
