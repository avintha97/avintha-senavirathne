import Link from "next/link";

export default function NotFound() {
  return (
    <section className="page-head">
      <div className="wrap">
        <h1>Page not found</h1>
        <p className="lead">This page may have moved.</p>
        <div className="actions">
          <Link className="btn" href="/">Go to the home page</Link>
        </div>
      </div>
    </section>
  );
}
