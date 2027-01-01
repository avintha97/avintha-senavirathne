"use client";

import { useState, type FormEvent } from "react";
import { email } from "@/data/site";

// Opens the visitor's email app with the message filled in, so no server is needed.
export default function ContactForm() {
  const [sent, setSent] = useState(false);

  const onSubmit = (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    const form = new FormData(event.currentTarget);
    const subject = encodeURIComponent(String(form.get("subject")));
    const body = encodeURIComponent(`${form.get("message")}\n\n${form.get("name")}\n${form.get("email")}`);
    window.location.href = `mailto:${email}?subject=${subject}&body=${body}`;
    setSent(true);
  };

  return (
    <form className="form" onSubmit={onSubmit}>
      <label>Name <input name="name" autoComplete="name" placeholder="Your name" required /></label>
      <label>Email <input name="email" type="email" autoComplete="email" placeholder="name@example.com" required /></label>
      <label>Subject <input name="subject" placeholder="What is this about?" required /></label>
      <label>Message <textarea name="message" rows={6} placeholder="Tell me about the data, the area and the goal." required /></label>
      <button className="btn" type="submit">Send message</button>
      <p className="note" role="status">
        {sent
          ? `Your email app should open now. If it doesn't, write to ${email}.`
          : "This opens your email app with the message ready to send."}
      </p>
    </form>
  );
}
