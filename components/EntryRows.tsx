import type { Entry } from "@/data/about";

// Rows for experience, education and awards.
export default function EntryRows({ entries }: { entries: Entry[] }) {
  return entries.map((entry) => (
    <div className="row entry" key={entry.period + entry.title}>
      <p className="label">{entry.period}</p>
      <div>
        <h3>{entry.title}</h3>
        <p className="small">{entry.place}</p>
      </div>
      <p>{entry.text}</p>
    </div>
  ));
}
