import type { Publication } from "@/data/publications";

export default function PublicationRows({ papers }: { papers: Publication[] }) {
  return papers.map((paper) => (
    <div className="row pub" key={paper.title}>
      <p className="label">{paper.type}</p>
      <div>
        <h3>{paper.title}</h3>
        <p className="small">{paper.authors}</p>
        <p className="small">{paper.venue}</p>
      </div>
      <p className="label">{paper.year}</p>
      <p>
        {paper.link && (
          <a className="text-link" href={paper.link} target="_blank" rel="noopener">View publication</a>
        )}
      </p>
    </div>
  ));
}
