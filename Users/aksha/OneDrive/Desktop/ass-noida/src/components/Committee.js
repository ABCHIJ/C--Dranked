// Order in which groups are displayed
const GROUP_ORDER = ["Office Bearers", "Advisors", "Coordinators", "Executive Members"];

function initials(name) {
  return name
    .replace(/^Dr\.?\s+/i, "")
    .split(" ")
    .filter(Boolean)
    .slice(0, 2)
    .map((w) => w[0])
    .join("")
    .toUpperCase();
}

function MemberCard({ m }) {
  return (
    <div className="flex items-center gap-3 rounded-xl border border-brand-cream bg-white p-4 shadow-card transition hover:shadow-soft">
      <div className="flex h-11 w-11 shrink-0 items-center justify-center rounded-full bg-brand-red/10 font-serif text-sm font-bold text-brand-red">
        {initials(m.name)}
      </div>
      <div className="min-w-0">
        <p className="truncate font-semibold text-brand-ink">{m.name}</p>
        {m.title && (
          <p className="truncate text-xs font-medium text-brand-red">{m.title}</p>
        )}
      </div>
    </div>
  );
}

export default function Committee({ members }) {
  const groups = {};
  (members || []).forEach((m) => {
    (groups[m.group_name] = groups[m.group_name] || []).push(m);
  });
  const orderedGroups = [
    ...GROUP_ORDER.filter((g) => groups[g]),
    ...Object.keys(groups).filter((g) => !GROUP_ORDER.includes(g)),
  ];

  return (
    <section id="committee" className="bg-brand-cream/60">
      <div className="mx-auto max-w-6xl px-4 py-16 sm:px-6">
        <h2 className="heading-underline center text-center font-serif text-2xl font-bold text-brand-ink sm:text-3xl">
          Executive Committee
        </h2>
        <p className="mx-auto mt-3 max-w-2xl text-center text-sm text-brand-ink/60">
          The committee guides the activities of the Noida Branch. Roles are
          held for the current term.
        </p>

        {orderedGroups.length === 0 ? (
          <p className="mt-10 text-center text-brand-ink/60">
            Committee details will appear here soon.
          </p>
        ) : (
          <div className="mt-10 space-y-10">
            {orderedGroups.map((g) => (
              <div key={g}>
                <h3 className="mb-4 font-serif text-lg font-bold text-brand-deep">
                  {g}
                </h3>
                <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
                  {groups[g]
                    .slice()
                    .sort((a, b) => a.sort_order - b.sort_order)
                    .map((m) => (
                      <MemberCard key={m.id} m={m} />
                    ))}
                </div>
              </div>
            ))}
          </div>
        )}
      </div>
    </section>
  );
}
