function formatDate(d) {
  try {
    return new Date(d).toLocaleDateString("en-IN", {
      day: "numeric",
      month: "long",
      year: "numeric",
    });
  } catch {
    return "";
  }
}

export default function Announcements({ posts }) {
  return (
    <section id="announcements" className="mx-auto max-w-6xl px-4 py-16 sm:px-6">
      <h2 className="heading-underline font-serif text-2xl font-bold text-brand-ink sm:text-3xl">
        Announcements &amp; Notices
      </h2>

      {(!posts || posts.length === 0) ? (
        <p className="mt-8 rounded-xl bg-white p-8 text-center text-brand-ink/60 shadow-card">
          No announcements yet. Please check back soon.
        </p>
      ) : (
        <div className="mt-8 grid gap-5 md:grid-cols-2">
          {posts.map((p) => (
            <article
              key={p.id}
              className="relative rounded-xl border border-brand-cream bg-white p-6 shadow-card transition hover:shadow-soft"
            >
              {p.pinned && (
                <span className="absolute right-4 top-4 rounded-full bg-brand-gold/15 px-2.5 py-1 text-[11px] font-semibold uppercase tracking-wide text-brand-gold">
                  Pinned
                </span>
              )}
              <p className="text-xs font-medium text-brand-red">
                {formatDate(p.created_at)}
              </p>
              <h3 className="mt-1 font-serif text-lg font-bold text-brand-ink">
                {p.title}
              </h3>
              <p className="mt-2 whitespace-pre-line text-sm leading-relaxed text-brand-ink/75">
                {p.body}
              </p>
            </article>
          ))}
        </div>
      )}
    </section>
  );
}
